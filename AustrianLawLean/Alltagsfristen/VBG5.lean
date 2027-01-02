import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VBG.Induktion

/-!
# Fristen aus dem VBG für die Übersicht (§ 39c Abs 1)

Die Zeile der Fristen-Seite: Mitteilung der pädagogisch-praktischen Studien an die Schulleitung mindestens drei Monate vor deren Beginn
(`VBG.Induktion.mitteilungRechtzeitig`). Für Vertragslehrpersonen des Bundes. Ob das Ende der Frist an einem freien Tag rückt, sagt der Text
nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Mitteilung der pädagogisch-praktischen Studien (§ 39c Abs 1 VBG) | `vbg_uebersicht_praxisstudien`

namespace AustrianLawLean.Alltagsfristen.VBG5

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.VBG.Induktion (mitteilungRechtzeitig)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Pädagogisch-praktische Studien mitteilen (§ 39c Abs 1). -/
  | vertragslehrpersonPraxisstudien
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vertragslehrpersonPraxisstudien => .monate 3

def beginn : Zeile → Beginn
  | .vertragslehrpersonPraxisstudien => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .vertragslehrpersonPraxisstudien => .offen

/-- Studienbeginn am 1. März 2028: die Mitteilung am 1. Dezember 2027 ist rechtzeitig, am 2. Dezember nicht mehr. -/
theorem vbg_uebersicht_praxisstudien :
    dauer .vertragslehrpersonPraxisstudien = .monate 3 ∧
    mitteilungRechtzeitig ⟨2027, 12, 1⟩ ⟨2028, 3, 1⟩ = true ∧
    mitteilungRechtzeitig ⟨2027, 12, 2⟩ ⟨2028, 3, 1⟩ = false := by decide

end AustrianLawLean.Alltagsfristen.VBG5
