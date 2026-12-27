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

/-- **Frage:** Ihre Tochter hat bei der Schularbeit im Oktober 2027 ein eingeschaltetes Handy einsatzbereit dabei, benutzt es aber nicht. Wird die Schularbeit in Österreich trotzdem beurteilt? **Antwort:** Nein, wenn das Handy dort als Hilfsmittel taugt und nicht erlaubt war. Ab 1. September 2027 genügt es, dass man so ein Gerät einsatzbereit mitführt. Davor wird nach dem Gesetz nur eine vorgetäuschte Leistung nicht beurteilt. -/
theorem frage_handy_bei_der_schularbeit :
    Noten.wirdBeurteilt ⟨2027, 10, 11⟩ ⟨nein, ja⟩ = nein ∧ Noten.wirdBeurteilt ⟨2027, 3, 15⟩ ⟨nein, ja⟩ = ja ∧ Noten.wirdBeurteilt ⟨2027, 3, 15⟩ ⟨ja, ja⟩ = nein := by
  decide

/-- **Frage:** Ihr Kind geht in Österreich in die erste Klasse Volksschule, und das Klassenforum hat beschlossen, dass es keine Noten gibt. Können Sie trotzdem ein Zeugnis mit Noten bekommen? **Antwort:** Ja. Verlangen Sie es im Bewertungsgespräch des ersten Semesters, so sieht es das Gesetz vor. Die schriftliche Information über die Lernsituation bekommen Sie zusätzlich. -/
theorem frage_volksschule_noten_verlangen :
    Noten.informationStattNoten .ersteSchulstufe (some 5) = true ∧ Noten.notenAufVerlangen true true = .ja ∧
    Zeugnisse.schulnachricht (.informationStattNoten true) = true ∧ Zeugnisse.jahreszeugnis (.informationStattNoten true) = ja := by
  decide

/-- **Frage:** Ihre Tochter geht ins Gymnasium und hat in zwölf Pflichtfächern sieben Einser, vier Zweier und einen Dreier. Ist das in Österreich ein ausgezeichneter Erfolg? **Antwort:** Ja. Mindestens die Hälfte müssen Einser sein, der Rest Zweier, und jeder Dreier braucht einen Einser mehr als die Hälfte. Mit sechs Einsern und einem Dreier reicht es nur für den guten Erfolg. In der Mittelschule muss außerdem jedes Fach mit Leistungsniveaus nach dem höheren Niveau („Standard AHS“) beurteilt sein. In der Volksschule gibt es diese Feststellungen nicht. -/
theorem frage_ausgezeichneter_erfolg :
    Zeugnisse.ausgezeichnet true (Zeugnisse.zeugnis 7 4 1) = true ∧ Zeugnisse.ausgezeichnet true (Zeugnisse.zeugnis 6 5 1) = false ∧
    Zeugnisse.guterErfolg true (Zeugnisse.zeugnis 6 5 1) = true ∧ Zeugnisse.ausgezeichnet false (Zeugnisse.zeugnis 12 0 0) = false ∧
    Zeugnisse.ausgezeichnet true (⟨some .sehrGut, some false, false⟩ :: Zeugnisse.zeugnis 11 0 0) = false ∧
    Zeugnisse.ausgezeichnet true (⟨some .sehrGut, some true, false⟩ :: Zeugnisse.zeugnis 11 0 0) = true := by
  decide

/-- **Frage:** Ihr Sohn ist 18 und geht noch in die Schule. In Mathematik droht ein Fünfer. Muss die Schule in Österreich Sie als Eltern verständigen? **Antwort:** Nein. Bei volljährigen Schülern muss sie ihn selbst verständigen. Solange er minderjährig ist, bekommen Sie die Frühwarnung. An einer Berufsschule muss sie auch der Lehrbetrieb bekommen. -/
theorem frage_fruehwarnung_volljaehrig :
    Zeugnisse.empfaenger .nichtGenuegendDroht .andere true = ⟨false, true, false⟩ ∧ Zeugnisse.empfaenger .nichtGenuegendDroht .andere false = ⟨true, false, false⟩ ∧
    (Zeugnisse.empfaenger .nichtGenuegendDroht (.berufsschule none) false).lehrbetrieb = true := by
  decide

/-- **Frage:** Ihre Tochter hat im Juni 2027 in der 4. Klasse Gymnasium in Tirol zwei Fünfer. Wann sind die Wiederholungsprüfungen? **Antwort:** Im Regelfall an den ersten beiden Schultagen, also am 13. und 14. September 2027. In Burgenland, Niederösterreich und Wien wäre es der 6. und 7. September. Die Schule kann auch Donnerstag und Freitag davor festlegen, fragen Sie deshalb vor dem Sommer nach. Führt eine Schule die semestrierte Oberstufe, gibt es ab der 10. Schulstufe keine Wiederholungsprüfung, sondern auf Antrag eine Semesterprüfung. -/
theorem frage_wiederholungspruefung_wann :
    Wiederholungspruefung.zulassung .andere false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer] = .ja ∧
    Wiederholungspruefung.pruefungstage .tirol 2027 .keiner = [⟨2027, 9, 13⟩, ⟨2027, 9, 14⟩] ∧
    Wiederholungspruefung.pruefungstage .wien 2027 .keiner = [⟨2027, 9, 6⟩, ⟨2027, 9, 7⟩] ∧
    Wiederholungspruefung.pruefungstage .tirol 2027 .nurVorher = [⟨2027, 9, 9⟩, ⟨2027, 9, 10⟩] ∧
    Wiederholungspruefung.zulassung .semestrierteOberstufe false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer] = .nichtInDieserKlasse := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat drei Fünfer im Jahreszeugnis. Darf er in Österreich zur Wiederholungsprüfung antreten? **Antwort:** Meist nein, erlaubt sind höchstens zwei. In der Mittelschule zählt aber ein Fünfer im höheren Leistungsniveau („Standard AHS“) vor der letzten Klasse nicht mit. Antreten kann er auch, wenn nur ein oder zwei der Fünfer einem Schulwechsel oder dem Abschluss der 8. Schulstufe im Weg stehen, und zwar in diesen Fächern. -/
theorem frage_drei_fuenfer :
    Wiederholungspruefung.zulassung .andere false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer] = .zuVieleFuenfer ∧
    Wiederholungspruefung.zulassung .andere false true [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, { Wiederholungspruefung.beispielFuenfer with hindertUebertritt := false }] = .nurFuerUebertritt ∧
    Wiederholungspruefung.zulassung .andere false false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, { Wiederholungspruefung.beispielFuenfer with hoeheresNiveau := true }] = .ja := by
  decide

/-- **Frage:** Ihre Tochter war lange krank und hat am Dienstag, 1. Juni 2027, die Nachtragsprüfung nicht bestanden. Bekommt sie in Österreich noch eine Chance? **Antwort:** Ja, wenn sie es spätestens am dritten Tag nach der Prüfung beantragt, hier also bis Freitag, 4. Juni. Die Schule muss sie dann innerhalb von zwei Wochen noch einmal antreten lassen. In einer semestrierten Oberstufe gibt es diese Wiederholung nicht. Eine Wiederholungsprüfung im Herbst ist in diesem Fach ausgeschlossen, in anderen Fächern nicht. -/
theorem frage_nachtragspruefung_wiederholen :
    Jahresbeurteilung.wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ = ja ∧ Jahresbeurteilung.wiederholungZuzulassen .andere ⟨2027, 6, 1⟩ ⟨2027, 6, 5⟩ = nein ∧
    Jahresbeurteilung.wiederholungZuzulassen .semestrierteOberstufe ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ = nein ∧
    Jahresbeurteilung.wiederholungInZweiWochen ⟨2027, 6, 1⟩ ⟨2027, 6, 4⟩ ⟨2027, 6, 15⟩ = ja ∧ Wiederholungspruefung.fachMoeglich false .ja Wiederholungspruefung.beispielFuenfer = ja ∧
    Wiederholungspruefung.fachMoeglich false .ja { Wiederholungspruefung.beispielFuenfer with ausNachtragspruefung := true } = nein := by
  decide +kernel

/-- **Frage:** Ihr Sohn ist in der semestrierten Oberstufe und bessert einen Fünfer mit einer sehr guten Semesterprüfung aus. Kann er in Österreich noch einen Einser bekommen? **Antwort:** Nein, höchstens ein „Befriedigend“. Ausgenommen ist, wer eine Nachtragsprüfung oder praktischen Unterricht ohne eigenes Verschulden versäumt hat. Besteht er die Semesterprüfung in einem Pflichtfach nicht, darf er sie einmal wiederholen. -/
theorem frage_semesterpruefung_note :
    Wiederholungspruefung.semesternote false .sehrGut = .befriedigend ∧ Wiederholungspruefung.semesternote true .sehrGut = .sehrGut ∧
    Wiederholungspruefung.Antritte.nochEiner ⟨true, 1, 0⟩ = ja ∧ Wiederholungspruefung.Antritte.nochEiner ⟨true, 2, 0⟩ = nein := by
  decide

/-- **Frage:** Ihre Tochter hat in der Maturaklasse im Frühjahr 2027 zwei Fünfer. Kann sie beide in Österreich noch vor der schriftlichen Matura ausbessern? **Antwort:** Ja, auf Antrag, wenn die Schule nicht die semestrierte Oberstufe führt; dort gelten die Regeln für Semesterprüfungen. Seit 3. Dezember 2026 geht das in zwei Pflichtfächern, vorher nur in einem. Bei drei Fünfern geht es meist gar nicht. Die Prüfungen liegen zwischen der Beurteilungskonferenz und dem Beginn der Klausuren. Besteht sie nicht, kann sie auf Antrag zum Termin im Herbst noch einmal antreten. -/
theorem frage_maturaklasse_zwei_fuenfer :
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 26⟩ true .ja true 2 = ja ∧ Wiederholungspruefung.vorKlausurMoeglich ⟨2026, 4, 27⟩ true .ja true 2 = nein ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 26⟩ true (Wiederholungspruefung.zulassung .andere true false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer]) true 2 = nein ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 26⟩ true (Wiederholungspruefung.zulassung .semestrierteOberstufe true false [Wiederholungspruefung.beispielFuenfer, Wiederholungspruefung.beispielFuenfer]) true 2 = nein ∧
    Wiederholungspruefung.zweiterVersuchImHerbst true false true = true := by
  decide

end AustrianLawLean.Fragen.SchulNoten
