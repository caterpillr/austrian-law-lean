import AustrianLawLean.ASVG.NeutraleZeiten234
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Erfüllung der Wartezeit und Bemessungsgrundlagen (§§ 236 bis 240 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 236 (`NOR40228013`), § 238
(`NOR40121029`), § 239 (`NOR40043190`), § 240 (`NOR40021975`).

Übergangsrecht: § 607 Abs 4 und 6 ASVG (RIS, abgerufen am 29. Dezember 2026; nicht im Stand erfasst).

**Für wen?** § 236 regelt die Wartezeit der Alterspension für vor 1955 Geborene; ab Geburt 1. Jänner 1955 gilt § 4 APG (siehe
`APG.Pension`), mit der Günstigkeitsregel des § 16 Abs 3 APG, die hier nicht gerechnet ist. Für Invalidität, Berufsunfähigkeit und
Tod gilt § 236 für alle Jahrgänge. Das Modell antwortet für die Alterspension ab Jahrgang 1955 `offen`.

Die §§ 238 bis 240 (Bemessung) treffen praktisch nur vor 1955 Geborene: Für ab 1955 Geborene regelt das APG auch das Ausmaß der
Invaliditäts-, Berufsunfähigkeits- und Hinterbliebenenpensionen (§ 1 Abs 1 Z 3 und 4, Abs 3 APG). Für sie gibt das Modell hier
keinen Betrag.

Zitate:
* **§ 236 Abs 1 Z 1 lit b ASVG:** „wenn der Stichtag nach Vollendung des 50. Lebensjahres liegt, erhöht sich die Wartezeit nach
  lit. a je nach dem Lebensalter des (der) Versicherten für jeden weiteren Lebensmonat um jeweils einen Monat bis zum
  Höchstausmaß von 180 Monaten;“
* **§ 236 Abs 2 Z 1 ASVG:** „im Falle des Abs. 1 Z 1 innerhalb der letzten 120 Kalendermonate vor dem Stichtag liegen; dieser
  Zeitraum verlängert sich, wenn der Stichtag nach Vollendung des 50. Lebensjahres liegt, je nach dem Lebensalter des (der)
  Versicherten für jeden weiteren Lebensmonat um jeweils zwei Kalendermonate bis zum Höchstausmaß von 360 Kalendermonaten;“
* **§ 236 Abs 3 ASVG:** „Fallen in die Zeiträume gemäß Abs. 2 neutrale Monate (§ 234), so verlängern sich die Zeiträume um diese
  Monate.“
* **§ 236 Abs 4 Z 3 ASVG:** „für eine Leistung aus einem Versicherungsfall der geminderten Arbeitsfähigkeit sowie aus dem
  Versicherungsfall des Todes, wenn der Versicherungsfall vor der Vollendung des 27. Lebensjahres des (der) Versicherten
  eingetreten ist und bis zu diesem Zeitpunkt mindestens sechs Versicherungsmonate, die nicht auf einer Selbstversicherung gemäß
  § 16a beruhen, erworben sind.“
* **§ 238 Abs 1 Satz 1 ASVG:** „Bemessungsgrundlage für die Leistungen aus der Pensionsversicherung ist die Summe der 480 höchsten
  monatlichen Gesamtbeitragsgrundlagen (§ 242) aus dem Zeitraum vom erstmaligen Eintritt in die Versicherung bis zum Ende des
  letzten vor dem Stichtag liegenden Kalenderjahres, geteilt durch 560.“
* **§ 238 Abs 2 ASVG:** „Die Zahl der Gesamtbeitragsgrundlagen nach Abs. 1 vermindert sich, so weit dadurch die
  Bemessungsgrundlage 180 Beitragsmonate nicht unterschreitet,“ „um Zeiten der Erziehung von Kindern im Sinne des § 227a Abs. 2,
  wobei höchstens 36 Monate je Kind zu berücksichtigen“
* **§ 239 Abs 1 ASVG:** „Bemessungsgrundlage für Zeiten der Kindererziehung ist der um 50% erhöhte Richtsatz nach § 293 Abs. 1
  lit. a sublit. bb.“
* **§ 240 Satz 2 ASVG:** „Die Gesamtbemessungsgrundlage ist die Summe der Bemessungsgrundlagen (§§ 238 Abs. 1, 239, 241) aller
  für das Ausmaß der Pension nach diesem Bundesgesetz, dem Gewerblichen Sozialversicherungsgesetz, dem
  Bauern-Sozialversicherungsgesetz und dem Freiberuflichen-Sozialversicherungsgesetz zu berücksichtigenden Versicherungsmonate
  geteilt durch die Summe der Versicherungsmonate.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §236‘: 29, ‚§238‘: 6, ‚§239‘: 1, ‚§240‘: 3 Treffer). VwGH und VfGH nicht
abgefragt.
* **OGH RS0109685** (`ECLI:AT:OGH0002:1998:RS0109685`): »Nach dem Gesetzeswortlaut § 236 Abs 1 Z 1 lit b ASVG wirkt nur jeder
  volle Lebensmonat nach Vollendung des fünfzigsten Lebensjahres wartezeiterhöhend.«
* **OGH RS0119722** (`ECLI:AT:OGH0002:2005:RS0119722`): »Es tritt keine nochmalige Verlängerung des Rahmenzeitraumes nach §236
  Abs2 Z 1 ASVG ein, wenn auch in die Verlängerung des Rahmenzeitraumes neutrale Zeiten fallen.«
* **OGH RS0109686** (`ECLI:AT:OGH0002:1998:RS0109686`): Nur Pensionsbezugszeiten im Rahmenzeitraum verlängern ihn.
* **OGH RS0123196** (`ECLI:AT:OGH0002:2008:RS0123196`): »Nach § 236 Abs 4a ASVG sind Kinderbetreuungszeiten erst ab 1. 1. 2002
  als Beitragsmonate zu berücksichtigen.«
* **OGH RS0134147** (`ECLI:AT:OGH0002:2022:RS0134147`): Zivildienst- und Präsenzdienst-Ersatzzeiten sind keine Beitragszeiten aus
  Erwerbstätigkeit (zu § 236 Abs 4b in der früheren Fassung).
* **OGH RS0116793** (`ECLI:AT:OGH0002:2002:RS0116793`): Erziehungsmonate zählen für die Wartezeit nur im Rahmenzeitraum und nur,
  wenn sonst keine Monate vorhanden sind.
* **OGH RS0111598** (`ECLI:AT:OGH0002:1999:RS0111598`): Die vorhandenen Beitragsmonate des § 238 Abs 1 Satz 2 müssen im
  Bemessungszeitraum liegen.
* **OGH RS0111599** (`ECLI:AT:OGH0002:1999:RS0111599`): § 241 gilt, wenn im Bemessungszeitraum keine anrechenbaren
  Beitragsmonate vorhanden sind.

## Befunde

* **§§ 238 bis 240** rechnet das Modell nur für vor 1955 Geborene (`asvg_bemessung_jahrgang`); die folgenden Zahlen sind für
  Stichtage ab 2027 darum praktisch nur noch für diese Jahrgänge von Bedeutung.
* **Verweis ins Leere:** § 236 Abs 4a Schlussteil ordnet Ersatzmonate für Präsenz- und Zivildienst ‚für die Erfüllung der
  Wartezeit nach Abs. 4 Z 2‘ an; Abs 4 Z 2 ist aufgehoben (BGBl. I Nr. 71/2003). Die Regel läuft ins Leere.
* Die Zahl 480 und der Teiler 560 gelten erst ab Stichtagen 2028; davor steigt die Zahl jährlich um zwölf (§ 607 Abs 4), etwa
  468 und Teiler 546 im Jahr 2027 (`asvg_bemessung_monate_uebergang`). Ebenso der Zuschlag zum Richtsatz für die Kindererziehung,
  48 % im Jahr 2027 statt 50 % (§ 607 Abs 6).

## Annahmen

* § 236 für Stichtage ab 1. Jänner 2022, § 238 ab 1. August 2009; davor `offen` bzw. `none`.
* Alter: vollendete Lebensmonate am Stichtag (Eingabe). Das 27. Lebensjahr ist mit dem Anfang des 27. Geburtstags vollendet.
* § 236 Abs 5: Die Zahl der bergmännischen Monate innerhalb der erforderlichen Monate ist Eingabe. Ob Abs 5 auch gilt, wenn die
  Wartezeit nur über Abs 4 erfüllt ist, sagt der Text nicht; dann ist die Antwort `offen`, wenn die Monate fehlen. Entfällt die
  Wartezeit (§ 235 Abs 3), gibt es keine erforderlichen Monate.
* § 238 Abs 3 Z 1: ‚nur in diesem Zeitraum vorhanden‘ heißt, dass alle Beitragsmonate vor der jeweiligen Grenze liegen (Lesart).
  Z 2 ‚wenn es günstiger ist‘: Es zählt die Auswahl dieser Monate mit der höchsten Bemessungsgrundlage. Ob die Z 2 auf einen Monat
  zutrifft, liefert die Aufruferin; trifft auch Z 3, 4 oder 5 zu, gibt sie diese an.
* § 238 Abs 2: Sind weniger Beitragsmonate vorhanden als die Zahl des Jahres, zählt der Teiler die vorhandenen; ein Abzug
  unter 180 findet nicht statt.
* § 607 Abs 4 und 6: ‚im Jahr‘ und ‚Kalenderjahr‘ sind das Jahr des Stichtags (Lesart).
* Die Gesamtbeitragsgrundlagen (§ 242) der einzelnen Monate und das Merkmal nach § 238 Abs 3 liefert die Aufruferin.

## Nicht modelliert

@nicht-modelliert p236/abs1/z2/s1: Anmerkung über die aufgehobene lit b
@nicht-modelliert p236/abs4a/s1: Ersatzmonate für Präsenz- und Zivildienst für den aufgehobenen Abs 4 Z 2
@nicht-modelliert p236/abs4a/satz1: Anmerkung über den aufgehobenen Abs 4b
@nicht-modelliert p236/abs5/satz3: Begriff der Angestellten in der Knappschaft
@nicht-modelliert p236/abs6/satz1: Verweis auf die Arbeiten der Anlage 9
@nicht-modelliert p238/abs1/satz3: Verweis auf § 122 Abs 1 GSVG
@nicht-modelliert p238/abs4/satz1: Anwendungsregel für alle Versicherungsmonate
@nicht-modelliert p238/abs4/satz2: Anmerkung über den aufgehobenen Abs 5
@nicht-modelliert p239/abs3/satz2: Anmerkung über den aufgehobenen Abs 4
@nicht-modelliert p240/t1/satz1: Verweis auf die Steigerungsbeträge (§§ 261, 284)
@nicht-modelliert p240/t1/satz3: Verweis auf die gleichzuhaltenden Monate nach § 261 Abs 3

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236 bis 240 ASVG (Wartezeit, Bemessungsgrundlagen), OGH RS0109685, RS0119722 | `asvg_wartezeit_monate_50`, `asvg_wartezeit_vor_27`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.WartezeitPension236

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit abStichtag)
open AustrianLawLean.ASVG.NeutraleZeiten234 (Leistung)

/-- Ab diesem Stichtag gilt die gelesene Fassung des § 236. -/
def fassung236Ab : Datum := ⟨2022, 1, 1⟩
/-- Ab diesem Stichtag gilt die gelesene Fassung des § 238. -/
def fassung238Ab : Datum := ⟨2009, 8, 1⟩

/-! ## § 236 Abs 1 bis 3: Mindestzahl und Rahmenzeitraum -/

/-- § 236 Abs 1: Mindestzahl an Versicherungsmonaten. `lebensmonate`: vollendete Lebensmonate am Stichtag (600 = 50 Jahre).

    @key p236/abs1/satz1
    @key p236/abs1/z1/lita
    @key p236/abs1/z1/litb
    @key p236/abs1/z2/lita
    @key p236/abs1/z2/litc -/
def mindestmonate : Leistung → Nat → Nat
  | .alterspension, _ => 180
  | .knappschaftssold, _ => 240
  | _, lebensmonate => min 180 (60 + (lebensmonate - 600))

/-- § 236 Abs 2 und 3: Länge des Rahmenzeitraums vor dem Stichtag, mit den neutralen Monaten, die in ihn fallen (nicht in die
Verlängerung, RS0119722).

    @key p236/abs2/satz1
    @key p236/abs2/z1
    @key p236/abs2/z2
    @key p236/abs3 -/
def rahmenmonate (l : Leistung) (lebensmonate neutraleImRahmen : Nat) : Nat :=
  (if l = .alterspension ∨ l = .knappschaftssold then 360 else min 360 (120 + 2 * (lebensmonate - 600))) + neutraleImRahmen

/-! ## § 236 Abs 4 und 4a -/

/-- § 236 Abs 4a: Erziehungs-Ersatzmonate eines Kindes, die wie Beitragsmonate zählen: höchstens 24 ab der Geburt, nur mit
Anspruch auf Kinderbetreuungsgeld (auch wenn er nur nach § 6 Abs 1 Z 1 KBGG ruht), ohne Monate, die schon Beitragsmonate sind.

    @key p236/abs4a/satz1
    @key p236/abs4a/z1
    @key p236/abs4a/z2 -/
def erziehungsBeitragsmonate (ersatzmonate davonMitBeitragsmonatGedeckt : Nat) (kbgAnspruchOderRuhen6 : Bool) : Nat :=
  if kbgAnspruchOderRuhen6 then min 24 ersatzmonate - davonMitBeitragsmonatGedeckt else 0

/-- Vollendung des 27. Lebensjahres vor dem Versicherungsfall? -/
def vorVollendung27 (geburt versicherungsfall : Datum) : Bool :=
  !Datum.vollendetAmAnfang geburt versicherungsfall 27

/-- Die Angaben für die Wartezeit. -/
structure WartezeitFall where
  leistung : Leistung
  geburt : Datum
  stichtag : Datum
  versicherungsfall : Datum
  /-- § 235 Abs 3 lit a: wesentliche Folge eines Arbeitsunfalls oder einer Berufskrankheit. -/
  folgeUnfallOderBK : Wertung
  /-- dabei pflichtversichert oder nach § 19a selbstversichert. -/
  versichertBeimUnfall : Wertung
  /-- § 235 Abs 3 lit c: Folge einer anerkannten Dienstbeschädigung im Präsenz- oder Ausbildungsdienst. -/
  dienstbeschaedigung : Wertung
  /-- Angestellte im Sinn des § 236 Abs 5 Satz 3. -/
  angestellt : Bool
  /-- Monate wesentlich bergmännischer Arbeit innerhalb der erforderlichen Versicherungsmonate (§ 236 Abs 5). -/
  bergmaennischeMonate : Nat
  /-- vollendete Lebensmonate am Stichtag. -/
  lebensmonate : Nat
  /-- zu berücksichtigende Versicherungsmonate im Rahmenzeitraum (§ 235 Abs 2). -/
  monateImRahmen : Nat
  /-- Beitragsmonate bis zum Stichtag, § 16a nur bis zwölf, mit den Erziehungsmonaten nach Abs 4a. -/
  beitragsmonate : Nat
  /-- Beitragsmonate und nach 1955 zurückgelegte sonstige Versicherungsmonate bis zum Stichtag. -/
  versicherungsmonateNach1955 : Nat
  /-- Versicherungsmonate bis zum Versicherungsfall ohne Selbstversicherung nach § 16a. -/
  monateBisVersicherungsfallOhne16a : Nat

/-- § 236 Abs 4 Z 1 und 3: die Wege ohne Rahmenzeitraum (nicht für den Knappschaftssold).

    @key p236/abs4/satz1
    @key p236/abs4/z1
    @key p236/abs4/z3 -/
def ohneRahmenErfuellt (f : WartezeitFall) : Bool :=
  let z1 := f.leistung != .knappschaftssold && (decide (180 ≤ f.beitragsmonate) || decide (300 ≤ f.versicherungsmonateNach1955))
  let z3 := (f.leistung == .geminderteArbeitsfaehigkeit || f.leistung == .hinterbliebene || f.leistung == .knappschaftspension) &&
    vorVollendung27 f.geburt f.versicherungsfall && decide (6 ≤ f.monateBisVersicherungsfallOhne16a)
  z1 || z3

/-! ## § 236 Abs 5 und 6: Knappschaft -/

/-- § 236 Abs 5: Reichen die Monate wesentlich bergmännischer Arbeit? Beim Knappschaftssold 120, bei Angestellten für die
Knappschaftspension 30, sonst keine Anforderung.

    @key p236/abs5/satz1
    @key p236/abs5/satz2 -/
def bergmaennischGenug (l : Leistung) (angestellt : Bool) (monate : Nat) : Bool :=
  if l = .knappschaftssold then decide (120 ≤ monate)
  else if l = .knappschaftspension ∧ angestellt then decide (30 ≤ monate)
  else true

/-- § 236 Abs 6 lit a und b: Greift die Fiktion, dass die bergmännische Arbeit trotz anderer Tätigkeit nicht unterbrochen ist?
Für nicht Dienstunfähige: höchstens drei Monate im Kalenderjahr aus betrieblichen Gründen, oder Freistellung als Betriebsrat.
Der Satz ist nur hinreichend: Greift die Fiktion nicht, ist damit nicht gesagt, dass die Arbeit unterbrochen ist (`offen`).

    @key p236/abs6/satz2
    @key p236/abs6/lita
    @key p236/abs6/litb -/
def nichtUnterbrochen (dienstunfaehig : Bool) (sonstigeMonateImJahr : Nat) (betrieblich betriebsratFreigestellt : Bool) : Wertung :=
  if !dienstunfaehig && ((betrieblich && decide (sonstigeMonateImJahr ≤ 3)) || betriebsratFreigestellt) then ja else offen

/-! ## § 236 mit § 235 Abs 3: die Antwort zur Wartezeit -/

/-- Ist die Wartezeit erfüllt oder entfällt sie? Entfall nach § 235 Abs 3 geht vor. Sonst § 236 Abs 1 bis 4 und für die
Knappschaft Abs 5: Fehlen dort die bergmännischen Monate, `nein`, beim Weg über Abs 4 `offen`. Für die Alterspension ab Jahrgang
1955 `offen` (APG), ebenso für die Abfindung, die keine Wartezeit braucht (§ 235 Abs 1), und vor der Fassung.

    @key p236/abs1/z1/satz1
    @key p236/abs1/z2/satz1 -/
def wartezeitErfuellt (f : WartezeitFall) : Wertung :=
  oder (NeutraleZeiten234.wartezeitEntfaellt f.stichtag f.leistung f.folgeUnfallOderBK f.versichertBeimUnfall f.dienstbeschaedigung)
    (seit fassung236Ab f.stichtag
      (if f.leistung = .abfindung269Z1 then offen
       else if f.leistung = .alterspension ∧ 1955 ≤ f.geburt.jahr then offen
       else if !(decide (mindestmonate f.leistung f.lebensmonate ≤ f.monateImRahmen) || ohneRahmenErfuellt f) then nein
       else if bergmaennischGenug f.leistung f.angestellt f.bergmaennischeMonate then ja
       else if ohneRahmenErfuellt f then offen
       else nein))

/-! ## §§ 238 bis 240: Bemessungsgrundlagen -/

/-- § 607 Abs 4: Höchstzahl der Gesamtbeitragsgrundlagen nach dem Jahr des Stichtags: 2004 192, jährlich 12 mehr, ab 2028 480.
Vor 2004 `none`.

    @key 10008147/p607/abs4 -/
def hoechstzahlGrundlagen (stichtagsjahr : Nat) : Option Nat :=
  if stichtagsjahr < 2004 then none
  else some (min 480 (192 + 12 * (stichtagsjahr - 2004)))

/-- § 238 Abs 2: Zahl der Monate nach dem Abzug von Kindererziehung (höchstens 36 je Kind) und Hospizkarenz, nicht unter 180; liegt
die Zahl schon unter 180, bleibt sie.

    @key p238/abs2/satz1
    @key p238/abs2/z1
    @key p238/abs2/z2 -/
def zahlNachAbzug (zahl : Nat) (erziehungsMonateJeKind : List Nat) (hospizMonate : Nat) : Nat :=
  let abzug := (erziehungsMonateJeKind.map (min 36)).foldl (· + ·) 0 + hospizMonate
  max (min zahl 180) (zahl - abzug)

/-- Fügt eine Grundlage in die absteigend geordnete Liste ein. -/
def einordnen (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: einordnen x ys

/-- Nach welchem Gesetz ein Beitragsmonat erworben ist (§ 238 Abs 3 Z 1). -/
inductive Gesetz238 where
  | asvg
  | gsvg
  | bsvg

/-- § 238 Abs 3 Z 1 lit a bis c: Beitragsmonate vor diesem Tag sind alte Monate.

    @key p238/abs3/z1/lita
    @key p238/abs3/z1/litb
    @key p238/abs3/z1/litc -/
def z1Grenze : Gesetz238 → Datum
  | .asvg => ⟨1956, 1, 1⟩
  | .gsvg => ⟨1958, 1, 1⟩
  | .bsvg => ⟨1972, 1, 1⟩

/-- § 238 Abs 3 Z 2 bis 5: warum ein Monat außer Betracht bleiben kann. -/
inductive Ziffer238 where
  /-- freiwillige Versicherung neben Krankengeld, Arbeitslosengeld, Notstandshilfe oder Karenzgeld, oder Pflichtversicherung mit
  Rehabilitation; nur wenn günstiger. -/
  | z2
  /-- Beihilfe zur Deckung des Lebensunterhaltes. -/
  | z3
  /-- Zeiten nach § 226 Abs 2 lit c zweiter Halbsatz. -/
  | z4
  /-- Lehrlingsentschädigung nach § 17 BAG. -/
  | z5
  deriving DecidableEq

/-- Ein Beitragsmonat mit seiner Gesamtbeitragsgrundlage (§ 242). `ziffer`: `none`, keine der Z 2 bis 5 trifft zu. -/
structure Beitragsmonat238 where
  grundlage : Nat
  gesetz : Gesetz238
  monat : Datum
  ziffer : Option Ziffer238

/-- Liegt der Monat vor der Grenze der Z 1? -/
def Beitragsmonat238.alt (m : Beitragsmonat238) : Bool := m.monat.lt (z1Grenze m.gesetz)

/-- Die höchsten `zahl` Grundlagen, geteilt durch die um ein Sechstel erhöhte Zahl, auf Cent aufgerundet. -/
def mittelDerHoechsten (hoechstzahl : Nat) (grundlagen erziehungsMonateJeKind : List Nat) (hospizMonate : Nat) : Option Nat :=
  let k := zahlNachAbzug (min grundlagen.length hoechstzahl) erziehungsMonateJeKind hospizMonate
  if k = 0 then none
  else
    let summe := ((grundlagen.foldr einordnen []).take k).foldl (· + ·) 0
    some ((summe * 6 + 7 * k - 1) / (7 * k))

/-- § 238 Abs 1 bis 3: Bemessungsgrundlage in Cent. Alte Monate (Z 1) bleiben außer Betracht, außer alle sind alt; Monate der
Z 3 bis 5 immer; Monate der Z 2 nur, soweit das günstiger ist. Für ab 1955 Geborene (APG), vor der Fassung und ohne Monate
`none` (§ 241).

    @key p238/abs1/satz1
    @key p238/abs1/satz2
    @key p238/abs3/satz1
    @key p238/abs3/z2
    @key p238/abs3/z3
    @key p238/abs3/z4
    @key p238/abs3/z5 -/
def bemessungsgrundlage (stichtag geburt : Datum) (monate : List Beitragsmonat238) (erziehungsMonateJeKind : List Nat)
    (hospizMonate : Nat) : Option Nat :=
  if stichtag.lt fassung238Ab || decide (1955 ≤ geburt.jahr) then none
  else (hoechstzahlGrundlagen stichtag.jahr).bind fun h =>
    let alleAlt := monate.all (·.alt)
    let bleiben := monate.filter fun m => alleAlt || !m.alt
    let fest := (bleiben.filter fun m => decide (m.ziffer = none)).map (·.grundlage)
    let wahl := ((bleiben.filter fun m => decide (m.ziffer = some .z2)).map (·.grundlage)).foldr einordnen []
    ((List.range (wahl.length + 1)).filterMap fun j =>
      mittelDerHoechsten h (fest ++ wahl.take j) erziehungsMonateJeKind hospizMonate).max?

/-- § 239 Abs 1 mit § 607 Abs 6: Richtsatz (Parameter, § 293 Abs 1 lit a sublit bb) um 50 % erhöht, vor 2028 um zwei Prozentpunkte
je Kalenderjahr weniger. Vor 2004 und für ab 1955 Geborene (APG) `none`.

    @key p239/abs1
    @key 10008147/p607/abs6 -/
def bemessungKindererziehung (stichtagsjahr geburtsjahr richtsatzCent : Nat) : Option Rat :=
  if stichtagsjahr < 2004 ∨ 1955 ≤ geburtsjahr then none
  else
    let prozent := 50 - 2 * (2028 - stichtagsjahr)
    some ((richtsatzCent : Rat) * (100 + prozent : Nat) / 100)

/-- § 239 Abs 2 und 3: Womit sich die Erziehungszeit deckt. -/
inductive Deckung239 where
  /-- keine anderen Monate. -/
  | keine
  /-- Selbstversicherung § 18a (bis zum 4. Geburtstag) oder Ersatzzeit Wochengeld (§§ 227 Abs 1 Z 3, 228 Abs 1 Z 5). -/
  | pflege18aOderWochengeld
  | leistungsunwirksam
  | andere

/-- § 239 Abs 2 und 3: die Bemessungsgrundlage eines solchen Monats aus jener nach §§ 238 oder 241 (`bg238`) und jener nach Abs 1
(`bg239`).

    @key p239/abs2/satz1
    @key p239/abs2/satz2
    @key p239/abs3/satz1 -/
def bemessungImMonat (d : Deckung239) (bg238 bg239 : Rat) : Rat :=
  match d with
  | .keine => bg239
  | .pflege18aOderWochengeld => bg238
  | .leistungsunwirksam => bg239
  | .andere => bg238 + bg239

/-- § 240 Satz 2 und 4: Gesamtbemessungsgrundlage in Cent aus Paaren (Bemessungsgrundlage, Versicherungsmonate), auf Cent
aufgerundet; ohne Monate und für ab 1955 Geborene (APG) `none`.

    @key p240/t1/satz2
    @key p240/t1/satz4 -/
def gesamtbemessung (geburtsjahr : Nat) (teile : List (Nat × Nat)) : Option Nat :=
  let monate := (teile.map (·.2)).foldl (· + ·) 0
  if monate = 0 ∨ 1955 ≤ geburtsjahr then none
  else some (((teile.map fun t => t.1 * t.2).foldl (· + ·) 0 + monate - 1) / monate)

/-! ## Sätze -/

/-- Berufsunfähigkeit: vor 50 sind es 60 Monate, je Lebensmonat danach einer mehr, höchstens 180 (ab 60 Jahren). -/
theorem asvg_wartezeit_monate_50 :
    mindestmonate .geminderteArbeitsfaehigkeit 599 = 60 ∧ mindestmonate .geminderteArbeitsfaehigkeit 600 = 60 ∧
    mindestmonate .geminderteArbeitsfaehigkeit 601 = 61 ∧ mindestmonate .hinterbliebene 719 = 179 ∧
    mindestmonate .hinterbliebene 720 = 180 ∧ mindestmonate .hinterbliebene 780 = 180 ∧
    mindestmonate .alterspension 800 = 180 ∧ mindestmonate .knappschaftssold 500 = 240 := by decide

/-- Rahmen 120 Monate, ab 50 je Lebensmonat zwei mehr bis 360, plus neutrale Monate; Alter 360. -/
theorem asvg_rahmenzeitraum :
    rahmenmonate .geminderteArbeitsfaehigkeit 600 0 = 120 ∧ rahmenmonate .geminderteArbeitsfaehigkeit 601 0 = 122 ∧
    rahmenmonate .hinterbliebene 720 0 = 360 ∧ rahmenmonate .hinterbliebene 780 0 = 360 ∧
    rahmenmonate .geminderteArbeitsfaehigkeit 500 7 = 127 ∧ rahmenmonate .alterspension 800 5 = 365 := by decide

/-- Ein Grundfall: Berufsunfähigkeit mit 40 Jahren, ohne Unfall; 60 Monate im Rahmen reichen, 59 nicht; 180 Beitragsmonate
reichen immer. -/
def beispielFall : WartezeitFall :=
  { leistung := .geminderteArbeitsfaehigkeit, geburt := ⟨1986, 1, 1⟩, stichtag := ⟨2027, 1, 1⟩, versicherungsfall := ⟨2026, 12, 1⟩,
    folgeUnfallOderBK := nein, versichertBeimUnfall := nein, dienstbeschaedigung := nein, angestellt := false,
    bergmaennischeMonate := 0, lebensmonate := 492, monateImRahmen := 60, beitragsmonate := 60,
    versicherungsmonateNach1955 := 60, monateBisVersicherungsfallOhne16a := 60 }

theorem asvg_wartezeit_grenze_60 :
    wartezeitErfuellt beispielFall = ja ∧ wartezeitErfuellt { beispielFall with monateImRahmen := 59 } = nein ∧
    wartezeitErfuellt { beispielFall with monateImRahmen := 0, beitragsmonate := 180 } = ja ∧
    wartezeitErfuellt { beispielFall with monateImRahmen := 0, beitragsmonate := 179 } = nein ∧
    wartezeitErfuellt { beispielFall with monateImRahmen := 0, versicherungsmonateNach1955 := 300 } = ja ∧
    wartezeitErfuellt { beispielFall with monateImRahmen := 0, versicherungsmonateNach1955 := 299 } = nein := by decide

/-- Nach einem Arbeitsunfall entfällt die Wartezeit auch ganz ohne Monate; bleibt das Versichertsein offen, ist die Antwort offen,
und für die Alterspension ändert der Unfall nichts. Ebenso die Dienstbeschädigung. -/
theorem asvg_wartezeit_entfall_wirkt :
    let u : WartezeitFall := { beispielFall with monateImRahmen := 0, folgeUnfallOderBK := ja, versichertBeimUnfall := ja }
    wartezeitErfuellt u = ja ∧ wartezeitErfuellt { u with leistung := .hinterbliebene } = ja ∧
    wartezeitErfuellt { u with versichertBeimUnfall := nein } = nein ∧
    wartezeitErfuellt { u with versichertBeimUnfall := offen } = offen ∧
    wartezeitErfuellt { u with leistung := .alterspension, geburt := ⟨1950, 1, 1⟩ } = nein ∧
    wartezeitErfuellt { beispielFall with monateImRahmen := 0, dienstbeschaedigung := ja } = ja := by decide

/-- Knappschaftssold nur mit 120 bergmännischen Monaten; Angestellte bei der Knappschaftspension mit 30, über Abs 4 offen. -/
theorem asvg_wartezeit_knappschaft :
    let sold : WartezeitFall := { beispielFall with
        leistung := .knappschaftssold, monateImRahmen := 240, bergmaennischeMonate := 120 }
    let angest : WartezeitFall := { beispielFall with
        leistung := .knappschaftspension, angestellt := true, bergmaennischeMonate := 29 }
    wartezeitErfuellt sold = ja ∧ wartezeitErfuellt { sold with bergmaennischeMonate := 0 } = nein ∧
    wartezeitErfuellt angest = nein ∧ wartezeitErfuellt { angest with bergmaennischeMonate := 30 } = ja ∧
    wartezeitErfuellt { angest with angestellt := false } = ja ∧
    wartezeitErfuellt { angest with beitragsmonate := 180 } = offen := by decide

/-- Vor dem 27. Geburtstag genügen sechs Monate, am Geburtstag nicht mehr. -/
theorem asvg_wartezeit_vor_27 :
    let jung : WartezeitFall := { beispielFall with
        geburt := ⟨2000, 3, 10⟩, versicherungsfall := ⟨2027, 3, 9⟩, lebensmonate := 324, monateImRahmen := 6
        beitragsmonate := 6, versicherungsmonateNach1955 := 6, monateBisVersicherungsfallOhne16a := 6 }
    wartezeitErfuellt jung = ja ∧ wartezeitErfuellt { jung with versicherungsfall := ⟨2027, 3, 10⟩ } = nein ∧
    wartezeitErfuellt { jung with monateBisVersicherungsfallOhne16a := 5 } = nein ∧
    wartezeitErfuellt { jung with leistung := .alterspension, geburt := ⟨1950, 3, 10⟩ } = nein := by decide

/-- Alterspension: ab Jahrgang 1955 sagt § 236 nichts Abschließendes; davor 180 Monate im Rahmen von 360. -/
theorem asvg_wartezeit_alter_jahrgang :
    let a : WartezeitFall := { beispielFall with leistung := .alterspension, geburt := ⟨1954, 12, 31⟩, monateImRahmen := 180 }
    wartezeitErfuellt a = ja ∧ wartezeitErfuellt { a with geburt := ⟨1955, 1, 1⟩ } = offen ∧
    wartezeitErfuellt { a with monateImRahmen := 179 } = nein ∧
    wartezeitErfuellt { a with stichtag := ⟨2021, 12, 31⟩ } = offen ∧
    wartezeitErfuellt { a with leistung := .abfindung269Z1 } = offen := by decide

theorem asvg_erziehung_als_beitrag :
    erziehungsBeitragsmonate 30 0 true = 24 ∧ erziehungsBeitragsmonate 20 0 true = 20 ∧
    erziehungsBeitragsmonate 30 5 true = 19 ∧ erziehungsBeitragsmonate 30 0 false = 0 := by decide

theorem asvg_knappschaft_bergmaennisch :
    bergmaennischGenug .knappschaftssold false 120 = true ∧ bergmaennischGenug .knappschaftssold false 119 = false ∧
    bergmaennischGenug .knappschaftspension true 30 = true ∧ bergmaennischGenug .knappschaftspension true 29 = false ∧
    bergmaennischGenug .knappschaftspension false 0 = true ∧ nichtUnterbrochen false 3 true false = ja ∧
    nichtUnterbrochen false 4 true false = offen ∧ nichtUnterbrochen false 12 false true = ja ∧
    nichtUnterbrochen true 1 true true = offen ∧ nichtUnterbrochen false 1 false false = offen := by decide

/-- 2027 sind es 468 Monate (Teiler 546), ab 2028 480. -/
theorem asvg_bemessung_monate_uebergang :
    hoechstzahlGrundlagen 2003 = none ∧ hoechstzahlGrundlagen 2004 = some 192 ∧ hoechstzahlGrundlagen 2026 = some 456 ∧
    hoechstzahlGrundlagen 2027 = some 468 ∧ hoechstzahlGrundlagen 2028 = some 480 ∧ hoechstzahlGrundlagen 2040 = some 480 := by
  decide

theorem asvg_abzug_nicht_unter_180 :
    zahlNachAbzug 468 [48, 20] 0 = 412 ∧ zahlNachAbzug 200 [36, 36] 0 = 180 ∧ zahlNachAbzug 150 [36] 5 = 150 ∧
    zahlNachAbzug 468 [] 12 = 456 := by decide

/-- Ein Monat ohne Merkmal des Abs 3 (ASVG, im Jahr 2000). -/
def gewoehnlich (grundlage : Nat) : Beitragsmonat238 := ⟨grundlage, .asvg, ⟨2000, 1, 1⟩, none⟩

/-- Zwölf gleiche Grundlagen von 3 500 Euro: geteilt durch 14 (ein Sechstel mehr) ergeben 3 000 Euro; aufgerundet auf Cent. -/
theorem asvg_bemessung_sechstel :
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 6, 1⟩ (List.replicate 12 (gewoehnlich 350000)) [] 0 = some 300000 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 6, 1⟩ ([100, 100, 100, 100, 100, 101].map gewoehnlich) [] 0 = some 86 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 6, 1⟩ [] [] 0 = none ∧
    bemessungsgrundlage ⟨2009, 7, 31⟩ ⟨1945, 1, 1⟩ [gewoehnlich 100] [] 0 = none := by decide +kernel

/-- § 238 Abs 3: Lehrlingsentschädigung, Beihilfe und Z 4 bleiben außer Betracht, Z 2 nur, wenn das günstiger ist. -/
theorem asvg_bemessung_ausser_betracht :
    let st : Datum := ⟨2027, 1, 1⟩
    let g : Datum := ⟨1954, 6, 1⟩
    let m (b : Nat) (z : Ziffer238) : Beitragsmonat238 := { gewoehnlich b with ziffer := some z }
    bemessungsgrundlage st g [gewoehnlich 700, m 70 .z5] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m 7000 .z3] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m 7000 .z4] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m 70 .z2] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m 7000 .z2] [] 0 = some 3300 ∧
    bemessungsgrundlage st g [m 700 .z2] [] 0 = some 600 ∧ bemessungsgrundlage st g [m 700 .z5] [] 0 = none := by
  decide +kernel

/-- § 238 Abs 3 Z 1: alte Monate zählen nur, wenn es keine anderen gibt; die Grenze hängt vom Gesetz ab. -/
theorem asvg_bemessung_alte_monate :
    let st : Datum := ⟨2027, 1, 1⟩
    let g : Datum := ⟨1940, 6, 1⟩
    let m (ges : Gesetz238) (d : Datum) : Beitragsmonat238 := ⟨7000, ges, d, none⟩
    bemessungsgrundlage st g [gewoehnlich 700, m .asvg ⟨1955, 12, 31⟩] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m .asvg ⟨1956, 1, 1⟩] [] 0 = some 3300 ∧
    bemessungsgrundlage st g [m .asvg ⟨1955, 12, 31⟩] [] 0 = some 6000 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m .gsvg ⟨1957, 12, 31⟩] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m .gsvg ⟨1958, 1, 1⟩] [] 0 = some 3300 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m .bsvg ⟨1971, 12, 31⟩] [] 0 = some 600 ∧
    bemessungsgrundlage st g [gewoehnlich 700, m .bsvg ⟨1972, 1, 1⟩] [] 0 = some 3300 := by decide +kernel

/-- Ab Jahrgang 1955 rechnet das Modell keine Bemessung nach dem ASVG (APG). -/
theorem asvg_bemessung_jahrgang :
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1954, 12, 31⟩ [gewoehnlich 7] [] 0 = some 6 ∧
    bemessungsgrundlage ⟨2027, 1, 1⟩ ⟨1955, 1, 1⟩ [gewoehnlich 7] [] 0 = none ∧
    bemessungKindererziehung 2027 1954 100000 = some 148000 ∧ bemessungKindererziehung 2027 1955 100000 = none ∧
    gesamtbemessung 1954 [(1000, 1)] = some 1000 ∧ gesamtbemessung 1955 [(1000, 1)] = none := by decide +kernel

theorem asvg_kindererziehung_richtsatz :
    bemessungKindererziehung 2027 1954 100000 = some 148000 ∧ bemessungKindererziehung 2028 1954 100000 = some 150000 ∧
    bemessungKindererziehung 2035 1954 100000 = some 150000 ∧ bemessungKindererziehung 2004 1940 100000 = some 102000 ∧
    bemessungKindererziehung 2003 1940 100000 = none := by decide +kernel

theorem asvg_bemessung_deckung :
    bemessungImMonat .keine 10 4 = 4 ∧ bemessungImMonat .pflege18aOderWochengeld 10 4 = 10 ∧
    bemessungImMonat .leistungsunwirksam 10 4 = 4 ∧ bemessungImMonat .andere 10 4 = 14 := by decide +kernel

theorem asvg_gesamtbemessung :
    gesamtbemessung 1950 [(1000, 1), (2000, 3)] = some 1750 ∧ gesamtbemessung 1950 [(100, 2), (101, 1)] = some 101 ∧
    gesamtbemessung 1950 [] = none ∧ gesamtbemessung 1950 [(100, 0)] = none := by decide

/-- Gelesene Fassungen: § 236 ab Stichtag 1. Jänner 2022, § 238 ab 1. August 2009. -/
theorem asvg_wartezeit_fassungen :
    wartezeitErfuellt { beispielFall with stichtag := ⟨2022, 1, 1⟩ } = ja ∧
    wartezeitErfuellt { beispielFall with stichtag := ⟨2021, 12, 31⟩ } = offen ∧
    bemessungsgrundlage ⟨2009, 8, 1⟩ ⟨1945, 1, 1⟩ [gewoehnlich 7] [] 0 = some 6 ∧
    bemessungsgrundlage ⟨2009, 7, 31⟩ ⟨1945, 1, 1⟩ [gewoehnlich 7] [] 0 = none := by
  decide +kernel

/-- Die Ausnahme vor dem 27. gilt für geminderte Arbeitsfähigkeit, Tod und Knappschaftspension, nicht für den Sold. -/
theorem asvg_vor_27_leistungen :
    let jung : WartezeitFall := { beispielFall with
        leistung := .hinterbliebene, geburt := ⟨2000, 3, 10⟩, versicherungsfall := ⟨2027, 3, 9⟩
        lebensmonate := 324, monateImRahmen := 6, beitragsmonate := 6, versicherungsmonateNach1955 := 6
        monateBisVersicherungsfallOhne16a := 6 }
    wartezeitErfuellt jung = ja ∧ wartezeitErfuellt { jung with leistung := .knappschaftspension } = ja ∧
    wartezeitErfuellt { jung with leistung := .knappschaftssold } = nein := by decide

/-- Die Grundlagen werden der Höhe nach geordnet; die Bemessungsgrundlage ist auf Cent aufgerundet. -/
theorem asvg_grundlagen_geordnet :
    [3, 1, 2].foldr einordnen [] = [3, 2, 1] ∧ mittelDerHoechsten 480 [6] [] 0 = some 6 := by
  decide +kernel

end AustrianLawLean.ASVG.WartezeitPension236
