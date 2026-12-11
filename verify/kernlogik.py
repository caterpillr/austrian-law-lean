#!/usr/bin/env python3
"""Statisches Kernlogik-Gate (AGENTS.md Abschnitt 3.2, Review reviews/2026-12-11-kernlogik-audit.md, Issue #744).

Wird von verify/check_sources.sh aufgerufen (Punkt 7 dort), aus dem Repo-Wurzelverzeichnis. Eigener Aufruf:

    python3 verify/kernlogik.py                 prüfen (Exit 1 bei Fehlern)
    python3 verify/kernlogik.py --aktualisieren Bestandsliste senken (nur Senken; nie Erhöhen)
    python3 verify/kernlogik.py --erzeugen      Bestandsliste einmalig neu anlegen (nur wenn sie fehlt)

Drei Prüfungen, alle auf dem Lean-Text unter AustrianLawLean/ nach Entfernen der Kommentare (`--` und `/- … -/`,
auch verschachtelt, sowie Zeichenketten), damit Docstrings wie „früher `Bool := true`“ nichts auslösen:

 Regel 3 (HART, Fehler): Keine stille Wertung als Voreinstellung. In `structure`/`class`-Feldern und in Binder-
   Klammern von Funktionsparametern verboten: `: Wertung := .ja`, `: Wertung := .nein` (auch `Wertung.ja`, `Wertung.nein`)
   und `: Wertung := true/false`. Erlaubt bleibt `: Wertung := .offen` und eine konstante Definition ohne Parameter
   (`def x : Wertung := .nein`), denn die steht außerhalb einer `structure` und außerhalb von Klammern.

 Regel 4 (RATCHET, Fehler bei Anstieg): Stille Tatsachen-Defaults `: Bool := true` / `: Bool := false` in `structure`-
   Feldern. Gezählt wird je Datei. Der Bestand steht in verify/bool_defaults.json ({Dateipfad: Anzahl}, erzeugt aus
   dem Stand vom 11. 12. 2026). Fehler, wenn eine Datei MEHR Treffer hat als gelistet oder wenn eine nicht gelistete
   Datei einen Treffer hat. Sinkt ein Zähler, meldet das Gate (ohne Fehler) „Bestand kann gesenkt werden“;
   `python3 verify/kernlogik.py --aktualisieren` schreibt die Liste dann neu (nur Senken, nie Erhöhen).
   Eine `structure` reicht von ihrer Kopfzeile bis zur nächsten Zeile mit gleicher oder kleinerer Einrückung
   (bei Spalte 0: bis zum nächsten `deriving`, `def`, `theorem`, … ) oder bis zu einer `deriving`-Zeile.
   Weitere Voreinstellungen anderer Art (`Nat := 0`, `Bool := (a && b)`) zählen nicht.
   Wird eine Datei umbenannt oder verschoben, muss der Eintrag in der Liste von Hand mitgezogen werden.

 Warnung (kein Fehler): `def … : Bool`, deren Rumpf eine Wertung mit `== .ja`, `= .ja`, `== .nein`, `= .nein`
   (auch `Wertung.ja`/`Wertung.nein`) vergleicht oder per `| .ja => true` auf `Bool` abbildet, ohne dass der Name `Festgestellt`, `Feststehend` oder `Entschieden`
   enthält: Dort wird `.offen` vermutlich still wie „nein“ behandelt (Bruch von `bestimmt_bleibt`, Issues #752, #629).
   Ausgegeben werden die Anzahl und die ersten zehn Fundstellen.
"""
from __future__ import annotations

import json
import re
import sys
from pathlib import Path

BESTAND = Path("verify/bool_defaults.json")
LEAN_DIR = Path("AustrianLawLean")
HILFE = (
    "Wertungen haben die Voreinstellung `.offen`, Tatsachen sind Pflichtfelder; Voreinstellungen gehören in eine "
    "ausdrückliche `muster`-/`beispiel`-Definition (AGENTS.md 3.2, Issues #618, #605, #637, #744)."
)

# --- Kommentare und Zeichenketten entfernen (Zeilenzahl und Spalten bleiben erhalten) -------------------------------


def ohne_kommentare(src: str) -> str:
    """Ersetzt Kommentare (`--`, `/- -/` verschachtelt) und Inhalte von Zeichenketten durch Leerzeichen.

    Zeilenumbrüche bleiben, damit Zeilennummern stimmen."""
    out: list[str] = []
    i, n = 0, len(src)
    tiefe = 0  # Tiefe verschachtelter Blockkommentare
    while i < n:
        c = src[i]
        zwei = src[i:i + 2]
        if tiefe > 0:
            if zwei == "/-":
                tiefe += 1
                out.append("  ")
                i += 2
            elif zwei == "-/":
                tiefe -= 1
                out.append("  ")
                i += 2
            else:
                out.append("\n" if c == "\n" else " ")
                i += 1
        elif zwei == "/-":
            tiefe = 1
            out.append("  ")
            i += 2
        elif zwei == "--":
            while i < n and src[i] != "\n":
                out.append(" ")
                i += 1
        elif c == '"':
            out.append('"')
            i += 1
            while i < n and src[i] != '"':
                if src[i] == "\\" and i + 1 < n:
                    out.append(" ")
                    i += 1
                out.append("\n" if src[i] == "\n" else " ")
                i += 1
            if i < n:
                out.append('"')
                i += 1
        elif c == "'" and (i == 0 or not (src[i - 1].isalnum() or src[i - 1] in "_'")) \
                and re.match(r"'(?:\\.|[^\\'\n])'", src[i:i + 4]):
            # Zeichenliteral wie '"' oder '\n' (nicht der Apostroph in x')
            m = re.match(r"'(?:\\.|[^\\'\n])'", src[i:i + 4])
            out.append(" " * len(m.group(0)))
            i += len(m.group(0))
        else:
            out.append(c)
            i += 1
    return "".join(out)


# --- structure-Blöcke ------------------------------------------------------------------------------------------------

KOPF = re.compile(
    r"^(?P<ein>[ \t]*)(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|public|noncomputable|partial|unsafe)\s+)*"
    r"(?:structure|class)\b(?!\s+inductive)"
)


def structure_bereiche(code: str) -> list[tuple[int, int]]:
    """Zeilenbereiche [von, bis) (0-basiert) aller `structure`/`class`-Blöcke im Text ohne Kommentare."""
    zeilen = code.split("\n")
    bereiche = []
    i = 0
    while i < len(zeilen):
        m = KOPF.match(zeilen[i])
        if not m:
            i += 1
            continue
        ein = len(m.group("ein").expandtabs(2))
        j = i + 1
        while j < len(zeilen):
            z = zeilen[j]
            if z.strip():
                if len(z) - len(z.lstrip()) <= ein or z.lstrip().startswith("deriving"):
                    break
            j += 1
        bereiche.append((i, j))
        i = j
    return bereiche


def zeile_von(code: str, pos: int) -> int:
    return code.count("\n", 0, pos) + 1


BOOL_DEFAULT = re.compile(r":\s*Bool\s*:=\s*(?:true|false)\b")
WERTUNG_STILL = re.compile(
    r":\s*(?:[\w.]*\.)?Wertung\s*:=\s*(?:(?:\.|(?:[\w.]*\.)?Wertung\.)(?:ja|nein)\b|(?:true|false)\b)"
)
# Projektion einer Wertung auf Bool: Vergleich mit `.ja`/`.nein` oder ein `match`-Zweig `| .ja => true`
PROJEKTION = re.compile(
    r"(?:(?:==|(?<![:<>!=])=)\s*(?:\.|(?:[\w.]*\.)?Wertung\.)(?:ja|nein)\b"
    r"|\|\s*(?:\.|(?:[\w.]*\.)?Wertung\.)(?:ja|nein|offen)\s*=>\s*(?:true|false)\b)"
)
DEF_KOPF = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|partial|unsafe)\s+)*def\s+([^\s(\[{:⟨]+)"
)
ERLAUBT_NAME = re.compile(r"festgestellt|feststehend|entschieden", re.I)


def kopf_von(text: str) -> str:
    """Kopf einer Definition: bis zum ersten `:=` oder `|`-Zweig außerhalb von Klammern (Voreinstellungen von
    Parametern `(x : Wertung := .offen)` stehen in Klammern und beenden den Kopf nicht)."""
    tiefe = 0
    for i, c in enumerate(text):
        if c in "([{⟨":
            tiefe += 1
        elif c in ")]}⟩":
            tiefe = max(tiefe - 1, 0)
        elif tiefe == 0 and (text.startswith(":=", i) or (c == "|" and text[:i].rstrip(" \t").endswith("\n"))):
            return text[:i]
        elif tiefe == 0 and text.startswith("where", i) and text[i - 1].isspace():
            return text[:i]
    return text


def pruefe_datei(pfad: Path):
    """Liefert (Bool-Defaults in structure, harte Fehler, Projektionen) für eine Datei."""
    src = pfad.read_text(encoding="utf-8")
    code = ohne_kommentare(src)
    zeilen = code.split("\n")
    bereiche = structure_bereiche(code)
    in_structure = [False] * (len(zeilen) + 1)
    for von, bis in bereiche:
        for k in range(von, bis):
            in_structure[k] = True

    # Zeilenanfänge für Positionsumrechnung
    starts = [0]
    for z in zeilen:
        starts.append(starts[-1] + len(z) + 1)

    def zeile_pos(pos: int) -> int:
        lo, hi = 0, len(starts) - 1
        while lo < hi - 1:
            mid = (lo + hi) // 2
            if starts[mid] <= pos:
                lo = mid
            else:
                hi = mid
        return lo  # 0-basiert

    bools = [zeile_pos(m.start()) + 1 for m in BOOL_DEFAULT.finditer(code) if in_structure[zeile_pos(m.start())]]

    # Klammertiefe an jeder Position (nur Binder-Klammern zählen: ( [ { ⟨ und ihre Gegenstücke)
    harte: list[tuple[int, str]] = []
    tiefe = 0
    letzt = 0
    for m in WERTUNG_STILL.finditer(code):
        tiefe += sum(code.count(o, letzt, m.start()) for o in "([{⟨") - sum(code.count(c, letzt, m.start()) for c in ")]}⟩")
        tiefe = max(tiefe, 0)
        letzt = m.start()
        z = zeile_pos(m.start())
        if in_structure[z] or tiefe > 0:
            harte.append((z + 1, " ".join(m.group(0).split())))

    # Warnung: def … : Bool mit Projektion einer Wertung
    proj: list[tuple[int, str]] = []
    k = 0
    while k < len(zeilen):
        dm = DEF_KOPF.match(zeilen[k])
        if not dm:
            k += 1
            continue
        j = k + 1
        while j < len(zeilen) and (not zeilen[j].strip() or zeilen[j][0] in " \t"):
            j += 1
        text = "\n".join(zeilen[k:j])
        if re.search(r":\s*Bool$", kopf_von(text).rstrip()) and PROJEKTION.search(text) \
                and not ERLAUBT_NAME.search(dm.group(1)):
            proj.append((k + 1, dm.group(1)))
        k = j
    return bools, harte, proj


def lies_bestand() -> dict[str, int]:
    if not BESTAND.is_file():
        return {}
    return {k: int(v) for k, v in json.loads(BESTAND.read_text(encoding="utf-8")).items()}


def schreibe_bestand(d: dict[str, int]) -> None:
    BESTAND.write_text(json.dumps(dict(sorted(d.items())), ensure_ascii=False, indent=1) + "\n", encoding="utf-8")


def main(argv: list[str]) -> int:
    modus = argv[0] if argv else ""
    if modus not in ("", "--aktualisieren", "--erzeugen"):
        print(f"unbekannte Option {modus}; erlaubt: --aktualisieren, --erzeugen")
        return 2
    zaehler: dict[str, int] = {}
    zeilen_je_datei: dict[str, list[int]] = {}
    fehler: list[str] = []
    projektionen: list[tuple[str, int, str]] = []
    harte_n = 0
    for f in sorted(LEAN_DIR.rglob("*.lean")):
        name = f.as_posix()
        bools, harte, proj = pruefe_datei(f)
        if bools:
            zaehler[name] = len(bools)
            zeilen_je_datei[name] = bools
        for z, text in harte:
            fehler.append(f"{name}:{z}: stille Wertung als Voreinstellung ({text}); nur `.offen` ist erlaubt (AGENTS.md 3.2)")
            harte_n += 1
        for z, n in proj:
            projektionen.append((name, z, n))

    if modus == "--erzeugen":
        if BESTAND.exists():
            print(f"{BESTAND} gibt es schon; --erzeugen legt nur neu an (Löschen ist ein bewusster Schritt, kein Senken)")
            return 1
        schreibe_bestand(zaehler)
        print(f"{BESTAND} angelegt: {sum(zaehler.values())} Felder in {len(zaehler)} Dateien")
        return 0

    bestand = lies_bestand()
    if not bestand and not BESTAND.is_file():
        fehler.append(f"{BESTAND} fehlt (einmalig `python3 verify/kernlogik.py --erzeugen`)")
    senkbar: dict[str, int] = {}
    for name, n in sorted(zaehler.items()):
        alt = bestand.get(name)
        stellen = ", ".join(str(z) for z in zeilen_je_datei[name][:8]) + (" …" if n > 8 else "")
        if alt is None:
            fehler.append(f"{name}: {n} neue stille `Bool := true/false`-Voreinstellung(en) in structure-Feldern "
                          f"(Zeilen {stellen}); die Datei steht nicht in {BESTAND}. {HILFE}")
        elif n > alt:
            fehler.append(f"{name}: {n} statt höchstens {alt} stille `Bool := true/false`-Voreinstellungen in "
                          f"structure-Feldern (Zeilen {stellen}). {HILFE}")
        elif n < alt:
            senkbar[name] = n
    for name, alt in sorted(bestand.items()):
        if name not in zaehler:
            senkbar[name] = 0

    if modus == "--aktualisieren":
        if fehler:
            print("Bestand wird nur gesenkt, nie erhöht; erst die Fehler beheben:")
            for z in fehler:
                print(z)
            return 1
        neu = {k: v for k, v in bestand.items() if k not in senkbar}
        neu.update({k: v for k, v in senkbar.items() if v > 0})
        schreibe_bestand(neu)
        print(f"{BESTAND} gesenkt: {sum(bestand.values())} -> {sum(neu.values())} Felder, {len(neu)} Dateien")
        return 0

    for z in fehler:
        print(z)
    if senkbar and not fehler:
        for name, n in sorted(senkbar.items()):
            print(f"Bestand kann gesenkt werden: {name} ({bestand[name]} -> {n})")
        print(f"  Liste neu schreiben: python3 verify/kernlogik.py --aktualisieren  (nur Senken, dann {BESTAND} mitcommitten)")
    elif senkbar:
        for name, n in sorted(senkbar.items()):
            print(f"Bestand kann gesenkt werden: {name} ({bestand[name]} -> {n}) (erst die Fehler beheben)")

    if projektionen:
        dateien = len({p[0] for p in projektionen})
        print(f"Warnung: {len(projektionen)} `def … : Bool` in {dateien} Dateien vergleichen eine Wertung mit `.ja`/`.nein`, "
              "ohne `Festgestellt`/`Feststehend`/`Entschieden` im Namen (`.offen` wird dort wohl still wie „nein“ behandelt; "
              "AGENTS.md 3.2). Kein Fehler. Die ersten zehn:")
        for name, z, n in projektionen[:10]:
            print(f"  {name}:{z}: {n}")
    print(f"Kernlogik: {sum(zaehler.values())} Bool-Voreinstellungen in structure-Feldern in {len(zaehler)} Dateien "
          f"(Bestand {sum(bestand.values())}), {harte_n} harte Verstöße, {len(projektionen)} Warnungen")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
