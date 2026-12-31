import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirStrG.Interessentschaft

/-!
# Frist des Tiroler Straßengesetzes für die Übersicht (§ 23 Abs 2)

## Geltungsbeginn

Die gebundene Funktion gibt vor 2000 `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vorstellung gegen die Beitragsvorschreibung der Straßeninteressentschaft (Tiroler Straßengesetz § 23 Abs 2) | `tirstrg_vorstellung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.TirStrG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vorstellung gegen die Beitragsvorschreibung (§ 23 Abs 2 Satz 3). -/
  | vorstellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vorstellung => .wochen 2

def beginn : Zeile → Beginn
  | .vorstellung => .zustellung

def frei : Zeile → Frei
  | .vorstellung => .ohneHeiligabend

/-- Zustellung am 5. Juni 2026: Vorstellung am 19. Juni rechtzeitig, am 20. Juni nicht. Zustellung am 6. Juni (Ende am Samstag): am Montag,
22. Juni, noch rechtzeitig. -/
theorem tirstrg_vorstellung_frist :
    dauer .vorstellung = .wochen 2 ∧
    AustrianLawLean.TirStrG.Interessentschaft.vorstellungRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 19⟩ = some ja ∧
    AustrianLawLean.TirStrG.Interessentschaft.vorstellungRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 20⟩ = some nein ∧
    AustrianLawLean.TirStrG.Interessentschaft.vorstellungRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 6, 22⟩ = some ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirStrG
