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
/-- **Frage:** Ich habe das alte Propädeutikum im Jahr 2024 begonnen. Kann ich es am 1. Oktober 2030 noch nach altem Recht abschließen?
    **Antwort:** Nein. Der Abschluss nach altem Recht geht bis längstens 30. September 2030 (§ 60 Abs 1 PThG 2024). -/
theorem frage_propaedeutikum_oktober_2030 :
    propaedeutikumAbschliessbar ⟨some ⟨2024, 3, 1⟩, none, none, none⟩ ⟨2030, 10, 1⟩ = some false := by decide

open AustrianLawLean.PsychThG.AusbildungUebergang in
/-- **Frage:** Ich habe das Propädeutikum schon 2024 abgeschlossen und beginne das alte Fachspezifikum erst 2025. Darf ich die
    Ausbildung nach altem Recht abschließen?
    **Antwort:** Offen. § 60 Abs 4 nennt nur, wer vor 2025 begonnen hat oder das Propädeutikum erst nach dem Inkrafttreten
    abschließt; mein Fall steht in keiner Ziffer. Das Modell sagt „nicht geregelt“. -/
theorem frage_propaedeutikum_vor_2025 :
    fachspezifikumBis ⟨none, some ⟨2024, 6, 1⟩, some ⟨2025, 9, 1⟩, none⟩ = .nichtGeregelt := by decide

open AustrianLawLean.PsychThG.AusbildungUebergang in
/-- **Frage:** Ich möchte im November 2030 neu in ein altes Fachspezifikum aufgenommen werden. Geht das noch?
    **Antwort:** Nein. Neu aufgenommen wird nur bis längstens 1. Oktober 2030 (§ 61 Abs 3). -/
theorem frage_neuaufnahme_november_2030 : neuaufnahmeZulaessig ⟨2030, 11, 2⟩ = false := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Ich habe einen Bachelor in Psychologie mit 180 ECTS. Ist damit der erste Ausbildungsabschnitt erledigt?
    **Antwort:** Ja (§ 10 Abs 2 Z 2 PThG 2024; § 10 gilt seit 1. Oktober 2026, geprüft wird hier nur die Vorbildung). Den zweiten Abschnitt, das Masterstudium der
    Psychotherapie, ersetzt er nicht. -/
theorem frage_psychologie_bachelor :
    abschnittEins { musterVorbildung with bachelorPsychologie := 180 } = true ∧
      abschnittZwei { musterVorbildung with bachelorPsychologie := 180 } = false := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Ich arbeite in Fachausbildung in einer Lehrpraxis und habe 100 Behandlungsstunden und 20 Stunden Lehrsupervision.
    Reicht das?
    **Antwort:** Nein. Im niedergelassenen Bereich braucht es eine Stunde je vier Behandlungsstunden, also 25 (§ 14 Abs 2). In
    einer Versorgungseinrichtung hätten 20 gereicht (§ 13 Abs 2 Z 3, Verhältnis 1:5). -/
theorem frage_lehrpraxis_supervision :
    mindestSupervision .niedergelassen 100 20 = false ∧ mindestSupervision .versorgungseinrichtung 100 20 = true := by decide

open AustrianLawLean.PsychThG.Ausbildung in
/-- **Frage:** Ich bin dreimal durch die Approbationsprüfung gefallen. Darf ich noch einmal antreten?
    **Antwort:** Ja. Drei Wiederholungen sind zulässig, also insgesamt vier Antritte (§ 18 Abs 5); ein fünfter nicht. -/
theorem frage_vierter_antritt : antrittNummerZulaessig 4 = true ∧ antrittNummerZulaessig 5 = false := by decide

open AustrianLawLean.PsychThG.Eintragung in
/-- **Frage:** Ich habe alles außer der Berufshaftpflichtversicherung. Darf ich schon selbständig arbeiten?
    **Antwort:** Nein. Die Versicherung gehört zu den Voraussetzungen des § 22 Abs 1 (Z 5); Ausnahme im Modell ist nur, wer nach
    § 59 Abs 1 aus der alten Liste berechtigt ist. -/
theorem frage_ohne_versicherung :
    berechtigt { musterPerson with versichert := false } ⟨2026, 11, 2⟩ = some .nein := by decide

open AustrianLawLean.PsychThG.Eintragung in
/-- **Frage:** Ich wurde vor zwei Jahren gestrichen und will wieder in die Liste. Ich habe im letzten Jahr keine Fortbildung besucht.
    **Antwort:** Nein. Sobald seit der Streichung zumindest ein Jahr vergangen ist, braucht es 30 Fortbildungseinheiten aus dem
    letzten Jahr vor dem Antrag (§ 25 Abs 2). -/
theorem frage_wiedereintragung_ohne_fortbildung :
    fortbildungFuerWiedereintragung ⟨2025, 1, 15⟩ ⟨2027, 1, 15⟩ [] = some .nein := by decide

end AustrianLawLean.Fragen.PsychotherapieAusbildung
