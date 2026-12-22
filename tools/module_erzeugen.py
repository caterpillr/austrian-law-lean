#!/usr/bin/env python3
"""Erzeugt `AustrianLawLean.lean` (Importe) und `site/module.md` (Tabelle der Module) aus den Modulen selbst.

Beide Dateien sind eingecheckt, aber nie von Hand zu ändern:

* `AustrianLawLean.lean` importiert jede Datei unter `AustrianLawLean/`, alphabetisch.
* `site/module.md` (Quelle der Inhaltsseiten der Webseite, `site/build.py`) ist die Tabelle der Module, alphabetisch nach
  dem ersten Link der Zeile (der Datei; bei einer ganzen Zeile ihrem Ziel), danach der Fließtext aus `site/module-text.md`. Die Zeile eines Moduls steht in der Datei des Moduls, direkt
  unter dem Modulkopf (`/-! … -/`), als Zeilenkommentar:

      -- Modultabelle: §§ 366, 367 ABGB, vier Rechtssätze des OGH | `nemo_plus`, `vom_dieb`

  (Spalte „Bestimmungen“, dann ` | `, dann Spalte „Beispiele für Sätze“; die erste Spalte mit dem Link ergibt sich aus
  dem Pfad). Eine Zeile, die anders aussieht (mehrere Dateien, ein Verzeichnis, ein Zusatz wie „(Fall 1.5)“), steht
  ganz als `-- Modultabelle-Zeile: | [`…`](…) | … | … |`; ihr erster Link nennt die Datei oder ihr Verzeichnis.
  Module ohne diese Zeile (Fragen, die meisten Fälle) stehen nicht in der Tabelle.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/module_erzeugen.py                 # beide Dateien neu schreiben
    python3 tools/module_erzeugen.py --pruefen       # Gate: Exit 1, wenn eine Datei nicht der erzeugten Fassung entspricht
    python3 tools/module_erzeugen.py --uebernehmen [QUELLE …]
        # Tabellenzeilen aus einer alten `site/module.md` oder aus Übergabedateien (`readme`) in die Köpfe der Module
        # schreiben, die noch keine Zeile haben, dann beide Dateien erzeugen. QUELLE: Datei oder `REV:pfad` (etwa
        # `MERGE_HEAD:site/module.md`); ohne QUELLE die eingecheckte `site/module.md` des Arbeitsverzeichnisses.
        # Für Branches von vor der Umstellung (siehe AGENTS.md 3d); `tools/integrieren.py --nach-merge` ruft es auf.
    python3 tools/module_erzeugen.py --treiber %O %A %B %P
        # Merge-Treiber `merge=erzeugt` (tools/git_einrichten.sh): Importe als Menge, Tabellenzeilen je Datei
        # dreiseitig, Fließtext wie git merge-file; Ergebnis in der Form des Erzeugers. Ist eine Seite noch eine von
        # Hand gepflegte Tabelle (Branch von vor der Erzeugung), endet er mit Konflikt: Ihre Zeilen stehen in keinem
        # Modulkopf, erst `tools/integrieren.py --nach-merge` schreibt sie dorthin. Danach erzeugt
        # `python3 tools/module_erzeugen.py` (oder das Gate) die Dateien ohnehin aus den gemergten Modulen.

Das Skript braucht nur die Standardbibliothek (der Merge-Treiber läuft auch als Kopie im git-Verzeichnis).
"""

from __future__ import annotations

import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = "AustrianLawLean"
WURZEL = "AustrianLawLean.lean"
TABELLE = "site/module.md"
TEXT = "site/module-text.md"

KOPF_LEAN = "-- Erzeugt von tools/module_erzeugen.py aus den Dateien unter AustrianLawLean/; nicht von Hand ändern.\n"
KOPF_MD = ("<!-- Erzeugt von tools/module_erzeugen.py, nicht von Hand ändern: die Tabelle aus den Zeilen „-- Modultabelle:“\n"
           "     der Module, der Fließtext danach aus site/module-text.md. Quelle der Inhaltsseiten der Webseite\n"
           "     (site/build.py, inhalt_seiten). -->\n")
TABELLENKOPF = "| Datei | Bestimmungen | Beispiele für Sätze |\n|---|---|---|\n"

KURZ = re.compile(r"^-- Modultabelle: (.*\S)\s*$", re.M)
ROH = re.compile(r"^-- Modultabelle-Zeile: (\| .*\|)\s*$", re.M)
JEDE = re.compile(r"^[ \t]*--[ \t]*Modultabelle.*$", re.M)   # auch eingerückt oder verschrieben: dann Fehler
ERSTER_LINK = re.compile(r"^\| \[`[^`]+`\]\((AustrianLawLean/[^)]*)\)")
STANDARD = re.compile(r"^\| \[`([^`]+)`\]\(AustrianLawLean/([^)]+)\) \| (.*?) \| (.*) \|$")


class Fehler(Exception):
    pass


# --- Erzeugen --------------------------------------------------------------------------------------------------------------

def _sortiert(pfade):
    return sorted(pfade, key=lambda p: (str(p).casefold(), str(p)))


def module(wurzel: Path) -> list[str]:
    """Pfade aller Module relativ zur Wurzel (`AustrianLawLean/ABGB/Eigentum.lean`), alphabetisch."""
    return _sortiert(p.relative_to(wurzel).as_posix() for p in (wurzel / LEAN).rglob("*.lean"))


def wurzel_text(wurzel: Path) -> str:
    return KOPF_LEAN + "".join(f"import {m.removesuffix('.lean').replace('/', '.')}\n" for m in module(wurzel))


def zeile_aus_kopf(pfad: str, text: str) -> str | None:
    """Die Tabellenzeile eines Moduls aus seiner Datei, None ohne Zeile. Fehler bei zwei Zeilen oder falscher Form."""
    if "Modultabelle" not in text:   # Vorfilter: ohne das Wort kann keine der drei Suchen treffen
        return None
    # Alle drei Ausdrücke treffen nur innerhalb einer Zeile, die „Modultabelle“ enthält: nur diese Zeilen durchsuchen
    text = "\n".join(z for z in text.split("\n") if "Modultabelle" in z)
    kurz, roh = KURZ.findall(text), ROH.findall(text)
    if len(JEDE.findall(text)) != len(kurz) + len(roh):
        raise Fehler(f"{pfad}: Zeile „-- Modultabelle“ eingerückt oder nicht in der Form `-- Modultabelle: … | …` bzw. "
                     "`-- Modultabelle-Zeile: | … | … | … |` (am Zeilenanfang)")
    if len(kurz) + len(roh) > 1:
        raise Fehler(f"{pfad}: mehr als eine Zeile „-- Modultabelle“")
    if kurz:
        teile = kurz[0].split(" | ")
        if len(teile) != 2:
            raise Fehler(f"{pfad}: „-- Modultabelle:“ braucht genau ein ` | ` zwischen Bestimmungen und Sätzen")
        if "ZUORDNEN" in kurz[0]:
            raise Fehler(f"{pfad}: „-- Modultabelle:“ enthält noch den Platzhalter ZUORDNEN (Skelett von tools/paket_vorbereiten.py)")
        rel = pfad.removeprefix(LEAN + "/")
        return f"| [`{rel}`]({pfad}) | {teile[0]} | {teile[1]} |"
    if roh:
        m = ERSTER_LINK.match(roh[0])
        ziel = m.group(1) if m else ""
        if not m or not (ziel == pfad or pfad.startswith(ziel.rstrip("/") + "/")):
            raise Fehler(f"{pfad}: „-- Modultabelle-Zeile:“ muss mit einem Link auf die Datei oder ihr Verzeichnis beginnen")
        if len(roh[0].removeprefix("| ").removesuffix(" |").split(" | ")) != 3:
            raise Fehler(f"{pfad}: „-- Modultabelle-Zeile:“ braucht genau drei Spalten (Datei | Bestimmungen | Sätze)")
        return roh[0]
    return None


def tabelle_text(wurzel: Path) -> str:
    """Die Tabelle, sortiert nach dem ersten Link jeder Zeile (wie der Merge-Treiber, `_zeilen_nach_datei`)."""
    nach_link, fehler = {}, []
    for m in module(wurzel):
        try:
            z = zeile_aus_kopf(m, (wurzel / m).read_text(encoding="utf-8"))
        except Fehler as e:
            fehler.append(str(e))
            continue
        if z:
            k = ERSTER_LINK.match(z).group(1)
            if k in nach_link:
                fehler.append(f"{m}: zwei Zeilen mit demselben ersten Link {k}")
            nach_link[k] = z
    if fehler:
        raise Fehler("\n".join(fehler))
    zeilen = [nach_link[k] for k in _sortiert(nach_link)]
    text = (wurzel / TEXT).read_text(encoding="utf-8") if (wurzel / TEXT).exists() else ""
    return KOPF_MD + "\n" + TABELLENKOPF + "".join(z + "\n" for z in zeilen) + ("\n" + text if text.strip() else "")


def erzeugt(wurzel: Path) -> dict[str, str]:
    return {WURZEL: wurzel_text(wurzel), TABELLE: tabelle_text(wurzel)}


def schreiben(wurzel: Path = ROOT) -> list[str]:
    geaendert = []
    for name, text in erzeugt(wurzel).items():
        p = wurzel / name
        if not p.exists() or p.read_text(encoding="utf-8") != text:
            p.write_text(text, encoding="utf-8")
            geaendert.append(name)
    return geaendert


def pruefen(wurzel: Path = ROOT) -> list[str]:
    try:
        soll = erzeugt(wurzel)
    except Fehler as e:
        return str(e).splitlines()
    fehler = []
    for name, text in soll.items():
        p = wurzel / name
        ist = p.read_text(encoding="utf-8") if p.exists() else ""
        if ist != text:
            a, b = set(ist.splitlines()), set(text.splitlines())
            beispiele = [f"  fehlt: {z[:150]}" for z in sorted(b - a)[:3]] + [f"  zu viel: {z[:150]}" for z in sorted(a - b)[:3]]
            fehler.append(f"{name} entspricht nicht der erzeugten Fassung (python3 tools/module_erzeugen.py)"
                          + ("".join("\n" + x for x in beispiele) if beispiele else " (nur Reihenfolge)"))
    return fehler


# --- Übernehmen (Umstellung, alte Branches) ---------------------------------------------------------------------------------

def zeilen_aus(quelle: str, wurzel: Path) -> tuple[list[str], str | None]:
    """Tabellenzeilen (und Fließtext bei einer module.md) aus einer Datei oder `REV:pfad`; Übergabedateien: `readme`."""
    if re.match(r"^[^/:]+:.", quelle) and not Path(quelle).exists():
        r = subprocess.run(["git", "show", quelle], cwd=wurzel, capture_output=True, text=True)
        if r.returncode != 0:
            raise Fehler(f"{quelle}: nicht lesbar ({r.stderr.strip()})")
        text = r.stdout
    else:
        text = (wurzel / quelle if not Path(quelle).is_absolute() else Path(quelle)).read_text(encoding="utf-8")
    if quelle.endswith(".json"):
        return [z for z in json.loads(text).get("readme", []) if z.startswith("| [")], None
    tabelle = [z for z in text.splitlines() if z.startswith("| [")]
    rest = _rest(text)
    return tabelle, (rest or None)


def _traeger(zeile: str, wurzel: Path, belegt: set[str] = frozenset()) -> str | None:
    """Die Datei, deren Kopf die Zeile trägt: die verlinkte Datei; bei einem Verzeichnis die erste Datei darin, die keine
    eigene Zeile hat (`belegt`: Dateien mit eigener Zeile in derselben Quelle)."""
    m = ERSTER_LINK.match(zeile)
    if not m:
        return None
    ziel = m.group(1).rstrip("/")
    if ziel.endswith(".lean"):
        return ziel if (wurzel / ziel).is_file() else None
    if (wurzel / ziel).is_dir():
        for k in _sortiert(p.relative_to(wurzel).as_posix() for p in (wurzel / ziel).glob("*.lean")):
            if k not in belegt and zeile_aus_kopf(k, (wurzel / k).read_text(encoding="utf-8")) is None:
                return k
    return None


def kopfzeile(zeile: str, traeger: str) -> str:
    m = STANDARD.match(zeile)
    if m and m.group(2) == traeger.removeprefix(LEAN + "/") and m.group(1) == m.group(2) and " | " not in m.group(3) \
            and " | " not in m.group(4):
        return f"-- Modultabelle: {m.group(3)} | {m.group(4)}"
    return f"-- Modultabelle-Zeile: {zeile}"


def einfuegen(text: str, kz: str) -> str:
    """Setzt die Kopfzeile direkt unter den Modulkopf (`/-! … -/`), sonst unter die Importe."""
    i = text.find("/-!")
    if i >= 0:
        ende = text.find("-/", i + 3)
        if ende < 0:
            raise Fehler("Modulkopf ohne Ende")
        zeilenende = text.find("\n", ende)
        pos = len(text) if zeilenende < 0 else zeilenende + 1
    else:
        imp = list(re.finditer(r"^import .*\n", text, re.M))
        pos = imp[-1].end() if imp else 0
    return text[:pos] + "\n" + kz + "\n" + text[pos:]


def uebernehmen(zeilen: list[str], wurzel: Path = ROOT) -> tuple[list[str], list[str]]:
    """Schreibt Tabellenzeilen in die Köpfe der Module, die noch keine haben. (geschrieben, Meldungen)"""
    geschrieben, meldungen = [], []
    belegt = {m.group(1) for z in zeilen if (m := ERSTER_LINK.match(z)) and m.group(1).endswith(".lean")}
    for z in zeilen:
        t = _traeger(z, wurzel, belegt)
        if t is None:
            meldungen.append(f"kein Modul zur Zeile (Datei fehlt?): {z[:150]}")
            continue
        p = wurzel / t
        text = p.read_text(encoding="utf-8")
        vorhanden = zeile_aus_kopf(t, text)
        if vorhanden is not None:
            if vorhanden != z:
                meldungen.append(f"{t}: hat schon eine andere Zeile; nicht ersetzt: {z[:150]}")
            continue
        p.write_text(einfuegen(text, kopfzeile(z, t)), encoding="utf-8")
        if zeile_aus_kopf(t, p.read_text(encoding="utf-8")) != z:
            raise Fehler(f"{t}: Rundweg der Zeile misslungen")
        geschrieben.append(t)
    return geschrieben, meldungen


def _kopf_setzen(pfad: Path, rel: str, zeile: str | None) -> None:
    """Ersetzt, setzt oder entfernt die Kopfzeile eines Moduls."""
    text = pfad.read_text(encoding="utf-8")
    text = re.sub(r"\n?^-- Modultabelle(?:-Zeile)?: .*\n", "\n", text, count=1, flags=re.M) \
        if zeile_aus_kopf(rel, text) is not None else text
    if zeile is not None:
        text = einfuegen(text, kopfzeile(zeile, rel))
    pfad.write_text(text, encoding="utf-8")
    if zeile_aus_kopf(rel, pfad.read_text(encoding="utf-8")) != zeile:
        raise Fehler(f"{rel}: Rundweg der Zeile misslungen")


def nachziehen(basis: str, zweig: str, wurzel: Path = ROOT, weitere: list[str] = ()) -> tuple[list[str], list[str]]:
    """Merge eines Branches von vor der Erzeugung (in welcher Richtung auch immer: `zweig` ist die alte Seite, HEAD oder
    MERGE_HEAD): dessen Änderungen an der von Hand gepflegten `site/module.md` (Basis → Zweig; Quellen wie bei
    --uebernehmen) dreiseitig auf die Köpfe der Module und auf `site/module-text.md` anwenden. `weitere`: Zeilen aus Übergabedateien des Zweigs (nur für Module ohne Zeile). (geändert, Konflikte)"""
    zb, tb = zeilen_aus(basis, wurzel)
    zz, tz = zeilen_aus(zweig, wurzel)
    rb, rz = _zeilen_nach_datei("\n".join(zb)), _zeilen_nach_datei("\n".join(zz))
    geaendert, konflikte = [], []
    belegt = {k for k in set(rb) | set(rz) if k.endswith(".lean")}
    for k in _sortiert(set(rb) | set(rz)):
        b, z = rb.get(k), rz.get(k)
        if b == z:
            continue
        t = _traeger(z or b, wurzel, belegt) if not k.endswith(".lean") else (k if (wurzel / k).is_file() else None)
        if t is None:
            continue   # Modul gibt es nicht (mehr): nichts zu tun
        ist = zeile_aus_kopf(t, (wurzel / t).read_text(encoding="utf-8"))
        if ist == z:
            continue
        if ist not in (b, None) or (ist is None and b is not None and z is None):
            if ist is not None:
                konflikte.append(f"{t}: Zeile auf beiden Seiten geändert; im Kopf bleibt die der neuen Seite, die der alten "
                                 f"(von Hand gepflegten) Tabelle: {z or '(entfernt)'}")
            continue
        _kopf_setzen(wurzel / t, t, z)
        geaendert.append(t)
    neu, meldungen = uebernehmen(list(weitere), wurzel)
    geaendert += neu
    konflikte += [m for m in meldungen if not m.startswith("kein Modul")]
    if (tb or "") != (tz or ""):
        eigen = (wurzel / TEXT).read_text(encoding="utf-8") if (wurzel / TEXT).exists() else ""
        if eigen == (tb or ""):
            (wurzel / TEXT).write_text(tz or "", encoding="utf-8")
        elif eigen != (tz or ""):
            with tempfile.TemporaryDirectory() as d:
                pf = [Path(d) / n for n in ("a", "o", "b")]
                for p_, x in zip(pf, (eigen, tb or "", tz or "")):
                    p_.write_text(x, encoding="utf-8")
                r = subprocess.run(["git", "merge-file", "-p", "-L", "eigen", "-L", "Basis", "-L", "Branch", *map(str, pf)],
                                   capture_output=True, text=True)
            (wurzel / TEXT).write_text(r.stdout, encoding="utf-8")
            if r.returncode != 0:
                konflikte.append(f"{TEXT}: Fließtext auf beiden Seiten geändert (Marker in der Datei)")
        geaendert.append(TEXT)
    return geaendert, konflikte


# --- Merge-Treiber ---------------------------------------------------------------------------------------------------------

def _drei(o, a, b):
    """Dreiwegemerge eines Werts; (Ergebnis, Konflikt)."""
    if a == b or b == o:
        return a, False
    if a == o:
        return b, False
    return a, True


def _importe(text: str) -> set[str]:
    return set(re.findall(r"^import (\S+)$", text, re.M))


def _zeilen_nach_datei(text: str) -> dict[str, str]:
    erg = {}
    for z in text.splitlines():
        m = ERSTER_LINK.match(z)
        if m:
            erg[m.group(1)] = z
    return erg


def _rest(text: str) -> str:
    """Der Fließtext einer module.md: alle Zeilen außer dem Kommentar am Anfang und den Tabellenzeilen (wie
    `site/build.py`, auch wenn alte Fassungen Tabellenzeilen hinter dem Text haben)."""
    text = re.sub(r"^<!--.*?-->\s*", "", text, flags=re.S)
    rest = "\n".join(z for z in text.splitlines() if not z.startswith("|")).strip()
    return rest + "\n" if rest else ""


def _von_hand(text: str) -> bool:
    """Eine `site/module.md` von vor der Erzeugung: Tabellenzeilen, aber nicht der Kopf des Erzeugers."""
    return bool(_zeilen_nach_datei(text)) and not text.startswith(KOPF_MD.split("\n", 1)[0])


def treiber(o_pfad: str, a_pfad: str, b_pfad: str, name: str) -> int:
    O, A, B = (Path(x).read_text(encoding="utf-8") if Path(x).exists() else "" for x in (o_pfad, a_pfad, b_pfad))
    konflikte = []
    if name.endswith(".lean"):
        io, ia, ib = _importe(O), _importe(A), _importe(B)
        imp = (ia & ib) | (ia - io) | (ib - io)
        erg = KOPF_LEAN + "".join(f"import {m}\n" for m in _sortiert(imp))
    else:
        zo, za, zb = _zeilen_nach_datei(O), _zeilen_nach_datei(A), _zeilen_nach_datei(B)
        zeilen = []
        for k in _sortiert(set(zo) | set(za) | set(zb)):
            w, k_ = _drei(zo.get(k), za.get(k), zb.get(k))
            if k_:
                konflikte.append(f"{name}: Zeile zu {k} auf beiden Seiten verschieden geändert (eigene behalten)")
            if w is not None:
                zeilen.append(w)
        for seite, t in (("eigene", A), ("andere", B)):
            if _von_hand(t):
                # Branch von vor der Erzeugung: seine Zeilen stehen nur hier, nicht in den Modulköpfen. Das Erzeugen danach
                # würde sie still verwerfen; daher Konflikt, den `tools/integrieren.py --nach-merge` löst
                konflikte.append(f"{name}: die {seite} Seite ist eine von Hand gepflegte Tabelle (Branch von vor der "
                                 "Erzeugung); `python3 tools/integrieren.py --nach-merge` schreibt ihre Zeilen in die Modulköpfe")
        ro, ra, rb = _rest(O), _rest(A), _rest(B)
        rest, k_ = _drei(ro, ra, rb)
        if k_:
            with tempfile.TemporaryDirectory() as d:
                pf = [Path(d) / n for n in ("a", "o", "b")]
                for p, t in zip(pf, (ra, ro, rb)):
                    p.write_text(t, encoding="utf-8")
                r = subprocess.run(["git", "merge-file", "-p", "-L", "eigen", "-L", "Basis", "-L", "andere", *map(str, pf)],
                                   capture_output=True, text=True)
                rest = r.stdout
                if r.returncode != 0:
                    konflikte.append(f"{name}: Fließtext auf beiden Seiten geändert (Marker; gehört nach {TEXT})")
        erg = KOPF_MD + "\n" + TABELLENKOPF + "".join(z + "\n" for z in zeilen) + ("\n" + rest if rest.strip() else "")
    Path(a_pfad).write_text(erg, encoding="utf-8")
    for k in konflikte:
        print(f"merge erzeugt: {k}", file=sys.stderr)
    print(f"merge erzeugt: {name} zusammengeführt; danach python3 tools/module_erzeugen.py (Gate: --pruefen)", file=sys.stderr)
    return 1 if konflikte else 0


# --- Kommandozeile -----------------------------------------------------------------------------------------------------------

def main(argv: list[str]) -> int:
    if argv[:1] == ["--treiber"]:
        if len(argv) != 5:
            print("Aufruf: module_erzeugen.py --treiber %O %A %B %P", file=sys.stderr)
            return 2
        return treiber(*argv[1:])
    if argv[:1] in (["-h"], ["--help"]):
        print(__doc__)
        return 0
    try:
        if argv[:1] == ["--pruefen"]:
            fehler = pruefen()
            for f in fehler:
                print("FEHLER:", f)
            if not fehler:
                print(f"OK: {WURZEL} und {TABELLE} wie erzeugt ({len(module(ROOT))} Module)")
            return 1 if fehler else 0
        if argv[:1] == ["--uebernehmen"]:
            quellen = argv[1:] or [TABELLE]
            rc = 0
            for q in quellen:
                zeilen, text = zeilen_aus(q, ROOT)
                geschrieben, meldungen = uebernehmen(zeilen, ROOT)
                for m in meldungen:
                    print("HINWEIS:", m)
                print(f"{q}: {len(zeilen)} Zeilen, {len(geschrieben)} in Modulköpfe übernommen")
                alt = (ROOT / TEXT).read_text(encoding="utf-8") if (ROOT / TEXT).exists() else None
                if text is not None and alt is None:
                    (ROOT / TEXT).write_text(text, encoding="utf-8")
                    print(f"Fließtext nach {TEXT}")
                elif text is not None and text != alt:
                    print(f"HINWEIS: Fließtext in {q} weicht von {TEXT} ab; Änderungen von Hand dorthin übernehmen")
                    rc = 1
            geaendert = schreiben()
            print("geschrieben:", ", ".join(geaendert) or "nichts geändert")
            return rc
        if argv:
            print(f"unbekannt: {argv[0]} (Hilfe: --help)", file=sys.stderr)
            return 2
        geaendert = schreiben()
        print("geschrieben:", ", ".join(geaendert) or "nichts geändert")
        return 0
    except Fehler as e:
        print("FEHLER:", e, file=sys.stderr)
        return 1


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
