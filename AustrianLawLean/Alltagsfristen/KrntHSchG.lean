import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntHSchG.Hinweisgeber

/-!
# Kärnten: Hinweisgeber, Fristen für die Fristen-Seite (§§ 10, 17)

Zwei Zeilen der Fristen-Seite: die Rückmeldung der internen Meldestelle und die Ansprüche nach einer Vergeltungsmaßnahme. Ob ein Ende an einem freien
Tag rückt, bleibt offen.

## Geltungsbeginn

Die Zeilen geben den Stand vom 30. Dezember 2026 wieder; frühere Fassungen behandelt das Modul `KrntHSchG/Hinweisgeber`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Meldestelle und Vergeltung nach einem Hinweis (§§ 10, 17 K-HSchG) | `krnt_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.KrntHSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rückmeldung der internen Meldestelle. -/
  | rueckmeldung
  /-- Ansprüche nach einer Vergeltungsmaßnahme. -/
  | ansprueche
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rueckmeldung => .monate 3
  | .ansprueche => .monate 6

def beginn : Zeile → Beginn
  | .rueckmeldung => .eintrittEreignis
  | .ansprueche => .kenntnisEreignis

def frei : Zeile → Frei
  | .rueckmeldung => .offen
  | .ansprueche => .offen

/-- Beide Fristen am Modell: letzter Tag ja, Tag danach nein. -/
theorem krnt_fristen_uebersicht :
    dauer .rueckmeldung = .monate 3 ∧ dauer .ansprueche = .monate 6 ∧
    AustrianLawLean.KrntHSchG.Hinweisgeber.rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false⟩ ⟨2026, 6, 3⟩ = some .nein ∧
    AustrianLawLean.KrntHSchG.Hinweisgeber.anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    AustrianLawLean.KrntHSchG.Hinweisgeber.anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KrntHSchG
