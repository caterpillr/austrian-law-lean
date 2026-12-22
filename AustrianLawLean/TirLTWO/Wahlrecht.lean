import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.LTWO.Ausschluss
import AustrianLawLean.Landesverfassung.Wahlrecht

/-!
# Tiroler Landtagswahlordnung 2017: Wahlrecht (§ 2) und Wählbarkeit (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der geltenden Fassung am 21. Dezember 2026 (Gesamtfassung), CC BY 4.0. Tiroler
Landtagswahlordnung 2017 – TLWO 2017, LGBl. Nr. 74/2017 (Gesetzesnummer `20000686`). Dokumentnummern (NOR): § 2 `LTI40039983`,
§ 3 `LTI40039984`, § 4 `LTI40055492`, § 17 `LTI40055499`; Tiroler Landesordnung 1989 Art 17 `LTI40034467`. § 2 Abs 2 steht in `LTI40039983`, § 4 Abs 1 in `LTI40055492`.

Zitate (wörtlich):
* **§ 2 Abs 1 lit a und b:** „a) österreichische Staatsbürger, die in Tirol ihren Hauptwohnsitz haben, spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind, und b) österreichische Staatsbürger, die vor der Verlegung ihres Hauptwohnsitzes in das Ausland diesen in Tirol hatten, spätestens am Tag der Wahl das 16. Lebensjahr vollendet haben und vom Wahlrecht nicht ausgeschlossen sind, für die Dauer ihres Aufenthaltes im Ausland, längstens aber für zehn Jahre.“
* **§ 2 Abs 2:** „Das Vorliegen der Voraussetzungen nach Abs. 1 ist, abgesehen vom Wahlalter, nach dem Stichtag zu beurteilen.“
* **§ 3:** „Zum Landtag wählbar sind österreichische Staatsbürger, die in Tirol ihren Hauptwohnsitz haben, spätestens am Tag der Wahl das 18. Lebensjahr vollendet haben und von der Wählbarkeit nicht ausgeschlossen sind. Das Vorliegen dieser Voraussetzungen ist, abgesehen vom Wahlalter, nach dem Stichtag zu beurteilen.“
* **Art 17 Abs 3 Tiroler Landesordnung 1989:** „Zum Landtag wählbar ist jeder nach Abs. 2 lit. a zum Landtag Wahlberechtigte, der spätestens am Tag der Wahl das 18. Lebensjahr vollendet hat.“ (Lit a: Landesbürger, nicht vom Wahlrecht ausgeschlossen.)
* **§ 4 Abs 3 und 4:** Ausschluss von der Wählbarkeit, Wortlaut siehe `AustrianLawLean.LTWO.Ausschluss`. Frist: „Der Ausschluss nach Abs. 3 endet nach sechs Monaten.“

## Rechtsprechung

Abgefragt im RIS (Vfgh, Suchworte ‚Landtagswahl Wahlberechtigung‘): keine Entscheidung, die § 2 oder § 3 dieser Ordnung
auslegt. Die Modelle dieser Datei sind der Gesetzeswortlaut.

## Befunde

* **Auslandsfall (`tirol_auslaender_wahlberechtigt`):** Ein Auslandstiroler ist für die Dauer des Aufenthaltes im Ausland,
  längstens aber zehn Jahre, wahlberechtigt, aber nicht wählbar (§ 3 verlangt den Hauptwohnsitz in Tirol; Beispiel, der
  Allsatz ist `tir_ohne_wohnsitz_nicht_waehlbar`).
* **Wählbar heißt wahlberechtigt (`tir_waehlbar_ja_wahlberechtigt`):** Nach Art 17 Abs 3 Landesordnung sind nur
  Wahlberechtigte wählbar; wer vom Wahlrecht ausgeschlossen ist, ist es nicht (§ 3 TLWO nennt das nicht selbst).
* **Die Grenze der zehn Jahre (`tir_auslandszeit_grenze`):** 120 Monate zulässig, ein Tag mehr nicht.
* **Wahlalter am Wahltag (`tir_wahlalter_am_wahltag`, `tir_wahlalter_gegenlesart`):** Vollendung mit Beginn des Geburtstags
  (Lesart).

## Annahmen (Lesarten)

(1) Das Wahlalter am Tag der Wahl wird nach dem Beginn des Geburtstags beurteilt (`Datum.vollendetAmAnfang`, § 903 ABGB).
(2) Die übrigen Voraussetzungen, auch der Ausschluss von der
Wählbarkeit, sind Tatsachen zum Stichtag (§ 2 Abs 2, § 3 Satz 2). (3) Die Auslandszeit zählt seit der
Verlegung des Hauptwohnsitzes, in Monaten und Tagen. (4) Der Ausschluss vom Wahlrecht nach § 4 Abs 1 (über § 22 NRWO) ist Tatsache.

## Nicht modelliert

Der Stichtag selbst (nicht gelesen), die
Wählerevidenz für Wahlberechtigte im Ausland (§ 17), das Begehren auf Aufnahme ins Wählerverzeichnis, wenn der Ausschluss vom Wahlrecht nach dem Stichtag endet (§ 4 Abs 2), die Wahlkarte, der Widerruf der bedingten Nachsicht (§ 4 Abs 4
letzter Satz), die Vorhaft-Regel (Tatsache als Eingabe).

-/

-- Modultabelle: §§ 2 bis 4 Tiroler Landtagswahlordnung 2017, Art 17 Landesordnung: Wahlrecht und Wählbarkeit | `tir_ohne_wohnsitz_nicht_waehlbar`, `tir_waehlbar_ja_wahlberechtigt`

namespace AustrianLawLean.TirLTWO

open AustrianLawLean.Grundlagen
open AustrianLawLean.LTWO
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tatsachen über eine Person. Alle Felder sind Pflicht; es gibt keine stillen Voreinstellungen. -/
structure Person where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 1 lit a und b, § 3). -/
  staatsbuergerschaft : Bool
  /-- Hauptwohnsitz in Tirol am Stichtag (§ 2 Abs 1 lit a, § 3). -/
  hauptwohnsitzTirol : Bool
  /-- Vor der Verlegung des Hauptwohnsitzes ins Ausland in Tirol (§ 2 Abs 1 lit b). -/
  auslandVorher : Bool
  /-- Der Aufenthalt im Ausland dauert noch an. -/
  aufenthaltImAusland : Bool
  /-- Dauer seit der Verlegung des Hauptwohnsitzes ins Ausland bis zum Stichtag. -/
  auslandDauer : Dauer
  /-- Ausschluss vom Wahlrecht nach § 4 Abs 1 (Tatsache). -/
  wahlrechtAusgeschlossen : Bool
  /-- Gerichtliche Verurteilungen (§ 4 Abs 3), je Urteil mit der Tatsache, dass sein Ausschluss am Stichtag
  besteht (§ 3 Satz 2, § 4 Abs 4). Eingabe nur für Urteile mit Vorsatz, Offizialdelikt, inländischem Gericht und Rechtskraft,
  ohne Widerruf der Nachsicht. -/
  urteile : List (Verurteilung × Bool)

/-- § 2 Abs 1 lit b: Auslandsfall für die Dauer des Aufenthaltes, längstens zehn Jahre (120 Monate, kein Tag mehr). -/
def auslandWahlberechtigt (p : Person) : Bool :=
  p.auslandVorher && p.aufenthaltImAusland && !p.auslandDauer.uebersteigt 120

/-- § 2 Abs 1 (Wahlberechtigung): Staatsbürgerschaft, Wahlalter am Tag der Wahl, kein Ausschluss, und lit a oder lit b. -/
def wahlberechtigt (p : Person) (wahltag : Datum) : Bool :=
  p.staatsbuergerschaft && Datum.vollendetAmAnfang p.geburt wahltag 16 && !p.wahlrechtAusgeschlossen &&
    (p.hauptwohnsitzTirol || auslandWahlberechtigt p)

/-- § 3 (Wählbarkeit) mit Art 17 Abs 3 Landesordnung: Staatsbürgerschaft, Hauptwohnsitz in Tirol, kein Ausschluss vom
Wahlrecht, 18 am Tag der Wahl, und kein Ausschluss nach § 4 Abs 3. -/
def waehlbar (p : Person) (wahltag : Datum) : Wertung :=
  if p.staatsbuergerschaft && p.hauptwohnsitzTirol && Datum.vollendetAmAnfang p.geburt wahltag 18 &&
      !p.wahlrechtAusgeschlossen then
    nicht (wahlbarkeitsAusschluss p.urteile)
  else .nein

/-- Musterperson ohne Besonderheiten. -/
def mustPerson : Person where
  geburt := ⟨2000, 6, 1⟩
  staatsbuergerschaft := true
  hauptwohnsitzTirol := true
  auslandVorher := false
  aufenthaltImAusland := false
  auslandDauer := ⟨0, 0⟩
  wahlrechtAusgeschlossen := false
  urteile := []

/-- Wahlalter: am Geburtstag ist man wahlberechtigt, am Tag davor nicht. -/
theorem tir_wahlalter_am_wahltag :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 14⟩ 16 = false := by decide

/-- Gegenlesart zu Annahme (1): Nach dem Ablauf des Geburtstags (`Datum.vollendetNachAblauf`) wäre das Alter am Wahltag, der
der 16. Geburtstag ist, noch nicht vollendet. -/
theorem tir_wahlalter_gegenlesart :
    Datum.vollendetAmAnfang ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = true ∧
      Datum.vollendetNachAblauf ⟨2010, 3, 15⟩ ⟨2026, 3, 15⟩ 16 = false := by decide

/-- Person mit Auslandsfall, `m` Monate und `t` Tage im Ausland, ohne Hauptwohnsitz in Tirol. -/
def auslandPerson (m : Nat) (t : Fin 31 := 0) : Person :=
  { mustPerson with hauptwohnsitzTirol := false, auslandVorher := true, aufenthaltImAusland := true, auslandDauer := ⟨m, t⟩ }

/-- Auslandszeit: 120 Monate sind noch zulässig, ein Tag mehr nicht. -/
theorem tir_auslandszeit_grenze :
    auslandWahlberechtigt (auslandPerson 120) = true ∧ auslandWahlberechtigt (auslandPerson 120 1) = false := by
  decide

/-- Auslandstiroler: wahlberechtigt, aber nicht wählbar. -/
theorem tirol_auslaender_wahlberechtigt :
    wahlberechtigt (auslandPerson 24) ⟨2026, 3, 15⟩ = true ∧ waehlbar (auslandPerson 24) ⟨2026, 3, 15⟩ = .nein := by
  decide

/-- Nicht-Leerheit: die Musterperson am 1. 6. 2018 (18 Jahre) ist wahlberechtigt und wählbar. -/
theorem tir_muster_wahlberechtigt_und_waehlbar :
    wahlberechtigt mustPerson ⟨2018, 6, 1⟩ = true ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

/-- Wählbarkeit mit 18: am 18. Geburtstag wählbar, am Tag davor nicht (Musterperson, Geburt 1. 6. 2000). -/
theorem tir_wahlbar_alter_18_grenze :
    waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja ∧ waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein := by decide

/-- Ohne Hauptwohnsitz in Tirol und ohne Auslandsfall ist niemand wahlberechtigt. -/
theorem tir_ohne_wohnsitz_kein_wahlrecht (p : Person) (wahltag : Datum)
    (h1 : p.hauptwohnsitzTirol = false) (h2 : p.auslandVorher = false) :
    wahlberechtigt p wahltag = false := by
  simp [wahlberechtigt, auslandWahlberechtigt, h1, h2]

/-- Ohne Hauptwohnsitz in Tirol ist niemand wählbar. -/
theorem tir_ohne_wohnsitz_nicht_waehlbar (p : Person) (wahltag : Datum) (h1 : p.hauptwohnsitzTirol = false) :
    waehlbar p wahltag = .nein := by
  simp [waehlbar, h1]

/-- **Satz (wählbar heißt wahlberechtigt):** Wer nach dem Modell wählbar ist, ist auch wahlberechtigt. -/
theorem tir_waehlbar_ja_wahlberechtigt (p : Person) (wahltag : Datum) (h : waehlbar p wahltag = .ja) :
    wahlberechtigt p wahltag = true := by
  unfold waehlbar at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    obtain ⟨⟨⟨hs, hw⟩, h18⟩, ha⟩ := hc
    have h16 := Landesverfassung.Wahlrecht.vollendet_monoton p.geburt wahltag 16 18 (by omega) h18
    simp [wahlberechtigt, hs, hw, h16, ha]
  · simp at h

/-- **Satz (Altersgrenze der Landesordnung):** Wer wählbar ist, erfüllt das passive Wahlalter des Art 17 Abs 3
(`Landesverfassung.Wahlrecht`; dort ist nur das Alter geprüft). -/
theorem tir_waehlbar_ja_alter_verfassung (p : Person) (wahltag : Datum) (h : waehlbar p wahltag = .ja) :
    Landesverfassung.Wahlrecht.passivesWahlrecht .tirol p.geburt wahltag = .ja := by
  unfold waehlbar at h
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    simp [Landesverfassung.Wahlrecht.passivesWahlrecht, Landesverfassung.Wahlrecht.passivesWahlalter,
      Landesverfassung.Wahlrecht.urteil, Landesverfassung.Tabelle.zelle, hc.1.2]
  · simp at h

/-- Vom Wahlrecht ausgeschlossen: weder wahlberechtigt noch wählbar. -/
theorem tir_ausgeschlossen_nicht_waehlbar :
    wahlberechtigt { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = false ∧
      waehlbar { mustPerson with wahlrechtAusgeschlossen := true } ⟨2026, 3, 15⟩ = .nein := by decide

/-- Person mit einem Urteil, dessen Ausschluss noch läuft. -/
def verurteiltPerson (u : Verurteilung) : Person :=
  { mustPerson with urteile := [(u, true)] }

/-- Sechs Monate und ein Tag unbedingt machen bei laufendem Ausschluss unwählbar, sechs Monate nicht; teilbedingt
bleibt offen. -/
theorem tir_ausschluss_beispiel :
    waehlbar (verurteiltPerson (strafe .unbedingt 6 1)) ⟨2026, 3, 15⟩ = .nein ∧
      waehlbar (verurteiltPerson (strafe .unbedingt 6)) ⟨2026, 3, 15⟩ = .ja ∧
      waehlbar (verurteiltPerson (strafe .teilbedingt 8)) ⟨2026, 3, 15⟩ = .offen := by
  decide
/-- Am Tag vor dem 16. Geburtstag nicht wahlberechtigt, am Geburtstag schon; am Tag vor dem 18. nicht wählbar. -/
theorem tir_wahlalter_entscheidung :
    wahlberechtigt mustPerson ⟨2016, 5, 31⟩ = false ∧ wahlberechtigt mustPerson ⟨2016, 6, 1⟩ = true ∧
      waehlbar mustPerson ⟨2018, 5, 31⟩ = .nein ∧ waehlbar mustPerson ⟨2018, 6, 1⟩ = .ja := by decide

end AustrianLawLean.TirLTWO
