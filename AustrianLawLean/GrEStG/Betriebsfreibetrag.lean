import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Uebergang
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Freibeträge für Betriebsübergaben und land- und forstwirtschaftliche Grundstücke (GrEStG § 3 Abs 1 Z 2 und 2a)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 3 (`NOR40269927`), § 18
(`NOR40273550`). Ältere Fassungen des § 3: 2016 (`NOR40178349`), 2020 (`NOR40218868`), 2024 (`NOR40254509`). Die Wortlaute der Z 2 und 2a gelten in
der hier gerechneten Form ab den ab 1. Jänner 2016 verwirklichten Erwerben oder bei Tod des Erblassers ab diesem Tag (§ 18 Abs 2p).

Zitate:
* **§ 3 Abs 1 Z 2 lit a GrEStG:** „Umfasst sind nur Grundstücke, – soweit sie zum Betriebsvermögen eines erworbenen Betriebes oder Teilbetriebes
  gehören, der der Einkunftserzielung gemäß § 2 Abs. 3 Z 2 oder 3 des Einkommensteuergesetzes 1988 dient, oder – die der Mitunternehmerschaft von
  einem Mitunternehmer zur Nutzung überlassen sind (Sonderbetriebsvermögen), wenn diese gemeinsam mit Mitunternehmeranteilen zugewendet werden und
  der Übergeber im Zeitpunkt des Entstehens der Steuerschuld mindestens zu einem Viertel unmittelbar am Vermögen der Gesellschaft beteiligt ist.“
* **§ 3 Abs 1 Z 2 lit b GrEStG:** „Der Übergeber hat im Falle einer Zuwendung unter Lebenden – das 55. Lebensjahr vollendet oder – ist wegen
  körperlicher, psychischer, sinnesbedingter oder kognitiver Funktionseinschränkungen in einem Ausmaß erwerbsunfähig, dass er nicht in der Lage
  ist, seinen Betrieb fortzuführen oder die mit seiner Stellung als Gesellschafter verbundenen Aufgaben oder Verpflichtungen zu erfüllen.“
* **§ 3 Abs 1 Z 2 lit c GrEStG:** „Die Befreiung steht nur bis zu einem Wert von 900 000 Euro (Freibetrag) zu. Liegt ein teilentgeltlicher Erwerb
  vor, vermindert sich der Freibetrag aliquot in jenem Ausmaß, der dem entgeltlichen Teil entspricht; der verminderte Freibetrag ist vom Wert des
  unentgeltlichen Teils abzuziehen.“
* **§ 3 Abs 1 Z 2 lit d und e GrEStG** (gekürzt): „Der Freibetrag (Freibetragsteil gemäß lit. e) steht bei jedem Erwerb von Vermögen gemäß lit. a
  zu, wenn Gegenstand der Zuwendung ist – ein Anteil von mindestens einem Viertel des Betriebes, […] – ein Mitunternehmeranteil in dem in lit. a
  zweiter Teilstrich angeführten Ausmaß.“ und „Bei einem Erwerb durch mehrere Erwerber steht jedem Erwerber unter Berücksichtigung der Teilstriche 1
  bis 3 der seinem Anteil am erworbenen Vermögen entsprechende Teil des Freibetrages zu.“
* **§ 3 Abs 1 Z 2 lit f und g GrEStG:** „Die Steuer ist nachzuerheben, wenn der Erwerber innerhalb von fünf Jahren nach dem Erwerb das Vermögen
  gemäß lit. a oder wesentliche Grundlagen davon entgeltlich oder unentgeltlich überträgt, betriebsfremden Zwecken zuführt oder wenn der Betrieb oder
  Teilbetrieb aufgegeben wird. Der Erwerber hat Umstände, die zur Nacherhebung der Steuer führen, innerhalb eines Monats nach ihrem Eintritt dem
  Finanzamt Österreich anzuzeigen.“ und „Lit. f gilt nicht, wenn die Vermögensübertragung einen nach dieser Bestimmung steuerbegünstigten Erwerb
  darstellt oder das erworbene Vermögen Gegenstand einer Umgründung nach dem Umgründungssteuergesetz, BGBl. Nr. 699/1991, in der jeweils geltenden
  Fassung, ist, sofern für das an seine Stelle getretene Vermögen kein in lit. f angeführter Grund für eine Nacherhebung der Steuer eintritt.“
* **§ 3 Abs 1 Z 2a GrEStG** (gekürzt): „Erwerbe von land- und forstwirtschaftlichen Grundstücken durch den in § 26a Abs. 1 Z 1 des
  Gerichtsgebührengesetzes genannten Personenkreis, sofern eine Gegenleistung nicht vorhanden, nicht ermittelbar oder geringer als der Einheitswert
  des Grundstückes ist, […] Die Befreiung steht nur bis zu einem Wert von 365 000 Euro (Freibetrag) zu. […] Z 2 lit. b und d bis g sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: die VwGH-Rechtssätze zu „GrEStG 1987 §3 Abs1 Z2“ (14 Treffer) sowie §3 (49), alle geholt. Sie betreffen die
frühere Z 2 (Erwerbe von Todes wegen und Schenkungen) und tragen zum Betriebsfreibetrag nichts bei. Die Volltextsuche »Betriebsfreibetrag« ergab
0 Treffer.

## Spannungen

**Wortlautfragen:**
* Die Befreiung für den Mitunternehmeranteil (lit d dritter Teilstrich) verweist auf das in lit a zweiter Teilstrich angeführte Ausmaß. Dort steht,
  dass der Übergeber mindestens ein Viertel hält; lit d kann das übertragene Viertel oder die Beteiligung des Übergebers meinen. Das Modell
  antwortet nur, wenn beide Lesarten gleich ausgehen (`mitunternehmeranteil_beide_lesarten`).
* lit d erlaubt den Freibetragsteil „bei jedem Erwerb von Vermögen gemäß lit. a“; ein Grundstück allein, ohne Betrieb, ist davon nicht erfasst.

## Befunde

* **Freibetrag, nicht Freigrenze (`betrieb_ueber_900000`):** Über 900 000 Euro wird nur der Rest besteuert.
* **Deckel je Lesart (`grestg_betrieb_deckel_lesarten`):** 1 500 000 Euro, 900 000 Euro Freibetrag: 7 500 Euro, in der Gegenlesart
  ohne den befreiten Teil 3 000 Euro.
* **Teilentgelt kürzt den Freibetrag (`teilentgelt_kuerzt_freibetrag`).**
* **Die Teile übersteigen nie den Freibetrag (`freibetragsteile_nicht_mehr_als_ganz`).**
* **Die fünf Jahre zählen mit dem letzten Tag (`fuenfjahresfrist_grenzen`).**

**Annahmen:** Alle Beträge in Cent. Der Wert ist die Summe der begünstigten Grundstückswerte dieses Erwerbs; der aliquote Freibetrag wird abgerundet
(Cent). Ob ein Grundstück wesentliche Grundlage ist, ob der Übergeber erwerbsunfähig ist und ob das Gutachten bzw. die Beurteilung des
Sozialversicherungsträgers vorliegt, sind Eingaben. Die Freigrenze des § 3 Abs 1 Z 1 bleibt an der ungekürzten Bemessung.
Lesart zum Sonderbetriebsvermögen (lit a zweiter Teilstrich): Der Strich nennt die Einkunftsart des § 2 Abs 3 Z 2 oder 3 EStG (bzw. Z 1) nicht; das
Modell verlangt sie auch dort, weil sich der erste Strich und der Betrieb, dem das Grundstück zur Nutzung überlassen ist, darauf beziehen.
Gegenlesart: Sonderbetriebsvermögen ist ohne Rücksicht auf die Einkunftsart begünstigt. Die Nacherhebung ist für Erwerbe ab 2016 gerechnet.
Bei Z 2 ist die Steuer auf den Rest nach § 7 Abs 1 Z 2 lit b mit 0,5 Prozent des Grundstückswerts begrenzt. Was „vom Grundstückswert“ meint,
steht nicht im Text; `Deckellesart` rechnet drei Lesarten. Hauptlesart (`unentgeltlicherWert`): der Grundstückswert, soweit er unentgeltlich
erworben wird, ohne Abzug des Freibetrags (beim unentgeltlichen Erwerb also der ganze Wert). Die Erläuterungen zum Steuerreformgesetz
2015/2016 (ErlRV 684 BlgNR 25. GP) sagen, die Steuer solle ‚mit 0,5% des (anteiligen) Grundstückswertes (ohne Abzug des
Betriebsfreibetrages) begrenzt werden‘. Sie sind nicht Teil des Gesetzes. Gegenlesarten: der ganze Grundstückswert (`ganzerWert`), nur
der steuerpflichtige Rest (`steuerpflichtigerRest`). Eine BMF-Praxis dazu wurde nicht geprüft. Die Steuer wird einmal am Ende nach § 204
Abs 1 BAO gerundet.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Die Höhe der nachzuerhebenden Steuer rechnet `GrEStG/Tarif` (`nacherhebung`); das Wahlrecht des § 18 Abs 2p Satz 3 nicht hier.
* Was bei Tod des Erwerbers innerhalb der fünf Jahre gilt: lit f nennt Übertragung, betriebsfremde Zwecke und Aufgabe.
* Die Steuer auf den Rest nach der Befreiung der Z 2a (§ 7 Abs 1 Z 2 lit d, 2 Prozent vom Einheitswert): `steuerBetrieb` gilt nur für Z 2.
* Die Ermittlung des Einheitswerts (Z 2a) und die Bewertung der Grundstücke.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Z 2 und 2a GrEStG (Freibetrag 900 000 Euro beim Betrieb, 365 000 Euro Land- und Forstwirtschaft, Nacherhebung), § 18 Abs 2p | `betrieb_ueber_900000`, `teilentgelt_kuerzt_freibetrag`, `freibetragsteile_nicht_mehr_als_ganz`, `fuenfjahresfrist_grenzen`, `mitunternehmeranteil_beide_lesarten`

namespace AustrianLawLean.GrEStG.Betriebsfreibetrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.GrEStG.Uebergang (Fall neu)
open AustrianLawLean.GrEStG.Steuer (Entgeltlichkeit einstufung stufenMilli runden)
open AustrianLawLean.GGG.Eintragungsgebuehr (Verhaeltnis beguenstigt)

/-- Der Freibetrag der Z 2 (900 000 Euro, in Cent).
    @key 10004531/p3/abs1/z2/litc/satz1 -/
def freibetragBetrieb : Nat := 90000000

/-- Der Freibetrag der Z 2a (365 000 Euro, in Cent).
    @key 10004531/p3/abs1/z2a/litb -/
def freibetragLandForst : Nat := 36500000

/-- § 18 Abs 2p Satz 1: Die Z 2, 2a und 7 gelten in dieser Fassung für Erwerbe, die ab 1. Jänner 2016 verwirklicht werden oder bei denen der
    Erblasser ab diesem Tag gestorben ist; `none`: ein dafür maßgeblicher Tag fehlt. -/
def neuesBefreiungsrecht (verwirklicht tod : Option Datum) : Option Bool :=
  neu .reform2016 ⟨verwirklicht, none, none, tod, none⟩

/-! ## Welche Grundstücke, welcher Übergeber, was wird zugewendet -/

/-- Einkunftsart des Betriebes, dem das Grundstück dient (§ 2 Abs 3 EStG 1988). -/
inductive Einkunft where
  /-- Z 1: Land- und Forstwirtschaft. -/
  | landUndForst
  /-- Z 2 oder 3: selbständige Arbeit oder Gewerbebetrieb. -/
  | selbstaendigOderGewerbe
  | andere
  deriving DecidableEq, Repr

/-- Wie das Grundstück mit dem Betrieb zusammenhängt. -/
inductive Bindung where
  /-- Betriebsvermögen eines erworbenen Betriebes oder Teilbetriebes mit dieser Einkunftsart. -/
  | betriebsvermoegen (einkunft : Einkunft)
  /-- Sonderbetriebsvermögen: gemeinsam mit Mitunternehmeranteilen zugewendet; die Beteiligung des Übergebers am Gesellschaftsvermögen bei
      Entstehen der Steuerschuld in Promille. -/
  | sonderbetriebsvermoegen (einkunft : Einkunft) (gemeinsamMitAnteil : Bool) (uebergeberPromille : Nat)
  | privat
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2 lit a (bzw. Z 2a lit a): Gehört das Grundstück zum begünstigten Vermögen? `gewuenscht` ist die Einkunftsart, die die Ziffer
    verlangt.
    @key 10004531/p3/abs1/z2/lita/satz1, 10004531/p3/abs1/z2/lita/strich1, 10004531/p3/abs1/z2/lita/strich2, 10004531/p3/abs1/z2a/lita/satz1,
    @key 10004531/p3/abs1/z2a/lita/strich1, 10004531/p3/abs1/z2a/lita/strich2 -/
def beguenstigtesVermoegen (gewuenscht : Einkunft) : Bindung → Bool
  | .betriebsvermoegen e => e == gewuenscht
  | .sonderbetriebsvermoegen e g p => e == gewuenscht && g && decide (250 ≤ p)
  | .privat => false

/-- Die Zuwendung und der Übergeber. -/
inductive Zuwendung where
  | vonTodesWegen
  /-- Unter Lebenden: vollendete Lebensjahre des Übergebers, Erwerbsunfähigkeit und ob das medizinische Gutachten bzw. die Beurteilung des
      Sozialversicherungsträgers vorliegt. -/
  | unterLebenden (lebensjahre : Nat) (erwerbsunfaehig : Wertung) (gutachtenOderSozialversicherung : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2 lit b: Erfüllt der Übergeber die Voraussetzung? Von Todes wegen gibt es keine; unter Lebenden 55 vollendete Jahre oder
    Erwerbsunfähigkeit, die nur auf Gutachten oder Beurteilung des Sozialversicherungsträgers bejaht werden kann.
    @key 10004531/p3/abs1/z2/litb/satz1, 10004531/p3/abs1/z2/litb/strich1, 10004531/p3/abs1/z2/litb/strich2/satz1,
    @key 10004531/p3/abs1/z2/litb/strich2/satz2 -/
def uebergeberErfuellt : Zuwendung → Wertung
  | .vonTodesWegen => .ja
  | .unterLebenden alter unfaehig nachweis =>
      if 55 ≤ alter then .ja else Wertung.und unfaehig (if nachweis then .ja else .offen)

/-- Der Gegenstand der Zuwendung. -/
inductive Gegenstand where
  /-- Ein Anteil des Betriebes in Promille (1000 ist der ganze Betrieb). -/
  | betriebsanteil (promille : Nat)
  /-- Ein Teilbetrieb oder ein Anteil davon; die Angabe: sein Wert im Verhältnis zum ganzen Betrieb (Promille). -/
  | teilbetrieb (wertPromille : Nat)
  /-- Ein Mitunternehmeranteil: der übertragene Anteil und die Beteiligung des Übergebers vor der Übertragung (Promille). -/
  | mitunternehmeranteil (uebertragenPromille uebergeberPromille : Nat)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2 lit d: Steht der Freibetrag zu? Beim Mitunternehmeranteil sind beide Lesarten gerechnet (übertragener Anteil oder Beteiligung des
    Übergebers mindestens ein Viertel); weichen sie ab, ist es offen.
    @key 10004531/p3/abs1/z2/litd/satz1, 10004531/p3/abs1/z2/litd/strich1, 10004531/p3/abs1/z2/litd/strich2,
    @key 10004531/p3/abs1/z2/litd/strich3 -/
def gegenstandGenuegt : Gegenstand → Wertung
  | .betriebsanteil p => .ofBool (decide (250 ≤ p))
  | .teilbetrieb w => .ofBool (decide (250 ≤ w))
  | .mitunternehmeranteil u h =>
      if decide (250 ≤ u) = decide (250 ≤ h) then .ofBool (decide (250 ≤ u)) else .offen

/-- § 3 Abs 1 Z 2 lit e: Der Freibetragsteil, entsprechend dem Anteil des erworbenen Vermögens; auch bei mehreren Erwerbern je nach dem Anteil jedes
    Erwerbers (Cent, abgerundet).
    @key 10004531/p3/abs1/z2/lite/satz1, 10004531/p3/abs1/z2/lite/strich1, 10004531/p3/abs1/z2/lite/strich2,
    @key 10004531/p3/abs1/z2/lite/strich3, 10004531/p3/abs1/z2/lite/s1 -/
def freibetragsteil (voll : Nat) : Gegenstand → Nat
  | .betriebsanteil p => voll * p / 1000
  | .teilbetrieb w => voll * w / 1000
  | .mitunternehmeranteil u _ => voll * u / 1000

/-- § 3 Abs 1 Z 2 lit c Satz 2: Beim teilentgeltlichen Erwerb vermindert sich der Freibetrag aliquot um den entgeltlichen Teil.
    @key 10004531/p3/abs1/z2/litc/satz2 -/
def freibetragNachEntgelt (freibetrag wert gegenleistung : Nat) : Nat :=
  freibetrag * (wert - gegenleistung) / wert

/-! ## Die Befreiung -/

/-- Das Ergebnis: der befreite Wert in Cent. -/
inductive Befreiung where
  /-- Vor dem Stichtag des § 18 Abs 2p ist die frühere Befreiung hier nicht gerechnet. -/
  | nichtGerechnet
  | keine
  /-- Eine Voraussetzung ist offen. -/
  | offen
  | befreit (cent : Nat)
  deriving DecidableEq, Repr

/-- Die gemeinsamen Angaben zu einem Betriebserwerb. -/
structure Betriebserwerb where
  /-- Der Erwerber ist eine natürliche Person. -/
  natuerlichePerson : Bool
  bindung : Bindung
  zuwendung : Zuwendung
  gegenstand : Gegenstand
  /-- Der Erwerb: Wert der begünstigten Grundstücke, Gegenleistung, Verhältnis (§ 7 Abs 1 Z 1). -/
  erwerb : Steuer.Erwerb
  /-- Tag, an dem der Erwerbsvorgang verwirklicht wird. -/
  verwirklicht : Option Datum
  /-- Todestag des Erblassers, falls von Todes wegen. -/
  tod : Option Datum
  deriving DecidableEq, Repr

private def anwenden (w : Wertung) (betrag : Nat) : Befreiung :=
  match w with
  | .ja => .befreit betrag
  | .nein => .keine
  | .offen => .offen

/-- § 3 Abs 1 Z 2: der befreite Teil der Grundstückswerte beim unentgeltlichen oder teilentgeltlichen Betriebserwerb.
    @key 10004531/p3/abs1/z2/satz1 -/
def betriebsbefreiung (b : Betriebserwerb) : Befreiung :=
  if neuesBefreiungsrecht b.verwirklicht b.tod ≠ some true then .nichtGerechnet
  else if !b.natuerlichePerson || einstufung b.erwerb == .entgeltlich ||
      !beguenstigtesVermoegen .selbstaendigOderGewerbe b.bindung then .keine
  else
    let fb := freibetragsteil freibetragBetrieb b.gegenstand
    let w := b.erwerb.grundstueckswert
    let unentgeltlicherTeil :=
      if einstufung b.erwerb = .teilentgeltlich then w - b.erwerb.gegenleistung else w
    let grenze :=
      if einstufung b.erwerb = .teilentgeltlich then freibetragNachEntgelt fb w b.erwerb.gegenleistung else fb
    anwenden (Wertung.und (uebergeberErfuellt b.zuwendung) (gegenstandGenuegt b.gegenstand)) (min grenze unentgeltlicherTeil)

/-- Die Voraussetzungen der Z 2a, die die Z 2 nicht hat. -/
structure LandForstErwerb where
  /-- Land- und forstwirtschaftliches Grundstück. -/
  landUndForstwirtschaftlich : Bool
  verhaeltnis : Verhaeltnis
  /-- Eine Gegenleistung ist nicht vorhanden, nicht ermittelbar oder geringer als der Einheitswert. -/
  gegenleistungUnterEinheitswert : Bool
  /-- Der Wert, bis zu dem befreit wird (Cent). -/
  wert : Nat
  bindung : Bindung
  zuwendung : Zuwendung
  gegenstand : Gegenstand
  verwirklicht : Option Datum
  tod : Option Datum
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 2a: Freibetrag 365 000 Euro; Z 2 lit b und d bis g gelten mit, die Kürzung beim Teilentgelt (lit c) nicht.
    @key 10004531/p3/abs1/z2a/satz1, 10004531/p3/abs1/z2a/litc -/
def landForstBefreiung (l : LandForstErwerb) : Befreiung :=
  if neuesBefreiungsrecht l.verwirklicht l.tod ≠ some true then .nichtGerechnet
  else if !l.landUndForstwirtschaftlich || !beguenstigt l.verhaeltnis || !l.gegenleistungUnterEinheitswert ||
      !beguenstigtesVermoegen .landUndForst l.bindung then .keine
  else anwenden (Wertung.und (uebergeberErfuellt l.zuwendung) (gegenstandGenuegt l.gegenstand))
      (min (freibetragsteil freibetragLandForst l.gegenstand) l.wert)

/-! ## Die Steuer auf den Rest -/

/-- Lesarten zum Deckel des § 7 Abs 1 Z 2 lit b: wovon die 0,5 Prozent gerechnet werden. -/
inductive Deckellesart where
  /-- Vom Grundstückswert, soweit er unentgeltlich erworben wird, ohne Abzug des Freibetrags (Hauptlesart, ErlRV 684 BlgNR 25. GP). -/
  | unentgeltlicherWert
  /-- Vom ganzen Grundstückswert, auch beim Teilentgelt. -/
  | ganzerWert
  /-- Nur vom steuerpflichtigen Rest nach dem Freibetrag. -/
  | steuerpflichtigerRest
  deriving DecidableEq, Repr

/-- Die Steuer (Cent) eines Erwerbs nach § 3 Abs 1 Z 2, wenn `befreit` Cent des Grundstückswerts befreit sind: Der Freibetrag geht vom
    unentgeltlichen Teil ab, der dann dem Stufentarif unterliegt, höchstens mit 0,5 Prozent nach `lesart`; dazu beim Teilentgelt
    3,5 Prozent der Gegenleistung. Einmal gerundet. Unter der Freigrenze von 1 100 Euro (an der ungekürzten Bemessung) keine Steuer. Für
    einen entgeltlichen Erwerb gibt es die Befreiung nicht.
    @key 10004531/p7/abs1/z2/litb/satz1, 10004531/p7/abs1/z2/litb/satz2 -/
def steuerRest (e : Steuer.Erwerb) (befreit : Nat) (lesart : Deckellesart) : Nat :=
  let rechne (teil gegenleistung : Nat) : Nat :=
    let deckelwert := match lesart with
      | .unentgeltlicherWert => teil
      | .ganzerWert => e.grundstueckswert
      | .steuerpflichtigerRest => teil - befreit
    runden (min (stufenMilli e.vorerwerbe (teil - befreit)) (deckelwert * 5) + gegenleistung * 35)
  if Steuer.grundlage e ≤ 110000 then 0
  else match einstufung e with
    | .entgeltlich => Steuer.betrag e
    | .unentgeltlich => rechne e.grundstueckswert 0
    | .teilentgeltlich => rechne (e.grundstueckswert - e.gegenleistung) e.gegenleistung

/-- Die Steuer (Cent) beim Betriebserwerb: mit Befreiung `steuerRest`, ohne Befreiung der Tarif (`Steuer.betrag`). `none`: Recht vor dem
    Stichtag des § 18 Abs 2p, oder eine Voraussetzung der Befreiung ist offen. -/
def steuerBetrieb (b : Betriebserwerb) (lesart : Deckellesart := .unentgeltlicherWert) : Option Nat :=
  match betriebsbefreiung b with
  | .nichtGerechnet => none
  | .offen => none
  | .keine => some (Steuer.betrag b.erwerb)
  | .befreit c => some (steuerRest b.erwerb c lesart)

/-! ## Nacherhebung (lit f und g) -/

/-- Was innerhalb der Frist geschieht. -/
inductive Ereignis where
  /-- Entgeltliche oder unentgeltliche Übertragung: betrifft sie das Vermögen oder wesentliche Grundlagen davon, und ist sie ein nach Z 2
      begünstigter Erwerb? -/
  | uebertragung (wesentlich : Wertung) (beguenstigterErwerb : Wertung)
  /-- Zuführung zu betriebsfremden Zwecken. -/
  | betriebsfremd (wesentlich : Wertung)
  /-- Aufgabe des Betriebes oder Teilbetriebes. -/
  | aufgabe
  /-- Umgründung nach dem UmgrStG; die Angabe: tritt für das Ersatzvermögen ein Grund der lit f ein? -/
  | umgruendung (grundBeimErsatzvermoegen : Wertung)
  deriving DecidableEq, Repr

/-- Die Nacherhebungsgründe der lit f mit den Ausnahmen der lit g.
    @key 10004531/p3/abs1/z2/litg -/
def nacherhebungsgrund : Ereignis → Wertung
  | .uebertragung w b => Wertung.und w (Wertung.nicht b)
  | .betriebsfremd w => w
  | .aufgabe => .ja
  | .umgruendung g => g

/-- Liegt das Ereignis innerhalb von fünf Jahren nach dem Erwerb? Der letzte Tag zählt; zwischen ihm und dem nächsten nicht freien Tag
    (§ 108 Abs 3 BAO) bleibt es offen. -/
def innerhalbFuenfJahren (k : Kalender) (erwerb ereignis : Datum) : Wertung :=
  let ende := Datum.plusJahre erwerb 5
  if Datum.le ereignis ende then .ja
  else if ereignis.toTag ≤ BAO.Fristen.fristEnde k (.tage 0) ende then .offen
  else .nein

/-- § 3 Abs 1 Z 2 lit f: Wird die Steuer nachgehoben? `erwerb` ist der Tag des Erwerbs; für Erwerbe vor dem 1. Jänner 2016 gilt die
    frühere Fassung, die hier nicht gerechnet ist (`none`).
    @key 10004531/p3/abs1/z2/litf/satz1 -/
def nacherhebung (k : Kalender) (erwerb ereignisTag : Datum) (e : Ereignis) : Option Wertung :=
  if neuesBefreiungsrecht (some erwerb) none = some true then
    some (Wertung.und (nacherhebungsgrund e) (innerhalbFuenfJahren k erwerb ereignisTag))
  else none

/-- § 3 Abs 1 Z 2 lit f Satz 2 und Z 7: Letzter Tag für die Anzeige an das Finanzamt Österreich, ein Monat nach Eintritt des Umstands. Reine
    Fristrechnung nach § 108 BAO ohne eigenen Stichtag; ob eine Nacherhebung in Betracht kommt, entscheiden `nacherhebung` und
    `Ehewohnung.wegfall`.
    @key 10004531/p3/abs1/z2/litf/satz2 -/
def anzeigeFristEnde (k : Kalender) (eintritt : Datum) : Tag := BAO.Fristen.fristEnde k (.monate 1) eintritt

/-! ## Sätze -/

private def uebergabe (wert gegenleistung : Nat) (verh : Verhaeltnis) (alter : Nat) (g : Gegenstand) : Betriebserwerb :=
  ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden alter .nein false, g, ⟨gegenleistung, wert, verh, 0⟩,
    some ⟨2026, 3, 1⟩, none⟩

/-- Befund (Freibetrag): Die Mutter (60) schenkt den ganzen Betrieb mit Grundstückswert 1 Million Euro: 900 000 Euro sind befreit, der Rest kostet
    500 Euro statt 25 250 Euro (Stufentarif ohne Freibetrag). Ein Betrieb mit Grundstückswert 800 000 Euro ist ganz befreit. -/
theorem betrieb_ueber_900000 :
    betriebsbefreiung (uebergabe 100000000 0 .geradeLinie 60 (.betriebsanteil 1000)) = .befreit 90000000 ∧
    steuerBetrieb (uebergabe 100000000 0 .geradeLinie 60 (.betriebsanteil 1000)) = some 50000 ∧
    Steuer.betrag ⟨0, 100000000, .geradeLinie, 0⟩ = 2525000 ∧
    betriebsbefreiung (uebergabe 80000000 0 .geradeLinie 60 (.betriebsanteil 1000)) = .befreit 80000000 ∧
    steuerBetrieb (uebergabe 80000000 0 .geradeLinie 60 (.betriebsanteil 1000)) = some 0 := by
  decide

/-- Befund (lit c Satz 2): Zahlt ein Fremder 400 000 von 1 Million Euro (teilentgeltlich), schrumpft der Freibetrag auf 540 000 Euro (60 Prozent) und
    geht vom unentgeltlichen Teil von 600 000 Euro ab. -/
theorem teilentgelt_kuerzt_freibetrag :
    freibetragNachEntgelt 90000000 100000000 40000000 = 54000000 ∧
    betriebsbefreiung (uebergabe 100000000 40000000 .sonstige 60 (.betriebsanteil 1000)) = .befreit 54000000 ∧
    betriebsbefreiung (uebergabe 100000000 80000000 .sonstige 60 (.betriebsanteil 1000)) = .keine := by
  decide

/-- Befund (lit e): Die Freibetragsteile zweier Erwerber, deren Anteile zusammen höchstens den ganzen Betrieb ausmachen, übersteigen den
    Freibetrag nicht. -/
theorem freibetragsteile_nicht_mehr_als_ganz (p q : Nat) (h : p + q ≤ 1000) :
    freibetragsteil freibetragBetrieb (.betriebsanteil p) + freibetragsteil freibetragBetrieb (.betriebsanteil q)
      ≤ freibetragBetrieb := by
  simp only [freibetragsteil, freibetragBetrieb]
  omega

/-- Befund (lit b und d): Grenzen 54 und 55 Jahre; ein Viertel genügt, 24,9 Prozent nicht; ohne Gutachten bleibt die Erwerbsunfähigkeit offen. -/
theorem uebergeber_und_gegenstand_grenzen :
    uebergeberErfuellt (.unterLebenden 55 .nein false) = .ja ∧ uebergeberErfuellt (.unterLebenden 54 .nein true) = .nein ∧
    uebergeberErfuellt (.unterLebenden 54 .ja true) = .ja ∧ uebergeberErfuellt (.unterLebenden 54 .ja false) = .offen ∧
    uebergeberErfuellt .vonTodesWegen = .ja ∧
    gegenstandGenuegt (.betriebsanteil 250) = .ja ∧ gegenstandGenuegt (.betriebsanteil 249) = .nein ∧
    gegenstandGenuegt (.teilbetrieb 250) = .ja ∧ gegenstandGenuegt (.teilbetrieb 249) = .nein := by
  decide

/-- Befund (Lesarten zum Mitunternehmeranteil): Wo beide gleich ausgehen, ist die Antwort bestimmt, sonst offen. -/
theorem mitunternehmeranteil_beide_lesarten :
    gegenstandGenuegt (.mitunternehmeranteil 250 500) = .ja ∧ gegenstandGenuegt (.mitunternehmeranteil 100 200) = .nein ∧
    gegenstandGenuegt (.mitunternehmeranteil 100 500) = .offen ∧ gegenstandGenuegt (.mitunternehmeranteil 250 100) = .offen ∧
    freibetragsteil freibetragBetrieb (.mitunternehmeranteil 250 500) = 22500000 := by
  decide

/-- Befund (lit a): Privates Grundstück nicht; Sonderbetriebsvermögen nur mit dem Anteil zusammen und mit mindestens einem Viertel. -/
theorem vermoegen_grenzen :
    beguenstigtesVermoegen .selbstaendigOderGewerbe .privat = false ∧
    beguenstigtesVermoegen .selbstaendigOderGewerbe (.betriebsvermoegen .landUndForst) = false ∧
    beguenstigtesVermoegen .selbstaendigOderGewerbe (.sonderbetriebsvermoegen .selbstaendigOderGewerbe true 250) = true ∧
    beguenstigtesVermoegen .selbstaendigOderGewerbe (.sonderbetriebsvermoegen .selbstaendigOderGewerbe true 249) = false ∧
    beguenstigtesVermoegen .selbstaendigOderGewerbe (.sonderbetriebsvermoegen .selbstaendigOderGewerbe false 500) = false ∧
    beguenstigtesVermoegen .landUndForst (.betriebsvermoegen .landUndForst) = true := by
  decide

/-- Befund (lit f): Der letzte Tag der fünf Jahre zählt; der 1. März 2031 ist ein Samstag, bis zum Montag bleibt es offen, danach nicht. -/
theorem fuenfjahresfrist_grenzen :
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ .aufgabe = some .ja ∧
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2031, 3, 3⟩ .aufgabe = some .offen ∧
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2031, 3, 4⟩ .aufgabe = some .nein ∧
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ (.uebertragung .ja .ja) = some .nein ∧
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ (.umgruendung .nein) = some .nein ∧
    nacherhebung kalender2026 ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ (.betriebsfremd .offen) = some .offen ∧
    nacherhebung kalender2026 ⟨2015, 12, 31⟩ ⟨2016, 6, 1⟩ .aufgabe = none ∧
    nacherhebung kalender2026 ⟨2016, 1, 1⟩ ⟨2016, 6, 1⟩ .aufgabe = some .ja := by
  decide

/-- Nicht-Leerheit: Vor 2016 nicht gerechnet; bei Tod ab 2016 doch; bei Land- und Forstwirtschaft 365 000 Euro, ohne Personenkreis oder bei höherer
    Gegenleistung nichts. -/
theorem grestg_betrieb_beispiele :
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 1000,
        ⟨0, 100000000, .geradeLinie, 0⟩, some ⟨2015, 12, 31⟩, none⟩ = .nichtGerechnet ∧
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .vonTodesWegen, .betriebsanteil 1000,
        ⟨0, 100000000, .geradeLinie, 0⟩, some ⟨2015, 12, 31⟩, some ⟨2016, 1, 1⟩⟩ = .befreit 90000000 ∧
    landForstBefreiung ⟨true, .geradeLinie, true, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 60 .nein false,
        .betriebsanteil 1000, some ⟨2026, 3, 1⟩, none⟩ = .befreit 36500000 ∧
    landForstBefreiung ⟨true, .sonstige, true, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 60 .nein false,
        .betriebsanteil 1000, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    landForstBefreiung ⟨true, .geradeLinie, false, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 60 .nein false,
        .betriebsanteil 1000, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    anzeigeFristEnde kalender2026 ⟨2026, 3, 1⟩ = tagNr 2026 4 1 := by
  decide

/-- Grenzen beim Mitunternehmeranteil (beide Lesarten am Viertel) und beim Teilbetrieb (Wertverhältnis 40 Prozent: 360 000 Euro). -/
theorem grestg_betrieb_anteilsgrenzen :
    gegenstandGenuegt (.mitunternehmeranteil 250 250) = .ja ∧ gegenstandGenuegt (.mitunternehmeranteil 249 249) = .nein ∧
    gegenstandGenuegt (.mitunternehmeranteil 249 250) = .offen ∧ gegenstandGenuegt (.mitunternehmeranteil 250 249) = .offen ∧
    freibetragsteil freibetragBetrieb (.teilbetrieb 400) = 36000000 := by
  decide

/-- Befund: Befreit wird höchstens der unentgeltliche Teil; fehlt das Alter oder das Viertel, gibt es nichts (auch bei Land- und Forstwirtschaft);
    vor 2016 ist nicht gerechnet. -/
theorem grestg_betrieb_voraussetzungen :
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 1000,
        ⟨25000000, 50000000, .sonstige, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = .befreit 25000000 ∧
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 40 .nein false, .betriebsanteil 1000,
        ⟨0, 50000000, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    betriebsbefreiung ⟨true, .betriebsvermoegen .selbstaendigOderGewerbe, .unterLebenden 60 .nein false, .betriebsanteil 200,
        ⟨0, 50000000, .geradeLinie, 0⟩, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    landForstBefreiung ⟨true, .geradeLinie, true, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 40 .nein false,
        .betriebsanteil 1000, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    landForstBefreiung ⟨true, .geradeLinie, true, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 60 .nein false,
        .betriebsanteil 200, some ⟨2026, 3, 1⟩, none⟩ = .keine ∧
    landForstBefreiung ⟨true, .geradeLinie, true, 50000000, .betriebsvermoegen .landUndForst, .unterLebenden 60 .nein false,
        .betriebsanteil 1000, some ⟨2015, 12, 31⟩, none⟩ = .nichtGerechnet := by
  decide

/-- Befund: Beim Teilentgelt trifft der Stufentarif den unentgeltlichen Teil nach Abzug des Freibetrags, 3,5 Prozent die Gegenleistung. Ohne
    Befreiung gilt der Tarif; mit offener Voraussetzung oder vor 2016 gibt es kein Ergebnis. -/
theorem grestg_betrieb_steuer_auf_rest :
    steuerBetrieb (uebergabe 100000000 40000000 .sonstige 60 (.betriebsanteil 1000)) = some 1430000 ∧
    steuerBetrieb (uebergabe 100000000 40000000 .sonstige 40 (.betriebsanteil 1000)) = some 2525000 ∧
    steuerBetrieb (uebergabe 100000000 80000000 .sonstige 60 (.betriebsanteil 1000)) = some 3500000 ∧
    steuerBetrieb { uebergabe 100000000 0 .geradeLinie 40 (.betriebsanteil 1000) with zuwendung := .unterLebenden 40 .ja false } = none ∧
    steuerBetrieb { uebergabe 100000000 0 .geradeLinie 60 (.betriebsanteil 1000) with verwirklicht := some ⟨2015, 12, 31⟩ } = none := by
  decide

/-- Befund (§ 7 Abs 1 Z 2 lit b): 1 500 000 Euro Grundstückswert, 900 000 Euro Freibetrag: 7 500 statt 11 250 Euro. In der Gegenlesart, die
    nur den steuerpflichtigen Rest nimmt, 3 000 Euro. Beim Teilentgelt von 600 000 Euro durch eine fremde Person bleibt der Stufentarif
    auf 360 000 Euro unter dem Deckel; 3,5 Prozent der Gegenleistung kommen dazu. -/
theorem grestg_betrieb_deckel_lesarten :
    let u := uebergabe 150000000 0 .geradeLinie 60 (.betriebsanteil 1000)
    steuerBetrieb u = some 750000 ∧ steuerBetrieb u .ganzerWert = some 750000 ∧ steuerBetrieb u .steuerpflichtigerRest = some 300000 ∧
    steuerBetrieb (uebergabe 150000000 60000000 .sonstige 60 (.betriebsanteil 1000)) = some 2445000 ∧
    steuerBetrieb (uebergabe 300000000 120000000 .sonstige 60 (.betriebsanteil 1000)) = some 5100000 ∧
    steuerBetrieb (uebergabe 300000000 120000000 .sonstige 60 (.betriebsanteil 1000)) .ganzerWert = some 5700000 := by
  decide

/-- Befund: Der Deckel begrenzt nur den Stufentarif auf den unentgeltlichen Teil; die Freigrenze von 1 100 Euro gilt an der ungekürzten
    Bemessung. -/
theorem grestg_betrieb_deckel_grenzen :
    steuerRest ⟨60000000, 150000000, .sonstige, 0⟩ 0 .unentgeltlicherWert = 2550000 ∧
    steuerRest ⟨60000000, 150000000, .sonstige, 0⟩ 0 .ganzerWert = 2850000 ∧
    steuerRest ⟨0, 110000, .geradeLinie, 0⟩ 0 .unentgeltlicherWert = 0 ∧
    steuerRest ⟨0, 110001, .geradeLinie, 0⟩ 0 .unentgeltlicherWert = 550 ∧
    steuerRest ⟨40000, 110000, .sonstige, 0⟩ 0 .unentgeltlicherWert = 0 ∧
    steuerRest ⟨40000, 110001, .sonstige, 0⟩ 0 .unentgeltlicherWert = 1750 ∧
    steuerRest ⟨0, 110093, .geradeLinie, 0⟩ 110000 .unentgeltlicherWert = 0 := by
  decide

/-- Grenztag der fünf Jahre an einem Werktag: Der 3. März 2031 ist ein Montag, am Dienstag ist die Frist vorbei. -/
theorem grestg_fuenf_jahre_werktag :
    innerhalbFuenfJahren kalender2026 ⟨2026, 3, 3⟩ ⟨2031, 3, 3⟩ = .ja ∧
    innerhalbFuenfJahren kalender2026 ⟨2026, 3, 3⟩ ⟨2031, 3, 4⟩ = .nein := by
  decide

end AustrianLawLean.GrEStG.Betriebsfreibetrag
