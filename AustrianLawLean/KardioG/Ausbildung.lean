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
* **Monate in § 35 Abs 1:** Gerechnet werden volle Kalendermonate vom Beginn der Ausbildung bis zu ihrem Ende (Lesart: ein angeschnittener
  Monat zählt nicht). Eingaben sind Beginn und Ende; die Zählweise (Kalendermonate oder Vollzeitmonate) ist nicht geregelt.

## Rechtsprechung

Für § 20 und § 35 nicht gesondert abgefragt (bei § 9 des Gesetzes: 0 Treffer, siehe Berufsberechtigung). Die Modelle sind aus dem
Wortlaut gebildet.

## Befunde

* **Die Vollzeitdauer ist 18 Monate, die Teilzeitdauer ist nicht beziffert (`teilzeit_ohne_zahl`).** Das Modell sagt bei Teilzeit nichts über
  die Dauer; ein Ergebnis wie „18 Monate“ wäre dort falsch.
* **Die Anerkennung vor Inkrafttreten verlangt mindestens 18 Monate (`anerkennbar_grenze`).** Der Grenzfall 17 nicht, 18 ja.

## Nicht modelliert

* **§ 20 und § 21 bis § 32 (Ausbildungsstätten, theoretische und praktische Ausbildung, Prüfungen, Diplom):** nicht modelliert; § 20 ist
  nur die Dauer.
* **§ 35 Abs 2 bis 4 (Antrag bis 31. März 1999, Eintragung, Diplomprüfung binnen sechs Monaten):** nicht modelliert; das sind Fristen aus der
  Zeit um das Inkrafttreten 1999 und ohne Wirkung für die heutige Rechtslage. Die Frist des § 35 Abs 4 ist keine Zählung, die das Modell
  ohne Lesart rechnen kann.
* **§ 35 Abs 5 (Übernahme der Daten 2019):** nicht modelliert.
* **§ 35 Abs 1 zweite Alternative (Tätigkeit als Kardiotechniker), „im Inland“ und „vor dem Inkrafttreten“:** nicht modelliert; die
  Funktion nimmt Beginn und Ende der Ausbildung als Eingabe.
* **§ 34 (Strafbestimmungen: Geldstrafe bis zu 3 600 Euro; Versuch strafbar):** nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KardioG.Ausbildung

open AustrianLawLean.Grundlagen

/-- § 20: Mindestdauer der Ausbildung in Monaten bei Vollbeschäftigung (18). Bei Teilzeit gibt es keine Zahl im Wortlaut: `none`. -/
def mindestdauerMonate (vollzeit : Bool) : Option Nat :=
  if vollzeit then some 18 else none

/-- § 35 Abs 1 (Lesart): eine vor dem Inkrafttreten im Inland zurückgelegte Ausbildung ist anzuerkennen, wenn sie mindestens 18 volle
Kalendermonate dauert: sie endet am Tag vor dem 18. Monatstag nach ihrem Beginn oder später. Eingaben sind Beginn und Ende. -/
def anerkennbarVorInkraft (beginn ende : Datum) : Bool :=
  Datum.le (Datum.vortag (Datum.plusMonate beginn 18)) ende

/-! ## Beispiele und Grenzen (beidseitig) -/

/-- Vollzeit: 18 Monate. -/
example : mindestdauerMonate true = some 18 := by decide

/-- Teilzeit: keine Zahl im Wortlaut, das Modell gibt `none`. -/
example : mindestdauerMonate false = none := by decide

/-- Grenze: 17 volle Monate (1. Jänner 1998 bis 31. Mai 1999) sind nicht anzuerkennen. -/
example : anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 5, 31⟩ = false := by decide

/-- Grenze: 18 volle Monate (1. Jänner 1998 bis 30. Juni 1999) sind anzuerkennen. -/
example : anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 6, 30⟩ = true := by decide

/-! ## Sätze -/

/-- Grenze der Anerkennung (§ 35 Abs 1, Lesart): Endet die Ausbildung am 30. Juni 1999, sind es 18 volle Monate; am 29. Juni 1999 nicht. Ein späteres Ende bleibt anerkennbar. -/
theorem anerkennbar_grenze :
    anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 6, 30⟩ = true ∧ anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 7, 1⟩ = true ∧
      anerkennbarVorInkraft ⟨1998, 1, 1⟩ ⟨1999, 6, 29⟩ = false := by
  decide

/-- Teilzeit ergibt nie eine Zahl: `mindestdauerMonate` liefert nur für Vollzeit einen Wert (§ 20 „entsprechend länger“). -/
theorem teilzeit_ohne_zahl (n : Nat) : mindestdauerMonate false ≠ some n := by
  simp [mindestdauerMonate]

end AustrianLawLean.KardioG.Ausbildung
