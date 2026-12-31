#!/usr/bin/env python3
"""Die Zellen der Seite site/jagen.md gegen die ausgeschriebenen Wertetafeln im Lean-Modul
`JagdFischerei/Uebersicht.lean` (die Sätze `*_werte` und `jagdfrei_tabelle` binden sie an die Landesfunktionen) und gegen die hier
festgehaltene Prüfsumme je Zeile und des Textes außerhalb der Tabellen.

`--summen` druckt die neuen Prüfsummen (nach neuem Lesen am RIS eintragen)."""
import re
import pathlib
import sys

from uebersicht_jagdfischerei import (KENNUNG, LAENDER, MODUL, WORTE_TAGE, arme, block, fehler, nennt, pruefe_seite,
                                      zahlen, zellen)

RUHEN = {"vonSelbst": "ruht von selbst", "aufAntrag": "auf Antrag", "nachVerstaendigung": "sobald", "keines": "kein Ruhen"}
FRIST = {("tage", 7): ("1 Woche",), ("tage", 14): ("2 Wochen", "14 Tage"), ("tage", 21): ("3 Wochen",), ("tage", 28): ("4 Wochen",),
         ("monate", 3): ("3 Monate",), ("monate", 4): ("4 Monate",), ("monate", 6): ("6 Monate",)}
BEDINGUNG = {1: "Haftpflicht", 2: "Wohnsitz", 3: "Begleitung", 4: "18"}

# SHA-256 (10 Stellen) je Tabellenzeile, in Seitenreihenfolge.
SOLL_ZEILEN: list[str] = ["97cc60a9ce", "6275384d00", "7ea754f5ee", "993ef2625e", "414b595b56", "11dcc3cf5c", "5279321442", "fa173721a1", "b980b956c5", "d54a3ac4b6", "ecee3279a1", "b1ac96d4cf", "7eab5ac64f", "f2a1255218", "67a2a44ae2", "651c1a32c2", "260a065592", "a34a0e0701", "1fa92144a7", "0a62875b74", "fd9f45251e", "924da34e04", "85dc07d547", "4ac16ff7fa", "1ccf6a06d4", "fe11a92db6", "115f4d2259"]
# SHA-256 des Textes außerhalb der Tabellen.
SOLL_REST = "38c1d7d34a"

def jagen(tab: list[str]) -> None:
    alter, tage, monate = arme(block("jagd_werte"))
    start = MODUL.index("def jagdGastBedingung")
    bed = dict(re.findall(r"^  \| \.(\w+) => ⟨(.*?)⟩$", MODUL[start:MODUL.index("\n\n", start)], re.M))
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if not c[2].startswith(alter[k]):
            fehler.append(f"{land}: Jagdalter {c[2]!r} gegen {alter[k]}")
        for t in zahlen(tage[k]):
            if not nennt(c[3], WORTE_TAGE[t]):
                fehler.append(f"{land}: Jagdgastkarte {c[3]!r} nennt {t} Tage nicht")
        if monate[k] != "none" and "1 Monat" not in c[3]:
            fehler.append(f"{land}: Monat der Jagdgastkarte")
        for i, wahr in enumerate(bed[k].split(", ")):
            if i in BEDINGUNG and wahr == "true" and BEDINGUNG[i].lower() not in c[3].lower():
                fehler.append(f"{land}: Gastkarte nennt {BEDINGUNG[i]!r} nicht")


def grund(tab: list[str]) -> None:
    (eigen,), ruhen = arme(block("eigenjagd_werte")), arme(block("jagdfrei_tabelle"))
    if len(ruhen) != 2:
        fehler.append(f"{len(ruhen)} Listen in jagdfrei_tabelle statt 2")
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if not c[1].startswith(f"{eigen[k]} ha"):
            fehler.append(f"{land}: Eigenjagd {c[1]!r} gegen {eigen[k]} ha")
        for spalte, arm in zip((2, 3), ruhen):
            wort = RUHEN[arm[k].lstrip(".")]
            if wort not in c[spalte]:
                fehler.append(f"{land}: Ruhen {c[spalte]!r}, das Modul sagt {arm[k]}")


def schaden(tab: list[str]) -> None:
    erste, zweite = arme(block("fristen_werte"))
    for z, land, k in zip(tab, LAENDER, KENNUNG):
        c = zellen(z)
        if erste[k] == "none":
            if "keine" not in c[1]:
                fehler.append(f"{land}: Meldefrist {c[1]!r}, im Modul keine Tagesfrist")
        for art, n in re.findall(r"\.(tage|monate) (\d+)", erste[k]):
            if not nennt(c[1], FRIST[(art, int(n))]):
                fehler.append(f"{land}: Meldefrist {c[1]!r} nennt {n} {art} nicht")
        for art, n in re.findall(r"\.(tage|monate) (\d+)", zweite[k]):
            if not nennt(c[3], FRIST[(art, int(n))]):
                fehler.append(f"{land}: zweite Frist {c[3]!r} nennt {n} {art} nicht")


ROOT = pathlib.Path(__file__).resolve().parent.parent


def abgabe_salzburg() -> None:
    """Die Beträge des Abschnitts zur Salzburger Jagdrechtsabgabe gegen `gesetzText` (Cent) im Modul."""
    modul = (ROOT / "AustrianLawLean/SbgJagdrAbgG/Abgabe.lean").read_text(encoding="utf-8")
    m = re.search(r"def gesetzText : Saetze := \{ eigenjagd := (\d+), gemeinschaft := (\d+), stadtGemeinschaft := (\d+), mindest := (\d+) \}", modul)
    e, g, s_, mind = (int(x) for x in m.groups())
    soll = f"je Hektar Jagdgebiet 0,{e} € (Gemeinschaftsjagdgebiet 0,{g} €, in der Stadt\nSalzburg 0,{s_} €), jedenfalls aber {mind // 100} €"
    if soll not in (ROOT / "site/jagen.md").read_text(encoding="utf-8"):
        fehler.append("Jagdrechtsabgabe Salzburg: Beträge passen nicht zum Modul")


def main() -> int:
    abgabe_salzburg()
    return pruefe_seite("site/jagen.md", ["| Land | Prüfung | Mindestalter |", "| Land | Eigenjagd ab", "| Land | melden bis"],
                        [LAENDER] * 3, (jagen, grund, schaden), SOLL_ZEILEN, SOLL_REST)


if __name__ == "__main__":
    sys.exit(main())
