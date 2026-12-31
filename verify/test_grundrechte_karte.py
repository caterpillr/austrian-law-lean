#!/usr/bin/env python3
"""Tests für tools/grundrechte_karte.py: Der Vorfilter (`vorfilter_fuer`) darf nur beschleunigen, nie Treffer unterdrücken."""

from __future__ import annotations

import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import grundrechte_karte as gk  # noqa: E402


class TestVorfilter(unittest.TestCase):
    def test_vorfilter_unterdrueckt_keinen_treffer_in_den_echten_dateien(self) -> None:
        """Für alle Einträge, Normen und Dateien der Sammlungen: Trifft das ganze Muster, trifft auch der Vorfilter
        (mit und ohne die Abschnitte „Nicht modelliert“). Damit liefert die Suche mit Vorfilter dieselben Dateien."""
        daten = gk.lade()
        alle = [d for liste in gk.sammlung_dateien().values() for d in liste]
        # Stichprobe, denn ohne Vorfilter ist die Suche langsam: jede vierte Datei und dazu jede zweite, die die EMRK nennt.
        # Ohne die zweite Gruppe hinge die Trefferzahl davon ab, welche Dateien die Zählung zufällig erwischt.
        dateien = list(dict.fromkeys(alle[::4] + [d for d in alle if "MRK" in (gk.datei_text(d) or "")][::2]))
        self.assertTrue(dateien)
        gepruefte = treffer = 0
        gesehen: set[tuple[str, ...]] = set()
        for _, e in gk.alle_eintraege(daten):
            for schluessel in e["norm"]:
                if tuple(schluessel) in gesehen:
                    continue
                gesehen.add(tuple(schluessel))
                muster = gk.muster_fuer(schluessel)
                if muster is None:
                    continue
                vf = gk.vorfilter_fuer(schluessel)
                self.assertIsNotNone(vf, schluessel)
                for d in dateien:
                    for mit_luecken, text in ((False, gk.text_ohne_luecken(d)), (True, gk.datei_text(d) or "")):
                        gepruefte += 1
                        mit = bool(gk._vorfilter_trifft(vf, d, mit_luecken) and muster.search(text))
                        ohne = bool(muster.search(text))
                        self.assertEqual(mit, ohne, f"{schluessel} in {d} (mit_luecken={mit_luecken})")
                        treffer += ohne
        self.assertGreater(gepruefte, 1000)
        self.assertGreater(treffer, 20, "die Karte findet keine Beziehungen mehr: Test prüft nichts")

    def test_beziehungen_gleich_ohne_vorfilter(self) -> None:
        """`beziehungen` für alle Einträge gleich, wenn der Vorfilter ausgeschaltet wird (trifft immer)."""
        daten = gk.lade()
        stand, sammlungen = gk.stand_laden(), gk.sammlung_dateien()
        graph, haeufig = gk.importgraph(), gk.haeufigkeit_der_module(daten)
        eintraege = [e for _, e in gk.alle_eintraege(daten)][::7]
        mit = [gk.beziehungen(e, stand, sammlungen, graph, haeufig) for e in eintraege]
        orig = gk.vorfilter_fuer
        gk.vorfilter_fuer = lambda schluessel: ""          # leeres Muster trifft immer
        try:
            ohne = [gk.beziehungen(e, stand, sammlungen, graph, haeufig) for e in eintraege]
        finally:
            gk.vorfilter_fuer = orig
        self.assertEqual(mit, ohne)

    def test_vorfilter_zusatzprotokoll_und_alias(self) -> None:
        zp = ["MRK 7. ZP", "Art", "4"]
        text = "Verstoß gegen Art. 4 des 7. Zusatzprotokoll zur Konvention"
        self.assertTrue(gk.muster_fuer(zp).search(text))
        self.assertTrue(re.search(gk.vorfilter_fuer(zp), text))
        text2 = "das 7. ZP EMRK Art 4"
        self.assertTrue(gk.muster_fuer(zp).search(text2))
        self.assertTrue(re.search(gk.vorfilter_fuer(zp), text2))
        for kurz, alias in gk.ALIAS.items():
            self.assertEqual(gk.vorfilter_fuer([kurz, "Art", "1"]), alias)


if __name__ == "__main__":
    unittest.main()
