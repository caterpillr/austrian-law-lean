import AustrianLawLean.Grundlagen.Datum

/-!
# Sanitätergesetz: Höchstdauer der Ausbildung (§ 29)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Sanitätergesetz (SanG), Gesetzesnummer 20001744, Fassung vom 28. Dezember 2026
(Abruf 28. 12. 2026). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 29 Abs 1** (`NOR40027470`): „Die Ausbildung zum Rettungssanitäter kann entweder in einem oder aufgeteilt innerhalb von längstens 30 Monaten
  erfolgen.“
* **§ 29 Abs 2** (`NOR40027470`): „Die Ausbildung zum Notfallsanitäter kann entweder in einem oder aufgeteilt innerhalb von längstens 24 Monaten
  erfolgen.“
* **§ 29 Abs 3** (`NOR40027470`): „Die Ausbildungen in den einzelnen allgemeinen bzw. besonderen Notfallkompetenzen kann entweder in einem oder
  aufgeteilt innerhalb von längstens sechs Monaten erfolgen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026. Abruf der Fassung vom 1. Jänner 2020: § 29 hat dieselbe Dokumentnummer (`NOR40027470`),
der Wortlaut der Höchstdauern ist also unverändert.

## Lesarten

* **Zählung der Monate:** Der Wortlaut sagt nicht, wie Monate gezählt werden. Gerechnet wird, bis zu welchem Tag die Ausbildung
  dauern darf: bis zum Tag vor dem Jahrestag des Beginns (Beginn 1. Jänner 2027: 30 Monate bis 30. Juni 2029; Beginn 15. Jänner 2027:
  24 Monate bis 14. Jänner 2029). Das ist eine Lesart.
* **Aufgeteilte Ausbildung:** Der Wortlaut begrenzt die gesamte Spanne vom Beginn bis zum Ende, auch wenn sie unterbrochen ist. Das Modell
  rechnet nur mit Beginn und Ende; Unterbrechungen sind nicht modelliert.

## Rechtsprechung

Nicht abgefragt. Die Modelle sind aus dem Wortlaut gebildet.

## Befunde

* **Die Höchstdauer ist eine Grenze für das Ende, nicht für die Zahl angeschnittener Monate (`imRahmen`).** Ein Beginn am 15. Jänner
  2027 mit Ende am 14. Jänner 2029 sind genau 24 Monate und bleibt zulässig.

## Nicht modelliert

* **Die Zulassung zur Ausbildung (§ 27 und § 36):** nicht modelliert.
* **Ausschluss (§ 28) und Abschlussprüfungen (§ 30):** nicht modelliert.
* **Verkürzte Ausbildungen (§ 34 und Anrechnung nach § 48):** nicht modelliert; für sie gelten die Höchstdauern nicht unverändert.
* **Ausbildungs- und Prüfungsverordnung (§ 49):** nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SanG.Ausbildung

open AustrianLawLean.Grundlagen

/-- Die Ausbildungsarten mit einer Höchstdauer nach § 29 Abs 1 bis 3. -/
inductive Ausbildung where
  /-- § 29 Abs 1: Rettungssanitäter. -/
  | rettungssanitaeter
  /-- § 29 Abs 2: Notfallsanitäter. -/
  | notfallsanitaeter
  /-- § 29 Abs 3: eine einzelne allgemeine oder besondere Notfallkompetenz. -/
  | notfallkompetenz
  deriving DecidableEq, Repr

/-- Inkrafttreten des Sanitätergesetzes: 1. Juli 2002 (§ 64 Abs 1 SanG). -/
def inkrafttreten : Datum := ⟨2002, 7, 1⟩

/-- Höchstdauer in Monaten nach § 29 Abs 1 bis 3. -/
def hoechstdauerMonate : Ausbildung → Nat
  | .rettungssanitaeter => 30
  | .notfallsanitaeter => 24
  | .notfallkompetenz => 6

/-- § 29 (Lesart): Die Ausbildung ist zulässig, wenn sie spätestens am Tag vor dem Jahrestag des Beginns um die Höchstdauer
in Monaten endet. Gerechnet mit `plusMonate` und `vortag`; die Klemmregel von `plusMonate` (Monatsende) gilt. -/
def imRahmen (a : Ausbildung) (beginn ende : Datum) : Bool :=
  Datum.le beginn ende && Datum.le ende (Datum.vortag (Datum.plusMonate beginn (hoechstdauerMonate a)))

/-- Lesart: Ausbildungen, die vor dem Inkrafttreten begonnen wurden, richten sich nach den Übergangsbestimmungen (§§ 55 bis 62,
nicht modelliert). Ab dem Inkrafttreten (Beginn am 1. Juli 2002 oder später) gilt `imRahmen`; davor ist `none` (offen). -/
def imRahmenAb (beginn ende : Datum) (a : Ausbildung) : Option Bool :=
  if Datum.lt beginn inkrafttreten then none else some (imRahmen a beginn ende)

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Rettungssanitäter: 1. Jänner 2027 bis 30. Juni 2029 sind genau 30 Monate, noch zulässig. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 6, 30⟩ = true := by decide

/-- Rettungssanitäter: bis 31. Juli 2029 sind 31 Monate, nicht mehr zulässig. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 7, 31⟩ = false := by decide

/-- Notfallsanitäter: 1. Jänner 2027 bis 31. Dezember 2028 sind 24 Monate, noch zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = true := by decide

/-- Notfallsanitäter: 25 Monate (bis 31. Jänner 2029) sind nicht mehr zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2029, 1, 31⟩ = false := by decide

/-- Notfallkompetenz: sechs Monate (1. März bis 31. August) zulässig. -/
example : imRahmen .notfallkompetenz ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = true := by decide

/-- Notfallkompetenz: sieben Monate (1. März bis 30. September) nicht zulässig. -/
example : imRahmen .notfallkompetenz ⟨2027, 3, 1⟩ ⟨2027, 9, 30⟩ = false := by decide

/-- Angeschnittene Monate zählen nicht voll: 15. Jänner 2027 bis 14. Jänner 2029 sind 24 Monate, zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = true := by decide

/-- Am Jahrestag des Beginns endet die Höchstdauer schon nicht mehr zulässig: 15. Jänner 2029 ist nicht zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = false := by decide

/-- Grenze Rettungssanitäter: 30. Juni 2029 zulässig, 1. Juli 2029 nicht. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 7, 1⟩ = false := by decide

/-- Vor dem Inkrafttreten (Beginn 30. Juni 2002) ist die Frage offen: `none`. -/
example : imRahmenAb ⟨2002, 6, 30⟩ ⟨2003, 1, 1⟩ .rettungssanitaeter = none := by decide

/-- Ab dem Inkrafttreten (Beginn 1. Juli 2002) gilt die Höchstdauer: 30 Monate bis 31. Dezember 2004 sind zulässig. -/
example : imRahmenAb ⟨2002, 7, 1⟩ ⟨2004, 12, 31⟩ .rettungssanitaeter = some true := by decide

end AustrianLawLean.SanG.Ausbildung
