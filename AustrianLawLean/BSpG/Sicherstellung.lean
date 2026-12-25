import AustrianLawLean.Grundlagen.Wertung

/-!
# Bausparkassengesetz: Beleihungsgrenze, Ersatzsicherheiten, Zuteilungsmasse, Trägheitsreserve und Fonds (§ 8 Abs 1, 2 und 4, § 10 BSpG)

Fassung: RIS, geltende Fassung am 16. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993). § 8 BSpG (`NOR40137553`, in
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
* **§ 8 Abs 1 BSpG:** „Die Spar- und Tilgungszahlungen der Bausparer sind für das Bauspargeschäft, vor allem zur angemessenen Verkürzung der
  Wartezeit, einzusetzen. Sie bilden mit verfügbaren Eigen- und Fremdmitteln sowie mit den wartenden Bausparern gutgeschriebenen kapitalisierten
  Zinsen die Zuteilungsmasse. Für künftige Auszahlungsverpflichtungen müssen zu Lasten der Zuteilungsmasse notwendige Vorsorgen in einem durch die
  kaufmännische Sorgfaltspflicht und die besonderen bauspartechnischen Liquiditätserfordernisse gebotenen Ausmaß getroffen werden.“
* **§ 8 Abs 2 BSpG:** „Von den bereits zugeteilten, aber von Bausparern noch nicht in Anspruch genommenen Mitteln
  (Trägheitsreserve) dürfen bis zu 60 vH zur vorübergehenden Anlage in Zwischendarlehen verwendet werden.“
* **§ 8 Abs 4 BSpG:** „Soweit Bauspareinlagen die Bauspardarlehen übersteigen, sind sie im Sinne der Absätze 2 und 3 zu
  veranlagen. Ein aus dieser Zwischenveranlagung im Vergleich zu Bauspardarlehen erzielter Mehrertrag ist zu 70 vH einem Fonds
  zur bauspartechnischen Absicherung zuzuführen. Beträge, die zum Bilanzstichtag 3 vH der Bauspareinlagen übersteigen,
  können dem Fonds wieder entnommen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung und Materialien

Abgefragt am 16. 12. 2026: `ris.py judikatur "BSpG §8"` und `"BSpG §10"` (Justiz): je 0 Treffer; Suchworte `Zuteilungsmasse`,
`Bausparkasse Beleihung Verkehrswert` und `Bausparkassengesetz` (Justiz, VwGH, VfGH): 0; BVwG 9 Treffer, keine Fundstelle zu § 8 oder § 10. ErläutRV 1130 BlgNR XVIII. GP
(Stammfassung, Regierungsvorlage zum BWG mit dem BSpG als Artikel III; gelesen am 16. 12. 2026 im gescannten Original, Textebene der Digitalisierung, `https://www.parlament.gv.at/dokument/XVIII/I/1130/imfname_262366.pdf`,
Erläuterungen zu § 8 und § 10 auf S. 165 f. d. B.): zu § 10 steht, dass ‚die maximale Beleihung mit 80 vH des Verkehrswertes begrenzt ist‘, ohne Aussage zu vorrangigen Pfandrechten; zu § 8 nennt sie Zweck
und Verwendung des Fonds (Manövriermasse, Regelung der Bedingungen durch Verordnung), nicht aber, ob 70 vH eine Mindest- oder eine feste Quote sind. Das Modul enthält deshalb keinen Rechtsprechungssatz; die Vorschriften sind Aufsichtsrecht und berühren den
einzelnen Bausparer nur mittelbar.

## Befunde

* **Beleihungsgrenze beidseitig** (`beleihung_grenze`): Bei einem Verkehrswert von 300 000 Euro darf die Beleihung (im Modell:
  der Betrag des Darlehens, ohne vorrangige Pfandrechte) höchstens 240 000 Euro betragen, ein Cent mehr nicht; die Grenze ist ganzzahlig ohne Rundung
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
* **Genau 70 vH gehen in ganzen Cent nur bei einem durch zehn teilbaren Mehrertrag auf** (`zufuehrung_genau_nur_bei_zehntel`,
  `zufuehrung_erfuellbar`): Das Gesetz regelt die Rundung nicht. Das Modell liest „zu 70 vH“ als den auf einen Cent auf- oder
  abgerundeten Betrag (Lesart); so ist die Pflicht für jeden Mehrertrag erfüllbar (`zufuehrung_gerundet`, `zufuehrung_gerundet_oben`:
  Mehrertrag 1,01 und 1,09 Euro, jeweils beide Rundungsrichtungen).
* **Vorrangige Pfandrechte verbrauchen den Spielraum** (`beleihungMitVorlasten`, `vorlasten_grenze`, `vorlasten_abzug`): Rechnet man sie ein, bleibt für das neue
  Darlehen nur, was die 80 vH nach Abzug der Vorlasten übrig lassen: bei 300 000 Euro Verkehrswert und 100 000 Euro Vorlast 140 000 Euro, kein Cent mehr.
* **70 vH: weniger nie, mehr offen** (`zufuehrung_unter_nein`, `zufuehrung_lesarten_unterscheiden_gdw`): „ist … zuzuführen“ ist eine Pflicht; wer weniger zuführt, erfüllt sie
  nach keiner Lesart. Eine bloße Höchstgrenze (bis zu 70 vH, weniger erlaubt) trägt der Wortlaut nach unserer Lesart nicht (*Wortlautargument, eigene Folgerung*): dafür schreibt das Gesetz sonst „bis zu“ (§ 8 Abs 2)
  oder „höchstens“ (§ 10 Abs 1). Ob mehr zugeführt werden darf, bleibt `offen`.
* **Zuteilungsmasse** (`Zuteilungsmasse.summe`, `verfuegbar`): Summe der vier in § 8 Abs 1 Satz 2 genannten Gruppen; Vorsorgen gehen zu ihren Lasten.

## Offene Auslegungsfragen

* **Zählen vorrangige Pfandrechte zur „Beleihung“?** § 10 Abs 1 Satz 2 sagt es nicht ausdrücklich. „Die Beleihung“ im Verhältnis zum Verkehrswert legt die Summe
  aller Belastungen nahe, die dem neuen Pfandrecht vorgehen; eine Quelle dafür wurde nicht gefunden. `beleihung` rechnet deshalb mit und ohne Vorlasten und ist dazwischen
  `offen` (`beleihung_offen_gdw`).
* **70 vH als Mindestquote oder als feste Quote?** (`ZufuehrungLesart`) § 8 Abs 4 Satz 2 lässt beides zu. Ohne Festlegung rechnet `zufuehrung`. Die Lesart als bloße Höchstgrenze (weniger erlaubt) ist nicht modelliert.

## Nicht modelliert

* Wie hoch ein vorrangiges Pfandrecht anzusetzen ist (Höchstbetrag, eingetragenes Kapital oder offene Schuld, Nebengebühren): `vorlasten` ist eine Eingabe.
* Wie viel Vorsorge nach § 8 Abs 1 Satz 3 „geboten“ ist und welche Mittel „verfügbar“ sind: Die Beträge sind Eingaben.
* Die Prüfung, ob ein Pfandrecht tatsächlich einverleibt ist, die Bewertung des Verkehrswertes und der „Beleihungswert“
  (§ 3 Abs 2 Z 4); die Eigenmittelgrenze des § 2 Abs 1 Z 2 lit. b und die Anlageformen des § 8 Abs 3 (siehe `BSpG.Geschaeft`) sowie die Verordnungsermächtigung des § 11 (Höchstbeträge, Großbausparverträge).
* Was „gering“ in Abs 4 Z 2 heißt (die Grenze setzt die FMA durch Verordnung nach § 11 Abs 2 Z 5; hier nicht abgefragt).
* Rundung bei Prozentwerten: Das Gesetz regelt sie nicht. Die Grenzen (80 vH, 60 vH, 40 vH, 20 vH, 3 vH) vergleicht das Modell
  ganzzahlig ohne Rundung; nur bei der Zuführung von 70 vH (§ 8 Abs 4 Satz 2) liest es „zu 70 vH“ als auf einen Cent genau
  (Lesart, siehe `zufuehrungKorrekt`).
* Die Berechnung des „Mehrertrags“ „im Vergleich zu Bauspardarlehen“ (§ 8 Abs 4
  Satz 2) und der „Bilanzstichtag“ in § 8 Abs 4 Satz 3: Mehrertrag, Fonds, Bauspareinlagen und Entnahme sind Eingaben, der Zeitpunkt
  der Messung ist nicht Teil des Modells.
* Die Rechtsfolgen eines Verstoßes (Aufsichtsmaßnahmen der FMA; zur Strafbestimmung des § 15 siehe `BSpG.Strafe`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 1, 2 und 4, § 10 BSpG | `vorlasten_grenze`, `beleihung_offen_gdw`, `zufuehrung_lesarten_unterscheiden_gdw`

namespace AustrianLawLean.BSpG.Sicherstellung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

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

/-! ### Vorrangige Pfandrechte -/

/-- **§ 10 Abs 1 Satz 2 BSpG mit vorrangigen Pfandrechten (Lesart):** Vorlasten und neues Darlehen zusammen höchstens 80 vH des Verkehrswertes. Cent,
    ohne Rundung. Die Vorlasten sind eine Pflichtangabe. -/
def beleihungMitVorlasten (darlehen vorlasten verkehrswert : Nat) : Bool :=
  beleihungErlaubt (darlehen + vorlasten) verkehrswert

/-- Grenze beidseitig: Verkehrswert 300 000 Euro, Vorlast 100 000 Euro. Ein Darlehen von 140 000 Euro passt noch, ein Cent mehr nicht. -/
theorem vorlasten_grenze :
    beleihungMitVorlasten 14000000 10000000 30000000 = true ∧ beleihungMitVorlasten 14000001 10000000 30000000 = false := by decide

/-- Grenze beidseitig an der Vorlast: Bei 240 000 Euro Vorlast passt nur noch das Darlehen null, bei einem Cent mehr Vorlast nicht einmal dieses. -/
theorem vorlasten_grenze_ausgeschoepft :
    beleihungMitVorlasten 0 24000000 30000000 = true ∧ beleihungMitVorlasten 1 24000000 30000000 = false ∧
    beleihungMitVorlasten 0 24000001 30000000 = false := by decide

/-- **Abzug der Vorlasten:** Das Darlehen passt genau dann, wenn es (mal 100) höchstens so groß ist wie 80 mal der Verkehrswert abzüglich 100 mal die
    Vorlasten, vorausgesetzt, die Vorlasten allein halten die Grenze ein. -/
theorem vorlasten_abzug (d v w : Nat) (hv : beleihungErlaubt v w = true) :
    beleihungMitVorlasten d v w = true ↔ d * 100 ≤ w * 80 - v * 100 := by
  unfold beleihungMitVorlasten beleihungErlaubt at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Ohne Vorlasten ist es die einfache Grenze. -/
theorem ohne_vorlasten (d w : Nat) : beleihungMitVorlasten d 0 w = beleihungErlaubt d w := rfl

/-- Was mit Vorlasten erlaubt ist, ist es auch ohne: Die Einrechnung ist nie günstiger. -/
theorem vorlasten_strenger {d v w : Nat} (h : beleihungMitVorlasten d v w = true) : beleihungErlaubt d w = true :=
  beleihung_monoton (Nat.le_add_right d v) h

/-- **§ 10 Abs 1 Satz 2 BSpG, ohne sich festzulegen, ob Vorlasten zählen:** `ja`, wenn die Grenze auch mit Vorlasten hält; `nein`, wenn schon das
    Darlehen allein sie überschreitet; dazwischen `offen`. -/
def beleihung (darlehen vorlasten verkehrswert : Nat) : Wertung :=
  if beleihungMitVorlasten darlehen vorlasten verkehrswert then .ja
  else if beleihungErlaubt darlehen verkehrswert then .offen
  else .nein

/-- **Wann die Frage zählt:** genau dann, wenn das Darlehen allein die Grenze einhält, mit den Vorlasten aber nicht. -/
theorem beleihung_offen_gdw (d v w : Nat) :
    beleihung d v w = .offen ↔ (beleihungErlaubt d w = true ∧ beleihungMitVorlasten d v w = false) := by
  unfold beleihung
  cases beleihungMitVorlasten d v w <;> cases beleihungErlaubt d w <;> simp

/-- Ohne Vorlasten ist das Ergebnis nie offen. -/
theorem beleihung_ohne_vorlasten (d w : Nat) : beleihung d 0 w = Wertung.ofBool (beleihungErlaubt d w) := by
  unfold beleihung
  rw [ohne_vorlasten]
  cases beleihungErlaubt d w <;> rfl

/-- Grenzfälle der drei Ausgänge, Verkehrswert 300 000 Euro, Vorlast 100 000 Euro: bis 140 000 Euro `ja`, ab einem Cent mehr `offen` bis 240 000 Euro,
    ein Cent darüber `nein`. -/
theorem beleihung_grenzen :
    beleihung 14000000 10000000 30000000 = .ja ∧ beleihung 14000001 10000000 30000000 = .offen ∧
    beleihung 24000000 10000000 30000000 = .offen ∧ beleihung 24000001 10000000 30000000 = .nein := by decide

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

/-- Genau die Ziffern 2, 3, 5, 7, 8 und 9 zählen auf die Quote (folgt aus der Definition `zaehltAufQuote`; das Beispiel danach
    zeigt beide Ausgänge). -/
theorem zaehlt_auf_quote_gdw (e : Ersatzsicherheit) :
    zaehltAufQuote e = true ↔ (e = .z2 ∨ e = .z3 ∨ e = .z5 ∨ e = .z7 ∨ e = .z8 ∨ e = .z9) := by
  cases e <;> simp [zaehltAufQuote]

/-- Beispiel: Die Bankgarantie (Z 1) und die Haftungsübernahme einer Gemeinde (Z 6) zählen nicht auf die Quote, die Abtretung
    von Lebensversicherungsansprüchen (Z 5) schon. -/
example : zaehltAufQuote .z1 = false ∧ zaehltAufQuote .z6 = false ∧ zaehltAufQuote .z4 = false ∧
    zaehltAufQuote .z5 = true := by decide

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

/-- Satz 2 wirkt für sich: 300 000 Euro ohne Besicherung (30 vH) halten die 40 vH des Satzes 1 ein, überschreiten aber die 20 vH
    des Satzes 2; `quoteOk` ist `false` (Satz 1 allein wäre erfüllt). -/
example : gesamtQuoteOk ⟨100000000, 0, 30000000⟩ = true ∧ quoteOk ⟨100000000, 0, 30000000⟩ = false := by decide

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

/-! ## § 8 Abs 1: Zuteilungsmasse -/

/-- **§ 8 Abs 1 Satz 2 BSpG:** Die Bestandteile der Zuteilungsmasse, alle in Cent und alle Pflichtangaben. -/
structure Zuteilungsmasse where
  /-- „Spar- und Tilgungszahlungen der Bausparer“: Sparzahlungen. -/
  sparzahlungen : Nat
  /-- „Spar- und Tilgungszahlungen der Bausparer“: Tilgungszahlungen. -/
  tilgungszahlungen : Nat
  /-- „verfügbare“ Eigen- und Fremdmittel. -/
  verfuegbareMittel : Nat
  /-- „den wartenden Bausparern gutgeschriebene“ kapitalisierte Zinsen. -/
  kapitalisierteZinsen : Nat

/-- Die Zuteilungsmasse als Summe ihrer Bestandteile. -/
def Zuteilungsmasse.summe (z : Zuteilungsmasse) : Nat :=
  z.sparzahlungen + z.tilgungszahlungen + z.verfuegbareMittel + z.kapitalisierteZinsen

/-- **§ 8 Abs 1 Satz 3 BSpG:** Was nach den „zu Lasten der Zuteilungsmasse“ getroffenen Vorsorgen übrig bleibt; `none`, wenn die Vorsorgen die Masse
    übersteigen (hier heißt `none` also ‚Vorsorge übersteigt die Masse‘, nicht ‚unbekannt‘). -/
def Zuteilungsmasse.verfuegbar (z : Zuteilungsmasse) (vorsorge : Nat) : Option Nat :=
  if vorsorge ≤ z.summe then some (z.summe - vorsorge) else none

/-- Vorsorge und Rest ergeben zusammen wieder die Zuteilungsmasse. -/
theorem verfuegbar_gdw (z : Zuteilungsmasse) (v r : Nat) : z.verfuegbar v = some r ↔ r + v = z.summe := by
  unfold Zuteilungsmasse.verfuegbar
  split <;> simp <;> omega

/-- Beispiel: 6 000 000 Euro Sparzahlungen, 3 000 000 Euro Tilgungen, 800 000 Euro verfügbare Mittel, 200 000 Euro Zinsen: 10 000 000 Euro Masse. Vorsorge in voller
    Höhe lässt null übrig, ein Cent mehr ist nicht gedeckt. -/
theorem zuteilungsmasse_beispiel :
    (Zuteilungsmasse.mk 600000000 300000000 80000000 20000000).summe = 1000000000 ∧
    (Zuteilungsmasse.mk 600000000 300000000 80000000 20000000).verfuegbar 150000000 = some 850000000 ∧
    (Zuteilungsmasse.mk 600000000 300000000 80000000 20000000).verfuegbar 1000000000 = some 0 ∧
    (Zuteilungsmasse.mk 600000000 300000000 80000000 20000000).verfuegbar 1000000001 = none := by decide

/-! ## § 8 Abs 2 und 4: Trägheitsreserve und Fonds -/

/-- **§ 8 Abs 2 BSpG:** Von der Trägheitsreserve dürfen bis zu 60 vH in Zwischendarlehen angelegt werden (Cent, ohne Rundung). -/
def zwischendarlehenErlaubt (angelegt traegheitsreserve : Nat) : Bool :=
  angelegt * 100 ≤ traegheitsreserve * 60

/-- Grenze beidseitig: Bei einer Trägheitsreserve von 1 000 000 Euro sind 600 000 Euro erlaubt, ein Cent mehr nicht. -/
theorem zwischendarlehen_grenze :
    zwischendarlehenErlaubt 60000000 100000000 = true ∧ zwischendarlehenErlaubt 60000001 100000000 = false := by decide

/-- **§ 8 Abs 4 Satz 2 BSpG:** Der Mehrertrag ist „zu 70 vH“ dem Fonds zuzuführen. **Lesart:** „zu 70 vH“ heißt 70 vH, auf einen
    Cent genau: Der zugeführte Betrag weicht um weniger als einen Cent von 70 vH des Mehrertrags ab (also der auf- oder
    abgerundete Betrag). Das Gesetz regelt die Rundung nicht; die Lesart schließt weder die eine noch die andere Rundung aus.
    **Vorbehalt:** `false` heißt ‚entspricht nicht den 70 vH‘, nicht ‚verboten‘: Ob mehr als 70 vH zugeführt werden dürfen, sagt der
    Wortlaut nicht ausdrücklich; dafür siehe `zufuehrung`. -/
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

/-- Bei einem Mehrertrag von 1,09 Euro (70 vH sind 76,3 Cent) gelten 76 und 77 Cent, 75 und 78 Cent nicht (Aufrundung um bis zu
    0,9 Cent). -/
theorem zufuehrung_gerundet_oben :
    zufuehrungKorrekt 109 76 = true ∧ zufuehrungKorrekt 109 77 = true ∧ zufuehrungKorrekt 109 75 = false ∧
    zufuehrungKorrekt 109 78 = false := by decide

/-- **Satz:** Für jeden Mehrertrag gibt es einen zulässigen Betrag (abgerundet). -/
theorem zufuehrung_erfuellbar (m : Nat) : zufuehrungKorrekt m (m * 70 / 100) = true := by
  unfold zufuehrungKorrekt
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Exakt 70 vH in ganzen Cent (ohne Rundung) gibt es nur, wenn der Mehrertrag durch zehn teilbar ist; sonst ist keine
    Zuführung „genau“ 70 vH. -/
theorem zufuehrung_genau_nur_bei_zehntel (m z : Nat) (h : z * 100 = m * 70) : m % 10 = 0 := by
  omega

/-- Was „ist zu 70 vH … zuzuführen“ (§ 8 Abs 4 Satz 2 BSpG) für eine höhere Zuführung bedeutet. -/
inductive ZufuehrungLesart where
  /-- Feste Quote: Mindest- und Höchstpflicht zugleich (so `zufuehrungKorrekt`). -/
  | genau
  /-- Mindestquote: Mehr als 70 vH sind erlaubt. -/
  | mindestens
  deriving DecidableEq, Repr

/-- Die Zuführung unter einer gewählten Lesart; die Rundung auf einen Cent wie in `zufuehrungKorrekt`. -/
def zufuehrungLesart : ZufuehrungLesart → Nat → Nat → Bool
  | .genau, m, z => zufuehrungKorrekt m z
  | .mindestens, m, z => m * 70 ≤ z * 100 + 99

/-- **§ 8 Abs 4 Satz 2 BSpG, ohne sich auf eine Lesart festzulegen:** das gemeinsame Ergebnis beider Lesarten, sonst `offen`. -/
def zufuehrung (mehrertrag betrag : Nat) : Wertung :=
  if zufuehrungLesart .genau mehrertrag betrag then .ja
  else if zufuehrungLesart .mindestens mehrertrag betrag then .offen
  else .nein

/-- **Wann die Lesarten auseinandergehen:** genau dann, wenn mehr zugeführt wird als 70 vH, aufgerundet auf den nächsten Cent. -/
theorem zufuehrung_lesarten_unterscheiden_gdw (m z : Nat) :
    zufuehrungLesart .genau m z ≠ zufuehrungLesart .mindestens m z ↔ m * 70 + 99 < z * 100 := by
  unfold zufuehrungLesart zufuehrungKorrekt
  by_cases h1 : z * 100 ≤ m * 70 + 99 <;> by_cases h2 : m * 70 ≤ z * 100 + 99 <;> simp [h1, h2] <;> omega

/-- `offen` ist das Ergebnis genau in diesem Bereich. -/
theorem zufuehrung_offen_gdw (m z : Nat) : zufuehrung m z = .offen ↔ m * 70 + 99 < z * 100 := by
  unfold zufuehrung zufuehrungLesart zufuehrungKorrekt
  by_cases h1 : z * 100 ≤ m * 70 + 99 <;> by_cases h2 : m * 70 ≤ z * 100 + 99 <;> simp [h1, h2] <;> omega

/-- **Weniger als 70 vH (um einen Cent oder mehr) erfüllt die Pflicht nach keiner Lesart.** -/
theorem zufuehrung_unter_nein (m z : Nat) (h : z * 100 + 99 < m * 70) : zufuehrung m z = .nein := by
  have h2 : ¬ m * 70 ≤ z * 100 + 99 := by omega
  simp [zufuehrung, zufuehrungLesart, zufuehrungKorrekt, h2]

/-- Grenzfälle bei 1 000 Euro Mehrertrag: 699,99 Euro `nein`, 700 Euro `ja`, 700,01 Euro `offen`. -/
theorem zufuehrung_drei_ausgaenge :
    zufuehrung 100000 69999 = .nein ∧ zufuehrung 100000 70000 = .ja ∧ zufuehrung 100000 70001 = .offen := by decide

/-- **§ 8 Abs 4 Satz 3 BSpG:** Entnommen werden können „Beträge, die zum Bilanzstichtag 3 vH der Bauspareinlagen übersteigen“.
    **Lesart:** Der Betrag `entnahme` darf höchstens so groß sein, dass der Fonds danach noch mindestens 3 vH der Bauspareinlagen
    ausmacht (`fonds - entnahme ≥ 3 vH`). Die Entnahme null ist immer zulässig. -/
def entnahmeErlaubt (fonds einlagen entnahme : Nat) : Bool :=
  entnahme == 0 || entnahme * 100 + einlagen * 3 ≤ fonds * 100

/-- Grenze beidseitig: Bauspareinlagen 10 000 000 Euro (1 000 000 000 Cent), Fonds 350 000 Euro (35 000 000 Cent). Der Sockel
    ist 300 000 Euro (30 000 000 Cent): 50 000 Euro sind entnehmbar, ein Cent mehr nicht. -/
theorem entnahme_grenze :
    entnahmeErlaubt 35000000 1000000000 5000000 = true ∧ entnahmeErlaubt 35000000 1000000000 5000001 = false := by decide

/-- Gebrochener Sockel: Bei Bauspareinlagen von 67 Cent sind 3 vH gleich 2,01 Cent; bei einem Fonds von 10 Cent bleiben nach einer
    Entnahme von 7 Cent noch 3 Cent (mindestens 2,01), nach 8 Cent nur 2 Cent (weniger als 2,01). -/
theorem entnahme_grenze_gebrochen :
    entnahmeErlaubt 10 67 7 = true ∧ entnahmeErlaubt 10 67 8 = false := by decide

/-- Liegt der Fonds unter dem Sockel von 3 vH der Bauspareinlagen, ist keine Entnahme außer null erlaubt. -/
theorem entnahme_unter_sockel (fonds einlagen e : Nat) (h : fonds * 100 < einlagen * 3) :
    entnahmeErlaubt fonds einlagen e = true ↔ e = 0 := by
  unfold entnahmeErlaubt
  simp only [Bool.or_eq_true, beq_iff_eq, decide_eq_true_eq]
  omega

end AustrianLawLean.BSpG.Sicherstellung
