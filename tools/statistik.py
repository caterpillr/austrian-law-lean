#!/usr/bin/env python3
"""Zählt für die Seite „Statistik“ (`site/statistik.md`), was im Lean-Code steht: Deklarationen nach Art, Art der Beweise, Größe der
Module, Vermerke zum Gesetzestext, dazu Wachstum und Commits aus der Git-Geschichte.

Gezählt wird im Text ohne Kommentare. Die Art eines Beweises wird aus den Taktiken geschätzt, die darin vorkommen; Lean läuft dafür
nicht.

    python3 tools/statistik.py     # alle Zahlen auf der Konsole
"""
from __future__ import annotations

import collections
import datetime
import functools
import re
import statistics
import subprocess
import sys
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from pathlib import Path
from typing import NamedTuple

sys.path.insert(0, str(Path(__file__).resolve().parent))
import codezeilen  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
ARTEN = ("theorem", "lemma", "example", "def", "abbrev", "structure", "inductive", "class", "instance", "axiom", "opaque")
_VORSATZ = r"(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|partial|unsafe|scoped|local)\s+)*"
_DEKLARATION = re.compile(rf"^[ \t]*{_VORSATZ}({'|'.join(ARTEN)})\b", re.M)
_ZEICHENKETTE = re.compile(r'"(?:\\.|[^"\\])*"', re.S)
_BEWEIS = re.compile(r":=\s*by\b")
_ZUWEISUNG = re.compile(r":=")
_ENDE = re.compile(r"^(?:end|namespace|section|open|set_option|variable|mutual|#\w+|deriving|attribute)\b", re.M)
# Satz mit Variablen: ein Parameter nach dem Namen oder ein ∀ in der Aussage
_PARAMETER = re.compile(r"^\s*(?:theorem|lemma|example)?\s*(?:[^\s({\[:]+\s*)?[({\[⦃]")
_VERBOTEN = re.compile(r"\b(sorry|admit|native_decide)\b")
_TAKTIK = re.compile(r"\b(decide|omega|simp|simp_all|simpa|rfl|rw|cases|rcases|obtain|induction|unfold|exact|refine|apply|intro|constructor|split|"
                     r"by_cases|have|show|calc|grind|subst|contradiction|exfalso|left|right|exists|funext|ext|dsimp|change|generalize|"
                     r"match|nomatch|specialize|injection|all_goals|repeat|first|norm_cast|ac_rfl|bv_decide|trivial|assumption)\b")
BEWEISARTEN = ("decide", "rfl", "omega", "simp", "term", "schritte")


class Modul(NamedTuple):
    pfad: str
    code: int
    kommentar: int
    arten: dict[str, int]
    allgemein: int        # Sätze (ohne Beispiele) mit Variablen
    beweise: dict[str, int]
    taktiken: dict[str, int]
    verboten: int
    wertung: int          # Definitionen, deren Ergebnis eine Wertung ist
    schluessel: int       # @key
    nicht_modelliert: int


def beweisart(beweis: str | None) -> str:
    """`beweis`: der Text nach `:= by`, sonst None (Beweis als Term)."""
    if beweis is None:
        return "term"
    gefunden = set(_TAKTIK.findall(beweis))
    if len(gefunden) == 1:
        eine = next(iter(gefunden))
        if eine in BEWEISARTEN:
            return eine
    return "schritte"


def _aussage_und_beweis(text: str) -> tuple[str, str | None]:
    if m := _BEWEIS.search(text):
        return text[:m.start()], text[m.end():]
    letzte = None
    for letzte in _ZUWEISUNG.finditer(text):
        pass
    if letzte is None:
        return text, None
    rest = text[letzte.end():]
    return text[:letzte.start()], (rest if rest.strip() == "rfl" else None)


def zaehle_modul(text: str, pfad: str = "") -> Modul:
    ohne = codezeilen.lean_ohne_kommentare(text)
    code, kommentar = codezeilen._vergleiche(text, ohne)
    blank = _ZEICHENKETTE.sub('""', ohne)
    arten: collections.Counter[str] = collections.Counter()
    beweise: collections.Counter[str] = collections.Counter()
    taktiken: collections.Counter[str] = collections.Counter()
    allgemein = wertung = 0
    stellen = list(_DEKLARATION.finditer(blank))
    for k, m in enumerate(stellen):
        art = m[1]
        arten[art] += 1
        ende = stellen[k + 1].start() if k + 1 < len(stellen) else len(blank)
        if schluss := _ENDE.search(blank, m.end(), ende):
            ende = schluss.start()
        rumpf = blank[m.end():ende]
        if art in ("theorem", "lemma", "example"):
            aussage, beweis = _aussage_und_beweis(rumpf)
            beweise[beweisart(beweis)] += 1
            taktiken.update(_TAKTIK.findall(beweis or ""))
            if art != "example" and (_PARAMETER.match(aussage) or "∀" in aussage):
                allgemein += 1
        elif art in ("def", "abbrev"):
            kopf = re.split(r":=|\n\s*\|", rumpf, maxsplit=1)[0]
            wertung += bool(re.search(r"\bWertung\s*\)?\s*$", kopf))
    return Modul(pfad, code, kommentar, dict(arten), allgemein, dict(beweise), dict(taktiken), len(_VERBOTEN.findall(blank)), wertung,
                 len(re.findall(r"@key\b", text)), len(re.findall(r"@nicht-modelliert\b", text)))


def _lies(pfad: str) -> Modul:
    return zaehle_modul((ROOT / pfad).read_text(encoding="utf-8"), pfad)


@functools.cache
def module() -> tuple[Modul, ...]:
    pfade = sorted(f.relative_to(ROOT).as_posix() for f in (ROOT / "AustrianLawLean").rglob("*.lean"))
    with ProcessPoolExecutor(3) as pool:
        return tuple(pool.map(_lies, pfade, chunksize=200))


def summe(feld: str, mod: tuple[Modul, ...]) -> collections.Counter[str]:
    aus: collections.Counter[str] = collections.Counter()
    for m in mod:
        aus.update(getattr(m, feld))
    return aus


def groessen(mod: tuple[Modul, ...]) -> dict[str, int]:
    code = [m.code for m in mod]
    return {"mittel": round(statistics.mean(code)), "median": round(statistics.median(code)), "groesste": max(code)}


def _git(*args: str) -> str:
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout


def _am_commit(commit: str) -> tuple[int, int]:
    """(Lean-Module, Sätze) an einem Commit."""
    dateien = sum(1 for p in _git("ls-tree", "-r", "--name-only", commit, "AustrianLawLean").splitlines() if p.endswith(".lean"))
    muster = r"^\s*(@\[[^]]*\]\s*)?((private|protected)\s+)*(theorem|lemma)\s"
    zeilen = subprocess.run(["git", "grep", "-cE", muster, commit, "--", "AustrianLawLean/*.lean"], cwd=ROOT, capture_output=True,
                            text=True).stdout.splitlines()
    return dateien, sum(int(z.rsplit(":", 1)[1]) for z in zeilen)


def geschichte(hoechstens: int = 10) -> dict | None:
    """Commits und Wachstum je Woche (letzter Commit jeder Kalenderwoche). None, wenn die Geschichte fehlt (flacher Klon oder
    Kopie ohne Git wie in `verify/check_negative.sh`)."""
    flach = subprocess.run(["git", "rev-parse", "--is-shallow-repository"], cwd=ROOT, capture_output=True, text=True)
    if flach.returncode != 0 or flach.stdout.strip() != "false":
        return None
    tage: dict[tuple[int, int], tuple[str, str]] = {}   # Kalenderwoche: (Commit, Tag)
    commits = 0
    erster = ""
    for zeile in _git("log", "--first-parent", "--reverse", "--format=%H %cs").splitlines():
        commit, tag = zeile.split()
        erster = erster or tag
        jahr, woche, _ = datetime.date.fromisoformat(tag).isocalendar()
        tage[jahr, woche] = (commit, tag)
    commits = int(_git("rev-list", "--count", "HEAD"))
    punkte = list(tage.values())
    schritt = -(-len(punkte) // hoechstens)
    punkte = punkte[::-1][::schritt][::-1]
    with ThreadPoolExecutor(3) as pool:
        werte = list(pool.map(lambda p: _am_commit(p[0]), punkte))
    return {"commits": commits, "seit": erster, "wochen": [(tag, *w) for (_, tag), w in zip(punkte, werte)]}


# --- Tabellen für die Webseite -------------------------------------------------------------------------

def wort(w: str) -> str:
    """Ein Wort der Sprache Lean. Mit Klasse, damit `site/build.py` darin keinen Namen aus der API-Dokumentation sucht."""
    return f'<code class="lean-wort">{w}</code>'


ERKLAERUNG_ARTEN = {
    "theorem": "Ein bewiesener Satz mit Namen. Andere Beweise können ihn verwenden.",
    "example": "Eine Probe ohne Namen: Lean rechnet nach, dass das Ergebnis stimmt.",
    "def": "Eine Definition: eine Regel, eine Berechnung oder ein Wert, etwa eine Frist oder ein Betrag.",
    "inductive": "Eine Liste von Möglichkeiten, etwa die Rechtsformen oder die Gründe für eine Entlassung.",
    "structure": "Ein Bündel von Angaben, etwa alles, was man über einen Vertrag wissen muss.",
    "instance": "Sagt Lean, wie ein Typ zu einer allgemeinen Eigenschaft kommt, etwa wie man zwei Werte vergleicht.",
    "abbrev": "Ein kurzer Name für etwas, das es schon gibt.",
    "class": "Eine allgemeine Eigenschaft, die mehrere Typen haben können.",
}
ERKLAERUNG_BEWEISE = {
    "decide": (f"Ausrechnen ({wort('decide')})", "Lean rechnet die Aussage selbst aus oder geht alle Möglichkeiten durch."),
    "schritte": ("Mehrere Schritte", "Der Beweis verbindet verschiedene Schritte, etwa Fallunterscheidung und Umformung."),
    "simp": (f"Vereinfachen ({wort('simp')})", "Lean vereinfacht die Aussage mit bekannten Regeln, bis nichts mehr zu zeigen ist."),
    "term": ("Direkt angegeben", "Der Beweis steht als Ausdruck da, oft als Verweis auf einen anderen Satz."),
    "rfl": (f"Gleich nach Definition ({wort('rfl')})", "Beide Seiten sind nach dem Einsetzen der Definitionen dasselbe."),
    "omega": (f"Rechnen mit ganzen Zahlen ({wort('omega')})", "Ein Verfahren für Gleichungen und Ungleichungen mit ganzen Zahlen."),
}


def zahl(n: int) -> str:
    return f"{n:,}".replace(",", " ")


def prozent(teil: int, ganzes: int) -> str:
    p = 100 * teil / ganzes if ganzes else 0
    return "unter 1 %" if 0 < p < 1 else f"{p:.0f} %"


def tabelle(kopf: str, zeilen: list[tuple[str, int]], einheit: str = "Anzahl") -> str:
    return "\n".join([f"| {kopf} | {einheit} |", "|---|---:|", *(f"| {name} | {zahl(n)} |" for name, n in zeilen)])


def deklarationen_md(mod: tuple[Modul, ...]) -> str:
    arten = summe("arten", mod)
    aus = ["| In Lean | Anzahl | Was das ist |", "|---|---:|---|"]
    aus += [f"| {wort(a)} | {zahl(n)} | {ERKLAERUNG_ARTEN.get(a, '')} |" for a, n in arten.most_common() if a != "axiom"]
    aus.append(f"| {wort('axiom')} | {zahl(arten['axiom'])} | Eine Behauptung ohne Beweis. Hier nicht erlaubt. |")
    aus.append(f"| {wort('sorry')}, {wort('admit')}, {wort('native_decide')} | {zahl(sum(m.verboten for m in mod))} | Beweislücken und Abkürzungen. Hier nicht erlaubt. |")
    return "\n".join(aus)


def beweise_md(mod: tuple[Modul, ...]) -> str:
    beweise = summe("beweise", mod)
    ganz = sum(beweise.values())
    aus = ["| Art des Beweises | Anzahl | Anteil | Was dabei geschieht |", "|---|---:|---:|---|"]
    aus += [f"| {ERKLAERUNG_BEWEISE[a][0]} | {zahl(n)} | {prozent(n, ganz)} | {ERKLAERUNG_BEWEISE[a][1]} |" for a, n in beweise.most_common()]
    return "\n".join(aus)


def allgemein_md(mod: tuple[Modul, ...]) -> str:
    saetze = sum(m.arten.get("theorem", 0) + m.arten.get("lemma", 0) for m in mod)
    allgemein = sum(m.allgemein for m in mod)
    return (f"Von den {zahl(saetze)} Sätzen gelten {zahl(allgemein)} ({prozent(allgemein, saetze)}) allgemein, also für jeden Wert, den man "
            f"einsetzt. Die übrigen {zahl(saetze - allgemein)} halten bestimmte Fälle fest, etwa den letzten Tag einer Frist und den Tag danach.")


def taktiken_md(mod: tuple[Modul, ...], anzahl: int = 12) -> str:
    return tabelle("Befehl im Beweis", [(wort(t), n) for t, n in summe("taktiken", mod).most_common(anzahl)], "Vorkommen")


def groesse_md(mod: tuple[Modul, ...]) -> str:
    g = groessen(mod)
    return tabelle("Codezeilen je Modul", [("Durchschnitt", g["mittel"]), ("Die Hälfte der Module hat höchstens", g["median"]),
                                           ("Längstes Modul", g["groesste"])], "Zeilen")


def sprachen_md(mod: tuple[Modul, ...], andere: dict[str, codezeilen.Zeilen]) -> str:
    zeilen = [("Lean", len(mod), sum(m.code for m in mod), sum(m.kommentar for m in mod))]
    zeilen += [(s, z.dateien, z.code, z.kommentar) for s, z in andere.items() if s != "Lean"]
    aus = ["| Sprache | Dateien | Codezeilen | Kommentarzeilen |", "|---|---:|---:|---:|"]
    aus += [f"| {s} | {zahl(d)} | {zahl(c)} | {zahl(k)} |" for s, d, c, k in sorted(zeilen, key=lambda z: -z[2])]
    return "\n".join(aus)


def geschichte_md(mod: tuple[Modul, ...], g: dict | None, tag_text) -> str:
    """Der letzte Punkt ist der Stand dieses Baus und kommt aus `mod` (ohne Zeilen in Kommentaren, wie im Überblick)."""
    if g is None:
        return "*Für diesen Bau liegt die Git-Geschichte nicht vor.*"
    arten = summe("arten", mod)
    wochen = [*g["wochen"][:-1], (g["wochen"][-1][0], len(mod), arten["theorem"] + arten["lemma"])]
    groesste = max(s for _, _, s in wochen)
    aus = [f"Der erste Commit ist vom {tag_text(g['seit'])}, insgesamt sind es {zahl(g['commits'])}. Der Verlauf:", "",
           "| Stand | Lean-Module | Bewiesene Sätze | |", "|---|---:|---:|---|"]
    aus += [f'| {tag_text(tag)} | {zahl(m)} | {zahl(s)} | <span class="balken wachstum"><i style="width:{100 * s / groesste:.0f}%"></i></span> |'
            for tag, m, s in wochen]
    return "\n".join(aus)


if __name__ == "__main__":
    alle = module()
    print("Module", len(alle), "Code", sum(m.code for m in alle), "Kommentar", sum(m.kommentar for m in alle), groessen(alle))
    print("Arten", dict(summe("arten", alle).most_common()))
    print("Sätze mit Variablen", sum(m.allgemein for m in alle), "Wertung", sum(m.wertung for m in alle),
          "verboten", sum(m.verboten for m in alle), [m.pfad for m in alle if m.verboten][:5])
    print("Beweise", dict(summe("beweise", alle).most_common()))
    print("Taktiken", summe("taktiken", alle).most_common(15))
    print("@key", sum(m.schluessel for m in alle), "@nicht-modelliert", sum(m.nicht_modelliert for m in alle))
    print("Geschichte", geschichte())
