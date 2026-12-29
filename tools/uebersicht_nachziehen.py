#!/usr/bin/env python3
"""Löst beim Merge eines Branches in alter Form die typischen Konflikte der Übersichtsseiten.

Alte Form heißt: neue Zeilen stehen direkt in `site/<seite>.md`, `…/Uebersicht.lean` und `verify/test_uebersicht_<seite>.py`.
Ein solcher Branch lässt sich mergen wie bisher. Konflikte entstehen erst, wenn inzwischen ein anderer alter Branch
dieselben Stellen geändert hat. Dann, im angehaltenen Merge:

    python3 tools/uebersicht_nachziehen.py          # löst, prüft mit den Tests, `git add` für gelöste Dateien

Regeln je Konfliktstelle (dreiseitig, Wort für Wort):
* beide Seiten fügen nur hinzu: beides, erst die eigene, dann die fremde Ergänzung (gleiche Reihenfolge in Seite, Modul und
  Testliste);
* Zähler (Sprungleiste, `anzahl_…`, Zeilen je Abschnitt): Zuwächse beider Seiten addiert;
* Prüfsumme des Textes außerhalb der Tabellen: nach dem Merge neu gebildet und **gemeldet** (bitte nachsehen);
* alles andere bleibt als Konflikt stehen.
Ergebnis immer mit den Tests und einem Bau der betroffenen Module prüfen. Neue Beiträge gleich nach `site/beitraege/`
legen (AGENTS.md, Abschnitt 3), dann entsteht kein Konflikt.
"""
from __future__ import annotations

import difflib
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATEIEN = re.compile(r"site/(fristen|meldepflichten|altersgrenzen|aufbewahrung|betraege)\.md"
                     r"|AustrianLawLean/\w+/Uebersicht\.lean|verify/test_uebersicht_\w+\.py")
ZAEHLER = re.compile(r"\]\(#|anzahl|ZEILEN_JE|\.length")
SUMME = re.compile(r"[0-9a-f]{10}|[0-9a-f]{16}|[0-9a-f]{64}")


def woerter(text: str) -> list[str]:
    return re.findall(r"\w+|\s+|[^\w\s]", text)


def aenderungen(basis: list[str], neu: list[str]) -> list[tuple[int, int, list[str]]]:
    return [(a, b, neu[c:d]) for op, a, b, c, d in difflib.SequenceMatcher(None, basis, neu, autojunk=False).get_opcodes()
            if op != "equal"]


def stelle(basis: str, eigen: str, fremd: str, summen: list[str]) -> str | None:
    """Eine Konfliktstelle zusammenführen; None, wenn das nicht sicher geht."""
    if not basis:
        return eigen + fremd
    b = woerter(basis)
    alle = sorted([(a, e, n, 0) for a, e, n in aenderungen(b, woerter(eigen))]
                  + [(a, e, n, 1) for a, e, n in aenderungen(b, woerter(fremd))], key=lambda x: (x[0], x[1], x[3]))
    aus: list[str] = []
    pos = 0
    i = 0
    while i < len(alle):
        a, e, neu, seite = alle[i]
        if i + 1 < len(alle) and alle[i + 1][3] != seite and (alle[i + 1][0] < e or alle[i + 1][0] == a):
            a2, e2, neu2, _ = alle[i + 1]
            alt = "".join(b[a:e])
            if (a, e, neu) == (a2, e2, neu2):
                wert = neu
            elif a == e == a2 == e2:
                wert = neu + neu2
            elif (a, e) == (a2, e2) and e == a + 1 and len(neu) == len(neu2) == 1:
                zeile = "".join(b[max(0, a - 40):a + 40])
                if SUMME.fullmatch(alt):
                    summen.append(alt)
                    wert = neu
                elif alt.isdigit() and neu[0].isdigit() and neu2[0].isdigit() and ZAEHLER.search(basis if len(basis) < 2000 else zeile):
                    wert = [str(int(neu[0]) + int(neu2[0]) - int(alt))]
                else:
                    return None
            else:
                return None
            aus += b[pos:a] + wert
            pos = max(e, e2)
            i += 2
            continue
        if a < pos:
            return None
        aus += b[pos:a] + neu
        pos = e
        i += 1
    return "".join(aus + b[pos:])


def zeigen_roh(*a: str) -> str:
    return subprocess.run(["git", *a], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def datei(pfad: str, summen: list[str]) -> int:
    """Führt eine Datei im Konflikt zusammen; Rückgabe: Zahl der offenen Stellen."""
    with tempfile.TemporaryDirectory() as t:
        namen = []
        for stufe in (2, 1, 3):
            p = pathlib.Path(t) / str(stufe)
            inhalt = subprocess.run(["git", "show", f":{stufe}:{pfad}"], cwd=ROOT, check=True, capture_output=True).stdout
            if stufe == 1 and b"\n<<<<<<<<< " in inhalt:
                # mehrere gemeinsame Vorfahren (Branches, die einander gemergt haben): git legt eine Basis mit
                # Konfliktmarken an; stattdessen einen der Vorfahren nehmen
                mb = zeigen_roh("merge-base", "HEAD", "MERGE_HEAD").split()[0]
                inhalt = zeigen_roh("show", f"{mb}:{pfad}").encode()
            p.write_bytes(inhalt)
            namen.append(str(p))
        text = subprocess.run(["git", "merge-file", "-p", "--diff3", "-L", "eigen", "-L", "basis", "-L", "fremd", *namen],
                              capture_output=True, text=True).stdout
    offen = 0

    def loese(m: re.Match) -> str:
        nonlocal offen
        neu = stelle(m.group(2), m.group(1), m.group(3), summen)
        if neu is None:
            offen += 1
            return m.group(0)
        return neu

    text = re.sub(r"^<<<<<<< eigen\n(.*?)^\|\|\|\|\|\|\| basis\n(.*?)^=======\n(.*?)^>>>>>>> fremd\n", loese, text,
                  flags=re.M | re.S)
    (ROOT / pfad).write_text(text, encoding="utf-8")
    return offen


def neue_summe(test: str) -> str | None:
    """Die Prüfsumme des Textes außerhalb der Tabellen, wie der Test sie jetzt bildet."""
    def lauf(*a: str) -> str:
        r = subprocess.run([sys.executable, f"verify/{test}", *a], cwd=ROOT, capture_output=True, text=True)
        return r.stdout + r.stderr

    if "fristen" in test or "meldepflichten" in test:
        zeilen = lauf("--summen").splitlines()
        return zeilen[1] if len(zeilen) > 1 and SUMME.fullmatch(zeilen[1]) else None
    m = re.search(r"Text außerhalb[^\n]*?(?:\(|Prüfsumme )([0-9a-f]{16,64})", lauf())
    return m.group(1) if m else None


def main() -> int:
    offen_dateien = subprocess.run(["git", "diff", "--name-only", "--diff-filter=U"], cwd=ROOT, check=True,
                                   capture_output=True, text=True).stdout.split()
    geloest, rest = [], []
    for pfad in offen_dateien:
        if not DATEIEN.fullmatch(pfad):
            rest.append(pfad)
            continue
        summen: list[str] = []
        n = datei(pfad, summen)
        (rest if n else geloest).append(pfad)
        print(f"{pfad}: {'gelöst' if not n else f'{n} Stelle(n) offen'}")
    tests = [p for p in geloest if p.startswith("verify/")]
    for pfad in tests:
        p = ROOT / pfad
        t = p.read_text(encoding="utf-8")
        m = re.search(r'^((?:SOLL_REST|REST|PRUEFSUMME) = ")([0-9a-f]+)(")', t, re.M)
        neu = neue_summe(p.name) if m else None
        if m and neu and neu != m.group(2):
            p.write_text(t[:m.start(2)] + neu + t[m.end(2):], encoding="utf-8")
            print(f"{pfad}: Prüfsumme des Textes außerhalb der Tabellen neu gebildet, bitte den Unterschied ansehen")
    if geloest:
        subprocess.run(["git", "add", *geloest], cwd=ROOT, check=True)
    for pfad in tests:
        r = subprocess.run([sys.executable, pfad], cwd=ROOT, capture_output=True, text=True)
        print(f"{pfad}: {'ok' if r.returncode == 0 else 'FEHLER: ' + (r.stdout + r.stderr).strip()[:600]}")
    if rest:
        print("Von Hand zu lösen:", ", ".join(rest))
    return 1 if rest else 0


if __name__ == "__main__":
    sys.exit(main())
