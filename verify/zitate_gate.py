#!/usr/bin/env python3
"""Gate für wörtliche Gesetzeszitate (offline): `tools/zitate.py --offline` über alle Module, mit Ratsche.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 verify/zitate_gate.py                  # prüfen; Exit 1, wenn eine Datei mehr Fehlzitate hat als im Bestand
    python3 verify/zitate_gate.py --aktualisieren  # Bestand neu schreiben (nur nach Senken; die Datei mitcommitten)

Ältere Module zitieren Rechtsprechung und Umschreibungen noch in „…“; diese Stellen zählt `tools/zitate.py` als nicht
gefunden. Der Bestand je Datei steht in `verify/zitate_bestand.json` und darf nur sinken; eine neue Datei darf keinen
Treffer haben (Rechtsprechung in »…«, AGENTS.md). Geprüft wird nur, was offline vorliegt (Zwischenspeicher, auch der
des Haupt-Checkouts, und Gesamtfassungen); übersprungene Dateien werden gezählt, nicht als Fehler gewertet.
"""

from __future__ import annotations

import contextlib
import functools
import io
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import parallel  # noqa: E402
import zitate  # noqa: E402

BESTAND = ROOT / "verify" / "zitate_bestand.json"


def _normen(nummern: set[str]) -> set[str]:
    """Nur NOR-/L??-Nummern: fehlt deren Text, wird die Datei übersprungen (fehlende RS/ECLI/JJx-Texte nur vermerkt)."""
    return {n for n in nummern if n.startswith(("NOR", "L"))}


def _gruppe(namen: list[str], wurzel: Path | None = None) -> list[tuple[str, tuple[int, str, frozenset[str]]]]:
    """Eine Gruppe von Dateien (relative Pfade, im Prozess des Pools): je Datei Zahl der Fehlzitate, Meldungen und die NOR-/L??-Nummern,
    deren Text offline fehlt. Die Menge `NICHT_PRUEFBAR` wird je Datei geleert: Ob eine Datei eine fehlende Nummer als erste meldet,
    entscheidet erst `zaehlen` in der Reihenfolge der Dateinamen. `wurzel`: Verzeichnis, zu dem die Pfade gehören (`None`: das
    aktuelle Verzeichnis, wie im Gate). Im eigenen Prozess (`PRUEFUNG_PROZESSE=1`) bleibt `zitate.merken()` danach wirksam (siehe dort)."""
    zitate.OFFLINE = True
    if not getattr(zitate, "_gemerkt", False):
        zitate.merken()
        zitate._gemerkt = True
    aus = []
    for rel in namen:
        zitate.NICHT_PRUEFBAR.clear()
        puffer = io.StringIO()
        with contextlib.redirect_stdout(puffer):
            n = zitate.pruefen(Path(rel) if wurzel is None else wurzel / rel)
        aus.append((rel, (n, puffer.getvalue(), frozenset(_normen(zitate.NICHT_PRUEFBAR)))))
    return aus


def zaehlen(wurzel: Path | None = None) -> tuple[dict[str, int], dict[str, str], int]:
    """Fehlzitate je Datei, ihre Meldungen und die Zahl der übersprungenen Dateien. `wurzel`: Repo-Wurzel (Standard: `ROOT`; die
    Tests geben einen Wegwerf-Baum an, die Pfade der Meldungen beginnen dann mit dieser Wurzel)."""
    basis = ROOT if wurzel is None else wurzel
    namen = [f.relative_to(basis).as_posix() for f in (basis / "AustrianLawLean").rglob("*.lean")]
    je_datei = parallel.verteilen(_gruppe if wurzel is None else functools.partial(_gruppe, wurzel=wurzel), namen)   # nach Dateiname sortiert
    zahlen: dict[str, int] = {}
    meldungen: dict[str, str] = {}
    uebersprungen = 0
    bekannt: set[str] = set()   # bisher gemeldete fehlende NOR-/L??-Nummern
    for rel, (n, meldung, fehlende) in sorted(je_datei.items(), key=lambda kv: Path(kv[0]).parts):   # Reihenfolge von `sorted(rglob(…))`
        if fehlende - bekannt:   # diese Datei meldet als erste eine fehlende Nummer
            uebersprungen += 1
            bekannt |= fehlende
        if n:
            zahlen[rel] = n
            meldungen[rel] = meldung
    return zahlen, meldungen, uebersprungen


def main(argv: list[str]) -> int:
    zahlen, meldungen, uebersprungen = zaehlen()
    if "--aktualisieren" in argv:
        BESTAND.write_text(json.dumps(zahlen, indent=1, ensure_ascii=False, sort_keys=True) + "\n", encoding="utf-8")
        print(f"{BESTAND.relative_to(ROOT)}: {len(zahlen)} Dateien, {sum(zahlen.values())} Fehlzitate im Bestand")
        return 0
    bestand = json.loads(BESTAND.read_text(encoding="utf-8")) if BESTAND.exists() else {}
    fehler = 0
    gesunken = 0
    for rel, n in sorted(zahlen.items()):
        alt = bestand.get(rel, 0)
        if n > alt:
            fehler += 1
            print(f"FEHLER: {rel}: {n} Zitat(e) nicht im RIS-Text (Bestand {alt}):")
            print(meldungen[rel].rstrip())
    for rel, alt in bestand.items():
        if zahlen.get(rel, 0) < alt and (ROOT / rel).exists():
            gesunken += 1
    print(f"zitate: {sum(zahlen.values())} Fehlzitate in {len(zahlen)} Dateien (Bestand {sum(bestand.values())}), "
          f"{uebersprungen} Dateien ohne Text offline übersprungen"
          + (f"; Bestand kann in {gesunken} Datei(en) gesenkt werden (--aktualisieren)" if gesunken else ""))
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
