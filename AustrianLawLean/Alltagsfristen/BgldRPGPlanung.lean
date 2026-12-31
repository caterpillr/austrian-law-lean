import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldRPG.Entwicklungskonzept

/-!
# Fristen aus dem Burgenländischen Raumplanungsgesetz 2019 für die Übersicht (§ 42)

Zeile der Fristen-Seite zu den Erinnerungen gegen den Entwurf eines Flächenwidmungsplans. Die Grenze stammt aus
`BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Erinnerungen gegen den Entwurf eines Flächenwidmungsplans im Burgenland | `rpg_erinnerung_sechs_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BgldRPGPlanung

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erinnerungen während der Auflage (§ 42 Abs 4). -/
  | rpgErinnerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rpgErinnerung => .wochen 6

def beginn : Zeile → Beginn
  | .rpgErinnerung => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .rpgErinnerung => .offen

/-- Sechs Wochen Auflage ab 2. März: eine Erinnerung am 12. April ist rechtzeitig, am 13. April nicht. -/
theorem rpg_erinnerung_sechs_wochen :
    dauer .rpgErinnerung = .wochen 6 ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 13⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldRPGPlanung
