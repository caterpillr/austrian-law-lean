import AustrianLawLean.TirSBBG.Zulassung
import AustrianLawLean.TirSBBAV.Ausbildung

/-!
# Tiroler Sozialbetreuungsberufe: Aufschulungslehrgänge und Überführung früherer Ausbildungen

Keine Rechtsauskunft. Siehe README.

Fassung: Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung, Gesetzesnummer 20000433 (Tirol), § 32 (LTI40052315),
§ 33 (LTI40038756), § 34 (LTI40038757); Tiroler Sozialbetreuungsberufegesetz, Gesetzesnummer 20000398 (Tirol), § 48
(LTI40052305), § 52 (LTI40052306). RIS, gelesen am 31. Dezember 2026.

§ 32 Abs 4: „Der Aufschulungslehrgang darf einmal wiederholt werden.“

## Geltungsbeginn

§ 32 Abs 1 und 2 (Behindertenbetreuer, Pflegehelfer) gelten in der heutigen Gestalt seit 20. August 2016, Abs 3
(Pflegeassistenz) seit 23. August 2019; die Zahlen haben sich seither nicht geändert. §§ 48 und 52 des Gesetzes gelten
seit 1. Februar 2009; die späteren Novellen ersetzen Bezeichnungen (Pflegehilfe durch Pflegeassistenz) und Verweise.
Die Vorfassung von § 52 Abs 2 (LTI40026083, bis 23. Mai 2025) nennt einleitend den Fach-Sozialbetreuer BB, in lit a den
BA; die Stunden sind dieselben. Die Stichtage in `stundenUebersicht` sind das Inkrafttreten der Fassungen von § 32 der
Verordnung.

## Befunde

* **Die Module der Aufschulung aus der Pflegeassistenz ergeben 400 Unterrichtseinheiten** (Mindestausmaße des § 32 Abs 3 lit a aa bis hh); lit b verlangt
  zumindest 400 Stunden Praxis (`aufschulung_pa_module`).
* **Berufstätigkeit kürzt höchstens 200 Stunden (§ 52):** Von 360 bleiben mindestens 160, von 400 mindestens 200
  (`praxis_rest_grenzen`).

## Rechtsprechung

* Suche im RIS (Stand 29. 12. 2026): zum Titel ‚Tiroler Sozialbetreuungsberufegesetz‘ keine Entscheidung in VwGH, LVwG
  und VfGH.

## Nicht modelliert

* § 33 und § 34 Abs 1 und 3 der Verordnung (Aufteilung der Praxis, Niveau der Abschlussprüfung, sinngemäße Anwendung der
  Fachprüfung): ohne eigene Zahl außer der Hälfte ambulant und stationär.
* § 53 des Gesetzes (Verordnungsermächtigung), § 54 (Durchführung).
* § 41 (Anrechnung im Einzelnen).

Stellen ohne Modell:

§ 33 Abs 1 verlangt die Praxis je zur Hälfte in ambulanten und stationären Behinderteneinrichtungen; § 32 Abs 3 lit b lässt
auch die Altenarbeit zu. Das Modell entscheidet das nicht.

@nicht-modelliert 20000433/p33@LTI40038756/abs1, 20000433/p33@LTI40038756/abs2: je zur Hälfte ambulant und stationär, Verweis auf §§ 17 und 18.
@nicht-modelliert 20000433/p34@LTI40038757/abs1, 20000433/p34@LTI40038757/abs3: Niveau und sinngemäße Anwendung der Fachprüfung.

-/
-- Modultabelle: §§ 32 bis 34 Tiroler Sozialbetreuungsberufe-Ausbildungsverordnung, §§ 48 und 52 TSBBG (Aufschulungslehrgänge, Überführung von Behindertenbetreuern) | `aufschulung_pa_module`, `praxis_rest_grenzen`

namespace AustrianLawLean.TirSBBAV

open AustrianLawLean.Grundlagen
open AustrianLawLean.TirSBBG

/-- Die drei Aufschulungslehrgänge des § 32. -/
inductive Aufschulung where
  /-- Behindertenbetreuer zum Fach-Sozialbetreuer BB (Abs 1). -/
  | bb
  /-- Pflegehelfer mit integriertem Behindertenbetreuer zum Fach-Sozialbetreuer BA (Abs 2). -/
  | baPflegehelfer
  /-- Pflegeassistenz zum Fach-Sozialbetreuer A oder BA (Abs 3). -/
  | pflegeassistenz
  deriving DecidableEq, Repr

/-- Theorie (Unterrichtseinheiten) und Praxis (Stunden). -/
structure Umfang where
  theorieUE : Nat
  praxisStunden : Nat
  deriving DecidableEq, Repr

/-- Die Module des § 32 Abs 3 lit a sublit aa bis hh.

    @key 20000433/p32@LTI40052315/abs3 -/
def moduleAufschulungPA : List Nat := [120, 30, 50, 10, 35, 20, 55, 80]

theorem aufschulung_pa_module : summe moduleAufschulungPA = 400 := by decide

/-- § 32 Abs 1 und 2 in heutiger Gestalt. -/
def inkraftAbs1und2 : Datum := ⟨2016, 8, 20⟩

/-- § 32 Abs 3. -/
def inkraftAbs3 : Datum := ⟨2019, 8, 23⟩

/-- Umfang je Lehrgang (§ 32 Abs 1 bis 3; beim Lehrgang aus der Pflegeassistenz sind es Mindestmaße); `none` vor dem Geltungsbeginn des Absatzes.

    @key 20000433/p32@LTI40052315/abs1, 20000433/p32@LTI40052315/abs2, 20000433/p32@LTI40052315/abs3 -/
def stundenUebersicht (l : Aufschulung) (beginn : Datum) : Option Umfang :=
  match l with
  | .bb => if Datum.le inkraftAbs1und2 beginn then some ⟨470, 360⟩ else none
  | .baPflegehelfer => if Datum.le inkraftAbs1und2 beginn then some ⟨100, 400⟩ else none
  | .pflegeassistenz =>
    if Datum.le inkraftAbs3 beginn then some ⟨summe moduleAufschulungPA, 400⟩ else none

theorem tirsbbav_umfang_grenzen :
    stundenUebersicht .bb ⟨2016, 8, 19⟩ = none ∧ stundenUebersicht .bb ⟨2016, 8, 20⟩ = some ⟨470, 360⟩ ∧
    stundenUebersicht .pflegeassistenz ⟨2019, 8, 22⟩ = none ∧
    stundenUebersicht .pflegeassistenz ⟨2019, 8, 23⟩ = some ⟨400, 400⟩ := by decide

/-- Der Aufschulungslehrgang darf einmal wiederholt werden.

    @key 20000433/p32@LTI40052315/abs4 -/
def aufschulungWiederholbar (bisherigeWiederholungen : Nat) : Bool := bisherigeWiederholungen == 0

/-- Verbleibende Praxisstunden nach der verpflichtenden Anrechnung der Berufstätigkeit, höchstens 200 Stunden
    (§ 52 Abs 1 lit b und Abs 2 lit b). Für die Aufschulung aus der Pflegeassistenz nennt § 52 keine Anrechnung
    (`none`; § 41 ist nicht modelliert). Annahme: `berufstaetigkeit` ist die anrechenbare Zeit; § 41 (Antrag, Ausbildungsziel
    gewährleistet, Gleichwertigkeit), der sinngemäß gilt, ist vorab geprüft.

    @key 20000398/p52@LTI40052306/abs1, 20000398/p52@LTI40052306/abs2 -/
def praxisNachAnrechnung (l : Aufschulung) (berufstaetigkeit : Nat) : Option Nat :=
  match l with
  | .bb => some (360 - min berufstaetigkeit 200)
  | .baPflegehelfer => some (400 - min berufstaetigkeit 200)
  | .pflegeassistenz => none

theorem praxis_rest_grenzen (n : Nat) :
    (∃ r, praxisNachAnrechnung .bb n = some r ∧ 160 ≤ r ∧ r ≤ 360) ∧
    (∃ r, praxisNachAnrechnung .baPflegehelfer n = some r ∧ 200 ≤ r ∧ r ≤ 400) := by
  refine ⟨⟨_, rfl, ?_, ?_⟩, ⟨_, rfl, ?_, ?_⟩⟩ <;> omega

/-- Die Prüfungskommission der Abschlussprüfung: der Leiter und zwei Lehrkräfte (§ 34 Abs 2).

    @key 20000433/p34@LTI40038757/abs2 -/
def kommissionRichtigBesetzt (leiterDabei : Bool) (weitereLehrkraefte : Nat) : Bool :=
  leiterDabei && weitereLehrkraefte == 2

/-! ## § 48 TSBBG: Behindertenbetreuer -/

/-- Die Tatsachen zu § 48 Abs 1, 2 und 4. -/
structure Vorbildung where
  /-- Zweisemestrige Ausbildung zum Behindertenbetreuer an einer Lehranstalt für heilpädagogische Berufe in
      Österreich. -/
  behindertenbetreuer : Bool
  pflegeassistenzBerechtigung : Bool
  modulBasisversorgung : Bool
  /-- Aufschulung nach § 52 Abs 1 oder gleichwertige eines anderen Bundeslandes. -/
  aufschulungBB : Bool
  /-- Zweijährige Ausbildung am Gesundheitspädagogischen Zentrum (1 100 Stunden Theorie, 800 Praxis). -/
  gpzAusbildung : Bool
  /-- Beginn und Ende dieser Ausbildung. -/
  gpzBeginn : Datum
  gpzEnde : Datum
  /-- Aufschulung nach § 52 Abs 2. -/
  aufschulungBA : Bool

/-- Die GPZ-Ausbildung liegt „im Zeitraum zwischen September 1997 und Dezember 2006“ (die Randmonate zählen mit,
    Lesart). -/
def gpzImZeitraum (v : Vorbildung) : Bool :=
  Datum.le ⟨1997, 9, 1⟩ v.gpzBeginn && Datum.le v.gpzEnde ⟨2006, 12, 31⟩

/-- Gilt als fachlich geeignet für den Fach-Sozialbetreuer BA (§ 48 Abs 1 oder Abs 4). Das ist nur die fachliche
    Eignung; Alter und persönliche Eignung bleiben (§ 8).

    @key 20000398/p48@LTI40052305/abs1, 20000398/p48@LTI40052305/abs4 -/
def geeignetFachBA (v : Vorbildung) : Bool :=
  (v.behindertenbetreuer && v.pflegeassistenzBerechtigung) ||
    (v.gpzAusbildung && gpzImZeitraum v && v.aufschulungBA)

/-- Gilt als fachlich geeignet für den Fach-Sozialbetreuer BB (§ 48 Abs 2).

    @key 20000398/p48@LTI40052305/abs2 -/
def geeignetFachBB (v : Vorbildung) : Bool :=
  v.behindertenbetreuer && v.modulBasisversorgung && v.aufschulungBB

/-- Wer statt der Aufschulung den Lehrgang Fach BB besucht, bekommt die Berufstätigkeit „bis zu einem Höchstausmaß von
    200 Stunden“ angerechnet (§ 48 Abs 3 lit b; die Anrechnung der Ausbildung nach lit a ist nicht gerechnet). Annahme wie bei
    `praxisNachAnrechnung`: die Zeit ist nach § 41 anrechenbar.

    @key 20000398/p48@LTI40052305/abs3 -/
def anrechnungBeiLehrgang (berufstaetigkeit : Nat) : Nat := min berufstaetigkeit 200

theorem anrechnung_hoechstens_200 (n : Nat) : anrechnungBeiLehrgang n ≤ 200 := Nat.min_le_right _ _

/-- Muster: Behindertenbetreuer mit Berechtigung in der Pflegeassistenz. -/
def musterVorbildung : Vorbildung :=
  { behindertenbetreuer := true, pflegeassistenzBerechtigung := true, modulBasisversorgung := false,
    aufschulungBB := false, gpzAusbildung := false, gpzBeginn := ⟨1998, 9, 1⟩, gpzEnde := ⟨2000, 8, 31⟩,
    aufschulungBA := false }

/-- Muster: GPZ-Ausbildung 1998 bis 2000 mit Aufschulung, ohne Behindertenbetreuer-Ausbildung. -/
def musterGpz : Vorbildung :=
  { musterVorbildung with behindertenbetreuer := false, gpzAusbildung := true, aufschulungBA := true }

/-- Beispiele zu § 48: BA ohne Aufschulung, BB erst mit Modul und Aufschulung; GPZ nur im Zeitraum. -/
theorem tirsbbav_ueberfuehrung_beispiele :
    geeignetFachBA musterVorbildung = true ∧ geeignetFachBB musterVorbildung = false ∧
    geeignetFachBB { musterVorbildung with modulBasisversorgung := true, aufschulungBB := true } = true ∧
    geeignetFachBA musterGpz = true ∧
    geeignetFachBA { musterGpz with gpzBeginn := ⟨1997, 8, 31⟩ } = false ∧
    geeignetFachBA { musterGpz with gpzEnde := ⟨2007, 1, 1⟩ } = false := by decide

/-! ## Beispiele an beiden Seiten der Grenzen -/

example : aufschulungWiederholbar 0 = true ∧ aufschulungWiederholbar 1 = false ∧
    praxisNachAnrechnung .pflegeassistenz 100 = none ∧ praxisNachAnrechnung .baPflegehelfer 500 = some 200 ∧
    kommissionRichtigBesetzt true 2 = true ∧ kommissionRichtigBesetzt true 1 = false ∧
    kommissionRichtigBesetzt false 2 = false ∧ anrechnungBeiLehrgang 150 = 150 ∧ anrechnungBeiLehrgang 900 = 200 := by decide

example : ∃ r, praxisNachAnrechnung .bb 999 = some r ∧ 160 ≤ r ∧ r ≤ 360 := (praxis_rest_grenzen 999).1
example : anrechnungBeiLehrgang 999 ≤ 200 := anrechnung_hoechstens_200 999

end AustrianLawLean.TirSBBAV
