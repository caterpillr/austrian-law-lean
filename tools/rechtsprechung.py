#!/usr/bin/env python3
"""Zwischenspeicher für Rechtsprechung aus dem RIS (Rechtssätze und Entscheidungen), damit Zitate offline prüfbar sind.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/rechtsprechung.py norm "ABGB §443" [--anzahl 10] [--gericht Justiz]   # Treffer samt Text speichern
    python3 tools/rechtsprechung.py rs RS0011273 [RS… …]       # einzelne Rechtssätze nachholen (je eine Abfrage + Text)
    python3 tools/rechtsprechung.py zeigen RS0011273            # offline: gespeicherten Text ausgeben

Gespeichert wird je Dokument eine Datei `.ris-cache/judikatur/dok/<Dokumentnummer>.json` (Rechtssatznummern, ECLI,
Geschäftszahl, Datum, Normen, Text je Abschnitt, Abrufdatum) und je Abfrage `.ris-cache/judikatur/abfragen/<…>.json`
(Trefferzahl, Reihenfolge der Dokumente). Gelesen wird auch aus dem Zwischenspeicher des Haupt-Checkouts (siehe
`tools/saetze.py`). Abfragen gehen über `tools/ris.py` (höflicher Client, mindestens 1 s Pause); das Gate liest nur.
"""

from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import sys
from collections.abc import Iterable, Iterator
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import saetze  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = saetze.ROOT
EIGEN = zwischenspeicher.schreibziel() / "judikatur"  # im Worktree der des Haupt-Checkouts


def verzeichnisse() -> list[Path]:
    """Das Schreibziel zuerst (auch wenn es es beim Start noch nicht gab; sonst fand ein erster Lauf die eben
    gespeicherten Rechtssätze nicht und meldete „0 gespeichert“), dann die übrigen Zwischenspeicher."""
    aus = [EIGEN] if EIGEN.is_dir() else []
    for d in saetze.cache_verzeichnisse():
        v = d / "judikatur"
        if v.is_dir() and v.resolve() not in {x.resolve() for x in aus}:
            aus.append(v)
    return aus


def _slug(s: str) -> str:
    return re.sub(r"[^A-Za-z0-9]+", "_", s).strip("_")


def _liste(x) -> list:
    if x is None:
        return []
    if isinstance(x, dict) and "item" in x:
        x = x["item"]
    return x if isinstance(x, list) else [x]


def _eintrag(d: dict, gericht: str, mit_text: bool) -> dict:
    import ris  # noqa: E402
    m = d["Data"]["Metadaten"]
    j = m.get("Judikatur", {})
    g = j.get(gericht, {}) if isinstance(j.get(gericht), dict) else {}
    e = {
        "id": m["Technisch"]["ID"],
        "gericht": g.get("Gericht") or m["Technisch"].get("Organ", gericht),
        "dokumenttyp": j.get("Dokumenttyp", ""),
        "rs": [str(x) for x in _liste(g.get("Rechtssatznummern"))],
        "ecli": j.get("EuropeanCaseLawIdentifier", ""),
        "geschaeftszahl": [str(x) for x in _liste(j.get("Geschaeftszahl"))],
        "datum": j.get("Entscheidungsdatum", ""),
        "normen": [str(x) for x in _liste(j.get("Normen"))],
        "url": m.get("Allgemein", {}).get("DokumentUrl", ""),
        "abgerufen": dt.date.today().isoformat(),
    }
    if mit_text:
        e["text"] = {k: v for k, v in ris.abschnitte(ris.html_url(d)).items() if k not in ris.META_ABSCHNITTE and v}
    return e


def _speichern(e: dict) -> None:
    p = EIGEN / "dok" / f"{e['id']}.json"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(e, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")


def norm_abfragen(norm: str, gericht: str = "Justiz", anzahl: int = 10, mit_text: bool = True) -> dict:
    """Erste Seite der Treffer zu einer Norm samt Text speichern; gibt die Abfrage (Trefferzahl, Dokumente) zurück."""
    import ris  # noqa: E402
    hits, docs = ris.abfrage("Judikatur", ris.judikatur_params(norm, None, gericht, anzahl))
    ids = []
    for d in docs[:anzahl]:
        e = _eintrag(d, gericht, mit_text)
        _speichern(e)
        ids.append(e["id"])
    a = {"norm": norm, "gericht": gericht, "anzahl": anzahl, "treffer": hits, "dokumente": ids,
         "abgerufen": dt.date.today().isoformat()}
    p = EIGEN / "abfragen" / f"{gericht}_{_slug(norm)}_{anzahl}.json"
    p.parent.mkdir(parents=True, exist_ok=True)
    p.write_text(json.dumps(a, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    return a


def rs_holen(rs: str) -> dict | None:
    import ris  # noqa: E402
    hits, docs = ris.abfrage("Judikatur", {"Applikation": "Justiz", "Rechtssatznummer": rs, "DokumenteProSeite": "Ten"})
    for d in docs:
        e = _eintrag(d, "Justiz", True)
        if rs in e["rs"]:
            _speichern(e)
            return e
    return None


def abfrage_lesen(norm: str, gericht: str = "Justiz", anzahl: int = 10) -> dict | None:
    for v in verzeichnisse():
        p = v / "abfragen" / f"{gericht}_{_slug(norm)}_{anzahl}.json"
        if p.exists():
            return json.loads(p.read_text(encoding="utf-8"))
    return None


def dokument(id_: str) -> dict | None:
    for v in verzeichnisse():
        p = v / "dok" / f"{id_}.json"
        if p.exists():
            return json.loads(p.read_text(encoding="utf-8"))
    return None


_INDEX: dict[str, dict] | None = None


def _gemeinsam(dokumente: list[dict]) -> dict:
    """Ein Eintrag für alle Dokumente derselben ECLI: Angaben der Entscheidung (sonst des ersten Rechtssatzes), Texte aller."""
    if len(dokumente) == 1:
        return dokumente[0]
    sortiert = sorted(dokumente, key=lambda e: (e.get("dokumenttyp") == "Rechtssatz", str(e.get("id", ""))))
    return {**sortiert[0],
            "id": " + ".join(str(e.get("id", "")) for e in sortiert),
            "text": {f"{e.get('id', '')} {k}": v for e in sortiert for k, v in e["text"].items()}}


def index_aus(eintraege: Iterable[dict]) -> dict[str, dict]:
    """RS-Nummer, ECLI und Dokumentnummer -> Dokument, unabhängig von der Reihenfolge verschiedener Dokumente. Kommt eine
    Dokumentnummer mehrfach vor, gilt der letzte Eintrag. Teilen sich mehrere Dokumente eine ECLI (beim VfGH Rechtssatz und
    Entscheidung), stehen unter der ECLI die Texte aller."""
    je_id: dict[str, dict] = {}
    for e in eintraege:
        if isinstance(e, dict) and e.get("text"):
            je_id[str(e.get("id") or f"ohne {len(je_id)}")] = e
    aus: dict[str, dict] = {}
    je_ecli: dict[str, list[dict]] = {}
    for _, e in sorted(je_id.items()):
        for r in e.get("rs", []):
            if e.get("dokumenttyp") == "Rechtssatz" or r not in aus:
                aus[r] = e
        # Ein Rechtssatz, dessen ECLI auf eine andere RS-Nummer zeigt (Fehler im RIS), belegt die ECLI nicht.
        if e.get("ecli") and (e.get("dokumenttyp") != "Rechtssatz" or not e.get("rs")
                              or e["ecli"].rsplit(":", 1)[-1] in e["rs"]):
            je_ecli.setdefault(e["ecli"], []).append(e)
        if e.get("id"):
            aus[e["id"]] = e
    aus.update((ecli, _gemeinsam(dokumente)) for ecli, dokumente in je_ecli.items())
    return aus


def dokumente_in(judikatur: Path) -> Iterator[dict]:
    """Die lesbaren Dokumente eines Zwischenspeichers `…/judikatur`."""
    for p in (judikatur / "dok").glob("*.json"):
        try:
            yield json.loads(p.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue


def index() -> dict[str, dict]:
    """RS-Nummer, ECLI und Dokumentnummer -> gespeichertes Dokument (offline), siehe `index_aus`."""
    global _INDEX
    if _INDEX is None:
        _INDEX = index_aus(e for v in reversed(verzeichnisse()) for e in dokumente_in(v))
    return _INDEX


def volltext(e: dict) -> str:
    return " ".join(e.get("text", {}).values())


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    sub = ap.add_subparsers(dest="cmd", required=True)
    p = sub.add_parser("norm")
    p.add_argument("norm")
    p.add_argument("--gericht", default="Justiz")
    p.add_argument("--anzahl", type=int, default=10)
    p = sub.add_parser("rs")
    p.add_argument("nummern", nargs="+")
    p = sub.add_parser("zeigen")
    p.add_argument("nummer")
    a = ap.parse_args(argv)
    if a.cmd == "norm":
        r = norm_abfragen(a.norm, a.gericht, a.anzahl)
        print(f"{a.norm}: {r['treffer']} Treffer, {len(r['dokumente'])} gespeichert")
    elif a.cmd == "rs":
        for n in a.nummern:
            e = rs_holen(n)
            print(f"{n}: {'gespeichert' if e else 'nicht gefunden'}")
    else:
        e = index().get(a.nummer)
        if not e:
            print(f"{a.nummer}: nicht im Zwischenspeicher (python3 tools/rechtsprechung.py rs {a.nummer})")
            return 1
        print(json.dumps(e, ensure_ascii=False, indent=1))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
