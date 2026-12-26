import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertreter, Personengemeinschaften, Kurator und Vollmacht (§§ 80 bis 83 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 80 (`NOR40258392`), § 81 (`NOR40161282`), § 82 (`NOR40205330`),
§ 83 (`NOR40274626`), Gesetzesnummer `10003940`. § 80 Abs 3 gilt für die
GmbH, wenn die Liquidation nach dem 31. Jänner 2005 beendet wurde (§ 323), in der Fassung für die Flexible Kapitalgesellschaft seit
1. Jänner 2024. § 83 gilt in dieser Fassung seit 1. Jänner 2026 (§ 323 Abs 89), davor `NOR40205331`; § 83 Abs 2 Z 1 (elektronischer Nachweis)
ist noch nicht in Kraft.

Zum Vergleich: § 8 RAO (`NOR40097899`).

Zitate:
* **§ 80 Abs 1 Satz 1:** „Die zur Vertretung juristischer Personen berufenen Personen und die gesetzlichen Vertreter natürlicher Personen haben
  alle Pflichten zu erfüllen, die den von ihnen Vertretenen obliegen, und sind befugt, die diesen zustehenden Rechte wahrzunehmen.“
* **§ 80 Abs 1 Satz 2:** „Sie haben insbesondere dafür zu sorgen, daß die Abgaben aus den Mitteln, die sie verwalten, entrichtet werden.“
* **§ 80 Abs 3:** „Vertreter (Abs. 1) der aufgelösten Gesellschaft mit beschränkter Haftung oder Flexiblen Kapitalgesellschaft nach Beendigung der
  Liquidation ist, wer nach § 93 Abs. 3 GmbHG zur Aufbewahrung der Bücher und Schriften der aufgelösten Gesellschaft verpflichtet ist oder
  zuletzt verpflichtet war.“
* **§ 81 Abs 1:** „Abgabenrechtliche Pflichten einer Personenvereinigung (Personengemeinschaft) ohne eigene Rechtspersönlichkeit sind von den zur
  Führung der Geschäfte bestellten Personen und, wenn solche nicht vorhanden sind, von den Gesellschaftern (Mitgliedern) zu erfüllen.“
* **§ 81 Abs 2 Satz 2:** „Solange und soweit eine Namhaftmachung im Sinn des ersten Satzes nicht erfolgt, kann die Abgabenbehörde eine der zur
  Erfüllung der im Abs. 1 umschriebenen Pflichten in Betracht kommenden mehreren Personen als Vertreter mit Wirkung für die Gesamtheit
  bestellen.“
* **§ 82 Abs 1:** „Soll gegen eine nicht voll handlungsfähige Person, die eines gesetzlichen Vertreters entbehrt, oder gegen eine Person, deren
  Aufenthalt unbekannt ist, eine Amtshandlung vorgenommen werden, so kann die Abgabenbehörde, wenn die Wichtigkeit der Sache es erfordert, auf
  Kosten des zu Vertretenden die Betrauung eines gesetzlichen Vertreters (§ 1034 ABGB) beim zuständigen Gericht (§ 109 Jurisdiktionsnorm)
  beantragen.“
* **§ 83 Abs 1 Z 1:** „natürliche Personen, die volljährig und handlungsfähig sind und für die in keinem Bereich ein gerichtlicher
  Erwachsenenvertreter bestellt, eine gewählte oder gesetzliche Erwachsenenvertretung entstanden oder eine Vorsorgevollmacht wirksam ist;“
* **§ 83 Abs 1 Satz 3 des Schlussteils:** „Die Abgabenbehörde hat die Behebung etwaiger Mängel unter sinngemäßer Anwendung des § 86 Abs. 1 von
  Amts wegen zu veranlassen.“
* **§ 83 Abs 2 Schlussteil Satz 1:** „Solange die Abgabenbehörde nicht die Übermittlung oder Vorlage des Originaldokuments verlangt, reicht die
  Übermittlung oder Vorlage einer Kopie eines händisch unterfertigten Originaldokuments als Nachweis.“
* **§ 83 Abs 4:** „Die Abgabenbehörde kann von einer ausdrücklichen Vollmacht absehen, wenn ein Angestellter der Partei handelt und kein Zweifel
  über das Bestehen und den Umfang der Vertretungsbefugnis besteht.“
* **§ 8 Abs 1 Satz 2 RAO:** „Vor allen Gerichten und Behörden ersetzt die Berufung auf die Bevollmächtigung deren urkundlichen Nachweis.“

* **§ 83 Abs 4 (bis 31. Dezember 2025):** „Die Abgabenbehörde kann von einer ausdrücklichen Vollmacht absehen, wenn es sich um die Vertretung
  durch amtsbekannte Angehörige (§ 25), Haushaltsangehörige oder Angestellte handelt und Zweifel über das Bestehen und den Umfang der
  Vertretungsbefugnis nicht obwalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §80"`, `"BAO §81"` und `"BAO §83"` abgefragt, je die ersten zehn gelesen; die gelesenen Treffer zu § 80
betreffen die Haftung nach § 9.

* **VwGH Ra 2023/15/0078** (`ECLI:AT:VWGH:2026:RA2023150078.L01`): »Berufsrechtliche Vorschriften, wonach die Berufung auf eine erteilte
  Bevollmächtigung deren urkundlichen Nachweis ersetzt, gelten auch im Anwendungsbereich der BAO«.
* **VwGH Ra 2018/15/0061** (`ECLI:AT:VWGH:2019:RA2018150061.L01`): Die Erledigung an eine Personengesellschaft muss auch an eine
  vertretungsbefugte Person zugestellt werden.
* **VwGH Ra 2019/15/0115** (`ECLI:AT:VWGH:2020:RA2019150115.L02`): § 101 Abs 3 erlaubt die vereinfachte Zustellung an eine nach § 81
  vertretungsbefugte Person, wenn auf die Folge hingewiesen wird.

VfGH zu §§ 80, 81 und 83 (Trefferliste): E559/2014 und B287/78 betreffen die Haftung, B269/74 und B215/72 den früheren § 83 Abs 2; zu § 81
keine. Keine dieser Entscheidungen ändert das Modell.

## Spannungen

### Personengesellschaften ohne eigene Rechtspersönlichkeit: auch OG und KG
**Art:** Höchstgericht

**Wortlaut:** § 81 Abs 1 BAO spricht von einer ‚Personenvereinigung (Personengemeinschaft) ohne eigene Rechtspersönlichkeit‘. OG und KG sind nach
§ 105 UGB rechtsfähig.

**Rechtsprechung:** VwGH Ra 2022/13/0023 (15. 12. 2022), `ECLI:AT:VWGH:2022:RA2022130023.L01`: »insbesondere die offene Gesellschaft und die
Kommanditgesellschaft als Personenvereinigung ohne eigene Rechtspersönlichkeit iSd § 81 Abs. 1 BAO zu beurteilen sind«.

**Modell:** folgt der Rechtsprechung: ‚Gesellschaft ohne Rechtspersönlichkeit‘ umfasst hier auch die eingetragene Personengesellschaft
(`pflichtige`, `vertretung`).

### Vertreter nach der Liquidation nur, solange etwas abzuwickeln ist
**Art:** Einschränkung

**Wortlaut:** § 80 Abs 3 BAO nennt den Vertreter ‚der aufgelösten Gesellschaft mit beschränkter Haftung oder Flexiblen Kapitalgesellschaft nach
Beendigung der Liquidation‘ ohne weitere Voraussetzung.

**Rechtsprechung:** VwGH Ra 2023/16/0047 (30. 5. 2023), `ECLI:AT:VWGH:2023:RA2023160047.L02`: »Die Vertretungsregelung des § 80 Abs. 3 BAO
führt nicht dazu, dass eine GmbH nicht ihre Parteifähigkeit verliert, wenn im Zeitpunkt der Löschung der vermögenslosen GmbH im Firmenbuch nach
erfolgter Liquidation kein Abwicklungsbedarf mehr besteht.«

**Modell:** rechnet nur, wer vertritt (`vertreterNachLiquidation`); ob die Gesellschaft noch besteht (Abwicklungsbedarf), prüft es nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 83 Abs 1 verweist auf § 86 Abs 1; die Mängelbehebung steht dort erst in der Fassung ab 1. Jänner 2027. Siehe
  `site/fehler/bao-83-abs-1-verweis-86-abs-1.md`. Das Modell lässt die Pflicht bestehen und rechnet die Folgen eines unbehobenen Mangels nicht.

## Befunde

* **Befund:** Eine Kopie der unterschriebenen Vollmacht reicht, solange das Finanzamt das Original nicht verlangt (`bao_kopie_der_vollmacht`).
* **Befund:** Muss nach der Liquidation einer GmbH noch etwas abgewickelt werden, vertritt sie, wer die Bücher aufbewahren muss oder zuletzt
  musste (`bao_nach_liquidation`).
* **Befund:** Bei einer Gesellschaft ohne Rechtspersönlichkeit (dazu zählen für das Finanzamt auch OG und KG) treffen die Pflichten zuerst die Geschäftsführer, sonst alle Gesellschafter
  (`bao_gesellschaft_pflichtige`).

**Annahmen:** ‚Vertreten lassen‘ nach § 83 Abs 1 erfasst nur die drei genannten Arten von Personen; ein anderes Gebilde führt das Modell als
‚nicht genannt‘. Die Berufung auf die Vollmacht ersetzt den Nachweis nach Berufsrecht (§ 8 RAO, § 5 Abs 4a NO; VwGH Ra 2023/15/0078 nennt auch die
Wirtschaftstreuhänder nach § 77 Abs 11 WTBG 2017).

## Nicht modelliert

* Die Haftung der Vertreter (§§ 9, 9a, 11), die Zustellung an Bevollmächtigte (ZustG), der elektronische Nachweis nach § 83 Abs 2 Z 1 und die
  Vertretung bei Arbeitnehmerveranlagung nach § 83a.

## Stellen

@nicht-modelliert p80/abs1/satz2: Die Sorgepflicht für die Entrichtung hat hier keine eigene Folge; die Folge ist die Haftung nach § 9 (anderes Paket).
@nicht-modelliert p81/abs4: Die Pflichten des § 80 Abs 1 treffen auch die Vertreter der Gemeinschaft: Verweis ohne eigene Voraussetzung.
@nicht-modelliert p81/abs5: Ein neuer Gesellschafter ändert an Namhaftmachung und Bestellung nichts: die Rechtsfolge hängt an keinem Merkmal.
@nicht-modelliert p81/abs9: Abs 1 bis 4 gelten auch für Vermögensmassen: Verweis.
@nicht-modelliert p81/abs10: Wirkung im Beschwerdeverfahren: die Rechtsfolge hängt an keinem weiteren Merkmal.
@nicht-modelliert p83/abs5: Der Vollmachtgeber darf sich weiter selbst wenden und äußern: ohne Voraussetzung.
@nicht-modelliert p83/abs1/s1/satz2: Inhalt und Umfang der Vollmacht richten sich nach bürgerlichem Recht: Verweis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80 bis 83 BAO | `bao_kopie_der_vollmacht`, `bao_nach_liquidation`, `bao_gesellschaft_pflichtige`

namespace AustrianLawLean.BAO.Vertretung80

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gesetzliche Vertreter (§ 80) -/

/-- Wessen Pflichten zu erfüllen sind (§ 80 Abs 1 und 2). -/
inductive Vertretener where
  /-- Eine juristische Person. -/
  | juristischePerson
  /-- Eine natürliche Person mit gesetzlichem Vertreter. -/
  | natuerlichePersonMitVertreter
  /-- Ein Vermögen, dessen Verwaltung anderen als den Eigentümern oder deren gesetzlichen Vertretern zusteht. -/
  | verwaltetesVermoegen
  /-- Sonst: §80 sagt zu diesem Fall nichts. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wer die Pflichten erfüllt. -/
inductive Pflichttraeger where
  /-- Die zur Vertretung Berufenen oder die gesetzlichen Vertreter. -/
  | vertreter
  /-- Die Vermögensverwalter, soweit ihre Verwaltung reicht. -/
  | vermoegensverwalter
  /-- § 80 regelt den Fall nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 80 Abs 1 Satz 1 und Abs 2: Wer die abgabenrechtlichen Pflichten erfüllt. Die Verwaltung eines fremden Vermögens wird mit dem Ausmaß
    geführt, in dem die Verwaltung reicht.
    @key p80/abs1/satz1, p80/abs2 -/
def pflichttraeger : Vertretener → Pflichttraeger
  | .juristischePerson => .vertreter
  | .natuerlichePersonMitVertreter => .vertreter
  | .verwaltetesVermoegen => .vermoegensverwalter
  | .sonst => .nichtGeregelt

/-- Die Gesellschaftsformen, für die § 80 Abs 3 einen Vertreter nach der Liquidation nennt. -/
inductive Form where
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Flexible Kapitalgesellschaft. -/
  | flexKapG
  /-- Andere Form. -/
  | andere
  deriving DecidableEq, Repr

/-- Wer nach der Liquidation vertritt. -/
inductive NachLiquidation where
  /-- Wer die Bücher und Schriften aufbewahren muss oder zuletzt musste (§ 93 Abs 3 GmbHG). -/
  | aufbewahrer
  /-- Die Liquidation wurde bis zum 31. Jänner 2005 beendet: § 80 Abs 3 ist nicht anzuwenden. -/
  | fruehereRegel
  /-- § 80 Abs 3 nennt die Form nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 80 Abs 3 mit § 323: Vertreter nach Beendigung der Liquidation.
    @key p80/abs3 -/
def vertreterNachLiquidation (f : Form) (beendet : Datum) : NachLiquidation :=
  match f with
  | .gmbh => if Datum.lt ⟨2005, 1, 31⟩ beendet then .aufbewahrer else .fruehereRegel
  | .flexKapG => .aufbewahrer
  | .andere => .nichtGeregelt

theorem bao_nach_liquidation :
    vertreterNachLiquidation .gmbh ⟨2005, 2, 1⟩ = .aufbewahrer ∧
    vertreterNachLiquidation .gmbh ⟨2005, 1, 31⟩ = .fruehereRegel ∧
    vertreterNachLiquidation .flexKapG ⟨2025, 3, 1⟩ = .aufbewahrer ∧
    vertreterNachLiquidation .andere ⟨2025, 3, 1⟩ = .nichtGeregelt ∧
    pflichttraeger .juristischePerson = .vertreter ∧ pflichttraeger .verwaltetesVermoegen = .vermoegensverwalter ∧
    pflichttraeger .natuerlichePersonMitVertreter = .vertreter ∧ pflichttraeger .sonst = .nichtGeregelt := by decide

/-! ## Gesellschaften ohne Rechtspersönlichkeit und Vermögensmassen (§ 81) -/

/-- Wer die Pflichten der Gemeinschaft erfüllt (§ 81 Abs 1). -/
inductive Verpflichtete where
  /-- Die zur Geschäftsführung bestellten Personen. -/
  | geschaeftsfuehrer
  /-- Die Gesellschafter oder Mitglieder. -/
  | gesellschafter
  deriving DecidableEq, Repr

/-- § 81 Abs 1: Geschäftsführer vor Gesellschaftern. Nach der Rechtsprechung des VwGH gilt die Bestimmung auch für OG und KG.
    @key p81/abs1 -/
def pflichtige (geschaeftsfuehrerVorhanden : Bool) : Verpflichtete :=
  if geschaeftsfuehrerVorhanden then .geschaeftsfuehrer else .gesellschafter

/-- Wer die Gemeinschaft vertritt (§ 81 Abs 2). -/
inductive Vertretungsperson where
  /-- Es kommt nur eine Person in Betracht. -/
  | einzige
  /-- Die namhaft gemachte Person oder der gemeinsame Bevollmächtigte. -/
  | namhaftGemachte
  /-- Niemand ist namhaft gemacht: Die Behörde kann eine Person bestellen (Ermessen). -/
  | bestellungImErmessen
  /-- Die Behörde hat eine Person bestellt. -/
  | bestellte
  deriving DecidableEq, Repr

/-- § 81 Abs 2 Satz 1 und 2: Vertreterin der Gemeinschaft. `mehrere`: mehrere Personen kommen in Betracht; `namhaft`: eine wurde
    namhaft gemacht; `bestellt`: die Behörde hat bestellt.
    @key p81/abs2/satz1, p81/abs2/satz2 -/
def vertretung (mehrere namhaft bestellt : Bool) : Vertretungsperson :=
  if !mehrere then .einzige
  else if namhaft then .namhaftGemachte
  else if bestellt then .bestellte
  else .bestellungImErmessen

/-- § 81 Abs 2 Satz 1 zweiter Halbsatz: Die namhaft gemachte Person empfängt die Schriftstücke, solange keine andere als
    Zustellungsbevollmächtigte genannt ist. -/
def empfaengtSchriftstuecke (namhaft andererZustellbevollmaechtigter : Bool) : Bool := namhaft && !andererZustellbevollmaechtigter

/-- § 81 Abs 2 Satz 3: Nach der Bestellung sind die übrigen Personen mit Wohnsitz, Geschäftsleitung oder Sitz im Inland zu verständigen.
    @key p81/abs2/satz3 -/
def zuVerstaendigen (bestellt istBestellte imInland : Bool) : Bool := bestellt && !istBestellte && imInland

theorem bao_gesellschaft_pflichtige :
    pflichtige true = .geschaeftsfuehrer ∧ pflichtige false = .gesellschafter ∧
    vertretung false false false = .einzige ∧ vertretung true true false = .namhaftGemachte ∧
    vertretung true false true = .bestellte ∧ vertretung true false false = .bestellungImErmessen ∧
    empfaengtSchriftstuecke true false = true ∧ empfaengtSchriftstuecke true true = false ∧
    zuVerstaendigen true false true = true ∧ zuVerstaendigen true true true = false ∧ zuVerstaendigen true false false = false ∧
    zuVerstaendigen false false true = false := by decide

/-- § 81 Abs 3: Ist die Bestellung zu widerrufen? `weggefallen`: die Voraussetzungen sind nachträglich weggefallen;
    `andereAusWichtigemGrund`: aus wichtigen Gründen soll eine andere in Betracht kommende Person bestellt werden.
    @key p81/abs3 -/
def widerrufPflicht (weggefallen : Bool) (andereAusWichtigemGrund : Wertung) : Wertung :=
  Wertung.oder (if weggefallen then .ja else .nein) andereAusWichtigemGrund

theorem bao_widerruf_beispiele :
    widerrufPflicht true .nein = .ja ∧ widerrufPflicht false .ja = .ja ∧ widerrufPflicht false .nein = .nein ∧
    widerrufPflicht false .offen = .offen := by decide

/-- § 81 Abs 6 Satz 2: Bleibt die Vertretungsbefugnis nach Beendigung der Gemeinschaft bestehen? `widersprochen`: ein zuletzt
    Beteiligter oder die vertretungsbefugte Person hat widersprochen; `entgegenstehend`: andere Rechtsvorschriften stehen entgegen.
    @key p81/abs6/satz2 -/
def befugnisBleibtNachBeendigung (widersprochen entgegenstehend : Bool) : Bool := !widersprochen && !entgegenstehend

/-- § 81 Abs 8: Bleibt die Befugnis nach dem Ausscheiden eines Mitglieds? Nur für Maßnahmen, die Zeiträume und Zeitpunkte vor dem
    Ausscheiden betreffen (`betrifftZeitraumVorAusscheiden`). `none`: für spätere sagt Abs 8 nichts.
    @key p81/abs8 -/
def befugnisBleibtNachAusscheiden (betrifftZeitraumVorAusscheiden widersprochen : Bool) : Option Bool :=
  if betrifftZeitraumVorAusscheiden then some (!widersprochen) else none

/-- Wer eine an alle Gesellschafter gerichtete Ausfertigung empfängt (§ 81 Abs 7). -/
inductive Zustellempfaenger where
  /-- Der für die Gemeinschaft Zustellungsbevollmächtigte. -/
  | zustellungsbevollmaechtigter
  /-- Die nach Abs 6 vertretungsbefugte Person. -/
  | nachAbs6Befugter
  /-- Die eigens namhaft gemachte Person. -/
  | eigensNamhafter
  deriving DecidableEq, Repr

/-- § 81 Abs 7: Wer empfängt die Ausfertigung? `anAlleGerichtet`: die Ausfertigung richtet sich an alle Gesellschafter (nur dann
    gilt Abs 7); `beendet`: die Gemeinschaft ist beendet; danach die nach Abs 6 befugte Person, wenn keine eigene namhaft ist und
    nicht widersprochen wurde (Satz 3). `none`: Abs 7 bestimmt keinen Empfänger.
    @key p81/abs7 -/
def zustellEmpfaenger (anAlleGerichtet beendet eigenerNamhaft nachAbs6Befugt widersprochen : Bool) : Option Zustellempfaenger :=
  if !anAlleGerichtet then none
  else if !beendet then some .zustellungsbevollmaechtigter
  else if eigenerNamhaft then some .eigensNamhafter
  else if nachAbs6Befugt && !widersprochen then some .nachAbs6Befugter else none

theorem bao_fortwirken :
    befugnisBleibtNachBeendigung false false = true ∧ befugnisBleibtNachBeendigung true false = false ∧
    befugnisBleibtNachBeendigung false true = false ∧ befugnisBleibtNachAusscheiden true false = some true ∧
    befugnisBleibtNachAusscheiden true true = some false ∧ befugnisBleibtNachAusscheiden false false = none := by decide

theorem bao_zustellung_an_alle :
    zustellEmpfaenger true false false false false = some .zustellungsbevollmaechtigter ∧
    zustellEmpfaenger true true false true false = some .nachAbs6Befugter ∧
    zustellEmpfaenger true true true true false = some .eigensNamhafter ∧
    zustellEmpfaenger true true false true true = none ∧ zustellEmpfaenger true true false false false = none ∧
    zustellEmpfaenger false false false false false = none := by decide

/-- § 81 Abs 6 Satz 1: Nach Beendigung der Gemeinschaft (§ 19 Abs 2) gelten Abs 1, 2 und 4 für die zuletzt Beteiligten.
    @key p81/abs6/satz1 -/
def pflichtigeNachBeendigung (zuletztBeteiligt : Bool) : Option Verpflichtete :=
  if zuletztBeteiligt then some .gesellschafter else none

theorem bao_nach_beendigung : pflichtigeNachBeendigung true = some .gesellschafter ∧ pflichtigeNachBeendigung false = none := by decide

/-! ## Kurator (§ 82) -/

/-- Kann die Abgabenbehörde die Bestellung eines gesetzlichen Vertreters beim Gericht beantragen? -/
inductive Kuratorantrag where
  /-- Antrag möglich (Ermessen, „kann“). -/
  | ermessen
  /-- Keine der Lagen des § 82 liegt vor. -/
  | keinFall
  /-- Die Wichtigkeit der Sache erfordert es nicht. -/
  | nichtErforderlich
  /-- Ob die Wichtigkeit es erfordert, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 82: `ohneVertreter`: nicht voll handlungsfähig und ohne gesetzlichen Vertreter; `aufenthaltUnbekannt`; `zweifelNachAbs2`:
    zweifelhaft, wer eine Verlassenschaft oder ein nach Wegfall einer juristischen Person verbleibendes Vermögen vertritt.
    @key p82 -/
def kuratorantrag (ohneVertreter aufenthaltUnbekannt zweifelNachAbs2 : Bool) (wichtigkeit : Wertung) : Kuratorantrag :=
  if !(ohneVertreter || aufenthaltUnbekannt || zweifelNachAbs2) then .keinFall
  else match wichtigkeit with
    | .ja => .ermessen
    | .nein => .nichtErforderlich
    | .offen => .offen

theorem bao_kurator_beispiele :
    kuratorantrag true false false .ja = .ermessen ∧ kuratorantrag false true false .ja = .ermessen ∧
    kuratorantrag false false true .ja = .ermessen ∧ kuratorantrag false false false .ja = .keinFall ∧
    kuratorantrag true false false .nein = .nichtErforderlich ∧ kuratorantrag true false false .offen = .offen := by decide

/-! ## Vollmacht (§ 83) -/

/-- Wer bevollmächtigt werden soll. -/
inductive Bevollmaechtigter where
  /-- Eine natürliche Person mit ihren Eigenschaften. -/
  | natuerlich (volljaehrig handlungsfaehig erwachsenenvertreter erwachsenenvertretung vorsorgevollmacht : Bool)
  /-- Eine juristische Person. -/
  | juristisch
  /-- Eine eingetragene Personengesellschaft. -/
  | eingetrageneGesellschaft
  /-- Ein anderes Gebilde. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 83 Abs 1: Darf sich die Partei durch diese Person vertreten lassen? `persoenlichGefordert`: ihr persönliches Erscheinen ist
    ausdrücklich gefordert. `none`: § 83 nennt das Gebilde nicht.
    @key p83/abs1/satz1, p83/abs1/z1, p83/abs1/z2, p83/abs1/z3 -/
def vertretenLassen (persoenlichGefordert : Bool) : Bevollmaechtigter → Option Bool
  | .natuerlich v h ev evr vv =>
    some (!persoenlichGefordert && v && h && !ev && !evr && !vv)
  | .juristisch => some (!persoenlichGefordert)
  | .eingetrageneGesellschaft => some (!persoenlichGefordert)
  | .anderes => none

theorem bao_wer_vertreten_darf :
    vertretenLassen false (.natuerlich true true false false false) = some true ∧
    vertretenLassen false (.natuerlich false true false false false) = some false ∧
    vertretenLassen false (.natuerlich true false false false false) = some false ∧
    vertretenLassen false (.natuerlich true true true false false) = some false ∧
    vertretenLassen false (.natuerlich true true false true false) = some false ∧
    vertretenLassen false (.natuerlich true true false false true) = some false ∧
    vertretenLassen true (.natuerlich true true false false false) = some false ∧
    vertretenLassen false .juristisch = some true ∧ vertretenLassen true .juristisch = some false ∧
    vertretenLassen false .eingetrageneGesellschaft = some true ∧ vertretenLassen false .anderes = none := by decide

/-- Wie die Vollmacht vorgelegt wird. -/
inductive Nachweisweg where
  /-- Das händisch unterfertigte Original. -/
  | original
  /-- Eine Kopie des händisch unterfertigten Originals, persönlich, per Post oder in der eigenen Funktion in FinanzOnline oder in
      einem sonst durch Gesetz oder Verordnung zugelassenen Verfahren. -/
  | kopie
  /-- Eine Kopie auf einem anderen Weg (etwa E-Mail). -/
  | kopieAndererWeg
  /-- Mündlich vor der Abgabenbehörde mit Niederschrift. -/
  | muendlichVorBehoerde
  /-- Berufung auf die Bevollmächtigung durch Rechtsanwalt, Notar oder Wirtschaftstreuhänder (Berufsrecht). -/
  | berufungBerufsrecht
  deriving DecidableEq, Repr

/-- Ergebnis eines Nachweises. -/
inductive Nachweis where
  /-- Der Nachweis ist erbracht. -/
  | erbracht
  /-- Fehlt der Nachweis, veranlasst die Behörde die Mängelbehebung. -/
  | mangelZuBeheben
  /-- § 83 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 83 Abs 1 Satz 1 des Schlussteils, Abs 1 Satz 3, Abs 2 und 3 (Fassung ab 1. Jänner 2026); `originalVerlangt`: die Behörde
    verlangt das Original. Für die Berufung auf die Vollmacht gilt das Berufsrecht: § 8 Abs 1 RAO, § 5 Abs 4a NO und § 77 Abs 11
    WTBG 2017.
    @key p83/abs1/s1/satz1, p83/abs1/s1/satz3, p83/abs2, p83/abs3 -/
def nachweis (tag : Datum) (originalVerlangt : Bool) : Nachweisweg → Nachweis
  | .original => .erbracht
  | .kopie =>
    if Datum.lt tag ⟨2026, 1, 1⟩ then .nichtGeregelt else if originalVerlangt then .mangelZuBeheben else .erbracht
  | .kopieAndererWeg => .nichtGeregelt
  | .muendlichVorBehoerde => .erbracht
  | .berufungBerufsrecht => .erbracht

theorem bao_kopie_der_vollmacht :
    nachweis ⟨2026, 1, 1⟩ false .kopie = .erbracht ∧ nachweis ⟨2026, 1, 1⟩ true .kopie = .mangelZuBeheben ∧
    nachweis ⟨2025, 12, 31⟩ false .kopie = .nichtGeregelt ∧ nachweis ⟨2026, 3, 1⟩ true .original = .erbracht ∧
    nachweis ⟨2026, 3, 1⟩ false .kopieAndererWeg = .nichtGeregelt ∧ nachweis ⟨2025, 3, 1⟩ true .muendlichVorBehoerde = .erbracht ∧
    nachweis ⟨2026, 3, 1⟩ true .berufungBerufsrecht = .erbracht := by decide

/-- § 83 Abs 4: Kann die Behörde von einer ausdrücklichen Vollmacht absehen („kann“)? Seit 2026 nur beim Angestellten der Partei,
    davor auch bei amtsbekannten Angehörigen, Haushaltsangehörigen und Angestellten; immer ohne Zweifel an Bestand und Umfang.
    @key p83/abs4 -/
def absehenMoeglich (tag : Datum) (angestellter amtsbekannterAngehoerigerOderHaushalt zweifel : Bool) : Bool :=
  (angestellter || (Datum.lt tag ⟨2026, 1, 1⟩ && amtsbekannterAngehoerigerOderHaushalt)) && !zweifel

theorem bao_vollmacht_angestellte :
    absehenMoeglich ⟨2026, 3, 1⟩ true false false = true ∧ absehenMoeglich ⟨2026, 3, 1⟩ true false true = false ∧
    absehenMoeglich ⟨2026, 1, 1⟩ false true false = false ∧ absehenMoeglich ⟨2025, 12, 31⟩ false true false = true ∧
    absehenMoeglich ⟨2025, 12, 31⟩ false false false = false := by decide

end AustrianLawLean.BAO.Vertretung80
