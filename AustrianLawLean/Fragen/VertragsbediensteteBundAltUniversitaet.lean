import AustrianLawLean.VBG.Schulevaluation
import AustrianLawLean.VBG.VertragsassistentenEntgelt
import AustrianLawLean.VBG.Vertragsdozenten
import AustrianLawLean.VBG.Vertragsprofessoren

/-!
# Fragen: Vertragsbedienstete an Universitäten (alte Verträge) und in der Schulevaluation

Beispielfragen an die Module `VBG.Vertragsassistenten`, `VBG.VertragsassistentenEntgelt`, `VBG.Vertragsdozenten`, `VBG.Vertragsprofessoren`
und `VBG.Schulevaluation`. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundAltUniversitaet

open AustrianLawLean.Grundlagen.Wertung

/-! ## Vertragsassistenz und Vertragsdozentur nach dem Vertragsbedienstetengesetz -/

open AustrianLawLean.VBG.Vertragsassistenten in
/-- **Frage:** Kann mich eine österreichische Universität heute noch als Vertragsassistenten des Bundes nach dem Vertragsbedienstetengesetz
aufnehmen?
**Antwort:** Nein. Solche Aufnahmen mit Wirksamkeit nach dem 30. September 2001 sind unzulässig. -/
theorem frage_vbgalt_neue_assistenz : aufnahmeZulaessig { aufnahmeMuster with wirksamkeit := ⟨2027, 1, 1⟩ } = .nein := by
  decide

open AustrianLawLean.VBG.Vertragsdozenten in
/-- **Frage:** Ich bin noch Vertragsassistent nach dem Vertragsbedienstetengesetz in Österreich und habe eine Lehrbefugnis als Dozent erworben, die
zu meiner Arbeit passt. Werde ich Vertragsdozent?
**Antwort:** Ja, auf Ihr Ansuchen mit Beginn des nächsten Semesters. Bei einer Verleihung am 10. Mai ist das der 1. Oktober. -/
theorem frage_vbgalt_dozentur :
    (ueberstellung lageMuster).map (·.beginn) = some ⟨2027, 10, 1⟩ ∧ ueberstellung { lageMuster with ansuchen := false } = none := by
  decide +kernel

open AustrianLawLean.VBG.Vertragsdozenten in
/-- **Frage:** Was ist das Monatsentgelt eines vollbeschäftigten Vertragsdozenten in Österreich 2027 in der ersten Entlohnungsstufe?
**Antwort:** 3 758,40 Euro. Dazu kommen noch Zulagen. -/
theorem frage_vbgalt_dozent_entgelt : monatsentgelt ⟨2027, 1, 1⟩ 1 true = some 375840 := by
  decide +kernel

open AustrianLawLean.VBG.VertragsassistentenEntgelt in
/-- **Frage:** Sind als vollbeschäftigter Vertragsassistent nach dem Vertragsbedienstetengesetz in Österreich meine Überstunden mit der
Forschungszulage abgegolten?
**Antwort:** Ja, zeitliche und mengenmäßige Mehrleistungen sind abgegolten. Nicht abgegolten sind ärztliche, zahnärztliche und tierärztliche
Journal- und Bereitschaftsdienste. -/
theorem frage_vbgalt_ueberstunden :
    abgegolten true .zeitlich = .ja ∧ abgegolten true .mengenmaessig = .ja ∧ abgegolten true .journalOderBereitschaft = .nein := by
  decide

/-! ## Vertragsprofessur -/

open AustrianLawLean.VBG.Vertragsprofessoren in
/-- **Frage:** Meine befristete Vertragsprofessur nach Abschnitt IV des Vertragsbedienstetengesetzes in Österreich läuft nach fünf Jahren aus.
Bekomme ich eine Abfertigung?
**Antwort:** Der Zeitablauf schadet nach fünf Jahren ununterbrochener Tätigkeit nicht; die übrigen Voraussetzungen des § 84
müssen aber erfüllt sein. Keine Abfertigung gibt es, wenn Sie nebenbei mindestens
halbtags bei einer Gebietskörperschaft oder Universität angestellt sind. -/
theorem frage_vbgalt_professur_abfertigung :
    abfertigungZeitablauf professurMuster = .zeitablaufUnschaedlich ∧
    abfertigungZeitablauf { professurMuster with zweitesDienstverhaeltnisHalb := true } = .keine := by
  decide

/-! ## Schulevaluation -/

open AustrianLawLean.VBG.Schulevaluation in
/-- **Frage:** Wie viel Lehr- oder Schulleitungspraxis brauche ich in Österreich, um als Vertragsbediensteter in der Schulevaluation zu arbeiten?
**Antwort:** Mindestens zehn Jahre erfolgreiche Praxis. Zeiten im Schulqualitätsmanagement zählen mit. Daneben gelten weitere Voraussetzungen,
etwa die Ausbildung. -/
theorem frage_vbgalt_schulevaluation :
    voraussetzungen personMuster = .ja ∧ voraussetzungen { personMuster with praxisMonate := 119 } = .nein := by
  decide

end AustrianLawLean.Fragen.VertragsbediensteteBundAltUniversitaet
