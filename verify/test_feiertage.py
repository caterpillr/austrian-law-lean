#!/usr/bin/env python3
"""Die Tage der Seite site/feiertage.md gegen die Daten der Lean-Module `FeiertagsruheG/Feiertage.lean` und `Vergleich.lean`."""
from __future__ import annotations

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VERGLEICH = (ROOT / "AustrianLawLean/FeiertagsruheG/Vergleich.lean").read_text(encoding="utf-8")
FEIERTAGE = (ROOT / "AustrianLawLean/FeiertagsruheG/Feiertage.lean").read_text(encoding="utf-8")
SEITE = (ROOT / "site/feiertage.md").read_text(encoding="utf-8")

MONATE = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober", "November", "Dezember"]
LAND = {"burgenland": "Burgenland", "kaernten": "Kärnten", "niederoesterreich": "Niederösterreich",
        "oberoesterreich": "Oberösterreich", "salzburg": "Salzburg", "steiermark": "Steiermark", "tirol": "Tirol",
        "vorarlberg": "Vorarlberg", "wien": "Wien"}
ZEILE = {"Karfreitag": "karfreitag", "Samstag": "samstag", "24. Dezember": "heiligerAbend", "31. Dezember": "silvester",
         "8. Dezember": "mariaeEmpfaengnis", "Landespatron": "landespatron"}
# Spalte der Tabelle -> Zwecke im Modell, die alle den Wert der Zelle haben müssen.
SPALTEN = [["arbeit", "gericht"], ["schule"], ["verwaltungsfrist", "abgabenfrist"], ["zivilprozessfrist", "strafprozessfrist"],
           ["wechselScheck"], ["vertrag"]]
ZELLE = {"ja": "ja", "nein": "nein", "nein¹": "nein", "offen": "offen", "je Schule": "jeNachSchulart", "je Regel": "jeNachGrundlage",
         "nicht genannt": "nichtGenannt"}


def tabelle() -> dict[tuple[str, str], str]:
    block = VERGLEICH[VERGLEICH.index("def zaehlt"):VERGLEICH.index("/-- Die Gerichte meinen")]
    regeln = re.findall(r"\|\s*\.(\w+),\s*(\.\w+|_)\s*=>\s*\.(\w+)", block)
    erg = {}
    for zweck in {z for z, _, _ in regeln}:
        for tag in ZEILE.values():
            erg[zweck, tag] = next(w for z, t, w in regeln if z == zweck and t in (f".{tag}", "_"))
    return erg


def datum(monat: int, tag: int) -> str:
    return f"{tag}. {MONATE[monat - 1]}"


class Seite(unittest.TestCase):
    def test_umstrittene_tage(self):
        d = tabelle()
        self.assertEqual({z for s in SPALTEN for z in s}, {z for z, _ in d})
        for name, tag in ZEILE.items():
            zeile = next(z for z in SEITE.splitlines() if z.startswith(f"| {name} |"))
            zellen = [c.strip() for c in zeile.strip("|").split("|")]
            for zelle, zwecke in zip(zellen[1:7], SPALTEN):
                for zweck in zwecke:
                    self.assertEqual(ZELLE[zelle], d[zweck, tag], (name, zweck))

    def test_landestage(self):
        block = VERGLEICH[VERGLEICH.index("def landesSchultage"):VERGLEICH.index("def schulfreiLandestag")]
        laender = dict(re.findall(r"\|\s*\.(\w+)\s*=>\s*\[(.*?)\]", block))
        self.assertEqual(set(laender), set(LAND))
        for land, liste in laender.items():
            tage = [datum(int(m), int(t)) for m, t in re.findall(r"\((\d+),\s*(\d+)\)", liste)]
            erwartet = " und ".join(tage)
            zeile = next(z for z in SEITE.splitlines() if z.startswith(f"| {LAND[land]} |"))
            self.assertEqual(zeile.split("|")[2].strip(), erwartet, land)

    def test_dreizehn_feste_tage(self):
        block = FEIERTAGE[FEIERTAGE.index("def feiertage "):FEIERTAGE.index("def istFeiertag")]
        fest = [datum(int(m), int(t)) for m, t in re.findall(r"tagNr j (\d+) (\d+)", block)]
        self.assertEqual(len(fest) + block.count("osterTag j"), 13)
        absatz = SEITE[SEITE.index("**Arbeitsruhegesetz:**"):SEITE.index("**Feiertagsruhegesetz 1957:**")]
        absatz = " ".join(absatz.split()).replace("1. und 6. Jänner", "1. Jänner, 6. Jänner").replace(
            "25. und 26. Dezember", "25. Dezember, 26. Dezember")
        for tag in fest:
            self.assertIn(tag, absatz)


    def test_bewegliche_tage_2027(self):
        block = FEIERTAGE[FEIERTAGE.index("theorem feiertage_2027"):FEIERTAGE.index("Der persönliche Feiertag")]
        tage = [datum(int(m), int(t)) for m, t in re.findall(r"tagNr 2027 (\d+) (\d+)", block)]
        liste = FEIERTAGE[FEIERTAGE.index("def feiertage "):FEIERTAGE.index("def istFeiertag")]
        eintraege = re.findall(r"tagNr j \d+ \d+|osterTag j \+ \d+", liste)
        arten = [f"Ostern + {e.split('+')[1].strip()} {'Tag' if e.endswith(' 1') else 'Tage'}" if e.startswith("osterTag")
                 else "festes Datum" for e in eintraege]
        abschnitt = SEITE[SEITE.index("## Wie bestimmt"):SEITE.index("## Die umstrittenen Tage")]
        zeilen = [[c.strip() for c in z.strip("|").split("|")] for z in abschnitt.splitlines() if z.startswith("| ")][1:]
        self.assertEqual([z[1:] for z in zeilen], [list(p) for p in zip(arten, tage)])
        self.assertEqual(len(zeilen), 13)

    def test_landarbeit(self):
        quelle = (ROOT / "AustrianLawLean/LAG/Ruhezeit.lean").read_text(encoding="utf-8")
        start = quelle.index("def sonstigerFeiertag")
        block = quelle[start:quelle.index("\n\n", start)]
        for land, name in LAND.items():
            zeile = next(z for z in SEITE.splitlines() if z.startswith(f"| {name} |"))
            zelle = zeile.strip("|").split("|")[-1].strip()
            zweig = next((z for z in block.splitlines() if z.strip().startswith("|") and f".{land}" in z), None)
            # Länder ohne eigenen Zweig fallen unter `_ => false` (keiner).
            tage = [datum(int(m), int(t)) for m, t in re.findall(r"d\.monat == (\d+) && d\.tag == (\d+)", zweig or "")]
            if tage:
                self.assertEqual(zelle, " und ".join(tage), land)
            elif land == "vorarlberg":
                self.assertEqual(zelle, "Fest des örtlichen Kirchenpatrons")
            else:
                self.assertEqual(zelle, "keiner", land)

    def test_hemmung_und_uhrzeiten(self):
        for text in ("am 7. Jänner 2027", "am 14. Jänner", "bis 14 Uhr", "bis 17 Uhr", "bis 18 Uhr", "bis 20 Uhr"):
            self.assertIn(text, SEITE)
        for satz in ("tagNr 2027 1 7", "tagNr 2027 1 14"):
            self.assertIn(satz, VERGLEICH)


if __name__ == "__main__":
    unittest.main()
