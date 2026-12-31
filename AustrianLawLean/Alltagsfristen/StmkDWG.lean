import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkDWG.Verfahren

/-!
# Frist für den Bescheidantrag zur Weiterverwendung von Daten des Landes Steiermark für die Übersicht

Die Zeile der Fristen-Seite aus `StmkDWG.Verfahren` (§ 12 Abs 2 Stmk. Dokumenten-Weiterverwendungsgesetz). Ob ein
Ende an einem freien Tag rückt, bleibt offen.

## Geltungsbeginn

§ 12 Abs 2 gilt in der gelesenen Fassung seit 1. Jänner 2014.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheidantrag zur Weiterverwendung von Daten in der Steiermark | `stmk_weiterverwendung_frist`

namespace AustrianLawLean.Alltagsfristen.StmkDWG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Bescheid nach Ablehnung (§ 12 Abs 2). -/
  | stmkWeiterverwendungBescheid
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .stmkWeiterverwendungBescheid => .wochen 2

def beginn : Zeile → Beginn
  | .stmkWeiterverwendungBescheid => .zustellungMitteilung

def frei : Zeile → Frei
  | .stmkWeiterverwendungBescheid => .offen

/-- § 12 Abs 2: Zugang der Mitteilung am 1. Dezember 2026, zwei Wochen bis 15. Dezember; am 16. ist der Antrag verspätet. -/
theorem stmk_weiterverwendung_frist :
    dauer .stmkWeiterverwendungBescheid = .wochen 2 ∧
    AustrianLawLean.StmkDWG.rechtsschutzantragFrist AustrianLawLean.AVG.Fristen.kalender2026
      (AustrianLawLean.AVG.Fristen.tagNr 2026 12 1) = .am (AustrianLawLean.AVG.Fristen.tagNr 2026 12 15) := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkDWG
