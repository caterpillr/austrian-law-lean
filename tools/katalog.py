#!/usr/bin/env python3
"""Kataloge und Vordrucke (`site/katalog.json`) und die beiden Kennzahlen „wie weit ist das Projekt“ (AGENTS.md Abschnitt 1).

* **Anteil am Regelungsgehalt** (Ziel): ohne Bestimmungen, die als Katalog oder Vordruck eingestuft sind, ohne Staatsverträge und
  ohne Kundmachungen über deren Geltungsbereich (RIS-Typ `Vertrag – …` und `K (Geltungsbereich)`), außer den Verträgen, die in
  `staatsvertraege_im_ziel` stehen (das innerstaatliche Recht verweist unmittelbar auf sie).
* **Anteil an allen Bestimmungen**: alles, was in `site/umfang.json` steht.

Nur Einträge mit `status: "eingestuft"` werden abgezogen; `aufteilung offen` zählt bis zur Prüfung als Regelungsgehalt.
Beide Zahlen rechnet nur `kennzahlen` (Karte, Bild und Seite verwenden sie).

    python3 tools/katalog.py      # prüft die Datei und zeigt beide Kennzahlen

Nur Standardbibliothek.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATEI = ROOT / "site" / "katalog.json"

ARTEN = ("katalog", "vordruck")
GRUNDLAGEN = ("dokumentliste", "schaetzung")
STATUS = ("eingestuft", "aufteilung offen")
PFLICHT = ("kreis", "gesetzesnummer", "titel", "art", "zahl", "bezeichnung", "begruendung", "grundlage", "status", "geprueft")
PFLICHT_VERTRAG = ("kreis", "gesetzesnummer", "titel", "begruendung", "geprueft")


def laden(pfad: Path = DATEI) -> dict:
    return json.loads(pfad.read_text(encoding="utf-8"))


def schluessel(e: dict) -> tuple[str, str]:
    return e["kreis"], e["gesetzesnummer"]


def eingestuft(katalog: dict) -> dict[tuple[str, str], dict]:
    """(Rechtskreis, Gesetzesnummer) → Eintrag, nur die abgezogenen (`status: eingestuft`)."""
    return {schluessel(e): e for e in katalog["eintraege"] if e["status"] == "eingestuft"}


def vertrag(g: dict) -> bool:
    """Staatsvertrag oder Kundmachung über den Geltungsbereich (nach dem RIS-Typ)."""
    typ = g.get("typ") or ""
    return typ.startswith("Vertrag") or typ == "K (Geltungsbereich)"


def kennzahlen(gesetze: list[dict], im_modell: dict[tuple[str, str], int], katalog: dict) -> dict:
    """Beide Anteile als Zähler `x` (im Modell) und Nenner `n`; `im_modell` ist je Gesetz die Zahl der Bestimmungen im Modell
    (`umfang_karte.Deckung.anzahl`). Dazu, was beim Regelungsgehalt abgezogen wird (`vertraege`, `katalog`, `vordruck`)."""
    abzug = eingestuft(katalog)
    im_ziel = {schluessel(e) for e in katalog["staatsvertraege_im_ziel"]}
    z = {"alle": {"x": 0, "n": 0}, "gehalt": {"x": 0, "n": 0}, "vertraege": 0, "katalog": 0, "vordruck": 0}
    for g in gesetze:
        k = (g["kreis"], g["gesetzesnummer"])
        docs, da = g["dokumente"], im_modell.get(k, 0)
        z["alle"]["n"] += docs
        z["alle"]["x"] += min(da, docs)
        if vertrag(g) and k not in im_ziel:
            z["vertraege"] += docs
            continue
        e = abzug.get(k)
        if e:
            weg = min(e["zahl"], docs)
            z[e["art"]] += weg
            docs -= weg
        z["gehalt"]["n"] += docs
        z["gehalt"]["x"] += min(da, docs)
    return z


def pruefe(katalog: dict, gesetze: list[dict], im_modell: dict[tuple[str, str], int], normen: list[dict]) -> list[str]:
    """Fehlermeldungen zur Datei; `normen` sind die Einträge von `stand/`."""
    fehler: list[str] = []
    ris = {(g["kreis"], g["gesetzesnummer"]): g for g in gesetze}

    def kopf(e: dict, pflicht: tuple[str, ...]) -> dict | None:
        wer = f"{e.get('kreis')} {e.get('gesetzesnummer')}"
        fehlt = [f for f in pflicht if e.get(f) in (None, "")]
        if fehlt:
            fehler.append(f"{wer}: Pflichtfeld fehlt: {', '.join(fehlt)}")
            return None
        g = ris.get(schluessel(e))
        if g is None:
            fehler.append(f"{wer}: Gesetzesnummer steht nicht in site/umfang.json")
            return None
        if e["titel"] != g["titel"]:
            fehler.append(f"{wer}: Titel weicht ab: {e['titel']!r} statt {g['titel']!r}")
        if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", str(e["geprueft"])):
            fehler.append(f"{wer}: Prüfdatum muss JJJJ-MM-TT sein")
        return g

    for liste, pflicht in (("eintraege", PFLICHT), ("staatsvertraege_im_ziel", PFLICHT_VERTRAG)):
        gesehen: set[tuple] = set()
        for e in katalog[liste]:
            g = kopf(e, pflicht)
            if g is None:
                continue
            k = schluessel(e)
            wer = f"{k[0]} {k[1]}"
            if k in gesehen:
                fehler.append(f"{wer}: doppelter Eintrag in {liste}")
            gesehen.add(k)
            if liste != "eintraege":
                if not vertrag(g):
                    fehler.append(f"{wer}: ist laut RIS-Typ kein Staatsvertrag")
                continue
            for feld, werte in (("art", ARTEN), ("grundlage", GRUNDLAGEN), ("status", STATUS)):
                if e[feld] not in werte:
                    fehler.append(f"{wer}: {feld} muss eines von {', '.join(werte)} sein")
            if not isinstance(e["zahl"], int) or not 0 < e["zahl"] < g["dokumente"]:
                fehler.append(f"{wer}: Zahl {e['zahl']} muss zwischen 1 und {g['dokumente'] - 1} liegen (Bestimmungen des Gesetzes)")
                continue
            if e["status"] != "eingestuft":
                continue
            if vertrag(g):
                fehler.append(f"{wer}: Staatsverträge zählen ohnehin nicht zum Regelungsgehalt")
            if im_modell.get(k, 0) + e["zahl"] > g["dokumente"]:
                fehler.append(f"{wer}: {im_modell[k]} Bestimmungen im Modell und {e['zahl']} als {e['art']} sind zusammen mehr als "
                              f"{g['dokumente']}; eine eingestufte Bestimmung darf nicht als formalisiert zählen")
            if e["bezeichnung"].startswith("Anl"):
                anl = [n["nummer"] for n in normen if (n.get("land") or "Bund", n["gesetzesnummer"]) == k and n["art"].startswith("Anl")]
                if anl:
                    fehler.append(f"{wer}: Anlagen sind als {e['art']} eingestuft, stand/ führt aber Anlage {', '.join(anl)}")
    return fehler


def main() -> int:
    sys.path.insert(0, str(ROOT / "tools"))
    import stand_daten
    import umfang_karte
    gesetze = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    stand = stand_daten.laden(str(ROOT))
    katalog = laden()
    dk = umfang_karte.Deckung(stand, {(g["kreis"], g["gesetzesnummer"]) for g in gesetze})
    fehler = pruefe(katalog, gesetze, dk.anzahl, stand["normen"])
    for f in fehler:
        print(f)
    print(json.dumps(kennzahlen(gesetze, dk.anzahl, katalog), ensure_ascii=False))
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
