#!/usr/bin/env python3
"""Selbsttest für `tools/codezeilen.py`: Was zählt als Code, was als Kommentar?"""
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import codezeilen as c  # noqa: E402


class Zeilen(unittest.TestCase):
    def test_lean(self) -> None:
        self.assertEqual(c.lean('/-! Kopf\n\n/- innen -/ noch\n-/\n\ndef a := 1 -- Rest\n-- nur Kommentar\n'), (1, 4))
        self.assertEqual(c.lean('def s := "-- kein\n/- Kommentar"\n/-- Text -/ def b := 2\n'), (3, 0))
        self.assertEqual(c.lean("def z := '\"'\n-- danach\ndef a' := 1\n"), (2, 1))
        self.assertEqual(c.lean("def a := 1\n/- offen\nbis zum Ende"), (1, 2))
        self.assertEqual(c.lean(""), (0, 0))

    def test_python(self) -> None:
        self.assertEqual(c.python('"""Kopf\n\nmehr"""\nimport re  # Rest\n# nur\ndef f():\n    """Doc"""\n    return """a\nb"""\n'), (4, 4))
        self.assertEqual(c.python('x = [\n    "a",  # eins\n    # zwei\n]\n'), (3, 1))

    def test_web(self) -> None:
        self.assertEqual(c.web('// eins\nconst u = "https://a.at";\n/* zwei\n * drei\n */\nf(); // Rest\n\n<!-- vier -->\n{/* fünf */}\n<p>'), (3, 6))
        self.assertEqual(c.web("/* a */ f();\n"), (1, 0))

    def test_css(self) -> None:
        self.assertEqual(c.css('/* a\n b */\na { color: red } /* c */\nb::after { content: "/*" }\n'), (2, 2))

    def test_shell(self) -> None:
        self.assertEqual(c.shell("#!/bin/bash\n# Kommentar\n\necho hallo # Rest\n"), (2, 1))

    def test_bestand(self) -> None:
        """Jede Sprache findet Dateien; bei Lean und Python gibt es Code und Kommentar."""
        klein = {s: w for s, w in c.SPRACHEN.items() if s != "Lean"}
        for sprache, (zaehler, muster) in klein.items():
            dateien = [f for m in muster for f in ROOT.glob(m)]
            self.assertTrue(dateien, sprache)
            for f in dateien:
                t = f.read_text(encoding="utf-8")
                self.assertEqual(sum(zaehler(t)), sum(1 for z in t.split("\n") if z.strip()), str(f))


if __name__ == "__main__":
    unittest.main()
