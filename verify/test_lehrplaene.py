#!/usr/bin/env python3
"""Tests zur Seite „Lehrpläne“ (`site/lehrplaene.json`, `tools/lehrplaene_seite.py`): jede Vorschrift steht in `katalog.json` oder
`umfang.json`, keine doppelt, jede Lehrplan-Vorschrift aus `katalog.json` steht auf der Seite, und die erzeugte Tabelle verlinkt jede."""
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import katalog  # noqa: E402
import lehrplaene_seite as ls  # noqa: E402
import stand_daten  # noqa: E402

DATEN = ls.laden()
ZEILEN = [z for g in DATEN["gruppen"] for z in g["zeilen"]]
KEYS = [(z["kreis"], z["gesetzesnummer"]) for z in ZEILEN]
EINTRAEGE = katalog.laden()["eintraege"]
TITEL = ls.titel_karte()


def lehrplan_eintrag(e: dict) -> bool:
    return "Lehrpl" in e["titel"] + e["bezeichnung"]


class Daten(unittest.TestCase):
    def test_keine_doppelt(self):
        self.assertEqual(sorted({k for k in KEYS if KEYS.count(k) > 1}), [])

    def test_jede_bekannt(self):
        self.assertEqual([k for k in KEYS if k not in TITEL], [])

    def test_jede_lehrplanvorschrift_des_katalogs_auf_der_seite(self):
        fehlt = [katalog.schluessel(e) for e in EINTRAEGE if lehrplan_eintrag(e) and katalog.schluessel(e) not in KEYS]
        self.assertEqual(fehlt, [])

    def test_felder(self):
        for z in ZEILEN:
            self.assertTrue(z["schulart"])
            self.assertIsInstance(z["anlagen"], int)
            self.assertGreaterEqual(z["anlagen"], 0)


class Tabelle(unittest.TestCase):
    def setUp(self):
        self.text = ls.seite(DATEN, EINTRAEGE, stand_daten.laden(ROOT), TITEL)

    def test_jede_verlinkt(self):
        for z in ZEILEN:
            self.assertIn(f"Gesetzesnummer={z['gesetzesnummer']}", self.text)

    def test_alle_laender_und_gruppen(self):
        for land in ls.LAENDER:
            self.assertIn(f"<td>{land}</td>", self.text)
        for g in DATEN["gruppen"]:
            self.assertIn(f"## {g['name']}", self.text)

    def test_nachgebaut_gerechnet(self):
        stand = {"normen": [{"gesetzesnummer": "1", "art": "§", "nummer": "1"}, {"gesetzesnummer": "1", "art": "§", "nummer": "1"},
                            {"gesetzesnummer": "1", "art": "Anl.", "nummer": "2"},
                            {"gesetzesnummer": "1", "art": "§", "nummer": "3", "land": "Wien"}]}
        self.assertEqual(ls.nachgebaut(stand), {("Bund", "1"): 1, ("Wien", "1"): 1})


if __name__ == "__main__":
    unittest.main()
