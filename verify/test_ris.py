#!/usr/bin/env python3
"""Offline-Tests für tools/ris.py und Konsistenzprüfung von stand.json.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_ris.py
"""

import contextlib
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

    def test_stand_json_konsistent(self):
        pfad = os.path.join(ROOT, "stand.json")
        with open(pfad, encoding="utf-8") as f:
            cfg = json.load(f)

        self.assertIn("stand", cfg)
        self.assertIn("normen", cfg)
        gesehen = set()
        nor_re = re.compile(r"^(NOR|L[A-Z]{2})[0-9]{5,}$")
        for n in cfg["normen"]:
            self.assertRegex(n["dokumentnummer"], nor_re, f"Ungültige Dokumentnummer: {n}")
            schluessel = (n.get("land"), n["gesetzesnummer"], n["art"], n["nummer"])
            self.assertNotIn(schluessel, gesehen, f"Doppelter Eintrag in stand.json: {schluessel}")
            gesehen.add(schluessel)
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


if __name__ == "__main__":
    unittest.main()
