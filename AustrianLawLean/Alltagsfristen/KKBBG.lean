import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KKBBG.Bewilligung

/-!
# Fristen aus dem Kärntner Kinderbildungs- und -betreuungsgesetz für die Übersicht (§§ 6, 8, 9)

Die Zeilen der Fristen-Seite für Trägerinnen: Antrag auf Bewilligung, Anzeige einer Änderung und Bekanntgabe der Auflassung. Die
Fristen laufen rückwärts; fällt der berechnete Tag auf einen freien Tag, ist die Rechtzeitigkeit offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, Antrag, Anzeige und Auflassung einer Kinderbetreuung (§§ 6, 8, 9 K-KBBG) | `kkbbg_antrag_vier_monate`, `kkbbg_auflassung_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.KKBBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Bewilligung vor Betriebsaufnahme (§ 6 Abs 2). -/
  | ktnKinderBewilligung
  /-- Anzeige einer Änderung (§ 8 Abs 1). -/
  | ktnKinderAenderung
  /-- Bekanntgabe der Auflassung (§ 9). -/
  | ktnKinderAuflassung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ktnKinderBewilligung => .monate 4
  | .ktnKinderAenderung => .monate 4
  | .ktnKinderAuflassung => .wochen 4

def beginn : Zeile → Beginn
  | .ktnKinderBewilligung => .rueckwaertsBetriebsbeginn
  | .ktnKinderAenderung => .rueckwaertsGewollterBeginn
  | .ktnKinderAuflassung => .eintrittEreignis

def frei : Zeile → Frei
  | .ktnKinderBewilligung => .offen
  | .ktnKinderAenderung => .offen
  | .ktnKinderAuflassung => .offen

/-- Aufnahme bzw. Durchführung am 1. Jänner 2027: Der 1. September 2026 ist rechtzeitig, der 2. September nicht. -/
theorem kkbbg_antrag_vier_monate :
    dauer .ktnKinderBewilligung = .monate 4 ∧ dauer .ktnKinderAenderung = .monate 4 ∧
    AustrianLawLean.KKBBG.Bewilligung.antragRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ = ja ∧
    AustrianLawLean.KKBBG.Bewilligung.antragRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 1, 1⟩ = nein ∧
    AustrianLawLean.KKBBG.Bewilligung.anzeigeRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 1, 1⟩ = ja ∧
    AustrianLawLean.KKBBG.Bewilligung.anzeigeRechtzeitig ⟨2026, 9, 2⟩ ⟨2027, 1, 1⟩ = nein := by decide +kernel

/-- Auflassung am 1. April 2027: Die schriftliche Bekanntgabe am 4. März ist rechtzeitig, am 5. März nicht. -/
theorem kkbbg_auflassung_vier_wochen :
    dauer .ktnKinderAuflassung = .wochen 4 ∧
    AustrianLawLean.KKBBG.Bewilligung.auflassungBekanntgegeben ⟨2027, 3, 4⟩ ⟨2027, 4, 1⟩ true = ja ∧
    AustrianLawLean.KKBBG.Bewilligung.auflassungBekanntgegeben ⟨2027, 3, 5⟩ ⟨2027, 4, 1⟩ true = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.KKBBG
