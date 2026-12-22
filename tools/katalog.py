#!/usr/bin/env python3
"""Kataloge und Vordrucke (`site/katalog.json`) und die beiden Kennzahlen „wie weit ist das Projekt“ (AGENTS.md Abschnitt 1).

* **Anteil am Regelungsgehalt** (Ziel): ohne Bestimmungen, die als Katalog oder Vordruck eingestuft sind, ohne Staatsverträge und
  ohne Kundmachungen über deren Geltungsbereich (RIS-Typ `Vertrag – …` und `K (Geltungsbereich)`), außer dem, was in
  `staatsvertraege_im_ziel` steht: ganze Verträge (EMRK samt Protokollen) oder, mit `bestimmungen`, nur die genannten Bestimmungen
  im Verfassungsrang (Zähler und Nenner nur diese).
* **Anteil an allen Bestimmungen**: alles, was in `site/umfang.json` steht.

Nur Einträge mit `status: "eingestuft"` werden abgezogen; `aufteilung offen` zählt bis zur Prüfung als Regelungsgehalt. Je Gesetz
sind mehrere Einträge möglich (z. B. Katalog und Vordruck). Gezählt wird je Bestimmung im RIS: eine Anlage mit Stundentafel und
Lehrstoff ist eine Bestimmung; `rahmen_offen` hält fest, was darin trotzdem zu formalisieren ist. `bekannte_luecken` sind
Vorschriften mit Katalogteil, die noch ohne Zahl sind.
Beide Zahlen rechnet nur `kennzahlen` (Karte, Bild und Seite verwenden sie).

    python3 tools/katalog.py      # prüft die Datei und zeigt beide Kennzahlen

Nur Standardbibliothek.
"""
from __future__ import annotations

import json
import re
import sys
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATEI = ROOT / "site" / "katalog.json"

ARTEN = ("katalog", "vordruck")
GRUNDLAGEN = ("dokumentliste", "schaetzung")
STATUS = ("eingestuft", "aufteilung offen")
PFLICHT = ("kreis", "gesetzesnummer", "titel", "art", "zahl", "bezeichnung", "begruendung", "grundlage", "status", "geprueft")
PFLICHT_VERTRAG = ("kreis", "gesetzesnummer", "titel", "anzeige", "begruendung", "geprueft")
PFLICHT_LUECKE = ("kreis", "gesetzesnummer", "titel", "begruendung", "geprueft")
LAENDER_APPLIKATION = {"Burgenland": "LrBgld", "Kärnten": "LrK", "Niederösterreich": "LrNO", "Oberösterreich": "LrOO", "Salzburg": "LrSbg",
                       "Steiermark": "LrStmk", "Tirol": "LrT", "Vorarlberg": "LrVbg", "Wien": "LrW"}


def laden(pfad: Path = DATEI) -> dict:
    return json.loads(pfad.read_text(encoding="utf-8"))


def schluessel(e: dict) -> tuple[str, str]:
    return e["kreis"], e["gesetzesnummer"]


def eingestuft(katalog: dict) -> dict[tuple[str, str], list[dict]]:
    """(Rechtskreis, Gesetzesnummer) → Einträge, nur die abgezogenen (`status: eingestuft`)."""
    aus: dict[tuple[str, str], list[dict]] = {}
    for e in katalog["eintraege"]:
        if e["status"] == "eingestuft":
            aus.setdefault(schluessel(e), []).append(e)
    return aus


def vertrag(g: dict) -> bool:
    """Staatsvertrag oder Kundmachung über den Geltungsbereich (nach dem RIS-Typ)."""
    typ = g.get("typ") or ""
    return typ.startswith("Vertrag") or typ == "K (Geltungsbereich)"


def kennzahlen(gesetze: list[dict], im_modell: dict[tuple[str, str], int], katalog: dict,
               dokumente: dict[tuple[str, str], set[str]] | None = None) -> dict:
    """Beide Anteile als Zähler `x` (im Modell) und Nenner `n`; `im_modell` ist je Gesetz die Zahl der Bestimmungen im Modell
    (`umfang_karte.Deckung.anzahl`), `dokumente` die Nummern dazu (`Deckung.dokumente`, nur für Verträge mit `bestimmungen`
    nötig). Dazu, was beim Regelungsgehalt abgezogen wird (`vertraege`, `katalog`, `vordruck`)."""
    abzug = eingestuft(katalog)
    im_ziel = {schluessel(e): e for e in katalog["staatsvertraege_im_ziel"]}
    z = {"alle": {"x": 0, "n": 0}, "gehalt": {"x": 0, "n": 0}, "vertraege": 0, "katalog": 0, "vordruck": 0}
    for g in gesetze:
        k = (g["kreis"], g["gesetzesnummer"])
        docs, da = g["dokumente"], im_modell.get(k, 0)
        z["alle"]["n"] += docs
        z["alle"]["x"] += min(da, docs)
        if vertrag(g):
            ziel = im_ziel.get(k)
            if ziel is None:
                z["vertraege"] += docs
                continue
            if "bestimmungen" in ziel:
                nummern = {b["dokumentnummer"] for b in ziel["bestimmungen"]}
                z["vertraege"] += docs - len(nummern)
                z["gehalt"]["n"] += len(nummern)
                z["gehalt"]["x"] += len(nummern & (dokumente or {}).get(k, set()))
                continue
        for e in abzug.get(k, []):
            weg = min(e["zahl"], docs)
            z[e["art"]] += weg
            docs -= weg
        z["gehalt"]["n"] += docs
        z["gehalt"]["x"] += min(da, docs)
    return z


def _liste(teile: list[str]) -> str:
    return teile[0] if len(teile) == 1 else ", ".join(teile[:-1]) + " und " + teile[-1]


def ohne_text(z: dict) -> str:
    """Was der Regelungsgehalt nicht mitzählt, aus den Zahlen (Kataloge und Vordrucke nur, wenn welche abgezogen sind)."""
    teile = [name for name, zahl in (("Kataloge", z["katalog"]), ("Vordrucke", z["vordruck"])) if zahl]
    return "ohne " + _liste(teile + ["die meisten Staatsverträge samt Geltungsbereich"])


def ris_link(e: dict) -> str:
    applikation = "Bundesnormen" if e["kreis"] == "Bund" else LAENDER_APPLIKATION[e["kreis"]]
    return f"https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage={applikation}&Gesetzesnummer={e['gesetzesnummer']}"


def _zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def seite(z: dict, katalog: dict, gesetze: list[dict]) -> str:
    """Der Block `<!-- KATALOGE -->` der Seite „Karte“ (Markdown mit HTML-Tabellen)."""
    ganz = {(g["kreis"], g["gesetzesnummer"]): g["dokumente"] for g in gesetze}

    def prozent(a: dict) -> str:
        return f"{100 * a['x'] / a['n']:.2f}".replace(".", ",") + " %"

    def tabelle(zeilen: list[dict], titel: str) -> str:
        kopf = "<tr><th>Gesetz oder Verordnung</th><th>Was</th><th>Bestimmungen</th><th>Warum</th></tr>"
        rumpf = "".join(
            f'<tr><td><a href="{escape(ris_link(e))}">{escape(e["titel"])}</a></td><td>{escape(e["bezeichnung"])}</td>'
            f'<td>{"etwa " if e["grundlage"] == "schaetzung" else ""}{e["zahl"]} von {ganz[schluessel(e)]}</td>'
            f'<td>{escape(e["begruendung"])}</td></tr>'
            for e in sorted(zeilen, key=lambda e: (-e["zahl"], e["titel"], e["bezeichnung"])))
        vorschriften = len({schluessel(e) for e in zeilen})
        return (f"<details><summary>{titel}: {vorschriften} Vorschriften, {_zahl(sum(e['zahl'] for e in zeilen))} Bestimmungen</summary>"
                f"<table><thead>{kopf}</thead><tbody>{rumpf}</tbody></table></details>")

    abgezogen = [e for e in katalog["eintraege"] if e["status"] == "eingestuft"]
    offen = [e for e in katalog["eintraege"] if e["status"] != "eingestuft"]
    abzug = []
    arten = [name for name, zahl in (("Katalogen", z["katalog"]), ("Vordrucken", z["vordruck"])) if zahl]
    if arten:
        abzug.append(f"{_zahl(z['katalog'] + z['vordruck'])} Bestimmungen aus {_liste(arten)}")
    abzug.append(f"{_zahl(z['vertraege'])} aus Staatsverträgen und Kundmachungen über ihren Geltungsbereich")
    im_ziel = list(dict.fromkeys(e["anzeige"] for e in katalog["staatsvertraege_im_ziel"]))
    teile = [
        f"**Anteil am Regelungsgehalt (Ziel): {prozent(z['gehalt'])}** ({_zahl(z['gehalt']['x'])} von {_zahl(z['gehalt']['n'])} "
        f"Bestimmungen). **Anteil an allen Bestimmungen: {prozent(z['alle'])}** ({_zahl(z['alle']['x'])} von {_zahl(z['alle']['n'])}).",
        f"Für den Regelungsgehalt abgezogen sind {_liste(abzug)}. Von den Staatsverträgen zählt trotzdem mit, was im "
        f"Verfassungsrang steht und hier geprüft ist: {_liste(im_ziel)}.",
    ]
    tafeln = [e for e in abgezogen if e.get("rahmen_offen") == "Stundentafel"]
    if tafeln:
        teile.append("In den abgezogenen Lehrplan-Anlagen stehen neben dem Lehrstoff auch Stundentafeln (bisher nur in Stichproben "
                     "gesehen). Gezählt wird je Bestimmung im RIS: Eine Anlage mit Stundentafel und Lehrstoff ist eine Bestimmung und "
                     "bleibt Katalog. Die Stundentafeln sind trotzdem zu formalisieren; das ist noch offen.")
    for grundlage, titel in (("dokumentliste", "Lehrpläne und andere Kataloge (Zahl im RIS gezählt)"),
                             ("schaetzung", "Ausbildungsordnungen der Lehrberufe (Zahl geschätzt: zwei Bestimmungen je Verordnung)")):
        zeilen = [e for e in abgezogen if e["grundlage"] == grundlage]
        if zeilen:
            teile.append(tabelle(zeilen, titel))
    if offen:
        teile.append("Anlagen mit gemischtem Inhalt und Vordrucke zählen voll zum Regelungsgehalt, bis sie einzeln geprüft sind; "
                     "die Zahl in der Tabelle ist die Höchstzahl, die abgezogen werden könnte.")
        teile.append(tabelle(offen, "Noch nicht aufgeteilt"))
    if katalog.get("bekannte_luecken"):
        liste = ", ".join(f'<a href="{escape(ris_link(e))}">{escape(e["titel"])}</a>' for e in katalog["bekannte_luecken"])
        teile.append(f"Noch ohne Zahl, weil nicht geprüft (sie zählen voll): {liste}.")
    return "\n\n".join(teile)


def pruefe(katalog: dict, gesetze: list[dict], im_modell: dict[tuple[str, str], int], normen: list[dict],
           wurzel: Path = ROOT) -> list[str]:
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

    gesehen: set[tuple] = set()
    summe: dict[tuple[str, str], int] = {}
    abgezogen: dict[tuple[str, str], int] = {}
    for e in katalog["eintraege"]:
        g = kopf(e, PFLICHT)
        if g is None:
            continue
        k = schluessel(e)
        wer = f"{k[0]} {k[1]}"
        if (k, e["bezeichnung"]) in gesehen:
            fehler.append(f"{wer}: doppelter Eintrag {e['bezeichnung']!r} in eintraege")
        gesehen.add((k, e["bezeichnung"]))
        for feld, werte in (("art", ARTEN), ("grundlage", GRUNDLAGEN), ("status", STATUS)):
            if e[feld] not in werte:
                fehler.append(f"{wer}: {feld} muss eines von {', '.join(werte)} sein")
        if not isinstance(e["zahl"], int) or not 0 < e["zahl"] < g["dokumente"]:
            fehler.append(f"{wer}: Zahl {e['zahl']} muss zwischen 1 und {g['dokumente'] - 1} liegen (Bestimmungen des Gesetzes)")
            continue
        summe[k] = summe.get(k, 0) + e["zahl"]
        if summe[k] > g["dokumente"]:
            fehler.append(f"{wer}: alle Einträge zusammen ({summe[k]}) sind mehr als die {g['dokumente']} Bestimmungen des Gesetzes")
        if e["status"] != "eingestuft":
            continue
        if vertrag(g):
            fehler.append(f"{wer}: Staatsverträge zählen ohnehin nicht zum Regelungsgehalt")
        abgezogen[k] = abgezogen.get(k, 0) + e["zahl"]
        if im_modell.get(k, 0) + abgezogen[k] > g["dokumente"]:
            fehler.append(f"{wer}: {im_modell.get(k, 0)} Bestimmungen im Modell und {abgezogen[k]} eingestuft sind zusammen mehr als "
                          f"{g['dokumente']}; eine eingestufte Bestimmung darf nicht als formalisiert zählen")
        if e["bezeichnung"].startswith("Anl"):
            # `anlagen` (z. B. ["1", "2"]) grenzt den Eintrag ein; ohne das Feld sind alle Anlagen des Gesetzes gemeint
            anl = [n["nummer"] for n in normen if (n.get("land") or "Bund", n["gesetzesnummer"]) == k and n["art"].startswith("Anl")
                   and ("anlagen" not in e or n["nummer"] in e["anlagen"])]
            if anl:
                fehler.append(f"{wer}: Anlagen sind als {e['art']} eingestuft, stand/ führt aber Anlage {', '.join(anl)}")

    vertraege: set[tuple[str, str]] = set()
    for e in katalog["staatsvertraege_im_ziel"]:
        g = kopf(e, PFLICHT_VERTRAG)
        if g is None:
            continue
        k = schluessel(e)
        wer = f"{k[0]} {k[1]}"
        if k in vertraege:
            fehler.append(f"{wer}: doppelter Eintrag in staatsvertraege_im_ziel")
        vertraege.add(k)
        if not vertrag(g):
            fehler.append(f"{wer}: ist laut RIS-Typ kein Staatsvertrag")
        if "bestimmungen" not in e:
            continue
        nummern = [b.get("dokumentnummer") for b in e["bestimmungen"]]
        if not nummern or len(set(nummern)) != len(nummern) or len(nummern) > g["dokumente"]:
            fehler.append(f"{wer}: bestimmungen leer, doppelt oder mehr als das Gesetz hat")
        texte = []
        for pfad in e.get("beleg") or []:
            if (wurzel / pfad).is_file():
                texte.append((wurzel / pfad).read_text(encoding="utf-8"))
            else:
                fehler.append(f"{wer}: Beleg {pfad} fehlt")
        for nummer in nummern:
            if not any(f'"{nummer}"' in t or f"`{nummer}`" in t for t in texte):
                fehler.append(f"{wer}: {nummer} steht in keinem Beleg")

    for e in katalog.get("bekannte_luecken", []):
        kopf(e, PFLICHT_LUECKE)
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
    print(json.dumps(kennzahlen(gesetze, dk.anzahl, katalog, dk.dokumente), ensure_ascii=False))
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
