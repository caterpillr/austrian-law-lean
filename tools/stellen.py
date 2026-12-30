#!/usr/bin/env python3
"""Abdeckung je Stelle: Ist jeder Absatz (scharf) und jeder Satz (Warnung) eines Paragraphen im Modell zugeordnet?

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/stellen.py                           # Gate: alle Module mit Stellen-Tags prüfen (Opt-in)
    python3 tools/stellen.py AustrianLawLean/ABGB/X.lean …   # nur diese Dateien (die anderen zählen für die Abdeckung mit)
    python3 tools/stellen.py --streng …                # auch fehlende Sätze sind Fehler
    python3 tools/stellen.py --bericht AustrianLawLean/ABGB/X.lean …   # Rückblick (nur Information, Exit 0)
    python3 tools/stellen.py --bericht --paragraphen ABGB 421-466c     # Rückblick über einen Bereich

**Tags** (in Doc-Kommentaren `/-- … -/` und im Modulkopf `/-! … -/`; Format der Schlüssel wie bei offenesrecht.at,
dazu `satz<M>` für den Satz, siehe AGENTS.md):

* `@key 10001622/p466b/abs1/satz3` vor einer Definition oder einem Satz: diese Stelle setzt die Deklaration um.
  Mehrere Schlüssel mit Komma; Kurzform ohne Gesetzesnummer (`p466b/abs1/satz3`), wenn der Kopf genau eine
  Gesetzesnummer nennt; Bereich in der letzten Stufe (`p466b/abs1/satz1-2`, `p466b/abs2-3`).
* `@nicht-modelliert p466b/abs1/satz2: Begründung` (Begründung Pflicht), auch für „nur zitiert“ und
  „siehe Modul X“.

Ein Schlüssel deckt alle Stellen darunter ab (`p466b/abs1` deckt `p466b/abs1/satz1` bis `satz5`).

**Prüfung (Opt-in):** Nur Dateien mit mindestens einem Tag werden geprüft. Für jeden Paragraphen, den eine solche
Datei nennt (in einem Tag oder in der Zeile „Fassung:“ des Kopfs mit seiner NOR-Nummer), muss jeder Absatz (bei
ungegliederten Paragraphen der Text `t1`, bei Ziffern ohne Absatz jede Ziffer) von einem Tag irgendeiner Datei berührt
werden (Fehler), und jeder Satz soll abgedeckt sein (Warnung; mit `--streng` Fehler). Schlüssel, die es im Text nicht
gibt, sind Fehler, auch zu tiefe (`p5/abs5/z1`, wo Abs 5 keine Ziffern hat). Den Text liefert `tools/saetze.py` (offline aus dem Zwischenspeicher; fehlt er, ist das ein Fehler
mit dem Befehl zum Holen).

Exit-Code 0, wenn es keine Fehler gibt.
"""

from __future__ import annotations

import argparse
import json
import os
import re
import sys
from dataclasses import dataclass
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import saetze  # noqa: E402

ROOT = saetze.ROOT
LEAN = ROOT / "AustrianLawLean"

# ein Tag reicht bis zum Zeilenende oder bis zum nächsten Tag derselben Zeile („@key p51/abs1 @nicht-modelliert p51/abs2: …“)
TAG = re.compile(r"@(key|nicht-modelliert)[ \t]+((?:(?!@(?:key|nicht-modelliert)\b)[^\n])*)")
SCHLUESSEL = re.compile(r"(?:(\d{8})/)?(" + saetze.PID + r")((?:/[a-z]+\d*[a-z]*(?:-\d+)?)*)")


@dataclass
class Tag:
    datei: str
    zeile: int
    art: str             # "key" | "nicht-modelliert"
    schluessel: str      # voll: 10001622/p466b/abs1/satz2
    grund: str = ""


def gesetzesnummern_im_kopf(src: str) -> list[str]:
    kopf = src.split("-/", 1)[0]
    return sorted(set(re.findall(r"Gesetzesnummer[^`\n]{0,20}`(\d{8})`", kopf)))


def fassung_nors(src: str) -> list[str]:
    """NOR-Nummern im Absatz „Fassung:“ des Modulkopfs."""
    m = re.search(r"^Fassung:.*?(?=\n\s*\n)", src, re.M | re.S)
    return re.findall(r"NOR\d{8}", m.group(0)) if m else []


def _erweitern(rest: str) -> list[str]:
    """`/abs1/satz1-3` -> [/abs1/satz1, /abs1/satz2, /abs1/satz3]."""
    m = re.search(r"/([a-z]+)(\d+)-(\d+)$", rest)
    if not m:
        return [rest]
    a, b = int(m.group(2)), int(m.group(3))
    return [rest[:m.start()] + f"/{m.group(1)}{i}" for i in range(a, b + 1)]


def _rel(datei: Path) -> str:
    try:
        return datei.resolve().relative_to(ROOT).as_posix()
    except ValueError:
        return datei.as_posix()


def tags_lesen(datei: Path) -> tuple[list[Tag], list[str]]:
    """Tags einer Datei und Formfehler."""
    src = datei.read_text(encoding="utf-8")
    rel = _rel(datei)
    gnr = gesetzesnummern_im_kopf(src)
    tags: list[Tag] = []
    fehler: list[str] = []
    for m in TAG.finditer(src):
        zeile = src[:m.start()].count("\n") + 1
        art, rest = m.group(1), m.group(2).strip()
        grund = ""
        if art == "nicht-modelliert":
            teil, _, grund = rest.partition(":")
            grund = grund.strip().removesuffix("-/").strip()
            if not grund:
                fehler.append(f"{rel}:{zeile}: @nicht-modelliert ohne Begründung (Form: @nicht-modelliert <Schlüssel>: Grund)")
            rest = teil
        roh = [x.strip() for x in re.split(r"[,\s]+", rest.removesuffix("-/")) if x.strip()]
        if art == "key":
            roh = [x for x in roh if SCHLUESSEL.fullmatch(x)] or roh[:1]
        if not roh:
            fehler.append(f"{rel}:{zeile}: @{art} ohne Schlüssel")
        for x in roh:
            k = SCHLUESSEL.fullmatch(x)
            if not k:
                fehler.append(f"{rel}:{zeile}: Schlüssel {x!r} hat nicht die Form 10001622/p466b/abs1/satz2")
                continue
            g = k.group(1)
            if not g:
                if len(gnr) != 1:
                    fehler.append(f"{rel}:{zeile}: Kurzform {x!r}, aber der Kopf nennt {len(gnr)} Gesetzesnummern; "
                                  "Schlüssel mit Gesetzesnummer schreiben")
                    continue
                g = gnr[0]
            for r in _erweitern(k.group(3)):
                tags.append(Tag(rel, zeile, art, f"{g}/{k.group(2)}{r}", grund))
    return tags, fehler


_TEXTE: dict[str, list[saetze.Stelle]] = {}


def stellen_von(gnr: str, pid: str, holen: bool = False) -> list[saetze.Stelle]:
    """Stellen zu Gesetzesnummer und Kennung (`p466b`, `art10p1`, `art10@NOR12160107`); Schlüssel kanonisch."""
    k = f"{gnr}/{pid}"
    if k not in _TEXTE:
        _TEXTE[k] = saetze.stellen_zu(gnr, pid, holen_erlaubt=holen)[0]
    return _TEXTE[k]


def kanonisch(schluessel: str) -> str:
    """Schlüssel mit kanonischer Kennung (`@NOR…` genau bei mehrdeutiger Bezeichnung); wirft saetze.TextFehlt."""
    g, pid, *rest = schluessel.split("/")
    return "/".join([g, saetze.aufloesen(g, pid)[1], *rest])


def deckt(tag: str, stelle: saetze.Stelle) -> bool:
    for s in [stelle.schluessel] + stelle.aliase:
        if s == tag or s.startswith(tag + "/"):
            return True
    return False


def beruehrt(tag: str, stelle: saetze.Stelle) -> bool:
    """Tag liegt auf, über oder unter dieser Stelle."""
    return deckt(tag, stelle) or tag.startswith(stelle.schluessel + "/")


def vorhandene(tag: str, st: list[saetze.Stelle]) -> list[str]:
    """Was es statt eines falschen Schlüssels gibt: die Stelle darüber, sonst die Absätze des Paragraphen."""
    darueber = {s.schluessel.split("/", 2)[-1] for s in st if tag.startswith(s.schluessel + "/")}
    return sorted(darueber or {s.absatz.split("/", 2)[-1] for s in st})


def lean_dateien() -> list[Path]:
    return sorted(LEAN.rglob("*.lean"))


@dataclass
class Ergebnis:
    fehler: list[str]
    warnungen: list[str]
    absaetze: int = 0
    absaetze_ok: int = 0
    saetze_n: int = 0
    saetze_ok: int = 0


def pruefen(ziele: list[Path], streng: bool = False, holen: bool = False) -> Ergebnis:
    alle_tags: list[Tag] = []
    form: list[str] = []
    pro_datei: dict[str, list[Tag]] = {}
    dateien = {_rel(d): d for d in lean_dateien() + [Path(z) for z in ziele]}
    for name, d in sorted(dateien.items()):
        t = d.read_text(encoding="utf-8")
        if "@key" not in t and "@nicht-modelliert" not in t:
            continue
        tg, fe = tags_lesen(d)
        alle_tags += tg
        pro_datei[name] = tg
        form += fe
    zielnamen = {_rel(Path(z)) for z in ziele} if ziele else set(pro_datei)
    erg = Ergebnis([f for f in form if f.split(":")[0] in zielnamen], [])
    # Kennungen kanonisch machen (art10 → art10@NOR…, wenn mehrdeutig, ist ein Fehler; @NOR bei eindeutiger Bezeichnung fällt weg)
    gueltig: list[Tag] = []
    for t in alle_tags:
        try:
            t.schluessel = kanonisch(t.schluessel)
            gueltig.append(t)
        except saetze.TextFehlt as e:
            if t.datei in zielnamen:
                erg.fehler.append(f"{t.datei}:{t.zeile}: {e}")
    alle_tags = gueltig
    # Paragraphen je Ziel-Datei
    paragraphen: dict[tuple[str, str], set[str]] = {}
    for name in sorted(zielnamen):
        if name not in pro_datei:
            continue
        src = dateien[name].read_text(encoding="utf-8")
        for t in pro_datei[name]:
            g, pid = t.schluessel.split("/")[:2]
            paragraphen.setdefault((g, pid), set()).add(name)
        for nor in fassung_nors(src):
            n = saetze.norm_zu_nor(nor)
            if n and n.get("gesetzesnummer") and not saetze.norm_pid(n).startswith("anl"):
                try:
                    pid = saetze.aufloesen(n["gesetzesnummer"], f"{saetze.norm_pid(n)}@{nor}")[1]
                except saetze.TextFehlt as e:
                    erg.fehler.append(f"{name}: {e}")
                    continue
                paragraphen.setdefault((n["gesetzesnummer"], pid), set()).add(name)
            elif not n:
                erg.warnungen.append(f"{name}: {nor} aus der Fassung-Zeile steht nicht in stand.json; seine Stellen werden "
                                     f"erst danach geprüft (python3 tools/integrieren.py --eintraege {name})")
    # Schlüssel prüfen und Abdeckung
    for t in alle_tags:
        if t.datei not in zielnamen:
            continue
        g, pid = t.schluessel.split("/")[:2]
        try:
            st = stellen_von(g, pid, holen)
        except saetze.TextFehlt as e:
            erg.fehler.append(f"{t.datei}:{t.zeile}: {e}")
            continue
        if not any(deckt(t.schluessel, s) for s in st):   # auch zu tiefe Schlüssel (`abs5/z1`, wo Abs 5 keine Ziffern hat)
            erg.fehler.append(f"{t.datei}:{t.zeile}: Schlüssel {t.schluessel} gibt es im Text nicht "
                              f"(vorhanden: {', '.join(vorhandene(t.schluessel, st))}; "
                              f"python3 tools/saetze.py {g} {pid})")
    tags_je_paragraph: dict[str, list[str]] = {}   # „Gesetzesnummer/Kennung“ → Schlüssel, in der Reihenfolge der Tags
    for t in alle_tags:
        tags_je_paragraph.setdefault("/".join(t.schluessel.split("/")[:2]), []).append(t.schluessel)
    for (g, pid), namen in sorted(paragraphen.items()):
        try:
            st = stellen_von(g, pid, holen)
        except saetze.TextFehlt as e:
            erg.fehler.append(f"{', '.join(sorted(namen))}: {e}")
            continue
        tags = tags_je_paragraph.get(f"{g}/{pid}", [])
        absaetze: dict[str, list[saetze.Stelle]] = {}
        for s in st:
            absaetze.setdefault(s.absatz, []).append(s)
        for a, liste in absaetze.items():
            erg.absaetze += 1
            if any(beruehrt(t, s) for t in tags for s in liste):
                erg.absaetze_ok += 1
            else:
                erg.fehler.append(f"{', '.join(sorted(namen))}: {liste[0].bezeichnung.rsplit(' Satz', 1)[0]} "
                                  f"({a}) ohne Zuordnung: weder @key noch @nicht-modelliert")
            for s in liste:
                erg.saetze_n += 1
                if any(deckt(t, s) for t in tags):
                    erg.saetze_ok += 1
                else:
                    meldung = (f"{', '.join(sorted(namen))}: {s.bezeichnung} ({s.schluessel}) ohne Zuordnung: "
                               f"„{s.text[:90]}{'…' if len(s.text) > 90 else ''}“")
                    (erg.fehler if streng else erg.warnungen).append(meldung)
    return erg


# --- Bericht für Module ohne Tags -------------------------------------------------------------------------------------

ERW = re.compile(r"§\s*(\d+[a-z]?)((?:\s*(?:Abs\.?|Satz|S\.|Z\.?|lit\.?)\s*\d*[a-z]?(?:\s*(?:,|und|bis|–|-)\s*\d+[a-z]?)*)*)")


def _erwaehnungen(src: str, nummer: str) -> list[str]:
    """Erwähnte Unterstellen eines Paragraphen im Text (Heuristik): ['abs1/satz2', 'abs4', '']."""
    aus: list[str] = []
    for m in ERW.finditer(src):
        if m.group(1) != nummer:
            continue
        rest = m.group(2)
        aus += _teile(rest)
    # „Abs 4 Satz 2“ ohne § in einer Zeile, in der zuletzt dieser § genannt wurde
    for zeile in src.splitlines():
        letzte = None
        for m in re.finditer(r"§\s*(\d+[a-z]?)|(?<![§\w])((?:Abs\.?\s*\d+[a-z]?)(?:\s*(?:Satz|S\.)\s*\d+(?:\s*(?:,|und|bis)\s*\d+)*)?)", zeile):
            if m.group(1):
                letzte = m.group(1)
            elif letzte == nummer:
                aus += _teile(" " + m.group(2))
    return aus


def _teile(rest: str) -> list[str]:
    rest = rest.replace("Abs.", "Abs").replace("S.", "Satz").replace("lit.", "lit").replace("Z.", "Z")
    abs_ = re.search(r"Abs\s*(\d+[a-z]?)((?:\s*(?:,|und|bis|–|-)\s*\d+[a-z]?)*)", rest)
    satz = re.search(r"Satz\s*(\d+)((?:\s*(?:,|und|bis|–|-)\s*\d+)*)", rest)
    z = re.search(r"\bZ\s*(\d+[a-z]?)", rest)

    def liste(m) -> list[str]:
        if not m:
            return []
        werte = [m.group(1)] + re.findall(r"\d+[a-z]?", m.group(2))
        if re.search(r"bis|–|-", m.group(2)) and len(werte) == 2 and werte[0].isdigit() and werte[1].isdigit():
            werte = [str(i) for i in range(int(werte[0]), int(werte[1]) + 1)]
        return werte
    a = liste(abs_) or [""]
    s = liste(satz) or [""]
    aus = []
    for x in a:
        for y in s:
            teile = ([f"abs{x}"] if x else []) + ([f"z{z.group(1)}"] if z else []) + ([f"satz{y}"] if y else [])
            aus.append("/".join(teile))
    return aus


def bericht(dateien: list[Path], paragraphen: list[tuple[str, str]] | None = None) -> str:
    zeilen: list[str] = []
    ziele: list[tuple[str, str, list[str]]] = []
    srcs = {d.as_posix(): d.read_text(encoding="utf-8") for d in dateien}
    if paragraphen:
        # `stand.json` kennt nicht jedes Modul eines Paragraphen (Übergangsrecht): auch die Tags aller Module zählen
        getaggt: dict[tuple[str, str], list[str]] = {}
        for d in lean_dateien():
            src = d.read_text(encoding="utf-8")
            if "@key" in src or "@nicht-modelliert" in src:
                for t in tags_lesen(d)[0]:
                    gnr, p = t.schluessel.split("/")[:2]
                    getaggt.setdefault((gnr, saetze.pid_teile(p)[0]), []).append(_rel(d))
        for g, pid in paragraphen:
            nor = saetze.pid_teile(pid)[1]
            n = saetze.norm_zu_nor(nor) if nor else next(
                (x for x in saetze.stand()["normen"] if x.get("gesetzesnummer") == g and saetze.norm_pid(x) == pid), None)
            namen = [x for x in (n or {}).get("dateien", []) if x.endswith(".lean")]
            namen = list(dict.fromkeys(namen + getaggt.get((g, saetze.pid_teile(pid)[0]), [])))
            for x in namen:
                if x not in srcs and (ROOT / x).exists():
                    srcs[x] = (ROOT / x).read_text(encoding="utf-8")
            ziele.append((g, pid, namen))
    else:
        for name, src in srcs.items():
            for nor in fassung_nors(src):
                n = saetze.norm_zu_nor(nor)
                if n and n.get("gesetzesnummer"):
                    try:
                        pid = saetze.aufloesen(n["gesetzesnummer"], f"{saetze.norm_pid(n)}@{nor}")[1]
                    except saetze.TextFehlt as e:
                        zeilen.append(f"{name}: {e}")
                        continue
                    namen = [x for x in n.get("dateien", []) if x.endswith(".lean") and x in srcs] or [name]
                    if (n["gesetzesnummer"], pid) not in [(a, b) for a, b, _ in ziele]:
                        ziele.append((n["gesetzesnummer"], pid, namen))
    gesamt = ohne = 0
    for g, pid, namen in ziele:
        try:
            st = stellen_von(g, pid)
        except saetze.TextFehlt as e:
            zeilen.append(f"{saetze.pid_bezeichnung(pid)}: {e}")
            continue
        tags: list[str] = []
        erw: list[str] = []
        for x in namen:
            src = srcs.get(x, "")
            if "@key" in src or "@nicht-modelliert" in src:
                tags += [t.schluessel for t in tags_lesen(Path(x))[0]]
            erw += [f"{g}/{pid}" + (f"/{e}" if e else "") for e in _erwaehnungen(src, saetze.pid_bezeichnung(pid).split()[-1])]
        # ein bloßes „§ N“ nennt nur bei einem Paragraphen mit einer einzigen Stelle diese Stelle
        spezifisch = [e for e in erw if e != f"{g}/{pid}" or len(st) == 1]
        offen = []
        for s in st:
            gesamt += 1
            if any(deckt(t, s) for t in tags):
                continue
            # eine Nennung deckt nur, wenn unter ihr genau eine Stelle liegt (Satz, einsätziger Absatz, Ziffer)
            if any(deckt(e, s) and sum(deckt(e, x) for x in st) == 1 for e in spezifisch):
                continue
            offen.append(s)
        ohne += len(offen)
        kopf = f"{saetze.pid_bezeichnung(pid)} ({', '.join(Path(x).stem for x in namen) or 'kein Modul'}): " \
               f"{len(st)} Stellen, {len(st) - len(offen)} genannt"
        zeilen.append(kopf + (", alle genannt" if not offen else ", ohne Nennung:"))
        for s in offen:
            zeilen.append(f"  - {s.bezeichnung} ({s.schluessel}): „{s.text[:100]}{'…' if len(s.text) > 100 else ''}“")
    zeilen.append(f"\n{gesamt} Stellen, {ohne} ohne Nennung einer Stelle in Tag oder Text (Heuristik: genannt heißt, "
                  "ein Kopf oder Docstring nennt Absatz/Satz; ob das Modell sie richtig abbildet, sagt der Bericht nicht).")
    return "\n".join(zeilen)


def _paket_paragraphen(nr: int, pfad: str) -> list[tuple[str, str]]:
    pakete = json.loads(Path(pfad).read_text(encoding="utf-8"))
    p = next(x for x in pakete if x.get("nr") == nr)
    aus = []
    for bez, nor in p["dokumente"]:
        n = saetze.norm_zu_nor(nor)
        g = (n or {}).get("gesetzesnummer") or p.get("gesetzesnummer") or "10001622"
        pid = saetze.bez_pid(bez)
        try:
            pid = saetze.aufloesen(g, f"{pid}@{nor}")[1]
        except saetze.TextFehlt:
            pass
        aus.append((g, pid))
    return aus


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("dateien", nargs="*")
    ap.add_argument("--streng", action="store_true", help="fehlende Sätze sind Fehler")
    ap.add_argument("--holen", action="store_true", help="fehlende Texte vom RIS holen (nie im Gate)")
    ap.add_argument("--bericht", action="store_true", help="Rückblick: Stellen ohne Nennung (nur Information)")
    ap.add_argument("--paragraphen", nargs="+", metavar="X", help="mit --bericht: Kurzname und Bereiche, z. B. ABGB 421-466c")
    ap.add_argument("--paket", type=int, help="mit --bericht: Paketnummer aus der Paketliste (--pakete)")
    ap.add_argument("--pakete", default=os.environ.get("PAKETE_JSON", ""), help="Paketliste (JSON: nr, dokumente)")
    ap.add_argument("--json", action="store_true", help="Kennzahlen als JSON")
    a = ap.parse_args(argv)
    if a.bericht:
        par = None
        if a.paket:
            if not a.pakete:
                print("--paket braucht --pakete DATEI (oder PAKETE_JSON)", file=sys.stderr)
                return 2
            par = _paket_paragraphen(a.paket, a.pakete)
        elif a.paragraphen:
            kurz, *bereiche = a.paragraphen
            gnr = saetze.gesetzesnummer_zu(kurz) or kurz
            par = []
            for b in bereiche:
                von, _, bis = b.partition("-")
                par += [(gnr, "p" + x) for x in saetze._bereich(von, bis or von, kurz)]
        print(bericht([Path(d) for d in a.dateien], par))
        return 0
    erg = pruefen([Path(d) for d in a.dateien], a.streng, a.holen)
    for f in erg.fehler:
        print("FEHLER:", f)
    for w in erg.warnungen:
        print("WARNUNG:", w)
    zusammen = (f"stellen: {erg.absaetze_ok}/{erg.absaetze} Absätze, {erg.saetze_ok}/{erg.saetze_n} Sätze zugeordnet; "
                f"{len(erg.fehler)} Fehler, {len(erg.warnungen)} Warnungen")
    if a.json:
        print(json.dumps(erg.__dict__, ensure_ascii=False))
    print(zusammen if erg.absaetze else "stellen: keine Module mit Stellen-Tags (Opt-in)")
    return 1 if erg.fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
