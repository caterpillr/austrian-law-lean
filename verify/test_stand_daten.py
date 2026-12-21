#!/usr/bin/env python3
"""Tests für tools/stand_daten.py (Rechtsstand je Gesetz in `stand/`), offline.

* Laden und Speichern des echten Stands ändert keine Datei (Byte-Gleichheit, Rundweg).
* `speichern` schreibt nur die Datei des geänderten Gesetzes; eine neue Norm eines neuen Gesetzes bekommt eine eigene Datei,
  eine Datei ohne Einträge verschwindet.
* Ein anderer Kurzname behält den Dateinamen (Zuordnung über Land und Gesetzesnummer im Kopf der Datei).
* Gleiche Gesetzesnummer in zwei Ländern: zwei Dateien.
* `pruefen` meldet ein altes stand.json und eine Norm in der Datei eines anderen Gesetzes.
* Ein neuer Dateiname weicht einem bestehenden aus (gleicher Kurzname und Nummer, anderes Land); Judikatur über Alias.
* `nachmergen`: Merge eines Zweigs von vor der Aufteilung behält die Änderungen beider Seiten; Konflikt mit Markern.
* `laden_rev` liest den Stand aus git, auch aus einer Revision mit dem alten stand.json.
"""
import json
import shutil
import subprocess
import sys
import tempfile
import unittest
import unittest.mock
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402


def norm(kurz, gnr, nummer, nor, land=None):
    n = {"kurz": kurz, "gesetzesnummer": gnr, "art": "§", "nummer": nummer, "dokumentnummer": nor, "dateien": []}
    if land:
        n = {"land": land, **n}
    return n


class SpeichernTest(unittest.TestCase):
    def setUp(self):
        self.tmp = Path(tempfile.mkdtemp())

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def kopie(self) -> Path:
        """Kopie des echten Stands, geordnet (ein falsch abgelegter Eintrag meldet `pruefen` in check_sources.sh)."""
        shutil.copytree(ROOT / "stand", self.tmp / "stand")
        stand_daten.speichern(stand_daten.laden(self.tmp), self.tmp)
        return self.tmp

    def test_rundweg_echter_stand(self):
        if stand_daten.pruefen(ROOT):
            self.skipTest("stand/ nicht in Ordnung; das meldet stand_daten.py pruefen")
        w = self.kopie()
        vorher = {f.name: f.read_bytes() for f in (w / "stand").glob("*.json")}
        self.assertEqual(stand_daten.speichern(stand_daten.laden(w), w), [])
        self.assertEqual({f.name: f.read_bytes() for f in (w / "stand").glob("*.json")}, vorher)
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_nur_geaenderte_datei(self):
        w = self.kopie()
        d = stand_daten.laden(w)
        abgb = next(n for n in d["normen"] if n.get("kurz") == "ABGB")
        abgb["dateien"] = sorted(set(abgb.get("dateien", [])) | {"AustrianLawLean/X.lean"})
        self.assertEqual(stand_daten.speichern(d, w), ["ABGB-10001622.json"])
        d["normen"].append(norm("NeuG", "29999999", "1", "NOR99999991"))
        self.assertEqual(stand_daten.speichern(d, w), ["NeuG-29999999.json"])
        d["normen"] = [n for n in d["normen"] if n.get("gesetzesnummer") != "29999999"]
        self.assertEqual(stand_daten.speichern(d, w), ["NeuG-29999999.json"])
        self.assertFalse((w / "stand" / "NeuG-29999999.json").exists())

    def test_kurzname_geaendert_behaelt_datei(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("AltG", "20000001", "1", "NOR1")]}
        stand_daten.speichern(d, w / "stand")
        d["normen"][0]["kurz"] = "NeuG"
        self.assertEqual(stand_daten.speichern(d, w / "stand"), ["AltG-20000001.json"])
        self.assertEqual(sorted(f.name for f in (w / "stand").glob("*.json")), ["AltG-20000001.json", "kopf.json"])
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_gleiche_nummer_zwei_laender(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("JSchG", "20000130", "1", "LOO1", "Oberösterreich"),
                                                norm("JSchG", "20000130", "2", "LWI1", "Wien")]}
        stand_daten.speichern(d, w / "stand")
        namen = sorted(f.name for f in (w / "stand").glob("*.json"))
        self.assertEqual(len(namen), 3, namen)
        geladen = stand_daten.laden(w)
        self.assertEqual(sorted(n["dokumentnummer"] for n in geladen["normen"]), ["LOO1", "LWI1"])
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_pruefen_findet_fehler(self):
        w = self.kopie()
        (w / "stand.json").write_text("{}\n", encoding="utf-8")
        self.assertTrue(any("stand.json gibt es nicht mehr" in f for f in stand_daten.pruefen(w)))
        (w / "stand.json").unlink()
        abgb = json.loads((w / "stand" / "ABGB-10001622.json").read_text(encoding="utf-8"))
        stgb_pfad = w / "stand" / "StGB-10002296.json"
        stgb = json.loads(stgb_pfad.read_text(encoding="utf-8"))
        stgb["normen"].append(abgb["normen"][0])
        stgb_pfad.write_text(stand_daten.formatieren(stgb), encoding="utf-8")
        self.assertTrue(any("Einträge gehören in andere Dateien" in f for f in stand_daten.pruefen(w)))


    def test_neuer_name_weicht_bestehendem_aus(self):
        # Kärnten hat die Datei schon; ein Burgenländer Gesetz mit gleichem Kurznamen und gleicher Nummer (Land
        # alphabetisch davor) darf ihren Namen nicht bekommen
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("K-CPG", "10000040", "1", "LKT1", "Kärnten")]}
        stand_daten.speichern(d, w / "stand")
        self.assertTrue((w / "stand" / "K-CPG-10000040.json").exists())
        d["normen"].append(norm("K-CPG", "10000040", "1", "LBG1", "Burgenland"))
        self.assertEqual(stand_daten.speichern(d, w / "stand"), ["K-CPG-Burgenland-10000040.json"])
        kaernten = json.loads((w / "stand" / "K-CPG-10000040.json").read_text(encoding="utf-8"))
        self.assertEqual(kaernten["land"], "Kärnten")
        self.assertEqual(stand_daten.pruefen(w), [])

    def test_judikatur_alias(self):
        d = {"normen": [norm("BKUVG", "10008215", "1", "NOR1")],
             "judikatur": [{"norm": "B-KUVG §1", "gericht": "Vwgh"}, {"norm": "EMRK Art6", "gericht": "Vfgh"}]}
        v = stand_daten.verteilen(d)
        self.assertEqual(v["BKUVG-10008215.json"]["judikatur"], [d["judikatur"][0]])
        self.assertEqual(v[stand_daten.ALLGEMEIN]["judikatur"], [d["judikatur"][1]])

    def test_indizes_kopf_und_gate(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("ABGB", "10001622", "1", "NOR1"),
                                               norm("OhneG", "20009999", "1", "NOR2")]}
        stand_daten.speichern(d, w / "stand")
        # Ohne indizes: kein Fehler (das Gate bleibt grün), nur ein Hinweis; die Webseite ordnet das Gesetz unter „Ohne Zuordnung“ ein
        self.assertEqual(stand_daten.pruefen(w), [])
        self.assertEqual(stand_daten.ohne_indizes(w), ["ABGB-10001622.json", "OhneG-20009999.json"])
        r = subprocess.run([sys.executable, str(ROOT / "tools" / "stand_daten.py"), "pruefen", "--wurzel", str(w)],
                           capture_output=True, text=True)
        self.assertEqual(r.returncode, 0, r.stdout)
        self.assertIn("HINWEIS: 2 Gesetz(e) ohne `indizes`", r.stdout)
        # Indizes setzen: einmal gefüllt, einmal ausdrücklich leer ("ohne Index")
        geaendert = stand_daten.setze_indizes({
            (None, "10001622"): ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"],
            (None, "20009999"): [],
        }, w / "stand")
        self.assertEqual(sorted(geaendert), ["ABGB-10001622.json", "OhneG-20009999.json"])
        self.assertEqual(stand_daten.pruefen(w), [])
        self.assertEqual(stand_daten.ohne_indizes(w), [])
        # Rundweg laden -> speichern bewahrt indizes (auch die leere Liste)
        self.assertEqual(stand_daten.speichern(stand_daten.laden(w), w), [])
        idx = stand_daten.indizes(w)
        self.assertEqual(idx[(None, "10001622")], ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"])
        self.assertEqual(idx[(None, "20009999")], [])
        # Ungültiger Typ wird gemeldet
        p = w / "stand" / "OhneG-20009999.json"
        obj = json.loads(p.read_text(encoding="utf-8"))
        obj["indizes"] = "20/01"
        p.write_text(stand_daten.formatieren(obj), encoding="utf-8")
        self.assertTrue(any("indizes muss eine Liste" in f for f in stand_daten.pruefen(w)))   # ungültiger Wert bleibt ein Fehler
        obj["indizes"] = ["20/01 ok", ""]
        p.write_text(stand_daten.formatieren(obj), encoding="utf-8")
        self.assertTrue(any("indizes muss eine Liste" in f for f in stand_daten.pruefen(w)))

    def test_kopffelder_feste_reihenfolge(self):
        w = self.tmp
        d = {"stand": "2026-12-01", "normen": [norm("ABGB", "10001622", "1", "NOR1")]}
        stand_daten.speichern(d, w / "stand")
        stand_daten.setze_indizes({(None, "10001622"): ["20/01 Allgemeines bürgerliches Gesetzbuch (ABGB)"]}, w / "stand")
        p = w / "stand" / "ABGB-10001622.json"
        obj = json.loads(p.read_text(encoding="utf-8"))
        self.assertEqual(list(obj)[:3], ["gesetzesnummer", "indizes", "normen"])
        # Nach einem Merge steht `indizes` hinter `abdeckung`: das Format ist falsch, `speichern` (ordnen) richtet es
        kaputt = {k: v for k, v in obj.items() if k != "indizes"}
        kaputt["indizes"] = obj["indizes"]
        p.write_text(json.dumps(kaputt, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        self.assertTrue(any("nicht im Format" in f for f in stand_daten.pruefen(w)))
        self.assertEqual(stand_daten.speichern(stand_daten.laden(w), w), ["ABGB-10001622.json"])
        self.assertEqual(list(json.loads(p.read_text(encoding="utf-8")))[:3], ["gesetzesnummer", "indizes", "normen"])
        self.assertEqual(stand_daten.pruefen(w), [])
        # Landesrecht: land, gesetzesnummer, indizes
        self.assertEqual(list(json.loads(stand_daten.formatieren({"normen": [], "indizes": ["x"], "gesetzesnummer": "1", "land": "Wien"}))),
                         ["land", "gesetzesnummer", "indizes", "normen"])
        # kopf.json und Listen bleiben unberührt
        self.assertEqual(list(json.loads(stand_daten.formatieren({"stand": "x", "indizes": 1, "hinweis": "h"}))), ["stand", "indizes", "hinweis"])


def git(w: Path, *a: str) -> subprocess.CompletedProcess:
    return subprocess.run(["git", "-C", str(w), *a], capture_output=True, text=True)


class NachmergenTest(unittest.TestCase):
    """Ein Zweig von vor der Aufteilung (stand.json) wird in den neuen Stand gemergt: main hat seither einen Eintrag
    geändert (wie die wiederhergestellten `dateien`), der Zweig einen anderen und eine neue Norm angelegt."""

    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        w = self.w = Path(self.tmp.name)
        git(w, "init", "-q", "-b", "main")
        git(w, "config", "user.email", "t@example.invalid")
        git(w, "config", "user.name", "Test")
        self.basis = {"stand": "2026-12-01", "normen": [norm("ABGB", "10001622", "1", "NOR1"),
                                                         norm("ABGB", "10001622", "2", "NOR2"),
                                                         norm("StGB", "10002296", "1", "NOR3")],
                      "judikatur": [{"norm": "ABGB §1", "gericht": "Justiz", "bekannt": []}], "abdeckung": []}
        (w / "stand.json").write_text(stand_daten.formatieren(self.basis), encoding="utf-8")
        git(w, "add", "-A")
        git(w, "commit", "-qm", "basis")
        git(w, "branch", "alt")

    def tearDown(self):
        self.tmp.cleanup()

    def alt_aendern(self, f):
        w = self.w
        git(w, "checkout", "-q", "alt")
        d = json.loads((w / "stand.json").read_text(encoding="utf-8"))
        f(d)
        (w / "stand.json").write_text(stand_daten.formatieren(d), encoding="utf-8")
        git(w, "commit", "-qam", "alt")
        git(w, "checkout", "-q", "main")

    def main_aufteilen(self, f):
        w = self.w
        d = stand_daten.laden(w / "stand.json")
        (w / "stand.json").unlink()
        f(d)
        stand_daten.speichern(d, w / "stand")
        git(w, "add", "-A")
        git(w, "commit", "-qm", "aufgeteilt")

    def test_beide_aenderungen_bleiben(self):
        def alt(d):
            d["normen"][2]["dateien"] = ["AustrianLawLean/StGB/A.lean"]
            d["normen"].append(norm("ABGB", "10001622", "3", "NOR4"))
            d["judikatur"][0]["bekannt"] = ["JJR_1"]

        def neu(d):
            d["normen"][1]["dateien"] = ["AustrianLawLean/Befunde/Register.lean"]
            d["geprueft"] = "2026-12-10"
        self.alt_aendern(alt)
        self.main_aufteilen(neu)
        self.assertNotEqual(git(self.w, "merge", "-q", "alt").returncode, 0)   # von uns gelöscht, im Zweig geändert
        self.assertEqual(stand_daten.nachmergen_befehl(self.w), 0)
        d = stand_daten.laden(self.w)
        nach_nor = {n["dokumentnummer"]: n for n in d["normen"]}
        self.assertEqual(nach_nor["NOR2"]["dateien"], ["AustrianLawLean/Befunde/Register.lean"])   # main
        self.assertEqual(nach_nor["NOR3"]["dateien"], ["AustrianLawLean/StGB/A.lean"])             # Zweig
        self.assertIn("NOR4", nach_nor)
        self.assertEqual(d["judikatur"][0]["bekannt"], ["JJR_1"])
        self.assertEqual(d["geprueft"], "2026-12-10")
        self.assertFalse((self.w / "stand.json").exists())
        self.assertEqual(git(self.w, "diff", "--name-only", "--diff-filter=U").stdout, "")
        self.assertEqual(stand_daten.pruefen(self.w), [])

    def test_konflikt_mit_markern(self):
        self.alt_aendern(lambda d: d["normen"][0].__setitem__("notiz", "Zweig"))
        self.main_aufteilen(lambda d: d["normen"][0].__setitem__("notiz", "main"))
        git(self.w, "merge", "-q", "alt")
        self.assertEqual(stand_daten.nachmergen_befehl(self.w), 1)
        self.assertIn("<<<<<<<", (self.w / "stand" / "ABGB-10001622.json").read_text(encoding="utf-8"))
        self.assertTrue(stand_daten.pruefen(self.w))   # bleibt rot, bis von Hand gelöst


class JudikaturGesetzTest(unittest.TestCase):
    """`judikatur_gesetz`: längster Kurzname am Anfang der Norm, der am Wortende steht (BGB gegen BGBl)."""
    G1, G2 = (None, "1"), (None, "2")

    def test_wortgrenze_bgb_gegen_bgbl(self):
        ziele = {"BGB": self.G1}
        self.assertIsNone(stand_daten.judikatur_gesetz("BGBl", ziele))
        self.assertIsNone(stand_daten.judikatur_gesetz("BGBl. I Nr. 1/2000", ziele))
        self.assertIsNone(stand_daten.judikatur_gesetz("BGB1", ziele))
        self.assertEqual(stand_daten.judikatur_gesetz("BGB § 1", ziele), self.G1)
        self.assertEqual(stand_daten.judikatur_gesetz("BGB", ziele), self.G1)
        self.assertEqual(stand_daten.judikatur_gesetz("BGB§1", ziele), self.G1)
        self.assertEqual(stand_daten.judikatur_gesetz("BGB/1", ziele), self.G1)

    def test_laengster_anfang_und_kuerzerer_bei_abweichender_grenze(self):
        ziele = {"EM": self.G2, "EMRK": self.G1, "AB": self.G2, "ABGB": self.G1}
        self.assertEqual(stand_daten.judikatur_gesetz("EMRK Art 6", ziele), self.G1)
        self.assertEqual(stand_daten.judikatur_gesetz("EM RK", ziele), self.G2)          # EMRK passt nicht, der kürzere Anfang schon
        self.assertEqual(stand_daten.judikatur_gesetz("ABGB §1", ziele), self.G1)
        self.assertIsNone(stand_daten.judikatur_gesetz("ABGBx §1", ziele))               # weder ABGB noch AB steht am Wortende
        self.assertIsNone(stand_daten.judikatur_gesetz("StGB §1", ziele))
        self.assertIsNone(stand_daten.judikatur_gesetz("", ziele))

    def test_mehrdeutiger_laengster_kurzname_gilt(self):
        """Ist der längste Kurzname mehrdeutig (Wert None), wird nicht auf einen kürzeren ausgewichen."""
        ziele = {"ABGB": None, "AB": self.G2}
        self.assertIsNone(stand_daten.judikatur_gesetz("ABGB §1", ziele))

    def test_leerer_kurzname_als_letzter_ausweg(self):
        self.assertEqual(stand_daten.judikatur_gesetz("§ 1", {"": self.G1}), self.G1)


class NamenRevTest(unittest.TestCase):
    def _repo(self, w: Path) -> None:
        def git(*a):
            subprocess.run(["git", "-C", str(w), *a], check=True, capture_output=True)
        git("init", "-q")
        git("config", "user.email", "t@example.invalid")
        git("config", "user.name", "Test")
        d = {"stand": "2026-01-01", "normen": [norm("ÄndG", "20000001", "1", "NOR1"), norm("BGB", "20000002", "1", "NOR2")]}
        stand_daten.speichern(d, w / "stand")
        git("add", "-A")
        git("commit", "-qm", "x")

    def test_namen_aus_der_revision(self):
        with tempfile.TemporaryDirectory() as t:
            w = Path(t)
            self._repo(w)
            namen = stand_daten._namen_rev("HEAD", w)
            self.assertEqual(sorted(namen.values()), sorted(f.name for f in (w / "stand").glob("*.json")
                                                            if f.name not in (stand_daten.KOPF, stand_daten.ALLGEMEIN)))
            self.assertEqual(set(namen), {(None, "20000001"), (None, "20000002")})

    def test_fehlendes_objekt_meldet_klar(self):
        with tempfile.TemporaryDirectory() as t:
            w = Path(t)
            self._repo(w)
            echt = subprocess.run

            def run(cmd, *a, **k):
                if cmd[:3] == ["git", "cat-file", "--batch"]:
                    return subprocess.CompletedProcess(cmd, 0, stdout=b"HEAD:stand/x.json missing\n", stderr=b"")
                return echt(cmd, *a, **k)
            with unittest.mock.patch.object(stand_daten.subprocess, "run", run):
                with self.assertRaisesRegex(RuntimeError, "keine Datei der Revision.*missing"):
                    stand_daten._namen_rev("HEAD", w)
                with self.assertRaisesRegex(RuntimeError, "keine Datei der Revision.*missing"):
                    stand_daten.laden_rev("HEAD", w)


class LadenRevTest(unittest.TestCase):
    def test_alt_und_neu(self):
        with tempfile.TemporaryDirectory() as t:
            w = Path(t)

            def git(*a):
                subprocess.run(["git", "-C", str(w), *a], check=True, capture_output=True)
            git("init", "-q")
            git("config", "user.email", "t@example.invalid")
            git("config", "user.name", "Test")
            alt = {"stand": "2026-01-01", "normen": [norm("AltG", "20000001", "1", "NOR1")]}
            (w / "stand.json").write_text(stand_daten.formatieren(alt), encoding="utf-8")
            git("add", "-A")
            git("commit", "-qm", "alt")
            (w / "stand.json").unlink()
            neu = {"stand": "2026-02-01", "normen": [norm("AltG", "20000001", "2", "NOR2")]}
            stand_daten.speichern(neu, w / "stand")
            git("add", "-A")
            git("commit", "-qm", "neu")
            self.assertEqual(stand_daten.laden_rev("HEAD~1", w)["normen"], alt["normen"])
            self.assertEqual(stand_daten.laden_rev("HEAD", w)["normen"], neu["normen"])
            self.assertEqual(stand_daten.laden_rev("HEAD", w)["stand"], "2026-02-01")


if __name__ == "__main__":
    unittest.main()
