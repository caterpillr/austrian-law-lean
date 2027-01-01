import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnOG.Leitungsfunktionen
import AustrianLawLean.KtnOG.Objektivierung

/-!
# Fristen im Kärntner Landesdienst für die Übersicht (§§ 6, 10, 16 und 21 K-OG)

Die Zeilen dieses Gesetzes auf der Seite Fristen: Auskunft über die eigene Beurteilung und Mitteilung vor Ablauf einer befristeten Leitung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Kärntner Landesdienst, Auskunft über die Beurteilung binnen drei Tagen (§ 10 Abs 1 K-OG), Mitteilung vor Ablauf einer befristeten Leitung (§ 16 K-OG) | `ktnog_auskunft_frist`, `ktn_mitteilung_drei_monate`, `ktn_bewerbung_ohne_verfahren`

namespace AustrianLawLean.Alltagsfristen.KtnOG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Information über die Beurteilung begehren (§ 10 Abs 1). -/
  | auskunft
  /-- Mitteilung des Landes vor Ablauf der befristeten Betrauung (§ 16 Abs 2c). -/
  | weiterbestellungMitteilung
  /-- Bewerbung nach der Lehre ohne Auswahlverfahren (§ 6 Abs 1b). -/
  | lehrlingOhneVerfahren
  /-- Bewerbung nach der Ausbildung bei der KABEG ohne Verfahren (§ 21 Abs 2). -/
  | kabegOhneVerfahren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .auskunft => .tage 3
  | .weiterbestellungMitteilung => .monate 3
  | .lehrlingOhneVerfahren => .monate 6
  | .kabegOhneVerfahren => .jahre 1

def beginn : Zeile → Beginn
  | .auskunft => .eintrittEreignis
  | .weiterbestellungMitteilung => .ablaufBefristung
  | .lehrlingOhneVerfahren => .endeArbeitsverhaeltnis
  | .kabegOhneVerfahren => .endeFreiwilligesJahr

def frei : Zeile → Frei
  | .auskunft => .offen
  | .weiterbestellungMitteilung => .offen
  | .lehrlingOhneVerfahren => .offen
  | .kabegOhneVerfahren => .offen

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
/-- Bewerbung ohne Verfahren: sechs Monate nach der Weiterverwendungszeit, bei der KABEG ein Jahr nach der Ausbildung. -/
theorem ktn_bewerbung_ohne_verfahren :
    dauer .lehrlingOhneVerfahren = .monate 6 ∧ dauer .kabegOhneVerfahren = .jahre 1 ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.lehrlingOhneVerfahren true true false ⟨2027, 3, 1⟩ ⟨2027, 8, 31⟩ ⟨2028, 3, 1⟩ 0 = some .nein ∧
    AustrianLawLean.KtnOG.Leitungsfunktionen.absolventOhneVerfahren true true false ⟨2028, 7, 1⟩ ⟨2028, 6, 30⟩ ⟨2029, 7, 3⟩ 0 = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.KtnOG
