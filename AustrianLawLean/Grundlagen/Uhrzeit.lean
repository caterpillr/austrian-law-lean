/-!
# Uhrzeiten und Zeiträume innerhalb eines Tages

Eine Uhrzeit ist die Zahl der Minuten seit Mitternacht. Ein Zeitraum „von a bis b“ schließt beide
Grenzen ein und läuft über Mitternacht, wenn b vor a liegt („von 5 Uhr bis 1 Uhr“).

Dass beide Grenzen dazugehören, ist eine Modellentscheidung: Ob „bis 23 Uhr“ den Zeitpunkt 23:00
noch umfasst, sagen die Gesetze meist nicht ausdrücklich.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Eine Uhrzeit: Minuten seit Mitternacht. -/
structure Uhrzeit where
  minute : Nat
  gueltig : minute < 24 * 60
  deriving DecidableEq

namespace Uhrzeit

/-- `um 23 30` ist 23:30 Uhr. -/
def um (h m : Nat) (hh : h < 24 := by decide) (hm : m < 60 := by decide) : Uhrzeit :=
  ⟨h * 60 + m, by omega⟩

/-- Liegt `t` im Zeitraum von `a` bis `b` (beide eingeschlossen, über Mitternacht, wenn `b < a`)? -/
def zwischen (a b t : Uhrzeit) : Bool :=
  if a.minute ≤ b.minute then a.minute ≤ t.minute && t.minute ≤ b.minute
  else a.minute ≤ t.minute || t.minute ≤ b.minute

instance : Repr Uhrzeit where
  reprPrec t _ := s!"{t.minute / 60}:{if t.minute % 60 < 10 then "0" else ""}{t.minute % 60}"

end Uhrzeit

end AustrianLawLean.Grundlagen
