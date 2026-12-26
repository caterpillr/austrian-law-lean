import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.ArbVG.Kuendigungsverfahren

/-!
# Strafbestimmungen, Übergangsrecht und COVID-19-Bestimmungen (§§ 160 bis 165, 170 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 160 (`NOR40022245`), § 161 (`NOR12097146`), § 162 (`NOR12097147`), § 163 (`NOR12097148`), § 164 (`NOR40229118`), § 165 (`NOR12097150`), § 170 (`NOR40222272`). Der Betrag des
§ 160 Abs 1 (2 180 Euro) gilt seit 1. Jänner 2002 (BGBl I Nr. 98/2001). Zum Zeitraum des § 170 Abs 1: BGBl II Nr. 460/2020, kundgemacht am 29. Oktober 2020, in Kraft
ab 1. November 2020, verlängert ‚den in § 170 Abs. 1 ArbVG festgesetzten Zeitraum bis 31. Oktober 2020‘ bis zum Ablauf des 31. Dezember 2020.

Zitate:
* **§ 160 ArbVG:**
  * § 160 Abs 1: „Zuwiderhandlungen gegen die Bestimmungen der §§ 15, 55 Abs. 3, 89 Z 3, 99 Abs. 3, 4 und 5, 103, 104 Abs. 1, 108 Abs. 3, 109 Abs. 1 Z 1a und Abs. 1a, 115 Abs. 4 und 117 Abs. 1 bis 4 und der hiezu erlassenen Durchführungsbestimmungen sind, sofern die Tat nach anderen Gesetzen nicht einer strengeren Strafe unterliegt, von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 2 180 Euro zu ahnden.“
  * § 160 Abs 2 Satz 1: „Verwaltungsübertretungen nach Abs. 1 sind nur zu verfolgen und zu bestrafen, wenn im Falle“
  * § 160 Abs 2 Z 1: „des § 55 Abs. 3 der Wahlvorstand,“
  * § 160 Abs 2 Z 2: „der §§ 15, 89 Z 3, 99 Abs. 3, 4 und 5, 103, 104 Abs. 1 und 117 Abs. 1 bis 4 der Betriebsrat,“
  * § 160 Abs 2 Z 3: „des § 108 Abs. 3 oder des § 109 Abs. 1 Z 1a und Abs. 1a das gemäß § 113 zuständige Organ der Arbeitnehmerschaft und,“
  * § 160 Abs 2 Z 4: „des § 115 Abs. 4 der Betriebsinhaber“
  * § 160 Abs 2 Schlussteil: „binnen sechs Wochen ab Kenntnis von der Übertretung und der Person des Täters, bei der zuständigen Bezirksverwaltungsbehörde einen Strafantrag stellt (Privatankläger).“
  * § 160 Abs 3: „Auf das Strafverfahren ist § 56 Abs. 2 bis 4 des Verwaltungsstrafgesetzes 1991, BGBl. Nr. 52, anzuwenden.“
* **§ 161 ArbVG:**
  * § 161 Abs 1 Satz 1: „Der Bundesminister für soziale Verwaltung hat durch Verordnung insbesondere näher zu regeln:“
  * § 161 Abs 1 Z 1: „die Vorbereitung und Durchführung der Wahl zum Betriebsrat, Zentralbetriebsrat und Jugendvertrauensrat;“
  * § 161 Abs 1 Z 2: „die Bestellung und Tätigkeit von Wahlkommissionen und Wahlzeugen;“
  * § 161 Abs 1 Z 3: „die Geschäftsführung der Betriebs(Gruppen-, Betriebshaupt)versammlung, des Betriebsrates, des Betriebsausschusses, der Betriebsräteversammlung, des Zentralbetriebsrates, der Jugendversammlung und des Jugendvertrauensrates;“
  * § 161 Abs 1 Z 4: „Die Errichtung, Verschmelzung, Trennung, Auflösung und Verwaltung des Betriebsrats(Zentralbetriebsrats)fonds, die Revision seiner Gebarung sowie Rechte und Pflichten der Revisionsorgane;“
  * § 161 Abs 1 Z 5: „die Wahl der Rechnungsprüfer und ihre Geschäftsführung;“
  * § 161 Abs 1 Z 6: „die Geschäftsführung des Bundeseinigungsamtes;“
  * § 161 Abs 1 Z 7: „im Einvernehmen mit dem Bundesminister für Justiz die Errichtung und Geschäftsführung der Schlichtungsstellen.“
  * § 161 Abs 2: „Der Bundeskanzler hat im Einvernehmen mit dem Bundesminister für soziale Verwaltung die Berufung der Mitglieder, die Zusammensetzung und die Geschäftsführung der Staatlichen Wirtschaftskommission beim Bundeskanzleramt durch Verordnung näher zu regeln.“
  * § 161 Abs 3: „Der Bundesminister für Verkehr hat im Einvernehmen mit dem Bundesminister für soziale Verwaltung die Berufung der Mitglieder, die Zusammensetzung und die Geschäftsführung der Staatlichen Wirtschaftskommission beim Bundesministerium für Verkehr durch Verordnung näher zu regeln.“
  * § 161 Abs 4: „Der Bundesminister für Handel, Gewerbe und Industrie hat im Einvernehmen mit dem Bundesminister für soziale Verwaltung die Berufung der Mitglieder, die Zusammensetzung und die Geschäftsführung der Staatlichen Wirtschaftskommission beim Bundesministerium für Handel, Gewerbe und Industrie durch Verordnung näher zu regeln.“
* **§ 162 ArbVG:**
  * § 162 Abs 1 Satz 1: „Mit dem Inkrafttreten dieses Bundesgesetzes verlieren“
  * § 162 Abs 1 Z 1: „§ 200 Allgemeines Berggesetz, RGBGl. Nr. 146/1854;“
  * § 162 Abs 1 Z 2: „das Kollektivvertragsgesetz, BGBl. Nr. 76/1947;“
  * § 162 Abs 1 Z 3: „das Betriebsrätegesetz, BGBl. Nr. 97/1947;“
  * § 162 Abs 1 Z 4: „das Mindestlohntarifgesetz, BGBl. Nr. 156/1951;“
  * § 162 Abs 1 Z 5: „§ 17 Abs. 2 und 3 Berufsausbildungsgesetz, BGBl. Nr. 142/1969;“
  * § 162 Abs 1 Z 6: „das Jugendvertrauensrätegesetz, BGBl. Nr. 287/1972;“
  * § 162 Abs 1 Schlussteil: „in der bis zum Inkrafttreten dieses Bundesgesetzes geltenden Fassung ihre Wirksamkeit.“
  * § 162 Abs 2: „Soweit in anderen Bundesgesetzen auf die durch dieses Bundesgesetz aufgehobenen Vorschriften verwiesen wird, treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 163 ArbVG:**
  * § 163 Abs 1: „Für Dienststellen im Sinne des Bundes-Personalvertretungsgesetzes, BGBl. Nr. 133/1967, die bis zum Zeitpunkt des Inkrafttretens dieses Bundesgesetzes unter den Geltungsbereich des Artikels III des Kollektivvertragsgesetzes, BGBl. Nr. 76/1947, fallen, bleibt dieser weiter in Kraft.“
  * § 163 Abs 2 Satz 1: „Für nicht land- und forstwirtschaftliche Betriebe, die von einer Gemeinde unmittelbar geführt werden (Regiebetriebe), bleibt das Betriebsrätegesetz, BGBl. Nr. 97/1947, bis zum 30. Juni 1976 in Kraft.“
  * § 163 Abs 2 Satz 2: „Bis zu diesem Zeitpunkt sind die Bestimmungen des II.“
  * § 163 Abs 2 Satz 3: „Teiles auf solche Betriebe nicht anzuwenden.“
* **§ 164 ArbVG:**
  * § 164 Abs 1: „Der Bestand und die Wirksamkeit der im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes geltenden Kollektivverträge, Satzungen, Mindestlohntarife und Lehrlingseinkommen werden durch das Inkrafttreten dieses Bundesgesetzes nicht berührt.“
  * § 164 Abs 2 Satz 1: „Die innerhalb des Geltungsbereiches des II.“
  * § 164 Abs 2 Satz 2: „Teiles dieses Bundesgesetzes im Zeitpunkt seines Inkrafttretens geltenden Arbeitsordnungen und Betriebsvereinbarungen bleiben in ihrem gesamten Regelungsumfang mit den bisherigen Rechtswirkungen so lange und insoweit aufrecht, als sie nicht durch Betriebsvereinbarungen im Sinne des 5. Hauptstückes des I. Teiles dieses Bundesgesetzes ersetzt oder aufgehoben werden.“
  * § 164 Abs 2 Satz 3: „Dies gilt sinngemäß auch für Dienstordnungen nach § 200 Allgemeines Berggesetz, RGBl. Nr. 146/1854.“
  * § 164 Abs 2 Satz 4: „Sofern zwischen Betriebsrat und Betriebsinhaber eine Einigung über die Aufhebung einer Arbeitsordnung (Dienstordnung) nicht zustande kommt, kann diese über Antrag des Betriebsinhabers oder des Betriebsrates von der Schlichtungsstelle aufgehoben werden.“
  * § 164 Abs 2 Satz 5: „§ 146 Abs. 2 ist sinngemäß anzuwenden.“
  * § 164 Abs 3: „Die auf Grund des § 45 des Kollektivvertragsgesetzes in Geltung stehenden Tarifordnungen werden durch das Inkrafttreten dieses Bundesgesetzes in ihrer Rechtswirksamkeit nicht berührt.“
* **§ 165 ArbVG:**
  * § 165: „Eine im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bereits zuerkannte Kollektivvertragsfähigkeit von auf freiwilliger Mitgliedschaft beruhenden Berufsvereinigungen der Arbeitgeber und der Arbeitnehmer bleibt so lange aufrecht, als nicht auf Grund der Bestimmungen des I. Teiles dieses Bundesgesetzes eine gegenteilige Entscheidung erfolgt.“
* **§ 170 ArbVG:**
  * § 170 Abs 1: „Die Tätigkeitsdauer von Organen der betrieblichen Interessenvertretung nach diesem Gesetz sowie der Behindertenvertrauenspersonen nach § 22a BEinstG, die im Zeitraum von 16. März 2020 bis 31. Oktober 2020 endet, verlängert sich bis zur Konstituierung eines entsprechenden Organs der betrieblichen Interessenvertretung, das nach dem 31. Oktober 2020 unter Einhaltung der dafür vorgesehenen Fristen gewählt worden ist.“
  * § 170 Abs 2: „Der Fortlauf einer am 16. März 2020 laufenden oder nach diesem Tag zu laufen beginnenden Frist nach §§ 105 Abs. 4 oder 107 wird bis 30. April 2020 gehemmt.“
  * § 170 Abs 3: „Betriebsvereinbarungen nach § 97 Abs. 1 Z 13 in Zusammenhang mit der Corona-Kurzarbeit können auch Regelungen zum Verbrauch des Urlaubs, ausgenommen Urlaub aus dem laufenden Urlaubsjahr, und von Zeitguthaben treffen.“
  * § 170 Abs 4: „Die Regelungen der Abs. 1 bis 3 gelten sinngemäß für Arbeitnehmer, die den Landarbeitsordnungen der Bundesländer und in Vorarlberg dem Land- und Forstarbeitsgesetz sowie dem Land- und Forstarbeiter-Dienstrechtsgesetz BGBl. Nr. 280/1980 unterliegen, die zum Zeitpunkt des Gesetzes in Kraft sind.“

## Rechtsprechung

Abfragen des RIS vom 26. Dezember 2026. Zu § 170 im Volltext der Justiz (‚§ 170 ArbVG Tätigkeitsdauer‘, ‚§ 170 Abs 2 ArbVG Hemmung Anfechtungsfrist‘) und zu
‚§ 160 ArbVG Privatankläger‘ 0 Treffer. VfGH nicht abgefragt.

* **VwGH 93/02/0240** (`AT:VWGH:1994:1993020240.X01`; 93/02/0240; 1994-11-25): »Die Regelung des § 160 Abs 2 ArbVG normiert für die in § 160 Abs 1 ArbVG genannten Übertretungen eine Ausnahme vom Grundsatz der Amtswegigkeit der Strafverfolgung. Demnach sind die Straftaten nur zu verfolgen und zu bestrafen, wenn der PrivatanklageBERECHTIGTE innerhalb von sechs Wochen ab Kenntnis von der Übertretung und der Person des Täters bei der zuständigen Bezirksverwaltungsbehörde einen Strafantrag stellt.« (§ 160 Abs 2: Ausnahme von der Amtswegigkeit, Antrag binnen sechs Wochen.)
* **VwGH 2167/78** (`AT:VWGH:1979:1978002167.X01`; 2167/78; 1979-11-09): »Ausführungen zur subjektiven Tatseite der Verwaltungsübertretungen nach § 99 Abs 3 und Abs 4 ArbVG.« (§ 99 Abs 3 und 4: subjektive Tatseite; das Modell prüft kein Verschulden.)
* **RS0101804** (`ECLI:AT:OGH0002:1996:RS0101804`; 9ObA2023/96g; 9ObA2099/96h; 8ObA52/03k; 2004-06-24): »Die Weitergeltung von vor dem 1.7.1974 abgeschlossenen Betriebsvereinbarungen hat zur Voraussetzung, daß es sich dabei um nach dem BRG zulässige Betriebsvereinbarungen handelt. Es bestand keine Kompetenz des Betriebsinhabers und des Betriebsrats, eine Betriebsvereinbarung betreffend Betriebspensionen abzuschließen.« (§ 164 Abs 2: nur nach dem Betriebsrätegesetz zulässige Betriebsvereinbarungen gelten weiter.)
* **RS0114019** (`ECLI:AT:OGH0002:2000:RS0114019`; 9ObA166/00b; 2000-07-12): »Das an die Stelle des KollVG tretende ArbVG normiert in § 164 Abs 3 eine Perpetuierung der Rechtswirksamkeit der nach § 45 KollVG noch in Kraft stehenden Tarifordnungen. Eine derart weiter geltende Tarifordnung kann durch einen Kollektivvertrag ersetzt werden könne. Daraus ist zu folgern, dass auf die in solchen Tarifordnungen enthaltenen Verfallsbestimmungen kann die Rechtsprechung zu kollektivvertraglichen Verfallsklauseln herangezogen werden (§ 48 ASGG) (Hier: 2-monatige Verfallsfrist des § 10 I. der TO zur Geltendmachung von Überstundenzuschlägen nicht sittenwidrig).« (§ 164 Abs 3: Tarifordnungen bleiben wirksam und können durch Kollektivvertrag ersetzt werden.)
* **RS0051216** (`ECLI:AT:OGH0002:1978:RS0051216`; 4Ob159/77; 1978-01-17): »Die Arbeitsordnung der österreichischen Casino GmbH 1960 ist weiterhin in Kraft.« (§ 164 Abs 2: Beispiel einer weitergeltenden Arbeitsordnung.)
* **RS0051126** (`ECLI:AT:OGH0002:1994:RS0051126`; 9ObA801/94; 9ObA803/94; 9ObA222/98g; 9ObA215/99d; 9ObA332/99k; 9ObA238/02v; 8ObA45/03f; 8ObA131/04d; 8ObA76/05t; 9ObA168/05d; 8ObA20/06h; 9ObA52/07y; 9ObA117/11p; 8ObA17/12a; 8ObA14/13m; 8ObA76/14f; 9ObA145/14k; 9ObA148/14a; 9ObA147/14d; 9ObA157/14z; 9ObA63/15b; 8ObA17/17h; 9ObA44/19i; 2019-06-25): »Der Österreichische Gewerkschaftsbund ist eine kollektivvertragsfähige Körperschaft der Arbeitnehmer im Sinne des § 4 Abs 2 ArbVG. Die Kollektivvertragsfähigkeit wurde ihm vom Obereinigungsamt im Jahre 1957 zuerkannt; diese Zuerkennung gilt gemäß § 165 ArbVG auch nach dem Inkrafttreten des Arbeitsverfassungsgesetzes weiter.« (§ 165: Kollektivvertragsfähigkeit des ÖGB.)

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Nachfolgewahl zwischen 1. November und 31. Dezember 2020 (§ 170 Abs 1):** Der Zeitraum wurde bis 31. Dezember verlängert; ob auch die Schwelle für die
  Nachfolgewahl (‚nach dem 31. Oktober 2020‘) mitrückt, ist nicht gesagt (offen).
* **Postlauf beim Strafantrag (§ 160 Abs 2):** Ob die Sechswochenfrist durch Aufgabe zur Post gewahrt ist, sagt § 160 nicht; das Modell rechnet den Tag des
  Einlangens.

## Befunde

* **Befund:** Die Anfechtungsfrist des § 105 Abs 4 war vom 16. März bis 30. April 2020 gehemmt; für Zugang am 1. April 2020 endet die Zweiwochenfrist am 14. Mai 2020
  (`arbvg_covid_anfechtungsfrist`).
* **Befund:** Eine Verwaltungsübertretung nach § 160 Abs 1 wird nur auf Antrag eines Privatanklägers verfolgt, je nach Vorschrift eines anderen (`arbvg_strafantrag_berechtigte`).

## Annahmen

* Die Kalender der freien Tage (§ 33 Abs 2 AVG) gibt der Aufrufer.
* Ob eine strengere Strafnorm eines anderen Gesetzes greift, ist eine Wertung.

## Nicht modelliert

* §§ 161 (Verordnungsermächtigungen), 162 (Außerkrafttreten) und 170 Abs 4 (Landarbeit).
* § 163 Abs 2: Regiebetriebe bis 30. Juni 1976 (abgelaufen).
* Verwaltungsstrafverfahren (§ 56 Abs 2 bis 4 VStG, § 160 Abs 3) und Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 160 bis 165, 170 ArbVG (Strafen, Privatanklage, Weitergeltung, COVID-19), VwGH 93/02/0240 | `arbvg_strafantrag_berechtigte`, `arbvg_strafantrag_frist`, `arbvg_covid_taetigkeitsdauer`, `arbvg_covid_anfechtungsfrist`

namespace AustrianLawLean.ArbVG.Strafbestimmungen160

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 fristEndeWochen fristEndeMonate tagNr)

/-! ## Strafen und Privatanklage (§ 160) -/

/-- Die Übertretungen des § 160 Abs 1, nach der verletzten Vorschrift. -/
inductive Uebertretung where
  | p15
  | p55Abs3
  | p89Z3
  | p99Abs3bis5
  | p103
  | p104Abs1
  | p108Abs3
  | p109
  | p115Abs4
  | p117
  deriving DecidableEq, Repr

/-- Privatankläger im Strafverfahren. -/
inductive Privatanklaeger where
  | wahlvorstand
  | betriebsrat
  | organNachParagraph113
  | betriebsinhaber
  deriving DecidableEq, Repr

/-- **Wer den Strafantrag stellen kann (§ 160 Abs 2).**
    @key 10008329/p160/abs2/satz1
    @key 10008329/p160/abs2/z1
    @key 10008329/p160/abs2/z2
    @key 10008329/p160/abs2/z3
    @key 10008329/p160/abs2/z4
    @key 10008329/p160/abs2/s1 -/
def arbvgPrivatanklaeger : Uebertretung → Privatanklaeger
  | .p55Abs3 => .wahlvorstand
  | .p15 | .p89Z3 | .p99Abs3bis5 | .p103 | .p104Abs1 | .p117 => .betriebsrat
  | .p108Abs3 | .p109 => .organNachParagraph113
  | .p115Abs4 => .betriebsinhaber

/-- Höchststrafe in Cent. -/
def hoechststrafeCent : Nat := 218000

/-- **Höchststrafe der Bezirksverwaltungsbehörde (§ 160 Abs 1):** bis 2 180 Euro, außer die Tat unterliegt nach anderen Gesetzen einer strengeren Strafe (dann
    gilt jenes Gesetz; `none`). Ist das offen, ist auch der Rahmen nicht bestimmt (`none`).
    @key 10008329/p160/abs1 -/
def arbvgStrafrahmenCent (strengerAnderswo : Wertung) : Option Nat :=
  match strengerAnderswo with
  | nein => some hoechststrafeCent
  | _ => none

/-- Kenntnis von Übertretung und Täter. -/
structure Kenntnis where
  uebertretung : Datum
  taeter : Datum

/-- **Ende der Antragsfrist (§ 160 Abs 2 Schlussteil):** sechs Wochen ab Kenntnis von der Übertretung und der Person des Täters; maßgebend ist die spätere
    Kenntnis (§§ 32, 33 AVG, § 169).
    @key 10008329/p160/abs2/s1 -/
def arbvgStrafantragFristEnde (k : Kalender) (w : Kenntnis) : Datum :=
  let beginn := if Datum.le w.uebertretung w.taeter then w.taeter else w.uebertretung
  Datum.ofTag (fristEndeWochen k beginn.toTag 6)

/-- **Verfolgbarkeit:** nur mit fristgerechtem Antrag des zuständigen Privatanklägers. `antrag` ist der Tag des Einlangens, `durch` der Antragsteller.
    @key 10008329/p160/abs2/satz1
    @nicht-modelliert 10008329/p160/abs3: Anwendung von § 56 Abs 2 bis 4 VStG -/
def arbvgVerfolgbar (k : Kalender) (w : Kenntnis) (ue : Uebertretung) (durch : Privatanklaeger) (antrag : Option Datum) : Bool :=
  match antrag with
  | none => false
  | some a => durch == arbvgPrivatanklaeger ue && Datum.le a (arbvgStrafantragFristEnde k w)

/-! ## Verordnungsermächtigungen und Übergang (§§ 161 bis 165)

@nicht-modelliert 10008329/p161/abs1/satz1: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z1: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z2: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z3: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z4: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z5: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z6: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs1/z7: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs2: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs3: Verordnungsermächtigung
@nicht-modelliert 10008329/p161/abs4: Verordnungsermächtigung
@nicht-modelliert 10008329/p162/abs1/satz1: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z1: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z2: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z3: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z4: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z5: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/z6: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs1/s1: Außerkrafttreten 1974
@nicht-modelliert 10008329/p162/abs2: Verweisungsregel ohne eigene Rechtsfolge im Modell
@nicht-modelliert 10008329/p163/abs2/satz1: Regiebetriebe bis 30. Juni 1976, abgelaufen
@nicht-modelliert 10008329/p163/abs2/satz2: abgelaufen
@nicht-modelliert 10008329/p163/abs2/satz3: abgelaufen -/

/-- **Kollektivvertragsgesetz Art III (§ 163 Abs 1):** bleibt für Dienststellen nach dem Bundes-Personalvertretungsgesetz in Kraft, die 1974 darunter fielen.
    @key 10008329/p163/abs1 -/
def arbvgKvgArt3Weiter (dienststellePvg fielUnterArt3 : Bool) : Bool := dienststellePvg && fielUnterArt3

/-- Alte Rechtsakte, deren Weitergeltung § 164 regelt. -/
inductive Altakt where
  | kollektivvertragSatzungTarifLehrlingseinkommen
  | arbeitsordnung
  | betriebsvereinbarung
  | tarifordnung
  deriving DecidableEq, Repr

/-- **Weitergeltung (§ 164 Abs 1 bis 3):** Die 1974 geltenden Akte gelten weiter; Arbeitsordnungen und Betriebsvereinbarungen nur, soweit sie nicht durch
    Betriebsvereinbarung ersetzt oder aufgehoben wurden.
    @key 10008329/p164/abs1
    @key 10008329/p164/abs2/satz1
    @key 10008329/p164/abs2/satz2
    @key 10008329/p164/abs3 -/
def arbvgAltaktGilt (a : Altakt) (durchBvErsetzt : Bool) : Bool :=
  match a with
  | .arbeitsordnung | .betriebsvereinbarung => !durchBvErsetzt
  | _ => true

/-- **Aufhebung einer alten Arbeitsordnung durch die Schlichtungsstelle (§ 164 Abs 2 Satz 3):** ohne Einigung auf Antrag des Betriebsinhabers oder des
    Betriebsrates (‚kann‘).
    @key 10008329/p164/abs2/satz3
    @key 10008329/p164/abs2/satz4
    @key 10008329/p164/abs2/satz5 -/
def arbvgArbeitsordnungAufhebbar (einigung antrag : Bool) : Bool := !einigung && antrag

/-- **Kollektivvertragsfähigkeit (§ 165):** eine 1974 zuerkannte bleibt, bis gegenteilig entschieden wird.
    @key 10008329/p165/t1 -/
def arbvgKvFaehigkeitAlt (zuerkanntVor1974 gegenteilEntschieden : Bool) : Bool := zuerkanntVor1974 && !gegenteilEntschieden

/-! ## COVID-19 (§ 170) -/

/-- Ende der Tätigkeitsdauer eines Organs (§ 170 Abs 1). -/
inductive Taetigkeitsende where
  | regulaer (d : Datum)
  /-- Verlängert bis zur Konstituierung des Nachfolgers. -/
  | bisKonstituierung (d : Datum)
  | offen
  deriving DecidableEq, Repr

/-- Die Nachfolgewahl. -/
structure Nachfolge where
  /-- Tag der Wahl. -/
  wahl : Datum
  konstituierung : Datum
  fristenEingehalten : Bool

/-- **Verlängerung (§ 170 Abs 1, BGBl II Nr. 460/2020):** endet die Dauer vom 16. März bis 31. Dezember 2020, läuft sie bis zur Konstituierung eines nach dem
    31. Oktober 2020 unter Einhaltung der Fristen gewählten Organs. Wahl bis 31. Oktober oder nicht fristgerecht: offen; Wahl vom 1. November bis 31. Dezember
    2020: offen; ohne Nachfolge: offen.
    @key 10008329/p170/abs1 -/
def arbvgCovidEnde (ende : Datum) (n : Option Nachfolge) : Taetigkeitsende :=
  if Datum.lt ende ⟨2020, 3, 16⟩ || Datum.lt ⟨2020, 12, 31⟩ ende then .regulaer ende
  else match n with
    | none => .offen
    | some x =>
      if !x.fristenEingehalten || Datum.le x.wahl ⟨2020, 12, 31⟩ then .offen else .bisKonstituierung x.konstituierung

/-- Was eine Kurzarbeits-Betriebsvereinbarung zum Verbrauch regeln darf. -/
inductive Verbrauch where
  | urlaubAusVorjahren
  | urlaubLaufendesJahr
  | zeitguthaben
  deriving DecidableEq, Repr

/-- **Corona-Kurzarbeit (§ 170 Abs 3):** Betriebsvereinbarungen nach § 97 Abs 1 Z 13 dürfen den Verbrauch von Urlaub und Zeitguthaben regeln, ausgenommen Urlaub aus
    dem laufenden Urlaubsjahr.
    @key 10008329/p170/abs3
    @nicht-modelliert 10008329/p170/abs4: Landarbeit, sinngemäße Anwendung -/
def arbvgKurzarbeitBvDarf : Verbrauch → Bool
  | .urlaubLaufendesJahr => false
  | _ => true

/-! ## Sätze -/

/-- **Satz (Privatankläger):** nach der verletzten Vorschrift. -/
theorem arbvg_strafantrag_berechtigte :
    arbvgPrivatanklaeger .p55Abs3 = .wahlvorstand ∧ arbvgPrivatanklaeger .p15 = .betriebsrat ∧ arbvgPrivatanklaeger .p89Z3 = .betriebsrat ∧
    arbvgPrivatanklaeger .p99Abs3bis5 = .betriebsrat ∧ arbvgPrivatanklaeger .p103 = .betriebsrat ∧ arbvgPrivatanklaeger .p104Abs1 = .betriebsrat ∧
    arbvgPrivatanklaeger .p117 = .betriebsrat ∧ arbvgPrivatanklaeger .p108Abs3 = .organNachParagraph113 ∧
    arbvgPrivatanklaeger .p109 = .organNachParagraph113 ∧ arbvgPrivatanklaeger .p115Abs4 = .betriebsinhaber ∧
    arbvgStrafrahmenCent nein = some 218000 ∧ arbvgStrafrahmenCent ja = none ∧ arbvgStrafrahmenCent offen = none := by decide

/-- **Satz (Antragsfrist):** Übertretung bekannt am 2. März 2026, Täter am 9. März: sechs Wochen ab 9. März enden am 20. April; am 20. fristgerecht, am 21. nicht;
    ohne Antrag oder vom falschen Antragsteller keine Verfolgung. -/
theorem arbvg_strafantrag_frist :
    arbvgStrafantragFristEnde kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ = ⟨2026, 4, 20⟩ ∧
    arbvgStrafantragFristEnde kalender2026 ⟨⟨2026, 3, 9⟩, ⟨2026, 3, 2⟩⟩ = ⟨2026, 4, 20⟩ ∧
    arbvgVerfolgbar kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ .p99Abs3bis5 .betriebsrat (some ⟨2026, 4, 20⟩) = true ∧
    arbvgVerfolgbar kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ .p99Abs3bis5 .betriebsrat (some ⟨2026, 4, 21⟩) = false ∧
    arbvgVerfolgbar kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ .p99Abs3bis5 .wahlvorstand (some ⟨2026, 4, 1⟩) = false ∧
    arbvgVerfolgbar kalender2026 ⟨⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩⟩ .p55Abs3 .wahlvorstand none = false := by decide +kernel

/-- **Satz (Übergangsrecht):** KVG Art III nur für PVG-Dienststellen; alte Arbeitsordnungen bis zur Ersetzung; Aufhebung nur ohne Einigung und auf Antrag;
    Kollektivvertragsfähigkeit bis zur gegenteiligen Entscheidung. -/
theorem arbvg_uebergang_faelle :
    arbvgKvgArt3Weiter true true = true ∧ arbvgKvgArt3Weiter false true = false ∧ arbvgKvgArt3Weiter true false = false ∧
    arbvgAltaktGilt .arbeitsordnung true = false ∧ arbvgAltaktGilt .arbeitsordnung false = true ∧ arbvgAltaktGilt .betriebsvereinbarung true = false ∧
    arbvgAltaktGilt .tarifordnung true = true ∧ arbvgAltaktGilt .kollektivvertragSatzungTarifLehrlingseinkommen true = true ∧
    arbvgArbeitsordnungAufhebbar false true = true ∧ arbvgArbeitsordnungAufhebbar true true = false ∧ arbvgArbeitsordnungAufhebbar false false = false ∧
    arbvgKvFaehigkeitAlt true false = true ∧ arbvgKvFaehigkeitAlt true true = false ∧ arbvgKvFaehigkeitAlt false false = false := by decide

/-- **Satz (Tätigkeitsdauer 2020):** Ende am 15. März 2020 und am 1. Jänner 2021 regulär; am 16. März und 31. Dezember 2020 verlängert bis zur Konstituierung eines
    2021 gewählten Organs; Nachfolgewahl am 15. Dezember 2020: offen; ohne Wahl: offen. -/
theorem arbvg_covid_taetigkeitsdauer :
    arbvgCovidEnde ⟨2020, 3, 15⟩ none = .regulaer ⟨2020, 3, 15⟩ ∧ arbvgCovidEnde ⟨2021, 1, 1⟩ none = .regulaer ⟨2021, 1, 1⟩ ∧
    arbvgCovidEnde ⟨2020, 3, 16⟩ (some ⟨⟨2021, 1, 20⟩, ⟨2021, 2, 1⟩, true⟩) = .bisKonstituierung ⟨2021, 2, 1⟩ ∧
    arbvgCovidEnde ⟨2020, 12, 31⟩ (some ⟨⟨2021, 1, 20⟩, ⟨2021, 2, 1⟩, true⟩) = .bisKonstituierung ⟨2021, 2, 1⟩ ∧
    arbvgCovidEnde ⟨2020, 5, 1⟩ (some ⟨⟨2020, 12, 15⟩, ⟨2020, 12, 30⟩, true⟩) = .offen ∧
    arbvgCovidEnde ⟨2020, 5, 1⟩ (some ⟨⟨2021, 1, 20⟩, ⟨2021, 2, 1⟩, false⟩) = .offen ∧
    arbvgCovidEnde ⟨2020, 5, 1⟩ none = .offen ∧
    arbvgCovidEnde ⟨2020, 5, 1⟩ (some ⟨⟨2020, 12, 31⟩, ⟨2021, 1, 15⟩, true⟩) = .offen ∧
    arbvgCovidEnde ⟨2020, 5, 1⟩ (some ⟨⟨2021, 1, 1⟩, ⟨2021, 1, 15⟩, true⟩) = .bisKonstituierung ⟨2021, 1, 15⟩ ∧
    arbvgKurzarbeitBvDarf .urlaubLaufendesJahr = false ∧ arbvgKurzarbeitBvDarf .urlaubAusVorjahren = true ∧ arbvgKurzarbeitBvDarf .zeitguthaben = true := by
  decide +kernel

/-- Ausgewählte freie Tage 2020 (Feiertage und Karfreitag), für die Beispiele. -/
def beispielKalender2020 : Kalender where
  keineFeiertage := [tagNr 2020 4 10]
  freieTage := [tagNr 2020 4 10, tagNr 2020 4 13, tagNr 2020 5 1, tagNr 2020 5 21, tagNr 2020 6 1, tagNr 2020 6 11]

/-- **Satz (Hemmung der Anfechtungsfrist, § 170 Abs 2):** Die Funktion der Kündigungsverfahren rechnet sie ein: Beginn am 15. März 2020, eine Woche: Ende 7. Mai; Beginn
    am 1. März 2020, vier Wochen: 14. Mai; Beginn am 1. April 2020, zwei Wochen: 14. Mai; Beginn am 1. Mai 2020: ungehemmt 15. Mai.
    @key 10008329/p170/abs2 -/
theorem arbvg_covid_anfechtungsfrist :
    Kuendigungsverfahren.coronaFristEnde beispielKalender2020 ⟨2020, 3, 15⟩ 1 = some ⟨2020, 5, 7⟩ ∧
    Kuendigungsverfahren.coronaFristEnde beispielKalender2020 ⟨2020, 3, 1⟩ 4 = some ⟨2020, 5, 14⟩ ∧
    Kuendigungsverfahren.coronaFristEnde beispielKalender2020 ⟨2020, 4, 1⟩ 2 = some ⟨2020, 5, 14⟩ ∧
    Kuendigungsverfahren.coronaFristEnde beispielKalender2020 ⟨2020, 5, 1⟩ 2 = some ⟨2020, 5, 15⟩ := by decide +kernel

end AustrianLawLean.ArbVG.Strafbestimmungen160
