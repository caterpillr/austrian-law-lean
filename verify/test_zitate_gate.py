#!/usr/bin/env python3
"""Tests für verify/zitate_gate.py: `zaehlen` liefert mit einem Prozess und mit mehreren dasselbe, und die Zählung der
übersprungenen Dateien folgt der Reihenfolge `sorted(rglob)` (Path-Teile), nicht der Zeichenfolge der Namen. Offline, auf einem
kleinen Wegwerf-Baum mit eigenem Zwischenspeicher (`RIS_CACHE_DIRS`)."""

from __future__ import annotations

import os
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "verify"))
sys.path.insert(0, str(ROOT / "tools"))
import saetze  # noqa: E402
import zitate  # noqa: E402
import zitate_gate  # noqa: E402

TEXT = "Der Gläubiger hat das Recht auf Erfüllung seiner Forderung vollständig und rechtzeitig."


def lean(nummern: list[str], zitat: str | None = None) -> str:
    kopf = "/-!\nFassung: " + ", ".join(f"`{n}`" for n in nummern) + "\n"
    return kopf + (f"\n„{zitat}“\n" if zitat else "") + "-/\n"


class TestZitateGate(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.TemporaryDirectory()
        self.wurzel = Path(self._tmp.name) / "repo"
        self.cache = Path(self._tmp.name) / "cache"
        self.cache.mkdir()
        (self.cache / "NOR9990001.txt").write_text(TEXT, encoding="utf-8")
        dateien = {
            "ok": ("A/ok.lean", lean(["NOR9990001"], TEXT)),
            "schlecht": ("A/schlecht.lean", lean(["NOR9990001"], "Ein erfundener Wortlaut, der im Gesetz nicht vorkommt.")),
            "z": ("A/z.lean", lean(["NOR9990002"])),                       # Text fehlt offline
            "y": ("A-B/y.lean", lean(["NOR9990002", "NOR9990003"])),       # „A-B/y“ steht als Zeichenfolge vor „A/z“, als Pfad danach
            "ohne": ("C/ohne.lean", "def x := 1\n"),
            "c1": ("C/c1.lean", lean(["NOR9990001"], TEXT)),
            "c2": ("D/c2.lean", lean(["NOR9990001"], TEXT)),
        }
        for rel, inhalt in dateien.values():
            p = self.wurzel / "AustrianLawLean" / rel
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(inhalt, encoding="utf-8")
        self._env = {k: os.environ.get(k) for k in ("RIS_CACHE_DIRS", "PRUEFUNG_PROZESSE")}
        os.environ["RIS_CACHE_DIRS"] = str(self.cache)
        self._zustand = (saetze._CACHE_DIRS, zitate._offline_text, zitate._register, getattr(zitate, "_gemerkt", False), zitate.OFFLINE)
        saetze._CACHE_DIRS = None

    def tearDown(self) -> None:
        for k, v in self._env.items():
            if v is None:
                os.environ.pop(k, None)
            else:
                os.environ[k] = v
        saetze._CACHE_DIRS, zitate._offline_text, zitate._register, zitate._gemerkt, zitate.OFFLINE = self._zustand
        zitate.NICHT_PRUEFBAR.clear()
        self._tmp.cleanup()

    def _lauf(self, prozesse: str | None):
        if prozesse is None:
            os.environ.pop("PRUEFUNG_PROZESSE", None)
        else:
            os.environ["PRUEFUNG_PROZESSE"] = prozesse
        # frisch beginnen: kein gemerkter Text aus einem früheren Lauf im eigenen Prozess
        zitate._offline_text, zitate._register, zitate._gemerkt = self._zustand[1], self._zustand[2], False
        saetze._CACHE_DIRS = None
        return zitate_gate.zaehlen(self.wurzel)

    def test_ergebnis_und_reihenfolge_der_zaehlung(self) -> None:
        zahlen, meldungen, uebersprungen = self._lauf("1")
        self.assertEqual(list(zahlen), ["AustrianLawLean/A/schlecht.lean"], zahlen)
        self.assertEqual(zahlen["AustrianLawLean/A/schlecht.lean"], 1)
        self.assertIn("erfundener Wortlaut", meldungen["AustrianLawLean/A/schlecht.lean"])
        # A/z.lean (fehlt NOR9990002) kommt als Pfad vor A-B/y.lean (fehlen NOR9990002 und NOR9990003): beide melden Neues → 2.
        # Sortierte man nach der Zeichenfolge des Namens, käme y zuerst und z meldete nichts Neues mehr → 1.
        self.assertEqual(uebersprungen, 2)

    def test_ein_prozess_und_mehrere_gleich(self) -> None:
        eins = self._lauf("1")
        mehrere = self._lauf("4")
        self.assertEqual(eins, mehrere)
        standard = self._lauf(None)
        self.assertEqual(eins, standard)


if __name__ == "__main__":
    unittest.main()
