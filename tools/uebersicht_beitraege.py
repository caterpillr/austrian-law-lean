#!/usr/bin/env python3
"""Beiträge je Gesetz zu den gemeinsamen Übersichtsseiten.

Damit zwei Beiträge zu verschiedenen Gesetzen nicht dieselben Zeilen ändern, kommen neue Einträge nicht in die Seite
selbst, sondern in eine eigene Datei `site/beitraege/<seite>/<Gesetz>.md`. Die Seite (`site/<seite>.md`) wird beim Bauen
mit diesen Dateien zusammengesetzt; eingecheckt wird nichts Erzeugtes. Aufbau einer Beitragsdatei:

    ## Arbeit
    | neue | Tabellenzeile | … |

    ### Steuer
    * **Neuer Hinweis:** …

Eine Zeile, die mit `#` beginnt, nennt wörtlich eine Überschrift der Seite. Die folgenden Tabellenzeilen kommen an das
Ende der ersten Tabelle dieses Abschnitts, Listenpunkte an das Ende seiner letzten Liste. Fehlt die Überschrift, ist das
ein Fehler (außer „## Neu, noch nicht eingeordnet“ auf der Seite „Befunde“, die dann angelegt wird). Die Zähler der
Sprungleiste („[18 (46)](#18-jahre)“) werden um die hinzugekommenen Zeilen erhöht. Die Reihenfolge ist die der Dateinamen.

Geprüft werden die Beiträge von `verify/test_uebersicht_beitraege.py`; Anleitung in AGENTS.md, Abschnitt 3.
"""
from __future__ import annotations

import re
import unicodedata
from pathlib import Path

ORDNER = "site/beitraege"
NEU = "## Neu, noch nicht eingeordnet"
PUNKT = re.compile(r"^[-*] ")


class Fehler(ValueError):
    pass


def dateien(wurzel: Path, seite: str) -> list[Path]:
    return sorted((wurzel / ORDNER / seite).glob("*.md"), key=lambda p: (p.name.casefold(), p.name))


def bloecke(text: str, name: str = "?") -> list[tuple[str, str, list[str]]]:
    """[(Überschrift, "tabelle"|"liste", Zeilen)] in Dateireihenfolge. Eine Listenzeile samt ihren eingerückten
    Fortsetzungen ist ein Block."""
    aus: list[tuple[str, str, list[str]]] = []
    kopf = None
    offen = False   # läuft gerade ein Listenpunkt?
    for z in text.splitlines():
        if z.startswith("#"):
            kopf, offen = z.rstrip(), False
        elif not z.strip() or z.startswith("<!--"):
            offen = False
        elif kopf is None:
            raise Fehler(f"{name}: Inhalt vor der ersten Überschrift: {z[:60]!r}")
        elif z.startswith("|"):
            aus.append((kopf, "tabelle", [z]))
            offen = False
        elif PUNKT.match(z):
            aus.append((kopf, "liste", [z]))
            offen = True
        elif offen and z.startswith((" ", "\t")):
            aus[-1][2].append(z)
        else:
            raise Fehler(f"{name}: weder Tabellenzeile noch Listenpunkt: {z[:60]!r}")
    return aus


def abschnitt(zeilen: list[str], kopf: str) -> tuple[int, int]:
    """Zeilenbereich [von, bis) des Abschnitts unter `kopf` (bis zur nächsten Überschrift)."""
    stellen = [i for i, z in enumerate(zeilen) if z.rstrip() == kopf]
    if len(stellen) != 1:
        raise Fehler(f"Überschrift {kopf!r}: {len(stellen)}-mal auf der Seite, erwartet genau einmal")
    von = stellen[0]
    bis = next((i for i in range(von + 1, len(zeilen)) if zeilen[i].startswith("#")), len(zeilen))
    return von, bis


def _stelle(zeilen: list[str], kopf: str, art: str) -> int:
    von, bis = abschnitt(zeilen, kopf)
    if art == "tabelle":
        i = next((i for i in range(von + 1, bis) if zeilen[i].startswith("|")), None)
        if i is None:
            raise Fehler(f"{kopf!r}: keine Tabelle im Abschnitt")
        while i < bis and zeilen[i].startswith("|"):
            i += 1
        return i
    letzte = next((i for i in range(bis - 1, von, -1) if PUNKT.match(zeilen[i])), None)
    if letzte is None:   # noch keine Liste: ans Ende des Abschnitts
        i = bis
        while i > von + 1 and not zeilen[i - 1].strip():
            i -= 1
        return i
    i = letzte + 1
    while i < bis and zeilen[i].startswith((" ", "\t")) and zeilen[i].strip():
        i += 1
    return i


def anker(kopf: str) -> str:
    """Anker einer Überschrift wie in der Markdown-Erweiterung `toc`."""
    s = unicodedata.normalize("NFKD", kopf.lstrip("# ")).encode("ascii", "ignore").decode()
    s = re.sub(r"[^\w\s-]", "", s).strip().lower()
    return re.sub(r"[-\s]+", "-", s)


def _alter(zeile: str) -> int:
    """Alter in der ersten Spalte, -1 bei Tabellenkopf und Zeilen ohne Zahl."""
    m = re.match(r"\|\s*(\d+)\s*\|", zeile)
    return int(m.group(1)) if m else -1


def zusammen(text: str, beitraege: list[tuple[str, str]], seite: str = "") -> str:
    """Seitentext mit den Beiträgen [(Dateiname, Text)]. Ohne Beiträge unverändert."""
    if not beitraege:
        return text
    zeilen = text.split("\n")
    neu: dict[str, int] = {}
    for name, inhalt in beitraege:
        for kopf, art, block in bloecke(inhalt, name):
            if seite == "befunde" and kopf == NEU and NEU not in zeilen:
                while zeilen and not zeilen[-1].strip():
                    zeilen.pop()
                zeilen += ["", NEU, "", ""]
            i = _stelle(zeilen, kopf, art)
            if seite == "altersgrenzen" and art == "tabelle":   # nach dem Alter einreihen, hinter Gleichaltrige
                while _alter(zeilen[i - 1]) > _alter(block[0]) >= 0:
                    i -= 1
            vor = [""] if art == "liste" and i and zeilen[i - 1].startswith("#") else []
            zeilen[i:i] = vor + block
            if art == "tabelle":
                neu[anker(kopf)] = neu.get(anker(kopf), 0) + 1
    aus = "\n".join(zeilen)
    for a, n in neu.items():
        aus = re.sub(rf"\[([^\[\]\n]*?) \((\d+)\)\]\(#{re.escape(a)}\)",
                     lambda m: f"[{m.group(1)} ({int(m.group(2)) + n})](#{a})", aus)
    return aus


def lies(wurzel: Path, quelle: str) -> str:
    """Text der Seite `quelle` (etwa `site/fristen.md`) samt ihren Beiträgen."""
    text = (wurzel / quelle).read_text(encoding="utf-8")
    seite = Path(quelle).stem
    if Path(quelle).parent.name != "site":
        return text
    return zusammen(text, [(p.name, p.read_text(encoding="utf-8")) for p in dateien(wurzel, seite)], seite)
