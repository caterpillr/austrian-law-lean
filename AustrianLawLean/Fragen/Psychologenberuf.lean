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
/-- **Frage:** Meine Mutter will meine Klinische Psychologin als Zeugin vor Gericht aussagen lassen und entbindet sie
    von der Schweigepflicht. Ich bin erwachsen und entscheidungsfähig. Reicht das?
    **Antwort:** Nein. Entbinden kann nach § 37 Abs 2 PlG nur die entscheidungsfähige Patientin selbst. -/
theorem frage_entbindung_durch_mutter : entbindungWirksam false true = false := rfl

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Ich habe meiner Psychologin erzählt, dass mich mein Partner schwer verletzt hat. Ich bin
    entscheidungsfähig und will ausdrücklich keine Anzeige, unmittelbare Gefahr besteht nicht. Muss sie trotzdem
    anzeigen?
    **Antwort:** Nein, unter diesen Annahmen (Verdacht auf schwere Körperverletzung durch eine gerichtlich strafbare
    Handlung, Tag nach dem 31. Dezember 2024). § 37 Abs 5 Z 1 PlG; droht eine unmittelbare Gefahr, fällt diese
    Ausnahme weg (`PsychG.Berufspflichten.gefahr_schlaegt_willen`). -/
theorem frage_anzeige_gegen_willen :
    anzeigepflicht ⟨2026, 6, 1⟩ { musterAnzeige with gegenWillen := true } = .nein := by decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Darf meine Klinische Psychologin die Sitzung nur per Telefon abhalten, weil ich weit weg wohne?
    **Antwort:** Offen. § 32a PlG erlaubt Leistungen „IT-gestützt (Informationstechnologie-gestützt) oder fernmündlich
    jeweils synchron audio- und videobasiert“. Ob auch das Telefonat ein Bild braucht, sagt der Text nicht klar. Mit Bild ist
    es erlaubt, wenn die übrigen Bedingungen erfüllt sind. Angenommen ist, dass die Entfernung die Notwendigkeit begründet,
    beide einverstanden und die Berufspflichten gewahrt sind. -/
theorem frage_nur_telefon : onlineZulaessig ⟨2026, 6, 1⟩ .ja true .offen .ja = .offen := by decide

open AustrianLawLean.PsychG.Berufspflichten in
/-- **Frage:** Meine Klinische Psychologin ist selbständig und hat eine Haftpflichtversicherung über 999 999 Euro je
    Schadensfall. Reicht das?
    **Antwort:** Nein. § 39 Abs 2 Z 1 PlG verlangt mindestens eine Million Euro je Versicherungsfall. -/
theorem frage_versicherungssumme : versicherungGenuegt ⟨99999900, none, false, true⟩ = false := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Ich habe alle Nachweise, bin aber noch nicht in die Liste der Klinischen Psychologinnen eingetragen. Darf
    ich schon selbständig arbeiten?
    **Antwort:** Nein. Die Eintragung ist selbst eine Voraussetzung (§ 25 Abs 1 Z 7 PlG); die übrigen Ziffern geben
    nur den Anspruch auf Eintragung. Die vorübergehende Ausübung ohne Eintragung aus dem Ausland (§§ 12h, 12j) ist
    hier nicht gemeint. Angenommen ist ein Tag im Jahr 2026 und dass die übrigen Voraussetzungen erfüllt
    sind. -/
theorem frage_vor_eintragung : berechtigtSelbstaendig ⟨2026, 3, 1⟩ musterNeu = .nein := by decide

open AustrianLawLean.PsychG.Berufsliste in
/-- **Frage:** Ich habe auf meine Berechtigung verzichtet (sie ruht). Darf ich mich im Privaten weiter „Klinische
    Psychologin“ nennen, mit dem Hinweis, dass ich nicht arbeite?
    **Antwort:** Offen. § 29 Abs 2 Z 1 PlG verweist für diesen Fall auf § 30 Abs 1 Z 3, den es seit 1. Jänner 2025
    nicht mehr gibt. -/
theorem frage_titel_nach_verzicht : darfBezeichnung ⟨2026, 3, 1⟩ ⟨false, true, false, false, true, true⟩ = .offen := by decide

open AustrianLawLean.PsychG.Ausbildung in
/-- **Frage:** Ich habe 500 Stunden Praxis neben der Theorie und insgesamt 1 553 Stunden Tätigkeit, 100 Einheiten
    Supervision (30 einzeln) und 76 Einheiten Selbsterfahrung (40 einzeln), alles im Arbeitsverhältnis, davon 300 Stunden Teamaufgaben. Reicht das als praktische Ausbildung in
    Gesundheitspsychologie?
    **Antwort:** Ja, was die Zahlen der §§ 8 und 15 PlG betrifft. Die Verteilung auf die Tätigkeitsbereiche und die
    anleitenden Personen prüft das Modell nicht. -/
theorem frage_praxis_gesundheit : praxisErfuellt .gesundheit musterPraxisGesundheit = true := by decide

open AustrianLawLean.PsychG.Strafen in
/-- **Frage:** Ich bin nicht berechtigt und erstelle einmal, nicht berufsmäßig, ein klinisch-psychologisches Gutachten.
    Drohen mir mehr als 5 000 Euro?
    **Antwort:** Nein, nach dem Modell unter diesen Annahmen: Tat 2026, niemand wird gefährdet, keine Vorstrafen, keine
    gerichtlich strafbare Handlung, keine Berechtigung nach anderen Vorschriften (§ 47 Abs 2 PlG). Berufsmäßige
    Ausübung wäre mit bis zu 15 000 Euro bedroht (Abs 1 Z 1). -/
theorem frage_gutachten_ohne_berechtigung :
    strafrahmen .diagnostikUndGutachten muster = some (.bisEuro 5000) := by decide

end AustrianLawLean.Fragen.Psychologenberuf
