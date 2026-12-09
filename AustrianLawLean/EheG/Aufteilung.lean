/-!
# Aufteilung des ehelichen Vermögens (§§ 81, 82, 83, 91, 95 EheG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EheG § 81 (`NOR12024822`), § 82 (`NOR40108870`),
§ 83 (`NOR12024824`), § 91 (`NOR12041172`), § 95 (`NOR12024836`).

Zitate:
* **§ 81 Abs 1 Satz 1 EheG:** „Wird die Ehe geschieden, aufgehoben oder für nichtig erklärt, so sind das
  eheliche Gebrauchsvermögen und die ehelichen Ersparnisse unter die Ehegatten aufzuteilen.“
* **§ 81 Abs 2 EheG:** „Eheliches Gebrauchsvermögen sind die beweglichen oder unbeweglichen
  körperlichen Sachen, die während aufrechter ehelicher Lebensgemeinschaft dem Gebrauch beider Ehegatten
  gedient haben; hierzu gehören auch der Hausrat und die Ehewohnung.“
* **§ 81 Abs 3 EheG:** „Eheliche Ersparnisse sind Wertanlagen, gleich welcher Art, die die Ehegatten
  während aufrechter ehelicher Lebensgemeinschaft angesammelt haben und die ihrer Art nach üblicherweise
  für eine Verwertung bestimmt sind.“
* **§ 82 Abs 1 EheG:** „Der Aufteilung unterliegen nicht Sachen (§ 81), die 1. ein Ehegatte in die Ehe
  eingebracht, von Todes wegen erworben oder ihm ein Dritter geschenkt hat, 2. dem persönlichen Gebrauch
  eines Ehegatten allein oder der Ausübung seines Berufes dienen, 3. zu einem Unternehmen gehören oder
  4. Anteile an einem Unternehmen sind, außer es handelt sich um bloße Wertanlagen.“
* **§ 82 Abs 2 Satz 1 EheG:** „Die Ehewohnung, die ein Ehegatte in die Ehe eingebracht oder von Todes
  wegen erworben oder die ihm ein Dritter geschenkt hat, ist in die Aufteilung dann einzubeziehen, wenn
  dies vereinbart wurde, wenn der andere Ehegatte auf ihre Weiterbenützung zur Sicherung seiner
  Lebensbedürfnisse angewiesen ist oder wenn ein gemeinsames Kind an ihrer Weiterbenützung einen
  berücksichtigungswürdigen Bedarf hat.“
* **§ 82 Abs 2 Satz 2 EheG:** „Gleiches gilt für den Hausrat, wenn der andere Ehegatte auf seine
  Weiterbenützung zur Sicherung seiner Lebensbedürfnisse angewiesen ist.“
* **§ 83 Abs 1 Satz 1 EheG:** „Die Aufteilung ist nach Billigkeit vorzunehmen.“
* **§ 83 Abs 2 EheG:** „Als Beitrag sind auch die Leistung des Unterhalts, die Mitwirkung im Erwerb,
  soweit sie nicht anders abgegolten worden ist, die Führung des gemeinsamen Haushalts, die Pflege und
  Erziehung gemeinsamer Kinder und jeder sonstige eheliche Beistand zu werten.“
* **§ 91 Abs 1 EheG:** „Hat ein Ehegatte ohne ausdrückliche oder stillschweigende Zustimmung des anderen
  frühestens zwei Jahre vor Einbringung der Klage auf Scheidung, Aufhebung oder Nichtigerklärung der Ehe
  oder, wenn die eheliche Lebensgemeinschaft vor Einbringung der Klage aufgehoben worden ist, frühestens
  zwei Jahre vor dieser Aufhebung eheliches Gebrauchsvermögen oder eheliche Ersparnisse in einer Weise
  verringert, die der Gestaltung der Lebensverhältnisse der Ehegatten während der ehelichen
  Lebensgemeinschaft widerspricht, so ist der Wert des Fehlenden in die Aufteilung einzubeziehen.“
* **§ 95 EheG:** „Der Anspruch auf Aufteilung ehelichen Gebrauchsvermögens und ehelicher Ersparnisse
  erlischt, wenn er nicht binnen einem Jahr nach Eintritt der Rechtskraft der Scheidung, Aufhebung oder
  Nichtigerklärung der Ehe durch Vertrag oder Vergleich anerkannt oder gerichtlich geltend gemacht
  wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurden `ris.py judikatur "EheG §55a"` und `"ABGB §231"` (beim Gericht `Justiz`), nicht aber
eigens EheG §§ 81 ff; Rechtssätze zur Aufteilung (etwa zur Gewichtung der Beiträge oder zur
Hälfteteilung als Ausgangspunkt) sind daher **nicht** zitiert. Die in diesem Modul benutzte
Aufteilungsquote ist ein Parameter (Ausdruck der Billigkeit nach § 83 Abs 1), kein Rechtssatz.

## Befunde

* **Erbstück und Geschenk bleiben draußen (`geschenkte_sache_nicht_aufteilbar`):** Was ein Ehegatte in die
  Ehe eingebracht, geerbt oder von Dritten geschenkt bekommen hat, wird nicht aufgeteilt (§ 82 Abs 1
  Z 1), außer es ist die Ehewohnung und eine der drei Ausnahmen des § 82 Abs 2 Satz 1 liegt vor
  (Vereinbarung, Angewiesensein des anderen Ehegatten, Bedarf eines gemeinsamen Kindes;
  `geerbte_wohnung_mit_ausnahme_aufteilbar`) oder es ist Hausrat und der andere Ehegatte ist auf seine
  Weiterbenützung angewiesen (§ 82 Abs 2 Satz 2; `geerbter_hausrat_mit_bedarf_aufteilbar`). Die
  Ausnahmen Z 2 bis 4 bleiben stets ausgenommen.
* **Das Jahr (`aufteilung_nach_einem_jahr_erloschen`):** Wird der Anspruch nicht binnen einem Jahr nach
  Rechtskraft der Scheidung anerkannt oder geltend gemacht, erlischt er; dies gilt unabhängig vom Wert.
* **Ausgleichszahlung erhält die Masse (`ausgleich_erhaelt_masse`,
  `keine_zahlung_bei_gleichheit`):** Zahlt der eine Ehegatte dem anderen die Ausgleichszahlung, bleibt die
  Summe der Werte gleich (`ausgleich_erhaelt_masse`); bei Quote 50 % und gleichen Zuteilungen ist nichts
  zu zahlen (`keine_zahlung_bei_gleichheit`).

**Annahmen:** (1) Geld in Cent. (2) Der Wert der Aufteilungsmasse ist gegeben; die Bewertung ist nicht
modelliert. (3) Fristen in Monaten zählen **verstrichene Monate, ohne den Tag gleicher Benennung**
(Fristende nach § 902 Abs 2 ABGB: Eine Frist von einem Jahr ab Rechtskraft am 15. 3. 2027 endet mit Ablauf des
15. 3. 2028). Am 15. 3. 2028 sind seit dem 15. 3. 2027 erst 11 Monate verstrichen, am 16. 3. 2028 sind es 12.
„Binnen einem Jahr“ heißt daher `monate < 12`, „frühestens zwei Jahre vor“ `monate < 24`. Wer mit
vollendeten Monaten rechnet (Datumsdifferenz, am 15. 3. 2028 gleich 12), liegt am Tag gleicher Benennung um eins
zu hoch; gerechnet mit „vollen Monaten“ und `≤` wären bis zu 29 Tage zu viel zugelassen worden (Review AP 162).
Mit Kalenderdaten rechnet `EPG.Aufteilung`.
(4) Die Quote in Prozent wählt der Aufrufer (Billigkeit, § 83); ganze Prozent genügen für das Modell.

## Nicht modelliert

* Die Billigkeitsabwägung selbst (§ 83 Abs 1 Satz 2: Beiträge, Wohl der Kinder, Schulden), der
  Beitragsbegriff des Abs 2 als Wertung, das Vermeidungsgebot für Berührung (§ 84), die Übertragung der
  Ehewohnung (§ 87), Ausgleichszahlung mit Ratenzahlung (§ 94), die Unternehmensausnahmen im Einzelnen
  (§ 82 Abs 1 Z 3 und 4, § 91 Abs 2 und 3), Bewertung und Schulden (§ 81 Abs 1 Satz 2).
* Die Aufteilung im Fall des Todes eines Ehegatten (§ 82 Abs 1 Z 2 bis 4 sind nur als Merkmale gegeben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EheG.Aufteilung

/-- Art des Vermögensgegenstandes nach § 81 EheG. -/
inductive Art where
  /-- Eheliches Gebrauchsvermögen (§ 81 Abs 2), ohne Ehewohnung und Hausrat (etwa Auto). -/
  | gebrauchsvermoegen
  /-- Hausrat (§ 81 Abs 2; Sonderregel § 82 Abs 2 Satz 2). -/
  | hausrat
  /-- Ehewohnung (Gebrauchsvermögen nach § 81 Abs 2, Sonderregel § 82 Abs 2). -/
  | ehewohnung
  /-- Eheliche Ersparnisse (§ 81 Abs 3). -/
  | ersparnis
  deriving DecidableEq, Repr

/-- Merkmale einer Sache, die § 82 Abs 1 und 2 EheG verwendet. -/
structure Sache where
  art : Art
  /-- § 82 Abs 1 Z 1: eingebracht, von Todes wegen erworben oder von einem Dritten geschenkt. -/
  eingebrachtOderGeerbtOderGeschenkt : Bool := false
  /-- § 82 Abs 1 Z 2: dient dem persönlichen Gebrauch eines Ehegatten allein oder der Berufsausübung. -/
  persoenlichOderBeruf : Bool := false
  /-- § 82 Abs 1 Z 3: gehört zu einem Unternehmen. -/
  zuUnternehmen : Bool := false
  /-- § 82 Abs 1 Z 4: Anteil an einem Unternehmen, der keine bloße Wertanlage ist. -/
  unternehmensanteil : Bool := false
  /-- § 82 Abs 2 Satz 1: Einbeziehung der Ehewohnung wurde vereinbart. -/
  einbeziehungVereinbart : Bool := false
  /-- § 82 Abs 2: der andere Ehegatte ist auf die Weiterbenützung zur Sicherung seiner
      Lebensbedürfnisse angewiesen. -/
  anderer_angewiesen : Bool := false
  /-- § 82 Abs 2: ein gemeinsames Kind hat an der Weiterbenützung einen berücksichtigungswürdigen
      Bedarf. -/
  kindBedarf : Bool := false
  deriving DecidableEq, Repr

/-- § 82 Abs 2: Einbeziehung einer eingebrachten, geerbten oder geschenkten Ehewohnung oder, soweit
    der andere angewiesen ist, des Hausrats. -/
def ausnahmeWohnung (s : Sache) : Bool :=
  s.einbeziehungVereinbart || s.anderer_angewiesen || (s.art == .ehewohnung && s.kindBedarf)

/-- § 81 Abs 1 mit § 82: Unterliegt die Sache der Aufteilung? Die Ausnahmen des Abs 1 Z 2 bis 4 gelten
    immer; Z 1 gilt nicht für eine Ehewohnung oder den Hausrat, wenn die Ausnahme des Abs 2 vorliegt
    (beim Hausrat nur, wenn der andere Ehegatte angewiesen ist, Satz 2). -/
def aufteilbar (s : Sache) : Bool :=
  !(s.persoenlichOderBeruf || s.zuUnternehmen || s.unternehmensanteil) &&
  (!s.eingebrachtOderGeerbtOderGeschenkt ||
    ((s.art == .ehewohnung && ausnahmeWohnung s) ||
     (s.art == .hausrat && s.anderer_angewiesen)))

/-- Befund: Eine geschenkte (geerbte, eingebrachte) Sache, die keine Ehewohnung ist und
    (beim Hausrat) auf deren Weiterbenützung der andere nicht angewiesen ist, wird nicht aufgeteilt. -/
theorem geschenkte_sache_nicht_aufteilbar (s : Sache) (h : s.eingebrachtOderGeerbtOderGeschenkt = true)
    (ha : s.art ≠ .ehewohnung) (hb : s.anderer_angewiesen = false) : aufteilbar s = false := by
  unfold aufteilbar
  cases hart : s.art <;> simp_all

/-- Befund (§ 82 Abs 2 Satz 1): Eine eingebrachte, geerbte oder geschenkte Ehewohnung wird einbezogen,
    wenn dies vereinbart wurde, der andere Ehegatte auf sie angewiesen ist oder ein gemeinsames Kind einen
    berücksichtigungswürdigen Bedarf hat, also bei jeder der drei Ausnahmen (und wenn kein Ausschluss
    nach Z 2 bis 4 vorliegt). -/
theorem geerbte_wohnung_mit_ausnahme_aufteilbar (s : Sache)
    (ha : s.art = .ehewohnung)
    (hx : s.einbeziehungVereinbart = true ∨ s.anderer_angewiesen = true ∨ s.kindBedarf = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true := by
  unfold aufteilbar ausnahmeWohnung
  rcases hx with h | h | h <;> simp [ha, h, h2, h3, h4]

/-- Befund: Die geerbte Ehewohnung, auf die der andere Ehegatte angewiesen ist, wird einbezogen (ein
    Fall der drei Ausnahmen). -/
theorem geerbte_wohnung_mit_bedarf_aufteilbar (s : Sache) (ha : s.art = .ehewohnung)
    (hb : s.anderer_angewiesen = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true :=
  geerbte_wohnung_mit_ausnahme_aufteilbar s ha (Or.inr (Or.inl hb)) h2 h3 h4

/-- Befund (§ 82 Abs 2 Satz 2): Der eingebrachte, geerbte oder geschenkte Hausrat wird einbezogen, wenn
    der andere Ehegatte auf seine Weiterbenützung angewiesen ist (und kein Ausschluss nach Z 2 bis 4
    vorliegt). -/
theorem geerbter_hausrat_mit_bedarf_aufteilbar (s : Sache) (ha : s.art = .hausrat)
    (hb : s.anderer_angewiesen = true)
    (h2 : s.persoenlichOderBeruf = false) (h3 : s.zuUnternehmen = false)
    (h4 : s.unternehmensanteil = false) : aufteilbar s = true := by
  unfold aufteilbar
  simp [ha, hb, h2, h3, h4]

/-- Beispiele: gemeinsam angespartes Konto und gemeinsames Auto sind aufteilbar, das geschenkte Auto
    und die geerbte Wohnung (ohne Ausnahme) nicht, die geerbte Wohnung mit Kindesbedarf schon. -/
example :
    aufteilbar { art := .ersparnis } = true ∧
    aufteilbar { art := .gebrauchsvermoegen } = true ∧
    aufteilbar { art := .gebrauchsvermoegen, eingebrachtOderGeerbtOderGeschenkt := true } = false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true } = false ∧
    aufteilbar { art := .ehewohnung, eingebrachtOderGeerbtOderGeschenkt := true, kindBedarf := true }
      = true ∧
    aufteilbar { art := .hausrat, eingebrachtOderGeerbtOderGeschenkt := true, anderer_angewiesen := true }
      = true ∧
    aufteilbar { art := .gebrauchsvermoegen, zuUnternehmen := true } = false := by
  decide

/-! ## Ausgleichszahlung, Verringerung und Frist -/

/-- § 83 Abs 1 mit der Quote als Parameter: Die Aufteilungsmasse (Summe der Werte, die A und B
    zugeteilt bekommen) steht A zu `quoteA` Prozent zu. Gibt zurück, was A an B zahlen muss
    (negativ: B zahlt an A), in Cent. Der Anteil von A wird abgerundet (ganze Cent). -/
def ausgleichszahlungAnB (zuA zuB : Int) (quoteA : Nat) : Int :=
  zuA - (zuA + zuB) * (quoteA : Int) / 100

/-- Befund: Die Ausgleichszahlung ändert die Gesamtsumme nicht: A behält `zuA - z`, B bekommt `zuB + z`. -/
theorem ausgleich_erhaelt_masse (zuA zuB : Int) (q : Nat) :
    (zuA - ausgleichszahlungAnB zuA zuB q) + (zuB + ausgleichszahlungAnB zuA zuB q) = zuA + zuB := by
  omega

/-- Befund: Bei Hälfte-Hälfte und gleich großen Zuteilungen ist nichts zu zahlen. -/
theorem keine_zahlung_bei_gleichheit (x : Int) : ausgleichszahlungAnB x x 50 = 0 := by
  simp [ausgleichszahlungAnB]
  omega

/-- Beispiel: Erhält A Werte von 300 000 € und B 100 000 €, so zahlt A bei Hälfte 100 000 € an B. -/
example : ausgleichszahlungAnB 30000000 10000000 50 = 10000000 := by decide

/-- § 91 Abs 1 EheG: Wird eine Verringerung (etwa Verschwendung, Verschenken) in die Aufteilung
    einbezogen? Sie muss frühestens zwei Jahre vor Klage (oder vor Aufhebung der Lebensgemeinschaft)
    erfolgt sein, ohne Zustimmung des anderen, und der bisherigen Gestaltung der Lebensverhältnisse
    widersprechen (Wertung, Parameter). `monateVorKlage`: die zwischen Verringerung und Klage (bzw.
    Aufhebung) verstrichenen Monate, **ohne den Tag gleicher Benennung** (Verringerung am 5. 4. 2024, Klage am
    5. 4. 2026: 23 Monate; am 6. 4. 2026: 24); die Grenze ist `< 24`. -/
def verringerungEinzubeziehen (monateVorKlage : Nat) (zugestimmt widerspricht : Bool) : Bool :=
  decide (monateVorKlage < 24) && !zugestimmt && widerspricht

/-- § 95 EheG: Der Anspruch bleibt nur bestehen, wenn er binnen einem Jahr nach Rechtskraft durch Vertrag
    oder Vergleich anerkannt oder gerichtlich geltend gemacht wird. `monateSeitRechtskraft`: die seit der
    Rechtskraft verstrichenen Monate, **ohne den Tag gleicher Benennung** (Rechtskraft am 15. 3. 2027: am
    15. 3. 2028 sind es 11, am 16. 3. 2028 sind es 12); die Grenze ist `< 12`. -/
def anspruchBleibt (monateSeitRechtskraft : Nat) (anerkanntOderGeltendGemacht : Bool) : Bool :=
  decide (monateSeitRechtskraft < 12) && anerkanntOderGeltendGemacht

/-- Befund: Nach Ablauf des Jahres (zwölf verstrichene Monate) bleibt der Anspruch nie bestehen. -/
theorem aufteilung_nach_einem_jahr_erloschen (m : Nat) (h : 12 ≤ m) (b : Bool) :
    anspruchBleibt m b = false := by
  simp [anspruchBleibt]
  omega

example :
    verringerungEinzubeziehen 10 false true = true ∧
    verringerungEinzubeziehen 30 false true = false ∧
    verringerungEinzubeziehen 10 true true = false ∧
    anspruchBleibt 11 true = true ∧ anspruchBleibt 11 false = false ∧ anspruchBleibt 13 true = false := by
  decide

/-- Grenzfälle der Monatszählung: 23 verstrichene Monate (am Tag gleicher Benennung zwei Jahre später) sind noch
    zulässig, 24 nicht mehr; ebenso 11 und 12 bei der Jahresfrist. -/
example :
    verringerungEinzubeziehen 23 false true = true ∧ verringerungEinzubeziehen 24 false true = false ∧
    anspruchBleibt 11 true = true ∧ anspruchBleibt 12 true = false := by
  decide

end AustrianLawLean.EheG.Aufteilung
