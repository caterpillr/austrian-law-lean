import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.KrntSpAG.Salon

/-!
# Altersgrenze aus dem Kärntner Spiel- und Glücksspielautomatengesetz für die Übersicht (§ 14 Abs 2 und 4 K-SGAG)

## Geltungsbeginn

Die Zeile gilt in der Fassung ab dem 10. Dezember 2024 (`KrntSpAG.Salon.giltAb`); für frühere Tage gibt die Fachfunktion `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Altersgrenzen: Automatensalon in Kärnten ab 18 (§ 14 K-SGAG) | `krnt_automatensalon_ab_18`

namespace AustrianLawLean.Altersgrenzen.KrntSpAG

open AustrianLawLean.Altersgrenzen.Uebersicht (Beginn Thema)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | automatensalon
  deriving DecidableEq, Repr

def alter : Zeile → Nat
  | .automatensalon => 18

def beginn : Zeile → Beginn
  | .automatensalon => .geburtstag

def thema : Zeile → Thema
  | .automatensalon => .freizeit

/-- § 14 Abs 2: Wer am 15. Juni 2008 geboren ist, steht am 14. Juni 2026 vor der Grenze, am 15. Juni nicht mehr. -/
theorem krnt_automatensalon_ab_18 :
    alter .automatensalon = 18 ∧
    (AustrianLawLean.KrntSpAG.Salon.Besucher.mk ⟨2008, 6, 15⟩ .ja false .offen .offen .ja .nein).zutrittNichtEntgegen ⟨2026, 6, 14⟩ = some .nein ∧
    (AustrianLawLean.KrntSpAG.Salon.Besucher.mk ⟨2008, 6, 15⟩ .ja false .offen .offen .ja .nein).zutrittNichtEntgegen ⟨2026, 6, 15⟩ = some .ja := by
  decide +kernel

/-- Erster Tag der Fassung, die die Zeile beschreibt (§ 14 K-SGAG). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := AustrianLawLean.KrntSpAG.Salon.giltAb

/-- Vor dem Geltungsbeginn sagt das Modell nichts. -/
theorem krnt_automatensalon_vorher :
    giltAb = ⟨2024, 12, 10⟩ ∧
    (AustrianLawLean.KrntSpAG.Salon.Besucher.mk ⟨2000, 1, 1⟩ .ja false .offen .offen .ja .nein).zutrittNichtEntgegen ⟨2024, 12, 9⟩ = none := by
  decide +kernel

end AustrianLawLean.Altersgrenzen.KrntSpAG
