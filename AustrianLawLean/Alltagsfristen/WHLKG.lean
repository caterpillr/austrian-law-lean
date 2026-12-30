import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.WHLKG.Heizanlagen
import AustrianLawLean.WHLKG.Maengel

/-!
# Wiener Heizanlagen: erste Überprüfung und Sanierung für die Fristen-Seite (§§ 23, 25 WHLKG 2015)

Zwei Zeilen der Fristen-Seite. Ob ein Ende an einem freien Tag rückt, bleibt offen.

## Geltungsbeginn

Die Zeilen geben den Stand vom 30. Dezember 2026 wieder; frühere Fassungen behandeln die Module in `WHLKG`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wien, neue Heizung überprüfen und bei überschrittenen Werten sanieren (§§ 23, 25 WHLKG) | `whlkg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.WHLKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Erste Überprüfung nach der Inbetriebnahme (§ 23 Abs 1). -/
  | ersteUeberpruefung
  /-- Sanierung, Höchstfrist im Regelfall (§ 25). -/
  | sanierung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ersteUeberpruefung => .wochen 4
  | .sanierung => .wochen 8

def beginn : Zeile → Beginn
  | .ersteUeberpruefung => .inbetriebnahmeAnlage
  | .sanierung => .eintrittEreignis

def frei : Zeile → Frei
  | .ersteUeberpruefung => .offen
  | .sanierung => .offen

/-- Beide Fristen am Modell: letzter Tag ja, Tag danach nein. -/
theorem whlkg_fristen_uebersicht :
    dauer .ersteUeberpruefung = .wochen 4 ∧ dauer .sanierung = .wochen 8 ∧
    AustrianLawLean.WHLKG.Heizanlagen.ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 12⟩ = .ja ∧
    AustrianLawLean.WHLKG.Heizanlagen.ersteRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 2, 13⟩ = .nein ∧
    AustrianLawLean.WHLKG.Maengel.innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 1⟩ = some .ja ∧
    AustrianLawLean.WHLKG.Maengel.innerhalbHoechstfrist ⟨2026, 2, 4⟩ .achtWochen ⟨2026, 4, 2⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.WHLKG
