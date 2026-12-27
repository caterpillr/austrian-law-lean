#!/usr/bin/env python3
"""Test der Seiten „Verträge mit anderen Ländern“ und „Rechtshilfe und Auslieferung“ (tools/laendervertraege.py)."""
import re
import sys
import unittest
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import laendervertraege as l  # noqa: E402

LINK = re.compile(r"Gesetzesnummer=(\d+)")
RECHTSHILFE_TITEL = re.compile(r"Rechtshilfe|Ausliefer|Vollstreck|Vollzieh|Überstell|Beglaubig|Zivilstand|Konkurs|erichtliches Verfahren|"
                               r"Anerkennung.*Entscheid|Nachlaßangelegenheiten|Vormundschaft")
# Titel passen zum Muster, sind aber keine Verträge der vier Spalten (und stehen nicht unter „Außerdem“).
KEINE_RECHTSHILFE = {"10003767", "10003768", "10003747", "10003857", "10002980", "10002095", "10006159", "10001783", "20003373"}
STICHPROBEN = {
    "rechtshilfe": "20003994", "steuern": "10004336", "soziales": "10008450", "reisen": "10005266", "arbeit": "10008160",
    "luft": "10011597", "verkehr": "20006585", "handel": "10006121", "kultur": "20005562", "polizei": "20006075",
    "katastrophe": "20001085", "grenze": "20005012", "diplomaten": "10000349", "sonstiges": "10001291",
}


class Test(unittest.TestCase):
    def test_daten(self):
        """Jede RIS-Bezeichnung hat eine Zuordnung, Einträge gibt es, die Lean-Datei ist aktuell."""
        self.assertEqual(l.pruefe(), [])

    def test_unbekannte_bezeichnung(self):
        with self.assertRaises(ValueError):
            l.eintrag({"gesetzesnummer": "1", "typ": "Vertrag – Atlantis"})

    def test_jeder_vertrag_genau_einmal(self):
        seite = l.einsetzen((ROOT / "site" / "vertraege.md").read_text(encoding="utf-8"))
        self.assertNotIn("<!-- VERTRAEGE", seite)
        links = Counter(LINK.findall(seite))
        self.assertEqual(set(links), {g["gesetzesnummer"] for g in l.zweiseitige()})
        self.assertEqual([nr for nr, n in links.items() if n != 1], [])

    def test_anker_eindeutig(self):
        seite = l.einsetzen((ROOT / "site" / "vertraege.md").read_text(encoding="utf-8"))
        anker = re.findall(r' id="([^"]+)"', seite)
        self.assertEqual([a for a, n in Counter(anker).items() if n > 1], [])
        self.assertIn("l-deutschland", anker)

    def test_summen(self):
        zahlen = l.themen_zahlen()
        self.assertEqual(sum(v for _, v in zahlen.values()), len(l.zweiseitige()))
        je = Counter(l.thema_von(g) for g in l.zweiseitige())
        for thema, (laender, vertraege) in zahlen.items():
            self.assertEqual(vertraege, je[thema])
            self.assertLessEqual(laender, len(l.gruppen()["land"]))
        self.assertEqual(sum(len(v) for art in l.gruppen().values() for v in art.values()), len(l.zweiseitige()))
        self.assertLess(zahlen["sonstiges"][1], 200)

    def test_stichproben(self):
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for thema, nr in STICHPROBEN.items():
            with self.subTest(thema):
                self.assertEqual(l.thema_von(v[nr]), thema)
        self.assertEqual(set(STICHPROBEN), {t["id"] for t in l.daten()["themen"]})
        self.assertEqual(l.partner(v["10008450"]), ["Deutschland"])
        self.assertEqual(l.partner(v["10002535"]), ["Bahamas"])

    def test_rechtshilfe_vollstaendig(self):
        s = l.daten()["seiten"]["rechtshilfe"]
        erfasst = set(s["eintraege"]) | set(s["weitere"])
        offen = [(g["gesetzesnummer"], g["titel"]) for g in l.zweiseitige()
                 if RECHTSHILFE_TITEL.search(g["titel"]) and not re.search("Gewerblicher|akademisch", g["titel"])
                 and g["gesetzesnummer"] not in erfasst | KEINE_RECHTSHILFE]
        self.assertEqual(offen, [])

    def test_themenseite(self):
        seite = l.einsetzen((ROOT / "site" / "rechtshilfe.md").read_text(encoding="utf-8"))
        self.assertNotIn("<!-- THEMA", seite)
        s = l.daten()["seiten"]["rechtshilfe"]
        nummern = set(LINK.findall(seite))
        for nr in [*s["eintraege"], *s["weitere"], *(m["nr"] for m in s["mehrseitig"])]:
            self.assertIn(nr, nummern)
        for nr, e in s["eintraege"].items():
            self.assertRegex(e["fundstelle"], r"^(RGBl|BGBl)\. (III )?Nr\. \d+/\d{4}$", nr)
        self.assertIn(">Thailand<", seite)

    def test_steuerseite(self):
        """Jeder Vertrag des Themas „Steuern und Zoll“ steht genau einmal in der Tabelle oder unter „Weitere Verträge“."""
        s = l.daten()["seiten"]["steuern"]
        thema = {g["gesetzesnummer"] for g in l.zweiseitige() if l.thema_von(g) == "steuern"}
        self.assertEqual(set(s["eintraege"]) | set(s["weitere"]), thema)
        self.assertEqual(set(s["eintraege"]) & set(s["weitere"]), set())
        spalten = {c["id"] for c in s["spalten"]}
        for nr, e in s["eintraege"].items():
            self.assertEqual(len(e["spalten"]), 1, nr)
            self.assertLessEqual(set(e["spalten"]), spalten, nr)
            self.assertRegex(e["fundstelle"], r"^(RGBl|BGBl)\. (III )?Nr\. \d+/\d{4}$", nr)
        # Was vorher nach dem Titel bei diesem Thema lag, ist eingetragen oder ausdrücklich umgehängt.
        muster = next(t for t in l.daten()["themen"] if t["id"] == "steuern")["muster"]
        vorne = {t["id"] for t in l.daten()["themen"][:[t["id"] for t in l.daten()["themen"]].index("steuern")]}
        for g in l.zweiseitige():
            nr = g["gesetzesnummer"]
            if re.search(muster, g["titel"]) and l.thema_von(g) not in vorne and nr not in l.daten()["zuordnung"]:
                self.assertIn(nr, thema, g["titel"])
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, spalte, fundstelle in [("20002157", "einkommen", "BGBl. III Nr. 182/2002"), ("20006495", "erbschaft", "BGBl. III Nr. 115/2009"),
                                       ("20008367", "auskunft", "BGBl. III Nr. 107/2013"), ("20001584", "zoll", "BGBl. III Nr. 194/2001"),
                                       ("20004252", "sonstiges", "BGBl. III Nr. 140/2005")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), ([spalte], fundstelle), nr)
        self.assertEqual(l.thema_von(v["10005436"]), "grenze")
        seite = l.einsetzen((ROOT / "site" / "steuervertraege.md").read_text(encoding="utf-8"))
        self.assertNotIn("<!-- THEMA", seite)
        links = Counter(LINK.findall(seite))
        for nr in thema:
            self.assertGreaterEqual(links[nr], 1, nr)
        for text in ("Hongkong: <a", "Jersey: <a", "suspendiert seit 6. 12. 2023"):
            self.assertIn(text, seite)

    def test_gekuerzter_titel(self):
        g = {"gesetzesnummer": "1", "typ": "Vertrag – Polen", "titel": ("x" * 90) + " (Polen und"}
        self.assertEqual(l.titel({**g, "titel": g["titel"].ljust(100, "y")}), "x" * 90 + " …")


if __name__ == "__main__":
    unittest.main()
