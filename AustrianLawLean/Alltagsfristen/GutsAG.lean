import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GutsAG.Ersatz
import AustrianLawLean.GutsAG.Dienstwohnung

/-!
# Fristen des Gutsangestelltengesetzes für die Übersicht (§§ 23, 34)

## Geltungsbeginn

Die §§ 23 und 34 gelten seit 1. November 1923. Die gebundenen Funktionen geben vor 2000 `none` (Wochentage erst ab dann gerechnet).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ersatzansprüche, Räumung der Dienstwohnung (GutsAngG §§ 23, 34) | `gutsag_klage_frist`, `gutsag_raeumung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GutsAG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ersatzansprüche gerichtlich geltend machen (§ 34). -/
  | klage
  /-- Räumung der Dienstwohnung nach dem Tod, eigener Haushalt (§ 23 Abs 1). -/
  | raeumungTod
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .klage => .monate 6
  | .raeumungTod => .monate 1

def beginn : Zeile → Beginn
  | .klage => .anspruchErhebbar
  | .raeumungTod => .todArbeitnehmer

def frei : Zeile → Frei
  | .klage => .ohneHeiligabend
  | .raeumungTod => .ohneHeiligabend

/-- Anspruch am 2. März 2027 erhebbar: Klage am 2. September rechtzeitig, am 3. September nicht. -/
theorem gutsag_klage_frist :
    dauer .klage = .monate 6 ∧
    AustrianLawLean.GutsAG.Ersatz.klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ false = some ja ∧
    AustrianLawLean.GutsAG.Ersatz.klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ false = some nein := by
  decide +kernel

/-- Tod am 9. März 2026 mit eigenem Haushalt: die Frist endet am 9. April. -/
theorem gutsag_raeumung_frist :
    dauer .raeumungTod = .monate 1 ∧
    AustrianLawLean.GutsAG.Dienstwohnung.raeumungNachTod ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 4, 9⟩)) := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GutsAG
