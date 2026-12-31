import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.PvZeiten

/-!
# Fristen aus dem GSVG für die Übersicht (§§ 115 und 116)

Zeilen der Fristen-Seite zum Nachkauf von Schul- und Studienzeiten, zu freiwilligen Beiträgen und zu den Beiträgen während
des Verlassenschaftsverfahrens. Dauer und Beginn stammen aus `GSVG.PvZeiten`. Ob ein Fristende an einem freien Tag rückt,
ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nachkauf und Pensionsbeiträge (§§ 115, 116 GSVG) | `gsvg5_fristen_pension`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG5

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nachkauf ohne Raten bezahlen (§ 116 Abs 10 Z 2). -/
  | gsvgNachkaufZahlen
  /-- Freiwilligen Beitrag für einen Monat zahlen (§ 115 Abs 1 Z 3). -/
  | gsvgFreiwilligerBeitrag
  /-- Beiträge für die Dauer des Verlassenschaftsverfahrens (§ 115 Abs 4). -/
  | gsvgVerlassenschaftsbeitraege
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgNachkaufZahlen => .monate 3
  | .gsvgFreiwilligerBeitrag => .monate 12
  | .gsvgVerlassenschaftsbeitraege => .jahre 2

def beginn : Zeile → Beginn
  | .gsvgNachkaufZahlen => .verstaendigungNachkauf
  | .gsvgFreiwilligerBeitrag => .ablaufBeitragsmonat
  | .gsvgVerlassenschaftsbeitraege => .eintrittEreignis

def frei : Zeile → Frei
  | .gsvgNachkaufZahlen => .offen
  | .gsvgFreiwilligerBeitrag => .offen
  | .gsvgVerlassenschaftsbeitraege => .offen

open AustrianLawLean.GSVG.PvZeiten in
/-- Die drei Fristen am letzten Tag und danach. -/
theorem gsvg5_fristen_pension :
    nachkaufNeuFestsetzung false .nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 7, 1⟩ = .nein ∧
    nachkaufNeuFestsetzung false .nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = .ja ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 3, 31⟩ false 0 .ja) = .ja ∧
    beitragszeitSonst (.freiwillig 2025 3 ⟨2026, 4, 1⟩ false 0 .ja) = .nein ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = .ja ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 4⟩ (some ⟨2026, 5, 3⟩) = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG5
