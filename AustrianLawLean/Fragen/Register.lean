import AustrianLawLean.StRegG.Mitteilungen

/-!
# Fragen: Strafregister

Beispielfragen an das Modul `StRegG/Mitteilungen` (Strafregistergesetz 1968, § 7 und § 8 Abs 4). Die Antworten gelten im
Modell und für den 23. Dezember 2026: Die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Register

/-! ## Strafregister -/

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Ich bin bedingt verurteilt und werde neuerlich verurteilt. Zur ersten Strafe wurde dem Strafregister bisher
    nichts Weiteres mitgeteilt. Erfährt das Gericht davon? **Antwort:** Ja. Die Landespolizeidirektion Wien führt das
    Strafregister. Wird ihr die neue Verurteilung mitgeteilt, benachrichtigt sie das zuständige Gericht (§ 7 Satz 1). -/
theorem frage_benachrichtigung_neue_verurteilung :
    benachrichtigungPflicht ⟨2026, 12, 23⟩ true true [] = some true := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Wie vorige Frage, aber dem Strafregister wurde schon mitgeteilt, dass die erste Strafe endgültig nachgesehen
    ist. Wird das Gericht trotzdem benachrichtigt? **Antwort:** Nein. Ist die endgültige Nachsicht schon mitgeteilt, unterbleibt
    die Benachrichtigung (§ 7 Satz 1 mit § 2 Abs 1 Z 4 lit f). Angenommen ist, dass die Mitteilung dieselbe Strafe betrifft. -/
theorem frage_nachsicht_schon_mitgeteilt :
    benachrichtigungPflicht ⟨2026, 12, 23⟩ true true [.f] = some false := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Im Strafregister steht eine ausländische Verurteilung, die ich für falsch halte. Mein Antrag ist seit mehr als
    sechs Monaten nicht entschieden, und daran bin ich nicht schuld. Sieht man im Register, dass ein Verfahren läuft?
    **Antwort:** Ja. Bis über den Antrag rechtskräftig entschieden ist, wird das laufende Verfahren im Strafregister vermerkt
    (§ 8 Abs 4). Den Antrag bringt man bei der Landespolizeidirektion Wien ein (§ 8 Abs 2). Angenommen ist, dass es nicht um
    einen Eintrag nach § 2 Abs 1 Z 9 geht. -/
theorem frage_vermerk_ausland_verzoegert :
    vermerkPflicht ⟨2026, 12, 23⟩ true .ja false true = .ja := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Wie vorige Frage, aber es geht um eine österreichische Verurteilung. Wird das laufende Verfahren vermerkt?
    **Antwort:** Nein. Der Vermerk ist nur für ausländische Verurteilungen und die sich darauf beziehenden Entscheidungen
    vorgesehen (§ 8 Abs 4). -/
theorem frage_vermerk_inland_nein :
    vermerkPflicht ⟨2026, 12, 23⟩ false .ja false true = .nein := by decide

end AustrianLawLean.Fragen.Register
