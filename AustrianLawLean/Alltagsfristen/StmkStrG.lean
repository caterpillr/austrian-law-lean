import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkStrG.Enteignungsverfahren

/-!
# Entschädigung bei Enteignung für steirische Straßen (§ 50 Steiermärkisches Landes-Straßenverwaltungsgesetz 1964)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Gerechnet wird ab 1. Jänner 2014; davor ist das Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Entschädigung nach Enteignung für eine steirische Straße vom Gericht feststellen lassen (§ 50 LStVG) | `stmk_strasse_anrufung`

namespace AustrianLawLean.Alltagsfristen.StmkStrG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Gericht anrufen (§ 50 Abs 1 mit § 18 EisbEG). -/
  | anrufung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .anrufung => .monate 3

def beginn : Zeile → Beginn
  | .anrufung => .rechtskraft

def frei : Zeile → Frei
  | .anrufung => .offen

/-- Rechtskraft 2. März 2026: am 2. Juni rechtzeitig, am 3. Juni nicht mehr. -/
theorem stmk_strasse_anrufung :
    dauer .anrufung = .monate 3 ∧
    AustrianLawLean.StmkStrG.Enteignungsverfahren.anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = ja ∧
    AustrianLawLean.StmkStrG.Enteignungsverfahren.anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StmkStrG
