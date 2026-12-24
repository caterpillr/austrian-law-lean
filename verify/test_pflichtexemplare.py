#!/usr/bin/env python3
"""Die Zahlen der Seite site/pflichtexemplare.md gegen die Tabelle `stellenDruck` im Lean-Modul (§ 1 Pflichtablieferungsverordnung)."""
from __future__ import annotations

import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = (ROOT / "AustrianLawLean/MedienG/Bibliotheksstuecke.lean").read_text(encoding="utf-8")
SEITE = (ROOT / "site/pflichtexemplare.md").read_text(encoding="utf-8")

LAND = {"burgenland": "Burgenland", "kaernten": "Kärnten", "niederoesterreich": "Niederösterreich",
        "oberoesterreich": "Oberösterreich", "salzburg": "Salzburg", "steiermark": "Steiermark", "tirol": "Tirol",
        "vorarlberg": "Vorarlberg", "wien": "Wien"}
BIB = {"nationalbibliothek": "Österreichische Nationalbibliothek", "landesbibliothekBurgenland": "Burgenländische Landesbibliothek",
       "landesbibliothekKaernten": "Kärntner Landesbibliothek", "landesbibliothekNiederoesterreich": "Niederösterreichische Landesbibliothek",
       "landesbibliothekOberoesterreich": "Oberösterreichische Landesbibliothek", "landesarchivSalzburg": "Salzburger Landesarchiv",
       "landesbibliothekSteiermark": "Steiermärkische Landesbibliothek", "landesarchivTirol": "Tiroler Landesarchiv",
       "landesbibliothekVorarlberg": "Vorarlberger Landesbibliothek", "wienbibliothek": "Wienbibliothek im Rathaus",
       "universitaetWien": "Universitätsbibliothek Wien", "universitaetKlagenfurt": "Universitätsbibliothek Klagenfurt",
       "universitaetLinz": "Universitätsbibliothek Linz", "universitaetSalzburg": "Universitätsbibliothek Salzburg",
       "universitaetGraz": "Universitätsbibliothek Graz", "universitaetInnsbruck": "Universitäts- und Landesbibliothek Tirol"}


def daten() -> dict[str, list[tuple[str, int, int]]]:
    block = LEAN[LEAN.index("def stellenDruck"):LEAN.index("def stellenMedien")]
    erg = {}
    for land, liste in re.findall(r"\|\s*\.(\w+)\s*=>\s*\[(.*?)\]", block):
        erg[land] = [(b, int(p), int(s)) for b, p, s in re.findall(r"\(\.(\w+),\s*(\d+),\s*(\d+)\)", liste)]
    return erg


class Seite(unittest.TestCase):
    def test_laender(self):
        d = daten()
        self.assertEqual(set(d), set(LAND))
        for land, stellen in d.items():
            zeile = next(z for z in SEITE.splitlines() if z.startswith(f"| {LAND[land]} |"))
            zellen = [re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", c).strip() for c in zeile.strip("|").split("|")]
            (onb, onb_p, onb_s), (lb, lb_p, lb_s), (ub, ub_p, ub_s) = stellen
            self.assertEqual((onb, onb_p, onb_s), ("nationalbibliothek", 2, 2), land)
            self.assertEqual(zellen, [LAND[land], BIB[lb], str(lb_s), str(lb_p), BIB[ub], str(ub_s), str(ub_p)], land)

    def test_bild_je_land(self):
        dot = (ROOT / "site/dot/pflichtexemplare-stellen.dot").read_text(encoding="utf-8")
        for land, stellen in daten().items():
            zeile = next(z for z in dot.splitlines() if z.strip().startswith(f'"{LAND[land]}" [label='))
            label = zeile.split('label="', 1)[1].split('"', 1)[0].split("\\n")
            self.assertEqual(label[0], LAND[land])
            zahlen = [tuple(int(x) for x in re.findall(r"(?:Buch|Zeitschrift) (\d+)", z)) for z in label[1:]]
            self.assertEqual(zahlen, [(s, p) for _, p, s in stellen], land)

    def test_nationalbibliothek_zeile(self):
        zeile = next(z for z in SEITE.splitlines() if z.startswith("| [Österreichische Nationalbibliothek]"))
        self.assertEqual([c.strip() for c in zeile.strip("|").split("|")][2:5], ["2", "2", "1"])


if __name__ == "__main__":
    unittest.main()
