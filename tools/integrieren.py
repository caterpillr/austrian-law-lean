#!/usr/bin/env python3
"""Pflegt ein fertiges Arbeitspaket in die gemeinsamen Dateien ein.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/integrieren.py paket/AP06.json [AustrianLawLean/Fragen/Nachbarn.lean …]

Subagenten, die parallel an verschiedenen Paketen arbeiten, ändern nur ihre eigenen neuen Dateien
und beschreiben alles Gemeinsame in einer Übergabedatei `paket/APnn.json` (Format in `PAKET.md`).
Dieses Skript übernimmt daraus:

* `normen` und `judikatur` nach `stand.json` (doppelte Einträge werden zusammengeführt),
* Importe der Dateien des Pakets nach `AustrianLawLean.lean`: alle `.lean`-Pfade, die in der
  Übergabe vorkommen, dazu weitere Dateien von der Kommandozeile (etwa die Fragen-Datei). Dateien
  anderer, noch laufender Pakete bleiben unberührt,
* `readme`-Zeilen in die Tabelle der Module (`site/module.md`, Quelle der Seite „Inhalt“) (Module vor `Jugendschutz.lean`, Fälle und
  Prüfungen jeweils ans Ende ihres Blocks).

* im PLAN die Zeile des Pakets als erledigt markieren (mit `offen`),
* `befund` als Punkt auf der Seite „Befunde“ (`site/befunde.md`, Abschnitt „Neu, noch nicht eingeordnet“).

Danach meldet es zitierte Dokumentnummern, die noch in `stand.json` fehlen.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def stand_mergen(paket: dict) -> None:
    p = ROOT / "stand.json"
    s = json.loads(p.read_text(encoding="utf-8"))
    for n in paket.get("normen", []):
        alt = next((x for x in s["normen"] if x.get("dokumentnummer") == n.get("dokumentnummer")
                    or (x.get("gesetzesnummer") == n.get("gesetzesnummer") and x.get("land") == n.get("land")
                        and x.get("art") == n.get("art") and x.get("nummer") == n.get("nummer"))), None)
        if isinstance(n.get("bekannt"), str):
            n["bekannt"] = [n["bekannt"]]
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(n.get("dateien", [])))
            for k in ("bekannt", "historisch"):
                if n.get(k):
                    alt[k] = sorted(set(alt.get(k, [])) | set(n[k]))
            if n.get("dokumentnummer") and n["dokumentnummer"] != alt.get("dokumentnummer"):
                # zweite Fassung derselben Norm (meist eine Altfassung zum Vergleich)
                alt["historisch"] = sorted(set(alt.get("historisch", [])) | {n["dokumentnummer"]})
                print(f"HINWEIS: {n['dokumentnummer']} als historisch zu {alt.get('dokumentnummer')} "
                      f"({n.get('kurz')} {n.get('art')} {n.get('nummer')}) eingetragen; Notiz prüfen")
        else:
            s["normen"].append(n)
    for j in paket.get("judikatur", []):
        alt = next((x for x in s["judikatur"] if x["norm"] == j["norm"] and x["gericht"] == j["gericht"]), None)
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(j.get("dateien", [])))
        else:
            s["judikatur"].append({"gesichtet": [], **j})
    p.write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def importe(dateien: list[str]) -> list[str]:
    p = ROOT / "AustrianLawLean.lean"
    t = p.read_text(encoding="utf-8")
    vorhanden = set(re.findall(r"^import (\S+)$", t, re.M))
    neu = []
    for f in sorted(set(dateien)):
        if not (ROOT / f).exists():
            print("FEHLT (Datei):", f)
            continue
        m = f.removesuffix(".lean").replace("/", ".")
        if m not in vorhanden:
            neu.append(m)
    if neu:
        zeilen = t.splitlines()
        letzte = max(i for i, z in enumerate(zeilen) if z.startswith("import "))
        zeilen[letzte + 1:letzte + 1] = [f"import {m}" for m in neu]
        p.write_text("\n".join(zeilen) + "\n", encoding="utf-8")
    return neu


def readme(zeilen: list[str]) -> None:
    p = ROOT / "site" / "module.md"
    t = p.read_text(encoding="utf-8").splitlines()
    for z in zeilen:
        if z in t:
            continue
        if "(AustrianLawLean/Faelle/" in z or "(AustrianLawLean/Pruefungen/" in z:
            block = "(AustrianLawLean/Faelle/" if "Faelle/" in z else "(AustrianLawLean/Pruefungen/"
            i = max(i for i, x in enumerate(t) if block in x and x.startswith("|")) + 1
        else:
            i = next(i for i, x in enumerate(t) if x.startswith("| [`Jugendschutz.lean`]"))
        t.insert(i, z)
    p.write_text("\n".join(t) + "\n", encoding="utf-8")


def plan(paket: dict, dateien: list[str]) -> None:
    p = ROOT / "PLAN.md"
    t = p.read_text(encoding="utf-8")
    m = re.search(rf"^- \*\*(AP {paket['ap']} — [^\n]*?:)\*\*", t, re.M)
    if not m:
        print("PLAN: Zeile nicht gefunden oder schon erledigt")
        return
    liste = ", ".join(f"`{d.removeprefix('AustrianLawLean/')}`" for d in dateien)
    offen = f" Offen: {paket['offen']}" if paket.get("offen") else ""
    neu = f"- ~~**{m.group(1)}**~~ Erledigt ({liste}).{offen} *Ursprünglicher Plan:*"
    p.write_text(t[:m.start()] + neu + t[m.end():], encoding="utf-8")


def befund(text: str) -> None:
    """Hängt einen Befund an `site/befunde.md` an, unter „Neu, noch nicht eingeordnet“ (zum späteren
    Einordnen in die Themengruppen)."""
    if not text:
        return
    p = ROOT / "site" / "befunde.md"
    t = p.read_text(encoding="utf-8")
    if text in t:
        return
    kopf = "## Neu, noch nicht eingeordnet"
    if kopf not in t:
        t = t.rstrip() + f"\n\n{kopf}\n\n"
    p.write_text(t.rstrip() + f"\n- {text}\n" if not t.endswith("\n\n") else t + f"- {text}\n",
                 encoding="utf-8")


def fehlende_nummern(dateien: list[str]) -> list[str]:
    stand = (ROOT / "stand.json").read_text(encoding="utf-8")
    nummern = set()
    for f in dateien:
        if (ROOT / f).exists():
            nummern |= set(re.findall(r"(?:NOR|L[A-Z]{2})[0-9]{5,}", (ROOT / f).read_text(encoding="utf-8")))
    return sorted(n for n in nummern if f'"{n}"' not in stand)


def grundrechte_hinweis(dateien: list[str]) -> None:
    """Nur ein Hinweis (ändert nichts, beeinflusst den Rückgabewert nicht): neue Dateien in den Grundrechte-Verzeichnissen,
    die die Karte `site/grundrechte.json` noch nicht kennt."""
    try:
        sys.path.insert(0, str(ROOT / "tools"))
        import grundrechte_karte
        fehlen = grundrechte_karte.unbekannte_dateien(dateien)
    except Exception as e:  # die Karte ist optional
        print("HINWEIS: Karte Grundrechte nicht geprüft:", e)
        return
    for f in fehlen:
        print(f"HINWEIS: {f} steht nicht in site/grundrechte.json (Karte Grundrechte; Zeile ergänzen, "
              "dann python3 tools/grundrechte_karte.py --pruefen)")


def main(argv: list[str]) -> int:
    if not argv:
        print(__doc__)
        return 2
    roh = Path(argv[0]).read_text(encoding="utf-8")
    paket = json.loads(roh)
    dateien = sorted(set(re.findall(r"AustrianLawLean/[A-Za-z0-9_/]+\.lean", roh)) | set(argv[1:]))
    stand_mergen(paket)
    neu = importe(dateien)
    readme(paket.get("readme", []))
    plan(paket, dateien)
    befund(paket.get("befund", ""))
    print(f"AP {paket.get('ap')}: {len(paket.get('normen', []))} Normen, "
          f"{len(paket.get('judikatur', []))} Judikatur-Einträge, {len(neu)} neue Importe")
    for m in neu:
        print("  import", m)
    fehlt = fehlende_nummern(dateien)
    for n in fehlt:
        print("FEHLT in stand.json:", n)
    grundrechte_hinweis(dateien)
    return 1 if fehlt else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
