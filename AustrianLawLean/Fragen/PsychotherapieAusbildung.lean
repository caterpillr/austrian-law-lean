import AustrianLawLean.PsychThG.Eintragung
import AustrianLawLean.PsychThG.Ausbildung
import AustrianLawLean.PsychThG.AusbildungUebergang

/-!
# Fragen: Ausbildung zur Psychotherapie und Eintragung in die Berufsliste

Beispielfragen an die Module `PsychThG.Eintragung`, `PsychThG.Ausbildung` und `PsychThG.AusbildungUebergang` (PThG 2024). Die
Antworten gelten im Modell und unter den je Frage genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PsychotherapieAusbildung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.PsychThG.AusbildungUebergang in
/-- **Frage:** Sie haben das alte Propädeutikum 2024 begonnen. Können Sie es am 1. Oktober 2030 noch nach altem Recht abschließen?
**Antwort:** Nein. Der Abschluss nach altem Recht geht nur bis längstens 30. September 2030. -/
theorem frage_propaedeutikum_oktober_2030 :
    propaedeutikumAbschliessbar ⟨some ⟨2024, 3, 1⟩, none, none, none⟩ ⟨2030, 10, 1⟩ = some false := by decide

open AustrianLawLean.PsychThG.AusbildungUebergang in
/-- **Frage:** Sie haben das Propädeutikum 2024 abgeschlossen und beginnen das alte Fachspezifikum erst 2025. Dürfen Sie die Ausbildung nach altem Recht abschließen?
**Antwort:** Offen. Das Übergangsrecht nennt nur, wer das Fachspezifikum vor 2025 begonnen hat oder das Propädeutikum erst nach dem Inkrafttreten abschließt. Ihr Fall ist dort nicht geregelt. -/
theorem frage_propaedeutikum_vor_2025 :
    fachspezifikumBis ⟨none, some ⟨2024, 6, 1⟩, some ⟨2025, 9, 1⟩, none⟩ = .nichtGeregelt := by decide

open AustrianLawLean.PsychThG.AusbildungUebergang in
/-- **Frage:** Sie möchten im November 2030 neu in ein altes Fachspezifikum aufgenommen werden. Geht das noch?
**Antwort:** Nein. Neu aufgenommen wird nur bis längstens 1. Oktober 2030. -/
theorem frage_neuaufnahme_november_2030 : neuaufnahmeZulaessig ⟨2030, 11, 2⟩ = false := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Sie haben einen Bachelor in Psychologie mit 180 ECTS von einer anerkannten Hochschule. Ist damit der erste Abschnitt der Psychotherapieausbildung erledigt?
**Antwort:** Ja. Den zweiten Abschnitt, das Masterstudium der Psychotherapie, ersetzt er nicht. -/
theorem frage_psychologie_bachelor :
    abschnittEins { musterVorbildung with bachelorPsychologie := 180 } = true ∧
      abschnittZwei { musterVorbildung with bachelorPsychologie := 180 } = false := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Sie sind in Fachausbildung in einer Lehrpraxis und haben 100 Behandlungsstunden und 20 Stunden Lehrsupervision. Reicht die Supervision?
**Antwort:** Nein. In der Lehrpraxis braucht es eine Stunde je vier Behandlungsstunden, also 25 Stunden. -/
theorem frage_lehrpraxis_supervision :
    mindestSupervision .niedergelassen 100 20 = false ∧ mindestSupervision .niedergelassen 100 25 = true := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Sie sind dreimal durch die Approbationsprüfung gefallen. Dürfen Sie noch einmal antreten?
**Antwort:** Ja. Drei Wiederholungen sind zulässig, insgesamt also vier Antritte. Ein fünfter ist nicht möglich. -/
theorem frage_vierter_antritt : antrittNummerZulaessig 4 = true ∧ antrittNummerZulaessig 5 = false := by decide

open AustrianLawLean.PsychThG.Eintragung in
/-- **Frage:** Sie wollen neu in die Berufsliste eingetragen werden und haben alles außer der Berufshaftpflichtversicherung. Dürfen Sie schon selbständig arbeiten?
**Antwort:** Nein. Die Versicherung ist eine Voraussetzung der Berechtigung. -/
theorem frage_ohne_versicherung :
    berechtigt { musterPerson with versichert := false } ⟨2026, 11, 2⟩ = some .nein := by decide

open AustrianLawLean.PsychThG.Eintragung in
/-- **Frage:** Sie wurden vor zwei Jahren aus der Berufsliste gestrichen und wollen wieder hinein, haben aber im letzten Jahr keine Fortbildung besucht. Kann man Sie wieder eintragen?
**Antwort:** Nein. Liegt die Streichung mindestens ein Jahr zurück, brauchen Sie 30 Fortbildungseinheiten aus dem letzten Jahr vor dem Antrag. -/
theorem frage_wiedereintragung_ohne_fortbildung :
    fortbildungFuerWiedereintragung ⟨2025, 1, 15⟩ ⟨2027, 1, 15⟩ [] = some .nein := by decide

end AustrianLawLean.Fragen.PsychotherapieAusbildung
