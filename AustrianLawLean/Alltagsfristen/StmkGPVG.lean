import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkGPVG.Wahlverfahren
import AustrianLawLean.StmkGPVG.Mitwirkung
import AustrianLawLean.StmkGPVG.Freistellung

/-!
# Fristen aus dem Steiermärkischen Gemeinde-Personalvertretungsgesetz für die Übersicht (§§ 10, 36, 39)

Zeilen der Fristen-Seite zur Wahlanfechtung, zum Einspruch gegen Personalmaßnahmen und zur Mitteilung einer Bildungsfreistellung. Die Grenzen stammen aus
`StmkGPVG.Wahlverfahren.anfechtungBegruendet` und `StmkGPVG.Mitwirkung.einspruchVorzulegen`. Die Anfechtung rückt an einem freien Tag
auf den nächsten Werktag (§ 33 Abs 2 AVG, Lesart im Modul); beim Einspruch ist es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Wahlanfechtung und Einspruch der steirischen Gemeinde-Personalvertretung | `gpvg_wahlanfechtung_zwei_wochen`, `gpvg_einspruch_zwei_wochen`, `gpvg_bildung_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.StmkGPVG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anfechtung der Wahl (§ 36). -/
  | gpvgWahlanfechtung
  /-- Einspruch gegen eine Personalmaßnahme (§ 10). -/
  | gpvgEinspruch
  /-- Mitteilung einer Bildungsfreistellung an den Dienstgeber (§ 39 Abs 4). -/
  | gpvgBildungsfreistellung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .gpvgWahlanfechtung => .wochen 2
  | .gpvgEinspruch => .wochen 2
  | .gpvgBildungsfreistellung => .wochen 4

def beginn : Zeile → Beginn
  | .gpvgWahlanfechtung => .kundmachungGemeindeamt
  | .gpvgEinspruch => .zustellungMitteilung
  | .gpvgBildungsfreistellung => .rueckwaertsGewollterBeginn

def frei : Zeile → Frei
  | .gpvgWahlanfechtung => .auchHeiligabend
  | .gpvgEinspruch => .offen
  | .gpvgBildungsfreistellung => .offen

/-- Zwei Wochen ab Kundmachung des Wahlergebnisses: am 21. Juni rechtzeitig, am 22. Juni nicht; endet die Frist am Samstag, genügt
    Montag. -/
theorem gpvg_wahlanfechtung_zwei_wochen :
    dauer .gpvgWahlanfechtung = .wochen 2 ∧
    AustrianLawLean.StmkGPVG.Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja ∧
    AustrianLawLean.StmkGPVG.Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 7⟩ ⟨2027, 6, 22⟩ ⟨.ja, .ja, .ja⟩ = .nein ∧
    AustrianLawLean.StmkGPVG.Wahlverfahren.anfechtungBegruendet ⟨2027, 6, 5⟩ ⟨2027, 6, 21⟩ ⟨.ja, .ja, .ja⟩ = .ja := by decide +kernel

/-- Zwei Wochen ab Mitteilung: der begründete Einspruch am 15. März ist vorzulegen, am 16. März nicht. -/
theorem gpvg_einspruch_zwei_wochen :
    dauer .gpvgEinspruch = .wochen 2 ∧
    AustrianLawLean.StmkGPVG.Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .ja .nein = .ja ∧
    AustrianLawLean.StmkGPVG.Mitwirkung.einspruchVorzulegen ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ .ja .nein = .nein := by decide +kernel

/-- Freistellung ab 28. Mai 2027: Mitteilung am 30. April rechtzeitig, am 1. Mai zu spät. -/
theorem gpvg_bildung_vier_wochen :
    dauer .gpvgBildungsfreistellung = .wochen 4 ∧
    AustrianLawLean.StmkGPVG.Freistellung.mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 4, 30⟩ = .ja ∧
    AustrianLawLean.StmkGPVG.Freistellung.mitteilungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 5, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.StmkGPVG
