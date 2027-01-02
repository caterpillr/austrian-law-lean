import AustrianLawLean.VBG.LehramtAltEntgelt
import AustrianLawLean.GehG.Gehaltsschema
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragslehrpersonen im alten Lehramtsrecht, Schema II L: Einreihung, Vertretung, Dauer, Jahresentlohnung, Zulagen, Auszahlung (§§ 90h bis 90t VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 90h (`NOR40246088`), § 90i (`NOR40160558`), § 90j (`NOR40160559`), § 90k (`NOR40246089`), § 90l (`NOR40160561`), § 90m (`NOR40197777`),
§ 90n (`NOR40172492`), § 90o (`NOR40274566`), § 90p (`NOR40274567`), § 90q (`NOR40274568`), § 90r (`NOR40274569`), § 90s (`NOR40160568`),
§ 90t (`NOR40160569`). Die Beträge gelten seit 1. Juli 2026. Personenkreis: Vertragslehrer des Bundes im Schema II L, nicht Beamte,
Landes- oder Gemeindebedienstete.

Zitate:
* **§ 90k Satz 1 VBG (Auszug):** „dürfen für eine Vertragslehrperson insgesamt fünf Jahre nicht übersteigen.“
* **§ 90o Abs 1 VBG:** „Die Jahresentlohnung der Vertragslehrpersonen des Entlohnungsschemas II L in der Entlohnungsgruppe l 1 beträgt für jede Jahreswerteinheit 62,59 % des Referenzbetrages gemäß § 3 Abs. 4 GehG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, Rechtssätze): `"VBG §90h"`, `"VBG §90k"`, `"VBG §90o"` je 0 Treffer. Übrige
Paragrafen, VwGH, VfGH und Entscheidungstexte nicht abgefragt.

## Spannungen

### § 90q Abs 1: Verweis auf „lit. a“ und „lit. b“
**Art:** Wortlaut
**Wortlaut:** Der Schlussteil von Abs 1 (angefügt durch BGBl. I Nr. 137/2022, Z 18d) nennt „die Zulage gemäß lit. a“ und „lit. b“; Abs 1 hat nur die Z 1 bis 3.
**Rechtsprechung:** keine gefunden (nicht abgefragt).
**Modell:** Gebühr und Höhe für die zusätzlich eingesetzten Lehrpersonen an Polytechnischen Schulen sind offen (`sonderpaedagogikPts`).

* **§ 90l Abs 2:** „Höchstdauer“ meint dem Satzbau nach die II-L-Verwendung; für die Dauern der §§ 90c Abs 3 und 91f (I L) bleibt offen, was ohne das Semester gilt.
* **§ 90m Abs 1:** Was gilt, wenn Z 1 oder Z 2 fehlt, sagt der Absatz nicht.
* **§ 90r Abs 1:** Die Entlohnungsgruppe l ph steht nicht in der Aufzählung; ihr Betrag bleibt offen.

## Befunde

* Eine II-L-Lehrkraft darf beim selben Dienstgeber höchstens fünf Jahre so verwendet werden, frühere I-L- und öffentlich-rechtliche Zeiten zählen mit (`vbg_lalt_fuenf_jahre_mit_vorzeiten`).

## Annahmen

* Beträge in Cent. Jahreswerteinheiten und -wochenstunden in Hundertsteln; Rundung wird nicht genannt, Ab- und Aufrunden werden angegeben.
* Gesamtverwendung in ganzen Monaten; die Voraussetzungen des § 90l Abs 1 sind Monate je Art.
* „Vor dem 1. Februar“: der Beginn vor dem 1. Februar des Kalenderjahres, in dem das Unterrichtsjahr endet.

## Nicht modelliert

* @nicht-modelliert p90n/abs2: Verweis auf § 90d Abs 2 bis 5; die Einreihung ist in `VBG.LehramtAltEinreihung` gerechnet und gilt für II L ebenso.
* @nicht-modelliert p90r/abs1/satz4: Verweis auf § 60a Abs 3, 4, 8 und 9 GehG; das Gehaltsgesetz ist nicht formalisiert, die dort geregelten Abweichungen sind nicht gerechnet.
* @nicht-modelliert p90r/abs2/satz2: Verweis auf § 60a Abs 6 bis 9 GehG, ebenso.

## Mutation

297 Mutanten, 280 gültig, 279 getötet, 1 überlebt; 17 ungültig. Der Überlebende ist gleichwertig: in `endeSchuljahrVorzusehen` liegt für
gültige Daten dieselbe Menge vor dem 1. Februar wie vor dem „0. Februar“. `gruppenIIL` hat keinen gültigen Mutanten (reine Aufzählung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90h bis 90t VBG (Schema II L: Einreihung, Vertretung, Dauer, Jahresentlohnung, Zulagen, Auszahlung) | `vbg_lalt_fuenf_jahre_mit_vorzeiten`, `vbg_lalt_erzieherzulage_unter_drei_achtel_nein`

namespace AustrianLawLean.VBG.LehramtAltSchemaZwei

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.LehramtAltEinreihung (LGruppe)

/-- § 90n Abs 1: Die Entlohnungsgruppen des Schemas II L, dieselben wie in I L. @key p90n/abs1 -/
def gruppenIIL : List LGruppe := AustrianLawLean.VBG.LehramtAltEinreihung.gruppen

example : gruppenIIL.length = 6 := by decide

/-! ## Einreihung und Vertretung (§§ 90h, 90i) -/

/-- Die sieben nicht gesicherten Verwendungen des § 90h Abs 2. -/
inductive NichtGesichert
  | vertretung | schulversuch | autonomerGegenstand | freigegenstand | nachmittagsbetreuung | lehrerreserve | sonstigeBegrenzt
  deriving DecidableEq, Repr

/-- § 90h Abs 2: Ist die Verwendung nicht gesichert? `werteinheitenKoennenEntfallen` nur beim Schulversuch (seine Änderung oder sein Wegfall kann
    zum Entfall führen), `begrenzterZeitraum` nur bei Z 7. @key p90h/abs2/satz1 @key p90h/abs2/z1 @key p90h/abs2/z2 @key p90h/abs2/z3 @key p90h/abs2/z4 @key p90h/abs2/z5 @key p90h/abs2/z6 @key p90h/abs2/z7 -/
def istNichtGesichert (v : NichtGesichert) (werteinheitenKoennenEntfallen begrenzterZeitraum : Bool) : Bool :=
  match v with
  | .schulversuch => werteinheitenKoennenEntfallen
  | .sonstigeBegrenzt => begrenzterZeitraum
  | _ => true

/-- § 90h Abs 1: Eine Einreihung in II L ist für ausschließlich nicht gesicherte Verwendungen vorgesehen. @key p90h/abs1 -/
def einreihungIIL (alleVerwendungenNichtGesichert : Bool) : Wertung := if alleVerwendungenNichtGesichert then .ja else .nein

/-- § 90h Abs 3: Der Dienstvertrag muss angeben, für welche Verwendungen er eingegangen wird. @key p90h/abs3 -/
def vertragOrdnungsgemaess (verwendungenImVertrag : Bool) : Bool := verwendungenImVertrag

/-- § 90h Abs 4: § 4 Abs 4 VBG (Verlängerung befristeter Verträge) gilt für II L nicht. @key p90h/abs4 -/
def paragraph4Abs4Anwendbar (schemaIIL : Bool) : Wertung := if schemaIIL then .nein else .offen

example : istNichtGesichert .vertretung false false = true ∧ istNichtGesichert .schulversuch true false = true ∧
    istNichtGesichert .schulversuch false true = false ∧ istNichtGesichert .sonstigeBegrenzt false true = true ∧
    istNichtGesichert .sonstigeBegrenzt true false = false ∧ istNichtGesichert .lehrerreserve false false = true ∧
    einreihungIIL true = .ja ∧ einreihungIIL false = .nein ∧ vertragOrdnungsgemaess false = false ∧
    paragraph4Abs4Anwendbar true = .nein ∧ paragraph4Abs4Anwendbar false = .offen := by decide

/-- § 90i Abs 1 Z 1: Vertretungsfall: die vertretene Person ist zur Gänze abwesend, ihre Lehrverpflichtung ist herabgesetzt oder ermäßigt oder
    sie übt eine Teilzeit nach MSchG oder VKG aus. @key p90i/abs1/satz1 @key p90i/abs1/z1 -/
def vertretungsfall (ganzAbwesend verpflichtungHerabgesetzt teilzeitMSchGVKG : Bool) : Bool :=
  ganzAbwesend || verpflichtungHerabgesetzt || teilzeitMSchGVKG

/-- § 90i Abs 1 Z 2 und Abs 2: Vertretung über Zwischenvertreter: die vertretene Person unterrichtet Stunden nicht, weil sie selbst vertritt
    (`vertrittSelbst`), und die Kette führt an derselben Schule (`selbeSchule`) auf einen Fall nach Z 1 zurück (`kettenEndeZ1`).
    @key p90i/abs1/z2 @key p90i/abs2 -/
def vertretung (unmittelbarerFall vertrittSelbst selbeSchule kettenEndeZ1 : Bool) : Bool :=
  unmittelbarerFall || (vertrittSelbst && selbeSchule && kettenEndeZ1)

/-- § 90i Abs 3: Bei einer Vertretung muss der Vertrag die Namen der vertretenen Personen enthalten. @key p90i/abs3 -/
def namenImVertrag (vertretungZ1 namenGenannt : Bool) : Wertung := if vertretungZ1 then .ofBool namenGenannt else .offen

example : vertretungsfall false true false = true ∧ vertretungsfall false false false = false ∧ vertretungsfall true false false = true ∧
    vertretungsfall false false true = true ∧ vertretung true false false false = true ∧ vertretung false true true true = true ∧
    vertretung false true false true = false ∧ vertretung false true true false = false ∧ vertretung false false true true = false ∧
    namenImVertrag true true = .ja ∧ namenImVertrag true false = .nein ∧ namenImVertrag false true = .offen := by decide

/-! ## Dauer (§ 90j) -/

/-- § 90j Abs 1 und 2: Muss als Vertragsende das Ende des Schuljahres statt des Unterrichtsjahres vorgesehen werden? Ja, wenn die Tätigkeit
    vor dem 1. Februar (`beginn` vor dem 1. Februar des Jahres `unterrichtsjahrEnde`) beginnt und mit dem Unterrichtsjahr endet; nicht bei einer
    Vertretung, wenn anzunehmen ist, dass der Anlass in den Hauptferien entfällt und ab dem nächsten Unterrichtsjahr keine andere Verwendung
    vorgesehen ist. @key p90j/abs1 @key p90j/abs2 -/
def endeSchuljahrVorzusehen (beginn : Datum) (unterrichtsjahrEnde : Nat) (endetMitUnterrichtsjahr vertretung : Bool)
    (anlassEntfaelltInFerien : Wertung) (keineAndereVerwendung : Bool) : Wertung :=
  if !(Datum.lt beginn ⟨unterrichtsjahrEnde, 2, 1⟩ && endetMitUnterrichtsjahr) then .offen
  else if !(vertretung && keineAndereVerwendung) then .ja
  else anlassEntfaelltInFerien.nicht

example : endeSchuljahrVorzusehen ⟨2027, 1, 31⟩ 2027 true false .nein false = .ja ∧
    endeSchuljahrVorzusehen ⟨2027, 2, 1⟩ 2027 true false .nein false = .offen ∧
    endeSchuljahrVorzusehen ⟨2026, 9, 7⟩ 2027 false false .nein false = .offen ∧
    endeSchuljahrVorzusehen ⟨2026, 9, 7⟩ 2027 true true .ja true = .nein ∧
    endeSchuljahrVorzusehen ⟨2026, 9, 7⟩ 2027 true true .nein true = .ja ∧
    endeSchuljahrVorzusehen ⟨2026, 9, 7⟩ 2027 true true .offen true = .offen ∧
    endeSchuljahrVorzusehen ⟨2026, 9, 7⟩ 2027 true true .ja false = .ja := by decide

/-! ## Gesamtverwendungsdauer (§§ 90k, 90l) -/

/-- Die Gesamtverwendungsdauern, in die § 90l einrechnet. -/
inductive Dauer
  | paragraph90c | paragraph90k | paragraph91f
  deriving DecidableEq, Repr

/-- § 90l Abs 1 und 2: In die Gesamtverwendungsdauer werden Zeiten eines Beschäftigungsverbots (§§ 3 bis 5 MSchG), einer Karenz nach MSchG oder
    VKG und eines Präsenz-, Ausbildungs- oder Zivildienstes bis zu insgesamt zwei Jahren eingerechnet (Monate). Voraussetzung: im letzten
    Unterrichtsjahr der II-L-Einreihung mindestens ein Semester tatsächlich unterrichtet. Für die I-L-Dauern ist ohne das Semester offen.
    @key p90l/abs1/satz1 @key p90l/abs1/z1 @key p90l/abs1/z2 @key p90l/abs1/z3 @key p90l/abs2 -/
def einrechnung (d : Dauer) (semesterUnterrichtet : Bool) (mutterschutzMonate karenzMonate dienstMonate : Nat) : Option Nat :=
  if semesterUnterrichtet then some (min 24 (mutterschutzMonate + karenzMonate + dienstMonate))
  else if d = .paragraph90k then some 0 else none

/-- § 90k Satz 1 und 2: Zulässig sind II-L-Verwendungen beim selben Dienstgeber an Einrichtungen nach § 90c Abs 3 bis insgesamt fünf Jahre
    (60 Monate); vorangegangene I-L-Zeiten und öffentlich-rechtliche Zeiten an solchen Einrichtungen werden angerechnet, samt der
    Einrechnung nach § 90l (`einrechnung`). @key p90k/t1/satz1 @key p90k/t1/satz2 -/
def gesamtdauerZulaessig (iilMonate ilMonate oeffentlichMonate einrechnungMonate : Nat) : Bool :=
  decide (iilMonate + ilMonate + oeffentlichMonate + einrechnungMonate ≤ 60)

/-- Befund: Frühere I-L-Zeiten zählen auf die fünf Jahre mit: 59 Monate II L und 2 Monate I L sind zu viel. -/
theorem vbg_lalt_fuenf_jahre_mit_vorzeiten : gesamtdauerZulaessig 59 2 0 0 = false ∧ gesamtdauerZulaessig 59 1 0 0 = true := by decide

example : einrechnung .paragraph90k true 4 10 8 = some 22 ∧ einrechnung .paragraph90k true 4 20 8 = some 24 ∧
    einrechnung .paragraph90k false 4 20 8 = some 0 ∧ einrechnung .paragraph90c false 4 20 8 = none ∧
    einrechnung .paragraph91f false 1 1 1 = none ∧ einrechnung .paragraph91f true 1 2 3 = some 6 ∧
    gesamtdauerZulaessig 30 20 10 0 = true ∧ gesamtdauerZulaessig 30 20 11 0 = false ∧ gesamtdauerZulaessig 30 20 9 2 = false := by decide

/-! ## Einreihung aus II L in I L (§ 90m) -/

/-- § 90m Abs 1: Nach Ablauf der Gesamtverwendungsdauer des § 90k ist der Vertragslehrer in I L einzureihen, wenn er im Bereich der
    Bildungsdirektion beschäftigt werden kann (möglichst kurzer Weg) und damit einverstanden ist und die Beschäftigung ausübt. Fehlt eines,
    sagt der Absatz nichts (offen). @key p90m/abs1/satz1 @key p90m/abs1/z1 @key p90m/abs1/z2 -/
def einreihungInIL (dauerAbgelaufen beschaeftigungMoeglich einverstandenUndAusgeuebt : Bool) : Wertung :=
  if dauerAbgelaufen && beschaeftigungMoeglich && einverstandenUndAusgeuebt then .ja else .offen

/-- § 90m Abs 2: Eine Einreihung in I L vor Ablauf der Gesamtverwendungsdauer ist zulässig. @key p90m/abs2 -/
def vorzeitigeEinreihung : Wertung := .ja

/-- § 90m Abs 1a: Die Verwendung, mit der eingereiht wird, gilt im damaligen Ausmaß als gesicherte (§ 90c Abs 2 Z 1); ein höheres Ausmaß ist
    dadurch nicht gesichert. Ergebnis: gesicherte Werteinheiten. @key p90m/abs1a -/
def gesicherteEinheiten (ausmassBeiEinreihung heute : Nat) : Nat := min ausmassBeiEinreihung heute

/-- § 90m Abs 3: Keine Ausschreibung, wenn schon ein Ausschreibungsverfahren die II-L-Tätigkeit brachte. @key p90m/abs3 -/
def ausschreibungFuerEinreihung (aufGrundAusschreibung : Bool) : Wertung := if aufGrundAusschreibung then .nein else .offen

/-- § 90m Abs 4: Können nicht alle gleichzeitig heranstehenden verwendet werden, sind zuerst jene mit längerer Verwendungsdauer als Lehrer
    einzureihen (Monate); bei gleicher Dauer offen. @key p90m/abs4 -/
def vorrangEinreihung (monateA monateB : Nat) : Wertung := if monateB < monateA then .ja else if monateA < monateB then .nein else .offen

example : einreihungInIL true true true = .ja ∧ einreihungInIL false true true = .offen ∧ einreihungInIL true false true = .offen ∧
    einreihungInIL true true false = .offen ∧ vorzeitigeEinreihung = .ja ∧ gesicherteEinheiten 18 20 = 18 ∧ gesicherteEinheiten 18 12 = 12 ∧
    ausschreibungFuerEinreihung true = .nein ∧ ausschreibungFuerEinreihung false = .offen ∧ vorrangEinreihung 40 39 = .ja ∧
    vorrangEinreihung 39 40 = .nein ∧ vorrangEinreihung 40 40 = .offen := by decide

/-! ## Jahresentlohnung (§ 90o) -/

/-- § 90o Abs 1 und 2: Jahresentlohnung je Jahreswerteinheit (l 1) bzw. Jahreswochenstunde in Cent. Für l 1: 62,59 % des Referenzbetrages
    (§ 3 Abs 4 GehG, in Cent; ab- und aufgerundet), sonst der genannte Satz. @key p90o/abs1 @key p90o/abs2 -/
def satzJeEinheit (g : LGruppe) (referenzbetrag : Nat) : Nat × Nat :=
  match g with
  | .l1 => (referenzbetrag * 6259 / 10000, (referenzbetrag * 6259 + 9999) / 10000)
  | .lph => (335040, 335040)
  | .l2a2 => (170280, 170280)
  | .l2a1 => (159480, 159480)
  | .l2b1 => (141600, 141600)
  | .l3 => (130920, 130920)

/-- Jahresentlohnung für `einheitenHundertstel` Jahreswerteinheiten oder -wochenstunden (abgerundet). -/
def jahresentlohnung (g : LGruppe) (referenzbetrag einheitenHundertstel : Nat) : Nat :=
  (satzJeEinheit g referenzbetrag).1 * einheitenHundertstel / 100

example : satzJeEinheit .l1 352235 = (220463, 220464) ∧ satzJeEinheit .lph 0 = (335040, 335040) ∧ satzJeEinheit .l2a2 0 = (170280, 170280) ∧
    satzJeEinheit .l2a1 0 = (159480, 159480) ∧ satzJeEinheit .l2b1 0 = (141600, 141600) ∧ satzJeEinheit .l3 0 = (130920, 130920) ∧
    jahresentlohnung .l2a2 0 2000 = 3405600 ∧ jahresentlohnung .l1 352235 1000 = 2204630 ∧
    GehG.Gehaltsschema.referenzbetrag 335270 = 352235 := by decide

/-! ## Dienstzulagen (§ 90p) -/

/-- Die Dienstzulagen des § 90p für Vertragslehrer im Schema II L, jede für sich (Beträge in Cent je Jahreswochenstunde und Jahr). -/
inductive Zulage
  /-- Abs 1 und 2: Fremdsprachen an Mittel- und Polytechnischen Schulen, Musik, Werkerziehung (Z 1 bis 4), l 3. `pts`: an Polytechnischen Schulen. -/
  | abs1L3 (ziffer1 ziffer3 pts : Bool)
  /-- Abs 2 Satz 1 und 2: Z 3 oder 4 mit Befähigung in l 2b 1. -/
  | abs2L2b1 (werkerziehungZ3 pts : Bool)
  /-- Abs 3: Fremdsprachen in l 2b 1 an Mittelschulen (`pts` falsch) oder Polytechnischen Schulen. -/
  | abs3 (pts : Bool)
  /-- Abs 4 Z 1 und 2: ohne die Voraussetzungen der höheren Gruppe (l 2a 1 an MS, SoS, PTS, Berufsschule; l 2b 1 an MS, SoS). -/
  | abs4Z1und2
  /-- Abs 4 Z 3: l 2b 1 ohne die Voraussetzungen für l 2b 3 an Polytechnischen und Berufsschulen. -/
  | abs4Z3
  /-- Abs 5 Satz 1: l 3 ohne Befähigung in den Verwendungen der Z 3 oder 4, oder Religionslehrer l 3 an MS, SoS, PTS. -/
  | abs5 (pts : Bool)
  /-- Abs 5 Schlussteil Satz 2: l 2b 1 nur nach Anlage 1 Z 26.2 lit b oder Z 26.8. -/
  | abs5L2b1 (pts : Bool)
  /-- Abs 6: zweisprachiger Unterricht in beiden Sprachen. -/
  | abs6
  /-- Abs 7: Kärnten, Zusatzausbildung Slowenisch, wenn Abs 6 nicht anzuwenden ist. -/
  | abs7
  /-- Abs 8: Klassenlehrer an Volks- und Sonderschulklassen mit mehreren Schulstufen; `einklassigOderZweiklassig`: ungeteilte einklassige oder
      geteilte Klasse zweiklassiger Schulen. -/
  | abs8 (einklassigOderZweiklassig : Bool)
  /-- Abs 9: Klassen mit verschiedenen Behinderungsarten an den genannten Schulen und Instituten. -/
  | abs9
  deriving DecidableEq, Repr

/-- § 90p: Betrag der Dienstzulage je Jahreswochenstunde in Cent. Die Voraussetzungen der jeweiligen Absätze (Gruppe, Verwendung, Befähigung)
    legt die gewählte Zulage fest; ob mehrere nebeneinander gebühren, sagt der Paragraf nicht, und die Summe wird nicht gebildet.
    @key p90p/abs1/satz1 @key p90p/abs1/z1 @key p90p/abs1/z2 @key p90p/abs1/z3 @key p90p/abs1/z4 @key p90p/abs2/satz1 @key p90p/abs2/satz2 @key p90p/abs2/satz3 @key p90p/abs2/satz4 @key p90p/abs3/satz1 @key p90p/abs3/satz2 @key p90p/abs4/satz1 @key p90p/abs4/z1 @key p90p/abs4/z2 @key p90p/abs4/z3/satz1 @key p90p/abs4/z3/satz2 @key p90p/abs5/satz1 @key p90p/abs5/z1 @key p90p/abs5/z2 @key p90p/abs5/s1/satz1 @key p90p/abs5/s1/satz2 @key p90p/abs6 @key p90p/abs7 @key p90p/abs8/satz1 @key p90p/abs8/satz2 @key p90p/abs8/z1 @key p90p/abs8/z2 @key p90p/abs8/s1 @key p90p/abs9 -/
def zulageBetrag : Zulage → Nat
  | .abs1L3 z1 z3 pts => 8950 + (if pts && (z1 || z3) then 3330 else 0)
  | .abs2L2b1 z3 pts => 2730 + (if pts && z3 then 1010 else 0)
  | .abs3 pts => if pts then 10980 else 6050
  | .abs4Z1und2 => 6050
  | .abs4Z3 => 10980
  | .abs5 pts => 4050 + (if pts then 3330 else 0)
  | .abs5L2b1 pts => 1290 + (if pts then 1010 else 0)
  | .abs6 => 6800
  | .abs7 => 1430
  | .abs8 e => if e then 9960 else 6500
  | .abs9 => 11570

/-- § 90p Abs 5 Schlussteil Satz 2: Wer nur nach Z 26.2 lit b oder Z 26.8 qualifiziert ist, erhält nicht zusätzlich die Zulage des Abs 4;
    der Anspruch auf Abs 4 ist ausgeschlossen. @key p90p/abs5/s1/satz2 -/
def abs4Anwendbar (nurZ262litbOderZ268 : Bool) : Wertung := if nurZ262litbOderZ268 then .nein else .offen

example : zulageBetrag (.abs1L3 true false true) = 12280 ∧ zulageBetrag (.abs1L3 false true true) = 12280 ∧
    zulageBetrag (.abs1L3 false false true) = 8950 ∧ zulageBetrag (.abs1L3 true false false) = 8950 ∧
    zulageBetrag (.abs2L2b1 true true) = 3740 ∧ zulageBetrag (.abs2L2b1 false true) = 2730 ∧ zulageBetrag (.abs2L2b1 true false) = 2730 ∧
    zulageBetrag (.abs3 false) = 6050 ∧ zulageBetrag (.abs3 true) = 10980 ∧ zulageBetrag .abs4Z1und2 = 6050 ∧ zulageBetrag .abs4Z3 = 10980 ∧
    zulageBetrag (.abs5 false) = 4050 ∧ zulageBetrag (.abs5 true) = 7380 ∧ zulageBetrag (.abs5L2b1 false) = 1290 ∧
    zulageBetrag (.abs5L2b1 true) = 2300 ∧ zulageBetrag .abs6 = 6800 ∧ zulageBetrag .abs7 = 1430 ∧ zulageBetrag (.abs8 false) = 6500 ∧
    zulageBetrag (.abs8 true) = 9960 ∧ zulageBetrag .abs9 = 11570 ∧ abs4Anwendbar true = .nein ∧ abs4Anwendbar false = .offen := by decide

/-! ## Leistungsdifferenzierter Unterricht (§ 90q) -/

/-- § 90q Abs 1: Jährliche Dienstzulage an Polytechnischen Schulen für II-L-Lehrer mit leistungsdifferenziertem Unterricht in Deutsch,
    Mathematik oder Lebender Fremdsprache: eine Gruppe 1 070,5 €, mehrere im selben Gegenstand 1 337,6 €, mehrere in verschiedenen
    1 606,5 €; ohne solche Gruppe keine Zulage nach diesem Absatz (`none`). @key p90q/abs1/satz1 @key p90q/abs1/satz2 @key p90q/abs1/z1 @key p90q/abs1/z2 @key p90q/abs1/z3 @key p90q/abs1/s1/satz1 -/
def zulagePts (gruppen : Nat) (verschiedeneGegenstaende : Bool) : Option Nat :=
  if gruppen = 0 then none else if gruppen = 1 then some 107050 else some (if verschiedeneGegenstaende then 160650 else 133760)

/-- § 90q Abs 1 Schlussteil Satz 2: Für zusätzlich an Polytechnischen Schulen für Kinder mit sonderpädagogischem Förderbedarf eingesetzte
    Lehrpersonen. Der Satz verweist auf „lit. a“ und „lit. b“, die es in Abs 1 nicht gibt: ab drei Wochenstunden bleiben Anspruch und Höhe offen,
    darunter sagt der Satz nichts. Ergebnis immer offen (siehe Spannungen). @key p90q/abs1/s1/satz2 -/
def sonderpaedagogikPts (_wochenstunden : Nat) : Wertung := .offen

/-- § 90q Abs 1a: Mittelschulen, Gruppen l 2a im Schema II L, Pflichtgegenstände Deutsch, Mathematik, Lebende Fremdsprache. Z 1 (1 070,5 €):
    ein Gegenstand in einer Klasse im vollen oder überwiegenden Ausmaß der Stundentafel; Z 2 (1 337,6 €): derselbe Gegenstand in mehreren
    Klassen oder mehrere Gegenstände in einer oder mehreren Klassen, jeweils im vollen oder überwiegenden Ausmaß. `vollKlassen`: Zahl der
    Unterrichtsaufträge je Klasse und Gegenstand im vollen oder überwiegenden Ausmaß. Für zusätzlich eingesetzte Lehrpersonen für Kinder mit
    sonderpädagogischem Förderbedarf (`sonderpaed`, `wochenstunden`) genügen drei bzw. sechs Wochenstunden. Gilt auch an Sonderschulen nach dem
    Lehrplan der Mittelschule (`sonderschuleMS`). @key p90q/abs1a/satz1 @key p90q/abs1a/satz2 @key p90q/abs1a/z1 @key p90q/abs1a/z2 -/
def zulageMittelschule (g : LGruppe) (schemaIIL mittelschule sonderschuleMS sonderpaed : Bool) (vollKlassen wochenstunden : Nat) : Option Nat :=
  if !(schemaIIL && (g = .l2a2 || g = .l2a1) && (mittelschule || sonderschuleMS)) then none
  else if decide (2 ≤ vollKlassen) || (sonderpaed && decide (6 ≤ wochenstunden)) then some 133760
  else if decide (1 ≤ vollKlassen) || (sonderpaed && decide (3 ≤ wochenstunden)) then some 107050
  else none

/-- § 90q Abs 2: Berufsschulen, leistungsdifferenzierte Pflichtgegenstände im betriebswirtschaftlichen und fachtheoretischen Unterricht, II L:
    1 oder 2 Gruppen 1 070,5 €, 3 oder 4 Gruppen 1 337,6 €, ab 5 Gruppen 1 478,1 € jährlich. @key p90q/abs2/satz1 @key p90q/abs2/satz2 @key p90q/abs2/z1 @key p90q/abs2/z2 @key p90q/abs2/z3 -/
def zulageBerufsschule (gruppen : Nat) : Option Nat :=
  if gruppen = 0 then none else if gruppen ≤ 2 then some 107050 else if gruppen ≤ 4 then some 133760 else some 147810

/-- § 90q Abs 2 Satz 2 (Fortsetzung): An lehrgangsmäßigen Berufsschulen gebührt die Zulage für das ganze betreffende Schuljahr, sonst für die
    Dauer der Verwendung. Ergebnis: Monate im Schuljahr. @key p90q/abs2/satz2 -/
def bezugsMonate (lehrgangsmaessig : Bool) (verwendungMonate : Nat) : Nat := if lehrgangsmaessig then 12 else verwendungMonate

example : zulagePts 0 false = none ∧ zulagePts 1 false = some 107050 ∧ zulagePts 1 true = some 107050 ∧ zulagePts 2 false = some 133760 ∧
    zulagePts 3 true = some 160650 ∧ sonderpaedagogikPts 3 = .offen ∧ zulageBerufsschule 0 = none ∧ zulageBerufsschule 2 = some 107050 ∧
    zulageBerufsschule 3 = some 133760 ∧ zulageBerufsschule 4 = some 133760 ∧ zulageBerufsschule 5 = some 147810 ∧
    bezugsMonate true 4 = 12 ∧ bezugsMonate false 4 = 4 := by decide
example : zulageMittelschule .l2a2 true true false false 1 0 = some 107050 ∧ zulageMittelschule .l2a1 true true false false 2 0 = some 133760 ∧
    zulageMittelschule .l2a2 true true false true 0 3 = some 107050 ∧ zulageMittelschule .l2a2 true true false true 0 2 = none ∧
    zulageMittelschule .l2a2 true true false true 0 6 = some 133760 ∧ zulageMittelschule .l2a2 true true false true 0 5 = some 107050 ∧
    zulageMittelschule .l2a2 true true false false 0 6 = none ∧ zulageMittelschule .l2b1 true true false false 2 0 = none ∧
    zulageMittelschule .l2a2 false true false false 2 0 = none ∧ zulageMittelschule .l2a2 true false true false 1 0 = some 107050 ∧
    zulageMittelschule .l2a2 true false false false 1 0 = none := by decide

example : satzJeEinheit .l1 139 = (87, 88) ∧ satzJeEinheit .l1 10000 = (6259, 6259) := by decide

/-! ## Erzieherzulage (§ 90r) -/

/-- Jährlicher Ansatz des § 90r Abs 1 in Cent; l ph ist nicht genannt (`none`). -/
def erzieherAnsatz : LGruppe → Option Nat
  | .l1 => some 640700
  | .l2a2 => some 566000
  | .l2a1 => some 566000
  | .l2b1 => some 470500
  | .l3 => some 353370
  | .lph => none

/-- § 90r Abs 1 bis 3: Jährliche Erzieherzulage für II-L-Vertragslehrer (Vertragserzieher). `anteilTausendstel`: Anteil der Lehrverpflichtung
    als Erzieher an Internatsschulen, Schülerheimen des Bundes oder gleichartigen Anstalten. Ab drei Vierteln voll, ab drei Achteln halb
    (abgerundet), darunter keine; `blvg109` (§ 10 Abs 9 BLVG anzuwenden): nach diesem Paragrafen keine Aussage (`none`); Gruppe ohne Ansatz
    (l ph) offen. @key p90r/abs1/satz1 @key p90r/abs1/satz2 @key p90r/abs1/satz3 @key p90r/abs2/satz1 @key p90r/abs3 -/
def erzieherzulage (g : LGruppe) (anteilTausendstel : Nat) (blvg109 : Bool) : Option Nat :=
  if blvg109 then none
  else if anteilTausendstel < 375 then some 0
  else match erzieherAnsatz g with
    | none => none
    | some a => some (if 750 ≤ anteilTausendstel then a else a / 2)

/-- Befund: Unter drei Achteln gebührt keine Erzieherzulage (ohne § 10 Abs 9 BLVG). -/
theorem vbg_lalt_erzieherzulage_unter_drei_achtel_nein (g : LGruppe) (a : Nat) (h : a < 375) : erzieherzulage g a false = some 0 := by
  simp [erzieherzulage, h]

example : erzieherAnsatz .l2a2 = some 566000 ∧ erzieherAnsatz .l2a1 = some 566000 ∧ erzieherAnsatz .l3 = some 353370 := by decide
example : erzieherzulage .l1 750 false = some 640700 ∧ erzieherzulage .l1 749 false = some 320350 ∧ erzieherzulage .l2a2 375 false = some 283000 ∧
    erzieherzulage .l2a1 374 false = some 0 ∧ erzieherzulage .l2b1 900 false = some 470500 ∧ erzieherzulage .l3 500 false = some 176685 ∧
    erzieherzulage .lph 800 false = none ∧ erzieherzulage .l1 800 true = none ∧ erzieherzulage .lph 100 false = some 0 := by decide

/-! ## Auszahlung (§ 90s) -/

/-- § 90s Abs 1 und 2: Monatsentgelt als ein Zwölftel der Jahresentlohnung; bei wechselndem Ausmaß anteilig (`anteilHundertstel` des Monats
    mit jenem Ausmaß). Abgerundet. @key p90s/abs1 @key p90s/abs2 -/
def monatsentgelt (jahresentlohnung anteilHundertstel : Nat) : Nat := jahresentlohnung * anteilHundertstel / 1200

/-- § 90s Abs 3: Müssen Änderungen des Unterrichtsjahres in den Hauptferien berücksichtigt werden? Ja, wenn das Dienstverhältnis nicht das
    ganze Unterrichtsjahr dauerte oder das Ausmaß wechselte, außer der Lehrer ist spätestens ab Oktober des nächsten Schuljahres wieder als
    Lehrkraft beim selben Dienstgeber tätig. @key p90s/abs3/satz1 @key p90s/abs3/satz2 -/
def hauptferienKuerzung (nichtGanzesJahr ausmassGewechselt wiederAbOktober : Bool) : Bool :=
  (nichtGanzesJahr || ausmassGewechselt) && !wiederAbOktober

/-- § 90s Abs 4: Endet das Dienstverhältnis vor Ablauf des Unterrichtsjahres, gebührt für die Zeit der Verwendung statt des Monatsentgelts ein
    Zehntel der Jahresentlohnung je Monat. @key p90s/abs4 -/
def monatsentgeltBeiFruehemEnde (jahresentlohnung : Nat) : Nat := jahresentlohnung / 10

/-- § 90s Abs 5 Satz 2: Monatlich ausgedrückte Zulagen werden mit dem Zwölffachen angesetzt. @key p90s/abs5/satz1 @key p90s/abs5/satz2 -/
def jahresbetragAusMonatszulage (monatsbetrag : Nat) : Nat := 12 * monatsbetrag

/-- § 90s Abs 6: II-L-Vertragslehrern gebühren auch Sonderzahlungen nach § 8a Abs 2. @key p90s/abs6 -/
def sonderzahlungenGebuehren : Wertung := .ja

example : monatsentgelt 3600000 100 = 300000 ∧ monatsentgelt 3600000 50 = 150000 ∧ hauptferienKuerzung true false false = true ∧
    hauptferienKuerzung false true false = true ∧ hauptferienKuerzung false false false = false ∧ hauptferienKuerzung true true true = false ∧
    monatsentgeltBeiFruehemEnde 3600000 = 360000 ∧ jahresbetragAusMonatszulage 15000 = 180000 ∧ sonderzahlungenGebuehren = .ja := by decide

/-! ## Vergütungen und Abgeltungen (§ 90t) -/

/-- § 90t: Vergütungen und Abgeltungen des GehG für II-L-Vertragslehrer, bei Vorliegen der gesetzlichen Voraussetzungen: Klassenvorstand,
    Kustodiate, mehrtägige Schulveranstaltungen, abschließende Prüfungen, individuelle Lernbegleitung. Für die anderen Arten des § 90e Abs 4
    sagt der Paragraf nichts (`offen`). @key p90t/t1/satz1 @key p90t/z1 @key p90t/z2 @key p90t/z3 @key p90t/z4 @key p90t/z5 @key p90t/s1 -/
def verguetungIIL (a : VBG.LehramtAltEntgelt.Verguetungsart) (voraussetzungenGehG : Bool) : Wertung :=
  if !voraussetzungenGehG then .nein
  else match a with
    | .klassenvorstand | .kustodiat | .schulveranstaltung | .abschlusspruefung | .lernbegleitung => .ja
    | _ => .offen

example : verguetungIIL .klassenvorstand true = .ja ∧ verguetungIIL .schulpraktischOderMentoring true = .offen ∧
    verguetungIIL .deutschfoerderklasse true = .offen ∧ verguetungIIL .lernbegleitung false = .nein ∧
    verguetungIIL .abschlusspruefung true = .ja := by decide

end AustrianLawLean.VBG.LehramtAltSchemaZwei
