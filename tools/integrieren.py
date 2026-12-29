#!/usr/bin/env python3
"""Pflegt ein fertiges Arbeitspaket in die gemeinsamen Dateien ein.

Aufruf (aus dem Repo-Wurzelverzeichnis):

    python3 tools/integrieren.py paket/AP06.json [AustrianLawLean/Fragen/Nachbarn.lean …]

Subagenten, die parallel an verschiedenen Paketen arbeiten, ändern nur ihre eigenen neuen Dateien
und beschreiben alles Gemeinsame in einer Übergabedatei `paket/APnn.json` (Format unten, „Format der Übergabedatei“).
Dieses Skript übernimmt daraus:

* `normen` und `judikatur` in den Stand `stand/` (doppelte Einträge werden zusammengeführt; `tools/stand_daten.py`),
* `readme`-Zeilen der Modultabelle in die Köpfe ihrer Module (`-- Modultabelle: …`, wenn dort noch keine steht); danach
  erzeugt `tools/module_erzeugen.py` `AustrianLawLean.lean` (alle Dateien unter `AustrianLawLean/`) und `site/module.md`,
* im PLAN die Zeile des Pakets als erledigt markieren (mit `offen`),
* `befund` als Punkt auf der Seite „Befunde“ (`site/beitraege/befunde/AP<nn>.md`, Abschnitt „Neu, noch nicht eingeordnet“).

Danach meldet es zitierte Dokumentnummern, die noch im Stand (`stand/`) fehlen.

Pakete in eigenen Worktrees brauchen keine Übergabedatei mehr (seit 16. 12. 2026): Der Stand mergt je Eintrag
(`stand/`, Merge-Treiber), `AustrianLawLean.lean` und `site/module.md` sind erzeugt (Merge-Treiber `merge=erzeugt`,
danach `python3 tools/module_erzeugen.py`).

    python3 tools/integrieren.py --trocken paket/AP06.json
        # zeigt, was das Einpflegen ändern würde, ohne zu schreiben (Exit 1, wenn etwas fehlt)
    python3 tools/integrieren.py [--trocken] --entfalten
        # Einträge, die früher fälschlich als ältere Fassung gefaltet wurden (gleiche Bezeichnung, anderes
        # Änderungsgesetz, etwa ABGB „Art. 10“), wieder als eigene Einträge; danach ris.py stand --hash-nachtragen
    python3 tools/integrieren.py [--trocken] --eintraege AustrianLawLean/StGB/Weisungen.lean […]
        # legt für jede Bestimmung der „Fassung:“-Zeile („§ 51 (`NOR40250135`)“, Gesetzesnummer im selben Absatz) den
        # Eintrag in stand/ an oder ergänzt `dateien`; den Hash trägt danach ris.py stand --hash-nachtragen nach
    python3 tools/integrieren.py --nach-merge
        # nach `git merge` (auch mit Konflikten), vor allem für Branches von vor der Umstellung, in beiden Richtungen
        # (alter Branch in main oder main in den alten Branch):
        # stand/ behalten, wenn der Merge-Treiber nachweislich jede beidseitig geänderte Datei gemergt hat, sonst die
        # Änderungen des Branches je Eintrag nachmergen (auch aus einem alten stand.json; tools/stand_daten.py
        # nachmergen); bei echten Konflikten Abbruch. Ein Branch mit von Hand gepflegter site/module.md oder
        # Übergabedateien: seine Tabellenzeilen und Änderungen dreiseitig in die Modulköpfe, sein Fließtext nach
        # site/module-text.md, uebergaben/ entfernt. Dann AustrianLawLean.lean und site/module.md erzeugen, `git add`.

Das Einpflegen ist idempotent und von der Reihenfolge der Pakete unabhängig (gleiche Einträge werden zusammengeführt).

**Format der Übergabedatei:**

    {
      "ap": 7,
      "titel": "Immobilienkauf, Grundbuch & Nebenkosten",
      "normen": [
        {"kurz": "GBG 1955", "gesetzesnummer": "10001941", "art": "§", "nummer": "32",
         "dokumentnummer": "NOR…", "dateien": ["AustrianLawLean/GBG/Eintragung.lean"]}
      ],
      "judikatur": [
        {"norm": "GBG 1955 §32", "gericht": "Justiz", "dateien": ["AustrianLawLean/GBG/Eintragung.lean"]}
      ],
      "befund": "**Kurzer Titel.** Ein bis zwei Sätze für die Startseite: der interessanteste Befund des Pakets, verständlich formuliert.",
      "commit": "Commit-Nachricht auf Deutsch: erste Zeile ≤ 72 Zeichen, Leerzeile, dann was formalisiert ist und welche Befunde.",
      "offen": "Was vom Paket offen bleibt (für PLAN.md).",
      "hinweise": "Nötige Änderungen an fremden Dateien, Zweifel, Auffälligkeiten im RIS."
    }

    * `normen`: **jede** Dokumentnummer, die in deinen Dateien vorkommt, genau ein Eintrag. `kurz` ist
      die Abkürzung aus dem RIS (Feld `Abkuerzung`, z. B. „GBG“; steht schon ein Eintrag desselben
      Gesetzes in `stand/`, nimm dessen `kurz`), `gesetzesnummer` aus dem RIS, für Landesrecht
      zusätzlich `"land": "Wien"`. Optional `"notiz"` (etwa „nur Abs 2 zitiert“), `"bekannt"` (Liste der
      Dokumentnummern schon kundgemachter künftiger Fassungen) und `"historisch"` (Liste der
      Dokumentnummern älterer Fassungen, die du zum Vergleich zitierst). Eine Norm steht nur einmal in
      `normen`, mit der geltenden Fassung als `dokumentnummer`.
    * `judikatur`: je Norm, zu der du Rechtsprechung zitierst, ein Eintrag (Gericht `Justiz`, `Vwgh`,
      `Vfgh`).
    * Die Zeile für die Tabelle der Module (`site/module.md`) steht nicht in der Übergabedatei, sondern in deinem Modul,
      direkt unter dem Modulkopf: ``-- Modultabelle: §§ 4, 8, 9, 26, 31, 32 GBG, OGH RS… | `satz_a`, `satz_b` `` (Spalte
      „Bestimmungen“, ` | `, Spalte „Beispiele für Sätze“), eine je Modul, Fall oder Prüfung (Fragen-Dateien brauchen
      keine). `AustrianLawLean.lean` und `site/module.md` erzeugt der Hauptagent daraus (`tools/module_erzeugen.py`).
      Ein altes Feld `readme` übernimmt `tools/integrieren.py` noch in die Köpfe.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT / "tools") not in sys.path:
    sys.path.insert(0, str(ROOT / "tools"))
import module_erzeugen  # noqa: E402
import stand_daten  # noqa: E402
import uebersicht_beitraege  # noqa: E402


TROCKEN = False
STAND = "stand"   # Verzeichnis des Rechtsstands (tools/stand_daten.py)
ERZEUGT = (module_erzeugen.WURZEL, module_erzeugen.TABELLE)   # erzeugt aus den Modulen (tools/module_erzeugen.py)


def _gleich_bezeichnet_mehrmals(n: dict, paket: dict) -> bool:
    """Gibt es die Bezeichnung von `n` im Gesetz mehrmals (Übergangsbestimmungen verschiedener Änderungsgesetze, etwa
    „Art. 10“ beim ABGB)? Dann ist ein Eintrag mit anderer Dokumentnummer eine eigene Norm, keine ältere Fassung.
    Belege (offline): die Gesamtfassung im Zwischenspeicher hat die Bezeichnung mehrmals, oder die Übergabe selbst führt
    sie mit mehreren Dokumentnummern."""
    sys.path.insert(0, str(ROOT / "tools"))
    import saetze  # noqa: E402
    pid = saetze.pid_fuer(n.get("art", ""), str(n.get("nummer", "")))
    im_paket = {x.get("dokumentnummer") for x in paket.get("normen", [])
                if x.get("gesetzesnummer") == n.get("gesetzesnummer") and x.get("land") == n.get("land")
                and saetze.pid_fuer(x.get("art", ""), str(x.get("nummer", ""))) == pid}
    if len(im_paket) > 1:
        return True
    if n.get("land") or not n.get("gesetzesnummer"):
        return False
    return sum(1 for p_, _ in saetze.gf_bloecke(n["gesetzesnummer"]) if p_ == pid) > 1


def stand_mergen(paket: dict) -> None:
    s = stand_daten.laden(ROOT)
    for n in paket.get("normen", []):
        alt = next((x for x in s["normen"] if x.get("dokumentnummer") == n.get("dokumentnummer")
                    or n.get("dokumentnummer") in x.get("historisch", [])), None)
        mehrmals = _gleich_bezeichnet_mehrmals(n, paket)
        if alt is not None and alt.get("dokumentnummer") != n.get("dokumentnummer") and mehrmals:
            # früher fälschlich als ältere Fassung gefaltet: wieder ein eigener Eintrag
            alt["historisch"] = [x for x in alt["historisch"] if x != n.get("dokumentnummer")]
            if not alt["historisch"]:
                del alt["historisch"]
            print(f"HINWEIS: {n['dokumentnummer']} war als historisch zu {alt.get('dokumentnummer')} eingetragen; "
                  f"die Bezeichnung {n.get('art')} {n.get('nummer')} gibt es mehrmals, jetzt eigener Eintrag")
            alt = None
        if alt is None and not mehrmals:
            alt = next((x for x in s["normen"]
                        if x.get("gesetzesnummer") == n.get("gesetzesnummer") and x.get("land") == n.get("land")
                        and x.get("art") == n.get("art") and x.get("nummer") == n.get("nummer")), None)
        if isinstance(n.get("bekannt"), str):
            n["bekannt"] = [n["bekannt"]]
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(n.get("dateien", [])))
            for k, v in n.items():  # fehlende Felder (Hash nachgetragen, Kurzname …) übernehmen
                if k in ("dateien", "bekannt", "historisch", "dokumentnummer"):
                    continue
                if k not in alt or alt[k] in (None, "", []):
                    alt[k] = v
            if n.get("hash") and alt.get("hash") != n["hash"] and n.get("hash_stand", "") > alt.get("hash_stand", ""):
                for k in ("hash", "hash_art", "hash_stand"):
                    if k in n:
                        alt[k] = n[k]
                print(f"HINWEIS: neuerer Hash für {n.get('dokumentnummer')} übernommen ({n.get('hash_stand')})")
            for k in ("bekannt", "historisch"):
                if n.get(k):
                    alt[k] = sorted(set(alt.get(k, [])) | set(n[k]))
            if n.get("dokumentnummer") and n["dokumentnummer"] != alt.get("dokumentnummer") \
                    and n["dokumentnummer"] not in alt.get("historisch", []):
                # zweite Fassung derselben Norm (meist eine Altfassung zum Vergleich)
                alt["historisch"] = sorted(set(alt.get("historisch", [])) | {n["dokumentnummer"]})
                print(f"HINWEIS: {n['dokumentnummer']} als historisch zu {alt.get('dokumentnummer')} "
                      f"({n.get('kurz')} {n.get('art')} {n.get('nummer')}) eingetragen; Notiz prüfen")
        else:
            s["normen"].append(n)
    for j in paket.get("judikatur", []):
        alt = next((x for x in s["judikatur"] if x["norm"] == j["norm"] and x["gericht"] == j["gericht"]), None)
        if alt:
            alt["dateien"] = sorted(set(alt.get("dateien", [])) | set(j.get("dateien", [])))
        else:
            s["judikatur"].append({"gesichtet": [], **j})
    if TROCKEN:
        return
    stand_daten.speichern(s, ROOT)


FASSUNG_BEST = re.compile(r"(§|Art\.?(?:\s*\d+[a-z]*\s*§)?|Anl(?:age|\.)?)\s*(\d+[a-z]*)\s*\(`(NOR\d{8})`\)")


def indizes_ergaenzen() -> None:
    """Nach dem Anlegen von Einträgen: RIS-Indizes für neu angelegte Gesetze holen (`ris.indizes_ergaenzen`; ohne Netz nur
    ein Hinweis). Nicht in `stand_mergen`/`eintraege` selbst, damit deren Tests offline bleiben."""
    if TROCKEN:
        return
    sys.path.insert(0, str(ROOT / "tools"))
    import ris  # noqa: E402
    ris.indizes_ergaenzen(str(ROOT))


def eintraege(module: list[str]) -> int:
    """Einträge im Stand (`stand/`) aus den „Fassung:“-Zeilen der Module (Bund): neue Bestimmungen anlegen, `dateien` ergänzen.
    Kurzname aus vorhandenen Einträgen derselben Gesetzesnummer. Danach `ris.py stand --hash-nachtragen --gesetz KURZ`."""
    s = stand_daten.laden(ROOT)
    kurz_zu = {n["gesetzesnummer"]: n["kurz"] for n in s["normen"] if n.get("kurz") and n.get("gesetzesnummer")
               and not n.get("land")}
    normen, rc = [], 0
    for f in module:
        rel = Path(f).resolve().relative_to(ROOT).as_posix() if Path(f).is_absolute() else f
        src = (ROOT / rel).read_text(encoding="utf-8")
        m = re.search(r"^Fassung:.*?(?=\n\s*\n)", src, re.M | re.S)
        if not m:
            print(f"{rel}: keine Zeile „Fassung:“", file=sys.stderr)
            rc = 1
            continue
        g = re.findall(r"Gesetzesnummer[^`\n]{0,20}`(\d{8})`", m.group(0))
        if len(g) != 1 or g[0] not in kurz_zu:
            print(f"{rel}: Gesetzesnummer {'unbekannt' if g else 'fehlt'} ({', '.join(g) or '–'}); Eintrag von Hand anlegen",
                  file=sys.stderr)
            rc = 1
            continue
        for art, nummer, nor in FASSUNG_BEST.findall(m.group(0)):
            art = re.sub(r"\s+", " ", art.strip())
            art = "Art." if art in ("Art", "Art.") else ("Anl." if art.startswith("Anl") else art.replace("Art ", "Art. "))
            normen.append({"kurz": kurz_zu[g[0]], "gesetzesnummer": g[0], "art": art, "nummer": nummer,
                           "dokumentnummer": nor, "dateien": [rel]})
    vorher = {n.get("dokumentnummer") for n in s["normen"]}
    paket = {"normen": normen}
    if TROCKEN:
        for n in normen:
            print(f"(trocken) {'neu' if n['dokumentnummer'] not in vorher else 'dateien'}: {n['kurz']} {n['art']} "
                  f"{n['nummer']} ({n['dokumentnummer']}) {n['dateien'][0]}")
        return rc
    stand_mergen(paket)
    neu = [n for n in normen if n["dokumentnummer"] not in vorher]
    print(f"{len(normen)} Bestimmungen aus {len(module)} Modul(en), {len(neu)} neu in stand/"
          + (f"; jetzt python3 tools/ris.py stand --hash-nachtragen --gesetz {neu[0]['kurz']}" if neu else ""))
    return rc


def entfalten() -> int:
    """Macht Einträge wieder eigenständig, die früher fälschlich als ältere Fassung (`historisch`) gefaltet wurden: eine
    Dokumentnummer unter `historisch`, deren Bezeichnung die Gesamtfassung im Zwischenspeicher mehrmals hat (etwa „Art. 10“
    beim ABGB aus zwei Änderungsgesetzen). Der neue Eintrag bekommt die Dateien, die die Dokumentnummer nennen; den Hash
    trägt danach `python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>` nach (über die Dokumentnummer)."""
    sys.path.insert(0, str(ROOT / "tools"))
    import saetze  # noqa: E402
    s = stand_daten.laden(ROOT)
    lean = {f.relative_to(ROOT).as_posix(): f.read_text(encoding="utf-8") for f in (ROOT / "AustrianLawLean").rglob("*.lean")}
    neu = []
    for n in s["normen"]:
        if not n.get("historisch") or n.get("land") or not n.get("gesetzesnummer"):
            continue
        pid = saetze.pid_fuer(n.get("art", ""), str(n.get("nummer", "")))
        if sum(1 for p_, _ in saetze.gf_bloecke(n["gesetzesnummer"]) if p_ == pid) < 2:
            continue
        for h in list(n["historisch"]):
            if any(x.get("dokumentnummer") == h for x in s["normen"]):
                continue
            dateien = sorted(f for f, src in lean.items() if h in src)
            e = {k: n[k] for k in ("kurz", "gesetzesnummer", "art", "nummer") if k in n}
            e.update({"dokumentnummer": h, "dateien": dateien})
            neu.append(e)
            n["historisch"].remove(h)
            print(f"entfaltet: {h} ({n.get('kurz')} {n.get('art')} {n.get('nummer')}) war historisch zu {n['dokumentnummer']}; "
                  f"eigener Eintrag, Dateien: {', '.join(dateien) or 'keine'}")
        if not n["historisch"]:
            del n["historisch"]
    if neu and not TROCKEN:
        s["normen"] += neu
        stand_daten.speichern(s, ROOT)
    print(f"{'(trocken) ' if TROCKEN else ''}{len(neu)} Einträge entfaltet"
          + ("; jetzt python3 tools/ris.py stand --hash-nachtragen --gesetz <KURZ>" if neu else ""))
    return 0


def importe(dateien: list[str]) -> list[str]:
    """Meldet fehlende Dateien; die Importe erzeugt `tools/module_erzeugen.py` aus dem Verzeichnisbaum. Gibt die Module
    zurück, die `AustrianLawLean.lean` danach neu importiert."""
    for f in sorted(set(dateien)):
        if not (ROOT / f).exists():
            print("FEHLT (Datei):", f)
    vorher = set(re.findall(r"^import (\S+)$", (ROOT / module_erzeugen.WURZEL).read_text(encoding="utf-8"), re.M))
    nachher = set(re.findall(r"^import (\S+)$", module_erzeugen.wurzel_text(ROOT), re.M))
    return sorted(nachher - vorher)


def readme(zeilen: list[str]) -> list[str]:
    """Tabellenzeilen (Feld `readme` der Paketdatei) in die Köpfe ihrer Module (`-- Modultabelle: …`), wenn dort noch keine
    steht; `site/module.md` wird danach erzeugt."""
    if TROCKEN:
        return [z for z in zeilen if (t := module_erzeugen._traeger(z, ROOT)) is None
                or module_erzeugen.zeile_aus_kopf(t, (ROOT / t).read_text(encoding="utf-8")) is None]
    geschrieben, meldungen = module_erzeugen.uebernehmen(zeilen, ROOT)
    for m in meldungen:
        print("HINWEIS:", m)
    return geschrieben


def plan(paket: dict, dateien: list[str]) -> None:
    if "ap" not in paket:
        return  # Übergabe eines Pakets ohne AP-Nummer (z. B. ABGB-Pakete): PLAN pflegt der Hauptagent
    p = ROOT / "PLAN.md"
    t = p.read_text(encoding="utf-8")
    m = re.search(rf"^- \*\*(AP {paket['ap']} — [^\n]*?:)\*\*", t, re.M)
    if not m:
        print("PLAN: Zeile nicht gefunden oder schon erledigt")
        return
    liste = ", ".join(f"`{d.removeprefix('AustrianLawLean/')}`" for d in dateien)
    offen = f" Offen: {paket['offen']}" if paket.get("offen") else ""
    neu = f"- ~~**{m.group(1)}**~~ Erledigt ({liste}).{offen} *Ursprünglicher Plan:*"
    p.write_text(t[:m.start()] + neu + t[m.end():], encoding="utf-8")


def befund(text: str, ap: str) -> None:
    """Legt den Befund des Pakets als Beitrag ab (`site/beitraege/befunde/AP<nn>.md`, Überschrift „Neu, noch nicht
    eingeordnet“; zum späteren Einordnen in die Themengruppen). So ändern zwei Pakete nie dieselbe Datei."""
    if not text:
        return
    if text in uebersicht_beitraege.lies(ROOT, "site/befunde.md"):
        return
    p = ROOT / uebersicht_beitraege.ORDNER / "befunde" / f"AP{ap}.md"
    p.parent.mkdir(parents=True, exist_ok=True)
    t = p.read_text(encoding="utf-8") if p.is_file() else uebersicht_beitraege.NEU + "\n"
    p.write_text(t + f"- {text}\n", encoding="utf-8")


def fehlende_nummern(dateien: list[str]) -> list[str]:
    stand = stand_daten.text(ROOT)
    nummern = set()
    for f in dateien:
        if (ROOT / f).exists():
            nummern |= set(re.findall(r"(?:NOR|L[A-Z]{2})[0-9]{5,}", (ROOT / f).read_text(encoding="utf-8")))
    return sorted(n for n in nummern if f'"{n}"' not in stand)


def grundrechte_hinweis(dateien: list[str]) -> None:
    """Nur ein Hinweis (ändert nichts, beeinflusst den Rückgabewert nicht): neue Dateien in den Grundrechte-Verzeichnissen,
    die die Karte `site/grundrechte.json` noch nicht kennt."""
    try:
        sys.path.insert(0, str(ROOT / "tools"))
        import grundrechte_karte
        fehlen = grundrechte_karte.unbekannte_dateien(dateien)
    except Exception as e:  # die Karte ist optional
        print("HINWEIS: Karte Grundrechte nicht geprüft:", e)
        return
    for f in fehlen:
        print(f"HINWEIS: {f} steht nicht in site/grundrechte.json (Karte Grundrechte; Zeile ergänzen, "
              "dann python3 tools/grundrechte_karte.py --pruefen)")


def _git(*args: str) -> str:
    import subprocess
    return subprocess.run(["git", *args], cwd=ROOT, capture_output=True, text=True, check=True).stdout


def _key(x: dict) -> str:
    return json.dumps(x, sort_keys=True, ensure_ascii=False)


def uebergabe_schreiben(ziel: str, basis: str) -> int:
    print("--uebergabe-schreiben entfällt (seit 16. 12. 2026): Der Stand mergt je Eintrag (stand/, Merge-Treiber), Importe und "
          "Modultabelle erzeugt tools/module_erzeugen.py aus den Modulen. Eine Übergabedatei ist nicht mehr nötig.",
          file=sys.stderr)
    return 2


def _stand_vom_treiber(ours: str, theirs: str, mb: str) -> bool:
    """Stammt `stand/` im Arbeitsverzeichnis aus einem Merge, dem man trauen kann? Ja, wenn der Merge-Treiber eingerichtet
    ist und jede Datei, die beide Seiten geändert haben, nachweislich der Treiber gemergt hat (Spur `merge_stand.json` im
    git-Verzeichnis, `tools/merge_stand.py`); Dateien, die nur eine Seite geändert hat, nimmt git ohne Merge. Sonst
    (Textmerge, etwa weil der Treiber erst nach dem Merge eingerichtet wurde) mergt `--nach-merge` die Änderungen der
    anderen Seite je Eintrag nach (`stand_daten.nachmergen`), mit Warnung."""
    import subprocess

    def blob(rev: str, pfad: str) -> str:
        r = subprocess.run(["git", "rev-parse", "-q", "--verify", f"{rev}:{pfad}"], cwd=ROOT, capture_output=True, text=True)
        return r.stdout.strip() if r.returncode == 0 else ""

    eingerichtet = bool(subprocess.run(["git", "config", "--get", "merge.stand.driver"], cwd=ROOT, capture_output=True,
                                       text=True).stdout.strip())
    if not eingerichtet:
        return False
    beide = sorted(set(_git("diff", "--name-only", mb, ours, "--", STAND).split())
                   & set(_git("diff", "--name-only", mb, theirs, "--", STAND).split()))
    try:
        git_dir = ROOT / _git("rev-parse", "--git-dir").strip()   # absoluter Pfad bleibt absolut
        spur = json.loads((git_dir / "merge_stand.json").read_text(encoding="utf-8"))
    except (OSError, ValueError):
        spur = {}
    fremd = [f for f in beide
             if not (spur.get(f, {}).get("eigen") == blob(ours, f) and spur.get(f, {}).get("andere") == blob(theirs, f))]
    if not fremd:
        return True
    print(f"WARNUNG: {', '.join(fremd[:5])}{' …' if len(fremd) > 5 else ''} wurde(n) in diesem Merge nicht vom Merge-Treiber "
          "gemergt (Textmerge; vermutlich war er beim Merge noch nicht eingerichtet). Die Änderungen der anderen Seite am Stand "
          "werden je Eintrag auf die eigene Fassung angewandt. Für künftige Merges: tools/git_einrichten.sh.")
    return False


def nach_merge() -> int:
    """Nach einem Merge die gemeinsamen Teile in Ordnung bringen:

    * `stand/`: behalten, wenn der Merge-Treiber nachweislich jede beidseitig geänderte Datei gemergt hat; sonst (Textmerge,
      Branch von vor der Aufteilung mit `stand.json`) die Änderungen des gemergten Branches je Eintrag auf die eigene
      Fassung anwenden (`tools/stand_daten.py nachmergen`). Ist die eigene Seite der Branch mit `stand.json` (main in den
      alten Branch gemergt), umgekehrt: seine Änderungen auf den Stand von main.
    * Branch von vor der Erzeugung (`site/module.md` von Hand, Übergabedateien; auf der eigenen oder der gemergten
      Seite): seine Tabellenzeilen in die Köpfe seiner
      Module (`module_erzeugen.nachziehen`, dreiseitig gegen die Merge-Basis), seine Änderungen am Fließtext nach `site/module-text.md`, seine
      Übergabedateien (`uebergaben/`) entfernen.
    * `AustrianLawLean.lean` und `site/module.md` neu erzeugen; alles vormerken.

    Während eines Merges (MERGE_HEAD vorhanden): eigene Fassung = HEAD. Nach einem Merge ohne Konflikt (HEAD ist ein
    Merge-Commit): eigene Fassung = HEAD^1, gemergt = HEAD^2; danach `git commit --amend --no-edit`."""
    import shutil
    import subprocess
    r = subprocess.run(["git", "rev-parse", "-q", "--verify", "MERGE_HEAD"], cwd=ROOT, capture_output=True, text=True)
    if r.returncode == 0:
        ours, theirs = "HEAD", r.stdout.strip()
    else:
        eltern = _git("rev-list", "--parents", "-n", "1", "HEAD").split()[1:]
        if len(eltern) != 2:
            print("kein Merge im Gang und HEAD ist kein Merge-Commit")
            return 2
        ours, theirs = eltern
    mb = _git("merge-base", ours, theirs).strip()

    def hat(rev: str, pfad: str) -> bool:
        return subprocess.run(["git", "cat-file", "-e", f"{rev}:{pfad}"], cwd=ROOT, capture_output=True).returncode == 0

    def von_hand(rev: str) -> bool:   # site/module.md von Hand gepflegt (Seite von vor der Erzeugung)
        return hat(rev, module_erzeugen.TABELLE) and not hat(rev, module_erzeugen.TEXT)
    alte = [rev for rev in (theirs, ours) if von_hand(rev)] if hat(mb, module_erzeugen.TABELLE) else []
    if len(alte) == 2:
        print("Beide Seiten pflegen site/module.md noch von Hand (zwei Branches von vor der Erzeugung): erst einen davon "
              "mit main mergen. Nichts geändert.")
        return 1
    offen = _git("diff", "--name-only", "--diff-filter=U").split()
    offen_stand = [f for f in offen if f == stand_daten.ALT or f.startswith(STAND + "/")]
    # Branch von vor der Aufteilung (stand.json) auf einer der beiden Seiten: main in den alten Branch gemergt (HEAD alt,
    # git meldet „von uns geändert, von ihnen gelöscht“) oder der alte Branch in main (MERGE_HEAD alt, umgekehrt)
    alt_ours = hat(ours, stand_daten.ALT) and not hat(theirs, stand_daten.ALT)
    alt = alt_ours or (hat(theirs, stand_daten.ALT) and not hat(ours, stand_daten.ALT))
    zweig, eigen = (ours, theirs) if alt_ours else (theirs, ours)   # Änderungen von `zweig` auf den Stand von `eigen`
    stand_meldung = "stand/ aus dem Merge behalten (Treiber oder nur eine Seite geändert)"
    if alt and not offen_stand and not (ROOT / stand_daten.ALT).exists() and not alt_ours:
        stand_meldung = "stand.json des alten Zweigs ist schon aufgelöst: stand/ bleibt, wie es ist"
    elif alt or not _stand_vom_treiber(ours, theirs, mb):
        print(f"Änderungen von {zweig[:10]} am Stand werden je Eintrag auf die Fassung von {eigen[:10]} angewandt "
              + ("(Branch mit stand.json)" if alt else "(kein Treiber-Merge)"))
        if stand_daten.nachmergen_befehl(ROOT, zweig, mb, eigen) != 0:
            print("Konflikte im Stand (siehe oben): von Hand lösen, `python3 tools/stand_daten.py ordnen`, "
                  "`git rm --ignore-unmatch stand.json`, `git add stand`, dann `python3 tools/integrieren.py --nach-merge` noch einmal.")
            return 1
        stand_meldung = "stand/ je Eintrag nachgemergt"
    elif offen_stand:
        print(f"{', '.join(offen_stand)}: echte Konflikte aus dem Merge-Treiber (Marker in der Datei, Meldungen beim Merge): "
              "von Hand lösen, `git add`, dann `python3 tools/integrieren.py --nach-merge` noch einmal. Nichts geändert.")
        return 1
    rc = 0
    geschrieben: list[str] = []
    for rev in alte:
        # Branch von vor der Erzeugung (MERGE_HEAD oder HEAD): seine Änderungen an site/module.md (und Zeilen seiner
        # Übergaben) in die Köpfe; sonst gingen Zeilen von Modulen ohne `-- Modultabelle` beim Erzeugen still verloren
        weitere = []
        for x in _git("diff", "--name-only", "--diff-filter=AM", mb, rev, "--", "uebergaben/").split():
            if x.endswith(".json"):
                weitere += module_erzeugen.zeilen_aus(f"{rev}:{x}", ROOT)[0]
        geschrieben, konflikte = module_erzeugen.nachziehen(f"{mb}:{module_erzeugen.TABELLE}",
                                                          f"{rev}:{module_erzeugen.TABELLE}", ROOT, weitere)
        for k in konflikte:
            print("KONFLIKT:", k)
        rc = 1 if konflikte else 0
        print(f"{'Die eigene' if rev == ours else 'Die gemergte'} Seite ist ein Branch von vor der Erzeugung: "
              f"{len(geschrieben)} Modulköpfe bzw. Fließtext nachgezogen")
    if (ROOT / "uebergaben").exists():
        subprocess.run(["git", "rm", "-r", "-q", "-f", "--ignore-unmatch", "uebergaben"], cwd=ROOT, capture_output=True)
        shutil.rmtree(ROOT / "uebergaben", ignore_errors=True)
        print("uebergaben/ entfernt (Übergabedateien gibt es nicht mehr)")
    # Ein älterer Merge-Treiber (Branch von vor `indizes`, #1122) setzt neue Kopffelder ans Ende der Datei: Format wiederherstellen
    geordnet = stand_daten.speichern(stand_daten.laden(ROOT), ROOT)   # laden: gültiges JSON
    if geordnet:
        print(f"stand/: {len(geordnet)} Datei(en) ins Format der Werkzeuge gebracht (Kopffelder zuerst): {', '.join(geordnet[:5])}")
    module_erzeugen.schreiben(ROOT)
    _git("add", "-A", STAND, *ERZEUGT, *([module_erzeugen.TEXT] if (ROOT / module_erzeugen.TEXT).exists() else []), *geschrieben)
    print(f"nach Merge: {stand_meldung}; {', '.join(ERZEUGT)} neu erzeugt und vorgemerkt"
          + ("" if ours == "HEAD" else "; jetzt `git commit --amend --no-edit`"))
    return rc


def main(argv: list[str]) -> int:
    global TROCKEN
    if not argv:
        print(__doc__)
        return 2
    if argv[0] in ("-h", "--help", "-help", "hilfe"):
        print(__doc__)
        return 0
    bekannt = {"--uebergabe-schreiben", "--basis", "--nach-merge", "--trocken", "--entfalten", "--eintraege"}
    falsch = [x for x in argv if x.startswith("-") and x not in bekannt]
    if falsch:
        print(f"unbekannte Option {falsch[0]} (Hilfe: python3 tools/integrieren.py --help)", file=sys.stderr)
        return 2
    if argv[0] == "--uebergabe-schreiben":
        basis = argv[argv.index("--basis") + 1] if "--basis" in argv else "main"
        return uebergabe_schreiben(argv[1], basis)
    if argv[0] == "--nach-merge":
        return nach_merge()
    if argv[0] == "--trocken":
        TROCKEN = True
        argv = argv[1:]
    if argv[:1] == ["--entfalten"]:
        return entfalten()
    if argv[:1] == ["--eintraege"]:
        rc = eintraege(argv[1:])
        indizes_ergaenzen()
        return rc
    roh = Path(argv[0]).read_text(encoding="utf-8")
    paket = json.loads(roh)
    dateien = sorted(set(re.findall(r"AustrianLawLean/[A-Za-z0-9_/]+\.lean", roh)) | set(argv[1:]))
    stand_mergen(paket)
    indizes_ergaenzen()
    zeilen = readme(paket.get("readme", []))
    neu = importe(dateien)
    if not TROCKEN:
        module_erzeugen.schreiben(ROOT)
        plan(paket, dateien)
        befund(paket.get("befund", ""), str(paket.get("ap") or paket.get("paket") or "neu"))
    print(f"{'(trocken) ' if TROCKEN else ''}{paket.get('paket') or 'AP ' + str(paket.get('ap'))}: "
          f"{len(paket.get('normen', []))} Normen, {len(paket.get('judikatur', []))} Judikatur-Einträge, "
          f"{len(neu)} neue Importe, {len(zeilen)} neue Tabellenzeilen (in Modulköpfen; AustrianLawLean.lean und "
          f"site/module.md erzeugt)")
    for m in neu:
        print("  import", m)
    fehlt = [n for n in fehlende_nummern(dateien)
             if not (TROCKEN and any(x.get("dokumentnummer") == n for x in paket.get("normen", [])))]
    for n in fehlt:
        print("FEHLT in stand/:", n)
    grundrechte_hinweis(dateien)
    return 1 if fehlt else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
