import AustrianLawLean.FSGDV.Codes2
import AustrianLawLean.FSGDV.ErsteHilfe6
import AustrianLawLean.FSGDV.Mopedpruefung11
import AustrianLawLean.FSGDV.Verkehrscoaching14
import AustrianLawLean.FSGPV.Pruefungsfahrzeug

/-!
# Fragen: Zahlencodes im Führerschein, Erste Hilfe, Mopedprüfung und Verkehrscoaching

Beispielfragen an die Module zur Führerscheingesetz-Durchführungsverordnung. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinCodes

open AustrianLawLean.FSGDV

/-! ## Zahlencodes -/

open Codes2 FSGPV.Pruefungsfahrzeug in
/-- **Frage:** In Ihrem österreichischen Führerschein steht der Code 78. Dürfen Sie in Österreich ein Auto mit Schaltgetriebe lenken?
    **Antwort:** Nein, der Code 78 erlaubt nur Fahrzeuge mit Automatikgetriebe. Die Einschränkung fällt weg, wenn Sie eine praktische Fahrprüfung auf einem Fahrzeug mit Schaltgetriebe bestehen. Beim Aufstieg auf die Motorradklasse A2 oder A genügt stattdessen die Ausbildung auf einem Schaltmotorrad. Für das Auto reicht eine Ausbildung allein nicht. -/
theorem frage_fsgdv_code78 :
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurAutomatik { fahrtMuster with automatik := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .nurAutomatik fahrtMuster = .nein ∧
    einschraenkungEntfaellt .B [.B] false = .ja ∧ einschraenkungEntfaellt .B [] true = .nein ∧ einschraenkungEntfaellt .A2 [] true = .ja := by
  decide

open Codes2 in
/-- **Frage:** In Ihrem österreichischen Führerschein steht der Code 68. Dürfen Sie in Österreich nach einem kleinen Bier noch Auto fahren?
    **Antwort:** Nein, der Code 68 bedeutet „Kein Alkohol“. Er erlaubt keinen Alkohol; die 0,5-Promille-Grenze reicht nicht. Was bei einem Verstoß droht, steht im Führerscheingesetz. -/
theorem frage_fsgdv_code68 :
    codeStehtEntgegen ⟨2026, 12, 28⟩ none .keinAlkohol { fahrtMuster with alkohol := true } = .ja := by
  decide

open Codes2 in
/-- **Frage:** Sie haben seit fünf Jahren Klasse B, sind nicht in der Probezeit und haben die sechs Einheiten gemacht. Bekommen Sie in Österreich auf Antrag den Code 111 für kleine Motorräder?
    **Antwort:** Ja, wenn mindestens eine der sechs Einheiten auf einem Motorrad mit höchstens 125 ccm und 11 kW stattgefunden hat. Den Code gibt es auf Antrag in einem neuen Führerschein. Die Berechtigung gilt nur in Österreich und in Staaten, die sie anerkennen. Mit 59 Monaten Klasse B reicht es noch nicht. -/
theorem frage_fsgdv_code111 :
    code111Einzutragen true true 60 false true = true ∧ code111Einzutragen true true 59 false true = false ∧ code111Einzutragen true true 60 true true = false := by
  decide

/-! ## Erste Hilfe -/

open ErsteHilfe6 in
/-- **Frage:** Sie haben beim Bundesheer die Sanitätsgrundausbildung abgeschlossen. Brauchen Sie in Österreich für den Führerschein noch eine Bescheinigung über den Erste-Hilfe-Kurs?
    **Antwort:** Nein, der Nachweis dieser Ausbildung ersetzt die Bescheinigung. Auch ein Grundlehrgang für Zivildienstleistende ersetzt sie. Eine Altersgrenze für den Nachweis ist nicht vorgesehen. -/
theorem frage_fsgdv_bundesheer :
    ersetztBescheinigung (some .bundesheerSanitaetsgrundausbildung) = .ja ∧ ersetztBescheinigung (some .zivildienstGrundlehrgang) = .ja := by
  decide

open ErsteHilfe6 in
/-- **Frage:** Können Sie in Österreich den ganzen Erste-Hilfe-Kurs für den Führerschein online machen?
    **Antwort:** Nein, ein E-Learning-Programm darf höchstens drei Stunden Theorie ersetzen. Die Übungen von mindestens drei Stunden sind praktisch, und insgesamt muss die Unterweisung mindestens sechs Stunden dauern. Das Programm muss alle wesentlichen Inhalte der Theorie behandeln, Ihre Identität prüfen, das Durcharbeiten festhalten und mit einem bestandenen Test enden. -/
theorem frage_fsgdv_online :
    elearningZulaessig ⟨2026, 12, 28⟩ 180 .ja true true true = .ja ∧ elearningZulaessig ⟨2026, 12, 28⟩ 181 .ja true true true = .nein ∧
    elearningZulaessig ⟨2026, 12, 28⟩ 180 .nein true true true = .nein ∧ umfangGenuegt ⟨2026, 12, 28⟩ 180 0 360 = .nein := by
  decide

/-! ## Mopedprüfung -/

open Mopedpruefung11 in
/-- **Frage:** Ihr Kind ist in Österreich am 1. März 2027 bei der Mopedprüfung durchgefallen. Darf es schon am 8. März wieder antreten?
    **Antwort:** Nein, eine Wiederholung ist frühestens in zwei Wochen möglich. Ab dem 15. März geht es. Bestanden ist die Prüfung, wenn mindestens 80 Prozent der Fragen richtig beantwortet sind. -/
theorem frage_fsgdv_moped :
    wiederholungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .nein ∧ wiederholungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    bestanden ⟨2027, 3, 1⟩ 16 20 = some .ja ∧ bestanden ⟨2027, 3, 1⟩ 15 20 = some .nein := by
  decide +kernel

/-! ## Verkehrscoaching -/

open Verkehrscoaching14 in
/-- **Frage:** Sie müssen in Österreich zum Verkehrscoaching. Kostet der Gruppenkurs mit vier Einheiten 132 Euro?
    **Antwort:** Ja, die Gebühr beträgt 33 Euro je Einheit und Person. Ein Einzelkurs kostet 66 Euro je Einheit und ist nur in begründeten Einzelfällen möglich. Kommt ein Dolmetscher dazu, zahlen die Teilnehmenden ihn zusätzlich. -/
theorem frage_fsgdv_kosten :
    gebuehr ⟨2026, 12, 28⟩ false 4 = some 132 ∧ gebuehr ⟨2026, 12, 28⟩ true 2 = some 132 ∧ dolmetschkostenTraegtTeilnehmer true true = true := by
  decide

open Verkehrscoaching14 in
/-- **Frage:** Sie gehen in Österreich beim Verkehrscoaching eine halbe Stunde früher. Bekommen Sie trotzdem die Kursbesuchsbestätigung?
    **Antwort:** Nein, die Bestätigung gibt es nur, wenn Sie während der gesamten Kursdauer anwesend waren. Außerdem müssen Sie ausreichend mitgearbeitet und die ganze Gebühr bezahlt haben. -/
theorem frage_fsgdv_frueher :
    bestaetigungAuszustellen false .ja true = .nein ∧ bestaetigungAuszustellen true .ja true = .ja := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinCodes
