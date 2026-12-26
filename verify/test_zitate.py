#!/usr/bin/env python3
"""Offline-Tests für tools/zitate.py (insbesondere Rechtssatz- und Entscheidungszitate, Issue #670)."""

from __future__ import annotations

import contextlib
import io
import json
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import rechtsprechung  # noqa: E402
import zitate  # noqa: E402


class TestZitateJudikaturOffline(unittest.TestCase):
    def setUp(self) -> None:
        self._alt = (zitate.OFFLINE, zitate.text, set(zitate.NICHT_PRUEFBAR))
        zitate.NICHT_PRUEFBAR.clear()
        zitate.text = lambda nr: "Ein ganz anderer Normtext ohne die Zitate."  # type: ignore[assignment]

    def tearDown(self) -> None:
        zitate.OFFLINE, zitate.text = self._alt[0], self._alt[1]
        zitate.NICHT_PRUEFBAR.clear()
        zitate.NICHT_PRUEFBAR.update(self._alt[2])

    def _lean(self, basis: Path, inhalt: str) -> Path:
        lean = basis / "T.lean"
        lean.write_text("/-!\n" + inhalt + "-/\n", encoding="utf-8")
        return lean

    def _pruefe(self, lean: Path, basis: Path) -> tuple[int, str]:
        puffer = io.StringIO()
        with contextlib.redirect_stdout(puffer):
            n = zitate.pruefen(lean, quellen_dir=basis / "leer", judikatur_dir=basis / "judikatur")
        return n, puffer.getvalue()

    def test_fehlender_text_wird_vermerkt(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._schreibe_dok(basis / "judikatur", {
                "id": "JJR_X", "dokumenttyp": "Rechtssatz", "rs": ["RS0000001"], "ecli": "",
                "text": {"Rechtssatz": "Ein gespeicherter Rechtssatz mit genug Text darin."}})
            lean = self._lean(basis, "NOR12345678 RS0000001 RS0999999: „Ein gespeicherter Rechtssatz mit genug Text darin.“\n")
            zitate.OFFLINE = True
            n, ausgabe = self._pruefe(lean, basis)
            self.assertEqual(n, 0, ausgabe)
            self.assertIn("RS0999999", zitate.NICHT_PRUEFBAR)

    def test_datei_ohne_nor_nummer_wird_nicht_geprueft(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._schreibe_dok(basis / "judikatur", {
                "id": "JJR_X", "dokumenttyp": "Rechtssatz", "rs": ["RS0000001"], "ecli": "",
                "text": {"Rechtssatz": "Ein gespeicherter Rechtssatz mit genug Text darin."}})
            lean = self._lean(basis, "ABGB (Gesetzesnummer `10001622`), RS0000001: „§ 902 Abs 1 ABGB wörtlich zitiert, nur nicht hier.“\n")
            n, ausgabe = self._pruefe(lean, basis)
            self.assertEqual(n, 0, ausgabe)

    def test_verschachtelte_anfuehrungszeichen_in_rechtssatz(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            self._schreibe_dok(basis / "judikatur", {
                "id": "JJR_X", "dokumenttyp": "Rechtssatz", "rs": ["RS0125342"], "ecli": "",
                "text": {"Rechtssatz": 'Das Gericht kann den Anspruch in einer „abgesonderten Verhandlung" für unbeachtlich und frei erklären.'}})
            ok = self._lean(basis, "NOR12345678 RS0125342: „Das Gericht kann den Anspruch in einer ‚abgesonderten Verhandlung‘ für unbeachtlich und frei erklären.“\n")
            n, ausgabe = self._pruefe(ok, basis)
            self.assertEqual(n, 0, ausgabe)
            self._schreibe_dok(basis / "judikatur", {
                "id": "JJR_Y", "dokumenttyp": "Rechtssatz", "rs": ["RS0130930"], "ecli": "",
                "text": {"Rechtssatz": "Die Partei muss „alle Beweismittel“ im vorbereitenden Schriftsatz anführen und angeben."}})
            ok2 = self._lean(basis, "NOR12345678 RS0130930: „Die Partei muss ‚alle Beweismittel‘ im vorbereitenden Schriftsatz anführen und angeben.“\n")
            n, ausgabe = self._pruefe(ok2, basis)
            self.assertEqual(n, 0, ausgabe)

    def _schreibe_dok(self, jud_dir: Path, eintrag: dict) -> None:
        dok_dir = jud_dir / "dok"
        dok_dir.mkdir(parents=True, exist_ok=True)
        (dok_dir / f"{eintrag['id']}.json").write_text(
            json.dumps(eintrag, ensure_ascii=False, indent=1) + "\n",
            encoding="utf-8",
        )

    def test_rechtssatz_ecli_und_dokumentnummer_werden_gefunden(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            jud_dir = basis / "judikatur"
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJR_19990101_OGH0002_0010OB00001_99A0000_001",
                    "dokumenttyp": "Rechtssatz",
                    "rs": ["RS0011273"],
                    "ecli": "ECLI:AT:OGH0002:1999:RS0011273",
                    "text": {
                        "Rechtssatz": 'Eine »sittenwidrige« Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist von Anfang an nichtig.'
                    },
                },
            )
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JWR_2020150005_20210101L01",
                    "dokumenttyp": "Rechtssatz",
                    "rs": [],
                    "ecli": "ECLI:AT:VWGH:2021:RA2020150005.L01",
                    "text": {
                        "Rechtssatz": "Die Ausnahmen des § 19 Abs. 2 UmgrStG sind im Gesetz taxativ aufgezählt und eng auszulegen."
                    },
                },
            )
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJT_20220510_OGH0002_0040OB00012_22X0000_000",
                    "dokumenttyp": "Entscheidungstext",
                    "rs": [],
                    "ecli": "",
                    "text": {
                        "Entscheidungstext": 'Der Oberste Gerichtshof hält an der "ständigen Rechtsprechung" zur Beweislastverteilung fest.'
                    },
                },
            )

            lean = basis / "Probe.lean"
            lean.write_text(
                "/-!\n"
                "NOR12345678\n"
                "* OGH RS0011273: „Eine ‚sittenwidrige‘ Vereinbarung im Sinne des § 879 Abs 1 ABGB ist von Anfang an nichtig.“\n"
                "* VwGH (`ECLI:AT:VWGH:2021:RA2020150005.L01`): „Die Ausnahmen des § 19 Abs. 2 UmgrStG […] eng auszulegen.“\n"
                "* OGH (`JJT_20220510_OGH0002_0040OB00012_22X0000_000`): „Der Oberste Gerichtshof hält an der ständigen Rechtsprechung zur Beweislastverteilung fest.“\n"
                "-/\n",
                encoding="utf-8",
            )
            puffer = io.StringIO()
            with contextlib.redirect_stdout(puffer):
                fehler = zitate.pruefen(lean, quellen_dir=basis / "leer", judikatur_dir=jud_dir)
            self.assertEqual(fehler, 0, puffer.getvalue())

    def test_gleiche_ecli_beide_texte_in_jeder_reihenfolge(self) -> None:
        # Beim VfGH haben Rechtssatz und Entscheidung dieselbe ECLI: Zitate aus beiden gelten, egal welche Datei zuerst kommt.
        ecli = "ECLI:AT:VFGH:2020:G1.2020"
        satz = {"id": "JFR_X_01", "dokumenttyp": "Rechtssatz", "rs": [], "ecli": ecli,
                "text": {"Rechtssatz": "Der Leitsatz steht nur in der Sammlung der Rechtssätze."}}
        entscheidung = {"id": "JFT_X_00", "dokumenttyp": "Text", "rs": [], "ecli": ecli,
                        "text": {"Spruch": "Die Aufhebung tritt mit Ablauf des 31. Juli 2021 in Kraft."}}
        for reihenfolge in ([satz, entscheidung], [entscheidung, satz]):
            idx = rechtsprechung.index_aus(reihenfolge)
            text = rechtsprechung.volltext(idx[ecli])
            self.assertIn("Der Leitsatz steht nur", text)
            self.assertIn("Die Aufhebung tritt", text)
            self.assertEqual(idx[ecli]["dokumenttyp"], "Text")
            self.assertEqual(rechtsprechung.volltext(idx["JFR_X_01"]), satz["text"]["Rechtssatz"])   # einzeln bleibt einzeln
            self.assertEqual(rechtsprechung.volltext(idx["JFT_X_00"]), entscheidung["text"]["Spruch"])
        self.assertEqual(rechtsprechung.index_aus([satz, entscheidung]), rechtsprechung.index_aus([entscheidung, satz]))
        # Dieselbe Dokumentnummer aus zwei Zwischenspeichern: einmal, der letzte Eintrag gilt.
        neu = {**satz, "text": {"Rechtssatz": "Neuere Fassung des Leitsatzes."}}
        self.assertEqual(rechtsprechung.volltext(rechtsprechung.index_aus([satz, neu])[ecli]), "Neuere Fassung des Leitsatzes.")
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            for e in (satz, entscheidung):
                self._schreibe_dok(basis / "judikatur", e)
            zitate.OFFLINE = True
            richtig = "„Der Leitsatz steht nur in der Sammlung der Rechtssätze.“ „Die Aufhebung tritt mit Ablauf des 31. Juli 2021 in Kraft.“"
            n, ausgabe = self._pruefe(self._lean(basis, f"NOR12345678 {ecli}: {richtig}\n"), basis)
            self.assertEqual(n, 0, ausgabe)
            n, ausgabe = self._pruefe(self._lean(basis, f"NOR12345678 {ecli}: {richtig.replace('2021', '2022')}\n"), basis)
            self.assertEqual(n, 1, ausgabe)

    def test_verfaelschtes_rechtssatzzitat_wird_gemeldet(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            basis = Path(tmp)
            jud_dir = basis / "judikatur"
            self._schreibe_dok(
                jud_dir,
                {
                    "id": "JJR_19990101_OGH0002_0010OB00001_99A0000_001",
                    "dokumenttyp": "Rechtssatz",
                    "rs": ["RS0011273"],
                    "ecli": "ECLI:AT:OGH0002:1999:RS0011273",
                    "text": {
                        "Rechtssatz": "Eine sittenwidrige Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist von Anfang an nichtig."
                    },
                },
            )
            lean = basis / "Falsch.lean"
            lean.write_text(
                "/-!\n"
                "NOR12345678\n"
                "* OGH RS0011273: „Eine sittenwidrige Vereinbarung im Sinne des § 879 Abs. 1 ABGB ist stets voll wirksam.“\n"
                "-/\n",
                encoding="utf-8",
            )
            puffer = io.StringIO()
            with contextlib.redirect_stdout(puffer):
                fehler = zitate.pruefen(lean, quellen_dir=basis / "leer", judikatur_dir=jud_dir)
            self.assertEqual(fehler, 1)
            self.assertIn("nicht im RIS-Text gefunden (auch nicht in gespeicherter Rechtsprechung)", puffer.getvalue())


if __name__ == "__main__":
    unittest.main()
