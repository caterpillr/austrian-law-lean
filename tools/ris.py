#!/usr/bin/env python3
"""Holt den geltenden Text einer Bestimmung des Bundesrechts aus dem RIS (OGD-API v2.6).

Beispiele:
    python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 367
    python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
    python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2026-01-01

Quelle: Rechtsinformationssystem des Bundes (RIS), https://www.ris.bka.gv.at,
Lizenz CC BY 4.0. Die OGD-Daten sind nicht die authentische Fassung; authentisch ist das
Bundesgesetzblatt. Bitte sparsam abfragen (siehe OGD-FAQ des RIS).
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

API = "https://data.bka.gv.at/ris/api/v2.6/Bundesrecht"
USER_AGENT = "austrian-law-lean/0.1 (+https://github.com/haraldschilly/austrian-law-lean)"


def get(url: str) -> bytes:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read()


def suche(titel: str, nummer: str, typ: str, datum: str) -> list[dict]:
    params = {
        "Applikation": "BrKons",
        "Titel": titel,
        "Abschnitt.Von": nummer,
        "Abschnitt.Bis": nummer,
        "Abschnitt.Typ": typ,
        "Fassung.FassungVom": datum,
    }
    data = json.loads(get(API + "?" + urllib.parse.urlencode(params)))
    res = data["OgdSearchResult"]["OgdDocumentResults"]
    docs = res.get("OgdDocumentReference", [])
    return docs if isinstance(docs, list) else [docs]


def text(doc: dict) -> tuple[str, str, str]:
    meta = doc["Data"]["Metadaten"]["Bundesrecht"]
    urls = doc["Data"]["Dokumentliste"]["ContentReference"]["Urls"]["ContentUrl"]
    url = next(u["Url"] for u in urls if u["DataType"] == "Html")
    raw = get(url).decode("utf-8", "replace")
    raw = re.sub(r"(?s)<(style|script|head)[^>]*>.*?</\1>", " ", raw)
    raw = re.sub(r"<[^>]+>", " ", raw)
    t = html.unescape(re.sub(r"\s+", " ", raw)).strip()
    # Navigation vor "Text" und Metadaten ab "Schlagworte"/"Zuletzt aktualisiert" abschneiden
    t = t[t.find("Text ") + 5 :] if "Text " in t else t
    t = re.split(r" (Schlagworte|Zuletzt aktualisiert am) ", t)[0]
    # Vorlesehilfen des RIS entfernen ("Paragraph 367,", "Absatz eins,")
    t = re.sub(r"(Paragraph|Artikel|Absatz|Ziffer|Litera) [\w ]+?, ", "", t)
    titel = f'{meta.get("Kurztitel", "")} {meta["BrKons"].get("ArtikelParagraphAnlage", "")}'
    return titel.strip(), t, meta.get("Eli", url)


def main() -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("titel", help="Titel des Gesetzes (Teil genügt), z. B. 'Bundes-Verfassungsgesetz'")
    p.add_argument("art", choices=["§", "Art"], help="§ für Paragraph, Art für Artikel")
    p.add_argument("nummer", help="z. B. 367 oder 44")
    p.add_argument("--datum", default=datetime.date.today().isoformat(), help="Fassung vom (JJJJ-MM-TT)")
    a = p.parse_args()
    typ = "Paragraph" if a.art == "§" else "Artikel"
    docs = suche(a.titel, a.nummer, typ, a.datum)
    if not docs:
        print("Nichts gefunden.", file=sys.stderr)
        return 1
    for d in docs:
        titel, t, quelle = text(d)
        print(f"== {titel}\n{t}\nQuelle: {quelle} (RIS, CC BY 4.0, Fassung vom {a.datum})\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
