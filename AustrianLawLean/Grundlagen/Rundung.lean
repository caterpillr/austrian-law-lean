/-!
# Kaufmännisches Runden

Gemeinsamer Baustein für Gesetze, die ‚kaufmännisch‘ auf ein Vielfaches einer Einheit runden lassen (etwa § 64 Abs 6 LMSVG,
§ 19 Abs 5a Tiroler Naturschutzgesetz 2005). Dass dabei ab der Hälfte aufgerundet wird, ist die Lesart der Module, die ihn benützen.
-/

namespace AustrianLawLean.Grundlagen

/-- Kaufmännisch runden: `n / d` (in Cent) auf ein Vielfaches von `u` Cent, ab der Hälfte auf. Die Berechnung `u * ((2 * n + u * d) / (2 * u * d))` ist die ganzzahlige Form von `u * ⌊n / (u * d) + 1/2⌋`. -/
def rundeKaufmaennisch (n d u : Nat) : Nat := u * ((2 * n + u * d) / (2 * u * d))

end AustrianLawLean.Grundlagen
