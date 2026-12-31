import AustrianLawLean.Meldepflichten.Uebersicht
import AustrianLawLean.BgldHKG.Strafen

/-!
# Meldung einer neuen Heizung im Burgenland für die Übersicht (§ 23 Abs 2 Bgld. HKG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Burgenland, neue Heizung binnen vier Wochen melden (§ 23 Abs 2 Bgld. HKG) | `bgld_heizung_melden`

namespace AustrianLawLean.Meldepflichten.BgldHKG

/-- Am 28. Tag gemeldet ist keine Übertretung, am 29. Tag schon (§ 23 Abs 2). -/
theorem bgld_heizung_melden :
    AustrianLawLean.BgldHKG.Strafen.meldungUebertretung ⟨2027, 3, 8⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 5, 1⟩ = .nein ∧
    AustrianLawLean.BgldHKG.Strafen.meldungUebertretung ⟨2027, 3, 8⟩ (some ⟨2027, 4, 6⟩) ⟨2027, 5, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.Meldepflichten.BgldHKG
