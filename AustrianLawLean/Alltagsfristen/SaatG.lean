import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SaatG.Sortenzulassung

/-!
# Fristen aus dem Saatgutgesetz 1997 für die Übersicht (§ 60 Abs 3 SaatG)

Die Zeile der Fristen-Seite zum Antrag auf Verlängerung einer Sortenzulassung. Die Frist wird rückwärts vom Ablauf
gerechnet (`SaatG.Sortenzulassung.antragsfrist`); ob ein Ende am freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verlängerung der Sortenzulassung spätestens zwei Jahre vor dem Ablauf (§ 60 Abs 3 SaatG) | `saatg_verlaengerung_zwei_jahre`

namespace AustrianLawLean.Alltagsfristen.SaatG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.SaatG.Sortenzulassung (antragsfrist antragAusgang)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Verlängerung der Sortenzulassung (§ 60 Abs 3). -/
  | sortenverlaengerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .sortenverlaengerung => .jahre 2

def beginn : Zeile → Beginn
  | .sortenverlaengerung => .eintrittEreignis

def frei : Zeile → Frei
  | .sortenverlaengerung => .offen

/-- Bei einem Ablauf Ende 2036 liegt das Fristende am 31. Dezember 2034, einem Sonntag: bis 29. Dezember sicher
    rechtzeitig, am 31. Dezember offen. -/
theorem saatg_verlaengerung_zwei_jahre :
    dauer .sortenverlaengerung = .jahre 2 ∧ antragsfrist 2036 = some ⟨2034, 12, 31⟩ ∧
    antragAusgang 2036 ⟨2034, 12, 29⟩ none = .rechtzeitig ∧ antragAusgang 2036 ⟨2034, 12, 31⟩ none = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.SaatG
