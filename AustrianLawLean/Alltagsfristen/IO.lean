import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.IO.Abschoepfung

/-!
# Fristen aus der IO für die Übersicht (§ 201 Abs 2 IO)

Die Zeile der Fristen-Seite: der Antrag beim Tilgungsplan (§ 201 Abs 2 Z 1). Er führt nicht von selbst zum Verlust, sondern nur auf Antrag eines Gläubigers und nicht im Fall des Abs 3; das steht in der Zeile.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag beim Tilgungsplan (§ 201 Abs 2 IO) | `io_tilgung_dreissig_tage`

namespace AustrianLawLean.Alltagsfristen.IO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 201 Abs 2 Z 1. -/
  | tilgungsantrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .tilgungsantrag => .tage 30

def beginn : Zeile → Beginn
  | .tilgungsantrag => .bekanntgabe

def frei : Zeile → Frei
  | .tilgungsantrag => .offen

/-- § 201 Abs 2 Z 1: Die 30 Tage der Zeile rechnet `IO.Abschoepfung.dreissigTage` (30 Tage ab der Bekanntmachung, am freien Tag verschoben): nach dem 1. März 2027 endet die Frist am 31. März. -/
theorem io_tilgung_dreissig_tage :
    dauer .tilgungsantrag = .tage 30 ∧
    AustrianLawLean.IO.Abschoepfung.dreissigTage ⟨2027, 3, 1⟩ = (⟨2027, 3, 31⟩ : AustrianLawLean.ZPO.Verfahrensgang.Datum).toTag := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.IO
