import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntLFG.Teilung

/-!
# Genehmigte Waldteilung in Kärnten für die Übersicht (§ 2 Abs 5 K-LFG)

Die Zeile zur Durchführung einer ausnahmsweise genehmigten Waldteilung; die Rechnung kommt aus `KrntLFG.Teilung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärnten, genehmigte Waldteilung durchführen (§ 2 Abs 5 K-LFG) | `krnt_waldteilung_drei_jahre`

namespace AustrianLawLean.Alltagsfristen.KrntLFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Grundbücherliche Durchführung der genehmigten Teilung (§ 2 Abs 5). -/
  | teilungDurchfuehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .teilungDurchfuehren => .jahre 3

def beginn : Zeile → Beginn
  | .teilungDurchfuehren => .rechtskraft

def frei : Zeile → Frei
  | .teilungDurchfuehren => .offen

open AustrianLawLean.KrntLFG.Teilung in
/-- Rechtskraft am 1. März 2027: ohne Durchführung am 1. März 2030 noch in Kraft, am 5. März 2030 außer Kraft. -/
theorem krnt_waldteilung_drei_jahre :
    dauer .teilungDurchfuehren = .jahre 3 ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2030, 3, 1⟩ = .nein ∧
    krntLfg_genehmigungAusserKraft ⟨2027, 3, 1⟩ none .nein ⟨2030, 3, 5⟩ = .ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.KrntLFG
