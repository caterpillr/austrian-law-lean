import AustrianLawLean.UG.Studienformen
import AustrianLawLean.UG.Curricula
import AustrianLawLean.UG.Ausserordentliche
import AustrianLawLean.UG.Numerusclausus

/-!
# Fragen: Aufnahmeverfahren, Lehrgänge und besondere Studien an der Universität

Beispielfragen zu den §§ 54a bis 58 und 70 bis 71e des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufnahmeUndLehrgaenge

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Aufnahmeverfahren -/

open UG.Numerusclausus UG.Aufnahmeverfahren in
/-- **Frage:** Brauche ich für Medizin oder Psychologie an einer österreichischen Universität einen Aufnahmetest?
    **Antwort:** Das ist offen. Das Rektorat darf den Zugang beschränken, durch einen Test vor der Zulassung oder
    durch Auswahl bis längstens zwei Semester danach. Ob es das tut und wie der Test abläuft, steht in der Verordnung
    Ihrer Universität, die Sie im Mitteilungsblatt finden. Diese Regeln laufen nach heutigem Stand mit Ende 2027 aus. -/
theorem frage_aufnahmetest_medizin_psychologie :
    beschraenkbar ⟨2027, 3, 1⟩ .humanmedizin = .ja ∧ beschraenkbar ⟨2027, 3, 1⟩ .psychologie = .ja ∧
    testVorZulassung ⟨2027, 3, 1⟩ .psychologie .keineBekannt = .offen ∧
    testVorZulassung ⟨2027, 3, 1⟩ .psychologie .aufnahmeVorZulassung = .ja ∧
    testVorZulassung ⟨2027, 3, 1⟩ .psychologie .auswahlNachZulassung = .nein ∧
    auswahlZeitpunkt .numerusclausus71c ⟨2027, 3, 1⟩ 2 = .offen ∧
    auswahlZeitpunkt .numerusclausus71c ⟨2027, 3, 1⟩ 3 = .nein ∧
    beschraenkbar ⟨2028, 3, 1⟩ .psychologie = .offen := by
  decide +kernel

open UG.Numerusclausus in
/-- **Frage:** Zählt meine deutsche Matura beim Medizinstudium in Österreich wie eine österreichische?
    **Antwort:** Nein, außer Sie gehören zu einer Personengruppe der Verordnung, etwa mit fünf Jahren Hauptwohnsitz in
    Österreich. 75 Prozent der Plätze stehen österreichischen Reifezeugnissen und diesen Gruppen zur Verfügung. Als
    EU-Bürgerin oder EU-Bürger ohne diese Zugehörigkeit zählen Sie zu den 95 Prozent, die der EU vorbehalten sind,
    aber nicht zu den 75. Das gilt für Humanmedizin und nach heutigem Stand bis Ende 2027. -/
theorem frage_deutsche_matura_medizin :
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, false, false, false⟩ = .euOhne ∧
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, true, false, false⟩ = .oesterreichKontingent ∧
    kontingente ⟨2027, 7, 1⟩ .humanmedizin false 100 = some ⟨75, 75, 95, 95⟩ ∧
    kontingente ⟨2027, 7, 1⟩ .zahnmedizin false 100 = none ∧
    gruppe ⟨2028, 7, 1⟩ ⟨true, false, false, false, false⟩ = .offen := by
  decide +kernel

open UG.Aufnahmeverfahren in
/-- **Frage:** Muss der Prüfungsstoff für den Aufnahmetest an einer österreichischen Universität schon Monate vorher online stehen?
    **Antwort:** Ja, bei einem Aufnahmeverfahren vor der Zulassung spätestens vier Monate vor dem Prüfungstermin,
    kostenlos auf der Homepage. Wird erst nach der Zulassung ausgewählt, genügt der Beginn des Semesters. -/
theorem frage_pruefungsstoff :
    pruefungsstoffRechtzeitig .numerusclausus71c ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ true = .ja ∧
    pruefungsstoffRechtzeitig .numerusclausus71c ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ true = .nein ∧
    pruefungsstoffRechtzeitig .numerusclausus71c ⟨2027, 3, 1⟩ .aufnahmeVorZulassung ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ false = .nein ∧
    pruefungsstoffRechtzeitig .numerusclausus71c ⟨2027, 10, 1⟩ .auswahlNachZulassung ⟨2027, 10, 1⟩ ⟨2027, 10, 1⟩ true = .ja := by
  decide +kernel

open UG.Aufnahmeverfahren in
/-- **Frage:** Ich habe den Aufnahmetest an einer österreichischen Universität nicht geschafft. Bekomme ich darüber
    einen Bescheid?
    **Antwort:** Ja, wenn Sie ihn verlangen. Gegen den Bescheid können Sie Beschwerde beim Bundesverwaltungsgericht
    führen. Verlangen Sie ihn also ausdrücklich und achten Sie auf die Frist in seiner Rechtsmittelbelehrung. -/
theorem frage_bescheid_nach_test :
    bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ true false true = .ja ∧
    bescheidAufVerlangen .stark71b ⟨2027, 9, 1⟩ true false true = .ja ∧
    bescheidAufVerlangen .numerusclausus71c ⟨2027, 9, 1⟩ true false false = .offen := by
  decide +kernel

/-! ## Lehrgänge und eigene Studien -/

open UG.Ausserordentliche in
/-- **Frage:** Kann ich ohne Matura an einer österreichischen Universität einen Universitätslehrgang besuchen?
    **Antwort:** Das ist offen, denn entscheidend sind die Voraussetzungen im Curriculum des Lehrgangs. Fehlt eine
    davon, werden Sie nicht zugelassen. Für ein außerordentliches Masterstudium brauchen Sie dagegen ein Studium mit
    mindestens 180 ECTS-Punkten und mehrjährige Berufserfahrung, außer bei manchen MBA-Lehrgängen. Einen
    Lehrgangsbeitrag müssen Sie in der Regel zahlen. -/
theorem frage_lehrgang_ohne_matura :
    lehrgangZulassung .offen = .offen ∧ lehrgangZulassung .ja = .offen ∧ lehrgangZulassung .nein = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨0, .ja, true, .ja, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ false .offen ⟨180, .ja, false, .nein, .ja⟩ = .nein ∧
    masterLehrgangZulassung ⟨2027, 3, 1⟩ true .ja ⟨0, .ja, true, .ja, .ja⟩ = .offen ∧
    lehrgangsbeitrag .universitaetslehrgang = .ja ∧ lehrgangsbeitrag .vorbereitungslehrgang = .nein := by
  decide +kernel

open UG.Curricula in
/-- **Frage:** Darf ich mein Studium an einer österreichischen Universität selbst zusammenstellen?
    **Antwort:** Ja, als individuelles Bachelor- oder Masterstudium aus Fächern verschiedener Studien. Den Antrag
    stellen Sie an der Universität, an der der Schwerpunkt liegen soll, mit Bezeichnung, Curriculum samt
    Qualifikationsprofil und ECTS-Umfang. Genehmigt wird nur, wenn das Studium einem facheinschlägigen gleichwertig ist
    und Sie einen eigenen Ausbildungsbedarf haben. -/
theorem frage_individuelles_studium :
    verbindenErlaubt .bachelor = .ja ∧ verbindenErlaubt .master = .ja ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .ja .ja = .zuGenehmigen ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ false .ja .ja = .falscheUniversitaet ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .ja .nein = .keinRaum ∧
    genehmigungIndividuell ⟨2027, 3, 1⟩ true .nein .ja = .keinePflicht ∧
    antragUnvollstaendig ⟨true, false, true, false, false⟩ = true ∧
    antragUnvollstaendig ⟨true, true, true, false, false⟩ = false := by
  decide +kernel

open UG.Studienformen in
/-- **Frage:** Verliere ich an einer österreichischen Universität mein Erweiterungsstudium, wenn ich im Hauptstudium bei der letzten Wiederholung durchfalle?
    **Antwort:** Ja, die Zulassung zum Erweiterungsstudium erlischt mit. Dasselbe gilt etwa, wenn Sie sich vom
    Hauptstudium abmelden. Beim Verlust wegen zu wenigen ECTS-Punkten ist das offen, aber ohne Zulassung zum
    Hauptstudium oder dessen Abschluss können Sie die Fortsetzung nicht melden. -/
theorem frage_erweiterungsstudium :
    erweiterungErlischt ⟨2027, 3, 1⟩ .letzteWiederholung = .ja ∧
    erweiterungErlischt ⟨2027, 3, 1⟩ .abmeldung = .ja ∧
    erweiterungErlischt ⟨2027, 3, 1⟩ .mindestleistung = .offen ∧
    erweiterungFortsetzung ⟨2027, 3, 1⟩ false false = .nein := by
  decide +kernel

open UG.Curricula UG.Studienformen in
/-- **Frage:** Was passiert mit meinem Studium an einer österreichischen Universität, wenn das Curriculum ausläuft?
    **Antwort:** Das ist offen. Das Gesetz sagt, wann ein Curriculum bei aufgelassenen Studien außer Kraft tritt, nicht
    aber, wie lange Sie noch weiterstudieren dürfen; Übergangsregeln stehen im Curriculum. Bei gemeinsamen
    Studienprogrammen und gemeinsam eingerichteten Studien ist eine Frist unter der Studiendauer plus zwei Semestern zu
    kurz. -/
theorem frage_curriculum_auslaufen :
    curriculumLetzterTag ⟨2027, 6, 30⟩ = some ⟨2027, 9, 30⟩ ∧
    curriculumLetzterTag ⟨2027, 7, 1⟩ = some ⟨2028, 9, 30⟩ ∧
    auslauffristAusreichend 7 6 = .nein ∧ auslauffristAusreichend 8 6 = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.AufnahmeUndLehrgaenge
