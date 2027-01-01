import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.WienWIWG.Rechtsschutz

/-!
# Wiener Informationsweiterverwendungsgesetz: Bescheid beantragen (§§ 15 und 16)

Die Zeile der Fristen-Seite: nach der ablehnenden Mitteilung oder dem Vertragsangebot der Stadt Wien binnen vier Wochen einen Bescheid beantragen
(`WienWIWG.antragFrist`, § 15 Abs 1 Satz 2, § 16 Abs 1 Satz 2; Verschiebung nach § 18 Abs 2 mit dem AVG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wiener Informationsweiterverwendungsgesetz: Bescheid beantragen (§§ 15 und 16) | `wiwg_uebersicht_bescheid_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.WIWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid beantragen (§ 15 Abs 1, § 16 Abs 1). -/
  | bescheidBeantragen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidBeantragen => .wochen 4

def beginn : Zeile → Beginn
  | .bescheidBeantragen => .zustellung

def frei : Zeile → Frei
  | .bescheidBeantragen => .auchHeiligabend

theorem wiwg_uebersicht_bescheid_vier_wochen :
    dauer .bescheidBeantragen = .wochen 4 ∧
    AustrianLawLean.WienWIWG.antragFrist AustrianLawLean.AVG.Fristen.kalender2026 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 1) =
      AustrianLawLean.AVG.Fristen.tagNr 2026 12 29 := by decide +kernel

end AustrianLawLean.Alltagsfristen.WIWG
