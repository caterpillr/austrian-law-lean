#!/usr/bin/env python3
"""Die Seite site/formvorschriften.md gegen `Formvorschriften/Uebersicht.lean`: Die Zellen ‚Welche Form‘ und ‚Und ohne die Form?‘
stehen wörtlich in `zellen_form` und `zellen_folge`; jede Zeile, jeder Link und der Text außerhalb der Tabellen, die Antworten
in `Fragen/Formvorschriften.lean` und der Kurztext in site/build.py sind zusätzlich festgehalten (Prüfsummen), die Knotentexte
des Testamentsbaums gegen `DiagrammTestament.lean` geprüft. `--summen` gibt die Prüfsummen neu aus (vorher am RIS nachlesen)."""
import hashlib
import json
import pathlib
import re
import sys
from xml.etree import ElementTree

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/formvorschriften.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Formvorschriften/Uebersicht.lean").read_text(encoding="utf-8")

KOPF = "| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |"
TABELLEN = ["Kaufen, Leihen, Bürgen", "Wohnen und Grundstück", "Familie, Erbe, Vorsorge", "Arbeit und Lehre", "Verein und Firma",
            "Behörde und Gericht"]
# Zeilenzahl je Tabelle, in Seitenreihenfolge (zusammen die Zahl der Zeilen des Moduls).
ANZAHL = [9, 9, 10, 5, 5, 6]
KURZTEXT = ('("site/formvorschriften.md", "formvorschriften.html", "Formvorschriften", '
            '"Mündlich, unterschrieben oder beim Notar: welche Form das Gesetz verlangt."),')

# SHA-256 (10 Stellen) je Tabellenzeile und des Textes außerhalb der Tabellen.
SOLL_ZEILEN: list[str] = ['bc8ead2799', '427440c7e2', '3a11e7cf41', '816e24f6cb', '6be087bbc2', 'ce74e5bd7a', '27e3565ef3', '446b89f9c7', '24ff388560', '427f42f025', '3270b580d9', 'b3685bc0b8', '675a8b3b27', '8e66812577', '0d6b1dce91', 'e6646c6c39', '0d4a8bc5c8', 'ed61439c08', '527d4046b7', '3ecfc00e0b', '2998d74645', 'bec2794fd9', '5bf17d35b3', '1e496d3212', '273911a2b5', '97971fb21a', '8b93788d3e', 'fd473c166d', 'aaf01c6bc8', '3cd15102d2', '3bd5803ddd', '61199ea32d', '2d9f4e3f3a', '087f6207bb', 'c7be5d3ca0', 'b66cf37483', 'edf477e7a5', '1b5553f687', '3ca7dca435', 'b09f77fdbd', '49a658b141', '21fbe3f9ee', '0f3b5d7c51', '98370fd1aa']
SOLL_REST = "05131758f1"

SOLL_FRAGEN = "99b4c41cf2"

ZEILE = re.compile(r"^\|(?!---)")


def kurz(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:10]


def texte(name: str) -> list[str]:
    m = re.search(r"theorem " + name + r" : Zeile\.alle\.map \w+ =\s*\[(.*?)\]\s*:= by", MODUL, re.S)
    assert m, f"{name} nicht gefunden"
    return [json.loads('"' + x + '"') for x in re.findall(r'"((?:[^"\\]|\\.)*)"', m.group(1))]


def baumtexte() -> dict[str, list[str]]:
    """Knotentext je Knotenkennung aus DiagrammTestament.lean, in Zeilen."""
    lean = (ROOT / "AustrianLawLean/Formvorschriften/DiagrammTestament.lean").read_text(encoding="utf-8")
    soll = {m.group(1): json.loads('"' + m.group(2) + '"') for m in
            re.finditer(r'def frag\w+ : Frage := ⟨"(\w+)", "((?:[^"\\]|\\.)*)"', lean)}
    block = re.search(r"def Blatt\.text : Blatt → String\n((?:  \| .*\n)+)", lean)
    assert block
    ids = dict(re.findall(r'\.(\w+) => "(b-[a-z]+)"', lean))
    for name, text in re.findall(r'\| \.(\w+) => "((?:[^"\\]|\\.)*)"', block.group(1)):
        soll[ids[name]] = json.loads('"' + text + '"')
    soll.pop("b-pruefen")  # nur Ergebnis bei unbekannter Antwort, nicht gezeichnet
    return {k: v.split("\n") for k, v in soll.items()}


def baumpruefung(fehler: list[str]) -> None:
    soll = baumtexte()
    dot = (ROOT / "site/dot/testament-form.dot").read_text(encoding="utf-8")
    knoten = {k: json.loads('"' + v + '"').split("\n") for k, v in
              re.findall(r'^  "([\w-]+)" \[label="((?:[^"\\]|\\.)*)"', dot, re.M)}
    if knoten != soll:
        fehler.append("testament-form.dot: Knotentexte weichen von DiagrammTestament.lean ab")
    svg = ElementTree.parse(ROOT / "site/dot/testament-form.svg")
    ns = "{http://www.w3.org/2000/svg}"
    bild = {}
    for g in svg.iter(ns + "g"):
        if g.get("class") == "node":
            bild[g.findtext(ns + "title")] = [t.text for t in g.iter(ns + "text")]
    if bild != soll:
        fehler.append("testament-form.svg: Knotentexte weichen von DiagrammTestament.lean ab")


def main() -> int:
    fehler: list[str] = []
    zeilen = SEITE.split("\n")
    daten = [z for z in zeilen if ZEILE.match(z) and z != KOPF]
    koepfe = [z for z in zeilen if z == KOPF]
    ueberschriften = [z[3:] for z in zeilen if z.startswith("## ")]
    if ueberschriften[:6] != TABELLEN:
        fehler.append(f"Überschriften: {ueberschriften}")
    if len(koepfe) != 6 or SEITE.count("|---|---|---|---|") != 6:
        fehler.append("Kopfzeilen der sechs Tabellen stimmen nicht")
    zahlen = [len([z for z in ab.split("\n") if ZEILE.match(z) and z != KOPF]) for ab in SEITE.split("\n## ")[1:7]]
    if zahlen != ANZAHL:
        fehler.append(f"Zeilen je Tabelle {zahlen}, erwartet {ANZAHL}")

    rest = "\n".join(z for z in zeilen if not (ZEILE.match(z) and z != KOPF))
    if "--summen" in sys.argv:
        print("SOLL_ZEILEN: list[str] =", [kurz(z) for z in daten])
        print(f'SOLL_REST = "{kurz(rest)}"')
        fragen = (ROOT / "AustrianLawLean/Fragen/Formvorschriften.lean").read_text(encoding="utf-8")
        print(f'SOLL_FRAGEN = "{kurz(fragen)}"')
        return 0

    formen, folgen = texte("zellen_form"), texte("zellen_folge")
    namen = re.search(r"def Zeile\.alle : List Zeile :=\s*\[(.*?)\]", MODUL, re.S)
    assert namen
    namen = [x.strip().lstrip(".") for x in namen.group(1).split(",")]
    if not (len(daten) == len(formen) == len(folgen) == len(namen) == sum(ANZAHL)):
        fehler.append(f"Zeilen: Seite {len(daten)}, Formen {len(formen)}, Folgen {len(folgen)}, Namen {len(namen)}")
    for name, form, folge, zeile in zip(namen, formen, folgen, daten):
        zellen = [c.strip() for c in zeile.strip("|").split("|")]
        if len(zellen) != 4:
            fehler.append(f"{name}: {len(zellen)} Zellen")
            continue
        if zellen[1] != form:
            fehler.append(f"{name}: Form '{zellen[1]}', Modul '{form}'")
        if zellen[2] != folge:
            fehler.append(f"{name}: ohne Form '{zellen[2]}', Modul '{folge}'")

    if [kurz(z) for z in daten] != SOLL_ZEILEN:
        anders = [i for i, z in enumerate(daten) if i >= len(SOLL_ZEILEN) or kurz(z) != SOLL_ZEILEN[i]]
        fehler.append(f"Prüfsummen je Zeile abweichend bei Zeilen {anders} (Anzahl {len(daten)}/{len(SOLL_ZEILEN)})")
    if kurz(rest) != SOLL_REST:
        fehler.append("Text außerhalb der Tabellen geändert (Prüfsumme)")

    for ziel in re.findall(r"\]\(([^)]+)\)", SEITE):
        if ziel.startswith("AustrianLawLean/") and not (ROOT / ziel).is_file():
            fehler.append(f"Modul fehlt: {ziel}")
        elif ziel.startswith("http") and not re.fullmatch(
                r"https://www\.ris\.bka\.gv\.at/Dokumente/Bundesnormen/(NOR\d+)/\1\.html", ziel):
            fehler.append(f"RIS-Adresse: {ziel}")
    stand = "".join(p.read_text(encoding="utf-8") for p in (ROOT / "stand").glob("*.json"))
    for nor in set(re.findall(r"NOR\d+", SEITE)):
        if nor not in stand:
            fehler.append(f"{nor} nicht in stand/")
    fragen = (ROOT / "AustrianLawLean/Fragen/Formvorschriften.lean").read_text(encoding="utf-8")
    if "--summen" not in sys.argv and kurz(fragen) != SOLL_FRAGEN:
        fehler.append("Fragen/Formvorschriften.lean geändert (Prüfsumme)")
    baumpruefung(fehler)
    for datei, muster in [("site/build.py", KURZTEXT),
                          ("site/build.py", '"Formvorschriften": 4,'),
                          ("tools/DotExport.lean", '("testament-form", Formvorschriften.DiagrammTestament.diagramm),')]:
        if muster not in (ROOT / datei).read_text(encoding="utf-8"):
            fehler.append(f"{datei}: '{muster}' fehlt")
    if "<!-- SVG:testament-form|" not in SEITE:
        fehler.append("Bild testament-form fehlt")

    if fehler:
        print("\n".join("FEHLER " + f for f in fehler))
        return 1
    print(f"OK: {len(daten)} Zeilen der Seite formvorschriften passen zum Modul")
    return 0


if __name__ == "__main__":
    sys.exit(main())
