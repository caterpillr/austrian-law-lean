#!/usr/bin/env python3
"""Zerlegt den Text eines Paragraphen (oder Artikels) in Absätze, Ziffern, Litera und Sätze und vergibt Stellenschlüssel.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/saetze.py NOR40070099              # Stellen eines Dokuments (Dokumentnummer)
    python3 tools/saetze.py ABGB 466b                # Kurzname (oder Gesetzesnummer) und Paragraph
    python3 tools/saetze.py ABGB 466a-466c --json    # Bereich, maschinenlesbar
    python3 tools/saetze.py NOR40070099 --holen      # fehlendes Dokument einmal vom RIS holen (1 s Pause)
    python3 tools/saetze.py ABGB art10p1             # Art. 10 § 1; Kennung wie im Schlüssel
    python3 tools/saetze.py ABGB art10@NOR12160107   # gleich bezeichneter Artikel: mit Dokumentnummer (AGENTS.md 3d)

Stellenschlüssel: `§ 466b Abs 1 Satz 2`, `§ 138 Z 3`, `§ 154 Abs 1 Z 1 lit a`, `§ 178 Abs 1 Einleitung`,
`§ 178 Abs 1 Schlussteil Satz 2`. Text auf Absatzebene trägt immer eine Satznummer (`§ 466 Satz 1`, auch wenn der
Paragraph nur einen Satz hat); Ziffern, Litera, Einleitung und Schlussteil tragen sie nur, wenn sie mehr als einen
Satz haben. Ein Schlüssel deckt alle Schlüssel ab, die mit ihm beginnen (`§ 466b Abs 1` deckt `§ 466b Abs 1 Satz 3`).

Quelle (offline, in dieser Reihenfolge): das Dokument als HTML im Zwischenspeicher (`.ris-cache/NOR….html`), sonst die
Gesamtfassung des Gesetzes (`.ris-cache/GF_<Gesetzesnummer>_<Datum>.html`, die neueste). Gesucht wird im
Zwischenspeicher dieses Checkouts, danach in dem des Haupt-Checkouts (bei `git worktree`) und in den Verzeichnissen aus
der Umgebungsvariablen `RIS_CACHE_DIRS` (durch `:` getrennt). Mit `--holen` wird ein fehlendes Dokument einmal
abgerufen und gespeichert (im Worktree im Zwischenspeicher des Haupt-Checkouts, siehe `tools/zwischenspeicher.py`). Die Zerlegung folgt der Auszeichnung im RIS (Absatzzahl, Aufzählungsebenen, Schlussteil);
Satzgrenzen sind Punkt, Frage- und Ausrufezeichen vor einem neuen Wort, nicht aber nach Abkürzungen („Abs.“, „Z“,
„lit.“, „bzw.“, „z. B.“, „Nr.“ …) und Ordnungszahlen („1. Jänner“).
"""

from __future__ import annotations

import argparse
import html
import json
import os
import re
import sys
import time
from dataclasses import dataclass, field
from html.parser import HTMLParser
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402

# --- Zwischenspeicher -------------------------------------------------------------------------------------------------


_CACHE_DIRS: list[Path] | None = None


def cache_verzeichnisse() -> list[Path]:
    global _CACHE_DIRS
    if _CACHE_DIRS is None:
        _CACHE_DIRS = _cache_verzeichnisse()
    return _CACHE_DIRS


def _cache_verzeichnisse() -> list[Path]:
    """Eigener Zwischenspeicher, das Schreibziel, der des Haupt-Checkouts (bei git worktree) und `RIS_CACHE_DIRS`
    (`tools/zwischenspeicher.py`). Auch noch nicht bestehende: Was ein Lauf erst anlegt, findet er so wieder."""
    return zwischenspeicher.leseverzeichnisse()


def _stand() -> dict:
    try:
        return stand_daten.laden(ROOT)
    except (OSError, json.JSONDecodeError):
        return {"normen": []}


_STAND: dict | None = None


def stand() -> dict:
    global _STAND
    if _STAND is None:
        _STAND = _stand()
    return _STAND


_NOR_INDEX: tuple[dict, int, dict[str, dict], dict[str, dict]] | None = None


def _nor_index() -> tuple[dict[str, dict], dict[str, dict]]:
    """Dokumentnummer → erster Eintrag, und Dokumentnummer einer älteren Fassung → erster Eintrag, der sie führt (je Stand einmal
    gebaut; `norm_zu_nor` wird je Tag und Paragraph tausendfach gerufen)."""
    global _NOR_INDEX
    s = stand()
    # Der Stand selbst steht im Schlüssel (Vergleich mit `is`), nicht `id(s)`: Eine `id` kann nach dem Freigeben neu vergeben werden.
    if _NOR_INDEX is None or _NOR_INDEX[0] is not s or _NOR_INDEX[1] != len(s["normen"]):
        aktuell: dict[str, dict] = {}
        hist: dict[str, dict] = {}
        for n in s["normen"]:
            if (dn := n.get("dokumentnummer")) is not None:
                aktuell.setdefault(dn, n)
            for h in n.get("historisch", []):
                hist.setdefault(h, n)
        _NOR_INDEX = (s, len(s["normen"]), aktuell, hist)
    return _NOR_INDEX[2], _NOR_INDEX[3]


def norm_zu_nor(nor: str, historisch: bool = True) -> dict | None:
    """Eintrag in stand.json zur Dokumentnummer; mit `historisch` auch der Eintrag, der sie als ältere Fassung führt."""
    aktuell, hist = _nor_index()
    n = aktuell.get(nor)
    if n is None and historisch:
        n = hist.get(nor)
    return n


def nor_zu_norm(kurz_oder_nr: str, nummer: str, art: str = "§") -> dict | None:
    """Der Eintrag in stand.json zu Gesetz und Bezeichnung; None, wenn es keinen oder mehrere gibt."""
    ziel = pid_fuer(art, nummer)
    treffer = [n for n in stand()["normen"]
               if (n.get("kurz") == kurz_oder_nr or n.get("gesetzesnummer") == kurz_oder_nr) and not n.get("land")
               and pid_fuer(n.get("art", ""), str(n.get("nummer"))) == ziel]
    return treffer[0] if len(treffer) == 1 else None


# --- Kennung eines Dokuments im Stellenschlüssel (pid) ----------------------------------------------------------------
#
# `p466b` (§ 466b), `art7` (Art. 7), `art10p1` (Art. 10 § 1), `anl1` (Anlage 1). Gibt es dieselbe Bezeichnung in einem
# Gesetz mehrmals (Übergangsbestimmungen verschiedener Änderungsgesetze, im RIS alle als „Art. 10“ beim ABGB), trägt die
# Kennung die Dokumentnummer: `art10@NOR12160107`. Ohne sie ist der Schlüssel mehrdeutig und ein Fehler. Zum Vergleich
# offenesrecht.at: dort `art101` für „Art. 10 § 1“ und `art10_0107` (letzte vier Ziffern der Dokumentnummer) für die
# zweite und jede weitere gleich bezeichnete Bestimmung (AGENTS.md 3d).

PID = r"(?:p\d+[a-z]*\d{0,2}|art\d+[a-oq-z]*(?:p\d+[a-z]*)?|anl\d+[a-z]*)(?:@(?:NOR|L[A-Z]{2})\d{8})?"


def bez_pid(bezeichnung: str) -> str:
    """„§ 466b“ → p466b, „Art. 10“/„Art 10“ → art10, „Art. 10 &#167; 1“ → art10p1, „Anlage 1“ → anl1."""
    s = html.unescape(bezeichnung).replace("\xa0", " ").strip().lower()
    s = re.sub(r"\bartikel\b|\bart\b\.?", "art", s)
    s = re.sub(r"\banlage\b|\banl\b\.?", "anl", s)
    s = re.sub(r"[\s.]", "", s).replace("§§", "§")
    return s.replace("§", "p")


def pid_fuer(art: str, nummer: str) -> str:
    """Kennung zu `art` und `nummer` aus stand.json („§“/„Art“/„Art.“/„Art. 4 §“/„Anl.“)."""
    return bez_pid(f"{art} {nummer}")


def pid_teile(pid: str) -> tuple[str, str | None]:
    """(Kennung ohne Dokumentnummer, Dokumentnummer oder None)."""
    basis, _, nor = pid.partition("@")
    return basis, nor or None


def pid_bezeichnung(pid: str) -> str:
    """Lesbare Bezeichnung: p466b → „§ 466b“, art10p1 → „Art 10 § 1“, art10@NOR… → „Art 10“."""
    basis = pid_teile(pid)[0]
    if m := re.fullmatch(r"art(\d+[a-oq-z]*)(?:p(.+))?", basis):
        return f"Art {m.group(1)}" + (f" § {m.group(2)}" if m.group(2) else "")
    if basis.startswith("anl"):
        return f"Anl {basis[3:]}"
    return f"§ {basis[1:]}"


def norm_pid(n: dict) -> str:
    return pid_fuer(n.get("art", ""), str(n.get("nummer", "")))


def gesetzesnummer_zu(kurz_oder_nr: str) -> str | None:
    if re.fullmatch(r"\d{8}", kurz_oder_nr):
        return kurz_oder_nr
    return next((n.get("gesetzesnummer") for n in stand()["normen"] if n.get("kurz") == kurz_oder_nr), None)


# --- HTML-Zerlegung ---------------------------------------------------------------------------------------------------


@dataclass
class Einheit:
    """Ein Textstück auf einer Gliederungsebene: Pfad wie [("Abs", "1"), ("Z", "2")] oder mit Teil "Einleitung"."""
    pfad: list[tuple[str, str]]
    text: str = ""


def _label_art(label: str) -> tuple[str, str] | None:
    label = label.strip().replace("\xa0", " ")
    if m := re.fullmatch(r"(\d+[a-z]*)\.", label):
        return ("Z", m.group(1))
    if m := re.fullmatch(r"([a-z])[).]", label):
        return ("lit", m.group(1))
    if m := re.fullmatch(r"([a-z]{2,3})\)", label):
        return ("sublit", m.group(1))
    if label in ("-", "–", "—", "•"):
        return ("Strich", "")
    return None


class _Zerleger(HTMLParser):
    """Liest den Textblock eines Paragraphen und sammelt Einheiten nach der RIS-Auszeichnung."""

    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.einheiten: list[Einheit] = []
        self.abs: str | None = None
        self.ebenen: dict[int, tuple[str, str]] = {}   # Aufzählungsebene -> (Art, Nummer)
        self.stapel: list[tuple[str, str]] = []        # (Tag, Rolle)
        self.ueberspringen = 0
        self.rolle_daten: str | None = None
        self.label = ""
        self.schluss_ebene: int | None = None
        self.aktuell: Einheit | None = None
        self.strich_zaehler: dict[int, int] = {}
        # Absatzzahl als Aufzählungssymbol („(7)“ in SymE1, die Ziffer „1.“ steht erst im Text, § 117 EStG 1988):
        # Ebene, auf der die nächste Einheit ihre Ziffer aus dem Textanfang nimmt
        self.ziffer_aus_text: int | None = None
        self.ziffer_text_ebene: int | None = None   # Ebene der so gewonnenen Ziffer (die Folgeziffern stehen eine Ebene tiefer)

    # Pfad der aktuellen Einheit
    def _pfad(self, tiefe: int) -> list[tuple[str, str]]:
        p: list[tuple[str, str]] = []
        if self.abs is not None:
            p.append(("Abs", self.abs))
        for e in range(1, tiefe + 1):
            if e in self.ebenen:
                p.append(self.ebenen[e])
        return p

    def _neu(self, pfad: list[tuple[str, str]]) -> None:
        self.aktuell = Einheit(pfad)
        self.einheiten.append(self.aktuell)

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        cls = a.get("class") or ""
        rolle = ""
        if self.ueberspringen:
            if tag not in ("br", "img", "hr"):
                self.stapel.append((tag, "skip"))
                self.ueberspringen += 1
            return
        if tag in ("h1", "h2", "h3", "h4", "h5", "h6") or "sr-only" in cls or "onlyScreenreader" in cls \
                or (tag == "a" and "Anm" in cls):
            self.stapel.append((tag, "skip"))
            self.ueberspringen += 1
            return
        if tag == "span" and "Absatzzahl" in cls:
            rolle = "absatzzahl"
            self.label = ""
        elif tag == "div" and re.search(r"\bSymE(\d)\b", cls):
            rolle = "sym" + re.search(r"\bSymE(\d)\b", cls).group(1)
            self.label = ""
        elif tag == "div" and re.search(r"\bSchlussteilE(\d)\b", cls):
            e = int(re.search(r"\bSchlussteilE(\d)\b", cls).group(1))
            self._neu(self._pfad(e) + [("Schlussteil", "")])
        elif tag == "div" and re.search(r"\bAufzaehlungE(\d)\b", cls) and "AlignJustify" in cls:
            # Text eines Aufzählungspunkts (nicht das Symbol): Einheit beginnt mit dem Pfad bis zu dieser Ebene
            e = int(re.search(r"\bAufzaehlungE(\d)\b", cls).group(1))
            self._neu(self._pfad(e))
        elif tag == "p" and "SatznachNovao" in cls:
            self._neu(self._pfad(0))
        elif tag in ("p", "div") and re.search(r"\bAbs(_small_indent)?\b", cls):
            # jeder Absatz-Block beginnt eine eigene Einheit (gleiche Pfade führt einheiten_aus_html wieder zusammen);
            # so bleibt „1. …“ und „(2) …“ am Anfang eines Blocks erkennbar (Artikel alter Änderungsgesetze)
            self.ebenen = {}
            self.ziffer_aus_text = None
            self._neu(self._pfad(0))
        if tag in ("p", "div", "li", "td") and self.aktuell is not None and self.aktuell.text \
                and not self.aktuell.text[-1].isspace():
            # Blockgrenze ist Wortgrenze („oder</span></div>…<p>einer“, „beträgt</div><p>fünfzehn Jahre,</p><div>wenn“)
            self.aktuell.text += " "
        if tag in ("br", "img", "hr"):
            return
        self.stapel.append((tag, rolle))

    def handle_startendtag(self, tag, attrs):
        if tag == "br" and self.aktuell is not None and not self.ueberspringen:
            self.aktuell.text += " "

    def handle_endtag(self, tag):
        while self.stapel:
            t, rolle = self.stapel.pop()
            if rolle == "skip":
                self.ueberspringen -= 1
            elif rolle == "absatzzahl":
                m = re.search(r"\((\d+[a-z]*)\)", self.label)
                if m:
                    self.abs = m.group(1)
                    self.ebenen = {}
                    self.ziffer_text_ebene = None
                    self.ziffer_aus_text = None
                    self._neu(self._pfad(0))
            elif rolle.startswith("sym"):
                e = int(rolle[3:])
                art = _label_art(self.label)
                m_abs = re.fullmatch(r"\((\d+[a-z]*)\)", self.label.strip().replace("\xa0", " "))
                if m_abs and not art:
                    self.abs = m_abs.group(1)
                    self.ebenen = {}
                    self.ziffer_aus_text = e
                    self.ziffer_text_ebene = None
                elif art:
                    if art[0] == "Z" and self.ziffer_text_ebene is not None and e == self.ziffer_text_ebene + 1 \
                            and self.ebenen.get(e - 1, ("", ""))[0] == "Z":
                        # „(2) 1. …“ und danach „2.“ eine Ebene tiefer: Geschwister der Ziffer 1, nicht Unterpunkt
                        e = e - 1
                    if art[0] == "Strich":
                        self.strich_zaehler[e] = self.strich_zaehler.get(e, 0) + 1 if e in self.ebenen else 1
                        art = ("Strich", str(self.strich_zaehler[e]))
                    self.ebenen = {k: v for k, v in self.ebenen.items() if k < e}
                    self.ebenen[e] = art
            if t == tag:
                break

    def handle_data(self, data):
        if self.ueberspringen:
            return
        if any(r == "absatzzahl" or r.startswith("sym") for _, r in self.stapel):
            self.label += data
            return
        if self.aktuell is None:
            if not data.strip():
                return
            self._neu(self._pfad(0))
        if self.ziffer_aus_text is not None and data.strip():
            e = self.ziffer_aus_text
            self.ziffer_aus_text = None
            # „1. Jänner …“ ist ein Datum, keine Ziffer
            m = re.match(r"\s*(\d+[a-z]*)\.\s+(?!(?:Jänner|Januar|Feber|Februar|März|April|Mai|Juni|Juli|August|September|Oktober|November|Dezember)\b)", data)
            if m and not self.aktuell.text.strip():
                self.ebenen = {e: ("Z", m.group(1))}
                self.ziffer_text_ebene = e
                self.aktuell.pfad = self._pfad(e)
                data = data[m.end():]
        self.aktuell.text += data


def _rein(s: str) -> str:
    return re.sub(r"\s+", " ", html.unescape(s).replace("\xa0", " ")).strip()


def _ziffer_nr(s: str) -> tuple[int, str]:
    m = re.fullmatch(r"(\d+)([a-z]*)", s)
    return (int(m.group(1)), m.group(2)) if m else (-1, s)


def _ziffern_artikel(einheiten: list[Einheit]) -> list[Einheit]:
    """Artikel alter Änderungsgesetze („Artikel X. Schluß- und Übergangsbestimmungen“): oben Ziffern („1. …“, als
    Aufzählung oder als Textanfang eines Absatz-Blocks), und eine Ziffer kann selbst Absätze haben („3. (1) …“, dann
    „(2) …“ mit Absatzzahl). Das RIS zeichnet das uneinheitlich aus (Ziffern als Text, spätere Ziffern unter dem letzten
    Absatz eingerückt). Hier wird daraus Z <n> und Z <n> Abs <k>. Nur, wenn der Text mit Ziffer 1 beginnt; eine Ziffer
    zählt nur, wenn ihre Nummer größer ist als die vorige, ein Absatz nur, wenn die Ziffer mit „(1)“ begann."""
    if not einheiten:
        return einheiten
    erste = einheiten[0]
    if not (erste.pfad == [("Z", "1")]
            or (all(k == "Abs" for k, _ in erste.pfad) and re.match(r"1\.\s", erste.text))):
        return einheiten
    aus: list[Einheit] = []
    z: str | None = None
    abs_in_z: str | None = None

    def weiter(nr: str) -> bool:
        return z is None and _ziffer_nr(nr)[0] == 1 or (z is not None and _ziffer_nr(nr) > _ziffer_nr(z))

    def ziffer(nr: str, text: str, rest_pfad: list[tuple[str, str]]) -> None:
        nonlocal z, abs_in_z
        z, abs_in_z = nr, None
        m2 = re.match(r"\((\d+[a-z]*)\)\s+(.*)", text, re.S)
        if m2 and not rest_pfad:
            abs_in_z = m2.group(1)
            aus.append(Einheit([("Z", nr), ("Abs", abs_in_z)], m2.group(2)))
        else:
            aus.append(Einheit([("Z", nr)] + rest_pfad, text))

    for e in einheiten:
        p = e.pfad
        if all(k == "Abs" for k, _ in p):
            m = re.match(r"(\d+[a-z]*)\.\s+(.*)", e.text, re.S)
            if m and weiter(m.group(1)):
                ziffer(m.group(1), m.group(2), [])
                continue
            if z is not None and abs_in_z is not None and len(p) == 1:
                abs_in_z = p[0][1]
                aus.append(Einheit([("Z", z), ("Abs", abs_in_z)], e.text))
                continue
        elif p[0][0] == "Z" and weiter(p[0][1]):
            ziffer(p[0][1], e.text, p[1:])
            continue
        elif p[0][0] == "Abs" and len(p) > 1 and p[1][0] == "Z" and z is not None and weiter(p[1][1]):
            ziffer(p[1][1], e.text, p[2:])   # spätere Ziffer, im RIS unter den letzten Absatz eingerückt
            continue
        elif p[0][0] in ("lit", "sublit") and z is not None:
            aus.append(Einheit([("Z", z)] + ([("Abs", abs_in_z)] if abs_in_z else []) + p, e.text))
            continue
        if z is not None and p and p[0][0] == "Z" and p[0][1] == z:
            aus.append(Einheit(([("Z", z), ("Abs", abs_in_z)] if abs_in_z else [("Z", z)]) + p[1:], e.text))
            continue
        aus.append(e)
    return aus


def einheiten_aus_html(fragment: str) -> list[Einheit]:
    """Zerlegt den Textblock eines Paragraphen (RIS-HTML) in Einheiten mit Pfad."""
    fragment = re.sub(r"(?s)<span class=\"sr-only\">.*?</span>", "", fragment)
    z = _Zerleger()
    z.feed(fragment)
    z.close()
    roh = [Einheit(e.pfad, _rein(e.text)) for e in z.einheiten]
    # vorangestellte Anmerkung des RIS („(Anm.: Art. XVIII) (1) …“) ist kein Normtext und verdeckte sonst die Absatzzahl
    for e in roh:
        m = re.match(r"\(Anm\.:(?:[^()]|\([^()]*\))*\)\s+(?=\S)", e.text)
        if m and len(e.text) > m.end():
            e.text = e.text[m.end():]
    roh = [e for e in roh if e.text]
    # Absatz ohne Absatzzahl-Auszeichnung (SatznachNovao: „(2) …“ im Fließtext)
    aus: list[Einheit] = []
    abs_akt: str | None = None
    for e in roh:
        m = re.match(r"\((\d+[a-z]*)\)\s+(.*)", e.text)
        if m and not any(k == "Abs" for k, _ in e.pfad) and not any(k in ("Z", "lit") for k, _ in e.pfad):
            abs_akt = m.group(1)
            e = Einheit([("Abs", abs_akt)], m.group(2))
        elif m and e.pfad and e.pfad[0][0] == "Abs" and len(e.pfad) == 1 and m.group(1) != e.pfad[0][1] \
                and re.fullmatch(r"\d+[a-z]*", m.group(1)):
            e = Einheit([("Abs", m.group(1))], m.group(2))
        aus.append(e)
    aus = _ziffern_artikel(aus)
    # gleiche Pfade hintereinander zusammenführen
    zus: list[Einheit] = []
    for e in aus:
        if zus and (zus[-1].pfad == e.pfad or (e.pfad and e.pfad[-1][0] == "Schlussteil" and zus[-1].pfad == e.pfad[:-1])):
            # gleicher Pfad, oder „Schlussteil“ unmittelbar nach dem eigenen Text ohne Unterpunkte dazwischen (Fortsetzung)
            zus[-1].text = (zus[-1].text + " " + e.text).strip()
        else:
            zus.append(e)
    # Text einer Ebene, auf den Unterpunkte folgen: Einleitung
    for i, e in enumerate(zus):
        if i + 1 < len(zus) and len(zus[i + 1].pfad) > len(e.pfad) and zus[i + 1].pfad[:len(e.pfad)] == e.pfad \
                and all(k == "Abs" for k, _ in e.pfad):
            e.pfad = e.pfad + [("Einleitung", "")]
    return zus


# --- Satzgrenzen ------------------------------------------------------------------------------------------------------

ABKUERZUNGEN = {
    "abs", "z", "lit", "bzw", "nr", "art", "zb", "dh", "ua", "uä", "usw", "vgl", "etc", "ziff", "ff", "f", "dr", "st",
    "insb", "gem", "bgbl", "rgbl", "jgs", "s", "u", "d", "h", "b", "a", "o", "v", "sog", "idf", "idgf", "iVm", "ivm",
    "lfd", "mwst", "ust", "abschn", "hptst", "anm", "zl", "gz", "hlbs", "mio", "mrd", "rz", "tz", "pkt", "ca", "bspw",
    "evtl", "ggf", "inkl", "max", "min", "zzgl", "abzgl", "ehem", "geb", "gest", "jun", "sen", "verh", "verw", "zt",
    "zT", "lt", "it", "ia", "iSd", "isd", "iSv", "isv", "allf", "allg", "betr", "bes", "dgl", "einschl", "entspr",
    "erf", "hins", "hinsichtl", "jew", "mtl", "sinngem", "sonst", "tw", "uU", "uu", "vH", "vh", "vs", "zust",
    "abl", "lgbl", "jmvbl", "vbl", "vobl", "stgbl", "gbl", "gblö", "dgbl", "rgbl", "slg", "kundm", "zif", "bd", "jg",
    "hrsg", "aufl", "fn", "lfg", "tit", "kap", "verf", "vo", "erl", "drgbl",
}
# Kundmachungsorgane und Amtsblätter („BGBl.“, „JMVBl.“, „ABl.“, „LGBl.“, „GBlÖ.“): nie ein Satzende
AMTSBLATT = re.compile(r"[a-z]?[A-ZÄÖÜ][A-Za-zÄÖÜ]*B[lL][a-zäöüÖ]?")
MONATE = ("Jänner", "Januar", "Februar", "Feber", "März", "April", "Mai", "Juni", "Juli", "August", "September",
          "Oktober", "November", "Dezember")


def saetze(text: str) -> list[str]:
    """Teilt einen Text in Sätze (Satzende: . ? ! vor Leerzeichen und Großbuchstaben, Ziffer, „(“ oder Anführungszeichen)."""
    text = text.strip()
    if not text:
        return []
    teile: list[str] = []
    start = 0
    for m in re.finditer(r"([.?!])(\s+)(?=[A-ZÄÖÜ„\"(\d§])", text):
        vor = text[start:m.start()]
        if m.group(1) == ".":
            wort = re.search(r"(\S+)$", vor)
            w = wort.group(1) if wort else ""
            nach = text[m.end():m.end() + 12]
            basis = w.strip("(„\"").rstrip(".")
            # Abkürzungen (auch „z. B“, „d. h“ als letzter Teil): kein Satzende
            if basis.lower().replace(".", "") in {x.lower() for x in ABKUERZUNGEN} or re.fullmatch(r"[A-Za-zäöü]", basis) \
                    or AMTSBLATT.fullmatch(basis):
                continue
            # vor „Nr.“, „S.“, „Z“ oder „Abs.“ endet kein Satz („… JMVBl. Nr. 24“, „Slg. Nr.“)
            if re.match(r"(Nr|S|Z|Abs|Art|lit|Rz)\b\.?\s*\d", nach):
                continue
            # Ordnungszahl („1. Jänner“, „im 2. Rang“): kein Satzende, außer nach einem Verweis („§ 5.“, „Abs. 2.“, „/2005.“)
            if re.fullmatch(r"\d+[a-z]?", basis):
                davor = vor[:-len(w)].rstrip()
                verweis = re.search(r"(§|§§|Abs\.?|Z|lit\.?|Art\.?|Nr\.?|S\.|und|bis|oder|,)$", davor)
                if nach.startswith(MONATE) or not verweis:
                    continue
            if re.search(r"/\d+$", basis) is None and re.fullmatch(r"[IVXLC]+", basis):  # römische Ziffer „Teil I.“
                pass
        teile.append(text[start:m.end()].strip())
        start = m.end()
    rest = text[start:].strip()
    if rest:
        teile.append(rest)
    return teile


# --- Stellen ----------------------------------------------------------------------------------------------------------


@dataclass
class Stelle:
    schluessel: str      # „10001622/p466b/abs1/satz2“ (Schema von offenesrecht.at, Satz als Zusatz „satz<M>“)
    bezeichnung: str     # „§ 466b Abs 1 Satz 2“
    text: str
    absatz: str          # Schlüssel der Absatzebene („10001622/p466b/abs1“ oder „10001622/p443/t1“)
    aliase: list[str] = field(default_factory=list)


_KOMP = {"Abs": "abs", "Z": "z", "lit": "lit", "sublit": "lit", "Strich": "strich"}


def _schluessel_teile(pfad: list[tuple[str, str]], schluss_nr: int) -> tuple[list[str], list[str], bool]:
    """(Schlüsselteile, Bezeichnungsteile, ist_einleitung) für einen Pfad."""
    k: list[str] = []
    b: list[str] = []
    einl = False
    for art, nr in pfad:
        if art == "Einleitung":
            einl = True
        elif art == "Schlussteil":
            k.append(f"s{schluss_nr}")
            b.append("Schlussteil")
        else:
            k.append(f"{_KOMP[art]}{nr}")
            b.append(f"{art if art != 'sublit' else 'lit'} {nr}")
    if not k:
        k, einl = ["t1"], einl
    return k, b, einl


def stellen_aus_einheiten(praefix: str, einheiten: list[Einheit], gesnr: str = "", pid: str = "") -> list[Stelle]:
    """Stellen mit Schlüsseln `<Gesetzesnummer>/<pid>/abs1/z2/lita` (+ `/satz<M>`) und lesbarer Bezeichnung."""
    basis_k = "/".join(x for x in (gesnr, pid) if x)
    roh = []
    schluss: dict[tuple, int] = {}
    for e in einheiten:
        eltern = tuple(x for x in e.pfad if x[0] != "Schlussteil")
        n = 0
        if any(a == "Schlussteil" for a, _ in e.pfad):
            schluss[eltern] = schluss.get(eltern, 0) + 1
            n = schluss[eltern]
        k, b, einl = _schluessel_teile(e.pfad, n)
        if k == ["t1"] and any(a in ("Z", "lit") for a, _ in e.pfad):
            k = k[1:]
        roh.append((k, b, einl, e))
    alle_k = ["/".join(k) for k, *_ in roh]
    aus: list[Stelle] = []
    for (k, b, einl, e) in roh:
        key = "/".join([basis_k] + k) if basis_k else "/".join(k)
        bez = " ".join([praefix] + b)
        hat_kinder = einl or any(x.startswith("/".join(k) + "/") for x in alle_k)
        absatz_k = "/".join([basis_k] + k[:1]) if basis_k else k[0]
        s = saetze(e.text)
        if len(s) == 1 and not hat_kinder:
            aus.append(Stelle(key, bez, s[0], absatz_k, [key + "/satz1"]))
        else:
            for i, x in enumerate(s, 1):
                aus.append(Stelle(f"{key}/satz{i}", f"{bez} Satz {i}" + (" (Einleitung)" if hat_kinder and i == 1 and False else ""),
                                  x, absatz_k))
    return aus


def fragment_aus_nor_html(t: str) -> str:
    i = t.find(">Text</h1>")
    if i < 0:
        return ""
    j = t.find("<h1", i + 10)
    return t[i + len(">Text</h1>"): j if j > 0 else len(t)]


def nor_metadaten(t: str) -> dict[str, str]:
    """Kopf eines Dokuments (Kurztitel, Kundmachungsorgan, §/Artikel/Anlage, Inkrafttretensdatum …) als Text."""
    aus: dict[str, str] = {}
    for h, wert in re.findall(r'<h1 class="Titel[^"]*">(.*?)</h1>(.*?)</div>', t, re.S):
        h = _rein(re.sub(r'(?s)<span class="sr-only">.*?</span>|<[^>]+>', " ", h))
        if h == "Text":
            break
        aus[h] = _rein(re.sub(r'(?s)<span class="sr-only">.*?</span>|<[^>]+>', " ", wert))
    return aus


def nor_bezeichnung(t: str) -> str | None:
    """Bezeichnung laut Dokumentkopf („Art. 10 § 1“), sonst None."""
    return nor_metadaten(t).get("§/Artikel/Anlage")


def nor_bgbl(t: str) -> str | None:
    """Das Änderungsgesetz einer Übergangsbestimmung aus der Anmerkung „(Anm.: aus BGBl. Nr. 136/1983, …)“."""
    m = re.search(r"\(Anm\.:\s*aus\s+(BGBl\.\s*(?:I\s+)?Nr\.\s*\d+/\d{4})", _rein(re.sub(r"<[^>]+>", " ", fragment_aus_nor_html(t))))
    return re.sub(r"\s+", " ", m.group(1)) if m else None


_GF_INDEX: dict[str, list[tuple[str, str]]] = {}


def gf_bloecke(gesnr: str) -> list[tuple[str, str]]:
    """Alle Bestimmungen der neuesten Gesamtfassung im Zwischenspeicher: (Kennung, Textblock), in der Reihenfolge des RIS."""
    g = _gf(gesnr)
    if g is None:
        return []
    if str(g) not in _GF_INDEX:
        if str(g) not in _GF_CACHE:
            _GF_CACHE[str(g)] = g.read_text(encoding="utf-8", errors="replace")
        t = _GF_CACHE[str(g)]
        bl = []
        ms = list(re.finditer(r'<div class="documentContent">\s*<h2 class="onlyScreenreader">\s*(.*?)\s*</h2>', t, re.S))
        for i, m in enumerate(ms):
            block = t[m.end(): ms[i + 1].start() if i + 1 < len(ms) else len(t)]
            k = block.find('class="onlyScreenreader">Text</h3>')
            bl.append((bez_pid(m.group(1)), block[k + len('class="onlyScreenreader">Text</h3>'):] if k >= 0 else block))
        _GF_INDEX[str(g)] = bl
    return _GF_INDEX[str(g)]


def landesdokument(nor: str | None) -> bool:
    """Dokumentnummer aus dem Landesrecht (`LNO…`, `LVB…`)? Gesetzesnummern sind im RIS je Land und im Bund mehrfach vergeben."""
    return bool(nor and re.fullmatch(r"L[A-Z]{2}\d{8}", nor))


def gf_treffer(gesnr: str, basis: str) -> list[str]:
    """Textblöcke der Gesamtfassung mit dieser Kennung; „§ 37“, den es nur als „Art. 1 § 37“ gibt, nur wenn eindeutig."""
    bl = gf_bloecke(gesnr)
    t = [f for p, f in bl if p == basis]
    if not t and basis.startswith("p"):
        t2 = [f for p, f in bl if re.fullmatch(r"art\d+[a-oq-z]*" + re.escape(basis), p)]
        t = t2 if len(t2) == 1 else []
    return t


def fragment_aus_gf(t: str, bezeichnung: str) -> str | None:
    """Textblock einer Bestimmung aus dem Text einer Gesamtfassung (`bezeichnung` wie „§ 466b“, „Art. 7“, „Art. 10 § 1“);
    None, wenn es sie nicht oder mehrmals gibt (dann ist die Bezeichnung mehrdeutig)."""
    ziel = bez_pid(bezeichnung)
    treffer = [m for m in re.finditer(r'<div class="documentContent">\s*<h2 class="onlyScreenreader">\s*(.*?)\s*</h2>', t, re.S)
               if bez_pid(m.group(1)) == ziel]
    if len(treffer) != 1:
        return None
    m = treffer[0]
    j = t.find('<div class="documentContent">', m.end())
    block = t[m.end(): j if j > 0 else len(t)]
    k = block.find('class="onlyScreenreader">Text</h3>')
    return block[k + len('class="onlyScreenreader">Text</h3>'):] if k >= 0 else block


def _suche(name: str) -> Path | None:
    for d in cache_verzeichnisse():
        p = d / name
        if p.exists():
            return p
    return None


_GF_PFAD: dict[str, Path] = {}
_GF_LISTEN: dict[str, tuple[int, list[str]]] = {}
_GF_MTIME_SCHONFRIST_NS = 2_000_000_000


def _gf_dateien(d: Path) -> list[str]:
    """Namen aller Gesamtfassungen `GF_*.html` in `d`, sortiert. Ein Durchlauf des Verzeichnisses (rund 17 000 Dateien) je Lauf;
    ändert sich der Änderungszeitpunkt des Verzeichnisses (eine Fassung wurde geholt), wird neu gelesen. Die Zeitstempel der
    Dateisysteme sind grob: Ist der Änderungszeitpunkt jünger als `_GF_MTIME_SCHONFRIST_NS`, kann im selben Zeitschritt noch eine
    Datei hinzukommen, ohne dass er sich ändert; dann wird die Liste nicht gemerkt (nächster Aufruf liest neu)."""
    try:
        mtime = os.stat(d).st_mtime_ns
    except OSError:
        return []
    alt = _GF_LISTEN.get(str(d))
    if alt is None or alt[0] != mtime:
        with os.scandir(d) as it:
            namen = sorted(e.name for e in it if e.name.startswith("GF_") and e.name.endswith(".html"))
        if time.time_ns() - mtime < _GF_MTIME_SCHONFRIST_NS:
            _GF_LISTEN.pop(str(d), None)
            return namen
        alt = _GF_LISTEN[str(d)] = (mtime, namen)
    return alt[1]


def _gf(gesnr: str) -> Path | None:
    """Neueste gespeicherte Gesamtfassung des Gesetzes im Zwischenspeicher. Treffer werden je Lauf gemerkt: Das Durchsuchen
    der Verzeichnisse (je rund 17 000 Dateien) bei jedem Aufruf kostete `tools/stellen.py` Minuten. Fehlschläge werden
    nicht gemerkt, damit eine im Lauf geholte Fassung gefunden wird; das Verzeichnis wird dafür nur neu gelesen, wenn sich sein
    Änderungszeitpunkt ändert."""
    if gesnr in _GF_PFAD:
        return _GF_PFAD[gesnr]
    kopf = f"GF_{gesnr}_"
    for d in cache_verzeichnisse():
        f = [n for n in _gf_dateien(d) if n.startswith(kopf)]
        if f:
            _GF_PFAD[gesnr] = d / f[-1]
            return _GF_PFAD[gesnr]
    return None


_GF_CACHE: dict[str, str] = {}


def holen(nor: str) -> Path:
    """Holt das Dokument einmal vom RIS (höflich, 1 s Pause) und legt es als HTML im eigenen Zwischenspeicher ab.
    Wirft TextFehlt, wenn das RIS kein Dokument mit Text liefert."""
    sys.path.insert(0, str(ROOT / "tools"))
    import ris  # noqa: E402
    ziel = zwischenspeicher.schreibziel()
    ziel.mkdir(parents=True, exist_ok=True)
    p = ziel / f"{nor}.html"
    art = "Bundesnormen" if nor.startswith("NOR") else "Landesnormen"
    url = f"https://www.ris.bka.gv.at/Dokumente/{art}/{nor}/{nor}.html"
    try:
        roh = ris.get(url)
    except Exception as e:  # Netz, Sperre, 404: laut scheitern, nie still raten
        raise TextFehlt(f"{nor}: Abruf vom RIS gescheitert ({type(e).__name__}: {e})") from e
    finally:
        time.sleep(1.0)
    if b">Text</h1>" not in roh:
        raise TextFehlt(f"{nor}: das RIS liefert kein Dokument mit Abschnitt „Text“ ({url})")
    p.write_bytes(roh)
    return p


class TextFehlt(Exception):
    pass


class Mehrdeutig(TextFehlt):
    """Die Bezeichnung gibt es im Gesetz mehrmals; der Schlüssel braucht die Dokumentnummer (`art10@NOR…`)."""


_PID_INDEX: tuple[int, dict[tuple[str, str], list[str]]] | None = None


def kandidaten(gesnr: str, basis: str) -> tuple[list[str], int]:
    """(Dokumentnummern in stand.json, Zahl der Bestimmungen in der Gesamtfassung) zu einer Kennung ohne Dokumentnummer."""
    global _PID_INDEX
    s = stand()
    if _PID_INDEX is None or _PID_INDEX[0] != id(s):
        idx: dict[tuple[str, str], list[str]] = {}
        for n in s["normen"]:
            if n.get("gesetzesnummer") and n.get("dokumentnummer"):
                idx.setdefault((n["gesetzesnummer"], norm_pid(n)), []).append(n["dokumentnummer"])
        _PID_INDEX = (id(s), idx)
    nors = sorted(set(_PID_INDEX[1].get((gesnr, basis), [])))
    return nors, sum(1 for p, _ in gf_bloecke(gesnr) if p == basis)


def ist_mehrdeutig(gesnr: str, basis: str) -> bool:
    nors, gf_n = kandidaten(gesnr, basis)
    return gf_n > 1 or len(nors) > 1


def aufloesen(gesnr: str, pid: str) -> tuple[str | None, str]:
    """(Dokumentnummer oder None, kanonische Kennung) zu einer Kennung. Kanonisch heißt: mit `@NOR…` genau dann, wenn
    die Bezeichnung im Gesetz mehrdeutig ist. Wirft Mehrdeutig (ohne Dokumentnummer, aber mehrdeutig) oder TextFehlt
    (Dokumentnummer passt laut stand.json nicht zur Bezeichnung)."""
    basis, nor = pid_teile(pid)
    nors, gf_n = kandidaten(gesnr, basis)
    mehr = gf_n > 1 or len(nors) > 1
    if nor:
        e = norm_zu_nor(nor)
        if e and (norm_pid(e) != basis or e.get("gesetzesnummer") != gesnr):
            raise TextFehlt(f"{nor} ist laut stand.json {e.get('kurz')} {e.get('art')} {e.get('nummer')} "
                            f"({e.get('gesetzesnummer')}), nicht {pid_bezeichnung(basis)} ({gesnr})")
        return nor, (f"{basis}@{nor}" if mehr else basis)
    if mehr:
        raise Mehrdeutig(f"{gesnr}/{basis}: {pid_bezeichnung(basis)} gibt es mehrmals ({gf_n} in der Gesamtfassung; "
                         f"in stand.json: {', '.join(nors) or 'keine'}); Schlüssel mit Dokumentnummer schreiben, "
                         f"z. B. {gesnr}/{basis}@{nors[0] if nors else 'NOR…'}/… (AGENTS.md 3d)")
    return (nors[0] if nors else None), basis


def kopf_passt(bez: str, basis: str) -> bool:
    """Passt die Bezeichnung im Dokumentkopf („§ 1“, „Art. 1 § 1“) zur Kennung `basis`? „Art. 1 § 1“ (Gesetze mit
    Artikelgliederung wie das AlVG) gilt als § 1, wie in `gf_treffer`; die Zuordnung NOR → Bestimmung hat `aufloesen`
    schon gegen den Rechtsstand geprüft (#1159). Ein anderer Paragraph oder ein Artikel ohne Paragraph passt nie."""
    k = bez_pid(bez)
    return k == basis or (basis.startswith("p") and re.fullmatch(r"art\d+[a-oq-z]*" + re.escape(basis), k) is not None)


def stellen_zu(gesnr: str, pid: str, holen_erlaubt: bool = False) -> tuple[list[Stelle], str]:
    """Stellen einer Bestimmung zu Gesetzesnummer und Kennung (`p466b`, `art10p1`, `art10@NOR12160107`).

    Text: das Dokument der Dokumentnummer (Zwischenspeicher, mit `holen_erlaubt` vom RIS), sonst der Block der
    Gesamtfassung, aber nur, wenn es die Bezeichnung dort genau einmal gibt. Nie ein anderer Artikel gleicher Nummer."""
    nor, kanon = aufloesen(gesnr, pid)
    basis = pid_teile(kanon)[0]
    praefix = pid_bezeichnung(basis)
    if nor:
        p = _suche(f"{nor}.html")
        if p is None and holen_erlaubt:
            p = holen(nor)
        if p is not None:
            t = p.read_text(encoding="utf-8", errors="replace")
            bez = nor_bezeichnung(t)
            if bez and not kopf_passt(bez, basis):
                raise TextFehlt(f"{nor} ist laut Dokumentkopf „{bez}“, nicht {praefix}")
            return stellen_aus_einheiten(praefix, einheiten_aus_html(fragment_aus_nor_html(t)), gesnr, kanon), str(p)
    # Die Gesamtfassung `GF_<Nummer>_…` ist immer Bundesrecht; Landesgesetze tragen oft dieselbe Nummer wie ein Bundesgesetz
    treffer = [] if landesdokument(nor) else gf_treffer(gesnr, basis)
    if len(treffer) == 1 and kanon == basis:
        return stellen_aus_einheiten(praefix, einheiten_aus_html(treffer[0]), gesnr, kanon), str(_gf(gesnr))
    raise TextFehlt(f"kein Text für {praefix}{' (' + nor + ')' if nor else ''} im Zwischenspeicher"
                    + (f" (python3 tools/saetze.py {nor} --holen)" if nor else ""))


def paragraph_stellen(nor: str | None = None, kurz: str | None = None, nummer: str | None = None,
                      art: str = "§", holen_erlaubt: bool = False, pid: str | None = None) -> tuple[list[Stelle], str]:
    """Stellen eines Paragraphen oder Artikels. Gibt (Stellen, Quelle) zurück; wirft TextFehlt, wenn kein Text offline
    vorliegt, und Mehrdeutig, wenn die Bezeichnung im Gesetz mehrmals vorkommt und keine Dokumentnummer genannt ist.

    Aufrufformen: `nor=` (Dokumentnummer; Bezeichnung aus stand.json oder dem Dokumentkopf), `kurz=`/`nummer=`/`art=`
    (Bezeichnung wie in stand.json, z. B. art="Art. 10 §", nummer="1"), `kurz=`/`pid=` (Kennung wie im Schlüssel)."""
    gesnr = gesetzesnummer_zu(kurz) if kurz else None
    if pid is None and nummer is not None:
        pid = pid_fuer(art, nummer)
    if nor:
        e = norm_zu_nor(nor)
        if e:
            gesnr = gesnr or e.get("gesetzesnummer")
            pid = pid or norm_pid(e)
        if pid is None:
            p = _suche(f"{nor}.html")
            if p is None and holen_erlaubt:
                p = holen(nor)
            bez = nor_bezeichnung(p.read_text(encoding="utf-8", errors="replace")) if p else None
            if not bez:
                raise TextFehlt(f"{nor}: Bezeichnung unbekannt (weder in stand.json noch im Zwischenspeicher)"
                                + ("" if p else f" (python3 tools/saetze.py {nor} --holen)"))
            pid = bez_pid(bez)
        pid = f"{pid_teile(pid)[0]}@{nor}"
        if norm_zu_nor(nor, historisch=False) is None and norm_zu_nor(nor) is not None and _suche(f"{nor}.html") is None:
            # frühere Fassung ohne Dokument-HTML: nicht auf die Gesamtfassung ausweichen, sie zeigt die geltende
            if not holen_erlaubt:
                raise TextFehlt(f"{nor}: frühere Fassung, nicht im Zwischenspeicher (python3 tools/saetze.py {nor} --holen)")
            holen(nor)
    if not pid:
        raise TextFehlt("weder Dokumentnummer noch Bezeichnung")
    if not gesnr:
        # Dokument ohne bekannte Gesetzesnummer: nur das Dokument selbst
        p = _suche(f"{nor}.html") if nor else None
        if p is None and nor and holen_erlaubt:
            p = holen(nor)
        if p is None:
            raise TextFehlt(f"kein Text für {nor or pid} im Zwischenspeicher")
        basis = pid_teile(pid)[0]
        t = p.read_text(encoding="utf-8", errors="replace")
        return stellen_aus_einheiten(pid_bezeichnung(basis), einheiten_aus_html(fragment_aus_nor_html(t)), "", basis), str(p)
    return stellen_zu(gesnr, pid, holen_erlaubt)


def rohtext(nor: str, ueberschriften: bool = True) -> str | None:
    """Text eines Dokuments mit Absatz- und Ziffernzahlen, wie er im RIS steht (für Zitatprüfungen), offline aus dem
    Zwischenspeicher (Dokument-HTML, sonst die Gesamtfassung, wenn die Bezeichnung dort genau einmal vorkommt); None, wenn
    nichts sicher vorliegt."""
    p = _suche(f"{nor}.html")
    frag = None
    if p is not None:
        frag = fragment_aus_nor_html(p.read_text(encoding="utf-8", errors="replace"))
    else:
        e = norm_zu_nor(nor, historisch=False)
        if e and e.get("gesetzesnummer") and not landesdokument(nor):
            # nur gleich bezeichnete Blöcke (kein „§ 8“ → „Art. 1 § 8“ wie in gf_treffer): die Menge der offline
            # prüfbaren Zitate bleibt dieselbe wie vor Paket 28 (Ratsche in verify/zitate_gate.py)
            ziel = norm_pid(e)
            treffer = [f for b, f in gf_bloecke(e["gesetzesnummer"]) if b == ziel]
            frag = treffer[0] if len(treffer) == 1 else None
    if frag is None:
        return None
    frag = re.sub(r"(?s)<span class=\"sr-only\">.*?</span>", "", frag)
    frag = re.sub(r"(?s)<(h[1-6])[^>]*onlyScreenreader[^>]*>.*?</\1>", " ", frag)
    if not ueberschriften:  # nur der Normtext: ohne Überschriften und ohne „§ 466b.“
        frag = re.sub(r"(?s)<(h[1-6])[^>]*>.*?</\1>", " ", frag)
    return _rein(re.sub(r"<[^>]+>", " ", frag))


# --- Abgleich mit der Gliederung von offenesrecht.at (optional, nie im Gate) ------------------------------------------

OR_API = "https://offenesrecht.at/api/v1/laws/{gnr}/norms/{nr}"


def offenes_recht_einheiten(gnr: str, nr: str, cache: Path, netz: bool = True) -> list[dict] | None:
    """Gliederung eines Paragraphen bei offenesrecht.at (Feld `units`: key, number, level, text); zwischengespeichert
    als `<cache>/<gnr>_<nr>.json`. Ohne Cache-Datei und ohne `netz` None. Höchstens eine Abfrage, danach 2 s Pause."""
    p = cache / f"{gnr}_{nr}.json"
    if not p.exists():
        if not netz:
            return None
        import urllib.request
        cache.mkdir(parents=True, exist_ok=True)
        req = urllib.request.Request(OR_API.format(gnr=gnr, nr=nr), headers={"User-Agent": "austrian-law-lean-werkzeug"})
        with urllib.request.urlopen(req, timeout=30) as r:
            p.write_bytes(r.read())
        time.sleep(2.0)
    try:
        return json.loads(p.read_text(encoding="utf-8")).get("units", [])
    except (OSError, json.JSONDecodeError):
        return None


def offenes_recht_pid(gnr: str, pid: str) -> str:
    """Unsere Kennung in der Schreibweise von offenesrecht.at: art10p1 → art101; art10@NOR12160107 → art10_0107, außer
    das Dokument ist die erste so bezeichnete Bestimmung der Gesamtfassung (dort ohne Zusatz). Ob es die erste ist, steht
    offline nur fest, wenn die Dokumente aller gleich bezeichneten Bestimmungen im Zwischenspeicher liegen; sonst ""."""
    basis, nor = pid_teile(pid)
    ihr = basis.replace("p", "", 1) if basis.startswith("art") else basis
    if not nor:
        return ihr
    nors, _ = kandidaten(gnr, basis)
    erste = _erste_in_gf(gnr, basis, nors)
    if erste is None:
        return ""
    return ihr if erste == nor else f"{ihr}_{nor[-4:]}"


def _erste_in_gf(gnr: str, basis: str, nors: list[str]) -> str | None:
    """Dokumentnummer der ersten Bestimmung `basis` in der Gesamtfassung (Abgleich über den Text), sonst None."""
    bloecke = gf_treffer(gnr, basis) if len(gf_bloecke(gnr)) else []
    if not bloecke:
        return None
    erster = " ".join(x.text for x in einheiten_aus_html(bloecke[0]))
    for n in nors:
        p = _suche(f"{n}.html")
        if p and " ".join(x.text for x in einheiten_aus_html(fragment_aus_nor_html(p.read_text(encoding="utf-8")))) == erster:
            return n
    return None


def abgleich(st: list[Stelle], units: list[dict]) -> list[str]:
    """Abweichungen der Gliederung (Absatz, Ziffer, litera, Schlussteil; ohne unsere Satz-Ebene). Die Kennung des
    Dokuments wird dabei nicht verglichen (unsere `art10p1`, `art10@NOR…` heißen dort `art101`, `art10_0107`)."""
    def ohne_pid(k: str) -> str:
        return "/".join(k.split("/")[2:])
    unsere = {ohne_pid(re.sub(r"/satz\d+$", "", s.schluessel)) for s in st}
    ihre = {ohne_pid(u.get("key", "")) for u in units}
    aus = [f"nur bei uns: {k}" for k in sorted(unsere - ihre)]
    aus += [f"nur bei offenesrecht.at: {k} ({next((u.get('label', '') for u in units if ohne_pid(u.get('key', '')) == k), '')})"
            for k in sorted(ihre - unsere)]
    return aus


# --- Kommandozeile ----------------------------------------------------------------------------------------------------


def _bereich(von: str, bis: str, kurz: str) -> list[str]:
    """Paragraphennummern von..bis nach der Reihenfolge in stand.json/Gesamtfassung (einschließlich Buchstaben-§§)."""
    def k(n: str) -> tuple[int, str]:
        m = re.fullmatch(r"(\d+)([a-z]*)", n)
        return (int(m.group(1)), m.group(2)) if m else (10 ** 9, n)
    gesnr = gesetzesnummer_zu(kurz)
    nummern: set[str] = set()
    if gesnr and (g := _gf(gesnr)):
        nummern |= set(re.findall(r'<h2 class="onlyScreenreader">\s*&#167;\s*([0-9]+[a-z]*)\s*</h2>',
                                  g.read_text(encoding="utf-8", errors="replace")))
    nummern |= {str(n.get("nummer")) for n in stand()["normen"] if n.get("kurz") == kurz and n.get("art") == "§"}
    return sorted((n for n in nummern if k(von) <= k(n) <= k(bis)), key=k)


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("was", nargs="+", help="NOR-Nummer(n) oder Kurzname und Paragraph(en), z. B. ABGB 466b oder ABGB 466a-466c")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--holen", action="store_true", help="fehlende Dokumente vom RIS holen (1 s Pause)")
    ap.add_argument("--offenes-recht", metavar="CACHE", help="Gliederung mit offenesrecht.at abgleichen (Antworten in CACHE)")
    ap.add_argument("--offline", action="store_true", help="mit --offenes-recht: nur den Cache lesen")
    a = ap.parse_args(argv)
    ziele: list[dict] = []
    if all(re.fullmatch(r"(NOR|L[A-Z]{2})\d+", x) for x in a.was):
        ziele = [{"nor": x} for x in a.was]
    else:
        kurz, *nrn = a.was
        for n in nrn:
            if re.fullmatch(PID, n):   # Kennung wie im Schlüssel: art10p1, art10@NOR12160107, p466b
                ziele.append({"kurz": kurz, "pid": n})
            elif "-" in n:
                von, bis = n.split("-", 1)
                ziele += [{"kurz": kurz, "nummer": x} for x in _bereich(von, bis, kurz)]
            else:
                ziele.append({"kurz": kurz, "nummer": n})
    aus = []
    fehler = 0
    for z in ziele:
        try:
            st, quelle = paragraph_stellen(holen_erlaubt=a.holen, **z)
        except TextFehlt as e:
            print("FEHLT:", e, file=sys.stderr)
            fehler += 1
            continue
        if a.offenes_recht:
            gnr = st[0].schluessel.split("/")[0] if st else ""
            nr = offenes_recht_pid(gnr, st[0].schluessel.split("/")[1]) if st else ""
            units = offenes_recht_einheiten(gnr, nr, Path(a.offenes_recht), netz=not a.offline) if nr else None
            if units is None:
                print(f"offenesrecht.at: {gnr}/{nr or st[0].schluessel.split('/')[1]} nicht im Cache oder nicht zuordenbar")
            else:
                ab = abgleich(st, units)
                print(f"offenesrecht.at {gnr}/{nr}: " + ("Gliederung gleich" if not ab else "; ".join(ab)))
            continue
        if a.json:
            aus.append({**z, "quelle": Path(quelle).name, "stellen": [s.__dict__ for s in st]})
        else:
            for s in st:
                print(f"{s.schluessel}  [{s.bezeichnung}]: {s.text}")
            print()
    if a.json:
        print(json.dumps(aus, ensure_ascii=False, indent=1))
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
