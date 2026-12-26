import AustrianLawLean.VersVG.Geltung
import AustrianLawLean.VersVG.Unfall
import AustrianLawLean.VersVG.UnfallInvaliditaet

/-!
# Fragen: Private Unfallversicherung und alte Verträge

Beispielfragen zu `VersVG.Unfall`, `VersVG.UnfallInvaliditaet` und `VersVG.Geltung` (§§ 179 bis 192 VersVG).
Die Antworten gelten im Modell; Annahmen und offene Punkte stehen im Kopf dieser Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VersicherungUnfall

open AustrianLawLean.Grundlagen (Datum)

open VersVG.Unfall in
/-- **Frage:** Sie sind beim Sport gestolpert und haben sich verletzt. Ist das ein Unfall für Ihre private Unfallversicherung? **Antwort:** Meist ja. Was ein Unfall ist, steht in Ihrem Vertrag. Üblich ist: Etwas wirkt plötzlich von außen auf den Körper, und Sie verletzen sich dabei unfreiwillig. Langsame Abnützung zählt nicht. Den Unfall müssen Sie beweisen; zunächst reicht es, dass er naheliegt. -/
theorem frage_unfall_begriff :
    istUnfall ⟨.ja, .ja, .ja, .ja⟩ = .ja ∧ istUnfall ⟨.nein, .ja, .ja, .ja⟩ = .nein ∧ bewiesen true false false = true ∧ bewiesen true true false = false := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Nach einem Unfall bleibt ein Schaden zurück. Bis wann müssen Sie Geld dafür verlangen? **Antwort:** Das steht in Ihrem Vertrag, meist sind es 15 Monate ab dem Unfall. Bis dahin muss beim Versicherer auch der ärztliche Befund sein, wenn der Vertrag ihn verlangt. Danach bekommen Sie in der Regel nichts mehr, auch wenn der Schaden erst später auffiel. Ließ schon Ihre Unfallmeldung bleibende Schäden erkennen, muss der Versicherer Sie auf die Frist hinweisen. Tut er das nicht, kann er sich nicht auf sie berufen. -/
theorem frage_unfall_frist :
    rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 1⟩, false, false, false, false⟩ = .ja ∧ rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 2⟩, false, false, false, false⟩ = .nein ∧
    rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 2⟩, true, false, false, false⟩ = .ja := by decide +kernel

open VersVG.Unfall in
/-- **Frage:** Ihre Firma hat für alle eine Unfallversicherung abgeschlossen, und Sie hatten einen Unfall. Wem gehört das Geld? **Antwort:** Im Zweifel Ihnen. Zahlt der Versicherer an die Firma, muss sie das Geld an Sie weitergeben. Anders ist es nur, wenn sie die Versicherung eindeutig für sich selbst abgeschlossen hat und Sie schriftlich zugestimmt haben. -/
theorem frage_unfall_firma :
    rechnung false true .keineSchriftliche = some .fremde ∧ rechnung true true .keineSchriftliche = some .fremde ∧ rechnung true true .selbst = some .eigene ∧ VersVG.FremdeRechnung.weiterzugeben 5000000 0 = 5000000 := by decide

open VersVG.Unfall in
/-- **Frage:** Müssen Sie sich nach einem Unfall operieren lassen, damit die Versicherung zahlt? **Antwort:** Sie müssen für Ihre Heilung tun, was möglich und zumutbar ist. Eine riskante Operation gehört nicht dazu, ein einfacher Eingriff mit sehr guten Aussichten schon. Geld verlieren Sie dadurch meist nur, wenn der Vertrag das genau regelt. -/
theorem frage_unfall_operation :
    nachBehandlung .unzumutbaresUnterlassen true = .keine ∧ nachBehandlung .zumutbaresUnterlassen true = .nachVertrag ∧ nachBehandlung .zumutbaresUnterlassen false = .keine := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Ihre Unfallversicherung schätzt den bleibenden Schaden niedriger ein als Ihr Arzt. Wer entscheidet? **Antwort:** Sieht der Vertrag eine Ärztekommission vor und verlangt eine Seite sie, entscheiden zuerst die Ärzte. An ihr Ergebnis sind beide Seiten gebunden, außer es ist offensichtlich und erheblich falsch. Ob es überhaupt einen versicherten Unfall gab, entscheidet immer das Gericht. -/
theorem frage_unfall_aerzte :
    sperrtKlage .umfang true false (.dauert false false true) = .ja ∧ kommission .umfang (.feststellung .ordentlich false false) = .sachverstaendige ∧
    kommission .umfang (.feststellung .ordentlich true true) = .gericht ∧ kommission .versicherungsfall (.feststellung .ordentlich false false) = .gericht := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Ihr Knie war schon vor dem Unfall abgenützt. Darf die Unfallversicherung deshalb weniger zahlen? **Antwort:** Nur, wenn der Vertrag das vorsieht. Oft zählt eine frühere Krankheit erst ab einem Anteil von 25 Prozent. Den Anteil muss der Versicherer beweisen. -/
theorem frage_unfall_vorerkrankung :
    invaliditaetsleistung 10000000 20 20 (some 25) = 2000000 ∧ invaliditaetsleistung 10000000 20 30 (some 25) = 1400000 ∧ invaliditaetsleistung 10000000 20 30 none = 2000000 := by decide

open VersVG.Geltung in
/-- **Frage:** Sie haben vor April 1994 privat eine Versicherung auf Jahrzehnte abgeschlossen. Kommen Sie heraus? **Antwort:** Ja, zum Ende jeder Versicherungsperiode, meist ist das ein Jahr. Die Kündigung muss sechs Monate davor beim Versicherer sein. Endet die Periode am 31. Dezember, heißt das: bis 30. Juni. Der Versicherer darf unter Umständen etwas nachverlangen, weil Ihre Prämie wegen der langen Dauer niedriger war. -/
theorem frage_alter_vertrag :
    altvertragKuendbar true 600 ⟨1990, 5, 2⟩ ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .ja ∧ altvertragKuendbar true 600 ⟨1990, 5, 2⟩ ⟨2027, 12, 31⟩ ⟨2027, 7, 1⟩ = some .nein ∧
    nachzahlung ⟨1990, 5, 2⟩ (some 330000) 300000 = some 30000 := by decide +kernel

end AustrianLawLean.Fragen.VersicherungUnfall
