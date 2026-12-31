import AustrianLawLean.StmkHebAG.Pruefintervalle

/-!
# Inspektionsstelle für einen Aufzug in der Steiermark anzeigen (§ 8 Abs 2 Hebeanlagengesetz 2015)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Inspektionsstelle für einen Aufzug anzeigen (§ 8 Abs 2 StHebAG) | `stmk_inspektionsstelle_sechs_monate`

namespace AustrianLawLean.Meldepflichten.StHebAG

/-- Ohne Anzeige binnen sechs Monaten nach der ersten positiven Abnahmeprüfung betraut die Behörde eine Inspektionsstelle. -/
theorem stmk_inspektionsstelle_sechs_monate :
    AustrianLawLean.StmkHebAG.Pruefintervalle.behoerdeMussBetrauen ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ false = .nein ∧
    AustrianLawLean.StmkHebAG.Pruefintervalle.behoerdeMussBetrauen ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ false = .ja := by decide +kernel

end AustrianLawLean.Meldepflichten.StHebAG
