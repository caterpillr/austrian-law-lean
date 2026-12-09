#!/usr/bin/env python3
"""Zählt die geltenden RIS-Dokumente je Gesetz (Bundesrecht und Landesrecht) für die Karte „Wie weit ist das Projekt“.

    python3 tools/ris_umfang.py zaehlen [--datum JJJJ-MM-TT] [--cache VERZ] [--threads 3]
    python3 tools/ris_umfang.py aggregieren [--cache VERZ] [--aus site/umfang.json]

`zaehlen` holt alle konsolidierten Dokumente der Fassung vom Stichtag, Seite für Seite zu je 100 (OGD-API v2.6,
rund 1600 Seiten Bundesrecht und 1100 Seiten Landesrecht), und legt je Seite eine kleine Datei im Cache ab. Der Lauf
ist wiederaufnehmbar: vorhandene Seiten werden nicht erneut geholt. `aggregieren` fasst die Seiten je Gesetz zusammen
und schreibt `site/umfang.json` (je Gesetz: Rechtskreis, Gesetzesnummer, Titel, Typ, Anzahl der Dokumente).
Ein Dokument ist meist ein Paragraph, ein Artikel oder eine Anlage. Quelle: RIS, https://www.ris.bka.gv.at, CC BY 4.0.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from concurrent.futures import ThreadPoolExecutor
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ris  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
ENDPUNKTE = {"Bund": ("Bundesrecht", "BrKons"), "Land": ("Landesrecht", "LrKons")}


def kompakt(d: dict) -> list:
    m = d["Data"]["Metadaten"]
    if "Bundesrecht" in m:
        a = m["Bundesrecht"]; k = a["BrKons"]; land = "Bund"
    else:
        a = m["Landesrecht"]; k = a["LrKons"]; land = a.get("Bundesland", "?")
    return [land, k.get("Gesetzesnummer", ""), (a.get("Kurztitel") or "").strip(), k.get("Typ", ""),
            k.get("Dokumenttyp", "")]


def seite_holen(kreis: str, datum: str, nr: int, cache: Path) -> int:
    f = cache / f"{kreis}-{nr:05d}.json"
    if f.exists():
        return 0
    ep, app = ENDPUNKTE[kreis]
    for versuch in range(5):
        try:
            hits, docs = ris.abfrage(ep, {"Applikation": app, "Fassung.FassungVom": datum,
                                          "DokumenteProSeite": "OneHundred", "Seitennummer": nr})
            f.write_text(json.dumps([kompakt(d) for d in docs], ensure_ascii=False), encoding="utf-8")
            return 1
        except Exception as e:  # Netz, Zeitüberschreitung: später wieder
            time.sleep(2 + 3 * versuch)
            err = e
    raise SystemExit(f"Seite {kreis} {nr}: {err}")


def zaehlen(datum: str, cache: Path, threads: int) -> None:
    cache.mkdir(parents=True, exist_ok=True)
    for kreis, (ep, app) in ENDPUNKTE.items():
        hits, _ = ris.abfrage(ep, {"Applikation": app, "Fassung.FassungVom": datum, "DokumenteProSeite": "Ten"})
        seiten = -(-hits // 100)
        print(f"{kreis}: {hits} Dokumente, {seiten} Seiten", flush=True)
        (cache / f"{kreis}-hits.txt").write_text(str(hits))
        with ThreadPoolExecutor(threads) as ex:
            neu = sum(ex.map(lambda n: seite_holen(kreis, datum, n, cache), range(1, seiten + 1)))
        print(f"{kreis}: {neu} Seiten neu geholt", flush=True)
    (cache / "datum.txt").write_text(datum)


def aggregieren(cache: Path, aus: Path) -> None:
    gesetze: dict[tuple[str, str], dict] = {}
    for f in sorted(cache.glob("*-[0-9]*.json")):
        for land, nr, titel, typ, dt in json.loads(f.read_text(encoding="utf-8")):
            g = gesetze.setdefault((land, nr), {"kreis": land, "gesetzesnummer": nr, "titel": titel[:100], "typ": typ,
                                                "dokumente": 0})
            g["dokumente"] += 1
            if not g["titel"] and titel:
                g["titel"] = titel
    liste = sorted(gesetze.values(), key=lambda g: (-g["dokumente"], g["kreis"], g["gesetzesnummer"]))
    erwartet = {k: int((cache / f"{k}-hits.txt").read_text()) for k in ENDPUNKTE if (cache / f"{k}-hits.txt").exists()}
    summe = {k: sum(g["dokumente"] for g in liste if (g["kreis"] == "Bund") == (k == "Bund")) for k in ENDPUNKTE}
    out = {"stand": (cache / "datum.txt").read_text().strip() if (cache / "datum.txt").exists() else None,
           "quelle": "RIS, https://www.ris.bka.gv.at, CC BY 4.0; Fassung.FassungVom, Applikation BrKons und LrKons",
           "dokumente": summe, "erwartet": erwartet, "gesetze": liste}
    kopf = json.dumps({k: v for k, v in out.items() if k != "gesetze"}, ensure_ascii=False)[:-1]
    zeilen = ",\n".join(json.dumps(g, ensure_ascii=False, separators=(",", ":")) for g in liste)
    aus.write_text(f'{kopf},"gesetze":[\n{zeilen}\n]}}\n', encoding="utf-8")  # eine Zeile je Gesetz
    print(f"{len(liste)} Gesetze; Dokumente {summe}, erwartet {erwartet}")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("befehl", choices=["zaehlen", "aggregieren"])
    ap.add_argument("--datum", default=date.today().isoformat())
    ap.add_argument("--cache", default="/tmp/ris-umfang")
    ap.add_argument("--threads", type=int, default=3)
    ap.add_argument("--aus", default=str(ROOT / "site" / "umfang.json"))
    a = ap.parse_args()
    if a.befehl == "zaehlen":
        zaehlen(a.datum, Path(a.cache), a.threads)
    else:
        aggregieren(Path(a.cache), Path(a.aus))
    return 0


if __name__ == "__main__":
    sys.exit(main())
