import AustrianLawLean.FamZeitbG.Anspruch
import AustrianLawLean.FamZeitbG.Hoehe

/-!
# Fragen: Familienzeitbonus

Beispielfragen an die Module `FamZeitbG/Anspruch.lean` und `FamZeitbG/Hoehe.lean`. Die Antworten gelten im
Modell (siehe Dateikopf der Module, besonders die Zählung der Tage). Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.Familienzeitbonus

/-! ## Familienzeitbonus („Papamonat“) -/

open FamZeitbG.Anspruch in
/-- **Frage:** Ich möchte den Familienzeitbonus erst drei Monate nach der Geburt nehmen, ab dem 92. Tag nach dem
    Tag der Geburt, für 28 Tage. Geht das? **Antwort:** Nein. Nach § 3 Abs 2 FamZeitbG gebührt der Bonus nur für
    28 bis 31 aufeinanderfolgende Kalendertage innerhalb von 91 Tagen ab dem Tag der Geburt; gleich ab der Geburt
    ginge es auch mit 31 Tagen. -/
theorem frage_drei_monate_spaeter : imRahmen 92 28 = false ∧ imRahmen 0 31 = true := by decide

open FamZeitbG.Anspruch in
/-- **Frage:** Ich habe den Antrag am Tag 121 nach der Geburt zur Post gebracht, er ist zwei Tage später beim
    Krankenversicherungsträger eingelangt. Ist er noch rechtzeitig? **Antwort:** Nein. Die Frist von 121 Tagen ist
    nach dem OGH (RS0132835) eine materiell-rechtliche Frist; es zählt das Einlangen, nicht die Aufgabe zur Post.
    Der Antrag ist nach beiden denkbaren Zählungen der Frist verspätet. -/
theorem frage_antrag_per_post :
    Antrag.rechtzeitig ⟨121, 123⟩ = false ∧ antragRechtzeitigMitGeburtstag 123 = false := by decide

open FamZeitbG.Anspruch in
/-- **Frage:** Unser Kind ist am 1. März 2027 geboren. Der Antrag auf den Familienzeitbonus langt am 30. Juni 2027
    beim Krankenversicherungsträger ein. Ist das rechtzeitig? **Antwort:** Ja, im Modell. Der 30. Juni ist der
    121. Tag nach dem Tag der Geburt. Nach § 902 Abs 1 ABGB zählt bei einer gesetzlichen Frist der Tag nicht mit,
    in den das Ereignis fällt, hier die Geburt; die Materialien zur ursprünglichen Frist von 91 Tagen sagen
    ebenso, der Antrag müsse „am 91. Tag nach der Geburt“ einlangen (wiedergegeben in OGH 10 ObS 125/19h). Eine
    Entscheidung über genau diesen Tag ist nicht bekannt; wer den Tag der Geburt als ersten der 121 Tage zählt,
    kommt auf den 29. Juni als letzten Tag. -/
theorem frage_antrag_am_tag_121 :
    antragRechtzeitig 121 = true ∧ antragRechtzeitigMitGeburtstag 121 = false := by decide

open FamZeitbG.Anspruch in
/-- **Frage:** Meine Partnerin und unser gesundes Baby bleiben nach der Geburt drei Tage im Krankenhaus; ich bin in
    Familienzeit und jeden Tag drei Stunden bei ihnen. Bekomme ich den Bonus auch für diese drei Tage?
    **Antwort:** Offen. Ist der Krankenhausaufenthalt meiner Partnerin medizinisch indiziert, ja: Bei
    durchschnittlich mindestens zwei Stunden Pflege und Betreuung täglich im Beisein des Kindes wird der gemeinsame
    Haushalt angenommen (§ 2 Abs 3b FamZeitbG, Geburten nach dem 31. Oktober 2023; dass das auch gilt, wenn das Kind
    mit aufgenommen ist, ist eine Lesart des Modells). Ist er es nicht, nein: Dann fehlt nach dem OGH (RS0132377,
    vor Abs 3b ergangen; das Modell wendet ihn nur bei verneinter Indikation an) an diesen Tagen der gemeinsame
    Haushalt. Für die übrigen 28 von 31 Tagen gebührt der Bonus dann anteilig, wenn der Aufenthalt bei der
    Antragstellung nicht geplant war, sondern sich nachträglich ergab (RS0133955 mit Beisatz T3; OGH 10 ObS 60/25h:
    Entlassung nach einem Kaiserschnitt einen Tag später als geplant), sonst gar nicht. Ob ein Aufenthalt nach
    einer Geburt medizinisch indiziert und ob er geplant war, entscheidet das Modell nicht. -/
theorem frage_krankenhaus_nach_geburt :
    let tage := List.replicate 3 (Tageslage.mutterUndKindImKrankenhaus ⟨3, .nein, 540, 0⟩) ++
      List.replicate 28 .gemeinsamerHaushalt
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .ja, 540, 0⟩) = .ja ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .nein, 540, 0⟩) = .nein ∧
    Tageslage.haushalt (.mutterUndKindImKrankenhaus ⟨3, .offen, 540, 0⟩) = .offen ∧
    pruefen { beispiel tage with ungeplant := .ja } = .anteilig 28 ∧
    pruefen { beispiel tage with ungeplant := .nein } = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen (beispiel tage) = .anteiligOderKeiner 28 := by decide

open FamZeitbG.Anspruch in
/-- **Frage:** In den 182 Tagen vor dem Beginn des Bonus hatte ich zwischen zwei Dienstverhältnissen 14 Tage keine
    versicherungspflichtige Arbeit und kein Arbeitslosengeld. Schadet das? **Antwort:** Nein. Unterbrechungen von
    insgesamt nicht mehr als 14 Tagen schaden nicht (§ 2 Abs 1 Z 5 FamZeitbG); mit 15 Tagen wäre die Voraussetzung
    nicht mehr erfüllt. Anders, wenn die Lücke am Anfang der 182 Tage liegt: Dann ist sie nach dem OGH keine
    „Unterbrechung“ (RS0129363, zum KBGG, im RIS auch zu dieser Bestimmung verschlagwortet; hier als Anwendung),
    die 14 Tage Toleranz gelten nicht, und die Voraussetzung ist nicht erfüllt. -/
theorem frage_luecke_14_tage :
    Vorbeschaeftigung.erfuellt ⟨14, false, .keine⟩ = .ja ∧
    Vorbeschaeftigung.erfuellt ⟨15, false, .keine⟩ = .nein ∧
    Vorbeschaeftigung.erfuellt ⟨14, true, .keine⟩ = .nein := by decide

open FamZeitbG.Hoehe in
/-- **Frage:** Bekomme ich für 31 Tage Familienzeit im Jahr 2027 mehr als 1 700 Euro? **Antwort:** Ja, 1 700,97 Euro
    (31 mal 54,87 Euro), wenn keine vergleichbare Leistung abzuziehen ist. Die jährliche Anpassung ist für 2026 bis
    2028 ausgesetzt (§ 12 Abs 10 FamZeitbG); 2025 galt derselbe Tagesbetrag. -/
theorem frage_betrag_2027 :
    gesamtCent true (List.replicate 31 2027) = some 170097 ∧ 170000 < 170097 := by decide

open FamZeitbG.Anspruch in
/-- **Frage:** Unser Kind ist am 22. Juli 2024 geboren. Ich hatte vom 1. bis 31. August 2024 Familienzeit, war
    danach beim selben Dienstgeber geringfügig beschäftigt, in Bildungs- und dann in Väterkarenz und habe erst am
    21. September 2025 wieder kranken- und pensionsversicherungspflichtig gearbeitet. Schadet das? **Antwort:** Nein, nach OGH 10 ObS 88/26b
    (20. 10. 2026), sofern die übrigen Voraussetzungen erfüllt sind. Geprüft ist hier nur die Familienzeit. -/
theorem frage_spaete_rueckkehr :
    Familienzeit.pruefen ⟨10, 40, false, .offen, .geringfuegigUndKarenzen⟩ 10 31 = .ja :=
  spaetere_wiederaufnahme_10ObS88_26b

open FamZeitbG.Anspruch in
/-- **Frage:** Ich nehme 31 Tage Familienzeitbonus, habe mit dem Dienstgeber aber drei Wochen länger Familienzeit
    vereinbart. Verliere ich den Bonus? **Antwort:** Offen. Wenige Tage mehr schaden nicht, ob drei Wochen schaden, ist
    noch nicht entschieden. Nach dem Obersten Gerichtshof kann in den Tagen ohne Bonus außerdem eine Lücke in der
    Kranken- und Pensionsversicherung entstehen. Am sichersten passen Sie die Familienzeit mit dem Dienstgeber an den
    Bezugszeitraum an oder klären die Versicherung vorher mit Ihrer Krankenkasse. -/
theorem frage_drei_wochen_ueberhang :
    Familienzeit.pruefen ⟨0, 51, false, .nein, .rueckkehr⟩ 0 31 = .offen ∧
    Familienzeit.pruefen ⟨0, 51, false, .offen, .rueckkehr⟩ 0 31 = .offen := by decide

end AustrianLawLean.Fragen.Familienzeitbonus
