import AustrianLawLean.BSchEG.Anspruch
import AustrianLawLean.BSchEG.Hoehe

/-!
# Fragen: Schlechtwetterentschädigung am Bau

Beispielfragen an die Module zum Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (`BSchEG/Anspruch.lean`,
`BSchEG/Hoehe.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schlechtwetter

/-! ## Schlechtwetterentschädigung am Bau -/

open BSchEG.Anspruch BSchEG.Hoehe in
/-- **Frage:** Ich bin Geselle bei einem Dachdeckerbetrieb, mein Stundenlohn beträgt 20 Euro. Am Dienstag, dem 9. Dezember 2025, regnet es so stark, dass die Arbeit eingestellt wird, und acht Arbeitsstunden fallen aus. Bekomme ich dafür 96 Euro Schlechtwetterentschädigung?
    **Antwort:** Ja. Die Schlechtwetterentschädigung beträgt 60 vH des Lohns, der ohne Ausfall gebührt hätte (§ 6 Abs 1 BSchEG), bei 20 Euro und acht Stunden also 96 Euro. Annahmen: Das Schlechtwetter ist nach § 3 festgestellt, ich bin kein Angestellter und nicht sonst ausgenommen (§ 2), der Ausfall ist mit Lohnausfall verbunden, und ich habe keine zumutbare andere Arbeit verweigert. -/
theorem frage_acht_stunden :
    pruefe { geltung := geltung .dachdecker false false, ausnahme := .nein, schlechtwetter := .ja, lohnausfall := true,
             tag := ⟨2025, 12, 9⟩, andereArbeitVerweigert := false, andereArbeitZumutbar := .nein,
             anwesenheitAngeordnetMin := none, unterkunftVorhanden := false, verblieben := false } = .anspruch ∧
    entschaedigung 2000 16 = 960000 := by decide

open BSchEG.Anspruch in
/-- **Frage:** Am Montag, dem 8. Dezember 2025 (Mariä Empfängnis), regnet es auf der Baustelle den ganzen Tag. Bekomme ich Schlechtwetterentschädigung?
    **Antwort:** Nein. Die Bestimmungen über die Schlechtwetterentschädigung gelten nicht für gesetzliche Feiertage (§ 5 Abs 4 BSchEG). Annahme (Lesart): Gesetzliche Feiertage sind die Feiertage des § 7 Abs 2 ARG; der 8. Dezember ist einer davon. Ob Schlechtwetter vorliegt, ist dafür gleichgültig. -/
theorem frage_feiertag :
    pruefe { geltung := geltung .hochTiefbau false false, ausnahme := .nein, schlechtwetter := .offen, lohnausfall := true,
             tag := ⟨2025, 12, 8⟩, andereArbeitVerweigert := false, andereArbeitZumutbar := .nein,
             anwesenheitAngeordnetMin := none, unterkunftVorhanden := false, verblieben := false } = .keinAnspruch .feiertag := by decide

open BSchEG.Hoehe in
/-- **Frage:** In diesem Schlechtwetterjahr (seit dem 1. November) wurden mir schon 319,5 Stunden entschädigt. Heute fallen vier Stunden aus. Bekomme ich alle vier Stunden entschädigt?
    **Antwort:** Nein, nur eine halbe Stunde. Ein Anspruch besteht für höchstens 320 ausfallende Arbeitsstunden in der Zeit vom 1. November bis 31. Oktober (§ 4 Abs 3 BSchEG); gerechnet in Halbstunden sind 639 von 640 verbraucht, also zählt von den acht Halbstunden eine. Das gilt für Baustellen im Inland; auf Baustellen im Ausland gilt die Grenze nicht (§ 4 Abs 4). -/
theorem frage_jahresgrenze :
    kappung true 639 8 = 1 ∧ kappung false 639 8 = 8 := by decide

open BSchEG.Hoehe in
/-- **Frage:** Mein Arbeitgeber hat mir 96 Euro Schlechtwetterentschädigung ausbezahlt. Bekommt er von der Urlaubs- und Abfertigungskasse mehr zurück, als er mir gezahlt hat?
    **Antwort:** Ja, 124,80 Euro. Rückerstattet werden die ausbezahlten Beträge zuzüglich eines Pauschbetrags von 30 vH als Abgeltung für die Sozialabgaben in der Zeit des Ausfalls (§ 8 BSchEG); 30 vH von 96 Euro sind 28,80 Euro. Voraussetzung ist ein Antrag innerhalb von drei Monaten nach Ablauf des Abrechnungszeitraums (§ 10 Abs 1). -/
theorem frage_erstattung :
    erstattung 2000 16 = 1248000 ∧ entschaedigung 2000 16 = 960000 ∧ 960000 < 1248000 := by decide

open BSchEG.Anspruch in
/-- **Frage:** Mein Chef ordnet an, dass ich bei Dauerregen vier Stunden auf der Baustelle warte, bis der Regen aufhört. Ich gehe nach Hause. Verliere ich damit den Anspruch auf Schlechtwetterentschädigung?
    **Antwort:** Nein. Der Arbeitgeber darf die Anwesenheit nur für nicht länger als drei Stunden im Tag und nur bei vorhandenen Unterkünften anordnen (§ 5 Abs 2 BSchEG); eine Anordnung von 240 Minuten ist nicht rechtmäßig. Bei einer Anordnung von genau drei Stunden (180 Minuten) mit Unterkunft wäre es anders: Wer dann geht, verliert den Anspruch. -/
theorem frage_anwesenheit :
    anordnungRechtmaessig 240 true = false ∧ anordnungRechtmaessig 180 true = true := by decide

end AustrianLawLean.Fragen.Schlechtwetter
