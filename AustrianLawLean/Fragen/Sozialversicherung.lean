import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.APG.Pension
import AustrianLawLean.APG.Pensionskonto
import AustrianLawLean.AlVG.Arbeitslosengeld
import AustrianLawLean.BPGG.Pflegegeld

/-!
# Fragen: Sozialversicherung, Pension und Pflege

Beispielfragen an die Module von AP 17. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialversicherung

/-! ## Versicherung bei kleinem Einkommen -/

open ASVG.Pflichtversicherung in
/-- **Frage:** Ich arbeite bei einem Dienstgeber und verdiene 500 Euro brutto im Monat (2026). Bin ich
    dadurch kranken- und pensionsversichert?
    **Antwort:** Nein. 500 Euro liegen unter der Geringfügigkeitsgrenze (im Modell 551,10 Euro für 2026,
    Annahme: nicht aufgewertet; auch aufgewertet wären es nur 591,33 Euro); damit sind Sie nur unfallversichert
    (§ 5 Abs 1 Z 2, § 7 Z 3 lit a ASVG). Zusammen mit einer zweiten Beschäftigung zählt das Entgelt aber
    zusammen: Mit 300 Euro bei einem zweiten Dienstgeber (800 Euro insgesamt) wären Sie vollversichert.
    Sie können sich in der Kranken- und Pensionsversicherung selbst versichern (§ 19a Abs 1 ASVG), wenn
    Sie sonst weder in der Kranken- noch in der Pensionsversicherung pflichtversichert sind, Ihren
    Wohnsitz im Inland haben und keinen bescheidmäßig zuerkannten Anspruch auf eine laufende Leistung aus
    einer eigenen gesetzlichen Pensionsversicherung haben; der Antrag ist Voraussetzung. -/
theorem frage_500_euro :
    500_00 ≤ grenze2026 ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 500_00 } 0 = .nurUnfallversichert ∧
    versicherung grenze2026 { art := .dienstnehmer, entgelt := 500_00 } 300_00 = .vollversichert ∧
    selbstversicherungGeringfuegig true true false false = true := by
  decide

/-! ## Pension -/

open APG.Pension in
/-- **Frage:** Ich bin eine Frau, im März 1965 geboren, und habe die Mindestversicherungszeit. Kann ich
    im September 2026 die Regelpension beanspruchen, mein gleichaltriger Bruder aber erst im März 2030?
    **Antwort:** Ja. Für Frauen, die im ersten Halbjahr 1965 geboren sind, beträgt das Anfallsalter 61,5
    Jahre (§ 16 Abs 6 APG), für den Bruder 65 Jahre. Im Modell zum Monatsersten, wenn Sie am Monatsersten
    geboren sind; wer später im Monat geboren ist, erreicht das Alter später. Im zweiten Halbjahr 1965
    Geborene haben 62 Jahre. -/
theorem frage_pension_geboren_1965 :
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 9) = true ∧
    anspruch .regel .weiblich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2026 8) = false ∧
    anspruch .regel .maennlich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2030 3) = true ∧
    anspruch .regel .maennlich ⟨1965, 3⟩ 55110 ⟨200, 150, 0⟩ {} (datum 2030 2) = false ∧
    regelalter .weiblich ⟨1965, 10⟩ = 62 * 12 := by
  decide

open APG.Pension APG.Pensionskonto in
/-- **Frage:** Ich bin ein Mann, im März 1965 geboren, habe 45 Jahre (540 Versicherungsmonate)
    gearbeitet und arbeite nicht mehr. Kann ich mit 63 in Korridorpension gehen, und was kostet mich
    das an Pension?
    **Antwort:** Schon früher: Für im ersten Quartal 1965 Geborene gilt nach der Übergangsregel des
    § 38 Abs 2 APG ein Korridorpensionsalter von 62 Jahren und 10 Monaten (Jänner 2028) und es genügen
    490 Versicherungsmonate (statt 63 Jahre und 504 Monate ab Geburt am 1. April 1965; Stichtag nach dem
    31. Dezember 2025 vorausgesetzt, ohne Altersteilzeit oder BUAG-Überbrückungsgeld, § 38 Abs 3 und 4).
    Ohne Erwerbstätigkeit (§ 4 Abs 2 Z 2 APG) geht das. Das sind 26 Monate vor dem Regelpensionsalter von
    65 Jahren, also 26 mal 0,425 Prozent gleich 11,05 Prozent Abschlag (§ 5 Abs 2 APG): von 1 000 Euro
    bleiben 889,50 Euro. Wären Sie im April 1965 geboren, müssten Sie bis April 2028 (63 Jahre) warten. -/
theorem frage_korridorpension :
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 0⟩ {} (datum 2028 1) = true ∧
    anspruch .korridor .maennlich ⟨1965, 3⟩ 55110 ⟨540, 540, 0⟩ {} (datum 2027 12) = false ∧
    anspruch .korridor .maennlich ⟨1965, 4⟩ 55110 ⟨540, 540, 0⟩ {} (datum 2028 3) = false ∧
    monateVorRegel .maennlich ⟨1965, 3⟩ (datum 2028 1) = 26 ∧
    mitAbschlag .korridor 26 100000 = 88950 := by
  decide

/-! ## Arbeitslosengeld -/

open AlVG.Arbeitslosengeld in
/-- **Frage:** Ich habe drei Jahre (156 Wochen) durchgehend gearbeitet, bin 30 Jahre alt und werde
    arbeitslos. Bekomme ich 30 Wochen Arbeitslosengeld, und hätten es bei nur 155 Wochen nur 20 Wochen
    sein können?
    **Antwort:** Ja. Mit 156 Wochen arbeitslosenversicherungspflichtiger Beschäftigung vor der
    Geltendmachung sind es 30 Wochen, mit 155 Wochen 20 Wochen (§ 18 Abs 1 AlVG). Die Anwartschaft
    (52 Wochen in 24 Monaten) ist in beiden Fällen erfüllt (§ 14 Abs 1 AlVG). -/
theorem frage_arbeitslosengeld_drei_jahre :
    bezugsdauer { wochenGesamt := 156, wochen10Jahre := 156, wochen15Jahre := 156, alter := 30 } = 30 ∧
    bezugsdauer { wochenGesamt := 155, wochen10Jahre := 155, wochen15Jahre := 155, alter := 30 } = 20 ∧
    anwartschaft true 30 ⟨104, 52⟩ = true := by
  decide

/-! ## Pflegegeld -/

open BPGG.Pflegegeld in
/-- **Frage:** Meine Mutter braucht im Durchschnitt 100 Stunden Pflege im Monat, voraussichtlich länger
    als sechs Monate. Hat sie Anspruch auf Pflegegeld der Stufe 2, das 2026 380,30 Euro im Monat
    beträgt?
    **Antwort:** Ja. Mehr als 95, aber nicht mehr als 120 Stunden monatlich ergeben die Stufe 2
    (§ 4 Abs 2 BPGG); der Betrag 2026 steht in der Verordnung BGBl. II Nr. 263/2025. Die Stundenzahl
    ist in der Praxis das Ergebnis der Begutachtung. -/
theorem frage_pflegestufe_100_stunden :
    stufe { minutenMonat := stunden 100 } = .s2 ∧ betrag2026 .s2 = 38030 := by
  decide

end AustrianLawLean.Fragen.Sozialversicherung
