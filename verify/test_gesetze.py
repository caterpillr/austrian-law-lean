#!/usr/bin/env python3
"""Offline-Tests für die Seiten „Gesetze“ (tools/gesetze_gliederung.py, tools/gesetze_seite.py, site/gesetze/).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_gesetze.py

Geprüft wird: Aufbau der abgelegten Dateien; dass die Zahlen der Seiten mit `stand.json` übereinstimmen
(unabhängig nachgezählt); dass jeder Paragraph der Datei und jede Norm aus `stand.json` unter dem Gesetz auf genau
einer Seite vorkommt; die Punkte der Spalte „Status“ (gegen die Tags der Module und gegen die Zahl „erfasst“); die Links
der Tabelle der Gesetze und der Zelle „Lean-Module“; die Größe jeder erzeugten Seite; und, dass sich eine absichtlich
verfälschte Eingabe bemerkbar macht (Mutationstests der Tests selbst).
"""
from __future__ import annotations

import contextlib
import functools
import io
import json
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesetze_gliederung as gg  # noqa: E402
import gesetze_seite as gs  # noqa: E402
import saetze  # noqa: E402
import stellen  # noqa: E402

# Die Gesetzesseiten bleiben unter 60 KB (Grenze nach AGENTS.md 3b: 100 KB); das HTML-Gerüst um den Text braucht rund 2 KB.
MD_MAX = 58000
NOR_LINK = re.compile(r'href="https://www\.ris\.bka\.gv\.at/Dokumente/(?:Bundes|Landes)normen/((?:NOR|L[A-Z]{2})\d{8})/')


def stand_laden() -> dict:
    import stand_daten
    return stand_daten.laden(ROOT)


def fall_ziele() -> dict[str, dict]:
    """Seiten der Fälle, aus den Dateien unter `AustrianLawLean/Faelle/` (nicht aus einer festen Liste)."""
    return {f"AustrianLawLean/Faelle/{p.stem}.lean": {"href": f"faelle/{p.stem.lower()}.html", "titel": f"Fall {p.stem}"}
            for p in (ROOT / "AustrianLawLean" / "Faelle").glob("*.lean")}


@functools.cache
def bau() -> tuple[str, list[dict], dict]:
    """Der eine volle Bau des Bestands (mit den Zielen der Fälle), von allen Tests gemeinsam gelesen; keiner ändert das Ergebnis."""
    return gs.baue(ROOT, fall_ziele())


def bau_gesetz(kurz: str, wurzel: Path = ROOT, land: str | None = None) -> tuple[list[dict], dict]:
    """Nur ein Gesetz (für die Mutationstests): `stand/` und die Datei aus `wurzel`, ohne Tags der Module (eine Arbeitskopie hat keine)."""
    import stand_daten
    verz = wurzel / "site" / "gesetze"
    liste = gg.land_liste(verz) if land else gg.gesetze_liste(verz / "liste.json")
    g = next(g for g in liste if g["kurz"] == kurz and g.get("land") == land)
    return gs.gesetz_seiten(g, stand_daten.laden(wurzel), gg.laden(kurz, verz, land), gs.stellen_index(wurzel))


def kopie_mit(aenderung) -> Path:
    """Eine Arbeitskopie der Eingaben in einem Wegwerfverzeichnis (für die Mutationstests); `aenderung(wurzel)`."""
    wurzel = Path(tempfile.mkdtemp(prefix="gesetze-test-"))
    (wurzel / "site").mkdir()
    shutil.copytree(ROOT / "site" / "gesetze", wurzel / "site" / "gesetze")
    import stand_daten   # der ganze Stand als eine Datei: so lässt er sich im Test leicht verfälschen
    (wurzel / "stand.json").write_text(stand_daten.formatieren(stand_daten.laden(ROOT)), encoding="utf-8")
    shutil.copy(ROOT / "site" / "umfang.json", wurzel / "site" / "umfang.json")
    shutil.copy(ROOT / "site" / "gesetzesgruppen.json", wurzel / "site" / "gesetzesgruppen.json")  # Gruppen für gesetze.html (Sachgebietstabelle)
    (wurzel / "AustrianLawLean" / "Gruppen").mkdir(parents=True)   # Instanzen der formal erfassten Gruppen zählen mit (tools/gruppen_erfasst.py)
    for d in (ROOT / "AustrianLawLean" / "Gruppen").glob("*Daten.lean"):
        shutil.copy(d, wurzel / "AustrianLawLean" / "Gruppen" / d.name)
    aenderung(wurzel)
    return wurzel


def stand_aendern(w: Path, aenderung) -> None:
    """Ändert `stand.json` einer Arbeitskopie: `aenderung(normen)` bekommt die Liste der Normen."""
    f = w / "stand.json"
    d = json.loads(f.read_text(encoding="utf-8"))
    aenderung(d["normen"])
    f.write_text(json.dumps(d), encoding="utf-8")


ABGB = "10001622"
ALT, NEU = "NOR12017905", "NOR40146796"   # ABGB § 184: Widerrufsregel bis 31. 1. 2013, heute die Pflegeeltern


def abgb_184_wie_vor_ef9e751a(w: Path) -> None:
    """ABGB § 184 so, wie `stand/` ihn vor dem Commit ef9e751a führte: die alte Dokumentnummer, `ausser_kraft`, die heutige Fassung nur
    unter `bekannt`, kein Hash; die Zeile NOR40146796 der geltenden Fassung hat dann keinen Eintrag."""
    def aendern(normen: list[dict]) -> None:
        n = next(n for n in normen if n["gesetzesnummer"] == ABGB and n["nummer"] == "184" and n["dokumentnummer"] == NEU)
        for k in ("hash", "hash_art", "hash_stand", "historisch"):
            n.pop(k, None)
        n.update({"dokumentnummer": ALT, "ausser_kraft": "2013-01-31", "bekannt": [NEU],
                  "notiz": "Fassung vom 1. 1. 2012, nur als Normgeschichte zitiert; seit 1. 2. 2013 steht unter § 184 ein anderer Gegenstand"})
    stand_aendern(w, aendern)


def abgb_184_mit_eigenem_alten_eintrag(w: Path) -> None:
    """Weg (1) von `nachfolger_zuordnen`: die heutige Fassung führt die alte Dokumentnummer unter `historisch`, und die alte hat
    außerdem einen eigenen Eintrag (aufgehoben)."""
    def aendern(normen: list[dict]) -> None:
        heute = next(n for n in normen if n["gesetzesnummer"] == ABGB and n["nummer"] == "184" and n["dokumentnummer"] == NEU)
        assert ALT in heute.get("historisch", []), "ABGB § 184 führt die alte Dokumentnummer nicht mehr unter historisch"
        normen.append({"kurz": "ABGB", "gesetzesnummer": ABGB, "art": "§", "nummer": "184", "dokumentnummer": ALT,
                       "dateien": ["AustrianLawLean/ABGB/AdoptionEnde.lean"], "ausser_kraft": "2013-01-31",
                       "notiz": "Widerrufsregel bis 31. 1. 2013"})
    stand_aendern(w, aendern)


class TestDaten(unittest.TestCase):
    def test_liste(self) -> None:
        liste = gg.gesetze_liste()
        self.assertTrue(liste)
        kurz = [g["kurz"] for g in liste]
        self.assertEqual(len(set(kurz)), len(kurz), "Kürzel doppelt")
        nummern = [g["gesetzesnummer"] for g in liste]
        self.assertEqual(len(set(nummern)), len(nummern), "Gesetzesnummer doppelt")
        for g in liste:
            self.assertRegex(g["gesetzesnummer"], r"^\d{8}$")
            self.assertTrue(g["titel"])
            self.assertNotIn("hervorgehoben", g, "die Karten oben auf gesetze.html gibt es nicht mehr")
        for was, f in (("Seitenname", gg.seitenname), ("Dateiname", lambda k: gg.dateiname(k).lower())):
            namen = [f(k) for k in kurz]
            self.assertEqual(len(set(namen)), len(namen), f"{was} doppelt: {[n for n in namen if namen.count(n) > 1]}")
        for k in kurz:   # Seite und Datei: ASCII, ohne Umlaute und Sonderzeichen
            self.assertRegex(gg.seitenname(k), r"^[a-z0-9]+(-[a-z0-9]+)*$", k)
            self.assertRegex(gg.dateiname(k), r"^[A-Za-z0-9][A-Za-z0-9 .\-]*$", k)

    def test_seitenname_und_dateiname(self) -> None:
        """Namen bleiben für die bisherigen Gesetze gleich; Umlaute und Sonderzeichen werden umschrieben."""
        self.assertEqual(gg.seitenname("EStG 1988"), "estg-1988")
        self.assertEqual(gg.seitenname("B-VG"), "b-vg")
        self.assertEqual(gg.seitenname("AÜG"), "aueg")
        self.assertEqual(gg.seitenname("AußStrG"), "aussstrg")
        self.assertEqual(gg.seitenname("Anpassungsfaktor 2020 (BGBl. II Nr. 308/2019)"), "anpassungsfaktor-2020-bgbl-ii-nr-308-2019")
        self.assertLessEqual(len(gg.seitenname("x" * 200)), 80)
        self.assertEqual(gg.dateiname("BDG 1979"), "BDG 1979")
        self.assertEqual(gg.dateiname("ÄrzteG 1998"), "aerzteg-1998")
        self.assertEqual(gg.dateiname("Elementarpädagogik 2022/23 (Bund – Länder)"), "elementarpaedagogik-2022-23-bund-laender")

    def test_dateien_pruefen(self) -> None:
        for g in gg.gesetze_liste():
            self.assertEqual(gg.pruefe(g["kurz"]), [], g["kurz"])

    def test_pruefen_erkennt_fehler(self) -> None:
        """Mutationstest: eine falsche Zahl, eine doppelte Dokumentnummer und ein fehlender Eintrag fallen auf."""
        kurz = gg.gesetze_liste()[0]["kurz"]

        def zahl_falsch(w: Path) -> None:
            f = w / "site" / "gesetze" / f"{kurz}.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["anzahl"] += 1
            f.write_text(json.dumps(d), encoding="utf-8")

        def doppelt(w: Path) -> None:
            f = w / "site" / "gesetze" / f"{kurz}.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["eintraege"][1][1] = d["eintraege"][2][1]
            f.write_text(json.dumps(d), encoding="utf-8")

        def fehlt(w: Path) -> None:
            (w / "site" / "gesetze" / f"{kurz}.json").unlink()

        for mut in (zahl_falsch, doppelt, fehlt):
            w = kopie_mit(mut)
            try:
                self.assertTrue(gg.pruefe(kurz, w / "site" / "gesetze", w / "site" / "umfang.json"), mut.__name__)
            finally:
                shutil.rmtree(w)


class TestXml(unittest.TestCase):
    XML = (b'<?xml version="1.0" encoding="utf-8"?><risdok xmlns="http://www.bka.gv.at"><nutzdaten><abschnitt>'
           b'<ueberschrift typ="titel">Kurztitel</ueberschrift><absatz>Testgesetz</absatz>'
           b'<ueberschrift typ="titel">Text</ueberschrift><ueberschrift typ="g1">1. Abschnitt</ueberschrift>'
           b'<ueberschrift typ="g2">Allgemeines</ueberschrift><ueberschrift typ="para">Anwendungs&#160;bereich</ueberschrift>'
           b'<absatz><gldsym>\xc2\xa7 1.</gldsym> Text.</absatz>'
           b'<ueberschrift typ="titel">Anmerkung</ueberschrift><ueberschrift typ="para">nicht dazu</ueberschrift>'
           b'</abschnitt></nutzdaten></risdok>')

    def test_ueberschrift_und_gliederung(self) -> None:
        u, g = gg.text_aus_xml(self.XML)
        self.assertEqual(u, "Anwendungs bereich")
        self.assertEqual(g, [["g1", "1. Abschnitt"], ["g2", "Allgemeines"]])


class TestGliederung(unittest.TestCase):
    @staticmethod
    def eintrag(nr: str, g: list[list[str]]) -> dict:
        return {"nr": nr, "nor": "NOR" + nr.zfill(8), "typ": "Paragraph", "u": "", "g": g}

    def test_baum(self) -> None:
        es = [self.eintrag("1", [["g1", "I. Teil: Allgemeines"], ["g2", "1. Abschnitt: Anfang"]]),
              self.eintrag("2", []),
              self.eintrag("3", [["g1", "2. Abschnitt"], ["g2", "Mitte"]]),
              self.eintrag("4", [["g1", "II. Teil"], ["g2", "Ende"]]),
              self.eintrag("5", [["g1", "Artikel 1"], ["art", "(Anm.: aus BGBl. 1/2000)"]]),
              self.eintrag("6", [["g1", "Artikel 2"]])]
        w = gs.gliederung_bauen(es)
        namen = [k.name for k in w.kinder]
        self.assertEqual(namen, ["I. Teil · Allgemeines", "II. Teil · Ende", "Anhänge und Artikel"])
        self.assertEqual([k.name for k in w.kinder[0].kinder], ["1. Abschnitt · Anfang", "2. Abschnitt · Mitte"])
        self.assertEqual(len(w.kinder[2].alle()), 2)
        self.assertEqual(sorted(d["nr"] for d in w.alle()), ["1", "2", "3", "4", "5", "6"])

    def test_alte_schreibweise_und_punkte(self) -> None:
        """ABGB: „Theil“, „Ein u. zwanzigstes Hauptstück“, Gliederungspunkte „I. …“ und eine wiederholte Überschrift."""
        es = [self.eintrag("1", [["g1", "Zweyter Theil"], ["g1", "des"], ["g1", "Von dem Sachenrechte."]]),
              self.eintrag("2", [["g1", "Ein u. zwanzigstes Hauptstück."], ["g2", "Von dem Darleihensvertrage."],
                                 ["g1min", "I. Begriffe"]]),
              self.eintrag("3", [["g1", "II. Entstehung"]]),
              self.eintrag("4", [["g1", "Zweyter Theil."], ["g1", "Zweyte Abtheilung."]]),
              self.eintrag("5", [])]
        w = gs.gliederung_bauen(es)
        self.assertEqual([k.name for k in w.kinder], ["Zweyter Theil · Von dem Sachenrechte"])
        theil = w.kinder[0]
        self.assertEqual([k.name for k in theil.kinder], ["Ein u. zwanzigstes Hauptstück · Von dem Darleihensvertrage", "Zweyte Abtheilung"])
        self.assertEqual([k.name for k in theil.kinder[0].kinder], ["I. Begriffe", "II. Entstehung"])


    def test_artikel_ueberschrift_gehoert_zu_den_artikeln(self) -> None:
        """AlVG: „Artikel I“ (Typ `art`) vor dem ersten Abschnitt beginnt die Artikel; eine Anmerkung (Typ `art`) tut es nicht."""
        es = [self.eintrag("1", [["art", "Artikel I"]]), self.eintrag("2", []),
              self.eintrag("3", [["g1", "1. Abschnitt"], ["g2", "Anfang"]]), self.eintrag("4", [["art", "(Anm.: aus BGBl. 1/2000)"]]),
              self.eintrag("5", [["art", "I. Aus dem Charakter der Persönlichkeit."]])]
        w = gs.gliederung_bauen(es)
        self.assertEqual([(k.name, len(k.alle())) for k in w.kinder], [("Anhänge und Artikel", 2), ("1. Abschnitt · Anfang", 3)])
        self.assertEqual(w.zeilen, [])

    def test_zwischentitel_g1min_und_warnung(self) -> None:
        """UGB § 115: eine Überschrift ohne Gliederungswort im Zweiten Titel mit Typ `g1min` ist ein Gliederungspunkt darunter; als `g1` landet
        sie auf der obersten Ebene (die Zahlen der Einheiten darüber werden zu klein), und `gesetze_gliederung.warnungen` meldet das."""
        def baum(typ: str) -> gs.Knoten:
            return gs.gliederung_bauen([self.eintrag("1", [["g1", "Zweiter Titel"], ["g2", "Rechte"]]), self.eintrag("2", []),
                                        self.eintrag("3", [[typ, "Geschäftsführung durch mehrere;"]]), self.eintrag("4", []),
                                        self.eintrag("5", [["g1", "Dritter Titel"]]), self.eintrag("6", [])])
        gut, schlecht = baum("g1min"), baum("g1")
        self.assertEqual([(k.name, len(k.alle())) for k in gut.kinder], [("Zweiter Titel · Rechte", 4), ("Dritter Titel", 2)])
        self.assertEqual([k.name for k in gut.kinder[0].kinder], ["Geschäftsführung durch mehrere;"])
        self.assertEqual(gut.verrutscht, [])
        self.assertEqual([k.name for k in schlecht.kinder], ["Zweiter Titel · Rechte", "Geschäftsführung durch mehrere;"])
        self.assertEqual([k.name for k in schlecht.kinder[1].kinder], ["Dritter Titel"])   # und die folgenden Titel hängen darunter
        self.assertEqual(schlecht.verrutscht, [("3", "Geschäftsführung durch mehrere;")])
        # die echte Datei: UGB ohne Warnung; mit dem Typ `g1` wie im RIS meldet die Prüfung den Fall
        self.assertEqual(gg.warnungen("UGB"), [])

        def zurueck(w: Path) -> None:
            f = w / "site" / "gesetze" / "UGB.json"
            t = f.read_text(encoding="utf-8")
            self.assertEqual(t.count('[["g1min","Geschäftsführung durch mehrere Gesellschafter;"]]'), 1)
            f.write_text(t.replace('[["g1min","Geschäftsführung durch mehrere', '[["g1","Geschäftsführung durch mehrere'), encoding="utf-8")
        w = kopie_mit(zurueck)
        try:
            meldungen = gg.warnungen("UGB", w / "site" / "gesetze")
        finally:
            shutil.rmtree(w)
        self.assertEqual(len(meldungen), 1)
        self.assertIn("§ 115", meldungen[0])


def kuenftig(n: dict, nors: set[str], stand_datum: str) -> bool:
    """Nur eine angekündigte künftige Fassung darf in der geltenden Gliederung fehlen: ohne Hash, und entweder gilt sie erst nach dem Stand
    der Gliederung (`gilt_ab`), oder sie nennt unter `bekannt` die heutige Fassung, die in der Gliederung steht."""
    if n.get("hash"):
        return False
    return (n.get("gilt_ab") or "") > stand_datum or bool(set(n.get("bekannt", [])) & nors)


class TestSeiten(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cls.tabelle, cls.seiten, cls.zahlen = bau()
        cls.stand = stand_laden()

    def bund(self) -> list[dict]:
        return [z for z in self.zahlen["detail"] if not z["land"]]

    def seiten_von(self, kurz: str, land: str | None = None) -> list[dict]:
        """Die Seiten mit den Tabellen eines Gesetzes: die Unterseiten, bei einem kleinen Gesetz (`## Bestimmungen`) dessen eigene Seite
        bis zur Tabelle „Im Modell, aber nicht in der geltenden Fassung“."""
        slg = gs.gesetz_seitenname(kurz, land)
        aus = [s for s in self.seiten if s["rel_url"].startswith(f"gesetze/{slg}/")]
        haupt = next(s for s in self.seiten if s["rel_url"] == f"gesetze/{slg}.html")
        if "\n## Bestimmungen\n" in haupt["md"]:
            aus.append({**haupt, "md": haupt["md"].split("\n## Im Modell, aber nicht")[0]})
        return aus

    def test_kleine_gesetze_ohne_unterseiten(self) -> None:
        """Haralds Vorgabe: Ein Gesetz mit höchstens 60 Bestimmungen hat keine Unterseiten und keine Gliederung, die Tabelle aller
        Bestimmungen steht auf seiner Seite (`tabelle` in den Daten für Astro), es sei denn, die Tabelle überschritte die Seitengrenze.
        Jedes größere Gesetz hat Gliederung und Unterseiten. (Die Zahl 60 steht hier bewusst noch einmal, nicht aus dem Code.)"""
        kleine = 0
        for z in self.zahlen["detail"]:
            slg = gs.gesetz_seitenname(z["kurz"], z["land"])
            haupt = next(s["md"] for s in self.seiten if s["rel_url"] == f"gesetze/{slg}.html")
            eintraege = gg.laden(z["kurz"], land=z["land"])["eintraege"]
            n = len(eintraege)
            zeilen_byte = sum(gs.kosten(d, z["stand_map"]) for d in eintraege)
            subs = [s for s in self.seiten if s["rel_url"].startswith(f"gesetze/{slg}/")]
            if n <= 60 and zeilen_byte <= gs.SEITEN_GRENZE:
                kleine += 1
                self.assertNotIn("\n## Gliederung\n", haupt, z["kurz"])
                self.assertIn("\n## Bestimmungen\n", haupt, z["kurz"])
                self.assertEqual(subs, [], z["kurz"])
                self.assertEqual(z["daten"]["einheiten"], [], z["kurz"])
                zeilen = [r for r in z["daten"]["tabelle"] if r["art"] == "zeile"]
                self.assertEqual(len(zeilen), n, z["kurz"])
                self.assertEqual(z["seiten"], 1, z["kurz"])
            else:   # mehr als 60 Bestimmungen (oder eine Tabelle über der Seitengrenze): Gliederung und Unterseiten
                self.assertIn("\n## Gliederung\n", haupt, z["kurz"])
                self.assertNotIn("tabelle", z["daten"], z["kurz"])
                self.assertTrue(subs and z["daten"]["einheiten"], z["kurz"])
        self.assertTrue(kleine, "kein kleines Gesetz in der Liste")
        for kurz, bestimmungen in (("UStG 1994", 44), ("PStG-DV 2013", None)):   # Fälle der Durchsicht: UStG ist klein, PStG-DV (81) nicht
            z = next(z for z in self.bund() if z["kurz"] == kurz)
            if bestimmungen is not None:
                self.assertEqual(z["gesamt"], bestimmungen)
                self.assertEqual(z["seiten"], 1, kurz)
            else:
                self.assertGreater(z["gesamt"], 60)
                self.assertGreater(z["seiten"], 1, kurz)

    def test_gesetze_kennen(self) -> None:
        """Der Ordner `AustrianLawLean/MSchG` (Mutterschutz) und `SMG` finden ihr Gesetz, obwohl MSchG 1970/1979 und SMG/SMG 1988 gleich
        schließen; ein mehrdeutiger Ordner ohne Hinweis in `stand/` ist ein Fehler."""
        import rechtsprechung_seite as rs
        k = rs.gesetze_kennen(ROOT)
        self.assertEqual(k["MSchG"]["kurz"], "MSchG 1979")
        self.assertEqual(k["MSchG"]["seite"], "gesetze/mschg-1979.html")
        self.assertEqual(k["SMG"]["kurz"], "SMG")
        self.assertEqual(k["UStG"]["kurz"], "UStG 1994")
        self.assertEqual(k["EStG"]["kurz"], "EStG 1988")
        w = Path(tempfile.mkdtemp(prefix="gesetze-kennen-"))
        try:
            (w / "site" / "gesetze").mkdir(parents=True)
            (w / "AustrianLawLean" / "XYG").mkdir(parents=True)
            (w / "site" / "gesetze" / "liste.json").write_text(json.dumps({"gesetze": [
                {"kurz": "XYG 1970", "gesetzesnummer": "10000001", "titel": "A"},
                {"kurz": "XYG 1979", "gesetzesnummer": "10000002", "titel": "B"}]}), encoding="utf-8")
            (w / "stand.json").write_text(json.dumps({"normen": [], "gesetze": []}), encoding="utf-8")
            with self.assertRaises(ValueError):
                rs.gesetze_kennen(w)
        finally:
            shutil.rmtree(w, ignore_errors=True)

    def test_zahlen_wie_stand_json(self) -> None:
        """Unabhängig nachgezählt: erfasst = Norm in stand.json mit Modulen und mit Hash (nicht dem des leeren Textes) oder mit dem Vermerk
        `ohne_normtext`, deren Dokumentnummer in der Liste steht."""
        leer = "sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
        for z in self.zahlen["detail"]:
            daten = gg.laden(z["kurz"], land=z["land"])
            nors = {e["nor"] for e in daten["eintraege"]}
            erfasst = {n["dokumentnummer"] for n in self.stand["normen"]
                       if n["gesetzesnummer"] == z["gesetzesnummer"] and n.get("land") == z["land"]
                       and n.get("dateien") and ((n.get("hash") and n["hash"] != leer) or n.get("ohne_normtext"))
                       and n["dokumentnummer"] in nors}
            self.assertEqual(z["erfasst"], len(erfasst), z["kurz"])
            self.assertEqual(z["gesamt"], len(daten["eintraege"]), z["kurz"])
            self.assertLessEqual(z["erfasst"], z["gesamt"])

    def test_jede_norm_auf_einer_seite(self) -> None:
        """Jeder Paragraph der Datei steht auf genau einer Seite des Gesetzes, jede Norm aus stand.json auf mindestens einer."""
        for z in self.zahlen["detail"]:
            daten = gg.laden(z["kurz"], land=z["land"])
            auf_seiten: list[str] = []
            for s in self.seiten_von(z["kurz"], z["land"]):
                auf_seiten += NOR_LINK.findall(s["md"])
            self.assertEqual(sorted(auf_seiten), sorted(e["nor"] for e in daten["eintraege"]),
                             f"{z['kurz']}: Tabellen und Datei stimmen nicht überein")
            haupt = next(s for s in self.seiten if s["rel_url"] == z["rel_url"])
            gezeigt = set(auf_seiten) | set(NOR_LINK.findall(haupt["md"]))
            nors = {e["nor"] for e in daten["eintraege"]}
            for n in self.stand["normen"]:
                if n["gesetzesnummer"] == z["gesetzesnummer"] and n.get("land") == z["land"]:
                    self.assertIn(n["dokumentnummer"], gezeigt, f"{z['kurz']} {n['nummer']} fehlt auf den Seiten")
                    if n["dokumentnummer"] not in nors:  # nur aufgehobene Normen und angekündigte künftige Fassungen (`kuenftig`) dürfen in der geltenden Fassung fehlen
                        self.assertTrue(n.get("ausser_kraft") or kuenftig(n, nors, daten["stand"]), f"{z['kurz']} {n['nummer']}: Dokumentnummer {n['dokumentnummer']} "
                                        "steht nicht in site/gesetze/*.json (Liste veraltet? `tools/gesetze_gliederung.py abholen`)")

    def test_io_hat_elf_teile(self) -> None:
        """IO: Die Paragraphenüberschriften, die das RIS als `g1` führt, sind `g1min`; sonst zerfällt die Gliederung in Einzelparagraphen und von
        „Zweiter Teil“ bis „Elfter Teil“ steht nichts auf der Seite."""
        self.assertEqual(gg.warnungen("IO"), [])
        haupt = next(s for s in self.seiten if s["rel_url"] == "gesetze/io.html")
        for teil in ("Erster", "Zweiter", "Dritter", "Vierter", "Fünfter", "Sechster", "Siebenter", "Achter", "Neunter", "Zehnter", "Elfter"):
            self.assertIn(f"{teil} Teil", haupt["md"], f"IO: {teil} Teil fehlt auf gesetze/io.html")
        wurzel = gs.gliederung_bauen(gg.laden("IO")["eintraege"])
        self.assertEqual(wurzel.verrutscht, [])
        self.assertEqual(len([k for k in wurzel.kinder if k.label.endswith(" Teil")]), 11)

    def test_abholen_behaelt_g1min(self) -> None:
        """Eine neue Abholung überschreibt die Datei; von Hand gesetzte `g1min` bleiben, wo die Überschrift gleich ist."""
        gesetzt = gg.von_hand_gesetzt(ROOT / "site" / "gesetze" / "IO.json")
        self.assertIn(("NOR40236873", "Beginn der Wirkung, Insolvenzmasse"), gesetzt)   # IO § 2
        self.assertEqual(gg.von_hand_gesetzt(ROOT / "site" / "gesetze" / "gibt-es-nicht.json"), set())

    def test_status_in_den_tabellen(self) -> None:
        """Grüne und grün umrandete Punkte zusammen sind so viele wie „erfasst“ (plus die Zeilen, die außer Kraft sind, keinen Hash tragen und
        deshalb trotz umrandetem Punkt nicht zählen), alle Zeilen (mit „nicht erfasst“ ohne Punkt) so viele wie im RIS."""
        for z in self.zahlen["detail"]:
            md = "".join(s["md"] for s in self.seiten_von(z["kurz"], z["land"]))
            ja, nf = md.count('<td class="st ja"'), md.count('<td class="st nf"')
            unklar = md.count('<td class="st unklar"')
            nein = md.count('<td class="st"><span class="sr">nicht erfasst</span></td>')
            nicht_gezaehlt = 0
            for d in gg.laden(z["kurz"], land=z["land"])["eintraege"]:
                n = z["stand_map"].get(d["nor"], {})
                if n.get("status") == "nf" and not n.get("ohne_normtext") and not gs.hat_hash(n):
                    self.assertTrue(n.get("ausser_kraft"), f'{z["kurz"]} {d["nr"]}: umrandet ohne Hash, aber nicht aufgehoben')
                    nicht_gezaehlt += 1
            self.assertEqual(ja + nf - nicht_gezaehlt, z["erfasst"], z["kurz"])
            self.assertEqual(ja + nf + unklar + nein, z["gesamt"], z["kurz"])
            self.assertNotIn('<td class="ja">', md)
            for seite in self.seiten_von(z["kurz"], z["land"]):   # Legende über jeder Tabelle, alle Zustände benannt, mit Link auf „Wie gezählt wird“
                self.assertEqual(seite["md"].count('<p class="legende">'), 1, seite["rel_url"])
                for text in ("</span> erfasst · ", "erfasst, nicht formalisiert", "</span> unklar", "kein Punkt: nicht erfasst",
                             'href="gesetze.html#wie-gezahlt-wird"'):
                    self.assertIn(text, seite["md"], seite["rel_url"])

    def test_aufgehobene_zaehlen_nicht_mit_aber_behalten_den_punkt(self) -> None:
        """Entscheidung zu „erfasst“: `ohne_normtext` mit Modul zählt als erfasst; eine aufgehobene Bestimmung steht nicht in der geltenden
        Fassung (nicht in y), bekommt aber in der Tabelle „Im Modell, aber nicht in der geltenden Fassung“ weiter den umrandeten Punkt."""
        zitiert = {"dateien": ["AustrianLawLean/X.lean"]}
        self.assertTrue(gs.erfasst_ist({**zitiert, "hash": "sha256:00"}))
        self.assertTrue(gs.erfasst_ist({**zitiert, "ohne_normtext": "2026-12-17"}))
        self.assertFalse(gs.erfasst_ist({**zitiert, "ausser_kraft": "2020-01-01"}))
        self.assertFalse(gs.erfasst_ist({"hash": "sha256:00", "dateien": []}))
        self.assertFalse(gs.erfasst_ist({"ohne_normtext": "2026-12-17"}))
        ugb = next(z for z in self.zahlen["detail"] if z["kurz"] == "UGB")
        ont = [d for d in gg.laden("UGB")["eintraege"] if ugb["stand_map"].get(d["nor"], {}).get("ohne_normtext")]
        self.assertTrue(ont, "UGB: kein Eintrag mit ohne_normtext mehr, Test anpassen")
        for d in ont:
            self.assertEqual(ugb["stand_map"][d["nor"]]["status"], "nf", d["nr"])
        alvg = next(s["md"] for s in self.seiten if s["rel_url"] == "gesetze/alvg.html")
        tabelle = alvg.split("## Im Modell, aber nicht in der geltenden Fassung")[1]
        self.assertIn('<td class="st nf"', tabelle)
        self.assertIn("auch wenn der Punkt „erfasst“ sagt", tabelle)

    def test_leerer_hash_ist_kein_hash(self) -> None:
        leer = gs.LEERER_HASH
        self.assertEqual(leer, "sha256:e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855")
        zitiert = {"dateien": ["AustrianLawLean/X.lean"], "hash": leer}
        self.assertFalse(gs.erfasst_ist(zitiert))
        d = {"nr": "§ 3", "nor": "NOR1"}
        self.assertEqual(gs.status_von(d, zitiert, "1", {}), "unklar")                         # grau, nicht grün
        self.assertEqual(gs.status_von(d, {**zitiert, "ausser_kraft": "1979-09-30"}, "1", {}), "nf")   # aufgehoben: Ring, zählt nicht mit
        self.assertEqual(gs.status_von(d, {**zitiert, "hash": "sha256:00"}, "1", {}), "ja")

    def test_formalisiert_wie_in_den_modulen(self) -> None:
        """Unabhängig aus dem Quelltext: Jeder Paragraph, den ein Modul mit `@key <Gesetzesnummer>/p…` nennt und der erfasst ist, trägt
        den „formalisiert“-Zustand; ein erfasster Paragraph ohne irgendein Tag ist trotzdem grün (erfasst), nie grau."""
        # Aus dem Quelltext der Module, ohne `tools/stellen.py` (nur die Gesetzesnummer der Kurzform kommt aus dem Modulkopf): je Tag die
        # Schlüssel „<Gesetzesnummer>/p12“ oder kurz „p12/abs1“, auch mit „@NOR…“; bei `@nicht-modelliert` steht der Grund hinter dem „:“
        mit_key: set[tuple[str, str]] = set()
        mit_nm: set[tuple[str, str]] = set()
        for datei in (ROOT / "AustrianLawLean").rglob("*.lean"):
            text = datei.read_text(encoding="utf-8")
            gnr = stellen.gesetzesnummern_im_kopf(text)
            for m in re.finditer(r"@(key|nicht-modelliert)[ \t]+([^\n]*)", text):
                art, rest = m.groups()
                for tok in re.split(r"[,\s]+", rest.partition(":")[0] if art == "nicht-modelliert" else rest):
                    k = re.fullmatch(r"(?:(\d{8})/)?(p\d+[a-z]*)(?:@NOR\d+)?(?:/\S*)?", tok)
                    g = k and (k.group(1) or (gnr[0] if len(gnr) == 1 else None))
                    if g:
                        (mit_key if art == "key" else mit_nm).add((g, k.group(2)))
        irgendwo = mit_key | mit_nm
        gesehen = 0
        nf_gesehen = 0
        for z in self.bund():   # Landesrecht: `test_land_tags_nur_aus_zitierenden_modulen`
            daten = gg.laden(z["kurz"])
            for d in daten["eintraege"]:
                norm = z["stand_map"].get(d["nor"])
                if norm is None or not gs.erfasst_ist(norm) or not d["nr"].startswith("§ "):
                    continue
                pid = "p" + d["nr"][2:].replace(" ", "").lower()
                if (z["gesetzesnummer"], pid) in mit_key:
                    self.assertEqual(norm["status"], "formal", f'{z["kurz"]} {d["nr"]}')
                    gesehen += 1
                elif (z["gesetzesnummer"], pid) not in irgendwo and not norm.get("ausser_kraft") and not norm.get("ohne_normtext"):
                    self.assertIn(norm["status"], ("ja", "formal"), f'{z["kurz"]} {d["nr"]}')   # nie „nf“ ohne ein Tag
                if norm["status"] == "nf" and not norm.get("ausser_kraft") and not norm.get("ohne_normtext"):
                    # Gegenrichtung: „nf“ nur mit mindestens einem @nicht-modelliert und ohne @key
                    self.assertIn((z["gesetzesnummer"], pid), mit_nm, f'{z["kurz"]} {d["nr"]}: „nf“ ohne @nicht-modelliert')
                    self.assertNotIn((z["gesetzesnummer"], pid), mit_key, f'{z["kurz"]} {d["nr"]}: „nf“ trotz @key')
                    nf_gesehen += 1
        self.assertGreater(gesehen, 100, "kaum formalisierte Paragraphen gefunden: Muster der Tags prüfen")
        self.assertGreater(nf_gesehen, 5, "kaum „nf“-Paragraphen gefunden: Muster der Tags prüfen")

    def test_status_von(self) -> None:
        """Die Entscheidung des Punkts, Fall für Fall (Index: (Gesetzesnummer, Kennung, Dokumentnummer) -> [@key, @nicht-modelliert])."""
        d = {"nr": "§ 12", "nor": "NOR1"}
        voll = {"hash": "sha256:00", "dateien": ["AustrianLawLean/X.lean"]}
        idx = {("1", "p12", None): [0, 1], ("1", "p13", None): [2, 1], ("1", "p14", "NOR9"): [1, 0]}
        status = lambda eintrag, norm: gs.status_von(eintrag, norm, "1", idx)   # noqa: E731
        zitiert = {"dateien": ["AustrianLawLean/X.lean"]}
        self.assertEqual(status(d, None), "nein")
        self.assertEqual(status(d, {"dateien": []}), "nein")
        self.assertEqual(status(d, zitiert), "unklar")                                        # kein Hash, nichts bekannt
        self.assertEqual(status(d, {**zitiert, "bekannt": ["NOR7"]}), "kuenftig")             # kein Hash, künftige Fassung angekündigt
        self.assertEqual(status(d, {**zitiert, "gilt_ab": "2999-01-01"}), "kuenftig")         # noch nicht in Kraft: keine geltende Fassung
        self.assertEqual(status({"nr": "Anl. 1", "nor": "NOR5"}, zitiert), "unklar")          # Anlage ohne Hash: grau
        self.assertEqual(status({"nr": "Anl. 1", "nor": "NOR5"}, voll), "ja")                 # Anlage mit Hash und ohne Tag: erfasst
        self.assertEqual(status(d, {**zitiert, "ohne_normtext": True}), "nf")                 # kein Hash, aber bewusst ohne Normtext
        self.assertEqual(status(d, {**zitiert, "ausser_kraft": "2020-01-01"}), "nf")
        self.assertEqual(status(d, voll), "nf")                                               # alle Stellen @nicht-modelliert
        self.assertEqual(status({"nr": "§ 13", "nor": "NOR2"}, voll), "formal")              # @key schlägt @nicht-modelliert
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, voll), "ja")                  # kein Tag: erfasst, nicht „unklar“
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, {**voll, "ausser_kraft": "2020-01-01"}), "nf")
        self.assertEqual(status({"nr": "§ 99", "nor": "NOR3"}, {**voll, "ohne_normtext": True}), "nf")
        self.assertEqual(status({"nr": "§ 14", "nor": "NOR9"}, voll), "formal")              # Schlüssel mit Dokumentnummer
        self.assertEqual(status({"nr": "§ 14", "nor": "NOR8"}, voll), "ja")                  # eine andere Bestimmung gleicher Nummer
        self.assertEqual(gs.status_von({"nr": "§ 12", "nor": "NOR1"}, voll, "2", idx), "ja")   # anderes Gesetz: keine Tags
        # nur_nor: Tags ohne eigene Dokumentnummer zählen nicht
        self.assertEqual(gs.status_von({"nr": "§ 12", "nor": "NOR1"}, voll, "1", idx, nur_nor=True), "ja")
        self.assertEqual(gs.status_von({"nr": "§ 14", "nor": "NOR9"}, voll, "1", idx, nur_nor=True), "formal")

    def test_status_punkt_hat_textalternative(self) -> None:
        for status in ("formal", "ja", "nf", "unklar", "kuenftig"):
            html = gs.punkt_html(status)
            self.assertIn(f'<span class="sr">{gs.STATUS_KURZ[status]}</span>', html)         # versteckter Text für Screenreader und Filter
            self.assertRegex(html, r'^<td class="st (ja|nf|unklar)"')                         # der Punkt kommt aus der Klasse
            self.assertEqual(" title=" in html, bool(gs.STATUS_TITEL[status]), status)        # Tooltip nur, wo er etwas erklärt
        self.assertIn("künftige Fassung angekündigt", gs.STATUS_TITEL["kuenftig"])
        self.assertEqual(gs.STATUS_KURZ["formal"], "erfasst, formalisiert")                   # „erfasst“ kommt vor, damit Filter und Suche es finden
        self.assertEqual(gs.STATUS_TITEL["formal"], "mindestens eine Stelle formalisiert")   # mehr als der Text der Zelle sagt
        self.assertIn('title="unklar: kein Hash des Normtexts gespeichert"', gs.punkt_html("unklar"))   # Anlage ohne Hash
        self.assertEqual(gs.punkt_html("nein"), '<td class="st"><span class="sr">nicht erfasst</span></td>')   # kein Punkt, Text bleibt

    def test_status_wie_in_astro(self) -> None:
        """Die Tabellen der Zustände stehen zweimal: in Python (`tools/gesetze_seite.py`, die Tests laufen dagegen) und in Astro
        (`web/src/components/StatusPunkt.astro`, `StatusLegende.astro`; das wird veröffentlicht). Sie müssen übereinstimmen."""
        punkt = (ROOT / "web" / "src" / "components" / "StatusPunkt.astro").read_text(encoding="utf-8")
        for name, tabelle in (("kurz", gs.STATUS_KURZ), ("titel", gs.STATUS_TITEL), ("klasse", gs.STATUS_KLASSE)):
            m = re.search(rf"const {name} = \{{(.*?)\}}\[status\]", punkt, re.S)
            self.assertIsNotNone(m, name)
            paare = dict(re.findall(r"(\w+):\s*'((?:[^'\\]|\\.)*)'", m.group(1)))
            self.assertEqual(paare, tabelle, f"StatusPunkt.astro: {name}")
        self.assertEqual(re.search(r"status: '([^}]*)' }", punkt).group(1).split("' | '"), list(gs.STATUS_KURZ))
        legende = (ROOT / "web" / "src" / "components" / "StatusLegende.astro").read_text(encoding="utf-8").split("---\n", 2)[2].strip()
        gleich = lambda t: re.sub(r'href=(\{[^}]*\}|"[^"]*")', "href=", t)   # noqa: E731  (der Link wird in Astro mit `ziel()` gebildet)
        self.assertEqual(gleich(legende), gleich(gs.legende_html()))

    def test_nachfolger_nur_aus_sicheren_daten(self) -> None:
        """Link auf den Nachfolger nur, wo `stand/` es sagt: überholte Dokumentnummer unter `historisch` eines Eintrags, oder
        `ausser_kraft` mit genau einem `bekannt`, das eine Zeile der geltenden Fassung ist."""
        zeilen = {"NOR2": {}, "NOR3": {}, "NOR5": {}}
        normen = [{"dokumentnummer": "NOR1", "ausser_kraft": "2013-01-31", "bekannt": ["NOR2"]},    # Fall § 184
                  {"dokumentnummer": "NOR4"},
                  {"dokumentnummer": "NOR3", "historisch": ["NOR4", "NOR0"]},                      # NOR4 ist die ältere Fassung von NOR3; NOR0 hat keinen Eintrag
                  {"dokumentnummer": "NOR6", "ausser_kraft": "2000-01-01", "bekannt": ["NOR7"]},   # NOR7 ist keine Zeile: nichts raten
                  {"dokumentnummer": "NOR8", "bekannt": ["NOR5"]},                                  # ohne ausser_kraft: Richtung unklar
                  {"dokumentnummer": "NOR9", "ausser_kraft": "2000-01-01", "bekannt": ["NOR2", "NOR5"]}]   # zwei Kandidaten
        self.assertEqual(gs.nachfolger_zuordnen(normen, zeilen), {"NOR1": "NOR2", "NOR4": "NOR3"})

    def test_notiz_kurz(self) -> None:
        """Die Spalte „Hinweis“ wiederholt nichts, was `hinweis_text` schon sagt, und schneidet nicht mitten im Wort ab."""
        self.assertEqual(gs.notiz_kurz({"ausser_kraft": "2025-03-31", "notiz": "außer Kraft seit 1.4.2025 " * 10}), "")
        self.assertEqual(gs.notiz_kurz({"notiz": "aufgehoben; RIS-Vermerk „Aufgehoben durch Art. 1“, ohne Normtext"}), "")
        self.assertEqual(gs.notiz_kurz({"notiz": "Kurz."}), "Kurz.")
        lang = {"notiz": "Erster Satz über BGBl. I Nr. 15/2013 steht hier. " + "Zweiter Satz mit vielen Wörtern und Zahlen " * 6}
        self.assertEqual(gs.notiz_kurz(lang), "Erster Satz über BGBl. I Nr. 15/2013 steht hier.")
        ohne_punkt = gs.notiz_kurz({"notiz": "wort " * 60})
        self.assertTrue(ohne_punkt.endswith(" …") and len(ohne_punkt) <= 142 and "wor …" not in ohne_punkt, ohne_punkt)

    def test_hinweis_text(self) -> None:
        self.assertEqual(gs.hinweis_text({"notiz": "aufgehoben; RIS-Vermerk „Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940“, ohne Normtext"}),
                         "RIS-Vermerk: Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940")
        self.assertEqual(gs.hinweis_text({"ausser_kraft": "2013-01-31", "notiz": "Normgeschichte"}), "Fassung gilt bis 31. 1. 2013")
        self.assertIsNone(gs.hinweis_text({"notiz": "Abs 1 zitiert"}))

    def seite_der_kopie(self, aenderung) -> list[dict]:
        w = kopie_mit(aenderung)
        try:
            return bau_gesetz("ABGB", w)[0]
        finally:
            shutil.rmtree(w)

    def pruefe_184(self, seiten: list[dict]) -> None:
        """Die aufgehobene Widerrufsregel (§ 184 bis 2013) verlinkt auf die Zeile der geltenden Fassung (Pflegeeltern), die ihren Anker trägt."""
        haupt = next(s["md"] for s in seiten if s["rel_url"] == "gesetze/abgb.html")
        m = re.search(r'heute: <a href="(gesetze/abgb/[a-z0-9-]+\.html)#(NOR\d{8})">§ 184', haupt)
        self.assertIsNotNone(m, "kein Link vom aufgehobenen § 184 auf die geltende Fassung")
        self.assertEqual(m.group(2), NEU)
        seite = next(s["md"] for s in seiten if s["rel_url"] == m.group(1))
        self.assertIn(f'<tr id="{NEU}">', seite)
        self.assertIn("Fassung gilt bis 31. 1. 2013", haupt)
        self.assertEqual(sum(s["md"].count(' id="NOR') for s in seiten if s["rel_url"].startswith("gesetze/abgb/")), 1)

    def test_aufgehobene_mit_hinweis_und_link(self) -> None:
        """Weg (2): ABGB § 184 wie vor dem Commit ef9e751a (Widerrufsregel bis 2013 aufgehoben, die heutige Fassung nur unter `bekannt`,
        ohne eigenen Eintrag) verlinkt auf die Zeile der geltenden Fassung; UGB § 474 zeigt den Vermerk des RIS. Der Fall steht nicht
        mehr in `stand/` und wird darum in einer Arbeitskopie nachgestellt."""
        self.pruefe_184(self.seite_der_kopie(abgb_184_wie_vor_ef9e751a))
        ugb = "".join(s["md"] for s in self.seiten_von("UGB"))
        self.assertIn("RIS-Vermerk: Aufgehoben durch Art. 1 Z 2, dRGBl. I S 1609/1940", ugb)

    def test_aufgehobene_nachfolger_ueber_historisch(self) -> None:
        """Weg (1): die überholte Dokumentnummer hat einen eigenen Eintrag und steht unter `historisch` der heutigen Fassung; der Link
        geht auf deren Zeile (auf Seitenebene, nicht nur im Einheitentest von `nachfolger_zuordnen`)."""
        self.pruefe_184(self.seite_der_kopie(abgb_184_mit_eigenem_alten_eintrag))

    def test_geltende_fassung_ohne_alten_eintrag_hat_keinen_hinweis(self) -> None:
        """Wie heute in `stand/`: § 184 ist die geltende Fassung; es gibt keine überholte Zeile und keinen „heute:“-Link."""
        haupt = next(s["md"] for s in self.seiten if s["rel_url"] == "gesetze/abgb.html")
        self.assertNotIn("heute: <a", haupt)
        self.assertEqual(sum(s["md"].count(' id="NOR') for s in self.seiten if s["rel_url"].startswith("gesetze/abgb/")), 0)

    def test_module_zelle_mit_links(self) -> None:
        """„Fälle: 1, 2 · Frage: 1“: jede Zahl verlinkt die Seite (Titel als `title`), ohne bekanntes Ziel die Übersicht."""
        ziele = {"AustrianLawLean/Faelle/A.lean": {"href": "faelle/a.html", "titel": "Fall 1.1: A"},
                 "AustrianLawLean/Faelle/B.lean": {"href": "faelle/b.html", "titel": "Fall 1.2: B"},
                 "AustrianLawLean/Fragen/F.lean": {"href": "fragen/f.html", "titel": "Fragen: F"}}
        daten = gs.module_daten(["AustrianLawLean/ABGB/X.lean", "AustrianLawLean/Faelle/A.lean", "AustrianLawLean/Faelle/B.lean",
                                 "AustrianLawLean/Fragen/F.lean", "AustrianLawLean/Pruefungen/P.lean"], ziele)
        self.assertEqual([w["bez"] for w in daten["weitere"]], ["Fälle", "Frage", "Prüfung"])
        html = gs.modul_zelle(daten)
        self.assertIn('Fälle: <a href="faelle/a.html" title="Fall 1.1: A" aria-label="Fall 1.1: A">1</a>, '
                      '<a href="faelle/b.html" title="Fall 1.2: B" aria-label="Fall 1.2: B">2</a>', html)   # Screenreader lesen den Titel, nicht „1“
        self.assertIn('Frage: <a href="fragen/f.html" title="Fragen: F" aria-label="Fragen: F"', html)
        self.assertIn('Prüfung: <a href="pruefungen.html" title="P" aria-label="P"', html)   # ohne Ziel: die Übersicht
        self.assertNotIn("dazu 2", html)
        self.assertEqual(gs.modul_zelle(gs.module_daten(["AustrianLawLean/ABGB/X.lean"])), '<a href="docs/AustrianLawLean/ABGB/X.html">ABGB/X</a>')

    def test_module_zellen_der_seiten_haben_links(self) -> None:
        """Beim Bau mit Zielen: Kein „dazu 2 Fälle“ als bloßer Text mehr; jede Zahl ist ein Link mit Titel. Die Ziele kommen aus den Dateien
        unter `AustrianLawLean/Faelle/` (nicht aus einer festen Liste), die Seiten zitieren sie, soweit `stand/` sie nennt."""
        self.assertGreater(len(fall_ziele()), 5)
        md = "".join(s["md"] for s in self.seiten)
        self.assertNotIn("<small>dazu ", md)
        self.assertIn('<small class="dazu">', md)
        gefunden = re.findall(r'<a href="(faelle/[a-z0-9_]+\.html)" title="(Fall [^"]+)" aria-label="\2">\d+</a>', md)
        self.assertTrue(gefunden, "kein Link auf einen Fall in den Zellen „Lean-Module“")
        for href, titel in gefunden:
            self.assertEqual(href, f"faelle/{titel.removeprefix('Fall ').lower()}.html")

    def test_tabelle_aller_gesetze(self) -> None:
        stand = self.stand
        im_modell = {n["gesetzesnummer"] for n in stand["normen"] if not n.get("land")}
        liste = {z["nr"] for z in self.zahlen["alle"] if z["kreis"] == "Bund"}
        self.assertTrue(liste <= im_modell)
        for z in self.zahlen["detail"]:  # Gesetze mit Detailseite stehen mit denselben Zahlen und verlinkt in der Tabelle
            zeile = next(a for a in self.zahlen["alle"] if a["nr"] == z["gesetzesnummer"] and a["kreis"] == (z["land"] or "Bund"))
            self.assertEqual((zeile["x"], zeile["gesamt"], zeile["detail"]), (z["erfasst"], z["gesamt"], z["rel_url"]))
        self.assertFalse([s for s in self.seiten if s["rel_url"] == "gesetze/alle.html"], "die Übersicht steht auf gesetze.html")
        alle_seite = self.tabelle   # Einstieg auf gesetze.html: Sachgebiete und Gruppen
        sg_seiten = [s for s in self.seiten if s["rel_url"].startswith("gesetze/sachgebiet/")]
        self.assertGreaterEqual(len(sg_seiten), 9)
        for sg in self.zahlen["sachgebiete_daten"]:
            self.assertIn(f'href="{sg["pfad"]}"', alle_seite)
        sg_md = "".join(s["md"] for s in sg_seiten)
        self.assertEqual(sg_md.count("<tr><td>"), len(self.zahlen["alle"]))
        self.assertNotIn("Offenes Recht", self.tabelle + alle_seite + sg_md)
        self.assertNotIn("entry-card", self.tabelle)   # die Karten der hervorgehobenen Gesetze gibt es nicht mehr

    def test_kuerzel_fuehrt_auf_die_seite_des_gesetzes(self) -> None:
        """In jeder Gesetzestabelle (Sachgebietsseiten) führt das Kürzel in der ersten Spalte auf `gesetze/<kürzel>.html`, wo es eine gibt, sonst
        steht es ohne Link (nie ins RIS); das RIS-Gesetz steht als Link am Titel in der zweiten Spalte (Regel des Projektinhabers, 17. 12. 2026)."""
        sg_md = "".join(s["md"] for s in self.seiten if s["rel_url"].startswith("gesetze/sachgebiet/"))
        ris = 'href="https://www.ris.bka.gv.at/'
        je_link: dict[str, list[str]] = {}
        for r in sg_md.split("<tr>"):
            for link in set(re.findall(r'<a class="ris" href="([^"]*)">', r)):
                je_link.setdefault(link, []).append(r.split("</tr>")[0])
        for z in self.zahlen["alle"]:
            zeilen = je_link.get(gs.ris_gesetz(z), [])   # die Zeile dieses Gesetzes
            self.assertEqual(len(zeilen), 1, z["kurz"])
            zeile = zeilen[0]
            if z["detail"]:
                self.assertTrue(zeile.startswith(f'<td><a href="{z["detail"]}">{gs.e(z["kurz"])}</a></td>'), z["kurz"])
            else:
                self.assertTrue(zeile.startswith(f'<td>{gs.e(z["kurz"])}</td>'), z["kurz"])
            self.assertEqual(zeile.count(ris), 1, z["kurz"])   # nur der Titel führt ins RIS
            self.assertRegex(zeile, rf'</td><td><a class="ris" {ris}[^"]*">[^<]+</a></td>', z["kurz"])
            self.assertNotIn("<small>", zeile, z["kurz"])
        self.assertTrue(any(z["detail"] for z in self.zahlen["alle"]))

    def test_gesetze_html_ist_die_sachgebietsuebersicht(self) -> None:
        """Der Einstieg auf gesetze.html ist die Tabelle der Sachgebiete mit schmalem Fortschrittsbalken (`progress.fb`), keine Top-40-Tabelle
        mehr; jede Zeile führt auf die Sachgebietsseite, und keine Zeile hat einen Link ins RIS."""
        self.assertNotIn('<table class="gesetze"><thead><tr><th>Kürzel', self.tabelle)
        self.assertEqual(self.tabelle.count('<progress class="fb"'), len(self.zahlen["sachgebiete_daten"]))
        for sg in self.zahlen["sachgebiete_daten"]:
            self.assertIn(f'<td><a href="{sg["pfad"]}">', self.tabelle)
        md = (ROOT / "site" / "gesetze.md").read_text(encoding="utf-8")
        self.assertIn("<!-- GESETZE_TABELLE -->", md)
        self.assertNotIn("Top 40", md)

    def test_gliederung_mit_schmalem_balken(self) -> None:
        """Jede Zeile der Gliederung: Name links, Zahl und schmaler Fortschrittsbalken rechts, eingerückt über `--t`; keine dicken Balken."""
        for z in self.zahlen["detail"]:
            haupt = next(s["md"] for s in self.seiten if s["rel_url"] == z["rel_url"])
            if "\n## Bestimmungen\n" in haupt:   # kleines Gesetz: statt der Gliederung die Tabelle (`test_kleine_gesetze_ohne_unterseiten`)
                self.assertNotIn('<div class="gl"', haupt, z["kurz"])
                continue
            zeilen = re.findall(r'<div class="gl" style="--t:(\d+)">', haupt)
            self.assertTrue(zeilen, z["kurz"])
            self.assertEqual(len(zeilen), haupt.count('<progress class="fb"'), z["kurz"])
            self.assertEqual(len(zeilen), haupt.count('<span class="gw">'), z["kurz"])
            self.assertEqual(haupt.count('class="balken"'), 1, "nur der Balken im Kopf der Seite")

    def test_gliederung_summiert_sich_zur_gesamtzahl(self) -> None:
        """Die Zeilen der obersten Ebene (`--t:0`) ergeben zusammen die Zahl im Kopf der Seite (auch § 0 ist in einer Zeile mitgezählt)."""
        zeile = re.compile(r'<div class="gl" style="--t:0"><span class="gn">.*?</span><span class="gw">([\d ]+) von ([\d ]+) · ')
        for z in self.zahlen["detail"]:
            haupt = next(s["md"] for s in self.seiten if s["rel_url"] == z["rel_url"])
            if "\n## Bestimmungen\n" in haupt:   # kleines Gesetz: die Zeilen der Tabelle sind alle Bestimmungen
                tabelle = haupt.split("\n## Im Modell, aber nicht")[0]
                self.assertEqual(len(NOR_LINK.findall(tabelle)), z["gesamt"], z["kurz"])
                continue
            paare = [(int(x.replace("\u00a0", "").replace(" ", "")), int(y.replace("\u00a0", "").replace(" ", ""))) for x, y in zeile.findall(haupt)]
            self.assertTrue(paare, z["kurz"])
            self.assertEqual((sum(x for x, _ in paare), sum(y for _, y in paare)), (z["erfasst"], z["gesamt"]), z["kurz"])
            for tabelle in self.seiten_von(z["kurz"], z["land"]):   # und die Zahl der Einheit steht auf ihrer Seite wieder
                self.assertRegex(tabelle["md"], r"\d+ von \d+ Paragraphen erfasst", tabelle["rel_url"])

    def test_prozent_nie_100_bei_fehlenden(self) -> None:
        """„100 %“ steht nur, wenn nichts fehlt; sonst höchstens „99,9 %“ (abgerundet). Dasselbe tut `web/src/lib/zahlen.ts`."""
        self.assertEqual(gs.prozent(1380, 1380), "100\u00a0%")
        self.assertEqual(gs.prozent(1379, 1380), "99,9\u00a0%")
        self.assertEqual(gs.prozent(455, 456), "99,7\u00a0%")
        self.assertEqual(gs.prozent(186, 187), "99\u00a0%")
        self.assertEqual(gs.prozent(0, 5), "0\u00a0%")
        self.assertEqual(gs.prozent(5, 1000), "0,5\u00a0%")
        self.assertEqual(gs.prozent(999999, 1000000), "99,9\u00a0%")
        ts = (ROOT / "web" / "src" / "lib" / "zahlen.ts").read_text(encoding="utf-8")
        self.assertIn("if (x < y && rundeGerade(p) >= 100) return", ts)
        gesehen = 0
        for seite in self.seiten:   # auf den Seiten der Gesetze steht „(100 %)“ nur, wo nichts fehlt
            for x, y, p in re.findall(r"(\d[\d\u00a0 ]*) von (\d[\d\u00a0 ]*) (?:Paragraphen erfasst \(|· )(\d+[,\d]*)\u00a0%", seite["md"]):
                gesehen += 1
                if p == "100":
                    self.assertEqual(x, y, seite["rel_url"])
        self.assertGreater(gesehen, 100)

    def test_seitengroesse(self) -> None:
        for s in self.seiten:
            self.assertLess(len(s["md"].encode("utf-8")), MD_MAX, s["rel_url"])   # auch die Seiten der Sachgebiete (#1122)
        urls = [s["rel_url"] for s in self.seiten]
        self.assertEqual(len(set(urls)), len(urls), "Seitenname doppelt")

    def test_sachgebiet_zuordnen(self) -> None:
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]),
            ("justiz", "20", "Privatrecht allgemein", "20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"),
        )
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", ["83 Natur-, Umwelt- und Klimaschutz"]),
            ("gesundheit-umwelt", "83", "Natur-, Umwelt- und Klimaschutz", "83 Natur-, Umwelt- und Klimaschutz"),
        )
        # Landesrecht hat eigene Systematiken und wird nicht geraten
        self.assertEqual(
            gs.sachgebiet_zuordnen("Wien", ["10/10 Baurecht sowie Straßen- und Wegerecht"]),
            ("ohne-zuordnung", "Wien", "Wien", "10/10 Baurecht sowie Straßen- und Wegerecht"),
        )
        self.assertEqual(
            gs.sachgebiet_zuordnen("Bund", []),
            ("ohne-zuordnung", "Bund", "Bund", "ohne Index"),
        )

    def test_landesrecht_eine_seite_je_bundesland(self) -> None:
        sg = {s["id"]: s for s in self.zahlen["sachgebiete_daten"]}
        laender = {z["kreis"] for z in self.zahlen["alle"] if z["kreis"] != "Bund"}
        self.assertGreaterEqual(len(laender), 9)
        for land in laender:
            s = sg[gs.landesrecht_id(land)]
            self.assertEqual(s["name"], f"Landesrecht {land}")
            self.assertEqual(s["pfad"], f"gesetze/sachgebiet/{gs.landesrecht_id(land)}.html")
            self.assertEqual({z["kreis"] for g in s["gruppen"] for z in g["zeilen"]}, {land})
        self.assertEqual(gs.landesrecht_id("Oberösterreich"), "landesrecht-oberoesterreich")
        # in `ohne-zuordnung` bleiben nur Bundesnormen ohne Index (auch neue Gesetze, deren `indizes` noch fehlt)
        self.assertEqual({z["kreis"] for g in sg.get("ohne-zuordnung", {"gruppen": []})["gruppen"] for z in g["zeilen"]} - {"Bund"}, set())

    def test_namen_amtlich_und_ohne_raten(self) -> None:
        """Namen der Sachgebiete und Gruppen stammen aus dem Index des Bundesrechts (tools/ris_systematik.json), nichts ist geraten."""
        syst = gs.SYSTEMATIK
        self.assertTrue(syst["quelle"].startswith("https://www.ris.bka.gv.at/") and re.fullmatch(r"\d{4}-\d\d-\d\d", syst["abgerufen"]))
        self.assertEqual(sorted(syst["sachgebiete"]), [str(i) for i in range(1, 10)])
        # die Anzeige setzt nur die Schreibung um und ändert kein Wort
        for code, amtlich in {**syst["sachgebiete"], **syst["gruppen"]}.items():
            name = gs.anzeige_name(code, amtlich)
            self.assertEqual(name.upper(), amtlich.upper(), code)
            self.assertTrue(name[0].isupper() or not name[0].isalpha(), name)
        self.assertEqual([n for _, _, n in gs.SACHGEBIETE][1], "Zivil- und Strafrecht")
        self.assertEqual(gs.GRUPPEN_NAMEN["12"], "Internationale Angelegenheiten")
        self.assertEqual(gs.GRUPPEN_NAMEN["81"], "Wasserrecht, Wasserbauten")           # nicht das geratene „Wasserrecht“
        self.assertEqual(gs.GRUPPEN_NAMEN["64"], "Besonderes Dienst- und Besoldungsrecht")
        self.assertEqual(gs.GRUPPEN_NAMEN["22"], "Zivilprozess, außerstreitiges Verfahren")
        self.assertEqual(gs.GRUPPEN_NAMEN["71"], "Land- und forstwirtschaftliche Schulen")
        self.assertEqual(gs.GRUPPEN_NAMEN["90"], "Straßenverkehrsrecht, Kraftfahrrecht")
        self.assertEqual(gs.SACHGEBIET_BY_ZIFFER["9"][1], "Verkehr, Technik, Straßenbau, Wohnbau, Vergabewesen")
        self.assertEqual(gs.GRUPPEN_NAMEN["65"], "Pensionsrecht für Bundesbedienstete")
        self.assertEqual(gs.GRUPPEN_NAMEN["17"], "Vereinbarungen gemäß Art. 15a B-VG")
        # Gruppen, die im RIS nicht vorkommen, heißen „Gruppe XX“, nie etwas Geratenes
        self.assertEqual(gs.gruppe_name("28"), "Gruppe 28")   # im RIS „FREI“ (nicht vergeben)
        self.assertEqual(gs.gruppe_name("00"), "Gruppe 00")
        self.assertEqual(gs.sachgebiet_zuordnen("Bund", ["20/99 Neue Untergruppe"])[2], "Privatrecht allgemein")
        self.assertEqual(gs.sachgebiet_zuordnen("Bund", ["19/01 Staatsverträge"])[1:3], ("19", "Völkerrechtliche Verträge"))

    def test_jeder_code_im_stand_hat_einen_namen(self) -> None:
        """Jeder in stand/ vorkommende Bundes-Code hat einen amtlichen Namen oder fällt sauber auf „Gruppe XX“ zurück."""
        import stand_daten
        gesehen = 0
        for (land, nr), idx in stand_daten.indizes(ROOT).items():
            for i in idx or []:
                sid, gcode, gname, _ = gs.sachgebiet_zuordnen("Bund" if land is None else land, [i])
                if land is not None or not re.match(r"^[1-9]\d(?:/\d{2})?\s", i):
                    self.assertEqual(sid, "ohne-zuordnung", i)
                    continue
                gesehen += 1
                self.assertNotEqual(sid, "ohne-zuordnung", i)
                self.assertTrue(gname == gs.GRUPPEN_NAMEN.get(gcode) or gname == f"Gruppe {gcode}", (i, gname))
                self.assertFalse(gname.isupper(), (i, gname))
        self.assertGreater(gesehen, 100)


class TestLand(unittest.TestCase):
    """Landesgesetze: Schlüssel (Land, Gesetzesnummer), Seitennamen `<land>-<kürzel>`, Dateien unter `site/gesetze/land/<land>/`."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.liste = gg.land_liste()
        _, cls.seiten, cls.zahlen = bau()

    def test_namen_und_schluessel(self) -> None:
        self.assertEqual(gg.land_liste_fehler(self.liste, gg.gesetze_liste()), [])
        namen = [gg.land_seitenname(g["land"], g["kurz"]) for g in self.liste]
        self.assertEqual(len(set(namen)), len(namen))
        self.assertEqual(len({(g["land"], g["gesetzesnummer"]) for g in self.liste}), len(self.liste))
        for g in self.liste:
            self.assertRegex(gg.land_seitenname(g["land"], g["kurz"]), r"^[a-z0-9]+(-[a-z0-9]+)*$")
            self.assertEqual(gg.pruefe(g["kurz"], land=g["land"]), [], (g["land"], g["kurz"]))
        self.assertEqual(gg.land_seitenname("Niederösterreich", "NÖ LandschaftsabgabeG 2007"), "niederoesterreich-noe-landschaftsabgabeg-2007")
        self.assertEqual(gg.datei_pfad("K-CPG", ROOT, "Kärnten"), ROOT / "land" / "kaernten" / "k-cpg.json")

    def test_fehler_bei_doppelten_namen_und_schluesseln(self) -> None:
        a = {"land": "Wien", "kurz": "X-G", "gesetzesnummer": "20000001", "titel": "A"}
        self.assertEqual(gg.land_liste_fehler([a, {**a, "land": "Tirol"}], []), [])            # gleiche Nummer, zwei Länder: in Ordnung
        self.assertTrue(gg.land_liste_fehler([a, {**a, "kurz": "Y"}], []))                      # Schlüssel (Land, Nummer) doppelt
        self.assertTrue(gg.land_liste_fehler([a, {**a, "kurz": "x g", "gesetzesnummer": "20000002"}], []))   # gleicher Seitenname
        self.assertTrue(gg.land_liste_fehler([{**a, "land": "Bayern"}], []))
        self.assertTrue(gg.land_liste_fehler([a], [{"kurz": "Wien X-G"}]))                      # Name eines Bundesgesetzes
        w = Path(tempfile.mkdtemp(prefix="gesetze-land-"))
        try:
            (w / "land").mkdir()
            (w / "land" / "liste.json").write_text(json.dumps({"gesetze": [a, a]}), encoding="utf-8")
            with self.assertRaises(ValueError):
                gg.land_liste(w)
        finally:
            shutil.rmtree(w)

    def test_gleiche_nummer_in_zwei_laendern(self) -> None:
        """20000563 ist in Niederösterreich die Landschaftsabgabe, in Wien der Wohnbauförderungsbeitragstarif: zwei Dateien, zwei Seiten."""
        noe = gg.laden("NÖ LandschaftsabgabeG 2007", land="Niederösterreich")
        wien = gg.laden("Wiener Wohnbauförderungsbeitragstarif 2018", land="Wien")
        self.assertEqual(noe["gesetzesnummer"], wien["gesetzesnummer"])
        self.assertFalse({e["nor"] for e in noe["eintraege"]} & {e["nor"] for e in wien["eintraege"]})
        urls = {z["rel_url"] for z in self.zahlen["detail"] if z["gesetzesnummer"] == noe["gesetzesnummer"] and z["land"]}
        self.assertEqual(urls, {"gesetze/niederoesterreich-noe-landschaftsabgabeg-2007.html",
                                "gesetze/wien-wiener-wohnbaufoerderungsbeitragstarif-2018.html"})

    def test_links_und_tabellen(self) -> None:
        """Jedes Landesgesetz der Liste hat seine Seite, die Sachgebietstabelle seines Landes führt darauf; die Seiten verlinken
        den Text im RIS unter `Landesnormen`."""
        je = {(z["land"], z["gesetzesnummer"]): z for z in self.zahlen["detail"] if z["land"]}
        self.assertEqual(set(je), {(g["land"], g["gesetzesnummer"]) for g in self.liste})
        sg_md = {s["rel_url"]: s["md"] for s in self.seiten if s["rel_url"].startswith("gesetze/sachgebiet/landesrecht-")}
        for (land, nr), z in je.items():
            md = sg_md[f"gesetze/sachgebiet/{gs.landesrecht_id(land)}.html"]
            self.assertIn(f'<td><a href="{z["rel_url"]}">', md, (land, z["kurz"]))
            haupt = next(s["md"] for s in self.seiten if s["rel_url"] == z["rel_url"])
            self.assertIn(f"Abfrage={gs.LAND_KREIS[land]}&Gesetzesnummer={nr}", haupt)
        self.assertNotIn("Dokumente/Bundesnormen/L", "".join(s["md"] for s in self.seiten))
        # ein Landesgesetz der Tabellen ohne Seite ist kein Fehler (es steht ohne Link da), nur ein Hinweis mit dem Befehl zum Nachholen
        for h in gg.hinweise_ohne_seite(gg.land_gesetze_der_tabellen(), self.liste):
            print("HINWEIS:", h, file=sys.stderr)

    def test_gesetz_ohne_seite_ist_ein_hinweis_ohne_datei_ein_fehler(self) -> None:
        zeilen = [{"kreis": "Wien", "nr": "20009999", "kurz": "Neu-G"}, {"kreis": "Wien", "nr": "20000001", "kurz": "Alt-G"}]
        h = gg.hinweise_ohne_seite(zeilen, [{"land": "Wien", "gesetzesnummer": "20000001", "kurz": "Alt-G"}])
        self.assertEqual(len(h), 1)
        self.assertIn("Neu-G", h[0])
        self.assertIn("abholen --land Wien --fehlende", h[0])
        w = kopie_mit(lambda w: gg.datei_pfad("K-AAG", w / "site" / "gesetze", "Kärnten").unlink())
        try:
            self.assertEqual(gg.pruefe("K-AAG", w / "site" / "gesetze", w / "site" / "umfang.json", "Kärnten"), ["k-aag.json: fehlt"])
        finally:
            shutil.rmtree(w)

    def test_liste_wie_stand(self) -> None:
        """Kürzel und Titel der Landesliste passen zu Land und Gesetzesnummer (vertauschte Einträge fallen auf)."""
        import stand_daten
        kuerzel: dict[tuple[str, str], set[str]] = {}
        for n in stand_daten.laden(ROOT)["normen"]:
            if n.get("land"):
                kuerzel.setdefault((n["land"], n["gesetzesnummer"]), set()).add(n["kurz"])
        umfang = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
        titel = {(g["kreis"], g["gesetzesnummer"]): g["titel"] for g in umfang}
        for g in self.liste:
            k = (g["land"], g["gesetzesnummer"])
            self.assertIn(g["kurz"], kuerzel.get(k, set()), k)
            self.assertEqual(g["titel"], titel.get(k), k)

    def test_titel_nennt_das_bundesland(self) -> None:
        z = next(z for z in self.zahlen["detail"] if z["land"] == "Vorarlberg" and z["kurz"] == "Fischereigesetz")
        haupt = next(s for s in self.seiten if s["rel_url"] == z["rel_url"])
        self.assertTrue(haupt["titel"].startswith("Fischereigesetz (Vorarlberg): "), haupt["titel"])
        self.assertIn("# Fischereigesetz (Vorarlberg): ", haupt["md"])
        self.assertIn('href="gesetze/sachgebiet/landesrecht-vorarlberg.html">← Landesrecht Vorarlberg</a>', haupt["md"])
        self.assertEqual(z["daten"]["land"], "Vorarlberg")
        bund = next(z for z in self.zahlen["detail"] if not z["land"])
        self.assertNotIn("land", bund["daten"])

    def test_land_tags_nur_aus_zitierenden_modulen(self) -> None:
        """Ein Tag eines anderen Landes mit derselben Gesetzesnummer zählt nicht: nur die Module aus `dateien` der Norm."""
        w = Path(tempfile.mkdtemp(prefix="gesetze-tags-"))
        try:
            (w / "a.lean").write_text("/-- @key 20000001/p1 -/\n", encoding="utf-8")
            self.assertEqual(gs.stellen_index_von({"a.lean"}, w), {("20000001", "p1", None): [1, 0]})
            self.assertEqual(gs.stellen_index_von(set(), w), {})
        finally:
            shutil.rmtree(w)

    def test_saetze_holt_landesrecht(self) -> None:
        """`saetze.holen` (ohne Netz): Landesdokumente unter `Dokumente/Landesnormen/`, Bundesdokumente unter `Bundesnormen`."""
        import ris
        import zwischenspeicher
        aufrufe: list[str] = []
        w = Path(tempfile.mkdtemp(prefix="saetze-"))
        alt = (ris.get, zwischenspeicher.schreibziel, saetze.time.sleep)
        ris.get = lambda url: aufrufe.append(url) or b"<h1>x</h1><h1>Text</h1>"
        zwischenspeicher.schreibziel = lambda *a: w
        saetze.time.sleep = lambda s: None
        try:
            for nor in ("LWI40005025", "NOR40000001"):
                saetze.holen(nor)
        finally:
            ris.get, zwischenspeicher.schreibziel, saetze.time.sleep = alt
            shutil.rmtree(w)
        self.assertEqual(aufrufe, ["https://www.ris.bka.gv.at/Dokumente/Landesnormen/LWI40005025/LWI40005025.html",
                                   "https://www.ris.bka.gv.at/Dokumente/Bundesnormen/NOR40000001/NOR40000001.html"])

    def test_land_zeile_art(self) -> None:
        """Vorarlberg: Gliederung und Überschrift stehen als `art`; die Zeile mit der Bezeichnung ist die Überschrift."""
        x = {"u": "", "g": [["art", "I. Abschnitt"], ["art", "Allgemeines"], ["art", "§ 1*) Geltungsbereich"]]}
        u, g = gg.land_zeile(x, "§ 1")
        self.assertEqual(u, "Geltungsbereich")
        self.assertEqual(g, [["g1", "I. Abschnitt"], ["g2", "Allgemeines"]])
        w = gs.gliederung_bauen([{"nr": "§ 1", "nor": "LVB1", "typ": "", "u": u, "g": g}])
        self.assertEqual([k.name for k in w.kinder], ["I. Abschnitt · Allgemeines"])
        # ohne Titelzeile der Einheit: die Zeile mit der Bezeichnung ist trotzdem die Überschrift, nicht der Titel des Abschnitts
        self.assertEqual(gg.land_zeile({"u": "", "g": [["art", "I. Abschnitt"], ["art", "§ 1 Zweck"]]}, "§ 1"), ("Zweck", [["g1", "I. Abschnitt"]]))
        # gesperrte Schrift ist keine eigene Bezeichnung
        self.assertEqual(gg.land_zeile({"u": "", "g": [["g1", "2. A b s c h n i t t"]]}, "§ 8"), ("", [["g1", "2. Abschnitt"]]))
        # „*)“ allein ist keine Überschrift, am Ende und nach der Bezeichnung entfällt es
        self.assertEqual(gg.land_zeile({"u": "*)", "g": [["art", "§ 19*)"]]}, "§ 19"), ("", []))
        self.assertEqual(gg.ohne_bezeichnung("§ 3*) Grundsätze*)", "§ 3"), "Grundsätze")
        # Tirol: Überschrift ohne Bezeichnung als `art`
        self.assertEqual(gg.land_zeile({"u": "", "g": [["art", "Staatsform, Staatsgewalt"]]}, "Art. 1"), ("Staatsform, Staatsgewalt", []))
        # „A.“ und „B.“ sind Gliederungspunkte, der Titel davor gehört zum Hauptstück
        _, g = gg.land_zeile({"u": "", "g": [["art", "2. HAUPTSTÜCK"], ["art", "Gesetzgebung"], ["art", "A. Landtag"], ["art", "Artikel 16"]]}, "Art. 16")
        self.assertEqual(g, [["g1", "2. HAUPTSTÜCK"], ["g2", "Gesetzgebung"], ["gpunkt", "A. Landtag"]])
        # „§ 10 - § 12“ ist ein Bereich
        self.assertEqual(gg.ohne_bezeichnung("§ 10 - § 12", "§ 10"), "§ 10 - § 12")
        self.assertEqual(gg.ohne_bezeichnung("§ 3 a", "§ 3a"), "")
        self.assertEqual(gg.ohne_bezeichnung("Artikel II (Verfassungsbestimmung)", "Art. 2"), "(Verfassungsbestimmung)")

    def test_schreiben_behandelt_art_nur_im_landesrecht(self) -> None:
        w = Path(tempfile.mkdtemp(prefix="gesetze-art-"))
        try:
            texte = [{"u": "", "g": [["art", "§ 1 Zweck"]]}]
            with contextlib.redirect_stdout(io.StringIO()):
                gg.schreiben("X-G", [{"nr": "§ 1", "nor": "LTI40000001", "typ": "P"}], texte, w, "Tirol", "20000001", "X", "2026-12-22")
                gg.schreiben("X-G", [{"nr": "§ 1", "nor": "NOR40000001", "typ": "P"}], texte, w, None, "10000001", "X", "2026-12-22")
            self.assertEqual(json.loads((w / "land" / "tirol" / "x-g.json").read_text(encoding="utf-8"))["eintraege"][0][3:], ["Zweck", []])
            self.assertEqual(json.loads((w / "X-G.json").read_text(encoding="utf-8"))["eintraege"][0][3:], ["", [["art", "§ 1 Zweck"]]])
        finally:
            shutil.rmtree(w)

    def test_land_zeile_entfallen(self) -> None:
        """„(entfallen …)“ wird keine oberste Einheit, sondern bleibt bei der Bestimmung."""
        u, g = gg.land_zeile({"u": "", "g": [["g2", "(entfallen auf Grund LGBl Nr 64/2010)!"]]}, "§ 18")
        self.assertEqual((u, g), ("(entfallen auf Grund LGBl Nr 64/2010)!", []))

    def test_abholen_behaelt_g1min_auch_auf_g2_und_erlz(self) -> None:
        """Eine Marke `g1min` bleibt beim Neuschreiben, gleich ob das RIS die Zeile als `g2` oder `erlz` führt."""
        w = Path(tempfile.mkdtemp(prefix="gesetze-g1min-"))
        try:
            liste = [{"nr": "§ 1", "nor": "LTI40000001", "typ": "P"}, {"nr": "§ 2", "nor": "LTI40000002", "typ": "P"}]
            texte = [{"u": "", "g": [["g2", "Amtsdauer"]]}, {"u": "", "g": [["erlz", "Bewertung"]]}]
            (w / "land" / "tirol").mkdir(parents=True)
            with contextlib.redirect_stdout(io.StringIO()):
                gg.schreiben("X-G", liste, texte, w, "Tirol", "20000001", "X", "2026-12-22")
            f = w / "land" / "tirol" / "x-g.json"
            f.write_text(f.read_text(encoding="utf-8").replace('["g2","Amtsdauer"]', '["g1min","Amtsdauer"]')
                         .replace('["erlz","Bewertung"]', '["g1min","Bewertung"]'), encoding="utf-8")
            with contextlib.redirect_stdout(io.StringIO()):
                gg.schreiben("X-G", liste, texte, w, "Tirol", "20000001", "X", "2026-12-22")
            self.assertEqual([e[4] for e in json.loads(f.read_text(encoding="utf-8"))["eintraege"]],
                             [[["g1min", "Amtsdauer"]], [["g1min", "Bewertung"]]])
        finally:
            shutil.rmtree(w)

    def test_fehlender_titeltext_wird_gemeldet(self) -> None:
        """Der Zwischenspeicher hat eine Überschrift, die Datei nicht: `warnungen` meldet es."""
        w = Path(tempfile.mkdtemp(prefix="gesetze-titel-"))
        try:
            (w / "cache").mkdir()
            (w / "land" / "tirol").mkdir(parents=True)
            (w / "cache" / "LTI40000001.json").write_text(json.dumps({"u": "", "g": [["art", "Staatsgewalt"]]}), encoding="utf-8")
            with contextlib.redirect_stdout(io.StringIO()):
                gg.schreiben("X-G", [{"nr": "§ 1", "nor": "LTI40000001", "typ": "P"}], [{"u": "", "g": []}], w, "Tirol", "20000001", "X",
                         "2026-12-22")
            self.assertEqual(gg.fehlende_titeltexte("X-G", w, "Tirol", w / "cache"), [("§ 1", "Staatsgewalt")])
        finally:
            shutil.rmtree(w)

    def test_ueberschrift_mit_zeilenumbruch(self) -> None:
        xml = (b'<risdok xmlns="http://www.bka.gv.at"><ueberschrift typ="titel">Text</ueberschrift>'
               b'<ueberschrift typ="g1">1. Abschnitt<br />Allgemeines</ueberschrift><ueberschrift typ="para">\xc2\xa7 1<br />Errichtung</ueberschrift></risdok>')
        u, g = gg.text_aus_xml(xml)
        self.assertEqual((u, g), ("§ 1 Errichtung", [["g1", "1. Abschnitt"], ["g1", "Allgemeines"]]))
        self.assertEqual(gg.ohne_bezeichnung(u, "§ 1"), "Errichtung")
        self.assertEqual(gg.ohne_bezeichnung("§ 1 | Widmung", "§ 1"), "Widmung")
        self.assertEqual(gg.ohne_bezeichnung("§ 1a Widmung", "§ 1"), "§ 1a Widmung")
        self.assertEqual(gg.ohne_bezeichnung("Kostenbeitrag | § 45a", "§ 45a"), "Kostenbeitrag")
        self.assertEqual(gg.ohne_bezeichnung("§36 | Wahlkosten", "§ 36"), "Wahlkosten")
        self.assertEqual(gg.ohne_bezeichnung("§ 1. | Mindeststandards", "Art. 1 § 1"), "Mindeststandards")
        self.assertEqual(gg.ohne_bezeichnung("Artikel 14 | Landtagsklubs", "Art. 14"), "Landtagsklubs")
        self.assertEqual(gg.ohne_bezeichnung("Artikel 14", "Art. 14"), "")   # als Gliederung eines Landesgesetzes entfällt sie
        self.assertEqual(gg.doc_url("LKT40015697"), "https://ogd.ris.bka.gv.at/Dokumente/Landesnormen/LKT40015697/LKT40015697.xml")


class TestMutation(unittest.TestCase):
    """Die Tests schlagen an, wenn die Eingaben verfälscht werden (Mutationstests der Tests)."""

    def test_stand_veraendert(self) -> None:
        z0 = bau()[2]["detail"]

        def hash_entfernen(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            ziel = next(n for n in d["normen"] if n["gesetzesnummer"] == z0[0]["gesetzesnummer"] and n.get("hash"))
            del ziel["hash"]
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(hash_entfernen)
        try:
            z1 = bau_gesetz(z0[0]["kurz"], w)[1]
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1["erfasst"], z0[0]["erfasst"] - 1)

    def test_neue_norm_ohne_seite_faellt_auf(self) -> None:
        """Eine Norm in stand.json mit unbekannter Dokumentnummer erscheint unter „nicht in der geltenden Fassung“."""
        z0 = bau()[2]["detail"][0]

        def norm_dazu(w: Path) -> None:
            f = w / "stand.json"
            d = json.loads(f.read_text(encoding="utf-8"))
            d["normen"].append({"kurz": z0["kurz"], "gesetzesnummer": z0["gesetzesnummer"], "art": "§", "nummer": "99999",
                                "dokumentnummer": "NOR99999999", "hash": "sha256:00", "dateien": ["AustrianLawLean/X.lean"]})
            f.write_text(json.dumps(d), encoding="utf-8")

        w = kopie_mit(norm_dazu)
        try:
            seiten, z1 = bau_gesetz(z0["kurz"], w)
        finally:
            shutil.rmtree(w)
        self.assertEqual(z1["ausserhalb"], z0["ausserhalb"] + 1)
        haupt = next(s for s in seiten if s["rel_url"] == z0["rel_url"])
        self.assertIn("NOR99999999", haupt["md"])


if __name__ == "__main__":
    unittest.main(verbosity=1)
