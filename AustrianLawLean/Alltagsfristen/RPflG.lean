import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.RPflG.Vorstellung

/-!
# Frist der Vorstellung gegen Entscheidungen des Rechtspflegers (§ 12 Abs 2 RPflG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vorstellung an den Richter binnen vierzehn Tagen (§ 12 RPflG) | `rpflg_vorstellungsfrist`

namespace AustrianLawLean.Alltagsfristen.RPflG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open AustrianLawLean.RPflG.Vorstellung (fristTage vorstellungRechtzeitig)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Vorstellung (§ 12 Abs 2). -/
  | vorstellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vorstellung => .tage 14

def beginn : Zeile → Beginn
  | .vorstellung => .zustellung

def frei : Zeile → Frei
  | .vorstellung => .offen

/-- Zustellung am 2. März 2026: der 16. März ist rechtzeitig, der 17. März nicht. -/
theorem rpflg_vorstellungsfrist :
    dauer .vorstellung = .tage fristTage ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 16) = .ja ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 17) = .nein := by decide

end AustrianLawLean.Alltagsfristen.RPflG
