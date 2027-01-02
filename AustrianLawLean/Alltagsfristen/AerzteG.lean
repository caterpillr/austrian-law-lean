import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.AerzteG.Verjaehrungshemmung
import AustrianLawLean.AerzteG.Disziplinarrat
import AustrianLawLean.AerzteG.Disziplinarvollzug

/-!
# Fristen nach dem Ärztegesetz 1998 für die Übersicht (§§ 58a, 147, 188)

## Geltungsbeginn

§ 58a seit 1. Dezember 2016; §§ 147 und 188 in der Fassung am 1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verjährungshemmung durch Vermittlung (§ 58a), Übertragungsantrag im Disziplinarverfahren (§ 147), Aufschub der Streichung (§ 188 Ärztegesetz 1998) | `aerzte_hemmung_dauer`, `aerzte_uebertragung_zwei_wochen`, `aerzte_streichung_drei_tage`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.AerzteG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Höchstdauer der Hemmung (§ 58a Abs 3). -/
  | hemmung
  /-- Übertragung an eine andere Disziplinarkommission beantragen (§ 147 Abs 2). -/
  | uebertragung
  /-- Nach Streichung die Beschwerde an den Verfassungs- oder Verwaltungsgerichtshof erklären (§ 188). -/
  | streichungAufschub
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .hemmung => .monate 18
  | .uebertragung => .wochen 2
  | .streichungAufschub => .tage 3

def beginn : Zeile → Beginn
  | .hemmung => .einlangenAnsuchen
  | .uebertragung => .zustellung
  | .streichungAufschub => .zustellungOderVerkuendung

def frei : Zeile → Frei
  | .hemmung => .offen
  | .uebertragung => .ohneHeiligabend
  | .streichungAufschub => .offen

/-- Ein Ersuchen, das am 2. März 2027 einlangt, hemmt höchstens bis 2. September 2028. -/
theorem aerzte_hemmung_dauer :
    dauer .hemmung = .monate 18 ∧
    AustrianLawLean.AerzteG.Verjaehrungshemmung.hemmungEnde ⟨2027, 3, 2⟩ none = ⟨2028, 9, 2⟩ := by
  decide +kernel

/-- Ein Einleitungsbeschluss, zugestellt am 1. März 2027: Der Antrag am 15. März ist rechtzeitig, am 16. März nicht. -/
theorem aerzte_uebertragung_zwei_wochen :
    dauer .uebertragung = .wochen 2 ∧
    AustrianLawLean.AerzteG.Disziplinarrat.erstantragRechtzeitig AustrianLawLean.AerzteG.Disziplinarrat.ohneFeiertage
      ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 15⟩, none, false, none⟩ = true ∧
    AustrianLawLean.AerzteG.Disziplinarrat.erstantragRechtzeitig AustrianLawLean.AerzteG.Disziplinarrat.ohneFeiertage
      ⟨.beschuldigter, ⟨2027, 3, 1⟩, ⟨2027, 3, 16⟩, none, false, none⟩ = false := by
  decide +kernel

/-- Verkündung am Montag, 1. März 2027: Mit der Erklärung am 4. März darf noch nicht vollzogen werden, am 5. März schon. -/
theorem aerzte_streichung_drei_tage :
    dauer .streichungAufschub = .tage 3 ∧
    AustrianLawLean.AerzteG.Disziplinarvollzug.darfVollzogenWerden
      ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 4⟩, true, false⟩ = .nein ∧
    AustrianLawLean.AerzteG.Disziplinarvollzug.darfVollzogenWerden
      ⟨true, true, ⟨2027, 3, 1⟩, some ⟨2027, 3, 5⟩, true, false⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.AerzteG
