import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GSVG.PvAusgleichszulageVerfahren

/-!
# Fristen aus dem GSVG für die Übersicht (§§ 153 und 155)

Zeilen der Fristen-Seite zum Jahresausgleich und zur Meldeaufforderung bei der Ausgleichszulage. Dauer und Beginn stammen aus
`GSVG.PvAusgleichszulageVerfahren`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Jahresausgleich und Meldeaufforderung zur GSVG-Ausgleichszulage (§§ 153, 155 GSVG) | `gsvg7_frist_jahresausgleich`, `gsvg7_frist_meldeaufforderung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GSVG7

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Jahresausgleich zur Ausgleichszulage beantragen (§ 153 Abs 5). -/
  | gsvgJahresausgleichAz
  /-- Der Aufforderung zur Meldung bei der Ausgleichszulage nachkommen (§ 155 Abs 2). -/
  | gsvgAzMeldeaufforderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gsvgJahresausgleichAz => .monate 3
  | .gsvgAzMeldeaufforderung => .monate 2

def beginn : Zeile → Beginn
  | .gsvgJahresausgleichAz => .eintrittEreignis
  | .gsvgAzMeldeaufforderung => .zustellung

def frei : Zeile → Frei
  | .gsvgJahresausgleichAz => .offen
  | .gsvgAzMeldeaufforderung => .offen

open AustrianLawLean.GSVG AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- Der Antrag ist bis 31. März rechtzeitig. -/
theorem gsvg7_frist_jahresausgleich :
    dauer .gsvgJahresausgleichAz = .monate 3 ∧
    PvAusgleichszulageVerfahren.jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    PvAusgleichszulageVerfahren.jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein := by decide +kernel

open AustrianLawLean.GSVG in
/-- Die Frist läuft zwei Monate ab Zustellung. -/
theorem gsvg7_frist_meldeaufforderung :
    dauer .gsvgAzMeldeaufforderung = .monate 2 ∧
    PvAusgleichszulageVerfahren.meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.GSVG7
