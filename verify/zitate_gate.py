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
import io
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import zitate  # noqa: E402

BESTAND = ROOT / "verify" / "zitate_bestand.json"


def _normen(nummern: set[str]) -> set[str]:
    """Nur NOR-/L??-Nummern: fehlt deren Text, wird die Datei übersprungen (fehlende RS/ECLI/JJx-Texte nur vermerkt)."""
    return {n for n in nummern if n.startswith(("NOR", "L"))}


def zaehlen() -> tuple[dict[str, int], dict[str, str], int]:
    zitate.OFFLINE = True
    zitate.merken()
    zahlen: dict[str, int] = {}
    meldungen: dict[str, str] = {}
    uebersprungen = 0
    nicht_pruefbar = 0   # Zahl der NOR-/L??-Nummern in NICHT_PRUEFBAR (die Menge wächst nur; neu zählen nur, wenn sie gewachsen ist)
    for f in sorted((ROOT / "AustrianLawLean").rglob("*.lean")):
        rel = f.relative_to(ROOT).as_posix()
        groesse = len(zitate.NICHT_PRUEFBAR)
        puffer = io.StringIO()
        with contextlib.redirect_stdout(puffer):
            n = zitate.pruefen(Path(rel))
        if len(zitate.NICHT_PRUEFBAR) != groesse:
            nachher = len(_normen(zitate.NICHT_PRUEFBAR))
            if nachher > nicht_pruefbar:
                uebersprungen += 1
            nicht_pruefbar = nachher
        if n:
            zahlen[rel] = n
            meldungen[rel] = puffer.getvalue()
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
