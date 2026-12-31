import AustrianLawLean.BgldJagdG.Betreten

/-!
# Meldepflicht für Wild in fremdem Besitz für die Übersicht (§ 101 Abs 2 Bgld. JagdG 2017)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Burgenland, Wild in Ihrem Besitz melden (§ 101 Abs 2 Bgld. JagdG) | `bgld_wild_in_besitz_melden`

namespace AustrianLawLean.Meldepflichten.BgldJagdG

/-- Wer nicht zur Jagd zugelassen ist und Wild in Besitz bekommt, muss melden (§ 101 Abs 2). -/
theorem bgld_wild_in_besitz_melden :
    AustrianLawLean.BgldJagdG.Betreten.wildMeldepflichtAm ⟨2027, 1, 12⟩ true true = some true ∧
    AustrianLawLean.BgldJagdG.Betreten.wildMeldepflichtAm ⟨2027, 1, 12⟩ false true = some false := by decide

end AustrianLawLean.Meldepflichten.BgldJagdG
