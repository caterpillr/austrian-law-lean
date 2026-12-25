/-!
# Feuerwerk: ab welchem Alter (§ 15 PyroTG 2010)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Pyrotechnikgesetz 2010 (Gesetzesnummer `20006629`): § 15 (`NOR40113770`), § 17 (`NOR40113772`), § 28 (`NOR40167835`), § 38 (`NOR40167843`).

* **§ 15:** „Pyrotechnische Gegenstände und Sätze dürfen nur von Personen besessen und verwendet werden, die das folgende Lebensjahr
  vollendet haben: 1. Kategorie F1: 12 Jahre; 2. Kategorien F2 und S1: 16 Jahre; 3. Kategorien F3, F4, T1, T2, P1, P2 und S2: 18 Jahre.“

* **§ 38 Abs 1 (Auszug):** „Die Verwendung pyrotechnischer Gegenstände der Kategorie F2 im Ortsgebiet ist verboten, es sei denn, sie
  erfolgt im Rahmen einer gemäß § 28 Abs. 4 oder § 32 Abs. 4 zulässigen Mitverwendung. Der Bürgermeister kann mit Verordnung bestimmte
  Teile des Ortsgebietes von diesem Verbot ausnehmen“

## Befunde

* **Alter allein erlaubt das Zünden im Ort nicht (`f2_im_ortsgebiet`):** Raketen und andere F2-Gegenstände sind im Ortsgebiet
  verboten, außer bei zulässiger Mitverwendung oder wo der Bürgermeister ausgenommen hat.

## Nicht modelliert

Für F3 und F4 die Sachkunde oder Fachkenntnis (§ 17) und die behördliche Bewilligung (§ 28), die weiteren Verbote des § 38 und die
Grenzen der Ausnahmeverordnung, die Kategorien T, P und S.

* @nicht-modelliert 20006629/p17: Sachkunde und Fachkenntnis (Nachweise und Ausbildung)
* @nicht-modelliert 20006629/p28: Bewilligungen
* @nicht-modelliert 20006629/p38/abs2: weitere Verwendungsverbote
* @nicht-modelliert 20006629/p38/abs3: weitere Verwendungsverbote
* @nicht-modelliert 20006629/p38/abs4: weitere Verwendungsverbote
* @nicht-modelliert 20006629/p38/abs5: weitere Verwendungsverbote

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 38 PyroTG, Alter beim Feuerwerk | `alterGenuegt_gdw`, `f2_im_ortsgebiet`

namespace AustrianLawLean.PyroTG.Altersgrenzen

/-- Die vier Feuerwerkskategorien. -/
inductive Kategorie
  | f1
  | f2
  | f3
  | f4
  deriving DecidableEq, Repr

/-- § 15: Das Mindestalter je Kategorie. -/
def mindestalter : Kategorie → Nat
  | .f1 => 12
  | .f2 => 16
  | .f3 => 18
  | .f4 => 18

/-- § 15: Ist Besitz und Verwendung dem Alter nach zulässig? Die übrigen Voraussetzungen sind nicht geprüft.
@key 20006629/p15 -/
def alterGenuegt (k : Kategorie) (alter : Nat) : Bool := decide (mindestalter k ≤ alter)

/-- Die Grenze je Kategorie ist genau. -/
theorem alterGenuegt_gdw (k : Kategorie) (n : Nat) : alterGenuegt k n = true ↔ mindestalter k ≤ n := by
  simp [alterGenuegt]

/-- § 38 Abs 1: Ist das Zünden im Ortsgebiet verboten? Nur die Kategorie F2 ist hier erfasst; `mitverwendung` ist die zulässige
Mitverwendung nach § 28 Abs 4 oder § 32 Abs 4, `ausgenommen` die Ausnahme durch Verordnung des Bürgermeisters.
@key 20006629/p38/abs1 -/
def verwendungImOrtsgebietVerboten (k : Kategorie) (mitverwendung ausgenommen : Bool) : Bool :=
  k == .f2 && !mitverwendung && !ausgenommen

/-- F2 im Ortsgebiet ist genau dann verboten, wenn weder Mitverwendung noch Ausnahme vorliegt. -/
theorem f2_im_ortsgebiet (m a : Bool) : verwendungImOrtsgebietVerboten .f2 m a = true ↔ m = false ∧ a = false := by
  cases m <;> cases a <;> decide

end AustrianLawLean.PyroTG.Altersgrenzen
