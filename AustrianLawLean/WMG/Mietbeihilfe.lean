import AustrianLawLean.WMG.Mindeststandards

/-!
# Wiener Mindestsicherung: Mietbeihilfe (§ 9 WMG, WMG-VO 2026)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Wiener Mindestsicherungsgesetz (WMG,
Gesetzesnummer 20000246) § 9 (`LWI40017912`); WMG-VO 2026 (Gesetzesnummer 20000740) Art. 1 § 2
(`LWI40017915`).

Zitate:
* **§ 9 Abs 1 WMG:** „Ein über den Grundbetrag zur Deckung des Wohnbedarfs nach § 8 Abs. 1 hinausgehender
  Bedarf wird an die anspruchsberechtigten Personen als Bedarfsgemeinschaft in Form einer monatlichen
  Geldleistung (Mietbeihilfe) zuerkannt, wenn dieser nachweislich weder durch eigene Mittel noch durch
  Leistungen Dritter gedeckt werden kann.“
* **§ 9 Abs 3 WMG:** „Die Bruttomiete sowie das tatsächliche Miet- beziehungsweise Untermietverhältnis sind
  durch unbedenkliche Urkunden nachzuweisen. Die Höhe der zu gewährenden Mietbeihilfe ist wie folgt zu
  ermitteln: 1. Den Ausgangswert bildet die nach Abzug sonstiger Leistungen tatsächlich verbleibende
  Restmiete. 2. Die Restmiete nach Z 1 ist durch die Anzahl aller im Haushalt lebenden Personen zu teilen und
  anschließend mit der Anzahl der Personen in der Bedarfsgemeinschaft zu multiplizieren. Ist die für die
  Bedarfsgemeinschaft ermittelte Restmiete höher als die Mietbeihilfenobergrenze nach Abs. 4, ist die
  Mietbeihilfenobergrenze für die Berechnung heranzuziehen. Ist die für die Bedarfsgemeinschaft ermittelte
  Restmiete niedriger als die Mietbeihilfenobergrenze nach Abs. 4 oder entspricht der Mietbeihilfenobergrenze
  nach Abs. 4, ist die für die Bedarfsgemeinschaft ermittelte Restmiete für die Berechnung heranzuziehen. 3.
  Von dem nach Z 2 ermittelten Betrag ist der gesamte für die Bedarfsgemeinschaft heranzuziehende Grundbetrag
  zur Deckung des Wohnbedarfs nach § 8 Abs. 1 und 3 abzuziehen. Der Differenzbetrag ist der
  Bedarfsgemeinschaft als Mietbeihilfe zuzuerkennen.“
* **WMG-VO 2026 Art. 1 § 2 Abs 1** (Auszug): „Die Mietbeihilfenobergrenzen betragen: 1. für volljährige
  Personen in einer Bedarfsgemeinschaft gemäß § 7 Abs. 2 Z 1 WMG: EUR 667,78; 2. für volljährige Personen
  (Alleinerzieherinnen und Alleinerzieher), die ausschließlich mit minderjährigen Kindern gemäß § 7 Abs. 2 Z 3
  WMG oder volljährigen Kindern gemäß § 7 Abs. 2 Z 4 WMG eine Bedarfsgemeinschaft bilden: a) eine volljährige
  Person und ein Kind: EUR 776,06; b) eine volljährige Person und zwei Kinder: EUR 875,68; […] 3. für
  Bedarfsgemeinschaften, die aus zwei volljährigen Personen gemäß § 7 Abs. 2 Z 2 WMG bestehen: EUR 899,31; 4.
  für Bedarfsgemeinschaften, die aus zwei volljährigen Personen gemäß § 7 Abs. 2 Z 2 WMG sowie minderjährigen
  Kindern gemäß § 7 Abs. 2 Z 3 WMG oder volljährigen Kindern gemäß § 7 Abs. 2 Z 4 WMG bestehen: a) zwei
  volljährige Personen und ein Kind: EUR 986,01; b) zwei volljährige Personen und zwei Kinder: EUR 1.072,71;
  […]“
* **WMG-VO 2026 Art. 1 § 2 Abs 4:** „Die Mietbeihilfenobergrenzen gemäß Abs. 1 und die erhöhten
  Mietbeihilfenobergrenzen gemäß Abs. 3 beinhalten den jeweiligen Grundbetrag zur Deckung des Wohnbedarfs.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die weiteren Stufen der Tabelle
(bis zehn Kinder) und die erhöhten Obergrenzen nach § 9 Abs 5 WMG mit Art. 1 § 2 Abs 3 der Verordnung stehen
im Modell als Zahlen; der Wortlaut ist nicht wiederholt.

## Rechtsprechung

Keine eigene Abfrage; die Lvwg-Abfrage zu § 8 (siehe `Mindeststandards.lean`) ergab nichts zu § 9.

## Befunde

* **Deckel und Grundbetrag (`mietbeihilfe_le_obergrenze_minus_grundbetrag`):** Die Mietbeihilfe ist nie
  höher als die Mietbeihilfenobergrenze abzüglich der Grundbeträge, gleich wie hoch die Miete ist.
* **Obergrenze enthält den Grundbetrag (`restmiete_unter_grundbetrag_keine_beihilfe`):** Liegt die
  Restmiete der Bedarfsgemeinschaft nicht über den Grundbeträgen, gibt es keine Mietbeihilfe.
* **Mehr Miete, nie weniger Beihilfe (`mietbeihilfe_mono`):** Bei gleicher Haushaltsgröße steigt die
  Beihilfe mit der Restmiete, bis die Obergrenze erreicht ist.
* **Alleinerziehende mit Härtefall (`erhoeht_nie_niedriger`):** Die erhöhten Obergrenzen liegen für
  Alleinerziehende mit einem bis acht Kindern nie unter den normalen.

**Annahmen:** (1) Das Modell rechnet `restmiete * personenBG / personenHaushalt` abgerundet; das Gesetz
teilt zuerst und multipliziert dann, ohne die Rundung zu regeln. Das Ergebnis kann daher um einen Cent
abweichen. (2) Die Grundbeträge der Bedarfsgemeinschaft, die Restmiete und die Zahl der Personen sind
Parameter; die Voraussetzung, dass die Bedarfsgemeinschaft Mindestsicherung nach § 8 Abs 1 erhält
(§ 9 Abs 2), ist ein Bool.

## Nicht modelliert

* Obergrenzen für andere Zusammensetzungen als im Modell (Bedarfsgemeinschaften mit mehr als zwei
  Volljährigen, § 7 Abs 2 Z 1 mit Wohngemeinschaft im Einzelnen), erhöhte Obergrenzen für Paare (die
  Verordnung nennt sie nur für Alleinerziehende), Härtefallprüfung (§ 9 Abs 5), Nachweis der Miete,
  Abzug sonstiger Leistungen (Wohnbeihilfe, Wohnbeihilfe nach Landesrecht) von der Miete im Einzelnen.
* Ob die Bedarfsgemeinschaft eine Leistung nach § 8 Abs 1 erhält (`erhaeltLeistung`, § 9 Abs 2), ist hier ein Parameter;
  das Zusammenspiel mit Mindeststandard, Einkommen und Fünf-Euro-Schwelle steht in `WMG.Gesamtleistung.ergebnis`, im Fenster
  unter fünf Euro bleibt es dort offen (`WMG.Gesamtleistung.offen_gdw`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WMG.Mietbeihilfe

/-- WMG-VO 2026 Art. 1 § 2 Abs 1 Z 2 lit a bis j: Obergrenze für Alleinerziehende mit `k` Kindern in Cent
    (`k = 1` bis `9`; ab zehn Kindern der Wert für zehn). -/
def alleinerziehendeObergrenze (k : Nat) : Nat :=
  match k with
  | 1 => 77606 | 2 => 87568 | 3 => 97530 | 4 => 107492 | 5 => 117454
  | 6 => 127416 | 7 => 137378 | 8 => 147341 | 9 => 156215 | _ => 164885

/-- WMG-VO 2026 Art. 1 § 2 Abs 1 Z 4 lit a bis j: Obergrenze für zwei Volljährige in Bedarfsgemeinschaft
    nach § 7 Abs 2 Z 2 mit `k ≥ 1` Kindern in Cent (ab zehn Kindern der Wert für zehn). -/
def paarObergrenzeMitKindern (k : Nat) : Nat :=
  match k with
  | 1 => 98601 | 2 => 107271 | 3 => 115941 | 4 => 124611 | 5 => 133281
  | 6 => 141951 | 7 => 150621 | 8 => 159291 | 9 => 167961 | _ => 176631

/-- WMG-VO 2026 Art. 1 § 2 Abs 3: erhöhte Obergrenze für Alleinerziehende mit `k` Kindern (`k = 1` bis
    `8`), sonst `none`. -/
def alleinerziehendeObergrenzeErhoeht (k : Nat) : Option Nat :=
  match k with
  | 1 => some 86855 | 2 => some 95525 | 3 => some 104195 | 4 => some 112865
  | 5 => some 121535 | 6 => some 130205 | 7 => some 138875 | 8 => some 147545
  | _ => none

/-- Zusammensetzung der Bedarfsgemeinschaft für die Obergrenze. -/
inductive Gemeinschaft where
  /-- Eine volljährige Person allein (Art. 1 § 2 Abs 1 Z 1). -/
  | alleinstehend
  /-- Alleinerziehende mit `k ≥ 1` Kindern (Z 2). -/
  | alleinerziehend (kinder : Nat)
  /-- Zwei Volljährige nach § 7 Abs 2 Z 2 ohne Kinder (Z 3). -/
  | paar
  /-- Zwei Volljährige nach § 7 Abs 2 Z 2 mit `k ≥ 1` Kindern (Z 4). -/
  | paarMitKindern (kinder : Nat)
  deriving DecidableEq, Repr

/-- WMG-VO 2026 Art. 1 § 2 Abs 1: Mietbeihilfenobergrenze in Cent. -/
def obergrenze : Gemeinschaft → Nat
  | .alleinstehend => 66778
  | .alleinerziehend k => alleinerziehendeObergrenze k
  | .paar => 89931
  | .paarMitKindern k => paarObergrenzeMitKindern k

/-- § 9 Abs 3 Z 2 WMG: auf die Bedarfsgemeinschaft entfallender Teil der Restmiete,
    `restmiete * personenBG / personenHaushalt` (abgerundet). -/
def anteilBG (restmiete personenBG personenHaushalt : Nat) : Nat :=
  if personenHaushalt = 0 then 0 else restmiete * personenBG / personenHaushalt

/-- § 9 Abs 1 bis 4 WMG: Mietbeihilfe in Cent je Monat. `erhaeltLeistung`: Die Bedarfsgemeinschaft erhält
    Leistungen nach § 8 Abs 1 (§ 9 Abs 2); `grundbetraege`: Summe der Grundbeträge der
    Bedarfsgemeinschaft; `obergrenze`: nach der Verordnung. -/
def mietbeihilfe (erhaeltLeistung : Bool) (restmiete personenBG personenHaushalt grundbetraege obergrenze :
    Nat) : Nat :=
  if erhaeltLeistung then min (anteilBG restmiete personenBG personenHaushalt) obergrenze - grundbetraege
  else 0

/-- Beispiele: Alleinerziehende mit einem Kind (Restmiete 800 Euro, beide in der Bedarfsgemeinschaft,
    Grundbeträge 307,47 und 83,02 Euro): Die Obergrenze 776,06 Euro greift, die Beihilfe beträgt
    385,57 Euro; bei Restmiete 500 Euro sind es 109,51 Euro; bei 380 Euro (unter den Grundbeträgen)
    nichts; ohne Leistung nach § 8 ebenfalls nichts; mit einem Mitbewohner im Haushalt (drei Personen) entfallen nur
    zwei Drittel der Restmiete auf die Bedarfsgemeinschaft, die Beihilfe sinkt auf 142,84 Euro. -/
example :
    mietbeihilfe true 80000 2 2 39049 (obergrenze (.alleinerziehend 1)) = 38557 ∧
    mietbeihilfe true 50000 2 2 39049 (obergrenze (.alleinerziehend 1)) = 10951 ∧
    mietbeihilfe true 38000 2 2 39049 (obergrenze (.alleinerziehend 1)) = 0 ∧
    mietbeihilfe false 80000 2 2 39049 (obergrenze (.alleinerziehend 1)) = 0 ∧
    mietbeihilfe true 80000 2 3 39049 (obergrenze (.alleinerziehend 1)) = 14284 := by
  decide

/-- Beispiel zu `obergrenze` (Review PR #883, geschlossene Lücken; die Beträge der WMG-VO 2026 Art. 1 § 2 Abs 1 und 3 sind
    gegen den RIS-Text gelesen): Alleinstehende 667,78 Euro, Paar 899,31 Euro; Alleinerziehende mit einem bis zehn Kindern
    (776,06 bis 1 648,85 Euro, ab zehn Kindern dieselbe), Paare mit einem bis zehn Kindern (986,01 bis 1 766,31 Euro); die
    erhöhten Obergrenzen für Alleinerziehende mit einem bis acht Kindern (868,55 bis 1 475,45 Euro), für neun Kinder gibt es keine. -/
example :
    obergrenze .alleinstehend = 66778 ∧ obergrenze .paar = 89931 ∧
    (List.range 10).map (fun i => obergrenze (.alleinerziehend (i + 1))) =
      [77606, 87568, 97530, 107492, 117454, 127416, 137378, 147341, 156215, 164885] ∧
    obergrenze (.alleinerziehend 11) = 164885 ∧
    (List.range 10).map (fun i => obergrenze (.paarMitKindern (i + 1))) =
      [98601, 107271, 115941, 124611, 133281, 141951, 150621, 159291, 167961, 176631] ∧
    obergrenze (.paarMitKindern 11) = 176631 ∧
    (List.range 8).map (fun i => alleinerziehendeObergrenzeErhoeht (i + 1)) =
      [some 86855, some 95525, some 104195, some 112865, some 121535, some 130205, some 138875, some 147545] ∧
    alleinerziehendeObergrenzeErhoeht 9 = none := by
  decide

/-- Befund: Die Mietbeihilfe ist nie höher als die Obergrenze abzüglich der Grundbeträge. -/
theorem mietbeihilfe_le_obergrenze_minus_grundbetrag (e : Bool) (r bg hh g o : Nat) :
    mietbeihilfe e r bg hh g o ≤ o - g := by
  unfold mietbeihilfe; split <;> omega

/-- Befund: Liegt der Anteil der Restmiete nicht über den Grundbeträgen, gibt es keine Mietbeihilfe. -/
theorem restmiete_unter_grundbetrag_keine_beihilfe (e : Bool) (r bg hh g o : Nat)
    (h : anteilBG r bg hh ≤ g) : mietbeihilfe e r bg hh g o = 0 := by
  unfold mietbeihilfe; split <;> omega

/-- Befund: Bei gleicher Haushaltsgröße steigt die Mietbeihilfe nie weniger, wenn die Restmiete steigt. -/
theorem mietbeihilfe_mono (e : Bool) (r r' bg hh g o : Nat) (h : r ≤ r') :
    mietbeihilfe e r bg hh g o ≤ mietbeihilfe e r' bg hh g o := by
  unfold mietbeihilfe anteilBG
  split
  · split
    · omega
    · have : r * bg / hh ≤ r' * bg / hh := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
      omega
  · omega

/-- Befund: Die erhöhten Obergrenzen liegen für Alleinerziehende mit einem bis acht Kindern nie unter den
    normalen. -/
theorem erhoeht_nie_niedriger :
    ∀ k ∈ [1, 2, 3, 4, 5, 6, 7, 8],
      ∃ x, alleinerziehendeObergrenzeErhoeht k = some x ∧ alleinerziehendeObergrenze k ≤ x := by
  decide

end AustrianLawLean.WMG.Mietbeihilfe
