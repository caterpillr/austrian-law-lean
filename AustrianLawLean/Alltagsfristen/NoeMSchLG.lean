import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeVKG.Teilzeit
import AustrianLawLean.NoeMSchLG.Mutterschutz
import AustrianLawLean.NoeMSchLG.Teilzeit

/-!
# Schutzfrist, Karenz und Elternteilzeit für Landesbedienstete in Niederösterreich (NÖ MSchLG, NÖ VKUG)

Die Zeilen auf der Seite Fristen: §§ 4, 15, 15b und 15f NÖ MSchLG und § 11 NÖ VKUG.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schutzfrist nach der Geburt für NÖ Landesbedienstete, acht bis sechzehn Wochen; Karenzmeldungen der Mutter (§§ 4, 15, 15b NÖ MSchLG); Meldefristen der Elternteilzeit (§ 11 NÖ VKUG, § 15f NÖ MSchLG) | `noe_schutzfrist_acht_wochen`, `noe_karenz_meldungen`, `noe_teilzeit_meldefristen`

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
  /-- Der Vater ohne Karenz meldet die Teilzeit zum frühestmöglichen Beginn (§ 11 Abs 6 NÖ VKUG). -/
  | vaterTeilzeit
  /-- Die Mutter meldet die Teilzeit im Anschluss (§ 15f Abs 7 NÖ MSchLG). -/
  | mutterAnschluss
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schutzfristNachGeburt => .wochen 8
  | .karenzBekanntgabe => .wochen 8
  | .aufschubAbsicht => .monate 18
  | .vaterTeilzeit => .wochen 8
  | .mutterAnschluss => .monate 3

def beginn : Zeile → Beginn
  | .schutzfristNachGeburt => .entbindung
  | .karenzBekanntgabe => .entbindung
  | .aufschubAbsicht => .entbindung
  | .vaterTeilzeit => .entbindung
  | .mutterAnschluss => .karenzEnde

def frei : Zeile → Frei
  | .schutzfristNachGeburt => .keine
  | .karenzBekanntgabe => .offen
  | .aufschubAbsicht => .offen
  | .vaterTeilzeit => .offen
  | .mutterAnschluss => .offen

def zusatz : Zeile → Zusatz
  | .schutzfristNachGeburt => .hoechstens (.wochen 16)
  | .karenzBekanntgabe => .hoechstens (.wochen 16)
  | .aufschubAbsicht => .keiner
  | .vaterTeilzeit => .keiner
  | .mutterAnschluss => .keiner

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

/-- Bei Geburt am 1. März 2027 ist die Meldung des Vaters am 26. April rechtzeitig, am Tag danach nicht; bei Ende der Karenz am
    1. Juni 2027 meldet die Mutter am 1. März rechtzeitig, am 2. März nicht. -/
theorem noe_teilzeit_meldefristen :
    dauer .vaterTeilzeit = .wochen 8 ∧ dauer .mutterAnschluss = .monate 3 ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    AustrianLawLean.NOeVKG.Teilzeit.meldungTeilzeitFruehestens .art5 AustrianLawLean.Grundlagen.Fristende.kalender2026
        ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.NoeMSchLG.Teilzeit.meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NoeMSchLG
