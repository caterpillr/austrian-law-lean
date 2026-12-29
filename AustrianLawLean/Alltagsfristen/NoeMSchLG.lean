import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NoeMSchLG.Mutterschutz

/-!
# Schutzfrist nach der Geburt für Landesbedienstete in Niederösterreich (§ 4 Abs 1 NÖ Mutterschutz-Landesgesetz)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schutzfrist nach der Geburt für NÖ Landesbedienstete, acht bis sechzehn Wochen; Karenzmeldungen der Mutter (§§ 4, 15, 15b NÖ MSchLG) | `noe_schutzfrist_acht_wochen`, `noe_karenz_meldungen`

namespace AustrianLawLean.Alltagsfristen.NoeMSchLG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei Zusatz)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschäftigungsverbot nach der Entbindung (§ 4 Abs 1). -/
  | schutzfristNachGeburt
  /-- Bekanntgabe von Beginn und Dauer des Karenzurlaubs (§ 15 Abs 5 Satz 1). -/
  | karenzBekanntgabe
  /-- Meldung der Absicht, Karenz aufzuschieben (§ 15b Abs 4 Z 1). -/
  | aufschubAbsicht
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schutzfristNachGeburt => .wochen 8
  | .karenzBekanntgabe => .wochen 8
  | .aufschubAbsicht => .monate 18

def beginn : Zeile → Beginn
  | .schutzfristNachGeburt => .entbindung
  | .karenzBekanntgabe => .entbindung
  | .aufschubAbsicht => .entbindung

def frei : Zeile → Frei
  | .schutzfristNachGeburt => .keine
  | .karenzBekanntgabe => .offen
  | .aufschubAbsicht => .offen

def zusatz : Zeile → Zusatz
  | .schutzfristNachGeburt => .hoechstens (.wochen 16)
  | .karenzBekanntgabe => .hoechstens (.wochen 16)
  | .aufschubAbsicht => .keiner

/-- Geburt am 1. März 2027: Schutzfrist bis 26. April, bei Früh-, Mehrlings- oder Kaiserschnittgeburt bis 24. Mai; Arbeit ab dem Tag danach. -/
theorem noe_schutzfrist_acht_wochen :
    dauer .schutzfristNachGeburt = .wochen 8 ∧ zusatz .schutzfristNachGeburt = .hoechstens (.wochen 16) ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.beschaeftigungErlaubtAb ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 27⟩ := by decide +kernel

/-- Geburt am 1. März 2027: Die Bekanntgabe nach § 15 Abs 5 ist bis zum Ende der Schutzfrist (26. April, mit zwölf Wochen 24. Mai) fällig.
Die Absicht des Aufschubs ist bis zum Ablauf des 18. Lebensmonats, dem 31. August 2028, zu melden. -/
theorem noe_karenz_meldungen :
    dauer .karenzBekanntgabe = dauer .schutzfristNachGeburt ∧ dauer .aufschubAbsicht = .monate 18 ∧
    AustrianLawLean.NoeMSchLG.Mutterschutz.schutzEnde ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NOeVKG.Karenzurlaub.fristEnde ⟨2027, 3, 1⟩ 18 = ⟨2028, 8, 31⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.NoeMSchLG
