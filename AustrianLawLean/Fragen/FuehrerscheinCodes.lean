import AustrianLawLean.FSGDV.Codes2
import AustrianLawLean.FSGDV.ErsteHilfe6
import AustrianLawLean.FSGDV.Mopedpruefung11
import AustrianLawLean.FSGDV.Verkehrscoaching14

/-!
# Fragen: Zahlencodes im Führerschein, Erste Hilfe, Mopedprüfung und Verkehrscoaching

Beispielfragen an die Module zur Führerscheingesetz-Durchführungsverordnung. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinCodes

open AustrianLawLean.FSGDV

/-! ## Zahlencodes -/

open Codes2 in
/-- **Frage:** In Ihrem österreichischen Führerschein steht der Code 78. Dürfen Sie in Österreich ein Auto mit Schaltgetriebe lenken?
    **Antwort:** Nein, Code 78 heißt „Nur Fahrzeuge mit Automatikgetriebe“ (§ 2 Abs 3 FSG-DV). Ein Automatikauto steht dem Code nicht entgegen. Wann die Einschränkung wieder wegfallen kann, regelt die FSG-DV nicht. -/
theorem frage_fsgdv_code78 :
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurAutomatik { fahrtMuster with automatik := false } = .ja ∧
    codeStehtEntgegen ⟨2026, 12, 28⟩ .nurAutomatik fahrtMuster = .nein := by
  decide

open Codes2 in
/-- **Frage:** In Ihrem österreichischen Führerschein steht der Code 68. Dürfen Sie in Österreich nach einem kleinen Bier noch Auto fahren?
    **Antwort:** Nein, Code 68 bedeutet „Kein Alkohol“ (§ 2 Abs 3 FSG-DV). Der Code gilt für jede Menge, die 0,5-Promille-Grenze hilft Ihnen dabei nicht. Die Strafe richtet sich nach dem Führerscheingesetz. -/
theorem frage_fsgdv_code68 :
    codeStehtEntgegen ⟨2026, 12, 28⟩ .keinAlkohol { fahrtMuster with alkohol := true } = .ja := by
  decide

open Codes2 in
/-- **Frage:** Sie haben seit fünf Jahren Klasse B, sind nicht in der Probezeit und haben die sechs Einheiten gemacht. Bekommen Sie in Österreich auf Antrag den Code 111 für kleine Motorräder?
    **Antwort:** Ja, nach dem Modell, wenn die Einheiten die Vorgaben des § 7 FSG-DV erfüllen, etwa mindestens eine auf höchstens 125 ccm und 11 kW. Der Code wird auf Antrag in einen neuen Führerschein eingetragen (§ 3 Abs 5 FSG-DV).
    Die Berechtigung gilt nur in Österreich und in Staaten, die sie anerkennen (§ 2 Abs 4 FSG). Mit nur 59 Monaten Klasse B reicht es noch nicht. -/
theorem frage_fsgdv_code111 :
    code111Einzutragen true true 60 false true = true ∧ code111Einzutragen true true 59 false true = false ∧ code111Einzutragen true true 60 true true = false := by
  decide

/-! ## Erste Hilfe -/

open ErsteHilfe6 in
/-- **Frage:** Sie haben beim Bundesheer die Sanitätsgrundausbildung abgeschlossen. Brauchen Sie in Österreich für den Führerschein noch eine Bescheinigung über den Erste-Hilfe-Kurs?
    **Antwort:** Nein, der Nachweis dieser Ausbildung ersetzt die Bescheinigung (§ 6 Abs 6 Z 6 FSG-DV). Auch ein Grundlehrgang für Zivildienstleistende ersetzt sie (Z 14). Eine Altersgrenze für den Nachweis nennt die Verordnung nicht. -/
theorem frage_fsgdv_bundesheer :
    ersetztBescheinigung (some .bundesheerSanitaetsgrundausbildung) = .ja ∧ ersetztBescheinigung (some .zivildienstGrundlehrgang) = .ja := by
  decide

open ErsteHilfe6 in
/-- **Frage:** Können Sie in Österreich den ganzen Erste-Hilfe-Kurs für den Führerschein online machen?
    **Antwort:** Nein, ein E-Learning-Programm darf nur höchstens drei Stunden Theorie ersetzen (§ 6 Abs 1a FSG-DV). Die Übungen von mindestens drei Stunden sind praktisch, und insgesamt muss die Unterweisung mindestens sechs Stunden dauern.
    Das Programm braucht eine Identifikation, eine Dokumentation und einen bestandenen Abschlusstest. -/
theorem frage_fsgdv_online :
    elearningZulaessig ⟨2026, 12, 28⟩ 180 true true true = .ja ∧ elearningZulaessig ⟨2026, 12, 28⟩ 181 true true true = .nein ∧
    umfangGenuegt ⟨2026, 12, 28⟩ 180 0 360 = .nein := by
  decide

/-! ## Mopedprüfung -/

open Mopedpruefung11 in
/-- **Frage:** Ihr Kind ist in Österreich am 1. März 2027 bei der Mopedprüfung durchgefallen. Darf es schon am 8. März wieder antreten?
    **Antwort:** Nein, eine Wiederholung ist frühestens in zwei Wochen möglich (§ 11 Abs 2 FSG-DV). Nach dem Modell geht es ab 15. März. Bestanden ist die Prüfung, wenn mindestens 80 Prozent der Fragen richtig sind. -/
theorem frage_fsgdv_moped :
    wiederholungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .nein ∧ wiederholungErlaubt ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja := by
  decide +kernel

/-! ## Verkehrscoaching -/

open Verkehrscoaching14 in
/-- **Frage:** Sie müssen in Österreich zum Verkehrscoaching. Kostet der Gruppenkurs mit vier Einheiten 132 Euro?
    **Antwort:** Ja, die Gebühr beträgt 33 Euro je Einheit und Teilnehmer (§ 15 Abs 6 FSG-DV). Ein Einzelkurs kostet 66 Euro je Einheit; er ist nur in begründeten Einzelfällen möglich. Zieht die Stelle einen Dolmetscher bei, zahlen die Teilnehmenden ihn zusätzlich. -/
theorem frage_fsgdv_kosten :
    gebuehr ⟨2026, 12, 28⟩ false 4 = some 132 ∧ gebuehr ⟨2026, 12, 28⟩ true 2 = some 132 ∧ dolmetschkostenTraegtTeilnehmer true true = true := by
  decide

open Verkehrscoaching14 in
/-- **Frage:** Sie gehen in Österreich beim Verkehrscoaching eine halbe Stunde früher. Bekommen Sie trotzdem die Kursbesuchsbestätigung?
    **Antwort:** Nein, die Bestätigung gibt es nur, wenn Sie während der gesamten Kursdauer anwesend waren (§ 15 Abs 5 FSG-DV). Außerdem müssen Sie ausreichend mitgearbeitet und die ganze Gebühr bezahlt haben. -/
theorem frage_fsgdv_frueher :
    bestaetigungAuszustellen false .ja true = .nein ∧ bestaetigungAuszustellen true .ja true = .ja := by
  decide

end AustrianLawLean.Fragen.FuehrerscheinCodes
