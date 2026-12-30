import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.WHLKG.Heizanlagen
import AustrianLawLean.WHLKG.Maengel
import AustrianLawLean.WHLKG.Effizienz

/-!
# Wiener Heizanlagen: erste Überprüfung und Sanierung für die Fristen-Seite (§§ 23 bis 25 WHLKG 2015)

Vier Zeilen der Fristen-Seite und ein Hinweis zu den festen Endtagen nach § 14b Abs 1 und 1a. Ob ein Ende an einem freien Tag rückt, bleibt offen.

## Geltungsbeginn

Die Zeilen geben den Stand vom 30. Dezember 2026 wieder; frühere Fassungen behandeln die Module in `WHLKG`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wien, neue, geänderte oder reparierte Heizung überprüfen und bei überschrittenen Werten sanieren (§§ 23 bis 25 WHLKG) und Ausrüstung von Nicht-Wohngebäuden (§ 14b) | `whlkg_fristen_uebersicht`, `whlkg_gebaeude_automatisierung`

namespace AustrianLawLean.Alltagsfristen.WHLKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erste Überprüfung nach der Inbetriebnahme (§ 23 Abs 1). -/
  | ersteUeberpruefung
  /-- Außerordentliche Überprüfung nach einer Änderung der Anlage (§ 24 Abs 2). -/
  | ausserordentlich
  /-- Neuerliche Überprüfung nach Behebung eines Mangels (§ 25 Abs 5). -/
  | neuerlich
  /-- Sanierung, Höchstfrist im Regelfall (§ 25). -/
  | sanierung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ersteUeberpruefung => .wochen 4
  | .ausserordentlich => .wochen 4
  | .neuerlich => .wochen 4
  | .sanierung => .wochen 8

def beginn : Zeile → Beginn
  | .ersteUeberpruefung => .inbetriebnahmeAnlage
  | .ausserordentlich => .eintrittAenderung
  | .neuerlich => .wegfallHindernis
  | .sanierung => .eintrittEreignis

def frei : Zeile → Frei
  | .ersteUeberpruefung => .offen
  | .ausserordentlich => .offen
  | .neuerlich => .offen
  | .sanierung => .offen

/-- Beide Fristen am Modell: letzter Tag ja, Tag danach nein. -/
theorem whlkg_fristen_uebersicht :
    dauer .ersteUeberpruefung = .wochen 4 ∧ dauer .sanierung = .wochen 8 ∧
    AustrianLawLean.WHLKG.Heizanlagen.ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 12⟩ = .ja ∧
    AustrianLawLean.WHLKG.Heizanlagen.ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 13⟩ = .nein ∧
    AustrianLawLean.WHLKG.Heizanlagen.ausserordentlich .kesselOderBrennerGetauscht = .vierWochen ∧
    AustrianLawLean.WHLKG.Maengel.nachpruefungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 12⟩ = .ja ∧
    AustrianLawLean.WHLKG.Maengel.nachpruefungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 13⟩ = .nein ∧
    AustrianLawLean.WHLKG.Maengel.innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 1⟩ = some .ja ∧
    AustrianLawLean.WHLKG.Maengel.innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 2⟩ = some .nein := by
  decide +kernel

/-- § 14b Abs 1 und 1a: die Endtage des Hinweises auf der Fristen-Seite. -/
theorem whlkg_gebaeude_automatisierung :
    AustrianLawLean.WHLKG.Effizienz.ausruestung ⟨2027, 1, 1⟩ false 80000 .ja .automatisierung = some (.bis ⟨2029, 12, 31⟩) ∧
    AustrianLawLean.WHLKG.Effizienz.ausruestung ⟨2027, 1, 1⟩ false 80000 .ja .beleuchtung = some (.bis ⟨2029, 12, 31⟩) ∧
    AustrianLawLean.WHLKG.Effizienz.ausruestung ⟨2027, 1, 1⟩ false 300000 .ja .beleuchtung = some (.bis ⟨2027, 12, 31⟩) ∧
    AustrianLawLean.WHLKG.Effizienz.ausruestung ⟨2027, 1, 1⟩ false 300000 .ja .automatisierung = some .besteht := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.WHLKG
