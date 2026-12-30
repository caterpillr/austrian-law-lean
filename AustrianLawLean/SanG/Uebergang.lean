import AustrianLawLean.SanG.Berufsberechtigung

/-!
# Sanitätergesetz: Sanitätsgehilfen und frühere Ausbildungen (§§ 54, 55, 57, 58, 59, 63)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer 20001744, Fassung vom 30. Dezember 2026
(Abruf 30. 12. 2026): § 54 (`NOR40027495`), § 55 (`NOR40027496`), § 57 (`NOR40150030`), § 58 (`NOR40150031`),
§ 59 (`NOR40150032`), § 63 (`NOR40027504`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 54 Abs 1**: Sanitätsgehilfen mit Berufsberechtigung nach dem MTF-SHD-G und aufrechter Defibrillationsberechtigung „sind zur Ausübung des
  Berufs des Rettungssanitäters und zur Führung der Berufsbezeichnung „Rettungssanitäter“/“Rettungssanitäterin“ nach Maßgabe dieses
  Bundesgesetzes berechtigt.“
* **§ 54 Abs 2**: „Für Personen gemäß Abs. 1 ist der Stichtag abweichend von § 15 der auf den Tag der letztmaligen erfolgreichen
  Rezertifizierung bzw. Erlangung der Berechtigung gemäß § 44a MTF-SHD-G folgende Monatserste.“
* **§ 55 Abs 1**: Ohne die Berechtigung nach § 44a „sind zur Ausübung des Berufs des Rettungssanitäters mit Ausnahme der Defibrillation mit
  halbautomatischen Geräten“ berechtigt.
* **§ 55 Abs 2**: „eine Ausbildung in der Defibrillation mit halbautomatischen Geräten in der Dauer von mindestens acht Stunden“ und
  „Wird die Ausbildung nicht fristgerecht erbracht, erlischt die Berufsberechtigung.“
* **§ 55 Abs 3**: „Für Personen gemäß Abs. 1 ist der Stichtag abweichend von § 15 der Tag des In-Kraft-Tretens dieses Bundesgesetzes. Für
  Personen, die eine Ausbildung gemäß Abs. 2 fristgerecht erfolgreich absolviert haben, ist der Stichtag der auf den Tag der Erlangung der
  Berechtigung zur Durchführung der Defibrillation mit halbautomatischen Geräten folgende Monatserste.“
* **§ 57 Abs 1 Z 1 und 2**: „eine einschlägige praktische Tätigkeit von 100 Stunden durchgeführt und eine einschlägige theoretische Ausbildung
  von zumindest 76 Stunden in Einrichtungen gemäß § 23 Abs. 1 Z 1 bis 6 absolviert haben oder“ eine Sanitätsausbildung im Bundesheer, „und“ Z 3
  die aufrechte Berechtigung zur Defibrillation (§ 58: ohne sie).
* **§ 57 Abs 3** und **§ 58 Abs 4**: „Wird eine Bestätigung gemäß Abs. 1 nicht innerhalb von vier Monaten ab Antragstellung ausgestellt, hat
  der Landeshauptmann auf Antrag über die Berechtigung zu entscheiden.“
* **§ 63**: „Von Einrichtungen gemäß § 23 Abs. 1 an Sanitäter im Sinne dieses Bundesgesetzes ausgestellte Ausweise gelten als Berufs- bzw.
  Tätigkeitsausweis im Sinne des § 24 bis zum Ablauf des 31. Dezember 2010.“

## Geltungsbeginn

Übergangsrecht zum Inkrafttreten am 1. Juli 2002 (§ 64 Abs 1). §§ 57 bis 59 stehen seit dem 1. Jänner 2014 ohne ihren früheren Abs 4 bzw. 5
im RIS (`NOR40150030` bis `NOR40150032`); die hier gerechneten Voraussetzungen sind die der Stammfassung.

## Lesarten

* **§ 57 Abs 1 und § 58 Abs 1:** „1. … oder 2. … und 3. …“ wird als (1 oder 2) und 3 gelesen.
* **Acht Stunden (§ 55 Abs 2, § 58 Abs 2):** Ob sie fristgerecht sind, ist Eingabe (die Frist ist die der Fortbildungspflicht nach § 50).
* **Stichtag:** „der auf den Tag … folgende Monatserste“ wie in `SanG.Berufsberechtigung.stichtag` (strikt später).

## Rechtsprechung

Abgefragt am 30. 12. 2026 unter ‚SanG‘: keine Entscheidung zu den §§ 54 bis 59.

## Befunde

* **Ohne Defibrillationsberechtigung braucht die Überleitung zur vollen Rettungssanitäter-Tätigkeit die Acht-Stunden-Ausbildung.**

## Nicht modelliert

* **§ 56** (Erlöschen der Berechtigung als Sanitätsgehilfe vor Ausbildung), **§ 59** (Notfallsanitäter aus Ausbildungen vor 2002) und
  **§§ 61 und 62** (laufende Ausbildungen, Anrechnung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 54, 55, 57, 58, 63 SanG (Übergang) | `gehilfe_stichtag_nach_rezertifizierung`

namespace AustrianLawLean.SanG.Uebergang

open AustrianLawLean.Grundlagen

/-- Wer vor dem 1. Juli 2002 ausgebildet wurde. -/
structure Vorausbildung where
  /-- Berufsberechtigung als Sanitätsgehilfe nach dem MTF-SHD-G (§§ 54, 55). -/
  sanitaetsgehilfe : Bool
  praxisStunden : Nat
  theorieStunden : Nat
  inEinrichtungNachZ1bis6 : Bool
  bundesheerSanitaetsausbildung : Bool
  /-- Aufrechte Berechtigung zur Defibrillation nach § 44a MTF-SHD-G. -/
  defibrillation : Bool

/-- Status nach den §§ 54 bis 58. -/
inductive Status where
  /-- §§ 54, 57: Rettungssanitäter. -/
  | rettungssanitaeter
  /-- §§ 55, 58: Rettungssanitäter ohne Defibrillation. -/
  | ohneDefibrillation
  /-- Keine dieser Übergangsregeln. -/
  | keine
  deriving DecidableEq, Repr

/-- § 57 Abs 1 Z 1 und 2 (ebenso § 58 Abs 1). -/
def ausbildungReicht (v : Vorausbildung) : Bool :=
  (decide (100 ≤ v.praxisStunden) && decide (76 ≤ v.theorieStunden) && v.inEinrichtungNachZ1bis6) ||
    v.bundesheerSanitaetsausbildung

/-- §§ 54, 55, 57, 58: Überleitung (§§ 57 und 58 setzen auf Antrag eine Bestätigung voraus; gerechnet ist nur die
Voraussetzung). -/
def status (v : Vorausbildung) : Status :=
  if v.sanitaetsgehilfe || ausbildungReicht v then
    if v.defibrillation then .rettungssanitaeter else .ohneDefibrillation
  else .keine

/-- §§ 55 Abs 2, 58 Abs 2: Status nach der Acht-Stunden-Ausbildung. `none` = die Berechtigung erlischt (nicht
fristgerecht). -/
def nachAchtStunden (s : Status) (stunden : Nat) (fristgerecht : Bool) : Option Status :=
  match s with
  | .ohneDefibrillation => if fristgerecht && decide (8 ≤ stunden) then some .rettungssanitaeter else none
  | x => some x

/-- § 54 Abs 2, § 57 Abs 2: Stichtag nach der letzten Rezertifizierung bzw. Erlangung nach § 44a. -/
def stichtagMitDefi (letzteRezertifizierung : Datum) : Datum :=
  Berufsberechtigung.stichtag letzteRezertifizierung

/-- § 55 Abs 3, § 58 Abs 3: Ohne Ausbildung nach Abs 2 gilt der Tag des Inkrafttretens, sonst der Monatserste nach
der Erlangung der Defibrillationsberechtigung. -/
def stichtagOhneDefi (defiErlangt : Option Datum) : Datum :=
  match defiErlangt with
  | none => ⟨2002, 7, 1⟩
  | some d => Berufsberechtigung.stichtag d

/-- § 57 Abs 3, § 58 Abs 4: Darf der Landeshauptmann angerufen werden (vier Monate ohne Bestätigung)? Am Tag
vier Monate nach der Antragstellung selbst `offen`. -/
def landeshauptmannAnrufbar (antrag tag : Datum) (bestaetigt : Bool) : Wertung.Wertung :=
  let ende := Datum.plusMonate antrag 4
  if bestaetigt || Datum.lt tag ende then .nein
  else if tag = ende then .offen
  else .ja

/-- § 63: Gilt ein von einer Einrichtung ausgestellter Ausweis noch als Ausweis nach § 24? -/
def alterAusweisGilt (tag : Datum) : Bool := Datum.le tag ⟨2010, 12, 31⟩

/-! ## Beispiele an beiden Seiten der Grenzen -/

def beispielAusbildung : Vorausbildung := ⟨false, 100, 76, true, false, true⟩

example : status beispielAusbildung = .rettungssanitaeter := by decide
example : status { beispielAusbildung with praxisStunden := 99 } = .keine := by decide
example : status { beispielAusbildung with theorieStunden := 75 } = .keine := by decide
example : status { beispielAusbildung with inEinrichtungNachZ1bis6 := false } = .keine := by decide
example : status { beispielAusbildung with praxisStunden := 0, bundesheerSanitaetsausbildung := true } = .rettungssanitaeter := by decide
example : status { beispielAusbildung with defibrillation := false } = .ohneDefibrillation := by decide
example : status ⟨true, 0, 0, false, false, false⟩ = .ohneDefibrillation := by decide
example : status ⟨true, 0, 0, false, false, true⟩ = .rettungssanitaeter := by decide

example : nachAchtStunden .ohneDefibrillation 8 true = some .rettungssanitaeter := by decide
example : nachAchtStunden .ohneDefibrillation 7 true = none := by decide
example : nachAchtStunden .ohneDefibrillation 8 false = none := by decide
example : nachAchtStunden .rettungssanitaeter 0 false = some .rettungssanitaeter := by decide
example : nachAchtStunden .keine 8 true = some .keine := by decide

example : stichtagMitDefi ⟨2001, 5, 31⟩ = ⟨2001, 6, 1⟩ := by decide
example : stichtagOhneDefi none = ⟨2002, 7, 1⟩ := by decide
example : stichtagOhneDefi (some ⟨2002, 9, 1⟩) = ⟨2002, 10, 1⟩ := by decide

/-- Antrag am 31. Oktober 2002: vier Monate später ist der 28. Februar 2003. -/
example : landeshauptmannAnrufbar ⟨2002, 10, 31⟩ ⟨2003, 2, 27⟩ false = .nein := by decide
example : landeshauptmannAnrufbar ⟨2002, 10, 31⟩ ⟨2003, 2, 28⟩ false = .offen := by decide
example : landeshauptmannAnrufbar ⟨2002, 10, 31⟩ ⟨2003, 3, 1⟩ false = .ja := by decide
example : landeshauptmannAnrufbar ⟨2002, 10, 31⟩ ⟨2003, 3, 1⟩ true = .nein := by decide

example : alterAusweisGilt ⟨2010, 12, 31⟩ = true := by decide
example : alterAusweisGilt ⟨2011, 1, 1⟩ = false := by decide

/-! ## Sätze -/

/-- § 54 Abs 2: Der Stichtag eines Sanitätsgehilfen mit Defibrillationsberechtigung liegt im Monat nach der letzten
Rezertifizierung; das Inkrafttreten ist dafür ohne Belang. -/
theorem gehilfe_stichtag_nach_rezertifizierung (d : Datum) :
    Berufsberechtigung.monatsIndex (stichtagMitDefi d) = Berufsberechtigung.monatsIndex d + 1 :=
  Berufsberechtigung.stichtag_monatsindex d

example : Berufsberechtigung.monatsIndex (stichtagMitDefi ⟨2001, 12, 15⟩) =
    Berufsberechtigung.monatsIndex ⟨2001, 12, 15⟩ + 1 := gehilfe_stichtag_nach_rezertifizierung _

end AustrianLawLean.SanG.Uebergang
