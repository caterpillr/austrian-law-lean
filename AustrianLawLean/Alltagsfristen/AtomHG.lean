import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AtomHG.Haftung

/-!
# Verjährung nach dem Atomhaftungsgesetz (§ 20 AtomHG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ansprüche nach dem Atomhaftungsgesetz verjähren in drei Jahren (§ 20 AtomHG) | `atomhg_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.AtomHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verjährung drei Jahre ab Kenntnis (§ 20). -/
  | atomschaden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .atomschaden => .jahre 3

def beginn : Zeile → Beginn
  | .atomschaden => .kenntnisVomSchaden

def frei : Zeile → Frei
  | .atomschaden => .ohneHeiligabend

/-- Kenntnis am 1. Juni 2021: Am 3. Juni 2024 (Montag) ist noch nicht verjährt; ab dem 4. Juni steht „nein“ nicht mehr fest. -/
theorem atomhg_drei_jahre :
    dauer .atomschaden = .jahre 3 ∧
    AustrianLawLean.AtomHG.Haftung.verjaehrungsWertung AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 3⟩ = nein ∧
    AustrianLawLean.AtomHG.Haftung.verjaehrungsWertung AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 4⟩ = offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.AtomHG
