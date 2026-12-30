import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.SprengmG.Besitz

/-!
# Verwaltungsstrafe für Sprengmittel ohne Bewilligung für die Übersicht (§ 44 Abs 1a Sprengmittelgesetz 2010)

## Geltungsbeginn

§ 44 Abs 1a wird für Taten ab 1. Jänner 2017 angewendet; davor liefert das Fachmodul `nichtModelliert`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Verwaltungsstrafe nach dem Sprengmittelgesetz 2010 (§ 44 Abs 1a) | `zeileSprengmittelStrafe`

namespace AustrianLawLean.Betraege.SprengmG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 44 Abs 1a: Höchstbetrag der Geldstrafe in Cent. -/
def sprengmittelStrafe : Jahr → List Nat
  | .j2026 => [360000]
  | .j2027 => [360000]

/-- Betrag in Cent für eine Tat am Tag `stichtag`; vor dem 1. Jänner 2017 `none`. -/
def sprengmittelStrafeAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Option (Nat) :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2017, 1, 1⟩ then none else some 360000

example : sprengmittelStrafeAm ⟨2016, 12, 31⟩ = none ∧ sprengmittelStrafeAm ⟨2017, 1, 1⟩ = some 360000 := by decide

theorem zeileSprengmittelStrafe : sprengmittelStrafe .j2026 = [360000] ∧ sprengmittelStrafe .j2027 = [360000] := by decide

/-- Die Zeile gehört zu dem Fall, den das Fachmodul als Verwaltungsübertretung nach Abs 1a einordnet. -/
theorem sprengmittelStrafe_fall :
    AustrianLawLean.SprengmG.Besitz.verwaltung ⟨⟨2026, 3, 1⟩, .nein, .ja, .keinTatbestand⟩ = .verwaltung1a := by decide

end AustrianLawLean.Betraege.SprengmG
