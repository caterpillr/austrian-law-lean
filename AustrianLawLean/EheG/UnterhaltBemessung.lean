import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.EPG.Unterhalt
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EheG.Geltung

/-!
# Höhe des Unterhalts nach der Scheidung: Gefährdung des eigenen Unterhalts und Beitrag bei gleichem Verschulden (§§ 67, 68 EheG)

Wer nach § 66 zahlen muss und dadurch den eigenen angemessenen Unterhalt gefährden würde, zahlt nur, was billig ist, und ist ganz
befreit, wenn der andere vom Vermögensstamm leben kann. Sind beide gleich schuldig, gibt es nur einen Beitrag nach Billigkeit.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 67 (`NOR40112792`), § 68
(`NOR12041167`). § 67 in der geltenden Fassung seit 1. Jänner 2010 (BGBl I 135/2009; vorher ohne eingetragene Partner), § 68
seit 1. Jänner 2000 (BGBl I 125/1999).

Zitate:
* **§ 67 EheG** (`NOR40112792`): „(1) Würde der allein oder überwiegend schuldige Ehegatte durch Gewährung des im § 66 bestimmten Unterhalts bei Berücksichtigung seiner sonstigen Verpflichtungen den eigenen angemessenen Unterhalt gefährden, so braucht er nur so viel zu leisten, als es mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse der geschiedenen Ehegatten der Billigkeit entspricht. Hat der Verpflichtete einem minderjährigen unverheirateten Kind oder einem neuen Ehegatten oder eingetragenen Partner Unterhalt zu gewähren, so sind auch die Bedürfnisse und die wirtschaftlichen Verhältnisse dieser Personen zu berücksichtigen. (2) Ein Ehegatte ist unter den Voraussetzungen des Abs. 1 von der Unterhaltspflicht ganz befreit, wenn der andere den Unterhalt aus dem Stamm seines Vermögens bestreiten kann.“
* **§ 68 EheG** (`NOR12041167`): „Sind beide Ehegatten schuld an der Scheidung, trägt aber keiner die überwiegende Schuld, so kann dem Ehegatten, der sich nicht selbst unterhalten kann, ein Beitrag zu seinem Unterhalt zugebilligt werden, wenn und soweit dies mit Rücksicht auf die Bedürfnisse und die Vermögens- und Erwerbsverhältnisse des anderen Ehegatten der Billigkeit entspricht. Die Beitragspflicht kann zeitlich beschränkt werden. § 67 Abs. 1 Satz 2 findet entsprechende Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 67: 9 Treffer, § 68: 40 Treffer (30 gelesen). Die übrigen sind nicht gelesen.
* **OGH RS0126687** (`ECLI:AT:OGH0002:2011:RS0126687`, 2Ob62/10x): »Erscheint aus Billigkeitsgründen eine Reduktion geboten, so kann diese unter Umständen sogar bis hin zum gänzlichen Entfall der Unterhaltsverpflichtung führen.«
* **OGH RS0126860** (`ECLI:AT:OGH0002:2011:RS0126860`, 1Ob231/10t): »Nach § 66 EheG kommt auch im untersten Einkommensbereich eine Kürzung des Prozentunterhalts nach Billigkeit ‑ außer in den Fällen des § 67 EheG ‑ nicht in Betracht.«
* **OGH RS0130962** (`ECLI:AT:OGH0002:2016:RS0130962`, 4Ob82/16m): »Die Wortfolge in § 67 Abs 1 Satz 1 EheG „bei Berücksichtigung seiner sonstigen Verpflichtungen“ ist dahin auszulegen, dass diese „sonstigen Verpflichtungen“ bloß als eine von mehreren Determinanten der wirtschaftlichen Leistungsfähigkeit des geldunterhaltspflichtigen geschiedenen Ehegatten zu verstehen ist.«
* **OGH RS0126684** (`ECLI:AT:OGH0002:2011:RS0126684`, 2Ob62/10x): »Ein Anspruchskriterium für einen Unterhaltsanspruch nach § 68 EheG ist, dass der eigene angemessene Unterhalt des Verpflichteten nicht gefährdet werden darf.«
* **OGH RS0126871** (`ECLI:AT:OGH0002:2011:RS0126871`, 4Ob203/10x): »Trotz des Ausnahmecharakters von § 68 EheG ist für die Gewährung des dort vorgesehenen Unterhaltsbeitrags nicht "völlige Mittellosigkeit" erforderlich. Verfügt der Anspruchswerber über Einkünfte in Höhe der Ausgleichszulage, so gebührt kein Anspruch. Das Vorhandensein eines unversorgten Kindes ist durch Zuschläge zum Ausgleichszulagenrichtsatz zu berücksichtigen.«
* **OGH RS0114253** (`ECLI:AT:OGH0002:2000:RS0114253`, 4Ob235/00p): »§ 68 EheG idF EheRÄG 1999 ist bereits nach der wörtlichen Auslegung der Übergangsbestimmungen jedenfalls auf solche Unterhaltsstreitigkeiten anzuwenden, bei denen die Klage nach dem 31. 12. 1999 eingebracht worden ist und Unterhaltsleistungen nur für die Zukunft begehrt werden.«
* **OGH RS0047949** (`ECLI:AT:OGH0002:1981:RS0047949`, 3Ob562/81): »Durch die Schaffung des § 143 Abs 2 ABGB idF BGBl 1977/403 wurde an der bisherigen Rangordnung der Unterhaltspflichtigen nach §§ 68, 71 EheG nichts geändert. Ein Unterhaltsbeitrag nach § 68 EheG ist also auch weiterhin erst zuzubilligen, wenn der Unterhalt des bedürftigen Ehegatten nicht durch unterhaltspflichtige Verwandte, zB Kinder, gedeckt werden kann.«

Einordnung: RS0126687 (die Herabsetzung kann bis auf null gehen) ist in `betrag67Formel` durch den Billigkeitsbetrag erfasst. RS0126684
(der eigene angemessene Unterhalt des Verpflichteten darf auch bei § 68 nicht gefährdet werden) ist in den Billigkeitsbetrag
einzurechnen. RS0047949 (§ 68 erst nach den unterhaltspflichtigen Verwandten) ist Rechtsprechung zur alten Fassung (bis 1999,
`NOR12024808`, die die Verwandten im Text nannte; seit 2000 sind sie gestrichen) und wird nicht angewendet; sie sind keine eigenen
Eingaben. RS0126871 (bei
Einkünften in Höhe der Ausgleichszulage kein Anspruch) ist eine Rechtsprechung zur Bedürftigkeit und nicht gerechnet. RS0114253
betrifft den Übergang zum neuen § 68 (nur Rechtsprechung, kein Wortlaut; siehe unten).

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden.

## Annahmen

* `voll` und `billig` sind Monatsbeträge in Cent; `voll` ist der Betrag ohne Rücksicht auf eine Gefährdung (bei § 66 also
  `UnterhaltGrundsatz.unterhaltsrest`).
* Der herabgesetzte Betrag übersteigt den vollen nie (Lesart von „nur so viel“).
* Ob eine Gefährdung vorliegt, was billig ist und ob der Vermögensstamm reicht, stellt das Gericht fest; `offen`, wo es nicht
  entschieden ist.
* Bei § 68 ist der Betrag, den das Gericht für billig hält, die Eingabe `billig`. Nach der alten Fassung bis 31. Dezember 1999 waren
  dabei auch die unterhaltspflichtigen Verwandten zu berücksichtigen; das geht in denselben Betrag ein. Der Übergang (RS0114253) wird
  nicht gerechnet.

## Nicht modelliert

* Welche Bedürfnisse und Verhältnisse die in § 67 Abs 1 Satz 2 genannten Personen haben und wie viel sie vom Betrag abziehen.
* Die Befristung nach § 68 Satz 2 wird nur dem Grunde nach abgebildet (`befristbar`); ihre Dauer ist Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67, 68 EheG (Höhe, Befreiung, Beitrag bei gleichem Verschulden) | `ehegStammBefreitNurBeiGefaehrdung`, `ehegEpgBetragGleich`, `ehegBeitragNurBeiGleicherSchuld`, `ehegBetrag67Uebergang`, `ehegBilligBefreit`

namespace AustrianLawLean.EheG.UnterhaltBemessung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.Scheidung (Schuldausspruch)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EheG.Geltung (neuesRecht)

/-- Personen, denen der Verpflichtete Unterhalt zu gewähren hat (§ 67 Abs 1 Satz 2 und § 68 Satz 3). -/
inductive Angehoeriger where
  | kind (minderjaehrig verheiratet : Bool)
  | neuerEhegatte
  | eingetragenerPartner
  | sonstige
  deriving DecidableEq, Repr

/-- § 67 Abs 1 Satz 2: Nennt das Gesetz diese Person ausdrücklich (minderjähriges unverheiratetes Kind, neuer Ehegatte,
    eingetragener Partner)? Andere Verpflichtungen zählen nach Satz 1 als „sonstige Verpflichtungen“.
    * @key 10001871/p67/abs1/satz2
    * @key 10001871/p68/t1/satz3 -/
def ausdruecklichZuBeruecksichtigen : Angehoeriger → Bool
  | .kind m v => m && !v
  | .neuerEhegatte => true
  | .eingetragenerPartner => true
  | .sonstige => false

/-- § 67 Abs 2: Ganz befreit, wenn die Voraussetzungen des Abs 1 (Gefährdung) vorliegen und der andere den Unterhalt aus dem
    Stamm seines Vermögens bestreiten kann.
    * @key 10001871/p67/abs2 -/
def befreit (gefaehrdet stamm : Wertung) : Wertung := Wertung.und gefaehrdet stamm

/-- Unterhalt nach Billigkeit mit § 67 Abs 2 (§§ 69 Abs 3, 69a Abs 2, 111 Abs 1 Satz 4 und 5): der billige Betrag, null,
    wenn die Befreiung feststeht, offen (`none`), wenn sie offen ist und der Betrag nicht ohnehin null ist. -/
def billigBefreit (billig : Option Nat) (gefaehrdet stamm : Wertung) : Option Nat :=
  match befreit gefaehrdet stamm with
  | .ja => some 0
  | .nein => billig
  | .offen => if billig = some 0 then some 0 else none

/-- Die Befreiung beim Unterhalt nach Billigkeit: steht sie fest, null; offen bleibt es nur, solange der Betrag nicht
    ohnehin null ist. -/
theorem ehegBilligBefreit :
    billigBefreit (some 40000) .ja .ja = some 0 ∧ billigBefreit (some 40000) .nein .ja = some 40000 ∧
    billigBefreit none .ja .nein = none ∧ billigBefreit (some 40000) .offen .ja = none ∧
    billigBefreit (some 0) .offen .ja = some 0 ∧ billigBefreit none .offen .ja = none := by decide

/-- § 67 Abs 1 Satz 1 und Abs 2 als Rechnung (Monatsbetrag in Cent), ohne die zeitliche Weiche; §§ 68a und 69b verwenden
    sie für das Recht seit 2000. `voll`: was ohne Rücksicht auf die Gefährdung geschuldet wäre; `gefaehrdet`: die Zahlung
    gefährdet den eigenen angemessenen Unterhalt des Verpflichteten; `billig`: was nach Bedürfnissen und Vermögens- und
    Erwerbsverhältnissen beider billig ist (`none`: nicht festgestellt); `stamm`: der Berechtigte kann den Unterhalt aus dem
    Vermögensstamm bestreiten. `none`: offen. -/
def betrag67Formel (voll : Nat) (gefaehrdet : Wertung) (billig : Option Nat) (stamm : Wertung) : Option Nat :=
  let gekuerzt := match gefaehrdet with
    | .nein => some voll
    | .ja => billig.map (Nat.min voll)
    | .offen => if billig.map (Nat.min voll) = some voll then some voll else none
  match befreit gefaehrdet stamm with
  | .ja => some 0
  | .nein => gekuerzt
  | .offen => if gekuerzt = some 0 then some 0 else none

/-- § 67 Abs 1 Satz 1 und Abs 2 in der Fassung 1978: `betrag67Formel`, außer Art XXIII § 3 Abs 5 BGBl 280/1978 lässt die
    Bestimmung nicht gelten (`Geltung.neuesRecht` mit `rechtskraft` und der Verhandlung, auf die das Urteil ergeht): dann
    `none`, das bisherige Recht ist nicht gerechnet.
    * @key 10001871/p67/abs1/satz1
    * @key 10001871/p67/abs2 -/
def betrag67 (rechtskraft : Datum) (schlussDerVerhandlung : Option Datum) (voll : Nat) (gefaehrdet : Wertung)
    (billig : Option Nat) (stamm : Wertung) : Option Nat :=
  if neuesRecht rechtskraft schlussDerVerhandlung then betrag67Formel voll gefaehrdet billig stamm else none

/-- § 68 Satz 1: Beitrag, wenn beide schuld sind und keiner überwiegend, der Berechtigte sich nicht selbst unterhalten kann und
    soweit es billig ist. Sonst nach dieser Bestimmung nichts.
    * @key 10001871/p68/t1/satz1 -/
def beitrag68 (s : Schuldausspruch) (kannSichUnterhalten : Wertung) (billig : Option Nat) : Option Nat :=
  if s ≠ .beideSchuldig then some 0
  else match kannSichUnterhalten with
    | .ja => some 0
    | .nein => billig
    | .offen => if billig = some 0 then some 0 else none

/-- § 68 Satz 2: Nur diese Beitragspflicht kann zeitlich beschränkt werden (ob, ist Ermessen).
    * @key 10001871/p68/t1/satz2 -/
def befristbar (s : Schuldausspruch) : Bool := s == .beideSchuldig

/-- Ohne Gefährdung bleibt es beim vollen Betrag, auch wenn der Berechtigte vom Vermögensstamm leben könnte. -/
theorem ehegStammBefreitNurBeiGefaehrdung (v : Nat) (b : Option Nat) :
    betrag67Formel v .nein b .ja = some v ∧ betrag67Formel v .ja b .ja = some 0 := by
  constructor <;> simp [betrag67Formel, befreit, Wertung.und]

/-- § 67 und § 68: Beispiele. 150 € Gefährdung: billig sind 40 €; ein billiger Betrag über dem vollen erhöht nicht; ohne
    festgestellte Billigkeit ist bei Gefährdung offen. -/
theorem ehegBetrag67Beispiele :
    betrag67Formel 60000 .ja (some 40000) .nein = some 40000 ∧ betrag67Formel 60000 .ja (some 70000) .nein = some 60000 ∧
    betrag67Formel 60000 .ja none .nein = none ∧ betrag67Formel 60000 .nein none .nein = some 60000 ∧
    betrag67Formel 60000 .offen (some 60000) .nein = some 60000 ∧ betrag67Formel 60000 .offen (some 40000) .nein = none ∧
    betrag67Formel 60000 .ja (some 40000) .offen = none ∧ betrag67Formel 60000 .ja (some 0) .offen = some 0 ∧
    betrag67Formel 60000 .ja (some 40000) .ja = some 0 := by decide

/-- Die Weiche 1978 bei § 67: am 1. Juli 1978 geschlossen und rechtskräftig gilt die Bestimmung, einen Tag davor nicht. -/
theorem ehegBetrag67Uebergang :
    betrag67 ⟨1978, 7, 1⟩ (some ⟨1978, 7, 1⟩) 60000 .nein none .nein = some 60000 ∧
    betrag67 ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) 60000 .nein none .nein = none ∧
    betrag67 ⟨1978, 6, 30⟩ none 60000 .nein none .nein = none ∧
    betrag67 ⟨2027, 1, 1⟩ none 60000 .ja (some 40000) .nein = some 40000 := by decide

/-- § 67 EheG und § 20 Abs 1 und 2 EPG rechnen bei entschiedenen Voraussetzungen denselben Betrag. -/
theorem ehegEpgBetragGleich (v b : Nat) (g s : Bool) :
    betrag67Formel v (.ofBool g) (some b) (.ofBool s) = some (AustrianLawLean.EPG.Unterhalt.unterhaltsbetrag v 0 g b s) := by
  cases g <;> cases s <;>
    simp [betrag67Formel, befreit, Wertung.und, Wertung.ofBool, AustrianLawLean.EPG.Unterhalt.unterhaltsbetrag,
      AustrianLawLean.EPG.Unterhalt.begrenzt]

/-- Die ausdrücklich genannten Personen: Ein verheiratetes Kind oder ein volljähriges zählt nicht dazu. -/
theorem ehegAngehoerigeBeispiele :
    ausdruecklichZuBeruecksichtigen (.kind true false) = true ∧ ausdruecklichZuBeruecksichtigen (.kind true true) = false ∧
    ausdruecklichZuBeruecksichtigen (.kind false false) = false ∧ ausdruecklichZuBeruecksichtigen .neuerEhegatte = true ∧
    ausdruecklichZuBeruecksichtigen .eingetragenerPartner = true ∧ ausdruecklichZuBeruecksichtigen .sonstige = false := by decide

/-- Der Beitrag nach § 68 und die Befristung gehören nur zum gleichen Verschulden. -/
theorem ehegBeitragNurBeiGleicherSchuld :
    beitrag68 .beklagterSchuldig .nein (some 20000) = some 0 ∧ beitrag68 .klaegerUeberwiegt .nein (some 20000) = some 0 ∧
    beitrag68 .beideSchuldig .nein (some 20000) = some 20000 ∧ beitrag68 .beideSchuldig .ja (some 20000) = some 0 ∧
    beitrag68 .beideSchuldig .offen (some 20000) = none ∧
    beitrag68 .beideSchuldig .offen (some 0) = some 0 ∧ beitrag68 .beideSchuldig .offen (some 1) = none ∧
    beitrag68 .beideSchuldig .offen none = none ∧ beitrag68 .beideSchuldig .nein none = none ∧
    befristbar .beideSchuldig = true ∧ befristbar .beklagterUeberwiegt = false := by decide

end AustrianLawLean.EheG.UnterhaltBemessung
