import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkHSchG.Hinweisgeber

/-!
# Steiermark: Hinweisgeber, Fristen für die Fristen-Seite (§§ 11, 20 StHSchG)

Zwei Zeilen der Fristen-Seite: die Rückmeldung der internen Meldestelle und, für Landes-, Gemeinde- und Gemeindeverbandsbedienstete, die Unwirksamkeit
einer Vergeltungsmaßnahme.

## Geltungsbeginn

§ 20 gilt in der gelesenen Fassung seit dem 27. Februar 2026; bei früherer Kenntnis antwortet die Funktion `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Meldestelle und Vergeltung nach einem Hinweis (§§ 11, 20 StHSchG) | `sthschg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.StHSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rückmeldung der internen Meldestelle (§ 11 Abs 5). -/
  | rueckmeldung
  /-- Unwirksamkeit einer Vergeltungsmaßnahme geltend machen (§ 20 Abs 1). -/
  | vergeltungUnwirksam
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rueckmeldung => .monate 3
  | .vergeltungUnwirksam => .monate 3

def beginn : Zeile → Beginn
  | .rueckmeldung => .eintrittEreignis
  | .vergeltungUnwirksam => .kenntnisEreignis

def frei : Zeile → Frei
  | .rueckmeldung => .offen
  | .vergeltungUnwirksam => .offen

/-- Meldung beziehungsweise Kenntnis am 2. März 2026: Rückmeldung und Unwirksamkeit bis 2. Juni, Schadenersatz bis 2. September. -/
theorem sthschg_fristen_uebersicht :
    dauer .vergeltungUnwirksam = .monate 3 ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = .ja ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.unwirksamkeitRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = .nein ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.schadenersatzRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    AustrianLawLean.StmkHSchG.Hinweisgeber.rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    dauer .rueckmeldung = .monate 3 := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StHSchG
