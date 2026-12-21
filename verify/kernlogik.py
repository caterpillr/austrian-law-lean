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
   Feldern (`verify/bool_defaults.json`) sowie riskante `Option … := none`-Voreinstellungen in `structure`-Feldern
   (`verify/option_defaults.json`, Issue #951, Sichtung `reviews/2026-12-16-option-none-sichtung.md`):
   `: Option Bool := none` (versteckte dreiwertige Wahrheitswerte) sowie Pflicht-Tatsachenfelder nach den als riskant
   gesichteten Feldnamen `ziel`, `geburt`, `begehrt`, `beginnGegen…` (`: Option … := none`), bei denen `none`
   still ein bestimmtes Ergebnis statt `offen` auslöst (#950, #951). Die Namen gelten als ganze Wörter eines
   camelCase-Feldnamens (`genanntesZiel`, `geburt`, `zielX` treffen; `geburtsort`, `geburtsjahr`, `zielgruppe` nicht).
   Zusätzlich deckelt eine Gesamt-Ratsche (`verify/option_alle.json`) ALLE `: Option … := none`-Felder in
   `structure`-Blöcken je Datei (alle gesichtet, `reviews/2026-12-16-option-none-sichtung.md`): kein Anstieg, ein
   neues Feld oder eine neue Datei muss bewusst eingetragen werden.
   Gezählt wird je Datei. Fehler, wenn eine Datei MEHR Treffer hat als gelistet oder wenn eine nicht gelistete Datei
   einen Treffer hat. Sinkt ein Zähler, meldet das Gate (ohne Fehler) „Bestand kann gesenkt werden“;
   `python3 verify/kernlogik.py --aktualisieren` schreibt die Listen dann neu (nur Senken, nie Erhöhen).
   Eine `structure` reicht von ihrer Kopfzeile bis zur nächsten Zeile mit gleicher oder kleinerer Einrückung
   (bei Spalte 0: bis zum nächsten `deriving`, `def`, `theorem`, … ) oder bis zu einer `deriving`-Zeile.
   Weitere Voreinstellungen anderer Art (`Nat := 0`, `Bool := (a && b)`) sind kein Fehler.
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
OPTION_BESTAND = Path("verify/option_defaults.json")
OPTION_ALLE_BESTAND = Path("verify/option_alle.json")
LEAN_DIR = Path("AustrianLawLean")
HILFE = (
    "Wertungen haben die Voreinstellung `.offen`, Tatsachen sind Pflichtfelder; Voreinstellungen gehören in eine "
    "ausdrückliche `muster`-/`beispiel`-Definition (AGENTS.md 3.2, Issues #618, #605, #637, #744)."
)
OPTION_HILFE = (
    "`Option Bool := none` (statt `Wertung := .offen` oder Pflichtfeld `Bool`) sowie riskante Pflicht-Tatsachenfelder "
    "(`ziel`, `geburt`, `begehrt`, `beginnGegen…` mit `: Option … := none`, #950, #951) gehören als Pflichtfeld "
    "oder `Wertung := .offen` modelliert."
)
OPTION_ALLE_HILFE = (
    "Jedes `Option … := none`-Feld muss gesichtet sein (reviews/2026-12-16-option-none-sichtung.md: `none` ist ein echter "
    "Wert wie „nie/nicht vorhanden“, kein still angenommener Ausgang einer Pflichtangabe); sonst Pflichtfeld oder "
    "`Wertung := .offen`. Ein bewusst gesichtetes neues Feld trägt man von Hand in verify/option_alle.json ein."
)

# --- Kommentare und Zeichenketten entfernen (Zeilenzahl und Spalten bleiben erhalten) -------------------------------


_TOKEN = re.compile(r"/-|--|\"|'")
_BLOCK_TOKEN = re.compile(r"/-|-/")
_ZEICHENKETTE = re.compile(r'(?:\\.|[^"\\]|\\\Z)*("?)', re.S)   # Rest einer Zeichenkette nach dem ersten `"`; Gruppe 1: das schließende `"`
_ZEICHENLITERAL = re.compile(r"'(?:\\.|[^\\'\n])'")


def _leer(text: str) -> str:
    """Jedes Zeichen außer dem Zeilenumbruch wird zu einem Leerzeichen."""
    return " " * len(text) if "\n" not in text else "\n".join([" " * len(z) for z in text.split("\n")])


def ohne_kommentare(src: str) -> str:
    """Ersetzt Kommentare (`--`, `/- -/` verschachtelt) und Inhalte von Zeichenketten durch Leerzeichen.

    Zeilenumbrüche bleiben, damit Zeilennummern stimmen. Arbeitet von Zeichen zu Zeichen wie ein Lexer, springt aber mit
    regulären Ausdrücken von Anfang zu Anfang (die Datei wird nicht Zeichen für Zeichen durchlaufen)."""
    out: list[str] = []
    i, n = 0, len(src)
    while i < n:
        m = _TOKEN.search(src, i)
        if m is None:
            out.append(src[i:])
            break
        j = m.start()
        out.append(src[i:j])
        tok = m.group(0)
        if tok == "/-":
            out.append("  ")
            tiefe = 1  # Tiefe verschachtelter Blockkommentare
            i = j + 2
            while tiefe > 0 and i < n:
                mb = _BLOCK_TOKEN.search(src, i)
                if mb is None:
                    out.append(_leer(src[i:]))
                    i = n
                    break
                out.append(_leer(src[i:mb.start()]))
                out.append("  ")
                tiefe += 1 if mb.group(0) == "/-" else -1
                i = mb.end()
        elif tok == "--":
            k = src.find("\n", j)
            if k < 0:
                k = n
            out.append(" " * (k - j))
            i = k
        elif tok == '"':
            out.append('"')
            ms = _ZEICHENKETTE.match(src, j + 1)
            ende = ms.end()
            geschlossen = ms.group(1) == '"'
            out.append(_leer(src[j + 1:ende - 1 if geschlossen else ende]))
            if geschlossen:
                out.append('"')
            i = ende
        elif (j == 0 or not (src[j - 1].isalnum() or src[j - 1] in "_'")) and (ml := _ZEICHENLITERAL.match(src[j:j + 4])):
            # Zeichenliteral wie '"' oder '\n' (nicht der Apostroph in x')
            out.append(" " * len(ml.group(0)))
            i = j + len(ml.group(0))
        else:
            out.append("'")
            i = j + 1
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
        m = KOPF.match(zeilen[i]) if ("structure" in zeilen[i] or "class" in zeilen[i]) else None   # schneller Vorfilter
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
# Umbrüche und Leerraum vor/nach `:=` sowie `.none` und `Option.none` zählen mit (kein Umgehen per Schreibweise)
NONE_WERT = r"(?:Option\s*\.\s*|\.\s*)?none\b"
OPTION_NONE = re.compile(r"(?P<feld>\w+)\s*:\s*Option\b[^:=]*:=\s*" + NONE_WERT)
_OPTION_ANKER = re.compile(r":\s*Option\b")


def option_none_treffer(code: str):
    """Dieselben Treffer wie `OPTION_NONE.finditer(code)`, ohne den Ausdruck an jedem Wort anzusetzen (das kostete die Hälfte
    der Laufzeit): Jeder Treffer enthält `: Option`; von dort geht es zurück zum Feldnamen und der ganze Ausdruck wird dort angelegt."""
    ende = 0
    for anker in _OPTION_ANKER.finditer(code):
        q = anker.start()
        while q > 0 and code[q - 1].isspace():
            q -= 1
        r = q
        while r > 0 and (code[r - 1].isalnum() or code[r - 1] == "_"):
            r -= 1
        if r == q or r < ende:
            continue
        m = OPTION_NONE.match(code, r)
        if m:
            ende = m.end()
            yield m


OPTION_BOOL_NONE = re.compile(r":\s*Option\s+\(?\s*Bool\s*\)?\s*:=\s*" + NONE_WERT)
# Namen riskanter Pflicht-Tatsachenfelder als ganze Wörter des camelCase-Namens (kein Teilstring: `geburtsort`,
# `geburtsjahr`, `zielgruppe` sind keine Treffer); `beginnGegen…` als Wortfolge `beginn`, `gegen`.
RISIKO_WOERTER = {"ziel", "geburt", "begehrt"}
WORT = re.compile(r"[A-ZÄÖÜ]?[a-zäöüß0-9]+|[A-ZÄÖÜ]+(?![a-zäöüß])")


def ist_risikofeld(name: str) -> bool:
    woerter = [w.lower() for w in WORT.findall(name.replace("_", " "))]
    if any(w in RISIKO_WOERTER for w in woerter):
        return True
    return any(a == "beginn" and b == "gegen" for a, b in zip(woerter, woerter[1:]))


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

    option_alle: list[int] = []
    option_risiko: list[int] = []
    for m in option_none_treffer(code):
        z = zeile_pos(m.start())
        if not in_structure[z]:
            continue
        option_alle.append(z + 1)
        if OPTION_BOOL_NONE.search(m.group(0)) or ist_risikofeld(m.group("feld")):
            option_risiko.append(z + 1)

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
        dm = DEF_KOPF.match(zeilen[k]) if "def" in zeilen[k] else None   # schneller Vorfilter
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
    return bools, harte, proj, option_risiko, option_alle


def lies_bestand(pfad: Path = BESTAND) -> dict[str, int]:
    if not pfad.is_file():
        return {}
    return {k: int(v) for k, v in json.loads(pfad.read_text(encoding="utf-8")).items()}


def schreibe_bestand(d: dict[str, int], pfad: Path = BESTAND) -> None:
    pfad.write_text(json.dumps(dict(sorted(d.items())), ensure_ascii=False, indent=1) + "\n", encoding="utf-8")


def _pruefe_ratchet(
    zaehler: dict[str, int],
    zeilen_je_datei: dict[str, list[int]],
    bestand: dict[str, int],
    pfad: Path,
    art: str,
    hilfe: str,
) -> tuple[list[str], dict[str, int]]:
    fehler: list[str] = []
    senkbar: dict[str, int] = {}
    if not bestand and not pfad.is_file():
        fehler.append(f"{pfad} fehlt (einmalig `python3 verify/kernlogik.py --erzeugen`)")
    for name, n in sorted(zaehler.items()):
        alt = bestand.get(name)
        stellen = ", ".join(str(z) for z in zeilen_je_datei[name][:8]) + (" …" if n > 8 else "")
        if alt is None:
            fehler.append(f"{name}: {n} neue stille {art} in structure-Feldern "
                          f"(Zeilen {stellen}); die Datei steht nicht in {pfad}. {hilfe}")
        elif n > alt:
            fehler.append(f"{name}: {n} statt höchstens {alt} stille {art} in "
                          f"structure-Feldern (Zeilen {stellen}). {hilfe}")
        elif n < alt:
            senkbar[name] = n
    for name, alt in sorted(bestand.items()):
        if name not in zaehler:
            senkbar[name] = 0
    return fehler, senkbar


def main(argv: list[str]) -> int:
    modus = argv[0] if argv else ""
    if modus not in ("", "--aktualisieren", "--erzeugen"):
        print(f"unbekannte Option {modus}; erlaubt: --aktualisieren, --erzeugen")
        return 2
    zaehler: dict[str, int] = {}
    zeilen_je_datei: dict[str, list[int]] = {}
    opt_zaehler: dict[str, int] = {}
    opt_zeilen_je_datei: dict[str, list[int]] = {}
    alle_zaehler: dict[str, int] = {}
    alle_zeilen_je_datei: dict[str, list[int]] = {}
    fehler: list[str] = []
    projektionen: list[tuple[str, int, str]] = []
    harte_n = 0
    for f in sorted(LEAN_DIR.rglob("*.lean")):
        name = f.as_posix()
        bools, harte, proj, opt_risiko, opt_alle = pruefe_datei(f)
        if bools:
            zaehler[name] = len(bools)
            zeilen_je_datei[name] = bools
        if opt_risiko:
            opt_zaehler[name] = len(opt_risiko)
            opt_zeilen_je_datei[name] = opt_risiko
        if opt_alle:
            alle_zaehler[name] = len(opt_alle)
            alle_zeilen_je_datei[name] = opt_alle
        for z, text in harte:
            fehler.append(f"{name}:{z}: stille Wertung als Voreinstellung ({text}); nur `.offen` ist erlaubt (AGENTS.md 3.2)")
            harte_n += 1
        for z, n in proj:
            projektionen.append((name, z, n))

    if modus == "--erzeugen":
        erzeugt = False
        if not BESTAND.exists():
            schreibe_bestand(zaehler, BESTAND)
            print(f"{BESTAND} angelegt: {sum(zaehler.values())} Felder in {len(zaehler)} Dateien")
            erzeugt = True
        if not OPTION_BESTAND.exists():
            schreibe_bestand(opt_zaehler, OPTION_BESTAND)
            print(f"{OPTION_BESTAND} angelegt: {sum(opt_zaehler.values())} Felder in {len(opt_zaehler)} Dateien")
            erzeugt = True
        if not OPTION_ALLE_BESTAND.exists():
            schreibe_bestand(alle_zaehler, OPTION_ALLE_BESTAND)
            print(f"{OPTION_ALLE_BESTAND} angelegt: {sum(alle_zaehler.values())} Felder in {len(alle_zaehler)} Dateien")
            erzeugt = True
        if not erzeugt:
            print(f"{BESTAND}, {OPTION_BESTAND} und {OPTION_ALLE_BESTAND} gibt es schon; --erzeugen legt nur neu an (Löschen ist ein bewusster Schritt, kein Senken)")
            return 1
        return 0

    bestand = lies_bestand(BESTAND)
    opt_bestand = lies_bestand(OPTION_BESTAND)
    alle_bestand = lies_bestand(OPTION_ALLE_BESTAND)

    b_fehler, senkbar = _pruefe_ratchet(
        zaehler, zeilen_je_datei, bestand, BESTAND, "`Bool := true/false`-Voreinstellung(en)", HILFE
    )
    o_fehler, opt_senkbar = _pruefe_ratchet(
        opt_zaehler, opt_zeilen_je_datei, opt_bestand, OPTION_BESTAND,
        "`Option … := none`-Voreinstellung(en) (Option Bool oder Risikofeld)", OPTION_HILFE
    )
    a_fehler, alle_senkbar = _pruefe_ratchet(
        alle_zaehler, alle_zeilen_je_datei, alle_bestand, OPTION_ALLE_BESTAND,
        "`Option … := none`-Voreinstellung(en) (Gesamt-Ratsche)", OPTION_ALLE_HILFE
    )
    fehler.extend(b_fehler)
    fehler.extend(o_fehler)
    fehler.extend(a_fehler)

    if modus == "--aktualisieren":
        if fehler:
            print("Bestand wird nur gesenkt, nie erhöht; erst die Fehler beheben:")
            for z in fehler:
                print(z)
            return 1
        if senkbar:
            neu = {k: v for k, v in bestand.items() if k not in senkbar}
            neu.update({k: v for k, v in senkbar.items() if v > 0})
            schreibe_bestand(neu, BESTAND)
            print(f"{BESTAND} gesenkt: {sum(bestand.values())} -> {sum(neu.values())} Felder, {len(neu)} Dateien")
        if opt_senkbar:
            neu_o = {k: v for k, v in opt_bestand.items() if k not in opt_senkbar}
            neu_o.update({k: v for k, v in opt_senkbar.items() if v > 0})
            schreibe_bestand(neu_o, OPTION_BESTAND)
            print(f"{OPTION_BESTAND} gesenkt: {sum(opt_bestand.values())} -> {sum(neu_o.values())} Felder, {len(neu_o)} Dateien")
        if alle_senkbar:
            neu_a = {k: v for k, v in alle_bestand.items() if k not in alle_senkbar}
            neu_a.update({k: v for k, v in alle_senkbar.items() if v > 0})
            schreibe_bestand(neu_a, OPTION_ALLE_BESTAND)
            print(f"{OPTION_ALLE_BESTAND} gesenkt: {sum(alle_bestand.values())} -> {sum(neu_a.values())} Felder, {len(neu_a)} Dateien")
        if not senkbar and not opt_senkbar and not alle_senkbar:
            print("Kein Bestand zu senken.")
        return 0

    for z in fehler:
        print(z)
    if (senkbar or opt_senkbar or alle_senkbar) and not fehler:
        for name, n in sorted(senkbar.items()):
            print(f"Bestand kann gesenkt werden ({BESTAND}): {name} ({bestand[name]} -> {n})")
        for name, n in sorted(opt_senkbar.items()):
            print(f"Bestand kann gesenkt werden ({OPTION_BESTAND}): {name} ({opt_bestand[name]} -> {n})")
        for name, n in sorted(alle_senkbar.items()):
            print(f"Bestand kann gesenkt werden ({OPTION_ALLE_BESTAND}): {name} ({alle_bestand[name]} -> {n})")
        print(f"  Listen neu schreiben: python3 verify/kernlogik.py --aktualisieren  (nur Senken, dann geänderte Bestandsdatei mitcommitten)")
    elif senkbar or opt_senkbar or alle_senkbar:
        for name, n in sorted(senkbar.items()):
            print(f"Bestand kann gesenkt werden ({BESTAND}): {name} ({bestand[name]} -> {n}) (erst die Fehler beheben)")
        for name, n in sorted(opt_senkbar.items()):
            print(f"Bestand kann gesenkt werden ({OPTION_BESTAND}): {name} ({opt_bestand[name]} -> {n}) (erst die Fehler beheben)")
        for name, n in sorted(alle_senkbar.items()):
            print(f"Bestand kann gesenkt werden ({OPTION_ALLE_BESTAND}): {name} ({alle_bestand[name]} -> {n}) (erst die Fehler beheben)")

    if projektionen:
        dateien = len({p[0] for p in projektionen})
        print(f"Warnung: {len(projektionen)} `def … : Bool` in {dateien} Dateien vergleichen eine Wertung mit `.ja`/`.nein`, "
              "ohne `Festgestellt`/`Feststehend`/`Entschieden` im Namen (`.offen` wird dort wohl still wie „nein“ behandelt; "
              "AGENTS.md 3.2). Kein Fehler. Die ersten zehn:")
        for name, z, n in projektionen[:10]:
            print(f"  {name}:{z}: {n}")
    print(f"Kernlogik: {sum(zaehler.values())} Bool-Voreinstellungen in structure-Feldern in {len(zaehler)} Dateien "
          f"(Bestand {sum(bestand.values())}), "
          f"{sum(opt_zaehler.values())} Risiko-Option-none-Felder in {len(opt_zaehler)} Dateien "
          f"(Bestand {sum(opt_bestand.values())}); alle Option-none-Felder {sum(alle_zaehler.values())} in {len(alle_zaehler)} Dateien "
          f"(Bestand {sum(alle_bestand.values())}), "
          f"{harte_n} harte Verstöße, {len(projektionen)} Warnungen")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
