import AustrianLawLean.WrTBG.Gesetz

/-!
# Übersicht „Meldepflichten“: Tagesbetreuung in Wien

Zeilen der Seite `site/beitraege/meldepflichten/WrTBG.md`, gebunden an `WrTBG.Gesetz`. Die Verdachtsmeldung (§ 4 Abs 2) ist
nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Tagesbetreuung in Wien (§ 4 WrTBG) | `wien_tbg_beendigung`, `wien_tbg_veraenderung`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.WrTBG

/-- § 4 Abs 1: Eine Beendigung vom 1. März bis 1. Mai 2027 ist anzuzeigen, bis 30. April nicht. -/
theorem wien_tbg_beendigung :
    AustrianLawLean.WrTBG.Gesetz.anzeigepflicht false ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    AustrianLawLean.WrTBG.Gesetz.anzeigepflicht false ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = false := by decide

/-- § 4 Abs 1: Abweichungen vom bewilligten Zustand und Insolvenzeröffnungsverfahren eines Kindergruppenträgers. -/
theorem wien_tbg_veraenderung :
    AustrianLawLean.WrTBG.Gesetz.sonstigeAnzeigepflicht true false false = true ∧
    AustrianLawLean.WrTBG.Gesetz.sonstigeAnzeigepflicht false true true = true ∧
    AustrianLawLean.WrTBG.Gesetz.sonstigeAnzeigepflicht false true false = false := by decide

end AustrianLawLean.Meldepflichten.WrTBG
