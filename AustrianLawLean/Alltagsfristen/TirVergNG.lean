import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirVergabenachpruefung.Fristen

/-!
# Fristen der Vergabe-Nachprüfung in Tirol für die Übersicht

Die Zeilen der Fristen-Seite aus `TirVergabenachpruefung.Fristen` (Tiroler Vergabenachprüfungsgesetz 2018). Ob das Ende am Karfreitag oder am 24. Dezember rückt, bleibt
offen.

## Geltungsbeginn

Die Zeilen gelten für die Einleitung des Vergabeverfahrens ab dem 22. August 2018; davor gibt das Gesetzesmodul kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anfechtung und Feststellung bei Vergaben in Tirol | `tir_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.TirVergNG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nichtigerklärung einer gesondert anfechtbaren Entscheidung (§ 10). -/
  | tirVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 19). -/
  | tirVergabeFeststellung
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2018, 8, 22⟩

def dauer : Zeile → Dauer
  | .tirVergabeAnfechtung => .tage 10
  | .tirVergabeFeststellung => .monate 6

def beginn : Zeile → Beginn
  | .tirVergabeAnfechtung => .bekanntgabe
  | .tirVergabeFeststellung => .kenntnisEreignis

def frei : Zeile → Frei
  | .tirVergabeAnfechtung | .tirVergabeFeststellung => .offen

/-- § 10: zehn Tage ab Übermittlung oder Bekanntmachung; der zehnte Tag wahrt die Frist. -/
theorem tir_vergabe_frist_anfechtung :
    dauer .tirVergabeAnfechtung = .tage 10 ∧
    AustrianLawLean.TirVergabenachpruefung.Fristen.antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by decide +kernel

/-- § 19: sechs Monate ab Kenntnis. -/
theorem tir_vergabe_frist_feststellung :
    dauer .tirVergabeFeststellung = .monate 6 ∧
    AustrianLawLean.TirVergabenachpruefung.Fristen.feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2026, 9, 2⟩)) := by
  decide +kernel

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem tir_vergabe_frist_vorher :
    geltungsbeginn = ⟨2018, 8, 22⟩ ∧ AustrianLawLean.TirVergabenachpruefung.Fristen.antragsEnde ⟨2018, 8, 21⟩ ⟨2018, 9, 3⟩ .elektronischOderBekanntmachung none ⟨2018, 9, 5⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.TirVergNG
