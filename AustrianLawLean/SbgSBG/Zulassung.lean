import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Sozialbetreuungsberufegesetz: Stufen, Mindestalter, Ausbildungsumfang, Fortbildung, Vertrauenswürdigkeit, Strafen

Fassung: RIS, geltende Fassung am 29. Dezember 2026, Gesetzesnummer 20000616. Modelliert wird die Fassung seit dem
22. Juli 2025 (`geltungsbeginn`, Novelle LGBl. Nr. 67/2025). Dokumentnummern dieser Fassung: § 16 LSB40029456,
§ 22 LSB40010388 (seit 1. März 2009 unverändert), § 23 LSB40029458, § 26 LSB40010392 (seit 1. März 2009 unverändert).
Vor dem 22. Juli 2025 galt für § 23 Abs 2 eine andere Fassung (LSB40010389): dort lag das Mindestalter der Fach-
Sozialbetreuerin bei 19 Jahren; das ist hier nicht modelliert und gilt nicht mehr.

§ 23 Abs 2 Salzburger SBG (Fassung seit 22. 7. 2025): „Das erforderliche Mindestalter beträgt 18 Jahre.“

§ 23 Abs 5 Salzburger SBG (Ausschnitt): „Nicht vertrauenswürdig ist, 1. wer wegen einer oder mehrerer mit Vorsatz
begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe verurteilt worden ist, solange die
Verurteilung nicht getilgt ist; und 2. wenn nach der Eigenart der strafbaren Handlung, deretwegen die Verurteilung
erfolgt ist, und nach der Persönlichkeit der verurteilten Person die Begehung der gleichen oder einer ähnlichen
strafbaren Handlung bei Ausübung eines Sozialbetreuungsberufs zu befürchten ist.“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Funktionen mit Datum (`altersErfuellt`, `darfFuehren`) rechnen nur ab dem 22. Juli 2025; davor steht `offen`. Die
Ausbildungstabellen haben kein Datum: sie stammen aus der Fassung seit 22. Juli 2025 (§ 16, LSB40029456) bzw. aus der
Fassung seit 1. März 2009 (§§ 17, 18). Die Fortbildung (§ 22) gilt seit dem Inkrafttreten am 1. März 2009 unverändert
und ist ab dort gerechnet.

## Befunde

* **Mindestalter einheitlich 18 (§ 23 Abs 2):** Die Heimhelferin, die Fach- und die Diplom-Sozialbetreuerin brauchen
  dasselbe Alter. Das unterscheidet Salzburg von Niederösterreich (19 und 20 Jahre); der Satz `mindestalter_einheitlich`
  beweist das nur für dieses Modell. Maßgeblich ist die Fassung seit dem 22. Juli 2025; die Vorfassung ist hier nicht gerechnet.
* **Vollendung des Lebensjahrs:** Für einen Stichtag ist das Lebensjahr am Geburtstag vollendet, am Vortag noch nicht;
  beide VwGH-Entscheidungen (95/08/0240, 84/03/0354) führen für einen Tag zu diesem Ergebnis (`altersErfuellt`, Vortag: nein).
* **Vorbestraft ist nicht von selbst untauglich:** § 23 Abs 5 verlangt beide Teile („und“). Wie in Niederösterreich
  gibt `nichtVertrauenswuerdig` ohne feste Verurteilung `nein` und sonst die Prognose.
* **Berechtigung mit Lesart offen:** § 23 Abs 1 sagt „sind Personen berechtigt, die …“. Der Wortlaut kann so gelesen
  werden, dass die drei Bedingungen hinreichen; dann wäre `ja` richtig, außer bei einer Untersagung nach § 24. Das Modell
  entscheidet diese Lesart nicht und gibt `offen` (`darfFuehren_nie_ja`).
* **Keine Alltagsbegleiterin:** Salzburg kennt die Soziale Alltagsbegleiterin nicht (§ 2); sie steht nur im NÖ-Gesetz.
* **Höhere Strafe als in Niederösterreich für das Führen:** § 26 Abs 1 bis 10 000 € für beide Taten (Z 1 Führen ohne
  Berechtigung, Z 2 Ausbildung ohne Berechtigung); in Niederösterreich sind es für das Führen trotz Untersagung oder bei
  Verwechslungsgefahr 5 000 €. Der Satz `strafe_gleich` gilt nur für dieses Modell.

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel ‚Salzburger Sozialbetreuungsberufegesetz‘ keine Entscheidung in VwGH,
  LVwG und VfGH. Keine Entscheidung entscheidet daher die gerechneten Lesarten (Vollendung des Lebensjahres,
  Vertrauenswürdigkeit).

## Nicht modelliert

* § 2 (Berufsbezeichnungen, Schwerpunkte, nur als Stufen modelliert), §§ 3 bis 14 (Berufsbilder, Tätigkeitsbereiche,
  Berufspflichten, Verschwiegenheit und Geschenkannahme nach §§ 4 und 5).
* § 15 Abs 3 (Modul Basisversorgung und Pflegeassistenzausbildung als Bestandteil der Ausbildung; wirkt über die
  Eingabe `qualifikation`).
* § 16 Abs 3 (120 Stunden ambulant, 80 stationär), §§ 17 und 18 (Mindestjahre der Ausbildung; Klausur und mündliche
  Prüfung in § 18 Abs 1).
* § 19 (gleichwertige Ausbildungen nach den Vorschriften anderer Länder).
* § 20 (Anerkennung ausländischer Ausbildungen): nur ein Verweis auf das BQ-AnerG; Verfahren nicht modelliert.
* § 21 (Ausbildungseinrichtungen und Leitungsjahre), § 23 Abs 4 (Nachweis durch ärztliches Zeugnis, Unionsbürger),
  § 23 Abs 6 (im Ausland zulässige Bezeichnungen), § 24 (Untersagung mit Nachweisfrist), § 25 (Dienstgeberpflichten).
* § 26 Abs 1 (Vorrang gerichtlicher Strafbarkeit) und § 26 Abs 2 (Versuch ist strafbar).
* § 27 (Verweisungen auf GuKG und GuK-BAV in den jeweiligen Fassungen).
* Anlage 1 (im RIS-Text leer, nichts zu rechnen).
* Die Nachweise sind nur als Eingabe (Ausbildung, gesundheitliche Eignung) erfasst; die Dreimonatsfrist fehlt.

-/
-- Modultabelle: § 23 Salzburger SBG (Mindestalter, Vertrauenswürdigkeit, Berufsbezeichnung), §§ 16 bis 18 (Ausbildungsmodule), § 22 (Fortbildung), § 26 (Strafen) | `heimhelfer_module_decken_theorie`, `darfFuehren_nie_ja`, `mindestalter_einheitlich`

namespace AustrianLawLean.SbgSBG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Geltungsbeginn der modellierten Fassung (Novelle LGBl. Nr. 67/2025, Inkrafttreten für § 23 Abs 2 am 22. Juli 2025). -/
def geltungsbeginn : Datum := { jahr := 2025, monat := 7, tag := 22 }

/-- Inkrafttreten des Gesetzes (§ 29 Abs 1), seit dem die Fortbildung gilt. -/
def inkrafttreten : Datum := { jahr := 2009, monat := 3, tag := 1 }

/-- Die drei Stufen (§ 2 Z 1 bis 3; die Schwerpunkte sind hier nicht getrennt). -/
inductive Stufe where
  | heimhelfer
  | fach
  | diplom
  deriving DecidableEq, Repr

/-- Mindestalter für das Führen der Berufsbezeichnung (§ 23 Abs 2, Fassung seit 22. 7. 2025). -/
def mindestalter : Stufe → Nat
  | .heimhelfer => 18
  | .fach => 18
  | .diplom => 18

theorem mindestalter_einheitlich : ∀ s, mindestalter s = 18 := by
  intro s
  cases s <;> rfl

/-- Theoretische Ausbildung in Unterrichtseinheiten (§ 16 Abs 1, § 17 Abs 1, § 18 Abs 1). -/
def theorieUE : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800

/-- Praktische Ausbildung in Stunden (§ 16 Abs 3, § 17 Abs 1, § 18 Abs 1). -/
def praxisStunden : Stufe → Nat
  | .heimhelfer => 200
  | .fach => 1200
  | .diplom => 1800

/-- Fortbildungspflicht in Stunden innerhalb von zwei Jahren (§ 22 Abs 2). -/
def fortbildungStunden : Stufe → Nat
  | .heimhelfer => 16
  | .fach => 32
  | .diplom => 32

/-- Summe einer Liste von Stundenzahlen. -/
def summe (xs : List Nat) : Nat := xs.foldl (· + ·) 0

/-- Module der Heimhelferin (§ 16 Abs 2), Unterrichtseinheiten in der Reihenfolge des Gesetzes. -/
def modulHeimhelfer : List Nat := [4, 5, 18, 6, 73, 25, 8, 20, 8, 8, 20, 5]

/-- Module der Fach-Sozialbetreuerin A und BA (§ 17 Abs 2, erste Spalte). -/
def modulFachA : List Nat := [220, 80, 40, 480, 20, 80, 200, 80]

/-- Module der Fach-Sozialbetreuerin BB (§ 17 Abs 2, zweite Spalte). -/
def modulFachBB : List Nat := [340, 80, 80, 120, 20, 80, 200, 280]

/-- Module der Diplom-Sozialbetreuerin A, BA und F (§ 18 Abs 2, erste Spalte). -/
def modulDiplomA : List Nat := [340, 200, 80, 480, 20, 80, 80, 200, 320]

/-- Module der Diplom-Sozialbetreuerin BB (§ 18 Abs 2, zweite Spalte). -/
def modulDiplomBB : List Nat := [460, 200, 120, 120, 20, 80, 80, 200, 520]

theorem heimhelfer_module_decken_theorie : summe modulHeimhelfer = theorieUE .heimhelfer := by decide

theorem fach_a_module_decken_theorie : summe modulFachA = theorieUE .fach := by decide

theorem fach_bb_module_decken_theorie : summe modulFachBB = theorieUE .fach := by decide

theorem diplom_a_module_decken_theorie : summe modulDiplomA = theorieUE .diplom := by decide

theorem diplom_bb_module_decken_theorie : summe modulDiplomBB = theorieUE .diplom := by decide

/-- Ist das Mindestalter am `stichtag` vollendet? Am Geburtstag `ja`, am Tag davor `nein` (`vollendetAmAnfang`; beide Lesarten VwGH 95/08/0240 und 84/03/0354 führen für einen Tag zum selben Ergebnis). Vor dem `geltungsbeginn` `offen`. -/
def altersErfuellt (s : Stufe) (geburt stichtag : Datum) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if Datum.vollendetAmAnfang geburt stichtag (mindestalter s) then .ja
  else .nein

/-- Tatsachen aus dem Strafregister (Pflichtfelder, keine Voreinstellung; § 23 Abs 5 Z 1). -/
structure Strafakte where
  /-- Die Verurteilung betrifft eine mit Vorsatz begangene Tat. -/
  vorsaetzlich : Bool
  /-- Die Verurteilung lautet auf mehr als ein Jahr Freiheitsstrafe. -/
  mehrAlsEinJahr : Bool
  /-- Die Verurteilung ist getilgt. -/
  getilgt : Bool

/-- Der Tatbestand des § 23 Abs 5 Z 1 als feststehende Tatsache. -/
def verurteilungTatbestand (a : Strafakte) : Bool :=
  a.vorsaetzlich && a.mehrAlsEinJahr && !a.getilgt

/-- Nicht vertrauenswürdig nach § 23 Abs 5 („und“: Z 1 und Z 2). Fehlt Z 1 fest, ist das Ergebnis `nein`; sonst
entscheidet die Prognose nach Z 2. -/
def nichtVertrauenswuerdig (a : Strafakte) (prognose : Wertung) : Wertung :=
  if verurteilungTatbestand a then prognose else .nein

/-- Darf die Berufsbezeichnung geführt werden (§ 23 Abs 1)? Der Wortlaut „sind Personen berechtigt, die …“ kann als hinreichend gelesen werden (Lesart, hier nicht entschieden). Darum gibt die Funktion `nein` (Alter nicht erreicht oder Vorbestraft mit Prognose) oder `offen` (sonst). `ja` kommt nie vor (`darfFuehren_nie_ja`). Ein fehlender Qualifikationsnachweis oder eine nicht nachgewiesene Eignung gibt `offen`, nicht `nein`: die Übergangswege (§ 30) und die Anerkennung (§ 20) sind Eingaben, die das Modell nicht ersetzt. Vor dem `geltungsbeginn` steht `offen`. -/
def darfFuehren (s : Stufe) (geburt stichtag : Datum) (qualifikation gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) : Wertung :=
  if !Datum.le geltungsbeginn stichtag then .offen
  else if !qualifikation || !gesundheit then .offen
  else if altersErfuellt s geburt stichtag = .nein then .nein
  else if nichtVertrauenswuerdig a prognose = .ja then .nein
  else .offen

theorem darfFuehren_nie_ja (s : Stufe) (geburt stichtag : Datum) (qualifikation gesundheit : Bool)
    (a : Strafakte) (prognose : Wertung) :
    darfFuehren s geburt stichtag qualifikation gesundheit a prognose ≠ .ja := by
  unfold darfFuehren
  repeat (first | decide | split)

/-- Fortbildungspflicht am `stichtag` (§ 22 Abs 2): seit dem Inkrafttreten am 1. März 2009. -/
def fortbildungPflicht (s : Stufe) (stichtag : Datum) : Option Nat :=
  if Datum.le inkrafttreten stichtag then some (fortbildungStunden s) else none

theorem fortbildung_halb : 2 * fortbildungStunden .heimhelfer = fortbildungStunden .fach := by decide

/-- Die Tat nach § 26 Abs 1: Berufsbezeichnung ohne Berechtigung (Z 1) oder Ausbildung ohne Berechtigung (Z 2). -/
inductive Tat where
  | bezeichnung
  | ausbildung
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent (§ 26 Abs 1: „bis zu 10.000 €“ für beide Taten). -/
def hoechstbetragCent : Tat → Nat
  | .bezeichnung => 1000000
  | .ausbildung => 1000000

theorem strafe_gleich : ∀ t, hoechstbetragCent t = 1000000 := by
  intro t
  cases t <;> rfl

/-! ## Beispiele (nicht leer) -/

/-- Am Geburtstag ist das Mindestalter erreicht: `ja`. -/
example : altersErfuellt .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- Am Vortag des 18. Geburtstags noch nicht erreicht: `nein`. -/
example : altersErfuellt .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein := by decide

/-- Am 27. Februar 2026 (Geburtstag am 1. März): nicht erreicht, `nein`. -/
example : altersErfuellt .diplom ⟨2008, 3, 1⟩ ⟨2026, 2, 27⟩ = .nein := by decide

/-- Vor dem Geltungsbeginn: `offen`. -/
example : altersErfuellt .fach ⟨2008, 3, 1⟩ ⟨2025, 7, 21⟩ = .offen := by decide

/-- Eine Verurteilung ist getilgt: Z 1 fehlt fest, also `nein`. -/
example : nichtVertrauenswuerdig ⟨true, true, true⟩ .ja = .nein := by decide

/-- Nicht getilgt und Prognose ja: nicht vertrauenswürdig. -/
example : nichtVertrauenswuerdig ⟨true, true, false⟩ .ja = .ja := by decide

/-- Nicht getilgt, Prognose offen: offen. -/
example : nichtVertrauenswuerdig ⟨true, true, false⟩ .offen = .offen := by decide

/-- Alle Bedingungen erfüllt, die Prognose offen: nicht `ja`, sondern `offen`. -/
example : darfFuehren .diplom ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Ohne Qualifikationsnachweis: offen (ein Übergangsweg ist nicht ausgeschlossen). -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ false true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Verurteilung nicht getilgt und Prognose ja: nein. -/
example : darfFuehren .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ⟨true, true, false⟩ .ja = .nein := by decide

/-- Heimhelferin am Geburtstag, Vorbild des Mindestalters 18: offen (Bedingungen erfüllt, sonst nichts entschieden). -/
example : darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true true ⟨false, false, true⟩ .offen = .offen := by decide

/-- Die Fortbildung der Diplom-Sozialbetreuerin ab 2009: 32 Stunden. -/
example : fortbildungPflicht .diplom ⟨2026, 3, 1⟩ = some 32 := by decide

end AustrianLawLean.SbgSBG
