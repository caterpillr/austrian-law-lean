import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SanG.Kompetenzen
import AustrianLawLean.SanG.Ruhen

/-!
# Sanitätergesetz: Überprüfung bei der Intubationsberechtigung für die Fristen-Seite (§ 51 Abs 3 bis 5 SanG)

Eine Zeile der Fristen-Seite. Die allgemeine Fortbildung und Rezertifizierung aller Sanitäter steht dort schon im Text.

## Geltungsbeginn

§ 51 gilt in der gelesenen Fassung; die Zeile gibt den Stand vom 30. Dezember 2026 wieder.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Überprüfung alle zwei Jahre bei Intubationsberechtigung (§ 51 SanG) | `sang_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.SanG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Überprüfung der Kenntnisse bei der besonderen Notfallkompetenz Intubation (§ 51 Abs 3). -/
  | intubationUeberpruefen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .intubationUeberpruefen => .jahre 2

def beginn : Zeile → Beginn
  | .intubationUeberpruefen => .eintrittEreignis

def frei : Zeile → Frei
  | .intubationUeberpruefen => .offen

/-- Letzte erfolgreiche Überprüfung am 1. März 2026 (Abschluss 2018): am 28. Februar 2028 besteht die Berechtigung, am 2. März
2028 nicht mehr; ohne rechtzeitige Überprüfung ruht sie. -/
theorem sang_fristen_uebersicht :
    dauer .intubationUeberpruefen = .jahre 2 ∧
    AustrianLawLean.SanG.Kompetenzen.besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2028, 2, 28⟩ = .ja ∧
    AustrianLawLean.SanG.Kompetenzen.besondereBefristet ⟨2018, 3, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2028, 3, 2⟩ = .nein ∧
    AustrianLawLean.SanG.Ruhen.intubationRuht false true = true := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SanG
