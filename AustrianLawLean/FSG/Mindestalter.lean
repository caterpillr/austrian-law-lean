/-!
# Mindestalter für Lenkberechtigungen (§§ 6, 19, 20 FSG)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 6 FSG: NOR40188561, § 19 FSG: NOR40277409,
§ 20 FSG: NOR40277410.

§ 6 Abs 1 FSG (Auszug): „Für die Erteilung einer Lenkberechtigung gelten folgende Anforderungen an das
Mindestalter:
1. Klasse AM: vollendetes 15. Lebensjahr,
2. Klasse A1: vollendetes 16. Lebensjahr,
3. Klasse A2: vollendetes 18. Lebensjahr,
4. Klasse A: vollendetes 20. Lebensjahr bei vorangegangenem zweijährigem Besitz der Klasse A2 –
   ausgenommen dreirädrige Kraftfahrzeuge mit einer Leistung von mehr als 15 kW,
4a. Klasse A: vollendetes 21. Lebensjahr für dreirädrige Kraftfahrzeuge mit einer Leistung von mehr als
   15 kW – ein Verstoß gegen diese Bestimmung stellt keine Übertretung nach § 1 Abs. 3 dar,
5. Klasse A: vollendetes 24. Lebensjahr ohne vorangegangenem zweijährigem Besitz der Klasse A2,
6. Klasse B: vollendetes 18. Lebensjahr, ausgenommen im Fall des § 19,
7. Klassen BE, C1 und C1E: vollendetes 18. Lebensjahr,
8. Klassen C und CE: vollendetes 21. Lebensjahr, ausgenommen in den Fällen des § 20 Abs. 2,
9. Klassen D1 und D1E: vollendetes 21. Lebensjahr,
10. Klassen D und DE: vollendetes 24. Lebensjahr, ausgenommen in den Fällen des § 20 Abs. 3,
11. Klasse F: a) vollendetes 16. Lebensjahr, beschränkt auf landwirtschaftliche Fahrzeuge […],
    b) vollendetes 18. Lebensjahr.“

§ 6 Abs 2 FSG: „Bewerber um eine Lenkberechtigung dürfen unbeschadet der Bestimmungen des Abs. 5, des
§ 18 Abs. 1, des § 18a Abs. 4 und des § 19 Abs. 1 frühestens sechs Monate vor Vollendung des für die
angestrebte Lenkberechtigung erforderlichen Mindestalters mit der theoretischen und praktischen
Ausbildung in Fahrschulen beginnen.“

§ 19 Abs 1 und 3 FSG (Auszug, L17): „(1) Beantragt ein Bewerber um eine Lenkberechtigung für die
Klasse B die Ausbildungsvariante der vorgezogenen Lenkberechtigung für die Klasse B, so kann er die
Fahrschulausbildung mit Ausbildungsfahrten frühestens sechs Monate nach Vollendung des 15. Lebensjahres
beginnen. […] (3) Nach Absolvierung der gesamten vorgeschriebenen Ausbildung, frühestens aber mit
Vollendung des 17. Lebensjahres, ist der Bewerber zur praktischen Fahrprüfung zuzulassen […].“

§ 20 Abs 2 und 3 FSG (Auszug): Klassen C und CE bereits ab 18 Jahren bei Fahrerqualifizierungsnachweis,
Lehrberuf Berufskraftfahrer oder für bestimmte Einsatz- oder Probefahrten; Klassen D und DE bereits ab 21
Jahren bei entsprechenden Voraussetzungen.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH 2001/11/0026** (`ECLI:AT:VWGH:2001:2001110026.X02`): Bei der Umschreibung einer
  Nicht-EWR-Lenkberechtigung nach § 23 Abs 3 FSG sind die Altersgrenzen des § 6 FSG nicht zu prüfen
  (im Modell nicht erfasst, siehe „Nicht modelliert“).

## Befunde

* Sieben verschiedene Mindestalter allein im Führerscheinrecht: **15, 16, 17, 18, 20, 21 und 24**
  Jahre — davon liegen drei (20, 21, 24) *über* der Volljährigkeit (`ueber_volljaehrigkeit`).
* Keine Lenkberechtigung ist unter 15 Jahren erreichbar (`minimum_ist_15`), mit 24 Jahren sind alle
  Mindestalter erfüllt (`mit_24_alle_klassen`).
* Eigenartige Sonderregel bei **Klasse A** (§ 6 Abs 1 Z 4 und 4a): Mit 20 Jahren und zweijährigem
  Vorbesitz der Klasse A2 darf man ein unbegrenztes zweirädriges Motorrad lenken, aber kein
  dreirädriges Kraftfahrzeug über 15 kW — dafür braucht man 21 Jahre (`klasse_a_dreiraedrig_sonderregel`).
* Vorgezogene Lenkberechtigung **L17** (§ 19 FSG): Sie senkt das Erteilungsalter der Klasse B um ein
  Jahr (18 → 17), den Beginn der Fahrschulausbildung aber um **zwei** Jahre (von 17,5 auf 15,5 Jahre,
  `l17_spart_zwei_jahre_ausbildung`).
* Die Motorradstufen sind streng aufsteigend geordnet: AM (15) < A1 (16) < A2 (18) < A mit Vorbesitz
  (20) < A dreirädrig > 15 kW (21) < A direkt (24) (`stufen_a_aufsteigend`).

## Nicht modelliert

* Sonstige Erteilungsvoraussetzungen (Verkehrszuverlässigkeit, gesundheitliche Eignung, fachliche
  Befähigung, Vorbesitz der Klasse B für C/D und der Klasse C/D für CE/DE nach § 20 Abs 1).
* Vorgezogene Prüfungsablegung nach § 20 Abs 1 Satz 4 und 0,1-Promille-Grenze nach § 20 Abs 4.
  Lehrlinge zum Berufskraftfahrer (§ 6 Abs 5), die Ausbildungsfahrten-Grenze (§ 6 Abs 3) und die
  abweichenden Ausbildungsbeginne für AM und A2: siehe `FSG/Mindestalter6`.
* Umschreibung ausländischer Lenkberechtigungen nach § 23 Abs 3 FSG (VwGH 2001/11/0026).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 19, 20 FSG | `minimum_ist_15`, `stufen_a_aufsteigend`, `klasse_a_dreiraedrig_sonderregel`, `l17_spart_zwei_jahre_ausbildung`

namespace AustrianLawLean.FSG.Mindestalter

/-- Die im § 6 Abs 1 FSG genannten Lenkberechtigungsklassen. -/
inductive Klasse
  | AM
  | A1
  | A2
  /-- Zweirädrige Krafträder der Klasse A (§ 6 Abs 1 Z 4 und 5). -/
  | A
  /-- Dreirädrige Kraftfahrzeuge über 15 kW der Klasse A (§ 6 Abs 1 Z 4a). -/
  | A_dreiraedrig
  | B | BE
  | C1 | C1E
  | C | CE
  | D1 | D1E
  | D | DE
  | F
  deriving DecidableEq, Repr

/-- Gesetzliche Ausnahmen, die das Mindestalter einer Klasse herabsetzen. -/
structure Ausnahmen where
  /-- § 6 Abs 1 Z 4: vorangegangener zweijähriger Besitz der Klasse A2. -/
  vorbesitzA2ZweiJahre : Bool := false
  /-- § 19: vorgezogene Lenkberechtigung für die Klasse B (L17). -/
  l17 : Bool := false
  /-- § 20 Abs 2 bzw. Abs 3: Fahrerqualifizierungsnachweis, Lehrberuf Berufskraftfahrer oder
      begünstigte Einsatz- oder Probefahrten. -/
  qualifikationCD : Bool := false
  /-- § 6 Abs 1 Z 11 lit a: Beschränkung auf landwirtschaftliche Fahrzeuge mit Reife und Auflagen. -/
  landwirtschaftlichBeschraenkt : Bool := false
  deriving DecidableEq, Repr

/-- Standardfall ohne Ausnahmen. -/
def standard : Ausnahmen := {}

/-- Mindestalter in vollendeten Lebensjahren nach § 6 Abs 1, § 19 Abs 3 und § 20 Abs 2–3 FSG. -/
def mindestalter (k : Klasse) (a : Ausnahmen := standard) : Nat :=
  match k with
  | .AM => 15
  | .A1 => 16
  | .A2 => 18
  | .A => if a.vorbesitzA2ZweiJahre then 20 else 24
  | .A_dreiraedrig => 21
  | .B => if a.l17 then 17 else 18
  | .BE | .C1 | .C1E => 18
  | .C | .CE => if a.qualifikationCD then 18 else 21
  | .D1 | .D1E => 21
  | .D | .DE => if a.qualifikationCD then 21 else 24
  | .F => if a.landwirtschaftlichBeschraenkt then 16 else 18

/-- Genügt `alter` (in vollendeten Lebensjahren) für die Klasse `k`? -/
def alterGenuegt (k : Klasse) (alter : Nat) (a : Ausnahmen := standard) : Bool :=
  mindestalter k a ≤ alter

/-- Frühester Ausbildungsbeginn in vollendeten Lebensmonaten (§ 6 Abs 2: 6 Monate vor Mindestalter;
    § 19 Abs 1 für L17: 15 Jahre und 6 Monate = 186 Monate). -/
def ausbildungsbeginnMonate (k : Klasse) (a : Ausnahmen := standard) : Nat :=
  match k with
  | .B => if a.l17 then 15 * 12 + 6 else mindestalter .B a * 12 - 6
  | _ => mindestalter k a * 12 - 6

/-- Keine Lenkberechtigung in Österreich ist unter 15 Jahren erreichbar. -/
theorem minimum_ist_15 (k : Klasse) (a : Ausnahmen) : 15 ≤ mindestalter k a := by
  cases k <;> simp [mindestalter] <;> split <;> omega

/-- Mit 24 Jahren ist für jede Klasse und ohne jede Ausnahme das Mindestalter erreicht. -/
theorem mit_24_alle_klassen (k : Klasse) (a : Ausnahmen) : alterGenuegt k 24 a = true := by
  simp only [alterGenuegt, decide_eq_true_eq]
  cases k <;> simp [mindestalter] <;> split <;> omega

/-- Es gibt Klassen, die erst nach der Volljährigkeit erreichbar sind: ohne Ausnahmen C mit 21, D und
    A mit 24; Klasse A mit zweijährigem Vorbesitz der Klasse A2 mit 20. -/
theorem ueber_volljaehrigkeit :
    mindestalter .A { vorbesitzA2ZweiJahre := true } = 20 ∧
    mindestalter .A standard = 24 ∧
    mindestalter .C standard = 21 ∧
    mindestalter .D standard = 24 := by
  decide

/-- Die Stufen der Zweirad- und Dreiradklassen sind streng aufsteigend geordnet. -/
theorem stufen_a_aufsteigend :
    mindestalter .AM < mindestalter .A1 ∧
    mindestalter .A1 < mindestalter .A2 ∧
    mindestalter .A2 < mindestalter .A { vorbesitzA2ZweiJahre := true } ∧
    mindestalter .A { vorbesitzA2ZweiJahre := true } < mindestalter .A_dreiraedrig ∧
    mindestalter .A_dreiraedrig < mindestalter .A standard := by
  decide

/-- Sonderregel § 6 Abs 1 Z 4 vs Z 4a: Mit 20 und zweijährigem Vorbesitz A2 reicht das Alter für
    unbegrenzte zweirädrige Motorräder der Klasse A, nicht aber für dreirädrige Kraftfahrzeuge über
    15 kW. -/
theorem klasse_a_dreiraedrig_sonderregel :
    alterGenuegt .A 20 { vorbesitzA2ZweiJahre := true } = true ∧
    alterGenuegt .A_dreiraedrig 20 { vorbesitzA2ZweiJahre := true } = false := by
  decide

/-- L17 senkt das Erteilungsalter für Klasse B um 1 Jahr (18 → 17), den Ausbildungsbeginn aber um
    2 Jahre (24 Monate: von 17,5 auf 15,5 Jahre). -/
theorem l17_spart_zwei_jahre_ausbildung :
    mindestalter .B standard - mindestalter .B { l17 := true } = 1 ∧
    ausbildungsbeginnMonate .B standard - ausbildungsbeginnMonate .B { l17 := true } = 24 := by
  decide

/-- Monotonie: Wer älter ist, erfüllt das Mindestalter erst recht. -/
theorem aelter_nie_schlechter (k : Klasse) (a : Ausnahmen) {x y : Nat} (hxy : x ≤ y)
    (h : alterGenuegt k x a = true) : alterGenuegt k y a = true := by
  simp only [alterGenuegt, decide_eq_true_eq] at h ⊢
  omega

end AustrianLawLean.FSG.Mindestalter
