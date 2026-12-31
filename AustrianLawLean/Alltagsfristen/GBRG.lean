import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GBRG.Registrierung

/-!
# Änderungsmeldung an das Gesundheitsberuferegister (§ 17 Abs 1 GBRG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Änderungen an das Gesundheitsberuferegister binnen eines Monats melden (§ 17 GBRG) | `gbrg_meldung_ein_monat`

namespace AustrianLawLean.Alltagsfristen.GBRG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Änderung von Name, Wohnsitz, Berufssitz oder Dienstgeber (§ 17 Abs 1). -/
  | aenderungsmeldung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aenderungsmeldung => .monate 1

def beginn : Zeile → Beginn
  | .aenderungsmeldung => .eintrittAenderung

def frei : Zeile → Frei
  | .aenderungsmeldung => .ohneHeiligabend

/-- Änderung am 15. Jänner 2027: Die Meldung am 15. Februar (Montag) ist rechtzeitig, am 16. Februar nicht. -/
theorem gbrg_meldung_ein_monat :
    dauer .aenderungsmeldung = .monate 1 ∧
    AustrianLawLean.GBRG.Registrierung.meldungRechtzeitigW ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = ja ∧
    AustrianLawLean.GBRG.Registrierung.meldungRechtzeitigW ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GBRG
