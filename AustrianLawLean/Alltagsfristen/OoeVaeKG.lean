import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeVaeKG.Karenz

/-!
# Karenzmeldungen von Vätern im oberösterreichischen Landes- und Gemeindedienst (§ 2 Abs 5, § 3 Abs 3 Oö. VKG)

Die Zeilen dieses Gesetzes auf der Seite Fristen. Die Rückwärtsfrist des § 3 Abs 3 Satz 1 ist mit dem Baustein des gleichlautenden
niederösterreichischen Falls gerechnet (`NOeVKG.Karenzurlaub.meldungNachMutter`, drei Monate vor dem Ende der Karenz der Mutter).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Karenzmeldungen oberösterreichischer Väter, acht Wochen nach der Geburt und drei Monate vor Ende der Karenz der Mutter (§ 2 Abs 5, § 3 Abs 3 Oö. VKG) | `ooe_vater_karenz_meldungen`

namespace AustrianLawLean.Alltagsfristen.OoeVaeKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Meldung zum frühestmöglichen Beginn (§ 2 Abs 5 Satz 1). -/
  | meldungFruehesterBeginn
  /-- Meldung im Anschluss an die Karenz der Mutter (§ 3 Abs 3). -/
  | meldungNachMutter
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .meldungFruehesterBeginn => .wochen 8
  | .meldungNachMutter => .monate 3

def beginn : Zeile → Beginn
  | .meldungFruehesterBeginn => .entbindung
  | .meldungNachMutter => .rueckwaertsKarenzEndeMutter

def frei : Zeile → Frei
  | .meldungFruehesterBeginn => .offen
  | .meldungNachMutter => .offen

/-- Geburt am 1. März 2027: Die Meldung nach § 2 Abs 5 ist bis zum 56. Tag danach fällig. Endet die Karenz der Mutter am 1. Juni 2027,
ist die Meldung am 1. März 2027 rechtzeitig, am 2. März nicht. -/
theorem ooe_vater_karenz_meldungen :
    dauer .meldungFruehesterBeginn = .wochen 8 ∧ dauer .meldungNachMutter = .monate 3 ∧
    AustrianLawLean.OoeVaeKG.Karenz.meldefristRechnerisch ⟨2027, 3, 1⟩ = some ⟨2027, 4, 26⟩ ∧
    AustrianLawLean.NOeVKG.Karenzurlaub.meldungNachMutter ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ none ⟨2027, 3, 1⟩ = .ja ∧
    AustrianLawLean.NOeVKG.Karenzurlaub.meldungNachMutter ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ none ⟨2027, 3, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.OoeVaeKG
