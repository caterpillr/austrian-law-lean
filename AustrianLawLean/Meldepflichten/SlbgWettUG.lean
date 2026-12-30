import AustrianLawLean.SlbgWettUG.Bewilligung

/-!
# Ausscheiden des Betriebsleiters eines Salzburger Wettunternehmens melden (§ 12 Abs 1 S.WuG)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Ausscheiden des Betriebsleiters eines Salzburger Wettunternehmens binnen einer Woche melden (§ 12 Abs 1 S.WuG) | `slbg_betriebsleiter_binnen_einer_woche`

set_option autoImplicit false

namespace AustrianLawLean.Meldepflichten.SlbgWettUG

/-- Die Mitteilung ist binnen einer Woche fällig. -/
theorem slbg_betriebsleiter_binnen_einer_woche :
    AustrianLawLean.SlbgWettUG.mitteilungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 12⟩ = .ja ∧
    AustrianLawLean.SlbgWettUG.mitteilungRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 10, 13⟩ = .nein := by decide +kernel

end AustrianLawLean.Meldepflichten.SlbgWettUG
