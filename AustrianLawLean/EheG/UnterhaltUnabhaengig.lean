import AustrianLawLean.EheG.UnterhaltBemessung
import AustrianLawLean.EheG.Geltung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Unterhalt unabhängig vom Verschulden: Kinderbetreuung und Ehegestaltung (§§ 68a, 69b EheG)

Wer wegen der Betreuung eines gemeinsamen Kindes oder wegen der in der Ehe gelebten Aufgabenteilung nicht für sich sorgen kann,
bekommt Unterhalt, auch wenn er selbst schuld an der Scheidung ist. Das Gericht befristet ihn.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 68a (`NOR12041168`), § 69b
(`NOR40192572`). § 68a in Kraft seit 1. Jänner 2000 (BGBl I 125/1999; Art VII Z 4: nur bei Scheidungen, deren mündliche
Streitverhandlung erster Instanz an diesem Tag noch nicht geschlossen war, `Geltung.unterhalt1999`). § 69b in der geltenden Fassung
ab 1. Juli 2018 für Verfahren, deren Schriftsatz nach dem 30. Juni 2018 eingebracht wurde (`Geltung.verfahren2018`); davor nennt er
die §§ 50 bis 52 und 55 (`NOR12041170`).

Zitate:
* **§ 68a EheG** (`NOR12041168`): „(1) Soweit und solange einem geschiedenen Ehegatten auf Grund der Pflege und Erziehung eines gemeinsamen Kindes unter Berücksichtigung dessen Wohles nicht zugemutet werden kann, sich selbst zu erhalten, hat ihm der andere unabhängig vom Verschulden an der Scheidung Unterhalt nach dessen Lebensbedarf zu gewähren. Die Unzumutbarkeit der Selbsterhaltung wird vermutet, solange das Kind das fünfte Lebensjahr noch nicht vollendet hat. Wird der Unterhaltsanspruch gerichtlich festgesetzt, so ist er jeweils entsprechend zu befristen, über das fünfte Lebensjahr des jüngsten Kindes hinaus jeweils auf längstens drei Jahre. Ist auf Grund der besonderen Umstände des Falles, insbesondere einer besonderen Betreuungsbedürftigkeit des Kindes, nicht abzusehen, wann der geschiedene Ehegatte in der Lage sein wird, sich selbst zu erhalten, so kann das Gericht von einer Befristung absehen. (2) Hat sich ein Ehegatte während der Ehe auf Grund der einvernehmlichen Gestaltung der ehelichen Lebensgemeinschaft der Haushaltsführung sowie gegebenenfalls der Pflege und Erziehung eines gemeinsamen Kindes oder der Betreuung eines Angehörigen eines der Ehegatten gewidmet und kann ihm auf Grund des dadurch bedingten Mangels an Erwerbsmöglichkeiten, etwa wegen mangelnder beruflicher Aus- oder Fortbildung, der Dauer der ehelichen Lebensgemeinschaft, seines Alters oder seiner Gesundheit, nicht zugemutet werden, sich ganz oder zum Teil selbst zu erhalten, so hat ihm insoweit der andere Ehegatte unabhängig vom Verschulden an der Scheidung den Unterhalt nach dessen Lebensbedarf zu gewähren. Wird der Unterhaltsanspruch gerichtlich festgesetzt, so hat ihn das Gericht jeweils auf längstens drei Jahre zu befristen, wenn erwartet werden kann, daß der geschiedene Ehegatte danach in der Lage sein wird, seinen Unterhalt, insbesondere durch eine zumutbare Erwerbstätigkeit, zu sichern. (3) Der Unterhaltsanspruch nach Abs. 1 oder 2 vermindert sich oder besteht nicht, soweit die Gewährung des Unterhalts unbillig wäre, weil der Bedürftige einseitig besonders schwerwiegende Eheverfehlungen begangen oder seine Bedürftigkeit grob schuldhaft herbeigeführt hat oder ein gleich schwerwiegender Grund vorliegt, im Fall des Abs. 2 auch, weil die Ehe nur kurz gedauert hat. Je gewichtiger diese Gründe sind, desto eher ist vom Bedürftigen zu verlangen, seinen Unterhalt durch die Erträgnisse einer anderen als einer zumutbaren Erwerbstätigkeit oder aus dem Stamm seines Vermögens zu decken. (4) § 67 Abs. 1 findet entsprechende Anwendung.“
* **§ 69b EheG** (`NOR40192572`): „§ 68a ist entsprechend anzuwenden, wenn die Ehe aus einem der in den §§ 50, 52 und 55 bezeichneten Gründe geschieden worden ist oder es im Fall einer Scheidung im Einvernehmen an einer wirksamen Vereinbarung über die unterhaltsrechtlichen Beziehungen der Ehegatten fehlt.“
* **§ 69b EheG alte Fassung** (`NOR12041170`): „§ 68a ist entsprechend anzuwenden, wenn die Ehe aus einem der in den §§ 50 bis 52 und
  55 bezeichneten Gründe geschieden worden ist oder es im Fall einer Scheidung im Einvernehmen an einer wirksamen Vereinbarung über
  die unterhaltsrechtlichen Beziehungen der Ehegatten fehlt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 68a: 18 Treffer, § 69b: 3 Treffer.
* **OGH RS0117322** (`ECLI:AT:OGH0002:2003:RS0117322`, 4Ob278/02i): »Der Unterhaltsanspruch nach § 68a EheG ist nach dem konkreten Bedarf des Unterhaltsberechtigten in einem Zwischenbereich der nach der bisherigen Rechtsprechung geltenden Prozentsätze nach § 68 und § 66 EheG von 15 % - 33 % des Einkommens des Verpflichteten auszumitteln, wobei der angemessene Unterhalt gemäß § 66 EheG tunlichst nicht erreicht werden soll und von dem so ermittelten Grundbetrag allenfalls im Hinblick auf die in der Billigkeitsklausel des § 68a Abs 3 EheG genannten Kriterien Abschläge nach der Lage des Einzelfalls zu machen sind.«
* **OGH RS0118836** (`ECLI:AT:OGH0002:2004:RS0118836`, 3Ob246/03b): »Bei der Ausmessung des Unterhalts nach § 68a EheG ist in einem ersten Schritt zu fragen, welchen monatlichen Betrag die Klägerin zur Deckung ihres Lebensbedarfs benötigt. Danach ist eine Kontrollrechnung anzustellen, ob dieser Betrag zwischen dem Unterhaltsanspruch nach § 68 EheG und dem nach § 66 EheG, somit in der Größenordnung zwischen 15 % und 33 % des Nettoeinkommens des Unterhaltspflichtigen liegt und welche finanziellen Mittel dem Unterhaltsverpflichteten zur angemessenen Befriedigung seiner eigenen Bedürfnisse verbleiben. Bei Vorliegen von schwerwiegenden Gründen im Sinn des § 68a Abs 3 EheG ist der auf diese Art ermittelte Unterhalt entsprechend zu mindern.«
* **OGH RS0118901** (`ECLI:AT:OGH0002:2004:RS0118901`, 7Ob2/04a): »Auch in dem Fall, dass der Ehegatte erst zu einem späteren Zeitpunkt nach Ehescheidung aus den im § 68a Abs 2 EheG genannten Gründen nicht oder nicht zur Gänze selbsterhaltungsfähig ist, kann dies einen Unterhaltsanspruch begründen. Wobei die Unzumutbarkeit ihre Wurzeln in der einvernehmlichen ehebedingten Lebensgestaltung haben muss; ein Kausalzusammenhang zwischen dem Grund der Unzumutbarkeit (hier: Gesundheitszustand) und der Ehe ist hingegen nicht erforderlich.«
* **OGH RS0126685** (`ECLI:AT:OGH0002:2011:RS0126685`, 2Ob62/10x): »Der Unterhalt, der gemäß Abs 1 oder Abs 2 gewährt wird oder auch aufgrund von Billigkeitserwägungen iSd Abs 3 gemindert wurde, kann nach Abs 4 (noch einmal) gemindert werden, wenn der verpflichtete Ehegatte bei Berücksichtigung seiner sonstigen Verpflichtungen seinen eigenen angemessenen Unterhalt gefährden würde. In diesem Fall müsste er nur soviel an Unterhalt leisten, wie es mit Rücksicht auf die Bedürftigkeit und die Vermögens- und Erwerbsverhältnisse des berechtigten Ehegatten der Billigkeit entspricht.«
* **OGH RS0128684** (`ECLI:AT:OGH0002:2013:RS0128684`, 1Ob253/12f): »Für die Frage der Verwirkung nach § 74 EheG kommt es nicht darauf an, welcher konkrete Unterhaltstatbestand tatsächlich gegeben ist. Der Verwirkungstatbestand des § 74 EheG gilt für alle in den §§ 66 ff EheG geregelten Unterhaltstatbestände gleichermaßen. Ein nach § 74 EheG einmal verwirkter Unterhaltsanspruch lebt nicht wieder auf (RIS-Justiz RS0114621). Dieser Grundsatz kommt auch für den Unterhaltsanspruch nach § 68a Abs 1 oder 2 EheG zum Tragen und hindert dessen Gewährung, wenn feststeht, dass der Berechtigte seinen Anspruch auf Unterhalt gegenüber dem Pflichtigen verwirkt hat.«
* **OGH RS0116387** (`ECLI:AT:OGH0002:2002:RS0116387`, 8Ob63/02a): »In Anbetracht der Übergangsbestimmungen zu den §§68a und 69b EheG ist die Rechtsprechung, dass bei Dauerrechtsverhältnissen, wie der wechselseitigen Unterhaltspflicht der Ehegatten, die nach Inkrafttreten des Gesetzes verwirklichten Tatbestände nach der neuen Gesetzeslage zu beurteilen wären, hinsichtlich dieser beiden Gesetzesbestimmungen nicht anzuwenden.«

Einordnung: RS0117322 nennt einen Orientierungswert für die Höhe (nicht gerechnet). RS0118901: auch wer erst später aus den Gründen des
Abs 2 nicht mehr selbst sorgen kann, kann Anspruch haben (kein Tag als Voraussetzung). RS0128684: die Verwirkung nach § 74 gilt auch
hier (`UnterhaltWegfall`). RS0116387: keine Anwendung auf später verwirklichte Sachverhalte bei alten Scheidungen.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

Offene Wortfragen (Lesarten des Modells):
* „über das fünfte Lebensjahr des jüngsten Kindes hinaus jeweils auf längstens drei Jahre“: das Modell erlaubt eine Frist bis drei Jahre
  nach dem fünften Geburtstag, oder, bei Festsetzung danach, drei Jahre ab der Festsetzung.
* „Die Unzumutbarkeit … wird vermutet“: eine Vermutung; eine gerichtliche Feststellung in die eine oder andere Richtung geht vor.

## Annahmen

* Das Lebensjahr ist mit Beginn des Geburtstags vollendet (§ 903 ABGB, `Datum.vollendetAmAnfang`).
* `zumutbar`: was die berechtigte Person selbst zumutbar erzielen kann; der Anspruch ist der Lebensbedarf, soweit er darüber liegt.
* `schluss`: Tag des Schlusses der mündlichen Streitverhandlung erster Instanz (Art VII Z 4 BGBl I 125/1999, `NOR12160385`); bei einer
  Scheidung im Einvernehmen ist der Schluss der mündlichen Verhandlung gemeint (Lesart). Liegt er vor dem 1. Jänner 2000, sind §§ 68a
  und 69b nicht anzuwenden: aus diesen Bestimmungen gibt es nichts (RS0116387); andere Ansprüche bleiben außer Betracht.

## Nicht modelliert

* Wann die Selbsterhaltung unzumutbar ist, was die einvernehmliche Gestaltung war und wie viel der Lebensbedarf beträgt.
* § 68a Abs 3 Satz 2 (je gewichtiger die Gründe, desto eher sind andere Erträge oder der Vermögensstamm heranzuziehen) geht in den
  vom Gericht gekürzten Betrag ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68a, 69b EheG (Betreuungs- und Ehegestaltungsunterhalt, Befristung, Unbilligkeit) | `ehegVermutungBisFuenftenGeburtstag`, `ehegKurzeEheNurBeiAbs2`, `ehegVereinbarungSchliesst69bAus`

namespace AustrianLawLean.EheG.UnterhaltUnabhaengig

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.UnterhaltBemessung (betrag67Formel)

/-- § 68a Abs 1 Satz 2: Ist die Selbsterhaltung unzumutbar? Eine Feststellung geht vor; sonst wird sie vermutet, solange das Kind
    das fünfte Lebensjahr nicht vollendet hat.
    * @key 10001871/p68a/abs1/satz2 -/
def unzumutbar (geburtKind tag : Datum) (festgestellt : Wertung) : Wertung :=
  match festgestellt with
  | .offen => if Datum.vollendetAmAnfang geburtKind tag 5 then .offen else .ja
  | w => w

/-- § 68a Abs 1 Satz 1: Betreuungsunterhalt in Cent pro Monat, soweit die Selbsterhaltung nicht zumutbar ist. `schluss`: Schluss
    der mündlichen Streitverhandlung erster Instanz; vor dem 1. Jänner 2000 gilt § 68a nicht (Art VII Z 4 BGBl I 125/1999).
    `gemeinsam`: das Kind ist ein gemeinsames. `bedarf`: Lebensbedarf; `zumutbar`: was dennoch zumutbar selbst erzielt werden kann.
    * @key 10001871/p68a/abs1/satz1 -/
def betreuungsunterhalt (schluss : Datum) (gemeinsam : Bool) (unzumutbarkeit : Wertung) (bedarf zumutbar : Option Nat) :
    Option Nat :=
  if !Geltung.unterhalt1999 schluss || !gemeinsam then some 0
  else
    let rest := bedarf.bind (fun b => zumutbar.map (b - ·))
    match unzumutbarkeit with
    | .nein => some 0
    | .ja => rest
    | .offen => if rest = some 0 then some 0 else none

/-- § 68a Abs 1 Satz 3: Bis zu welchem Tag darf die Befristung höchstens reichen? Drei Jahre nach dem fünften Geburtstag des
    jüngsten Kindes, bei späterer Festsetzung drei Jahre ab dieser.
    * @key 10001871/p68a/abs1/satz3 -/
def befristungHoechstens (festsetzung geburtJuengstes : Datum) : Datum :=
  let fuenf := geburtJuengstes.plusJahre 5
  (if Datum.le festsetzung fuenf then fuenf else festsetzung).plusJahre 3

/-- § 68a Abs 1 Satz 3 und 4: Muss das Gericht befristen? Außergerichtlich nicht. Ist nicht abzusehen, wann die Selbsterhaltung
    möglich ist, „kann“ es absehen (dann offen).
    * @key 10001871/p68a/abs1/satz4 -/
def befristungZwingend (gerichtlich : Bool) (nichtAbsehbar : Wertung) : Wertung :=
  if !gerichtlich then .nein
  else match nichtAbsehbar with
    | .nein => .ja
    | _ => .offen

/-- § 68a Abs 2 Satz 1: Unterhalt wegen der in der Ehe gelebten Widmung (Haushalt, gemeinsames Kind, Angehörigenbetreuung), soweit
    der dadurch bedingte Mangel an Erwerbsmöglichkeiten die Selbsterhaltung unzumutbar macht. `schluss` wie bei
    `betreuungsunterhalt`.
    * @key 10001871/p68a/abs2/satz1 -/
def gestaltungsunterhalt (schluss : Datum) (gewidmet mangelBedingt : Wertung) (bedarf zumutbar : Option Nat) : Option Nat :=
  let rest := bedarf.bind (fun b => zumutbar.map (b - ·))
  if !Geltung.unterhalt1999 schluss then some 0
  else match Wertung.und gewidmet mangelBedingt with
  | .nein => some 0
  | .ja => rest
  | .offen => if rest = some 0 then some 0 else none

/-- Ergebnis der Befristungsregel des § 68a Abs 2 Satz 2. -/
inductive Befristung where
  /-- Das Gericht hat auf höchstens so viele Monate zu befristen. -/
  | hoechstens (monate : Nat)
  /-- Keine Befristungspflicht aus dieser Bestimmung. -/
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 68a Abs 2 Satz 2: Wird gerichtlich festgesetzt und kann erwartet werden, dass der Berechtigte danach selbst für sich sorgen
    kann, jeweils längstens drei Jahre.
    * @key 10001871/p68a/abs2/satz2 -/
def befristung68a2 (gerichtlich : Bool) (erwartbar : Wertung) : Befristung :=
  if !gerichtlich then .keinePflicht
  else match erwartbar with
    | .ja => .hoechstens 36
    | .nein => .keinePflicht
    | .offen => .offen

/-- § 68a Abs 3 Satz 1: Liegt ein Unbilligkeitsgrund vor? Die kurze Ehedauer zählt nur bei Abs 2 (`abs2`). -/
def unbillig (abs2 : Bool) (verfehlung grobSchuldhaft gleichSchwer kurzeEhe : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder verfehlung grobSchuldhaft) (Wertung.oder gleichSchwer (if abs2 then kurzeEhe else .nein))

/-- § 68a Abs 3: Der Anspruch vermindert sich oder entfällt, soweit er unbillig wäre. `gemindert`: der Betrag, den das Gericht
    dann noch für billig hält.
    * @key 10001871/p68a/abs3/satz1
    * @nicht-modelliert 10001871/p68a/abs3/satz2: die Abwägung geht in den gekürzten Betrag ein -/
def nachUnbilligkeit (anspruch : Option Nat) (u : Wertung) (gemindert : Option Nat) : Option Nat :=
  match u with
  | .nein => anspruch
  | .ja => match gemindert with
    | some 0 => some 0
    | some g => anspruch.map (Nat.min g)
    | none => if anspruch = some 0 then some 0 else none
  | .offen => if anspruch = some 0 then some 0 else none

/-- § 68a Abs 4: § 67 Abs 1 gilt entsprechend (Kürzung bei Gefährdung des eigenen Unterhalts; nicht Abs 2).
    * @key 10001871/p68a/abs4 -/
def kuerzung68a4 (anspruch : Nat) (gefaehrdet : Wertung) (billig : Option Nat) : Option Nat :=
  betrag67Formel anspruch gefaehrdet billig .nein

/-- Die Scheidungsgründe, an die § 69b anknüpft. -/
inductive Grund69b where
  | p50 | p51 | p52 | p55 | einvernehmen | verschulden
  deriving DecidableEq, Repr

/-- § 69b: Ist § 68a entsprechend anzuwenden? `vereinbarungWirksam` zählt nur bei Scheidung im Einvernehmen. Nach der geltenden
    Fassung (Schriftsatz nach dem 30. Juni 2018) nennt § 69b die §§ 50, 52 und 55, davor die §§ 50 bis 52 und 55. `schluss` wie
    bei `betreuungsunterhalt`: vor dem 1. Jänner 2000 ist § 69b nicht anzuwenden.
    * @key 10001871/p69b/t1 -/
def anwendbar69b (schluss schriftsatz : Datum) (grund : Grund69b) (vereinbarungWirksam : Wertung) : Wertung :=
  if !Geltung.unterhalt1999 schluss then .nein
  else match grund with
  | .p50 => .ja
  | .p52 => .ja
  | .p55 => .ja
  | .p51 => .ofBool (!Geltung.verfahren2018 schriftsatz)
  | .einvernehmen => vereinbarungWirksam.nicht
  | .verschulden => .nein

/-- Vermutung bis zum fünften Geburtstag: am Vortag ja, ab dem Geburtstag nur noch durch Feststellung. -/
theorem ehegVermutungBisFuenftenGeburtstag :
    unzumutbar ⟨2020, 6, 15⟩ ⟨2025, 6, 14⟩ .offen = .ja ∧ unzumutbar ⟨2020, 6, 15⟩ ⟨2025, 6, 15⟩ .offen = .offen ∧
    unzumutbar ⟨2020, 6, 15⟩ ⟨2024, 1, 1⟩ .nein = .nein ∧ unzumutbar ⟨2020, 6, 15⟩ ⟨2027, 1, 1⟩ .ja = .ja := by decide

/-- Betreuungsunterhalt: Beispiele, auch der nicht festgestellte Fall und das nicht gemeinsame Kind. -/
theorem ehegBetreuungBeispiele :
    betreuungsunterhalt ⟨2020, 1, 1⟩ true .ja (some 120000) (some 40000) = some 80000 ∧
    betreuungsunterhalt ⟨2020, 1, 1⟩ false .ja (some 120000) (some 40000) = some 0 ∧
    betreuungsunterhalt ⟨2020, 1, 1⟩ true .nein (some 120000) (some 0) = some 0 ∧
    betreuungsunterhalt ⟨2020, 1, 1⟩ true .offen (some 120000) (some 0) = none ∧
    betreuungsunterhalt ⟨2020, 1, 1⟩ true .offen (some 100) (some 200) = some 0 ∧
    betreuungsunterhalt ⟨2020, 1, 1⟩ true .ja none (some 0) = none := by decide

/-- Altfälle: Schluss der Verhandlung am 31. Dezember 1999, dann gibt es aus §§ 68a und 69b nichts, am 1. Jänner 2000 schon. -/
theorem ehegBetreuungAltfallNicht :
    betreuungsunterhalt ⟨1999, 12, 31⟩ true .ja (some 120000) (some 40000) = some 0 ∧
    betreuungsunterhalt ⟨2000, 1, 1⟩ true .ja (some 120000) (some 40000) = some 80000 ∧
    betreuungsunterhalt ⟨1999, 12, 31⟩ true .offen none none = some 0 ∧
    gestaltungsunterhalt ⟨1999, 12, 31⟩ .ja .ja (some 100000) (some 40000) = some 0 ∧
    gestaltungsunterhalt ⟨2000, 1, 1⟩ .ja .ja (some 100000) (some 40000) = some 60000 ∧
    anwendbar69b ⟨1999, 12, 31⟩ ⟨1999, 6, 1⟩ .p55 .nein = .nein ∧
    anwendbar69b ⟨2000, 1, 1⟩ ⟨1999, 6, 1⟩ .p55 .nein = .ja := by decide

/-- Befristung bis fünftem Geburtstag plus drei Jahre, bei später Festsetzung drei Jahre ab dieser. -/
theorem ehegBefristungGrenze :
    befristungHoechstens ⟨2022, 1, 1⟩ ⟨2020, 6, 15⟩ = ⟨2028, 6, 15⟩ ∧
    befristungHoechstens ⟨2025, 6, 15⟩ ⟨2020, 6, 15⟩ = ⟨2028, 6, 15⟩ ∧
    befristungHoechstens ⟨2025, 6, 16⟩ ⟨2020, 6, 15⟩ = ⟨2028, 6, 16⟩ ∧
    befristungZwingend true .nein = .ja ∧ befristungZwingend true .ja = .offen ∧ befristungZwingend false .nein = .nein := by decide

/-- Gestaltungsunterhalt und seine Befristung: Beispiele. -/
theorem ehegGestaltungBeispiele :
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .ja .ja (some 100000) (some 40000) = some 60000 ∧
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .ja .nein (some 100000) (some 40000) = some 0 ∧
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .nein .offen (some 100000) none = some 0 ∧
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .offen .ja (some 100000) (some 0) = none ∧
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .offen .ja (some 100) (some 200) = some 0 ∧ gestaltungsunterhalt ⟨2020, 1, 1⟩ .offen .ja (some 101) (some 100) = none ∧
    gestaltungsunterhalt ⟨2020, 1, 1⟩ .offen .ja none (some 0) = none ∧
    befristung68a2 true .ja = .hoechstens 36 ∧ befristung68a2 true .nein = .keinePflicht ∧
    befristung68a2 true .offen = .offen ∧ befristung68a2 false .ja = .keinePflicht := by decide

/-- Die kurze Ehe mindert nur den Anspruch nach Abs 2, nicht den Betreuungsunterhalt. -/
theorem ehegKurzeEheNurBeiAbs2 :
    unbillig false .nein .nein .nein .ja = .nein ∧ unbillig true .nein .nein .nein .ja = .ja ∧
    unbillig false .ja .nein .nein .nein = .ja ∧ unbillig false .nein .ja .nein .nein = .ja ∧
    unbillig false .nein .nein .ja .nein = .ja ∧ unbillig false .offen .nein .nein .nein = .offen := by decide

/-- Minderung nach Abs 3: nie mehr als der Anspruch; ohne festgestellten Betrag offen. -/
theorem ehegMinderungBeispiele :
    nachUnbilligkeit (some 500) .nein none = some 500 ∧ nachUnbilligkeit (some 500) .ja (some 200) = some 200 ∧
    nachUnbilligkeit (some 500) .ja (some 900) = some 500 ∧ nachUnbilligkeit none .ja (some 0) = some 0 ∧
    nachUnbilligkeit (some 500) .ja none = none ∧ nachUnbilligkeit (some 500) .offen (some 200) = none ∧
    nachUnbilligkeit (some 0) .offen none = some 0 ∧
    nachUnbilligkeit (some 0) .ja none = some 0 ∧ nachUnbilligkeit (some 1) .ja none = none ∧ nachUnbilligkeit none .ja none = none ∧
    kuerzung68a4 800 .ja (some 300) = some 300 ∧ kuerzung68a4 800 .nein (some 300) = some 800 := by decide

/-- § 69b: Eine wirksame Vereinbarung bei einvernehmlicher Scheidung schließt § 68a aus; § 51 zählt nur vor dem 1. Juli 2018. -/
theorem ehegVereinbarungSchliesst69bAus :
    anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .einvernehmen .ja = .nein ∧ anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .einvernehmen .nein = .ja ∧
    anwendbar69b ⟨2019, 1, 1⟩ ⟨2018, 6, 30⟩ .p51 .nein = .ja ∧ anwendbar69b ⟨2020, 6, 1⟩ ⟨2018, 7, 1⟩ .p51 .nein = .nein ∧
    anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .p55 .nein = .ja ∧ anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .p50 .nein = .ja ∧
    anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .p52 .nein = .ja ∧ anwendbar69b ⟨2020, 6, 1⟩ ⟨2020, 1, 1⟩ .verschulden .nein = .nein := by decide

end AustrianLawLean.EheG.UnterhaltUnabhaengig
