#!/usr/bin/env python3
"""Verweise zwischen den Hauptstücken der StPO: erzeugt `AustrianLawLean/StPO/DiagrammVerweiseDaten.lean` für das Diagramm ‚Verweise‘ der Seite ‚Strafprozess (StPO)‘.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/stpo_verweise.py             # schreibt die Datei neu (liest den Zwischenspeicher, keine RIS-Abfrage)
    python3 tools/stpo_verweise.py --pruefen   # vergleicht die Datei mit dem, was der Erzeuger heute daraus macht (Ausgang 1 bei Abweichung)
    python3 tools/stpo_verweise.py --text      # nur anzeigen

Anders als bei der ZPO (`tools/zpo_verweise.py`, ein Knoten je Modul) ist ein Knoten ein **Hauptstück**: Die StPO hat rund 200 Module, ein Bild je Modul wäre nicht lesbar.

Zwei Quellen, nichts von Hand:

* **Welcher Paragraph in welchem Hauptstück steht:** die Überschriften in `site/gesetze/StPO.json` (dort auch die Dokumentnummern `NOR…`). Nur Paragraphen, keine
  Übergangsartikel. Die Paragraphen unter dem 6. Teil (Schlussbestimmungen) ohne Hauptstück bilden einen eigenen Abschnitt.
* **Welcher Paragraph welchen zitiert:** die Kanten `intern` (und `sicher`) aus `tools/verweisgraph.py` für die StPO, offline aus der Gesamtfassung im Zwischenspeicher.

`--pruefen` vergleicht mit dem **lokalen Zwischenspeicher**: Liegt dort eine neuere Gesamtfassung als bei der letzten Erzeugung, meldet es VERALTET; dann neu erzeugen.
Fehlt die Gesamtfassung (die CI hat keinen Zwischenspeicher), endet es mit Ausgang 2 und überspringt den Vergleich.

Das Ergebnis ist eine Darstellung von Textverweisen, keine Rechtsaussage. Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import collections
import json
import re
import sys
import textwrap
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))

from zpo_verweise import schluessel  # noqa: E402  (`p6/abs3` → `6`)

ZIEL = ROOT / "AustrianLawLean" / "StPO" / "DiagrammVerweiseDaten.lean"
KOPF = "-- Fassung des Gesetzestextes: "
HAUPTSTUECK = re.compile(r"(\d+[a-z]?)\. Hauptstück")
TEIL = re.compile(r"(\d+)\. (?:TEIL|Teil)")
BREITE = 32


def abschnitte(eintraege: list) -> list[dict]:
    """Die Abschnitte in der Reihenfolge des Gesetzes: je Hauptstück (oder Teil ohne Hauptstück) Kennung, Nummer, Überschrift, Paragraphen und Dokumentnummer des ersten.
    Eine Überschrift gilt bis zur nächsten; Einträge, die keine Paragraphen sind (Artikel, Anlagen), ändern nichts."""
    aus: list[dict] = []
    aktuell = None
    for e in eintraege:
        m = re.fullmatch(r"§ (\d+[a-z]*)", e[0])
        if not m:
            continue
        gl = e[4]
        for i, (_, text) in enumerate(gl):
            name = gl[i + 1][1] if i + 1 < len(gl) else ""
            h, t = HAUPTSTUECK.fullmatch(text), TEIL.fullmatch(text)
            if h:
                aktuell = {"id": f"h{h.group(1)}", "nummer": f"{h.group(1)}. Hauptstück", "name": name, "paragraphen": [], "nor": ""}
            elif t:
                aktuell = {"id": f"t{t.group(1)}", "nummer": f"{t.group(1)}. Teil", "name": name, "paragraphen": [], "nor": ""}
        if aktuell is None:
            continue
        if not aktuell["paragraphen"]:
            aktuell["nor"] = e[1]
            aus.append(aktuell)
        aktuell["paragraphen"].append(m.group(1))
    return aus


def nummer(p: str) -> tuple[int, str]:
    return int(re.match(r"\d+", p).group()), p


def kanten_der_abschnitte(vg_kanten: list[dict], abschnitt_von: dict[str, str]) -> dict[tuple[str, str], list[tuple[str, str]]]:
    """(Abschnitt, Abschnitt) → Liste der zitierenden Paare (von-Paragraph, nach-Paragraph), nur sichere interne Kanten zwischen verschiedenen Abschnitten."""
    aus: dict[tuple[str, str], set[tuple[str, str]]] = collections.defaultdict(set)
    for k in vg_kanten:
        if k["art"] != "intern" or not k["sicher"]:
            continue
        v, z = schluessel(k["von"]), schluessel(k["ziel"])
        a, b = abschnitt_von.get(v or ""), abschnitt_von.get(z or "")
        if a and b and a != b:
            aus[(a, b)].add((v, z))
    return {p: sorted(s, key=lambda t: (nummer(t[0]), nummer(t[1]))) for p, s in aus.items()}


def beschriftung(a: dict) -> str:
    """Nummer, Überschrift (umbrochen) und Paragraphen eines Abschnitts, als Zeilen für den Knoten."""
    ps = a["paragraphen"]
    bereich = f"§ {ps[0]}" if len(ps) == 1 else f"§§ {ps[0]} bis {ps[-1]}"
    return "\\n".join([a["nummer"], *textwrap.wrap(a["name"], BREITE), bereich])


def lean_text(alle: list[dict], paare: dict, fassung: str) -> str:
    zeilen = [
        "/-!",
        "# Verweise zwischen den Hauptstücken der StPO (erzeugt)",
        "",
        "**Diese Datei ist erzeugt** von `tools/stpo_verweise.py`; nicht von Hand ändern (`python3 tools/stpo_verweise.py --pruefen` vergleicht sie mit dem Erzeuger).",
        "Quellen: die Überschriften in `site/gesetze/StPO.json` (welcher Paragraph in welchem Hauptstück steht) und die Verweise zwischen den Paragraphen im Text der StPO",
        "(`tools/verweisgraph.py`, offline aus der Gesamtfassung im Zwischenspeicher, nur sichere Verweise). Eine Kante von `a` nach `b` heißt: Ein Paragraph von `a`",
        "zitiert einen Paragraphen von `b`; `anzahl` zählt die verschiedenen Paare (zitierender Paragraph, zitierter Paragraph). Das ist eine Darstellung von Textverweisen,",
        "keine Rechtsaussage.",
        "",
        "Keine Rechtsauskunft. Siehe README.",
        "-/",
        "",
        f"{KOPF}{fassung}",
        "",
        "namespace AustrianLawLean.StPO.DiagrammVerweiseDaten",
        "",
        "/-- Ein Hauptstück der StPO (beim 6. Teil, der keines hat, der Teil). -/",
        "structure Abschnitt where",
        "  /-- Kennung im Diagramm (`h9`, `h10a`, `t6`). -/",
        "  name : String",
        "  /-- Nummer, Überschrift und Paragraphen als Zeilen. -/",
        "  beschriftung : String",
        "  /-- Dokumentnummer (`NOR…`) des ersten Paragraphen im RIS. -/",
        "  nor : String",
        "  deriving DecidableEq, Repr",
        "",
        "/-- Ein Verweis: Ein Paragraph des Abschnitts `von` zitiert einen des Abschnitts `nach`; `anzahl` zählt die verschiedenen Paare, `beispiel` nennt das erste. -/",
        "structure Verweis where",
        "  /-- Abschnitt des zitierenden Paragraphen. -/",
        "  von : String",
        "  /-- Abschnitt des zitierten Paragraphen. -/",
        "  nach : String",
        "  /-- Zahl der verschiedenen Paare (zitierender, zitierter Paragraph). -/",
        "  anzahl : Nat",
        "  /-- Das erste Paar, als Text (‚§ 194 → § 180‘). -/",
        "  beispiel : String",
        "  deriving DecidableEq, Repr",
        "",
        f"/-- Die {len(alle)} Abschnitte der StPO, in der Reihenfolge des Gesetzes. -/",
        "def abschnitte : List Abschnitt :=",
    ]
    for i, a in enumerate(alle):
        zeilen.append(("  [ " if i == 0 else "    ") + f'{{ name := "{a["id"]}", beschriftung := "{beschriftung(a)}", nor := "{a["nor"]}" }}' + (" ]" if i == len(alle) - 1 else ","))
    zeilen += ["", f"/-- Alle {len(paare)} Paare verschiedener Abschnitte mit mindestens einem Verweis. -/", "def verweise : List Verweis :="]
    folge = {a["id"]: i for i, a in enumerate(alle)}
    items = sorted(paare.items(), key=lambda t: (folge[t[0][0]], folge[t[0][1]]))
    for i, ((a, b), ps) in enumerate(items):
        v, z = ps[0]
        zeilen.append(("  [ " if i == 0 else "    ") + f'{{ von := "{a}", nach := "{b}", anzahl := {len(ps)}, beispiel := "§ {v} → § {z}" }}' + (" ]" if i == len(items) - 1 else ","))
    zeilen += ["", "end AustrianLawLean.StPO.DiagrammVerweiseDaten", ""]
    return "\n".join(zeilen)


def gesetz_abschnitte() -> list[dict]:
    return abschnitte(json.loads((ROOT / "site" / "gesetze" / "StPO.json").read_text(encoding="utf-8"))["eintraege"])


def erzeugen() -> tuple[str, str]:
    """Der Text der Datei und die Fassung des Zwischenspeichers. Wirft FileNotFoundError, wenn die Gesamtfassung der StPO nicht im Zwischenspeicher liegt."""
    import verweisgraph as vg
    alle = gesetz_abschnitte()
    abschnitt_von = {p: a["id"] for a in alle for p in a["paragraphen"]}
    bst = vg.Bestand()
    gid = bst.finde("StPO")
    if gid is None or gid not in bst.dateien:
        raise FileNotFoundError("keine Gesamtfassung der StPO im Zwischenspeicher (python3 tools/verweise.py StPO holt sie)")
    erg = bst.gesetz(gid)
    return lean_text(alle, kanten_der_abschnitte(erg["kanten"], abschnitt_von), erg["fassung"]), erg["fassung"]


def ohne_fassung(text: str) -> str:
    return "\n".join(z for z in text.splitlines() if not z.startswith(KOPF))


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--pruefen", action="store_true", help="Datei mit dem Ergebnis des Erzeugers vergleichen")
    ap.add_argument("--text", action="store_true", help="nur auf die Standardausgabe schreiben")
    a = ap.parse_args(argv)
    try:
        text, fassung = erzeugen()
    except FileNotFoundError as e:
        if a.pruefen:
            print(f"übersprungen: {e}")
            return 2
        print(e, file=sys.stderr)
        return 2
    if a.text:
        print(text)
        return 0
    if a.pruefen:
        alt = ZIEL.read_text(encoding="utf-8") if ZIEL.exists() else ""
        if ohne_fassung(alt) != ohne_fassung(text):
            print(f"VERALTET: {ZIEL.relative_to(ROOT)} stimmt nicht mit dem Erzeuger überein (python3 tools/stpo_verweise.py)")
            return 1
        print(f"OK: {ZIEL.relative_to(ROOT)} stimmt mit dem Erzeuger überein (Fassung {fassung})")
        return 0
    ZIEL.write_text(text, encoding="utf-8")
    print(f"{ZIEL.relative_to(ROOT)} geschrieben (Fassung {fassung})")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
