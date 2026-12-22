#!/usr/bin/env python3
"""Offline-Tests für Kataloge und Vordrucke (`site/katalog.json`, tools/katalog.py) und die beiden Anteile.

    python3 verify/test_katalog.py

Geprüft wird die echte Datei (Gesetzesnummern, Titel, Zahlen, Pflichtfelder, keine Doppelten, nichts zugleich Katalog und im Modell),
jeder Fehlerfall an einem kleinen Beispiel, die Rechnung der Anteile und dass Karte und Bild dieselben Zahlen führen.
"""
from __future__ import annotations

import copy
import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import katalog as kt  # noqa: E402
import stand_daten  # noqa: E402
import umfang_karte as uk  # noqa: E402

GESETZE = [
    {"kreis": "Bund", "gesetzesnummer": "1", "titel": "Lehrplan", "typ": "V", "dokumente": 10},
    {"kreis": "Bund", "gesetzesnummer": "2", "titel": "Gesetz", "typ": "BG", "dokumente": 20},
    {"kreis": "Bund", "gesetzesnummer": "3", "titel": "Abkommen", "typ": "Vertrag – Multilateral", "dokumente": 30},
    {"kreis": "Bund", "gesetzesnummer": "4", "titel": "EMRK", "typ": "Vertrag – Multilateral", "dokumente": 40},
    {"kreis": "Bund", "gesetzesnummer": "5", "titel": "Geltung", "typ": "K (Geltungsbereich)", "dokumente": 2},
]
EINTRAG = {"kreis": "Bund", "gesetzesnummer": "1", "titel": "Lehrplan", "art": "katalog", "zahl": 7, "bezeichnung": "Anlagen",
           "begruendung": "Nur Lehrstoff.", "grundlage": "dokumentliste", "status": "eingestuft", "geprueft": "2026-12-22"}
VERTRAG = {"kreis": "Bund", "gesetzesnummer": "4", "titel": "EMRK", "begruendung": "Verweis.", "geprueft": "2026-12-22"}


def datei(**aendern) -> dict:
    return {"eintraege": [{**EINTRAG, **aendern}], "staatsvertraege_im_ziel": [VERTRAG]}


class Rechnung(unittest.TestCase):
    def test_anteile(self) -> None:
        im_modell = {("Bund", "1"): 2, ("Bund", "2"): 5, ("Bund", "3"): 3, ("Bund", "4"): 4}
        z = kt.kennzahlen(GESETZE, im_modell, datei())
        self.assertEqual(z["alle"], {"x": 14, "n": 102})
        self.assertEqual(z["gehalt"], {"x": 2 + 5 + 4, "n": 3 + 20 + 40})
        self.assertEqual((z["vertraege"], z["katalog"], z["vordruck"]), (32, 7, 0))

    def test_offen_zaehlt_voll_und_vordruck_getrennt(self) -> None:
        z = kt.kennzahlen(GESETZE, {}, datei(status="aufteilung offen"))
        self.assertEqual((z["katalog"], z["gehalt"]["n"]), (0, 70))
        self.assertEqual(kt.kennzahlen(GESETZE, {}, datei(art="vordruck"))["vordruck"], 7)


class Fehlerfaelle(unittest.TestCase):
    def fehler(self, daten: dict, im_modell=None, normen=()) -> str:
        return "\n".join(kt.pruefe(daten, GESETZE, im_modell or {}, list(normen)))

    def test_gutfall(self) -> None:
        self.assertEqual(self.fehler(datei()), "")

    def test_felder(self) -> None:
        for aendern, text in [({"gesetzesnummer": "99"}, "nicht in site/umfang.json"), ({"titel": "Anders"}, "Titel weicht ab"),
                              ({"begruendung": ""}, "Pflichtfeld fehlt"), ({"art": "liste"}, "art muss"),
                              ({"grundlage": "raten"}, "grundlage muss"), ({"status": "vielleicht"}, "status muss"),
                              ({"zahl": 10}, "zwischen 1 und 9"), ({"zahl": 0}, "zwischen 1 und 9"),
                              ({"geprueft": "heute"}, "Prüfdatum")]:
            with self.subTest(aendern=aendern):
                self.assertIn(text, self.fehler(datei(**aendern)))

    def test_doppelt(self) -> None:
        d = datei()
        d["eintraege"].append(copy.deepcopy(EINTRAG))
        self.assertIn("doppelter Eintrag", self.fehler(d))

    def test_nicht_zugleich_formalisiert(self) -> None:
        self.assertIn("nicht als formalisiert", self.fehler(datei(), {("Bund", "1"): 4}))
        anlage = {"gesetzesnummer": "1", "art": "Anl", "nummer": "1"}
        self.assertIn("stand/ führt aber Anlage 1", self.fehler(datei(), normen=[anlage]))

    def test_vertragsliste(self) -> None:
        d = datei()
        d["staatsvertraege_im_ziel"] = [{**VERTRAG, "gesetzesnummer": "2", "titel": "Gesetz"}]
        self.assertIn("kein Staatsvertrag", self.fehler(d))


class EchteDaten(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
        cls.stand = stand_daten.laden(str(ROOT))
        cls.katalog = kt.laden()
        cls.dk = uk.Deckung(cls.stand, {(g["kreis"], g["gesetzesnummer"]) for g in cls.umfang["gesetze"]})

    def test_datei(self) -> None:
        self.assertEqual(kt.pruefe(self.katalog, self.umfang["gesetze"], self.dk.anzahl, self.stand["normen"]), [])

    def test_karte_und_bild_dieselben_zahlen(self) -> None:
        z = kt.kennzahlen(self.umfang["gesetze"], self.dk.anzahl, self.katalog)
        self.assertEqual(uk.karte_daten(self.umfang, self.stand)["z"], z)
        bild = uk.zeichnen(self.umfang, self.stand)
        for a in (z["alle"], z["gehalt"]):
            self.assertIn(f"{uk._z(a['x'])} von {uk._z(a['n'])}", bild)
        self.assertLess(z["gehalt"]["n"], z["alle"]["n"])


if __name__ == "__main__":
    unittest.main()
