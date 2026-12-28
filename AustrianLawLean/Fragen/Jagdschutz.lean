import AustrianLawLean.StmkJagdG.Jagdschutz
import AustrianLawLean.StmkJagdG.Strafen
import AustrianLawLean.TirJagdG.Jagdschutz
import AustrianLawLean.TirJagdG.Strafen
import AustrianLawLean.VbgJagdG.Jagdschutz
import AustrianLawLean.VbgJagdG.Strafen

/-!
# Fragen: Jagdschutz und Verwaltungsstrafen in der Steiermark, in Tirol und in Vorarlberg

Beispielfragen an die Module `Jagdschutz` und `Strafen` der drei Jagdgesetze. Die Antworten gelten mit den in den Dateiköpfen
genannten Annahmen und nur ab den dort genannten Geltungstagen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Jagdschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Steiermark -/

open StmkJagdG.Jagdschutz in
/-- **Frage:** Ein steirisches Jagdgebiet hat genau 2 500 Hektar. Soll dort tunlichst ein Berufsjäger bestellt werden?
    **Antwort:** Nein. Das Gesetz nennt erst ein Ausmaß von mehr als 2 500 Hektar. -/
theorem frage_stmk_berufsjaeger : berufsjaegerTunlichst 2500 ⟨2026, 1, 1⟩ = some false := by decide +kernel

open StmkJagdG.Strafen in
/-- **Frage:** Jemand hat im Jahr 2026 gegen das steirische Jagdgesetz verstoßen. Ist eine Geldstrafe von 2 200 Euro noch im
    Rahmen?
    **Antwort:** Ja. 2 200 Euro sind der Höchstbetrag, 2 201 Euro wären darüber. -/
theorem frage_jagd_stmk_strafe :
    geldstrafeImRahmen 2200 ⟨2026, 3, 1⟩ = some true ∧ geldstrafeImRahmen 2201 ⟨2026, 3, 1⟩ = some false := by decide +kernel

/-! ## Tirol -/

open TirJagdG.Jagdschutz in
/-- **Frage:** Ein Tiroler Jagdgebiet hat 2 500 Hektar, davon 1 500 Hektar Wald. Muss ein Berufsjäger bestellt werden?
    **Antwort:** Ja. Über 2 000 Hektar mit mindestens 1 500 Hektar Wald besteht die Pflicht, sofern die Behörde nicht davon
    absieht. -/
theorem frage_tirol_berufsjaeger : berufsjaegerPflicht 2500 1500 false ⟨2026, 1, 1⟩ = some true := by decide +kernel

open TirJagdG.Strafen in
/-- **Frage:** Eine Übertretung nach § 70 Abs 1 des Tiroler Jagdgesetzes geschieht am 1. Mai 2026. Ist eine Geldstrafe von
    6 000 Euro zulässig?
    **Antwort:** Ja, das ist der Höchstbetrag dieses Absatzes. -/
theorem frage_tirol_strafe : imRahmen .abs1 6000 ⟨2026, 5, 1⟩ = some true := by decide +kernel

/-! ## Vorarlberg -/

open VbgJagdG.Jagdschutz in
/-- **Frage:** Ein Vorarlberger Jagdschutzorgan, das kein Berufsjäger ist, soll 2 000 Hektar betreuen, und es fällt viel Arbeit an. Darf das
    sein?
    **Antwort:** Nein. Über 1 800 Hektar braucht es einen Berufsjäger, außer die Aufgaben sind gering. -/
theorem frage_jagd_vbg_flaeche : flaecheZulaessig 2000 false false ⟨2026, 1, 1⟩ = some false := by decide +kernel

open VbgJagdG.Jagdschutz in
/-- **Frage:** Die Vorarlberger Jagdschutzprüfung wurde zweimal nicht bestanden. Darf sie nach dem ersten Wiederholungstermin am 10. Mai 2025
    schon am 9. Mai 2026 noch einmal abgelegt werden?
    **Antwort:** Nein. Zwischen den beiden Wiederholungen liegt mindestens ein Jahr. -/
theorem frage_vbg_wiederholung :
    wiederholungZulaessig 2 (some ⟨2025, 5, 10⟩) ⟨2026, 5, 9⟩ = some false := by decide +kernel

open VbgJagdG.Jagdschutz in
/-- **Frage:** Jemand erfüllt in Vorarlberg alle formalen Voraussetzungen, seine Verlässlichkeit ist aber noch nicht beurteilt. Darf er als
    Jagdschutzorgan bestellt werden?
    **Antwort:** Offen. Ob jemand verlässlich und geeignet ist, muss erst beurteilt werden. -/
theorem frage_vbg_eignung : bestellbar true true true true .offen ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

open VbgJagdG.Strafen in
/-- **Frage:** Ist am 1. Mai 2026 nach § 68 Abs 2 Vlbg. JagdG eine Geldstrafe von 800 Euro möglich?
    **Antwort:** Nein. Der Rahmen endet bei 700 Euro. -/
theorem frage_jagd_vbg_strafe : imRahmen .abs2 800 ⟨2026, 5, 1⟩ = some false := by decide +kernel

end AustrianLawLean.Fragen.Jagdschutz
