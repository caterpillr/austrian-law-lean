#!/usr/bin/env python3
"""Die Tabellen der Seite site/formvorschriften.md gegen `Formvorschriften/Uebersicht.lean`: Welche Form und was ohne sie gilt
stehen in `formen_tabelle` und `folgen_tabelle`; jede Zeile, jeder Link und der Text außerhalb der Tabellen sind zusätzlich
mit Prüfsummen festgehalten. `--summen` gibt die Prüfsummen neu aus (vorher am RIS nachlesen)."""
import hashlib
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEITE = (ROOT / "site/formvorschriften.md").read_text(encoding="utf-8")
MODUL = (ROOT / "AustrianLawLean/Formvorschriften/Uebersicht.lean").read_text(encoding="utf-8")

KOPF = "| Was | Welche Form | Und ohne die Form? | Gesetz und Modell |"
TABELLEN = ["Kaufen, Leihen, Bürgen", "Wohnen und Grundstück", "Familie, Erbe, Vorsorge", "Arbeit und Lehre", "Verein und Firma",
            "Behörde und Gericht"]
# Zeilenzahl je Tabelle, in Seitenreihenfolge (zusammen die Zahl der Zeilen des Moduls).
ANZAHL = [8, 9, 9, 5, 5, 4]
# Zusätze hinter der Bezeichnung der Form, die nur auf der Seite stehen.
ZUSATZ = {"onlineBestellung": " (Knopf)"}

# SHA-256 (10 Stellen) je Tabellenzeile und des Textes außerhalb der Tabellen.
SOLL_ZEILEN: list[str] = ['bc8ead2799', '427440c7e2', '2a5cec50b9', 'c77b088b01', 'ce74e5bd7a', '27e3565ef3', '446b89f9c7', '24ff388560', '427f42f025', 'a75fabce54', 'ddc60cec3b', '675a8b3b27', '8e66812577', '0d6b1dce91', '92ac7818f5', '0d4a8bc5c8', 'ed61439c08', '4986e9bd4d', 'cd359bfb67', '2998d74645', 'bec2794fd9', '5bf17d35b3', '1e496d3212', '97971fb21a', '94edaeec72', '318d7afa07', 'aaf01c6bc8', 'd51771b57d', '2699c66a05', '61199ea32d', 'b214e78755', 'b3a80e14c4', 'c7be5d3ca0', 'b66cf37483', 'edf477e7a5', '1b5553f687', '3631d5b4ec', '17e2cb99c4', '0505e4eb2b', '0f3b5d7c51']
SOLL_REST = "a822a88c54"

ZEILE = re.compile(r"^\|(?!---)")


def kurz(text: str) -> str:
    return hashlib.sha256(text.encode("utf-8")).hexdigest()[:10]


def liste(name: str) -> list[str]:
    m = re.search(r"theorem " + name + r" : Zeile\.alle\.map \w+ =\s*\[(.*?)\]\s*:= by", MODUL, re.S)
    assert m, f"{name} nicht gefunden"
    return [re.sub(r"^\s*(some\s+)?\.", "", x).strip() for x in m.group(1).split(",")]


def bezeichnungen(typ: str) -> dict[str, str]:
    m = re.search(r"def " + typ + r"\.bezeichnung : " + typ + r" → String\n((?:  \| .*\n)+)", MODUL)
    assert m, typ
    return dict(re.findall(r"\| \.(\w+) => \"([^\"]*)\"", m.group(1)))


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
        return 0

    formen, folgen = liste("formen_tabelle"), liste("folgen_tabelle")
    namen = re.search(r"def Zeile\.alle : List Zeile :=\s*\[(.*?)\]", MODUL, re.S)
    assert namen
    namen = [x.strip().lstrip(".") for x in namen.group(1).split(",")]
    stufen, folgetext = bezeichnungen("Stufe"), bezeichnungen("Folge")
    if not (len(daten) == len(formen) == len(folgen) == len(namen) == sum(ANZAHL)):
        fehler.append(f"Zeilen: Seite {len(daten)}, Formen {len(formen)}, Folgen {len(folgen)}, Namen {len(namen)}")
    for name, form, folge, zeile in zip(namen, formen, folgen, daten):
        zellen = [c.strip() for c in zeile.strip("|").split("|")]
        if len(zellen) != 4:
            fehler.append(f"{name}: {len(zellen)} Zellen")
            continue
        soll = stufen[form] + ZUSATZ.get(name, "")
        if zellen[1] != soll:
            fehler.append(f"{name}: Form '{zellen[1]}', Modul '{soll}'")
        if zellen[2] != folgetext[folge]:
            fehler.append(f"{name}: ohne Form '{zellen[2]}', Modul '{folgetext[folge]}'")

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
    for datei, muster in [("site/build.py", '("site/formvorschriften.md", "formvorschriften.html", "Formvorschriften",'),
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
