#!/usr/bin/env python3
"""Zahlen für die Papers aus den Quellen erzeugen.

Schreibt `paper/zahlen.tex` (deutsch) und `paper/zahlen-en.tex` (englisch) mit LaTeX-Makros (`\\ZahlDateien` usw.),
alle gezählt an einem Commit (Standard: HEAD) aus dem Git-Baum, nicht aus dem Arbeitsverzeichnis. Die Papers binden die
Dateien mit `\\input{zahlen}` bzw. `\\input{zahlen-en}` ein und schreiben keine dieser Zahlen von Hand.

    python3 tools/paper_zahlen.py                    # an HEAD zählen, paper/zahlen.tex und paper/zahlen-en.tex schreiben
    python3 tools/paper_zahlen.py --rev 390c159      # an einem bestimmten Commit
    python3 tools/paper_zahlen.py --axiome           # zusätzlich verify/Axioms.lean laufen lassen (Lean, lokal)
    python3 tools/paper_zahlen.py --issues           # zusätzlich Issues zählen (gh, braucht Netz)
    python3 tools/paper_zahlen.py --pruefen          # nur prüfen, ob paper/zahlen.tex zu seinem Commit passt (CI)

Ohne `--axiome` bzw. `--issues` übernimmt das Skript die bisherigen Werte dieser beiden Gruppen aus
`paper/zahlen.tex`, denn sie lassen sich nicht aus dem Git-Baum allein zählen (`--axiome` zählt im
Arbeitsverzeichnis, also nur sinnvoll, wenn es auf dem gezählten Commit steht). `--pruefen` zählt am Commit,
den zahlen.tex nennt, alle Zahlen aus dem Git-Baum nach und schlägt fehl, wenn eine abweicht. Neuer Stand für
das Paper: `python3 tools/paper_zahlen.py --axiome --issues` auf dem gewünschten Commit, dann committen.
"""
from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
AUS = ROOT / "paper" / "zahlen.tex"
AUS_EN = ROOT / "paper" / "zahlen-en.tex"
# Praxisfaelle (Tests an entschiedenen Fällen) und Abgaben (Zusammenstellung der Lebenslage) sind keine Gesetze.
KEINE_GESETZE = {"Faelle", "Fragen", "Pruefungen", "Praxisfaelle", "Grundlagen", "Vermoegen", "Abgaben", "Literatur"}
SATZ = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected)\s+)*(?:theorem|lemma)\s", re.M)
BEISPIEL = re.compile(r"^\s*example\b", re.M)
DEF = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial)\s+)*"
                 r"(def|structure|inductive|abbrev|instance|class)\s", re.M)


# Funde der Reviews: grobe Zählung unter den Überschriften „Klasse 1“ bis „Klasse 4“ der Review-Anleitung
# (.agents/skills/semantische-pruefung/SKILL.md). Ein Fund ist
#   * eine Zeile, die am Rand mit „1. “, „* “, „- “, „**2.1“, „**F3.“ oder „**A-1.“ beginnt,
#   * eine tiefere Überschrift unter der Klassenüberschrift („#### 2. …“; die Punkte darunter zählen dann nicht), oder
#   * die Klassenüberschrift selbst, wenn sie statt des Klassennamens den Fund nennt und keine Aufzählung folgt
#     („### Klasse 4: Dateikopf …“).
# Zeilen wie „Keine.“ oder „Geprüft ohne Fund“ zählen nicht. Die Einteilung trifft der jeweilige Reviewer, und ältere
# Reviews sind anders gegliedert. Wo eine Überschrift die Zahl selbst nennt („Klasse 2 … (3)“), vergleicht
# `review_funde` beides; die Übereinstimmung geht als Zahl ins Paper.
KLASSE = re.compile(r"^(#{2,4})\s+Klasse\s+([1-4])\b[\s:.–—-]*(.*)$", re.M)
ANGABE = re.compile(r"\((\d+)\)\s*$")
KLASSENNAME = re.compile(r"(\(|verdreht|direkt|überzogen|überbehaupt|kleiner|kleinigkeit|unschärf|\d|$|.*\(\d+\)\s*$)", re.I)
FUND = re.compile(r"(?:\d+\.\s|[*-]\s+|\*\*(?:[A-Z]-?)?\d+(?:\.\d+)?\.?\s*)\S")
KEIN_FUND = re.compile(r"^\W*(?:keine?\b[^A-Za-zÄÖÜäöü]*$|keine\s+(?:Funde|weiteren)|kein\s+(?:Fund|Widerspruch))|ohne Fund", re.I)


def review_funde(text: str) -> tuple[dict[int, int], list[tuple[int, int]]]:
    """Funde je Klasse und die Paare (angegebene Zahl, gezählte Zahl) der Abschnitte mit Zahl in der Überschrift."""
    klasse = None
    ebene = 0
    unterfund = False  # in einem Fund mit eigener Überschrift zählen die Aufzählungspunkte nicht extra
    titel = ""  # Text der Klassenüberschrift, wenn er kein Klassenname ist (möglicher Fund)
    im_abschnitt = 0
    funde = {1: 0, 2: 0, 3: 0, 4: 0}
    abschnitte: list[tuple[int, int, int]] = []  # (Klasse, angegeben, Stand vorher)

    def abschliessen() -> None:
        # Eine Klassenüberschrift ohne Aufzählung darunter, die statt des Klassennamens einen Satz trägt, ist der Fund.
        if klasse and titel and im_abschnitt == 0 and not re.match(r"(keine|und|bis)\b", titel, re.I):
            funde[klasse] += 1

    for zeile in text.splitlines() + ["# Ende"]:
        m = KLASSE.match(zeile)
        if m:
            abschliessen()
            klasse, ebene, unterfund, im_abschnitt = int(m.group(2)), len(m.group(1)), False, 0
            titel = "" if KLASSENNAME.match(m.group(3)) else m.group(3)
            a = ANGABE.search(zeile)
            if a:
                abschnitte.append((klasse, int(a.group(1)), funde[klasse]))
            continue
        h = re.match(r"(#{1,6})\s", zeile)
        if h:
            if klasse and len(h.group(1)) > ebene:
                funde[klasse] += 1
                im_abschnitt += 1
                unterfund = True
            else:
                abschliessen()
                klasse, titel = None, ""
            continue
        if klasse and not unterfund and FUND.match(zeile) and not KEIN_FUND.search(zeile[:80]):
            funde[klasse] += 1
            im_abschnitt += 1
    # Ein Abschnitt endet bei der nächsten Überschrift derselben Klasse; gezählt wird über die Differenz.
    vergleich = []
    for i, (k, angabe, vorher) in enumerate(abschnitte):
        nachher = next((v for k2, _, v in abschnitte[i + 1:] if k2 == k), funde[k])
        vergleich.append((angabe, nachher - vorher))
    return funde, vergleich


def git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=ROOT, check=True, capture_output=True, text=True).stdout


def zaehlen_basis(rev: str) -> tuple[dict[str, str], str, int]:
    dateien = [f for f in git("ls-tree", "-r", "--name-only", rev).splitlines()]
    lean = [f for f in dateien if f.startswith("AustrianLawLean/") and f.endswith(".lean")]
    zeilen = saetze = beispiele = defs = 0
    rs: set[str] = set()
    spannungen = 0
    for f in lean:
        t = git("show", f"{rev}:{f}")
        zeilen += t.count("\n")
        saetze += len(SATZ.findall(t))
        beispiele += len(BEISPIEL.findall(t))
        defs += len(DEF.findall(t))
        rs |= set(re.findall(r"RS[0-9]{7}", t))
        if re.search(r"^## Spannungen", t, re.M):
            spannungen += 1
    verz = {f.split("/")[1] for f in lean if f.count("/") >= 2}
    gesetze = verz - KEINE_GESETZE
    stand = json.loads(git("show", f"{rev}:stand.json"))
    normen = stand["normen"]
    vorschriften = {n.get("gesetzesnummer") or n.get("kurz") for n in normen}
    def anzahl(prefix: str) -> int:
        return sum(1 for f in lean if f.startswith(prefix) and f.count("/") == 2)
    reviews = sum(1 for f in dateien if f.startswith("reviews/") and f.endswith(".md"))
    # Reviews von Paketen (nicht von Papers) mit Fundklassen.
    funde = {1: 0, 2: 0, 3: 0, 4: 0}
    pakete = mit_schwerem_fund = angegeben = stimmt = 0
    for f in dateien:
        if not (f.startswith("reviews/") and f.endswith(".md")) or "paper" in f:
            continue
        t = git("show", f"{rev}:{f}")
        if not KLASSE.search(t):
            continue
        r, vergleich = review_funde(t)
        angegeben += len(vergleich)
        stimmt += sum(1 for a, g in vergleich if a == g)
        pakete += 1
        mit_schwerem_fund += 1 if r[1] + r[2] > 0 else 0
        for k in funde:
            funde[k] += r[k]
    commits = int(git("rev-list", "--count", rev).strip())
    erster = git("log", "--reverse", "--format=%cs", rev).splitlines()[0]
    datum = git("log", "-1", "--format=%cs", rev).strip()
    kurz = git("rev-parse", "--short", rev).strip()
    j, m, t = (int(x) for x in datum.split("-"))
    from datetime import date
    tage = (date(j, m, t) - date.fromisoformat(erster)).days + 1
    toolchain = git("show", f"{rev}:lean-toolchain").strip().split(":")[-1]
    basis = {
        "Commit": kurz,
        "CommitDatum": "",
        "ErsterCommit": erster,
        "Commits": str(commits),
        "Tage": "",
        "Lean": toolchain,
        "Dateien": str(len(lean) + 1),  # dazu AustrianLawLean.lean
        "Zeilen": str(zeilen),
        "ZeilenRund": str(round(zeilen, -3)),
        "Saetze": str(saetze),
        "SaetzeRund": str(round(saetze, -2)),
        "Beispiele": str(beispiele),
        "Definitionen": str(defs),
        "Gesetzesverzeichnisse": str(len(gesetze)),
        "Normen": str(len(normen)),
        "Rechtsvorschriften": str(len(vorschriften)),
        "Rechtssaetze": str(len(rs)),
        "Spannungen": str(spannungen),
        "Faelle": str(anzahl("AustrianLawLean/Faelle/")),
        "Fragen": str(anzahl("AustrianLawLean/Fragen/")),
        "Pruefungen": str(anzahl("AustrianLawLean/Pruefungen/")),
        "Reviews": str(reviews),
        "ReviewsPakete": str(pakete),
        "FundeEins": str(funde[1]),
        "FundeZwei": str(funde[2]),
        "FundeDrei": str(funde[3]),
        "FundeVier": str(funde[4]),
        "FundeGesamt": str(sum(funde.values())),
        "ReviewsSchwererFund": str(mit_schwerem_fund),
        "KlassenAngegeben": str(angegeben),
        "KlassenStimmt": str(stimmt),
    }
    return basis, datum, tage


def lokalisiere(basis: dict[str, str], datum: str, tage: int, sprache: str) -> dict[str, str]:
    j, m, t = (int(x) for x in datum.split("-"))
    if sprache == "en":
        monate = ["January", "February", "March", "April", "May", "June", "July", "August", "September",
                  "October", "November", "December"]
        worte = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
                 "eleven", "twelve"]
        commit_datum = f"{t}~{monate[m - 1]} {j}"
    else:
        monate = ["Jänner", "Februar", "März", "April", "Mai", "Juni", "Juli", "August", "September",
                  "Oktober", "November", "Dezember"]
        worte = ["null", "einem", "zwei", "drei", "vier", "fünf", "sechs", "sieben", "acht", "neun", "zehn",
                 "elf", "zwölf"]
        commit_datum = f"{t}.~{monate[m - 1]} {j}"
    z = dict(basis)
    z["CommitDatum"] = commit_datum
    z["Tage"] = worte[tage] if tage < len(worte) else str(tage)
    return z


def bisherige(pfad: Path = AUS) -> dict[str, str]:
    if not pfad.exists():
        return {}
    return dict(re.findall(r"\\newcommand\{\\Zahl(\w+)\}\{([^}]*)\}", pfad.read_text(encoding="utf-8")))


def axiome() -> dict[str, str]:
    r = subprocess.run(["bash", "-c", "source ~/scratch/lean/env.sh 2>/dev/null; "
                        "tools/begrenzt.sh lake env lean verify/Axioms.lean"],
                       cwd=ROOT, capture_output=True, text=True)
    m = re.search(r"OK: (\d+) Deklarationen", r.stdout + r.stderr)
    if not m:
        sys.exit("Axiom-Check lieferte keine Zahl:\n" + r.stdout + r.stderr)
    return {"Deklarationen": m.group(1)}


def issues() -> dict[str, str]:
    out = subprocess.run(["gh", "issue", "list", "--state", "all", "--limit", "1000", "--json", "state"],
                         cwd=ROOT, check=True, capture_output=True, text=True).stdout
    st = [i["state"] for i in json.loads(out)]
    return {"IssuesOffen": str(st.count("OPEN")), "IssuesGeschlossen": str(st.count("CLOSED"))}


def tex(z: dict[str, str], sprache: str = "de") -> str:
    def fmt(k: str, v: str) -> str:
        if v.isdigit() and len(v) >= 4:
            sep = "," if sprache == "en" else "\\,"
            v = f"{int(v):,}".replace(",", sep)
        return f"\\newcommand{{\\Zahl{k}}}{{{v}}}"
    if sprache == "en":
        kopf = ("% Generated by tools/paper_zahlen.py. Do not edit by hand.\n"
                f"% Counted at commit {z['Commit']}.\n")
    else:
        kopf = ("% Erzeugt von tools/paper_zahlen.py. Nicht von Hand ändern.\n"
                f"% Gezählt am Commit {z['Commit']}.\n")
    return kopf + "\n".join(fmt(k, v) for k, v in z.items()) + "\n"


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--rev", default=None, help="Commit (Standard: HEAD, bei --pruefen der Commit aus zahlen.tex)")
    ap.add_argument("--axiome", action="store_true")
    ap.add_argument("--issues", action="store_true")
    ap.add_argument("--pruefen", action="store_true")
    a = ap.parse_args()
    alt = bisherige(AUS)
    if a.pruefen:
        # Das Paper beschreibt den Commit, der in zahlen.tex steht; an ihm wird nachgezählt.
        rev = a.rev or alt.get("Commit")
        if not rev:
            print("paper/zahlen.tex fehlt oder nennt keinen Commit")
            return 1
        basis, datum, tage = zaehlen_basis(rev)
        fehler = False
        for pfad, sprache in ((AUS, "de"), (AUS_EN, "en")):
            if pfad == AUS_EN and not pfad.exists():
                continue
            vorhanden = bisherige(pfad)
            z = lokalisiere(basis, datum, tage, sprache)
            sep = "," if sprache == "en" else "\\,"
            falsch = [k for k, v in z.items() if vorhanden.get(k, "").replace(sep, "") != v]
            for k in falsch:
                print(f"{pfad.relative_to(ROOT)}: \\Zahl{k} = {vorhanden.get(k)!r}, an {rev} gezählt: {z[k]!r}")
            if falsch:
                fehler = True
        if fehler:
            print("Bitte `python3 tools/paper_zahlen.py` laufen lassen und paper/zahlen.tex sowie paper/zahlen-en.tex committen.")
            return 1
        geprueft = "paper/zahlen.tex und paper/zahlen-en.tex" if AUS_EN.exists() else "paper/zahlen.tex"
        print(f"OK: {geprueft} passen zu den Quellen am Commit {rev}")
        return 0
    rev = a.rev or "HEAD"
    basis, datum, tage = zaehlen_basis(rev)
    z_de = lokalisiere(basis, datum, tage, "de")
    z_en = lokalisiere(basis, datum, tage, "en")
    extra: dict[str, str] = {}
    for k in ("Deklarationen", "IssuesOffen", "IssuesGeschlossen"):
        if k in alt:
            extra[k] = alt[k].replace("\\,", "")
    if a.axiome:
        extra.update(axiome())
    if a.issues:
        extra.update(issues())
    z_de.update(extra)
    z_en.update(extra)
    AUS.write_text(tex(z_de, "de"), encoding="utf-8")
    AUS_EN.write_text(tex(z_en, "en"), encoding="utf-8")
    print(f"{AUS.relative_to(ROOT)} und {AUS_EN.relative_to(ROOT)} geschrieben ({len(z_de)} Zahlen, Commit {z_de['Commit']})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
