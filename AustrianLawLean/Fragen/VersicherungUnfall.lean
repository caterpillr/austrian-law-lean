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
/-- **Frage:** Sie sind beim Sport gestolpert und haben sich verletzt. Ist das ein Unfall für Ihre private Unfallversicherung? **Antwort:** Meist ja. Was ein Unfall ist, steht in Österreich nicht im Gesetz, sondern in Ihrem Vertrag. Üblich ist: Etwas wirkt plötzlich von außen auf den Körper, und Sie verletzen sich dabei unfreiwillig. Langsame Abnützung zählt nicht. Den Unfall müssen Sie beweisen; zunächst reicht es, dass er naheliegt. -/
theorem frage_unfall_begriff :
    istUnfall ⟨.ja, .ja, .ja, .ja⟩ = .ja ∧ istUnfall ⟨.nein, .ja, .ja, .ja⟩ = .nein ∧ bewiesen true false false = true ∧ bewiesen true true false = false := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Nach einem Unfall bleibt ein Schaden zurück. Bis wann müssen Sie dafür von Ihrer privaten Unfallversicherung Geld verlangen? **Antwort:** Meist binnen 15 Monaten ab dem Unfall. Die Frist steht in Österreich nicht im Gesetz, sondern im Vertrag. Bis dahin muss beim Versicherer auch der ärztliche Befund sein, wenn der Vertrag ihn verlangt. Danach bekommen Sie in der Regel nichts mehr, auch wenn der Schaden erst später auffiel. Ließ schon Ihre Unfallmeldung bleibende Schäden erkennen, muss der Versicherer Sie auf die Frist hinweisen. Tut er das nicht, kann er sich nicht auf sie berufen. -/
theorem frage_unfall_frist :
    rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 1⟩, false, false, false, false⟩ = some .ja ∧ rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 2⟩, false, false, false, false⟩ = some .nein ∧
    rechtzeitigVerlangt ⟨⟨2025, 6, 1⟩, 15, ⟨2026, 9, 2⟩, true, false, false, false⟩ = some .ja := by decide +kernel

open VersVG.Unfall in
/-- **Frage:** Ihre Firma hat für alle eine Unfallversicherung abgeschlossen, und Sie hatten einen Unfall. Wem gehört das Geld? **Antwort:** In Österreich im Zweifel Ihnen. Zahlt der Versicherer an die Firma, muss sie das Geld an Sie weitergeben. Behalten darf sie es nur, wenn sie die Versicherung eindeutig für sich selbst abgeschlossen hat und Sie schriftlich zugestimmt haben. Fehlt in diesem Fall Ihre Zustimmung, ist der Vertrag nach dem Gesetz nicht gültig. Wem dann Geld zusteht, ist nicht entschieden. -/
theorem frage_unfall_firma :
    rechnung false true .keineSchriftliche = .wirksam .fremde ∧ empfaenger (.wirksam .fremde) none .unveraendert = some .versicherter ∧ VersVG.FremdeRechnung.weiterzugeben 5000000 0 = 5000000 ∧
    rechnung true true .selbst = .wirksam .eigene ∧ rechnung true true .keineSchriftliche = .ungueltig ∧ empfaenger .ungueltig none .unveraendert = some .offen := by decide

open VersVG.Unfall in
/-- **Frage:** Müssen Sie sich nach einem Unfall operieren lassen, damit Ihre private Unfallversicherung zahlt? **Antwort:** Nein, wenn die Operation riskant ist. Haben Sie die Versicherung selbst abgeschlossen, müssen Sie nach österreichischem Recht aber für Ihre Heilung tun, was möglich und zumutbar ist, auch einen einfachen Eingriff mit sehr guten Aussichten. Lehnen Sie so einen Eingriff ab, verlieren Sie meist nur dann Geld, wenn der Vertrag das genau regelt. Ohne so eine Regel kann es Ihnen schaden, wenn Sie etwas ganz Einfaches und Schmerzfreies ohne guten Grund ablehnen. -/
theorem frage_unfall_operation :
    nachBehandlung .unzumutbaresUnterlassen true = .keine ∧ nachBehandlung .zumutbaresUnterlassen true = .nachVertrag ∧ nachBehandlung .zumutbaresUnterlassen false = .keine ∧
    nachBehandlung .einfachstesUnterlassen false = .rechtsmissbrauchMoeglich := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Ihre Unfallversicherung schätzt den bleibenden Schaden niedriger ein als Ihr Arzt. Wer entscheidet? **Antwort:** Meist zuerst eine Kommission aus Ärzten, wenn Ihr Vertrag sie dafür vorsieht und eine Seite sie verlangt. An ihr Ergebnis sind nach österreichischem Recht beide Seiten gebunden, außer es ist offensichtlich und erheblich falsch. Steht im Vertrag nichts davon, entscheidet das Gericht. Ob es überhaupt einen versicherten Unfall gab, entscheidet in der Regel ebenfalls das Gericht. -/
theorem frage_unfall_aerzte :
    sperrtKlage .umfang true true false (.dauert false false true) = .ja ∧ kommission .umfang true (.feststellung .ordentlich false false) = .sachverstaendige ∧
    kommission .umfang true (.feststellung .ordentlich true true) = .gericht ∧ kommission .umfang false (.feststellung .ordentlich false false) = .gericht ∧
    kommission .versicherungsfall true (.feststellung .ordentlich false false) = .gericht := by decide

open VersVG.UnfallInvaliditaet in
/-- **Frage:** Ihr Knie war schon vor dem Unfall abgenützt. Darf die Unfallversicherung deshalb weniger zahlen? **Antwort:** Ja, aber nur, wenn der Vertrag das vorsieht. In Österreich ist das üblich. War das Knie schon vorher auf Dauer eingeschränkt, wird dieser Teil meist ganz abgezogen. Hat eine frühere Krankheit die Folgen des Unfalls nur verschlimmert, zählt das oft erst ab einem Anteil von 25 Prozent, und den Anteil muss der Versicherer beweisen. -/
theorem frage_unfall_vorerkrankung :
    invaliditaetsleistung 10000000 20 0 24 (some 25) = 2000000 ∧ invaliditaetsleistung 10000000 20 0 30 (some 25) = 1400000 ∧ invaliditaetsleistung 10000000 20 0 30 none = 2000000 ∧
    invaliditaetsleistung 10000000 20 5 0 (some 25) = 1500000 := by decide

open VersVG.Geltung in
/-- **Frage:** Sie haben vor April 1994 in Österreich privat eine Versicherung auf Jahrzehnte abgeschlossen. Kommen Sie heraus? **Antwort:** Ja, zum Ende jeder Versicherungsperiode, meist ist das ein Jahr. Die Kündigung muss sechs Monate davor beim Versicherer sein. Endet die Periode am 31. Dezember, heißt das: bis 30. Juni. Der Versicherer darf unter Umständen etwas nachverlangen, weil Ihre Prämie wegen der langen Dauer niedriger war. -/
theorem frage_versicherung_vor_1994 :
    altvertragKuendbar true 600 ⟨1990, 5, 2⟩ ⟨2027, 12, 31⟩ ⟨2027, 6, 30⟩ = some .ja ∧ altvertragKuendbar true 600 ⟨1990, 5, 2⟩ ⟨2027, 12, 31⟩ ⟨2027, 7, 1⟩ = some .nein ∧
    nachzahlung ⟨1990, 5, 2⟩ (some 330000) 300000 = some 30000 := by decide +kernel

end AustrianLawLean.Fragen.VersicherungUnfall
