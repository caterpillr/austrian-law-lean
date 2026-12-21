#!/usr/bin/env python3
"""Rechtsprechung der Module als Tabelle und Detailseiten (Webseite und API-Dokumentation).

Fast jedes Lean-Modul trägt im Kopf einen Abschnitt `## Rechtsprechung` mit je einem Listenpunkt je Rechtssatz (Paragraph, Gericht,
Nummer, ECLI, Geschäftszahlen, Wortlaut in »…«, Einordnung). In der API-Dokumentation (doc-gen4) ergab das eine sehr lange Liste.
Dieses Werkzeug liest die Abschnitte aus den Lean-Dateien (nicht aus der HTML-Ausgabe) und erzeugt daraus

* je Modul eine **kompakte Tabelle** (§ | Rechtssatz | Gericht | Zeitraum | Einordnung kurz), die `site/build.py` (`docs_rechtsprechung`)
  anstelle der Liste in die kopierte doc-gen4-Seite setzt (die Lean-Dateien bleiben unverändert),
* je Gesetz (Verzeichnis unter `AustrianLawLean/`) eine **Detailseite** `rechtsprechung/<kürzel>.html` mit je Rechtssatz einem Eintrag
  (Anker = Nummer, z. B. `#RS0133230`): Gericht, ECLI, Geschäftszahlen, Wortlaut in »…« und je zitierendem Modul dessen Einordnung samt
  Link zurück auf die Zeile des Moduls; ein Rechtssatz, der in mehreren Modulen steht, hat einen Eintrag und mehrere Einordnungen,
* die Übersicht `rechtsprechung.html` mit den Gesetzen und Zahlen.

Die Formate der Listenpunkte sind über die Zeit gewachsen. Der Parser (`parse_eintrag`) erkennt die Nummer eines Rechtssatzes
(`RS0133230`, `RW0001020`, `RI0100227` …) und liest Paragraph, Gericht, ECLI, Geschäftszahlen, Datum, Wortlaut und Einordnung. Punkte mit
mehreren Nummern im Kopf („RS0014052, RS0017740 (je gelesen)“) und Folgesätze („**RS0009939:** Text“) werden je Nummer eine Zeile; kein Rechtssatz
geht verloren (`parse_punkt` prüft, dass jede Nummer des Punkts eine Zeile oder im Text einer Einordnung sichtbar ist). VwGH und VfGH vergeben
keine Rechtssatznummern: `parse_gerichtshof` liest die vier Grundformen („**VwGH Ra 2025/16/0085** (ECLI…): »…«“ mit Datum und „Rechtssatz“ im
Kopf oder in der Klammer) mit einer Kennung aus der ECLI (`vwgh-RA2025160085-L01`, `vfgh-G230-2021`) als Anker.
**Was nicht eindeutig passt, bleibt, wie es ist** (Listenpunkt in der Liste unter der Tabelle): Hinweise ohne Nummer („gelesen, nicht verwertet“),
Listenpunkte mit unklaren Teilen, Wortlaut in „…“ statt in »…« und VwGH/VfGH-Zitate ohne ECLI oder anderer Form. Die Zählung (`zaehlung`) nennt
umgestellte und unveränderte Listenpunkte und Module und den Grund je unverändertem Punkt (`liste_grund`).

Rechtsprechungszitate stehen nur auf der Detailseite im Wortlaut (in »…«); die Tabelle zeigt nur die eigene Kurz-Einordnung
(AGENTS.md, Zitatformen): kein Teilsatz mit Anführungen über 40 Zeichen, keiner, der dem Wortlaut zu 40 Zeichen gleicht (`gleicher_wortlaut`),
keine Kürzung mitten in Klammern; sonst bleibt die Zelle leer („—“). Farben: auf der Webseite nur über Variablen mit `light-dark()` (`site/style.css`), in der API-Dokumentation
über die Variablen von doc-gen4 (`--text-color`, `--code-bg` …), die dort selbst hell und dunkel unterscheiden.

    python3 tools/rechtsprechung_seite.py --statistik        # Zählung, Beispiele, Aufteilung der Formate
    python3 tools/rechtsprechung_seite.py --zeige DATEI      # Tabelle eines Moduls als Text
"""
from __future__ import annotations

import argparse
import html
import json
import re
import sys
from collections import Counter, defaultdict
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "AustrianLawLean"

KURZ_MAX = 120   # Zeichen der Kurz-Einordnung in der Tabelle (danach „…“)

# --- Abschnitt aus der Lean-Datei lesen --------------------------------------------------------------

UEBERSCHRIFT = re.compile(r"^## Rechtsprechung\b.*$", re.M)   # auch „## Rechtsprechung (Rechtssätze des VfGH, …)“, „## Rechtsprechung und Materialien“
LISTENPUNKT = re.compile(r"^[*-] ")
UNTERPUNKT = re.compile(r"^[ \t]+(?:[*+-]|\d+[.)]) ")
NUMMERNLISTE = re.compile(r"^\d+[.)] ")


@dataclass
class Punkt:
    """Ein Listenpunkt der obersten Ebene des Abschnitts: der Text in einer Zeile (Folgezeilen mit Leerzeichen verbunden)."""
    text: str
    unterpunkte: bool = False   # mit verschachtelter Liste oder zweitem Absatz (dann nie umgestellt)


def abschnitt_lesen(quelle: str) -> list[Punkt] | None:
    """Die Listenpunkte des Abschnitts `## Rechtsprechung` im ersten Modulkopf (bis zur nächsten `## `-Überschrift oder zum Ende des
    Kommentars). `None`, wenn es den Abschnitt nicht gibt."""
    m = UEBERSCHRIFT.search(quelle)
    if not m:
        return None
    rest = quelle[m.end():]
    ende = re.search(r"^## |-/", rest, re.M)
    zeilen = (rest[:ende.start()] if ende else rest).split("\n")
    punkte: list[Punkt] = []
    aktuell: Punkt | None = None
    leer_davor = False
    for z in zeilen:
        if not z.strip():
            leer_davor = aktuell is not None
            continue
        if LISTENPUNKT.match(z):
            aktuell = Punkt(z[2:].strip())
            punkte.append(aktuell)
            leer_davor = False
        elif aktuell is not None and (z.startswith(" ") or z.startswith("\t")):
            if UNTERPUNKT.match(z) or leer_davor:
                aktuell.unterpunkte = True
            aktuell.text += " " + z.strip()
            leer_davor = False
        elif aktuell is not None and not leer_davor:   # „träge Fortsetzung“ des Absatzes (CommonMark)
            aktuell.text += " " + z.strip()
        else:   # Absatz außerhalb der Liste: beendet sie
            aktuell = None
            leer_davor = False
    return punkte


# --- Ein Listenpunkt als Rechtssatz ------------------------------------------------------------------

NR_MUSTER = r"R[A-Z]{1,3}\d{7}"
NUMMER = re.compile(r"\b(" + NR_MUSTER + r")\b")
ECLI = re.compile(r"ECLI:[A-Za-z0-9]+:[A-Za-z0-9]+:\d{4}:[A-Za-z0-9._-]+")
ISO_DATUM = re.compile(r"\b(\d{4})-(\d{2})-(\d{2})\b")
DE_DATUM = re.compile(r"\b(\d{1,2})\. ?(\d{1,2})\. ?(\d{4})\b")
MONATE = ("Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September", "Oktober", "November", "Dezember")
MONAT_DATUM = re.compile(r"\b(\d{1,2})\. (Jänner|Januar|Februar|März|April|Mai|Juni|Juli|August|September|Oktober|November|Dezember) (\d{4})\b")
ZULETZT_JAHR = re.compile(r"\bzuletzt\s+(\d{4})(?:\s+und\s+(\d{4}))?\b(?![./]\d)")
JAHR_ALLEIN = re.compile(r"(?:^|(?<=[;,]))\s*((?:19|20)\d{2})\s*(?=[;,]|$)")
GERICHT_KOPF = re.compile(r"((?:OGH|OLG|LG|Landesgericht|Handelsgericht|BVwG|LVwG|VwGH|VfGH|Bezirksgericht|BG|EGMR|Reichsgericht)(?: für [A-Za-zÄÖÜäöüß]+)?"
                          r"(?: [A-ZÄÖÜ][A-Za-zäöüß]+)*|Gericht zweiter Instanz)")
STELLE = re.compile(r"(?:§§?|Art\.?|Artikel|Abs|Anl\.?|Anlage)\s*\d")
ECLI_GERICHT = (("OGH", "OGH"), ("OLG", "OLG"), ("LG", "LG"), ("VWGH", "VwGH"), ("VFGH", "VfGH"), ("BVWG", "BVwG"), ("LVWG", "LVwG"))


@dataclass
class Rechtssatz:
    """Ein geparster Listenpunkt (ein Rechtssatz in einem Modul)."""
    nr: str                     # Kennung: Rechtssatznummer (`RS0133230`) oder, bei VwGH/VfGH ohne Rechtssatznummer, `vwgh-RA2025160085-L01`
    gericht: str
    stelle: str                 # Anzeige: „§ 594“, „§§ 417, 418“, „Art 65“; leer, wenn der Punkt keine Stelle nennt
    ecli: str
    gz: str                     # Geschäftszahlen wie im Modul (ohne Datum)
    datum: str                  # ISO-Datum der letzten Entscheidung oder leer
    jahre: tuple[int, int] | None
    wortlaut: str | None        # Text zwischen » und «
    einordnung: str             # Text nach dem Wortlaut (ohne „Einordnung:“) oder nach dem Doppelpunkt
    kurz: str = ""              # Kurz-Einordnung für die Tabelle
    modell: str = ""            # "ja", "nein" oder "" (nur, wenn aus der Einordnung sicher ablesbar)
    anzeige: str = ""           # Anzeige der Kennung („Ra 2025/16/0085 (L01)“); leer: die Nummer selbst
    kurz_aus: str = ""          # Text, aus dem `kurz` entsteht, wenn nicht die ganze Einordnung (Punkte mit mehreren Nummern)

    @property
    def beschriftung(self) -> str:
        return self.anzeige or self.nr


def klammer_ende(s: str, anfang: int) -> int:
    """Index der schließenden Klammer zur öffnenden bei `anfang` (Klammern in Backticks zählen nicht); -1, wenn keine."""
    tiefe, in_code = 0, False
    for i in range(anfang, len(s)):
        c = s[i]
        if c == "`":
            in_code = not in_code
        elif in_code:
            continue
        elif c == "(":
            tiefe += 1
        elif c == ")":
            tiefe -= 1
            if tiefe == 0:
                return i
    return -1


def tiefe_bei(s: str, pos: int) -> int:
    """Klammertiefe vor `pos` (Backticks zählen nicht)."""
    tiefe, in_code = 0, False
    for c in s[:pos]:
        if c == "`":
            in_code = not in_code
        elif not in_code:
            tiefe += c == "("
            tiefe -= c == ")"
    return tiefe


def erste_nummer(s: str) -> re.Match | None:
    """Die erste Nummer eines Rechtssatzes außerhalb von Klammern, Backticks und ECLI."""
    for m in NUMMER.finditer(s):
        if tiefe_bei(s, m.start()) != 0:
            continue
        if s[:m.start()].count("`") % 2:
            continue
        if s[max(0, m.start() - 1)] == ":":
            continue
        return m
    return None


def nummern_im_text(t: str) -> list[str]:
    """Alle Nummern von Rechtssätzen im Text außer denen in einer ECLI (`ECLI:AT:OGH0002:1984:RS0011434`), in Reihenfolge."""
    return NUMMER.findall(ECLI.sub("", t))


def jahr_von(ecli: str) -> int | None:
    m = re.search(r":(\d{4}):", ecli)
    return int(m.group(1)) if m else None


def daten_im_text(text: str) -> list[tuple[int, str]]:
    """Alle Daten im Text (ISO, „20. 4. 2010“, „29. Oktober 2015“) als (Position, ISO-Datum)."""
    out = [(m.start(), f"{m.group(1)}-{m.group(2)}-{m.group(3)}") for m in ISO_DATUM.finditer(text)]
    out += [(m.start(), f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}") for m in DE_DATUM.finditer(text)]
    for m in MONAT_DATUM.finditer(text):
        monat = 1 if m.group(2) == "Januar" else MONATE.index(m.group(2)) + 1
        out.append((m.start(), f"{m.group(3)}-{monat:02d}-{int(m.group(1)):02d}"))
    return out


def datum_iso(text: str) -> str:
    """Das letzte Datum im Text als ISO-Datum; leer, wenn keins."""
    kandidaten = daten_im_text(text)
    return max(kandidaten)[1] if kandidaten else ""


def endjahr(text: str) -> int | None:
    """Das Jahr der letzten Entscheidung nach der Klammer: das späteste Datum, „zuletzt 2020“ oder ein einzelnes Jahr."""
    jahre = [int(d[:4]) for _, d in daten_im_text(text)]
    for m in ZULETZT_JAHR.finditer(text):
        jahre += [int(g) for g in m.groups() if g]
    jahre += [int(m.group(1)) for m in JAHR_ALLEIN.finditer(text)]
    return max(jahre) if jahre else None


def stelle_anzeige(text: str) -> str:
    """„§ 1346 Abs 2“, „§§ 417, 418“, „§ 250, § 251“, „Art. 65“ → Anzeige; leer, wenn `text` keine Stelle ist."""
    t = re.sub(r"\*+", "", text).strip().rstrip(",").strip()
    t = re.sub(r"^zu\s+", "", t)
    if not STELLE.match(t):
        return ""
    t = re.sub(r"\bArt\.", "Art", t)
    if (q := ANFUEHRUNG.search(t)):   # „§ 151 in der Zählung „nunmehr““: Anführungen gehören nicht in die Stelle
        t = re.sub(r"\s+(?:in|nach|laut|mit|der|die|das|und|zu)\b.*$", "", t[:q.start()].rstrip()).rstrip(" ,;:(")
    return t


def gericht_anzeige(text: str, ecli: str) -> str:
    t = re.sub(r"\*+", "", text).strip()
    t = re.sub(r"\s*\(.*$", "", t).strip()   # „LG (zweite Instanz, …)“ → „LG“
    t = re.sub(r"^Landesgericht\b", "LG", t)
    t = re.sub(r"^Handelsgericht\b", "HG", t)
    t = re.sub(r"^LG für (?:ZRS|Zivilrechtssachen) ", "LG ", t)
    m = GERICHT_KOPF.fullmatch(t)
    if m:
        return m.group(1)
    if not t and ecli:
        teil = ecli.split(":")[2] if ecli.count(":") >= 3 else ""
        for pre, name in ECLI_GERICHT:
            if teil.upper().startswith(pre):
                return name
    return ""


# Verweise auf Abschnitte („siehe Nicht modelliert“) sind keine Aussage über den Rechtssatz
VERWEIS_ABSCHNITT = re.compile(r"(?:siehe|vgl\.?|s\.|zu[mr]?)\s+[^.;:()]{0,60}?\b(?:Nicht modelliert|Modelliert)\b[^.;:()]{0,20}", re.I)
BUENDELNDE_WOERTER = re.compile(r"\b(?:beide|beiden|beides|alle|aller|ebenso|ebenfalls|dasselbe|jeweils|übrigen|diese|dieser)\b", re.I)


def modell_aus(einordnung: str, eigene: str | None = None) -> str:
    """„nein“, wenn die Einordnung sagt, der Rechtssatz sei nicht modelliert; „ja“, wenn sie sagt, wo er modelliert ist; sonst leer
    (auch wenn beides vorkommt, wenn die Einordnung nur vom „Modell“ spricht, wenn sie auf einen Abschnitt „Nicht modelliert“ verweist
    oder wenn sie weitere Rechtssätze nennt: dann gilt die Aussage vielleicht für sie)."""
    e = VERWEIS_ABSCHNITT.sub("", einordnung)
    if {n for n in nummern_im_text(e) if n != eigene} or re.search(r"\bteils\b|\bteilweise\b|\bsoweit\b", e, re.I):
        return ""
    # „nicht modelliert“ nur als eigener Teilsatz („Vorlagepflicht, nicht modelliert.“); in „wie sie ermittelt werden, ist nicht modelliert“
    # betrifft es nur ein Detail
    nein = re.search(r"(?:^|[;,.(:]\s*)nicht (?:eigens |weiter |hier )?modelliert\b|\bnicht ins Modell\b|\bnicht abgebildet\b|\bohne Modell\b", e, re.I)
    ja = re.search(r"(?<!nicht )(?<!nicht eigens )\bmodelliert (?:in|im|durch|als|über|von)\b|\bUmgesetzt (?:in|im)\b", e, re.I)
    if nein and not ja:
        return "nein"
    if ja and not nein:
        return "ja"
    return ""


MARKUP_VERWEIS = re.compile(r"\{\{[A-Z]{1,3} (" + NR_MUSTER + r") \| (.*?)\}\}", re.S)


def ohne_markup(t: str) -> str:
    t = MARKUP_VERWEIS.sub(lambda m: f"{m.group(1)}: {m.group(2)}", t)
    t = re.sub(r"`([^`]*)`", r"\1", t)
    t = re.sub(r"\*\*([^*]+)\*\*", r"\1", t)
    t = re.sub(r"(?<![\w*])\*([^*\s][^*]*)\*(?![\w*])", r"\1", t)
    return re.sub(r"\s+", " ", t).strip()


ENTSCHEIDUNGEN = re.compile(r"\s*\((?:eine Entscheidung(?: von \d{4})?|\d+ Entscheidungen[^)]*|Entscheidungen von \d{4}[^)]*)\)")
ANFUEHRUNG = re.compile("[„“‚‘»«\"]")
MODELL_ANFANG = re.compile(r"(?:nicht )?(?:modelliert|abgebildet|ins Modell|im Modell|umgesetzt)\b|ohne Modell\b")
FRAGMENT_ANFANG = re.compile(r"(?:und|oder|sowie|bzw|gelesen|abgefragt|nicht verwertet|keine Treffer)\b", re.I)


def satz_ende(t: str) -> int:
    """Ende des ersten Teilsatzes: das erste `;` oder der erste Satzpunkt außerhalb von Klammern und Anführungszeichen."""
    tiefe, zitat = 0, 0
    for i, c in enumerate(t):
        if c in "([":
            tiefe += 1
        elif c in ")]":
            tiefe = max(0, tiefe - 1)
        elif c in "„»":
            zitat += 1
        elif c in "“«":
            zitat = max(0, zitat - 1)
        elif tiefe == 0 and zitat == 0:
            if c == ";":
                return i
            if c == "." and i + 2 < len(t) and t[i + 1] == " " and t[i + 2].isupper() and i > 2 and t[i - 1].islower() \
                    and not re.search(r"\b(?:Abs|Art|Nr|Z|lit|vgl|bzw|ca|etc|ff|Rz)$", t[:i]):
                return i
    return len(t)


def normalisiert(t: str) -> str:
    return re.sub(r"[^a-zäöüß0-9]+", " ", t.lower()).strip()


def gleicher_wortlaut(kurz: str, wortlaut: str | None, mindest: int = 40) -> bool:
    """Stimmt ein Stück der Kurz-Einordnung von mindestens `mindest` Zeichen (ohne Satzzeichen und Groß-/Kleinschreibung) mit dem
    Wortlaut des Rechtssatzes überein? Dann wäre die Einordnung eine Abschrift des Wortlauts (der in der Tabelle nicht stehen darf)."""
    if not wortlaut:
        return False
    a, b = normalisiert(kurz), normalisiert(wortlaut)
    return any(a[i:i + mindest] in b for i in range(0, max(0, len(a) - mindest) + 1)) if len(a) >= mindest else False


def klammern_ausgleichen(t: str) -> str:
    """Entfernt eine offene Klammer samt Rest und einen Rest vor einer schließenden Klammer ohne öffnende (Teilsatz mitten in einer Klammer)."""
    tiefe = 0
    for i, c in enumerate(t):
        if c == "(":
            tiefe += 1
        elif c == ")":
            if tiefe == 0:
                return klammern_ausgleichen(t[i + 1:].lstrip(" ,;:"))
            tiefe -= 1
    if tiefe:
        offen, tiefe = [], 0
        for i, c in enumerate(t):
            if c == "(":
                offen.append(i)
            elif c == ")":
                offen.pop()
        t = t[:offen[0]].rstrip(" ,;:")
    return t


def teile_tiefe0(t: str) -> list[str]:
    """Teilt einen Text an „), “, „; “ und Satzenden außerhalb von Klammern."""
    teile, tiefe, start = [], 0, 0
    for i, c in enumerate(t):
        if c == "(":
            tiefe += 1
        elif c == ")":
            tiefe = max(0, tiefe - 1)
        if tiefe:
            continue
        if (c == ";" and t[i + 1:i + 2] == " ") or (c == "," and i and t[i - 1] == ")" and t[i + 1:i + 2] == " ") \
                or (c == "." and t[i + 1:i + 2] == " " and t[i + 2:i + 3].isupper()):
            teile.append(t[start:i])
            start = i + 1
    teile.append(t[start:])
    return [x.strip() for x in teile if x.strip()]


def kuerzen(t: str, grenze: int) -> str:
    """Kürzt am Wortende auf `grenze` Zeichen mit „…“; eine offene Klammer wird mit abgeschnitten."""
    if len(t) <= grenze:
        return t
    schnitt = t.rfind(" ", 0, grenze - 1)
    t = t[:schnitt if schnitt > grenze // 2 else grenze - 1]
    if t.count("(") > t.count(")"):
        t = t[:t.rfind("(")]
    return t.rstrip(" ,;:(-–") + "…"


def kurz_kandidaten(einordnung: str) -> list[str]:
    """Teilsätze der Einordnung als reiner Text, in der Reihenfolge, in der sie für die Tabelle in Frage kommen: Steht eine Angabe
    „(Entscheidungen von … bis …)“ da, ist davor meist eine Nacherzählung des Rechtssatzes und danach die eigene Einordnung; dann
    kommt der erste Satz nach der Angabe zuerst, wenn er ein ganzer Satz ist."""
    t = ohne_markup(einordnung)
    t = re.sub(r"\s*Abgefragt am \d.*$", "", t)   # träge Fortsetzung des Absatzes aus dem Modulkopf, keine Einordnung
    m = ENTSCHEIDUNGEN.search(t)
    teile = [t[:m.start()], t[m.end():]] if m else [t]
    if m:
        teile = teile[::-1] if teile[1].lstrip(" ;:,.-")[:1].isupper() or teile[1].lstrip(" ;:,.-")[:1] in "§(`" else teile
    out: list[str] = []
    for teil in teile:
        teil = ENTSCHEIDUNGEN.sub("", teil).strip(" ;:,.-–")
        while teil:
            ende = satz_ende(teil)
            cand = klammern_ausgleichen(teil[:ende].strip(" ,:;.-–")).strip(" ,:;.-–")
            teil = teil[ende + 1:].strip(" ;:,.-–")
            if cand:
                out.append(cand)
    return out


KURZE_ANFUEHRUNG = re.compile(r"„([^„“»«]{1,39})“|‚([^‚‘»«]{1,39})‘|\"([^\"»«]{1,39})\"")


def kurze_anfuehrungen_loesen(t: str) -> str:
    """Ein Wort oder eine kurze Wendung in Anführungszeichen („Augenrollen“, unter 40 Zeichen) steht ohne die Zeichen da; längere
    Anführungen und »…« bleiben stehen (der Teilsatz fällt dann weg)."""
    return KURZE_ANFUEHRUNG.sub(lambda m: m.group(1) or m.group(2) or m.group(3), t)


def kurz_einordnung(einordnung: str, wortlaute: tuple | list = (), grenze: int = KURZ_MAX) -> str:
    """Der erste brauchbare Teilsatz der Einordnung als reiner Text, ohne die Angabe der Entscheidungen, auf `grenze` Zeichen gekürzt;
    leer, wenn keiner brauchbar ist. Nicht brauchbar ist, was Anführungszeichen enthält (Wortlaut steht nur auf der Detailseite), was
    in `wortlaute` (dem Wortlaut des Rechtssatzes, auch dem aus anderen Modulen) steht oder ein Bruchstück ist."""
    for i, cand in enumerate(kurz_kandidaten(einordnung)):
        cand = kurze_anfuehrungen_loesen(cand)
        if ANFUEHRUNG.search(cand) or len(cand) < 12 or FRAGMENT_ANFANG.match(cand) or cand[:1] in "()],;:":
            continue
        if i and cand[:1].islower():   # spätere Teilsätze, die klein beginnen, sind Fortsetzungen, keine eigene Aussage
            if not MODELL_ANFANG.match(cand):
                continue
            cand = cand[0].upper() + cand[1:]
        k = kuerzen(cand, grenze)
        if any(gleicher_wortlaut(cand, w) or gleicher_wortlaut(k, w) for w in wortlaute):
            continue
        return k
    return ""


def klausel_zu(einordnung: str, nr: str) -> str:
    """Bei Punkten, die mehrere Rechtssätze zusammen einordnen („Barkaution (RS0011282), analoge Anwendung … (RS0110471)“): der Teil
    der Einordnung, in dem die Nummer steht, ohne die Klammer mit den Nummern; leer, wenn die Nummer nicht darin vorkommt."""
    t = ohne_markup(einordnung)
    for teil in teile_tiefe0(t):
        if nr in teil:
            teil = re.sub(r"\s*\([^()]*" + NR_MUSTER + r"[^()]*\)", "", teil)
            teil = re.sub(r"^.*?\):\s*", "", teil) if teil.startswith("(") else teil
            return teil.strip(" ,;:.")
    return ""


def parse_kopf_nummern(s: str, m: re.Match) -> tuple[list[str], int]:
    """Die Nummern im Kopf eines Punkts („RS0014052, RS0017740“, „RS0016304 und RS0025305“) und das Ende des Kopfs."""
    folge = re.compile(r"(?:\s*(?:,|und|/)\s*(?:(?:OGH|OLG|LG|HG|Handelsgericht)(?: [A-ZÄÖÜ][a-zäöüß]+)?\s+)?(" + NR_MUSTER + r"))")
    nrs, ende = [m.group(1)], m.end()
    while (f := folge.match(s, ende)):
        if f.group(1) not in nrs:
            nrs.append(f.group(1))
        ende = f.end()
    return nrs, ende


def eintrag_zeilen(r: str, nrs: list[str], basis: Rechtssatz, eclis: list[str]) -> list[Rechtssatz]:
    """Aus dem Kopf mit mehreren Nummern je Nummer einen Rechtssatz (Einordnung gemeinsam, Kurzfassung die der Nummer, Modell leer)."""
    if len(nrs) == 1:
        return [basis]
    nach_nr = {e.rsplit(":", 1)[-1]: e for e in eclis}
    out = []
    for n in nrs:
        z = Rechtssatz(**{**basis.__dict__, "nr": n})
        z.ecli = nach_nr.get(n, "")
        z.gericht = basis.gericht if n[:2] == nrs[0][:2] else ""
        if z.ecli:
            z.gericht = z.gericht or gericht_anzeige("", z.ecli)
            j = jahr_von(z.ecli)
            z.jahre = (j, max(j, basis.jahre[1] if basis.jahre else j)) if j else basis.jahre
        z.kurz_aus = klausel_zu(basis.einordnung, n) or basis.einordnung
        z.kurz = kurz_einordnung(z.kurz_aus)
        z.modell = ""
        out.append(z)
    return out


def stelle_aus_klammer(klammer: str, gesetz: str = "") -> str:
    """Die erste Stelle in den Angaben einer Klammer: „§ 153 Abs 1“, „Norm § 393“, „StPO §§ 107 Abs 4“ (Gesetz nur, wenn es `gesetz` ist)."""
    for teil in re.split(r"\s*[,;]\s*", klammer):
        teil = re.sub(r"^Norm(?:en)?(?: im RIS)?:?\s+", "", teil.strip().removeprefix("zu "))
        if gesetz and (mg := re.match(r"([A-Za-zÄÖÜäöü-]+(?: \d{4})?)\s+(?=§|Art)", teil)) \
                and schluessel_kurz(mg.group(1)) == schluessel_kurz(gesetz):
            teil = teil[mg.end():]
        if STELLE.match(teil):
            return stelle_anzeige(teil)
    return ""


def parse_eintrag(text: str, gesetz: str = "") -> list[Rechtssatz] | None:
    """Ein Listenpunkt (oder ein Teil davon) als Rechtssätze oder `None`, wenn er nicht eindeutig passt (dann bleibt er in der Liste).
    Meist ist es ein Rechtssatz; „**§ 908, OGH RS0014052, RS0017740** (je gelesen): …“ führt zwei mit gemeinsamer Einordnung."""
    s = text.strip()
    m = erste_nummer(s)
    if not m:
        return None
    nrs, kopf_ende = parse_kopf_nummern(s, m)
    nr = nrs[0]
    kopf = s[:m.start()]
    # mehrere Rechtssätze in einem Punkt: eine weitere Nummer mit eigener ECLI oder Fettdruck
    rest0 = s[kopf_ende:]
    eclis_alle = list(dict.fromkeys(ECLI.findall(s)))
    if re.search(r"\*\*" + NR_MUSTER + r"\*\*|" + NR_MUSTER + r"\*{0,2} \(`?ECLI", rest0):
        return None
    if len(nrs) == 1 and len(eclis_alle) > 1:
        return None
    if len(nrs) > 1 and any(e.rsplit(":", 1)[-1] not in nrs for e in eclis_alle):
        return None
    if re.search(r"gelesen|nicht verwertet|gestrichen|ohne Umsetzung|weitere gelesene|übrige", kopf, re.I):
        return None
    # Kopf: „§ 594, OGH **“, „**§ 139, OGH “, „**OGH “, „** “, „“
    kopf_roh = re.sub(r"\*+", "", re.sub(r"\([^)]*\)", "", kopf)).strip().rstrip(",").strip()
    stelle, gericht_text = "", kopf_roh
    if kopf_roh:
        if "," in kopf_roh:
            stelle_roh, _, gericht_text = kopf_roh.rpartition(",")
            stelle, gericht_text = stelle_anzeige(stelle_roh), gericht_text.strip()
            if not stelle and STELLE.match(kopf_roh):
                stelle = ""
        elif STELLE.match(kopf_roh):
            if not kopf_roh.endswith(":"):
                return None
            stelle, gericht_text = stelle_anzeige(kopf_roh.rstrip(":")), ""   # „§ 30: **RS…**“
    nach = rest0
    # Klammer hinter der Nummer: ECLI, Geschäftszahlen, Datum
    klammer = ""
    r = nach.lstrip("* ")
    if r.startswith("("):
        ende = klammer_ende(r, 0)
        if ende < 0:
            return None
        klammer, r = r[1:ende], r[ende + 1:]
    r = r.lstrip("*")
    ecli_m = ECLI.search(klammer) or ECLI.search(s)
    ecli = ecli_m.group(0) if ecli_m else ""
    gericht = gericht_anzeige(gericht_text, ecli)
    if not gericht and gericht_text:
        return None   # Kopf unbekannter Form
    # „, Normen im RIS: § 12 Abs 1, § 39 Abs 4: »…““: die Normen sind die Stelle, danach beginnt der Wortlaut
    if (mn := re.match(r"\s*,\s*Norm(?:en)? im RIS:\s*([^:»«„“]*?)\s*:", r)):
        stelle = stelle or stelle_anzeige(mn.group(1))
        r = ":" + r[mn.end():]
    if not stelle:   # „…), zu § 31:“, „(…, § 153 Abs 1)“, „(…; StPO §§ 107 Abs 4)“
        m2 = re.match(r"\s*,?\s*(zu\s+(?:§§?|Art\.?)[^:»„]*?)\s*:", r)
        if m2:
            stelle = stelle_anzeige(m2.group(1))
        else:
            stelle = stelle_aus_klammer(klammer, gesetz)
    # Wortlaut (nur »…«; „…“ gilt als anderes Zitat und bleibt in der Liste)
    r2 = r.lstrip(" ,")
    wortlaut, einordnung = None, ""
    if not r2.startswith(":"):
        # ohne Doppelpunkt: z. B. „, zu § 31: »…“ oder „, Rechtssatz): …“; dann bis zum ersten Doppelpunkt außerhalb von Klammern lesen
        i = 0
        tiefe = 0
        while i < len(r2):
            c = r2[i]
            tiefe += c == "("
            tiefe -= c == ")"
            if c == ":" and tiefe <= 0:
                break
            if c in "»„":
                i = -1
                break
            i += 1
        if i < 0 or i >= len(r2):
            return None
        r2 = r2[i:]
    r2 = r2[1:].strip().lstrip("*").strip()
    if r2.startswith("„") or (r2.startswith("»") is False and r2.startswith("“")):
        return None
    if r2.startswith("»"):
        e = r2.find("«")
        if e < 0:
            return None
        wortlaut = re.sub(r"\s+", " ", r2[1:e]).strip()
        if "»" in wortlaut:
            return None
        einordnung = r2[e + 1:].strip()
    else:
        einordnung = r2
    if wortlaut is None:   # „…: Wortlaut hier nicht zitiert. Einordnung: …“
        einordnung = re.sub(r"^.*?\bEinordnung:\s*", "", einordnung)
    einordnung = re.sub(r"^Einordnung:\s*", "", einordnung).strip()
    einordnung = einordnung.lstrip(".,;: ").strip()
    einordnung = re.sub(r"\s*Abgefragt am \d.*$", "", einordnung).strip()   # träge Fortsetzung des Absatzes aus dem Modulkopf
    if len(nrs) > 1 and wortlaut:
        return None   # welcher der Rechtssätze gemeint ist, steht nicht da
    if not wortlaut and not einordnung and not klammer:
        return None
    gz = ohne_daten(ECLI.sub("", klammer).replace("`", ""))
    if STELLE.match(gz.removeprefix("zu ")):
        gz = ""
    anfang = jahr_von(ecli)
    ende = endjahr(klammer)
    if anfang is None:
        jahre = (ende, ende) if ende else None
    else:
        jahre = (anfang, max(anfang, ende) if ende else anfang)
    basis = Rechtssatz(nr=nr, gericht=gericht, stelle=stelle, ecli=ecli, gz=gz, datum=datum_iso(klammer), jahre=jahre, wortlaut=wortlaut,
                       einordnung=einordnung, kurz=kurz_einordnung(einordnung, [wortlaut] if wortlaut else []),
                       modell=modell_aus(einordnung, nr) if len(nrs) == 1 else "")
    return eintrag_zeilen(r, nrs, basis, eclis_alle)


def ohne_daten(gz_text: str) -> str:
    """Geschäftszahlen aus dem Klammertext: ohne Datum, „zuletzt“ und einzelne Jahre."""
    gz = MONAT_DATUM.sub("", DE_DATUM.sub("", ISO_DATUM.sub("", gz_text)))
    gz = ZULETZT_JAHR.sub("", gz)
    gz = re.sub(r"\bzuletzt\b|\bDatum\b", "", gz)
    gz = JAHR_ALLEIN.sub("", gz)
    gz = re.sub(r"\s*[;,]\s*(?=[;,]|$)", "", gz)
    gz = re.sub(r"(?:^|\s)[;,]\s*", " ", gz).strip(" ;,")
    return re.sub(r"\s+", " ", gz)


# --- VwGH und VfGH: Entscheidungen ohne Rechtssatznummer ------------------------------------------------------

GH_KOPF = re.compile(r"^\*{0,2}(?:VwGH|VfGH)\b")
ECLI_VWGH = re.compile(r"^(RA|RO|FR|EU|)(\d{4})(\d{2})(\d{4})\.([A-Z]\d{2})$")
ECLI_VFGH = re.compile(r"^([A-Z]+)(\d+)\.(\d{4})$")


def gerichtshof_kennung(ecli: str) -> tuple[str, str, str, str] | None:
    """Aus der ECLI eines VwGH- oder VfGH-Rechtssatzes (`ECLI:AT:VWGH:2025:RA2025160085.L01`, `ECLI:AT:VFGH:2022:G230.2021`)
    (Gericht, Kennung für den Anker, Anzeige, Geschäftszahl) oder `None`, wenn die ECLI nicht diese Form hat."""
    teile = ecli.split(":")
    if len(teile) != 5 or teile[2] not in ("VWGH", "VFGH"):
        return None
    letzter = teile[4]
    if teile[2] == "VWGH":
        m = ECLI_VWGH.match(letzter)
        if not m:
            return None
        art, jahr, senat, nr, rs_ = m.groups()
        gz = f"{art.capitalize() + ' ' if art else ''}{jahr}/{senat}/{nr}"
        return "VwGH", f"vwgh-{letzter.replace('.', '-')}", f"{gz} ({rs_})", gz
    m = ECLI_VFGH.match(letzter)
    if not m:
        return None
    gz = f"{m.group(1)} {m.group(2)}/{m.group(3)}"
    return "VfGH", f"vfgh-{letzter.replace('.', '-')}", gz, gz


def parse_gerichtshof(text: str, gesetz: str = "") -> list[Rechtssatz] | None:
    """Ein VwGH- oder VfGH-Punkt mit genau einer ECLI im Kopf und dem Wortlaut in »…« gleich nach dem Kopf (die vier Grundformen:
    „**VwGH 2013/07/0102** (Datum, ECLI, Rechtssatz): »…«“, „**VwGH Ra 2025/16/0085** (ECLI): »…«“, „**VwGH Ra … (Datum), Rechtssatz**
    (ECLI): »…«“, „**VwGH … (ECLI): »…« (Modell …)**“); alles andere bleibt in der Liste."""
    s = text.strip()
    if not GH_KOPF.match(s):
        return None
    eclis = list(dict.fromkeys(ECLI.findall(s)))
    if len(eclis) != 1:
        return None
    kennung = gerichtshof_kennung(eclis[0])
    if kennung is None:
        return None
    gericht, nr, anzeige, gz = kennung
    if not s.lstrip("*").startswith(gericht):
        return None
    # Kopf: bis zum ersten Doppelpunkt außerhalb von Klammern und Code; er enthält die ECLI und keinen Wortlaut
    tiefe, code, ende = 0, False, -1
    for i, c in enumerate(s):
        if c == "`":
            code = not code
        elif code:
            continue
        elif c == "(":
            tiefe += 1
        elif c == ")":
            tiefe -= 1
        elif c in "»«„“":
            return None
        elif c == ":" and tiefe <= 0:
            ende = i
            break
    if ende < 0 or eclis[0] not in s[:ende].replace("`", ""):
        return None
    kopf, rest = s[:ende], s[ende + 1:].strip().lstrip("*").strip()
    if not rest.startswith("»"):
        return None
    e = rest.find("«")
    if e < 0:
        return None
    wortlaut = re.sub(r"\s+", " ", rest[1:e]).strip()
    if "»" in wortlaut:
        return None
    einordnung = rest[e + 1:].strip()
    if not wortlaut:
        return None
    stelle = ""
    if (mz := re.search(r"\bzu\s+((?:§§?|Art\.?)\s*\d+[a-z]{0,2}(?:\s+Abs\s*\d+[a-z]?)?)", re.sub(r"`", "", ECLI.sub("", kopf)))):
        stelle = stelle_anzeige(mz.group(1))
    if not stelle:   # „(…; Normen: AlVG § 25 Abs 4)“ nur, wenn das Gesetz das des Moduls ist
        stelle = "".join(stelle_aus_klammer(k, gesetz) for k in re.findall(r"\(([^()]*)\)", re.sub(r"`", "", ECLI.sub("", kopf)))[:1])
    ende_jahr = endjahr(kopf)
    anfang = jahr_von(eclis[0])
    jahre = (anfang, max(anfang, ende_jahr or anfang)) if anfang else None
    return [Rechtssatz(nr=nr, gericht=gericht, stelle=stelle, ecli=eclis[0], gz=gz, datum=datum_iso(kopf), jahre=jahre, wortlaut=wortlaut,
                       einordnung=einordnung, kurz=kurz_einordnung(einordnung, [wortlaut]), modell=modell_aus(einordnung, nr),
                       anzeige=anzeige)]


FETT_NUMMER = re.compile(r"\*\*[^*]{0,300}?" + NR_MUSTER + r":?\*\*")
KOPF_REST = re.compile(r"(?:§§?|Art\.?)\s*[\w ,§.]+,\s*(?:OGH|OLG(?: \w+)?|LG(?: \w+)?|Landesgericht(?: \w+)?|Gericht zweiter Instanz)?\s*$")
VERWEIS_ZEILE = re.compile(r"\s*\{\{[A-Z]{1,3} (" + NR_MUSTER + r") \| (.*?)\}\}", re.S)


def parse_punkt(text: str, gesetz: str = "") -> list[Rechtssatz] | None:
    """Ein Listenpunkt als Rechtssätze (meist einer; manche Punkte führen mehrere hintereinander, jeder mit fett gesetzter Nummer,
    oder mehrere Nummern im Kopf). `None`, wenn auch nur ein Teil nicht eindeutig passt oder eine Nummer des Punkts weder Zeile noch
    Teil einer Einordnung wird: Der Punkt bleibt dann ganz in der Liste.
    `gesetz` (Verzeichnis unter `AustrianLawLean/`) lässt „StPO §§ 107 Abs 4“ in einer Klammer als Stelle zu."""
    s = text.strip()
    verweise = [(m.group(1), m.group(2).strip()) for m in VERWEIS_ZEILE.finditer(s)]   # `{{RL RL0000218 | Text}}`: Verweis auf einen weiteren Rechtssatz
    rest = VERWEIS_ZEILE.sub("", s).strip() if verweise else s
    ergebnis: list[Rechtssatz]
    if GH_KOPF.match(rest):
        r = parse_gerichtshof(rest, gesetz)
        if r is None:
            return None
        ergebnis = r
    else:
        starts = [m.start() for m in FETT_NUMMER.finditer(rest) if tiefe_bei(rest, m.start()) == 0 and rest[:m.start()].count("`") % 2 == 0]
        if len(starts) <= 1:
            r = parse_eintrag(rest, gesetz)
            if r is None:
                return None
            ergebnis = r
        else:
            teile = [rest[:starts[1]]] + [rest[a:b] for a, b in zip(starts[1:], starts[2:] + [len(rest)])]
            ergebnis = []
            for t in teile:
                zeilen = parse_eintrag(t, gesetz)
                if zeilen is None or any(KOPF_REST.search(z.einordnung) for z in zeilen):
                    return None
                for z in zeilen:
                    if ergebnis:   # Stelle und Gericht gelten weiter, solange der Punkt nichts Neues nennt
                        if not z.stelle:
                            z.stelle = ergebnis[-1].stelle
                        if not z.gericht and not z.ecli:
                            z.gericht = ergebnis[-1].gericht
                    ergebnis.append(z)
            for z in ergebnis:   # eine Aussage wie „Beide nicht modelliert“ gilt für mehrere Rechtssätze
                if BUENDELNDE_WOERTER.search(z.einordnung):
                    z.modell = ""
    for nr, t in verweise:
        ergebnis.append(Rechtssatz(nr=nr, gericht="", stelle=ergebnis[-1].stelle, ecli="", gz="", datum="", jahre=None, wortlaut=None,
                                   einordnung=t, kurz=kurz_einordnung(t), modell=""))
    # Prüfung: Jede Nummer des Punkts ist eine Zeile oder steht im Text der Einordnung einer Zeile (dort sichtbar), sonst bleibt der Punkt Liste
    sichtbar = {z.nr for z in ergebnis}
    for z in ergebnis:
        sichtbar.update(nummern_im_text(z.einordnung))
        sichtbar.update(nummern_im_text(z.wortlaut or ""))
    if any(n not in sichtbar for n in nummern_im_text(s)):
        return None
    return ergebnis


def jahre_anzeige(j: tuple[int, int] | None) -> str:
    if not j:
        return "—"
    return str(j[0]) if j[0] == j[1] else f"{j[0]}–{j[1]}"


# --- Module und Gesetze ------------------------------------------------------------------------------

@dataclass
class Modul:
    datei: str                    # AustrianLawLean/ZPO/X.lean
    name: str                     # AustrianLawLean.ZPO.X
    gesetz: str                   # Verzeichnis unter AustrianLawLean/
    punkte: list[Punkt]
    saetze: list[list[Rechtssatz] | None]   # je Punkt: seine Rechtssätze oder None (Punkt bleibt in der Liste)
    ids: list[list[str]] = field(default_factory=list)   # je Punkt und Rechtssatz: Zeilen-Anker in der Modulseite


def module_lesen(wurzel: Path = ROOT) -> list[Modul]:
    """Alle Module mit Abschnitt `## Rechtsprechung`, nach Pfad geordnet."""
    out: list[Modul] = []
    for f in sorted((wurzel / "AustrianLawLean").rglob("*.lean")):
        quelle = f.read_text(encoding="utf-8")
        punkte = abschnitt_lesen(quelle)
        if punkte is None:
            continue
        rel = f.relative_to(wurzel).as_posix()
        teile = rel.removesuffix(".lean").split("/")
        saetze = [None if p.unterpunkte else parse_punkt(p.text, teile[1] if len(teile) > 2 else "") for p in punkte]
        m = Modul(datei=rel, name=".".join(teile), gesetz=teile[1] if len(teile) > 2 else "(Wurzel)", punkte=punkte, saetze=saetze)
        gesehen: Counter[str] = Counter()
        for gruppe in saetze:
            ids = []
            for s in gruppe or []:
                gesehen[s.nr] += 1
                ids.append(f"rs-{s.nr}" if gesehen[s.nr] == 1 else f"rs-{s.nr}-{gesehen[s.nr]}")
            m.ids.append(ids)
        out.append(m)
    return out


def liste_grund(p: Punkt, wortlaut_in_gaensefuesschen: bool | None = None) -> str:
    """Warum ein Listenpunkt Liste bleibt (grobe Gruppen für die Zählung)."""
    t = p.text
    if p.unterpunkte:
        return "mit Unterpunkten (verschachtelte Liste)"
    kopf = t.lstrip("*").lstrip()
    if kopf.startswith(("VwGH", "VfGH")):
        n = len(set(ECLI.findall(t)))
        if n == 0:
            return "VwGH/VfGH ohne ECLI"
        if n > 1:
            return "VwGH/VfGH mit mehreren ECLI"
        if "»" not in t and "„" in t:
            return "VwGH/VfGH mit Wortlaut in „…“ statt »…«"
        if "»" in t:
            return "VwGH/VfGH mit »…«, Kopf anders als die vier Grundformen"
        return "VwGH/VfGH ohne Wortlaut"
    if re.search(r"gelesen|nicht verwertet|keine Treffer|gestrichen|übrige", t[:160], re.I) and not ("»" in t[:400]):
        return "Hinweis (gelesen, nicht verwertet, keine Treffer)"
    if NUMMER.search(ECLI.sub("", t)):
        if "„" in t and "»" not in t:
            return "Rechtssatznummer, Wortlaut in „…“ statt »…«"
        if "»" in t:
            return "Rechtssatznummer, »…« vorhanden, aber mehrere Rechtssätze oder Form unklar"
        return "Rechtssatznummer, sonst (kein Wortlaut, Kopf unklar)"
    return "ohne Rechtssatznummer, sonst"


def zaehlung(module: list[Modul]) -> dict:
    gruende = Counter(liste_grund(p) for m in module for p, g in zip(m.punkte, m.saetze) if not g)
    punkte = sum(len(m.punkte) for m in module)
    umgestellt = sum(1 for m in module for g in m.saetze if g)
    saetze = sum(len(g) for m in module for g in m.saetze if g)
    mit = sum(1 for m in module if any(m.saetze))
    return {"module": len(module), "module_umgestellt": mit, "module_unveraendert": len(module) - mit,
            "eintraege": punkte, "eintraege_umgestellt": umgestellt, "eintraege_unveraendert": punkte - umgestellt,
            "rechtssaetze": saetze, "gruende": gruende,
            "eintraege_gerichtshof": sum(1 for m in module for g in m.saetze for s in g or [] if ohne_rechtssatznummer(s.nr))}


# --- Stellen sortieren -------------------------------------------------------------------------------

def stelle_schluessel(stelle: str) -> tuple:
    """Sortierschlüssel einer Stelle: Paragraphen und Artikel nach Zahl und Buchstabe, Stellen ohne Zahl zuletzt."""
    m = re.search(r"(\d+)\s*([a-z]{0,2})\b", stelle)
    if not m:
        return (1, 0, "", stelle)
    art = 0 if stelle.lstrip().startswith("§") else 1
    return (0, art, int(m.group(1)), m.group(2), stelle)


def hauptstelle(stelle: str) -> str:
    """Die Stelle für Gruppierung und Übersicht: „§ 594“, „§ 1346 Abs 2“ → „§ 1346“, „§§ 417, 418“ → „§ 417“, „Art. 65“ → „Art 65“."""
    t = stelle.strip()
    m = re.match(r"(§§?|Art\.?)\s*(\d+[a-z]{0,2})", t)
    if not m:
        return "ohne Angabe"
    return ("§ " if m.group(1).startswith("§") else "Art ") + m.group(2)


# --- Gesetze, Rechtssätze und Seiten ---------------------------------------------------------------------

GROSS_AB = 500      # ein Gesetz mit mehr Rechtssätzen wird nach der Nummer der Paragraphen auf mehrere Seiten geteilt
BLOCKGROESSEN = (100, 50, 25, 10)   # Paragraphen je Seite (§§ 1 bis 99, 100 bis 199 …): die größte, bei der keine Seite über SEITE_MAX liegt
SEITE_MAX = 300_000  # geschätzte Byte je Seite (Richtwert 100 KB nach AGENTS.md 3b; lange Texte gehen nicht verloren)


def slug(text: str) -> str:
    t = text.strip().lower()
    for alt, neu in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(alt, neu)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def gesetz_seitenname(kurz: str) -> str:
    """Seitenname eines Gesetzes unter `gesetze/` (wie `tools/gesetze_seite.gesetz_seitenname`)."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import gesetze_gliederung
    return gesetze_gliederung.seitenname(kurz)


def schluessel_kurz(text: str) -> str:
    """Kürzel zum Vergleich: ohne Bindestrich, Leerzeichen und Jahreszahl am Ende, klein (`B-VG` = `BVG`, `EStG 1988` = `EStG`)."""
    return re.sub(r"[^a-z0-9]", "", re.sub(r"\s+\d{4}$", "", text.strip()).lower())


def ordner_gesetze(wurzel: Path = ROOT) -> dict[str, set[str]]:
    """Verzeichnisname unter `AustrianLawLean/` → Gesetzesnummern (Bund) der Normen, die Dateien darin zitieren (nach `stand/`)."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    import stand_daten
    aus: dict[str, set[str]] = defaultdict(set)
    for n in stand_daten.laden(wurzel)["normen"]:
        if n.get("land"):
            continue
        for datei in n.get("dateien", []):
            teile = datei.split("/")
            if len(teile) >= 3 and teile[0] == "AustrianLawLean":
                aus[teile[1]].add(n["gesetzesnummer"])
    return aus


def gesetze_kennen(wurzel: Path = ROOT) -> dict[str, dict]:
    """Verzeichnisname unter `AustrianLawLean/` → {kurz, titel, seite}: aus `site/gesetze/liste.json` (Kürzel, Titel; `seite` ist die
    Seite `gesetze/<kürzel>.html`, wenn es sie gibt). Passen mehrere Gesetze der Liste auf den Namen („SMG“ und „SMG 1988“, „MSchG 1970“ und
    „MSchG 1979“), gilt das Gesetz, dessen Kürzel genau der Ordnername ist, sonst das einzige Gesetz, dessen Gesetzesnummer die Normen in
    den Dateien des Ordners tragen (`ordner_gesetze`); bleibt es mehrdeutig, bricht die Funktion mit `ValueError` ab (keine stille Auslassung)."""
    liste = json.loads((wurzel / "site" / "gesetze" / "liste.json").read_text(encoding="utf-8"))["gesetze"]
    nach: dict[str, list[dict]] = defaultdict(list)
    for g in liste:
        nach[schluessel_kurz(g["kurz"])].append(g)
    nummern: dict[str, set[str]] | None = None
    out = {}
    for d in sorted(p.name for p in (wurzel / "AustrianLawLean").iterdir() if p.is_dir()):
        treffer = nach.get(schluessel_kurz(d), [])
        if len(treffer) > 1:
            treffer_genau = [g for g in treffer if g["kurz"].lower() == d.lower()]
            if len(treffer_genau) != 1:
                nummern = ordner_gesetze(wurzel) if nummern is None else nummern
                treffer_genau = [g for g in treffer if g["gesetzesnummer"] in nummern.get(d, set())]
            if len(treffer_genau) != 1:
                raise ValueError(f"Ordner AustrianLawLean/{d}: Kürzel mehrdeutig ({', '.join(g['kurz'] for g in treffer)}), "
                                 "die Normen in stand/ nennen keine eindeutige Gesetzesnummer")
            treffer = treffer_genau
        if len(treffer) == 1:
            g = treffer[0]
            out[d] = {"kurz": g["kurz"], "titel": g["titel"], "seite": "gesetze/" + gesetz_seitenname(g["kurz"]) + ".html"}
    return out


@dataclass
class Vorkommen:
    modul: Modul
    punkt: int            # Index des Listenpunkts im Modul
    satz: Rechtssatz
    anker: str            # Zeile in der Tabelle der Modulseite


@dataclass
class Eintrag:
    """Ein Rechtssatz eines Gesetzes (alle Module des Verzeichnisses zusammen)."""
    nr: str
    gericht: str = ""
    ecli: str = ""
    gz: str = ""
    datum: str = ""
    jahre: tuple[int, int] | None = None
    wortlaut: str | None = None
    anzeige: str = ""
    vorkommen: list[Vorkommen] = field(default_factory=list)

    @property
    def beschriftung(self) -> str:
        return self.anzeige or self.nr

    def stellen(self) -> list[str]:
        """Die Hauptstellen, unter denen er zitiert wird, in Reihenfolge (ohne Doppel)."""
        out: list[str] = []
        for v in self.vorkommen:
            h = hauptstelle(v.satz.stelle)
            if h not in out:
                out.append(h)
        return sorted(out, key=stelle_schluessel_haupt)


def stelle_schluessel_haupt(h: str) -> tuple:
    if h == "ohne Angabe":
        return (2, 0, 0, "", h)
    m = re.match(r"(§|Art) (\d+)([a-z]*)$", h)
    if not m:
        return (1, 0, 0, "", h)
    return (0, 0 if m.group(1) == "§" else 1, int(m.group(2)), m.group(3), h)


@dataclass
class Seite:
    """Eine Detailseite: ein ganzes Gesetz oder, bei großen Gesetzen, ein Block von Paragraphen."""
    pfad: str                    # `rechtsprechung/zpo.html` oder `rechtsprechung/zpo/1-99.html`
    titel: str
    eintraege: list[Eintrag]
    bez: str = ""                # „§§ 1 bis 99“


@dataclass
class Gesetz:
    ordner: str
    kurz: str
    titel: str
    slug: str
    seite: str | None            # `gesetze/<kürzel>.html`, wenn es sie gibt
    eintraege: dict[str, Eintrag]
    module: list[Modul]
    seiten: list[Seite] = field(default_factory=list)
    uebersicht: bool = False     # geteilt: `rechtsprechung/<slug>.html` ist nur die Übersicht der Blöcke
    blockgroesse: int = 0        # Paragraphen je Seite, wenn geteilt


def zusammenfuehren(e: Eintrag, v: Vorkommen) -> None:
    s = v.satz
    e.vorkommen.append(v)
    e.gericht = e.gericht or s.gericht
    e.ecli = e.ecli or s.ecli
    e.anzeige = e.anzeige or s.anzeige
    if len(s.gz) > len(e.gz):
        e.gz = s.gz
    e.datum = max(e.datum, s.datum)
    if s.wortlaut and len(s.wortlaut) > len(e.wortlaut or ""):
        e.wortlaut = s.wortlaut
    if s.jahre:
        e.jahre = s.jahre if not e.jahre else (min(e.jahre[0], s.jahre[0]), max(e.jahre[1], s.jahre[1]))


def block_von(h: str, groesse: int) -> tuple[str, int]:
    m = re.match(r"(§|Art) (\d+)", h)
    if not m:
        return ("ohne", 0)
    return ("p" if m.group(1) == "§" else "art", int(m.group(2)) // groesse)


def geschaetzte_groesse(en: Eintrag) -> int:
    return 900 + len(en.wortlaut or "") + sum(len(v.satz.einordnung) + 220 for v in en.vorkommen)


def seiten_bilden(g: Gesetz) -> None:
    """Teilt die Rechtssätze eines Gesetzes auf Seiten: eine Seite, bei mehr als `GROSS_AB` Rechtssätzen je Block von Paragraphen
    eine (Artikel und Rechtssätze ohne Angabe der Bestimmung auf eigenen Seiten)."""
    alle = sorted(g.eintraege.values(), key=lambda e: (stelle_schluessel_haupt(e.stellen()[0]), e.nr))
    titel = f"Rechtsprechung: {g.kurz}"
    if len(alle) <= GROSS_AB:
        g.seiten = [Seite(f"rechtsprechung/{g.slug}.html", titel, alle)]
        return
    for groesse in BLOCKGROESSEN:
        gruppen: dict[tuple[str, int], list[Eintrag]] = defaultdict(list)
        for en in alle:
            gruppen[block_von(en.stellen()[0], groesse)].append(en)
        if all(sum(geschaetzte_groesse(en) for en in gr) <= SEITE_MAX for gr in gruppen.values()):
            break
    g.blockgroesse = groesse
    reihenfolge = sorted(gruppen, key=lambda k: ({"p": 0, "art": 1, "ohne": 2}[k[0]], k[1]))
    for art, n in reihenfolge:
        von, bis = max(n * groesse, 1), n * groesse + groesse - 1
        if art == "p":
            pfad, bez = f"{von}-{bis}", f"§§ {von} bis {bis}"
        elif art == "art":
            pfad, bez = f"art-{von}-{bis}", f"Artikel {von} bis {bis}"
        else:
            pfad, bez = "ohne-angabe", "ohne Angabe der Bestimmung"
        g.seiten.append(Seite(f"rechtsprechung/{g.slug}/{pfad}.html", f"{titel}, {bez}", gruppen[(art, n)], bez))
    g.uebersicht = True


def gesetze_bilden(module: list[Modul], kennen: dict[str, dict]) -> list[Gesetz]:
    """Die Gesetze mit mindestens einem umgestellten Rechtssatz, nach Kürzel geordnet."""
    nach: dict[str, list[Modul]] = defaultdict(list)
    for m in module:
        nach[m.gesetz].append(m)
    out: list[Gesetz] = []
    slugs: Counter[str] = Counter()
    for ordner, ms in sorted(nach.items(), key=lambda kv: kv[0].lower()):
        eintraege: dict[str, Eintrag] = {}
        for m in ms:
            for pi, (gruppe, ids) in enumerate(zip(m.saetze, m.ids)):
                for satz, zid in zip(gruppe or [], ids):
                    zusammenfuehren(eintraege.setdefault(satz.nr, Eintrag(satz.nr)), Vorkommen(m, pi, satz, zid))
        if not eintraege:
            continue
        for en in eintraege.values():   # Die Kurz-Einordnung darf auch den Wortlaut aus einem anderen Modul nicht abschreiben
            if en.wortlaut:
                for v in en.vorkommen:
                    v.satz.kurz = kurz_einordnung(v.satz.kurz_aus or v.satz.einordnung, [en.wortlaut, v.satz.wortlaut or ""])
        info = kennen.get(ordner, {})
        g = Gesetz(ordner=ordner, kurz=info.get("kurz", ordner), titel=info.get("titel", ""), slug=slug(info.get("kurz", ordner)),
                   seite=info.get("seite"), eintraege=eintraege, module=ms)
        slugs[g.slug] += 1
        out.append(g)
    doppelt = [s for s, n in slugs.items() if n > 1]
    if doppelt:
        raise ValueError(f"Seitenname für mehrere Gesetze gleich: {doppelt}")
    for g in out:
        seiten_bilden(g)
    return out


@dataclass
class Daten:
    module: list[Modul]
    gesetze: list[Gesetz]

    def seite_von(self, ordner: str, nr: str) -> str:
        """Pfad der Detailseite, auf der der Rechtssatz `nr` des Gesetzes (Verzeichnis `ordner`) steht."""
        return self._seiten[(ordner, nr)]

    def __post_init__(self) -> None:
        self._seiten = {(g.ordner, e.nr): s.pfad for g in self.gesetze for s in g.seiten for e in s.eintraege}
        self.nach_ordner = {g.ordner: g for g in self.gesetze}


def lade(wurzel: Path = ROOT) -> Daten:
    module = module_lesen(wurzel)
    return Daten(module, gesetze_bilden(module, gesetze_kennen(wurzel)))


def modul_anker(daten: Daten) -> dict[str, set[str]]:
    """Modulname → Anker, die die Modulseite durch die Tabelle bekommt (für die Linkprüfung ohne gebaute API-Dokumentation)."""
    return {m.name: {"Rechtsprechung", *(z for ids in m.ids for z in ids)} for m in daten.module if any(m.saetze)}


# --- HTML --------------------------------------------------------------------------------------------

def e(t: str) -> str:
    return html.escape(t, quote=True)


def inline_html(t: str) -> str:
    """Markdown der Einordnung (Code, Fett, Kursiv, `{{RL …}}`-Verweise) als HTML; Namen in Code-Schrift bleiben ohne Link."""
    out = html.escape(t, quote=False)
    out = MARKUP_VERWEIS.sub(lambda m: f'<span class="rs-verweis"><strong>{m.group(1)}:</strong> {m.group(2)}</span>', out)
    out = re.sub(r"`([^`]+)`", r"<code>\1</code>", out)
    out = re.sub(r"\*\*([^*]+)\*\*", r"<strong>\1</strong>", out)
    out = re.sub(r"(?<![\w*])\*([^*\s][^*]*)\*(?![\w*])", r"<em>\1</em>", out)
    return out


def modul_kurz(name: str) -> str:
    return name.rsplit(".", 1)[-1]


def docs_url(modul: str, anker: str, ups: str) -> str:
    return f"{ups}docs/{modul.replace('.', '/')}.html#{anker}"


def ohne_rechtssatznummer(nr: str) -> bool:
    """Kennungen von VwGH/VfGH-Einträgen (`vwgh-RA2025160085-L01`, `vfgh-G230-2021`) haben keine Rechtssatznummer."""
    return nr.startswith(("vwgh-", "vfgh-"))


def stellen_zeile(e_: Eintrag) -> str:
    """Die Bestimmungen, unter denen die Module den Rechtssatz anführen, so wie sie dort stehen (ohne Doppel)."""
    voll: list[str] = []
    for v in e_.vorkommen:
        if v.satz.stelle and v.satz.stelle not in voll:
            voll.append(v.satz.stelle)
    return ", ".join(voll) or "ohne Angabe"


def eintrag_html(en: Eintrag, ups: str, anker_modul) -> str:
    e_ = e
    """Der Eintrag eines Rechtssatzes: Angaben, Wortlaut in »…« und die Einordnung je zitierendem Modul mit Link zurück.
    `anker_modul(vorkommen)` gibt den Anker in der Modulseite (die Zeile der Tabelle oder, ohne Tabelle, den Abschnitt)."""
    meta = [("Gericht", e_(en.gericht or "—")), ("Zeitraum", e_(jahre_anzeige(en.jahre))), ("Bestimmung", e_(stellen_zeile(en)))]
    if ohne_rechtssatznummer(en.nr):
        meta.append(("Kennung", "ohne Rechtssatznummer; die Kennung stammt aus der ECLI"))
    if en.ecli:
        meta.append(("ECLI", f"<code>{e_(en.ecli)}</code>"))
    if en.gz:
        meta.append(("Geschäftszahlen", e_(en.gz)))
    if en.datum:
        meta.append(("Letzte Entscheidung", e_(en.datum)))
    dl = "".join(f"<dt>{k}</dt><dd>{v}</dd>" for k, v in meta)
    wl = (f'<p class="rs-wortlaut">»{e_(en.wortlaut)}«</p>' if en.wortlaut
          else '<p class="rs-wortlaut rs-ohne">Das Modul gibt den Wortlaut nicht wieder; er steht im RIS.</p>')
    zeilen = []
    for v in en.vorkommen:
        stelle = f" ({e_(v.satz.stelle)})" if v.satz.stelle else ""
        link = f'<a href="{e_(docs_url(v.modul.name, anker_modul(v), ups))}" title="{e_(v.modul.name)}">{e_(modul_kurz(v.modul.name))}</a>'
        text = inline_html(v.satz.einordnung) if v.satz.einordnung else "<em>ohne Einordnung im Modul</em>"
        zeilen.append(f"<li>{link}{stelle}: {text}</li>")
    return (f'<section class="rs" id="{e_(en.nr)}"><h3><a class="rs-nr" href="#{e_(en.nr)}">{e_(en.beschriftung)}</a></h3>'
            f'<dl class="rs-meta">{dl}</dl>{wl}<h4>Einordnung in den Modulen</h4><ul class="rs-einordnung">{"".join(zeilen)}</ul></section>')


def stelle_id(h: str) -> str:
    return "ohne-angabe" if h == "ohne Angabe" else re.sub(r"[^a-z0-9]+", "-", h.lower().replace("§", "p")).strip("-")


def seite_html(g: Gesetz, s: Seite, anker_modul) -> str:
    """Der Text einer Detailseite (HTML-Fragment mit Überschrift): Einleitung, Übersicht nach Bestimmung, die Einträge."""
    ups = "../" * (s.pfad.count("/"))
    titel = f"Rechtsprechung: {g.kurz}" + (f", {s.bez}" if s.bez else "")
    kopf = [f'<p class="quelle"><a href="{ups}rechtsprechung.html">← Rechtsprechung</a>']
    if g.uebersicht:
        kopf.append(f'<a href="{ups}rechtsprechung/{g.slug}.html">← {e(g.kurz)}: alle Bereiche</a>')
    if g.seite:
        kopf.append(f'<a href="{ups}{g.seite}">{e(g.kurz)}: Gliederung und Stand</a>')
    teile = [" · ".join(kopf) + "</p>", f"<h1>{e(titel)}</h1>"]
    namen = f"{e(g.kurz)}" + (f" ({e(g.titel)})" if g.titel else "")
    teile.append(f"<p>Rechtssätze der Gerichte, die die Module zu {namen} zitieren, mit Gericht, ECLI, Geschäftszahlen, "
                 "dem Wortlaut in »…« und der Einordnung je Modul. Die Einordnung ist unsere eigene Wiedergabe, kein Wortlaut des Gerichts; "
                 'sie verweist auf die Zeile im Modul, wo der Rechtssatz angeführt wird.</p>')
    teile.append('<p>Quelle der Rechtssätze: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Rechtsprechung allein ist keine '
                 'Rechtsauskunft; sie ist hier nur zur Orientierung dem Gesetz zugeordnet.</p>')
    # Übersicht nach Bestimmung
    nach: dict[str, list[Eintrag]] = defaultdict(list)
    for en in s.eintraege:
        for h in en.stellen():
            nach[h].append(en)
    # Einträge je Bestimmung (unter der kleinsten Bestimmung, die der Rechtssatz nennt)
    erste: dict[str, list[Eintrag]] = defaultdict(list)
    for en in s.eintraege:
        erste[en.stellen()[0]].append(en)
    stellen = sorted(nach, key=stelle_schluessel_haupt)

    def stelle_zelle(h: str) -> str:
        # Nur Bestimmungen mit Überschrift auf dieser Seite sind Linkziele; die übrigen (nur mitgenannt) stehen als Text.
        return f'<a href="#{stelle_id(h)}">{e(h)}</a>' if h in erste else e(h)

    zeilen = "".join(
        f'<tr><td>{stelle_zelle(h)}</td><td data-wert="{len(nach[h])}">{len(nach[h])}</td><td>'
        + ", ".join(f'<a href="#{e(x.nr)}">{e(x.beschriftung)}</a>' for x in sorted(nach[h], key=lambda x: x.nr)) + "</td></tr>"
        for h in stellen)
    teile.append('<h2 id="uebersicht">Übersicht nach Bestimmung</h2>')
    teile.append('<div class="table-wrap"><table class="sortierbar rs-uebersicht"><thead><tr><th data-filter="text">Bestimmung</th>'
                 '<th data-art="zahl" data-filter="zahl">Rechtssätze</th><th data-filter="text">Nummern</th></tr></thead>'
                 f"<tbody>{zeilen}</tbody></table></div>")
    for h in sorted(erste, key=stelle_schluessel_haupt):
        teile.append(f'<h2 id="{stelle_id(h)}">{e(h)}</h2>')
        teile += [eintrag_html(en, ups, anker_modul) for en in sorted(erste[h], key=lambda x: x.nr)]
    return "\n".join(teile)


def block_uebersicht_html(g: Gesetz) -> str:
    """Die Seite `rechtsprechung/<slug>.html` eines geteilten Gesetzes: die Blöcke mit Zahlen."""
    zeilen = "".join(
        f'<tr><td><a href="{e(s.pfad.removeprefix("rechtsprechung/"))}">{e(s.bez)}</a></td>'
        f'<td data-wert="{len(s.eintraege)}">{len(s.eintraege)}</td></tr>' for s in g.seiten)
    namen = f"{e(g.kurz)}" + (f" ({e(g.titel)})" if g.titel else "")
    kopf = ['<p class="quelle"><a href="../rechtsprechung.html">← Rechtsprechung</a>' + (f' · <a href="../{g.seite}">{e(g.kurz)}: Gliederung und Stand</a>' if g.seite else "") + "</p>"]
    return "\n".join(kopf + [
        f"<h1>Rechtsprechung: {e(g.kurz)}</h1>",
        f"<p>Zu {namen} gibt es {len(g.eintraege)} Rechtssätze in den Modulen. Weil die Seite sonst sehr lang würde, sind sie nach "
        f"Blöcken zu je {g.blockgroesse} Paragraphen auf {len(g.seiten)} Seiten verteilt.</p>",
        '<div class="table-wrap"><table class="sortierbar"><thead><tr><th data-filter="text">Bestimmungen</th>'
        '<th data-art="zahl" data-filter="zahl">Rechtssätze</th></tr></thead>'
        f"<tbody>{zeilen}</tbody></table></div>"])


def seiten_html(daten: Daten, anker_modul) -> list[dict]:
    """Alle Detailseiten als {rel_url, titel, body}."""
    out = []
    for g in daten.gesetze:
        if g.uebersicht:
            out.append({"rel_url": f"rechtsprechung/{g.slug}.html", "titel": f"Rechtsprechung: {g.kurz}", "body": block_uebersicht_html(g)})
        for s in g.seiten:
            out.append({"rel_url": s.pfad, "titel": s.titel, "body": seite_html(g, s, anker_modul)})
    return out


def uebersicht_html(daten: Daten, z: dict | None = None) -> str:
    """Der Text von `rechtsprechung.html`: Einleitung, Tabelle der Gesetze mit Zahlen, darunter wie gezählt wird."""
    q = zaehlung(daten.module)
    anzahl = sum(len(g.eintraege) for g in daten.gesetze)
    zeilen = []
    for g in sorted(daten.gesetze, key=lambda g: (-len(g.eintraege), g.kurz.lower())):
        gerichte = Counter(en.gericht or "ohne Angabe" for en in g.eintraege.values())
        gz = ", ".join(f"{k} {v}" for k, v in gerichte.most_common(4)) + (", …" if len(gerichte) > 4 else "")
        ziel = f"rechtsprechung/{g.slug}.html" if g.uebersicht else g.seiten[0].pfad
        module = len({v.modul.name for en in g.eintraege.values() for v in en.vorkommen})
        titel = f"{e(g.titel)}" if g.titel else "—"
        zeilen.append(f'<tr><td><a href="{e(ziel)}">{e(g.kurz)}</a></td><td>{titel}</td>'
                      f'<td data-wert="{len(g.eintraege)}">{len(g.eintraege)}</td><td data-wert="{module}">{module}</td><td>{e(gz)}</td></tr>')
    kopf = ('<tr><th data-filter="text">Gesetz</th><th data-filter="text">Titel</th><th data-art="zahl" data-filter="zahl">Rechtssätze</th>'
            '<th data-art="zahl" data-filter="zahl">Module</th><th data-filter="text">Gerichte</th></tr>')
    return "\n".join([
        "<h1>Rechtsprechung</h1>",
        f"<p>Die Lean-Module zitieren {anzahl} Rechtssätze von Gerichten, jeweils mit ihrer Einordnung: was der Rechtssatz zum Gesetz sagt und "
        "ob und wo das Modell ihn umsetzt. Hier stehen sie je Gesetz auf einer Seite, mit Gericht, ECLI, Geschäftszahlen und dem Wortlaut in »…«.</p>",
        '<p>In der <a href="docs/AustrianLawLean.html">API-Dokumentation</a> zeigt jedes Modul nur eine kurze Tabelle; die Nummer führt hierher. '
        '<a href="#wie-gezaehlt-wird">Wie gezählt wird</a>.</p>',
        f'<div class="table-wrap"><table class="sortierbar"><thead>{kopf}</thead><tbody>{"".join(zeilen)}</tbody></table></div>',
        '<h2 id="wie-gezaehlt-wird">Wie gezählt wird</h2>',
        f"<p>Die Seiten entstehen aus dem Abschnitt „Rechtsprechung“ im Kopf der Lean-Module ({q['module']} Module). Ein Rechtssatz steht je Gesetz "
        f"einmal da, auch wenn mehrere Module ihn anführen: Er hat dann mehrere Einordnungen, jede mit Link auf die Zeile ihres Moduls. "
        f"Hier sind {anzahl} verschiedene Rechtssätze in {len(daten.gesetze)} Gesetzen erfasst ({q['rechtssaetze']} Zeilen in den Modulen).</p>",
        "<p>VwGH und VfGH vergeben keine Rechtssatznummern; ihre Einträge tragen eine Kennung aus der ECLI (etwa „Ra 2025/16/0085 (L01)“, "
        "„G 223/2022“). Nicht umgestellt sind Listenpunkte ohne Nummer eines Rechtssatzes (etwa „gelesen, nicht verwertet“), "
        "Verwaltungs- und Verfassungsgerichtshof-Zitate ohne ECLI oder ohne Wortlaut in »…« gleich nach dem Kopf und Listenpunkte, deren "
        "Wortlaut nicht in »…« steht; sie bleiben in der Liste des Moduls. Gerichte nach der "
        "Angabe im Modul (OGH, OLG, LG als zweite Instanz); die Einordnung ist eigener Text, kein Zitat. Gesetze mit mehr als "
        f"{GROSS_AB} Rechtssätzen sind nach der Nummer der Paragraphen auf mehrere Seiten verteilt (Blöcke zu 100, bei dichter Rechtsprechung zu 50, 25 oder 10 Paragraphen).</p>",
        '<p>Quelle der Rechtssätze ist das Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft.</p>'])


# --- Modulseite der API-Dokumentation ------------------------------------------------------------------

DOCS_CSS = """
/* Rechtsprechung als Tabelle (site/build.py, tools/rechtsprechung_seite.py); Farben von doc-gen4, die dort hell und dunkel unterscheiden */
.rs-tabelle { overflow-x: auto; margin: 1em 0; }
.rs-tabelle table { border-collapse: collapse; width: 100%; font-size: .92em; }
.rs-tabelle th, .rs-tabelle td { padding: .3em .6em; border-bottom: 1px solid var(--tags-border-color); text-align: left; vertical-align: top; }
.rs-tabelle thead th { background: var(--header-bg); border-bottom-width: 2px; white-space: nowrap; }
.rs-tabelle td.rs-stelle, .rs-tabelle td.rs-nr, .rs-tabelle td.rs-zeit, .rs-tabelle td.rs-modell { white-space: nowrap; }
.rs-tabelle tr:target td { background: var(--code-bg); }
.rs-rest-kopf { margin-top: 1.2em; font-weight: bold; }
.rs-hinweis { margin-bottom: 0; }
"""

TAG = re.compile(r"<(/?)(ul|ol|li|h[1-6]|div|table)\b[^>]*>")
H2_RS = re.compile(r'<h2 id="Rechtsprechung[^"]*"[^>]*>.*?</h2>', re.S)   # auch Überschriften wie „Rechtsprechung (Rechtssätze des VfGH, …)“
KEINE_TAGS = re.compile(r"<[^>]+>")


def listen_im_abschnitt(t: str, ab: int) -> tuple[list[tuple[int, int]], list[tuple[int, int]]] | None:
    """Ab Position `ab` (hinter der Überschrift): die obersten Listen `[(Anfang, Ende)]` und alle Listenpunkte der obersten Ebene
    `[(Anfang, Ende)]`, bis zur nächsten Überschrift (Ebene 1 oder 2) oder bis zum Ende des Blocks. `None` bei geordneter Liste."""
    tiefe = 0
    listen, punkte = [], []
    ul_anfang = li_anfang = 0
    for m in TAG.finditer(t, ab):
        zu, name = bool(m.group(1)), m.group(2)
        if tiefe == 0 and (name in ("h1", "h2") or name in ("div", "table")):
            break
        if name == "ol":
            return None
        if name == "ul":
            if not zu:
                if tiefe == 0:
                    ul_anfang = m.start()
                tiefe += 1
            else:
                tiefe -= 1
                if tiefe == 0:
                    listen.append((ul_anfang, m.end()))
        elif name == "li" and tiefe == 1:
            if not zu:
                li_anfang = m.start()
            else:
                punkte.append((li_anfang, m.end()))
    return listen, punkte


def modul_tabelle(m: Modul, seite_von, ups: str) -> str:
    """Die Tabelle der umgestellten Rechtssätze eines Moduls (HTML). `seite_von(ordner, nr)` gibt den Pfad der Detailseite."""
    saetze = [(s, zid) for gruppe, ids in zip(m.saetze, m.ids) for s, zid in zip(gruppe or [], ids)]
    modell = any(s.modell for s, _ in saetze)
    zeilen = []
    for s, zid in saetze:
        href = f"{ups}{seite_von(m.gesetz, s.nr)}#{s.nr}"
        zellen = [f'<td class="rs-stelle">{e(s.stelle or "—")}</td>',
                  f'<td class="rs-nr"><a href="{e(href)}">{e(s.beschriftung)}</a></td>',
                  f"<td>{e(s.gericht or '—')}</td>",
                  f'<td class="rs-zeit">{e(jahre_anzeige(s.jahre))}</td>']
        if modell:
            zellen.append(f'<td class="rs-modell">{ {"ja": "modelliert", "nein": "nicht modelliert", "": "—"}[s.modell] }</td>')
        zellen.append(f"<td>{e(s.kurz or '—')}</td>")
        zeilen.append(f'<tr id="{e(zid)}">' + "".join(zellen) + "</tr>")
    kopf = ["§", "Rechtssatz", "Gericht", "Zeitraum"] + (["Modell"] if modell else []) + ["Einordnung"]
    return ('<p class="rs-hinweis">Wortlaut und Einordnung eines Rechtssatzes stehen auf der Seite, die die Nummer öffnet.</p>'
            '<div class="rs-tabelle"><table><thead><tr>' + "".join(f"<th>{k}</th>" for k in kopf) + "</tr></thead><tbody>"
            + "".join(zeilen) + "</tbody></table></div>")


def seite_ersetzen(text: str, m: Modul, seite_von) -> tuple[str, str]:
    """Ersetzt in der HTML-Seite eines Moduls die Liste hinter `<h2 id="Rechtsprechung">` durch die Tabelle; nicht umgestellte
    Listenpunkte bleiben als Liste darunter. Gibt (neuer Text, Ausgang): `umgestellt`, `teilweise` oder der Grund, warum die Seite
    unverändert blieb (`keine Überschrift`, `Zählung`, `keine Liste`, `Prüfung`)."""
    ups = "../" * (m.name.count(".") + 1)   # von der Seite des Moduls zur Wurzel der Webseite (docs/AustrianLawLean/ZPO/X.html: dreimal)
    if not any(m.saetze):
        return text, "keine Rechtssätze"
    h = H2_RS.search(text)
    if not h:
        return text, "keine Überschrift"
    gefunden = listen_im_abschnitt(text, h.end())
    if gefunden is None:
        return text, "geordnete Liste"
    listen, punkte = gefunden
    if not listen:
        return text, "keine Liste"
    if len(punkte) != len(m.punkte):
        return text, "Zählung"
    for (a, b), p, gruppe in zip(punkte, m.punkte, m.saetze):
        if gruppe:
            # Dieselben Nummern wie in der Quelle (ohne die in ECLI, die dieselbe Nummer tragen), und die ECLI jeder Zeile
            im_html = KEINE_TAGS.sub("", html.unescape(text[a:b]))
            if Counter(nummern_im_text(im_html)) != Counter(nummern_im_text(p.text)) \
                    or not all(s.ecli in im_html for s in gruppe if s.ecli):
                return text, "Prüfung"
    rest = [text[a:b] for (a, b), gruppe in zip(punkte, m.saetze) if not gruppe]
    neu = modul_tabelle(m, seite_von, ups)
    if rest:
        neu += '<p class="rs-rest-kopf">Weitere Angaben zur Rechtsprechung (nicht in der Tabelle):</p><ul>' + "".join(rest) + "</ul>"
    # Die erste Liste wird zur Tabelle (mit den übrigen Punkten darunter); weitere Listen im Abschnitt entfallen, Absätze dazwischen bleiben
    aus, pos = [], 0
    for i, (a, b) in enumerate(listen):
        aus += [text[pos:a], neu if i == 0 else ""]
        pos = b
    aus.append(text[pos:])
    return "".join(aus), "teilweise" if rest else "umgestellt"


def docs_umstellen(docs: Path, daten: Daten) -> dict:
    """Stellt die Seiten der API-Dokumentation (kopierte Ausgabe von doc-gen4) um und hängt die Formatierung an `style.css`.
    Gibt die Zählung zurück (`module`, je Ausgang, `eintraege …`); `unveraendert_module` nennt die Module, die nicht umgestellt werden
    konnten, mit Grund."""
    z: Counter[str] = Counter({k: 0 for k in ("module_umgestellt", "module_unveraendert", "punkte_umgestellt", "punkte_unveraendert",
                                                "rechtssaetze_in_tabellen")})
    nicht: dict[str, str] = {}
    umgestellt: set[str] = set()
    for m in daten.module:
        datei = docs / (m.name.replace(".", "/") + ".html")
        if not any(m.saetze):
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = "keine umstellbaren Rechtssätze"
            continue
        if not datei.is_file():
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = "Seite fehlt in der API-Dokumentation"
            continue
        text = datei.read_text(encoding="utf-8")
        neu, ausgang = seite_ersetzen(text, m, daten.seite_von)
        if ausgang in ("umgestellt", "teilweise"):
            datei.write_text(neu, encoding="utf-8")
            umgestellt.add(m.name)
            z["module_umgestellt"] += 1
            z["punkte_umgestellt"] += sum(1 for g in m.saetze if g)
            z["punkte_unveraendert"] += sum(1 for g in m.saetze if not g)
            z["rechtssaetze_in_tabellen"] += sum(len(g) for g in m.saetze if g)
        else:
            z["module_unveraendert"] += 1
            z["punkte_unveraendert"] += len(m.punkte)
            nicht[m.name] = ausgang
    css = docs / "style.css"
    if css.is_file() and umgestellt and "rs-tabelle" not in css.read_text(encoding="utf-8"):
        css.write_text(css.read_text(encoding="utf-8") + DOCS_CSS, encoding="utf-8")
    return {**z, "umgestellt": umgestellt, "nicht": nicht}


def zaehlung_text(daten: Daten, z: dict | None = None) -> str:
    q = zaehlung(daten.module)
    zeilen = [f"Rechtsprechung (Quelle: Lean-Dateien): {q['module']} Module mit Abschnitt, {q['eintraege']} Listenpunkte; "
              f"umstellbar: {q['eintraege_umgestellt']} Listenpunkte in {q['module_umgestellt']} Modulen "
              f"({q['rechtssaetze']} Rechtssätze, {sum(len(g.eintraege) for g in daten.gesetze)} verschiedene in {len(daten.gesetze)} Gesetzen), "
              f"bleiben Liste: {q['eintraege_unveraendert']} Listenpunkte."]
    zeilen.append("Liste bleibt, nach Grund: " + "; ".join(f"{k}: {v}" for k, v in q["gruende"].most_common()) + ".")
    zeilen.append(f"Davon VwGH/VfGH ohne Rechtssatznummer (Kennung aus der ECLI): {q['eintraege_gerichtshof']} Rechtssätze in Tabellen.")
    if z is not None:
        zeilen.append(f"API-Dokumentation: {z.get('module_umgestellt', 0)} Module mit Tabelle ({z.get('punkte_umgestellt', 0)} Listenpunkte umgestellt, "
                      f"{z.get('rechtssaetze_in_tabellen', 0)} Rechtssätze in Tabellen), {z.get('module_unveraendert', 0)} Module unverändert "
                      f"({z.get('punkte_unveraendert', 0)} Listenpunkte bleiben Liste).")
        gruende = Counter(g for n, g in z["nicht"].items() if g != "keine umstellbaren Rechtssätze")
        if gruende:
            zeilen.append("Nicht umgestellt trotz Rechtssätzen: " + ", ".join(f"{k}: {v}" for k, v in gruende.most_common()))
    return "\n".join(zeilen)


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--statistik", action="store_true")
    p.add_argument("--zeige", type=Path, help="Tabelle der Datei als Text")
    a = p.parse_args(argv)
    daten = lade()
    if a.zeige:
        for m in daten.module:
            if m.datei == a.zeige.as_posix() or m.name.endswith(a.zeige.stem):
                for gruppe in m.saetze:
                    for s in gruppe or []:
                        print(f"{hauptstelle(s.stelle) if s.stelle else '—':10} {s.nr:12} {s.gericht or '—':10} {jahre_anzeige(s.jahre):10} {s.modell or '-':5} {s.kurz}")
        return 0
    print(zaehlung_text(daten))
    q = zaehlung(daten.module)
    print(f"davon VwGH/VfGH ohne Rechtssatznummer (Kennung aus der ECLI): {q['eintraege_gerichtshof']} Rechtssätze")
    print("Listenpunkte, die Liste bleiben, nach Grund:")
    for k, v in q["gruende"].most_common():
        print(f"  {v:5} {k}")
    for g in sorted(daten.gesetze, key=lambda g: -len(g.eintraege))[:12]:
        print(f"  {g.kurz:10} {len(g.eintraege):5} Rechtssätze, {len(g.seiten)} Seite(n)")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
