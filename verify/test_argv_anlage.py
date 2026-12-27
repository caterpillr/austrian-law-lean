#!/usr/bin/env python3
"""Vergleicht die Buchstaben der Anlage der ARG-Verordnung mit der Liste `buchstabenListe` in
`AustrianLawLean/ARGV/Ausnahmekatalog.lean` (der Lean-Satz `jeder_buchstabe_hat_zeile` verlangt zu jedem Eintrag eine Zeile).

Offline: liest nur den Zwischenspeicher (`NOR40272174.html`); ohne ihn wird übersprungen.
    python3 verify/test_argv_anlage.py
"""
from __future__ import annotations

import re
import sys
import unittest
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import zwischenspeicher  # noqa: E402

DOKUMENT = "NOR40272174.html"
LEAN = ROOT / "AustrianLawLean" / "ARGV" / "Ausnahmekatalog.lean"
LEERE_TAGS = {"br", "img", "meta", "link", "input", "hr"}
# VIII Z 14 lit b: Der RIS-Text führt „b) aa) Sauerprodukte“ im Schlussteil von lit a.
BERICHTIGT = {(8, 140): [11, 12, 13, 14, 15, 16, 17, 21, 22, 23, 24, 25]}


class Anlage(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.stapel: list[tuple[str, str]] = []
        self.abschnitt = 0
        self.ziffer: str | None = None
        self.lit: str | None = None
        self.sublit: str | None = None
        self.stellen: set[tuple[int, str, str, str | None]] = set()

    def handle_starttag(self, tag, attrs):
        if tag not in LEERE_TAGS:
            self.stapel.append((tag, dict(attrs).get("class") or ""))

    def handle_endtag(self, tag):
        if tag in LEERE_TAGS:
            return
        while self.stapel and self.stapel.pop()[0] != tag:
            pass

    def handle_data(self, daten):
        klassen = [k for _, k in self.stapel]
        d = daten.strip()
        if not d or any("sr-only" in k for k in klassen):
            return

        def hat(p):
            return any(k.startswith(p) for k in klassen)

        if hat("ErlUeberschrL"):
            if re.match(r"[IVX]+\.", d):
                self.abschnitt += 1
                self.ziffer = self.lit = self.sublit = None
        elif self.abschnitt and hat("SymE1"):
            self.ziffer, self.lit, self.sublit = d.rstrip(".").strip(), None, None
        elif self.abschnitt and hat("SymE2"):
            self.lit, self.sublit = d.rstrip(")").strip(), None
            self._merke()
        elif self.abschnitt and hat("SymE3"):
            self.sublit = d.rstrip(")").strip()
            self._merke()

    def _merke(self):
        if self.ziffer and self.lit:
            self.stellen.add((self.abschnitt, self.ziffer, self.lit, self.sublit))


def buchstaben(html: str) -> list[tuple[int, int, int]]:
    """(Abschnitt, Ziffer · 10 [+ 1 für den Zusatz a], Buchstabe · 10 + Unterbuchstabe) je Blatt."""
    p = Anlage()
    p.feed(html)
    je_ziffer: dict[tuple[int, int], set[int]] = {}
    hat_sub = {(a, z, l) for a, z, l, s in p.stellen if s}
    for a, z, l, s in p.stellen:
        m = re.fullmatch(r"(\d+)(a?)\)?", z)
        if not m or not re.fullmatch(r"[a-z]", l) or (s is None and (a, z, l) in hat_sub):
            continue
        code = int(m.group(1)) * 10 + (1 if m.group(2) else 0)
        nr = (ord(l) - ord("a") + 1) * 10
        if s:
            nr += ord(s[0]) - ord("a") + 1
        je_ziffer.setdefault((a, code), set()).add(nr)
    for k, v in BERICHTIGT.items():
        je_ziffer[k] = set(v)
    return sorted((a, c, n) for (a, c), v in je_ziffer.items() for n in v)


def lean_liste() -> list[tuple[int, int, int]]:
    text = LEAN.read_text(encoding="utf-8")
    anfang = text.index("def buchstabenListe")
    block = text[anfang:text.index("\n\n", anfang)]
    return [tuple(map(int, t)) for t in re.findall(r"\((\d+),\s*(\d+),\s*(\d+)\)", block)]


def quelle() -> Path | None:
    for d in zwischenspeicher.leseverzeichnisse():
        if (d / DOKUMENT).is_file():
            return d / DOKUMENT
    return None


class AnlageTest(unittest.TestCase):
    def test_liste_deckt_alle_buchstaben(self):
        pfad = quelle()
        if pfad is None:
            self.skipTest(f"{DOKUMENT} nicht im Zwischenspeicher")
        self.assertEqual(lean_liste(), buchstaben(pfad.read_text(encoding="utf-8")))

    def test_fehlender_buchstabe_faellt_auf(self):
        pfad = quelle()
        if pfad is None:
            self.skipTest(f"{DOKUMENT} nicht im Zwischenspeicher")
        self.assertNotEqual(lean_liste()[1:], buchstaben(pfad.read_text(encoding="utf-8")))


if __name__ == "__main__":
    unittest.main()
