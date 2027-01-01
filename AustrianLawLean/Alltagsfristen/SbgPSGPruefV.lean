import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgPSGPruefV.Ueberpruefung

/-!
# Pflanzenschutzgeräte in Salzburg für die Übersicht (§§ 4 und 6 Sbg. PSGÜV 2016)

Die Zeilen der Fristen-Seite: Überprüfungsintervall von drei Jahren und Nachlauf der Prüfplakette bis zum Ende des zweiten Monats.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die Verordnung gilt seit 25. November 2016 (§ 13 Abs 1); § 6 in der gelesenen Fassung seit 22. Dezember 2021, Z 1 lautete davor gleich.
Die Zeilen nennen nur Dauern; das Datum eines Falls prüfen die Funktionen in `SbgPSGPruefV.Ueberpruefung`.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburg, Überprüfung von Pflanzenschutzgeräten alle drei Jahre (§§ 4, 6 Sbg. PSGÜV 2016) | `sbg_geraet_drei_jahre`, `sbg_plakette_zwei_monate`

namespace AustrianLawLean.Alltagsfristen.SbgPSGPruefV

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Wiederkehrende Überprüfung (§ 4 Abs 1). -/
  | geraetPruefen
  /-- Gültigkeit der Plakette nach dem Monat des Intervallendes (§ 6 Abs 6 Z 1). -/
  | plaketteNachlauf
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .geraetPruefen => .jahre 3
  | .plaketteNachlauf => .monate 2

def beginn : Zeile → Beginn
  | .geraetPruefen => .letztePruefung
  | .plaketteNachlauf => .ablaufBefristung

def frei : Zeile → Frei
  | .geraetPruefen => .offen
  | .plaketteNachlauf => .keine

/-- Drei Jahre ab dem Prüftag (in den letzten vier Monaten des alten Intervalls: ab dessen Ende, § 4 Abs 2). Ein neues Gerät mit
    Kaufbeleg darf bis zum fünften Jahrestag des Kaufs ohne Plakette eingesetzt werden (§ 2 Abs 2 Z 3). -/
theorem sbg_geraet_drei_jahre :
    dauer .geraetPruefen = .jahre 3 ∧
    AustrianLawLean.SbgPSGPruefV.Ueberpruefung.intervallEnde ⟨2027, 3, 15⟩ = ⟨2030, 3, 15⟩ ∧
    AustrianLawLean.SbgPSGPruefV.Ueberpruefung.einsatzWertung AustrianLawLean.SbgPSGPruefV.Ueberpruefung.beispielNeu
      ⟨2027, 1, 1⟩ = some .ja := by
  decide +kernel

/-- Endet das Intervall im März, gilt die Plakette bis 31. Mai. -/
theorem sbg_plakette_zwei_monate :
    dauer .plaketteNachlauf = .monate 2 ∧
    AustrianLawLean.SbgPSGPruefV.Ueberpruefung.plaketteBis ⟨2027, 3, 15⟩ = ⟨2027, 5, 31⟩ := by
  decide

end AustrianLawLean.Alltagsfristen.SbgPSGPruefV
