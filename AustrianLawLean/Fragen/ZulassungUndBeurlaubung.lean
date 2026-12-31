import AustrianLawLean.UG.Zulassung
import AustrianLawLean.UG.Zulassungsvoraussetzungen
import AustrianLawLean.UG.Beurlaubung
import AustrianLawLean.UG.Studierende

/-!
# Fragen: Zulassung, Meldung und Beurlaubung an der Universität

Beispielfragen an die Module zu den §§ 51 bis 68 UG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Fragen zu Zulassung und Beurlaubung an der Universität (§§ 59, 61 bis 63, 67 UG) | `frage_beurlaubung_pruefungen`

namespace AustrianLawLean.Fragen.ZulassungUndBeurlaubung

open AustrianLawLean.Grundlagen.Fristende (argKalender)

open UG.Zulassung in
/-- **Frage:** Reicht es in Österreich, wenn Sie sich am 8. September 2026 für ein Bachelorstudium im Wintersemester
    anmelden?
    **Antwort:** Nein. Die allgemeine Zulassungsfrist endet am 5. September, einem Samstag; bis Montag, dem 7.,
    ist offen, ob das Ende rückt (§ 61 Abs 1 UG). Antrag und Zahlung müssen beide in der Frist liegen. Die
    Nachfrist bis 31. Oktober gibt es nur in Ausnahmefällen, etwa wenn Sie die Matura erst nach dem
    31. August erworben haben (§ 61 Abs 2 UG). -/
theorem frage_zulassung_september :
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter ⟨2026, 9, 4⟩ ⟨2026, 9, 4⟩ = .ja ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter ⟨2026, 9, 7⟩ ⟨2026, 9, 7⟩ = .offen ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter ⟨2026, 9, 8⟩ ⟨2026, 9, 8⟩ = .nein ∧
    antragRechtzeitig argKalender .bachelorOderDiplom .oesterreich 2026 .winter ⟨2026, 9, 4⟩ ⟨2026, 9, 8⟩ = .nein ∧
    nachfristErlaubt argKalender 2026 .winter ⟨none, none, false, false, .nein⟩ ⟨2026, 9, 8⟩ = .nein ∧
    ausnahmefall 2026 .winter ⟨none, some ⟨2026, 9, 1⟩, false, false, .nein⟩ = .ja := by
  decide +kernel

open UG.Zulassung in
/-- **Frage:** Sie studieren in Österreich schon länger und melden die Fortsetzung für das Wintersemester
    2028 erst am 2. November. Ist das noch rechtzeitig?
    **Antwort:** Nein. Die Meldung ist bis zum 31. Oktober zu machen (§ 62 Abs 1 UG), das ist 2028 ein
    Dienstag. Für Studierende im ersten Semester sagt das Modell dazu
    nichts. -/
theorem frage_meldung_fortsetzung :
    meldungRechtzeitig argKalender false 2028 .winter ⟨2028, 10, 31⟩ = .ja ∧
    meldungRechtzeitig argKalender false 2028 .winter ⟨2028, 11, 2⟩ = .nein ∧
    meldungRechtzeitig argKalender true 2028 .winter ⟨2028, 11, 2⟩ = .offen := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Sie studieren in Österreich, und Ihr Kind braucht seit November plötzlich viel Betreuung. Können Sie sich noch für dieses
    Semester beurlauben lassen?
    **Antwort:** Das ist offen. Während des Semesters geht es wegen Betreuungspflichten nur, wenn der Grund
    unvorhergesehen und unabwendbar eingetreten ist (§ 67 Abs 2 Z 2 UG). Ob das so ist, hängt von den
    Umständen ab. Ist es so, ist der Antrag noch rechtzeitig, sonst nicht. -/
theorem frage_beurlaubung_mitten_im_semester :
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .offen = .offen ∧
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .nein = .nein := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Sie sind an einer Universität in Österreich beurlaubt und wollen eine Prüfung ablegen. Geht das?
    **Antwort:** Nein. Während der Beurlaubung sind Prüfungen, Lehrveranstaltungen und das Einreichen
    wissenschaftlicher Arbeiten nicht zulässig (§ 67 Abs 3 UG). Was Sie bis zur Beurlaubung geschafft haben,
    bleibt gültig. -/
theorem frage_beurlaubung_pruefungen :
    zulaessigWaehrend .pruefung = .nein ∧ zulaessigWaehrend .lehrveranstaltung = .nein ∧
    zulaessigWaehrend .arbeitEinreichen = .nein ∧ leistungBleibtGueltig ⟨2028, 10, 1⟩ ⟨2028, 10, 1⟩ = .ja := by
  decide

open UG.Zulassungsvoraussetzungen in
/-- **Frage:** Ihre Zulassung an einer Universität in Österreich ist am 1. November 2026 wegen zu weniger ECTS erloschen. Können Sie sich im
    Herbst 2027 wieder für dasselbe Studium an derselben Universität anmelden?
    **Antwort:** Nein. Nach § 63 Abs 7 UG ist die neuerliche Zulassung frühestens nach zwei Studienjahren
    möglich; bis 30. September 2028 ist sie jedenfalls ausgeschlossen. Ob schon ab dem 1. Oktober 2028 oder
    erst 2029, ist offen. Für ein anderes Studium steht diese Sperre nicht entgegen. -/
theorem frage_zulassung_erloschen :
    let a : NeuerAntrag := ⟨true, true, false, false, .offen⟩
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2027, 10, 1⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 9, 30⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 10, 1⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung { a with dasselbeStudium := false } ⟨2026, 11, 1⟩ ⟨2027, 10, 1⟩ = .ja := by
  decide +kernel

open UG.Studierende in
/-- **Frage:** Sie studieren in Österreich und haben eine Behinderung, die Ihnen die vorgeschriebene Prüfungsmethode unmöglich macht. Steht
    Ihnen eine andere Methode zu?
    **Antwort:** Ja. Studierende haben das Recht auf eine abweichende Methode, wenn Inhalt und Anforderungen
    der Prüfung dabei nicht beeinträchtigt werden (§ 59 Abs 1 Z 12 UG). Ist das nicht der Fall, besteht der
    Anspruch nicht. -/
theorem frage_pruefungsmethode_behinderung :
    anspruchAbweichendeMethode true .ja .ja = .ja ∧ anspruchAbweichendeMethode true .ja .nein = .nein ∧
    anspruchAbweichendeMethode false .ja .ja = .nein := by
  decide

open UG.Zulassungsvoraussetzungen in
/-- **Frage:** Können Sie für dasselbe Studium an zwei Universitäten in Österreich gleichzeitig zugelassen sein?
    **Antwort:** Nein. Die zweite Zulassung zum selben Studium ist unzulässig und mit Nichtigkeit bedroht
    (§ 63 Abs 8 UG). Für verschiedene Studien gilt diese Regel nicht. -/
theorem frage_zwei_universitaeten :
    weitereZulassungNichtig true true = true ∧ weitereZulassungNichtig false true = false := by
  decide

end AustrianLawLean.Fragen.ZulassungUndBeurlaubung
