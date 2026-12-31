import AustrianLawLean.Meldepflichten.Uebersicht
import AustrianLawLean.TirBSFG.Befugnisse

/-!
# Meldung der Berg- und Schiführeranwärter in Tirol für die Übersicht (§ 14 Abs 2 TBSFG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Tirol, Berg- und Schiführeranwärter melden ihre Tätigkeit (§ 14 Abs 2 TBSFG) | `tirbsfg_anwaerter_melden`

namespace AustrianLawLean.Meldepflichten.TirBSFG

/-- Meldung der Berg- und Schiführeranwärter in Tirol: ohne Meldung bzw. Anzeige nein, mit ihr ja. -/
theorem tirbsfg_anwaerter_melden :
    AustrianLawLean.TirBSFG.Befugnisse.anwaerterMeldungRechtzeitig (some ⟨2027, 5, 31⟩) ⟨2027, 6, 1⟩ = .ja ∧
    AustrianLawLean.TirBSFG.Befugnisse.anwaerterMeldungRechtzeitig none ⟨2027, 6, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.TirBSFG
