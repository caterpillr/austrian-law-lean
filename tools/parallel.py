#!/usr/bin/env python3
"""Eine Schleife über viele Dateien auf bis zu vier Prozesse verteilen (nur Standardbibliothek).

Das Muster (Harald, 21. 12. 2026): alle Namen auflisten, mit festem Seed mischen, in rund 20 gleich große Gruppen teilen, die
Gruppen mit höchstens vier Prozessen abarbeiten und die Ergebnisse am Ende nach Name sortiert zusammenführen. Das Mischen
verteilt schwere und leichte Dateien gleichmäßig auf die Gruppen; die Sortierung am Ende macht die Ausgabe unabhängig davon,
welcher Prozess wann fertig wird. Mit gleichen Eingaben ist die Ausgabe damit bei jedem Lauf dieselbe.

Gebrauch:

    import parallel

    def arbeit(gruppe: list[str]) -> list[tuple[str, object]]:   # eine Funktion auf oberster Ebene (sie wird zu den Prozessen geschickt)
        return [(name, pruefe(name)) for name in gruppe]

    ergebnis = parallel.verteilen(arbeit, namen)                   # {name: Ergebnis}, nach Name sortiert

`arbeit` bekommt eine Liste von Namen und liefert eine Liste von `(Name, Ergebnis)`; Ergebnisse müssen sich pickeln lassen.
Was `arbeit` an Zustand braucht (Zwischenspeicher, Schalter wie `zitate.OFFLINE`), richtet sie selbst ein: Die Prozesse starten
frisch (je nach Python-Version `fork`, `forkserver` oder `spawn`) und behalten den Zustand zwischen zwei Gruppen.

Die Zahl der Prozesse ist höchstens `MAX_PROZESSE` (4) und höchstens die Zahl der Kerne; die Umgebungsvariable `PRUEFUNG_PROZESSE`
senkt sie weiter (`1`: alles im eigenen Prozess, ohne Pool, etwa zum Suchen von Fehlern oder in einem Prüfstand mit einem Kern).
"""

from __future__ import annotations

import concurrent.futures
import os
import random
from collections.abc import Callable, Iterable
from typing import Any

MAX_PROZESSE = 4
GRUPPEN = 20
SEED = 0


def prozesse(wunsch: int = MAX_PROZESSE) -> int:
    """Zahl der Prozesse: `wunsch` (höchstens `MAX_PROZESSE`), höchstens die Zahl der Kerne, gesenkt durch `PRUEFUNG_PROZESSE`."""
    n = min(wunsch, MAX_PROZESSE, os.cpu_count() or 1)
    env = os.environ.get("PRUEFUNG_PROZESSE", "")
    if env.isdigit() and int(env) >= 1:
        n = min(n, int(env))
    return max(n, 1)


def gruppen_bilden(namen: Iterable[str], gruppen: int = GRUPPEN, seed: int = SEED) -> list[list[str]]:
    """Die Namen (sortiert, dann mit `random.Random(seed)` gemischt) in höchstens `gruppen` gleich große Gruppen teilen
    (die Größen unterscheiden sich um höchstens 1). Gleiche Namen und gleicher Seed ergeben dieselben Gruppen."""
    liste = sorted(set(namen))
    random.Random(seed).shuffle(liste)
    n = max(1, min(gruppen, len(liste)))
    grundgroesse, rest = divmod(len(liste), n)
    aus, start = [], 0
    for i in range(n):
        ende = start + grundgroesse + (1 if i < rest else 0)
        aus.append(liste[start:ende])
        start = ende
    return [g for g in aus if g]


def verteilen(arbeit: Callable[[list[str]], list[tuple[str, Any]]], namen: Iterable[str], *, gruppen: int = GRUPPEN,
              wunsch: int = MAX_PROZESSE, seed: int = SEED) -> dict[str, Any]:
    """`arbeit` über die Gruppen der Namen laufen lassen; Ergebnis: `{Name: Ergebnis}`, nach Name sortiert.

    Ein Fehler in `arbeit` bricht den ganzen Lauf mit derselben Ausnahme ab (wie in einer Schleife ohne Prozesse)."""
    teile = gruppen_bilden(namen, gruppen, seed)
    n = prozesse(wunsch)
    if n <= 1 or len(teile) <= 1:
        ergebnisse = [arbeit(t) for t in teile]
    else:
        with concurrent.futures.ProcessPoolExecutor(max_workers=n) as pool:
            ergebnisse = list(pool.map(arbeit, teile))
    zusammen: dict[str, Any] = {}
    for liste in ergebnisse:
        for name, wert in liste:
            if name in zusammen:
                raise ValueError(f"{name}: von zwei Gruppen geliefert")
            zusammen[name] = wert
    return dict(sorted(zusammen.items()))
