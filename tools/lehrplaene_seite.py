"""Tabelle der Seite „Lehrpläne“ (`<!-- LEHRPLAENE -->`) aus `site/lehrplaene.json`, `site/katalog.json`, `site/umfang.json` und
`stand/`. Schulart, Reihenfolge, Hinweise und die Zahl der Anlagen im RIS stehen in der Datendatei; Titel, Nachbau und erfasste
Anlagen werden gerechnet."""
from __future__ import annotations

import json
from html import escape
from pathlib import Path

import katalog

ROOT = Path(__file__).resolve().parent.parent
LAENDER = ("Burgenland", "Kärnten", "Niederösterreich", "Oberösterreich", "Salzburg", "Steiermark", "Tirol", "Vorarlberg", "Wien")


def laden(root: Path = ROOT) -> dict:
    return json.loads((root / "site" / "lehrplaene.json").read_text(encoding="utf-8"))


def titel_karte(root: Path = ROOT) -> dict[tuple[str, str], str]:
    u = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))["gesetze"]
    t = {(g["kreis"], g["gesetzesnummer"]): g["titel"] for g in u}
    for e in katalog.laden()["eintraege"]:
        t.setdefault(katalog.schluessel(e), e["titel"])
    return t


def nachgebaut(stand: dict) -> dict[tuple[str, str], int]:
    """Nachgebaute Paragraphen (ohne Anlagen) je Vorschrift aus dem Stand."""
    z: dict[tuple[str, str], set] = {}
    for n in stand["normen"]:
        if n.get("art") != "Anl." and n.get("gesetzesnummer"):
            z.setdefault((n.get("land") or "Bund", n["gesetzesnummer"]), set()).add((n.get("art"), str(n.get("nummer"))))
    return {k: len(v) for k, v in z.items()}


def _bestimmungen(n: int) -> str:
    return "1 Bestimmung" if n == 1 else f"{n} Bestimmungen"


def seite(daten: dict, eintraege: list[dict], stand: dict, titel: dict) -> str:
    erfasst = {katalog.schluessel(e): e for e in eintraege}
    bauten = nachgebaut(stand)
    kopf = ("<tr><th>Schulart</th><th>Vorschrift (RIS)</th><th>Bund oder Land</th><th>Anlagen</th><th>Nachgebaut</th>"
            "<th>Nur erfasst (Lehrstoff)</th></tr>")
    teile = []
    for gruppe in daten["gruppen"]:
        rumpf = []
        for z in gruppe["zeilen"]:
            k = (z["kreis"], z["gesetzesnummer"])
            e = erfasst.get(k)
            n = bauten.get(k, 0)
            bau = _bestimmungen(n) if n else "noch nichts"
            if e and e.get("rahmen_offen"):
                bau += "<br>Stundentafeln noch nicht"
            hinweis = f'<br><small>{escape(z["hinweis"])}</small>' if z.get("hinweis") else ""
            link = escape(katalog.ris_link(z))
            rumpf.append(f'<tr><td>{escape(z["schulart"])}{hinweis}</td><td><a href="{link}">{escape(z.get("titel") or titel[k])}</a></td>'
                         f'<td>{escape(z["kreis"])}</td><td>{z["anlagen"]}</td><td>{bau}</td>'
                         f'<td>{_bestimmungen(e["zahl"]) if e else "–"}</td></tr>')
        if gruppe["name"].endswith("Schulen der Länder"):
            genannt = {z["kreis"] for z in gruppe["zeilen"]}
            rumpf += [f'<tr><td>Alle</td><td>Keine Verordnung gefunden</td><td>{land}</td><td>–</td><td>–</td><td>–</td></tr>'
                      for land in LAENDER if land not in genannt]
        text = f"\n\n{gruppe['text']}" if gruppe.get("text") else ""
        teile.append(f"## {gruppe['name']}{text}\n\n<div class=\"tabelle\"><table>{kopf}{''.join(rumpf)}</table></div>")
    return "\n\n".join(teile) + "\n"
