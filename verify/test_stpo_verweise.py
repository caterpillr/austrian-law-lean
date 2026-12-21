#!/usr/bin/env python3
"""Offline-Tests für `tools/stpo_verweise.py` (Verweise zwischen den Hauptstücken der StPO, Diagramm der Seite ‚Strafprozess (StPO)‘).

Läuft ohne Netzwerkzugriff und ohne Zwischenspeicher, nur mit der Standardbibliothek:
    python3 verify/test_stpo_verweise.py

Dass die Daten dem Text der StPO im Zwischenspeicher entsprechen, prüft `python3 tools/stpo_verweise.py --pruefen` (in `verify/check_sources.sh`).
"""
from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import saetze  # noqa: E402
import stpo_verweise as sv  # noqa: E402


def eintrag(bez, nor, *ueberschriften):
    return [bez, nor, "Paragraph", "", [["g", t] for t in ueberschriften]]


class Abschnitte(unittest.TestCase):
    def test_hauptstueck_gilt_bis_zum_naechsten(self):
        a = sv.abschnitte([eintrag("§ 0", "N0"), eintrag("§ 1", "N1", "1. Teil", "Allgemeines", "1. Hauptstück", "Verfahren"),
                           eintrag("§ 2", "N2"), eintrag("Art. 3", "A3", "9. Hauptstück", "Übergang"), eintrag("§ 3", "N3", "10a. Hauptstück", "Absehen")])
        self.assertEqual([(x["id"], x["paragraphen"], x["nor"]) for x in a], [("h1", ["1", "2"], "N1"), ("h10a", ["3"], "N3")])
        self.assertEqual(a[0]["name"], "Verfahren")

    def test_teil_ohne_hauptstueck_ist_eigener_abschnitt(self):
        a = sv.abschnitte([eintrag("§ 1", "N1", "1. Hauptstück", "Verfahren"), eintrag("§ 514", "N514", "6. TEIL", "Schlussbestimmungen")])
        self.assertEqual([(x["id"], x["nummer"]) for x in a], [("h1", "1. Hauptstück"), ("t6", "6. Teil")])


class Kanten(unittest.TestCase):
    def kante(self, von, ziel, art="intern", sicher=True):
        return {"von": von, "ziel": ziel, "art": art, "sicher": sicher}

    def test_nur_sichere_interne_kanten_zwischen_verschiedenen_abschnitten(self):
        von = {"1": "h1", "2": "h1", "3": "h2"}
        ks = [self.kante("p1/abs1", "p3"), self.kante("p2", "p3/abs2"), self.kante("p1", "p2"), self.kante("p1", "p3", art="extern"),
              self.kante("p1", "p3", sicher=False), self.kante("p1/abs2", "p3"), self.kante("p1", "p99")]
        self.assertEqual(sv.kanten_der_abschnitte(ks, von), {("h1", "h2"): [("1", "3"), ("2", "3")]})


class OhneZwischenspeicher(unittest.TestCase):
    def test_ueberspringt_mit_ausgang_2(self):
        with mock.patch.object(saetze, "cache_verzeichnisse", return_value=[]):
            self.assertEqual(sv.main(["--pruefen"]), 2)


class EingechecktDatei(unittest.TestCase):
    def setUp(self):
        self.daten = sv.ZIEL.read_text(encoding="utf-8")

    def test_abschnitte_passen_zum_gesetz(self):
        namen = re.findall(r'\{ name := "([a-z0-9]+)", beschriftung', self.daten)
        self.assertEqual(namen, [a["id"] for a in sv.gesetz_abschnitte()])

    def test_verweise_nennen_nur_abschnitte(self):
        namen = set(re.findall(r'\{ name := "([a-z0-9]+)", beschriftung', self.daten))
        paare = re.findall(r'\{ von := "([a-z0-9]+)", nach := "([a-z0-9]+)"', self.daten)
        self.assertTrue(paare)
        for a, b in paare:
            self.assertTrue(a in namen and b in namen and a != b, (a, b))


if __name__ == "__main__":
    unittest.main()
