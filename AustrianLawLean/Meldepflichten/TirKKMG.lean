import AustrianLawLean.TirKKMG.Kraefte
import AustrianLawLean.TirKKMG.Strafen

/-!
# Meldepflicht aus dem Tiroler Krisen- und Katastrophenmanagementgesetz 2025 für die Übersicht (§ 24 Abs 1)

Die Zeile der Seite „Meldepflichten“: Wer eine Katastrophe oder ihre Gefahr wahrnimmt, bevor sie allgemein bekannt ist, verständigt
unverzüglich eine der genannten Stellen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Katastrophe oder Gefahr unverzüglich melden (§ 24 Abs 1, § 28 Abs 1 lit m Tir. KKMG 2025) | `tir_katastrophe_melden`

namespace AustrianLawLean.Meldepflichten.TirKKMG

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 24 Abs 1 und § 28 Abs 1 lit m: Solange die Katastrophe nicht allgemein bekannt ist, ist zu verständigen; die Strafe reicht bis
720 Euro. -/
theorem tir_katastrophe_melden :
    AustrianLawLean.TirKKMG.Kraefte.meldepflichtWahrnehmung nein = ja ∧
    AustrianLawLean.TirKKMG.Kraefte.meldepflichtWahrnehmung ja = nein ∧
    AustrianLawLean.TirKKMG.Strafen.tatbestand .meldenWeiterleitenAuskunft = some .sonst ∧
    AustrianLawLean.TirKKMG.Strafen.hoechstbetragCent .sonst = 72000 := by decide

end AustrianLawLean.Meldepflichten.TirKKMG
