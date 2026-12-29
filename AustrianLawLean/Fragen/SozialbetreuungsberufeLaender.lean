import AustrianLawLean.NOeSBG.Zulassung
import AustrianLawLean.SbgSBG.Zulassung

/-!
# Fragen: Sozialbetreuungsberufe in Niederösterreich und Salzburg

Beispielfragen an die Module `NOeSBG.Zulassung` und `SbgSBG.Zulassung`. Die Antworten gelten im Modell (Fassung am
29. Dezember 2026; Niederösterreich seit 22. August 2017, Salzburg seit 22. Juli 2025, vor diesen Daten `offen`).
Die Antworten gelten für das jeweilige Land; die Bezeichnungen sind die des Landesgesetzes.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialbetreuungsberufeLaender

open AustrianLawLean.Grundlagen.Wertung

/-- **Frage (Niederösterreich):** Darf eine Person, die am 1. März 2026 ihren 18. Geburtstag feiert, am 1. März 2026
    die Bezeichnung ‚Fach-Sozialbetreuerin‘ führen?
    **Antwort:** Nein. Nach § 17 Abs 2 Z 1 NÖ SBBG 2007 muss sie das 19. Lebensjahr vollendet haben. Das ist am
    1. März 2026 nicht der Fall. -/
theorem frage_noe_fach_mit_18 :
    AustrianLawLean.NOeSBG.darfFuehren .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨false, false, true⟩ .offen
      = .nein := by decide

/-- **Frage (Niederösterreich):** Ist eine Person nicht vertrauenswürdig, deren Verurteilung zu mehr als einem Jahr
    Freiheitsstrafe getilgt ist?
    **Antwort:** Nein. Nach § 18 Abs 4 Z 1 NÖ SBBG 2007 ist nicht vertrauenswürdig, wer wegen einer vorsätzlichen Tat zu mehr als einem Jahr Freiheitsstrafe verurteilt wurde, solange die Verurteilung nicht getilgt ist. Ist sie getilgt, fehlt diese Voraussetzung: Wegen dieser Verurteilung ist die Person nicht mehr vertrauensunwürdig. -/
theorem frage_noe_getilgt :
    AustrianLawLean.NOeSBG.nichtVertrauenswuerdig ⟨true, true, true⟩ .ja = .nein := by decide

/-- **Frage (Niederösterreich):** Darf eine 18-Jährige mit Heimhilfe-Ausbildung, gesundheitlicher Eignung und ohne
    Vorstrafe die Bezeichnung ‚Heimhelferin‘ führen?
    **Antwort:** Offen. § 17 Abs 1 NÖ SBBG 2007 nennt diese Bedingungen als notwendige. Ob sie hinreichend sind, sagt
    der Text nicht; das Modell gibt deshalb `offen`, nie `ja`. -/
theorem frage_noe_heimhelferin_offen :
    AustrianLawLean.NOeSBG.darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨false, false, true⟩ .offen
      = .offen := by decide

/-- **Frage (Salzburg):** Muss eine Diplom-Sozialbetreuerin in Salzburg Fortbildung absolvieren, und wie viel?
    **Antwort:** Ja, mindestens 32 Stunden innerhalb von zwei Jahren (§ 22 Abs 2 Z 2 Salzburger SBG). -/
theorem frage_sbg_fortbildung :
    AustrianLawLean.SbgSBG.fortbildungPflicht .diplom ⟨2026, 3, 1⟩ = some 32 := by decide

/-- **Frage (Salzburg):** Reicht in Salzburg für die Fach-Sozialbetreuerin das Alter von 18 Jahren?
    **Antwort:** Ja, für das Alter. Das Mindestalter beträgt in Salzburg seit 22. Juli 2025 einheitlich 18 Jahre
    (§ 23 Abs 2). Das Alter allein reicht aber nicht für die Bezeichnung: Qualifikationsnachweis, gesundheitliche Eignung und Vertrauenswürdigkeit verlangt das Gesetz ebenfalls (§ 23 Abs 1 Z 2 und 3). -/
theorem frage_sbg_alter_18 :
    AustrianLawLean.SbgSBG.altersErfuellt .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- **Frage (Salzburg):** Darf eine 18-Jährige mit Qualifikationsnachweis, gesundheitlicher Eignung, ohne Vorstrafe und ohne
    Untersagung die Bezeichnung ‚Fach-Sozialbetreuerin‘ führen?
    **Antwort:** Ja. Nach § 23 Abs 1 Salzburger SBG sind solche Personen dazu berechtigt. -/
theorem frage_sbg_fach_berechtigt :
    AustrianLawLean.SbgSBG.darfFuehren .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true false ⟨false, false, true⟩ .offen
      = .ja := by decide

/-- **Frage (Salzburg):** Kann die Geldstrafe 10 000 Euro erreichen, wenn jemand ohne Berechtigung eine Ausbildung anbietet?
    **Antwort:** Ja, das ist die Höchstgrenze (§ 26 Abs 1 Z 2). -/
theorem frage_sbg_strafe :
    AustrianLawLean.SbgSBG.hoechstbetragCent .ausbildung = 1000000 := by decide

end AustrianLawLean.Fragen.SozialbetreuungsberufeLaender
