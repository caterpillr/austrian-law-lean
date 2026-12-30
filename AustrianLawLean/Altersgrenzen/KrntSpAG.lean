import AustrianLawLean.Altersgrenzen.Uebersicht
import AustrianLawLean.KrntSpAG.Salon

/-!
# Altersgrenze aus dem Kärntner Spiel- und Glücksspielautomatengesetz für die Übersicht (§ 14 Abs 2 und 4 K-SGAG)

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

end AustrianLawLean.Altersgrenzen.KrntSpAG
