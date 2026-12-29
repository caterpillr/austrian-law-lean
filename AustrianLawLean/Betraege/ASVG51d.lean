import AustrianLawLean.ASVG.Zusatzbeitrag51d
import AustrianLawLean.Betraege.Uebersicht

/-!
# Einkommensgrenze beim Zusatzbeitrag für Angehörige für die Übersicht (§ 51d ASVG)

Bis zu diesem Nettoeinkommen der versicherten Person muss die Kasse den Zusatzbeitrag erlassen oder senken (§ 51d Abs 4 ASVG mit § 293 Abs 1 lit a sublit aa);
die Werte kommen aus `ASVG.Beitragsgrundlage`, für 2027 nach BGBl. II Nr. 386/2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Einkommensgrenze beim Zusatzbeitrag für Angehörige (§ 51d ASVG) | `zeileAsvgZusatzbeitragGrenze`

namespace AustrianLawLean.Betraege.ASVG51d

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Einkommensgrenze je Monat in Cent. -/
def asvgZusatzbeitragGrenze : Jahr → List Nat
  | .j2026 => [ASVG.Beitragsgrundlage.richtsatzPaar2026]
  | .j2027 => [ASVG.Beitragsgrundlage.richtsatzPaar2027]

theorem zeileAsvgZusatzbeitragGrenze : asvgZusatzbeitragGrenze .j2026 = [206412] ∧ asvgZusatzbeitragGrenze .j2027 = [213224] := by decide

end AustrianLawLean.Betraege.ASVG51d
