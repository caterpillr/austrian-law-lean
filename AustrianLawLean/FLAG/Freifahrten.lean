import AustrianLawLean.FLAG.Kalender
import AustrianLawLean.Grundlagen.Wertung

/-!
# Freifahrt für Schüler und Lehrlinge (§§ 30f, 30g, 30h, 30j, 30k, 30l FLAG 1967)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10008220. § 30f (`NOR40269650`), § 30g
(`NOR40124758`), § 30h (`NOR40217815`), § 30j (`NOR40269651`), § 30k (`NOR40143525`), § 30l (`NOR12095407`).

Zitate:
* **§ 30f Abs 1 (Teil):** „einen Fahrausweis zur freien Beförderung der Schüler gegen Nachweis eines geleisteten Eigenanteiles
  des Schülers am Fahrpreis in Höhe von 29,60 € für jedes Schuljahr an den Schüler auszugeben, wobei der nach Abs. 3 vom
  Schüler geleistete Eigenanteil für dieses Schuljahr anzurechnen ist.“
* **§ 30f Abs 2 Satz 1:** „Der Fahrpreisersatz darf nur für Fahrten zwischen der Wohnung im Inland und der Schule sowie nur
  für Schüler/innen geleistet werden, für die eine Schulbestätigung im Sinne des § 30e Abs. 3 beigebracht wird, und für die,
  sofern sie volljährig sind, weiterhin Familienbeihilfe bezogen wird.“
* **§ 30f Abs 2 Satz 3:** „Für die Erlangung der Schülerfreifahrt ist überdies ein Antrag des Erziehungsberechtigten
  erforderlich, wenn der Schüler/die Schülerin minderjährig ist.“
* **§ 30f Abs 4 Satz 1:** „Eine Teilnahme des Schülers/der Schülerin an einer Schülerfreifahrt nach Abs. 1 und Abs. 3 ist
  nur auf jenen Strecken zulässig, auf denen der Schüler/die Schülerin keine andere Beförderung unentgeltlich in Anspruch
  nehmen kann.“
* **§ 30f Abs 6 (Teil):** „ist für die Erlangung der Schülerfreifahrt in Gebieten, in denen ein Pauschalvertrag gem.
  § 30f Abs. 6 abgeschlossen wurde, ein Antrag für fahrtberechtigte SchülerInnen nicht erforderlich.“
* **§ 30g Abs 1 Satz 3:** „Diese Bestätigungen dürfen nur für ordentliche Schüler, die zu Beginn des Schuljahres das
  24. Lebensjahr noch nicht vollendet haben, und für einen Schüler nur in der für die Erlangung der notwendigen
  Freifahrausweise erforderlichen Anzahl ausgestellt werden.“
* **§ 30h Abs 2 (Sätze 1 bis 3):** „Der Schüler hat den von der Republik Österreich für eine Schülerfreifahrt geleisteten
  Fahrpreis (§ 30f Abs. 1 und 2) zu ersetzen, wenn er die Schülerfreifahrt durch unwahre Angaben erlangt hat oder weiter in
  Anspruch genommen hat, obwohl die Voraussetzungen weggefallen sind.“ „Für diese Ersatzpflicht des Schülers haftet der
  Erziehungsberechtigte, wenn der Schüler noch minderjährig ist.“ „wobei von der Festsetzung eines Ersatzes ganz oder
  teilweise Abstand genommen werden kann, wenn der Ersatz im Einzelfall den Betrag von 100 € nicht übersteigt.“
* **§ 30h Abs 4:** „mit einer Geldstrafe bis zu 360 € zu bestrafen. Der Versuch ist strafbar. Die Verjährungsfrist (§ 31 des
  Verwaltungsstrafgesetzes 1950) beträgt zwei Jahre.“
* **§ 30j Abs 2 Satz 1:** „Der Fahrpreisersatz darf nur für Lehrlinge in einem anerkannten Lehrverhältnis geleistet werden,
  die eine betriebliche Ausbildungsstätte im Bundesgebiet oder im grenznahen Gebiet im Ausland besuchen und für die
  Familienbeihilfe bezogen wird.“
* **§ 30k Abs 1 letzter Satz:** „Die Inanspruchnahme der Lehrlingsfreifahrt ist nur für den Weg zwischen der Wohnung im
  Inland und der betrieblichen Ausbildungsstätte und darüber hinaus nur für jene Zeiträume zulässig, in denen für den
  Lehrling ein Anspruch auf Familienbeihilfe besteht, längstens jedoch bis zum Ablauf des Monats, in dem der Lehrling das
  24. Lebensjahr vollendet hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 30f Abs 1 und Abs 3 lit a und § 30j Abs 1 lit b in der Fassung BGBl. I Nr. 25/2025 (Eigenanteil 29,60 €) gelten ab
1. September 2026 und ab dem Schuljahr 2026/27 (§ 55 Abs 69 Z 3); davor stand dort 19,60 € (Vorfassungen `NOR40217814`,
`NOR40217816`). Die Funktionen `schueler`, `lehrling` und `eigenanteilCent` geben für Stichtage vor diesem Tag `vorFassung`
bzw. `none`. §§ 30h und 30g blieben unverändert; die Ersatz- und Strafregeln haben keinen eigenen Stichtag im Modell und
beschreiben die geltende Fassung (§ 30h seit 1. Juli 2020).

## Rechtsprechung

Abfragen: `ris.py judikatur "FamLAG 1967 §30f" --gericht Vwgh` (6 Treffer), `§30h` (2), `§30j` (3), `§30k` (3).
* **VwGH 2003/15/0134, 26. 1. 2006** (`ECLI:AT:VWGH:2006:2003150134.X01`): »Fahrten zwischen der Familienwohnung und der
  Schule sind daher nicht untauglich, dem Tatbestandsmerkmal "Fahrten zwischen Wohnung im Inland und der Schule" iSd § 30f
  Abs 2 FLAG subsumiert zu werden.« Das gilt nach VwGH 2004/15/0008 (`ECLI:AT:VWGH:2006:2004150008.X02`) sinngemäß für
  Lehrlingsfreifahrten. Beide Entscheidungen grenzen das ein: Sie gelten für Zeiträume vor Wiedereinführung der
  Heimfahrtbeihilfe (1. September 2002, BGBl. I Nr. 158/2002; `ECLI:AT:VWGH:2006:2003150134.X02`). Für die heutige Lage
  mit Zweitunterkunft gibt das Modell deshalb `offen`.
* **VwGH 82/14/0050, 4. 5. 1982** (`ECLI:AT:VWGH:1982:1982140050.X01`, alte Rechtslage): Ersatz nach § 30h Abs 2 bei
  falscher Angabe des Wohnorts, wenn für den Vater Anspruch auf Schulfahrtbeihilfe besteht; nach 2003/15/0134 ist das
  Argument gegen die Freifahrt neben der Heimfahrtbeihilfe mit deren Entfall weggefallen.

## Befunde

* **Ein minderjähriger Schüler braucht keine Familienbeihilfe, ein Lehrling immer (`schueler_minderjaehrig_ohne_familienbeihilfe`,
  `lehrling_ohne_familienbeihilfe`):** § 30f Abs 2 verlangt die Familienbeihilfe beim Schüler nur, wenn er volljährig ist,
  oder wenn er weder Österreicher noch EWR- oder Schweizer Bürger ist (Bestätigung des Finanzamtes).
* **Wer beides bezahlt hat, zahlt nur einmal (`eigenanteil_nur_einmal`):** Der Eigenanteil für den Gelegenheitsverkehr
  (§ 30f Abs 3) wird auf den für den Fahrausweis angerechnet.

## Nicht modelliert

* Die Verträge des Bundes mit Verkehrsunternehmen und Verbünden (§ 30f Abs 1, 3, 5, 6, 7; § 30j Abs 1, 3): Ermächtigungen.
  Die Bedingung des § 30f Abs 3 lit a (kein geeignetes öffentliches Verkehrsmittel) und der Deckel in lit b
  sind nicht geprüft. Ob es für eine Strecke einen Vertrag gibt, prüft das Modell nicht: `erfuellt` heißt nur, dass die Voraussetzungen vorliegen.
* § 30g Abs 2 und 3, § 30k Abs 2 und 3, § 30i (Unpfändbarkeit, Gebührenfreiheit): Vordrucke, Kosten, Gebühren.
* Die Verjährungsfrist von zwei Jahren (§ 30h Abs 4) als Fristenrechnung (§ 31 VStG, Beginn und Ende).
* § 30h Abs 1 (Rückzahlung der Schulfahrtbeihilfe) und Abs 3 (Aufsichtsweisung bei Unbilligkeit).

* @nicht-modelliert 10008220/p30f/abs5: Vertragsklauseln über Rechnungslegung und Prüfung, Schulerhalterbestätigung als Vertragsbedingung.
* @nicht-modelliert 10008220/p30f/abs7: Befugnis, das Finanzamt Österreich zu beauftragen.
* @nicht-modelliert 10008220/p30g/abs2: Auflage der Vordrucke.
* @nicht-modelliert 10008220/p30g/abs3: Kostentragung aus dem Ausgleichsfonds.
* @nicht-modelliert 10008220/p30h/abs1: Rückzahlung der Schulfahrtbeihilfe; der Satz nennt neben „zu Unrecht bezogen“ keine Voraussetzung.
* @nicht-modelliert 10008220/p30h/abs3: Aufsichtsweisung bei Unbilligkeit: Ermessen.
* @nicht-modelliert 10008220/p30j/abs3: Ermächtigung zu Pauschalverträgen mit Verkehrsverbünden.
* @nicht-modelliert 10008220/p30k/abs2: Auflage der Vordrucke.
* @nicht-modelliert 10008220/p30k/abs3: Kostentragung aus dem Ausgleichsfonds.
* @nicht-modelliert 10008220/p30f/abs1/satz2-3: Berechnung des vom Bund zu ersetzenden Fahrpreises (Verhältnis Bund und Verkehrsunternehmen).
* @nicht-modelliert 10008220/p30f/abs6/satz1-3: Pauschalabgeltung zwischen Bund und Verkehrsverbund.
* @nicht-modelliert 10008220/p30f/abs6/satz5: ebenda.
* @nicht-modelliert 10008220/p30g/abs1/satz1-2: Pflicht der Schulen zur Bestätigung und Vordrucke.
* @nicht-modelliert 10008220/p30h/abs2/satz4-5: Rechtsmittel und sinngemäße Anwendung der BAO.
* @nicht-modelliert 10008220/p30k/abs1/satz1-3: Amtlicher Vordruck und Bestätigung des Arbeitgebers.
* @nicht-modelliert 10008220/p30h/abs4/satz3: Verjährungsfrist von zwei Jahren, nicht als Fristenrechnung geführt.
* @nicht-modelliert 10008220/p30f/abs3/litb: Kostenersatz an Gemeinden und Schulerhalter.
* @nicht-modelliert 10008220/p30j/abs1/lita: Bedingung an die Entwicklung der Lehrlingstarife (Verhältnis Bund und Verkehrsunternehmen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30f, 30g, 30h, 30j, 30k FLAG 1967, VwGH 2003/15/0134 | `schueler_minderjaehrig_ohne_familienbeihilfe`, `lehrling_ohne_familienbeihilfe`, `eigenanteil_nur_einmal`, `lehrling_endet_mit_dem_monat`

namespace AustrianLawLean.FLAG.Freifahrten

open AustrianLawLean.Grundlagen
open AustrianLawLean.FLAG.Kalender (Vollendung vollendungsmonat monatVon)

/-- Ab diesem Tag gilt die modellierte Fassung (Eigenanteil 29,60 €, § 55 Abs 69 Z 3). -/
def abFassung : Datum := ⟨2026, 9, 1⟩

/-- Von wo aus die Fahrt zur Schule bzw. zur Ausbildungsstätte beginnt. -/
inductive Start where
  /-- Die Wohnung am Familienwohnort. -/
  | familienwohnung
  /-- Die Wohnung am Familienwohnort, während daneben eine Zweitunterkunft am Schulort bewohnt wird. -/
  | familienwohnungBeiZweitunterkunft
  /-- Eine Zweitunterkunft am Ort oder nahe der Schule. -/
  | zweitunterkunft
  /-- Kein Wohnort im Inland. -/
  | andere
  deriving DecidableEq, Repr

/-- § 30f Abs 2: Fahrt „zwischen der Wohnung im Inland und der Schule“. Mit Zweitunterkunft ist sowohl die Fahrt von der
    Familienwohnung als auch von der Zweitunterkunft aus offen: VwGH 2003/15/0134 zählt die Familienwohnung nur für Zeiträume
    vor dem 1. September 2002 ausdrücklich mit; seither gibt es wieder eine Heimfahrtbeihilfe (§ 30c Abs 4).

    @key 10008220/p30f/abs2/satz1 -/
def wohnungImInland : Start → Wertung.Wertung
  | .familienwohnung => .ja
  | .familienwohnungBeiZweitunterkunft => .offen
  | .zweitunterkunft => .offen
  | .andere => .nein

/-- Warum die Freifahrt ausscheidet. -/
inductive Mangel where
  | nichtOrdentlich
  | alter24
  | keineSchulbestaetigung
  | keineFamilienbeihilfe
  | keineFinanzamtsbestaetigung
  | keinAntrag
  | andereBefoerderung
  | schulartNichtBeguenstigt
  | keinLehrverhaeltnis
  | ausbildungsstaette
  | keinWeg
  | nachDemMonatDer24
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. `erfuellt` sagt, dass die Voraussetzungen vorliegen; ob ein Vertrag des Bundes die Strecke
    abdeckt, ist nicht geprüft. -/
inductive Ergebnis where
  | erfuellt
  | ausgeschlossen (grund : Mangel)
  | offen
  | vorFassung
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Schüler. -/
structure Schueler where
  /-- Ordentlicher Schüler (§ 30g Abs 1). -/
  ordentlich : Bool
  /-- Schule nach § 30a Abs 1 lit a bis c (§ 30f Abs 4 Satz 2: nur für diese Schulen). -/
  schuleLitAbisC : Bool
  geburt : Datum
  /-- Erster Tag des Schuljahres (§ 30g Abs 1: „zu Beginn des Schuljahres“). -/
  schuljahresbeginn : Datum
  start : Start
  schulbestaetigung : Bool
  volljaehrig : Bool
  familienbeihilfe : Bool
  /-- Österreicher, EWR-Bürger oder Schweizer. -/
  atEwrCh : Bool
  /-- Bestätigung des Finanzamtes, dass Familienbeihilfe bezogen wird (nur für andere Staatsangehörige verlangt). -/
  finanzamtsbestaetigung : Bool
  antragErziehungsberechtigter : Bool
  /-- Ein Pauschalvertrag mit dem Verkehrsverbund besteht im Gebiet (§ 30f Abs 6). -/
  pauschalgebiet : Bool
  /-- Auf der Strecke ist eine andere unentgeltliche Beförderung möglich (§ 30f Abs 4). -/
  andereUnentgeltlich : Bool

/-- § 30g Abs 1: „zu Beginn des Schuljahres das 24. Lebensjahr noch nicht vollendet“. Fällt der 24. Geburtstag auf den
    ersten Schultag, gehen die Lesarten auseinander (Anfang des Tages nach § 903 ABGB oder Ablauf nach VwGH 2601/77):
    offen.

    @key 10008220/p30g/abs1/satz3 -/
def unter24 (geburt beginn : Datum) : Wertung.Wertung :=
  if Datum.lt beginn (Datum.geburtstag geburt 24) then .ja
  else if beginn = Datum.geburtstag geburt 24 then .offen
  else .nein

/-- Der erste Mangel nach den feststehenden Tatsachen (ohne Alter und Start). -/
def mangelSchueler (s : Schueler) : Option Mangel :=
  if !s.ordentlich then some .nichtOrdentlich
  else if !s.schuleLitAbisC then some .schulartNichtBeguenstigt
  else if !s.schulbestaetigung then some .keineSchulbestaetigung
  else if s.volljaehrig && !s.familienbeihilfe then some .keineFamilienbeihilfe
  else if !s.atEwrCh && !s.finanzamtsbestaetigung then some .keineFinanzamtsbestaetigung
  else if !s.volljaehrig && !s.pauschalgebiet && !s.antragErziehungsberechtigter then some .keinAntrag
  else if s.andereUnentgeltlich then some .andereBefoerderung
  else none

/-- § 30f Abs 2, 4 und 6 mit § 30g Abs 1: die Schülerfreifahrt am `stichtag`. Feststehende Mängel schlagen offene Fragen.

    @key 10008220/p30f/abs2
    @key 10008220/p30f/abs4/satz1-3
    @key 10008220/p30f/abs6/satz4 -/
def schueler (stichtag : Datum) (s : Schueler) : Ergebnis :=
  if Datum.lt stichtag abFassung then .vorFassung
  else match mangelSchueler s with
    | some m => .ausgeschlossen m
    | none =>
      match unter24 s.geburt s.schuljahresbeginn, wohnungImInland s.start with
      | .nein, _ => .ausgeschlossen .alter24
      | _, .nein => .ausgeschlossen .keinWeg
      | .ja, .ja => .erfuellt
      | _, _ => .offen

/-- § 30f Abs 1 und Abs 3 lit a Eigenanteil für ein Schuljahr in Cent, nach Anrechnung dessen, was schon nach Abs 3 für
    dieses Schuljahr geleistet wurde.

    @key 10008220/p30f/abs1/satz1
    @key 10008220/p30f/abs3/lita -/
def eigenanteilCent (stichtag : Datum) (schonNachAbs3Cent : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none else some (2960 - schonNachAbs3Cent)

/-- § 30j Abs 1 lit b: Eigenanteil des Lehrlings für ein Lehrjahr in Cent. `none` für ein vor dem 1. September 2026 begonnenes
    Lehrjahr: § 55 Abs 69 Z 3 ordnet die Anwendung „ab dem Schuljahr 2026/27“ an und sagt nichts über laufende Lehrjahre.

    @key 10008220/p30j/abs1/litb -/
def eigenanteilLehrjahrCent (lehrjahrBeginn : Datum) : Option Nat :=
  if Datum.lt lehrjahrBeginn abFassung then none else some 2960

example : eigenanteilLehrjahrCent ⟨2026, 9, 1⟩ = some 2960 ∧ eigenanteilLehrjahrCent ⟨2026, 8, 31⟩ = none := by decide

/-- Tatsachen zu einem Lehrling. -/
structure Lehrling where
  geburt : Datum
  /-- Der Kalendermonat der Fahrt, als Jahr und Monat. -/
  fahrtjahr : Nat
  fahrtmonat : Nat
  anerkanntesLehrverhaeltnis : Bool
  /-- Die betriebliche Ausbildungsstätte liegt im Bundesgebiet oder im grenznahen Gebiet im Ausland. -/
  staetteErfasst : Bool
  familienbeihilfe : Bool
  atEwrCh : Bool
  finanzamtsbestaetigung : Bool
  start : Start

/-- § 30k Abs 1: bis zum Ablauf des Monats, in dem das 24. Lebensjahr vollendet wird. Gehen die beiden Lesarten zum
    Vollendungsmonat auseinander (Geburt am Ersten eines Monats) und liegt der Monat dazwischen, ist es offen.

    @key 10008220/p30k/abs1/satz4 -/
def nichtNachDem24 (geburt : Datum) (monat : Nat) : Wertung.Wertung :=
  if monat ≤ vollendungsmonat .mitAblaufVortag geburt 24 then .ja
  else if monat ≤ vollendungsmonat .amGeburtstag geburt 24 then .offen
  else .nein

/-- § 30j Abs 2: der erste Mangel nach den feststehenden Tatsachen. -/
def mangelLehrling (l : Lehrling) : Option Mangel :=
  if !l.anerkanntesLehrverhaeltnis then some .keinLehrverhaeltnis
  else if !l.staetteErfasst then some .ausbildungsstaette
  else if !l.familienbeihilfe then some .keineFamilienbeihilfe
  else if !l.atEwrCh && !l.finanzamtsbestaetigung then some .keineFinanzamtsbestaetigung
  else none

/-- §§ 30j Abs 2 und 30k Abs 1: die Lehrlingsfreifahrt für einen Monat, mit dem Stichtag `stichtag` für die Fassung.

    @key 10008220/p30j/abs2 -/
def lehrling (stichtag : Datum) (l : Lehrling) : Ergebnis :=
  if Datum.lt stichtag abFassung then .vorFassung
  else match mangelLehrling l with
    | some m => .ausgeschlossen m
    | none =>
      match nichtNachDem24 l.geburt (FLAG.Kalender.monatsnummer l.fahrtjahr l.fahrtmonat), wohnungImInland l.start with
      | .nein, _ => .ausgeschlossen .nachDemMonatDer24
      | _, .nein => .ausgeschlossen .keinWeg
      | .ja, .ja => .erfuellt
      | _, _ => .offen

/-! ## Ersatz und Strafe -/

/-- § 30h Abs 2 Satz 1: Ersatz des Fahrpreises bei unwahren Angaben oder Weiterbenutzung trotz Wegfalls. § 30l: sinngemäß
    für die Lehrlingsfreifahrt.

    @key 10008220/p30h/abs2/satz1
    @key 10008220/p30l -/
def ersatzpflicht (durchUnwahreAngaben weiterTrotzWegfall : Bool) : Bool :=
  durchUnwahreAngaben || weiterTrotzWegfall

/-- § 30h Abs 2 Satz 3: Von der Festsetzung des Ersatzes „kann“ ganz oder teilweise abgesehen werden, wenn er 100 € nicht
    übersteigt. Die Funktion sagt nur, ob das Ermessen eröffnet ist.

    @key 10008220/p30h/abs2/satz3 -/
def absehenEroeffnet (ersatzCent : Nat) : Bool := decide (ersatzCent ≤ 10000)

/-- § 30h Abs 2 Satz 2: Der Erziehungsberechtigte haftet, wenn der Schüler noch minderjährig ist.

    @key 10008220/p30h/abs2/satz2 -/
def erziehungsberechtigterHaftet (minderjaehrig ersatzpflichtig : Bool) : Bool := minderjaehrig && ersatzpflichtig

/-- § 30h Abs 4: Höchststrafe in Cent. `zuUnrecht` heißt: Schulfahrtbeihilfe zu Unrecht bezogen, Freifahrausweis durch
    unwahre Angaben erlangt oder trotz Wegfalls weiter benutzt. `none`, wenn § 30h Abs 4 nicht greift (kein Vorsatz oder
    grobe Fahrlässigkeit, oder die Tat ist nach anderen Vorschriften strenger zu ahnden); das heißt nicht „straflos“. Der
    Versuch ist strafbar (Satz 2); er zählt bei `zuUnrecht` mit.

    @key 10008220/p30h/abs4/satz1-2 -/
def hoechststrafeCent (zuUnrecht vorsatzOderGrobFahrlaessig strengerBedroht : Bool) : Option Nat :=
  if zuUnrecht && vorsatzOderGrobFahrlaessig && !strengerBedroht then some 36000 else none

/-! ## Sätze -/

/-- § 30f Abs 2: Ein minderjähriger Österreicher, EWR-Bürger oder Schweizer braucht keine Familienbeihilfe. -/
theorem schueler_minderjaehrig_ohne_familienbeihilfe (stichtag : Datum) (s : Schueler)
    (hm : s.volljaehrig = false) (he : s.atEwrCh = true) :
    schueler stichtag { s with familienbeihilfe := false } = schueler stichtag { s with familienbeihilfe := true } := by
  simp [schueler, mangelSchueler, hm, he]

/-- § 30j Abs 2: Ohne Familienbeihilfe gibt es keine Lehrlingsfreifahrt, auch nicht für Minderjährige. -/
theorem lehrling_ohne_familienbeihilfe (stichtag : Datum) (l : Lehrling) (h : l.familienbeihilfe = false) :
    lehrling stichtag l ≠ .erfuellt := by
  have : ∃ m, mangelLehrling l = some m := by
    unfold mangelLehrling
    cases h1 : l.anerkanntesLehrverhaeltnis <;> cases h2 : l.staetteErfasst <;> simp [h]
  obtain ⟨m, hm⟩ := this
  unfold lehrling
  split
  · simp
  · simp [hm]

/-- § 30f Abs 1: Was schon nach Abs 3 gezahlt ist, wird angerechnet; zusammen sind es 29,60 €. -/
theorem eigenanteil_nur_einmal (stichtag : Datum) (h : Datum.lt stichtag abFassung = false) :
    ∀ schon ≤ 2960, (eigenanteilCent stichtag schon).map (· + schon) = some 2960 := by
  intro schon hs
  simp [eigenanteilCent, h]
  omega

/-- § 30k Abs 1: Nach dem Monat, in dem das 24. Lebensjahr vollendet ist (nach beiden Lesarten), ist Schluss. -/
theorem lehrling_endet_mit_dem_monat (geburt : Datum) (m : Nat)
    (h : vollendungsmonat .amGeburtstag geburt 24 < m)
    (h' : vollendungsmonat .mitAblaufVortag geburt 24 ≤ vollendungsmonat .amGeburtstag geburt 24) :
    nichtNachDem24 geburt m = .nein := by
  have h1 : ¬ m ≤ vollendungsmonat .mitAblaufVortag geburt 24 := by omega
  have h2 : ¬ m ≤ vollendungsmonat .amGeburtstag geburt 24 := by omega
  simp [nichtNachDem24, h1, h2]

/-! ## Beispiele -/

/-- Muster: 16-jähriger Schüler aus Österreich, Antrag der Eltern, ohne Familienbeihilfe. -/
def musterSchueler : Schueler :=
  ⟨true, true, ⟨2010, 5, 3⟩, ⟨2026, 9, 7⟩, .familienwohnung, true, false, false, true, false, true, false, false⟩

example : schueler ⟨2026, 9, 7⟩ musterSchueler = .erfuellt := by decide
example : schueler ⟨2026, 8, 31⟩ musterSchueler = .vorFassung := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with antragErziehungsberechtigter := false } =
    .ausgeschlossen .keinAntrag := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with antragErziehungsberechtigter := false, pauschalgebiet := true } =
    .erfuellt := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with volljaehrig := true } =
    .ausgeschlossen .keineFamilienbeihilfe := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with atEwrCh := false } =
    .ausgeschlossen .keineFinanzamtsbestaetigung := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with start := .zweitunterkunft } = .offen ∧
    schueler ⟨2026, 9, 7⟩ { musterSchueler with start := .familienwohnungBeiZweitunterkunft } = .offen := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with start := .andere } = .ausgeschlossen .keinWeg := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with andereUnentgeltlich := true } =
    .ausgeschlossen .andereBefoerderung := by decide
example : schueler ⟨2026, 9, 7⟩ { musterSchueler with schuleLitAbisC := false } =
    .ausgeschlossen .schulartNichtBeguenstigt := by decide

/-- Der 24. Geburtstag am ersten Schultag: offen. Einen Tag später ist die Bestätigung nicht mehr zulässig, einen Tag
    früher ist sie es. -/
theorem vierundzwanzig_am_schulbeginn :
    unter24 ⟨2002, 9, 7⟩ ⟨2026, 9, 7⟩ = .offen ∧ unter24 ⟨2002, 9, 8⟩ ⟨2026, 9, 7⟩ = .ja ∧
    unter24 ⟨2002, 9, 6⟩ ⟨2026, 9, 7⟩ = .nein := by decide

/-- Am 1. September Geborene: Der 24. Geburtstag liegt im September 2026. Bis August ist die Freifahrt zulässig, der
    September hängt an der Lesart, ab Oktober ist Schluss. -/
theorem geburt_am_ersten :
    nichtNachDem24 ⟨2002, 9, 1⟩ (FLAG.Kalender.monatsnummer 2026 8) = .ja ∧
    nichtNachDem24 ⟨2002, 9, 1⟩ (FLAG.Kalender.monatsnummer 2026 9) = .offen ∧
    nichtNachDem24 ⟨2002, 9, 1⟩ (FLAG.Kalender.monatsnummer 2026 10) = .nein := by decide

/-- Muster: Lehrling, 18 Jahre, Familienbeihilfe wird bezogen. -/
def musterLehrling : Lehrling := ⟨⟨2008, 4, 10⟩, 2026, 10, true, true, true, true, false, .familienwohnung⟩

example : lehrling ⟨2026, 10, 1⟩ musterLehrling = .erfuellt := by decide
example : lehrling ⟨2026, 10, 1⟩ { musterLehrling with familienbeihilfe := false } =
    .ausgeschlossen .keineFamilienbeihilfe := by decide
example : lehrling ⟨2026, 10, 1⟩ { musterLehrling with staetteErfasst := false } =
    .ausgeschlossen .ausbildungsstaette := by decide

example : absehenEroeffnet 10000 = true ∧ absehenEroeffnet 10001 = false := by decide
example : hoechststrafeCent true true false = some 36000 ∧ hoechststrafeCent true false false = none ∧
    hoechststrafeCent true true true = none := by decide
example : eigenanteilCent ⟨2026, 9, 1⟩ 0 = some 2960 ∧ eigenanteilCent ⟨2026, 9, 1⟩ 2960 = some 0 ∧
    eigenanteilCent ⟨2026, 8, 31⟩ 0 = none := by decide
example : ersatzpflicht false false = false ∧ ersatzpflicht true false = true ∧ ersatzpflicht false true = true := by
  decide
example : erziehungsberechtigterHaftet true true = true ∧ erziehungsberechtigterHaftet false true = false := by decide

end AustrianLawLean.FLAG.Freifahrten
