import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.WrBauprodG.Strafen

/-!
# Höchststrafe für Verstöße beim Verkauf von Bauprodukten in Wien für die Übersicht (Art. 1 § 24 Wiener Bauproduktegesetz 2013)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Wien, Höchststrafe bei Bauprodukten (Art. 1 § 24 Wiener Bauproduktegesetz 2013) | `zeileBauproduktWien`

namespace AustrianLawLean.Betraege.WrBauprodG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Art. 1 § 24 Abs 2: Höchstbetrag der Geldstrafe in Cent. -/
def bauproduktWien : Jahr → List Nat
  | .j2026 => [AustrianLawLean.WrBauprodG.Strafen.hoechstEuro * 100]
  | .j2027 => [AustrianLawLean.WrBauprodG.Strafen.hoechstEuro * 100]

theorem zeileBauproduktWien : bauproduktWien .j2026 = [5000000] ∧ bauproduktWien .j2027 = [5000000] := by decide

end AustrianLawLean.Betraege.WrBauprodG
