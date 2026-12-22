#!/usr/bin/env python3
"""Prüft wörtliche Zitate in Lean-Dateien gegen den RIS-Text und das Richtlinienregister.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/zitate.py AustrianLawLean/GBG/Eintragung.lean [weitere Dateien …]

Für jede Datei werden alle zitierten Dokumentnummern (NOR… im Bundesrecht, LWI…, LNO… usw. im
Landesrecht) gesammelt und deren Text einmal aus dem RIS geholt (Zwischenspeicher `.ris-cache/`,
nicht im Repo). Zusätzlich werden alle passenden Stellen aus `quellen/richtlinien/*.json` (über
`dateien` oder die Register-ID im Quelltext, offline) sowie im Zwischenspeicher vorliegende
Rechtssätze und Entscheidungen (`RS…`, `ECLI:AT:…`, `JJR_…`/`JJT_…`/`JWR_…`/`JWT_…`/`JFR_…`/`JFT_…`
über `tools/rechtsprechung.py`, offline) geladen; diese Texte gelten nur zusätzlich zu mindestens einem
Normtext (NOR…/L??…) oder Richtlinientext in der Datei. Fehlt der Text einer genannten Rechtsprechungs-
Kennung im Zwischenspeicher, ist die Datei nicht prüfbar (sie wird übersprungen und gezählt). Dann wird jedes Zitat in „…“ gesucht;
Auslassungen „[…]“ oder „…“ trennen Bruchstücke, die einzeln vorkommen müssen. Gemeldet werden
Zitate (über 25 Zeichen), die in keinem der zitierten Dokumente der Datei stehen. Kürzere Zitate
und Zitate aus nicht zwischengespeicherten Entscheidungen prüft das Werkzeug nicht. Bindestriche
innerhalb von Wörtern werden auf beiden Seiten entfernt, weil das RIS Silbentrennungen mitliefert
(„vorzuneh-men“). Eine Meldung bei einer Umschreibung in Anführungszeichen (kein Gesetzes- oder
Richtlinienzitat) ist ein Fehlalarm.

Geprüft wird nur die Form „…“ (Gesetzeswortlaut, ältere Module auch Rechtsprechung) gegen Normtexte und gespeicherte
Rechtssatz-/Entscheidungstexte. Die Form »…« (Rechtsprechung, AGENTS.md) prüft weiter `tools/hinweise.py`.

Mit `--offline` (für das Gate) fragt das Werkzeug das RIS nicht ab: Es liest nur den Zwischenspeicher (auch den des
Haupt-Checkouts) und die Gesamtfassungen; ohne Dateiangabe prüft es alle Module. Dateien, für deren Dokumente kein
Text vorliegt, werden übersprungen und gezählt.

Exit-Code 0, wenn alles gefunden wurde, sonst 1.
"""

from __future__ import annotations

import functools
import json
import re
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import rechtsprechung  # noqa: E402
import ris  # noqa: E402
import zwischenspeicher  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
CACHE = zwischenspeicher.schreibziel()  # im Worktree der des Haupt-Checkouts
RICHTLINIEN_DIR = ROOT / "quellen" / "richtlinien"

LAND = {"LWI": "LrW", "LNO": "LrNO", "LOO": "LrOO", "LSB": "LrSbg", "LST": "LrStmk", "LTI": "LrT",
        "LVB": "LrVbg", "LKT": "LrK", "LBG": "LrBgld"}


def url(nr: str) -> str:
    if nr.startswith("LRNI_"):  # Altbestand des Landesgesetzblatts NÖ (LgblNO)
        return f"https://ogd.ris.bka.gv.at/Dokumente/LgblNO/{nr}/{nr}.html"
    if nr.startswith("NOR"):
        return f"https://www.ris.bka.gv.at/Dokumente/Bundesnormen/{nr}/{nr}.html"
    return f"https://www.ris.bka.gv.at/Dokumente/{LAND[nr[:3]]}/{nr}/{nr}.html"


OFFLINE = False
NICHT_PRUEFBAR: set[str] = set()


def _offline_text(nr: str) -> str | None:
    """Text eines Dokuments ohne Netz: `.txt` im eigenen Zwischenspeicher oder dem des Haupt-Checkouts, sonst der
    Paragraph aus der Gesamtfassung (über `tools/saetze.py`)."""
    import saetze  # noqa: E402
    for d in saetze.cache_verzeichnisse():
        if (d / f"{nr}.txt").exists():
            return (d / f"{nr}.txt").read_text(encoding="utf-8")
    return saetze.rohtext(nr)


def text(nr: str) -> str:
    if OFFLINE:
        t = _offline_text(nr)
        if t is None:
            NICHT_PRUEFBAR.add(nr)
            return ""
        return t
    CACHE.mkdir(parents=True, exist_ok=True)
    p = CACHE / f"{nr}.txt"
    if not p.exists():
        p = zwischenspeicher.finde(f"{nr}.txt") or p  # auch der Zwischenspeicher des Worktrees
    if not p.exists():
        teile = ris.abschnitte(url(nr))
        p.write_text(" ".join(teile.values()) or "", encoding="utf-8")
        time.sleep(0.3)
    return p.read_text(encoding="utf-8")


def richtlinien_texte(datei: Path, src: str, quellen_dir: Path | None = None) -> list[str]:
    """Lädt offline Wortlaut/Ausschnitte aller Registerstellen, die zu `datei` oder ihren Register-IDs passen."""
    basis = quellen_dir if quellen_dir is not None else RICHTLINIEN_DIR
    if not basis.is_dir():
        return []
    kandidaten = {datei.as_posix()}
    try:
        kandidaten.add(datei.resolve().relative_to(ROOT).as_posix())
    except ValueError:
        pass

    texte: list[str] = []
    for eid, dateien, wortlaute in _register(basis):
        if (dateien & kandidaten) or (eid and eid in src):
            texte += wortlaute
    return texte


def _register(basis: Path) -> list[tuple[str, frozenset[str], list[str]]]:
    """Je Eintrag der Register unter `basis` (Dateien in der Reihenfolge ihrer Namen, ohne `gruppen.json`): Register-ID
    (leer, wenn es keine Zeichenkette gibt), Dateien und die Wortlaute (`wortlaut`, `wortlaut_ausschnitte`)."""
    aus: list[tuple[str, frozenset[str], list[str]]] = []
    for reg_pfad in sorted(basis.glob("*.json")):
        if reg_pfad.name == "gruppen.json":
            continue
        try:
            eintraege = json.loads(reg_pfad.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError):
            continue
        if not isinstance(eintraege, list):
            continue
        for e in eintraege:
            if not isinstance(e, dict):
                continue
            eid = e.get("id")
            wortlaute: list[str] = []
            wortlaut = e.get("wortlaut")
            if isinstance(wortlaut, str) and wortlaut.strip():
                wortlaute.append(wortlaut)
            ausschnitte = e.get("wortlaut_ausschnitte")
            if isinstance(ausschnitte, list):
                for a in ausschnitte:
                    if isinstance(a, str) and a.strip():
                        wortlaute.append(a)
            aus.append((eid if isinstance(eid, str) else "", frozenset(e.get("dateien") or []), wortlaute))
    return aus


def merken() -> None:
    """Für Läufe über viele Dateien (`verify/zitate_gate.py`): Texte aus dem Zwischenspeicher und die Richtlinienregister nur
    einmal je Prozess lesen. Nicht für Tests, die Dateien zwischen zwei Aufrufen ändern.

    Achtung: Der Aufruf ersetzt `_offline_text` und `_register` im aufrufenden Prozess dauerhaft durch zwischengespeicherte
    Fassungen (auch ein gespeichertes „kein Text“). Er gehört in den Worker eines Prozess-Pools; läuft die Arbeit im eigenen
    Prozess (`PRUEFUNG_PROZESSE=1`), sieht jeder spätere Aufruf in diesem Prozess den Stand von jetzt (Tests: Originale sichern
    und zurücksetzen, siehe verify/test_zitate_gate.py)."""
    global _offline_text, _register
    _offline_text = functools.cache(_offline_text)
    _register = functools.cache(_register)


_JUDIKATUR_ID_RE = re.compile(
    r"ECLI:AT:[A-Z0-9]+:\d{4}:[A-Z0-9.]+|\bRS\d{7}\b|\b(?:JJR|JJT|JWR|JWT|JFR|JFT)_[A-Z0-9_]+\b"
)


def judikatur_texte(src: str, *, judikatur_dir: Path | None = None, fehlend: list[str] | None = None) -> list[str]:
    """Lädt offline Volltexte aller in `src` genannten Rechtssätze und Entscheidungen aus dem Zwischenspeicher.

    Erkennt `RS…`, `ECLI:AT:…` sowie RIS-Dokumentnummern (`JJR_…`, `JJT_…`, `JWR_…`, `JWT_…`, `JFR_…`, `JFT_…`).
    Ohne Netz: Kennungen ohne gespeicherten Text werden in `fehlend` (falls angegeben) gesammelt; die Datei ist dann
    nicht prüfbar.
    """
    kennungen = sorted(set(_JUDIKATUR_ID_RE.findall(src)))
    if not kennungen:
        return []

    if judikatur_dir is not None:
        dok_dir = judikatur_dir / "dok"
        if not dok_dir.is_dir():
            if fehlend is not None:
                fehlend.extend(kennungen)
            return []
        idx: dict[str, dict] = {}
        by_id: dict[str, dict] = {}
        for p in sorted(dok_dir.glob("*.json")):
            try:
                e = json.loads(p.read_text(encoding="utf-8"))
            except (OSError, json.JSONDecodeError):
                continue
            if not isinstance(e, dict) or not e.get("text"):
                continue
            if isinstance(e.get("id"), str):
                by_id[e["id"]] = e
            for r in e.get("rs", []):
                if e.get("dokumenttyp") == "Rechtssatz" or r not in idx:
                    idx[r] = e
            # Ein Rechtssatz, dessen ECLI auf eine andere RS-Nummer zeigt (Fehler im RIS), belegt die ECLI nicht.
            if e.get("ecli") and (e.get("dokumenttyp") != "Rechtssatz" or not e.get("rs")
                                  or e["ecli"].rsplit(":", 1)[-1] in e["rs"]):
                idx[e["ecli"]] = e
        finde_dok = by_id.get
    else:
        idx = rechtsprechung.index()
        finde_dok = rechtsprechung.dokument

    texte: list[str] = []
    gesehen: set[str] = set()
    for k in kennungen:
        e = idx.get(k)
        if e is None:
            rs_m = re.search(r"RS\d{7}", k)
            if rs_m:
                e = idx.get(rs_m.group(0))
        if e is None:
            e = finde_dok(k)
        if not isinstance(e, dict) or not e.get("text"):
            if fehlend is not None:
                fehlend.append(k)
            continue
        dok_id = str(e.get("id") or k)
        if dok_id in gesehen:
            continue
        gesehen.add(dok_id)
        vt = rechtsprechung.volltext(e)
        if vt.strip():
            texte.append(vt)
    return texte


def norm(s: str) -> str:
    for alt, neu in (("\u00a0", " "), ("–", "-"), ("‑", "-"), ("„", ""), ("“", ""), ("”", ""),
                     ("»", ""), ("«", ""), ("‚", ""), ("‘", ""), ('"', "")):
        s = s.replace(alt, neu)
    s = re.sub(r"(\w)- ?(\w)", r"\1\2", s)  # Silbentrennung im RIS („vorzuneh-men“), beidseitig
    s = re.sub(r"\s+", " ", s).replace("Abs. ", "Abs ").replace("Z. ", "Z ").replace("lit. ", "lit ")
    # Leerraum an Tag-Grenzen des RIS („BGBl. Nr. 210/1958</a>, …“ ergibt „1958 ,“): vor Satzzeichen, nach Klammer auf
    s = re.sub(r"\s+([,.;:!?)\]])", r"\1", s)
    s = re.sub(r"([(\[])\s+", r"\1", s)
    # Gliederungszeichen zwischen Absätzen und Litera („… zu zahlen. (2) Der …“, „a) …“): ein Zitat über mehrere
    # Absätze ohne diese Zeichen gilt als gefunden (beidseitig entfernt; Ziffern „1.“ bleiben wegen Datumsangaben)
    s = re.sub(r"(^|\s)\(\d+[a-z]?\)(?=\s)", r"\1", s)
    s = re.sub(r"(^|(?<!lit)(?<!lit\.)\s)[a-z]\)(?=\s)", r"\1", s)   # nicht „(… lit. a)“
    s = re.sub(r"\s+", " ", s)
    return s.strip().lower()


def pruefen(datei: Path, *, quellen_dir: Path | None = None, judikatur_dir: Path | None = None) -> int:
    src = datei.read_text(encoding="utf-8")
    nummern = sorted(set(re.findall(r"(?:NOR|L[A-Z]{2})[0-9]{5,}|LRNI_[0-9]{7}", src)))
    rl_texte = richtlinien_texte(datei, src, quellen_dir=quellen_dir)
    jud_fehlt: list[str] = []
    jud_texte = judikatur_texte(src, judikatur_dir=judikatur_dir, fehlend=jud_fehlt)
    # Rechtssatz- und Entscheidungstexte sind nur ein Zusatz: Eine Datei ohne NOR-/L??-Nummer und ohne Richtlinientext
    # zitiert ihre Gesetze auf anderem Weg (z. B. über die Gesetzesnummer); ihre Zitate lassen sich nicht prüfen.
    if not nummern and not rl_texte:
        return 0
    texte = [text(n) for n in nummern]
    if OFFLINE and any(n in NICHT_PRUEFBAR for n in nummern):
        return 0  # ohne alle Texte der Datei lässt sich nicht sagen, ob ein Zitat fehlt
    if jud_fehlt:
        NICHT_PRUEFBAR.update(jud_fehlt)  # nie still: fehlende Rechtsprechungstexte werden vermerkt (die Datei bleibt prüfbar, ihr Normtext liegt vor)
    alles = norm(" || ".join(texte + rl_texte + jud_texte))
    if rl_texte and jud_texte:
        hinweis = "nicht im RIS-Text gefunden (auch nicht im Richtlinienregister oder in gespeicherter Rechtsprechung)"
    elif rl_texte:
        hinweis = "nicht im RIS-Text gefunden (auch nicht im Richtlinienregister)"
    elif jud_texte:
        hinweis = "nicht im RIS-Text gefunden (auch nicht in gespeicherter Rechtsprechung)"
    else:
        hinweis = "nicht im RIS-Text gefunden"
    fehler = 0
    meldungen: list[str] = []
    for m in re.finditer(r"„(.+?)“", src, re.S):
        q = re.sub(r"\s*(--|///|/--|-/)\s*", " ", m.group(1))
        if len(q) <= 25:
            continue
        stuecke = [x for x in re.split(r"\[…\]|\[\.\.\.\]|…|\.\.\.", q) if len(x.strip()) > 12]
        schlecht = [x for x in stuecke if norm(x).strip(" .,;") not in alles]
        if schlecht:
            zeile = src[:m.start()].count("\n") + 1
            fehler += 1
            meldungen.append(f"{datei}:{zeile}: {hinweis}: {q[:160]!r}")
    for m_ in meldungen:
        print(m_)
    return fehler


def main(argv: list[str]) -> int:
    global OFFLINE
    if "--offline" in argv:
        OFFLINE = True
        argv = [a for a in argv if a != "--offline"]
        if not argv:
            argv = [str(p) for p in sorted((ROOT / "AustrianLawLean").rglob("*.lean"))]
    if not argv:
        print(__doc__)
        return 2
    fehler = sum(pruefen(Path(a)) for a in argv)
    if OFFLINE:
        print(f"offline: {len(NICHT_PRUEFBAR)} Dokument(e) ohne Text im Zwischenspeicher, Dateien damit nicht geprüft")
    print("OK: Zitate" if fehler == 0 else f"{fehler} Zitat(e) nicht gefunden")
    return 0 if fehler == 0 else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
