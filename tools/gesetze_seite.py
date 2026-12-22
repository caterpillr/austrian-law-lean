#!/usr/bin/env python3
"""Erzeugt die Seiten „Gesetze“ beim Bau der Webseite (Konzept: konzepte/abdeckung-grosse-gesetze.md, Abschnitt 1).

Quellen (alles offline, nur Standardbibliothek):

* `site/gesetze/liste.json` und `site/gesetze/land/liste.json`: die Gesetze mit Detailseite, das sind die Bundes- und Landesgesetze der
  Tabellen (Kürzel, Gesetzesnummer, Titel; bei Landesrecht auch das Land, Schlüssel (Land, Gesetzesnummer)),
* `site/gesetze/<kürzel>.json`: Liste aller geltenden Dokumente mit Überschrift und Gliederung
  (`tools/gesetze_gliederung.py abholen`),
* `stand.json`: welche Bestimmungen das Modell erfasst, mit Hash und Lean-Modulen,
* `site/umfang.json`: Zahl der geltenden Dokumente aller Gesetze im RIS (für die Tabelle aller Gesetze),
* die Lean-Module unter `AustrianLawLean/`: ihre Tags `@key` und `@nicht-modelliert` (`tools/stellen.py`).

Erzeugt werden: die Tabelle für `site/gesetze.md`, je Gesetz mit Detailseite eine Seite
`gesetze/<kürzel>.html` (Gliederung mit schmalen Anteilsbalken) und je Einheit der Gliederung (Teil, Hauptstück, Abschnitt;
große Einheiten werden weiter geteilt) eine Seite `gesetze/<kürzel>/<name>.html` mit der Tabelle aller Paragraphen,
dazu der Einstieg auf `gesetze.html` (Sachgebiete mit Zahlen und Balken, Gruppen kleiner Gesetze). Jede andere Seite bleibt unter 60 KB (Grenze nach AGENTS.md 3b: 100 KB).

Status eines Paragraphen (nur so viel, wie sich maschinell sauber feststellen lässt; `status_von`):

* **erfasst** (grüner Punkt): steht in `stand/` mit Hash, und mindestens ein Lean-Modul zitiert ihn (`dateien`), und nicht alle seine
  Stellen sind `@nicht-modelliert`. Trägt er mindestens ein `@key` (eine Stelle ist einer Definition oder einem Satz zugeordnet), steht in
  der Zelle „erfasst, formalisiert“ und im `title` „mindestens eine Stelle formalisiert“. Die Tags sind freiwillig (`tools/stellen.py`): Ihr
  Fehlen heißt nicht „unklar“, der Paragraph ist dann erfasst, ohne dass die Seite „formalisiert“ behauptet,
* **erfasst, nicht formalisiert** (grün umrandeter Punkt): ohne `@key`, aber mit `@nicht-modelliert` (nur zitiert, Normgeschichte, bewusst
  nicht), außer Kraft (`ausser_kraft`) oder `ohne_normtext` (Titel, Eingang, Vermerk statt Normtext),
* **unklar** (grauer Punkt): von Modulen genannt, aber ohne Hash des Normtexts in `stand/` (der Hash des leeren Textes gilt als kein Hash);
  ist dort eine künftige Fassung unter `bekannt` oder `gilt_ab` vermerkt, steht das im `title` („künftige Fassung angekündigt“),
* **nicht erfasst** (kein Punkt): sonst.

**Erfasst** zählt (`erfasst_ist`): ein Hash des Normtexts und mindestens ein Lean-Modul, oder `ohne_normtext` (Titel, Eingang oder Vermerk
statt Normtext) und mindestens ein Lean-Modul. Der grün umrandete Punkt heißt also „erfasst“. Eine aufgehobene Bestimmung (`ausser_kraft`) steht
nicht in der geltenden Fassung des RIS und zählt dort nicht in „y“ (sie steht in der Tabelle „Im Modell, aber nicht in der geltenden Fassung“);
sie behält den umrandeten Punkt, auch wenn sie ausnahmsweise als Zeile der Gliederung ohne Hash dasteht und dann nicht mitzählt.
Was die Daten nicht hergeben, bleibt grau.
"""
from __future__ import annotations

import hashlib
import html
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gesetze_gliederung as gg  # noqa: E402
import gesetzesgruppen  # noqa: E402
import saetze  # noqa: E402
import stellen  # noqa: E402
from umfang_karte import farbe  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
SEITEN_GRENZE = 46000   # Byte je Seite für Tabellenzeilen (die Seite selbst bleibt so unter 60 KB, Grenze nach AGENTS.md 3b: 100 KB)
TEILEN_AB = 22000       # eine Einheit mit Untereinheiten wird schon darüber geteilt (je Hauptstück oder Abschnitt eine Seite)
KOPF_MAX = 8            # so viele Zeilen vor der ersten Untereinheit hängen an der ersten Seite
GANZ_MAX = 60           # Ein Gesetz mit höchstens so vielen Bestimmungen (und Tabellenzeilen unter SEITEN_GRENZE) hat keine Unterseiten: die Tabelle steht auf seiner Seite
RIS_GESETZ = "https://www.ris.bka.gv.at/GeltendeFassung.wxe?Abfrage={kreis}&Gesetzesnummer={nr}"
LAND_KREIS = {"Burgenland": "LrBgld", "Kärnten": "LrK", "Niederösterreich": "LrNO", "Oberösterreich": "LrOO",
              "Salzburg": "LrSbg", "Steiermark": "LrStmk", "Tirol": "LrT", "Vorarlberg": "LrVbg", "Wien": "LrW"}
# Art des Moduls aus seinem Pfad (nur für die Anzeige „dazu gibt es …“)
MODUL_ART = (("Faelle/", "Fall", "Fälle"), ("Praxisfaelle/", "Praxisfall", "Praxisfälle"),
             ("Fragen/", "Frage", "Fragen"), ("Fragen.lean", "Frage", "Fragen"),
             ("Pruefungen/", "Prüfung", "Prüfungen"), ("Befunde/", "Befund", "Befunde"))
# Rang eines Gliederungsworts (kleiner = höher in der Gliederung)
SAMMEL = ("artikel", "anhang", "anlage")
RANG = (("buch", 1), ("teil", 1), ("theil", 1), ("abtheilung", 2), ("hauptstück", 3), ("hauptstueck", 3),
        ("unterabschnitt", 5), ("abschnitt", 4), ("titel", 5), ("kapitel", 4))
PUNKT_RANG = 6   # „I. Begriffe“, „a) Allgemeines“: Gliederungspunkt unterhalb der Abschnitte
PUNKT = re.compile(r"^(?:[IVXLC]+\.|\d+\.|[a-z]\))\s")
# „Artikel I“ als Überschrift (Typ `art` im RIS) beginnt die Artikel eines Änderungsgesetzes (AlVG: Art. I vor dem 1. Abschnitt); jede andere
# Überschrift dieses Typs und jede Anmerkung „(Anm.: …)“ gehört nicht zur Gliederung
ARTIKEL = re.compile(r"^Artikel\s+[IVXLC\d]+[a-z]?\.?$")


def e(s: object) -> str:
    return html.escape(str(s), quote=True)


def zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def prozent(x: int, y: int) -> str:
    """Anteil in Prozent: ganze Zahl ab 10 %, sonst eine Stelle mit Komma. „100 %“ steht nur bei x = y; fehlt etwas, zeigt die Zahl höchstens
    „99,9 %“ (abgerundet, nie aufgerundet). Dasselbe tut `prozent` in `web/src/lib/zahlen.ts`."""
    if y <= 0 or x <= 0:
        return "0 %"
    p = 100 * x / y
    if x < y and round(p) >= 100:
        return f"{min(int(p * 10) / 10, 99.9):.1f}".replace(".", ",") + " %"
    if p >= 10 or abs(p - round(p)) < 0.05:
        return f"{round(p)} %"
    return f"{p:.1f}".replace(".", ",") + " %"


def slug(text: str) -> str:
    t = text.strip().lower()
    for alt, neu in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(alt, neu)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


def ris_url(nor: str) -> str:
    """Wie `ris_url` in `site/build.py`: der Text des Dokuments im RIS (Bundes- oder Landesrecht)."""
    art = "Bundesnormen" if nor.startswith("NOR") else "Landesnormen"
    return f"https://www.ris.bka.gv.at/Dokumente/{art}/{nor}/{nor}.html"


def balken(x: int, y: int) -> str:
    breite = 100 * x / y if y else 0
    f = farbe(x / y) if y and x else "#ccc"
    stil = f"width:{breite:.1f}%;background:{f}"
    return f'<span class="balken"><i style="{stil}"></i></span>'


def fortschritt(x: int, y: int) -> str:
    """Schmaler Fortschrittsbalken einer Gliederungszeile (Stil in `site/style.css`, `progress.fb`); die Zahlen stehen daneben
    als Text, darum für Screenreader versteckt."""
    return f'<progress class="fb" value="{x}" max="{max(y, 1)}" aria-hidden="true">{prozent(x, y)}</progress>'


def gl_zeile(tiefe: int, name: str, x: int, y: int) -> str:
    """Zeile der Gliederung: links der Name (mit Link), rechts Zahl, Prozent und der schmale Balken. `name` ist HTML."""
    return (f'<div class="gl" style="--t:{tiefe}"><span class="gn">{name}</span>'
            f'<span class="gw">{zahl(x)} von {zahl(y)} · {prozent(x, y)}</span>{fortschritt(x, y)}</div>')


def zaehlung(x: int, y: int, was: str = "Paragraphen") -> str:
    return f"{zahl(x)} von {zahl(y)} {was} erfasst ({prozent(x, y)})"


# --- Zuordnung: Dokumente des RIS und stand.json ---------------------------------------------------


# SHA-256 des leeren Textes: so ein Hash heißt, dass beim Lesen nichts da war; er gilt nicht als Hash des Normtexts
LEERER_HASH = "sha256:" + hashlib.sha256(b"").hexdigest()


def hat_hash(n: dict) -> bool:
    """Ein Hash des Normtexts steht in `stand/` (der Hash des leeren Textes zählt nicht)."""
    h = n.get("hash")
    return bool(h) and h != LEERER_HASH


def erfasst_ist(n: dict) -> bool:
    """Erfasst: mindestens ein Lean-Modul zitiert die Bestimmung (`dateien`), und `stand/` führt entweder einen Hash ihres Normtexts oder
    den Vermerk `ohne_normtext` (Titel, Eingang oder Vermerk statt Normtext). Aufgehobene Bestimmungen ohne Hash zählen nicht."""
    return bool(n.get("dateien")) and (hat_hash(n) or bool(n.get("ohne_normtext")))


# Zustände der Punkte in der Spalte „Status“ (`status_von`). `STATUS_KURZ` ist der versteckte Text der Zelle (Screenreader, Suche,
# Sortieren und Filtern in `web/src/scripts/tabelle.ts`), `STATUS_TITEL` der `title` (nur wo er mehr sagt als der Punkt)
STATUS_KURZ = {"formal": "erfasst, formalisiert", "ja": "erfasst", "nf": "erfasst, nicht formalisiert", "unklar": "unklar", "kuenftig": "unklar",
               "nein": "nicht erfasst"}
STATUS_TITEL = {"formal": "mindestens eine Stelle formalisiert", "ja": "",
                "nf": "erfasst, nicht formalisiert (nur zitiert, überholt oder bewusst nicht modelliert)",
                "unklar": "unklar: kein Hash des Normtexts gespeichert",
                "kuenftig": "unklar: künftige Fassung angekündigt, kein Hash der geltenden Fassung", "nein": ""}
# Klasse des Punkts (Farbe in `site/style.css`)
STATUS_KLASSE = {"formal": "ja", "ja": "ja", "nf": "nf", "unklar": "unklar", "kuenftig": "unklar", "nein": ""}
_STELLEN: dict[str, dict[tuple[str, str, str | None], list[int]]] = {}


def stellen_index(root: Path = ROOT) -> dict[tuple[str, str, str | None], list[int]]:
    """Tags der Module (`tools/stellen.py`): (Gesetzesnummer, Kennung wie `p466b`, Dokumentnummer oder None) -> [Zahl der
    `@key`, Zahl der `@nicht-modelliert`]. Ein Schlüssel zählt für seinen Paragraphen, gleich auf welcher Stufe er steht."""
    k = str(root.resolve())
    if k not in _STELLEN:
        idx: dict[tuple[str, str, str | None], list[int]] = {}
        for datei in sorted((root / "AustrianLawLean").rglob("*.lean")):
            tags, _ = stellen.tags_lesen(datei)
            for t in tags:
                gnr, pid = t.schluessel.split("/")[:2]
                basis, nor = saetze.pid_teile(pid)
                idx.setdefault((gnr, basis, nor), [0, 0])[0 if t.art == "key" else 1] += 1
        _STELLEN[k] = idx
    return _STELLEN[k]


def stellen_index_von(dateien: set[str], root: Path = ROOT) -> dict[tuple[str, str, str | None], list[int]]:
    """Wie `stellen_index`, aber nur die Tags dieser Module. Für Landesgesetze: Ihre Gesetzesnummern kommen in mehreren Ländern (und
    im Bund) vor, ein Schlüssel ohne Dokumentnummer meint darum nur die Module, die diese Norm zitieren."""
    idx: dict[tuple[str, str, str | None], list[int]] = {}
    for datei in sorted(dateien):
        if not (root / datei).is_file():
            continue
        tags, _ = stellen.tags_lesen(root / datei)
        for t in tags:
            gnr, pid = t.schluessel.split("/")[:2]
            basis, nor = saetze.pid_teile(pid)
            idx.setdefault((gnr, basis, nor), [0, 0])[0 if t.art == "key" else 1] += 1
    return idx


def status_von(d: dict, norm: dict | None, gnr: str, index: dict[tuple[str, str, str | None], list[int]],
               nur_nor: bool = False) -> str:
    """Zustand eines Paragraphen (Schlüssel von `STATUS_KURZ`). Mit `nur_nor` zählen nur Schlüssel mit der eigenen Dokumentnummer
    (Bestimmung, die in der geltenden Fassung kein Dokument hat: die gleiche Nummer ohne `@NOR` meint die heutige Fassung)."""
    if norm is None or not norm.get("dateien"):
        return "nein"
    ende = norm.get("ausser_kraft") or norm.get("ohne_normtext")
    if not hat_hash(norm):
        if ende:
            return "nf"          # aufgehoben oder ohne Normtext (Vermerk): erfasst, aber nichts zu formalisieren
        return "kuenftig" if norm.get("bekannt") or norm.get("gilt_ab") else "unklar"   # von Modulen genannt, ohne Hash: offen
    basis = saetze.bez_pid(d["nr"])
    zaehler = [sum(v) for v in zip(*(index.get((gnr, basis, nor), [0, 0]) for nor in ((d["nor"],) if nur_nor else (None, d["nor"]))))]
    if zaehler[0]:
        return "formal"
    if zaehler[1] or ende:
        return "nf"
    return "ja"


def zuordnen(eintraege: list[dict], normen: list[dict]) -> tuple[dict[str, dict], list[dict]]:
    """Ordnet die Normen von `stand.json` den Dokumenten des RIS über die Dokumentnummer zu (`ris.py stand` hält sie
    aktuell). Ergebnis: (Dokumentnummer -> Norm, Normen ohne Dokument in der geltenden Fassung, etwa aufgehobene)."""
    nach_nor = {n["dokumentnummer"]: n for n in normen}
    nors = {d["nor"] for d in eintraege}
    return ({d["nor"]: nach_nor[d["nor"]] for d in eintraege if d["nor"] in nach_nor},
            [n for n in normen if n["dokumentnummer"] not in nors])


# --- Gliederung ------------------------------------------------------------------------------------


def rang_von(text: str) -> int | None:
    """Rang einer Gliederungsüberschrift („I. HAUPTSTÜCK“ -> 3, „1. Abschnitt: Behörden“ -> 4, „I. Begriffe“ -> 6), `None`,
    wenn sie keine Bezeichnung einer Einheit ist (dann ist sie ein Titel wie „Verbandsklage“). Das Wort („Teil“,
    „Hauptstück“, „Abschnitt“, …) steht unter den ersten zwei Wörtern, bei zusammengesetzten Zahlwörtern („Ein u.
    zwanzigstes Hauptstück“) bis zum vierten."""
    wörter = re.findall(r"[^\s:.,;]+", text.lower())[:4]
    for i, w in enumerate(wörter):
        if i >= 2 and not any(v in ("u", "und") for v in wörter[:i]):
            break
        for wort, rang in RANG:
            if w == wort:
                return rang
    return PUNKT_RANG if PUNKT.match(text.strip()) else None


class Knoten:
    def __init__(self, nr: int, rang: int, label: str, titel: str, eltern: "Knoten | None") -> None:
        self.nr, self.rang, self.label, self.titel, self.eltern = nr, rang, label, titel, eltern
        self.kinder: list[Knoten] = []
        self.zeilen: list[dict] = []   # Einträge, die direkt unter diesem Knoten stehen (vor dem ersten Kind)
        # nur an der Wurzel: Überschriften ohne Gliederungswort, die innerhalb einer offenen Einheit auf der obersten Ebene gelandet sind
        # (Paragraph, Text); meist ein Zwischentitel, den das RIS als `g1` führt (`gesetze_gliederung.warnungen`)
        self.verrutscht: list[tuple[str, str]] = []

    @property
    def name(self) -> str:
        titel = self.titel if len(self.titel) <= 90 else self.titel[:89].rstrip() + "…"
        teile = [t.rstrip(".") if t != titel or titel == self.titel else t for t in (self.label, titel) if t]
        return " · ".join(teile) if teile else "Kopf des Gesetzes"

    def alle(self) -> list[dict]:
        aus = list(self.zeilen)
        for k in self.kinder:
            aus += k.alle()
        return aus

    def pfad(self) -> list["Knoten"]:
        p, k = [], self
        while k is not None and k.eltern is not None:
            p.append(k)
            k = k.eltern
        return p[::-1]


def gliederung_bauen(eintraege: list[dict]) -> Knoten:
    """Baut den Baum der Gliederung aus den Überschriften der Dokumente (`g1`, `g2`, `g1min`, …).

    Eine Überschrift mit „Teil“, „Hauptstück“, „Abschnitt“ usw. beginnt eine Einheit dieses Rangs; sie schließt alle
    offenen Einheiten desselben oder niedrigeren Rangs. Eine Überschrift ohne solches Wort direkt danach ist der Titel
    dieser Einheit („I. HAUPTSTÜCK“ + „Verbandsklage“). Gibt es eine Überschrift ohne Bezeichnung zuerst, so beginnt
    sie selbst eine Einheit (ABGB: „Einleitung“). Anmerkungen (`typ="art"`, „(Anm.: aus BGBl. …)“) gehören nicht dazu."""
    wurzel = Knoten(0, 0, "", "", None)
    aktuell = wurzel
    sonder: Knoten | None = None   # Sammelknoten für Artikel und Anhänge (Übergangsbestimmungen, Anmerkungen des RIS)
    zaehler = 0
    for d in eintraege:
        letzter: Knoten | None = None
        for typ, text in d["g"]:
            if text.startswith("(Anm.") or (typ == "art" and not ARTIKEL.match(text)):
                continue
            rang = rang_von(text)
            erstes = (re.findall(r"[^\s:.,;]+", text.lower()) or [""])[0]
            if erstes in SAMMEL:
                if sonder is None:
                    zaehler += 1
                    sonder = Knoten(zaehler, 1, "Anhänge und Artikel", "", wurzel)
                    wurzel.kinder.append(sonder)
                aktuell, letzter = sonder, None
                continue
            if sonder is not None and aktuell is sonder:
                if rang is None:
                    continue          # Überschrift mitten in den Anhängen („Personenbezogene Bezeichnungen“)
                aktuell = wurzel      # eine echte Einheit nach den Anhängen
            if rang is None:
                if letzter is not None and typ != "gpunkt":   # weitere Zeile derselben Überschrift
                    if text.lower().rstrip(".") not in ("des", "bürgerlichen gesetzbuches"):  # Zeilen von „Dritter Theil des …“
                        letzter.titel = f"{letzter.titel} {text}".strip()
                    continue
                # allein am Anfang: Gliederungspunkt neben dem vorigen („Medizinische Behandlung“), sonst oberste Einheit; Typ `g1min`
                # („kleineres g1“, von Hand gesetzt, wo das RIS eine Zwischenüberschrift als `g1` führt) ist ein Gliederungspunkt
                # unterhalb der offenen Einheit (UGB § 115: „Geschäftsführung durch mehrere Gesellschafter;“ im Zweiten Titel)
                if aktuell.rang >= PUNKT_RANG:
                    rang = aktuell.rang
                elif typ in ("g1min", "gpunkt") and aktuell.eltern is not None:
                    rang = PUNKT_RANG
                else:
                    rang = 1
                    if aktuell.eltern is not None:
                        wurzel.verrutscht.append((d["nr"], text))
                label, titel = text, ""
            else:
                label, _, titel = text.partition(": ")
            while aktuell.eltern is not None and aktuell.rang >= rang:
                aktuell = aktuell.eltern
            vorher = aktuell.kinder[-1] if aktuell.kinder else None
            if vorher is not None and vorher.rang == rang and vorher.label.lower().rstrip(".") == label.lower().rstrip(".") and rang < PUNKT_RANG:
                aktuell = letzter = vorher     # dieselbe Einheit noch einmal („Zweyter Theil.“ vor der zweiten Abtheilung)
                if titel:
                    letzter.titel = f"{letzter.titel} {titel}".strip()
                continue
            zaehler += 1
            k = Knoten(zaehler, rang, label, titel, aktuell)
            aktuell.kinder.append(k)
            aktuell = k
            letzter = k
        aktuell.zeilen.append(d)
        d["knoten"] = aktuell

    def leer_entfernen(k: Knoten) -> None:
        for kind in k.kinder:
            leer_entfernen(kind)
        k.kinder = [kind for kind in k.kinder if kind.alle()]

    leer_entfernen(wurzel)  # Einheiten, die nur eine Überschrift waren (etwa vor einem Artikel), entfallen
    return wurzel


# --- Zeilen und Seiten -------------------------------------------------------------------------------


# Seite je Art, wenn eine Datei keine eigene Seite hat (nur beim Bau ohne Ziele, etwa in Tests)
UEBERSICHT = {"Fall": "faelle.html", "Praxisfall": "praxisfaelle.html", "Frage": "fragen.html",
              "Prüfung": "pruefungen.html", "Befund": "befunde.html"}


def modul_zelle(module: dict) -> str:
    """Zelle „Lean-Module“ aus `module_daten`: Links auf die Module, darunter „Fälle: 1, 2 · Frage: 1“ (jede Zahl ein Link
    auf die Seite des Falls, der Frage usw.; der Titel steht in `title` und, für Screenreader, in `aria-label`: ihre Linkliste zeigt sonst
    nur „1“, „2“, „1“)."""
    links = ", ".join(f'<a href="{e(l["href"])}">{e(l["name"])}</a>' for l in module["links"])
    teile = []
    for w in module["weitere"]:
        zahlen = ", ".join(f'<a href="{e(x["href"])}" title="{e(x["titel"])}" aria-label="{e(x["titel"])}">{i}</a>'
                           for i, x in enumerate(w["eintraege"], 1))
        teile.append(f'{e(w["bez"])}: {zahlen}')
    dazu = '<small class="dazu">' + " · ".join(teile) + "</small>" if teile else ""
    return "<br>".join(x for x in (links, dazu) if x)


def lean_ziel(datei: str) -> str:
    """Wie `link` in `site/build.py`: eine Lean-Datei als Seite der API-Dokumentation (Pfad ab der Wurzel der Webseite)."""
    m = re.fullmatch(r"(AustrianLawLean(?:/[A-Za-z0-9_]+)*)\.lean", datei)
    return f"docs/{m.group(1)}.html" if m else f"https://github.com/haraldschilly/austrian-law-lean/blob/main/{datei}"


def module_daten(dateien: list[str], ziele: dict[str, dict] | None = None) -> dict:
    """Die Zelle „Lean-Module“ als Daten (auch für den Bau mit Astro): Links auf die Module und je Art (Fälle, Fragen,
    Prüfungen, Befunde) die Seiten, die den Paragraphen zitieren. `ziele` ordnet dem Pfad einer Lean-Datei Seite und Titel zu
    (`{"AustrianLawLean/Faelle/X.lean": {"href": "faelle/x.html", "titel": "Fall 1.2: …"}}`, die Seiten kennt `site/build.py`)."""
    ziele = ziele or {}
    links: list[dict] = []
    tags: dict[tuple[str, str], list[dict]] = {}
    for p in dateien:
        rest = p.removeprefix("AustrianLawLean/")
        for vor, einzahl, mehrzahl in MODUL_ART:
            if rest.startswith(vor):
                z = ziele.get(p) or {"href": UEBERSICHT[einzahl], "titel": rest.removesuffix(".lean").split("/")[-1]}
                tags.setdefault((einzahl, mehrzahl), []).append({"href": z["href"], "titel": z["titel"]})
                break
        else:
            links.append({"name": rest.removesuffix(".lean"), "href": lean_ziel(p)})
    weitere = []
    for (einzahl, mehrzahl), liste in tags.items():
        einzigartig = list({x["href"]: x for x in liste}.values())   # Fragen.lean und Fragen/*.lean können auf eine Seite zeigen
        weitere.append({"bez": einzahl if len(einzigartig) == 1 else mehrzahl, "eintraege": einzigartig})
    return {"links": links, "weitere": weitere}


def status_der(norm: dict | None) -> str:
    """Zustand aus dem Eintrag von `gesetz_seiten` (dort steht er unter `status`); ohne Eintrag „nein“."""
    return norm.get("status", "nein") if norm is not None else "nein"


def punkt_html(status: str) -> str:
    """Zelle „Status“: den Punkt zeichnet `site/style.css` aus der Klasse; als Textalternative dient der versteckte Text (Screenreader,
    Suche im Text, Sortieren und Filtern), der `title` nennt, wo er mehr sagt, den Grund. Die Legende über der Tabelle erklärt die
    Zustände. Nicht erfasst: kein Punkt, nur der versteckte Text."""
    kurz = e(STATUS_KURZ[status])
    if status == "nein":
        return f'<td class="st"><span class="sr">{kurz}</span></td>'
    titel = f' title="{e(STATUS_TITEL[status])}"' if STATUS_TITEL[status] else ""
    return f'<td class="st {STATUS_KLASSE[status]}"{titel}><span class="sr">{kurz}</span></td>'


def legende_html() -> str:
    """Legende über den Tabellen der Paragraphen (die Punkte der Legende sind Schmuck, der Text steht daneben); was genau gezählt
    wird, steht in „Wie gezählt wird“ auf `gesetze.html` (dasselbe baut `web/src/components/StatusLegende.astro`)."""
    return ('<p class="legende"><b>Status:</b> '
            '<span class="punkt ja" aria-hidden="true"></span> erfasst · '
            '<span class="punkt nf" aria-hidden="true"></span> erfasst, nicht formalisiert · '
            '<span class="punkt unklar" aria-hidden="true"></span> unklar · '
            'kein Punkt: nicht erfasst. <a href="gesetze.html#wie-gezahlt-wird">Wie gezählt wird</a></p>')


def zeile_daten(d: dict, norm: dict | None) -> dict:
    """Wie `zeile_html`, als Daten (konzepte/astro-umstieg.md, U3)."""
    status = status_der(norm)
    return {"art": "zeile", "nr": d["nr"], "ris": ris_url(d["nor"]),
            "ueberschrift": d["u"] or ("Kopf des Gesetzes (Titel)" if d["typ"] == "Norm" else ""),
            "status": status, "module": norm["module"] if status != "nein" else None,
            "id": d["nor"] if norm is not None and norm.get("anker") else None,
            "hinweis": norm.get("hinweis") if norm is not None else None}


def zeile_html(d: dict, norm: dict | None) -> str:
    u = d["u"] or ("Kopf des Gesetzes (Titel)" if d["typ"] == "Norm" else "")
    status = status_der(norm)
    module = modul_zelle(norm["module"]) if status != "nein" else ""
    kennung = f' id="{d["nor"]}"' if norm is not None and norm.get("anker") else ""
    return (f'<tr{kennung}><td><a class="ris" href="{ris_url(d["nor"])}">{e(d["nr"])}</a></td><td>{e(u)}'
            f'{hinweis_html(norm.get("hinweis") if norm is not None else None)}</td>'
            f"{punkt_html(status)}<td>{module}</td></tr>")


def gruppenzeile(k: Knoten, kurz: str, anzahl: int, erfasst: int) -> str:
    # `data-tiefe`: Rang in der Gliederung, damit `web/src/scripts/tabelle.ts` beim Filtern leere Einheiten ausblendet
    return (f'<tr id="g{k.nr}" class="gruppe" data-tiefe="{len(k.pfad())}"><th colspan="4">{e(k.name)} '
            f'<span class="zahl">({zahl(erfasst)} von {zahl(anzahl)})</span></th></tr>')


class Seite:
    def __init__(self, knoten: Knoten, zeilen: list[dict], titel_zusatz: str = "") -> None:
        self.knoten, self.zeilen, self.titel_zusatz = knoten, zeilen, titel_zusatz
        self.rel_url = ""


def kosten(d: dict, stand_map: dict[str, dict]) -> int:
    return len(zeile_html(d, stand_map.get(d["nor"]))) + 40


def seiten_planen(wurzel: Knoten, stand_map: dict[str, dict]) -> list[Seite]:
    """Teilt die Einträge in Seiten: je Kind der Wurzel eine Seite; ist eine Einheit zu groß, wird sie nach ihren
    Untereinheiten geteilt, und ist eine Einheit ohne Untereinheiten zu groß, nach Zeilen (Teil 1, Teil 2, …)."""
    def summe(zs: list[dict]) -> int:
        return sum(kosten(d, stand_map) for d in zs)

    def teile(k: Knoten) -> list[Seite]:
        alle = k.alle()
        if summe(alle) <= (TEILEN_AB if k.kinder else SEITEN_GRENZE):
            return [Seite(k, alle)]
        if not k.kinder:
            return zeilenweise(k, alle)
        aus: list[Seite] = []
        if k.zeilen:
            aus += zeilenweise(k, k.zeilen, " (Vorspann)") if len(k.zeilen) > KOPF_MAX or True else []
        for kind in k.kinder:
            aus += teile(kind)
        return aus

    def zeilenweise(k: Knoten, zs: list[dict], zusatz: str = "") -> list[Seite]:
        gruppen: list[list[dict]] = [[]]
        gewicht = 0
        for d in zs:
            c = kosten(d, stand_map)
            if gewicht + c > SEITEN_GRENZE and gruppen[-1]:
                gruppen.append([])
                gewicht = 0
            gruppen[-1].append(d)
            gewicht += c
        if len(gruppen) == 1:
            return [Seite(k, gruppen[0], zusatz)]
        return [Seite(k, g, f"{zusatz} ({g[0]['nr']} bis {g[-1]['nr']})") for g in gruppen]

    seiten: list[Seite] = []
    if not wurzel.kinder:
        return zeilenweise(wurzel, wurzel.zeilen)
    kopf = wurzel.zeilen
    for i, kind in enumerate(wurzel.kinder):
        neu = teile(kind)
        if i == 0 and kopf:
            if len(kopf) <= KOPF_MAX and summe(kopf) + summe(neu[0].zeilen) <= SEITEN_GRENZE:
                neu[0].zeilen = kopf + neu[0].zeilen
            else:
                seiten += zeilenweise(wurzel, kopf)
        seiten += neu
    return seiten


def seitenname(s: Seite, belegt: set[str]) -> str:
    basis = slug(s.knoten.name + s.titel_zusatz)
    if len(basis) > 48:
        basis = basis[:48].rsplit("-", 1)[0]
    basis = basis or "kopf"
    name, i = basis, 2
    while name in belegt:
        name = f"{basis}-{i}"
        i += 1
    belegt.add(name)
    return name


def tabelle_reihen(s: Seite, stand_map: dict[str, dict]) -> list[tuple]:
    """Reihen der Tabelle einer Seite: ("gruppe", Knoten, Zahl, erfasst) vor jeder Untereinheit, sonst ("zeile", Eintrag)."""
    basis = len(s.knoten.pfad())
    reihen = []
    letzter: list[Knoten] = s.knoten.pfad()
    zaehl_cache: dict[int, tuple[int, int]] = {}

    def anteil(k: Knoten) -> tuple[int, int]:
        if k.nr not in zaehl_cache:
            zs = k.alle()
            zaehl_cache[k.nr] = (len(zs), sum(1 for d in zs if erfasst_ist_d(d, stand_map)))
        return zaehl_cache[k.nr]

    for d in s.zeilen:
        pfad = d["knoten"].pfad()
        if pfad != letzter:
            gemeinsam = 0
            while gemeinsam < min(len(pfad), len(letzter)) and pfad[gemeinsam] is letzter[gemeinsam]:
                gemeinsam += 1
            for k in pfad[max(gemeinsam, basis):]:
                n, x = anteil(k)
                reihen.append(("gruppe", k, n, x))
            letzter = pfad
        reihen.append(("zeile", d))
    return reihen


def tabelle_daten(s: Seite, stand_map: dict[str, dict]) -> list[dict]:
    return [{"art": "gruppe", "id": f"g{r[1].nr}", "tiefe": len(r[1].pfad()), "name": r[1].name, "n": r[2], "x": r[3]}
            if r[0] == "gruppe" else zeile_daten(r[1], stand_map.get(r[1]["nor"])) for r in tabelle_reihen(s, stand_map)]


def tabelle_html(s: Seite, stand_map: dict[str, dict]) -> str:
    """Tabelle einer Seite; vor jeder Untereinheit eine Zeile mit ihrem Namen und Anteil."""
    reihen = [gruppenzeile(r[1], "", r[2], r[3]) if r[0] == "gruppe" else zeile_html(r[1], stand_map.get(r[1]["nor"]))
              for r in tabelle_reihen(s, stand_map)]
    return (legende_html() + '<div class="table-wrap"><table class="gesetze sortierbar"><thead><tr><th data-filter="text">§ / Art.</th>'
            '<th data-filter="text">Überschrift</th><th data-filter="wahl">Status</th><th data-filter="text">Lean-Module</th>'
            "</tr></thead><tbody>" + "".join(reihen) + "</tbody></table></div>")


def erfasst_ist_d(d: dict, stand_map: dict[str, dict]) -> bool:
    n = stand_map.get(d["nor"])
    return n is not None and erfasst_ist(n)


def datum_de(iso: str) -> str:
    """„2013-01-31“ → „31. 1. 2013“."""
    j, m, t = iso.split("-")
    return f"{int(t)}. {int(m)}. {j}"


def nachfolger_zuordnen(normen: list[dict], zeilen: dict[str, dict]) -> dict[str, str]:
    """Dokumentnummer einer überholten Bestimmung → Dokumentnummer ihres Nachfolgers, **nur wo `stand/` es sicher sagt**:
    (1) die überholte Dokumentnummer hat einen eigenen Eintrag und steht unter `historisch` eines anderen Eintrags (dessen Dokument
    ist der Nachfolger), oder
    (2) die überholte Bestimmung hat `ausser_kraft` und nennt unter `bekannt` die Dokumentnummer einer Zeile der geltenden Fassung
    (Beispiel ABGB § 184: bis 31. 1. 2013 der Widerruf, heute die Pflegeeltern). Der Nachfolger muss eine Zeile der geltenden Fassung
    dieses Gesetzes sein (`zeilen`: Dokumentnummer → Eintrag der Gliederungsdatei). Alles andere bleibt ohne Link."""
    aus: dict[str, str] = {}
    eigene = {n["dokumentnummer"] for n in normen}   # nur Bestimmungen mit eigenem Eintrag: nur sie erscheinen in einer Tabelle
    for n in normen:
        for h in n.get("historisch", []):
            if h in eigene and n["dokumentnummer"] in zeilen and h != n["dokumentnummer"]:
                aus.setdefault(h, n["dokumentnummer"])
    for n in normen:
        if n.get("ausser_kraft") and n["dokumentnummer"] not in aus:
            ziel = [b for b in n.get("bekannt", []) if b in zeilen and b != n["dokumentnummer"]]
            if len(ziel) == 1:
                aus[n["dokumentnummer"]] = ziel[0]
    return aus


def hinweis_text(n: dict) -> str | None:
    """Was `stand/` über eine aufgehobene oder überholte Bestimmung sicher weiß: der Vermerk des RIS (Anführungszeichen im Feld `notiz`
    nach „RIS-Vermerk“) oder das Ende der Fassung (`ausser_kraft`, letzter Tag der Geltung)."""
    m = re.search(r"RIS-Vermerk „([^“]+)“", n.get("notiz", ""))
    if m:
        return f"RIS-Vermerk: {m.group(1)}"
    if n.get("ausser_kraft"):
        return f"Fassung gilt bis {datum_de(n['ausser_kraft'])}"
    return None


ABKUERZUNGEN = {"Abs", "Anm", "Art", "BGBl", "LGBl", "RGBl", "dRGBl", "StGBl", "bzw", "vgl", "lit", "Mio", "Ziff", "idF", "iVm", "sog"}   # kein Satzende


def notiz_kurz(n: dict, grenze: int = 140) -> str:
    """Notiz der Bestimmung für die Spalte „Hinweis“ der Tabelle „Im Modell, aber nicht in der geltenden Fassung“. Sagt `hinweis_text` schon,
    was sicher ist (Vermerk des RIS, Ende der Fassung), bleibt sie leer, damit nichts doppelt steht; sonst wird sie, wenn sie lang ist,
    an einer Satzgrenze gekürzt (nie mitten im Wort)."""
    if hinweis_text(n):
        return ""
    t = n.get("notiz", "").strip()
    if len(t) <= grenze:
        return t
    for m in reversed(list(re.finditer(r"(\w+)\. (?=[A-ZÄÖÜ])", t[:grenze + 1]))):
        if len(m.group(1)) >= 3 and m.group(1) not in ABKUERZUNGEN:
            return t[:m.end() - 1]
    return t[:grenze].rsplit(" ", 1)[0].rstrip(",;:") + " …"


def hinweis_daten(n: dict, nachfolger: str | None, zeilen: dict[str, dict], seite_der: dict[str, "Seite"]) -> dict | None:
    """Hinweis zu einer Zeile: Text (`hinweis_text`) und Link auf die Zeile des Nachfolgers (`href` mit Anker der Dokumentnummer)."""
    text = hinweis_text(n)
    ersetzt = None
    if nachfolger and nachfolger in seite_der:
        z = zeilen[nachfolger]
        ersetzt = {"href": f"{seite_der[nachfolger].rel_url}#{nachfolger}", "bez": z["nr"] + (f": {z['u']}" if z["u"] else "")}
    return {"text": text, "ersetzt": ersetzt} if (text or ersetzt) else None


def hinweis_html(h: dict | None) -> str:
    if not h:
        return ""
    teile = [e(h["text"])] if h["text"] else []
    if h["ersetzt"]:
        teile.append(f'heute: <a href="{e(h["ersetzt"]["href"])}">{e(h["ersetzt"]["bez"])}</a>')
    return '<small class="vermerk">' + "; ".join(teile) + "</small>"


def status_ausserhalb(n: dict, gnr: str, index: dict) -> str:
    """Zustand einer Bestimmung, die in der geltenden Fassung kein Dokument hat (aufgehoben oder ersetzt), wie `status_von`."""
    return status_von({"nr": f'{n["art"]} {n["nummer"]}', "nor": n["dokumentnummer"]}, n, gnr, index, nur_nor=True)


def ergaenzen(stand_map: dict[str, dict], eintraege: list[dict], gnr: str, index: dict,
              ziele: dict[str, dict] | None, anker: set[str] = frozenset()) -> dict[str, dict]:
    """Kopien der Einträge von `stand/` mit `status` (`status_von`), `module` (`module_daten`) und `hinweis_text` für die Tabellen.
    Zeilen, auf die ein Hinweis verlinkt (`anker`), tragen ihre Dokumentnummer als `id`; fehlt ihr Eintrag in `stand/`, steht nur das
    für den Anker da."""
    aus = {}
    for d in eintraege:
        n = stand_map.get(d["nor"])
        if n is not None:
            status = status_von(d, n, gnr, index)
            aus[d["nor"]] = {**n, "status": status, "module": module_daten(n["dateien"], ziele),
                             "anker": d["nor"] in anker,
                             "hinweis": hinweis_daten(n, None, {}, {}) if status == "nf" else None}
        elif d["nor"] in anker:
            aus[d["nor"]] = {"status": "nein", "module": None, "anker": True, "hinweis": None}
    return aus


def gesetz_seitenname(kurz: str, land: str | None = None) -> str:
    """Name der Seite eines Gesetzes unter `gesetze/`: Kurzname klein, ASCII, Bindestriche („EStG 1988“ → „estg-1988“,
    „AÜG“ → „aueg“), bei Landesrecht mit dem Land davor („wien-wr-bo“); siehe `gesetze_gliederung.seitenname`."""
    return gg.seitenname(kurz) if land is None else gg.land_seitenname(land, kurz)


# --- Seite je Gesetz -----------------------------------------------------------------------------------


def gesetz_seiten(g: dict, stand: dict, daten: dict, index: dict | None = None,
                  ziele: dict[str, dict] | None = None) -> tuple[list[dict], dict]:
    """Erzeugt die Seiten eines Gesetzes (`g` mit `land`: Landesgesetz). Ergebnis: (Seiten als {rel_url, titel, md, tiefe}, Zahlen für die Tabelle).
    `index` sind die Tags der Module (`stellen_index`), `ziele` die Seiten der Fälle, Fragen usw. (`module_daten`)."""
    land = g.get("land")
    kurz, slg = g["kurz"], gesetz_seitenname(g["kurz"], land)
    ris_kreis = "Bundesnormen" if land is None else LAND_KREIS[land]
    eintraege = daten["eintraege"]
    # Landesgesetze nennen ihr Bundesland (Titel, Überschrift, Suche) und führen über die Brotkrume auf die Seite ihres Landesrechts
    name = kurz if land is None else f"{kurz} ({land})"
    oben = None if land is None else {"href": f"gesetze/sachgebiet/{landesrecht_id(land)}.html", "name": f"Landesrecht {land}"}
    krume = "" if oben is None else f' · <a href="{oben["href"]}">← {e(oben["name"])}</a>'
    normen = [n for n in stand["normen"] if n["gesetzesnummer"] == g["gesetzesnummer"] and (n.get("land") or None) == land]
    roh, ausserhalb = zuordnen(eintraege, normen)
    if land is not None:
        index = stellen_index_von({d for n in normen for d in n.get("dateien") or []})
    index = index if index is not None else stellen_index()
    zeilen_nor = {d["nor"]: d for d in eintraege}
    nachfolger = nachfolger_zuordnen(normen, zeilen_nor)
    stand_map = ergaenzen(roh, eintraege, g["gesetzesnummer"], index, ziele, set(nachfolger.values()))
    wurzel = gliederung_bauen(eintraege)
    # Ein kleines Gesetz (höchstens GANZ_MAX Bestimmungen) braucht keine Gliederung und keine Unterseiten: Die Tabelle aller Bestimmungen, mit
    # einer Zeile je Abschnitt, steht gleich auf seiner Seite, solange sie unter der Seitengrenze bleibt (Zeilen mit vielen Modulen sind lang)
    ganz = len(eintraege) <= GANZ_MAX and sum(kosten(d, stand_map) for d in eintraege) <= SEITEN_GRENZE
    seiten = [Seite(wurzel, wurzel.alle())] if ganz else seiten_planen(wurzel, stand_map)
    belegt: set[str] = set()
    for s in seiten:
        s.rel_url = f"gesetze/{slg}.html" if ganz else f"gesetze/{slg}/{seitenname(s, belegt)}.html"
    seite_der: dict[str, Seite] = {}
    for sp in seiten:
        for d in sp.zeilen:
            seite_der.setdefault(d["nor"], sp)
    for nor, n in stand_map.items():   # Hinweise mit Link auf den Nachfolger (die Seiten stehen jetzt fest)
        if nor in roh and nor in nachfolger:
            n["hinweis"] = hinweis_daten(roh[nor], nachfolger[nor], zeilen_nor, seite_der)
    gesamt = len(eintraege)
    erfasst = sum(1 for d in eintraege if erfasst_ist_d(d, stand_map))
    out: list[dict] = []
    einheiten: list[dict] = []   # dieselben Seiten als Daten für Astro
    # Seiten mit den Tabellen (ein kleines Gesetz hat keine: seine Tabelle steht auf der Seite des Gesetzes)
    for s in ([] if ganz else seiten):
        n_s = len(s.zeilen)
        x_s = sum(1 for d in s.zeilen if erfasst_ist_d(d, stand_map))
        pfad = " › ".join(k.name for k in s.knoten.pfad()) or s.knoten.name
        titel = f"{name}: {pfad}{s.titel_zusatz}"
        md = (f'<p class="quelle"><a href="gesetze.html">← Gesetze</a>{krume} · <a href="gesetze/{slg}.html">← {e(kurz)}</a></p>\n\n'
              f"# {e(titel)}\n\n"
              f'<p class="gz">{balken(x_s, n_s)} {zaehlung(x_s, n_s)}. Fassung vom {e(daten["stand"])}; '
              f'<a href="gesetze/{slg}.html">Gliederung und Anteile</a>.</p>\n\n'
              + tabelle_html(s, stand_map) + "\n")
        out.append({"rel_url": s.rel_url, "titel": titel, "md": md, "tiefe": 2})
        einheiten.append({"pfad": s.rel_url, "titel": titel, "x": x_s, "n": n_s, "reihen": tabelle_daten(s, stand_map)})
    # Gliederungsseite: Seitenknoten und, soweit Platz ist, die Untereinheiten darin (Sprung zur Zeile in der Tabelle)
    seite_von: dict[int, list[Seite]] = {}
    for sp in seiten:
        seite_von.setdefault(sp.knoten.nr, []).append(sp)
    mit_seite_unten: dict[int, bool] = {}

    def hat_seite_unten(k: Knoten) -> bool:
        if k.nr not in mit_seite_unten:
            mit_seite_unten[k.nr] = any(x.nr in seite_von for x in _nachfahren(k))
        return mit_seite_unten[k.nr]

    def tiefe_unter_seite(k: Knoten) -> int | None:
        n, x = 0, k
        while x.eltern is not None and x.nr not in seite_von:
            x, n = x.eltern, n + 1
        return n if x.nr in seite_von and x.eltern is not None else None

    def ziel_von(k: Knoten) -> str:
        sp = seite_der[k.alle()[0]["nor"]]
        anker = f"#g{k.nr}" if sp.knoten is not k and sp.knoten in k.pfad() else ""   # Zeile im Inneren der Seite
        return sp.rel_url + anker

    def link_zu(k: Knoten) -> str:
        return e(ziel_von(k))

    # Der Kopf „§ 0“ vor der ersten Einheit steht auf deren erster Seite (`seiten_planen`); hat er keine eigene Seite, zählt die erste
    # Zeile der Gliederung ihn mit, damit die Zeilen der obersten Ebene zusammen die Zahl im Kopf der Seite ergeben
    kopf_in_erster = list(wurzel.zeilen) if not seite_von.get(0) and wurzel.kinder else []
    erste_einheit = wurzel.kinder[0] if kopf_in_erster else None

    def gliederung(maxtief: int) -> tuple[list[str], list[dict]]:
        zeilen: list[str] = []
        punkte: list[dict] = []   # dieselben Zeilen als Daten für Astro

        def zeigen(k: Knoten, tiefe: int) -> None:
            if k.eltern is not None:
                zs = k.alle() + (kopf_in_erster if k is erste_einheit else [])
                n_k, x_k = len(zs), sum(1 for d in zs if erfasst_ist_d(d, stand_map))
                ss = seite_von.get(k.nr, [])
                name = e(k.name)
                if n_k and len(ss) <= 1:
                    name = f'<a href="{link_zu(k)}">{name}</a>'
                zeilen.append(gl_zeile(tiefe - 1, name, x_k, n_k))
                punkte.append({"art": "gl", "tiefe": tiefe - 1, "name": k.name, "x": x_k, "n": n_k,
                               "href": ziel_von(k) if n_k and len(ss) <= 1 else None})
                if len(ss) > 1:
                    teile, teile_d = [], []
                    for sp in ss:
                        n_s = len(sp.zeilen)
                        x_s = sum(1 for d in sp.zeilen if erfasst_ist_d(d, stand_map))
                        bez = sp.titel_zusatz.strip(" ()") or "Seite"
                        teile.append(f'<a href="{e(sp.rel_url)}">{e(bez)}</a> '
                                     f'<span class="zahl">{zahl(x_s)} von {zahl(n_s)}</span>')
                        teile_d.append({"bez": bez, "href": sp.rel_url, "x": x_s, "n": n_s})
                    zeilen.append(f'<div class="gl-teile" style="--t:{tiefe - 1}">' + " · ".join(teile) + "</div>")
                    punkte.append({"art": "teile", "tiefe": tiefe - 1, "teile": teile_d})
            for kind in k.kinder:
                if not kind.alle():
                    continue
                if kind.nr in seite_von or hat_seite_unten(kind):
                    zeigen(kind, tiefe + 1)
                else:
                    u = tiefe_unter_seite(kind)
                    if u is not None and u <= maxtief:
                        zeigen(kind, tiefe + 1)

        zeigen(wurzel, 0)
        return zeilen, punkte

    zeilen, punkte = [], []
    for tiefe_max in (4, 3, 2, 1, 0):
        if ganz:
            break
        zeilen, punkte = gliederung(tiefe_max)
        if sum(len(z) for z in zeilen) <= 34000:
            break
    for sp in ([] if ganz else seite_von.get(0, [])):
        n_s = len(sp.zeilen)
        x_s = sum(1 for d in sp.zeilen if erfasst_ist_d(d, stand_map))
        zeilen.insert(0, gl_zeile(0, f'<a href="{e(sp.rel_url)}">Kopf des Gesetzes</a>', x_s, n_s))
        punkte.insert(0, {"art": "kopf", "href": sp.rel_url, "x": x_s, "n": n_s})
    aus_daten = [{"ris": ris_url(n["dokumentnummer"]), "bez": f'{n["art"]} {n["nummer"]}',
                  "status": status_ausserhalb(n, g["gesetzesnummer"], index), "hinweis": notiz_kurz(n),
                  "zusatz": hinweis_daten(n, nachfolger.get(n["dokumentnummer"]), zeilen_nor, seite_der),
                  "module": module_daten(n["dateien"], ziele)} for n in ausserhalb]
    md = [f'<p class="quelle"><a href="gesetze.html">← Gesetze</a>{krume}</p>\n',
          f"# {e(name)}: {e(g['titel'])}\n",
          f'<p class="gz">{balken(erfasst, gesamt)} <b>{zaehlung(erfasst, gesamt)}</b>. Fassung vom {e(daten["stand"])}. '
          f'Gesetz im RIS: <a class="ris" href="{RIS_GESETZ.format(kreis=ris_kreis, nr=g["gesetzesnummer"])}">'
          f'Gesetzesnummer {e(g["gesetzesnummer"])}</a>.</p>\n',
          "Gezählt wird jede geltende Bestimmung (ein Dokument des RIS: Paragraph, Artikel, Anlage, auch der Kopf „§ 0“ mit dem "
          "Titel), wie auf der [Karte](karte.html). **Erfasst** heißt: Der Paragraph steht in `stand.json` mit Hash (eine Bestimmung "
          "ohne Normtext, etwa der Kopf „§ 0“, mit dem Vermerk dazu), und mindestens ein Lean-Modul zitiert ihn. Das sagt nichts über die Qualität; ob dazu eine Definition oder ein "
          "Satz steht, zeigt das verlinkte Modul. Die Überschriften und die Gliederung stammen aus dem RIS "
          "(`tools/gesetze_gliederung.py`).\n"]
    if ganz:
        md += ["## Bestimmungen\n", tabelle_html(seiten[0], stand_map) + "\n"]
    else:
        md += ["## Gliederung\n", "\n".join(zeilen) + "\n"]
    if ausserhalb:
        md.append("## Im Modell, aber nicht in der geltenden Fassung\n")
        md.append(f"Diese {len(ausserhalb)} Bestimmungen stehen in `stand.json`, haben aber in der geltenden Fassung vom "
                  f"{e(daten['stand'])} kein Gegenstück im RIS (aufgehoben oder durch eine andere Dokumentnummer ersetzt); "
                  "sie zählen oben nicht mit, auch wenn der Punkt „erfasst“ sagt (er zeigt nur, ob das Modell sie zitiert).\n")
        reihen = "".join(
            f'<tr><td><a class="ris" href="{a["ris"]}">{e(a["bez"])}</a></td>{punkt_html(a["status"])}'
            f'<td>{e(a["hinweis"])}{hinweis_html(a["zusatz"])}</td><td>{modul_zelle(a["module"])}</td></tr>' for a in aus_daten)
        md.append(legende_html() + '<div class="table-wrap"><table class="gesetze"><thead><tr><th>§ / Art.</th><th>Status</th>'
                  f"<th>Hinweis</th><th>Lean-Module</th></tr></thead><tbody>{reihen}</tbody></table></div>\n")
    out.insert(0, {"rel_url": f"gesetze/{slg}.html", "titel": f"{name}: {g['titel']}", "md": "\n".join(md), "tiefe": 1})
    # Dieselbe Seite und ihre Einheiten als Daten für den Bau mit Astro (web/src/pages/gesetze/, konzepte/astro-umstieg.md U3)
    daten_astro = {"id": slg, "pfad": f"gesetze/{slg}.html", "kurz": kurz, "titel": g["titel"],
                   "gesetzesnummer": g["gesetzesnummer"], "fassung": daten["stand"], **({} if oben is None else {"land": land, "oben": oben}), "x": erfasst, "n": gesamt,
                   "ris": RIS_GESETZ.format(kreis=ris_kreis, nr=g["gesetzesnummer"]), "gliederung": punkte,
                   "ausserhalb": aus_daten,
                   "einheiten": einheiten}
    if ganz:   # kleines Gesetz: statt der Gliederung die Tabelle aller Bestimmungen (Astro: `tabelle`)
        daten_astro["tabelle"] = tabelle_daten(seiten[0], stand_map)
    zahlen = {"kurz": kurz, "land": land, "gesetzesnummer": g["gesetzesnummer"], "titel": g["titel"], "gesamt": gesamt,
              "erfasst": erfasst, "ausserhalb": len(ausserhalb), "seiten": len(seiten),
              "stand_map": stand_map, "rel_url": f"gesetze/{slg}.html", "daten": daten_astro}
    return out, zahlen


def _nachfahren(k: Knoten) -> list[Knoten]:
    aus = [k]
    for x in k.kinder:
        aus += _nachfahren(x)
    return aus


# --- Übersicht: alle Gesetze im Modell und Sachgebiete (RIS-Index, Issue #1122) ---------------------------

# Sachgebiete (erste Ziffer des RIS-Index) und zweistellige Hauptgruppen der Bundesrechts-Systematik: Wortlaut aus dem
# „Index des Bundesrechts“ des RIS (`tools/ris_systematik.json`, dort mit URL und Abrufdatum). Nichts davon ist geraten;
# das RIS schreibt die Bezeichnungen in Großbuchstaben, die Anzeige setzt sie nur in die übliche Schreibung um (siehe
# `anzeige_name`; `verify/test_gesetze.py` prüft, dass dabei kein Wort geändert wird). Die Seitennamen (`id`) sind unsere.
# Landesrecht hat je Bundesland eine eigene Systematik und steht je Bundesland auf einer eigenen Seite („Landesrecht Wien“),
# Bundesnormen ohne 1x–9x-Index (auch neu angelegte, deren `indizes` noch fehlt) unter „Ohne Zuordnung“.
SYSTEMATIK: dict = json.loads((Path(__file__).resolve().parent / "ris_systematik.json").read_text(encoding="utf-8"))
SYSTEMATIK_QUELLE = SYSTEMATIK["quelle"]
SYSTEMATIK_ABRUF = SYSTEMATIK["abgerufen"]
SYSTEMATIK_DATEN = {"quelle": SYSTEMATIK_QUELLE,
                    "abgerufen": ". ".join(str(int(t)) for t in reversed(SYSTEMATIK_ABRUF.split("-")))}   # „16. 12. 2026“
_KLEIN = {"und", "oder", "gemäß", "für"}                             # Bindewörter und Verhältniswörter
_ADJEKTIV = {"allgemein", "allgemeine", "internationale", "soziale", "außerstreitiges", "sonstiges", "forstwirtschaftliche"}  # außer am Anfang klein
# Das RIS setzt in Großbuchstaben „SS“ für „ß“; die Anzeige schreibt die Wörter mit ß (SS = ß gilt nur hier, `.upper()` kehrt es um)
_ESZETT = {"strassenverkehrsrecht": "straßenverkehrsrecht", "strassenbau": "straßenbau", "aussenhandel": "außenhandel",
           "ausserstreitiges": "außerstreitiges"}
_ANZEIGE_AUSNAHME = {"17": "Vereinbarungen gemäß Art. 15a B-VG"}   # steht im RIS schon gemischt („15a“)
SACHGEBIET_IDS = (("1", "verfassung"), ("2", "justiz"), ("3", "finanzen"), ("4", "sicherheit"), ("5", "wirtschaft"),
                  ("6", "arbeit-soziales"), ("7", "bildung-kultur"), ("8", "gesundheit-umwelt"), ("9", "verkehr-bauen"))


def anzeige_name(code: str, amtlich: str) -> str:
    """RIS-Bezeichnung (Großbuchstaben) in die übliche Schreibung: Satzanfang groß, Hauptwörter groß, Bindewörter und
    Eigenschaftswörter nach dem Anfang klein („ZIVILPROZESS, AUSSERSTREITIGES VERFAHREN“ → „Zivilprozess, außerstreitiges Verfahren“)."""
    if code in _ANZEIGE_AUSNAHME:
        return _ANZEIGE_AUSNAHME[code]
    worte = []
    for i, w in enumerate(amtlich.split()):
        wort, satzzeichen = re.fullmatch(r"(.*?)([,;]*)", w).groups()   # „STRASSENBAU,“ → „straßenbau“ + „,“
        k = _ESZETT.get(wort.lower(), wort.lower())
        worte.append((k.capitalize() if i == 0 or not (k in _KLEIN or k in _ADJEKTIV) else k) + satzzeichen)
    return " ".join(worte)


SACHGEBIETE: tuple[tuple[str, str, str], ...] = tuple(
    (z, sid, anzeige_name(z, SYSTEMATIK["sachgebiete"][z])) for z, sid in SACHGEBIET_IDS)
SACHGEBIET_BY_ZIFFER = {z: (sid, name) for z, sid, name in SACHGEBIETE}
OHNE_ZUORDNUNG_ID = "ohne-zuordnung"
OHNE_ZUORDNUNG_NAME = "Ohne Zuordnung (Bundesnormen ohne Index)"
LANDESRECHT_PRAEFIX = "landesrecht-"   # eine Seite je Bundesland (`landesrecht-wien`), damit keine Seite zu groß wird (#1122)


def landesrecht_id(land: str) -> str:
    return LANDESRECHT_PRAEFIX + slug(land)
# Zweistellige Hauptgruppen („20“ → „Privatrecht allgemein“); ein unbekannter Code fällt auf „Gruppe XX“ zurück, nie auf Geratenes
GRUPPEN_NAMEN: dict[str, str] = {c: anzeige_name(c, n) for c, n in SYSTEMATIK["gruppen"].items() if n != "FREI"}   # „FREI“ = nicht vergeben


def gruppe_name(code: str) -> str:
    return GRUPPEN_NAMEN.get(code) or f"Gruppe {code}"


def sachgebiet_zuordnen(kreis: str, indizes: list[str] | None) -> tuple[str, str, str, str]:
    """Ordnet ein Gesetz einem Sachgebiet zu: `(sachgebiet_id, gruppe_code, gruppe_name, ris_index)`.

    Bundesrecht folgt amtlich der Bundesrechts-Systematik (`1x`–`9x`, zweistellige Gruppe als zweite Ebene).
    Landesrecht verwendet je Bundesland eine eigene Systematik und wird nicht geraten, sondern unter
    `ohne-zuordnung` nach Bundesland gruppiert.
    """
    liste_idx = [x.strip() for x in (indizes or []) if isinstance(x, str) and x.strip()]
    erster = liste_idx[0] if liste_idx else "ohne Index"
    if kreis == "Bund":
        for idx in liste_idx:
            m = re.match(r"^([1-9])(\d)(?:/\d{2})?\s+(.+)$", idx)
            if m:
                ziffer, zweit = m.group(1), m.group(2)
                sid, _ = SACHGEBIET_BY_ZIFFER[ziffer]
                gcode = ziffer + zweit
                return sid, gcode, gruppe_name(gcode), idx
    return OHNE_ZUORDNUNG_ID, kreis, kreis, erster


def systematik_satz() -> str:
    """Herkunft der Bezeichnungen (Markdown-Seiten; `web/src/pages/gesetze/` schreibt denselben Satz)."""
    return (f'Die Bezeichnungen der Sachgebiete und Gruppen stehen so im <a href="{e(SYSTEMATIK_QUELLE)}">Index des Bundesrechts</a> '
            f'des RIS (abgerufen am {SYSTEMATIK_DATEN["abgerufen"]}); jedes Gesetz steht dort, wo sein RIS-Index es einordnet.')


def alle_gesetze(stand: dict, umfang: dict, detail: dict[tuple[str, str], dict],
                 indizes_map: dict[tuple, list[str] | None] | None = None) -> tuple[list[dict], int]:
    """Alle Gesetze, aus denen `stand/` etwas führt, mit der Zahl der Dokumente im RIS (`site/umfang.json`).
    Ergebnis: (Zeilen, Zahl der Normen ohne Gesetz in der geltenden Fassung des RIS)."""
    im_ris = {(g["kreis"], g["gesetzesnummer"]): g for g in umfang["gesetze"]}
    nach_gesetz: dict[tuple[str, str], dict] = {}
    ausserhalb = 0
    for n in stand["normen"]:
        k = (n.get("land") or "Bund", n["gesetzesnummer"])
        if k not in im_ris:
            ausserhalb += 1
            continue
        z = nach_gesetz.setdefault(k, {"kurz": n["kurz"], "nors": set()})
        if erfasst_ist(n):
            z["nors"].add(n["dokumentnummer"])
    zeilen = []
    idx_map = indizes_map or {}
    for (kreis, nr), z in nach_gesetz.items():
        r = im_ris[(kreis, nr)]
        gesamt = r["dokumente"]
        x = min(len(z["nors"]), gesamt)
        d = detail.get((kreis, nr))
        if d:
            x, gesamt = d["erfasst"], d["gesamt"]
        land_key = None if kreis == "Bund" else kreis
        ris_indizes = idx_map.get((land_key, nr)) or []
        sg_id, grp_code, grp_name, ris_idx = sachgebiet_zuordnen(kreis, ris_indizes)
        zeilen.append({"kreis": kreis, "nr": nr, "kurz": z["kurz"], "titel": r["titel"], "gesamt": gesamt, "x": x,
                       "detail": d["rel_url"] if d else None,
                       "sachgebiet": sg_id, "gruppe_code": grp_code, "gruppe_name": grp_name, "index": ris_idx})
    zeilen.sort(key=lambda z: (-z["x"], -(z["x"] / z["gesamt"] if z["gesamt"] else 0), z["kurz"]))
    return zeilen, ausserhalb


def ris_gesetz(z: dict) -> str:
    """Das Gesetz im RIS (Bund oder Land), Zeile von `alle_gesetze`."""
    return RIS_GESETZ.format(kreis="Bundesnormen" if z["kreis"] == "Bund" else LAND_KREIS.get(z["kreis"], ""), nr=z["nr"])


def _zeile_daten(z: dict) -> dict:
    return {
        "kurz": z["kurz"],
        "titel": z["titel"][:90],
        "kreis": z["kreis"],
        "x": z["x"],
        "n": z["gesamt"],
        "href": z["detail"] or ris_gesetz(z),
        "ris": not z["detail"],
        "risHref": ris_gesetz(z),
        "index": z["index"],
    }


def sachgebiete_bauen(zeilen: list[dict]) -> tuple[list[dict], list[dict]]:
    """Gruppiert alle Gesetze in die neun Bundes-Sachgebiete (`1x`–`9x`) plus `ohne-zuordnung`.

    Landesrecht steht je Bundesland auf einer eigenen Seite `landesrecht-<land>`, Bundesnormen ohne 1x–9x-Index unter `ohne-zuordnung`.
    Ergebnis: `(seiten_md, sachgebiete_daten)` für Markdown-Tests und Astro (`.daten/sachgebiete/<id>.json`).
    """
    nach_sg: dict[str, list[dict]] = {}
    laender: set[str] = set()
    for z in zeilen:
        sid = z["sachgebiet"]
        if sid == OHNE_ZUORDNUNG_ID and z["kreis"] != "Bund":   # Landesrecht: eine Seite je Bundesland
            sid = landesrecht_id(z["kreis"])
            laender.add(z["kreis"])
        nach_sg.setdefault(sid, []).append(z)

    reihenfolge: list[tuple[str, str, str]] = [
        (sid, f"{z}x", name) for z, sid, name in SACHGEBIETE
    ] + [(landesrecht_id(land), "–", f"Landesrecht {land}") for land in sorted(laender)
         ] + [(OHNE_ZUORDNUNG_ID, "–", OHNE_ZUORDNUNG_NAME)]

    seiten_md: list[dict] = []
    daten_liste: list[dict] = []
    for sid, code, name in reihenfolge:
        sg_zeilen = nach_sg.get(sid, [])
        if not sg_zeilen:
            continue
        nach_grp: dict[tuple[str, str], list[dict]] = {}
        for z in sg_zeilen:
            nach_grp.setdefault((z["gruppe_code"], z["gruppe_name"]), []).append(z)
        grp_keys = sorted(nach_grp, key=lambda kv: kv[0])
        gruppen_daten = []
        abschnitte_md = []
        for gcode, gname in grp_keys:
            gz = nach_grp[(gcode, gname)]
            gx = sum(z["x"] for z in gz)
            gn = sum(z["gesamt"] for z in gz)
            ueberschrift = (f"{gcode} {gname}" if code.endswith("x")
                            else "Gesetze und Verordnungen" if gname in LAND_KREIS else "Bundesnormen ohne Index")
            gruppen_daten.append({
                "code": gcode,
                "name": gname,
                "titel": ueberschrift,
                "anzahl": len(gz),
                "x": gx,
                "n": gn,
                "zeilen": [_zeile_daten(z) for z in gz],
            })
            abschnitte_md.append(
                f"## {e(ueberschrift)}\n\n"
                f"{len(gz)} Gesetze, {zahl(gx)} von {zahl(gn)} Bestimmungen erfasst ({prozent(gx, gn)}).\n\n"
                + tabelle_rahmen([tabellenzeile(z) for z in gz], sortierbar=True)
            )
        sg_x = sum(z["x"] for z in sg_zeilen)
        sg_n = sum(z["gesamt"] for z in sg_zeilen)
        pfad = f"gesetze/sachgebiet/{sid}.html"
        daten_liste.append({
            "id": sid,
            "pfad": pfad,
            "code": code,
            "name": name,
            "anzahl": len(sg_zeilen),
            "x": sg_x,
            "n": sg_n,
            "systematik": SYSTEMATIK_DATEN,
            "gruppen": gruppen_daten,
        })
        seiten_md.append({
            "rel_url": pfad,
            "titel": f"Gesetze: {name}",
            "tiefe": 2,
            "md": (
                '<p class="quelle"><a href="gesetze.html">← Gesetze</a> · '
                '<a href="gesetze.html#sachgebiete">Alle Sachgebiete</a></p>\n\n'
                f"# {e(name)}\n\n"
                f"{len(sg_zeilen)} Gesetze, {zahl(sg_x)} von {zahl(sg_n)} Bestimmungen im Modell ({prozent(sg_x, sg_n)}). "
                f"{systematik_satz()}\n\n"
                + "\n\n".join(abschnitte_md) + "\n"
            ),
        })
    return seiten_md, daten_liste


def sachgebiete_uebersicht_html(sachgebiete_daten: list[dict]) -> str:
    """Übersichtstabelle der Sachgebiete für `gesetze.html` (Markdown-Fassung für Tests; Astro: `web/src/components/GesetzeUebersicht.astro`).
    Der Anteil steht als Zahl mit schmalem Fortschrittsbalken (Stil `progress.fb` wie in der Gliederung)."""
    reihen = []
    for sg in sachgebiete_daten:
        reihen.append(
            f'<tr><td><a href="{e(sg["pfad"])}">{e(sg["name"])}</a></td>'
            f'<td>{e(sg["code"])}</td>'
            f'<td class="zahl">{zahl(sg["anzahl"])}</td>'
            f'<td class="zahl">{zahl(sg["x"])} von {zahl(sg["n"])}</td>'
            f'<td class="zahl anteil-fb">{prozent(sg["x"], sg["n"])} {fortschritt(sg["x"], sg["n"])}</td></tr>'
        )
    return ('<div class="table-wrap"><table class="gesetze"><thead><tr>'
            '<th>Sachgebiet</th><th>Index</th><th>Gesetze</th><th>Im Modell</th><th>Anteil</th>'
            '</tr></thead><tbody>' + "".join(reihen) + "</tbody></table></div>")


def tabellenzeile(z: dict) -> str:
    """Eine Zeile der Tabelle aller Gesetze; den Balken neben dem Anteil zeichnet `site/style.css` aus `--a` und `--f`."""
    anteil = z["x"] / z["gesamt"] if z["gesamt"] else 0
    stil = f' style="--a:{100 * anteil:.1f}%;--f:{farbe(anteil)}"' if anteil else ""
    # Erste Spalte: das Kürzel führt auf die eigene Seite des Gesetzes, wo es eine gibt, sonst steht es ohne Link (nie ins RIS).
    # Zweite Spalte: der Titel führt zum Gesetz im RIS.
    name = f'<a href="{e(z["detail"])}">{e(z["kurz"])}</a>' if z["detail"] else e(z["kurz"])
    titel = f'<a class="ris" href="{ris_gesetz(z)}">{e(z["titel"][:90])}</a>'
    # `data-wert`: wonach `web/src/scripts/tabelle.ts` die Zahlenspalten ordnet und filtert (Anteil in Prozent)
    return (f"<tr><td>{name}</td><td>{titel}</td><td>{e(z['kreis'])}</td>"
            f'<td class="zahl" data-wert="{z["x"]}">{zahl(z["x"])} von {zahl(z["gesamt"])}</td>'
            f'<td class="zahl anteil" data-wert="{100 * anteil:.3f}"{stil}>{prozent(z["x"], z["gesamt"])}</td></tr>')


def tabelle_rahmen(reihen: list[str], sortierbar: bool = False) -> str:
    """Mit `sortierbar` ordnet ein Klick auf den Spaltenkopf um, ein Trichter daneben filtert (`web/src/scripts/tabelle.ts`).
    `data-art="zahl"` ordnet nach `data-wert`, zuerst absteigend; `data-filter` wählt die Art des Filters (Text,
    Auswahl der vorkommenden Werte, Zahl von–bis). Die Reihenfolge aus dem Bau (nach „Im Modell“) gilt als geordnet."""
    if not sortierbar:
        return ('<div class="table-wrap"><table class="gesetze"><thead><tr><th>Kürzel</th><th>Gesetz</th><th>Rechtskreis</th>'
                "<th>Im Modell</th><th>Anteil</th></tr></thead><tbody>" + "".join(reihen) + "</tbody></table></div>")
    return ('<div class="table-wrap"><table class="gesetze sortierbar"><thead><tr>'
            '<th data-filter="text">Kürzel</th><th data-filter="text">Gesetz</th><th data-filter="wahl">Rechtskreis</th>'
            '<th data-art="zahl" data-filter="zahl" data-einheit="Bestimmungen" aria-sort="descending">Im Modell</th>'
            '<th data-art="zahl" data-filter="zahl" data-einheit="%">Anteil</th>'
            "</tr></thead><tbody>" + "".join(reihen) + "</tbody></table></div>")


def gruppen_html(gruppen: list[dict]) -> str:
    """Absatz und Liste der Gruppen kleiner Gesetze auf `gesetze.html` (dasselbe baut `web/src/components/GesetzeUebersicht.astro`)."""
    punkte = "".join(f'<li><a href="{e(g["href"])}">{e(g["name"])}</a>: {zahl(g["n"])} {e(g["einheit"])}, '
                     f'{zahl(g["dokumente"])} Bestimmungen'
                     + (f', davon {zahl(g["modell_x"])} im Modell ({"formal erfasst" if g["formal"] else "Lean-Modul"})' if g["modell_n"] else "")
                     + '</li>' for g in gruppen)
    return ('<p>Gleichartige kleine Gesetze und Verordnungen stehen nicht einzeln in den Sachgebieten, sondern je Gruppe auf einer '
            'eigenen Seite (<a href="gesetze/gruppen.html">alle Gruppen</a>). Ist eine Gruppe <b>formal erfasst</b> (Schema und Instanzen in '
            'Lean), zählen die Bestimmungen, die ihre Instanzen nennen, als im Modell; hat ein Eintrag ein Lean-Modul, steht er auch im jeweiligen Sachgebiet:</p>'
            f'<ul class="gruppen-liste">{punkte}</ul>')


def uebersicht_md(zeilen: list[dict], ausserhalb: int, sachgebiete_daten: list[dict], gruppen: list[dict]) -> str:
    """Der Einstieg auf `gesetze.html`: Sachgebiete mit Zahlen und Fortschrittsbalken, darunter die Gruppen kleiner Gesetze (Markdown-Fassung
    für Tests; Astro: `web/src/components/GesetzeUebersicht.astro`)."""
    # Vorschriften, die nur eine formal erfasste Gruppe führt, zählen mit (Instanzen: tools/gruppen_erfasst.py); ihre Dokumente stehen in den
    # Summen, nicht in den Sachgebieten
    zusatz_n = sum(g["zusatz_n"] for g in gruppen)
    zusatz_satz = f" und {zahl(zusatz_n)} Vorschriften formal erfasster Gruppen" if zusatz_n else ""
    gx = sum(sg["x"] for sg in sachgebiete_daten) + sum(g["zusatz_x"] for g in gruppen)
    gn = sum(sg["n"] for sg in sachgebiete_daten) + sum(g["zusatz_dokumente"] for g in gruppen)
    return (f"{zahl(len(zeilen))} Gesetze{zusatz_satz} ({zahl(gx)} von {zahl(gn)} Bestimmungen erfasst, {prozent(gx, gn)}), nach den neun Sachgebieten der "
            "amtlichen RIS-Bundesrechts-Systematik geordnet (Landesrecht mit eigener Systematik steht je Bundesland auf einer eigenen Seite, "
            "„Landesrecht Wien“ usw.). "
            f"Nicht mitgezählt sind {ausserhalb} Bestimmungen aufgehobener oder nicht mehr geltender Vorschriften "
            "(wie auf der [Karte](karte.html)). " + systematik_satz() + "\n\n"
            + sachgebiete_uebersicht_html(sachgebiete_daten) + "\n\n" + gruppen_html(gruppen) + "\n")


def baue(root: Path = ROOT, ziele: dict[str, dict] | None = None) -> tuple[str, list[dict], dict]:
    """Ergebnis: (Einstieg für `gesetze.md`, weitere Seiten, Zahlen). Fehlt etwas, bricht `ValueError` ab. `ziele` ordnet dem Pfad
    einer Lean-Datei die Seite zu, auf der sie als Fall, Frage, Prüfung oder Befund steht (`module_daten`)."""
    verz = root / "site" / "gesetze"
    liste = gg.gesetze_liste(verz / "liste.json")
    import stand_daten
    stand = stand_daten.laden(root)
    umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))
    seiten: list[dict] = []
    detail: list[dict] = []
    index = stellen_index(root)
    normen_je: dict[tuple[str | None, str], list[dict]] = {}   # `gesetz_seiten` sucht sonst je Gesetz alle Normen durch
    for n in stand["normen"]:
        normen_je.setdefault((n.get("land") or None, n["gesetzesnummer"]), []).append(n)
    for g in liste + gg.land_liste(verz):
        land = g.get("land")
        fehler = gg.pruefe(g["kurz"], verz, root / "site" / "umfang.json", land)
        if fehler:
            raise ValueError("; ".join(fehler))
        s, z = gesetz_seiten(g, {"normen": normen_je.get((land, g["gesetzesnummer"]), [])}, gg.laden(g["kurz"], verz, land), index, ziele)
        seiten += s
        detail.append(z)
    zeilen, ausserhalb = alle_gesetze(stand, umfang, {(d["land"] or "Bund", d["gesetzesnummer"]): d for d in detail}, stand_daten.indizes(root))
    # Gruppen gleichartiger kleiner Gesetze (site/gesetzesgruppen.json): je Gruppe eine Zeile mit Link auf ihre Seite; ihre
    # Mitglieder ohne Lean-Modul stehen nicht mehr einzeln in der Liste (AGENTS.md 3b)
    gruppen, gruppiert = gesetzesgruppen.uebersicht(root)
    zeilen = [z for z in zeilen if (z["kreis"], z["nr"]) not in gruppiert]
    sg_seiten, sachgebiete_daten = sachgebiete_bauen(zeilen)
    # Einstieg auf gesetze.html (ersetzt die frühere Seite gesetze/alle.html): Sachgebiete, Details je Sachgebiet auf gesetze/sachgebiet/<id>.html (Issue #1122)
    seiten += sg_seiten
    einstieg = uebersicht_md(zeilen, ausserhalb, sachgebiete_daten, gruppen)
    alle_daten = {
        "ausserhalb": ausserhalb,
        "anzahl": len(zeilen),
        "gruppen": gruppen,
        "systematik": SYSTEMATIK_DATEN,
        "sachgebiete": [
            {"id": sg["id"], "pfad": sg["pfad"], "code": sg["code"], "name": sg["name"],
             "anzahl": sg["anzahl"], "x": sg["x"], "n": sg["n"]}
            for sg in sachgebiete_daten
        ],
    }
    zahlen = {"detail": detail, "alle": zeilen, "ausserhalb": ausserhalb, "alle_daten": alle_daten,
              "sachgebiete_daten": sachgebiete_daten}
    return einstieg, seiten, zahlen


if __name__ == "__main__":
    t, s, z = baue()
    print(f"{len(s)} Seiten, {len(z['alle'])} Gesetze")
    for x in z["detail"]:
        print(x["kurz"], x["erfasst"], x["gesamt"], x["ausserhalb"], x["seiten"])
