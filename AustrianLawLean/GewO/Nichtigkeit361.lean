import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Wer entzieht, wer vorher gehört wird und wann ein Gewerbeschein nichtig ist (§§ 361 bis 364 GewO 1994)

Bevor eine Gewerbeberechtigung entzogen wird, hört die Behörde die Kammern. Ein Fehler beim Gewerbeschein führt nicht einfach zur Wiederaufnahme oder Aufhebung: Nur bei bestimmten, abschließend aufgezählten Fehlern
ist ein Bescheid „mit Nichtigkeit im Sinne des § 68 Abs. 4 Z 4 AVG bedroht“ (er kann dann für nichtig erklärt werden), und bei manchen Fehlern (den persönlichen Voraussetzungen) nur, wenn der Mangel noch besteht. Ungültig gewordene Gewerbescheine sind zurückzugeben.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 361 (`NOR40150299`) seit 1. Jänner 2014, § 362 (`NOR12082631`) seit 19. März 1994, § 363 (`NOR40263425`)
seit 23. Juli 2024, § 364 (`NOR40247754`) seit 1. Jänner 2025. Das Modul rechnet jede Regel ab dem Beginn ihrer Fassung.

Zitate:
* **§ 361 GewO 1994:**
  * § 361 Abs 1 Satz 1: „Zur Entziehung der Gewerbeberechtigung (§§ 87 und 88), zu Feststellungen gemäß § 90 und zu Maßnahmen gemäß § 91 Abs. 1, soweit sich die Entziehungsgründe auf die Person des Geschäftsführers beziehen, und gemäß § 91 Abs. 2 ist die Bezirksverwaltungsbehörde berufen.“
  * § 361 Abs 1 Satz 2: „Zu Maßnahmen gemäß § 91 Abs. 1, soweit sich die Entziehungsgründe auf die Person des Filialgeschäftsführers beziehen, ist die für die weitere Betriebsstätte jeweils zuständige Behörde berufen.“
  * § 361 Abs 2 Satz 1: „Vor der Entziehung der Gewerbeberechtigung oder von Maßnahmen gemäß § 91 ist die zuständige Gliederung der Landeskammer der gewerblichen Wirtschaft und, wenn Arbeitnehmer im Betriebe beschäftigt sind, auch die zuständige Kammer zu hören.“
  * § 361 Abs 2 Satz 2: „Dies gilt nicht im Fall einer Maßnahme gemäß § 91 Abs. 2 wegen rechtskräftiger Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens.“
  * § 361 Abs 3: „Gegen Maßnahmen gemäß § 91 Abs. 1 steht das Recht der Beschwerde sowohl dem Gewerbeinhaber als auch dem Geschäftsführer oder Filialgeschäftsführer zu.“
* **§ 362 GewO 1994:**
  * § 362: „Die Wiederaufnahme eines auf Grund dieses Bundesgesetzes durchgeführten Verfahrens von Amts wegen gemäß § 69 Abs. 1 Z 2 AVG ist nur dann zulässig, wenn die neu hervorgekommenen Tatsachen oder Beweismittel den Mangel einer gesetzlichen Voraussetzung betreffen, der noch fortdauert.“
* **§ 363 GewO 1994:**
  * § 363 Abs 1 Satz 1: „Bescheide, die auf Grund dieses Bundesgesetzes erlassen worden sind, die an einem der nachstehend angeführten Fehler leiden, sind mit Nichtigkeit im Sinne des § 68 Abs. 4 Z 4 AVG bedroht, und zwar wenn“
  * § 363 Abs 1 Z 1: „dieses Bundesgesetz auf die betreffende Tätigkeit nicht anzuwenden ist;“
  * § 363 Abs 1 Z 2: „die Zugehörigkeit einer gewerblichen Tätigkeit zu den reglementierten oder freien Gewerben oder zu einem Teilgewerbe (§ 31) unrichtig beurteilt worden ist;“
  * § 363 Abs 1 Z 3: „die Frage des Vorliegens der allgemeinen gesetzlichen Voraussetzungen gemäß §§ 8 bis 14 für die Ausübung von Gewerben durch den Gewerbeinhaber oder für die Ausübung der Tätigkeit als Geschäftsführer oder Filialgeschäftsführer unrichtig oder der Befähigungsnachweis (§§ 18 und 19) zu Unrecht als erbracht beurteilt worden ist und in allen diesen Fällen der Mangel noch andauert;“
  * § 363 Abs 1 Z 4: „der Bestand oder die Dauer des Rechtes zur Gewerbeausübung unrichtig beurteilt worden ist;“
  * § 363 Abs 1 Z 5: „die gesetzlichen Voraussetzungen eines Fortbetriebsrechtes (§§ 41 bis 45) zu Unrecht als gegeben beurteilt worden sind;“
  * § 363 Abs 1 Z 6: „zu Unrecht festgestellt oder davon ausgegangen wurde, daß eine Tätigkeit nicht diesem Bundesgesetz unterliegt.“
  * § 363 Abs 1a: „Ein Verfahren betreffend die Nichtigerklärung gemäß Abs. 1 Z 3 ist nicht zu führen, wenn die Gewerbeberechtigung aus dem Grund des § 87 Abs. 1 Z 3a zu entziehen ist.“
  * § 363 Abs 2: „In einem Verfahren betreffend die Nichtigerklärung gemäß Abs. 1 Z 1 sind die Landeskammer der gewerblichen Wirtschaft und die nach der Sachlage sonst in Betracht kommenden gesetzlichen beruflichen Interessenvertretungen Parteien, und es steht ihnen das Recht der Beschwerde an das Verwaltungsgericht des Landes und der Revision wegen Rechtswidrigkeit an den Verwaltungsgerichtshof zu.“
  * § 363 Abs 3: „In einem Verfahren betreffend die Nichtigerklärung gemäß Abs. 1 Z 2 ist die Landeskammer der gewerblichen Wirtschaft Partei und es steht ihr das Recht der Beschwerde an das Verwaltungsgericht des Landes und der Revision wegen Rechtswidrigkeit an den Verwaltungsgerichtshof zu.“
  * § 363 Abs 4 Satz 1: „Die sachlich in Betracht kommende Oberbehörde kann in Ausübung des Aufsichtsrechtes mit Bescheid die Löschung einer Eintragung in das GISA verfügen, wenn“
  * § 363 Abs 4 Z 1 lit a: „eine natürliche Person oder ein sonstiger Rechtsträger auf Grund einer Anmeldung eines Gewerbes gemäß § 340 Abs. 1 in das GISA eingetragen wurde oder“
  * § 363 Abs 4 Z 1 lit b: „eine Maßnahme oder Tätigkeit, die Gegenstand einer Anzeige gemäß § 345 ist, in das GISA eingetragen wurde und“
  * § 363 Abs 4 Z 2: „die Voraussetzungen für eine Nichtigerklärung gemäß Abs. 1 vorliegen.“
  * § 363 Abs 4 Schlussteil Satz 1: „Bis zum Eintritt der Rechtskraft des Löschungsbescheides darf das Gewerbe ausgeübt werden.“
  * § 363 Abs 4 Schlussteil Satz 2: „Im Löschungsverfahren sind die Abs. 2 und 3 anzuwenden.“
* **§ 364 GewO 1994:**
  * § 364 Satz 1: „Gewerbescheine und sonstige Ausweispapiere, die nach den gewerberechtlichen Vorschriften ausgefertigt worden sind, aber den Tatsachen nicht mehr entsprechen oder ungültig geworden sind, sind der Behörde zurückzustellen.“
  * § 364 Satz 2: „Auf Verlangen hat jedoch die Behörde diese Ausweispapiere, versehen mit einem deutlich ersichtlichen Ungültigkeitsvermerk, zurückzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 361 (8 Treffer), § 362 (0 Treffer), § 363 (25 Treffer). Entscheidungstexte nicht durchsucht.

* **Ermessen bei der Löschung** (VwGH Ra 2022/04/0048, ECLI:AT:VWGH:2022:RA2022040048.L01): Die Löschung nach § 363 Abs 4 ist eine Ermessensentscheidung und setzt voraus, dass die Voraussetzungen einer Nichtigerklärung vorliegen.
* **Gewerbeinhaberin ist Partei** (VwGH 2011/04/0192, ECLI:AT:VWGH:2012:2011040192.X01): beim Widerruf nach § 91 Abs 1; vgl. § 361 Abs 3.

## Spannungen

### Der Ausschluss der Anhörung nach § 99 Abs 10 und § 117 Abs 10 steht nicht in § 361

**Art:** Einschränkung

**Wortlaut:** § 361 Abs 2 schließt die Anhörung nur für die Insolvenzfälle aus. § 99 Abs 10 und § 117 Abs 10 schließen § 361 Abs 2 für Baumeister und Immobilientreuhänder aus, § 136b Abs 3 für Wertpapiervermittler nur den ersten Satz.

**Modell:** `anhoerung` nimmt diesen Ausschluss als eigene Eingabe und zählt ihn mit.

## Befunde

* **Vor dem Entzug werden die Kammern gehört, außer bei Insolvenz oder einem besonderen Ausschluss (`anhoerung_und_ausschluesse`).**
* **Eine amtswegige Wiederaufnahme wegen neuer Tatsachen nach § 69 Abs 1 Z 2 AVG braucht einen noch andauernden Mangel (`wiederaufnahme_nur_bei_dauer`).**
* **Nichtig wird ein Bescheid nur aus den sechs Gründen; nur beim dritten (persönliche Voraussetzungen) muss der Mangel noch andauern (`nichtigkeitsgruende`).**
* **Die Löschung im GISA steht im Ermessen und braucht beide Bedingungen (`loeschung_braucht_beides`).**

## Annahmen

* Ob ein Fehler vorliegt und ob er noch andauert, beurteilt die Behörde; das Modul setzt die Folge daran.

## Nicht modelliert

§ 91 selbst und die Entziehungsgründe (§§ 87, 88) stehen in eigenen Modulen; die Nichtigerklärung wirkt nach § 68 Abs 4 Z 4 AVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 361 bis 364 GewO 1994 | `anhoerung_und_ausschluesse`, `wiederaufnahme_nur_bei_dauer`, `nichtigkeitsgruende`, `loeschung_braucht_beides`, `ausweispapiere_zurueck`

namespace AustrianLawLean.GewO.Nichtigkeit361

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

def fassung361 : Datum := ⟨2014, 1, 1⟩
def fassung362 : Datum := ⟨1994, 3, 19⟩
def fassung363 : Datum := ⟨2024, 7, 23⟩
def fassung364 : Datum := ⟨2025, 1, 1⟩

/-! ## § 361: Behörde, Anhörung, Beschwerde -/

/-- Die Verfahren des § 361 Abs 1. -/
inductive Verfahrensgegenstand where
  /-- Entziehung nach §§ 87 und 88. -/
  | entziehung87oder88
  /-- Feststellung nach § 90. -/
  | feststellung90
  /-- § 91 Abs 1, Gründe in der Person des Geschäftsführers. -/
  | geschaeftsfuehrer91Abs1
  /-- § 91 Abs 1, Gründe in der Person des Filialgeschäftsführers. -/
  | filialgeschaeftsfuehrer91Abs1
  /-- § 91 Abs 2. -/
  | massnahme91Abs2
  /-- § 91 Abs 2 wegen rechtskräftiger Nichteröffnung oder Aufhebung des Insolvenzverfahrens mangels kostendeckenden Vermögens. -/
  | massnahme91Abs2Insolvenz
  deriving DecidableEq, Repr

/-- Die zuständige Behörde. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde
  | behoerdeDerWeiterenBetriebsstaette
  deriving DecidableEq, Repr

/-- **§ 361 Abs 1:** Die Bezirksverwaltungsbehörde; beim Filialgeschäftsführer die für die weitere Betriebsstätte zuständige.
    * @key 10007517/p361/abs1/satz1
    * @key 10007517/p361/abs1/satz2 -/
def zustaendig (tag : Datum) (g : Verfahrensgegenstand) : Option Behoerde :=
  seit fassung361 tag (match g with
    | .filialgeschaeftsfuehrer91Abs1 => .behoerdeDerWeiterenBetriebsstaette
    | .entziehung87oder88 | .feststellung90 | .geschaeftsfuehrer91Abs1 | .massnahme91Abs2 | .massnahme91Abs2Insolvenz => .bezirksverwaltungsbehoerde)

/-- Wer gehört wird. -/
inductive Anzuhoerende where
  | gliederungLandeskammer
  | zustaendigeKammer
  deriving DecidableEq, Repr

/-- **§ 361 Abs 2:** Vor Entziehung oder Maßnahmen nach § 91 sind die Landeskammer und, wenn Arbeitnehmer beschäftigt sind, die zuständige Kammer zu hören; nicht im Insolvenzfall und nicht, wenn ein anderes Gesetz
    (`spezialAusschluss`: § 99 Abs 10, § 117 Abs 10, § 136b Abs 3; dort ist nur Abs 2 erster Satz ausgeschlossen, am Ergebnis ändert das nichts) den Absatz ausschließt. Die Feststellung nach § 90 ist keine Entziehung oder Maßnahme nach § 91.
    * @key 10007517/p361/abs2/satz1
    * @key 10007517/p361/abs2/satz2 -/
def anhoerung (tag : Datum) (g : Verfahrensgegenstand) (arbeitnehmerBeschaeftigt spezialAusschluss : Bool) : Option (List Anzuhoerende) :=
  seit fassung361 tag (
    if spezialAusschluss then []
    else match g with
      | .feststellung90 | .massnahme91Abs2Insolvenz => []
      | .entziehung87oder88 | .geschaeftsfuehrer91Abs1 | .filialgeschaeftsfuehrer91Abs1 | .massnahme91Abs2 =>
        if arbeitnehmerBeschaeftigt then [.gliederungLandeskammer, .zustaendigeKammer] else [.gliederungLandeskammer])

/-- Wer beschweren kann. -/
inductive Person where
  | gewerbeinhaber
  | geschaeftsfuehrer
  | filialgeschaeftsfuehrer
  deriving DecidableEq, Repr

/-- **§ 361 Abs 3:** Gegen Maßnahmen nach § 91 Abs 1 beschwerdeberechtigt. `none` vom Satz: aus ihm folgt für andere Verfahren nichts.
    * @key 10007517/p361/abs3 -/
def beschwerde91Abs1 (tag : Datum) (g : Verfahrensgegenstand) (p : Person) : Option (Aussage Bool) :=
  seit fassung361 tag (match g, p with
    | .geschaeftsfuehrer91Abs1, .gewerbeinhaber | .geschaeftsfuehrer91Abs1, .geschaeftsfuehrer => .gilt true
    | .filialgeschaeftsfuehrer91Abs1, .gewerbeinhaber | .filialgeschaeftsfuehrer91Abs1, .filialgeschaeftsfuehrer => .gilt true
    | _, _ => .nichtGeregelt)

/-! ## § 362 -/

/-- **§ 362:** Die amtswegige Wiederaufnahme wegen neu hervorgekommener Tatsachen (§ 69 Abs 1 Z 2 AVG) ist nur zulässig, wenn sie den Mangel einer gesetzlichen Voraussetzung betreffen, der noch fortdauert.
    Zu anderen Wiederaufnahmen sagt der Satz nichts.
    * @key 10007517/p362 -/
def wiederaufnahme (tag : Datum) (vonAmtsWegen neueTatsachen69Z2 : Bool) (betrifftGesetzlicheVoraussetzung fortdauert : Wertung) : Option (Aussage Wertung) :=
  seit fassung362 tag (
    if vonAmtsWegen && neueTatsachen69Z2 then .gilt (Wertung.und betrifftGesetzlicheVoraussetzung fortdauert)
    else .nichtGeregelt)

/-! ## § 363: Nichtigkeit und Löschung -/

/-- Die sechs Gründe des § 363 Abs 1. -/
inductive Grund where
  /-- Z 1: dieses Bundesgesetz ist auf die Tätigkeit nicht anzuwenden. -/
  | z1GesetzNichtAnwendbar
  /-- Z 2: Zuordnung zu reglementiert, frei oder Teilgewerbe (§ 31) falsch. -/
  | z2FalscheZuordnung
  /-- Z 3: allgemeine Voraussetzungen (§§ 8 bis 14) oder Befähigungsnachweis (§§ 18, 19) falsch beurteilt. -/
  | z3PersoenlicheVoraussetzungen
  /-- Z 4: Bestand oder Dauer des Rechtes falsch beurteilt. -/
  | z4BestandOderDauer
  /-- Z 5: Fortbetriebsrecht (§§ 41 bis 45) zu Unrecht bejaht. -/
  | z5Fortbetrieb
  /-- Z 6: zu Unrecht angenommen, dass die Tätigkeit nicht der GewO unterliegt. -/
  | z6NichtUnterworfen
  deriving DecidableEq, Repr

/-- **§ 363 Abs 1:** Ist der Bescheid mit Nichtigkeit bedroht? Bei Z 3 nur, wenn der Mangel andauert. `z3Mangel`: der Mangel dauert an.
    * @key 10007517/p363/abs1/satz1
    * @key 10007517/p363/abs1/z1
    * @key 10007517/p363/abs1/z2
    * @key 10007517/p363/abs1/z3
    * @key 10007517/p363/abs1/z4
    * @key 10007517/p363/abs1/z5
    * @key 10007517/p363/abs1/z6 -/
def nichtigkeitBedroht (tag : Datum) (g : Grund) (z3Mangel : Wertung) : Option Wertung :=
  seit fassung363 tag (match g with
    | .z3PersoenlicheVoraussetzungen => z3Mangel
    | .z1GesetzNichtAnwendbar | .z2FalscheZuordnung | .z4BestandOderDauer | .z5Fortbetrieb | .z6NichtUnterworfen => .ja)

/-- **§ 363 Abs 1a:** Ein Verfahren nach Abs 1 Z 3 wird nicht geführt, wenn die Berechtigung nach § 87 Abs 1 Z 3a zu entziehen ist. Für andere Gründe gilt der Satz nicht.
    * @key 10007517/p363/abs1a -/
def verfahrenZuFuehren (tag : Datum) (g : Grund) (nachZ3aZuEntziehen : Bool) : Option (Aussage Bool) :=
  seit fassung363 tag (match g with
    | .z3PersoenlicheVoraussetzungen => .gilt (!nachZ3aZuEntziehen)
    | _ => .nichtGeregelt)

/-- Wer in Nichtigkeitsverfahren Partei ist (Abs 2 und 3). -/
inductive Partei where
  | landeskammerGewerbe
  | andereGesetzlicheInteressenvertretungen
  deriving DecidableEq, Repr

/-- **§ 363 Abs 2 und 3:** Parteien, mit Beschwerde an das Landesverwaltungsgericht und Revision: bei Z 1 die Landeskammer und die sonst in Betracht kommenden Interessenvertretungen, bei Z 2 nur die Landeskammer.
    * @key 10007517/p363/abs2
    * @key 10007517/p363/abs3 -/
def parteien (tag : Datum) (g : Grund) : Option (Aussage (List Partei)) :=
  seit fassung363 tag (match g with
    | .z1GesetzNichtAnwendbar => .gilt [.landeskammerGewerbe, .andereGesetzlicheInteressenvertretungen]
    | .z2FalscheZuordnung => .gilt [.landeskammerGewerbe]
    | _ => .nichtGeregelt)

/-- Worauf die Eintragung beruht. -/
inductive Eintragungsgrundlage where
  /-- Z 1 lit a: Anmeldung eines Gewerbes (§ 340 Abs 1). -/
  | anmeldung340
  /-- Z 1 lit b: Anzeige nach § 345. -/
  | anzeige345
  | anderes
  deriving DecidableEq, Repr

/-- **§ 363 Abs 4 Satz 1:** Die Oberbehörde kann die Löschung verfügen, wenn die Eintragung auf Z 1 lit a oder b beruht und die Voraussetzungen der Nichtigerklärung vorliegen. ‚Kann‘: die Funktion
    sagt nur, ob das Ermessen eröffnet ist, nicht wie es ausgeübt wird.
    * @key 10007517/p363/abs4/satz1
    * @key 10007517/p363/abs4/z1
    * @key 10007517/p363/abs4/z1/lita
    * @key 10007517/p363/abs4/z1/litb
    * @key 10007517/p363/abs4/z2 -/
def loeschungEroeffnet (tag : Datum) (e : Eintragungsgrundlage) (nichtigkeitsvoraussetzungen : Wertung) : Option Wertung :=
  seit fassung363 tag (match e with
    | .anmeldung340 | .anzeige345 => nichtigkeitsvoraussetzungen
    | .anderes => .nein)

/-- **§ 363 Abs 4 Schlussteil Satz 1:** Bis zur Rechtskraft des Löschungsbescheides darf ausgeübt werden. Für die Zeit danach sagt der Satz nichts.
    * @key 10007517/p363/abs4/s1/satz1 -/
def ausuebungWaehrendLoeschungsverfahren (tag : Datum) (rechtskraft : Option Datum) (heute : Datum) : Option (Aussage Bool) :=
  seit fassung363 tag (match rechtskraft with
    | none => .gilt true
    | some r => if Datum.lt heute r then .gilt true else .nichtGeregelt)

/-- **§ 363 Abs 4 Schlussteil Satz 2:** Im Löschungsverfahren gelten Abs 2 und 3.
    * @key 10007517/p363/abs4/s1/satz2 -/
def parteienLoeschung (tag : Datum) (g : Grund) : Option (Aussage (List Partei)) := parteien tag g

/-! ## § 364 -/

/-- Zustand eines Ausweispapiers. -/
inductive Ausweis where
  | stimmt
  | entsprichtNichtMehr
  | ungueltig
  deriving DecidableEq, Repr

/-- **§ 364 Satz 1:** Zurückzustellen sind Ausweispapiere, die nicht mehr den Tatsachen entsprechen oder ungültig sind.
    * @key 10007517/p364/t1/satz1 -/
def zurueckzustellen (tag : Datum) (a : Ausweis) : Option (Aussage Bool) :=
  seit fassung364 tag (match a with
    | .stimmt => .nichtGeregelt
    | .entsprichtNichtMehr | .ungueltig => .gilt true)

/-- **§ 364 Satz 2:** Auf Verlangen bekommt man sie mit deutlichem Ungültigkeitsvermerk zurück.
    * @key 10007517/p364/t1/satz2 -/
def rueckgabeMitVermerk (tag : Datum) (verlangt : Bool) : Option (Aussage Bool) :=
  seit fassung364 tag (if verlangt then .gilt true else .nichtGeregelt)

/-! ## Sätze -/

/-- **§ 361:** Behörde, Anhörung und Ausschlüsse, Beschwerderecht. -/
theorem anhoerung_und_ausschluesse :
    let t := fassung361
    zustaendig t .entziehung87oder88 = some .bezirksverwaltungsbehoerde ∧ zustaendig t .filialgeschaeftsfuehrer91Abs1 = some .behoerdeDerWeiterenBetriebsstaette ∧
    anhoerung t .entziehung87oder88 false false = some [.gliederungLandeskammer] ∧
    anhoerung t .entziehung87oder88 true false = some [.gliederungLandeskammer, .zustaendigeKammer] ∧
    anhoerung t .massnahme91Abs2Insolvenz true false = some [] ∧ anhoerung t .massnahme91Abs2 false false = some [.gliederungLandeskammer] ∧
    anhoerung t .feststellung90 true false = some [] ∧ anhoerung t .entziehung87oder88 true true = some [] ∧
    beschwerde91Abs1 t .geschaeftsfuehrer91Abs1 .geschaeftsfuehrer = some (.gilt true) ∧
    beschwerde91Abs1 t .filialgeschaeftsfuehrer91Abs1 .filialgeschaeftsfuehrer = some (.gilt true) ∧
    beschwerde91Abs1 t .filialgeschaeftsfuehrer91Abs1 .geschaeftsfuehrer = some .nichtGeregelt ∧
    beschwerde91Abs1 t .entziehung87oder88 .gewerbeinhaber = some .nichtGeregelt ∧
    zustaendig ⟨2013, 12, 31⟩ .entziehung87oder88 = none ∧ anhoerung ⟨2013, 12, 31⟩ .entziehung87oder88 true false = none := by decide

/-- **§ 362:** Beide Voraussetzungen; bei Antrag oder anderem Grund sagt der Satz nichts. -/
theorem wiederaufnahme_nur_bei_dauer :
    let t := fassung362
    wiederaufnahme t true true .ja .ja = some (.gilt .ja) ∧ wiederaufnahme t true true .ja .nein = some (.gilt .nein) ∧
    wiederaufnahme t true true .nein .ja = some (.gilt .nein) ∧ wiederaufnahme t true true .ja .offen = some (.gilt .offen) ∧
    wiederaufnahme t false true .ja .ja = some .nichtGeregelt ∧ wiederaufnahme t true false .ja .ja = some .nichtGeregelt ∧
    wiederaufnahme ⟨1994, 3, 18⟩ true true .ja .ja = none := by decide

/-- **§ 363 Abs 1 bis 3:** Nur bei Z 3 kommt es auf das Andauern an. -/
theorem nichtigkeitsgruende :
    let t := fassung363
    nichtigkeitBedroht t .z1GesetzNichtAnwendbar .nein = some .ja ∧ nichtigkeitBedroht t .z2FalscheZuordnung .nein = some .ja ∧
    nichtigkeitBedroht t .z3PersoenlicheVoraussetzungen .nein = some .nein ∧ nichtigkeitBedroht t .z3PersoenlicheVoraussetzungen .ja = some .ja ∧
    nichtigkeitBedroht t .z3PersoenlicheVoraussetzungen .offen = some .offen ∧ nichtigkeitBedroht t .z4BestandOderDauer .nein = some .ja ∧
    nichtigkeitBedroht t .z5Fortbetrieb .nein = some .ja ∧ nichtigkeitBedroht t .z6NichtUnterworfen .nein = some .ja ∧
    verfahrenZuFuehren t .z3PersoenlicheVoraussetzungen true = some (.gilt false) ∧
    verfahrenZuFuehren t .z3PersoenlicheVoraussetzungen false = some (.gilt true) ∧
    verfahrenZuFuehren t .z1GesetzNichtAnwendbar true = some .nichtGeregelt ∧
    parteien t .z1GesetzNichtAnwendbar = some (.gilt [.landeskammerGewerbe, .andereGesetzlicheInteressenvertretungen]) ∧
    parteien t .z2FalscheZuordnung = some (.gilt [.landeskammerGewerbe]) ∧ parteien t .z4BestandOderDauer = some .nichtGeregelt ∧
    parteienLoeschung t .z2FalscheZuordnung = some (.gilt [.landeskammerGewerbe]) ∧
    nichtigkeitBedroht ⟨2024, 7, 22⟩ .z1GesetzNichtAnwendbar .ja = none := by decide

/-- **§ 363 Abs 4:** Eintragungsgrundlage und Nichtigkeitsvoraussetzungen, beides. -/
theorem loeschung_braucht_beides :
    let t := fassung363
    loeschungEroeffnet t .anmeldung340 .ja = some .ja ∧ loeschungEroeffnet t .anzeige345 .ja = some .ja ∧
    loeschungEroeffnet t .anmeldung340 .nein = some .nein ∧ loeschungEroeffnet t .anzeige345 .offen = some .offen ∧
    loeschungEroeffnet t .anderes .ja = some .nein ∧ loeschungEroeffnet ⟨2024, 7, 22⟩ .anmeldung340 .ja = none ∧
    ausuebungWaehrendLoeschungsverfahren t none ⟨2027, 1, 1⟩ = some (.gilt true) ∧
    ausuebungWaehrendLoeschungsverfahren t (some ⟨2027, 1, 2⟩) ⟨2027, 1, 1⟩ = some (.gilt true) ∧
    ausuebungWaehrendLoeschungsverfahren t (some ⟨2027, 1, 2⟩) ⟨2027, 1, 2⟩ = some .nichtGeregelt := by decide

/-- **§ 364:** Zurückstellen und Rückgabe mit Vermerk. -/
theorem ausweispapiere_zurueck :
    let t := fassung364
    zurueckzustellen t .stimmt = some .nichtGeregelt ∧ zurueckzustellen t .entsprichtNichtMehr = some (.gilt true) ∧ zurueckzustellen t .ungueltig = some (.gilt true) ∧
    zurueckzustellen ⟨2024, 12, 31⟩ .ungueltig = none ∧ rueckgabeMitVermerk t true = some (.gilt true) ∧
    rueckgabeMitVermerk t false = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen der §§ 361 bis 364. -/
theorem beginn_361_bis_364 :
    (zustaendig ⟨2014, 1, 1⟩ .feststellung90).isSome = true ∧ (zustaendig ⟨2013, 12, 31⟩ .feststellung90).isSome = false ∧
    (beschwerde91Abs1 ⟨2014, 1, 1⟩ .feststellung90 .gewerbeinhaber).isSome = true ∧ (beschwerde91Abs1 ⟨2013, 12, 31⟩ .feststellung90 .gewerbeinhaber).isSome = false ∧
    (wiederaufnahme ⟨1994, 3, 19⟩ true true .ja .ja).isSome = true ∧ (wiederaufnahme ⟨1994, 3, 18⟩ true true .ja .ja).isSome = false ∧
    (nichtigkeitBedroht ⟨2024, 7, 23⟩ .z1GesetzNichtAnwendbar .ja).isSome = true ∧ (nichtigkeitBedroht ⟨2024, 7, 22⟩ .z1GesetzNichtAnwendbar .ja).isSome = false ∧
    (zurueckzustellen ⟨2025, 1, 1⟩ .stimmt).isSome = true ∧ (zurueckzustellen ⟨2024, 12, 31⟩ .stimmt).isSome = false ∧
    (rueckgabeMitVermerk ⟨2025, 1, 1⟩ true).isSome = true ∧ (rueckgabeMitVermerk ⟨2024, 12, 31⟩ true).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Nichtigkeit361
