import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.Widerspruch

/-!
# Fristen aus dem Markenschutzgesetz für die Übersicht (§§ 19, 29a MSchG, § 24 PAG)

Die Zeilen der Fristen-Seite zur Nachfrist bei der Markenerneuerung und zur Widerspruchsfrist. Dauer und Grenzen kommen aus `MarkSchG.Schutzdauer.zahlung`. Ob das
Ende der Schutzdauer auf einen Werktag rückt, ist dort offen. Die Widerspruchsfrist kommt aus `MarkSchG.Widerspruch.widerspruchsfrist`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nachfrist von sechs Monaten zur Markenerneuerung (§ 24 PAG), drei Monate für den Widerspruch (§ 29a MSchG) | `markschg_nachfrist_sechs_monate`, `markschg_widerspruch_drei_monate`

namespace AustrianLawLean.Alltagsfristen.MarkSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nachfrist zur Erneuerung mit Zuschlag (§ 24 Abs 2 PAG). -/
  | markeNachfrist
  /-- Widerspruch gegen eine eingetragene Marke (§ 29a Abs 1 MSchG). -/
  | markeWiderspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .markeNachfrist => .monate 6
  | .markeWiderspruch => .monate 3

def beginn : Zeile → Beginn
  | .markeNachfrist => .eintrittEreignis
  | .markeWiderspruch => .bekanntgabe

def frei : Zeile → Frei
  | .markeNachfrist => .offen
  | .markeWiderspruch => .offen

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

/-- Drei Monate ab der Veröffentlichung: am letzten Tag rechtzeitig, am Tag danach zu spät. -/
theorem markschg_widerspruch_drei_monate :
    dauer .markeWiderspruch = .monate 3 ∧
    AustrianLawLean.MarkSchG.Widerspruch.widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 20⟩ = .fristgerecht ∧
    AustrianLawLean.MarkSchG.Widerspruch.widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 21⟩ = .verspaetet := by decide +kernel

end AustrianLawLean.Alltagsfristen.MarkSchG
