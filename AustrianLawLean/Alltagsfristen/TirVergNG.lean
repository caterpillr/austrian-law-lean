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
-- Modultabelle: Übersichtsseite Fristen: Anfechtung, Feststellung, Folgen für den Vertrag, Einwendungen und Ausschreibung bei Vergaben in Tirol | `tir_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.TirVergNG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nichtigerklärung einer gesondert anfechtbaren Entscheidung (§ 10). -/
  | tirVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 19). -/
  | tirVergabeFeststellung
  /-- Folgen für den Vertrag. -/
  | tirVergabeVertrag
  /-- Einwendungen des für den Zuschlag Vorgesehenen. -/
  | tirVergabeEinwendungSieger
  /-- Einwendungen anderer Betroffener. -/
  | tirVergabeEinwendungAndere
  /-- Anfechtung der Ausschreibung (acht Tage, der sichere Tag). -/
  | tirVergabeAusschreibung
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2018, 8, 22⟩

def dauer : Zeile → Dauer
  | .tirVergabeAnfechtung => .tage 10
  | .tirVergabeFeststellung => .monate 6
  | .tirVergabeVertrag => .tage 30
  | .tirVergabeEinwendungSieger => .tage 10
  | .tirVergabeEinwendungAndere => .tage 10
  | .tirVergabeAusschreibung => .tage 8

def beginn : Zeile → Beginn
  | .tirVergabeAnfechtung => .bekanntgabe
  | .tirVergabeFeststellung => .kenntnisEreignis
  | .tirVergabeVertrag => .zustellungMitteilung
  | .tirVergabeEinwendungSieger => .zustellung
  | .tirVergabeEinwendungAndere => .zustellungOderBekanntmachung
  | .tirVergabeAusschreibung => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .tirVergabeAnfechtung | .tirVergabeFeststellung | .tirVergabeVertrag | .tirVergabeEinwendungSieger | .tirVergabeEinwendungAndere | .tirVergabeAusschreibung => .offen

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

/-- Verbliebene Bieter: Mitteilung am 2. März 2026, der 30. Tag ist der 1. April. -/
theorem tir_vergabe_frist_vertrag :
    dauer .tirVergabeVertrag = .tage 30 ∧
    AustrianLawLean.TirVergabenachpruefung.Fristen.abs7Ende .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) none =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) := by
  decide +kernel

/-- Einwendungen dessen, der den Zuschlag bekommen soll: zehn Tage ab der Verständigung. -/
theorem tir_vergabe_frist_einwendung_sieger :
    dauer .tirVergabeEinwendungSieger = .tage 10 ∧ AustrianLawLean.TirVergabenachpruefung.Fristen.einwendungsEnde ⟨2026, 1, 5⟩ true ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) := by
  decide +kernel

/-- Einwendungen anderer Betroffener: zehn Tage ab der Bekanntmachung (4. März, der zehnte Tag ist ein Samstag). -/
theorem tir_vergabe_frist_einwendung_andere :
    dauer .tirVergabeEinwendungAndere = .tage 10 ∧ AustrianLawLean.TirVergabenachpruefung.Fristen.einwendungsEnde ⟨2026, 1, 5⟩ false ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) := by
  decide +kernel

/-- Anfechtung der Ausschreibung: Angebotsfrist bis 1. April 2026: sicher bis 24. März (acht Tage davor), der 25. offen. -/
theorem tir_vergabe_frist_ausschreibung :
    dauer .tirVergabeAusschreibung = .tage 8 ∧
    AustrianLawLean.TirVergabenachpruefung.Fristen.ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 24⟩) (Datum.toTag ⟨2026, 3, 25⟩))) := by
  decide +kernel

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem tir_vergabe_frist_vorher :
    geltungsbeginn = ⟨2018, 8, 22⟩ ∧ AustrianLawLean.TirVergabenachpruefung.Fristen.antragsEnde ⟨2018, 8, 21⟩ ⟨2018, 9, 3⟩ .elektronischOderBekanntmachung none ⟨2018, 9, 5⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.TirVergNG
