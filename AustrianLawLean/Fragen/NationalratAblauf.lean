import AustrianLawLean.NRWO.Vorzugsstimmen
import AustrianLawLean.NRWO.Nachruecken
import AustrianLawLean.NRWO.Wahlkarte
import AustrianLawLean.NRWO.Wahlvorschlag

/-!
# Fragen: Nationalratswahl, Ablauf

Beispielfragen an die Module zur Wahlkarte, zu den Vorzugsstimmen, zum Nachrücken und zum Wahlvorschlag nach der
Nationalrats-Wahlordnung 1992. Die Antworten gelten im Modell (siehe Dateikopf der Module) für die heutige Fassung;
die Beispiele liegen 2024. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NationalratAblauf

open NRWO.Wahlkarte in
/-- **Frage:** Die Nationalratswahl ist am Sonntag, 29. September 2024. Kann ich am Freitag davor um 11 Uhr noch
    mündlich eine Wahlkarte beantragen?
    **Antwort:** Ja, mündlich geht es bis zum Freitag vor der Wahl um 12 Uhr. Telefonisch geht es nicht. Schriftlich
    hätte der Antrag bis Mittwoch, 25. September, einlangen müssen, außer eine bevollmächtigte Person kann die Karte
    persönlich übernehmen. -/
theorem frage_wahlkarte :
    antragRechtzeitig (AVG.Fristen.tagNr 2024 9 29) 0 .muendlich ⟨AVG.Fristen.tagNr 2024 9 27, 660⟩ false false =
      some true ∧
    antragRechtzeitig (AVG.Fristen.tagNr 2024 9 29) 0 .telefonisch ⟨AVG.Fristen.tagNr 2024 9 27, 660⟩ false false =
      some false ∧
    antragRechtzeitig (AVG.Fristen.tagNr 2024 9 29) 0 .schriftlich ⟨AVG.Fristen.tagNr 2024 9 26, 0⟩ false false =
      some false ∧
    antragRechtzeitig (AVG.Fristen.tagNr 2024 9 29) 0 .schriftlich ⟨AVG.Fristen.tagNr 2024 9 25, 0⟩ false false =
      some true := by decide

open NRWO.Wahlkarte in
/-- **Frage:** Ich habe meine Briefwahlkarte rechtzeitig zur Post gegeben, sie langt aber erst am Montag nach der Wahl
    ein. Zählt meine Stimme?
    **Antwort:** Nein. Die Karte muss spätestens am Wahltag um 17 Uhr bei der Bezirkswahlbehörde eingelangt oder in
    einem Wahllokal abgegeben worden sein; das Absenden genügt nicht. -/
theorem frage_briefwahl_post :
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag + 1, 540⟩ } = some true := by decide

open NRWO.Vorzugsstimmen in
/-- **Frage:** Meine Kandidatin steht auf der Liste im Regionalwahlkreis weit hinten. Ihre Partei bekommt dort 10 000
    Stimmen. Reichen 1 400 Vorzugsstimmen, damit sie vorgereiht wird?
    **Antwort:** Ja, 14 Prozent der Parteistimmen im Regionalwahlkreis genügen für die Vorreihung. Ob sie ein Mandat
    bekommt, hängt davon ab, wie viele Mandate die Partei dort hat und ob andere mehr Vorzugsstimmen haben. -/
theorem frage_vorzugsstimmen :
    schwelle (AVG.Fristen.tagNr 2024 9 29) .region 10000 1400 = some true ∧
    schwelle (AVG.Fristen.tagNr 2024 9 29) .region 10000 1399 = some false := by decide

open NRWO.Nachruecken NRWO.Vorzugsstimmen in
/-- **Frage:** Auf der Bundesliste hat der dritte Kandidat die meisten Vorzugsstimmen. Rückt er als Erster nach, wenn
    später ein Mandat dieser Liste frei wird?
    **Antwort:** Nein, nicht wegen der Vorzugsstimmen. Beim Nachrücken auf der Bundesliste zählt allein die
    Reihenfolge der Liste; die Vorzugsstimmen zählen nur bei der Vergabe nach der Wahl. Das Beispiel nimmt an, dass
    noch niemand von der Liste ein Mandat hat. -/
theorem frage_nachruecken_bund :
    berufen (AVG.Fristen.tagNr 2024 9 29) .bund 1000 [0, 0, 500] [] [] [] [] = some (some 0) := by decide

open NRWO.Wahlvorschlag in
/-- **Frage:** Wir wollen in Vorarlberg antreten und haben keine Abgeordneten. Reichen 100 Unterstützer auch in Wien?
    **Antwort:** Nein. In Vorarlberg sind es 100, in Wien 500, jeweils am Stichtag dort wahlberechtigt; dazu kommen in
    jedem Land 435 Euro in bar mit dem Wahlvorschlag. -/
theorem frage_unterstuetzung :
    erforderlich .wien = 500 ∧ erforderlich .vorarlberg = 100 ∧ kostenbeitragCent = 43500 := by decide

open NRWO.Wahlvorschlag in
/-- **Frage:** Jemand wurde wegen einer vorsätzlichen Tat aus dem Jahr 2020 zu sieben Monaten unbedingt verurteilt und
    hat die Strafe am 1. März 2024 verbüßt. Darf er bei der Wahl am 29. September 2024 kandidieren?
    **Antwort:** Ja, was den Ausschluss betrifft: Er endet sechs Monate nach der Vollstreckung, also Anfang September.
    Vorausgesetzt sind Staatsbürgerschaft, 18 Jahre und keine weitere Verurteilung. -/
theorem frage_kandidatur_nach_haft :
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 29⟩ = some false ∧
    waehlbar true 30 (ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 29⟩) = some true := by decide

end AustrianLawLean.Fragen.NationalratAblauf
