import AustrianLawLean.WMG.Mindeststandards

/-!
# Wiener Mindestsicherung: Mietbeihilfe (§ 9 WMG, WMG-VO 2026 und 2027)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, für die WMG-VO 2027 am 1. Jänner 2027, CC BY 4.0. Wiener Mindestsicherungsgesetz (WMG,
Gesetzesnummer 20000246) § 9 (`LWI40017912`); WMG-VO 2026 (Gesetzesnummer 20000740) Art. 1 § 2
(`LWI40017915`); WMG-VO 2027 (LGBl. für Wien Nr. 54/2026, Gesetzesnummer 20000764) Art. 1 § 2 (`LWI40018501`).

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

* **WMG-VO 2027 Art. 1 § 2 Abs 1 Z 1:** „für volljährige Personen in einer Bedarfsgemeinschaft gemäß § 7 Abs. 2
  Z 1 WMG: EUR 678,09;“
* **WMG-VO 2027 Art. 1 § 2 Abs 3** (Auszug): „Die erhöhten Mietbeihilfenobergrenzen betragen: […] a) eine
  volljährige Person und ein Kind: EUR 882,51; […] f) eine volljährige Person und sechs Kinder: EUR 1.320,51.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die weiteren Stufen der Tabellen
(bis zehn Kinder) und die erhöhten Obergrenzen nach § 9 Abs 5 WMG mit Art. 1 § 2 Abs 3 der Verordnungen stehen
im Modell als Zahlen; der Wortlaut ist nicht wiederholt. Die WMG-VO 2027 nennt erhöhte Obergrenzen nur für ein
bis sechs Kinder, die WMG-VO 2026 für ein bis acht. Die Funktionen mit Tag (`obergrenzeAm`,
`erhoehteObergrenzeAm`, `mietbeihilfeAm`) geben für andere Jahre `none`.

## Rechtsprechung

Keine eigene Abfrage; die Lvwg-Abfrage zu § 8 (siehe `Mindeststandards.lean`) ergab nichts zu § 9.

## Befunde

* **Deckel und Grundbetrag (`mietbeihilfe_le_obergrenze_minus_grundbetrag`):** Die Mietbeihilfe ist nie
  höher als die Mietbeihilfenobergrenze abzüglich der Grundbeträge, gleich wie hoch die Miete ist.
* **Obergrenze enthält den Grundbetrag (`restmiete_unter_grundbetrag_keine_beihilfe`):** Liegt die
  Restmiete der Bedarfsgemeinschaft nicht über den Grundbeträgen, gibt es keine Mietbeihilfe.
* **Mehr Miete, nie weniger Beihilfe (`mietbeihilfe_mono`):** Bei gleicher Haushaltsgröße steigt die
  Beihilfe mit der Restmiete, bis die Obergrenze erreicht ist.
* **Alleinerziehende mit Härtefall (`erhoeht_nie_niedriger`, `erhoeht2027_nie_niedriger`):** Die erhöhten
  Obergrenzen liegen nie unter den normalen, 2026 für ein bis acht, 2027 für ein bis sechs Kinder.
* **2027 (`mietbeihilfe_jahreswechsel_2027`):** Mit der WMG-VO 2027 sind alle Obergrenzen höher als 2026.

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

-- Modultabelle: § 9 WMG, WMG-VO 2026 und 2027 (Mietbeihilfe, Obergrenzen) | `mietbeihilfe_le_obergrenze_minus_grundbetrag`, `mietbeihilfe_mono`, `erhoeht_nie_niedriger`, `mietbeihilfe_jahreswechsel_2027`

namespace AustrianLawLean.WMG.Mietbeihilfe

open AustrianLawLean.Grundlagen (Datum)
open Mindeststandards (Konstellation grundbetragSummeAm)

/-- WMG-VO 2026 Art. 1 § 2 Abs 1 Z 2 lit a bis j: Obergrenze für Alleinerziehende mit `k` Kindern in Cent
    (`k = 1` bis `9`; ab zehn Kindern der Wert für zehn). -/
def alleinerziehendeObergrenze2026 (k : Nat) : Nat :=
  match k with
  | 1 => 77606 | 2 => 87568 | 3 => 97530 | 4 => 107492 | 5 => 117454
  | 6 => 127416 | 7 => 137378 | 8 => 147341 | 9 => 156215 | _ => 164885

/-- WMG-VO 2026 Art. 1 § 2 Abs 1 Z 4 lit a bis j: Obergrenze für zwei Volljährige in Bedarfsgemeinschaft
    nach § 7 Abs 2 Z 2 mit `k ≥ 1` Kindern in Cent (ab zehn Kindern der Wert für zehn). -/
def paarObergrenzeMitKindern2026 (k : Nat) : Nat :=
  match k with
  | 1 => 98601 | 2 => 107271 | 3 => 115941 | 4 => 124611 | 5 => 133281
  | 6 => 141951 | 7 => 150621 | 8 => 159291 | 9 => 167961 | _ => 176631

/-- WMG-VO 2026 Art. 1 § 2 Abs 3: erhöhte Obergrenze für Alleinerziehende mit `k` Kindern (`k = 1` bis
    `8`), sonst `none`. -/
def alleinerziehendeObergrenzeErhoeht2026 (k : Nat) : Option Nat :=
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
def obergrenze2026 : Gemeinschaft → Nat
  | .alleinstehend => 66778
  | .alleinerziehend k => alleinerziehendeObergrenze2026 k
  | .paar => 89931
  | .paarMitKindern k => paarObergrenzeMitKindern2026 k

/-- WMG-VO 2027 Art. 1 § 2 Abs 1 Z 2 lit a bis j: Obergrenze für Alleinerziehende mit `k` Kindern in Cent
    (`k = 1` bis `9`; ab zehn Kindern der Wert für zehn). -/
def alleinerziehendeObergrenze2027 (k : Nat) : Nat :=
  match k with
  | 1 => 80167 | 2 => 90458 | 3 => 100749 | 4 => 111040 | 5 => 121331
  | 6 => 131622 | 7 => 140811 | 8 => 149571 | 9 => 158331 | _ => 167091

/-- WMG-VO 2027 Art. 1 § 2 Abs 1 Z 4 lit a bis j: Obergrenze für zwei Volljährige nach § 7 Abs 2 Z 2 mit
    `k ≥ 1` Kindern in Cent (ab zehn Kindern der Wert für zehn). -/
def paarObergrenzeMitKindern2027 (k : Nat) : Nat :=
  match k with
  | 1 => 100190 | 2 => 108950 | 3 => 117710 | 4 => 126470 | 5 => 135230
  | 6 => 143990 | 7 => 152750 | 8 => 161510 | 9 => 170270 | _ => 179030

/-- WMG-VO 2027 Art. 1 § 2 Abs 3: erhöhte Obergrenze für Alleinerziehende mit `k` Kindern (`k = 1` bis `6`),
    sonst `none` (die Verordnung nennt keine). -/
def alleinerziehendeObergrenzeErhoeht2027 (k : Nat) : Option Nat :=
  match k with
  | 1 => some 88251 | 2 => some 97011 | 3 => some 105771 | 4 => some 114531
  | 5 => some 123291 | 6 => some 132051
  | _ => none

/-- WMG-VO 2027 Art. 1 § 2 Abs 1: Mietbeihilfenobergrenze in Cent. -/
def obergrenze2027 : Gemeinschaft → Nat
  | .alleinstehend => 67809
  | .alleinerziehend k => alleinerziehendeObergrenze2027 k
  | .paar => 91430
  | .paarMitKindern k => paarObergrenzeMitKindern2027 k

/-- Zahl der Personen der Bedarfsgemeinschaft; `none` für Gemeinschaften „mit Kindern“ ohne Kind. -/
def Gemeinschaft.koepfe : Gemeinschaft → Option Nat
  | .alleinstehend => some 1
  | .alleinerziehend k => if k = 0 then none else some (k + 1)
  | .paar => some 2
  | .paarMitKindern k => if k = 0 then none else some (k + 2)

/-- Mietbeihilfenobergrenze in Cent am Tag `am`: 2026 nach der WMG-VO 2026, 2027 nach der WMG-VO 2027; sonst
    `none`, ebenso für eine Gemeinschaft „mit Kindern“ ohne Kind. -/
def obergrenzeAm (am : Datum) (g : Gemeinschaft) : Option Nat :=
  if g.koepfe = none then none
  else if am.jahr = 2026 then some (obergrenze2026 g)
  else if am.jahr = 2027 then some (obergrenze2027 g)
  else none

/-- Erhöhte Obergrenze (§ 2 Abs 3 der Verordnung) für Alleinerziehende mit `k` Kindern am Tag `am`: außen `none`,
    wenn das Jahr nicht erfasst ist oder `k = 0`; innen `none`, wenn die Verordnung des Jahres für `k` Kinder keine
    nennt. -/
def erhoehteObergrenzeAm (am : Datum) (k : Nat) : Option (Option Nat) :=
  if k = 0 then none
  else if am.jahr = 2026 then some (alleinerziehendeObergrenzeErhoeht2026 k)
  else if am.jahr = 2027 then some (alleinerziehendeObergrenzeErhoeht2027 k)
  else none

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

/-- § 9 Abs 1 bis 4 WMG mit den Beträgen des Tages `am`: Mietbeihilfe in Cent je Monat für die Gemeinschaft `g`,
    deren Personen in `mitglieder` stehen. Obergrenze und Grundbeträge folgen aus dem Tag. `none`, wenn das Jahr nicht
    erfasst ist, die Liste nicht zu `g` passt oder mehr Personen zur Bedarfsgemeinschaft als zum Haushalt gehören. -/
def mietbeihilfeAm (am : Datum) (erhaeltLeistung : Bool) (restmiete personenHaushalt : Nat) (g : Gemeinschaft)
    (mitglieder : List Konstellation) : Option Nat :=
  if g.koepfe ≠ some mitglieder.length ∨ personenHaushalt < mitglieder.length then none
  else match obergrenzeAm am g, grundbetragSummeAm am mitglieder with
    | some o, some gb =>
        some (mietbeihilfe erhaeltLeistung restmiete mitglieder.length personenHaushalt gb o)
    | _, _ => none

/-- Beispiele: Alleinerziehende mit einem Kind (Restmiete 800 Euro, beide in der Bedarfsgemeinschaft,
    Grundbeträge 307,47 und 83,02 Euro): Die Obergrenze 776,06 Euro greift, die Beihilfe beträgt
    385,57 Euro; bei Restmiete 500 Euro sind es 109,51 Euro; bei 380 Euro (unter den Grundbeträgen)
    nichts; ohne Leistung nach § 8 ebenfalls nichts; mit einem Mitbewohner im Haushalt (drei Personen) entfallen nur
    zwei Drittel der Restmiete auf die Bedarfsgemeinschaft, die Beihilfe sinkt auf 142,84 Euro. -/
example :
    mietbeihilfe true 80000 2 2 39049 (obergrenze2026 (.alleinerziehend 1)) = 38557 ∧
    mietbeihilfe true 50000 2 2 39049 (obergrenze2026 (.alleinerziehend 1)) = 10951 ∧
    mietbeihilfe true 38000 2 2 39049 (obergrenze2026 (.alleinerziehend 1)) = 0 ∧
    mietbeihilfe false 80000 2 2 39049 (obergrenze2026 (.alleinerziehend 1)) = 0 ∧
    mietbeihilfe true 80000 2 3 39049 (obergrenze2026 (.alleinerziehend 1)) = 14284 := by
  decide

/-- Beispiel zu `obergrenze2026` (Review PR #883, geschlossene Lücken; die Beträge der WMG-VO 2026 Art. 1 § 2 Abs 1 und 3 sind
    gegen den RIS-Text gelesen): Alleinstehende 667,78 Euro, Paar 899,31 Euro; Alleinerziehende mit einem bis zehn Kindern
    (776,06 bis 1 648,85 Euro, ab zehn Kindern dieselbe), Paare mit einem bis zehn Kindern (986,01 bis 1 766,31 Euro); die
    erhöhten Obergrenzen für Alleinerziehende mit einem bis acht Kindern (868,55 bis 1 475,45 Euro), für neun Kinder gibt es keine. -/
example :
    obergrenze2026 .alleinstehend = 66778 ∧ obergrenze2026 .paar = 89931 ∧
    (List.range 10).map (fun i => obergrenze2026 (.alleinerziehend (i + 1))) =
      [77606, 87568, 97530, 107492, 117454, 127416, 137378, 147341, 156215, 164885] ∧
    obergrenze2026 (.alleinerziehend 11) = 164885 ∧
    (List.range 10).map (fun i => obergrenze2026 (.paarMitKindern (i + 1))) =
      [98601, 107271, 115941, 124611, 133281, 141951, 150621, 159291, 167961, 176631] ∧
    obergrenze2026 (.paarMitKindern 11) = 176631 ∧
    (List.range 8).map (fun i => alleinerziehendeObergrenzeErhoeht2026 (i + 1)) =
      [some 86855, some 95525, some 104195, some 112865, some 121535, some 130205, some 138875, some 147545] ∧
    alleinerziehendeObergrenzeErhoeht2026 9 = none := by
  decide

/-- Beispiel: die Obergrenzen der WMG-VO 2027 Art. 1 § 2 Abs 1 und 3 (Alleinstehende 678,09 Euro, Paar 914,30 Euro). -/
example :
    obergrenze2027 .alleinstehend = 67809 ∧ obergrenze2027 .paar = 91430 ∧
    (List.range 10).map (fun i => obergrenze2027 (.alleinerziehend (i + 1))) =
      [80167, 90458, 100749, 111040, 121331, 131622, 140811, 149571, 158331, 167091] ∧
    obergrenze2027 (.alleinerziehend 11) = 167091 ∧
    (List.range 10).map (fun i => obergrenze2027 (.paarMitKindern (i + 1))) =
      [100190, 108950, 117710, 126470, 135230, 143990, 152750, 161510, 170270, 179030] ∧
    obergrenze2027 (.paarMitKindern 11) = 179030 ∧
    (List.range 6).map (fun i => alleinerziehendeObergrenzeErhoeht2027 (i + 1)) =
      [some 88251, some 97011, some 105771, some 114531, some 123291, some 132051] ∧
    alleinerziehendeObergrenzeErhoeht2027 7 = none := by
  decide

/-- Befund: Am 1. Jänner 2027 wechseln die Obergrenzen; vor 2026 und ab 2028 ist nichts erfasst. -/
theorem mietbeihilfe_jahreswechsel_2027 :
    obergrenzeAm ⟨2026, 12, 31⟩ .alleinstehend = some 66778 ∧
    obergrenzeAm ⟨2027, 1, 1⟩ .alleinstehend = some 67809 ∧
    obergrenzeAm ⟨2026, 12, 31⟩ .paar = some 89931 ∧ obergrenzeAm ⟨2027, 1, 1⟩ .paar = some 91430 ∧
    obergrenzeAm ⟨2027, 12, 31⟩ (.paarMitKindern 2) = some 108950 ∧
    obergrenzeAm ⟨2025, 12, 31⟩ .alleinstehend = none ∧ obergrenzeAm ⟨2028, 1, 1⟩ .alleinstehend = none ∧
    obergrenzeAm ⟨2027, 1, 1⟩ (.alleinerziehend 0) = none ∧ obergrenzeAm ⟨2027, 1, 1⟩ (.paarMitKindern 0) = none ∧
    erhoehteObergrenzeAm ⟨2026, 12, 31⟩ 1 = some (some 86855) ∧
    erhoehteObergrenzeAm ⟨2027, 1, 1⟩ 1 = some (some 88251) ∧
    erhoehteObergrenzeAm ⟨2026, 12, 31⟩ 7 = some (some 138875) ∧
    erhoehteObergrenzeAm ⟨2027, 1, 1⟩ 7 = some none ∧ erhoehteObergrenzeAm ⟨2028, 1, 1⟩ 1 = none ∧
    erhoehteObergrenzeAm ⟨2027, 1, 1⟩ 0 = none := by
  decide

/-- Beispiele zu `mietbeihilfeAm` (alleinerziehend mit einem Kind, Restmiete 800 Euro): 2026 deckelt die Obergrenze
    (385,57 Euro), 2027 liegt die Miete darunter (396,62 Euro); bei 900 Euro Restmiete deckelt sie auch 2027 (398,29
    Euro); mit einer dritten Person im Haushalt entfallen nur zwei Drittel; ohne Leistung nach § 8 null. -/
theorem mietbeihilfe_am_tag :
    mietbeihilfeAm ⟨2026, 12, 31⟩ true 80000 2 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = some 38557 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 80000 2 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = some 39662 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 90000 2 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = some 39829 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 90000 3 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = some 19662 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ false 80000 2 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = some 0 ∧
    mietbeihilfeAm ⟨2028, 1, 1⟩ true 80000 2 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = none ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 80000 1 (.alleinerziehend 1) [.alleinstehend, .minderjaehrig] = none ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 80000 2 .alleinstehend [.alleinstehend, .minderjaehrig] = none := by
  decide

/-- Beispiele zu `mietbeihilfeAm` für die übrigen Zusammensetzungen (2027, Restmiete 1 200 Euro, niemand sonst im
    Haushalt): allein 360,47 Euro (678,09 minus 317,62), Paar 469,62 Euro (914,30 minus zweimal 222,34), Paar mit einem Kind
    471,46 Euro (1 001,90 minus zweimal 222,34 und 85,76). -/
theorem mietbeihilfe_am_tag_zusammensetzungen :
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 120000 1 .alleinstehend [.alleinstehend] = some 36047 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 120000 2 .paar [.paar, .paar] = some 46962 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 120000 3 (.paarMitKindern 1) [.paar, .paar, .minderjaehrig] = some 47146 ∧
    mietbeihilfeAm ⟨2027, 1, 1⟩ true 120000 3 (.paarMitKindern 1) [.paar, .paar] = none := by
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
      ∃ x, alleinerziehendeObergrenzeErhoeht2026 k = some x ∧ alleinerziehendeObergrenze2026 k ≤ x := by
  decide

/-- Befund: Auch 2027 liegen die erhöhten Obergrenzen (ein bis sechs Kinder) nie unter den normalen. -/
theorem erhoeht2027_nie_niedriger :
    ∀ k ∈ [1, 2, 3, 4, 5, 6],
      ∃ x, alleinerziehendeObergrenzeErhoeht2027 k = some x ∧ alleinerziehendeObergrenze2027 k ≤ x := by
  decide

end AustrianLawLean.WMG.Mietbeihilfe
