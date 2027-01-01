import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.PvZeiten

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 106 und 107)

Zeilen der Fristen-Seite zum Nachkauf von Schul- und Studienzeiten, zu freiwilligen Beiträgen und zu den Beiträgen während
des Verlassenschaftsverfahrens in der Pensionsversicherung der Bauern. Dauer und Beginn stammen aus `BSVG.PvZeiten`. Ob ein
Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nachkauf und Pensionsbeiträge der Bauern (§§ 106, 107 BSVG) | `bsvg5_fristen_pension`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG5

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Nachkauf ohne Raten bezahlen (§ 107 Abs 10 Z 2). -/
  | bsvgNachkaufZahlen
  /-- Freiwilligen Beitrag für einen Monat zahlen (§ 106 Abs 1 Z 3). -/
  | bsvgFreiwilligerBeitrag
  /-- Beiträge für die Dauer des Verlassenschaftsverfahrens (§ 106 Abs 4). -/
  | bsvgVerlassenschaftsbeitraege
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgNachkaufZahlen => .monate 3
  | .bsvgFreiwilligerBeitrag => .monate 12
  | .bsvgVerlassenschaftsbeitraege => .jahre 2

def beginn : Zeile → Beginn
  | .bsvgNachkaufZahlen => .verstaendigungNachkauf
  | .bsvgFreiwilligerBeitrag => .ablaufBeitragsmonat
  | .bsvgVerlassenschaftsbeitraege => .eintrittEreignis

def frei : Zeile → Frei
  | .bsvgNachkaufZahlen => .offen
  | .bsvgFreiwilligerBeitrag => .offen
  | .bsvgVerlassenschaftsbeitraege => .offen

open AustrianLawLean.BSVG.PvZeiten in
/-- Die drei Fristen am letzten Tag und danach. -/
theorem bsvg5_fristen_pension :
    nachkaufNeuFestsetzung false .nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 7, 1⟩ = .nein ∧
    nachkaufNeuFestsetzung false .nein ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = .ja ∧
    beitragszeit (.freiwillig 2025 3 ⟨2026, 3, 31⟩ false 0 .ja) = .ja ∧
    beitragszeit (.freiwillig 2025 3 ⟨2026, 4, 1⟩ false 0 .ja) = .nein ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 3⟩ (some ⟨2026, 5, 3⟩) = .ja ∧
    verlassenschaftsbeitraege true true false ⟨2028, 5, 4⟩ (some ⟨2026, 5, 3⟩) = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG5
