import AustrianLawLean.SchUG.Noten
import AustrianLawLean.SchUG.Jahresbeurteilung
import AustrianLawLean.SchUG.Zeugnisse
import AustrianLawLean.SchUG.Wiederholungspruefung

/-!
# Fragen: Noten, Zeugnis, Wiederholungsprüfung

Beispielfragen zum Schulunterrichtsgesetz: Schularbeiten, Frühwarnung, ausgezeichneter Erfolg, Wiederholungsprüfung, Semesterprüfung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulNoten

open AustrianLawLean.SchUG
open Grundlagen.Wertung.Wertung

/-- **Frage:** In der Klasse Ihres Sohnes wären 13 von 24 Mathematikschularbeiten „Nicht genügend“. Muss die Schule in Österreich die Schularbeit wiederholen? **Antwort:** Ja, einmal und mit neuen Aufgaben, weil mehr als die Hälfte negativ ist. Bei genau zwölf müsste sie es nicht. Für die Note zählt die bessere der beiden Arbeiten. -/
theorem frage_schularbeit_haelfte_negativ :
    Noten.wiederholen true false 24 13 = true ∧ Noten.wiederholen true false 24 12 = false ∧ Noten.zaehlt .nichtGenuegend .befriedigend = .befriedigend ∧
    Noten.zaehlt .befriedigend .nichtGenuegend = .befriedigend := by
  decide

/-- **Frage:** Ihre Tochter hat bei der Schularbeit im Oktober 2027 ein eingeschaltetes Handy griffbereit, benutzt es aber nicht. Wird die Schularbeit in Österreich trotzdem beurteilt? **Antwort:** Nein, wenn das Handy dort als Hilfsmittel taugt und nicht erlaubt war. Seit 1. September 2027 genügt es, dass so ein Gerät einsatzbereit ist. Davor wird nach dem Gesetz nur eine vorgetäuschte Leistung nicht beurteilt. -/
theorem frage_handy_bei_der_schularbeit :
    Noten.wirdBeurteilt ⟨2027, 10, 11⟩ ⟨nein, ja⟩ = nein ∧ Noten.wirdBeurteilt ⟨2027, 3, 15⟩ ⟨nein, ja⟩ = ja ∧ Noten.wirdBeurteilt ⟨2027, 3, 15⟩ ⟨ja, ja⟩ = nein := by
  decide

/-- **Frage:** Ihr Kind geht in Österreich in die erste Klasse Volksschule, und das Klassenforum hat beschlossen, dass es keine Noten gibt. Können Sie trotzdem ein Zeugnis mit Noten bekommen? **Antwort:** Ja. Verlangen Sie es im Bewertungsgespräch des ersten Semesters, so sieht es das Gesetz vor. Die schriftliche Information über die Lernsituation bekommen Sie zusätzlich. -/
theorem frage_volksschule_noten_verlangen :
    Noten.informationStattNoten .ersteSchulstufe (some 5) = true ∧ Noten.notenAufVerlangen true true = .ja ∧
    Zeugnisse.schulnachricht (.informationStattNoten true) = true ∧ Zeugnisse.jahreszeugnis (.informationStattNoten true) = ja := by
  decide

/-- **Frage:** Ihre Tochter hat in zwölf Pflichtfächern sieben Einser, vier Zweier und einen Dreier. Ist das in Österreich ein ausgezeichneter Erfolg? **Antwort:** Ja. Mindestens die Hälfte müssen Einser sein, der Rest Zweier. Jeder Dreier braucht einen Einser mehr als die Hälfte. Mit sechs Einsern und einem Dreier reicht es nur für den guten Erfolg. In der Volksschule gibt es diese Feststellungen nicht. -/
theorem frage_ausgezeichneter_erfolg :
    Zeugnisse.ausgezeichnet true (Zeugnisse.zeugnis 7 4 1) = true ∧ Zeugnisse.ausgezeichnet true (Zeugnisse.zeugnis 6 5 1) = false ∧
    Zeugnisse.guterErfolg true (Zeugnisse.zeugnis 6 5 1) = true ∧ Zeugnisse.ausgezeichnet false (Zeugnisse.zeugnis 12 0 0) = false := by
  decide

/-- **Frage:** Ihr Sohn ist 18 und geht noch in die Schule. In Mathematik droht ein Fünfer. Muss die Schule in Österreich Sie als Eltern verständigen? **Antwort:** Nein. Bei volljährigen Schülern muss sie ihn selbst verständigen. Solange er minderjährig ist, bekommen Sie die Frühwarnung. An einer Berufsschule muss sie auch der Lehrbetrieb bekommen. -/
theorem frage_fruehwarnung_volljaehrig :
    Zeugnisse.empfaenger .nichtGenuegendDroht .andere true = ⟨false, true, false⟩ ∧ Zeugnisse.empfaenger .nichtGenuegendDroht .andere false = ⟨true, false, false⟩ ∧
    (Zeugnisse.empfaenger .nichtGenuegendDroht (.berufsschule none) false).lehrbetrieb = true := by
  decide

/-- **Frage:** Ihre Tochter hat im Juni 2027 zwei Fünfer an einem Gymnasium in Tirol. Wann sind die Wiederholungsprüfungen? **Antwort:** Im Regelfall an den ersten beiden Schultagen, also am 13. und 14. September 2027. In Burgenland, Niederösterreich und Wien wäre es der 6. und 7. September. Die Schule kann beschließen, dass sie auch oder nur am Donnerstag und Freitag davor stattfinden. Fragen Sie deshalb vor dem Sommer nach dem genauen Termin. -/
theorem frage_wiederholungspruefung_wann :
    Wiederholungspruefung.zulassung .andere false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer] = .ja ∧
    Wiederholungspruefung.pruefungstage .tirol 2027 .keiner = [⟨2027, 9, 13⟩, ⟨2027, 9, 14⟩] ∧
    Wiederholungspruefung.pruefungstage .wien 2027 .keiner = [⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩] ∧
    Wiederholungspruefung.pruefungstage .tirol 2027 .nurVorher = [⟨2027, 9, 9⟩, ⟨2027, 9, 10⟩] := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat drei Fünfer im Jahreszeugnis. Darf er in Österreich zur Wiederholungsprüfung antreten? **Antwort:** Nein, im Regelfall sind höchstens zwei erlaubt. Eine Ausnahme gibt es, wenn er in eine andere Schulart wechseln will und nur ein oder zwei der Fünfer dem Wechsel im Weg stehen. Dann darf er in diesen Fächern antreten. -/
theorem frage_drei_fuenfer :
    Wiederholungspruefung.zulassung .andere false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer] = .zuVieleFuenfer ∧
    Wiederholungspruefung.zulassung .andere false true [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, { Wiederholungspruefung.beispielFuenfer with hindertUebertritt := false }] = .nurFuerUebertritt := by
  decide

/-- **Frage:** Ihre Tochter war lange krank und hat am Dienstag, 1. Juni 2027, die Nachtragsprüfung nicht bestanden. Bekommt sie in Österreich noch eine Chance? **Antwort:** Ja, wenn sie es spätestens am dritten Tag nach der Prüfung beantragt, hier also bis Freitag, 4. Juni. Die Schule muss sie dann innerhalb von zwei Wochen noch einmal antreten lassen. In einer semestrierten Oberstufe gibt es diese Wiederholung nicht. Eine Wiederholungsprüfung im Herbst ist nach einer Nachtragsprüfung ausgeschlossen. -/
theorem frage_nachtragspruefung_wiederholen :
    Jahresbeurteilung.wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ = ja ∧ Jahresbeurteilung.wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 5⟩ = nein ∧
    Jahresbeurteilung.wiederholungZuzulassen .semestrierteOberstufe ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ = nein ∧
    Wiederholungspruefung.fachMoeglich false .ja { Wiederholungspruefung.beispielFuenfer with ausNachtragspruefung := true } = nein := by
  decide +kernel

/-- **Frage:** Ihr Sohn ist in der semestrierten Oberstufe und bessert einen Fünfer mit einer sehr guten Semesterprüfung aus. Kann er in Österreich noch einen Einser bekommen? **Antwort:** Nein, höchstens ein „Befriedigend“. Ausgenommen ist, wer eine Nachtragsprüfung oder praktischen Unterricht ohne eigenes Verschulden versäumt hat. Besteht er die Semesterprüfung in einem Pflichtfach nicht, darf er sie einmal wiederholen. -/
theorem frage_semesterpruefung_note :
    Wiederholungspruefung.semesternote false .sehrGut = .befriedigend ∧ Wiederholungspruefung.semesternote true .sehrGut = .sehrGut ∧
    Wiederholungspruefung.Antritte.nochEiner ⟨true, 1, 0⟩ = true ∧ Wiederholungspruefung.Antritte.nochEiner ⟨true, 2, 0⟩ = false := by
  decide

/-- **Frage:** Ihre Tochter hat in der Maturaklasse im Frühjahr 2027 zwei Fünfer. Kann sie beide in Österreich noch vor der schriftlichen Matura ausbessern? **Antwort:** Ja, auf Antrag. Seit 3. Dezember 2026 geht das in zwei Pflichtfächern, vorher nur in einem. Die Prüfungen liegen zwischen der Beurteilungskonferenz und dem Beginn der Klausuren. Besteht sie nicht, kann sie auf Antrag zum Termin im Herbst noch einmal antreten. Führt die Schule die semestrierte Oberstufe, gelten die Regeln für Semesterprüfungen. -/
theorem frage_maturaklasse_zwei_fuenfer :
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 26⟩ true 2 = true ∧ Wiederholungspruefung.vorKlausurMoeglich ⟨2026, 4, 27⟩ true 2 = false ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 26⟩ true 3 = false := by
  decide

end AustrianLawLean.Fragen.SchulNoten
