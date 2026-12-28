#!/usr/bin/env python3
"""Offline-Tests für die Zählung der Umfangskarte (tools/umfang_karte.py, tools/gruppen_erfasst.py).

Läuft ohne Netzwerkzugriff und nur mit der Standardbibliothek (im Gate über verify/check_sources.sh):
    python3 verify/test_umfang_karte.py

Geprüft wird: dass der Leser die Instanzen der erzeugten `…Daten.lean` richtig liest (jede Dokumentnummer im Block, auch positionale wie
beim `Nachtrag`; nicht die Dokumente der Rechtsgrundlagen und Abbildungen), und abbricht, wenn eine Datei nichts liefert; dass die Instanzen der formal erfassten Gruppen als im Modell zählen (synthetisch und an den echten
Daten); dass eine Bestimmung höchstens einmal zählt (Überschneidung mit `stand/`); dass Gruppen ohne Daten (nur Navigation) nichts zählen;
dass die Nummern der Instanzen Bestimmungen ihres Gesetzes sind; und dass Karte, Kartendaten, Bild und Gruppenseiten dieselbe Zahl führen.
"""
from __future__ import annotations

import json
import os
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import gesetzesgruppen as gg  # noqa: E402
import gruppen_erfasst as ge  # noqa: E402
import gruppen_formal  # noqa: E402
import stand_daten  # noqa: E402
import umfang_karte as uk  # noqa: E402
import zwischenspeicher  # noqa: E402

UMFANG = json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))

DATEI = '''/- erzeugt -/
import X

/-- Die Rechtsgrundlagen, kein Teil der Instanzen. -/
def belege : List Beleg := [
  { bgbl := ⟨BglTeil.alt, 146, 1946⟩, ausgabe := ⟨1946, 9, 10⟩, nor := "NOR99999999" },
]

def daten : List Verordnung := [
  { bgbl := ⟨BglTeil.ii, 18, 2000⟩,
    grundlagen := some [⟨"UniStG", "26", some 1, some ⟨BglTeil.i, 167, 1999⟩, Beleg.fassung "NOR12128762" (some true)⟩],
    gesetzesnummer := "20000355", nor := "NOR30000387", norGrad := some "NOR40003230" },
  { titel := "Notarstelle", organ := .jmvbl 5 1885,
    gesetzesnummer := "10001691", nor := "NOR11001713", bestimmungen := ["NOR40012584", "NOR40016162"],
    verordnet := none },
  { bgbl := ⟨BglTeil.ii, 19, 2000⟩,
    gesetzesnummer := "20000356", nor := "NOR30000388", norKopf := "NOR30005978" },
  { monat := some ⟨2020, 11⟩, bgbl := ⟨BglTeil.ii, 468, 2020⟩,
    nachtraege := [⟨some ⟨2020, 7⟩, some [⟨66, Satz.prozent 5⟩], "NOR40226854"⟩],
    gesetzesnummer := "20011294", nor := "NOR40226853", norKopf := "NOR40226855" },
  { titel := "Münze", abbildung := some "NOR12345678", grundlagen := [Beleg.fassung "NOR12128763" none],
    gesetzesnummer := "10004184", nor := "NOR12000001" },
]
'''


def gesetz(nr: str, dokumente: int, kreis: str = "Bund", titel: str = "Verordnung A", typ: str = "V") -> dict:
    return {"kreis": kreis, "gesetzesnummer": nr, "titel": titel, "typ": typ, "dokumente": dokumente}


def norm(nr: str, dokumentnummer: str, kurz: str = "KURZ", land: str | None = None) -> dict:
    n = {"gesetzesnummer": nr, "dokumentnummer": dokumentnummer, "kurz": kurz}
    if land:
        n["land"] = land
    return n


def inst(gruppe: str, nr: str, *nors: str, kreis: str | None = "Bund") -> ge.Instanz:
    return ge.Instanz(gruppe, kreis, nr, frozenset(nors))


class Lesen(unittest.TestCase):
    def test_felder_der_instanzen(self) -> None:
        self.assertEqual(ge.lesen(DATEI), [
            ("20000355", frozenset({"NOR30000387", "NOR40003230"})),                      # nor, norGrad (some "…")
            ("10001691", frozenset({"NOR11001713", "NOR40012584", "NOR40016162"})),       # nor, bestimmungen (Liste)
            ("20000356", frozenset({"NOR30000388", "NOR30005978"})),                      # nor, norKopf
            ("20011294", frozenset({"NOR40226853", "NOR40226854", "NOR40226855"})),       # nor, norKopf und die positionale Nummer im Nachtrag
            ("10004184", frozenset({"NOR12000001"})),                                      # nor; Abbildung und Rechtsgrundlage zählen nicht
        ])

    def test_landesdokumente_zaehlen(self) -> None:
        text = '  { titel := "Land", organ := .lgbl, gesetzesnummer := "20000721", nor := "LBG40020526", bestimmungen := ["LBG30000750"] },\n'
        self.assertEqual(ge.lesen("def daten := [\n" + text), [("20000721", frozenset({"LBG40020526", "LBG30000750"}))])

    def test_rechtsgrundlagen_zaehlen_nicht(self) -> None:
        alle = set().union(*(d for _, d in ge.lesen(DATEI)))
        self.assertNotIn("NOR12128762", alle, "Beleg.fassung einer Rechtsgrundlage ist kein Dokument der Instanz")
        self.assertNotIn("NOR99999999", alle, "Block ohne gesetzesnummer ist keine Instanz")
        self.assertNotIn("NOR12128763", alle)

    def test_abbildung_zaehlt_nicht(self) -> None:
        alle = set().union(*(d for _, d in ge.lesen(DATEI)))
        self.assertNotIn("NOR12345678", alle, "die Abbildung einer Münze ist ein Verweis, kein Dokument der Instanz")

    def test_positionale_nummer_zaehlt(self) -> None:
        alle = set().union(*(d for _, d in ge.lesen(DATEI)))
        self.assertIn("NOR40226854", alle, "Nummer im Nachtrag (positional, ohne Feldnamen)")

    def test_leere_datei(self) -> None:
        self.assertEqual(ge.lesen("def daten : List X := []\n"), [])


class Echt(unittest.TestCase):
    """Die echten Daten in `AustrianLawLean/Gruppen/`."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.liste = ge.instanzen(ROOT)

    def test_jede_gruppe_mit_daten_ist_eingetragen(self) -> None:
        dateien = {p.name for p in (ROOT / "AustrianLawLean" / "Gruppen").glob("*Daten.lean")}
        self.assertEqual({Path(d).name for d in ge.dateien().values()}, dateien,
                         "jede erzeugte …Daten.lean gehört zu einer Gruppe in GRUPPEN (tools/gruppen_formal.py) und umgekehrt")
        self.assertEqual(set(ge.dateien()), set(gruppen_formal.GRUPPEN))

    def test_alle_instanzen_gelesen(self) -> None:
        """Unabhängig nachgezählt: ein Eintrag `gesetzesnummer :=` je Instanz, jede mit mindestens einem Dokument."""
        for gid, datei in ge.dateien().items():
            text = (ROOT / datei).read_text(encoding="utf-8")
            meine = [i for i in self.liste if i.gruppe == gid]
            self.assertEqual(len(meine), len(re.findall(r'\bgesetzesnummer := "\d+"', text)), gid)
            self.assertTrue(all(i.dokumente for i in meine), gid)
            self.assertGreater(len(meine), 0, gid)

    def test_dokumente_unabhaengig_nachgezaehlt(self) -> None:
        """Alle `NOR…` (im Land `LBG…` usw.) der Datei nach dem allgemeinen Muster, ohne Blockzerlegung und ohne Feldnamen: abgezogen werden nur die
        Verweise (`Beleg.fassung "…"`, `abbildung := some "…"`) und Blöcke ohne Gesetzesnummer (Belege der Münzen). Was der Leser nicht
        sieht, fällt hier als Lücke auf (so fehlten einmal die positionalen Nummern der Nachträge)."""
        for gid, datei in ge.dateien().items():
            text = (ROOT / datei).read_text(encoding="utf-8")
            text = re.sub(r'Beleg\.fassung\s+"NOR\d+"', "", text)
            text = re.sub(r'\babbildung\s*:=\s*(?:some\s+)?"NOR\d+"', "", text)
            instanzen = [b for b in re.split(r"(?m)^  \{ ", text)[1:] if "gesetzesnummer :=" in b]
            nors = [n for b in instanzen for n in re.findall(r"(?:NOR|L[A-Z]{2})\d+", b)]
            meine = [i for i in self.liste if i.gruppe == gid]
            gelesen = set().union(*(i.dokumente for i in meine))
            self.assertEqual(sorted(set(nors) - gelesen), [], f"{gid}: Nummern in den Daten, die der Leser nicht zählt")
            self.assertEqual(sorted(gelesen - set(nors)), [], f"{gid}: Nummern, die nicht in den Daten stehen")
            self.assertEqual(sum(len(i.dokumente) for i in meine), len(set(nors)), f"{gid}: eine Nummer steht in zwei Instanzen")

    def test_nummern_sind_dokumente_ihres_gesetzes(self) -> None:
        """Eine Nummer, die nicht zum Gesetz der Instanz gehört (Tippfehler im Erzeuger, überholte Fassung), würde still mitzählen; der
        Deckel bei den Dokumenten des Gesetzes verdeckt es meist. Offline gegen `site/umfang.json` (nicht mehr als das Gesetz Dokumente hat,
        mit einer kleinen Zugabe für den jüngeren Stichtag der Daten) und, wo der Zwischenspeicher die Dokumente des Gesetzes führt
        (`.ris-cache/gruppen/<Gesetzesnummer>_<Stichtag>.json`, auch der des Haupt-Checkouts), gegen deren Nummern."""
        umfang = {(e["kreis"], e["gesetzesnummer"]): e["dokumente"] for e in UMFANG["gesetze"]}
        geprueft = 0
        verzeichnisse: dict[Path, dict[str, list[Path]]] = {}   # je Zwischenspeicher: Namen der Dateien `<vorn>JJJJ-MM-TT.json` nach `vorn`

        def andere_staende(ordner: Path, vorn: str) -> list[Path]:
            """Wie `sorted((ordner / UNTER).glob(f"{vorn}????-??-??.json"))`, aber das Verzeichnis (tausende Dateien) nur einmal lesen."""
            if ordner not in verzeichnisse:
                nach_vorn: dict[str, list[Path]] = {}
                unter = ordner / gruppen_formal.UNTER
                for n in sorted(os.listdir(unter)) if unter.is_dir() else []:
                    if re.fullmatch(r".{4}-.{2}-.{2}\.json", n[-15:]) and len(n) > 15 and not n.startswith("."):
                        nach_vorn.setdefault(n[:-15], []).append(unter / n)
                verzeichnisse[ordner] = nach_vorn
            return verzeichnisse[ordner].get(vorn, [])

        for i in self.liste:
            self.assertLessEqual(len(i.dokumente), umfang[(i.kreis, i.gesetzesnummer)] + 2, f"{i.gruppe} {i.gesetzesnummer}: mehr Nummern als Dokumente")
            # Landesrecht liegt unter `land_<Land>_<Nummer>_…` (`Quelle.bestimmungen(…, land=…)`), Bundesrecht unter `<Nummer>_…`
            name = (f"{i.gesetzesnummer}_{gruppen_formal.STICHTAG}.json" if i.kreis == "Bund"
                    else f"land_{i.kreis}_{i.gesetzesnummer}_{gruppen_formal.STICHTAG}.json")
            datei = zwischenspeicher.finde(f"{gruppen_formal.UNTER}/{name}", ROOT)
            if datei is None:
                continue
            ids = {d["Data"]["Metadaten"]["Technisch"]["ID"] for d in json.loads(datei.read_text(encoding="utf-8"))}
            # Fassungen vom anderen Tag (Stammfassung einer später geänderten Landesverordnung, `Quelle.bestimmungen_am`) liegen im selben Zwischenspeicher
            # unter `<Name ohne Stichtag>_<Datum>.json`; ihre Nummern gehören ebenfalls zum Gesetz.
            vorn = name[: -len(f"{gruppen_formal.STICHTAG}.json")]
            for ordner in zwischenspeicher.leseverzeichnisse(ROOT):
                for andere in andere_staende(ordner, vorn):
                    ids |= {d["Data"]["Metadaten"]["Technisch"]["ID"] for d in json.loads(andere.read_text(encoding="utf-8"))}
            self.assertEqual(sorted(i.dokumente - ids), [], f"{i.gruppe} {i.gesetzesnummer}: Nummer ist kein Dokument des Gesetzes")
            geprueft += 1
        if geprueft == 0:
            print("  (kein Zwischenspeicher mit den Dokumenten der Gruppen: nur gegen site/umfang.json geprüft)", file=sys.stderr)

    def test_leser_bricht_ab_wenn_datei_nichts_liefert(self) -> None:
        """Format der erzeugten Datei geändert (Einrückung): keine stille 0 für die Gruppe, sondern ein Fehler beim Lesen."""
        gid, datei = next(iter(ge.dateien().items()))
        with tempfile.TemporaryDirectory() as t:
            wurzel = Path(t)
            (wurzel / "site").mkdir()
            shutil.copy(ROOT / "site" / "gesetzesgruppen.json", wurzel / "site" / "gesetzesgruppen.json")
            for d in ge.dateien().values():
                (wurzel / d).parent.mkdir(parents=True, exist_ok=True)
                shutil.copy(ROOT / d, wurzel / d)
            self.assertTrue(ge.instanzen(wurzel, UMFANG["gesetze"]), "unveränderte Daten lesen sich")
            text = (wurzel / datei).read_text(encoding="utf-8")
            (wurzel / datei).write_text(re.sub(r"(?m)^  \{ ", "    { ", text), encoding="utf-8")
            with self.assertRaisesRegex(ValueError, gid):
                ge.instanzen(wurzel, UMFANG["gesetze"])

    def test_rechtskreis_gefunden_und_ein_gesetz_eine_gruppe(self) -> None:
        self.assertEqual([i for i in self.liste if i.kreis is None], [], "jede Instanz steht in site/umfang.json")
        ge.je_gesetz(self.liste)  # wirft bei einer doppelten Vorschrift
        gruppen = {g["id"]: g for g in gg.laden(ROOT)}
        pruefer = {gid: gg.pruefer(g["regel"]) for gid, g in gruppen.items()}
        erster: dict[tuple, dict] = {}   # der erste Eintrag je (Kreis, Gesetzesnummer), wie `next(...)` ihn fände
        for x in UMFANG["gesetze"]:
            erster.setdefault((x["kreis"], x["gesetzesnummer"]), x)
        for i in self.liste:
            e = erster[(i.kreis, i.gesetzesnummer)]
            self.assertTrue(pruefer[i.gruppe](e), f"{i.gruppe}: {e['titel']}")

    def test_instanzen_sind_alle_mitglieder(self) -> None:
        """Eine formal erfasste Gruppe hat zu jedem Eintrag in `site/umfang.json` eine Instanz (sonst zählt ein Teil nicht)."""
        gruppen = {g["id"]: g for g in gg.laden(ROOT)}
        for gid in ge.dateien():
            passt_zu = gg.pruefer(gruppen[gid]["regel"])
            soll = {(e["kreis"], e["gesetzesnummer"]) for e in UMFANG["gesetze"] if passt_zu(e)}
            ist = {(i.kreis, i.gesetzesnummer) for i in self.liste if i.gruppe == gid}
            self.assertEqual(ist - soll, set(), f"{gid}: Instanz ohne Eintrag in der Gruppe")
            # Die Daten sind vom 16. 12. 2026, der Umfang vom 9. 12. 2026: Mitglieder ohne Instanz kann es nur geben, wenn der Umfang jünger ist.
            self.assertEqual(soll - ist, set(), f"{gid}: Mitglied ohne Instanz")


class Zaehlung(unittest.TestCase):
    """Die `Deckung` mit synthetischen Daten."""

    VORHANDEN = {("Bund", "1"), ("Bund", "2"), ("Bund", "3"), ("Wien", "1")}

    def test_instanz_zaehlt(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl, {("Bund", "1"): 2})
        self.assertEqual(dk.aus_gruppe, {("Bund", "1"): 2})
        self.assertEqual(dk.gruppe, {("Bund", "1"): "g"})
        self.assertTrue(dk.nur_gruppe(("Bund", "1")))

    def test_kein_doppelzaehlen_mit_stand(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC"), norm("1", "NOR9", "ABC")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl[("Bund", "1")], 3, "NOR1 steht in stand/ und in der Instanz: einmal; NOR9 und NOR2 je einmal")
        self.assertEqual(dk.aus_gruppe[("Bund", "1")], 1, "nur NOR2 zählt über die Gruppe")
        self.assertFalse(dk.nur_gruppe(("Bund", "1")))
        self.assertEqual(dk.namen[("Bund", "1")], "ABC")

    def test_gleiches_dokument_nur_stand(self) -> None:
        stand = {"normen": [norm("1", "NOR1"), norm("1", "NOR2")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2")])
        self.assertEqual(dk.anzahl[("Bund", "1")], 2)
        self.assertNotIn(("Bund", "1"), dk.aus_gruppe)
        self.assertEqual(dk.davon_gruppe(("Bund", "1"), 5), 0)

    def test_ohne_gruppen_wie_vorher(self) -> None:
        stand = {"normen": [norm("1", "NOR1"), norm("2", "NOR5"), norm("7", "NOR6")]}
        dk = uk.Deckung(stand, self.VORHANDEN, [])
        self.assertEqual(dk.anzahl, {("Bund", "1"): 1, ("Bund", "2"): 1})
        self.assertEqual((dk.anzahl, dk.namen, dk.ausserhalb), uk.abgedeckt(stand, self.VORHANDEN))
        self.assertEqual(dk.ausserhalb, 1, "Nr. 7 steht nicht im RIS")

    def test_rechtskreis_trennt(self) -> None:
        """Dieselbe Gesetzesnummer in zwei Rechtskreisen: die Instanz zählt nur im eigenen."""
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", kreis="Wien")])
        self.assertEqual(dk.anzahl, {("Wien", "1"): 1})

    def test_nicht_im_ris_zaehlt_nicht(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "99", "NOR1"), inst("g", "1", "NOR2", kreis=None)])
        self.assertEqual(dk.anzahl, {})
        self.assertEqual(dk.gruppen_ohne_gesetz, 1)

    def test_deckel_bei_den_dokumenten_des_gesetzes(self) -> None:
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1", "NOR2", "NOR3")])
        self.assertEqual(dk.im_modell(("Bund", "1"), 2), 2)
        self.assertEqual(dk.davon_gruppe(("Bund", "1"), 2), 2)

    def test_gruppe_ohne_daten_zaehlt_nichts(self) -> None:
        """Nur Navigation: keine Instanz, also kein Eintrag (die Gesetzesnummer 3 gehört zu einer solchen Gruppe)."""
        dk = uk.Deckung({"normen": []}, self.VORHANDEN, [inst("g", "1", "NOR1")])
        self.assertNotIn(("Bund", "3"), dk.anzahl)


def umfang_klein() -> dict:
    return {"stand": "2026-12-09", "gesetze": [gesetz("1", 4), gesetz("2", 2), gesetz("3", 1), gesetz("1", 10, "Wien", "Wiener Gesetz", "Gesetz")]}


class Ausgabe(unittest.TestCase):
    def test_karte_daten_und_summe(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC")]}
        gruppen = [inst("g", "1", "NOR1", "NOR2"), inst("g", "2", "NOR5", "NOR6")]
        d = uk.karte_daten(umfang_klein(), stand, None, gruppen)
        zeilen = {(z[0], z[1]): z for z in d["gesetze"]}
        self.assertEqual(zeilen[("Bund", "1")][3:], [4, 2, "ABC", 1], "NOR1 einmal, NOR2 über die Gruppe")
        self.assertEqual(zeilen[("Bund", "2")][3:], [2, 2, "", 2], "nur über die Gruppe")
        self.assertEqual(zeilen[("Bund", "3")][3:], [1, 0, "", 0], "nicht erfasst")
        self.assertEqual(zeilen[("Wien", "1")][3:], [10, 0, "", 0], "anderer Rechtskreis")
        self.assertTrue(all(len(z) == 7 for z in d["gesetze"]))
        self.assertEqual(sum(z[4] for z in d["gesetze"]), 4)

    def test_svg_zahlen_und_rand(self) -> None:
        stand = {"normen": [norm("1", "NOR1", "ABC")]}
        gruppen = [inst("g", "1", "NOR1", "NOR2"), inst("g", "2", "NOR5", "NOR6")]
        svg = uk.zeichnen(umfang_klein(), stand, gruppen)
        self.assertIn("Erfasst: 4 von 17 Bestimmungen", svg)
        self.assertIn("(23,53 %)", svg)
        self.assertIn("in 2 von 4 Gesetzen", svg)
        self.assertIn("Darunter 3 Bestimmungen in 2 kleinen Vorschriften, die als Gruppe erfasst sind", svg)
        self.assertEqual(svg.count('class="m q"'), 1, "gestrichelt nur, wo alles über die Gruppe zählt (Nr. 2), nicht bei Nr. 1 mit stand/")
        self.assertIn('class="m"', svg)
        ohne = uk.zeichnen(umfang_klein(), stand, [])
        self.assertIn("Erfasst: 1 von 17 Bestimmungen", ohne)
        self.assertNotIn("Nicht mitgezählt", svg, "ohne Verträge und Kataloge keine blaue Zone")
        self.assertNotIn('class="m q"', ohne)

    def test_was_nicht_mitzaehlt_in_eigener_zone(self) -> None:
        """Verträge und Kataloge stehen blau in ihrer eigenen Zone und in keiner Gesamtmenge, auch wenn etwas davon im Modell ist."""
        umfang = {"stand": "2026-12-09", "gesetze": [*umfang_klein()["gesetze"], {**gesetz("8", 30), "typ": "Vertrag – Frankreich"},
                                                     {**gesetz("9", 5), "typ": "K (Geltungsbereich)"}]}
        eintrag = {"kreis": "Bund", "gesetzesnummer": "1", "art": "katalog", "zahl": 3, "status": "eingestuft", "grundlage": "dokumentliste"}
        katalog = {"eintraege": [eintrag], "staatsvertraege_im_ziel": []}
        stand = {"normen": [norm("1", "NOR1", "ABC"), norm("8", "NOR8")]}
        svg = uk.zeichnen(umfang, stand, [], katalog)
        self.assertIn("Erfasst: 1 von 14 Bestimmungen (7,14 %) in 1 von 4 Gesetzen", svg)
        self.assertIn("35 in Staatsverträgen und 3 in Lehrplänen und anderen Katalogen", svg)
        self.assertIn(">Bund · 4 Bestimmungen<" if ">Bund · 4 Bestimmungen<" in svg else ">Bund · 4<", svg)
        d = uk.karte_daten(umfang, stand, None, [], katalog, {"8": "a.html", "99": "b.html"})
        self.assertEqual([(z[1], z[3], z[4]) for z in d["gesetze"] if z[0] == "Bund"], [("1", 1, 1), ("2", 2, 0), ("3", 1, 0)])
        self.assertEqual([(z[1], z[3], z[4]) for z in d["nicht"]], [("1", 3, 0), ("8", 30, 1), ("9", 5, 0)])
        self.assertEqual(d["v"], {"a.html": ["8"]}, "Nr. 99 steht nicht im RIS")

    def test_echte_daten_teilen_sich_ohne_rest(self) -> None:
        d = uk.karte_daten(UMFANG, stand_daten.laden(ROOT))
        z = d["z"]
        self.assertEqual((sum(g[4] for g in d["gesetze"]), sum(g[3] for g in d["gesetze"])), (z["gehalt"]["x"], z["gehalt"]["n"]))
        self.assertEqual(sum(g[3] for g in d["nicht"]), z["vertraege"] + z["katalog"] + z["vordruck"])
        self.assertEqual(sum(g[3] for g in (*d["gesetze"], *d["nicht"])), sum(g["dokumente"] for g in UMFANG["gesetze"]))
        self.assertTrue(all(0 <= g[6] <= g[4] <= g[3] > 0 for g in (*d["gesetze"], *d["nicht"])))
        typ = {g["gesetzesnummer"]: g for g in UMFANG["gesetze"] if g["kreis"] == "Bund"}
        im_ziel = {e["gesetzesnummer"] for e in uk.katalog_daten.laden()["staatsvertraege_im_ziel"]}
        self.assertEqual([g[1] for g in d["gesetze"] if g[0] == "Bund" and uk.katalog_daten.vertrag(typ[g[1]]) and g[1] not in im_ziel], [])

    def test_verzeichnis_deckt_die_seiten(self) -> None:
        import laendervertraege as lv
        v = lv.verzeichnet()
        self.assertTrue({g["gesetzesnummer"] for g in lv.zweiseitige()} <= set(v))
        seiten: dict[str, set[str]] = {}   # ein mehrseitiges Übereinkommen kann auf mehreren Seiten stehen
        for s in lv.daten()["seiten"].values():
            for nr in (*s["eintraege"], *(m["nr"] for m in s.get("mehrseitig", []))):
                seiten.setdefault(nr, set()).add(s["datei"])
        self.assertEqual({nr: v.get(nr) for nr, wo in seiten.items() if v.get(nr) not in wo}, {})

    def test_svg_winzige_gruppen_kaesten(self) -> None:
        """Kleine Gruppen-Kästen ohne Titel stehen je Farbe in einem `<path>`, nicht je Kasten in einem `<rect>`."""
        gesetze = [gesetz("0", 100000)] + [gesetz(str(i), 2) for i in range(1, 21)]
        gruppen = [inst("g", str(i), "NOR1", "NOR2") for i in range(1, 21)]
        svg = uk.zeichnen({"stand": "2026-12-09", "gesetze": gesetze}, {"normen": []}, gruppen)
        pfade = re.findall(r'<path class="m q" fill="(#[0-9a-f]{6})" d="([^"]+)"/>', svg)
        self.assertEqual(len(pfade), 1, "alle gleich gefärbt")
        self.assertEqual(pfade[0][1].count("M"), 20, "jeder Kasten ein Teilpfad")
        self.assertNotRegex(svg, r'<rect class="m q"[^>]*/>')

    def test_svg_texte_laufen_nicht_ueber_die_breite(self) -> None:
        """Jede Textzeile des Bildes muss in die Breite passen; geschätzt mit einer breiten Schrift (0,58 em je Zeichen; echte Zeichen
        sind schmaler), links und rechts in derselben Zeile ohne Überlagerung. Mit den echten Daten, im Bild darf die Länge nicht wachsen."""
        svg = uk.zeichnen(UMFANG, stand_daten.laden(ROOT))
        zeilen: dict[str, list[tuple[float, float]]] = {}   # y → [(von, bis)]
        for m in re.finditer(r'<text x="([\d.]+)" y="(\d+(?:\.\d+)?)" font-size="([\d.]+)"([^>]*)>([^<]*)</text>', svg):
            x, y, groesse, rest, inhalt = float(m[1]), m[2], float(m[3]), m[4], m[5]
            if "pointer-events" in rest:   # Beschriftungen der Kästen
                continue
            breite = 0.58 * groesse * len(inhalt) * (1.07 if "font-weight" in rest else 1)
            von, bis = (x - breite, x) if "text-anchor=\"end\"" in rest else (x, x + breite)
            self.assertGreaterEqual(von, 0, inhalt)
            self.assertLessEqual(bis, uk.B, f"läuft über die Breite: {inhalt[:60]}")
            zeilen.setdefault(y, []).append((von, bis))
        self.assertTrue(zeilen)
        for y, teile in zeilen.items():
            teile.sort()
            for (a1, b1), (a2, b2) in zip(teile, teile[1:]):
                self.assertLess(b1, a2, f"Texte in der Zeile y={y} überlagern sich")


class Gruppenseiten(unittest.TestCase):
    """Die Gruppenseiten zählen wie die Karte."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = {d["id"]: d for d in gg.alle_daten(ROOT)}
        cls.liste = ge.instanzen(ROOT)
        stand = stand_daten.laden(ROOT)
        vorhanden = {(g["kreis"], g["gesetzesnummer"]) for g in UMFANG["gesetze"]}
        cls.dk = uk.Deckung(stand, vorhanden, cls.liste)
        cls.dk_ohne = uk.Deckung(stand, vorhanden, [])

    def test_formal_erfasste_gruppen_zaehlen_alle_instanzen(self) -> None:
        for gid in ge.dateien():
            d = self.daten[gid]
            meine = [i for i in self.liste if i.gruppe == gid]
            self.assertTrue(d["formal"], gid)
            self.assertEqual(d["im_modell"], len(meine), gid)
            self.assertEqual(d["dokumente_modell"], sum(len(i.dokumente) for i in meine), gid)
            self.assertTrue(all(z["modell"] and z["gruppe"] and z["x"] > 0 for z in d["zeilen"]), gid)
            self.assertLessEqual(d["dokumente_modell"], d["dokumente"], gid)

    def test_navigation_zaehlt_nicht(self) -> None:
        nur_navigation = [d for i, d in self.daten.items() if i not in ge.dateien()]
        # Seit der Gruppe `embleme` (19. 12. 2026) ist jede Gruppe formal erfasst; die Prüfung gilt für künftige Gruppen, die zunächst nur Navigation sind.
        # Ohne solche Gruppe läuft die Schleife nicht: dann ausdrücklich übersprungen, nicht still bestanden.
        if not nur_navigation:
            self.skipTest("keine Gruppe ist nur Navigation: alle Gruppen in site/gesetzesgruppen.json sind formal erfasst")
        for d in nur_navigation:
            self.assertFalse(d["formal"], d["id"])
            self.assertIsNone(d["datei"], d["id"])
            self.assertEqual(d["dokumente_modell"], 0, d["id"])
            self.assertEqual(d["im_modell"], 0, d["id"])
            self.assertFalse(any(z["gruppe"] for z in d["zeilen"]), d["id"])

    def test_nichts_zaehlt_doppelt(self) -> None:
        """Karte mit Gruppen = Karte nur mit `stand/` + Dokumente der Instanzen, die `stand/` nicht schon nennt (Mengenvereinigung)."""
        stand = stand_daten.laden(ROOT)
        stand_docs: dict[tuple[str, str], set[str]] = {}
        for n in stand["normen"]:
            stand_docs.setdefault((n.get("land") or "Bund", n["gesetzesnummer"]), set()).add(n["dokumentnummer"])
        soll = 0
        for g in UMFANG["gesetze"]:
            k = (g["kreis"], g["gesetzesnummer"])
            docs = set(stand_docs.get(k, set()))
            for i in self.liste:
                if (i.kreis, i.gesetzesnummer) == k:
                    docs |= i.dokumente
            soll += min(len(docs), g["dokumente"])
        ist = sum(self.dk.im_modell((g["kreis"], g["gesetzesnummer"]), g["dokumente"]) for g in UMFANG["gesetze"])
        self.assertEqual(ist, soll)
        vorher = sum(self.dk_ohne.im_modell((g["kreis"], g["gesetzesnummer"]), g["dokumente"]) for g in UMFANG["gesetze"])
        self.assertEqual(ist - vorher, sum(min(self.dk.aus_gruppe.get((g["kreis"], g["gesetzesnummer"]), 0), g["dokumente"])
                                           for g in UMFANG["gesetze"]))
        self.assertGreater(ist, vorher)

    def test_uebersicht_summen(self) -> None:
        zeilen, gruppiert = gg.uebersicht(ROOT)
        for z in zeilen:
            d = self.daten[z["id"]]
            self.assertEqual(z["formal"], d["formal"])
            self.assertEqual(z["modell_x"], d["dokumente_modell"], z["id"])
            self.assertEqual(z["modell_n"], d["im_modell"], z["id"])
            self.assertLessEqual(z["zusatz_n"], z["modell_n"])
        # die formal erfassten Gruppen haben keinen Eintrag mit Lean-Modul: alles steht nur in der Gruppe
        for z in zeilen:
            if z["formal"]:
                self.assertEqual(z["zusatz_n"], z["modell_n"], z["id"])
                self.assertEqual(z["zusatz_x"], z["modell_x"], z["id"])

    def test_einstieg_zaehlt_gruppen(self) -> None:
        import gesetze_seite as gs
        alle, seiten, zahlen = gs.baue(ROOT)   # der Einstieg auf gesetze.html: Sachgebiete und Gruppen
        self.assertIn("kleine Vorschriften in Gruppen", alle)
        self.assertIn('href="gesetze/gruppen.html"', alle)   # nur ein Verweis auf die Übersicht, keine zweite Liste
        for g in zahlen["alle_daten"]["gruppen"]:
            self.assertNotIn(g["href"], alle)


if __name__ == "__main__":
    unittest.main()
