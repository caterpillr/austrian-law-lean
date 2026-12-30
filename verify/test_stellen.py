#!/usr/bin/env python3
"""Tests für `tools/saetze.py` (Zerlegung in Stellen) und `tools/stellen.py` (Abdeckung je Stelle).

Offline: Die Texte von ABGB §§ 460a, 466a, 466b, 466c liegen als RIS-Ausschnitt (CC BY 4.0) unter
`verify/fixtures/stellen/`. Die Probe `Probe21.lean` ordnet jede Stelle zu; die Tests lassen Tags weg und prüfen, dass
die Lücken gemeldet werden, die das Review von Paket 21 gefunden hat. Aufruf: `python3 verify/test_stellen.py`.
"""

from __future__ import annotations

import re
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import saetze  # noqa: E402
import stellen  # noqa: E402

FIX = ROOT / "verify" / "fixtures" / "stellen"
saetze.cache_verzeichnisse = lambda: [FIX]  # nur die Fixtures, nie das Netz
PROBE = (FIX / "Probe21.lean").read_text(encoding="utf-8")

fehler = 0


def pruefe(bedingung: bool, was: str) -> None:
    global fehler
    if not bedingung:
        fehler += 1
        print("FEHLER:", was)


def lauf(text: str, streng: bool = False) -> stellen.Ergebnis:
    with tempfile.TemporaryDirectory() as d:
        p = Path(d) / "Probe.lean"
        p.write_text(text, encoding="utf-8")
        stellen._TEXTE.clear()
        alt = stellen.lean_dateien
        stellen.lean_dateien = lambda: []  # nur die Probe
        try:
            return stellen.pruefen([p], streng=streng)
        finally:
            stellen.lean_dateien = alt


# 1. Satzgrenzen: Abkürzungen, Ordnungszahlen, Verweise
s = saetze.saetze("Das gilt nach § 5 Abs. 2 Z 1 bzw. lit. a nicht. Die Frist endet am 1. Jänner. Siehe § 462. Er zahlt.")
pruefe(len(s) == 4, f"Satzgrenzen: {s}")
s = saetze.saetze("Diesem ist die Einlösung der Forderung zu gestatten (§ 462). Der Verkauf ist z. B. öffentlich.")
pruefe(len(s) == 2, f"Klammer und z. B.: {s}")
s = saetze.saetze("Er wird im 2. Rang eingetragen. Das BGBl. I Nr. 120/2005. Ende.")
pruefe(len(s) == 3, f"Ordnungszahl und BGBl: {s}")

# 2. Zerlegung der Fixtures: Absätze, Sätze, Schlüssel im Schema von offenesrecht.at (+ /satz<M>)
st, _ = saetze.paragraph_stellen(nor="NOR40070099")
schl = [x.schluessel for x in st]
pruefe(schl[:5] == [f"10001622/p466b/abs1/satz{i}" for i in range(1, 6)], f"§ 466b Abs 1: {schl[:5]}")
pruefe("10001622/p466b/abs2" in schl and "10001622/p466b/abs4/satz2" in schl, f"§ 466b Abs 2/4: {schl}")
pruefe(len(st) == 10, f"§ 466b hat 10 Stellen, gefunden {len(st)}")
pruefe(st[5].bezeichnung == "§ 466b Abs 2", st[5].bezeichnung)
pruefe("10001622/p466b/abs2/satz1" in st[5].aliase, "Alias satz1 für einsätzigen Absatz")

# 3. Volle Probe: alles zugeordnet
e = lauf(PROBE)
pruefe(not e.fehler and not e.warnungen, f"volle Probe: {e.fehler + e.warnungen}")
pruefe(e.absaetze == 14 and e.saetze_n == 26, f"Kennzahlen {e.absaetze}/{e.saetze_n}")


def ohne(*zeilen_muster: str) -> str:
    t = PROBE
    for m in zeilen_muster:
        t = re.sub(r"^.*" + re.escape(m) + r".*\n", "", t, flags=re.M)
    return t


# 4. Bekannte Lücken aus Paket 21 (Review): Weglassen muss gemeldet werden
e = lauf(ohne("p466b/abs1/satz1:", "p466b/abs1/satz2:"))
w = "\n".join(e.warnungen)
pruefe("§ 466b Abs 1 Satz 1" in w and "§ 466b Abs 1 Satz 2" in w, f"§ 466b Abs 1 Satz 1/2 nicht gemeldet: {w}")
pruefe(not e.fehler, f"Satzlücke ist nur Warnung: {e.fehler}")
e = lauf(ohne("p466b/abs1/satz1:", "p466b/abs1/satz2:"), streng=True)
pruefe(len(e.fehler) == 2, f"--streng: Satzlücken sind Fehler: {e.fehler}")

t = ohne("p466b/abs4/satz1:").replace("@key p466b/abs2, p466b/abs4/satz1, p466b/abs4/satz2", "@key p466b/abs2")
e = lauf(t)
pruefe(any("§ 466b Abs 4" in f for f in e.fehler), f"§ 466b Abs 4 (ganzer Absatz) muss Fehler sein: {e.fehler}")

e = lauf(ohne("p466c/abs1/satz1:"))
pruefe(any("§ 466c Abs 1 Satz 1" in w for w in e.warnungen), f"§ 466c Abs 1 Satz 1: {e.warnungen}")

# 5. Formfehler: Schlüssel, den es nicht gibt; Begründung fehlt; ganzer Paragraph aus der Fassung-Zeile vergessen
e = lauf(PROBE.replace("@key p466c/abs5", "@key p466c/abs6"))
pruefe(any("p466c/abs6 gibt es im Text nicht" in f for f in e.fehler), f"falscher Schlüssel: {e.fehler}")
e = lauf(PROBE.replace("@key p466c/abs5", "@key p466c/abs5/z1"))
pruefe(any("p466c/abs5/z1 gibt es im Text nicht (vorhanden: abs5;" in f for f in e.fehler), f"zu tiefer Schlüssel: {e.fehler}")
e = lauf(PROBE.replace("p466a/abs2: Bedachtnahme auf die Interessen des Pfandgebers (Wertung ohne Rechtsfolge)", "p466a/abs2:"))
pruefe(any("ohne Begründung" in f for f in e.fehler), f"fehlende Begründung: {e.fehler}")
t = re.sub(r".*p460a.*\n", "", PROBE)
e = lauf(t)
pruefe(any("§ 460a Abs 1" in f for f in e.fehler) and any("§ 460a Abs 2" in f for f in e.fehler),
       f"§ 460a nur in der Fassung-Zeile: {e.fehler}")

# 6. Ohne Tags: kein Opt-in, keine Meldung
e = lauf(re.sub(r"@(key|nicht-modelliert)", "", PROBE))
pruefe(e.absaetze == 0 and not e.fehler, "ohne Tags kein Opt-in")

# 7. Bericht (Heuristik) findet nur genannte Stellen
with tempfile.TemporaryDirectory() as d:
    p = Path(d) / "Alt.lean"
    p.write_text("/-!\nFassung: § 466c (`NOR40070100`).\n\n§ 466c Abs 1 Satz 2, Abs 2 bis 5.\n-/\n", encoding="utf-8")
    b = stellen.bericht([p])
    pruefe("§ 466c Abs 1 Satz 1 (" in b and "§ 466c Abs 2 (" not in b, f"Bericht: {b}")

# 7b. `--bericht --paragraphen`: ein Modul, das `stand.json` beim Paragraphen nicht führt, zählt über seine Tags
with tempfile.TemporaryDirectory() as d:
    p = Path(d) / "Probe.lean"
    p.write_text(PROBE, encoding="utf-8")
    alt, alt_stand = stellen.lean_dateien, saetze._STAND
    stellen.lean_dateien = lambda: [p]
    saetze._STAND = {"normen": [{"kurz": "ABGB", "art": "§", "nummer": "466c", "gesetzesnummer": "10001622",
                                 "dokumentnummer": "NOR40070100"}]}
    stellen._TEXTE.clear()
    try:
        b = stellen.bericht([], [("10001622", "p466c@NOR40070100")])
    finally:
        stellen.lean_dateien, saetze._STAND = alt, alt_stand
    pruefe("(Probe)" in b and "alle genannt" in b and "kein Modul" not in b, f"Bericht ohne stand-Eintrag: {b}")

# 8. Paket 28 (Übergangsbestimmungen): gleich bezeichnete Artikel, „Art. 10 § 1“, Ziffern-Artikel, Abkürzungen.
#    Fixtures: RIS-Dokumente NOR12160106/NOR12160107 (Art. 10 aus BGBl. Nr. 566/1983 und 136/1983), NOR12160349/
#    NOR40070134 (Art. 32 aus 140/1997 und 120/2005), NOR40079126 (Art. 10 § 1), NOR40052796 (Art. 4 § 3) und ein
#    Ausschnitt der Gesamtfassung (Art. 3 dreimal, Art. 10 zweimal, Art. 32 zweimal).
s = saetze.saetze("Kundgemacht im JMVBl. Nr. 3/1950 und im RGBl. Nr. 207/1914. Siehe dRGBl. 1943 S. 1. Ende.")
pruefe(len(s) == 3, f"Amtsblätter: {s}")
s = saetze.saetze("Das ABl. Nr. L 12 vom 16. 1. 2001, S. 1 gilt. Das BGBl. I Nr. 120/2005 auch.")
pruefe(len(s) == 2, f"ABl. Nr. und S. 1: {s}")

N = lambda a, n, nor: {"kurz": "ABGB", "art": a, "nummer": n, "gesetzesnummer": "10001622", "dokumentnummer": nor}  # noqa: E731
STAND28 = {"normen": [N("Art.", "10", "NOR12160106"), N("Art.", "10", "NOR12160107"), N("Art. 10 §", "1", "NOR40079126"),
                      N("Art.", "32", "NOR12160349"), N("Art.", "32", "NOR40070134"), N("Art. 4 §", "3", "NOR40052796")]}
stand_alt = saetze._STAND
saetze._STAND = STAND28


def schl(nor: str) -> list[str]:
    return [x.schluessel.split("/", 1)[1] for x in saetze.paragraph_stellen(nor=nor)[0]]


a = schl("NOR12160106")
b = schl("NOR12160107")
pruefe(a[:3] == ["art10@NOR12160106/z1", "art10@NOR12160106/z2/abs1", "art10@NOR12160106/z2/abs2"], f"Art. 10 (566/1983): {a}")
pruefe(len(b) == len(set(b)) and "art10@NOR12160107/z3/abs1/satz2" in b and "art10@NOR12160107/z2/litb" in b,
       f"Art. 10 (136/1983): Ziffern, Absätze, lit: {b}")
pruefe(not set(a) & set(b), "Art. 10 beider Gesetze: getrennte Schlüssel")
pruefe(schl("NOR40079126") == ["art10p1/abs1", "art10p1/abs2"], f"Art. 10 § 1: {schl('NOR40079126')}")
pruefe(schl("NOR40052796")[0] == "art4p3/abs1/satz1", f"Art. 4 § 3: {schl('NOR40052796')}")
c = schl("NOR40070134")
pruefe(c[0].startswith("art32@NOR40070134/") and len(c) == len(set(c)), f"Art. 32 (120/2005): {c}")
pruefe(len(schl("NOR12160349")) == 20, "Art. 32 (140/1997): 20 Stellen")

for pid in ("art10", "art32"):
    try:
        saetze.aufloesen("10001622", pid)
        pruefe(False, f"{pid} ohne Dokumentnummer muss mehrdeutig sein")
    except saetze.Mehrdeutig as e:
        pruefe("@NOR" in str(e) and "AGENTS.md 3d" in str(e), str(e))
pruefe(saetze.aufloesen("10001622", "art10p1") == ("NOR40079126", "art10p1"), "art10p1 eindeutig")
pruefe(saetze.aufloesen("10001622", "art10p1@NOR40079126")[1] == "art10p1", "@NOR bei eindeutiger Kennung fällt weg")
try:
    saetze.aufloesen("10001622", "art10@NOR12160349")
    pruefe(False, "falsche Dokumentnummer zu Art. 10 nicht erkannt")
except saetze.TextFehlt as e:
    pruefe("Art. 32" in str(e), str(e))
# Abbildung auf offenesrecht.at: art10p1 → art101, zweiter gleichnamiger Artikel mit den letzten vier Ziffern
pruefe([saetze.offenes_recht_pid("10001622", x) for x in ("art10@NOR12160106", "art10@NOR12160107", "art10p1")]
       == ["art10", "art10_0107", "art101"], "Kennungen offenesrecht.at")

# Dokumentkopf „Art. 1 § 1“ (AlVG) passt zu § 1, aber nicht zu § 11 und nicht zu Art. 1 ohne Paragraph (#1159)
pruefe(saetze.kopf_passt("Art. 1 § 1", "p1"), "Art. 1 § 1 passt zu § 1")
pruefe(saetze.kopf_passt("§ 1", "p1"), "§ 1 passt zu § 1")
pruefe(not saetze.kopf_passt("Art. 1 § 11", "p1"), "Art. 1 § 11 passt nicht zu § 1")
pruefe(not saetze.kopf_passt("Art. 1 § 1", "p11"), "Art. 1 § 1 passt nicht zu § 11")
pruefe(not saetze.kopf_passt("Art. 1", "p1"), "Art. 1 passt nicht zu § 1")
pruefe(not saetze.kopf_passt("§ 1", "art1p1"), "§ 1 passt nicht zu Art. 1 § 1")

# Kein stiller Rückfall auf die Gesamtfassung: fehlt das Dokument, gibt es bei mehrdeutiger Bezeichnung keinen Text
with tempfile.TemporaryDirectory() as d:
    import shutil
    shutil.copy(FIX / "GF_10001622_2026-12-15.html", d)
    alt = saetze.cache_verzeichnisse
    saetze.cache_verzeichnisse = lambda: [Path(d)]
    saetze._GF_INDEX.clear()
    saetze._GF_CACHE.clear()
    try:
        saetze.stellen_zu("10001622", "art10@NOR12160107")
        pruefe(False, "Art. 10 ohne Dokument darf nicht aus der Gesamtfassung kommen")
    except saetze.TextFehlt as e:
        pruefe("NOR12160107" in str(e) and "--holen" in str(e), str(e))
    pruefe(saetze.rohtext("NOR12160107") is None, "rohtext: kein Gesamtfassungs-Block bei mehrdeutigem Art. 10")
    pruefe(saetze.stellen_zu("10001622", "art10p1")[0][0].schluessel == "10001622/art10p1/abs1", "eindeutig: Gesamtfassung")
    saetze.cache_verzeichnisse = alt
    saetze._GF_INDEX.clear()
    saetze._GF_CACHE.clear()

# Modul mit Fassung-Zeile: „Art. 10 § 1“ und „Art. 4 § 3“ werden geprüft; Art. 10 ohne Dokumentnummer ist ein Fehler
P28 = """/-!
# Probe Paket 28

Fassung: RIS, CC BY 4.0, ABGB (Gesetzesnummer `10001622`): Art. 10 (`NOR12160107`), Art. 10 § 1 (`NOR40079126`), Art. 4 § 3 (`NOR40052796`).

* @nicht-modelliert art10@NOR12160107: Übergangsbestimmung
* @nicht-modelliert art10p1: Sachwalterrecht
* @nicht-modelliert art4p3: Abstammung
-/
"""
e = lauf(P28, streng=True)
pruefe(not e.fehler and not e.warnungen and e.absaetze == 10, f"Probe 28: {e.fehler + e.warnungen} {e.absaetze}")
e = lauf(P28.replace("* @nicht-modelliert art4p3: Abstammung\n", ""), streng=True)
pruefe(any("Art 4 § 3 Abs 1 (10001622/art4p3/abs1)" in f for f in e.fehler), f"Art. 4 § 3 aus der Fassung-Zeile: {e.fehler}")
e = lauf(P28.replace("* @nicht-modelliert art10p1: Sachwalterrecht\n", "").replace(
    "* @nicht-modelliert art4p3: Abstammung", "* @key art4p3 @nicht-modelliert art10p1: Sachwalterrecht"), streng=True)
pruefe(not e.fehler, f"@nicht-modelliert hinter @key auf derselben Zeile: {e.fehler}")
e = lauf(P28.replace("art10@NOR12160107:", "art10:"), streng=True)
pruefe(any("gibt es mehrmals" in f for f in e.fehler), f"art10 ohne Dokumentnummer: {e.fehler}")
e = lauf(P28.replace("art10@NOR12160107:", "art10@NOR12160106:"), streng=True)
pruefe(any("10001622/art10@NOR12160107/z1" in f for f in e.fehler), f"anderer Art. 10 deckt nicht ab: {e.fehler}")

# paket_vorbereiten: Ausgabe direkt ins Verzeichnis, Modulname je Änderungsgesetz, laut bei fehlendem Text
import paket_vorbereiten as pv  # noqa: E402
pruefe(pv.uebergang_name("BGBl. Nr. 136/1983", ["BGBl. Nr. 136/1983", "BGBl. Nr. 566/1983"]) == "Uebergang1983Nr136",
       "Uebergang1983Nr136")
pruefe(pv.uebergang_name("BGBl. I Nr. 120/2005", ["BGBl. I Nr. 120/2005"]) == "Uebergang2005", "Uebergang2005")
pu = {"bgbl": "BGBl. Nr. 136/1983", "bezeichnung": "Art. 10", "pid": "art10@NOR12160107", "art": "Art", "nummer": "10"}
pruefe(pv.rechtsprechung_norm("ABGB", pu) is None and "nicht abgefragt" in pv.nicht_abfragbar("ABGB", pu)
       and "--suchworte" in pv.nicht_abfragbar("ABGB", pu), "Übergangsartikel: Rechtsprechung nicht abgefragt")
pruefe(pv.rechtsprechung_norm("ABGB", dict(pu, bgbl=None, pid="art10p1")) == "ABGB Art10 §1", "Art. 10 § 1 abfragbar")
with tempfile.TemporaryDirectory() as d:
    pk = Path(d) / "pakete.json"
    pk.write_text('[{"nr": 28, "dokumente": [["§ 0", "NOR11002319"], ["Art. 10", "NOR12160106"], ["Art. 10", "NOR12160107"], '
                  '["Art. 32", "NOR40070134"], ["Art. 3", "NOR99999999"]]}]', encoding="utf-8")
    import contextlib
    import io
    err = io.StringIO()
    with contextlib.redirect_stderr(err), contextlib.redirect_stdout(io.StringIO()):
        rc = pv.main(["28", "--pakete", str(pk), "--aus", str(Path(d) / "aus"), "--ohne-rechtsprechung", "--offline"])
    aus = Path(d) / "aus"
    pruefe(rc == 1 and "TEXT FEHLT: Art. 3 (NOR99999999)" in err.getvalue(), f"fehlender Text laut: rc={rc} {err.getvalue()}")
    pruefe((aus / "stellen.md").exists() and not (aus / "28").exists(), "Ausgabe nicht verschachtelt")
    md = (aus / "stellen.md").read_text(encoding="utf-8")
    pruefe("nicht angeboten: Titel und Fundstellen" in md, "§ 0 nicht angeboten")
    pruefe("<Datum>" not in "".join(x.read_text(encoding="utf-8") for x in (aus / "module").iterdir()), "kein <Datum>")
    pruefe("art10@NOR12160106/z1" in md and "art10@NOR12160107/z1" in md and "art32@NOR40070134" in md, "Schlüssel in stellen.md")
    mods = sorted(x.name for x in (aus / "module").iterdir())
    pruefe(mods == ["Uebergang1983Nr136.kopf.lean", "Uebergang1983Nr566.kopf.lean", "Uebergang2005.kopf.lean"], f"Module: {mods}")
saetze._STAND = stand_alt

# Rückmeldung StGB Paket 2: Leerzeichen an Blockgrenzen, Kopf-Zitate, erster Lauf der Rechtsprechung
e = saetze.einheiten_aus_html('<div class="Abs AlignJustify"><span>Die Frist beträgt</span></div><p class="ErlText">'
                              'fünfzehn Jahre,</p><div class="SchlussteilE0_5">wenn auf … erkannt worden ist;</div>')
pruefe(e and e[0].text.startswith("Die Frist beträgt fünfzehn Jahre, wenn"), f"Blockgrenze ist Wortgrenze: {e}")
pruefe(pv.zitat("Er sagt „ja“ (Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 1/2020) und geht.") == "Er sagt … ja … und geht.",
       pv.zitat("Er sagt „ja“ (Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 1/2020) und geht."))
pruefe(pv.anfang("Besteht eine solche Befürchtung, so ist in einem forensisch-therapeutischen Zentrum unterzubringen.")
       == "Besteht eine solche Befürchtung, so ist in einem …", pv.anfang("Besteht eine solche Befürchtung, so ist in "
       "einem forensisch-therapeutischen Zentrum unterzubringen."))
import zitate  # noqa: E402
pruefe(zitate.norm("BGBl. Nr. 210/1958 , entsprechenden ( § 5 )") == zitate.norm("BGBl. Nr. 210/1958, entsprechenden (§ 5)"),
       "zitate.norm: Leerraum an Tag-Grenzen")
import rechtsprechung  # noqa: E402
with tempfile.TemporaryDirectory() as d:
    alt_eigen = rechtsprechung.EIGEN
    rechtsprechung.EIGEN = Path(d) / "neu" / "judikatur"   # gibt es beim Start noch nicht
    try:
        rechtsprechung._speichern({"id": "JJR_TEST", "rs": ["RS0000001"], "text": "x"})
        pruefe(rechtsprechung.dokument("JJR_TEST") is not None, "eben gespeicherter Rechtssatz wird im selben Lauf gefunden")
    finally:
        rechtsprechung.EIGEN = alt_eigen

# Absatzzahl als Aufzählungssymbol, die Ziffer steht im Text (§ 117 Abs 7 EStG 1988, § 1 Abs 2 KfzStG 1992)
_li = lambda e, sym, txt: (f'<li><div class="SymE{e}"><div class="AufzaehlungE{e}"><span>{sym}</span></div></div>'
                           f'<div class="content"><div class="AufzaehlungE{e} AlignJustify"><span>{txt}</span></div></div></li>')
e = saetze.einheiten_aus_html('<div class="Abs AlignJustify"><span class="Absatzzahl">(6)</span><span>Satz sechs.</span></div><ol>'
                              + _li(1, " (7)", "1. Erste Ziffer.") + _li(1, " 2.", "Zweite Ziffer.") + '</ol>')
pfade = ["/".join(k + v for k, v in x.pfad) for x in e]
pruefe(pfade == ["Abs6", "Abs7/Z1", "Abs7/Z2"] and e[1].text == "Erste Ziffer.", f"(7) als Symbol, Z 1 im Text: {pfade}")
e = saetze.einheiten_aus_html('<div class="Abs AlignJustify"><span class="Absatzzahl">(1)</span><span>Eins.</span></div><ol>'
                              + _li(1, " (2)", "1. Erste.") + _li(2, " 2.", "Zweite.") + '</ol>')
pfade = ["/".join(k + v for k, v in x.pfad) for x in e]
pruefe(pfade == ["Abs1", "Abs2/Z1", "Abs2/Z2"], f"Folgeziffer eine Ebene tiefer ist Geschwister: {pfade}")
pruefe([x.text for x in e] == ["Eins.", "Erste.", "Zweite."], f"Texte ohne Ziffer: {[x.text for x in e]}")
e = saetze.einheiten_aus_html('<div class="Abs AlignJustify"><span class="Absatzzahl">(1)</span><span>Eins.</span></div><ol>'
                              + _li(1, " (2)", "1. Jänner 2020 ist der Stichtag.") + '</ol>')
pfade = ["/".join(k + v for k, v in x.pfad) for x in e]
pruefe(pfade == ["Abs1", "Abs2"] and e[1].text.startswith("1. Jänner"), f"Datum am Textanfang ist keine Ziffer: {pfade}")

print("OK: stellen" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
