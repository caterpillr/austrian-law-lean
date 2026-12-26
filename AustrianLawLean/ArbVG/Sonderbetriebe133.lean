import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Sonderbetriebe: Theater, ORF, Verkehr, Land- und Forstwirtschaft, gemeinsam verwaltete Häuser (§§ 133 bis 134b ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 133 (`NOR40123107`), § 133a (`NOR40019473`), § 134 (`NOR40091857`), § 134a (`NOR12097117`), § 134b (`NOR12097118`).

Zitate:
* **§ 133 ArbVG:**
  * § 133 Abs 1 Satz 1: „Auf Theaterunternehmen im Sinne des § 1 Abs. 2 des Theaterarbeitsgesetzes (TAG), BGBl. I Nr. 100/2010, sind die Bestimmungen des II.“
  * § 133 Abs 1 Satz 2: „Teiles anzuwenden, soweit sich im folgenden nicht anderes ergibt.“
  * § 133 Abs 2 Satz 1: „Beschäftigt ein Theaterunternehmen mehr als 50 dem TAG unterliegende Arbeitnehmer, so sind für diese Personen getrennte Betriebsräte des darstellenden und des nichtdarstellenden Personals zu wählen, wenn jede dieser Gruppen mindestens 20 Arbeitnehmer umfaßt.“
  * § 133 Abs 2 Satz 2: „Innerhalb dieser Gruppen sind die Bestimmungen über getrennte Betriebsräte der Arbeiter und Angestellten nicht anzuwenden.“
  * § 133 Abs 2 Satz 3: „In Betrieben, in denen getrennte Betriebsräte des darstellenden und des nichtdarstellenden Personals bestehen, bilden diese mit den sonst im Betrieb bestehenden Betriebsräten den Betriebsausschuß; die §§ 76 und 77 sind sinngemäß anzuwenden.“
  * § 133 Abs 3 Satz 1: „In Betrieben, in denen berufsüblich Arbeitsverhältnisse mit künstlerischem Personal jeweils nur auf bestimmte Dauer abgeschlossen werden, endet das Arbeitsverhältnis eines Betriebsratsmitgliedes, wenn es dem künstlerischen Personal angehört, ohne seine Zustimmung nicht vor Ablauf der Spielzeit, innerhalb der die Tätigkeitsdauer des Betriebsrates endet.“
  * § 133 Abs 3 Satz 2: „Die Bestimmungen der §§ 62, 64 sowie 120 bis 122 bleiben unberührt.“
  * § 133 Abs 4 Satz 1: „Werden Bühnenarbeitsverträge im Sinne des § 27 TAG nicht verlängert, so ist der Betriebsrat hiervon bis spätestens eine Woche vor Absendung der Benachrichtigung von der Nichtverlängerung zu verständigen.“
  * § 133 Abs 4 Satz 2: „Der/Die Theaterunternehmer/in hat auf Verlangen des Betriebsrates mit diesem innerhalb der Frist zur Stellungnahme über die Nichtverlängerung des Bühnenarbeitsvertrages zu beraten.“
  * § 133 Abs 4 Satz 3: „Eine vor Ablauf dieser Frist ausgesprochene Nichtverlängerung ist rechtsunwirksam, es sei denn, dass der Betriebsrat eine Stellungnahme bereits abgegeben hat.“
  * § 133 Abs 5: „§ 99 Abs. 2 und 3 sind auf die Einstellung von am Theater solistisch tätigen Mitgliedern sowie auf die Einstellung von Arbeitnehmern, die vorübergehend zu dem Zweck eingestellt werden, um den Ausfall einer Vorstellung zu verhindern, bezüglich der vorherigen Information und Beratung nicht anzuwenden.“
  * § 133 Abs 6 Satz 1: „Im übrigen sind in Theaterunternehmen die Bestimmungen der §§ 40 Abs. 4, 78 bis 88 und 110 bis 112 nicht anzuwenden.“
  * § 133 Abs 6 Satz 2: „§ 109 Abs. 3 zweiter Satz ist nur insoweit anzuwenden, als es sich um Betriebsänderungen im Sinne des § 109 Abs. 1 Z 5 und 6 handelt und hiedurch künstlerische Belange nicht betroffen werden.“
* **§ 133a ArbVG:**
  * § 133a Satz 1: „In Betrieben des Österreichischen Rundfunks, in denen Arbeitsverhältnisse mit journalistischen und programmgestaltenden Mitarbeitern gemäß § 32 Abs. 5 des ORF-Gesetzes jeweils nur auf bestimmte Dauer abgeschlossen werden, endet ein solches Arbeitsverhältnis eines Betriebsratsmitgliedes, das diesem Personenkreis angehört, ohne seine Zustimmung nicht vor Ablauf der Tätigkeitsdauer des Betriebsrates.“
  * § 133a Satz 2: „Die Bestimmungen der §§ 62, 64 sowie 120 bis 122 bleiben unberührt.“
* **§ 134 ArbVG:**
  * § 134 Abs 1 Satz 1: „Arbeitsstätten von“
  * § 134 Abs 1 Z 1: „Straßenbahn- und Obusunternehmungen im Sinne des § 5 Eisenbahngesetz 1957, BGBl. Nr. 60, mit Ausnahme jener in Städten mit mehr als 500.000 Einwohnern,“
  * § 134 Abs 1 Z 2: „Seilbahnunternehmen im Sinne des § 2 Seilbahngesetz 2003, BGBl. I Nr. 103,“
  * § 134 Abs 1 Z 3: „Kraftfahrlinienunternehmen im Sinne des § 1 Abs. 1 Kraftfahrliniengesetz (KfLG), BGBl. I Nr. 203/1999,“
  * § 134 Abs 1 Schlussteil Satz 1: „gelten in ihrer Gesamtheit als ein Betrieb im Sinne des § 34 Abs. 1; Arbeitsstätten solcher Unternehmungen, die neben einem Hauptbetrieb bestehen, gelten jedoch als Betrieb, wenn sie die Voraussetzungen des § 34 Abs. 1 erfüllen, vom Hauptbetrieb räumlich weit entfernt sind und hinsichtlich Aufgabenbereich und Organisation Eigenständigkeit besitzen.“
  * § 134 Abs 1 Schlussteil Satz 2: „§ 35 ist auf diese Arbeitsstätten nicht anzuwenden.“
  * § 134 Abs 2 Satz 1: „Arbeitsstätten von Schifffahrtsunternehmen im Sinne des Schifffahrtsgesetzes, BGBl. I Nr. 62/1997 sowie im Sinne der §§ 3 und 7 ff. des Seeschifffahrtsgesetzes, BGBl. Nr. 174/1981 (Schiffe, die die österreichische Flagge führen) gelten in ihrer Gesamtheit als ein Betrieb im Sinne des § 34 Abs. 1.“
  * § 134 Abs 2 Satz 2: „§ 35 ist auf diese Arbeitsstätten nicht anzuwenden.“
  * § 134 Abs 3 Satz 1: „Arbeitsstätten von Luftverkehrsunternehmen im Sinne der §§ 101 ff. des Luftfahrtgesetzes, BGBl. Nr. 253/1957, gelten in ihrer Gesamtheit als ein Betrieb im Sinne des § 34 Abs. 1.“
  * § 134 Abs 3 Satz 2: „§ 35 ist auf diese Arbeitsstätten nicht anzuwenden.“
  * § 134 Abs 4 Satz 1: „Senderanlagen von Unternehmen des Rundfunk- und Fernsehrundfunkverkehrs gelten nicht als Betriebe im Sinne des § 34 Abs. 1.“
  * § 134 Abs 4 Satz 2: „§ 35 ist auf sie nicht anzuwenden.“
  * § 134 Abs 5 Satz 1: „Beschäftigt ein Schiffahrts- oder Flugunternehmen dauernd mindestens fünf Arbeitnehmer ganz oder überwiegend im Schiffs- oder Flugdienst, so kann für diese Arbeitnehmergruppe ein eigener Betriebsrat gewählt werden.“
  * § 134 Abs 5 Satz 2: „In diesem Falle sind innerhalb dieser Gruppe die Bestimmungen über getrennte Betriebsräte der Arbeiter und der Angestellten nicht anzuwenden.“
  * § 134 Abs 5 Satz 3: „In Betrieben, in denen ein Betriebsrat für die im Schiffs- und Flugdienst beschäftigten Arbeitnehmer besteht, bildet er mit den sonst im Betrieb bestehenden Betriebsräten den Betriebsausschuß; die §§ 76 und 77 sind sinngemäß anzuwenden.“
* **§ 134a ArbVG:**
  * § 134a Abs 1 Satz 1: „Auf land- und forstwirtschaftliche Betriebe des Bundes, der Länder, der Gemeindeverbände und der Gemeinden sind die Bestimmungen des II.“
  * § 134a Abs 1 Satz 2: „Teiles dieses Bundesgesetzes anzuwenden, soweit im folgenden nicht anderes bestimmt wird.“
  * § 134a Abs 2: „§ 35 Abs. 1 findet mit der Maßgabe Anwendung, daß Arbeitsstätten, in denen dauernd mehr als 10 Arbeitnehmer beschäftigt sind, einem selbständigen Betrieb gleichgestellt werden können.“
  * § 134a Abs 3: „§ 85 Abs. 1 findet mit der Maßgabe Anwendung, daß die Zentralbetriebsratsumlage höchstens 30 Prozent der Betriebsratsumlage betragen darf.“
  * § 134a Abs 4: „§ 97 Abs. 3 findet mit der Maßgabe Anwendung, daß die Bestimmung des § 97 Abs. 1 Z 7 in Betrieben, in denen dauernd nicht mehr als 35 Arbeitnehmer beschäftigt werden, nicht anzuwenden ist.“
  * § 134a Abs 5: „Sind die Betriebe eines land- und forstwirtschaftlichen Unternehmens des Bundes auf mehrere Bundesländer verteilt, so findet § 117 Abs. 3 mit der Maßgabe Anwendung, daß für jedes Bundesland, in dem die Zahl der in den Betrieben dieses Unternehmens beschäftigten Arbeitnehmer 400 übersteigt, auf Antrag des Zentralbetriebsrates ein Mitglied desselben oder ein Betriebsratsmitglied aus einem dieser Betriebe unter Fortzahlung des Entgelts von der Arbeitsleistung freizustellen ist.“
* **§ 134b ArbVG:**
  * § 134b Abs 1 Satz 1: „Werden Häuser eines Hauseigentümers gemeinsam verwaltet, so bilden diese Häuser einen Betrieb im Sinne des § 34 Abs. 1.“
  * § 134b Abs 1 Satz 2: „Die vom Hauseigentümer in diesen Häusern beschäftigten Hausbesorger sowie die für diese Häuser beschäftigten Hausbetreuer sind im Sinne des § 36 Arbeitnehmer dieses Betriebes.“
  * § 134b Abs 1 Satz 3: „Werden in diesem Betrieb dauernd mindestens 20 Hausbesorger und Hausbetreuer beschäftigt, so ist von diesen ein eigener Betriebsrat zu errichten.“
  * § 134b Abs 1 Satz 4: „Hinsichtlich der Hausbetreuer bleibt § 40 unberührt.“
  * § 134b Abs 2 Satz 1: „Die sich aus der Bestellung eines Betriebsrates ergebenden Kosten treffen alle Häuser im Sinne des Abs. 1 zu gleichen Teilen.“
  * § 134b Abs 2 Satz 2: „Diese Kosten gelten als Beitrag für die Hausbesorgerarbeiten gemäß § 23 des Mietrechtsgesetzes, BGBl. Nr. 520/1981.“

## Rechtsprechung

Abfragen des RIS (Justiz) vom 26. Dezember 2026. VwGH und VfGH nicht abgefragt.

* **RS0131798** (`ECLI:AT:OGH0002:2017:RS0131798`; 9ObA107/17a; 2017-10-30): »Den im Bundestheaterorganisationsgesetz genannten Bühnen kommt aufgrund ihrer leitenden Bedeutung für das österreichische Kulturleben eine Sonderstellung zu, die auch in künstlerischer Hinsicht mit einem umfassenden gesetzlichen Auftrag zur Führung der Bühnen einhergeht. Nach dem Willen des Gesetzgebers war in diesem Zusammenhang auch eine Besserstellung der Arbeitnehmervertretung im Vergleich zu sonstigen Theaterunternehmen beabsichtigt. Eine Gleichheitswidrigkeit wird nicht dadurch begründet, dass künstlerische Einrichtungen, die keine Theaterunternehmen sind, keinen wie immer gearteten Tendenzschutz aufweisen, hingegen auch völlig unkünstlerische Theaterunternehmen den Tendenzschutz genießen, weil es dem Gesetzgeber freisteht, bei Prüfung von Unterschieden im Tatsächlichen von einer durchschnittlichen Betrachtung auszugehen und auf den Regelfall abzustellen. Eine analoge Anwendung des § 22 Abs 2 BThOG auf andere Theaterunternehmen kommt nicht in Frage.« (§ 133 Abs 6: Tendenzschutz der Theaterunternehmen, mit der Sonderstellung der Bundestheater; das Modell rechnet nur die Ausnahmen des ArbVG für alle Theaterunternehmen.)
* **RS0107919** (`ECLI:AT:OGH0002:1997:RS0107919`; 9ObA77/97g; 1997-05-28): »Eine Derogation des § 133 Abs 3 ArbVG durch § 2 a Abs 3, 4 BThPG liegt nicht vor, weil diese Gesetzesbestimmungen weder im Verhältnis Generaltatbestand zu Spezialtatbestand stehen noch widersprechende Rechtssätze enthalten.« (§ 133 Abs 3: keine Derogation durch das Bundestheaterpensionsgesetz.)
* **RS0107920** (`ECLI:AT:OGH0002:1997:RS0107920`; 9ObA77/97g; 1997-05-28): »Wurde mit einer Schauspielerin des Burgtheaters, die auch gleichzeitig dem Betriebsrat des künstlerischen Personals angehört, im Sinne des § 2a Abs 4 BThPG über die Altersgrenze von fünfundsechzig Jahren hinaus eine Verlängerung des Dienstverhältnisses für einen bestimmten Zeitraum, der aber kürzer ist als die Tätigkeitsdauer des Betriebsrates, vereinbart, endet trotzdem das Dienstverhältnis nach Ablauf dieses Zeitraumes, wenn des Bundesministerium für Finanzen einer weiteren Verlängerung nicht mehr zustimmt.« (§ 133 Abs 3 und § 2a Abs 4 BThPG: Sonderfall des Bundesgesetzes; nicht modelliert.)
* **RS0050985** (`ECLI:AT:OGH0002:1977:RS0050985`; 4Ob97/77; 1977-09-06): »Das ArbVG ist hinsichtlich der Betriebsverfassung gegenüber dem SchSpG das jüngere Gesetz und verfolgt eindeutig, den Zweck, die Fragen, welche die Betriebsverfassung betreffen, umfassend und abschließend zu regeln, sodaß besondere Sonderregelungen als aufgehoben angesehen werden müssen, soweit sie nicht ausdrücklich aufrecht erhalten worden sind.« (Betriebsverfassung im Theater: ArbVG verdrängt ältere Sonderregelungen; Kontext zu Abs 1.)
* **RS0124962** (`ECLI:AT:OGH0002:2009:RS0124962`; 9ObA155/08x; 9ObA29/24s; 2024-10-23): »Ist ein einheitlicher Betrieb im Sinn des § 134 Abs 3 ArbVG anzunehmen, ist für eine in § 50 Abs 2 ASGG genannte Rechtsstreitigkeit, die sich nur auf eine bestimmte Betriebsstätte des Luftverkehrsunternehmens bezieht (hier: Flughafen Schwechat) ungeachtet des Unternehmenssitzes in einem anderen Gerichtssprengel gemäß § 5 Abs 2 ASGG die örtliche Zuständigkeit desjenigen Gerichts gegeben, in dessen Sprengel sich die betroffene Betriebsstätte befindet.« (§ 134 Abs 3: ein Luftverkehrsunternehmen als ein Betrieb; die Folge für die Zuständigkeit (§ 5 Abs 2 ASGG) ist nicht modelliert.)

Aus den Entscheidungstexten: OGH 8 ObA 68/20p (`ECLI:AT:OGH0002:2020:008OBA00068.20P.0825.000`) behandelt die Nichtverlängerung eines Bühnenarbeitsvertrages
nicht als Kündigung, die nach den §§ 105 ff anfechtbar wäre; in OGH 8 ObA 260/94 (`ECLI:AT:OGH0002:1994:008OBA00260.94.1110.000`) hatte das Berufungsgericht
gemeinsam verwaltete Häuser eines Hauseigentümers als einen Betrieb qualifiziert (die rechtliche Beurteilung des OGH behandelt § 134b nicht); OGH 8 ObA 298/99b (`ECLI:AT:OGH0002:1999:008OBA00298.99B.1125.000`) geht davon aus, dass Hausbesorger unter den Voraussetzungen des
§ 134b Arbeitnehmer im Sinne des § 36 sind.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 133 Abs 4 ohne Verständigung:** Rechtsunwirksam ist eine Nichtverlängerung ‚vor Ablauf dieser Frist‘. Wurde gar nicht verständigt, hat die Frist nicht
  begonnen; die Folge sagt der Text nicht ausdrücklich (offen).
* **Kosten (§ 134b Abs 2):** Zu gleichen Teilen je Haus; eine Rundung sagt der Text nicht (bei nicht teilbarem Betrag keine Zahl).

## Befunde

* **Befund:** Die Verständigung von der Nichtverlängerung eines Bühnenarbeitsvertrages wirkt zweifach: spätestens eine Woche vor Absendung, und eine
  Nichtverlängerung vor Ablauf der Woche nach der Verständigung ist rechtsunwirksam (`arbvg_nichtverlaengerung_termine`).
* **Befund:** Beim ORF schützt schon die durchgehende Befristung, im Theater nur, wenn sie zusätzlich berufsüblich ist (`arbvg_befristung_faelle`).
* **Befund:** Fällt der Ablauf auf einen Sonntag, ist die Nichtverlängerung auch am folgenden Werktag noch unwirksam (§ 169 mit § 33 Abs 2 AVG,
  `arbvg_nichtverlaengerung_termine`).

## Annahmen

* Die Kalender der freien Tage (§ 33 Abs 2 AVG) gibt der Aufrufer (`AVG.Fristen.kalender2026` für die Beispiele).
* ‚Künstlerisches Personal‘, ‚räumlich weit entfernt‘ und ‚eigenständig‘ sind Eingaben.
* **Lesart zur Dauer der Stellungnahmefrist (§ 133 Abs 4):** Der Text nennt eine Woche nur für die Verständigung vor der Absendung, keine Dauer der Frist zur
  Stellungnahme. Das Modell nimmt wie bei § 105 Abs 1 eine Woche ab der Verständigung. Gegenlesart: die Frist ist länger oder anderswo bestimmt (etwa im
  Bühnenarbeitsrecht); dann wäre eine Nichtverlängerung auch nach Ablauf der Woche unwirksam.
* `arbvgNichtverlaengerungWirksam` sagt mit `ja` nur, dass die Nichtverlängerung nicht nach § 133 Abs 4 Satz 3 unwirksam ist, nicht, dass sie sonst wirksam ist.

## Nicht modelliert

* § 133 Abs 2 Satz 3 Verweis auf §§ 76 und 77; § 133 Abs 3 Satz 2 und § 133a zweiter Satz (§§ 62, 64, 120 bis 122 bleiben unberührt): nur benannt.
* § 133 Abs 1 (Anwendung des II. Teiles), Abs 4 Satz 2 (Beratung auf Verlangen), der Ausschluss des § 35 (§ 134 Abs 1 bis 4), § 134 Abs 5 Satz 2 und 3,
  § 134a Abs 1: ohne eigene Rechnung, Gründe beim Vermerk.
* Die Verweise auf das Seilbahngesetz, das Kraftfahrliniengesetz, das Schifffahrtsgesetz und das Luftfahrtgesetz: Eingabe ‚Art des Unternehmens‘.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 133 bis 134b ArbVG (Theater, ORF, Verkehrsbetriebe, Forstbetriebe, Häuser), OGH RS0131798, RS0124962 | `arbvg_theater_getrennte_raete`, `arbvg_nichtverlaengerung_termine`, `arbvg_verkehrsbetrieb_faelle`, `arbvg_hausbesorger_faelle`

namespace AustrianLawLean.ArbVG.Sonderbetriebe133

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 fristEndeWochen fristEndeMonate tagNr)

/-! ## Theater (§ 133) -/

/-- **Getrennte Betriebsräte (§ 133 Abs 2 Satz 1):** mehr als 50 dem TAG unterliegende Arbeitnehmer und jede Gruppe (darstellend, nicht darstellend) mindestens 20.
    @key 10008329/p133/abs2/satz1 -/
def arbvgTheaterGetrennt (darstellend nichtdarstellend : Nat) : Bool :=
  50 < darstellend + nichtdarstellend && 20 ≤ darstellend && 20 ≤ nichtdarstellend

/-- **Folgen der Trennung (§ 133 Abs 2 Satz 2 und 3):** innerhalb der Gruppen keine Trennung nach Arbeitern und Angestellten; Betriebsausschuß mit den sonst
    bestehenden Betriebsräten.
    @key 10008329/p133/abs2/satz2
    @key 10008329/p133/abs2/satz3 -/
structure TheaterFolge where
  arbeiterAngestellteGetrennt : Bool
  betriebsausschuss : Bool
  deriving DecidableEq, Repr

/-- Rechtsfolge für die Betriebsräte im Theater: `none`, wenn keine Trennung nach darstellendem Personal geboten ist. -/
def arbvgTheaterFolge (darstellend nichtdarstellend : Nat) : Option TheaterFolge :=
  if arbvgTheaterGetrennt darstellend nichtdarstellend then some ⟨false, true⟩ else none

/-- Für welchen Betrieb gefragt wird: Theater (§ 133 Abs 3) oder Österreichischer Rundfunk (§ 133a). -/
inductive Befristungsbetrieb where
  | theater
  | orf
  deriving DecidableEq, Repr

/-- Befristetes Arbeitsverhältnis eines Betriebsratsmitgliedes (§ 133 Abs 3, § 133a). -/
structure Befristung where
  betrieb : Befristungsbetrieb
  betriebsratsmitglied : Bool
  /-- Gehört zum künstlerischen Personal (§ 133) bzw. zu den journalistischen und programmgestaltenden Mitarbeitern (§ 133a). -/
  personenkreis : Bool
  /-- Arbeitsverhältnisse mit diesem Personenkreis werden jeweils nur auf bestimmte Dauer abgeschlossen. -/
  nurBefristet : Bool
  /-- Diese Befristung ist berufsüblich; nur § 133 Abs 3 (Theater) verlangt das, § 133a (ORF) nicht. -/
  berufsueblich : Bool
  /-- Das Mitglied stimmt dem früheren Ende zu. -/
  zustimmung : Bool
  /-- Vertragliches Ende. -/
  vertragsende : Datum
  /-- Ablauf der Spielzeit, in der die Tätigkeitsdauer endet (§ 133), bzw. Ablauf der Tätigkeitsdauer (§ 133a). -/
  schutzende : Datum

/-- **Ende des Arbeitsverhältnisses:** das spätere von Vertragsende und Schutzende, wenn alle Voraussetzungen vorliegen; sonst das Vertragsende. Im Theater muss die
    Befristung berufsüblich sein (§ 133 Abs 3), beim ORF genügt, dass mit dem Personenkreis nur befristet abgeschlossen wird (§ 133a). Die Rechte aus §§ 62, 64 und
    120 bis 122 bleiben unberührt (nicht gerechnet).
    @key 10008329/p133/abs3/satz1
    @key 10008329/p133/abs3/satz2
    @key 10008329/p133a/t1/satz1
    @key 10008329/p133a/t1/satz2 -/
def arbvgBefristetesEnde (b : Befristung) : Datum :=
  let ueblich := match b.betrieb with
    | .theater => b.berufsueblich
    | .orf => true
  if b.betriebsratsmitglied && b.personenkreis && b.nurBefristet && ueblich && !b.zustimmung && Datum.lt b.vertragsende b.schutzende then b.schutzende
  else b.vertragsende

/-- Bühnenarbeitsvertrag, der nicht verlängert wird (§ 133 Abs 4). -/
structure Nichtverlaengerung where
  /-- Tag, an dem der Betriebsrat verständigt wurde; `none`: gar nicht. -/
  verstaendigung : Option Datum
  /-- Tag der Absendung der Benachrichtigung von der Nichtverlängerung. -/
  absendung : Datum
  /-- Der Betriebsrat hat bereits eine Stellungnahme abgegeben. -/
  stellungnahme : Bool

/-- **Rechtzeitige Verständigung (§ 133 Abs 4 Satz 1):** spätestens eine Woche vor Absendung.
    @key 10008329/p133/abs4/satz1 -/
def arbvgVerstaendigungRechtzeitig (n : Nichtverlaengerung) : Bool :=
  match n.verstaendigung with
  | none => false
  | some v => decide (v.toTag + 7 ≤ n.absendung.toTag)

/-- **Ende der Frist zur Stellungnahme:** eine Woche nach der Verständigung, mit § 33 Abs 2 AVG (§ 169). Die Dauer ist eine Lesart (siehe Annahmen): Der Text
    nennt keine.
    @nicht-modelliert 10008329/p133/abs4/satz2: Pflicht zur Beratung auf Verlangen des Betriebsrates, ohne eigene Entscheidung im Modell -/
def arbvgStellungnahmeEnde (k : Kalender) (verstaendigt : Datum) : Datum := Datum.ofTag (fristEndeWochen k verstaendigt.toTag 1)

/-- **Wirksamkeit (§ 133 Abs 4 Satz 3):** Stellungnahme abgegeben: wirksam; sonst unwirksam, wenn die Absendung vor Ablauf der Frist liegt (auch am letzten
    Tag); ohne Verständigung offen. Die Verspätung der Verständigung nach Satz 1 allein macht nach dem Text nichts unwirksam. `ja` heißt nur ‚nicht nach Satz 3
    unwirksam‘; die Frist von einer Woche ist eine Lesart (siehe Annahmen).
    @key 10008329/p133/abs4/satz3 -/
def arbvgNichtverlaengerungWirksam (k : Kalender) (n : Nichtverlaengerung) : Wertung :=
  if n.stellungnahme then ja
  else match n.verstaendigung with
    | none => offen
    | some v => if Datum.le n.absendung (arbvgStellungnahmeEnde k v) then nein else ja

/-- Die Personalmaßnahmen im Theater, für die § 133 Abs 5 und 6 etwas bestimmen. -/
inductive Theaterfrage where
  /-- § 99 Abs 2 und 3: vorherige Information und Beratung bei Einstellungen. -/
  | einstellungInformation
  | p40Abs4
  /-- §§ 78 bis 88 (Zentralbetriebsrat und Konzernvertretung). -/
  | p78bis88
  /-- §§ 110 bis 112 (Aufsichtsrat). -/
  | p110bis112
  /-- § 109 Abs 3 zweiter Satz. -/
  | p109Abs3Satz2
  deriving DecidableEq, Repr

/-- Merkmale einer Einstellung oder Betriebsänderung im Theater. -/
structure Theatermassnahme where
  solistisch : Bool
  /-- Vorübergehend eingestellt, um den Ausfall einer Vorstellung zu verhindern. -/
  ausfallVertretung : Bool
  /-- Betriebsänderung im Sinne des § 109 Abs 1 Z 5 oder 6. -/
  z5oder6 : Bool
  kuenstlerischeBelangeBetroffen : Wertung

/-- **Ausnahmen (§ 133 Abs 5 und 6):** ob die Bestimmung im Theaterunternehmen anzuwenden ist.
    @nicht-modelliert 10008329/p133/abs1/satz1: Grundsatz der Anwendung des II. Teiles; die Funktionen rechnen nur die Abweichungen
    @nicht-modelliert 10008329/p133/abs1/satz2: ‚soweit sich im folgenden nicht anderes ergibt‘, die Abweichungen stehen bei Abs 2 bis 6
    @key 10008329/p133/abs5
    @key 10008329/p133/abs6/satz1
    @key 10008329/p133/abs6/satz2 -/
def arbvgTheaterAnwendbar (m : Theatermassnahme) : Theaterfrage → Wertung
  | .einstellungInformation => ofBool (!(m.solistisch || m.ausfallVertretung))
  | .p40Abs4 | .p78bis88 | .p110bis112 => nein
  | .p109Abs3Satz2 => und (ofBool m.z5oder6) (nicht m.kuenstlerischeBelangeBetroffen)

/-! ## Verkehr (§ 134) -/

/-- Art der Unternehmen des § 134. -/
inductive Verkehrsart where
  | strassenbahnOderObus
  | seilbahn
  | kraftfahrlinie
  | schifffahrt
  | luftverkehr
  deriving DecidableEq, Repr

/-- **Gelten alle Arbeitsstätten als ein Betrieb (§ 134 Abs 1 bis 3)?** Bei Straßenbahn und Obus nur außerhalb von Städten mit mehr als 500.000 Einwohnern.
    `false`: § 134 sagt nichts, § 34 gilt.
    @key 10008329/p134/abs1/satz1
    @key 10008329/p134/abs1/z1
    @key 10008329/p134/abs1/z2
    @key 10008329/p134/abs1/z3
    @key 10008329/p134/abs2/satz1
    @key 10008329/p134/abs3/satz1 -/
def arbvgEinBetrieb (a : Verkehrsart) (einwohnerDerStadt : Nat) : Bool :=
  match a with
  | .strassenbahnOderObus => decide (einwohnerDerStadt ≤ 500000)
  | _ => true

/-- **Nebenstätte als eigener Betrieb (§ 134 Abs 1 Schlussteil):** nur bei Unternehmen nach Z 1 bis 3, wenn § 34 Abs 1 erfüllt ist, sie weit entfernt und
    eigenständig ist (Wertungen). Bei Schifffahrt und Luftverkehr gelten alle Arbeitsstätten als ein Betrieb (Abs 2 und 3): `some nein`. Bei Straßenbahn und
    Obus in Städten mit mehr als 500.000 Einwohnern gilt Z 1 nicht; § 134 antwortet dann nicht (`none`, es gilt § 34).
    @key 10008329/p134/abs1/s1/satz1
    @nicht-modelliert 10008329/p134/abs1/s1/satz2: Ausschluss des § 35 (Gleichstellung durch das Gericht), die Gleichstellung wird hier nicht gerechnet
    @nicht-modelliert 10008329/p134/abs2/satz2: Ausschluss des § 35
    @nicht-modelliert 10008329/p134/abs3/satz2: Ausschluss des § 35 -/
def arbvgNebenstaetteEigenerBetrieb (a : Verkehrsart) (einwohnerDerStadt : Nat) (p34 weitEntfernt eigenstaendig : Wertung) : Option Wertung :=
  match a with
  | .strassenbahnOderObus => if einwohnerDerStadt ≤ 500000 then some (und p34 (und weitEntfernt eigenstaendig)) else none
  | .seilbahn | .kraftfahrlinie => some (und p34 (und weitEntfernt eigenstaendig))
  | .schifffahrt | .luftverkehr => some nein

/-- **Senderanlagen (§ 134 Abs 4):** Senderanlagen von Unternehmen des Rundfunk- und Fernsehrundfunkverkehrs gelten nicht als Betriebe; für andere
    Arbeitsstätten entscheidet § 34 Abs 1 (`p34`, Wertung).
    @key 10008329/p134/abs4/satz1
    @nicht-modelliert 10008329/p134/abs4/satz2: Ausschluss des § 35 -/
def arbvgSenderanlageIstBetrieb (senderanlageRundfunk : Bool) (p34 : Wertung) : Wertung :=
  if senderanlageRundfunk then nein else p34

/-- **Eigener Betriebsrat für den Schiffs- oder Flugdienst (§ 134 Abs 5):** möglich (Befugnis), wenn dauernd mindestens fünf Arbeitnehmer dort beschäftigt sind.
    @key 10008329/p134/abs5/satz1
    @nicht-modelliert 10008329/p134/abs5/satz2: Verweisung: innerhalb der Gruppe keine getrennten Räte, ohne eigene Entscheidung im Modell
    @nicht-modelliert 10008329/p134/abs5/satz3: Bildung des Betriebsausschusses mit Verweis auf §§ 76 und 77 -/
def arbvgFlugBetriebsratMoeglich (a : Verkehrsart) (imDienst : Nat) (dauernd : Bool) : Bool :=
  (a == .schifffahrt || a == .luftverkehr) && dauernd && 5 ≤ imDienst

/-! ## Land- und forstwirtschaftliche Betriebe (§ 134a) -/

/-- **Gleichstellung als selbständiger Betrieb (§ 134a Abs 2):** möglich bei dauernd mehr als zehn Arbeitnehmern.
    @nicht-modelliert 10008329/p134a/abs1/satz1: Anwendung des II. Teiles auf die Betriebe der Gebietskörperschaften, die Abweichungen stehen bei Abs 2 bis 5
    @nicht-modelliert 10008329/p134a/abs1/satz2: ‚soweit im folgenden nicht anderes bestimmt wird‘
    @key 10008329/p134a/abs2 -/
def arbvgForstGleichstellbar (arbeitnehmer : Nat) (dauernd : Bool) : Bool := dauernd && 10 < arbeitnehmer

/-- **Höchstmaß der Zentralbetriebsratsumlage (§ 134a Abs 3):** höchstens 30 Prozent der Betriebsratsumlage (Beträge in Cent).
    @key 10008329/p134a/abs3 -/
def arbvgForstUmlageZulaessig (zentralCent betriebsratCent : Nat) : Bool := decide (100 * zentralCent ≤ 30 * betriebsratCent)

/-- **§ 97 Abs 1 Z 7 ausgeschlossen (§ 134a Abs 4):** in Betrieben mit dauernd nicht mehr als 35 Arbeitnehmern.
    @key 10008329/p134a/abs4 -/
def arbvgForstZ7Ausgeschlossen (dauerndArbeitnehmer : Nat) : Bool := decide (dauerndArbeitnehmer ≤ 35)

/-- **Freistellung je Bundesland (§ 134a Abs 5):** Bundesunternehmen auf mehrere Länder verteilt, mehr als 400 Arbeitnehmer im Land, Antrag des
    Zentralbetriebsrates: ein Mitglied ist freizustellen.
    @key 10008329/p134a/abs5 -/
def arbvgForstFreistellung (bundesunternehmen mehrereLaender antragZbr : Bool) (imLand : Nat) : Bool :=
  bundesunternehmen && mehrereLaender && antragZbr && decide (400 < imLand)

/-! ## Gemeinsam verwaltete Häuser (§ 134b) -/

/-- **Eigener Betriebsrat (§ 134b Abs 1):** gemeinsam verwaltete Häuser eines Eigentümers sind ein Betrieb; ab dauernd 20 Hausbesorgern und Hausbetreuern ist ein
    eigener Betriebsrat zu errichten. Sind die Häuser nicht gemeinsam verwaltet oder gehören sie nicht einem Eigentümer, sagt § 134b nichts (`none`).
    @key 10008329/p134b/abs1/satz1
    @key 10008329/p134b/abs1/satz2
    @key 10008329/p134b/abs1/satz3
    @key 10008329/p134b/abs1/satz4 -/
def arbvgHausBetriebsrat (gemeinsamVerwaltetEinEigentuemer : Bool) (besorger betreuer : Nat) (dauernd : Bool) : Option Bool :=
  if gemeinsamVerwaltetEinEigentuemer then some (dauernd && decide (20 ≤ besorger + betreuer)) else none

/-- **Kosten je Haus (§ 134b Abs 2):** zu gleichen Teilen; bei nicht teilbarem Betrag oder ohne Haus keine Zahl. Die Kosten gelten als Beitrag für die
    Hausbesorgerarbeiten (§ 23 MRG, nicht gerechnet).
    @key 10008329/p134b/abs2/satz1
    @key 10008329/p134b/abs2/satz2 -/
def arbvgKostenJeHaus (kostenCent haeuser : Nat) : Option Nat :=
  if haeuser == 0 || kostenCent % haeuser != 0 then none else some (kostenCent / haeuser)

/-! ## Sätze -/

/-- **Satz (Theater, getrennte Räte):** beide Seiten der Schwellen: 50 nein, 51 ja (26 und 25); 19 einer Gruppe nein, 20 ja. -/
theorem arbvg_theater_getrennte_raete :
    arbvgTheaterGetrennt 25 25 = false ∧ arbvgTheaterGetrennt 20 40 = true ∧ arbvgTheaterGetrennt 19 40 = false ∧ arbvgTheaterGetrennt 26 25 = true ∧ arbvgTheaterGetrennt 40 19 = false ∧ arbvgTheaterGetrennt 40 20 = true ∧
    arbvgTheaterFolge 26 25 = some ⟨false, true⟩ ∧ arbvgTheaterFolge 25 25 = none := by decide

/-- **Satz (befristete Betriebsratsmitglieder):** ohne Zustimmung Ende nicht vor dem Schutzende, mit Zustimmung, ohne Mandat, ohne Personenkreis oder ohne
    durchgehende Befristung zum Vertragsende; ein späteres Vertragsende bleibt. Der Unterschied: Beim ORF kommt es auf die Berufsüblichkeit nicht an (mit und ohne
    dasselbe Ergebnis), im Theater verliert ein Mitglied ohne sie den Schutz. -/
theorem arbvg_befristung_faelle :
    arbvgBefristetesEnde ⟨.theater, true, true, true, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 8, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, true, true, true, true, true, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, false, true, true, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, true, false, true, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, true, true, false, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, true, true, true, false, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.orf, true, true, true, false, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 8, 31⟩ ∧
    arbvgBefristetesEnde ⟨.orf, true, true, true, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 8, 31⟩ ∧
    arbvgBefristetesEnde ⟨.orf, true, true, false, true, false, ⟨2026, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2026, 3, 31⟩ ∧
    arbvgBefristetesEnde ⟨.theater, true, true, true, true, false, ⟨2027, 3, 31⟩, ⟨2026, 8, 31⟩⟩ = ⟨2027, 3, 31⟩ := by decide +kernel

/-- **Satz (Nichtverlängerung, Termine):** Verständigung am Montag, 2. März 2026; Ablauf der Woche am 9. März: Absendung am 9. unwirksam, am 10. wirksam; mit
    Stellungnahme wirksam; ohne Verständigung offen. Verständigung am Sonntag, 1. März 2026: Ablauf am 8. (Sonntag), verschoben auf den 9.
    Rechtzeitig ist die Verständigung bei Absendung sieben Tage danach, nicht sechs. -/
theorem arbvg_nichtverlaengerung_termine :
    arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, false⟩ = nein ∧
    arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 10⟩, false⟩ = ja ∧
    arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 3⟩, true⟩ = ja ∧
    arbvgNichtverlaengerungWirksam kalender2026 ⟨none, ⟨2026, 3, 10⟩, false⟩ = offen ∧
    arbvgStellungnahmeEnde kalender2026 ⟨2026, 3, 1⟩ = ⟨2026, 3, 9⟩ ∧
    arbvgNichtverlaengerungWirksam kalender2026 ⟨some ⟨2026, 3, 1⟩, ⟨2026, 3, 9⟩, false⟩ = nein ∧
    arbvgVerstaendigungRechtzeitig ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 9⟩, false⟩ = true ∧
    arbvgVerstaendigungRechtzeitig ⟨some ⟨2026, 3, 2⟩, ⟨2026, 3, 8⟩, false⟩ = false ∧
    arbvgVerstaendigungRechtzeitig ⟨none, ⟨2026, 3, 8⟩, false⟩ = false := by decide +kernel

/-- **Satz (Ausnahmen im Theater):** Information bei Einstellung nicht für Solisten und Ausfallvertretungen; §§ 40 Abs 4, 78 bis 88 und 110 bis 112 nie;
    § 109 Abs 3 Satz 2 nur bei Z 5 oder 6 ohne betroffene künstlerische Belange. -/
theorem arbvg_theater_ausnahmen :
    arbvgTheaterAnwendbar ⟨false, false, true, nein⟩ .einstellungInformation = ja ∧
    arbvgTheaterAnwendbar ⟨true, false, true, nein⟩ .einstellungInformation = nein ∧
    arbvgTheaterAnwendbar ⟨false, true, true, nein⟩ .einstellungInformation = nein ∧
    arbvgTheaterAnwendbar ⟨false, false, true, nein⟩ .p40Abs4 = nein ∧ arbvgTheaterAnwendbar ⟨false, false, true, nein⟩ .p78bis88 = nein ∧
    arbvgTheaterAnwendbar ⟨false, false, true, nein⟩ .p110bis112 = nein ∧
    arbvgTheaterAnwendbar ⟨false, false, true, nein⟩ .p109Abs3Satz2 = ja ∧ arbvgTheaterAnwendbar ⟨false, false, false, nein⟩ .p109Abs3Satz2 = nein ∧
    arbvgTheaterAnwendbar ⟨false, false, true, ja⟩ .p109Abs3Satz2 = nein ∧ arbvgTheaterAnwendbar ⟨false, false, true, offen⟩ .p109Abs3Satz2 = offen := by
  decide

/-- **Satz (Verkehr):** ein Betrieb außer Straßenbahn in Städten über 500.000; Nebenstätten nur bei Z 1 bis 3, in großen Städten bei Straßenbahn keine Antwort;
    Rundfunk-Sendeanlagen keine Betriebe; eigener Betriebsrat ab fünf. -/
theorem arbvg_verkehrsbetrieb_faelle :
    arbvgEinBetrieb .strassenbahnOderObus 500000 = true ∧ arbvgEinBetrieb .strassenbahnOderObus 500001 = false ∧
    arbvgEinBetrieb .seilbahn 600000 = true ∧ arbvgEinBetrieb .kraftfahrlinie 0 = true ∧ arbvgEinBetrieb .schifffahrt 0 = true ∧
    arbvgEinBetrieb .luftverkehr 0 = true ∧ arbvgNebenstaetteEigenerBetrieb .seilbahn 0 ja ja ja = some ja ∧
    arbvgNebenstaetteEigenerBetrieb .seilbahn 0 ja nein ja = some nein ∧ arbvgNebenstaetteEigenerBetrieb .strassenbahnOderObus 500000 ja offen ja = some offen ∧
    arbvgNebenstaetteEigenerBetrieb .strassenbahnOderObus 500001 ja ja ja = none ∧ arbvgNebenstaetteEigenerBetrieb .kraftfahrlinie 600000 ja ja ja = some ja ∧
    arbvgNebenstaetteEigenerBetrieb .luftverkehr 0 ja ja ja = some nein ∧ arbvgNebenstaetteEigenerBetrieb .schifffahrt 0 ja ja ja = some nein ∧
    arbvgSenderanlageIstBetrieb true ja = nein ∧ arbvgSenderanlageIstBetrieb false ja = ja ∧ arbvgSenderanlageIstBetrieb false offen = offen ∧
    arbvgFlugBetriebsratMoeglich .luftverkehr 5 true = true ∧ arbvgFlugBetriebsratMoeglich .schifffahrt 5 true = true ∧ arbvgFlugBetriebsratMoeglich .schifffahrt 4 true = false ∧
    arbvgFlugBetriebsratMoeglich .luftverkehr 5 false = false ∧ arbvgFlugBetriebsratMoeglich .seilbahn 9 true = false := by decide

/-- **Satz (Forstbetriebe):** Schwellen 10/11, 30 Prozent, 35/36 und 400/401. -/
theorem arbvg_forstbetrieb_faelle :
    arbvgForstGleichstellbar 10 true = false ∧ arbvgForstGleichstellbar 11 true = true ∧ arbvgForstGleichstellbar 11 false = false ∧
    arbvgForstUmlageZulaessig 300 1000 = true ∧ arbvgForstUmlageZulaessig 301 1000 = false ∧
    arbvgForstZ7Ausgeschlossen 35 = true ∧ arbvgForstZ7Ausgeschlossen 36 = false ∧
    arbvgForstFreistellung true true true 401 = true ∧ arbvgForstFreistellung true true true 400 = false ∧
    arbvgForstFreistellung true true false 401 = false ∧ arbvgForstFreistellung true false true 401 = false ∧
    arbvgForstFreistellung false true true 401 = false := by decide

/-- **Satz (Häuser):** ab 20 Hausbesorgern und Hausbetreuern ein eigener Betriebsrat, wenn die Häuser eines Eigentümers gemeinsam verwaltet werden (sonst keine
    Antwort); Kosten zu gleichen Teilen. -/
theorem arbvg_hausbesorger_faelle :
    arbvgHausBetriebsrat true 10 10 true = some true ∧ arbvgHausBetriebsrat true 10 9 true = some false ∧ arbvgHausBetriebsrat true 30 0 false = some false ∧
    arbvgHausBetriebsrat false 30 0 true = none ∧
    arbvgKostenJeHaus 900 3 = some 300 ∧ arbvgKostenJeHaus 900 1 = some 900 ∧ arbvgKostenJeHaus 901 3 = none ∧ arbvgKostenJeHaus 900 0 = none := by decide

end AustrianLawLean.ArbVG.Sonderbetriebe133
