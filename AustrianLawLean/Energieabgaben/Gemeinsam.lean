import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum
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

* **§ 108 Abs 3 BAO** (`NOR12043881`): „Beginn und Lauf einer Frist werden durch Samstage, Sonntage oder Feiertage nicht behindert. Fällt das Ende einer Frist auf einen
  Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als letzter Tag der Frist
  anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene. Zu den Energieabgaben im Einzelnen siehe die Köpfe der Module (die Rechtsprechung zu § 204 BAO wurde hier nicht
abgefragt, weil das Modul nur die Rechenregel des Wortlauts nachbildet).

**Antragsfrist, Stand der Suche (Issue #1167, 22. 12. 2026):** Zur Verschiebung der Antragsfrist „bei sonstigem Verlust des Anspruchs“ wurde keine Entscheidung gefunden:
VwGH-Volltextsuche ‚§ 108 Abs 3 BAO materiell‘ (26 Treffer, die zehn neuesten gespeichert und auf „108“ durchsucht), ‚Energieabgabenvergütung Frist‘ (13 Treffer) und
‚ElAbgG‘ (2 Treffer); die Normsuche ‚BAO §108‘ liefert beim VwGH nichts, das Bundesfinanzgericht wurde nicht abgefragt. Das Modell rechnet die Verschiebung nach dem
Wortlaut des § 108 Abs 3 BAO, der das Ende „einer Frist“ erfasst; die BAO gilt für die Abgaben des Bundes (§ 2 BAO).

## Befunde

* **Die Rundung nach § 204 BAO ist kaufmännisch (`inCentGerundet_zwischen`):** Ab einem halben Cent wird aufgerundet. Sie gilt für
  den selbstberechneten Abgabenbetrag (die Summe), nicht für den Posten einer einzelnen Rechnung; das Modell rechnet daher intern
  in **Millicent** (1 Cent sind 1 000 Millicent, also 0,00001 Euro), weil alle Sätze der Energieabgaben (0,0082 Euro je kWh,
  0,01196 Euro je m³ …) auf ganze Millicent lauten, und rundet nur beim Übergang zu Cent.
* **Ein 31. Dezember auf einem freien Tag verlängert die Antragsfrist (`antrag_ende_beispiele`):** Verwendung 2027: Der 31. Dezember 2028 ist ein Sonntag, Neujahr
  folgt. Der Antrag ist bis zum 2. Jänner 2029 rechtzeitig.
* **Die Abgabe wird erst am 15. des zweitfolgenden Kalendermonats fällig (`faelligkeit_dezember`):** Für Dezember 2026 am
  15. Februar 2027.

## Geltungsbeginn

Die Antragsfrist (§ 5 Abs 8 ElAbgG, § 6 Abs 6 ErdgasAbgG) rechnet das Modul für Verwendungen ab 2024; davor nicht modelliert. Die übrigen Bausteine stehen in den
Modulen der drei Gesetze mit ihren Daten.

## Nicht modelliert

* **Weiterlieferung nur im Ganzen:** `Vorgang.zurWeiterlieferung` ist ein Ja oder Nein; eine Lieferung, die nur zum Teil zur
  Weiterlieferung bestimmt ist, muss der Nutzer vorher in zwei Vorgänge teilen (Lesart des Wortlauts „soweit“, keine gesicherte
  Rechtslage).
* Tage innerhalb des Monats (die Fälligkeit ist immer der 15.), Nachfristen, Säumniszuschläge und die Selbstberechnung im
  Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 204 BAO, § 5 ElAbgG, § 6 ErdgasAbgG (gemeinsame Grundlagen der Energieabgaben: Millicent, Rundung, Fälligkeit, Tatbestände, Schuldner) | `inCentGerundet_zwischen`, `gerundet_gegen_abgerundet`, `faelligkeit_dezember`, `antrag_ende_beispiele`, `lieferung_an_endverbraucher`, `lieferung_ohne_tatbestand`, `verbrauch_tatbestand`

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

/-- Der Kalender für die Antragsfrist: die Feiertage nach § 7 Abs 2 ARG des Jahres, in das das Ende nach dem 31. Dezember rückt (§ 108 Abs 3 BAO). Karfreitag und
    24. Dezember, die § 108 Abs 3 BAO ebenfalls nennt, liegen nie nach dem 31. Dezember vor dem nächsten Werktag. -/
def antragKalender (verwendungsjahr : Nat) : AVG.Fristen.Kalender := { freieTage := ARG.Feiertage.feiertage (verwendungsjahr + 2) }

/-- § 5 Abs 8 ElAbgG und § 6 Abs 6 ErdgasAbgG: Anträge auf Vergütung sind „bei sonstigem Verlust des Anspruchs bis zum Ablauf des auf die Verwendung folgenden
    Kalenderjahrs“ zu stellen. Der letzte Tag ist der 31. Dezember des Folgejahres, nach § 108 Abs 3 BAO verschoben auf den nächsten Werktag, wenn er auf einen
    Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember fällt (`BAO.Fristen.fristEnde`, Frist von null Tagen ab dem 31. Dezember).
    `none`: nicht modelliert (Verwendungsjahr vor 2024; § 5 Abs 8 ElAbgG steht erst seit 20. Juli 2022, § 6 Abs 6 ErdgasAbgG erst seit 22. Juli 2023 im Gesetz). -/
def antragEnde (verwendungsjahr : Nat) : Option Grundlagen.Datum :=
  if verwendungsjahr < 2024 then none
  else some (Grundlagen.Datum.ofTag (BAO.Fristen.fristEnde (antragKalender verwendungsjahr) (.tage 0) ⟨verwendungsjahr + 1, 12, 31⟩))

/-- Ist der Antrag am Tag `tag` rechtzeitig? `none`: nicht modelliert (Verwendungsjahr vor 2024 oder `tag` vor dem Jahr 2000, für den die Tageszählung nicht gilt). -/
def antragRechtzeitig (verwendungsjahr : Nat) (tag : Grundlagen.Datum) : Option Bool :=
  if tag.jahr < 2000 then none
  else (antragEnde verwendungsjahr).map (fun ende => decide (tag.toTag ≤ ende.toTag))

/-- Beispiel (Issue #1167): Verwendung 2027, der 31. Dezember 2028 ist ein Sonntag, der 1. Jänner Neujahr: Das Ende ist der 2. Jänner 2029; am 3. Jänner ist der
    Anspruch verloren. Verwendung 2026 (31. Dezember 2027 ist ein Freitag): am 1. Jänner 2028 verspätet. Vor 2024 nicht modelliert. -/
theorem antrag_ende_beispiele :
    antragEnde 2027 = some ⟨2029, 1, 2⟩ ∧ antragEnde 2026 = some ⟨2027, 12, 31⟩ ∧
    antragRechtzeitig 2027 ⟨2029, 1, 2⟩ = some true ∧ antragRechtzeitig 2027 ⟨2029, 1, 3⟩ = some false ∧
    antragRechtzeitig 2026 ⟨2027, 12, 31⟩ = some true ∧ antragRechtzeitig 2026 ⟨2028, 1, 1⟩ = some false ∧
    antragRechtzeitig 2024 ⟨2025, 12, 31⟩ = some true ∧ antragEnde 2023 = none ∧ antragRechtzeitig 2024 ⟨1999, 12, 31⟩ = none := by
  decide +kernel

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

/-- Grenze: Für Tage vor 2000 gibt es keine Antwort. -/
example : antragRechtzeitig 2027 ⟨2000, 1, 1⟩ = some true ∧ antragRechtzeitig 2027 ⟨1999, 12, 31⟩ = none := by
  decide +kernel

end AustrianLawLean.Energieabgaben.Gemeinsam
