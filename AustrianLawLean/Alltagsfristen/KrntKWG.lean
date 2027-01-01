import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntKWG2020.Weinbau

/-!
# Fristen aus dem Weinbaugesetz (Kärnten) für die Übersicht

Zeilen der Fristen-Seite: Antragsfenster für Neuauspflanzungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weinbau Kärnten | `krnt_weinbau_antragsfenster`

namespace AustrianLawLean.Alltagsfristen.KrntKWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Neuauspflanzung. -/
  | krntNeuauspflanzung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .krntNeuauspflanzung => .monate 1

def beginn : Zeile → Beginn
  | .krntNeuauspflanzung => .stichtag

/-- Ob ein freier letzter Tag das Ende verschiebt, sagt die Tabelle nicht sicher. -/
def frei : Zeile → Frei
  | .krntNeuauspflanzung => .offen

/-- Das Fenster reicht vom 15. Jänner bis zum 15. Februar: davor ist es zu früh, danach zu spät. -/
theorem krnt_weinbau_antragsfenster :
    dauer .krntNeuauspflanzung = .monate 1 ∧
    AustrianLawLean.KrntKWG2020.Weinbau.antragZeit 2027 ⟨2027, 1, 14⟩ = some nein ∧
    AustrianLawLean.KrntKWG2020.Weinbau.antragZeit 2027 ⟨2027, 1, 15⟩ = some ja ∧
    AustrianLawLean.KrntKWG2020.Weinbau.antragZeit 2027 ⟨2027, 2, 15⟩ = some ja ∧
    AustrianLawLean.KrntKWG2020.Weinbau.antragZeit 2027 ⟨2027, 2, 16⟩ = some nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.KrntKWG
