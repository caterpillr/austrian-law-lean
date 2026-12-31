/-!
# Lehrplanverordnungen: Schema für das stufenweise Anlaufen (reine Logik)

Dieses Modul zitiert keine Norm. Es liefert die Sprache für die sechs Verordnungsmodule unter `Lehrplaene/`: Ein neuer Lehrplan
(oder eine neue Fassung) läuft je Schulstufe oder Klasse ab einem bestimmten Schuljahr, gewöhnlich schrittweise aufsteigend.
Schuljahre werden mit dem Kalenderjahr ihres Beginns bezeichnet (2026 heißt 2026/27). Die Jahreszahlen stehen in den
Verordnungsmodulen mit ihren Fundstellen.

## Nicht modelliert

Verschiebungen durch die Behörde (nur wo eine Verordnung sie vorsieht, dort im Modul), ein Wechsel der Schule oder Klasse
(Wiederholen, Überspringen) und einzelne spätere Änderungen, die nur Teile eines Lehrplans betreffen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Stufenweises Anlaufen eines Lehrplans (reine Logik, keine Norm) | `neu_bleibt_neu`

namespace AustrianLawLean.Lehrplaene

/-- Was für eine Stufe in einem Schuljahr gilt. -/
inductive Fassung where
  /-- Die neue Fassung läuft bereits. -/
  | neu
  /-- Noch die bisherige Regelung. -/
  | bisher
  /-- Die Verordnung sagt für diese Stufe nichts (es gibt sie nicht oder sie ist nicht gelesen). -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- Je Stufe das Schuljahr (Beginnjahr), ab dem die neue Fassung läuft; `none`: für diese Stufe nicht geregelt. -/
abbrev Anlaufen := Nat → Option Nat

/-- Welche Fassung gilt für die Stufe `stufe` im Schuljahr, das im Jahr `schuljahr` beginnt? -/
def fassung (a : Anlaufen) (stufe schuljahr : Nat) : Fassung :=
  match a stufe with
  | none => .nichtErfasst
  | some j => if j ≤ schuljahr then .neu else .bisher

example : fassung (fun _ => some 2020) 1 2019 = .bisher ∧ fassung (fun _ => some 2020) 1 2020 = .neu ∧
    fassung (fun _ => none) 1 2020 = .nichtErfasst := by decide

/-- Läuft die neue Fassung einmal, läuft sie auch in jedem späteren Schuljahr (für dieselbe Stufe). -/
theorem neu_bleibt_neu (a : Anlaufen) (stufe s t : Nat) (h : s ≤ t) (hn : fassung a stufe s = .neu) :
    fassung a stufe t = .neu := by
  unfold fassung at *
  cases ha : a stufe with
  | none => simp [ha] at hn
  | some j =>
    simp only [ha] at hn ⊢
    by_cases hj : j ≤ s
    · simp [Nat.le_trans hj h]
    · simp [hj] at hn

end AustrianLawLean.Lehrplaene
