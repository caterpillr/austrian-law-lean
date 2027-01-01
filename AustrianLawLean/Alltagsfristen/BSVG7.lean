import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.PvAusgleichszulageVerfahren

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 144 und 146)

Zeilen der Fristen-Seite zum Jahresausgleich und zur Meldeaufforderung bei der Ausgleichszulage. Dauer und Beginn stammen aus
`BSVG.PvAusgleichszulageVerfahren`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Jahresausgleich und Meldeaufforderung zur BSVG-Ausgleichszulage (§§ 144, 146 BSVG) | `bsvg7_frist_jahresausgleich`, `bsvg7_frist_meldeaufforderung`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG7

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Jahresausgleich zur Ausgleichszulage beantragen (§ 144 Abs 5). -/
  | bsvgJahresausgleichAz
  /-- Der Aufforderung zur Meldung bei der Ausgleichszulage nachkommen (§ 146 Abs 2). -/
  | bsvgAzMeldeaufforderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgJahresausgleichAz => .monate 3
  | .bsvgAzMeldeaufforderung => .monate 2

def beginn : Zeile → Beginn
  | .bsvgJahresausgleichAz => .eintrittEreignis
  | .bsvgAzMeldeaufforderung => .zustellung

def frei : Zeile → Frei
  | .bsvgJahresausgleichAz => .offen
  | .bsvgAzMeldeaufforderung => .offen

open AustrianLawLean.BSVG AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- Der Antrag ist bis 31. März rechtzeitig. -/
theorem bsvg7_frist_jahresausgleich :
    dauer .bsvgJahresausgleichAz = .monate 3 ∧
    PvAusgleichszulageVerfahren.jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    PvAusgleichszulageVerfahren.jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein := by decide +kernel

open AustrianLawLean.BSVG in
/-- Die Frist läuft zwei Monate ab Zustellung. -/
theorem bsvg7_frist_meldeaufforderung :
    dauer .bsvgAzMeldeaufforderung = .monate 2 ∧
    PvAusgleichszulageVerfahren.meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG7
