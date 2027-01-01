#!/usr/bin/env python3
"""Test zu tools/vorpruefung.py: jede Prüfung schlägt an einem kleinen Beispiel an und schweigt am berichtigten."""

from __future__ import annotations

import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "tools"))
import vorpruefung  # noqa: E402


class Vorpruefung(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.wurzel = Path(tmp.name)
        vorpruefung.seitentext.cache_clear()
        vorpruefung.satznamen.cache_clear()

    def schreibe(self, rel: str, text: str) -> str:
        p = self.wurzel / rel
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(text, encoding="utf-8")
        vorpruefung.seitentext.cache_clear()
        vorpruefung.satznamen.cache_clear()
        return rel

    def arten(self, rel: str) -> list[str]:
        return [art for _, art, _ in vorpruefung.pruefen(rel, self.wurzel)]

    def test_uebersicht(self):
        rel = self.schreibe("AustrianLawLean/A/B.lean", "def meldungRechtzeitig (t : Nat) : Bool := t ≤ 14\n")
        self.assertEqual(self.arten(rel), ["uebersicht"])
        self.schreibe("site/fristen.md", f"[Modell]({rel})\n")
        self.assertEqual(self.arten(rel), [])

    def test_uebersicht_nicht_fuer_strafrahmen(self):
        rel = self.schreibe("AustrianLawLean/A/B.lean", "def hoechstbetragCent : Nat := 100\n")
        self.assertEqual(self.arten(rel), [])

    def test_covid(self):
        code = "def antragRechtzeitig (t : Datum) : Bool := Datum.le t (t.plusTage 14)\n"
        rel = self.schreibe("AustrianLawLean/A/B.lean", code)
        self.schreibe("site/fristen.md", rel)
        self.assertEqual(self.arten(rel), ["covid"])
        self.schreibe(rel, "/-! Die Unterbrechung 2020 ist nicht modelliert. -/\n" + code)
        self.assertEqual(self.arten(rel), [])

    def test_durchreichen(self):
        rel = self.schreibe("AustrianLawLean/A/B.lean",
                            "/-- § 1.\n    @key p1/abs1 -/\ndef berechtigt (eingetragen : Bool) : Bool := eingetragen\n\n"
                            "/-- § 2. @key p2 -/\ndef beide (a b : Bool) : Bool := a && b\n")
        treffer = vorpruefung.pruefen(rel, self.wurzel)
        self.assertEqual([(z, a) for z, a, _ in treffer], [(3, "durchreichen")])

    def test_frage(self):
        rel = self.schreibe("AustrianLawLean/Fragen/X.lean",
                            "/-- **Frage:** Darfst du das?\n    **Antwort:** Ja. Eins. Zwei. Drei. Vier. Fünf. -/\n"
                            "theorem frage_eins : True := trivial\n")
        texte = [t for _, _, t in vorpruefung.pruefen(rel, self.wurzel)]
        self.assertEqual(len(texte), 3, texte)
        self.schreibe(rel, "/-- **Frage:** Dürfen Sie das am 1. Mai in Österreich (§ 1 Abs. 2)?\n"
                           "    **Antwort:** Ja, nach § 1 Abs. 2 bis zum 3. Mai. -/\ntheorem frage_eins : True := trivial\n")
        self.assertEqual(self.arten(rel), [])

    def test_satzname(self):
        self.schreibe("AustrianLawLean/A/B.lean", "theorem grenze : True := trivial\n")
        rel = self.schreibe("AustrianLawLean/C/D.lean",
                            "theorem grenze : True := trivial\nprivate theorem nur_hier : True := trivial\n")
        self.assertEqual(self.arten(rel), ["satzname"])

    def test_stellen(self):
        kopf = "/-!\nFassung: § 1 (`LNO40000001`).\n-/\n"
        rel = self.schreibe("AustrianLawLean/A/B.lean", kopf + "def a : Nat := 1\n")
        self.assertEqual(self.arten(rel), ["stellen"])
        self.schreibe(rel, kopf + "/-- § 1. @key p1 -/\ndef a : Nat := 1\n")
        self.assertEqual(self.arten(rel), [])


if __name__ == "__main__":
    unittest.main()
