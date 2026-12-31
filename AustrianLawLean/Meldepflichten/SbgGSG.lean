import AustrianLawLean.Meldepflichten.Uebersicht
import AustrianLawLean.SbgGSG.Anlagen

/-!
# Meldung eines fertigen Güterwegs in Salzburg für die Übersicht (§ 7 Abs 2 S.GSG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Salzburg, fertige Bringungsanlage anzeigen (§ 7 Abs 2 S.GSG) | `slbg_bringungsanlage_anzeigen`

namespace AustrianLawLean.Meldepflichten.SbgGSG

/-- Meldung eines fertigen Güterwegs in Salzburg: ohne Meldung bzw. Anzeige nein, mit ihr ja. -/
theorem slbg_bringungsanlage_anzeigen :
    AustrianLawLean.SbgGSG.Anlagen.betriebHindertNicht ⟨2027, 3, 1⟩ .nein .nein .nein .nein = .nein ∧
    AustrianLawLean.SbgGSG.Anlagen.betriebHindertNicht ⟨2027, 3, 1⟩ .nein .nein .ja .nein = .ja := by decide +kernel

end AustrianLawLean.Meldepflichten.SbgGSG
