#!/usr/bin/env python3
"""Prüft wörtliche Zitate in Lean-Dateien gegen den RIS-Text.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/zitate.py AustrianLawLean/GBG/Eintragung.lean [weitere Dateien …]

Für jede Datei werden alle zitierten Dokumentnummern (NOR… im Bundesrecht, LWI…, LNO… usw. im
Landesrecht) gesammelt und deren Text einmal aus dem RIS geholt (Zwischenspeicher `.ris-cache/`,
nicht im Repo). Dann wird jedes Zitat in „…“ gesucht; Auslassungen „[…]“ oder „…“ trennen
Bruchstücke, die einzeln vorkommen müssen. Gemeldet werden Zitate (über 25 Zeichen), die in keinem
der zitierten Dokumente der Datei stehen. Kürzere Zitate und Zitate aus Urteilen (die keine
NOR-Nummer haben) prüft das Werkzeug nicht. Bindestriche innerhalb von Wörtern werden auf beiden
Seiten entfernt, weil das RIS Silbentrennungen mitliefert („vorzuneh-men“). Eine Meldung bei einer
Umschreibung in Anführungszeichen (kein Gesetzeszitat) ist ein Fehlalarm.

Exit-Code 0, wenn alles gefunden wurde, sonst 1.
"""

from __future__ import annotations

import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ris  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / ".ris-cache"

LAND = {"LWI": "LrW", "LNO": "LrNO", "LOO": "LrOO", "LSB": "LrSbg", "LST": "LrStmk", "LTI": "LrT",
        "LVB": "LrVbg", "LKT": "LrK", "LBG": "LrBgld"}


def url(nr: str) -> str:
    if nr.startswith("NOR"):
        return f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nr}/{nr}.html"
    return f"https://www.ris.bka.gv.at/Dokumente/{LAND[nr[:3]]}/{nr}/{nr}.html"


def text(nr: str) -> str:
    CACHE.mkdir(exist_ok=True)
    p = CACHE / f"{nr}.txt"
    if not p.exists():
        teile = ris.abschnitte(url(nr))
        p.write_text(" ".join(teile.values()) or "", encoding="utf-8")
        time.sleep(0.3)
    return p.read_text(encoding="utf-8")


def norm(s: str) -> str:
    s = s.replace(" ", " ").replace("–", "-").replace("‑", "-").replace("„", "").replace("“", "")
    s = re.sub(r"(\w)- ?(\w)", r"\1\2", s)  # Silbentrennung im RIS („vorzuneh-men“), beidseitig
    s = re.sub(r"\s+", " ", s).replace("Abs. ", "Abs ").replace("Z. ", "Z ").replace("lit. ", "lit ")
    return s.strip().lower()


def pruefen(datei: Path) -> int:
    src = datei.read_text(encoding="utf-8")
    nummern = sorted(set(re.findall(r"(?:NOR|L[A-Z]{2})[0-9]{5,}", src)))
    if not nummern:
        return 0
    alles = norm(" || ".join(text(n) for n in nummern))
    fehler = 0
    for m in re.finditer(r"„(.+?)“", src, re.S):
        q = re.sub(r"\s*(--|///|/--|-/)\s*", " ", m.group(1))
        if len(q) <= 25:
            continue
        stuecke = [x for x in re.split(r"\[…\]|\[\.\.\.\]|…|\.\.\.", q) if len(x.strip()) > 12]
        schlecht = [x for x in stuecke if norm(x).strip(" .,;") not in alles]
        if schlecht:
            zeile = src[:m.start()].count("\n") + 1
            print(f"{datei}:{zeile}: nicht im RIS-Text gefunden: {q[:160]!r}")
            fehler += 1
    return fehler


def main(argv: list[str]) -> int:
    if not argv:
        print(__doc__)
        return 2
    fehler = sum(pruefen(Path(a)) for a in argv)
    print("OK: Zitate" if fehler == 0 else f"{fehler} Zitat(e) nicht gefunden")
    return 0 if fehler == 0 else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
