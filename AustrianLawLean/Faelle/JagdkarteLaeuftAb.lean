import AustrianLawLean.WaffG.GewehreKategorieC
import AustrianLawLean.WaffG.ReisenMitWaffen
import AustrianLawLean.WaffG.Registrierung

/-!
# Fall 7.46: Die Jagdkarte läuft ab (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Franz ist 74 und will nicht mehr jagen. Seine Jagdkarte endet am 31. Jänner 2027, ein anderes Papier hat er nicht. Er besitzt eine Repetierbüchse der Kategorie C, die er 2024 gekauft und registriert hat.
Das Gewehr möchte er seiner Enkelin Eva schenken. Eva ist 19, studiert und macht gerade den Jagdkurs. Eine Jagdkarte hat sie noch nicht.
Zum Abschied lädt Franz im Jänner 2027 seinen Freund Sepp aus Passau zur Jagd ein. Sepp will zwei Gewehre der Kategorie C und seine Pistole mitbringen. Alle drei Waffen stehen in seinem Europäischen Feuerwaffenpass.

## Was der Fall zeigt

* **Franz hat 18 Monate Zeit.** Bis 31. Juli 2028 darf er das Gewehr behalten. Stellt er bis dahin einen Antrag auf eine Waffenbesitzkarte, darf er es bis zur Entscheidung behalten (`franz_frist`).
* **Tragen darf er es nicht mehr.** Ab dem Ende der Jagdkarte darf er das Gewehr nicht führen, auch nicht im eigenen Revier (`franz_fuehren`).
* **Eva darf das Gewehr noch nicht bekommen,** auch nicht geborgt. Mit der Jagdkarte geht es (`eva_ohne_jagdkarte`).
* **Eine Waffenbesitzkarte hilft ihr kaum.** Mit 19 liegt sie im Ermessen der Behörde, und Eva müsste nachweisen, dass sie das Gewehr für die Jagd braucht (`eva_waffenbesitzkarte`).
* **Das Geschenk läuft über den Waffenhändler.** Es ist Evas erstes Gewehr. Sie bekommt es erst nach vier Wochen (`schenkung_an_eva`).
* **Sepp darf die Gewehre mitbringen, die Pistole nicht.** Für sie braucht er vorher eine Bewilligung (`sepp_auf_besuch`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Waffengesetz 1996 (Gesetzesnummer `10006016`): § 34 (`NOR40271915`), § 35 (`NOR40271917`), § 38 (`NOR40271919`), § 44c (`NOR40271933`), § 41f (`NOR40271929`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Nicht modelliert

* Die Übergangsregel für alte Gewehre (§ 58 Abs 31 WaffG). Sie hilft Franz nicht, weil er das Gewehr erst 2024 registriert hat.
* Ob Franz die Schenkung auch selbst melden muss (offen, siehe `WaffG.GewehreKategorieC`).
* Was das Jagdgesetz des Landes von Gästen verlangt, etwa eine Jagdgastkarte.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.46: §§ 34, 35, 38, 41f WaffG | `franz_frist`, `franz_fuehren`, `eva_ohne_jagdkarte`, `eva_waffenbesitzkarte`, `schenkung_an_eva`, `sepp_auf_besuch`

namespace AustrianLawLean.Faelle.JagdkarteLaeuftAb

open Grundlagen (Datum)
open Grundlagen.Wertung.Wertung
open WaffG

/-- Letzter Tag der Jagdkarte von Franz. -/
def ende : Datum := ⟨2027, 1, 31⟩

/-- Sepp kommt mit zwei Gewehren und der Pistole. -/
def sepp : ReisenMitWaffen.EuBesuch := { ReisenMitWaffen.jaegerAusBayern with gepaeck := { ReisenMitWaffen.zweiGewehre with kategorieB := 1 } }

/-- Franz nach dem Ende der Jagdkarte: Er darf das Gewehr in der Frist noch behalten. -/
def franz : GewehreKategorieC.Person := { GewehreKategorieC.ohnePapier with alter := 74, papiere := [.jagdkarte false], darfBehalten := true }

/-- Eva, noch ohne Jagdkarte. -/
def eva : GewehreKategorieC.Person := { GewehreKategorieC.ohnePapier with alter := 19 }

/-- Ohne Antrag endet die Frist am 31. Juli 2028. Ein Antrag im Juli 2028 erlaubt den Besitz bis zur Entscheidung. -/
theorem franz_frist :
    GewehreKategorieC.nochErlaubt .abgelaufen ende ⟨2028, 7, 31⟩ none false = ja ∧ GewehreKategorieC.nochErlaubt .abgelaufen ende ⟨2028, 8, 1⟩ none false = nein ∧
    GewehreKategorieC.nochErlaubt .abgelaufen ende ⟨2028, 10, 1⟩ (some (⟨2028, 7, 20⟩, .laeuft)) false = ja := by
  decide +kernel

/-- Solange die Jagdkarte gilt, darf Franz das Gewehr führen. Danach darf er es noch besitzen, aber nicht mehr führen. -/
theorem franz_fuehren : { franz with papiere := [.jagdkarte true] }.darfFuehren .sonst = ja ∧ franz.darfBesitzen = ja ∧ franz.darfFuehren .sonst = nein := by
  decide

/-- Ohne Papier darf Eva das Gewehr nicht bekommen, mit Jagdkarte schon. -/
theorem eva_ohne_jagdkarte : eva.darfBekommen .inOesterreich = nein ∧ { eva with papiere := [.jagdkarte true] }.darfBekommen .inOesterreich = ja := by
  decide

/-- Mit 19 gibt es die Waffenbesitzkarte nur nach Ermessen und nur mit Nachweis, mit 21 besteht bei einer Rechtfertigung Anspruch. -/
theorem eva_waffenbesitzkarte :
    Dokumente.waffenbesitzkarteC 19 true true nein = .versagt ∧ Dokumente.waffenbesitzkarteC 19 true true ja = .ermessen ∧ Dokumente.waffenbesitzkarteC 21 true true nein = .anspruch := by
  decide

/-- Der Händler muss mitwirken, und Eva wartet vier Wochen. Die Tage sind ab dem Vertrag gezählt. -/
theorem schenkung_an_eva :
    GewehreKategorieC.Weitergabe.privatUebereignet.brauchtHaendler = true ∧ Registrierung.ueberlassungErlaubt 0 28 true false false = false ∧ Registrierung.ueberlassungErlaubt 0 29 true false false = true := by
  decide

/-- Mit der Pistole darf Sepp nicht ohne Bewilligung kommen, nur mit den Gewehren schon. -/
theorem sepp_auf_besuch : sepp.darfMitbringen = nein ∧ { sepp with gepaeck := ReisenMitWaffen.zweiGewehre }.darfMitbringen = ja ∧ { sepp with bewilligt := true }.darfMitbringen = ja := by
  decide

end AustrianLawLean.Faelle.JagdkarteLaeuftAb
