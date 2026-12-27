import AustrianLawLean.FLAG.Familienbeihilfe

/-!
# Jährliche Anpassung der Familienbeihilfe (§ 16 FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 16 (`NOR40263998`) in Kraft ab 19. Juli 2024. § 55 (`NOR40280955`) in Kraft ab 17. Oktober 2026.

* **Jedes Jahr am 1. Jänner** steigen Familienbeihilfe und Mehrkindzuschlag mit dem Anpassungsfaktor, der auch für Pensionen gilt. Auch die Einkommensgrenze für volljährige Kinder steigt mit.
* **2026, 2027 und 2028 entfällt die Anpassung.** Die Beträge bleiben gleich.
* **Gerundet wird** auf zehn Cent, die Einkommensgrenze auf ganze Euro.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in der Judikatur des VwGH (Norm `FamLAG 1967 §16`) und des VfGH (`FamilienlastenausgleichsG §16`): kein Treffer zu dieser Bestimmung.

## Befunde

* **Drei Jahre gleich viel Geld** (`flag_anpassung_ausgesetzt`): § 55 Abs 68 setzt § 16 für 2026 bis 2028 aus. Das gilt auch für die Einkommensgrenze von 17 212 Euro.
* **Die Erhöhung wird nicht nachgeholt** (`flag_anpassung_nicht_nachgeholt`): 2029 wird der Betrag vom 31. Dezember 2028 vervielfacht. Der ist so hoch wie der von 2026.

## Auslegung

* **Geltung:** Die Familienbeihilfe wird erstmals 2023 angepasst, die Einkommensgrenze erstmals 2025. Für frühere Jahre gibt das Modell `none`.
* **Kaufmännisch runden:** Ab der Hälfte wird aufgerundet.
* **Verweis auf die Fassung:** § 55 Abs 68 nennt § 16 „in der Fassung des Bundesgesetzes BGBl. I Nr. 11/2025“. Das Budgetbegleitgesetz 2027-2028 wollte eine andere Nummer einsetzen; laut Anmerkung im RIS war das nicht durchführbar. Das Modell versteht die Bestimmung so, dass die Anpassung in den drei Jahren entfällt.

## Nicht modelliert

* Wie hoch der Anpassungsfaktor eines Jahres ist (§ 108f ASVG).
* @nicht-modelliert 10008220/p16/abs2: Kundmachung der neuen Beträge bis 15. November

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 55 Abs 68 FLAG 1967: jährliche Anpassung, ausgesetzt 2026 bis 2028 | `flag_anpassung_ausgesetzt`, `flag_anpassung_rundung`, `flag_anpassung_nicht_nachgeholt`

namespace AustrianLawLean.FLAG.Anpassung

open Familienbeihilfe (ausgesetzt)

/-- Kaufmännisch runden: `zaehler / nenner` auf ein Vielfaches von `schritt`. -/
def kaufmaennisch (schritt zaehler nenner : Nat) : Nat := (2 * zaehler + schritt * nenner) / (2 * schritt * nenner) * schritt

/-- § 16 Abs 1: Der neue Monatsbetrag in Cent, auf eine Dezimalstelle (zehn Cent) gerundet. `faktorTausendstel`: 1027 heißt 1,027. `none` vor 2023.
    * @key 10008220/p16/abs1/satz1
    * @key 10008220/p16/abs1/satz2
    * @key 10008220/p16/abs1/satz3
    * @key 10008220/p55/abs68 -/
def neuerBetragCent (jahr betragVorjahrCent faktorTausendstel : Nat) : Option Nat :=
  if jahr < 2023 then none else some (if ausgesetzt jahr then betragVorjahrCent else kaufmaennisch 10 (betragVorjahrCent * faktorTausendstel) 1000)

/-- § 16 Abs 1a: Die neue Einkommensgrenze für volljährige Kinder und Vollwaisen in Euro, auf volle Euro gerundet. `none` vor 2025.
    * @key 10008220/p16/abs1a/satz1
    * @key 10008220/p16/abs1a/satz2
    * @key 10008220/p16/abs1a/satz3 -/
def neueGrenzeEuro (jahr grenzeVorjahrEuro faktorTausendstel : Nat) : Option Nat :=
  if jahr < 2025 then none else some (if ausgesetzt jahr then grenzeVorjahrEuro else kaufmaennisch 1 (grenzeVorjahrEuro * faktorTausendstel) 1000)

/-- Befund: Für 2026 bis 2028 bleibt jeder Betrag gleich, wie hoch der Faktor auch ist. -/
theorem flag_anpassung_ausgesetzt (jahr betrag faktor : Nat) (h : 2026 ≤ jahr) (h' : jahr ≤ 2028) :
    neuerBetragCent jahr betrag faktor = some betrag ∧ neueGrenzeEuro jahr betrag faktor = some betrag := by
  have h1 : ¬ jahr < 2023 := by omega
  have h2 : ¬ jahr < 2025 := by omega
  simp [neuerBetragCent, neueGrenzeEuro, ausgesetzt, h, h', h1, h2]

/-- 2025 und ab 2029 wird angepasst und gerundet. Genau die Hälfte wird aufgerundet. Der Faktor 1,020 ist nur ein Beispiel. -/
theorem flag_anpassung_rundung :
    neuerBetragCent 2029 20040 1020 = some 20440 ∧ neuerBetragCent 2029 10000 1005 = some 10050 ∧ neuerBetragCent 2029 1000 1005 = some 1010 ∧ neuerBetragCent 2029 1000 1004 = some 1000 ∧ neuerBetragCent 2025 1000 1005 = some 1010 ∧
    neueGrenzeEuro 2029 17212 1020 = some 17556 ∧ neueGrenzeEuro 2029 100 1005 = some 101 ∧ neueGrenzeEuro 2029 100 1004 = some 100 ∧ neueGrenzeEuro 2025 100 1005 = some 101 ∧
    neuerBetragCent 2023 1000 1005 = some 1010 ∧ neuerBetragCent 2022 1000 1005 = none ∧ neueGrenzeEuro 2024 100 1005 = none := by
  decide

/-- Befund: Wer 2025 denselben Betrag hatte, bekommt 2029 nur die Anpassung dieses einen Jahres. -/
theorem flag_anpassung_nicht_nachgeholt (betrag f26 f27 f28 f29 : Nat) :
    (((neuerBetragCent 2026 betrag f26).bind (neuerBetragCent 2027 · f27)).bind (neuerBetragCent 2028 · f28)).bind (neuerBetragCent 2029 · f29) = neuerBetragCent 2029 betrag f29 := by
  simp [neuerBetragCent, ausgesetzt]

end AustrianLawLean.FLAG.Anpassung
