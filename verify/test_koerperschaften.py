#!/usr/bin/env python3
"""Selbsttest von verify/koerperschaften_gate.py und der Summen: gefälschte Zeilen müssen auffallen."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import koerperschaften_gate as gate  # noqa: E402
import koerperschaften  # noqa: E402

GUT = {"typ": "Muster", "gruppe": "G", "abschnitt": "A", "rechtsform": "ist eine Körperschaft", "anzahl": 1,
       "anzahl_quelle": "Gesetzestext", "stand": "2026-12-24", "gesetz": "Mustergesetz", "paragraph": "§ 1",
       "dok": "NOR12345678", "land": "Bund", "weitere": [], "namen": [], "webseite": "https://example.org/", "anzahl_url": None}


class Test(unittest.TestCase):
    def test_gut(self):
        self.assertEqual(gate.pruefe([GUT], ["G"]), [])

    def test_fehler(self):
        for kaputt in ({"dok": "NOR1"}, {"land": "Bayern"}, {"anzahl": 2}, {"anzahl": 0}, {"webseite": "http://example.org/"},
                       {"gruppe": "X"}, {"rechtsform": ""}, {"namen": ["a", "b"]}):
            with self.subTest(kaputt):
                self.assertTrue(gate.pruefe([{**GUT, **kaputt}], ["G"]))
        self.assertTrue(gate.pruefe([GUT, GUT], ["G"]))

    def test_summen(self):
        self.assertEqual(koerperschaften.koerper_summen([GUT, {**GUT, "anzahl": None}, {**GUT, "anzahl": 4}]), (3, 5, 1))


if __name__ == "__main__":
    unittest.main()
