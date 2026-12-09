/-!
# Professionelle Kunden und qualifizierte Anleger (§§ 66, 67 WAG 2018, § 1 Abs 1 Z 6 KMG 2019)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wertpapieraufsichtsgesetz 2018 (WAG 2018), Gesetzesnummer `20009943`: § 66 (`NOR40279200`), § 67 (`NOR40195463`).
Kapitalmarktgesetz 2019 (KMG 2019), Gesetzesnummer `20010729`: § 1 (`NOR40216513`, ab 1. 1. 2027 `NOR40276837` mit demselben Z 6). Eine kundgemachte künftige Fassung von §§ 66 und 67 WAG gibt es nicht.

Zitate:
* **§ 66 Abs 1 Satz 2 WAG 2018:** „Als professionelle Kunden gelten die in Abs. 2 genannten Rechtspersönlichkeiten sowie jene Kunden, die gemäß § 67 auf Antrag als professionelle Kunden behandelt werden.“
* **§ 66 Abs 2 Z 2 WAG 2018:** „andere als in Z 1 genannte große Unternehmen, die auf Unternehmensebene mindestens zwei der nachfolgenden Eigenschaften aufweisen: a) eine Bilanzsumme in der Höhe von mindestens 20 Millionen Euro,
  b) einen Nettoumsatz in der Höhe von mindestens 40 Millionen Euro, c) Eigenmittel in der Höhe von mindestens 2 Millionen Euro“
* **§ 66 Abs 4 WAG 2018:** „Für die Gewährung des höheren Schutzniveaus ist es erforderlich, dass der Rechtsträger und das antragstellende Unternehmen schriftlich vereinbaren, dass das Unternehmen im Sinne der geltenden
  Wohlverhaltensregeln nicht als professioneller Kunde behandelt wird.“
* **§ 67 Abs 2 WAG 2018:** „Die Einstufung und Behandlung eines Kunden im Sinne von Abs. 1 als professioneller Kunde ist nur zulässig, wenn 1. der Kunde dem Rechtsträger schriftlich mitteilt, dass er generell oder in Bezug auf eine bestimmte
  Wertpapierdienstleistung oder ein bestimmtes Wertpapiergeschäft oder in Bezug auf eine bestimmte Art von Geschäft oder Produkt als professioneller Kunde behandelt werden möchte; 2. der Rechtsträger den Kunden schriftlich klar darauf
  hinweist, welches Schutzniveau und welche Anlegerentschädigungsrechte er gegebenenfalls durch die Einstufung als professioneller Kunde verliert; 3. der Kunde schriftlich in einem vom jeweiligen Vertrag getrennten Dokument bestätigt,
  dass er sich der Folgen des Verlustes dieses Schutzniveaus bewusst ist; 4. der Rechtsträger sich durch eine angemessene Beurteilung des Sachverstands, der Erfahrungen und der Kenntnisse des Kunden davon vergewissert hat, […] und 5. auf Grund der
  Beurteilung gemäß Z 4 mindestens zwei der folgenden Kriterien erfüllt sind: a) Der Kunde hat an dem relevanten Markt innerhalb der letzten vier vorhergehenden Quartale durchschnittlich pro Quartal zehn Geschäfte von erheblichem Umfang getätigt,
  b) das Finanzinstrument-Portfolio des Kunden einschließlich seiner Bankguthaben übersteigt den Wert von 500 000 Euro, c) der Kunde ist oder war mindestens ein Jahr lang in einer beruflichen Position im Finanzsektor tätig, die Kenntnisse über die
  geplanten Geschäfte oder Dienstleistungen voraussetzt.“
* **§ 1 Abs 1 Z 6 KMG 2019:** „qualifizierter Anleger: ein professioneller Kunde gemäß § 66 oder § 67 des Wertpapieraufsichtsgesetzes 2018 – WAG 2018, BGBl. I Nr. 107/2017, oder eine geeignete Gegenpartei gemäß § 68 WAG 2018, sofern sie nicht eine Behandlung
  als nicht professionelle Kunden beantragt haben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `KMG.Prospektpflicht` (das Feld `nurQualifizierte` und `nichtQualifizierteJeStaat` dort setzt der Aufrufer mit `qualifizierterAnleger` hier), `WAG.Beratung`, `WAG.Kosten`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WAG 2018 §66"` und `"WAG 2018 §67"` beim OGH (`Justiz`), je 0 Treffer; zu § 66 und § 67 gibt es im RIS keinen Rechtssatz. Keine Rechtsprechung zu den Schwellen.

## Befunde

* **Zwei von drei bei Unternehmen (`gross_zwei_von_drei`, `gross_ein_kriterium_nicht`):** Ein Unternehmen ist kraft Gesetzes professioneller Kunde, wenn es mindestens zwei von drei Schwellen erreicht (Bilanzsumme 20 Millionen Euro, Nettoumsatz 40 Millionen Euro, Eigenmittel zwei Millionen Euro;
  „mindestens“, also auch genau die Schwelle). Eine Bilanzsumme von 25 Millionen Euro allein genügt nicht (`einstufung_beispiele`).
* **Auf Antrag braucht es alle Formalien und zwei von drei Kriterien (`antrag_braucht_zwei_kriterien`, `antrag_braucht_bestaetigung`):** Wer nicht kraft Gesetzes professionell ist, kann es nur durch Antrag werden, wenn Z 1 bis 4 erfüllt sind und mindestens zwei der drei Kriterien der Z 5
  (zehn Geschäfte je Quartal im Durchschnitt, Portfolio über 500 000 Euro, ein Jahr Berufserfahrung im Finanzsektor). Ein Portfolio von genau 500 000 Euro zählt nicht (`portfolio_genau_500000`, „übersteigt“).
* **Höheres Schutzniveau vor Einstufung (`hoeheres_schutzniveau_geht_vor`):** Hat ein Unternehmen nach Abs 4 schriftlich ein höheres Schutzniveau vereinbart, wird es nicht als professioneller Kunde behandelt und gilt nicht als qualifizierter Anleger (`hoeheres_schutzniveau_nicht_qualifiziert`).
* **Ausgewiesen:** `hoeheres_schutzniveau_geht_vor` entfaltet die Reihenfolge in `einstufung`; `qualifizierter_anleger_beispiele` sind Rechenbeispiele.

**Annahmen:** Alle Geldbeträge in Cent. Z 1 bis 4 des § 67 Abs 2 sind Angaben des Aufrufers (Schalter); ob die Beurteilung der Z 4 inhaltlich zum Ergebnis führt, ist nicht modelliert (der Schalter `beurteilungVergewissert` sagt nur, dass sich der Rechtsträger vergewissert hat).
Geschäfte von erheblichem Umfang und die berufliche Position im Finanzsektor sind unbestimmte Rechtsbegriffe; das Modell nimmt die Zahl der Geschäfte und die Berufserfahrung als gegeben. Nach § 66 Abs 1 Satz 2 gelten auch die Kunden, die nach § 67 auf Antrag so behandelt werden, als professionelle Kunden; das Modell folgt dem Wortlaut.

## Nicht modelliert

* Die Rechtspersönlichkeiten des § 66 Abs 2 Z 1, 3, 4, 5 sind nur als Schalter (`finanzakteur`, `staatOderZentralbank`, `institutionell`) abgebildet; ob ein Unternehmen zugelassen oder beaufsichtigt ist oder ein sonstiger institutioneller Anleger, prüft das Modell nicht.
* Die Einstufungsverfahren (§ 66 Abs 3: Hinweis an den Kunden; § 67 Abs 3: Leitlinien; Abs 4: Änderungsmitteilung), geeignete Gegenpartei (§ 68), Einstufung nach Dienstleistung oder Produkt, Rückstufung bei Wegfall der Voraussetzungen (§ 67 Abs 4).
* Der Verlust des Anlegerentschädigungsrechts durch die Einstufung (siehe `ESAEG.Anlegerentschaedigung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WAG.Kundeneinstufung

/-- Eins, wenn die Bedingung gilt, sonst null (zum Zählen der erfüllten Kriterien). -/
def zaehle (b : Bool) : Nat := if b then 1 else 0

/-- Ein Unternehmen mit den Kennzahlen des § 66 Abs 2 Z 2 (alle Angaben des Aufrufers, Cent). -/
structure Unternehmen where
  /-- Bilanzsumme in Cent. -/
  bilanzsummeCent : Nat
  /-- Nettoumsatz in Cent. -/
  nettoumsatzCent : Nat
  /-- Eigenmittel in Cent. -/
  eigenmittelCent : Nat
  deriving DecidableEq, Repr

/-- Zahl der erfüllten Eigenschaften des § 66 Abs 2 Z 2 lit a bis c (jeweils „mindestens“: 20 Millionen, 40 Millionen, 2 Millionen Euro). -/
def eigenschaften (u : Unternehmen) : Nat :=
  zaehle (decide (2000000000 ≤ u.bilanzsummeCent)) + zaehle (decide (4000000000 ≤ u.nettoumsatzCent)) + zaehle (decide (200000000 ≤ u.eigenmittelCent))

/-- Großes Unternehmen im Sinn des § 66 Abs 2 Z 2: mindestens zwei der drei Eigenschaften. -/
def gross (u : Unternehmen) : Bool := decide (2 ≤ eigenschaften u)

/-- Der Antrag eines Kunden auf Einstufung als professioneller Kunde (§ 67 Abs 1 und 2). Alle Felder sind Angaben des Aufrufers. -/
structure Antrag where
  /-- Z 1: Der Kunde teilt dem Rechtsträger schriftlich mit, dass er als professioneller Kunde behandelt werden möchte. -/
  schriftlicheMitteilung : Bool
  /-- Z 2: Der Rechtsträger weist den Kunden schriftlich klar auf den Verlust von Schutzniveau und Anlegerentschädigung hin. -/
  schriftlicherHinweis : Bool
  /-- Z 3: Der Kunde bestätigt schriftlich in einem vom Vertrag getrennten Dokument, dass er sich der Folgen bewusst ist. -/
  getrennteBestaetigung : Bool
  /-- Z 4: Der Rechtsträger hat sich durch eine angemessene Beurteilung von Sachverstand, Erfahrung und Kenntnissen des Kunden vergewissert. -/
  beurteilungVergewissert : Bool
  /-- Z 5 lit a: Durchschnittliche Zahl der Geschäfte von erheblichem Umfang je Quartal in den letzten vier vorhergehenden Quartalen. -/
  geschaefteJeQuartal : Nat
  /-- Z 5 lit b: Wert des Finanzinstrument-Portfolios einschließlich Bankguthaben, in Cent. -/
  portfolioCent : Nat
  /-- Z 5 lit c: Mindestens ein Jahr in einer beruflichen Position im Finanzsektor tätig, die Kenntnisse voraussetzt. -/
  berufFinanzsektor : Bool
  deriving DecidableEq, Repr

/-- Zahl der erfüllten Kriterien der Z 5: zehn Geschäfte je Quartal, Portfolio über 500 000 Euro (übersteigt), Berufserfahrung. -/
def kriterien (a : Antrag) : Nat :=
  zaehle (decide (10 ≤ a.geschaefteJeQuartal)) + zaehle (decide (50000000 < a.portfolioCent)) + zaehle a.berufFinanzsektor

/-- Der Antrag ist zulässig, wenn Z 1 bis 4 erfüllt sind und mindestens zwei Kriterien der Z 5 (§ 67 Abs 2). -/
def antragZulaessig (a : Antrag) : Bool :=
  a.schriftlicheMitteilung && a.schriftlicherHinweis && a.getrennteBestaetigung && a.beurteilungVergewissert && decide (2 ≤ kriterien a)

/-- Ein Kunde. Alle Felder sind Angaben des Aufrufers. -/
structure Kunde where
  /-- § 66 Abs 2 Z 1: Zugelassen oder beaufsichtigt (Kreditinstitut, Wertpapierfirma, Versicherung, Fonds und so weiter). -/
  finanzakteur : Bool
  /-- § 66 Abs 2 Z 3 und 4: Staat, Land, Zentralbank, internationale Einrichtung. -/
  staatOderZentralbank : Bool
  /-- § 66 Abs 2 Z 5: anderer institutioneller Anleger, dessen Haupttätigkeit die Anlage in Finanzinstrumenten ist. -/
  institutionell : Bool
  /-- § 66 Abs 2 Z 2: Kennzahlen eines Unternehmens, falls es eines ist. -/
  unternehmen : Option Unternehmen
  /-- § 66 Abs 4: Die schriftliche Vereinbarung über ein höheres Schutzniveau besteht. -/
  hoehererSchutzVereinbart : Bool
  /-- § 67: Antrag auf Behandlung als professioneller Kunde, falls gestellt. -/
  antrag : Option Antrag
  deriving DecidableEq, Repr

/-- Wie wird der Kunde behandelt? Ehrlicher Ergebnistyp: Kein professioneller Kunde ist kein Urteil über andere Schutzstufen (zum Beispiel geeignete Gegenpartei), die das Modell nicht abbildet. -/
inductive Einstufung where
  /-- § 66 Abs 2: professioneller Kunde kraft Gesetzes. -/
  | professionellKraftGesetz
  /-- § 67: professioneller Kunde auf Antrag, alle Voraussetzungen erfüllt. -/
  | professionellAufAntrag
  /-- § 66 Abs 4: Das höhere Schutzniveau wurde vereinbart; nicht als professioneller Kunde behandelt. -/
  | hoeheresSchutzniveau
  /-- Weder kraft Gesetzes noch auf zulässigen Antrag professioneller Kunde. -/
  | keinProfessioneller
  deriving DecidableEq, Repr

/-- Zählt der Kunde zu den Rechtspersönlichkeiten des § 66 Abs 2 (Z 1 bis 5)? -/
def kraftGesetz (k : Kunde) : Bool :=
  k.finanzakteur || k.staatOderZentralbank || k.institutionell ||
    (match k.unternehmen with
     | some u => gross u
     | none => false)

/-- Einstufung nach §§ 66 und 67 WAG 2018. -/
def einstufung (k : Kunde) : Einstufung :=
  if kraftGesetz k then
    (if k.hoehererSchutzVereinbart then .hoeheresSchutzniveau else .professionellKraftGesetz)
  else
    match k.antrag with
    | some a => if antragZulaessig a then .professionellAufAntrag else .keinProfessioneller
    | none => .keinProfessioneller

/-- Wird der Kunde als professioneller Kunde im Sinn des § 66 behandelt (kraft Gesetzes oder auf Antrag, § 66 Abs 1 Satz 2)? -/
def istProfessionell : Einstufung → Bool
  | .professionellKraftGesetz => true
  | .professionellAufAntrag => true
  | .hoeheresSchutzniveau => false
  | .keinProfessioneller => false

/-- Qualifizierter Anleger nach § 1 Abs 1 Z 6 KMG 2019: professioneller Kunde nach § 66 oder § 67 oder geeignete Gegenpartei nach § 68, sofern er nicht die Behandlung als nicht professioneller Kunde beantragt hat.
    Die Angaben zur geeigneten Gegenpartei und zum Antrag auf Behandlung als nicht professioneller Kunde (die beiden Bool-Parameter) macht der Aufrufer. -/
def qualifizierterAnleger (e : Einstufung) (geeigneteGegenpartei beantragtNichtProfessionell : Bool) : Bool :=
  (istProfessionell e || geeigneteGegenpartei) && !beantragtNichtProfessionell

/-! ## Sätze -/

/-- Ein Unternehmen mit genau den Schwellen bei Bilanzsumme und Umsatz ist groß; mit nur einem Kriterium nicht („mindestens zwei“). -/
theorem gross_zwei_von_drei : gross ⟨2000000000, 4000000000, 0⟩ = true ∧ gross ⟨2500000000, 100, 100⟩ = false := by decide

/-- Eine Bilanzsumme knapp unter 20 Millionen Euro und ein Nettoumsatz knapp unter 40 Millionen Euro machen mit zwei Millionen Euro Eigenmittel allein kein großes Unternehmen. -/
theorem gross_ein_kriterium_nicht : gross ⟨1999999999, 3999999999, 200000000⟩ = false := by decide

/-- Das höhere Schutzniveau geht vor: Hat ein Unternehmen nach § 66 Abs 4 vereinbart, nicht als professioneller Kunde behandelt zu werden, wird es nicht so behandelt, auch wenn es kraft Gesetzes professionell wäre;
    ausgewiesen: entfaltet `einstufung`. -/
theorem hoeheres_schutzniveau_geht_vor (k : Kunde) (hk : kraftGesetz k = true) (hv : k.hoehererSchutzVereinbart = true) :
    einstufung k = .hoeheresSchutzniveau := by
  unfold einstufung
  simp [hk, hv]

/-- Mit höherem Schutzniveau ist der Kunde kein qualifizierter Anleger (ohne geeignete Gegenpartei). -/
theorem hoeheres_schutzniveau_nicht_qualifiziert (b : Bool) :
    qualifizierterAnleger .hoeheresSchutzniveau false b = false := by
  cases b <;> rfl

/-- Weniger als zwei Kriterien der Z 5: Der Antrag ist nie zulässig. -/
theorem antrag_braucht_zwei_kriterien (a : Antrag) (h : kriterien a < 2) : antragZulaessig a = false := by
  unfold antragZulaessig
  have : ¬ (2 ≤ kriterien a) := by omega
  simp [this]

/-- Ohne die getrennte Bestätigung des Kunden (Z 3) ist der Antrag nie zulässig, auch mit allen drei Kriterien. -/
theorem antrag_braucht_bestaetigung (a : Antrag) (h : a.getrennteBestaetigung = false) : antragZulaessig a = false := by
  unfold antragZulaessig
  simp [h]

/-- Ein Portfolio von genau 500 000 Euro zählt nicht als Kriterium („übersteigt den Wert von 500 000 Euro“); bei 500 000,01 Euro zählt es. -/
theorem portfolio_genau_500000 :
    kriterien ⟨true, true, true, true, 0, 50000000, false⟩ = 0 ∧ kriterien ⟨true, true, true, true, 0, 50000001, false⟩ = 1 := by decide

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang von `einstufung` wird erreicht -/

/-- Ein Kunde ohne besondere Eigenschaften. -/
def kunde0 : Kunde := ⟨false, false, false, none, false, none⟩

/-- Ein vollständiger zulässiger Antrag: 12 Geschäfte je Quartal, Portfolio 600 000 Euro, keine Berufserfahrung. -/
def antragOk : Antrag := ⟨true, true, true, true, 12, 60000000, false⟩

theorem einstufung_beispiele :
    einstufung { kunde0 with finanzakteur := true } = .professionellKraftGesetz ∧
    einstufung { kunde0 with unternehmen := some ⟨2500000000, 100, 100⟩ } = .keinProfessioneller ∧
    einstufung { kunde0 with unternehmen := some ⟨2500000000, 4500000000, 0⟩ } = .professionellKraftGesetz ∧
    einstufung { kunde0 with antrag := some antragOk } = .professionellAufAntrag ∧
    einstufung { kunde0 with antrag := some { antragOk with getrennteBestaetigung := false } } = .keinProfessioneller ∧
    einstufung { kunde0 with antrag := some { antragOk with portfolioCent := 50000000 } } = .keinProfessioneller ∧
    einstufung { kunde0 with antrag := some { antragOk with portfolioCent := 50000000, berufFinanzsektor := true } } = .professionellAufAntrag ∧
    einstufung { kunde0 with finanzakteur := true, hoehererSchutzVereinbart := true } = .hoeheresSchutzniveau := by
  decide

theorem qualifizierter_anleger_beispiele :
    qualifizierterAnleger .professionellKraftGesetz false false = true ∧
    qualifizierterAnleger .professionellAufAntrag false false = true ∧
    qualifizierterAnleger .keinProfessioneller false false = false ∧
    qualifizierterAnleger .keinProfessioneller true false = true ∧
    qualifizierterAnleger .professionellKraftGesetz false true = false := by
  decide

end AustrianLawLean.WAG.Kundeneinstufung
