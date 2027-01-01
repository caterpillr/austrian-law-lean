import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeWeinbauG.Weinbau

/-!
# Fristen aus dem Weinbaugesetz (Niederösterreich) für die Übersicht

Zeilen der Fristen-Seite: Antragsfenster für Neuauspflanzungen und Meldung von Änderungen an Weinbauparzellen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Weinbau Niederösterreich | `noe_weinbau_antragsfenster`, `noe_weinbau_meldung_nachfrist`

namespace AustrianLawLean.Alltagsfristen.NOeWeinbauG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Neuauspflanzung. -/
  | noeNeuauspflanzung
  /-- Meldung von Auspflanzung, Rodung oder Bewirtschafterwechsel (§ 12 Abs 3, § 14 Abs 2). -/
  | noeWeinbauMeldung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .noeNeuauspflanzung => .monate 1
  | .noeWeinbauMeldung => .wochen 8

def beginn : Zeile → Beginn
  | .noeNeuauspflanzung => .stichtag
  | .noeWeinbauMeldung => .eintrittEreignis

/-- Ob ein freier letzter Tag das Ende verschiebt, sagt die Tabelle nicht sicher. -/
def frei : Zeile → Frei
  | .noeNeuauspflanzung | .noeWeinbauMeldung => .offen

/-- Das Fenster reicht vom 15. Jänner bis zum 15. Februar: davor ist es zu früh, danach zu spät. -/
theorem noe_weinbau_antragsfenster :
    dauer .noeNeuauspflanzung = .monate 1 ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.antragZeit 2027 ⟨2027, 1, 14⟩ = some nein ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.antragZeit 2027 ⟨2027, 1, 15⟩ = some ja ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.antragZeit 2027 ⟨2027, 2, 15⟩ = some ja ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.antragZeit 2027 ⟨2027, 2, 16⟩ = some nein := by decide +kernel

/-- Acht Wochen nach dem Abgabetag: bis dahin straffrei, am Tag danach Geldstrafe. -/
theorem noe_weinbau_meldung_nachfrist :
    dauer .noeWeinbauMeldung = .wochen 8 ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 12⟩ false = some .innerhalbNachfrist ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 13⟩ false = some (.verspaetet 500) ∧
    AustrianLawLean.NOeWeinbauG.Weinbau.meldungVerspaetet ⟨2027, 5, 17⟩ ⟨2027, 7, 13⟩ true = some (.verspaetet 5000) := by decide +kernel

end AustrianLawLean.Alltagsfristen.NOeWeinbauG
