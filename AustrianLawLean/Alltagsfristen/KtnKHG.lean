import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnKHG.Entschaedigung

/-!
# Frist aus dem Kärntner Katastrophenhilfegesetz für die Übersicht (§ 8 Abs 5)

Die Zeile der Fristen-Seite; Dauer und Grenzfälle kommen aus dem Fachmodul.

## Geltungsbeginn

§ 8 gilt in dieser Fassung seit dem 27. September 1980 (`KtnKHG.Entschaedigung.fassungInkraft`); davor antwortet die
Fachfunktion `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Entschädigung nach Maßnahmen der Katastrophenhilfe in Kärnten binnen acht Wochen (§ 8 Abs 5 K-KHG) | `ktn_khg_fristen`

namespace AustrianLawLean.Alltagsfristen.KtnKHG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anmeldung des Entschädigungsanspruchs (§ 8 Abs 5). -/
  | entschaedigung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigung => .wochen 8

def beginn : Zeile → Beginn
  | .entschaedigung => .eintrittEreignis

def frei : Zeile → Frei
  | .entschaedigung => .offen

/-- Schaden am Montag, 1. März 2027: der 26. April ist der letzte Tag. -/
theorem ktn_khg_fristen :
    dauer .entschaedigung = .wochen 8 ∧
    AustrianLawLean.KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ .nein = .ja ∧
    AustrianLawLean.KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ .nein = .nein := by
  decide +kernel

/-- Erster Tag der Fassung, die die Zeile beschreibt. -/
def giltAb : AustrianLawLean.Grundlagen.Datum := AustrianLawLean.KtnKHG.Entschaedigung.fassungInkraft

/-- Schäden vor dem Geltungsbeginn beurteilt das Modell nicht. -/
theorem ktn_khg_fristen_vorher :
    giltAb = ⟨1980, 9, 27⟩ ∧
    AustrianLawLean.KtnKHG.Entschaedigung.anmeldungRechtzeitig ⟨1980, 9, 26⟩ ⟨1980, 10, 1⟩ .nein = .offen := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnKHG
