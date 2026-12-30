import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.VbgBauprodG.Strafen

/-!
# Höchststrafe für Verstöße beim Verkauf von Bauprodukten in Vorarlberg für die Übersicht (§ 36 Vorarlberger Bauproduktegesetz)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Vorarlberg, Höchststrafe bei Bauprodukten (§ 36 Bauproduktegesetz) | `zeileBauproduktVbg`

namespace AustrianLawLean.Betraege.VbgBauprodG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 36 Abs 2: Höchstbetrag der Geldstrafe in Cent (außer lit o, q und t). -/
def bauproduktVbg : Jahr → List Nat
  | .j2026 => [AustrianLawLean.VbgBauprodG.Strafen.hoechstRegel * 100]
  | .j2027 => [AustrianLawLean.VbgBauprodG.Strafen.hoechstRegel * 100]

theorem zeileBauproduktVbg : bauproduktVbg .j2026 = [5000000] ∧ bauproduktVbg .j2027 = [5000000] := by decide

end AustrianLawLean.Betraege.VbgBauprodG
