#!/usr/bin/env python3
"""Offline-Tests für die Gruppen kleiner Gesetze (tools/gesetzesgruppen.py, site/gesetzesgruppen.json, site/gruppen-geo.json).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetzesgruppen.py

Geprüft wird: die Regel einer Gruppe (Titelmuster, Typ, Rechtskreis, Ausnahmen, Liste); dass jeder Eintrag aus
`site/umfang.json` höchstens einer Gruppe angehört und eine doppelte Zuordnung den Bau abbricht; die Zählungen der Seiten
gegen `site/umfang.json` (unabhängig nachgezählt) und dass die Summen der Bestimmungen im RIS gleich bleiben (was im Modell zählt, prüft
`verify/test_umfang_karte.py`); dass Gesetze mit
Lean-Modulen in der Liste aller Gesetze einzeln bleiben; die Orte aus den Titeln der Notarstellen-Verordnungen und ihre
Zuordnung zu Gemeinde und Bundesland (Wiener Bezirke zu Wien, nichts geraten); die Karte (Stufen, Zahlen je Land); und die Grafiken
(Monat, Jahr, Straße, Gemeinden, Grad, Nennwert, VfGH-Art aus den Titeln: echte Beispiele und Grenzfälle, nichts geraten, jede
Verordnung zählt genau einmal, Lücken stimmen).
"""
from __future__ import annotations

import json
import math
import re
import struct
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesetzesgruppen as gg  # noqa: E402
import gruppen_geo as gv  # noqa: E402

UMFANG = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
GEO = json.loads((ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8"))


def eintrag(titel: str, typ: str = "V", kreis: str = "Bund", nr: str = "1", dokumente: int = 2) -> dict:
    return {"kreis": kreis, "gesetzesnummer": nr, "titel": titel, "typ": typ, "dokumente": dokumente}


class Regel(unittest.TestCase):
    def test_titel_typ_kreis(self) -> None:
        r = {"titel": "Notarstelle", "typ": ["V"], "kreis": ["Bund"]}
        self.assertTrue(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns")))
        self.assertFalse(gg.passt(r, eintrag("Notariatsordnung", typ="BG")))
        self.assertFalse(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns", typ="BG")))
        self.assertFalse(gg.passt(r, eintrag("Errichtung einer Notarstelle in Schruns", kreis="Tirol")))

    def test_ohne_und_liste(self) -> None:
        r = {"titel": "^Akademischer Grad", "ohne": ["7"], "liste": [["Wien", "9"]]}
        self.assertTrue(gg.passt(r, eintrag("Akademischer Grad „MSc“", nr="6")))
        self.assertFalse(gg.passt(r, eintrag("Akademischer Grad „MSc“", nr="7")))
        self.assertTrue(gg.passt(r, eintrag("ganz anders", kreis="Wien", nr="9")))
        self.assertFalse(gg.passt({"liste": [["Wien", "9"]]}, eintrag("Akademischer Grad", nr="6")))

    def test_hoechstens_eine_gruppe(self) -> None:
        gruppen = [{"id": "a", "regel": {"titel": "Notar"}}, {"id": "b", "regel": {"titel": "stelle"}}]
        with self.assertRaises(ValueError):
            gg.zuordnen([eintrag("Errichtung einer Notarstelle")], gruppen)
        self.assertEqual(gg.zuordnen([eintrag("Notariatsordnung")], gruppen), {("Bund", "1"): "a"})

    def test_kaufkraft_regel_trifft_auch_doppeltes_leerzeichen_und_gekuerzten_kurztitel(self) -> None:
        """Drei Monatsverordnungen entgingen der Regel: Nr. 157/2022 und 178/2023 (doppeltes Leerzeichen nach „von“) und Nr. 343/2022
        (der Kurztitel lässt „Kaufkraftausgleichszulagen“ aus). Fremdes darf nicht hineinkommen."""
        g = next(x for x in gg.laden() if x["id"] == "kaufkraftausgleichszulagen")["regel"]
        pre = "Festsetzung von Hundertsätzen für die Bemessung von"
        for t in (pre + " Kaufkraftausgleichszulagen für im Ausland verwendete Beamte und Vertragsbedienstete des Bundes",
                  pre + "  Kaufkraftausgleichszulagen für im Ausland verwe", pre + " für im Ausland verwendete Beamte und Vertragsbed"):
            self.assertTrue(gg.passt(g, eintrag(t)), t)
        for t in ("Festsetzung von Hundertsätzen für die Bemessung der Kaufkraft", pre + " Gebühren", "Betragsanpassung der Leistungen"):
            self.assertFalse(gg.passt(g, eintrag(t)), t)
        self.assertFalse(gg.passt(g, eintrag(pre + " Kaufkraftausgleichszulagen", typ="BG")))
        # in site/umfang.json: dieselben Treffer wie die einfache Titelsuche nach „Hundertsätze … Bemessung von“ mit Typ V, Bund
        treffer = [e["gesetzesnummer"] for e in UMFANG["gesetze"] if gg.passt(g, e)]
        suche = [e["gesetzesnummer"] for e in UMFANG["gesetze"] if e["kreis"] == "Bund" and e["typ"] == "V"
                 and gg.glatt(e["titel"] or "").startswith(pre + " ")
                 and ("Kaufkraftausgleichszulagen" in e["titel"] or "für im Ausland verwendete" in e["titel"])]
        self.assertEqual(sorted(treffer), sorted(suche))
        for nr in ("20011887", "20012011", "20012283"):
            self.assertIn(nr, treffer)

    def test_section_control_titelregel(self) -> None:
        """Die Titelregel der Gruppe `section-control` nimmt auch „2. Section Control-Messstreckenverordnung …“ (BGBl. II Nr. 278/2022, im RIS mit geschütztem Leerzeichen) mit,
        nicht aber Änderungsverordnungen oder andere Rechtsarten; ohne die vorangestellte Zählung fehlt diese Verordnung (Review vom 17. 12. 2026)."""
        regel = next(g for g in gg.laden() if g["id"] == "section-control")["regel"]
        self.assertTrue(gg.passt(regel, eintrag("Section Control-Messstreckenverordnung Pichl")))
        self.assertTrue(gg.passt(regel, eintrag("2.\xa0Section Control-Messstreckenverordnung A\xa04 Fischamend-Bruck 2022")))
        self.assertTrue(gg.passt(regel, eintrag("2. Section Control-Messstreckenverordnung A 4 Fischamend-Bruck 2022")))
        self.assertFalse(gg.passt(regel, eintrag("Änderungsverordnung Section Control-Messstreckenverordnung A 7 Urfahr-Dornach 2023")))
        self.assertFalse(gg.passt(regel, eintrag("Section Control-Messstreckenverordnung Pichl", typ="K")))
        self.assertFalse(gg.passt(regel, eintrag("Section Control-Messstreckenverordnung Pichl", kreis="Tirol")))
        alt = dict(regel, titel="^Section Control-Messstreckenverordnung")            # die Regel vor dem Review
        self.assertFalse(gg.passt(alt, eintrag("2.\xa0Section Control-Messstreckenverordnung A\xa04 Fischamend-Bruck 2022")))
        # jeder Titel in `site/umfang.json`, der Typ V im Bund ist und diese Wörter enthält, gehört dazu (Vollständigkeit): 45 Verordnungen, darunter 20011962
        alle = [e for e in UMFANG["gesetze"] if e["typ"] == "V" and e["kreis"] == "Bund" and "Section Control-Messstreckenverordnung" in (e["titel"] or "")]
        self.assertTrue(all(gg.passt(regel, e) for e in alle), [e["titel"] for e in alle if not gg.passt(regel, e)])
        zu = gg.zuordnen(UMFANG["gesetze"], gg.laden())
        self.assertEqual(len([k for k, i in zu.items() if i == "section-control"]), len(alle))
        self.assertEqual(len(alle), 45)
        self.assertEqual(zu[("Bund", "20011962")], "section-control")

    def test_markt_stadt_titelregel(self) -> None:
        """Die Regel der Gruppe `markt-stadterhebung`: die Titel der Länder (Burgenland, Salzburg, Tirol, Vorarlberg) aus dem RIS, nicht aber Änderungen von Gemeindegrenzen,
        Standortverordnungen oder Landesrecht anderer Länder; jeder passende Titel in `site/umfang.json` ist in der Gruppe (66, Burgenland 54, Salzburg 10, Tirol 1, Vorarlberg 1)."""
        regel = next(g for g in gg.laden() if g["id"] == "markt-stadterhebung")["regel"]
        for kreis, titel, typ in (
                ("Burgenland", 'Verleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Großpetersdorf', "V"),
                ("Burgenland", 'Weiterverleihung des Rechtes zur Führung der Bezeichnung "Marktgemeinde" an mehrere Gemeinden', "V"),
                ("Burgenland", 'Verleihung des Rechts zur Führung der Bezeichnung "Marktgemeinde" an die Gemeinde Neustift an der Lafnitz', "V"),
                ("Salzburg", "Erklärung der Gemeinde Eugendorf zum Markt", "K"),
                ("Salzburg", "Gemeinde Mariapfarr; Erklärung zum Markt", "V"),
                ("Salzburg", "Stadterhebung - Marktgemeinde St Johann im Pongau", "LG"),
                ("Salzburg", "Gesetz mit dem die Marktgemeinde Mittersill zur Stadt erhoben wird", "LG"),
                ("Tirol", "Erhebung der Marktgemeinde Reutte zur Stadtgemeinde", "LG"),
                ("Tirol", "Erhebung der Marktgemeinde Wörgl zur Stadt", "LG"),
                ("Vorarlberg", "Verordnung der Landesregierung über die Verleihung des Rechtes zur Führung der Bezeichnung „Marktgemeinde“ an die Gemeinde Egg", "V")):
            with self.subTest(titel=titel):
                self.assertTrue(gg.passt(regel, eintrag(titel, typ, kreis)))
        # andere Länder: dieselben Wörter treffen nicht (ihre Erhebungen stehen im RIS nur als Kundmachung im Landesgesetzblatt, nicht im konsolidierten Bestand der Gruppe)
        for kreis in ("Kärnten", "Niederösterreich", "Oberösterreich", "Steiermark", "Wien", "Bund"):
            self.assertFalse(gg.passt(regel, eintrag("Erklärung der Gemeinde X zum Markt", "V", kreis)), kreis)
        # Verwandtes, das nicht dazugehört: Grenzänderungen, Standortverordnungen, Gemeindevereinigungen
        for kreis, titel in (("Salzburg", "Erklärung zum Marktplatz"), ("Tirol", "Erklärung der Gemeinde X zum Marktgebiet"),
                             ("Salzburg", "Grenze zwischen der Gemeinde Hollersbach im Pinzgau und der Stadtgemeinde Mittersill; Änderung"),
                             ("Salzburg", "Standortverordnung Stadtgemeinde Mittersill – Projekt im Bereich der GP 88/1, KG Mittersill Schloss"),
                             ("Burgenland", "Gemeindestrukturverbesserungsgesetz"), ("Tirol", "Wildbäche im Bezirk Reutte, Festlegung der Einzugsgebiete")):
            self.assertFalse(gg.passt(regel, eintrag(titel, "V", kreis)), titel)
        alle = [e for e in UMFANG["gesetze"] if gg.passt(regel, e)]
        zu = gg.zuordnen(UMFANG["gesetze"], gg.laden())
        self.assertEqual(sorted(k for k, i in zu.items() if i == "markt-stadterhebung"), sorted((e["kreis"], e["gesetzesnummer"]) for e in alle))
        from collections import Counter
        self.assertEqual(Counter(e["kreis"] for e in alle), Counter({"Burgenland": 54, "Salzburg": 10, "Tirol": 1, "Vorarlberg": 1}))
        self.assertEqual(len(alle), 66)

    def test_echte_gruppen_ohne_doppel(self) -> None:
        gruppen = gg.laden()
        zu = gg.zuordnen(UMFANG["gesetze"], gruppen)   # bricht bei doppelter Zuordnung ab
        self.assertTrue(set(zu.values()) == {g["id"] for g in gruppen}, "jede Gruppe hat Einträge")

    def test_rechtsgrundlagen_nicht_in_der_gruppe(self) -> None:
        gruppen = gg.laden()
        zu = gg.zuordnen(UMFANG["gesetze"], gruppen)
        for g in gruppen:
            for k, nr in g.get("rechtsgrundlagen", []):
                self.assertNotIn((k, nr), zu, f"{g['id']}: Rechtsgrundlage {nr} darf nicht selbst gruppiert sein")
        titel = {(e["kreis"], e["gesetzesnummer"]): e["titel"] for e in UMFANG["gesetze"]}
        notare = [titel[k] for k, i in zu.items() if i == "notare"]
        self.assertFalse(any(re.search(r"Notariat", t) for t in notare), "Notariatsordnung u. ä. bleiben einzeln")


class Zaehlung(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten()}

    def test_zahlen_gegen_umfang(self) -> None:
        for g in gg.laden():
            r = g["regel"]
            # unabhängig nachgezählt: direkt mit re und den Feldern von site/umfang.json
            m = [e for e in UMFANG["gesetze"] if [e["kreis"], e["gesetzesnummer"]] in r.get("liste", [])
                 or (re.search(r["titel"], e["titel"] or "") and e["typ"] in r.get("typ", [e["typ"]]) and e["kreis"] in r.get("kreis", [e["kreis"]])
                     and e["gesetzesnummer"] not in r.get("ohne", []))]
            d = self.daten[g["id"]]
            self.assertEqual(d["n"], len(m), g["id"])
            self.assertEqual(d["dokumente"], sum(e["dokumente"] for e in m), g["id"])
            self.assertEqual(len(d["zeilen"]), d["n"])

    def test_notare_rund_240(self) -> None:
        d = self.daten["notare"]
        self.assertGreaterEqual(d["n"], 230)
        self.assertTrue(all(z["typ"] == "V" and z["kreis"] == "Bund" for z in d["zeilen"]))

    def test_summen_unveraendert(self) -> None:
        """Die Gruppen ändern nichts an der Gesamtzahl der Bestimmungen im RIS (site/umfang.json); die Zahl im Modell: test_umfang_karte.py."""
        for kreis, soll in UMFANG["dokumente"].items():
            ist = sum(e["dokumente"] for e in UMFANG["gesetze"] if (e["kreis"] == "Bund") == (kreis == "Bund"))
            self.assertEqual(ist, soll, kreis)

    def test_uebersicht_und_lean_module(self) -> None:
        zeilen, weg = gg.uebersicht()
        self.assertEqual({z["id"]: z["n"] for z in zeilen}, {i: d["n"] for i, d in self.daten.items()})
        stand = gg._stand(ROOT)
        self.assertFalse(weg & gg.im_modell(stand), "Gesetze mit Lean-Modulen bleiben einzeln in der Liste")
        # künstlich: ein Mitglied mit Lean-Modul bleibt einzeln
        gruppen = [{"id": "x", "regel": {"titel": "^Errichtung"}}]
        zu = gg.zuordnen([eintrag("Errichtung A", nr="1"), eintrag("Errichtung B", nr="2")], gruppen)
        modell = gg.im_modell({"normen": [{"gesetzesnummer": "2", "dateien": ["A.lean"]}]})
        self.assertEqual({k for k in zu if k not in modell}, {("Bund", "1")})

    def test_liste_aller_gesetze(self) -> None:
        import gesetze_seite as gs
        alle, seiten, zahlen = gs.baue(ROOT)
        _, weg = gg.uebersicht()
        self.assertFalse({(z["kreis"], z["nr"]) for z in zahlen["alle"]} & weg, "gruppierte Einträge nicht einzeln")
        self.assertEqual([g["id"] for g in zahlen["alle_daten"]["gruppen"]], [g["id"] for g in gg.laden()])
        self.assertIn('href="gesetze/gruppen.html"', alle)   # die Gruppen selbst stehen nur auf ihrer Übersicht


class Orte(unittest.TestCase):
    orte = gg.Orte(GEO)

    def test_titel(self) -> None:
        faelle = {
            "Errichtung einer Notarstelle in Schruns": ["Schruns"],
            "Errichtung einer dritten Notarstelle in Wien-Döbling": ["Wien-Döbling"],
            "Errichtung einer neunten Notarstelle in der Landeshauptstadt Salzburg": ["Salzburg"],
            "Errichtung einer zweiten Notarstelle in der Stadt Schwaz": ["Schwaz"],
            "Errichtung je einer zweiten Notarstelle in Kitzbühel, Kufstein und Lienz": ["Kitzbühel", "Kufstein", "Lienz"],
            "Errichtung je einer zweiten Notarstelle in Gänserndorf und in Gmunden": ["Gänserndorf", "Gmunden"],
            "Errichtung einer 6. Notarstelle in Innsbruck und einer 2. Notarstelle in Feldkirch": ["Innsbruck", "Feldkirch"],
            "Verlegung einer Notarstelle von Dornbirn nach Lustenau": ["Dornbirn", "Lustenau"],
            "Verlegung des Amtssitzes der Notarstelle Wien – Neubau I nach Wien – Josefstadt": ["Wien-Neubau", "Wien-Josefstadt"],
            "Errichtung von zwei Notarstellen in Wien-Penzing und Auflassung einer Notarstelle in Wien-Hietzing":
                ["Wien-Penzing", "Wien-Hietzing"],
            "Errichtung einer dritten Notarstelle in Hall in Tirol": ["Hall in Tirol"],
            "Auflassung der Notarstelle Geras": ["Geras"],
            "Vorgang bei der Erledigung des Besetzungsaktes über eine Notarstelle": [],
            "Notarstellen im Sprengel des Landesgerichtes für Zivilrechtssachen Wien": [],
        }
        for titel, soll in faelle.items():
            self.assertEqual(gg.notar_orte(titel), (soll, False), titel)

    def test_abgeschnitten(self) -> None:
        t = "Errichtung einer vierten Notarstelle in Klagenfurt und Verlegung des Amtssitzes der Notarstelle Matz"
        self.assertEqual(gg.notar_orte(t), (["Klagenfurt", "Matz"], True))

    def test_bundesland(self) -> None:
        faelle = {"Wien-Döbling": "Wien", "Wien": "Wien", "Schruns": "Vorarlberg", "Klagenfurt": "Kärnten",
                  "Sankt Pölten": "Niederösterreich", "Hall in Tirol": "Tirol", "Oberzeiring": "Steiermark",
                  "Matrei in Osttirol": "Tirol", "Eisenstadt": "Burgenland", "Wr. Neustadt": "Niederösterreich"}
        for ort, land in faelle.items():
            gefunden, grund = self.orte.suchen(ort)
            self.assertIsNotNone(gefunden, f"{ort}: {grund}")
            self.assertEqual(gefunden["land"], land, ort)

    def test_nicht_geraten(self) -> None:
        for ort in ("Krumbach", "Mühldorf", "Matz", "Wien-Simm", "Niemandsdorf"):
            self.assertIsNone(self.orte.suchen(ort)[0], ort)
        self.assertIn("mehrere", self.orte.suchen("Krumbach")[1])
        self.assertIsNotNone(self.orte.suchen("Krumbach", "Niederösterreich")[0], "eindeutig im Land")
        self.assertIsNone(self.orte.suchen("Schruns", "Niederösterreich")[0])

    def test_ergaenzen(self) -> None:
        self.assertEqual(self.orte.ergaenzen("Wien-Simm"), "Wien-Simmering")
        self.assertIsNone(self.orte.ergaenzen("Matz"), "zwei Gemeinden beginnen so")
        self.assertIsNone(self.orte.ergaenzen("Wien-Si"), "Bruchstück zu kurz")
        self.assertIsNone(self.orte.ergaenzen("Kla"), "Bruchstück zu kurz")

    def test_daten_notare(self) -> None:
        d = {x["id"]: x for x in gg.alle_daten()}["notare"]
        abgeschnitten = [n for n in d["nicht_zugeordnet"] if n["ort"] in ("Matz", "Wien-Simm")]
        self.assertEqual([n["ort"] for n in abgeschnitten], ["Matz"], "mehrdeutig abgeschnittene Orte werden nicht geraten")
        simmering = [o for z in d["zeilen"] for o in z["orte"] if o["name"] == "Wien-Simmering"]
        self.assertTrue(simmering and all(o["land"] == "Wien" for o in simmering), "„Wien-Simm“ eindeutig ergänzt")
        for z in d["zeilen"]:
            for o in z["orte"]:
                if o["land"] == "Wien":
                    self.assertTrue(o["name"] == "Wien" or o["name"].startswith("Wien-"), o)
        k = d["karte"]
        # Zahl je Land unabhängig nachgezählt: Verordnungen, die einen Ort im Land nennen
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
            self.assertEqual(land["stufe"] == 0, soll == 0)
        self.assertEqual(sum(1 for o in k["orte"] if o["land"] == "Wien"), 1, "Wien ist ein Punkt")


class Karte(unittest.TestCase):
    def test_stufen(self) -> None:
        self.assertEqual([gg.stufe(n, 48) for n in (0, 1, 10, 11, 48)], [0, 1, 1, 2, 5])
        self.assertEqual(gg.stufen_grenzen(5), ["1", "2", "3", "4", "5"])
        self.assertEqual(gg.stufen_grenzen(48)[0], "1–10")

    def test_geodaten(self) -> None:
        self.assertEqual(GEO["lizenz"], "CC BY 4.0")
        self.assertIn("Statistik Austria", GEO["quelle"])
        self.assertEqual(sorted(l["name"] for l in GEO["laender"]), sorted(GEO["land_nach_ziffer"].values()))
        self.assertLess(sum(len(l["d"]) for l in GEO["laender"]), 30000, "Grenzen stark vereinfacht")
        self.assertEqual(GEO["gemeinden"]["Wien-Döbling"][0][0][0], "9")


class Titelparser(unittest.TestCase):
    """Die Auswertungen der Grafiken lesen nur, was im Titel eindeutig steht (echte Titel aus site/umfang.json und
    site/gruppen-titel.json, dazu Grenzfälle)."""

    def test_kaufkraft_monat(self) -> None:
        f = gg.kaufkraft_monat
        pre = "Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen"
        self.assertEqual(f(pre + " - April 2010"), (2010, 4))
        self.assertEqual(f(pre + "  - Oktober 2017"), (2017, 10), "doppeltes Leerzeichen")
        self.assertEqual(f(pre + " für im Ausland verwendete Beamte  und Vertragsbedienstete des Bundes – Jänner 2022 "), (2022, 1))
        self.assertEqual(f(pre + " - Januar 2022"), (2022, 1), "Januar wie Jänner")
        self.assertIsNone(f(pre + " für im Ausland verwen"), "abgeschnitten: kein Monat, nicht geraten")
        self.assertIsNone(f(pre + " - Mai"), "ohne Jahr")
        self.assertIsNone(f(pre + " - Smarch 2010"))

    def test_rechnungsabschluss(self) -> None:
        f = gg.rechnungsabschluss_jahr
        self.assertEqual(f("Genehmigung des Bundesrechnungsabschlusses für das Jahr 1993"), 1993)
        self.assertIsNone(f("Genehmigung des Bundesrechnungsabschlusses für die Jahre 1993 und 1994"))
        self.assertIsNone(f("Genehmigung des Bundesrechnungsabschlusses"))

    def test_jahr_im_titel(self) -> None:
        f = gg.jahr_im_titel
        self.assertEqual(f("Section Control-Messstreckenverordnung A 9 Schartnerkogeltunnel 2023"), 2023)
        self.assertEqual(f("Section Control-Messstreckenverordnung A 4 Knoten Prater 2026 Phase 4"), 2026, "„Phase 4“ ist kein Jahr")
        self.assertIsNone(f("Section Control-Messstreckenverordnung Tunnel Donnersberg 2018-2019"), "zwei Jahre: nicht geraten")
        self.assertIsNone(f("Section Control-Messstreckenverordnung Ybbs"))

    def test_strassen(self) -> None:
        f = gg.strassen_im_titel
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A 2 Süd Autobahn – Anschlußstelle Velden/West"), ["A 2"])
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A4 Ost Autobahn im Bereich der Gemeinden X"), ["A 4"], "A4 wie A 4")
        self.assertEqual(f("… der B 3 Donau Straße und der B 227 Donaukanal Straße im Bereich …"), ["B 3", "B 227"])
        self.assertEqual(f("… der A 2 Süd Autobahn – Anschlußstelle Wolfsberg/Nord und der B 70 b Packer Straße"), ["A 2", "B 70b"])
        self.assertEqual(f("… der B 61a Pullendorfer Straße"), ["B 61a"])
        self.assertEqual(f("… Knoten Eibesbrunn A 5/S 1/B 7 im Bereich …"), ["A 5", "S 1", "B 7"])
        self.assertEqual(f("Section Control-Messstreckenverordnung II Generalerneuerung 2016 A 4"), ["A 4"])
        self.assertEqual(f("Section Control-Messstreckenverordnung Plabutschtunnel"), [], "keine Straße im Titel")
        self.assertEqual(f("Phase 4 des Bauvorhabens"), [], "„Phase 4“ ist keine Straße")
        self.assertEqual(sorted(["B 1", "A 10", "S 2", "A 2", "L 209"], key=gg.strassen_schluessel),
                         ["A 2", "A 10", "S 2", "B 1", "L 209"])

    def test_strassen_orte(self) -> None:
        f = gg.strassen_orte
        self.assertEqual(f("Bestimmung des Straßenverlaufes der A 11 Karawanken Autobahn im Bereich der Stadt Villach"), (["Villach"], False))
        self.assertEqual(f("… der B 81 Bleiburger Straße im Bereich der Gemeinden Eberndorf und Globasnitz"), (["Eberndorf", "Globasnitz"], False))
        lang = ("… der A 4 Ost Autobahn im Bereich der Gemeinden Fischamend, Haslau-Maria Ellend, Enzersdorf an der Fischa "
                "und Göttlesbrunn-Arbesthal")
        self.assertEqual(f(lang)[0], ["Fischamend", "Haslau-Maria Ellend", "Enzersdorf an der Fischa", "Göttlesbrunn-Arbesthal"])
        self.assertTrue(f(lang)[1], "ab 100 Zeichen gilt der Titel als möglicherweise abgeschnitten (nur ohne vollen Titel relevant)")
        self.assertEqual(f("… der A 2 Süd Autobahn im Bereich der Stadtgemeinde Völkermarkt"), (["Völkermarkt"], False))
        self.assertEqual(f("… der S 31 Burgenland Schnellstraße im Bereich der Freistadt Eisenstadt"), (["Eisenstadt"], False))
        self.assertEqual(f("… der A 23 Südosttangente Wien im Bereich der Stadt Wien"), (["Wien"], False))
        self.assertEqual(f("… der A 2 Süd Autobahn – Anschlußstelle Gailtal"), ([], False), "kein Bereich im Titel")
        self.assertEqual(f("Bestimmung des Straßenverlaufes der B 50, Änderung des Straßenverlaufes der L 209 und Verlängerung d"), ([], False))

    def test_strassen_orte_nicht_geraten(self) -> None:
        orte = gg.Orte(GEO)
        k = orte.suchen("Keniaten in Tirol")[0]
        self.assertEqual((k["gemeinde"], k["art"]), ("Kematen in Tirol", "schreibung"), "Schreibfehler: Gemeinde gemeint, Art vermerkt")
        self.assertIn("Keniaten in Tirol", k["hinweis"], "der Titel wird nicht still korrigiert: Der Hinweis nennt beide Schreibweisen")
        self.assertIsNotNone(orte.suchen("Villach")[0])
        self.assertEqual(orte.suchen("Wien")[0]["land"], "Wien")

    def test_grad(self) -> None:
        f = gg.grad_art
        self.assertEqual(f("Akademischer Grad „Master of Science“, Universitätslehrgang „Nursing Science“"), "Master of Science")
        self.assertEqual(f("Akademischer Grad „Master of Science (Orale Chirurgie)“, Universitätslehrgang „Orale Chirurgie“"), "Master of Science")
        self.assertEqual(f("Akademischer Grad „Master of Advanced Studies (Organisationsentwicklung in Dienstleistungsunternehme"),
                         "Master of Advanced Studies", "abgeschnitten, aber der Grad steht davor")
        self.assertEqual(f("Akademischer Grad und Universitätslehrgang „Master of Fine Arts in New Media“ der Donau-Universität"),
                         "Master of Fine Arts in New Media")
        self.assertEqual(f("Akademischer Grad „Master of Science“ – „MSc“, Universitätslehrgang „Interdisziplinäre Zahnmedizin“"), "Master of Science")
        self.assertIsNone(f("Akademischer Grad „Master of Science, Universitätslehrgang „Nachhaltiger Urbanismus (MSc)“"),
                          "Anführungszeichen im RIS-Titel falsch gesetzt: nicht geraten")

    def test_nennwert(self) -> None:
        f = gg.nennwert
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 500 Schilling „100 Jahre Wiener Rathaus“"), ("Schilling", 500))
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 10 Groschen"), ("Groschen", 10))
        self.assertEqual(f("Ausgabe von Scheidemünzen zu 50 Schilling  „WIG 74 – Wiener Internationale Gartenschau 1974“"), ("Schilling", 50))
        self.assertIsNone(f("Ausgabe von Scheidemünzen"))

    def test_vfgh(self) -> None:
        a, w = gg.vfgh_art, gg.vfgh_wortlaut
        self.assertEqual(a("Kompetenzfeststellung durch den VfGH"), "Kompetenzfeststellung")
        self.assertEqual(a("VfGH - Aufhebung des § 2 Abs. 1 erster Satz der Verordnung der Gemeinde Jois"), "Aufhebung")
        self.assertEqual(a("VfGH-Aufhebung Erlaß d. BMLv"), "Aufhebung")
        self.assertEqual(a("VfGH-Ausspruch, dass § 135a des Allgemeinen Sozialversicherungsgesetzes verfassungswidrig war"), "Ausspruch")
        self.assertEqual(a("VfGH-Feststellung einer Verfassungswidrigkeit"), "Feststellung")
        self.assertEqual(a("VfGH-elektronischer Verkehr-Geschäftsordnung"), "andere")
        self.assertEqual(a("VfGH - teilweise Aufhebung der Verordnungen der Marktgemeinde Podersdorf am See"), "andere")
        self.assertEqual(w("VfGH-Ausspruch, dass § 135a des ASVG verfassungswidrig war"), "verfassungswidrig")
        self.assertEqual(w("VfGH-Feststellung einer Gesetzwidrigkeit"), "gesetzwidrig")
        self.assertEqual(w("VfGH-Ausspruch, dass die Verordnung gesetzwidrig und § 4 verfassungswidrig war"), "verfassungswidrig und gesetzwidrig")
        self.assertEqual(w("VfGH-Ausspruch, dass Wortfolgen in § 2 Abs. 1 der Verordnung für die befristete Beschäftigung von Au"), "nicht im Titel")


class Grafiken(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten()}

    def test_jede_grafik_bekannt_und_nur_wo_sinnvoll(self) -> None:
        mit = {i for i, d in self.daten.items() if d["grafik"]}
        self.assertEqual(mit, {"kaufkraftausgleichszulagen", "bundesrechnungsabschluesse", "section-control", "strassenverlauf",
                               "akademische-grade", "scheidemuenzen", "vfgh-kundmachungen"})
        for i in ("notare", "gemeindewappen-noe"):
            self.assertIsNone(self.daten[i]["grafik"], "die Karten von Notarstellen und Gemeindewappen bleiben, wie sie sind")
        for i in ("adr-kundmachungen", "embleme"):
            self.assertIsNone(self.daten[i]["grafik"], "bewusst keine Grafik")
            self.assertIsNone(self.daten[i]["karte"])

    def test_unbekannte_grafik_bricht_ab(self) -> None:
        import tempfile
        with tempfile.TemporaryDirectory() as t:
            (Path(t) / "site").mkdir()
            (Path(t) / "site" / "gesetzesgruppen.json").write_text(json.dumps({"gruppen": [
                {"id": "x", "regel": {"titel": "x"}, "grafik": "gibt-es-nicht"}]}), encoding="utf-8")
            with self.assertRaises(ValueError):
                gg.laden(Path(t))

    def test_zeilen_zeigen_auf_gueltige_eintraege(self) -> None:
        """Jeder Index in einer Grafik zeigt auf eine Zeile der Tabelle, und die Zahl stimmt mit den Zeilen überein."""
        for i, d in self.daten.items():
            g = d["grafik"]
            if not g:
                continue
            n = len(d["zeilen"])
            eintraege = []
            if g["raster"]:
                eintraege += [c for r in g["raster"]["zeilen"] for c in r["zellen"]]
                eintraege += [{"n": 0, "zeilen": [o["zeile"]]} for o in g["raster"]["ohne"]]
            if g["leiste"]:
                eintraege += g["leiste"]["punkte"]
            for t in g["tafeln"]:
                eintraege += t["eintraege"]
            for e in eintraege:
                self.assertTrue(all(0 <= z < n for z in e["zeilen"]), i)
                if "n" in e and e.get("status") != "x":
                    self.assertTrue(e["n"] == len(e["zeilen"]) or e["n"] == 0, i)
            self.assertTrue(g["was"] and g["titel"], i)

    def test_kaufkraft_raster(self) -> None:
        d = self.daten["kaufkraftausgleichszulagen"]
        r = d["grafik"]["raster"]
        monate = [kaufkraft for kaufkraft in (gg.kaufkraft_monat(z["titel"]) for z in d["zeilen"])]
        self.assertEqual(r["ohne"], [], "alle Titel tragen einen Monat (volle Titel aus site/gruppen-titel.json)")
        da = sum(1 for row in r["zeilen"] for c in row["zellen"] if c["status"] == "da")
        self.assertEqual(da, len(set(monate)), "ein Feld je verschiedenem Monat")
        self.assertEqual(sum(c["n"] for row in r["zeilen"] for c in row["zellen"]), d["n"], "jede Verordnung zählt genau einmal")
        luecken = [(row["label"], k + 1) for row in r["zeilen"] for k, c in enumerate(row["zellen"]) if c["status"] == "luecke"]
        erster, letzter = min(monate), max(monate)
        soll = [(j, m) for j in range(erster[0], letzter[0] + 1) for m in range(1, 13)
                if erster <= (j, m) <= letzter and (j, m) not in set(monate)]
        self.assertEqual([(int(j), m) for j, m in luecken], soll)
        for row in r["zeilen"]:
            for k, c in enumerate(row["zellen"]):
                for i in c["zeilen"]:
                    self.assertEqual(gg.kaufkraft_monat(d["zeilen"][i]["titel"]), (int(row["label"]), k + 1))

    def test_kaufkraft_luecken_synthetisch(self) -> None:
        zeilen = [{"titel": f"Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen - {m} 2020"}
                  for m in ("Jänner", "März", "März", "Mai")]
        g = gg.grafik_kaufkraft(zeilen)
        zellen = g["raster"]["zeilen"][0]["zellen"]
        self.assertEqual([c["status"] for c in zellen], ["da", "luecke", "da", "luecke", "da"] + ["aussen"] * 7)
        self.assertEqual(zellen[2]["n"], 2)
        self.assertIn("Monat hat mehr als einen Eintrag", " ".join(g["text"]))

    def test_rechnungsabschluesse_leiste(self) -> None:
        d = self.daten["bundesrechnungsabschluesse"]
        p = d["grafik"]["leiste"]["punkte"]
        jahre = {gg.rechnungsabschluss_jahr(z["titel"]) for z in d["zeilen"]}
        self.assertEqual([int(x["label"]) for x in p if x["n"]], sorted(jahre))
        self.assertEqual([x["label"] for x in p if x["n"] == 0], [str(j) for j in range(min(jahre), max(jahre) + 1) if j not in jahre])

    def test_balken_zaehlen_alle(self) -> None:
        d = self.daten["scheidemuenzen"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]) + len(t["ohne"]), d["n"])
        self.assertEqual([e["label"] for e in t["eintraege"]][:2], ["1 Groschen", "2 Groschen"], "Groschen vor Schilling, nach Wert")
        d = self.daten["vfgh-kundmachungen"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]), d["n"])
        d = self.daten["akademische-grade"]
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]) + len(t["ohne"]), d["n"])

    def test_section_control_karte_aus_den_instanzen(self) -> None:
        d = self.daten["section-control"]
        self.assertEqual((d["art"], d["spalte_art"], d["formal"]), ("section-control", "Straße", True))
        t = d["grafik"]["tafeln"][0]
        self.assertEqual(sum(e["n"] for e in t["eintraege"]), sum(1 for z in d["zeilen"] if gg.strassen_im_titel(z["titel"])))
        self.assertEqual(len(t["ohne"]), sum(1 for z in d["zeilen"] if not gg.strassen_im_titel(z["titel"])))
        k = d["karte"]
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
        keys = {n["zeile"] for n in d["nicht_zugeordnet"]}
        for i, z in enumerate(d["zeilen"]):
            for o in z["orte"]:
                self.assertEqual(o["land"] is None, o["gemeinde"] is None)
                if o["land"] is None:
                    self.assertIn(i, keys, "was sich nicht zuordnen lässt, steht unter „nicht zugeordnet“")
        grund = {(d["zeilen"][n["zeile"]]["titel"], n["ort"]): n["grund"] for n in d["nicht_zugeordnet"]}
        self.assertTrue(any(g.startswith("Bauwerk") for g in grund.values()), "Tunnel und Brücken sind keine Gemeinden")
        # die mehrdeutigen Namen entscheidet die Straße oder die Nähe, sonst bleiben sie offen (nie der erste Treffer)
        orte = {(z["nr"], o["name"]): (o["gemeinde"], o["land"]) for z in d["zeilen"] for o in z["orte"]}
        self.assertEqual(orte[("20012302", "Gmünd")], ("Gmünd in Kärnten", "Kärnten"), "A 10 führt nicht durch Niederösterreich")
        self.assertEqual(orte[("20012302", "Spittal/Millstätter See")], ("Spittal an der Drau", "Kärnten"))
        self.assertEqual(orte[("20013264", "Heiligenkreuz")], ("Heiligenkreuz", "Niederösterreich"), "A 21: nicht Steiermark oder Burgenland")
        self.assertEqual(orte[("20013264", "Mayerling")], ("Alland", "Niederösterreich"))
        self.assertEqual(orte[("20009199", "Bruck")], ("Bruck an der Mur", "Steiermark"), "S 6 mit Oberaich")
        self.assertEqual(orte[("20011962", "Bruck")], ("Bruck an der Leitha", "Niederösterreich"), "mit Fischamend")
        # falsche Treffer: Urfahr (Ortschaft in Leiben, NÖ, aber die A 7 führt nur durch OÖ) und Hochstraß (Stössing, 22 km von Alland)
        self.assertEqual(orte[("20012156", "Urfahr")], (None, None))
        self.assertEqual(orte[("20012903", "Hochstraß")], (None, None))
        self.assertEqual(grund[(d["zeilen"][[z["nr"] for z in d["zeilen"]].index("20012903")]["titel"], "Hochstraß")][:19], "Treffer Stössing li")
        # die Orte stehen in den Instanzen, nicht im Titel allein: Haag am Hausruck und Ried im Innkreis
        haag = [z for z in d["zeilen"] if z["titel"].endswith("Haag – Ried")][0]
        self.assertEqual([(o["gemeinde"], o["land"]) for o in haag["orte"]], [("Haag am Hausruck", "Oberösterreich"), ("Ried im Innkreis", "Oberösterreich")])
        self.assertEqual(haag["art"], "A 8")

    def test_section_control_zuordnung_regeln(self) -> None:
        geo = json.loads((gg.ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8"))
        orte = gg.Orte(geo)
        def ort(name, art="ort"): return (name, art, "titel")
        def namen(inst): return {n: (t["gemeinde"] if t else None) for n, t, _ in gg.sc_orte_zuordnen(orte, inst)}
        # ohne Straße und ohne Nachbarn bleibt „Gmünd“ offen, mit der A 10 ist es das in Kärnten, mit der A 7 gibt es kein Gmünd im Land
        self.assertEqual(namen({"orte": [ort("Gmünd")], "strassen": [], "laenge_km": None}), {"Gmünd": None})
        self.assertEqual(namen({"orte": [ort("Gmünd")], "strassen": ["A 10"], "laenge_km": None}), {"Gmünd": "Gmünd in Kärnten"})
        self.assertEqual(namen({"orte": [ort("Gmünd")], "strassen": ["A 7"], "laenge_km": None}), {"Gmünd": None})
        # eine Straße, die in der Liste fehlt, schränkt nichts ein (A 1 und A 7 zusammen: auch nicht)
        self.assertEqual(namen({"orte": [ort("Gmünd")], "strassen": ["A 10", "A 1"], "laenge_km": None}), {"Gmünd": None})
        # Bauwerke werden nie zugeordnet
        self.assertEqual(namen({"orte": [ort("Plabutschtunnel", "bauwerk")], "strassen": [], "laenge_km": None}), {"Plabutschtunnel": None})
        # Urfahr: die Ortschaft liegt in Leiben (NÖ); auf der A 7 abgewiesen, ohne Straße (unbekannt) bleibt der Treffer
        self.assertEqual(namen({"orte": [ort("Urfahr")], "strassen": ["A 7"], "laenge_km": 5.0}), {"Urfahr": None})
        self.assertEqual(namen({"orte": [ort("Urfahr")], "strassen": [], "laenge_km": 5.0}), {"Urfahr": "Leiben"})
        # Hochstraß: zu weit von Alland für eine 8,6 km lange Messstrecke, bei einer langen Strecke (30 km) möglich
        self.assertEqual(namen({"orte": [ort("Hochstraß"), ort("Alland")], "strassen": ["A 21"], "laenge_km": 8.6}),
                         {"Hochstraß": None, "Alland": "Alland"})
        self.assertEqual(namen({"orte": [ort("Hochstraß"), ort("Alland")], "strassen": ["A 21"], "laenge_km": 30.0}),
                         {"Hochstraß": "Stössing", "Alland": "Alland"})

    def test_section_control_instanzen_lesen(self) -> None:
        import tempfile
        text = ('def daten : List Verordnung := [\n'
                '  { titel := "T", bgbl := ⟨BglTeil.ii, 1, 2020⟩,\n    gesetzesnummer := "20000001", nor := "NOR1", bestimmungen := ["NOR2"],\n'
                '    ausgabe := none, inkraft := ⟨2020, 1, 2⟩, inkraftText := none,\n    grundlage := none,\n'
                '    einrichtung := none, ankuendigung := none,\n    titelStrasse := some ⟨.autobahn, 9⟩, strassen := some [⟨.autobahn, 9⟩, ⟨.schnellstrasse, 3⟩],\n'
                '    abschnitte := some [⟨some "Wien", false, none, 5700, 14270, none⟩, ⟨none, true, some "Graz", 100, 900, none⟩],\n    ersetzt := [],\n'
                '    orte := [⟨"Haag am Hausruck", .ort, .titel⟩, ⟨"Tunnel Selzthal", .bauwerk, .titel⟩, ⟨"Linz Zentrum", .anschlussstelle, .text⟩],\n'
                '    geaendertDurch := none },\n'
                '  { titel := "U", bgbl := ⟨BglTeil.ii, 2, 2020⟩,\n    gesetzesnummer := "20000002", nor := "NOR3", bestimmungen := [],\n'
                '    ausgabe := none, inkraft := ⟨2020, 1, 2⟩, inkraftText := none,\n    grundlage := none,\n'
                '    einrichtung := none, ankuendigung := none,\n    titelStrasse := none, strassen := none,\n'
                '    abschnitte := none,\n    ersetzt := [],\n    orte := [],\n    geaendertDurch := none }\n]\n')
        with tempfile.TemporaryDirectory() as t:
            pfad = Path(t) / "D.lean"
            pfad.write_text(text, encoding="utf-8")
            r = gg.section_control_instanzen(pfad)
        self.assertEqual(r["20000001"], {"laenge_km": 8.57, "orte": [("Haag am Hausruck", "ort", "titel"), ("Tunnel Selzthal", "bauwerk", "titel"), ("Linz Zentrum", "anschlussstelle", "text")],
                                         "strassen": ["A 9", "S 3"]})
        self.assertEqual(r["20000002"], {"laenge_km": None, "orte": [], "strassen": []})
        self.assertEqual(gg.section_control_instanzen(Path("/nicht/vorhanden.lean")), {})

    def test_markt_stadt_instanzen_lesen(self) -> None:
        import tempfile
        text = ('def daten : List Rechtsakt := [\n'
                '  { titel := "T", land := .burgenland, art := .verordnung,\n    lgbl := some ⟨5, some 1973⟩,\n'
                '    gesetzesnummer := "20000420", nor := "LBG1", bestimmungen := ["LBG2"],\n'
                '    erlassen := some ⟨1973, 1, 24⟩, kundmachung := none, inkraft := some ⟨1971, 1, 1⟩,\n    inkraftText := some (.rueckwirkend ⟨1971, 1, 1⟩),\n'
                '    titelStufe := some .markt, titelGemeinde := none,\n    grundlage := none,\n'
                '    verleihungen := [⟨"Kittsee", .markt, "Marktgemeinde", none, true, some "Neusiedl am See"⟩, ⟨"Markt Allhau", .markt, "Marktgemeinde", none, true, none⟩] },\n'
                '  { titel := "U", land := .salzburg, art := .gesetz,\n    lgbl := none,\n'
                '    gesetzesnummer := "20000070", nor := "LSB1", bestimmungen := [],\n'
                '    erlassen := none, kundmachung := none, inkraft := none,\n    inkraftText := none,\n'
                '    titelStufe := some .stadt, titelGemeinde := some "St Johann im Pongau",\n    grundlage := none,\n'
                '    verleihungen := [⟨"St Johann im Pongau", .stadt, "Stadt", some .markt, false, some "St Johann im Pongau"⟩] }\n]\n')
        with tempfile.TemporaryDirectory() as t:
            pfad = Path(t) / "D.lean"
            pfad.write_text(text, encoding="utf-8")
            r = gg.markt_stadt_instanzen(pfad)
        self.assertEqual(r["20000420"], {"nr": "20000420", "lesarten": {}, "land": "Burgenland", "titel_gemeinde": None,
                                         "verleihungen": [("Kittsee", "markt", "Marktgemeinde"), ("Markt Allhau", "markt", "Marktgemeinde")]})
        self.assertEqual(r["20000070"], {"nr": "20000070", "lesarten": {}, "land": "Salzburg", "titel_gemeinde": "St Johann im Pongau", "verleihungen": [("St Johann im Pongau", "stadt", "Stadt")]})
        # Lesart: das RIS schreibt den Namen anders als das gedruckte Landesgesetzblatt
        text2 = text.replace('grundlage := none,\n    verleihungen := [⟨"St Johann im Pongau"', 'grundlage := none, lesarten := [("St Johann im Pongau", "St. Johann im Pongau"), ("A", "B")],\n    verleihungen := [⟨"St Johann im Pongau"')
        self.assertNotEqual(text, text2)
        with tempfile.TemporaryDirectory() as t:
            pfad = Path(t) / "D.lean"
            pfad.write_text(text2, encoding="utf-8")
            r2 = gg.markt_stadt_instanzen(pfad)
        self.assertEqual(r2["20000070"]["lesarten"], {"St Johann im Pongau": "St. Johann im Pongau", "A": "B"})
        self.assertEqual(r2["20000420"]["lesarten"], {})
        self.assertEqual(gg.markt_stadt_instanzen(Path("/nicht/vorhanden.lean")), {})

    def test_markt_stadt_zuordnung_regeln(self) -> None:
        geo = json.loads((gg.ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8"))
        orte = gg.Orte(geo)
        def inst(land, *v, titel=None): return {"land": land, "titel_gemeinde": titel, "verleihungen": list(v)}
        def sicht(i): return [(n, t["gemeinde"] if t else None, t["land"] if t else None, st) for n, t, _, st, _ in gg.ms_orte_zuordnen(orte, i)]
        # „St Johann im Pongau“ (ohne Punkt) ist die Gemeinde „St. Johann im Pongau“, „St. Michael im Burgenland“ die Gemeinde „Sankt Michael im Burgenland“ (so schreibt Statistik Austria);
        # gesucht wird nur im Land des Rechtsakts
        self.assertEqual(sicht(inst("Salzburg", ("St Johann im Pongau", "stadt", "Stadt"))), [("St Johann im Pongau", "St. Johann im Pongau", "Salzburg", "stadt")])
        self.assertEqual(sicht(inst("Burgenland", ("St. Michael im Burgenland", "markt", "Marktgemeinde"))), [("St. Michael im Burgenland", "Sankt Michael im Burgenland", "Burgenland", "markt")])
        self.assertEqual(sicht(inst("Burgenland", ("Illmitz", "markt", "Marktgemeinde")))[0][1:3], ("Illmitz", "Burgenland"))
        # „Sankt Martin im Burgenland“ gibt es als Gemeinde nicht: ohne Lesart nicht geraten
        self.assertEqual(sicht(inst("Burgenland", ("Sankt Martin im Burgenland", "markt", "Marktgemeinde"), titel="Sankt Martin im Burgenland")), [("Sankt Martin im Burgenland", None, None, "markt")])
        # mit der Lesart (LGBl. Nr. 63/1993 schreibt „Sankt Michael im Burgenland“) wird sie zugeordnet, mit Hinweis und Seite unter „Abweichungen im RIS“
        les = {"nr": "20000402", "lesarten": {"Sankt Martin im Burgenland": "Sankt Michael im Burgenland"}, **inst("Burgenland", ("Sankt Martin im Burgenland", "markt", "Marktgemeinde"), titel="Sankt Martin im Burgenland")}
        z = gg.ms_orte_zuordnen(orte, les)
        self.assertEqual((z[0][1]["gemeinde"], z[0][1]["land"], z[0][2]), ("Sankt Michael im Burgenland", "Burgenland", ""))
        self.assertIn("Landesgesetzblatt", z[0][1]["hinweis"])
        self.assertEqual(z[0][1]["seite"], "ris-abweichungen/lgbl-bgld-1993-63-sankt-michael.html")
        # eine Lesart, die keine Gemeinde nennt, wird nicht geraten
        self.assertIsNone(gg.ms_orte_zuordnen(orte, {"nr": "1", "lesarten": {"X": "Y"}, **inst("Burgenland", ("X", "markt", "Marktgemeinde"))})[0][1])
        # Schreibfehler im Titel (LGBl. Nr. 10/1977): der Wortlaut nennt die Gemeinde richtig, Hinweis und Seite
        j = gg.ms_orte_zuordnen(orte, {"nr": "20000424", "lesarten": {}, **inst("Burgenland", ("Jennersdorf", "stadt", "Stadtgemeinde"), titel="Jennerdorf")})
        self.assertEqual(j[0][1]["gemeinde"], "Jennersdorf")
        self.assertEqual(j[0][1]["seite"], "ris-abweichungen/lgbl-bgld-1977-10-jennersdorf.html")
        self.assertIn("Jennerdorf", j[0][1]["hinweis"])
        # ohne Seite (andere Gesetzesnummer) keine Seite und kein Hinweis
        self.assertIsNone(gg.ms_orte_zuordnen(orte, {"nr": "1", "lesarten": {}, **inst("Burgenland", ("Jennersdorf", "stadt", "Stadtgemeinde"), titel="Jennerdorf")})[0][1].get("seite"))
        # Schreibfehler im Wortlaut (RIS-Text von LGBl. Nr. 20/1971): die Gemeinde, die der Titel nennt, mit Hinweis; bei mehreren Gemeinden im Rechtsakt nie
        z = gg.ms_orte_zuordnen(orte, inst("Burgenland", ("Heiligekreuz im Lafnitztal", "markt", "Marktgemeinde"), titel="Heiligenkreuz im Lafnitztal"))
        self.assertEqual(z[0][1]["gemeinde"], "Heiligenkreuz im Lafnitztal")
        self.assertIn("Schreibfehler", z[0][1]["hinweis"])
        self.assertIsNone(gg.ms_orte_zuordnen(orte, inst("Burgenland", ("Heiligekreuz im Lafnitztal", "markt", "Marktgemeinde"), ("Illmitz", "markt", "Marktgemeinde"), titel="Illmitz"))[0][1])
        # das Land des Rechtsakts zählt: Illmitz gibt es nur im Burgenland
        self.assertIsNone(gg.ms_orte_zuordnen(orte, inst("Tirol", ("Illmitz", "markt", "Marktgemeinde")))[0][1])
        self.assertEqual(gg.ms_orte_zuordnen(orte, None), [])

    def test_markt_stadt_karte(self) -> None:
        d = self.daten["markt-stadterhebung"]
        self.assertEqual((d["art"], d["spalte_art"], d["formal"], d["n"], d["dokumente"]), ("markt-stadt", "Bezeichnung", True, 66, 180))
        self.assertEqual(d["im_modell"], 66)
        self.assertEqual(d["dokumente_modell"], 180)
        self.assertEqual(sorted(d["kreise"]), ["Burgenland", "Salzburg", "Tirol", "Vorarlberg"])
        k = d["karte"]
        for o in k["orte"]:
            self.assertIn(o["stufe"], ("markt", "stadt"))
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
        # nur Länder mit Rechtsakten tragen Zahlen (alle Rechtsakte sind zuzuordnen: Sankt Michael im Burgenland über die Lesart)
        self.assertEqual({l["name"]: l["n"] for l in k["laender"] if l["n"]}, {"Burgenland": 54, "Salzburg": 10, "Tirol": 1, "Vorarlberg": 1})
        orte = {(o["land"], o["name"]): o for o in k["orte"]}
        # bei beiden Stufen derselben Gemeinde steht die Stadt (Güssing: Markt 1973, Stadt 1973; ein Punkt, zwei Zeilen)
        self.assertEqual(orte[("Burgenland", "Güssing")]["stufe"], "stadt")
        self.assertEqual(len(orte[("Burgenland", "Güssing")]["zeilen"]), 2)
        self.assertEqual(orte[("Salzburg", "St. Johann im Pongau")]["stufe"], "stadt")
        self.assertEqual(orte[("Tirol", "Reutte")]["stufe"], "stadt")
        self.assertEqual(orte[("Vorarlberg", "Egg")]["stufe"], "markt")
        self.assertEqual(orte[("Salzburg", "Mariapfarr")]["stufe"], "markt")
        # was sich nicht zuordnen ließ, steht unter „nicht zugeordnet“ (nie geraten): hier nichts mehr
        self.assertEqual([(d["zeilen"][n["zeile"]]["nr"], n["ort"]) for n in d["nicht_zugeordnet"]], [])
        zeile = {z["nr"]: z for z in d["zeilen"]}
        # „Sankt Martin im Burgenland“ im RIS ist laut Landesgesetzblatt Sankt Michael im Burgenland (Lesart, Hinweis und Seite)
        o402 = zeile["20000402"]["orte"][0]
        self.assertEqual((o402["gemeinde"], o402["land"]), ("Sankt Michael im Burgenland", "Burgenland"))
        self.assertIn("Landesgesetzblatt", o402["hinweis"])
        self.assertEqual(o402["seite"], "ris-abweichungen/lgbl-bgld-1993-63-sankt-michael.html")
        # beide Verleihungen (1977 und 1993) liegen auf einem Punkt
        self.assertEqual(len(orte[("Burgenland", "Sankt Michael im Burgenland")]["zeilen"]), 2)
        self.assertEqual(zeile["20000420"]["art"], "Marktgemeinde")
        self.assertEqual(len(zeile["20000420"]["orte"]), 20)
        self.assertEqual(zeile["20000070"]["art"], "Stadt")
        # andere Gruppen tragen keine Stufe: ihre Karten ändern sich nicht
        for gid in ("notare", "section-control", "strassenverlauf", "gemeindewappen-noe"):
            for o in self.daten[gid]["karte"]["orte"]:
                self.assertNotIn("stufe", o)
            for z in self.daten[gid]["zeilen"]:
                for o in z["orte"]:
                    self.assertNotIn("stufe", o)

    def test_strassenverlauf_karte_und_balken(self) -> None:
        d = self.daten["strassenverlauf"]
        self.assertEqual(d["art"], "strassen")
        k = d["karte"]
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])
        keys = {n["zeile"] for n in d["nicht_zugeordnet"]}
        for i, z in enumerate(d["zeilen"]):
            for o in z["orte"]:
                self.assertEqual(o["land"] is None, o["gemeinde"] is None)
                if o["land"] is None:
                    self.assertIn(i, keys, "was sich nicht zuordnen lässt, steht unter „nicht zugeordnet“")
        self.assertTrue(any(z["art"] == "A 2" for z in d["zeilen"]))
        self.assertEqual(d["spalte_art"], "Straße")
        a, b = d["grafik"]["tafeln"]
        self.assertTrue(all(e["label"][0] in "AS" for e in a["eintraege"]))
        self.assertTrue(all(e["label"][0] in "BL" for e in b["eintraege"]))

    def test_strassenverlauf_karte_aus_den_instanzen(self) -> None:
        d = self.daten["strassenverlauf"]
        self.assertTrue(d["formal"])
        self.assertEqual(len(d["zeilen"]), 161)
        self.assertFalse(any(z["gekuerzt"] for z in d["zeilen"]), "der Kurztitel kommt aus der Instanz, nicht gekürzt")
        zeile = {z["nr"]: z for z in d["zeilen"]}
        # Gemeinden aus dem Wortlaut, wo der Kurztitel keine nennt (Burgenland, LGBl. Nr. 13/2018: „im Gemeindegebiet von Mannersdorf an der Rabnitz“)
        self.assertEqual([o["gemeinde"] for o in zeile["20001166"]["orte"]], ["Mannersdorf an der Rabnitz"])
        # keine Gemeinde im Kurztitel, Langtitel oder Wortlaut: nicht geraten, mit Grund
        grund = {n["zeile"]: n["grund"] for n in d["nicht_zugeordnet"] if n["ort"] is None}
        i = next(i for i, z in enumerate(d["zeilen"]) if z["nr"] == "20001468")
        self.assertEqual(zeile["20001468"]["orte"], [])
        self.assertEqual(grund[i], "nennt keine Gemeinde im Titel oder Text")
        self.assertEqual(len(grund), 9)
        # jede Gemeinde der Karte liegt in einem Land, das die Verordnung berührt, soweit sie Länder nennt
        inst = gg.strassenverlauf_instanzen(gg.ROOT / d["datei"])
        for z in d["zeilen"]:
            laender = inst[z["nr"]]["laender"]
            for o in z["orte"]:
                if laender and o["land"]:
                    self.assertIn(o["land"], laender, (z["nr"], o["name"]))

    def test_strassenverlauf_instanzen_lesen(self) -> None:
        import tempfile
        text = ('def daten : List Verordnung := [\n'
                '  { titel := "Bestimmung des Straßenverlaufes der B 70 b Packer Straße im Bereich der Gemeinden Köflach und Maria Lankowitz", '
                'art := .bestimmung, fundstelle := Fundstelle.bgbl ⟨BglTeil.alt, 1, 1990⟩,\n'
                '    gesetzesnummer := "10000001", nor := "NOR1", bestimmungen := ["NOR2"],\n'
                '    strassen := [⟨.bundesstrasse, 70, "b"⟩, ⟨.autobahn, 2, ""⟩], strassenLangtitel := [⟨.bundesstrasse, 70, "b"⟩],\n'
                '    gemeinden := ["Köflach", "Maria Lankowitz"],\n    laender := ["Steiermark"], abschnittKm := none,\n'
                '    ersetzt := [], titelHinweis := some "Der Kurztitel des RIS nennt A 2, der Langtitel B 70 b." },\n'
                '  { titel := "Straßenverlauf der Bundesstraßen in Wien", art := .verlauf,\n'
                '    gesetzesnummer := "10000002", nor := "NOR3", bestimmungen := [],\n'
                '    strassen := [], strassenLangtitel := [],\n    gemeinden := [],\n    laender := [], abschnittKm := none,\n    ersetzt := [], titelHinweis := none }\n]\n')
        with tempfile.TemporaryDirectory() as t:
            pfad = Path(t) / "D.lean"
            pfad.write_text(text, encoding="utf-8")
            r = gg.strassenverlauf_instanzen(pfad)
        self.assertEqual(r["10000001"], {"titel": "Bestimmung des Straßenverlaufes der B 70 b Packer Straße im Bereich der Gemeinden Köflach und Maria Lankowitz",
                                         "strassen": ["B 70b"], "strassen_kurztitel": ["B 70b", "A 2"], "hinweis": "Der Kurztitel des RIS nennt A 2, der Langtitel B 70 b.",
                                         "orte": [("Köflach", "ort", "text"), ("Maria Lankowitz", "ort", "text")],
                                         "laender": {"Steiermark"}})
        self.assertEqual(r["10000002"], {"titel": "Straßenverlauf der Bundesstraßen in Wien", "strassen": [], "strassen_kurztitel": [], "hinweis": None,
                                         "orte": [], "laender": set()})
        self.assertEqual(gg.strassenverlauf_instanzen(Path("/nicht/vorhanden.lean")), {})

    def test_zuordnung_laender_aus_der_instanz(self) -> None:
        orte = gg.Orte({**json.loads((gg.ROOT / "site" / "gruppen-geo.json").read_text(encoding="utf-8")), "frueher": {}, "ortschaften": {}})
        def namen(inst: dict) -> dict:
            return {n: (t["land"] if t else None) for n, t, _ in gg.sc_orte_zuordnen(orte, inst)}
        ort = ("Gmünd", "ort", "text")
        self.assertEqual(namen({"orte": [ort], "strassen": [], "laender": {"Kärnten"}}), {"Gmünd": "Kärnten"})
        self.assertEqual(namen({"orte": [ort], "strassen": [], "laender": {"Niederösterreich"}}), {"Gmünd": "Niederösterreich"})
        self.assertEqual(namen({"orte": [ort], "strassen": [], "laender": set()}), {"Gmünd": None}, "ohne Land nicht geraten")
        # beide Länder möglich: Die Gemeinde „Gmünd“ (Niederösterreich) heißt genau so, die in Kärnten „Gmünd in Kärnten“; der genaue Name hat Vorrang
        self.assertEqual(namen({"orte": [ort], "strassen": [], "laender": {"Kärnten", "Niederösterreich"}}), {"Gmünd": "Niederösterreich"})
        # Name und Länder der Verordnung widersprechen einander (BGBl. II Nr. 366/2005: Kurztitel „Stadt Wien“, Wortlaut Oberösterreich): nicht geraten
        r = gg.sc_orte_zuordnen(orte, {"orte": [("Wien", "ort", "text")], "strassen": [], "laender": {"Oberösterreich"}})
        self.assertIsNone(r[0][1])
        self.assertIn("widersprechen", r[0][2])

    def test_volle_titel(self) -> None:
        voll = gg.volle_titel()
        self.assertTrue(voll)
        e = {"kreis": "Bund", "gesetzesnummer": next(k.split("|")[1] for k in voll), "titel": "x" * 100, "typ": "V", "dokumente": 2}
        t = gg.titel_voll(e, voll)
        self.assertFalse(t["gekuerzt"])
        self.assertGreater(len(t["titel"]), 0)
        e2 = {**e, "gesetzesnummer": "0"}
        self.assertEqual(gg.titel_voll(e2, voll), e2, "ohne vollen Titel bleibt der Eintrag unverändert")
        d = self.daten["kaufkraftausgleichszulagen"]
        self.assertFalse(any(z["gekuerzt"] for z in d["zeilen"]), "alle vollen Titel bekannt")
        self.assertFalse(any(len(z["titel"]) >= gg.TITEL_MAX and not z["gekuerzt"] for z in self.daten["notare"]["zeilen"]))


class VolleTitel(unittest.TestCase):
    """tools/gruppen_titel.py (offline: nur das Lesen der Antwort und der Cache, kein Abruf)."""

    def test_kurztitel_aus_antwort(self) -> None:
        import gruppen_titel as gt
        doc = {"Data": {"Metadaten": {"Bundesrecht": {"Kurztitel": "Festsetzung  von Hundertsätzen – April 2022 ",
                                                      "BrKons": {"Gesetzesnummer": "20011887"}}}}}
        self.assertEqual(gt.kurztitel(doc), ("20011887", "Festsetzung von Hundertsätzen – April 2022"))
        self.assertIsNone(gt.kurztitel({"Data": {"Metadaten": {"Landesrecht": {}}}}), "Landesrecht wird nicht gelesen")

    def test_cache_ohne_abruf(self) -> None:
        import tempfile
        import gruppen_titel as gt
        with tempfile.TemporaryDirectory() as t:
            f = Path(t) / "Wort-2026-01-01-001.json"
            f.write_text(json.dumps({"treffer": 1, "titel": [["1", "A"]]}), encoding="utf-8")
            self.assertEqual(gt.seite("Wort", "2026-01-01", 1, Path(t)), (1, [("1", "A")]))

    def test_datei_passt_zu_umfang(self) -> None:
        voll = gg.volle_titel()
        nr = {e["gesetzesnummer"]: e["titel"] for e in UMFANG["gesetze"] if e["kreis"] == "Bund"}
        for k, t in voll.items():
            kreis, n = k.split("|")
            self.assertEqual(kreis, "Bund")
            self.assertIn(n, nr, k)
            self.assertTrue(t.startswith(nr[n].strip()[:60].split("  ")[0].split(" ")[0]), k)
            self.assertEqual(t, gg.glatt(t), "keine doppelten Leerzeichen")
            self.assertGreaterEqual(len(t), len(" ".join(nr[n].split())) - 1, "der volle Titel ist nie kürzer als der gekürzte")


class OrteKeineGemeinde(unittest.TestCase):
    """Orte im Titel, die keine heutige Gemeinde sind (frühere Gemeinden, Ortschaften, Kurzformen, Schreibfehler): echte Fälle aus den
    Titeln der Straßenverläufe und der Wappen-Kundmachungen."""
    orte = gg.Orte(GEO)
    daten = {d["id"]: d for d in gg.alle_daten()}

    def test_fruehere_gemeinden_der_steiermark_2015(self) -> None:
        soll = {"Gundersdorf": "Sankt Stefan ob Stainz", "Greisdorf": "Sankt Stefan ob Stainz", "Grambach": "Raaba-Grambach",
                "Raaba": "Raaba-Grambach", "Unterpremstätten": "Premstätten", "Seiersberg": "Seiersberg-Pirka",
                "Spielfeld": "Straß in Steiermark", "Röthelstein": "Frohnleiten", "Aflenz Land": "Aflenz",
                "Sankt Johann-Köppling": "Söding-Sankt Johann", "Krottendorf": "Weiz"}
        for ort, gemeinde in soll.items():
            k, grund = self.orte.suchen(ort)
            self.assertIsNotNone(k, f"{ort}: {grund}")
            self.assertEqual((k["gemeinde"], k["land"], k["art"]), (gemeinde, "Steiermark", "frueher"), ort)
            self.assertIn("eigene Gemeinde", k["hinweis"])

    def test_fruehere_gemeinde_stimmt_mit_der_ortschaft_ueberein(self) -> None:
        """Zweite, unabhängige Quelle: Die Ortschaft gleichen Namens (Ortschaften-Mittelpunkte) liegt in derselben heutigen Gemeinde."""
        for ort, e in GEO["frueher"].items():
            if ort in GEO["ortschaften"] and ort != "Aflenz Land":
                gem = {o["gem"] for o in GEO["ortschaften"][ort]}
                self.assertTrue(any(f["gem"] in gem for f in e), f"{ort}: {gem} gegen {[f['gem'] for f in e]}")

    def test_umbenannt_ist_derselbe_punkt(self) -> None:
        k = self.orte.suchen("Neudorf bei Staatz", "Niederösterreich")[0]
        self.assertEqual((k["gemeinde"], k["art"]), ("Neudorf im Weinviertel", "umbenannt"))
        self.assertIn("gleiche Gemeindekennziffer", k["hinweis"])

    def test_schreibfehler_werden_nicht_still_korrigiert(self) -> None:
        for titel, gemeint in (("Wels-Siezenheim", "Wals-Siezenheim"), ("Keniaten in Tirol", "Kematen in Tirol"),
                               ("Prinzendorf", "Prinzersdorf"), ("Velden am Wörthersee", "Velden am Wörther See")):
            k, grund = self.orte.suchen(titel)
            self.assertIsNotNone(k, grund)
            self.assertEqual((k["gemeinde"], k["art"]), (gemeint, "schreibung"))
            self.assertIn(f"„{titel}“", k["hinweis"])
        # In der Tabelle bleibt der Name aus dem Titel; die Gemeinde ist die gemeinte
        z = next(z for z in self.daten["strassenverlauf"]["zeilen"] if "Wels-Siezenheim" in z["titel"])
        o = next(o for o in z["orte"] if o["name"] == "Wels-Siezenheim")
        self.assertEqual((o["gemeinde"], o["land"], o["art"]), ("Wals-Siezenheim", "Salzburg", "schreibung"))
        # Die Namen in `TITEL_ABWEICHUNG` sind keine Gemeinden (sonst käme die Abweichung nie zum Zug); die gemeinten sind welche
        for titel, (gemeint, was, beleg) in gg.TITEL_ABWEICHUNG.items():
            self.assertNotIn(titel, GEO["gemeinden"], titel)
            self.assertIn(gemeint, GEO["gemeinden"], titel)
            self.assertTrue(was and beleg, titel)

    def test_prinzendorf_nicht_bei_der_zaya(self) -> None:
        """Es gibt eine Ortschaft „Prinzendorf an der Zaya“ im Weinviertel; die Verordnung betrifft die B 1 bei St. Pölten."""
        k = self.orte.suchen("Prinzendorf", naehe=[(450.6, 90.5)])[0]  # Hafnerbach
        self.assertEqual(k["gemeinde"], "Prinzersdorf")
        self.assertLess(abs(k["x"] - 453.1) + abs(k["y"] - 93.3), 1)

    def test_kurzform_nur_wenn_eindeutig(self) -> None:
        self.assertIn("mehrere", self.orte.suchen("Krems")[1], "Krems an der Donau und Krems in Kärnten")
        bei_traismauer = [(448.6, 75.1)]
        self.assertEqual(self.orte.suchen("Krems", naehe=bei_traismauer)[0]["gemeinde"], "Krems an der Donau")
        bei_villach = [(330.0, 250.0)]
        self.assertEqual(self.orte.suchen("Krems", naehe=bei_villach)[0]["gemeinde"], "Krems in Kärnten")
        self.assertIsNone(self.orte.suchen("Krems", naehe=[(150.0, 200.0)])[0], "in Tirol ist keines nah genug: nicht raten")
        k = self.orte.suchen("Wolkersdorf", naehe=[(523.4, 78.1)])[0]  # Gerasdorf bei Wien
        self.assertEqual((k["gemeinde"], k["art"]), ("Wolkersdorf im Weinviertel", "kurzform"))
        k = self.orte.suchen("Erlach", "Niederösterreich")[0]
        self.assertEqual(k["gemeinde"], "Bad Erlach")

    def test_kurzform_und_ortschaft_nennen_den_beleg(self) -> None:
        """Wo die Kundmachung einen Bezirk nennt, steht er als Beleg im Hinweis; wo nicht (Erlach, Zeiselmauer), steht dort, dass nur
        die Eindeutigkeit des Namens trägt, und die Kurzform heißt „vermutlich“."""
        for ort, art, gemeinde in (("Götzendorf", "kurzform", "Götzendorf an der Leitha"), ("Wimpassing", "kurzform", "Wimpassing im Schwarzatale"),
                                   ("Gerasdorf", "kurzform", "Gerasdorf bei Wien"), ("Traunstein", "kurzform", "Bad Traunstein"),
                                   ("Irnfritz", "ortschaft", "Irnfritz-Messern"), ("Rossatz", "ortschaft", "Rossatz-Arnsdorf")):
            k = self.orte.suchen(ort, "Niederösterreich")[0]
            self.assertEqual((k["gemeinde"], k["art"]), (gemeinde, art), ort)
            self.assertIn(f"Bezirk {gg.BEZIRK_BELEG[ort]}", k["hinweis"], ort)
            self.assertNotIn("vermutlich", k["hinweis"], ort)
        k = self.orte.suchen("Erlach", "Niederösterreich")[0]
        self.assertIn("vermutlich", k["hinweis"])
        self.assertIn("keinen Bezirk", k["hinweis"])
        k = self.orte.suchen("Zeiselmauer", "Niederösterreich")[0]
        self.assertEqual((k["gemeinde"], k["art"]), ("Zeiselmauer-Wolfpassing", "ortschaft"))
        self.assertIn("keinen Bezirk", k["hinweis"])
        self.assertIn("nur", k["hinweis"])
        # Straßenverlauf: kein Bezirk geprüft, die Nähe der anderen Orte trägt
        k = self.orte.suchen("Wolkersdorf", naehe=[(523.4, 78.1)])[0]
        self.assertNotIn("Kundmachung", k["hinweis"])
        self.assertIn("Nähe der anderen Orte", k["hinweis"])

    def test_abweichungen_behaupten_keine_umbenennung(self) -> None:
        k = self.orte.suchen("Nußdorf an der Traisen", "Niederösterreich")[0]
        self.assertEqual((k["gemeinde"], k["art"]), ("Nußdorf ob der Traisen", "schreibung"))
        self.assertNotIn("heute heißt", k["hinweis"])
        self.assertIn("Bezirk St. Pölten", k["hinweis"])
        self.assertIn("nicht belegt", k["hinweis"])
        # Velden: der Hinweis sagt, welche Verordnung wie schreibt
        k = self.orte.suchen("Velden am Wörthersee")[0]
        self.assertIn("10011679", k["hinweis"])
        self.assertIn("10012129", k["hinweis"])
        # Die Schlüssel von `BEZIRK_BELEG` kommen in den Daten der Wappen-Gruppe vor
        wappen = {o["name"] for x in self.daten["gemeindewappen-noe"]["zeilen"] for o in x["orte"]}
        self.assertTrue(set(gg.BEZIRK_BELEG) <= wappen, set(gg.BEZIRK_BELEG) - wappen)

    def test_gruppe_wappen_formal(self) -> None:
        """Die Gruppe ist formal erfasst (333 Instanzen, alle im Modell), nennt § 4 der NÖ Gemeindeordnung 1973 als Rechtsgrundlage und lässt die drei Namen
        ohne Treffer in den Geodaten ungezeichnet (nicht geraten). Die Karte liest die Gemeinde aus den Instanzen (Kurztitel), nicht aus dem gekürzten Titel."""
        d = self.daten["gemeindewappen-noe"]
        self.assertTrue(d["formal"])
        self.assertEqual((d["n"], d["im_modell"], d["dokumente"], d["dokumente_modell"]), (333, 333, 666, 666))
        self.assertEqual([r["titel"] for r in d["rechtsgrundlagen"]], ["NÖ Gemeindeordnung 1973"])
        self.assertIn("Gesetzesnummer=20000105", d["rechtsgrundlagen"][0]["href"])
        self.assertEqual(sorted(n["ort"] for n in d["nicht_zugeordnet"]), ["Etsdorf-Haitzendorf", "Gartenbrunn", "Stratzing-Droß"])
        self.assertEqual({l["name"]: l["n"] for l in d["karte"]["laender"] if l["n"]}, {"Niederösterreich": 330})
        self.assertFalse(any(z["gekuerzt"] for z in d["zeilen"]), "die Titel kommen aus den Instanzen, nicht gekürzt")

    def test_gruppe_wappen_sieben_kurztitel_und_zuordnungen(self) -> None:
        """Die sieben Kundmachungen mit anderem Kurztitel sind in der Gruppe; die sicheren Zuordnungen der Tafel `GW_ZUORDNUNG` stehen auf der Karte."""
        d = self.daten["gemeindewappen-noe"]
        z = {x["nr"]: x for x in d["zeilen"]}
        for nr, ort in (("20000154", "Mistelbach"), ("20000184", "Neustadtl an der Donau"), ("20000237", "Aspang-Markt"), ("20000434", "Reichenau an der Rax"),
                        ("20001313", "Hohenruppersdorf"), ("20001382", "Groß-Enzersdorf"), ("20001461", "Glinzendorf")):
            self.assertEqual(z[nr]["orte"][0]["name"], ort, nr)
            self.assertIsNotNone(z[nr]["orte"][0]["land"], f"{ort} ist auf der Karte")
        titel = {x["orte"][0]["name"]: x["orte"][0] for x in d["zeilen"]}
        for name, gemeinde in (("Ellend", "Haslau-Maria Ellend"), ("Priglitz", "Prigglitz"), ("Schwadorf an der Fischa", "Schwadorf"),
                               ("Groß-Engersdorf", "Großengersdorf"), ("Kleinneusiedl", "Klein-Neusiedl"), ("Pertenschlag-Melon Altmelon", "Altmelon"),
                               ("Grünau", "Hofstetten-Grünau")):
            self.assertEqual(titel[name]["gemeinde"], gemeinde, name)
        self.assertEqual({k for k in gg.GW_ZUORDNUNG}, {"Ellend", "Priglitz", "Schwadorf an der Fischa", "Groß-Engersdorf", "Kleinneusiedl",
                                                         "Pertenschlag-Melon Altmelon", "Grünau"})
        self.assertEqual(titel["Weißenkirchen an der Perschling"]["art"], "umbenannt")

    def test_mehrdeutige_ortschaften_bleiben_offen(self) -> None:
        k, grund = self.orte.suchen("Grünau", "Niederösterreich")
        self.assertIsNone(k)
        self.assertIn("mehrere Ortschaften", grund)
        for ort in ("Ellend", "Kleinneusiedl", "Priglitz"):
            self.assertIsNone(self.orte.suchen(ort, "Niederösterreich")[0], ort)      # `Orte.suchen` allein rät nicht; die Tafel `GW_ZUORDNUNG` ordnet sie belegt zu

    def test_gruppe_strassen(self) -> None:
        d = self.daten["strassenverlauf"]
        offen = [n for n in d["nicht_zugeordnet"] if n["ort"]]
        # Ausnahme: BGBl. Nr. 237/1994 (der Langtitel schreibt „Feistritz an der Gailtal“, der Wortlaut „Feistritz an der Gail“): nicht geraten.
        # BGBl. II Nr. 366/2005 (Kurztitel „Stadt Wien“ und A 23 gegen Langtitel und Wortlaut: Weißkirchen an der Traun, A 25) steht seit dem
        # Fix mit der Gemeinde des Langtitels auf der Karte, der Widerspruch als Hinweis.
        self.assertEqual(sorted((d["zeilen"][n["zeile"]]["nr"], n["ort"]) for n in offen), [("10012307", "Feistritz an der Gailtal")])
        zeile = {z["nr"]: z for z in d["zeilen"]}
        z366 = zeile["20004415"]
        self.assertEqual([o["gemeinde"] for o in z366["orte"]], ["Weißkirchen an der Traun"])
        self.assertEqual(z366["art"], "A 25 (Kurztitel im RIS weicht ab)")
        self.assertIn("Kurztitel des RIS nennt A 23", z366["orte"][0]["hinweis"])
        # BGBl. Nr. 395/1990: Kurztitel „A 22 … Korneuburg West/Leobendorf“, Langtitel und Wortlaut A 21 Alland
        self.assertEqual([o["gemeinde"] for o in zeile["10011981"]["orte"]], ["Alland"])
        self.assertEqual(zeile["10011981"]["art"], "A 21 (Kurztitel im RIS weicht ab)")
        # BGBl. II Nr. 446/2004: Kurztitel des RIS gehört zu einem anderen Gesetz, Titel, Straße und Gemeinden aus dem Langtitel
        self.assertIn("Straßenverlauf", zeile["20003779"]["titel"])
        self.assertEqual(zeile["20003779"]["art"], "A 6, A 4 (Kurztitel im RIS weicht ab)")
        for n in d["nicht_zugeordnet"]:
            if n["ort"] is None:
                self.assertEqual(n["grund"], "nennt keine Gemeinde im Titel oder Text")
        k = d["karte"]
        hohl = {o["name"] for o in k["orte"] if o["ort"]}
        self.assertIn("Gundersdorf", hohl)
        self.assertIn("Aflenz Land", hohl)
        self.assertNotIn("Wolkersdorf", hohl, "Kurzform einer heutigen Gemeinde ist kein hohler Punkt")
        for o in k["orte"]:
            if o["ort"]:  # ein hohler Punkt ist nie eine heutige Gemeinde gleichen Namens und nennt die Gemeinde, in der er liegt
                self.assertTrue(o["gemeinde"] and o["gemeinde"] != o["name"], o)
        # Zahl je Land weiterhin unabhängig nachgezählt
        for land in k["laender"]:
            soll = sum(1 for z in d["zeilen"] if any(o["land"] == land["name"] for o in z["orte"]))
            self.assertEqual(land["n"], soll, land["name"])

    def test_gruppe_wappen(self) -> None:
        d = self.daten["gemeindewappen-noe"]
        z = {x["titel"]: x["orte"][0] for x in d["zeilen"]}
        self.assertEqual(z["Wappen Gemeindefarben Traunstein"]["gemeinde"], "Bad Traunstein")
        self.assertEqual(z["Wappen Gemeindefarben Rossatz"]["art"], "ortschaft")
        self.assertEqual(z["Wappen Gemeindefarben Rossatz"]["gemeinde"], "Rossatz-Arnsdorf")
        self.assertEqual(z["Wappen Gemeindefarben Nußdorf an der Traisen"]["gemeinde"], "Nußdorf ob der Traisen")
        self.assertEqual(z["Wappen Gemeindefarben Grünau"]["gemeinde"], "Hofstetten-Grünau", "mehrere Ortschaften: nur wegen des Bezirks (`GW_BEZIRK_ZIFFERN`) zugeordnet")
        for x in d["zeilen"]:
            for o in x["orte"]:
                if o["land"]:
                    self.assertEqual(o["land"], "Niederösterreich", o)

    def test_umrechnung_der_karte(self) -> None:
        """Die Punkte der Karte sind MGI/Austria Lambert (EPSG:31287) in km: Hier die Umrechnung einer bekannten Länge und Breite
        (Lambert-Kegelprojektion mit zwei Standardparallelen auf dem Bessel-Ellipsoid, ohne Datumsverschiebung von ~0,2 km) gegen
        den Punkt der Gemeinde in `site/gruppen-geo.json`; Gemeindepunkt = Schwerpunkt der größten Fläche, daher einige km Spielraum."""
        a, f = 6377397.155, 1 / 299.1528128
        e = math.sqrt(2 * f - f * f)
        rad = math.radians

        def m(p: float) -> float:
            return math.cos(p) / math.sqrt(1 - e * e * math.sin(p) ** 2)

        def t(p: float) -> float:
            return math.tan(math.pi / 4 - p / 2) / ((1 - e * math.sin(p)) / (1 + e * math.sin(p))) ** (e / 2)

        p1, p2, p0, l0 = rad(49), rad(46), rad(47.5), rad(13 + 1 / 3)
        n = (math.log(m(p1)) - math.log(m(p2))) / (math.log(t(p1)) - math.log(t(p2)))
        ff = m(p1) / (n * t(p1) ** n)
        rho0 = a * ff * t(p0) ** n

        def km(lat: float, lon: float) -> tuple[float, float]:
            rho = a * ff * t(rad(lat)) ** n
            th = n * (rad(lon) - l0)
            east, north = 400000 + rho * math.sin(th), 400000 + rho0 - rho * math.cos(th)
            x0, y1, rand = GEO["ursprung"]
            return (east - x0) / 1000 + rand, (y1 - north) / 1000 + rand

        for gemeinde, (lat, lon) in {"Graz": (47.0707, 15.4382), "Innsbruck": (47.2685, 11.3933), "Salzburg": (47.7981, 13.0467),
                                      "Klagenfurt am Wörthersee": (46.6228, 14.3076), "Krems an der Donau": (48.4097, 15.6139)}.items():
            _, x, y = GEO["gemeinden"][gemeinde][0]
            ex, ey = km(lat, lon)
            self.assertLess(math.hypot(x - ex, y - ey), 6.0, f"{gemeinde}: Karte {x},{y} gegen berechnet {ex:.1f},{ey:.1f}")
        # und ein früher selbständiger Ort (Schwerpunkt der Gemeinde Spielfeld, Grenzübergang 46,70 N, 15,63 E)
        s = GEO["frueher"]["Spielfeld"][0]
        ex, ey = km(46.703, 15.633)
        self.assertLess(math.hypot(s["x"] - ex, s["y"] - ey), 3.0)


class GruppenGeoHilfen(unittest.TestCase):
    """Die kleinen Rechenhilfen in `tools/gruppen_geo.py` (Geometrie, Namensvarianten, Punkt-Shapefile)."""

    QUADRAT = [(0.0, 0.0), (10.0, 0.0), (10.0, 10.0), (0.0, 10.0), (0.0, 0.0)]
    LOCH = [(4.0, 4.0), (6.0, 4.0), (6.0, 6.0), (4.0, 6.0), (4.0, 4.0)]

    def test_im_polygon(self) -> None:
        self.assertTrue(gv.im_polygon((1.0, 1.0), [self.QUADRAT]))
        self.assertFalse(gv.im_polygon((11.0, 5.0), [self.QUADRAT]))
        self.assertFalse(gv.im_polygon((-1.0, -1.0), [self.QUADRAT]))
        self.assertFalse(gv.im_polygon((5.0, 5.0), [self.QUADRAT, self.LOCH]), "im Loch liegt der Punkt nicht im Polygon")
        self.assertTrue(gv.im_polygon((2.0, 5.0), [self.QUADRAT, self.LOCH]))

    def test_schwerpunkt(self) -> None:
        flaeche, (x, y) = gv.flaeche_schwerpunkt(self.QUADRAT[:-1])
        self.assertAlmostEqual(flaeche, 100.0)
        self.assertAlmostEqual(x, 5.0)
        self.assertAlmostEqual(y, 5.0)

    def test_namensvarianten(self) -> None:
        v = gv.namensvarianten("Sankt Johann-Köppling")
        self.assertEqual(v[0], "Sankt Johann-Köppling", "der Name selbst zuerst")
        self.assertIn("St. Johann-Köppling", v)
        self.assertIn("Sankt Johann Köppling", v)
        self.assertEqual(len(v), len(set(v)), "keine Doppelten")

    def test_punkte_lesen(self) -> None:
        punkte = [(100.5, 200.25), (-3.0, 4.0)]
        inhalt = b""
        for i, (x, y) in enumerate(punkte, 1):
            inhalt += struct.pack(">II", i, 10) + struct.pack("<idd", 1, x, y)
        kopf = struct.pack(">i", 9994) + bytes(20) + struct.pack(">i", (100 + len(inhalt)) // 2) + struct.pack("<ii", 1000, 1) + bytes(64)
        with tempfile.TemporaryDirectory() as d:
            pfad = Path(d) / "p.shp"
            pfad.write_bytes(kopf + inhalt)
            self.assertEqual(gv.punkte_lesen(pfad), punkte)
            pfad.write_bytes(kopf[:32] + struct.pack("<i", 5) + kopf[36:] + inhalt)  # Polygon statt Punkt
            with self.assertRaises(ValueError):
                gv.punkte_lesen(pfad)


if __name__ == "__main__":
    unittest.main()
