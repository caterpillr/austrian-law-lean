#!/usr/bin/env python3
"""Offline-Prüfung von site/koerperschaften.json: Pflichtfelder, eindeutige Typen, bekannte Gruppen, Dokumentnummern des RIS,
https-Adressen, Webseite nur bei Einzelstücken, Zahl der Namen passt zur Anzahl, jeder abgeleitete Link zum Code und zu
den Gesetzesseiten hat ein Ziel. Die Summen der Seite rechnet
site/build.py (tools/koerperschaften.py) aus denselben Daten."""
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import koerperschaften  # noqa: E402

PFLICHT = ("typ", "gruppe", "abschnitt", "rechtsform", "anzahl_quelle", "stand", "gesetz", "paragraph", "dok", "land")
DOK = re.compile(r"(NOR|LBG|LKT|LNO|LOO|LSB|LST|LTI|LVB|LWI)\d{8}")
LAENDER = {"Bund", "Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol",
           "Vorarlberg", "Wien"}


def pruefe(zeilen: list, gruppen) -> list[str]:
    fehler = []
    gesehen = set()
    for i, z in enumerate(zeilen):
        wo = f"koerperschaften.json[{i}] {z.get('typ', '?')!r}"
        fehlt = [f for f in PFLICHT if not isinstance(z.get(f), str) or not z[f].strip()]
        if fehlt:
            fehler.append(f"{wo}: leer oder fehlend: {', '.join(fehlt)}")
            continue
        if z["typ"] in gesehen:
            fehler.append(f"{wo}: Typ doppelt")
        gesehen.add(z["typ"])
        if z["gruppe"] not in gruppen:
            fehler.append(f"{wo}: unbekannte Gruppe {z['gruppe']!r}")
        for x in [z] + z.get("weitere", []):
            if not DOK.fullmatch(str(x.get("dok", ""))):
                fehler.append(f"{wo}: keine Dokumentnummer des RIS: {x.get('dok')!r}")
            if x.get("land") not in LAENDER:
                fehler.append(f"{wo}: unbekanntes Land {x.get('land')!r}")
        n = z.get("anzahl")
        if n is not None and (not isinstance(n, int) or isinstance(n, bool) or n < 1):
            fehler.append(f"{wo}: anzahl ist weder leer noch eine positive Zahl")
        namen = z.get("namen") or []
        if namen and n is not None and len(namen) != n:
            fehler.append(f"{wo}: {len(namen)} Namen, Anzahl {n}")
        if len(set(namen)) != len(namen):
            fehler.append(f"{wo}: Name doppelt")
        for url in (z.get("webseite"), z.get("anzahl_url")):
            if url and not (url.startswith("https://") and "utm_" not in url and "?" not in url):
                fehler.append(f"{wo}: Adresse ohne https oder mit Parametern: {url}")
        if not isinstance(z.get("mindestens", False), bool) or (z.get("mindestens") and n is None):
            fehler.append(f"{wo}: mindestens braucht wahr/falsch und eine Anzahl")
        for name, url in (z.get("namen_web") or {}).items():
            if name not in namen:
                fehler.append(f"{wo}: Webseite zu unbekanntem Namen {name!r}")
            if not (url.startswith("https://") and "utm_" not in url and "?" not in url):
                fehler.append(f"{wo}: Adresse ohne https oder mit Parametern: {url}")
        if z.get("webseite") and n != 1:
            fehler.append(f"{wo}: Webseite nur bei Einzelstücken")
    for gruppe in gruppen:
        if not any(z.get("gruppe") == gruppe for z in zeilen):
            fehler.append(f"Gruppe ohne Einträge: {gruppe}")
    return fehler


def main() -> int:
    zeilen = koerperschaften.koerper_laden()
    fehler = pruefe(zeilen, koerperschaften.KOERPER_GRUPPEN)
    if not fehler:
        fehler = koerperschaften.pruefe_links(zeilen, koerperschaften.zuordnung())
    for f in fehler:
        print(f)
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
