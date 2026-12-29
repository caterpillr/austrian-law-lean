#!/usr/bin/env python3
"""Selbsttest für `tools/statistik.py`: Was zählt als Satz, was als allgemein, welche Art Beweis?"""
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import statistik as s  # noqa: E402

PROBE = '''/-- theorem im Kommentar
theorem kein_satz : True := by sorry -/
inductive Art | a | b
  deriving DecidableEq

structure Fall where
  art : Art

/-- @key A § 1 -/
def pruefe (f : Fall) (n : Nat) : Grundlagen.Wertung.Wertung :=
  match f.art with | .a => .ja | .b => .offen
def zeigt (w : Wertung) : Bool := w == .ja
def text := "theorem im Text
theorem auch_nicht : sorry"

@[simp] theorem allgemein (n : Nat) : n = n := by rfl
private theorem fuer_alle : ∀ n : Nat, n = n := fun _ => rfl
theorem konkret : 1 + 1 = 2 ∧ 2 = 2 := by decide
theorem direkt (n : Nat) : n = n :=
  rfl
theorem mehrere {a b : Nat} (h : a = b) : b = a := by
  cases h
  rfl
example : 1 = 1 := by decide
example (n : Nat) : n ≤ n + 1 := by omega
#eval 1
end Probe
'''


class Statistik(unittest.TestCase):
    def setUp(self) -> None:
        self.m = s.zaehle_modul(PROBE, "AustrianLawLean/Probe.lean")

    def test_arten(self) -> None:
        self.assertEqual(self.m.arten, {"inductive": 1, "structure": 1, "def": 3, "theorem": 5, "example": 2})
        self.assertEqual(self.m.verboten, 0)
        self.assertEqual(s.zaehle_modul("theorem x : 1 = 2 := by sorry").verboten, 1)
        self.assertEqual(s.zaehle_modul("axiom x : False").arten, {"axiom": 1})

    def test_allgemein(self) -> None:
        self.assertEqual(self.m.allgemein, 4)   # alle außer `konkret`; Beispiele zählen nicht

    def test_beweise(self) -> None:
        self.assertEqual(self.m.beweise, {"rfl": 2, "term": 1, "decide": 2, "schritte": 1, "omega": 1})

    def test_vermerke(self) -> None:
        self.assertEqual((self.m.wertung, self.m.schluessel, self.m.nicht_modelliert), (1, 1, 0))

    def test_tabellen(self) -> None:
        mod = (self.m,)
        self.assertIn(f"| {s.wort('theorem')} | 5 |", s.deklarationen_md(mod))
        self.assertIn(f"| {s.wort('axiom')} | 0 |", s.deklarationen_md(mod))
        self.assertIn("4 (80 %) allgemein", s.allgemein_md(mod))
        self.assertIn("nicht vor", s.geschichte_md(mod, None, str))
        verlauf = s.geschichte_md(mod, {"commits": 2, "seit": "a", "wochen": [("a", 1, 1), ("b", 9, 99)]}, str)
        self.assertIn("width:20%", verlauf)
        self.assertIn("| b | 1 | 5 |", verlauf)
        self.assertEqual(s.prozent(1, 1000), "unter 1 %")

    def test_ohne_git(self) -> None:
        """In einer Kopie ohne Git-Geschichte bricht der Seitenbau nicht ab."""
        wurzel = s.ROOT
        with tempfile.TemporaryDirectory() as ordner:
            try:
                s.ROOT = Path(ordner)
                self.assertIsNone(s.geschichte())
            finally:
                s.ROOT = wurzel

    def test_erklaerungen(self) -> None:
        """Jede Beweisart, die gezählt wird, hat eine Erklärung."""
        self.assertEqual(set(s.ERKLAERUNG_BEWEISE), set(s.BEWEISARTEN))


if __name__ == "__main__":
    unittest.main()
