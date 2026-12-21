#!/usr/bin/env python3
"""Kleine Vorschriften formal erfassen: Gruppen als Schema, Vorschriften als Instanzen (Pilot, 16. 12. 2026).

Die „Kleinen Vorschriften“ (`site/gesetzesgruppen.json`, `tools/gesetzesgruppen.py`) sind sonst nur Navigation. Hier hat eine
Gruppe ein starres Schema (ein `structure` in `AustrianLawLean/Gruppen/<Name>.lean`), und jede Verordnung oder jedes Gesetz der
Gruppe ist eine Instanz. Dieses Werkzeug holt die Einträge der Gruppe (dieselben Daten wie `gesetzesgruppen.py`: `site/umfang.json`
und die Regel der Gruppe), holt je Eintrag die Dokumente aus dem RIS, zieht die Felder mit klaren Mustern heraus und schreibt
`AustrianLawLean/Gruppen/<Name>Daten.lean`. Was ein Muster nicht sicher trifft, wird `none` (offen) und steht in der Meldung am
Ende; es wird nie geraten.

    python3 tools/gruppen_formal.py                      # alle Gruppen offline aus dem Zwischenspeicher erzeugen und schreiben
    python3 tools/gruppen_formal.py --gruppe akademische-grade
    python3 tools/gruppen_formal.py --holen              # fehlende Texte aus dem RIS holen (höchstens 1 Abruf pro Sekunde)
    python3 tools/gruppen_formal.py --pruefen            # erzeugt im Speicher, vergleicht mit der Datei, Exit 1 bei Abweichung

`--pruefen` arbeitet offline aus dem Zwischenspeicher (`.ris-cache/`, nicht im Repo; `tools/zwischenspeicher.py`). Fehlt dort ein
Dokument, ist die Prüfung nicht möglich (Exit 2) und sagt, welches fehlt.

Quelle der Daten: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0; Bundesrecht konsolidiert, Fassung vom `STICHTAG`
(die Gruppen enthalten nur Vorschriften, die an diesem Tag im RIS stehen), und für die Rechnungsabschlüsse und die Kaufkraftzulagen das
BGBl authentisch (Ausgabedatum, bei Gesetzen das Beschlussdatum im Nationalrat). Für die Scheidemünzen (Verordnungen 1948 bis 1988) sind
es die Stücke des alten BGBl (RIS `BgblPdf`: das PDF mit Textebene, Text von `pdftotext`, im Zwischenspeicher als `bgbl-alt_<jahr>_<nr>.txt`):
der Tag der Ausgabe und die Rechtsgrundlagen der Zeit, die das konsolidierte RIS nicht führt (`MUENZ_BELEGE`, vom Erzeuger gegen den Text
geprüft). Für die Notarstellen (244 Verordnungen 1885 bis 2026) sind es ebenfalls die Stücke des BGBl (alt: `BgblPdf`, Teil I und II: BGBl
authentisch, sonst das PDF) für den Tag der Ausgabe; Verordnungen im JMVBl haben keinen. Die Namen der Amtsinhaber in den Wortlauten werden nicht
übernommen. Keine Rechtsauskunft.

Nur Standardbibliothek (zum Holen alter Stücke außerdem `pdftotext` von Poppler).
"""
from __future__ import annotations

import argparse
import datetime
import html
import json
import re
import subprocess
import sys
from dataclasses import dataclass, field
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gesetzesgruppen  # noqa: E402
import ris  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
STICHTAG = "2026-12-16"      # Fassung vom: damit sind die erzeugten Dateien unabhängig vom Tag des Aufrufs
UNTER = "gruppen"            # Unterverzeichnis des Zwischenspeichers für die Abfragen dieses Werkzeugs
KOPF = ("/- erzeugt von tools/gruppen_formal.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes), "
        "CC BY 4.0, Fassung vom 16. 12. 2026. Keine Rechtsauskunft. Siehe README. -/\n")


class NichtImSpeicher(Exception):
    """Ein Dokument fehlt im Zwischenspeicher und `--holen` ist nicht gesetzt."""


# --- Zugriff auf RIS und Zwischenspeicher ---------------------------------------------------------------------------------


class Quelle:
    """Holt Dokumente aus dem Zwischenspeicher, mit `holen=True` bei Bedarf aus dem RIS (die HTTP-Schicht in `tools/hoeflich.py`
    wartet höchstens eine Abfrage pro Sekunde ab). Jedes Dokument wird einmal geholt und bleibt im Zwischenspeicher."""

    def __init__(self, holen: bool) -> None:
        self.holen = holen
        self.fehlt: list[str] = []

    def _datei(self, name: str) -> Path | None:
        return zwischenspeicher.finde(f"{UNTER}/{name}") or None

    def _schreibziel(self, name: str) -> Path:
        p = zwischenspeicher.schreibziel() / UNTER / name
        p.parent.mkdir(parents=True, exist_ok=True)
        return p

    def bestimmungen(self, gesetzesnummer: str, land: str | None = None) -> list[dict]:
        """Alle Dokumente (Titel `§ 0`, Paragraphen, Artikel) des Gesetzes in der Fassung vom `STICHTAG` (RIS, Bundesrecht
        konsolidiert, mit `land` das Landesrecht dieses Landes; Gesetzesnummern der Länder sind nicht eindeutig), als die
        JSON-Datensätze des RIS."""
        name = f"{gesetzesnummer}_{STICHTAG}.json" if land is None else f"land_{land}_{gesetzesnummer}_{STICHTAG}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Bestimmungen zu Gesetzesnummer {gesetzesnummer}" + (f" ({land})" if land else ""))
            docs = ris.geltende_bestimmungen(gesetzesnummer, STICHTAG, land)
            self._schreibziel(name).write_text(json.dumps(docs, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def bestimmungen_am(self, gesetzesnummer: str, land: str | None, datum: str) -> list[dict]:
        """Wie `bestimmungen`, aber in der Fassung vom Tag `datum` (Gesetze, die heute nicht mehr gelten, oder Stammfassungen; Zwischenspeicher je Tag)."""
        name = f"{gesetzesnummer}_{datum}.json" if land is None else f"land_{land}_{gesetzesnummer}_{datum}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Bestimmungen zu Gesetzesnummer {gesetzesnummer}" + (f" ({land})" if land else "") + f" am {datum}")
            docs = ris.geltende_bestimmungen(gesetzesnummer, datum, land)
            self._schreibziel(name).write_text(json.dumps(docs, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def text(self, nor: str, url: str | None = None) -> str:
        """Der Text eines Dokuments wie bei `tools/zitate.py` (Abschnitte des RIS-HTML, durch Leerzeichen verbunden). `url` ist die
        Adresse des Dokuments (bei Landesrecht, wo sie nicht unter `Bundesnormen` liegt)."""
        p = zwischenspeicher.finde(f"{nor}.txt")
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Text {nor}")
            teile = ris.abschnitte(url or f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nor}/{nor}.html")
            p = zwischenspeicher.schreibziel() / f"{nor}.txt"
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(" ".join(teile.values()) or "", encoding="utf-8")
        return p.read_text(encoding="utf-8")

    def norm_fassung(self, gesetzesnummer: str, paragraph: str, datum: str) -> list[dict]:
        """Die Fassungen des Paragraphen `paragraph` des Gesetzes, die am `datum` gelten (RIS, Bundesrecht konsolidiert, `Fassung.FassungVom`;
        auch für Gesetze, die heute nicht mehr gelten). Leer, wenn das RIS am Tag keine Fassung dieses Paragraphen führt."""
        name = f"norm_{gesetzesnummer}_{paragraph}_{datum}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"§ {paragraph} des Gesetzes {gesetzesnummer} am {datum}")
            endpunkt, params = ris.konsolidiert(None)
            _, docs = ris.abfrage(endpunkt, {**params, "Gesetzesnummer": gesetzesnummer, "Abschnitt.Von": paragraph,
                                             "Abschnitt.Bis": paragraph, "Abschnitt.Typ": "Paragraph", "Fassung.FassungVom": datum})
            treffer = [doc_felder(d) for d in docs if doc_felder(d)["gesetzesnummer"] == gesetzesnummer
                       and doc_felder(d)["bezeichnung"] == f"§ {paragraph}"]
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def bgbl_auth(self, nummer: str, jahr: int, teil: str = "I") -> dict | None:
        """BGBl authentisch, Teil `teil` ("I", "II" oder "III"), Nummer `nummer`/`jahr` (Ausgabedatum, Datum des Nationalratsbeschlusses bei
        Gesetzen); Teil I nur ab 2004, Teil II (Verordnungen) ab 2004 und, soweit geprüft, auch 2007, Teil III (Staatsverträge, Kundmachungen) ab 2004."""
        rom = {"I": "Teil1", "II": "Teil2", "III": "Teil3"}[teil]
        name = f"bgbl-auth_{teil}_{nummer}_{jahr}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. {teil} Nr. {nummer}/{jahr} (BGBl authentisch)")
            _, docs = ris.abfrage("Bundesrecht", {"Applikation": "BgblAuth", "Bgblnummer": f"{nummer}/{jahr}"})
            treffer = [d["Data"]["Metadaten"]["Bundesrecht"] for d in docs
                       if d["Data"]["Metadaten"]["Bundesrecht"].get("BgblAuth", {}).get("Teil") == rom]
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        treffer = json.loads(p.read_text(encoding="utf-8"))
        return treffer[0]["BgblAuth"] if len(treffer) == 1 else None

    def bgbl_alt(self, nr: int, jahr: int) -> str:
        """Der Text des Stücks des alten Bundesgesetzblatts (BGBl. Nr. `nr`/`jahr`, vor der Teilung 1997), authentisch (RIS, `BgblPdf`:
        das PDF mit Textebene) in der Lesereihenfolge von `pdftotext`. Das PDF umfasst das ganze Stück; im Zwischenspeicher liegt nur der
        Text. Nur das Holen braucht `pdftotext` (Poppler)."""
        name = f"bgbl-alt_{jahr}_{nr}.txt"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. Nr. {nr}/{jahr} (BGBl authentisch, Text des Stücks)")
            pdf = ris.get(f"https://www.ris.bka.gv.at/Dokumente/BgblPdf/{jahr}_{nr}_0/{jahr}_{nr}_0.pdf")
            lauf = subprocess.run(["pdftotext", "-", "-"], input=pdf, capture_output=True, timeout=120)
            if lauf.returncode != 0 or not lauf.stdout.strip():
                raise ValueError(f"BGBl. Nr. {nr}/{jahr}: pdftotext ohne Text (Ausgang {lauf.returncode})")
            p = self._schreibziel(name)
            p.write_text(lauf.stdout.decode("utf-8", "replace"), encoding="utf-8")
        return p.read_text(encoding="utf-8")


    def bgbl_stueck(self, nr: int, jahr: int, teil: str = "") -> str:
        """Der Text des Stücks des BGBl (authentisch, RIS `BgblPdf`): `teil` "" für das BGBl vor 1997 (`bgbl_alt`), "I" oder "II" für die
        Teile ab 1997 (das PDF der einzelnen Nummer, im Zwischenspeicher als `bgbl-pdf_<teil>_<jahr>_<nr>.txt`)."""
        if teil == "":
            return self.bgbl_alt(nr, jahr)
        name = f"bgbl-pdf_{teil}_{jahr}_{nr}.txt"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"BGBl. {teil} Nr. {nr}/{jahr} (BGBl authentisch, Text der Nummer)")
            code = {"I": 1, "II": 2, "III": 3}[teil]
            try:
                pdf = ris.get(f"https://www.ris.bka.gv.at/Dokumente/BgblPdf/{jahr}_{nr}_{code}/{jahr}_{nr}_{code}.pdf")
            except Exception as ex:               # 404: das RIS führt das PDF dieser Nummer nicht
                raise ValueError(f"BGBl. {teil} Nr. {nr}/{jahr}: PDF nicht abrufbar ({ex})") from ex
            lauf = subprocess.run(["pdftotext", "-", "-"], input=pdf, capture_output=True, timeout=120)
            if lauf.returncode != 0 or not lauf.stdout.strip():
                raise ValueError(f"BGBl. {teil} Nr. {nr}/{jahr}: pdftotext ohne Text (Ausgang {lauf.returncode})")
            p = self._schreibziel(name)
            p.write_text(lauf.stdout.decode("utf-8", "replace"), encoding="utf-8")
        return p.read_text(encoding="utf-8")

    def bgbl_stueck_oder_nichts(self, nr: int, jahr: int, teil: str = "") -> str | None:
        """Wie `bgbl_stueck`, aber `None`, wo das RIS das PDF dieser Nummer nicht führt (HTTP 404) oder ohne Textebene liefert: Das wird beim Holen als Marker
        `bgbl-fehlt_<teil>_<jahr>_<nr>.txt` im Zwischenspeicher festgehalten, damit die Prüfung offline weiß, dass es kein Stück gibt (ohne Marker und ohne Text:
        `NichtImSpeicher`)."""
        text_name = f"bgbl-alt_{jahr}_{nr}.txt" if teil == "" else f"bgbl-pdf_{teil}_{jahr}_{nr}.txt"
        marker = f"bgbl-fehlt_{teil or 'alt'}_{jahr}_{nr}.txt"
        if self._datei(text_name) is None and self._datei(marker) is not None:
            return None
        try:
            return self.bgbl_stueck(nr, jahr, teil)
        except NichtImSpeicher:
            raise
        except Exception as ex:                  # noqa: BLE001 (404 des RIS, kein Text im PDF)
            if getattr(ex, "status", None) != 404 and "404" not in str(ex) and not isinstance(ex, ValueError):
                raise
            self._schreibziel(marker).write_text(f"{ex}\n", encoding="utf-8")
            return None

    def bloecke(self, nor: str, url: str) -> dict[str, list[str]]:
        """Die Blöcke eines Landesrecht-Dokuments (RIS-HTML, `contentBlock`: Kurztitel, Kundmachungsorgan, Langtitel, Text, …) als Listen der Absätze,
        ohne die Vorlesefassung für Screenreader. Anders als `text` verliert das nicht, wo ein Absatz endet (die Namenslisten der
        Weiterverleihungen im Burgenland haben je Gemeinde einen Absatz)."""
        name = f"bloecke_{nor}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"Blöcke {nor}")
            raw = ris.get(url).decode("utf-8", "replace")
            raw = re.sub(r'(?s)<span class="sr-only">.*?</span>', "", raw)
            aus: dict[str, list[str]] = {}
            for teil in raw.split('<div class="contentBlock">')[1:]:
                m = re.match(r"(?s)<h1[^>]*>(.*?)</h1>(.*)", teil)
                if not m:
                    continue
                kopf = re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", "", m.group(1)))).strip()
                absaetze = [re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", a))).strip()
                            for a in re.findall(r"(?s)<(?:p|h2|div)[^>]*?(?:/>|>(.*?)</(?:p|h2|div)>)", m.group(2))]
                aus[kopf] = [a for a in absaetze if a]
            self._schreibziel(name).write_text(json.dumps(aus, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def lgbl_kundmachung(self, land: str, nr: int, jahr: int) -> list[list[str]]:
        """Die Treffer des RIS (Landesrecht, `Lgbl` und `LgblAuth`: das Landesgesetzblatt, wie es ausgegeben wurde) für `LGBl. Nr. nr/jahr` des
        Landes: je Treffer [Anwendung, Kundmachungsdatum, Fundstelle]. Eine leere Liste heißt: das RIS führt die Nummer nicht."""
        name = f"lgbl_{land}_{nr}_{jahr}.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"LGBl. Nr. {nr}/{jahr} ({land})")
            schalter = "Bundesland.SucheIn" + land.replace("ä", "ae").replace("ö", "oe").replace("ü", "ue")
            treffer: list[list[str]] = []
            for app in ("LgblAuth", "Lgbl"):
                _, docs = ris.abfrage("Landesrecht", {"Applikation": app, schalter: "true", "Lgblnummer": f"{nr}/{jahr}", "DokumenteProSeite": "Ten"})
                for d in docs:
                    md = d["Data"]["Metadaten"]["Landesrecht"]
                    if md.get("Bundesland") != land:
                        continue
                    fund = (md.get("Lgbl") or md.get("LgblAuth") or {}).get("Fundstelle") or (md.get("LgblAuth") or {}).get("Lgblnummer") or ""
                    treffer.append([app, md.get("Kundmachungsdatum") or "", fund])
            self._schreibziel(name).write_text(json.dumps(treffer, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    LGBLNO_SUCHWOERTER = ("Gemeindefarben", "Wappens", "Gemeindewappens")

    def lgblno_wappen(self) -> list[dict]:
        """Die Kundmachungen über Wappen und Gemeindefarben im Altbestand des Landesgesetzblatts Niederösterreich (RIS, Anwendung `LgblNO`, 1972 bis 2014):
        je Dokument `id` (`LRNI_…`), `titel`, `gliederung` (die Fundstelle der Loseblattfassung, ‚1210/1-0‘), `ausgabe` (Ausgabetag, ISO) und `stueck` (Stücknummer).
        Drei Titelsuchen (`LGBLNO_SUCHWOERTER`), je Seite zu 100 Dokumenten, im Zwischenspeicher als eine Datei."""
        name = "lgblno_wappen.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher("LgblNO: Kundmachungen über Wappen und Gemeindefarben")
            aus: dict[str, dict] = {}
            for wort in self.LGBLNO_SUCHWOERTER:
                seite = 1
                while True:
                    hits, docs = ris.abfrage("Landesrecht", {"Applikation": "LgblNO", "Titel": wort, "DokumenteProSeite": "OneHundred", "Seitennummer": str(seite)})
                    for d in docs:
                        md = d["Data"]["Metadaten"]
                        lg = md["Landesrecht"]["LgblNO"]
                        aus[md["Technisch"]["ID"]] = {"id": md["Technisch"]["ID"], "titel": re.sub(r"\s+", " ", md["Landesrecht"]["Titel"]).strip(),
                                                      "gliederung": lg.get("Gliederungszahl", ""), "ausgabe": lg.get("Ausgabedatum") or None,
                                                      "stueck": lg.get("StueckNummer") or None}
                    if seite * 100 >= hits or not docs:
                        break
                    seite += 1
            liste = sorted(aus.values(), key=lambda x: x["id"])
            self._schreibziel(name).write_text(json.dumps(liste, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def lgblno_gemo(self) -> list[dict]:
        """Die Stufen des Gesamttexts der NÖ Gemeindeordnung 1973 in der Loseblattfassung des Landesgesetzblatts (`LgblNO`, Gliederungszahl ‚1000-13‘ bis ‚1000-23‘):
        je Stufe `id`, `gliederung`, `ausgabe`, `stueck` und `paragraph4` (der Wortlaut von § 4 ‚Wappen und Farben‘ ohne den von § 5)."""
        name = "lgblno_gemo.json"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher("LgblNO: Stufen der NÖ Gemeindeordnung 1973")
            _, docs = ris.abfrage("Landesrecht", {"Applikation": "LgblNO", "Titel": "Gemeindeordnung", "DokumenteProSeite": "Fifty"})
            stufen = []
            for d in docs:
                md = d["Data"]["Metadaten"]
                lg = md["Landesrecht"]["LgblNO"]
                if not re.fullmatch(r"1000-\d+", lg.get("Gliederungszahl", "")):
                    continue
                nr = md["Technisch"]["ID"]
                raw = ris.get(ris.html_url(d)).decode("utf-8", "replace")
                raw = re.sub(r'(?s)<span class="sr-only">.*?</span>', "", raw)
                raw = re.sub(r"(?s)<(style|script|head)[^>]*>.*?</\1>", " ", raw)
                t = html.unescape(re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", raw))).strip()
                m = re.search(r"§ 4 Wappen und Farben (.*?) § 5 Siegel", t)
                stufen.append({"id": nr, "gliederung": lg["Gliederungszahl"], "ausgabe": lg.get("Ausgabedatum"), "stueck": lg.get("StueckNummer"),
                               "paragraph4": m.group(1).strip() if m else None})
            stufen.sort(key=lambda x: int(x["gliederung"].split("-")[1]))
            self._schreibziel(name).write_text(json.dumps(stufen, ensure_ascii=False, indent=1), encoding="utf-8")
            p = self._schreibziel(name)
        return json.loads(p.read_text(encoding="utf-8"))

    def lgblno_text(self, nr: str) -> str:
        """Der Text der Kundmachung `nr` (`LRNI_…`) in der Abschrift des Landesgesetzblatts im RIS (`LgblNO`), ein Absatz je Zeile."""
        name = f"lgblno_{nr}.txt"
        p = self._datei(name)
        if p is None:
            if not self.holen:
                raise NichtImSpeicher(f"LgblNO {nr}")
            raw = ris.get(f"https://ogd.ris.bka.gv.at/Dokumente/LgblNO/{nr}/{nr}.html").decode("utf-8", "replace")
            raw = re.sub(r'(?s)<span class="sr-only">.*?</span>', "", raw)
            raw = re.sub(r"(?s)<(style|script|head)[^>]*>.*?</\1>", " ", raw)
            raw = re.sub(r"(?i)</(?:p|div|h\d|tr)>|<br\s*/?>", "\n", raw)
            t = "\n".join(re.sub(r"\s+", " ", html.unescape(re.sub(r"<[^>]+>", " ", z))).strip() for z in raw.split("\n"))
            self._schreibziel(name).write_text(re.sub(r"\n{2,}", "\n", t).strip(), encoding="utf-8")
            p = self._schreibziel(name)
        return p.read_text(encoding="utf-8")


# --- Einträge der Gruppe ---------------------------------------------------------------------------------------------------


@dataclass
class Eintrag:
    gesetzesnummer: str
    titel: str          # Kurztitel aus `site/umfang.json` (höchstens 100 Zeichen), nur für Meldungen
    land: str | None = None   # Bundesland bei Landesrecht (`kreis` in `site/umfang.json`), sonst None (Bundesrecht)


def eintraege(gruppe_id: str, root: Path = ROOT) -> list[Eintrag]:
    """Die Einträge der Gruppe, genau wie `tools/gesetzesgruppen.py` sie zuordnet (Regel der Gruppe auf `site/umfang.json`),
    sortiert nach Gesetzesnummer."""
    gruppen = gesetzesgruppen.laden(root)
    g = next(x for x in gruppen if x["id"] == gruppe_id)
    umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    passt_zu = gesetzesgruppen.pruefer(g["regel"])
    aus = [Eintrag(e["gesetzesnummer"], e["titel"], None if e["kreis"] == "Bund" else e["kreis"])
           for e in umfang if passt_zu(e)]
    return sorted(aus, key=lambda e: e.gesetzesnummer)


# --- Hilfen für Felder und Lean-Ausgabe --------------------------------------------------------------------------------


def lean_string(s: str) -> str:
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def lean_datum(iso: str | None) -> str:
    """`some ⟨2026, 10, 2⟩` bzw. `none`."""
    if not iso:
        return "none"
    j, m, t = (int(x) for x in iso.split("-"))
    return f"some ⟨{j}, {m}, {t}⟩"


def lean_datum_pflicht(iso: str) -> str:
    j, m, t = (int(x) for x in iso.split("-"))
    return f"⟨{j}, {m}, {t}⟩"


def lean_option_string(s: str | None) -> str:
    return "none" if s is None else f"some {lean_string(s)}"


def lean_option_bool(b: bool | None) -> str:
    return "none" if b is None else f"(some {'true' if b else 'false'})"


def lean_option_nat(n: int | None) -> str:
    return "none" if n is None else f"some {n}"


def kundmachung(organ: str) -> tuple[str, int, int] | None:
    """`BGBl. II Nr. 18/2000` → ('II', 18, 2000); `BGBl. Nr. 211/1995` → ('', 211, 1995); sonst None."""
    m = re.fullmatch(r"BGBl\. (I{1,3} )?Nr\. (\d+)/(\d{4})", organ.strip())
    if not m:
        return None
    return ((m.group(1) or "").strip(), int(m.group(2)), int(m.group(3)))


def doc_felder(d: dict) -> dict:
    """Die für uns wichtigen Metadaten eines RIS-Dokuments (Bundesrecht konsolidiert)."""
    a, k = ris.meta(d)
    return {
        "nor": d["Data"]["Metadaten"]["Technisch"]["ID"],
        "bezeichnung": k.get("ArtikelParagraphAnlage", ""),
        "organ": k.get("Kundmachungsorgan", ""),
        "inkraft": k.get("Inkrafttretensdatum") or None,
        "ausser": k.get("Ausserkrafttretensdatum") or None,
        "kurztitel": a.get("Kurztitel", ""),
        "titel": a.get("Titel", ""),
        "gesetzesnummer": k.get("Gesetzesnummer", ""),
        "aenderung": (k.get("Aenderung") or "").strip() or None,
    }


# --- Gruppe 1: Genehmigung des Bundesrechnungsabschlusses -----------------------------------------------------------------

RA_TITEL = re.compile(r"^Genehmigung des Bundesrechnungsabschlusses für das Jahr ((?:19|20)\d{2})$")
RA_ART1 = re.compile(r"Dem vom Rechnungshof dem Nationalrat vorgelegten Bundesrechnungsabschlu(?:ß|ss) für das Jahr "
                     r"((?:19|20)\d{2}) wird die Genehmigung erteilt\.")


@dataclass
class Abschluss:
    jahr: int | None                 # Finanzjahr aus dem Wortlaut von Art. 1 (muss mit dem Kurztitel übereinstimmen)
    teil: str                        # "I" oder "" (BGBl. Nr. vor 1997)
    nr: int
    bgbl_jahr: int
    inkraft: str
    ausgabe: str | None              # Ausgabedatum des BGBl (BGBl authentisch, ab 2004)
    beschluss: str | None            # Beschluss des Nationalrats (BGBl authentisch, ab 2004)
    gesetzesnummer: str
    nor: str                         # Dokument Art. 1 (der Wortlaut der Genehmigung)
    nor_titel: str                   # Dokument § 0 (Titel mit Fundstelle)
    luecken: list[str] = field(default_factory=list)


def abschluss(q: Quelle, e: Eintrag, offen: list[str]) -> Abschluss:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    art1 = [d for d in docs if d["bezeichnung"] == "Art. 1"]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    if len(art1) != 1 or len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein Art. 1 und ein § 0, gefunden {len(art1)} und {len(kopf)}")
    a1, k0 = art1[0], kopf[0]
    jahr_titel = RA_TITEL.match(k0["kurztitel"])
    jahr_text = RA_ART1.search(q.text(a1["nor"]))
    jahr: int | None = None
    if jahr_titel and jahr_text and jahr_titel.group(1) == jahr_text.group(1):
        jahr = int(jahr_text.group(1))
    else:
        offen.append(f"{e.gesetzesnummer}: Finanzjahr nicht sicher (Kurztitel {k0['kurztitel']!r}, Art. 1 trifft "
                     f"{'nicht' if not jahr_text else 'anders'})")
    kd = kundmachung(a1["organ"])
    if kd is None or a1["inkraft"] is None or a1["organ"] != k0["organ"]:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {a1['organ']!r}")
    teil, nr, bjahr = kd
    ausgabe = beschluss = None
    if teil == "I" and bjahr >= 2004:
        b = q.bgbl_auth(str(nr), bjahr)
        if b is None:
            offen.append(f"{e.gesetzesnummer}: BGBl. I Nr. {nr}/{bjahr} nicht eindeutig im BGBl authentisch")
        else:
            ausgabe = b.get("Ausgabedatum") or None
            beschluss = b.get("DatumNationalrat") or None
            if ausgabe is None:
                offen.append(f"{e.gesetzesnummer}: kein Ausgabedatum")
            if beschluss is None:
                offen.append(f"{e.gesetzesnummer}: kein Datum des Nationalratsbeschlusses")
    else:
        offen.append(f"{e.gesetzesnummer}: Ausgabedatum und Beschlussdatum vor 2004 nicht im RIS-Datensatz (BGBl authentisch)")
    return Abschluss(jahr, teil, nr, bjahr, a1["inkraft"], ausgabe, beschluss, e.gesetzesnummer, a1["nor"], k0["nor"])


def rechnungsabschluesse_lean(q: Quelle, offen: list[str]) -> str:
    liste = [abschluss(q, e, offen) for e in eintraege("bundesrechnungsabschluesse")]
    liste.sort(key=lambda a: (a.jahr is None, a.jahr or 0, a.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Rechnungsabschluesse\n\nnamespace AustrianLawLean.Gruppen.Rechnungsabschluesse\n\n",
         f"/-- Alle {len(liste)} Genehmigungen des Bundesrechnungsabschlusses im RIS-Bestand der Gruppe `bundesrechnungsabschluesse`, "
         "nach Finanzjahr geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Abschluss := [\n"]
    for i, a in enumerate(liste):
        teil = {"I": "BglTeil.i", "": "BglTeil.alt"}[a.teil]
        z.append(f"  {{ jahr := {lean_option_nat(a.jahr)}, bgbl := ⟨{teil}, {a.nr}, {a.bgbl_jahr}⟩, "
                 f"inkraft := {lean_datum_pflicht(a.inkraft)},\n"
                 f"    ausgabe := {lean_datum(a.ausgabe)}, beschluss := {lean_datum(a.beschluss)},\n"
                 f"    gesetzesnummer := {lean_string(a.gesetzesnummer)}, nor := {lean_string(a.nor)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Rechnungsabschluesse\n")
    return "".join(z)


# --- Gruppe 2: Akademische Grade -------------------------------------------------------------------------------------

MONATE = {"Jänner": 1, "Januar": 1, "Februar": 2, "März": 3, "April": 4, "Mai": 5, "Juni": 6, "Juli": 7, "August": 8,
          "September": 9, "Oktober": 10, "November": 11, "Dezember": 12}
_MONATE_RE = "|".join(MONATE)

# Gesetze, die der Ingress einer Verordnung als Grundlage nennt: Schreibweise im Text → Kürzel. Was hier fehlt, trifft keine
# Grundlage; steht ein „§“ im Ingress, dem kein Gesetz hier zugeordnet werden kann, ist die Grundlage nicht gelesen (`none`).
GESETZ_NAMEN = [
    (r"Universitäts-Studiengesetz\s*[–-]\s*UniStG|UniStG", "UniStG"),
    (r"DUK-Gesetz", "DUK-G"),
    (r"Universitätsgesetz 2002(?:\s*[–-]\s*UG)?|\bUG\b", "UG"),
    (r"Fachhochschul-Studiengesetz(?:\s*[–-]\s*FHStG)?|FHStG", "FHStG"),
    (r"Hochschul-Qualitätssicherungsgesetz(?:\s*[–-]\s*HS-QSG)?|HS-QSG", "HS-QSG"),
    (r"Privathochschulgesetz|PrivHG", "PrivHG"),
]
_GESETZ_RE = re.compile("|".join(f"(?P<g{i}>{p})" for i, (p, _) in enumerate(GESETZ_NAMEN)))
_PARA_RE = re.compile(r"§§?\s*(?P<p>\d+[a-z]?)(?:\s*Abs\.?\s*(?P<a>\d+))?")
_BGBL_RE = re.compile(r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})")
_INGRESS_RE = re.compile(r"\b(?:Gemäß|Auf Grund|Aufgrund|Auf Grundlage|Nach)\b(?P<t>.*?)\bverordnet\b", re.S)
_FASSUNG_RE = re.compile(r"(?:zuletzt geändert durch das Bundesgesetz|in der Fassung des Bundesgesetzes|idF(?: des Bundesgesetzes)?)\s*"
                         r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})")


@dataclass
class Grundlage:
    gesetz: str                       # Kürzel (UniStG, DUK-G, UG, …)
    paragraph: str                    # „26“, „79a“
    absatz: int | None
    fassung: tuple[str, int, int] | None   # „zuletzt geändert durch BGBl. I Nr. 142/2000“ → ('I', 142, 2000)
    beleg: tuple[str, str | None, bool | None] = ("offen", None, None)
    # Beleg im RIS am Inkrafttretensdatum der Verordnung: ("fassung", NOR des Paragraphen, Absatz im Wortlaut vorhanden), ("keine", None, None)
    # (das RIS führt am Tag keine Fassung dieses Paragraphen) oder ("offen", None, None) (nicht abgefragt: Gesetz nicht in STAMMGESETZE)


def grundlagen_aus_ingress(text: str) -> list[Grundlage] | None:
    """Die Ermächtigungsnormen aus dem Ingress einer Verordnung („Gemäß § 26 Abs. 1 … UniStG, … und § 3 Abs. 4 … DUK-Gesetz …
    wird verordnet“). Die Paragraphen vor einem Gesetzesnamen gehören zu diesem Gesetz; die Fassung („zuletzt geändert durch
    BGBl. …“) steht hinter dem Namen. `None`, wenn kein Ingress gefunden wird oder ein „§“ keinem bekannten Gesetz
    zugeordnet werden kann."""
    m = _INGRESS_RE.search(text)
    if not m:
        return None
    ing = m.group("t")
    zeichen = [(x.start(), "§", (x.group("p"), int(x.group("a")) if x.group("a") else None)) for x in _PARA_RE.finditer(ing)]
    zeichen += [(x.start(), "G", (x.end(), GESETZ_NAMEN[int(x.lastgroup[1:])][1])) for x in _GESETZ_RE.finditer(ing)]
    zeichen.sort(key=lambda z: z[0])
    if not any(z[1] == "§" for z in zeichen):
        return None
    gruppen: list[tuple[int, str, list[tuple[str, int | None]]]] = []   # (Ende des Namens, Kürzel, Stellen)
    offen: list[tuple[str, int | None]] = []
    for _, art, wert in zeichen:
        if art == "§":
            offen.append(wert)
        elif offen:
            gruppen.append((wert[0], wert[1], offen))
            offen = []
    if offen:
        return None
    aus: list[Grundlage] = []
    for i, (ende, kuerzel, stellen) in enumerate(gruppen):
        bis = next((z[0] for z in zeichen if z[1] == "§" and z[0] > ende), len(ing))
        f = _FASSUNG_RE.search(ing, ende, bis)
        fas = (f.group(1) or "", int(f.group(2)), int(f.group(3))) if f else None
        aus += [Grundlage(kuerzel, p_, a_, fas) for p_, a_ in stellen]
    return aus


STAMMGESETZE = {"UniStG": "10010060", "DUK-G": "10009941"}   # Gesetzesnummern im RIS (Universitäts-Studiengesetz, DUK-Gesetz)


def beleg_zu(q: Quelle, g: Grundlage, datum: str) -> tuple[str, str | None, bool | None]:
    """Der Paragraph, den die Verordnung als Grundlage nennt, in der am `datum` (Inkrafttreten) geltenden Fassung des Stammgesetzes."""
    nr = STAMMGESETZE.get(g.gesetz)
    if nr is None:
        return ("offen", None, None)
    treffer = q.norm_fassung(nr, g.paragraph, datum)
    if not treffer:
        return ("keine", None, None)
    if len(treffer) > 1:
        return ("offen", None, None)
    absatz_da = None if g.absatz is None else bool(re.search(rf"\({g.absatz}\)", q.text(treffer[0]["nor"])))
    return ("fassung", treffer[0]["nor"], absatz_da)


_GRAD_RE = re.compile(r"akademische[rn]?\s+Grad\s*„(?P<g>[^“]+)“(?:\s*\((?P<z>[^)]+)\))?(?:,\s*abgekürzt\s*„(?P<k>[^“]+)“)?")
_LEHRGANG_RE = re.compile(r"Universitätslehrgang(?:es|s)?\s*„(?P<l>[^“]+)“")
_INKRAFT_RE = re.compile(r"tritt\s+mit\s+(?P<t>\d{1,2})\.\s*(?P<m>" + _MONATE_RE + r")\s+(?P<j>(?:19|20)\d{2})\s+in\s+Kraft")
_AUSSER_RE = re.compile(r"Verordnung[^.]*?BGBl\. II Nr\. (?P<n>\d+)/(?P<j>\d{4})[^.]*?tritt mit Ablauf des (?P<t>\d{1,2})\.\s*"
                        r"(?P<m>" + _MONATE_RE + r")\s+(?P<y>(?:19|20)\d{2})\s+außer Kraft")


def einrichtung_aus(text_para1: str, titel: str) -> str | None:
    """Die Einrichtung, die den Grad verleiht: aus dem Titel („… der Donau-Universität Krems“) oder dem § 1 („Die oder der
    Vorsitzende des Kollegiums der Donau-Universität Krems hat …“). Nur wenn beide Quellen, soweit sie eine Einrichtung nennen,
    dieselbe nennen."""
    kandidaten = set()
    for t in (text_para1, titel):
        for m in re.finditer(r"(Donau-Universität Krems|Universität für Weiterbildung Krems|Wirtschaftsuniversität Wien|"
                             r"Technische Universität (?:Wien|Graz)|Universität (?:Wien|Graz|Innsbruck|Salzburg|Linz|Klagenfurt)|"
                             r"Medizinische Universität (?:Wien|Graz|Innsbruck)|Montanuniversität Leoben|"
                             r"Universität für Bodenkultur Wien|Veterinärmedizinische Universität Wien|"
                             r"Universität für angewandte Kunst Wien|Universität für Musik und darstellende Kunst (?:Wien|Graz)|"
                             r"Akademie der bildenden Künste Wien|Universität Mozarteum Salzburg|Kunstuniversität Linz|"
                             r"Universität für künstlerische und industrielle Gestaltung Linz)", t):
            kandidaten.add(m.group(1))
    return next(iter(kandidaten)) if len(kandidaten) == 1 else None


@dataclass
class Verordnung:
    bgbl_nr: int
    bgbl_jahr: int
    inkraft: str                       # Inkrafttretensdatum laut RIS (Metadaten von § 0)
    inkraft_text: str | None           # Datum aus dem Wortlaut „tritt mit … in Kraft“
    ausser: str | None                 # Außerkrafttretensdatum laut RIS (keines: am Stichtag in Kraft)
    einrichtung: str | None
    lehrgang: str | None
    grad: str | None
    abkuerzung: str | None
    grundlagen: list[Grundlage] | None
    umfang: tuple[int, str] | None     # Umfang laut § 1 (Zahl, Einheit), falls der Wortlaut ihn nennt
    ersetzt: list[tuple[int, int, str]]  # BGBl. II Nr/Jahr der außer Kraft gesetzten Verordnung und letzter Tag ihrer Geltung (ISO)
    gesetzesnummer: str
    nor: str                           # § 0 (Titel und Ingress)
    nor_grad: str | None               # § 1 (Verleihung)


_UMFANG_RE = re.compile(r"(?P<n>\d+)\s*(?P<e>Semesterstunden|ECTS(?:-Anrechnungspunkte)?|Semester)\b")


def grad_art(grad: str | None, abk: str | None) -> str:
    """Die Art des Grads für die Prüfung (Lean: `GradArt`): `mas_mit_zusatz` („Master of Advanced Studies (Zusatz)“, abgekürzt „MAS“),
    `mas_ohne_zusatz` (der Wortlaut ohne Klammerzusatz oder ohne die Abkürzung „MAS“), `mastergrad` (sonst ein Grad „Master of …“ /
    „Master in …“), `anderer`, `unbekannt` (Grad nicht gelesen)."""
    if grad is None:
        return "unbekannt"
    if re.fullmatch(r"Master of Advanced Studies \([^()]+\)?", grad):   # die schließende Klammer fehlt im Wortlaut von BGBl. II Nr. 186/2003
        return "mas_mit_zusatz" if abk == "MAS" else "mas_ohne_zusatz"
    if grad.startswith("Master of Advanced Studies"):
        return "mas_ohne_zusatz"
    if re.match(r"Master (?:of|in) ", grad):
        return "mastergrad"
    return "anderer"


def _iso(t: int, m: str, j: int) -> str:
    return f"{j:04d}-{MONATE[m]:02d}-{t:02d}"


def verordnung(q: Quelle, e: Eintrag, offen: list[str]) -> Verordnung:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    p1 = [d for d in docs if d["bezeichnung"] == "§ 1"]
    if len(kopf) != 1 or len(p1) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0 und ein § 1")
    k0, a1 = kopf[0], p1[0]
    kd = kundmachung(k0["organ"])
    if kd is None or kd[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
    t0, t1 = q.text(k0["nor"]), q.text(a1["nor"])
    absatz1 = t1[t1.find("§ 1.") + 4:] if "§ 1." in t1 else t1
    nr = e.gesetzesnummer

    grundlagen = grundlagen_aus_ingress(t0)
    if grundlagen is None:
        offen.append(f"{nr}: Rechtsgrundlage nicht gelesen (Ingress)")
    for gl in grundlagen or []:
        gl.beleg = beleg_zu(q, gl, k0["inkraft"])
        if gl.beleg[0] == "offen":
            offen.append(f"{nr}: {gl.gesetz} § {gl.paragraph} am {k0['inkraft']} nicht im RIS belegt")
    g = _GRAD_RE.search(absatz1)
    grad = abk = None
    if g:
        grad = g.group("g") + (f" ({g.group('z')})" if g.group("z") else "")   # „Master of Science“ (Traditional Chinese Medicine)
        abk = g.group("k")
    if grad is None:
        offen.append(f"{nr}: akademischer Grad nicht gelesen (§ 1)")
    elif abk is None:
        offen.append(f"{nr}: Abkürzung des Grads nicht gelesen")
    lg = _LEHRGANG_RE.search(absatz1)
    lehrgang = lg.group("l") if lg else None
    if lehrgang is None:
        offen.append(f"{nr}: Lehrgang nicht gelesen (§ 1)")
    einr = einrichtung_aus(absatz1, k0["titel"] or k0["kurztitel"])
    if einr is None:
        offen.append(f"{nr}: Einrichtung nicht eindeutig gelesen")

    inkraft_text: str | None = None
    ersetzt: list[tuple[int, int, str]] = []
    mehrdeutig = False
    for d in docs:
        if d["bezeichnung"] in ("§ 0", "§ 1"):
            continue
        t = q.text(d["nor"])
        for m in _INKRAFT_RE.finditer(t):
            iso = _iso(int(m.group("t")), m.group("m"), int(m.group("j")))
            mehrdeutig = mehrdeutig or (inkraft_text not in (None, iso))
            inkraft_text = iso
        for m in _AUSSER_RE.finditer(t):
            ersetzt.append((int(m.group("n")), int(m.group("j")), _iso(int(m.group("t")), m.group("m"), int(m.group("y")))))
    if mehrdeutig:
        inkraft_text = None
    if inkraft_text is None:
        offen.append(f"{nr}: Inkrafttreten im Wortlaut nicht (eindeutig) gelesen")
    um = _UMFANG_RE.search(absatz1)
    umfang = (int(um.group("n")), um.group("e")) if um else None
    return Verordnung(kd[1], kd[2], k0["inkraft"], inkraft_text, k0["ausser"], einr, lehrgang, grad, abk, grundlagen, umfang,
                      sorted(set(ersetzt)), nr, k0["nor"], a1["nor"])


def lean_gradart(a: str) -> str:
    return {"mas_mit_zusatz": "masMitZusatz", "mas_ohne_zusatz": "masOhneZusatz", "mastergrad": "mastergrad",
            "anderer": "anderer", "unbekannt": "unbekannt"}[a]


def lean_umfang(u: tuple[int, str] | None) -> str:
    return "none" if u is None else f"some ⟨{u[0]}, Einheit.{ {'Semesterstunden': 'semesterstunden', 'Semester': 'semester'}.get(u[1], 'ects') }⟩"


def lean_grundlage(g: Grundlage) -> str:
    fas = "none" if g.fassung is None else f"some ⟨{ {'I': 'BglTeil.i', 'II': 'BglTeil.ii', '': 'BglTeil.alt'}[g.fassung[0]] }, {g.fassung[1]}, {g.fassung[2]}⟩"
    art, nor, absatz_da = g.beleg
    beleg = {"fassung": f"Beleg.fassung {lean_string(nor or '')} {lean_option_bool(absatz_da)}", "keine": "Beleg.keine",
             "offen": "Beleg.offen"}[art]
    return f"⟨{lean_string(g.gesetz)}, {lean_string(g.paragraph)}, {lean_option_nat(g.absatz)}, {fas}, {beleg}⟩"


def grade_lean(q: Quelle, offen: list[str]) -> str:
    liste = [verordnung(q, e, offen) for e in eintraege("akademische-grade")]
    liste.sort(key=lambda v: (v.bgbl_jahr, v.bgbl_nr))
    z = [KOPF, "import AustrianLawLean.Gruppen.AkademischeGrade\n\nnamespace AustrianLawLean.Gruppen.AkademischeGrade\n\n",
         f"/-- Alle {len(liste)} Verordnungen „Akademischer Grad …“ der Gruppe `akademische-grade` im RIS-Bestand (Bundesrecht konsolidiert, "
         "Fassung vom 16. 12. 2026), nach Fundstelle geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, v in enumerate(liste):
        gl = "none" if v.grundlagen is None else "some [" + ", ".join(lean_grundlage(x) for x in v.grundlagen) + "]"
        er = "[" + ", ".join(f"⟨⟨BglTeil.ii, {n}, {j}⟩, {lean_datum_pflicht(d)}⟩" for n, j, d in v.ersetzt) + "]"
        z.append(f"  {{ bgbl := ⟨BglTeil.ii, {v.bgbl_nr}, {v.bgbl_jahr}⟩, inkraft := {lean_datum_pflicht(v.inkraft)},\n"
                 f"    inkraftText := {lean_datum(v.inkraft_text)}, ausser := {lean_datum(v.ausser)},\n"
                 f"    einrichtung := {lean_option_string(v.einrichtung)}, lehrgang := {lean_option_string(v.lehrgang)},\n"
                 f"    grad := {lean_option_string(v.grad)}, abkuerzung := {lean_option_string(v.abkuerzung)}, "
                 f"gradArt := GradArt.{lean_gradart(grad_art(v.grad, v.abkuerzung))},\n"
                 f"    umfang := {lean_umfang(v.umfang)},\n"
                 f"    grundlagen := {gl},\n"
                 f"    ersetzt := {er},\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"norGrad := {lean_option_string(v.nor_grad)} }}{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.AkademischeGrade\n")
    return "".join(z)


# --- Gruppe 3: Hundertsätze der Kaufkraftausgleichszulagen ----------------------------------------------------------------

KK_ART1 = re.compile(r"für den Monat (?P<m>" + _MONATE_RE + r") (?P<j>(?:19|20)\d{2})\s+(?:jeweils\s+)?wie folgt festgesetzt\s*:")
KK_TITEL = re.compile(r"[–-]\s*(?P<m>" + _MONATE_RE + r") (?P<j>(?:19|20)\d{2})$")
KK_NACHSPANN = re.compile(r"\s+\d{2}\.\d{2}\.\d{4}\s+\d{8}\s+NOR\d+\s*$")   # „06.11.2026 20013327 NOR40281710“ hinter der Tabelle
KK_GRUNDLAGE = re.compile(r"(?:Auf Grund|Aufgrund|Gemäß)\s+des\s+§\s*(?P<p>\d+[a-z]?)\s+Abs\.\s*(?P<a>\d+(?:\s*(?:,|und)\s*\d+)*)"
                          r"\s+des\s+Gehaltsgesetzes\s+1956")
KK_STRICHE = "–-—"


def kaufkraft_monat(text: str) -> tuple[int, int] | None:
    """Der Monat, für den eine Tabelle die Hundertsätze festsetzt, aus dem Wortlaut („für den Monat November 2026 wie folgt
    festgesetzt“)."""
    a = KK_ART1.search(text)
    return (int(a.group("j")), MONATE[a.group("m")]) if a else None


def kaufkraft_titel_monat(kurztitel: str) -> tuple[int, int] | None:
    """Der Monat am Ende des Kurztitels („… des Bundes – November 2026“)."""
    t = KK_TITEL.search(kurztitel.strip())
    return (int(t.group("j")), MONATE[t.group("m")]) if t else None


def kaufkraft_tabelle(art1: str) -> list[tuple[str, int | str]] | None:
    """Die Tabelle „Dienstort, Hundertsatz“ aus Art. 1: je Dienstort eine Zahl (der Hundertsatz), `"strich"` (im Wortlaut steht ein
    Strich) oder `"ohne"` (im Wortlaut steht gar kein Wert). Gelesen wird Wort für Wort: Namen sind alle Wörter ohne Ziffer, ein
    Wert ist eine Zahl oder ein Strich allein; Punktreihen („……“) trennen nur. `None`, wenn es keine Tabelle gibt (das RIS führt
    sie bei manchen Verordnungen als Bild), ein Wert ohne Namen vor ihm steht oder ein Name eine Ziffer enthält (dann ist die
    Tabelle nicht sicher gelesen)."""
    m = KK_ART1.search(art1)
    if not m:
        return None
    teile = re.sub(r"\.{2,}", " ", KK_NACHSPANN.sub("", art1[m.end():])).split()
    zeilen: list[tuple[str, int | str]] = []
    name: list[str] = []
    for t in teile:
        if t.isdigit() or t in KK_STRICHE:
            if not name:
                return None
            zeilen.append((" ".join(name), int(t) if t.isdigit() else "strich"))
            name = []
        else:
            if any(c.isdigit() for c in t):
                return None
            name.append(t)
    if name:
        zeilen.append((" ".join(name), "ohne"))
    return zeilen or None


def kaufkraft_verschmolzen(tabellen: list[list[tuple[str, int | str]] | None]) -> list[list[str]]:
    """Je Tabelle die Namen, die wohl zwei Dienstorte verschmelzen (nie raten: solche Tabellen gelten als nicht sicher gelesen).

    `kaufkraft_tabelle` liest Wort für Wort: ein Name ohne Wert (oder eine Unterschrift vor der Tabelle) hängt am nächsten Namen
    („Plassnik Abidjan 25“, „London Rio de Janeiro 5“). Das sieht man erst im Vergleich aller Tabellen: Ein Name, der in genau einer Tabelle
    steht und sich an einer Wortgrenze so teilen lässt, dass ein Teil als eigener Name in mindestens zwei Tabellen vorkommt, gilt als
    verschmolzen. Echte Einmal-Orte („Confingnon“, „Mezőberény“) haben keinen solchen Teil und bleiben. Ein Name, der in zwei oder mehr
    Tabellen steht (auch ein Tippfehler wie „Ammam“), wird nie beanstandet. `None`-Tabellen zählen nicht."""
    je_name: dict[str, int] = {}
    for t in tabellen:
        for n in {o for o, _ in (t or [])}:
            je_name[n] = je_name.get(n, 0) + 1
    aus: list[list[str]] = []
    for t in tabellen:
        verdaechtig = []
        for n in dict.fromkeys(o for o, _ in (t or [])):
            w = n.split(" ")
            if je_name[n] == 1 and any(je_name.get(" ".join(w[:i]), 0) >= 2 or je_name.get(" ".join(w[i:]), 0) >= 2
                                       for i in range(1, len(w))):
                verdaechtig.append(n)
        aus.append(verdaechtig)
    return aus


def kaufkraft_namen_pruefen(liste: list["Kaufkraft"], offen: list[str]) -> None:
    """Setzt jede Tabelle (auch Nachträge), die einen verschmolzenen Namen hat (`kaufkraft_verschmolzen`), auf `None` und meldet sie."""
    tabs = [(k, None) for k in liste] + [(k, n) for k in liste for n in k.nachtraege]
    for (k, n), namen in zip(tabs, kaufkraft_verschmolzen([(k if n is None else n).zeilen for k, n in tabs])):
        if not namen:
            continue
        if n is None:
            k.zeilen = None
        else:
            n.zeilen = None
        was = "Tabelle" if n is None else f"Nachtrag für {n.monat}"
        offen.append(f"{k.gesetzesnummer}: {was} nicht sicher gelesen, Name verschmilzt wohl zwei Dienstorte: " + ", ".join(namen))


def kaufkraft_grundlage(kopf: str) -> tuple[str, list[int]] | None:
    """Die Ermächtigung aus dem Ingress („Auf Grund des § 21b Abs. 2 und 3 des Gehaltsgesetzes 1956 …“)."""
    m = KK_GRUNDLAGE.search(kopf)
    if not m:
        return None
    return (m.group("p"), [int(x) for x in re.findall(r"\d+", m.group("a"))])


@dataclass
class Nachtrag:
    """Eine weitere Tabelle derselben Verordnung (ein zweiter Paragraph „… für den Monat Juli 2020 …“, meist für einen früheren Monat)."""
    monat: tuple[int, int] | None
    zeilen: list[tuple[str, int | str]] | None
    nor: str


@dataclass
class Kaufkraft:
    monat: tuple[int, int] | None       # Geltungsmonat (Jahr, Monat) der ersten Tabelle, aus dem Wortlaut
    titel_monat: tuple[int, int] | None  # Monat am Ende des Kurztitels
    teil: str                           # BGBl. II
    nr: int
    bgbl_jahr: int
    ausgabe: str | None                 # Ausgabedatum des BGBl (BGBl authentisch)
    inkraft: str
    zeilen: list[tuple[str, int | str]] | None
    grundlage: tuple[str, list[int]] | None
    nachtraege: list[Nachtrag]
    gesetzesnummer: str
    nor: str                            # erste Tabelle (Art. 1, § 1 oder Anl. 1)
    nor_kopf: str                       # § 0 (Titel und Ingress)


def kaufkraft(q: Quelle, e: Eintrag, offen: list[str]) -> Kaufkraft:
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    nr = e.gesetzesnummer
    kd = kundmachung(k0["organ"])
    if kd is None or kd[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{nr}: Fundstelle oder Inkrafttreten nicht lesbar: {k0['organ']!r}")
    # Tabellen: jedes Dokument außer § 0, dessen Text „für den Monat … wie folgt festgesetzt:“ enthält (Art. 1, § 1 und § 2 oder Anl. 1)
    teile = [(d, q.text(d["nor"])) for d in docs if d["bezeichnung"] != "§ 0"]
    teile = [(d, t) for d, t in teile if KK_ART1.search(t)]
    if not teile:
        raise ValueError(f"{nr}: keine Tabelle mit „für den Monat … festgesetzt“ gefunden")
    if any(d["organ"] != k0["organ"] or d["inkraft"] != k0["inkraft"] for d, _ in teile):
        raise ValueError(f"{nr}: Fundstelle oder Inkrafttreten der Teile weicht von § 0 ab")
    (a1, t1), weitere = teile[0], teile[1:]
    t0 = q.text(k0["nor"])
    monat, titel_monat = kaufkraft_monat(t1), kaufkraft_titel_monat(k0["kurztitel"])
    if monat is None:
        offen.append(f"{nr}: Geltungsmonat nicht gelesen")
    if titel_monat is None or titel_monat != monat:
        offen.append(f"{nr}: Monat im Kurztitel ({titel_monat}) weicht vom Wortlaut ({monat}) ab")
    zeilen = kaufkraft_tabelle(t1)
    if zeilen is None:
        offen.append(f"{nr}: Tabelle nicht gelesen (im RIS-Text nicht oder nicht sicher lesbar, etwa als Bild)")
    elif any(w == "ohne" for _, w in zeilen):
        offen.append(f"{nr}: Dienstort ohne Wert im Text: " + ", ".join(o for o, w in zeilen if w == "ohne"))
    nachtraege = [Nachtrag(kaufkraft_monat(t), kaufkraft_tabelle(t), d["nor"]) for d, t in weitere]
    if nachtraege:
        offen.append(f"{nr}: {len(nachtraege)} weitere Tabelle(n) für " + ", ".join(str(n.monat) for n in nachtraege))
    grundlage = kaufkraft_grundlage(t0)
    if grundlage is None:
        offen.append(f"{nr}: Rechtsgrundlage im Ingress nicht gelesen")
    b = q.bgbl_auth(str(kd[1]), kd[2], "II")
    ausgabe = (b.get("Ausgabedatum") or None) if b else None
    if ausgabe is None:
        offen.append(f"{nr}: Ausgabedatum des BGBl. II Nr. {kd[1]}/{kd[2]} nicht im BGBl authentisch")
    return Kaufkraft(monat, titel_monat, kd[0], kd[1], kd[2], ausgabe, k0["inkraft"], zeilen, grundlage, nachtraege, nr, a1["nor"], k0["nor"])


def lean_kaufkraft_satz(w: int | str) -> str:
    return f"Satz.prozent {w}" if isinstance(w, int) else {"strich": "Satz.strich", "ohne": "Satz.ohneWert"}[w]


def lean_monat(m: tuple[int, int] | None) -> str:
    return "none" if m is None else f"some ⟨{m[0]}, {m[1]}⟩"


def lean_zeilen(z: list[tuple[str, int | str]] | None, nummern: dict[str, int]) -> str:
    """Die Tabelle als Lean-Liste; der Dienstort steht als Nummer in `orteNamen` (so vergleicht der Kernel Dienstorte als Zahlen)."""
    return "none" if z is None else "some [" + ", ".join(f"⟨{nummern[o]}, {lean_kaufkraft_satz(w)}⟩" for o, w in z) + "]"


def kaufkraft_lean(q: Quelle, offen: list[str]) -> str:
    liste = [kaufkraft(q, e, offen) for e in eintraege("kaufkraftausgleichszulagen")]
    kaufkraft_namen_pruefen(liste, offen)
    liste.sort(key=lambda k: (k.monat is None, k.monat or (0, 0), k.bgbl_jahr, k.nr))
    namen = sorted({o for k in liste for o, _ in (k.zeilen or []) + [x for n in k.nachtraege for x in (n.zeilen or [])]})
    nummern = {o: i for i, o in enumerate(namen)}
    z = [KOPF, "import AustrianLawLean.Gruppen.Kaufkraftzulagen\n\nnamespace AustrianLawLean.Gruppen.Kaufkraftzulagen\n\n",
         f"/-- Die {len(namen)} Dienstorte, die in den Tabellen vorkommen, wie im RIS-Text geschrieben, alphabetisch (nach Unicode-Wert). "
         "`Zeile.ort` ist die Stelle in dieser Liste. -/\n"
         "def orteNamen : List String := [" + ", ".join(lean_string(o) for o in namen) + "]\n\n",
         "set_option maxRecDepth 100000 in\n",
         f"/-- Alle {len(liste)} Verordnungen „Festsetzung von Hundertsätzen für die Bemessung von Kaufkraftausgleichszulagen“ der Gruppe "
         "`kaufkraftausgleichszulagen` im RIS-Bestand (Bundesrecht konsolidiert, Fassung vom 16. 12. 2026), nach Geltungsmonat und "
         "Fundstelle geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, k in enumerate(liste):
        gl = "none" if k.grundlage is None else f"some ⟨{lean_string(k.grundlage[0])}, {k.grundlage[1]}⟩"
        nt = "[" + ", ".join(f"⟨{lean_monat(n.monat)}, {lean_zeilen(n.zeilen, nummern)}, {lean_string(n.nor)}⟩" for n in k.nachtraege) + "]"
        z.append(f"  {{ monat := {lean_monat(k.monat)}, titelMonat := {lean_monat(k.titel_monat)}, bgbl := ⟨BglTeil.ii, {k.nr}, {k.bgbl_jahr}⟩,\n"
                 f"    ausgabe := {lean_datum(k.ausgabe)}, inkraft := {lean_datum_pflicht(k.inkraft)},\n"
                 f"    grundlage := {gl},\n"
                 f"    zeilen := {lean_zeilen(k.zeilen, nummern)},\n"
                 f"    nachtraege := {nt},\n"
                 f"    gesetzesnummer := {lean_string(k.gesetzesnummer)}, nor := {lean_string(k.nor)}, norKopf := {lean_string(k.nor_kopf)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Kaufkraftzulagen\n")
    return "".join(z)


# --- Gruppe 4: Ausgabe von Scheidemünzen (Schilling) ----------------------------------------------------------------------

MONATE_ALT = {**MONATE, "Feber": 2}          # die Texte vor 1990 schreiben „Feber“
_MONATE_ALT_RE = "|".join(MONATE_ALT)
_DATUM_ALT = rf"(?P<t>\d{{1,2}})\.\s*(?P<m>{_MONATE_ALT_RE})\s+(?P<j>(?:19|20)\d{{2}})"
MUENZ_TITEL = re.compile(r"^Ausgabe von Scheidemünzen zu (?P<n>\d+)\s+(?P<e>Groschen|Schilling)\s*(?P<r>.*)$", re.S)
MUENZ_TITEL_NENNWERT = re.compile(r"Ausgabe von Scheidemünzen zu (?P<n>\d+)\s+(?P<e>Groschen|Schilling)")
MUENZ_VERORDNET = re.compile(rf"Verordnung des [A-Za-zäöü ]+? vom {_DATUM_ALT} über die Ausgabe")
MUENZ_AUSGABE_AB = re.compile(rf"(?:\b[Aa]b(?: dem)?|\bvom) {_DATUM_ALT}(?: an)?(?P<s>(?:„[^“]*“|[^.„]){{0,250}}?)(?:ausgegeben|auszugeben)")
MUENZ_ANLASS = re.compile(r"(?:Anläßlich|Aus Anlaß|Anlässlich|Aus Anlass)\s+(?P<a>.+?)\s+(?:werden|wird|sind)\b")
MUENZ_ANLASS_NACH = re.compile(r"(?:werden|wird)[^.]*?\bausgegeben\s+anläßlich\s+(?P<a>.+?)\.\s*$")
_DEZ = r"\d+(?:[’'‘,]\d+)?"                  # „1'8“, „1‘5“, „15,36“, „8“
MUENZ_ZAHL = r"(?P<z>\d+(?:[’'‘´`,.]\d+)?)"
MUENZ_BILD_VERWEIS = re.compile(r"sind die Abbildung[^.]{0,60}maßgebend|ergibt sich aus der Anlage")
_METALLE = {"Silber": "silber", "Kupfer": "kupfer", "Nickel": "nickel", "Aluminium": "aluminium", "Zink": "zink",
            "Magnesium": "magnesium"}


def dezimal(z: str) -> tuple[int, int]:
    """„15,36“, „1'8“, „8“ → (Ganzzahl, Nachkomma-Stellen) als Bruch: Zähler und 10-er-Potenz: ('15,36') → (1536, 2)."""
    teile = re.split(r"[’'‘´`,.]", z)
    if len(teile) == 1:
        return (int(teile[0]), 0)
    return (int(teile[0] + teile[1]), len(teile[1]))


def milli(z: str, einheit_faktor: int) -> int | None:
    """Eine Dezimalzahl mal `einheit_faktor` als ganze Zahl; `None`, wenn das Ergebnis nicht ganz ist (nie runden)."""
    zaehler, stellen = dezimal(z)
    prod = zaehler * einheit_faktor
    return prod // 10 ** stellen if prod % 10 ** stellen == 0 else None


def muenze_nennwert(kurztitel: str) -> tuple[int, str | None, bool] | None:
    """(Nennwert in Groschen, Bezeichnung im Kurztitel, mit Einziehung) aus „Ausgabe von Scheidemünzen zu 25 Schilling …“."""
    m = MUENZ_TITEL.match(kurztitel.strip())
    if not m:
        return None
    n = int(m.group("n")) * (100 if m.group("e") == "Schilling" else 1)
    rest = re.sub(r"\s+", " ", m.group("r")).strip()
    bez = rest if rest and not rest.startswith("aus ") else None
    return (n, bez, "Einziehung" in rest)


def muenze_nennwert_im_titel(titel: str) -> int | None:
    m = MUENZ_TITEL_NENNWERT.search(titel)
    return int(m.group("n")) * (100 if m.group("e") == "Schilling" else 1) if m else None


def _iso_alt(m: re.Match) -> str:
    return f"{int(m.group('j')):04d}-{MONATE_ALT[m.group('m')]:02d}-{int(m.group('t')):02d}"


def muenze_verordnet(titel: str) -> str | None:
    """Das Datum der Verordnung aus dem Titel („Verordnung des Bundesministers für Finanzen vom 8. Juni 1971 über die Ausgabe …“)."""
    m = MUENZ_VERORDNET.search(titel)
    return _iso_alt(m) if m else None


def muenze_ausgabe_ab(text: str) -> str | None:
    """Der Tag, ab dem die Münzen ausgegeben werden („werden ab dem 30. Juni 1971 Scheidemünzen … ausgegeben“, „vom 5. April 1948 an …
    ausgegeben“). `None`, wenn kein oder mehr als ein verschiedener Tag so steht."""
    tage = {_iso_alt(m) for m in MUENZ_AUSGABE_AB.finditer(text)}
    return next(iter(tage)) if len(tage) == 1 else None


def muenze_anlass(para1: str) -> str | None:
    """Der Anlass aus § 1 („Anläßlich des 80. Geburtstages … werden ab dem … ausgegeben“), wörtlich; `None`, wo § 1 keinen Anlass so nennt."""
    t = re.sub(r"\s+", " ", para1)
    m = MUENZ_ANLASS.search(t)
    if m:
        return m.group("a").strip(" ,")
    m = MUENZ_ANLASS_NACH.search(t)
    return m.group("a").strip(" ,") if m else None


def muenze_legierung(text: str) -> tuple[list[str], list[tuple[str, int]] | None] | None:
    """(Metalle, Anteile) des Münzwerkstoffs. Die Anteile stehen in Tausendteilen und nur, wo der Wortlaut alle Bestandteile mit Zahlen
    nennt („Legierung von 640 Tausendteilen Silber und 360 Tausendteilen Kupfer“, „75 v. H. Kupfer und 25 v. H. Nickel“) und keinen Kern
    aus einem anderen Werkstoff („mit einem Reinnickelkern“, dann `None`: die Anteile ergäben zwar 1000, der Kern fehlt in ihnen); „aus Zink
    geprägt“ nennt nur das Metall. `None`, wenn nichts davon sicher gelesen ist oder ein Metall nicht bekannt ist."""
    t = re.sub(r"\s+", " ", text)
    namen = "|".join(_METALLE)
    m = re.search(rf"Legierung von (?P<l>(?:\d+ Tausendteilen (?:{namen})(?:,| und)? ?)+)", t)
    if m:
        teile = re.findall(rf"(\d+) Tausendteilen ({namen})", m.group("l"))
        if re.match(r"\s*mit einem [\wäöüß-]*kern\b", t[m.end():], re.I):    # „… mit einem Reinnickelkern“: der Kern ist nicht modelliert
            return ([_METALLE[n] for _, n in teile], None)
        return ([_METALLE[n] for _, n in teile], [(_METALLE[n], int(z)) for z, n in teile])
    m = re.search(rf"Legierung von (?P<l>(?:\d+ v\. ?H\. (?:{namen})(?:,| und)? ?)+)", t)
    if m:
        teile = re.findall(rf"(\d+) v\. ?H\. ({namen})", m.group("l"))
        return ([_METALLE[n] for _, n in teile], [(_METALLE[n], 10 * int(z)) for z, n in teile])
    m = re.search(rf"\baus (?P<n>{namen})(?: mit einem (?P<b>{namen})gehalt von \d+(?:[’'‘´`,.]\d+)? v\. ?H\.)? geprägt", t)
    if m:
        return ([_METALLE[m.group("n")]] + ([_METALLE[m.group("b")]] if m.group("b") else []), None)
    return None


def muenze_masse(text: str) -> dict[str, int | None]:
    """Gewicht (Rauh- oder Stückgewicht) und Feingewicht in Milligramm, Durchmesser in Zehntelmillimetern; `None`, wo kein Wert oder
    mehr als ein verschiedener Wert steht oder die Dezimalzahl nicht in der Einheit ganz ist."""
    t = re.sub(r"\s+", " ", text)

    def einer(muster: str, faktor: int) -> int | None:
        werte = {milli(m.group("z"), faktor) for m in re.finditer(muster, t)}
        return next(iter(werte)) if len(werte) == 1 else None
    z = r"(?P<z>\d+(?:[’'‘´`,.]\d+)?)"
    return {
        "gewicht": einer(rf"(?:Stückgewicht|Rauh(?:g)?ewicht)(?: von)? {z} ?g\b", 1000),
        "feingewicht": einer(rf"(?:Feingewicht|Feingehalt|enthalten somit) {z} ?g Feinsilber", 1000),
        "durchmesser": einer(rf"Durchmesser(?: der Münzen?)?(?: von| vom| hat)? {z} mm", 10),
    }


def muenze_annahme(text: str) -> tuple[int | None, int | None] | None:
    """Die Annahmegrenzen („zum Nennwert in Zahlung zu nehmen“): (bei den Kassen der Gebietskörperschaften, im Privatverkehr), je als
    Gesamtbetrag in Schilling oder `None` für „ohne Begrenzung“. `None` im Ganzen, wo der Wortlaut so nicht liest."""
    t = re.sub(r"\s+", " ", text)
    if re.search(r"Kassen[^.]*? und im Privatverkehr ohne Begrenzung zum Nennwert in Zahlung", t):
        return (None, None)
    m = re.search(r"Kassen[^.]*? bis zu einem Gesamtbetrag von (\d+) S, im Privatverkehr bis zu einem Gesamtbetrag von (\d+) S,? zum Nennwert in Zahlung", t)
    if m:
        return (int(m.group(1)), int(m.group(2)))
    k = re.search(r"Kassen[^.]*? bis zum Betrag von (\d+) S zu ihrem Nennwert in Zahlung", t)
    p = re.search(r"Im Privatverkehr[^.]*? bis zum Gesamtbetrag von (\d+) S zum Nennwert in Zahlung", t)
    if k and p:
        return (int(k.group(1)), int(p.group(1)))
    return None


# Ermächtigung im Ingress („Auf Grund des § 1 des Bundesgesetzes vom 25. Juli 1946, BGBl. Nr. 146, … verordnet“)
MUENZ_ERM = re.compile(r"(?:Auf Grund|Aufgrund)\s+(?:des|der)\s+(?P<s>.{0,500}?)\b(?:verordnet|werden|wird)\b", re.S)
_MUENZ_BGBL = re.compile(r"(?:vom \d{1,2}\. [A-Za-zäÄ]+ (?P<d>\d{4}),?\s*)?(?:B\. ?G\. ?Bl\.|BGBl\.|und)\s*Nr\.\s*(?P<n>\d+)(?:/(?P<j>\d{4}))?")


@dataclass
class Ermaechtigung:
    stamm: tuple[int, int]                  # Nummer und Jahr des BGBl des Stammgesetzes
    paragraphen: list[int]
    fassungen: list[tuple[int, int]]        # „in der Fassung …“ (Nummer, Jahr)


def muenze_ermaechtigung(text: str) -> Ermaechtigung | None:
    """Das Stammgesetz, die Paragraphen und die Fassungen der Ermächtigung aus dem Ingress; `None`, wo er so nicht liest."""
    t = re.sub(r"\s+", " ", text)
    m = MUENZ_ERM.search(t)
    if not m:
        return None
    s = m.group("s")
    kopf, _, schwanz = re.split(r"(in der Fassung|zuletzt geändert)", s, maxsplit=1) if re.search(r"in der Fassung|zuletzt geändert", s) else (s, "", "")
    pm = re.match(r"§§? ?(\d+)(?: und (\d+))?", kopf)
    bm = _MUENZ_BGBL.search(kopf)
    if not pm or not bm:
        return None
    jahr = bm.group("j") or bm.group("d") or (re.findall(r"\b(19\d\d)\b", kopf[:bm.start()]) or [None])[-1]
    if jahr is None:
        return None
    fass = []
    for fm in _MUENZ_BGBL.finditer(schwanz):
        j = fm.group("j") or fm.group("d")
        if j is None:
            return None
        fass.append((int(fm.group("n")), int(j)))
    return Ermaechtigung((int(bm.group("n")), int(jahr)), [int(x) for x in pm.groups() if x], fass)


def muenze_abbildungen(docs: list[dict]) -> list[str]:
    """Die Dokumentnummern der Dokumente des Gesetzes, die ein eingebettetes Bild tragen (`EmbeddedAttachment` mit Endung `.png`)."""
    aus = []
    for d in docs:
        cr = (d["Data"].get("Dokumentliste") or {}).get("ContentReference") or []
        for c in (cr if isinstance(cr, list) else [cr]):
            if c.get("ContentType") == "EmbeddedAttachment" and re.search(r"\.(?:png|jpe?g|gif)$", c.get("Name", ""), re.I):
                aus.append(doc_felder(d)["nor"])
    return aus


MUENZ_AUSGEGEBEN = re.compile(r"Ausgegeben\s*a\s*m\s+(\d{1,2})\.\s*([A-Za-zäÄ]+)\s+(\d{4})")


def _verordnung_im_stueck(text: str, verordnet: str) -> bool:
    """Das Datum der Verordnung („vom 8. Juni 1971“, die Texte vor 1990 schreiben „Feber“) steht im Text des Stücks."""
    j, m, t = (int(x) for x in verordnet.split("-"))
    namen = "|".join(re.escape(n) for n, nr in MONATE_ALT.items() if nr == m)
    return re.search(rf"vom\s+{t}\.\s*(?:{namen})\s+{j}\b", re.sub(r"\s+", " ", text)) is not None


def bgbl_alt_ausgabe(text: str, nr: int, nennwert: int, verordnet: str | None = None, nur_nummer: bool = False) -> str | None:
    """Der Tag der Ausgabe des Stücks (Seite 1: „Ausgegeben am 8. August 1974“), nur wenn das Inhaltsverzeichnis der Seite die Verordnung
    über die Ausgabe von Scheidemünzen mit diesem Nennwert führt, entweder mit der Nummer („4 7 1 . Verordnung: Ausgabe von
    Scheidemünzen zu …“, die Ziffern stehen in der Textebene oft mit Leerzeichen) oder (die zweispaltigen Verzeichnisse mischen Nummer und
    Titel) ohne sie, dann, wenn der Titel mit dem Nennwert in dem Verzeichnis steht und das Datum der Verordnung (`verordnet`) im Text des
    Stücks vorkommt (sonst könnte es eine andere Verordnung gleichen Nennwerts sein; Review K3-2). `nur_nummer`: nur der Treffer mit Nummer
    zählt (für ein Nachbarstück)."""
    kopf = text[:3000]
    m = MUENZ_AUSGEGEBEN.search(kopf)
    if not m or m.group(2) not in MONATE_ALT:
        return None
    zahl, einheit = (nennwert // 100, "Schilling") if nennwert % 100 == 0 else (nennwert, "Groschen")
    titel = rf"Ausgabe von Scheidemünzen zu {zahl} {einheit}\b"
    ziffern = r" ?".join(str(nr))
    mit_nummer = re.search(rf"(?<!\d) ?{ziffern} ?\.\s*Verordnung:\s*{titel}", kopf) is not None
    if not mit_nummer:
        if nur_nummer or not re.search(titel, kopf) or verordnet is None or not _verordnung_im_stueck(text, verordnet):
            return None
    return f"{int(m.group(3)):04d}-{MONATE_ALT[m.group(2)]:02d}-{int(m.group(1)):02d}"


def muenze_ausgabe_des_stuecks(q: Quelle, nr: int, jahr: int, nennwert: int, verordnet: str | None) -> str | None:
    """Der Tag der Ausgabe des Stücks der Verordnung: aus dem Stück unter der Nummer; trägt das PDF unter der Nummer ein anderes Stück (BGBl.
    Nr. 234/1973), aus einem der Nachbarstücke (Nummer ±3 im selben Jahr), dessen Verzeichnis die Verordnung mit Nummer und Titel führt. Ein
    Nachbarstück, das nicht im Zwischenspeicher liegt, gilt als nicht gefunden (ohne `--holen` wird nichts abgerufen)."""
    tag = bgbl_alt_ausgabe(q.bgbl_alt(nr, jahr), nr, nennwert, verordnet)
    if tag is not None:
        return tag
    for abstand in (1, -1, 2, -2, 3, -3):
        n = nr + abstand
        if n < 1:
            continue
        try:
            text = q.bgbl_alt(n, jahr)
        except (NichtImSpeicher, ValueError):
            continue
        tag = bgbl_alt_ausgabe(text, nr, nennwert, nur_nummer=True)
        if tag is not None:
            return tag
    return None


@dataclass
class Muenze:
    gesetzesnummer: str
    nor: str                                  # § 0 (Titel mit Fundstelle)
    nr: int
    bgbl_jahr: int
    ausgabe_bgbl: str | None                  # Ausgabe des Stücks (BGBl authentisch, Seite 1)
    verordnet: str | None                     # „Verordnung … vom 8. Juni 1971“
    nennwert: int                             # in Groschen (Kurztitel)
    nennwert_titel: int | None                # in Groschen (Titel der Verordnung)
    bezeichnung: str | None
    anlass: str | None
    ausgabe_ab: str | None
    metalle: list[str] | None
    anteile: list[tuple[str, int]] | None
    gewicht: int | None                       # mg
    feingewicht: int | None                   # mg
    durchmesser: int | None                   # 0,1 mm
    annahme: tuple[int | None, int | None] | None
    ermaechtigung: Ermaechtigung | None
    inkraft: str
    abbildung: str | None


def muenze(q: Quelle, e: Eintrag, offen: list[str]) -> Muenze:
    docs = q.bestimmungen(e.gesetzesnummer)
    felder = [doc_felder(d) for d in docs]
    kopf = [f for f in felder if f["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    kd = kundmachung(k0["organ"].split(" zuletzt geändert")[0])
    if kd is None or kd[0] != "" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
    _, nr, jahr = kd
    kurz = lambda b: re.sub(r"^Zum Außerkrafttret\w+ vgl\. § 20 Scheidemünzengesetz 1988, BGBL?\. Nr\. \d+/1988\.? ?", "", b, flags=re.I)
    texte = [(f, kurz(q.text(f["nor"]))) for f in felder]
    alles = " ".join(t for _, t in texte)
    rest = " ".join(t for f, t in texte if f["nor"] != k0["nor"])
    para1 = next((t for f, t in texte if f["bezeichnung"] == "§ 1"), None)
    nw = muenze_nennwert(k0["kurztitel"])
    if nw is None:
        raise ValueError(f"{e.gesetzesnummer}: Kurztitel {k0['kurztitel']!r} nicht lesbar")
    leg = muenze_legierung(rest)
    masse = muenze_masse(rest)
    bilder = muenze_abbildungen(docs)
    erm = muenze_ermaechtigung(alles)
    ausgabe_bgbl = muenze_ausgabe_des_stuecks(q, nr, jahr, nw[0], muenze_verordnet(k0["titel"]))
    m = Muenze(
        e.gesetzesnummer, k0["nor"], nr, jahr, ausgabe_bgbl, muenze_verordnet(k0["titel"]), nw[0], muenze_nennwert_im_titel(k0["titel"]),
        nw[1], muenze_anlass(para1.split("§ 1.", 1)[-1]) if para1 else None, muenze_ausgabe_ab(alles),
        leg[0] if leg else None, leg[1] if leg else None, masse["gewicht"], masse["feingewicht"], masse["durchmesser"],
        muenze_annahme(rest), erm, k0["inkraft"], bilder[0] if len(bilder) == 1 else None)
    for feld, wert in (("Ausgabe des BGBl", m.ausgabe_bgbl), ("Verordnungsdatum", m.verordnet), ("Ausgabe ab", m.ausgabe_ab),
                       ("Münzwerkstoff", m.metalle), ("Gewicht", m.gewicht), ("Durchmesser", m.durchmesser), ("Ermächtigung", m.ermaechtigung)):
        if wert is None:
            offen.append(f"{e.gesetzesnummer} (BGBl. Nr. {nr}/{jahr}): {feld} nicht sicher gelesen")
    if len(bilder) != 1:
        offen.append(f"{e.gesetzesnummer} (BGBl. Nr. {nr}/{jahr}): {len(bilder)} eingebettete Bilder")
    return m


# Die Rechtsgrundlagen (Stücke des alten BGBl, authentisch im RIS): Ausgabetag und wörtliche Auszüge, einzeln in der Textebene gefunden
# (die zweispaltigen Seiten mischen die Spalten, darum stehen die Auszüge in Teilstücken; Leerraum zählt beim Vergleich nicht).
# Aus den Teilstücken der benannten Gruppen (`unedel`, `silber`, ...) leitet `muenz_reihen` die Nennwertreihen und Annahmegrenzen ab; die Reihen
# in `Scheidemuenzen.lean` (`rechtsstaende`) müssen damit übereinstimmen (`muenz_rechtsstaende_pruefen`, Review K3-3).


@dataclass
class MuenzBeleg:
    nr: int
    jahr: int
    ausgabe: str                              # Tag der Ausgabe des Stücks (JJJJ-MM-TT)
    aendert: tuple[int, int]                  # das Gesetz (Nummer, Jahr), das das Stück begründet oder ändert
    teile: list[str]                          # alle wörtlichen Teilstücke (so steht der Auszug in `belege`)
    unedel: list[str] | None = None           # Teilstücke mit der vollständigen Nennwertliste für unedle Metalle
    unedel_plus: list[str] | None = None      # Teilstücke, die einen Nennwert in Groschen zur Reihe hinzufügen
    silber: list[str] | None = None           # Teilstücke mit der vollständigen Nennwertliste für Silbermünzen
    kassen: list[str] | None = None           # Teilstücke: Annahme bei den Kassen (Gesamtbeträge je Stufe, „übrigen Werte ohne Begrenzung“)
    privat: list[str] | None = None           # Teilstücke: Annahme im Privatverkehr (Stufen und „höheren/übrigen Werte“)
    silber_annahme: list[str] | None = None   # Teilstücke: Silbermünzen „im Privatverkehr ohne Begrenzung“ zu nehmen


MUENZ_BELEGE: list[MuenzBeleg] = [
    MuenzBeleg(146, 1946, "1946-09-10", (146, 1946), [
        "Metallen (Nickel, Kupfer, Aluminium, Zink", "Legierungen solcher Metalle)",
        "Die Münzen können auf 1, 2, 5, 10,", "50 Groschen, 1, 2 und 5 Schilling lauten.",
        "Bei allen Kassen des Bundes und der", "1 bis 5 g bis zum Gesamtbetrag von 2 S,", "Scheidemünzen zu 10 g bis zum Gesamtbetrag",
        "von 20 S, Scheidemünzen zu 50 g und 1 S bis", "zum Gesamtbetrag von 50 S, die übrigen Werte", "ohne Begrenzung zum Nennwert in Zahlung zu",
        "Im Privatverkehr sind Scheidemünzen im", "Nennwert von 1 bis 5 g bis zum Gesamtbetrag",
        "von 1 S, Scheidemünzen zu 10 g bis zum Gesamtbetrag von 10 S, Scheidemünzen zu 50 g und 1 S",
        "bis zum Gesamtbetrag von 25 S, die höheren", "Werte bis zum Gesamtbetrag von 100 S zum"],
        unedel=["Die Münzen können auf 1, 2, 5, 10,", "50 Groschen, 1, 2 und 5 Schilling lauten."],
        kassen=["1 bis 5 g bis zum Gesamtbetrag von 2 S,", "Scheidemünzen zu 10 g bis zum Gesamtbetrag",
                "von 20 S, Scheidemünzen zu 50 g und 1 S bis", "zum Gesamtbetrag von 50 S, die übrigen Werte",
                "ohne Begrenzung zum Nennwert in Zahlung zu"],
        privat=["Nennwert von 1 bis 5 g bis zum Gesamtbetrag",
                "von 1 S, Scheidemünzen zu 10 g bis zum Gesamtbetrag von 10 S, Scheidemünzen zu 50 g und 1 S",
                "bis zum Gesamtbetrag von 25 S, die höheren", "Werte bis zum Gesamtbetrag von 100 S zum"]),
    MuenzBeleg(115, 1950, "1950-06-24", (146, 1946), [
        "des Scheidemünzengesetzes vom 25. Juli 1946, BGBl. Nr. 146, Münzen zu 20 Groschen auszuprägen und in den Verkehr zu setzen"],
        unedel_plus=["des Scheidemünzengesetzes vom 25. Juli 1946, BGBl. Nr. 146, Münzen zu 20 Groschen auszuprägen und in den Verkehr zu setzen"]),
    MuenzBeleg(64, 1953, "1953-06-26", (64, 1953), [
        "Metallen (Nickel, Kupfer, Aluminium, Zink", "Die Münzen können auf 1, 2, 5, 10, 20,", "50 Groschen, 1, 2 und 5 Schilling lauten",
        "1 bis 5 g bis zu einem Gesamtbetrag von 2 S,",
        "Scheidemünzen zu 10 und 20 g bis zu einem Gesamtbetrag von 20 S, Scheidemünzen zu 50 g",
        "und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung",
        "Privatverkehr sind Scheidemünzen im", "Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag von 1 S, Scheidemünzen zu 10 und 20 g",
        "bis zu einem Gesamtbetrag von 10 S, Scheide", "münzen zu 50 g und 1 S bis zu einem Gesamt",
        "betrag von 25 S, die höheren Werte bis zu einem", "Gesamtbetrag von 100 S zum Nennwert in"],
        unedel=["Die Münzen können auf 1, 2, 5, 10, 20,", "50 Groschen, 1, 2 und 5 Schilling lauten"],
        kassen=["1 bis 5 g bis zu einem Gesamtbetrag von 2 S,",
                "Scheidemünzen zu 10 und 20 g bis zu einem Gesamtbetrag von 20 S, Scheidemünzen zu 50 g",
                "und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung"],
        privat=["Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag von 1 S, Scheidemünzen zu 10 und 20 g",
                "bis zu einem Gesamtbetrag von 10 S, Scheide", "münzen zu 50 g und 1 S bis zu einem Gesamt",
                "betrag von 25 S, die höheren Werte bis zu einem", "Gesamtbetrag von 100 S zum Nennwert in"]),
    MuenzBeleg(63, 1955, "1955-04-29", (63, 1955), [
        "Scheidemünzen aus Silber auszuprägen und in den Verkehr zu setzen", "Die Münzen können auf 10, 20, 25 und 50 Schilling lauten.",
        "Die Münzen sind bei allen Kassen des", "Bundes und der übrigen Gebietskörperschaften",
        "sowie ihrer Betriebe und im Privatverkehr ohne", "Begrenzung zum Nennwert in Zahlung zu"],
        silber=["Die Münzen können auf 10, 20, 25 und 50 Schilling lauten."],
        silber_annahme=["Die Münzen sind bei allen Kassen des", "Bundes und der übrigen Gebietskörperschaften",
                        "sowie ihrer Betriebe und im Privatverkehr ohne", "Begrenzung zum Nennwert in Zahlung zu"]),
    MuenzBeleg(109, 1958, "1958-06-06", (63, 1955), [
        "Das Silbermünzengesetz, BGBl. Nr. 63/1955, wird abgeändert wie folgt", "darf höchstens 150 S je Kopf der Bevölkerung betragen."]),
    MuenzBeleg(132, 1960, "1960-07-12", (63, 1955), [
        "Das Silbermünzengesetz, BGBl. Nr. 63/1955,", "Die Münzen können auf 5, 10, 20, 25 und", "50 Schilling lauten."],
        silber=["Die Münzen können auf 5, 10, 20, 25 und", "50 Schilling lauten."]),
    MuenzBeleg(178, 1963, "1963-07-26", (178, 1963), [
        "a) Münzen aus unedlen Metallen im Nennwert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2 und 5 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20, 25 und 50 S.",
        "Bei allen Kassen des Bundes und der", "bis zu einem Gesamtbetrag von 2 S, Münzen zu",
        "10 g und 20 g bis zu einem Gesamtbetrag von", "20 S, Münzen zu 50 g und 1 S bis zu einem Gesamtbetrag von 50 S,",
        "die übrigen Werte ohne Begrenzung in Zahlung zu nehmen.",
        "Im Privatverkehr sind Münzen im Nennwert von 1 bis 5 g bis zu einem Gesamtbetrag",
        "von 1 S, Münzen zu 10 g und 20 g bis zu einem", "Gesamtbetrag von 10 S, Münzen zu 50 g und 1 S",
        "bis zu einem Gesamtbetrag von 25 S, die übrigen", "Werte ohne Begrenzung zum Nennwert in"],
        unedel=["a) Münzen aus unedlen Metallen im Nennwert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2 und 5 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20, 25 und 50 S."],
        kassen=["bis zu einem Gesamtbetrag von 2 S, Münzen zu", "10 g und 20 g bis zu einem Gesamtbetrag von",
                "20 S, Münzen zu 50 g und 1 S bis zu einem Gesamtbetrag von 50 S,", "die übrigen Werte ohne Begrenzung in Zahlung zu nehmen."],
        privat=["von 1 S, Münzen zu 10 g und 20 g bis zu einem", "Gesamtbetrag von 10 S, Münzen zu 50 g und 1 S",
                "bis zu einem Gesamtbetrag von 25 S, die übrigen", "Werte ohne Begrenzung zum Nennwert in"]),
    MuenzBeleg(115, 1973, "1973-03-06", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5 und 10 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20,", "25 und 50 S."],
        unedel=["wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5 und 10 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20,", "25 und 50 S."]),
    MuenzBeleg(773, 1974, "1974-12-20", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);",
        "b) Silbermünzen im Nennwert von 5, 10, 20, 25, 50 und 100 S."],
        unedel=["wert von 1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 5, 10, 20, 25, 50 und 100 S."]),
    MuenzBeleg(118, 1980, "1980-03-25", (178, 1963), [
        "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,", "1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);",
        "b) Silbermünzen im Nennwert von 25, 50,", "100 und 500 S.",
        "Mit der Vollziehung dieses Bundesgesetzes ist", "der Bundesminister für Finanzen betraut."],
        unedel=["1, 2, 5, 10, 20, 50 Groschen (g),", "1, 2, 5, 10 und 20 Schilling (S);"],
        silber=["b) Silbermünzen im Nennwert von 25, 50,", "100 und 500 S."]),
    MuenzBeleg(131, 1981, "1981-03-17", (178, 1963), [
        "Das Bundesgesetz vom 5. März 1980, BGBl.", "Nr. 118, mit dem das Scheidemünzengesetz 1963",
        "geändert wird, wird wie folgt", "Im Art. I erster Satz hat es statt „73/1974\" richtig „773/1974\" zu lauten."]),
    MuenzBeleg(264, 1988, "1988-06-07", (178, 1963), [
        "Änderung des Scheidemünzengesetzes 1963", "Das Scheidemünzengesetz 1963, BGBl. Nr. 178,",
        "in der Fassung der Bundesgesetze BGBl. Nr. 154/", "1967, 276/1969, 331/1970, 115/1973, 773/1974",
        "und 118/1980 sowie der Kundmachung BGBl.", "Nr. 131/1981 wird wie folgt geändert:"]),
]

MUENZ_GESETZ_NAMEN = {(146, 1946): "Scheidemünzengesetz", (64, 1953): "Scheidemünzengesetz 1953", (63, 1955): "Silbermünzengesetz",
                     (178, 1963): "Scheidemünzengesetz 1963"}
_ZAHLEN_LISTE = re.compile(r"(\d+(?:\s*,\s*\d+)*(?:\s+und\s+\d+)?)\s*(Groschen|Schilling|S)\b")


def muenz_nennwerte(teile: list[str]) -> list[int]:
    """Die Nennwerte in Groschen aus Teilstücken wie „wert von 1, 2, 5, 10, 20, 50 Groschen (g), 1, 2, 5 und 10 Schilling (S);“ (Zahlenliste
    mit der Einheit dahinter), in der Reihenfolge des Textes."""
    text = re.sub(r"\s+", " ", " ".join(teile))
    aus: list[int] = []
    for m in _ZAHLEN_LISTE.finditer(text):
        faktor = 1 if m.group(2) == "Groschen" else 100
        aus += [int(z) * faktor for z in re.findall(r"\d+", m.group(1))]
    return aus


def muenz_annahme_stufen(teile: list[str], hoeher: bool) -> tuple[list[int], str]:
    """Die Gesamtbeträge in Schilling je Stufe (1 bis 5 g, 10 und 20 g, 50 g und 1 S) und die Grenze für die übrigen Werte aus Teilstücken
    („von 2 S“, „von 20 S“, „von 50 S“, „die übrigen Werte ohne Begrenzung“ bzw. im Privatverkehr „die höheren Werte bis zum Gesamtbetrag von
    100 S“ oder „die übrigen Werte ohne Begrenzung“). Ergebnis: (Beträge der drei Stufen, Lean-Ausdruck der Grenze für die übrigen Werte)."""
    text = re.sub(r"\s+", " ", " ".join(teile))
    zahlen = [int(z) for z in re.findall(r"\bvon (\d+) S\b", text)]
    if hoeher and re.search(r"höheren Werte bis zu(?:m| einem) Gesamtbetrag von \d+ S", text):
        if len(zahlen) != 4:
            raise ValueError(f"Annahmegrenzen: vier Beträge erwartet, gefunden {zahlen}")
        return zahlen[:3], f"Grenze.bis {zahlen[3]}"
    if re.search(r"übrigen Werte ohne Begrenzung", text):
        if len(zahlen) != 3:
            raise ValueError(f"Annahmegrenzen: drei Beträge erwartet, gefunden {zahlen}")
        return zahlen, "Grenze.unbegrenzt"
    raise ValueError(f"Annahmegrenzen nicht lesbar: {text!r}")


def muenz_reihen(belege: list[MuenzBeleg]) -> list[tuple]:
    """Die Rechtsstände der Nennwertreihen und Annahmegrenzen, abgeleitet aus den Teilstücken der Belege: je Beleg mit einer eigenen Reihe oder Grenze
    ein Eintrag (Nummer, Jahr, erster Tag der Geltung = Folgetag der Ausgabe, unedle Nennwerte, Silber-Nennwerte, Kassen, Privatverkehr, Grenze für die
    höheren Werte im Privatverkehr als Lean-Ausdruck). Nicht Genanntes bleibt wie im vorigen Stand."""
    unedel: list[int] = []
    silber: list[int] = []
    kassen: list[int] = []
    privat: list[int] = []
    hoeher = ""
    aus: list[tuple] = []
    for b in belege:
        if not any((b.unedel, b.unedel_plus, b.silber, b.kassen, b.privat)):
            continue
        if b.unedel:
            unedel = muenz_nennwerte(b.unedel)
        if b.unedel_plus:
            unedel = sorted(set(unedel) | set(_plus_groschen(b.unedel_plus)))
        if b.silber:
            silber = muenz_nennwerte(b.silber)
        if b.kassen:
            kassen, ende = muenz_annahme_stufen(b.kassen, hoeher=False)
            if ende != "Grenze.unbegrenzt":
                raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Kassen: übrige Werte nicht ohne Begrenzung")
        if b.privat:
            privat, hoeher = muenz_annahme_stufen(b.privat, hoeher=True)
        aus.append((b.nr, b.jahr, (datetime.date.fromisoformat(b.ausgabe) + datetime.timedelta(days=1)).isoformat(), list(unedel), list(silber),
                    list(kassen), list(privat), hoeher))
    return aus


def _plus_groschen(teile: list[str]) -> list[int]:
    text = re.sub(r"\s+", " ", " ".join(teile))
    return [int(z) for z in re.findall(r"Münzen zu (\d+) Groschen", text)]


_RS_ZEILE = re.compile(
    r"⟨⟨BglTeil\.alt, (?P<nr>\d+), (?P<jahr>\d+)⟩, ⟨(?P<j>\d+), (?P<m>\d+), (?P<t>\d+)⟩, \[(?P<unedel>[\d, ]*)\], \[(?P<silber>[\d, ]*)\], "
    r"\w+, (?:none|some \w+), \[(?P<kassen>[\d, ]*)\], \[(?P<privat>[\d, ]*)\], (?P<hoeher>Grenze\.unbegrenzt|Grenze\.bis \d+)⟩")


def muenz_rechtsstaende_pruefen(belege: list[MuenzBeleg], lean_text: str) -> list[str]:
    """Vergleicht `rechtsstaende` in `Scheidemuenzen.lean` mit den aus den Auszügen abgeleiteten Reihen; die Meldungen (leer: stimmt überein)."""
    a = lean_text.find("def rechtsstaende")
    e = lean_text.find("def ende", a)
    if a < 0 or e < 0:
        return ["`rechtsstaende` in Scheidemuenzen.lean nicht gefunden"]
    ist = []
    for m in _RS_ZEILE.finditer(lean_text[a:e]):
        zahlen = lambda k: [int(x) for x in re.findall(r"\d+", m.group(k))]
        ist.append((int(m.group("nr")), int(m.group("jahr")), f"{int(m.group('j')):04d}-{int(m.group('m')):02d}-{int(m.group('t')):02d}",
                    zahlen("unedel"), zahlen("silber"), zahlen("kassen"), zahlen("privat"), m.group("hoeher")))
    soll = muenz_reihen(belege)
    meldungen = []
    if len(ist) != len(soll):
        meldungen.append(f"`rechtsstaende`: {len(ist)} Einträge gelesen, aus den Auszügen {len(soll)} abgeleitet")
    for i, s in zip(ist, soll):
        if i != s:
            meldungen.append(f"`rechtsstaende` BGBl. Nr. {s[0]}/{s[1]}: in der Lean-Datei {i}, aus den Auszügen abgeleitet {s}")
    return meldungen


def muenze_belege(q: Quelle) -> list[MuenzBeleg]:
    """Prüft `MUENZ_BELEGE` gegen die Texte der Stücke (Ausgabetag aus Seite 1, jedes Teilstück des Auszugs in der Textebene; die benannten
    Gruppen müssen Teilstücke des Auszugs sein); ein Fehler ist ein Fehler der Tabelle, kein Befund."""
    for b in MUENZ_BELEGE:
        text = q.bgbl_alt(b.nr, b.jahr)
        m = MUENZ_AUSGEGEBEN.search(text[:3000])
        iso = f"{int(m.group(3)):04d}-{MONATE_ALT[m.group(2)]:02d}-{int(m.group(1)):02d}" if m and m.group(2) in MONATE_ALT else None
        if iso != b.ausgabe:
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Ausgabetag {iso} statt {b.ausgabe}")
        glatt = re.sub(r"\s+", "", text)
        for t in b.teile:
            if re.sub(r"\s+", "", t) not in glatt:
                raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Auszug nicht im Text: {t!r}")
        for name in ("unedel", "unedel_plus", "silber", "kassen", "privat", "silber_annahme"):
            for t in getattr(b, name) or []:
                if t not in b.teile:
                    raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Teilstück in `{name}` steht nicht im Auszug: {t!r}")
        if b.aendert != (b.nr, b.jahr) and not (re.search(rf"Nr\.\s*{b.aendert[0]}\b", " ".join(b.teile))
                                               or MUENZ_GESETZ_NAMEN[b.aendert] in " ".join(b.teile)):
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: der Auszug nennt das geänderte Gesetz BGBl. Nr. {b.aendert[0]}/{b.aendert[1]} nicht")
        if b.silber_annahme and not re.search(r"Kassen .*und im Privatverkehr ohne Begrenzung", re.sub(r"\s+", " ", " ".join(b.silber_annahme))):
            raise ValueError(f"BGBl. Nr. {b.nr}/{b.jahr}: Silbermünzen nicht „im Privatverkehr ohne Begrenzung“ zu nehmen")
    return MUENZ_BELEGE


def lean_metall(m: str) -> str:
    return f"Metall.{m}"


def lean_grenze(g: int | None) -> str:
    return "Grenze.unbegrenzt" if g is None else f"Grenze.bis {g}"


def lean_ermaechtigung(e: Ermaechtigung | None) -> str:
    if e is None:
        return "none"
    f = ", ".join(f"⟨BglTeil.alt, {n}, {j}⟩" for n, j in e.fassungen)
    return (f"(some {{ stamm := ⟨BglTeil.alt, {e.stamm[0]}, {e.stamm[1]}⟩, paragraphen := {e.paragraphen}, fassungen := [{f}] }})")


def lean_zahl_option_liste(x: list | None, fn) -> str:
    return "none" if x is None else "(some [" + ", ".join(fn(i) for i in x) + "])"


def scheidemuenzen_lean(q: Quelle, offen: list[str]) -> str:
    belege = muenze_belege(q)
    liste = [muenze(q, e, offen) for e in eintraege("scheidemuenzen")]
    liste.sort(key=lambda m: (m.bgbl_jahr, m.nr, m.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Scheidemuenzen\n\nnamespace AustrianLawLean.Gruppen.Scheidemuenzen\n\n",
         "/-- Die Rechtsgrundlagen der Münzverordnungen: Stücke des alten BGBl (RIS, BGBl authentisch) mit Ausgabetag und wörtlichen\n"
         "Auszügen (Teilstücke der Textebene; der Erzeuger prüft jedes Teilstück gegen den Text des Stücks und `aendert`, das Gesetz, das das Stück\n"
         "begründet oder ändert, gegen den Auszug; Anführungszeichen im Auszug sind als ‚…‘ wiedergegeben). -/\n"
         "def belege : List Beleg := [\n"]
    for i, b in enumerate(belege):
        # „…“ ist in den Lean-Dateien dem Normwortlaut vorbehalten (`zitate.py`): Anführungszeichen im Auszug (die Textebene setzt „…\") als ‚…‘
        auszug = lean_string(" […] ".join(b.teile).replace("„", "‚").replace('"', "‘"))
        z.append(f"  {{ bgbl := ⟨BglTeil.alt, {b.nr}, {b.jahr}⟩, ausgabe := {lean_datum_pflicht(b.ausgabe)},\n"
                 f"    aendert := ⟨BglTeil.alt, {b.aendert[0]}, {b.aendert[1]}⟩, auszug := {auszug} }}"
                 f"{',' if i + 1 < len(belege) else ''}\n")
    z.append("]\n\n")
    z.append(f"/-- Alle {len(liste)} Verordnungen über die Ausgabe von Scheidemünzen im RIS-Bestand der Gruppe `scheidemuenzen`, nach Fundstelle "
             "(Jahr, Nummer) geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\ndef daten : List Muenze := [\n")
    for i, m in enumerate(liste):
        an = "none" if m.annahme is None else f"(some ({lean_grenze(m.annahme[0])}, {lean_grenze(m.annahme[1])}))"
        z.append(
            f"  {{ gesetzesnummer := {lean_string(m.gesetzesnummer)}, nor := {lean_string(m.nor)}, bgbl := ⟨BglTeil.alt, {m.nr}, {m.bgbl_jahr}⟩,\n"
            f"    ausgabeBgbl := {lean_datum(m.ausgabe_bgbl)}, verordnet := {lean_datum(m.verordnet)}, nennwert := {m.nennwert}, "
            f"nennwertTitel := {lean_option_nat(m.nennwert_titel)},\n"
            f"    bezeichnung := {lean_option_string(m.bezeichnung)}, anlass := {lean_option_string(m.anlass)}, ausgabeAb := {lean_datum(m.ausgabe_ab)},\n"
            f"    metalle := {lean_zahl_option_liste(m.metalle, lean_metall)},\n"
            f"    anteile := {lean_zahl_option_liste(m.anteile, lambda a: f'⟨{lean_metall(a[0])}, {a[1]}⟩')},\n"
            f"    gewichtMg := {lean_option_nat(m.gewicht)}, feingewichtMg := {lean_option_nat(m.feingewicht)}, "
            f"durchmesserZehntelMm := {lean_option_nat(m.durchmesser)},\n"
            f"    annahme := {an},\n"
            f"    ermaechtigung := {lean_ermaechtigung(m.ermaechtigung)},\n"
            f"    inkraftRis := {lean_datum_pflicht(m.inkraft)}, abbildung := {lean_option_string(m.abbildung)} }}"
            f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Scheidemuenzen\n")
    return "".join(z)


# --- Gruppe 5: Notarstellen -----------------------------------------------------------------------------------------------
#
# Verordnungen des Justizministers über die Errichtung, Verlegung und Auflassung von Notarstellen (§ 9 Notariatsordnung) und zwei
# Verordnungen von 1885 und 1887 über das Verfahren der Besetzung. Eine Instanz ist eine Verordnung mit einer Liste von Maßnahmen.
# Was der Wortlaut nicht in einer der bekannten Formen sagt, ist `None` (die Maßnahmen dieser Verordnung sind dann nicht gelesen).

NO_ZAHLWORT = {"eine": 1, "einer": 1, "zwei": 2, "drei": 3, "vier": 4, "fünf": 5, "sechs": 6, "sieben": 7, "acht": 8, "neun": 9, "zehn": 10}
NO_ORDINAL = {"zweiten": 2, "dritten": 3, "vierten": 4, "fünften": 5, "sechsten": 6, "siebenten": 7, "siebten": 7, "achten": 8,
              "neunten": 9, "zehnten": 10, "elften": 11, "zwölften": 12, "dreizehnten": 13, "vierzehnten": 14, "fünfzehnten": 15,
              "sechzehnten": 16, "siebzehnten": 17, "achtzehnten": 18, "neunzehnten": 19, "zwanzigsten": 20}
NO_ORDINAL.update({k[:-1]: v for k, v in list(NO_ORDINAL.items())})      # „zweite“ wie „zweiten“
_NO_ORD_RE = "|".join(sorted(NO_ORDINAL, key=len, reverse=True))
# Schreibweisen desselben Ortes, die die RIS-Texte nebeneinander führen (Titel und Wortlaut derselben Verordnung):
NO_ORT_SCHREIBUNG = {"Sankt Pölten": "St. Pölten", "Wr. Neustadt": "Wiener Neustadt"}
NO_MONATE = {**MONATE_ALT, "December": 12, "October": 10}      # die Verordnungen von 1884 und 1887
_NO_MONATE_RE = "|".join(NO_MONATE)
_NO_ZAHL = "|".join(sorted(NO_ZAHLWORT, key=len, reverse=True))
_NO_DATUM = rf"(?P<{{n}}t>\d{{{{1,2}}}})\.\s*(?P<{{n}}m>{_NO_MONATE_RE})\s+(?P<{{n}}j>(?:18|19|20)\d{{{{2}}}})"
_NO_ORTSTEIL = (rf"(?:der (?:Landeshauptstadt|Stadt|Marktgemeinde) )?[A-ZÄÖÜ](?:(?!,? und (?:{_NO_ZAHL})(?: weitere)? Notarstellen? mit"
                rf"|, (?:{_NO_ZAHL})(?: weitere)? Notarstellen? mit)[^;])*?")


def no_datum_iso(m: re.Match, n: str = "") -> str:
    return f"{int(m.group(n + 'j')):04d}-{NO_MONATE[m.group(n + 'm')]:02d}-{int(m.group(n + 't')):02d}"


def no_ort(o: str) -> str:
    """Der Amtssitz in einer Schreibweise: Gedankenstriche zu Bindestrichen („Wien – Innere Stadt“ = „Wien-Innere Stadt“), ohne
    „der Landeshauptstadt“ und „der Stadt“, und die Schreibweisen in `NO_ORT_SCHREIBUNG`."""
    o = re.sub(r"\s+", " ", o).strip()
    o = re.sub(r"\s*[–-]\s*", "-", o)
    o = re.sub(r"^(?:der\s+)?(?:Landeshauptstadt|Stadt|Marktgemeinde|Gemeinde)\s+", "", o)
    return NO_ORT_SCHREIBUNG.get(o, o)


def no_sprengel(s: str) -> str | None:
    """„Landesgerichtes für Zivilrechtssachen Graz“ → „Landesgericht für Zivilrechtssachen Graz“, „Kreisgerichtes Korneuburg“ →
    „Kreisgericht Korneuburg“, „Landesgerichts Wr. Neustadt“ → „Landesgericht Wiener Neustadt“ (Schreibweisen in `NO_ORT_SCHREIBUNG`); `None`,
    wo der Sprengel nicht so beginnt."""
    s = re.sub(r"\s+", " ", s).strip()
    m = re.match(r"^(Landesgericht|Kreisgericht)(?:es|s)? (?P<f>für Zivilrechtssachen )?(?P<r>[A-ZÄÖÜ].+)$", s)
    if not m:
        return None
    return f"{m.group(1)} {m.group('f') or ''}{NO_ORT_SCHREIBUNG.get(m.group('r'), m.group('r'))}"


def _roemisch(r: str) -> int | None:
    """Römische Zahl bis 39 (so weit die Nummern der Stellen reichen: „Wien-Innere Stadt XXIII“); sonst `None`."""
    werte = {"I": 1, "V": 5, "X": 10}
    if not re.fullmatch(r"X{0,3}(?:IX|IV|V?I{0,3})", r) or not r:
        return None
    summe = 0
    for i, c in enumerate(r):
        w = werte[c]
        summe += -w if i + 1 < len(r) and werte[r[i + 1]] > w else w
    return summe


def no_stelle(s: str) -> tuple[str, int | None]:
    """„Dornbirn II“ → („Dornbirn“, 2); „Wien – Neubau I“ → („Wien-Neubau“, 1); „Geras“ → („Geras“, None)."""
    s = re.sub(r"\s+", " ", s).strip()
    m = re.match(r"^(?P<o>.+?) (?P<r>[IVX]+)$", s)
    if m and _roemisch(m.group("r")) is not None:
        return (no_ort(m.group("o")), _roemisch(m.group("r")))
    return (no_ort(s), None)


@dataclass
class NoMassnahme:
    art: str                       # "errichten", "verlegen", "auflassen"
    sprengel: str | None
    ort: str | None                # Amtssitz der neuen oder der verlegten Stelle (nach der Maßnahme)
    von: str | None                # Ort der Stelle, die verlegt oder aufgelassen wird
    von_nr: int | None             # Nummer der Stelle an diesem Ort („Dornbirn II“)
    zahl: int | None
    ordnung: int | None            # Ordnungszahl aus dem Kurztitel („einer vierten Notarstelle“)
    wirkung: tuple[str, str] | None  # ("ab", Tag) für „mit Wirksamkeit vom“, ("ablauf", Tag) für „mit Ablauf des“


def no_koerper(text: str, bezeichnung: str) -> str | None:
    """Der Wortlaut eines Dokuments (Art. 1, § 1, …) ohne Kopfzeile und Schlusszeile des RIS-Textes."""
    m = re.search(rf"{re.escape(bezeichnung)} \d\d\.\d\d\.\d{{4}} (?:\d\d/\d\d \S+ )?", text)
    if not m:
        return None
    b = text[m.end():]
    b = re.sub(r"\s*(?:e-rk3 )?\d\d\.\d\d\.\d{4} \d{8} NOR\d+(?: N\w+)?\s*$", "", b)
    return re.sub(r"\s+", " ", b).strip()


def no_bereinigt(b: str) -> str:
    """Ohne die Klammern mit dem Amtsinhaber (Namen von Personen, nicht übernommen), ohne die Anmerkung des RIS zum Kreisgericht, ohne
    den Rechtsgrundlagenvermerk „RGBl. Nr. 75/1871“ und die Unterschrift am Ende, ohne Gliederungsnummer („§ 1.“, „1.“)."""
    b = re.sub(r"\s*\((?:derzeitiger |letzter |bisheriger |früherer )?(?:Amtsinhaber|Notar)[^)]*\)", "", b)
    b = re.sub(r"\s*Kreisgericht jetzt Landesgericht, vgl\. Art\. XI § 3, BGBl\. Nr\. 91/1993\s*$", "", b)
    b = re.sub(r"\s*RGBl\. Nr\. 75/1871\s*$", "", b)
    b = re.sub(r"(?<=\.) [A-ZÄÖÜ][a-zäöüß]+$", "", b)      # Unterschrift des Ministers
    return re.sub(r"^§ \d+\. ", "", b).strip().replace("Zivilrechtsachen", "Zivilrechtssachen")


def _no_wirkung(m: re.Match | None, n: str = "") -> tuple[str, str] | None:
    return None if m is None else (("ab" if m.group(n + "k") == "mit Wirksamkeit vom" else "ablauf"), no_datum_iso(m, n))


_SPR = (r"(?:Landesgerichtes|Landesgerichts|Kreisgerichtes|Kreisgerichts)(?: für Zivilrechtssachen)? [A-ZÄÖÜ][\wäöüß.-]*"
        r"(?: (?:an der|am|im) [A-ZÄÖÜ][\wäöüß.-]*)?(?: [A-ZÄÖÜ][\wäöüß.-]*(?= |,))?")
_W0 = rf"(?:(?P<wk>mit Wirksamkeit vom|mit Ablauf des) {_NO_DATUM.format(n='w')}(?: und vom {_NO_DATUM.format(n='z')})?)"
_W = _W0 + " "
_ERR_TEIL = rf"(?:je )?(?P<zz>{_NO_ZAHL})(?: weitere)? Notarstellen? mit (?:dem|den) Amtssitz in (?P<ort>{_NO_ORTSTEIL})"
_ERR_TEIL_ANON = rf"(?:je )?(?:{_NO_ZAHL})(?: weitere)? Notarstellen? mit (?:dem|den) Amtssitz in {_NO_ORTSTEIL}"
NO_ERR = re.compile(rf"^Im Sprengel (?:des|der) (?P<spr>{_SPR}) (?:wird|werden) (?:{_W})?(?P<teile>{_ERR_TEIL_ANON}(?:(?:,| und) {_ERR_TEIL_ANON})*) errichtet\.$")
_NO_GRENZE = rf"(?=,? und (?:{_NO_ZAHL})(?: weitere)? Notarstellen? mit|, (?:{_NO_ZAHL})(?: weitere)? Notarstellen? mit|$)"
NO_ERR_TEIL = re.compile(_ERR_TEIL + _NO_GRENZE)
NO_VERL = re.compile(rf"^Im Sprengel (?:des|der) (?P<spr>{_SPR}) wird (?:(?P<wk>mit Wirksamkeit vom) {_NO_DATUM.format(n='w')} )?"
                     rf"der Amtssitz der Notarstelle (?P<v>.+?)(?: (?P<xk>mit Wirksamkeit vom) {_NO_DATUM.format(n='x')})? nach (?P<n>.+?) verlegt\.$")
NO_AUFL = re.compile(rf"^Im Sprengel (?:des|der) (?P<spr>{_SPR}) wird {_W}die Notarstelle (?:in )?(?P<v>.+?) aufgelassen\.$")
NO_AUFL_NACH = re.compile(rf"^Im Sprengel (?:des|der) (?P<spr>{_SPR}) wird die Notarstelle (?P<v>.+?) {_W0} aufgelassen\.$")
NO_AUFL2 = re.compile(rf"^Die Notarstelle (?P<v>.+?) wird {_W}aufgelassen\.$")
# „Auf Grund des § 9 der Notariatsordnung … wird …“ im Wortlaut selbst (1950er bis 1960er):
NO_ALT_VOR = re.compile(rf"^Auf Grund des § 9 der Notariatsordnung (?:\(Gesetz )?vom {_NO_DATUM.format(n='g')}, R\.? ?G\.? ?Bl\. Nr\. 75\)?,? wird ")
_ALT_ZAHL = rf"(?:je )?(?P<zz>{_NO_ZAHL})(?: weitere)?(?: (?:{_NO_ORD_RE}|\d+\.))? Notarstellen?"
NO_ALT1 = re.compile(rf"^(?:{_W})?{_ALT_ZAHL} im Sprengel (?:des|der) (?P<spr>{_SPR}) mit dem Amtssitz in (?P<ort>{_NO_ORTSTEIL}) errichtet\.$")
NO_ALT2 = re.compile(rf"^(?:{_W})?im Sprengel (?:des|der) (?P<spr>{_SPR}) {_ALT_ZAHL}(?: mit dem Amtssitz)? in (?P<ort>{_NO_ORTSTEIL}) errichtet\.$")
NO_ALT3 = re.compile(rf"^(?:{_W})?{_ALT_ZAHL} im Sprengel (?:des|der) (?P<spr>{_SPR}) mit dem Amtssitz in (?P<ort>{_NO_ORTSTEIL}) und im Sprengel "
                     rf"(?:des|der) (?P<spr2>{_SPR}) mit dem Amtssitz in (?P<ort2>{_NO_ORTSTEIL}) errichtet\.$")
NO_INKRAFT = re.compile(rf"^Diese Verordnung tritt mit {_NO_DATUM.format(n='i')} in Kraft\.$")


def no_massnahmen(koerper: str, bez: str = "") -> list[NoMassnahme] | None:
    """Die Maßnahmen aus dem Wortlaut (Sätze „Im Sprengel des … wird mit Wirksamkeit vom … eine weitere Notarstelle mit dem Amtssitz in …
    errichtet“, „… wird der Amtssitz der Notarstelle … nach … verlegt“, „… wird die Notarstelle … mit Ablauf des … aufgelassen“ und die
    älteren Formen mit „Auf Grund des § 9 …“ im Satz). Ein Satz „Diese Verordnung tritt mit … in Kraft“ ist keine Maßnahme. `None`, wenn
    ein Satz keine dieser Formen hat (nie geraten)."""
    b = no_bereinigt(koerper)
    saetze = [s.strip() for s in re.split(r"(?<=errichtet\.)\s+(?:\d\. )?|(?<=verlegt\.)\s+(?:\d\. )?|(?<=aufgelassen\.)\s+(?:\d\. )?", b) if s.strip()]
    saetze = [re.sub(r"^\d\. ", "", s) for s in saetze]
    if not saetze:
        return None
    aus: list[NoMassnahme] = []
    sprengel: str | None = None
    for s in saetze:
        if NO_INKRAFT.match(s):
            continue
        vm = NO_ALT_VOR.match(s)
        if vm:
            r = s[vm.end():]
            for rx in (NO_ALT3, NO_ALT1, NO_ALT2):
                m = rx.match(r)
                if m:
                    break
            else:
                return None
            w = _no_wirkung(m, "w") if m.groupdict().get("wk") else None
            paare = [(m.group("spr"), m.group("ort"))] + ([(m.group("spr2"), m.group("ort2"))] if rx is NO_ALT3 else [])
            for spr, ort in paare:
                sprengel = no_sprengel(spr)
                if sprengel is None:
                    return None
                aus.append(NoMassnahme("errichten", sprengel, no_ort(ort), None, None, NO_ZAHLWORT[m.group("zz")], None, w))
            continue
        m = NO_ERR.match(s)
        if m:
            sprengel = no_sprengel(m.group("spr"))
            if sprengel is None:
                return None
            ws = [_no_wirkung(m, "w")] if m.group("wk") else [None]
            if m.group("wk") and m.group("zt"):
                # „mit Wirksamkeit vom X und vom Y je eine …“: nur sicher, wo der erste Tag „mit Wirksamkeit vom“ lautet (das zweite „vom“
                # ist dann ebenfalls einer), mit „je eine“ an einem Ort (unten); sonst nicht geraten (`None`)
                if m.group("wk") != "mit Wirksamkeit vom":
                    return None
                ws.append(("ab", no_datum_iso(m, "z")))
            teile = []
            pos = 0
            for tm in NO_ERR_TEIL.finditer(m.group("teile")):
                teile.append((NO_ZAHLWORT[tm.group("zz")], tm.group("ort"), tm.group(0).startswith("je ")))
                pos = tm.end()
            if not teile or m.group("teile")[pos:].strip():
                return None
            # ein Ortsteil kann mehrere Orte nennen („je eine … in A und in B“); ohne „je“ ist unklar, ob die Zahl für jeden Ort oder
            # für alle zusammen gilt („zwei Notarstellen mit dem Amtssitz in A und B“), und mit mehreren Tagen, ob jeder Ort jeden Tag
            # bekommt: beides wird nicht geraten
            for z, ortstring, je in teile:
                if len(re.split(r", | und (?:in )?", ortstring)) > 1 and not je:
                    return None
            if len(ws) > 1 and (len(teile) > 1 or len(re.split(r", | und (?:in )?", teile[0][1])) > 1 or teile[0][0] != 1 or not teile[0][2]):
                return None
            for w in ws:
                for z, ortstring, _ in teile:
                    for o in re.split(r", | und (?:in )?", ortstring):
                        aus.append(NoMassnahme("errichten", sprengel, no_ort(o), None, None, z, None, w))
            continue
        m = NO_VERL.match(s)
        if m:
            sprengel = no_sprengel(m.group("spr"))
            if sprengel is None:
                return None
            w = _no_wirkung(m, "w") if m.group("wk") else (_no_wirkung(m, "x") if m.group("xk") else None)
            v, vn = no_stelle(m.group("v"))
            aus.append(NoMassnahme("verlegen", sprengel, no_ort(m.group("n")), v, vn, 1, None, w))
            continue
        m = NO_AUFL.match(s) or NO_AUFL_NACH.match(s)
        if m:
            sprengel = no_sprengel(m.group("spr"))
            if sprengel is None:
                return None
            v, vn = no_stelle(m.group("v"))
            aus.append(NoMassnahme("auflassen", sprengel, None, v, vn, 1, None, _no_wirkung(m, "w")))
            continue
        m = NO_AUFL2.match(s)
        if m and sprengel is not None:
            v, vn = no_stelle(m.group("v"))
            aus.append(NoMassnahme("auflassen", sprengel, None, v, vn, 1, None, _no_wirkung(m, "w")))
            continue
        ab = no_massnahmen_aufzaehlung(s)
        if ab is not None:
            aus += ab
            continue
        return None
    return aus


NO_ABC_TEIL = re.compile(rf"^(?:[a-z]\) )?{_W}(?P<rest>.+?) (?P<verb>verlegt|aufgelassen)$")


def no_massnahmen_aufzaehlung(s: str) -> list[NoMassnahme] | None:
    """Die Form „Im Sprengel des … wird a) mit Wirksamkeit vom … der Amtssitz der Notarstelle … nach … verlegt, b) mit Ablauf des … die
    Notarstelle … aufgelassen.“ (BGBl. Nr. 81/1959); `None`, wo der Satz anders gebaut ist."""
    m = re.match(r"^Im Sprengel (?:des|der) (?P<spr>.+?) wird (?P<t>a\) .+)\.$", s)
    if not m:
        return None
    sprengel = no_sprengel(m.group("spr"))
    if sprengel is None:
        return None
    aus: list[NoMassnahme] = []
    for teil in re.split(r", (?=[b-z]\) )", m.group("t")):
        tm = NO_ABC_TEIL.match(teil.strip())
        if not tm:
            return None
        w = _no_wirkung(tm, "w")
        if tm.group("verb") == "aufgelassen":
            pm = re.match(r"^die Notarstelle (?P<v>.+)$", tm.group("rest"))
            if not pm:
                return None
            v, vn = no_stelle(pm.group("v"))
            aus.append(NoMassnahme("auflassen", sprengel, None, v, vn, 1, None, w))
        else:
            for stueck in re.split(r" und (?=der Amtssitz der Notarstelle )", tm.group("rest")):
                pm = re.match(r"^der Amtssitz der Notarstelle (?P<v>.+?) nach (?P<n>.+)$", stueck)
                if not pm:
                    return None
                v, vn = no_stelle(pm.group("v"))
                aus.append(NoMassnahme("verlegen", sprengel, no_ort(pm.group("n")), v, vn, 1, None, w))
    return aus


@dataclass
class NoTitel:
    arten: list[str]
    orte: list[str]                          # die im Kurztitel genannten Orte (normalisiert)
    ordnungen: list[tuple[str, int]]         # (Ort, Ordnungszahl) aus „einer vierten Notarstelle in …“


def no_titel(kt: str) -> NoTitel | None:
    """Art, Orte und Ordnungszahlen aus dem Kurztitel („Errichtung einer vierten Notarstelle in Wien-Leopoldstadt und einer zweiten
    Notarstelle in Wien-Simmering“); `None`, wo er keiner bekannten Form folgt (auch für die Verfahrensverordnungen)."""
    t = re.sub(r"\s+", " ", kt).strip()
    arten = [a for a, w in (("errichten", "Errichtung"), ("verlegen", "Verlegung"), ("auflassen", "Auflassung")) if re.search(rf"\b{w}\b", t)]
    if not arten:
        return None
    orte: list[str] = []
    ordnungen: list[tuple[str, int]] = []
    rest = t
    for m in re.finditer(rf"(?:je )?(?:einer|weiterer|von (?:{_NO_ZAHL}) weiteren|von (?:{_NO_ZAHL})) ?(?P<o>{_NO_ORD_RE}|\d+\.)? ?(?:weiteren )?Notarstellen? in "
                         rf"(?P<orte>.+?)(?= und (?:einer|Auflassung|Verlegung)\b|$)", rest):
        for o in re.split(r", | und (?:in )?", m.group("orte")):
            ort = no_ort(o)
            orte.append(ort)
            if m.group("o"):
                z = m.group("o")
                ordnungen.append((ort, int(z[:-1]) if z.endswith(".") else NO_ORDINAL[z]))
    for m in re.finditer(r"Verlegung (?:einer Notarstelle von|des Amtssitzes der Notarstelle) (?P<a>.+?) nach (?P<b>.+?)(?= und |$)", rest):
        orte += [no_stelle(m.group("a"))[0], no_ort(m.group("b"))]
    for m in re.finditer(r"Auflassung (?:der Notarstelle|einer Notarstelle in) (?P<a>.+?)(?= und |$)", rest):
        orte.append(no_stelle(m.group("a"))[0])
    if not orte:
        return None
    return NoTitel(arten, list(dict.fromkeys(orte)), ordnungen)        # jeder Ort einmal, in der Reihenfolge des Kurztitels


NO_INGRESS = re.compile(r"[Aa]uf Grund des § (?P<p>\d+) (?:der )?Notariats(?:ordnung|verordnung)(?P<r>[^:]*?),? wird verordnet:")
_NO_FASSUNG = re.compile(r"BGBl\. (?:(?P<t>I{1,3}) )?Nr\. (?P<n>\d+)/(?P<j>\d{4})")


def no_grundlage(text: str) -> tuple[int, tuple[str, int, int] | None] | None:
    """(Paragraph, Fassung als (Teil, Nummer, Jahr) oder `None`) der Ermächtigung aus dem Eingang „Auf Grund des § 9 der Notariatsordnung …
    wird verordnet:“; `None`, wo der Eingang so nicht liest."""
    m = NO_INGRESS.search(re.sub(r"\s+", " ", text))
    if not m:
        return None
    fm = _NO_FASSUNG.search(m.group("r"))
    return (int(m.group("p")), (fm.group("t") or "", int(fm.group("n")), int(fm.group("j"))) if fm else None)


NO_VERORDNET = re.compile(rf"Verordnung des [A-Za-zäöü ]+? vom {_NO_DATUM.format(n='')}")


def no_verordnet(titel: str) -> str | None:
    """Das Datum der Verordnung aus dem Titel („Verordnung des Bundesministers für Justiz vom 12. Juni 1987 betreffend …“); `None`, wo der
    Titel keines nennt (die Verordnungen ab 1997 tragen keines)."""
    m = NO_VERORDNET.search(re.sub(r"\s+", " ", titel))
    return no_datum_iso(m) if m else None


def no_kundmachung(organ: str) -> tuple[str, int, int] | None:
    """`BGBl. II Nr. 16/1999` → ('II', 16, 1999); `BGBl. Nr. 258/1987` → ('', 258, 1987); `JMVBl. Nr. 5/1885` → ('JMVBl', 5, 1885)."""
    m = re.fullmatch(r"JMVBl\. Nr\. (\d+)/(\d{4})", organ.strip())
    if m:
        return ("JMVBl", int(m.group(1)), int(m.group(2)))
    return kundmachung(organ)


def no_ausgabe(text: str) -> str | None:
    """Der Tag der Ausgabe aus Seite 1 des Stücks („Ausgegeben am 14. Jänner 1999“, „Ausgegeben a m …“ in den alten Stücken)."""
    m = MUENZ_AUSGEGEBEN.search(text[:3000])
    if not m or m.group(2) not in NO_MONATE:
        return None
    return f"{int(m.group(3)):04d}-{NO_MONATE[m.group(2)]:02d}-{int(m.group(1)):02d}"


def no_stueck_enthaelt(text: str, nr: int, teil: str, verordnet: str | None, kurztitel: str = "") -> bool:
    """Das Stück (Text des PDF) führt diese Verordnung: eine Verordnung über Notarstellen mit dieser Nummer („16. Verordnung: Errichtung …“),
    oder, wo die Textebene die Nummern der alten Stücke auseinanderzieht („%! Verordnung: …“), mit dem Kurztitel im Inhaltsverzeichnis
    („Verordnung: Errichtung einer zweiten Notarstelle in Klosterneuburg“) oder dem Datum der Verordnung („vom 12. Juni 1987“)."""
    flach = re.sub(r"\s+", " ", text)
    if not re.search(r"Notarstelle", flach):
        return False
    ziffern = r" ?".join(str(nr))
    if re.search(rf"(?<!\d) ?{ziffern} ?\. ?Verordnung\b", flach):
        return True
    if kurztitel and f"Verordnung: {re.sub(chr(92) + 's+', ' ', kurztitel).strip()}" in flach:
        return True
    return teil == "" and verordnet is not None and _verordnung_im_stueck(text, verordnet)


@dataclass
class Notar:
    gesetzesnummer: str
    nor: str                                   # § 0 (Titel mit Fundstelle)
    nors: list[str]                            # die Dokumente der Bestimmungen (Art. 1, §§)
    titel: str
    teil: str                                  # "", "I", "II" oder "JMVBl"
    nr: int
    jahr: int
    verordnet: str | None
    ausgabe: str | None
    inkraft: str
    inkraft_text: str | None                   # „Diese Verordnung tritt mit … in Kraft“ (nur BGBl. Nr. 135?/1969-Typ), sonst None
    grundlage: tuple[int, tuple[str, int, int] | None] | None
    massnahmen: list[NoMassnahme] | None
    titel_arten: list[str] | None
    titel_orte: list[str] | None
    geaendert_durch: str | None = None         # `Aenderung` im Kopf (§ 0): die Fassung des RIS ist durch diese Vorschrift geändert


def no_ordnungen_anhaengen(massn: list[NoMassnahme], ordnungen: list[tuple[str, int]]) -> list[str]:
    """Hängt die Ordnungszahl aus dem Kurztitel an die Errichtung mit demselben Ort (nur wenn genau eine passt). Gibt die Orte zurück, für die
    das nicht ging."""
    nicht: list[str] = []
    for ort, z in ordnungen:
        passend = [m for m in massn if m.art == "errichten" and m.ort == ort]
        if len(passend) == 1:
            passend[0].ordnung = z
        else:
            nicht.append(ort)
    return nicht


def notar(q: Quelle, e: Eintrag, offen: list[str]) -> Notar:
    felder = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [f for f in felder if f["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    kd = no_kundmachung(k0["organ"])
    if kd is None or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
    teil, nr, jahr = kd
    rest = [f for f in felder if f["bezeichnung"] != "§ 0"]
    texte = {f["nor"]: no_koerper(q.text(f["nor"]), f["bezeichnung"]) for f in rest}
    if any(t is None for t in texte.values()):
        raise ValueError(f"{e.gesetzesnummer}: Wortlaut nicht lesbar")
    titel = no_titel(k0["kurztitel"])
    verfahren = re.match(r"^Vorgang bei\b", k0["kurztitel"]) is not None
    massn: list[NoMassnahme] | None
    if verfahren:
        massn = [NoMassnahme("verfahren", None, None, None, None, None, None, None)]
    else:
        massn = []
        for f in rest:
            teilmassn = no_massnahmen(texte[f["nor"]] or "")
            if teilmassn is None:
                massn = None
                break
            massn += teilmassn
    inkraft_text = None
    for f in rest:
        im = NO_INKRAFT.match(no_bereinigt(texte[f["nor"]] or ""))
        if im:
            inkraft_text = no_datum_iso(im, "i")
    if massn is not None and not massn and not verfahren:
        massn = None                                   # nur eine Inkrafttretensbestimmung gefunden: keine Maßnahme gelesen
    if massn is not None and titel is not None:
        for ort in no_ordnungen_anhaengen(massn, titel.ordnungen):
            offen.append(f"{e.gesetzesnummer} (BGBl. Nr. {nr}/{jahr}): Ordnungszahl im Kurztitel für {ort!r} keiner einzelnen Errichtung zuzuordnen")
    grundlage = no_grundlage(q.text(k0["nor"]))
    if grundlage is None:
        for f in rest:
            vm = NO_ALT_VOR.match(no_bereinigt(texte[f["nor"]] or ""))
            if vm:
                grundlage = (9, None)
    verordnet = no_verordnet(k0["titel"])
    ausgabe = no_ausgabe_des_stuecks(q, teil, nr, jahr, verordnet, k0["kurztitel"])
    if ausgabe is None and teil != "JMVBl":
        offen.append(f"{e.gesetzesnummer} ({k0['organ']}): Tag der Ausgabe des Stücks nicht gelesen")
    n = Notar(e.gesetzesnummer, k0["nor"], [f["nor"] for f in rest], k0["kurztitel"], teil, nr, jahr, verordnet, ausgabe,
              k0["inkraft"], inkraft_text, grundlage, massn, titel.arten if titel else (["verfahren"] if verfahren else None),
              titel.orte if titel else None, k0["aenderung"])
    if n.geaendert_durch is not None:
        offen.append(f"{e.gesetzesnummer} ({k0['organ']}): geändert durch {n.geaendert_durch}: Maßnahmen und Wortlaut aus der geänderten Fassung, "
                     "nicht aus der Stammfassung")
    for feld, wert in (("Maßnahmen", n.massnahmen), ("Ermächtigung", n.grundlage), ("Art im Kurztitel", n.titel_arten)):
        if wert is None and not (verfahren and feld == "Ermächtigung"):
            offen.append(f"{e.gesetzesnummer} ({k0['organ']}): {feld} nicht sicher gelesen")
    return n


def no_ausgabe_des_stuecks(q: Quelle, teil: str, nr: int, jahr: int, verordnet: str | None, kurztitel: str = "") -> str | None:
    """Der Tag der Ausgabe des Stücks aus Seite 1 des BGBl (authentisch, RIS `BgblPdf`), wenn das Stück diese Verordnung führt; sonst
    (ein Stück unter anderer Nummer, wie bei den Scheidemünzen) aus einem der Nachbarstücke; `None`, wo keines sie führt (JMVBl: kein Datum).
    Fehlt das Stück unter der eigenen Nummer im Zwischenspeicher, kommt `NichtImSpeicher` heraus (`--pruefen`: Exit 2, nicht „weicht ab“)."""
    if teil == "JMVBl":
        return None
    if teil in ("I", "II"):                    # BGBl authentisch (Datensatz mit Ausgabedatum), soweit das RIS ihn führt; sonst das PDF
        b = q.bgbl_auth(str(nr), jahr, teil)
        if b is not None and b.get("Ausgabedatum"):
            return b["Ausgabedatum"]
    for abstand in ((0, 1, -1, 2, -2, 3, -3) if teil == "" else (0,)):
        n = nr + abstand
        if n < 1:
            continue
        try:
            text = q.bgbl_stueck(n, jahr, teil)
        except NichtImSpeicher:
            if abstand == 0:
                raise                          # das eigene Stück fehlt im Zwischenspeicher: nicht „nicht gelesen“, sondern Exit 2 (wie bei den Scheidemünzen)
            continue                           # ein Nachbarstück, das nicht im Zwischenspeicher liegt, gilt als nicht gefunden
        except ValueError:
            continue                           # das RIS führt das PDF nicht (oder es hat keinen Text)
        if no_stueck_enthaelt(text, nr, teil, verordnet, kurztitel):
            tag = no_ausgabe(text)
            if tag is not None:
                return tag
    return None


def lean_art(a: str) -> str:
    return f".{a}"


def lean_wirkung(w: tuple[str, str] | None) -> str:
    if w is None:
        return "none"
    return f"some (.{'ab' if w[0] == 'ab' else 'nachAblauf'} {lean_datum_pflicht(w[1])})"


def lean_notar_massnahme(m: NoMassnahme) -> str:
    return (f"⟨{lean_art(m.art)}, {lean_option_string(m.sprengel)}, {lean_option_string(m.ort)}, {lean_option_string(m.von)}, "
            f"{lean_option_nat(m.von_nr)}, {lean_option_nat(m.zahl)}, {lean_option_nat(m.ordnung)}, {lean_wirkung(m.wirkung)}⟩")


def lean_organ(n: Notar) -> str:
    if n.teil == "JMVBl":
        return f".jmvbl {n.nr} {n.jahr}"
    return f".bgbl ⟨{ {'': 'BglTeil.alt', 'I': 'BglTeil.i', 'II': 'BglTeil.ii'}[n.teil] }, {n.nr}, {n.jahr}⟩"


def lean_notar_grundlage(g: tuple[int, tuple[str, int, int] | None] | None) -> str:
    if g is None:
        return "none"
    f = "none" if g[1] is None else f"some ⟨{ {'': 'BglTeil.alt', 'I': 'BglTeil.i', 'II': 'BglTeil.ii'}[g[1][0]] }, {g[1][1]}, {g[1][2]}⟩"
    return f"some ⟨{g[0]}, {f}⟩"


def lean_liste(xs: list[str] | None, fn) -> str:
    return "none" if xs is None else "some [" + ", ".join(fn(x) for x in xs) + "]"


def notarstellen_lean(q: Quelle, offen: list[str]) -> str:
    liste = [notar(q, e, offen) for e in eintraege("notare")]
    liste.sort(key=lambda n: (n.inkraft, n.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Notarstellen\n\nnamespace AustrianLawLean.Gruppen.Notarstellen\n\n",
         f"/-- Alle {len(liste)} Verordnungen im RIS-Bestand der Gruppe `notare` (Typ V, Bund, Kurztitel mit ‚Notarstelle‘), nach dem Inkrafttreten "
         "im RIS und der Gesetzesnummer geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, n in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(n.titel)}, organ := {lean_organ(n)},\n"
                 f"    gesetzesnummer := {lean_string(n.gesetzesnummer)}, nor := {lean_string(n.nor)}, "
                 f"bestimmungen := [{', '.join(lean_string(x) for x in n.nors)}],\n"
                 f"    verordnet := {lean_datum(n.verordnet)}, ausgabe := {lean_datum(n.ausgabe)}, inkraft := {lean_datum_pflicht(n.inkraft)}, "
                 f"inkraftText := {lean_datum(n.inkraft_text)},\n"
                 f"    grundlage := {lean_notar_grundlage(n.grundlage)},\n"
                 f"    titelArten := {lean_liste(n.titel_arten, lean_art)}, titelOrte := {lean_liste(n.titel_orte, lean_string)},\n"
                 f"    geaendertDurch := {lean_option_string(n.geaendert_durch)},\n"
                 f"    massnahmen := {lean_liste(n.massnahmen, lean_notar_massnahme)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Notarstellen\n")
    return "".join(z)


# --- Gruppe 6: Kundmachungen von Entscheidungen des VfGH -----------------------------------------------------------------------
#
# Eine Instanz ist eine Kundmachung im BGBl (oder, bei 29 Einträgen, im Landesgesetzblatt), mit der eine Aufhebung, ein Ausspruch der
# Verfassungs- oder Gesetzwidrigkeit oder eine Kompetenzfeststellung des Verfassungsgerichtshofs verlautbart wird (Art 138 Abs 2, 139
# Abs 5, 140 Abs 5 B-VG, §§ 56, 59, 64 VfGG). Was ein Muster nicht sicher trifft, ist `None`.

VF_MONATE_RE = _NO_MONATE_RE
_VF_DATUM = rf"(?P<{{n}}t>\d{{{{1,2}}}})\.?\s*(?P<{{n}}m>{VF_MONATE_RE})\s+(?P<{{n}}j>(?:19|20)\d{{{{2}}}})"
VF_KOPF_INDEX = re.compile(r"^(?:\d{2}/\d{2}|\d{4}) (?:Verfassungs- und Verwaltungsgerichtsbarkeit|Landesverfassung|"
                           r"Landesgesetzblatt, Kundmachung, Verlautbarung)\s+")
VF_SCHLUSS = re.compile(r"\s*(?:e-rk\d+ )?(?:\d\d\.\d\d\.\d{4} )+\d{8} (?:NOR|LBG)\d+(?: \S+)?\s*$")
VF_GZ_BLOCK = re.compile(r"(?:(?:Zl\.|Zl|Z|GZ\.?|GZ|Zahl|zu)\s*)?(?P<reg>[A-Z]{1,3}(?: ?[IVX]+)?)?[ /-]?\s*"
                         r"(?P<n>\d+(?:\s*[-–]\s*\d+|\s+\d+(?=\s*/))?(?:\s*(?:,|und)\s*\d+(?:\s*[-–]\s*\d+)?)*)"
                         r"(?:\s*/\s*(?P<j>\d{2,4})|\s*-\s*(?P<j4>(?:19|20)\d\d)(?=\s*-))(?:\s*[-–/]\s*\d+)?")
VF_GZ_TRENNER = re.compile(r"\s*(?:,|\bund\b|\bbzw\.|\bsowie\b)\s*")
VF_WIDRIG_WORT = r"verfassungswidrig|gesetz(?:es)?widrig|rechtswidrig"


def vf_datum_iso(m: re.Match, n: str = "") -> str:
    return f"{int(m.group(n + 'j')):04d}-{NO_MONATE[m.group(n + 'm')]:02d}-{int(m.group(n + 't')):02d}"


def vf_koerper(text: str, bezeichnung: str) -> str | None:
    """Der Wortlaut eines Dokuments (Art. 1) ohne Kopfzeile (Kurztitel, Fundstelle, Index) und Schlusszeile des RIS-Textes."""
    m = re.search(rf"\b{re.escape(bezeichnung)} \d\d\.\d\d\.\d{{4}} ", text)
    if not m:
        return None
    b = VF_KOPF_INDEX.sub("", text[m.end():])
    return re.sub(r"\s+", " ", VF_SCHLUSS.sub("", b)).strip()


@dataclass
class VfErkenntnis:
    datum: str                                         # Tag des Erkenntnisses (ISO)
    gz: list[tuple[str, int, int]] | None              # Geschäftszahlen (Register, Nummer, Jahr), `None`: nicht sicher gelesen


@dataclass
class Vfgh:
    gesetzesnummer: str
    land: str | None
    nor: str                                           # § 0 (Titel mit Fundstelle)
    nors: list[str]                                    # die Dokumente der Bestimmungen (Art. 1)
    titel: str                                         # Kurztitel des RIS
    organ: tuple[str, int, int]                        # ("alt"|"I"|"II"|"III"|"LGBl", Nr, Jahr)
    kundgemacht: str                                   # Inkrafttretensdatum der Kundmachung im RIS (= Tag der Kundmachung)
    ausgabe: str | None                                # Tag der Ausgabe nach BGBl authentisch (nur Teil I und II ab 2004)
    absender: str | None                               # Kundmachung des Bundeskanzlers, Bundesministers, …
    titel_art: str | None                              # "aufhebung" | "ausspruch" | "feststellung" | "kompetenz" | "andere"
    ingress: list[str] | None                          # Artikel des B-VG im Ingress („Gemäß Art. 139 Abs. 5 B-VG …“)
    aussprueche: list[str] | None                      # "aufhebung" | "feststellung" | "kompetenz"
    widrigkeiten: list[str] | None                     # "verfassungswidrig" | "gesetzwidrig" | "rechtswidrig"
    erkenntnisse: list[VfErkenntnis] | None
    zugestellt: str | None
    ausser_kraft: list[tuple[str, str | None]] | None  # ("ablauf"|"ab", Tag) | ("kundmachung_ablauf"|"kundmachung_am", None); [] = kein Satz
    wieder: str | None                                 # "ja" | "nein" | "nicht genannt"
    anwendung: str | None                              # "nicht mehr" | "weiterhin" | "nicht genannt"
    gesetz: str | None                                 # Gesetzesnummer des aufgehobenen oder geprüften Bundesgesetzes
    geaendert_durch: str | None = None
    datiert: str | None = None                         # Datum der Kundmachung selbst („Kundmachung des Bundeskanzlers vom 28. April 1989 …“)


VF_AUSGEGEBEN = re.compile(r"Ausgegeben\s*a\s*m\s+(\d{1,2})\.\s*([A-Za-zäÄ]+)\s+(\d{4})")


def vf_stueck_ausgabe(text: str, nr: int, jahr: int, titel: str = "") -> str | None:
    """Der Tag der Ausgabe des Stücks des BGBl („Ausgegeben am 11. Feber 1986“, Kopf des PDF), nur wenn das Stück die Kundmachung mit dieser Nummer führt
    („68. Kundmachung …“; die Ziffern stehen in der Textebene oft mit Leerzeichen) und der Jahrgang stimmt; sonst `None`. Die Texte vor 1990 schreiben ‚Feber‘.
    Gibt die Textebene die Ziffern als Sonderzeichen aus (einige Stücke von 1996: „#') Verordnung:“), gilt stattdessen: der Anfang des Titels der Kundmachung
    (`titel`, „Kundmachung des Bundesministers … über die Aufhebung …“) steht im Text des Stücks."""
    m = VF_AUSGEGEBEN.search(text[:3000])
    if not m or m.group(2) not in MONATE_ALT or int(m.group(3)) != jahr:
        return None
    ziffern = r" ?".join(str(nr))
    flach = re.sub(r"\s+", " ", text)
    if re.search(rf"(?<![\d/]) ?{ziffern} ?\.\s*Kundmachung", flach) is None:
        if re.search(r"\d\.\s*Kundmachung", flach[:6000]):          # die Nummern sind lesbar und diese fehlt: ein anderes Stück
            return None
        kern = re.sub(r"\s+", " ", titel).strip()[:70]
        if len(kern) < 40 or kern not in flach:
            return None
    return f"{int(m.group(3)):04d}-{MONATE_ALT[m.group(2)]:02d}-{int(m.group(1)):02d}"


def vf_titel_datum(titel: str) -> str | None:
    """Das Datum, mit dem die Kundmachung selbst datiert ist („Kundmachung des Bundeskanzlers vom 28. April 1989 über …“); nicht das Datum des Erkenntnisses
    („… über den Ausspruch des Verfassungsgerichtshofes vom 16. Juni 2021“)."""
    m = re.match(rf"Kundmachung d(?:es|er) (?:(?!über|Ausspruch|Erkenntnis|betreffend)[^.])*?\bvom\s+{_VF_DATUM.format(n='')}", titel.replace("\xa0", " "))
    return vf_datum_iso(m) if m else None


def vf_gz_jahr(jahr: int, erk_jahr: int) -> int:
    """Das vierstellige Jahr einer Geschäftszahl. Ein zweistelliges Jahr wird nach einer vom Erkenntnis unabhängigen Regel ergänzt (27 bis 99: 19xx,
    00 bis 25: 20xx; der VfGH führt Geschäftszahlen seit den 1920er Jahren): so kann der Satz `gz_jahr_passt` einen Tippfehler (‚/07‘ in einem Erkenntnis
    von 2005) finden. Nur ‚26‘ ist offen (1926 oder 2026) und wird nach dem Jahr des Erkenntnisses gelesen."""
    if jahr >= 100:
        return jahr
    if jahr >= 27:
        return 1900 + jahr
    if jahr <= 25:
        return 2000 + jahr
    return 1900 + jahr if erk_jahr < 2000 else 2000 + jahr


def vf_gz_liste(s: str, pos: int, erk_jahr: int) -> tuple[list[tuple[str, int, int]] | None, int]:
    """Die Geschäftszahlen ab `pos` (hinter „Erkenntnis vom <Tag>,“): „V 36-43/88-10, V 96/88-9“, „G 90, 91, 92/87 und V 26, 27/87“,
    „Zl. V 32/85-6“, „G 198 200/01 10“ (Bindestriche fehlen), „V 535-2020-17“ (Bindestrich statt Schrägstrich); Ergebnis (Liste, Position hinter der Liste) oder
    (None, pos), wo schon die erste Zahl nicht gelesen wird. Das Jahr: `vf_gz_jahr`."""
    res: list[tuple[str, int, int]] = []
    reg = ""
    i = pos
    while s[i:i + 1] == " ":
        i += 1
    while True:
        m = VF_GZ_BLOCK.match(s, i)
        if m is None or (m.group("reg") is None and not res):
            break
        if m.group("reg"):
            reg = m.group("reg").replace(" ", "")
        elif not reg:
            break
        jahr = vf_gz_jahr(int(m.group("j") or m.group("j4")), erk_jahr)
        for teil in re.split(r"\s*(?:,|und)\s*", m.group("n")):
            r = re.fullmatch(r"(\d+)(?:\s*[-–]\s*|\s+)(\d+)", teil)
            if r:
                a, b = int(r.group(1)), int(r.group(2))
                if not (0 < b - a < 300):
                    return None, pos
                res += [(reg, k, jahr) for k in range(a, b + 1)]
            else:
                res.append((reg, int(teil), jahr))
        i = m.end()
        t = VF_GZ_TRENNER.match(s, i)
        if t is None:
            break
        nxt = VF_GZ_BLOCK.match(s, t.end())
        if nxt is None:
            break
        i = t.end()
    return (res or None), (i if res else pos)


def vf_erkenntnisse(b: str) -> list[VfErkenntnis] | None:
    """Alle Erkenntnisse, die der Wortlaut nennt („mit Erkenntnis vom …, GZ“, „mit dem Erkenntnis vom …“, „und vom …“), `None`, wo keines gelesen
    wird."""
    erg: list[VfErkenntnis] = []
    erst = re.search(rf"[Ee]rkenntnis(?:se|ses|sen)?\s+vom\s+{_VF_DATUM.format(n='')}", b)
    pos = erst.start() if erst else -1
    if erst is None:
        return None
    m = erst
    while m is not None:
        iso = vf_datum_iso(m)
        ende = m.end()
        gz = None
        if b[ende:ende + 1] == ",":
            gz, ende2 = vf_gz_liste(b, ende + 1, int(iso[:4]))
            ende = ende2 if gz else ende
        erg.append(VfErkenntnis(iso, gz))
        m = re.compile(rf"\s*(?:,\s*)?und\s+vom\s+{_VF_DATUM.format(n='')}").match(b, ende)
        if m is None:
            break
    return erg


def vf_widrig(w: str) -> str:
    return "gesetzwidrig" if w.lower().startswith("gesetz") else w.lower()


def vf_aussprueche(b: str, titel: str) -> tuple[list[str] | None, list[str] | None]:
    """(Aussprüche, Widrigkeiten) aus dem Wortlaut: „als gesetzwidrig aufgehoben“ (Aufhebung), „… verfassungswidrig war“ (Feststellung nach Art 139/140
    Abs 4 B-VG). Eine Kompetenzfeststellung erkennt nur der Kurztitel (der Wortlaut ist ein Rechtssatz ohne Verb); ihr Wortlaut darf keinen Ausspruch
    der Widrigkeit enthalten, sonst `None`."""
    w = VF_WIDRIG_WORT
    auf = [vf_widrig(x) for t in re.findall(rf"(?i:als)\s+({w})\s+(?:aufgehoben|wird aufgehoben|werden aufgehoben)|\b({w})\s+aufgehoben", b) for x in t if x]
    fest = [vf_widrig(x) for t in re.findall(
        rf"(?i:\b({w})\s+(?:war|waren)\b|\b(?:war|waren)\s+(?:bis [0-9A-Za-zäöüÄÖÜß. ]{{1,40}}?\s+)?({w})\b)", b) for x in t if x]
    if titel.startswith("Kompetenzfeststellung durch den VfGH"):
        return (["kompetenz"], []) if not auf and not fest else (None, None)
    aus = (["aufhebung"] if auf else []) + (["feststellung"] if fest else [])
    if not aus:
        return None, None
    return aus, sorted(set(auf + fest))


def vf_zugestellt(b: str) -> str | None:
    tage = {vf_datum_iso(m) for m in re.finditer(rf"zugestellt(?:\s+dem\s+[^,]*?)?\s+am\s+{_VF_DATUM.format(n='')}", b)}
    tage |= {vf_datum_iso(m) for m in re.finditer(rf"zugestellt\s+am\s+{_VF_DATUM.format(n='')}", b)}
    return next(iter(tage)) if len(tage) == 1 else None


def vf_ausser_kraft(b: str) -> list[tuple[str, str | None]] | None:
    """Die Sätze „Die Aufhebung tritt mit Ablauf des … in Kraft“ (Frist des Art 139/140 Abs 5 B-VG), auch „… ausgesprochen, dass diese Aufhebung mit Ablauf
    des … in Kraft tritt“. Jede Angabe ist ("ablauf", Tag), ("ab", Tag), ("kundmachung_ablauf", None) oder ("kundmachung_am", None). `[]`, wo der Wortlaut keinen
    solchen Satz hat; `None`, wo „Aufhebung“ und „in Kraft“ vorkommen und kein Muster sicher trifft."""
    erg: list[tuple[str, str | None]] = []
    da, db, dc = (_VF_DATUM.format(n=n) for n in "abc")
    wann = (rf"(?:(?P<ka>mit Ablauf des Tages der Kundmachung)|(?P<km>(?:am|mit dem) Tag(?:e)? der Kundmachung)|mit Ablauf des {da}|am {db}|mit {dc})")
    gefunden = []
    for m in re.finditer(rf"Aufhebung(?:en)?\b[^„“”]{{0,200}}?\b(?:tritt|treten)\b[^„“”]{{0,60}}?\b{wann}\s+in Kraft(?!\s+(?:tritt|treten))", b):
        gefunden.append(m)
    for m in re.finditer(rf"Aufhebung(?:en)?\b[^„“”]{{0,120}}?\b{wann}\s+in Kraft\s+(?:tritt|treten)\b", b):
        gefunden.append(m)
    for m in sorted(gefunden, key=lambda x: x.start()):
        if m.group("ka"):
            e = ("kundmachung_ablauf", None)
        elif m.group("km"):
            e = ("kundmachung_am", None)
        elif m.group("aj"):
            e = ("ablauf", vf_datum_iso(m, "a"))
        elif m.group("bj"):
            e = ("ab", vf_datum_iso(m, "b"))
        else:
            e = ("ab", vf_datum_iso(m, "c"))
        if e not in erg:
            erg.append(e)
    if erg:
        return erg
    if re.search(r"Aufhebung", b) and re.search(r"(?<!wieder )in Kraft", b):
        return None
    return []


def vf_wieder(b: str) -> str | None:
    nein = re.search(r"(?:nicht|keine)\b[^.]{0,80}wieder in Kraft", b) is not None
    ja = re.search(r"wieder in Kraft", b) is not None
    if nein:
        return "nein" if len(re.findall(r"wieder in Kraft", b)) == len(re.findall(r"(?:nicht|keine)\b[^.]{0,80}wieder in Kraft", b)) else None
    return "ja" if ja else "nicht genannt"


def vf_anwendung(b: str) -> str | None:
    nicht = re.search(r"nicht mehr anzuwenden|nicht anzuwenden", b) is not None
    weiter = re.search(r"weiter(?:hin)? anzuwenden", b) is not None
    if nicht and weiter:
        return None
    return "nicht mehr" if nicht else "weiterhin" if weiter else "nicht genannt"


VF_INGRESS_BEGINN = re.compile(r"\b(?:Gemäß|Auf Grund|Aufgrund|Nach)\b(?P<t>(?:(?!kundgemacht).){0,700}?)\b(?:wird|werden) kundgemacht")
VF_INGRESS_VERLAUTBART = re.compile(r"\bverlautbart\s+gemäß(?P<t>[^:]{0,300}):")           # Landesgesetzblatt (NÖ): „verlautbart gemäß Art. 140 Abs. 5 B-VG:“
VF_INGRESS_ART = re.compile(r"\bArt(?:ikel)?\.?\s*(\d+a?)\b")
VF_INGRESS_PARAGRAPH = re.compile(r"§\s*(13[89]|140)\s+Abs\.?\s*\d+[^.]{0,30}?(?:Bundes-Verfassungsgesetz|B-VG)")      # so schreiben ihn BGBl. Nr. 591/1988, 194/1989, 207/1989


def vf_ingress(text: str) -> list[str] | None:
    """Die Artikel des B-VG, die der Ingress „Gemäß Art. 139 Abs. 5 [erster Satz] B-VG … wird kundgemacht“ nennt (auch „Art. 140 Abs. 4, 5 und 6 sowie gemäß § 64 …“,
    „… Art. 140 Abs. 5 wird kundgemacht“ ohne ‚B-VG‘, „verlautbart gemäß Art. 140 Abs. 5 B-VG:“ und das Schreibversehen „§ 139 Abs. 5 des Bundes-Verfassungsgesetzes“).
    `[]`, wo der Wortlaut keinen Ingress hat (kein ‚kundgemacht‘ und kein ‚gemäß …:‘ im Kopf); `None`, wo ein Ingress da ist und das Muster keinen Artikel 138 bis 140 findet."""
    text = text.rpartition("StF:")[2]                    # Titel und Fundstelle stehen davor und enthalten kein ‚gemäß‘ des Ingress
    m = VF_INGRESS_BEGINN.search(text) or VF_INGRESS_VERLAUTBART.search(text)
    if not m:
        return [] if "kundgemacht" not in text and "verlautbart" not in text else None
    arts = VF_INGRESS_ART.findall(m.group("t")) + VF_INGRESS_PARAGRAPH.findall(m.group("t"))
    return sorted(set(arts)) or None


VF_ABSENDER = [(r"Kundmachung d(?:es|er) Bundeskanzleramt", "bundeskanzleramt"), (r"Kundmachung d(?:es|er) Bundeskanzler(?:s|in)?\b", "bundeskanzler"),
               (r"Kundmachung d(?:er|es) Bundesregierung", "bundesregierung"), (r"Kundmachung d(?:es|er) Bundesminister(?:s|in)?\b", "bundesminister"),
               (r"Kundmachung des Bundesministerium", "bundesministerium"), (r"Kundmachung des Vizekanzler", "vizekanzler"),
               (r"Kundmachung d(?:er|es) (?:\w+\. |\w+ischen )?Landesregierung", "landesregierung"), (r"Kundmachung d(?:es|er) Landeshauptmann", "landeshauptmann")]


def vf_absender(titel_kopf: str) -> str | None:
    for p, a in VF_ABSENDER:
        if re.match(p, titel_kopf):
            return a
    return None


VF_TITEL_ART = [(r"^Kompetenzfeststellung durch den VfGH", "kompetenz"), (r"^VfGH\s*[-–]?\s*Aufhebung", "aufhebung"),
                (r"^VfGH\s*[-–]?\s*Ausspruch", "ausspruch"), (r"^VfGH\s*[-–]?\s*Feststellung", "feststellung")]


def vf_titel_art(kurztitel: str) -> str:
    t = re.sub(r"\s+", " ", kurztitel).strip()
    for p, a in VF_TITEL_ART:
        if re.match(p, t):
            return a
    return "andere"


VF_ORGAN_BGBL = re.compile(r"^(BGBl\. (?:I{1,3} )?Nr\. \d+/\d{4})")
VF_ORGAN_LGBL = re.compile(r"^LGBl\.\s*Nr\.\s*(\d+)/(\d{4})")
VF_UNIV_ARTIKEL = {"138", "139", "140"}


def vf_titel_norm(titel: str) -> str:
    """Der Kurztitel des RIS mit einfachen Anführungszeichen ‚…‘ statt der Zeichen des RIS („…“, "…", „…''): In Lean-Dateien stehen „…“ nur für Normwortlaut (`tools/zitate.py`)."""
    t = re.sub(r"\s+", " ", titel).strip()
    t = t.replace("„", "‚").replace("“", "‘").replace("”", "‘").replace("''", "‘")
    teile = t.split('"')
    return "".join(x + ("‚" if i % 2 == 0 else "‘") for i, x in enumerate(teile[:-1])) + teile[-1] if len(teile) > 1 else t


def vf_organ(organ: str) -> tuple[tuple[str, int, int] | None, str | None]:
    """(Fundstelle der Kundmachung, „zuletzt geändert durch …“): `BGBl. Nr. 117/1992 zuletzt geändert durch BGBl. Nr. 250/1992` → (('', 117, 1992),
    'BGBl. Nr. 250/1992'); Landesgesetzblatt: ("LGBl", Nr, Jahr)."""
    organ = organ.strip()
    m = VF_ORGAN_LGBL.match(organ)
    if m:
        return ("LGBl", int(m.group(1)), int(m.group(2))), None
    m = VF_ORGAN_BGBL.match(organ)
    if not m:
        return None, None
    rest = re.search(r"zuletzt geändert durch (.+)$", organ)
    return kundmachung(m.group(1)), (rest.group(1).strip() if rest else None)


def vf_bundesgesetze(wurzel: Path = ROOT) -> dict[str, list[str]]:
    """Kurztitel (mindestens 8 Zeichen) der Bundesgesetze des RIS (Typ BG, `site/umfang.json`) mit ihren Gesetzesnummern."""
    erg: dict[str, list[str]] = {}
    for x in json.loads((wurzel / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]:
        if x["kreis"] == "Bund" and x["typ"] == "BG" and len(x["titel"]) >= 8:
            erg.setdefault(x["titel"], []).append(x["gesetzesnummer"])
    return erg


def vf_wortmuster(w: str) -> str:
    """Das Wort eines Kurztitels, auch gebeugt: ‚Waffengesetz‘ → ‚Waffengesetzes‘, ‚Allgemeines‘ → ‚Allgemeinen‘, ‚Wirtschaftliche‘ → ‚Wirtschaftlichen‘; Zahlen und Satzzeichen bleiben."""
    if not w[-1:].isalpha():
        return re.escape(w)
    if len(w) > 5 and w.endswith("es"):
        return re.escape(w[:-2]) + "(?:es|en|er|e)"
    if w.endswith("e"):
        return re.escape(w) + "(?:n|m|r|s)?"
    return re.escape(w) + "(?:es|s)?"


_VF_TITELMUSTER: dict[str, re.Pattern[str]] = {}


def vf_titelmuster(t: str) -> re.Pattern[str]:
    """Das Suchmuster zu einem Kurztitel („des Waffengesetzes 1996“, „des Allgemeinen Sozialversicherungsgesetzes“), je Titel einmal übersetzt
    (rund 1 700 Titel mal 127 Aussprüche überfordern den Zwischenspeicher von `re`)."""
    m = _VF_TITELMUSTER.get(t)
    if m is None:
        muster = " ".join(vf_wortmuster(w) for w in t.split(" "))
        m = _VF_TITELMUSTER[t] = re.compile(r"(?<![\wÄÖÜäöüß-])" + muster + r"(?![\wäöüß-])")
    return m


def vf_genanntes_gesetz(spruch: str, gesetze: dict[str, list[str]]) -> str | None:
    """Die Gesetzesnummer des einen Bundesgesetzes, das der Wortlaut des Spruchs (ab dem ersten „, bis zu „in der Fassung“) mit seinem Kurztitel nennt (auch im Genitiv);
    `None` bei keinem oder mehreren Treffern."""
    i = spruch.find("„")
    sp = spruch[i:] if i >= 0 else spruch
    sp = re.split(r"\b(?:in der Fassung|idF|i\. ?d\. ?F\.)", sp, maxsplit=1)[0]          # was danach steht, nennt die Fassung (andere Gesetze), nicht die Norm
    treffer: set[str] = set()
    for t, gns in gesetze.items():
        if vf_titelmuster(t).search(sp):
            treffer |= set(gns)
    return next(iter(treffer)) if len(treffer) == 1 else None


def vfgh(q: Quelle, e: Eintrag, offen: list[str], gesetze: dict[str, list[str]]) -> Vfgh:
    docs = q.bestimmungen(e.gesetzesnummer, e.land)
    p0 = [doc_felder(d) for d in docs if doc_felder(d)["bezeichnung"] == "§ 0"]
    a1 = [doc_felder(d) for d in docs if doc_felder(d)["bezeichnung"] == "Art. 1"]
    if len(p0) != 1:
        raise ValueError(f"{e.gesetzesnummer}: nicht genau ein § 0")
    k0 = p0[0]
    url = None
    if e.land is not None:
        url = ris.html_url([d for d in docs if doc_felder(d)["nor"] == k0["nor"]][0])
    kopf = q.text(k0["nor"], url)
    organ, geaendert = vf_organ(k0["organ"])
    if organ is None or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle oder Inkrafttreten nicht gelesen ({k0['organ']!r})")
    v = Vfgh(gesetzesnummer=e.gesetzesnummer, land=e.land, nor=k0["nor"], nors=[], titel=vf_titel_norm(k0["kurztitel"]), organ=organ,
             kundgemacht=k0["inkraft"], ausgabe=None, absender=vf_absender(k0["titel"]), titel_art=vf_titel_art(k0["kurztitel"]), ingress=None,
             aussprueche=None, widrigkeiten=None, erkenntnisse=None, zugestellt=None, ausser_kraft=None, wieder=None, anwendung=None, gesetz=None,
             geaendert_durch=geaendert, datiert=vf_titel_datum(k0["titel"]))
    ing = vf_ingress(kopf)
    v.ingress = None if ing is None else [x for x in ing if x in VF_UNIV_ARTIKEL] or None
    if ing == [] or (v.titel_art == "kompetenz" and v.ingress is None):
        v.ingress = []
    if organ[0] in ("I", "II") and organ[2] >= 2004:
        b = q.bgbl_auth(str(organ[1]), organ[2], organ[0])
        v.ausgabe = b["Ausgabedatum"] if b is not None and b.get("Ausgabedatum") else None
        if v.ausgabe is None:
            offen.append(f"{e.gesetzesnummer}: Ausgabedatum von BGBl. {organ[0]} Nr. {organ[1]}/{organ[2]} nicht im RIS (BGBl authentisch)")
    elif organ[0] != "LGBl":
        stueck = q.bgbl_stueck_oder_nichts(organ[1], organ[2], organ[0])
        v.ausgabe = None if stueck is None else vf_stueck_ausgabe(stueck, organ[1], organ[2], k0["titel"].replace("\xa0", " "))
        if v.ausgabe is None:
            offen.append(f"{e.gesetzesnummer}: Ausgabedatum von BGBl. {organ[0] + ' ' if organ[0] else ''}Nr. {organ[1]}/{organ[2]} nicht aus dem PDF des Stücks gelesen")
    if len(a1) != 1:
        offen.append(f"{e.gesetzesnummer}: {e.titel}: kein Art. 1 (Wortlaut nicht gelesen)")
        v.titel_art = "andere" if v.titel_art == "andere" else v.titel_art
        return v
    v.nors = [a1[0]["nor"]]
    b = vf_koerper(q.text(a1[0]["nor"], None if e.land is None else ris.html_url([d for d in docs if doc_felder(d)["nor"] == a1[0]["nor"]][0])),
                   a1[0]["bezeichnung"])
    if b is None:
        offen.append(f"{e.gesetzesnummer}: {e.titel}: Wortlaut nicht gelesen")
        return v
    v.aussprueche, v.widrigkeiten = vf_aussprueche(b, e.titel)
    v.erkenntnisse = vf_erkenntnisse(b)
    v.zugestellt = vf_zugestellt(b)
    v.ausser_kraft = vf_ausser_kraft(b)
    v.wieder = vf_wieder(b)
    v.anwendung = vf_anwendung(b)
    name = f"{e.gesetzesnummer} ({v.titel[:60]})"
    if v.aussprueche is None:
        offen.append(f"{name}: Ausspruch nicht gelesen")
    if v.erkenntnisse is None:
        if v.titel_art != "kompetenz":
            offen.append(f"{name}: Erkenntnis nicht gelesen")
    elif any(x.gz is None for x in v.erkenntnisse):
        offen.append(f"{name}: Geschäftszahl nicht gelesen")
    if v.ausser_kraft is None:
        offen.append(f"{name}: Frist nicht gelesen (Aufhebung mit „in Kraft“, kein Muster)")
    if v.wieder is None:
        offen.append(f"{name}: Wiederinkrafttreten nicht gelesen")
    if v.anwendung is None:
        offen.append(f"{name}: Anwendung nicht gelesen")
    if v.aussprueche and "kompetenz" not in v.aussprueche and v.widrigkeiten == ["verfassungswidrig"] and e.land is None:
        v.gesetz = vf_genanntes_gesetz(b, gesetze)
    return v


def lean_vf_gz(g: tuple[str, int, int]) -> str:
    return f"⟨{lean_string(g[0])}, {g[1]}, {g[2]}⟩"


def lean_vf_erk(x: VfErkenntnis) -> str:
    return f"⟨{lean_datum_pflicht(x.datum)}, {lean_liste(x.gz, lean_vf_gz)}⟩"


def lean_vf_wirkung(w: tuple[str, str | None]) -> str:
    art, tag = w
    if art in ("ablauf", "ab"):
        return f".{art} {lean_datum_pflicht(tag)}"
    return {"kundmachung_ablauf": ".kundmachungAblauf", "kundmachung_am": ".kundmachungAm"}[art]


VF_WIDRIG_LEAN = {"verfassungswidrig": "verfassung", "gesetzwidrig": "gesetz", "rechtswidrig": "recht"}


def lean_vf_organ(o: tuple[str, int, int]) -> str:
    if o[0] == "LGBl":
        return f".lgbl {o[1]} {o[2]}"
    return f".bgbl ⟨{ {'': 'BglTeil.alt', 'I': 'BglTeil.i', 'II': 'BglTeil.ii', 'III': 'BglTeil.iii'}[o[0]] }, {o[1]}, {o[2]}⟩"


def lean_vf_opt(x, fn) -> str:
    return "none" if x is None else f"some {fn(x)}"


def vfgh_lean(q: Quelle, offen: list[str]) -> str:
    gesetze = vf_bundesgesetze()
    liste = [vfgh(q, e, offen, gesetze) for e in eintraege("vfgh-kundmachungen")]
    ohne = [v.gesetzesnummer for v in liste if v.titel_art == "kompetenz" and v.erkenntnisse is None]
    if ohne:
        offen.append(f"{len(ohne)} Kompetenzfeststellungen ohne Erkenntnisdatum im Wortlaut: {', '.join(ohne)}")
    liste.sort(key=lambda v: (v.kundgemacht, v.land or "", v.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.VfghKundmachungen\n\nnamespace AustrianLawLean.Gruppen.VfghKundmachungen\n\nopen AustrianLawLean.Grundlagen\n\n"
         "set_option maxRecDepth 100000 in\n",
         f"/-- Alle {len(liste)} Kundmachungen im RIS-Bestand der Gruppe `vfgh-kundmachungen` (Typ K/k, Kurztitel ‚VfGH …‘ oder ‚Kompetenzfeststellung durch den VfGH‘; "
         "Bund und Länder), nach dem Inkrafttreten im RIS, dem Land und der Gesetzesnummer geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Kundmachung := [\n"]
    for i, v in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(v.titel)}, organ := {lean_vf_organ(v.organ)}, land := {lean_option_string(v.land)},\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"bestimmungen := [{', '.join(lean_string(x) for x in v.nors)}],\n"
                 f"    inkraft := {lean_datum_pflicht(v.kundgemacht)}, ausgabe := {lean_datum(v.ausgabe)}, datiert := {lean_datum(v.datiert)},\n"
                 f"    absender := {lean_vf_opt(v.absender, lambda a: '.' + a)}, titelArt := .{v.titel_art},\n"
                 f"    ingress := {lean_vf_opt(v.ingress, lambda l: '[' + ', '.join(l) + ']')},\n"
                 f"    aussprueche := {lean_liste(v.aussprueche, lambda a: '.' + a)}, widrigkeiten := {lean_liste(v.widrigkeiten, lambda w: '.' + VF_WIDRIG_LEAN[w])},\n"
                 f"    erkenntnisse := {lean_liste(v.erkenntnisse, lean_vf_erk)}, zugestellt := {lean_datum(v.zugestellt)},\n"
                 f"    ausserKraft := {lean_liste(v.ausser_kraft, lean_vf_wirkung)},\n"
                 f"    wieder := {lean_vf_opt(v.wieder, lambda w: {'ja': '.inKraft', 'nein': '.nichtInKraft', 'nicht genannt': '.nichtGenannt'}[w])}, "
                 f"anwendung := {lean_vf_opt(v.anwendung, lambda a: {'nicht mehr': '.nichtMehr', 'weiterhin': '.weiterhin', 'nicht genannt': '.nichtGenannt'}[a])},\n"
                 f"    genannt := {lean_option_string(v.gesetz)}, geaendertDurch := {lean_option_string(v.geaendert_durch)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.VfghKundmachungen\n")
    return "".join(z)


# --- Gruppe 7: Section-Control-Messstreckenverordnungen -------------------------------------------------------------------------
#
# Eine Instanz ist eine Verordnung des Verkehrsministeriums, die eine Messstrecke für die abschnittsbezogene Geschwindigkeitsüberwachung
# („Section Control“) festlegt (§ 98a Abs 1 StVO 1960; zwei ältere Verordnungen stützen sich auf § 100 Abs 5b StVO 1960). Was ein Muster nicht
# sicher trifft, ist `None`: Abschnitte mit Rampen, „bzw.“ oder Anmerkungen des RIS werden nicht zerlegt (`sc_abschnitte`), nie geraten.

SC_PRAEFIX = re.compile(r"^(?:\d\.\s*)?Section Control-?\s?Messstreckenverordnung\s*")      # auch „2. Section Control-Messstreckenverordnung …“ (BGBl. II Nr. 278/2022)
SC_STRASSE = re.compile(r"(?<![\w.])(?P<a>[AS]) ?(?P<n>\d{1,3})(?![\w])")
SC_STRASSE_TEXT = re.compile(r"(?:\bder|\bauf der|\bim Zuge der) (?P<a>[AS]) ?(?P<n>\d{1,3})(?![\w])")
SC_KM = r"(?P<{n}>\d{{1,3}}(?:,\d{{1,3}})?)"
SC_KOMPLEX = re.compile(r"Rampe|bzw\.|Anm\.|Anschlussstelle|\bk\s+\d|(?<!Richtungsfahrbahn )(?<!Fahrtrichtung )Knotens? [A-ZÄÖÜ]")
SC_ITEM_KM = re.compile(r"km\s*" + SC_KM.format(n="a") + r"\s+(?:und|bis)\s+(?:km\s*)?" + SC_KM.format(n="b"))
_SC_NAME = r"[A-ZÄÖÜ][\wäöüß.-]*(?: [A-ZÄÖÜ][\wäöüß.-]*)*"
SC_FAHRBAHN = re.compile(r"Richtungsfahrbahn (?P<n>" + _SC_NAME + ")")
SC_FAHRTRICHTUNG = re.compile(r"Fahrtrichtung (?P<n>" + _SC_NAME + ")")
SC_BEIDE = re.compile(r"auf beiden Richtungsfahrbahnen|in beiden Fahrtrichtungen|für beide Fahrtrichtungen|für beide Richtungsfahrbahnen")
SC_LAENGE = re.compile(r"Länge\s+(?:von\s+)?(?:höchstens\s+|rund\s+|etwa\s+)?(?P<z>\d{1,3}(?:[.,]\d{1,3})?)\s*(?P<e>km|m)\b")
SC_INGRESS = re.compile(r"(?:Aufgrund|Auf Grund)\s+(?:des\s+)?§\s*(?P<p>\d+[a-z]?)\s+Abs\.\s*(?P<a>\d+[a-z]?)\s+StVO\s+1960(?P<r>[^:]{0,200}?)\s*wird verordnet")
SC_BGBL = re.compile(r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})")
SC_DATUM_WORT = re.compile(rf"(?P<t>\d{{1,2}})\.\s*(?P<m>{_NO_MONATE_RE})\s+(?P<j>(?:19|20)\d{{2}})")
SC_DATUM_ZIFFERN = re.compile(r"(?P<t>\d{1,2})\.(?P<m>\d{1,2})\.(?P<j>(?:19|20)\d{2})")
SC_ORT_WORT = r"[A-ZÄÖÜ][\wäöüßÄÖÜ.-]*(?: (?:am|an|im|in|bei|der|des|ob) [A-ZÄÖÜ][\wäöüß-]*| [A-ZÄÖÜ][\wäöüß-]*)*"
SC_BAUWERK_WEG = {"Generalerneuerung"}


def sc_meter(km: str) -> int:
    """Straßenkilometer „12,0“, „7“, „173,531“ in Metern (die Verordnungen schreiben ein bis drei Nachkommastellen)."""
    ganz, _, rest = km.partition(",")
    return int(ganz) * 1000 + int((rest + "000")[:3])


def sc_strassen(text: str) -> list[tuple[str, int]] | None:
    """Die Straßen, die § 1 als Straße der Messstrecke nennt („… der A 22 Donauufer Autobahn“, „… der S 3 Weinviertler Schnellstraße“): jede „der A nn“
    (nicht „Richtungsfahrbahn A 1 West Autobahn“, das ist der Name einer Richtung). `None`, wo keine steht."""
    aus: list[tuple[str, int]] = []
    for m in SC_STRASSE_TEXT.finditer(text):
        s = (m.group("a"), int(m.group("n")))
        if s not in aus:
            aus.append(s)
    return aus or None


def sc_titel_strasse(kurztitel: str) -> tuple[str, int] | None:
    """Die Straße im Kurztitel („… Messstreckenverordnung A 9 Schartnerkogeltunnel 2023“, „… S33 Knoten St. Pölten …“); `None`, wenn er keine oder zwei
    verschiedene nennt."""
    t = SC_PRAEFIX.sub("", " ".join(kurztitel.split()))
    ms = {(m.group("a"), int(m.group("n"))) for m in SC_STRASSE.finditer(t)}
    return next(iter(ms)) if len(ms) == 1 else None


@dataclass
class ScAbschnitt:
    fahrbahn: str | None              # Name der Richtungsfahrbahn („Wien“); `None`: der Wortlaut nennt keine bestimmte
    beide: bool                       # der Wortlaut nennt beide Richtungsfahrbahnen oder beide Fahrtrichtungen
    fahrtrichtung: str | None         # „in Fahrtrichtung Salzburg“
    beginn: int                       # Straßenkilometer in Metern
    ende: int
    laenge: int | None = None         # genannte Länge in Metern (`None`: keine genannt)


def sc_laenge(text: str) -> int | None:
    """Eine im Wortlaut ausdrücklich genannte Länge der Messstrecke („Länge von 4,5 km“) in Metern; `None`, wo keine genannt ist (bei keiner der
    Verordnungen im RIS der Fall)."""
    m = SC_LAENGE.search(text)
    if not m:
        return None
    z = m.group("z").replace(".", ",") if m.group("e") == "km" else m.group("z").replace(".", "")
    return sc_meter(z) if m.group("e") == "km" else int(z.partition(",")[0])


def sc_abschnitte(text: str) -> list[ScAbschnitt] | None:
    """Die Abschnitte aus dem Text von § 1: entweder ein Abschnitt („der Abschnitt zwischen km a und km b …“) oder eine Aufzählung „1. … 2. …“. Jede
    Kilometerangabe des Textes muss von genau einem Abschnitt gelesen sein; bei Rampen, „bzw.“, Anmerkungen des RIS und Schreibfehlern (`SC_KOMPLEX`)
    oder wenn ein Teil nicht genau ein Paar „km a … km b“ hat: `None`."""
    t = " ".join(text.split())
    if SC_KOMPLEX.search(t):
        return None
    kopf, trenner, rest = t.partition("festgelegt:")
    if trenner:
        teile = [x.strip() for x in re.split(r"(?:(?<=\s)|^)\d\.\s+", rest) if x.strip()]
        gemeinsam = kopf
    else:
        teile = [t]
        gemeinsam = ""
    aus: list[ScAbschnitt] = []
    for teil in teile:
        ms = list(SC_ITEM_KM.finditer(teil))
        if len(ms) != 1:
            return None
        fb = SC_FAHRBAHN.search(teil) or SC_FAHRBAHN.search(gemeinsam)
        ft = SC_FAHRTRICHTUNG.search(teil)
        beide = SC_BEIDE.search(teil) is not None or (not trenner and SC_BEIDE.search(t) is not None)
        aus.append(ScAbschnitt(fb.group("n").strip() if fb else None, beide, ft.group("n").strip() if ft else None,
                               sc_meter(ms[0].group("a")), sc_meter(ms[0].group("b")), sc_laenge(teil)))
    rest_t = SC_ITEM_KM.sub("", t)
    if re.search(r"\bkm\b|\d,\d", rest_t):
        return None                                     # eine Kilometerangabe, die kein Abschnitt gelesen hat (etwa im gemeinsamen Kopf)
    return aus or None


@dataclass
class ScGrundlage:
    paragraph: str                                     # „98a“, „100“
    absatz: str                                        # „1“, „5b“
    stvo: tuple[str, int, int] | None                  # die Fundstelle der StVO, wie der Eingang sie nennt („BGBl. Nr. 159/1960“)
    fassung: tuple[str, int, int] | None               # „zuletzt geändert durch BGBl. I Nr. 52/2024“


def sc_grundlage(kopf: str) -> ScGrundlage | None:
    """Die Ermächtigung aus dem Eingang des Kopfs („Aufgrund § 98a Abs. 1 StVO 1960, BGBl. Nr. 159/1960, zuletzt geändert durch BGBl. I Nr. 52/2024, wird
    verordnet“); `None`, wo der Eingang nicht in dieser Form steht."""
    m = SC_INGRESS.search(" ".join(kopf.split()))
    if not m:
        return None
    r = m.group("r")
    fass = re.search(r"zuletzt geändert durch BGBl\. (?:(I{1,3}) )?Nr\. (\d+)/(\d{4})", r)
    st = re.search(r"BGBl\. Nr\. (\d+)/(\d{4})", r)
    return ScGrundlage(m.group("p"), m.group("a"), ("", int(st.group(1)), int(st.group(2))) if st else None,
                       (fass.group(1) or "", int(fass.group(2)), int(fass.group(3))) if fass else None)


def sc_ankuendigung(texte: list[str]) -> str | None:
    """Wie die Verordnung die Messstrecke bekannt macht: „sind anzukündigen“ (so § 98a Abs 4 StVO) oder „sind anzuzeigen“; `None`, wo keines steht."""
    for t in texte:
        if re.search(r"\bsind anzukündigen\b", t):
            return "ankuendigen"
        if re.search(r"\bsind anzuzeigen\b", t):
            return "anzeigen"
    return None


def sc_einrichtung(text: str) -> str | None:
    """Die technische Einrichtung im ersten Satz von § 1: „bildgebenden“, „bildverarbeitenden“ technischen Einrichtung oder „automatischen
    Geschwindigkeitsmesssystem“; `None`, wo keine genannt ist."""
    if re.search(r"bildgebenden technischen Einrichtung", text):
        return "bildgebend"
    if re.search(r"bildverarbeitenden technischen Einrichtung", text):
        return "bildverarbeitend"
    if re.search(r"automatischen Geschwindigkeitsmesssystem", text):
        return "messsystem"
    return None


def sc_datum(m: re.Match) -> str:
    return f"{int(m.group('j')):04d}-{int(m.group('m')) if m.group('m').isdigit() else NO_MONATE[m.group('m')]:02d}-{int(m.group('t')):02d}"


def sc_inkraft_text(texte: list[str]) -> str | None:
    """Der Tag, den die Verordnung für ihr eigenes Inkrafttreten nennt („Diese Verordnung tritt mit 16. Oktober 2015 in Kraft“, „… mit 24.8.2017 …“);
    `None`, wo keiner steht."""
    for t in texte:
        for muster in (SC_DATUM_WORT, SC_DATUM_ZIFFERN):
            m = re.search(r"Diese Verordnung tritt mit " + muster.pattern + r"\s+in Kraft", t)
            if m:
                return sc_datum(m)
    return None


@dataclass
class ScAusserKraft:
    mit_ablauf: str                                    # der Tag, mit dessen Ablauf die Verordnung (oder ein Teil) außer Kraft tritt
    teilweise: bool                                    # nur ein Teil („§ 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft“), nicht „Diese Verordnung“


def sc_ausser_kraft_text(texte: list[str]) -> ScAusserKraft | None:
    """Das Außerkrafttreten, das die Verordnung für sich selbst nennt („§ 1 Z 1 lit. a tritt mit Ablauf des 22. August 2021 außer Kraft“, „Diese
    Verordnung tritt mit Ablauf des … außer Kraft“): ein Satz mit „tritt mit Ablauf des <Tag> außer Kraft“, in dem keine BGBl.-Fundstelle steht
    (sonst hebt die Verordnung eine andere auf, `sc_aufhebungen`). `None`, wo keiner steht; bei mehreren der erste (die Gruppe hat nur einen Fall)."""
    for t in texte:
        for seg in re.split(r"(?<=aufgehoben\.)\s+|(?<=Kraft\.)\s+|;\s+|\s+(?=\(\d\)\s)", " ".join(t.split())):
            if "BGBl." in seg:
                continue
            for muster in (SC_DATUM_WORT, SC_DATUM_ZIFFERN):
                m = re.search(r"tritt mit Ablauf des " + muster.pattern + r"\s+außer Kraft", seg)
                if m:
                    return ScAusserKraft(sc_datum(m), "Diese Verordnung tritt mit Ablauf" not in seg)
    return None


@dataclass
class ScAufhebung:
    bgbl: tuple[str, int, int]
    mit_ablauf: str | None                             # „tritt mit Ablauf des 23.8.2017 außer Kraft“ (Tag, nach dessen Ablauf die Wirkung endet)


def sc_aufhebungen(texte: list[str]) -> list[ScAufhebung]:
    """Die Verordnungen, die diese aufhebt oder außer Kraft setzt („Die Section Control-Messstreckenverordnung …, BGBl. II Nr. 59/2013, wird aufgehoben“;
    „… BGBl. II Nr. 380/2016, tritt mit Ablauf des 23.8.2017 außer Kraft“). Die Fassung („in der Fassung … BGBl. II Nr. 429/2008“) zählt nicht als eigene."""
    aus: list[ScAufhebung] = []
    for t in texte:
        for seg in re.split(r"(?<=aufgehoben\.)\s+|(?<=Kraft\.)\s+|;\s+|\s+(?=\(\d\)\s)", " ".join(t.split())):
            if not re.search(r"aufgehoben|außer Kraft", seg):
                continue
            ab = None
            for muster in (SC_DATUM_WORT, SC_DATUM_ZIFFERN):
                m = re.search(r"mit Ablauf des " + muster.pattern + r"\s+außer Kraft", seg)
                if m:
                    ab = sc_datum(m)
            fass = seg.find("in der Fassung")
            for m in SC_BGBL.finditer(seg):
                if m.group(1) in (None, "II") and (fass < 0 or m.start() < fass):
                    aus.append(ScAufhebung((m.group(1) or "", int(m.group(2)), int(m.group(3))), ab))
    return aus


# Orte aus Titel und Text: Kurztitel und Langtitel („im Bereich Tunnel Wald-Pretallerkogel der A 9 …“), im Text die Anschlussstellen und Knoten.
SC_JAHR = re.compile(r"\b(?:19|20)\d{2}(?:-(?:19|20)\d{2})?\b")
SC_STRASSE_WEG = re.compile(r"(?<![\w.])[AS] ?\d{1,3}(?![\w])")
SC_LANG_REGION = re.compile(r"(?:im Bereich|im Abschnitt|auf dem Abschnitt)\s+(?P<r>.+?)(?=\s+(?:der|im Zuge der|auf der)\s+[AS]\s?\d|\s*\(Section|$)")
SC_TEXT_ORT = re.compile(r"(?<!Richtungsfahrbahn )(?<!Fahrtrichtung )\b(?P<a>Anschlussstelle|Knoten) (?P<n>" + _SC_NAME + r")(?=\s+(?:der|sowie|oder|und|bzw)\b|[,.]|\s*$)")


def sc_namen_aus(phrase: str) -> list[tuple[str, str]]:
    """Die Namen einer Ortsangabe als (Name, Art): ein Tunnel, eine Tunnelkette, ein Talübergang, eine Brücke oder Hochstraße ist ein Bauwerk (kein Ortsname),
    „Knoten X“ ein Knoten, „Anschlussstelle X“ eine Anschlussstelle, „Nordumfahrung X“ der Ort X, sonst ein Ort. Geteilt wird an „ – “ und an einem Bindestrich
    zwischen zwei Namen („Weibern-Haag“); nach „Tunnel“ und „Talübergang“ bleibt der Name ganz („Tunnel Wald-Pretallerkogel“)."""
    p = " ".join(phrase.split())
    if re.match(r"(?:Tunnel|Talübergang) ", p) and " – " not in p:
        teile = [p]
    else:
        teile = [x.strip() for x in re.split(r"\s[–-]\s|(?<=[a-zäöüß])-(?=[A-ZÄÖÜ])", p) if x.strip()]
    kette = p.startswith("Tunnelkette ")
    aus: list[tuple[str, str]] = []
    for t in teile:
        t = re.sub(r"(tunnel|brücke)s$", r"\1", t)
        m = re.match(r"(Knoten|Anschlussstelle) (.+)$", t)
        if (kette and t is teile[0]) or re.match(r"(?:Tunnelkette|Tunnel|Talübergang) ", t) or re.search(r"(?:tunnel|brücke|Brücke|Hochstraße)$", t):
            aus.append((t, "bauwerk"))
        elif m:
            aus.append((m.group(2), m.group(1).lower()))
        elif t.startswith("Nordumfahrung "):
            aus.append((t[len("Nordumfahrung "):], "ort"))
        else:
            aus.append((t, "ort"))
    return aus


def sc_orte(kurztitel: str, langtitel: str, p1: str) -> list[tuple[str, str, str]]:
    """Die Ortsangaben einer Verordnung als (Name, Art, Herkunft) mit Art „ort“, „knoten“, „anschlussstelle“, „bauwerk“ und Herkunft „titel“ oder „text“:
    aus dem Kurztitel (ohne Straße, Jahr, Phase), aus dem Langtitel („im Bereich …“) die ausführlicheren Namen („Haag am Hausruck“ für „Haag“) und fehlende,
    und aus dem Text von § 1 die Anschlussstellen und Knoten (nicht die Richtungen: „Richtungsfahrbahn Knoten Vösendorf“ ist keine Ortsangabe)."""
    kt = SC_PRAEFIX.sub("", " ".join(kurztitel.split()))
    kt = SC_STRASSE_WEG.sub("", SC_JAHR.sub("", re.sub(r"Phase \d", "", kt)))
    kt = re.sub(r"^(?:I|II)\s+|\s+(?:I|II)$", "", " ".join(kt.split()))
    kt = " ".join(w for w in kt.split() if w not in SC_BAUWERK_WEG)
    kurz = sc_namen_aus(kt) if kt else []
    lang: list[tuple[str, str]] = []
    m = SC_LANG_REGION.search(" ".join(langtitel.split()))
    if m:
        r = SC_STRASSE_WEG.sub("", SC_JAHR.sub("", m.group("r")))
        r = re.sub(r"^(?:des|der|eines|einem|einer)\s+", "", r.strip())
        r = re.sub(r"^Abschnitts?\s*", "", r)
        r = re.sub(r"^Knotens\s+", "Knoten ", r)
        r = re.sub(r"\s*(?:Autobahn|Schnellstraße|Nordbrücke)?\s*Phase \d$", "", r).strip()
        if r and not re.search(r"\b(?:Autobahn|Schnellstraße)\b", r):
            lang = sc_namen_aus(r)
    namen: list[tuple[str, str]] = []
    for k, art in kurz:
        voll = [x for x in lang if x[0].startswith(k + " ") or x[0] == k]
        namen.append(voll[0] if voll else (k, art))
    for l, art in lang:
        if not any(n == l or n.startswith(l + " ") or l.startswith(n + " ") for n, _ in namen):
            namen.append((l, art))
    aus: list[tuple[str, str, str]] = []
    for n, art in namen:
        if (n, art, "titel") not in aus:
            aus.append((n, art, "titel"))
    for tm in SC_TEXT_ORT.finditer(" ".join(p1.split())):
        n = tm.group("n").rstrip(".")
        if not any(a[0] == n for a in aus):
            aus.append((n, tm.group("a").lower(), "text"))
    return aus


@dataclass
class Sc:
    gesetzesnummer: str
    nor: str
    nors: list[str]
    titel: str
    nr: int
    jahr: int
    ausgabe: str | None
    inkraft: str
    inkraft_text: str | None
    ausser_kraft_text: ScAusserKraft | None
    grundlage: ScGrundlage | None
    einrichtung: str | None
    ankuendigung: str | None
    titel_strasse: tuple[str, int] | None
    strassen: list[tuple[str, int]] | None
    abschnitte: list[ScAbschnitt] | None
    ersetzt: list[ScAufhebung]
    orte: list[tuple[str, str, str]]
    geaendert_durch: str | None


def sc(q: Quelle, e: Eintrag, offen: list[str]) -> Sc:
    felder = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer)]
    kopf = [f for f in felder if f["bezeichnung"] == "§ 0"]
    if len(kopf) != 1:
        raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
    k0 = kopf[0]
    kd = kundmachung(k0["organ"])
    if kd is None or kd[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar oder nicht BGBl. II: {k0['organ']!r}")
    _, nr, jahr = kd
    rest = [f for f in felder if f["bezeichnung"] != "§ 0"]
    texte = {f["bezeichnung"]: no_koerper(q.text(f["nor"]), f["bezeichnung"]) for f in rest}
    if any(t is None for t in texte.values()):
        raise ValueError(f"{e.gesetzesnummer}: Wortlaut nicht lesbar")
    bodies = [texte[f["bezeichnung"]] or "" for f in rest]
    p1 = texte.get("§ 1") or ""
    b = q.bgbl_auth(str(nr), jahr, "II")
    ausgabe = b["Ausgabedatum"] if b is not None and b.get("Ausgabedatum") else None
    name = f"{e.gesetzesnummer} (BGBl. II Nr. {nr}/{jahr})"
    if ausgabe is None:
        offen.append(f"{name}: Tag der Ausgabe nicht im RIS (BGBl authentisch)")
    langtitel = re.sub(r"\s+", " ", k0["titel"].split("<br/>")[0].replace("\xa0", " "))
    strassen = sc_strassen(p1)
    abschnitte = sc_abschnitte(p1)
    v = Sc(e.gesetzesnummer, k0["nor"], [f["nor"] for f in rest], k0["kurztitel"], nr, jahr, ausgabe, k0["inkraft"], sc_inkraft_text(bodies), sc_ausser_kraft_text(bodies),
           sc_grundlage(q.text(k0["nor"])), sc_einrichtung(p1), sc_ankuendigung(bodies), sc_titel_strasse(k0["kurztitel"]), strassen, abschnitte,
           sc_aufhebungen([t for f, t in texte.items() if f != "§ 1" and t] + ([p1] if "Anm." in p1 else [])), sc_orte(k0["kurztitel"], langtitel, p1),
           k0["aenderung"])
    if v.geaendert_durch is not None:
        offen.append(f"{name}: geändert durch {v.geaendert_durch}: Wortlaut und Abschnitte aus der geänderten Fassung, nicht aus der Stammfassung")
    for feld, wert in (("Straße", v.strassen), ("Abschnitte", v.abschnitte), ("Eingang (§ 98a / § 100)", v.grundlage), ("technische Einrichtung", v.einrichtung),
                       ("Ankündigung der Messstrecke", v.ankuendigung)):
        if wert is None:
            offen.append(f"{name}: {feld} nicht sicher gelesen")
    return v


def lean_sc_bgbl(b: tuple[str, int, int]) -> str:
    return f"⟨BglTeil.{ {'': 'alt', 'I': 'i', 'II': 'ii'}[b[0]] }, {b[1]}, {b[2]}⟩"


def lean_sc_strasse(s: tuple[str, int]) -> str:
    return f"⟨.{'autobahn' if s[0] == 'A' else 'schnellstrasse'}, {s[1]}⟩"


def lean_sc_abschnitt(a: ScAbschnitt) -> str:
    return (f"⟨{lean_option_string(a.fahrbahn)}, {'true' if a.beide else 'false'}, {lean_option_string(a.fahrtrichtung)}, {a.beginn}, {a.ende}, "
            f"{lean_option_nat(a.laenge)}⟩")


def lean_sc_aufhebung(a: ScAufhebung) -> str:
    return f"⟨{lean_sc_bgbl(a.bgbl)}, {lean_datum(a.mit_ablauf)}⟩"


def lean_sc_ort(o: tuple[str, str, str]) -> str:
    return f"⟨{lean_string(o[0])}, .{o[1]}, .{o[2]}⟩"


def lean_sc_grundlage(g: ScGrundlage | None) -> str:
    if g is None:
        return "none"
    return (f"some ⟨{lean_string(g.paragraph)}, {lean_string(g.absatz)}, {'none' if g.stvo is None else 'some ' + lean_sc_bgbl(g.stvo)}, "
            f"{'none' if g.fassung is None else 'some ' + lean_sc_bgbl(g.fassung)}⟩")


def section_control_lean(q: Quelle, offen: list[str]) -> str:
    liste = [sc(q, e, offen) for e in eintraege("section-control")]
    liste.sort(key=lambda v: (v.inkraft, v.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.SectionControl\n\nnamespace AustrianLawLean.Gruppen.SectionControl\n\n",
         f"/-- Alle {len(liste)} Verordnungen im RIS-Bestand der Gruppe `section-control` (Typ V, Bund, Kurztitel mit ‚Section Control-Messstreckenverordnung‘), "
         "nach dem Inkrafttreten im RIS und der Gesetzesnummer geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Verordnung := [\n"]
    for i, v in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(v.titel)}, bgbl := ⟨BglTeil.ii, {v.nr}, {v.jahr}⟩,\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"bestimmungen := [{', '.join(lean_string(x) for x in v.nors)}],\n"
                 f"    ausgabe := {lean_datum(v.ausgabe)}, inkraft := {lean_datum_pflicht(v.inkraft)}, inkraftText := {lean_datum(v.inkraft_text)},\n"
                 f"    ausserKraftText := {'none' if v.ausser_kraft_text is None else 'some ⟨' + lean_datum_pflicht(v.ausser_kraft_text.mit_ablauf) + ', ' + ('true' if v.ausser_kraft_text.teilweise else 'false') + '⟩'},\n"
                 f"    grundlage := {lean_sc_grundlage(v.grundlage)},\n"
                 f"    einrichtung := {'none' if v.einrichtung is None else 'some .' + v.einrichtung}, "
                 f"ankuendigung := {'none' if v.ankuendigung is None else 'some .' + v.ankuendigung},\n"
                 f"    titelStrasse := {'none' if v.titel_strasse is None else 'some ' + lean_sc_strasse(v.titel_strasse)}, "
                 f"strassen := {lean_liste(v.strassen, lean_sc_strasse)},\n"
                 f"    abschnitte := {lean_liste(v.abschnitte, lean_sc_abschnitt)},\n"
                 f"    ersetzt := [{', '.join(lean_sc_aufhebung(a) for a in v.ersetzt)}],\n"
                 f"    orte := [{', '.join(lean_sc_ort(o) for o in v.orte)}],\n"
                 f"    geaendertDurch := {lean_option_string(v.geaendert_durch)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.SectionControl\n")
    return "".join(z)


# --- Gruppe: Markt- und Stadterhebungen ------------------------------------------------------------------------------------------

MS_LAND = {"Burgenland": "burgenland", "Salzburg": "salzburg", "Tirol": "tirol", "Vorarlberg": "vorarlberg"}
MS_STUFE = {"Marktgemeinde": "markt", "Markt": "markt", "Stadtgemeinde": "stadt", "Stadt": "stadt"}
MS_ART = {"Verordnung": "verordnung", "Kundmachung": "kundmachung", "Gesetz": "gesetz", "Beschluss": "beschluss"}
# Tag der Kundmachung der Burgenländischen Rechtsakte vor 2000: Das RIS führt für das Burgenland die Köpfe der Landesgesetzblätter erst ab 2000 (`Lgbl`).
# Der Titel jedes Rechtsakts im RIS verlinkt aber das gedruckte Stück (`apps.bgld.gv.at/…/N Stück JAHR LGBl a-b.pdf`, Bildscan ohne Textebene). Sein Kopf
# nennt „Ausgegeben und versendet am …“; das ist nach Art 35 Abs 2 Bgld. L-VG (alle Fassungen seit 4. 10. 1982: „herausgegeben und versendet“) der Tag
# der Kundmachung. Je Eintrag: Jahr, Stück, Ausgabetag, Nummern der Rechtsakte im Stück. Von Hand am gedruckten Stück gelesen (18. 12. 2026; 31 Stücke,
# 43 Rechtsakte); wo das RIS einen Tag führt, gilt dieser (`ms_kundmachung` fragt zuerst das RIS; keiner der 43 Rechtsakte hier hat einen Tag im RIS).
MS_BGLD_AUSGABE: list[tuple[int, int, str, list[int]]] = [
    (1964, 10, "1964-07-15", [19]), (1967, 7, "1967-07-18", [19]), (1971, 7, "1971-06-25", [20]), (1973, 3, "1973-02-20", [4, 5]),
    (1973, 7, "1973-03-28", [15, 16]), (1975, 6, "1975-04-24", [15]), (1977, 5, "1977-02-23", [10]), (1977, 7, "1977-04-14", [12, 13]),
    (1979, 14, "1979-04-20", [36]), (1979, 19, "1979-07-27", [47]), (1982, 3, "1982-01-25", [5, 6, 7]), (1983, 3, "1983-04-25", [8]),
    (1986, 5, "1986-02-03", [7]), (1986, 34, "1986-08-01", [59]), (1988, 19, "1988-05-11", [26]), (1990, 27, "1990-07-19", [46, 47, 48]),
    (1991, 40, "1991-08-01", [74]), (1991, 44, "1991-09-10", [79, 80, 81]), (1991, 47, "1991-10-02", [85, 86]), (1992, 27, "1992-06-09", [47]),
    (1992, 28, "1992-06-29", [48]), (1992, 43, "1992-09-22", [74, 75]), (1992, 44, "1992-10-05", [76]), (1993, 33, "1993-07-20", [63]),
    (1993, 39, "1993-10-06", [81]), (1993, 47, "1993-11-29", [95]), (1994, 11, "1994-03-17", [16]), (1997, 6, "1997-04-18", [16]),
    (1997, 9, "1997-05-26", [22, 23]), (1997, 14, "1997-07-07", [41]), (1998, 19, "1998-08-03", [51]),
]
MS_BGLD_TAG: dict[tuple[int, int], tuple[str, str]] = {
    (j, n): (tag, f"LGBl. Burgenland {j}, {stueck}. Stück (gedruckt; Kopf: Ausgegeben und versendet am)")
    for j, stueck, tag, nrn in MS_BGLD_AUSGABE for n in nrn}
# Schreibfehler des RIS, am gedruckten Landesgesetzblatt bestätigt (Seiten `site/ris-abweichungen/`): Name im Wortlaut des RIS → Name im Landesgesetzblatt.
# Der Wortlaut bleibt unverändert in `gemeinde`; die Lesart steht daneben (`lesarten`) und gilt für Doppelverleihungen, Stadt nach Markt und die Karte.
MS_LESARTEN: dict[str, list[tuple[str, str]]] = {
    "20000402": [("Sankt Martin im Burgenland", "Sankt Michael im Burgenland")],      # LGBl. Nr. 63/1993: „an die Gemeinde Sankt Michael im Burgenland“
    "20000410": [("Heiligekreuz im Lafnitztal", "Heiligenkreuz im Lafnitztal")],     # LGBl. Nr. 20/1971 § 1
    "20000412": [("St. Michael im Burgenland", "Sankt Michael im Burgenland")],       # LGBl. Nr. 12/1977: „Sankt Michael im Burgenland“ (Schreibweise)
}
_MS_MONAT = "|".join(NO_MONATE)
_MS_TAG = rf"(?:\d{{1,2}}\.\s*(?:{_MS_MONAT})\s+(?:18|19|20)\d{{2}}|\d{{1,2}}\.\s*\d{{1,2}}\.?\s*(?:18|19|20)\d{{2}})"
_MS_ANF = "[„\"“”]"       # Anführungszeichen, die das RIS nebeneinander führt („…“, „…”, "…")


def ms_datum(s: str) -> str | None:
    """`25. Jänner 2000`, `1.1.1971`, `01.03.2000` → ISO-Datum; None, wo der Text kein Datum ist."""
    s = s.strip()
    m = re.fullmatch(r"(\d{1,2})\.\s*(" + _MS_MONAT + r")\s+((?:18|19|20)\d{2})", s)
    if m:
        return f"{m.group(3)}-{NO_MONATE[m.group(2)]:02d}-{int(m.group(1)):02d}"
    m = re.fullmatch(r"(\d{1,2})\.\s*(\d{1,2})\.?\s*((?:18|19|20)\d{2})", s)        # „1.1 1971“: der Punkt fehlt im RIS-Text von LGBl. Nr. 4/1973
    if m:
        return f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}"
    return None


@dataclass
class MsVerleihung:
    gemeinde: str
    stufe: str                      # "markt" | "stadt"
    bezeichnung: str                # wörtlich: Marktgemeinde, Stadtgemeinde, Markt, Stadt
    vorher: str | None              # Stufe, die die Gemeinde nach dem Wortlaut schon hat
    weiter: bool
    bezirk: str | None


@dataclass
class MsGrundlage:
    ordnung: str                    # bgld1965, bgld2003, sbg1976, sbg1994, sbg2019, tgo2001, vbg1985
    paragraph: int
    absatz: int | None
    fundstelle: tuple[int, int | None] | None


@dataclass
class Ms:
    titel: str
    land: str
    art: str | None
    lgbl: tuple[int, int] | None
    gesetzesnummer: str
    nor: str
    nors: list[str]
    erlassen: str | None
    kundmachung: str | None
    kundmachung_beleg: str | None                   # woher der Tag der Kundmachung stammt (None, wo es keinen gibt)
    inkraft: str | None
    inkraft_text: tuple[str, str | None] | None      # ("am"|"rueckwirkend"|"folgetag"|"keine", Tag)
    titel_stufe: str | None
    titel_gemeinde: str | None
    grundlage: MsGrundlage | None
    lesarten: list[tuple[str, str]]                 # Name im RIS → Name im gedruckten Landesgesetzblatt (Schreibfehler des RIS)
    verleihungen: list[MsVerleihung]


def ms_ordnung(name: str, nr: int | None) -> str | None:
    """Die Gemeindeordnung nach ihrem Namen und der Nummer ihrer Fundstelle im Eingang."""
    n = name.strip()
    if re.search(r"Gemeindegesetz", n):
        return "vbg1985"
    if re.search(r"Salzburger Gemeindeordnung 1976", n):
        return "sbg1976"
    if re.search(r"Salzburger Gemeindeordnung 1994", n):
        return "sbg1994"
    if re.search(r"Salzburger Gemeindeordnung 2019", n):
        return "sbg2019"
    if re.search(r"(?:Gemeindeordnung|GemO) 2003", n):
        return "bgld2003"
    if re.search(r"[Bb]urgenländischen Gemeindeordnung$", n) and nr == 37:      # die von 1965 nur mit ihrer Fundstelle: die Eingänge nennen sonst eine ältere (Mogersdorf 1964)
        return "bgld1965"
    return None


MS_EINGANG = re.compile(r"(?:(?:Auf ?[Gg]rund|Gemäß) des|Gemäß) § (?P<p>\d+) (?:Abs\.? ?|Absatz )(?P<a>\d+) (?:der|des) (?P<n>[^,]+?)"
                        r"(?:,\s*LGB[Ll]\.? ?Nr\.? ?(?P<nr>\d+)(?:/(?P<j>\d{4}))?|(?= wird))")


def ms_eingang(texte: list[str], offen: list[str], gnr: str) -> MsGrundlage | None:
    """Die Rechtsgrundlage laut Eingang aus Präambel und Text. Ohne „§ … Abs … der …“ im Text: None (kein Eingang). Mit „Grund des §“, aber ohne
    erkannte Gemeindeordnung: None und ein Vermerk in `offen`."""
    t = " ".join(texte)
    ms = list(MS_EINGANG.finditer(t))
    if len({(m.group("p"), m.group("a"), m.group("n"), m.group("nr"), m.group("j")) for m in ms}) > 1:
        offen.append(f"{gnr}: mehrere Eingänge, nicht gelesen")
        return None
    if not ms:
        if re.search(r"(?:(?:Auf ?[Gg]rund|Gemäß) des|Gemäß) §", t):
            offen.append(f"{gnr}: Eingang nicht gelesen")
        return None
    m = ms[0]
    o = ms_ordnung(m.group("n"), int(m.group("nr")) if m.group("nr") else None)
    if o is None:
        offen.append(f"{gnr}: Gemeindeordnung im Eingang nicht erkannt ({m.group('n')})")
        return None
    return MsGrundlage(o, int(m.group("p")), int(m.group("a")),
                       (int(m.group("nr")), int(m.group("j")) if m.group("j") else None) if m.group("nr") else None)


def ms_inkraft_text(texte: list[str], offen: list[str], gnr: str) -> tuple[str, str | None] | None:
    """Was der Wortlaut über das Inkrafttreten sagt (`("am", Tag)`, `("rueckwirkend", Tag)`, `("folgetag", None)`, `("keine", None)`);
    None, wo der Text Kraft oder Wirksamkeit nennt, ohne dass ein Muster trifft (nicht gelesen)."""
    t = " ".join(texte)
    funde: set[tuple[str, str | None]] = set()
    for m in re.finditer(rf"rückwirkend mit ({_MS_TAG}) in Kraft", t):
        funde.add(("rueckwirkend", ms_datum(m.group(1))))
    for m in re.finditer(rf"(?<!rückwirkend )(?:tritt|treten) (?:mit|am) (?:dem )?({_MS_TAG}) in Kraft", t):
        funde.add(("am", ms_datum(m.group(1))))
    for m in re.finditer(rf"mit Wirksamkeit vom ({_MS_TAG})", t):
        funde.add(("am", ms_datum(m.group(1))))
    if re.search(r"(?:mit dem der Kundmachung folgenden Tag|mit dem Ablauf des Tages der Kundmachung) in Kraft", t):
        funde.add(("folgetag", None))
    if len(funde) == 1:
        f = next(iter(funde))
        if f[0] == "folgetag" or f[1]:
            return f
    if not funde and not re.search(r"Kraft|Wirksamkeit|wirksam", t):
        return ("keine", None)
    offen.append(f"{gnr}: Inkrafttreten im Wortlaut nicht gelesen")
    return None


def ms_titel_stufe(titel: str) -> str | None:
    """Die Stufe, die der Titel verleiht: `Bezeichnung „Marktgemeinde“` / `zum Markt erklärt` / `zur Stadt erhoben` / `Bezeichnung „Stadtgemeinde“ verliehen`."""
    m = re.search(rf"Bezeichnung\s*{_MS_ANF}?(Marktgemeinde|Stadtgemeinde){_MS_ANF}?", titel)
    if m:
        return MS_STUFE[m.group(1)]
    if re.search(r"zum Markt erklärt|Erklärung der Gemeinde .+ zum Markt", titel):
        return "markt"
    if re.search(r"zur Stadt erhoben", titel):
        return "stadt"
    return None


def ms_titel_gemeinde(titel: str) -> str | None:
    """Die Gemeinde im Titel (`an die Gemeinde X`, `Erklärung der Gemeinde X zum Markt`, `die Gemeinde X zum Markt erklärt`, `die Marktgemeinde X zur Stadt erhoben`,
    `der Marktgemeinde X die Bezeichnung …`); None bei mehreren Gemeinden."""
    t = re.sub(r"\s+StF\.?:.*$", "", titel)
    for muster in (r"(?:an|für) (?:die|den) (?:Marktgemeinde |Gemeinde )(?P<n>.+?)\.?$",
                   r"Erklärung der Gemeinde (?P<n>.+?) zum Markt",
                   r"(?:die|der) (?:Marktgemeinde|Gemeinde) (?P<n>.+?) (?:zum Markt erklärt|zur Stadt erhoben|die Bezeichnung)"):
        m = re.search(muster, t)
        if m:
            return m.group("n").strip()
    return None


MS_V1 = re.compile(rf"(?:Der|Die|Dem|Den) (?:Marktgemeinde |Gemeinde )?(?P<g>[^„\"“”]+?) (?:wird|wir) (?:das Recht zur Führung der Bezeichnung|die Bezeichnung) "
                   rf"{_MS_ANF}(?P<b>Marktgemeinde|Stadtgemeinde){_MS_ANF} verliehen")
MS_V1B = re.compile(rf"wird (?:der|die|dem) (?:Marktgemeinde |Gemeinde )(?P<g>[^„\"“”]+?) das Recht zur Führung der Bezeichnung {_MS_ANF}(?P<b>Marktgemeinde|Stadtgemeinde){_MS_ANF} verliehen")
MS_V2 = re.compile(r"Die Gemeinde (?P<g>.+?) im politischen Bezirk (?P<z>.+?) wird zum Markt erklärt")
MS_V3 = re.compile(r"die Gemeinde (?P<g>.+?), politischer Bezirk (?P<z>.+?), zum Markt erklärt")
MS_V4 = re.compile(r"Die Marktgemeinde (?P<g>.+?), politischer Bezirk (?P<z>.+?), wird mit Wirksamkeit vom " + _MS_TAG + " zur Stadt erhoben")
MS_V5 = re.compile(rf"Nachstehende[n]? Gemeinden? wird das Recht zur Führung der Bezeichnung {_MS_ANF}(?P<b>Marktgemeinde|Stadtgemeinde){_MS_ANF} weiterverliehen")
MS_V6 = re.compile(rf"Der Gemeinde (?P<g>.+?) wird das Recht zur Führung der Bezeichnung {_MS_ANF}(?P<b>Marktgemeinde|Stadtgemeinde){_MS_ANF} weiterverliehen")


def ms_verleihungen(land: str, absaetze: list[str], offen: list[str], gnr: str) -> list[MsVerleihung]:
    """Die Verleihungen laut Wortlaut (Absätze der Dokumente `§ 1` bzw. `Art. 1`). Passt kein Muster, ist die Liste leer (nicht gelesen)."""
    t = " ".join(absaetze)
    mm = MS_V5.search(t)
    if mm:      # Weiterverleihung an mehrere Gemeinden: je Gemeinde ein Absatz, „Bezirk X:“ als Überschrift
        aus: list[MsVerleihung] = []
        bezirk: str | None = None
        gesehen = False
        for a in absaetze:
            a = a.strip()
            if MS_V5.search(a):
                gesehen = True
                continue
            if not gesehen or not a:
                continue
            if re.match(r"(?:§|Art\.)\s*\d+\.?(?:\s|$)", a):       # die Überschrift des nächsten Paragraphen: die Liste ist zu Ende
                break
            b = re.fullmatch(r"Bezirk (.+?):?", a)
            if b:
                bezirk = b.group(1).strip()
                continue
            aus.append(MsVerleihung(a, MS_STUFE[mm.group("b")], mm.group("b"), None, True, bezirk))
        return aus
    for rx, wort, vorher_aus_text in ((MS_V6, None, False), (MS_V1, None, True), (MS_V1B, None, True)):
        m = rx.search(t)
        if m:
            b = m.group("b")
            vorher = "markt" if vorher_aus_text and re.search(r"(?:Der|Die|Dem|Den) Marktgemeinde ", m.group(0)) else None
            if rx is MS_V1B and re.search(r"(?:der|die|dem) Marktgemeinde ", m.group(0)):
                vorher = "markt"
            return [MsVerleihung(m.group("g").strip(), MS_STUFE[b], b, vorher, rx is MS_V6, None)]
    m = MS_V2.search(t) or MS_V3.search(t)
    if m:
        return [MsVerleihung(m.group("g").strip(), "markt", "Markt", None, False, m.group("z").strip())]
    m = MS_V4.search(t)
    if m:
        return [MsVerleihung(m.group("g").strip(), "stadt", "Stadt", "markt", False, m.group("z").strip())]
    offen.append(f"{gnr}: Verleihung im Wortlaut nicht gelesen")
    return []


def ms_kundmachung(q: Quelle, land: str, lgbl: tuple[int, int] | None, offen: list[str], gnr: str) -> tuple[str | None, str | None]:
    """Der Tag der Kundmachung (Ausgabetag des Landesgesetzblatts) und sein Beleg. Erstens aus dem RIS (`Lgbl`, `LgblAuth`), nur wo alle Treffer des Landes
    mit dieser Nummer dieselbe Fundstelle und denselben Tag haben; sonst im Burgenland vor 2000 aus dem Kopf des gedruckten Stücks (`MS_BGLD_TAG`);
    sonst (None, None): Lücke, im Bericht."""
    if lgbl is None:
        return None, None
    nr, jahr = lgbl
    treffer = q.lgbl_kundmachung(land, nr, jahr)
    tage = {t[1] for t in treffer if t[1] and re.search(rf"\bNr\.? ?{nr}/{jahr}\b", t[2])}
    if len(tage) == 1:
        return next(iter(tage)), "RIS (Lgbl)"
    if len(tage) > 1:
        offen.append(f"{gnr}: LGBl. Nr. {nr}/{jahr}: mehrere Tage der Kundmachung im RIS ({sorted(tage)})")
        return None, None
    if land == "Burgenland" and (jahr, nr) in MS_BGLD_TAG:
        return MS_BGLD_TAG[(jahr, nr)]
    return None, None


def ms(q: Quelle, e: Eintrag, offen: list[str]) -> Ms:
    land = e.land or ""
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer, land)]
    urls = {doc_felder(d)["nor"]: ris.html_url(d) for d in q.bestimmungen(e.gesetzesnummer, land)}
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    rumpf = [d for d in docs if d["bezeichnung"] != "§ 0"]
    if len(kopf) != 1 or not rumpf:
        raise ValueError(f"{e.gesetzesnummer}: Kopf oder Wortlaut fehlt")
    k = kopf[0]
    bk = q.bloecke(k["nor"], urls[k["nor"]])
    lang = [a for a in bk.get("Langtitel", []) if not a.startswith("StF")]
    titel = " ".join(lang)
    art_m = re.match(r"(Verordnung|Kundmachung|Gesetz|Beschluss)\b", titel)
    erl_m = re.search(rf"\bvom ({_MS_TAG})", titel)
    org = re.search(r"Nr\.? ?(\d+)/(\d{4})", k["organ"])
    lgbl = (int(org.group(1)), int(org.group(2))) if org else None
    if lgbl is None:
        offen.append(f"{e.gesetzesnummer}: Fundstelle nicht gelesen ({k['organ']!r})")
    texte: list[str] = []
    inkraft: str | None = k["inkraft"]
    for d in sorted(rumpf, key=lambda x: x["nor"]):
        b = q.bloecke(d["nor"], urls[d["nor"]])
        texte += b.get("Text", [])
        inkraft = inkraft or d["inkraft"]
    pre = bk.get("Präambel/Promulgationsklausel", [])
    gnr = e.gesetzesnummer
    kund, kund_beleg = ms_kundmachung(q, land, lgbl, offen, gnr)
    # Der Titel im Lean-Code hat nur gerade Anführungszeichen: die Zitatprüfung (`tools/zitate.py`) liest „…“ als Zitat.
    return Ms(
        titel=re.sub(r"[„“”]", '"', k["kurztitel"].replace("\r\n", " ")).strip(), land=land, art=MS_ART[art_m.group(1)] if art_m else None, lgbl=lgbl,
        gesetzesnummer=gnr, nor=k["nor"], nors=[d["nor"] for d in sorted(rumpf, key=lambda x: x["nor"])],
        erlassen=ms_datum(erl_m.group(1)) if erl_m else None, kundmachung=kund, kundmachung_beleg=kund_beleg, inkraft=inkraft,
        inkraft_text=ms_inkraft_text(texte, offen, gnr), titel_stufe=ms_titel_stufe(titel), titel_gemeinde=ms_titel_gemeinde(titel),
        grundlage=ms_eingang(pre + texte, offen, gnr), lesarten=MS_LESARTEN.get(gnr, []), verleihungen=ms_verleihungen(land, texte, offen, gnr))


def lean_ms_lgbl(x: tuple[int, int | None]) -> str:
    return f"⟨{x[0]}, {lean_option_nat(x[1])}⟩"


def lean_ms_inkraft(t: tuple[str, str | None] | None) -> str:
    if t is None:
        return "none"
    if t[0] in ("am", "rueckwirkend"):
        return f"some (.{t[0]} {lean_datum_pflicht(t[1])})"
    return f"some .{t[0]}"


def lean_ms_grundlage(g: MsGrundlage | None) -> str:
    if g is None:
        return "none"
    return (f"some ⟨.{g.ordnung}, {g.paragraph}, {lean_option_nat(g.absatz)}, "
            f"{'none' if g.fundstelle is None else 'some ' + lean_ms_lgbl(g.fundstelle)}⟩")


def lean_ms_lesarten(l: list[tuple[str, str]]) -> str:
    return "[" + ", ".join(f"({lean_string(a)}, {lean_string(b)})" for a, b in l) + "]"


def lean_ms_verleihung(v: MsVerleihung) -> str:
    return (f"⟨{lean_string(v.gemeinde)}, .{v.stufe}, {lean_string(v.bezeichnung)}, {'none' if v.vorher is None else 'some .' + v.vorher}, "
            f"{'true' if v.weiter else 'false'}, {lean_option_string(v.bezirk)}⟩")


def markt_stadt_lean(q: Quelle, offen: list[str]) -> str:
    liste = [ms(q, e, offen) for e in eintraege("markt-stadterhebung")]
    liste.sort(key=lambda v: (list(MS_LAND).index(v.land), v.erlassen or "", v.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.MarktStadt\n\nnamespace AustrianLawLean.Gruppen.MarktStadt\n\n",
         f"/-- Alle {len(liste)} Rechtsakte im konsolidierten Landesrechtsbestand des RIS (‚LrKons‘; Burgenland, Salzburg, Tirol, Vorarlberg), nach Land, Tag der Erlassung und Gesetzesnummer geordnet; "
         "die Landesgesetzblätter anderer Länder (‚Lgbl‘) sind nicht Teil der Gruppe. "
         "Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Rechtsakt := [\n"]
    for i, v in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(v.titel)}, land := .{MS_LAND[v.land]}, art := .{v.art},\n"
                 f"    lgbl := {'none' if v.lgbl is None else 'some ' + lean_ms_lgbl(v.lgbl)},\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"bestimmungen := [{', '.join(lean_string(x) for x in v.nors)}],\n"
                 f"    erlassen := {lean_datum(v.erlassen)}, kundmachung := {lean_datum(v.kundmachung)}, kundmachungBeleg := {lean_option_string(v.kundmachung_beleg)}, "
                 f"inkraft := {lean_datum(v.inkraft)},\n"
                 f"    inkraftText := {lean_ms_inkraft(v.inkraft_text)},\n"
                 f"    titelStufe := {'none' if v.titel_stufe is None else 'some .' + v.titel_stufe}, titelGemeinde := {lean_option_string(v.titel_gemeinde)},\n"
                 f"    grundlage := {lean_ms_grundlage(v.grundlage)}, lesarten := {lean_ms_lesarten(v.lesarten)},\n"
                 f"    verleihungen := [{', '.join(lean_ms_verleihung(x) for x in v.verleihungen)}] }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.MarktStadt\n")
    return "".join(z)


# --- Gruppe: Gemeindewappen und Gemeindefarben in Niederösterreich ---------------------------------------------------------------

GW_AKT = {"verliehen": "verliehen", "bestaetigt": "bestaetigt", "bestaetigtGebessert": "bestaetigtGebessert"}
GW_BEZEICHNUNG = {"Gemeinde": "gemeinde", "Marktgemeinde": "markt", "Stadtgemeinde": "stadt"}
_GW_ANF = "[“”„\"‚‘]"
_GW_TAG = _MS_TAG
_GW_BEZ = r"(?:Marktgemeinde|Stadtgemeinde|Gemeinde)"
_GW_BEZIRK = r"(?:politischer Bezirk|politischen Bezirk|Verwaltungsbezirk|Bezirk)"
GW_ORGAN = re.compile(r"(?:Niederösterreichische|NÖ) Landesregierung")
GW_BESCHEID = re.compile(rf"[Bb]escheid vom ({_GW_TAG})")
GW_ABSATZ = re.compile(r"§ 4(?:\s+Abs\.?\s*(\d+))?")
GW_GEMEINDE_BEZIRK = re.compile(rf"(?:der|dem|die|den) (?P<b>{_GW_BEZ}) (?P<g>[^,:]+?),\s*{_GW_BEZIRK} (?P<z>[^,:]+?)(?:[,:]| das nachstehend)")
GW_GEMEINDE_OHNE = re.compile(rf"(?:der|dem|die|den) (?P<b>{_GW_BEZ}) (?P<g>[^,:]+?)(?: das| bestätigt| hat| gemäß|,)")
GW_GEMEINDE_FARBEN = re.compile(rf"vom Gemeinderat (?:der|des) (?P<b>{_GW_BEZ}) (?P<g>.+?)(?: festgesetzten| beschlossenen| festgesetzen| genehmigten|\s+“)")
GW_FARBEN = re.compile(rf"Gemeindefarben (?:sind )?{_GW_ANF}(?P<f>[^“”„\"‚‘]+){_GW_ANF}")
GW_TITEL_AKT = re.compile(r"über die (?P<a>Verleihung|Bestätigung und Besserung|Bestätigung|Bildung|Änderung) (?:eines |des )(?:gebesserten )?(?:Gemeinde)?[Ww]appens")
GW_TITEL_AKT2 = re.compile(r"^(?:Kundmachung(?: der NÖ Landesregierung)?(?: vom [^ ]+ \S+ \d{4})?) über die Verleihung eines Wappens an")
GW_TITEL_GEMEINDE = re.compile(rf"(?:für die|an die|der) (?P<b>{_GW_BEZ}) (?P<g>[^,]+?)(?: und (?:die )?Genehmigung der Gemeindefarben)?(?:, {_GW_BEZIRK} .+)?$")
GW_FRUEHER = re.compile(rf"mit Bescheid[^,]*? vom ({_GW_TAG})[^.]*? verliehene")
GW_FUNDSTELLE_LOSE = re.compile(r"^LGBl\. (\d{3,4})/(\d+)-(\d+)$")
GW_FUNDSTELLE_NR = re.compile(r"^LGBl\. Nr\. (\d+)/(\d{4})$")


@dataclass
class Gw:
    titel: str                                   # Kurztitel des RIS
    gesetzesnummer: str
    nor: str
    nors: list[str]
    fundstelle: tuple[str, int, int, int | None] | None    # ("lose", Gliederungszahl, laufende Nummer, Stufe) oder ("nr", Nummer, Jahr, None)
    titel_tag: str | None                        # Tag im Langtitel („Kundmachung der NÖ Landesregierung vom …“)
    bescheid: str | None                         # Tag des Bescheids laut Wortlaut
    organ: bool                                  # der Wortlaut nennt die Landesregierung als Organ
    kundmachung: str | None
    kundmachung_beleg: str | None
    inkraft: str | None
    gemeinde: str                                # wie im Wortlaut (sonst Titel)
    gemeinde_titel: str | None                   # Gemeinde im Langtitel
    bezeichnung: str | None                      # gemeinde | markt | stadt (laut Wortlaut)
    bezirk: str | None
    wappen_akt: str | None                       # verliehen | bestaetigt | bestaetigtGebessert
    titel_akt: str | None                        # dasselbe laut Langtitel
    wappen_eingang: tuple[str | None, int | None, bool] | None    # (Ordnung, Absatz, sinngemäß)
    beschreibung: str | None
    farben_akt: str | None                       # genehmigt | abgeleitet
    farben_eingang: tuple[str | None, int | None, bool] | None
    farben: str | None
    farben_gemeinderat: bool = False             # der Farbensatz nennt den Gemeinderat als den, der die Farben festgesetzt hat („die vom Gemeinderat … festgesetzten Gemeindefarben“)
    kund_eingang: tuple[str | None, int | None, bool] | None = None    # der Eingang der Kundmachung („verlautbart gemäß § 4 Abs. 2 …“, Präambel)
    zusatz: str | None = None                    # weiterer Absatz zwischen Beschreibung und Farben (Änderung eines Wappens), wörtlich
    gemeinde_status: str = "unbekannt"           # heute | frueher | umbenannt | unbekannt (Gemeindeliste Statistik Austria, `gesetzesgruppen.gw_suchen`)
    ort: str = ""                                # Name der Gemeinde nach dem Kurztitel
    titel_vor: str = ""                          # der Teil des Kurztitels vor diesem Namen
    stueck: str | None = None                    # Stücknummer (auch mit Buchstaben, ‚22b‘) des Landesgesetzblatts (LgblNO), wo das RIS sie führt
    frueherer_bescheid: str | None = None        # Tag des Bescheids eines früheren Wappens, das der Zusatz nennt („das mit Bescheid … vom 14. April 1982 verliehene Gemeindewappen“)
    umbenennung: tuple[str, int, int, str] | None = None    # (neuer Name, LGBl-Nummer, Jahr, Inkrafttreten): Umbenennung der Gemeinde nach der Kundmachung


def gw_ordnung(t: str) -> str | None:
    """Die Gemeindeordnung, die der Wortlaut nennt: 1965 (LGBl. Nr. 369/1965) oder 1973 (‚Gemeindeordnung 1973‘ oder LGBl. 1000-…, die Gliederungszahl der Gemeindeordnung 1973)."""
    if re.search(r"369/1965|Gemeindeordnung(?:,)? LGBl\.?\s*(?:Nr\.?)?\s*369", t):
        return "noe1965"
    if re.search(r"Gemeindeordnung 1973|LGBl\. 1000", t):
        return "noe1973"
    return None


def gw_eingang(t: str, offen: list[str], gnr: str) -> tuple[str, int | None, bool] | None:
    """(Ordnung, Absatz des § 4, ‚in sinngemäßer Anwendung‘) aus einem Satz des Wortlauts; None, wo der Satz keinen § 4 nennt. Die Ordnung ist None, wo der Satz sie nur als
    ‚NÖ Gemeindeordnung‘ ohne Jahr und ohne Fundstelle nennt (nicht geraten; das Schema liest sie dann aus dem ersten Satz derselben Kundmachung)."""
    o = gw_ordnung(t)
    m = GW_ABSATZ.search(t)
    if m is None:
        return None
    return (o, int(m.group(1)) if m.group(1) else None, bool(re.search(r"sinngemäßer Anwendung|gemäßer Anwendung", t)))


def gw_text(s: str | None) -> str | None:
    """Anführungszeichen im Text der Instanz gerade (die Zitatprüfung `tools/zitate.py` liest „…“ als Zitat einer Norm); der Wortlaut sonst unverändert."""
    return None if s is None else re.sub(r"[„“”]", '"', s)


def gw_beschreibung(absaetze: list[str]) -> str | None:
    """Die Beschreibung des Wappens: der Absatz nach dem Verleihungssatz, ohne die Anführungszeichen des RIS (wörtlich, keine Deutung); None, wo der Wortlaut weniger
    als zwei Absätze hat (Verleihungssatz, Beschreibung; ohne Farben, wenn nur das Wappen verliehen wird) oder mehr als vier (Verleihungssatz, Beschreibung, weiterer Absatz, Farben)."""
    if len(absaetze) not in (2, 3, 4):
        return None
    b = absaetze[1].strip()
    b = re.sub(rf"^{_GW_ANF}\s*", "", b)
    b = re.sub(rf"\s*{_GW_ANF}(\.?)$", r"\1", b)     # das schließende Anführungszeichen, auch wo der Punkt dahinter steht („… wird”.“)
    return b or None


def gw(q: Quelle, e: Eintrag, offen: list[str], orte=None) -> Gw:
    land = e.land or ""
    docs = [doc_felder(d) for d in q.bestimmungen(e.gesetzesnummer, land)]
    urls = {doc_felder(d)["nor"]: ris.html_url(d) for d in q.bestimmungen(e.gesetzesnummer, land)}
    kopf = [d for d in docs if d["bezeichnung"] == "§ 0"]
    rumpf = [d for d in docs if d["bezeichnung"] != "§ 0"]
    gnr = e.gesetzesnummer
    if len(kopf) != 1 or not rumpf:
        raise ValueError(f"{gnr}: Kopf oder Wortlaut fehlt")
    k = kopf[0]
    bk = q.bloecke(k["nor"], urls[k["nor"]])
    lang = " ".join(a for a in bk.get("Langtitel", []) if not a.startswith("StF"))
    texte: list[str] = []
    inkraft: str | None = k["inkraft"]
    for d in sorted(rumpf, key=lambda x: x["nor"]):
        texte += q.bloecke(d["nor"], urls[d["nor"]]).get("Text", [])
        inkraft = inkraft or d["inkraft"]
    fs = None
    m = GW_FUNDSTELLE_LOSE.match(k["organ"].strip())
    if m:
        fs = ("lose", int(m.group(1)), int(m.group(2)), int(m.group(3)))
    m = GW_FUNDSTELLE_NR.match(k["organ"].strip())
    if m:
        fs = ("nr", int(m.group(1)), int(m.group(2)), None)
    if fs is None:
        offen.append(f"{gnr}: Fundstelle nicht gelesen ({k['organ']!r})")
    kund, beleg, stueck = (None, None, None)
    if fs is not None and fs[0] == "nr":
        treffer = q.lgbl_kundmachung(land, fs[1], fs[2])
        tage = {t[1] for t in treffer if t[1] and re.search(rf"\bNr\.? ?{fs[1]}/{fs[2]}\b", t[2])}
        if len(tage) == 1:
            kund, beleg = next(iter(tage)), "RIS (LgblAuth)"
        elif len(tage) > 1:
            offen.append(f"{gnr}: LGBl. Nr. {fs[1]}/{fs[2]}: mehrere Tage der Kundmachung im RIS ({sorted(tage)})")
    elif fs is not None:
        gz = f"{fs[1]}/{fs[2]}-{fs[3]}"
        treffer = [x for x in q.lgblno_wappen() if x["gliederung"] == gz]
        if len(treffer) == 1 and treffer[0]["ausgabe"]:
            kund, beleg = treffer[0]["ausgabe"], "RIS (LgblNO)"
            stueck = treffer[0]["stueck"] or None
        elif len(treffer) > 1:
            offen.append(f"{gnr}: LGBl. {gz}: mehrere Treffer im RIS (LgblNO)")
        else:
            offen.append(f"{gnr}: LGBl. {gz}: kein Ausgabetag im RIS (LgblNO), Tag der Kundmachung bleibt none")
    farben_nur = len(texte) == 1 and bool(GW_FARBEN.search(texte[0]))          # nur die Gemeindefarben werden genehmigt (kein Wappen im Wortlaut)
    wappen_nur = len(texte) == 2 and not GW_FARBEN.search(texte[1])             # nur das Wappen wird verliehen (Verleihungssatz und Beschreibung)
    t0 = texte[0] if texte else ""
    t2 = texte[0] if farben_nur else texte[-1] if len(texte) > 2 else texte[1] if len(texte) == 2 and not wappen_nur else ""
    titel_m = GW_TITEL_GEMEINDE.search(lang)
    titel_tag_m = re.search(rf"\bvom ({_GW_TAG})", lang)
    bm = GW_BESCHEID.search(t0)
    gm = GW_GEMEINDE_BEZIRK.search(t0) or GW_GEMEINDE_OHNE.search(t0)
    gf = GW_GEMEINDE_FARBEN.search(t2)
    vorn = re.sub(r"^Wappen Gemeindefarben ", "", k["kurztitel"].replace("\r\n", " ")).strip()
    if gm:
        gemeinde, bez, bezirk = gm.group("g").strip(), GW_BEZEICHNUNG[gm.group("b")], (gm.groupdict().get("z") or "").strip() or None
    elif gf:
        gemeinde, bez, bezirk = gf.group("g").strip(), GW_BEZEICHNUNG[gf.group("b")], None
    elif titel_m:
        gemeinde, bez, bezirk = titel_m.group("g").strip(), GW_BEZEICHNUNG[titel_m.group("b")], None
    else:
        gemeinde, bez, bezirk = vorn, None, None
        offen.append(f"{gnr}: Gemeinde im Wortlaut nicht gelesen")
    if farben_nur:
        akt = None
    elif re.search(r"bestätigt", t0):
        akt = "bestaetigtGebessert" if "Besserung" in t0 else "bestaetigt"
    elif re.search(r"verliehen", t0):
        akt = "verliehen"
    else:
        akt = None
        offen.append(f"{gnr}: Art des Wappenakts im Wortlaut nicht gelesen")
    ta = GW_TITEL_AKT.search(lang)
    titel_akt = ({"Verleihung": "verliehen", "Bestätigung": "bestaetigt", "Bestätigung und Besserung": "bestaetigtGebessert", "Bildung": "gebildet",
                  "Änderung": "geaendert"}[ta.group("a")] if ta
                 else "verliehen" if GW_TITEL_AKT2.search(lang) else None)
    fm = GW_FARBEN.search(t2) if t2 else None
    farben_akt = ("abgeleitet" if re.search(r"abgeleiteten Gemeindefarben", t2) else "genehmigt" if re.search(r"genehmigt", t2) else None) if fm else None
    wappen_eingang = None if farben_nur else gw_eingang(t0, offen, gnr)
    farben_eingang = gw_eingang(t2, offen, gnr) if t2 else None
    praeambel = " ".join(bk.get("Präambel/Promulgationsklausel", []))
    kund_eingang = gw_eingang(praeambel, offen, gnr) if praeambel else None
    zusatz = " ".join(texte[2:-1]) if len(texte) == 4 else None
    if len(texte) not in (3, 4) and not (farben_nur or wappen_nur):
        offen.append(f"{gnr}: Wortlaut hat {len(texte)} Absätze statt 3 oder 4, Beschreibung und Farben nicht gelesen")
    if "§ 4" in t0 and not farben_nur and wappen_eingang is None:
        offen.append(f"{gnr}: Eingang im ersten Absatz nicht gelesen")
    if "§ 4" in t2 and farben_eingang is None:
        offen.append(f"{gnr}: Eingang im Farbensatz nicht gelesen")
    if praeambel and kund_eingang is None:
        offen.append(f"{gnr}: Eingang der Kundmachung nicht gelesen")
    frueher_m = GW_FRUEHER.search(zusatz) if zusatz else None
    titel_ganz = re.sub(r"[„“”]", '"', k["kurztitel"].replace("\r\n", " ")).strip()
    vor, ort = gw_titel_teile(titel_ganz)
    status = "unbekannt"
    if orte is not None:
        status = gw_gemeinde_status(orte, ort, gemeinde)
    umb = GW_UMBENENNUNG.get(ort)
    if status == "umbenannt" and umb is None:
        status = "frueher"
    if umb is not None and status != "umbenannt":
        offen.append(f"{gnr}: {ort}: Umbenennung in der Tafel, aber die Gemeindeliste kennt sie nicht als Umbenennung (Status {status})")
    return Gw(titel=titel_ganz, gesetzesnummer=gnr, nor=k["nor"], ort=ort, frueherer_bescheid=ms_datum(frueher_m.group(1)) if frueher_m else None, titel_vor=vor, stueck=stueck, umbenennung=umb if status == "umbenannt" else None,
              nors=[d["nor"] for d in sorted(rumpf, key=lambda x: x["nor"])], fundstelle=fs,
              titel_tag=ms_datum(titel_tag_m.group(1)) if titel_tag_m else None, bescheid=ms_datum(bm.group(1)) if bm else None,
              organ=bool(GW_ORGAN.search(t0)), kundmachung=kund, kundmachung_beleg=beleg, inkraft=inkraft, gemeinde=gemeinde,
              gemeinde_titel=titel_m.group("g").strip() if titel_m else None, bezeichnung=bez, bezirk=bezirk, wappen_akt=akt, titel_akt=titel_akt,
              wappen_eingang=wappen_eingang, beschreibung=gw_text(gw_beschreibung(texte)), farben_akt=farben_akt, farben_eingang=farben_eingang,
              farben=gw_text(fm.group("f").strip()) if fm else None, gemeinde_status=status,
              kund_eingang=kund_eingang, zusatz=gw_text(zusatz), farben_gemeinderat=bool(re.search(r"vom Gemeinderat", t2)))


def gw_gemeinde_status(orte, ort: str, gemeinde: str) -> str:
    """Der Status der Gemeinde (`heute`, `frueher`, `umbenannt`, `unbekannt`) in der Gemeindeliste der Statistik Austria (Stand 1. 1. 2026, früher 2011 und 2014): zuerst
    der Name im Kurztitel (`ort`), dann, wo er nichts findet, der im Wortlaut (`gemeinde`); finden beide verschiedene Gemeinden, ist es `unbekannt` (nie geraten).
    Dieselbe Zuordnung (`gesetzesgruppen.gw_suchen`) benutzt die Karte der Gruppenseite."""
    rk, _, sk = gesetzesgruppen.gw_suchen(orte, ort)
    if gemeinde == ort:
        return sk
    rw, _, sw = gesetzesgruppen.gw_suchen(orte, gemeinde)
    if rk is None:
        return sw if rw is not None else "unbekannt"
    if rw is not None and rw["gemeinde"] != rk["gemeinde"]:
        return "unbekannt"
    return sk


_GW_ORT_MUSTER: list = []


def gw_titel_teile(titel: str) -> tuple[str, str]:
    """(der Teil des Kurztitels vor dem Namen der Gemeinde, der Name) nach den Mustern `ort_muster` der Gruppe in `site/gesetzesgruppen.json`
    („Wappen Gemeindefarben Eichgraben“ → („Wappen Gemeindefarben “, „Eichgraben“)); sonst („“, ganzer Titel)."""
    if not _GW_ORT_MUSTER:
        _GW_ORT_MUSTER.extend(re.compile(p) for p in next(g for g in gesetzesgruppen.laden() if g["id"] == "gemeindewappen-noe")["ort_muster"])
    for rx in _GW_ORT_MUSTER:
        m = rx.search(titel)
        if m:
            return titel[:m.start(1)], m.group(1).strip()
    return "", titel


# Umbenennungen der Gemeinden, im RIS als Kundmachung des Landes belegt (LGBl-Nummer, Jahr; Inkrafttreten im RIS): Name im Kurztitel → (neuer Name, Nummer, Jahr, Inkrafttreten).
# Nachgelesen am 18. 12. 2026 (Landesrecht NÖ, Index „12 Gemeindename, Wappen und Farben“): Weißenkirchen an der Perschling (Bescheid 10. 2. 2015, § 2 Abs 1 und 3 GemO 1973)
# und Neudorf bei Staatz (Bescheid 26. 4. 2019, § 2 Abs 1 und 5 GemO 1973).
GW_UMBENENNUNG = {"Weißenkirchen an der Perschling": ("Perschling", 108, 2015, "2015-12-01"),
                  "Neudorf bei Staatz": ("Neudorf im Weinviertel", 33, 2019, "2019-04-30")}


def gw_zahl(s: str) -> int:
    """Die Zeichenkette als Zahl (jedes Zeichen als Ziffer zur Basis 1114112, ohne Ziffer 0); wie `zahl` in `Gemeindewappen.lean`."""
    h = 0
    for c in s:
        h = h * 1114112 + ord(c) + 1
    return h


def lean_gw_fundstelle(f: tuple[str, int, int, int | None] | None) -> str:
    if f is None:
        return "none"
    return f"some (.lose {f[1]} {f[2]} {f[3]})" if f[0] == "lose" else f"some (.nummer {f[1]} {f[2]})"


def lean_gw_umbenennung(u: tuple[str, int, int, str] | None) -> str:
    return "none" if u is None else f"some ⟨{lean_string(u[0])}, {u[1]}, {u[2]}, {lean_datum_pflicht(u[3])}⟩"


def lean_gw_eingang(g: tuple[str | None, int | None, bool] | None) -> str:
    return "none" if g is None else f"some ⟨{'none' if g[0] is None else 'some .' + g[0]}, {lean_option_nat(g[1])}, {'true' if g[2] else 'false'}⟩"


def gemeindewappen_lean(q: Quelle, offen: list[str]) -> str:
    geo = ROOT / "site" / "gruppen-geo.json"
    orte = gesetzesgruppen.Orte(json.loads(geo.read_text(encoding="utf-8"))) if geo.exists() else None
    liste = [gw(q, e, offen, orte) for e in eintraege("gemeindewappen-noe")]
    liste.sort(key=lambda v: (v.bescheid or v.titel_tag or "", v.gesetzesnummer))
    z = [KOPF, "import AustrianLawLean.Gruppen.Gemeindewappen\n\nnamespace AustrianLawLean.Gruppen.Gemeindewappen\n\n",
         f"/-- Alle {len(liste)} Kundmachungen des Landes Niederösterreich über Gemeindewappen und Gemeindefarben im konsolidierten Landesrechtsbestand des RIS "
         "(Kurztitel ‚Wappen Gemeindefarben …‘), nach Tag des Bescheids und Gesetzesnummer geordnet. Jede Instanz trägt Gesetzesnummer und Dokumentnummern des RIS. -/\n"
         "def daten : List Kundmachung := [\n"]
    for i, v in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(v.titel)}, titelVor := {lean_string(v.titel_vor)}, ort := {lean_string(v.ort)}, ortNr := {gw_zahl(v.ort)}, gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, "
                 f"bestimmungen := [{', '.join(lean_string(x) for x in v.nors)}],\n"
                 f"    fundstelle := {lean_gw_fundstelle(v.fundstelle)}, titelTag := {lean_datum(v.titel_tag)}, bescheid := {lean_datum(v.bescheid)}, organ := {'true' if v.organ else 'false'},\n"
                 f"    kundmachung := {lean_datum(v.kundmachung)}, kundmachungBeleg := {lean_option_string(v.kundmachung_beleg)}, stueck := {lean_option_string(v.stueck)}, inkraft := {lean_datum(v.inkraft)},\n"
                 f"    gemeinde := {lean_string(v.gemeinde)}, gemeindeTitel := {lean_option_string(v.gemeinde_titel)}, bezeichnung := {'none' if v.bezeichnung is None else 'some .' + v.bezeichnung}, "
                 f"bezirk := {lean_option_string(v.bezirk)}, gemeindeStatus := .{v.gemeinde_status}, umbenennung := {lean_gw_umbenennung(v.umbenennung)},\n"
                 f"    wappenAkt := {'none' if v.wappen_akt is None else 'some .' + v.wappen_akt}, titelAkt := {'none' if v.titel_akt is None else 'some .' + v.titel_akt}, "
                 f"wappenEingang := {lean_gw_eingang(v.wappen_eingang)}, beschreibung := {lean_option_string(v.beschreibung)},\n"
                 f"    farbenAkt := {'none' if v.farben_akt is None else 'some .' + v.farben_akt}, farbenEingang := {lean_gw_eingang(v.farben_eingang)}, farben := {lean_option_string(v.farben)}, farbenGemeinderat := {'true' if v.farben_gemeinderat else 'false'},\n"
                 f"    kundEingang := {lean_gw_eingang(v.kund_eingang)}, zusatz := {lean_option_string(v.zusatz)}, fruehererBescheid := {lean_datum(v.frueherer_bescheid)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Gemeindewappen\n")
    return "".join(z)


# --- Gruppe: Bestimmung des Straßenverlaufs ---------------------------------------------------------------------------------------

SV_BSTG = "10011428"                  # Bundesstraßengesetz 1971 (RIS-Gesetzesnummer)
SV_BGLD_STRG = "20000352"             # Burgenländisches Straßengesetz 2005
SV_ART = [(r"^Bestimmung(?:en)? des Straßenverlaufe?s?\b", "bestimmung"), (r"^Änderung des Straßenverlaufe?s?\b", "aenderung"),
          (r"^Verlegung des Straßenverlaufe?s?\b", "verlegung"), (r"^Teilweise Aufhebung\b", "teilweiseAufhebung"), (r"^Aufhebung\b", "aufhebung")]
SV_ORGAN_BUND = re.compile(r"^(?:Verordnung|Kundmachung) (?:des|der) Bundesminister(?:s|in) für (?P<r>.+?),? (?:vom|über|betreffend|mit|zur)\b")
SV_ORGAN_LAND = re.compile(r"^Verordnung der (?:Burgenländischen )?Landesregierung\b")
SV_ERLASSEN = re.compile(r"\bvom (?P<t>\d{1,2})\.\s*(?P<m>" + "|".join(NO_MONATE) + r")\s+(?P<j>(?:19|20)\d{2})")
SV_EINGANG = re.compile(r"(?:Auf ?[Gg]rund|Aufgrund)\b(?P<e>.{0,900}?)wird (?:im Einvernehmen[^:]{0,200}?)?verordnet", re.S)
SV_STRASSE = re.compile(r"(?<![\w.])(?P<a>[ABLS])[ \xa0]?(?P<n>\d{1,3})(?:(?<=\d) ?(?P<s>[a-z])(?!\w))?(?![\w])")
SV_LAENDER = {"Kärntner": "Kärnten", "Niederösterreichischen": "Niederösterreich", "Oberösterreichischen": "Oberösterreich", "Salzburger": "Salzburg",
              "Steiermärkischen": "Steiermark", "Tiroler": "Tirol", "Vorarlberger": "Vorarlberg", "Burgenländischen": "Burgenland", "Wiener": "Wien"}
SV_LAND_AMT = re.compile(r"Amt der (?P<l>" + "|".join(SV_LAENDER) + r") Landesregierung|(?P<w>Magistrat der Stadt Wien)")
SV_LAND_AEMTER = re.compile(r"Ämtern der (?P<l>(?:(?:" + "|".join(SV_LAENDER) + r")(?:, | und der | und )?(?:der )?)+) Landesregierung")
SV_KM = re.compile(r"\b(?:von|zwischen) (?:Plan-|AB-|Bau-)?km ?(?P<a>\d{1,3}(?:[.,]\d{1,3})?)(?: \(alt\))? (?:bis|und) (?:Plan-|AB-|Bau-)?km ?(?P<b>\d{1,3}(?:[.,]\d{1,3})?)")
SV_BEREICH_LAND = re.compile(r"(?:im Bereich der|im Gemeindegebiet von|im Bereich von) (?:Marktgemeinden?|Stadtgemeinden?|Gemeinden?|Stadt|Freistadt)? ?(?P<n>[A-ZÄÖÜ][^.;:()]*?)(?= (?:geändert|neu|wie|nunmehr|durch|nach|mit|ebenfalls|erreicht)\b| ?\(|[.;:)]|$)")
SV_SCHWANZ = re.compile(r"(?<=\.)(?:\s+(?:BGBl\. (?:I{1,3} )?Nr\. \d+/\d{4}|[A-ZÄÖÜ][\wäöüß-]*(?: [A-ZÄÖÜ][\wäöüß-]*)?),?)+$")
SV_BGBL_REF = re.compile(r"BGBl\. (?:(I{1,3}) )?Nr\. (\d+)(?:/(\d{4}))?")


@dataclass
class SvGrundlage:
    gesetz: str                                        # "bstg1971" oder "bgldStrG2005"
    absaetze: list[tuple[str, list[int]]]              # (Paragraph, Absätze), in der Reihenfolge des Eingangs
    fassung: tuple[str, int, int] | None               # ('' / 'I' / 'II' / 'LGBl', Nr, Jahr) der Fassung, die der Eingang nennt
    uvp: bool                                          # der Eingang nennt auch das Umweltverträglichkeitsprüfungsgesetz


@dataclass
class SvAufhebung:
    bgbl: tuple[str, int, int]
    erlassen: str | None
    teilweise: bool


@dataclass
class Sv:
    gesetzesnummer: str
    land: str | None
    titel: str
    art: str
    fund: tuple[str, int, int]                         # ('', 168, 1987) BGBl vor 1997, ('II', …), ('LGBl', nr, jahr)
    nor: str
    nors: list[str]
    erlassen: str | None
    ausgabe: str | None
    ausgabe_beleg: str | None
    inkraft: str
    inkraft_text: str | None
    organ: tuple[str, str] | None                      # ('bund', Ressort) oder ('land', 'Burgenland')
    grundlage: SvGrundlage | None
    strassen: list[tuple[str, int, str]]               # (A/S/B/L, Nummer, Buchstabe) aus dem Kurztitel
    strassen_langtitel: list[tuple[str, int, str]]     # dieselben Angaben aus dem Langtitel
    gemeinden: list[str]
    laender: list[str]
    abschnitt_km: tuple[str, str] | None
    verlauf: str | None
    ersetzt: list[SvAufhebung]
    geaendert_durch: str | None
    aufgehoben_durch: str | None
    langtitel: str = ""                                # der Langtitel (ohne ‚StF:‘) wörtlich
    weitere: list[str] = field(default_factory=list)   # der Wortlaut der weiteren Dokumente (nach dem ersten), wörtlich
    titel_hinweis: str | None = None                   # Kurztitel und Langtitel/Wortlaut widersprechen einander (oder der Kurztitel gehört zu keiner Straßenverlaufs-Verordnung)


def sv_art(kurztitel: str) -> str:
    for muster, art in SV_ART:
        if re.search(muster, kurztitel):
            return art
    return "verlauf"


def sv_organ(langtitel: str) -> tuple[str, str] | None:
    m = SV_ORGAN_BUND.match(langtitel)
    if m:
        return ("bund", m.group("r").strip())
    m = SV_ORGAN_LAND.match(langtitel)
    return ("land", "Burgenland") if m else None


def sv_datum(m: re.Match) -> str:
    return f"{int(m.group('j')):04d}-{NO_MONATE[m.group('m')]:02d}-{int(m.group('t')):02d}"


def sv_grundlage(eingang: str) -> SvGrundlage | None:
    """Die Rechtsgrundlage aus dem Eingang („Auf Grund des § 4 Abs. 1 des Bundesstraßengesetzes 1971, BGBl. Nr. 286, in der Fassung des Bundesgesetzes BGBl. Nr. 63/1983 wird verordnet“):
    das Gesetz (Bundesstraßengesetz 1971 oder Burgenländisches Straßengesetz 2005), Paragraphen mit Absätzen und die Fassung, die der Eingang nennt; `None`, wo der Eingang keines der beiden nennt."""
    e = " ".join(eingang.split())
    if re.search(r"Bundesstraßengesetz(?:es)? 1971", e):
        gesetz, name = "bstg1971", re.search(r"Bundesstraßengesetz(?:es)? 1971", e)
    elif re.search(r"Burgenländischen Straßengesetzes 2005", e):
        gesetz, name = "bgldStrG2005", re.search(r"Burgenländischen Straßengesetzes 2005", e)
    else:
        return None
    vor = e[:name.start()]
    starts = list(re.finditer(r"(?<![\d.])(\d+[a-z]?) Abs\. ", vor))
    absaetze: list[tuple[str, list[int]]] = []
    for i, m in enumerate(starts):
        ende = starts[i + 1].start() if i + 1 < len(starts) else len(vor)
        zahlen = [int(x) for x in re.findall(r"\d+", vor[m.end():ende])]
        absaetze.append((m.group(1), zahlen))
    nach = e[name.end():]
    fass = re.search(r"(?:in der Fassung|zuletzt geändert)[^,]*?(?:Bundes)?[Gg]esetzes? ?(?:durch )?(?:das )?(?:Bundesgesetz )?,? ?(?P<k>BGBl|LGBl)\. (?:(?P<t>I{1,3}) )?Nr\. (?P<n>\d+)/(?P<j>\d{4})", nach)
    if not fass:
        fass = re.search(r"(?:in der Fassung|zuletzt geändert)[^,]*?(?P<k>BGBl|LGBl)\. (?:(?P<t>I{1,3}) )?Nr\. (?P<n>\d+)/(?P<j>\d{4})", nach)
    f = None
    if fass:
        f = ("LGBl" if fass.group("k") == "LGBl" else (fass.group("t") or ""), int(fass.group("n")), int(fass.group("j")))
    return SvGrundlage(gesetz, absaetze, f, "Umweltverträglichkeitsprüfungsgesetz" in e)


def sv_aufhebungen(texte: list[str]) -> tuple[list[SvAufhebung], list[str]]:
    """Die Verordnungen, die diese aufhebt („wird die Verordnung vom 5. Dezember 1978, BGBl. Nr. 643, von Plan-km 4,95 bis km 8,90 (alt) aufgehoben“): je Satz mit ‚aufgehoben‘ oder ‚außer Kraft‘
    die BGBl-Fundstellen vor einer Fassungsangabe; das Jahr aus der Fundstelle oder dem ‚vom …‘ davor. Zweiter Wert: Sätze, die eine Aufhebung nennen, deren Fundstelle nicht sicher zu lesen ist."""
    aus: list[SvAufhebung] = []
    unklar: list[str] = []
    for t in texte:
        for seg in re.split(r"(?<=aufgehoben\.)\s+|(?<=Kraft\.)\s+|;\s+", " ".join(t.split())):
            if not re.search(r"aufgehoben|außer Kraft", seg):
                continue
            fass = seg.find("in der Fassung")
            gefunden = False
            for m in SV_BGBL_REF.finditer(seg):
                if fass >= 0 and m.start() > fass:
                    continue
                vor = SV_ERLASSEN.search(seg[:m.start()][::-1][::-1]) if False else None
                vorher = [x for x in SV_ERLASSEN.finditer(seg[:m.start()])]
                erlassen = sv_datum(vorher[-1]) if vorher else None
                jahr = int(m.group(3)) if m.group(3) else (int(erlassen[:4]) if erlassen else None)
                if jahr is None or m.group(1) == "I":
                    unklar.append(seg[:160])
                    continue
                teil = m.group(1) or ""
                aus.append(SvAufhebung((teil, int(m.group(2)), jahr), erlassen, re.search(r"\bkm\b|teilweise|Teil\b|Abschnitt", seg) is not None))
                gefunden = True
            if not gefunden and not any(seg[:160] == u for u in unklar):
                unklar.append(seg[:160])
    zusammen: dict[tuple[str, int, int], SvAufhebung] = {}
    for a in aus:
        alt = zusammen.get(a.bgbl)
        zusammen[a.bgbl] = a if alt is None else SvAufhebung(a.bgbl, alt.erlassen or a.erlassen, alt.teilweise or a.teilweise)
    return list(zusammen.values()), unklar


SV_NAME_TEILE = {"an", "der", "am", "im", "bei", "in", "ob", "auf", "dem", "unter"}


def sv_name_kopf(n: str) -> str:
    """Der Gemeindename am Anfang von `n`: die ersten Wörter, solange sie groß geschrieben sind oder ein Namensteil („an der“, „bei“); der Rest
    („wird wie folgt bestimmt“, „nach Westen“) gehört nicht zum Namen."""
    wörter: list[str] = []
    for w in n.split():
        if w[0].isupper() or (wörter and w in SV_NAME_TEILE):
            wörter.append(w)
        else:
            break
    while wörter and wörter[-1] in SV_NAME_TEILE:
        wörter.pop()
    return " ".join(wörter)


def sv_gemeinden_land(langtitel: str, texte: list[str]) -> list[str]:
    """Die Gemeinden, die Langtitel und Wortlaut eines Landesgesetzblatts nennen („im Bereich der Gemeinde Schützen am Gebirge“)."""
    aus: list[str] = []
    for t in [langtitel] + texte:
        for m in SV_BEREICH_LAND.finditer(" ".join(t.split())):
            for n in re.split(r",\s*|\s+und\s+", m.group("n")):
                n = sv_name_kopf(n.strip())
                if n and n not in aus:
                    aus.append(n)
    return aus


def sv_abschnitt_km(text: str) -> tuple[str, str] | None:
    """Der Kilometerbereich, den der Wortlaut nennt („zwischen km 13,00 und km 15,011“, „von km 14,50 bis km 20,00“), wörtlich, nur wo es genau einen gibt; Sätze über Aufhebungen zählen nicht
    (dort stehen die Kilometer der aufgehobenen Verordnung)."""
    paare = set()
    for satz in re.split(r"(?<=[.;])\s+", text):
        if re.search(r"aufgehoben|außer Kraft", satz):
            continue
        paare.update((m.group("a"), m.group("b")) for m in SV_KM.finditer(satz))
    return next(iter(paare)) if len(paare) == 1 else None


def sv_strassen(titel: str) -> list[tuple[str, int, str]]:
    """Die Straßen, die ein Titel nennt („A 23 Autobahn Südosttangente Wien“: ('A', 23, '')), in der Reihenfolge des Titels ohne Doppelte."""
    aus: list[tuple[str, int, str]] = []
    for m in SV_STRASSE.finditer(" ".join(titel.replace("\xa0", " ").split())):
        x = (m.group("a"), int(m.group("n")), m.group("s") or "")
        if x not in aus:
            aus.append(x)
    return aus


def sv_koerper(text: str, bezeichnung: str) -> str | None:
    """Der Wortlaut eines Dokuments des Bundesrechts (Art. 1) ohne Kopf- und Schlusszeile des RIS-Textes und ohne die angehängten Fundstellen aufgehobener Verordnungen."""
    m = re.search(rf"{re.escape(bezeichnung)} \d\d\.\d\d\.\d{{4}} (?:\d\d/\d\d Bundesstraßengesetz 1971 )?", text)
    if not m:
        return None
    b = re.sub(r"\s*(?:e-rk3 )?\d\d\.\d\d\.\d{4} \d{8} NOR\d+(?: N\w+)?\s*$", "", text[m.end():])
    b = re.sub(r"(?:\s+BGBl\. (?:I{1,3} )?Nr\. \d+/\d{4})+$", "", b)
    # Anmerkungen des RIS vor und nach dem Wortlaut (Außerkrafttretensdatum, ‚Tritt außer Kraft …‘ mit Verweis, ‚zuletzt geändert durch …‘)
    b = re.sub(r"^(?:\d\d\.\d\d\.\d{4} )?(?:\d\d/\d\d Bundesstraßengesetz 1971 )?(?:Tritt außer Kraft .*?\(vgl\. [^)]*\) )?", "", b)
    b = re.sub(r"\s+zuletzt geändert durch BGBl\. (?:I{1,3} )?Nr\. \d+/\d{4}(?: [A-ZÄÖÜ]\w+)?$", "", b)
    b = SV_SCHWANZ.sub("", b)     # Schlagwörter und Fundstellen, die das RIS nach dem letzten Satz anhängt (‚Zufahrtsstraße, BGBl. Nr. 583/1981‘)
    b = re.sub(r"\s+", " ", b).strip()
    # Anführungszeichen des Wortlauts (‚„Oed”‘) als ‚…‘ wiedergeben: „…“ ist in den Modulen dem Normwortlaut vorbehalten (tools/zitate.py)
    return b.replace("„", "‚").replace("”", "‘").replace("“", "‘")


def sv_stueck_ausgabe(q: "Quelle", nr: int, jahr: int, teil: str) -> str | None:
    """Der Tag der Ausgabe des Stücks des BGBl (RIS `BgblPdf`) aus „Ausgegeben am …“, wenn das Stück die Verordnung mit dieser Nummer führt („168. Verordnung“, mit ‚Straßenverlauf‘ im Text)."""
    text = q.bgbl_stueck_oder_nichts(nr, jahr, teil)
    if text is None:
        return None
    flach = re.sub(r"\s+", " ", text)
    ziffern = r" ?".join(str(nr))
    if "Straßenverlauf" not in flach:
        return None
    if not re.search(rf"(?<![\d/]) ?{ziffern} ?\. ?Verordnung\b", flach) and nr not in sv_inhaltsnummern(text):
        return None
    return no_ausgabe(text)


def sv_inhaltsnummern(text: str) -> set[int]:
    """Die Nummern aus dem Inhaltsverzeichnis eines Stücks, wo das PDF die Ziffern verschoben liefert („&!&\x1e\x10\x10 Verordnung: …“ für 616.): Zeichen 0x20 bis 0x29 sind die Ziffern 0 bis 9."""
    return {int("".join(str(ord(c) - 0x20) for c in m.group(1))) for m in re.finditer(r"(?<![\x20-\x29])([\x20-\x29]{1,4})\x1e\x10\x10", text)}


SV_TITEL_AUS_LANGTITEL = re.compile(r"betreffend (?:die )?(?P<t>(?:Bestimmung|Änderung|Verlegung) des Straßenverlaufe?s?\b.*)$")
SV_AEHNLICH = 0.85          # so ähnlich muss ein Name im Wortlaut einem im Kurztitel sein, damit es ein Schreibfehler und kein anderer Ort ist (‚Keniaten‘ gegen ‚Kematen‘)


def sv_strasse_text(s: tuple[str, int, str]) -> str:
    return f"{s[0]} {s[1]}{s[2]}"


def sv_titel_widerspruch(strassen: list, strassen_lang: list, gemeinden: list[str], wortlaut_gemeinden: list[str], text: str) -> str | None:
    """Der Hinweis, wenn der Kurztitel des RIS dem Langtitel und dem Wortlaut widerspricht: Eine Straße des Kurztitels fehlt im Langtitel (BGBl. Nr. 395/1990: A 22 gegen A 21), oder keine der
    Gemeinden des Kurztitels kommt im Langtitel oder Wortlaut vor und auch keine so ähnliche, dass es ein Schreibfehler wäre (BGBl. Nr. 546/1994: Loosdorf und Hürm gegen Melk). Sonst `None`.
    Schreibfehler im Kurztitel (‚Wels-Siezenheim‘ gegen ‚Wals-Siezenheim‘) sind kein Widerspruch in diesem Sinn: dort bleibt der Name des Kurztitels, die Seite zeigt den Schreibfehler an."""
    import difflib
    if strassen and strassen_lang and not all(x in strassen_lang for x in strassen):
        return (f"Der Kurztitel des RIS nennt {', '.join(sv_strasse_text(x) for x in strassen)}, der Langtitel {', '.join(sv_strasse_text(x) for x in strassen_lang)}: "
                f"Straße und Gemeinden sind dem Langtitel und dem Wortlaut entnommen (Kandidat für einen Fehler im RIS).")
    fehlen = [g for g in gemeinden if g not in text]
    if fehlen and wortlaut_gemeinden and all(not any(difflib.SequenceMatcher(None, g, w).ratio() >= SV_AEHNLICH for w in wortlaut_gemeinden) for g in fehlen):
        return (f"Der Kurztitel des RIS nennt die Gemeinden {', '.join(gemeinden)}, Langtitel und Wortlaut {', '.join(wortlaut_gemeinden)}: "
                f"die Gemeinden sind dem Langtitel und dem Wortlaut entnommen (Kandidat für einen Fehler im RIS).")
    return None


def sv_stammfassung(q: Quelle, gesetzesnummer: str, land: str, ausgabe: str, k0: dict) -> list[dict] | None:
    """Die Fassung der Verordnung am Tag nach der Ausgabe (Stammfassung), wo die des Stichtags eine geänderte ist: das RIS führt beim Beginn der geänderten Fassung ein späteres Datum
    (LGBl. Nr. 25/2011: Stammfassung ab 24. 3. 2011, geänderte Fassung ab 11. 11. 2011). `None`, wo nichts zu tun ist oder das RIS am Folgetag keine Fassung dieses Gesetzes führt."""
    folge = (datetime.date.fromisoformat(ausgabe) + datetime.timedelta(days=1)).isoformat()
    if not k0["aenderung"] or k0["inkraft"] == folge:
        return None
    docs = q.bestimmungen_am(gesetzesnummer, land, folge)
    kopf = [d for d in (doc_felder(x) for x in docs) if d["bezeichnung"] == "§ 0"]
    return docs if len(kopf) == 1 and kopf[0]["inkraft"] == folge else None


def sv(q: Quelle, e: Eintrag, offen: list[str]) -> Sv:
    land = e.land
    docs = q.bestimmungen(e.gesetzesnummer, land)
    stamm = False

    def lesen(docs: list[dict]):
        felder = [(doc_felder(d), d) for d in docs]
        kopf = [x for x in felder if x[0]["bezeichnung"] == "§ 0"]
        if len(kopf) != 1:
            raise ValueError(f"{e.gesetzesnummer}: erwartet genau ein § 0, gefunden {len(kopf)}")
        rumpf = sorted((x for x in felder if x[0]["bezeichnung"] not in ("§ 0", "Anl. 1", "Anl. 2")), key=lambda x: x[0]["nor"])
        return kopf[0][0], kopf[0][1], rumpf

    k0, d0, rumpf = lesen(docs)
    k_jetzt = k0                    # der Kopf der Fassung vom Stichtag (die Änderung des RIS steht dort)
    name = f"{e.gesetzesnummer} ({k0['organ']})"
    org_zusatz = re.search(r"^(.*?)\s+aufgehoben durch (.*?)\s*$", k0["organ"])
    organ_roh = org_zusatz.group(1) if org_zusatz else k0["organ"]
    if land is None:
        bl = None
        kopf_text = q.text(k0["nor"])
        langtitel = re.sub(r"\s+", " ", k0["titel"].replace("<br/>", " ").replace("\xa0", " ")).split(" StF:")[0].strip()
        eingang = SV_EINGANG.search(kopf_text)
        bodies = [sv_koerper(q.text(x[0]["nor"]), x[0]["bezeichnung"]) or "" for x in rumpf]
        kd = kundmachung(organ_roh)
        if kd is None:
            raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
        fund = kd
        if kd[0] == "II" and kd[2] >= 2004:
            b = q.bgbl_auth(str(kd[1]), kd[2], "II")
            ausgabe, beleg = (b["Ausgabedatum"], "bgblAuth") if b is not None and b.get("Ausgabedatum") else (None, None)
        else:
            ausgabe = sv_stueck_ausgabe(q, kd[1], kd[2], kd[0])
            beleg = "bgblPdf" if ausgabe else None
        laender = []
        for t in [kopf_text] + bodies:
            for m in SV_LAND_AMT.finditer(t):
                n = SV_LAENDER[m.group("l")] if m.group("l") else "Wien"
                if n not in laender:
                    laender.append(n)
            for m in SV_LAND_AEMTER.finditer(t):
                for adj in re.findall("|".join(SV_LAENDER), m.group("l")):
                    if SV_LAENDER[adj] not in laender:
                        laender.append(SV_LAENDER[adj])
    else:
        org = re.search(r"Nr\.? ?(\d+)/(\d{4})", organ_roh)
        if org is None:
            raise ValueError(f"{e.gesetzesnummer}: Fundstelle nicht lesbar: {k0['organ']!r}")
        fund = ("LGBl", int(org.group(1)), int(org.group(2)))
        ausgabe, tag_beleg = ms_kundmachung(q, land, (fund[1], fund[2]), offen, e.gesetzesnummer)
        beleg = "lgbl" if ausgabe else None
        if ausgabe and (alt := sv_stammfassung(q, e.gesetzesnummer, land, ausgabe, k0)):
            k0, d0, rumpf = lesen(alt)             # die Stammfassung statt der geänderten: Dokumentnummern, Inkrafttreten und Wortlaut gelten am Tag nach der Ausgabe
            stamm = True
        bl = q.bloecke(k0["nor"], ris.html_url(d0))
        langtitel = " ".join(" ".join(a for a in bl.get("Langtitel", []) if not a.startswith("StF")).split())
        eingang = SV_EINGANG.search(" ".join(bl.get("Präambel/Promulgationsklausel", [])) + " wird verordnet")
        bodies = []
        for x, d in rumpf:
            b = q.bloecke(x["nor"], ris.html_url(d))
            bodies.append(" ".join(b.get("Text", [])[1:]).replace("„", "‚").replace("”", "‘").replace("“", "‘"))
        laender = [land]
    kurz = re.sub(r"\s+", " ", k0["kurztitel"].replace("\xa0", " ")).strip()
    titel, hinweise = kurz, []
    if land is None and "Straßenverlauf" not in kurz:
        # der Kurztitel des RIS gehört zu keiner Straßenverlaufs-Verordnung (BGBl. II Nr. 446/2004 hängt im RIS am Kurztitel der Aufwertung nach dem ASVG): Titel aus dem Langtitel
        m = SV_TITEL_AUS_LANGTITEL.search(langtitel)
        if m is None:
            offen.append(f"{name}: Kurztitel ohne Straßenverlauf und kein Titel im Langtitel lesbar")
        else:
            titel = m.group("t").strip()
            hinweise.append(f"Der Kurztitel des RIS lautet ‚{kurz.replace('„', '‚').replace('“', '‘')}‘ und nennt keinen Straßenverlauf; Titel, Straße und Gemeinden sind dem Langtitel entnommen (Kandidat für einen Fehler im RIS).")
    verlauf = bodies[0] if bodies else None
    weitere = bodies[1:]
    gemeinden = strassen_orte_titel(titel) if land is None else []
    wl_gemeinden = sv_gemeinden_land(langtitel, bodies)
    strassen = sv_strassen(titel)
    strassen_lang = sv_strassen(langtitel)
    gemeinden = gemeinden or wl_gemeinden
    w = sv_titel_widerspruch(strassen, strassen_lang, gemeinden, wl_gemeinden, " ".join([langtitel] + bodies))
    if w:
        hinweise.append(w)
        gemeinden = wl_gemeinden or gemeinden
    erl = SV_ERLASSEN.search(langtitel)
    inkraft_text = None
    for t in bodies:
        m = re.search(r"(?:tritt|treten) mit (?P<t>\d{1,2})\.\s*(?P<m>" + "|".join(NO_MONATE) + r")\s+(?P<j>(?:19|20)\d{2}) in Kraft", t)
        if m:
            inkraft_text = sv_datum(m)
    aufh, unklar = sv_aufhebungen(bodies)
    for u in unklar:
        offen.append(f"{name}: Aufhebung nicht sicher gelesen: {u}")
    abschnitt = sv_abschnitt_km(verlauf or "")
    v = Sv(e.gesetzesnummer, land, titel, sv_art(titel), fund, k0["nor"],
           [x[0]["nor"] for x in rumpf], sv_datum(erl) if erl else None, ausgabe, beleg, k0["inkraft"], inkraft_text, sv_organ(langtitel),
           sv_grundlage(eingang.group(0)) if eingang else None, strassen, strassen_lang, gemeinden, laender, abschnitt, verlauf, aufh,
           (k_jetzt["aenderung"] or "").replace("\r\n", "\n").replace("\r", "\n") or None, org_zusatz.group(2) if org_zusatz else None,
           langtitel, weitere, " ".join(hinweise) or None)
    for feld, wert in (("verordnende Stelle", v.organ), ("Rechtsgrundlage im Eingang", v.grundlage), ("Tag der Kundmachung", v.ausgabe)):
        if wert is None:
            offen.append(f"{name}: {feld} nicht gelesen")
    if not v.strassen:
        offen.append(f"{name}: keine Straße im Kurztitel")
    return v


def strassen_orte_titel(kurztitel: str) -> list[str]:
    return gesetzesgruppen.strassen_orte(" ".join(kurztitel.replace("\xa0", " ").split()))[0]


def lean_sv_fund(f: tuple[str, int, int]) -> str:
    if f[0] == "LGBl":
        return f"Fundstelle.lgbl {f[1]} {f[2]}"
    return f"Fundstelle.bgbl ⟨BglTeil.{ {'': 'alt', 'I': 'i', 'II': 'ii'}[f[0]] }, {f[1]}, {f[2]}⟩"


def lean_sv_organ(o: tuple[str, str] | None) -> str:
    if o is None:
        return "none"
    return f"some (.{'bundesminister' if o[0] == 'bund' else 'landesregierung'} {lean_string(o[1])})"


def lean_sv_grundlage(g: SvGrundlage | None) -> str:
    if g is None:
        return "none"
    fa = "none" if g.fassung is None else "some (" + lean_sv_fund(g.fassung) + ")"
    ab = ", ".join(f"({lean_string(p)}, [{', '.join(str(a) for a in zs)}])" for p, zs in g.absaetze)
    return f"some ⟨.{g.gesetz}, [{ab}], {fa}, {'true' if g.uvp else 'false'}⟩"


def lean_sv_strasse(s: tuple[str, int, str]) -> str:
    return f"⟨.{ {'A': 'autobahn', 'S': 'schnellstrasse', 'B': 'bundesstrasse', 'L': 'landesstrasse'}[s[0]] }, {s[1]}, {lean_string(s[2])}⟩"


def lean_sv_aufhebung(a: SvAufhebung) -> str:
    return f"⟨{lean_sv_fund((a.bgbl[0], a.bgbl[1], a.bgbl[2]))}, {lean_datum(a.erlassen)}, {'true' if a.teilweise else 'false'}⟩"


SV_FASSUNG_BEGINN = ["1994-01-01", "1997-03-28", "1999-08-20", "2002-04-01", "2005-01-01", "2006-05-10", "2010-04-23", "2017-04-13", "2021-07-28"]
SV_ORGAN_FASSUNG = re.compile(r"hat (?:der Bundesminister|die Bundesministerin bzw\. der Bundesminister) für (?P<r>.+?) (?:über Antrag|unter Bedachtnahme)")


def sv_bstg_fassungen(q: Quelle, offen: list[str]) -> list[tuple[str, str, str | None, str | None, str | None]]:
    """Die Fassungen von § 4 des Bundesstraßengesetzes 1971, die das RIS führt (Abfrage mit `Fassung.FassungVom` an jedem Beginn in `SV_FASSUNG_BEGINN`): je (Dokumentnummer, Beginn, Ende, Ressort des
    Verordnungsgebers, Form: ‚verordnung‘ oder ‚bescheid‘). Stimmen Beginn oder Ende nicht mit der lückenlosen Folge überein, steht das in `offen`."""
    aus = []
    for tag in SV_FASSUNG_BEGINN:
        r = q.norm_fassung(SV_BSTG, "4", tag)
        if len(r) != 1:
            offen.append(f"BStG § 4: am {tag} nicht genau eine Fassung ({len(r)})")
            continue
        x = r[0]
        t = re.sub(r"\s+", " ", q.text(x["nor"]))
        o = SV_ORGAN_FASSUNG.search(t)
        form = "verordnung" if re.search(r"durch Verordnung zu bestimmen", t) else "bescheid" if re.search(r"durch Bescheid zu bestimmen", t) else None
        if x["inkraft"] != tag:
            offen.append(f"BStG § 4 {x['nor']}: Beginn {x['inkraft']} statt {tag}")
        aus.append((x["nor"], x["inkraft"] or tag, x["ausser"], o.group("r") if o else None, form))
    for a, b in zip(aus, aus[1:]):
        if a[2] is None or (datetime.date.fromisoformat(a[2]) + datetime.timedelta(days=1)).isoformat() != b[1]:
            offen.append(f"BStG § 4: {a[0]} endet {a[2]}, {b[0]} beginnt {b[1]}: nicht lückenlos")
    if aus and aus[-1][2] is not None:
        offen.append(f"BStG § 4 {aus[-1][0]}: letzte Fassung endet {aus[-1][2]}")
    return aus


SV_VERZEICHNIS_ROW = re.compile(r"(?<![(/,] )(?<![(/])\b(?P<a>[AS]) (?P<n>\d{1,2}) (?:[A-ZÄÖÜ][\wäöüß/.-]* ?){0,4}?(?:Autobahn|Schnellstraße)\b")


def sv_verzeichnis(q: Quelle, offen: list[str]) -> list[tuple[str, int]]:
    """Die Straßen der Verzeichnisse 1 (Bundesstraßen A) und 2 (Bundesstraßen S) des Bundesstraßengesetzes 1971 (Anlagen 1 und 2, Fassung vom `STICHTAG`): die Zeilen ‚A 1 West Autobahn …‘."""
    aus: list[tuple[str, int]] = []
    docs = [doc_felder(d) for d in q.bestimmungen(SV_BSTG)]
    for bez, art in (("Anl. 1", "A"), ("Anl. 2", "S")):
        x = [d for d in docs if d["bezeichnung"] == bez]
        if len(x) != 1:
            offen.append(f"BStG {bez}: nicht genau ein Dokument")
            continue
        t = re.sub(r"\s+", " ", q.text(x[0]["nor"]))
        t = t[t.find("Beschreibung der Strecke") + len("Beschreibung der Strecke"):]
        for m in SV_VERZEICHNIS_ROW.finditer(t):
            s = (m.group("a"), int(m.group("n")))
            if s[0] == art and s not in aus:
                aus.append(s)
    return aus


SV_BMG = "10000873"                   # Bundesministeriengesetz 1986
SV_BGBLG = [("10000816", "1990-01-01"), ("10001415", "2000-01-01"), ("20002988", STICHTAG)]    # BGBlG 1985, Bundesgesetzblatt 1996, BGBlG 2004: § 4 beziehungsweise § 11 und ein Tag in ihrer Geltung
SV_BMG_BIS = "2010-01-01"             # die Kette der Fassungen reicht bis über das Ende der letzten Verordnung des Bundes (BGBl. II Nr. 268/2009): danach sind die Teile zusammengelegt und nicht mehr ohne Deutung lesbar
SV_BMG_STRASSEN = re.compile(r"Angelegenheiten der Bundesstraßen|des Straßenbaues")
SV_BMG_KOPF = re.compile(r"\b[A-Z]\w?\. (?:-+ )?Bundesministerium für (?P<r>.+?) 1\. ", re.I)
SV_RESSORT_NAMEN = {"BAUTEN UND TECHNIK": "Bauten und Technik", "WIRTSCHAFTLICHE ANGELEGENHEITEN": "wirtschaftliche Angelegenheiten"}   # Teile in Großbuchstaben (bis 1999)


def sv_bmg_ressort(text: str) -> str | None:
    """Das Ressort, dessen Teil der Anlage zu § 2 des Bundesministeriengesetzes 1986 ‚Bundesministerium für …‘ heißt (so, wie der Langtitel einer Verordnung es nennt: ‚Verkehr, Innovation und
    Technologie‘, ‚wirtschaftliche Angelegenheiten‘); `None`, wo der Teil anders beginnt oder der Name in Großbuchstaben nicht bekannt ist."""
    m = SV_BMG_KOPF.search(text)
    if not m:
        return None
    r = m.group("r").strip()
    return SV_RESSORT_NAMEN.get(r) if r.isupper() else r


def sv_bmg_fassungen(q: Quelle, offen: list[str]) -> list[tuple[str, str, str | None, str | None, str | None]]:
    """Die Fassungen des Teils der Anlage zu § 2 des Bundesministeriengesetzes 1986, der die Bundesstraßen dem Ressort zuweist (‚Angelegenheiten der Bundesstraßen‘; bis 1999 ‚des Straßenbaues‘
    beim Bauten-Ressort), vom Beginn des Gesetzes (21. 2. 1986) bis `SV_BMG_BIS` (die letzte Fassung reicht bis über das Ende der letzten Verordnung des Bundes): je (Dokumentnummer, Beginn, Ende, Ressort, nichts). Jede Fassung eines Teils ist ein eigenes Dokument des RIS; die
    nächste beginnt am Tag nach dem Ende der vorigen. Wo kein oder mehr als ein Teil den Straßenbau nennt oder die Folge nicht schließt, steht das in `offen`."""
    aus: list[tuple[str, str, str | None, str | None, str | None]] = []
    gepruefte: dict[str, bool] = {}
    tag = "1986-02-21"
    while tag <= SV_BMG_BIS:
        teile = [d for d in (doc_felder(x) for x in q.bestimmungen_am(SV_BMG, None, tag)) if d["bezeichnung"].startswith("Anl.")]
        treffer = []
        for d in teile:
            if d["nor"] not in gepruefte:
                gepruefte[d["nor"]] = SV_BMG_STRASSEN.search(re.sub(r"\s+", " ", q.text(d["nor"]))) is not None
            if gepruefte[d["nor"]]:
                treffer.append(d)
        if len(treffer) != 1:
            offen.append(f"BMG 1986 Anlage zu § 2: am {tag} nennen {len(treffer)} Teile den Straßenbau")
            break
        d = treffer[0]
        ressort = sv_bmg_ressort(re.sub(r"\s+", " ", q.text(d["nor"])))
        if ressort is None:
            offen.append(f"BMG 1986 {d['nor']}: Ressort des Teils nicht gelesen")
        aus.append((d["nor"], d["inkraft"] or tag, d["ausser"], ressort, None))
        if d["ausser"] is None:
            break
        folge = (datetime.date.fromisoformat(d["ausser"]) + datetime.timedelta(days=1)).isoformat()
        if folge <= tag:
            offen.append(f"BMG 1986 {d['nor']}: Ende {d['ausser']} liegt nicht nach {tag}")
            break
        tag = folge
    for a, b in zip(aus, aus[1:]):
        if (datetime.date.fromisoformat(a[2]) + datetime.timedelta(days=1)).isoformat() != b[1]:
            offen.append(f"BMG 1986: {a[0]} endet {a[2]}, {b[0]} beginnt {b[1]}: nicht lückenlos")
    return aus


def sv_bgblg_fassungen(q: Quelle, offen: list[str]) -> list[tuple[str, str, str | None, str | None, str | None]]:
    """Die Fassungen der Vorschrift über den Beginn der Rechtsverbindlichkeit der Verlautbarungen im Bundesgesetzblatt: § 4 Abs 1 des Bundesgesetzblattgesetzes 1985 (24. 5. 1985 bis 31. 12. 1996),
    § 4 Abs 1 des Bundesgesetzblattes 1996 (1. 1. 1997 bis 31. 12. 2003) und § 11 Abs 1 des Bundesgesetzblattgesetzes 2004 (ab 1. 1. 2004): je (Dokumentnummer, Beginn, Ende, nichts, nichts); sie schließen
    lückenlos aneinander, sonst steht das in `offen`."""
    aus: list[tuple[str, str, str | None, str | None, str | None]] = []
    for gn, tag in SV_BGBLG:
        para = "11" if gn == "20002988" else "4"
        r = q.norm_fassung(gn, para, tag)
        if len(r) != 1:
            offen.append(f"Gesetzesnummer {gn} § {para}: am {tag} nicht genau eine Fassung ({len(r)})")
            continue
        aus.append((r[0]["nor"], r[0]["inkraft"], r[0]["ausser"], None, None))
    for a, b in zip(aus, aus[1:]):
        if a[2] is None or (datetime.date.fromisoformat(a[2]) + datetime.timedelta(days=1)).isoformat() != b[1]:
            offen.append(f"BGBlG: {a[0]} endet {a[2]}, {b[0]} beginnt {b[1]}: nicht lückenlos")
    return aus


def lean_sv_fassungen(fassungen: list[tuple[str, str, str | None, str | None, str | None]]) -> str:
    return "".join(f"    ⟨{lean_string(nor)}, {lean_datum_pflicht(von)}, {lean_datum(bis)}, {lean_option_string(ressort)}, "
                   f"{'none' if form is None else 'some .' + form}⟩{',' if i + 1 < len(fassungen) else ''}\n"
                   for i, (nor, von, bis, ressort, form) in enumerate(fassungen))


def strassenverlauf_lean(q: Quelle, offen: list[str]) -> str:
    liste = [sv(q, e, offen) for e in eintraege("strassenverlauf")]
    liste.sort(key=lambda v: (v.fund[0] == "LGBl", v.inkraft, v.gesetzesnummer))
    fassungen = sv_bstg_fassungen(q, offen)
    bmg = sv_bmg_fassungen(q, offen)
    bgblg = sv_bgblg_fassungen(q, offen)
    verz = sv_verzeichnis(q, offen)
    if not verz:
        offen.append("BStG Verzeichnisse 1 und 2: keine Straße gelesen")
    z = [KOPF, "import AustrianLawLean.Gruppen.Strassenverlauf\n\nnamespace AustrianLawLean.Gruppen.Strassenverlauf\n\n",
         "/-- Die Fassungen von § 4 des Bundesstraßengesetzes 1971, die das RIS führt (Dokumentnummer, Beginn, Ende, Ressort des Verordnungsgebers, Form der Bestimmung), die eine Fassung\n"
         "von § 4 des Burgenländischen Straßengesetzes 2005 (Abs 5 und 6), die Fassungen des Teils der Anlage zu § 2 des Bundesministeriengesetzes 1986, der die Bundesstraßen einem Ressort zuweist\n"
         "(`bmg`: Ressort, das Ressort der Bundesstraßen), und die Vorschriften über den Beginn der Rechtsverbindlichkeit der Verlautbarungen im Bundesgesetzblatt (`bgblg`: Bundesgesetzblattgesetz 1985\n"
         "§ 4, Bundesgesetzblattgesetz 1996 (im RIS ‚Bundesgesetzblatt 1996‘) § 4, Bundesgesetzblattgesetz 2004 § 11). Erzeugt aus dem RIS (Abfrage mit der Fassung zum jeweiligen Beginn). -/\n"
         "def rechtsgrundlagen : Rechtsgrundlagen := {\n  bstg := [\n"]
    z.append(lean_sv_fassungen(fassungen))
    z.append("  ],\n  bgld := [⟨\"LBG40005841\", ⟨2005, 10, 1⟩, none, some \"Landesregierung\", some .verordnung⟩],\n  bmg := [\n")
    z.append(lean_sv_fassungen(bmg))
    z.append("  ],\n  bgblg := [\n")
    z.append(lean_sv_fassungen(bgblg))
    z.append("  ] }\n\n")
    z.append("/-- Die Straßen der Verzeichnisse 1 und 2 des Bundesstraßengesetzes 1971 (Anlagen 1 und 2, Fassung vom 16. 12. 2026): Autobahnen und Schnellstraßen. -/\n"
             f"def verzeichnis : List Strasse := [{', '.join(lean_sv_strasse((s[0], s[1], '')) for s in verz)}]\n\n")
    z.append(f"/-- Alle {len(liste)} Verordnungen im RIS-Bestand der Gruppe `strassenverlauf` (Typ V, Kurztitel mit ‚Straßenverlauf‘, dazu eine Verordnung mit falschem Kurztitel im RIS und zwei des Burgenlandes mit anderem Kurztitel), "
             "nach Inkrafttreten im RIS und Gesetzesnummer geordnet (Bund vor Burgenland). -/\n"
             "def daten : List Verordnung := [\n")
    for i, v in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(v.titel)}, art := .{v.art}, fundstelle := {lean_sv_fund(v.fund)},\n"
                 f"    gesetzesnummer := {lean_string(v.gesetzesnummer)}, nor := {lean_string(v.nor)}, bestimmungen := [{', '.join(lean_string(x) for x in v.nors)}],\n"
                 f"    erlassen := {lean_datum(v.erlassen)}, ausgabe := {lean_datum(v.ausgabe)}, ausgabeBeleg := {'none' if v.ausgabe_beleg is None else 'some .' + v.ausgabe_beleg},\n"
                 f"    inkraft := {lean_datum_pflicht(v.inkraft)}, inkraftText := {lean_datum(v.inkraft_text)},\n"
                 f"    organ := {lean_sv_organ(v.organ)}, grundlage := {lean_sv_grundlage(v.grundlage)},\n"
                 f"    strassen := [{', '.join(lean_sv_strasse(s) for s in v.strassen)}], strassenLangtitel := [{', '.join(lean_sv_strasse(s) for s in v.strassen_langtitel)}],\n"
                 f"    gemeinden := [{', '.join(lean_string(g) for g in v.gemeinden)}],\n"
                 f"    laender := [{', '.join(lean_string(x) for x in v.laender)}], abschnittKm := "
                 f"{'none' if v.abschnitt_km is None else 'some (' + lean_string(v.abschnitt_km[0]) + ', ' + lean_string(v.abschnitt_km[1]) + ')'},\n"
                 f"    verlauf := {lean_option_string(v.verlauf)},\n"
                 f"    ersetzt := [{', '.join(lean_sv_aufhebung(a) for a in v.ersetzt)}],\n"
                 f"    geaendertDurch := {lean_option_string(v.geaendert_durch)}, aufgehobenDurch := {lean_option_string(v.aufgehoben_durch)},\n"
                 f"    langtitel := {lean_string(v.langtitel)}, wortlautWeitere := [{', '.join(lean_string(x) for x in v.weitere)}], titelHinweis := {lean_option_string(v.titel_hinweis)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Strassenverlauf\n")
    return "".join(z)


# --- Gruppe 11: Kundmachungen zum ADR -----------------------------------------------------------------------------------------
#
# Eine Instanz ist eine Kundmachung zum Europäischen Übereinkommen über die internationale Beförderung gefährlicher Güter auf der Straße (ADR) im
# Bundesgesetzblatt: der Widerruf einer Sondervereinbarung (Typ K, 1990 bis 1996, Kundmachung eines Bundesministers nach § 2 Abs 2 BGBlG 1985)
# oder die Sondervereinbarung selbst (Typ ‚Vertrag – Multilateral‘, 1995 bis 2025, Art 4 Abs 3 ADR). Das ADR selbst (10011448) gehört nicht dazu.
# Was ein Muster nicht sicher trifft, ist `None` (Lean `none`), nie geraten.

ADR_STAATEN = [                                # (Name, Muster): in der Reihenfolge des Vorkommens im Text
    ("Deutsche Demokratische Republik", r"Deutschen? Demokratischen? Republik"),
    ("Deutschland", r"Bundesrepublik Deutschland|Deutschlands?\b"),
    ("Vereinigtes Königreich", r"Vereinigten? Königreich(?:es|s)?"),
    ("Schweiz", r"Schweizerischen? Eidgenossenschaft|Schweiz\b"),
    ("Dänemark", r"Dänemarks?\b"), ("Schweden", r"Schwedens?\b"), ("Norwegen", r"Norwegens?\b"),
    ("Niederlande", r"Niederlande[ns]?\b"), ("Belgien", r"Belgiens?\b"), ("Frankreich", r"Frankreichs?\b|französischen Republik"),
    ("Italien", r"Italiens?\b|Italienischen Republik"), ("Polen", r"Polens?\b"), ("Ungarn", r"Ungarns?\b|Ungarischen? Republik"),
    ("Luxemburg", r"Luxemburgs?\b"), ("Spanien", r"Spaniens?\b"), ("Portugal", r"Portugals?\b"), ("Finnland", r"Finnlands?\b"),
    ("Tschechische Republik", r"Tschechischen? Republik"), ("Slowakei", r"Slowakischen? Republik|Slowakei\b"),
    ("Liechtenstein", r"Liechtensteins?\b"), ("Slowenien", r"Sloweniens?\b"), ("Tschechoslowakei", r"Tschechoslowakei\b|Tschechischen und Slowakischen Föderativen Republik"), ("Jugoslawien", r"Jugoslawiens?\b"), ("Griechenland", r"Griechenlands?\b"), ("Irland", r"Irlands?\b"), ("Türkei", r"Türkei\b"), ("Österreich", r"Österreichs?\b"),
]
ADR_STAAT_RE = [(n, re.compile(p)) for n, p in ADR_STAATEN]
ADR_DATUM = re.compile(rf"(?P<t>\d{{1,2}})\.\s*(?P<m>{_NO_MONATE_RE})\s+(?P<j>(?:19|20)\d{{2}})")
ADR_FUND = re.compile(r"BGBl\.?\s*(?:(I{1,3})\s+)?Nr\.\s*(\d+)\s*/\s*(\d{4})")
ADR_ZAHL_ZIFFER = re.compile(r"Widerruf von (?P<z>\d+|[a-zäöü]+) Vereinbarungen")
ADR_EINGANG = re.compile(r"Gemäß § (?P<p>\d+) Abs\. (?P<a>\d+)(?: Z (?P<z>\d+))? des Bundesgesetzes über das Bundesgesetzblatt (?P<j>\d{4})")
ADR_DATIERT = re.compile(rf"^Kundmachung des [^,]*? vom (?P<t>\d{{1,2}})\.\s*(?P<m>{_NO_MONATE_RE})\s+(?P<j>(?:19|20)\d{{2}}) betreffend")
ADR_STELLE = re.compile(r"^Kundmachung des (?:Bundesminister(?:s)?|Bundeskanzlers) (?:für )?(?P<r>.+?)(?: vom \d| betreffend| über| zum)")
ADR_RN = re.compile(r"(?:Rn\.|Randnummern?)\s*(?P<a>\d(?:[\d ]*\d)?)(?:\s*(?:und|,)\s*(?:Rn\.\s*)?(?P<b>\d(?:[\d ]*\d)?))?")
ADR_ABSCHNITT = re.compile(r"(?:Abschnitt|Unterabschnitt)\s+(?P<a>1\.5\.1(?:\.\d+)?)|gemäß\s+(?P<b>1\.5\.1)\s+(?:der Anlage |des )?ADR")
ADR_MNR = re.compile(r"(?<![\w/])M\s?(?P<n>\d{1,3})\b")


def adr_datum(m: re.Match) -> str:
    return f"{int(m.group('j')):04d}-{NO_MONATE[m.group('m')]:02d}-{int(m.group('t')):02d}"


def adr_staaten(segment: str) -> list[str]:
    """Die Staaten in einem Satzteil („dem Bundesminister für Verkehr der Bundesrepublik Deutschland und dem Bundesminister … der Republik Österreich“), je einmal, in der Reihenfolge
    des ersten Vorkommens."""
    treffer = sorted((m.start(), n) for n, p in ADR_STAAT_RE for m in [p.search(segment)] if m)
    return [n for _, n in treffer]


ADR_SEGMENT_ENDE = re.compile(r"\s\d\.\s|:|\s(?:gemäß|nach|gem\.|auf Grund|aufgrund|über|betreffend|wurde|wurden|ist|sind)\b|\s\(")


def adr_zwischen(text: str) -> list[str] | None:
    """Die Staaten der Vereinbarung nach dem Wortlaut: der Satzteil hinter „Vereinbarung(en) zwischen“ bis zur ersten Rn., Aufzählung oder Klammer. `None`, wo der Text kein ‚zwischen‘ so früh hat."""
    m = re.search(r"(?:Vereinbarung(?:en)?|VEREINBARUNG)\s+zwischen,?\s+", text[:400])
    if not m:
        return None
    rest = text[m.end():]
    e = ADR_SEGMENT_ENDE.search(rest[3:])
    seg = rest[: (e.start() + 3 if e else len(rest))]
    st = adr_staaten(seg)
    return st if len(st) >= 2 else None                                       # mindestens zwei Staaten (Österreich und der andere), sonst nicht sicher gelesen


def adr_rn(text: str) -> list[str]:
    """Die Randnummern und Abschnitte des ADR, auf die sich die Vereinbarung stützt („nach Rn. 2010 und 10 602 des ADR“ → ‚Rn. 2010‘, ‚Rn. 10602‘; „nach Abschnitt 1.5.1 ADR“ → ‚Abschnitt 1.5.1‘),
    nur aus dem ersten Satzteil (bis zum ersten ‚des ADR‘ oder ‚ADR‘)."""
    m = re.search(r"\b(?:nach|gemäß|gem\.)\s+(?:Rn\.|Randnummern?|Abschnitt|Unterabschnitt|1\.5\.1)", text[:700])
    if not m:
        return []
    kopf = text[m.start(): m.start() + 130]
    ab = ADR_ABSCHNITT.search(kopf)
    if ab:
        return ["Abschnitt " + (ab.group("a") or ab.group("b"))]
    r = ADR_RN.search(kopf)
    if not r:
        return []
    aus = ["Rn. " + r.group("a").replace(" ", "")]
    if r.group("b"):
        aus.append("Rn. " + r.group("b").replace(" ", ""))
    return aus


def adr_fund(m: re.Match) -> tuple[str, int, int]:
    return ((m.group(1) or ""), int(m.group(2)), int(m.group(3)))


def adr_zahl(wort: str) -> int | None:
    return int(wort) if wort.isdigit() else NO_ZAHLWORT.get(wort) or {"elf": 11, "zwölf": 12}.get(wort)


@dataclass
class Adr:
    gesetzesnummer: str
    typ: str                                            # "K" | "Vertrag"
    nor: str                                            # § 0
    nors: list[str]
    titel: str                                          # Kurztitel des RIS
    fund: tuple[str, int, int]                          # ("" | "III", Nr, Jahr)
    inkraft: str
    ausser_ris: str | None                              # Ausserkrafttretensdatum im RIS (Sondervereinbarung mit Ablauf)
    ausgabe: str | None
    ausgabe_beleg: str | None                           # "bgblAuth" | "bgblPdf"
    art: str | None                                     # "widerruf" | "obsolet" | "vereinbarung"
    stelle: str | None = None                           # Ressort des Bundesministers laut Langtitel
    datiert: str | None = None
    eingang: tuple[int, int, int | None, int] | None = None   # (Paragraph, Absatz, Ziffer, Jahr des Bundesgesetzblattgesetzes)
    nummer: str | None = None                           # „M76“
    grundlage: list[str] = field(default_factory=list)
    staaten: list[str] | None = None
    zahl_titel: int | None = None
    widerrufene: list[tuple[str, int, int]] = field(default_factory=list)
    fussnote: tuple[str, int, int] | None = None
    seite: str | None = None                            # "oesterreich" | "andere" | "obsolet"
    schreiben: str | None = None
    ausser_kraft: str | None = None
    unterzeichnet: str | None = None                    # Österreich
    unterzeichner: list[tuple[str, str]] = field(default_factory=list)
    geltung_ab: str | None = None
    geltung_bis: str | None = None
    beitritte: list[tuple[str, tuple[str, int, int]]] = field(default_factory=list)
    geltungsbereich: list[tuple[str, int, int]] = field(default_factory=list)
    geaendert_durch: str | None = None


ADR_AUSGEGEBEN = re.compile(rf"Ausgegeben a ?m\s+(?P<t>\d{{1,2}})\.?\s+(?P<m>{_NO_MONATE_RE})\s+(?P<j>(?:19|20)\d{{2}})")


def adr_ausgabe_text(text: str) -> str | None:
    """Der Tag der Ausgabe auf Seite 1 des Stücks; wie `no_ausgabe`, auch wo die Textebene den Punkt hinter dem Tag auslässt („Ausgegeben am 27 Mai 1994“)."""
    t = no_ausgabe(text)
    if t:
        return t
    m = ADR_AUSGEGEBEN.search(text[:3000])
    return adr_datum(m) if m else None


def adr_titel_schluessel(lang: str) -> str | None:
    """Der Anfang des Titels nach ‚betreffend (den) …‘ bzw. ‚VEREINBARUNG …‘ (kleingeschrieben, höchstens 70 Zeichen): So steht die Kundmachung im Inhaltsverzeichnis des Stücks (‚Kundmachung: Widerruf der Vereinbarung zwischen …‘,
    ‚Vereinbarung zwischen der für das ADR zuständigen Behörde …‘)."""
    t = re.sub(r"\s+", " ", lang.replace("<br/>", " "))
    m = re.search(r"\bbetreffend (?:den |die |das )?(.+)", t) or re.search(r"\bVEREINBARUNG (.+)", t) or re.search(r"\bMultilaterale Vereinbarung (.+)", t)
    return m.group(1)[:70].lower() if m else None


def adr_stueck_ausgabe(q: "Quelle", nr: int, jahr: int, teil: str, lang: str = "") -> str | None:
    """Der Tag der Ausgabe des Stücks (RIS `BgblAlt`/`BgblPdf`) aus „Ausgegeben am …“, wo das Stück diese Kundmachung führt: mit der Nummer als Überschrift („627. Kundmachung des Bundesministers … ADR“, höchstens 900
    Zeichen bis zum ‚ADR‘) oder, wo die Textebene die Nummern verstümmelt (Stücke 1996: „&#  Kundmachung: Widerruf …“), mit dem Anfang des Titels im Inhaltsverzeichnis."""
    text = q.bgbl_stueck_oder_nichts(nr, jahr, teil)
    if text is None:
        return None
    flach = re.sub(r"\s+", " ", text)
    ziffern = r" ?".join(str(nr))
    for m in re.finditer(rf"(?<![\d/]) ?{ziffern} ?\. (?!Stück)(.{{0,900}})", flach):
        if "ADR" in m.group(1):
            return adr_ausgabe_text(text)
    schl = adr_titel_schluessel(lang)
    if schl and schl in flach.lower():
        return adr_ausgabe_text(text)
    return None


def adr_ausser_kraft(body: str) -> str | None:
    """Der Tag, an dem die widerrufene Vereinbarung nach dem Wortlaut außer Kraft getreten ist: „mit Wirksamkeit vom D bestätigt“, „… hat am D zugestimmt; die Vereinbarung ist demgemäß mit diesem Datum
    außer Kraft getreten“ (das Datum des Satzteils davor) oder „auf Grund der mit D in Kraft getretenen …“; sonst `None`."""
    m = re.search(rf"mit Wirksamkeit vom {ADR_DATUM.pattern}", body)
    if m:
        return adr_datum(m)
    m = re.search(r";\s*die Vereinbarung(?:en)? (?:ist|sind) demgemäß mit diesem Datum außer Kraft getreten", body)
    if m:
        ds = list(ADR_DATUM.finditer(body[max(0, m.start() - 250): m.start()]))
        if ds:
            return adr_datum(ds[-1])
    m = re.search(rf"mit {ADR_DATUM.pattern} in Kraft getreten(?:en)?", body)
    if m and re.search(r"obsolet", body):
        return adr_datum(m)
    return None


def adr_schreiben(body: str) -> str | None:
    """Der Tag des Schreibens (oder der Note), mit dem die Vereinbarung widerrufen wurde („mit Schreiben des … vom 11. Juli 1990, Zl. …, seitens …“); nur im ersten Satz, vor ‚widerrufen‘ oder ‚obsolet‘."""
    erster = re.split(r"\b(?:widerrufen|obsolet)\b", body, maxsplit=1)[0]
    m = re.search(rf"(?:Schreiben|Note)\b.*?\b(?:vom|am)\s+{ADR_DATUM.pattern}", erster)
    return adr_datum(m) if m else None


def adr_seite(body: str) -> str | None:
    """Von welcher Seite der Widerruf kommt: ‚oesterreich‘ („seitens der Republik Österreich“), ‚andere‘ („seitens der Bundesrepublik Deutschland mit Schreiben … für obsolet erklärt“: auch dann, wenn der Wortlaut
    ‚obsolet‘ sagt, weil ein Schreiben vorliegt; BGBl. Nr. 232/1996) oder ‚obsolet‘ (ohne Schreiben, durch Änderung der Anlagen A und B oder durch eine neuere Vereinbarung)."""
    if re.search(r"seitens der Republik Österreich", body):
        return "oesterreich"
    if re.search(r"seitens |durch die für das ADR zuständige Behörde", body):
        return "andere"
    if re.search(r"obsolet", body):
        return "obsolet"
    return None


def adr_widerrufene(body: str, fussnote: tuple[str, int, int] | None, art: str | None) -> list[tuple[str, int, int]]:
    """Die Fundstellen der widerrufenen Vereinbarungen: jede „(BGBl. Nr. a/b)“ im ersten Satz (vor ‚wurde(n)‘/‚ist‘/‚sind‘ … ‚widerrufen‘), nicht die „idF“-Änderungen; gibt der Text keine an und
    ist es keine ‚obsolet‘-Kundmachung, die Fundstelle der Fußnote („*1) Kundgemacht in BGBl. Nr. 489/1977“)."""
    erster = re.split(r"_{5,}|-{5,}", body, maxsplit=1)[0]                                    # ohne die Fußnote
    erster = re.split(r"\s(?:ist|sind|wurde|wurden)\s+(?:auf ?grund|mit|seitens|von|am|durch|nach|für)\b", erster, maxsplit=1)[0]
    aus: list[tuple[str, int, int]] = []
    for m in ADR_FUND.finditer(erster):
        davor = erster[max(0, m.start() - 12): m.start()]
        if re.search(r"(?:idF|Fassung)\s*$", davor):
            continue
        f = adr_fund(m)
        if f not in aus:
            aus.append(f)
    if not aus and fussnote is not None and art == "widerruf":
        aus = [fussnote]
    return aus


def adr_kopf_staaten(kopf: str) -> list[tuple[str, tuple[str, int, int]]]:
    """Die Zeilen ‚*Belgien III 143/1998‘ im Kopf einer Sondervereinbarung im RIS (Staat und Fundstelle der Kundmachung seines Beitritts; ohne Teil: die Vereinbarung selbst im alten BGBl)."""
    aus = []
    for m in re.finditer(r"\*(?P<s>[A-ZÄÖÜ][^*]*?),? (?:(?P<t>III) )?(?P<n>\d+)/(?P<j>\d{4})(?=\s|$)", kopf):
        name = m.group("s").strip(" ,")
        aus.append(({"Tschechische R": "Tschechische Republik", "Tschechische Rep": "Tschechische Republik"}.get(name, name),
                    (m.group("t") or "", int(m.group("n")), int(m.group("j")))))
    return aus


def adr_unterzeichnung(kopf: str) -> tuple[str | None, list[tuple[str, str]]]:
    """Unterzeichnung nach dem Kopf: ‚… wurde von Österreich am 3. September 1998 unterzeichnet‘ (Tag Österreichs), ‚… von Österreich am D und von Deutschland am D unterzeichnet‘, ‚Datum der Unterzeichnung: Frankreich 15. Juli 1998 Belgien
    28. August 1998‘ (die anderen Staaten)."""
    oest = None
    andere: list[tuple[str, str]] = []
    m = re.search(rf"Vereinbarung wurde von Österreich am {ADR_DATUM.pattern}(?P<r>.*?)unterzeichnet", kopf)
    if m:
        oest = adr_datum(m)
        for n in re.finditer(rf"und von (?P<s>[A-ZÄÖÜ][a-zäöüß]+(?: [A-ZÄÖÜ][a-zäöüß]+)?) am {ADR_DATUM.pattern}", kopf[m.start(): m.end()]):
            andere.append((n.group("s"), adr_datum(n)))
    z = re.search(r"Datum der Unterzeichnung:\s*(?P<l>.*?)(?:e-rk\d|\d\d\.\d\d\.\d{4}\s+\d{8}|$)", kopf)
    if z:
        for n in re.finditer(rf"(?P<s>[A-ZÄÖÜ][a-zäöüß]+(?: [A-ZÄÖÜ][a-zäöüß]+)?)\s+{ADR_DATUM.pattern}", z.group("l")):
            andere.append((n.group("s"), adr_datum(n)))
    return oest, andere


def adr(q: Quelle, e: Eintrag, offen: list[str]) -> Adr:
    docs = q.bestimmungen(e.gesetzesnummer, e.land)
    felder = [doc_felder(d) for d in docs]
    p0 = [f for f in felder if f["bezeichnung"] == "§ 0"]
    a1 = [f for f in felder if f["bezeichnung"] == "Art. 1"]
    if len(p0) != 1:
        raise ValueError(f"{e.gesetzesnummer}: nicht genau ein § 0")
    k0 = p0[0]
    org, geaendert = vf_organ(k0["organ"])
    if org is None or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: Fundstelle oder Inkrafttreten nicht gelesen ({k0['organ']!r})")
    kopf = re.sub(r"\s+", " ", q.text(k0["nor"]))
    typ = "K" if next(x for x in json.loads((ROOT / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
                      if x["kreis"] == "Bund" and x["gesetzesnummer"] == e.gesetzesnummer)["typ"] == "K" else "Vertrag"
    a = Adr(gesetzesnummer=e.gesetzesnummer, typ=typ, nor=k0["nor"], nors=[f["nor"] for f in felder if f["nor"] != k0["nor"]], titel=vf_titel_norm(k0["kurztitel"]),
            fund=(org[0], org[1], org[2]), inkraft=k0["inkraft"], ausser_ris=k0["ausser"], ausgabe=None, ausgabe_beleg=None, art=None,
            geaendert_durch=(k0["aenderung"] or "").replace("\r", "") or None)
    # Tag der Ausgabe: BGBl authentisch (ab 2004), sonst das PDF des Stücks
    if org[2] >= 2004 and org[0] in ("I", "II", "III"):
        b = q.bgbl_auth(str(org[1]), org[2], org[0])
        a.ausgabe = b["Ausgabedatum"] if b is not None and b.get("Ausgabedatum") else None
        a.ausgabe_beleg = "bgblAuth" if a.ausgabe else None
    else:
        a.ausgabe = adr_stueck_ausgabe(q, org[1], org[2], org[0], k0["titel"])
        a.ausgabe_beleg = "bgblPdf" if a.ausgabe else None
    if a.ausgabe is None:
        offen.append(f"{e.gesetzesnummer}: Ausgabedatum von BGBl. {org[0] + ' ' if org[0] else ''}Nr. {org[1]}/{org[2]} nicht gelesen")
    lang = k0["titel"].replace("\xa0", " ").replace("<br/>", " ")
    lang = re.sub(r"\s+", " ", lang).strip()
    lang = re.sub(r"\s*StF: BGBl.*$", "", lang)
    body = None
    if len(a1) == 1:
        body = vf_koerper(q.text(a1[0]["nor"]), "Art. 1")
    if typ == "K":
        m = ADR_STELLE.match(lang)
        a.stelle = m.group("r") if m else None
        d = ADR_DATIERT.match(lang)
        a.datiert = adr_datum(d) if d else None
        m = ADR_EINGANG.search(kopf) or (ADR_EINGANG.search(body) if body else None)
        a.eingang = (int(m.group("p")), int(m.group("a")), int(m.group("z")) if m.group("z") else None, int(m.group("j"))) if m else None
        if body is None:
            offen.append(f"{e.gesetzesnummer}: {e.titel}: Wortlaut (Art. 1) nicht gelesen")
            return a
        a.art = "obsolet" if "obsolet" in body else ("widerruf" if "widerrufen" in body else None)
        fn = re.search(r"\*1\) Kundgemacht in (BGBl\.?\s*(?:I{1,3}\s+)?Nr\.\s*\d+\s*/\s*\d{4})", body)
        a.fussnote = adr_fund(ADR_FUND.search(fn.group(1))) if fn else None
        a.seite = adr_seite(body)
        a.schreiben = adr_schreiben(body)
        a.ausser_kraft = adr_ausser_kraft(body)
        a.staaten = adr_zwischen(body)
        a.grundlage = adr_rn(body)
        a.widerrufene = adr_widerrufene(body, a.fussnote, a.art)
        zahlen = [adr_zahl(m.group("z")) for t in (lang, k0["kurztitel"]) for m in ADR_ZAHL_ZIFFER.finditer(t)]
        a.zahl_titel = next((x for x in zahlen if x is not None), None)
        name = f"{e.gesetzesnummer} ({a.titel[:50]})"
        if a.art is None:
            offen.append(f"{name}: Art (Widerruf oder obsolet) nicht gelesen")
        if a.stelle is None:
            offen.append(f"{name}: kundmachende Stelle nicht gelesen")
        if a.eingang is None:
            offen.append(f"{name}: Eingang (§ 2 Abs 2 BGBlG) nicht gelesen")
        if a.ausser_kraft is None:
            offen.append(f"{name}: Tag des Außerkrafttretens nicht gelesen")
        if a.staaten is None:
            offen.append(f"{name}: Staaten nicht gelesen")
        if not a.widerrufene:
            offen.append(f"{name}: keine widerrufene Vereinbarung (Fundstelle) gelesen")
        return a
    # Sondervereinbarung (Staatsvertrag)
    a.art = "vereinbarung"
    m = ADR_MNR.search(lang)
    a.nummer = f"M{m.group('n')}" if m else None
    a.grundlage = adr_rn(lang)
    a.staaten = adr_zwischen(lang)
    kopf_rest = kopf
    a.beitritte = adr_kopf_staaten(kopf_rest)
    a.geltungsbereich = [adr_fund(x) for x in re.finditer(r"BGBl\. III Nr\. (\d+)/(\d{4}) \(K – Geltungsbereich\)", (k0["aenderung"] or "").replace("BGBl. III", "BGBl. III"))
                         for x in [ADR_FUND.search(x.group(0))]] if k0["aenderung"] else []
    a.unterzeichnet, a.unterzeichner = adr_unterzeichnung(kopf)
    if body is not None:
        gs = {adr_datum(g) for g in re.finditer(rf"\bbis (?:zum |einschließlich )?{ADR_DATUM.pattern}", body)}
        a.geltung_bis = next(iter(gs)) if len(gs) == 1 else None
        v = re.search(rf"frühestens ab\s+{ADR_DATUM.pattern}", body)
        a.geltung_ab = adr_datum(v) if v else None
    else:
        offen.append(f"{e.gesetzesnummer}: {e.titel}: Wortlaut (Art. 1) nicht gelesen")
    name = f"{e.gesetzesnummer} ({a.titel[:50]})"
    if a.nummer is None and a.fund[0] == "III":
        offen.append(f"{name}: Nummer der Vereinbarung (M …) nicht gelesen")
    if not a.grundlage:
        offen.append(f"{name}: Grundlage im ADR (Rn. oder Abschnitt) nicht gelesen")
    return a


# (Gesetzesnummer, Paragraph „Kundmachung“ und „Beginn der Rechtsverbindlichkeit“, erster Tag, letzter Tag des Gesetzes): Bundesgesetzblattgesetz 1985 (24. 5. 1985 bis 31. 12. 1996), „Bundesgesetzblatt 1996“
# (1. 1. 1997 bis 31. 12. 2003), Bundesgesetzblattgesetz 2004 (ab 1. 1. 2004; § 5 Teile des Bundesgesetzblatts, § 11 Beginn)
ADR_BGBLG = [("10000816", "2", "4", "1985-05-24", "1996-12-31"), ("10001415", "2", "4", "1997-01-01", "2003-12-31"), ("20002988", "5", "11", "2004-01-01", None)]


def adr_bgblg_kette(q: Quelle, offen: list[str], gn: str, para: str, start: str, ende: str | None) -> list[tuple[str, str, str | None]]:
    """Die Fassungen des Paragraphen `para` des Gesetzes `gn` von `start` bis zum Ende des Gesetzes (`ende`; `None`: bis heute), je (Dokumentnummer, Beginn, Ende); jede Fassung wird zum Tag nach dem Ende der vorigen abgefragt."""
    aus: list[tuple[str, str, str | None]] = []
    tag = start
    for _ in range(40):
        r = q.norm_fassung(gn, para, tag)
        if len(r) != 1:
            offen.append(f"Gesetzesnummer {gn} § {para}: am {tag} nicht genau eine Fassung ({len(r)})")
            break
        aus.append((r[0]["nor"], r[0]["inkraft"], r[0]["ausser"]))
        if r[0]["ausser"] is None or (ende is not None and r[0]["ausser"] >= ende):
            break
        tag = (datetime.date.fromisoformat(r[0]["ausser"]) + datetime.timedelta(days=1)).isoformat()
    else:
        offen.append(f"Gesetzesnummer {gn} § {para}: Kette der Fassungen nicht beendet")
    return aus


def adr_bgblg_fassungen(q: Quelle, offen: list[str]) -> tuple[list[tuple[str, str, str | None]], list[tuple[str, str, str | None]]]:
    """(Kundmachung, Beginn der Rechtsverbindlichkeit): die Fassungen von § 2 des Bundesgesetzblattgesetzes 1985 und des Bundesgesetzblattes 1996 sowie von § 5 des Bundesgesetzblattgesetzes 2004 (die Vorschriften, was im
    Bundesgesetzblatt kundzumachen ist und in welchem Teil), und von § 4 Abs 1 beider alter Gesetze und § 11 Abs 1 des Gesetzes 2004 (Beginn der Rechtsverbindlichkeit); je eine lückenlose Kette von 24. 5. 1985 bis heute."""
    kund: list[tuple[str, str, str | None]] = []
    beginn: list[tuple[str, str, str | None]] = []
    for gn, p_kund, p_beginn, start, ende in ADR_BGBLG:
        kund += adr_bgblg_kette(q, offen, gn, p_kund, start, ende)
        beginn += adr_bgblg_kette(q, offen, gn, p_beginn, start, ende)
    for name, kette in (("Kundmachung", kund), ("Beginn", beginn)):
        for a, b in zip(kette, kette[1:]):
            if a[2] is None or (datetime.date.fromisoformat(a[2]) + datetime.timedelta(days=1)).isoformat() != b[1]:
                offen.append(f"BGBlG ({name}): {a[0]} endet {a[2]}, {b[0]} beginnt {b[1]}: nicht lückenlos")
    return kund, beginn


def lean_adr_fund(f: tuple[str, int, int]) -> str:
    return f"⟨{ {'': 'BglTeil.alt', 'I': 'BglTeil.i', 'II': 'BglTeil.ii', 'III': 'BglTeil.iii'}[f[0]] }, {f[1]}, {f[2]}⟩"


def adr_lean(q: Quelle, offen: list[str]) -> str:
    liste = [adr(q, e, offen) for e in eintraege("adr-kundmachungen")]
    liste.sort(key=lambda a: (a.fund[2], a.fund[0] == "III", a.fund[1], a.gesetzesnummer))
    kund, beginn = adr_bgblg_fassungen(q, offen)
    nummern = [a.gesetzesnummer for a in liste]
    if len(set(nummern)) != len(nummern):
        offen.append("Gesetzesnummern doppelt")
    def kette(f: list[tuple[str, str, str | None]]) -> str:
        return ",\n".join(f"    ⟨{lean_string(nor)}, {lean_datum_pflicht(von)}, {lean_datum(bis)}⟩" for nor, von, bis in f)
    z = [KOPF, "import AustrianLawLean.Gruppen.AdrKundmachungen\n\nnamespace AustrianLawLean.Gruppen.AdrKundmachungen\n\n",
         "/-- Die Fassungen der Vorschriften über das Bundesgesetzblatt (Dokumentnummer, Beginn, Ende), je eine lückenlose Kette von 24. 5. 1985 bis heute: `kundmachung` sind § 2 des Bundesgesetzblattgesetzes 1985, § 2 des Bundesgesetzblattes 1996 (im RIS\n"
         "‚Bundesgesetzblatt 1996‘) und § 5 des Bundesgesetzblattgesetzes 2004 (was kundzumachen ist, in welchem Teil), `beginn` sind § 4 Abs 1 der beiden alten Gesetze und § 11 Abs 1 des Gesetzes 2004 (Beginn der Rechtsverbindlichkeit). Erzeugt aus dem RIS\n"
         "(Abfrage mit der Fassung zum jeweiligen Beginn). -/\n",
         "def rechtsgrundlagen : Rechtsgrundlagen where\n  kundmachung := [\n", kette(kund), "\n  ]\n  beginn := [\n", kette(beginn), "\n  ]\n\n"]
    z.append(f"/-- Alle {len(liste)} Kundmachungen im RIS-Bestand der Gruppe `adr-kundmachungen` (Bund; Typ K und ‚Vertrag – Multilateral‘ mit Kurztitel ‚ADR …‘, ohne das ADR selbst), nach Jahr und Nummer geordnet. -/\n"
             "def daten : List Kundmachung := [\n")
    for i, a in enumerate(liste):
        z.append(f"  {{ titel := {lean_string(a.titel)}, fundstelle := {lean_adr_fund(a.fund)},\n"
                 f"    gesetzesnummer := {lean_string(a.gesetzesnummer)}, nor := {lean_string(a.nor)}, bestimmungen := [{', '.join(lean_string(x) for x in a.nors)}],\n"
                 f"    art := {'none' if a.art is None else 'some .' + a.art}, ausgabe := {lean_datum(a.ausgabe)}, ausgabeBeleg := {'none' if a.ausgabe_beleg is None else 'some .' + a.ausgabe_beleg},\n"
                 f"    inkraft := {lean_datum_pflicht(a.inkraft)}, ausserRis := {lean_datum(a.ausser_ris)},\n"
                 f"    stelle := {lean_option_string(a.stelle)}, datiert := {lean_datum(a.datiert)},\n"
                 f"    eingang := {'none' if a.eingang is None else f'some ⟨{a.eingang[0]}, {a.eingang[1]}, {lean_option_nat(a.eingang[2])}, {a.eingang[3]}⟩'},\n"
                 f"    nummer := {lean_option_string(a.nummer)}, grundlage := [{', '.join(lean_string(x) for x in a.grundlage)}],\n"
                 f"    staaten := {lean_liste(a.staaten, lean_string)}, zahlImTitel := {lean_option_nat(a.zahl_titel)},\n"
                 f"    widerrufene := [{', '.join(lean_adr_fund(f) for f in a.widerrufene)}], fussnote := {'none' if a.fussnote is None else 'some ' + lean_adr_fund(a.fussnote)},\n"
                 f"    seite := {'none' if a.seite is None else 'some .' + a.seite}, schreiben := {lean_datum(a.schreiben)}, ausserKraft := {lean_datum(a.ausser_kraft)},\n"
                 f"    unterzeichnet := {lean_datum(a.unterzeichnet)}, unterzeichner := [{', '.join('⟨' + lean_string(s) + ', ' + lean_datum_pflicht(d) + '⟩' for s, d in a.unterzeichner)}],\n"
                 f"    geltungAb := {lean_datum(a.geltung_ab)}, geltungBis := {lean_datum(a.geltung_bis)},\n"
                 f"    beitritte := [{', '.join('⟨' + lean_string(s) + ', ' + lean_adr_fund(f) + '⟩' for s, f in a.beitritte)}],\n"
                 f"    geltungsbereich := [{', '.join(lean_adr_fund(f) for f in a.geltungsbereich)}], geaendertDurch := {lean_option_string(a.geaendert_durch)} }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.AdrKundmachungen\n")
    return "".join(z)


# --- Gruppe 12: Name, Abkürzung und Emblem internationaler Organisationen (Kundmachungen nach § 4 Abs 1 Z 1 lit c Markenschutzgesetz 1970) -----------------------

EMB_GUETER = {"Name": ("name", False), "Namen": ("name", True), "Abkürzung": ("abkuerzung", False), "Abkürzungen": ("abkuerzung", True),
              "Emblem": ("emblem", False), "Emblems": ("emblem", False), "Embleme": ("emblem", True), "Fahne": ("fahne", False), "Flagge": ("flagge", False)}
EMB_SPRACHEN = ("Arabisch", "Chinesisch", "Dänisch", "Deutsch", "Englisch", "Finnisch", "Französisch", "Isländisch", "Japanisch", "Norwegisch", "Portugiesisch",
                "Russisch", "Schwedisch", "Spanisch")
_EMB_SPR = "(?:" + "|".join(EMB_SPRACHEN) + ")"
_EMB_SPRLISTE = rf"{_EMB_SPR}(?:(?:, | und ){_EMB_SPR})*"
# Ein Gut: ‚der Name‘, ‚die Abkürzungen (in Englisch und Französisch)‘, ‚das neue Emblem‘, ‚des Emblems‘, ‚das Emblem in Spanisch und Portugiesisch‘.
EMB_GUT = re.compile(rf"(?:(?:der|die|das|den|des|dem) )?(?P<neu>neue[sn]? )?(?P<g>Namen|Name|Abkürzungen|Abkürzung|Embleme|Emblems|Emblem|Fahne|Flagge)\b"
                     rf"(?: \((?:jeweils )?in (?P<s1>{_EMB_SPRLISTE})\)| in (?P<s2>{_EMB_SPRLISTE})\b| \((?:sowohl in Farbe als auch in schwarzweiß)\))?")
EMB_VERBINDER = re.compile(r"(?:, sowie|,| und| sowie)? ?")
EMB_GRENZE = re.compile(r"(?:, | und | sowie )(?=(?:der|die|den) Namen?\b)")
EMB_ABK = re.compile(r"\s*\(([A-ZÄÖÜ]{2,}[A-Za-zÄÖÜ0-9-]{0,9})\)$")
EMB_FUSSNOTE = re.compile(r"\s+\d\s?\)$")
EMB_EINGANG = re.compile(r"^Auf Grund des § (?P<p>\d+) Abs\. (?P<a>\d+)(?: Z (?P<z>\d+))?(?: lit\. ?(?P<l>[a-z]))? des Markenschutzgesetzes 1970, BGBl\. Nr\. 260, "
                         r"zuletzt geändert durch (?P<idf>.+?), wird im Einvernehmen mit (?P<ev>.+?) kundgemacht, (?:daß|dass) (?P<rest>.+)$")
EMB_ORT = "im Markenregister des Österreichischen Patentamtes für jedermann zur Einsicht aufliegen"
EMB_STELLE = re.compile(r"^Kundmachung (?:des|der) (?P<amt>Bundesminister(?:s|in)?) für (?P<r>.+?) betreffend (?P<geg>.+)$")
EMB_EV = re.compile(r"^(?:dem|der) Bundesminister(?:in)? für (?P<r>.+)$")


@dataclass
class EmbEinzel:
    gut: str
    mehrere: bool
    neu: bool


@dataclass
class EmbGegenstand:
    organisation: str
    abkuerzung: str | None
    gueter: list[EmbEinzel]
    sprachen: list[str]


@dataclass
class Emb:
    gesetzesnummer: str
    nor: str
    nor1: str | None
    titel: str
    fund: tuple[str, int, int]
    inkraft: str
    ausgabe: str | None
    ausgabe_beleg: str | None
    stelle: str | None = None
    einvernehmen: str | None = None
    eingang: tuple[int, int, int | None, str | None] | None = None
    wirkung: str | None = None                       # "ausschluss" (Registrierung ausgeschlossen) | "verbot" (§ 6 Abs 1 MSchG ist anzuwenden)
    geaendert_durch: list[tuple[str, int, int]] = field(default_factory=list)
    einsicht: str | None = None
    gegenstaende: list[EmbGegenstand] = field(default_factory=list)
    langtitel: list[EmbGegenstand] = field(default_factory=list)
    kurztitel_gueter: list[str] = field(default_factory=list)
    fussnote: list[tuple[str, int, int]] = field(default_factory=list)


def emb_gegenstaende(s: str) -> list[EmbGegenstand] | None:
    """Die Gegenstände einer Aufzählung ‚der Name, die Abkürzung und das Emblem der Organisation X sowie der Name … der Y‘ (auch im Akkusativ des Langtitels und im Genitiv
    ‚der Namen, der Abkürzungen, des Emblems und der Fahne des X‘): je Organisation die Güter in der Reihenfolge des Wortlauts, die Sprachen und die Abkürzung in Klammern am
    Ende des Namens; `None`, wo der Text nicht ganz so gebaut ist (es wird nie geraten)."""
    s = re.sub(r"\s+", " ", s).strip().rstrip(",")
    aus: list[EmbGegenstand] = []
    pos = 0
    while pos < len(s):
        gueter: list[EmbEinzel] = []
        sprachen: list[str] = []
        while True:
            m = EMB_GUT.match(s, pos)
            if not m:
                break
            g, mehr = EMB_GUETER[m.group("g")]
            if m.group("g") == "Namen" and s[pos:m.start("g")].strip() == "den":      # ‚den Namen‘ ist der Akkusativ des Singulars (Langtitel, ‚Anwendung findet auf den Namen‘)
                mehr = False
            gueter.append(EmbEinzel(g, mehr, bool(m.group("neu"))))
            for sp in (m.group("s1"), m.group("s2")):
                if sp:
                    sprachen += [x for x in re.split(r", | und ", sp) if x not in sprachen]
            pos = m.end()
            v = EMB_VERBINDER.match(s, pos)
            nach = v.end() if v else pos
            if EMB_GUT.match(s, nach):
                pos = nach
            else:
                break
        if not gueter:
            return None
        r = re.match(r" ?(?:des|der|dem|den) (?P<o>.+)$", s[pos:])
        if not r:
            return None
        rest = r.group("o")
        g = EMB_GRENZE.search(rest)
        org = rest[:g.start()] if g else rest
        pos = len(s) if not g else pos + r.start("o") + g.end()
        org = EMB_FUSSNOTE.sub("", org.strip())
        a = EMB_ABK.search(org)
        aus.append(EmbGegenstand(org, a.group(1) if a else None, gueter, sprachen))
    return aus


def emb_kurztitel_gueter(kurz: str) -> list[str]:
    """Die Güter, die der Kurztitel nennt (‚Name, Abkürzung und Emblem - …‘, ‚Name, Abkürzung, Fahne und Emblem der …‘), in der Reihenfolge."""
    aus: list[str] = []
    pos = 0
    while True:
        m = EMB_GUT.match(kurz, pos)
        if not m:
            break
        aus.append(EMB_GUETER[m.group("g")][0])
        v = EMB_VERBINDER.match(kurz, m.end())
        pos = v.end() if v else m.end()
    return aus


def emb_wortlaut(q: "Quelle", k0: dict, a1: dict | None) -> str | None:
    """Der Wortlaut der Kundmachung: Art. 1 (bei 27 Kundmachungen) oder der Text des Kopfes hinter ‚StF: BGBl. II Nr. …‘ (bei den 16 anderen)."""
    if a1 is not None:
        return vf_koerper(q.text(a1["nor"]), "Art. 1")
    kopf = re.sub(r"\s+", " ", q.text(k0["nor"]))
    m = re.search(r"StF: BGBl\. II Nr\. \d+/\d{4} (?P<t>Auf Grund .+)$", kopf)
    return m.group("t").strip() if m else None


def emb(q: Quelle, e: Eintrag, offen: list[str]) -> Emb:
    docs = q.bestimmungen(e.gesetzesnummer, e.land)
    felder = [doc_felder(d) for d in docs]
    p0 = [f for f in felder if f["bezeichnung"] == "§ 0"]
    a1 = [f for f in felder if f["bezeichnung"] == "Art. 1"]
    if len(p0) != 1 or len(a1) > 1 or len(felder) != 1 + len(a1):
        raise ValueError(f"{e.gesetzesnummer}: nicht § 0 und höchstens Art. 1")
    k0 = p0[0]
    org, geaendert = vf_organ(k0["organ"])
    if org is None or org[0] != "II" or k0["inkraft"] is None:
        raise ValueError(f"{e.gesetzesnummer}: keine Fundstelle im BGBl. II ({k0['organ']!r})")
    x = Emb(gesetzesnummer=e.gesetzesnummer, nor=k0["nor"], nor1=a1[0]["nor"] if a1 else None, titel=vf_titel_norm(k0["kurztitel"]), fund=(org[0], org[1], org[2]),
            inkraft=k0["inkraft"], ausgabe=None, ausgabe_beleg=None)
    name = f"{e.gesetzesnummer} ({x.titel[:50]})"
    # Tag der Kundmachung: BGBl authentisch (ab 2004), davor der Kopf des Stücks (RIS ‚BgblPdf‘: ‚Ausgegeben am …‘)
    if org[2] >= 2004:
        b = q.bgbl_auth(str(org[1]), org[2], "II")
        x.ausgabe = b["Ausgabedatum"] if b is not None and b.get("Ausgabedatum") else None
        x.ausgabe_beleg = "bgblAuth" if x.ausgabe else None
    else:
        text = q.bgbl_stueck_oder_nichts(org[1], org[2], "II")
        x.ausgabe = adr_ausgabe_text(text) if text else None
        x.ausgabe_beleg = "bgblPdf" if x.ausgabe else None
    if x.ausgabe is None:
        offen.append(f"{name}: Ausgabetag von BGBl. II Nr. {org[1]}/{org[2]} nicht gelesen")
    lang = re.sub(r"\s+", " ", k0["titel"].replace("\xa0", " ").replace("<br/>", " ")).strip()
    lang = re.sub(r"\s*StF: BGBl.*$", "", lang)
    m = EMB_STELLE.match(lang)
    if m:
        x.stelle = m.group("r") if "betreffend" not in m.group("r") else None
        x.langtitel = emb_gegenstaende(re.sub(r"^Unterschutzstellung ", "", m.group("geg"))) or []
    if x.stelle is None:
        offen.append(f"{name}: kundmachende Stelle nicht aus dem Langtitel gelesen")
    if not x.langtitel:
        offen.append(f"{name}: Gegenstände des Langtitels nicht gelesen")
    x.kurztitel_gueter = emb_kurztitel_gueter(x.titel)
    wort = emb_wortlaut(q, k0, a1[0] if a1 else None)
    if wort is None:
        offen.append(f"{name}: Wortlaut nicht gelesen")
        return x
    fn = re.search(r"_{5,}\s*\d\s?\)\s*(?P<t>.+)$", wort)
    haupt = wort[:fn.start()] if fn else wort
    if fn:
        x.fussnote = [adr_fund(f) for f in ADR_FUND.finditer(fn.group("t"))]
    m = EMB_EINGANG.match(haupt.strip())
    if not m:
        offen.append(f"{name}: Wortlaut ohne das Muster ‚Auf Grund des § … des Markenschutzgesetzes 1970 … wird … kundgemacht, dass …‘ (nicht gelesen)")
        return x
    x.eingang = (int(m.group("p")), int(m.group("a")), int(m.group("z")) if m.group("z") else None, m.group("l"))
    x.geaendert_durch = [adr_fund(f) for f in ADR_FUND.finditer(m.group("idf"))]
    ev = EMB_EV.match(m.group("ev"))
    x.einvernehmen = None
    if ev and re.fullmatch(r"(?:dem|der) Bundesminister(?:in)? für .+", m.group("ev")):
        x.einvernehmen = ev.group("r")
    else:
        offen.append(f"{name}: Einvernehmen nicht gelesen ({m.group('ev')!r})")
    rest = m.group("rest")
    if x.eingang[0] == 4 and rest.endswith(f", welche {EMB_ORT}, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind."):
        x.wirkung = "ausschluss"
        geg = rest[: -len(f", welche {EMB_ORT}, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen sind.")]
        x.einsicht = EMB_ORT
    elif x.eingang[0] == 4 and rest.endswith(f", welche {EMB_ORT}, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen ist."):
        x.wirkung = "ausschluss"
        geg = rest[: -len(f", welche {EMB_ORT}, von der Registrierung nach dem Markenschutzgesetz ausgeschlossen ist.")]
        x.einsicht = EMB_ORT
    else:
        v = re.match(rf"§ 6 Abs\. 1 des Markenschutzgesetzes 1970 auf (?P<g>.+?) Anwendung findet, welche {EMB_ORT}\.$", rest)
        if x.eingang[:2] == (6, 2) and v:
            x.wirkung = "verbot"
            geg = v.group("g")
            x.einsicht = EMB_ORT
        else:
            offen.append(f"{name}: Rechtsfolge des Wortlauts nicht gelesen")
            return x
    # ‚der Name … des Rahmenübereinkommens … (New York, 1992) 1 )‘: die Fußnotenmarke gehört nicht zum Namen
    g = emb_gegenstaende(geg)
    if g is None:
        offen.append(f"{name}: Gegenstände des Wortlauts nicht gelesen")
        return x
    x.gegenstaende = g
    return x


# (Rechtsgrundlagen und Lean-Ausgabe der Gruppe ‚embleme‘)
EMB_ERSTER_TAG = "1997-01-01"
EMB_LETZTER_TAG_KUNDMACHUNG = "2013-06-30"      # letzte Fassung von § 4 BGBlG 2004, die für Kundmachungen bis 2012 gilt (die Kette endet hier, nicht heute)
EMB_GUT_LEAN = {"name": "name", "abkuerzung": "abkuerzung", "emblem": "emblem", "fahne": "fahne", "flagge": "flagge"}
EMB_NOVELLEN_AB = 1993


def emb_aenderungen(q: Quelle, offen: list[str]) -> list[tuple[tuple[str, int, int], str]]:
    """Die Änderungen des Markenschutzgesetzes 1970 durch Bundesgesetze (Kopf ‚§ 0‘ des RIS) von 1993 bis 2012 mit dem Ausgabetag des Stücks (BGBl. authentisch ab 2004, davor das gedruckte Stück);
    die Kundmachung BGBl. Nr. 917/1993 (‚K über Idat‘) ist kein Bundesgesetz und steht nicht in der Liste."""
    p0 = next(f for f in (doc_felder(d) for d in q.bestimmungen("10002180", None)) if f["bezeichnung"] == "§ 0")
    aus: list[tuple[tuple[str, int, int], str]] = []
    for zeile in (p0["aenderung"] or "").replace("\r", "").split("\n"):
        m = re.match(r"BGBl\. (I )?Nr\. (\d+)/(\d{4})(?! \(K)", zeile)
        if not m or "(K " in zeile:
            continue
        teil, nr, jahr = ("I" if m.group(1) else ""), int(m.group(2)), int(m.group(3))
        if not EMB_NOVELLEN_AB <= jahr <= 2012:
            continue
        if jahr >= 2004:
            b = q.bgbl_auth(str(nr), jahr, teil)
            tag = b["Ausgabedatum"] if b is not None and b.get("Ausgabedatum") else None
        else:
            text = q.bgbl_stueck_oder_nichts(nr, jahr, teil)
            tag = adr_ausgabe_text(text) if text else None
        if tag is None:
            offen.append(f"MSchG-Änderung BGBl. {teil + ' ' if teil else ''}Nr. {nr}/{jahr}: Ausgabetag nicht gelesen")
            continue
        aus.append(((teil, nr, jahr), tag))
    return aus


def emb_rechtsgrundlagen(q: Quelle, offen: list[str]) -> dict:
    """Die Fassungen der Vorschriften, nach denen die Kundmachungen zu messen sind: Teil des Bundesgesetzblatts (§ 2 des Bundesgesetzblattes 1996 bis 2003, § 4 BGBlG 2004), Beginn der Rechtsverbindlichkeit (§ 4 bzw. § 11),
    Markenschutzgesetz 1970 § 4 und § 6, und die Änderungen des Markenschutzgesetzes."""
    kund = adr_bgblg_kette(q, offen, "10001415", "2", EMB_ERSTER_TAG, "2003-12-31") + adr_bgblg_kette(q, offen, "20002988", "4", "2004-01-01", EMB_LETZTER_TAG_KUNDMACHUNG)
    beginn = adr_bgblg_kette(q, offen, "10001415", "4", EMB_ERSTER_TAG, "2003-12-31") + adr_bgblg_kette(q, offen, "20002988", "11", "2004-01-01", None)
    m4 = adr_bgblg_kette(q, offen, "10002180", "4", EMB_ERSTER_TAG, None)
    m6 = adr_bgblg_kette(q, offen, "10002180", "6", EMB_ERSTER_TAG, None)
    for f in m4:
        if "c) aus Zeichen internationaler Organisationen" not in re.sub(r"\s+", " ", q.text(f[0])):
            offen.append(f"MSchG § 4 {f[0]}: Z 1 lit c (Zeichen internationaler Organisationen) nicht im Text")
    verbindung = [f for f in m4 if "beim Publikum den Eindruck einer Verbindung zu der betreffenden Organisation" in re.sub(r"\s+", " ", q.text(f[0]))]
    if not verbindung:
        offen.append("MSchG § 4: keine Fassung mit dem Merkmal ‚Eindruck einer Verbindung‘")
    for name, kette in (("Kundmachung", kund), ("Beginn", beginn), ("MSchG § 4", m4), ("MSchG § 6", m6)):
        for a, b in zip(kette, kette[1:]):
            if a[2] is None or (datetime.date.fromisoformat(a[2]) + datetime.timedelta(days=1)).isoformat() != b[1]:
                offen.append(f"{name}: {a[0]} endet {a[2]}, {b[0]} beginnt {b[1]}: nicht lückenlos")
    return {"kund": kund, "beginn": beginn, "m4": m4, "m6": m6, "verbindung_seit": verbindung[0][1] if verbindung else "9999-01-01", "aenderungen": emb_aenderungen(q, offen)}


def lean_emb_gegenstand(g: EmbGegenstand) -> str:
    gueter = ", ".join(f"⟨.{EMB_GUT_LEAN[e.gut]}, {'true' if e.mehrere else 'false'}, {'true' if e.neu else 'false'}⟩" for e in g.gueter)
    return f"⟨{lean_string(g.organisation)}, {lean_option_string(g.abkuerzung)}, [{gueter}], [{', '.join(lean_string(s) for s in g.sprachen)}]⟩"


def emb_lean(q: Quelle, offen: list[str]) -> str:
    liste = [emb(q, e, offen) for e in eintraege("embleme")]
    liste.sort(key=lambda x: (x.fund[2], x.fund[1], x.gesetzesnummer))
    r = emb_rechtsgrundlagen(q, offen)
    nummern = [x.gesetzesnummer for x in liste]
    if len(set(nummern)) != len(nummern):
        offen.append("Gesetzesnummern doppelt")

    def kette(f: list[tuple[str, str, str | None]]) -> str:
        return ",\n".join(f"    ⟨{lean_string(nor)}, {lean_datum_pflicht(von)}, {lean_datum(bis)}⟩" for nor, von, bis in f)

    z = [KOPF, "import AustrianLawLean.Gruppen.Embleme\n\nnamespace AustrianLawLean.Gruppen.Embleme\n\n",
         "/-- Die Fassungen der Vorschriften, nach denen die Kundmachungen zu messen sind (Dokumentnummer, Beginn, Ende): `kundmachung` ist § 2 des Bundesgesetzblattes 1996 (1. 1. 1997 bis 31. 12. 2003; im RIS ‚Bundesgesetzblatt 1996‘) und § 4 BGBlG 2004\n"
         "(ab 1. 1. 2004; bis zum 30. 6. 2013, dem Ende der Fassung, die für die letzte Kundmachung 2012 gilt), `beginn` ist § 4 Abs 1 des Bundesgesetzblattes 1996 und § 11 Abs 1 BGBlG 2004, `mschg4` und `mschg6` sind § 4 und § 6 des Markenschutzgesetzes 1970\n"
         "(ab 1. 1. 1997, jede Kette bis heute; die erste Fassung von § 6 beginnt am 1. 8. 1977). `verbindungSeit` ist der Beginn der Fassung von § 4, deren Z 1 lit c die Eignung zur Verbindung verlangt; `aenderungen` sind die Änderungen des Markenschutzgesetzes 1970 durch Bundesgesetze von 1993 bis 2012 mit dem Tag der Ausgabe.\n"
         "Erzeugt aus dem RIS (Abfrage mit der Fassung zum jeweiligen Beginn). -/\n",
         "def rechtsgrundlagen : Rechtsgrundlagen where\n  kundmachung := [\n", kette(r["kund"]), "\n  ]\n  beginn := [\n", kette(r["beginn"]), "\n  ]\n  mschg4 := [\n", kette(r["m4"]), "\n  ]\n  mschg6 := [\n", kette(r["m6"]),
         f"\n  ]\n  verbindungSeit := {lean_datum_pflicht(r['verbindung_seit'])}\n  aenderungen := [\n",
         ",\n".join(f"    ⟨{lean_adr_fund(f)}, {lean_datum_pflicht(t)}⟩" for f, t in r["aenderungen"]), "\n  ]\n\n"]
    z.append(f"/-- Alle {len(liste)} Kundmachungen im RIS-Bestand der Gruppe `embleme` (Bund, Typ K, Kurztitel ‚Name, Abkürzung …‘ am Anfang, Kundmachungsorgan BGBl. II), nach Jahr und Nummer geordnet. -/\n"
             "def daten : List Kundmachung := [\n")
    for i, x in enumerate(liste):
        eingang = "none" if x.eingang is None else f"some ⟨{x.eingang[0]}, {x.eingang[1]}, {lean_option_nat(x.eingang[2])}, {lean_option_string(x.eingang[3])}⟩"
        z.append(f"  {{ titel := {lean_string(x.titel)}, fundstelle := {lean_adr_fund(x.fund)},\n"
                 f"    gesetzesnummer := {lean_string(x.gesetzesnummer)}, nor := {lean_string(x.nor)}, nor1 := {lean_option_string(x.nor1)},\n"
                 f"    ausgabe := {lean_datum(x.ausgabe)}, ausgabeBeleg := {'none' if x.ausgabe_beleg is None else 'some .' + x.ausgabe_beleg}, inkraft := {lean_datum_pflicht(x.inkraft)},\n"
                 f"    stelle := {lean_option_string(x.stelle)}, einvernehmen := {lean_option_string(x.einvernehmen)}, eingang := {eingang},\n"
                 f"    wirkung := {'none' if x.wirkung is None else 'some .' + x.wirkung}, geaendertDurch := [{', '.join(lean_adr_fund(f) for f in x.geaendert_durch)}],\n"
                 f"    einsicht := {lean_option_string(x.einsicht)},\n"
                 f"    gegenstaende := [{', '.join(lean_emb_gegenstand(g) for g in x.gegenstaende)}],\n"
                 f"    langtitel := [{', '.join(lean_emb_gegenstand(g) for g in x.langtitel)}],\n"
                 f"    kurztitelGueter := [{', '.join('.' + EMB_GUT_LEAN[g] for g in x.kurztitel_gueter)}], fussnote := [{', '.join(lean_adr_fund(f) for f in x.fussnote)}] }}"
                 f"{',' if i + 1 < len(liste) else ''}\n")
    z.append("]\n\nend AustrianLawLean.Gruppen.Embleme\n")
    return "".join(z)


GRUPPEN = {
    "bundesrechnungsabschluesse": ("AustrianLawLean/Gruppen/RechnungsabschluesseDaten.lean", rechnungsabschluesse_lean),
    "akademische-grade": ("AustrianLawLean/Gruppen/AkademischeGradeDaten.lean", grade_lean),
    "kaufkraftausgleichszulagen": ("AustrianLawLean/Gruppen/KaufkraftzulagenDaten.lean", kaufkraft_lean),
    "scheidemuenzen": ("AustrianLawLean/Gruppen/ScheidemuenzenDaten.lean", scheidemuenzen_lean),
    "notare": ("AustrianLawLean/Gruppen/NotarstellenDaten.lean", notarstellen_lean),
    "vfgh-kundmachungen": ("AustrianLawLean/Gruppen/VfghKundmachungenDaten.lean", vfgh_lean),
    "section-control": ("AustrianLawLean/Gruppen/SectionControlDaten.lean", section_control_lean),
    "markt-stadterhebung": ("AustrianLawLean/Gruppen/MarktStadtDaten.lean", markt_stadt_lean),
    "gemeindewappen-noe": ("AustrianLawLean/Gruppen/GemeindewappenDaten.lean", gemeindewappen_lean),
    "strassenverlauf": ("AustrianLawLean/Gruppen/StrassenverlaufDaten.lean", strassenverlauf_lean),
    "adr-kundmachungen": ("AustrianLawLean/Gruppen/AdrKundmachungenDaten.lean", adr_lean),
    "embleme": ("AustrianLawLean/Gruppen/EmblemeDaten.lean", emb_lean),
}


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--gruppe", choices=sorted(GRUPPEN), action="append", help="nur diese Gruppe (wiederholbar); sonst alle")
    ap.add_argument("--holen", action="store_true", help="Fehlendes aus dem RIS holen (höchstens 1 Abruf pro Sekunde)")
    ap.add_argument("--pruefen", action="store_true", help="im Speicher erzeugen, mit der Datei vergleichen (Exit 1 bei Abweichung)")
    ap.add_argument("--wurzel", default=str(ROOT), help="Wurzel des Repos (für Tests)")
    a = ap.parse_args(argv)
    wurzel = Path(a.wurzel)
    ausgang = 0
    for gid in a.gruppe or sorted(GRUPPEN):
        datei, erzeuge = GRUPPEN[gid]
        offen: list[str] = []
        q = Quelle(holen=a.holen and not a.pruefen)
        try:
            text = erzeuge(q, offen)
        except NichtImSpeicher as ex:
            print(f"{gid}: nicht im Zwischenspeicher: {ex} (mit --holen abrufen)", file=sys.stderr)
            return 2
        pfad = wurzel / datei
        if gid == "scheidemuenzen":      # die Reihen von Hand in `Scheidemuenzen.lean` gegen die Auszüge (Review K3-3)
            lean = wurzel / "AustrianLawLean/Gruppen/Scheidemuenzen.lean"
            meldungen = muenz_rechtsstaende_pruefen(MUENZ_BELEGE, lean.read_text(encoding="utf-8")) if lean.exists() else \
                [f"{lean.relative_to(wurzel)} fehlt"]
            for mel in meldungen:
                print(f"{gid}: {mel}", file=sys.stderr)
            if meldungen:
                ausgang = 1
        if a.pruefen:
            if not pfad.exists() or pfad.read_text(encoding="utf-8") != text:
                print(f"{gid}: {datei} weicht von der erzeugten Fassung ab (python3 tools/gruppen_formal.py aufrufen)", file=sys.stderr)
                ausgang = 1
            else:
                print(f"{gid}: {datei} stimmt mit der erzeugten Fassung überein")
        else:
            pfad.parent.mkdir(parents=True, exist_ok=True)
            pfad.write_text(text, encoding="utf-8")
            print(f"{gid}: {datei} geschrieben")
        for o in offen:
            print(f"  offen: {o}")
    return ausgang


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
