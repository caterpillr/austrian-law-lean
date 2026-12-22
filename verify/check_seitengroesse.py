#!/usr/bin/env python3
"""Größenwächter der Webseite (AGENTS.md 3b): misst jede erzeugte HTML-Datei.

    python3 verify/check_seitengroesse.py AUSGABE   # prüfen; Ausgang 1, wenn eine Seite über der harten Grenze liegt

Regel (seit 15. 12. 2026, Haralds Entscheidung: die frühere Ratsche „große Seiten dürfen nur schrumpfen“ schadete mehr, als sie
nützte, weil Inhalt weggelassen wurde, nur damit eine Seite nicht wächst):

* **Hinweis ab 100 KB** (102 400 Byte): Die Seite ist groß; ist sie keine Liste oder Tabelle, lohnt eine Übersicht mit Unterseiten.
  Kein Fehler.
* **Fehler ab 1 MB** (`HART`): Sicherheitsnetz gegen Ausreißer (etwa versehentlich eingebettete Daten). Seiten mit eigener Grenze
  stehen in `EIGENE_GRENZE`.
* Listen ohne Hinweis (`OHNE_HINWEIS`, `OHNE_HINWEIS_VORSATZ`): gewollt auf einer Seite, sie werden nicht nach Länge zerlegt
  (DEVELOPMENT.md, Abschnitt „Listen und Tabellen“). Die harte Grenze gilt auch für sie.

AUSGABE ist die gebaute Webseite (`web/dist`, Bau mit Astro); `docs/` (doc-gen4) und `leanviz/` zählen nicht, sie erzeugt
nicht der Seitenbau. `verify/check_seitengroesse.sh` baut die Seite (`verify/bau_webseite.sh`) und ruft dieses Skript auf.
"""
from __future__ import annotations

import sys
from pathlib import Path

HINWEIS = 100 * 1024     # 102 400 Byte: ab hier ein Hinweis
HART = 1024 * 1024       # 1 MB: ab hier ein Fehler
EIGENE_GRENZE: dict[str, int] = {
    # Bis zum Bau mit Astro stand hier karte.html (4 MB, eingebettete Daten aller Gesetze; Haralds Entscheidung 14. 12. 2026).
    # Seit U4 lädt die Karte ihre Daten als eigene Datei (umfang-karte.json) nach, die Seite selbst ist klein: die Ausnahme
    # ist mit U6 entfallen, für karte.html gilt die harte Grenze wie für jede Seite.
}
UEBERSPRINGEN = ("docs", "leanviz")
OHNE_HINWEIS = ("karte.html",
                "pruefungen/arbeitsvertragscheck.html", "pruefungen/mietvertragscheck.html")  # Listen und gewollt volle Beispiele (#922)
# Modultabellen je Gesetz und Thema, Tabellen der Abgaben je Gruppe, je Gruppe kleiner Gesetze eine Tabelle aller Einträge
# (gesetze/gruppen/, tools/gesetzesgruppen.py; geteilt nach Thema, nie nach Länge), Sachgebiete (gesetze/sachgebiet/, #1122)
OHNE_HINWEIS_VORSATZ = ("inhalt/", "steuern/", "gesetze/gruppen/", "gesetze/sachgebiet/")


def messen(ausgabe: Path) -> dict[str, int]:
    """Seite (Pfad relativ zu AUSGABE) → Größe in Byte, für jede HTML-Datei außer `docs/` und `leanviz/`."""
    return {p.relative_to(ausgabe).as_posix(): p.stat().st_size for p in sorted(ausgabe.rglob("*.html"))
            if p.relative_to(ausgabe).parts[0] not in UEBERSPRINGEN}


def kb(n: int) -> str:
    return f"{n / 1024:,.1f} KB".replace(",", " ")


def main(argv: list[str]) -> int:
    if len(argv) != 1 or argv[0].startswith("--"):
        print(__doc__)
        return 2
    ausgabe = Path(argv[0])
    if not ausgabe.is_dir():
        print(f"FEHLER: {ausgabe} ist kein Verzeichnis (zuerst verify/bau_webseite.sh ausführen)")
        return 2
    groessen = messen(ausgabe)
    if not groessen:
        print(f"FEHLER: keine HTML-Dateien in {ausgabe}")
        return 2
    fehler, hinweise = [], []
    for seite, g in sorted(groessen.items(), key=lambda x: -x[1]):
        grenze = EIGENE_GRENZE.get(seite, HART)
        if g > grenze:
            fehler.append(f"{seite}: {g} Byte ({kb(g)}), über der harten Grenze von {grenze} Byte. Ausreißer? "
                          "Sonst die Seite zerlegen oder die Grenze in verify/check_seitengroesse.py bewusst anheben (mit Begründung).")
        elif g > HINWEIS and seite not in OHNE_HINWEIS and not seite.startswith(OHNE_HINWEIS_VORSATZ):
            hinweise.append(f"{seite}: {kb(g)}; ist es keine Liste, lohnt eine Übersicht mit Unterseiten (AGENTS.md 3b)")
    print(f"{len(groessen)} Seiten gemessen, größte {max(groessen.values())} Byte (Hinweis ab {HINWEIS} Byte, Fehler ab {HART} Byte).")
    for h in hinweise:
        print("Hinweis:", h)
    for f in fehler:
        print("FEHLER:", f)
    if fehler:
        return 1
    print("OK: keine Seite über der harten Grenze")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
