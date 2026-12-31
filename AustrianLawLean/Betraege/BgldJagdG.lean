import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.BgldJagdG.Betreten

/-!
# Geldstrafe für Jagdfremde im Burgenland für die Übersicht (§ 162 Abs 3 Z 12 und 13 Bgld. JagdG 2017)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Burgenland, Wild beunruhigen oder ankirren als Nichtjäger (§ 162 Bgld. JagdG) | `zeileJagdfremdBgld`

namespace AustrianLawLean.Betraege.BgldJagdG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 162 Abs 3: Höchstbetrag der Geldstrafe in Cent. -/
def bgldJagdfremd : Jahr → List Nat
  | .j2026 => [AustrianLawLean.BgldJagdG.Betreten.strafeBisEuro * 100]
  | .j2027 => [AustrianLawLean.BgldJagdG.Betreten.strafeBisEuro * 100]

theorem zeileJagdfremdBgld : bgldJagdfremd .j2026 = [110000] ∧ bgldJagdfremd .j2027 = [110000] := by decide

end AustrianLawLean.Betraege.BgldJagdG
