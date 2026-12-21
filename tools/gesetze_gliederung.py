#!/usr/bin/env python3
"""Holt Gliederung und Überschriften der Bundesgesetze aus dem RIS für die Webseite „Gesetze“ (alle Gesetze der Tabellen haben eine Seite).

    python3 tools/gesetze_gliederung.py abholen [--gesetz ABGB | --fehlende] [--datum JJJJ-MM-TT] [--cache VERZ]
    python3 tools/gesetze_gliederung.py pruefen [--gesetz ABGB]

`abholen` holt je Gesetz aus `site/gesetze/liste.json` (Standard: alle; `--gesetz` wählt eines, `--fehlende` nur die ohne Datei, die kleinsten zuerst) die Liste aller an `--datum` geltenden Dokumente
(OGD-API v2.6, `tools/ris.py geltende_bestimmungen`) und danach je Dokument einmal das Xml (`NOR….xml`): Die
Metadaten der Suche enthalten weder die Überschrift eines Paragraphen noch die Gliederung, beide stehen nur im Text
(`<ueberschrift typ="para">` für die Überschrift, `typ="g1"`, `"g2"`, … für Teil, Hauptstück, Abschnitt; sie stehen
im Dokument des ersten Paragraphen der Einheit). Jede Abfrage geht über die höfliche HTTP-Schicht (`tools/hoeflich.py`,
1 s Pause, nie parallel). Der Lauf ist wiederaufnehmbar: Je Dokument liegt eine kleine Datei im Zwischenspeicher
(Standard `.ris-cache/gesetze/`, nicht im Repo); nur fehlende Dokumente werden geholt. Das Ergebnis ist
`site/gesetze/<dateiname>.json` (eine Zeile je Dokument; `dateiname` ist das Kürzel, wenn es nur Buchstaben ohne Umlaut, Ziffern, Leerzeichen,
Punkt und Bindestrich enthält, sonst der Seitenname). Nie im Gate und nie in der CI: rund eine Abfrage je Dokument (alle Bundesgesetze der
Tabellen zusammen rund 40 000), also einmal und mit Zwischenspeicher.

`pruefen` ist die Offline-Prüfung dieser Dateien (Aufbau, eindeutige Dokumentnummern, Zahl gleich dem Kopf, Zahl
gleich `site/umfang.json`); sie läuft im Gate über `verify/test_gesetze.py`. Dazu meldet sie als Warnung (kein Fehler) Überschriften ohne
Gliederungswort, die mitten in einer Einheit auf der obersten Ebene landen (`warnungen`).

Ein weiteres Gesetz aufnehmen: Eintrag in `site/gesetze/liste.json` (kurz, gesetzesnummer, titel; das Kürzel ist eindeutig), danach
`python3 tools/gesetze_gliederung.py abholen --gesetz <kurz>`; Seiten und Tabelle entstehen beim Bau (`tools/gesetze_seite.py`).
Nur Bundesrecht.

Quelle: RIS, https://www.ris.bka.gv.at, CC BY 4.0. Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import functools
import json
import re
import sys
import xml.etree.ElementTree as ET
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ris  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
AUSGABE = ROOT / "site" / "gesetze"
CACHE = zwischenspeicher.schreibziel() / "gesetze"  # im Worktree der des Haupt-Checkouts
QUELLE = "RIS, https://www.ris.bka.gv.at, CC BY 4.0; OGD-API v2.6, Applikation BrKons, Fassung.FassungVom"
NS = "{http://www.bka.gv.at}"
LISTE = AUSGABE / "liste.json"
UMFANG = ROOT / "site" / "umfang.json"


def gesetze_liste(datei: Path = LISTE) -> list[dict]:
    """Die Gesetze mit Detailseite aus `site/gesetze/liste.json` (Reihenfolge = Reihenfolge der Seite)."""
    return json.loads(datei.read_text(encoding="utf-8"))["gesetze"]


_UMLAUTE = str.maketrans({"ä": "ae", "ö": "oe", "ü": "ue", "ß": "ss", "Ä": "Ae", "Ö": "Oe", "Ü": "Ue"})


def seitenname(kurz: str) -> str:
    """Name der Seite (und, bei Namen mit Sonderzeichen, der Datei) eines Gesetzes: nur a–z, 0–9 und Bindestrich, Umlaute
    umschrieben, höchstens 80 Zeichen („EStG 1988“ → „estg-1988“, „AÜG“ → „aueg“). Muss je Gesetz eindeutig sein
    (`verify/test_gesetze.py`)."""
    t = re.sub(r"[^a-z0-9]+", "-", kurz.translate(_UMLAUTE).lower()).strip("-")
    return t[:80].rstrip("-")


def dateiname(kurz: str) -> str:
    """Dateiname (ohne `.json`) in `site/gesetze/` und im Zwischenspeicher: das Kürzel selbst, wenn es nur Buchstaben ohne Umlaut,
    Ziffern, Leerzeichen, Punkt und Bindestrich enthält („BDG 1979“), sonst der Seitenname."""
    if re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9 .\-]{0,59}", kurz):
        return kurz
    return seitenname(kurz)


def gesetze_dict(datei: Path = LISTE) -> dict[str, tuple[str, str]]:
    """Kurzname -> (Gesetzesnummer, Titel)."""
    return {g["kurz"]: (g["gesetzesnummer"], g["titel"]) for g in gesetze_liste(datei)}


GLIEDERUNG_TYP = re.compile(r"^(g\d+|art|ueber\d*)$")


def doc_url(nor: str) -> str:
    return f"https://ogd.ris.bka.gv.at/Dokumente/Bundesnormen/{nor}/{nor}.xml"


def leer_zu_text(s: str) -> str:
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()


def text_aus_xml(raw: bytes) -> tuple[str, list[list[str]]]:
    """Überschrift des Paragraphen und Gliederungsüberschriften aus dem Xml eines RIS-Dokuments.

    Nach der Zeile „Text“ (`<ueberschrift typ="titel">`) und vor der nächsten `typ="titel"`-Überschrift (Anmerkung,
    Datum, …) stehen die Gliederungsüberschriften (`g1`, `g2`, … sowie `art` für „Artikel 15“) und die Überschrift
    des Paragraphen (`para`). Eine Überschrift gibt es nicht überall (viele Paragraphen des ABGB haben keine);
    mehrere `para`-Überschriften (etwa Hinweise „(Anm.: …)“) werden mit „ | “ verbunden."""
    wurzel = ET.fromstring(raw)
    drin = False
    gliederung: list[list[str]] = []
    para: list[str] = []
    for el in wurzel.iter(NS + "ueberschrift"):
        t = leer_zu_text("".join(el.itertext()))
        typ = el.get("typ") or ""
        if typ == "titel":
            drin = t == "Text"
            continue
        if not drin or not t:
            continue
        if typ == "para":
            para.append(t)
        else:
            gliederung.append([typ, t])
    return " | ".join(para), gliederung


def liste_holen(gesetzesnummer: str, datum: str) -> list[dict]:
    """Alle geltenden Dokumente eines Gesetzes: Bezeichnung, Dokumentnummer, Dokumenttyp, Kurztitel."""
    docs = ris.geltende_bestimmungen(gesetzesnummer, datum, None)
    aus = []
    for d in docs:
        allg, k = ris.meta(d)
        aus.append({"nr": ris.bezeichnung(d), "nor": d["Data"]["Metadaten"]["Technisch"]["ID"],
                    "typ": k.get("Dokumenttyp", ""), "titel": (allg.get("Kurztitel") or "").strip()})
    return aus


def dokument_holen(nor: str, cache: Path) -> dict:
    """Überschrift und Gliederung eines Dokuments, aus dem Zwischenspeicher oder (einmal) aus dem RIS."""
    f = cache / f"{nor}.json"
    vorhanden = f if f.exists() else zwischenspeicher.finde(f"gesetze/{nor}.json")  # auch der des Worktrees
    if vorhanden is not None:
        return json.loads(vorhanden.read_text(encoding="utf-8"))
    ueberschrift, gliederung = text_aus_xml(ris.get(doc_url(nor)))
    ergebnis = {"u": ueberschrift, "g": gliederung}
    f.write_text(json.dumps(ergebnis, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    return ergebnis


def von_hand_gesetzt(datei: Path) -> set[tuple[str, str]]:
    """(Dokumentnummer, Text) der Überschriften, die in der bisherigen Datei von Hand auf `g1min` gesetzt sind (siehe `warnungen`).
    Eine neue Abholung überschreibt die Datei und übernimmt diese Markierungen, solange die Überschrift gleich bleibt.
    Die Marken stehen nur in der Datei unter `site/gesetze/` (der Zwischenspeicher hält das RIS-Original); ändert das RIS den Text oder wird
    die Datei gelöscht, ist die Marke weg und `pruefen` warnt wieder."""
    if not datei.exists():
        return set()
    try:
        alt = json.loads(datei.read_text(encoding="utf-8"))["eintraege"]
    except (ValueError, KeyError):
        return set()
    return {(e[1], text) for e in alt for typ, text in e[4] if typ == "g1min"}


def abholen_gesetz(kurz: str, datum: str, cache: Path, aus: Path) -> None:
    nummer, titel = gesetze_dict()[kurz]
    cache.mkdir(parents=True, exist_ok=True)
    lf = cache / f"{dateiname(kurz)}-liste-{datum}.json"
    if lf.exists():
        liste = json.loads(lf.read_text(encoding="utf-8"))
    else:
        liste = liste_holen(nummer, datum)
        lf.write_text(json.dumps(liste, ensure_ascii=False), encoding="utf-8")
    fehlend = [d for d in liste if not (cache / f"{d['nor']}.json").exists()
               and zwischenspeicher.finde(f"gesetze/{d['nor']}.json") is None]
    print(f"{kurz}: {len(liste)} Dokumente, {len(fehlend)} noch zu holen", flush=True)
    for i, d in enumerate(liste):
        dokument_holen(d["nor"], cache)
        if (i + 1) % 100 == 0:
            print(f"  {kurz}: {i + 1}/{len(liste)}", flush=True)
    zeilen = []
    zwischen = von_hand_gesetzt(aus / f"{dateiname(kurz)}.json")
    for d in liste:
        x = dokument_holen(d["nor"], cache)
        g = [["g1min" if t == "g1" and (d["nor"], text) in zwischen else t, text] for t, text in x["g"]]
        zeilen.append(json.dumps([d["nr"], d["nor"], d["typ"], x["u"], g], ensure_ascii=False,
                                 separators=(",", ":")))
    kopf = {"kurz": kurz, "gesetzesnummer": nummer, "titel": titel, "stand": datum, "quelle": QUELLE,
            "anzahl": len(liste)}
    text = json.dumps(kopf, ensure_ascii=False)[:-1] + ',"eintraege":[\n' + ",\n".join(zeilen) + "\n]}\n"
    aus.mkdir(parents=True, exist_ok=True)
    (aus / f"{dateiname(kurz)}.json").write_text(text, encoding="utf-8")
    print(f"{kurz}: site/gesetze/{dateiname(kurz)}.json geschrieben ({len(text)} Byte)", flush=True)


# --- Lesen und Prüfen (offline, auch von site/build.py genutzt) ---------------------------------------


def laden(kurz: str, verzeichnis: Path = AUSGABE) -> dict:
    """Liest `site/gesetze/<kurz>.json`; jeder Eintrag wird ein Wörterbuch (`nr`, `nor`, `typ`, `u`, `g`)."""
    d = json.loads((verzeichnis / f"{dateiname(kurz)}.json").read_text(encoding="utf-8"))
    d["eintraege"] = [dict(zip(("nr", "nor", "typ", "u", "g"), e)) for e in d["eintraege"]]
    return d


@functools.lru_cache(maxsize=2)
def _json_aus_bytes(roh: bytes):
    """JSON aus dem Inhalt einer Datei, der letzte Inhalt bleibt im Speicher (`site/umfang.json` ist fast 3 MB und wird für jedes der
    rund 370 Gesetze in `pruefe` gebraucht). Zwischengespeichert nach Inhalt, nicht nach Zeitstempel: ändert sich die Datei, wird neu gelesen.
    Der Aufrufer ändert das Ergebnis nicht."""
    return json.loads(roh.decode("utf-8"))


def pruefe(kurz: str, verzeichnis: Path = AUSGABE, umfang: Path | None = ROOT / "site" / "umfang.json") -> list[str]:
    """Fehlerliste der Datei eines Gesetzes (leer = in Ordnung)."""
    fehler: list[str] = []
    datei = verzeichnis / f"{dateiname(kurz)}.json"
    if not datei.exists():
        return [f"{datei.name}: fehlt"]
    try:
        d = laden(kurz, verzeichnis)
    except (ValueError, TypeError, KeyError) as e:
        return [f"{datei.name}: nicht lesbar ({e})"]
    nummer, _ = gesetze_dict().get(kurz, (None, None))
    if d.get("kurz") != kurz or d.get("gesetzesnummer") != nummer:
        fehler.append(f"{kurz}: Kopf (kurz, gesetzesnummer) passt nicht")
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", str(d.get("stand", ""))):
        fehler.append(f"{kurz}: stand fehlt oder ist kein Datum")
    es = d["eintraege"]
    if d.get("anzahl") != len(es):
        fehler.append(f"{kurz}: anzahl {d.get('anzahl')} ≠ {len(es)} Einträge")
    nors = [e["nor"] for e in es]
    if len(set(nors)) != len(nors):
        fehler.append(f"{kurz}: Dokumentnummern nicht eindeutig")
    for e in es:
        if not re.fullmatch(r"NOR\d{8}", str(e["nor"])):
            fehler.append(f"{kurz}: ungültige Dokumentnummer {e['nor']!r}")
        if not isinstance(e["g"], list) or any(not (isinstance(g, list) and len(g) == 2) for g in e["g"]):
            fehler.append(f"{kurz} {e['nor']}: Gliederung ist keine Liste von Paaren")
        if not e["nr"]:
            fehler.append(f"{kurz} {e['nor']}: Bezeichnung (§ oder Artikel) fehlt")
    if umfang is not None and umfang.exists():
        u = _json_aus_bytes(umfang.read_bytes())
        soll = next((g["dokumente"] for g in u["gesetze"]
                     if g["kreis"] == "Bund" and g["gesetzesnummer"] == nummer), None)
        # Die Zählung der Karte (site/umfang.json) und die Liste können an verschiedenen Tagen geholt sein;
        # eine kleine Abweichung ist erlaubt, eine große (mehr als 2 %) nicht.
        if soll is not None and abs(soll - len(es)) > max(3, soll // 50):
            fehler.append(f"{kurz}: {len(es)} Einträge, aber site/umfang.json zählt {soll}")
    return fehler


def warnungen(kurz: str, verzeichnis: Path = AUSGABE) -> list[str]:
    """Hinweise (keine Fehler) zur Gliederung eines Gesetzes. Eine Überschrift ohne Gliederungswort („Teil“, „Titel“, …), die mitten in einer
    offenen Einheit steht und trotzdem eine Einheit auf der obersten Ebene beginnt, ist meist ein Zwischentitel, den das RIS als `g1`
    führt (UGB § 115 „Geschäftsführung durch mehrere Gesellschafter;“ im Zweiten Titel): Die Zahlen der Einheiten darüber werden dann zu
    klein. Abhilfe: in der Datei den Typ auf `g1min` setzen (Gliederungspunkt unterhalb der offenen Einheit), nachdem die Stelle im RIS
    angesehen wurde (höchstens 1 Abruf je Sekunde)."""
    import gesetze_seite   # (gesetze_seite importiert dieses Modul)
    wurzel = gesetze_seite.gliederung_bauen(laden(kurz, verzeichnis)["eintraege"])
    if not wurzel.verrutscht:
        return []
    beispiele = "; ".join(f"{nr}: „{text[:50]}“" for nr, text in wurzel.verrutscht[:3])
    return [f"{kurz}: {len(wurzel.verrutscht)} Überschrift(en) ohne Gliederungswort in einer offenen Einheit stehen auf der obersten Ebene "
            f"(Typ `g1min` setzen, wenn es ein Zwischentitel ist), zum Beispiel {beispiele}"]


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("befehl", choices=["abholen", "pruefen"])
    ap.add_argument("--gesetz", help="nur dieses Gesetz (Kürzel aus site/gesetze/liste.json; Standard: alle)")
    ap.add_argument("--fehlende", action="store_true",
                    help="nur Gesetze ohne Datei in site/gesetze/, die kleinsten zuerst (Größe nach site/umfang.json); so wird ein "
                         "abgebrochener Lauf über alle Gesetze wieder aufgenommen")
    ap.add_argument("--datum", default=date.today().isoformat(), help="Fassung vom (Standard: heute)")
    ap.add_argument("--cache", default=str(CACHE))
    ap.add_argument("--aus", default=str(AUSGABE))
    a = ap.parse_args()
    bekannt = list(gesetze_dict(Path(a.aus) / "liste.json"))
    if a.gesetz and a.gesetz not in bekannt:
        ap.error(f"{a.gesetz} steht nicht in {Path(a.aus) / 'liste.json'} ({', '.join(bekannt)})")
    welche = [a.gesetz] if a.gesetz else bekannt
    if a.fehlende:
        groesse = {g["gesetzesnummer"]: g["dokumente"] for g in json.loads(UMFANG.read_text(encoding="utf-8"))["gesetze"]
                   if g["kreis"] == "Bund"}
        nummern = {k: n for k, (n, _) in gesetze_dict(Path(a.aus) / "liste.json").items()}
        welche = sorted((k for k in welche if not (Path(a.aus) / f"{dateiname(k)}.json").exists()),
                        key=lambda k: (groesse.get(nummern[k], 0), k))
    if a.befehl == "abholen":
        for kurz in welche:
            abholen_gesetz(kurz, a.datum, Path(a.cache), Path(a.aus))
        return 0
    fehler = [f for kurz in welche for f in pruefe(kurz, Path(a.aus))]
    for kurz in welche:
        for w in warnungen(kurz, Path(a.aus)):
            print("WARNUNG:", w, file=sys.stderr)
    for f in fehler:
        print("FEHLER:", f, file=sys.stderr)
    if not fehler:
        print(f"OK: {', '.join(welche)}")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
