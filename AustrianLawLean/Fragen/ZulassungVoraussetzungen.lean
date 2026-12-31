import AustrianLawLean.UG.Zulassung
import AustrianLawLean.UG.Zulassungsvoraussetzungen
import AustrianLawLean.UG.Universitaetsreife

/-!
# Fragen: Voraussetzungen und Fristen der Zulassung zur Universität

Beispielfragen an die Module zu den §§ 61 bis 65 UG. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Fragen zur Zulassung an der Universität: Frist, Latein, Matura, zweite Zulassung (§§ 61, 63 bis 65 UG) | `frage_zulassung_september`, `frage_jus_ohne_latein`

namespace AustrianLawLean.Fragen.ZulassungVoraussetzungen

open AustrianLawLean.Grundlagen.Fristende (argKalender)

open UG.Zulassung in
/-- **Frage:** Sie haben die Staatsangehörigkeit Österreichs oder eines EU- oder EWR-Staates und wollen an einer
    öffentlichen Universität in Österreich ein Bachelorstudium ohne Aufnahmeverfahren beginnen. Reicht es, sich am 8. September 2026 anzumelden?
    **Antwort:** Nein. Die allgemeine Zulassungsfrist endet am 5. September, einem Samstag, und bis Montag ist offen, ob
    das Ende rückt (§ 61 Abs 1 UG). Antrag und Beiträge müssen beide in der Frist liegen. Die Nachfrist bis 31. Oktober
    gibt es nur, wenn Sie die Matura oder das negative Ergebnis eines Aufnahmeverfahrens oder einer Studieneingangsphase
    eines anderen Studiums erst nach dem 31. August haben, der Aufenthaltstitel ohne Ihr Verschulden zu spät kam oder das
    Rektorat weitere Fälle festlegt (§ 61 Abs 2 UG). -/
theorem frage_zulassung_september :
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 4⟩ ⟨2026, 9, 4⟩ = .ja ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .euEwr 2026 .winter none ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ = .offen ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = .nein ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter none ⟨2026, 9, 4⟩ ⟨2026, 9, 8⟩ = .nein ∧
    nachfristErlaubt argKalender .bachelorOderDiplom 2026 .winter ⟨none, none, false, false, .nein⟩ ⟨2026, 9, 8⟩ = .nein ∧
    ausnahmefall 2026 .winter ⟨none, some ⟨2026, 9, 1⟩, false, false, .nein⟩ = .ja ∧
    ausnahmefall 2026 .winter ⟨some ⟨2026, 9, 1⟩, none, false, false, .nein⟩ = .ja ∧
    ausnahmefall 2026 .winter ⟨none, none, true, false, .nein⟩ = .ja ∧
    ausnahmefall 2026 .winter ⟨none, none, false, false, .ja⟩ = .ja := by
  decide +kernel

open UG.Universitaetsreife in
/-- **Frage:** Können Sie an einer öffentlichen Universität in Österreich Rechtswissenschaften ohne Latein aus der Schule
    beginnen?
    **Antwort:** Ja, die Zusatzprüfung Latein ist für diese Studien erst vor dem Abschluss verlangt, nicht vor der
    Zulassung (§ 4 Abs 1 UBVO). Der Nachweis ist vor der letzten Teilprüfung der ersten Diplom- oder der Bachelorprüfung
    zu bringen, das Curriculum kann ihn für ein Modul früher verlangen (§ 6 Abs 3 und 4 UBVO). Mit zehn Wochenstunden
    Latein an einer höheren Schule, erfolgreich abgeschlossen, entfällt die Prüfung. Die anderen Voraussetzungen, etwa
    ein Aufnahmeverfahren, bleiben. -/
theorem frage_jus_ohne_latein :
    besondereReife .vorAbschluss false = .ja ∧ zusatzpruefungEntfaellt .latein 10 false = true ∧
    zusatzpruefungEntfaellt .latein 9 false = false := by
  decide

open UG.Universitaetsreife in
/-- **Frage:** Brauchen Sie die Matura, um an einer öffentlichen Universität in Österreich ein Bachelor- oder
    Diplomstudium zu beginnen?
    **Antwort:** Nein, auch die Berufsreifeprüfung, die Studienberechtigungsprüfung für die Gruppe des Studiums oder ein
    mindestens dreijähriges abgeschlossenes Studium an einer anerkannten Einrichtung weisen die allgemeine
    Universitätsreife nach (§ 64 Abs 1 UG). Zur Studienberechtigungsprüfung wird zugelassen, wer keine Reifeprüfung hat, mindestens 20 ist, die nötige Vorbildung nachweist und
    die EU- oder EWR-Staatsangehörigkeit oder die Zugehörigkeit zu einer Personengruppe hat (§ 64a UG). Besondere Reife,
    Sprache und ein Aufnahmeverfahren kommen dazu. -/
theorem frage_studium_ohne_matura :
    reifeDurchUrkunde .bachelorOderDiplom .reifezeugnis = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.studienberechtigung true) = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.postsekundaerAbschluss 3 180 true) = .ja ∧
    studienberechtigungZulassung true true 20 .ja true = .ja ∧
    studienberechtigungZulassung true true 19 .ja true = .nein := by
  decide

open UG.Zulassungsvoraussetzungen in
/-- **Frage:** Können Sie für dasselbe Studium an zwei Universitäten in Österreich gleichzeitig zugelassen sein?
    **Antwort:** Nein, die zweite Zulassung zum selben Studium ist unzulässig und mit Nichtigkeit bedroht (§ 63 Abs 8
    UG). Im Lehramt Sekundarstufe (Allgemeinbildung) genügt dafür ein gleiches Unterrichtsfach oder eine gleiche
    Spezialisierung. Bei einem gemeinsam eingerichteten Studium gehören Sie mit Ihrer einen Zulassung auch zu allen
    beteiligten Einrichtungen (§ 10 UHSBV). -/
theorem frage_zwei_universitaeten :
    weitereZulassungNichtig true true = true ∧ weitereZulassungNichtig false true = false ∧
    dasselbeLehramtsstudium [1, 2] [2, 3] = true ∧ angehoerig false true = true := by
  decide

end AustrianLawLean.Fragen.ZulassungVoraussetzungen
