/-!
# Mindestkapitalanforderung: absolute Untergrenzen und Bedeckung (§§ 193, 194 VAG 2016)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Versicherungsaufsichtsgesetz 2016 (VAG 2016), Gesetzesnummer `20009095`: § 193 (`NOR40244523`), § 194 (`NOR40169115`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser zwei Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 193 Abs 1 VAG 2016:** „Versicherungs- und Rückversicherungsunternehmen haben anrechenbare Basiseigenmittel zur Bedeckung der Mindestkapitalanforderung zu halten.“
* **§ 193 Abs 2 VAG 2016:** „Diese hat folgende absolute Untergrenzen: 1. 2,7 Millionen Euro für Nicht-Lebensversicherungsunternehmen einschließlich firmeneigener Versicherungsunternehmen, es sei denn, dass alle oder einige der in Z 10 bis 15 der Anlage A aufgeführten Risiken gedeckt sind; in letzterem Fall beträgt die absolute Untergrenze mindestens 4 Millionen Euro, 2. 4 Millionen Euro für Lebensversicherungsunternehmen einschließlich firmeneigener Versicherungsunternehmen, 3. 3,9 Millionen Euro für Rückversicherungsunternehmen, ausgenommen firmeneigene Rückversicherungsunternehmen, für die eine Mindestkapitalanforderung von 1,3 Millionen Euro gilt und 4. die Summe der in Z 1 und 2 genannten Beträge für Kompositversicherungsunternehmen.“
* **§ 194 Abs 1 VAG 2016:** „Kompositversicherungsunternehmen haben unbeschadet von § 193 anrechenbare Basiseigenmittel zur Bedeckung der 1. fiktiven Lebensversicherungs-Mindestkapitalanforderung in Bezug auf ihre Lebensversicherungstätigkeit und der 2. fiktiven Nicht-Lebensversicherungs-Mindestkapitalanforderung in Bezug auf ihre Nicht-Lebensversicherungstätigkeit zu halten, wobei die fiktiven Mindestkapitalanforderungen nicht von der anderen Tätigkeit getragen werden dürfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `VAG.Grossrisiken` (anderer Teil des VAG), `UGB.Rechnungslegung`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "VAG 2016 §193"` und `"VAG 2016 §194"` beim OGH (`Justiz`) und beim VwGH; jeweils 0 Treffer, kein Rechtssatz. Es wird keine Rechtsprechung zitiert.

## Befunde

* **Absolute Untergrenzen (`untergrenze`):** 2,7 Millionen Euro für Nicht-Lebensversicherer, 4 Millionen Euro, wenn Risiken der Zweige 10 bis 15 der Anlage A gedeckt sind („alle oder einige“), 4 Millionen Euro für Lebensversicherer, 3,9 Millionen Euro für Rückversicherer (1,3 Millionen Euro für firmeneigene Rückversicherer) und die Summe der Beträge nach Z 1 und 2 für Kompositversicherer.
  **Lesart:** Für das Komposit nennt Z 4 „die Summe der in Z 1 und 2 genannten Beträge“; ob dabei bei Zweigen 10 bis 15 die 4 Millionen Euro der Z 1 (zweiter Halbsatz) einzusetzen sind, sagt der Wortlaut nicht. Das Modell setzt die Z 1 samt Halbsatz ein (`komposit_summe`); der Aufrufer kann mit dem Parameterwert „nein“ die niedrigere Lesart rechnen.
* **Mindestkapitalanforderung ist mindestens die Untergrenze (`mindestkapital`, `mindestkapital_ge_untergrenze`):** Die errechnete Mindestkapitalanforderung (nach der Durchführungsverordnung, vom Aufrufer geliefert) kann nicht unter die absolute Untergrenze fallen; das Modell nimmt das Größere von beiden.
* **Bedeckung (`bedeckung`):** Die anrechenbaren Basiseigenmittel müssen die Mindestkapitalanforderung bedecken. Das Ergebnis ist ein Typ mit vier Ausgängen: ausreichend, Gesamtmindestkapital nicht bedeckt, und beim Komposit zusätzlich die fiktive Lebens- oder Nicht-Lebens-Anforderung nicht bedeckt (§ 194 Abs 1); die Eigenmittel einer Tätigkeit dürfen nicht für die andere angerechnet werden (`komposit_getrennt`).
  Genau gleich ist bedeckt („zur Bedeckung … halten“, ≥).
* **Ausgewiesen:** `komposit_summe`, `mindestkapital_ge_untergrenze` und `komposit_getrennt` entfalten Definitionen; `mindestkapital_beispiele` sind Rechenbeispiele.

**Annahmen:** Beträge in Cent. Die errechnete Mindestkapitalanforderung, die fiktiven Anforderungen und die anrechenbaren Basiseigenmittel (je Tätigkeit beim Komposit) sind Angaben des Aufrufers. Ob die Eigenmittel anrechenbar sind (Klassen, Obergrenzen), prüft das Modell nicht.

## Nicht modelliert

* Die Berechnung der Mindestkapitalanforderung nach der Durchführungsverordnung (EU), die Grenzwerte des Art. 129 Abs. 3 der Richtlinie 2009/138/EG (prozentuell an der Solvenzkapitalanforderung), die vierteljährliche Berechnung und Meldung (§ 193 Abs 3), die Zuordnung der Basiseigenmittelbestandteile beim Komposit (§ 194 Abs 3), die Solvenzkapitalanforderung (§§ 175 ff.).
* Die Rechtsfolgen der Unterdeckung (Maßnahmen der FMA nach dem 11. Hauptstück), die Anpassung der Beträge durch die Europäische Kommission.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VAG.Mindestkapital

/-- Die Art des Unternehmens nach § 193 Abs 2. -/
inductive Unternehmensart where
  /-- Nicht-Lebensversicherungsunternehmen (auch firmeneigenes); der Bool-Parameter sagt, ob alle oder einige der Risiken der Zweige 10 bis 15 der Anlage A gedeckt sind. -/
  | nichtLeben (haftpflichtRisiken : Bool)
  /-- Lebensversicherungsunternehmen (auch firmeneigenes). -/
  | leben
  /-- Rückversicherungsunternehmen; `firmeneigen`: firmeneigenes Rückversicherungsunternehmen. -/
  | rueckversicherung (firmeneigen : Bool)
  /-- Kompositversicherungsunternehmen; Der Bool-Parameter wie bei `nichtLeben` für den Nicht-Lebensteil (**Lesart**, siehe Befunde). -/
  | komposit (haftpflichtRisiken : Bool)
  deriving DecidableEq, Repr

/-- Die absolute Untergrenze der Mindestkapitalanforderung in Cent (§ 193 Abs 2): 2,7 Millionen Euro, 4 Millionen Euro (Zweige 10 bis 15), 4 Millionen Euro (Leben), 3,9 Millionen Euro (Rückversicherung) oder 1,3 Millionen Euro (firmeneigene Rückversicherung); beim Komposit die Summe der Z 1 und 2. -/
def untergrenze : Unternehmensart → Nat
  | .nichtLeben h => if h then 400000000 else 270000000
  | .leben => 400000000
  | .rueckversicherung f => if f then 130000000 else 390000000
  | .komposit h => (if h then 400000000 else 270000000) + 400000000

/-- Die Mindestkapitalanforderung: das Größere aus der errechneten Anforderung und der absoluten Untergrenze (Cent). -/
def mindestkapital (art : Unternehmensart) (errechnetCent : Nat) : Nat := max errechnetCent (untergrenze art)

/-- Das Ergebnis der Bedeckungsprüfung nach §§ 193, 194. -/
inductive Bedeckung where
  /-- Die anrechenbaren Basiseigenmittel bedecken die Anforderung (beim Komposit auch beide fiktiven). -/
  | ausreichend
  /-- Die Mindestkapitalanforderung (insgesamt) ist nicht bedeckt. -/
  | gesamtNichtBedeckt
  /-- Komposit: die fiktive Lebensversicherungs-Anforderung ist durch die Lebenstätigkeit nicht bedeckt. -/
  | lebenNichtBedeckt
  /-- Komposit: die fiktive Nicht-Lebensversicherungs-Anforderung ist durch die Nicht-Lebenstätigkeit nicht bedeckt. -/
  | nichtLebenNichtBedeckt
  deriving DecidableEq, Repr

/-- Bedeckung außerhalb des Komposits: Die anrechenbaren Basiseigenmittel müssen die Mindestkapitalanforderung erreichen (mindestens gleich). -/
def bedeckung (art : Unternehmensart) (errechnetCent eigenmittelCent : Nat) : Bedeckung :=
  if mindestkapital art errechnetCent ≤ eigenmittelCent then .ausreichend else .gesamtNichtBedeckt

/-- Bedeckung beim Komposit nach § 194: Gesamt (§ 193) sowie getrennt für Lebens- und Nicht-Lebenstätigkeit; die Eigenmittel einer Tätigkeit dürfen nicht für die andere angerechnet werden. Prüfreihenfolge: gesamt, Leben, Nicht-Leben. -/
def bedeckungKomposit (haftpflichtRisiken : Bool) (errechnetCent fiktivLebenCent fiktivNichtLebenCent eigenmittelLebenCent eigenmittelNichtLebenCent : Nat) : Bedeckung :=
  if mindestkapital (.komposit haftpflichtRisiken) errechnetCent > eigenmittelLebenCent + eigenmittelNichtLebenCent then .gesamtNichtBedeckt
  else if fiktivLebenCent > eigenmittelLebenCent then .lebenNichtBedeckt
  else if fiktivNichtLebenCent > eigenmittelNichtLebenCent then .nichtLebenNichtBedeckt
  else .ausreichend

/-! ## Sätze -/

/-- Beim Komposit ist die Untergrenze die Summe der Beträge für Nicht-Leben und Leben (Lesart: Z 1 samt Halbsatz); ausgewiesen. -/
theorem komposit_summe (h : Bool) : untergrenze (.komposit h) = untergrenze (.nichtLeben h) + untergrenze .leben := by
  cases h <;> rfl

/-- Die Mindestkapitalanforderung ist nie kleiner als die absolute Untergrenze; ausgewiesen: entfaltet `mindestkapital`. -/
theorem mindestkapital_ge_untergrenze (art : Unternehmensart) (e : Nat) : untergrenze art ≤ mindestkapital art e := by
  unfold mindestkapital
  omega

/-- Die Mindestkapitalanforderung ist nie kleiner als die errechnete. -/
theorem mindestkapital_ge_errechnet (art : Unternehmensart) (e : Nat) : e ≤ mindestkapital art e := by
  unfold mindestkapital
  omega

/-- Beim Komposit zählen die Eigenmittel jeder Tätigkeit nur für die eigene fiktive Anforderung: Reichen die Eigenmittel der Lebenstätigkeit nicht für die fiktive Lebens-Anforderung, ist das Ergebnis nie `ausreichend`, auch wenn die Nicht-Lebenstätigkeit überschüssige Eigenmittel hat; ausgewiesen. -/
theorem komposit_getrennt (h : Bool) (e fl fn el en : Nat) (hl : el < fl) :
    bedeckungKomposit h e fl fn el en ≠ .ausreichend := by
  unfold bedeckungKomposit
  by_cases h1 : mindestkapital (.komposit h) e > el + en
  · simp [h1]
  · have h2 : fl > el := hl
    simp [h1, h2]

/-- Mit genau der Untergrenze als Eigenmittel (ohne Komposit) ist die Anforderung bedeckt; ein Cent weniger nicht. -/
theorem bedeckung_genau :
    bedeckung (.nichtLeben false) 0 270000000 = .ausreichend ∧ bedeckung (.nichtLeben false) 0 269999999 = .gesamtNichtBedeckt := by decide

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

theorem mindestkapital_beispiele :
    -- Untergrenzen
    untergrenze (.nichtLeben false) = 270000000 ∧ untergrenze (.nichtLeben true) = 400000000 ∧
    untergrenze .leben = 400000000 ∧ untergrenze (.rueckversicherung false) = 390000000 ∧
    untergrenze (.rueckversicherung true) = 130000000 ∧ untergrenze (.komposit false) = 670000000 ∧
    untergrenze (.komposit true) = 800000000 ∧
    -- errechnet unter der Untergrenze: Untergrenze gilt; darüber: errechnet
    mindestkapital .leben 100000000 = 400000000 ∧ mindestkapital .leben 900000000 = 900000000 ∧
    -- Bedeckung ohne Komposit
    bedeckung .leben 100000000 500000000 = .ausreichend ∧ bedeckung .leben 100000000 300000000 = .gesamtNichtBedeckt ∧
    -- Komposit: gesamt 6,7 Mio. Euro verlangt; Eigenmittel Leben 4,5 Mio. und Nicht-Leben 3 Mio. reichen; fiktiv Leben 5 Mio. nicht bedeckt
    bedeckungKomposit false 0 450000000 300000000 450000000 300000000 = .ausreichend ∧
    bedeckungKomposit false 0 500000000 300000000 450000000 300000000 = .lebenNichtBedeckt ∧
    bedeckungKomposit false 0 400000000 350000000 450000000 300000000 = .nichtLebenNichtBedeckt ∧
    bedeckungKomposit false 0 400000000 300000000 300000000 300000000 = .gesamtNichtBedeckt := by
  decide

end AustrianLawLean.VAG.Mindestkapital
