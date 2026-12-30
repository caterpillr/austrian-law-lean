import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkPSMG.Aufzeichnungen
import AustrianLawLean.StmkPSMG.Geraete

/-!
# Fristen des Steiermärkischen Pflanzenschutzmittelgesetzes 2012 für die Übersicht (§§ 3, 5)

## Geltungsbeginn

Die gebundenen Funktionen geben vor dem Beginn der modellierten Fassung `offen` (§ 3: 10. Juni 2026; § 5: 31. Dezember 2014).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Aufzeichnung der Verwendung, Überprüfung der Pflanzenschutzgeräte (§ 3 Abs 8, § 5 Abs 1) | `psm_aufzeichnung_frist`, `psm_geraet_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkPSMG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Aufzeichnung über eine Verwendung (§ 3 Abs 8). -/
  | aufzeichnung
  /-- Wiederkehrende Überprüfung eines Geräts, letzte Überprüfung ab 2021 (§ 5 Abs 1). -/
  | geraet
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aufzeichnung => .tage 2
  | .geraet => .jahre 3

def beginn : Zeile → Beginn
  | .aufzeichnung => .eintrittEreignis
  | .geraet => .letztePruefung

def frei : Zeile → Frei
  | .aufzeichnung => .offen
  | .geraet => .offen

/-- Verwendung am 16. Juni 2026: die Aufzeichnung am 18. Juni ist rechtzeitig, am 19. Juni nicht. -/
theorem psm_aufzeichnung_frist :
    dauer .aufzeichnung = .tage 2 ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 18⟩ = ja ∧
    AustrianLawLean.StmkPSMG.Aufzeichnungen.aufgezeichnetRechtzeitig ⟨2026, 6, 16⟩ ⟨2026, 6, 19⟩ = nein := by
  decide +kernel

/-- Gerät, zuletzt am 30. Dezember 2023 überprüft: am 30. Dezember 2026 in Ordnung, am 31. Dezember nicht. -/
theorem psm_geraet_frist :
    dauer .geraet = .jahre 3 ∧
    (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, nein, nein⟩ : AustrianLawLean.StmkPSMG.Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = ja ∧
    (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, nein, nein⟩ : AustrianLawLean.StmkPSMG.Geraete.Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkPSMG
