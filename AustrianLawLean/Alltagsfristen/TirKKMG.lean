import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirKKMG.Verguetung
import AustrianLawLean.TirKKMG.Notfallplaene

/-!
# Fristen aus dem Tiroler Krisen- und Katastrophenmanagementgesetz 2025 für die Übersicht (§ 13 Abs 1, § 26 Abs 4)

Die Zeilen der Fristen-Seite; Dauer und Grenzfälle kommen aus den Fachmodulen.

## Geltungsbeginn

Die Antragszeile gilt für Auslagen ab dem 1. September 2025 (`TirKKMG.Verguetung.stichtag`), die Zeile zum Notfallplan für
Inbetriebnahmen ab dem 1. Mai 2025 (`TirKKMG.Notfallplaene.stichtag`); davor antworten die Fachfunktionen `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag der Lawinenkommission binnen eines Jahres, interner Notfallplan drei Monate vorher (§§ 13, 26 Tir. KKMG 2025) | `tir_kkmg_fristen`

namespace AustrianLawLean.Alltagsfristen.TirKKMG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag nach § 26 Abs 2 (§ 26 Abs 4 Satz 3). -/
  | kommissionAntrag
  /-- Vorlage des internen Notfallplans (§ 13 Abs 1). -/
  | internerNotfallplan
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kommissionAntrag => .jahre 1
  | .internerNotfallplan => .monate 3

def beginn : Zeile → Beginn
  | .kommissionAntrag => .eintrittEreignis
  | .internerNotfallplan => .rueckwaertsBetriebsbeginn

def frei : Zeile → Frei
  | .kommissionAntrag => .ohneHeiligabend
  | .internerNotfallplan => .offen

/-- Ein Jahr ab dem Entstehen der Barauslagen; drei Monate vor der Inbetriebnahme. -/
theorem tir_kkmg_fristen :
    dauer .kommissionAntrag = .jahre 1 ∧ dauer .internerNotfallplan = .monate 3 ∧
    AustrianLawLean.TirKKMG.Verguetung.antragJahrRechtzeitig .barauslagen ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    AustrianLawLean.TirKKMG.Verguetung.antragJahrRechtzeitig .barauslagen ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = .nein ∧
    AustrianLawLean.TirKKMG.Notfallplaene.vorlaufRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 4, 1⟩ = .ja ∧
    AustrianLawLean.TirKKMG.Notfallplaene.vorlaufRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 4, 2⟩ = .nein := by decide +kernel

/-- Erster Tag der Fassung, die die Antragszeile beschreibt (§ 26 Tir. KKMG 2025). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := AustrianLawLean.TirKKMG.Verguetung.stichtag

/-- Auslagen vor dem Geltungsbeginn beurteilt das Modell nicht. -/
theorem tir_kkmg_fristen_vorher :
    giltAb = ⟨2025, 9, 1⟩ ∧
    AustrianLawLean.TirKKMG.Verguetung.antragJahrRechtzeitig .barauslagen ⟨2025, 8, 31⟩ ⟨2025, 9, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirKKMG
