import AustrianLawLean.LAG.Arbeitgeberzusammenschluss

/-!
# Meldepflichten der Arbeitgeberzusammenschlüsse für die Übersicht (§ 415 Abs 6 und 7 LAG)

Die Zeilen der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Arbeitgeberzusammenschluss in der Land- und Forstwirtschaft, Gründung und Änderungen (§ 415 Abs 6 und 7 LAG) | `lag_agz_meldung_gruendung`, `lag_agz_meldung_aenderung`

namespace AustrianLawLean.Meldepflichten.LAG

open AustrianLawLean.LAG.Arbeitgeberzusammenschluss

/-- Vor der ersten Beschäftigung mitteilen; am Tag danach ist es zu spät (§ 415 Abs 6). -/
theorem lag_agz_meldung_gruendung :
    lag_agzMeldungRechtzeitig ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = .ja ∧ lag_agzMeldungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .nein := by decide +kernel

/-- Änderungen binnen 14 Tagen (§ 415 Abs 7). -/
theorem lag_agz_meldung_aenderung :
    lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .ja = .ja ∧ lag_agzAenderungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja = .nein := by
  decide +kernel

end AustrianLawLean.Meldepflichten.LAG
