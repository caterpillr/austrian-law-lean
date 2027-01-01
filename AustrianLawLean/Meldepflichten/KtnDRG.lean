import AustrianLawLean.KtnDRG.Erholungsurlaub

/-!
# Krankheit im Urlaub melden (§ 76 K-DRG 1994)

Eine Zeile der Seite „Meldepflichten“: nach dreitägiger Krankheit unverzüglich mitteilen und beim Dienstantritt nachweisen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Kärntner Landesbeamte, Krankheit im Urlaub (§ 76 K-DRG) | `ktn_drg_krank_im_urlaub_melden`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.KtnDRG

/-- § 76 Abs 2: Ohne Meldung und Nachweis wird die Erkrankung nicht vom Urlaub abgezogen. -/
theorem ktn_drg_krank_im_urlaub_melden :
    AustrianLawLean.KtnDRG.Erholungsurlaub.gutschrift 2027 4 32 .nein .ja .nein = some 32 ∧
    AustrianLawLean.KtnDRG.Erholungsurlaub.gutschrift 2027 4 32 .nein .nein .nein = some 0 := by decide

end AustrianLawLean.Meldepflichten.KtnDRG
