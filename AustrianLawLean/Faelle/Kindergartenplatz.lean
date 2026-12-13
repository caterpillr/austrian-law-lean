import AustrianLawLean.WrKGG.Gruppen
import AustrianLawLean.WrKGG.Personal
import AustrianLawLean.WrKGG.Betrieb

/-!
# Fall: Ein neuer Kindergarten in Wien (fiktiver Fall)

## Sachverhalt

Ein Verein betreibt in Wien einen Kindergarten mit vier Kindergartengruppen und insgesamt 24 Kindern. Im
August 2026 melden sich mehrere Familien:

* Die Eltern eines Kindes, geboren am 15. November 2023, möchten es schon am 15. August 2026 aufnehmen lassen, drei Monate vor dem
  dritten Geburtstag. Die Leiterin hält das nach einem Gespräch für das Wohl des Kindes vorteilhaft.
* Für einen Platz in der Gruppe kommt ein Kind mit ärztlicher Diagnose nach ICD 11 und erhöhtem Betreuungsbedarf in Betracht; der
  Verein erfährt davon am 1. September 2026 und zeigt die Betreuung am 15. September 2026 bei der Behörde an, mit einem
  Inklusionskonzept. Es ist das einzige solche Kind in der Gruppe.
* Weil keine Elementarpädagogin zu finden ist, will der Verein eine Assistenzpädagogin mit 16 Unterrichtseinheiten Fortbildung an
  Stelle einer Elementarpädagogin einsetzen und zeigt das am 15. Juni 2026 der Behörde an. In zwei der vier Gruppen ist schon
  nicht entsprechend ausgebildetes Personal eingesetzt, und eine dritte Gruppe will der Verein auch so besetzen.
* Der Träger übernimmt einen Teil der Leitungsaufgaben und gibt der Leiterin 21 Wochenstunden.
* Die Eltern von sechs der 24 Kinder verlangen schriftlich einen Elternabend.

Was ist zulässig?

## Was der Fall zeigt

* **Frühaufnahme offen (`fall_frueh`):** Die Aufnahme am 15. August 2026 ist nach § 3 Abs 1 Z 3 WKGG möglich, wenn sie dem Kindeswohl
  vorteilhaft ist; ohne Wertung ist das Ergebnis offen, mit der Wertung der Leiterin (`ja`, Annahme) ist sie zulässig, am 14. August 2026 wäre sie es nicht.
* **Inklusion erfüllt, Plan bis Dezember (`fall_inklusion`):** Die Anzeige am 15. September ist am 14. Tag nach der Kenntnis
  rechtzeitig; mit der bejahten Wertung „erhöhter Betreuungsbedarf“ (Annahme) sind die Voraussetzungen erfüllt; der Entwicklungs-
  und Teilhabeplan ist bis 15. Dezember 2026 vorzulegen.
* **Leitung (`fall_leitung`):** Bei vier Gruppen sind 30 Stunden das Soll; mit Übernahme von Aufgaben genügen 21 (70 %), 20 nicht.
* **Assistenzpädagogin (`fall_personal`):** Sie erfüllt die Voraussetzungen des § 3b Abs 2 Z 1 lit d und Abs 3; der Einsatz ist
  bis 31. August 2026 zulässig, die Behörde hat nichts zu untersagen. Weil aber in zwei von vier Gruppen schon so besetzt ist (die
  Hälfte), ist eine weitere Anzeige für die dritte Gruppe nach § 3b Abs 6 nicht mehr zulässig.
* **Elternabend (`fall_elternabend`):** Sechs von 24 Kindern sind genau ein Viertel; die Leiterin muss einberufen, der Termin liegt
  in den nächsten drei Betriebswochen. Unterbleibt es, droht dem Träger eine Geldstrafe bis zu 500 Euro (§ 13 Abs 3).

## Verwendete Normen

§§ 3 Abs 1 Z 3, 3a Abs 4 und 5, 3b, 3c, 4 Abs 2 und 4, 13 Wiener Kindergartengesetz (über `WrKGG.Gruppen`, `WrKGG.Personal`,
`WrKGG.Betrieb`).

## Nicht modelliert

Die Höchstzahl der Kinder und das Betreuungsverhältnis (Verordnung nach § 9), der Bescheid der Behörde nach § 3c Abs 4, die
Anzeige als Verfahren, die Bewilligung des Kindergartens (§§ 5 bis 7), die Inhalte des Inklusionskonzepts und die Wertungen selbst
(hier als `ja` angenommen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Kindergartenplatz

open AustrianLawLean.WrKGG

/-- Die Frühaufnahme am 15. August 2026 ist mit der bejahten Wertung zulässig, am 14. August 2026 nicht. -/
theorem fall_frueh :
    Gruppen.aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .offen = .offen ∧
    Gruppen.aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .ja = .zulaessig ∧
    Gruppen.aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 14⟩ .ja = .unzulaessig := by
  decide

/-- Die Inklusion ist mit der bejahten Wertung erfüllt, die Planfrist endet am 15. Dezember 2026. -/
theorem fall_inklusion :
    Betrieb.inklusionPruefung Betrieb.beispiel .ja = .erfuellt ∧
    Betrieb.planRechtzeitig ⟨2026, 9, 15⟩ ⟨2026, 12, 15⟩ none = true ∧
    Betrieb.planRechtzeitig ⟨2026, 9, 15⟩ ⟨2026, 12, 16⟩ none = false := by
  decide

/-- Bei vier Gruppen sind 30 Stunden das Soll; mit Übernahme genügen 21, 20 nicht. -/
theorem fall_leitung :
    Gruppen.stundenAbs4 4 = some 30 ∧ Gruppen.ausreichend 4 21 true = some true ∧
    Gruppen.ausreichend 4 20 true = some false := by
  decide

/-- Der Einsatz der Assistenzpädagogin ist nicht zu untersagen und dauert bis 31. August 2026; zwei von vier Gruppen sind die Hälfte,
    eine weitere Anzeige ist nicht mehr zulässig, bei einer von vier Gruppen wäre sie es. -/
theorem fall_personal :
    Personal.untersagungsPflicht .elementar Personal.nurAssistenz = false ∧
    Personal.kindergartenjahrEnde ⟨2026, 6, 15⟩ = ⟨2026, 8, 31⟩ ∧
    Personal.weitereAnzeigeZulaessig 4 2 false = false ∧ Personal.weitereAnzeigeZulaessig 4 1 false = true := by
  decide

/-- Sechs von 24 Kindern sind ein Viertel: Der Elternabend ist einzuberufen; die Strafe bei Verletzung ist höchstens 500 Euro. -/
theorem fall_elternabend :
    Betrieb.elternabendPflicht 24 6 = true ∧ Betrieb.elternabendPflicht 24 5 = false ∧ Betrieb.elternabendRechtzeitig 3 = true ∧
    Betrieb.hoechststrafeEuro .elternpflichtVerletzt = 500 := by
  decide

end AustrianLawLean.Faelle.Kindergartenplatz
