#!/usr/bin/env python3
"""Löst beim Merge eines Branches in alter Form die typischen Konflikte der Übersichtsseiten.

Alte Form heißt: neue Zeilen stehen direkt in `site/<seite>.md`, `…/Uebersicht.lean` und `verify/test_uebersicht_<seite>.py`.
Ein solcher Branch lässt sich mergen wie bisher. Konflikte entstehen erst, wenn inzwischen ein anderer alter Branch
dieselben Stellen geändert hat. Dann, im angehaltenen Merge:

    python3 tools/uebersicht_nachziehen.py          # löst, prüft mit den Tests, `git add` für gelöste Dateien

Regeln je Konfliktstelle (dreiseitig, Wort für Wort):
* beide Seiten fügen nur hinzu: beides, erst die eigene, dann die fremde Ergänzung (gleiche Reihenfolge in Seite, Modul und
  Testliste);
* Zähler (Sprungleiste, `anzahl_…`, erste Berufszeile): Zuwächse beider Seiten addiert;
* Meldepflichten: Der Test führt Zeilen nach ihrer Nummer im Abschnitt. Nummern, Zeilen je Abschnitt und Prüfsummen
  werden aus der zusammengeführten Seite neu gebildet; jede Zeile muss dabei unverändert von einer der beiden Seiten
  stammen (ihre Prüfsumme und ihr Satz wandern mit);
* Prüfsumme des Textes außerhalb der Tabellen: nach dem Merge neu gebildet und **gemeldet** (bitte nachsehen);
* alles andere bleibt als Konflikt stehen.
Ergebnis immer mit den Tests und einem Bau der betroffenen Module prüfen. Neue Beiträge gleich nach `site/beitraege/`
legen (AGENTS.md, Abschnitt 3), dann entsteht kein Konflikt.
"""
from __future__ import annotations

import ast
import difflib
import hashlib
import json
import pathlib
import re
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parent.parent
im_konflikt: set[str] = set()
DATEIEN = re.compile(r"site/(fristen|meldepflichten|altersgrenzen|aufbewahrung|betraege)\.md"
                     r"|AustrianLawLean/\w+/Uebersicht\.lean|verify/test_uebersicht_\w+\.py")
ZAEHLER = re.compile(r"\]\(#|anzahl|ERSTE_BERUFSZEILE|\.length")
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


def datei(pfad: str, summen: list[str], vorfahr: bool = False) -> int:
    """Führt eine Datei im Konflikt zusammen; Rückgabe: Zahl der offenen Stellen."""
    with tempfile.TemporaryDirectory() as t:
        namen = []
        mehrdeutig = False
        for stufe in (2, 1, 3):
            p = pathlib.Path(t) / str(stufe)
            inhalt = subprocess.run(["git", "show", f":{stufe}:{pfad}"], cwd=ROOT, check=True, capture_output=True).stdout
            virtuell = stufe == 1 and b"\n<<<<<<<<< " in inhalt
            if virtuell:
                mehrdeutig = True
            if virtuell and vorfahr:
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
    if offen and mehrdeutig and not vorfahr:
        return datei(pfad, summen, True)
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


MELDE_TEST = "verify/test_uebersicht_meldepflichten.py"
MELDE_SEITE = "site/meldepflichten.md"


def zeigen(wo: str) -> str:
    return subprocess.run(["git", "show", wo], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def melde_zeilen(seite: str) -> list[tuple[int, int, str]]:
    """(Abschnitt, Nummer, Zeile) wie im Test."""
    aus = []
    for i, block in enumerate(re.split(r"^## ", seite, flags=re.M)[1:]):
        tz = [z for z in block.split("\n")[1:] if z.startswith("|")]
        aus += [(i, n, z) for n, z in enumerate(tz[2:], 1)]
    return aus


def konstanten(text: str) -> dict:
    aus = {}
    for k in ast.parse(text).body:
        ziel = k.target if isinstance(k, ast.AnnAssign) else k.targets[0] if isinstance(k, ast.Assign) else None
        if getattr(ziel, "id", "") in ("AUS_MODUL", "SOLL_NUR_RIS", "SOLL_ZEILEN"):
            aus[ziel.id] = ast.literal_eval(k.value)
    return aus


def melde_nummern() -> None:
    """Zeilennummern, Zahlen je Abschnitt und Prüfsummen des Tests der Meldepflichten nach dem Merge neu bilden."""
    def summe(z: str) -> str:
        return hashlib.sha256(z.encode("utf-8")).hexdigest()[:10]

    eintrag: dict[str, object] = {}   # Prüfsumme der Zeile → Eintrag aus AUS_MODUL, oder None (nur RIS)
    bekannt: set[str] = set()
    for stufe in (":2:", ":3:"):
        k = konstanten(zeigen(stufe + MELDE_TEST))
        for i, n, z in melde_zeilen(zeigen(stufe + MELDE_SEITE) if stufe + MELDE_SEITE in im_konflikt else
                                    zeigen(("HEAD:" if stufe == ":2:" else "MERGE_HEAD:") + MELDE_SEITE)):
            h = summe(z)
            if h not in k["SOLL_ZEILEN"]:
                continue
            bekannt.add(h)
            eintrag[h] = k["AUS_MODUL"].get((i, n))
    zeilen = melde_zeilen((ROOT / MELDE_SEITE).read_text(encoding="utf-8"))
    fremd = [(i, n) for i, n, z in zeilen if summe(z) not in bekannt]
    if fremd:
        print(f"{MELDE_TEST}: Zeilen, die von keiner Seite stammen {fremd[:5]}; Nummern nicht neu gebildet")
        return
    q = lambda v: json.dumps(v, ensure_ascii=False)
    aus = "".join(f"    ({i}, {n}): (" + ", ".join(q(x) for x in eintrag[summe(z)]) + "),\n"
                  for i, n, z in zeilen if eintrag[summe(z)])
    nur = ", ".join(f"({i}, {n})" for i, n, z in zeilen if not eintrag[summe(z)])
    je = [sum(1 for a, _, _ in zeilen if a == i) for i in range(zeilen[-1][0] + 1)]
    p = ROOT / MELDE_TEST
    t = p.read_text(encoding="utf-8")
    t = re.sub(r"^AUS_MODUL = \{\n.*?^\}", lambda m: "AUS_MODUL = {\n" + aus + "}", t, count=1, flags=re.M | re.S)
    t = re.sub(r"^SOLL_NUR_RIS = .*$", lambda m: "SOLL_NUR_RIS = {" + nur + "}", t, count=1, flags=re.M)
    t = re.sub(r"^ZEILEN_JE_ABSCHNITT = .*$", lambda m: f"ZEILEN_JE_ABSCHNITT = {je}", t, count=1, flags=re.M)
    t = re.sub(r"^SOLL_ZEILEN: list\[str\] = .*$", lambda m: "SOLL_ZEILEN: list[str] = " + q([summe(z) for _, _, z in zeilen]),
               t, count=1, flags=re.M)
    p.write_text(t, encoding="utf-8")


def main() -> int:
    offen_dateien = subprocess.run(["git", "diff", "--name-only", "--diff-filter=U"], cwd=ROOT, check=True,
                                   capture_output=True, text=True).stdout.split()
    geloest, rest = [], []
    im_konflikt.update(f":{s}:{p}" for p in offen_dateien for s in (2, 3))
    for pfad in offen_dateien:
        if not DATEIEN.fullmatch(pfad):
            rest.append(pfad)
            continue
        summen: list[str] = []
        n = datei(pfad, summen)
        (rest if n else geloest).append(pfad)
        print(f"{pfad}: {'gelöst' if not n else f'{n} Stelle(n) offen'}")
    tests = [p for p in geloest if p.startswith("verify/")]
    if MELDE_TEST in tests and MELDE_SEITE not in rest:
        melde_nummern()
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
    rot = False
    for pfad in tests:
        r = subprocess.run([sys.executable, pfad], cwd=ROOT, capture_output=True, text=True)
        print(f"{pfad}: {'ok' if r.returncode == 0 else 'FEHLER: ' + (r.stdout + r.stderr).strip()[:600]}")
        rot = rot or r.returncode != 0
    if rest:
        print("Von Hand zu lösen:", ", ".join(rest))
    return 1 if rest or rot else 0


if __name__ == "__main__":
    sys.exit(main())
