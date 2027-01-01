import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirLDHG.Naturalwohnungen

/-!
# Räumung der Naturalwohnung (§ 33 Abs 6 Tiroler Lehrer-Diensthoheitsgesetz 2014) für die Übersicht

## Geltungsbeginn

Die Funktion rechnet ab 1. Jänner 2015.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Räumung der Naturalwohnung einer Tiroler Landeslehrperson (§ 33 Abs 6 Tiroler LDHG 2014) | `tirldhg_raeumung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.TirLDHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Naturalwohnung räumen (§ 33 Abs 6). -/
  | raeumung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .raeumung => .monate 3

def beginn : Zeile → Beginn
  | .raeumung => .wirksamkeitBestimmung

def frei : Zeile → Frei
  | .raeumung => .offen

/-- Entzogen mit Wirkung 1. Juni 2026: am 1. September rechtzeitig, am 2. nicht. -/
theorem tirldhg_raeumung_frist :
    dauer .raeumung = .monate 3 ∧
    AustrianLawLean.TirLDHG.raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ 3 = some .ja ∧
    AustrianLawLean.TirLDHG.raeumungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 9, 2⟩ 3 = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirLDHG
