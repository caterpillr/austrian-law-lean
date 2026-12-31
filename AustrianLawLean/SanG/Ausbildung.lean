import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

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

* **Zählung der Monate (offen):** Der Wortlaut sagt nicht, wie Monate gezählt werden. Bis zum Tag vor dem zahlengleichen Tag nach
  30, 24 oder 6 Monaten ist das Ergebnis `ja`; am zahlengleichen Tag selbst (§ 902 Abs 2 ABGB ließe ihn zu) `offen`; danach `nein`.
  Fehlt der Tag im Zielmonat, gilt der Monatsletzte.
* **Aufgeteilte Ausbildung:** Modelliert ist die aufgeteilte Ausbildung; die Spanne reicht vom Beginn bis zum Ende, Unterbrechungen
  eingerechnet (Lesart). Ob die Höchstdauer auch für eine Ausbildung »in einem« gilt, ist nicht modelliert.

## Rechtsprechung

Abgefragt am 28. 12. 2026 unter ‚SanG‘ (VwGH 3, LVwG 12 Treffer): kein Rechtssatz zu den hier modellierten Ausbildungsbestimmungen.
LVwG Tirol LVwG-2018/24/1514-1 vom 8. 1. 2019 betrifft die Bewilligung einer Ausbildung (§ 45); sie ist hier nicht ausgewertet. Die
Modelle sind aus dem Wortlaut gebildet.

## Befunde

* **Die Höchstdauer begrenzt das Ende, nicht die Zahl angeschnittener Monate (`imRahmen`).** Ein Beginn am 15. Jänner 2027 mit Ende am
  14. Jänner 2029 ist zulässig; das Ende am 15. Jänner 2029 lässt der Text offen.

## Nicht modelliert

* **Zulassung (§§ 27, 36, 38, 41) und Ausschluss (§ 28):** in `SanG.Zulassung`.
* **Abschlussprüfungen (§ 30) und Stundenumfang:** in `SanG.Umfang`.
* **Verkürzte Ausbildungen (§ 34 und Anrechnung nach § 48):** für sie gelten die Höchstdauern nicht unverändert; § 48 ist nicht modelliert.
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

/-- § 29, aufgeteilte Ausbildung: `ja` bis zum Tag vor dem zahlengleichen Tag nach der Höchstdauer, `offen` an diesem Tag (die
Zählweise sagt der Text nicht), sonst `nein`; auch `nein`, wenn das Ende vor dem Beginn liegt. -/
def imRahmen (a : Ausbildung) (beginn ende : Datum) : Wertung.Wertung :=
  if Datum.lt ende beginn then .nein
  else if Datum.le ende (Datum.vortag (Datum.plusMonate beginn (hoechstdauerMonate a))) then .ja
  else if Datum.le ende (Datum.plusMonate beginn (hoechstdauerMonate a)) then .offen
  else .nein

/-- Lesart: Ausbildungen, die vor dem Inkrafttreten begonnen wurden, richten sich nach den Übergangsbestimmungen (§§ 55 bis 62,
nicht modelliert). Ab dem Inkrafttreten (Beginn am 1. Juli 2002 oder später) gilt `imRahmen`; davor ist `none` (offen). -/
def imRahmenAb (beginn ende : Datum) (a : Ausbildung) : Option Wertung.Wertung :=
  if Datum.lt beginn inkrafttreten then none else some (imRahmen a beginn ende)

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Rettungssanitäter: 1. Jänner 2027 bis 30. Juni 2029 sind genau 30 Monate, noch zulässig. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 6, 30⟩ = .ja := by decide

/-- Rettungssanitäter: bis 31. Juli 2029 sind 31 Monate, nicht mehr zulässig. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 7, 31⟩ = .nein := by decide

/-- Notfallsanitäter: 1. Jänner 2027 bis 31. Dezember 2028 sind 24 Monate, noch zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = .ja := by decide

/-- Notfallsanitäter: 25 Monate (bis 31. Jänner 2029) sind nicht mehr zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 1⟩ ⟨2029, 1, 31⟩ = .nein := by decide

/-- Notfallkompetenz: sechs Monate (1. März bis 31. August) zulässig. -/
example : imRahmen .notfallkompetenz ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ = .ja := by decide

/-- Notfallkompetenz: sieben Monate (1. März bis 30. September) nicht zulässig. -/
example : imRahmen .notfallkompetenz ⟨2027, 3, 1⟩ ⟨2027, 9, 30⟩ = .nein := by decide

/-- Angeschnittene Monate zählen nicht voll: 15. Jänner 2027 bis 14. Jänner 2029 sind 24 Monate, zulässig. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = .ja := by decide

/-- Am zahlengleichen Tag nach 24 Monaten offen, am Tag danach nein. -/
example : imRahmen .notfallsanitaeter ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = .offen := by decide
example : imRahmen .notfallsanitaeter ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ = .nein := by decide

/-- Grenze Rettungssanitäter: 30. Juni 2029 `ja`, 1. Juli 2029 `offen`, 2. Juli 2029 `nein`. -/
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 7, 1⟩ = .offen := by decide
example : imRahmen .rettungssanitaeter ⟨2027, 1, 1⟩ ⟨2029, 7, 2⟩ = .nein := by decide

/-- Vor dem Inkrafttreten (Beginn 30. Juni 2002) ist die Frage offen: `none`. -/
example : imRahmenAb ⟨2002, 6, 30⟩ ⟨2003, 1, 1⟩ .rettungssanitaeter = none := by decide

/-- Ab dem Inkrafttreten (Beginn 1. Juli 2002) gilt die Höchstdauer: 30 Monate bis 31. Dezember 2004 sind zulässig. -/
example : imRahmenAb ⟨2002, 7, 1⟩ ⟨2004, 12, 31⟩ .rettungssanitaeter = some .ja := by decide

end AustrianLawLean.SanG.Ausbildung
