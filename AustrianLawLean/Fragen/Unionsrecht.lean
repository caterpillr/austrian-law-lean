import AustrianLawLean.Grundlagen.Unionsrecht

/-!
# Fragen: Unionsrecht

Beispielfragen an das Modul von AP 102. Die Antworten gelten im Modell (siehe Dateikopf des Moduls); ob eine Bestimmung
unbedingt und hinreichend genau ist und ob das nationale Recht eine richtlinienkonforme Auslegung zulässt, sind dabei
Parameter. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unionsrecht

/-! ## EU-Recht im Alltag: Verordnung und Richtlinie -/

open Grundlagen.Unionsrecht in
/-- **Frage:** Gilt die Datenschutz-Grundverordnung der EU in Österreich, ohne dass der Nationalrat dafür ein Gesetz beschlossen hat?
    **Antwort:** Ja, ab ihrem Geltungsbeginn am 25. Mai 2018: Eine Verordnung der EU „gilt unmittelbar in jedem Mitgliedstaat“
    (Art 288 Abs 2 AEUV, Art 99 Abs 2 DSGVO), auch gegenüber privaten Firmen. Davor galt sie noch nicht. Widerspricht ihr ein
    österreichisches Gesetz, geht sie vor (Anwendungsvorrang). -/
theorem frage_verordnung_gilt :
    wirkung dsgvo = .unmittelbar ∧ wirkung { dsgvo with stichtag := ⟨2018, 5, 24⟩ } = .nochNichtInGeltung ∧
    ergebnis { dsgvo with widerspruch := true } = .unionsrechtVerdraengt := by
  decide

open Grundlagen.Unionsrecht in
/-- **Frage:** Kann ich mich gegenüber meinem privaten Vermieter direkt auf eine EU-Richtlinie berufen, die Österreich nicht
    umgesetzt hat?
    **Antwort:** Nein, nicht unmittelbar: Eine Richtlinie wirkt nach Ablauf der Umsetzungsfrist nur gegenüber dem Staat, nicht
    unter Privaten (EuGH Marshall Rn 48, Faccini Dori Rn 20 und 24, Pfeiffer Rn 109). Das Gericht muss aber das österreichische
    Recht so weit wie möglich im Sinn der Richtlinie auslegen (Pfeiffer Rn 113 und 119). Geht das nach den Auslegungsmethoden nicht,
    bleibt das österreichische Recht anwendbar; ein Ersatz des Schadens vom Staat ist ein eigener Weg, den das Modell nicht
    behandelt. Eine Ausnahme kennt die Rechtsprechung für technische Vorschriften, die unter Verstoß gegen die
    Notifizierungspflicht der Richtlinie 83/189 erlassen wurden (Unilever Italia, C-443/98); das Modell bildet sie nicht ab. -/
theorem frage_richtlinie_privater_vermieter :
    wirkung richtliniePrivaterBsp = .richtlinieOhneWirkung .privaterGegner ∧
    ergebnis richtliniePrivaterBsp = .konformAusgelegt ∧
    ergebnis { richtliniePrivaterBsp with auslegungMoeglich := false } = .nationalesRechtBleibt := by
  decide

open Grundlagen.Unionsrecht in
/-- **Frage:** Kann ich mich auf eine nicht umgesetzte EU-Richtlinie berufen, wenn mein Gegner eine Behörde ist?
    **Antwort:** Ja, wenn die Umsetzungsfrist abgelaufen ist und die Bestimmung unbedingt und hinreichend genau ist: Gegenüber dem
    Staat darf sich der Einzelne auf die Richtlinie berufen, wenn der Staat sie nicht fristgemäß oder fehlerhaft umgesetzt hat
    (EuGH Ratti Rn 23 und 24, Marshall Rn 46). Am letzten Tag der Frist noch nicht, und eine nicht hinreichend genaue Bestimmung
    reicht nicht. Als „Staat“ zählt auch eine Einrichtung, die kraft staatlichen Rechtsakts unter staatlicher Aufsicht eine
    Dienstleistung im öffentlichen Interesse erbringt und dafür besondere Rechte hat (Foster, C-188/89 Rn 20; das Modell kennt
    diese Formel nur als hinreichende Bedingung). Lässt sich das nationale Recht im Sinn der Richtlinie auslegen, so geschieht
    das zuerst (Dominguez, C-282/10 Rn 23); `wirkung` allein sagt das nicht, `ergebnis` schon. -/
theorem frage_richtlinie_behoerde :
    wirkung richtlinieStaatBsp = .unmittelbar ∧
    wirkung { richtlinieStaatBsp with umsetzung := .fehlerhaft } = .unmittelbar ∧
    wirkung { richtlinieStaatBsp with stichtag := ⟨2013, 12, 13⟩ } = .richtlinieOhneWirkung .fristOffen ∧
    wirkung { richtlinieStaatBsp with hinreichend := false } = .richtlinieOhneWirkung .nichtHinreichend := by
  decide

open Grundlagen.Unionsrecht in
/-- **Frage:** Mein privater Arbeitgeber hat mich nie darauf hingewiesen, dass mein Urlaub verfallen kann. Kann ich mich auf die
    Arbeitszeit-Richtlinie der EU berufen, damit er nicht verjährt?
    **Antwort:** Nicht auf die Richtlinie allein, denn sie wirkt unter Privaten nicht unmittelbar (EuGH C-684/16 Rn 66 bis 68, dort
    zum Verfall des Urlaubs); das Gericht muss aber zuerst prüfen, ob sich das nationale Recht im Einklang mit ihr auslegen lässt
    (Tenor Nr 1). Das Recht auf bezahlten Jahresurlaub steht auch in Art 31 Abs 2 der Grundrechte-Charta, und der EuGH hat
    entschieden, dass das Gericht eine entgegenstehende nationale Regelung unangewendet lässt, wenn sie sich nicht im Einklang
    damit auslegen lässt (Rn 74, 75 und 81). Für die Verjährung nennt der EuGH Art 7 der Richtlinie und Art 31 Abs 2 der Charta
    gemeinsam (C-120/21, Tenor). Der OGH hat dem Arbeitnehmer in einem solchen Fall recht gegeben (8 ObA 23/23z); welchen Weg er
    dabei wählt, sagt der Entscheidungstext nicht (Rz 15 nennt Art 7 Abs 1 der Richtlinie). Im Modell ist angenommen, dass sich
    die Verjährungsregel nicht konform auslegen lässt (Parameter `auslegungMoeglich`). -/
theorem frage_urlaub_arbeitgeber :
    wirkung urlaubRichtlinie = .richtlinieOhneWirkung .privaterGegner ∧
    ergebnis urlaubRichtlinie = .nationalesRechtBleibt ∧
    chartaErgebnis true true true false = .unionsrechtVerdraengt := by
  decide

end AustrianLawLean.Fragen.Unionsrecht
