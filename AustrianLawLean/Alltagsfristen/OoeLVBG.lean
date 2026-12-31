import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeLVBG.Teilzeit

/-!
# Frist aus dem Oö. Landes-Vertragsbedienstetengesetz für die Übersicht: Karenz statt Teilzeit (§ 25a Abs 7)

Die Woche läuft ab dem Tag, an dem über die Teilzeit keine Einigung zustande kam.

## Geltungsbeginn

Die gebundene Funktion gibt vor dem 1. August 2021 `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Karenz statt Teilzeit binnen einer Woche (§ 25a Abs 7 Oö. LVBG) | `oolvbg_karenz_statt_woche`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.OoeLVBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  | karenzStattTeilzeit
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .karenzStattTeilzeit => .wochen 1

def beginn : Zeile → Beginn
  | .karenzStattTeilzeit => .bekanntgabe

def frei : Zeile → Frei
  | .karenzStattTeilzeit => .ohneHeiligabend

/-- § 25a Abs 7: keine Einigung am Freitag, 8. Jänner 2027: die Meldung am 15. Jänner ist rechtzeitig, am 16. Jänner nicht. -/
theorem oolvbg_karenz_statt_woche :
    dauer .karenzStattTeilzeit = .wochen 1 ∧
    AustrianLawLean.OoeLVBG.Teilzeit.karenzMeldung ⟨2027, 1, 8⟩ ⟨2027, 1, 15⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    AustrianLawLean.OoeLVBG.Teilzeit.karenzMeldung ⟨2027, 1, 8⟩ ⟨2027, 1, 16⟩ ⟨2026, 3, 10⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.OoeLVBG
