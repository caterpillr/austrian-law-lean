import AustrianLawLean.UG.Curricula
import AustrianLawLean.UG.Ausserordentliche
import AustrianLawLean.UG.Numerusclausus

/-!
# Fragen: Plätze ohne Test, Testwiederholung, Abschied vom Studium, Vorbereitungslehrgang

Beispielfragen zu den §§ 69, 70 und 71b bis 71c des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PlaetzeUndBescheinigungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

open UG.Aufnahmeverfahren in
/-- **Frage:** Muss ich an einer österreichischen Universität zum Aufnahmetest, wenn sich weniger anmelden, als es
    Plätze gibt?
    **Antwort:** Nein, bei Studien wie Recht oder Wirtschaft darf das Verfahren dann nicht durchgeführt werden.
    Wer registriert ist und die allgemeinen Voraussetzungen erfüllt, ist zuzulassen. Für Medizin und Psychologie
    sagt das Gesetz das nicht. Das gilt nach heutigem Stand bis Ende 2027. -/
theorem frage_platz_ohne_test :
    verfahrenDurchfuehrbar .stark71b ⟨2027, 7, 1⟩ 250 300 = .nein ∧
    jedenfallsZuzulassen .stark71b ⟨2027, 7, 1⟩ true 250 300 .ja = .ja ∧
    verfahrenDurchfuehrbar .numerusclausus71c ⟨2027, 7, 1⟩ 250 300 = .offen ∧
    jedenfallsZuzulassen .stark71b ⟨2028, 7, 1⟩ true 250 300 .ja = .offen := by
  decide +kernel

open UG.Numerusclausus UG.Aufnahmeverfahren in
/-- **Frage:** Darf ich einen bestandenen Test im Auswahlverfahren für Medizin in Österreich noch einmal machen?
    **Antwort:** Ja, wenn das Auswahlverfahren nach der Zulassung Prüfungen vorsieht: auch positiv beurteilte dürfen
    wiederholt werden. Ob Sie einen Aufnahmetest vor der Zulassung wiederholen dürfen, steht an anderer Stelle und
    ist hier offen. Das gilt nach heutigem Stand bis Ende 2027. -/
theorem frage_test_wiederholen :
    positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2027, 3, 1⟩ true = .ja ∧
    positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2027, 3, 1⟩ false = .offen ∧
    positiveWiederholungImAuswahlverfahren .stark71b ⟨2027, 3, 1⟩ true = .offen ∧
    positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2028, 3, 1⟩ true = .offen := by
  decide +kernel

open UG.Aufnahmeverfahren in
/-- **Frage:** Kann ich wegen meiner Behinderung beim Aufnahmetest an einer österreichischen Universität eine andere
    Prüfungsmethode verlangen?
    **Antwort:** Ja, Sie dürfen sie beantragen, wenn Sie eine Behinderung nachweisen, die die vorgeschriebene Methode
    unmöglich macht. Das Ausbildungsziel muss erreichbar bleiben. Ohne Behinderung oder ohne erreichbares Ziel
    besteht das Recht nicht. Das gilt für die meisten dieser Verfahren bis Ende 2027. -/
theorem frage_behinderung_test :
    abweichendeMethodeImVerfahren .numerusclausus71c ⟨2027, 3, 1⟩ true .ja .ja = .ja ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2027, 3, 1⟩ true .ja .nein = .nein ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2027, 3, 1⟩ false .ja .ja = .nein ∧
    abweichendeMethodeImVerfahren .stark71b ⟨2028, 3, 1⟩ true .ja .ja = .offen := by
  decide +kernel

open UG.Curricula in
/-- **Frage:** Bekomme ich beim Studienabbruch an einer österreichischen Universität eine Bestätigung über meine Prüfungen, auch über
    die negativen?
    **Antwort:** Ja, auf Antrag erhalten Sie eine Abgangsbescheinigung mit allen Prüfungen, zu denen Sie angetreten
    sind. Bei positiven steht nur „positiv“, bei den anderen die Beurteilung. Stellen Sie den Antrag, sobald Sie das
    Studium beendet haben. -/
theorem frage_abgangsbescheinigung :
    abgangsbescheinigung ⟨2027, 3, 1⟩ true false true = .ja ∧
    angabeInBescheinigung true true = some .nurPositiv ∧ angabeInBescheinigung true false = some .beurteilung := by
  decide +kernel

open UG.Ausserordentliche in
/-- **Frage:** Ich bin schon 20. Kann ich an einer österreichischen Kunstuniversität noch in einen Vorbereitungslehrgang?
    **Antwort:** Offen, das hängt vom Curriculum ab. Grundsätzlich geht es nur bis zur Vollendung des 20.
    Lebensjahres. Die Universität darf im Curriculum bis 25 gehen, wenn die Studieninhalte das erfordern. Ab dem
    25. Geburtstag geht es jedenfalls nicht. -/
theorem frage_alter_vorbereitungslehrgang :
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true false .nein = .nein ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .offen ∧
    vorbereitungslehrgangAlter ⟨2002, 3, 1⟩ ⟨2027, 3, 1⟩ true true .ja = .nein ∧
    vorbereitungslehrgangAlter ⟨2007, 3, 2⟩ ⟨2027, 3, 1⟩ true false .nein = .offen := by
  decide +kernel

open UG.Numerusclausus in
/-- **Frage:** Ich wurde in Österreich vom Medizinstudium ausgeschlossen und die Gefährdung ist vorbei. Komme ich ohne Aufnahmetest
    zurück?
    **Antwort:** Nein, verlangt die Verordnung der Universität einen Test vor der Zulassung, brauchen Sie ihn auch
    für die neue Zulassung. Die alte Zulassung lebt nicht wieder auf. Das hat der Verwaltungsgerichtshof 2021 und
    2025 im Fall derselben Person so gesehen und ihre Revisionen zurückgewiesen. Melden Sie sich rechtzeitig zum Test an. -/
theorem frage_neuerlich_nach_ausschluss :
    neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin true .aufnahmeVorZulassung false = .nein ∧
    neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin true .auswahlNachZulassung false = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.PlaetzeUndBescheinigungen
