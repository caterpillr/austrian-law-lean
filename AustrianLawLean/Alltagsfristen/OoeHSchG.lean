import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeHSchG.Hinweisgeber

/-!
# Oberösterreich: Hinweisgeber, Fristen für die Fristen-Seite (§§ 6, 19)

Zwei Zeilen der Fristen-Seite: die Rückmeldung der internen Meldestelle und die Ansprüche nach einer Vergeltungsmaßnahme. Ob ein Ende an einem freien
Tag rückt, bleibt offen.

## Geltungsbeginn

Die Zeilen geben den Stand vom 30. Dezember 2026 wieder; frühere Fassungen behandelt das Modul `OoeHSchG/Hinweisgeber`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Oberösterreich, Meldestelle und Vergeltung nach einem Hinweis (§§ 6, 19 Oö. HSchG) | `ooe_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.OoeHSchG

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
theorem ooe_fristen_uebersicht :
    dauer .rueckmeldung = .monate 3 ∧ dauer .ansprueche = .monate 6 ∧
    AustrianLawLean.OoeHSchG.Hinweisgeber.rueckmeldungRechtzeitig ⟨⟨2026, 3, 2⟩, false, some ⟨2026, 3, 5⟩⟩ ⟨2026, 6, 6⟩ = some .nein ∧
    AustrianLawLean.OoeHSchG.Hinweisgeber.anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧
    AustrianLawLean.OoeHSchG.Hinweisgeber.anspruchRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.OoeHSchG
