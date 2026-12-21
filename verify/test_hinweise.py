#!/usr/bin/env python3
"""Tests für `tools/hinweise.py` an Mustern aus dem Review von Paket 21 (vor den Korrekturen, Commit 36fa2c0f).

Offline; die Rechtssatz-Prüfung bekommt einen kleinen Zwischenspeicher im Test. Aufruf: `python3 verify/test_hinweise.py`.
"""

from __future__ import annotations

import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools"))
import hinweise  # noqa: E402
import rechtsprechung  # noqa: E402

RS_TEXT = ("Der in § 443 Satz 2 aufgestellte Grundsatz gilt allgemein, mag sich die angeführte Bestimmung auch auf die "
           "Übernahme von Lasten beziehen; es bedeutet, daß eine grundbücherliche Eintragung den guten Glauben auch dann "
           "ausschließt, wenn der Betroffene sie nicht kennt ( SZ 60/237 ).")
rechtsprechung._INDEX = {"RS0011273": {"rs": ["RS0011273"], "dokumenttyp": "Rechtssatz", "text": {"Rechtssatz": RS_TEXT}}}

PROBE = '''/-!
# Probe
Die Pfandrechte stehen im Modul `PfandErwerbTitel` desselben Pakets und in `ABGB.Pfandrecht`; Gesetz `Kohleabgabegesetz`.
* **§ 443, OGH RS0011273** (`ECLI:AT:OGH0002:1991:RS0011273`): »Der in § 443 Satz 2 aufgestellte Grundsatz gilt allgemein«
* **RS0011273**: »eine grundbücherliche Eintragung schließt den guten Glauben immer aus«
* **RS0099999**: »Dieser Rechtssatz liegt nicht im Zwischenspeicher vor.«
UNGELESEN
-/

inductive Anspruch where
  | last (angemerkt : Bool)
  | persoenlichGegenVorigen

def gehtAufErwerberUeber (a : Anspruch) (erwerberHatBuchEingesehen : Bool) : Bool :=
  let _ := erwerberHatBuchEingesehen
  match a with
  | .last angemerkt => angemerkt
  | .persoenlichGegenVorigen => false

/-- **Befund (§ 443 Satz 1, Annahme):** Eine nicht angemerkte Last geht nach dem Wortlaut nicht über. -/
theorem nicht_angemerkte_last_geht_nicht_ueber (k : Bool) : gehtAufErwerberUeber (.last false) k = false := rfl

/-- **Befund (§ 443 Satz 2):** Ob der Erwerber das Buch eingesehen hat, ändert nichts. -/
theorem kenntnis_ohne_einfluss (a : Anspruch) : gehtAufErwerberUeber a true = gehtAufErwerberUeber a false := by
  cases a <;> rfl

/-- Verneinender Name, bejahende Aussage. -/
theorem kein_uebergang_bei_last : gehtAufErwerberUeber (.last true) false = true := rfl
'''

fehler = 0


def pruefe(b: bool, was: str) -> None:
    global fehler
    if not b:
        fehler += 1
        print("FEHLER:", was)


with tempfile.TemporaryDirectory() as d:
    p = Path(d) / "Probe.lean"
    p.write_text(PROBE, encoding="utf-8")
    f, h, zahl = hinweise.pruefen([p])
    alles = "\n".join(f + h)
    pruefe(any("[modulverweis]" in x and "PfandErwerbTitel" in x for x in f), f"PfandErwerbTitel: {f}")
    pruefe(not any("ABGB.Pfandrecht" in x for x in f + h), "ABGB.Pfandrecht gibt es")
    pruefe(not any("Kohleabgabegesetz" in x for x in f), "Gesetzesname ohne Modulkontext ist kein Fehler")
    pruefe(any("[name-unbekannt]" in x and "Kohleabgabegesetz" in x for x in h), "… aber ein Hinweis")
    pruefe(any("[ungelesen]" in x for x in f), "UNGELESEN")
    pruefe(sum("[rechtssatz]" in x for x in f) == 1 and "guten Glauben immer" in alles, f"Rechtssatz-Zitat: {f}")
    pruefe(zahl["geprueft"] == 2 and zahl["nicht_pruefbar"] == 1, f"Zählung {zahl}")
    pruefe(any("[umkehrschluss]" in x and "nicht_angemerkte_last_geht_nicht_ueber" in x for x in h), "Umkehrschluss § 443")
    pruefe(any("[tautologie]" in x and "let _" in x for x in h), "let _")
    pruefe(any("[tautologie]" in x and "kenntnis_ohne_einfluss" in x for x in h), "Satz über verworfenen Parameter")
    pruefe(any("[name]" in x and "kein_uebergang_bei_last" in x for x in h), "Name gegen Ergebnis")
    f2, h2, _ = hinweise.pruefen([p], nur_fehler=True)
    pruefe(f2 == f and not h2, "--nur-fehler zeigt nur Fehler")

# Angaben hinter einer RS-Nummer gegen den gespeicherten Rechtssatz (Rückmeldung StGB Paket 1: 18 falsche Zeilen)
rechtsprechung._INDEX["RS0093532"] = {"rs": ["RS0093532"], "dokumenttyp": "Rechtssatz", "ecli": "ECLI:AT:OGH0002:1992:RS0093532",
                                      "geschaeftszahl": ["15Os3/92", "11Os62/92 (11Os63/92)", "15Os143/05a"], "datum": "2005-11-10",
                                      "text": {"Rechtssatz": "x"}}
f_, h_ = hinweise.rechtssatz_angaben("* **RS0093532** (`ECLI:AT:OGH0002:1992:RS0093532`, 11 Os 63/92, 15 Os 143/05a; 2005-11-10)")
pruefe(not f_ and not h_, f"richtige Angaben: {f_} {h_}")
f_, h_ = hinweise.rechtssatz_angaben("* **RS0093532** (`ECLI:AT:OGH0002:1993:RS0093532`, 13 Os 1/92; 3. 4. 2019): »x«")
pruefe(len(f_) == 2 and any("ECLI" in x for _, x in f_) and any("13 Os 1/92" in x for _, x in f_), f"falsche ECLI/GZ: {f_}")
pruefe(len(h_) == 1 and "2019" in h_[0][1], f"Datum passt zu keiner GZ: {h_}")

# Schreibweise der Registerbuchstaben, Listen von RS-Nummern, Satzende, vom Rechtssatz genannte Entscheidung (Zwischenspeicher 19. 12. 2026)
rechtsprechung._INDEX["RS0133955"] = {"rs": ["RS0133955"], "dokumenttyp": "Rechtssatz", "ecli": "ECLI:AT:OGH0002:2022:RS0133955",
                                      "geschaeftszahl": ["10ObS161/21f; 10Obs51/26m"], "datum": "2026-08-25",
                                      "text": {"Rechtssatz": "x"}}
rechtsprechung._INDEX["RS0127198"] = {"rs": ["RS0127198"], "dokumenttyp": "Rechtssatz", "ecli": "ECLI:AT:OGH0002:2011:RS0127198",
                                      "geschaeftszahl": ["10Ob59/11s"], "datum": "2011-08-30",
                                      "text": {"Rechtssatz": "Die gegenteilige Entscheidung 8 ObA 250/95 ist vereinzelt geblieben."}}
f_, h_ = hinweise.rechtssatz_angaben("* RS0133955 Beisatz T4 (OGH 10 ObS 51/26m, 25. 8. 2026)")
pruefe(not f_, f"Obs/ObS gleich geschrieben: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("* RS0133955 (OGH 10 ObS 99/26m, 25. 8. 2026)")
pruefe(len(f_) == 1 and "10 ObS 99/26m" in f_[0][1], f"fremde GZ bleibt Fehler: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("* RS0127198 nennt die gegenteilige Entscheidung 8 ObA 250/95 „vereinzelt geblieben“")
pruefe(not f_, f"vom Rechtssatz selbst genannte GZ: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("* RS0127198 nennt 8 ObA 251/95 (falsch)")
pruefe(len(f_) == 1, f"nicht genannte GZ: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("OGH RS0127198, RS0133955, 10 ObS 77/25h, 1 Ob 5/20x")
pruefe(not f_, f"GZ nach einer RS-Liste gehört nicht zur letzten RS: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("OGH RS0133955, 10 ObS 77/25h")
pruefe(len(f_) == 1, f"einzelne RS vor Komma und GZ wird geprüft: {f_}")
f_, h_ = hinweise.rechtssatz_angaben("(RS0127198, siehe oben). OGH 10 ObS 77/25h (RS0133955)")
pruefe(not [x for x in f_ if "RS0127198" in x[1]], f"GZ nach dem Satzende gehört nicht zur RS davor: {f_}")

# Weitere RIS-Rechtssatz- und Entscheidungsnummern (RFE…, RG…, RGZ…, JJR…, 7-stellig ohne „RS“)
rechtsprechung._INDEX["RFE0000065"] = {
    "rs": ["RFE0000065"], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Die Nachfristsetzung muss eindeutig erkennen lassen, dass der Rücktritt droht."},
}
rechtsprechung._INDEX["RGZ0000006"] = {
    "rs": ["RGZ0000006"], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Bei der Bemessung des Schmerzengeldes ist auf die Gesamtheit der Umstände abzustellen."},
}
rechtsprechung._INDEX["JJR_20200101_OGH0002_0010OB00001_20A0000_001"] = {
    "id": "JJR_20200101_OGH0002_0010OB00001_20A0000_001", "rs": [], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Ein Formmangel wird durch die tatsächliche Erfüllung der Hauptleistungspflicht geheilt."},
}
rechtsprechung._INDEX["RS0000001"] = {
    "rs": ["RS0000001"], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Der Aufwertungsfaktor ist auf sieben Dezimalstellen zu runden."},
}
rechtsprechung._INDEX["RS0849998"] = {   # Köder: die Ziffern des Faktors dürfen nicht als RS-Nummer gelten
    "rs": ["RS0849998"], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Etwas ganz anderes."},
}
probe_weitere = (
    "* **LG Feldkirch RFE0000065**: »Die Nachfristsetzung muss eindeutig erkennen lassen, dass der Rücktritt droht.«\n"
    "* **LG Feldkirch RFE0000065**: »Die Nachfristsetzung ist völlig entbehrlich und nie erforderlich.«\n"
    "* **OLG Graz RGZ0000006**: »Bei der Bemessung des Schmerzengeldes ist auf die Gesamtheit der Umstände abzustellen.«\n"
    "* **OGH 0011273** (ohne RS-Präfix): »Der in § 443 Satz 2 aufgestellte Grundsatz gilt allgemein«\n"
    "* **RIS JJR_20200101_OGH0002_0010OB00001_20A0000_001**: »Ein Formmangel wird durch die tatsächliche Erfüllung der Hauptleistungspflicht geheilt.«\n"
    "* **RS0000001 (Faktor 0,0849998)**: »Der Aufwertungsfaktor ist auf sieben Dezimalstellen zu runden.«\n"
    "* **Betrag 1000000 Euro**: »Dieser Text hat keine Rechtssatznummer davor und bleibt nicht prüfbar.«\n"
)
r_w, g_w, n_w = hinweise.rechtssatz_zitate(probe_weitere)
pruefe(g_w == 6 and n_w == 1, f"weitere Nummern Zählung: geprueft={g_w}, nicht={n_w}")
pruefe(len(r_w) == 1 and "RFE0000065" in r_w[0][1], f"weitere Nummern Fehler: {r_w}")

# `[sic]` (Fehler im Original) und Einfügungen des Moduls in [..] gehören nicht zum Wortlaut
rechtsprechung._INDEX["RS0000002"] = {
    "rs": ["RS0000002"], "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Wer von Anfang an die Forderungen des Gläubigers ablehnt, führt keine hemmenden Verhandlungen. "
                           "Die Sache ist im Verletzen erledigt, denn es liegt nichts vor."},
}
probe_sic = (
    "* **RS0000002**: »Die Sache ist im Verletzen [sic] erledigt, denn es liegt nichts vor.«\n"
    "* **RS0000002**: »Wer von Anfang an die Forderungen des Gläubigers ab[lehnt]«, führt keine hemmenden Verhandlungen.\n"
    "* **RS0000002**: »Wer von Anfang an die Forderungen des Gläubigers [verweigert] nie wieder irgendwelche Zahlungen«, führt keine Verhandlungen.\n"
)
r_s, g_s, n_s = hinweise.rechtssatz_zitate(probe_sic)
pruefe(g_s == 3 and len(r_s) == 1 and r_s[0][0] == 3, f"sic/Einfügung: geprueft={g_s}, Fehler={r_s}")

# Endung einer ECLI ≠ Rechtssatznummer (LG Krems: ECLI …:2005:RKR0000015 gehört zu RKR0000210; RKR0000015 ist ein
# anderer Rechtssatz von 1999): Ein Treffer über die Endung mit anderer ECLI ist nicht prüfbar, kein Fehler.
rechtsprechung._INDEX["RKR0000015"] = {
    "rs": ["RKR0000015"], "ecli": "ECLI:AT:LG00129:1999:RKR0000015", "dokumenttyp": "Rechtssatz",
    "text": {"Rechtssatz": "Ein ganz anderer Rechtssatz zur Umsatzsteuer."},
}
probe_ecli = (
    "* **LG Krems ECLI:AT:LG00129:2005:RKR0000015**: »Bei offenkundigen hohen vorrangigen Pfandrechten hat die betreibende Partei«\n"
    "* **LG Krems ECLI:AT:LG00129:1999:RKR0000015**: »Ein ganz anderer Rechtssatz zur Umsatzsteuer.«\n"
    "* **LG Krems ECLI:AT:LG00129:1999:RKR0000015**: »Dieser Satz steht nicht im Rechtssatz von 1999.«\n"
)
r_e, g_e, n_e = hinweise.rechtssatz_zitate(probe_ecli)
pruefe(g_e == 2 and n_e == 1 and len(r_e) == 1 and r_e[0][0] == 3, f"ECLI-Endung: geprueft={g_e}, nicht={n_e}, Fehler={r_e}")

print("OK: hinweise" if fehler == 0 else f"{fehler} Fehler")
sys.exit(1 if fehler else 0)
