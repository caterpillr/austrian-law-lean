import AustrianLawLean.WWFSG.Beguenstigte
import AustrianLawLean.WWFSG.Eigenmittelersatz
import AustrianLawLean.WWFSG.Finanzierungsbeitrag

/-!
# Fall: Die geförderte Wiener Mietwohnung von Einzug bis Auszug (fiktiv)

## Sachverhalt

Ein Paar mit einem Kind (drei Personen) bewirbt sich im Jahr 2014 um eine geförderte Mietwohnung in Wien. Das Haushaltseinkommen
beträgt 58 000 Euro im Jahr, die Eltern wollen die Wohnung zur Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig
verwenden. Die Wohnung hat 80 m². Die Fertigstellungsanzeige für das Haus wurde am 15. März 2014 erstattet, die Familie bezieht die
Wohnung am 10. Mai 2014. Sie zahlt dem Vermieter, einem nicht gemeinnützigen Bauträger (das Wohnungsgemeinnützigkeitsgesetz ist nicht anzuwenden), 20 000 Euro
Finanzierungsbeitrag; weil ihr die Aufbringung nur zum Teil
zumutbar ist, bekommt sie ein Eigenmittelersatzdarlehen, das am 1. September 2014 gewährt wird. Am 30. Juni 2026 zieht die Familie
aus (Räumung); das Darlehen haftet dann noch mit 4 000 Euro aus.

War die Familie begünstigt? Was darf die Laufzeit des Darlehens höchstens sein? Was bekommt sie beim Auszug zurück, und bis wann?
Und wie wäre es mit einer Wohnung mit 100 m² gewesen?

## Was der Fall zeigt

* **Begünstigt nach den Grundbeträgen (`fall_beguenstigt`):** Bei drei Personen sind es 43 000 Euro, bei einer Mietwohnung 140 vH
  davon, 60 200 Euro; 58 000 Euro liegen darunter. Annahme: Die Grundbeträge ohne Aufwertung nach dem Verbraucherpreisindex gelten
  (die geltende Grenze ist höher), und die Absicht nach § 11 Abs 1 Z 1 ist entschieden (`ja`).
* **Wohnung im angemessenen Ausmaß (`fall_flaeche`):** 80 m² liegen unter den 85 m² für drei Personen (§ 17 Abs 3): Die
  Berechnungsgrundlage sind alle Eigenmittel. Bei 100 m² wären es nur 85/100 der Eigenmittel, bei 20 000 Euro also 17 000 Euro
  (§ 17 Abs 4).
* **Laufzeit (`fall_laufzeit`):** Das Laufzeitende darf höchstens der 15. März 2039 sein, 25 Jahre nach der Fertigstellungsanzeige
  (die Grenze von 25 Jahren ab Gewährung, 1. September 2039, liegt später). Überprüfung nach fünf und nach 15 Jahren: 1. September
  2019 und 1. September 2029.
* **Auszug nach zwölf vollen Jahren (`fall_auszug`):** Die Verminderung läuft ab der Benützungsbewilligung (hier gleichgesetzt mit der
  Fertigstellungsanzeige), nicht erst ab dem Bezug; am 30. Juni 2026 sind es zwölf volle Jahre. Die Rückzahlung beträgt 17 600
  Euro; davon gehen 4 000 Euro an das Land Wien (Abtretung in Höhe der Aushaftung), 13 600 Euro an die Familie. Spätestens am 25.
  August 2026 ist auszuzahlen (Lesart: 56 Tage ab Räumung). Der Vermieter kann vom nachfolgenden Mieter 17 600 Euro begehren (§ 69 Abs 3).

## Verwendete Normen

§ 11 Abs 1 bis 3, § 17 Abs 3 und 4 und Abs 5 Satz 2, § 18 Abs 1, 3 und 4, § 69 Abs 1 bis 3 und 5 Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz.

## Nicht modelliert

Ob die Bauträgerin gemeinnützig ist (§ 69 Abs 5; im Fall angenommen: nein, `wgg := false`), die Aufwertung der Einkommensgrenzen, der Begriff des Einkommens, die Wertung der Absicht, die Höhe des Eigenmittelersatzdarlehens
und der Rückzahlungsraten (§ 19a), die Gleichsetzung von Benützungsbewilligung und Fertigstellungsanzeige, der Anspruch gegen
den nachfolgenden Mieter im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.GefoerderteMietwohnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.WWFSG

/-- Antrag der Familie: drei Personen, Haushaltseinkommen 58 000 Euro, Mietwohnung, Absicht entschieden, nicht zugewiesen. -/
def antrag : Beguenstigte.Antrag :=
  { haushalt := 3, einkommen := 5800000, wohnform := .mietwohnung, absicht := .ja, zuweisung := none }

/-- Die Familie ist nach den Grundbeträgen begünstigt, die Grenze liegt bei 60 200 Euro. -/
theorem fall_beguenstigt :
    Beguenstigte.hoechstzulaessig none 3 .mietwohnung = some 6020000 ∧
    Beguenstigte.pruefen none antrag = .beguenstigt := by decide

/-- Bei 80 m² (unter den angemessenen 85 m²) sind es alle Eigenmittel, bei 100 m² 17 000 Euro. -/
theorem fall_flaeche :
    Eigenmittelersatz.angemesseneFlaeche 3 false = 85 ∧
    Eigenmittelersatz.berechnungsgrundlage 2000000 85 80 = 2000000 ∧
    Eigenmittelersatz.berechnungsgrundlage 2000000 85 100 = 1700000 := by decide

/-- Die Fertigstellungsanzeige am 15. März 2014 und die Gewährung am 1. September 2014 geben als spätestes Laufzeitende den
    15. März 2039; ein Tag später ist nicht mehr zulässig. Die Überprüfungen sind am 1. September 2019 und 2029. -/
theorem fall_laufzeit :
    Eigenmittelersatz.laufzeitEndeZulaessig ⟨2014, 9, 1⟩ ⟨2014, 3, 15⟩ ⟨2039, 3, 15⟩ = true ∧
    Eigenmittelersatz.laufzeitEndeZulaessig ⟨2014, 9, 1⟩ ⟨2014, 3, 15⟩ ⟨2039, 3, 16⟩ = false ∧
    Eigenmittelersatz.pruefzeitpunkte ⟨2014, 9, 1⟩ = (⟨2019, 9, 1⟩, ⟨2029, 9, 1⟩) := by decide

/-- Beim Auszug am 30. Juni 2026: Beginn der Verminderung der 15. März 2014 (vor dem Bezug am 10. Mai 2014), zwölf volle Jahre,
    Rückzahlung 17 600 Euro, davon 4 000 Euro ans Land und 13 600 Euro an die Familie; Auszahlung spätestens am 25. August 2026. -/
theorem fall_auszug :
    Finanzierungsbeitrag.abrechnungsbeginn ⟨2014, 3, 15⟩ (some ⟨2014, 5, 10⟩) = ⟨2014, 3, 15⟩ ∧
    Finanzierungsbeitrag.volleJahre ⟨2014, 3, 15⟩ ⟨2026, 6, 30⟩ = 12 ∧
    Finanzierungsbeitrag.anspruch false 2000000 12 = .betrag 1760000 ∧
    Finanzierungsbeitrag.aufteilen 1760000 400000 = ⟨400000, 1360000, 0⟩ ∧
    Finanzierungsbeitrag.auszahlungsfrist ⟨2026, 6, 30⟩ = ⟨2026, 8, 25⟩ ∧
    Finanzierungsbeitrag.nachmieterBetrag 2000000 12 = 1760000 := by decide +kernel

end AustrianLawLean.Faelle.GefoerderteMietwohnung
