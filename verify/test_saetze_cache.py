#!/usr/bin/env python3
"""Tests für die Zwischenspeicher in tools/saetze.py: `_gf` (Fehlschläge nie merken, Verzeichnis nur bei neuer mtime neu lesen)
und `norm_zu_nor` (Index je Stand)."""

from __future__ import annotations

import os
import sys
import tempfile
import time
import unittest
import unittest.mock
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import saetze  # noqa: E402


class TestGf(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.TemporaryDirectory()
        self.dir = Path(self._tmp.name)
        self._alt = (saetze._CACHE_DIRS, os.environ.get("RIS_CACHE_DIRS"))
        os.environ["RIS_CACHE_DIRS"] = str(self.dir)
        saetze._CACHE_DIRS = None
        saetze._GF_PFAD.clear()
        saetze._GF_LISTEN.clear()

    def tearDown(self) -> None:
        saetze._CACHE_DIRS = self._alt[0]
        if self._alt[1] is None:
            os.environ.pop("RIS_CACHE_DIRS", None)
        else:
            os.environ["RIS_CACHE_DIRS"] = self._alt[1]
        saetze._GF_PFAD.clear()
        saetze._GF_LISTEN.clear()
        self._tmp.cleanup()

    def _altern(self) -> None:
        """Verzeichnis so aussehen lassen, als läge die letzte Änderung lange zurück (sonst wird die Liste nicht gemerkt)."""
        vor = time.time() - 3600
        os.utime(self.dir, (vor, vor))

    def test_fehlschlag_wird_nicht_gemerkt_und_neue_datei_gefunden(self) -> None:
        self._altern()
        self.assertIsNone(saetze._gf("TESTGF"))
        self.assertIn(str(self.dir), saetze._GF_LISTEN, "Liste eines alten Verzeichnisses wird gemerkt")
        (self.dir / "GF_TESTGF_20200101.html").write_text("x", encoding="utf-8")    # ändert die mtime des Verzeichnisses
        self.assertEqual(saetze._gf("TESTGF"), self.dir / "GF_TESTGF_20200101.html")

    def test_treffer_wird_gemerkt(self) -> None:
        (self.dir / "GF_TESTGF_20200101.html").write_text("x", encoding="utf-8")
        self._altern()
        erste = saetze._gf("TESTGF")
        self.assertEqual(erste, self.dir / "GF_TESTGF_20200101.html")
        (self.dir / "GF_TESTGF_20210101.html").write_text("x", encoding="utf-8")
        self.assertEqual(saetze._gf("TESTGF"), erste, "ein gefundener Treffer bleibt je Lauf gemerkt")

    def test_neueste_fassung_und_gesetzesnummer_als_ganzes(self) -> None:
        for n in ("GF_TESTGF_20200101.html", "GF_TESTGF_20210101.html", "GF_TESTGFX_20250101.html", "GF_ANDERES_20260101.html"):
            (self.dir / n).write_text("x", encoding="utf-8")
        self.assertEqual(saetze._gf("TESTGF"), self.dir / "GF_TESTGF_20210101.html")

    def test_junges_verzeichnis_wird_nicht_gemerkt(self) -> None:
        """Die mtime der Dateisysteme ist grob: Im selben Zeitschritt hinzugekommene Dateien blieben sonst unsichtbar."""
        self.assertIsNone(saetze._gf("TESTGF"))
        self.assertNotIn(str(self.dir), saetze._GF_LISTEN)
        mtime = os.stat(self.dir).st_mtime_ns
        (self.dir / "GF_TESTGF_20200101.html").write_text("x", encoding="utf-8")
        os.utime(self.dir, ns=(mtime, mtime))                      # mtime unverändert, als läge die Datei im selben Zeitschritt
        self.assertEqual(saetze._gf("TESTGF"), self.dir / "GF_TESTGF_20200101.html")

    def test_fehlendes_verzeichnis(self) -> None:
        os.environ["RIS_CACHE_DIRS"] = str(self.dir / "gibt-es-nicht")
        saetze._CACHE_DIRS = None
        self.assertIsNone(saetze._gf("TESTGF"))


class TestNorZuNor(unittest.TestCase):
    def setUp(self) -> None:
        self._alt = (saetze._STAND, saetze._NOR_INDEX)

    def tearDown(self) -> None:
        saetze._STAND, saetze._NOR_INDEX = self._alt

    def test_neuer_stand_gleicher_laenge_wird_erkannt(self) -> None:
        """Ein frisch gebauter Stand kann dieselbe `id` bekommen wie der freigegebene alte (Tests setzen `saetze._STAND`).
        Damit das sicher eintritt, liefert `id` im Modul für alles dasselbe: Der Index darf sich nicht auf `id` verlassen."""
        with unittest.mock.patch.object(saetze, "id", lambda o: 0, create=True):
            self._wechsel()

    def _wechsel(self) -> None:
        for i in range(200):
            saetze._STAND = {"normen": [{"dokumentnummer": f"NOR{i}", "historisch": [f"ALT{i}"]}]}
            self.assertEqual(saetze.norm_zu_nor(f"NOR{i}")["dokumentnummer"], f"NOR{i}", i)
            self.assertEqual(saetze.norm_zu_nor(f"ALT{i}")["dokumentnummer"], f"NOR{i}", i)
            if i:
                self.assertIsNone(saetze.norm_zu_nor(f"NOR{i - 1}"), i)
            saetze._STAND = None
            saetze._STAND = {}                                      # alten Stand freigeben, ohne dass ihn `_NOR_INDEX` hält

    def test_erster_treffer_und_historisch_nur_ohne_aktuellen(self) -> None:
        saetze._STAND = {"normen": [
            {"dokumentnummer": "NOR1", "kurz": "A", "historisch": ["NOR9"]},
            {"dokumentnummer": "NOR1", "kurz": "B"},
            {"dokumentnummer": "NOR9", "kurz": "C"},
            {"dokumentnummer": "NOR2", "kurz": "D", "historisch": ["NOR9"]},
        ]}
        self.assertEqual(saetze.norm_zu_nor("NOR1")["kurz"], "A")
        self.assertEqual(saetze.norm_zu_nor("NOR9")["kurz"], "C")                      # aktuelle Fassung geht vor
        self.assertEqual(saetze.norm_zu_nor("NOR9", historisch=False)["kurz"], "C")
        self.assertEqual(saetze.norm_zu_nor("ZZ"), None)
        saetze._STAND = {"normen": [{"dokumentnummer": "NOR2", "historisch": ["NOR7"]}, {"kurz": "ohne Nummer", "historisch": ["NOR7"]}]}
        self.assertEqual(saetze.norm_zu_nor("NOR7")["dokumentnummer"], "NOR2")        # erster Treffer
        self.assertIsNone(saetze.norm_zu_nor("NOR7", historisch=False))

    def test_landesdokument_nie_aus_der_bundesfassung(self) -> None:
        self.assertTrue(saetze.landesdokument("LNO40000001"))
        self.assertFalse(saetze.landesdokument("NOR40000001"))
        self.assertFalse(saetze.landesdokument(None))
        block = [("p1", "<p>(1) Text des Bundesgesetzes.</p>")]
        for nor, erwartet in (("LSB40000001", False), ("NOR40000001", True)):
            saetze._STAND = {"normen": [{"dokumentnummer": nor, "gesetzesnummer": "99999999", "art": "§", "nummer": "1", "kurz": "X"}]}
            with unittest.mock.patch.object(saetze, "gf_bloecke", return_value=block), \
                    unittest.mock.patch.object(saetze, "_gf", return_value=Path("GF.html")), \
                    unittest.mock.patch.object(saetze, "_suche", return_value=None):
                self.assertEqual(saetze.rohtext(nor) is not None, erwartet)
                if erwartet:
                    self.assertTrue(saetze.stellen_zu("99999999", "p1")[0])
                else:
                    with self.assertRaises(saetze.TextFehlt):
                        saetze.stellen_zu("99999999", "p1")


if __name__ == "__main__":
    unittest.main()
