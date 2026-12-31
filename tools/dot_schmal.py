#!/usr/bin/env python3
"""Macht die Bilder zum Grunderwerb beim Rendern schmal (< 800 pt): Ein Endkasten, zu dem mehrere Fragen führen, wird für
jede Frage einmal gezeichnet und steht rechts neben ihr. Die DOT-Datei im Repo
bleibt unverändert (sie muss der Ausgabe von Lean entsprechen)."""
import re
import sys

text = sys.stdin.read()
kante = re.compile(r'^\s*"([^"]+)" -> "([^"]+)" \[label="([^"]*)"\];$', re.M)
knoten = {m.group(1): m.group(0) for m in re.finditer(r'^\s*"([^"]+)" \[label=.*\];$', text, re.M)}
ende = {k for k, z in knoten.items() if "peripheries=2" in z}
zahl: dict[str, int] = {}
for m in kante.finditer(text):
    zahl[m.group(2)] = zahl.get(m.group(2), 0) + 1
neu: list[str] = []
laufend: dict[str, int] = {}


# Eine Frage mit genau einer Folgefrage: Ihr erster Endkasten steht rechts daneben, ein zweiter darunter (die Folgefrage
# rückt dafür eine Stufe tiefer).
kinder: dict[str, list[str]] = {}
for m in kante.finditer(text):
    kinder.setdefault(m.group(1), []).append(m.group(2))
kette = {k for k, c in kinder.items() if sum(x not in ende for x in c) == 1}
daneben: set[str] = set()


def ersetze(m: re.Match) -> str:
    von, nach, wort = m.group(1), m.group(2), m.group(3)
    ziel = nach
    if nach in ende and zahl[nach] > 1:
        laufend[nach] = laufend.get(nach, 0) + 1
        ziel = f"{nach}#{laufend[nach]}"
        neu.append(knoten[nach].replace(f'"{nach}" [', f'"{ziel}" [', 1))
    extra = ""
    if nach not in ende:
        zwei = sum(x in ende for x in kinder[von]) > 1
        extra = ", weight=10, minlen=2" if von in kette and zwei else ", weight=10"
    elif von in kette and von not in daneben:
        neu.append(f'  {{ rank=same; "{von}"; "{ziel}"; }}')
        daneben.add(von)
    return f'  "{von}" -> "{ziel}" [label="{wort}"{extra}];'


text = kante.sub(ersetze, text)
for k in laufend:
    text = text.replace(knoten[k] + "\n", "")
sys.stdout.write(text.rstrip().removesuffix("}") + "\n".join(neu) + "\n}\n")
