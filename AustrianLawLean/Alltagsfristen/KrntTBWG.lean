import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KrntTBWG.Voraussetzungen

/-!
# Fristen für Wettunternehmen in Kärnten für die Übersicht (§ 5 Abs 2 und § 1 Abs 4 K-TBWG)

Zwei Zeilen der Fristen-Seite: die Bankbestätigung vor dem Auslaufen erneuern und vorlegen, und die vorübergehende Tätigkeit
eine Woche vor Beginn anzeigen. Ob sich das Ende wegen eines freien Tages verschiebt, sagt das Gesetz nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bankbestätigung und Anzeige für Wettunternehmen in Kärnten (§§ 1 Abs 4, 5 Abs 2 K-TBWG) | `ktbwg_bankbestaetigung_frist`, `ktbwg_anzeige_frist`

namespace AustrianLawLean.Alltagsfristen.KrntTBWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.KrntTBWG.Voraussetzungen (erloschen anzeigeRechtzeitig)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erneuerte Bankbestätigung vorlegen (§ 5 Abs 2). -/
  | bankbestaetigung
  /-- Vorübergehende Tätigkeit anzeigen (§ 1 Abs 4). -/
  | voruebergehendeTaetigkeit
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bankbestaetigung => .tage 1
  | .voruebergehendeTaetigkeit => .wochen 1

def beginn : Zeile → Beginn
  | .bankbestaetigung => .eintrittEreignis
  | .voruebergehendeTaetigkeit => .rueckwaertsBetriebsbeginn

def frei : Zeile → Frei
  | .bankbestaetigung => .offen
  | .voruebergehendeTaetigkeit => .offen

/-- Am Tag vor dem Auslaufen vorgelegt bleibt die Bewilligung; am letzten Tag selbst ist es offen, ohne Vorlage erlischt sie. -/
theorem ktbwg_bankbestaetigung_frist :
    dauer .bankbestaetigung = .tage 1 ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 3, 30⟩, 12)) = some .nein ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ (some (⟨2026, 3, 31⟩, 12)) = some .offen ∧
    erloschen ⟨2026, 3, 31⟩ ⟨2026, 4, 1⟩ none = some .ja := by decide

/-- Beginn Montag, 15. Juni 2026: Anzeige am 8. Juni rechtzeitig, am 9. Juni nicht. -/
theorem ktbwg_anzeige_frist :
    dauer .voruebergehendeTaetigkeit = .wochen 1 ∧
    anzeigeRechtzeitig kalender2026 ⟨2026, 6, 8⟩ ⟨2026, 6, 15⟩ = some .ja ∧
    anzeigeRechtzeitig kalender2026 ⟨2026, 6, 9⟩ ⟨2026, 6, 15⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.KrntTBWG
