#!/usr/bin/env python3
"""Vorprüfung vor dem Review: Muster, die Reviews häufig finden und die sich mechanisch erkennen lassen.

    python3 tools/vorpruefung.py AustrianLawLean/X/Y.lean …
    python3 tools/vorpruefung.py --gegen main          # alle gegenüber main geänderten Module

Ausgabe je Treffer `Datei:Zeile: [Prüfung] Hinweis`, Ausgang immer 0 (keine Gate-Spalte). Jeden Hinweis lesen und
beheben oder begründen. Offline, ohne Lean-Bau.

Prüfungen:

* `uebersicht`: Modul mit Frist, Meldepflicht, Betrag oder Altersgrenze, das keine Übersichtsseite verlinkt.
* `covid`: Modul rechnet ein Fristende für eine Verfahrenshandlung, sagt aber nichts zur Fristenunterbrechung im Frühjahr 2020.
* `durchreichen`: Funktion mit `@key`, die nur eine Eingabe zurückgibt.
* `frage`: Antwort mit mehr als fünf Sätzen, Anrede „du“, Frage ohne Österreich oder Bundesland.
* `satzname`: Satzname, den es im Projekt schon gibt.
* `stellen`: Modul mit Fassungszeile, aber ohne jedes `@key` und `@nicht-modelliert` (`tools/stellen.py` prüft es dann nicht).

Nicht hier (vorhanden): Grenzen und Daten ±1 (`tools/mutiere.py`), Stellen ohne Tag (`tools/stellen.py`), Umkehrschluss
und `let _ :=` (`tools/hinweise.py`), ungenutzte Parameter (Lean-Warnung mit `--wfail`).
"""

from __future__ import annotations

import argparse
import functools
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

SEITEN = ("fristen", "meldepflichten", "betraege", "altersgrenzen", "aufbewahrung")
LAENDER = ("Österreich|österreichisch|Wien|Niederösterreich|Oberösterreich|Salzburg|Tirol|Vorarlberg|Kärnten|"
           "Steiermark|steirisch|Burgenland|burgenländisch|Kärntner|Tiroler|Wiener|Salzburger|Vorarlberger")
LAND = re.compile(rf"\b(?:{LAENDER})")
# Strafrahmen und Höchstbeträge stehen auf keiner Übersichtsseite
ALLTAG = re.compile(r"(?i)frist|meldepflicht|anzeigepflicht|rechtzeitig|fristgerecht|verjaehr|altersgrenze|mindestalter|"
                    r"gebuehr(?!t)|zuschuss|beitrag")
# Verfahrenshandlungen, deren Fristen im Frühjahr 2020 unterbrochen oder gehemmt sein konnten
HANDLUNG = re.compile(r"(?i)antrag|geltend|einspruch|beschwerde|klage|verjaehr|binnen|anmeld|berufung|einwend|widerspruch")
ENDE = re.compile(r"\b(?:Fristende|tagesfristEnde\w*|plusTage|plusWochen|plusMonate|plusJahre)\b")
COVID = re.compile(r"(?i)2020|covid|corona|Fristenunterbrechung|16/2020")
ABSCHNITT = re.compile(r"^(?:/--|/-!|@\[|(?:private |protected |noncomputable )*(?:def|abbrev|theorem|lemma|structure|"
                       r"inductive|instance|example)\b|namespace\b|end\b|open\b|section\b|set_option\b)", re.M)
DEKL = re.compile(r"(?:/--(?P<doc>(?:(?!-/).)*)-/\s*)?(?:@\[[^\]]*\]\s*)?(?:set_option[^\n]*\bin\s+)?"
                  r"(?:private |protected )?(?P<art>def|abbrev|theorem|lemma)\s+(?P<name>[^\s:({\[]+)", re.S)


def zeile(src: str, pos: int) -> int:
    return src.count("\n", 0, pos) + 1


def deklarationen(src: str):
    """(Art, Name, Doc, Signatur, Rumpf, Zeile) je Deklaration auf oberster Ebene."""
    for m in DEKL.finditer(src):
        n = ABSCHNITT.search(src, m.end())
        teil = src[m.end(): n.start() if n else len(src)]
        teil = re.sub(r"--[^\n]*", "", teil)
        sig, _, rumpf = teil.partition(":=")
        if not rumpf:  # Gleichungsform `| muster => wert`
            k = re.search(r"\n\s*\|", teil)
            sig, rumpf = (teil[:k.start()], teil[k.start():]) if k else (teil, "")
        yield m["art"], m["name"], m["doc"] or "", sig, rumpf, zeile(src, m.start("art"))


def ist_beitrag(rel: str) -> bool:
    """Modul mit Zeilen einer Übersichtsseite (Beitrag je Gesetz)."""
    return rel.split("/")[1:2] in (["Alltagsfristen"], ["Meldepflichten"], ["Betraege"], ["Altersgrenzen"], ["Aufbewahrung"])


@functools.cache
def seitentext(wurzel: Path) -> str:
    teile = [wurzel / "site" / f"{s}.md" for s in SEITEN]
    for s in SEITEN:  # Beiträge je Gesetz (tools/uebersicht_beitraege.py) und ihre Module
        teile += sorted((wurzel / "site/beitraege" / s).glob("*.md"))
        ordner = "Alltagsfristen" if s == "fristen" else s.capitalize()
        teile += sorted((wurzel / "AustrianLawLean" / ordner).glob("*.lean"))
    return "\n".join(p.read_text(encoding="utf-8") for p in teile if p.is_file())


def uebersicht(rel: str, src: str, wurzel: Path):
    if "/Fragen/" in rel or "/Faelle/" in rel or rel.endswith("Uebersicht.lean") or ist_beitrag(rel):
        return
    modul = rel.removesuffix(".lean").replace("/", ".")
    alle = seitentext(wurzel)
    if rel in alle or re.search(rf"^import {re.escape(modul)}$", alle, re.M):
        return
    for art, name, _, _, _, z in deklarationen(src):
        if art in ("def", "abbrev") and ALLTAG.search(name):
            yield z, "uebersicht", (f"`{name}`: Frist, Meldung oder Betrag, aber keine Übersichtsseite verlinkt das "
                                    "Modul (site/fristen.md u. a.; ergänzen oder im Bericht begründen)")
            return


def covid(rel: str, src: str, wurzel: Path):
    if "/Fragen/" in rel or rel.endswith("Uebersicht.lean") or ist_beitrag(rel) or COVID.search(src):
        return
    for art, name, _, _, rumpf, z in deklarationen(src):
        if art in ("def", "abbrev") and HANDLUNG.search(name) and ENDE.search(rumpf):
            yield z, "covid", f"`{name}` rechnet ein Fristende; Fristenunterbrechung 2020 nirgends erwähnt"
            return


def durchreichen(rel: str, src: str, wurzel: Path):
    for art, name, doc, sig, rumpf, z in deklarationen(src):
        if art not in ("def", "abbrev") or "@key" not in doc:
            continue
        namen = {w for g in re.findall(r"\(([^():]+):", sig) for w in g.split()}
        r = rumpf.strip()
        atom = r"(?:[A-Za-z_]\w*)(?:\.[A-Za-z_]\w*)*"
        if re.fullmatch(rf"!?{atom}", r) and r.lstrip("!").split(".")[0] in namen:
            yield z, "durchreichen", f"`{name}` gibt nur die Eingabe `{r}` zurück und trägt `@key`: rechnet es die Stelle?"


def frage(rel: str, src: str, wurzel: Path):
    if "/Fragen/" not in rel:
        return
    ohne_land = []
    for m in re.finditer(r"/--\s*\*\*Frage:\*\*(?P<f>.*?)\*\*Antwort:\*\*(?P<a>.*?)-/", src, re.S):
        z = zeile(src, m.start())
        a = " ".join(m["a"].split())
        # Klammerbelege, Abkürzungen und Ordnungszahlen beenden keinen Satz
        glatt = re.sub(r"\([^()]*\)", "", a)
        glatt = re.sub(r"\b(?:Abs|Art|Z|lit|bzw|ff|usw|etc|vgl|Nr|BGBl|S|z|B|d|h|u|a|Mio|Mrd)\.|\d+\.", "", glatt)
        n = len(re.findall(r"[.!?](?=\s+[A-ZÄÖÜ]|\s*$)", glatt))
        if n > 5:
            yield z, "frage", f"Antwort hat {n} Sätze (höchstens fünf)"
        ganz = m["f"] + " " + a
        if re.search(r"\b(?:[Dd]u|[Dd]ich|[Dd]ir|[Dd]ein\w*)\b", re.sub(r"[„»‚][^“«‘]*[“«‘]", "", ganz)):
            yield z, "frage", "Anrede ‚du‘ statt ‚Sie‘"
        if not LAND.search(ganz):
            ohne_land.append(z)
    if ohne_land:
        yield (ohne_land[0], "frage", f"{len(ohne_land)} Fragen nennen weder Österreich noch das Bundesland "
               f"(Zeilen {', '.join(map(str, ohne_land))})")


SATZ = re.compile(r"^(?:@\[[^\]]*\]\s*)?(private )?theorem\s+([^\s:({\[]+)", re.M)


@functools.cache
def satznamen(wurzel: Path) -> dict[str, list[str]]:
    d: dict[str, list[str]] = {}
    for p in sorted((wurzel / "AustrianLawLean").rglob("*.lean")):
        for m in SATZ.finditer(p.read_text(encoding="utf-8")):
            if not m[1]:
                d.setdefault(m[2], []).append(p.relative_to(wurzel).as_posix())
    return d


def satzname(rel: str, src: str, wurzel: Path):
    doppelt = [(zeile(src, m.start()), m[2]) for m in SATZ.finditer(src)
               if not m[1] and any(f != rel for f in satznamen(wurzel).get(m[2], []))]
    if doppelt:
        yield (doppelt[0][0], "satzname", "Satznamen gibt es auch in anderen Modulen: "
               + ", ".join(f"`{n}`" for _, n in doppelt))


def stellen(rel: str, src: str, wurzel: Path):
    if re.search(r"^Fassung:", src, re.M) and "@key" not in src and "@nicht-modelliert" not in src:
        yield (1, "stellen", "kein `@key` und kein `@nicht-modelliert`: tools/stellen.py prüft das Modul nicht")


PRUEFUNGEN = (uebersicht, covid, durchreichen, frage, satzname, stellen)


def pruefen(rel: str, wurzel: Path = ROOT) -> list[tuple[int, str, str]]:
    src = (wurzel / rel).read_text(encoding="utf-8")
    return sorted(t for p in PRUEFUNGEN for t in p(rel, src, wurzel))


def geaendert(basis: str, wurzel: Path) -> list[str]:
    """Module, die sich seit dem Abzweigen von `basis` geändert haben, samt nicht committeter."""
    def git(*a: str) -> list[str]:
        return subprocess.run(["git", *a], cwd=wurzel, capture_output=True, text=True, check=True).stdout.splitlines()

    mb = git("merge-base", basis, "HEAD")[0]
    namen = git("diff", "--name-only", "--diff-filter=d", mb, "--", "AustrianLawLean/")
    namen += git("ls-files", "--others", "--exclude-standard", "--", "AustrianLawLean/")
    return sorted({n for n in namen if n.endswith(".lean")})


def main(argv: list[str]) -> int:
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("dateien", nargs="*")
    p.add_argument("--gegen", metavar="ZWEIG", help="alle gegenüber dem Zweig geänderten Module")
    a = p.parse_args(argv)
    if not a.dateien and not a.gegen:
        p.error("Dateien oder --gegen angeben")
    rels = [Path(d).resolve().relative_to(ROOT).as_posix() for d in a.dateien]
    if a.gegen:
        rels += geaendert(a.gegen, ROOT)
    n = 0
    for rel in dict.fromkeys(rels):
        for z, art, text in pruefen(rel):
            print(f"{rel}:{z}: [{art}] {text}")
            n += 1
    print(f"{n} Hinweise in {len(set(rels))} Modulen.")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
