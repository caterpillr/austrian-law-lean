import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkHSchG.Hinweisgeber

/-!
# Steiermark: Vergeltung nach einem Hinweis, Frist für die Fristen-Seite (§ 20 Abs 1 StHSchG)

Eine Zeile der Fristen-Seite, für Landes-, Gemeinde- und Gemeindeverbandsbedienstete.

## Geltungsbeginn

§ 20 gilt in der gelesenen Fassung seit dem 27. Februar 2026; bei früherer Kenntnis antwortet die Funktion `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Maßnahme wegen eines Hinweises bekämpfen (§ 20 StHSchG) | `sthschg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.StHSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Unwirksamkeit einer Vergeltungsmaßnahme geltend machen (§ 20 Abs 1). -/
  | vergeltungUnwirksam
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vergeltungUnwirksam => .monate 3

def beginn : Zeile → Beginn
  | .vergeltungUnwirksam => .kenntnisEreignis

def frei : Zeile → Frei
  | .vergeltungUnwirksam => .offen

/-- Kenntnis am 2. März 2026: bis 2. Juni rechtzeitig, am 3. Juni nicht mehr. -/
theorem sthschg_fristen_uebersicht :
    dauer .vergeltungUnwirksam = .monate 3 ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StHSchG
