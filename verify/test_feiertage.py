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
           ["wechselScheck"]]
ZELLE = {"ja": True, "nein": False, "je nach Schule": None, "nicht genannt": None}


def tabelle() -> dict[tuple[str, str], bool | None]:
    block = VERGLEICH[VERGLEICH.index("def zaehlt"):VERGLEICH.index("/-- Die Gerichte meinen")]
    regeln = re.findall(r"\|\s*\.(\w+),\s*(\.\w+|_)\s*=>\s*(none|some true|some false)", block)
    wert = {"none": None, "some true": True, "some false": False}
    erg = {}
    for zweck in {z for z, _, _ in regeln}:
        for tag in ZEILE.values():
            erg[zweck, tag] = next(wert[w] for z, t, w in regeln if z == zweck and t in (f".{tag}", "_"))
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
            for zelle, zwecke in zip(zellen[1:6], SPALTEN):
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


if __name__ == "__main__":
    unittest.main()
