import AustrianLawLean.VBG.StaffScientists

/-!
# Fragen: Vertragsbedienstete an Universitäten (Assistenz, Professur, Staff Scientists)

Beispielfragen an die Module `VBG.Universitaetslehrer`, `VBG.Universitaetsprofessoren`, `VBG.AssistentenEntgelt` und `VBG.StaffScientists`
sowie `UG.Personalueberleitung`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteUniversitaet

/-! ## Für wen das gilt -/

open AustrianLawLean.UG.Personalueberleitung AustrianLawLean.Grundlagen.Wertung in
/-- **Frage:** Ich war Ende 2003 in Österreich Vertragsbediensteter des Bundes an einer Universität und bin heute dort angestellt. Gilt das
Vertragsbedienstetengesetz für mich noch?
**Antwort:** Ja, als Inhalt Ihres Arbeitsvertrags, soweit eine Regel auch in einem Einzelvertrag stehen kann. Das setzt voraus, dass Sie dem
Gesetz Ende 2003 unterlagen. Anders ist es, wenn Sie in den Kollektivvertrag übergetreten sind. -/
theorem frage_vbguni_vertragsinhalt :
    vbgAlsVertragsinhalt ⟨true, true⟩ .ja = .ja ∧ vbgAlsVertragsinhalt ⟨false, true⟩ .ja = .offen := by
  decide

/-! ## Assistenz -/

open AustrianLawLean.VBG.AssistentenEntgelt in
/-- **Frage:** Mein befristeter Vertrag als Universitätsassistent nach dem Vertragsbedienstetengesetz läuft nach vier Jahren in Österreich aus.
Bekomme ich eine Abfertigung?
**Antwort:** Ja, 40 Prozent eines Jahresbruttoentgelts, wenn Sie vier Jahre ununterbrochen in dieser Funktion tätig waren. Keine gibt es, wenn Sie
unmittelbar vom Bund oder einer Universität übernommen werden oder nebenbei mindestens halbtags bei einer Gebietskörperschaft arbeiten. Bei
einem Vertretungsvertrag ist die Höhe offen. -/
theorem frage_vbguni_assistent_abfertigung :
    abfertigungZeitablauf assistentEndeMuster = .prozent 40 ∧
    abfertigungZeitablauf { assistentEndeMuster with unmittelbarUebernommen := true } = .keine ∧
    abfertigungZeitablauf { assistentEndeMuster with zweitesDienstverhaeltnisHalb := true } = .keine ∧
    abfertigungZeitablauf { assistentEndeMuster with vertretung := true } = .offen := by
  decide

open AustrianLawLean.VBG.AssistentenEntgelt in
/-- **Frage:** Was verdient ein vollbeschäftigter Universitätsassistent nach dem Vertragsbedienstetengesetz in Österreich 2027, ohne ärztliche
Verwendung?
**Antwort:** 68 807,50 Euro brutto im Jahr. Wer im Durchschnitt vier Semesterstunden selbst unterrichtet, bekommt 82 256,60 Euro. -/
theorem frage_vbguni_assistent_entgelt :
    jahresentgelt ⟨2027, 1, 1⟩ .uebrige false false 0 = some 6880750 ∧
    jahresentgelt ⟨2027, 1, 1⟩ .uebrige false false 400 = some 8225660 := by
  decide

/-! ## Professur -/

open AustrianLawLean.VBG.Universitaetsprofessoren in
/-- **Frage:** Wie viel Urlaub habe ich als Vertragsprofessor an einer österreichischen Universität nach dem Vertragsbedienstetengesetz?
**Antwort:** 240 Stunden im Jahr, das sind 30 Tage zu acht Stunden, unabhängig vom Alter. Stunden dürfen Sie nur tageweise verbrauchen. -/
theorem frage_vbguni_urlaub :
    urlaubStunden = 240 ∧ urlaubStunden / 8 = 30 ∧ verbrauchTageweise 8 = true ∧ verbrauchTageweise 4 = false := by
  decide

open AustrianLawLean.VBG.Universitaetsprofessoren in
/-- **Frage:** Meine befristete Vertragsprofessur in Österreich nach dem Vertragsbedienstetengesetz fällt in eine Karenz. Verlängert sie sich?
**Antwort:** Ja, um die Zeiten des Beschäftigungsverbots und der Karenz, zusammen höchstens um drei Jahre. Nicht, wenn Sie als Ersatzkraft für
eine beurlaubte oder freigestellte Professur aufgenommen wurden. -/
theorem frage_vbguni_karenz :
    verlaengerungMonate 4 12 false = 16 ∧ verlaengerungMonate 12 30 false = 36 ∧ verlaengerungMonate 4 12 true = 0 := by
  decide

/-! ## Staff Scientists -/

open AustrianLawLean.VBG.StaffScientists in
/-- **Frage:** Wann rücke ich als Staff Scientist an einer österreichischen Universität nach dem Vertragsbedienstetengesetz vor?
**Antwort:** Nach sieben Jahren in die zweite Stufe, danach alle vier Jahre bis Stufe 11. Wer neu in diese Gruppe überstellt wird, bleibt nur
ein Jahr in der ersten Stufe. -/
theorem frage_vbguni_vorrueckung :
    stufe 83 0 false = 1 ∧ stufe 84 0 false = 2 ∧ stufe 132 0 false = 3 ∧ stufe 12 0 true = 2 := by
  decide

end AustrianLawLean.Fragen.VertragsbediensteteUniversitaet
