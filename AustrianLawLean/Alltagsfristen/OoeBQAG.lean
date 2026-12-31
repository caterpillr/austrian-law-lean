import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeBQAG.Dienstleistung

/-!
# Dienstleistung aus einem anderen EU-Staat in Oberösterreich: Frist der Behörde für die Überprüfung (§ 15 Oö. BQAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Oberösterreich, Monatsfrist der Überprüfung vor einer Dienstleistung (§ 15 Oö. BQAG) | `ooebqag_frist_der_ueberpruefung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.OoeBQAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überprüfung der Berufsqualifikation vor der ersten Dienstleistung (§ 15 Oö. BQAG). -/
  | pruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .pruefung => .monate 1

def beginn : Zeile → Beginn
  | .pruefung => .vollstaendigeAnzeigeCamping

def frei : Zeile → Frei
  | .pruefung => .auchHeiligabend

/-- Anzeige mit vollständigen Unterlagen am 1. März 2026, keine mitgeteilten Schwierigkeiten: am 1. April noch nicht, am 2. April schon. -/
theorem ooebqag_frist_der_ueberpruefung :
    dauer .pruefung = .monate 1 ∧
    AustrianLawLean.OoeBQAG.dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true .ja .nein .keinBescheid = some .nein ∧
    AustrianLawLean.OoeBQAG.dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keinBescheid = some .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeBQAG
