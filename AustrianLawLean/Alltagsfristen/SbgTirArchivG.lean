import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgArchivG.Schutzfrist
import AustrianLawLean.TirArchivG.Schutzfrist

/-!
# Salzburger und Tiroler Archivgesetz: Schutzfrist 20 Jahre

Die Zeile der Fristen-Seite: Archivgut ist 20 Jahre ab der letzten inhaltlichen Bearbeitung gesperrt (Salzburg § 4, Tirol § 9); das ist eine Wartezeit,
sie rückt nicht auf einen Werktag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Salzburger und Tiroler Archivgesetz: Schutzfrist 20 Jahre | `archivg_uebersicht_schutzfrist_zwanzig_jahre`

namespace AustrianLawLean.Alltagsfristen.SbgTirArchivG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schutzfrist für Archivgut (§ 4 Sbg, § 9 Tir). -/
  | archivSchutzfrist
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .archivSchutzfrist => .jahre 20

def beginn : Zeile → Beginn
  | .archivSchutzfrist => .eintrittEreignis

def frei : Zeile → Frei
  | .archivSchutzfrist => .keine

theorem archivg_uebersicht_schutzfrist_zwanzig_jahre :
    dauer .archivSchutzfrist = .jahre 20 ∧
    AustrianLawLean.SbgArchivG.lage AustrianLawLean.SbgArchivG.beispielAkte ⟨2046, 1, 2⟩ = .abgelaufen ∧
    AustrianLawLean.TirArchivG.lage AustrianLawLean.TirArchivG.beispielAkte ⟨2045, 12, 31⟩ = .laeuft ⟨2046, 1, 1⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgTirArchivG
