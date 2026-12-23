import AustrianLawLean.WHKZG.Zuschuss

/-!
# Gebührenbremse 2024: Zweckzuschuss des Bundes an die Länder (§§ 1 bis 3 des Gebührenbremse-Gesetzes)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Bundesgesetz über einen Zuschuss an die
Länder zur Finanzierung einer Gebührenbremse (Gesetzesnummer 20012378; BGBl. I Nr. 122/2023, in Kraft
13. Oktober 2023). § 1 (`NOR40256343`), § 2 (`NOR40256344`), § 3 (`NOR40256345`).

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
  und die Richtlinien legen nach Satz 2 „die Länder (ohne Wien)“ fest.

## Rechtsprechung

Zu diesem Gesetz wurde keine Entscheidung gefunden. Abgefragt am 23. Dezember 2026: Entscheidungstexte des
Verfassungsgerichtshofs mit dem Suchwort ‚Gebührenbremse‘ (keine Treffer).

## Befunde

* **Das Gesetz nennt keine Anteile in Zahlen:** Sie folgen erst aus der Volkszahl (§ 2 Satz 1).
* **Die Anteile ergeben zusammen den ganzen Zuschuss (`anteile_summe_ganz`)**, für jede Verteilung der
  Volkszahlen, ohne Rundung.
* **Ein Land mit größerer Volkszahl erhält nie weniger (`anteil_monoton`).**

**Annahmen:** (1) Die Volkszahlen sind eine Eingabe. (2) Die Gemeindeanteile (§ 2 Satz 2) sind Richtlinien
der Länder.

## Nicht modelliert

* Die Richtlinien der Länder, die Gemeindeanteile und die Ausweispflicht (§ 2 Sätze 2 und 3).
* § 3 (Bericht bis 31. Dezember 2024 und Veröffentlichung), § 4 (Vollziehung), § 5 (Inkrafttreten mit Ablauf
  des Kundmachungstags).
* Die Gebühren der Gemeinden vor und nach der Senkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 des Gebührenbremse-Gesetzes (Zuschuss 2023) | `anteile_summe_ganz`, `anteil_monoton`

namespace AustrianLawLean.GebBremseG.Zuschuss

open AustrianLawLean.WHKZG.Zuschuss (Land alle)

/-- § 1: Zweckzuschuss 2023, in Euro (150 Millionen). -/
def zweckzuschuss : Nat := 150000000

/-- Summe über alle Länder. -/
def summe (f : Land → Nat) : Nat :=
  alle.foldl (fun acc l => acc + f l) 0

/-- § 2 Satz 1 (Lesart: Verhältnis der Volkszahlen): Zähler des Anteils eines Landes; der Anteil in Euro ist
`anteilZaehler v l / summe v` als Bruch. `v` sind die Volkszahlen, eine Eingabe. -/
def anteilZaehler (v : Land → Nat) (l : Land) : Nat :=
  zweckzuschuss * v l

/-! ## Sätze und Beispiele -/

/-- Die neun Anteile (als Zähler über dem gemeinsamen Nenner `summe v`) ergeben zusammen den ganzen
Zweckzuschuss, für jede Verteilung der Volkszahlen. -/
theorem anteile_summe_ganz (v : Land → Nat) : summe (anteilZaehler v) = zweckzuschuss * summe v := by
  simp [summe, alle, anteilZaehler, Nat.mul_add]

/-- Beispiel: Bei gleichen Volkszahlen ist der Anteil jedes Landes ein Neuntel. -/
example (l : Land) : anteilZaehler (fun _ => 1) l * 9 = zweckzuschuss * summe (fun _ => 1) := by
  cases l <;> decide

/-- § 2 Satz 1 (Lesart): Ein Land mit größerer Volkszahl erhält nie weniger als ein Land mit kleinerer. -/
theorem anteil_monoton (v : Land → Nat) (l1 l2 : Land) (h : v l1 ≤ v l2) :
    anteilZaehler v l1 ≤ anteilZaehler v l2 :=
  Nat.mul_le_mul_left _ h

/-- Anwendung: Tirol mit kleinerer Volkszahl als Wien erhält nicht mehr. -/
example : anteilZaehler (fun l => if l = .wien then 2 else 1) .tirol ≤
    anteilZaehler (fun l => if l = .wien then 2 else 1) .wien :=
  anteil_monoton _ _ _ (by decide)

end AustrianLawLean.GebBremseG.Zuschuss
