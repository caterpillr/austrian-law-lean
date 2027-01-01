import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgMBG.Abfertigung
import AustrianLawLean.SbgMBG.Kuendigung
import AustrianLawLean.SbgMBG.Urlaub

/-!
# Fristen aus dem Salzburger Magistrats-Bedienstetengesetz für die Übersicht (§§ 26, 27, 79, 200, 202 MBG)

Die Zeilen der Fristen-Seite zu Urlaubsverfall, Anfechtung der Kündigung und Kündigungsfrist der Stadt Salzburg. Die Rechnung
kommt aus `SbgMBG.Urlaub` und `SbgMBG.Kuendigung`; dort stehen Verschiebung, Mindesturlaub und das Unionsrecht.

## Geltungsbeginn

§ 79 Abs 1 MBG in der Fassung seit 1. September 2012 (`SbgMBG.Urlaub`, Kopf). Die Zeile gilt für Urlaubsjahre ab dann.
Die Zeilen zur Kündigung folgen `SbgMBG.Kuendigung`.
Die Zeilen zur Abfertigung folgen `SbgMBG.Abfertigung`: § 202 Abs 3 nur für Dienstverhältnisse, die vor dem 1. Jänner 2003
begonnen haben (Abs 1), § 200 Abs 3 nur beim Ausscheiden ohne Anspruch auf laufenden Ruhegenuss (Abs 1).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Urlaubsverfall, Anfechtung und Kündigungsfrist bei der Stadt Salzburg (§§ 26, 27, 79 MBG), Abfertigung nach Heirat oder Geburt (§§ 200, 202 MBG) | `sbg_mbg_urlaub_ein_jahr`, `sbg_mbg_kuendigung_fristen`, `sbg_mbg_abfertigung_fristen`, `sbg_mbg_abfertigung_karenz_zwei_monate`

namespace AustrianLawLean.Alltagsfristen.SbgMBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verbrauch des Erholungsurlaubs vor dem Verfall. -/
  | urlaubVerfall
  /-- Anfechtung der Kündigung vor Gericht (§ 26 Abs 6). -/
  | anfechtung
  /-- Kündigungsfrist nach zwei bis unter fünf Jahren (§ 27). -/
  | kuendigungsfrist
  /-- Kündigung mit Abfertigung nach Heirat oder Geburt (§ 202 Abs 3). -/
  | abfertigungKuendigung
  /-- Austritt mit Abfertigung nach der Geburt eines Kindes (§ 200 Abs 3). -/
  | abfertigungAustritt
  /-- Kündigung mit Abfertigung vor dem Ende einer Karenz (§ 202 Abs 3 Z 5). -/
  | abfertigungKarenz
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .urlaubVerfall => .jahre 1
  | .anfechtung => .monate 6
  | .kuendigungsfrist => .monate 2
  | .abfertigungKuendigung => .monate 6
  | .abfertigungAustritt => .jahre 6
  | .abfertigungKarenz => .monate 2

def beginn : Zeile → Beginn
  | .urlaubVerfall => .urlaubsjahrEnde
  | .anfechtung => .zugangKuendigung
  | .kuendigungsfrist => .zugangKuendigung
  | .abfertigungKuendigung => .eintrittEreignis
  | .abfertigungAustritt => .entbindung
  | .abfertigungKarenz => .karenzEnde

def frei : Zeile → Frei
  | .urlaubVerfall => .offen
  | .anfechtung => .offen
  | .kuendigungsfrist => .offen
  | .abfertigungKuendigung => .offen
  | .abfertigungAustritt => .offen
  | .abfertigungKarenz => .offen

/-- Ein Jahr nach dem Ende des Urlaubsjahres 2026: am 31. Dezember 2027 nicht verfallen, am Tag danach verfallen, wenn keine Verschiebung
nach § 79 Abs 2 bis 4 vorliegt und es nicht um den unionsrechtlichen Mindesturlaub geht. -/
theorem sbg_mbg_urlaub_ein_jahr :
    dauer .urlaubVerfall = .jahre 1 ∧
    AustrianLawLean.SbgMBG.Urlaub.verfallen 2026 ⟨2027, 12, 31⟩ false none none false .offen = .nein ∧
    AustrianLawLean.SbgMBG.Urlaub.verfallen 2026 ⟨2028, 1, 1⟩ false none none false .offen = .ja := by decide +kernel

open AustrianLawLean.SbgMBG.Kuendigung in
/-- Anfechtung: Zugang 15. März 2027, rechtzeitig bis 15. September. Kündigungsfrist: nach zwei bis unter fünf Jahren zwei Monate. -/
theorem sbg_mbg_kuendigung_fristen :
    dauer .anfechtung = .monate 6 ∧ dauer .kuendigungsfrist = .monate 2 ∧
    anfechtungRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    anfechtungRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2022, 3, 1⟩ 0 = some (.monate 2) := by decide +kernel

open AustrianLawLean.SbgMBG.Abfertigung in
/-- Abfertigung: Kündigung binnen sechs Monaten nach der Eheschließung am 15. März 2025 bis 15. September; nach einer Geburt am
15. März 2025 mit dem Austritt sechs Jahre, also bis 15. März 2031. -/
theorem sbg_mbg_abfertigung_fristen :
    dauer .abfertigungKuendigung = .monate 6 ∧ dauer .abfertigungAustritt = .jahre 6 ∧
    binnenMonaten ⟨2025, 3, 15⟩ 6 ⟨2025, 9, 15⟩ = .ja ∧ binnenMonaten ⟨2025, 3, 15⟩ 6 ⟨2025, 9, 16⟩ = .nein ∧
    binnenMonaten ⟨2025, 3, 15⟩ 72 ⟨2031, 3, 15⟩ = .ja ∧ binnenMonaten ⟨2025, 3, 15⟩ 72 ⟨2031, 3, 18⟩ = .nein := by decide +kernel

open AustrianLawLean.SbgMBG.Abfertigung in
/-- Karenz bis 30. Juni 2027: die Kündigung am 30. April zählt, am 1. Mai nicht mehr. -/
theorem sbg_mbg_abfertigung_karenz_zwei_monate :
    dauer .abfertigungKarenz = .monate 2 ∧
    anlassErfuellt ⟨2027, 4, 30⟩ (.karenz ⟨2027, 6, 30⟩) = .ja ∧
    anlassErfuellt ⟨2027, 5, 1⟩ (.karenz ⟨2027, 6, 30⟩) = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgMBG
