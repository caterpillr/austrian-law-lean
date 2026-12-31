import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NoeVergNG.Fristen

/-!
# Fristen der Vergabe-Nachprüfung in Niederösterreich für die Übersicht

Die Zeilen der Fristen-Seite aus `NoeVergNG.Fristen` (NÖ Vergabe-Nachprüfungsgesetz). Ob das Ende am Karfreitag oder am
24. Dezember rückt, bleibt offen.

## Geltungsbeginn

Die Zeilen gelten für Vorgänge ab dem 9. Juli 2019; davor gibt das Gesetzesmodul kein Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anfechtung und Feststellung bei Vergaben in Niederösterreich | `noe_vergabe_frist_anfechtung`

namespace AustrianLawLean.Alltagsfristen.NoeVergNG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Nachprüfung (§ 12 Abs 1). -/
  | noeVergabeAnfechtung
  /-- Feststellungsantrag nach Zuschlag oder Widerruf (§ 12 Abs 5). -/
  | noeVergabeFeststellung
  /-- Frist, damit der Vertrag noch für nichtig erklärt werden kann, für verbliebene Bieter (§ 17 Abs 7 Satz 2 Z 1). -/
  | noeVergabeVertrag
  /-- Weiterführung einer Nachprüfung als Feststellungsverfahren (§ 7 Abs 5). -/
  | noeVergabeWeiterfuehrung
  /-- Einwendungen eines betroffenen Unternehmers (§ 8 Abs 2). -/
  | noeVergabeEinwendungen
  deriving DecidableEq, Repr

/-- Erster Tag, für den die Zeilen gelten. -/
def geltungsbeginn : Datum := ⟨2019, 7, 9⟩

def dauer : Zeile → Dauer
  | .noeVergabeAnfechtung => .tage 10
  | .noeVergabeFeststellung => .monate 6
  | .noeVergabeVertrag => .tage 30
  | .noeVergabeWeiterfuehrung => .wochen 6
  | .noeVergabeEinwendungen => .tage 10

def beginn : Zeile → Beginn
  | .noeVergabeAnfechtung => .bekanntgabe
  | .noeVergabeFeststellung => .kenntnisEreignis
  | .noeVergabeVertrag => .zustellungMitteilung
  | .noeVergabeWeiterfuehrung => .kenntnisEreignis
  | .noeVergabeEinwendungen => .verstaendigungEntscheidung

def frei : Zeile → Frei
  | .noeVergabeAnfechtung | .noeVergabeFeststellung | .noeVergabeVertrag | .noeVergabeWeiterfuehrung
  | .noeVergabeEinwendungen => .offen

/-- § 12 Abs 1: zehn Tage ab der elektronischen Übermittlung oder Bekanntmachung. -/
theorem noe_vergabe_frist_anfechtung :
    dauer .noeVergabeAnfechtung = .tage 10 ∧
    AustrianLawLean.NoeVergNG.Fristen.antragsEnde ⟨2026, 6, 2⟩ .elektronischOderBekanntmachung =
      some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by decide +kernel

/-- § 12 Abs 5: sechs Monate ab Kenntnis. -/
theorem noe_vergabe_frist_feststellung :
    dauer .noeVergabeFeststellung = .monate 6 ∧
    AustrianLawLean.NoeVergNG.Fristen.feststellungsEnde ⟨2026, 3, 2⟩ = some (.am (Datum.toTag ⟨2026, 9, 2⟩)) := by
  decide +kernel

/-- § 17 Abs 7 Satz 2: Mitteilung am 2. März 2026, der 30. Tag ist der 1. April. -/
theorem noe_vergabe_frist_vertrag :
    dauer .noeVergabeVertrag = .tage 30 ∧
    AustrianLawLean.NoeVergNG.Fristen.abs7Ende .bieterVerblieben ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) := by
  decide +kernel

/-- § 7 Abs 5: sechs Wochen ab Kenntnis, aber längstens sechs Monate ab Zuschlag: nach dem Zuschlag am 2. März 2026 ist ein
Antrag am 3. September verspätet, auch wenn man erst am 20. August davon erfahren hat. -/
theorem noe_vergabe_frist_weiterfuehrung :
    dauer .noeVergabeWeiterfuehrung = .wochen 6 ∧
    (AustrianLawLean.NoeVergNG.Fristen.weiterfuehrungsEnde ⟨2026, 3, 2⟩ ⟨2026, 8, 20⟩ 0).map
      (fun e => e.rechtzeitig (Datum.toTag ⟨2026, 9, 3⟩)) = some .nein := by
  decide +kernel

/-- § 8 Abs 2: zehn Tage ab der Verständigung. -/
theorem noe_vergabe_frist_einwendungen :
    dauer .noeVergabeEinwendungen = .tage 10 ∧
    AustrianLawLean.NoeVergNG.Fristen.einwendungsEnde ⟨2026, 6, 2⟩ none = some (.am (Datum.toTag ⟨2026, 6, 12⟩)) := by
  decide +kernel

/-- Am Tag vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem noe_vergabe_frist_vorher :
    geltungsbeginn = ⟨2019, 7, 9⟩ ∧
    AustrianLawLean.NoeVergNG.Fristen.antragsEnde ⟨2019, 7, 8⟩ .elektronischOderBekanntmachung = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.NoeVergNG
