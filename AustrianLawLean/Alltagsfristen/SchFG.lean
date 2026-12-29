import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SchFG.Anlagen

/-!
# Frist aus dem Schifffahrtsgesetz für die Übersicht (§ 55 Abs 1 Z 6 SchFG)

Die Zeile der Fristen-Seite zur Unterbrechung nach einer Zerstörung. Gerechnet durch `SchFG.Anlagen.erloschen`; die Frist ist
bloßer Zeitablauf und rückt nicht auf einen Werktag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bewilligung einer Schifffahrtsanlage erlischt nach mehr als drei Jahren Unterbrechung (§ 55 SchFG) | `schfg_steg_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.SchFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Unterbrechung der Benützung durch Zerstörung (§ 55 Abs 1 Z 6). -/
  | schiffsanlageUnterbrechung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schiffsanlageUnterbrechung => .jahre 3

def beginn : Zeile → Beginn
  | .schiffsanlageUnterbrechung => .eintrittEreignis

def frei : Zeile → Frei
  | .schiffsanlageUnterbrechung => .keine

/-- Unterbrochen seit 1. Juli 2023: am 1. Juli 2026 besteht die Bewilligung noch, am 2. Juli nicht mehr. -/
theorem schfg_steg_drei_jahre :
    dauer .schiffsanlageUnterbrechung = .jahre 3 ∧
    AustrianLawLean.SchFG.Anlagen.erloschen ⟨2026, 7, 1⟩
      { AustrianLawLean.SchFG.Anlagen.musterStand with unterbrochenDurchZerstoerungSeit := some ⟨2023, 7, 1⟩ } .keine {}
        = some nein ∧
    AustrianLawLean.SchFG.Anlagen.erloschen ⟨2026, 7, 2⟩
      { AustrianLawLean.SchFG.Anlagen.musterStand with unterbrochenDurchZerstoerungSeit := some ⟨2023, 7, 1⟩ } .keine {}
        = some ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.SchFG
