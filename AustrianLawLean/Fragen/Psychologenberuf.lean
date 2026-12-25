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
/-- **Frage:** Sie haben Ihrer Psychologin erzählt, dass Ihr Partner Sie schwer verletzt hat. Sie sind entscheidungsfähig und wollen ausdrücklich keine Anzeige. Muss die Psychologin trotzdem anzeigen?
    **Antwort:** Nein, solange keine unmittelbare Gefahr besteht. Droht eine unmittelbare Gefahr, gilt diese Ausnahme nicht. Die Antwort betrifft die Rechtslage seit 1. Jänner 2025. -/
theorem frage_anzeige_gegen_willen :
    anzeigepflicht ⟨2026, 6, 1⟩ { musterAnzeige with gegenWillen := true } = .nein := by decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Sie wohnen weit weg. Darf Ihre Klinische Psychologin die Sitzung nur per Telefon abhalten?
    **Antwort:** Offen. Eine Videositzung ist erlaubt, wenn sie notwendig ist, Sie beide einverstanden sind und die Berufspflichten gewahrt bleiben. Ob auch ein Telefonat ohne Bild genügt, sagt das Gesetz nicht klar. Angenommen ist, dass die Entfernung die Sitzung aus der Ferne notwendig macht. -/
theorem frage_nur_telefon : onlineZulaessig ⟨2026, 6, 1⟩ .ja true .offen .ja = .offen := by decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Ihre selbständige Klinische Psychologin hat eine Haftpflichtversicherung über 999 999 Euro je Schadensfall. Reicht das?
    **Antwort:** Nein. Vorgeschrieben ist mindestens eine Million Euro je Versicherungsfall. -/
theorem frage_versicherungssumme : versicherungGenuegt ⟨99999900, none, false, true⟩ = false := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Sie haben alle Nachweise, sind aber noch nicht in die Liste der Klinischen Psychologinnen eingetragen. Dürfen Sie 2026 schon selbständig arbeiten?
    **Antwort:** Nein. Sie müssen zuerst eingetragen sein. Für vorübergehende Arbeit aus dem Ausland gelten eigene Regeln, die hier nicht gemeint sind. -/
theorem frage_vor_eintragung : berechtigtSelbstaendig ⟨2026, 3, 1⟩ musterNeu = .nein := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Sie haben 2026 auf Ihre Berechtigung verzichtet, sie ruht. Dürfen Sie sich im Privaten weiter „Klinische Psychologin“ nennen, wenn Sie dazusagen, dass Sie den Beruf nicht ausüben?
    **Antwort:** Offen. Das Gesetz erlaubt das nach einem Verzicht, verweist dafür aber auf eine Bestimmung, die es seit 1. Jänner 2025 nicht mehr gibt. -/
theorem frage_titel_nach_verzicht : darfBezeichnung ⟨2026, 3, 1⟩ ⟨false, true, false, false, true, true⟩ = .offen := by decide

open AustrianLawLean.PsychG.Ausbildung in
/-- **Frage:** Sie haben in der Ausbildung zur Gesundheitspsychologin 1 553 Stunden gearbeitet, davon 500 neben der Theorie und 300 mit Aufgaben im Team. Dazu kommen 100 Einheiten Supervision (30 einzeln) und 76 Einheiten Selbsterfahrung (40 einzeln). Alles war im Arbeitsverhältnis. Reicht das als praktische Ausbildung?
    **Antwort:** Ja, was die Zahlen betrifft. Nicht geprüft ist, wie sich die Stunden auf die Tätigkeitsbereiche verteilen und wer Sie angeleitet hat. -/
theorem frage_praxis_gesundheit : praxisErfuellt .gesundheit musterPraxisGesundheit = true := by decide

open AustrianLawLean.PsychG.Strafen in
/-- **Frage:** Sie sind nicht berechtigt und erstellen 2026 einmal, nicht berufsmäßig, ein klinisch-psychologisches Gutachten. Kann das mehr als 5 000 Euro Strafe kosten?
    **Antwort:** Nein, wenn niemand schwer gefährdet wurde, Sie keine einschlägigen Vorstrafen haben und die Tat nicht gerichtlich strafbar ist. Wer das berufsmäßig macht, dem drohen bis zu 15 000 Euro. -/
theorem frage_gutachten_ohne_berechtigung :
    strafrahmen .diagnostikUndGutachten muster = some (.bisEuro 5000) := by decide

end AustrianLawLean.Fragen.Psychologenberuf
