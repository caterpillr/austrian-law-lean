import AustrianLawLean.SbgLVBG.Dienstpflichten

/-!
# Meldepflichten: Krankmeldung im Salzburger Landesdienst

Die Zeile dieses Gesetzes auf der Seite Meldepflichten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Krankenstandsbescheinigung im Salzburger Landesdienst (§ 21) | `sbg_bescheinigung_ab_vier_tagen`

namespace AustrianLawLean.Meldepflichten.SbgLVBG



/-- § 21 Abs 2 L-VBG: Ab mehr als drei Arbeitstagen Abwesenheit ist eine ärztliche Bescheinigung vorzulegen. -/
theorem sbg_bescheinigung_ab_vier_tagen :
    AustrianLawLean.SbgLVBG.Dienstpflichten.bescheinigungNoetig ⟨2027, 1, 1⟩ 3 false = some false ∧
    AustrianLawLean.SbgLVBG.Dienstpflichten.bescheinigungNoetig ⟨2027, 1, 1⟩ 4 false = some true := by decide

end AustrianLawLean.Meldepflichten.SbgLVBG
