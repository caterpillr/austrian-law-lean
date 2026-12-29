#!/usr/bin/env python3
"""Stellt die einzeiligen Sammelwerte der Übersichtstests auf „ein Wert je Zeile“ um. Der Wert bleibt derselbe.

Für Branches, die noch die alte Form haben: **im Branch, vor dem Merge** laufen lassen und committen, dann mergen:

    python3 tools/uebersicht_umstellen.py && git commit -am "Übersichtstests: ein Wert je Zeile"
    git merge <ziel>

(Fehlt das Skript im Branch: `git show <ziel>:tools/uebersicht_umstellen.py | python3 -` im Wurzelverzeichnis.)
Mehrfaches Laufen ändert nichts. Konflikte bleiben nur, wo beide Seiten denselben Wert geändert haben; danach die
Prüfsummen wie gewohnt mit `--summen` des Tests bilden.
"""
from __future__ import annotations

import ast
import pathlib
import re
import sys

# Datei → [(Name, Art)]; "woerter": mit Leerzeichen verbundene Zeichenkette, "liste": Liste von Werten
WERTE = {
    "verify/test_uebersicht_fristen.py": [("ZAHLEN", "woerter"), ("BELEGE", "woerter"), ("SOLL_SUMMEN", "woerter")],
    "verify/test_uebersicht_altersgrenzen.py": [("ZAHLEN", "woerter")],
    "verify/test_uebersicht_meldepflichten.py": [("ZEILEN_JE_ABSCHNITT", "liste"), ("SOLL_ZEILEN", "liste")],
}


def umstellen(text: str, name: str, art: str) -> str:
    m = re.search(rf"^{name}(: list\[str\])? = ([\"\[].*[\"\]])$", text, re.M)
    if not m or m.group(2).startswith('" ".join('):   # schon umgestellt oder nicht vorhanden
        return text
    wert = ast.literal_eval(m.group(2))
    kopf = f"{name}{m.group(1) or ''}"
    if art == "woerter":
        woerter = wert.split()
        if " ".join(woerter) != wert:
            raise SystemExit(f"{name}: ungewöhnliche Leerzeichen, nicht umgestellt")
        neu = f'{kopf} = " ".join("""\n' + "\n".join(woerter) + '\n""".split())'
    else:
        neu = f"{kopf} = [\n" + "".join(f"    {w!r},\n".replace("'", '"') for w in wert) + "]"
    return text[:m.start()] + neu + text[m.end():]


def main(wurzel: pathlib.Path) -> None:
    for pfad, werte in WERTE.items():
        p = wurzel / pfad
        if not p.is_file():
            continue
        alt = text = p.read_text(encoding="utf-8")
        for name, art in werte:
            text = umstellen(text, name, art)
        if text != alt:
            p.write_text(text, encoding="utf-8")
            print(f"umgestellt: {pfad}")


if __name__ == "__main__":
    main(pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else pathlib.Path.cwd())
