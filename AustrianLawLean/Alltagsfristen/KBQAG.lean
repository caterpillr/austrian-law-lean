import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KBQAG.Dienstleistung

/-!
# Dienstleistung aus einem anderen EU-Staat in Kärnten: Frist der Behörde für die Überprüfung (§ 17 K-BQAG)

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Monatsfrist der Überprüfung vor einer Dienstleistung (§ 17 K-BQAG) | `kbqag_frist_der_ueberpruefung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KBQAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überprüfung der Berufsqualifikation vor der ersten Dienstleistung (§ 17 K-BQAG). -/
  | pruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .pruefung => .monate 1

def beginn : Zeile → Beginn
  | .pruefung => .vollstaendigeAnzeigeCamping

def frei : Zeile → Frei
  | .pruefung => .auchHeiligabend

/-- Anzeige mit vollständigen Unterlagen am 1. März 2026, keine mitgeteilten Schwierigkeiten: am 1. April noch nicht, am 2. April schon. -/
theorem kbqag_frist_der_ueberpruefung :
    dauer .pruefung = .monate 1 ∧
    AustrianLawLean.KBQAG.dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true .ja .nein .keineEntscheidung = some .nein ∧
    AustrianLawLean.KBQAG.dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keineEntscheidung = some .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.KBQAG
