import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ADBG.Verfahren
import AustrianLawLean.ADBG.Pflichten

/-!
# Fristen des Anti-Doping-Bundesgesetzes für die Übersicht (§§ 23, 25 ADBG 2021)

## Geltungsbeginn

Die §§ 23 und 25 ADBG 2021 gelten seit 1. Jänner 2021 (§ 35 Abs 1); die gebundenen Funktionen geben davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfung durch die Schiedskommission, Verpflichtungserklärung (§ 23 Abs 1, § 25 Abs 2 ADBG 2021) | `adbg_ueberpruefung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.ADBG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Begehren auf Überprüfung durch die Schiedskommission (§ 23 Abs 1 ADBG 2021). -/
  | ueberpruefung
  /-- Verpflichtungserklärung an den Bundes-Sportfachverband (§ 25 Abs 2 ADBG 2021). -/
  | verpflichtungserklaerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ueberpruefung => .wochen 4
  | .verpflichtungserklaerung => .wochen 2

def beginn : Zeile → Beginn
  | .ueberpruefung => .zustellung
  | .verpflichtungserklaerung => .anforderung

def frei : Zeile → Frei
  | .ueberpruefung => .offen
  | .verpflichtungserklaerung => .offen

/-- Zustellung am 3. März 2027: am 31. März ist das Begehren rechtzeitig, am 1. April nicht. -/
theorem adbg_ueberpruefung_frist :
    dauer .ueberpruefung = .wochen 4 ∧
    AustrianLawLean.ADBG.Verfahren.begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = ja ∧
    AustrianLawLean.ADBG.Verfahren.begehrenRechtzeitig .entscheidungOeadr ⟨2026, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = nein := by
  decide +kernel

/-- Aufforderung am 3. März 2027: am 17. März ist die Erklärung rechtzeitig, am 18. März nicht. -/
theorem adbg_erklaerung_frist :
    dauer .verpflichtungserklaerung = .wochen 2 ∧
    AustrianLawLean.ADBG.Pflichten.erklaerungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ = ja ∧
    AustrianLawLean.ADBG.Pflichten.erklaerungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 18⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.ADBG
