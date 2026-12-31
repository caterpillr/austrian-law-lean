import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MarkSchG.Schutzdauer

/-!
# Fristen aus dem Markenschutzgesetz für die Übersicht (§ 19 MSchG, § 24 PAG)

Die Zeile der Fristen-Seite zur Nachfrist bei der Markenerneuerung. Dauer und Grenzen kommen aus `MarkSchG.Schutzdauer.zahlung`. Ob das
Ende der Schutzdauer auf einen Werktag rückt, ist dort offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nachfrist von sechs Monaten zur Markenerneuerung (§ 24 PAG) | `markschg_nachfrist_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.MarkSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nachfrist zur Erneuerung mit Zuschlag (§ 24 Abs 2 PAG). -/
  | markeNachfrist
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .markeNachfrist => .monate 6

def beginn : Zeile → Beginn
  | .markeNachfrist => .eintrittEreignis

def frei : Zeile → Frei
  | .markeNachfrist => .offen

/-- Sechs Monate nach dem Ende der Schutzdauer: am letzten Tag mit Zuschlag, am Tag danach zu spät. Zwei Fälle: eine vor September 2018
    eingetragene Marke (Ende am Monatsletzten) und eine neue (Ende am Jahrestag der Anmeldung). -/
theorem markschg_nachfrist_sechs_monate :
    dauer .markeNachfrist = .monate 6 ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2027, 7, 31⟩ ⟨2028, 1, 31⟩ = .mitZuschlag ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2027, 7, 31⟩ ⟨2028, 2, 1⟩ = .zuSpaet ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2029, 3, 5⟩ ⟨2029, 9, 5⟩ = .mitZuschlag ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2029, 3, 5⟩ ⟨2029, 9, 6⟩ = .zuSpaet := by decide +kernel

end AustrianLawLean.Alltagsfristen.MarkSchG
