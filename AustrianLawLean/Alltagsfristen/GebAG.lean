import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GebAG.SachverstaendigeAntrag

/-!
# Fristen für Sachverständigengebühren (§§ 38, 41 GebAG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Gebührenantrag vier Wochen, Rechtsmittel vierzehn Tage (§§ 38, 41 GebAG) | `gebag_antragsfrist`, `gebag_rechtsmittelfrist`

namespace AustrianLawLean.Alltagsfristen.GebAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.GebAG.SachverstaendigeAntrag (rechtzeitig rechtsmittelEnde)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Gebührenantrag (§ 38 Abs 1). -/
  | gebuehrenantrag
  /-- Rechtsmittel gegen den Gebührenbeschluss (§ 41 Abs 1). -/
  | rechtsmittel
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gebuehrenantrag => .wochen 4
  | .rechtsmittel => .tage 14

def beginn : Zeile → Beginn
  | .gebuehrenantrag => .abschlussTaetigkeit
  | .rechtsmittel => .zustellung

def frei : Zeile → Frei
  | .gebuehrenantrag => .offen
  | .rechtsmittel => .ruht

/-- Abschluss am 1. Juli 2022: der 29. Juli ist rechtzeitig, der 2. August nicht. -/
theorem gebag_antragsfrist :
    dauer .gebuehrenantrag = .wochen 4 ∧
    rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 7 29)) = some .ja ∧
    rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 8 2)) = some .nein := by decide

/-- Zustellung im Zivilprozess am 12. Dezember 2026: Wegen der Pause zu Weihnachten ist der 11. Jänner 2027 der letzte Tag. -/
theorem gebag_rechtsmittelfrist :
    dauer .rechtsmittel = .tage 14 ∧
    rechtsmittelEnde AustrianLawLean.GebAG.Frist.kal (.zivil .gewoehnlich) (tagNr 2026 12 12) = some (tagNr 2027 1 11) := by decide +kernel

end AustrianLawLean.Alltagsfristen.GebAG
