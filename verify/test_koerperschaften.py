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
                       {"gruppe": "X"}, {"rechtsform": ""}, {"namen": ["a", "b"]},
                       {"mindestens": "ja"}, {"mindestens": True, "anzahl": None, "webseite": None},
                       {"namen_web": {"fremd": "https://example.org/"}}):
            with self.subTest(kaputt):
                self.assertTrue(gate.pruefe([{**GUT, **kaputt}], ["G"]))
        self.assertTrue(gate.pruefe([GUT, GUT], ["G"]))

    def test_summen(self):
        self.assertEqual(koerperschaften.koerper_summen([GUT, {**GUT, "anzahl": None}, {**GUT, "anzahl": 4}]), (3, 5, 1))

    def test_mindestens(self):
        self.assertFalse(koerperschaften.koerper_ist_mindestens([GUT]))
        for z in ({**GUT, "mindestens": True}, {**GUT, "anzahl": None}):
            self.assertTrue(koerperschaften.koerper_ist_mindestens([GUT, z]))

    def test_links(self):
        a, b = ("Bund", "1"), ("Bund", "2")
        z = {"bestimmungen": {"NOR1": ["AustrianLawLean/Muster/A.lean"]}, "gesetz_von": {"NOR2": a, "NOR3": b},
             "seiten": {a: ("gesetze/eins.html", "Eins"), b: ("gesetze/zwei.html", "Zwei")}, "erfasst": {a}}
        erfasst, nur_gesetz, keins = ({**GUT, "typ": t, "dok": d} for t, d in (("e", "NOR1"), ("g", "NOR2"), ("k", "NOR3")))
        lean, gesetz = koerperschaften.ziele(erfasst, z)
        self.assertEqual((len(lean), gesetz), (1, []))
        self.assertEqual(koerperschaften.ziele(nur_gesetz, z), ([], [("gesetze/eins.html", "Eins")]))
        self.assertEqual(koerperschaften.ziele(keins, z), ([], []))
        self.assertEqual(koerperschaften.ziele({**keins, "weitere": [{"dok": "NOR1"}]}, z)[0], lean)
        self.assertEqual(koerperschaften.link_zahlen([erfasst, nur_gesetz, keins], z), (1, 1, 1))
        self.assertEqual(len(koerperschaften.pruefe_links([erfasst], z, Path("/nirgends"))), 1)


if __name__ == "__main__":
    unittest.main()
