import AustrianLawLean.EuWO.Waehlerverzeichnis
import AustrianLawLean.EuWO.Wahlkarte
import AustrianLawLean.EuWO.Stimmzettel
import AustrianLawLean.EuWO.Nachruecken

/-!
# Fragen: Europawahl, Ablauf

Beispielfragen an die Module zum Wählerverzeichnis, zur Wahlkarte, zum Stimmzettel und zum Nachrücken nach der
Europawahlordnung. Die Antworten gelten im Modell (siehe Dateikopf der Module) für die Fassung ab 1. Jänner 2024.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EuropawahlAblauf

open EuWO.Waehlerverzeichnis in
/-- **Frage:** Die Wahl ist am Sonntag, 9. Juni 2024, der Stichtag war der 26. März 2024. In unserer kleinen Gemeinde
    wird angeschlagen und die Einsicht ins Wählerverzeichnis auf eine Woche verkürzt. Endet die Frist für
    Berichtigungsanträge dann früher als anderswo?
    **Antwort:** Nein. Beide Zeiträume enden am 30. Tag nach dem Stichtag, hier am 25. April; der verkürzte beginnt
    nur drei Tage später. -/
theorem frage_einsicht :
    einsichtszeitraum (AVG.Fristen.tagNr 2024 3 26) true true =
      some ⟨AVG.Fristen.tagNr 2024 4 19, AVG.Fristen.tagNr 2024 4 25⟩ ∧
    einsichtszeitraum (AVG.Fristen.tagNr 2024 3 26) true false =
      some ⟨AVG.Fristen.tagNr 2024 4 16, AVG.Fristen.tagNr 2024 4 25⟩ := by decide

open EuWO.Waehlerverzeichnis in
/-- **Frage:** Ich habe am Montag die Entscheidung über meinen Berichtigungsantrag zugestellt bekommen. Genügt es, wenn
    meine Beschwerde am Freitag derselben Woche bei der Gemeinde einlangt?
    **Antwort:** Ja, wenn die Beschwerde schriftlich ist. Sie muss binnen vier Tagen nach der Zustellung bei der
    Gemeinde einlangen, und Freitag ist der vierte Tag. Nur absenden reicht nicht, weil die Postlaufzeit mitzählt. Am
    besten geben Sie die Beschwerde selbst bei der Gemeinde ab. -/
theorem frage_beschwerde :
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 4 29) (AVG.Fristen.tagNr 2024 5 3) = true ∧
    beschwerdeZulaessig true false (AVG.Fristen.tagNr 2024 4 29) (AVG.Fristen.tagNr 2024 5 3) = false ∧
    beschwerdeZulaessig true true (AVG.Fristen.tagNr 2024 4 29) (AVG.Fristen.tagNr 2024 5 4) = false := by decide

open EuWO.Wahlkarte in
/-- **Frage:** Die Europawahl ist am Sonntag, 9. Juni 2024. Kann ich am Freitag, 7. Juni um 11 Uhr noch mündlich eine
    Wahlkarte beantragen?
    **Antwort:** Ja, mündlich geht es bis zum Freitag vor der Wahl um 12 Uhr. Gehen Sie persönlich zur Gemeinde und
    nehmen Sie einen Ausweis mit; telefonisch geht es nicht. Schriftlich hätte der Antrag schon bis Mittwoch, 5. Juni,
    eingehen müssen, außer jemand mit Vollmacht kann die Karte persönlich abholen. -/
theorem frage_wahlkarte_muendlich :
    antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 7) 660 .muendlich false false =
      some true ∧
    antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 7) 660 .telefonisch false false =
      some false ∧
    antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 6) 0 .schriftlich false false =
      some false ∧
    antragswegUndFrist (AVG.Fristen.tagNr 2024 6 9) 0 (AVG.Fristen.tagNr 2024 6 5) 0 .schriftlich false false =
      some true := by decide

open EuWO.Wahlkarte in
/-- **Frage:** Ich habe meine Briefwahlkarte am Freitag vor der Wahl zur Post gegeben, sie langt erst am Montag nach der
    Wahl bei der Bezirkswahlbehörde ein. Zählt meine Stimme?
    **Antwort:** Nein. Die Karte muss spätestens am Wahltag um 17 Uhr bei der Bezirkswahlbehörde eingelangt oder in
    einem Wahllokal abgegeben worden sein; das Absenden genügt nicht. Wenn die Post knapp wird, geben Sie die Karte am
    Wahltag selbst in einem Wahllokal oder bei der Bezirkswahlbehörde ab. -/
theorem frage_briefwahl_spaet :
    nichtig (AVG.Fristen.tagNr 2024 6 9) musterKarte (.bezirk (AVG.Fristen.tagNr 2024 6 10) 480) =
      some .ja := by decide

open EuWO.Wahlkarte in
/-- **Frage:** Meine Wahlkarte ist am Sonntag um 16 Uhr eingelangt, aber am Umschlag ist eine eingerissene Stelle. Ist
    die Stimme nichtig?
    **Antwort:** Offen. Es kommt darauf an, ob durch den Riss jemand das Kuvert mit dem Stimmzettel unbefugt
    herausnehmen oder hineinlegen hätte können. Das muss die Wahlbehörde beurteilen. Sonst hat die Karte nach Ihren
    Angaben keinen Mangel. -/
theorem frage_briefwahl_riss :
    nichtig (AVG.Fristen.tagNr 2024 6 9) { musterKarte with beschaedigung := .offen }
      (.bezirk (AVG.Fristen.tagNr 2024 6 9) 960) = some .offen := by decide

open EuWO.Stimmzettel in
/-- **Frage:** Ich habe eine Partei angekreuzt und als Vorzugsstimme den Namen einer Bewerberin einer anderen Partei
    geschrieben. Ist mein Stimmzettel ungültig?
    **Antwort:** Nein, er zählt für die angekreuzte Partei; nur die Vorzugsstimme gilt als nicht beigesetzt (§ 63 Abs
    3). -/
theorem frage_vorzugsstimme :
    pruefe { musterZettel with eintraege := [⟨2, 2, 5⟩] } = .gueltig 1 ∧
    vorzugsstimme { musterZettel with eintraege := [⟨2, 2, 5⟩] } = none := by decide

open EuWO.Stimmzettel in
/-- **Frage:** Ich habe nichts angekreuzt, sondern nur den Namen eines Bewerbers in die Zeile seiner Partei
    geschrieben. Zählt das als Stimme?
    **Antwort:** Ja, für seine Partei (§ 62 Abs 2); steht der Name in der Zeile einer anderen Partei, ist der
    Stimmzettel ungültig (§ 65 Abs 1 Z 6). -/
theorem frage_nur_name :
    pruefe { musterZettel with angezeichnet := [] } = .gueltig 1 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨1, 2, 2⟩] } = .ungueltig 6 := by decide

open EuWO.Nachruecken in
/-- **Frage:** Ich habe die Berufung auf ein frei gewordenes Mandat abgelehnt. Bin ich damit von der Liste gestrichen?
    **Antwort:** Nein, Sie bleiben in der Reihe (§ 81 Abs 3); erst wenn Sie ausdrücklich die Streichung verlangen
    (§ 81 Abs 4), werden Sie nicht mehr berufen. -/
theorem frage_ablehnung :
    nachrueckerReihe 1000 [10, 0, 60, 20] [] [] [] = [2, 0, 1, 3] ∧
    berufen 1000 [10, 0, 60, 20] [] [] [2] [] = some 0 ∧
    berufen 1000 [10, 0, 60, 20] [] [] [] [] = some 2 ∧
    berufen 1000 [10, 0, 60, 20] [] [2] [] [] = some 0 := by decide

end AustrianLawLean.Fragen.EuropawahlAblauf
