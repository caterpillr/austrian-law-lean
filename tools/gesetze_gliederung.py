#!/usr/bin/env python3
"""Holt Gliederung und Überschriften der Bundes- und Landesgesetze aus dem RIS für die Webseite „Gesetze“ (die Gesetze der Tabellen haben eine Seite).

    python3 tools/gesetze_gliederung.py abholen [--gesetz ABGB | --fehlende] [--datum JJJJ-MM-TT] [--cache VERZ]
    python3 tools/gesetze_gliederung.py pruefen [--gesetz ABGB]
    python3 tools/gesetze_gliederung.py liste-land [--land Wien]
    python3 tools/gesetze_gliederung.py abholen --land Wien|alle [--gesetz KÜRZEL | --fehlende]
    python3 tools/gesetze_gliederung.py neu-schreiben --land Wien|alle [--gesetz KÜRZEL]     (ohne Abrufe, aus dem Zwischenspeicher)

Landesrecht (LrKons): Die Gesetzesnummer ist nur je Land eindeutig, der Schlüssel ist (Land, Gesetzesnummer). Die Liste
`site/gesetze/land/liste.json` (land, kurz, gesetzesnummer, titel) schreibt `liste-land` aus `stand/` und `site/umfang.json`
(vorhandene Einträge behalten ihr Kürzel); die Dateien liegen unter `site/gesetze/land/<land>/<kürzel>.json`, die Seite heißt
`<land>-<kürzel>`. Doppelte Namen oder Schlüssel sind ein Fehler.

`abholen` holt je Gesetz aus `site/gesetze/liste.json` (Standard: alle; `--gesetz` wählt eines, `--fehlende` nur die ohne Datei, die kleinsten zuerst) die Liste aller an `--datum` geltenden Dokumente
(OGD-API v2.6, `tools/ris.py geltende_bestimmungen`) und danach je Dokument einmal das Xml (`NOR….xml`): Die
Metadaten der Suche enthalten weder die Überschrift eines Paragraphen noch die Gliederung, beide stehen nur im Text
(`<ueberschrift typ="para">` für die Überschrift, `typ="g1"`, `"g2"`, … für Teil, Hauptstück, Abschnitt; sie stehen
im Dokument des ersten Paragraphen der Einheit). Jede Abfrage geht über die höfliche HTTP-Schicht (`tools/hoeflich.py`,
1 s Pause, nie parallel). Der Lauf ist wiederaufnehmbar: Je Dokument liegt eine kleine Datei im Zwischenspeicher
(Standard `.ris-cache/gesetze/`, nicht im Repo); nur fehlende Dokumente werden geholt. Das Ergebnis ist
`site/gesetze/<dateiname>.json` (eine Zeile je Dokument; `dateiname` ist das Kürzel, wenn es nur Buchstaben ohne Umlaut, Ziffern, Leerzeichen,
Punkt und Bindestrich enthält, sonst der Seitenname). Nie im Gate und nie in der CI: rund eine Abfrage je Dokument (alle Bundesgesetze der
Tabellen zusammen rund 40 000, die Landesgesetze rund 14 000), also einmal und mit Zwischenspeicher.

`pruefen` ist die Offline-Prüfung dieser Dateien (Aufbau, eindeutige Dokumentnummern, Zahl gleich dem Kopf, Zahl
gleich `site/umfang.json`); sie läuft im Gate über `verify/test_gesetze.py`. Dazu meldet sie als Warnung (kein Fehler) Überschriften ohne
Gliederungswort, die mitten in einer Einheit auf der obersten Ebene landen (`warnungen`).

Ein weiteres Gesetz aufnehmen: Eintrag in `site/gesetze/liste.json` (kurz, gesetzesnummer, titel; das Kürzel ist eindeutig), danach
`python3 tools/gesetze_gliederung.py abholen --gesetz <kurz>`; Seiten und Tabelle entstehen beim Bau (`tools/gesetze_seite.py`).

Quelle: RIS, https://www.ris.bka.gv.at, CC BY 4.0. Nur Standardbibliothek.
"""
from __future__ import annotations

import argparse
import functools
import json
import re
import sys
import time
import xml.etree.ElementTree as ET
from datetime import date
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import ris  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
AUSGABE = ROOT / "site" / "gesetze"
CACHE = zwischenspeicher.schreibziel() / "gesetze"  # im Worktree der des Haupt-Checkouts
QUELLE = "RIS, https://www.ris.bka.gv.at, CC BY 4.0; OGD-API v2.6, Applikation BrKons, Fassung.FassungVom"
QUELLE_LAND = QUELLE.replace("BrKons", "LrKons")
NS = "{http://www.bka.gv.at}"
LISTE = AUSGABE / "liste.json"
UMFANG = ROOT / "site" / "umfang.json"
# Bundesland → Präfix der Dokumentnummern (LrKons)
LAENDER = {"Burgenland": "LBG", "Kärnten": "LKT", "Niederösterreich": "LNO", "Oberösterreich": "LOO", "Salzburg": "LSB",
           "Steiermark": "LST", "Tirol": "LTI", "Vorarlberg": "LVB", "Wien": "LWI"}


def gesetze_liste(datei: Path = LISTE) -> list[dict]:
    """Die Gesetze mit Detailseite aus `site/gesetze/liste.json` (Reihenfolge = Reihenfolge der Seite). Der Aufrufer ändert die
    Einträge nicht (`_json_aus_bytes`)."""
    return _json_aus_bytes(datei.read_bytes())["gesetze"]


_UMLAUTE = str.maketrans({"ä": "ae", "ö": "oe", "ü": "ue", "ß": "ss", "Ä": "Ae", "Ö": "Oe", "Ü": "Ue"})


@functools.lru_cache(maxsize=None)
def seitenname(kurz: str) -> str:
    """Name der Seite (und, bei Namen mit Sonderzeichen, der Datei) eines Gesetzes: nur a–z, 0–9 und Bindestrich, Umlaute
    umschrieben, höchstens 80 Zeichen („EStG 1988“ → „estg-1988“, „AÜG“ → „aueg“). Muss je Gesetz eindeutig sein
    (`verify/test_gesetze.py`)."""
    t = re.sub(r"[^a-z0-9]+", "-", kurz.translate(_UMLAUTE).lower()).strip("-")
    return t[:80].rstrip("-")


def dateiname(kurz: str) -> str:
    """Dateiname (ohne `.json`) in `site/gesetze/` und im Zwischenspeicher: das Kürzel selbst, wenn es nur Buchstaben ohne Umlaut,
    Ziffern, Leerzeichen, Punkt und Bindestrich enthält („BDG 1979“), sonst der Seitenname."""
    if re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9 .\-]{0,59}", kurz):
        return kurz
    return seitenname(kurz)


def gesetze_dict(datei: Path = LISTE) -> dict[str, tuple[str, str]]:
    """Kurzname -> (Gesetzesnummer, Titel)."""
    return {g["kurz"]: (g["gesetzesnummer"], g["titel"]) for g in gesetze_liste(datei)}


def land_seitenname(land: str, kurz: str) -> str:
    """Seite eines Landesgesetzes unter `gesetze/`: `<land>-<kürzel>`, beides ASCII („wien-wr-bo“)."""
    return f"{seitenname(land)}-{seitenname(kurz)}"


def datei_pfad(kurz: str, verzeichnis: Path = AUSGABE, land: str | None = None) -> Path:
    """Die Datei eines Gesetzes: Bund `<verzeichnis>/<dateiname>.json`, Land `<verzeichnis>/land/<land>/<seitenname>.json`."""
    if land is None:
        return verzeichnis / f"{dateiname(kurz)}.json"
    return verzeichnis / "land" / seitenname(land) / f"{seitenname(kurz)}.json"


def land_liste(verzeichnis: Path = AUSGABE) -> list[dict]:
    """Die Landesgesetze mit Detailseite aus `<verzeichnis>/land/liste.json`, geprüft (`land_liste_fehler`); fehlt die Datei: leer."""
    f = verzeichnis / "land" / "liste.json"
    if not f.exists():
        return []
    bund = verzeichnis / "liste.json"
    try:
        return _land_liste_geprueft(f.read_bytes(), bund.read_bytes() if bund.exists() else None)
    except ValueError as e:
        raise ValueError(f"{f}: {e}") from None


@functools.lru_cache(maxsize=4)
def _land_liste_geprueft(roh: bytes, bund: bytes | None) -> list[dict]:
    """`land_liste` nach Inhalt zwischengespeichert: die Liste samt Prüfung wird sonst für jedes Landesgesetz neu gelesen."""
    liste = _json_aus_bytes(roh)["gesetze"]
    fehler = land_liste_fehler(liste, _json_aus_bytes(bund)["gesetze"] if bund is not None else [])
    if fehler:
        raise ValueError("; ".join(fehler))
    return liste


def land_liste_fehler(liste: list[dict], bund: list[dict]) -> list[str]:
    """Schlüssel (Land, Gesetzesnummer) und Seitennamen sind eindeutig, auch gegen die Bundesgesetze und die festen Seiten."""
    fehler: list[str] = []
    schluessel: set[tuple[str, str]] = set()
    seiten = {seitenname(g["kurz"]): g["kurz"] for g in bund}
    seiten.update({"gruppen": "die Gruppenseite", "sachgebiet": "die Sachgebietsseiten"})
    for g in liste:
        land, kurz = g["land"], g["kurz"]
        if land not in LAENDER:
            fehler.append(f"{kurz}: unbekanntes Bundesland {land!r}")
            continue
        if not seitenname(kurz):
            fehler.append(f"{land} {kurz!r}: kein Name aus Buchstaben oder Ziffern")
        k = (land, g["gesetzesnummer"])
        if k in schluessel:
            fehler.append(f"{land} {g['gesetzesnummer']}: Gesetzesnummer doppelt")
        schluessel.add(k)
        name = land_seitenname(land, kurz)
        if name in seiten:
            fehler.append(f"Seitenname {name} doppelt: {seiten[name]} und {land} {kurz}")
        seiten[name] = f"{land} {kurz}"
    return fehler


_ARTIKEL_ZEILE = re.compile(r"^Artikel\s*[IVXLC\d]+[a-z]?\.?$")


def doc_url(nor: str) -> str:
    art = "Bundesnormen" if nor.startswith("NOR") else "Landesnormen"
    return f"https://ogd.ris.bka.gv.at/Dokumente/{art}/{nor}/{nor}.xml"


def leer_zu_text(s: str) -> str:
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()


def zeilen_von(el: ET.Element) -> list[str]:
    """Die Zeilen einer Überschrift: `<br />` trennt sie (im Landesrecht stehen so „§ 1“ und „Errichtung“ in einer Überschrift)."""
    teile: list[str] = []

    def gehen(x: ET.Element) -> None:
        teile.append("\n" if x.tag == NS + "br" else x.text or "")
        for kind in x:
            gehen(kind)
            teile.append(kind.tail or "")

    gehen(el)
    return [z for z in (leer_zu_text(t) for t in "".join(teile).split("\n")) if z]


def text_aus_xml(raw: bytes) -> tuple[str, list[list[str]]]:
    """Überschrift des Paragraphen und Gliederungsüberschriften aus dem Xml eines RIS-Dokuments.

    Nach der Zeile „Text“ (`<ueberschrift typ="titel">`) und vor der nächsten `typ="titel"`-Überschrift (Anmerkung,
    Datum, …) stehen die Gliederungsüberschriften (`g1`, `g2`, … sowie `art` für „Artikel 15“) und die Überschrift
    des Paragraphen (`para`). Eine Überschrift gibt es nicht überall (viele Paragraphen des ABGB haben keine);
    mehrere `para`-Überschriften (etwa Hinweise „(Anm.: …)“) werden mit „ | “ verbunden."""
    wurzel = ET.fromstring(raw)
    drin = False
    gliederung: list[list[str]] = []
    para: list[str] = []
    for el in wurzel.iter(NS + "ueberschrift"):
        zs = zeilen_von(el)
        t = " ".join(zs)
        typ = el.get("typ") or ""
        if typ == "titel":
            drin = t == "Text"
            continue
        if not drin or not t:
            continue
        if typ == "para":
            para.append(t)
        elif len(zs) > 1 and _ist_einheit(zs[0]):   # „1. Abschnitt<br />Allgemeines“: Bezeichnung und Titel wie im Bundesrecht
            gliederung += [[typ, zs[0]], [typ, " ".join(zs[1:])]]
        else:
            gliederung.append([typ, t])
    return " | ".join(para), gliederung


def _ist_einheit(text: str) -> bool:
    """Trägt die Zeile ein Gliederungswort („Teil“, „Abschnitt“, …)?"""
    import gesetze_seite   # (gesetze_seite importiert dieses Modul)
    return gesetze_seite.rang_von(text) is not None


FUSSNOTE = re.compile(r"\s*\*+\)")   # Vorarlberg: „§ 3*) Grundsätze“, das Zeichen verweist auf eine Fußnote
# „(entfallen …)“ und „(entfällt)“ sind keine Gliederung, sondern der Vermerk zur Bestimmung selbst
ENTFALLEN = re.compile(r"^\((?:entfallen|entfällt)", re.I)


def _roemisch(n: int) -> str:
    aus = ""
    for w, z in ((100, "C"), (90, "XC"), (50, "L"), (40, "XL"), (10, "X"), (9, "IX"), (5, "V"), (4, "IV"), (1, "I")):
        while n >= w:
            aus, n = aus + z, n - w
    return aus


def ohne_bezeichnung(ueberschrift: str, nr: str) -> str:
    """Landesrecht wiederholt die Bezeichnung in der Überschrift („§ 1 Errichtung“, „Kostenbeitrag | § 45a“); die Tabelle führt sie in
    eigener Spalte. Jeder mit „ | “ verbundene Teil verliert sie am Anfang, ein dann leerer Teil entfällt, ebenso die Fußnotenzeichen „*)“.
    „§ 10 - § 12“ bleibt stehen (es ist ein Bereich, nicht die eigene Bezeichnung mit Überschrift). Bei „Art. 2“ gilt auch „Artikel II“."""
    ueberschrift = leer_zu_text(FUSSNOTE.sub("", ueberschrift))
    if not nr:
        return ueberschrift
    muster = re.escape(nr).replace("§\\ ", "§ ?")
    if nr.startswith("Art. "):
        muster = r"(?:Art\.?|Artikel) ?" + re.escape(nr[5:])
        if nr[5:].isdigit():
            muster = rf"(?:{muster}|(?:Art\.?|Artikel) ?{_roemisch(int(nr[5:]))})"
        if p := re.search(r" § ?(\w+)$", nr):   # „Art. 1 § 2“: die Überschrift nennt nur den Paragraphen
            muster = rf"(?:{muster}|§ ?{p.group(1)})"
    muster = re.sub(r"(\d)([a-z])(?![a-z])", r"\1 ?\2", muster)   # „§ 3 a“ für „§ 3a“
    teile = []
    for t in ueberschrift.split(" | "):
        m = re.match(muster + r"(?![\w(])\.?", t)
        if m and not re.match(r"\s*[–-]\s*(?:§|Art)", t[m.end():]):
            t = t[m.end():].lstrip(" .:|–-")
        if t:
            teile.append(t)
    return " | ".join(teile)


def _entsperren(t: str) -> str:
    """Gesperrt gesetzte Wörter zusammenziehen („2. A b s c h n i t t“ → „2. Abschnitt“)."""
    return re.sub(r"\b(?:[A-Za-z] ){3,}[A-Za-z]\b", lambda m: m.group(0).replace(" ", ""), t)


def land_zeile(x: dict, nr: str) -> tuple[str, list[list[str]]]:
    """Überschrift und Gliederung einer Landesbestimmung aus dem Zwischenspeicher (`{"u", "g"}` von `text_aus_xml`).

    Im Landesrecht steht oft alles als `typ="art"`: Gliederung („I. Abschnitt“, „Allgemeines“) und die Überschrift („§ 1 Geltungsbereich“).
    Die Zeile mit der eigenen Bezeichnung ist die Überschrift, was vor ihr steht, Gliederung: eine Zeile mit Gliederungswort eine Einheit,
    die folgende ohne ihr Titel; alles andere ist die Überschrift. Anlagen behalten ihre Zeilen (sie sind Inhalt der Anlage)."""
    anlage = nr.startswith("Anl")
    ueberschrift: list[str] = []
    g: list[list[str]] = []
    nach_bezeichnung = titel_erwartet = False
    for typ, text in x["g"]:
        t = ohne_bezeichnung(text, nr)
        eigene = t != leer_zu_text(FUSSNOTE.sub("", text))
        t = _entsperren(t)
        if ENTFALLEN.match(t):
            ueberschrift.append(t)
        elif not t:
            nach_bezeichnung, titel_erwartet = True, False
        elif t.startswith("(Anm") or anlage:
            g.append([typ, t])
        elif eigene:
            ueberschrift.append(t)
            nach_bezeichnung, titel_erwartet = True, False
        elif typ != "art":
            g.append([typ, t])
            titel_erwartet = _ist_einheit(t)
        elif _ARTIKEL_ZEILE.match(t) or t.startswith("(LGBl"):
            g.append([typ, t])   # „Artikel II“ beginnt die Artikel eines Änderungsgesetzes, „(LGBl …)“ ist ein Vermerk dazu
        elif not nach_bezeichnung and (_ist_einheit(t) or re.match(r"[A-H]\.\s", t)):
            g.append(["g1" if _ist_einheit(t) else "gpunkt", t])   # „A. Landtag“: eigener Gliederungspunkt
            titel_erwartet = True
        elif not nach_bezeichnung and titel_erwartet:
            g.append(["g2", t])
            titel_erwartet = False
        else:
            ueberschrift.append(t)
    u = ohne_bezeichnung(x["u"], nr)
    if u:
        ueberschrift.append(u)
    return " | ".join(dict.fromkeys(ueberschrift)), g


def liste_holen(gesetzesnummer: str, datum: str, land: str | None = None) -> list[dict]:
    """Alle geltenden Dokumente eines Gesetzes: Bezeichnung, Dokumentnummer, Dokumenttyp, Kurztitel."""
    docs = ris.geltende_bestimmungen(gesetzesnummer, datum, land)
    aus = []
    for d in docs:
        allg, k = ris.meta(d)
        aus.append({"nr": ris.bezeichnung(d), "nor": d["Data"]["Metadaten"]["Technisch"]["ID"],
                    "typ": k.get("Dokumenttyp", ""), "titel": (allg.get("Kurztitel") or "").strip()})
    return aus


def dokument_holen(nor: str, cache: Path) -> dict:
    """Überschrift und Gliederung eines Dokuments, aus dem Zwischenspeicher oder (einmal) aus dem RIS."""
    f = cache / f"{nor}.json"
    vorhanden = f if f.exists() else zwischenspeicher.finde(f"gesetze/{nor}.json")  # auch der des Worktrees
    if vorhanden is not None:
        return json.loads(vorhanden.read_text(encoding="utf-8"))
    ueberschrift, gliederung = text_aus_xml(ris.get(doc_url(nor)))
    ergebnis = {"u": ueberschrift, "g": gliederung}
    f.write_text(json.dumps(ergebnis, ensure_ascii=False, separators=(",", ":")), encoding="utf-8")
    return ergebnis


def von_hand_gesetzt(datei: Path) -> set[tuple[str, str]]:
    """(Dokumentnummer, Text) der Überschriften, die in der bisherigen Datei von Hand auf `g1min` gesetzt sind (siehe `warnungen`).
    Eine neue Abholung überschreibt die Datei und übernimmt diese Markierungen, solange die Überschrift gleich bleibt.
    Die Marken stehen nur in der Datei unter `site/gesetze/` (der Zwischenspeicher hält das RIS-Original); ändert das RIS den Text oder wird
    die Datei gelöscht, ist die Marke weg und `pruefen` warnt wieder."""
    if not datei.exists():
        return set()
    try:
        alt = json.loads(datei.read_text(encoding="utf-8"))["eintraege"]
    except (ValueError, KeyError):
        return set()
    return {(e[1], text) for e in alt for typ, text in e[4] if typ == "g1min"}


def abholen_gesetz(kurz: str, datum: str, cache: Path, aus: Path, land: str | None = None) -> None:
    if land is None:
        nummer, titel = gesetze_dict()[kurz]
        schluessel = dateiname(kurz)
    else:
        g = next(g for g in land_liste(aus) if g["land"] == land and g["kurz"] == kurz)
        nummer, titel = g["gesetzesnummer"], g["titel"]
        schluessel = land_seitenname(land, kurz)
    cache.mkdir(parents=True, exist_ok=True)
    lf = cache / f"{schluessel}-liste-{datum}.json"
    if lf.exists():
        liste = json.loads(lf.read_text(encoding="utf-8"))
    else:
        liste = liste_holen(nummer, datum, land)
        if not liste:
            raise ValueError(f"{land or 'Bund'} {kurz}: das RIS nennt keine geltende Bestimmung für {nummer} am {datum}")
        lf.write_text(json.dumps(liste, ensure_ascii=False), encoding="utf-8")
        time.sleep(1.0)   # die Suche und die Dokumente liegen auf zwei Hosts; die Pause der HTTP-Schicht gilt je Host
    fehlend = [d for d in liste if not (cache / f"{d['nor']}.json").exists()
               and zwischenspeicher.finde(f"gesetze/{d['nor']}.json") is None]
    print(f"{kurz}: {len(liste)} Dokumente, {len(fehlend)} noch zu holen", flush=True)
    for i, d in enumerate(liste):
        dokument_holen(d["nor"], cache)
        if (i + 1) % 100 == 0:
            print(f"  {kurz}: {i + 1}/{len(liste)}", flush=True)
    schreiben(kurz, liste, [dokument_holen(d["nor"], cache) for d in liste], aus, land, nummer, titel, datum)


def schreiben(kurz: str, liste: list[dict], texte: list[dict], aus: Path, land: str | None, nummer: str, titel: str, datum: str) -> None:
    """Die Datei eines Gesetzes aus der Liste der Dokumente und ihren Texten (`{"u", "g"}`, Zwischenspeicher)."""
    ziel = datei_pfad(kurz, aus, land)
    zwischen = von_hand_gesetzt(ziel)
    zeilen = []
    for d, x in zip(liste, texte):
        u, g = (x["u"], x["g"]) if land is None else land_zeile(x, d["nr"])
        g = [["g1min" if (d["nor"], text) in zwischen else t, text] for t, text in g]
        zeilen.append(json.dumps([d["nr"], d["nor"], d["typ"], u, g], ensure_ascii=False,
                                 separators=(",", ":")))
    kopf = {"kurz": kurz, "gesetzesnummer": nummer, "titel": titel, "stand": datum, "quelle": QUELLE if land is None else QUELLE_LAND,
            "anzahl": len(liste)}
    if land is not None:
        kopf = {"land": land, **kopf}
    text = json.dumps(kopf, ensure_ascii=False)[:-1] + ',"eintraege":[\n' + ",\n".join(zeilen) + "\n]}\n"
    ziel.parent.mkdir(parents=True, exist_ok=True)
    ziel.write_text(text, encoding="utf-8")
    print(f"{kurz}: site/gesetze/{ziel.relative_to(aus)} geschrieben ({len(text)} Byte)", flush=True)


def neu_schreiben(kurz: str, cache: Path, aus: Path, land: str) -> None:
    """Schreibt die Datei eines Landesgesetzes ohne Abruf neu aus dem Zwischenspeicher (nach einer Änderung an `land_zeile`): Liste, Stand,
    Kopf und die von Hand gesetzten `g1min` bleiben. Fehlt ein Dokument im Zwischenspeicher, ist das ein Fehler."""
    d = laden(kurz, aus, land)
    texte = []
    for e in d["eintraege"]:
        f = cache / f"{e['nor']}.json"
        f = f if f.exists() else zwischenspeicher.finde(f"gesetze/{e['nor']}.json")
        if f is None:
            raise ValueError(f"{land} {kurz}: {e['nor']} fehlt im Zwischenspeicher")
        texte.append(json.loads(f.read_text(encoding="utf-8")))
    schreiben(kurz, d["eintraege"], texte, aus, land, d["gesetzesnummer"], d["titel"], d["stand"])


# --- Lesen und Prüfen (offline, auch von site/build.py genutzt) ---------------------------------------


def laden(kurz: str, verzeichnis: Path = AUSGABE, land: str | None = None) -> dict:
    """Liest die Datei eines Gesetzes (`datei_pfad`); jeder Eintrag wird ein Wörterbuch (`nr`, `nor`, `typ`, `u`, `g`)."""
    d = json.loads(datei_pfad(kurz, verzeichnis, land).read_text(encoding="utf-8"))
    d["eintraege"] = [dict(zip(("nr", "nor", "typ", "u", "g"), e)) for e in d["eintraege"]]
    return d


@functools.lru_cache(maxsize=8)
def _json_aus_bytes(roh: bytes):
    """JSON aus dem Inhalt einer Datei, die letzten Inhalte bleiben im Speicher (`site/umfang.json` ist fast 3 MB und wird, wie die
    Listen der Gesetze, für jedes Gesetz in `pruefe` gebraucht). Zwischengespeichert nach Inhalt, nicht nach Zeitstempel: ändert sich die Datei, wird neu gelesen.
    Der Aufrufer ändert das Ergebnis nicht."""
    return json.loads(roh.decode("utf-8"))


@functools.lru_cache(maxsize=2)
def _umfang_zahlen(roh: bytes) -> dict[tuple[str, str], int]:
    """(Kreis, Gesetzesnummer) → Zahl der Dokumente nach `site/umfang.json`."""
    return {(g["kreis"], g["gesetzesnummer"]): g["dokumente"] for g in _json_aus_bytes(roh)["gesetze"]}


def pruefe(kurz: str, verzeichnis: Path = AUSGABE, umfang: Path | None = ROOT / "site" / "umfang.json",
           land: str | None = None) -> list[str]:
    """Fehlerliste der Datei eines Gesetzes (leer = in Ordnung)."""
    fehler: list[str] = []
    datei = datei_pfad(kurz, verzeichnis, land)
    if not datei.exists():
        return [f"{datei.name}: fehlt"]
    try:
        d = laden(kurz, verzeichnis, land)
    except (ValueError, TypeError, KeyError) as e:
        return [f"{datei.name}: nicht lesbar ({e})"]
    if land is None:
        nummer, _ = gesetze_dict().get(kurz, (None, None))
    else:
        nummer = next((g["gesetzesnummer"] for g in land_liste(verzeichnis) if g["land"] == land and g["kurz"] == kurz), None)
    if d.get("kurz") != kurz or d.get("gesetzesnummer") != nummer or d.get("land") != land:
        fehler.append(f"{kurz}: Kopf (land, kurz, gesetzesnummer) passt nicht")
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}", str(d.get("stand", ""))):
        fehler.append(f"{kurz}: stand fehlt oder ist kein Datum")
    es = d["eintraege"]
    if d.get("anzahl") != len(es):
        fehler.append(f"{kurz}: anzahl {d.get('anzahl')} ≠ {len(es)} Einträge")
    nors = [e["nor"] for e in es]
    if len(set(nors)) != len(nors):
        fehler.append(f"{kurz}: Dokumentnummern nicht eindeutig")
    for e in es:
        if not re.fullmatch(("NOR" if land is None else LAENDER[land]) + r"\d{8}", str(e["nor"])):
            fehler.append(f"{kurz}: ungültige Dokumentnummer {e['nor']!r}")
        if not isinstance(e["g"], list) or any(not (isinstance(g, list) and len(g) == 2) for g in e["g"]):
            fehler.append(f"{kurz} {e['nor']}: Gliederung ist keine Liste von Paaren")
        if not e["nr"]:
            fehler.append(f"{kurz} {e['nor']}: Bezeichnung (§ oder Artikel) fehlt")
    if umfang is not None and umfang.exists():
        soll = _umfang_zahlen(umfang.read_bytes()).get((land or "Bund", nummer))
        # Die Zählung der Karte (site/umfang.json) und die Liste können an verschiedenen Tagen geholt sein;
        # eine kleine Abweichung ist erlaubt, eine große (mehr als 2 %) nicht.
        if soll is not None and abs(soll - len(es)) > max(3, soll // 50):
            fehler.append(f"{kurz}: {len(es)} Einträge, aber site/umfang.json zählt {soll}")
    return fehler


def fehlende_titeltexte(kurz: str, verzeichnis: Path, land: str, cache: Path = CACHE) -> list[tuple[str, str]]:
    """Titeltexte des Zwischenspeichers, die in der Datei eines Landesgesetzes fehlen oder in einer Zeile stehen, die die Gliederung
    nicht liest (Typ `art` außer „Artikel II“): (Bezeichnung, Text). Vermerke „(Anm …)“ und „(LGBl …)“ und die Anlagen zählen nicht.
    Ohne Zwischenspeicher (etwa in der CI) wird nichts gemeldet."""
    import gesetze_seite   # (gesetze_seite importiert dieses Modul)
    fehlt: list[tuple[str, str]] = []
    for e in laden(kurz, verzeichnis, land)["eintraege"]:
        f = cache / f"{e['nor']}.json"
        f = f if f.exists() else zwischenspeicher.finde(f"gesetze/{e['nor']}.json")
        if f is None or e["nr"].startswith("Anl"):
            continue
        x = json.loads(f.read_text(encoding="utf-8"))
        hat = " | ".join([e["u"], *(t for typ, t in e["g"] if typ != "art" or gesetze_seite.ARTIKEL.match(t))])
        for text in [x["u"], *(t for _, t in x["g"])]:
            for teil in text.split(" | "):
                t = _entsperren(ohne_bezeichnung(teil, e["nr"]))
                if t and not t.startswith(("(Anm", "(LGBl")) and not _ARTIKEL_ZEILE.match(t) and t not in hat:
                    fehlt.append((e["nr"], t))
    return fehlt


def warnungen(kurz: str, verzeichnis: Path = AUSGABE, land: str | None = None) -> list[str]:
    """Hinweise (keine Fehler) zur Gliederung eines Gesetzes. Eine Überschrift ohne Gliederungswort („Teil“, „Titel“, …), die mitten in einer
    offenen Einheit steht und trotzdem eine Einheit auf der obersten Ebene beginnt, ist meist ein Zwischentitel, den das RIS als `g1`
    führt (UGB § 115 „Geschäftsführung durch mehrere Gesellschafter;“ im Zweiten Titel): Die Zahlen der Einheiten darüber werden dann zu
    klein. Abhilfe: in der Datei den Typ auf `g1min` setzen (Gliederungspunkt unterhalb der offenen Einheit), nachdem die Stelle im RIS
    angesehen wurde (höchstens 1 Abruf je Sekunde)."""
    import gesetze_seite   # (gesetze_seite importiert dieses Modul)
    aus: list[str] = []
    if land is not None:
        fehlt = fehlende_titeltexte(kurz, verzeichnis, land)
        if fehlt:
            beispiele = "; ".join(f"{nr}: „{text[:50]}“" for nr, text in fehlt[:3])
            aus.append(f"{kurz}: {len(fehlt)} Titeltext(e) des Zwischenspeichers fehlen in der Datei (`neu-schreiben`?), zum Beispiel {beispiele}")
    wurzel = gesetze_seite.gliederung_bauen(laden(kurz, verzeichnis, land)["eintraege"])
    if not wurzel.verrutscht:
        return aus
    beispiele = "; ".join(f"{nr}: „{text[:50]}“" for nr, text in wurzel.verrutscht[:3])
    return aus + [f"{kurz}: {len(wurzel.verrutscht)} Überschrift(en) ohne Gliederungswort in einer offenen Einheit stehen auf der obersten Ebene "
            f"(Typ `g1min` setzen, wenn es ein Zwischentitel ist), zum Beispiel {beispiele}"]


def land_gesetze_der_tabellen(root: Path = ROOT) -> list[dict]:
    """Die Landesgesetze der Sachgebietstabellen (Zeilen von `alle_gesetze`, ohne die in Gruppen zusammengefassten)."""
    import gesetze_seite
    import gesetzesgruppen
    import stand_daten
    stand = stand_daten.laden(root)
    umfang = json.loads((root / "site" / "umfang.json").read_text(encoding="utf-8"))
    zeilen, _ = gesetze_seite.alle_gesetze(stand, umfang, {})
    gruppiert = gesetzesgruppen.uebersicht(root)[1]
    return [z for z in zeilen if z["kreis"] != "Bund" and (z["kreis"], z["nr"]) not in gruppiert]


def hinweise_ohne_seite(zeilen: list[dict], liste: list[dict]) -> list[str]:
    """Hinweise (kein Fehler) zu Landesgesetzen der Tabellen, die noch keine Seite haben: Sie stehen ohne Link in der Tabelle, bis
    sie mit dem genannten Befehl nachgeholt sind. `zeilen` wie `land_gesetze_der_tabellen`, `liste` wie `land_liste`."""
    hat = {(g["land"], g["gesetzesnummer"]) for g in liste}
    fehlt = sorted((z["kreis"], z["kurz"]) for z in zeilen if (z["kreis"], z["nr"]) not in hat)
    return [f"{land}: {kurz} hat noch keine Seite; nachholen mit `python3 tools/gesetze_gliederung.py liste-land --land {land} && "
            f"python3 tools/gesetze_gliederung.py abholen --land {land} --fehlende`" for land, kurz in fehlt]


def liste_land_schreiben(aus: Path = AUSGABE, root: Path = ROOT, land: str | None = None) -> list[dict]:
    """Schreibt `land/liste.json`: je Landesgesetz der Sachgebietstabellen (aus `stand/` und `site/umfang.json`, ohne die in Gruppen
    zusammengefassten) ein Eintrag. Vorhandene Einträge behalten ihr Kürzel (Seitennamen bleiben stabil). Mit `land` kommen nur die Gesetze
    dieses Landes dazu, die Einträge der anderen Länder bleiben, wie sie sind."""
    zeilen = land_gesetze_der_tabellen(root)
    f = aus / "land" / "liste.json"
    bisher = json.loads(f.read_text(encoding="utf-8"))["gesetze"] if f.exists() else []
    alt = {(g["land"], g["gesetzesnummer"]): g["kurz"] for g in bisher}
    liste = [{"land": z["kreis"], "kurz": alt.get((z["kreis"], z["nr"]), z["kurz"]), "gesetzesnummer": z["nr"], "titel": z["titel"]}
             for z in zeilen if land in (None, "alle", z["kreis"])]
    liste += [g for g in bisher if land not in (None, "alle", g["land"])]
    liste.sort(key=lambda g: (g["land"], seitenname(g["kurz"]), g["gesetzesnummer"]))
    fehler = land_liste_fehler(liste, gesetze_liste(aus / "liste.json"))
    if fehler:
        raise ValueError("; ".join(fehler))
    f.parent.mkdir(parents=True, exist_ok=True)
    f.write_text('{"gesetze":[\n' + ",\n".join(json.dumps(g, ensure_ascii=False) for g in liste) + "\n]}\n", encoding="utf-8")
    return liste


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("befehl", choices=["abholen", "pruefen", "liste-land", "neu-schreiben"])
    ap.add_argument("--gesetz", help="nur dieses Gesetz (Kürzel aus liste.json bzw., mit --land, aus land/liste.json; Standard: alle)")
    ap.add_argument("--land", choices=[*LAENDER, "alle"], help="Landesgesetze eines Bundeslandes (oder aller) statt Bundesgesetze")
    ap.add_argument("--fehlende", action="store_true",
                    help="nur Gesetze ohne Datei in site/gesetze/, die kleinsten zuerst (Größe nach site/umfang.json); so wird ein "
                         "abgebrochener Lauf über alle Gesetze wieder aufgenommen")
    ap.add_argument("--datum", default=date.today().isoformat(), help="Fassung vom (Standard: heute)")
    ap.add_argument("--cache", default=str(CACHE))
    ap.add_argument("--aus", default=str(AUSGABE))
    a = ap.parse_args()
    aus = Path(a.aus)
    if a.befehl == "liste-land":
        print(f"{len(liste_land_schreiben(aus, land=a.land))} Landesgesetze in {aus / 'land' / 'liste.json'}")
        return 0
    # (Land oder None, Kürzel, Gesetzesnummer); beim Prüfen ohne --land Bund und Land
    alle: list[tuple[str | None, str, str]] = []
    if a.land is None:
        alle += [(None, g["kurz"], g["gesetzesnummer"]) for g in gesetze_liste(aus / "liste.json")]
    if a.land is not None or (a.befehl == "pruefen" and not a.gesetz):
        alle += [(g["land"], g["kurz"], g["gesetzesnummer"]) for g in land_liste(aus) if a.land in (None, "alle", g["land"])]
    welche = [x for x in alle if not a.gesetz or x[1] == a.gesetz]
    if not welche:
        ap.error(f"{a.gesetz or a.land} steht nicht in der Liste")
    if a.fehlende:
        groesse = {(g["kreis"], g["gesetzesnummer"]): g["dokumente"]
                   for g in json.loads(UMFANG.read_text(encoding="utf-8"))["gesetze"]}
        welche = sorted((x for x in welche if not datei_pfad(x[1], aus, x[0]).exists()),
                        key=lambda x: (groesse.get((x[0] or "Bund", x[2]), 0), x[1]))
    if a.befehl == "neu-schreiben":
        for land, kurz, _ in welche:
            if land is None:
                ap.error("neu-schreiben gibt es nur mit --land")
            neu_schreiben(kurz, Path(a.cache), aus, land)
        return 0
    if a.befehl == "abholen":
        for land, kurz, _ in welche:
            abholen_gesetz(kurz, a.datum, Path(a.cache), aus, land)
        return 0
    fehler = [f for land, kurz, _ in welche for f in pruefe(kurz, aus, land=land)]
    for land, kurz, _ in welche:
        if not datei_pfad(kurz, aus, land).exists():
            continue
        for w in warnungen(kurz, aus, land):
            print("WARNUNG:", f"{land}: {w}" if land else w, file=sys.stderr)
    for f in fehler:
        print("FEHLER:", f, file=sys.stderr)
    if a.gesetz is None and aus == AUSGABE:
        for h in hinweise_ohne_seite(land_gesetze_der_tabellen(), land_liste(aus)):
            print("HINWEIS:", h, file=sys.stderr)
    if not fehler:
        print(f"OK: {len(welche)} Gesetze")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
