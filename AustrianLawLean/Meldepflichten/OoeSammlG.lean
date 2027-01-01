import AustrianLawLean.OoeSammlG.Sammlung

/-!
# Bewilligung einer Sammlung in Oberösterreich für die Übersicht (§§ 1 und 2)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Oberösterreich, Bewilligung vor Haus- oder Straßensammlung (§§ 1, 2) | `ooe_sammlung_bewilligung`

namespace AustrianLawLean.Meldepflichten.OoeSammlG

open AustrianLawLean

/-- Haus- und Straßensammlung sind Sammlungen, ein Aufruf im Netz nicht; ohne Bewilligung ist sie eine Übertretung. -/
theorem ooe_sammlung_bewilligung :
    OoeSammlG.Sammlung.sammlungsbegriff true true true .ja .hausZuHaus = .ja ∧
    OoeSammlG.Sammlung.sammlungsbegriff true true true .ja .internet = .nein ∧
    OoeSammlG.Sammlung.uebertretung ⟨2000, 1, 1⟩ ⟨2027, 3, 1⟩ .ja false true .nein .nein = .ja := by
  decide +kernel

end AustrianLawLean.Meldepflichten.OoeSammlG
