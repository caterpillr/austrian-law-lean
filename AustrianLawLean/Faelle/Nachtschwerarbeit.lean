import AustrianLawLean.NSchG.Begriffe
import AustrianLawLean.NSchG.Monat
import AustrianLawLean.NSchG.Sonderruhegeld

/-!
# Fall: Nachtschicht im Tiefkühllager (fiktiver Fall)

## Sachverhalt

Eine Lagerarbeiterin, geboren 1974, arbeitet in der Nachtschicht von 22 Uhr bis 6 Uhr in einem Tiefkühllager, überwiegend
im begehbaren Kühlraum bei minus 24 Grad Celsius; Arbeitsbereitschaft fällt nicht regelmäßig und in erheblichem Umfang
an. Sie ist pflichtversichert in der Pensionsversicherung; ihr Dienstgeber hat keinen Durchrechnungszeitraum über drei
Monate. In den Monaten Jänner bis April hat sie an 9, 4, 8 und 5 Nachtschwerarbeitstagen im jeweiligen Kalendermonat
gearbeitet (Jänner 9, Februar 4, März 8, April 5, in dieser zeitlichen Folge). Ihr Entgelt als allgemeine Beitragsgrundlage
beträgt im April 3.200 Euro. Mit 52 Jahren und 200 Beitragsmonaten mit Nachtschwerarbeits-Beitrag in den letzten 360
Kalendermonaten fragt sie nach dem Sonderruhegeld. Sie hat ihre Beschäftigung beendet und übt am Stichtag weder eine
selbständige noch eine unselbständige Erwerbstätigkeit aus.

Ist ihre Schicht Nachtschwerarbeit, welche Monate sind Nachtschwerarbeitsmonate, wie hoch wäre der Beitrag nach dem Satz im
Wortlaut des Gesetzes, und hat sie
Anspruch auf das Sonderruhegeld?

## Was der Fall zeigt

* **Nachtschwerarbeit durch die Temperatur (`fall_nachtschwerarbeit`).** Die Schicht hat acht Nachtstunden, die
  Arbeitsbereitschaft fällt nicht erheblich an: Nachtarbeit. Bei minus 24 Grad ist die Raumtemperatur „niedriger als –21 Grad“
  (Z 3), bei überwiegendem Aufenthalt im Kühlraum also Nachtschwerarbeit; schon die enge Lesart trägt das (`kuehlraumZ3`). Bleiben alle
  Belastungen offen, ist das Ergebnis offen, steht die Schichtlänge unter sechs Stunden, steht Nein fest.
* **Nachtschwerarbeitsmonate nach der Zwölf-Tage-Regel (`fall_monate`).** Jänner (9 Tage) und März (8 Tage) haben mindestens
  sechs Tage. Februar hat nur 4 Tage, zählt aber, weil Jänner und Februar zusammen 13 Tage haben (zwölf genügen). Auch der
  April mit nur 5 Tagen zählt, weil März und April zusammen 13 Tage haben. Hätte sie im März nur 5 Tage gearbeitet, wäre der
  April kein Nachtschwerarbeitsmonat: 5 und 5 sind 10, mit dem Februar 14, und die Achtzehn-Tage-Regel ist nicht erreicht.
* **Beitrag (`fall_beitrag`).** Dass der April ein Nachtschwerarbeitsmonat ist, rechnet der Satz aus den Tagen. Wie hoch der
  Beitrag heute ist, bleibt **offen**: Nach dem Satz im Wortlaut (2 vH) wären es 64 Euro von 3.200 Euro (ohne Sonderzahlung); ob
  eine Verordnung nach Art. XI Abs. 5 den Satz geändert hat, ist nicht geprüft.
* **Sonderruhegeld (`fall_sonderruhegeld`).** Mit 52 Jahren, 200 Beitragsmonaten in den letzten 360 Kalendermonaten (mehr als
  die Hälfte, also 180 und mehr) und ohne Erwerbstätigkeit hat sie nach dem Wortlaut von Art. X Abs. 1 dem Grunde nach Anspruch;
  mit 51 Jahren nicht. Die Einkommensgrenze (551,10 Euro) ist ein nicht aus dem RIS gelesener Beispielwert und wird hier nicht
  gebraucht.

## Verwendete Normen

Art. VII Abs. 1, 2 (Z 3), Art. X Abs. 1, Art. XI Abs. 3, 6 NSchG (`NSchG/Begriffe.lean`, `NSchG/Monat.lean`,
`NSchG/Sonderruhegeld.lean`).

## Nicht modelliert

* Der Bescheid des Krankenversicherungsträgers über die erschwerenden Arbeitsbedingungen (Art. VII Abs. 5, Art. XII).
* Die Höhe des Sonderruhegeldes (Invaliditätspension nach ASVG), der Stichtag und die Frage, ob die Monate „Beitragsmonate“
  im Sinn der §§ 225, 226 ASVG sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. VII, X, XI NSchG | `fall_nachtschwerarbeit`, `fall_monate`, `fall_sonderruhegeld`

namespace AustrianLawLean.Faelle.Nachtschwerarbeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NSchG.Begriffe
open AustrianLawLean.NSchG.Monat
open AustrianLawLean.NSchG.Sonderruhegeld

/-- Die Schicht der Lagerarbeiterin: Beginn 22 Uhr, Dauer acht Stunden. -/
def nachtarbeitSchicht : Wertung := nachtarbeit (22 * 60) 480 .nein

/-- Die Belastungen: Z 3 (Kühlraum) aus Temperatur und überwiegendem Aufenthalt, alle anderen offen. -/
def belastungen : Belastungen :=
  { z3Kuehlraum := kuehlraumZ3 true (kuehlraumTemperaturZ3 (-240)) false }

/-- **Satz (Nachtschwerarbeit, alle Ausgänge):** Die Schicht ist Nachtschwerarbeit; bei einer Schicht unter sechs Stunden steht
    Nein fest (auch mit der Kühlraum-Belastung); ohne eine entschiedene Belastung wäre das Ergebnis offen. -/
theorem fall_nachtschwerarbeit :
    nachtschwerarbeit nachtarbeitSchicht belastungen = .ja ∧
    nachtschwerarbeit (nachtarbeit (22 * 60) 300 .nein) belastungen = .nein ∧
    nachtschwerarbeit nachtarbeitSchicht {} = .offen := by
  decide +kernel

/-- **Satz (Nachtschwerarbeitsmonate):** In der Folge Jänner 9, Februar 4, März 8, April 5 Tage: Jänner ja (sechs und mehr
    Tage), Februar ja (4 und 9 sind 13), März ja (8, mindestens sechs), April ja (5 und 8 sind 13); mit 5 Tagen im März wäre
    der April nein (5 und 5 sind 10, mit Februar 14). -/
theorem fall_monate :
    nachtschwerarbeitsmonat true false false ⟨9, 0, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨4, 9, 0, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨8, 4, 9, 0, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 8, 4, 9, 0, 0⟩ = true ∧
    nachtschwerarbeitsmonat true false false ⟨5, 5, 4, 9, 0, 0⟩ = false := by
  decide

/-- **Satz (Beitrag im April nach dem Wortlaut-Satz):** Aus den Tagen folgt, dass der April ein Nachtschwerarbeitsmonat ist;
    2 vH von 3.200 Euro sind 64 Euro (6.400 Cent, 640.000 Hundertstelcent), ohne Sonderzahlung. -/
theorem fall_beitrag :
    beitragMonat (nachtschwerarbeitsmonat true false false ⟨5, 8, 4, 9, 0, 0⟩) satzGesetz 320000 0 = some 640000 ∧
    beitragHundertstelCent satzGesetz 320000 0 / 100 = 6400 := by
  decide

/-- **Satz (Sonderruhegeld):** Mit 52 Jahren Anspruch dem Grunde nach, mit 51 nicht. -/
theorem fall_sonderruhegeld :
    anspruch { geschlecht := .frau, alterJahre := 52, beitragsmonate360 := 200, beitragsmonateGesamt := 200,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = true ∧
    anspruch { geschlecht := .frau, alterJahre := 51, beitragsmonate360 := 200, beitragsmonateGesamt := 200,
               erwerbstaetig := false, einkommenCent := 0, grenzeCent := 55110 } = false := by
  decide

end AustrianLawLean.Faelle.Nachtschwerarbeit
