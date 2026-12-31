import AustrianLawLean.Aufbewahrung.Uebersicht
import AustrianLawLean.HDG.Fuehrungsblatt

/-!
# Führungsblatt beim Bundesheer für die Übersicht der Aufbewahrung (§ 8 Abs 2 HDG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Aufbewahrung: Führungsblatt beim Bundesheer (§ 8 Abs 2 HDG) | `zahl_hdg_fuehrungsblatt`

namespace AustrianLawLean.Aufbewahrung.HDG

open AustrianLawLean.Aufbewahrung.Uebersicht (Art)
open AustrianLawLean.HDG.Fuehrungsblatt

/-- Die Zeilen dieses Beitrags. -/
inductive Zeile
  | fuehrungsblatt
  deriving DecidableEq, Repr

/-- Die kürzere Dauer; bei strengeren Strafen sind es drei Jahre. -/
def jahre : Zeile → Nat
  | .fuehrungsblatt => 1

/-- Monate, die zur Dauer dazukommen. -/
def monateDazu : Zeile → Nat
  | .fuehrungsblatt => 0

/-- Pflicht oder klug. -/
def art : Zeile → Art
  | .fuehrungsblatt => .pflicht

/-- Rechtskraft am 1. März 2024, Strafe vollstreckt: bei der Geldbuße nach einem Jahr zu vernichten, bei der Geldstrafe
    erst nach drei Jahren. -/
theorem zahl_hdg_fuehrungsblatt :
    jahre .fuehrungsblatt = 1 ∧ monateDazu .fuehrungsblatt = 0 ∧
      zuVernichten ⟨2024, 3, 1⟩ ⟨2025, 3, 1⟩ .geldbusse true = .nein ∧
      zuVernichten ⟨2024, 3, 1⟩ ⟨2025, 3, 2⟩ .geldbusse true = .ja ∧
      zuVernichten ⟨2024, 3, 1⟩ ⟨2027, 3, 1⟩ .geldstrafe true = .nein ∧
      zuVernichten ⟨2024, 3, 1⟩ ⟨2027, 3, 2⟩ .geldstrafe true = .ja := by
  decide +kernel

end AustrianLawLean.Aufbewahrung.HDG
