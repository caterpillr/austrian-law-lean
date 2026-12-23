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
* **„richten sich nach der Volkszahl“ (§ 2 Satz 1):** Der Text nennt keine Formel und keine Zahl. Gelesen wird
  als Verhältnis: Der Anteil eines Landes ist sein Teil an der Summe der Volkszahlen. Die Volkszahlen 2023
  sind eine Eingabe (nicht im Gesetz, nicht gelesen).
* **Rundung:** Der Text sagt nichts zur Rundung auf Euro. Das Modell rechnet die Anteile ganzzahlig ab, wie
  die Rechnung des § 1 WHKZG; der Rest bleibt sichtbar (`rest_bei_gleicher_volkszahl`), er wird nicht verteilt.
* **Ausweispflicht (§ 2 Satz 3):** Die Pflicht „Die Länder müssen … ausweisen“ steht nach dem Richtlinien-Satz, der
  Wien ausnimmt. Gelesen wird sie für alle Länder, auch für Wien (Wortlaut „Die Länder“, nicht „ohne Wien“).

## Rechtsprechung

Keine. Im RIS ist zum Gebührenbremse-Gesetz keine Rechtsprechung gefunden (Abfrage am 23. Dezember 2026, siehe
`WHKZG/Zuschuss.lean`).

## Befunde

* **Das Gesetz legt die Länderanteile nicht fest:** Ohne die Volkszahlen 2023 gibt es keinen Anteil in Euro.
  Das Modell rechnet deshalb nur mit einer Eingabe; das Gesetz selbst nennt keine Zahl.
* **Ganzzahlige Teilung lässt einen Rundungsrest (`rest_bei_gleicher_volkszahl`, kein Rechtssatz):** Haben alle neun Länder dieselbe
  Volkszahl, bekommt jedes 16 666 666 Euro, zusammen 149 999 994 Euro von 150 Millionen. Sechs Euro bleiben
  ungeteilt; wer sie bekommt, sagt das Gesetz nicht.
* **Die Anteile sind mit der Volkszahl monoton (`anteil_monoton`):** Ein Land mit größerer Volkszahl erhält nie
  weniger als ein Land mit kleinerer Volkszahl, bei gleichem Zuschuss und gleicher Summe der Volkszahlen.
* **Wien steht bei den Richtlinien außerhalb (`wien_ohne_richtlinien`):** Die Richtlinien nach § 2 Satz 2 legt
  nach dem Text nicht Wien fest, sondern die übrigen acht Länder.

**Annahmen:** (1) Die Volkszahlen sind eine Eingabe, nicht berechnet. (2) Die Gemeindeanteile (§ 2 Satz 2) sind
Richtlinien der Länder und nicht modelliert.

## Nicht modelliert

* Die Richtlinien der Länder und die Gemeindeanteile (§ 2 Satz 2): Landesrecht.
* Die Berichte an den Bund (§ 3) und ihre Veröffentlichung: Verwaltungspflicht ohne Rechenregel.
* Die Gebühren der Gemeinden vor und nach der Senkung: nicht im Gesetz, nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 des Gebührenbremse-Gesetzes (Zuschuss 2023) | `rest_bei_gleicher_volkszahl`, `anteil_monoton`

namespace AustrianLawLean.GebBremseG.Zuschuss

open AustrianLawLean.WHKZG.Zuschuss (Land alle)

/-- § 1: Zweckzuschuss 2023, in Euro (150 Millionen). -/
def zweckzuschuss : Nat := 150000000

/-- Summe über alle Länder. -/
def summe (f : Land → Nat) : Nat :=
  alle.foldl (fun acc l => acc + f l) 0

/-- § 2 Satz 1 (Lesart: Verhältnis der Volkszahlen): Anteil eines Landes in Euro, ganzzahlig abgerundet.
`v` sind die Volkszahlen 2023, eine Eingabe. -/
def anteil (v : Land → Nat) (l : Land) : Nat :=
  zweckzuschuss * v l / summe v

/-- § 2 Satz 2: Richtlinien legen die Länder fest, außer Wien. -/
def richtlinienPflichtig (l : Land) : Bool :=
  l != .wien

/-! ## Sätze und Beispiele -/

/-- Beispiel für gleiche Volkszahlen: alle Länder 1, 150 Millionen geteilt, ganzzahlig: 16 666 666 Euro je
Land, 149 999 994 Euro zusammen, sechs Euro bleiben übrig. -/
theorem rest_bei_gleicher_volkszahl :
    anteil (fun _ => 1) .burgenland = 16666666 ∧
    summe (anteil (fun _ => 1)) = 149999994 := by decide

/-- § 2 Satz 1 (Lesart): Ein Land mit größerer Volkszahl erhält nie weniger als ein Land mit kleinerer. -/
theorem anteil_monoton (v : Land → Nat) (l1 l2 : Land) (h : v l1 ≤ v l2) :
    anteil v l1 ≤ anteil v l2 := by
  unfold anteil
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

/-- § 2 Satz 2: Richtlinien für acht Länder, nicht für Wien. -/
theorem wien_ohne_richtlinien :
    richtlinienPflichtig .wien = false ∧ richtlinienPflichtig .tirol = true := by decide

end AustrianLawLean.GebBremseG.Zuschuss
