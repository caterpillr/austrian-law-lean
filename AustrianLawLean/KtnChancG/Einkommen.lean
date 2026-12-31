import AustrianLawLean.KtnChancG.Leistungen

/-!
# K-ChG: eigenes Einkommen und Vermögen (§ 6 Abs 4, 4a, 8 und 8a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000218). § 6 (`LKT40019889`), diese Fassung seit 1. 1. 2025; § 18 (`LKT40005723`).
Für frühere Tage geben die Funktionen `none` (ältere Fassungen nicht verglichen).

## Geltungsbeginn

§ 6 in dieser Fassung seit 1. 1. 2025. Für laufende Dauerleistungen aus früherer Zeit gelten die Übergangsbestimmungen der
Anlage 1 (Neubemessung); sie sind nicht modelliert, die Funktionen rechnen nur mit dem Tag, für den gefragt wird.

## Eingaben

Der Netto-Ausgleichszulagen-Richtsatz für Alleinstehende pro Monat (`richtsatz`, in Cent) wird außerhalb dieses Gesetzes
festgesetzt und ist Eingabe. Freibeträge als Anteil rechnet `KtnChancG.anteil`: ergibt der Anteil keine ganzen Cent, ist das
Ergebnis `none`, denn das Gesetz regelt keine Rundung.

## Lesarten

* § 6 Abs 4 lit c (Wohnbeihilfen) erfasst den Teil über dem angemessenen Wohnbedarf; nur er zählt nicht.
* § 6 Abs 4 lit d Z 2: „ausgenommen gerichtlich festgesetzte Unterhaltsleistungen“ gehört zum Glied über die Eltern; das
  Glied „sowie von Kindern oder Großeltern“ zählt ohne diese Ausnahme.
* § 6 Abs 8 Satz 2 und lit a („insbesondere“): Die Beispiele sind nicht abschließend. Außerhalb von ihnen entscheidet die
  Wertung zur sozialen Notlage.

## Befunde

* **Der Kostenbeitrag nennt zwei Freibeträge ohne Wahlregel.** § 6 Abs 4 lit f Z 2 nennt für sonstige Erwerbstätigkeit „60vH des
  Netto-Ausgleichzulagen-Richtsatzes für Alleinstehende pro Monat oder 20vH der sonstigen Einkünfte“, ohne zu sagen, welcher der
  beiden gilt. `freibetragKostenbeitrag` gibt deshalb nur dann einen Betrag, wenn beide gleich sind oder das Gesetz sie nicht
  braucht; sonst bleiben beide Beträge sichtbar (`freibetragSonstige`).
* **Ersparnisse bis zum Zwanzigfachen des Richtsatzes bleiben frei** (§ 6 Abs 8 lit b, 2000 %). In stationären oder teilstationären
  Einrichtungen nach § 13 Abs 1 oder § 13a zählt das Vermögen gar nicht (Abs 8a).
* **Andere Vermögenswerte sind nur vorübergehend frei** (Abs 8 lit c): solange Leistungen nach § 8 nicht länger als sechs
  unmittelbar aufeinanderfolgende Monate bezogen werden; frühere Bezugszeiten ab zwei Monaten werden mitgezählt.

## Rechtsprechung

Abfrage nach dem Gesetzestitel (VwGH, LVwG, VfGH, Justiz) am 29. 12. 2026; zu den hier modellierten Bestimmungen keine
Entscheidung übernommen. Eine Abfrage je Paragraph fehlt.

## Nicht modelliert

* Der erste Fall der lit f Z 2: Beim Kostenbeitrag nach § 17 Abs 1 lit c zählen sämtliche Einkünfte aus Leistungen nach
  diesem Gesetz nicht.
* Der Kostenbeitrag nach § 17 (außer dem Freibetrag der lit f Z 2) und die Verordnung nach Abs 10. Nach Anlage 1 zählen Heizzuschüsse nach § 14 K-SHG 2021 nicht als
  Einkommen nach § 6.
* Leistungen Dritter und die Pflicht, Ansprüche zu verfolgen (Abs 1, 1a, 2), das Pflegegeld bei teilstationären Leistungen
  (Abs 5), der Einsatz der Arbeitskraft (Abs 7).
* Ob der Freibetrag der lit g und der des Abs 4a auf dasselbe Einkommen angewandt werden: Abs 4a gilt für Einkommen aus einer
  Erwerbstätigkeit, lit g für Einkünfte aus Leistungen nach diesem Gesetz; die Funktionen rechnen jeden für sich.
* @nicht-modelliert 20000218/p6/abs4/satz2: Verordnungsermächtigung zu Form und Zeitpunkt der Berücksichtigung
* @nicht-modelliert 20000218/p6/abs4/litf/z1: Kostenbeitrag nach § 17 Abs 1 lit b: ein Anteil ohne Zahl, abhängig von der
  durchschnittlichen Bezugsdauer; keine Rechenregel
* @nicht-modelliert 20000218/p6/abs1: Subsidiarität; Wertung des Bedarfs
* @nicht-modelliert 20000218/p6/abs1a: freiwillige Leistungen Dritter; Wertung
* @nicht-modelliert 20000218/p6/abs2: Ansprüche gegen Dritte verfolgen; Wertungen
* @nicht-modelliert 20000218/p6/abs3: Begriff der eigenen Mittel
* @nicht-modelliert 20000218/p6/abs5: Pflegegeld bei teilstationären Leistungen; Verordnung
* @nicht-modelliert 20000218/p6/abs6: entfallen
* @nicht-modelliert 20000218/p6/abs7: Einsatz der Arbeitskraft; Verweis auf § 10 K-SHG 2021
* @nicht-modelliert 20000218/p6/abs9: entfallen
* @nicht-modelliert 20000218/p6/abs10: Verordnungsermächtigung
-/

-- Modultabelle: § 6 Abs 4 lit f, g, Abs 4a, 8, 8a K-ChG: Freibeträge für Einkommen und Vermögen | `ersparnisse_unter_freibetrag`, `stationaer_vermoegen_frei`

namespace AustrianLawLean.KtnChancG.Einkommen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung des § 6. -/
def fassung6 : Datum := ⟨2025, 1, 1⟩

/-- Ergebnis nur für die Fassung ab 1. 1. 2025. -/
def abFassung {α : Type} (stichtag : Datum) (x : Option α) : Option α :=
  if Datum.lt stichtag fassung6 then none else x

/-- Freibetrag von 10 vH des Richtsatzes für Einkünfte, die im Rahmen von Leistungen nach diesem Gesetz erworben werden.
    @key 20000218/p6/abs4/litg -/
def freibetragLeistungseinkommen (stichtag : Datum) (richtsatz : Nat) : Option Nat :=
  abFassung stichtag (anteil richtsatz 10)

/-- Wie die Erwerbstätigkeit aufgenommen wird (§ 6 Abs 4a). -/
inductive Aufnahme where
  /-- Noch während des Bezuges von Leistungen nach § 8. -/
  | waehrendDesBezuges
  /-- Nach längerer Erwerbslosigkeit (Wertung: was länger ist, sagt das Gesetz nicht). -/
  | nachErwerbslosigkeit (laenger : Wertung)
  /-- Erstmalig. -/
  | erstmalig
  deriving Repr

/-- Die Tatsachen zu § 6 Abs 4a. `bezugMonate` zählt die vollen Monate des ununterbrochenen Bezugs von Hilfe zum
    Lebensunterhalt; `monat` ist der Monat der Erwerbstätigkeit ab ihrem Beginn (1 = der erste). -/
structure Erwerb where
  /-- Volle Monate des ununterbrochenen Bezugs vor der Aufnahme. -/
  bezugMonate : Nat
  /-- Mehr als sechs volle Monate sind es auch, wenn der sechste um Tage überschritten ist; sonst `nein`. -/
  ueberSechsDurchResttage : Bool
  aufnahme : Aufnahme
  /-- Der Freibetrag gibt es nur auf Antrag. -/
  antrag : Bool
  /-- Monat der Erwerbstätigkeit, ab 1. -/
  monat : Nat

/-- Mehr als sechs Monate ununterbrochener Bezug. -/
def ueberSechsMonate (e : Erwerb) : Bool :=
  decide (6 < e.bezugMonate) || (e.bezugMonate == 6 && e.ueberSechsDurchResttage)

/-- **§ 6 Abs 4a.** Freibetrag von 35 vH des Richtsatzes aus dem Erwerbseinkommen für die ersten zwölf Monate. `some 0`, wenn eine
    Voraussetzung fehlt (kein Antrag, Bezug nicht über sechs Monate, Monat außerhalb 1 bis 12), `none` bei offener Wertung oder
    nicht ganzen Cent und vor dem 1. 1. 2025. Die Voraussetzung „mehr als sechs Monate“ ist als Bedingung für alle drei Arten der
    Aufnahme gelesen (Lesart: der Nebensatz steht vor der Aufzählung).
    @key 20000218/p6/abs4a -/
def freibetragNeueErwerbstaetigkeit (stichtag : Datum) (richtsatz : Nat) (e : Erwerb) : Option Nat :=
  abFassung stichtag <|
    if !e.antrag || !ueberSechsMonate e || e.monat == 0 || decide (12 < e.monat) then some 0
    else match e.aufnahme with
      | .nachErwerbslosigkeit .offen => none
      | .nachErwerbslosigkeit .nein => some 0
      | _ => anteil richtsatz 35

/-- **§ 6 Abs 4 lit f Z 2, zweiter Fall:** die beiden Freibeträge für sonstige Erwerbstätigkeit, 60 vH des Richtsatzes „oder“
    20 vH der sonstigen Einkünfte. Beide Beträge werden ausgegeben, weil das Gesetz nicht sagt, welcher gilt. Gilt nur für die Bemessung des Kostenbeitrages nach § 17 Abs 1 lit c; dort zählen
    Einkünfte aus Leistungen nach diesem Gesetz gar nicht (nicht gerechnet). -/
def freibetragSonstige (stichtag : Datum) (richtsatz einkuenfte : Nat) : Option (Nat × Nat) :=
  abFassung stichtag <|
    match anteil richtsatz 60, anteil einkuenfte 20 with
    | some a, some b => some (a, b)
    | _, _ => none

/-- Der Freibetrag beim Kostenbeitrag, wenn er ohne Wahlregel feststeht: nur wenn beide Beträge gleich sind.
    @key 20000218/p6/abs4/litf/z2 -/
def freibetragKostenbeitrag (stichtag : Datum) (richtsatz einkuenfte : Nat) : Option Nat :=
  match freibetragSonstige stichtag richtsatz einkuenfte with
  | some (a, b) => if a = b then some a else none
  | none => none

/-- **Freibetrag für Ersparnisse** (Abs 8 lit b): 2000 vH des Richtsatzes, das sind 20 Monatsrichtsätze. -/
def freibetragErsparnisse (richtsatz : Nat) : Nat := 20 * richtsatz

/-- **§ 6 Abs 8 lit b und Abs 8a.** Der anrechenbare Teil von Ersparnissen in Cent. In stationären oder teilstationären
    Einrichtungen (§ 13 Abs 1, § 13a) ist das Vermögen nicht verwertbar (Abs 8a); bei Kostenzuschüssen bleibt es außer Ansatz
    (§ 18 Abs 1 Satz 2, `kostenzuschuss`).
    @key 20000218/p6/abs8/litb
    @key 20000218/p6/abs8a -/
def anrechenbareErsparnisse (stichtag : Datum) (richtsatz ersparnisse : Nat) (inEinrichtung kostenzuschuss : Bool) :
    Option Nat :=
  abFassung stichtag (some (if inEinrichtung || kostenzuschuss then 0 else ersparnisse - freibetragErsparnisse richtsatz))

/-- Eine frühere ununterbrochene Bezugszeit nach § 8. -/
structure Bezugszeit where
  monate : Nat
  beginn : Datum
  ende : Datum

/-- Zählt eine frühere Bezugszeit bei einem neuerlichen Bezug ab `neu`? Nur Zeiten von mindestens zwei Monaten; ‚nicht länger als
    zwei Jahre vor dem neuerlichen Bezugsbeginn‘: liegt die ganze Zeit innerhalb, `ja`, ganz davor `nein`, sonst (sie reicht über
    die Grenze) `offen`. -/
def zaehlt (neu : Datum) (z : Bezugszeit) : Wertung :=
  if decide (z.monate < 2) then .nein
  else if Datum.le neu (Datum.plusJahre z.beginn 2) then .ja
  else if Datum.lt (Datum.plusJahre z.ende 2) neu then .nein
  else .offen

/-- Untergrenze und Obergrenze der anzurechnenden Bezugsmonate (aktueller Bezug `aktuell` plus frühere Zeiten). -/
def bezugsmonate (neu : Datum) (aktuell : Nat) (frueher : List Bezugszeit) : Nat × Nat :=
  frueher.foldl (fun (lo, hi) z =>
    match zaehlt neu z with
    | .ja => (lo + z.monate, hi + z.monate)
    | .offen => (lo, hi + z.monate)
    | .nein => (lo, hi)) (aktuell, aktuell)

/-- Wofür bemessen wird (§ 6 Abs 4 lit a, d und f). -/
inductive Bemessung where
  /-- Kostenbeitrag nach § 17 Abs 1 lit b. -/
  | kostenbeitragLitb
  /-- Kostenbeitrag nach § 17 Abs 1 lit c. -/
  | kostenbeitragLitc
  /-- Taschengeld nach § 13 Abs 2. -/
  | taschengeld
  /-- Jede andere Bemessung. -/
  | andere
  deriving DecidableEq, Repr

/-- Von wem die Unterhaltsleistung kommt. -/
inductive Unterhaltsgeber where
  | eltern
  | kinder
  | grosseltern
  | andere
  deriving DecidableEq, Repr

/-- Eine Einkunft nach § 6 Abs 4. -/
inductive Einkunft where
  /-- lit a: Leistung nach dem Familienlastenausgleichsgesetz; `haerteausgleich`: Familienhospizkarenz-Härteausgleich. -/
  | familienleistung (haerteausgleich : Bool)
  /-- lit b: Kinderabsetzbetrag. -/
  | kinderabsetzbetrag
  /-- lit c: Wohnbeihilfe oder Betriebskostenunterstützung eines anderen Landesgesetzes; `bezugParagraph8`: Bezug von
      Leistungen nach § 8; `ueberWohnbedarf`: der Teil übersteigt den angemessenen Wohnbedarf. -/
  | wohnbeihilfe (bezugParagraph8 : Bool) (ueberWohnbedarf : Wertung)
  /-- lit d: Unterhaltsleistung; `ueber25`: das 25. Lebensjahr ist vollendet. -/
  | unterhalt (von : Unterhaltsgeber) (ueber25 gerichtlichFestgesetzt : Bool)
  /-- lit e: Leistung des Sozialentschädigungsrechts; `einkommensabhaengig`: mit Sozialunterstützungscharakter. -/
  | sozialentschaedigung (einkommensabhaengig : Wertung)
  /-- lit f Z 2: Einkunft, die im Rahmen von Leistungen nach diesem Gesetz erworben wird. -/
  | leistungseinkommen
  /-- lit f Z 3: 13. und 14. Monatsgehalt. -/
  | sonderzahlung
  /-- lit h: Pflegegeld; `selbst`: beim pflegebedürftigen Menschen mit Behinderung selbst; `pflegeleistungenNachGesetz`:
      er bezieht entsprechende Pflegeleistungen nach diesem Gesetz; `betreutAngehoerige`: überwiegende Betreuung
      pflegebedürftiger Angehöriger. -/
  | pflegegeld (selbst pflegeleistungenNachGesetz : Bool) (betreutAngehoerige : Wertung)
  /-- lit i: Leistung des Bundes für krisenbedingte Sonder- und Mehrbedarfe. -/
  | krisenleistung (gesamtstaatlichesInteresse : Wertung) (gesetzlichNichtAnrechenbar : Bool)
  /-- lit j: Unterstützung für Pflegeverhältnisse oder junge Erwachsene nach dem Jugendhilfegesetz. -/
  | jugendhilfe
  /-- lit k: Schulungszuschlag des Arbeitsmarktservice. -/
  | schulungszuschlag
  /-- lit l: Schmerzengeld, Versehrtenrente und die dort genannten Leistungen. -/
  | schmerzengeldOderRente
  /-- Jede andere Einkunft. -/
  | sonstige

/-- **§ 6 Abs 4.** Zählt die Einkunft nicht zum Einkommen? `ja` nach den Buchstaben a bis l, sonst `nein` (Satz 1: alle
    Einkünfte zählen), `offen` bei offener Wertung. `none` vor dem 1. 1. 2025. Die Freibeträge der lit f Z 2 zweiter Fall
    und lit g stehen in eigenen Funktionen.
    @key 20000218/p6/abs4/satz1
    @key 20000218/p6/abs4/satz3
    @key 20000218/p6/abs4/lita
    @key 20000218/p6/abs4/litb
    @key 20000218/p6/abs4/litc
    @key 20000218/p6/abs4/litd/satz1
    @key 20000218/p6/abs4/litd/z1
    @key 20000218/p6/abs4/litd/z2
    @key 20000218/p6/abs4/lite
    @key 20000218/p6/abs4/litf/satz1
    @key 20000218/p6/abs4/litf/z3/satz1
    @key 20000218/p6/abs4/litf/z3/satz2
    @key 20000218/p6/abs4/lith
    @key 20000218/p6/abs4/liti
    @key 20000218/p6/abs4/litj
    @key 20000218/p6/abs4/litk
    @key 20000218/p6/abs4/litl -/
def zaehltNichtAlsEinkommen (stichtag : Datum) (b : Bemessung) (e : Einkunft) : Option Wertung :=
  abFassung stichtag <| some <|
    let kostenbeitrag : Bool := b == .kostenbeitragLitb || b == .kostenbeitragLitc
    match e with
    | .familienleistung haerte => Wertung.ofBool (!haerte && b != .taschengeld)
    | .kinderabsetzbetrag => .ja
    | .wohnbeihilfe bezug ueber => (Wertung.ofBool bezug).und ueber
    | .unterhalt von ueber25 gerichtlich =>
        Wertung.ofBool <| match b, von with
          | .kostenbeitragLitb, .eltern | .kostenbeitragLitb, .kinder | .kostenbeitragLitb, .grosseltern => true
          | .kostenbeitragLitc, .eltern | .kostenbeitragLitc, .kinder | .kostenbeitragLitc, .grosseltern => true
          | .taschengeld, .eltern => ueber25 && !gerichtlich
          | .taschengeld, .kinder | .taschengeld, .grosseltern => true
          | _, _ => false
    | .sozialentschaedigung abh => abh.nicht
    | .leistungseinkommen => Wertung.ofBool (b == .kostenbeitragLitc)
    | .sonderzahlung => Wertung.ofBool kostenbeitrag
    | .pflegegeld selbst nachGesetz betreut => (Wertung.ofBool (selbst && !nachGesetz)).oder betreut
    | .krisenleistung interesse bezeichnet => interesse.und (Wertung.ofBool bezeichnet)
    | .jugendhilfe => .ja
    | .schulungszuschlag => .ja
    | .schmerzengeldOderRente => .ja
    | .sonstige => .nein

/-- Die Gegenstände der Beispiele in § 6 Abs 8 lit a. -/
inductive Gegenstand where
  /-- Z 1: für Erwerbsausübung oder angemessene geistig-kulturelle Bedürfnisse. -/
  | erwerbOderKultur (erforderlich : Wertung)
  /-- Z 2: Hausrat. -/
  | hausrat
  /-- Z 3: Kraftfahrzeug, berufsbedingt oder wegen besonderer Umstände erforderlich. -/
  | kraftfahrzeug (erforderlich : Wertung)
  /-- Jeder andere Gegenstand. -/
  | anderer

/-- **§ 6 Abs 8 Satz 1 und 2, lit a.** Gehört der Gegenstand nicht zum verwertbaren Vermögen? `notlage`: seine Verwertung
    würde eine soziale Notlage auslösen, verlängern oder ihre Überwindung gefährden. Die Beispiele (Hausrat, erforderliche
    Sachen nach Z 1 und 3) genügen; außerhalb davon entscheidet die Notlage.
    @key 20000218/p6/abs8/satz1
    @key 20000218/p6/abs8/satz2
    @key 20000218/p6/abs8/lita/satz1
    @key 20000218/p6/abs8/lita/z1
    @key 20000218/p6/abs8/lita/z2
    @key 20000218/p6/abs8/lita/z3 -/
def gegenstandNichtVerwertbar (stichtag : Datum) (g : Gegenstand) (notlage : Wertung) : Option Wertung :=
  abFassung stichtag <| some <| match g with
    | .hausrat => .ja
    | .erwerbOderKultur erf => erf.oder notlage
    | .kraftfahrzeug erf => erf.oder notlage
    | .anderer => notlage

/-- Ergebnis zu den sonstigen Vermögenswerten (ohne Immobilien). -/
inductive Sonstiges where
  /-- Nicht verwertbar. -/
  | frei
  /-- Nur der Teil über dem Freibetrag zählt (Cent). -/
  | ueberschuss (cent : Nat)
  /-- Der Schutz der lit c ist abgelaufen: der Wert zählt, soweit nicht anderes ihn schützt. -/
  | zaehlt (cent : Nat)
  /-- Nicht entschieden: Bezugsdauer oder Zusammenrechnung mit den Ersparnissen offen. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 6 Abs 8 lit c, § 18 Abs 1 Satz 2.** Bei einem Kostenzuschuss bleibt das verwertbare Vermögen außer Ansatz
    (`kostenzuschuss`). Sonstige Vermögenswerte ohne Immobilien: frei bis zum Freibetrag nach lit b, solange Leistungen nach § 8
    nicht länger als sechs Monate bezogen werden (`aktuell`: begonnene Monate, aufgerundet). Übersteigen Ersparnisse und sonstige
    Werte zusammen den Freibetrag und gibt es beides, ist offen, ob er einmal für beide oder je einmal gilt (Lesart).
    @key 20000218/p6/abs8/litc -/
def sonstigeVermoegenswerte (stichtag neu : Datum) (richtsatz wert ersparnisse aktuell : Nat) (frueher : List Bezugszeit)
    (inEinrichtung kostenzuschuss : Bool) : Option Sonstiges :=
  abFassung stichtag <| some <|
    if inEinrichtung || kostenzuschuss then .frei
    else
      let (lo, hi) := bezugsmonate neu aktuell frueher
      if decide (6 < lo) then .zaehlt wert
      else if decide (6 < hi) then .offen
      else if wert = 0 then .frei
      else if decide (freibetragErsparnisse richtsatz < wert + ersparnisse) then
        if ersparnisse = 0 then .ueberschuss (wert - freibetragErsparnisse richtsatz) else .offen
      else .frei

/-! ## Sätze -/

/-- Ersparnisse bis zum Freibetrag sind nicht anzurechnen. -/
theorem ersparnisse_unter_freibetrag (s : Datum) (r e : Nat) (hs : Datum.lt s fassung6 = false)
    (h : e ≤ 20 * r) : anrechenbareErsparnisse s r e false false = some 0 := by
  have : e - 20 * r = 0 := by omega
  simp [anrechenbareErsparnisse, abFassung, freibetragErsparnisse, hs, this]

/-- In stationären oder teilstationären Einrichtungen ist auch ein beliebig großes Vermögen nicht anzurechnen. -/
theorem stationaer_vermoegen_frei (s : Datum) (r e : Nat) (hs : Datum.lt s fassung6 = false) :
    anrechenbareErsparnisse s r e true false = some 0 := by
  simp [anrechenbareErsparnisse, abFassung, hs]

/-- Ohne Antrag gibt es den Freibetrag des Abs 4a nicht. (Entfaltet nur die Definition.) -/
theorem ohne_antrag_kein_freibetrag (s : Datum) (r : Nat) (e : Erwerb) (hs : Datum.lt s fassung6 = false)
    (h : e.antrag = false) : freibetragNeueErwerbstaetigkeit s r e = some 0 := by
  simp [freibetragNeueErwerbstaetigkeit, abFassung, hs, h]

/-- Beispiele: Richtsatz 1 300 Euro (nur Beispielbetrag). 10 vH sind 130 Euro. -/
example : freibetragLeistungseinkommen ⟨2027, 1, 1⟩ 130000 = some 13000 := by decide
example : freibetragLeistungseinkommen ⟨2024, 12, 31⟩ 130000 = none := by decide

/-- 35 vH von 1 300 Euro sind 455 Euro, im zwölften Monat noch, im dreizehnten nicht mehr. -/
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .waehrendDesBezuges, true, 12⟩ = some 45500 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .waehrendDesBezuges, true, 13⟩ = some 0 := by decide
/-- Genau sechs Monate sind nicht mehr als sechs; ein Tag darüber reicht. -/
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨6, false, .erstmalig, true, 1⟩ = some 0 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨6, true, .erstmalig, true, 1⟩ = some 45500 := by decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .nachErwerbslosigkeit .offen, true, 1⟩ = none := by
  decide
example : freibetragNeueErwerbstaetigkeit ⟨2027, 1, 1⟩ 130000 ⟨7, false, .erstmalig, false, 1⟩ = some 0 := by decide

/-- 60 vH von 1 300 Euro sind 780 Euro, 20 vH von 500 Euro sind 100 Euro: beide stehen nebeneinander, keiner steht fest. -/
example : freibetragSonstige ⟨2027, 1, 1⟩ 130000 50000 = some (78000, 10000) := by decide
example : freibetragKostenbeitrag ⟨2027, 1, 1⟩ 130000 50000 = none := by decide
/-- Gleich sind beide nur bei Einkünften in dreifacher Höhe des Richtsatzes. -/
example : freibetragKostenbeitrag ⟨2027, 1, 1⟩ 130000 390000 = some 78000 := by decide

/-- Freibetrag 26 000 Euro: 26 000 Euro sind frei, 26 001 Euro nicht ganz. -/
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 2600000 false false = some 0 := by decide
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 2600100 false false = some 100 := by decide
example : anrechenbareErsparnisse ⟨2027, 1, 1⟩ 130000 9000000 false true = some 0 := by decide
/-- Wert allein über dem Freibetrag, dazu Ersparnisse: offen. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 3000000 1000000 1 [] false false = some .offen := by decide

/-- Eine frühere Zeit von zwei Monaten zählt, eine von einem Monat nicht. -/
example : zaehlt ⟨2027, 3, 1⟩ ⟨2, ⟨2026, 1, 1⟩, ⟨2026, 3, 1⟩⟩ = .ja := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨1, ⟨2026, 1, 1⟩, ⟨2026, 2, 1⟩⟩ = .nein := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨3, ⟨2024, 1, 1⟩, ⟨2024, 4, 1⟩⟩ = .nein := by decide
example : zaehlt ⟨2027, 3, 1⟩ ⟨3, ⟨2025, 1, 1⟩, ⟨2025, 4, 1⟩⟩ = .offen := by decide

/-- Sechs Monate Bezug: noch geschützt; sieben: nicht mehr. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 6 [] false false = some .frei := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 7 [] false false = some (.zaehlt 2000000) := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 3000000 0 1 [] false false = some (.ueberschuss 400000) := by
  decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 1000000 1 [] false false = some .offen := by decide
/-- Vier Monate jetzt und drei frühere Monate: über sechs. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 4
    [⟨3, ⟨2026, 1, 1⟩, ⟨2026, 4, 1⟩⟩] false false = some (.zaehlt 2000000) := by decide
/-- Sieben Monate nur unter Einrechnung einer offenen Zeit: offen. Ohne sonstige Werte bleibt es frei, auch bei hohen Ersparnissen;
genau der Freibetrag bleibt frei. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2000000 0 4
    [⟨3, ⟨2025, 1, 1⟩, ⟨2025, 4, 1⟩⟩] false false = some .offen := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 0 3000000 1 [] false false = some .frei := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 2600000 0 1 [] false false = some .frei := by decide
/-- Ein Kostenzuschuss lässt das Vermögen außer Ansatz, auch nach dem sechsten Monat. -/
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 9000000 0 7 [] false true = some .frei := by decide
example : sonstigeVermoegenswerte ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ 130000 9000000 0 7 [] true false = some .frei := by decide
example : bezugsmonate ⟨2027, 3, 1⟩ 4 [⟨3, ⟨2025, 1, 1⟩, ⟨2025, 4, 1⟩⟩] = (4, 7) := by decide

/-- Schmerzengelder und Versehrtenrenten zählen bei jeder Bemessung nicht zum Einkommen. -/
theorem rente_zaehlt_nie (s : Datum) (b : Bemessung) (hs : Datum.lt s fassung6 = false) :
    zaehltNichtAlsEinkommen s b .schmerzengeldOderRente = some .ja := by
  simp [zaehltNichtAlsEinkommen, abFassung, hs]

/-- Familienleistungen ohne Härteausgleich zählen nur beim Taschengeld nach § 13 Abs 2 mit. -/
theorem familienleistung_taschengeld_zaehlt (s : Datum) (b : Bemessung) (hs : Datum.lt s fassung6 = false) :
    zaehltNichtAlsEinkommen s b (.familienleistung false) = some (Wertung.ofBool (b != .taschengeld)) := by
  simp [zaehltNichtAlsEinkommen, abFassung, hs]

section Einkunftsbeispiele
/-- Stichtag. -/
abbrev t27 : Datum := ⟨2027, 1, 1⟩

example : zaehltNichtAlsEinkommen t27 .andere (.familienleistung false) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.familienleistung false) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.familienleistung true) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere .kinderabsetzbetrag = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.wohnbeihilfe true .ja) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.wohnbeihilfe true .offen) = some .offen := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.wohnbeihilfe true .nein) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.wohnbeihilfe false .ja) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitb (.unterhalt .eltern false false) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitc (.unterhalt .kinder false false) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitc (.unterhalt .grosseltern false true) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitb (.unterhalt .andere false false) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.unterhalt .eltern true false) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.unterhalt .eltern false false) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.unterhalt .eltern true true) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.unterhalt .kinder false true) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .taschengeld (.unterhalt .grosseltern false false) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.unterhalt .eltern true false) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.sozialentschaedigung .nein) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.sozialentschaedigung .ja) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitc .leistungseinkommen = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitb .leistungseinkommen = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitb .sonderzahlung = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .kostenbeitragLitc .sonderzahlung = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere .sonderzahlung = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.pflegegeld true false .nein) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.pflegegeld true true .nein) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.pflegegeld false false .nein) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.pflegegeld false false .ja) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.krisenleistung .ja true) = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.krisenleistung .ja false) = some .nein := by decide
example : zaehltNichtAlsEinkommen t27 .andere (.krisenleistung .offen true) = some .offen := by decide
example : zaehltNichtAlsEinkommen t27 .andere .jugendhilfe = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere .schulungszuschlag = some .ja := by decide
example : zaehltNichtAlsEinkommen t27 .andere .sonstige = some .nein := by decide
example : zaehltNichtAlsEinkommen ⟨2024, 12, 31⟩ .andere .jugendhilfe = none := by decide

example : gegenstandNichtVerwertbar t27 .hausrat .nein = some .ja := by decide
example : gegenstandNichtVerwertbar t27 (.kraftfahrzeug .ja) .nein = some .ja := by decide
example : gegenstandNichtVerwertbar t27 (.kraftfahrzeug .nein) .nein = some .nein := by decide
example : gegenstandNichtVerwertbar t27 (.kraftfahrzeug .nein) .ja = some .ja := by decide
example : gegenstandNichtVerwertbar t27 (.erwerbOderKultur .offen) .nein = some .offen := by decide
example : gegenstandNichtVerwertbar t27 (.erwerbOderKultur .nein) .offen = some .offen := by decide
example : gegenstandNichtVerwertbar t27 .anderer .ja = some .ja := by decide
example : gegenstandNichtVerwertbar t27 .anderer .nein = some .nein := by decide
example : gegenstandNichtVerwertbar ⟨2024, 12, 31⟩ .hausrat .ja = none := by decide
end Einkunftsbeispiele

end AustrianLawLean.KtnChancG.Einkommen
