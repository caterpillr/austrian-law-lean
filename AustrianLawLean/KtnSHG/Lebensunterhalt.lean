/-!
# Kärntner Sozialhilfegesetz 2021: Summe der Leistungen zum Lebensunterhalt und Wohnbedarf (§ 12 K-SHG 2021)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 – K-SHG 2021 (Gesetzesnummer 20000380),
§ 12 (`LKT40019897`, Fassung ab 1. Jänner 2025).

Zitate (wörtlich, Auszüge):
* **§ 12 Abs 1:** „Die Leistung der Sozialhilfe erfolgt in Form von monatlichen, zwölfmal im Jahr gebührenden pauschalen
  Geld- oder Sachleistungen zur Unterstützung des Lebensunterhalts sowie zur Befriedigung eines ausreichenden und
  zweckmäßigen, das Maß des Notwendigen aber nicht überschreitenden Wohnbedarfs.“
* **§ 12 Abs 2 (Auszug):** „Die Summe der Leistungen nach Abs. 1 errechnet sich aus folgenden Prozentsätzen des
  Netto-Ausgleichzulagen-Richtsatzes für Alleinstehende pro Monat: 1. für alleinstehende oder alleinerziehende Personen
  100 vH, 2. für in Haushaltsgemeinschaft lebende volljährige Personen a) pro leistungsberechtigter Person 70 vH; b) ab der
  dritten leistungsberechtigten Person 45 vH; 3. für in Haushaltsgemeinschaft lebende unterhaltsberechtigte minderjährige
  Personen 21 vH; 4. Zuschläge, die alleinerziehenden Personen zur weiteren Unterstützung des Lebensunterhalts gewährt
  werden: a) für die erste minderjährige Person 12 vH; b) für die zweite minderjährige Person 9 vH; c) für die dritte
  minderjährige Person 6 vH; d) für jede weitere minderjährige Person 3 vH; […]“
* **§ 12 Abs 5:** „Der Wohnbedarf im Sinne des Abs. 1 entspricht 25 vH der sich aus Abs. 2 ergebenden Summe.“

Der Netto-Ausgleichzulagen-Richtsatz ist eine Bezugsgröße aus dem ASVG und steht hier als Parameter in Cent. Die Rechnung
im Modell ist ganzzahlig; Rundungen regelt das Gesetz in diesem Absatz nicht, deshalb nehmen die Beispiele Richtsätze, die
durch 100 teilbar sind. Lesart der Z 2 lit a und b: die ersten zwei volljährigen Personen je 70 v. H., ab der dritten je
45 v. H. des Richtsatzes.

## Rechtsprechung

Abgefragt (17. 12. 2026, RIS): `judikatur "K-SHG 2021 §12"` beim `Vwgh` und beim `Lvwg` (je 0 Treffer). Kein Rechtssatz ist hier zitiert.

## Befunde

* **Mehr erwachsene Personen, nie weniger Prozent (`haushalt_steigt`):** Der Prozentsatz der Erwachsenen (`haushaltErwachsenPct`) sinkt nie,
  wenn eine erwachsene Person dazukommt (für jede Personenzahl `n`, auch 0 und 1; die Werte für eins bis vier sind 70, 140, 185, 230 v. H.; für
  den Übergang von eins auf zwei gilt die Lesart der Z 2). Die Aussage gilt für diese Prozentsätze, nicht für die ganze Summe mit
  minderjährigen Personen (`summe_steigt` zeigt die Summe bei gleichem Richtsatz). **Je Person weniger
  (`pro_kopf_drei_gegen_zwei`):** Nur ein Zahlenbeispiel für den Übergang von zwei auf drei Erwachsene (185 v. H. auf drei, 140 v. H. auf
  zwei); für alle Personenzahlen beweist es `KtnSHG.LebensunterhaltAllaussagen.pro_kopf_nicht_steigend`.
* **Die Werte der Stufen sind einzeln festgelegt (`prozent_werte`):** 0, 70, 140, 185 v. H. für null bis drei Erwachsene, 0, 12, 21, 27 v. H.
  Zuschlag für null bis drei minderjährige Personen bei Alleinerziehenden.
* **Der Wohnbedarf ist ein Viertel der Summe (`wohnbedarf_hoechstens_viertel`, `wohnbedarf_viertel`):** Die Summe nach Abs 2
  umfasst Lebensunterhalt und Wohnbedarf zusammen; der Wohnbedarf sind 25 v. H. davon (Abs 5), der Rest ist der Lebensunterhalt.
  Allgemein bewiesen ist: Im Modell ist der Wohnbedarf die abgerundete Viertelung (`4 * Wohnbedarf ≤ Summe < 4 * Wohnbedarf + 4`
  in Cent); der Lebensunterhalt als Rest wird damit bei nicht aufgehender Rechnung aufgerundet (Beispiel mit 101 Cent). Das
  Zahlenbeispiel mit 1 000 Euro Richtsatz (`wohnbedarf_viertel`) ist nur ein Beispiel.
* **Zwei Erwachsene mit einem Kind (`beispiel_zwei_erwachsene_ein_kind`):** Mit einem Richtsatz von 1 000 Euro (Parameter, kein
  Betrag der Verordnung) ergibt sich eine Summe von 1 610 Euro: 1 400 Euro für die beiden Erwachsenen und 210 Euro (21 v. H.) für
  das Kind.

## Nicht modelliert

* Der Richtsatz selbst (Betrag, Anpassung nach § 108f ASVG).
* Zuschläge für ältere Personen (Z 5), für Personen mit Behindertenpass (Z 6), für Maßnahmen des AMS (Z 7), die Deckelung
  nach § 13 (`LKT40018062`, Stand 22. Dezember 2026: 175 v. H. für die Geldleistungen der Volljährigen je Haushaltsgemeinschaft) und die Kürzungen nach § 11.
* Die Zuordnung zur Haushaltsgemeinschaft (§ 2 K-SHG) und die Unterscheidung „alleinstehend“ bei einer Person in einer
  Haushaltsgemeinschaft; das Modell nimmt die Zahl der Erwachsenen und Minderjährigen als gegeben an.
* Der Abzug bei Wohnbeihilfe (Abs 5 Satz 2) und die stationäre Abdeckung (Abs 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 K-SHG 2021 (Prozentsätze, Summe, Wohnbedarf) | `haushalt_steigt`, `prozent_werte`, `beispiel_zwei_erwachsene_ein_kind`

namespace AustrianLawLean.KtnSHG.Lebensunterhalt

/-- § 12 Abs 2 Z 1: alleinstehende oder alleinerziehende Person, in Prozent des Richtsatzes. -/
def alleinstehendPct : Nat := 100

/-- § 12 Abs 2 Z 2 lit a und b: Prozent für `n` volljährige Personen in einer Haushaltsgemeinschaft (je 70 für die ersten zwei,
    45 ab der dritten; Lesart). -/
def haushaltErwachsenPct : Nat → Nat
  | 0 => 0
  | 1 => 70
  | 2 => 140
  | n + 3 => 140 + 45 * (n + 1)

/-- § 12 Abs 2 Z 3: 21 v. H. je unterhaltsberechtigter minderjähriger Person in der Haushaltsgemeinschaft. -/
def minderjaehrigPct (k : Nat) : Nat := 21 * k

/-- § 12 Abs 2 Z 4 lit a bis d: Zuschlag für alleinerziehende Personen, je nach Zahl der minderjährigen Personen (12, 9, 6, dann 3 je
    weitere). -/
def alleinerziehendZuschlagPct : Nat → Nat
  | 0 => 0
  | 1 => 12
  | 2 => 21
  | 3 => 27
  | k + 4 => 27 + 3 * (k + 1)

/-- § 12 Abs 2 Z 1, Z 3 und Z 4: alleinerziehende Person mit `k` minderjährigen Personen. -/
def alleinerziehendPct (k : Nat) : Nat :=
  alleinstehendPct + minderjaehrigPct k + alleinerziehendZuschlagPct k

/-- Summe in Cent: Prozentsatz des Richtsatzes (in Cent); die Division rundet ab (Natürliche Zahlen). -/
def summe (richtsatz pct : Nat) : Nat := richtsatz * pct / 100

/-- § 12 Abs 5: Der Wohnbedarf ist 25 v. H. der Summe (in Cent). -/
def wohnbedarf (summeCent : Nat) : Nat := summeCent * 25 / 100

/-- Mehr erwachsene Personen im Haushalt: der Prozentsatz der Erwachsenen sinkt nie (schwach steigend, für jede Personenzahl `n`). -/
theorem haushalt_steigt (n : Nat) : haushaltErwachsenPct n ≤ haushaltErwachsenPct (n + 1) := by
  match n with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | n + 3 => show 140 + 45 * (n + 1) ≤ 140 + 45 * (n + 1 + 1); omega

/-- Zahlenbeispiel (kein Allsatz): Je Person sinkt der Anteil von zwei auf drei Erwachsene; drei Erwachsene zusammen (185 v. H.) bleiben
    unter dem Anderthalbfachen von zwei (140 v. H.), das heißt je Person 61,7 gegen 70 v. H. -/
theorem pro_kopf_drei_gegen_zwei : haushaltErwachsenPct 3 * 2 < haushaltErwachsenPct 2 * 3 := by
  decide

/-- Die Stufenwerte: Erwachsene 0, 70, 140, 185 v. H. (null bis drei); Zuschlag für Alleinerziehende 0, 12, 21, 27 v. H. -/
theorem prozent_werte :
    haushaltErwachsenPct 0 = 0 ∧ haushaltErwachsenPct 1 = 70 ∧ haushaltErwachsenPct 2 = 140 ∧ haushaltErwachsenPct 3 = 185 ∧
    alleinerziehendZuschlagPct 0 = 0 ∧ alleinerziehendZuschlagPct 1 = 12 ∧ alleinerziehendZuschlagPct 2 = 21 ∧
    alleinerziehendZuschlagPct 3 = 27 := by
  decide

/-- Bei gleichem Richtsatz sinkt die Summe in Cent nicht, wenn der Prozentsatz steigt (Monotonie von `summe` im Prozentsatz). -/
theorem summe_steigt (r a b : Nat) (h : a ≤ b) : summe r a ≤ summe r b := by
  unfold summe
  exact Nat.div_le_div_right (Nat.mul_le_mul_left r h)

/-- Der Zuschlag für alleinerziehende Personen sinkt mit der Zahl der Kinder nie (schwach steigend). -/
theorem zuschlag_steigt (k : Nat) :
    alleinerziehendZuschlagPct k ≤ alleinerziehendZuschlagPct (k + 1) := by
  match k with
  | 0 => decide
  | 1 => decide
  | 2 => decide
  | 3 => decide
  | k + 4 => show 27 + 3 * (k + 1) ≤ 27 + 3 * (k + 1 + 1); omega

/-- Allsatz: Der Wohnbedarf ist das abgerundete Viertel der Summe (§ 12 Abs 5, 25 v. H.). -/
theorem wohnbedarf_hoechstens_viertel (s : Nat) : wohnbedarf s * 4 ≤ s ∧ s < wohnbedarf s * 4 + 4 := by
  unfold wohnbedarf; omega

/-- Nicht aufgehende Rechnung: bei 101 Cent Summe sind 25 Cent Wohnbedarf, der Rest 76 Cent (Rundungsbeispiel). -/
theorem wohnbedarf_rundung : wohnbedarf 101 = 25 ∧ 101 - wohnbedarf 101 = 76 := by
  decide

/-- Der Wohnbedarf ist ein Viertel der Summe, der Lebensunterhalt der Rest (Beispiel mit 1 000 Euro Richtsatz, zwei Erwachsene). -/
theorem wohnbedarf_viertel :
    wohnbedarf (summe 100000 (haushaltErwachsenPct 2)) = 35000 ∧
    summe 100000 (haushaltErwachsenPct 2) - wohnbedarf (summe 100000 (haushaltErwachsenPct 2)) = 105000 := by
  decide

/-- Zwei Erwachsene mit einem Kind bei 1 000 Euro Richtsatz: 1 400 Euro und 210 Euro, zusammen 1 610 Euro. -/
theorem beispiel_zwei_erwachsene_ein_kind :
    summe 100000 (haushaltErwachsenPct 2) = 140000 ∧
    summe 100000 (minderjaehrigPct 1) = 21000 ∧
    summe 100000 (haushaltErwachsenPct 2 + minderjaehrigPct 1) = 161000 := by
  decide

/-- Alleinerziehende mit zwei Kindern: 100 + 42 + 21 = 163 v. H., bei 1 000 Euro Richtsatz 1 630 Euro. -/
theorem beispiel_alleinerziehend_zwei_kinder :
    alleinerziehendPct 2 = 163 ∧ summe 100000 (alleinerziehendPct 2) = 163000 := by
  decide

/-- Die Zuschläge für die dritte und weitere minderjährige Person: insgesamt 27 v. H. für drei Kinder, 30 für vier, 33 für fünf. -/
theorem zuschlag_drei_vier_fuenf :
    alleinerziehendZuschlagPct 3 = 27 ∧ alleinerziehendZuschlagPct 4 = 30 ∧ alleinerziehendZuschlagPct 5 = 33 := by
  decide

end AustrianLawLean.KtnSHG.Lebensunterhalt
