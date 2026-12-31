import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.BAO.Pflichten120

/-!
# Buchführungsgrenzen für die Übersicht der Beträge (§ 189 UGB, § 125 BAO)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Buchführungsgrenzen nach § 189 UGB und § 125 BAO, 2026 und 2027 | `zeileBilanzZweiJahre`

namespace AustrianLawLean.Betraege.UGB

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 189 Abs 1 Z 3: Schwellenwert in Cent für Geschäftsjahre, die 2026 beziehungsweise 2027 beginnen. -/
def bilanzZweiJahre : Jahr → List Nat
  | .j2026 => [AustrianLawLean.UGB.Rechnungslegung.schwelleCent ⟨2026, 1, 1⟩]
  | .j2027 => [AustrianLawLean.UGB.Rechnungslegung.schwelleCent ⟨2027, 1, 1⟩]

/-- § 189 Abs 2 Z 2: der Umsatz eines Jahres, ab dem die Pflicht schon im Folgejahr gilt, in Cent. -/
def bilanzEinJahr : Jahr → List Nat
  | .j2026 => [AustrianLawLean.UGB.Rechnungslegung.schwelleCent ⟨2026, 1, 1⟩ + AustrianLawLean.UGB.Rechnungslegung.ueberschreitungCent ⟨2026, 1, 1⟩]
  | .j2027 => [AustrianLawLean.UGB.Rechnungslegung.schwelleCent ⟨2027, 1, 1⟩ + AustrianLawLean.UGB.Rechnungslegung.ueberschreitungCent ⟨2027, 1, 1⟩]

/-- § 125 Abs 1 BAO: Grenze für die Anwendung 2026 beziehungsweise 2027 auf den Umsatz 2025, in Cent. -/
def buecherSteuer : Jahr → List Nat
  | .j2026 => [AustrianLawLean.BAO.Pflichten120.grenzeCent 2026 2025 false]
  | .j2027 => [AustrianLawLean.BAO.Pflichten120.grenzeCent 2027 2025 false]

theorem zeileBilanzZweiJahre : bilanzZweiJahre .j2026 = [70000000] ∧ bilanzZweiJahre .j2027 = [100000000] := by decide

theorem zeileBilanzEinJahr : bilanzEinJahr .j2026 = [100000000] ∧ bilanzEinJahr .j2027 = [150000000] := by decide

theorem zeileBuecherSteuer : buecherSteuer .j2026 = [70000000] ∧ buecherSteuer .j2027 = [100000000] := by decide

end AustrianLawLean.Betraege.UGB
