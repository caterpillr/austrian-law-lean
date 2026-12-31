import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnChancG.Pflichten

/-!
# Frist zur Änderungsanzeige nach § 29 K-ChG

## Geltungsbeginn

§ 29 K-ChG in der gelesenen Fassung seit 29. November 2024; die gebundene Funktion `anzeigeRechtzeitig` hat einen Stichtag und gibt davor `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Frist zur Änderungsanzeige nach § 29 K-ChG | `ktn_chg_aenderung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.KtnChG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Änderung maßgeblicher Umstände (§ 29 Abs 1 K-ChG). -/
  | aenderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aenderung => .wochen 4

def beginn : Zeile → Beginn
  | .aenderung => .kenntnisTatsachen

def frei : Zeile → Frei
  | .aenderung => .offen

/-- Kenntnis am 1. März 2027: am 30. März (nach dem Ostermontag) ist die Anzeige rechtzeitig, am 31. März nicht. -/
theorem ktn_chg_aenderung_frist :
    dauer .aenderung = .wochen 4 ∧
    AustrianLawLean.KtnChancG.Pflichten.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some ja ∧
    AustrianLawLean.KtnChancG.Pflichten.anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnChG
