import AustrianLawLean.KommStG.Kommunalsteuer

/-!
# Kommunalsteuer: der Steuersatz des § 9 für jede Bemessungsgrundlage (Allaussagen)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027 (§ 9 `NOR40282828`); die Sätze zur Freigrenze gelten für die
Vorfassung `NOR40025065` (Lohnzahlungsmonate bis Dezember 2026, `jahr < 2027`). KommStG 1993 (Gesetzesnummer
`10004841`): § 2 (`NOR40105890`), § 5 (`NOR40259170`). Dieses Modul ändert `KommStG.Kommunalsteuer` nicht; es beweist, was dort für
einzelne Werte (`sprung_bei_1460`, `beispiel_4000`) oder nur als Abschätzung (`bis_1095_steuerfrei`)
steht, für jede Bemessungsgrundlage.

§ 9 KommStG: „Die Steuer beträgt 3% der Bemessungsgrundlage.“ Satz 2 der Vorfassung bis 31. Dezember 2026:
„Übersteigt bei einem Unternehmen die Bemessungsgrundlage im Kalendermonat nicht 1 460 Euro, wird von ihr 1 095 Euro
abgezogen.“

§ 5 Abs 1 Satz 1 KommStG: „Bemessungsgrundlage ist die Summe der Arbeitslöhne, die an die
Dienstnehmer der in der Gemeinde gelegenen Betriebsstätte gewährt worden sind, gleichgültig, ob die
Arbeitslöhne beim Empfänger der Einkommensteuer (Lohnsteuer) unterliegen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Der Rechtssatz VwGH 26.2.2004, 2000/15/0015 (ECLI:AT:VWGH:2004:2000150015.X04) zu § 9
steht im Kopf von `KommStG.Kommunalsteuer`; er betrifft die Rechtfertigung der Regelung, nicht ihre
Rechenform.

## Annahmen und Lesarten

* **Rundung (Lesart des Moduls `Kommunalsteuer`):** Die Steuer wird auf volle Cent abgerundet. § 9
  sagt nichts zur Rundung; die Sätze `steuer_null_gdw` und `steuer_ab_grenze_abgerundet` gelten für
  diese Lesart; bei einer anderen Rundung gelten die Zahlen 109 533 und die Ränder in
  `steuer_ab_grenze_abgerundet` nicht, und auch `aufteilung` hängt an der Abrundung (mit kaufmännischer Rundung
  übersteigt bei zweimal 146 050 Cent die Summe der Steuern, 87,64 Euro, die Steuer auf die Summe, 87,63 Euro). `steuer_luecke` gilt
  in beiden Lesarten.
* **Abzug von der Bemessungsgrundlage:** „von ihr“ in Satz 2 bezieht sich nach dem Satzbau auf die
  Bemessungsgrundlage aus Satz 1; die Steuer ist 3 % der geminderten Bemessungsgrundlage. Die
  Gegenprobe: Ein Abzug von 1 095 Euro von der Steuer ergäbe bei 1 100 Euro Bemessungsgrundlage
  ohne Untergrenze null einen negativen Betrag (`abzug_von_der_steuer_waere_negativ`); das spricht
  gegen diese Lesart, schließt sie aber nicht aus (ein Abzug bis null wäre denkbar).
* **Je Unternehmen:** Die Freigrenze gilt je Unternehmen („bei einem Unternehmen“); Eingabe ist die
  Bemessungsgrundlage eines Unternehmens im Kalendermonat. Ob mehrere Unternehmen derselben Person
  steuerlich getrennt zu behandeln sind, ist nicht modelliert (insbesondere kein § 22 BAO).

* **Rundung (Nachtrag nach Review):** Eine kaufmännische Rundung nach § 204 BAO (`Energieabgaben.Gemeinsam`) statt Abrundung würde die Grenze auf 1 095,16 Euro verschieben; das Modul folgt der Abrundung des Ausgangsmoduls als Lesart.
* `aufteilung` beweist nur den Fall zweier Unternehmen.

## Befunde

* **Bis 2026 steuerfrei bis 1 095,33 Euro, nicht nur bis 1 095 Euro (`steuer_null_gdw`):** Wegen der Rundung
  ist die Steuer genau bis 109 533 Cent null; `Kommunalsteuer.bis_1095_steuerfrei` nennt nur die
  Grenze des Abzugs. Das gilt im Modell mit Abrundung.
* **Der Sprung ist die ganze Lücke (`steuer_luecke`, `steuer_schritt`):** Es gibt keine
  Bemessungsgrundlage, deren Steuer zwischen 10,95 und 43,80 Euro liegt. Für jeden Cent mehr Lohn
  steigt die Steuer um höchstens einen Cent, außer von 1 460,00 auf 1 460,01 Euro (32,85 Euro mehr).
* **Oberhalb der Freigrenze ist es genau 3 % abgerundet (`steuer_ab_grenze_abgerundet`).**
* **Aufteilen auf zwei Unternehmen kann die Steuer senken, erhöht sie nie (`aufteilung`):** Die Summe der
  Steuern zweier Unternehmen ist höchstens die Steuer auf die zusammengerechneten Löhne; im Beispiel
  `aufteilung_beispiel` 21,90 Euro gegen 87,60 Euro. Ob eine solche Aufteilung anzuerkennen ist,
  entscheidet dieses Modul nicht.

## Nicht modelliert

* Betriebsstätte und Gemeinde (§§ 4, 7, 10), Ausnahmen der Bemessungsgrundlage (§ 5 Abs 2), das
  Gestellungsentgelt zu 70 % (§ 5 Abs 1 lit b), Fälligkeit und Selbstberechnung (§ 11).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 KommStG 1993 für alle Bemessungsgrundlagen | `steuer_null_gdw`, `steuer_luecke`, `aufteilung`

namespace AustrianLawLean.KommStG.Kommunalsteuer

/-- § 9 Satz 1 und 2 bis 2026: Die Steuer ist genau dann null, wenn die Bemessungsgrundlage höchstens
    109 533 Cent beträgt (Lesart: Abrundung auf volle Cent). Schärfer als `bis_1095_steuerfrei`. -/
theorem steuer_null_gdw (jahr b : Nat) (hj : jahr < 2027) : steuer jahr b = 0 ↔ b ≤ 109533 := by
  unfold steuer; split <;> (try split) <;> omega

example : steuer 2026 109533 = 0 ∧ steuer 2026 109534 = 1 := by decide

/-- Lücke der Wertetabelle bis 2026: Die Steuer liegt nie zwischen 1 095 und 4 380 Cent (§ 9 Satz 2 der Vorfassung,
    die Freigrenze springt von 10,95 auf 43,80 Euro). -/
theorem steuer_luecke (jahr b : Nat) (hj : jahr < 2027) : steuer jahr b ≤ 1095 ∨ 4380 ≤ steuer jahr b := by
  unfold steuer; split <;> (try split) <;> omega

example : steuer 2026 146000 = 1095 ∧ steuer 2026 146001 = 4380 ∧ steuer 2026 120000 = 315 := by decide

/-- Ein Cent mehr Bemessungsgrundlage erhöht die Steuer um höchstens einen Cent, ausgenommen (bis 2026) von
    146 000 auf 146 001 Cent. -/
theorem steuer_schritt (jahr b : Nat) (h : b ≠ 146000) : steuer jahr (b + 1) ≤ steuer jahr b + 1 := by
  unfold steuer; split
  · split <;> split <;> omega
  · omega

example : steuer 2026 146001 = steuer 2026 146000 + 3285 := by decide

/-- Oberhalb von 1 460 Euro (bis 2026) und ab 2027 überall ist die Steuer 3 % der Bemessungsgrundlage, auf volle Cent
    abgerundet (Lesart Abrundung): `100 * steuer ≤ 3 * b < 100 * steuer + 100`. -/
theorem steuer_ab_grenze_abgerundet (jahr b : Nat) (h : 146000 < b ∨ 2027 ≤ jahr) :
    100 * steuer jahr b ≤ 3 * b ∧ 3 * b < 100 * steuer jahr b + 100 := by
  unfold steuer; split
  · split <;> omega
  · omega

example : steuer 2026 333334 = 10000 ∧ steuer 2027 333333 = 9999 := by decide

/-- Gegen die Lesart ‚Abzug von der Steuer statt von der Bemessungsgrundlage‘ spricht: Bei einer
    Bemessungsgrundlage von 1 100 Euro wäre 3 % (33 Euro) kleiner als der Abzug von 1 095 Euro,
    ohne Untergrenze null also negativ. Ausgeschlossen ist sie damit nicht. -/
theorem abzug_von_der_steuer_waere_negativ : 110000 * 3 / 100 < 109500 := by decide

/-- Aufteilen auf zwei Unternehmen kann die Steuer nur senken: Die Summe der Einzelsteuern ist
    höchstens die Steuer auf die zusammengerechnete Bemessungsgrundlage. Bis 2026 wegen der Freigrenze je
    Unternehmen, ab 2027 nur noch wegen der Abrundung. Eine Folgerung aus `steuer` in der Lesart Abrundung (mit
    kaufmännischer Rundung gilt sie nicht, siehe Kopf); ob eine Aufteilung anzuerkennen ist, ist nicht modelliert. -/
theorem aufteilung (jahr a b : Nat) : steuer jahr a + steuer jahr b ≤ steuer jahr (a + b) := by
  unfold steuer; split
  · split <;> split <;> split <;> omega
  · omega

/-- Zwei Unternehmen mit je 1 460 Euro: 2026 zusammen 21,90 Euro, auf einen Betrag von 2 920 Euro
    zusammengerechnet 87,60 Euro; die Ungleichung in `aufteilung` ist also echt. 2027 sind es beide Male 87,60 Euro. -/
theorem aufteilung_beispiel : steuer 2026 146000 + steuer 2026 146000 = 2190 ∧ steuer 2026 292000 = 8760 ∧
    steuer 2027 146000 + steuer 2027 146000 = 8760 := by
  decide

/-- Die Bemessungsgrundlage ist nie größer als der Lohn (§ 5 Abs 1 Satz 1, § 2 lit a); ausgewiesen
    als Hilfssatz, der nur `bemessung` entfaltet. -/
theorem bemessung_le (p : Person) (lohn : Nat) : bemessung p lohn ≤ lohn := by
  unfold bemessung; split <;> omega

/-- Folgerung aus `steuer_monoton` und `bemessung_le`: Die Steuer auf die Bemessungsgrundlage ist nie
    höher als die Steuer auf den vollen Lohn. -/
theorem steuer_bemessung_le (jahr : Nat) (p : Person) (lohn : Nat) :
    steuer jahr (bemessung p lohn) ≤ steuer jahr lohn :=
  steuer_monoton jahr (bemessung_le p lohn)

example : steuer 2027 (bemessung .werkunternehmer 500000) = 0 ∧ steuer 2027 500000 = 15000 := by decide

end AustrianLawLean.KommStG.Kommunalsteuer
