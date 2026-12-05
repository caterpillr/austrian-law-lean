import AustrianLawLean.IO.Insolvenzgruende
import AustrianLawLean.URG.Reorganisation

/-!
# Die GmbH in der Krise: Zahlungsverbot und Verlust des halben Stammkapitals (§ 25 Abs 3 Z 2, § 36 Abs 2 GmbHG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. GmbHG § 25 (`NOR40173820`), § 36 (`NOR40152069`).

Zitate:
* **§ 25 Abs 2 GmbHG:** „Geschäftsführer, die ihre Obliegenheiten verletzen, haften der Gesellschaft zur
  ungeteilten Hand für den daraus entstandenen Schaden.“
* **§ 25 Abs 3 Z 2 GmbHG:** „Insbesondere sind sie zum Ersatze verpflichtet, wenn“ […] „2. nach dem
  Zeitpunkte, in dem sie die Eröffnung des Insolvenzverfahrens zu begehren verpflichtet waren, Zahlungen
  geleistet werden.“
* **§ 36 Abs 2 GmbHG:** „Die Versammlung ist, soweit nicht eine Beschlussfassung außerhalb derselben
  zulässig ist, mindestens jährlich einmal und außer den im Gesetz oder im Gesellschaftsvertrag
  ausdrücklich bestimmten Fällen immer dann einzuberufen, wenn es das Interesse der Gesellschaft
  erfordert. Dies hat insbesondere ohne Verzug dann zu geschehen wenn sich ergibt, dass die Hälfte des
  Stammkapitals verloren gegangen ist oder die Eigenmittelquote (§ 23 URG) weniger als acht vom Hundert
  und die fiktive Schuldentilgungsdauer (§ 24 URG) mehr als 15 Jahre beträgt. In diesen Fällen haben die
  Geschäftsführer die von der Versammlung gefassten Beschlüsse dem Firmenbuchgericht mitzuteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Spannungen

### Das Zahlungsverbot beginnt mit der materiellen Insolvenz, nicht erst mit Ablauf der Antragsfrist
**Art:** Höchstgericht

**Wortlaut:** § 25 Abs 3 Z 2 GmbHG: „2. nach dem Zeitpunkte, in dem sie die Eröffnung des Insolvenzverfahrens zu begehren verpflichtet waren, Zahlungen geleistet werden.“ (`NOR40173820`)

**Rechtsprechung:** OGH RS0131905 (ECLI:AT:OGH0002:2017:RS0131905): „Sowohl bei der AG als auch bei der GmbH beginnt das Zahlungsverbot grundsätzlich mit dem Eintritt der materiellen Insolvenz und nicht unter Umständen erst 60 Tage nach Eintritt der Zahlungsunfähigkeit oder Überschuldung.“ Die Ausnahme sorgfaltsgemäßer Zahlungen (RS0131906) steht im Gesetz nicht.

**Modell:** Folgt der Rechtsprechung (`zahlungErsatzpflichtig`, Parameter `ausnahme` für RS0131906). Der Unterschied am Beispiel: `zahlung_in_der_frist` (Zahlung am 10. Tag: `zahlungErsatzpflichtig 0 10 false = true`, `zahlungErsatzpflichtigWortlaut 0 10 false = false`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "GmbHG §25 Abs3"` und `"GmbHG §36"`, Gericht `Justiz`.
* **OGH RS0131905** (ECLI:AT:OGH0002:2017:RS0131905), im Wortlaut: „Sowohl bei der AG als auch bei der GmbH
  beginnt das Zahlungsverbot grundsätzlich mit dem Eintritt der materiellen Insolvenz und nicht unter
  Umständen erst 60 Tage nach Eintritt der Zahlungsunfähigkeit oder Überschuldung.“
* **OGH RS0131906** (ECLI:AT:OGH0002:2017:RS0131906): Der Ausnahmezustand des § 84 Abs 3 Z 6 AktG (Zahlungen,
  die auch nach Eintritt der materiellen Insolvenz mit der Sorgfalt eines ordentlichen und gewissenhaften
  Geschäftsleiters vereinbar sind) ist im GmbH-Recht analog anzuwenden. Im Wortlaut: „Darunter fallen
  zum Beispiel Zahlungen an ohnehin voll zu befriedigende Aus- oder Absonderungs- oder
  Aufrechnungsberechtigte“ […] „oder Zahlungen innerhalb der Antragsfrist (§ 69 IO), die zur
  Unternehmensfortführung notwendig sind“. Das Modell fasst das als Parameter `ausnahme`.
* **OGH RS0059751** (ECLI:AT:OGH0002:1972:RS0059751), im Wortlaut: „Die Ersatzpflicht des Geschäftsführers
  nach § 25 Abs 3 Z 2 GmbHG bezieht sich nicht nur auf Zahlungen an die Gesellschafter, sondern auf alle
  Zahlungen, also insbesondere auch auf solche an Gesellschaftsgläubiger.“ Und: „Der Schaden der
  Gesellschaft verringert sich allerdings um diejenige Quote, die der vom Geschäftsführer
  unstatthafterweise befriedigte Gläubiger im Konkurs erhalten hätte.“
* **OGH RS0059697** (ECLI:AT:OGH0002:1986:RS0059697), im Wortlaut: „Wenn die Hälfte des Stammkapitals
  verloren gegangen ist, hat die Generalversammlung über die wegen drohender Insolvenz zu treffenden
  Maßnahmen zu beschließen.“

## Befunde

* **Das Zahlungsverbot beginnt früher als die Frist (`zahlung_in_der_frist`):** Nach dem Wortlaut des
  § 25 Abs 3 Z 2 („nach dem Zeitpunkte, in dem sie … zu begehren verpflichtet waren“) und der Antragsfrist
  des § 69 Abs 2 IO könnte man Zahlungen binnen 60 Tagen für frei halten. Nach OGH RS0131905 beginnt das
  Zahlungsverbot mit dem Eintritt der materiellen Insolvenz; eine Zahlung am 10. Tag ist im Modell
  ersatzpflichtig, außer sie fällt unter die Ausnahme des RS0131906. Nach der Wortlaut-Lesart
  (`zahlungErsatzpflichtigWortlaut`) gäbe es innerhalb der Frist dagegen keine Ersatzpflicht.
* **Rechtsprechung nie milder als die Wortlaut-Lesart (`wortlaut_impliziert_rechtsprechung`):** Was nach der
  Wortlaut-Lesart ersatzpflichtig ist, ist es nach der Rechtsprechung auch, solange die Ausnahme nicht
  greift.
* **Schaden mindert sich um die Quote (`schaden_le_zahlung`, `beispiele_schaden`):** Von der gezahlten
  Summe ist die Quote abzuziehen, die der Gläubiger im Konkurs bekommen hätte; der Schaden ist nie größer
  als die Zahlung.
* **Verlust der Hälfte des Stammkapitals (`einberufung_beispiele`, `einberufung_monoton`):** Die
  Gesellschafterversammlung ist ohne Verzug einzuberufen, wenn das Eigenkapital höchstens die Hälfte des
  Stammkapitals beträgt oder die URG-Kennzahlen erfüllt sind; sinkt das Eigenkapital weiter, bleibt die
  Pflicht bestehen.

**Annahmen:** (1) Dass „die Hälfte des Stammkapitals verloren gegangen ist“, heißt im Modell: das Eigenkapital der
Bilanz beträgt höchstens die Hälfte des Stammkapitals (`2 · Eigenkapital ≤ Stammkapital`). Das Gesetz
sagt nicht, nach welcher Rechnung („es ergibt sich“); es handelt sich um eine Lesart ohne
Rechtsprechung (abgefragt: RS0059697 trifft nur die Folge). (2) Zeitpunkte in Tagen. „Nach dem Zeitpunkt“ heißt
„an einem späteren Tag“; die Tageszählung innerhalb eines Tages ist nicht modelliert. (3) Geldbeträge
in Cent, Quoten in Promille, die Quote wird beim Abzug abgerundet, der Schaden damit aufgerundet.

## Nicht modelliert

* Die Zahlungen im Einzelnen (welche sorgfaltsgemäß sind), Beweislast, Verschulden, subsidiäre Haftung
  gegenüber dem Zahlungsempfänger und Anfechtung, Durchsetzung durch den Insolvenzverwalter,
  Haftung gegenüber Gläubigern (Insolvenzverschleppung, siehe `Insolvenzgruende`), Verzicht und
  Verjährung (§ 25 Abs 6 und 7), Haftung nach § 25 Abs 3 Z 1 (siehe `GmbHG/Organe`).
* Die Einberufung selbst (Form, Frist: § 38 GmbHG), die Mitteilung an das Firmenbuch und der Inhalt der
  Beschlüsse.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IO.InsolvenzGmbH

open AustrianLawLean.URG.Reorganisation

/-! ## Zahlungsverbot (§ 25 Abs 3 Z 2 GmbHG) -/

/-- § 25 Abs 3 Z 2 GmbHG mit OGH RS0131905 und RS0131906: Eine Zahlung ist ersatzpflichtig, wenn sie
    nach Eintritt der materiellen Insolvenz (Tag `eintrittTag`) geleistet wird (`zahlungTag`) und nicht
    unter die Ausnahme der sorgfaltsgemäßen Zahlungen fällt. -/
def zahlungErsatzpflichtig (eintrittTag zahlungTag : Nat) (ausnahme : Bool) : Bool :=
  decide (eintrittTag < zahlungTag) && !ausnahme

/-- Wortlaut-Lesart des § 25 Abs 3 Z 2 GmbHG: erst nach Ablauf der Antragsfrist des § 69 Abs 2 IO
    (60 Tage, 120 Tage bei einer Naturkatastrophe) „zu begehren verpflichtet“. Das widerspricht dem OGH
    (RS0131905) und dient nur dem Vergleich. -/
def zahlungErsatzpflichtigWortlaut (eintrittTag zahlungTag : Nat) (katastrophe : Bool) : Bool :=
  decide (eintrittTag + Insolvenzgruende.hoechstfristTage katastrophe < zahlungTag)

/-- Befund: Zahlung am 10. Tag nach Eintritt: nach der Rechtsprechung ersatzpflichtig, nach der
    Wortlaut-Lesart nicht; nach der Frist beide; mit der Ausnahme nach RS0131906 nie; vor dem Eintritt
    nie. -/
theorem zahlung_in_der_frist :
    zahlungErsatzpflichtig 0 10 false = true ∧ zahlungErsatzpflichtigWortlaut 0 10 false = false ∧
    zahlungErsatzpflichtig 0 61 false = true ∧ zahlungErsatzpflichtigWortlaut 0 61 false = true ∧
    zahlungErsatzpflichtig 0 10 true = false ∧ zahlungErsatzpflichtig 5 5 false = false ∧
    zahlungErsatzpflichtig 5 3 false = false := by
  decide

/-- Befund: Ohne Ausnahme ist alles, was nach der Wortlaut-Lesart ersatzpflichtig ist, es auch nach der
    Rechtsprechung. -/
theorem wortlaut_impliziert_rechtsprechung (e z : Nat) (k : Bool)
    (h : zahlungErsatzpflichtigWortlaut e z k = true) : zahlungErsatzpflichtig e z false = true := by
  unfold zahlungErsatzpflichtigWortlaut at h
  unfold zahlungErsatzpflichtig
  simp only [decide_eq_true_eq] at h ⊢
  cases k <;> simp_all [Insolvenzgruende.hoechstfristTage] <;> omega

/-- OGH RS0059751: Der Schaden der Gesellschaft aus einer unzulässigen Zahlung (in Cent) ist die Zahlung
    abzüglich der Quote (Promille), die der Gläubiger im Konkurs erhalten hätte. -/
def schaden (zahlung quotePromille : Nat) : Nat := zahlung - zahlung * quotePromille / 1000

/-- Befund: Der Schaden ist nie größer als die Zahlung. -/
theorem schaden_le_zahlung (z q : Nat) : schaden z q ≤ z := by
  unfold schaden; omega

/-- Beispiele: Zahlung 4 000 Euro bei 20 % Quote ergeben 3 200 Euro Schaden; bei 0 % Quote den vollen
    Betrag; bei 100 % Quote keinen. -/
theorem beispiele_schaden :
    schaden 400000 200 = 320000 ∧ schaden 400000 0 = 400000 ∧ schaden 400000 1000 = 0 := by
  decide

/-! ## Einberufung bei Verlust des halben Stammkapitals (§ 36 Abs 2 GmbHG) -/

/-- Die Hälfte des Stammkapitals ist verloren gegangen: Eigenkapital höchstens die Hälfte des
    Stammkapitals (Annahme 1). Beträge in Cent, das Eigenkapital kann negativ sein. -/
def haelfteVerloren (eigenkapital : Int) (stammkapital : Nat) : Bool :=
  decide (2 * eigenkapital ≤ (stammkapital : Int))

/-- § 36 Abs 2 Satz 2 GmbHG: Die Versammlung ist ohne Verzug einzuberufen, wenn die Hälfte des
    Stammkapitals verloren gegangen ist oder die Eigenmittelquote unter 8 % und die fiktive
    Schuldentilgungsdauer über 15 Jahre liegt (Kennzahlen nach §§ 23, 24 URG). -/
def einberufungOhneVerzug (stammkapital : Nat) (k : Kennzahlen) : Bool :=
  haelfteVerloren k.eigenkapital stammkapital || vermutungReorganisationsbedarf k

/-- Beispiele (Stammkapital 10 000 Euro): Eigenkapital 5 000 Euro ist genau die Hälfte: einzuberufen;
    5 000,01 Euro nicht (bei gesunden Kennzahlen); der Krisenabschluss ist einzuberufen, der gesunde nicht. -/
theorem einberufung_beispiele :
    haelfteVerloren 500000 1000000 = true ∧ haelfteVerloren 500001 1000000 = false ∧
    haelfteVerloren (-300000) 1000000 = true ∧
    einberufungOhneVerzug 1000000 krise = true ∧ einberufungOhneVerzug 1000000 gesund = false ∧
    einberufungOhneVerzug 1000000 { gesund with eigenkapital := 400000 } = true := by
  decide

/-- Befund: Sinkt das Eigenkapital weiter, bleibt die Pflicht zur Einberufung wegen des Verlusts des
    halben Stammkapitals bestehen. -/
theorem einberufung_monoton (e e' : Int) (s : Nat) (h : e' ≤ e) (hv : haelfteVerloren e s = true) :
    haelfteVerloren e' s = true := by
  unfold haelfteVerloren at *
  simp only [decide_eq_true_eq] at *
  omega

end AustrianLawLean.IO.InsolvenzGmbH
