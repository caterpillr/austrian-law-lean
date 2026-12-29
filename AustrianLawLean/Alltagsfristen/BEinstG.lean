import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BEinstG.Diskriminierung
import AustrianLawLean.BEinstG.Beschwerde19

/-!
# Fristen aus dem BEinstG für die Übersicht (§§ 7k, 19 BEinstG)

Zwei Zeilen der Fristen-Seite: Schlichtung nach einer Kündigung wegen Behinderung und Beschwerde gegen den Behindertenausschuss. Die Dauern kommen aus
`BEinstG.Diskriminierung.klageStatus` und `BEinstG.Beschwerde19.beschwerdeRechtzeitig`. Ob ein Ende an einem freien Tag rückt, sagt die Zeile nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Schlichtung (14 Tage) und Beschwerde gegen den Behindertenausschuss (6 Wochen) | `beinstg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.BEinstG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Schlichtung nach einer Kündigung oder Entlassung wegen Behinderung (§ 7k). -/
  | schlichtungKuendigung
  /-- Beschwerde gegen einen Bescheid des Behindertenausschusses (§ 19 Abs 1). -/
  | beschwerdeAusschuss
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .schlichtungKuendigung => .tage 14
  | .beschwerdeAusschuss => .wochen 6

def beginn : Zeile → Beginn
  | .schlichtungKuendigung => .zugangKuendigung
  | .beschwerdeAusschuss => .zustellung

def frei : Zeile → Frei
  | .schlichtungKuendigung => .nichtErfasst
  | .beschwerdeAusschuss => .nichtErfasst

/-- Die Dauern stehen im Modell: am 14. Tag ist die Schlichtung noch rechtzeitig, am 15. nicht; die Beschwerde ist sechs Wochen lang rechtzeitig. -/
theorem beinstg_fristen_uebersicht :
    (dauer .schlichtungKuendigung).zahl = 14 ∧ (dauer .beschwerdeAusschuss).zahl = 6 ∧
    AustrianLawLean.BEinstG.Diskriminierung.klageStatus { zugang := 0 } 14 = .schlichtungNoetig ∧
    AustrianLawLean.BEinstG.Diskriminierung.klageStatus { zugang := 0 } 15 = .verfristet ∧
    AustrianLawLean.BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    AustrianLawLean.BEinstG.Beschwerde19.beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BEinstG
