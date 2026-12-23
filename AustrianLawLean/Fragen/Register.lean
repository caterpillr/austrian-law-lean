import AustrianLawLean.StRegG.Mitteilungen

/-!
# Fragen: Strafregister

Beispielfragen an das Modul `StRegG/Mitteilungen` (Strafregistergesetz 1968, § 7 und § 8 Abs 4). Die Antworten gelten im
Modell und für den 23. Dezember 2026: Die Annahmen stehen in jeder Frage, Tatsachen sind Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Register

/-! ## Strafregister -/

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Eine Person ist bedingt verurteilt. Die Landespolizeidirektion Wien erhält eine neue Verurteilung, und
    vorher ist zum Beispiel noch gar keine Entscheidung mitgeteilt worden. Muss das Gericht benachrichtigt werden?
    **Antwort:** Ja, die Landespolizeidirektion benachrichtigt das zuständige Gericht (§ 7 Satz 1). -/
theorem frage_benachrichtigung_neue_verurteilung :
    benachrichtigungPflicht ⟨2026, 12, 23⟩ true true [] = some true := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Wie vorige Frage, aber vorher wurde zu derselben Verurteilung (Annahme) die endgültige Nachsicht einer Strafe (lit f) mitgeteilt. Muss das Gericht
    benachrichtigt werden? **Antwort:** Nein, die Benachrichtigung unterbleibt, weil eine der Entscheidungen a, e, f, i, j oder l
    schon mitgeteilt ist (§ 7 Satz 1). -/
theorem frage_nachsicht_schon_mitgeteilt :
    benachrichtigungPflicht ⟨2026, 12, 23⟩ true true [.f] = some false := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Ein Antrag betrifft eine ausländische Verurteilung, kein Eintrag nach § 2 Abs 1 Z 9 (Annahme). Darüber kann nicht
    innerhalb von sechs Monaten nach dem Einlangen entschieden werden, und zwar aus Gründen, die nicht vom Antragsteller zu
    vertreten sind (Annahme); rechtskräftig ist noch nicht entschieden. Wird der Umstand des anhängigen Verfahrens im
    Strafregister vermerkt? **Antwort:** Ja, bis zur rechtskräftigen Entscheidung über den Antrag (§ 8 Abs 4). -/
theorem frage_vermerk_ausland_verzoegert :
    vermerkPflicht ⟨2026, 12, 23⟩ true .ja false true = .ja := by decide

open AustrianLawLean.StRegG.Mitteilungen in
/-- **Frage:** Ein Antrag betrifft eine inländische Verurteilung, darüber kann nicht innerhalb von sechs Monaten entschieden werden, aus
    Gründen, die nicht vom Antragsteller zu vertreten sind (Annahme). Gibt es einen Vermerk des anhängigen Verfahrens? **Antwort:** Nein, § 8 Abs 4 gilt
    nur für ausländische Verurteilungen und die sich darauf beziehenden Entscheidungen. -/
theorem frage_vermerk_inland_nein :
    vermerkPflicht ⟨2026, 12, 23⟩ false .ja false true = .nein := by decide

end AustrianLawLean.Fragen.Register
