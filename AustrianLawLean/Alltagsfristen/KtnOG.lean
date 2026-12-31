import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnOG.Leitungsfunktionen
import AustrianLawLean.KtnOG.Objektivierung

/-!
# Fristen im Kärntner Landesdienst für die Übersicht (§ 10 Abs 1 und § 16 K-OG)

Die Zeilen dieses Gesetzes auf der Seite Fristen: Auskunft über die eigene Beurteilung und Mitteilung vor Ablauf einer befristeten Leitung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärntner Landesdienst, Auskunft über die Beurteilung binnen drei Tagen (§ 10 Abs 1 K-OG), Mitteilung vor Ablauf einer befristeten Leitung (§ 16 K-OG) | `ktnog_auskunft_frist`, `ktn_mitteilung_drei_monate`

namespace AustrianLawLean.Alltagsfristen.KtnOG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Information über die Beurteilung begehren (§ 10 Abs 1). -/
  | auskunft
  /-- Mitteilung des Landes vor Ablauf der befristeten Betrauung (§ 16 Abs 2c). -/
  | weiterbestellungMitteilung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .auskunft => .tage 3
  | .weiterbestellungMitteilung => .monate 3

def beginn : Zeile → Beginn
  | .auskunft => .eintrittEreignis
  | .weiterbestellungMitteilung => .ablaufBefristung

def frei : Zeile → Frei
  | .auskunft => .offen
  | .weiterbestellungMitteilung => .offen

set_option maxRecDepth 100000 in
/-- Mitteilung am 22. 12. 2026: am 25. 12. rechtzeitig, am 30. 12. nicht. -/
theorem ktnog_auskunft_frist :
    dauer .auskunft = .tage 3 ∧
    AustrianLawLean.KtnOG.Objektivierung.informationsbegehrenRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 25⟩ = .ja ∧
    AustrianLawLean.KtnOG.Objektivierung.informationsbegehrenRechtzeitig ⟨2026, 12, 22⟩ ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- Ablauf am 14. Juni 2027: Mitteilung am 12. März rechtzeitig, am 15. März endet die Leitung. -/
theorem ktn_mitteilung_drei_monate :
    dauer .weiterbestellungMitteilung = .monate 3 ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 12⟩) false = some .zustimmungFehlt ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.betrauungNachAblauf 1 ⟨2027, 6, 14⟩ (some ⟨2027, 3, 15⟩) true = some .endet := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnOG
