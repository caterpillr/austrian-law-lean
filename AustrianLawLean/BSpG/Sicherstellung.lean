/-!
# Bausparkassengesetz: Beleihungsgrenze, Ersatzsicherheiten und Zuteilungsmasse (§ 8 Abs 2 und 4, § 10 BSpG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993). § 8 BSpG (`NOR40137553`, in
Kraft seit 1. April 2012), § 10 BSpG (`NOR40068129`, in Kraft seit 1. September 2005).

Zitate:
* **§ 10 Abs 1 BSpG:** „Bauspardarlehen, Garantien gemäß § 2 Abs. 1 Z 5 und Zwischendarlehen, soweit diese nicht durch
  Abtretung von Rechten aus Bausparverträgen besichert werden, sowie Forderungen aus sonstigen Gelddarlehen gemäß § 2
  Abs. 1 Z 2 lit. b sind durch Einverleibung eines Pfandrechtes auf einer Liegenschaft zu sichern. Die Beleihung darf
  höchstens 80 vH des Verkehrswertes betragen.“
* **§ 10 Abs 2 BSpG:** „Die Bausparkasse kann von einer grundbücherlichen Besicherung gemäß Absatz 1 absehen, soweit
  ausreichende anderweitige Sicherheiten (Ersatzsicherheiten) gestellt werden.“
* **§ 10 Abs 3 Z 5 BSpG:** „Abtretung von Ansprüchen aus Lebensversicherungen bis zu 80 vH des Rückkaufwertes gegenüber einem
  zum Geschäftsbetrieb zugelassenen Versicherungsunternehmen eines Mitgliedstaates;“
* **§ 10 Abs 4 BSpG:** „Von einer Besicherung durch Pfandrechte oder Ersatzsicherheiten kann abgesehen werden, 1. bei
  Gewährung von Darlehen an den Bund, ein Land, eine Gemeinde oder an einen Mitgliedstaat oder 2. wenn wegen der geringen
  Höhe des Darlehens oder der Garantie gemäß § 2 Abs. 1 Z 5 eine Besicherung gemäß § 11 Abs. 2 Z 5 nicht erforderlich
  erscheint.“
* **§ 10 Abs 5 BSpG:** „Der Anteil von Darlehen und Garantien gemäß § 2 Abs. 1 Z 5, für die Ersatzsicherheiten nach Abs. 3
  Z 2, 3, 5, 7 bis 9 gestellt werden oder bei denen von einer Besicherung nach Abs. 4 Z 2 abgesehen wird, darf insgesamt 40
  vH des Gesamtbestandes der Darlehensforderungen gemäß § 2 Abs. 1 Z 1 und Z 2 lit. a und b zuzüglich der Garantien gemäß
  § 2 Abs. 1 Z 5 nicht übersteigen. Der Anteil von Darlehen und Garantien gemäß § 2 Abs. 1 Z 5, bei denen von einer
  Besicherung nach Abs. 4 Z 2 abgesehen wird, darf jedenfalls nicht mehr als 20 vH des Gesamtbestandes der
  Darlehensforderungen gemäß § 2 Abs. 1 Z 1 und Z 2 lit. a und b zuzüglich der Garantien gemäß § 2 Abs. 1 Z 5 betragen.“
* **§ 8 Abs 2 BSpG:** „Von den bereits zugeteilten, aber von Bausparern noch nicht in Anspruch genommenen Mitteln
  (Trägheitsreserve) dürfen bis zu 60 vH zur vorübergehenden Anlage in Zwischendarlehen verwendet werden.“
* **§ 8 Abs 4 BSpG:** „Soweit Bauspareinlagen die Bauspardarlehen übersteigen, sind sie im Sinne der Absätze 2 und 3 zu
  veranlagen. Ein aus dieser Zwischenveranlagung im Vergleich zu Bauspardarlehen erzielter Mehrertrag ist zu 70 vH einem Fonds
  zur bauspartechnischen Absicherung zuzuführen. Beträge, die zum Bilanzstichtag 3 vH der Bauspareinlagen übersteigen,
  können dem Fonds wieder entnommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BSpG"`, `"BSpG §7"` und `"Bausparkassengesetz"`, Gericht `Justiz`: kein Rechtssatz zu § 8 oder
§ 10 BSpG. Das Modul enthält deshalb keinen Rechtsprechungssatz; die Vorschriften sind Aufsichtsrecht und berühren den
einzelnen Bausparer nur mittelbar.

## Befunde

* **Beleihungsgrenze beidseitig** (`beleihung_grenze`): Bei einem Verkehrswert von 300 000 Euro darf das Pfandrecht
  höchstens 240 000 Euro sichern, ein Cent mehr nicht (`beleihung_grenze`); die Grenze ist ganzzahlig ohne Rundung
  gerechnet (`beleihungErlaubt` vergleicht 100 mal Darlehen mit 80 mal Verkehrswert).
* **Der 20-Prozent-Deckel verdrängt Ersatzsicherheiten** (`ersatz_rest_nach_deckel`): Nutzt eine Bausparkasse die Ausnahme
  „geringe Höhe“ (Abs 4 Z 2) bis zur Grenze von 20 vH aus, bleiben für Ersatzsicherheiten nach Abs 3 Z 2, 3, 5, 7 bis 9
  höchstens weitere 20 vH im Rahmen der 40 vH (unter der Lesart, dass beide Gruppen sich nicht überschneiden, siehe
  `Bestand`).
* **Nicht alle Ersatzsicherheiten zählen auf die Quote** (`zaehlt_auf_quote_gdw`): Nur Abs 3 Z 2, 3, 5 und 7 bis 9 stehen
  in Abs 5 Satz 1; Bankgarantien und Bürgschaften von Kreditinstituten (Z 1) und die Haftungsübernahme durch Bund, Land,
  Mitgliedstaat oder Gemeinde (Z 4, 6) sind nicht eingerechnet.
* **Fonds: nur der Überschuss über 3 vH ist entnehmbar** (`entnahme_grenze`): Bei Bauspareinlagen von 10 000 000 Euro ist
  300 000 Euro der Sockel. Bei einem Fonds von 350 000 Euro können 50 000 Euro entnommen werden, 50 000,01 Euro nicht.
* **Die Zuführung von 70 vH ist nur mit einer Rundung erfüllbar** (`zufuehrung_erfuellbar`, `zufuehrung_genau_nur_bei_zehntel`):
  Das Gesetz regelt die Rundung nicht. Das Modell liest „zu 70 vH“ als den auf einen Cent auf- oder abgerundeten Betrag
  (Lesart); exakt 70 vH ist in ganzen Cent nur bei einem durch zehn teilbaren Mehrertrag möglich.

## Nicht modelliert

* Die Prüfung, ob ein Pfandrecht tatsächlich einverleibt ist, die Bewertung des Verkehrswertes und der „Beleihungswert“
  (§ 3 Abs 2 Z 4); die Eigenmittelgrenze des § 2 Abs 1 Z 2 lit. b, die Regelung des § 8 Abs 1 und 3 (Anlageformen,
  Vorsorge) sowie die Verordnungsermächtigung des § 11 (Höchstbeträge, Großbausparverträge).
* Was „gering“ in Abs 4 Z 2 heißt (die Grenze setzt die FMA durch Verordnung nach § 11 Abs 2 Z 5; hier nicht abgefragt).
* Rundung bei Prozentwerten: Das Gesetz regelt sie nicht; das Modell vergleicht Cent-Beträge ohne Rundung und führt
  keinen gerundeten Wert ein.
* Die Rechtsfolgen eines Verstoßes (Aufsichtsmaßnahmen der FMA, Strafbestimmung des § 15).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BSpG.Sicherstellung

/-! ## § 10 Abs 1: Beleihungsgrenze -/

/-- **§ 10 Abs 1 Satz 2 BSpG:** Die Beleihung darf höchstens 80 vH des Verkehrswertes betragen. Beträge in Cent; verglichen wird
    ohne Rundung: `darlehen / verkehrswert ≤ 80 / 100`. -/
def beleihungErlaubt (darlehen verkehrswert : Nat) : Bool :=
  darlehen * 100 ≤ verkehrswert * 80

/-- Grenze beidseitig: Bei 300 000 Euro (30 000 000 Cent) Verkehrswert sind 240 000 Euro (24 000 000 Cent) erlaubt, ein Cent
    mehr nicht mehr. -/
theorem beleihung_grenze :
    beleihungErlaubt 24000000 30000000 = true ∧ beleihungErlaubt 24000001 30000000 = false := by decide

/-- **Monotonie:** Was bei einem Darlehen erlaubt ist, ist bei jedem kleineren Darlehen erlaubt. -/
theorem beleihung_monoton {d d' w : Nat} (h : d' ≤ d) (hd : beleihungErlaubt d w = true) :
    beleihungErlaubt d' w = true := by
  unfold beleihungErlaubt at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Bei einem Verkehrswert von null darf nichts beliehen werden, außer dem Darlehen null. -/
theorem beleihung_wert_null (d : Nat) : beleihungErlaubt d 0 = true ↔ d = 0 := by
  unfold beleihungErlaubt
  simp only [decide_eq_true_eq]
  omega

/-! ## § 10 Abs 3 und 5: Ersatzsicherheiten und Quote -/

/-- Die Ersatzsicherheiten des § 10 Abs 3 BSpG nach Ziffern: Z 1 Bankgarantien oder Bürgschaften von Kreditinstituten, Z 2
    Abtretung von Forderungen an Kreditinstitute, Z 3 Verpfändung amtlich notierter Teilschuldverschreibungen, Z 4
    Haftungsübernahme durch Bund, Land oder Mitgliedstaat, Z 5 Abtretung von Ansprüchen aus Lebensversicherungen, Z 6
    Haftungsübernahme durch eine Gemeinde, Z 7 Abtretung von Ansprüchen nach § 17 WGG, Z 8 Pfandrechte nach § 1422 ABGB, Z 9
    Abtretung von Baurechten und Superädifikaten. -/
inductive Ersatzsicherheit where
  /-- Die Ziffern 1 bis 9 des § 10 Abs 3 BSpG. -/
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9
  deriving DecidableEq, Repr

/-- **§ 10 Abs 5 Satz 1 BSpG:** Auf die Quote von 40 vH zählen nur Ersatzsicherheiten nach „Abs. 3 Z 2, 3, 5, 7 bis 9“. -/
def zaehltAufQuote : Ersatzsicherheit → Bool
  | .z2 | .z3 | .z5 | .z7 | .z8 | .z9 => true
  | .z1 | .z4 | .z6 => false

/-- Genau die Ziffern 2, 3, 5, 7, 8 und 9 zählen auf die Quote. -/
theorem zaehlt_auf_quote_gdw (e : Ersatzsicherheit) :
    zaehltAufQuote e = true ↔ (e = .z2 ∨ e = .z3 ∨ e = .z5 ∨ e = .z7 ∨ e = .z8 ∨ e = .z9) := by
  cases e <;> simp [zaehltAufQuote]

/-- **§ 10 Abs 3 Z 5 BSpG:** Die Abtretung von Ansprüchen aus Lebensversicherungen ist als Ersatzsicherheit bis zu 80 vH des
    Rückkaufwertes möglich. Cent; ohne Rundung. -/
def lebensversicherungDeckt (betrag rueckkaufwert : Nat) : Bool :=
  betrag * 100 ≤ rueckkaufwert * 80

/-- Grenze beidseitig: Rückkaufwert 10 000 Euro, 8 000 Euro sind gedeckt, ein Cent mehr nicht. -/
theorem lebensversicherung_grenze :
    lebensversicherungDeckt 800000 1000000 = true ∧ lebensversicherungDeckt 800001 1000000 = false := by decide

/-- Der Bestand einer Bausparkasse nach § 10 Abs 5 BSpG, alle Beträge in Cent. `gesamt` ist der Gesamtbestand der
    Darlehensforderungen nach § 2 Abs 1 Z 1 und Z 2 lit a und b zuzüglich der Garantien nach § 2 Abs 1 Z 5. `mitErsatz` sind
    Darlehen und Garantien mit Ersatzsicherheiten nach Abs 3 Z 2, 3, 5, 7 bis 9, `ohneBesicherung` die nach Abs 4 Z 2 ohne
    Besicherung gewährten. **Lesart:** Beide Gruppen sind überschneidungsfrei (ein Darlehen ist entweder mit Ersatzsicherheit
    besichert oder ohne Besicherung); der Wortlaut „oder“ in Satz 1 wird als Vereinigung beider Gruppen gelesen. -/
structure Bestand where
  /-- Gesamtbestand (Nenner der Quoten). -/
  gesamt : Nat
  /-- Anteil mit Ersatzsicherheiten nach Abs 3 Z 2, 3, 5, 7 bis 9. -/
  mitErsatz : Nat
  /-- Anteil ohne Besicherung nach Abs 4 Z 2. -/
  ohneBesicherung : Nat

/-- **§ 10 Abs 5 Satz 1 BSpG:** Beide Gruppen zusammen höchstens 40 vH des Gesamtbestandes. -/
def gesamtQuoteOk (b : Bestand) : Bool :=
  (b.mitErsatz + b.ohneBesicherung) * 100 ≤ b.gesamt * 40

/-- **§ 10 Abs 5 Satz 2 BSpG:** Die Gruppe ohne Besicherung höchstens 20 vH des Gesamtbestandes. -/
def ohneBesicherungQuoteOk (b : Bestand) : Bool :=
  b.ohneBesicherung * 100 ≤ b.gesamt * 20

/-- Beide Teile von Abs 5 erfüllt. -/
def quoteOk (b : Bestand) : Bool := gesamtQuoteOk b && ohneBesicherungQuoteOk b

/-- **Satz:** Nutzt eine Bausparkasse die Ausnahme „geringe Höhe“ voll aus (genau 20 vH), bleiben für die Ersatzsicherheiten, die
    auf die Quote zählen (Abs 3 Z 2, 3, 5, 7 bis 9, siehe `zaehltAufQuote`), höchstens weitere 20 vH. Ersatzsicherheiten nach Z 1,
    4 und 6 sind nicht eingerechnet. -/
theorem ersatz_rest_nach_deckel (b : Bestand) (h : quoteOk b = true) (hv : b.ohneBesicherung * 100 = b.gesamt * 20) :
    b.mitErsatz * 100 ≤ b.gesamt * 20 := by
  unfold quoteOk gesamtQuoteOk at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Nicht-Leerheit: Gesamtbestand 1 000 000 Euro, 100 000 Euro mit Ersatz, 200 000 Euro ohne Besicherung. Beides erlaubt. -/
example : quoteOk ⟨100000000, 10000000, 20000000⟩ = true := by decide

/-- Grenze beidseitig, Abs 5 Satz 2: 20 vH sind erlaubt, ein Cent mehr nicht. -/
theorem ohne_besicherung_grenze :
    ohneBesicherungQuoteOk ⟨100000000, 0, 20000000⟩ = true ∧
    ohneBesicherungQuoteOk ⟨100000000, 0, 20000001⟩ = false := by decide

/-- Grenze beidseitig, Abs 5 Satz 1: 40 vH sind erlaubt, ein Cent mehr nicht. -/
theorem gesamtquote_grenze :
    gesamtQuoteOk ⟨100000000, 20000000, 20000000⟩ = true ∧
    gesamtQuoteOk ⟨100000000, 20000001, 20000000⟩ = false := by decide

/-- Beispiel zu `ersatz_rest_nach_deckel`: 20 vH ohne Besicherung, 21 vH mit Ersatz verletzen Satz 1 (zusammen 41 vH). -/
example : quoteOk ⟨100000000, 21000000, 20000000⟩ = false := by decide

/-! ## § 8 Abs 2 und 4: Zuteilungsmasse und Fonds -/

/-- **§ 8 Abs 2 BSpG:** Von der Trägheitsreserve dürfen bis zu 60 vH in Zwischendarlehen angelegt werden (Cent, ohne Rundung). -/
def zwischendarlehenErlaubt (angelegt traegheitsreserve : Nat) : Bool :=
  angelegt * 100 ≤ traegheitsreserve * 60

/-- Grenze beidseitig: Bei einer Trägheitsreserve von 1 000 000 Euro sind 600 000 Euro erlaubt, ein Cent mehr nicht. -/
theorem zwischendarlehen_grenze :
    zwischendarlehenErlaubt 60000000 100000000 = true ∧ zwischendarlehenErlaubt 60000001 100000000 = false := by decide

/-- **§ 8 Abs 4 Satz 2 BSpG:** Der Mehrertrag ist „zu 70 vH“ dem Fonds zuzuführen. **Lesart:** „zu 70 vH“ heißt 70 vH, auf einen
    Cent genau: Der zugeführte Betrag weicht um weniger als einen Cent von 70 vH des Mehrertrags ab (also der auf- oder
    abgerundete Betrag). Das Gesetz regelt die Rundung nicht; die Lesart schließt weder die eine noch die andere Rundung aus. -/
def zufuehrungKorrekt (mehrertrag zufuehrung : Nat) : Bool :=
  zufuehrung * 100 ≤ mehrertrag * 70 + 99 && mehrertrag * 70 ≤ zufuehrung * 100 + 99

/-- Bei einem Mehrertrag von 1 000 Euro sind genau 700 Euro zuzuführen, ein Cent mehr oder weniger ist es nicht. -/
theorem zufuehrung_grenze :
    zufuehrungKorrekt 100000 70000 = true ∧ zufuehrungKorrekt 100000 70001 = false ∧
    zufuehrungKorrekt 100000 69999 = false := by decide

/-- Bei einem Mehrertrag von 1,01 Euro (70 vH sind 70,7 Cent) gelten 70 und 71 Cent, 69 und 72 Cent nicht. -/
theorem zufuehrung_gerundet :
    zufuehrungKorrekt 101 70 = true ∧ zufuehrungKorrekt 101 71 = true ∧ zufuehrungKorrekt 101 69 = false ∧
    zufuehrungKorrekt 101 72 = false := by decide

/-- **Satz:** Für jeden Mehrertrag gibt es einen zulässigen Betrag (abgerundet). -/
theorem zufuehrung_erfuellbar (m : Nat) : zufuehrungKorrekt m (m * 70 / 100) = true := by
  unfold zufuehrungKorrekt
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Exakt 70 vH in ganzen Cent (ohne Rundung) gibt es nur, wenn der Mehrertrag durch zehn teilbar ist; sonst ist keine
    Zuführung „genau“ 70 vH. -/
theorem zufuehrung_genau_nur_bei_zehntel (m z : Nat) (h : z * 100 = m * 70) : m % 10 = 0 := by
  omega

/-- **§ 8 Abs 4 Satz 3 BSpG:** Entnommen werden können „Beträge, die zum Bilanzstichtag 3 vH der Bauspareinlagen übersteigen“.
    **Lesart:** Der Betrag `entnahme` darf höchstens so groß sein, dass der Fonds danach noch mindestens 3 vH der Bauspareinlagen
    ausmacht (`fonds - entnahme ≥ 3 vH`). Die Entnahme null ist immer zulässig. -/
def entnahmeErlaubt (fonds einlagen entnahme : Nat) : Bool :=
  entnahme == 0 || entnahme * 100 + einlagen * 3 ≤ fonds * 100

/-- Grenze beidseitig: Bauspareinlagen 10 000 000 Euro (1 000 000 000 Cent), Fonds 350 000 Euro (35 000 000 Cent). Der Sockel
    ist 300 000 Euro (30 000 000 Cent): 50 000 Euro sind entnehmbar, ein Cent mehr nicht. -/
theorem entnahme_grenze :
    entnahmeErlaubt 35000000 1000000000 5000000 = true ∧ entnahmeErlaubt 35000000 1000000000 5000001 = false := by decide

/-- Liegt der Fonds unter dem Sockel von 3 vH der Bauspareinlagen, ist keine Entnahme außer null erlaubt. -/
theorem entnahme_unter_sockel (fonds einlagen e : Nat) (h : fonds * 100 < einlagen * 3) :
    entnahmeErlaubt fonds einlagen e = true ↔ e = 0 := by
  unfold entnahmeErlaubt
  simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq]
  omega

end AustrianLawLean.BSpG.Sicherstellung
