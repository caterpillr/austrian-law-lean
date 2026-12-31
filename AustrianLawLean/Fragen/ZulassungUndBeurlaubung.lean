import AustrianLawLean.UG.Zulassung
import AustrianLawLean.UG.Zulassungsvoraussetzungen
import AustrianLawLean.UG.Beurlaubung
import AustrianLawLean.UG.Studierende
import AustrianLawLean.UG.Studium

/-!
# Fragen: Meldung, Beurlaubung und Erlöschen an der Universität

Beispielfragen an die Module zu den §§ 51 bis 68 UG. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Fragen zu Meldung, Beurlaubung und Erlöschen an der Universität (§§ 59, 62, 63, 67, 68 UG) | `frage_beurlaubung_pruefungen`

namespace AustrianLawLean.Fragen.ZulassungUndBeurlaubung

open AustrianLawLean.Grundlagen.Fristende (argKalender)

open UG.Zulassung UG.Studienbeitrag in
/-- **Frage:** Sie studieren schon länger an einer öffentlichen Universität in Österreich. Für das Sommersemester 2027
    haben Sie bis 31. März weder gemeldet noch eingezahlt und tun beides erst am 2. April. Sind Sie noch zugelassen?
    **Antwort:** Nein. Die Fortsetzung ist bis 31. März zu melden (§ 62 Abs 1 UG), und die ordnungsgemäße Einzahlung
    der Beiträge gilt als Meldung (§ 8 Abs 2 UHSBV). Wer die Meldung unterlässt, verliert die Zulassung (§ 68 Abs 1
    Z 2 UG). Solange der ÖH-Beitrag und ein allfälliger Studienbeitrag nicht eingelangt sind, ist die Meldung
    unwirksam (§ 62 Abs 2 UG). An einer anderen Universität ist die Fortsetzung eigens zu melden, außer bei einem
    gemeinsam eingerichteten Studium (§ 8 Abs 3 UHSBV). -/
theorem frage_meldung_fortsetzung :
    meldungRechtzeitig argKalender false 2026 .sommer ⟨2027, 3, 31⟩ = .ja ∧
    meldungRechtzeitig argKalender false 2026 .sommer ⟨2027, 4, 2⟩ = .nein ∧
    fortsetzungRechtzeitig argKalender false 2026 .sommer ⟨2027, 3, 31⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .ja ∧
    fortsetzungRechtzeitig argKalender false 2026 .sommer ⟨2027, 3, 31⟩ .keineBeitragspflicht false false false (.zuZahlen 2500) = .nein ∧
    fortsetzungRechtzeitig argKalender false 2026 .sommer ⟨2027, 4, 2⟩ .keineBeitragspflicht false true false (.zuZahlen 2500) = .nein ∧
    UG.Studium.erloeschensgrund { meldungUnterlassen := true } = some .meldungUnterlassen := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Sie wollen sich an einer öffentlichen Universität in Österreich wegen Zivildienst für das
    Sommersemester 2027 beurlauben lassen. Reicht der Antrag am 2. März?
    **Antwort:** Nein. Die Beurlaubung ist bis zum Beginn des Semesters zu beantragen, also vor dem 1. März (§ 67 Abs 2
    Z 1 UG). Während des Semesters geht das wegen Zivildienst nicht. Ob der 1. März selbst noch reicht, ist offen. -/
theorem frage_beurlaubung_zivildienst :
    antragRechtzeitig argKalender .dienst 2026 .sommer ⟨2027, 2, 28⟩ .nein = .ja ∧
    antragRechtzeitig argKalender .dienst 2026 .sommer ⟨2027, 3, 1⟩ .nein = .offen ∧
    antragRechtzeitig argKalender .dienst 2026 .sommer ⟨2027, 3, 2⟩ .ja = .nein := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Sie studieren an einer öffentlichen Universität in Österreich, und Ihr Kind braucht seit November
    plötzlich viel Betreuung. Können Sie sich noch für dieses Semester beurlauben lassen?
    **Antwort:** Das ist offen. Während des Semesters geht es wegen Betreuungspflichten nur, wenn der Grund
    unvorhergesehen und unabwendbar eingetreten ist (§ 67 Abs 2 Z 2 UG). Ob das so ist, hängt von den
    Umständen ab. Ist es so, ist der Antrag noch rechtzeitig, sonst nicht. -/
theorem frage_beurlaubung_mitten_im_semester :
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .offen = .offen ∧
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .ja = .ja ∧
    antragRechtzeitig argKalender .betreuung 2028 .winter ⟨2028, 11, 15⟩ .nein = .nein := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Sie sind an einer öffentlichen Universität in Österreich beurlaubt und wollen eine Prüfung ablegen. Geht das?
    **Antwort:** Nein. Während der Beurlaubung sind Prüfungen, Lehrveranstaltungen und das Einreichen
    wissenschaftlicher Arbeiten nicht zulässig (§ 67 Abs 3 UG). Was Sie bis zur Beurlaubung geschafft haben,
    bleibt gültig. -/
theorem frage_beurlaubung_pruefungen :
    zulaessigWaehrend .pruefung = .nein ∧ zulaessigWaehrend .lehrveranstaltung = .nein ∧
    zulaessigWaehrend .arbeitEinreichen = .nein ∧ leistungBleibtGueltig ⟨2028, 10, 1⟩ ⟨2028, 10, 1⟩ = .ja := by
  decide

open UG.Zulassungsvoraussetzungen UG.Zulassung in
/-- **Frage:** Ihre Zulassung an einer öffentlichen Universität in Österreich ist am 1. November 2026 wegen zu weniger
    ECTS erloschen. Können Sie sich im Herbst 2027 wieder für dasselbe Studium an derselben Universität anmelden?
    **Antwort:** Nein, § 63 Abs 7 UG lässt das erst nach zwei Studienjahren zu, bis 30. September 2028 ist es
    jedenfalls ausgeschlossen. Ob schon ab 1. Oktober 2028, ab 1. November 2028 oder erst ab 1. Oktober 2029, ist offen;
    das Bundesverwaltungsgericht hat nebenbei gegen den frühesten Termin gesprochen. Die allgemeine Zulassungsfrist
    für das Wintersemester endet schon am 5. September, ob ein Antrag vor Ablauf der Sperre möglich ist, ist offen.
    Für ein anderes Studium steht diese Sperre nicht entgegen. -/
theorem frage_zulassung_erloschen :
    let a : NeuerAntrag := ⟨true, true, false, false, .offen⟩
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2027, 10, 1⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 9, 30⟩ = .nein ∧
    keinHindernisAbs7 .mindestleistung a ⟨2026, 11, 1⟩ ⟨2028, 10, 1⟩ = .offen ∧
    keinHindernisAbs7 .mindestleistung { a with dasselbeStudium := false } ⟨2026, 11, 1⟩ ⟨2027, 10, 1⟩ = .ja ∧
    zulassungsfristDatum 2028 .winter = ⟨2028, 9, 5⟩ := by
  decide +kernel

open UG.Beurlaubung in
/-- **Frage:** Ihre Zulassung an einer öffentlichen Universität in Österreich ist erloschen, weil Sie auch beim
    letzten Antritt durchgefallen sind. Können Sie darüber einen Bescheid verlangen?
    **Antwort:** Ja, das Rektorat hat auf Antrag einen Feststellungsbescheid zu erlassen (§ 68 Abs 3 UG). Dasselbe gilt
    beim negativen Praktikum im Lehramt und an Kunstuniversitäten bei einer Satzungsregel. Für die anderen Gründe lässt
    das Modell das offen. Haben Sie die Frist der Mindeststudienleistung versäumt, hilft keine Wiedereinsetzung, weil
    sie nach dem Bundesverwaltungsgericht eine materiellrechtliche Frist ist. -/
theorem frage_erloschen_bescheid :
    feststellungsbescheid true .letzteWiederholung = .ja ∧ feststellungsbescheid true .praktikum = .ja ∧
    feststellungsbescheid true .kunstSatzung = .ja ∧ feststellungsbescheid true .anderer = .offen ∧
    wiedereinsetzungStatthaft .mindeststudienleistung = .nein := by
  decide

open UG.Studierende in
/-- **Frage:** Sie studieren an einer öffentlichen Universität in Österreich und haben eine Behinderung, die Ihnen die
    vorgeschriebene Prüfungsmethode unmöglich macht. Steht Ihnen eine andere Methode zu?
    **Antwort:** Ja, wenn die Behinderung nachgewiesen ist und Inhalt und Anforderungen der Prüfung durch die andere
    Methode nicht beeinträchtigt werden (§ 59 Abs 1 Z 12 UG). Eine Behinderung, die die Methode bloß erschwert, genügt
    nach dem Bundesverwaltungsgericht nicht. -/
theorem frage_pruefungsmethode_behinderung :
    anspruchAbweichendeMethode true .ja .ja = .ja ∧ anspruchAbweichendeMethode true .ja .nein = .nein ∧
    anspruchAbweichendeMethode false .ja .ja = .nein ∧ anspruchAbweichendeMethode true .nein .ja = .nein := by
  decide

end AustrianLawLean.Fragen.ZulassungUndBeurlaubung
