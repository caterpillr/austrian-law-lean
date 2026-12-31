import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.StKBFG.Sozialstaffel

/-!
# Aufbewahrung der Sozialstaffel-Unterlagen in der Steiermark für die Übersicht (§ 9 Abs 6, § 10 Abs 3 StKBFG 2019)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001504`, § 9 (`LST40036606`), § 10 (`LST40031030`), Stand
30. Dezember 2026. Ab wann die drei Jahre laufen, sagt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Sozialstaffel-Unterlagen in der Steiermark (§ 9 Abs 6 StKBFG) | `zahl_stkbfg_unterlagen`

namespace AustrianLawLean.Aufbewahrung.StKBFG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | sozialstaffelUnterlagen
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren. -/
def jahre : Zeile → Nat
  | .sozialstaffelUnterlagen => 3

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .sozialstaffelUnterlagen => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .sozialstaffelUnterlagen => .pflicht

/-- Drei Jahre am Modell: bis zum dritten Jahrestag sicher aufzubewahren, danach offen (der Beginn steht nicht im Gesetz). -/
theorem zahl_stkbfg_unterlagen :
    jahre .sozialstaffelUnterlagen = 3 ∧ monateDazu .sozialstaffelUnterlagen = 0 ∧ art .sozialstaffelUnterlagen = .pflicht ∧
    AustrianLawLean.StKBFG.Sozialstaffel.aufzubewahren true ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    AustrianLawLean.StKBFG.Sozialstaffel.aufzubewahren true ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ = some .offen := by
  decide

end AustrianLawLean.Aufbewahrung.StKBFG
