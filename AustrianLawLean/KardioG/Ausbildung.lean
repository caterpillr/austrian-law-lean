import AustrianLawLean.Grundlagen.Datum

/-!
# Kardiotechnikergesetz: Dauer der Ausbildung (§ 20) und Anerkennung vor Inkrafttreten (§ 35 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Kardiotechnikergesetz (KTG), Gesetzesnummer 10011129, Fassung vom 28. Dezember 2026
(Abruf 28. 12. 2026). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zitate mit Dokumentnummern (`NOR…`):

* **§ 20** (`NOR12142428`): „Die Ausbildung im kardiotechnischen Dienst ist eine berufsbegleitende Ausbildung in der Dauer von 18 Monaten im
  Rahmen eines vollbeschäftigten Dienstverhältnisses zu einer Krankenanstalt, bei Teilzeitbeschäftigung entsprechend länger.“
* **§ 35 Abs 1** (`NOR40203660`): „Eine vor dem Inkrafttreten dieses Bundesgesetzes im Inland zurückgelegte Ausbildung für die Tätigkeit im
  kardiotechnischen Dienst beziehungsweise Tätigkeit als Kardiotechniker ist anzuerkennen, sofern diese zumindest 18 Monate beträgt.“

## Geltungsbeginn

Modelliert ist die Fassung vom 28. Dezember 2026. § 35 ist eine Übergangsbestimmung zum Inkrafttreten am 1. Jänner 1999 (§ 36 Abs 1,
`NOR40204899`). Die Anerkennung vor diesem Tag bezieht sich auf Ausbildungen vor 1999; das Modell ist dafür nur als Rechenregel zu lesen.

## Lesarten

* **„Teilzeitbeschäftigung entsprechend länger“:** Der Wortlaut nennt keine Zahl für die Teilzeit. Das Modell gibt dort `none` aus
  (weiß das Modell nicht), statt eine Dauer zu erfinden.
* **Monate in § 35 Abs 1:** Gerechnet werden volle Monate vom Beginn der Ausbildung bis zu ihrem Ende (Lesart: ein angeschnittener
  Monat ab dem Tag des Beginns zählt nicht). Eingaben sind Beginn und Ende; die Zählweise (Kalendermonate oder Vollzeitmonate) ist nicht geregelt.

## Rechtsprechung

Abfragen am 28. 12. 2026 unter ‚KTG‘ und ‚KardiotechnikerG‘ (VwGH, LVwG): 0 Treffer. Die Modelle sind aus dem Wortlaut gebildet.

## Befunde

* Keine. Die Sätze unten geben die Grenzen des Wortlauts wieder.

## Nicht modelliert

* **§ 20 und § 21 bis § 32 (Ausbildungsstätten, theoretische und praktische Ausbildung, Prüfungen, Diplom):** nicht modelliert; § 20 ist
  nur die Dauer.
* **§ 35 Abs 2 bis 4 (Antrag bis 31. März 1999, Eintragung, Diplomprüfung binnen sechs Monaten):** nicht modelliert; das sind Fristen aus der
  Zeit um das Inkrafttreten 1999 und ohne Wirkung für die heutige Rechtslage. Die Frist des § 35 Abs 4 ist keine Zählung, die das Modell
  ohne Lesart rechnen kann.
* **§ 35 Abs 5 (Übernahme der Daten 2019):** nicht modelliert.
* **§ 35 Abs 1 zweite Alternative (Tätigkeit als Kardiotechniker), ‚im Inland‘:** nicht modelliert. Eine Ausbildung, die nicht vor dem
  1. Jänner 1999 endete, ergibt `none`.
* **§ 34 (Strafbestimmungen: Geldstrafe bis zu 3 600 Euro; Versuch strafbar):** nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KardioG.Ausbildung

open AustrianLawLean.Grundlagen

/-- § 20: Mindestdauer der Ausbildung in Monaten bei Vollbeschäftigung (18). Bei Teilzeit gibt es keine Zahl im Wortlaut: `none`. -/
def mindestdauerMonate (vollzeit : Bool) : Option Nat :=
  if vollzeit then some 18 else none

/-- § 35 Abs 1 (Lesart), nur die Ausbildung: eine vor dem Inkrafttreten (1. Jänner 1999) abgeschlossene Ausbildung ist anzuerkennen,
wenn sie mindestens 18 volle Monate dauerte (Ende am Tag vor dem 18. Monatstag nach dem Beginn oder später). Endete sie nicht vor dem
Inkrafttreten oder liegt das Ende vor dem Beginn (unmöglich): `none`. `some false` sagt nichts über eine Anerkennung auf Grund einer Tätigkeit als Kardiotechniker. -/
def anerkennbarVorInkraft (beginn ende : Datum) : Option Bool :=
  if Datum.le beginn ende && Datum.lt ende ⟨1999, 1, 1⟩ then some (Datum.le (Datum.vortag (Datum.plusMonate beginn 18)) ende) else none

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Vollzeit: 18 Monate. -/
example : mindestdauerMonate true = some 18 := by decide

/-- Teilzeit: keine Zahl im Wortlaut, das Modell gibt `none`. -/
example : mindestdauerMonate false = none := by decide

/-- Grenze: 17 volle Monate (1. Jänner 1997 bis 31. Mai 1998) sind nicht anzuerkennen. -/
example : anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1998, 5, 31⟩ = some false := by decide

/-- Endet die Ausbildung erst mit dem Inkrafttreten oder später: `none`. -/
example : anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1999, 1, 1⟩ = none := by decide

/-- Ende vor dem Beginn ist unmöglich: keine Antwort. -/
example : anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1997, 1, 1⟩ = none := by decide

/-- Letzter Tag vor dem Inkrafttreten: noch erfasst. -/
example : anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1998, 12, 31⟩ = some true := by decide

/-- Beginn und Ende am selben Tag: möglich, aber zu kurz. -/
example : anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1998, 1, 1⟩ = some false := by decide

/-! ## Sätze -/

/-- Grenze der Anerkennung (§ 35 Abs 1, Lesart): Beginn 1. Jänner 1997, Ende 30. Juni 1998 sind 18 volle Monate, 29. Juni 1998 nicht. -/
theorem anerkennbar_grenze :
    anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1998, 6, 30⟩ = some true ∧ anerkennbarVorInkraft ⟨1997, 1, 1⟩ ⟨1998, 6, 29⟩ = some false := by
  decide

/-- Ausgewiesen (entfaltet die Definition). Teilzeit ergibt nie eine Zahl: `mindestdauerMonate` liefert nur für Vollzeit einen Wert (§ 20 „entsprechend länger“). -/
theorem teilzeit_ohne_zahl (n : Nat) : mindestdauerMonate false ≠ some n := by
  simp [mindestdauerMonate]

end AustrianLawLean.KardioG.Ausbildung
