#!/usr/bin/env python3
"""Holt Gesetzestexte und Rechtsprechung aus dem RIS (OGD-API v2.6).

Gesetzestext (geltende Fassung einer Bestimmung des Bundesrechts):
    python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 367
    python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
    python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2026-01-01

Rechtsprechung zu einer Norm (Rechtssätze und Entscheidungstexte):
    python3 tools/ris.py judikatur "ABGB §367"
    python3 tools/ris.py judikatur "EStG 1988 §33" --gericht Vwgh --text
    python3 tools/ris.py judikatur "B-VG Art44" --gericht Vfgh --anzahl 20

Quelle: Rechtsinformationssystem des Bundes (RIS), https://www.ris.bka.gv.at,
Lizenz CC BY 4.0. Die OGD-Daten sind nicht die authentische Fassung; authentisch ist das
Bundesgesetzblatt. Bitte sparsam abfragen (siehe OGD-FAQ des RIS): Jede Suche ist eine Abfrage,
mit --text kommt pro Dokument eine weitere dazu.
Nur Standardbibliothek, keine Abhängigkeiten.
"""

import argparse
import datetime
import html
import json
import re
import sys
import urllib.parse
import urllib.request

API = "https://data.bka.gv.at/ris/api/v2.6"
USER_AGENT = "austrian-law-lean/0.1 (+https://github.com/haraldschilly/austrian-law-lean)"

# Gerichte, die die Judikatur-Schnittstelle kennt (Auswahl). Der BFG ist nicht dabei.
GERICHTE = ["Justiz", "Vfgh", "Vwgh", "Bvwg", "Lvwg"]
SEITE = {10: "Ten", 20: "Twenty", 50: "Fifty", 100: "OneHundred"}

# Abschnitte der Judikatur-Dokumente, die schon in den Metadaten stehen
META_ABSCHNITTE = {
    "Gericht", "Rechtssatznummer", "Entscheidungsdatum", "Geschäftszahl", "Norm", "Entscheidungstexte",
    "European Case Law Identifier", "Dokumentnummer", "Im RIS seit", "Zuletzt aktualisiert am",
    "Schlagworte", "Index", "Dokumenttyp", "Entscheidungsart",
}


def get(url: str) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read()


def abfrage(endpunkt: str, params: dict) -> tuple[int, list[dict]]:
    """Eine Suche; gibt die Trefferzahl und die Dokumente der ersten Seite zurück."""
    data = json.loads(get(f"{API}/{endpunkt}?{urllib.parse.urlencode(params)}"))
    res = data["OgdSearchResult"]
    if "Error" in res:
        raise SystemExit(f"RIS-Fehler: {res['Error'].get('Message', res['Error'])}")
    res = res["OgdDocumentResults"]
    hits = res.get("Hits", 0)
    hits = int(hits["#text"]) if isinstance(hits, dict) else int(hits)
    docs = res.get("OgdDocumentReference", [])
    return hits, docs if isinstance(docs, list) else [docs]


def liste(x) -> list:
    """Das RIS liefert ein einzelnes Element ohne Liste, mehrere als Liste."""
    if x is None:
        return []
    if isinstance(x, dict) and "item" in x:
        x = x["item"]
    return x if isinstance(x, list) else [x]


def html_url(doc: dict) -> str:
    refs = liste(doc["Data"]["Dokumentliste"]["ContentReference"])
    haupt = next((r for r in refs if r.get("ContentType") == "MainDocument"), refs[0])
    return next(u["Url"] for u in liste(haupt["Urls"]["ContentUrl"]) if u["DataType"] == "Html")


def abschnitte(url: str) -> dict[str, str]:
    """Holt ein RIS-Dokument als HTML und zerlegt es an den <h1>-Überschriften in Abschnitte.

    Das RIS schreibt jeden Satz zweimal: sichtbar und als Vorlesefassung für Screenreader
    (class="sr-only", etwa "Paragraph 33," statt "§ 33."). Die Vorlesefassung wird entfernt.
    """
    raw = get(url).decode("utf-8", "replace")
    raw = re.sub(r'(?s)<span class="sr-only">.*?</span>', "", raw)
    raw = re.sub(r"(?s)<(style|script|head)[^>]*>.*?</\1>", " ", raw)
    teile = re.split(r"(?s)<h1[^>]*>(.*?)</h1>", raw)

    def rein(s: str) -> str:
        return html.unescape(re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", s))).strip()

    return {rein(teile[i]): rein(teile[i + 1]) for i in range(1, len(teile) - 1, 2)}


# --- Bundesrecht ------------------------------------------------------------------------------


def bundesrecht(titel: str, art: str, nummer: str, datum: str) -> int:
    typ = "Paragraph" if art == "§" else "Artikel"
    _, docs = abfrage("Bundesrecht", {
        "Applikation": "BrKons",
        "Titel": titel,
        "Abschnitt.Von": nummer,
        "Abschnitt.Bis": nummer,
        "Abschnitt.Typ": typ,
        "Fassung.FassungVom": datum,
    })
    # Die Suche nach 33 liefert auch § 33a; genau passende Treffer bevorzugen.
    def bez(d: dict) -> str:
        return d["Data"]["Metadaten"]["Bundesrecht"]["BrKons"].get("ArtikelParagraphAnlage", "")
    genau = [d for d in docs if re.sub(r"[\s.]", "", bez(d)).lower().endswith(nummer.lower().replace(" ", ""))]
    docs = genau or docs
    if not docs:
        print("Nichts gefunden.", file=sys.stderr)
        return 1
    for d in docs:
        meta = d["Data"]["Metadaten"]["Bundesrecht"]
        url = html_url(d)
        a = abschnitte(url)
        t = a.get("Text", " ".join(a.values()))
        kopf = f'{meta.get("Kurztitel", "")} {bez(d)}'.strip()
        print(f"== {kopf}\n{t}\nQuelle: {meta.get('Eli', url)} (RIS, CC BY 4.0, Fassung vom {datum})\n")
    return 0


# --- Judikatur --------------------------------------------------------------------------------


def judikatur(norm: str, gericht: str, anzahl: int, mit_text: bool) -> int:
    hits, docs = abfrage("Judikatur", {"Applikation": gericht, "Norm": norm, "DokumenteProSeite": SEITE[anzahl]})
    print(f"{hits} Treffer für Norm {norm!r} ({gericht}), gezeigt: {len(docs)}\n")
    for d in docs:
        j = d["Data"]["Metadaten"]["Judikatur"]
        g = j.get(gericht, {})
        rs = ", ".join(liste(g.get("Rechtssatznummern"))) if gericht == "Justiz" else ""
        gericht_name = g.get("Gericht") or d["Data"]["Metadaten"]["Technisch"].get("Organ", gericht)
        print(f"== {j.get('Dokumenttyp', '')} {rs} | {gericht_name} | "
              f"{'; '.join(liste(j.get('Geschaeftszahl')))} | {j.get('Entscheidungsdatum', '')}".replace("  ", " "))
        print(f"   {j.get('EuropeanCaseLawIdentifier', '')}")
        print(f"   Normen: {'; '.join(liste(j.get('Normen')))}")
        print(f"   {d['Data']['Metadaten']['Allgemein'].get('DokumentUrl', '')}")
        if mit_text:
            for k, v in abschnitte(html_url(d)).items():
                if k not in META_ABSCHNITTE and v:
                    print(f"   [{k}] {v}")
        print()
    print("Quelle: RIS, https://www.ris.bka.gv.at, CC BY 4.0")
    return 0


def main(argv: list[str]) -> int:
    if argv[:1] == ["judikatur"]:
        p = argparse.ArgumentParser(prog="ris.py judikatur", description="Rechtsprechung zu einer Norm")
        p.add_argument("norm", help="Norm wie im RIS, z. B. 'ABGB §367', 'B-VG Art44', 'EStG 1988 §33'")
        p.add_argument("--gericht", choices=GERICHTE, default="Justiz",
                       help="Justiz (OGH und andere ordentliche Gerichte), Vfgh, Vwgh, … (Standard: Justiz)")
        p.add_argument("--anzahl", type=int, choices=sorted(SEITE), default=10, help="Treffer pro Seite")
        p.add_argument("--text", action="store_true", help="auch den Text jedes Dokuments holen (je eine Abfrage)")
        a = p.parse_args(argv[1:])
        return judikatur(a.norm, a.gericht, a.anzahl, a.text)

    p = argparse.ArgumentParser(description=__doc__.splitlines()[0], epilog="Rechtsprechung: ris.py judikatur --help")
    p.add_argument("titel", help="Titel des Gesetzes (Teil genügt), z. B. 'Bundes-Verfassungsgesetz'")
    p.add_argument("art", choices=["§", "Art"], help="§ für Paragraph, Art für Artikel")
    p.add_argument("nummer", help="z. B. 367, 44 oder 33a")
    p.add_argument("--datum", default=datetime.date.today().isoformat(), help="Fassung vom (JJJJ-MM-TT)")
    a = p.parse_args(argv)
    return bundesrecht(a.titel, a.art, a.nummer, a.datum)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
