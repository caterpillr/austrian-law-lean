import AustrianLawLean.Grundlagen.Datum

/-!
# Unterhalt nach der Auflösung der eingetragenen Partnerschaft (§§ 20 bis 23 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 20 (`NOR40112721`), § 21 (`NOR40112722`), § 22
(`NOR40112723`), § 23 (`NOR40112724`). Eine zum 1. Jänner 2027 oder später kundgemachte Fassung gibt es im RIS
nicht.

Zitate:
* **§ 20 Abs 1 EPG:** „Der allein oder überwiegend schuldige eingetragene Partner hat dem anderen, soweit dessen
  Einkünfte aus Vermögen und die Erträgnisse einer Erwerbstätigkeit, die von ihm den Umständen nach erwartet
  werden kann, nicht ausreichen, den nach den Lebensverhältnissen der eingetragenen Partner angemessenen
  Unterhalt zu gewähren.“
* **§ 20 Abs 2 EPG (Auszug):** „Wenn der allein oder überwiegend schuldige eingetragene Partner durch Gewährung
  des in Abs. 1 bestimmten Unterhalts bei Berücksichtigung seiner sonstigen Verpflichtungen den eigenen
  angemessenen Unterhalt gefährdet, braucht er nur so viel zu leisten, als es mit Rücksicht auf die Bedürfnisse
  und die Vermögens- und Erwerbsverhältnisse beider Teile der Billigkeit entspricht. […] Ein eingetragener
  Partner ist bei Gefährdung des eigenen angemessenen Unterhalts von der Unterhaltspflicht ganz befreit, wenn der
  andere den Unterhalt aus dem Stamm seines Vermögens bestreiten kann.“
* **§ 20 Abs 3 EPG:** „Sind beide eingetragenen Partner schuldig, trägt aber keiner die überwiegende Schuld, so
  kann dem eingetragenen Partner, der sich nicht selbst erhalten kann, ein Beitrag zu seinem Unterhalt
  zugebilligt werden, wenn und soweit dies mit Rücksicht auf die Bedürfnisse und die Vermögens- und
  Erwerbsverhältnisse sowie Unterhaltspflichten des anderen Teils der Billigkeit entspricht. Die Beitragspflicht
  kann zeitlich beschränkt werden.“
* **§ 20 Abs 4 EPG (Auszug):** „Hat sich ein eingetragener Partner während eingetragener Partnerschaft auf Grund
  ihrer einvernehmlichen Gestaltung der Haushaltsführung oder der Betreuung eines Angehörigen eines der
  eingetragenen Partner gewidmet und kann ihm auf Grund des dadurch bedingten Mangels an Erwerbsmöglichkeiten
  […] nicht zugemutet werden, sich ganz oder zum Teil selbst zu erhalten, so hat ihm insoweit der andere Teil
  unabhängig vom Verschulden den Unterhalt nach dessen Lebensbedarf zu gewähren. Wird der Unterhaltsanspruch
  gerichtlich festgesetzt, so hat ihn das Gericht jeweils auf längstens drei Jahre zu befristen, wenn erwartet
  werden kann, dass der bedürftige eingetragene Partner danach in der Lage sein wird, seinen Unterhalt,
  insbesondere durch eine zumutbare Erwerbstätigkeit, zu sichern. […] Abs. 2 erster und zweiter Satz gilt
  entsprechend.“
* **§ 21 Abs 1 EPG:** „Enthält das Urteil keinen Schuldausspruch, so hat der eingetragene Partner, der die
  Auflösung der eingetragenen Partnerschaft verlangt hat, dem anderen Unterhalt zu gewähren, wenn und soweit dies
  mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse beider Teile und der
  unterhaltspflichtigen Verwandten des berechtigten eingetragenen Partners der Billigkeit entspricht. § 20 Abs. 2
  gilt entsprechend.“
* **§ 21 Abs 2 Satz 1 EPG:** „Der auf Grund einer Vereinbarung nach § 15 Abs. 5 geschuldete Unterhalt ist einem
  gesetzlichen Unterhalt gleichzuhalten, soweit er den Lebensverhältnissen beider eingetragener Partner
  angemessen ist.“
* **§ 21 Abs 3 Satz 1 EPG:** „Ein unterhaltsberechtigter eingetragener Partner, der infolge eigenen Verschuldens
  bedürftig ist, kann nur den notdürftigen Unterhalt verlangen.“
* **§ 22 Abs 1 Satz 1 und 2 EPG:** „Der Unterhalt ist durch Zahlung einer Geldrente zu gewähren. Die Rente ist
  monatlich im Voraus zu entrichten.“
* **§ 22 Abs 3 EPG:** „Der Verpflichtete schuldet den vollen Monatsbetrag auch dann, wenn der Berechtigte im Lauf
  des Monats stirbt.“
* **§ 22 Abs 5 EPG:** „Für die Vergangenheit kann der Berechtigte Erfüllung oder Schadenersatz wegen
  Nichterfüllung erst von der Zeit an fordern, in der der Verpflichtete in Verzug gekommen oder der
  Unterhaltsanspruch rechtshängig geworden ist.“
* **§ 23 Abs 1 und 2 EPG:** „(1) Die Unterhaltspflicht erlischt mit der Schließung einer Ehe oder der Begründung
  einer neuen eingetragenen Partnerschaft des Berechtigten. (2) Der Berechtigte verwirkt den Unterhaltsanspruch,
  wenn er sich nach der Auflösung der eingetragenen Partnerschaft einer schweren Verfehlung gegen den
  Verpflichteten schuldig macht oder gegen dessen Willen einen ehrlosen oder unsittlichen Lebenswandel führt.“
* **§ 23 Abs 3 Satz 1 und 2 EPG:** „Der Unterhaltsanspruch erlischt mit dem Tod des Berechtigten. Nur soweit er
  auf Erfüllung oder Schadenersatz wegen Nichterfüllung für die Vergangenheit gerichtet ist oder sich auf
  Beträge bezieht, die beim Tod des Berechtigten fällig sind, bleibt er auch nachher bestehen.“
* **§ 23 Abs 4 EPG:** „Mit dem Tod des Verpflichteten geht die Unterhaltspflicht auf die Erben als
  Nachlassverbindlichkeit über. Der Erbe haftet ohne die Beschränkungen des § 20 Abs. 2. Der Berechtigte muss sich
  jedoch die Herabsetzung der Rente auf einen Betrag gefallen lassen, der bei Berücksichtigung der Verhältnisse
  des Erben und der Ertragsfähigkeit des Nachlasses der Billigkeit entspricht. Eine Beitragspflicht nach § 20
  Abs. 3 erlischt mit dem Tod des Verpflichteten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §20"`, `"EPG §21"` (beim Gericht `Justiz`): keine Treffer. Zu §§ 22 und 23 nicht
eigens abgefragt. Die Rechtsprechung zu den entsprechenden Regeln des EheG wurde nicht abgefragt und nicht auf
das EPG übertragen.

## Befunde

* **Wer unter welcher Schuldlage zahlt (`anspruchsarten_beispiele`):** Der allein oder überwiegend schuldige Partner
  schuldet den angemessenen Unterhalt (§ 20 Abs 1), bei gleicher Schuld gibt es nur einen Beitrag nach Billigkeit
  (§ 20 Abs 3), und ohne Schuldausspruch zahlt der Partner, der die Auflösung verlangt hat, nach Billigkeit
  (§ 21 Abs 1; `zahler_beispiele`). Der überwiegend schuldige Berechtigte hat aus Schuldlage keinen Anspruch.
  Daneben besteht bei Haushaltsführung oder Betreuung der Anspruch nach § 20 Abs 4 unabhängig vom
  Verschulden (`abs4_neben_schuld`).
* **Betrag in Cent (`betrag_hoechstens_fehlbetrag`, `betrag_monoton_in_einkuenften`):** Der Fehlbetrag ist der
  angemessene Unterhalt abzüglich der zurechenbaren Einkünfte; gefährdet die Zahlung den eigenen angemessenen
  Unterhalt des Verpflichteten, wird er auf den Billigkeitsbetrag begrenzt, und er ist ganz befreit, wenn der
  Berechtigte aus dem Stamm seines Vermögens leben kann (`befreit_bei_vermoegensstamm`). Mehr eigene Einkünfte
  erhöhen den Betrag nie (er sinkt oder bleibt gleich).
* **Der Erbe haftet nach Billigkeit, aber ohne § 20 Abs 2 (`nach_tod_verpflichteter`):** Außer der Beitragspflicht
  nach § 20 Abs 3 (sie erlischt) geht jede Unterhaltspflicht auf den Erben über; der Berechtigte muss sich die
  Herabsetzung auf den Billigkeitsbetrag gefallen lassen (`erbe_hoechstens_rente`).
* **Voller Monatsbetrag (`voller_monat_bei_tod`):** Stirbt der Berechtigte im Lauf des Monats, schuldet der
  Verpflichtete den vollen Monatsbetrag; das Modell rechnet nicht taggenau (`summe_bis_tod`).
* **Rückwirkend nur ab Verzug oder Rechtshängigkeit (`rueckwirkend_frueherer_tag`):** Für die Vergangenheit kann
  der Berechtigte erst ab dem früheren der beiden Zeitpunkte Erfüllung fordern.

**Annahmen:** (1) Geld in Cent. (2) Zurechenbare Einkünfte, angemessener Unterhalt, Lebensbedarf, Billigkeitsbetrag
und die Gefährdung des eigenen angemessenen Unterhalts sind Wertungen und daher Parameter; das Gesetz gibt keine
Formel. (3) Der Fehlbetrag ist `angemessen - zurechenbar` (mit Klemmung bei 0); „soweit … nicht ausreichen“ heißt
im Modell die Differenz. (4) Die Schuldlage ergibt sich aus dem Schuldausspruch nach § 17 (`EPG.Aufloesung.Schuldausspruch`); die
Zuordnung (wer Kläger, wer Berechtigter ist) ist nicht modelliert, `Schuldlage` wird als Parameter gegeben.

## Nicht modelliert

* Die Höhe des Billigkeitsbetrags und des Lebensbedarfs, die Bemessung im Einzelnen, die Abfindung in Kapital
  (§ 22 Abs 2), die Sicherheitsleistung (§ 22 Abs 1), die Haftung der Verwandten (§ 22 Abs 4), das
  Bestattungskostenrecht (§ 23 Abs 3 Satz 3), die Rechtsprechung zur Umstandsklausel und zur Verwirkung.
* Die Zeitdauer der Befristung bei gerichtlicher Festsetzung im Einzelnen; das Modell kennt nur die gesetzliche
  Höchstgrenze von drei Jahren (`befristung`).
* § 21 Abs 2 Satz 2 und 3 (Unterhalt mangels Vereinbarung nach § 15 Abs 5), § 21 Abs 3 Satz 2 (Mehrbedarf), der
  Notunterhalt im Einzelnen, § 20 Abs 4 Satz 3 und 4 (Minderung wegen Unbilligkeit).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EPG.Unterhalt

open Grundlagen

/-! ## Welcher Anspruch besteht (§§ 20 Abs 1, 3, 4, 21) -/

/-- Die Lage nach dem Urteil oder der Vereinbarung, aus der Sicht von Verpflichtetem und Berechtigtem. -/
inductive Schuldlage where
  /-- Der in Anspruch genommene Partner ist allein oder überwiegend schuldig (§ 20 Abs 1). -/
  | verpflichteterSchuldig
  /-- Beide sind schuldig, keiner überwiegend (§ 20 Abs 3). -/
  | beideKeinerUeberwiegt
  /-- Der Berechtigte ist allein oder überwiegend schuldig. -/
  | berechtigterSchuldig
  /-- Das Urteil enthält keinen Schuldausspruch (§ 21 Abs 1). -/
  | keinSchuldausspruch
  /-- Auflösung nach § 15 Abs 5 mit wirksamer Vereinbarung über den Unterhalt (§ 21 Abs 2 Satz 1). -/
  | einvernehmlichMitVereinbarung
  /-- Auflösung nach § 15 Abs 5 ohne rechtswirksame Vereinbarung (§ 21 Abs 2 Satz 2). -/
  | einvernehmlichOhneVereinbarung
  deriving DecidableEq, Repr

/-- Die Art des Unterhaltsanspruchs nach der Auflösung. -/
inductive Anspruchsart where
  /-- Angemessener Unterhalt nach den Lebensverhältnissen (§ 20 Abs 1). -/
  | angemessenerUnterhalt
  /-- Beitrag zum Unterhalt nach Billigkeit bei gleichem Verschulden (§ 20 Abs 3). -/
  | beitragBeiGleichemVerschulden
  /-- Unterhalt nach dem Lebensbedarf, unabhängig vom Verschulden (§ 20 Abs 4). -/
  | verschuldensunabhaengig
  /-- Unterhalt nach Billigkeit (§ 21 Abs 1 und Abs 2 Satz 2). -/
  | billigkeitsunterhalt
  /-- Unterhalt aus einer Vereinbarung nach § 15 Abs 5, einem gesetzlichen gleichgehalten (§ 21 Abs 2). -/
  | vereinbarterUnterhalt
  deriving DecidableEq, Repr

/-- Welche Ansprüche aus der Schuldlage bestehen (dem Grunde nach; die Voraussetzung der Bedürftigkeit und
    die Höhe sind Wertungen). `abs4`: die Voraussetzungen des § 20 Abs 4 liegen vor (Widmung der Haushaltsführung
    oder Betreuung, dadurch Mangel an Erwerbsmöglichkeiten). -/
def anspruchsarten (l : Schuldlage) (abs4 : Bool) : List Anspruchsart :=
  (match l with
    | .verpflichteterSchuldig => [Anspruchsart.angemessenerUnterhalt]
    | .beideKeinerUeberwiegt => [Anspruchsart.beitragBeiGleichemVerschulden]
    | .berechtigterSchuldig => []
    | .keinSchuldausspruch => [Anspruchsart.billigkeitsunterhalt]
    | .einvernehmlichMitVereinbarung => [Anspruchsart.vereinbarterUnterhalt]
    | .einvernehmlichOhneVereinbarung => [Anspruchsart.billigkeitsunterhalt]) ++
  (if abs4 then [Anspruchsart.verschuldensunabhaengig] else [])

/-- Beispiele: jede Schuldlage; ohne Voraussetzungen des Abs 4 gibt es bei überwiegender Schuld des
    Berechtigten keinen Anspruch. -/
theorem anspruchsarten_beispiele :
    anspruchsarten .verpflichteterSchuldig false = [.angemessenerUnterhalt] ∧
    anspruchsarten .beideKeinerUeberwiegt false = [.beitragBeiGleichemVerschulden] ∧
    anspruchsarten .berechtigterSchuldig false = [] ∧
    anspruchsarten .keinSchuldausspruch false = [.billigkeitsunterhalt] ∧
    anspruchsarten .einvernehmlichMitVereinbarung false = [.vereinbarterUnterhalt] ∧
    anspruchsarten .einvernehmlichOhneVereinbarung false = [.billigkeitsunterhalt] := by
  decide

/-- Befund: Sind die Voraussetzungen des § 20 Abs 4 erfüllt, besteht der verschuldensunabhängige Anspruch
    neben dem aus der Schuldlage, auch wenn der Berechtigte allein oder überwiegend schuldig ist (er kann
    nach Abs 4 Satz 3 gemindert sein; das Modell rechnet das nicht). -/
theorem abs4_neben_schuld (l : Schuldlage) :
    Anspruchsart.verschuldensunabhaengig ∈ anspruchsarten l true := by
  cases l <;> simp [anspruchsarten]

/-- Wer den Unterhalt schuldet. -/
inductive Zahler where
  /-- Der allein oder überwiegend schuldige Partner (§ 20 Abs 1). -/
  | schuldigerPartner
  /-- Der Partner, der die Auflösung verlangt hat (§ 21 Abs 1). -/
  | antragstellerDerAufloesung
  /-- Das Gesetz sagt nicht, wer zahlt (Beitrag nach Billigkeit, Vereinbarung, Billigkeit ohne
      Vereinbarung). -/
  | nichtBestimmt
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und § 21 Abs 1 EPG: Wer ist verpflichtet? -/
def zahler : Schuldlage → Zahler
  | .verpflichteterSchuldig => .schuldigerPartner
  | .keinSchuldausspruch => .antragstellerDerAufloesung
  | _ => .nichtBestimmt

/-- Beispiele: Ohne Schuldausspruch zahlt der, der die Auflösung verlangt hat. -/
theorem zahler_beispiele :
    zahler .keinSchuldausspruch = .antragstellerDerAufloesung ∧
    zahler .verpflichteterSchuldig = .schuldigerPartner ∧ zahler .beideKeinerUeberwiegt = .nichtBestimmt := by
  decide

/-! ## Betrag (§ 20 Abs 1, 2 und 4) -/

/-- § 20 Abs 2 Satz 1 EPG (auch § 21 Abs 1 Satz 2, § 20 Abs 4 letzter Satz): Wird der Fehlbetrag durch die Zahlung
    den eigenen angemessenen Unterhalt des Verpflichteten gefährden, braucht er nur so viel zu leisten, wie es
    der Billigkeit entspricht (`billig`); sonst schuldet er den Fehlbetrag. -/
def begrenzt (fehlbetrag : Nat) (gefaehrdet : Bool) (billig : Nat) : Nat :=
  if gefaehrdet then min fehlbetrag billig else fehlbetrag

/-- § 20 Abs 1 und 2 EPG: Der monatliche Unterhalt in Cent. `angemessen`: der nach den Lebensverhältnissen
    angemessene Unterhalt; `zurechenbar`: Einkünfte des Berechtigten aus Vermögen und die Erträgnisse einer
    ihm zumutbaren Erwerbstätigkeit; `gefaehrdet`: die Zahlung gefährdet den eigenen angemessenen Unterhalt des
    Verpflichteten; `billig`: der Betrag, der der Billigkeit entspricht; `ausStamm`: der Berechtigte kann den
    Unterhalt aus dem Stamm seines Vermögens bestreiten (Abs 2 Satz 3: dann ist der Verpflichtete bei
    Gefährdung ganz befreit; für den Unterhalt nach Abs 4 gilt nach dessen letztem Satz nur Abs 2 Satz 1 und 2,
    dort ist `ausStamm := false` zu setzen). -/
def unterhaltsbetrag (angemessen zurechenbar : Nat) (gefaehrdet : Bool) (billig : Nat) (ausStamm : Bool) :
    Nat :=
  if gefaehrdet && ausStamm then 0 else begrenzt (angemessen - zurechenbar) gefaehrdet billig

/-- Befund: Der Betrag übersteigt nie den Fehlbetrag. -/
theorem betrag_hoechstens_fehlbetrag (a z : Nat) (g : Bool) (b : Nat) (s : Bool) :
    unterhaltsbetrag a z g b s ≤ a - z := by
  unfold unterhaltsbetrag begrenzt
  cases g <;> cases s <;> simp <;> omega

/-- Befund: Mehr zurechenbare Einkünfte des Berechtigten erhöhen den Unterhalt nie (er sinkt oder bleibt gleich;
    schwach monoton fallend in den Einkünften). -/
theorem betrag_monoton_in_einkuenften (a z z' : Nat) (g : Bool) (b : Nat) (s : Bool) (h : z ≤ z') :
    unterhaltsbetrag a z' g b s ≤ unterhaltsbetrag a z g b s := by
  unfold unterhaltsbetrag begrenzt
  cases g <;> cases s <;> simp <;> omega

/-- Befund (§ 20 Abs 2 Satz 3): Gefährdet die Zahlung den eigenen angemessenen Unterhalt des Verpflichteten
    und kann der Berechtigte aus dem Stamm seines Vermögens leben, ist der Verpflichtete ganz befreit. -/
theorem befreit_bei_vermoegensstamm (a z b : Nat) : unterhaltsbetrag a z true b true = 0 := by
  simp [unterhaltsbetrag]

/-- Beispiel in Cent: Angemessen sind 2.400,00 Euro, der Berechtigte erzielt 900,00 Euro: Fehlbetrag
    1.500,00 Euro. Ohne Gefährdung zahlt der Verpflichtete 1.500,00 Euro; gefährdet die Zahlung seinen
    Unterhalt und entspricht der Billigkeit 800,00 Euro, zahlt er 800,00 Euro (bei Billigkeitsbetrag
    1.700,00 Euro weiter nur den Fehlbetrag); kann der Berechtigte aus dem Vermögensstamm leben: nichts. -/
example :
    unterhaltsbetrag 240000 90000 false 80000 false = 150000 ∧
    unterhaltsbetrag 240000 90000 true 80000 false = 80000 ∧
    unterhaltsbetrag 240000 90000 true 170000 false = 150000 ∧
    unterhaltsbetrag 240000 90000 true 80000 true = 0 ∧
    unterhaltsbetrag 240000 300000 false 80000 false = 0 := by
  decide

/-- § 20 Abs 4 Satz 2 EPG: Die gesetzliche Höchstdauer einer gerichtlichen Befristung in Monaten
    (`some 36`), wenn erwartet werden kann, dass der bedürftige Partner danach seinen Unterhalt sichern kann;
    sonst gibt das Gesetz keine Höchstdauer an (`none`). -/
def befristung (erwartetSelbsterhaltung : Bool) : Option Nat :=
  if erwartetSelbsterhaltung then some 36 else none

/-- Beispiele: drei Jahre sind 36 Monate. -/
example : befristung true = some 36 ∧ befristung false = none := by decide

/-! ## Erlöschen, Verwirkung und Tod (§ 23) -/

/-- § 23 Abs 1 bis 3 EPG: Besteht die Unterhaltspflicht noch? `neueBindung`: der Berechtigte hat eine Ehe
    geschlossen oder eine neue eingetragene Partnerschaft begründet (Abs 1); `verwirkt`: schwere Verfehlung
    gegen den Verpflichteten oder ehrloser Lebenswandel gegen dessen Willen nach der Auflösung (Abs 2);
    `berechtigterTot`: der Berechtigte ist gestorben (Abs 3 Satz 1). -/
def besteht (neueBindung verwirkt berechtigterTot : Bool) : Bool :=
  !(neueBindung || verwirkt || berechtigterTot)

/-- Befund: Jeder der drei Gründe lässt die Unterhaltspflicht enden (ausgewiesen: entfaltet `besteht`). -/
theorem jeder_grund_beendet (n v t : Bool) (h : n = true ∨ v = true ∨ t = true) : besteht n v t = false := by
  rcases h with h | h | h <;> simp [besteht, h]

/-- § 23 Abs 3 Satz 2 EPG: Bleibt ein Teil des Anspruchs nach dem Tod des Berechtigten bestehen? Nur
    Erfüllung oder Schadenersatz für die Vergangenheit und die beim Tod fälligen Beträge. -/
def bleibtNachTod (fuerVergangenheit beimTodFaellig : Bool) : Bool :=
  fuerVergangenheit || beimTodFaellig

/-- Folge des Todes des Verpflichteten (§ 23 Abs 4). -/
inductive FolgeTodVerpflichteter where
  /-- Die Pflicht erlischt. -/
  | erlischt
  /-- Die Pflicht geht als Nachlassverbindlichkeit auf die Erben über. -/
  | gehtAufErbenUeber
  deriving DecidableEq, Repr

/-- § 23 Abs 4 Satz 1 und 4 EPG: Nur die Beitragspflicht nach § 20 Abs 3 erlischt mit dem Tod des
    Verpflichteten, jede andere Unterhaltspflicht geht auf die Erben über. -/
def nachTodVerpflichteter : Anspruchsart → FolgeTodVerpflichteter
  | .beitragBeiGleichemVerschulden => .erlischt
  | _ => .gehtAufErbenUeber

/-- Befund: Genau die Beitragspflicht bei gleichem Verschulden erlischt mit dem Tod des Verpflichteten. -/
theorem nach_tod_verpflichteter (a : Anspruchsart) :
    nachTodVerpflichteter a = .erlischt ↔ a = .beitragBeiGleichemVerschulden := by
  cases a <;> simp [nachTodVerpflichteter]

/-- § 23 Abs 4 Satz 2 und 3 EPG: Der Erbe haftet ohne die Beschränkungen des § 20 Abs 2; die Rente kann auf
    den Betrag herabgesetzt werden, der bei Berücksichtigung der Verhältnisse des Erben und der
    Ertragsfähigkeit des Nachlasses der Billigkeit entspricht (`billigErbe`, Wertung). -/
def erbenBetrag (rente billigErbe : Nat) : Nat := min rente billigErbe

/-- Befund: Der Erbe schuldet nie mehr als die bisherige Rente. -/
theorem erbe_hoechstens_rente (r b : Nat) : erbenBetrag r b ≤ r :=
  Nat.min_le_left r b

/-- Beispiele: Die Pflicht des Verstorbenen war nach § 20 Abs 2 auf 800,00 Euro begrenzt; der Erbe haftet
    bis zur Rente von 1.500,00 Euro, soweit es der Billigkeit entspricht (1.200,00 Euro). Berechtigter stirbt:
    Rückstände bleiben, laufende Beträge nicht. -/
example :
    erbenBetrag 150000 120000 = 120000 ∧ besteht false false false = true ∧ besteht true false false = false ∧
    bleibtNachTod true false = true ∧ bleibtNachTod false false = false ∧
    nachTodVerpflichteter .angemessenerUnterhalt = .gehtAufErbenUeber ∧
    nachTodVerpflichteter .beitragBeiGleichemVerschulden = .erlischt := by
  decide

/-! ## Rente, voller Monat und Vergangenheit (§ 22) -/

/-- § 22 Abs 1 und 3 EPG: Die Summe der Renten bis zum Tod des Berechtigten in Cent: Die Rente wird monatlich
    im Voraus entrichtet, und auch für den Monat, in dem der Berechtigte stirbt, ist der volle Monatsbetrag
    geschuldet. `volleMonateVorTod`: die ganzen Monate vor dem Sterbemonat. -/
def summeBisTod (rente volleMonateVorTod : Nat) : Nat := rente * (volleMonateVorTod + 1)

/-- Befund (§ 22 Abs 3): Der Sterbemonat zählt voll: Die Summe ist um genau eine ganze Monatsrente höher als
    für die vollen Monate vor dem Tod (ausgewiesen: entfaltet `summeBisTod`). -/
theorem summe_bis_tod (rente m : Nat) : summeBisTod rente m = rente * m + rente := by
  simp [summeBisTod, Nat.mul_add]

/-- Beispiel: Rente 1.200,00 Euro, der Berechtigte stirbt im vierten Monat am 10. Tag; geschuldet sind
    4.800,00 Euro (nicht 3.600,00 Euro und nicht 3.600,00 Euro plus ein Drittel). -/
theorem voller_monat_bei_tod : summeBisTod 120000 3 = 480000 := by decide

/-- § 22 Abs 5 EPG: Der früheste Tag, ab dem der Berechtigte für die Vergangenheit Erfüllung oder
    Schadenersatz fordern kann: der frühere von Verzug und Rechtshängigkeit (`none`: beides ist nicht
    eingetreten, es gibt keinen Anspruch für die Vergangenheit). -/
def fruehestensFuerVergangenheit (verzug rechtshaengig : Option Datum) : Option Datum :=
  match verzug, rechtshaengig with
  | some a, some b => some (if Datum.le a b then a else b)
  | some a, none => some a
  | none, some b => some b
  | none, none => none

/-- Befund: Mit beiden Zeitpunkten gilt der frühere; kein Zeitpunkt, kein Anspruch für die Vergangenheit. -/
theorem rueckwirkend_frueherer_tag :
    fruehestensFuerVergangenheit (some ⟨2027, 3, 1⟩) (some ⟨2027, 5, 10⟩) = some ⟨2027, 3, 1⟩ ∧
    fruehestensFuerVergangenheit (some ⟨2027, 6, 1⟩) (some ⟨2027, 5, 10⟩) = some ⟨2027, 5, 10⟩ ∧
    fruehestensFuerVergangenheit none (some ⟨2027, 5, 10⟩) = some ⟨2027, 5, 10⟩ ∧
    fruehestensFuerVergangenheit none none = none := by
  decide

end AustrianLawLean.EPG.Unterhalt
