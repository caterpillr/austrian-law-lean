import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UVG.Hoehe

/-!
# Fristen aus dem Unterhaltsvorschussgesetz für die Übersicht (§ 18 UVG)

Eine Zeile der Fristen-Seite: der Antrag auf Weitergewährung (§ 18 Abs 1 Z 1), spätestens drei Monate nach Ablauf des letzten Zahlmonats.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weitergewährung des Unterhaltsvorschusses (§ 18 UVG) | `uvg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.UVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Weitergewährung (§ 18 Abs 1 Z 1). -/
  | weitergewaehrung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .weitergewaehrung => .monate 3

def beginn : Zeile → Beginn
  | .weitergewaehrung => .eintrittEreignis

def frei : Zeile → Frei
  | .weitergewaehrung => .offen

/-- Letzter Zahlmonat Jänner 2026: am 30. April 2026 rechtzeitig, am 4. Mai 2026 nicht mehr. -/
theorem uvg_fristen_uebersicht :
    (dauer .weitergewaehrung).zahl = 3 ∧
    AustrianLawLean.UVG.Hoehe.weitergewaehrung ⟨2026, 1, 1⟩ ⟨2026, 4, 30⟩ false false = some true ∧
    AustrianLawLean.UVG.Hoehe.weitergewaehrung ⟨2026, 1, 1⟩ ⟨2026, 5, 4⟩ false false = some false := by decide +kernel

end AustrianLawLean.Alltagsfristen.UVG
