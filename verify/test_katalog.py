#!/usr/bin/env python3
"""Offline-Tests für Kataloge und Vordrucke (`site/katalog.json`, tools/katalog.py) und die beiden Anteile.

    python3 verify/test_katalog.py

Geprüft wird die echte Datei (Gesetzesnummern, Titel, Zahlen, Pflichtfelder, keine Doppelten, nichts zugleich Katalog und im Modell),
eine Mindestmenge (damit ein Löschen oder Kürzen auffällt), die Summen gegen die Datei, jeder Fehlerfall an einem kleinen Beispiel, die
Rechnung der Anteile, die Texte der Seite und dass Karte, Bild und Seite dieselben Zahlen führen.
"""
from __future__ import annotations

import copy
import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import katalog as kt  # noqa: E402
import stand_daten  # noqa: E402
import umfang_karte as uk  # noqa: E402

GESETZE = [
    {"kreis": "Bund", "gesetzesnummer": "1", "titel": "Lehrplan", "typ": "V", "dokumente": 10},
    {"kreis": "Bund", "gesetzesnummer": "2", "titel": "Gesetz", "typ": "BG", "dokumente": 20},
    {"kreis": "Bund", "gesetzesnummer": "3", "titel": "Abkommen", "typ": "Vertrag – Multilateral", "dokumente": 30},
    {"kreis": "Bund", "gesetzesnummer": "4", "titel": "EMRK", "typ": "Vertrag – Multilateral", "dokumente": 40},
    {"kreis": "Bund", "gesetzesnummer": "5", "titel": "Geltung", "typ": "K (Geltungsbereich)", "dokumente": 2},
]
EINTRAG = {"kreis": "Bund", "gesetzesnummer": "1", "titel": "Lehrplan", "art": "katalog", "zahl": 7, "bezeichnung": "Anlagen",
           "begruendung": "Nur Lehrstoff.", "grundlage": "dokumentliste", "status": "eingestuft", "geprueft": "2026-12-22"}
VERTRAG = {"kreis": "Bund", "gesetzesnummer": "4", "titel": "EMRK", "anzeige": "die EMRK", "begruendung": "Verweis.",
           "geprueft": "2026-12-22"}
# Nur einzelne Bestimmungen eines Vertrags (Beleg: eine Datei im Repo, die die Nummern nennt)
TEILVERTRAG = {"kreis": "Bund", "gesetzesnummer": "3", "titel": "Abkommen", "anzeige": "Art 1 des Abkommens", "begruendung": "Rang.",
               "bestimmungen": [{"bezeichnung": "Art 62", "dokumentnummer": "NOR12000955"}], "beleg": ["stand/StV-St-Germain-10000044.json"],
               "geprueft": "2026-12-22"}

# Was die Datei mindestens führen muss. Die Werte sind Untergrenzen der von Hand gepflegten Liste (keine Zahlen, die sich täglich ändern).
EMRK = {"10000308", "10000309", "10000465", "10000793", "10000970", "20003941"}
ST_GERMAIN = {"NOR12000955", "NOR12000956", "NOR12000957", "NOR12000958", "NOR12000959", "NOR40034348", "NOR12000961", "NOR40034440"}
WIEN = {"NOR12005174", "NOR12005177", "NOR12005178", "NOR12005179", "NOR12005180"}
NICHT_IM_ZIEL = {"10000765", "10011448", "10002271"}   # Fristenberechnungs-Übereinkommen, ADR, Pariser Verbandsübereinkunft
MINDEST = {"dokumentliste": (31, 500), "schaetzung": (190, 370)}   # Grundlage → (Vorschriften, Bestimmungen), eingestuft
BERUFSSCHULE = ("20009625", 200)


def mindestpruefung(katalog: dict) -> list[str]:
    fehler = []
    ziel = {e["gesetzesnummer"]: e for e in katalog["staatsvertraege_im_ziel"]}
    for nr in sorted(EMRK):
        if nr not in ziel or "bestimmungen" in ziel[nr]:
            fehler.append(f"EMRK {nr} fehlt oder nur teilweise im Ziel")
    for nr, soll in (("10000044", ST_GERMAIN), ("10000265", WIEN)):
        ist = {b["dokumentnummer"] for b in ziel.get(nr, {}).get("bestimmungen", [])}
        if ist != soll:
            fehler.append(f"Vertrag {nr}: andere Bestimmungen im Ziel")
    if NICHT_IM_ZIEL & ziel.keys():
        fehler.append("Vertrag im Ziel, der (noch) nicht dazu gehört")
    abzug = [e for e in katalog["eintraege"] if e["status"] == "eingestuft"]
    for grundlage, (vorschriften, bestimmungen) in MINDEST.items():
        meine = [e for e in abzug if e["grundlage"] == grundlage]
        if len({e["gesetzesnummer"] for e in meine}) < vorschriften or sum(e["zahl"] for e in meine) < bestimmungen:
            fehler.append(f"{grundlage}: weniger als {vorschriften} Vorschriften oder {bestimmungen} Bestimmungen")
    if sum(e["zahl"] for e in abzug if e["gesetzesnummer"] == BERUFSSCHULE[0]) < BERUFSSCHULE[1]:
        fehler.append("Lehrpläne der Berufsschulen fehlen")
    return fehler


def datei(**aendern) -> dict:
    return {"eintraege": [{**EINTRAG, **aendern}], "staatsvertraege_im_ziel": [VERTRAG]}


class Rechnung(unittest.TestCase):
    def test_anteile(self) -> None:
        im_modell = {("Bund", "1"): 2, ("Bund", "2"): 5, ("Bund", "3"): 3, ("Bund", "4"): 4}
        z = kt.kennzahlen(GESETZE, im_modell, datei())
        self.assertEqual(z["alle"], {"x": 14, "n": 102})
        self.assertEqual(z["gehalt"], {"x": 2 + 5 + 4, "n": 3 + 20 + 40})
        self.assertEqual((z["vertraege"], z["katalog"], z["vordruck"]), (32, 7, 0))

    def test_offen_zaehlt_voll_und_vordruck_getrennt(self) -> None:
        z = kt.kennzahlen(GESETZE, {}, datei(status="aufteilung offen"))
        self.assertEqual((z["katalog"], z["gehalt"]["n"]), (0, 70))
        self.assertEqual(kt.kennzahlen(GESETZE, {}, datei(art="vordruck"))["vordruck"], 7)

    def test_mehrere_eintraege_je_gesetz(self) -> None:
        d = datei(zahl=4)
        d["eintraege"].append({**EINTRAG, "art": "vordruck", "zahl": 3, "bezeichnung": "Muster"})
        z = kt.kennzahlen(GESETZE, {}, d)
        self.assertEqual((z["katalog"], z["vordruck"], z["gehalt"]["n"]), (4, 3, 63))

    def test_vertrag_nur_genannte_bestimmungen(self) -> None:
        d = datei()
        d["staatsvertraege_im_ziel"].append(TEILVERTRAG)
        z = kt.kennzahlen(GESETZE, {("Bund", "3"): 3}, d, {("Bund", "3"): {"NOR12000955", "NOR2", "NOR3"}})
        self.assertEqual(z["vertraege"], 31)
        self.assertEqual(z["gehalt"], {"x": 1, "n": 3 + 20 + 40 + 1}, "Zähler und Nenner nur die genannte Bestimmung")
        self.assertEqual(z["alle"], {"x": 3, "n": 102})


class Fehlerfaelle(unittest.TestCase):
    def fehler(self, daten: dict, im_modell=None, normen=()) -> str:
        return "\n".join(kt.pruefe(daten, GESETZE, im_modell or {}, list(normen)))

    def test_gutfall(self) -> None:
        self.assertEqual(self.fehler(datei()), "")

    def test_felder(self) -> None:
        for aendern, text in [({"gesetzesnummer": "99"}, "nicht in site/umfang.json"), ({"titel": "Anders"}, "Titel weicht ab"),
                              ({"begruendung": ""}, "Pflichtfeld fehlt"), ({"art": "liste"}, "art muss"),
                              ({"grundlage": "raten"}, "grundlage muss"), ({"status": "vielleicht"}, "status muss"),
                              ({"zahl": 10}, "zwischen 1 und 9"), ({"zahl": 0}, "zwischen 1 und 9"),
                              ({"geprueft": "heute"}, "Prüfdatum")]:
            with self.subTest(aendern=aendern):
                self.assertIn(text, self.fehler(datei(**aendern)))

    def test_doppelt(self) -> None:
        d = datei(zahl=2)
        d["eintraege"].append({**EINTRAG, "zahl": 2, "art": "vordruck"})
        self.assertIn("doppelter Eintrag", self.fehler(d))
        d["eintraege"][1]["bezeichnung"] = "Muster"
        self.assertEqual(self.fehler(d), "", "Gegenprobe: andere Bezeichnung ist erlaubt")

    def test_summe_je_gesetz(self) -> None:
        d = datei(zahl=6)
        d["eintraege"].append({**EINTRAG, "zahl": 5, "bezeichnung": "Muster"})
        self.assertIn("alle Einträge zusammen (11)", self.fehler(d))
        d["eintraege"][1]["zahl"] = 4
        self.assertEqual(self.fehler(d), "", "Gegenprobe: genau die Dokumentzahl")

    def test_staatsvertrag_als_katalog(self) -> None:
        d = datei(gesetzesnummer="3", titel="Abkommen")
        self.assertIn("Staatsverträge zählen ohnehin nicht", self.fehler(d))
        self.assertNotIn("Staatsverträge", self.fehler(datei()))

    def test_teilvertrag(self) -> None:
        d = datei()
        d["staatsvertraege_im_ziel"].append(copy.deepcopy(TEILVERTRAG))
        self.assertEqual(self.fehler(d), "")
        for aendern, text in [({"beleg": ["gibt/es/nicht.json"]}, "fehlt"), ({"beleg": []}, "steht in keinem Beleg"),
                              ({"bestimmungen": [{"dokumentnummer": "NOR00000001"}]}, "steht in keinem Beleg"),
                              ({"bestimmungen": []}, "bestimmungen leer"), ({"anzeige": ""}, "Pflichtfeld fehlt")]:
            with self.subTest(aendern=aendern):
                d["staatsvertraege_im_ziel"][1] = {**TEILVERTRAG, **aendern}
                self.assertIn(text, self.fehler(d))

    def test_bekannte_luecken(self) -> None:
        luecke = {"kreis": "Bund", "gesetzesnummer": "2", "titel": "Gesetz", "begruendung": "Offen.", "geprueft": "2026-12-22"}
        self.assertEqual(self.fehler({**datei(), "bekannte_luecken": [luecke]}), "")
        self.assertIn("nicht in site/umfang.json", self.fehler({**datei(), "bekannte_luecken": [{**luecke, "gesetzesnummer": "99"}]}))

    def test_nicht_zugleich_formalisiert(self) -> None:
        self.assertIn("nicht als formalisiert", self.fehler(datei(), {("Bund", "1"): 4}))
        anlage = {"gesetzesnummer": "1", "art": "Anl", "nummer": "1"}
        self.assertIn("stand/ führt aber Anlage 1", self.fehler(datei(), normen=[anlage]))
        self.assertEqual(self.fehler(datei(anlagen=["2", "3"]), normen=[anlage]), "", "Gegenprobe: andere Anlagen eingestuft")
        self.assertIn("führt aber Anlage 1", self.fehler(datei(anlagen=["1"]), normen=[anlage]))

    def test_vertragsliste(self) -> None:
        d = datei()
        d["staatsvertraege_im_ziel"] = [{**VERTRAG, "gesetzesnummer": "2", "titel": "Gesetz"}]
        self.assertIn("kein Staatsvertrag", self.fehler(d))


class Texte(unittest.TestCase):
    Z = {"alle": {"x": 1, "n": 10}, "gehalt": {"x": 1, "n": 5}, "vertraege": 3, "katalog": 2, "vordruck": 0}

    def test_vordrucke_nur_wenn_abgezogen(self) -> None:
        for vordruck, soll in ((0, False), (4, True)):
            z = {**self.Z, "vordruck": vordruck}
            self.assertEqual("in Vordrucken" in kt.nicht_text(z), soll)
            self.assertIn(kt.nicht_text(z), kt.seite(z, datei(), GESETZE))
        self.assertNotIn("Katalogen", kt.nicht_text({**self.Z, "katalog": 0}))
        self.assertEqual(kt.nicht_text({**self.Z, "katalog": 0, "vertraege": 0}), "")

    def test_offene_faelle_und_stundentafeln_nur_wenn_da(self) -> None:
        ohne = kt.seite(self.Z, datei(), GESETZE)
        self.assertNotIn("noch einzeln zu prüfen sind", ohne)
        self.assertNotIn("Stundentafel", ohne)
        self.assertIn("noch einzeln zu prüfen sind", kt.seite(self.Z, datei(status="aufteilung offen"), GESETZE))
        self.assertIn("auch Stundentafeln. Die sollen noch erfasst werden", kt.seite(self.Z, datei(rahmen_offen="Stundentafel"), GESETZE))

    def test_vertraege_und_links(self) -> None:
        d = datei(kreis="Wien")
        d["staatsvertraege_im_ziel"] = [VERTRAG, {**VERTRAG, "gesetzesnummer": "3"}]
        seite = kt.seite(self.Z, d, [*GESETZE, {**GESETZE[0], "kreis": "Wien"}])
        self.assertEqual(seite.count("die EMRK"), 1, "gleiche Anzeige nur einmal")
        self.assertIn("Abfrage=LrW&amp;Gesetzesnummer=1", seite)


class EchteDaten(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))
        cls.stand = stand_daten.laden(str(ROOT))
        cls.katalog = kt.laden()
        cls.dk = uk.Deckung(cls.stand, {(g["kreis"], g["gesetzesnummer"]) for g in cls.umfang["gesetze"]})
        cls.z = kt.kennzahlen(cls.umfang["gesetze"], cls.dk.anzahl, cls.katalog, cls.dk.dokumente)

    def test_datei(self) -> None:
        self.assertEqual(kt.pruefe(self.katalog, self.umfang["gesetze"], self.dk.anzahl, self.stand["normen"]), [])

    def test_mindestmenge(self) -> None:
        self.assertEqual(mindestpruefung(self.katalog), [])

    def test_mindestmenge_gegenproben(self) -> None:
        def ohne_emrk(k):
            k["staatsvertraege_im_ziel"] = [e for e in k["staatsvertraege_im_ziel"] if e["gesetzesnummer"] not in EMRK]

        def leere_liste(k):
            k["staatsvertraege_im_ziel"] = []

        def zahl_1(k):
            next(e for e in k["eintraege"] if e["gesetzesnummer"] == BERUFSSCHULE[0])["zahl"] = 1

        def nur_einer(k):
            k["eintraege"] = k["eintraege"][:1]

        def ohne_ausbildungsordnungen(k):
            k["eintraege"] = [e for e in k["eintraege"] if e["grundlage"] != "schaetzung"]

        def weniger_artikel(k):
            next(e for e in k["staatsvertraege_im_ziel"] if e["gesetzesnummer"] == "10000044")["bestimmungen"].pop()

        def ganz_wien(k):
            del next(e for e in k["staatsvertraege_im_ziel"] if e["gesetzesnummer"] == "10000265")["bestimmungen"]

        def adr(k):
            k["staatsvertraege_im_ziel"].append({"gesetzesnummer": "10011448"})

        for aendern in (ohne_emrk, leere_liste, zahl_1, nur_einer, ohne_ausbildungsordnungen, weniger_artikel, ganz_wien, adr):
            with self.subTest(aendern=aendern.__name__):
                k = copy.deepcopy(self.katalog)
                aendern(k)
                self.assertNotEqual(mindestpruefung(k), [])

    def test_summen_gegen_datei(self) -> None:
        """Unabhängig nachgerechnet: Abzug je Art = Summe der Datei, Verträge = alle Vertragsbestimmungen ohne die im Ziel."""
        for art in kt.ARTEN:
            self.assertEqual(self.z[art], sum(e["zahl"] for e in self.katalog["eintraege"] if (e["art"], e["status"]) == (art, "eingestuft")))
        vertraege = sum(g["dokumente"] for g in self.umfang["gesetze"] if kt.vertrag(g))
        im_ziel = 0
        for e in self.katalog["staatsvertraege_im_ziel"]:
            im_ziel += (len(e["bestimmungen"]) if "bestimmungen" in e else
                        next(g["dokumente"] for g in self.umfang["gesetze"] if kt.schluessel(g) == kt.schluessel(e)))
        self.assertEqual(self.z["vertraege"], vertraege - im_ziel)
        self.assertEqual(self.z["gehalt"]["n"], self.z["alle"]["n"] - self.z["vertraege"] - self.z["katalog"] - self.z["vordruck"])

    def test_karte_bild_und_seite_dieselben_zahlen(self) -> None:
        karte = uk.karte_daten(self.umfang, self.stand)
        self.assertEqual((karte["z"], karte["o"]), (self.z, kt.nicht_text(self.z)))
        bild = uk.zeichnen(self.umfang, self.stand)
        seite = kt.seite(self.z, self.katalog, self.umfang["gesetze"])
        a, alle = self.z["gehalt"], self.z["alle"]
        for text in (bild, seite):
            self.assertIn(f"{uk._z(a['x'])} von {uk._z(a['n'])}", text)
            self.assertIn(kt.nicht_text(self.z), text)
            self.assertNotIn(uk._z(alle["n"]), text, "nur die Zielmenge, nicht alle Bestimmungen im RIS")


if __name__ == "__main__":
    unittest.main()
