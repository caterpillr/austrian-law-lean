import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GebAG.SachverstaendigeAntrag
import AustrianLawLean.GebAG.Laienrichter

/-!
# Fristen für Gebühren der Sachverständigen, Geschworenen und Schöffen (§§ 38, 41, 55 GebAG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Gebührenantrag vier Wochen, Rechtsmittel vierzehn Tage, Antrag der Schöffen und Geschworenen vierzehn Tage (§§ 38, 41, 55 GebAG) | `gebag_antragsfrist`, `gebag_rechtsmittelfrist`, `gebag_laienrichterfrist`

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
  /-- Gebührenantrag der Geschworenen und Schöffen (§ 55 Abs 1 mit § 19 Abs 1, Lesart). -/
  | laienrichterAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gebuehrenantrag => .wochen 4
  | .rechtsmittel => .tage 14
  | .laienrichterAntrag => .tage 14

def beginn : Zeile → Beginn
  | .gebuehrenantrag => .abschlussTaetigkeit
  | .rechtsmittel => .zustellung
  | .laienrichterAntrag => .teilnahmeVerhandlung

def frei : Zeile → Frei
  | .gebuehrenantrag => .offen
  | .rechtsmittel => .ruht
  | .laienrichterAntrag => .offen

/-- Abschluss am 1. Juli 2022: der 29. Juli ist rechtzeitig, der 2. August nicht. -/
theorem gebag_antragsfrist :
    dauer .gebuehrenantrag = .wochen 4 ∧
    rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 7 29)) = some .ja ∧
    rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2022 7 1) (.ueberreicht (tagNr 2022 8 2)) = some .nein := by decide

/-- Zustellung im Zivilprozess am 12. Dezember 2026: Wegen der Pause zu Weihnachten ist der 11. Jänner 2027 der letzte Tag. -/
theorem gebag_rechtsmittelfrist :
    dauer .rechtsmittel = .tage 14 ∧
    rechtsmittelEnde AustrianLawLean.GebAG.Frist.kal (.zivil .gewoehnlich) (tagNr 2026 12 12) = some (tagNr 2027 1 11) := by decide +kernel

/-- Teilnahme am 7. Dezember 2026: der 21. Dezember ist rechtzeitig, der 22. nicht. -/
theorem gebag_laienrichterfrist :
    dauer .laienrichterAntrag = .tage 14 ∧
    AustrianLawLean.GebAG.Laienrichter.rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2026 12 7) (.ueberreicht (tagNr 2026 12 21)) = some .ja ∧
    AustrianLawLean.GebAG.Laienrichter.rechtzeitig AustrianLawLean.GebAG.Frist.kal (tagNr 2026 12 7) (.ueberreicht (tagNr 2026 12 22)) = some .nein := by decide

end AustrianLawLean.Alltagsfristen.GebAG
