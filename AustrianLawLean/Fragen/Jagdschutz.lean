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
/-- **Frage:** Ihr steirisches Jagdgebiet hat genau 2 500 Hektar. Sollen Sie dort möglichst einen Berufsjäger bestellen?
    **Antwort:** Nein. In der Steiermark nennt das Gesetz erst mehr als 2 500 Hektar. -/
theorem frage_stmk_berufsjaeger : berufsjaegerTunlichst 2500 ⟨2026, 1, 1⟩ = some false := by decide +kernel

open StmkJagdG.Strafen in
/-- **Frage:** Sie haben 2026 gegen das steirische Jagdgesetz verstoßen. Kann die Geldstrafe 2 200 Euro betragen?
    **Antwort:** Ja. In der Steiermark sind 2 200 Euro der Höchstbetrag nach dem Jagdgesetz. Ist die Tat zugleich nach dem
    Strafgesetzbuch strafbar, wird sie in der Regel nicht als Verwaltungsübertretung bestraft. -/
theorem frage_jagd_stmk_strafe :
    geldstrafeImRahmen 2200 ⟨2026, 3, 1⟩ = some true ∧ geldstrafeImRahmen 2201 ⟨2026, 3, 1⟩ = some false := by decide +kernel

/-! ## Tirol -/

open TirJagdG.Jagdschutz in
/-- **Frage:** Ihr Tiroler Jagdgebiet hat 2 500 Hektar, davon 1 500 Hektar Wald. Müssen Sie einen Berufsjäger bestellen?
    **Antwort:** Ja. In Tirol gilt das über 2 000 Hektar mit mindestens 1 500 Hektar Wald. Die Behörde kann davon absehen. -/
theorem frage_tirol_berufsjaeger : berufsjaegerPflicht 2500 1500 false ⟨2026, 1, 1⟩ = some true := by decide +kernel

open TirJagdG.Strafen in
/-- **Frage:** Sie haben im Mai 2026 in Tirol ohne gültige Jagdkarte gejagt. Kann die Geldstrafe 6 000 Euro betragen?
    **Antwort:** Ja. In Tirol sind das für diesen Verstoß höchstens 6 000 Euro. Ist die Tat zugleich Wilderei nach dem
    Strafgesetzbuch, entscheidet das Gericht. -/
theorem frage_tirol_strafe : imRahmen .abs1 6000 ⟨2026, 5, 1⟩ = some true := by decide +kernel

/-! ## Vorarlberg -/

open VbgJagdG.Jagdschutz in
/-- **Frage:** Sie sind Jagdschutzorgan in Vorarlberg, aber kein Berufsjäger, und es gibt viel zu tun. Dürfen Sie 2 000 Hektar
    betreuen?
    **Antwort:** Nein. In Vorarlberg braucht es dafür über 1 800 Hektar einen Berufsjäger, außer es gibt wenig zu tun. -/
theorem frage_jagd_vbg_flaeche : flaecheZulaessig 2000 false false ⟨2026, 1, 1⟩ = some false := by decide +kernel

open VbgJagdG.Jagdschutz in
/-- **Frage:** Sie sind zweimal durch die Vorarlberger Jagdschutzprüfung gefallen, zuletzt beim Wiederholungstermin am 10. Mai 2025.
    Dürfen Sie schon am 9. Mai 2026 wieder antreten?
    **Antwort:** Nein. In Vorarlberg muss zwischen den beiden Wiederholungen mindestens ein Jahr liegen. -/
theorem frage_vbg_wiederholung :
    wiederholungZulaessig 2 (some ⟨2025, 5, 10⟩) ⟨2026, 5, 9⟩ = some false := by decide +kernel

open VbgJagdG.Jagdschutz in
/-- **Frage:** Sie sind Österreicherin oder Österreicher und erfüllen in Vorarlberg alle Formalien, aber Ihre Verlässlichkeit wurde
    noch nicht geprüft. Können Sie als Jagdschutzorgan bestellt werden?
    **Antwort:** Offen. In Vorarlberg muss die Behörde erst beurteilen, ob Sie verlässlich und geeignet sind. -/
theorem frage_vbg_eignung : bestellbar true false true true true .offen ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

open VbgJagdG.Strafen in
/-- **Frage:** Sie betreten im Mai 2026 in Vorarlberg verbotenerweise eine Wildruhezone. Kann die Geldstrafe 800 Euro betragen?
    **Antwort:** Nein. In Vorarlberg sind dafür höchstens 700 Euro möglich. -/
theorem frage_jagd_vbg_strafe : imRahmen .abs2 800 ⟨2026, 5, 1⟩ = some false := by decide +kernel

end AustrianLawLean.Fragen.Jagdschutz
