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
-- Modultabelle: Übersichtsseite Fristen: Anfechtung und Feststellung bei Vergaben in Oberösterreich | `ooe_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.OoeVergRSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nichtigerklärung einer gesondert anfechtbaren Entscheidung (§ 4). -/
  | ooeVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 13). -/
  | ooeVergabeFeststellung
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2018, 10, 5⟩

def dauer : Zeile → Dauer
  | .ooeVergabeAnfechtung => .tage 10
  | .ooeVergabeFeststellung => .monate 6

def beginn : Zeile → Beginn
  | .ooeVergabeAnfechtung => .bekanntgabe
  | .ooeVergabeFeststellung => .kenntnisEreignis

def frei : Zeile → Frei
  | .ooeVergabeAnfechtung | .ooeVergabeFeststellung => .offen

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

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem ooe_vergabe_frist_vorher :
    geltungsbeginn = ⟨2018, 10, 5⟩ ∧ AustrianLawLean.OoeVergaberechtsschutz.Fristen.antragsEnde ⟨2018, 10, 4⟩ .elektronischOderBekanntmachung none ⟨2018, 10, 8⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeVergRSG
