#!/usr/bin/env python3
"""Laden und Speichern des Rechtsstands (`stand/`, früher eine Datei `stand.json`).

Der Stand liegt je Gesetz in einer eigenen Datei, damit parallele Arbeit an verschiedenen Gesetzen beim Merge nicht in
derselben Datei landet (Merge-Treiber `tools/merge_stand.py` je Datei, `.gitattributes`: `stand/*.json merge=stand`):

    stand/kopf.json                      hinweis, stand, geprueft, offen
    stand/<Kurz-ASCII>-<Gesetzesnummer>.json
                                         {"land"?, "gesetzesnummer", "normen", "judikatur", "abdeckung"} eines Gesetzes
    stand/judikatur-allgemein.json       Judikatur, deren `norm` keinem Gesetz eindeutig zuzuordnen ist

Ein Gesetz ist (land, gesetzesnummer): Landesgesetze verschiedener Länder können dieselbe Gesetzesnummer haben. Diese
beiden Felder stehen im Kopf der Datei, der Dateiname ist nur zum Lesen da und bleibt beim Speichern erhalten. Eine neue
Datei bekommt den häufigsten `kurz` ihrer Normen (Umlaute umschrieben, alles außer Buchstaben und Ziffern wird `-`).
`judikatur` kommt zum Gesetz, dessen `kurz` am Anfang von `norm` steht (der längste passende; auch ohne Jahreszahl am
Ende, etwa „VerG“ für „VerG 2002“, und über die Tabelle `JUDIKATUR_ALIAS` für abweichende Schreibweisen der
Rechtsprechung), wenn dieser `kurz` genau ein Gesetz bezeichnet, sonst nach `judikatur-allgemein.json`.

Für die Werkzeuge sieht der Stand aus wie früher die eine Datei (`laden()` gibt das Gesamtobjekt mit `normen`,
`judikatur`, `abdeckung` und den Kopffeldern), und `speichern()` verteilt ein so geändertes Objekt wieder auf die
Dateien (nur geänderte werden geschrieben, leere entfernt). Reihenfolge: Dateien nach Namen, darin die Reihenfolge der
Datei. Ein Pfad, der auf eine einzelne JSON-Datei zeigt (Tests, `ris.py stand --datei`), wird wie früher gelesen und
geschrieben.

    python3 tools/stand_daten.py pruefen                     # Gate: Zuordnung und Format stimmen, kein stand.json mehr
    python3 tools/stand_daten.py ordnen                      # falsch abgelegte Einträge in die Datei ihres Gesetzes
    python3 tools/stand_daten.py nachmergen                  # Merge eines Zweigs von vor der Aufteilung (stand.json):
                                                             # nur dessen Änderungen je Eintrag auf stand/ anwenden
    python3 tools/stand_daten.py zusammen [--aus DATEI]      # Gesamtobjekt als eine Datei ausgeben (Webseite, Vergleich)
    python3 tools/stand_daten.py teilen [--aus stand.json]   # einmalig: stand.json → stand/ (ersetzt stand/ ganz;
                                                             # nicht für alte Zweige, dafür nachmergen)
"""

from __future__ import annotations

import collections
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
VERZEICHNIS = "stand"
KOPF = "kopf.json"
ALT = "stand.json"   # die eine Datei von vor der Aufteilung (alte Zweige, Tests)
ALLGEMEIN = "judikatur-allgemein.json"
LISTEN = ("normen", "judikatur", "abdeckung")
KOPFFELDER_DATEI = ("land", "gesetzesnummer", "indizes")   # Kopf einer Gesetzesdatei
# Rechtsprechung schreibt manche Gesetze anders als der Kurzname im Stand: Anfang von `norm` → `kurz` im Stand
JUDIKATUR_ALIAS = {
    "B-KUVG": "BKUVG",
    "GelVerkG 1996": "GelverkG",
    "ParkometerG Wr 2006": "Parkometergesetz 2006",
    "PsychotherapieG 2024": "PThG 2024",
    "PsychologenG 2013": "PlG 2013",
}


def kopf_zuerst(daten):
    """Bei einer Gesetzesdatei (Objekt mit `gesetzesnummer`) stehen die Kopffelder immer vorn, in fester Reihenfolge
    `land`, `gesetzesnummer`, `indizes`; danach der Rest in seiner Reihenfolge. Sonst (kopf.json, Listen) unverändert.
    Auch der Merge-Treiber (`tools/merge_stand.py`) schreibt so; ein Merge kann `indizes` sonst hinter `abdeckung` setzen."""
    if not (isinstance(daten, dict) and "gesetzesnummer" in daten):
        return daten
    kopf = {k: daten[k] for k in KOPFFELDER_DATEI if k in daten}
    return {**kopf, **{k: v for k, v in daten.items() if k not in kopf}}


def formatieren(daten) -> str:
    """Format aller Stand-Dateien (wie früher stand.json); der Merge-Treiber schreibt genauso."""
    return json.dumps(kopf_zuerst(daten), indent=2, ensure_ascii=False) + "\n"


def _ascii(text: str) -> str:
    for a, b in (("ä", "ae"), ("ö", "oe"), ("ü", "ue"), ("Ä", "Ae"), ("Ö", "Oe"), ("Ü", "Ue"), ("ß", "ss")):
        text = text.replace(a, b)
    return re.sub(r"[^A-Za-z0-9]+", "-", text).strip("-") or "Gesetz"


def _gesetz(x: dict) -> tuple:
    return (x.get("land"), str(x.get("gesetzesnummer") or ""))


# --- Lesen ---------------------------------------------------------------------------------------------------------------

def _zusammensetzen(dateien: list[tuple[str, dict]]) -> dict:
    """Gesamtobjekt aus (Name, Inhalt) der Dateien von stand/ (Reihenfolge nach Namen)."""
    erg: dict = {}
    kopf = next((d for n, d in dateien if n == KOPF), {})
    erg.update(kopf)
    for f in LISTEN:
        erg[f] = []
    for name, d in sorted(dateien):
        if name == KOPF:
            continue
        for f in LISTEN:
            erg[f].extend(d.get(f, []))
    return erg


def _verzeichnis(pfad: Path | str | None) -> tuple[Path, bool]:
    """(Pfad, ist_einzeldatei): ein Repo-Wurzelverzeichnis (stand/ darin), ein stand/-Verzeichnis oder eine Einzeldatei."""
    p = Path(pfad) if pfad is not None else ROOT
    if p.is_file() or p.suffix == ".json":
        return p, True
    if (p / VERZEICHNIS).is_dir() or not (p / "stand.json").exists():
        return (p / VERZEICHNIS if p.name != VERZEICHNIS else p), False
    return p / "stand.json", True   # Wurzel ohne stand/, aber mit altem stand.json (Tests, alte Kopien)


def dateien(pfad: Path | str | None = None) -> list[Path]:
    """Die JSON-Dateien des Stands (für Werkzeuge, die den Text durchsuchen)."""
    p, einzeln = _verzeichnis(pfad)
    return [p] if einzeln else sorted(p.glob("*.json"))


def laden(pfad: Path | str | None = None) -> dict:
    """Der ganze Stand als ein Objekt (wie früher stand.json)."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln:
        return json.loads(p.read_text(encoding="utf-8"))
    if not p.is_dir():
        raise FileNotFoundError(f"kein Stand in {p}")
    return _zusammensetzen([(f.name, json.loads(f.read_text(encoding="utf-8"))) for f in p.glob("*.json")])


def text(pfad: Path | str | None = None) -> str:
    """Rohtext aller Stand-Dateien hintereinander (für Suchen nach Dokumentnummern)."""
    return "".join(f.read_text(encoding="utf-8") for f in dateien(pfad))


def laden_rev(rev: str, wurzel: Path | str | None = None) -> dict:
    """Der Stand einer git-Revision; liest auch das alte stand.json (Revisionen vor der Aufteilung)."""
    cwd = Path(wurzel) if wurzel is not None else ROOT

    def git(*a: str, eingabe: str | None = None) -> str:
        return subprocess.run(["git", *a], cwd=cwd, capture_output=True, text=True, check=True, input=eingabe).stdout

    namen = [z for z in git("ls-tree", "--name-only", f"{rev}:{VERZEICHNIS}").splitlines() if z.endswith(".json")] \
        if subprocess.run(["git", "cat-file", "-e", f"{rev}:{VERZEICHNIS}"], cwd=cwd, capture_output=True).returncode == 0 else []
    if not namen:
        return json.loads(git("show", f"{rev}:stand.json"))
    # alle Dateien in einem Aufruf (git cat-file --batch); Inhalte als Bytes, weil die Größenangabe Bytes zählt
    r = subprocess.run(["git", "cat-file", "--batch"], cwd=cwd, capture_output=True, check=True,
                       input="".join(f"{rev}:{VERZEICHNIS}/{n}\n" for n in namen).encode())
    roh, pos, teile = r.stdout, 0, []
    for n in namen:
        kopf_ende = roh.find(b"\n", pos)
        zeile = roh[pos:kopf_ende].decode("utf-8", "replace") if kopf_ende >= 0 else "(Ausgabe zu Ende)"
        felder = zeile.split()
        if kopf_ende < 0 or len(felder) != 3 or felder[1] != "blob":     # z. B. „<rev>:<Pfad> missing“ (git endet dann mit 0)
            raise RuntimeError(f"git cat-file --batch: {rev}:{VERZEICHNIS}/{n} ist keine Datei der Revision: {zeile}")
        groesse = int(felder[2])
        teile.append((n, json.loads(roh[kopf_ende + 1:kopf_ende + 1 + groesse].decode("utf-8"))))
        pos = kopf_ende + 1 + groesse + 1
    return _zusammensetzen(teile)


# --- Verteilen und Speichern ---------------------------------------------------------------------------------------------

def _judikatur_ziele(normen: list[dict]) -> dict[str, tuple | None]:
    """Kurzname (und Kurzname ohne Jahreszahl am Ende) → Gesetz, None bei Mehrdeutigkeit."""
    ziele: dict[str, set] = collections.defaultdict(set)
    for n in normen:
        k = n.get("kurz")
        if not k:
            continue
        ziele[k].add(_gesetz(n))
    ohne_jahr: dict[str, set] = collections.defaultdict(set)
    for k, g in ziele.items():
        kurz = re.sub(r"\s+\d{4}$", "", k)
        if kurz != k:
            ohne_jahr[kurz] |= g
    for k, g in ohne_jahr.items():
        if k not in ziele:
            ziele[k] = g
    for alias, kurz in JUDIKATUR_ALIAS.items():
        if kurz in ziele and alias not in ziele:
            ziele[alias] = ziele[kurz]
    return {k: (next(iter(g)) if len(g) == 1 else None) for k, g in ziele.items()}


def judikatur_gesetz(norm: str, ziele: dict[str, tuple | None]) -> tuple | None:
    """Gesetz eines judikatur-Eintrags über den längsten Kurznamen am Anfang von `norm`; None, wenn keiner oder mehrdeutig.
    Statt alle Kurznamen zu prüfen, werden die Anfänge von `norm` von lang nach kurz nachgeschlagen (je Eintrag höchstens
    `len(norm) + 1` Zugriffe auf das Wörterbuch)."""
    for n in range(len(norm), -1, -1):
        k = norm[:n]
        if k in ziele and (n == len(norm) or not norm[n].isalnum()):
            return ziele[k]
    return None


def verteilen(daten: dict, vorhandene_namen: dict[tuple, str] | None = None,
              ziele: dict[str, tuple | None] | None = None,
              koepfe: dict[tuple, dict] | None = None) -> dict[str, dict]:
    """Gesamtobjekt → {Dateiname: Inhalt}. `vorhandene_namen` (Gesetz → Dateiname) hält bestehende Namen fest; `ziele`
    (Kurzname → Gesetz) ersetzt die Zuordnung der Judikatur aus den eigenen Normen (nachmergen: dieselbe für alle Seiten);
    `koepfe` (Gesetz → zusätzliche Kopffelder wie `indizes`) bewahrt gesetzweite Metadaten im Dateikopf."""
    namen = dict(vorhandene_namen or {})
    extra_koepfe = dict(koepfe or {})
    gesetze: dict[tuple, dict] = {}
    kurz_zaehler: dict[tuple, collections.Counter] = collections.defaultdict(collections.Counter)

    def fach(g: tuple) -> dict:
        if g not in gesetze:
            kopf = {"land": g[0]} if g[0] else {}
            kopf["gesetzesnummer"] = g[1]
            if g in extra_koepfe and "indizes" in extra_koepfe[g]:
                kopf["indizes"] = extra_koepfe[g]["indizes"]
            gesetze[g] = {**kopf, "normen": [], "judikatur": [], "abdeckung": []}
        return gesetze[g]

    for n in daten.get("normen", []):
        g = _gesetz(n)
        fach(g)["normen"].append(n)
        if n.get("kurz"):
            kurz_zaehler[g][n["kurz"]] += 1
    for a in daten.get("abdeckung", []):
        g = _gesetz(a)
        fach(g)["abdeckung"].append(a)
        if a.get("kurz") and not kurz_zaehler[g]:
            kurz_zaehler[g][a["kurz"]] += 1
    if ziele is None:
        ziele = _judikatur_ziele(daten.get("normen", []))
    allgemein = []
    gesetz_je_norm: dict[str, tuple | None] = {}   # viele Einträge haben dieselbe Norm
    for j in daten.get("judikatur", []):
        norm = j.get("norm", "")
        if norm not in gesetz_je_norm:
            gesetz_je_norm[norm] = judikatur_gesetz(norm, ziele)
        g = gesetz_je_norm[norm]
        if g is None or g not in gesetze:
            allgemein.append(j)
        else:
            gesetze[g]["judikatur"].append(j)

    erg: dict[str, dict] = {KOPF: {k: v for k, v in daten.items() if k not in LISTEN}}
    vergeben = {n for g, n in namen.items() if g in gesetze}   # bestehende Namen zuerst, neue weichen aus
    for g in sorted(gesetze, key=lambda g: (g[0] or "", g[1])):
        name = namen.get(g)
        if name is None:
            kurz = max(sorted(kurz_zaehler[g]), key=lambda k: kurz_zaehler[g][k]) if kurz_zaehler[g] else "Gesetz"
            name = f"{_ascii(kurz)}-{g[1]}.json"
            if name in vergeben or name in (KOPF, ALLGEMEIN):
                name = f"{_ascii(kurz)}-{_ascii(g[0] or 'Bund')}-{g[1]}.json"
            if name in vergeben:
                raise ValueError(f"Dateiname {name} doppelt vergeben ({g})")
            vergeben.add(name)
        inhalt = gesetze[g]
        erg[name] = {k: v for k, v in inhalt.items() if k in KOPFFELDER_DATEI or v}
    if allgemein:
        erg[ALLGEMEIN] = {"judikatur": allgemein}
    return erg


def _vorhandene_meta(verz: Path) -> tuple[dict[tuple, str], dict[tuple, dict]]:
    namen: dict[tuple, str] = {}
    koepfe: dict[tuple, dict] = {}
    for f in verz.glob("*.json"):
        if f.name in (KOPF, ALLGEMEIN):
            continue
        try:
            d = json.loads(f.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(d, dict) and d.get("gesetzesnummer"):
            g = _gesetz(d)
            namen[g] = f.name
            if "indizes" in d:
                koepfe[g] = {"indizes": d["indizes"]}
    return namen, koepfe


def _vorhandene_namen(verz: Path) -> dict[tuple, str]:
    return _vorhandene_meta(verz)[0]


def indizes(pfad: Path | str | None = None) -> dict[tuple, list[str] | None]:
    """RIS-Indizes je Gesetz `(land, gesetzesnummer)` aus `stand/`; `None`, wenn das Feld fehlt, `[]` für „ohne Index“."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln or not p.is_dir():
        return {}
    erg: dict[tuple, list[str] | None] = {}
    for f in sorted(p.glob("*.json")):
        if f.name in (KOPF, ALLGEMEIN):
            continue
        d = json.loads(f.read_text(encoding="utf-8"))
        if isinstance(d, dict) and d.get("gesetzesnummer"):
            erg[_gesetz(d)] = d.get("indizes")
    return erg


def setze_indizes(updates: dict[tuple, list[str]], pfad: Path | str | None = None) -> list[str]:
    """Schreibt `indizes` für die angegebenen Gesetze `(land, gesetzesnummer)` in den Kopf ihrer Datei in `stand/`."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln:
        raise ValueError("setze_indizes braucht das Verzeichnis stand/, keine Einzeldatei")
    geaendert: list[str] = []
    for f in sorted(p.glob("*.json")):
        if f.name in (KOPF, ALLGEMEIN):
            continue
        d = json.loads(f.read_text(encoding="utf-8"))
        if not (isinstance(d, dict) and d.get("gesetzesnummer")):
            continue
        g = _gesetz(d)
        if g not in updates:
            continue
        neu = formatieren({**d, "indizes": list(updates[g])})   # `formatieren` setzt den Kopf in die feste Reihenfolge
        if f.read_text(encoding="utf-8") != neu:
            f.write_text(neu, encoding="utf-8")
            geaendert.append(f.name)
    return geaendert


def speichern(daten: dict, pfad: Path | str | None = None,
              koepfe: dict[tuple, dict] | None = None) -> list[str]:
    """Verteilt das Gesamtobjekt auf die Dateien; schreibt nur geänderte, entfernt Dateien ohne Inhalt.
    Gibt die geschriebenen und entfernten Dateinamen zurück. Nicht atomar: Die Dateien werden nacheinander geschrieben;
    bricht ein Lauf mitten drin ab, `git diff stand/` ansehen (`pruefen` findet nur falsch abgelegte Einträge)."""
    p, einzeln = _verzeichnis(pfad)
    if einzeln:
        neu = formatieren(daten)
        if not p.exists() or p.read_text(encoding="utf-8") != neu:
            p.write_text(neu, encoding="utf-8")
            return [p.name]
        return []
    p.mkdir(parents=True, exist_ok=True)
    namen, vorh_koepfe = _vorhandene_meta(p)
    if koepfe:
        vorh_koepfe.update(koepfe)
    soll = verteilen(daten, namen, koepfe=vorh_koepfe)
    geaendert = []
    for name, inhalt in soll.items():
        f = p / name
        neu = formatieren(inhalt)
        if not f.exists() or f.read_text(encoding="utf-8") != neu:
            f.write_text(neu, encoding="utf-8")
            geaendert.append(name)
    for f in p.glob("*.json"):
        if f.name not in soll:
            f.unlink()
            geaendert.append(f.name)
    return geaendert


# --- Merge eines Zweigs von vor der Aufteilung ---------------------------------------------------------------------------

def _namen_rev(rev: str, w: Path) -> dict[tuple, str]:
    """Gesetz → Dateiname in stand/ einer Revision (aus dem Kopf jeder Datei)."""
    r = subprocess.run(["git", "ls-tree", "--name-only", f"{rev}:{VERZEICHNIS}"], cwd=w, capture_output=True, text=True)
    kandidaten = [n for n in (r.stdout.split() if r.returncode == 0 else []) if n.endswith(".json") and n not in (KOPF, ALLGEMEIN)]
    namen: dict[tuple, str] = {}
    if not kandidaten:
        return namen
    # alle Dateien in einem Aufruf (git cat-file --batch statt ein `git show` je Datei); Inhalte als Bytes, weil die Größenangabe Bytes zählt
    roh = subprocess.run(["git", "cat-file", "--batch"], cwd=w, capture_output=True, check=True,
                         input="".join(f"{rev}:{VERZEICHNIS}/{n}\n" for n in kandidaten).encode()).stdout
    pos = 0
    for n in kandidaten:
        kopf_ende = roh.find(b"\n", pos)
        zeile = roh[pos:kopf_ende].decode("utf-8", "replace") if kopf_ende >= 0 else "(Ausgabe zu Ende)"
        felder = zeile.split()
        if kopf_ende < 0 or len(felder) != 3 or felder[1] != "blob":     # z. B. „<rev>:<Pfad> missing“ (git endet dann mit 0)
            raise RuntimeError(f"git cat-file --batch: {rev}:{VERZEICHNIS}/{n} ist keine Datei der Revision: {zeile}")
        groesse = int(felder[2])
        d = json.loads(roh[kopf_ende + 1:kopf_ende + 1 + groesse].decode("utf-8"))
        pos = kopf_ende + 1 + groesse + 1
        if isinstance(d, dict) and d.get("gesetzesnummer"):
            namen[_gesetz(d)] = n
    return namen


def _voll(name: str, d: dict | None, kopf_von: dict) -> dict:
    """Inhalt einer Datei mit allen Listen (auch leeren), damit der Merge Zugänge und Abgänge je Eintrag sieht; eine
    fehlende Datei ist ein leeres Gesetz mit dem Kopf der anderen Seite."""
    if name == KOPF:
        return dict(d or {})
    kopf = {k: kopf_von[k] for k in KOPFFELDER_DATEI if k in kopf_von}
    erg = {**kopf, **(d or {})}
    for f in (("judikatur",) if name == ALLGEMEIN else LISTEN):
        erg.setdefault(f, [])
    return erg


def nachmergen(basis_rev: str, zweig_rev: str, wurzel: Path | str | None = None,
               eigen_rev: str = "HEAD") -> list[tuple[str, list]]:
    """Wendet die Änderungen eines Zweigs (Basis → Zweig, beide auch als altes stand.json) je Eintrag auf das stand/ der
    eigenen Seite an (aus git, nicht aus dem Arbeitsverzeichnis: git kann stand.json als umbenannt in eine Datei von
    stand/ ansehen und dort Konfliktmarker hinterlassen), mit der Logik des Merge-Treibers (`tools/merge_stand.py`), je Datei. Alle drei Fassungen werden gleich
    aufgeteilt (Dateinamen von stand/, Zuordnung der Judikatur aus den Normen aller drei). Ohne Konflikt: stand/ neu
    geschrieben (Einträge in der Datei ihres Gesetzes), Rückgabe []. Mit Konflikt: die Dateien mit Konflikt enthalten
    Marker, die anderen das Ergebnis; Rückgabe [(Datei, Konflikte)]."""
    import merge_stand
    w = Path(wurzel) if wurzel is not None else ROOT
    verz = w / VERZEICHNIS
    basis, zweig, eigen = laden_rev(basis_rev, w), laden_rev(zweig_rev, w), laden_rev(eigen_rev, w)
    ziele = _judikatur_ziele(eigen.get("normen", []) + zweig.get("normen", []) + basis.get("normen", []))
    namen = {_gesetz(d): n for n, d in verteilen(eigen).items() if n not in (KOPF, ALLGEMEIN)}
    for g, n in _namen_rev(eigen_rev, w).items():
        namen[g] = n
    teile = {}
    for seite, obj in (("eigen", eigen), ("basis", basis), ("zweig", zweig)):
        v = verteilen(obj, namen, ziele)
        namen.update({_gesetz(d): n for n, d in v.items() if n not in (KOPF, ALLGEMEIN)})
        teile[seite] = v
    ergebnis: dict[str, str] = {}
    konflikte = []
    for name in sorted(set().union(*teile.values())):
        kopf_von = next(teile[s][name] for s in ("eigen", "zweig", "basis") if name in teile[s])
        b, o, z = (formatieren(_voll(name, teile[s].get(name), kopf_von)) for s in ("basis", "eigen", "zweig"))
        if o == z or z == b:
            ergebnis[name] = o
        elif o == b:
            ergebnis[name] = z
        else:
            ergebnis[name], k = merge_stand.mergen(b, o, z)
            if k:
                konflikte.append((name, k))
    if konflikte:
        for f in verz.glob("*.json"):
            if f.name not in ergebnis:
                f.unlink()
        for name, text in ergebnis.items():
            (verz / name).write_text(text, encoding="utf-8")
        return konflikte
    speichern(_zusammensetzen([(n, json.loads(x)) for n, x in ergebnis.items()]), verz)
    return []


# --- Prüfung (Gate) ------------------------------------------------------------------------------------------------------

def ohne_indizes(wurzel: Path | str | None = None) -> list[str]:
    """Dateien in `stand/`, deren Kopf noch kein Feld `indizes` hat (nur ein Hinweis, kein Fehler: die Webseite ordnet
    das Gesetz dann unter „Ohne Zuordnung“ ein; nachtragen mit `python3 tools/ris.py indizes --speichern`)."""
    p, einzeln = _verzeichnis(wurzel)
    if einzeln or not p.is_dir():
        return []
    erg = []
    for f in sorted(p.glob("*.json")):
        if f.name in (KOPF, ALLGEMEIN):
            continue
        try:
            d = json.loads(f.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(d, dict) and d.get("gesetzesnummer") and "indizes" not in d:
            erg.append(f.name)
    return erg


def pruefen(wurzel: Path | str | None = None) -> list[str]:
    """Fehler: altes stand.json noch da, Datei nicht im Format, Eintrag in der falschen Datei, Kopf fehlt, `indizes` mit
    ungültigem Wert (Liste nicht-leerer Zeichenketten, `[]` heißt „ohne Index“). Ein fehlendes Feld `indizes` ist kein
    Fehler (siehe `ohne_indizes`)."""
    w = Path(wurzel) if wurzel is not None else ROOT
    fehler = []
    if (w / "stand.json").exists():
        fehler.append("stand.json gibt es nicht mehr (Stand liegt in stand/). Nach dem Merge eines Zweigs von vor der "
                      "Aufteilung: `python3 tools/integrieren.py --nach-merge` oder `python3 tools/stand_daten.py nachmergen` "
                      "(wendet nur die Änderungen des Zweigs an; nicht `teilen`, das ersetzt stand/ ganz)")
    verz = w / VERZEICHNIS
    if not verz.is_dir():
        return fehler + [f"{VERZEICHNIS}/ fehlt"]
    if not (verz / KOPF).exists():
        fehler.append(f"{VERZEICHNIS}/{KOPF} fehlt")
    roh = {}
    for f in sorted(verz.iterdir()):
        if f.suffix != ".json" or not f.is_file():
            fehler.append(f"{VERZEICHNIS}/{f.name}: nur .json-Dateien gehören hierher")
            continue
        t = f.read_text(encoding="utf-8")
        try:
            d = json.loads(t)
        except ValueError as e:
            fehler.append(f"{VERZEICHNIS}/{f.name}: kein gültiges JSON ({e})")
            continue
        if formatieren(d) != t:
            fehler.append(f"{VERZEICHNIS}/{f.name}: nicht im Format (json.dumps indent=2, ensure_ascii=False, Zeilenende)")
        if f.name not in (KOPF, ALLGEMEIN):
            if not (isinstance(d, dict) and d.get("gesetzesnummer")):
                fehler.append(f"{VERZEICHNIS}/{f.name}: Kopf mit gesetzesnummer fehlt")
            elif "indizes" in d:
                if not isinstance(d["indizes"], list) or not all(isinstance(x, str) and x.strip() for x in d["indizes"]):
                    fehler.append(f"{VERZEICHNIS}/{f.name}: indizes muss eine Liste nicht-leerer Zeichenketten sein (oder [] für ohne Index)")
        if not re.fullmatch(r"[A-Za-z0-9-]+\.json", f.name):
            fehler.append(f"{VERZEICHNIS}/{f.name}: Dateiname nur aus Buchstaben, Ziffern und - (keine Umlaute)")
        roh[f.name] = d
    if fehler:
        return fehler
    daten = _zusammensetzen(list(roh.items()))
    namen, koepfe = _vorhandene_meta(verz)
    soll = verteilen(daten, namen, koepfe=koepfe)
    for name in sorted(set(soll) | set(roh)):
        if name not in roh:
            fehler.append(f"{VERZEICHNIS}/{name} fehlt (Einträge stehen in einer anderen Datei); "
                          "`python3 tools/stand_daten.py ordnen` verteilt sie richtig")
        elif name not in soll:
            fehler.append(f"{VERZEICHNIS}/{name}: kein Eintrag gehört hierher; `python3 tools/stand_daten.py ordnen`")
        elif soll[name] != roh[name]:
            fehler.append(f"{VERZEICHNIS}/{name}: Einträge gehören in andere Dateien oder Kopf passt nicht; "
                          "`python3 tools/stand_daten.py ordnen`")
    return fehler


def nachmergen_befehl(w: Path, zweig: str = "MERGE_HEAD", basis: str | None = None, eigen: str = "HEAD") -> int:
    """nachmergen mit Meldungen; ohne Konflikt wird ein übrig gebliebenes stand.json entfernt (auch aus dem Index:
    löst den Konflikt „von uns gelöscht, vom Zweig geändert“) und stand/ vorgemerkt."""
    def git(*a: str) -> subprocess.CompletedProcess:
        return subprocess.run(["git", *a], cwd=w, capture_output=True, text=True)
    if basis is None:
        r = git("merge-base", eigen, zweig)
        if r.returncode != 0:
            print(f"keine Basis zu {zweig} (kein Merge im Gang? --zweig/--basis angeben)", file=sys.stderr)
            return 2
        basis = r.stdout.strip()
    konflikte = nachmergen(basis, zweig, w, eigen)
    if konflikte:
        for name, ks in konflikte:
            for k in ks:
                print(f"KONFLIKT {VERZEICHNIS}/{name} {k.pfad}: eigen {k.eigen!r}, Zweig {k.andere!r}, Basis {k.basis!r}")
        print(f"{sum(len(k) for _, k in konflikte)} Konflikt(e) mit Markern in {VERZEICHNIS}/: von Hand lösen, dann "
              "`python3 tools/stand_daten.py ordnen`, `git rm stand.json`, `git add stand`", file=sys.stderr)
        return 1
    if git("ls-files", "--error-unmatch", "stand.json").returncode == 0 or (w / "stand.json").exists():
        git("rm", "-q", "-f", "--ignore-unmatch", "stand.json")
        (w / "stand.json").unlink(missing_ok=True)
    git("add", "-A", VERZEICHNIS)
    print(f"Änderungen von {zweig} am Stand (seit {basis[:10]}) je Eintrag auf {VERZEICHNIS}/ angewandt, stand.json entfernt")
    return 0


def main(argv: list[str]) -> int:
    import argparse
    ap = argparse.ArgumentParser(prog="stand_daten.py", description=__doc__.split("\n\n")[0])
    ap.add_argument("befehl", choices=["teilen", "pruefen", "ordnen", "nachmergen", "zusammen"])
    ap.add_argument("--aus", help="teilen/zusammen: Quelle (Datei stand.json oder Verzeichnis); Standard: Repo")
    ap.add_argument("--zweig", default="MERGE_HEAD", help="nachmergen: der gemergte Zweig (Standard: MERGE_HEAD)")
    ap.add_argument("--basis", help="nachmergen: Basis (Standard: git merge-base HEAD ZWEIG)")
    ap.add_argument("--wurzel", default=str(ROOT), help="Repo-Wurzel (Standard: dieses Repo)")
    a = ap.parse_args(argv)
    w = Path(a.wurzel)
    if a.befehl == "teilen":
        quelle = Path(a.aus) if a.aus else w / "stand.json"
        daten = json.loads(quelle.read_text(encoding="utf-8"))
        geschrieben = speichern(daten, w / VERZEICHNIS)
        if (w / "stand.json").exists() and (not a.aus or quelle.resolve() == (w / "stand.json").resolve()):
            (w / "stand.json").unlink()
        zurueck = laden(w)
        for f in LISTEN:   # nichts verloren, nichts doppelt
            alt = sorted(json.dumps(x, sort_keys=True, ensure_ascii=False) for x in daten.get(f, []))
            neu = sorted(json.dumps(x, sort_keys=True, ensure_ascii=False) for x in zurueck.get(f, []))
            if alt != neu:
                print(f"FEHLER: {f} nach dem Teilen nicht gleich ({len(alt)} gegen {len(neu)})", file=sys.stderr)
                return 1
        print(f"{len(geschrieben)} Dateien in {VERZEICHNIS}/ geschrieben; {len(daten.get('normen', []))} Normen, "
              f"{len(daten.get('judikatur', []))} Judikatur, {len(daten.get('abdeckung', []))} Abdeckung")
        return 0
    if a.befehl == "nachmergen":
        return nachmergen_befehl(w, a.zweig, a.basis)
    if a.befehl == "ordnen":
        geschrieben = speichern(laden(w), w)
        print(f"{len(geschrieben)} Dateien geändert" + (": " + ", ".join(geschrieben[:10]) if geschrieben else ""))
        return 0
    if a.befehl == "zusammen":
        sys.stdout.write(formatieren(laden(Path(a.aus) if a.aus else w)))
        return 0
    fehler = pruefen(w)
    for f in fehler:
        print("FEHLER:", f)
    fehlt = ohne_indizes(w)
    if fehlt:
        print(f"HINWEIS: {len(fehlt)} Gesetz(e) ohne `indizes` im Kopf ({', '.join(fehlt[:5])}{', …' if len(fehlt) > 5 else ''}); "
              "die Webseite ordnet sie unter „Ohne Zuordnung“ ein. Nachtragen: python3 tools/ris.py indizes --speichern")
    if not fehler:
        print(f"OK: {VERZEICHNIS}/ ({len(dateien(w))} Dateien)")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
