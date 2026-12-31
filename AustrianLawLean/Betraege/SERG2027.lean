import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.SbgSERG.Aenderungen

/-!
# Übersicht „Beträge“: Salzburger Einforstungsrechtegesetz 2027

Die Zeile der Seite `site/beitraege/betraege/SERG2027.md`: höchste Geldstrafe nach § 62 Abs 1 S.ERG 2027, bisher § 54 Abs 1.

Mutationstest (31. 12. 2026): 9 Mutanten, 9 gültig, 5 getötet. Die vier Überlebenden verschieben nur den Beispieltag innerhalb
desselben Rechtsstands und geben denselben Betrag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: höchste Geldstrafe bei Wald- und Weiderechten in Salzburg (§ 62 S.ERG 2027) | `zeileWeidestrafe`

set_option autoImplicit false

namespace AustrianLawLean.Betraege.SERG2027

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Höchste Geldstrafe in Cent: 2026 nach § 54 Abs 1 des bisherigen Gesetzes, 2027 nach § 62 Abs 1 bei Vorsatz oder grober Fahrlässigkeit. -/
def weidestrafe : Jahr → List Nat
  | .j2026 => (SbgSERG.Aenderungen.strafrahmenBisher ⟨2026, 12, 31⟩ false).toList
  | .j2027 => (SbgSERG.Verfahren.strafrahmenCent ⟨2027, 1, 1⟩ .viehUeberberechtigung .vorsatz).toList

theorem zeileWeidestrafe : weidestrafe .j2026 = [220000] ∧ weidestrafe .j2027 = [500000] := by decide

end AustrianLawLean.Betraege.SERG2027
