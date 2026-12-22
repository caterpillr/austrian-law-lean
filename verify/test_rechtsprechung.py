#!/usr/bin/env python3
"""Offline-Tests für `tools/rechtsprechung_seite.py` (Rechtsprechung als Tabelle in der API-Dokumentation und Detailseiten).

Läuft ohne Netzwerkzugriff und mit der Standardbibliothek:
    python3 verify/test_rechtsprechung.py

Geprüft wird: der Parser an Beispielen der verschiedenen Formate der Listenpunkte (und dass nicht Eindeutiges Liste bleibt), auch für
VwGH/VfGH ohne Rechtssatznummer (die vier Grundformen); die Ersetzung an einem gekürzten Ausschnitt der Seite
`DurchfuehrungSchiedsverfahren594` aus doc-gen4 (`verify/fixtures/rechtsprechung/`), samt Mutationen (falsche Zahl der Listenpunkte,
Nummer fehlt oder falsch) und Sonderformen der HTML-Seite (verschachtelte Liste, mehrere Listen, `<h3>`, lose Liste, abweichende
Überschrift); die Querverweise Modul ↔ Detailseite (Seite und Anker) an diesem Ausschnitt und am ganzen Repository; die Aufteilung
großer Gesetze; dass in der Tabelle kein Wortlaut steht (weder »…« noch „…“, ‚…‘, noch Stücke des Wortlauts von 40 Zeichen); und
dass keine Nummer eines Rechtssatzes verloren geht.
"""
from __future__ import annotations

import difflib
import html
import posixpath
import re
import shutil
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))

import rechtsprechung_seite as rs  # noqa: E402

FIXTURE = ROOT / "verify" / "fixtures" / "rechtsprechung"
MODUL = "AustrianLawLean.ZPO.Durchfuehrung594"


def wurzel_mit(fixture_lean: Path, *weitere: tuple[str, str]) -> Path:
    """Ein Wegwerf-Wurzelverzeichnis mit `site/gesetze/liste.json`, der Fixture als `AustrianLawLean/ZPO/Durchfuehrung594.lean` und
    weiteren Modulen (Pfad, Inhalt)."""
    w = Path(tempfile.mkdtemp(prefix="rs-test-"))
    (w / "site" / "gesetze").mkdir(parents=True)
    shutil.copy(ROOT / "site" / "gesetze" / "liste.json", w / "site" / "gesetze" / "liste.json")
    (w / "AustrianLawLean" / "ZPO").mkdir(parents=True)
    shutil.copy(fixture_lean, w / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.lean")
    for pfad, inhalt in weitere:
        (w / pfad).parent.mkdir(parents=True, exist_ok=True)
        (w / pfad).write_text(inhalt, encoding="utf-8")
    return w


def modul_text(*punkte: str) -> str:
    return "/-!\n# Test\n\n## Rechtsprechung\n\nAbgefragt.\n\n" + "\n".join(punkte) + "\n-/\n"


class ParserTest(unittest.TestCase):
    def eins(self, text: str) -> rs.Rechtssatz:
        r = rs.parse_punkt(text)
        self.assertIsNotNone(r, text)
        self.assertEqual(len(r), 1)
        return r[0]

    def test_format_paragraph_gericht_nummer_fett(self) -> None:
        s = self.eins("§ 594, OGH **RS0118799** (`ECLI:AT:OGH0002:2004:RS0118799`, 5Ob123/03d; 3Ob24/15y; 2015-11-18): »Ein Schiedsspruch ist …« "
                      "Einordnung: Kein Schiedsspruch ohne Schriftform (eine Entscheidung von 2015); nicht modelliert.")
        self.assertEqual((s.nr, s.gericht, s.stelle, s.jahre, s.datum), ("RS0118799", "OGH", "§ 594", (2004, 2015), "2015-11-18"))
        self.assertEqual(s.gz, "5Ob123/03d; 3Ob24/15y")
        self.assertEqual(s.ecli, "ECLI:AT:OGH0002:2004:RS0118799")
        self.assertEqual(s.wortlaut, "Ein Schiedsspruch ist …")
        self.assertEqual(s.kurz, "Kein Schiedsspruch ohne Schriftform")   # Teilsatz vor „;“, ohne „(eine Entscheidung von …)“
        self.assertEqual(s.modell, "nein")

    def test_format_alles_in_fett(self) -> None:
        s = self.eins("**§ 139, OGH RS0133568** (`ECLI:AT:OGH0002:2021:RS0133568`): »Eine rechtswidrige „Kindesabnahme“ verstößt gegen § 139 ABGB.« "
                      "Das trägt das Feld `kindesabnahme`.")
        self.assertEqual((s.nr, s.gericht, s.stelle, s.jahre), ("RS0133568", "OGH", "§ 139", (2021, 2021)))
        self.assertEqual(s.einordnung, "Das trägt das Feld `kindesabnahme`.")
        self.assertEqual(s.kurz, "Das trägt das Feld kindesabnahme")   # ohne Code-Auszeichnung und Schlusspunkt

    def test_format_gericht_zuerst_stelle_in_klammer(self) -> None:
        s = self.eins("**OGH RS0142696** (2Ob97/25s, 18. 9. 2025, `ECLI:AT:OGH0002:2025:RS0142696`, § 153 Abs 1): »Ein Antrag …« Das Modell setzt das um.")
        self.assertEqual((s.gericht, s.stelle, s.datum, s.jahre), ("OGH", "§ 153 Abs 1", "2025-09-18", (2025, 2025)))

    def test_format_nur_nummer_und_zu_stelle(self) -> None:
        s = self.eins("**RS0111115** (`ECLI:AT:OGH0002:1998:RS0111115`, 7Ob251/98g; 3Ob12/00m; 2000-07-12), zu § 31: »Damit für die …« Einordnung: Kurz.")
        self.assertEqual((s.gericht, s.stelle, s.jahre), ("OGH", "§ 31", (1998, 2000)))   # Gericht aus der ECLI

    def test_zweite_instanz(self) -> None:
        s = self.eins("§ 454, LG (zweite Instanz, Rechtssatz RWZ0000230; nicht OGH) **RWZ0000230** (`ECLI:AT:LG00003:2022:RWZ0000230`, 34R176/22t; "
                      "2025-07-22): »Außerhalb …« Einordnung: Possessorischer Anspruch.")
        self.assertEqual((s.nr, s.gericht, s.stelle), ("RWZ0000230", "LG", "§ 454"))
        s = self.eins("§ 369, OLG Wien **RW0000912** (`ECLI:AT:OLG0009:2018:RW0000912`, 129R63/18k; 2018-07-16): »Augenschein.« Einordnung: Analog.")
        self.assertEqual(s.gericht, "OLG Wien")

    def test_art_und_mehrere_paragraphen(self) -> None:
        self.assertEqual(self.eins("Art. 65, OGH **RS0119620** (`ECLI:AT:OGH0002:2005:RS0119620`): »Text.« Einordnung: E.").stelle, "Art 65")
        self.assertEqual(self.eins("§§ 43, 44, OGH **RS0119774** (`ECLI:AT:OGH0002:2005:RS0119774`): »Text.« Einordnung: E.").stelle, "§§ 43, 44")

    def test_ohne_wortlaut_mit_einordnung(self) -> None:
        s = self.eins("§ 512, OGH **RS0043753** (`ECLI:AT:OGH0002:1988:RS0043753`, 4Ob622/88; 1988-12-13): Wortlaut hier nicht zitiert. Einordnung: Mutwillensstrafe.")
        self.assertIsNone(s.wortlaut)
        self.assertEqual(s.einordnung, "Mutwillensstrafe.")

    def test_mehrere_rechtssaetze_in_einem_punkt(self) -> None:
        r = rs.parse_punkt("**§ 612, OGH RS0012543** (`ECLI:AT:OGH0002:1965:RS0012543`, 1965): »Erster.« **RS0012544** (`ECLI:AT:OGH0002:1982:RS0012544`, 1982): »Zweiter.«")
        self.assertEqual([x.nr for x in r], ["RS0012543", "RS0012544"])
        self.assertEqual(r[1].stelle, "§ 612")   # gilt weiter
        self.assertEqual(r[1].wortlaut, "Zweiter.")

    def test_nicht_eindeutiges_bleibt_liste(self) -> None:
        for text in (
            "**§ 141 und § 143:** Die gelesenen Rechtssätze betreffen den Unterhalt; nicht verwertet.",                  # keine Nummer
            "§ 5, gelesen, nicht verwertet: RS0075260 (kein Verzicht auf das Rechtsmittel).",                           # Hinweis
            "**VwGH 2013/07/0102** (Rechtssatz, Normen WehrG § 17): Der Wortlaut wird hier nicht zitiert.",                # VwGH ohne ECLI
            "**RS0133896** (OGH 10 ObS 82/21p, ECLI:AT:OGH0002:2022:RS0133896): „Wortlaut in Anführungszeichen für Normen.“",   # Wortlaut nicht in »…«
            "**§ 358, OGH RS0010444** (`ECLI:AT:OGH0002:1961:RS0010444`): »A.« **RS0010457**: Kurz. **RS0010415** und **RS0107334**: Beide.",  # Teil unklar
            "Gestrichen: § 38, OLG **RW0000932** (Zuständigkeit): nicht modelliert.",                                      # gestrichen
        ):
            self.assertIsNone(rs.parse_punkt(text), text)

    def test_modell_nur_wenn_sicher(self) -> None:
        self.assertEqual(rs.modell_aus("Betrifft X; nicht modelliert."), "nein")
        self.assertEqual(rs.modell_aus("Das Feld; modelliert in `foo`."), "ja")
        self.assertEqual(rs.modell_aus("Das Modell nimmt es als Eingabe."), "")
        self.assertEqual(rs.modell_aus("Teils modelliert in `foo`, teils nicht modelliert."), "")

    def test_kurz_einordnung(self) -> None:
        lang = "Wort " * 60
        k = rs.kurz_einordnung(lang)
        self.assertLessEqual(len(k), rs.KURZ_MAX)
        self.assertTrue(k.endswith("…"))
        self.assertEqual(rs.kurz_einordnung("Erster Teilsatz hier; zweiter."), "Erster Teilsatz hier")
        self.assertEqual(rs.kurz_einordnung("Eine Regel zur Frist (eine Entscheidung von 2020); modelliert in `x`."), "Eine Regel zur Frist")
        self.assertEqual(rs.kurz_einordnung("Kurz."), "")   # Bruchstück

    # --- Befund 1: kein Wortlaut in der Kurz-Einordnung --------------------------------------------------------

    def test_kurz_ohne_anfuehrung_und_ohne_abschrift(self) -> None:
        # Anführungszeichen jeder Art: der Teilsatz fällt weg, der nächste brauchbare gilt
        self.assertEqual(rs.kurz_einordnung("Der Begriff „Gefahr für Leib und Leben von mehr als einer Person im Verkehr“ ist weit auszulegen; "
                                            "Folge ist die Haftung des Halters."), "Folge ist die Haftung des Halters")
        # ein Wort oder eine kurze Wendung in Anführungszeichen (unter 40 Zeichen) steht ohne die Zeichen da
        self.assertEqual(rs.kurz_einordnung("Der Begriff „Gefahr“ ist weit auszulegen."), "Der Begriff Gefahr ist weit auszulegen")
        self.assertEqual(rs.kurz_einordnung("Das gilt nur ‚nach Ablauf der Frist, die das Gericht im Beschluss über die Zulassung des Rechtsmittels bestimmt hat‘ in jedem Fall."), "")
        self.assertEqual(rs.kurz_einordnung("Eine Frist »von vier Wochen« beginnt mit Zustellung."), "")
        # Abschrift des Wortlauts (40 Zeichen gleich, ohne Satzzeichen und Groß-/Kleinschreibung): fällt weg
        wl = "Ein Schiedsspruch ist die in Schriftform durch Schiedsrichter gefällte Sachentscheidung über einen schiedsfähigen Gegenstand."
        ein = "Ein Schiedsspruch ist die in Schriftform durch Schiedsrichter gefällte Sachentscheidung; nicht modelliert."
        self.assertEqual(rs.kurz_einordnung(ein, [wl]), "Nicht modelliert")
        self.assertEqual(rs.kurz_einordnung(ein.split(";")[0] + ".", [wl]), "")
        self.assertTrue(rs.kurz_einordnung(ein, []).startswith("Ein Schiedsspruch"))
        self.assertTrue(rs.gleicher_wortlaut(ein, wl))
        self.assertFalse(rs.gleicher_wortlaut("Ganz andere Worte, die nirgends vorkommen.", wl))

    def test_kurz_nach_der_jahresangabe(self) -> None:
        # „Nacherzählung (Entscheidungen von … bis …); eigene Einordnung“: bevorzugt die eigene Einordnung nach der Jahresangabe
        ein = "Die Frist beginnt mit der Zustellung des Beschlusses (Entscheidungen von 1990 bis 2010); Der Zeitpunkt der Zustellung ist Eingabe, nicht Rechnung."
        self.assertEqual(rs.kurz_einordnung(ein), "Der Zeitpunkt der Zustellung ist Eingabe, nicht Rechnung")
        # ist die Nacherzählung eine Abschrift, bleibt die eigene Einordnung allein
        wl = "Die Frist beginnt mit der Zustellung des Beschlusses an die Partei."
        self.assertEqual(rs.kurz_einordnung(ein, [wl]), "Der Zeitpunkt der Zustellung ist Eingabe, nicht Rechnung")
        # beginnt der Rest klein, gilt der erste Satz
        self.assertEqual(rs.kurz_einordnung("Die Frist beginnt mit der Zustellung (eine Entscheidung von 2020); nicht modelliert."), "Die Frist beginnt mit der Zustellung")

    def test_kurz_nie_mitten_in_klammer(self) -> None:
        k = rs.kurz_einordnung("Der Anspruch besteht nur dann, wenn der Berechtigte seine Mitwirkung nachweist " + "(" + "etwa durch Beleg " * 10 + ")")
        self.assertLessEqual(len(k), rs.KURZ_MAX)
        self.assertEqual(k.count("("), k.count(")"))
        self.assertTrue(k.endswith("…"))

    def test_kurz_ohne_bruchstuecke(self) -> None:
        for e in ("und…", "gelesen, nicht modelliert.", "Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer.", "nicht verwertet.", "(antragStattzugeben)"):
            self.assertEqual(rs.kurz_einordnung(e), "", e)
        # „Abgefragt am …“ als träge Fortsetzung hinter der Einordnung gehört nicht zu ihr
        s = self.eins("§ 53, OGH **RS0069536** (`ECLI:AT:OGH0002:1983:RS0069536`, 2026-06-30): »Durch § 53 MRG wurde die frühere Regel ersetzt.« "
                      "Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 54 (0 Treffer).")
        self.assertNotIn("Abgefragt", s.einordnung)
        self.assertEqual(s.kurz, "")

    # --- Befund 2: keine verlorenen Rechtssätze -----------------------------------------------------------------

    def test_mehrere_nummern_im_kopf_je_eine_zeile(self) -> None:
        r = rs.parse_punkt("**§ 908, OGH RS0014052, RS0017740** (je gelesen): Die Zahlung des Angeldes beseitige den Vorbehalt nicht; "
                           "Rückforderung bei Nichtzustandekommen (RS0017740).")
        self.assertEqual([x.nr for x in r], ["RS0014052", "RS0017740"])
        self.assertEqual({x.stelle for x in r}, {"§ 908"})
        self.assertEqual(r[1].kurz, "Rückforderung bei Nichtzustandekommen")   # der Teil, in dem die Nummer steht
        self.assertEqual({x.modell for x in r}, {""})
        r = rs.parse_punkt("**§ 725, OGH RS0016304 und RS0025305** (je gelesen): Vermutung des Widerrufs nach § 724. Nicht modelliert.")
        self.assertEqual([x.nr for x in r], ["RS0016304", "RS0025305"])
        r = rs.parse_punkt("**RS0106725 und RS0106722 (OGH):** Eine Verschlimmerung ohne Zusammenhang führt nicht zu einer höheren Rente.")
        self.assertEqual([x.nr for x in r], ["RS0106725", "RS0106722"])

    def test_folgesaetze_mit_doppelpunkt_sind_eigene_zeilen(self) -> None:
        r = rs.parse_punkt("**§§ 417, 418, OGH RS0009865** (`ECLI:AT:OGH0002:1980:RS0009865`): »Entscheidend ist die Belassungsabsicht des Erbauers.« "
                           "**RS0015108** (`ECLI:AT:OGH0002:1994:RS0015108`, 3 Ob 144/93): »§ 418 kann nicht angewendet werden, wenn der Bauführer böse war.« "
                           "**RS0009939:** Der Grundsatz, dass das Eigentum am Gebäude dem Grundeigentümer zufalle, schlage nicht durch. "
                           "**RS0015107**: Das Fehlen der Absicht ergebe sich aus dem Erscheinungsbild.")
        self.assertEqual([x.nr for x in r], ["RS0009865", "RS0015108", "RS0009939", "RS0015107"])
        self.assertEqual(r[1].kurz, "")   # keine Einordnung hinter dem Wortlaut: nicht die des nächsten Rechtssatzes
        self.assertEqual(r[2].kurz, "Der Grundsatz, dass das Eigentum am Gebäude dem Grundeigentümer zufalle, schlage nicht durch")
        self.assertEqual(r[3].kurz, "Das Fehlen der Absicht ergebe sich aus dem Erscheinungsbild")
        self.assertEqual({x.stelle for x in r}, {"§§ 417, 418"})

    def test_nummer_ohne_zeile_bleibt_liste(self) -> None:
        # RS0099999 steht in der Klammer des Kopfs und ist weder Zeile noch Teil der Einordnung einer Zeile
        self.assertIsNone(rs.parse_punkt("**§ 5, OGH RS0010001** (`ECLI:AT:OGH0002:1990:RS0010001`, vgl. RS0099999): »Text hier.« Einordnung: Kurz gesagt."))
        # in der Einordnung genannte Nummern sind sichtbar (Detailseite): der Punkt wird umgestellt
        r = rs.parse_punkt("§ 5, OGH **RS0010001** (`ECLI:AT:OGH0002:1990:RS0010001`): »Text hier.« Ebenso RS0099999 (Kleinkind).")
        self.assertEqual([x.nr for x in r], ["RS0010001"])
        self.assertIn("RS0099999", r[0].einordnung)

    def test_verweis_markup_wird_zeile(self) -> None:
        r = rs.parse_punkt("§ 224, OGH **RS0130519** (`ECLI:AT:OGH0002:2015:RS0130519`, 2020-11-03): »Verträge sind keine Urkunden.« "
                           "Elektronische Verträge sind mangels Verkörperung keine Urkunden. {{RL RL0000218 | Ebenso für ein elektronisch zugestelltes PDF (Wertung `urkunde`).}}")
        self.assertEqual([x.nr for x in r], ["RS0130519", "RL0000218"])
        self.assertNotIn("{{", r[0].einordnung)
        self.assertEqual(r[1].einordnung, "Ebenso für ein elektronisch zugestelltes PDF (Wertung `urkunde`).")
        self.assertEqual(r[1].stelle, "§ 224")
        # auf der Detailseite steht kein Roh-Markup, auch wenn es in einer Einordnung verblieben wäre
        h = rs.inline_html("Text {{RW RW0000985 | Gegenteilige Entscheidung.}} und *kursiv* sowie **fett**.")
        self.assertNotIn("{{", h)
        self.assertNotIn("*", h)
        self.assertIn("<strong>RW0000985:</strong> Gegenteilige Entscheidung.", h)
        self.assertIn("<em>kursiv</em>", h)

    # --- Befund 3: Normen im RIS, Zeitraum, Modell, Fragmente --------------------------------------------------

    def test_normen_im_ris_vor_dem_wortlaut(self) -> None:
        s = self.eins("**RS0109050** (`ECLI:AT:OGH0002:1997:RS0109050`, 10ObS189/97k; 1999-02-10), Normen im RIS: § 12 Abs 1, § 12 Abs 6, § 39 Abs 4: "
                      "»Arbeitslosigkeit setzt voraus, dass das Beschäftigungsverhältnis beendet wurde.« Das Modell führt es als Wertung.")
        self.assertEqual(s.wortlaut, "Arbeitslosigkeit setzt voraus, dass das Beschäftigungsverhältnis beendet wurde.")
        self.assertEqual(s.stelle, "§ 12 Abs 1, § 12 Abs 6, § 39 Abs 4")
        s = self.eins("**RS0106995** (`ECLI:AT:OGH0002:1996:RS0106995`, 1996-09-17), Norm im RIS: § 39 Abs 1 Z 2: »Sobald eine Unterbringung vorhanden ist.« Einordnung: Frühere Fassung.")
        self.assertEqual((s.stelle, s.wortlaut), ("§ 39 Abs 1 Z 2", "Sobald eine Unterbringung vorhanden ist."))

    def test_stelle_in_der_klammer_mit_gesetz(self) -> None:
        text = "**OGH RS0125171** (14Os46/09k ua; StPO §§ 107 Abs 4, 120 Abs 1): Die Rechtswirkung einer Bewilligung bestimmt sich nach § 107 Abs 4 StPO."
        self.assertEqual(rs.parse_punkt(text, "StPO")[0].stelle, "§§ 107 Abs 4")
        self.assertEqual(rs.parse_punkt(text, "ABGB")[0].stelle, "")   # fremdes Gesetz: keine Stelle dieses Gesetzes
        self.assertEqual(rs.parse_punkt("**OGH RS0011031** (Norm § 393): betrifft eine Ermessensentscheidung der Verwaltungsbehörde.", "ABGB")[0].stelle, "§ 393")

    def test_zuletzt_jahr_ist_das_endjahr(self) -> None:
        s = self.eins("§ 908, OGH **RS0017711** (`ECLI:AT:OGH0002:1979:RS0017711`, 1Ob1/79; zuletzt 2020): »Ein im Voraus gegebener Geldbetrag.« Einordnung: Das Angeld.")
        self.assertEqual(s.jahre, (1979, 2020))
        self.assertNotIn("2020", s.gz)
        s = self.eins("§ 1438, OGH **RS0032790** (`ECLI:AT:OGH0002:1980:RS0032790`, zuletzt 2026 und 2015): »Der Zessus kann aufrechnen.« Einordnung: Aufrechnung.")
        self.assertEqual(s.jahre, (1980, 2026))
        self.assertEqual(rs.endjahr("1Ob1/79; zuletzt 29. Oktober 2015"), 2015)
        self.assertEqual(rs.endjahr("zuletzt 3 Ob 205/25f"), None)

    def test_modell_nur_bei_sicherer_aussage(self) -> None:
        # Verweis auf den Abschnitt „Nicht modelliert“ ist keine Aussage über den Rechtssatz
        self.assertEqual(rs.modell_aus("Wertung `urkunde`; zum Urkundenbegriff siehe Nicht modelliert."), "")
        # eine Aussage, die weitere Rechtssätze betrifft, gilt nicht für diesen
        self.assertEqual(rs.modell_aus("Nicht modelliert; ebenso RS0000002.", "RS0000001"), "")
        self.assertEqual(rs.modell_aus("Nicht modelliert.", "RS0000001"), "nein")
        self.assertEqual(rs.modell_aus("Die Werte sind Eingaben; wie sie ermittelt werden, ist nicht modelliert."), "")   # nur ein Detail
        self.assertEqual(rs.modell_aus("Vorlagepflicht, nicht modelliert."), "nein")
        r = rs.parse_punkt("**§ 5, OGH RS0015358** (`ECLI:AT:OGH0002:1990:RS0015358`): Eins gilt so. "
                           "**RS0012815** (`ECLI:AT:OGH0002:1991:RS0012815`): Das andere gilt anders. Beide sind vor dem ErbRÄG ergangen und nicht modelliert.")
        self.assertEqual([x.modell for x in r], ["", ""])   # „Beide … nicht modelliert“ gilt für beide, nicht nur für den zweiten
        # Gruppenzeile (je gelesen): keine Modell-Aussage
        r = rs.parse_punkt("**§ 1440, OGH RS0011282, RS0110471** (je gelesen): Barkaution (RS0011282), Dienstbarkeiten (RS0110471). Nicht modelliert.")
        self.assertEqual([x.modell for x in r], ["", ""])

    # --- B: VwGH und VfGH ohne Rechtssatznummer (die vier Grundformen) --------------------------------------------

    def test_gerichtshof_form_1_datum_ecli_rechtssatz_in_klammer(self) -> None:
        s = self.eins("**VwGH 2013/07/0102** (29. Oktober 2015, ECLI:AT:VWGH:2015:2013070102.X02, Rechtssatz): »Die Zustellung wirkt mit der Übernahme.« "
                      "Das deckt sich mit dem Wortlaut des Modells (eine Zustellung wirkt mit der Hinterlegung).")
        self.assertEqual((s.nr, s.gericht, s.anzeige, s.jahre, s.datum), ("vwgh-2013070102-X02", "VwGH", "2013/07/0102 (X02)", (2015, 2015), "2015-10-29"))
        self.assertEqual(s.wortlaut, "Die Zustellung wirkt mit der Übernahme.")
        self.assertEqual(s.ecli, "ECLI:AT:VWGH:2015:2013070102.X02")

    def test_gerichtshof_form_2_nur_ecli_in_klammer(self) -> None:
        s = self.eins("**VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die ziffernmäßige Anführung genügt nicht.«")
        self.assertEqual((s.nr, s.anzeige, s.gz, s.jahre, s.einordnung), ("vwgh-RA2025160085-L01", "Ra 2025/16/0085 (L01)", "Ra 2025/16/0085", (2025, 2025), ""))

    def test_gerichtshof_form_3_datum_und_rechtssatz_in_der_fettschrift(self) -> None:
        s = self.eins("**VwGH Ra 2019/03/0068 (13. 8. 2019), Rechtssatz** (`ECLI:AT:VWGH:2019:RA2019030068.L04`): »Das Gebot gilt.« Das entspricht dem Modell `gebot`.")
        self.assertEqual((s.nr, s.datum, s.jahre), ("vwgh-RA2019030068-L04", "2019-08-13", (2019, 2019)))
        self.assertEqual(s.kurz, "Das entspricht dem Modell gebot")

    def test_gerichtshof_form_4_einordnung_mit_zusatz_und_stelle(self) -> None:
        s = self.eins("**VwGH 2000/14/0001** (ECLI:AT:VWGH:2005:2000140001.X02), zu § 45 Abs 2: »Der Wert ist maßgeblich.« (`Tat.erfolgEintritt = none`, nicht modelliert)")
        self.assertEqual((s.nr, s.stelle), ("vwgh-2000140001-X02", "§ 45 Abs 2"))
        self.assertEqual(s.wortlaut, "Der Wert ist maßgeblich.")
        s = self.eins("**VfGH G230/2021** (ECLI:AT:VFGH:2022:G230.2021, 30. 6. 2022): »Nur schwerwiegende Gründe rechtfertigen eine Ungleichbehandlung.« Einordnung: Gleichheitssatz.")
        self.assertEqual((s.nr, s.gericht, s.anzeige, s.gz, s.datum), ("vfgh-G230-2021", "VfGH", "G 230/2021", "G 230/2021", "2022-06-30"))
        s = self.eins("**VfGH WI11/2022, 14. 11. 2022** (`ECLI:AT:VFGH:2022:WI11.2022`): »Die Frist wird nicht im BPräsWG geregelt.«")
        self.assertEqual((s.nr, s.anzeige), ("vfgh-WI11-2022", "WI 11/2022"))

    def test_gerichtshof_was_liste_bleibt(self) -> None:
        for text in (
            "**VwGH 2007/02/0271 (30. 11. 2007, Entscheidungstext):** Die erste Verfolgungshandlung »hätte erfolgen müssen«.",    # keine ECLI
            "**VwGH Ra 2023/12/0127** (ECLI:AT:VWGH:2026:RA2023120127.L03): „Das Recht auf Akteneinsicht …“",                      # Wortlaut in „…“
            "**VwGH Ra 2022/01/0297** (ECLI:AT:VWGH:2023:RA2022010297.L15): Es gilt die Frist (Modell `x`).",                       # kein Wortlaut
            "**VwGH 2013/11/0099** (Rechtssatz, `ECLI:AT:VWGH:2013:2013110099.X03`): »Eins.« Dasselbe VwGH Ra 2021/11/0124 (`ECLI:AT:VWGH:2021:RA2021110124.L01`).",   # zwei ECLI
            "**Überschrift (VwGH 2003/02/0240, 21. 11. 2003, `ECLI:AT:VWGH:2003:2003020240.X02`):** »Text.«",                       # Kopf anders
            "**VwGH Ra 2024/04/0428, 27. 4. 2026, Rechtssatz `L04`** (UVPG 2000 § 3 Abs 7): »Text.«",                              # Norm statt ECLI
            "**VwGH Ra 1/2** (ECLI:AT:VWGH:2025:ZZ.L01): »Text.«",                                                                  # ECLI nicht lesbar
        ):
            self.assertIsNone(rs.parse_punkt(text), text)

    def test_gerichtshof_zwei_module_ein_eintrag_und_seiten(self) -> None:
        a = modul_text("* **VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die ziffernmäßige Anführung genügt nicht.« Einordnung: Eingabe.")
        b = modul_text("* **VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die ziffernmäßige Anführung genügt nicht.« Andere Einordnung.",
                       "* **VfGH G230/2021** (ECLI:AT:VFGH:2022:G230.2021, 30. 6. 2022): »Schwerwiegende Gründe.« Einordnung: Gleichheit.")
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Eins.lean", a), ("AustrianLawLean/ZPO/Zwei.lean", b))
        self.addCleanup(shutil.rmtree, w)
        d = rs.lade(w)
        en = d.gesetze[0].eintraege["vwgh-RA2025160085-L01"]
        self.assertEqual(len(en.vorkommen), 2)
        self.assertEqual(en.beschriftung, "Ra 2025/16/0085 (L01)")
        detail = rs.seiten_html(d, lambda v: v.anker)[0]["body"]
        self.assertEqual(detail.count('id="vwgh-RA2025160085-L01"'), 1)
        self.assertIn(">Ra 2025/16/0085 (L01)</a></h3>", detail)
        self.assertIn('id="vfgh-G230-2021"', detail)
        self.assertIn("ohne Rechtssatznummer; die Kennung stammt aus der ECLI", detail)
        tabelle = rs.modul_tabelle(next(x for x in d.module if x.name.endswith("Zwei")), d.seite_von, "../../../")
        self.assertIn('href="../../../rechtsprechung/zpo.html#vwgh-RA2025160085-L01">Ra 2025/16/0085 (L01)</a>', tabelle)
        self.assertIn('<tr id="rs-vfgh-G230-2021">', tabelle)
        self.assertIn("<td>VfGH</td>", tabelle)

    def test_heading_variante(self) -> None:
        q = "/-!\n## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)\n\nEinleitung.\n\n* Eins\n* Zwei\n\n## Befunde\n-/\n"
        self.assertEqual([p.text for p in rs.abschnitt_lesen(q)], ["Eins", "Zwei"])
        self.assertEqual(len(rs.abschnitt_lesen("/-!\n## Rechtsprechung und Materialien\n\n* A\n-/\n")), 1)
        self.assertIsNone(rs.abschnitt_lesen("/-!\n## Rechtsprechungsrecht\n\n* A\n-/\n") and None)   # kein Fehler

    def test_abschnitt_lesen(self) -> None:
        q = ("/-!\n## Rechtsprechung\n\nIntro.\n\n* Eins\n  weiter\n* Zwei\n  * innen\n* Drei\n\n## Befunde\n\n* kein Punkt\n-/\n")
        p = rs.abschnitt_lesen(q)
        self.assertEqual([x.text for x in p], ["Eins weiter", "Zwei * innen", "Drei"])
        self.assertTrue(p[1].unterpunkte)
        self.assertIsNone(rs.abschnitt_lesen("/-! ## Nichts -/"))


class ErsetzungTest(unittest.TestCase):
    def setUp(self) -> None:
        self.wurzel = wurzel_mit(FIXTURE / "Durchfuehrung594.lean")
        self.addCleanup(shutil.rmtree, self.wurzel)
        self.daten = rs.lade(self.wurzel)
        self.m = self.daten.module[0]
        self.html = (FIXTURE / "594-ausschnitt.html").read_text(encoding="utf-8")

    def test_zaehlung(self) -> None:
        self.assertEqual(len(self.m.punkte), 6)
        self.assertEqual(sum(1 for g in self.m.saetze if g), 5)

    def test_tabelle_ersetzt_liste(self) -> None:
        neu, ausgang = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        self.assertEqual(ausgang, "teilweise")
        self.assertEqual(neu.count("<tr id="), 5)
        self.assertEqual(neu.count("<thead>"), 1)
        # Hinweis ohne Nummer bleibt als Liste, die Überschrift, der Rest der Seite und der Abschnitt „Spannungen“ bleiben
        self.assertIn("<ul><li>Gelesen, nicht verwertet: RS0000001", neu)
        self.assertIn('<h2 id="Spannungen"', neu)
        self.assertIn("<p>Davor.</p>", neu)
        self.assertIn("<p>Danach.</p>", neu)
        self.assertNotIn("<li><strong>", neu.split('<div class="rs-tabelle">')[1].split("</table>")[0])   # Tabelle ohne Listenpunkte
        # kein Wortlaut in der Tabelle
        tabelle = neu[neu.index('<div class="rs-tabelle">'):neu.index("</table>")]
        self.assertNotIn("»", tabelle)
        self.assertNotIn("«", tabelle)
        self.assertNotIn("Durchführung einer Verhandlung im Wege der Videokonferenz bildet", tabelle)

    def test_zeilen_und_links(self) -> None:
        neu, _ = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        zeile = re.search(r'<tr id="rs-RS0133230">(.*?)</tr>', neu).group(1)
        self.assertIn('<td class="rs-stelle">§ 594</td>', zeile)
        self.assertIn('href="../../../rechtsprechung/zpo.html#RS0133230">RS0133230</a>', zeile)   # von docs/AustrianLawLean/ZPO/X.html zur Wurzel
        self.assertIn("<td>OGH</td>", zeile)
        self.assertIn('<td class="rs-zeit">2020</td>', zeile)
        self.assertTrue(zeile.endswith("<td>Nicht modelliert</td>"), zeile)   # der erste Teilsatz schreibt den Wortlaut ab (40 Zeichen gleich): der nächste gilt
        zeile2 = re.search(r'<tr id="rs-RS0133231">(.*?)</tr>', neu).group(1)
        self.assertIn("Ablehnung eines Schiedsrichters", zeile2)
        self.assertIn("2004–2015", neu)   # RS0118799: von der ECLI bis zur letzten Entscheidung

    def test_modul_zu_detailseite_und_zurueck(self) -> None:
        neu, _ = rs.seite_ersetzen(self.html, self.m, self.daten.seite_von)
        seiten = {s["rel_url"]: s["body"] for s in rs.seiten_html(self.daten, lambda v: v.anker)}
        self.assertEqual(list(seiten), ["rechtsprechung/zpo.html"])
        detail = seiten["rechtsprechung/zpo.html"]
        # Modul → Detailseite: jeder Link der Tabelle hat seinen Anker auf der Seite
        for href in re.findall(r'href="\.\./\.\./\.\./(rechtsprechung/[^"#]*)#([^"]+)"', neu):
            self.assertIn(href[0], seiten)
            self.assertIn(f'id="{href[1]}"', detail)
        # Detailseite → Modul: jeder Link zurück zeigt auf eine Zeile der Tabelle
        zurueck = re.findall(r'href="\.\./docs/AustrianLawLean/ZPO/Durchfuehrung594\.html#([^"]+)"', detail)
        self.assertEqual(len(zurueck), 5)
        for anker in zurueck:
            self.assertIn(f'<tr id="{anker}">', neu)
        # Wortlaut steht auf der Detailseite in »…«
        self.assertIn("»Die Durchführung einer Verhandlung im Wege der Videokonferenz bildet", detail)
        self.assertIn('<section class="rs" id="RS0133230">', detail)

    def test_mutation_zaehlung(self) -> None:
        # ein Listenpunkt mehr im HTML als in der Quelle: die Seite bleibt unverändert
        mut = self.html.replace("</ul>", "<li>Extra</li></ul>", 1)
        neu, ausgang = rs.seite_ersetzen(mut, self.m, self.daten.seite_von)
        self.assertEqual((neu, ausgang), (mut, "Zählung"))

    def test_mutation_nummer_fehlt(self) -> None:
        mut = self.html.replace("RS0133231", "RS9999999")
        neu, ausgang = rs.seite_ersetzen(mut, self.m, self.daten.seite_von)
        self.assertEqual((neu, ausgang), (mut, "Prüfung"))

    def test_mutation_nummer_falsch(self) -> None:
        # Die Nummer im Text des Listenpunkts ist eine andere, die ECLI dahinter (mit der alten Nummer) bleibt: darf nicht durchgehen
        mut = self.html.replace("<strong>RS0133231</strong>", "<strong>RS0133299</strong>")
        self.assertNotEqual(mut, self.html)
        self.assertIn("ECLI:AT:OGH0002:2020:RS0133231", mut)
        neu, ausgang = rs.seite_ersetzen(mut, self.m, self.daten.seite_von)
        self.assertEqual((neu, ausgang), (mut, "Prüfung"))
        # eine Nummer mehr im HTML als in der Quelle
        mut = self.html.replace("<strong>RS0133231</strong>", "<strong>RS0133231</strong> und RS0133299")
        self.assertEqual(rs.seite_ersetzen(mut, self.m, self.daten.seite_von)[1], "Prüfung")
        # die ECLI einer Zeile fehlt im HTML
        mut = self.html.replace("ECLI:AT:OGH0002:2020:RS0133231", "ECLI:AT:OGH0002:2020:RS0133230")
        self.assertEqual(rs.seite_ersetzen(mut, self.m, self.daten.seite_von)[1], "Prüfung")

    def test_ohne_ueberschrift_oder_liste(self) -> None:
        self.assertEqual(rs.seite_ersetzen("<p>nichts</p>", self.m, self.daten.seite_von)[1], "keine Überschrift")
        self.assertEqual(rs.seite_ersetzen('<h2 id="Rechtsprechung">R</h2><p>x</p>', self.m, self.daten.seite_von)[1], "keine Liste")

    def test_docs_umstellen_und_css(self) -> None:
        docs = Path(tempfile.mkdtemp(prefix="rs-docs-"))
        self.addCleanup(shutil.rmtree, docs)
        (docs / "AustrianLawLean" / "ZPO").mkdir(parents=True)
        (docs / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.html").write_text(self.html, encoding="utf-8")
        (docs / "style.css").write_text("body{}", encoding="utf-8")
        z = rs.docs_umstellen(docs, self.daten)
        self.assertEqual((z["module_umgestellt"], z["module_unveraendert"], z["punkte_umgestellt"], z["punkte_unveraendert"]), (1, 0, 5, 1))
        self.assertEqual(z["umgestellt"], {MODUL})
        self.assertIn(".rs-tabelle", (docs / "style.css").read_text(encoding="utf-8"))
        self.assertIn("1 Module mit Tabelle", rs.zaehlung_text(self.daten, z))

    def test_rechtssatz_in_zwei_modulen_ein_eintrag(self) -> None:
        zweites = modul_text("* § 595, OGH **RS0133230** (`ECLI:AT:OGH0002:2020:RS0133230`, 18ONc3/20s; 2020-07-23): »Kurz.« Einordnung: Andere Einordnung im zweiten Modul.")
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Zweites.lean", zweites))
        self.addCleanup(shutil.rmtree, w)
        d = rs.lade(w)
        self.assertEqual(len(d.gesetze), 1)
        en = d.gesetze[0].eintraege["RS0133230"]
        self.assertEqual(len(en.vorkommen), 2)
        self.assertEqual(en.wortlaut, "Die Durchführung einer Verhandlung im Wege der Videokonferenz bildet im Schiedsverfahren auch dann keinen "
                                      "Ablehnungsgrund, wenn sich eine Partei dagegen ausgesprochen hat.")   # der längere Wortlaut gilt
        detail = rs.seiten_html(d, lambda v: v.anker)[0]["body"]
        self.assertEqual(detail.count('id="RS0133230"'), 1)
        self.assertIn("Andere Einordnung im zweiten Modul.", detail)
        self.assertIn("§ 594, § 595", detail)
        self.assertEqual(d.module[1].ids, [["rs-RS0133230"]])

    def test_gleiche_nummer_zweimal_im_modul_eigene_zeilen(self) -> None:
        m = modul_text("* § 595, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`): »A.« Einordnung: Eins.",
                       "* § 596, OGH **RS0111662** (`ECLI:AT:OGH0002:1999:RS0111662`): »A.« Einordnung: Zwei.")
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Doppelt.lean", m))
        self.addCleanup(shutil.rmtree, w)
        d = rs.lade(w)
        doppelt = next(x for x in d.module if x.name.endswith("Doppelt"))
        self.assertEqual(doppelt.ids, [["rs-RS0111662"], ["rs-RS0111662-2"]])


class HtmlFormenTest(unittest.TestCase):
    """Sonderformen der doc-gen4-Seite: verschachtelte und mehrere Listen, `<h3>`, lose Liste, abweichende Überschrift."""

    PUNKT_A = "§ 5, OGH **RS0010001** (`ECLI:AT:OGH0002:1990:RS0010001`): »Erster Text.« Einordnung: Erste Einordnung zum Fall."
    PUNKT_B = "§ 6, OGH **RS0010002** (`ECLI:AT:OGH0002:1991:RS0010002`): »Zweiter Text.« Einordnung: Zweite Einordnung zum Fall."

    def setUp(self) -> None:
        self.w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean", ("AustrianLawLean/ZPO/Sonder.lean", ""))
        self.addCleanup(shutil.rmtree, self.w)

    def modul(self, quelle: str) -> tuple[rs.Daten, rs.Modul]:
        (self.w / "AustrianLawLean" / "ZPO" / "Sonder.lean").write_text(quelle, encoding="utf-8")
        d = rs.lade(self.w)
        return d, next(m for m in d.module if m.name.endswith("Sonder"))

    @staticmethod
    def seite(mitte: str, ueberschrift: str = '<h2 id="Rechtsprechung" class="markdown-heading">Rechtsprechung</h2>') -> str:
        return f"<html><body><p>Davor.</p>{ueberschrift}<p>Abgefragt.</p>{mitte}<h2 id=\"Spannungen\">Spannungen</h2><p>Danach.</p></body></html>"

    def test_verschachtelte_liste_bleibt_unveraendert(self) -> None:
        d, m = self.modul(modul_text("* " + self.PUNKT_A, "* Punkt mit Unterpunkt", "  * innen eins", "  * innen zwei"))
        h = self.seite(f"<ul><li>{self.PUNKT_A}</li><li>Punkt mit Unterpunkt<ul><li>innen eins</li><li>innen zwei</li></ul></li></ul>")
        neu, ausgang = rs.seite_ersetzen(h, m, d.seite_von)
        self.assertEqual(ausgang, "teilweise")
        self.assertEqual(neu.count("<tr id="), 1)
        self.assertIn("<ul><li>Punkt mit Unterpunkt<ul><li>innen eins</li><li>innen zwei</li></ul></li></ul>", neu)
        self.assertEqual(neu.count("<ul>"), 2)

    def test_zwei_listen_im_abschnitt(self) -> None:
        d, m = self.modul("/-!\n## Rechtsprechung\n\nEins.\n\n* " + self.PUNKT_A + "\n\nZwischentext.\n\n* " + self.PUNKT_B + "\n* Hinweis ohne Nummer\n-/\n")
        h = self.seite(f"<ul><li>{self.PUNKT_A}</li></ul><p>Zwischentext.</p><ul><li>{self.PUNKT_B}</li><li>Hinweis ohne Nummer</li></ul>")
        neu, ausgang = rs.seite_ersetzen(h, m, d.seite_von)
        self.assertEqual(ausgang, "teilweise")
        self.assertEqual(neu.count("<tr id="), 2)
        self.assertIn("<p>Zwischentext.</p>", neu)
        self.assertIn("<li>Hinweis ohne Nummer</li>", neu)
        self.assertIn("<p>Danach.</p>", neu)

    def test_h3_im_abschnitt(self) -> None:
        d, m = self.modul("/-!\n## Rechtsprechung\n\nEins.\n\n### Zum Unterabschnitt\n\n* " + self.PUNKT_A + "\n-/\n")
        neu, ausgang = rs.seite_ersetzen(self.seite(f'<h3 id="x">Zum Unterabschnitt</h3><ul><li>{self.PUNKT_A}</li></ul>'), m, d.seite_von)
        self.assertEqual(ausgang, "umgestellt")
        self.assertIn('<h3 id="x">Zum Unterabschnitt</h3>', neu)
        self.assertIn('<h2 id="Spannungen">', neu)

    def test_lose_liste(self) -> None:
        d, m = self.modul("/-!\n## Rechtsprechung\n\nEins.\n\n* " + self.PUNKT_A + "\n\n* " + self.PUNKT_B + "\n-/\n")
        neu, ausgang = rs.seite_ersetzen(self.seite(f"<ul><li><p>{self.PUNKT_A}</p></li><li><p>{self.PUNKT_B}</p></li></ul>"), m, d.seite_von)
        self.assertEqual((ausgang, neu.count("<tr id=")), ("umgestellt", 2))
        self.assertNotIn("<li><p>", neu)

    def test_geordnete_liste_bleibt(self) -> None:
        d, m = self.modul(modul_text("* " + self.PUNKT_A))
        h = self.seite(f"<ol><li>{self.PUNKT_A}</li></ol>")
        self.assertEqual(rs.seite_ersetzen(h, m, d.seite_von), (h, "geordnete Liste"))

    def test_abweichende_ueberschrift(self) -> None:
        q = "/-!\n## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)\n\nEins.\n\n* " + self.PUNKT_A + "\n-/\n"
        d, m = self.modul(q)
        self.assertEqual(len(m.punkte), 1)
        ueb = '<h2 id="Rechtsprechung-(Rechtssätze-des-VfGH,-gelesen-am-11.-Dezember-2026)" class="markdown-heading">Rechtsprechung (Rechtssätze des VfGH)</h2>'
        neu, ausgang = rs.seite_ersetzen(self.seite(f"<ul><li>{self.PUNKT_A}</li></ul>", ueb), m, d.seite_von)
        self.assertEqual((ausgang, neu.count("<tr id=")), ("umgestellt", 1))

    def test_vwgh_punkt_in_der_seite(self) -> None:
        gh = "**VwGH Ra 2025/16/0085** (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die Anführung genügt nicht.« Das Modell kennt es."
        d, m = self.modul(modul_text("* " + gh, "* " + self.PUNKT_A))
        h = self.seite(f"<ul><li><strong>VwGH Ra 2025/16/0085</strong> (ECLI:AT:VWGH:2025:RA2025160085.L01): »Die Anführung genügt nicht.« Das Modell kennt es.</li><li>{self.PUNKT_A}</li></ul>")
        neu, ausgang = rs.seite_ersetzen(h, m, d.seite_von)
        self.assertEqual((ausgang, neu.count("<tr id=")), ("umgestellt", 2))
        self.assertIn('<tr id="rs-vwgh-RA2025160085-L01">', neu)
        # die ECLI fehlt im HTML: Prüfung schlägt an
        h2 = h.replace("ECLI:AT:VWGH:2025:RA2025160085.L01", "ECLI:AT:VWGH:2025:RA2025160086.L01")
        self.assertEqual(rs.seite_ersetzen(h2, m, d.seite_von)[1], "Prüfung")


class LinkpruefungTest(unittest.TestCase):
    """`verify/check_links.py` kennt die neuen Anker: Detailseite → Zeile des Moduls und Modulseite → Detailseite."""

    def setUp(self) -> None:
        sys.path.insert(0, str(ROOT / "verify"))
        import check_links
        self.cl = check_links
        w = wurzel_mit(FIXTURE / "Durchfuehrung594.lean")
        self.addCleanup(shutil.rmtree, w)
        self.daten = rs.lade(w)
        self.m = self.daten.module[0]
        self.web = Path(tempfile.mkdtemp(prefix="rs-web-"))
        self.addCleanup(shutil.rmtree, self.web)
        (self.web / "index.html").write_text("<html><body>Start</body></html>", encoding="utf-8")
        for s in rs.seiten_html(self.daten, lambda v: v.anker):
            ziel = self.web / s["rel_url"]
            ziel.parent.mkdir(parents=True, exist_ok=True)
            ziel.write_text(f"<html><body>{s['body']}</body></html>", encoding="utf-8")
        (self.web / "rechtsprechung.html").write_text("<html><body>Übersicht</body></html>", encoding="utf-8")
        (self.web / "gesetze").mkdir()
        (self.web / "gesetze" / "zpo.html").write_text("<html><body>ZPO</body></html>", encoding="utf-8")
        self.quelle = lambda: rs.modul_anker(self.daten)

    def modulseite(self, mit_tabelle: bool = True) -> Path:
        html = (FIXTURE / "594-ausschnitt.html").read_text(encoding="utf-8")
        if mit_tabelle:
            html, _ = rs.seite_ersetzen(html, self.m, self.daten.seite_von)
        datei = self.web / "docs" / "AustrianLawLean" / "ZPO" / "Durchfuehrung594.html"
        datei.parent.mkdir(parents=True, exist_ok=True)
        datei.write_text(html, encoding="utf-8")
        return datei

    def test_mit_docs_alles_gut(self) -> None:
        self.modulseite()
        fehler, z = self.cl.pruefen(self.web, "/", None, self.quelle)
        self.assertEqual(fehler, [])
        self.assertEqual(z["Modul → Rechtsprechung"], 5)

    def test_mit_docs_ohne_tabelle_fehlen_die_anker(self) -> None:
        self.modulseite(mit_tabelle=False)
        fehler, _ = self.cl.pruefen(self.web, "/", None, self.quelle)
        self.assertTrue(any("#rs-RS0133230 fehlt" in f for f in fehler), fehler)

    def test_mit_docs_kaputter_link_der_modulseite(self) -> None:
        datei = self.modulseite()
        datei.write_text(datei.read_text(encoding="utf-8").replace("zpo.html#RS0133230", "zpo.html#RS0000000"), encoding="utf-8")
        fehler, _ = self.cl.pruefen(self.web, "/", None, self.quelle)
        self.assertTrue(any("Anker #RS0000000 fehlt" in f for f in fehler), fehler)

    def test_ohne_docs_gegen_die_zeilen_aus_den_lean_dateien(self) -> None:
        module = {"AustrianLawLean", MODUL}
        fehler, _ = self.cl.pruefen(self.web, "/", (module, {}), self.quelle)
        self.assertEqual(fehler, [])
        # ein Anker, den die Tabelle nicht hat
        (self.web / "rechtsprechung" / "zpo.html").write_text(
            f'<html><body><a href="../docs/AustrianLawLean/ZPO/Durchfuehrung594.html#rs-RS1111111">x</a></body></html>', encoding="utf-8")
        fehler, _ = self.cl.pruefen(self.web, "/", (module, {}), self.quelle)
        self.assertTrue(any("rs-RS1111111" in f for f in fehler), fehler)


class RepoTest(unittest.TestCase):
    """Die Rechtsprechung des ganzen Repositorys: Querverweise und Größe."""

    @classmethod
    def setUpClass(cls) -> None:
        cls.daten = rs.lade(ROOT)
        cls.seiten = {s["rel_url"]: s["body"] for s in rs.seiten_html(cls.daten, lambda v: v.anker)}

    def test_zaehlung_wie_erwartet(self) -> None:
        q = rs.zaehlung(self.daten.module)
        self.assertGreater(q["module"], 2000)
        self.assertGreater(q["eintraege_umgestellt"], 5800)   # Ratsche nach unten: Parser verliert keine Formate
        self.assertGreater(q["eintraege_gerichtshof"], 90)
        self.assertEqual(sum(q["gruende"].values()), q["eintraege_unveraendert"])   # jeder Rest hat einen Grund
        self.assertEqual(q["eintraege_umgestellt"] + q["eintraege_unveraendert"], q["eintraege"])

    def test_jeder_link_hat_ziel(self) -> None:
        anker_je_seite = {pfad: set(re.findall(r'\sid="([^"]+)"', body)) for pfad, body in self.seiten.items()}
        modul_anker = rs.modul_anker(self.daten)
        # Modul → Detailseite
        for m in self.daten.module:
            for gruppe in m.saetze:
                for s in gruppe or []:
                    pfad = self.daten.seite_von(m.gesetz, s.nr)
                    self.assertIn(pfad, self.seiten)
                    self.assertIn(s.nr, anker_je_seite[pfad], f"{m.name} {s.nr}")
        # Detailseite → Modul
        for pfad, body in self.seiten.items():
            ups = "../" * pfad.count("/")
            for modul, anker in re.findall(r'href="' + re.escape(ups) + r'docs/([A-Za-z0-9_/]+)\.html#([^"]+)"', body):
                self.assertIn(anker, modul_anker.get(modul.replace("/", "."), set()), f"{pfad}: {modul}#{anker}")
        # Verweise zwischen den Seiten der Webseite
        for pfad, body in self.seiten.items():
            ups = "../" * pfad.count("/")
            for ziel in re.findall(r'href="(?!https?:|#)([^"#]+)"', body):
                if ziel.startswith(ups + "docs/") or ziel.startswith("../gesetze/") or ziel.startswith(ups + "gesetze/"):
                    continue
                aufgeloest = posixpath.normpath(posixpath.join(posixpath.dirname(pfad), ziel))
                self.assertTrue(aufgeloest in self.seiten or aufgeloest == "rechtsprechung.html", f"{pfad}: {ziel}")

    def test_anker_auf_der_eigenen_seite(self) -> None:
        # Links wie href="#p-1267" müssen auf der Seite selbst ein Ziel haben (Blockseiten großer Gesetze!).
        for pfad, body in self.seiten.items():
            ids = set(re.findall(r'\sid="([^"]+)"', body))
            for a in re.findall(r'href="#([^"]+)"', body):
                self.assertIn(a, ids, f"{pfad}: #{a}")

    def test_anker_eindeutig_und_seiten_nicht_zu_gross(self) -> None:
        for pfad, body in self.seiten.items():
            ids = re.findall(r'\sid="([^"]+)"', body)
            self.assertEqual(len(ids), len(set(ids)), pfad)
            self.assertLess(len(body.encode("utf-8")), 700_000, pfad)
        pfade = [s.pfad for g in self.daten.gesetze for s in g.seiten]
        self.assertEqual(len(pfade), len(set(pfade)))

    def test_tabellen_ohne_wortlaut(self) -> None:
        # Kein Wortlaut in der Tabelle: weder in Anführungszeichen jeder Art (»« „“ ‚‘ ") noch als Abschrift (40 Zeichen gleich)
        for m in self.daten.module:
            if any(m.saetze):
                t = re.sub(r"<[^>]*>", "", html.unescape(rs.modul_tabelle(m, self.daten.seite_von, "../../../")))
                for z in "»«„“‚‘\"":
                    self.assertNotIn(z, t, m.name)

    def test_kurz_einordnung_ohne_abschrift_des_wortlauts(self) -> None:
        zeilen = 0
        for g in self.daten.gesetze:
            for en in g.eintraege.values():
                for v in en.vorkommen:
                    zeilen += 1
                    for z in "»«„“‚‘\"":
                        self.assertNotIn(z, v.satz.kurz, (v.modul.name, en.nr))
                    a = rs.normalisiert(v.satz.kurz)
                    for w in {en.wortlaut, v.satz.wortlaut}:
                        if w and a:
                            b = rs.normalisiert(w)
                            treffer = difflib.SequenceMatcher(None, a, b, autojunk=False).find_longest_match(0, len(a), 0, len(b))
                            self.assertLess(treffer.size, 40, (v.modul.name, en.nr, v.satz.kurz))
        self.assertGreater(zeilen, 7000)

    def test_kurz_nicht_mitten_in_klammer_und_ohne_bruchstueck(self) -> None:
        for m in self.daten.module:
            for gruppe in m.saetze:
                for s in gruppe or []:
                    self.assertEqual(s.kurz.count("("), s.kurz.count(")"), (m.name, s.nr, s.kurz))
                    self.assertFalse(s.kurz and (len(s.kurz) < 12 or s.kurz[0] in ")],;:" or rs.FRAGMENT_ANFANG.match(s.kurz)), (m.name, s.nr, s.kurz))

    def test_keine_nummer_geht_verloren(self) -> None:
        # Jede Nummer eines umgestellten Listenpunkts ist eine Zeile oder steht im Text der Einordnung (oder des Wortlauts) einer Zeile,
        # sonst bleibt der Punkt Liste.
        punkte = 0
        for m in self.daten.module:
            for p, gruppe in zip(m.punkte, m.saetze):
                if not gruppe:
                    continue
                punkte += 1
                sichtbar = {s.nr for s in gruppe}
                for s in gruppe:
                    sichtbar.update(rs.nummern_im_text(s.einordnung) + rs.nummern_im_text(s.wortlaut or ""))
                for n in rs.nummern_im_text(p.text):
                    self.assertIn(n, sichtbar, (m.name, n))
        self.assertGreater(punkte, 5800)

    def test_bau_auf_fremdem(self) -> None:
        # ABGB.BauAufFremdem: RS0009939 (Folgesatz „**RS0009939:** …“) ist eine eigene Zeile, RS0015108 hat nicht ihre Einordnung
        m = next(x for x in self.daten.module if x.name == "AustrianLawLean.ABGB.BauAufFremdem")
        zeilen = {s.nr: s for g in m.saetze for s in g or []}
        self.assertIn("RS0009939", zeilen)
        self.assertIn("RS0015108", zeilen)
        self.assertNotIn("RS0009939", zeilen["RS0015108"].einordnung)
        self.assertNotIn("Grundsatz", zeilen["RS0015108"].kurz)
        self.assertTrue(zeilen["RS0009939"].einordnung.startswith("Der Grundsatz, dass das Eigentum am Gebäude"))   # eigene Einordnung
        # Gruppen „je gelesen“: jede Nummer eine Zeile
        m = next(x for x in self.daten.module if x.name == "AustrianLawLean.ABGB.AngeldReugeld")
        self.assertTrue({"RS0014052", "RS0017740"} <= {s.nr for g in m.saetze for s in g or []})

    def test_alle_ueberschriften_erfasst(self) -> None:
        # jede Lean-Datei mit einer Überschrift „## Rechtsprechung …“ ist ein Modul des Parsers (auch die Varianten mit Zusatz)
        mit = sorted(f.relative_to(ROOT).as_posix() for f in (ROOT / "AustrianLawLean").rglob("*.lean")
                     if re.search(r"^## Rechtsprechung\b", f.read_text(encoding="utf-8"), re.M))
        self.assertEqual(mit, sorted(m.datei for m in self.daten.module))
        varianten = [m for m in self.daten.module
                     if re.search(r"^## Rechtsprechung\b.+$", (ROOT / m.datei).read_text(encoding="utf-8"), re.M)]
        self.assertGreaterEqual(len(varianten), 15)

    def test_gerichtshof_zeilen(self) -> None:
        gh = [(m, s) for m in self.daten.module for g in m.saetze for s in g or [] if rs.ohne_rechtssatznummer(s.nr)]
        self.assertGreater(len(gh), 90)
        for m, s in gh:
            self.assertIn(s.gericht, ("VwGH", "VfGH"), (m.name, s.nr))
            self.assertTrue(s.ecli and s.wortlaut and s.anzeige, (m.name, s.nr))
            self.assertEqual(s.nr.split("-")[0], s.gericht.lower())

    def test_kurz_einordnung_laenge(self) -> None:
        for m in self.daten.module:
            for gruppe in m.saetze:
                for s in gruppe or []:
                    self.assertLessEqual(len(s.kurz), rs.KURZ_MAX + 1, (m.name, s.nr))

    def test_grosse_gesetze_geteilt(self) -> None:
        zpo = self.daten.nach_ordner["ZPO"]
        self.assertTrue(zpo.uebersicht)
        self.assertIn("rechtsprechung/zpo.html", self.seiten)
        self.assertEqual(sum(len(s.eintraege) for s in zpo.seiten), len(zpo.eintraege))   # nichts geht verloren
        kleines = self.daten.nach_ordner["AVG"]
        self.assertFalse(kleines.uebersicht)
        self.assertEqual(kleines.seiten[0].pfad, "rechtsprechung/avg.html")


if __name__ == "__main__":
    unittest.main(verbosity=1)
