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
    mich noch nicht in die Tierärzteliste eingetragen; ich war vor dem 1. Juni 2021 nicht berechtigt. Darf ich schon Tiere behandeln? **Antwort:** Nein. Ohne Eintragung
    besteht keine Befugnis (§ 5 Abs 1 Z 2 TÄG), auch dann nicht, wenn die Sprachkenntnis als Wertung nicht entschieden ist. Auch vor Erhalt des Tierärzteausweises darf der Beruf
    nicht aufgenommen werden (§ 9 Abs 5 TÄG). Ausnahmen für Universitätspersonal und Austauschprogramme (§ 5 Abs 3) sind nicht
    modelliert. -/
theorem frage_ohne_eintragung_nein :
    ergebnis { tierarztin with eingetragen := false } .ja = .nichtBefugt ∧
    ergebnis { tierarztin with eingetragen := false } .offen = .nichtBefugt ∧
    ergebnis { tierarztin with ausweisErhalten := false } .ja = .nichtBefugt := by
  decide

open AustrianLawLean.TAeG.Berufsberechtigung in
/-- **Frage:** Meine Deutschkenntnisse reichen für den Alltag, aber ob sie für den Tierarztberuf „ausreichend“ sind, ist
    unklar. Alle anderen Erfordernisse erfülle ich. Werde ich in die Tierärzteliste eingetragen? **Antwort:** Offen. „Ausreichende Kenntnis der deutschen
    Sprache“ ist eine Wertung (§ 6 Abs 1 Z 3 TÄG), das Modell entscheidet sie nicht. -/
theorem frage_deutsch_offen :
    eintragungErfordernisse { tierarztin with eingetragen := false } .offen = .offen := by
  decide

open AustrianLawLean.TAeG.Berufsberechtigung in
/-- **Frage:** Ich habe am 1. Dezember 2026 den Antrag auf Eintragung gestellt. Bis wann muss die Kammer entscheiden?
    **Antwort:** Längstens binnen drei Wochen (§ 9 Abs 4 TÄG): bis Dienstag, 22. Dezember 2026. Am 23. Dezember ist die
    Frist überschritten. Das Gesetz nennt dafür keine Folge. Die Wochen rechnet das Modell als 21 Tage (Lesart). -/
theorem frage_eintragung_drei_wochen :
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 22⟩ = .ja ∧
    eintragungRechtzeitig ⟨2026, 12, 1⟩ ⟨2026, 12, 23⟩ = .nein := by
  decide +kernel

/-! ## Ziviltechnikerinnen und Ziviltechniker -/

open AustrianLawLean.ZTG.Befugnis in
/-- **Frage:** Ich habe mein Studium abgeschlossen und arbeite seit vier Jahren in Teilzeit mit der halben Normalarbeitszeit.
    Reicht das für die Befugnis? **Antwort:** Nein, schon die Praxis reicht nicht. Sie muss drei Jahre umfassen (§ 6 Abs 1 ZTG). Eine Teilzeit von 50 Prozent
    wird verhältnismäßig angerechnet: Vier Jahre zu 50 Prozent sind nur zwei Jahre, also nicht genug. Mit 72 Monaten zu
    50 Prozent (sechs Jahre) ist die Praxis erfüllt; die übrigen Voraussetzungen des § 6 kommen dazu. -/
theorem frage_teilzeit_sechs_jahre :
    praxisErfuellt [⟨72, 50, false, true, false⟩] = .ja ∧ praxisErfuellt [⟨48, 50, false, true, false⟩] = .nein := by
  decide

open AustrianLawLean.ZTG.Befugnis in
/-- **Frage:** Ich habe während meines Masterstudiums zwei Jahre voll gearbeitet und danach zwei Jahre. Zählen die zwei Jahre
    im Studium ganz? **Antwort:** Nein. Praxis im Masterstudium zählt höchstens zwölf Monate (§ 6 Abs 4 ZTG). Dass Praxis aus einem früheren Studienabschnitt gar nicht zählt, ist eine Lesart (Schluss aus Abs 1 und Abs 4). Mit
    24 Monaten nach dem Studium (und zwölf angerechneten Monaten aus dem Studium) reicht es, mit 23 nicht. -/
theorem frage_studium_zwoelf_monate :
    praxisErfuellt [⟨24, 100, true, true, false⟩, ⟨23, 100, false, true, false⟩] = .nein ∧
    praxisErfuellt [⟨24, 100, true, true, false⟩, ⟨24, 100, false, true, false⟩] = .ja := by
  decide

end AustrianLawLean.Fragen.FreieBerufeZugang
