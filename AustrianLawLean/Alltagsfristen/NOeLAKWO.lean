import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeLAKWO.Wahl

/-!
# Berichtigung des Wählerverzeichnisses der NÖ Landarbeiterkammer (§ 19 NÖ LAK-WO)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Berichtigungsantrag zur Wahl der NÖ Landarbeiterkammer binnen 14 Tagen (§ 19 Abs 1 NÖ LAK-WO) | `noe_lak_berichtigung_vierzehn_tage`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.NOeLAKWO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Berichtigungsantrag zum Wählerverzeichnis (§ 19). -/
  | berichtigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .berichtigung => .tage 14

def beginn : Zeile → Beginn
  | .berichtigung => .eintrittEreignis

def frei : Zeile → Frei
  | .berichtigung => .auchHeiligabend

/-- Stichtag 1. Februar 2027, Einsichtsfrist ab 1. März: Am 15. März ist der Antrag rechtzeitig, am 16. März nicht. -/
theorem noe_lak_berichtigung_vierzehn_tage :
    dauer .berichtigung = .tage 14 ∧
    AustrianLawLean.NOeLAKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    AustrianLawLean.NOeLAKWO.Wahl.berichtigungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 3, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.NOeLAKWO
