import AustrianLawLean.Grundlagen.Wertung

/-!
# Seeversicherung: Versicherungswert, Taxe, Unterversicherung und Übergang der Rechte (§§ 786, 792, 793, 804, 805 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 786 (`NOR12022323`), § 792 (`NOR12022329`), § 793 (`NOR40070080`), § 804 (`NOR12022341`), § 805 (`NOR12022342`).

Weiter zitiert (nicht Gegenstand dieses Moduls): Aufgehoben durch dRGBl. I S 307/1908: § 790 (`NOR12022327`), § 791 (`NOR12022328`). Höchstgrenze der Versicherungssumme: § 840 (`NOR12022377`). Die Vorbehalte in § 804: § 775 (`NOR12022312`), § 777 (`NOR12022314`).

Zum Vergleich und zum Ausschluss zitiert (geltende Fassung vom 24. Dezember 2026), VersVG (Gesetzesnummer `10001979`): § 186 (`NOR12037726`), § 56 (`NOR12026475`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Erster Titel und die Vorschriften über den Übergang der Rechte. Laut RIS in Kraft seit 1. März 1939 (§ 793 in der Fassung seit 1. Jänner 2007, BGBl. I Nr. 120/2005). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**§ 793 vor 2007.** Die Vorfassung (`NOR12022330`, bis 31. Dezember 2006) sagt in Abs 2 ‚kaufmännischer‘ statt ‚unternehmerischer Berechnung‘; sonst stimmt der Wortlaut überein. Das Modell braucht deshalb kein Datum.

**Versicherungsvertragsgesetz.** Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG). Seine Regeln werden nicht übernommen. Bei der Unterversicherung rechnet § 56 VersVG ebenfalls nach dem Verhältnis, aber ohne den Vorbehalt des Teilschadens; die Funktion ist deshalb eigens für § 792 geschrieben.

**Totalschaden.** § 792 nennt nur den teilweisen Schaden. Die Grenze der Versicherungssumme steht in § 840 Abs 1 (nicht in diesem Modul): „Der Versicherer haftet für den Schaden nur bis zur Höhe der Versicherungssumme.“ Nicht gerechnet sind die Kosten, die § 840 Abs 2 darüber hinaus ersetzt, und die Franchise des § 845.

**Fracht und Taxe (Lesart).** § 793 Abs 4 nimmt die Taxe nur „in bezug auf einen von dem Versicherer zu ersetzenden Schaden“ zurück. Ohne besondere Abrede rechnet das Modell deshalb den ganzen Schaden mit dem wahren Wert, auch die Grenze der Versicherungssumme (§ 786) und das Verhältnis (§ 792). Ob für die Gültigkeit der Versicherungssumme (§ 786 Abs 3) trotzdem die Taxe zählt, sagt der Absatz nicht ausdrücklich; `ueberversicherungCent` nimmt den Wert als Eingabe.

Zitate:
* **§ 786 UGB:**
  * § 786 Abs 1: „Der volle Wert des versicherten Gegenstandes ist der Versicherungswert.“
  * § 786 Abs 2: „Die Versicherungssumme kann den Versicherungswert nicht übersteigen.“
  * § 786 Abs 3: „Soweit die Versicherungssumme den Versicherungswert übersteigt (Überversicherung), hat die Versicherung keine rechtliche Geltung.“
* **§ 792 UGB:**
  * § 792: „Erreicht die Versicherungssumme den Versicherungswert nicht, so haftet der Versicherer im Falle eines teilweisen Schadens für den Betrag des letzteren nur nach dem Verhältnisse der Versicherungssumme zum Versicherungswerte.“
* **§ 793 UGB:**
  * § 793 Abs 1: „Wird durch Vereinbarung der Parteien der Versicherungswert auf eine bestimmte Summe (Taxe) festgestellt (taxierte Police), so ist die Taxe unter den Parteien für den Versicherungswert maßgebend.“
  * § 793 Abs 2: „Der Versicherer kann jedoch eine Herabsetzung der Taxe fordern, wenn sie wesentlich übersetzt ist; ist imaginärer Gewinn taxiert, so kann der Versicherer eine Herabsetzung der Taxe fordern, wenn sie den Gewinn übersteigt, der zur Zeit des Abschlusses des Vertrags nach unternehmerischer Berechnung möglicherweise zu erwarten war.“
  * § 793 Abs 3: „Eine Police mit der Bestimmung: „vorläufig taxiert“ wird, solange die Taxe nicht in eine feste verwandelt ist, einer nicht taxierten Police (offenen Police) gleichgeachtet.“
  * § 793 Abs 4: „Bei der Versicherung von Fracht ist die Taxe in bezug auf einen von dem Versicherer zu ersetzenden Schaden nur maßgebend, wenn es besonders bedungen ist.“
* **§ 804 UGB:**
  * § 804 Abs 1: „Hat der Versicherer seine Verpflichtungen erfüllt, so tritt er, soweit er einen Schaden vergütet hat, dessen Erstattung der Versicherte von einem Dritten zu fordern befugt ist, in die Rechte des Versicherten gegen den Dritten ein, jedoch unbeschadet der Vorschriften des § 775, Abs. 2, und des § 777, Abs. 2.“
  * § 804 Abs 2: „Der Versicherte ist verpflichtet, dem Versicherer, wenn er es verlangt, auf dessen Kosten eine öffentlich beglaubigte Anerkennungsurkunde über den Eintritt in die Rechte gegen den Dritten zu erteilen.“
  * § 804 Abs 3: „Der Versicherte ist verantwortlich für jede Handlung, durch die er jene Rechte beeinträchtigt.“
* **§ 805 UGB:**
  * § 805 Abs 1: „Ist eine Forderung versichert, zu deren Deckung eine den Gefahren der See ausgesetzte Sache dient, so ist der Versicherte im Falle eines Schadens verpflichtet, dem Versicherer, nachdem dieser seine Verpflichtungen erfüllt hat, seine Rechte gegen den Schuldner insoweit abzutreten, als der Versicherer Ersatz geleistet hat.“
  * § 805 Abs 2: „Der Versicherte ist nicht verpflichtet, die ihm gegen den Schuldner zustehenden Rechte geltend zu machen, bevor er den Versicherer in Anspruch nimmt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen dieses Pakets (§§ 779 bis 814): 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz, ‚Transportversicherung‘ 33 und 120 (Justiz; im Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen), VwGH und VfGH zur Seeversicherung 0. Zu §§ 786, 792, 793, 805 nichts. Zu § 804:
* OGH RS0081844 (6Ob590/88) betrifft den Forderungsübergang nach den Allgemeinen Österreichischen See-Transportversicherungs-Bedingungen als Vorwegabtretung; die Begründung der Entscheidung steht unter ‚Spannungen‘. Die Suche nach ‚Taxe‘, ‚Überversicherung‘ und ‚Doppelversicherung‘ fand sonst Entscheidungen zum VersVG (§§ 51, 57, 59), das hier nicht gilt; sie sind nicht übertragen.

## Spannungen

### Der OGH verneint 1989 für die Seeversicherung einen gesetzlichen Forderungsübergang wie in § 67 VersVG, § 804 Abs 1 ordnet einen Eintritt an
**Art:** Höchstgericht

**Wortlaut:** § 804 Abs 1 UGB (NOR12022341): „Hat der Versicherer seine Verpflichtungen erfüllt, so tritt er, soweit er einen Schaden vergütet hat, dessen Erstattung der Versicherte von einem Dritten zu fordern befugt ist, in die Rechte des Versicherten gegen den Dritten ein, jedoch unbeschadet der Vorschriften des § 775, Abs. 2, und des § 777, Abs. 2.“

**Rechtsprechung:** OGH 6Ob590/88, 30. November 1989, ECLI:AT:OGH0002:1989:0060OB00590.88.1130.000: »Das Handelsgesetzbuch enthält in seinem Vierten Buch im Zehnten Abschnitt (§§ 778 ff) keine dem § 67 VersVG entsprechende Regelung eines gesetzlichen Forderungsüberganges.«

**Modell:** Es folgt dem Wortlaut (`eintrittCent`, `uebergang_804`). Die Entscheidung nennt § 804 nicht; sie betraf eine Beförderung auf Donau und See, mit Klage aus einem Frachtvertrag.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 793 Abs 2 sagt nicht, auf welchen Betrag die Taxe herabzusetzen ist; das Modell nimmt ihn als Eingabe.
* § 792 rechnet den Teilschaden nach dem Verhältnis, ohne Rundungsregel; das Modell gibt beide Grenzen.
* § 804 Abs 1 lässt die §§ 775 Abs 2 und 777 Abs 2 unberührt; das Modell nimmt ein Vorrecht der Schiffsgläubiger als Eingabe und rechnet dann keinen Betrag.

## Befunde

* **Befund:** Gezahlt wird nie mehr als der Schaden, die Versicherungssumme und der Wert; ist zu niedrig versichert, gibt es bei einem Teilschaden nur den Anteil. Als Wert gilt die im Vertrag festgelegte Summe (‚Taxe‘), bei Fracht für den Schaden nur, wenn das besonders ausgemacht ist (`nie_mehr_als_schaden_summe_wert`, `unterversicherung_792`, `fracht_ohne_abrede_793`).
* **Befund:** Hat der Versicherer gezahlt, gehen die Ansprüche gegen den Schädiger auf ihn über; haben Schiffsgläubiger (Gläubiger mit Pfandrecht am Schiff oder an der Ladung) ein Vorrecht daran, bleibt der Betrag offen (`uebergang_804`).

## Nicht modelliert

* @nicht-modelliert 10001702/p786/abs1: Begriffsbestimmung ohne Rechnung; der volle Wert ist eine Eingabe (`wahrerWertCent`).
* Das Maß der Verantwortlichkeit nach § 804 Abs 3.
* Der Rang nach §§ 775 Abs 2, 777 Abs 2 (Schiffsgläubiger).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 786, 792, 793, 804, 805 UGB (Seeversicherung: Versicherungswert, Taxe, Unterversicherung, Übergang der Rechte) | `versicherungswert_793`, `unterversicherung_792`, `nie_mehr_als_schaden_summe_wert`, `uebergang_804`

namespace AustrianLawLean.UGB.SeeversicherungEntschaedigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Versicherungswert, Taxe, Überversicherung (§§ 786, 793) -/

/-- Eine verlangte Herabsetzung der Taxe (§ 793 Abs 2). `herabgesetztAufCent`: Auf welchen Betrag herabgesetzt wird, sagt der Text nicht (‚none‘: offen). -/
structure Herabsetzung where
  gefordert : Bool
  /-- Grund (§ 793 Abs 2): die Taxe ist wesentlich übersetzt, oder bei taxiertem imaginärem Gewinn übersteigt sie den erwartbaren Gewinn. -/
  grund : Wertung
  herabgesetztAufCent : Option Nat
  deriving DecidableEq, Repr

/-- Der Grund der Herabsetzung: bei imaginärem Gewinn, ob die Taxe den zur Zeit des Abschlusses nach unternehmerischer Berechnung erwartbaren Gewinn übersteigt; sonst, ob die Taxe wesentlich übersetzt ist.

@key 10001702/p793/abs2 -/
def grund793 (wesentlichUebersetzt : Wertung) : Option (Nat × Nat) → Wertung
  | some (taxeGewinnCent, erwartbarCent) => Wertung.ofBool (decide (erwartbarCent < taxeGewinnCent))
  | none => wesentlichUebersetzt

/-- Eine Versicherung in Cent. `wahrerWertCent`: der Versicherungswert ohne Taxe (§§ 795 ff). `vorlaeufig`: vorläufig taxiert, die Taxe nicht in eine feste verwandelt. -/
structure Police where
  wahrerWertCent : Nat
  taxeCent : Option Nat
  vorlaeufig : Bool
  summeCent : Nat
  herabsetzung : Herabsetzung
  deriving DecidableEq, Repr

/-- Die Taxe nach der Herabsetzung (‚none‘: offen); nie über der Taxe. -/
def taxeNachHerabsetzung (taxeCent : Nat) (h : Herabsetzung) : Option Nat :=
  let herab := h.herabgesetztAufCent.map (min taxeCent)
  if h.gefordert then
    match h.grund with
    | .nein => some taxeCent
    | .ja => herab
    | .offen => if herab = some taxeCent then some taxeCent else none
  else some taxeCent

/-- Der Versicherungswert: die maßgebende Taxe (§ 793 Abs 1, 2), ohne feste Taxe der wahre Wert (Abs 3).

@key 10001702/p793/abs1
@key 10001702/p793/abs3 -/
def versicherungswert (p : Police) : Option Nat :=
  match p.taxeCent with
  | some t => if p.vorlaeufig then some p.wahrerWertCent else taxeNachHerabsetzung t p.herabsetzung
  | none => some p.wahrerWertCent

/-- § 793 Abs 4: Bei der Frachtversicherung ist die Taxe für einen zu ersetzenden Schaden nur maßgebend, wenn es besonders bedungen ist.

@key 10001702/p793/abs4 -/
def schadenswert (p : Police) (fracht besondersBedungen : Bool) : Option Nat :=
  if fracht && !besondersBedungen then some p.wahrerWertCent else versicherungswert p

/-- § 786 Abs 2, 3: Soweit die Versicherungssumme den Versicherungswert übersteigt, gilt sie nicht.

@key 10001702/p786/abs2
@key 10001702/p786/abs3 -/
def wirksameSumme (summeCent wertCent : Nat) : Nat := min summeCent wertCent

def ueberversicherungCent (summeCent wertCent : Nat) : Nat := summeCent - wertCent

/-! ## Entschädigung (§§ 786, 792) -/

/-- Der Betrag mit Rundungsspanne: abgerundet und aufgerundet (die Rundung eines Bruchteils ist nicht geregelt). -/
structure Spanne where
  untereCent : Nat
  obereCent : Nat
  deriving DecidableEq, Repr

/-- Die Entschädigung für `schadenCent` (ohne die Kosten des § 840 Abs 2 und ohne die Franchise des § 845): nie mehr als der Schaden, die wirksame Versicherungssumme und der Wert. Bei Unterversicherung und teilweisem Schaden nur nach dem Verhältnis Summe zu Wert (§ 792). Ein Schaden ab der Höhe des Werts ist ein Totalschaden; dort ergibt dieselbe Rechnung die wirksame Versicherungssumme (Grenze aus § 840 Abs 1, § 792 sagt dazu nichts).

@key 10001702/p792/t1 -/
def entschaedigung (summeCent wertCent schadenCent : Nat) : Spanne :=
  let d := min schadenCent wertCent
  let s := wirksameSumme summeCent wertCent
  ⟨d * s / wertCent, (d * s + wertCent - 1) / wertCent⟩

/-- Die Entschädigung aus einer Police, mit dem für den Schaden maßgebenden Wert (bei Fracht ohne Abrede dem wahren Wert, Lesart im Kopf). `schadenCent` ist an diesem Wert zu messen: Beim Totalschaden einer taxierten Police ist die ganze Taxe einzugeben (§ 793 Abs 1), nicht der wahre Wert. ‚none‘: dieser Wert steht nicht fest. -/
def ausPolice (p : Police) (schadenCent : Nat) (fracht besondersBedungen : Bool) : Option Spanne :=
  (schadenswert p fracht besondersBedungen).map fun w => entschaedigung p.summeCent w schadenCent

/-! ## Übergang der Rechte (§§ 804, 805) -/

/-- § 804 Abs 1: Hat der Versicherer seine Verpflichtungen erfüllt, tritt er, soweit er den Schaden vergütet hat, in die Rechte gegen den Dritten ein, unbeschadet der §§ 775 Abs 2 und 777 Abs 2. Der Eintritt findet auch bei einem Vorrecht der Schiffsgläubiger statt und schadet ihnen nur nicht; offen bleibt dann allein der Betrag. ‚none‘: nicht erfüllt, oder `vorrechtSchiffsglaeubiger` (Schiffsgläubiger sind an der Forderung gegen den Dritten berechtigt) ist ‚ja‘ oder ‚offen‘.

@key 10001702/p804/abs1 -/
def eintrittCent (erfuellt : Bool) (vorrechtSchiffsglaeubiger : Wertung) (verguetetCent anspruchGegenDrittenCent : Nat) :
    Option Nat :=
  if erfuellt && decide (vorrechtSchiffsglaeubiger = .nein) then some (min verguetetCent anspruchGegenDrittenCent) else none

/-- § 804 Abs 3: Der Versicherte ist für jede Handlung verantwortlich, durch die er die auf den Versicherer übergegangenen Rechte beeinträchtigt. Das Maß der Verantwortlichkeit steht dort nicht. ‚offen‘: vor der Erfüllung (kein Eintritt) oder ohne festgestellte Beeinträchtigung sagt der Absatz nichts.

@key 10001702/p804/abs3 -/
def verantwortlich804 (erfuellt : Bool) (rechteBeeintraechtigt : Wertung) : Wertung :=
  if erfuellt && decide (rechteBeeintraechtigt = .ja) then .ja else .offen

/-- Stand der Anerkennungsurkunde. -/
inductive Urkunde where
  | nichtVerlangt
  /-- Öffentlich beglaubigte Anerkennungsurkunde auf Kosten des Versicherers geschuldet. -/
  | geschuldetAufKostenDesVersicherers
  deriving DecidableEq, Repr

/-- § 804 Abs 2: Nur auf Verlangen des Versicherers.

@key 10001702/p804/abs2 -/
def anerkennungsurkunde (versichererVerlangt : Bool) : Urkunde :=
  if versichererVerlangt then .geschuldetAufKostenDesVersicherers else .nichtVerlangt


/-- § 805 Abs 1: Ist eine Forderung versichert, die durch eine den Seegefahren ausgesetzte Sache gedeckt ist, hat der Versicherte nach Erfüllung durch den Versicherer seine Rechte gegen den Schuldner abzutreten, soweit der Versicherer Ersatz geleistet hat. ‚none‘: keine solche Lage.

@key 10001702/p805/abs1 -/
def abzutretenCent (forderungDurchSeesacheGedeckt erfuellt : Bool) (geleistetCent forderungCent : Nat) : Option Nat :=
  if forderungDurchSeesacheGedeckt && erfuellt then some (min geleistetCent forderungCent) else none

/-- § 805 Abs 2: Muss der Versicherte zuerst gegen den Schuldner vorgehen? Bei der gedeckten Forderung ‚nein‘; sonst sagt der Text nichts.

@key 10001702/p805/abs2 -/
def mussZuerstSchuldnerBelangen (forderungDurchSeesacheGedeckt : Bool) : Wertung :=
  if forderungDurchSeesacheGedeckt then .nein else .offen

/-! ## Sätze -/

/-- Muster: Wert 100 000,00 EUR, ohne Taxe. -/
def musterPolice : Police := ⟨10000000, none, false, 8000000, ⟨false, .offen, none⟩⟩

/-- **Befund (§ 793 Abs 2):** Bei taxiertem imaginärem Gewinn zählt die Überschreitung (streng), sonst die wesentliche Übersetzung. -/
theorem grund_793 :
    grund793 .nein (some (101, 100)) = .ja ∧ grund793 .ja (some (100, 100)) = .nein ∧
      grund793 .ja none = .ja ∧ grund793 .offen none = .offen := by decide

/-- **Befund (§ 793):** Die Taxe ist maßgebend; vorläufig taxiert zählt nicht; die Herabsetzung braucht Verlangen und Grund und bleibt ohne Betrag offen. -/
theorem versicherungswert_793 :
    versicherungswert { musterPolice with taxeCent := some 12000000 } = some 12000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, vorlaeufig := true } = some 10000000 ∧
      versicherungswert musterPolice = some 10000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .ja, some 11000000⟩ } = some 11000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .ja, some 13000000⟩ } = some 12000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .nein, some 11000000⟩ } = some 12000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨false, .ja, some 11000000⟩ } = some 12000000 ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .ja, none⟩ } = none ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .offen, some 11000000⟩ } = none ∧
      versicherungswert { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .offen, some 12000000⟩ } = some 12000000 := by
  decide

/-- **Befund (§ 793 Abs 4):** Bei Fracht zählt die Taxe für den Schaden nur mit besonderer Abrede. -/
theorem fracht_taxe_793 :
    schadenswert { musterPolice with taxeCent := some 12000000 } true false = some 10000000 ∧
      schadenswert { musterPolice with taxeCent := some 12000000 } true true = some 12000000 ∧
      schadenswert { musterPolice with taxeCent := some 12000000 } false false = some 12000000 := by decide

/-- **Befund (§ 786 Abs 2, 3):** Die Versicherungssumme wirkt nur bis zum Wert. -/
theorem ueberversicherung_786 :
    wirksameSumme 12000000 10000000 = 10000000 ∧ ueberversicherungCent 12000000 10000000 = 2000000 ∧
      wirksameSumme 8000000 10000000 = 8000000 ∧ ueberversicherungCent 8000000 10000000 = 0 := by decide

/-- **Befund (§ 792):** Wert 100 000, Summe 80 000: Teilschaden 50 000 ergibt 40 000, Totalschaden 80 000. -/
theorem unterversicherung_792 :
    entschaedigung 8000000 10000000 5000000 = ⟨4000000, 4000000⟩ ∧
      entschaedigung 8000000 10000000 10000000 = ⟨8000000, 8000000⟩ ∧
      entschaedigung 8000000 10000000 15000000 = ⟨8000000, 8000000⟩ ∧
      entschaedigung 10000000 10000000 5000000 = ⟨5000000, 5000000⟩ ∧
      entschaedigung 2 3 1 = ⟨0, 1⟩ ∧
      entschaedigung 2 3 2 = ⟨1, 2⟩ ∧
      entschaedigung 12000000 10000000 3000000 = ⟨3000000, 3000000⟩ ∧
      entschaedigung 12000000 10000000 15000000 = ⟨10000000, 10000000⟩ := by decide

/-- **Befund (§§ 786, 792):** Auch aufgerundet nie mehr als Schaden, Versicherungssumme und Wert. -/
theorem nie_mehr_als_schaden_summe_wert (summeCent wertCent schadenCent : Nat) :
    (entschaedigung summeCent wertCent schadenCent).obereCent ≤ schadenCent ∧
      (entschaedigung summeCent wertCent schadenCent).obereCent ≤ summeCent ∧
      (entschaedigung summeCent wertCent schadenCent).obereCent ≤ wertCent := by
  show (min schadenCent wertCent * min summeCent wertCent + wertCent - 1) / wertCent ≤ schadenCent ∧
    (min schadenCent wertCent * min summeCent wertCent + wertCent - 1) / wertCent ≤ summeCent ∧
    (min schadenCent wertCent * min summeCent wertCent + wertCent - 1) / wertCent ≤ wertCent
  by_cases hw : wertCent = 0
  · subst hw; simp
  have grenze : ∀ x, min schadenCent wertCent * min summeCent wertCent ≤ x * wertCent →
      (min schadenCent wertCent * min summeCent wertCent + wertCent - 1) / wertCent ≤ x := by
    intro x hx
    apply Nat.le_of_lt_succ
    rw [Nat.div_lt_iff_lt_mul (Nat.pos_of_ne_zero hw), Nat.succ_mul]
    omega
  have h1 := grenze (min schadenCent wertCent) (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
  have h2 := grenze (min summeCent wertCent) (by
    rw [Nat.mul_comm (min summeCent wertCent)]
    exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _))
  omega

/-- **Befund (§ 793 Abs 2 mit § 792):** Die Police rechnet mit der maßgebenden Taxe. -/
theorem aus_police_beispiele :
    ausPolice { musterPolice with taxeCent := some 16000000 } 4000000 false false = some ⟨2000000, 2000000⟩ ∧
      ausPolice musterPolice 4000000 false false = some ⟨3200000, 3200000⟩ ∧
      ausPolice { musterPolice with taxeCent := some 16000000 } 4000000 true true = some ⟨2000000, 2000000⟩ ∧
      ausPolice { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .ja, none⟩ } 4000000 false false = none := by
  decide

/-- **Befund (§ 793 Abs 4):** Fracht ohne Abrede: Die Taxe (80 000 oder 120 000) ändert nichts, beim Teil- wie beim Totalschaden, auch nicht eine offene Herabsetzung; mit Abrede kappt die Taxe. -/
theorem fracht_ohne_abrede_793 :
    ausPolice { musterPolice with summeCent := 10000000, taxeCent := some 8000000 } 10000000 true false =
        some ⟨10000000, 10000000⟩ ∧
      ausPolice { musterPolice with summeCent := 10000000, taxeCent := some 8000000 } 5000000 true false =
        some ⟨5000000, 5000000⟩ ∧
      ausPolice { musterPolice with summeCent := 10000000, taxeCent := some 12000000 } 5000000 true false =
        some ⟨5000000, 5000000⟩ ∧
      ausPolice { musterPolice with taxeCent := some 16000000 } 4000000 true false = some ⟨3200000, 3200000⟩ ∧
      ausPolice { musterPolice with taxeCent := some 12000000, herabsetzung := ⟨true, .ja, none⟩ } 4000000 true false =
        some ⟨3200000, 3200000⟩ ∧
      ausPolice { musterPolice with summeCent := 10000000, taxeCent := some 8000000 } 10000000 true true =
        some ⟨8000000, 8000000⟩ := by decide

/-- **Befund (§ 804 Abs 1, 2):** Der Eintritt ist auf das Vergütete und den Anspruch beschränkt und braucht die Erfüllung; bei einem möglichen Vorrecht der Schiffsgläubiger bleibt der Betrag offen. -/
theorem uebergang_804 :
    eintrittCent true .nein 300 500 = some 300 ∧ eintrittCent true .nein 500 300 = some 300 ∧
      eintrittCent false .nein 300 500 = none ∧ eintrittCent true .ja 300 500 = none ∧
      eintrittCent true .offen 300 500 = none ∧
      anerkennungsurkunde true = .geschuldetAufKostenDesVersicherers ∧ anerkennungsurkunde false = .nichtVerlangt := by decide

/-- **Befund (§ 804 Abs 3):** Nach der Erfüllung haftet der Versicherte für eine Beeinträchtigung der Rechte. -/
theorem verantwortlich_804 :
    verantwortlich804 true .ja = .ja ∧ verantwortlich804 false .ja = .offen ∧ verantwortlich804 true .nein = .offen ∧
      verantwortlich804 true .offen = .offen := by decide

/-- **Befund (§ 805):** Abtretung bis zum geleisteten Ersatz; kein Vorgehen gegen den Schuldner zuerst. -/
theorem abtretung_805 :
    abzutretenCent true true 300 500 = some 300 ∧ abzutretenCent true true 500 300 = some 300 ∧
      abzutretenCent true false 300 500 = none ∧ abzutretenCent false true 300 500 = none ∧
      mussZuerstSchuldnerBelangen true = .nein ∧ mussZuerstSchuldnerBelangen false = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungEntschaedigung
