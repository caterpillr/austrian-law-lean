import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkGPVG.Wahlverfahren
import AustrianLawLean.StmkGPVG.Mitwirkung

/-!
# Fristen aus dem Steiermärkischen Gemeinde-Personalvertretungsgesetz für die Übersicht (§§ 10, 36)

Zeilen der Fristen-Seite zur Wahlanfechtung und zum Einspruch gegen Personalmaßnahmen. Die Grenzen stammen aus
`StmkGPVG.Wahlverfahren.anfechtungBegruendet` und `StmkGPVG.Mitwirkung.einspruchVorzulegen`. Ob ein Fristende an einem freien
Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wahlanfechtung und Einspruch der steirischen Gemeinde-Personalvertretung | `gpvg_wahlanfechtung_zwei_wochen`, `gpvg_einspruch_zwei_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkGPVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anfechtung der Wahl (§ 36). -/
  | gpvgWahlanfechtung
  /-- Einspruch gegen eine Personalmaßnahme (§ 10). -/
  | gpvgEinspruch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gpvgWahlanfechtung => .wochen 2
  | .gpvgEinspruch => .wochen 2

def beginn : Zeile → Beginn
  | .gpvgWahlanfechtung => .kundmachungGemeindeamt
  | .gpvgEinspruch => .zustellungMitteilung

def frei : Zeile → Frei
  | .gpvgWahlanfechtung => .offen
  | .gpvgEinspruch => .offen

/-- Zwei Wochen ab Kundmachung des Wahlergebnisses: am 21. Juni rechtzeitig, am 22. Juni nicht. -/
theorem gpvg_wahlanfechtung_zwei_wochen :
    dauer .gpvgWahlanfechtung = .wochen 2 ∧
    AustrianLawLean.StmkGPVG.Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja ∧
    AustrianLawLean.StmkGPVG.Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ ⟨.ja, .ja, .ja⟩ = .nein := by decide +kernel

/-- Zwei Wochen ab Mitteilung: der begründete Einspruch am 15. März ist vorzulegen, am 16. März nicht. -/
theorem gpvg_einspruch_zwei_wochen :
    dauer .gpvgEinspruch = .wochen 2 ∧
    AustrianLawLean.StmkGPVG.Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .ja .nein = .ja ∧
    AustrianLawLean.StmkGPVG.Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja .nein = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StmkGPVG
