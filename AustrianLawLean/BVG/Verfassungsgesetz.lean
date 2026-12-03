/-!
# Beschluss eines Verfassungsgesetzes im Nationalrat (Art 44 Abs 1 B-VG)

„Verfassungsgesetze oder in einfachen Gesetzen enthaltene Verfassungsbestimmungen können vom
Nationalrat nur in Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von
zwei Dritteln der abgegebenen Stimmen beschlossen werden; …“

Die Zahl der Mitglieder (183) steht nicht im B-VG, sondern in § 1 Abs 1 der
Nationalrats-Wahlordnung 1992 (NRWO). Das Quorum des Art 44 hängt also von einer Zahl ab, die
außerhalb des B-VG festgelegt ist. Hier ist sie deshalb eine eigene, benannte Konstante.

Nicht modelliert: die ausdrückliche Bezeichnung als „Verfassungsgesetz“, die Zustimmung des
Bundesrates (Art 44 Abs 2), die Volksabstimmung (Art 44 Abs 3), die Geschäftsordnung des
Nationalrates. Offene Modellfrage: Was zählt als „abgegebene Stimme“, wenn Anwesende nicht abstimmen?
Das regelt nicht das B-VG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Verfassungsgesetz

/-- § 1 Abs 1 NRWO 1992: „Der Nationalrat besteht aus 183 Mitgliedern“. -/
def mitglieder : Nat := 183

/-- Art 44 Abs 1: Präsenzquorum (mindestens die Hälfte) und Zweidrittelmehrheit
    der abgegebenen Stimmen. -/
def beschlossen (anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ mitglieder ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

instance (a j n : Nat) : Decidable (beschlossen a j n) := by
  unfold beschlossen; infer_instance

/-- Bei 92 Anwesenden, die alle abstimmen, reichen 62 Ja-Stimmen. -/
example : beschlossen 92 62 30 := by decide

/-- 61 zu 31 reicht nicht. -/
example : ¬ beschlossen 92 61 31 := by decide

/-- 91 Anwesende sind zu wenige, auch bei Einstimmigkeit. -/
example : ¬ beschlossen 91 91 0 := by decide

/-- Wenn mehr als ein Drittel der abgegebenen Stimmen Nein ist, scheitert der Beschluss. -/
theorem sperrminoritaet (a j n : Nat) (h : 3 * n > j + n) : ¬ beschlossen a j n := by
  unfold beschlossen; omega

end AustrianLawLean.BVG.Verfassungsgesetz
