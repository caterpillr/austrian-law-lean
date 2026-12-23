#!/usr/bin/env python3
"""Holt Gesetzestexte und Rechtsprechung aus dem RIS (OGD-API v2.6).

Gesetzestext (geltende Fassung einer Bestimmung des Bundesrechts):
    python3 tools/ris.py "Allgemeines bürgerliches Gesetzbuch" § 367
    python3 tools/ris.py "Bundes-Verfassungsgesetz" Art 44
    python3 tools/ris.py "Staatsgrundgesetz" Art 5 --datum 2026-01-01
    python3 tools/ris.py "Wiener Jugendschutzgesetz" § 11a --land Wien

Ein ganzes Gesetz (Liste der geltenden Bestimmungen, mit --text samt Wortlaut):
    python3 tools/ris.py gesetz "Wiener Jugendschutzgesetz" --land Wien

Rechtsprechung zu einer Norm (bei Justiz, Vfgh und Vwgh nur Rechtssätze; mit --entscheidungstexte nur Entscheidungstexte):
    python3 tools/ris.py judikatur "ABGB §367"
    python3 tools/ris.py judikatur "EStG 1988 §33" --gericht Vwgh --text
    python3 tools/ris.py judikatur "B-VG Art44" --gericht Vfgh --anzahl 20
    python3 tools/ris.py judikatur --suchworte "Überbot UND Exekutionsordnung" --entscheidungstexte

Stand-Abgleich mit stand.json (gesamt oder gezielt für einzelne Normen / Gerichte):
    python3 tools/ris.py stand
    python3 tools/ris.py stand --norm "ABGB § 367"
    python3 tools/ris.py stand --gericht Vwgh

Angekündigte Fassungen (`bekannt`) nach ihrem Inkrafttreten zum geltenden Eintrag machen (Issue #1160):
    python3 tools/ris.py stand --nachziehen                      # Probelauf für heute: nur eine Liste (Gesetz, §, alt → neu, Datum)
    python3 tools/ris.py stand --nachziehen --datum 2027-01-01   # Probelauf für einen künftigen Stichtag
    python3 tools/ris.py stand --nachziehen --speichern          # Stichtag heute (nur heute; --datum nur als Probelauf) in stand/ schreiben
    (danach `stand --hash-nachtragen`, dann `verify/hash_gate.py --aktualisieren`; Regeln in tools/stand_nachziehen.py)

RIS-Indizes je Gesetz in stand/ (Kopffeld `indizes`, für die Sachgebiete der Webseite; Issue #1122):
    python3 tools/ris.py indizes                # zeigt nur, was fehlt und was das RIS liefert
    python3 tools/ris.py indizes --speichern    # trägt fehlende Indizes im Kopf der Gesetzesdateien nach (höchstens 1 Abfrage/s)
    (neu angelegte Gesetze holen ihre Indizes bei `stand --hash-nachtragen` und `tools/integrieren.py` gleich mit)

Neue Bundesgesetze und Novellen im BGBl (Arbeitspaket-Vorschläge):
    python3 tools/ris.py aenderungen --tage 30
    python3 tools/ris.py aenderungen --seit 2026-10-01 --teil alle --pakete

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
import os
import re
import sys
import urllib.parse

_TOOLS_DIR = os.path.dirname(os.path.abspath(__file__))
if _TOOLS_DIR not in sys.path:
    sys.path.insert(0, _TOOLS_DIR)
import hoeflich  # noqa: E402
import stand_daten  # noqa: E402

API = "https://data.bka.gv.at/ris/api/v2.6"
USER_AGENT = hoeflich.USER_AGENT
PAUSE_SEKUNDEN = hoeflich.STANDARD_PAUSE
MAX_ABFRAGEN: int | None = None

# Gerichte, die die Judikatur-Schnittstelle kennt (Auswahl). Der BFG ist nicht dabei.
GERICHTE = ["Justiz", "Vfgh", "Vwgh", "Bvwg", "Lvwg"]
SEITE = {10: "Ten", 20: "Twenty", 50: "Fifty", 100: "OneHundred"}

# Gerichte, bei denen das RIS ohne weitere Angabe nur in den Rechtssätzen sucht (geprüft am 2026-12-22)
NUR_RECHTSSAETZE = {"Justiz", "Vfgh", "Vwgh"}

# Abschnitte der Judikatur-Dokumente, die schon in den Metadaten stehen
META_ABSCHNITTE = {
    "Gericht", "Rechtssatznummer", "Entscheidungsdatum", "Geschäftszahl", "Norm", "Entscheidungstexte",
    "European Case Law Identifier", "Dokumentnummer", "Im RIS seit", "Zuletzt aktualisiert am",
    "Schlagworte", "Index", "Dokumenttyp", "Entscheidungsart",
}


# Zähler für tatsächliche HTTP-Abfragen pro Lauf (Transparenz gegenüber OGD-FAQ des RIS)
_ABFRAGEN = 0
_CLIENT = hoeflich.HoeflicherClient(
    pause=PAUSE_SEKUNDEN,
    max_abfragen=MAX_ABFRAGEN,
    quelle="RIS",
)


def reset_status() -> None:
    """Setzt Zähler sowie Host-Pausen und Backoff-Zustand zurück (für Tests)."""
    global _ABFRAGEN
    _CLIENT.zuruecksetzen()
    _ABFRAGEN = 0


def get(url: str) -> bytes:
    global _ABFRAGEN
    _CLIENT.abfragen = _ABFRAGEN
    _CLIENT.pause = PAUSE_SEKUNDEN
    _CLIENT.max_abfragen = MAX_ABFRAGEN
    # RIS-Dokumentnummern können Umlaute enthalten (etwa JJR_…_000RÄS…); urllib verlangt ASCII.
    url = urllib.parse.quote(url, safe=":/?&=%#+,;~@!$'()*")
    try:
        return _CLIENT.get(url)
    finally:
        _ABFRAGEN = _CLIENT.abfragen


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


# --- Bundes- und Landesrecht ------------------------------------------------------------------


def konsolidiert(land: str | None) -> tuple[str, dict]:
    """Endpunkt und Grundparameter: Bundesrecht oder das Landesrecht eines Landes."""
    if land:
        # Gesetzesnummern sind im Landesrecht nicht eindeutig (20000267 ist in Wien das Jugendschutzgesetz,
        # in Tirol das Bergwachtgesetz); deshalb immer nach dem Land filtern.
        schalter = "Bundesland.SucheIn" + land.replace("ä", "ae").replace("ö", "oe").replace("ü", "ue")
        return "Landesrecht", {"Applikation": "LrKons", schalter: "true"}
    return "Bundesrecht", {"Applikation": "BrKons"}


def im_land(d: dict, land: str | None) -> bool:
    return land is None or d["Data"]["Metadaten"].get("Landesrecht", {}).get("Bundesland") == land


def meta(d: dict) -> tuple[dict, dict]:
    """Die Metadaten eines Dokuments des Bundes- oder Landesrechts: (allgemein, konsolidiert)."""
    m = d["Data"]["Metadaten"]
    if "Bundesrecht" in m:
        return m["Bundesrecht"], m["Bundesrecht"]["BrKons"]
    return m["Landesrecht"], m["Landesrecht"]["LrKons"]


def bezeichnung(d: dict) -> str:
    """„§ 33“, „Art. 44“ usw."""
    return meta(d)[1].get("ArtikelParagraphAnlage", "")


def norm_nummer(s: str) -> str:
    """„§ 11a“ → „11a“, „Art. 44“ → „44“, „Art. 1 § 20“ → „art1§20“: zum genauen Vergleich."""
    s = s.strip().lower()
    if "§" in s:
        vor, nach = s.split("§", 1)
        nach_clean = re.sub(r"[^0-9a-z]", "", nach)
        vor_clean = re.sub(r"[^0-9a-z]", "", re.sub(r"^\s*(artikel|art\.?)", "", vor))
        return f"art{vor_clean}§{nach_clean}" if vor_clean else nach_clean
    return re.sub(r"[^0-9a-z]", "", re.sub(r"^\s*(artikel|art\.?)", "", s))


def alle_seiten(endpunkt: str, params: dict) -> list[dict]:
    """Alle Treffer einer Suche, Seite für Seite zu je 100."""
    docs: list[dict] = []
    seite = 1
    while True:
        hits, neu = abfrage(endpunkt, {**params, "DokumenteProSeite": "OneHundred", "Seitennummer": seite})
        docs += neu
        if not neu or len(docs) >= hits:
            return docs
        seite += 1


def bestimmung(titel: str, art: str, nummer: str, datum: str, land: str | None) -> int:
    endpunkt, params = konsolidiert(land)
    _, docs = abfrage(endpunkt, {
        **params,
        "Titel": titel,
        "Abschnitt.Von": nummer,
        "Abschnitt.Bis": nummer,
        "Abschnitt.Typ": "Paragraph" if art == "§" else "Artikel",
        "Fassung.FassungVom": datum,
    })
    docs = [d for d in docs if im_land(d, land)]
    docs = [d for d in docs if norm_nummer(bezeichnung(d)) == norm_nummer(nummer)] or docs
    if not docs:
        print("Nichts gefunden.", file=sys.stderr)
        return 1
    for d in docs:
        ausgeben(d, datum)
    return 0


def ausgeben(d: dict, datum: str) -> None:
    m, _ = meta(d)
    url = html_url(d)
    a = abschnitte(url)
    t = a.get("Text", " ".join(a.values()))
    kopf = f'{m.get("Kurztitel", "")} {bezeichnung(d)}'.strip()
    print(f"== {kopf} ({d['Data']['Metadaten']['Technisch']['ID']})\n{t}\n"
          f"Quelle: {m.get('Eli', url)} (RIS, CC BY 4.0, Fassung vom {datum})\n")


def geltende_bestimmungen(gesetzesnummer: str, datum: str, land: str | None) -> list[dict]:
    """Alle an `datum` geltenden Bestimmungen eines Gesetzes, in der Reihenfolge des RIS."""
    endpunkt, params = konsolidiert(land)
    docs = alle_seiten(endpunkt, {**params, "Gesetzesnummer": gesetzesnummer, "Fassung.FassungVom": datum})
    return [d for d in docs if meta(d)[1].get("Gesetzesnummer") == gesetzesnummer and im_land(d, land)]


def gesetz(titel: str, gesetzesnummer: str | None, datum: str, land: str | None, mit_text: bool) -> int:
    if not gesetzesnummer:
        endpunkt, params = konsolidiert(land)
        _, docs = abfrage(endpunkt, {**params, "Titel": titel, "Fassung.FassungVom": datum,
                                     "DokumenteProSeite": "OneHundred"})
        gesetze = {meta(d)[1].get("Gesetzesnummer"): meta(d)[0].get("Kurztitel") for d in docs if im_land(d, land)}
        if len(gesetze) != 1:
            print("Mehrere oder keine Gesetze passen; bitte mit --gesetzesnummer wählen:", file=sys.stderr)
            for nr, kt in gesetze.items():
                print(f"  {nr}  {kt}", file=sys.stderr)
            return 1
        gesetzesnummer = next(iter(gesetze))
    docs = geltende_bestimmungen(gesetzesnummer, datum, land)
    if not docs:
        print("Nichts gefunden.", file=sys.stderr)
        return 1
    print(f"{meta(docs[0])[0].get('Kurztitel', '')}, Gesetzesnummer {gesetzesnummer}, "
          f"{len(docs)} Bestimmungen, Fassung vom {datum}\n")
    for d in docs:
        if mit_text:
            ausgeben(d, datum)
        else:
            k = meta(d)[1]
            print(f"  {bezeichnung(d):10} {d['Data']['Metadaten']['Technisch']['ID']}  ab {k.get('Inkrafttretensdatum')}"
                  f"{'  bis ' + k['Ausserkrafttretensdatum'] if k.get('Ausserkrafttretensdatum') else ''}")
    return 0


# --- Judikatur --------------------------------------------------------------------------------


def judikatur_params(norm: str | None, suchworte: str | None, gericht: str, anzahl: int,
                     entscheidungstexte: bool = False) -> dict:
    """Abfrageparameter der Judikatur: Norm und/oder Suchworte (OGD-API v2.6, Parameter `Suchworte`).

    Mit `entscheidungstexte` sucht das RIS in den Entscheidungstexten statt in den Rechtssätzen."""
    # das RIS kennt nur 10/20/50/100 je Seite: die nächstgrößere Seite (gekürzt wird beim Aufrufer)
    params = {"Applikation": gericht, "DokumenteProSeite": SEITE[min([k for k in SEITE if k >= anzahl] or [max(SEITE)])]}
    if norm:
        params["Norm"] = norm
    if suchworte:
        params["Suchworte"] = suchworte
    if entscheidungstexte:
        params["Dokumenttyp.SucheInEntscheidungstexten"] = "true"
    return params


def judikatur(norm: str | None, gericht: str, anzahl: int, mit_text: bool, suchworte: str | None = None,
              entscheidungstexte: bool = False) -> int:
    hits, docs = abfrage("Judikatur", judikatur_params(norm, suchworte, gericht, anzahl, entscheidungstexte))
    was = " und ".join(x for x in (f"Norm {norm!r}" if norm else "", f"Suchworte {suchworte!r}" if suchworte else "") if x)
    print(f"{hits} Treffer für {was} ({gericht}), gezeigt: {len(docs)}")
    if entscheidungstexte:
        print("Gesucht in den Entscheidungstexten, nicht in den Rechtssätzen.")
        if norm and gericht == "Justiz":
            # Stichproben 22. 12. 2026: ZPO §569 nur 1947/1950, ABGB §1111 nur 1950 bis 1983
            print("Warnung: Bei der Justiz tragen fast nur alte Entscheidungstexte eine Norm, neuere fehlen in dieser Suche. "
                  "Besser die Norm in die Suchworte nehmen, z. B. --suchworte \"'§ 569 ZPO' UND Werktag\".", file=sys.stderr)
    elif gericht in NUR_RECHTSSAETZE:
        print("Gesucht nur in den Rechtssätzen; die Entscheidungstexte durchsucht --entscheidungstexte.")
    print()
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


# --- Stand: was hat sich seit dem letzten Abgleich geändert? -----------------------------------


def fassung_aus_dokument(d: dict) -> dict:
    """Extrahiert die kompakten Fassungs-Metadaten aus einem einzelnen RIS-Dokument."""
    k = meta(d)[1]
    return {
        "nor": d["Data"]["Metadaten"]["Technisch"]["ID"],
        "ab": k.get("Inkrafttretensdatum"),
        "bis": k.get("Ausserkrafttretensdatum"),
        "kundmachung": k.get("Kundmachungsorgan", "").strip(),
    }


def _paragraph(s: str) -> str | None:
    """Der Paragraph ohne Artikel: „Art. 2 § 14“ → „14“, „§ 11a“ → „11a“, „Art. 44“ → None."""
    treffer = re.findall(r"§\s*([0-9]+\s*[a-z]*)", s.lower())
    return re.sub(r"\s", "", treffer[-1]) if treffer else None


def _nach_paragraph(docs: list[dict], art: str, nummer: str, land: str | None) -> dict | None:
    """Ausweichen, wenn kein genauer Treffer da ist: Das RIS ändert bei manchen Gesetzen den Artikel vor dem
    Paragraphen („§ 8“ wird „Art. 1 § 8“, „Art. 2 § 27“ wird „Art. 3 § 27“; Stand Dezember 2026). Gesucht wird
    dann nur nach dem Paragraphen, und nur ein eindeutiger Treffer zählt."""
    par = _paragraph(f"{art} {nummer}")
    if par is None:
        return None
    kandidaten = [d for d in docs if _paragraph(bezeichnung(d)) == par and im_land(d, land)]
    if len(kandidaten) > 1:  # mehrere Artikel mit demselben Paragraphen: dann muss der Artikel passen
        artikel = re.findall(r"art(?:ikel)?\.?\s*([0-9]+[a-z]*)", f"{art} {nummer}".lower())
        kandidaten = [d for d in kandidaten
                      if re.findall(r"art(?:ikel)?\.?\s*([0-9]+[a-z]*)", bezeichnung(d).lower())[:1] == (artikel[:1] or ["1"])]
    return fassung_aus_dokument(kandidaten[0]) if len(kandidaten) == 1 else None


def _bevorzugt(treffer: list[dict], bekannt: set[str] | None) -> dict:
    """Bei mehreren gleich bezeichneten Bestimmungen (Übergangsbestimmungen verschiedener Änderungsgesetze, etwa „Art. 10“
    beim ABGB) die mit bekannter Dokumentnummer; sonst die erste."""
    if len(treffer) > 1 and bekannt:
        for d in treffer:
            if d["Data"]["Metadaten"]["Technisch"]["ID"] in bekannt:
                return d
    return treffer[0]


def norm_in_gesetz_suchen(docs: list[dict], art: str, nummer: str, land: str | None = None,
                          bekannt: set[str] | None = None) -> dict | None:
    """Sucht eine Bestimmung lokal in einer bereits abgerufenen Liste geltender Bestimmungen."""
    gesucht = norm_nummer(f"{art} {nummer}")
    ist_art = art.lower().startswith("art") and "§" not in art
    treffer = []
    for d in docs:
        bez = bezeichnung(d).strip()
        bez_ist_art = bez.lower().startswith("art") and "§" not in bez
        if bez_ist_art == ist_art and norm_nummer(bez) == gesucht and im_land(d, land):
            treffer.append(d)
    if treffer:
        return fassung_aus_dokument(_bevorzugt(treffer, bekannt))
    return _nach_paragraph(docs, art, nummer, land)


def fassung(gesetzesnummer: str, art: str, nummer: str, datum: str, land: str | None = None,
            bekannt: set[str] | None = None) -> dict | None:
    """Die Fassung einer Bestimmung, die an `datum` gilt (auch ein künftiges Datum), oder None."""
    endpunkt, params = konsolidiert(land)
    _, docs = abfrage(endpunkt, {
        **params,
        "Gesetzesnummer": gesetzesnummer,
        "Abschnitt.Von": nummer,
        "Abschnitt.Bis": nummer,
        "Abschnitt.Typ": "Paragraph" if "§" in art else "Anlage" if art.lower().startswith("anl") else "Artikel",
        "Fassung.FassungVom": datum,
    })
    gesucht = norm_nummer(f"{art} {nummer}")
    treffer = [d for d in docs if norm_nummer(bezeichnung(d)) == gesucht and im_land(d, land)]
    if treffer:
        return fassung_aus_dokument(_bevorzugt(treffer, bekannt))
    return _nach_paragraph(docs, art, nummer, land)


def gruppierte_gesetze(cfg: dict) -> set[tuple[str | None, str]]:
    """Welche Gesetze (land, gesetzesnummer) werden für `stand` einmal als Ganzes geladen?

    Alle `abdeckung`-Gesetze (werden ohnehin komplett benötigt) sowie alle Gesetze mit mindestens
    3 beobachteten Normen. Bei Gesetzen mit nur 1–2 Normen (z. B. EStG) bleiben gezielte
    Einzelabfragen sparsamer als der Abruf aller Paragraphen.
    """
    zaehler: dict[tuple[str | None, str], int] = {}
    for n in cfg.get("normen", []):
        key = (n.get("land"), n["gesetzesnummer"])
        zaehler[key] = zaehler.get(key, 0) + 1
    abdeckung_keys = {(g.get("land"), g["gesetzesnummer"]) for g in cfg.get("abdeckung", [])}
    return abdeckung_keys | {k for k, c in zaehler.items() if c >= 3}


def norm_schluessel(s: str) -> str:
    """Normalisiert eine Normbezeichnung für den Vergleich zwischen `normen` („ABGB § 367“,
    „AngG Art. 1 § 20“) und `judikatur` („ABGB §367“, „B-VG Art44“, „UIG §6 Abs1 Z4“)."""
    s = re.sub(r"\s+", " ", s.strip().lower())
    s = re.sub(r"\s*§+\s*", lambda m: " " + m.group(0).strip(), s)
    s = re.sub(r"\b(?:artikel|art\.?)\s*(?=[0-9])", "art", s)
    s = re.sub(r"\b(?:anlage|anl\.?)\s*(?=[0-9])", "anl", s)
    s = re.sub(r"\babs\.?\s*(?=[0-9])", "abs", s)
    s = re.sub(r"\bz\.?\s*(?=[0-9])", "z", s)
    return re.sub(r"\s+", " ", s).strip()


def judikatur_norm_passt(j_norm: str, norm_filter_wert: str) -> bool:
    """Prüft, ob eine Judikatur-Norm zu einem `--norm`-Filter passt (exakt oder Untergliederung wie Abs./Z.)."""
    jn = norm_schluessel(j_norm)
    fn = norm_schluessel(norm_filter_wert)
    return jn == fn or jn.startswith(fn + " ")


def _textwert(x) -> str:
    if isinstance(x, dict):
        x = x.get("#text", "")
    return str(x).strip() if x is not None else ""


def _iso_datum(s: str) -> str:
    s = s.strip()
    if re.fullmatch(r"\d{4}-\d{2}-\d{2}", s):
        return s
    m = re.fullmatch(r"(\d{1,2})\.(\d{1,2})\.(\d{4})", s)
    if m:
        return f"{m.group(3)}-{int(m.group(2)):02d}-{int(m.group(1)):02d}"
    return s


def _geschaeftszahlen(raw_gz) -> list[str]:
    """Extrahiert einzelne Geschäftszahlen aus einem RIS-Metadatenfeld (Wert, Liste oder ';'-getrennt)."""
    teile: list[str] = []
    for eintrag in liste(raw_gz):
        text = _textwert(eintrag)
        if not text:
            continue
        for teil in text.split(";"):
            teil = teil.strip()
            if teil:
                teile.append(teil)
    return teile


def _entscheidungstext_gz_datum(et) -> tuple[str, str]:
    """Extrahiert `(Geschaeftszahl, Entscheidungsdatum)` aus einem Eintrag von `Justiz.Entscheidungstexte`."""
    if isinstance(et, dict):
        if "Geschaeftszahl" in et or "Entscheidungsdatum" in et:
            gzs = _geschaeftszahlen(et.get("Geschaeftszahl"))
            gz = gzs[0] if gzs else ""
            if len(gzs) > 1 and gz and not re.search(r"(?:^|\s)u\.?\s*a\.?$", gz, re.IGNORECASE):
                gz = f"{gz} ua"
            datum = _iso_datum(_textwert(et.get("Entscheidungsdatum")))
            return gz, datum
        if "#text" in et:
            et = et["#text"]
        elif len(et) == 1 and isinstance(next(iter(et.values())), dict):
            return _entscheidungstext_gz_datum(next(iter(et.values())))
        else:
            return "", ""
    text = str(et).strip() if et is not None else ""
    if not text:
        return "", ""
    m = re.search(r"\b(\d{4}-\d{2}-\d{2})\b", text) or re.search(r"\b(\d{1,2}\.\d{1,2}\.\d{4})\b", text)
    if m:
        datum = _iso_datum(m.group(1))
        vor = text[:m.start()]
        gz = re.sub(r"(?:\s+vom|\s*[,(;:-])+\s*$", "", vor, flags=re.IGNORECASE).strip()
        return gz, datum
    return text, ""


def judikatur_meldung(jd: dict, gericht: str | None = None) -> str:
    """Kompakte Meldung für `stand`: Dokumenttyp, maßgebliche Geschäftszahl, Datum und ECLI.

    Bei Justiz-Rechtssätzen stehen die Entscheidungen in Beisatz-Reihenfolge (T1, T2, …); der letzte
    Eintrag von `Justiz.Entscheidungstexte` liefert die auslösende Geschäftszahl samt eigenem
    Entscheidungsdatum (während `jd["Entscheidungsdatum"]` das Maximum über alle Entscheidungen ist).
    Bei anderen Datensätzen (z. B. VfGH-Sammelverfahren, Entscheidungstexten) entspricht die erste
    Geschäftszahl der ECLI; weitere werden mit „ ua“ abgekürzt.
    """
    doktyp = _textwert(jd.get("Dokumenttyp"))
    ecli = ", ".join(s for s in (_textwert(x) for x in liste(jd.get("EuropeanCaseLawIdentifier"))) if s)
    gzs = _geschaeftszahlen(jd.get("Geschaeftszahl"))
    datum = _iso_datum(_textwert(jd.get("Entscheidungsdatum")))

    justiz = jd.get("Justiz")
    andere_gerichte = any(k in jd for k in ("Vfgh", "Vwgh", "Bvwg", "Lvwg"))
    ist_justiz_rs = doktyp.lower() == "rechtssatz" and (
        isinstance(justiz, dict)
        or gericht == "Justiz"
        or (not andere_gerichte and ":RS" in ecli)
    )

    if ist_justiz_rs:
        et_gz, et_datum = "", ""
        if isinstance(justiz, dict):
            for et in reversed(liste(justiz.get("Entscheidungstexte"))):
                et_gz, et_datum = _entscheidungstext_gz_datum(et)
                if et_gz or et_datum:
                    break
        gz = et_gz or (gzs[-1] if gzs else "")
        if et_datum:
            datum = et_datum
    else:
        gz = gzs[0] if gzs else ""
        if len(gzs) > 1 and gz and not re.search(r"(?:^|\s)u\.?\s*a\.?$", gz, re.IGNORECASE):
            gz = f"{gz} ua"

    kopf = " ".join(x for x in (doktyp, gz) if x)
    return ", ".join(x for x in (kopf, datum, ecli) if x)


def hinweis_neubelegung(norm: dict, neu: dict) -> str | None:
    """Ein Datum nach der dokumentierten Aufhebung ist ein Hinweis, kein Beweis für einen anderen Inhalt.

    `ausser_kraft` ist der letzte Geltungstag der modellierten Fassung (JJJJ-MM-TT, wie `ab` aus dem RIS); erst eine
    Fassung, die danach beginnt, kann eine Neubelegung der Nummer sein. Der Hinweis zählt nicht als offen, wird aber
    am Ende des Laufs gezählt, damit eine falsch gesetzte `ausser_kraft` keine echte Änderung still verdeckt."""
    ende, beginn = norm.get("ausser_kraft"), neu.get("ab")
    # `bekannt` kann eine heute modellierte Neubelegung enthalten (z. B. ABGB § 184): dann gilt die Neubelegung als
    # schon gesichtet, und deren nächste Änderung muss weiterhin als offen gemeldet werden.
    if ende and beginn and beginn > ende and not norm.get("bekannt"):
        return (f'[INFO] Mögliche Neubelegung nach Außerkrafttreten am {ende}: '
                f'{neu["nor"]} ab {beginn} ({neu["kundmachung"]})')
    return None


def indizes_aus_doc(doc: dict) -> list[str]:
    """Extrahiert die RIS-Indizes (Feld `Indizes` in BrKons/LrKons) eines Dokuments ohne Duplikate."""
    _, kons = meta(doc)
    erg: list[str] = []
    for x in liste(kons.get("Indizes")):
        if isinstance(x, str):
            s = re.sub(r"\s+", " ", x).strip()
            if s and s not in erg:
                erg.append(s)
    return erg


def indizes_abfragen(gesetzesnummer: str, land: str | None = None) -> list[str]:
    """Fragt die RIS-Indizes eines Gesetzes mit genau einer API-Abfrage ab."""
    ep, base = konsolidiert(land)
    _, docs = abfrage(ep, {**base, "Gesetzesnummer": gesetzesnummer, "DokumenteProSeite": "Ten"})
    passende = [d for d in docs if im_land(d, land)]
    for d in passende:
        idx = indizes_aus_doc(d)
        if idx:
            return idx
    return []


def indizes_befehl(pfad: str | None, speichern: bool, alle: bool = False, pause: float = 1.0) -> int:
    """Fragt fehlende RIS-Indizes je Gesetz in `stand/` höflich ab und legt sie optional im Dateikopf ab.
    Die Pause zwischen zwei Abfragen ist mindestens `hoeflich.STANDARD_PAUSE` (1 s); gesammelte Ergebnisse werden auch bei
    Abbruch (Strg-C, `SystemExit`, Fehler) gespeichert."""
    global _ABFRAGEN, PAUSE_SEKUNDEN
    _ABFRAGEN = 0
    _CLIENT.abfragen = 0
    alte_pause = PAUSE_SEKUNDEN
    PAUSE_SEKUNDEN = max(pause, hoeflich.STANDARD_PAUSE)
    updates: dict[tuple, list[str]] = {}
    try:
        vorhanden = stand_daten.indizes(pfad)
        ziele = sorted(
            (g for g, v in vorhanden.items() if alle or v is None),
            key=lambda g: (g[0] or "", g[1]),
        )
        if not ziele:
            print("Alle Gesetze in stand/ haben bereits Indizes (mit --alle neu abfragen).")
            return 0
        print(f"Frage RIS-Indizes für {len(ziele)} Gesetze ab (Pause {PAUSE_SEKUNDEN:.1f} s)...", flush=True)
        leer = 0
        fehler = 0
        for i, (land, nr) in enumerate(ziele, 1):
            try:
                idx = indizes_abfragen(nr, land)
            except Exception as exc:
                print(f"FEHLER {land or 'Bund'} {nr}: {exc}", file=sys.stderr, flush=True)
                fehler += 1
                continue
            updates[(land, nr)] = idx
            if not idx:
                leer += 1
                print(f"  [ohne Index] {land or 'Bund'} {nr}", flush=True)
            if speichern and len(updates) >= 50:
                stand_daten.setze_indizes(updates, pfad)
                updates.clear()
            if i % 25 == 0 or i == len(ziele):
                print(f"  {i}/{len(ziele)} abgefragt ({_ABFRAGEN} RIS-Abfragen, {leer} ohne Index, {fehler} Fehler)", flush=True)
        print(f"Fertig: {len(ziele) - fehler} Gesetze verarbeitet, {leer} ohne Index, {fehler} Fehler ({_ABFRAGEN} RIS-Abfragen).")
        return 1 if fehler else 0
    finally:
        # auch bei Abbruch nichts verlieren: noch nicht gespeicherte Ergebnisse jetzt schreiben
        if speichern and updates:
            stand_daten.setze_indizes(updates, pfad)
            print(f"{len(updates)} noch offene Ergebnisse gespeichert.", file=sys.stderr, flush=True)
        PAUSE_SEKUNDEN = alte_pause


def indizes_ergaenzen(pfad: str | None = None) -> bool:
    """Holt die RIS-Indizes für alle Gesetze in `stand/`, deren Kopf noch keine hat (neu angelegte Gesetze), mit je einer
    Abfrage und speichert sie. Ohne Netz oder bei RIS-Fehlern bricht das nichts ab: Es bleibt ein Hinweis, und das Gesetz
    steht auf der Webseite unter „Ohne Zuordnung“, bis `python3 tools/ris.py indizes --speichern` läuft.
    Gibt `True` zurück, wenn danach bei keinem Gesetz `indizes` fehlt."""
    try:
        if not any(v is None for v in stand_daten.indizes(pfad).values()):
            return True
        indizes_befehl(pfad, True)
    except (Exception, SystemExit) as exc:   # kein Netz, RIS-Fehler, Abfragegrenze: Hinweis statt Abbruch
        print(f"HINWEIS: RIS-Indizes konnten nicht geholt werden ({exc}).", file=sys.stderr)
    fehlt = [g for g, v in stand_daten.indizes(pfad).items() if v is None]
    if fehlt:
        print(f"HINWEIS: {len(fehlt)} Gesetz(e) in stand/ ohne `indizes`; später `python3 tools/ris.py indizes --speichern` "
              "(bis dahin steht das Gesetz auf der Webseite unter „Ohne Zuordnung“).", file=sys.stderr)
    return not fehlt


def stand(pfad: str | None, speichern: bool, normen: list[str] | None = None, gerichte: list[str] | None = None) -> int:
    global _ABFRAGEN
    _ABFRAGEN = 0
    _CLIENT.abfragen = 0
    gefiltert = bool(normen or gerichte)
    if speichern and gefiltert:
        raise SystemExit("--speichern kann nicht mit --norm oder --gericht kombiniert werden")
    cfg = stand_daten.laden(pfad)

    alle_gruppiert = gruppierte_gesetze(cfg)

    norm_filter_eintraege = [(raw, norm_schluessel(raw)) for raw in normen] if normen else []
    norm_filter = {k for _, k in norm_filter_eintraege} if normen else None
    gericht_filter = set(gerichte) if gerichte else None
    getroffene_normen: set[str] = set()

    if norm_filter is not None:
        ziel_normen = []
        for n in cfg.get("normen", []):
            nk = norm_schluessel(f'{n["kurz"]} {n["art"]} {n["nummer"]}')
            if nk in norm_filter:
                ziel_normen.append(n)
                getroffene_normen.add(nk)
    elif gericht_filter is not None:
        ziel_normen = []
    else:
        ziel_normen = list(cfg.get("normen", []))

    ziel_abdeckung = [] if gefiltert else list(cfg.get("abdeckung", []))
    ziel_judikatur = []
    for j in cfg.get("judikatur", []):
        if gericht_filter is not None and j["gericht"] not in gericht_filter:
            continue
        if norm_filter is not None:
            jk = norm_schluessel(j["norm"])
            treffer = [fk for fk in norm_filter if jk == fk or jk.startswith(fk + " ")]
            if not treffer:
                continue
            getroffene_normen.update(treffer)
        ziel_judikatur.append(j)

    if gefiltert and not ziel_normen and not ziel_judikatur:
        filter_teile = []
        if normen:
            filter_teile.append(f"--norm {', '.join(normen)}")
        if gerichte:
            filter_teile.append(f"--gericht {', '.join(gerichte)}")
        print(f"Keine passenden Einträge in {pfad} gefunden ({'; '.join(filter_teile)}).", file=sys.stderr)
        return 1

    if normen:
        gewarnt: set[str] = set()
        for raw, fk in norm_filter_eintraege:
            if fk not in getroffene_normen and fk not in gewarnt:
                gewarnt.add(fk)
                print(f"Warnung: Kein passender Eintrag in {pfad} für --norm {raw!r}.", file=sys.stderr)

    heute = datetime.date.today()
    seit = cfg["stand"]
    offen: list[dict] = []
    neubelegungen = 0  # Hinweise auf mögliche Neubelegung (zählen nicht als offen, werden aber gemeldet)

    # Gesetze mit >= 3 Normen oder Abdeckung einmal pro Gesetz laden und lokal abgleichen
    ziel_cfg = {"normen": ziel_normen, "abdeckung": ziel_abdeckung}
    gesetz_cache: dict[tuple[str | None, str], list[dict]] = {}
    for land, nr in sorted(gruppierte_gesetze(ziel_cfg), key=lambda x: (x[0] or "", x[1])):
        gesetz_cache[(land, nr)] = geltende_bestimmungen(nr, heute.isoformat(), land)

    print(f"Stand: {seit}, geprüft am {heute}")
    if ziel_normen or not gefiltert:
        print("\nNormen:")
    for n in ziel_normen:
        name = f'{n["kurz"]} {n["art"]} {n["nummer"]}'
        bekannt = {n["dokumentnummer"], *n.get("bekannt", [])}
        meldungen = []
        hinweise = []
        gilt_schon = None   # heute geltende Fassung, die schon unter `bekannt` steht (#1160)
        kette: set[str] = set()   # Dokumentnummern der angekündigten Folgefassungen
        ausser_kraft = n.get("ausser_kraft")
        land = n.get("land")
        key = (land, n["gesetzesnummer"])
        # `gilt_ab` im Stand: die Norm ist kundgemacht, gilt aber erst ab diesem Tag (Jahreswechsel-Verordnungen);
        # bis dahin wird ihre Fassung an diesem Tag abgefragt statt „gilt heute nicht mehr“ zu melden.
        pruef_tag = max(heute.isoformat(), n.get("gilt_ab", ""))
        if key in gesetz_cache and pruef_tag == heute.isoformat():
            f_ = norm_in_gesetz_suchen(gesetz_cache[key], n["art"], n["nummer"], land, bekannt)
        else:
            f_ = fassung(n["gesetzesnummer"], n["art"], n["nummer"], pruef_tag, land, bekannt)
            if f_ is None and pruef_tag == heute.isoformat() and key not in gesetz_cache and key in alle_gruppiert:
                gesetz_cache[key] = geltende_bestimmungen(n["gesetzesnummer"], heute.isoformat(), land)
                f_ = norm_in_gesetz_suchen(gesetz_cache[key], n["art"], n["nummer"], land, bekannt)
        if f_ is None:
            # `ausser_kraft` im Stand: bekannt aufgehoben, das Modell bildet es ab (Stichtag).
            if not (ausser_kraft and ausser_kraft < heute.isoformat()):
                meldungen.append("gilt heute nicht mehr (aufgehoben oder umnummeriert?)")
        elif f_["nor"] not in bekannt:
            if hinweis := hinweis_neubelegung(n, f_):
                hinweise.append(hinweis)
                f_ = None  # Nicht den Fassungsverlauf einer möglichen Neubelegung verfolgen.
            else:
                meldungen.append(f'neue geltende Fassung {f_["nor"]} ab {f_["ab"]} ({f_["kundmachung"]})')
        elif f_["nor"] != n["dokumentnummer"] and pruef_tag == heute.isoformat():
            gilt_schon = f_   # steht schon unter `bekannt`: unten prüfen, ob die dokumentnummer nicht die jüngere Fassung ist
        # Angekündigte Fassungen: der Kette der Außerkrafttretensdaten folgen (höchstens fünf Schritte).
        # Das RIS verwendet „9000-01-01“ (oder „9999-12-31“) als Platzhalter für unbefristete Normen.
        for _ in range(5):
            if f_ is None or not f_["bis"] or f_["bis"] >= "9000-01-01":
                break
            bis = f_["bis"]
            tag = (datetime.date.fromisoformat(bis) + datetime.timedelta(days=1)).isoformat()
            f_ = fassung(n["gesetzesnummer"], n["art"], n["nummer"], tag, land, bekannt)
            if f_ is not None:
                kette.add(f_["nor"])
            if f_ is None:
                if bis not in (n.get("befristet"), ausser_kraft):
                    meldungen.append(f"tritt mit Ablauf des {bis} außer Kraft, keine Folgefassung")
            elif f_["nor"] not in bekannt:
                if hinweis := hinweis_neubelegung(n, f_):
                    hinweise.append(hinweis)
                    break
                meldungen.append(f'angekündigte Fassung {f_["nor"]} ab {f_["ab"]} ({f_["kundmachung"]})')
        if gilt_schon is not None and n["dokumentnummer"] not in kette:
            # Ist die dokumentnummer eine Folgefassung der heute geltenden (bewusst vorgezogen), bleibt alles still; sonst gilt die
            # angekündigte Fassung schon, und der Eintrag läge ohne diese Meldung still bei der alten Nummer.
            meldungen.insert(0, f'angekündigte Fassung {gilt_schon["nor"]} gilt seit {gilt_schon["ab"]}, die dokumentnummer ist noch '
                                f'{n["dokumentnummer"]}: `ris.py stand --nachziehen` ({gilt_schon["kundmachung"]})')
        status = "OFFEN" if meldungen else "INFO " if hinweise else "ok   "
        print(f"  {status} {name} ({n['dokumentnummer']})")
        neubelegungen += len(hinweise)
        for hinweis in hinweise:
            print(f"        {hinweis}")
        for m in meldungen:
            print(f"        {m}")
            offen.append({"was": "norm", "norm": name, "meldung": m, "dateien": n.get("dateien", [])})

    # Abdeckung: Gesetze, die vollständig bearbeitet werden (nutzt denselben Cache ohne neue Abfragen).
    if ziel_abdeckung:
        print("\nAbdeckung:")
    for g in ziel_abdeckung:
        key = (g.get("land"), g["gesetzesnummer"])
        docs = gesetz_cache.get(key) or geltende_bestimmungen(g["gesetzesnummer"], heute.isoformat(), g.get("land"))
        geltend = [bezeichnung(d) for d in docs]
        status: dict = g["bestimmungen"]
        meldungen = [f"neue Bestimmung {b}, noch ohne Status" for b in geltend if b not in status]
        meldungen += [f"{b} gilt nicht mehr" for b in status if b not in geltend]
        zahl = {"modelliert": 0, "nicht": 0, "offen": 0}
        for b in geltend:
            s = status.get(b, "offen")
            zahl["modelliert" if s.startswith("modelliert") else "nicht" if s.startswith("nicht modelliert") else "offen"] += 1
        print(f"  {'OFFEN' if meldungen else 'ok   '} {g['kurz']}: {len(geltend)} Bestimmungen, "
              f"{zahl['modelliert']} modelliert, {zahl['nicht']} bewusst nicht, {zahl['offen']} offen")
        for m in meldungen:
            print(f"        {m}")
            offen.append({"was": "abdeckung", "norm": g["kurz"], "meldung": m, "dateien": g.get("dateien", [])})

    # Rechtsprechung: Dokumente, die seit dem Stand ins RIS kamen oder geändert wurden. Rechtssätze
    # tragen das Datum ihrer jüngsten Entscheidung; Entscheidungen erscheinen oft erst Monate später
    # im RIS. Deshalb ein Fenster von zwei Jahren vor dem Stand, gefiltert nach dem Änderungsdatum.
    fenster = (datetime.date.fromisoformat(seit) - datetime.timedelta(days=730)).isoformat()
    if ziel_judikatur or not gefiltert:
        print("\nRechtsprechung:")
    for j in ziel_judikatur:
        # alle Seiten: bei mehr als 100 Treffern im Fenster (etwa ABGB § 879, B-VG Art 140) fehlten sonst Dokumente
        docs = alle_seiten("Judikatur", {"Applikation": j["gericht"], "Norm": j["norm"],
                                         "EntscheidungsdatumVon": fenster})
        gesichtet = set(j.get("gesichtet", []))
        neu = []
        for d in docs:
            allg = d["Data"]["Metadaten"]["Allgemein"]
            geaendert = allg.get("Geaendert") or allg.get("Veroeffentlicht") or ""
            schluessel = f'{d["Data"]["Metadaten"]["Technisch"]["ID"]}@{geaendert}'
            if geaendert >= seit and schluessel not in gesichtet:
                jd = d["Data"]["Metadaten"]["Judikatur"]
                neu.append({"was": "judikatur", "norm": f'{j["norm"]} ({j["gericht"]})', "schluessel": schluessel,
                            "meldung": judikatur_meldung(jd, j["gericht"]),
                            "dateien": j.get("dateien", [])})
        print(f"  {'OFFEN' if neu else 'ok   '} {j['norm']} ({j['gericht']}): {len(neu)} neu oder geändert")
        for x in neu:
            print(f"        {x['meldung']}  [{x['schluessel']}]")
        offen += neu

    print(f"\n{len(offen)} offen. ({_ABFRAGEN} RIS-Abfragen)")
    if neubelegungen:
        print(f"{neubelegungen} Hinweise auf mögliche Neubelegung (zählen nicht als offen): von Hand prüfen, "
              "ob `ausser_kraft` stimmt und die neue Fassung wirklich einen anderen Inhalt hat.")
    if speichern:
        cfg["geprueft"] = heute.isoformat()
        cfg["offen"] = offen
        if not offen:
            cfg["stand"] = heute.isoformat()
            # gesichtete Rechtsprechung vor dem neuen Stand wird nicht mehr gebraucht
            for j in cfg["judikatur"]:
                j["gesichtet"] = [s for s in j.get("gesichtet", []) if s.split("@")[1] >= cfg["stand"]]
        neue_koepfe: dict[tuple, dict] = {}
        vorh_indizes = stand_daten.indizes(pfad)
        for key, docs in gesetz_cache.items():
            if vorh_indizes.get(key) is None and docs:
                for d in docs:
                    idx = indizes_aus_doc(d)
                    if idx:
                        neue_koepfe[key] = {"indizes": idx}
                        break
        stand_daten.speichern(cfg, pfad, koepfe=neue_koepfe or None)
        print(f"Gespeichert in {pfad or 'stand/'}" + (f", Stand jetzt {cfg['stand']}." if not offen else "."))
    return 0


# --- Neue Gesetze und Änderungen im Bundesgesetzblatt (BgblAuth) ------------------------------

# Kurztitel-Synonyme, damit Novellen im BGBl zuverlässig modellierten Gesetzen zugeordnet werden.
GESETZ_SYNONYME: dict[str, list[str]] = {
    "ABGB": ["allgemeines bürgerliches gesetzbuch", "abgb"],
    "B-VG": ["bundes-verfassungsgesetz", "b-vg"],
    "EStG 1988": ["einkommensteuergesetz", "estg"],
    "NRWO": ["nationalrats-wahlordnung", "nrwo"],
    "MRG": ["mietrechtsgesetz", "mrg"],
    "KSchG": ["konsumentenschutzgesetz", "kschg"],
    "WEG 2002": ["wohnungseigentumsgesetz", "weg 2002"],
    "VerG 2002": ["vereinsgesetz", "verg"],
    "EheG": ["ehegesetz", "eheg"],
    "JGG 1988": ["jugendgerichtsgesetz", "jgg"],
    "StGB": ["strafgesetzbuch", "stgb"],
    "FSG": ["führerscheingesetz", "fsg"],
    "KJBG 1987": ["kinder- und jugendlichen-beschäftigungsgesetz", "kjbg"],
    "VStG": ["verwaltungsstrafgesetz", "vstg"],
    "FAGG": ["fern- und auswärtsgeschäfte-gesetz", "fagg"],
    "VGG": ["verbrauchergewährleistungsgesetz", "vgg"],
    "MRK": ["menschenrechtskonvention", "konvention zum schutze der menschenrechte", "mrk", "emrk"],
    "StGG": ["staatsgrundgesetz", "stgg"],
    "VersG": ["versammlungsgesetz", "versg"],
    "AktG": ["aktiengesetz", "aktg"],
    "GenG": ["genossenschaftsgesetz", "geng"],
    "GenRevG": ["genossenschaftsrevisionsgesetz", "genrevg"],
    # MSchG steht in stand.json für zwei Gesetze (Mutterschutz, Markenschutz)
    "MSchG": ["mutterschutzgesetz", "markenschutzgesetz", "mschg"],
    "EKHG": ["eisenbahn- und kraftfahrzeughaftpflichtgesetz", "ekhg"],
    "PatVG": ["patientenverfügungs-gesetz", "patientenverfügungsgesetz", "patvg"],
    "StPO": ["strafprozeßordnung", "strafprozessordnung", "stpo"],
    "SPG": ["sicherheitspolizeigesetz", "spg"],
    "EO": ["exekutionsordnung"],
    "WaffG": ["waffengesetz", "waffg"],
    "UrhG": ["urheberrechtsgesetz", "urhg"],
    "MedienG": ["mediengesetz", "medieng"],
    "ECG": ["e-commerce-gesetz", "ecg"],
    "JN": ["jurisdiktionsnorm"],
    "ZPO": ["zivilprozeßordnung", "zivilprozessordnung", "zpo"],
    "GGG": ["gerichtsgebührengesetz"],
    "VersVG": ["versicherungsvertragsgesetz", "versvg"],
    "PRG": ["pauschalreisegesetz"],
    "UWG": ["gesetz gegen den unlauteren wettbewerb", "uwg"],
    "BVergG 2018": ["bundesvergabegesetz", "bvergg"],
    # Ring 5
    "ErbStG 1955": ["erbschafts- und schenkungssteuergesetz", "erbstg"],
    "StiftEG 2008": ["stiftungseingangssteuergesetz", "stifteg"],
    "BWAG": ["bodenwertabgabegesetz", "bwag"],
    "BewG 1955": ["bewertungsgesetz 1955", "bewg"],
    "InvFG 2011": ["investmentfondsgesetz 2011", "invfg"],
    "DMSG 1923": ["denkmalschutzgesetz", "dmsg"],
    "WEviG": ["wählerevidenzgesetz 2018", "wevig"],
    "VBefrG": ["volksbefragungsgesetz 1989", "vbefrg"],
    "VAbstG": ["volksabstimmungsgesetz 1972", "vabstg"],
    "VoBeG": ["volksbegehrengesetz 2018", "vobeg", "vobg"],
    "BStMG 2002": ["bundesstraßen-mautgesetz 2002", "bstmg"],
    "AHG": ["amtshaftungsgesetz", "ahg"],
    "PHG": ["produkthaftungsgesetz", "phg"],
    "ZaDiG 2018": ["zahlungsdienstegesetz 2018", "zadig"],
    "VOG 1972": ["verbrechensopfergesetz", "vog"],
    "GSpG": ["glücksspielgesetz", "gspg"],
    "OTPG": ["organtransplantationsgesetz", "otpg"],
    "AsylG 2005": ["asylgesetz", "asylg"],
    "ASchG": ["arbeitnehmerinnenschutzgesetz", "aschg"],
    "VZKG": ["verbraucherzahlungskontogesetz", "vzkg"],
    "APSG": ["arbeitsplatz-sicherungsgesetz", "apsg"],
    "ZDG": ["zivildienstgesetz", "zdg"],
    "WG 2001": ["wehrgesetz", "wg"],
    "IFG": ["informationsfreiheitsgesetz", "ifg"],
    "WGG": ["wohnungsgemeinnützigkeitsgesetz", "wgg"],
    "GrStG 1955": ["grundsteuergesetz", "grstg"],
    "KHVG 1994": ["kraftfahrzeug-haftpflichtversicherungsgesetz", "khvg"],
    "StRegG": ["strafregistergesetz", "stregg"],
    "TilgG 1972": ["tilgungsgesetz", "tilgg"],
    "NÄG 1988": ["namensänderungsgesetz", "naeg", "näg"],
    "UVG": ["unterhaltsvorschussgesetz", "uvg"],
    "AMSG": ["arbeitsmarktservicegesetz", "amsg"],
    "BEinstG": ["behinderteneinstellungsgesetz", "beinstg"],
    "AVRAG": ["arbeitsvertragsrechts-anpassungsgesetz", "avrag"],
    "FinStrG": ["finanzstrafgesetz", "finstrg"],
    "BAO": ["bundesabgabenordnung", "bao"],
    "GebG 1957": ["gebührengesetz"],
    "PassG": ["passgesetz"],
    "Oö. Jagdgesetz 2024": ["jagdgesetz"],
    "NÖ Jagdgesetz 1974": ["jagdgesetz"],
    "HBeG": ["hausbetreuungsgesetz", "hbeg"],
    "Parkometergesetz 2006": ["parkometergesetz"],
    "VersStG 1953": ["versicherungssteuergesetz"],
    "NoVAG 1991": ["normverbrauchsabgabegesetz", "novag"],
    "TKG 2021": ["telekommunikationsgesetz", "tkg"],
    "HeizKG": ["heiz- und kältekostenabrechnungsgesetz", "heizkostenabrechnungsgesetz", "heizkg"],
    "TNRSG": ["tabak- und nichtraucherinnen- bzw. nichtraucherschutzgesetz", "tnrsg"],
    "SGV": ["suchtgift-grenzmengenverordnung"],
    "SMG": ["suchtmittelgesetz", "smg"],
    "ORF-G": ["orf-gesetz"],
    "ORF-Beitrags-Gesetz 2024": ["orf-beitrags-gesetz"],
    "ARG": ["arbeitsruhegesetz"],
    "AZG": ["arbeitszeitgesetz", "azg"],
    "UrlG": ["urlaubsgesetz", "urlg"],
    "Oö. Fischereigesetz 2020": ["fischereigesetz"],
    "NÖ Fischereigesetz 2001": ["fischereigesetz"],
    "EAG": ["erneuerbaren-ausbau-gesetz"],
    "ElWG": ["elektrizitätswirtschaftsgesetz", "elwg"],
    "VbVG": ["verbandsverantwortlichkeitsgesetz", "vbvg"],
    "AÜG": ["arbeitskräfteüberlassungsgesetz", "aüg"],
    "NÖ Hundehaltegesetz": ["hundehaltegesetz"],
    "HAG": ["hundeabgabegesetz"],
    "Wiener Tierhaltegesetz": ["tierhaltegesetz"],
    "TSchG": ["tierschutzgesetz", "tschg"],
    "Oö. SOHAG": ["oö. sozialhilfe-ausführungsgesetz", "sozialhilfe-ausführungsgesetz"],
    "WWBG": ["wiener wohnbeihilfegesetz"],
    "WMG": ["wiener mindestsicherungsgesetz"],
    "SH-GG": ["sozialhilfe-grundsatzgesetz"],
    "AuslBG": ["ausländerbeschäftigungsgesetz", "auslbg"],
    "NAG": ["niederlassungs- und aufenthaltsgesetz", "nag"],
    "AußStrG": ["außerstreitgesetz", "ausserstreitgesetz", "außstrg"],
}


def klassifiziere_bgbl(docs: list[dict], cfg: dict, teil: str = "1") -> list[dict]:
    """Filtert BGBl-Dokumente nach Teil und ordnet sie als Aktualisierung oder Ergänzung ein."""
    erlaubt = {"1": {"Teil1"}, "2": {"Teil2"}, "3": {"Teil3"}, "alle": {"Teil1", "Teil2", "Teil3"}}[teil]
    modelliert: dict[str, list[str]] = {}
    for n in cfg.get("normen", []):
        if n.get("land"):
            continue
        kurz = n["kurz"]
        modelliert.setdefault(kurz, [])
        for d in n.get("dateien", []):
            if d not in modelliert[kurz]:
                modelliert[kurz].append(d)

    ergebnis: list[dict] = []
    for d in docs:
        br = d["Data"]["Metadaten"].get("Bundesrecht", {})
        bg = br.get("BgblAuth", {})
        if bg.get("Teil") not in erlaubt:
            continue
        kurztitel = br.get("Kurztitel") or ""
        titel = br.get("Titel") or kurztitel
        suchtext = f"{kurztitel} {titel}".lower()
        betroffene_gesetze: list[str] = []
        betroffene_dateien: list[str] = []
        for kurz, dateien in modelliert.items():
            schluessel = GESETZ_SYNONYME.get(kurz, [kurz.lower()])
            if any(re.search(rf"(?<![a-zäöüß]){re.escape(s)}(?![a-zäöüß])", suchtext) for s in schluessel):
                betroffene_gesetze.append(kurz)
                for df in dateien:
                    if df not in betroffene_dateien:
                        betroffene_dateien.append(df)
        ist_novelle = any(w in suchtext for w in ("änderung", "aufhebung", "novelle", "anpassung"))
        art = "aktualisierung" if betroffene_gesetze else ("novelle_unmodelliert" if ist_novelle else "neues_gesetz")
        ergebnis.append({
            "art": art,
            "teil": bg.get("Teil", ""),
            "bgbl": bg.get("Bgblnummer", ""),
            "datum": bg.get("Ausgabedatum", ""),
            "typ": bg.get("Typ", ""),
            "kurztitel": kurztitel or titel[:120],
            "titel": titel,
            "eli": br.get("Eli") or d["Data"]["Metadaten"].get("Allgemein", {}).get("DokumentUrl", ""),
            "betrifft": betroffene_gesetze,
            "dateien": betroffene_dateien,
        })
    return ergebnis


def aenderungen(pfad: str | None, seit: str | None, tage: int | None, teil: str, pakete: bool, als_json: bool) -> int:
    cfg = stand_daten.laden(pfad)
    heute = datetime.date.today()
    if seit:
        von = seit
    elif tage is not None:
        von = (heute - datetime.timedelta(days=tage)).isoformat()
    else:
        von = cfg["stand"]

    docs = alle_seiten("Bundesrecht", {"Applikation": "BgblAuth", "Kundmachungsdatum.Von": von})
    eintraege = klassifiziere_bgbl(docs, cfg, teil=teil)

    if als_json:
        print(json.dumps({"seit": von, "teil": teil, "anzahl": len(eintraege), "eintraege": eintraege},
                         ensure_ascii=False, indent=2))
        return 0

    akt = [e for e in eintraege if e["art"] == "aktualisierung"]
    neu = [e for e in eintraege if e["art"] == "neues_gesetz"]
    nov = [e for e in eintraege if e["art"] == "novelle_unmodelliert"]

    if pakete:
        print(f"# Arbeitspaket-Vorschläge aus BGBl (seit {von}, Teil: {teil})\n")
        if akt:
            print("## Aktualisierung bestehender Module\n")
            for e in akt:
                print(f"- **[AKTUALISIERUNG] {e['bgbl']} ({e['datum']})**: {e['kurztitel']}")
                print(f"  - Betrifft: {', '.join(e['betrifft'])} ({', '.join(e['dateien'])})")
                print(f"  - Quelle: {e['eli']}")
                print("  - Aufgaben: Fassung prüfen, Modell und `stand.json` aktualisieren, "
                      "Änderungstest in `AustrianLawLean/Aenderungen.lean` ergänzen.")
            print()
        if neu:
            print("## Neue Bundesgesetze (Kandidaten für Ergänzung)\n")
            for e in neu:
                print(f"- **[NEU] {e['bgbl']} ({e['datum']})**: {e['kurztitel']}")
                print(f"  - Quelle: {e['eli']}")
            print()
        if nov:
            print("## Novellen noch nicht modellierter Gesetze\n")
            for e in nov:
                print(f"- **[NOVELLE] {e['bgbl']} ({e['datum']})**: {e['kurztitel']}")
                print(f"  - Quelle: {e['eli']}")
            print()
        if not eintraege:
            print("Keine Kundmachungen im Zeitraum gefunden.")
        return 0

    print(f"BGBl seit {von} (Teil: {teil}): {len(eintraege)} Treffer "
          f"({len(akt)} Aktualisierung, {len(neu)} neues Gesetz, {len(nov)} sonstige Novelle)\n")
    for e in eintraege:
        tag = {"aktualisierung": "AKT ", "neues_gesetz": "NEU ", "novelle_unmodelliert": "NOV "}[e["art"]]
        print(f"  {tag} {e['datum']}  {e['bgbl']:22}  {e['kurztitel']}")
        if e["betrifft"]:
            print(f"       -> betrifft {', '.join(e['betrifft'])}: {', '.join(e['dateien'])}")
    return 0


def main(argv: list[str]) -> int:
    if argv[:1] == ["aenderungen"]:
        p = argparse.ArgumentParser(
            prog="ris.py aenderungen",
            description="Sucht im BGBl (BgblAuth) nach neuen Gesetzen und Novellen für Arbeitspakete",
        )
        p.add_argument("--datei", default=None,
                       help="Stand: Repo-Wurzel, Verzeichnis stand/ oder eine einzelne JSON-Datei (Standard: stand/ dieses Repos)")
        p.add_argument("--seit", help="Kundmachungsdatum ab (JJJJ-MM-TT; Standard: stand aus stand.json)")
        p.add_argument("--tage", type=int, help="statt --seit: letzte N Tage ab heute")
        p.add_argument("--teil", choices=["1", "2", "3", "alle"], default="1",
                       help="BGBl-Teil: 1 (Gesetze, Standard), 2 (Verordnungen), 3 (Staatsverträge) oder alle")
        p.add_argument("--pakete", action="store_true", help="als Markdown-Arbeitspakete ausgeben")
        p.add_argument("--json", dest="als_json", action="store_true", help="als JSON ausgeben")
        a = p.parse_args(argv[1:])
        return aenderungen(a.datei, a.seit, a.tage, a.teil, a.pakete, a.als_json)

    if argv[:1] == ["indizes"]:
        p = argparse.ArgumentParser(
            prog="ris.py indizes",
            description="Fragt RIS-Indizes je Gesetz in stand/ höflich ab und trägt sie im Dateikopf nach",
        )
        p.add_argument("--datei", default=None, help="Stand-Verzeichnis oder Repo-Wurzel (Standard: dieses Repo)")
        p.add_argument("--speichern", action="store_true", help="Indizes in stand/*.json schreiben")
        p.add_argument("--alle", action="store_true", help="alle Gesetze neu abfragen (sonst nur fehlende)")
        p.add_argument("--pause", type=float, default=1.0, help="Sekunden zwischen zwei Abfragen (Standard 1.0)")
        a = p.parse_args(argv[1:])
        return indizes_befehl(a.datei, a.speichern, alle=a.alle, pause=a.pause)

    if argv[:1] == ["stand"]:
        p = argparse.ArgumentParser(
            prog="ris.py stand",
            description="Gleicht stand.json mit dem RIS ab: neue Fassungen, neue Rechtsprechung",
            epilog="Beispiele: ris.py stand --norm 'ABGB § 367', ris.py stand --gericht Vwgh",
        )
        p.add_argument("--datei", default=None,
                       help="Stand: Repo-Wurzel, Verzeichnis stand/ oder eine einzelne JSON-Datei (Standard: stand/ dieses Repos)")
        p.add_argument("--speichern", action="store_true",
                       help="Ergebnis in die Datei schreiben; ist nichts offen, rückt der Stand auf heute vor (nicht mit --norm/--gericht)")
        p.add_argument("--norm", action="append", metavar="NORM",
                       help="nur diese Norm prüfen (wiederholbar; z. B. 'ABGB § 367' oder 'ABGB §367'; "
                            "schließt bei Rechtsprechung auch Untergliederungen wie 'Abs. 1 Z 4' ein); überspringt Abdeckung")
        p.add_argument("--gericht", action="append", choices=GERICHTE,
                       help="nur Rechtsprechung dieses Gerichts prüfen (wiederholbar; ohne --norm werden Normen und Abdeckung übersprungen)")
        p.add_argument("--hash-nachtragen", action="store_true",
                       help="Hash des Normtexts (norm-text-v1) je Norm in stand.json nachtragen (eine Abfrage je Gesetz; "
                            "überschreibt nie einen vorhandenen Hash; Issue #912)")
        p.add_argument("--hash-pruefen", action="store_true",
                       help="Gesamtfassungen neu holen und Normen melden, deren Text nicht mehr zum gespeicherten Hash passt "
                            "(GEÄNDERT; nur von Hand, nie im Gate)")
        p.add_argument("--nachziehen", action="store_true",
                       help="angekündigte Fassungen (bekannt), die am Stichtag gelten, zur dokumentnummer machen; ohne --speichern nur "
                            "ein Probelauf mit Liste (Issue #1160; Regeln in tools/stand_nachziehen.py)")
        p.add_argument("--offline", action="store_true", help="mit --nachziehen: nichts abfragen, nur der Zwischenspeicher .ris-cache")
        p.add_argument("--frisch", action="store_true", help="mit --nachziehen: den Tageszwischenspeicher der Abfragen nicht benutzen")
        p.add_argument("--gesetz", metavar="KURZ", help="mit --hash-nachtragen/--hash-pruefen/--nachziehen: nur dieses Gesetz (Kurzname aus stand.json)")
        p.add_argument("--datum", help="mit --hash-…: Fassung vom (JJJJ-MM-TT; Standard: heute); mit --nachziehen: der Stichtag "
                                       "(streng JJJJ-MM-TT; mit --speichern nur heute)")
        p.add_argument("--max-abfragen", type=int, default=None, help="mit --hash-…: höchstens so viele RIS-Abfragen (Standard 100; "
                                                                      "mit --nachziehen 400)")
        p.add_argument("--pause", type=float, default=None, help="mit --hash-…: Sekunden zwischen zwei Abfragen (Standard 3; "
                                                                 "mit --nachziehen 1, nie weniger)")
        a = p.parse_args(argv[1:])
        if a.nachziehen:
            if a.hash_nachtragen or a.hash_pruefen or a.norm or a.gericht:
                p.error("--nachziehen kann nicht mit --hash-…, --norm oder --gericht kombiniert werden")
            import stand_nachziehen
            stand_nachziehen.nachziehen(a.datei, a.speichern, a.gesetz, a.datum, offline=a.offline, frisch=a.frisch,
                                            pause=1.0 if a.pause is None else a.pause,
                                            max_abfragen=400 if a.max_abfragen is None else a.max_abfragen)
            return 0
        if a.offline or a.frisch:
            p.error("--offline und --frisch gehören zu --nachziehen")
        if a.max_abfragen is None:
            a.max_abfragen = 100
        if a.pause is None:
            a.pause = 3.0
        if a.speichern and (a.norm or a.gericht):
            p.error("--speichern kann nicht mit --norm oder --gericht kombiniert werden")
        if a.hash_nachtragen or a.hash_pruefen:
            if a.hash_nachtragen and a.hash_pruefen:
                p.error("--hash-nachtragen und --hash-pruefen schließen sich aus")
            if a.speichern or a.norm or a.gericht:
                p.error("--hash-… kann nicht mit --speichern, --norm oder --gericht kombiniert werden")
            import gesamtfassung
            fn = gesamtfassung.hash_nachtragen if a.hash_nachtragen else gesamtfassung.hash_pruefen
            r = fn(a.datei, a.gesetz, a.datum, a.max_abfragen, a.pause)
            if a.hash_nachtragen:
                indizes_ergaenzen(a.datei)   # neu angelegte Gesetze bekommen ihre RIS-Indizes gleich mit (eine Abfrage je Gesetz)
                return 1 if r["fehler"] else 0
            return r
        if a.gesetz or a.datum:
            p.error("--gesetz und --datum gehören zu --hash-nachtragen, --hash-pruefen oder --nachziehen")
        return stand(a.datei, a.speichern, normen=a.norm, gerichte=a.gericht)

    if argv[:1] == ["judikatur"]:
        p = argparse.ArgumentParser(prog="ris.py judikatur", description="Rechtsprechung zu einer Norm und/oder zu Suchworten")
        p.add_argument("norm", nargs="?", help="Norm wie im RIS, z. B. 'ABGB §367', 'B-VG Art44', 'EStG 1988 §33'")
        p.add_argument("--suchworte", help="Suchworte, z. B. 'bewegliches System' oder 'Überbot UND Exekutionsordnung'")
        p.add_argument("--entscheidungstexte", action="store_true",
                       help="in den Entscheidungstexten suchen; ohne diese Option durchsucht das RIS bei Justiz, Vfgh und Vwgh nur die Rechtssätze; "
                            "bei Justiz nicht mit einer Norm verbinden (findet fast nur alte Entscheidungen)")
        p.add_argument("--gericht", choices=GERICHTE, default="Justiz",
                       help="Justiz (OGH und andere ordentliche Gerichte), Vfgh, Vwgh, … (Standard: Justiz)")
        p.add_argument("--anzahl", type=int, choices=sorted(SEITE), default=10, help="Treffer pro Seite")
        p.add_argument("--text", action="store_true", help="auch den Text jedes Dokuments holen (je eine Abfrage)")
        a = p.parse_args(argv[1:])
        if not a.norm and not a.suchworte:
            p.error("Norm oder --suchworte angeben")
        return judikatur(a.norm, a.gericht, a.anzahl, a.text, a.suchworte, a.entscheidungstexte)

    heute = datetime.date.today().isoformat()
    if argv[:1] == ["gesetz"]:
        p = argparse.ArgumentParser(prog="ris.py gesetz",
                                    description="Alle geltenden Bestimmungen eines Gesetzes (Liste oder mit Text)")
        p.add_argument("titel", help="Titel des Gesetzes (Teil genügt)")
        p.add_argument("--gesetzesnummer", help="falls der Titel mehrere Gesetze trifft")
        p.add_argument("--land", help="Bundesland für Landesrecht, z. B. Wien")
        p.add_argument("--datum", default=heute, help="Fassung vom (JJJJ-MM-TT)")
        p.add_argument("--text", action="store_true", help="auch den Text jeder Bestimmung holen (je eine Abfrage)")
        a = p.parse_args(argv[1:])
        return gesetz(a.titel, a.gesetzesnummer, a.datum, a.land, a.text)

    p = argparse.ArgumentParser(description=__doc__.splitlines()[0],
                                epilog="Weitere: ris.py gesetz --help, ris.py judikatur --help, ris.py stand --help")
    p.add_argument("titel", help="Titel des Gesetzes (Teil genügt), z. B. 'Bundes-Verfassungsgesetz'")
    p.add_argument("art", choices=["§", "Art"], help="§ für Paragraph, Art für Artikel")
    p.add_argument("nummer", help="z. B. 367, 44 oder 33a")
    p.add_argument("--land", help="Bundesland für Landesrecht, z. B. Wien")
    p.add_argument("--datum", default=heute, help="Fassung vom (JJJJ-MM-TT)")
    a = p.parse_args(argv)
    return bestimmung(a.titel, a.art, a.nummer, a.datum, a.land)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
