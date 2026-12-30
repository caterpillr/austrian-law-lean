import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntSpAG.Salon
import AustrianLawLean.KrntSpAG.Massnahmen

/-!
# Fristen aus dem Kärntner Spiel- und Glücksspielautomatengesetz für die Übersicht (§ 14 Abs 14, § 25 Abs 2 und 3 K-SGAG)

Die Zeilen der Fristen-Seite; Dauer und Grenzfälle kommen aus den Fachmodulen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Haftungsklage je Verlust binnen drei Jahren, Meldung nach Beschlagnahme binnen vier Wochen (§§ 14, 25 K-SGAG) | `krnt_spag_fristen`

namespace AustrianLawLean.Alltagsfristen.KrntSpAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Gerichtliche Geltendmachung der Haftung (§ 14 Abs 14 Satz 1). -/
  | verlustKlage
  /-- Meldung nach vorläufiger Beschlagnahme (§ 25 Abs 2 und 3). -/
  | beschlagnahmeMelden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .verlustKlage => .jahre 3
  | .beschlagnahmeMelden => .wochen 4

def beginn : Zeile → Beginn
  | .verlustKlage => .eintrittEreignis
  | .beschlagnahmeMelden => .beginnMassnahme

def frei : Zeile → Frei
  | .verlustKlage => .ohneHeiligabend
  | .beschlagnahmeMelden => .auchHeiligabend

/-- Drei Jahre je Verlust; vier Wochen ab der Beschlagnahme am 2. März 2026. -/
theorem krnt_spag_fristen :
    dauer .verlustKlage = .jahre 3 ∧ dauer .beschlagnahmeMelden = .wochen 4 ∧
    AustrianLawLean.KrntSpAG.Salon.klageRechtzeitig (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2025, 5, 5⟩ ⟨2028, 5, 5⟩ = some .ja ∧
    AustrianLawLean.KrntSpAG.Salon.klageRechtzeitig (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2025, 5, 4⟩ ⟨2028, 5, 5⟩ = some .nein ∧
    AustrianLawLean.KrntSpAG.Massnahmen.meldefristEnde ⟨2026, 3, 2⟩ = ⟨2026, 3, 30⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.KrntSpAG
