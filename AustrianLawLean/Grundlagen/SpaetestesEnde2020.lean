import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.Fristende

/-!
# Spätestmöglicher Tag einer Frist, die in das Frühjahr 2020 reicht

Gemeinsamer Baustein für Module, die nicht entscheiden, ob die COVID-19-Gesetze eine Frist gehemmt oder unterbrochen haben. Er
liefert den spätesten letzten Tag, den irgendeine Lesart ergibt: die Frist ohne Wirkung, mit der Hemmung nach § 2
1. COVID-19-JuBG (`Grundlagen.HemmungFruehjahr2020`) oder mit Neubeginn am 1. Mai 2020 (so § 1 1. COVID-19-JuBG für Gerichtsfristen,
`Grundlagen.GerichtsfristFruehjahr2020`), jeweils auf den nächsten Werktag verschoben. Nach diesem Tag ist eine Handlung in jeder
Lesart verspätet; davor bleibt sie `offen`.

## Annahmen

* Der Baustein nimmt an, dass keine Lesart weiter geht als Neubeginn am 1. Mai 2020 oder die 40 Tage der Hemmung, und dass keine
  Verordnung die Unterbrechung verlängert hat.
* Die Frist beginnt mit dem Tag `beginn` (der Ereignistag zählt nicht mit); `plus` rechnet aus dem Beginntag den rechnerischen
  letzten Tag.

## Nicht modelliert

* Ob eine der Regeln die jeweilige Frist erfasst: das entscheidet das Fachmodul nicht und dieser Baustein auch nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: spätestmöglicher Tag einer Frist im Frühjahr 2020 (Rechenhilfe zu § 2 1. COVID-19-JuBG, keine eigene Norm) | `spaetestes2020_beispiele`

namespace AustrianLawLean.Grundlagen.SpaetestesEnde2020

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 argKalender)

/-- Reicht die Frist mit Beginn `beginn` in die Zeit ab dem 22. März 2020? Ja, wenn der Beginn spätestens am 30. April 2020 liegt und
    das auf den Werktag verschobene rechnerische Ende nicht vor dem 22. März 2020. -/
def beruehrt (beginn : Datum) (plus : Datum → Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeAvg33 (plus beginn))

/-- Der spätestmögliche letzte Tag (siehe Kopf). Reicht die Frist nicht in das Frühjahr, ist es das verschobene rechnerische Ende. -/
def spaetestens (beginn : Datum) (plus : Datum → Datum) : Datum :=
  if beruehrt beginn plus then
    let hemmung := (HemmungFruehjahr2020.endenMonate (argKalender .offen) beginn plus).2
    let neu := plus ⟨2020, 5, 1⟩
    fristendeAvg33 (if Datum.lt neu hemmung then hemmung else neu)
  else fristendeAvg33 (plus beginn)

/-- Zwei Wochen ab dem 20. März 2020 enden spätestens am 15. Mai (Neubeginn am 1. Mai); acht Wochen ab dem 3. Februar spätestens am 26. Juni
    (1. Mai + 56 Tage). Eine Frist, die am 10. März endete, bleibt. -/
theorem spaetestes2020_beispiele :
    spaetestens ⟨2020, 3, 20⟩ (·.plusTage 14) = ⟨2020, 5, 15⟩ ∧
    spaetestens ⟨2020, 2, 3⟩ (·.plusTage 56) = ⟨2020, 6, 26⟩ ∧
    spaetestens ⟨2020, 2, 25⟩ (·.plusTage 14) = ⟨2020, 3, 10⟩ ∧
    spaetestens ⟨2020, 5, 4⟩ (·.plusTage 14) = ⟨2020, 5, 18⟩ ∧
    spaetestens ⟨2019, 12, 31⟩ (fun _ => ⟨2020, 6, 30⟩) = ⟨2020, 8, 10⟩ := by
  decide +kernel

-- Ränder des Zeitfensters: Beginn am 30. April 2020 liegt darin, am 1. Mai nicht.
example : beruehrt ⟨2020, 4, 30⟩ (·.plusTage 14) = true ∧ beruehrt ⟨2020, 5, 1⟩ (·.plusTage 14) = false := by decide +kernel

end AustrianLawLean.Grundlagen.SpaetestesEnde2020
