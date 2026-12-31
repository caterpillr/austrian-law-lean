import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.Betraege.Uebersicht

/-!
# Beträge aus dem ASVG für die Übersicht (§§ 111, 113, 114 ASVG)

Säumniszuschlag, Geldstrafe und Beitragszuschlag bei versäumter Anmeldung; die Werte kommen aus `ASVG.Zuschlaege113`, für 2027 nach
BGBl. II Nr. 386/2026.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Säumniszuschlag, Geldstrafe und Beitragszuschlag bei versäumter Anmeldung (§§ 111, 113, 114 ASVG) | `zeileAsvgSaeumnis`

namespace AustrianLawLean.Betraege.ASVG12

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- Säumniszuschlag bei verspäteter Anmeldung (§ 114 Abs 2), in Cent. -/
def asvgSaeumnis : Jahr → List Nat
  | .j2026 => (ASVG.Zuschlaege113.saeumniszuschlag 2026 .anmeldungUeberSiebenTage false).toList
  | .j2027 => (ASVG.Zuschlaege113.saeumniszuschlag 2027 .anmeldungUeberSiebenTage false).toList

theorem zeileAsvgSaeumnis : asvgSaeumnis .j2026 = [7000] ∧ asvgSaeumnis .j2027 = [7300] := by decide

/-- Strafrahmen beim ersten Verstoß (§ 111 Abs 2), in Cent: Mindest- und Höchstbetrag. -/
def asvgStrafe : Jahr → List Nat
  | _ => (ASVG.Zuschlaege113.strafrahmen false false).toList.flatMap (fun p => [p.1, p.2])

theorem zeileAsvgStrafe : asvgStrafe .j2026 = [73000, 218000] ∧ asvgStrafe .j2027 = [73000, 218000] := by decide

/-- Höchstbeträge des Beitragszuschlags nach Betretung durch Prüforgane (§ 113 Abs 2), in Cent: je Person und je Prüfeinsatz. -/
def asvgBeitragszuschlag : Jahr → List Nat
  | _ => (ASVG.Zuschlaege113.zuschlag ⟨2026, 7, 1⟩ true .pruefOrgan 1).toList.flatMap (fun p => [p.1, p.2])

theorem zeileAsvgBeitragszuschlag : asvgBeitragszuschlag .j2026 = [40000, 60000] ∧ asvgBeitragszuschlag .j2027 = [40000, 60000] := by decide

end AustrianLawLean.Betraege.ASVG12
