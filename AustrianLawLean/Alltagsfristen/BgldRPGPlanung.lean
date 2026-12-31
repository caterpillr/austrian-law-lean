import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldRPG.Entwicklungskonzept
import AustrianLawLean.BgldRPG.Widmungsverfahren
import AustrianLawLean.BgldRPG.Bebauungsplan

/-!
# Fristen aus dem Burgenländischen Raumplanungsgesetz 2019 für die Übersicht (§§ 29, 42 und 48)

Zeilen der Fristen-Seite zu den Erinnerungen gegen den Entwurf eines Örtlichen Entwicklungskonzepts, eines Bebauungsplans und eines
Flächenwidmungsplans im ordentlichen Verfahren (im vereinfachten
Verfahren, §§ 44 Abs 4 und 44a Abs 3, und bei neuerlicher Auflage, § 42 Abs 6, sind es zwei Wochen). Die Grenze stammt aus
`BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Erinnerungen gegen Planentwürfe im Burgenland | `rpg_erinnerung_sechs_wochen`, `rpg_erinnerung_bebauung_vier_wochen`, `rpg_erinnerung_konzept_acht_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BgldRPGPlanung

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erinnerungen während der Auflage (§ 42 Abs 4). -/
  | rpgErinnerung
  /-- Erinnerungen gegen einen Bebauungsplan (§ 48 Abs 3). -/
  | rpgErinnerungBebauung
  /-- Erinnerungen gegen das Örtliche Entwicklungskonzept (§ 29 Abs 4). -/
  | rpgErinnerungKonzept
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rpgErinnerung => .wochen 6
  | .rpgErinnerungBebauung => .wochen 4
  | .rpgErinnerungKonzept => .wochen 8

def beginn : Zeile → Beginn
  | .rpgErinnerung => .kundmachungGemeindeamt
  | .rpgErinnerungBebauung => .kundmachungGemeindeamt
  | .rpgErinnerungKonzept => .kundmachungGemeindeamt

def frei : Zeile → Frei
  | .rpgErinnerung => .offen
  | .rpgErinnerungBebauung => .offen
  | .rpgErinnerungKonzept => .offen

/-- Sechs Wochen Auflage ab 2. März: eine Erinnerung am 12. April ist rechtzeitig, am 13. April nicht. -/
theorem rpg_erinnerung_sechs_wochen :
    dauer .rpgErinnerung = .wochen AustrianLawLean.BgldRPG.Widmungsverfahren.auflageWochen ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 12⟩ = some .ja ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 12⟩ ⟨2027, 4, 13⟩ = some .nein := by
  decide +kernel

/-- Vier Wochen Auflage ab 2. März: eine Erinnerung am 29. März ist rechtzeitig, am 30. März offen (29. März: Ostermontag),
    am 31. März nicht. -/
theorem rpg_erinnerung_bebauung_vier_wochen :
    dauer .rpgErinnerungBebauung = .wochen AustrianLawLean.BgldRPG.Bebauungsplan.auflageWochen ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 29⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 4, 6⟩ ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ = some .ja := by
  decide +kernel

/-- Acht Wochen Auflage ab 2. März: bis 26. April rechtzeitig, am 27. April nicht. -/
theorem rpg_erinnerung_konzept_acht_wochen :
    dauer .rpgErinnerungKonzept = .wochen AustrianLawLean.BgldRPG.Entwicklungskonzept.auflageWochen ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 26⟩ ⟨2027, 4, 26⟩ = some .ja ∧
    AustrianLawLean.BgldRPG.Entwicklungskonzept.erinnerungRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 4, 26⟩ ⟨2027, 4, 27⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldRPGPlanung
