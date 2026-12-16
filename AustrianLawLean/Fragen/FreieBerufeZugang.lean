import AustrianLawLean.TAeG.Berufsberechtigung
import AustrianLawLean.ZTG.Befugnis

/-!
# Fragen: Berufszugang der Tierärztinnen und Ziviltechniker

Beispielfragen an die Module `TAeG/Berufsberechtigung.lean` (Tierärztegesetz) und `ZTG/Befugnis.lean` (Ziviltechnikergesetz 2019).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FreieBerufeZugang

/-! ## Tierärztinnen und Tierärzte -/

open AustrianLawLean.TAeG.Berufsberechtigung in
/-- **Frage:** Ich habe mein Veterinärmedizin-Studium in Wien abgeschlossen, alle Nachweise liegen vor, aber die Kammer hat
    mich noch nicht in die Tierärzteliste eingetragen. Darf ich schon Tiere behandeln? **Antwort:** Nein. Ohne Eintragung
    besteht keine Befugnis (§ 5 Abs 1 Z 2 TÄG), auch dann nicht, wenn die Sprachkenntnis als Wertung nicht entschieden ist. Vor Erhalt des Tierärzteausweises darf der Beruf
    nicht aufgenommen werden (§ 9 Abs 5 TÄG). Ausnahmen für Universitätspersonal und Austauschprogramme (§ 5 Abs 3) sind nicht
    modelliert. -/
theorem frage_ohne_eintragung_nein :
    ergebnis { tierarztin with eingetragen := false } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with eingetragen := false } .offen = .nichtBefugt := by
  decide

open AustrianLawLean.TAeG.Berufsberechtigung in
/-- **Frage:** Meine Deutschkenntnisse reichen für den Alltag, aber ob sie für den Tierarztberuf „ausreichend“ sind, ist
    unklar. Darf ich nach meiner Eintragung den Beruf ausüben? **Antwort:** Offen. „Ausreichende Kenntnis der deutschen
    Sprache“ ist eine Wertung (§ 6 Abs 1 Z 3 TÄG), das Modell entscheidet sie nicht; bei allen übrigen Voraussetzungen und
    erfolgter Eintragung ergibt sich dann „offen“. -/
theorem frage_deutsch_offen :
    ergebnis tierarztin .offen = .offen := by
  decide

open AustrianLawLean.TAeG.Berufsberechtigung in
/-- **Frage:** Ich habe am 1. Dezember 2026 den Antrag auf Eintragung gestellt. Bis wann muss die Kammer entscheiden?
    **Antwort:** Längstens binnen drei Wochen (§ 9 Abs 4 TÄG): bis 22. Dezember 2026. Am 23. Dezember 2026 ist die Frist
    überschritten. Das Gesetz nennt dafür keine Folge; Rechtsbehelfe sind nicht modelliert. Die Wochen rechnet das Modell
    als 21 Tage (Lesart). -/
theorem frage_eintragung_drei_wochen :
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 22⟩ = true ∧
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ = false := by
  decide

/-! ## Ziviltechnikerinnen und Ziviltechniker -/

open AustrianLawLean.ZTG.Befugnis in
/-- **Frage:** Ich habe mein Studium abgeschlossen und arbeite seit vier Jahren in Teilzeit mit der halben Normalarbeitszeit.
    Reicht das für die Befugnis? **Antwort:** Die Praxis muss drei Jahre umfassen (§ 6 Abs 1 ZTG). Eine Teilzeit von 50 Prozent
    wird verhältnismäßig angerechnet: Vier Jahre zu 50 Prozent sind nur zwei Jahre, also nicht genug. Mit 72 Monaten zu
    50 Prozent (sechs Jahre) ist die Praxis erfüllt, mit 71 Monaten noch nicht. -/
theorem frage_teilzeit_sechs_jahre :
    praxisErfuellt [⟨72, 50, false, true⟩] = true ∧ praxisErfuellt [⟨48, 50, false, true⟩] = false := by
  decide

open AustrianLawLean.ZTG.Befugnis in
/-- **Frage:** Ich habe während meines Masterstudiums zwei Jahre voll gearbeitet und danach zwei Jahre. Zählen die zwei Jahre
    im Studium ganz? **Antwort:** Nein. Praxis im Masterstudium zählt höchstens zwölf Monate (§ 6 Abs 4 ZTG); Praxis in einem früheren Studienabschnitt zählt nach dem Wortlaut nicht (Lesart). Mit
    24 Monaten nach dem Studium (und zwölf angerechneten Monaten aus dem Studium) reicht es, mit 23 nicht. -/
theorem frage_studium_zwoelf_monate :
    praxisErfuellt [⟨24, 100, true, true⟩, ⟨23, 100, false, true⟩] = false ∧
    praxisErfuellt [⟨24, 100, true, true⟩, ⟨24, 100, false, true⟩] = true := by
  decide

end AustrianLawLean.Fragen.FreieBerufeZugang
