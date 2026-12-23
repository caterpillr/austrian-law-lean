import AustrianLawLean.WHKZG.Zuschuss

/-!
# Gebührenbremse 2024: Zweckzuschuss des Bundes an die Länder (§§ 1 bis 3 des Gebührenbremse-Gesetzes)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Bundesgesetz über einen Zuschuss an die
Länder zur Finanzierung einer Gebührenbremse (Gesetzesnummer 20012378; BGBl. I Nr. 122/2023, in Kraft
13. Oktober 2023). Das RIS führt das Gesetz als ‚Zuschuss an die Länder zur Finanzierung einer Gebührenbremse‘ ohne
Abkürzung; ‚Gebührenbremse-Gesetz‘ und der Ordnername `GebBremseG` sind eigene Kürzel dieses Projekts. § 1 (`NOR40256343`), § 2 (`NOR40256344`), § 3 (`NOR40256345`).

Zitate:
* **§ 1 Gebührenbremse-Gesetz:** „Der Bund gewährt den Ländern im Jahr 2023 einen einmaligen Zweckzuschuss in
  Höhe von 150 Millionen Euro zum Zweck der Finanzierung der Senkung von Gebühren für die Benützung von
  Gemeindeeinrichtungen und –anlagen (§ 16 Abs. 1 Z 15 des Finanzausgleichsgesetzes 2017, BGBl. I Nr. 116/2016)
  für die Wasserversorgung, für die Beseitigung von Abwasser und für die Müllabfuhr im Jahr 2024.“
* **§ 2 Gebührenbremse-Gesetz:** „Die länderweisen Anteile richten sich nach der Volkszahl, die für die
  Verteilung der Ertragsanteile für das Jahr 2023 heranzuziehen ist. Die näheren Details zur Abwicklung,
  insbesondere zu den Anteilen der einzelnen Gemeinden, sind von den Ländern (ohne Wien) auf Basis von
  Richtlinien festzulegen. Die Länder müssen die durch diese Richtlinien gesenkten Gebühren auf einer
  öffentlich einsehbaren Website pro Gemeinde ausweisen.“
* **§ 3 Gebührenbremse-Gesetz:** „Die Länder berichten dem Bund bis 31. Dezember 2024 über die Verwendung der
  Mittel.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Lesarten:
* **„richten sich nach der Volkszahl“ (§ 2 Satz 1):** Der Text nennt keine Formel. Gelesen wird als
  Verhältnis: Der Anteil eines Landes ist sein Teil an der Summe der Volkszahlen. Das Modell rechnet ihn als
  Bruch mit dem Zähler `anteilZaehler` und dem Nenner `summe` der Volkszahlen, ohne Rundung.
* **Ausweispflicht (§ 2 Satz 3):** Ob auch Wien die gesenkten Gebühren ausweisen muss, ist nicht modelliert
  und offen: Der Satz nennt „Die Länder“, knüpft aber an die durch „diese Richtlinien“ gesenkten Gebühren an,
  und die Richtlinien sind nach Satz 2 „von den Ländern (ohne Wien)“ festzulegen.

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung gefunden. Abgefragt am 23. Dezember 2026: Entscheidungstexte des
Verfassungsgerichtshofs mit dem Suchwort ‚Gebührenbremse‘ (keine Treffer).

## Befunde

* **Das Gesetz nennt keine Anteile in Zahlen:** Sie folgen erst aus der Volkszahl, die für die Verteilung der
  Ertragsanteile für das Jahr 2023 heranzuziehen ist (§ 2 Satz 1). Die Volkszahl eines anderen Jahres wirkt nicht
  (ausgewiesen: `volkszahl_2023_allein`).

**Annahmen:** (1) Die Volkszahlen sind eine Eingabe je Jahr der Ertragsanteile. (2) Die Gemeindeanteile (§ 2 Satz 2) sind Richtlinien
der Länder.

## Nicht modelliert

* Die Richtlinien der Länder, die Gemeindeanteile und die Ausweispflicht (§ 2 Sätze 2 und 3).
* § 3 (Bericht bis 31. Dezember 2024 und Veröffentlichung), § 4 (Vollziehung), § 5 (Inkrafttreten mit Ablauf
  des Kundmachungstags).
* Die Gebühren der Gemeinden vor und nach der Senkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 des Gebührenbremse-Gesetzes (Zuschuss 2023) | `anteilZaehler` (Anteil nach der Volkszahl für 2023)

namespace AustrianLawLean.GebBremseG.Zuschuss

open AustrianLawLean.WHKZG.Zuschuss (Land alle)

/-- § 1: Zweckzuschuss 2023, in Euro (150 Millionen). -/
def zweckzuschuss : Nat := 150000000

/-- Summe über alle Länder. -/
def summe (f : Land → Nat) : Nat :=
  alle.foldl (fun acc l => acc + f l) 0

/-- § 2 Satz 1: Das Jahr, für dessen Ertragsanteile die Volkszahl heranzuziehen ist. -/
def volkszahlJahr : Nat := 2023

/-- § 2 Satz 1 (Lesart: Verhältnis der Volkszahlen): Zähler des Anteils eines Landes; der Anteil in Euro ist
`anteilZaehler v l / summe (v volkszahlJahr)` als Bruch. `v j l` ist die Volkszahl des Landes `l` für die Ertragsanteile des
Jahres `j` (Eingabe). `none`, wenn alle Volkszahlen für 2023 null sind (kein Verhältnis bildbar). -/
def anteilZaehler (v : Nat → Land → Nat) (l : Land) : Option Nat :=
  if summe (v volkszahlJahr) = 0 then none else some (zweckzuschuss * v volkszahlJahr l)

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen (entfaltet die Definition), § 2 Satz 1: Nur die Volkszahl für die Ertragsanteile 2023 wirkt. -/
theorem volkszahl_2023_allein (v w : Nat → Land → Nat) (h : v 2023 = w 2023) (l : Land) :
    anteilZaehler v l = anteilZaehler w l := by
  unfold anteilZaehler volkszahlJahr
  rw [h]

/-- Ausgewiesen (Distributivgesetz): Die neun Zähler ergeben zusammen den Zweckzuschuss mal der Summe der Volkszahlen. -/
theorem anteile_summe_ganz (v : Land → Nat) :
    summe (fun l => zweckzuschuss * v l) = zweckzuschuss * summe v := by
  simp [summe, alle, Nat.mul_add]

/-- Beispiel: Bei gleichen Volkszahlen ist der Anteil jedes Landes ein Neuntel. -/
example (l : Land) : anteilZaehler (fun _ _ => 1) l = some (zweckzuschuss * 1) ∧ summe (fun _ => 1) = 9 := by
  cases l <;> decide

/-- § 1: Der Zweckzuschuss beträgt 150 Millionen Euro (Zähler bei gleichen Volkszahlen 1). -/
example : anteilZaehler (fun _ _ => 1) .wien = some 150000000 := by decide

/-- Sind alle Volkszahlen für 2023 null, gibt es keinen Anteil, auch wenn die Zahlen anderer Jahre nicht null sind. -/
example : anteilZaehler (fun j _ => if j = 2023 then 0 else 5) .wien = none := by decide

/-- Die Volkszahl 2024 ändert die Anteile nicht, die für 2023 schon. -/
example : anteilZaehler (fun j l => if j = 2023 then 1 else if l = .wien then 9 else 1) .wien = some zweckzuschuss ∧
    anteilZaehler (fun j l => if j = 2023 ∧ l = .wien then 2 else 1) .wien = some (zweckzuschuss * 2) := by decide

/-- Ausgewiesen (folgt unmittelbar aus der Definition), § 2 Satz 1 (Lesart): Ein Land mit größerer Volkszahl erhält nie
weniger als ein Land mit kleinerer. -/
theorem gebuehrenbremse_anteil_monoton (v : Nat → Land → Nat) (l1 l2 : Land) (h : v 2023 l1 ≤ v 2023 l2)
    (hs : summe (v 2023) ≠ 0) :
    ∃ a b, anteilZaehler v l1 = some a ∧ anteilZaehler v l2 = some b ∧ a ≤ b := by
  refine ⟨_, _, ?_, ?_, Nat.mul_le_mul_left zweckzuschuss h⟩ <;> simp [anteilZaehler, volkszahlJahr, hs]

/-- Anwendung: Tirol mit kleinerer Volkszahl als Wien erhält nicht mehr. -/
example : ∃ a b, anteilZaehler (fun _ l => if l = .wien then 2 else 1) .tirol = some a ∧
    anteilZaehler (fun _ l => if l = .wien then 2 else 1) .wien = some b ∧ a ≤ b :=
  gebuehrenbremse_anteil_monoton _ _ _ (by decide) (by decide)

end AustrianLawLean.GebBremseG.Zuschuss
