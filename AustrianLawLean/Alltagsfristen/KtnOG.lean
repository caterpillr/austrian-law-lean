import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnOG.Leitungsfunktionen

/-!
# Frist bei befristeten Leitungsfunktionen in Kärnten (§ 16 K-OG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Mitteilung vor Ablauf einer befristeten Leitung in Kärnten (§ 16 K-OG) | `ktn_mitteilung_drei_monate`

namespace AustrianLawLean.Alltagsfristen.KtnOG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Mitteilung des Landes vor Ablauf der befristeten Betrauung (§ 16 Abs 3). -/
  | weiterbestellungMitteilung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .weiterbestellungMitteilung => .monate 3

def beginn : Zeile → Beginn
  | .weiterbestellungMitteilung => .ablaufBefristung

def frei : Zeile → Frei
  | .weiterbestellungMitteilung => .offen

/-- Ablauf am 14. Juni 2027: Mitteilung am 12. März rechtzeitig, am 15. März endet die Leitung. -/
theorem ktn_mitteilung_drei_monate :
    dauer .weiterbestellungMitteilung = .monate 3 ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 12⟩) false = some .zustimmungFehlt ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 15⟩) true = some .endet := by
  decide +kernel


end AustrianLawLean.Alltagsfristen.KtnOG
