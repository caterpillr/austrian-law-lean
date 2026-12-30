#!/usr/bin/env python3
"""Offline-Tests für tools/richtlinien.py, tools/richtlinien_findok.py und quellen/richtlinien/.

Läuft ohne Netzwerkzugriff und ohne externe Abhängigkeiten:
    python3 verify/test_richtlinien.py
"""

from __future__ import annotations

import contextlib
import datetime
import io
import json
import os
import re
import sys
import tempfile
import unicodedata
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parent.parent
FIXTURES = ROOT / "verify" / "fixtures" / "richtlinien"
sys.path.insert(0, str(ROOT / "tools"))
sys.path.insert(0, str(ROOT / "verify"))

import richtlinien  # noqa: E402
import richtlinien_findok as findok  # noqa: E402
import richtlinien_gate  # noqa: E402
import richtlinien_seite  # noqa: E402
import zitate  # noqa: E402


class TestNormalisierungUndSchnitt(unittest.TestCase):
    def setUp(self) -> None:
        self.html_alt = (FIXTURES / "kapitel_beispiel.html").read_text(encoding="utf-8")
        self.html_neu = (FIXTURES / "kapitel_beispiel_neue_fassung.html").read_text(encoding="utf-8")

    def test_schneide_randzahl_ignoriert_rz_anker_in_href(self) -> None:
        """Ein Verweis `href="...#RZ_6642"` darf die Randzahl 100 nicht vorzeitig abschneiden."""
        roh = findok.schneide_randzahl(self.html_alt, "100")
        self.assertIn("§&nbsp;30 EStG 1988", roh.replace("&sect;", "§"))
        self.assertIn("Zweiter Punkt", roh)
        self.assertNotIn("Kurzer Satz", roh)
        self.assertNotIn("RZ_100a", roh)

    def test_schneide_randzahl_endet_an_ueberschrift_und_dateiende(self) -> None:
        roh_100a = findok.schneide_randzahl(self.html_alt, "100a")
        self.assertIn("Kurzer Satz", roh_100a)
        self.assertNotIn("N&auml;chster Abschnitt", roh_100a)
        self.assertNotIn("Randzahl 101", roh_100a)

        roh_101 = findok.schneide_randzahl(self.html_alt, "101")
        self.assertIn("Randzahl 101", roh_101)

    def test_schneide_randzahl_unbekannt_meldet_fehler(self) -> None:
        with self.assertRaises(LookupError):
            findok.schneide_randzahl(self.html_alt, "9999z")

    def test_normalisiere_entfernt_deleted_spans_entities_und_linkparameter(self) -> None:
        roh = findok.schneide_randzahl(self.html_alt, "100")
        text = findok.normalisiere(roh)
        self.assertNotIn("Berufungsverfahren", text)
        self.assertNotIn("(alt)", text)
        self.assertNotIn("gueltig=", text)
        self.assertNotIn("20230331", text)
        self.assertIn("Im Beschwerdeverfahren gilt für Veräußerungen (siehe Rz 6642) § 30 EStG 1988.", text)
        self.assertIn("Erster Punkt - Alt- und Neuvermögen", text)
        self.assertIn("Zweiter Punkt mit § 27 EStG 1988", text)
        # Keine doppelten Leerzeichen, kein weiches Trennzeichen, NFC
        self.assertNotIn("  ", text)
        self.assertNotIn("\u00ad", text)
        self.assertEqual(text, unicodedata.normalize("NFC", text))

    def test_normalisiere_unicode_nfc_und_bare_gueltig_parameter(self) -> None:
        nfd = unicodedata.normalize("NFD", "<p>Veräußerung mit <script>bad()</script>Hinweis</p>")
        nfc = unicodedata.normalize("NFC", "<p>Veräußerung mit Hinweis</p>")
        self.assertEqual(findok.normalisiere(nfd), findok.normalisiere(nfc))
        self.assertEqual(
            findok.berechne_hash(findok.normalisiere(nfd)),
            findok.berechne_hash(findok.normalisiere(nfc)),
        )
        # Auch bare URL-Parameter mit gueltig=... im Text bleiben neutral
        u1 = findok.normalisiere("Verweis https://findok.bmf.gv.at/findok/ilink?bereich=RL&gueltig=20230331&id=1")
        u2 = findok.normalisiere("Verweis https://findok.bmf.gv.at/findok/ilink?bereich=RL&gueltig=20260421&id=1")
        self.assertEqual(u1, u2)
        self.assertNotIn("gueltig=", u1)

    def test_hash_stabilitaet_ueber_fassungen_und_nachbaraenderung(self) -> None:
        """Geänderte `gueltig=`-Parameter, andere `deleted`-Spans, Leerraum und eine geänderte
        Nachbar-Rz dürfen den Hash unveränderter Randzahlen nicht verändern; eine inhaltliche
        Änderung (Rz 101) muss den Hash ändern."""
        for rz in ("100", "100a"):
            t_alt = findok.normalisiere(findok.schneide_randzahl(self.html_alt, rz))
            t_neu = findok.normalisiere(findok.schneide_randzahl(self.html_neu, rz))
            self.assertEqual(t_alt, t_neu, f"Textabweichung in unveränderter Rz {rz}")
            h_alt = findok.berechne_hash(t_alt)
            h_neu = findok.berechne_hash(t_neu)
            self.assertEqual(h_alt, h_neu, f"Hash-Instabilität in unveränderter Rz {rz}")
            self.assertRegex(h_alt, r"^sha256:[0-9a-f]{64}$")

        h_101_alt = findok.berechne_hash(findok.normalisiere(findok.schneide_randzahl(self.html_alt, "101")))
        h_101_neu = findok.berechne_hash(findok.normalisiere(findok.schneide_randzahl(self.html_neu, "101")))
        self.assertNotEqual(h_101_alt, h_101_neu)


class TestTocUndRandzahlBereiche(unittest.TestCase):
    def test_rz_schluessel_und_bereiche(self) -> None:
        self.assertLess(findok.rz_schluessel("6103"), findok.rz_schluessel("6103a"))
        self.assertLess(findok.rz_schluessel("6103a"), findok.rz_schluessel("6103e"))
        self.assertLess(findok.rz_schluessel("6103f"), findok.rz_schluessel("6104"))
        # In den EStR 2000 liegt (Rz 6178aa - 6178z): lexikografische Suffixordnung
        self.assertLess(findok.rz_schluessel("6178aa"), findok.rz_schluessel("6178z"))

        self.assertTrue(findok.rz_im_bereich("6103e", "(Rz 6103 - 6103f)")[0])
        self.assertFalse(findok.rz_im_bereich("6103g", "(Rz 6103 - 6103f)")[0])
        self.assertTrue(findok.rz_im_bereich("6644", "(Rz 6644)")[0])
        self.assertFalse(findok.rz_im_bereich("6643", "(Rz 6644)")[0])
        self.assertTrue(findok.rz_im_bereich("6178m", "(Rz 6178aa - 6178z)")[0])

        with self.assertRaises(ValueError):
            findok.rz_schluessel("abc")

    def test_suche_kapitel_bevorzugt_tiefsten_nicht_geloeschten_knoten(self) -> None:
        toc = json.loads((FIXTURES / "toc_estr2000.json").read_text(encoding="utf-8"))
        ueb = toc["inhaltsdokumentData"]["ueberschriften"]
        treffer = findok.suche_kapitel_fuer_rz(ueb, "100a")
        self.assertIsNotNone(treffer)
        self.assertEqual(treffer["segmentId"], "seg-100")
        self.assertEqual(treffer["linkText"], "1.1 Beispielabschnitt")

        krypto = findok.suche_kapitel_fuer_rz(ueb, "6178b")
        self.assertIsNotNone(krypto)
        self.assertEqual(krypto["segmentId"], "seg-krypto")


class TestHoeflichkeitUndCache(unittest.TestCase):
    def setUp(self) -> None:
        findok.reset_status()

    def tearDown(self) -> None:
        findok.reset_status()

    def test_http_get_user_agent_pause_und_limit(self) -> None:
        """Prüft festen User-Agent, 1-Sekunden-Standardpause zwischen Abrufen und Obergrenze."""
        gesehen_ua: list[str] = []
        schlaefe: list[float] = []
        zeit = [100.0]

        class _FakeResp:
            def __init__(self, body: bytes) -> None:
                self._body = body

            def __enter__(self):
                return self

            def __exit__(self, *args):
                return False

            def read(self) -> bytes:
                return self._body

        def fake_urlopen(req, timeout=30):
            gesehen_ua.append(req.get_header("User-agent"))
            return _FakeResp(b'{"ok": true}')

        def fake_sleep(sec: float) -> None:
            schlaefe.append(sec)
            zeit[0] += sec

        with (
            mock.patch.object(findok.urllib.request, "urlopen", side_effect=fake_urlopen),
            mock.patch.object(findok.time, "sleep", side_effect=fake_sleep),
            mock.patch.object(findok.time, "monotonic", side_effect=lambda: zeit[0]),
            mock.patch.object(findok, "MAX_ABFRAGEN", 2),
        ):
            findok._http_get("https://findok.bmf.gv.at/findok/api/test1")
            zeit[0] += 0.5
            findok._http_get("https://findok.bmf.gv.at/findok/api/test2")
            with self.assertRaises(RuntimeError):
                findok._http_get("https://findok.bmf.gv.at/findok/api/test3")

        self.assertEqual(gesehen_ua, [findok.USER_AGENT, findok.USER_AGENT])
        self.assertEqual(len(schlaefe), 1)
        self.assertAlmostEqual(schlaefe[0], 0.5, places=3)
        self.assertEqual(findok.abfragen_anzahl(), 2)

    def test_tagescache_verhindert_doppelabruf(self) -> None:
        abrufe: list[str] = []

        def fake_http_get(url: str) -> bytes:
            abrufe.append(url)
            return b'{"wert": 42}'

        with tempfile.TemporaryDirectory() as tmp:
            cache = Path(tmp)
            with mock.patch.object(findok, "_http_get", side_effect=fake_http_get):
                a = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-13")
                b = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-13")
                c = findok._get_json("https://example.invalid/a", "segment_x", cache_dir=cache, heute="2026-12-14")
        self.assertEqual(a, {"wert": 42})
        self.assertEqual(b, {"wert": 42})
        self.assertEqual(c, {"wert": 42})
        self.assertEqual(len(abrufe), 2)


class TestCliOffline(unittest.TestCase):
    def setUp(self) -> None:
        findok.reset_status()
        self.mg_bytes = (FIXTURES / "materie_gruppe.json").read_bytes()
        self.toc_bytes = (FIXTURES / "toc_estr2000.json").read_bytes()
        self.html_alt = (FIXTURES / "kapitel_beispiel.html").read_text(encoding="utf-8")
        self.seg_json = json.dumps({
            "konsehId": "84151ffc-ddf3-43d5-8f8a-85a18102226f",
            "dokumentId": "dok-23",
            "segmentId": "seg-100",
            "titel": "EStR 2000, Einkommensteuerrichtlinien\u00a02000",
            "inkraftString": "gültig ab 08.05.2025",
            "dokumentTitel": {"titel": "Richtlinie des BMF vom 08.05.2025, 2025-0.171.410"},
            "content": self.html_alt,
        }).encode("utf-8")

    def tearDown(self) -> None:
        findok.reset_status()

    def _fake_http(self, url: str) -> bytes:
        if url.endswith("/richtlinien/materieGruppe"):
            return self.mg_bytes
        if "/volltext/abkz?" in url:
            return self.toc_bytes
        if "segmentId=seg-100" in url:
            return self.seg_json
        if "dokumentId=dok-23" in url:
            dok23 = json.loads(self.toc_bytes.decode("utf-8"))
            dok23["dokumentId"] = "dok-23"
            dok23["inkraftString"] = "gültig von 08.05.2025 bis 20.04.2026"
            dok23["dokumentTitel"]["titel"] = "Richtlinie des BMF vom 08.05.2025, 2025-0.171.410"
            dok23["zusatzinformationen"]["inFindokVeroeffentlichtAm"] = "16.05.2025"
            dok23["zusatzinformationen"]["systemdaten"] = ["Findok-Nr: 19973.23"]
            return json.dumps(dok23).encode("utf-8")
        raise AssertionError(f"Unerwartete URL im Offline-Test: {url}")

    def test_cli_verzeichnis_offline(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", Path(tmp)),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main(["verzeichnis", "--materie", "Steuer", "--heute", "2026-12-13"])
            self.assertEqual(rc, 0)
            text = out.getvalue()
            self.assertIn("EStR 2000", text)
            self.assertIn("InvFR 2018", text)
            self.assertNotIn("AD-7001", text)
            self.assertIn("Quelle: Bundesministerium für Finanzen, Findok", text)
            self.assertIn("CC0 1.0", text)

    def test_cli_rz_und_speichern_erhaelt_dateien(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            cache = tmp_path / "cache"
            reg = tmp_path / "bmf-findok.json"

            out1 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", cache),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out1),
            ):
                rc1 = richtlinien.main([
                    "rz", "EStR 2000", "100",
                    "--speichern",
                    "--datei", "AustrianLawLean/EStG/Wertpapiere.lean",
                    "--register", str(reg),
                    "--heute", "2026-12-13",
                ])
            self.assertEqual(rc1, 0)
            text1 = out1.getvalue()
            self.assertIn("EStR 2000 Rz 100 — 1.1 Beispielabschnitt", text1)
            self.assertIn("Fassung:        Nr. 24, gültig ab 2026-04-21, GZ 2026-0.265.879", text1)
            self.assertIn("Kapitelfassung: gültig ab 2025-05-08", text1)
            self.assertIn("Hash (rz-text-v1): sha256:", text1)
            self.assertIn("Quelle: Bundesministerium für Finanzen, Findok", text1)
            self.assertIn("Beschwerdeverfahren", text1)
            self.assertNotIn("Berufungsverfahren", text1)

            # Zweites --speichern mit weiterer Datei führt `dateien` zusammen
            out2 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", cache),
                mock.patch.object(findok, "_http_get", side_effect=AssertionError("Cache hätte greifen müssen")),
                contextlib.redirect_stdout(out2),
            ):
                rc2 = richtlinien.main([
                    "rz", "EStR 2000", "100",
                    "--speichern",
                    "--datei", "AustrianLawLean/EStG/WegzugBetrieb.lean",
                    "--register", str(reg),
                    "--heute", "2026-12-13",
                ])
            self.assertEqual(rc2, 0)

            gespeichert = json.loads(reg.read_text(encoding="utf-8"))
            self.assertEqual(len(gespeichert), 1)
            e = gespeichert[0]
            self.assertEqual(e["id"], "bmf-findok/estr-2000/rz-100")
            self.assertEqual(e["abgerufen"], "2026-12-13")
            self.assertEqual(e["hash_art"], "rz-text-v1")
            self.assertEqual(e["hash"], findok.berechne_hash(e["wortlaut"]))
            self.assertEqual(
                e["dateien"],
                [
                    "AustrianLawLean/EStG/WegzugBetrieb.lean",
                    "AustrianLawLean/EStG/Wertpapiere.lean",
                ],
            )

    def test_cli_rz_mit_historischer_fassung(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", Path(tmp)),
                mock.patch.object(findok, "_http_get", side_effect=self._fake_http),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main(["rz", "EStR 2000", "100", "--fassung", "2025-05-08", "--heute", "2026-12-13"])
            self.assertEqual(rc, 0)
            self.assertIn("Nr. 23, gültig ab 2025-05-08, GZ 2025-0.171.410", out.getvalue())


class TestRegisterKonsistenz(unittest.TestCase):
    def test_gruppen_und_bmf_findok_register_konsistent(self) -> None:
        gruppen = richtlinien.lade_gruppen()
        gruppen_ids = {g["id"] for g in gruppen}
        self.assertIn("bmf-findok", gruppen_ids)

        bmf = next(g for g in gruppen if g["id"] == "bmf-findok")
        self.assertEqual(bmf["adapter"], "findok")
        self.assertEqual(bmf["lizenz"], "CC0 1.0")
        self.assertEqual(bmf["namensnennung"], "Quelle: Bundesministerium für Finanzen, Findok")

        reg_pfad = richtlinien.register_pfad("bmf-findok")
        self.assertTrue(reg_pfad.is_file(), f"Register fehlt: {reg_pfad}")
        eintraege = richtlinien.lade_register(reg_pfad)
        erwartete_ids = [
            "bmf-findok/estr-2000/rz-2518b",
            "bmf-findok/estr-2000/rz-3711",
            "bmf-findok/estr-2000/rz-3809",
            "bmf-findok/estr-2000/rz-4102",
            "bmf-findok/estr-2000/rz-4139k",
            "bmf-findok/estr-2000/rz-4139l",
            "bmf-findok/estr-2000/rz-430c",
            "bmf-findok/estr-2000/rz-5254c",
            "bmf-findok/estr-2000/rz-6103",
            "bmf-findok/estr-2000/rz-6103e",
            "bmf-findok/estr-2000/rz-6153",
            "bmf-findok/estr-2000/rz-6156",
            "bmf-findok/estr-2000/rz-6178ab",
            "bmf-findok/estr-2000/rz-6220",
            "bmf-findok/estr-2000/rz-6223",
            "bmf-findok/estr-2000/rz-6225a",
            "bmf-findok/estr-2000/rz-6225b",
            "bmf-findok/estr-2000/rz-6231",
            "bmf-findok/estr-2000/rz-6443a",
            "bmf-findok/estr-2000/rz-6620",
            "bmf-findok/estr-2000/rz-6632",
            "bmf-findok/estr-2000/rz-6633",
            "bmf-findok/estr-2000/rz-6639",
            "bmf-findok/estr-2000/rz-6641",
            "bmf-findok/estr-2000/rz-6642",
            "bmf-findok/estr-2000/rz-6643",
            "bmf-findok/estr-2000/rz-6644",
            "bmf-findok/estr-2000/rz-6668",
            "bmf-findok/estr-2000/rz-6682",
            "bmf-findok/estr-2000/rz-684",
            "bmf-findok/estr-2000/rz-7561",
            "bmf-findok/estr-2000/rz-7703",
            "bmf-findok/estr-2000/rz-7709d",
            "bmf-findok/estr-2000/rz-7751",
            "bmf-findok/estr-2000/rz-7778",
            "bmf-findok/estr-2000/rz-8006",
            "bmf-findok/estr-2000/rz-8007",
            "bmf-findok/gebr-2025/rz-1346",
            "bmf-findok/gebr-2025/rz-1355",
            "bmf-findok/gebr-2025/rz-1492",
            "bmf-findok/gebr-2025/rz-435",
            "bmf-findok/gebr-2025/rz-440",
            "bmf-findok/gebr-2025/rz-536",
            "bmf-findok/invfr-2018/rz-149",
            "bmf-findok/invfr-2018/rz-154",
            "bmf-findok/kfzbstr-2021/rz-1419",
            "bmf-findok/kfzbstr-2021/rz-1420",
            "bmf-findok/kfzbstr-2021/rz-1427",
            "bmf-findok/kfzbstr-2021/rz-1513",
            "bmf-findok/kfzbstr-2021/rz-1517",
            "bmf-findok/kfzbstr-2021/rz-1620",
            "bmf-findok/kfzbstr-2021/rz-1690",
            "bmf-findok/kfzbstr-2021/rz-1695",
            "bmf-findok/kfzbstr-2021/rz-1697",
            "bmf-findok/kfzbstr-2021/rz-1730",
            "bmf-findok/kfzbstr-2021/rz-665",
            "bmf-findok/kfzbstr-2021/rz-926",
            "bmf-findok/kstr-2013/rz-1514",
            "bmf-findok/kstr-2013/rz-1563",
            "bmf-findok/kstr-2013/rz-1567",
            "bmf-findok/kstr-2013/rz-399",
            "bmf-findok/lrl-2012/rz-58",
            "bmf-findok/lrl-2012/rz-77",
            "bmf-findok/lrl-2012/rz-90a",
            "bmf-findok/lstr-2002/rz-1057",
            "bmf-findok/lstr-2002/rz-1173",
            "bmf-findok/lstr-2002/rz-250",
            "bmf-findok/lstr-2002/rz-320",
            "bmf-findok/lstr-2002/rz-589",
            "bmf-findok/lstr-2002/rz-596",
            "bmf-findok/lstr-2002/rz-602",
            "bmf-findok/lstr-2002/rz-767",
            "bmf-findok/lstr-2002/rz-767a",
            "bmf-findok/lstr-2002/rz-769",
            "bmf-findok/lstr-2002/rz-810a",
            "bmf-findok/lstr-2002/rz-811a",
            "bmf-findok/lstr-2002/rz-811e",
            "bmf-findok/lstr-2002/rz-835",
            "bmf-findok/lstr-2002/rz-852",
            "bmf-findok/lstr-2002/rz-873",
            "bmf-findok/lstr-2002/rz-912",
            "bmf-findok/pv-erlass/rz-14",
            "bmf-findok/pv-erlass/rz-15",
            "bmf-findok/rae/rz-1839",
            "bmf-findok/rae/rz-1841",
            "bmf-findok/rae/rz-224",
            "bmf-findok/rae/rz-232",
            "bmf-findok/rae/rz-240",
            "bmf-findok/rae/rz-291",
            "bmf-findok/stiftr-2009/rz-20",
            "bmf-findok/stiftr-2009/rz-312",
            "bmf-findok/stiftr-2009/rz-316",
            "bmf-findok/stiftr-2009/rz-317",
            "bmf-findok/stiftr-2009/rz-327",
            "bmf-findok/stiftr-2009/rz-335",
            "bmf-findok/umgrstr-2002/rz-1055",
            "bmf-findok/umgrstr-2002/rz-1334",
            "bmf-findok/umgrstr-2002/rz-1737",
            "bmf-findok/umgrstr-2002/rz-1899",
            "bmf-findok/umgrstr-2002/rz-1900",
            "bmf-findok/umgrstr-2002/rz-213",
            "bmf-findok/umgrstr-2002/rz-337",
            "bmf-findok/umgrstr-2002/rz-494",
            "bmf-findok/umgrstr-2002/rz-774",
            "bmf-findok/umgrstr-2002/rz-775",
            "bmf-findok/ustr-2000/rz-1161",
            "bmf-findok/ustr-2000/rz-1162",
            "bmf-findok/ustr-2000/rz-1625",
            "bmf-findok/ustr-2000/rz-1819",
            "bmf-findok/ustr-2000/rz-1828",
            "bmf-findok/ustr-2000/rz-1875",
            "bmf-findok/ustr-2000/rz-2121",
            "bmf-findok/ustr-2000/rz-2751",
            "bmf-findok/ustr-2000/rz-4296",
            "bmf-findok/ustr-2000/rz-4296a",
            "bmf-findok/ustr-2000/rz-899a",
            "bmf-findok/ustr-2000/rz-995",
            "bmf-findok/ustr-2000/rz-996",
            "bmf-findok/vereinsr-2001/rz-106",
            "bmf-findok/vereinsr-2001/rz-108",
            "bmf-findok/vereinsr-2001/rz-115",
            "bmf-findok/vereinsr-2001/rz-2",
        ]
        self.assertEqual([e["id"] for e in eintraege], erwartete_ids)

        erlaubte_rl = {
            "EStR 2000",
            "GebR 2025",
            "InvFR 2018",
            "KfzBStR 2021",
            "KStR 2013",
            "LRL 2012",
            "LStR 2002",
            "PV-Erlass",
            "RAE",
            "StiftR 2009",
            "UmgrStR 2002",
            "UStR 2000",
            "VereinsR 2001",
        }
        iso_re = re.compile(r"^\d{4}-\d{2}-\d{2}$")
        hash_re = re.compile(r"^sha256:[0-9a-f]{64}$")
        for e in eintraege:
            self.assertEqual(e["gruppe"], "bmf-findok")
            self.assertEqual(e["art"], "richtlinie")
            self.assertIn(e["richtlinie"], erlaubte_rl)
            self.assertRegex(e["abgerufen"], iso_re)
            self.assertRegex(e["fassung"]["gilt_ab"], iso_re)
            self.assertRegex(e["kapitelfassung"]["gilt_ab"], iso_re)
            gz = e["fassung"].get("gz") or ""
            self.assertNotIn("<", gz, f"HTML-Rest in fassung.gz bei {e['id']}: {gz!r}")
            self.assertTrue(e["url"].startswith("https://findok.bmf.gv.at/findok?segmentId="))
            self.assertEqual(e["hash_art"], "rz-text-v1")
            self.assertRegex(e["hash"], hash_re)
            self.assertEqual(e["hash"], findok.berechne_hash(e["wortlaut"]))
            self.assertTrue(e["wortlaut"])
            self.assertTrue(e["dateien"])
            for df in e["dateien"]:
                self.assertTrue((ROOT / df).is_file(), f"Datei aus Register fehlt: {df}")

        bestand = richtlinien_gate.lies_bestand(ROOT / "verify" / "richtlinien_bestand.json")
        self.assertEqual(bestand, {})

    def test_gz_aus_dokumenttitel_entfernt_html_tags(self) -> None:
        raw = {
            "titel": 'Erlass des BMF vom 30.07.2025, 2025-0.461.257, <span class="inline-block">BMF-AV Nr. 106/2025</span>'
        }
        self.assertEqual(
            findok._gz_aus_dokumenttitel(raw),
            "2025-0.461.257, BMF-AV Nr. 106/2025",
        )


class TestPruefenOffline(unittest.TestCase):
    def setUp(self) -> None:
        findok.reset_status()
        self.toc_v24 = json.loads((FIXTURES / "toc_estr2000.json").read_text(encoding="utf-8"))
        self.html_alt = (FIXTURES / "kapitel_beispiel.html").read_text(encoding="utf-8")
        self.html_neu = (FIXTURES / "kapitel_beispiel_neue_fassung.html").read_text(encoding="utf-8")

    def tearDown(self) -> None:
        findok.reset_status()

    def _mache_eintrag(self, rz: str, html: str, *, fsg_nr: int = 23, fsg_ab: str = "2025-05-08") -> dict:
        wortlaut = findok.normalisiere(findok.schneide_randzahl(html, rz))
        return {
            "id": f"bmf-findok/estr-2000/rz-{rz.lower()}",
            "gruppe": "bmf-findok",
            "art": "richtlinie",
            "richtlinie": "EStR 2000",
            "titel": "Einkommensteuerrichtlinien 2000",
            "stelle": {"rz": rz, "kapitel": "1.1 Beispielabschnitt"},
            "fassung": {"nr": fsg_nr, "gilt_ab": fsg_ab, "gz": "2025-0.171.410", "in_findok_seit": "2025-05-16"},
            "kapitelfassung": {"gilt_ab": fsg_ab, "korrektur": None},
            "kennung": {"konseh": "84151ffc-ddf3-43d5-8f8a-85a18102226f", "segment": "seg-100"},
            "url": f"https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_{rz}",
            "abgerufen": "2026-12-01",
            "abgerufen_ueber": "json",
            "hash": findok.berechne_hash(wortlaut),
            "hash_art": "rz-text-v1",
            "wortlaut": wortlaut,
            "wortlaut_vollstaendig": True,
            "status": "gilt",
            "dateien": ["AustrianLawLean/EStG/Wertpapiere.lean"],
        }

    def _fake_http(self, html_inhalt: str, *, toc: dict | None = None):
        toc_bytes = json.dumps(toc if toc is not None else self.toc_v24).encode("utf-8")
        seg_bytes = json.dumps({
            "konsehId": "84151ffc-ddf3-43d5-8f8a-85a18102226f",
            "dokumentId": "dok-24",
            "segmentId": "seg-100",
            "titel": "EStR 2000, Einkommensteuerrichtlinien\u00a02000",
            "inkraftString": "gültig ab 21.04.2026",
            "content": html_inhalt,
        }).encode("utf-8")
        abrufe: list[str] = []

        def handler(url: str) -> bytes:
            abrufe.append(url)
            if "/volltext/abkz?" in url:
                return toc_bytes
            if "segmentId=seg-100" in url:
                return seg_bytes
            raise AssertionError(f"Unerwartete URL im pruefen-Test: {url}")

        return handler, abrufe

    def test_pruefen_unveraendert_gruppiert_kapitel(self) -> None:
        """Zwei Rz im selben Kapitel (100 und 100a) in derselben Fassung: 1 TOC + 1 Segment = 2 Abfragen, Exit 0."""
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            reg = tmp_path / "bmf-findok.json"
            reg.write_text(
                json.dumps([
                    self._mache_eintrag("100", self.html_alt, fsg_nr=24, fsg_ab="2026-04-21"),
                    self._mache_eintrag("100a", self.html_alt, fsg_nr=24, fsg_ab="2026-04-21"),
                ], ensure_ascii=False, indent=2),
                encoding="utf-8",
            )
            handler, abrufe = self._fake_http(self.html_neu)
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=handler),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg), "--heute", "2026-12-13",
                ])
            self.assertEqual(rc, 0)
            self.assertEqual(len(abrufe), 2)
            text = out.getvalue()
            self.assertIn("bmf-findok/estr-2000/rz-100 (EStR 2000 Rz 100): unverändert", text)
            self.assertIn("bmf-findok/estr-2000/rz-100a (EStR 2000 Rz 100a): unverändert", text)
            self.assertIn("2 unverändert", text)

    def test_pruefen_neue_fassung_text_unveraendert_exit_0_und_speichern(self) -> None:
        """Neuere Richtlinienfassung bei gleichem Hash: 'unverändert (neue Fassung ab ...)', Exit 0."""
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            reg = tmp_path / "bmf-findok.json"
            ursprung = self._mache_eintrag("100", self.html_alt, fsg_nr=23, fsg_ab="2025-05-08")
            reg.write_text(json.dumps([ursprung], ensure_ascii=False, indent=2), encoding="utf-8")
            handler, _abrufe = self._fake_http(self.html_neu)
            out = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=handler),
                contextlib.redirect_stdout(out),
            ):
                rc = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg),
                    "--speichern", "--heute", "2026-12-13",
                ])
            self.assertEqual(rc, 0)
            self.assertIn("unverändert (neue Fassung ab 2026-04-21)", out.getvalue())
            neu = json.loads(reg.read_text(encoding="utf-8"))[0]
            self.assertEqual(neu["status"], "fassung_neuer")
            self.assertEqual(neu["abgerufen"], "2026-12-13")
            self.assertEqual(neu["hash"], ursprung["hash"])
            self.assertEqual(neu["fassung"]["nr"], 23)

    def test_pruefen_geaendert_diff_exit_1_hash_nicht_ueberschrieben_und_uebernehmen(self) -> None:
        """GEÄNDERT liefert Zeilen-Diff und Exit 1; --speichern behält alten Hash; erst --uebernehmen überschreibt."""
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            reg = tmp_path / "bmf-findok.json"
            ursprung = self._mache_eintrag("101", self.html_alt, fsg_nr=23, fsg_ab="2025-05-08")
            reg.write_text(json.dumps([ursprung], ensure_ascii=False, indent=2), encoding="utf-8")
            handler, _abrufe = self._fake_http(self.html_neu)

            # 1. Lauf mit --speichern (ohne --uebernehmen): Exit 1, Diff sichtbar, Hash bleibt alt
            out1 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=handler),
                contextlib.redirect_stdout(out1),
            ):
                rc1 = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg),
                    "--speichern", "--heute", "2026-12-13",
                ])
            self.assertEqual(rc1, 1)
            text1 = out1.getvalue()
            self.assertIn("GEÄNDERT", text1)
            self.assertIn("-Ursprünglicher Inhalt der Randzahl 101.", text1)
            self.assertIn("+Geänderter Inhalt der Randzahl 101.", text1)
            gespeichert1 = json.loads(reg.read_text(encoding="utf-8"))[0]
            self.assertEqual(gespeichert1["status"], "geaendert")
            self.assertEqual(gespeichert1["abgerufen"], "2026-12-13")
            self.assertEqual(gespeichert1["hash"], ursprung["hash"])
            self.assertEqual(gespeichert1["wortlaut"], ursprung["wortlaut"])

            # 2. Lauf mit --uebernehmen id: Hash, Wortlaut, Fassung und Status werden bewusst übernommen, Exit 0
            out2 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=AssertionError("Cache hätte greifen müssen")),
                contextlib.redirect_stdout(out2),
            ):
                rc2 = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg),
                    "--uebernehmen", "bmf-findok/estr-2000/rz-101", "--heute", "2026-12-13",
                ])
            self.assertEqual(rc2, 0)
            self.assertIn("übernommen", out2.getvalue())
            gespeichert2 = json.loads(reg.read_text(encoding="utf-8"))[0]
            self.assertEqual(gespeichert2["status"], "gilt")
            self.assertEqual(gespeichert2["fassung"]["nr"], 24)
            self.assertEqual(gespeichert2["fassung"]["gilt_ab"], "2026-04-21")
            self.assertEqual(gespeichert2["wortlaut"], "Geänderter Inhalt der Randzahl 101.")
            self.assertEqual(gespeichert2["hash"], findok.berechne_hash(gespeichert2["wortlaut"]))
            self.assertEqual(gespeichert2["dateien"], ["AustrianLawLean/EStG/Wertpapiere.lean"])

    def test_pruefen_entfallen_exit_1_und_unbekanntes_uebernehmen_scheitert(self) -> None:
        """Nicht mehr vorhandene Randzahl liefert ENTFALLEN und Exit 1; --uebernehmen darauf scheitert."""
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            reg = tmp_path / "bmf-findok.json"
            entfallen_eintrag = self._mache_eintrag("101", self.html_alt, fsg_nr=23, fsg_ab="2025-05-08")
            entfallen_eintrag["id"] = "bmf-findok/estr-2000/rz-9999"
            entfallen_eintrag["stelle"]["rz"] = "9999"
            reg.write_text(json.dumps([entfallen_eintrag], ensure_ascii=False, indent=2), encoding="utf-8")
            handler, abrufe = self._fake_http(self.html_neu)

            out = io.StringIO()
            err = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=handler),
                contextlib.redirect_stdout(out),
                contextlib.redirect_stderr(err),
            ):
                rc = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg),
                    "--speichern", "--heute", "2026-12-13",
                ])
            self.assertEqual(rc, 1)
            self.assertEqual(len(abrufe), 1)  # nur TOC; kein Segment-Abruf nötig
            self.assertIn("ENTFALLEN", out.getvalue())
            self.assertIn("-Ursprünglicher Inhalt der Randzahl 101.", out.getvalue())
            gespeichert = json.loads(reg.read_text(encoding="utf-8"))[0]
            self.assertEqual(gespeichert["status"], "entfallen")
            self.assertEqual(gespeichert["hash"], entfallen_eintrag["hash"])

            # Unbekannte ID bei --uebernehmen liefert Exit 1
            out2 = io.StringIO()
            err2 = io.StringIO()
            with (
                mock.patch.object(findok, "CACHE_DIR", tmp_path / "cache"),
                mock.patch.object(findok, "_http_get", side_effect=handler),
                contextlib.redirect_stdout(out2),
                contextlib.redirect_stderr(err2),
            ):
                rc2 = richtlinien.main([
                    "pruefen", "--gruppe", "bmf-findok", "--register", str(reg),
                    "--uebernehmen", "bmf-findok/estr-2000/rz-gibt-es-nicht", "--heute", "2026-12-13",
                ])
            self.assertEqual(rc2, 1)
            self.assertIn("unbekannte", err2.getvalue())


class TestRichtlinienGateOffline(unittest.TestCase):
    def _baue_mini_repo(self, basis: Path, *, eintraege: list[dict] | None = None, lean_text: str | None = None, bestand: dict[str, int] | None = None) -> Path:
        (basis / "quellen" / "richtlinien").mkdir(parents=True, exist_ok=True)
        (basis / "verify").mkdir(parents=True, exist_ok=True)
        (basis / "AustrianLawLean" / "EStG").mkdir(parents=True, exist_ok=True)

        (basis / "quellen" / "richtlinien" / "gruppen.json").write_text(
            json.dumps([
                {
                    "id": "bmf-findok",
                    "name": "BMF-Richtlinien (Findok)",
                    "quelle": "https://findok.bmf.gv.at/",
                    "adapter": "findok",
                }
            ], ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
        lean_pfad = basis / "AustrianLawLean" / "EStG" / "Probe.lean"
        lean_pfad.write_text(
            lean_text if lean_text is not None else "-- EStR 2000 Rz 100\n",
            encoding="utf-8",
        )
        if eintraege is None:
            wortlaut = "Beispieltext aus EStR 2000 Rz 100 für den positiven Gate-Test."
            eintraege = [
                {
                    "id": "bmf-findok/estr-2000/rz-100",
                    "gruppe": "bmf-findok",
                    "art": "richtlinie",
                    "richtlinie": "EStR 2000",
                    "titel": "Einkommensteuerrichtlinien 2000",
                    "stelle": {"rz": "100", "kapitel": "1.1 Beispiel"},
                    "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
                    "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
                    "abgerufen": "2026-12-13",
                    "hash": findok.berechne_hash(wortlaut),
                    "hash_art": "rz-text-v1",
                    "wortlaut": wortlaut,
                    "status": "gilt",
                    "dateien": ["AustrianLawLean/EStG/Probe.lean"],
                }
            ]
        (basis / "quellen" / "richtlinien" / "bmf-findok.json").write_text(
            json.dumps(eintraege, ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
        (basis / "verify" / "richtlinien_bestand.json").write_text(
            json.dumps(bestand if bestand is not None else {}, ensure_ascii=False, indent=2),
            encoding="utf-8",
        )
        return basis

    def test_gate_positiv(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp))
            rc, zeilen, warnungen = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc, 0, "\n".join(zeilen))
            self.assertEqual(warnungen, [])

    def test_gate_negativ_fundstelle_ohne_register(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(
                Path(tmp),
                lean_text="-- EStR 2000 Rz 100 und UStR 2000 Rz 42\n",
            )
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc, 1)
            self.assertTrue(any("UStR 2000 Rz 42 fehlt in quellen/richtlinien/" in z for z in zeilen), zeilen)

    def test_gate_negativ_pflichtfeld_fehlt_und_falscher_host(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp))
            reg_pfad = repo / "quellen" / "richtlinien" / "bmf-findok.json"
            daten = json.loads(reg_pfad.read_text(encoding="utf-8"))
            del daten[0]["hash"]
            del daten[0]["wortlaut"]
            daten[0]["url"] = "https://evil.example/findok?segmentId=seg-100"
            reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")

            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc, 1)
            text = "\n".join(zeilen)
            self.assertIn("Pflichtfeld 'hash' fehlt", text)
            self.assertIn("Pflichtfeld 'wortlaut' oder 'wortlaut_ausschnitte' fehlt", text)
            self.assertIn("passt nicht zum Host der Gruppe", text)

    def test_gate_negativ_zukunftsdatum(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp))
            reg_pfad = repo / "quellen" / "richtlinien" / "bmf-findok.json"
            daten = json.loads(reg_pfad.read_text(encoding="utf-8"))
            daten[0]["abgerufen"] = "2027-01-15"
            reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")

            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc, 1)
            self.assertTrue(any("liegt in der Zukunft" in z for z in zeilen), zeilen)

    def test_gate_alter_warnung_und_status_geaendert_fehler(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp))
            reg_pfad = repo / "quellen" / "richtlinien" / "bmf-findok.json"
            daten = json.loads(reg_pfad.read_text(encoding="utf-8"))
            daten[0]["abgerufen"] = "2026-01-01"
            reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")

            # Alter >= 180 Tage -> Warnung, aber Exit 0
            rc1, _zeilen1, warn1 = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc1, 0)
            self.assertEqual(len(warn1), 1)
            self.assertIn(">= 180 Tage", warn1[0])

            # status = geaendert -> Exit 1
            daten[0]["status"] = "geaendert"
            reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")
            rc2, zeilen2, _ = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc2, 1)
            self.assertTrue(any("status ist 'geaendert'" in z for z in zeilen2), zeilen2)

    def test_gate_ueberholt_feld(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp))
            reg_pfad = repo / "quellen" / "richtlinien" / "bmf-findok.json"
            daten = json.loads(reg_pfad.read_text(encoding="utf-8"))
            heute = datetime.date(2026, 12, 13)

            daten[0]["ueberholt"] = {
                "art": "wert", "norm": "§ 22 Abs 1 KStG", "hinweis": "23 statt 25 Prozent", "geprueft": "2026-12-13",
            }
            reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=heute)
            self.assertEqual(rc, 0, zeilen)

            for kaputt in (
                {"art": "irgendwas", "norm": "x", "hinweis": "y", "geprueft": "2026-12-13"},
                {"art": "regel", "norm": "", "hinweis": "y", "geprueft": "2026-12-13"},
                {"art": "regel", "norm": "x", "hinweis": "y", "geprueft": "gestern"},
            ):
                daten[0]["ueberholt"] = kaputt
                reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")
                rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=heute)
                self.assertEqual(rc, 1, kaputt)
                self.assertTrue(any("ueberholt" in z for z in zeilen), zeilen)

    def test_gate_ratchet_senken_und_aktualisieren(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(
                Path(tmp),
                lean_text="-- EStR 2000 Rz 100\n",
                bestand={"AustrianLawLean/EStG/Probe.lean": 2},
            )
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13)
            )
            self.assertEqual(rc, 0)
            self.assertTrue(any("Bestand kann gesenkt werden" in z for z in zeilen), zeilen)

            rc_akt, _z, _w = richtlinien_gate.pruefe_projekt(
                repo, heute=datetime.date(2026, 12, 13), modus="--aktualisieren"
            )
            self.assertEqual(rc_akt, 0)
            neu = json.loads((repo / "verify" / "richtlinien_bestand.json").read_text(encoding="utf-8"))
            self.assertEqual(neu, {})

    STELLE_LEAN = (
        "/-- Kommentar mit `: Stelle where` und `id := \"x\"` wird ignoriert. -/\n"
        "def stelleRz100 : Richtlinie.Stelle where\n"
        "  id := \"bmf-findok/estr-2000/rz-100\"\n"
        "  richtlinie := \"EStR 2000\"\n"
        "  rz := \"100\"\n"
        "  fassung := \u27e82026, 4, 21\u27e9\n"
        "  abgerufen := \u27e82026, 12, 13\u27e9\n"
        "-- EStR 2000 Rz 100\n"
    )

    def _pruefe_stelle(self, lean_text: str, aendere_register=None) -> tuple[int, list[str]]:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), lean_text=lean_text)
            if aendere_register is not None:
                reg_pfad = repo / "quellen" / "richtlinien" / "bmf-findok.json"
                daten = json.loads(reg_pfad.read_text(encoding="utf-8"))
                aendere_register(daten)
                reg_pfad.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            return rc, zeilen

    def test_finde_stellen_liest_felder_und_ignoriert_kommentare(self) -> None:
        stellen = richtlinien_gate.finde_stellen(self.STELLE_LEAN)
        self.assertEqual(
            stellen,
            [{
                "id": "bmf-findok/estr-2000/rz-100",
                "richtlinie": "EStR 2000",
                "rz": "100",
                "fassung": "2026-04-21",
                "abgerufen": "2026-12-13",
            }],
        )
        # `structure Stelle where` (ohne Doppelpunkt davor) ist keine Stelle
        self.assertEqual(richtlinien_gate.finde_stellen("structure Stelle where\n  id : String\n"), [])

    def test_gate_stelle_stimmt_mit_register(self) -> None:
        rc, zeilen = self._pruefe_stelle(self.STELLE_LEAN)
        self.assertEqual(rc, 0, "\n".join(zeilen))
        self.assertTrue(any("1 Stellen in Lean" in z for z in zeilen), zeilen)

    def test_gate_stelle_abweichung_vom_register_ist_fehler(self) -> None:
        falsch_datum = self.STELLE_LEAN.replace("\u27e82026, 12, 13\u27e9", "\u27e82026, 12, 9\u27e9")
        rc, zeilen = self._pruefe_stelle(falsch_datum)
        self.assertEqual(rc, 1)
        self.assertTrue(any("abgerufen ist '2026-12-09', das Register hat '2026-12-13'" in z for z in zeilen), zeilen)

        falsch_fassung = self.STELLE_LEAN.replace("\u27e82026, 4, 21\u27e9", "\u27e82021, 5, 6\u27e9")
        rc, zeilen = self._pruefe_stelle(falsch_fassung)
        self.assertEqual(rc, 1)
        self.assertTrue(any("fassung ist '2021-05-06'" in z for z in zeilen), zeilen)

        falsch_rz = self.STELLE_LEAN.replace('rz := "100"', 'rz := "101"')
        rc, zeilen = self._pruefe_stelle(falsch_rz)
        self.assertEqual(rc, 1)
        self.assertTrue(any("rz ist '101'" in z for z in zeilen), zeilen)

        falsch_kuerzel = self.STELLE_LEAN.replace('"EStR 2000"', '"UStR 2000"')
        rc, zeilen = self._pruefe_stelle(falsch_kuerzel)
        self.assertEqual(rc, 1)
        self.assertTrue(any("richtlinie ist 'UStR 2000'" in z for z in zeilen), zeilen)

    def test_gate_stelle_unbekannte_id_fehlendes_feld_und_falsche_datei(self) -> None:
        rc, zeilen = self._pruefe_stelle(self.STELLE_LEAN.replace("rz-100", "rz-999"))
        self.assertEqual(rc, 1)
        self.assertTrue(any("Register-Id steht nicht in quellen/richtlinien/" in z for z in zeilen), zeilen)

        rc, zeilen = self._pruefe_stelle(self.STELLE_LEAN.replace('  rz := "100"\n', ""))
        self.assertEqual(rc, 1)
        self.assertTrue(any("Feld(er) rz fehlen" in z for z in zeilen), zeilen)

        # Datei fehlt in 'dateien': dieselbe Stelle steht auch in einer zweiten, nicht eingetragenen Datei
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), lean_text=self.STELLE_LEAN)
            (repo / "AustrianLawLean" / "EStG" / "Zweite.lean").write_text(self.STELLE_LEAN, encoding="utf-8")
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 1)
            self.assertTrue(any("Zweite.lean steht nicht in 'dateien'" in z for z in zeilen), zeilen)

    def test_gate_zitate_positiv_mehrfach_klammer_auslassung_und_gesetz(self) -> None:
        """Issue #1044: Gültige Richtlinienzitate (inkl. Mehrfachzitat, Klammer-Metadaten, Auslassung,
        Sammelzitat, Folge-Rz und Gesetzeszitat nach 'Verhältnis zum modellierten Gesetz') bestehen."""
        wortlaut_100 = (
            "Die einfache Eingabengebühr beträgt 14,30 Euro. "
            "Für jede weitere Ausfertigung gilt der einfache Satz ohne Zuschlag."
        )
        eintraege = [
            {
                "id": "bmf-findok/estr-2000/rz-100",
                "gruppe": "bmf-findok",
                "art": "richtlinie",
                "richtlinie": "EStR 2000",
                "titel": "Einkommensteuerrichtlinien 2000",
                "stelle": {"rz": "100", "kapitel": "1.1 Beispiel"},
                "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
                "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
                "abgerufen": "2026-12-13",
                "hash": findok.berechne_hash(wortlaut_100),
                "hash_art": "rz-text-v1",
                "wortlaut": wortlaut_100,
                "status": "gilt",
                "dateien": ["AustrianLawLean/EStG/Probe.lean"],
            },
            {
                "id": "bmf-findok/estr-2000/rz-101",
                "gruppe": "bmf-findok",
                "art": "richtlinie",
                "richtlinie": "EStR 2000",
                "titel": "Einkommensteuerrichtlinien 2000",
                "stelle": {"rz": "101", "kapitel": "1.1 Beispiel"},
                "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
                "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_101",
                "abgerufen": "2026-12-13",
                "hash": findok.berechne_hash("Ausschnitt"),
                "hash_art": "rz-text-v1",
                "wortlaut_ausschnitte": [
                    "Bei elektronischer Einbringung gelten die besonderen Regeln der Finanzverwaltung."
                ],
                "status": "gilt",
                "dateien": ["AustrianLawLean/EStG/Probe.lean"],
            },
        ]
        lean_text = (
            "/-!\n"
            "**Verwaltungspraxis (Richtlinie, kein Gesetz):** **EStR 2000 Rz 100** "
            "(BMF-Findok, „Wartungserlass 2025“, abgerufen am 13. 12. 2026): "
            "„Die einfache Eingabengebühr beträgt 14,30 Euro.“ Und: "
            "„Für jede weitere Ausfertigung […] ohne Zuschlag.“ "
            "Verhältnis zum modellierten Gesetz (§ 14 GebG): weicht ab von „Die Gebühr beträgt 21 Euro je Eingabe“.\n"
            "* **Rz 101:** „Bei elektronischer Einbringung gelten die besonderen Regeln der Finanzverwaltung.“\n"
            "* **EStR 2000 Rz 100 und 101:** „Bei elektronischer Einbringung gelten die besonderen Regeln der Finanzverwaltung.“\n"
            "-/\n"
        )
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), eintraege=eintraege, lean_text=lean_text)
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 0, "\n".join(zeilen))
            self.assertTrue(any("4 Richtlinienzitate" in z for z in zeilen), zeilen)

    def test_gate_zitate_negativ_verfaelschtes_zitat_und_zweitzitat(self) -> None:
        """Issue #1044: Ein verfälschtes Richtlinienzitat (auch als Zweitzitat oder nach Auslassung) scheitert."""
        wortlaut = (
            "Die einfache Eingabengebühr beträgt 14,30 Euro. "
            "Für jede weitere Ausfertigung gilt der einfache Satz."
        )
        eintraege = [
            {
                "id": "bmf-findok/estr-2000/rz-100",
                "gruppe": "bmf-findok",
                "art": "richtlinie",
                "richtlinie": "EStR 2000",
                "titel": "Einkommensteuerrichtlinien 2000",
                "stelle": {"rz": "100", "kapitel": "1.1 Beispiel"},
                "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
                "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
                "abgerufen": "2026-12-13",
                "hash": findok.berechne_hash(wortlaut),
                "hash_art": "rz-text-v1",
                "wortlaut": wortlaut,
                "status": "gilt",
                "dateien": ["AustrianLawLean/EStG/Probe.lean"],
            }
        ]
        # 1. Verfälschte Zahl im ersten Zitat
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(
                Path(tmp),
                eintraege=eintraege,
                lean_text="/-!\n* **EStR 2000 Rz 100:** „Die einfache Eingabengebühr beträgt 14,40 Euro.“\n-/\n",
            )
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 1)
            self.assertTrue(any("Richtlinienzitat weicht vom Register ab (EStR 2000 Rz 100)" in z for z in zeilen), zeilen)

        # 2. Verfälschtes Zweitzitat nach "Und:"
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(
                Path(tmp),
                eintraege=eintraege,
                lean_text=(
                    "/-!\n* **EStR 2000 Rz 100:** „Die einfache Eingabengebühr beträgt 14,30 Euro.“ "
                    "Und: „Für jede weitere Ausfertigung gilt der doppelte Satz.“\n-/\n"
                ),
            )
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 1)
            self.assertTrue(any("Richtlinienzitat weicht vom Register ab (EStR 2000 Rz 100)" in z for z in zeilen), zeilen)

        # 3. Verfälschtes Bruchstück nach Auslassung […]
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(
                Path(tmp),
                eintraege=eintraege,
                lean_text="/-!\n* **EStR 2000 Rz 100:** „Die einfache Eingabengebühr […] 14,40 Euro.“\n-/\n",
            )
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 1)
            self.assertTrue(any("Richtlinienzitat weicht vom Register ab" in z for z in zeilen), zeilen)

    def _zitat_eintrag(self, wortlaut: str | None = "Die einfache Eingabengebühr beträgt 14,30 Euro je Eingabe.") -> dict:
        e = {
            "id": "bmf-findok/estr-2000/rz-100",
            "gruppe": "bmf-findok",
            "art": "richtlinie",
            "richtlinie": "EStR 2000",
            "titel": "Einkommensteuerrichtlinien 2000",
            "stelle": {"rz": "100", "kapitel": "1.1 Beispiel"},
            "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
            "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
            "abgerufen": "2026-12-13",
            "hash": findok.berechne_hash(wortlaut or "x"),
            "hash_art": "rz-text-v1",
            "status": "gilt",
            "dateien": ["AustrianLawLean/EStG/Probe.lean"],
        }
        if wortlaut is not None:
            e["wortlaut"] = wortlaut
        else:
            e["wortlaut_ausschnitte"] = [" "]
        return e

    def test_gate_zitate_uebersprungene_werden_gezaehlt(self) -> None:
        """AGENTS.md 3.3: Nicht geprüfte Zitate stehen je Grund in der Schlusszeile (keine stille Ausnahme)."""
        lean_text = (
            "/-!\n"
            "* **EStR 2000 Rz 100:** siehe § 27 EStG: „Die einfache Eingabengebühr beträgt 99 Euro je Eingabe.“\n\n"
            "* **EStR 2000 Rz 100** (Stand „Die einfache Eingabengebühr beträgt 99 Euro je Eingabe.“)\n\n"
            "* **EStR 2000 Rz 100:** „Kurz.“\n"
            "-/\n"
        )
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), eintraege=[self._zitat_eintrag()], lean_text=lean_text)
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 0, "\n".join(zeilen))
            schluss = zeilen[-1]
            self.assertIn("0 Richtlinienzitate geprüft", schluss)
            self.assertIn("1 Normverweis/Gericht im Text", schluss)
            self.assertIn("1 in Klammern", schluss)
            self.assertIn("1 zu kurz", schluss)
            self.assertIn("0 Register ohne Wortlaut", schluss)

    def test_gate_zitate_register_ohne_wortlaut_wird_gezaehlt(self) -> None:
        lean_text = "/-!\n* **EStR 2000 Rz 100:** „Die einfache Eingabengebühr beträgt 14,30 Euro je Eingabe.“\n-/\n"
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), eintraege=[self._zitat_eintrag(None)], lean_text=lean_text)
            _rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertIn("nicht geprüft", zeilen[-1])

    def test_gate_zitate_einschub_mit_normverweis_wird_herausgenommen(self) -> None:
        """Ein Einschub `(§ 27 EStG)` im Zitat überspringt nicht das ganze Zitat: der Rest wird geprüft."""
        gut = (
            "/-!\n* **EStR 2000 Rz 100:** „Die einfache Eingabengebühr (§ 27 EStG) beträgt 14,30 Euro je Eingabe.“\n-/\n"
        )
        schlecht = gut.replace("14,30", "14,40")
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), eintraege=[self._zitat_eintrag()], lean_text=gut)
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 0, "\n".join(zeilen))
            self.assertIn("1 Richtlinienzitate geprüft", zeilen[-1])
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_repo(Path(tmp), eintraege=[self._zitat_eintrag()], lean_text=schlecht)
            rc, zeilen, _ = richtlinien_gate.pruefe_projekt(repo, heute=datetime.date(2026, 12, 13))
            self.assertEqual(rc, 1)
            self.assertTrue(any("weicht vom Register ab" in z for z in zeilen), zeilen)

    def test_finde_fundstellen_erweiterte_muster(self) -> None:
        kuerzel = set(richtlinien_gate.BEKANNTE_KUERZEL)
        text = (
            "-- nach Rz 6639 der EStR 2000 und Rz 6642, 6644 der EStR 2000\n"
            "-- EStR Rz 6103e; InvFR Rz 149 und 154\n"
            "-- Die Umgründungssteuerrichtlinien 2002 des BMF sagen in Rz 1055: …\n"
            "-- PV-Erlass Rz 14 und 15; Rz 16 des PV-Erlass\n"
            "-- Keine Richtlinien-Fundstellen: VwGH Ro 2024/15/0001 Rz 15; 12. 12. 2026; 27,5 %\n"
        )
        gefunden = richtlinien_gate.finde_fundstellen(text, kuerzel)
        self.assertEqual(
            gefunden,
            [
                ("EStR 2000", "6103e"),
                ("EStR 2000", "6639"),
                ("EStR 2000", "6642"),
                ("EStR 2000", "6644"),
                ("InvFR 2018", "149"),
                ("InvFR 2018", "154"),
                ("PV-Erlass", "14"),
                ("PV-Erlass", "15"),
                ("PV-Erlass", "16"),
                ("UmgrStR 2002", "1055"),
            ],
        )

    def test_finde_fundstellen_klammer_und_komma(self) -> None:
        """Issue #1020: „EStR 2000 (Rz 6639, Fassung ab 21. 4. 2026)“ und „EStR 2000, Rz 6639, 6642“ zählen als Fundstellen."""
        kuerzel = set(richtlinien_gate.BEKANNTE_KUERZEL)
        text = (
            "Die EStR 2000 (Rz 6639, Fassung ab 21. 4. 2026) lassen lit a nie zu.\n"
            "Fundstellen: EStR 2000, Rz 6642, 6644\n"
        )
        self.assertEqual(
            richtlinien_gate.finde_fundstellen(text, kuerzel),
            [("EStR 2000", "6639"), ("EStR 2000", "6642"), ("EStR 2000", "6644")],
        )

    def test_finde_fundstellen_gebr_und_rae(self) -> None:
        """GebR 2025 und RAE samt Kurz- und Langformen werden im Gate erkannt und kanonisiert."""
        kuerzel = set(richtlinien_gate.BEKANNTE_KUERZEL)
        text = (
            "-- GebR 2025 Rz 435 und GebR Rz 440; Gebührenrichtlinien 2025 Rz 1346\n"
            "-- RAE Rz 224, 232 und 291; nach Rz 240 der Richtlinien für die Abgabeneinhebung\n"
        )
        self.assertEqual(
            richtlinien_gate.finde_fundstellen(text, kuerzel),
            [
                ("GebR 2025", "1346"),
                ("GebR 2025", "435"),
                ("GebR 2025", "440"),
                ("RAE", "224"),
                ("RAE", "232"),
                ("RAE", "240"),
                ("RAE", "291"),
            ],
        )

    def test_finde_fundstellen_lrl_vereinsr_stiftr_kfzbstr(self) -> None:
        """LRL 2012, VereinsR 2001, StiftR 2009 und KfzBStR 2021 samt Aliasen werden erkannt."""
        kuerzel = set(richtlinien_gate.BEKANNTE_KUERZEL)
        text = (
            "-- LRL 2012 Rz 58 und LRL Rz 77; Liebhabereirichtlinien 2012 Rz 90a\n"
            "-- VereinsR 2001 Rz 2, VereinsR Rz 106; nach Rz 108 der Vereinsrichtlinien 2001\n"
            "-- StiftR 2009 Rz 20 und StiftR Rz 327; Stiftungsrichtlinien 2009 Rz 312\n"
            "-- KfzBStR 2021 Rz 665, KfzBStR Rz 926; Kraftfahrzeugbesteuerungsrichtlinien 2021 Rz 1419\n"
        )
        self.assertEqual(
            richtlinien_gate.finde_fundstellen(text, kuerzel),
            [
                ("KfzBStR 2021", "1419"),
                ("KfzBStR 2021", "665"),
                ("KfzBStR 2021", "926"),
                ("LRL 2012", "58"),
                ("LRL 2012", "77"),
                ("LRL 2012", "90a"),
                ("StiftR 2009", "20"),
                ("StiftR 2009", "312"),
                ("StiftR 2009", "327"),
                ("VereinsR 2001", "106"),
                ("VereinsR 2001", "108"),
                ("VereinsR 2001", "2"),
            ],
        )


class TestZitateRichtlinienOffline(unittest.TestCase):
    def test_zitate_prueft_gegen_register_wortlaut_und_register_id(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            tmp_path = Path(tmp)
            qdir = tmp_path / "quellen" / "richtlinien"
            qdir.mkdir(parents=True)
            lean_datei = tmp_path / "Probe.lean"
            reg_eintrag = {
                "id": "bmf-findok/estr-2000/rz-6103e",
                "gruppe": "bmf-findok",
                "richtlinie": "EStR 2000",
                "wortlaut": "Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist grundsätzlich das FIFO-Verfahren anzuwenden.",
                "wortlaut_ausschnitte": ["Zusätzlicher Ausschnitt zur Dokumentation durch Depotauszug."],
                "dateien": [lean_datei.as_posix()],
            }
            (qdir / "bmf-findok.json").write_text(
                json.dumps([reg_eintrag], ensure_ascii=False), encoding="utf-8"
            )

            # Treffer über `dateien` (ohne NOR-Nummer, komplett offline)
            lean_datei.write_text(
                "/-! EStR 2000 Rz 6103e: „Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist grundsätzlich das FIFO-Verfahren anzuwenden.“\n"
                "Ausschnitt: „Zusätzlicher Ausschnitt zur Dokumentation durch Depotauszug.“ -/\n",
                encoding="utf-8",
            )
            self.assertEqual(zitate.pruefen(lean_datei, quellen_dir=qdir), 0)

            # Treffer über Register-ID im Quelltext (auch wenn Datei nicht in `dateien` steht)
            andere_datei = tmp_path / "Andere.lean"
            andere_datei.write_text(
                "/-! Register bmf-findok/estr-2000/rz-6103e: „Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist grundsätzlich das FIFO-Verfahren anzuwenden.“ -/\n",
                encoding="utf-8",
            )
            self.assertEqual(zitate.pruefen(andere_datei, quellen_dir=qdir), 0)

            # Verfälschtes Zitat wird gemeldet
            falsch_datei = tmp_path / "Falsch.lean"
            falsch_datei.write_text(
                "/-! Register bmf-findok/estr-2000/rz-6103e: „Werden einzelne, sukzessiv erworbene Wertpapiere verkauft, ist grundsätzlich das LIFO-Verfahren anzuwenden.“ -/\n",
                encoding="utf-8",
            )
            out = io.StringIO()
            with contextlib.redirect_stdout(out):
                fehler = zitate.pruefen(falsch_datei, quellen_dir=qdir)
            self.assertEqual(fehler, 1)
            self.assertIn("nicht im RIS-Text gefunden", out.getvalue())


class TestRichtlinienWebseite(unittest.TestCase):
    def _baue_mini_web_repo(
        self,
        basis: Path,
        *,
        gruppen: list[dict] | None = None,
        register_nach_gruppe: dict[str, list[dict]] | None = None,
        gruppen_md: dict[str, str] | None = None,
        lean_dateien: list[str] | None = None,
    ) -> Path:
        (basis / "quellen" / "richtlinien").mkdir(parents=True, exist_ok=True)
        (basis / "site" / "richtlinien").mkdir(parents=True, exist_ok=True)
        for df in (lean_dateien if lean_dateien is not None else ["AustrianLawLean/EStG/Probe.lean"]):
            p = basis / df
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text("-- Probe\n", encoding="utf-8")

        if gruppen is None:
            gruppen = [
                {
                    "id": "bmf-findok",
                    "name": "BMF-Richtlinien (Findok)",
                    "herausgeber": "Bundesministerium für Finanzen",
                    "quelle": "https://findok.bmf.gv.at/",
                    "adapter": "findok",
                    "seite": "richtlinien/bmf.html",
                    "lizenz": "CC0 1.0",
                    "lizenz_url": "https://creativecommons.org/publicdomain/zero/1.0/",
                    "namensnennung": "Quelle: Bundesministerium für Finanzen, Findok",
                    "lizenz_beleg": "https://www.data.gv.at/katalog/dataset/0a05c52d-f896-4eaf-a475-b914ab29c33a",
                }
            ]
        (basis / "quellen" / "richtlinien" / "gruppen.json").write_text(
            json.dumps(gruppen, ensure_ascii=False, indent=2), encoding="utf-8"
        )

        if register_nach_gruppe is None:
            register_nach_gruppe = {
                "bmf-findok": [
                    {
                        "id": "bmf-findok/estr-2000/rz-100",
                        "gruppe": "bmf-findok",
                        "art": "richtlinie",
                        "richtlinie": "EStR 2000",
                        "titel": "Einkommensteuerrichtlinien 2000",
                        "stelle": {"rz": "100", "kapitel": "1.1 Beispielkapitel"},
                        "fassung": {"nr": 24, "gilt_ab": "2026-04-21", "gz": "2026-0.265.879"},
                        "kapitelfassung": {"gilt_ab": "2026-04-21", "korrektur": None},
                        "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
                        "abgerufen": "2026-12-13",
                        "hash": "sha256:abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789",
                        "hash_art": "rz-text-v1",
                        "wortlaut": "SEHR LANGER VOLLTEXT DER RANDZAHL 100 DARF NICHT AUF DER UNTERSEITE STEHEN.",
                        "status": "gilt",
                        "dateien": ["AustrianLawLean/EStG/Probe.lean"],
                    }
                ]
            }
        for gid, eintraege in register_nach_gruppe.items():
            (basis / "quellen" / "richtlinien" / f"{gid}.json").write_text(
                json.dumps(eintraege, ensure_ascii=False, indent=2), encoding="utf-8"
            )

        if gruppen_md is None:
            gruppen_md = {
                "richtlinien/bmf.md": "# BMF-Richtlinien (Findok)\n\n<!-- RICHTLINIEN bmf-findok -->\n"
            }
        for rel_md, inhalt in gruppen_md.items():
            p = basis / "site" / rel_md
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(inhalt, encoding="utf-8")

        return basis

    def test_echtes_register_baut_gruppen_und_unterseiten(self) -> None:
        uebersicht_md, gruppen_map, register, unterseiten = richtlinien_seite.baue_richtlinien_seiten(ROOT)
        self.assertIn("bmf-findok", gruppen_map)
        self.assertEqual(len(register["bmf-findok"]), 122)

        # Gruppen-Übersichtstabelle
        self.assertIn('<a class="entry-card" href="richtlinien/bmf.html"><b>BMF-Richtlinien (Findok) →</b>', uebersicht_md)
        self.assertIn("Bundesministerium für Finanzen", uebersicht_md)
        self.assertIn("CC0 1.0", uebersicht_md)
        self.assertIn("122 Stellen aus 13 Richtlinien", uebersicht_md)
        self.assertIn("2026-12-30", uebersicht_md)

        # Text der Seite und die Zellen ihrer Tabellen (die Stellentabelle geht als Einschub an Astro)
        nach_url = {s["rel_url"]: s["md"] + "".join(z for e in s.get("einschuebe", []) for zeile in e["tabelle"]["zeilen"]
                                                    for z in zeile["zellen"]) for s in unterseiten}
        self.assertEqual(
            sorted(nach_url),
            [
                "richtlinien/bmf-estr-2000.html",
                "richtlinien/bmf-gebr-2025.html",
                "richtlinien/bmf-invfr-2018.html",
                "richtlinien/bmf-kfzbstr-2021.html",
                "richtlinien/bmf-kstr-2013.html",
                "richtlinien/bmf-lrl-2012.html",
                "richtlinien/bmf-lstr-2002.html",
                "richtlinien/bmf-pv-erlass.html",
                "richtlinien/bmf-rae.html",
                "richtlinien/bmf-stiftr-2009.html",
                "richtlinien/bmf-umgrstr-2002.html",
                "richtlinien/bmf-ustr-2000.html",
                "richtlinien/bmf-vereinsr-2001.html",
                "richtlinien/bmf.html",
            ],
        )

        # Gruppenseite BMF: Platzhalter ersetzt, weder Hash- noch Status-Spalte, Findok- und Modullinks
        bmf_md = nach_url["richtlinien/bmf.html"]
        self.assertNotIn("<!-- RICHTLINIEN", bmf_md)
        self.assertNotIn("9efa8c73abb6", bmf_md)
        bmf = next(s for s in unterseiten if s["rel_url"] == "richtlinien/bmf.html")
        self.assertIn('<div data-einschub="0"></div>', bmf["md"])
        spalten = [s["titel"] for s in bmf["einschuebe"][0]["tabelle"]["spalten"]]
        self.assertNotIn("Hash", spalten)
        self.assertNotIn("Status", spalten)
        self.assertNotIn("seit Abruf nicht erneut geprüft", bmf_md)
        self.assertIn("(überholt)</span>", bmf_md)
        self.assertNotIn(">aktuell<", bmf_md)
        self.assertIn("https://findok.bmf.gv.at/findok?segmentId=", bmf_md)
        self.assertIn('href="AustrianLawLean/EStG/Wertpapiere.lean"', bmf_md)
        self.assertIn('href="richtlinien/bmf-estr-2000.html"', bmf_md)

        # Unterseite EStR 2000: Fundstelle und Kapitel vorhanden, kein Volltext der langen Randzahlen
        estr_md = nach_url["richtlinien/bmf-estr-2000.html"]
        self.assertIn("20.1.1.3 Abgrenzung Alt- und Neuvermögen", estr_md)
        self.assertIn("EStR 2000 Rz 6103e", estr_md)
        self.assertIn("Nr. 24 (ab 2026-04-21)", estr_md)
        self.assertNotIn("Uneinbringliche private Darlehensforderungen stellen negative Einkünfte", estr_md)

    def test_status_text_ehrlich_und_hash_kurz(self) -> None:
        self.assertEqual(
            richtlinien_seite.status_text({"status": "gilt", "abgerufen": "2026-12-13"}),
            "seit Abruf nicht erneut geprüft",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "gilt", "abgerufen": "2026-12-13", "geprueft": "2026-12-13"}),
            "seit Abruf nicht erneut geprüft",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "gilt", "abgerufen": "2026-12-10", "geprueft": "2026-12-13"}),
            "unverändert bei Prüfung am 2026-12-13",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "fassung_neuer"}),
            "neuere Fassung, Text unverändert",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "geaendert"}),
            "geändert, Prüfung offen",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "entfallen"}),
            "entfallen, Prüfung offen",
        )
        self.assertEqual(
            richtlinien_seite.status_text({"status": "unlesbar"}),
            "Abruf fehlgeschlagen",
        )
        self.assertEqual(
            richtlinien_seite.hash_kurz("sha256:9efa8c73abb69f8f5ab0b346e0a0e648"),
            "9efa8c73abb6",
        )

    def test_negativ_nicht_existierende_datei_im_register_laesst_bau_scheitern(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_web_repo(Path(tmp), lean_dateien=[])
            with self.assertRaises(ValueError) as ctx:
                richtlinien_seite.baue_richtlinien_seiten(repo)
            self.assertIn("existiert nicht", str(ctx.exception))
            self.assertIn("AustrianLawLean/EStG/Probe.lean", str(ctx.exception))

    def test_negativ_platzhalter_unbekannte_gruppe_laesst_bau_scheitern(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_web_repo(
                Path(tmp),
                gruppen_md={"richtlinien/bmf.md": "# BMF\n\n<!-- RICHTLINIEN gibt-es-nicht -->\n"},
            )
            with self.assertRaises(ValueError) as ctx:
                richtlinien_seite.baue_richtlinien_seiten(repo)
            self.assertIn("gibt-es-nicht", str(ctx.exception))
            self.assertIn("ohne Eintrag", str(ctx.exception))

    def test_negativ_kaputter_registereintrag_ohne_pflichtfeld_scheitert(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            repo = self._baue_mini_web_repo(Path(tmp))
            reg = repo / "quellen" / "richtlinien" / "bmf-findok.json"
            daten = json.loads(reg.read_text(encoding="utf-8"))
            del daten[0]["hash"]
            reg.write_text(json.dumps(daten, ensure_ascii=False), encoding="utf-8")
            with self.assertRaises(ValueError) as ctx:
                richtlinien_seite.baue_richtlinien_seiten(repo)
            self.assertIn("Pflichtfeld 'hash' fehlt", str(ctx.exception))

    def test_neue_gruppe_braucht_nur_eintrag_und_textdatei(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            gruppen = [
                {
                    "id": "bmf-findok",
                    "name": "BMF-Richtlinien (Findok)",
                    "herausgeber": "Bundesministerium für Finanzen",
                    "quelle": "https://findok.bmf.gv.at/",
                    "adapter": "findok",
                    "seite": "richtlinien/bmf.html",
                    "lizenz": "CC0 1.0",
                    "namensnennung": "Quelle: Bundesministerium für Finanzen, Findok",
                },
                {
                    "id": "bmj-erlaesse",
                    "name": "BMJ-Erlässe",
                    "herausgeber": "Bundesministerium für Justiz",
                    "quelle": "https://www.ris.bka.gv.at/",
                    "adapter": "ris",
                    "seite": "richtlinien/bmj.html",
                    "lizenz": "CC BY 4.0",
                    "namensnennung": "Quelle: Bundesministerium für Justiz",
                },
            ]
            register = {
                "bmf-findok": [
                    {
                        "id": "bmf-findok/estr-2000/rz-100",
                        "gruppe": "bmf-findok",
                        "art": "richtlinie",
                        "richtlinie": "EStR 2000",
                        "titel": "Einkommensteuerrichtlinien 2000",
                        "stelle": {"rz": "100", "kapitel": "1.1 Beispiel"},
                        "fassung": {"nr": 24, "gilt_ab": "2026-04-21"},
                        "url": "https://findok.bmf.gv.at/findok?segmentId=seg-100#RZ_100",
                        "abgerufen": "2026-12-13",
                        "hash": "sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
                        "wortlaut": "Kurztext",
                        "status": "gilt",
                        "dateien": ["AustrianLawLean/EStG/Probe.lean"],
                    }
                ],
                "bmj-erlaesse": [
                    {
                        "id": "bmj-erlaesse/stpo-rl/rz-5",
                        "gruppe": "bmj-erlaesse",
                        "art": "richtlinie",
                        "richtlinie": "StPO-RL",
                        "titel": "Beispiel-Richtlinie",
                        "stelle": {"rz": "5", "kapitel": "2. Abschnitt"},
                        "fassung": {"nr": 1, "gilt_ab": "2026-01-01"},
                        "url": "https://www.ris.bka.gv.at/beispiel#RZ_5",
                        "abgerufen": "2026-12-14",
                        "hash": "sha256:fedcba9876543210fedcba9876543210fedcba9876543210fedcba9876543210",
                        "wortlaut": "Volltext BMJ",
                        "status": "gilt",
                        "dateien": ["AustrianLawLean/EStG/Probe.lean"],
                    }
                ],
            }
            gruppen_md = {
                "richtlinien/bmf.md": "# BMF\n\n<!-- RICHTLINIEN bmf-findok -->\n",
                "richtlinien/bmj.md": "# BMJ\n\n<!-- RICHTLINIEN bmj-erlaesse -->\n",
            }
            repo = self._baue_mini_web_repo(
                Path(tmp), gruppen=gruppen, register_nach_gruppe=register, gruppen_md=gruppen_md
            )
            uebersicht_md, _, _, unterseiten = richtlinien_seite.baue_richtlinien_seiten(repo)
            self.assertIn('<a class="entry-card" href="richtlinien/bmj.html"><b>BMJ-Erlässe →</b>', uebersicht_md)
            urls = {s["rel_url"] for s in unterseiten}
            self.assertIn("richtlinien/bmj.html", urls)
            self.assertIn("richtlinien/bmj-stpo-rl.html", urls)
            bmj_unter = next(s["md"] for s in unterseiten if s["rel_url"] == "richtlinien/bmj-stpo-rl.html")
            self.assertNotIn("Volltext BMJ", bmj_unter)


if __name__ == "__main__":
    unittest.main()
