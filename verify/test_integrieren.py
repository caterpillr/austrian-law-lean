#!/usr/bin/env python3
"""Test für das Zusammenführen paralleler Pakete (`tools/integrieren.py --nach-merge`, Merge-Treiber), in einer
Wegwerf-Kopie des Repos (git clone --shared nach /tmp, ändert das Repo nicht).

* Zwei Pakete in eigenen Branches, in beiden Reihenfolgen gemergt, ohne und mit Merge-Treibern (`tools/git_einrichten.sh`):
  Jedes Paket legt ein Modul mit Zeile `-- Modultabelle:` an, ändert den Stand (`stand/`) und erzeugt
  `AustrianLawLean.lean` und `site/module.md` (`tools/module_erzeugen.py`). Nach dem Merge (und `--nach-merge`, wo git
  einen Konflikt meldet): keine Konfliktmarker, beide Pakete vollständig, erzeugte Dateien aktuell, gleicher Inhalt
  unabhängig von der Reihenfolge.
* Merge-Treiber und `--nach-merge`: Hash der anderen Seite bleibt, Abbruch bei echtem Konflikt, nach einem Textmerge
  Warnung und Nachmergen je Eintrag.
* Ein Branch von vor der Umstellung (Tabelle von Hand, Übergabedatei, `AustrianLawLean.lean` von Hand): `--nach-merge`
  übernimmt seine neue und seine geänderte Tabellenzeile in die Modulköpfe, seinen Fließtext nach `site/module-text.md`,
  entfernt `uebergaben/`.
* Alte Branches in beiden Richtungen (alter Branch in main und main in den alten Branch, wie im PR-Verfahren), von vor der
  Erzeugung und von vor der Aufteilung des Stands, mit Konflikt (Treiber meldet die von Hand gepflegte Tabelle,
  `stand.json` gelöscht gegen geändert) und ohne: Die Zeile eines neuen Moduls ohne Kopfzeile landet in seinem Kopf,
  die Norm des alten Branches im Stand, der Stand von main bleibt.
Jedes Szenario hat seine eigene Kopie; sie laufen auf bis zu vier Prozessen (`tools/parallel.py`, `PRUEFUNG_PROZESSE=1` schaltet
das ab), die Ausgabe steht immer in derselben Reihenfolge.
Aufruf: `python3 verify/test_integrieren.py` (etwa 30 Sekunden, mit einem Prozess rund 90).
"""

from __future__ import annotations

import contextlib
import io
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import parallel  # noqa: E402
import stand_daten  # noqa: E402
fehler = 0


def pruefe(b: bool, was: str) -> None:
    global fehler
    if not b:
        fehler += 1
        print("FEHLER:", was)


def sh(cwd: Path, *args: str, ok: bool = True) -> subprocess.CompletedProcess:
    r = subprocess.run(list(args), cwd=cwd, capture_output=True, text=True)
    if ok and r.returncode != 0:
        raise SystemExit(f"{' '.join(args)}: {r.stdout}{r.stderr}")
    return r


def paket(repo: Path, name: str, nor: str, modul: str, bestehend: str, treiber: bool = False) -> None:
    sh(repo, "git", "checkout", "-q", "-b", name, "main")
    (repo / "AustrianLawLean" / "ABGB" / f"{modul}.lean").write_text(
        f"/-!\n# {modul}\n\n{nor}\n-/\n\n-- Modultabelle: § {name} ABGB | `satz_{name}`\n", encoding="utf-8")
    (repo / "AustrianLawLean" / "Grundlagen" / f"{modul}Hilfe.lean").write_text(   # zweites neues Modul, neben der Verzeichniszeile
        f"/-!\n# {modul}Hilfe\n-/\n\n-- Modultabelle: Hilfe {name} | `hilfe_{name}`\n", encoding="utf-8")
    s = stand_daten.laden(repo)
    s["normen"].append({"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": name, "dokumentnummer": nor,
                        "hash": "sha256:" + "0" * 64, "hash_art": "norm-text-v1", "hash_stand": "2026-12-15",
                        "dateien": [f"AustrianLawLean/ABGB/{modul}.lean"]})
    for n in s["normen"]:  # bestehende Norm, die das Paket zusätzlich zitiert
        if n.get("dokumentnummer") == bestehend:
            n["dateien"] = sorted(set(n.get("dateien", [])) | {f"AustrianLawLean/ABGB/{modul}.lean"})
    s["stand"] = f"2026-12-2{name[-1]}"
    stand_daten.speichern(s, repo)
    sh(repo, "python3", "tools/module_erzeugen.py")
    sh(repo, "git", "add", "-A")
    sh(repo, "git", "commit", "-q", "-m", f"Paket {name}")


def zustand(repo: Path) -> tuple:
    s = stand_daten.laden(repo)
    imp = frozenset(x for x in (repo / "AustrianLawLean.lean").read_text(encoding="utf-8").splitlines() if x.startswith("import"))
    md = frozenset((repo / "site" / "module.md").read_text(encoding="utf-8").splitlines())
    normen = frozenset(json.dumps(n, sort_keys=True, ensure_ascii=False) for n in s["normen"])
    return normen, imp, md, s.get("stand")


def klon(d: Path, treiber: bool) -> Path:
    """Wegwerf-Kopie des Repos mit den Werkzeugen aus dem Arbeitsverzeichnis, Branch `main`."""
    repo = d / "repo"
    sh(ROOT, "git", "clone", "-q", "--shared", "--no-checkout", str(ROOT), str(repo))
    sh(repo, "git", "checkout", "-q", "-B", "main", "HEAD")   # -B: `git clone` legt main an, wenn ROOT auf main steht
    for f in ("tools/integrieren.py", "tools/grundrechte_karte.py", "tools/saetze.py", "tools/merge_stand.py",
              "tools/git_einrichten.sh", "tools/stand_daten.py", "tools/module_erzeugen.py", ".gitattributes"):
        shutil.copy(ROOT / f, repo / f)
    # Stand wie im Arbeitsverzeichnis (je Gesetz), auch vor dem ersten Commit
    (repo / "stand.json").unlink(missing_ok=True)
    shutil.rmtree(repo / "stand", ignore_errors=True)
    shutil.copytree(ROOT / "stand", repo / "stand")
    sh(repo, "git", "config", "user.email", "test@example.invalid")
    sh(repo, "git", "config", "user.name", "Test")
    sh(repo, "git", "add", "-A", ".")
    sh(repo, "git", "commit", "-q", "-am", "Werkzeug", ok=False)
    if treiber:   # Merge-Treiber für stand/*.json und die erzeugten Dateien
        sh(repo, "sh", "tools/git_einrichten.sh")
    return repo


def abgb(s: dict, i: int) -> dict:
    """Die i-te Norm des ABGB (dieselbe Datei wie die Pakete: so mergt wirklich der Treiber)."""
    return [n for n in s["normen"] if n.get("gesetzesnummer") == "10001622" and not n.get("land")][i]


def hash_setzen(repo: Path, zweig: str, i: int, zeichen: str) -> None:
    """Branch `zweig` von main: ändert nur Hash und Prüftag der i-ten ABGB-Norm (wie ris.py stand, ohne Übergabe)."""
    sh(repo, "git", "checkout", "-q", "-b", zweig, "main")
    s = stand_daten.laden(repo)
    abgb(s, i).update(hash="sha256:" + zeichen * 64, hash_stand="2026-12-30")
    stand_daten.speichern(s, repo)
    sh(repo, "git", "commit", "-q", "-am", zweig)


def treiber_faelle() -> None:
    """`--nach-merge` mit Merge-Treiber: (a) behält einen Hash der anderen Seite, (b) bricht bei einem Konflikt des
    Treibers ohne Änderung ab, (c) warnt nach einem Textmerge (Treiber beim Merge nicht aktiv) und mergt den Stand dann je
    Eintrag nach (der Hash der anderen Seite bleibt)."""
    d = Path(tempfile.mkdtemp(prefix="integrieren-treiber-"))
    try:
        repo = klon(d, True)
        paket(repo, "9001", "NOR99990001", "TestPaketA", "NOR40070099", True)
        hash_setzen(repo, "hashA", 0, "a")
        # (a)
        sh(repo, "git", "checkout", "-q", "9001")
        sh(repo, "git", "merge", "-q", "--no-edit", "hashA")
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0 and "WARNUNG" not in r.stdout, f"(a) --nach-merge: {r.stdout}{r.stderr}")
        s = stand_daten.laden(repo)
        pruefe(abgb(s, 0)["hash"] == "sha256:" + "a" * 64, "(a) Hash der anderen Seite behalten")
        pruefe(any(n["dokumentnummer"] == "NOR99990001" for n in s["normen"]), "(a) eigene Norm da")
        sh(repo, "git", "commit", "-q", "--amend", "--no-edit")
        # (b) beide Seiten ändern denselben Hash verschieden
        hash_setzen(repo, "hashB", 1, "b")
        hash_setzen(repo, "hashC", 1, "c")
        r = sh(repo, "git", "merge", "-q", "--no-edit", "hashB", ok=False)   # auf hashC
        pruefe(r.returncode != 0 and "KONFLIKT" in r.stderr, f"(b) Konflikt beim Merge: {r.stderr[-300:]}")
        dateien = [*stand_daten.dateien(repo), repo / "AustrianLawLean.lean", repo / "site" / "module.md"]
        vorher = {f: f.read_bytes() for f in dateien}
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 1 and "echte Konflikte" in r.stdout, f"(b) --nach-merge bricht ab: {r.stdout}{r.stderr}")
        pruefe(all(f.read_bytes() == v for f, v in vorher.items()) and len(stand_daten.dateien(repo)) == len(dateien) - 2,
               "(b) --nach-merge hat nichts geändert")
        pruefe(sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split() == ["stand/ABGB-10001622.json"],
               "(b) die Datei des ABGB bleibt als Konflikt")
        sh(repo, "git", "merge", "--abort")
        # (c) Textmerge (Attribut für diesen Merge abgeschaltet), danach --nach-merge mit eingerichtetem Treiber
        paket(repo, "9002", "NOR99990002", "TestPaketB", "NOR40070099", True)
        hash_setzen(repo, "hashD", 2, "d")
        attr = Path(sh(repo, "git", "rev-parse", "--git-common-dir").stdout.strip())
        attr = (attr if attr.is_absolute() else repo / attr) / "info" / "attributes"
        alt = attr.read_text(encoding="utf-8")
        attr.write_text("stand/*.json merge=text\n", encoding="utf-8")
        sh(repo, "git", "checkout", "-q", "9002")
        r = sh(repo, "git", "merge", "-q", "--no-edit", "hashD", ok=False)
        attr.write_text(alt, encoding="utf-8")
        pruefe(r.returncode == 0, f"(c) Textmerge sollte aufgehen: {r.stdout}{r.stderr}")
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0 and "WARNUNG" in r.stdout, f"(c) Warnung nach Textmerge: {r.stdout}{r.stderr}")
        s = stand_daten.laden(repo)
        pruefe(abgb(s, 2)["hash"] == "sha256:" + "d" * 64, "(c) nach Textmerge je Eintrag nachgemergt: Hash der anderen Seite")
        pruefe(any(n["dokumentnummer"] == "NOR99990002" for n in s["normen"]), "(c) eigene Norm da")
        print("Merge-Treiber und --nach-merge: Hash behalten, Abbruch bei Konflikt, Warnung und Nachmergen nach Textmerge")
    finally:
        shutil.rmtree(d, ignore_errors=True)


def lauf(reihenfolge: list[str], treiber: bool = False) -> tuple:
    d = Path(tempfile.mkdtemp(prefix="integrieren-"))
    try:
        repo = klon(d, treiber)
        paket(repo, "9001", "NOR99990001", "TestPaketA", "NOR40070099", treiber)
        paket(repo, "9002", "NOR99990002", "TestPaketB", "NOR40070099", treiber)
        sh(repo, "git", "checkout", "-q", "main")
        konflikte = 0
        for b in reihenfolge:
            r = sh(repo, "git", "merge", "--no-ff", "-q", "-m", f"Merge {b}", b, ok=False)
            if r.returncode != 0:
                konflikte += 1
            if r.returncode != 0 or not treiber:
                r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
                pruefe(r.returncode == 0, f"--nach-merge {b}: {r.stdout}{r.stderr}")
            else:   # Merge-Treiber, ohne Konflikt: die gemergten Dateien sind schon wie erzeugt
                p = sh(repo, "python3", "tools/module_erzeugen.py", "--pruefen", ok=False)
                pruefe(p.returncode == 0, f"nach konfliktfreiem Merge von {b} mit Treiber --pruefen grün: {p.stdout[-400:]}")
                r = sh(repo, "python3", "tools/module_erzeugen.py")
                sh(repo, "git", "add", "-A", "AustrianLawLean.lean", "site/module.md")
            pruefe(stand_daten.laden(repo) is not None, "Stand gültig")
            offen = sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split()
            pruefe(not offen, f"ungelöste Konflikte nach {b}: {offen}")
            if r.returncode == 0 and ("--amend" in r.stdout or "geschrieben" in r.stdout):
                sh(repo, "git", "commit", "-q", "--amend", "--no-edit")
            else:
                sh(repo, "git", "commit", "-q", "--no-edit", "-m", f"Merge {b}", ok=False)
        for f in [*stand_daten.dateien(repo), repo / "AustrianLawLean.lean", repo / "site" / "module.md"]:
            t = f.read_text(encoding="utf-8")
            pruefe("<<<<<<<" not in t and ">>>>>>>" not in t, f"Konfliktmarker in {f}")
        z = zustand(repo)
        s = stand_daten.laden(repo)
        nors = {n.get("dokumentnummer"): n for n in s["normen"]}
        pruefe("NOR99990001" in nors and "NOR99990002" in nors, "beide neuen Normen im Stand")
        pruefe({"AustrianLawLean/ABGB/TestPaketA.lean", "AustrianLawLean/ABGB/TestPaketB.lean"}
               <= set(nors["NOR40070099"]["dateien"]), "bestehende Norm: dateien beider Pakete")
        pruefe(s.get("stand") == "2026-12-22", f"Kopfdaten: das spätere Datum ({s.get('stand')})")
        pruefe(all(f"import AustrianLawLean.{m}" in z[1] for m in ("ABGB.TestPaketA", "ABGB.TestPaketB",
                                                                   "Grundlagen.TestPaketAHilfe", "Grundlagen.TestPaketBHilfe")),
               "Importe aller vier neuen Module")
        pruefe(sum("TestPaketA.lean" in x for x in z[2]) == 1 and sum("TestPaketB.lean" in x for x in z[2]) == 1,
               "Tabellenzeilen je einmal")
        r = sh(repo, "python3", "tools/module_erzeugen.py", "--pruefen", ok=False)
        pruefe(r.returncode == 0, f"erzeugte Dateien aktuell: {r.stdout[-300:]}")
        print(f"Reihenfolge {reihenfolge}{' mit Merge-Treiber' if treiber else ''}: {konflikte} Merge(s) mit Git-Konflikt, "
              "gelöst mit --nach-merge")
        return z
    finally:
        shutil.rmtree(d, ignore_errors=True)


def alter_branch() -> None:
    """Branch von der Fassung vor der Umstellung: neues Modul mit Zeile in der von Hand gepflegten site/module.md, Import
    von Hand, Übergabedatei, eine geänderte Zeile eines bestehenden Moduls und ein Satz mehr im Fließtext."""
    r = sh(ROOT, "git", "log", "--diff-filter=A", "--format=%H", "--", "site/module-text.md", ok=False)
    if not r.stdout.split():
        print("alter Branch: übersprungen (Umstellung noch nicht committet)")
        return
    vorher = r.stdout.split()[-1] + "^"
    d = Path(tempfile.mkdtemp(prefix="integrieren-alt-"))
    try:
        repo = klon(d, True)
        sh(repo, "git", "checkout", "-q", "-b", "alt", vorher)
        modul = repo / "AustrianLawLean" / "ABGB" / "AltPaket.lean"
        modul.write_text("/-!\n# Alt\n-/\n", encoding="utf-8")
        lean = repo / "AustrianLawLean.lean"
        lean.write_text(lean.read_text(encoding="utf-8") + "import AustrianLawLean.ABGB.AltPaket\n", encoding="utf-8")
        md = repo / "site" / "module.md"
        t = md.read_text(encoding="utf-8")
        neu = "| [`ABGB/AltPaket.lean`](AustrianLawLean/ABGB/AltPaket.lean) | § 9999 ABGB | `alt_satz` |"
        eig = next(z for z in t.splitlines() if z.startswith("| [`ABGB/Eigentum.lean`]"))
        eig2 = eig.replace("vier Rechtssätze", "vier Rechtssätze (im alten Branch ergänzt)")
        t = t.replace(eig, eig2 + "\n" + neu).rstrip("\n") + "\n\nEin Satz aus dem alten Branch.\n"
        md.write_text(t, encoding="utf-8")
        (repo / "uebergaben").mkdir(exist_ok=True)
        (repo / "uebergaben" / "ABGB-alt.json").write_text(json.dumps({"paket": "alt", "normen": [], "judikatur": [],
                                                                       "importe": [], "readme": [neu]}), encoding="utf-8")
        sh(repo, "git", "add", "-A")
        sh(repo, "git", "commit", "-q", "-m", "alter Branch")
        sh(repo, "git", "checkout", "-q", "main")
        sh(repo, "git", "merge", "-q", "--no-edit", "alt", ok=False)
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0, f"alter Branch: --nach-merge: {r.stdout}{r.stderr}")
        pruefe(sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split() == [], "alter Branch: alles gelöst")
        pruefe("-- Modultabelle: § 9999 ABGB | `alt_satz`" in modul.read_text(encoding="utf-8"), "alter Branch: neue Zeile im Kopf")
        pruefe("(im alten Branch ergänzt)" in (repo / "AustrianLawLean/ABGB/Eigentum.lean").read_text(encoding="utf-8"),
               "alter Branch: geänderte Zeile im Kopf")
        pruefe("Ein Satz aus dem alten Branch." in (repo / "site" / "module-text.md").read_text(encoding="utf-8"),
               "alter Branch: Fließtext")
        pruefe(not (repo / "uebergaben").exists(), "alter Branch: uebergaben/ entfernt")
        r = sh(repo, "python3", "tools/module_erzeugen.py", "--pruefen", ok=False)
        pruefe(r.returncode == 0, f"alter Branch: erzeugte Dateien aktuell: {r.stdout[-400:]}")
        pruefe(neu in md.read_text(encoding="utf-8") and eig2 in md.read_text(encoding="utf-8"), "alter Branch: Tabelle")
        print("alter Branch: Tabellenzeilen, Fließtext und Übergabe übernommen")
    finally:
        shutil.rmtree(d, ignore_errors=True)


def _vor(pfad: str) -> str | None:
    """Die Revision direkt vor dem Commit, der `pfad` angelegt hat (None, wenn es ihn noch nicht gibt)."""
    r = sh(ROOT, "git", "log", "--diff-filter=A", "--format=%H", "--", pfad, ok=False)
    return r.stdout.split()[-1] + "^" if r.stdout.split() else None


def _alter_zweig(repo: Path, name: str, basis: str, modul: str, nor: str) -> str:
    """Branch `name` von `basis` (vor der Erzeugung, vielleicht auch vor der Aufteilung des Stands): neues Modul ohne
    Kopfzeile, seine Zeile nur in der von Hand gepflegten site/module.md, eine geänderte Zeile (Eigentum), ein Satz im
    Fließtext, Import von Hand, eine neue Norm im Stand (stand.json oder stand/). Gibt die neue Tabellenzeile zurück."""
    sh(repo, "git", "checkout", "-q", "-b", name, basis)
    (repo / "AustrianLawLean" / "ABGB" / f"{modul}.lean").write_text(f"/-!\n# {modul}\n\n{nor}\n-/\n", encoding="utf-8")
    lean = repo / "AustrianLawLean.lean"
    lean.write_text(lean.read_text(encoding="utf-8") + f"import AustrianLawLean.ABGB.{modul}\n", encoding="utf-8")
    md = repo / "site" / "module.md"
    t = md.read_text(encoding="utf-8")
    neu = f"| [`ABGB/{modul}.lean`](AustrianLawLean/ABGB/{modul}.lean) | § 9977 ABGB | `{name}_satz` |"
    eig = next(z for z in t.splitlines() if z.startswith("| [`ABGB/Eigentum.lean`]"))
    t = t.replace(eig, eig.replace("vier Rechtssätze", f"vier Rechtssätze ({name})") + "\n" + neu)
    md.write_text(t.rstrip("\n") + f"\n\nEin Satz aus {name}.\n", encoding="utf-8")
    norm = {"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "§", "nummer": "9977", "dokumentnummer": nor,
            "dateien": [f"AustrianLawLean/ABGB/{modul}.lean"]}
    if (repo / stand_daten.ALT).exists():
        s = json.loads((repo / stand_daten.ALT).read_text(encoding="utf-8"))
        s["normen"].append(norm)
        (repo / stand_daten.ALT).write_text(json.dumps(s, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    else:
        s = stand_daten.laden(repo)
        s["normen"].append(norm)
        stand_daten.speichern(s, repo)
    sh(repo, "git", "add", "-A")
    sh(repo, "git", "commit", "-q", "-m", name)
    return neu


def alter_zweig_richtung(i: int) -> None:
    """Branch von vor der Erzeugung (und vor der Aufteilung des Stands) in beiden Richtungen: alter Branch in main
    (MERGE_HEAD alt) und main in den alten Branch (HEAD alt, so geht das PR-Verfahren; PR #1110/#1111). Mit Konflikt
    (Treiber meldet die von Hand gepflegte Tabelle, stand.json gelöscht gegen geändert) und ohne Konflikt (Merge geht
    durch, etwa mit einer älteren Kopie des Treibers; hier `merge=union`): Nach `--nach-merge` steht die Zeile des neuen
    Moduls ohne Kopfzeile in seinem Kopf, nichts geht still verloren."""
    vor_erzeugung, vor_aufteilung = _vor("site/module-text.md"), _vor("stand/kopf.json")
    if not vor_erzeugung or not vor_aufteilung:
        print("alte Zweige: übersprungen (Umstellung noch nicht committet)")
        return
    faelle = [("aufteilung-in-main", vor_aufteilung, False, True), ("main-in-aufteilung", vor_aufteilung, True, True),
              ("erzeugung-in-main", vor_erzeugung, False, False), ("main-in-erzeugung", vor_erzeugung, True, False)]
    name, basis, umgekehrt, mit_konflikt = faelle[i]
    d = Path(tempfile.mkdtemp(prefix="integrieren-richtung-"))
    try:
        repo = klon(d, True)
        modul, nor = f"AltZweig{i}", f"NOR9999007{i}"
        neu = _alter_zweig(repo, name, basis, modul, nor)
        attr = Path(sh(repo, "git", "rev-parse", "--git-common-dir").stdout.strip())
        attr = (attr if attr.is_absolute() else repo / attr) / "info" / "attributes"
        if not mit_konflikt:   # Merge ohne Konflikt wie mit einer älteren Kopie des Treibers
            attr.write_text(attr.read_text(encoding="utf-8") + "site/module.md merge=union\n", encoding="utf-8")
        sh(repo, "git", "checkout", "-q", name if umgekehrt else "main")
        r = sh(repo, "git", "merge", "--no-ff", "-q", "--no-edit", "main" if umgekehrt else name, ok=False)
        pruefe((r.returncode != 0) == mit_konflikt, f"{name}: Merge {'mit' if mit_konflikt else 'ohne'} Konflikt erwartet: "
               f"{r.stdout[-300:]}{r.stderr[-300:]}")
        if mit_konflikt:
            pruefe("von Hand gepflegte Tabelle" in r.stderr, f"{name}: Treiber meldet die alte Tabelle: {r.stderr[-400:]}")
        r = sh(repo, "python3", "tools/integrieren.py", "--nach-merge", ok=False)
        pruefe(r.returncode == 0, f"{name}: --nach-merge: {r.stdout}{r.stderr}")
        pruefe(sh(repo, "git", "diff", "--name-only", "--diff-filter=U").stdout.split() == [], f"{name}: alles gelöst")
        sh(repo, "git", "commit", "-q", "--no-edit", *([] if mit_konflikt else ["--amend"]))
        kopf = (repo / "AustrianLawLean" / "ABGB" / f"{modul}.lean").read_text(encoding="utf-8")
        pruefe(f"-- Modultabelle: § 9977 ABGB | `{name}_satz`" in kopf, f"{name}: Zeile des neuen Moduls im Kopf")
        pruefe(f"vier Rechtssätze ({name})" in (repo / "AustrianLawLean/ABGB/Eigentum.lean").read_text(encoding="utf-8"),
               f"{name}: geänderte Zeile im Kopf")
        pruefe(f"Ein Satz aus {name}." in (repo / "site" / "module-text.md").read_text(encoding="utf-8"), f"{name}: Fließtext")
        pruefe(neu in (repo / "site" / "module.md").read_text(encoding="utf-8"), f"{name}: Zeile in der Tabelle")
        r = sh(repo, "python3", "tools/module_erzeugen.py", "--pruefen", ok=False)
        pruefe(r.returncode == 0, f"{name}: erzeugte Dateien aktuell: {r.stdout[-400:]}")
        pruefe(not (repo / stand_daten.ALT).exists() and stand_daten.pruefen(repo) == [],
               f"{name}: stand/ in Ordnung, kein stand.json: {stand_daten.pruefen(repo)[:3]}")
        s = stand_daten.laden(repo)
        hauptlinie = stand_daten.laden_rev("main", repo) if umgekehrt else stand_daten.laden_rev("HEAD^1", repo)
        pruefe(any(n.get("dokumentnummer") == nor for n in s["normen"]), f"{name}: Norm des alten Zweigs im Stand")
        pruefe(len(s["normen"]) == len(hauptlinie["normen"]) + 1, f"{name}: Stand von main bleibt "
               f"({len(s['normen'])} gegen {len(hauptlinie['normen'])} + 1)")
        pruefe(sh(repo, "git", "status", "--porcelain").stdout.strip() == "", f"{name}: alles committet")
    finally:
        shutil.rmtree(d, ignore_errors=True)
    print(f"alter Zweig {name}, {'mit' if mit_konflikt else 'ohne'} Konflikt: Zeile im Modulkopf, Stand nachgemergt")


def gleich_bezeichnet() -> None:
    """Paket 28: ABGB „Art. 10“ gibt es zweimal (BGBl. Nr. 566/1983 und 136/1983). Eine Übergabe mit dem zweiten darf ihn
    nicht als ältere Fassung des ersten falten; ein früher so gefalteter Eintrag wird wieder eigenständig."""
    sys.path.insert(0, str(ROOT / "tools"))
    import integrieren
    import saetze
    fix = ROOT / "verify" / "fixtures" / "stellen"
    alt_cache, alt_root = saetze.cache_verzeichnisse, integrieren.ROOT
    saetze.cache_verzeichnisse = lambda: [fix]   # Gesamtfassungs-Ausschnitt mit Art. 10 zweimal
    saetze._GF_INDEX.clear()
    d = Path(tempfile.mkdtemp(prefix="integrieren-art-"))
    try:
        integrieren.ROOT = d
        (d / "AustrianLawLean" / "ABGB").mkdir(parents=True)
        (d / "AustrianLawLean" / "ABGB" / "Uebergang1983.lean").write_text("-- NOR12160107\n", encoding="utf-8")
        e = lambda nor, **k: {"kurz": "ABGB", "gesetzesnummer": "10001622", "art": "Art.", "nummer": "10",  # noqa: E731
                              "dokumentnummer": nor, **k}
        # gefaltet wie in Paket 28 (vor der Korrektur): NOR12160107 als „historisch“ zu NOR12160106
        s = {"normen": [e("NOR12160106", dateien=["AustrianLawLean/ABGB/Uebergang1983.lean"], historisch=["NOR12160107"])]}
        (d / "stand.json").write_text(json.dumps(s), encoding="utf-8")
        integrieren.entfalten()
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(sorted(x["dokumentnummer"] for x in n) == ["NOR12160106", "NOR12160107"] and "historisch" not in n[0],
               f"--entfalten: {n}")
        pruefe(n[1].get("dateien") == ["AustrianLawLean/ABGB/Uebergang1983.lean"], f"--entfalten Dateien: {n[1]}")
        # Übergabe mit beiden Artikeln in ein stand.json, das nur den ersten kennt: kein Falten
        (d / "stand.json").write_text(json.dumps({"normen": [e("NOR12160106", dateien=["a.lean"])]}), encoding="utf-8")
        integrieren.stand_mergen({"normen": [e("NOR12160107", dateien=["b.lean"], hash="sha256:" + "1" * 64)]})
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(len(n) == 2 and n[0]["dateien"] == ["a.lean"] and "hash" not in n[0] and n[1]["dateien"] == ["b.lean"],
               f"Übergabe faltet nicht: {n}")
        # gleiche Bezeichnung, aber eindeutig im Gesetz (Art. 10 § 1): neue Dokumentnummer ist eine neue Fassung
        (d / "stand.json").write_text(json.dumps({"normen": [{**e("NOR40000001"), "art": "Art. 10 §", "nummer": "1"}]}),
                                      encoding="utf-8")
        integrieren.stand_mergen({"normen": [{**e("NOR40079126", dateien=["c.lean"]), "art": "Art. 10 §", "nummer": "1"}]})
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe(len(n) == 1 and n[0]["dateien"] == ["c.lean"], f"eindeutige Bezeichnung wird weiter zusammengeführt: {n}")
        # --eintraege: Einträge aus der Fassung-Zeile anlegen (Rückmeldung StGB: --hash-nachtragen legt keine an)
        (d / "stand.json").write_text(json.dumps({"normen": [{"kurz": "StGB", "gesetzesnummer": "10002296", "art": "§",
                                                              "nummer": "43", "dokumentnummer": "NOR40217845"}]}),
                                      encoding="utf-8")
        (d / "AustrianLawLean" / "StGB").mkdir()
        (d / "AustrianLawLean" / "StGB" / "Weisungen.lean").write_text(
            "/-!\n# W\n\nFassung: RIS, CC BY 4.0, StGB (Gesetzesnummer `10002296`): § 43 (`NOR40217845`), § 51 (`NOR40250135`),"
            "\n§ 52a (`NOR40235980`).\n\n-/\n", encoding="utf-8")
        integrieren.eintraege(["AustrianLawLean/StGB/Weisungen.lean"])
        integrieren.eintraege(["AustrianLawLean/StGB/Weisungen.lean"])   # idempotent
        n = json.loads((d / "stand.json").read_text(encoding="utf-8"))["normen"]
        pruefe([(x["nummer"], x["dokumentnummer"], x.get("dateien")) for x in n]
               == [("43", "NOR40217845", ["AustrianLawLean/StGB/Weisungen.lean"]),
                   ("51", "NOR40250135", ["AustrianLawLean/StGB/Weisungen.lean"]),
                   ("52a", "NOR40235980", ["AustrianLawLean/StGB/Weisungen.lean"])], f"--eintraege: {n}")
    finally:
        integrieren.ROOT, saetze.cache_verzeichnisse = alt_root, alt_cache
        saetze._GF_INDEX.clear()
        shutil.rmtree(d, ignore_errors=True)
    for arg in ("--help", "-h"):
        r = subprocess.run([sys.executable, str(ROOT / "tools" / "integrieren.py"), arg], capture_output=True, text=True)
        pruefe(r.returncode == 0 and "Traceback" not in r.stderr and "--nach-merge" in r.stdout, f"{arg}: {r.stderr[-300:]}")
    r = subprocess.run([sys.executable, str(ROOT / "tools" / "integrieren.py"), "--gibtsnicht"], capture_output=True, text=True)
    pruefe(r.returncode == 2 and "Traceback" not in r.stderr, f"unbekannte Option: {r.returncode} {r.stderr[-300:]}")


# Die Szenarien, jedes in seiner eigenen Kopie des Repos, in der Reihenfolge der Ausgabe
SZENARIEN = {
    "1 lauf 9001 9002": lambda: lauf(["9001", "9002"]),
    "2 lauf 9002 9001": lambda: lauf(["9002", "9001"]),
    "3 lauf mit Treiber": lambda: lauf(["9001", "9002"], treiber=True),
    "4 Treiberfälle": treiber_faelle,
    "5 alter Branch": alter_branch,
    "6 Richtung 0": lambda: alter_zweig_richtung(0),
    "7 Richtung 1": lambda: alter_zweig_richtung(1),
    "8 Richtung 2": lambda: alter_zweig_richtung(2),
    "9 Richtung 3": lambda: alter_zweig_richtung(3),
}


def szenarien(gruppe: list[str]) -> list[tuple[str, tuple]]:
    """Für `parallel.verteilen`: je Szenario (Ergebnis, Zahl der Fehler, Ausgabe). Ein Abbruch (`sh`) zählt als Fehler."""
    global fehler
    aus = []
    for name in gruppe:
        fehler, text, wert = 0, io.StringIO(), None
        with contextlib.redirect_stdout(text):
            try:
                wert = SZENARIEN[name]()
            except (Exception, SystemExit) as e:
                pruefe(False, f"{name}: abgebrochen: {type(e).__name__}: {e}")
        aus.append((name, (wert, fehler, text.getvalue())))
    return aus


def main() -> int:
    global fehler
    gleich_bezeichnet()
    erg = parallel.verteilen(szenarien, SZENARIEN)
    pruefe(list(erg) == list(SZENARIEN), f"nicht alle Szenarien gelaufen: {list(erg)}")
    for _, n, text in erg.values():
        print(text, end="")
        fehler += n
    a, b, c = (erg[k][0] for k in list(SZENARIEN)[:3])
    if a and b and c:
        pruefe(a == b, "Ergebnis hängt von der Reihenfolge ab")
        pruefe(c[0] == a[0], "mit Merge-Treiber: andere Einträge im Stand als ohne")
    print("OK: integrieren" if fehler == 0 else f"{fehler} Fehler")
    return 1 if fehler else 0


if __name__ == "__main__":
    sys.exit(main())
