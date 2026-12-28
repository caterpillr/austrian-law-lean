import AustrianLawLean.HG.Pruefungen
import AustrianLawLean.HG.Beitrag
import AustrianLawLean.HG.Beurlaubung

/-!
# Fragen: Prüfungen, Studienbeitrag und Beurlaubung an der Pädagogischen Hochschule

Beispielfragen an die Module `HG/Pruefungen.lean`, `HG/Beitrag.lean` und `HG/Beurlaubung.lean` (Hochschulgesetz 2005).
Die Antworten gelten im Modell (siehe die Abschnitte „Lesarten“ der Module) und für Studierende an einer
österreichischen Pädagogischen Hochschule. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PaedagogischeHochschuleStudium

open AustrianLawLean.Grundlagen

open HG.Pruefungen in
/-- **Frage:** Ich habe die letzte Prüfung meines Studiums an der Pädagogischen Hochschule schon viermal nicht
    bestanden. Darf ich noch einmal antreten? **Antwort:** Ja. Nach dem vierten negativen Antritt an der letzten
    Prüfung steht im Studienjahr 2022/23 und später ein weiterer zu (§ 43a Abs 2 HG), auch wenn ich die Satzung
    nicht kenne. Nach der früheren Fassung gab es diesen Zusatz nicht. -/
theorem frage_letzte_pruefung :
    weitererAntritt ⟨4, none, true⟩ = .ja ∧ weitererAntritt ⟨4, none, false⟩ = .offen ∧
    weitererAntrittAlt ⟨4, some 0, true⟩ = .nein := by decide

open HG.Pruefungen in
/-- **Frage:** Ich habe an der Pädagogischen Hochschule am Montag, 11. Jänner 2027 das negative Ergebnis erfahren und halte die Durchführung der
    Prüfung für mangelhaft. Bis wann kann ich die Aufhebung beantragen? **Antwort:** Bis Montag, 8. Februar 2027
    (§ 44 Abs 1 HG). Ob der Mangel schwer genug ist, ist damit nicht gesagt. Wer die Frist ohne eigenes Verschulden
    versäumt, kann unter Umständen Wiedereinsetzung beantragen; das prüft das Modell nicht. -/
theorem frage_aufhebung_frist :
    antragsfristEnde44 ⟨2027, 1, 11⟩ = ⟨2027, 2, 8⟩ ∧
    antrag44Rechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by
  decide +kernel

open HG.Pruefungen in
/-- **Frage:** Kann ich eine an der Pädagogischen Hochschule positiv benotete Prüfung nach dem Studienabschluss noch verbessern? **Antwort:** Nein.
    Die Wiederholung ist längstens bis zum Abschluss des Studiums und bis zwölf Monate nach der Ablegung möglich
    (§ 43a Abs 1 HG). -/
theorem frage_nach_abschluss_ph (d : Datum) (h43 : Datum.lt d paragraf43aAb = false)
    (hab : Datum.lt d ⟨2027, 1, 15⟩ = false) :
    positiveWiederholbar ⟨⟨2027, 1, 15⟩, true, false⟩ d = some .nein :=
  wiederholung_ausgeschlossen _ _ h43 hab (Or.inl rfl)

open HG.Beitrag in
/-- **Frage:** Ich bin EU-Bürgerin oder EU-Bürger, mein Bachelorstudium (180 ECTS) dauert vorgesehen sechs Semester und
    ich bin an der Pädagogischen Hochschule im neunten. Fällt der Studienbeitrag an, wenn ich weder beurlaubt bin noch
    einen Erlassgrund habe? **Antwort:** Ja, 363,36 Euro je Semester. Mit Studienbeihilfe, einer Behinderung von
    mindestens 50 % oder einem anderen Grund des § 71 Abs 1 ist er zu erlassen, aber nur auf Antrag: bis 30. September
    (Wintersemester) bzw. 28. oder 29. Februar (Sommersemester), wenn die Hochschule nichts anderes regelt (§ 4 Abs 5
    Studienbeitragsverordnung). Beurlaubte zahlen nichts. Im achten Semester noch nicht:
    Der Beitrag fällt erst an, wenn die Studienzeit um mehr als zwei Semester überschritten ist (§ 69 Abs 1 HG). -/
theorem frage_neuntes_semester_ph :
    studienbeitrag ⟨2026, 10, 1⟩ .euEwr (.bachelorMaster 180) 9 = some 36336 ∧
    studienbeitrag ⟨2026, 10, 1⟩ .euEwr (.bachelorMaster 180) 8 = some 0 ∧
    stubeiFristEnde .erlassAntrag .winter 2026 = some ⟨2026, 9, 30⟩ ∧
    stubeiFristEnde .erlassAntrag .sommer 2027 = some ⟨2027, 2, 28⟩ := by decide

open HG.Beitrag in
/-- **Frage:** Ich war vom 1. März bis 1. Mai 2027 schwer krank. Wird mir an der Pädagogischen Hochschule der Studienbeitrag für dieses Semester
    erlassen? **Antwort:** Ja, wenn die Krankheit und die Hinderung nachgewiesen sind, ich unter § 69 Abs 1 falle und
    den Antrag rechtzeitig stelle: Es sind mehr als zwei Monate (§ 71 Abs 1 Z 6 HG). Den Antrag auf Erlass stellt man
    vor Semesterbeginn (für das Sommersemester 2027 bis 28. Februar 2027, hier also zu spät); weil der Grund erst
    später eintrat, beantragen Sie die Rückerstattung des bezahlten Beitrags bis 30. September 2027 (§ 4 Abs 5 und 7
    Studienbeitragsverordnung). Bis 30. April wären es genau zwei Monate und damit nicht genug nach Z 6 (offen, weil
    die Liste der Gründe nicht abschließend ist). -/
theorem frage_krankheit :
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein, some ⟨⟨2027, 3, 1⟩, ⟨2027, 5, 1⟩, .ja, .ja⟩, none, false⟩ = .ja ∧
    zuErlassen ⟨true, .euEwr, .nein, .nein, .nein, some ⟨⟨2027, 3, 1⟩, ⟨2027, 4, 30⟩, .ja, .ja⟩, none, false⟩ =
      .offen ∧
    erlassAntragRechtzeitig .keine .sommer 2027 ⟨2027, 5, 1⟩ = some .nein ∧
    rueckerstattungAntragRechtzeitig .sommer 2027 ⟨2027, 9, 30⟩ = some .ja := by decide +kernel

open HG.Beurlaubung in
/-- **Frage:** Ich studiere an der Pädagogischen Hochschule und werde während des Wintersemesters 2026/27 krank. Kann ich mich noch beurlauben lassen?
    **Antwort:** Ja, wenn die Krankheit unvorhergesehen und unabwendbar eintritt und am Studienfortschritt hindert
    (§ 58 Abs 1 Z 2 und Abs 2 HG). Für ein freiwilliges soziales Jahr geht das nach Semesterbeginn nicht. -/
theorem frage_krank_im_semester :
    rechtzeitig ⟨.erkrankung, .winter, 2026, ⟨2026, 11, 16⟩, .ja⟩ = .ja ∧
    rechtzeitig ⟨.freiwilligesSozialjahr, .winter, 2026, ⟨2026, 11, 16⟩, .ja⟩ = .nein := by decide +kernel

open HG.Beurlaubung in
/-- **Frage:** Meine Zulassung zum Bachelorstudium ist am 1. November 2026 erloschen, weil ich die
    Mindeststudienleistung nicht erbracht habe. Wann darf ich dasselbe Studium an derselben Hochschule wieder
    beginnen? **Antwort:** Offen: frühestens am 1. Oktober 2028, sicher ab 1. Oktober 2029 (§ 52 Abs 6 letzter Satz HG,
    Lesart). Das Gesetz sagt nicht, ob das laufende Studienjahr mitzählt. -/
theorem frage_wartezeit_ph :
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2029, 3, 1⟩ = .offen ∧
    gesperrtNachMindestleistung ⟨2026, 11, 1⟩ ⟨2029, 10, 1⟩ = .nein := by decide

open HG.Beurlaubung in
/-- **Frage:** Ich bin Lehrerin oder Lehrer, studiere an der Pädagogischen Hochschule im Bachelorstudium Sekundarstufe (Berufsbildung) im Fachbereich
    Soziales und kündige selbst zum 10. Dezember 2026. Erlischt meine Zulassung? **Antwort:** Ja, seit dem 3. Dezember
    2026 genügt jedes Ausscheiden außer dem Zeitablauf (§ 59 Abs 1 Z 9 HG), und zwar mit Ende des Semesters (bei
    vorzeitiger Auflösung nach § 34 Abs 3 VBG sofort). Das gilt nur für die in Z 9 genannten Studien. Bei einem
    Ausscheiden am 2. Dezember 2026 hätte die eigene Kündigung die Zulassung nicht gekostet. -/
theorem frage_kuendigung_ph :
    ausscheidenLoescht ⟨2026, 12, 10⟩ .eigeneKuendigung = some true ∧
    ausscheidenLoescht ⟨2026, 12, 2⟩ .eigeneKuendigung = some false := by decide

end AustrianLawLean.Fragen.PaedagogischeHochschuleStudium
