import AustrianLawLean.Betraege.Uebersicht
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.FGasG.Strafen

/-!
# Geldstrafe nach dem Fluorierte Treibhausgase-Gesetz 2009 für die Übersicht (§ 7 Abs 1)

## Geltungsbeginn

§ 7 wird für Taten ab 23. Dezember 2020 angewendet; davor liefert das Fachmodul `nichtModelliert`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Beträge: Geldstrafe nach § 7 Abs 1 Fluorierte Treibhausgase-Gesetz 2009 | `zeileFGasStrafe`

namespace AustrianLawLean.Betraege.FGasG

open AustrianLawLean.Betraege.Uebersicht (Jahr)

/-- § 7 Abs 1: Untergrenze, Obergrenze und Obergrenze im Wiederholungsfall in Cent. -/
def fGasStrafe : Jahr → List Nat
  | .j2026 => [36000, 1900000, 3800000]
  | .j2027 => [36000, 1900000, 3800000]

/-- Betrag in Cent für eine Tat am Tag `stichtag`; vor dem 23. Dezember 2020 `none`. -/
def fGasStrafeAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Option (List Nat) :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag ⟨2020, 12, 23⟩ then none else some [36000, 1900000, 3800000]

example : fGasStrafeAm ⟨2020, 12, 22⟩ = none ∧ fGasStrafeAm ⟨2020, 12, 23⟩ = some [36000, 1900000, 3800000] := by decide

theorem zeileFGasStrafe : fGasStrafe .j2026 = [36000, 1900000, 3800000] ∧ fGasStrafe .j2027 = [36000, 1900000, 3800000] := by decide

/-- Die Beträge sind die Rahmen des Fachmoduls, erstmals und im Wiederholungsfall. -/
theorem fGasStrafe_rahmen :
    AustrianLawLean.FGasG.Strafen.strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 36000, 1900000⟩ ∧
    AustrianLawLean.FGasG.Strafen.strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .ja⟩ = .strafbar ⟨some 36000, 3800000⟩ := by decide

end AustrianLawLean.Betraege.FGasG
