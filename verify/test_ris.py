#!/usr/bin/env python3
"""Offline-Tests für tools/ris.py und Konsistenzprüfung von stand.json.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_ris.py
"""

import json
import os
import re
import sys
import unittest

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
    def test_norm_nummer(self):
        self.assertEqual(ris.norm_nummer("§ 11a"), "11a")
        self.assertEqual(ris.norm_nummer("Art. 44"), "44")
        self.assertEqual(ris.norm_nummer("Artikel 15"), "15")
        self.assertEqual(ris.norm_nummer("§ 33"), "33")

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


if __name__ == "__main__":
    unittest.main()
