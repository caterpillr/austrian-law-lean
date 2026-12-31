import AustrianLawLean.GentechnikVorsorge.Fristen
import AustrianLawLean.Alltagsfristen.Uebersicht

/-!
# Fristen für die Übersichtsseiten: Gentechnik-Vorsorge in Kärnten und im Burgenland

Die Zeilen der Seite site/fristen.md stehen in site/beitraege/fristen/GentechnikVorsorge.md.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gentechnik-Vorsorge in Kärnten und im Burgenland (Zeilen der Übersichtsseite Fristen) | `dauer`, `beginn`, `frei`

namespace AustrianLawLean.Alltagsfristen.GentechnikVorsorge

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.GentechnikVorsorge.Fristen (anzeigeRechtzeitig entschaedigungRechtzeitig)
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Anzeige (Kärnten § 4 Abs 1) bzw. Antrag (Burgenland § 4 Abs 2) vor der Nutzung. -/
  | anzeige
  /-- Geltendmachung des Schadens (Kärnten § 12 Abs 3, Burgenland § 11 Abs 3). -/
  | entschaedigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .anzeige => .monate 3
  | .entschaedigung => .monate 2

def beginn : Zeile → Beginn
  | .anzeige => .eintrittEreignis
  | .entschaedigung => .kenntnisVomSchaden

def frei : Zeile → Frei
  | .anzeige => .offen
  | .entschaedigung => .offen

/-- Drei Monate vor dem 2. Juni 2027 ist der 2. März: an diesem Tag rechtzeitig, am 3. März zu spät. -/
theorem gentechnik_anzeige_drei_monate :
    dauer .anzeige = .monate 3 ∧ anzeigeRechtzeitig ⟨2025, 1, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ = .ja ∧
    anzeigeRechtzeitig ⟨2025, 1, 1⟩ ⟨2027, 3, 3⟩ ⟨2027, 6, 2⟩ = .nein := by
  decide +kernel

/-- Kenntnis am 11. Jänner 2027: am 11. März rechtzeitig, am 12. März zu spät. -/
theorem gentechnik_entschaedigung_zwei_monate :
    dauer .entschaedigung = .monate 2 ∧
    entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .nein = .ja ∧
    entschaedigungRechtzeitig ⟨2018, 1, 1⟩ Regel.zivilrecht ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ .nein = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GentechnikVorsorge
