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
/-- **Frage:** Die Nationalratswahl ist am Sonntag, 29. September 2024. Können Sie am Freitag davor um 11 Uhr noch mündlich eine
    Wahlkarte beantragen? **Antwort:** Ja. Mündlich geht das bis zum Freitag vor der Wahl um 12 Uhr. -/
theorem frage_wahlkarte :
    antragRechtzeitig (AVG.Fristen.tagNr 2024 9 29) 0 .muendlich ⟨AVG.Fristen.tagNr 2024 9 27, 660⟩ false false =
      some true := by decide

open NRWO.Wahlkarte in
/-- **Frage:** Sie haben Ihre Briefwahlkarte rechtzeitig zur Post gegeben, sie langt aber erst am Montag nach der Wahl ein.
    Zählt Ihre Stimme? **Antwort:** Nein. Die Karte muss am Wahltag bis 17 Uhr eingelangt oder in einem Wahllokal abgegeben
    sein. -/
theorem frage_briefwahl_post :
    nichtig beispielWahltag { beispielKarte with eingelangt := ⟨beispielWahltag + 1, 540⟩ } = some true := by decide

open NRWO.Vorzugsstimmen in
/-- **Frage:** Ihre Kandidatin steht weit hinten auf der Liste im Regionalwahlkreis, und ihre Partei bekommt dort 10 000
    Stimmen. Reichen 1 400 Vorzugsstimmen für die Vorreihung? **Antwort:** Ja. Dafür genügen 14 Prozent der Parteistimmen im
    Regionalwahlkreis. -/
theorem nrwo_frage_vorzugsstimmen :
    schwelle (AVG.Fristen.tagNr 2024 9 29) .region 10000 1400 = some true ∧
    schwelle (AVG.Fristen.tagNr 2024 9 29) .region 10000 1399 = some false := by decide

open NRWO.Nachruecken NRWO.Vorzugsstimmen in
/-- **Frage:** Auf der Bundesliste Ihrer Partei hat die dritte Person mehr Vorzugsstimmen als die zweite, aber weniger als 7
    Prozent, und die erste hat ein Mandat. Nun wird ein weiteres Mandat der Liste frei. Rückt die dritte vor der zweiten nach?
    **Antwort:** Nein. Beim Nachrücken auf der Bundesliste zählt die Reihenfolge der Liste. -/
theorem frage_nachruecken_bund :
    berufen (AVG.Fristen.tagNr 2024 9 29) .bund 1000 [0, 0, 60] [0] [] [] [] [] = some (some 1) := by decide

open NRWO.Wahlvorschlag in
/-- **Frage:** Sie wollen in Wien antreten und haben keine Abgeordneten. Reichen Ihnen 100 Unterstützer?
    **Antwort:** Nein. In Wien sind es 500, jeweils am Stichtag dort wahlberechtigt. -/
theorem frage_unterstuetzung : erforderlich .wien = 500 ∧ genuegendUnterstuetzt .wien 0 100 = false := by decide

open NRWO.Wahlvorschlag in
/-- **Frage:** Sie wurden wegen einer vorsätzlichen Tat aus dem Jahr 2020 zu sieben Monaten unbedingt verurteilt und haben die
    Strafe am 1. März 2024 verbüßt. Können Sie bei der Wahl am 29. September 2024 kandidieren?
    **Antwort:** Nein. Es kommt auf den Stichtag 9. Juli an, und der Ausschluss endet erst sechs Monate nach der Vollstreckung.
    Anders ist es, wenn die Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen sind. -/
theorem frage_kandidatur_nach_haft :
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 7, 9⟩ = some true ∧
    waehlbar true 30 (ausschlussWaehlbarkeit beispielUrteil ⟨2024, 7, 9⟩) = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with rechtsfolgenAusgeschlossen := true } ⟨2024, 7, 9⟩ = some false := by decide

end AustrianLawLean.Fragen.NationalratAblauf
