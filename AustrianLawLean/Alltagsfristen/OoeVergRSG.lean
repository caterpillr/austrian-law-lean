import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeVergaberechtsschutz.Fristen

/-!
# Fristen der Vergabe-Nachprüfung in Oberösterreich für die Übersicht

Die Zeilen der Fristen-Seite aus `OoeVergaberechtsschutz.Fristen` (Oö. Vergaberechtsschutzgesetz 2006). Ob das Ende am Karfreitag oder am 24. Dezember rückt, bleibt
offen.

## Geltungsbeginn

Die Zeilen gelten für die Entscheidung oder Bekanntmachung ab dem 5. Oktober 2018; davor gibt das Gesetzesmodul kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anfechtung, Feststellung, Folgen für den Vertrag, Einwendungen und Ausschreibung bei Vergaben in Oberösterreich | `ooe_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.OoeVergRSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nichtigerklärung einer gesondert anfechtbaren Entscheidung (§ 4). -/
  | ooeVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 13). -/
  | ooeVergabeFeststellung
  /-- Folgen für den Vertrag. -/
  | ooeVergabeVertrag
  /-- Einwendungen des für den Zuschlag Vorgesehenen. -/
  | ooeVergabeEinwendungSieger
  /-- Einwendungen anderer Betroffener. -/
  | ooeVergabeEinwendungAndere
  /-- Anfechtung der Ausschreibung (acht Tage, der sichere Tag). -/
  | ooeVergabeAusschreibung
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2018, 10, 5⟩

def dauer : Zeile → Dauer
  | .ooeVergabeAnfechtung => .tage 10
  | .ooeVergabeFeststellung => .monate 6
  | .ooeVergabeVertrag => .tage 30
  | .ooeVergabeEinwendungSieger => .tage 10
  | .ooeVergabeEinwendungAndere => .tage 10
  | .ooeVergabeAusschreibung => .tage 8

def beginn : Zeile → Beginn
  | .ooeVergabeAnfechtung => .bekanntgabe
  | .ooeVergabeFeststellung => .kenntnisEreignis
  | .ooeVergabeVertrag => .zustellungMitteilung
  | .ooeVergabeEinwendungSieger => .zustellung
  | .ooeVergabeEinwendungAndere => .zustellungOderBekanntmachung
  | .ooeVergabeAusschreibung => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .ooeVergabeAnfechtung | .ooeVergabeFeststellung | .ooeVergabeVertrag | .ooeVergabeEinwendungSieger | .ooeVergabeEinwendungAndere | .ooeVergabeAusschreibung => .offen

/-- § 4: zehn Tage ab Übermittlung oder Bekanntmachung; der zehnte Tag wahrt die Frist. -/
theorem ooe_vergabe_frist_anfechtung :
    dauer .ooeVergabeAnfechtung = .tage 10 ∧
    AustrianLawLean.OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung none ⟨2026, 6, 12⟩ =
      some (.bis (.am (Datum.toTag ⟨2026, 6, 12⟩))) := by decide +kernel

/-- § 13: sechs Monate ab Kenntnis. -/
theorem ooe_vergabe_frist_feststellung :
    dauer .ooeVergabeFeststellung = .monate 6 ∧
    AustrianLawLean.OoeVergaberechtsschutz.Fristen.feststellungsEnde ⟨2026, 3, 2⟩ .nichtBeantragt = some (.am (Datum.toTag ⟨2026, 9, 2⟩)) := by
  decide +kernel

/-- Verbliebene Bieter: Mitteilung am 2. März 2026, der 30. Tag ist der 1. April. -/
theorem ooe_vergabe_frist_vertrag :
    dauer .ooeVergabeVertrag = .tage 30 ∧
    AustrianLawLean.OoeVergaberechtsschutz.Fristen.abs9Ende .z3 true .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) none =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) := by
  decide +kernel

/-- Einwendungen dessen, der den Zuschlag bekommen soll: zehn Tage ab der Verständigung. -/
theorem ooe_vergabe_frist_einwendung_sieger :
    dauer .ooeVergabeEinwendungSieger = .tage 10 ∧ AustrianLawLean.OoeVergaberechtsschutz.Fristen.einwendungsEnde true ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) := by
  decide +kernel

/-- Einwendungen anderer Betroffener: zehn Tage ab der Bekanntmachung (4. März, der zehnte Tag ist ein Samstag). -/
theorem ooe_vergabe_frist_einwendung_andere :
    dauer .ooeVergabeEinwendungAndere = .tage 10 ∧ AustrianLawLean.OoeVergaberechtsschutz.Fristen.einwendungsEnde false ⟨2026, 3, 2⟩ ⟨2026, 3, 4⟩ none = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) := by
  decide +kernel

/-- Anfechtung der Ausschreibung: Angebotsfrist bis 1. April 2026: sicher bis 24. März (acht Tage davor), der 25. offen. -/
theorem ooe_vergabe_frist_ausschreibung :
    dauer .ooeVergabeAusschreibung = .tage 8 ∧
    AustrianLawLean.OoeVergaberechtsschutz.Fristen.ausschreibungEnde ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false true .elektronischOderBekanntmachung none ⟨2026, 3, 2⟩ =
      some (.bis (.offen (Datum.toTag ⟨2026, 3, 24⟩) (Datum.toTag ⟨2026, 3, 25⟩))) := by
  decide +kernel

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem ooe_vergabe_frist_vorher :
    geltungsbeginn = ⟨2018, 10, 5⟩ ∧ AustrianLawLean.OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2018, 10, 4⟩ .elektronischOderBekanntmachung none ⟨2018, 10, 8⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeVergRSG
