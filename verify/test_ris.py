#!/usr/bin/env python3
"""Offline-Tests für tools/ris.py und Konsistenzprüfung von stand.json.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_ris.py
"""

import contextlib
import datetime
import io
import json
import os
import re
import sys
import tempfile
import unittest
from unittest import mock

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))

import ris  # noqa: E402
import hoeflich  # noqa: E402


def _bgbl_doc(teil: str, nr: str, datum: str, kurztitel: str, titel: str | None = None) -> dict:
    return {
        "Data": {
            "Metadaten": {
                "Allgemein": {"DokumentUrl": f"https://www.ris.bka.gv.at/{nr}"},
                "Bundesrecht": {
                    "Kurztitel": kurztitel,
                    "Titel": titel or kurztitel,
                    "Eli": f"https://www.ris.bka.gv.at/eli/{nr}",
                    "BgblAuth": {
                        "Teil": teil,
                        "Bgblnummer": nr,
                        "Ausgabedatum": datum,
                        "Typ": "BG" if teil == "Teil1" else "Verordnung",
                    },
                },
            }
        }
    }


# Übergangsparagraphen aus Änderungsgesetzen mit derselben Bezeichnung wie ein Paragraph des Stammgesetzes:
# WGG § 16 (aus BGBl. Nr. 340/1987) und § 29 (aus BGBl. Nr. 827/1992). Ebenso Paragraphen, deren Nummer der Gesetzgeber zweimal vergeben hat.
UEBERGANGSPARAGRAPHEN = {
    (None, "10011509", "§", "16"): {"NOR40030013", "NOR12162006"},
    (None, "10011509", "§", "29"): {"NOR12154549", "NOR12162008"},
    # LiegTeilG §§ 7 und 8: daneben die §§ 7 und 8 aus dRGBl. I S 216/1944
    (None, "10001787", "§", "7"): {"NOR12023813", "NOR12160185"},
    (None, "10001787", "§", "8"): {"NOR12023814", "NOR12160186"},
    # JN § 16: daneben § 16 aus BGBl. Nr. 20/1949
    (None, "10001697", "§", "16"): {"NOR40243721", "NOR12160151"},
    # AußStrG § 207s: 2025 zweimal vergeben (BGBl. I Nr. 25/2025 zu § 128 Abs 3, BGBl. I Nr. 50/2025 zu § 146 Abs 4), beide in Geltung
    (None, "20003047", "§", "207s"): {"NOR40270044", "NOR40271291"},
    # B-KUVG § 222: zweimal vergeben, beide in Geltung
    (None, "10008215", "§", "222"): {"NOR40106827", "NOR40114680"},
}


class TestRisTools(unittest.TestCase):
    def test_judikatur_params_suchworte(self):
        p = ris.judikatur_params(None, "bewegliches System", "Justiz", 10)
        self.assertEqual(p["Suchworte"], "bewegliches System")
        self.assertNotIn("Norm", p)
        p = ris.judikatur_params("ABGB §879", None, "Justiz", 10)
        self.assertEqual(p["Norm"], "ABGB §879")
        self.assertNotIn("Suchworte", p)
        p = ris.judikatur_params("ABGB §879", "sittenwidrig", "Vwgh", 10)
        self.assertEqual((p["Norm"], p["Suchworte"], p["Applikation"]), ("ABGB §879", "sittenwidrig", "Vwgh"))

    def test_judikatur_suchworte_ohne_norm(self):
        """`judikatur` ohne Norm, nur mit Suchworten: Abfrage ohne `Norm`, Kopfzeile nennt die Suchworte; ohne beides bricht das Werkzeug ab."""
        gesehen = {}

        def falsche_abfrage(endpunkt, params):
            gesehen.update(params, endpunkt=endpunkt)
            return 0, []

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            self.assertEqual(ris.main(["judikatur", "--suchworte", "bewegliches System", "--gericht", "Vwgh", "--anzahl", "20"]), 0)
        self.assertEqual((gesehen["endpunkt"], gesehen["Applikation"], gesehen["DokumenteProSeite"]), ("Judikatur", "Vwgh", "Twenty"))
        self.assertEqual(gesehen["Suchworte"], "bewegliches System")
        self.assertNotIn("Norm", gesehen)
        self.assertIn("Suchworte 'bewegliches System' (Vwgh)", out.getvalue())
        self.assertNotIn("Norm '", out.getvalue())
        with contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit):
                ris.main(["judikatur"])

    def test_judikatur_entscheidungstexte(self):
        """`--entscheidungstexte` setzt den Parameter der OGD-API; ohne die Option fehlt er, und die Ausgabe sagt, worin gesucht wurde."""
        schluessel = "Dokumenttyp.SucheInEntscheidungstexten"

        def lauf(*argv):
            gesehen, out = {}, io.StringIO()

            def falsche_abfrage(endpunkt, params):
                gesehen.update(params)
                return 0, []

            with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
                self.assertEqual(ris.main(["judikatur", *argv]), 0)
            return gesehen, out.getvalue()

        for argv in (["--suchworte", "Überbot"], ["EO §196"]):
            with self.subTest(argv=argv):
                p, text = lauf(*argv, "--entscheidungstexte")
                self.assertEqual(p[schluessel], "true")
                self.assertIn("Gesucht in den Entscheidungstexten", text)
                p, text = lauf(*argv)
                self.assertNotIn(schluessel, p)
                self.assertIn("nur in den Rechtssätzen", text)
        # das Bundesverwaltungsgericht hat im RIS keine Rechtssätze: kein irreführender Hinweis
        self.assertNotIn("Gesucht", lauf("--suchworte", "Überbot", "--gericht", "Bvwg")[1])

    def test_judikatur_entscheidungstexte_mit_norm_warnt(self):
        """Norm mit `--entscheidungstexte` warnt nur bei der Justiz; gesucht wird trotzdem."""

        def fehlerausgabe(*argv):
            gesehen, err = {}, io.StringIO()

            def falsche_abfrage(endpunkt, params):
                gesehen.update(params)
                return 0, []

            with (mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(io.StringIO()),
                  contextlib.redirect_stderr(err)):
                self.assertEqual(ris.main(["judikatur", *argv]), 0)
            return gesehen, err.getvalue()

        p, text = fehlerausgabe("ZPO §569", "--entscheidungstexte")
        self.assertEqual(p["Norm"], "ZPO §569")
        self.assertIn("Warnung", text)
        for argv in (["ZPO §569"], ["--suchworte", "Werktag", "--entscheidungstexte"],
                     ["ABGB §903", "--entscheidungstexte", "--gericht", "Vwgh"]):
            with self.subTest(argv=argv):
                self.assertEqual(fehlerausgabe(*argv)[1], "")

    def test_norm_nummer(self):
        self.assertEqual(ris.norm_nummer("§ 11a"), "11a")
        self.assertEqual(ris.norm_nummer("Art. 44"), "44")
        self.assertEqual(ris.norm_nummer("Artikel 15"), "15")
        self.assertEqual(ris.norm_nummer("§ 33"), "33")
        self.assertEqual(ris.norm_nummer("Art. 1 § 20"), "art1§20")
        self.assertEqual(ris.norm_nummer("Art. 2 § 20"), "art2§20")
        self.assertNotEqual(ris.norm_nummer("Art. 1 § 20"), ris.norm_nummer("Art. 2 § 20"))

    def test_klassifiziere_bgbl_erkennt_aktualisierung_und_neues_gesetz(self):
        cfg = {
            "normen": [
                {
                    "kurz": "MRG",
                    "dateien": ["AustrianLawLean/MRG/Mietvertrag.lean"],
                },
                {
                    "kurz": "EStG 1988",
                    "dateien": [
                        "AustrianLawLean/EStG/Tarif.lean",
                        "AustrianLawLean/EStG/Absetzbetraege.lean",
                    ],
                },
                {
                    "kurz": "WrJSchG 2002",
                    "land": "Wien",
                    "dateien": ["AustrianLawLean/WrJSchG/Verbote.lean"],
                },
            ]
        }
        docs = [
            _bgbl_doc("Teil1", "BGBl. I Nr. 101/2026", "2026-12-01",
                      "Änderung des Mietrechtsgesetzes und des ABGB",
                      "Bundesgesetz, mit dem das Mietrechtsgesetz geändert wird"),
            _bgbl_doc("Teil1", "BGBl. I Nr. 102/2026", "2026-12-02",
                      "Zeitungszustellungs-Förderungsgesetz – ZZFG",
                      "Bundesgesetz über die Förderung der Zeitungszustellung"),
            _bgbl_doc("Teil1", "BGBl. I Nr. 103/2026", "2026-12-02",
                      "Änderung des Schulunterrichtsgesetzes"),
            _bgbl_doc("Teil2", "BGBl. II Nr. 260/2026", "2026-08-31",
                      "Inflationsanpassungsverordnung 2027",
                      "Verordnung zum Einkommensteuergesetz 1988"),
        ]
        t1 = ris.klassifiziere_bgbl(docs, cfg, teil="1")
        self.assertEqual(len(t1), 3)
        self.assertEqual(t1[0]["art"], "aktualisierung")
        self.assertEqual(t1[0]["betrifft"], ["MRG"])
        self.assertEqual(t1[0]["dateien"], ["AustrianLawLean/MRG/Mietvertrag.lean"])
        self.assertEqual(t1[1]["art"], "neues_gesetz")
        self.assertEqual(t1[2]["art"], "novelle_unmodelliert")

        alle = ris.klassifiziere_bgbl(docs, cfg, teil="alle")
        self.assertEqual(len(alle), 4)
        self.assertEqual(alle[3]["art"], "aktualisierung")
        self.assertEqual(alle[3]["betrifft"], ["EStG 1988"])

    def test_uebergangsparagraphen_brauchen_die_dokumentnummer(self):
        """`p16`/`p29` beim WGG sind zweimal bezeichnet: ohne Dokumentnummer mehrdeutig, mit ihr je die richtige Bestimmung."""
        sys.path.insert(0, os.path.join(ROOT, "tools"))
        import saetze  # noqa: E402
        for (_, g, _, nummer), nors in UEBERGANGSPARAGRAPHEN.items():
            with self.assertRaises(saetze.Mehrdeutig):
                saetze.aufloesen(g, f"p{nummer}")
            for nor in nors:
                self.assertEqual(saetze.aufloesen(g, f"p{nummer}@{nor}"), (nor, f"p{nummer}@{nor}"))
            with self.assertRaises(saetze.TextFehlt):
                saetze.aufloesen(g, f"p{nummer}@NOR40216869")  # § 8, nicht § 16 oder § 29

    def test_stand_json_konsistent(self):
        import stand_daten
        cfg = stand_daten.laden(ROOT)

        self.assertIn("stand", cfg)
        self.assertIn("normen", cfg)
        gesehen: dict[tuple, set[str]] = {}
        ausser: dict[tuple, set] = {}
        nor_re = re.compile(r"^(NOR|L[A-Z]{2})[0-9]{5,}$")
        sys.path.insert(0, os.path.join(ROOT, "tools"))
        import saetze  # noqa: E402
        for n in cfg["normen"]:
            self.assertRegex(n["dokumentnummer"], nor_re, f"Ungültige Dokumentnummer: {n}")
            schluessel = (n.get("land"), n["gesetzesnummer"], n["art"], n["nummer"])
            if schluessel in gesehen:
                # gleiche Bezeichnung zweimal nur bei Artikeln verschiedener Änderungsgesetze (ABGB „Art. 10“, „Art. 18 § 3“; AGENTS.md 3d):
                # Bund, Artikel, andere Dokumentnummer, und wenn die Gesamtfassung offline vorliegt, hat sie die Bezeichnung mehrmals
                gf_n = sum(1 for b, _ in saetze.gf_bloecke(n["gesetzesnummer"]) if b == saetze.norm_pid(n))
                erlaubt = (not n.get("land") and n["art"].startswith("Art") and n["dokumentnummer"] not in gesehen[schluessel]
                           and (gf_n > 1 or saetze._gf(n["gesetzesnummer"]) is None))
                # oder verschiedene historische Fassungen eines außer Kraft getretenen Gesetzes (Gruppen, AGENTS.md 3d): andere
                # Dokumentnummer, jeder Eintrag mit eigenem ausser_kraft-Datum
                erlaubt = erlaubt or (n["dokumentnummer"] not in gesehen[schluessel] and n.get("ausser_kraft")
                                      and None not in ausser[schluessel] and n["ausser_kraft"] not in ausser[schluessel])
                # oder ein Übergangsparagraph eines Änderungsgesetzes, der im RIS unter derselben schlichten Bezeichnung neben dem
                # Paragraphen des Stammgesetzes steht; nur die einzeln genannten Dokumente (Stellenschlüssel dann mit `@NOR…`)
                erlaubt = erlaubt or (n["dokumentnummer"] not in gesehen[schluessel]
                                      and {n["dokumentnummer"], *gesehen[schluessel]} == UEBERGANGSPARAGRAPHEN.get(schluessel))
                self.assertTrue(erlaubt, f"Doppelter Eintrag in stand.json: {schluessel}")
            gesehen.setdefault(schluessel, set()).add(n["dokumentnummer"])
            ausser.setdefault(schluessel, set()).add(n.get("ausser_kraft"))
            for df in n.get("dateien", []):
                voll = os.path.join(ROOT, df)
                self.assertTrue(os.path.isfile(voll), f"Datei aus stand.json fehlt: {df}")

        for j in cfg.get("judikatur", []):
            for df in j.get("dateien", []):
                voll = os.path.join(ROOT, df)
                self.assertTrue(os.path.isfile(voll), f"Judikatur-Datei aus stand.json fehlt: {df}")

    def test_gruppierte_gesetze_und_lokale_suche(self):
        cfg = {
            "normen": [
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "3"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "7"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "17"},
                {"kurz": "EStG 1988", "gesetzesnummer": "10004570", "art": "§", "nummer": "33"},
            ],
            "abdeckung": [
                {"kurz": "WrJSchG 2002", "land": "Wien", "gesetzesnummer": "20000267"},
            ],
        }
        gr = ris.gruppierte_gesetze(cfg)
        self.assertIn((None, "10002296"), gr)
        self.assertIn(("Wien", "20000267"), gr)
        self.assertNotIn((None, "10004570"), gr)

        docs = [
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40194040"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "§ 3",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 117/2017",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40045767"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 44",
                                "Inkrafttretensdatum": "2004-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 100/2003",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR40198599"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 1 § 20",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 153/2017",
                            }
                        },
                    }
                }
            },
            {
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "NOR99999999"},
                        "Bundesrecht": {
                            "BrKons": {
                                "ArtikelParagraphAnlage": "Art. 2 § 20",
                                "Inkrafttretensdatum": "2018-01-01",
                                "Kundmachungsorgan": "BGBl. I Nr. 153/2017",
                            }
                        },
                    }
                }
            },
        ]
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "§", "3")["nor"], "NOR40194040")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art", "44")["nor"], "NOR40045767")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 1 §", "20")["nor"], "NOR40198599")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 2 §", "20")["nor"], "NOR99999999")
        # Seit Dezember 2026 schreibt das RIS bei manchen Gesetzen „Art. 1 § 20“ statt „§ 20“: ohne genauen
        # Treffer wird bei mehreren Artikeln Art. 1 genommen, bei einem einzigen Paragraphen dieser.
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "§", "20")["nor"], "NOR40198599")
        self.assertEqual(ris.norm_in_gesetz_suchen(docs, "Art. 3 §", "20"), None)
        umnummeriert = [docs[3]]  # nur „Art. 2 § 20“ vorhanden, gesucht „Art. 1 § 20“
        self.assertEqual(ris.norm_in_gesetz_suchen(umnummeriert, "Art. 1 §", "20")["nor"], "NOR99999999")
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "Art", "20"))
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "§", "44"))
        self.assertIsNone(ris.norm_in_gesetz_suchen(docs, "Art", "3"))

    def test_norm_schluessel(self):
        self.assertEqual(ris.norm_schluessel("ABGB §367"), ris.norm_schluessel("ABGB § 367"))
        self.assertEqual(ris.norm_schluessel("abgb  §  367"), ris.norm_schluessel("ABGB § 367"))
        self.assertEqual(ris.norm_schluessel("EStG 1988 §33"), ris.norm_schluessel("EStG 1988 § 33"))
        self.assertEqual(ris.norm_schluessel("B-VG Art44"), ris.norm_schluessel("B-VG Art 44"))
        self.assertEqual(ris.norm_schluessel("B-VG Art. 44"), ris.norm_schluessel("B-VG Artikel 44"))
        self.assertEqual(ris.norm_schluessel("AngG Art. 1 § 20"), ris.norm_schluessel("AngG Art1 §20"))
        self.assertEqual(ris.norm_schluessel("UIG §4"), ris.norm_schluessel("UIG § 4"))
        self.assertEqual(ris.norm_schluessel("EisbBFG §9"), ris.norm_schluessel("EisbBFG § 9"))
        self.assertEqual(ris.norm_schluessel("UIG § 6 Abs 1 Z 4"), ris.norm_schluessel("UIG §6 Abs1 Z4"))
        self.assertEqual(ris.norm_schluessel("UWG Anl. 1"), ris.norm_schluessel("UWG Anlage 1"))
        # Kein falscher Präfix-Treffer
        self.assertNotEqual(ris.norm_schluessel("ABGB § 3"), ris.norm_schluessel("ABGB § 33"))
        self.assertNotEqual(ris.norm_schluessel("UIG § 6"), ris.norm_schluessel("UIG §6 Abs1 Z4"))

    def test_judikatur_norm_passt(self):
        self.assertTrue(ris.judikatur_norm_passt("UIG §6", "UIG § 6"))
        self.assertTrue(ris.judikatur_norm_passt("UIG §6 Abs1 Z4", "UIG § 6"))
        self.assertTrue(ris.judikatur_norm_passt("UIG §6 Abs1 Z4", "UIG § 6 Abs. 1 Z 4"))
        self.assertFalse(ris.judikatur_norm_passt("UIG §6a", "UIG § 6"))
        self.assertFalse(ris.judikatur_norm_passt("UIG §60", "UIG § 6"))
        self.assertFalse(ris.judikatur_norm_passt("UIG §6", "UIG § 6 Abs 1"))

    def test_judikatur_meldung(self):
        # Realistischer OGH-Rechtssatz (RS0042656): letzter Eintrag in Justiz.Entscheidungstexte ist die
        # Auslöser-Entscheidung (8 ObA 13/26h vom 2026-06-24), obwohl jd["Entscheidungsdatum"] das
        # Maximum (2026-06-25 von 9 ObA 30/26s) trägt.
        ogh_rs = {
            "Dokumenttyp": "Rechtssatz",
            "Geschaeftszahl": {"item": "5Ob105/90; 9ObA30/26s; 1Ob179/25t; 8ObA13/26h"},
            "Entscheidungsdatum": "2026-06-25",
            "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1990:RS0042656",
            "Justiz": {
                "Gericht": "OGH",
                "Entscheidungstexte": {
                    "item": [
                        {"Geschaeftszahl": "5 Ob 105/90", "Dokumenttyp": "Text", "Entscheidungsdatum": "1991-03-22"},
                        {"Geschaeftszahl": "9 ObA 30/26s", "Dokumenttyp": "Text", "Entscheidungsdatum": "2026-06-25"},
                        {"Geschaeftszahl": "1 Ob 179/25t", "Dokumenttyp": "Text", "Entscheidungsdatum": "2026-01-27"},
                        {"Geschaeftszahl": "8 ObA 13/26h", "Dokumenttyp": "Text", "Entscheidungsdatum": "2026-06-24"},
                    ]
                },
            },
        }
        m = ris.judikatur_meldung(ogh_rs)
        self.assertEqual(m, "Rechtssatz 8 ObA 13/26h, 2026-06-24, ECLI:AT:OGH0002:1990:RS0042656")
        self.assertNotIn("2026-06-25", m)
        self.assertNotIn("5 Ob 105/90", m)

        # Alternative Formate in Justiz.Entscheidungstexte (#text, String mit deutschem Datum, verschachteltes Dict)
        for et in (
            {"#text": "8 ObA 13/26h vom 24.06.2026"},
            "8 ObA 13/26h vom 24.06.2026 (T104)",
            {"Entscheidungstext": {"Geschaeftszahl": {"#text": "8 ObA 13/26h"}, "Entscheidungsdatum": {"#text": "24.06.2026"}}},
        ):
            m_var = ris.judikatur_meldung({
                "Dokumenttyp": "Rechtssatz",
                "Geschaeftszahl": "5Ob105/90; 8ObA13/26h",
                "Entscheidungsdatum": "2026-06-25",
                "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1990:RS0042656",
                "Justiz": {"Entscheidungstexte": {"item": [et]}},
            })
            self.assertEqual(m_var, "Rechtssatz 8 ObA 13/26h, 2026-06-24, ECLI:AT:OGH0002:1990:RS0042656")

        # Fallback ohne Entscheidungstexte (z. B. synthetische/reduzierte Metadaten): letzte GZ + Entscheidungsdatum
        fallback = ris.judikatur_meldung({
            "Dokumenttyp": "Rechtssatz",
            "Geschaeftszahl": "5Ob105/90; 1Ob2/95; 8ObA13/26h",
            "Entscheidungsdatum": "2026-06-25",
            "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1990:RS0042656",
        })
        self.assertEqual(fallback, "Rechtssatz 8ObA13/26h, 2026-06-25, ECLI:AT:OGH0002:1990:RS0042656")
        self.assertNotIn("5Ob105/90", fallback)

        # VfGH-Sammelverfahren: erste GZ entspricht der ECLI, weitere werden mit „ ua“ abgekürzt
        vfgh_joined = ris.judikatur_meldung({
            "Dokumenttyp": "Rechtssatz",
            "Geschaeftszahl": {"item": ["G141/2025", "G67/2025", "G81/2025", "G128/2025"]},
            "Entscheidungsdatum": "2026-10-06",
            "EuropeanCaseLawIdentifier": "ECLI:AT:VFGH:2026:G141.2025",
            "Vfgh": {"Gericht": "Verfassungsgerichtshof (VfGH)"},
        })
        self.assertEqual(vfgh_joined, "Rechtssatz G141/2025 ua, 2026-10-06, ECLI:AT:VFGH:2026:G141.2025")
        self.assertNotIn("G128/2025", vfgh_joined)

        # VfGH wenn erste GZ bereits auf „ua“ endet: kein doppeltes „ua“
        vfgh_ua = ris.judikatur_meldung({
            "Dokumenttyp": "Rechtssatz",
            "Geschaeftszahl": {"item": ["G179/2025 ua", "G193/2025 ua", "G177/2026 ua"]},
            "Entscheidungsdatum": "2026-10-07",
            "EuropeanCaseLawIdentifier": "ECLI:AT:VFGH:2026:G179.2025",
            "Vfgh": {"Gericht": "Verfassungsgerichtshof (VfGH)"},
        })
        self.assertEqual(vfgh_ua, "Rechtssatz G179/2025 ua, 2026-10-07, ECLI:AT:VFGH:2026:G179.2025")

        # Justiz-Entscheidungstext (kein Rechtssatz) mit verbundenen GZs: erste GZ + „ ua“
        et_joined = ris.judikatur_meldung({
            "Dokumenttyp": "Entscheidungstext",
            "Geschaeftszahl": "3Ob64/92; 3Ob65/92",
            "Entscheidungsdatum": "1993-04-28",
            "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1993:0030OB00064.92.0428.000",
            "Justiz": {"Gericht": "OGH"},
        })
        self.assertEqual(et_joined, "Entscheidungstext 3Ob64/92 ua, 1993-04-28, ECLI:AT:OGH0002:1993:0030OB00064.92.0428.000")

        # Fehlende ECLI: kein hässliches Komma am Ende
        ohne_ecli = ris.judikatur_meldung({
            "Dokumenttyp": "Entscheidungstext",
            "Geschaeftszahl": "Ra 2026/03/0012",
            "Entscheidungsdatum": "2026-06-25",
            "EuropeanCaseLawIdentifier": "",
        })
        self.assertEqual(ohne_ecli, "Entscheidungstext Ra 2026/03/0012, 2026-06-25")

    def _beispiel_stand_cfg(self) -> dict:
        return {
            "stand": "2026-06-01",
            "normen": [
                # 3 StGB-Normen (würden ungefiltert gruppiert als ganzes Gesetz geladen)
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "3", "dokumentnummer": "NOR40194040"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "7", "dokumentnummer": "NOR12029547"},
                {"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§", "nummer": "17", "dokumentnummer": "NOR12029557"},
                {"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": "367", "dokumentnummer": "NOR40070367"},
                {"kurz": "B-VG", "gesetzesnummer": "10000138", "art": "Art", "nummer": "44", "dokumentnummer": "NOR40045767"},
            ],
            "abdeckung": [
                {
                    "kurz": "WrJSchG 2002",
                    "land": "Wien",
                    "gesetzesnummer": "20000267",
                    "bestimmungen": {"§ 1": "modelliert"},
                }
            ],
            "judikatur": [
                {"norm": "ABGB §367", "gericht": "Justiz", "gesichtet": []},
                {"norm": "ABGB §367", "gericht": "Vwgh", "gesichtet": []},
                {"norm": "B-VG Art44", "gericht": "Vfgh", "gesichtet": []},
                {"norm": "EStG 1988 §33", "gericht": "Vwgh", "gesichtet": []},
            ],
            "offen": [],
        }

    def _stand_datei(self, cfg: dict) -> str:
        tmp = tempfile.NamedTemporaryFile("w", suffix=".json", encoding="utf-8", delete=False)
        try:
            json.dump(cfg, tmp, ensure_ascii=False, indent=2)
            tmp.write("\n")
        finally:
            tmp.close()
        self.addCleanup(lambda p=tmp.name: os.path.exists(p) and os.unlink(p))
        return tmp.name

    def _pruefe_stand_neubelegung(self, norm: dict, *fassungen,
                                 speichern: bool = False) -> tuple[str, list]:
        pfad = self._stand_datei({
            "stand": "2026-06-01", "normen": [norm], "judikatur": [], "offen": [],
        })
        ausgabe = io.StringIO()
        with mock.patch.object(ris, "fassung", side_effect=fassungen), \
                contextlib.redirect_stdout(ausgabe):
            args = ["stand", "--datei", pfad]
            if speichern:
                args.append("--speichern")
            self.assertEqual(ris.main(args), 0)
        with open(pfad, encoding="utf-8") as f:
            return ausgabe.getvalue(), json.load(f)["offen"]

    def test_stand_nummer_nach_aufhebung_nur_hinweis(self):
        norm = _norm("ABGB", "§", "184", gesetzesnummer="10001622",
                     dokumentnummer="NOR12017905", ausser_kraft="2013-01-31")
        neu = {"nor": "NOR40146796", "ab": "2013-02-01", "bis": "9999-01-01",
               "kundmachung": "BGBl. I Nr. 15/2013"}
        ausgabe, offen = self._pruefe_stand_neubelegung(norm, neu, speichern=True)
        self.assertIn("[INFO] Mögliche Neubelegung", ausgabe)
        self.assertIn("NOR40146796 ab 2013-02-01", ausgabe)
        self.assertIn("0 offen.", ausgabe)
        self.assertEqual(offen, [])

    def test_stand_nummer_neubelegung_bei_angekuendigter_fassung(self):
        norm = _norm("G", "§", "1", ausser_kraft="2090-01-01")
        alt = {"nor": norm["dokumentnummer"], "ab": "2000-01-01", "bis": "2090-01-01",
               "kundmachung": ""}
        neu = {"nor": "NOR40000002", "ab": "2090-01-02", "bis": "9999-01-01",
               "kundmachung": ""}
        ausgabe, _ = self._pruefe_stand_neubelegung(norm, alt, neu)
        self.assertIn("[INFO] Mögliche Neubelegung", ausgabe)
        self.assertNotIn("angekündigte Fassung", ausgabe)
        self.assertIn("0 offen.", ausgabe)

    def test_stand_gewoehnliche_fassung_bleibt_offen(self):
        neu = {"nor": "NOR40000003", "ab": "2024-01-01", "bis": "9999-01-01",
               "kundmachung": ""}
        for zusatz, beginn in (({}, "2024-01-01"),
                               ({"ausser_kraft": "2024-01-01"}, "2024-01-01"),
                               ({"ausser_kraft": "2024-01-01"}, None),
                               ({"ausser_kraft": "2013-01-31", "bekannt": ["NOR40146796"]},
                                "2024-01-01")):
            with self.subTest(zusatz=zusatz, beginn=beginn):
                norm = _norm("G", "§", "1", **zusatz)
                ausgabe, offen = self._pruefe_stand_neubelegung(
                    norm, {**neu, "ab": beginn}, speichern=True)
                self.assertIn("neue geltende Fassung", ausgabe)
                self.assertNotIn("Mögliche Neubelegung", ausgabe)
                self.assertEqual(len(offen), 1)

    def test_stand_bekannte_aufhebung_ohne_nachfolger(self):
        norm = _norm("G", "§", "1", ausser_kraft="2090-01-01")
        alt = {"nor": norm["dokumentnummer"], "ab": "2000-01-01", "bis": "2090-01-01",
               "kundmachung": ""}
        ausgabe, _ = self._pruefe_stand_neubelegung(norm, alt, None)
        self.assertIn("0 offen.", ausgabe)

    def test_stand_norm_filter_und_multi_gz_ecli(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        abfragen: list[tuple[str, dict]] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            abfragen.append((endpunkt, dict(params)))
            if endpunkt == "Bundesrecht":
                self.assertEqual(params["Gesetzesnummer"], "10001622")
                self.assertEqual(params["Abschnitt.Von"], "367")
                return 1, [{
                    "Data": {
                        "Metadaten": {
                            "Technisch": {"ID": "NOR40070367"},
                            "Bundesrecht": {
                                "BrKons": {
                                    "ArtikelParagraphAnlage": "§ 367",
                                    "Inkrafttretensdatum": "2006-01-01",
                                    "Kundmachungsorgan": "BGBl. I Nr. 120/2005",
                                }
                            },
                        }
                    }
                }]
            if endpunkt == "Judikatur":
                if params["Applikation"] == "Justiz":
                    return 1, [{
                        "Data": {
                            "Metadaten": {
                                "Technisch": {"ID": "JJR_19901122_OGH0002_0050OB00105_9000000_000"},
                                "Allgemein": {"Geaendert": "2026-06-25"},
                                "Judikatur": {
                                    "Dokumenttyp": "Rechtssatz",
                                    "Geschaeftszahl": {"item": "5Ob105/90; 9ObA30/26s; 1Ob179/25t; 8ObA13/26h"},
                                    "Entscheidungsdatum": "2026-06-25",
                                    "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1990:RS0042656",
                                    "Justiz": {
                                        "Gericht": "OGH",
                                        "Entscheidungstexte": {
                                            "item": [
                                                {"Geschaeftszahl": "5 Ob 105/90", "Entscheidungsdatum": "1991-03-22"},
                                                {"Geschaeftszahl": "9 ObA 30/26s", "Entscheidungsdatum": "2026-06-25"},
                                                {"Geschaeftszahl": "8 ObA 13/26h", "Entscheidungsdatum": "2026-06-24"},
                                            ]
                                        },
                                    },
                                },
                            }
                        }
                    }]
                return 0, []
            raise AssertionError(f"Unerwarteter Endpunkt: {endpunkt} {params}")

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            rc = ris.main(["stand", "--datei", pfad, "--norm", "ABGB §367"])

        self.assertEqual(rc, 0)
        # Keine Abfragen für StGB (gruppierte_gesetze) oder WrJSchG (abdeckung) oder EStG/B-VG
        self.assertEqual([e for e, _ in abfragen], ["Bundesrecht", "Judikatur", "Judikatur"])
        self.assertEqual([p["Applikation"] for e, p in abfragen if e == "Judikatur"], ["Justiz", "Vwgh"])
        self.assertTrue(all(p["Norm"] == "ABGB §367" for e, p in abfragen if e == "Judikatur"))

        text = out.getvalue()
        self.assertIn("ABGB § 367 (NOR40070367)", text)
        self.assertNotIn("Abdeckung:", text)
        self.assertNotIn("StGB", text)
        self.assertIn("Rechtssatz 8 ObA 13/26h, 2026-06-24, ECLI:AT:OGH0002:1990:RS0042656", text)
        self.assertIn("[JJR_19901122_OGH0002_0050OB00105_9000000_000@2026-06-25]", text)
        self.assertNotIn("5Ob105/90", text)
        self.assertNotIn("9 ObA 30/26s", text)

    def test_stand_gericht_filter_ueberspringt_normen_und_abdeckung(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        abfragen: list[tuple[str, dict]] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            abfragen.append((endpunkt, dict(params)))
            return 0, []

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            rc = ris.main(["stand", "--datei", pfad, "--gericht", "Vwgh"])

        self.assertEqual(rc, 0)
        self.assertEqual(len(abfragen), 2)
        self.assertTrue(all(e == "Judikatur" and p["Applikation"] == "Vwgh" for e, p in abfragen))
        self.assertEqual([p["Norm"] for _, p in abfragen], ["ABGB §367", "EStG 1988 §33"])
        text = out.getvalue()
        self.assertNotIn("Normen:", text)
        self.assertNotIn("Abdeckung:", text)
        self.assertIn("Rechtsprechung:", text)

    def test_stand_norm_und_gericht_kombiniert(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        abfragen: list[tuple[str, dict]] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            abfragen.append((endpunkt, dict(params)))
            if endpunkt == "Bundesrecht":
                return 1, [{
                    "Data": {
                        "Metadaten": {
                            "Technisch": {"ID": "NOR40070367"},
                            "Bundesrecht": {
                                "BrKons": {
                                    "ArtikelParagraphAnlage": "§ 367",
                                    "Inkrafttretensdatum": "2006-01-01",
                                    "Kundmachungsorgan": "BGBl. I Nr. 120/2005",
                                }
                            },
                        }
                    }
                }]
            return 0, []

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            rc = ris.main(["stand", "--datei", pfad, "--norm", "ABGB § 367", "--gericht", "Vwgh"])

        self.assertEqual(rc, 0)
        self.assertEqual([(e, p["Applikation"]) for e, p in abfragen], [("Bundesrecht", "BrKons"), ("Judikatur", "Vwgh")])

    def test_stand_filter_verbietet_speichern(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        with open(pfad, encoding="utf-8") as f:
            vorher = f.read()
        with mock.patch.object(ris, "abfrage", side_effect=AssertionError("Keine Abfrage erwartet")):
            with contextlib.redirect_stderr(io.StringIO()):
                with self.assertRaises(SystemExit) as cm:
                    ris.main(["stand", "--datei", pfad, "--norm", "ABGB § 367", "--speichern"])
                self.assertNotEqual(cm.exception.code, 0)
                with self.assertRaises(SystemExit) as cm2:
                    ris.main(["stand", "--datei", pfad, "--gericht", "Vwgh", "--speichern"])
                self.assertNotEqual(cm2.exception.code, 0)
                with self.assertRaises(SystemExit):
                    ris.stand(pfad, True, normen=["ABGB § 367"])
        with open(pfad, encoding="utf-8") as f:
            self.assertEqual(f.read(), vorher)

    def test_stand_mehrere_normen_und_artikel_matching(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        abfragen: list[tuple[str, dict]] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            abfragen.append((endpunkt, dict(params)))
            if endpunkt == "Bundesrecht":
                nr = params["Gesetzesnummer"]
                if nr == "10002296":
                    return 1, [{
                        "Data": {
                            "Metadaten": {
                                "Technisch": {"ID": "NOR40194040"},
                                "Bundesrecht": {
                                    "BrKons": {
                                        "ArtikelParagraphAnlage": "§ 3",
                                        "Inkrafttretensdatum": "2018-01-01",
                                        "Kundmachungsorgan": "BGBl. I Nr. 117/2017",
                                    }
                                },
                            }
                        }
                    }]
                if nr == "10000138":
                    return 1, [{
                        "Data": {
                            "Metadaten": {
                                "Technisch": {"ID": "NOR40045767"},
                                "Bundesrecht": {
                                    "BrKons": {
                                        "ArtikelParagraphAnlage": "Art. 44",
                                        "Inkrafttretensdatum": "2004-01-01",
                                        "Kundmachungsorgan": "BGBl. I Nr. 100/2003",
                                    }
                                },
                            }
                        }
                    }]
            return 0, []

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            rc = ris.main(["stand", "--datei", pfad, "--norm", "StGB §3", "--norm", "B-VG Art. 44"])

        self.assertEqual(rc, 0)
        # StGB hat 3 Normen in cfg, aber gefiltert nur 1 -> gezielte Einzelabfrage mit Abschnitt.Von, kein Vollabruf
        br = [p for e, p in abfragen if e == "Bundesrecht"]
        self.assertEqual(len(br), 2)
        self.assertEqual([(p["Gesetzesnummer"], p["Abschnitt.Von"]) for p in br], [("10002296", "3"), ("10000138", "44")])
        jk = [p for e, p in abfragen if e == "Judikatur"]
        self.assertEqual([(p["Applikation"], p["Norm"]) for p in jk], [("Vfgh", "B-VG Art44")])

    def test_stand_unbekannte_norm_fehler_ohne_abfragen(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())
        err = io.StringIO()
        with mock.patch.object(ris, "abfrage", side_effect=AssertionError("Keine Abfrage erwartet")):
            with contextlib.redirect_stderr(err):
                rc = ris.main(["stand", "--datei", pfad, "--norm", "ABGB § 9999"])
        self.assertEqual(rc, 1)
        self.assertIn("ABGB § 9999", err.getvalue())

    def test_stand_speichern_enthaelt_kompakte_meldung_mit_ecli(self):
        cfg = {
            "stand": "2026-06-01",
            "normen": [],
            "judikatur": [{"norm": "ABGB §367", "gericht": "Justiz", "gesichtet": []}],
            "offen": [],
        }
        pfad = self._stand_datei(cfg)

        def falsche_abfrage(endpunkt: str, params: dict):
            return 1, [{
                "Data": {
                    "Metadaten": {
                        "Technisch": {"ID": "JJR_19901122_OGH0002_0050OB00105_9000000_000"},
                        "Allgemein": {"Geaendert": "2026-06-25"},
                        "Judikatur": {
                            "Dokumenttyp": "Rechtssatz",
                            "Geschaeftszahl": "5Ob105/90; 8ObA13/26h",
                            "Entscheidungsdatum": "2026-06-25",
                            "EuropeanCaseLawIdentifier": "ECLI:AT:OGH0002:1990:RS0042656",
                        },
                    }
                }
            }]

        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(io.StringIO()):
            rc = ris.main(["stand", "--datei", pfad, "--speichern"])
        self.assertEqual(rc, 0)
        with open(pfad, encoding="utf-8") as f:
            gespeichert = json.load(f)
        self.assertEqual(len(gespeichert["offen"]), 1)
        eintrag = gespeichert["offen"][0]
        self.assertEqual(eintrag["schluessel"], "JJR_19901122_OGH0002_0050OB00105_9000000_000@2026-06-25")
        self.assertEqual(eintrag["meldung"], "Rechtssatz 8ObA13/26h, 2026-06-25, ECLI:AT:OGH0002:1990:RS0042656")

    def test_stand_norm_lazy_gesetz_fallback(self):
        """Wenn `fassung()` bei einer gefilterten Norm aus einem in `stand.json` gruppierten Gesetz
        `None` liefert (z. B. `Art. 1 § 1`), wird einmalig `geltende_bestimmungen()` nachgeladen statt
        fälschlich „gilt heute nicht mehr“ zu melden."""
        cfg = {
            "stand": "2026-06-01",
            "normen": [
                {"kurz": "Aufwertung und Anpassung 2026", "gesetzesnummer": "20013000", "art": "Art. 1 §", "nummer": "1", "dokumentnummer": "NOR40270001"},
                {"kurz": "Aufwertung und Anpassung 2026", "gesetzesnummer": "20013000", "art": "Art. 1 §", "nummer": "2", "dokumentnummer": "NOR40270002"},
                {"kurz": "Aufwertung und Anpassung 2026", "gesetzesnummer": "20013000", "art": "Art. 1 §", "nummer": "3", "dokumentnummer": "NOR40270003"},
            ],
            "abdeckung": [],
            "judikatur": [],
            "offen": [],
        }
        pfad = self._stand_datei(cfg)
        abfragen: list[tuple[str, dict]] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            abfragen.append((endpunkt, dict(params)))
            self.assertEqual(endpunkt, "Bundesrecht")
            if "Abschnitt.Von" in params:
                # Simuliert RIS-Einzelabfrage ohne Treffer für mehrteilige Artikel-Paragraph-Bezeichnung
                return 0, []
            # Vollabruf über geltende_bestimmungen()
            return 2, [
                {
                    "Data": {
                        "Metadaten": {
                            "Technisch": {"ID": "NOR40270001"},
                            "Bundesrecht": {
                                "BrKons": {
                                    "Gesetzesnummer": "20013000",
                                    "ArtikelParagraphAnlage": "Art. 1 § 1",
                                    "Inkrafttretensdatum": "2026-01-01",
                                    "Kundmachungsorgan": "BGBl. II Nr. 300/2025",
                                }
                            },
                        }
                    }
                },
                {
                    "Data": {
                        "Metadaten": {
                            "Technisch": {"ID": "NOR40270002"},
                            "Bundesrecht": {
                                "BrKons": {
                                    "Gesetzesnummer": "20013000",
                                    "ArtikelParagraphAnlage": "Art. 1 § 2",
                                    "Inkrafttretensdatum": "2026-01-01",
                                    "Kundmachungsorgan": "BGBl. II Nr. 300/2025",
                                }
                            },
                        }
                    }
                },
            ]

        out = io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out):
            rc = ris.main([
                "stand", "--datei", pfad,
                "--norm", "Aufwertung und Anpassung 2026 Art. 1 § 1",
                "--norm", "Aufwertung und Anpassung 2026 Art. 1 § 2",
            ])

        self.assertEqual(rc, 0)
        # 1. Norm versucht fassung() -> None -> lädt Gesetz genau 1× nach; 2. Norm nutzt Cache direkt
        einzel = [p for _, p in abfragen if "Abschnitt.Von" in p]
        voll = [p for _, p in abfragen if "Abschnitt.Von" not in p]
        self.assertEqual(len(einzel), 1)
        self.assertEqual(len(voll), 1)
        text = out.getvalue()
        self.assertIn("ok    Aufwertung und Anpassung 2026 Art. 1 § 1 (NOR40270001)", text)
        self.assertIn("ok    Aufwertung und Anpassung 2026 Art. 1 § 2 (NOR40270002)", text)
        self.assertNotIn("gilt heute nicht mehr", text)
        self.assertIn("0 offen.", text)

    def test_stand_warnung_bei_teilweise_unbekannter_norm(self):
        pfad = self._stand_datei(self._beispiel_stand_cfg())

        def falsche_abfrage(endpunkt: str, params: dict):
            if endpunkt == "Bundesrecht":
                return 1, [{
                    "Data": {
                        "Metadaten": {
                            "Technisch": {"ID": "NOR40070367"},
                            "Bundesrecht": {
                                "BrKons": {
                                    "ArtikelParagraphAnlage": "§ 367",
                                    "Inkrafttretensdatum": "2006-01-01",
                                    "Kundmachungsorgan": "BGBl. I Nr. 120/2005",
                                }
                            },
                        }
                    }
                }]
            return 0, []

        out, err = io.StringIO(), io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            rc = ris.main(["stand", "--datei", pfad, "--norm", "ABGB § 367", "--norm", "ABGB § 9999"])

        self.assertEqual(rc, 0)
        self.assertIn("ABGB § 367 (NOR40070367)", out.getvalue())
        self.assertIn("ABGB § 9999", err.getvalue())
        self.assertNotIn("ABGB § 367", err.getvalue())

    def test_stand_norm_filter_judikatur_untergliederung(self):
        cfg = {
            "stand": "2026-06-01",
            "normen": [],
            "abdeckung": [],
            "judikatur": [
                {"norm": "UIG §6", "gericht": "Vwgh", "gesichtet": []},
                {"norm": "UIG §6 Abs1 Z4", "gericht": "Vwgh", "gesichtet": []},
                {"norm": "UIG §6a", "gericht": "Vwgh", "gesichtet": []},
                {"norm": "UIG §60", "gericht": "Vwgh", "gesichtet": []},
            ],
            "offen": [],
        }
        pfad = self._stand_datei(cfg)
        gefragte_normen: list[str] = []

        def falsche_abfrage(endpunkt: str, params: dict):
            self.assertEqual(endpunkt, "Judikatur")
            gefragte_normen.append(params["Norm"])
            return 0, []

        out, err = io.StringIO(), io.StringIO()
        with mock.patch.object(ris, "abfrage", falsche_abfrage), contextlib.redirect_stdout(out), contextlib.redirect_stderr(err):
            rc = ris.main(["stand", "--datei", pfad, "--norm", "UIG § 6"])

        self.assertEqual(rc, 0)
        self.assertEqual(gefragte_normen, ["UIG §6", "UIG §6 Abs1 Z4"])
        self.assertEqual(err.getvalue(), "")


# --- Hash des Normtextes in stand.json (Issue #912): tools/gesamtfassung.py, verify/hash_gate.py ---------------------

sys.path.insert(0, os.path.join(ROOT, "verify"))
import gesamtfassung as gf  # noqa: E402
import hash_gate  # noqa: E402


def _teil(bez: str, inhalt: str) -> str:
    """Ein documentContent-Block der Gesamten Rechtsvorschrift (Aufbau wie im RIS)."""
    return (f'<div class="documentContent"><h2 class="onlyScreenreader"> {bez} </h2>'
            f'<div id="M_TextContainer_x" class="p embeddedContent"><h3 class="onlyScreenreader">Text</h3>'
            f'<div><div class="contentBlock"><h4 class="UeberschrPara AlignCenter">Überschrift</h4>{inhalt}</div></div></div></div>')


def _abs(label: str, text: str) -> str:
    return ('<ol class="wai-absatz-list"><li><div class="content"><div class="Abs AlignJustify">'
            f'<span aria-hidden="true" class="Absatzzahl">({label})</span><span>{text}</span></div></div></li></ol>')


def _gf(par1_text: str = "Das gilt\xa0für alle.", par2_text: str = "Zweiter Text.") -> str:
    return "<html><body>" + "".join([
        _teil("&#167; 1", _abs("1", par1_text) + _abs("2", "Absatz zwei.")),
        _teil("&#167; 2", _abs("1", par2_text)),
        _teil("Artikel 3", _abs("1", "Artikel drei.")),
        _teil("Art. 4 &#167; 7", _abs("1", "Art vier Paragraph sieben.")),
        _teil("Anlage 1", "<p class=\"Abs\">Tabelle.</p>"),
    ]) + "</body></html>"


def _norm(kurz: str, art: str, nummer: str, **extra) -> dict:
    return {"kurz": kurz, "gesetzesnummer": "999", "art": art, "nummer": nummer, "dokumentnummer": "NOR1" + nummer.zfill(3),
            "dateien": ["x.lean"], **extra}


class TestNormHash(unittest.TestCase):
    def test_normalisierung(self):
        self.assertEqual(gf.normalisiere_text("  Ein\xa0Wort \u00adtrennung  –  und\u2011Strich \n Ende "),
                         "Ein Wort trennung - und-Strich Ende")
        self.assertEqual(gf.normalisiere_text("Text (Anm.: Abs. 4 aufgehoben durch BGBl. I Nr. 1/2020) weiter (Anm. 3) Ende"),
                         "Text weiter Ende")
        self.assertEqual(gf.normalisiere_text("e\u0301"), "\u00e9")   # NFC

    def test_hash_unabhaengig_von_format_und_anmerkungen(self):
        h1 = gf.norm_hash(gf.zerlegen(_gf())[0])
        self.assertRegex(h1, r"^sha256:[0-9a-f]{64}$")
        # anderer Umbruch, zusätzlicher Leerraum, Fußnotenzeichen: gleicher Hash
        h2 = gf.norm_hash(gf.zerlegen(_gf("Das  gilt \n für alle. (Anm. 1)"))[0])
        self.assertEqual(h1, h2)
        # geänderter Wortlaut: anderer Hash; der andere Paragraph bleibt gleich
        h3 = gf.norm_hash(gf.zerlegen(_gf("Das gilt nicht für alle."))[0])
        self.assertNotEqual(h1, h3)
        self.assertEqual(gf.norm_hash(gf.zerlegen(_gf())[1]), gf.norm_hash(gf.zerlegen(_gf("ganz anders"))[1]))

    def test_text_enthaelt_absatzzahl_und_text_getrennt(self):
        t = gf.norm_text(gf.zerlegen(_gf())[0])
        self.assertEqual(t, "(1) Das gilt für alle. (2) Absatz zwei.")

    def test_zuordnung_norm_zu_bestimmung(self):
        bs = gf.zerlegen(_gf())
        self.assertEqual(gf.bestimmung_zu_norm("§", "2", bs).bezeichnung, "§ 2")
        self.assertEqual(gf.bestimmung_zu_norm("Art", "3", bs).bezeichnung, "Artikel 3")
        self.assertEqual(gf.bestimmung_zu_norm("Art.", "3", bs).bezeichnung, "Artikel 3")
        self.assertEqual(gf.bestimmung_zu_norm("Art. 4 §", "7", bs).bezeichnung, "Art. 4 § 7")
        self.assertIsNone(gf.bestimmung_zu_norm("§", "99", bs))
        self.assertIsNone(gf.bestimmung_zu_norm("Anl.", "1", bs))
        self.assertIsNone(gf.bestimmung_zu_norm("Art. 5 §", "7", bs))
        # „§ 7“ gibt es nur als „Art. 4 § 7“: eindeutig, also zugeordnet; kommt er in zwei Artikeln vor, nicht
        self.assertEqual(gf.bestimmung_zu_norm("§", "7", bs).bezeichnung, "Art. 4 § 7")
        zwei = gf.zerlegen("<html>" + _teil("Art. 4 &#167; 7", _abs("1", "a")) + _teil("Art. 5 &#167; 7", _abs("1", "b")) + "</html>")
        self.assertIsNone(gf.bestimmung_zu_norm("§", "7", zwei))

    def test_land_url_und_cache_pfad(self):
        self.assertIn("Abfrage=LrW&Gesetzesnummer=20000267&FassungVom=2026-12-13", gf.gesamt_url("20000267", "2026-12-13", "Wien"))
        self.assertIn("Abfrage=Bundesnormen&Gesetzesnummer=10001622", gf.gesamt_url("10001622", "2026-12-13"))
        self.assertEqual(gf.cache_pfad("1", "d").name, "GF_1_d.html")
        self.assertEqual(gf.cache_pfad("1", "d", "Tirol").name, "GF_LrT_1_d.html")
        with self.assertRaises(gf.LadeFehler):
            gf.gesamt_url("1", "d", "Atlantis")

    def test_laden_wiederholt_bei_5xx_aber_nicht_bei_404(self):
        import urllib.error
        fehler503 = urllib.error.HTTPError("u", 503, "x", {}, io.BytesIO(b""))
        antworten = [fehler503, TimeoutError("zu langsam"), _gf().encode("utf-8")]

        def get(url):
            ris._ABFRAGEN += 1
            a = antworten.pop(0)
            if isinstance(a, Exception):
                raise a
            return a

        with tempfile.TemporaryDirectory() as tmp, mock.patch.object(gf, "CACHE", gf.Path(tmp)), \
                mock.patch.object(ris, "get", get), mock.patch.object(gf.time, "sleep") as schlaf:
            ris._ABFRAGEN = 0
            text, aus_cache = gf.laden("999", "2026-12-13", 10, 3.0)
            self.assertFalse(aus_cache)
            self.assertIn("documentContent", text)
            self.assertEqual([c.args[0] for c in schlaf.call_args_list], [3.0, 20.0, 60.0])   # Pause, dann nie schneller
            self.assertEqual(ris._ABFRAGEN, 3)
            text2, aus_cache = gf.laden("999", "2026-12-13", 10, 3.0)          # zweites Mal aus dem Zwischenspeicher
            self.assertTrue(aus_cache)
            self.assertEqual(text, text2)
            self.assertEqual(ris._ABFRAGEN, 3)
            antworten[:] = [urllib.error.HTTPError("u", 404, "x", {}, io.BytesIO(b""))]
            with self.assertRaises(gf.LadeFehler):
                gf.laden("111", "2026-12-13", 10, 0.0)
            self.assertEqual(antworten, [])   # genau ein Versuch

    def test_laden_gibt_nach_den_wiederholungen_auf(self):
        def get(url):
            ris._ABFRAGEN += 1
            raise TimeoutError("zu langsam")

        with tempfile.TemporaryDirectory() as tmp, mock.patch.object(gf, "CACHE", gf.Path(tmp)), \
                mock.patch.object(ris, "get", get), mock.patch.object(gf.time, "sleep"):
            ris._ABFRAGEN = 0
            with self.assertRaises(gf.LadeFehler):
                gf.laden("999", "2026-12-13", 10, 0.0, wiederholungen=2)
            self.assertEqual(ris._ABFRAGEN, 3)


class TestHashNachtragen(unittest.TestCase):
    DATUM = "2026-12-13"

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.pfad = os.path.join(self.tmp.name, "stand.json")
        self.normen = [
            _norm("G", "§", "1"), _norm("G", "§", "2"), _norm("G", "Art", "3"), _norm("G", "Art. 4 §", "7"),
            _norm("G", "Anl.", "1"), _norm("G", "§", "5", gilt_ab="2027-01-01"), _norm("G", "§", "6", ausser_kraft="2020-01-01"),
            _norm("G", "§", "8", bekannt=["NOR9"]), _norm("G", "§", "99"),
            {**_norm("H", "§", "1"), "gesetzesnummer": "888"},
        ]
        self.cfg = {"hinweis": "x", "stand": "2026-12-09", "geprueft": "2026-12-09", "offen": [], "normen": self.normen,
                    "judikatur": [], "abdeckung": []}
        self._schreibe(self.cfg)
        self.html = {"999": _gf(), "888": _gf("Anderes Gesetz.")}
        self.geladen: list[str] = []

        def laden(nr, datum, max_abfragen, pause, cache=True, land=None, **kw):
            self.geladen.append(nr)
            return gf.bereinigen(self.html[nr]), False

        p = mock.patch.object(gf, "laden", laden)
        p.start()
        self.addCleanup(p.stop)

    def _schreibe(self, cfg):
        with open(self.pfad, "w", encoding="utf-8") as f:
            json.dump(cfg, f, ensure_ascii=False, indent=2)
            f.write("\n")

    def _lade(self):
        with open(self.pfad, encoding="utf-8") as f:
            return json.load(f)

    def _text(self) -> str:
        with open(self.pfad, encoding="utf-8") as f:
            return f.read()

    def _nachtragen(self, **kw):
        ausgabe: list[str] = []
        z = gf.hash_nachtragen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append, **kw)
        return z, ausgabe

    def test_nachtragen_ergaenzt_nur_hashfelder_in_gleicher_reihenfolge(self):
        vorher = self._text()
        z, ausgabe = self._nachtragen()
        self.assertEqual((z["neu"], z["ausgeschlossen"], z["nicht_gefunden"], z["gesetze"]), (5, 4, 1, 2))
        self.assertEqual(self.geladen, ["888", "999"] if self.geladen[0] == "888" else ["999", "888"])
        cfg = self._lade()
        mit = [n for n in cfg["normen"] if "hash" in n]
        self.assertEqual([(n["kurz"], n["art"], n["nummer"]) for n in mit],
                         [("G", "§", "1"), ("G", "§", "2"), ("G", "Art", "3"), ("G", "Art. 4 §", "7"), ("H", "§", "1")])
        for n in mit:
            self.assertEqual((n["hash_art"], n["hash_stand"]), (gf.HASH_ART, self.DATUM))
            self.assertRegex(n["hash"], r"^sha256:[0-9a-f]{64}$")
            self.assertEqual(list(n)[:6], ["kurz", "gesetzesnummer", "art", "nummer", "dokumentnummer", "hash"])
        self.assertNotEqual(mit[0]["hash"], mit[4]["hash"])
        # ohne die drei Felder ist die Datei Zeichen für Zeichen die alte
        for n in cfg["normen"]:
            for k in ("hash", "hash_art", "hash_stand"):
                n.pop(k, None)
        self.assertEqual(cfg, self.cfg)
        self.assertTrue(any("nicht gefunden: G § 99" in a for a in ausgabe))
        nachher = self._text()
        self.assertEqual([z_ for z_ in nachher.splitlines() if z_ not in vorher.splitlines()
                          and not z_.strip().startswith('"hash')], [])

    def test_zweiter_lauf_aendert_nichts_und_ueberschreibt_nie(self):
        self._nachtragen()
        erste = self._text()
        z, _ = self._nachtragen()
        self.assertEqual((z["neu"], z["gleich"], z["abweichend"]), (0, 5, 0))
        self.assertEqual(self._text(), erste)
        # der RIS-Text ändert sich still: der alte Hash bleibt stehen, der Lauf meldet es
        self.html["999"] = _gf("Das gilt nicht mehr.")
        z, ausgabe = self._nachtragen()
        self.assertEqual((z["neu"], z["gleich"], z["abweichend"]), (0, 4, 1))
        self.assertTrue(any(a.startswith("ABWEICHEND (nicht überschrieben): G § 1") for a in ausgabe))
        self.assertEqual(self._text(), erste)

    def test_nachtragen_nur_ein_gesetz(self):
        z, _ = self._nachtragen(kurz="h")
        self.assertEqual((z["neu"], z["gesetze"]), (1, 1))
        self.assertEqual(self.geladen, ["888"])

    def test_pruefen_meldet_geaenderte_normen(self):
        self._nachtragen()
        ausgabe: list[str] = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 0)
        self.assertIn("0 geändert", ausgabe[-1])
        self.html["999"] = _gf(par2_text="Zweiter Text, neu gefasst.")
        ausgabe = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 1)
        self.assertEqual([a for a in ausgabe if a.startswith("GEÄNDERT")][0].split(" (")[0], "GEÄNDERT: G § 2")
        self.assertEqual(len([a for a in ausgabe if a.startswith("GEÄNDERT")]), 1)
        self.assertIn("1 geändert", ausgabe[-1])

    def _par0_eintragen(self):
        self._nachtragen()
        cfg = self._lade()
        cfg["normen"].append({
            "kurz": "G", "gesetzesnummer": "999", "art": "§", "nummer": "0",
            "dokumentnummer": "NOR00000000", "hash": "sha256:" + "ab" * 32,
            "hash_art": gf.HASH_ART, "hash_stand": self.DATUM, "dateien": ["a.lean"],
        })
        with open(self.pfad, "w", encoding="utf-8") as f:
            json.dump(cfg, f, ensure_ascii=False, indent=2)

    def test_pruefen_ueberspringt_gesetzeskopf_par_0(self):
        self._par0_eintragen()
        # die Gesamtfassung führt § 0 (Gesetzeskopf) ohne Normtext
        self.html["999"] = _gf().replace("<body>", "<body>" + _teil("&#167; 0", '<p class="Abs"></p>'))
        ausgabe: list[str] = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 0)
        self.assertEqual([a for a in ausgabe if a.startswith("GEÄNDERT")], [])
        self.assertTrue(any(a.startswith("ÜBERSPRUNGEN") and "G § 0" in a for a in ausgabe), ausgabe)
        self.assertIn("0 geändert, 1 übersprungen (Gesetzeskopf)", ausgabe[-1])

    def _mit_par0_ohne_text(self):
        self.html["999"] = _gf().replace("<body>", "<body>" + _teil("&#167; 0", '<p class="Abs"></p>'))
        cfg = self._lade()
        cfg["normen"].append(_norm("G", "§", "0"))
        self._schreibe(cfg)

    def test_nachtragen_setzt_ohne_normtext_beim_gesetzeskopf_ohne_text(self):
        self._mit_par0_ohne_text()
        z, ausgabe = self._nachtragen()
        self.assertEqual(z["ohne_normtext"], 1)
        n = next(x for x in self._lade()["normen"] if x["nummer"] == "0")
        self.assertEqual(n["ohne_normtext"], self.DATUM)
        self.assertNotIn("hash", n)
        self.assertEqual(list(n)[list(n).index("dokumentnummer") + 1], "ohne_normtext")
        self.assertTrue(any(a.startswith("ohne Normtext:") and "G § 0" in a for a in ausgabe), ausgabe)
        vorher = self._text()
        z, _ = self._nachtragen()   # zweiter Lauf: ausgeschlossen, Datei unverändert
        self.assertEqual(z["ohne_normtext"], 0)
        self.assertEqual(self._text(), vorher)

    def test_nachtragen_setzt_ohne_normtext_nie_neben_einen_hash(self):
        # ein von Hand gehashter Gesetzeskopf (ZPO § 0) bleibt, wie er ist
        self._par0_eintragen()
        self.html["999"] = _gf().replace("<body>", "<body>" + _teil("&#167; 0", '<p class="Abs"></p>'))
        z, _ = self._nachtragen()
        self.assertEqual(z["ohne_normtext"], 0)
        n = next(x for x in self._lade()["normen"] if x["nummer"] == "0")
        self.assertNotIn("ohne_normtext", n)
        self.assertIn("hash", n)

    def test_nachtragen_fehlende_bestimmung_bleibt_nicht_gefunden(self):
        z, _ = self._nachtragen()
        n = next(x for x in self._lade()["normen"] if x["nummer"] == "99")
        self.assertNotIn("ohne_normtext", n)
        self.assertGreaterEqual(z["nicht_gefunden"], 1)

    def test_pruefen_ohne_normtext_bleibt_ohne_text(self):
        self._mit_par0_ohne_text()
        self._nachtragen()
        ausgabe: list[str] = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 0)
        self.assertEqual([a for a in ausgabe if a.startswith("GEÄNDERT")], [])

    def test_pruefen_ohne_normtext_meldet_neuen_text_und_verschwinden(self):
        self._mit_par0_ohne_text()
        self._nachtragen()
        for html, erwartet in ((_gf().replace("<body>", "<body>" + _teil("&#167; 0", _abs("1", "Jetzt mit Text."))), "jetzt Text"),
                               (_gf(), "sie nicht mehr")):
            self.html["999"] = html
            ausgabe: list[str] = []
            self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 1)
            self.assertTrue(any(a.startswith("GEÄNDERT") and "G § 0" in a and erwartet in a for a in ausgabe), ausgabe)

    def test_pruefen_ladefehler_gibt_exit_1(self):
        self._nachtragen()

        def kaputt(*a, **k):
            raise gf.LadeFehler("kein Netz")

        with mock.patch.object(gf, "laden", kaputt):
            ausgabe: list[str] = []
            self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 1)
        self.assertTrue(any(a.startswith("FEHLER") for a in ausgabe), ausgabe)
        self.assertIn("Ladefehler", ausgabe[-1])

    def test_pruefen_meldet_par_0_wenn_er_in_der_gesamtfassung_fehlt(self):
        # fehlt § 0 ganz, ist das kein Gesetzeskopf ohne Text, sondern eine verschwundene Norm
        self._par0_eintragen()
        ausgabe: list[str] = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 1)
        self.assertTrue(any(a.startswith("GEÄNDERT") and "G § 0" in a for a in ausgabe), ausgabe)


class TestHashGate(unittest.TestCase):
    H = "sha256:" + "ab" * 32

    def test_gate_prueft_format_art_und_ratchet_zaehler(self):
        gut = {"kurz": "G", "art": "§", "nummer": "1", "hash": self.H, "hash_art": "norm-text-v1", "hash_stand": "2026-12-13"}
        ohne = {"kurz": "G", "art": "§", "nummer": "2"}
        self.assertEqual(hash_gate.pruefe([gut, ohne], "2026-12-13"), ([], {"bekannt": 0, "ohne_grund": 1}))
        fehler, _ = hash_gate.pruefe([{**gut, "hash": "sha256:zz"}], "2026-12-13")
        self.assertIn("Format", fehler[0])
        fehler, _ = hash_gate.pruefe([{**gut, "hash_art": "md5"}], "2026-12-13")
        self.assertIn("unbekannte hash_art", fehler[0])
        fehler, _ = hash_gate.pruefe([{**gut, "hash_stand": "2099-01-01"}], "2026-12-13")
        self.assertIn("hash_stand", fehler[0])
        teil = {k: v for k, v in gut.items() if k != "hash_stand"}
        fehler, _ = hash_gate.pruefe([teil], "2026-12-13")
        self.assertIn("gehören zusammen", fehler[0])

    def test_gezaehlt_wird_getrennt_nach_grund(self):
        # was keinen Hash haben kann, zählt nicht; `bekannt` und echte Lücken zählen je für sich
        heute = "2026-12-17"
        normen = [
            {"kurz": "G", "art": "Anl.", "nummer": "1"},
            {"kurz": "G", "art": "§", "nummer": "2", "gilt_ab": "2027-01-01"},
            {"kurz": "G", "art": "§", "nummer": "3", "ausser_kraft": "2020-01-01"},
            {"kurz": "G", "art": "§", "nummer": "0", "ohne_normtext": "2026-12-17"},
            {"kurz": "G", "art": "§", "nummer": "4", "bekannt": ["NOR9"]},
            {"kurz": "G", "art": "§", "nummer": "5", "bekannt": ["NOR9"], "ohne_normtext": "2026-12-17", "notiz": "x"},
            {"kurz": "G", "art": "§", "nummer": "6"},
            {"kurz": "G", "art": "§", "nummer": "7", "ausser_kraft": "2090-01-01"},   # noch in Kraft: echte Lücke
            {"kurz": "G", "art": "Anl.", "nummer": "2", "bekannt": ["NOR9"]},          # Anlage geht vor bekannt
            {"kurz": "G", "art": "§", "nummer": "8", "bekannt": ["NOR9"], "ausser_kraft": "2020-01-01"},
            {"kurz": "G", "art": "§", "nummer": "9", "ausser_kraft": heute},           # außer Kraft ab heute: zählt nicht
            {"kurz": "G", "art": "§", "nummer": "10", "gilt_ab": "2026-12-01"},        # seit 16 Tagen: Nachfrist
            {"kurz": "G", "art": "§", "nummer": "11", "gilt_ab": "2026-11-01"},        # seit 46 Tagen: echte Lücke
            {"kurz": "G", "art": "§", "nummer": "12", "ohne_normtext": heute, "notiz": "aufgehoben"},
        ]
        self.assertEqual(hash_gate.pruefe(normen, heute), ([], {"bekannt": 2, "ohne_grund": 3}))

    def test_ohne_normtext_ist_ein_datum_und_nie_neben_einem_hash(self):
        gut = {"kurz": "G", "art": "§", "nummer": "1", "hash": self.H, "hash_art": "norm-text-v1", "hash_stand": "2026-12-13"}
        fehler, _ = hash_gate.pruefe([{**gut, "ohne_normtext": "2026-12-13"}], "2026-12-13")
        self.assertIn("schließen sich aus", fehler[0])
        for falsch in ("gestern", "2099-01-01", "2026-13-45", True, "", None, 0):
            fehler, _ = hash_gate.pruefe([{"kurz": "G", "art": "§", "nummer": "0", "ohne_normtext": falsch}], "2026-12-13")
            self.assertTrue(fehler and "ohne_normtext" in fehler[0], (falsch, fehler))
        # außerhalb von § 0 nur mit Grund in der notiz
        fehler, _ = hash_gate.pruefe([{"kurz": "G", "art": "§", "nummer": "5", "ohne_normtext": "2026-12-13"}], "2026-12-13")
        self.assertIn("notiz", fehler[0])
        fehler, _ = hash_gate.pruefe([{"kurz": "G", "art": "§", "nummer": "5", "ohne_normtext": "2026-12-13",
                                       "notiz": "aufgehoben"}], "2026-12-13")
        self.assertEqual(fehler, [])

    def test_gilt_ab_und_ausser_kraft_sind_gueltige_daten(self):
        for feld in ("gilt_ab", "ausser_kraft"):
            for falsch in ("2099", "2026-13-45", None, 2027):
                fehler, zahl = hash_gate.pruefe([{"kurz": "G", "art": "§", "nummer": "1", feld: falsch}], "2026-12-13")
                self.assertTrue(fehler and feld in fehler[0], (feld, falsch, fehler))

    def test_ratchet_nur_senken_je_gruppe(self):
        with tempfile.TemporaryDirectory() as d:
            from pathlib import Path
            datei = Path(d) / "hash_bestand.json"
            normen = [{"kurz": "G", "art": "§", "nummer": "1"}, {"kurz": "G", "art": "§", "nummer": "2", "bekannt": ["NOR9"]}]
            with mock.patch.object(hash_gate, "BESTAND", datei), mock.patch.object(hash_gate, "ROOT", Path(d)), \
                    mock.patch.object(hash_gate.stand_daten, "laden", lambda *a, **k: {"normen": normen}), \
                    mock.patch("builtins.print"):
                datei.write_text(json.dumps({"bekannt": 1, "ohne_grund": 0}), encoding="utf-8")
                self.assertEqual(hash_gate.main([]), 1)                      # ohne_grund 1 > 0
                self.assertEqual(hash_gate.main(["--aktualisieren"]), 1)     # nie erhöhen
                datei.write_text(json.dumps({"bekannt": 2, "ohne_grund": 3}), encoding="utf-8")
                self.assertEqual(hash_gate.main([]), 0)
                self.assertEqual(hash_gate.main(["--aktualisieren"]), 0)
                self.assertEqual(json.loads(datei.read_text(encoding="utf-8")), {"bekannt": 1, "ohne_grund": 1})
                datei.write_text(json.dumps({"normen_ohne_hash": 300}), encoding="utf-8")
                self.assertEqual(hash_gate.main([]), 1)                      # alte Form wird nicht mehr angenommen

    def test_stand_json_im_repo_besteht_das_gate(self):
        import datetime
        import stand_daten
        normen = stand_daten.laden(ROOT)["normen"]
        fehler, zahl = hash_gate.pruefe(normen, datetime.date.today().isoformat())
        self.assertEqual(fehler, [])
        with open(hash_gate.BESTAND, encoding="utf-8") as f:
            bestand = json.load(f)
        for k in hash_gate.ZAEHLER:
            self.assertLessEqual(zahl[k], bestand[k], k)


class TestGleichBezeichnet(unittest.TestCase):
    """Zwei Artikel gleicher Bezeichnung (ABGB „Art. 10“ aus BGBl. Nr. 566/1983 und 136/1983, Paket 28): Hash über die
    Dokumentnummer, nie den Text des anderen Artikels."""
    DATUM = "2026-12-13"

    @staticmethod
    def _nor_doc(text: str) -> str:
        frag = ('<div><div class="contentBlock"><h4 class="UeberschrPara AlignCenter">Überschrift</h4>'
                + _abs("1", text) + "</div></div>")
        return f'<html><body><h1 class="Titel AlignJustify">Text</h1>{frag}<h1 class="Titel">Zuletzt aktualisiert am</h1></body></html>'

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.addCleanup(self.tmp.cleanup)
        self.pfad = os.path.join(self.tmp.name, "stand.json")
        a = {**_norm("G", "Art", "10"), "dokumentnummer": "NOR10000001"}
        b = {**_norm("G", "Art", "10"), "dokumentnummer": "NOR10000002"}
        alt = {**_norm("G", "Art", "10"), "dokumentnummer": "NOR10000003"}
        with open(self.pfad, "w", encoding="utf-8") as f:
            json.dump({"normen": [a, b, alt], "judikatur": [], "abdeckung": [], "offen": []}, f, ensure_ascii=False)
        self.gf = "<html><body>" + _teil("Art. 10", _abs("1", "Erstes Änderungsgesetz.")) + \
            _teil("Art. 10", _abs("1", "Zweites Änderungsgesetz.")) + "</body></html>"
        self.docs = {"NOR10000001": self._nor_doc("Erstes Änderungsgesetz."),
                     "NOR10000002": self._nor_doc("Zweites Änderungsgesetz."),
                     "NOR10000003": self._nor_doc("Eine ältere Fassung.")}
        p1 = mock.patch.object(gf, "laden", lambda nr, *a, **kw: (gf.bereinigen(self.gf), False))
        p2 = mock.patch.object(gf, "nor_dokument", lambda nor, *a, **kw: self.docs[nor])
        for p in (p1, p2):
            p.start()
            self.addCleanup(p.stop)

    def test_zuordnung_liefert_alle_kandidaten(self):
        bs = gf.zerlegen(self.gf)
        self.assertEqual(len(gf.bestimmungen_zu_norm("Art", "10", bs)), 2)
        self.assertIsNone(gf.bestimmung_zu_norm("Art", "10", bs))   # einzeln nicht eindeutig

    def test_nor_dokument_hasht_wie_gesamtfassung(self):
        bs = gf.zerlegen(self.gf)
        self.assertEqual(gf.norm_hash(gf.nor_bestimmung(self.docs["NOR10000002"], "Art. 10")), gf.norm_hash(bs[1]))
        self.assertNotEqual(gf.norm_hash(gf.nor_bestimmung(self.docs["NOR10000002"], "Art. 10")), gf.norm_hash(bs[0]))

    def test_hash_je_dokumentnummer_und_pruefen(self):
        ausgabe: list[str] = []
        z = gf.hash_nachtragen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append)
        self.assertEqual((z["neu"], z["nicht_gefunden"]), (2, 1))
        self.assertTrue(any("NOR10000003" in a and "ältere Fassung" in a for a in ausgabe))
        with open(self.pfad, encoding="utf-8") as f:
            normen = json.load(f)["normen"]
        bs = gf.zerlegen(self.gf)
        self.assertEqual([n.get("hash") for n in normen], [gf.norm_hash(bs[0]), gf.norm_hash(bs[1]), None])
        ausgabe = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 0)
        # der zweite Artikel ändert sich im RIS: gemeldet, der erste nicht
        self.gf = self.gf.replace("Zweites Änderungsgesetz.", "Zweites Änderungsgesetz, neu.")
        ausgabe = []
        self.assertEqual(gf.hash_pruefen(self.pfad, datum=self.DATUM, pause=0, ausgabe=ausgabe.append), 1)
        self.assertEqual([a for a in ausgabe if a.startswith("GEÄNDERT")][0].split(" (")[1][:11], "NOR10000002")

    def test_fassung_bevorzugt_bekannte_dokumentnummer(self):
        d = lambda nor: {"Data": {"Metadaten": {"Technisch": {"ID": nor}}}}  # noqa: E731
        tr = [d("NOR10000001"), d("NOR10000002")]
        self.assertIs(ris._bevorzugt(tr, {"NOR10000002"}), tr[1])
        self.assertIs(ris._bevorzugt(tr, None), tr[0])
        self.assertIs(ris._bevorzugt(tr, {"NOR99"}), tr[0])

    def test_indizes_aus_doc(self):
        bund = {"Data": {"Metadaten": {"Bundesrecht": {"BrKons": {"Indizes": {"item": "20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"}}}}}}
        self.assertEqual(ris.indizes_aus_doc(bund), ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"])
        wien = {"Data": {"Metadaten": {"Landesrecht": {"LrKons": {"Indizes": {"item": ["10 Bau", "10/10 Baurecht", "10 Bau"]}}}}}}
        self.assertEqual(ris.indizes_aus_doc(wien), ["10 Bau", "10/10 Baurecht"])
        leer = {"Data": {"Metadaten": {"Bundesrecht": {"BrKons": {}}}}}
        self.assertEqual(ris.indizes_aus_doc(leer), [])


class TestIndizesBefehl(unittest.TestCase):
    """`ris.py indizes`: höfliche Mindestpause, Speichern auch bei Abbruch, Ergänzen neuer Gesetze ohne Netz (Issue #1122)."""

    def setUp(self):
        import shutil
        import stand_daten
        self.stand_daten = stand_daten
        self.tmp = tempfile.mkdtemp()
        self.addCleanup(shutil.rmtree, self.tmp, True)
        norm = lambda kurz, nr, nor: {"kurz": kurz, "gesetzesnummer": nr, "art": "§", "nummer": "1", "dokumentnummer": nor,
                                       "dateien": ["A.lean"]}
        stand_daten.speichern({"stand": "2026-12-01", "normen": [norm("ABGB", "10001622", "NOR1"),
                                                                 norm("ZZZ", "20009999", "NOR2")]}, self.tmp + "/stand")
        self.pfad = self.tmp + "/stand"

    def _lauf(self, abfrage, **kw):
        with mock.patch.object(ris, "indizes_abfragen", abfrage), contextlib.redirect_stdout(io.StringIO()), \
                contextlib.redirect_stderr(io.StringIO()):
            return ris.indizes_befehl(self.pfad, True, **kw)

    def test_mindestpause_eine_sekunde(self):
        gesehen = []
        alt = ris.PAUSE_SEKUNDEN

        def abfrage(nr, land=None):
            gesehen.append(ris.PAUSE_SEKUNDEN)
            return ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]
        self.assertEqual(self._lauf(abfrage, pause=0.1), 0)
        self.assertEqual(gesehen, [ris.hoeflich.STANDARD_PAUSE] * 2)
        self.assertGreaterEqual(min(gesehen), 1.0)
        self.assertEqual(ris.PAUSE_SEKUNDEN, alt)   # danach wieder der alte Wert
        self.assertEqual(self.stand_daten.ohne_indizes(self.tmp), [])
        self._lauf(abfrage, pause=2.5, alle=True)
        self.assertEqual(gesehen[-1], 2.5)           # eine längere Pause bleibt, wie angegeben

    def test_abbruch_speichert_gesammeltes(self):
        def abfrage(nr, land=None):
            if nr == "20009999":
                raise SystemExit("RIS-Fehler: Abbruch")   # wie `ris.abfrage`; Strg-C (KeyboardInterrupt) verhält sich gleich
            return ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]
        with self.assertRaises(SystemExit):
            self._lauf(abfrage)
        self.assertEqual(self.stand_daten.indizes(self.pfad)[(None, "10001622")], ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"])
        self.assertIsNone(self.stand_daten.indizes(self.pfad)[(None, "20009999")])   # noch offen, nicht verloren gegangen
        self.assertEqual(ris.PAUSE_SEKUNDEN, ris.hoeflich.STANDARD_PAUSE)

        def strg_c(nr, land=None):
            raise KeyboardInterrupt
        with self.assertRaises(KeyboardInterrupt):
            self._lauf(strg_c)
        self.assertEqual(self.stand_daten.ohne_indizes(self.tmp), ["ZZZ-20009999.json"])

    def test_ergaenzen_ohne_netz_nur_hinweis(self):
        err = io.StringIO()
        with mock.patch.object(ris, "indizes_abfragen", side_effect=OSError("kein Netz")), \
                contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(err):
            self.assertFalse(ris.indizes_ergaenzen(self.pfad))   # kein Abbruch, kein Traceback
        self.assertIn("ohne `indizes`", err.getvalue())
        self.assertEqual(len(self.stand_daten.ohne_indizes(self.tmp)), 2)
        with mock.patch.object(ris, "indizes_befehl", side_effect=SystemExit("RIS-Fehler")), \
                contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            self.assertFalse(ris.indizes_ergaenzen(self.pfad))
        # mit Netz: nur die Gesetze ohne Feld werden abgefragt
        self.stand_daten.setze_indizes({(None, "10001622"): ["20/01 ABGB"]}, self.pfad)
        aufrufe = []
        with mock.patch.object(ris, "indizes_abfragen", lambda nr, land=None: aufrufe.append(nr) or []), \
                contextlib.redirect_stdout(io.StringIO()), contextlib.redirect_stderr(io.StringIO()):
            self.assertTrue(ris.indizes_ergaenzen(self.pfad))
            self.assertTrue(ris.indizes_ergaenzen(self.pfad))   # nichts mehr offen: keine Abfrage
        self.assertEqual(aufrufe, ["20009999"])
        self.assertEqual(self.stand_daten.indizes(self.pfad)[(None, "20009999")], [])   # [] = „ohne Index“


class TestNachziehen(unittest.TestCase):
    """`ris.py stand --nachziehen` (tools/stand_nachziehen.py, Issue #1160): angekündigte Fassungen nach dem Inkrafttreten."""

    ALT, NEU, SPAET, FRUEH = "NOR1001", "NOR1002", "NOR1003", "NOR1000"

    def setUp(self):
        import stand_nachziehen
        self.sn = stand_nachziehen
        self.verlauf = [   # (nor, ab, bis): ALT bis 31. 12. 2026, NEU ab 1. 1. 2027 bis 31. 12. 2027, SPAET danach
            (self.FRUEH, "2000-01-01", "2019-12-31"), (self.ALT, "2020-01-01", "2026-12-31"),
            (self.NEU, "2027-01-01", "2027-12-31"), (self.SPAET, "2028-01-01", None)]
        self.aufrufe: list[str] = []   # die Daten der Fassungsabfragen

    def _fassung(self, gesetzesnummer, art, nummer, datum, land=None, bekannt=None):
        self.aufrufe.append(datum)
        for nor, ab, bis in self.verlauf:
            if ab <= datum and (bis is None or datum <= bis):
                return {"nor": nor, "ab": ab, "bis": bis or "9999-12-31", "kundmachung": "BGBl. I Nr. 1/2026"}
        return None

    def _daten(self, nor):
        for n, ab, bis in self.verlauf:
            if n == nor:
                return ab, bis
        return None

    def _datei(self, normen):
        pfad = tempfile.NamedTemporaryFile("w", suffix=".json", encoding="utf-8", delete=False)
        json.dump({"stand": "2026-06-01", "normen": normen, "judikatur": [], "offen": []}, pfad, ensure_ascii=False, indent=2)
        pfad.write("\n")
        pfad.close()
        self.addCleanup(lambda: os.path.exists(pfad.name) and os.unlink(pfad.name))
        self.pfad = pfad.name
        return pfad

    def _lauf(self, normen, stichtag, speichern=False, daten="ja", offline=False, heute=None, fassung=None, cache=False, **kw):
        heute = heute or stichtag   # --speichern gilt nur für den Stichtag heute
        pfad = self._datei(normen)
        zeilen: list[str] = []
        with mock.patch.object(ris, "fassung", fassung or self._fassung):
            q = self.sn.Quelle(stichtag, offline=offline, cache=cache, heute=heute)
            r = self.sn.nachziehen(pfad.name, speichern, None, stichtag, offline=offline, quelle=q,
                                   daten=self._daten if daten == "ja" else (lambda nor: None), ausgabe=zeilen.append,
                                   heute=heute, **kw)
        with open(pfad.name, encoding="utf-8") as f:
            return r, json.load(f)["normen"], zeilen, pfad.name

    def _norm(self, **extra):
        return _norm("G", "§", "1", **{"dokumentnummer": self.ALT, "bekannt": [self.NEU], **extra})

    def test_stichtag_davor_nichts_danach_nachgezogen(self):
        r, normen, _, _ = self._lauf([self._norm()], "2026-12-31", speichern=True, heute="2026-12-31")
        self.assertEqual((len(r["nachgezogen"]), r["aktuell"]), (0, 1))
        self.assertEqual(normen[0]["dokumentnummer"], self.ALT)
        r, normen, zeilen, _ = self._lauf([self._norm()], "2027-01-01")   # Probelauf
        self.assertEqual([(g["alt"], g["neu"], g["ab"]) for g in r["nachgezogen"]], [(self.ALT, self.NEU, "2027-01-01")])
        self.assertTrue(any("G § 1: NOR1001 → NOR1002 (ab 2027-01-01" in z for z in zeilen))

    def test_speichern_setzt_nummer_historisch_und_entfernt_bekannt(self):
        norm = self._norm(hash="sha256:" + "ab" * 32, hash_art="norm-text-v1", hash_stand="2026-12-10", befristet="2026-12-31",
                          historisch=["NOR0999"])
        r, normen, zeilen, _ = self._lauf([norm], "2027-01-01", speichern=True)
        n = normen[0]
        self.assertEqual(n["dokumentnummer"], self.NEU)
        self.assertEqual(n["historisch"], ["NOR0999", self.ALT])
        for k in ("bekannt", "hash", "hash_art", "hash_stand", "befristet"):
            self.assertNotIn(k, n)
        self.assertEqual(n["dateien"], ["x.lean"])   # alles andere bleibt
        self.assertTrue(any(z.startswith("Hash-Bestand") for z in zeilen))

    def test_mehrere_bekannte_fassungen(self):
        """Vergangene bekannte Fassung → historisch, künftige bleibt unter bekannt, ohne Metadaten bleibt sie mit Hinweis."""
        norm = self._norm(bekannt=[self.NEU, self.SPAET, self.FRUEH, "NOR7777"])
        r, normen, _, _ = self._lauf([norm], "2027-01-01", speichern=True)
        n = normen[0]
        self.assertEqual(n["dokumentnummer"], self.NEU)
        self.assertEqual(n["bekannt"], [self.SPAET, "NOR7777"])
        self.assertEqual(n["historisch"], [self.ALT, self.FRUEH])
        self.assertTrue(any("NOR7777 bleibt unter bekannt" in h for h in r["nachgezogen"][0]["hinweise"]))
        # zwei Stufen auf einmal: Stichtag nach der zweiten Fassung
        r, _, _, _ = self._lauf([self._norm(bekannt=[self.NEU, self.SPAET])], "2028-06-01")
        self.assertEqual(r["nachgezogen"][0]["neu"], self.SPAET)

    def test_rueckfall_ohne_metadaten_aendert_nichts(self):
        r, normen, _, _ = self._lauf([self._norm()], "2027-01-01", speichern=True, daten="nein", offline=True)
        self.assertEqual(len(r["nachgezogen"]), 0)
        self.assertEqual(len(r["unentschieden"]), 1)
        self.assertEqual(normen[0]["dokumentnummer"], self.ALT)
        # mit Daten im Zwischenspeicher entscheidet der Rückfall auch offline (ALT abgelaufen, genau NEU gilt)
        r, _, _, _ = self._lauf([self._norm()], "2027-01-01", offline=True)
        self.assertEqual([(g["alt"], g["neu"]) for g in r["nachgezogen"]], [(self.ALT, self.NEU)])
        # zwei angekündigte, die beide gelten könnten, oder alte Fassung noch gültig: unentschieden
        r, _, _, _ = self._lauf([self._norm()], "2026-12-31", offline=True)
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"])), (0, 1))
        # RIS meldet am Stichtag nichts: keine Änderung
        r, _, _, _ = self._lauf([self._norm()], "1990-01-01")
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"])), (0, 1))

    def test_hash_der_neuen_fassung_wird_nie_ueberschrieben(self):
        h = "sha256:" + "cd" * 32
        neuer = self._norm(hash=h, hash_art="norm-text-v1", hash_stand="2027-01-05")
        r, normen, _, _ = self._lauf([neuer], "2027-01-01", speichern=False)
        self.assertEqual(len(r["nachgezogen"]), 1)
        _, normen, _, _ = self._lauf([neuer], "2027-01-06", speichern=True)
        self.assertEqual((normen[0]["hash"], normen[0]["hash_stand"]), (h, "2027-01-05"))
        self.assertEqual(normen[0]["dokumentnummer"], self.NEU)

    def test_probelauf_aendert_nichts_und_zukunft_nicht_speichern(self):
        norm = self._norm(hash="sha256:" + "ab" * 32, hash_art="norm-text-v1", hash_stand="2026-12-10")
        _, _, _, pfad = self._lauf([norm], "2027-01-01")
        with open(pfad, encoding="utf-8") as f:
            vorher = f.read()
        with mock.patch.object(ris, "fassung", self._fassung):
            self.sn.nachziehen(pfad, False, None, "2027-01-01", quelle=self.sn.Quelle("2027-01-01", cache=False),
                               daten=self._daten, ausgabe=lambda z: None, heute="2027-01-02")
            for stichtag in ("2999-01-01", "2027-01-01"):   # Zukunft und Vergangenheit: nie speichern, nur der Stichtag heute
                with self.subTest(stichtag=stichtag), self.assertRaises(SystemExit):
                    self.sn.nachziehen(pfad, True, None, stichtag, quelle=self.sn.Quelle(stichtag, cache=False),
                                       daten=self._daten, ausgabe=lambda z: None, heute="2027-01-02")
        with open(pfad, encoding="utf-8") as f:
            self.assertEqual(f.read(), vorher)

    def test_dokumentnummer_juenger_als_geltende_bleibt(self):
        """ASGG § 7: die dokumentnummer ist die künftige Fassung, die geltende steht unter bekannt: nie zurückziehen."""
        norm = _norm("G", "§", "1", dokumentnummer=self.NEU, bekannt=[self.ALT])
        r, normen, _, _ = self._lauf([norm], "2026-12-17", speichern=True, heute="2026-12-17")
        self.assertEqual((len(r["nachgezogen"]), len(r["vorgezogen"])), (0, 1))
        self.assertEqual(normen[0]["dokumentnummer"], self.NEU)

    def test_ohne_bekannt_und_ausser_kraft_unberuehrt(self):
        normen = [_norm("G", "§", "1"), self._norm(ausser_kraft="2026-12-31"), self._norm(gilt_ab="2030-01-01")]
        r, _, _, _ = self._lauf(normen, "2027-01-01")
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"]), r["aktuell"]), (0, 0, 0))

    def test_nor_daten_aus_dem_zwischenspeicher(self):
        html = ('<h1 class="Titel">Inkrafttretensdatum</h1><p class="ErlText">01.01.2027</p>'
                '<h1 class="Titel">Außerkrafttretensdatum</h1><p class="ErlText">31.12.2027</p>')
        offen = '<h1>Inkrafttretensdatum</h1><p>19.12.1945</p><h1>Außerkrafttretensdatum</h1><p>01.01.9000</p>'
        with tempfile.TemporaryDirectory() as tmp:
            for name, inhalt in (("NOR90001.html", html), ("NOR90002.html", offen)):
                with open(os.path.join(tmp, name), "w", encoding="utf-8") as f:
                    f.write(inhalt)
            with mock.patch.dict(os.environ, {"RIS_CACHE_DIRS": tmp}):
                self.assertEqual(self.sn.nor_daten("NOR90001"), ("2027-01-01", "2027-12-31"))
                self.assertEqual(self.sn.nor_daten("NOR90002"), ("1945-12-19", None))
                self.assertIsNone(self.sn.nor_daten("NOR90003"))

    def test_stand_meldet_geltende_bekannte_fassung_offen(self):
        """`ris.py stand` ohne Option: ist die heute geltende Fassung eine bekannte, steht der Eintrag OFFEN da; eine bewusst
        vorgezogene dokumentnummer (die geltende ist ihre Vorgängerin) bleibt still."""
        gilt = {"nor": "NOR1001", "ab": "2020-01-01", "bis": "9999-12-31", "kundmachung": "BGBl. I Nr. 1/2020"}
        norm = _norm("G", "§", "1", dokumentnummer="NOR1000", bekannt=["NOR1001"])
        pfad = tempfile.NamedTemporaryFile("w", suffix=".json", encoding="utf-8", delete=False)
        json.dump({"stand": "2026-06-01", "normen": [norm], "judikatur": [], "offen": []}, pfad)
        pfad.close()
        self.addCleanup(lambda: os.unlink(pfad.name))
        ausgabe = io.StringIO()
        with mock.patch.object(ris, "fassung", return_value=gilt), contextlib.redirect_stdout(ausgabe):
            self.assertEqual(ris.main(["stand", "--datei", pfad.name]), 0)
        self.assertIn("OFFEN G § 1", ausgabe.getvalue())
        self.assertIn("angekündigte Fassung NOR1001 gilt seit 2020-01-01", ausgabe.getvalue())
        self.assertIn("--nachziehen", ausgabe.getvalue())
        self.assertIn("1 offen.", ausgabe.getvalue())
        # vorgezogen: die dokumentnummer ist die Folgefassung der heute geltenden
        folge = {"nor": "NOR1000", "ab": "2090-01-01", "bis": "9999-12-31", "kundmachung": ""}
        gilt_bis = {**gilt, "bis": "2089-12-31"}
        ausgabe = io.StringIO()
        with mock.patch.object(ris, "fassung", side_effect=[gilt_bis, folge]), contextlib.redirect_stdout(ausgabe):
            ris.main(["stand", "--datei", pfad.name])
        self.assertNotIn("OFFEN", ausgabe.getvalue())
        self.assertIn("0 offen.", ausgabe.getvalue())

    def test_aufruf_schliesst_sich_aus(self):
        for extra in (["--hash-nachtragen"], ["--norm", "G § 1"], ["--gericht", "Vwgh"]):
            with self.subTest(extra=extra), contextlib.redirect_stderr(io.StringIO()):
                with self.assertRaises(SystemExit):
                    ris.main(["stand", "--nachziehen", *extra])
        with contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(SystemExit):
                ris.main(["stand", "--offline"])

    # --- Review-Befunde (reviews/2026-12-17-ris-nachziehen.md, „Review-Befunde“) ---------------------------------------------

    def _viele(self, n=5):
        return [_norm("G", "§", str(i), dokumentnummer=self.ALT, bekannt=[self.NEU]) for i in range(1, n + 1)]

    def test_aktuell_raeumt_abgelaufene_bekannt_nach_historisch(self):
        """ASGG § 7 / BAO § 86: die dokumentnummer gilt schon, die abgelaufene Vorgängerin steht noch unter bekannt."""
        norm = self._norm(dokumentnummer=self.NEU, bekannt=[self.ALT])
        r, normen, zeilen, pfad = self._lauf([norm], "2027-01-01")   # Probelauf ändert nichts
        self.assertEqual((len(r["nachgezogen"]), r["aktuell"], len(r["aufgeraeumt"])), (0, 1, 1))
        self.assertEqual(normen[0]["bekannt"], [self.ALT])
        self.assertTrue(any("aufgeräumt G § 1" in z and self.ALT in z for z in zeilen))
        r, normen, zeilen, _ = self._lauf([norm], "2027-01-01", speichern=True)
        n = normen[0]
        self.assertEqual((n["dokumentnummer"], n["historisch"]), (self.NEU, [self.ALT]))
        self.assertNotIn("bekannt", n)
        self.assertTrue(any(z.startswith("Gespeichert") and "1 aufgeräumt" in z for z in zeilen))
        # derselbe Eintrag am Tag vor dem Inkrafttreten: bewusst vorgezogen, unverändert
        r, normen, _, _ = self._lauf([norm], "2026-12-31", speichern=True)
        self.assertEqual((len(r["vorgezogen"]), len(r["aufgeraeumt"]), normen[0]["bekannt"]), (1, 0, [self.ALT]))

    def test_aufraeumen_grenzen_und_eigene_nummer(self):
        daten = {"A": ("2020-01-01", "2026-12-31"), "B": ("2027-01-01", None)}.get
        n = self._norm(dokumentnummer="N", bekannt=["A", "B"])
        self.assertIsNone(self.sn.aufraeumen(n, "2026-12-31", daten))   # A gilt am Stichtag noch (bis == Stichtag)
        e, h = self.sn.aufraeumen(n, "2027-01-01", daten)               # A ist seit gestern abgelaufen
        self.assertEqual((e["bekannt"], e["historisch"]), (["B"], ["A"]))
        self.assertTrue(any("B bleibt unter bekannt" in x for x in h))
        # die eigene dokumentnummer unter bekannt (Integrieren eines alten Paketzweigs) entfällt dort, ohne nach historisch zu gehen
        e, h = self.sn.aufraeumen(self._norm(dokumentnummer="N", bekannt=["N"]), "2027-01-01", daten)
        self.assertNotIn("bekannt", e)
        self.assertNotIn("historisch", e)
        self.assertTrue(any("stand auch unter bekannt" in x for x in h))
        # ohne Metadaten bleibt die Nummer mit Hinweis „von Hand prüfen“
        e, h = self.sn.aufraeumen(self._norm(dokumentnummer="N", bekannt=["A", "Z"]), "2027-01-01", daten)
        self.assertEqual(e["bekannt"], ["Z"])
        self.assertTrue(any("Z bleibt unter bekannt" in x and "von Hand prüfen" in x for x in h))

    def test_landesrecht_aufraeumen_ueber_den_vortag(self):
        n = self._norm(dokumentnummer=self.NEU, bekannt=["LWI1", "LWI2"])
        e, h = self.sn.aufraeumen(n, "2027-01-01", {}.get, vortag=lambda: "LWI1")
        self.assertEqual((e["bekannt"], e["historisch"]), (["LWI2"], ["LWI1"]))
        self.assertTrue(any("LWI2 bleibt unter bekannt (Datum unbekannt" in x for x in h))

    def test_grenzen_hash_befristet_und_hinweis(self):
        f = {"nor": self.NEU, "ab": "2027-01-01", "bis": "2027-12-31"}
        for stand, bleibt in (("2027-01-01", True), ("2026-12-31", False)):   # hash_stand == Inkrafttreten gehört zur neuen Fassung
            with self.subTest(hash_stand=stand):
                e, _ = self.sn.anwenden(self._norm(hash="sha256:" + "a" * 64, hash_art="norm-text-v1", hash_stand=stand),
                                        f, "2027-01-01", {}.get)
                self.assertEqual("hash" in e, bleibt)
        for bef, bleibt in (("2027-01-01", True), ("2026-12-31", False)):
            with self.subTest(befristet=bef):
                e, h = self.sn.anwenden(self._norm(befristet=bef), f, "2027-01-01", {}.get)
                self.assertEqual("befristet" in e, bleibt)
                self.assertEqual(any("gehörte zur alten Fassung" in x for x in h), not bleibt)
        # GSVG § 27f: die neue Fassung endet am `befristet` des Eintrags: kein Hinweis „keine Folgefassung bekannt“
        for extra, hinweis in (({}, True), ({"befristet": "2027-12-31"}, False), ({"ausser_kraft": "2027-12-31"}, False),
                               ({"befristet": "2028-12-31"}, True)):
            with self.subTest(extra=extra):
                _, h = self.sn.anwenden(self._norm(**extra), f, "2027-01-01", {}.get)
                self.assertEqual(any("keine Folgefassung bekannt" in x for x in h), hinweis)
        _, h = self.sn.anwenden(self._norm(hash="sha256:" + "a" * 64, hash_art="norm-text-v1"), f, "2027-01-01", {}.get)
        self.assertTrue(any("hash ohne hash_stand" in x for x in h))   # nicht angefasst

    def test_grenzen_entscheide(self):
        stichtag = "2027-01-01"
        def art(**extra):
            q = self.sn.Quelle(stichtag, cache=False)
            with mock.patch.object(ris, "fassung", self._fassung):
                return self.sn.entscheide(self._norm(**extra), stichtag, q, self._daten)[0]
        self.assertEqual(art(ausser_kraft="2027-01-01"), "ohne")
        self.assertEqual(art(ausser_kraft="2027-01-02"), "nachziehen")
        self.assertEqual(art(gilt_ab="2027-01-01"), "nachziehen")
        self.assertEqual(art(gilt_ab="2027-01-02"), "ohne")
        # die dokumentnummer beginnt am selben Tag wie die geltende Fassung: nicht zurückziehen (>=)
        for ab_dok, erwartet in (("2027-01-01", "vorgezogen"), ("2026-12-31", "nachziehen")):
            q = mock.Mock(offline=False)
            q.fassung.return_value = (True, {"nor": "B", "ab": "2027-01-01", "bis": None})
            n = {"kurz": "G", "dokumentnummer": "A", "bekannt": ["B"]}
            self.assertEqual(self.sn.entscheide(n, stichtag, q, {"A": (ab_dok, None)}.get)[0], erwartet)

    def test_grenzen_rueckfall(self):
        n = {"dokumentnummer": "A", "bekannt": ["B"]}
        d = {"A": ("2020-01-01", "2026-12-30"), "B": ("2026-12-31", "2027-01-01")}.get
        self.assertIsNone(self.sn._rueckfall(n, "2026-12-30", d))                  # A gilt am Stichtag noch (bis == Stichtag)
        self.assertEqual(self.sn._rueckfall(n, "2026-12-31", d)["nor"], "B")       # B beginnt am Stichtag
        self.assertEqual(self.sn._rueckfall(n, "2027-01-01", d)["nor"], "B")       # B endet am Stichtag
        self.assertIsNone(self.sn._rueckfall(n, "2027-01-02", d))                  # B ist abgelaufen
        self.assertIsNone(self.sn._rueckfall(n, "2026-12-30", {"A": ("2020-01-01", "2026-12-29"), "B": ("2026-12-31", None)}.get))
        # A und B überlappen am Stichtag (A endet an dem Tag, an dem B beginnt): A gilt noch, also nicht entscheiden
        self.assertIsNone(self.sn._rueckfall(n, "2026-12-31", {"A": ("2020-01-01", "2026-12-31"), "B": ("2026-12-31", None)}.get))

    def test_landesrecht_online_ueber_den_vortag(self):
        """Dokument nicht zu haben: Die Fassung am Tag vor dem Inkrafttreten der geltenden muss die dokumentnummer sein."""
        norm = self._norm(land="W")
        r, normen, _, _ = self._lauf([norm], "2027-01-01", speichern=True, daten="nein")
        self.assertEqual(self.aufrufe, ["2027-01-01", "2026-12-31"])
        self.assertEqual((normen[0]["dokumentnummer"], normen[0]["historisch"]), (self.NEU, [self.ALT]))
        # am Vortag gilt etwas anderes: unentschieden, nichts geändert
        self.verlauf = [(self.FRUEH, "2000-01-01", "2019-12-31"), (self.ALT, "2020-01-01", "2026-12-31"), (self.NEU, "2027-01-01", None)]
        r, normen, _, _ = self._lauf([self._norm(land="W", dokumentnummer=self.FRUEH)], "2027-01-01", speichern=True, daten="nein")
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"]), normen[0]["dokumentnummer"]), (0, 1, self.FRUEH))
        # am Vortag keine Fassung: ebenso
        self.verlauf = [(self.NEU, "2027-01-01", None)]
        r, _, _, _ = self._lauf([self._norm(land="W")], "2027-01-01", daten="nein")
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"])), (0, 1))

    def test_landesrecht_wird_nicht_als_bundesdokument_geholt(self):
        geholt: list[str] = []
        def holen(nor, max_abfragen, pause):
            geholt.append(nor)
            raise gf.LadeFehler("kein Dokument")   # ohne Ursache: kein Netzfehler
        with mock.patch.object(gf, "nor_dokument", holen), mock.patch.object(self.sn, "nor_daten", lambda nor: None), \
                contextlib.redirect_stderr(io.StringIO()):
            m = self.sn.Metadaten(offline=False)
            for nummer in ("LWI12345", "LKT00001", "NOR1", "NOR2", "NOR3", "NOR4"):
                self.assertIsNone(m(nummer))
        self.assertEqual(geholt, ["NOR1", "NOR2", "NOR3", "NOR4"])   # und 4 Fehler ohne Netzursache brechen nicht ab

    def test_metadaten_netzfehler_und_grenze_brechen_ab(self):
        def netz(nor, max_abfragen, pause):
            raise gf.LadeFehler("kein Netz") from hoeflich.AbrufFehler("kein Netz", url="u")
        def nicht_gefunden(nor, max_abfragen, pause):
            raise gf.LadeFehler("404") from hoeflich.AbrufFehler("404", url="u", status=404)
        def grenze(nor, max_abfragen, pause):
            raise hoeflich.AbfragelimitFehler(300, 300)
        with mock.patch.object(self.sn, "nor_daten", lambda nor: None), contextlib.redirect_stderr(io.StringIO()):
            with mock.patch.object(gf, "nor_dokument", nicht_gefunden):
                m = self.sn.Metadaten(offline=False)
                for i in range(6):
                    self.assertIsNone(m(f"NOR{i}"))   # 404 ist kein Netzfehler
            with mock.patch.object(gf, "nor_dokument", netz):
                m = self.sn.Metadaten(offline=False)
                m("NOR1"), m("NOR2")
                with self.assertRaises(self.sn.Abbruch):
                    m("NOR3")
            with mock.patch.object(gf, "nor_dokument", grenze), self.assertRaises(self.sn.Abbruch) as cm:
                self.sn.Metadaten(offline=False)("NOR1")
            self.assertIn("nichts geändert", str(cm.exception))

    def test_tageszwischenspeicher_gilt_nur_am_tag_und_liegt_im_unterordner(self):
        n = self._norm()
        with tempfile.TemporaryDirectory() as tmp, tempfile.TemporaryDirectory() as fremd, \
                mock.patch.dict(os.environ, {"RIS_CACHE_SCHREIBEN": tmp, "RIS_CACHE_DIRS": fremd}), \
                mock.patch.object(ris, "fassung", self._fassung):
            tag = "2088-01-01"
            q = self.sn.Quelle(tag, heute=tag)
            q.fassung(n)
            q.fassung(n, "2087-12-31")
            self.assertEqual(len(self.aufrufe), 2)
            datei = os.path.join(tmp, "nachziehen", f"{tag}.json")
            with open(datei, encoding="utf-8") as f:
                d = json.load(f)
            self.assertEqual((d["abgerufen"], sorted(d["fassungen"])), (tag, ["|999|§|1", "|999|§|1|2087-12-31"]))
            self.assertFalse(os.path.exists(os.path.join(tmp, f"NACHZIEHEN_{tag}.json")))   # nicht lose im Wurzelverzeichnis
            q2 = self.sn.Quelle(tag, heute=tag)   # zweiter Lauf am selben Tag: keine Abfrage mehr
            self.assertEqual((q2.fassung(n)[1], q2.fassung(n, "2087-12-31")[0]), (q.gemerkt["|999|§|1"], True))
            self.assertEqual(len(self.aufrufe), 2)
            self.sn.Quelle(tag, heute="2088-01-02").fassung(n)   # am nächsten Tag veraltet
            self.assertEqual(len(self.aufrufe), 3)
            self.sn.Quelle(tag, heute="2088-01-02", frisch=True).fassung(n)   # --frisch
            self.assertEqual(len(self.aufrufe), 4)
            # aus einem anderen Zwischenspeicher (RIS_CACHE_DIRS) lesen
            os.makedirs(os.path.join(fremd, "nachziehen"))
            with open(os.path.join(fremd, "nachziehen", "2089-01-01.json"), "w", encoding="utf-8") as f:
                json.dump({"abgerufen": "2089-01-01", "fassungen": {"|999|§|1": {"nor": "NOR5", "ab": "2089-01-01", "bis": None}}}, f)
            self.assertEqual(self.sn.Quelle("2089-01-01", heute="2089-01-01").fassung(n)[1]["nor"], "NOR5")
            self.assertEqual(len(self.aufrufe), 4)

    def test_tageszwischenspeicher_nach_jeder_antwort_auch_bei_abbruch(self):
        antworten = iter([{"nor": self.NEU, "ab": "2027-01-01", "bis": None}, None])
        def fassung(*a, **k):
            try:
                return next(antworten)
            except StopIteration:
                raise KeyboardInterrupt from None
        with tempfile.TemporaryDirectory() as tmp, mock.patch.dict(os.environ, {"RIS_CACHE_SCHREIBEN": tmp}):
            self._datei(self._viele())
            with mock.patch.object(ris, "fassung", fassung), self.assertRaises(KeyboardInterrupt):
                self.sn.nachziehen(self.pfad, False, None, "2088-01-01", heute="2088-01-01", daten=self._daten, ausgabe=lambda z: None)
            with open(os.path.join(tmp, "nachziehen", "2088-01-01.json"), encoding="utf-8") as f:
                self.assertEqual(sorted(json.load(f)["fassungen"]), ["|999|§|1", "|999|§|2"])   # nichts ging verloren

    def test_abbruch_nach_drei_netzfehlern_in_folge(self):
        def aus(*a, **k):
            self.aufrufe.append(a[3])
            raise hoeflich.AbrufFehler("kein Netz", url="u")
        with contextlib.redirect_stderr(io.StringIO()):
            with self.assertRaises(self.sn.Abbruch) as cm:
                self._lauf(self._viele(6), "2027-01-01", speichern=True, fassung=aus)
        self.assertIn("RIS nicht erreichbar", str(cm.exception))
        self.assertIn("nichts geändert", str(cm.exception))
        self.assertEqual(len(self.aufrufe), 3)   # nach der dritten Abfrage in Folge ist Schluss
        with open(self.pfad, encoding="utf-8") as f:
            self.assertEqual({n["dokumentnummer"] for n in json.load(f)["normen"]}, {self.ALT})
        # ein Erfolg setzt den Zähler zurück: aus, aus, ok, aus, aus läuft durch
        folge = iter([False, False, True, False, False])
        def wechsel(*a, **k):
            if next(folge):
                return self._fassung(*a, **k)
            raise hoeflich.AbrufFehler("kein Netz", url="u")
        with contextlib.redirect_stderr(io.StringIO()):
            r, _, _, _ = self._lauf(self._viele(5), "2027-01-01", fassung=wechsel)
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"])), (1, 4))

    def test_abfragelimit_und_ris_fehler_sind_kein_stiller_abbruch(self):
        def limit(*a, **k):
            raise hoeflich.AbfragelimitFehler(300, 300)
        with self.assertRaises(self.sn.Abbruch) as cm:
            self._lauf(self._viele(2), "2027-01-01", fassung=limit)
        self.assertIn("Abgebrochen, nichts geändert", str(cm.exception))
        def ris_fehler(*a, **k):
            raise SystemExit("RIS-Fehler: kaputt")   # aus ris.abfrage
        with contextlib.redirect_stderr(io.StringIO()):
            r, _, _, _ = self._lauf(self._viele(2), "2027-01-01", fassung=ris_fehler)   # zählt als ausgefallene Abfrage
        self.assertEqual(len(r["unentschieden"]), 2)

    def test_entscheidung_ohne_ris_antwort_wird_nicht_gespeichert(self):
        folge = iter([False, True])
        def erst_aus(*a, **k):
            if next(folge):
                return self._fassung(*a, **k)
            raise hoeflich.AbrufFehler("kein Netz", url="u")
        with contextlib.redirect_stderr(io.StringIO()):
            r, normen, zeilen, _ = self._lauf(self._viele(2), "2027-01-01", speichern=True, fassung=erst_aus)
        self.assertEqual([n["dokumentnummer"] for n in normen], [self.ALT, self.NEU])   # nur die mit RIS-Antwort
        self.assertEqual(len(r["unentschieden"]), 1)
        self.assertIn("nur mit ausdrücklichem --offline", r["unentschieden"][0])
        # ausdrücklich --offline: nach dem Zwischenspeicher, aber sichtbar gekennzeichnet und gezählt
        r, normen, zeilen, _ = self._lauf(self._viele(2), "2027-01-01", speichern=True, offline=True)
        self.assertEqual([n["dokumentnummer"] for n in normen], [self.NEU, self.NEU])
        self.assertTrue(all(g["quelle"] == self.sn.OHNE_ANTWORT for g in r["nachgezogen"]))
        text = "\n".join(zeilen)
        self.assertIn("ACHTUNG: 2 Entscheidung(en) ohne RIS-Antwort", text)
        self.assertEqual(text.count("[ohne RIS-Antwort, nur Zwischenspeicher]"), 2)

    def test_stichtag_streng_und_speichern_nur_heute(self):
        self._datei([self._norm()])
        with mock.patch.object(ris, "fassung", self._fassung):
            for text in ("1.1.2027", "2027-1-1", "20270101", "2027-13-01", "2027-02-30", " 2027-01-01", "2027-01-01\n", "2027-W01-1"):
                for speichern in (False, True):
                    with self.subTest(datum=text, speichern=speichern), self.assertRaises(SystemExit) as cm:
                        self.sn.nachziehen(self.pfad, speichern, None, text, offline=True, ausgabe=lambda z: None, heute="2027-01-01")
                    self.assertIn("JJJJ-MM-TT", str(cm.exception))
            self.assertEqual(self.aufrufe, [])
            with open(self.pfad, encoding="utf-8") as f:
                vorher = f.read()
            with self.assertRaises(SystemExit) as cm:   # früherer Stichtag: --speichern nur für heute
                self.sn.nachziehen(self.pfad, True, None, "2027-01-01", quelle=self.sn.Quelle("2027-01-01", cache=False),
                                   daten=self._daten, ausgabe=lambda z: None, heute="2027-03-03")
            self.assertIn("nur mit dem Stichtag heute", str(cm.exception))
            with open(self.pfad, encoding="utf-8") as f:
                self.assertEqual(f.read(), vorher)
            self.sn.nachziehen(self.pfad, False, None, "2027-01-01", quelle=self.sn.Quelle("2027-01-01", cache=False),
                               daten=self._daten, ausgabe=lambda z: None, heute="2027-03-03")   # als Probelauf erlaubt

    def test_unbekanntes_gesetz_und_ris_zustand_bleibt_unveraendert(self):
        self._datei([self._norm()])
        with self.assertRaises(SystemExit) as cm:
            self.sn.nachziehen(self.pfad, False, "XYZ", "2027-01-01", offline=True, ausgabe=lambda z: None, heute="2027-01-01")
        self.assertIn("Kein Gesetz mit dem Kurznamen „XYZ“", str(cm.exception))
        vorher = (ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN, ris._ABFRAGEN, ris._CLIENT.abfragen)
        pausen: list[float] = []
        def fassung(*a, **k):
            pausen.append(ris.PAUSE_SEKUNDEN)
            return self._fassung(*a, **k)
        self._lauf([self._norm()], "2027-01-01", max_abfragen=77, pause=0.1, fassung=fassung)
        self.assertEqual(pausen, [1.0])   # höchstens 1 Abfrage pro Sekunde, auch bei --pause 0.1
        self.assertEqual((ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN, ris._ABFRAGEN, ris._CLIENT.abfragen), vorher)
        with contextlib.redirect_stderr(io.StringIO()), self.assertRaises(self.sn.Abbruch):
            self._lauf(self._viele(4), "2027-01-01", max_abfragen=77,
                       fassung=lambda *a, **k: (_ for _ in ()).throw(hoeflich.AbrufFehler("kein Netz", url="u")))
        self.assertEqual((ris.PAUSE_SEKUNDEN, ris.MAX_ABFRAGEN, ris._ABFRAGEN, ris._CLIENT.abfragen), vorher)

    def test_hash_bestand_zahlen_und_doppelte_neue_nummer(self):
        r, _, zeilen, _ = self._lauf([self._norm()], "2027-01-01")
        self.assertIn("bekannt 1 → 0, ohne_grund 0 → 1", "\n".join(zeilen))
        # die neue Nummer ist schon die dokumentnummer eines anderen Eintrags: unentschieden
        andere = _norm("H", "§", "1", dokumentnummer=self.NEU)
        r, normen, _, _ = self._lauf([self._norm(), andere], "2027-01-01", speichern=True)
        self.assertEqual((len(r["nachgezogen"]), len(r["unentschieden"])), (0, 1))
        self.assertIn("ist schon die dokumentnummer von H § 1", r["unentschieden"][0])
        self.assertEqual(normen[0]["dokumentnummer"], self.ALT)

    def test_gsvg_hinweis_im_lauf(self):
        r, _, _, _ = self._lauf([self._norm(befristet="2027-12-31")], "2027-01-01")
        self.assertFalse(any("Folgefassung" in h for h in r["nachgezogen"][0]["hinweise"]))
        r, _, _, _ = self._lauf([self._norm()], "2027-01-01")
        self.assertTrue(any("keine Folgefassung bekannt" in h for h in r["nachgezogen"][0]["hinweise"]))

    def test_alte_tageszwischenspeicher_werden_weggeraeumt(self):
        import time
        with tempfile.TemporaryDirectory() as tmp, mock.patch.dict(os.environ, {"RIS_CACHE_SCHREIBEN": tmp}):
            ordner = os.path.join(tmp, "nachziehen")
            os.makedirs(ordner)
            jetzt = time.time()
            dateien = {os.path.join(ordner, "2020-01-01.json"): 14.5, os.path.join(tmp, "NACHZIEHEN_2020-01-01.json"): 14.5,
                       os.path.join(ordner, "2027-01-01.json"): 13.5, os.path.join(tmp, "anderes.json"): 400}
            for pfad, tage in dateien.items():
                with open(pfad, "w", encoding="utf-8") as f:
                    f.write("{}")
                os.utime(pfad, (jetzt - tage * 86400, jetzt - tage * 86400))
            self.assertEqual(self.sn.Quelle("2088-01-01", cache=False).alte_wegraeumen(), 0)
            self.assertEqual(self.sn.Quelle("2088-01-01").alte_wegraeumen(), 2)
            self.assertEqual(sorted(os.listdir(ordner)), ["2027-01-01.json"])
            self.assertTrue(os.path.exists(os.path.join(tmp, "anderes.json")))   # fremde Dateien bleiben
            # und jeder Lauf räumt auf
            alt = os.path.join(ordner, "2019-01-01.json")
            with open(alt, "w", encoding="utf-8") as f:
                f.write("{}")
            os.utime(alt, (jetzt - 20 * 86400, jetzt - 20 * 86400))
            self._lauf([self._norm()], "2027-01-01", cache=True)
            self.assertFalse(os.path.exists(alt))

    def test_aufruf_ungueltiges_datum_und_unbekanntes_gesetz(self):
        self._datei([self._norm()])
        for extra in (["--datum", "1.1.2027"], ["--gesetz", "XYZ", "--datum", "2027-01-01"]):
            with self.subTest(extra=extra), contextlib.redirect_stderr(io.StringIO()):
                with self.assertRaises(SystemExit):
                    ris.main(["stand", "--datei", self.pfad, "--nachziehen", "--offline", *extra])


if __name__ == "__main__":
    unittest.main()
