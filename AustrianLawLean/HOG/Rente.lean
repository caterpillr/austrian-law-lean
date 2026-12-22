/-!
# Höhe und Ruhen der Heimopferrente (§ 2 und § 5 Abs 6 HOG)

Fassung: RIS, Heimopferrentengesetz (Gesetzesnummer 20009898), Abfrage vom 14. Dezember 2026.
§ 2 (`NOR40260610`), § 5 (`NOR40206248`).

Zitate (wörtlich):
* **§ 2 Abs 1 Satz 1 HOG:** „Die monatliche Rentenleistung beträgt 300 €.“
* **§ 2 Abs 2 HOG:** „Der Leistungsbetrag ist mit Wirkung ab 1. Jänner 2018 und in der Folge mit Wirkung
  vom 1. Jänner eines jeden Jahres mit dem für den Bereich des Allgemeinen Sozialversicherungsgesetzes
  festgesetzten Anpassungsfaktor zu vervielfachen. Der vervielfachte Betrag ist auf einen Betrag von vollen
  10 Cent zu runden; hiebei ist ein Betrag von unter 5 Cent zu vernachlässigen und ein Betrag von 5 Cent an
  auf 10 Cent zu ergänzen.“
* **§ 5 Abs 6 HOG** (Satz 1 und 2, Auszug): „Der Anspruch auf Rentenleistung ruht für die Dauer der
  Verbüßung einer Freiheitsstrafe; dies gilt nicht, wenn die Freiheitsstrafe durch Anhaltung im elektronisch
  überwachten Hausarrest nach dem Fünften Abschnitt des Strafvollzugsgesetzes vollzogen wird. Er ruht
  ferner für die Dauer der Unterbringung des Anspruchsberechtigten auf Kosten des Bundes in einer Anstalt
  für geistig abnorme Rechtsbrecher gemäß § 21 des Strafgesetzbuches, für entwöhnungsbedürftige
  Rechtsbrecher gemäß § 22 StGB oder für gefährliche Rückfallstäter gemäß § 23 StGB.“

Die Rechtsprechung zu § 2 wurde nicht abgefragt (der Betrag ist eine Rechengröße des Gesetzes; die Abfrage zu § 1 steht in
`HOG/Anspruch.lean`). Zu § 5 Abs 6 hat der VfGH am 3. Oktober 2018, G 189/2018 (ECLI:AT:VFGH:2018:G189.2018), einen Antrag auf
Aufhebung abgewiesen; nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Befunde

* `rentenCent` ist monoton im Anpassungsfaktor (`rente_mono_faktor`): eine höhere Anpassung führt nie zu
  einer niedrigeren Rente. Die Rundung auf 10 Cent (`rund_mono`) erhält die Richtung.
* `rund_abstand`: Die Rundung weicht um höchstens 5 Cent vom Ausgangsbetrag ab. Die Untergrenze der
  Rundungsregel (4 Cent wird abgerundet, 5 Cent aufgerundet) ist durch `rund_grenze` an beiden Seiten belegt.
* `ruht_nicht_bei_hausarrest` (mit `ruht_bei_haft` und `ruht_bei_massnahme`): Die Freiheitsstrafe im
  elektronisch überwachten Hausarrest lässt die Rente laufen; eine Freiheitsstrafe in der Anstalt ruht sie,
  und eine Unterbringung nach §§ 21 bis 23 StGB ruht sie auch ohne Strafvollzug.
* **Anpassungsfaktor:** Der Faktor des Allgemeinen Sozialversicherungsgesetzes ist ein Parameter (`z/n`),
  kein eigener Wert. Der aktuelle Betrag ist daher nicht im Modell; `rentenCent 1 1` ist der Stand 2017.
* **Lesart:** Die Euro-Beträge stehen in Cent. Der Bruch `z/n` wird am Ende ganzzahlig abgeschnitten;
  das ändert die Rundung nicht (ein Rest unter einem Cent kann die Grenze von 5 Cent nicht überschreiten,
  weil diese Grenze ganzzahlig ist).

## Nicht modelliert

* Anrechnung des VOG-Ersatzes und Neubemessung (§ 2 Abs 1 Satz 2), Steuer- und Sozialversicherungsfreiheit
  (§ 2 Abs 1 Satz 3 bis 5), Übergenüsse (§ 2 Abs 1 Satz 3). Rückforderung (§ 9) und die abweichenden Faktoren 2018 bis 2022 (§§ 19a, 19c bis 19f) stehen in `HOG/Verfahren.lean`.
* § 2 Abs 2 Satz 3: Der gerundete Betrag ist die Basis der Anpassung für das Folgejahr; das Modell rechnet jede Anpassung
  vom Grundbetrag 2017 aus und bildet die jährliche Zwischenrundung nicht ab. `rentenCent z 0` ist 0 (Nenner 0 ist kein
  gesetzlicher Fall). Für die Jahre 2019 bis 2022 ist `rentenCent` mit dem Jahresfaktor daher **nicht** die Rente (2019:
  307,80 € statt 314,60 €); die Beträge 2018 bis 2022 gibt `HOG.Verfahren.betragCent` mit der Kette.
* Der Beginn nach § 5 Abs 1 steht in `HOG/Verfahren.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 und § 5 Abs 6 HOG | `rund_grenze`, `rente_mono_faktor`, `ruht_nicht_bei_hausarrest`

namespace AustrianLawLean.HOG.Rente

/-- Grundbetrag des § 2 Abs 1 HOG: 300 € in Cent (Stand 2017). -/
def grundbetragCent : Nat := 30000

/-- § 2 Abs 2 Satz 2 HOG: auf volle 10 Cent runden; unter 5 Cent weg, 5 Cent und mehr auf 10 Cent.
Die Eingabe ist ganze Cent (ein Bruchteil eines Cents ändert die Rundung nicht, weil die Grenze ganzzahlig ist). -/
def rundeZehnCent (c : Nat) : Nat := (c + 5) / 10 * 10

/-- § 2 Abs 2 HOG, **eine einzelne** Anpassung: Grundbetrag 2017 mal Anpassungsfaktor `z/n`, dann auf 10 Cent gerundet. Ein
Jahresbetrag ist das nur für 2018; für spätere Jahre baut die Anpassung auf dem gerundeten Vorjahresbetrag auf
(`HOG.Verfahren.betragCent`). -/
def rentenCent (z n : Nat) : Nat := rundeZehnCent (grundbetragCent * z / n)

/-! ## Rundung -/

/-- Das Ergebnis ist ein Vielfaches von 10 Cent. -/
theorem rund_vielfaches (c : Nat) : rundeZehnCent c % 10 = 0 := by
  unfold rundeZehnCent; omega

/-- Die Rundung weicht um höchstens 5 Cent ab, in beide Richtungen. -/
theorem rund_abstand (c : Nat) : c ≤ rundeZehnCent c + 5 ∧ rundeZehnCent c ≤ c + 5 := by
  unfold rundeZehnCent; omega

/-- Beide Grenzen beidseitig: 4 Cent fallen weg, 5 Cent werden zu 10, 14 Cent werden zu 10, 15 Cent zu 20. -/
theorem rund_grenze :
    rundeZehnCent 4 = 0 ∧ rundeZehnCent 5 = 10 ∧ rundeZehnCent 14 = 10 ∧ rundeZehnCent 15 = 20 := by
  decide

/-- Die Rundung ist monoton. -/
theorem rund_mono {a b : Nat} (h : a ≤ b) : rundeZehnCent a ≤ rundeZehnCent b := by
  unfold rundeZehnCent; omega

/-! ## Anpassung und Beispiele -/

/-- Eine höhere Anpassung führt nie zu einer niedrigeren Rente, bei jedem Nenner. -/
theorem rente_mono_faktor {z1 z2 n : Nat} (hz : z1 ≤ z2) :
    rentenCent z1 n ≤ rentenCent z2 n := by
  unfold rentenCent
  apply rund_mono
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ hz

/-- Ohne Anpassung (Faktor 1) bleibt es bei 300 €. -/
example : rentenCent 1 1 = 30000 := by decide

/-- Faktor 1,0333 (als Bruch 10333/10000): 309,99 € werden zu 310,00 € aufgerundet (Rest 9 Cent). -/
example : rentenCent 10333 10000 = 31000 := by decide

/-- Faktor 1,0331: 309,93 € werden zu 309,90 € abgerundet (Rest 3 Cent). -/
example : rentenCent 10331 10000 = 30990 := by decide

/-! ## Ruhen (§ 5 Abs 6) -/

/-- Tatsachen zum Ruhen. Alle Felder sind Pflichtfelder. -/
structure Ruhensgrund where
  /-- Freiheitsstrafe wird verbüßt. -/
  freiheitsstrafe : Bool
  /-- Die Freiheitsstrafe wird im elektronisch überwachten Hausarrest vollzogen (§ 5 Abs 6 Satz 1 zweiter Halbsatz). -/
  elektronischerHausarrest : Bool
  /-- Unterbringung auf Kosten des Bundes nach §§ 21, 22 oder 23 StGB (§ 5 Abs 6 Satz 2). -/
  massnahme : Bool

/-- Die Rente ruht für die Dauer einer Freiheitsstrafe, außer im elektronisch überwachten Hausarrest,
und für die Dauer einer Maßnahme nach §§ 21 bis 23 StGB. -/
def ruht (r : Ruhensgrund) : Bool :=
  (r.freiheitsstrafe && !r.elektronischerHausarrest) || r.massnahme

theorem ruht_nicht_bei_hausarrest :
    ruht ⟨true, true, false⟩ = false := by decide

theorem ruht_bei_haft :
    ruht ⟨true, false, false⟩ = true := by decide

theorem ruht_bei_massnahme :
    ruht ⟨false, false, true⟩ = true := by decide

/-- Ohne Freiheitsstrafe und ohne Maßnahme ruht nichts. -/
theorem ruht_nicht_ohne_grund (r : Ruhensgrund) (h1 : r.freiheitsstrafe = false)
    (h2 : r.massnahme = false) : ruht r = false := by
  simp [ruht, h1, h2]

end AustrianLawLean.HOG.Rente
