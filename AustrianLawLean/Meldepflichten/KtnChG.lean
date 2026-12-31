import AustrianLawLean.KtnChancG.Pflichten

/-!
# Übersicht „Meldepflichten“: Chancengleichheit in Kärnten

Zeile der Seite `site/beitraege/meldepflichten/KtnChG.md`, gebunden an das Fachmodul.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungsanzeige in der Kärntner Chancengleichheit (§ 29 Abs 1) | `ktn_chg_aenderung_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnChG

/-- § 29 Abs 1 K-ChG: Änderungen binnen vier Wochen ab Kenntnis anzeigen. -/
theorem ktn_chg_aenderung_melden :
    AustrianLawLean.KtnChancG.Pflichten.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .ja ∧
    AustrianLawLean.KtnChancG.Pflichten.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KtnChG
