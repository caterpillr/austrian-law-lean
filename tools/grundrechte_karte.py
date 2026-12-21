#!/usr/bin/env python3
"""Karte „Grundrechte“: prüft `site/grundrechte.json` gegen die Dateien des Projekts und liefert die Daten der Seiten.

    python3 tools/grundrechte_karte.py --pruefen     # Prüfung; Ausgang 1 bei Fehlern
    python3 tools/grundrechte_karte.py --bericht     # Zählung und Lücken als Text

`site/grundrechte.json` ist die einzige gepflegte Tabelle: je Eintrag ein Artikel (oder eine Gruppe von Bestimmungen) mit
Stand der Modellierung, Modulen, Prüfschablone, Rang und den Lücken. Alles Weitere wird aus den Dateien abgeleitet:

* die Bestimmungen im Modell (`stand.json`, Dokumentnummern und die Dateien, die sie zitieren),
* Fragen, Fälle und Praxisfälle (Dateien, die laut `stand.json` den Artikel zitieren, oder in deren Text er mit dem
  Gesetzeskürzel steht),
* Einfachgesetze (Module, die ein Grundrechtsmodul importiert, die es importieren oder die den Artikel zitieren),
* die Zählung und die Lückenliste.

Geprüft wird (Fehler, sonst Ausgang 1): Jede genannte Datei existiert und ist in `AustrianLawLean.lean` importiert (sonst
gibt es keine API-Seite). Jeder Name einer Schablone ist in seinem Modul deklariert; mehrfach verwendete Schablonen
stehen mit ihren erlaubten Einträgen unter `geteilte_schablonen`, und jede nicht geteilte Schablone aus einem
Sammelmodul muss durch Namen, Docstring, Abschnittsüberschrift oder `schablone.belege` an den Artikel gebunden sein
(Issue #729, Mutation m6). Jede Norm gibt es in `stand.json`, und
jedes Modul eines Eintrags zitiert mindestens eine davon. Jede Aussage zu Rang, Lücke, „nur Wortlaut“ oder „nicht
modelliert“ nennt eine Datei und eine Textstelle (`beleg`), die dort steht; der Stand „modelliert“ verlangt eine Schablone.
Keine Datei in den Grundrechte-Verzeichnissen fehlt in der Tabelle (außer sie steht unter `kein_grundrecht`).

`site/build.py` ruft `seite_zaehlung`, `seite_schablonen` und `seite_kataloge` (Kartenliste und Hinweise) auf und setzt sie in
`site/grundrechte.md` ein (die Übersicht); Tabellen und Karten gehen dabei über `einschub` als Daten an Astro. Je Katalog
entsteht eine Unterseite `grundrechte/<id>.html` aus den Daten von `seite_katalog` (`web/src/pages/grundrechte/[katalog].astro`;
Seitengröße: `AGENTS.md` 3b, Wächter `verify/check_seitengroesse.sh`).
"""
from __future__ import annotations

import functools
import html
import json
import re
import sys
from collections import defaultdict
from pathlib import Path
from typing import Callable

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import stand_daten  # noqa: E402
LEAN = ROOT / "AustrianLawLean"
DATEI = ROOT / "site" / "grundrechte.json"

STANDS = ("modelliert", "nur_wortlaut", "nicht_modelliert", "ohne_geltung", "hinweis")
STAND_TEXT = {"modelliert": "modelliert", "nur_wortlaut": "nur Wortlaut", "nicht_modelliert": "nicht modelliert",
              "ohne_geltung": "ohne Geltung im RIS", "hinweis": "Hinweis"}
# Verzeichnisse, deren Module alle zu den Grundrechten gehören (sie erscheinen nicht unter „Einfachgesetze“)
GRUNDRECHT_VERZEICHNISSE = ("StGG", "EMRK", "BVG", "PersFrBVG", "StVStGermain", "StVWien")
KEIN_EINFACHGESETZ = GRUNDRECHT_VERZEICHNISSE + ("Grundlagen", "Fragen", "Faelle", "Praxisfaelle", "Pruefungen", "Befunde",
                                                  "Literatur")
SAMMLUNGEN = ("Fragen", "Faelle", "Praxisfaelle")


# --- Dateien lesen -------------------------------------------------------------------------------------------------

def norm(text: str) -> str:
    return " ".join(text.split())


_TEXTE: dict[str, str | None] = {}


def datei_text(datei: str) -> str | None:
    """Inhalt von `AustrianLawLean/<datei>` mit zusammengezogenen Leerzeichen; `None`, wenn es die Datei nicht gibt."""
    if datei not in _TEXTE:
        p = LEAN / datei
        _TEXTE[datei] = norm(p.read_text(encoding="utf-8")) if p.is_file() else None
    return _TEXTE[datei]


@functools.cache
def text_ohne_luecken(datei: str) -> str:
    """Wie `datei_text`, ohne die Abschnitte „Nicht modelliert“ und „Nicht nachgerechnet“: Was dort steht, ist ausdrücklich
    nicht gerechnet, eine Erwähnung des Artikels dort ist keine Verwendung (Beziehungen der Karte)."""
    t = (LEAN / datei).read_text(encoding="utf-8")
    t = re.sub(r"^#{2,3} Nicht (?:modelliert|nachgerechnet)\b.*?(?=^#{1,3} |\Z|^-/)", "", t, flags=re.M | re.S)
    return norm(t)


def lade() -> dict:
    return json.loads(DATEI.read_text(encoding="utf-8"))


def stand_laden() -> dict:
    return stand_daten.laden(ROOT)


def importe_der_bibliothek() -> set[str]:
    """Module, die `AustrianLawLean.lean` importiert, als Pfade (`StGG/Grundrechte.lean`)."""
    t = (ROOT / "AustrianLawLean.lean").read_text(encoding="utf-8")
    return {m.replace(".", "/") + ".lean" for m in re.findall(r"^import AustrianLawLean\.(\S+)$", t, re.M)}


@functools.cache
def importgraph() -> dict[str, set[str]]:
    """Datei → Dateien, die sie direkt importiert (nur Module der Bibliothek). Je Lauf einmal gelesen (die Seiten rufen es mehrfach);
    wer das Ergebnis erhält, ändert es nicht."""
    graph: dict[str, set[str]] = {}
    for p in sorted(LEAN.rglob("*.lean")):
        rel = p.relative_to(LEAN).as_posix()
        text = p.read_text(encoding="utf-8")
        graph[rel] = {m.replace(".", "/") + ".lean" for m in re.findall(r"^import AustrianLawLean\.(\S+)$", text, re.M)}
    return graph


def kopf_titel(datei: str) -> str:
    """Erste Überschrift (`# …`) im Dateikopf."""
    m = re.search(r"^# (.+)$", (LEAN / datei).read_text(encoding="utf-8"), re.M)
    return m.group(1).strip() if m else Path(datei).stem


# --- Normen und Beziehungen ----------------------------------------------------------------------------------------

def norm_eintraege(stand: dict, schluessel: list[str]) -> list[dict]:
    """Einträge von `stand.json` zu `[kurz, art, nummer]` oder `[kurz]` (alle Bestimmungen des Gesetzes)."""
    if len(schluessel) == 1:
        return [n for n in stand["normen"] if n["kurz"] == schluessel[0]]
    kurz, art, nr = schluessel
    return [n for n in stand["normen"] if n["kurz"] == kurz and n["art"] == art and n["nummer"] == nr]


# Wie ein Gesetz im Text steht (Kürzel und gebräuchliche Schreibweisen); nur für Gesetze mit Artikeln oder Paragraphen,
# bei denen eine Erwähnung im Text einen Bezug zum Eintrag zeigt.
ALIAS = {
    "StGG": r"(?:StGG|Staatsgrundgesetz)", "MRK": r"(?:EMRK|MRK)", "B-VG": r"B-VG", "PersFrBVG": r"(?:PersFrBVG|PersFrSchG)",
    "StV St. Germain": r"(?:St\.? ?Germain|Saint-Germain)", "StV Wien": r"(?:StV Wien|Staatsvertrag von Wien)",
    "BVG Kinderrechte": r"(?:BVG Kinderrechte|Kinderrechte-BVG|BVG über die Rechte von Kindern)",
    "DSG": r"DSG", "GRBG": r"GRBG", "VoGrG": r"(?:VoGrG|Volksgruppengesetz)", "HausrG": r"(?:HausrG|Hausrechtsgesetz)",
}
ZUSATZ = r"(?:\s*(?:Abs|Satz|Z|lit)\s*\w+)*"


def muster_fuer(schluessel: list[str]) -> re.Pattern[str] | None:
    """Wie der Artikel im Text von Fragen, Fällen und Praxisfällen steht (Gesetzeskürzel dabei), oder `None`."""
    if len(schluessel) != 3:
        return None
    kurz, art, n = schluessel
    n = re.escape(n)
    zeichen = r"Art\.?" if art == "Art" else r"§"
    ende = r"(?![0-9A-Za-z.])"
    m = re.fullmatch(r"MRK (\d+)\. ZP", kurz)
    if m and art == "Art":
        k = m.group(1)
        return re.compile(rf"Art\.?\s?{n}{ende}\s+(?:des\s+)?{k}\.\s*(?:ZP|Zusatzprotokoll)"
                          rf"|\b{k}\.\s*(?:ZP|Zusatzprotokoll)\s+(?:EMRK\s+)?Art\.?\s?{n}{ende}")
    alias = ALIAS.get(kurz)
    if not alias or art not in ("Art", "§"):
        return None
    filler = r"(?:\s+(?:des|der|dem|im|von))?(?:\s+(?:Staatsvertrag(?:es|s)?|StV|Konvention))?"
    return re.compile(rf"{zeichen}\s?{n}{ende}{ZUSATZ}{filler}\s+{alias}\b|\b{alias}\s+{zeichen}\s?{n}{ende}")


def vorfilter_fuer(schluessel: list[str]) -> str | None:
    """Teil des Musters von `muster_fuer`, der in jedem Treffer vorkommen muss (Gesetzeskürzel): Steht er nicht im Text, lohnt
    die Suche mit dem ganzen Muster nicht (nur eine Beschleunigung, das Ergebnis ist gleich)."""
    kurz, art, _ = schluessel
    m = re.fullmatch(r"MRK (\d+)\. ZP", kurz)
    if m and art == "Art":
        return r"(?:ZP|Zusatzprotokoll)"
    return ALIAS.get(kurz)


@functools.cache
def _vorfilter_trifft(vorfilter: str, datei: str, mit_luecken: bool) -> bool:
    t = (datei_text(datei) or "") if mit_luecken else text_ohne_luecken(datei)
    return re.search(vorfilter, t) is not None


@functools.cache
def sammlung_dateien() -> dict[str, list[str]]:
    return {s: sorted(f"{s}/{p.name}" for p in (LEAN / s).glob("*.lean")) for s in SAMMLUNGEN}


def beziehungen(eintrag: dict, stand: dict, sammlungen: dict[str, list[str]], graph: dict[str, set[str]],
                haeufigkeit: dict[str, int]) -> dict:
    """Leitet aus `stand.json`, dem Text der Sammlungen und den Importen ab, was zum Eintrag gehört.

    Fragen und Fälle: Dateien, die laut `stand.json` den Artikel zitieren, oder in deren Text er mit dem Gesetzeskürzel steht
    (ohne die Abschnitte „Nicht modelliert“ und „Nicht nachgerechnet“); bei Praxisfällen zählt der Text nur, wenn der
    Praxisfall ein Modul des Eintrags importiert.

    Einfachgesetze: Module, die ein Modul des Eintrags importiert, die es importieren oder die den Artikel laut `stand.json`
    zitieren. Teilen sich mehrere Einträge ein Modul (etwa `EMRK/Eingriff.lean`), zählt ein Import nur, wenn der Text der
    anderen Datei den Artikel mit Gesetzeskürzel nennt."""
    normen: list[dict] = []
    for s in eintrag["norm"]:
        normen += norm_eintraege(stand, s)
    zitierende = {d.removeprefix("AustrianLawLean/") for n in normen for d in n.get("dateien", [])}
    dokumente = sorted({n["dokumentnummer"] for n in normen if n.get("dokumentnummer")})
    muster = [(m, vorfilter_fuer(s)) for s in eintrag["norm"] if (m := muster_fuer(s))]
    out: dict = {"normen": normen, "dokumente": dokumente}
    for s in SAMMLUNGEN:
        treffer = set()
        for d in sammlungen[s]:
            if d in zitierende:
                treffer.add(d)
            elif any(_vorfilter_trifft(vf, d, False) and m.search(text_ohne_luecken(d)) for m, vf in muster):
                # Ein Praxisfall nennt oft Artikel aus dem Referat der Entscheidung oder dem Vorbringen; er rechnet nur, was
                # er importiert. Dort zählt ein Treffer im Text nur, wenn der Praxisfall ein Modul des Eintrags importiert.
                if s == "Praxisfaelle" and not (graph.get(d, set()) & set(eintrag["module"])):
                    continue
                treffer.add(d)
        out[s] = sorted(treffer)
    einfach: dict[str, dict[str, set[str]]] = defaultdict(lambda: defaultdict(set))

    def aufnehmen(datei: str, via: str, geteilt: bool) -> None:
        verz = datei.split("/")[0]
        if verz.endswith(".lean") or verz in KEIN_EINFACHGESETZ or datei in haeufigkeit:
            return
        if geteilt and datei not in zitierende and not any(_vorfilter_trifft(vf, datei, True) and m.search(datei_text(datei) or "") for m, vf in muster):
            return
        einfach[verz][datei].add(via)

    for m in eintrag["module"]:
        geteilt = haeufigkeit.get(m, 0) > 1
        for imp in graph.get(m, ()):
            aufnehmen(imp, f"vom Modul {kurzname(m)} importiert", geteilt)
        for d, imps in graph.items():
            if m in imps:
                aufnehmen(d, f"importiert das Modul {kurzname(m)}", geteilt)
    for d in zitierende:
        aufnehmen(d, "zitiert den Artikel (stand.json)", False)
    for verz in eintrag.get("verzeichnisse", []):
        for p in sorted((LEAN / verz).glob("*.lean")):
            einfach[verz][f"{verz}/{p.name}"].add("Verzeichnis des Einfachgesetzes")
    out["einfach"] = {k: sorted((d, "; ".join(sorted(v))) for d, v in dd.items()) for k, dd in sorted(einfach.items())}
    return out


def haeufigkeit_der_module(daten: dict) -> dict[str, int]:
    h: dict[str, int] = defaultdict(int)
    for _, e in alle_eintraege(daten):
        for m in set(e["module"]):
            h[m] += 1
    return dict(h)


# --- Prüfung -------------------------------------------------------------------------------------------------------

def alle_eintraege(daten: dict) -> list[tuple[dict, dict]]:
    return [(k, e) for k in daten["kataloge"] for e in k["eintraege"]]


def deklariert(datei: str, name: str) -> bool:
    text = (LEAN / datei).read_text(encoding="utf-8")
    letzter = name.split(".")[-1]
    return bool(re.search(rf"^\s*(?:private\s+|protected\s+|noncomputable\s+)*(?:def|theorem|lemma|structure|inductive|abbrev|opaque|"
                          rf"instance|class)\s+(?:[A-Za-z0-9_'.]+\.)?{re.escape(letzter)}\b", text, re.M))


def dekl_kontext(datei: str, name: str) -> tuple[str, str]:
    """Unmittelbar vorangehender `/-- … -/`-Docstring und umschließende `/-! ## … -/`-Überschrift einer Deklaration."""
    zeilen = (LEAN / datei).read_text(encoding="utf-8").splitlines()
    letzter = name.split(".")[-1]
    muster = re.compile(
        rf"^\s*(?:private\s+|protected\s+|noncomputable\s+)*(?:def|theorem|lemma|structure|inductive|abbrev|opaque|"
        rf"instance|class)\s+(?:[A-Za-z0-9_'.]+\.)?{re.escape(letzter)}\b"
    )
    abschnitt = ""
    for idx, zeile in enumerate(zeilen):
        ms = re.search(r"/-!\s*##\s*(.*?)-/", zeile)
        if ms:
            abschnitt = ms.group(1).strip()
        if muster.search(zeile):
            j = idx - 1
            while j >= 0 and (zeilen[j].strip() == "" or zeilen[j].strip().startswith("@[")):
                j -= 1
            doc = ""
            if j >= 0 and "-/" in zeilen[j]:
                ende = j
                while j >= 0 and "/--" not in zeilen[j]:
                    j -= 1
                if j >= 0:
                    doc = norm(" ".join(zeilen[j:ende + 1]))
            return doc, abschnitt
    return "", ""


def artikel_passt(eintrag: dict, name: str, text: str) -> bool:
    """Prüft, ob Deklarationsname oder Kontext (Docstring/Abschnitt/Beleg) den Artikel (bzw. Absatz/Ziffer) nennt."""
    heu = f"{name} {text}"
    art_str = eintrag.get("artikel", "")
    mz = re.search(r"\bZ\s+(\d+[a-z]?)\b", art_str)
    if mz:
        z = mz.group(1)
        return bool(re.search(rf"(?:\bZ\.?\s*{re.escape(z)}\b|\bz{re.escape(z)}\b)", heu, re.I))
    ma = re.search(r"\bAbs\s+(\d+[a-z]?)\b", art_str)
    if ma:
        a = ma.group(1)
        return bool(re.search(rf"(?:\bAbs\.?\s*{re.escape(a)}\b|\babs{re.escape(a)}\b)", heu, re.I))
    for n in eintrag.get("norm", []):
        if len(n) >= 3:
            art, nr = n[1], n[2]
            if art == "Art":
                if re.search(rf"(?:\bArt\.?\s*{re.escape(nr)}\b|\bart{re.escape(nr)}\b|\bArtikel\s*{re.escape(nr)}\b)", heu, re.I):
                    return True
            elif art == "§":
                if re.search(rf"(?:§\s*{re.escape(nr)}\b|Paragraph{re.escape(nr)}\b)", heu, re.I):
                    return True
            elif nr in heu:
                return True
    return False


def modul_von_name(name: str) -> tuple[str | None, str]:
    """`StGG.Grundrechte.art5` → (`StGG/Grundrechte.lean`, `art5`): das längste Präfix, das ein Modul ist."""
    teile = name.split(".")
    for i in range(len(teile) - 1, 0, -1):
        d = "/".join(teile[:i]) + ".lean"
        if (LEAN / d).is_file():
            return d, ".".join(teile[i:])
    return None, name


def beleg_pruefen(b: dict, wo: str, fehler: list[str]) -> None:
    """Ein Beleg: Datei und Textstelle (`datei`, `beleg`) oder RIS-Dokument (`ris`, `zitat`, `gelesen`)."""
    if "datei" in b:
        t = datei_text(b["datei"])
        if t is None:
            fehler.append(f"{wo}: Datei fehlt: {b['datei']}")
        elif norm(b["beleg"]) not in t:
            fehler.append(f"{wo}: Textstelle nicht in {b['datei']}: „{b['beleg'][:80]}“")
    elif "ris" in b:
        if not b.get("gelesen"):
            fehler.append(f"{wo}: RIS-Beleg ohne „gelesen“ (Datum, Werkzeug)")
    else:
        fehler.append(f"{wo}: Beleg ohne Datei und ohne RIS-Dokument")


def pruefen(daten: dict | None = None) -> tuple[list[str], list[str]]:
    """Gibt (Fehler, Hinweise) zurück."""
    daten = daten or lade()
    stand = stand_laden()
    fehler: list[str] = []
    hinweise: list[str] = []
    importiert = importe_der_bibliothek()
    dokumente = {n.get("dokumentnummer") for n in stand["normen"]}
    ids: set[str] = set()
    alle_module: set[str] = set()
    for _, e in alle_eintraege(daten):
        alle_module |= set(e["module"])
    haeufig = haeufigkeit_der_module(daten)
    geteilte = daten.get("geteilte_schablonen", {})
    schablonen_verwendung: dict[str, list[str]] = defaultdict(list)
    for k in daten["kataloge"]:
        if "rang" in k:
            beleg_pruefen(k["rang"], f"Katalog {k['id']} (Rang)", fehler)
            if "ris" in k["rang"] and k["rang"]["ris"] not in dokumente:
                fehler.append(f"Katalog {k['id']} (Rang): {k['rang']['ris']} fehlt in stand.json")
    for k, e in alle_eintraege(daten):
        wo = e["id"]
        if wo in ids:
            fehler.append(f"{wo}: doppelte id")
        ids.add(wo)
        if e["stand"] not in STANDS:
            fehler.append(f"{wo}: unbekannter Stand {e['stand']}")
        for d in e["module"]:
            if datei_text(d) is None:
                fehler.append(f"{wo}: Datei fehlt: {d}")
            elif d not in importiert:
                fehler.append(f"{wo}: {d} ist nicht in AustrianLawLean.lean importiert (keine API-Seite)")
        # Normen: gibt es in stand.json; jedes Modul zitiert mindestens eine davon
        zitierend: set[str] = set()
        for s in e["norm"] + e.get("norm_modul", []):
            ns = norm_eintraege(stand, s)
            if not ns:
                fehler.append(f"{wo}: Norm {s} fehlt in stand.json")
            zitierend |= {d.removeprefix("AustrianLawLean/") for n in ns for d in n.get("dateien", [])}
        if e.get("wie") and e["wie"] not in ids and e["wie"] not in {x["id"] for _, x in alle_eintraege(daten)}:
            fehler.append(f"{wo}: wie={e['wie']} gibt es nicht")
        if e["norm"]:
            for d in e["module"]:
                if d not in zitierend:
                    fehler.append(f"{wo}: {d} zitiert keine der Normen des Eintrags laut stand.json")
        elif e["stand"] not in ("ohne_geltung", "nicht_modelliert"):
            fehler.append(f"{wo}: Eintrag ohne Norm (nur „ohne Geltung“ und „nicht modelliert“ dürfen das)")
        # Schablone
        sch = e.get("schablone")
        if e["stand"] == "modelliert" and not (sch and sch["namen"]):
            fehler.append(f"{wo}: „modelliert“ verlangt eine Schablone mit Namen")
        if e["stand"] in ("nur_wortlaut", "nicht_modelliert", "ohne_geltung") and sch:
            fehler.append(f"{wo}: Stand {e['stand']} darf keine Schablone haben")
        if sch:
            if sch["art"] not in daten["schablonen"]:
                fehler.append(f"{wo}: unbekannte Schablonenart {sch['art']}")
            belege = sch.get("belege", {})
            for bname in belege:
                if bname not in sch["namen"]:
                    fehler.append(f"{wo}: schablone.belege nennt {bname}, steht aber nicht in schablone.namen")
            for name in sch["namen"]:
                d, rest = modul_von_name(name)
                if d is None:
                    fehler.append(f"{wo}: {name}: kein Modul im Namen")
                elif d not in e["module"]:
                    fehler.append(f"{wo}: {name}: Modul {d} steht nicht in den Modulen des Eintrags")
                elif not deklariert(d, rest):
                    fehler.append(f"{wo}: {name}: nicht in {d} deklariert")
                else:
                    schablonen_verwendung[name].append(wo)
                    if name in belege:
                        btext = belege[name]
                        t = datei_text(d)
                        if not isinstance(btext, str) or not btext.strip() or t is None or norm(btext) not in t:
                            fehler.append(f"{wo}: schablone.belege[{name}]: Textstelle nicht in {d}")
                        elif not artikel_passt(e, name, btext):
                            fehler.append(f"{wo}: schablone.belege[{name}]: Textstelle nennt Artikel {e['artikel']} nicht")
                    elif haeufig.get(d, 0) > 1 and name not in geteilte:
                        doc, abschnitt = dekl_kontext(d, rest)
                        if not artikel_passt(e, name, f"{abschnitt} {doc}"):
                            fehler.append(
                                f"{wo}: Schablone {name} aus Sammelmodul {d} nennt Artikel {e['artikel']} "
                                f"weder in Name/Docstring/Abschnitt noch in schablone.belege (Issue #729)"
                            )
        # Belege
        for feld in ("rang", "grund"):
            if feld in e and e[feld]:
                beleg_pruefen(e[feld], f"{wo} ({feld})", fehler)
                if feld == "rang" and "ris" in e[feld] and e[feld]["ris"] not in dokumente:
                    fehler.append(f"{wo} ({feld}): {e[feld]['ris']} fehlt in stand.json")
        for i, l in enumerate(e.get("luecken", [])):
            beleg_pruefen(l, f"{wo} (Lücke {i + 1})", fehler)
        if e["stand"] in ("nur_wortlaut", "nicht_modelliert", "ohne_geltung") and not e.get("grund"):
            fehler.append(f"{wo}: Stand {e['stand']} verlangt einen Grund mit Beleg")
        for v in e.get("verzeichnisse", []):
            if not (LEAN / v).is_dir():
                fehler.append(f"{wo}: Verzeichnis fehlt: {v}")
    for h in daten.get("hinweise", []):
        if h.get("grund"):
            beleg_pruefen(h["grund"], f"{h['id']} (Grund)", fehler)
        for d in h.get("module", []):
            if datei_text(d) is None:
                fehler.append(f"{h['id']}: Datei fehlt: {d}")
    # Schablonenarten
    for sid, s in daten["schablonen"].items():
        d, rest = modul_von_name(s["api"])
        if d != s["datei"] or not deklariert(d, rest):
            fehler.append(f"Schablonenart {sid}: {s['api']} nicht in {s['datei']} deklariert")
    # Geteilte Schablonen und Eindeutigkeit (Issue #729, Mutation m6)
    for name, erlaubte in geteilte.items():
        d, rest = modul_von_name(name)
        if d is None or not deklariert(d, rest):
            fehler.append(f"geteilte_schablonen: {name} ist nicht deklariert")
        if not isinstance(erlaubte, list) or len(set(erlaubte)) < 2:
            fehler.append(f"geteilte_schablonen: {name} braucht mindestens zwei verschiedene Einträge")
            continue
        for eid in erlaubte:
            if eid not in ids:
                fehler.append(f"geteilte_schablonen: {name} nennt unbekannten Eintrag {eid}")
        tatsaechlich = set(schablonen_verwendung.get(name, []))
        erwartet = set(erlaubte)
        if tatsaechlich != erwartet:
            fehler.append(
                f"geteilte_schablonen: {name}: erlaubt für {sorted(erwartet)}, verwendet in {sorted(tatsaechlich)}"
            )
    for name, verwendung in sorted(schablonen_verwendung.items()):
        if len(verwendung) > 1 and name not in geteilte:
            fehler.append(
                f"Schablone {name}: mehrfach verwendet in {verwendung}, aber nicht unter geteilte_schablonen erlaubt (Issue #729)"
            )
    # Dateien in den Grundrechte-Verzeichnissen, die in der Tabelle fehlen
    ausnahmen = set(daten.get("kein_grundrecht", {}))
    for d in ausnahmen:
        if datei_text(d) is None:
            fehler.append(f"kein_grundrecht: Datei fehlt: {d}")
    for verz in GRUNDRECHT_VERZEICHNISSE + ("GRBG", "VoGrG"):
        for p in sorted((LEAN / verz).glob("*.lean")):
            rel = f"{verz}/{p.name}"
            if rel not in alle_module and rel not in ausnahmen:
                fehler.append(f"{rel}: steht in keinem Eintrag von site/grundrechte.json (und nicht unter kein_grundrecht)")
    # stand.json lädt weiter (Bestandsschutz): Felder, die die Karte braucht
    for n in stand["normen"]:
        if not {"kurz", "art", "nummer", "dateien"} <= set(n):
            fehler.append(f"stand.json: Eintrag ohne Pflichtfeld: {n.get('dokumentnummer')}")
            break
    # Hinweise
    sammlungen = sammlung_dateien()
    graph = importgraph()
    ohne = []
    for k, e in alle_eintraege(daten):
        if e["stand"] == "modelliert":
            b = beziehungen(e, stand, sammlungen, graph, haeufig)
            if not any(b[s] for s in SAMMLUNGEN):
                ohne.append(e["id"])
    if ohne:
        hinweise.append(f"{len(ohne)} modellierte Einträge ohne Frage, Fall und Praxisfall: {', '.join(ohne)}")
    ohne_marke = sorted(d for d in alle_module if "**Karte „Grundrechte“:**" not in (datei_text(d) or ""))
    hinweise.append(f"{len(alle_module) - len(ohne_marke)} von {len(alle_module)} Modulen tragen im Kopf den Absatz "
                    f"„Karte „Grundrechte““ (AP 198); bei den übrigen nennen Titel und Dokumentnummern das Grundrecht, "
                    f"die Schablone steht in der Tabelle")
    return fehler, hinweise


def unbekannte_dateien(dateien: list[str]) -> list[str]:
    """Für `tools/integrieren.py`: Dateien eines Pakets in Grundrechte-Verzeichnissen, die die Tabelle nicht kennt."""
    daten = lade()
    bekannt = {m for _, e in alle_eintraege(daten) for m in e["module"]} | set(daten.get("kein_grundrecht", {}))
    out = []
    for f in dateien:
        rel = f.removeprefix("AustrianLawLean/")
        if rel.split("/")[0] in GRUNDRECHT_VERZEICHNISSE + ("GRBG", "VoGrG") and rel not in bekannt:
            out.append(rel)
    return out


# --- Zählung -------------------------------------------------------------------------------------------------------

def zaehlen(daten: dict) -> dict:
    je_katalog = []
    gesamt = defaultdict(int)
    for k in daten["kataloge"]:
        z: dict = defaultdict(int)
        for e in k["eintraege"]:
            z["alle"] += 1
            z[e["stand"]] += 1
            if e["stand"] != "ohne_geltung":
                z["inhalt"] += 1
            if e["stand"] == "modelliert" and e.get("luecken"):
                z["mit_luecken"] += 1
        je_katalog.append((k, dict(z)))
        for key, v in z.items():
            gesamt[key] += v
    return {"je_katalog": je_katalog, "gesamt": dict(gesamt)}


# --- Seite ---------------------------------------------------------------------------------------------------------

def slug_datei(stem: str) -> str:
    """Wie `datei_slug` in `site/build.py` (Fälle, Praxisfälle)."""
    s = re.sub(r"([a-z0-9])([A-Z])", r"\1-\2", stem)
    s = re.sub(r"([A-Z]+)([A-Z][a-z])", r"\1-\2", s)
    return s.lower()


def slug_text(text: str) -> str:
    """Wie `slugify` in `site/build.py` (Fragenseiten)."""
    t = text.lower()
    for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("ß", "ss")):
        t = t.replace(a, b)
    return re.sub(r"[^a-z0-9]+", "-", t).strip("-")


class Urls:
    """Wohin die Links der Seite zeigen. `site/build.py` übergibt eigene Funktionen, damit Seite und Bau übereinstimmen."""

    def modul(self, datei: str) -> str:
        return f"AustrianLawLean/{datei}"

    def fall(self, datei: str) -> str:
        return f"faelle/{slug_datei(Path(datei).stem)}.html"

    def praxisfall(self, datei: str) -> str:
        return f"praxisfaelle/{slug_datei(Path(datei).stem)}.html"

    def fragen(self, datei: str) -> str:
        titel = re.sub(r"^Fragen:\s*", "", kopf_titel(datei))
        return f"fragen/{slug_text(titel)}.html"


def esc(t: str) -> str:
    return html.escape(t, quote=True)


Einschub = Callable[[dict], str]  # `einschub` in site/build.py: merkt die Daten und gibt die Marke im Text zurück


def tabelle(klasse: str, koepfe: list[str], zeilen: list[dict], einschub: Einschub, labels: bool = False) -> str:
    """Schlichte Tabelle der Übersicht mit Zellen als HTML (`zeilen`: `{"zellen": […]}`, auf Wunsch mit `id`), als Daten für
    `web/src/components/Tabelle.astro`. Mit `labels` trägt jede Zelle den Namen ihrer Spalte (`data-label`)."""
    return einschub({"tabelle": {"klasse": klasse, "labels": labels, "sortierbar": False,
                                 "spalten": [{"titel": k, "filter": None} for k in koepfe], "zeilen": zeilen}})


def katalog_von(daten: dict) -> dict[str, str]:
    """Eintrags-Id → Id des Katalogs (jeder Katalog hat eine eigene Unterseite `grundrechte/<id>.html`)."""
    return {e["id"]: k["id"] for k in daten["kataloge"] for e in k["eintraege"]}


def eintrag_href(daten: dict, eid: str, von: str | None = None) -> str:
    """Link auf die Zeile eines Eintrags: `#gr-<id>` auf der Seite des eigenen Katalogs `von`, sonst mit der Unterseite
    (von der Übersicht und von anderen Unterseiten aus; `site/build.py` setzt bei Unterseiten das `../` davor)."""
    kat = katalog_von(daten)[eid]
    return f"#gr-{esc(eid)}" if kat == von else f"grundrechte/{esc(kat)}.html#gr-{esc(eid)}"


def kurzname(datei: str) -> str:
    return datei.removesuffix(".lean")


def modul_link(datei: str, urls: Urls) -> str:
    return f'<a href="{esc(urls.modul(datei))}">{esc(kurzname(datei))}</a>'


def beleg_link(b: dict, urls: Urls) -> str:
    if "datei" in b:
        return f'<a href="{esc(urls.modul(b["datei"]))}">{esc(kurzname(b["datei"]))}</a>'
    if "ris" in b:
        return esc(b["ris"])
    return ""


def code_namen(namen: list[str]) -> str:
    return " ".join(f"<code>{esc(n)}</code>" for n in namen)


def sammlung_links(e: dict, b: dict, urls: Urls) -> str:
    teile = []
    if b["Fragen"]:
        links = []
        for d in b["Fragen"]:
            titel = re.sub(r"^Fragen:\s*", "", kopf_titel(d))
            anzahl = (datei_text(d) or "").count("**Frage:**")
            kurz = titel if len(titel) <= 34 else titel[:33].rsplit(" ", 1)[0] + " …"
            seite = f"Seite mit {anzahl} Frage" + ("" if anzahl == 1 else "n")  # alle Fragen der Seite, nicht nur die zum Artikel
            links.append(f'<a href="{esc(urls.fragen(d))}" title="{esc(titel)}">{esc(kurz)}</a> ({seite})')
        teile.append("<b>Fragen:</b> " + "; ".join(links))
    if b["Faelle"]:
        links = []
        for d in b["Faelle"]:
            titel = kopf_titel(d)
            m = re.match(r"(Fall [\d.]+)", titel)
            links.append(f'<a href="{esc(urls.fall(d))}" title="{esc(titel)}">{esc(m.group(1) if m else titel)}</a>')
        teile.append("<b>Fälle:</b> " + ", ".join(links))
    if b["Praxisfaelle"]:
        links = []
        for d in b["Praxisfaelle"]:
            titel = kopf_titel(d)
            m = re.match(r"Praxisfall (\d+)", titel)
            links.append(f'<a href="{esc(urls.praxisfall(d))}" title="{esc(titel)}">{esc("Praxisfall " + m.group(1) if m else titel)}</a>')
        teile.append("<b>Praxisfälle:</b> " + ", ".join(links))
    return "<br>".join(teile) if teile else '<span class="leer">keine</span>'


def einfach_links(b: dict, urls: Urls) -> str:
    if not b["einfach"]:
        return '<span class="leer">keine verknüpft</span>'
    teile = []
    for verz, dateien in b["einfach"].items():
        links = []
        for d, via in dateien:
            links.append(f'<a href="{esc(urls.modul(d))}" title="{esc(via)}">{esc(Path(d).stem)}</a>')
        teile.append(f"<b>{esc(verz)}:</b> " + ", ".join(links))
    return "<br>".join(teile)


SPALTEN = ("Bestimmung", "Stand der Modellierung", "Modul und Schablone", "Rang (nur belegt)", "Einfachgesetze",
           "Fragen, Fälle, Praxisfälle")
SPALTEN_FILTER = ("text", "wahl", "text", "text", "text", "text")


def eintrag_zellen(k: dict, e: dict, daten: dict, b: dict, urls: Urls) -> list[tuple[str, str]]:
    """Die sechs Zellen einer Zeile als (Spalte, HTML) für die Daten der Katalogseite (`site/build.py`, `grundrechte_daten`)."""
    stand = e["stand"]
    dok = b["dokumente"]
    if not dok:
        dok_text = ""
    elif len(dok) <= 3:
        dok_text = " ".join(dok)
    else:
        dok_text = f"{len(dok)} Dokumente im RIS (siehe stand.json)"
    c1 = (f'<b>{esc(e["artikel"])}</b><br>{esc(e["titel"])}'
          + (f'<br><span class="nr">{esc(dok_text)}</span>' if dok_text else "")
          + (f'<br><span class="nr">siehe auch den Katalog „{esc(e["siehe"])}“</span>' if e.get("siehe") else ""))
    # Stand
    c2 = f'<span class="stand {stand}">{esc(STAND_TEXT[stand])}</span>'
    luecken = e.get("luecken", [])
    gr = e.get("grund")
    if luecken:
        items = "".join(f'<li>{esc(l["text"])} (<a href="{esc(urls.modul(l["datei"]))}">{esc(kurzname(l["datei"]))}</a>)</li>'
                        for l in luecken)
        c2 += f'<details><summary>Lücken: {len(luecken)}</summary><ul>{items}</ul></details>'
    if gr:
        quelle = beleg_link(gr, urls)
        gelesen = f", gelesen {esc(gr['gelesen'])}" if gr.get("gelesen") else ""
        c2 += f'<br><span class="grund">{esc(gr["text"])} ({quelle}{gelesen})</span>'
    # Modul und Schablone
    teile = []
    if e["module"]:
        teile.append("<b>Modul:</b> " + ", ".join(modul_link(m, urls) for m in e["module"]))
    sch = e.get("schablone")
    if sch:
        art = daten["schablonen"][sch["art"]]
        teile.append(f'<b>Schablone:</b> <span title="{esc(art["text"])}">{esc(art["titel"])}</span>: {code_namen(sch["namen"])}')
    elif stand in ("nur_wortlaut",):
        teile.append("<b>Schablone:</b> keine")
    c3 = "<br>".join(teile) if teile else '<span class="leer">kein Modul</span>'
    # Rang
    rang = e.get("rang") or k.get("rang")
    if rang:
        src = beleg_link(rang, urls)
        gel = f", gelesen {esc(rang['gelesen'])}" if rang.get("gelesen") else ""
        c4 = f'{esc(rang["text"])} <span class="nr">({src}{gel})</span>'
    else:
        c4 = '<span class="leer">im Modul nicht belegt</span>'
    if e.get("wie"):
        vor = next(x for _, x in alle_eintraege(daten) if x["id"] == e["wie"])
        c5 = c6 = f'wie bei <a href="{eintrag_href(daten, vor["id"], k["id"])}">{esc(vor["artikel"])}</a> (dieselbe Norm)'
    else:
        c5 = einfach_links(b, urls)
        c6 = sammlung_links(e, b, urls)
    return list(zip(SPALTEN, (c1, c2, c3, c4, c5, c6)))


def _kontext() -> tuple[dict, dict, dict, dict, dict]:
    daten = lade()
    return daten, stand_laden(), sammlung_dateien(), importgraph(), haeufigkeit_der_module(daten)


def seite_zaehlung(urls: Urls | None = None, *, einschub: Einschub) -> str:
    """Zählung und Lückenliste (HTML, ohne Leerzeilen im Block; die Tabellen über `einschub`)."""
    urls = urls or Urls()
    daten, stand, sammlungen, graph, haeufig = _kontext()
    z = zaehlen(daten)
    g = z["gesamt"]
    felder = ("inhalt", "modelliert", "mit_luecken", "nur_wortlaut", "nicht_modelliert", "ohne_geltung")
    zeilen = [{"zellen": [esc(k["titel"])] + [str(c.get(f, 0)) for f in felder]} for k, c in z["je_katalog"]]
    zeilen.append({"zellen": ["<b>Zusammen</b>"] + [f"<b>{g.get(f, 0)}</b>" for f in felder]})
    zahlen_tabelle = tabelle("gr-zahlen", ["Katalog", "Einträge mit Inhalt", "davon modelliert", "davon mit genannten Lücken",
                                           "nur Wortlaut", "nicht modelliert", "ohne Geltung im RIS"], zeilen, einschub)
    stgg = next(c for k, c in z["je_katalog"] if k["id"] == "stgg")
    satz = (f"Das Staatsgrundgesetz hat im RIS {stgg.get('inhalt', 0)} Artikel mit Inhalt; davon sind "
            f"{stgg.get('modelliert', 0)} modelliert und {stgg.get('nur_wortlaut', 0)} nur im Wortlaut zitiert "
            f"({stgg.get('ohne_geltung', 0)} weitere Artikel gelten laut RIS nicht mehr).")
    # Lückenliste
    luecken_zeilen = []
    for k, e in alle_eintraege(daten):
        if e["stand"] in ("nur_wortlaut", "nicht_modelliert"):
            gr = e["grund"]
            luecken_zeilen.append({"zellen": [
                f'<a href="{eintrag_href(daten, e["id"])}">{esc(e["artikel"])}</a><br>{esc(e["titel"])}',
                f'<span class="stand {e["stand"]}">{esc(STAND_TEXT[e["stand"]])}</span>',
                f'{esc(gr["text"])} ({beleg_link(gr, urls)})']})
    for h in daten.get("hinweise", []):
        if h["stand"] == "nicht_modelliert":
            gr = h["grund"]
            luecken_zeilen.append({"zellen": [
                f'{esc(h["titel"])}<br><span class="nr">Hinweis, nicht in der Zählung</span>',
                '<span class="stand nicht_modelliert">nicht modelliert</span>',
                f'{esc(gr["text"])} ({beleg_link(gr, urls)})']})
    luecken = tabelle("gr-luecken", ["Bestimmung", "Stand", "Grund"], luecken_zeilen, einschub)
    ohne_geltung = [e for _, e in alle_eintraege(daten) if e["stand"] == "ohne_geltung"]
    og = "<ul>" + "".join(
        f'<li><a href="{eintrag_href(daten, e["id"])}">{esc(e["artikel"])}</a>: {esc(e["grund"]["text"])}</li>' for e in ohne_geltung) + "</ul>"
    # modelliert, aber ohne Frage, Fall, Praxisfall
    ohne = []
    teil = 0
    for k, e in alle_eintraege(daten):
        if e["stand"] == "modelliert":
            b = beziehungen(e, stand, sammlungen, graph, haeufig)
            if not any(b[s] for s in SAMMLUNGEN):
                ohne.append(e)
            teil += bool(e.get("luecken"))
    ohne_text = ""
    if ohne:
        ohne_text = ("<p>Modelliert, aber ohne Frage, Fall oder Praxisfall, in dem der Artikel vorkommt: "
                     + ", ".join(f'<a href="{eintrag_href(daten, e["id"])}">{esc(e["artikel"])}</a>' for e in ohne) + ".</p>")
    ll = []
    ll.append(f"<p>{esc(satz)}</p>")
    ll.append("<p>Gezählt werden Einträge der Tabelle: ein Artikel, eine Ziffer, ein Absatz oder eine Gruppe von Bestimmungen "
              "eines Gesetzes (zum Beispiel Art 7 Abs 1 bis 4 B-VG als vier Einträge). Zusammen sind es "
              f"<b>{g.get('inhalt', 0)}</b> Einträge mit Inhalt; <b>{g.get('modelliert', 0)}</b> sind modelliert, "
              f"davon haben <b>{g.get('mit_luecken', 0)}</b> ausdrücklich genannte Lücken. "
              "Modelliert heißt: Es gibt eine Prüfschablone oder Entscheidungsfunktion im Modul, die der Stand der Tabelle "
              "benennt. Es heißt nicht, dass der Artikel vollständig abgebildet oder geprüft ist.</p>")
    ll.append(zahlen_tabelle)
    ll.append("<h3>Nicht modelliert oder nur im Wortlaut</h3>")
    ll.append(luecken)
    ll.append("<h3>Ohne Geltung im RIS</h3>")
    ll.append("<p>Diese Artikel zählen nicht als Inhalt: Das RIS führt sie als nicht Bestandteil des Bundesrechts, als aufgehoben "
              "oder gar nicht.</p>")
    ll.append(og)
    if ohne_text:
        ll.append("<h3>Keine Frage, kein Fall, kein Praxisfall</h3>")
        ll.append(ohne_text)
    ll.append("<h3>Teile ohne Modell</h3>")
    ll.append(f"<p>Bei {teil} modellierten Einträgen nennt die Tabelle Lücken im Einzelnen (Feld „Lücken“ der Zeile, "
              "jeweils mit der Stelle im Modul, die sie nennt). Wo hier nichts steht, ist das keine Aussage, dass nichts fehlt: "
              "Die Tabelle nennt nur, was ein Modul selbst als nicht modelliert bezeichnet.</p>")
    return "\n".join(ll)


def seite_schablonen(urls: Urls | None = None, *, einschub: Einschub) -> str:
    urls = urls or Urls()
    daten = lade()
    zaehl: dict[str, list[str]] = defaultdict(list)
    for _, e in alle_eintraege(daten):
        if e.get("schablone"):
            zaehl[e["schablone"]["art"]].append(e["artikel"])
    zeilen = []
    for sid, s in daten["schablonen"].items():
        d, _ = modul_von_name(s["api"])
        zeilen.append({"zellen": [f"<b>{esc(s['titel'])}</b>", esc(s["text"]), f"<code>{esc(s['api'])}</code>",
                                  str(len(zaehl.get(sid, [])))]})
    return tabelle("gr-schablonen", ["Schablone", "Was sie rechnet", "Beispiel", "Einträge"], zeilen, einschub)


def katalog_url(kid: str) -> str:
    """Wo die Unterseite eines Katalogs steht (relativ zur Wurzel der Webseite)."""
    return f"grundrechte/{kid}.html"


def katalog_kurz(k: dict, c: dict) -> str:
    """Zählung eines Katalogs in einem Satz (Karte der Übersicht), aus `zaehlen`."""
    n = f"{c.get('alle', 0)} Einträge"
    inhalt = f", davon {c.get('inhalt', 0)} mit Inhalt" if c.get("ohne_geltung") else ""
    luecken = c.get("nur_wortlaut", 0) + c.get("nicht_modelliert", 0)
    text = (f"{n}{inhalt}; {c.get('modelliert', 0)} modelliert, davon {c.get('mit_luecken', 0)} mit genannten Lücken; "
            f"{luecken} nur im Wortlaut oder nicht modelliert")
    if c.get("ohne_geltung"):
        text += f"; {c['ohne_geltung']} ohne Geltung im RIS"
    return text


def seite_kataloge(urls: Urls | None = None, *, einschub: Einschub) -> str:
    """Block `<!-- GRUNDRECHTE_KATALOGE -->` der Übersicht: Kartenliste der Kataloge (je Katalog eine Unterseite, siehe
    `seite_katalog`) und die Hinweise zu Unionsrecht und weiteren Texten (stehen nicht in der Zählung)."""
    urls = urls or Urls()
    daten = lade()
    z = zaehlen(daten)
    aus = ["## Kataloge\n"]
    aus.append("<p>Jeder Katalog hat eine eigene Seite mit der Tabelle seiner Einträge: Bestimmung, Stand der Modellierung, "
               "Modul und Schablone, Rang, Einfachgesetze, Fragen, Fälle und Praxisfälle.</p>")
    karten_daten = {"karten": {"klasse": "entry-card", "eintraege": [
        {"href": katalog_url(k["id"]), "titel": k["titel"], "kurz": katalog_kurz(k, c)} for k, c in z["je_katalog"]]}}
    aus.append(einschub(karten_daten) + "\n")
    # Hinweise
    aus.append("## Hinweise: Unionsrecht und weitere Texte\n")
    aus.append("<p>Diese Zeilen stehen nicht in der Zählung. Sie sagen nur, was es gibt oder nicht gibt.</p>")
    zeilen = []
    for h in daten.get("hinweise", []):
        gr = h["grund"]
        verz = ""
        for v in h.get("verzeichnisse", []):
            verz = " Module: " + ", ".join(
                f'<a href="{esc(urls.modul(f"{v}/{p.name}"))}">{esc(v + "/" + p.stem)}</a>' for p in sorted((LEAN / v).glob("*.lean")))
        zeilen.append({"id": f"gr-{h['id']}", "zellen": [
            esc(h["titel"]), f'<span class="stand {h["stand"]}">{esc(STAND_TEXT[h["stand"]])}</span>',
            f'{esc(gr["text"])} ({beleg_link(gr, urls)}){verz}']})
    aus.append(tabelle("grundrechte", ["Text", "Stand", "Was dazu im Projekt steht"], zeilen, einschub, labels=True) + "\n")
    return "\n".join(aus)


def seite_katalog(kid: str, urls: Urls | None = None) -> dict:
    """Unterseite eines Katalogs (`grundrechte/<kid>.html`) als Daten für `web/src/pages/grundrechte/[katalog].astro`: Einleitung
    (HTML mit Links wie in den Quellen, `site/build.py` löst sie auf), Rang, die Zeilen der Tabelle und die Nachbarn für Vor und
    Zurück (in der Reihenfolge der Kataloge in der Tabelle). Gibt `{"titel", "kurz", "rel_url", "daten"}` zurück."""
    urls = urls or Urls()
    daten, stand, sammlungen, graph, haeufig = _kontext()
    kataloge = daten["kataloge"]
    i = next(n for n, k in enumerate(kataloge) if k["id"] == kid)
    k = kataloge[i]
    c = dict(zaehlen(daten)["je_katalog"][i][1])
    aus = [f"<p>{esc(k['text'])}</p>",
           f"<p>{esc(katalog_kurz(k, c))}. Die Zählung aller Kataloge, die Lücken und die Prüfschablonen stehen auf der "
           '<a href="../grundrechte.html">Übersicht</a>. Keine Rechtsauskunft.</p>']
    if k.get("rang"):
        r = k["rang"]
        gel = f", gelesen {esc(r['gelesen'])}" if r.get("gelesen") else ""
        aus.append(f'<p><b>Rang des Katalogs, soweit nicht in der Zeile anders vermerkt:</b> {esc(r["text"])} '
                   f'({beleg_link(r, urls)}{gel}).</p>')
    zeilen_daten = []
    for e in k["eintraege"]:
        b = beziehungen(e, stand, sammlungen, graph, haeufig)
        zeilen_daten.append({"id": f"gr-{e['id']}", "wahl": STAND_TEXT[e["stand"]],
                             "zellen": [c for _, c in eintrag_zellen(k, e, daten, b, urls)]})
    nachbar = lambda x: {"titel": x["titel"], "pfad": katalog_url(x["id"])}  # noqa: E731
    daten_astro = {"id": kid, "pfad": katalog_url(kid), "titel": k["titel"], "einleitung": "\n".join(aus), "zeilen": zeilen_daten,
                   "vor": nachbar(kataloge[i - 1]) if i > 0 else None,
                   "nach": nachbar(kataloge[i + 1]) if i + 1 < len(kataloge) else None}
    return {"titel": k["titel"], "kurz": katalog_kurz(k, c), "rel_url": katalog_url(kid), "daten": daten_astro}


def katalog_seiten(urls: Urls | None = None) -> list[dict]:
    """Alle Unterseiten, in der Reihenfolge der Kataloge."""
    return [seite_katalog(k["id"], urls) for k in lade()["kataloge"]]


# --- Kommandozeile -------------------------------------------------------------------------------------------------

def bericht() -> str:
    daten = lade()
    z = zaehlen(daten)
    zeilen = ["Katalog | Einträge mit Inhalt | modelliert | davon mit Lücken | nur Wortlaut | nicht modelliert | ohne Geltung"]
    for k, c in z["je_katalog"]:
        zeilen.append(f"{k['titel']} | {c.get('inhalt', 0)} | {c.get('modelliert', 0)} | {c.get('mit_luecken', 0)} | "
                      f"{c.get('nur_wortlaut', 0)} | {c.get('nicht_modelliert', 0)} | {c.get('ohne_geltung', 0)}")
    g = z["gesamt"]
    zeilen.append(f"ZUSAMMEN | {g.get('inhalt', 0)} | {g.get('modelliert', 0)} | {g.get('mit_luecken', 0)} | "
                  f"{g.get('nur_wortlaut', 0)} | {g.get('nicht_modelliert', 0)} | {g.get('ohne_geltung', 0)}")
    zeilen.append("")
    zeilen.append("Nicht modelliert oder nur Wortlaut:")
    for _, e in alle_eintraege(daten):
        if e["stand"] in ("nur_wortlaut", "nicht_modelliert", "ohne_geltung"):
            zeilen.append(f"  {e['id']:14} {e['stand']:17} {e['artikel']} {e['titel'][:60]}")
    return "\n".join(zeilen)


def main(argv: list[str]) -> int:
    if not argv or argv[0] in ("-h", "--help"):
        print(__doc__)
        return 2
    if argv[0] == "--pruefen":
        fehler, hinweise = pruefen()
        for f in fehler:
            print("FEHLER:", f)
        for h in hinweise:
            print("Hinweis:", h)
        print(f"{'FEHLER' if fehler else 'OK'}: {len(fehler)} Fehler")
        return 1 if fehler else 0
    if argv[0] == "--bericht":
        print(bericht())
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
