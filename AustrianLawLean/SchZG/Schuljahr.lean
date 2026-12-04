import AustrianLawLean.Grundlagen.Bundesland

/-!
# Schuljahr, Semesterferien und Hauptferien (§ 2 SchZG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (CC BY 4.0). Schulzeitgesetz 1985
(Gesetzesnummer 10009575) § 2 (`NOR40244978`).

Zitate:
* **§ 2 Abs 1 SchZG:** „Das Schuljahr beginnt in den Bundesländern Burgenland, Niederösterreich und Wien
  am ersten Montag, in den Bundesländern Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol und
  Vorarlberg am zweiten Montag im September und dauert bis zum Beginn des nächsten Schuljahres.“
* **§ 2 Abs 2 Z 1 lit b SchZG:** „die Semesterferien in der Dauer einer Woche, welche in den
  Bundesländern Niederösterreich und Wien am ersten Montag im Februar, in den Bundesländern Burgenland,
  Kärnten, Salzburg, Tirol und Vorarlberg am zweiten Montag im Februar und in den Bundesländern
  Oberösterreich und Steiermark am dritten Montag im Februar beginnen“
* **§ 2 Abs 2 Z 2 SchZG:** „Die Hauptferien beginnen in den Bundesländern Burgenland, Niederösterreich
  und Wien an dem Samstag, der frühestens auf den 28. Juni und spätestens auf den 4. Juli fällt, in den
  Bundesländern Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol und Vorarlberg an dem Samstag, der
  frühestens auf den 5. Juli und spätestens auf den 11. Juli fällt; sie enden mit dem Beginn des
  nächsten Schuljahres.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine.

## Befunde

* **Ost und West liegen nahtlos aneinander (`fenster_aneinander`):** Das Fenster für den Ferienbeginn im
  Osten (28. Juni bis 4. Juli) endet einen Tag vor dem im Westen (5. bis 11. Juli); jedes Land hat genau
  eine Samstagsgelegenheit, weil das Fenster sieben Tage hat.
* **Schulbeginn (`schulbeginn_fenster`):** Im Osten liegt der Schulbeginn zwischen dem 1. und 7.
  September, im Westen zwischen dem 8. und 14.

**Annahme:** Welcher Tag ein Montag ist, ist eine Eingabe (`ersterMontag`, 1 bis 7).

## Nicht modelliert

* Verordnungen nach Abs 2a und 2b (Verlegung der Semesterferien, Semesterende), die weiteren
  schulfreien Tage (Abs 4 und 5), die Schuljahre der Berufsschulen und Sonderregeln (§§ 5 ff).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchZG.Schuljahr

open AustrianLawLean.Grundlagen

/-- Gehört das Land zur Ostregion (Burgenland, Niederösterreich, Wien) des Gesetzes? -/
def ostregion : Bundesland → Bool
  | .burgenland | .niederoesterreich | .wien => true
  | _ => false

/-- § 2 Abs 1: Tag im September, an dem das Schuljahr beginnt; `ersterMontag` ist der Tag des ersten
    Montags im September (1 bis 7). Im Osten der erste, sonst der zweite Montag. -/
def schulbeginnTag (bl : Bundesland) (ersterMontag : Nat) : Nat :=
  if ostregion bl then ersterMontag else ersterMontag + 7

/-- Befund: Der Schulbeginn liegt im Osten zwischen dem 1. und 7., im Westen zwischen dem 8. und
    14. September. -/
theorem schulbeginn_fenster (bl : Bundesland) (m : Nat) (h1 : 1 ≤ m) (h2 : m ≤ 7) :
    (ostregion bl = true → 1 ≤ schulbeginnTag bl m ∧ schulbeginnTag bl m ≤ 7) ∧
    (ostregion bl = false → 8 ≤ schulbeginnTag bl m ∧ schulbeginnTag bl m ≤ 14) := by
  unfold schulbeginnTag
  constructor <;> intro h <;> simp [h] <;> omega

/-- § 2 Abs 2 Z 1 lit b: Der wievielte Montag im Februar den Semesterferien vorausgeht. -/
def semesterferienMontag : Bundesland → Nat
  | .niederoesterreich | .wien => 1
  | .burgenland | .kaernten | .salzburg | .tirol | .vorarlberg => 2
  | .oberoesterreich | .steiermark => 3

/-- § 2 Abs 2 Z 2: Das Fenster für den Beginn der Hauptferien (Monat, Tag), früheste und späteste Lage
    des Samstags. -/
def hauptferienFenster (bl : Bundesland) : (Nat × Nat) × (Nat × Nat) :=
  if ostregion bl then ((6, 28), (7, 4)) else ((7, 5), (7, 11))

/-- Kann der Samstag `(monat, tag)` der Beginn der Hauptferien sein? -/
def hauptferienBeginnMoeglich (bl : Bundesland) (monat tag : Nat) (istSamstag : Bool) : Bool :=
  let f := hauptferienFenster bl
  istSamstag &&
    (decide (f.1.1 < monat) || (monat == f.1.1 && decide (f.1.2 ≤ tag))) &&
    (decide (monat < f.2.1) || (monat == f.2.1 && decide (tag ≤ f.2.2)))

/-- Befund: Das Ostfenster (bis 4. Juli) schließt unmittelbar vor dem Westfenster (ab 5. Juli) an. -/
theorem fenster_aneinander :
    (hauptferienFenster .wien).2 = (7, 4) ∧ (hauptferienFenster .tirol).1 = (7, 5) := by
  decide

/-- Beispiele: Ein Samstag am 4. Juli ist im Osten, nicht im Westen möglich; am 5. Juli umgekehrt; ein
    Montag nie; der 27. Juni weder noch. -/
theorem ferienbeginn_beispiele :
    hauptferienBeginnMoeglich .wien 7 4 true = true ∧
    hauptferienBeginnMoeglich .tirol 7 4 true = false ∧
    hauptferienBeginnMoeglich .tirol 7 5 true = true ∧
    hauptferienBeginnMoeglich .wien 7 5 true = false ∧
    hauptferienBeginnMoeglich .wien 7 2 false = false ∧
    hauptferienBeginnMoeglich .wien 6 27 true = false ∧
    hauptferienBeginnMoeglich .wien 6 28 true = true ∧
    semesterferienMontag .wien = 1 ∧ semesterferienMontag .tirol = 2 ∧
    semesterferienMontag .steiermark = 3 ∧
    schulbeginnTag .wien 7 = 7 ∧ schulbeginnTag .tirol 7 = 14 := by
  decide

end AustrianLawLean.SchZG.Schuljahr
