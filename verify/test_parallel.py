#!/usr/bin/env python3
"""Test für `tools/parallel.py` (offline, Sekunden): Gruppen, feste Reihenfolge, höchstens vier Prozesse, gleiches Ergebnis mit
einem und mit mehreren Prozessen, Fehler aus einer Gruppe.

Aufruf: `python3 verify/test_parallel.py`
"""

from __future__ import annotations

import os
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import parallel  # noqa: E402


def quadrat(gruppe: list[str]) -> list[tuple[str, int]]:
    """Arbeit auf oberster Ebene (der Pool schickt sie zu den Prozessen)."""
    return [(n, int(n) ** 2) for n in gruppe]


def kaputt(gruppe: list[str]) -> list[tuple[str, int]]:
    if "13" in gruppe:
        raise RuntimeError("Gruppe mit 13")
    return [(n, 0) for n in gruppe]


def doppelt(gruppe: list[str]) -> list[tuple[str, int]]:
    return [("gleich", 1)]


class Parallel(unittest.TestCase):
    def test_gruppen_gleich_gross_und_vollstaendig(self) -> None:
        namen = [str(i) for i in range(103)]
        gruppen = parallel.gruppen_bilden(namen)
        self.assertEqual(len(gruppen), 20)
        self.assertLessEqual(max(map(len, gruppen)) - min(map(len, gruppen)), 1)
        self.assertEqual(sorted(n for g in gruppen for n in g), sorted(namen))

    def test_gruppen_unabhaengig_von_der_eingabereihenfolge_und_gemischt(self) -> None:
        namen = [str(i) for i in range(50)]
        self.assertEqual(parallel.gruppen_bilden(namen), parallel.gruppen_bilden(reversed(namen)))
        self.assertEqual(parallel.gruppen_bilden(namen), parallel.gruppen_bilden(namen))
        self.assertNotEqual(parallel.gruppen_bilden(namen, 5)[0], sorted(namen)[:10], "gemischt, nicht fortlaufend")

    def test_wenige_namen(self) -> None:
        self.assertEqual(parallel.gruppen_bilden([]), [])
        self.assertEqual(parallel.gruppen_bilden(["a"]), [["a"]])
        self.assertEqual(len(parallel.gruppen_bilden(["a", "b", "c"])), 3)

    def test_prozesse_hoechstens_vier(self) -> None:
        alt = os.environ.pop("PRUEFUNG_PROZESSE", None)
        try:
            self.assertLessEqual(parallel.prozesse(64), 4)
            self.assertGreaterEqual(parallel.prozesse(0), 1)
            os.environ["PRUEFUNG_PROZESSE"] = "1"
            self.assertEqual(parallel.prozesse(), 1)
            os.environ["PRUEFUNG_PROZESSE"] = "irgendwas"
            self.assertLessEqual(parallel.prozesse(), 4)
        finally:
            os.environ.pop("PRUEFUNG_PROZESSE", None)
            if alt is not None:
                os.environ["PRUEFUNG_PROZESSE"] = alt

    def test_ergebnis_sortiert_und_gleich_mit_einem_und_mehreren_prozessen(self) -> None:
        namen = [str(i) for i in range(60)]
        mehrere = parallel.verteilen(quadrat, namen)
        self.assertEqual(list(mehrere), sorted(namen))
        alt = os.environ.get("PRUEFUNG_PROZESSE")
        os.environ["PRUEFUNG_PROZESSE"] = "1"
        try:
            einer = parallel.verteilen(quadrat, namen)
        finally:
            if alt is None:
                os.environ.pop("PRUEFUNG_PROZESSE")
            else:
                os.environ["PRUEFUNG_PROZESSE"] = alt
        self.assertEqual(list(einer.items()), list(mehrere.items()))
        self.assertEqual(mehrere["7"], 49)

    def test_fehler_bricht_ab(self) -> None:
        with self.assertRaises(RuntimeError):
            parallel.verteilen(kaputt, [str(i) for i in range(40)])

    def test_name_doppelt_geliefert(self) -> None:
        with self.assertRaises(ValueError):
            parallel.verteilen(doppelt, ["a", "b", "c", "d"], gruppen=2)


if __name__ == "__main__":
    unittest.main(verbosity=1)
