import AustrianLawLean.FHG.Zugang
import AustrianLawLean.FHG.Beitrag
import AustrianLawLean.FHG.Anerkennung
import AustrianLawLean.FHG.Pruefungen

/-!
# Fragen: Studieren an der Fachhochschule

Beispielfragen an die Module zum Fachhochschulgesetz (`FHG/Zugang.lean`, `FHG/Beitrag.lean`, `FHG/Anerkennung.lean`,
`FHG/Pruefungen.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fachhochschule

/-! ## Studieren an der Fachhochschule -/

open FHG.Beitrag in
/-- **Frage:** Darf mir eine Fachhochschule als ordentlicher Studierender aus Österreich 363,37 Euro Studienbeitrag je Semester verrechnen?
    **Antwort:** Nein, § 2 Abs 2 FHG erlaubt höchstens 363,36 Euro je Semester; 363,36 Euro sind noch zulässig. -/
theorem frage_studienbeitrag :
    pruefe beispielInland 36336 = .zulaessig ∧ pruefe beispielInland 36337 = .unzulaessig := by decide

open FHG.Anerkennung in
/-- **Frage:** Ich habe in der HTL Prüfungen im Umfang von 60 ECTS abgelegt und kann berufliche Kompetenzen im Umfang von 60 ECTS nachweisen.
    Kann sich die Fachhochschule beides anrechnen, also 120 ECTS?
    **Antwort:** Nein, nach § 12 Abs 3 FHG sind diese Anerkennungen zusammen nur bis 90 ECTS zulässig (je Art bis 60). -/
theorem frage_anerkennung_120 :
    zulaessig 60 60 = false ∧ zulaessig 30 60 = true := by decide

open FHG.Zugang in
/-- **Frage:** Ich habe keine Matura, aber eine Lehre samt einschlägiger Berufserfahrung. Komme ich in einen Bachelorstudiengang?
    **Antwort:** Offen, es hängt daran, ob die berufliche Qualifikation einschlägig ist; steht das fest, ja, und zwar mit Zusatzprüfungen, wenn das
    Ausbildungsziel sie erfordert (§ 4 Abs 4 und 7 FHG). Ohne einschlägige Qualifikation nein. -/
theorem frage_ohne_matura :
    bachelor .nein .ja true = .mitZusatzpruefungen ∧ bachelor .nein .offen true = .offen ∧
    bachelor .nein .nein true = .nichtErfuellt := by decide

open FHG.Zugang in
/-- **Frage:** Ich studiere berufsbegleitend und muss Zusatzprüfungen nachweisen. Bis wann, wenn das Curriculum die Verlängerung vorsieht?
    **Antwort:** Höchstens bis Ende des dritten Semesters; ohne vorgesehene Verlängerung jedenfalls vor dem zweiten Studienjahr, also höchstens bis Ende des zweiten
    Semesters (§ 4 Abs 8 FHG, Studienjahr im Modell zwei Semester); das Curriculum kann eine frühere Frist setzen, das Modell sagt dazu nichts. -/
theorem frage_zusatzpruefungen_frist :
    innerhalbHoechstfrist true true 3 = true ∧ innerhalbHoechstfrist true true 4 = false ∧
    innerhalbHoechstfrist true false 3 = false := by decide

open FHG.Pruefungen in
/-- **Frage:** Wie oft kann ich eine nicht bestandene abschließende Prüfung einer Lehrveranstaltung wiederholen?
    **Antwort:** Zweimal, die zweite Wiederholung ist eine kommissionelle Prüfung (§ 18 Abs 1 FHG); die Satzung kann zusätzliche Wiederholungen vorsehen.
    Nach zwei negativen Antritten steht die zweite Wiederholung offen, nach dem dritten sieht § 18 keine weitere vor. -/
theorem frage_wiederholung :
    lage 2 0 = .zweiteWiederholung ∧ lage 3 0 = .keineMehr ∧ lage 3 1 = .zusaetzlichLautSatzung := by decide

end AustrianLawLean.Fragen.Fachhochschule
