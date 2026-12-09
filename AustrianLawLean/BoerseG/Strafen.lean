/-!
# Strafrahmen im Börsegesetz 2018: Beteiligungspublizität, Marktmissbrauch, Eigengeschäfte (§§ 141, 142, 154, 155, 156 BörseG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Börsegesetz 2018 (BörseG 2018), Gesetzesnummer `20009944`: § 141 (`NOR40195663`), § 142 (`NOR40195664`), § 154 (`NOR40195676`), § 155 (`NOR40276893`), § 156 (`NOR40276894`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 141 BörseG 2018:** „mit einer Geldstrafe von bis zu 2 Millionen Euro oder bis zu dem Zweifachen des aus dem Verstoß gezogenen Nutzens, je nachdem welcher Betrag höher ist und soweit sich dieser beziffern lässt, zu bestrafen“
* **§ 142 Abs 3 BörseG 2018:** „Die Geldstrafe gemäß Abs. 1 und 2 beträgt bis zu zehn Millionen Euro oder 5 vH des jährlichen Gesamtnettoumsatzes gemäß § 109 oder bis zu dem Zweifachen des aus dem Verstoß gezogenen Nutzens, soweit sich dieser beziffern lässt.“
* **§ 154 Abs 1 BörseG 2018:** „mit Geldstrafe bis zu 5 Millionen Euro oder bis zu dem Dreifachen des aus dem Verstoß gezogenen Nutzens einschließlich eines vermiedenen Verlustes, soweit sich der Nutzen beziffern lässt, zu bestrafen“
* **§ 155 Abs 1 BörseG 2018:** „hinsichtlich der Z 6 bis 8 mit einer Geldstrafe bis zu 60 000 Euro“ und „hinsichtlich der Z 1 und 2 mit einer Geldstrafe bis zu 1 Million Euro oder hinsichtlich der Z 3 bis 5 mit einer Geldstrafe bis zu 500 000 Euro zu bestrafen“
* **§ 155 Abs 3 BörseG 2018:** „den in Art. 19 Abs. 8 der Verordnung (EU) Nr. 596/2014 festgelegten Schwellenwert auf Basis der Ermächtigung in Art. 19 Abs. 9 der Verordnung (EU) Nr. 596/2014 auf 50 000 Euro anzuheben oder auf 10 000 Euro zu senken“
* **§ 156 Abs 3 Z 1 BörseG 2018:** „bis zu 15 vH des jährlichen Gesamtumsatzes gemäß Abs. 4 oder 15 Millionen Euro oder bis zum Dreifachen des aus dem Verstoß gezogenen Nutzens einschließlich eines vermiedenen Verlustes, soweit sich der Nutzen beziffern lässt“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `BoerseG.Beteiligungen` (die Pflichten nach §§ 130 ff., deren Verletzung § 141 Z 2 straft), `WAG.Strafen` (Strafrahmen des WAG ohne „höher“), `VStG.Verjaehrung`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BörseG 2018 §141"`, `"§154"`, `"§155"` und `"§156"` beim OGH (`Justiz`, jeweils 0 Treffer) und beim VwGH (5, 6, 1 und 1 Treffer; gelesen wurden alle Rechtssätze zu § 141, § 154, § 155 und § 156).
* **VwGH Ro 2022/02/0013 (29. 8. 2023), Rechtssatz J12 (ECLI:AT:VWGH:2023:RO2022020013.J12), zu § 141 Z 2:** „Für die Strafbarkeit nach § 141 Z 2 BörseG 2018 kommt es nicht darauf an, ob eine falsche oder gar keine Beteiligungsmeldung erstattet wurde.“
* **VwGH Ro 2022/02/0013 (29. 8. 2023), Rechtssatz J16 (ECLI:AT:VWGH:2023:RO2022020013.J16), zu § 141 Z 2:** „Da gemäß § 141 Z 2 BörseG 2018 die fortgesetzte Nichterfüllung einer Mitteilungs- oder Veröffentlichungspflicht unter Strafe steht, handelt es sich um ein Dauerdelikt, das durch eine nicht korrekte Beteiligungsmeldung nicht beendet wird.“ (Für den Beginn der Verjährung nach § 31 Abs 1 VStG, nicht modelliert.)
* **VwGH Ro 2022/02/0026 (8. 5. 2025), Rechtssatz J10 (ECLI:AT:VWGH:2025:RO2022020026.J10), zu § 154 Abs 1 Z 3:** „Auf die Motivation des Handelnden kommt es nicht an und ist mit Blick auf § 5 Abs. 1 VStG Vorsatz für die Erfüllung des Tatbestandes des § 154 Abs. 1 Z 3 BörseG 2018 nicht erforderlich.“

## Befunde

* **Ausdrücklich „höher“ nur in § 141 (`hoeherAusdruecklich`, `hoeherAusdruecklich_ohne_lesart`):** § 141 sagt „je nachdem welcher Betrag höher ist“; dort gilt die höhere Obergrenze nach dem Wortlaut (zwei Millionen Euro oder das Zweifache des Nutzens, was höher ist). Bei § 142 Abs 3, § 154 Abs 1, § 155 Abs 1 und § 156 Abs 3 steht nur „oder“. Wie beim WAG rechnet das Modell dort beide Lesarten (`Lesart.hoeherer`, `Lesart.niedrigerer`), und die engere Lesart ist nie höher als die weitere (`lesarten_niedrigerer_hoechstens_hoeherer`).
  **Lesart, gestützt auf Unionsrecht, keine Entscheidung:** Welche gilt, sagt das Gesetz nicht; die weite Lesart folgt dem „höher“ des § 141 und ist unionsrechtskonform. Art 30 Abs 2 lit h der Verordnung (EU) Nr. 596/2014 (MAR; EU-Amtsblatt, Wortlaut gelesen) verlangt „maximale verwaltungsrechtliche finanzielle Sanktionen, die mindestens bis zur dreifachen Höhe der durch die Verstöße erzielten Gewinne oder vermiedenen Verluste gehen können, sofern diese sich beziffern lassen“ (Marktmissbrauch: § 154 und § 155). Eine feste Obergrenze, die den Nutzenbetrag deckelt, erfüllt das nicht. Der Unionsrechtswortlaut ersetzt keine Entscheidung; eine Entscheidung des VwGH oder des BVwG dazu wurde nicht gefunden.
* **Natürliche und juristische Personen (`rahmen`):** § 141, § 154 und § 155 für natürliche Personen nennen feste Beträge und ein Vielfaches des Nutzens (`festCent`, `nutzenFaktor`). Die juristische Person trifft für § 141 der Rahmen des § 142 Abs 3 (zehn Millionen Euro, 5 vH des Gesamtnettoumsatzes, Zweifaches des Nutzens) und für Marktmissbrauch der gestaffelte Rahmen des § 156 Abs 3
  (Art 14 und 15: 15 Millionen Euro, 15 vH; Art 16: 2,5 Millionen Euro, 2 vH; Art 17: nur 2 vH und Nutzen; Art 18 und 19: 0,8 vH und Nutzen; Art 20: eine Million Euro, 0,8 vH). Die Staffel wird als `Rahmen` mit Promille des Umsatzes abgebildet (`umsatzPromille`: 150, 20, 8, 50).
* **Lücke bei § 155 Z 6 bis 8 (`rahmen_luecke_z6bis8`):** Gegen natürliche Personen gilt bis 60 000 Euro; § 156 Abs 3 nennt für die juristische Person nur Verstöße gegen Art 14 bis 20 MAR. Für Art 21a MAR (Z 6 bis 8) liefert das Modell `none`; die Verantwortlichkeit des Verantwortlichen nach § 9 VStG bleibt.
* **Zwei oder drei Alternativen ohne Nutzen (`alternativen`):** Ist der Nutzen nicht bezifferbar, fällt die Alternative „Vielfaches des Nutzens“ weg; ist weder Betrag noch Umsatz vorhanden (zum Beispiel Art 17 ohne Nutzen und ohne Umsatzangabe), ist die Höchstgrenze nicht berechenbar (`none`).
* **Umsatz als Promille (`umsatzGrenze_gleichwertig`):** Der Vergleich des Betrags mit dem abgerundeten Umsatzanteil ist bei ganzen Cent gleichwertig mit der Ungleichung `Betrag · 1000 ≤ Umsatz · Promille`; es geht nichts durch das Abrunden verloren. Welcher Umsatz maßgeblich ist, regelt § 143 beziehungsweise § 156 Abs 4 (Kreditinstitute, Versicherungsunternehmen, Tochtergesellschaften, Schätzung); das gibt der Aufrufer an.
* **Eigengeschäfte, Schwelle (`anpassungZulaessig`):** Die FMA darf den Schwellenwert des Art 19 Abs 8 MAR nur auf 50 000 Euro anheben oder auf 10 000 Euro senken (§ 155 Abs 3). Den Ausgangswert nennt das BörseG nicht, er steht in der Verordnung (EU) Nr. 596/2014 und nicht im RIS-Bundesrecht; das Modell rechnet ihn nicht.
* **Ausgewiesen:** `hoeherAusdruecklich_ohne_lesart`, `rahmen_luecke_z6bis8` und `umsatzGrenze_gleichwertig` entfalten Definitionen; `strafen_beispiele` und `anpassung_beispiele` sind Rechenbeispiele.

**Annahmen:** Alle Beträge in Cent (1 Euro gleich 100). Nutzen und Umsatz liefert der Aufrufer; `none` heißt „nicht bezifferbar“ beziehungsweise nicht angegeben. Ob ein Verstoß vorliegt, prüft das Modell nicht; es nennt nur die Obergrenze.

## Nicht modelliert

* Der Tatbestand selbst (Verstöße nach Art 14, 15, 16, 17, 18, 19, 20, 21a MAR, § 124 ff. BörseG), der Versuch (§ 154 Abs 2), die Strafbemessung (§ 144), die Bekanntmachung der Strafen (§ 145), die Zusammenarbeit (§ 146) und die Zuständigkeit (§ 149).
* Die Anhebung der Obergrenze, wenn die umsatzbezogene Geldstrafe unverhältnismäßig niedrig wäre (§ 156 Abs 3a: bei Art 17 MAR bis 2,5 Millionen Euro, bei einem KMU bis eine Million Euro; bei Art 18 und 19 MAR bis eine Million Euro, bei einem KMU bis 400 000 Euro), und damit auch die Sondergrenzen für kleine und mittlere Unternehmen; `hoechstbetrag` rechnet für Art 17 bis 19 nur die Alternativen des Abs 3. Ferner die Ersatzfreiheitsstrafe und die gerichtliche Strafbarkeit (Insiderhandel nach dem StGB).
* Die Verfolgungsverjährung (es gilt § 31 VStG; eine besondere Frist wie in § 102 Abs 2 WAG enthalten die gelesenen Bestimmungen nicht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BoerseG.Strafen

/-- Die Verstöße, für die das Modell den Strafrahmen nennt. -/
inductive Verstoss where
  /-- § 141: Veröffentlichungs- und Mitteilungspflichten (§ 124 ff., §§ 130 ff.). -/
  | beteiligungspublizitaet
  /-- § 154: Insidergeschäft, Marktmanipulation (Art 14 und 15 MAR). -/
  | insiderOderManipulation
  /-- § 155 Abs 1 Z 1: Organisation und Melde-, Unterrichtungs-, Mitteilungspflichten (Art 16 MAR). -/
  | organisationArt16
  /-- § 155 Abs 1 Z 2: Veröffentlichung von Insiderinformationen (Art 17 MAR). -/
  | adHocArt17
  /-- § 155 Abs 1 Z 3: Insiderlisten (Art 18 MAR). -/
  | insiderlistenArt18
  /-- § 155 Abs 1 Z 4: Eigengeschäfte von Führungskräften (Art 19 MAR). -/
  | eigengeschaefteArt19
  /-- § 155 Abs 1 Z 5: Anlageempfehlungen (Art 20 MAR). -/
  | anlageempfehlungenArt20
  /-- § 155 Abs 1 Z 6 bis 8: Übermittlung an die FMA, Rechtsträgerkennung (Art 21a MAR). -/
  | uebermittlungArt21a
  deriving DecidableEq, Repr

/-- Wer wird bestraft? -/
inductive Taeter where
  /-- Natürliche Person: § 141, § 154, § 155. -/
  | natuerlich
  /-- Juristische Person: § 142 Abs 3 (für § 141), § 156 Abs 3 (für Marktmissbrauch). -/
  | juristisch
  deriving DecidableEq, Repr

/-- Welche der mit „oder“ verbundenen Obergrenzen gilt? **Lesart:** Das Gesetz sagt es nur in § 141. -/
inductive Lesart where
  /-- Die höchste der genannten Obergrenzen. -/
  | hoeherer
  /-- Die niedrigste der genannten Obergrenzen. -/
  | niedrigerer
  deriving DecidableEq, Repr

/-- Ein Strafrahmen: Die Alternativen, soweit der Absatz sie nennt (Cent beziehungsweise Faktor beziehungsweise Promille des Gesamtumsatzes). -/
structure Rahmen where
  /-- Fester Höchstbetrag in Cent. -/
  festCent : Option Nat
  /-- Höchstens so viele Male der aus dem Verstoß gezogene Nutzen. -/
  nutzenFaktor : Option Nat
  /-- Höchstens so viele Promille des jährlichen Gesamtumsatzes. -/
  umsatzPromille : Option Nat
  /-- Das Gesetz sagt ausdrücklich „je nachdem welcher Betrag höher ist“. -/
  hoeherAusdruecklich : Bool
  deriving DecidableEq, Repr

/-- Der Strafrahmen für die Tätergruppe. `none`: Das Modell kennt keinen Rahmen (§ 156 Abs 3 nennt Art 21a MAR nicht). -/
def rahmen (v : Verstoss) (t : Taeter) : Option Rahmen :=
  match t, v with
  | .natuerlich, .beteiligungspublizitaet => some ⟨some 200000000, some 2, none, true⟩
  | .natuerlich, .insiderOderManipulation => some ⟨some 500000000, some 3, none, false⟩
  | .natuerlich, .organisationArt16 => some ⟨some 100000000, some 3, none, false⟩
  | .natuerlich, .adHocArt17 => some ⟨some 100000000, some 3, none, false⟩
  | .natuerlich, .insiderlistenArt18 => some ⟨some 50000000, some 3, none, false⟩
  | .natuerlich, .eigengeschaefteArt19 => some ⟨some 50000000, some 3, none, false⟩
  | .natuerlich, .anlageempfehlungenArt20 => some ⟨some 50000000, some 3, none, false⟩
  | .natuerlich, .uebermittlungArt21a => some ⟨some 6000000, none, none, false⟩
  | .juristisch, .beteiligungspublizitaet => some ⟨some 1000000000, some 2, some 50, false⟩
  | .juristisch, .insiderOderManipulation => some ⟨some 1500000000, some 3, some 150, false⟩
  | .juristisch, .organisationArt16 => some ⟨some 250000000, some 3, some 20, false⟩
  | .juristisch, .adHocArt17 => some ⟨none, some 3, some 20, false⟩
  | .juristisch, .insiderlistenArt18 => some ⟨none, some 3, some 8, false⟩
  | .juristisch, .eigengeschaefteArt19 => some ⟨none, some 3, some 8, false⟩
  | .juristisch, .anlageempfehlungenArt20 => some ⟨some 100000000, some 3, some 8, false⟩
  | .juristisch, .uebermittlungArt21a => none

/-- Die Obergrenze aus dem Umsatz in Cent: `Promille / 1000` des Umsatzes, abgerundet. -/
def umsatzGrenze (umsatzCent promille : Nat) : Nat := umsatzCent * promille / 1000

/-- Die vorhandenen Alternativen in Cent: der feste Betrag, das Vielfache des Nutzens (nur wenn bezifferbar) und der Umsatzanteil (nur wenn der Umsatz angegeben ist). -/
def alternativen (r : Rahmen) (nutzenCent umsatzCent : Option Nat) : List Nat :=
  r.festCent.toList ++ (r.nutzenFaktor.bind fun f => nutzenCent.map (· * f)).toList ++
    (r.umsatzPromille.bind fun p => umsatzCent.map (umsatzGrenze · p)).toList

/-- Der größte Wert der Liste (null bei leerer Liste). -/
def hoechste (xs : List Nat) : Nat := xs.foldl max 0

/-- Der kleinste Wert der Liste; `none` bei leerer Liste. -/
def niedrigste : List Nat → Option Nat
  | [] => none
  | x :: r => some (r.foldl min x)

/-- Wählt aus den Alternativen nach der Lesart; `none` bei leerer Liste. -/
def waehle (l : Lesart) (xs : List Nat) : Option Nat :=
  match xs with
  | [] => none
  | _ =>
    match l with
    | .hoeherer => some (hoechste xs)
    | .niedrigerer => niedrigste xs

/-- Die Höchstgrenze der Geldstrafe in Cent. Hat der Absatz „höher“ ausdrücklich, gilt die höchste Alternative; sonst entscheidet die Lesart. `none`: kein Rahmen im Modell oder keine Alternative berechenbar. -/
def hoechstbetrag (v : Verstoss) (t : Taeter) (l : Lesart) (nutzenCent umsatzCent : Option Nat) : Option Nat :=
  match rahmen v t with
  | none => none
  | some r => waehle (if r.hoeherAusdruecklich then .hoeherer else l) (alternativen r nutzenCent umsatzCent)

/-- Darf die FMA den Schwellenwert des Art 19 Abs 8 MAR auf diesen Wert (Cent) ändern? Nur auf 50 000 Euro (Anheben) oder 10 000 Euro (Senken), § 155 Abs 3. -/
def anpassungZulaessig (neuerWertCent : Nat) : Bool :=
  decide (neuerWertCent = 5000000) || decide (neuerWertCent = 1000000)

/-! ## Sätze -/

theorem foldl_min_le (r : List Nat) : ∀ x, r.foldl min x ≤ x := by
  induction r with
  | nil => intro x; exact Nat.le_refl x
  | cons a r ih =>
    intro x
    simp only [List.foldl]
    have := ih (min x a)
    omega

theorem le_foldl_max (r : List Nat) : ∀ y, y ≤ r.foldl max y := by
  induction r with
  | nil => intro y; exact Nat.le_refl y
  | cons a r ih =>
    intro y
    simp only [List.foldl]
    have := ih (max y a)
    omega

/-- Der kleinste Wert einer Liste ist höchstens der größte. -/
theorem niedrigste_le_hoechste (xs : List Nat) (a : Nat) (h : niedrigste xs = some a) : a ≤ hoechste xs := by
  cases xs with
  | nil => simp [niedrigste] at h
  | cons x r =>
    simp only [niedrigste, Option.some.injEq] at h
    subst h
    unfold hoechste
    simp only [List.foldl]
    have h1 := foldl_min_le r x
    have h2 := le_foldl_max r (max 0 x)
    omega

/-- Die enge Lesart ist nie höher als die weite. -/
theorem lesarten_niedrigerer_hoechstens_hoeherer (v : Verstoss) (t : Taeter) (n u : Option Nat) (a b : Nat)
    (h1 : hoechstbetrag v t .niedrigerer n u = some a) (h2 : hoechstbetrag v t .hoeherer n u = some b) : a ≤ b := by
  unfold hoechstbetrag at h1 h2
  cases hr : rahmen v t with
  | none => simp [hr] at h1
  | some r =>
    simp only [hr] at h1 h2
    cases hh : r.hoeherAusdruecklich
    · simp only [hh] at h1 h2
      cases hx : alternativen r n u with
      | nil => simp [hx, waehle] at h1
      | cons x xs =>
        simp only [hx, waehle] at h1 h2
        have := niedrigste_le_hoechste (x :: xs) a h1
        cases h2
        exact this
    · simp only [hh] at h1 h2
      have := h1.symm.trans h2
      cases this
      exact Nat.le_refl _

/-- Hat der Absatz „höher“ ausdrücklich (§ 141), hängt das Ergebnis nicht von der Lesart ab; ausgewiesen: entfaltet `hoechstbetrag`. -/
theorem hoeherAusdruecklich_ohne_lesart (v : Verstoss) (t : Taeter) (r : Rahmen) (hr : rahmen v t = some r)
    (h : r.hoeherAusdruecklich = true) (l1 l2 : Lesart) (n u : Option Nat) :
    hoechstbetrag v t l1 n u = hoechstbetrag v t l2 n u := by
  simp [hoechstbetrag, hr, h]

/-- Gegen die juristische Person kennt das Modell für Art 21a MAR (§ 155 Abs 1 Z 6 bis 8) keinen Rahmen: § 156 Abs 3 nennt nur Art 14 bis 20; ausgewiesen. -/
theorem rahmen_luecke_z6bis8 : rahmen .uebermittlungArt21a .juristisch = none ∧ (rahmen .uebermittlungArt21a .natuerlich).isSome = true := by decide

/-- Bei ganzen Cent ist der Vergleich mit dem abgerundeten Umsatzanteil gleichwertig mit der Ungleichung `Betrag · 1000 ≤ Umsatz · Promille`. -/
theorem umsatzGrenze_gleichwertig (betrag umsatz p : Nat) :
    betrag ≤ umsatzGrenze umsatz p ↔ betrag * 1000 ≤ umsatz * p := by
  unfold umsatzGrenze
  rw [Nat.le_div_iff_mul_le (by decide)]

/-- Das Anheben auf 50 000 Euro und das Senken auf 10 000 Euro sind zulässig, andere Werte (zum Beispiel 20 000 Euro) nicht. -/
theorem anpassung_beispiele :
    anpassungZulaessig 5000000 = true ∧ anpassungZulaessig 1000000 = true ∧ anpassungZulaessig 2000000 = false := by decide

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang wird erreicht -/

theorem strafen_beispiele :
    -- § 141, natürliche Person, Nutzen 3 Millionen Euro: Zweifaches 6 Millionen Euro > 2 Millionen Euro; unabhängig von der Lesart
    hoechstbetrag .beteiligungspublizitaet .natuerlich .hoeherer (some 300000000) none = some 600000000 ∧
    hoechstbetrag .beteiligungspublizitaet .natuerlich .niedrigerer (some 300000000) none = some 600000000 ∧
    -- § 141, Nutzen 500 000 Euro: Zweifaches 1 Million Euro < 2 Millionen Euro: es gilt der höhere Betrag
    hoechstbetrag .beteiligungspublizitaet .natuerlich .niedrigerer (some 50000000) none = some 200000000 ∧
    -- § 154, Nutzen 3 Millionen Euro: Dreifaches 9 Millionen Euro gegen 5 Millionen Euro
    hoechstbetrag .insiderOderManipulation .natuerlich .hoeherer (some 300000000) none = some 900000000 ∧
    hoechstbetrag .insiderOderManipulation .natuerlich .niedrigerer (some 300000000) none = some 500000000 ∧
    -- § 155 Abs 1 Z 4, Nutzen nicht bezifferbar: 500 000 Euro
    hoechstbetrag .eigengeschaefteArt19 .natuerlich .hoeherer none none = some 50000000 ∧
    -- § 156 Abs 3 Z 1, Umsatz 200 Millionen Euro: 15 vH sind 30 Millionen Euro gegen 15 Millionen Euro
    hoechstbetrag .insiderOderManipulation .juristisch .hoeherer none (some 20000000000) = some 3000000000 ∧
    hoechstbetrag .insiderOderManipulation .juristisch .niedrigerer none (some 20000000000) = some 1500000000 ∧
    -- Art 17 ohne Nutzen und ohne Umsatz: nicht berechenbar
    hoechstbetrag .adHocArt17 .juristisch .hoeherer none none = none ∧
    -- Art 17 mit Umsatz 100 Millionen Euro: 2 vH sind 2 Millionen Euro
    hoechstbetrag .adHocArt17 .juristisch .hoeherer none (some 10000000000) = some 200000000 ∧
    -- Z 6 bis 8: 60 000 Euro gegen natürliche, kein Rahmen gegen juristische Person
    hoechstbetrag .uebermittlungArt21a .natuerlich .hoeherer none none = some 6000000 ∧
    hoechstbetrag .uebermittlungArt21a .juristisch .hoeherer none none = none := by
  decide

end AustrianLawLean.BoerseG.Strafen
