import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirIWG.Verfahren

/-!
# Tiroler Informationsweiterverwendungsgesetz: Bescheid verlangen (§ 14)

Die Zeile der Fristen-Seite: nach der Mitteilung der öffentlichen Stelle binnen zwei Wochen ab Zustellung schriftlich und begründet einen Bescheid
verlangen (`TirIWG.verlangenFrist`, § 14 Abs 4 Satz 4).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Tiroler Informationsweiterverwendungsgesetz: Bescheid verlangen (§ 14) | `tiwg_uebersicht_verlangen_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.TIWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid verlangen (§ 14 Abs 4). -/
  | bescheidVerlangen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidVerlangen => .wochen 2

def beginn : Zeile → Beginn
  | .bescheidVerlangen => .zustellung

def frei : Zeile → Frei
  | .bescheidVerlangen => .offen

theorem tiwg_uebersicht_verlangen_zwei_wochen :
    dauer .bescheidVerlangen = .wochen 2 ∧
    AustrianLawLean.TirIWG.verlangenFrist AustrianLawLean.AVG.Fristen.kalender2026 (AustrianLawLean.AVG.Fristen.tagNr 2026 12 1) =
      AustrianLawLean.Grundlagen.Fristende.Ende.am (AustrianLawLean.AVG.Fristen.tagNr 2026 12 15) := by decide +kernel

end AustrianLawLean.Alltagsfristen.TIWG
