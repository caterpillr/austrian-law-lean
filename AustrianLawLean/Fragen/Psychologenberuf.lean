import AustrianLawLean.PsychG.Ausbildung
import AustrianLawLean.PsychG.Berufsliste
import AustrianLawLean.PsychG.Berufspflichten
import AustrianLawLean.PsychG.Strafen

/-!
# Fragen: Beruf der Gesundheitspsychologin und der Klinischen Psychologin

Beispielfragen an die Module `PsychG.Ausbildung`, `PsychG.Berufsliste`, `PsychG.Berufspflichten` und
`PsychG.Strafen` (Psychologengesetz 2013). Die Antworten gelten im Modell und unter den genannten Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Psychologenberuf

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Sie sind erwachsen und entscheidungsfähig. Ihre Mutter will Ihre Klinische Psychologin als Zeugin vor Gericht aussagen lassen und entbindet sie von der Schweigepflicht. Reicht das?
    **Antwort:** Nein. Solange Sie entscheidungsfähig sind, können nur Sie selbst die Psychologin entbinden. -/
theorem frage_entbindung_durch_mutter : entbindungWirksam false true = false := rfl

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Sie haben Ihrer Psychologin 2026 erzählt, dass Ihr Partner Sie schwer verletzt hat. Sie sind entscheidungsfähig und wollen ausdrücklich keine Anzeige, und es droht keine unmittelbare Gefahr. Muss die Psychologin trotzdem anzeigen?
    **Antwort:** Nein. Gegen Ihren ausdrücklichen Willen muss sie dann nicht anzeigen. Droht eine unmittelbare Gefahr, gilt diese Ausnahme nicht. -/
theorem frage_anzeige_gegen_willen :
    anzeigepflicht ⟨2026, 6, 1⟩ { musterAnzeige with gegenWillen := true } = .nein ∧
      anzeigepflicht ⟨2026, 6, 1⟩ { musterAnzeige with gegenWillen := true, unmittelbareGefahr := true } = .ja := by decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Sie wohnen weit weg, weshalb eine Sitzung aus der Ferne nötig ist. Sie und Ihre Klinische Psychologin sind einverstanden, und sie kann alle Berufspflichten, die Verschwiegenheit und die Barrierefreiheit einhalten. Darf sie die Sitzung 2026 nur per Telefon abhalten?
    **Antwort:** Offen. Eine Sitzung mit Ton und Bild wäre erlaubt. Ob auch ein Telefonat ohne Bild genügt, sagt das Gesetz nicht klar. -/
theorem frage_nur_telefon :
    onlineZulaessig ⟨2026, 6, 1⟩ .ja true .offen .ja = .offen ∧ onlineZulaessig ⟨2026, 6, 1⟩ .ja true .ja .ja = .ja := by
  decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Ihre selbständige Klinische Psychologin hat eine Haftpflichtversicherung über 999 999 Euro je Schadensfall. Reicht das?
    **Antwort:** Nein. Vorgeschrieben ist mindestens eine Million Euro je Versicherungsfall. -/
theorem frage_versicherungssumme : versicherungGenuegt ⟨99999900, none, false, true⟩ = false := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Sie haben alle Nachweise, sind aber noch nicht in die Liste der Klinischen Psychologinnen eingetragen. Dürfen Sie 2026 in Österreich schon selbständig als Klinische Psychologin arbeiten?
    **Antwort:** Nein. Sie müssen zuerst eingetragen sein. -/
theorem frage_vor_eintragung : berechtigtSelbstaendig ⟨2026, 3, 1⟩ musterNeu = .nein := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Sie haben 2026 auf Ihre Berechtigung als Klinische Psychologin verzichtet, und sie ruht. Dürfen Sie sich im Privaten weiter „Klinische Psychologin“ nennen, wenn Sie dazusagen, dass Sie den Beruf nicht ausüben?
    **Antwort:** Offen. Das Gesetz erlaubt das nach einem Verzicht. Es verweist dafür aber auf eine Stelle, die es seit 1. Jänner 2025 nicht mehr gibt. -/
theorem frage_titel_nach_verzicht :
    darfBezeichnung ⟨2026, 3, 1⟩ ⟨false, true, false, false, true, true⟩ = .offen ∧
      darfBezeichnung ⟨2026, 3, 1⟩ ⟨false, false, true, false, true, true⟩ = .ja := by decide

open AustrianLawLean.PsychG.Ausbildung in
/-- **Frage:** Sie haben die Ausbildung zur Gesundheitspsychologin nach Juli 2014 begonnen. Im Arbeitsverhältnis haben Sie 1 553 Stunden gearbeitet, davon 500 neben der Theorie und 300 mit Aufgaben im Team, dazu 100 Einheiten Supervision (30 einzeln) und 76 Einheiten Selbsterfahrung (40 einzeln). Reichen diese Zahlen für die praktische Ausbildung?
    **Antwort:** Ja, die Zahlen reichen. -/
theorem frage_praxis_gesundheit : praxisErfuellt .gesundheit musterPraxisGesundheit = true := by decide

open AustrianLawLean.PsychG.Strafen in
/-- **Frage:** Sie sind nicht berechtigt und erstellen 2026 einmal und nicht berufsmäßig ein klinisch-psychologisches Gutachten. Niemand wird schwer gefährdet, Sie sind nicht vorbestraft, und die Tat ist nicht gerichtlich strafbar. Kann das mehr als 5 000 Euro Strafe kosten?
    **Antwort:** Nein. Dafür sind höchstens 5 000 Euro vorgesehen. Wer die Psychologie ohne Berechtigung berufsmäßig ausübt, dem drohen bis zu 15 000 Euro. -/
theorem frage_gutachten_ohne_berechtigung :
    strafrahmen .diagnostikUndGutachten muster = some (.bisEuro 5000) ∧
      strafrahmen .unbefugteAusuebung muster = some (.bisEuro 15000) := by decide

end AustrianLawLean.Fragen.Psychologenberuf
