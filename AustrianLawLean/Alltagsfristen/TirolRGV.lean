import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirolRGV.Reisegebuehr

/-!
# Frist der Tiroler Reiserechnung für die Übersicht (§ 16 Abs 1 TRGV)

Drei Monate ab dem Ende des Monats, in dem die Dienstreise oder Übersiedlung endet, also bis zum Ende des dritten Monats
danach. Ob ein Ende am freien Tag rückt, sagt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Reiserechnung im Tiroler Landesdienst (§ 16 Abs 1 TRGV) | `tirol_reiserechnung_drei_monate`

namespace AustrianLawLean.Alltagsfristen.TirolRGV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.TirolRGV.Reisegebuehr

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Reiserechnung (§ 16 Abs 1). -/
  | reiserechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .reiserechnung => .monate 3

def beginn : Zeile → Beginn
  | .reiserechnung => .eintrittEreignis

def frei : Zeile → Frei
  | .reiserechnung => .offen

/-- Eine Dienstreise, die im März 2027 endet: Juni ist rechtzeitig, Juli verspätet, wenn der 30. Juni ein Werktag ist. -/
theorem tirol_reiserechnung_drei_monate :
    dauer .reiserechnung = .monate 3 ∧
    fristEndeMonat (monatsIndex 2027 3) = monatsIndex 2027 6 ∧
    fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 6) true = .rechtzeitig ∧
    fristergebnis (monatsIndex 2027 3) (monatsIndex 2027 7) true = .verspaetet := by decide

end AustrianLawLean.Alltagsfristen.TirolRGV
