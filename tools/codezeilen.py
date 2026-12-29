#!/usr/bin/env python3
"""Zählt die Codezeilen des Projekts je Sprache, für die Seite „Statistik“ (`tools/statistik.py`).

Eine Zeile zählt als Code, wenn nach Abzug der Kommentare etwas übrig bleibt, und als Kommentar, wenn sie nur Kommentar enthält.
Leerzeilen zählen nie. Bei Python gelten Docstrings als Kommentar. Bei Lean, Python und CSS werden Zeichenketten beachtet; bei
TypeScript, JavaScript, Astro und Shell entscheidet der Zeilenanfang.

    python3 tools/codezeilen.py     # Tabelle: Sprache, Dateien, Code, Kommentar
"""
from __future__ import annotations

import io
import re
import tokenize
from pathlib import Path
from typing import Callable, NamedTuple

ROOT = Path(__file__).resolve().parent.parent


class Zeilen(NamedTuple):
    dateien: int
    code: int
    kommentar: int


_LEAN = re.compile(r"""/-|--[^\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^\\'\n])'""", re.S)
_LEAN_BLOCK = re.compile(r"/-|-/")
_CSS = re.compile(r"""/\*.*?(?:\*/|\Z)|"(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'""", re.S)


def _vergleiche(text: str, ohne: str) -> tuple[int, int]:
    """`ohne`: derselbe Text ohne Kommentare, mit denselben Zeilenumbrüchen."""
    alle = sum(1 for z in text.split("\n") if z.strip())
    code = sum(1 for z in ohne.split("\n") if z.strip())
    return code, alle - code


def lean_ohne_kommentare(text: str) -> str:
    """Derselbe Text ohne Kommentare, mit denselben Zeilenumbrüchen."""
    teile: list[str] = []
    i = 0
    while m := _LEAN.search(text, i):
        teile.append(text[i:m.start()])
        i = m.end()
        if m[0] == "/-":   # Blockkommentare sind verschachtelt
            tiefe = 1
            while tiefe:
                b = _LEAN_BLOCK.search(text, i)
                if b is None:
                    i = len(text)
                    break
                tiefe += 1 if b[0] == "/-" else -1
                i = b.end()
            teile.append("\n" * text.count("\n", m.start(), i))
        elif not m[0].startswith("--"):
            teile.append(m[0])
    teile.append(text[i:])
    return "".join(teile)


def lean(text: str) -> tuple[int, int]:
    return _vergleiche(text, lean_ohne_kommentare(text))


def css(text: str) -> tuple[int, int]:
    return _vergleiche(text, _CSS.sub(lambda m: "\n" * m[0].count("\n") if m[0].startswith("/*") else m[0], text))


def python(text: str) -> tuple[int, int]:
    neben = {tokenize.COMMENT, tokenize.NL, tokenize.NEWLINE, tokenize.INDENT, tokenize.DEDENT, tokenize.ENDMARKER}
    marken = [t for t in tokenize.generate_tokens(io.StringIO(text).readline) if t.type not in (tokenize.COMMENT, tokenize.NL)]
    code: set[int] = set()
    for k, t in enumerate(marken):
        if t.type in neben:
            continue
        allein = (t.type == tokenize.STRING and (k == 0 or marken[k - 1].type in neben)
                  and marken[k + 1].type in (tokenize.NEWLINE, tokenize.ENDMARKER))
        if not allein:   # eine Zeichenkette als ganze Anweisung ist ein Docstring
            code.update(range(t.start[0], t.end[0] + 1))
    zeilen = text.split("\n")
    voll = {n for n, z in enumerate(zeilen, 1) if z.strip()}
    return len(voll & code), len(voll - code)


def _nach_anfang(einzeln: tuple[str, ...], bloecke: dict[str, str]) -> Callable[[str], tuple[int, int]]:
    def zaehle(text: str) -> tuple[int, int]:
        code = kommentar = 0
        ende = ""
        for z in map(str.strip, text.split("\n")):
            if not z:
                continue
            rest = z
            if not ende:
                if z.startswith(einzeln):
                    kommentar += 1
                    continue
                anfang = next((a for a in bloecke if z.startswith(a)), None)
                if anfang is None:
                    code += 1
                    continue
                ende, rest = bloecke[anfang], z[len(anfang):]
            vor, da, nach = rest.partition(ende)
            if da:
                ende = ""
            if da and nach.strip():
                code += 1
            else:
                kommentar += 1
        return code, kommentar
    return zaehle


web = _nach_anfang(("//",), {"{/*": "*/}", "/*": "*/", "<!--": "-->"})


def shell(text: str) -> tuple[int, int]:
    erste, _, rest = text.partition("\n")
    code, kommentar = _nach_anfang(("#",), {})(rest if erste.startswith("#!") else text)
    return code + erste.startswith("#!"), kommentar


# Sprache: (Zähler, Muster ab der Projektwurzel). Nur eigene Quellen, nichts Erzeugtes und nichts Eingebundenes.
SPRACHEN: dict[str, tuple[Callable[[str], tuple[int, int]], tuple[str, ...]]] = {
    "Lean": (lean, ("AustrianLawLean/**/*.lean",)),
    "Python": (python, ("site/*.py", "tools/**/*.py", "verify/**/*.py")),
    "TypeScript, JavaScript und Astro": (web, ("web/*.ts", "web/*.mjs", "web/src/**/*.ts", "web/src/**/*.astro", "web/test/**/*.ts", "site/*.js")),
    "CSS": (css, ("site/*.css", "web/src/**/*.css")),
    "Shell": (shell, ("tools/*.sh", "verify/*.sh")),
}


def zaehle(wurzel: Path = ROOT, ohne: tuple[str, ...] = ()) -> dict[str, Zeilen]:
    aus: dict[str, Zeilen] = {}
    for sprache, (zaehler, muster) in SPRACHEN.items():
        if sprache in ohne:
            continue
        dateien = sorted({f for m in muster for f in wurzel.glob(m) if f.is_file()})
        werte = [zaehler(f.read_text(encoding="utf-8")) for f in dateien]
        aus[sprache] = Zeilen(len(dateien), sum(c for c, _ in werte), sum(k for _, k in werte))
    return aus


if __name__ == "__main__":
    for sprache, z in zaehle().items():
        print(f"{sprache:34} {z.dateien:6} {z.code:8} {z.kommentar:8}")
