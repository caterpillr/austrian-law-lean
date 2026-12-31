import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.SprengmG.Besitz

/-!
# Altersgrenzen für die Übersicht: Sprengmittel und Schießmittel (§ 4 Abs 1 Sprengmittelgesetz 2010)

## Geltungsbeginn

Die Zeilen beschreiben die Fassung seit 1. Jänner 2010.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Schießmittel ab 18, Sprengmittel ab 21 (§ 4 SprengmG) | `sprengmg_mindestalter`

namespace AustrianLawLean.Altersgrenzen.SprengmG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)
open AustrianLawLean.SprengmG.Besitz (mindestalter)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | schiessmittel
  | sprengmittel
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .schiessmittel => 18
  | .sprengmittel => 21

def beginn : Zeile → Beginn
  | .schiessmittel => .geburtstag
  | .sprengmittel => .geburtstag

def thema : Zeile → Thema
  | .schiessmittel => .freizeit
  | .sprengmittel => .arbeit

/-- § 4 Abs 1: die Grenzen der beiden Stoffe. -/
theorem sprengmg_mindestalter :
    alter .schiessmittel = mindestalter .schiessmittel ∧ alter .sprengmittel = mindestalter .sprengmittel := by
  decide

end AustrianLawLean.Altersgrenzen.SprengmG
