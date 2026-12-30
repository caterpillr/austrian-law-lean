import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.WienVergaberechtsschutz.Fristen

/-!
# Fristen der Vergabe-Nachprüfung in Wien für die Übersicht

Die Zeilen der Fristen-Seite aus `WienVergaberechtsschutz.Fristen` (Wiener Vergaberechtsschutzgesetz 2020). Ob das Ende am Karfreitag oder am 24. Dezember rückt, bleibt
offen.

## Geltungsbeginn

Die Zeilen gelten für die Einleitung des Vergabeverfahrens ab dem 12. August 2020; davor gibt das Gesetzesmodul kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anfechtung, Feststellung, Folgen für den Vertrag, Einwendungen und Ausschreibung bei Vergaben in Wien | `wien_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.WVRG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nichtigerklärung einer gesondert anfechtbaren Entscheidung (§ 19). -/
  | wienVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 29). -/
  | wienVergabeFeststellung
  /-- Folgen für den Vertrag. -/
  | wienVergabeVertrag
  /-- Einwendungen anderer Betroffener. -/
  | wienVergabeEinwendungAndere
  /-- Anfechtung der Ausschreibung (acht Tage, der sichere Tag). -/
  | wienVergabeAusschreibung
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2020, 8, 12⟩

def dauer : Zeile → Dauer
  | .wienVergabeAnfechtung => .tage 10
  | .wienVergabeFeststellung => .monate 6
  | .wienVergabeVertrag => .tage 30
  | .wienVergabeEinwendungAndere => .tage 10
  | .wienVergabeAusschreibung => .tage 8

def beginn : Zeile → Beginn
  | .wienVergabeAnfechtung => .bekanntgabe
  | .wienVergabeFeststellung => .kenntnisEreignis
  | .wienVergabeVertrag => .zustellungMitteilung
  | .wienVergabeEinwendungAndere => .zustellungOderBekanntmachung
  | .wienVergabeAusschreibung => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .wienVergabeAnfechtung | .wienVergabeFeststellung | .wienVergabeVertrag | .wienVergabeEinwendungAndere | .wienVergabeAusschreibung => .offen

/-- § 19: zehn Tage ab Übermittlung oder Bekanntmachung; der zehnte Tag wahrt die Frist. -/
theorem wien_vergabe_frist_anfechtung :
    dauer .wienVergabeAnfechtung = .tage 10 ∧
    AustrianLawLean.WienVergaberechtsschutz.Fristen.antragsEnde ⟨2026, 1, 5⟩ ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by decide +kernel

/-- § 29: sechs Monate ab Kenntnis. -/
theorem wien_vergabe_frist_feststellung :
    dauer .wienVergabeFeststellung = .monate 6 ∧
    AustrianLawLean.WienVergaberechtsschutz.Fristen.feststellungsEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2026, 9, 2⟩)) := by
  decide +kernel

/-- Verbliebene Bieter: Mitteilung am 2. März 2026, der 30. Tag ist der 1. April. -/
theorem wien_vergabe_frist_vertrag :
    dauer .wienVergabeVertrag = .tage 30 ∧
    AustrianLawLean.WienVergaberechtsschutz.Fristen.abs6Ende .z3 true .nein ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) none =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) := by
  decide +kernel

/-- Einwendungen anderer Betroffener: zehn Tage ab der Bekanntmachung (4. März, der zehnte Tag ist ein Samstag). -/
theorem wien_vergabe_frist_einwendung_andere :
    dauer .wienVergabeEinwendungAndere = .tage 10 ∧ AustrianLawLean.WienVergaberechtsschutz.Fristen.einwendungsEnde ⟨2026, 1, 5⟩ false ⟨2026, 3, 4⟩ none = some (.frist (.am (Datum.toTag ⟨2026, 3, 16⟩))) := by
  decide +kernel

/-- Anfechtung der Ausschreibung: Angebotsfrist bis 1. April 2026: sicher bis 24. März (acht Tage davor), der 25. offen. -/
theorem wien_vergabe_frist_ausschreibung :
    dauer .wienVergabeAusschreibung = .tage 8 ∧
    AustrianLawLean.WienVergaberechtsschutz.Fristen.ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 24⟩) (Datum.toTag ⟨2026, 3, 25⟩))) := by
  decide +kernel

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem wien_vergabe_frist_vorher :
    geltungsbeginn = ⟨2020, 8, 12⟩ ∧ AustrianLawLean.WienVergaberechtsschutz.Fristen.antragsEnde ⟨2020, 8, 11⟩ ⟨2020, 9, 1⟩ .elektronischOderBekanntmachung none ⟨2020, 9, 3⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.WVRG
