import AustrianLawLean.WaffG.Waffenbegriff
import AustrianLawLean.WaffG.BesitzUndFuehren
import AustrianLawLean.WaffG.Jugendliche
import AustrianLawLean.WaffG.SportschuetzeUndSchiessstaette

/-!
# Fall 7.45: Ein Luftdruckgewehr zum Geburtstag (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Lukas wird 16. Sein Großvater schenkt ihm ein Luftdruckgewehr mit 4,5 mm und einen Pfefferspray. Die Eltern sind einverstanden, bei der Behörde war niemand.
Lukas ist seit vier Monaten im Schützenverein und übt dort auf der behördlich genehmigten Schießstätte. Er fährt mit dem Bus hin, das Gewehr liegt entladen in einem verschlossenen Koffer.
Darf er das Gewehr und den Spray behalten? Darf er im Verein schießen? Und was müssen die Eltern tun?

## Was der Fall zeigt

* **Behalten darf er beides nicht:** Unter 18 ist der Besitz von Waffen verboten, auch von Luftdruckgewehren und Pfefferspray. Das Einverständnis der Eltern ändert daran nichts (`lukas_ohne_bewilligung`).
* **Die Schenkung ist nichtig,** soweit das Verbot reicht (`lukas_ohne_bewilligung`).
* **Für das Gewehr gibt es einen Weg:** Die Eltern können ab 16 eine Bewilligung für den Schießsport beantragen. Lukas muss verlässlich und reif genug sein. Die Behörde entscheidet nach Ermessen. Für den Spray gibt es keine Bewilligung (`lukas_bewilligung_sport`).
* **Schießen im Verein darf er schon jetzt.** Auf der genehmigten Schießstätte gelten die Regeln über den Besitz nicht. Selbst hinbringen oder mit nach Hause nehmen darf er das Gewehr ohne Bewilligung nicht (`lukas_schiessstaette`).
* **Der Koffer im Bus hilft nur beim Führen.** Wer die Waffe entladen und verschlossen befördert, führt sie nicht. Besitz ist es trotzdem, und der ist ohne Bewilligung verboten (`lukas_bus`).
* **Sportschütze** im Sinn des Gesetzes ist er nach vier Monaten ohne Wettbewerbe noch nicht. Für die Bewilligung nach § 11 verlangt das Gesetz das auch nicht (`lukas_sportschuetze`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Waffengesetz 1996 (Gesetzesnummer `10006016`): § 1 (`NOR12066038`), § 6 (`NOR40271897`), § 7 (`NOR12066044`), § 11 (`NOR40271899`), § 11b (`NOR40211240`), § 14 (`NOR40271902`), § 45 (`NOR40271945`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Nicht modelliert

* Die Strafen für den Großvater und für Lukas (§ 51 WaffG). Beim Luftdruckgewehr ist offen, ob der Besitz strafbar ist; siehe `WaffG.Strafen`.
* Ob der Verein die Vorgaben des Vereinsrechts oder der Schießstättengenehmigung für Jugendliche einhält.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.45: §§ 1, 6, 7, 11, 11b, 14 WaffG | `lukas_ohne_bewilligung`, `lukas_bewilligung_sport`, `lukas_schiessstaette`, `lukas_bus`, `lukas_sportschuetze`

namespace AustrianLawLean.Faelle.LuftdruckgewehrZumGeburtstag

open Grundlagen.Wertung.Wertung
open WaffG

/-- Lukas mit dem Gewehr, ohne Bewilligung. -/
def gewehr : Jugendliche.Fall := { alter := 16, sache := .minderwirksam, bewilligt := none, anlass := .sonstiger, fuerAusbildungNoetig := false }

/-- Lukas mit dem Pfefferspray. -/
def spray : Jugendliche.Fall := { gewehr with sache := .andereWaffe }

/-- Der Antrag der Eltern. -/
def antrag : Jugendliche.Antrag := { alter := 16, vomGesetzlichenVertreter := true, zweck := .sport, verlaesslich := ja, reif := offen }

/-- Vier Monate im Verein, wöchentlich dabei, keine Wettbewerbe. -/
def lukasImVerein : SportschuetzeUndSchiessstaette.Schuetze := { SportschuetzeUndSchiessstaette.einJahrDabei with monate := 4, termine := 16, termineLetztesJahr := 16 }

/-- Ohne Bewilligung darf Lukas weder Gewehr noch Spray besitzen. Die Schenkung ist nichtig. -/
theorem lukas_ohne_bewilligung :
    gewehr.verboten = ja ∧ spray.verboten = ja ∧ gewehr.geschaeftNichtig = ja ∧ spray.geschaeftNichtig = ja := by
  decide

/-- Für das Gewehr hängt die Bewilligung an der Reife. Für den Spray ist sie ausgeschlossen. Mit Bewilligung ist das Gewehr erlaubt, und die Eltern müssen es sicher verwahren. -/
theorem lukas_bewilligung_sport :
    antrag.darfBewilligen .minderwirksam nein = offen ∧ { antrag with reif := ja }.darfBewilligen .minderwirksam nein = ja ∧ { antrag with reif := ja }.darfBewilligen .andereWaffe nein = nein ∧
    { antrag with reif := ja, alter := 15 }.darfBewilligen .minderwirksam nein = nein ∧ { gewehr with bewilligt := some .sport }.verboten = nein ∧ Jugendliche.verwahrung true 16 = .gesetzlicherVertreter := by
  decide

/-- Auf der genehmigten Schießstätte gelten die Regeln über den Besitz von Schusswaffen nicht. -/
theorem lukas_schiessstaette :
    SportschuetzeUndSchiessstaette.Regel.schusswaffen.gilt (.schiessstaette true) = false ∧ SportschuetzeUndSchiessstaette.Regel.schusswaffen.gilt .sonst = true ∧
    SportschuetzeUndSchiessstaette.verantwortlich false false = .gesetzlicherVertreter := by
  decide

/-- Im Bus führt er das Gewehr nicht, besitzt es aber. -/
theorem lukas_bus : BesitzUndFuehren.gewehrImKoffer.fuehrt = nein ∧ BesitzUndFuehren.Lage.innehabung.besitz = true := by
  decide

/-- Sportschütze ist er noch nicht. Mit drei Wettbewerben wäre er es, wenn der Verein das bestätigt. -/
theorem lukas_sportschuetze : lukasImVerein.sportschuetze = nein ∧ { lukasImVerein with wettbewerbe := 3 }.sportschuetze = ja := by
  decide

end AustrianLawLean.Faelle.LuftdruckgewehrZumGeburtstag
