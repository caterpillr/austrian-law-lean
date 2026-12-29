import AustrianLawLean.NOeSBG.Zulassung
import AustrianLawLean.SbgSBG.Zulassung

/-!
# Fragen: Sozialbetreuungsberufe in Niederösterreich und Salzburg

Beispielfragen an die Module `NOeSBG.Zulassung` und `SbgSBG.Zulassung`. Fassung am
29. Dezember 2026; Niederösterreich seit 22. August 2017, Salzburg seit 22. Juli 2025, vor diesen Daten offen.
Die Antworten gelten für das jeweilige Land; die Bezeichnungen sind die des Landesgesetzes.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialbetreuungsberufeLaender

open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie feiern am 1. März 2026 Ihren 18. Geburtstag. Dürfen Sie sich an diesem Tag in Niederösterreich
    ‚Fach-Sozialbetreuerin‘ nennen?
    **Antwort:** Nein. Dafür müssen Sie 19 Jahre alt sein (§ 17 Abs 2 NÖ Sozialbetreuungsberufegesetz). -/
theorem frage_noe_fach_mit_18 :
    AustrianLawLean.NOeSBG.darfFuehren .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨false, false, true⟩ .offen
      = .nein := by decide

/-- **Frage:** Sie wurden in Niederösterreich zu mehr als einem Jahr Freiheitsstrafe verurteilt, die Verurteilung ist getilgt. Sind Sie
    deshalb noch nicht vertrauenswürdig?
    **Antwort:** Nein. Nach der Tilgung zählt diese Verurteilung nicht mehr (§ 18 Abs 4 NÖ Sozialbetreuungsberufegesetz). -/
theorem frage_noe_getilgt :
    AustrianLawLean.NOeSBG.nichtVertrauenswuerdig ⟨true, true, true⟩ .ja = .nein := by decide

/-- **Frage:** Sie sind 18, haben die Heimhilfe-Ausbildung, sind gesund und unbescholten. Dürfen Sie sich in Niederösterreich
    ‚Heimhelferin‘ nennen?
    **Antwort:** Das ist offen. Das Gesetz nennt diese Bedingungen als nötig, sagt aber nicht, dass sie genügen (§ 17 Abs 1 NÖ
    Sozialbetreuungsberufegesetz). -/
theorem frage_noe_heimhelferin_offen :
    AustrianLawLean.NOeSBG.darfFuehren .heimhelfer ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true ⟨false, false, true⟩ .offen
      = .offen := by decide

/-- **Frage:** Sie sind Diplom-Sozialbetreuerin in Salzburg. Wie viel Fortbildung brauchen Sie?
    **Antwort:** Mindestens 32 Stunden in zwei Jahren (§ 22 Abs 2 Salzburger Sozialbetreuungsberufegesetz). -/
theorem frage_sbg_fortbildung :
    AustrianLawLean.SbgSBG.fortbildungPflicht .diplom ⟨2026, 3, 1⟩ = some 32 := by decide

/-- **Frage:** Reicht in Salzburg für die Fach-Sozialbetreuerin das Alter von 18 Jahren?
    **Antwort:** Ja, was das Alter betrifft. Seit 22. Juli 2025 gilt einheitlich 18 Jahre (§ 23 Abs 2). Sie brauchen außerdem die
    Ausbildung, gesundheitliche Eignung und Vertrauenswürdigkeit (§ 23 Abs 1). -/
theorem frage_sbg_alter_18 :
    AustrianLawLean.SbgSBG.altersErfuellt .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja := by decide

/-- **Frage:** Sie sind 18, haben die Qualifikation, sind gesund, unbescholten und es gibt keine Untersagung. Dürfen Sie sich in
    Salzburg ‚Fach-Sozialbetreuerin‘ nennen?
    **Antwort:** Ja. Wer diese Voraussetzungen erfüllt, ist dazu berechtigt (§ 23 Abs 1 Salzburger Sozialbetreuungsberufegesetz). -/
theorem frage_sbg_fach_berechtigt :
    AustrianLawLean.SbgSBG.darfFuehren .fach ⟨2008, 3, 1⟩ ⟨2026, 3, 1⟩ true false true false false ⟨false, false, true⟩ .offen
      = .ja := by decide

/-- **Frage:** Sie bieten in Salzburg ohne Berechtigung eine Ausbildung an. Kann die Strafe 10 000 Euro betragen?
    **Antwort:** Ja, das ist die Höchststrafe (§ 26 Abs 1 Salzburger Sozialbetreuungsberufegesetz). -/
theorem frage_sbg_strafe :
    AustrianLawLean.SbgSBG.hoechstbetragCent .ausbildung = 1000000 := by decide

end AustrianLawLean.Fragen.SozialbetreuungsberufeLaender
