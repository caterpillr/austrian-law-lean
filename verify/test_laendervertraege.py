#!/usr/bin/env python3
"""Test der Seiten „Verträge mit anderen Ländern“ und ihrer Themenseiten (tools/laendervertraege.py)."""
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
KEINE_RECHTSHILFE = {"10003767", "10003768", "10003747", "10003857", "10006159", "10001783", "20003373"}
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

    def test_alle_themenseiten(self):
        """Je Themenseite steht jeder Vertrag des Themas genau einmal in der Tabelle oder unter „Weitere“, mit gültiger Spalte,
        Fundstelle und Link auf der Seite."""
        seiten = {"rechtshilfe": "rechtshilfe", "steuern": "steuervertraege", "sozial": "sozialvertraege", "reisen": "reisevertraege",
                  "verkehr": "verkehrsvertraege",
                  "kultur": "kulturvertraege", "sicherheit": "sicherheitsvertraege",
                  "handel": "wirtschaftsvertraege", "grenze": "grenzvertraege",
                  "diplomaten": "konsularvertraege", "sonstiges": "weiterevertraege"}
        self.assertEqual(set(seiten), set(l.daten()["seiten"]))
        for name, datei in seiten.items():
            with self.subTest(name):
                s = l.daten()["seiten"][name]
                themen = {t["id"] for t in l.daten()["themen"] if name in (t.get("seite"), t.get("auf_seite"))}
                thema = {g["gesetzesnummer"] for g in l.zweiseitige() if l.thema_von(g) in themen}
                self.assertEqual(set(s["eintraege"]) | set(s["weitere"]), thema)
                self.assertEqual(set(s["eintraege"]) & set(s["weitere"]), set())
                # Was nach dem Titelmuster zum Thema gehört, ist eingetragen oder ausdrücklich umgehängt.
                ids = [t["id"] for t in l.daten()["themen"]]
                for t in l.daten()["themen"]:
                    if t.get("seite") == name and "muster" in t:
                        vorne = set(ids[:ids.index(t["id"])])
                        for g in l.zweiseitige():
                            if (re.search(t["muster"], g["titel"]) and g["gesetzesnummer"] not in l.daten()["zuordnung"]
                                    and l.thema_von(g) not in vorne):
                                self.assertIn(g["gesetzesnummer"], thema, g["titel"])
                spalten = {c["id"] for c in s["spalten"]}
                for nr, e in s["eintraege"].items():
                    self.assertTrue(e["spalten"] and set(e["spalten"]) <= spalten, nr)
                    self.assertRegex(e["fundstelle"], r"^(RGBl|BGBl)\. ((III|II|I) )?Nr\. \d+/\d{4}$", nr)
                seite = l.einsetzen((ROOT / "site" / f"{datei}.md").read_text(encoding="utf-8"))
                self.assertNotIn("<!-- THEMA", seite)
                nummern = set(LINK.findall(seite))
                self.assertLessEqual(thema | {m["nr"] for m in s["mehrseitig"]}, nummern)

    def test_sozialseite(self):
        s = l.daten()["seiten"]["sozial"]
        for nr, spalte, fundstelle in [("20010327", "abkommen", "BGBl. III Nr. 154/2018"), ("10008231", "abkommen", "BGBl. Nr. 4/1969"),
                                       ("10008451", "arbeitslos", "BGBl. Nr. 515/1979"), ("20000571", "kosten", "BGBl. III Nr. 58/2000"),
                                       ("20012430", "durchfuehrung", "BGBl. III Nr. 198/2023")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), ([spalte], fundstelle), nr)
        self.assertIn("20005569", s["weitere"])  # aufgehoben, das neue Abkommen mit Montenegro steht in der Tabelle
        self.assertIn("10008988", s["weitere"])  # Kündigung 1996
        seite = l.einsetzen((ROOT / "site" / "sozialvertraege.md").read_text(encoding="utf-8"))
        self.assertIn("Québec: Pension", seite)
        self.assertIn("BGBl. III Nr. 132/2012", seite)
        self.assertNotIn("Frühere Staaten", seite)
        # „Umfasst“ nur für Staaten außerhalb von EU, EWR und Schweiz.
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        eu = {"Belgien", "Bulgarien", "Dänemark", "Deutschland", "Finnland", "Frankreich", "Griechenland", "Irland", "Island",
              "Italien", "Kroatien", "Liechtenstein", "Luxemburg", "Niederlande", "Norwegen", "Polen", "Portugal", "Rumänien",
              "Schweden", "Schweiz", "Slowakei", "Slowenien", "Spanien", "Tschechien", "Ungarn", "Zypern"}
        for nr, e in s["eintraege"].items():
            if "umfasst" in e:
                self.assertNotIn(l.partner(v[nr])[0], eu, nr)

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

    def test_reiseseite(self):
        s = l.daten()["seiten"]["reisen"]
        for nr, spalte, fundstelle in [("10005266", "diplomaten", "BGBl. Nr. 216/1960"), ("10005357", "visum", "BGBl. Nr. 306/1970"),
                                       ("10005229", "visum", "BGBl. Nr. 27/1952"), ("20007952", "rueck", "BGBl. III Nr. 116/2012"),
                                       ("10008198", "arbeit", "BGBl. Nr. 164/1964"), ("20009405", "grenze", "BGBl. III Nr. 184/2015")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), ([spalte], fundstelle), nr)
        self.assertIn("10005198", s["weitere"])
        for nr in ("10005442", "10005430", "10005392"):
            self.assertTrue(s["eintraege"][nr]["eingeschraenkt"], nr)
        # In der Spalte für Diplomaten- und Dienstpässe steht kein Vertrag, dessen Titel gewöhnliche Pässe nennt.
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, e in s["eintraege"].items():
            if e["spalten"] == ["diplomaten"]:
                self.assertNotIn("ewöhnlich", v[nr]["titel"], nr)
        seite = l.einsetzen((ROOT / "site" / "reisevertraege.md").read_text(encoding="utf-8"))
        for text in ("ob jemand ein Visum braucht", "BGBl. Nr. 405/1981", "Protokoll zum EU-Abkommen", "Frühere Staaten"):
            self.assertIn(text, seite)

    def test_verkehrsseite(self):
        s = l.daten()["seiten"]["verkehr"]
        for nr, spalte, fundstelle in [("10011337", ["flug"], "BGBl. Nr. 129/1960"), ("20006585", ["lkw"], "BGBl. III Nr. 130/2009"),
                                       ("20002247", ["bus"], "BGBl. III Nr. 218/2002"), ("10011660", ["schiff"], "BGBl. Nr. 219/1987"),
                                       ("20005150", ["bahn", "grenze"], "BGBl. III Nr. 177/2006"),
                                       ("10011534", ["sonstiges"], "BGBl. Nr. 186/1981")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), (spalte, fundstelle), nr)
        for nr in ("20000431", "10005628", "10011256"):  # einzelne Grenzübergänge und Grenzstrecken
            self.assertIn(nr, s["weitere"])
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        # Handels- und Schiffahrtsverträge sowie die Luftraumsicherung gehören zu anderen Themen.
        for nr, thema in [("10006158", "handel"), ("20010546", "polizei"), ("10011337", "luft"), ("20006585", "verkehr")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        seite = l.einsetzen((ROOT / "site" / "verkehrsvertraege.md").read_text(encoding="utf-8"))
        for text in ("Art. 15 Abs. 4", "Fluggastrechte", "nur Ausnahmen für ein Flugplatzfest 2026", "Frühere Staaten",
                     "Grenzübergang Aach", "Montrealer"):
            self.assertIn(text, seite)

    def test_kulturseite(self):
        s = l.daten()["seiten"]["kultur"]
        for nr, spalte, fundstelle in [("10009306", ["zeugnisse"], "BGBl. Nr. 3/1969"), ("20003247", ["zeugnisse"], "BGBl. III Nr. 6/2004"),
                                       ("20005129", ["allgemein"], "BGBl. III Nr. 164/2006"), ("20009459", ["film"], "BGBl. III Nr. 8/2016"),
                                       ("10009774", ["schulen"], "BGBl. Nr. 665/1991"), ("20008494", ["kulturgut"], "BGBl. III Nr. 166/2013")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), (spalte, fundstelle), nr)
        self.assertIn("20008586", s["weitere"])  # internationale Einrichtung
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, thema in [("10009297", "kultur"), ("10010055", "kultur"), ("20012032", "kultur"), ("10000090", "sonstiges")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        # Die Länder im Hinweis oben sind genau die der Spalte Zeugnisse mit diesem Inhalt.
        matura = {l.partner(v[nr])[0] for nr, e in s["eintraege"].items() if e["vor"].startswith("Matura")}
        self.assertEqual(matura, {"Bulgarien", "Finnland", "Kosovo", "Kroatien", "Liechtenstein", "Montenegro", "Nordmazedonien",
                                  "Rumänien", "Slowenien", "Ungarn", "Jugoslawien", "Bundesrepublik Jugoslawien"})
        seite = l.einsetzen((ROOT / "site" / "kulturvertraege.md").read_text(encoding="utf-8"))
        for text in ("Nostrifikation", "Lissabonner", "UNESCO-Welterbe", "Liste durch den Notenwechsel 1996 ersetzt",
                     "Frühere Staaten", "Art. VI.3"):
            self.assertIn(text, seite)

    def test_sicherheitsseite(self):
        s = l.daten()["seiten"]["sicherheit"]
        for nr, spalte, fundstelle in [("20004503", ["polizei"], "BGBl. III Nr. 210/2005"), ("20007867", ["kriminal"], "BGBl. III Nr. 89/2012"),
                                       ("20011257", ["geheim"], "BGBl. III Nr. 118/2020"), ("20006501", ["militaer"], "BGBl. III Nr. 113/2009"),
                                       ("10005818", ["katastrophe"], "BGBl. Nr. 489/1992"), ("20001014", ["strahlen"], "BGBl. III Nr. 201/2000")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), (spalte, fundstelle), nr)
        self.assertIn("20010209", s["weitere"])
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, thema in [("20004503", "polizei"), ("10005818", "katastrophe"), ("20004858", "rechtshilfe")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        seite = l.einsetzen((ROOT / "site" / "sicherheitsvertraege.md").read_text(encoding="utf-8"))
        for text in ("Art. 15", "Vertrag von Prüm", "Schengener", "frühzeitige Benachrichtigung", "rechtshilfe.html"):
            self.assertIn(text, seite)

    def test_wirtschaftsseite(self):
        s = l.daten()["seiten"]["handel"]
        for nr, spalte, fundstelle in [("20008056", ["invest"], "BGBl. III Nr. 157/2012"), ("10006811", ["invest"], "BGBl. Nr. 537/1986"),
                                       ("10006121", ["handel"], "BGBl. Nr. 135/1921"), ("10002367", ["schutz"], "BGBl. Nr. 196/1976"),
                                       ("20008347", ["entwicklung"], "BGBl. III Nr. 98/2013"), ("10003791", ["kredit"], "BGBl. Nr. 219/1936"),
                                       ("10010319", ["pruef"], "BGBl. Nr. 269/1965"), ("10006471", ["sonstiges"], "BGBl. Nr. 532/1976")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), (spalte, fundstelle), nr)
        self.assertIn("10007849", s["weitere"])  # Handelsabkommen gekündigt
        self.assertTrue(s["eintraege"]["20001631"]["eingeschraenkt"])
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, thema in [("10010342", "grenze"), ("10001066", "diplomaten"), ("20008056", "handel")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        # Die Zahl im Hinweis oben ist die der heutigen Staaten mit einem Eintrag in der Spalte Investitionsschutz.
        staaten = {p for nr, e in s["eintraege"].items() if "invest" in e["spalten"] and not e["nachtrag"]
                   and l.eintrag(v[nr])["art"] == "land" for p in l.partner(v[nr])}
        text = (ROOT / "site" / "wirtschaftsvertraege.md").read_text(encoding="utf-8")
        self.assertIn(f"Mit {len(staaten)} heutigen Staaten", text)
        seite = l.einsetzen(text)
        for wort in ("C-284/16", "Frühere Staaten", "New Yorker", "UN-Kaufrecht", "zum 1. 12. 2031"):
            self.assertIn(wort, seite)

    def test_grenzseite(self):
        s = l.daten()["seiten"]["grenze"]
        for nr, spalte, fundstelle in [("20005012", ["verlauf"], "BGBl. III Nr. 150/2006"), ("10005576", ["uebergang"], "BGBl. Nr. 122/1985"),
                                       ("20012895", ["wasser"], "BGBl. III Nr. 66/2025"), ("10010604", ["umwelt"], "BGBl. Nr. 39/1990"),
                                       ("10006242", ["sonstiges"], None)]:
            e = s["eintraege"][nr]
            self.assertEqual(e["spalten"], spalte, nr)
            if fundstelle:
                self.assertEqual(e["fundstelle"], fundstelle, nr)
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, thema in [("10006242", "grenze"), ("20001621", "diplomaten"), ("10010293", "grenze")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        seite = l.einsetzen((ROOT / "site" / "grenzvertraege.md").read_text(encoding="utf-8"))
        for wort in ("Art. 22", "reisevertraege.html", "Alpenkonvention", "Bodensee", "Frühere Staaten"):
            self.assertIn(wort, seite)

    def test_jeder_vertrag_auf_genau_einer_themenseite(self):
        """Nach den Themenseiten fehlt kein zweiseitiger Vertrag, und keiner steht doppelt."""
        je = Counter()
        for s in l.daten()["seiten"].values():
            je.update([*s["eintraege"], *s.get("weitere", {})])
        self.assertEqual(set(je), {g["gesetzesnummer"] for g in l.zweiseitige()})
        self.assertEqual([nr for nr, n in je.items() if n != 1], [])

    def test_konsularseite(self):
        s = l.daten()["seiten"]["diplomaten"]
        for nr, spalte, fundstelle in [("10000582", "konsular", "BGBl. Nr. 383/1975"), ("20006640", "vertretung", "BGBl. III Nr. 138/2009"),
                                       ("10005463", "visum", "BGBl. Nr. 227/1978"), ("10001529", "sitz", "BGBl. III Nr. 99/1998"),
                                       ("10000711", "gemeinsam", "BGBl. Nr. 363/1981"), ("20012395", "tagung", "BGBl. III Nr. 177/2023"),
                                       ("10005375", "sonst", "BGBl. Nr. 239/1972")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), ([spalte], fundstelle), nr)
        self.assertIn("10001508", s["weitere"])  # laut RIS außer Kraft
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        org = {c["id"] for c in s["spalten"] if c.get("org")}
        for nr, e in s["eintraege"].items():  # Organisationsspalten nur bei Organisationen, die anderen nur bei Staaten
            self.assertEqual(set(l.partner(v[nr])) <= l.organisationen_namen(), set(e["spalten"]) <= org, nr)
        seite = l.einsetzen((ROOT / "site" / "konsularvertraege.md").read_text(encoding="utf-8"))
        for wort in ("Art. 36 Abs. 1 lit. b", "Art. 23 AEUV", "§ 3 Abs. 2", "(in Österreich: Innsbruck)", "Frühere Staaten"):
            self.assertIn(wort, seite)
        # Je Organisation eine eigene Tabelle; keine Organisation steht als Land in der Staatentabelle.
        for name in ("Vereinte Nationen (UNO)", "OPEC", "Internationale Atomenergie-Organisation (IAEO)"):
            self.assertRegex(seite, rf"<h3 id=\"o-[a-z0-9-]+\">{re.escape(name)}")
        for name in l.organisationen_namen():
            self.assertNotIn(f"<td><b>{name}</b></td>", seite)

    def test_weitereseite(self):
        s = l.daten()["seiten"]["sonstiges"]
        for nr, spalte, fundstelle in [("10009196", "kirche", "BGBl. II Nr. 2/1934"), ("10000160", "freundschaft", "BGBl. Nr. 20/1931"),
                                       ("20001135", "kriegsfolgen", "BGBl. III Nr. 17/2001"), ("10001291", "weitergeltung", "BGBl. Nr. 257/1994"),
                                       ("10012678", "raum", "BGBl. Nr. 686/1996"), ("20002248", "technik", "BGBl. III Nr. 219/2002")]:
            self.assertEqual((s["eintraege"][nr]["spalten"], s["eintraege"][nr]["fundstelle"]), ([spalte], fundstelle), nr)
        v = {g["gesetzesnummer"]: g for g in l.zweiseitige()}
        for nr, thema in [("10002980", "rechtshilfe"), ("10002095", "rechtshilfe"), ("10005117", "rechtshilfe"), ("10000721", "rechtshilfe"),
                          ("20003373", "reisen"), ("10000812", "diplomaten"), ("10009268", "kultur"), ("20008396", "verkehr")]:
            self.assertEqual(l.thema_von(v[nr]), thema, nr)
        seite = l.einsetzen((ROOT / "site" / "weiterevertraege.md").read_text(encoding="utf-8"))
        for wort in ("Art. VI § 1", "Südtiroler Rückoptanten", "Amateurfunk", "Frühere Staaten"):
            self.assertIn(wort, seite)

    def test_gekuerzter_titel(self):
        g = {"gesetzesnummer": "1", "typ": "Vertrag – Polen", "titel": ("x" * 90) + " (Polen und"}
        self.assertEqual(l.titel({**g, "titel": g["titel"].ljust(100, "y")}), "x" * 90 + " …")


if __name__ == "__main__":
    unittest.main()
