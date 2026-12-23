import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vollendung eines Lebensjahres: zwei Lesarten für Regeln, die an Monat oder Jahr anknüpfen

Knüpft eine Regel an den **Monat** oder das **Jahr** an, in dem ein Lebensjahr vollendet wird, entscheidet für am Monatsersten oder am 1. Jänner Geborene, an welchem Tag
das geschieht. Die Fundstellen stehen mit Wortlaut in `Grundlagen/Lebensalter.lean` (Abschnitt Spannungen):

* **VwGH 95/08/0240** (19. 3. 1996): Das Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet (`Lesart.ablaufVortag`).
* **VwGH 84/03/0354** (13. 3. 1985): „Ein Lebensjahr wird am Geburtstag vollendet“ (`Lesart.geburtstag`).

Dieses Modul rechnet beide und gibt nur dort ein Ergebnis, wo sie gleich ausgehen; sonst `none` (bei Daten) bzw. `offen` (bei Ja-Nein-Fragen). Welche Lesart für das
jeweilige Gesetz gilt, entscheidet es nicht.

Nicht über dieses Modul rechnen `KtnFwG/Dienstpflicht.lean` und `OoeFwG/Dienstpflicht.lean`: Sie knüpfen an Kalenderjahre an (Geburtsjahr plus Lebensjahre) und nennen das dort als Lesart.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 902, 903 ABGB; VwGH 95/08/0240, 84/03/0354 | `eindeutig_eq_some`, `einig_ja_gdw`

namespace AustrianLawLean.Grundlagen.Vollendung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die zwei Lesarten, an welchem Tag das `n`-te Lebensjahr vollendet wird. -/
inductive Lesart where
  /-- Mit Ablauf des Tages vor dem Geburtstag (VwGH 95/08/0240). -/
  | ablaufVortag
  /-- Am Geburtstag (VwGH 84/03/0354). -/
  | geburtstag
  deriving DecidableEq, Repr

/-- Der Tag, an dessen Monat und Jahr eine Regel nach der Lesart anknüpft. -/
def tag (l : Lesart) (geburt : Datum) (n : Nat) : Datum :=
  match l with
  | .ablaufVortag => Datum.vortag (Datum.geburtstag geburt n)
  | .geburtstag => Datum.geburtstag geburt n

/-- Das Ergebnis, wenn beide Lesarten dasselbe liefern, sonst `none`. -/
def eindeutig {α : Type} [DecidableEq α] (f : Lesart → α) : Option α :=
  if f .ablaufVortag = f .geburtstag then some (f .ablaufVortag) else none

/-- Ja oder nein, wenn beide Lesarten übereinstimmen, sonst `offen`. -/
def einig (f : Lesart → Bool) : Wertung :=
  if f .ablaufVortag = f .geburtstag then Wertung.ofBool (f .ablaufVortag) else .offen

/-- `eindeutig` liefert einen Wert genau dann, wenn jede Lesart ihn liefert. -/
theorem eindeutig_eq_some {α : Type} [DecidableEq α] (f : Lesart → α) (a : α) : eindeutig f = some a ↔ ∀ l, f l = a := by
  unfold eindeutig
  constructor
  · intro h l
    split at h
    · rename_i he
      cases l
      · exact Option.some.inj h
      · exact he ▸ Option.some.inj h
    · cases h
  · intro h
    rw [h .ablaufVortag, h .geburtstag]
    simp

/-- `einig` sagt `ja` genau dann, wenn beide Lesarten ja sagen. -/
theorem einig_ja_gdw (f : Lesart → Bool) : einig f = .ja ↔ ∀ l, f l = true := by
  unfold einig
  constructor
  · intro h l
    cases ha : f .ablaufVortag <;> cases hg : f .geburtstag <;> simp [ha, hg, Wertung.ofBool] at h
    cases l
    · exact ha
    · exact hg
  · intro h
    rw [h .ablaufVortag, h .geburtstag]
    rfl

end AustrianLawLean.Grundlagen.Vollendung
