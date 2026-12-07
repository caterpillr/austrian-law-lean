/-!
# Energieabgaben: gemeinsame Bausteine (Einheit Millicent, Rundung nach § 204 BAO, Tatbestände, Fälligkeit, Antragsfrist)

Fassung: RIS, geltende Fassung vom 7. Dezember 2026 (und vom 2. Jänner 2028, unverändert), CC BY 4.0. Bundesabgabenordnung
(BAO) § 204 (`NOR40246305`). Die Tatbestände und Fristen sind für die drei Gesetze gleich gebaut; der Wortlaut steht in den
Modulen `ElAbgG.Abgabe` (§ 1, § 3, § 5 ElAbgG), `ErdgasAbgG.Abgabe` (§ 1, § 4, § 6 ErdgasAbgG) und `KohleAbgG.Abgabe`
(§ 1, § 4, § 6 KohleAbgG). Zitiert werden hier nur die Wortlaute der Fristen: § 5 Abs 1 und 8 ElAbgG (`NOR40258734`) und
§ 6 Abs 6 ErdgasAbgG (`NOR40258751`).

## Zitate

* **§ 5 Abs 1 und 8 ElAbgG** (Auszug): „bis zum 15. des auf den Kalendermonat zweitfolgenden Monates“ und „bei sonstigem Verlust des
  Anspruchs bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs“ (die Fassung des Abs 8 siehe `ElAbgG.Abgabe`).
* **§ 204 Abs 1 und 2 BAO:** „Der festgesetzte Abgabenbetrag oder die Summe der in einem Bescheid festgesetzten Abgabenbeträge
  ist auf volle Cent abzurunden oder aufzurunden. Hiebei sind Beträge unter 0,5 Cent abzurunden, Beträge ab 0,5 Cent aufzurunden.“
  und „Für die Selbstberechnung von Abgaben (§ 201) gilt Abs. 1 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Zu den Energieabgaben im Einzelnen siehe die Köpfe der Module (die Rechtsprechung zu § 204 BAO wurde hier nicht
abgefragt, weil das Modul nur die Rechenregel des Wortlauts nachbildet).

## Befunde

* **Die Rundung nach § 204 BAO ist kaufmännisch (`inCentGerundet_zwischen`):** Ab einem halben Cent wird aufgerundet. Sie gilt für
  den selbstberechneten Abgabenbetrag (die Summe), nicht für den Posten einer einzelnen Rechnung; das Modell rechnet daher intern
  in **Millicent** (1 Cent sind 1 000 Millicent, also 0,00001 Euro), weil alle Sätze der Energieabgaben (0,0082 Euro je kWh,
  0,01196 Euro je m³ …) auf ganze Millicent lauten, und rundet nur beim Übergang zu Cent.
* **Die Abgabe wird erst am 15. des zweitfolgenden Kalendermonats fällig (`faelligkeit_dezember`):** Für Dezember 2026 am
  15. Februar 2027.

## Nicht modelliert

* **Weiterlieferung nur im Ganzen:** `Vorgang.zurWeiterlieferung` ist ein Ja oder Nein; eine Lieferung, die nur zum Teil zur
  Weiterlieferung bestimmt ist, muss der Nutzer vorher in zwei Vorgänge teilen (Lesart des Wortlauts „soweit“, keine gesicherte
  Rechtslage).
* Tage innerhalb des Monats (die Fälligkeit ist immer der 15.), Nachfristen, Säumniszuschläge und die Selbstberechnung im
  Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Energieabgaben.Gemeinsam

/-- Die Einheit des Moduls: 1 Millicent ist ein Tausendstel Cent (0,00001 Euro). Alle Sätze der Energieabgaben sind ganze
    Vielfache davon (0,015 Euro je kWh sind 1 500 Millicent). -/
abbrev Millicent := Nat

/-- Millicent je Euro (100 Cent je Euro, 1 000 Millicent je Cent). -/
def millicentJeEuro : Nat := 100000

/-- § 204 Abs 1 und 2 BAO: Ein Betrag in Millicent auf volle Cent gerundet; Beträge unter 0,5 Cent (500 Millicent) werden
    abgerundet, Beträge ab 0,5 Cent aufgerundet. -/
def inCentGerundet (m : Millicent) : Nat := (m + 500) / 1000

/-- Ein Betrag in Millicent auf volle Cent abgerundet (Bruchteile entfallen). Das Modell verwendet ihn nicht für Abgaben, nur als
    Vergleichsgröße. -/
def inCentAbgerundet (m : Millicent) : Nat := m / 1000

/-- Ein Zeitpunkt: Kalenderjahr und Kalendermonat (1 bis 12). Das Modell kennt keine Tage; die Sätze der Energieabgaben und ihre
    Befristungen knüpfen an Monatsgrenzen an. -/
structure Zeitpunkt where
  /-- Kalenderjahr. -/
  jahr : Nat
  /-- Kalendermonat (1 bis 12). -/
  monat : Nat
  deriving DecidableEq, Repr

/-- Fortlaufende Monatszahl des Zeitpunkts (Jänner 2000 hat die Zahl 24 001), um Zeitpunkte zu vergleichen. -/
def Zeitpunkt.index (z : Zeitpunkt) : Nat := z.jahr * 12 + z.monat

/-- Der Zeitpunkt liegt nicht vor dem Zeitpunkt `a` (Jahr, Monat), etwa „nach dem 30. April 2022“ ist `nichtVor 2022 5`. -/
def Zeitpunkt.nichtVor (z : Zeitpunkt) (jahr monat : Nat) : Bool := decide (jahr * 12 + monat ≤ z.index)

/-- § 5 Abs 1 ElAbgG, § 6 Abs 1 ErdgasAbgG, § 6 Abs 1 KohleAbgG: Fälligkeit „bis zum 15. des auf den Kalendermonat
    zweitfolgenden Monates“: der zweitfolgende Monat (der 15. ist der Tag). -/
def faelligkeit (z : Zeitpunkt) : Zeitpunkt :=
  if 11 ≤ z.monat then ⟨z.jahr + 1, z.monat - 10⟩ else ⟨z.jahr, z.monat + 2⟩

/-- § 5 Abs 8 ElAbgG und § 6 Abs 6 ErdgasAbgG: Anträge auf Vergütung sind „bei sonstigem Verlust des Anspruchs bis zum Ablauf
    des auf die Verwendung folgenden Kalenderjahrs“ zu stellen. `verwendungsjahr` ist das Jahr der Verwendung, `antragsjahr`
    das Jahr, in dem der Antrag gestellt wird. -/
def antragRechtzeitig (verwendungsjahr antragsjahr : Nat) : Bool := decide (antragsjahr ≤ verwendungsjahr + 1)

/-- Die steuerbaren Vorgänge (§ 1 Abs 1 Z 1 und 2 ElAbgG, ErdgasAbgG, KohleAbgG): die Lieferung im Steuergebiet oder der
    Verbrauch. -/
inductive Tatbestand where
  /-- Z 1: Lieferung im Steuergebiet. -/
  | lieferung
  /-- Z 2: Verbrauch. -/
  | verbrauch
  deriving DecidableEq, Repr

/-- Beteiligte: Abgabenschuldner nach § 3 Abs 1 ElAbgG, § 4 Abs 1 ErdgasAbgG, § 4 Abs 1 KohleAbgG, dazu der Netzbetreiber als
    Haftender (§ 3 Abs 2 ElAbgG, § 4 Abs 2 ErdgasAbgG) und der inländische Empfänger (§ 4 Abs 2 KohleAbgG). -/
inductive Person where
  /-- Der Lieferer (bei der Lieferung). -/
  | lieferer
  /-- Derjenige, der verbraucht (beim Verbrauch). -/
  | verbraucher
  /-- Der Netzbetreiber, aus dessen Netz entnommen wird (als Haftender). -/
  | netzbetreiber
  /-- Der inländische Empfänger einer Direktlieferung eines ausländischen Lieferers (Kohle). -/
  | inlandsEmpfaenger
  deriving DecidableEq, Repr

/-- Sachverhalt eines Vorgangs, soweit § 1 der drei Gesetze daran anknüpft. -/
structure Vorgang where
  /-- Der Vorgang findet im Steuergebiet statt (Bundesgebiet ohne die Ortsgemeinden Jungholz und Mittelberg, § 1 Abs 3; bei der
      Lieferung ist maßgeblich der Ort, an dem der Empfänger verfügen kann, § 1 Abs 2). -/
  imSteuergebiet : Bool
  /-- Der Energieträger wird geliefert (Z 1). -/
  geliefert : Bool
  /-- Ausnahme der Z 1: Der Empfänger ist ein Energieunternehmen (Elektrizitätsunternehmen, Erdgasunternehmen, Kohlehändler)
      oder sonstiger Wiederverkäufer, soweit der Energieträger zur Weiterlieferung bestimmt ist (Kohle: Lieferung an
      Kohlehändler zur Weiterlieferung). Annahme (Lesart): Die Ausnahme gilt nur für die Menge, die tatsächlich zur
      Weiterlieferung bestimmt ist; das Modell kennt nur das Ganze oder nichts. Der Wortlaut sagt „soweit“, die Teilung einer
      Lieferung in einen befreiten und einen steuerbaren Teil ist nicht abgebildet. -/
  zurWeiterlieferung : Bool
  /-- Verbrauch durch ein Energieunternehmen (Z 2: Elektrizitätsunternehmen, Erdgasunternehmen; Kohle: Kohlehändler oder
      Kohleerzeuger). -/
  verbrauchDurchEnergieunternehmen : Bool
  /-- Verbrauch von selbst hergestelltem Energieträger (Z 2 bei Elektrizität und Erdgas; Kohle nur über den Kohleerzeuger). -/
  verbrauchSelbstHergestellt : Bool
  /-- Verbrauch von in das Steuergebiet verbrachtem Energieträger (Z 2). -/
  verbrauchVerbracht : Bool
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1 und 2 (ElAbgG, ErdgasAbgG, KohleAbgG): die Tatbestände, die ein Vorgang erfüllt. Die Lieferung muss im
    Steuergebiet erfolgen und darf nicht zur Weiterlieferung an ein Energieunternehmen oder einen Wiederverkäufer bestimmt sein;
    für den Verbrauch zählt der Verbrauch durch ein Energieunternehmen oder von selbst hergestelltem (`selbstHergestelltZaehlt`,
    nur bei Elektrizität und Erdgas) oder verbrachtem Energieträger, jeweils im Steuergebiet. Die leere Liste heißt: Der Vorgang
    ist nicht steuerbar nach § 1 Abs 1. -/
def tatbestaende (selbstHergestelltZaehlt : Bool) (v : Vorgang) : List Tatbestand :=
  (if v.imSteuergebiet && v.geliefert && !v.zurWeiterlieferung then [Tatbestand.lieferung] else []) ++
  (if v.imSteuergebiet &&
      (v.verbrauchDurchEnergieunternehmen || (selbstHergestelltZaehlt && v.verbrauchSelbstHergestellt) || v.verbrauchVerbracht)
   then [Tatbestand.verbrauch] else [])

/-- § 3 Abs 1 ElAbgG, § 4 Abs 1 ErdgasAbgG, § 4 Abs 1 KohleAbgG: Abgabenschuldner ist beim Tatbestand der Lieferung der
    Lieferer, beim Verbrauch derjenige, der verbraucht. -/
def schuldner : Tatbestand → Person
  | .lieferung => .lieferer
  | .verbrauch => .verbraucher

/-! ## Sätze -/

/-- Die Rundung auf Cent liegt höchstens ein halbes Cent neben dem Betrag: Der gerundete Betrag, mal 1 000, liegt weniger als
    500 Millicent unter dem Betrag und höchstens 500 Millicent darüber (ab 0,5 Cent wird aufgerundet, ein Betrag von genau
    0,5 Cent wird also um genau 0,5 Cent aufgerundet). -/
theorem inCentGerundet_zwischen (m : Nat) :
    m < inCentGerundet m * 1000 + 500 ∧ inCentGerundet m * 1000 ≤ m + 500 := by
  unfold inCentGerundet
  omega

/-- Die kaufmännische Rundung ist nie kleiner als die Abrundung und höchstens um einen Cent größer. -/
theorem gerundet_gegen_abgerundet (m : Nat) :
    inCentAbgerundet m ≤ inCentGerundet m ∧ inCentGerundet m ≤ inCentAbgerundet m + 1 := by
  unfold inCentGerundet inCentAbgerundet
  omega

/-- Beispiel zu `inCentGerundet_zwischen`: 499 Millicent (0,499 Cent) werden abgerundet, 500 Millicent aufgerundet. -/
example : inCentGerundet 499 = 0 ∧ inCentGerundet 500 = 1 ∧ inCentGerundet 1499 = 1 ∧ inCentGerundet 1500 = 2 := by decide

/-- Befund: Die Abgabe für Dezember wird erst im übernächsten Monat fällig: Dezember 2026 am 15. Februar 2027, Oktober 2026 am
    15. Dezember 2026, November 2026 am 15. Jänner 2027 (der Tag, der 15., ist im Modell nicht abgebildet).
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem faelligkeit_dezember :
    faelligkeit ⟨2026, 12⟩ = ⟨2027, 2⟩ ∧ faelligkeit ⟨2026, 10⟩ = ⟨2026, 12⟩ ∧ faelligkeit ⟨2026, 11⟩ = ⟨2027, 1⟩ ∧
    faelligkeit ⟨2026, 1⟩ = ⟨2026, 3⟩ := by
  decide

/-- Der Antrag auf Vergütung ist bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs zu stellen: Verwendung 2026, Antrag
    2027 rechtzeitig, Antrag 2028 verspätet (der Anspruch ist verloren).
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem antrag_frist : antragRechtzeitig 2026 2026 = true ∧ antragRechtzeitig 2026 2027 = true ∧
    antragRechtzeitig 2026 2028 = false := by
  decide

/-- Der Vorgang Lieferung im Steuergebiet an einen Endverbraucher erfüllt den Tatbestand der Lieferung; der Verbrauch durch
    den Endverbraucher ist kein eigener Tatbestand. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lieferung_an_endverbraucher :
    tatbestaende true ⟨true, true, false, false, false, false⟩ = [Tatbestand.lieferung] := by
  decide

/-- Die Lieferung außerhalb des Steuergebiets (etwa Jungholz) und die Lieferung zur Weiterlieferung sind nicht steuerbar.
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem lieferung_ohne_tatbestand :
    tatbestaende true ⟨false, true, false, false, false, false⟩ = [] ∧
    tatbestaende true ⟨true, true, true, false, false, false⟩ = [] := by
  decide

/-- Der Verbrauch durch ein Energieunternehmen ist ein Tatbestand; ebenso der Verbrauch von selbst Hergestelltem (bei
    Elektrizität und Erdgas), aber nicht bei Kohle ohne Kohleerzeuger-Verbrauch.
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem verbrauch_tatbestand :
    tatbestaende true ⟨true, false, false, true, false, false⟩ = [Tatbestand.verbrauch] ∧
    tatbestaende true ⟨true, false, false, false, true, false⟩ = [Tatbestand.verbrauch] ∧
    tatbestaende false ⟨true, false, false, false, true, false⟩ = [] ∧
    tatbestaende false ⟨true, false, false, false, false, true⟩ = [Tatbestand.verbrauch] := by
  decide

/-- Ein Sachverhalt kann beide Tatbestände erfüllen: Wer im Steuergebiet liefert und zugleich als Energieunternehmen verbraucht, erfüllt
    Z 1 und Z 2 (das Gesetz schließt das nicht aus; das Modell zählt beide).
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem beide_tatbestaende :
    tatbestaende true ⟨true, true, false, true, false, false⟩ = [Tatbestand.lieferung, Tatbestand.verbrauch] := by
  decide

/-- Der Schuldner: beim Tatbestand der Lieferung der Lieferer, beim Verbrauch der Verbraucher; nie der Netzbetreiber (der haftet
    nur).
    (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem schuldner_nie_netzbetreiber (t : Tatbestand) : schuldner t ≠ Person.netzbetreiber := by
  cases t <;> simp [schuldner]

end AustrianLawLean.Energieabgaben.Gemeinsam
