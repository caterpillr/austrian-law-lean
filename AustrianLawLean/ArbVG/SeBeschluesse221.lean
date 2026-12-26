import AustrianLawLean.ArbVG.SeGeltung208
import AustrianLawLean.AVG.Fristen

/-!
# Europäische Gesellschaft: Beschlüsse, Dauer und Abbruch der Verhandlungen (§§ 221 bis 227 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`:
§ 221 (`NOR40053874`), § 222 (`NOR40053875`), § 223 (`NOR40053876`), § 224 (`NOR40053877`), § 225 (`NOR40053878`), § 226 (`NOR40053879`), § 227 (`NOR40053880`); § 169 (`NOR12112274`). Alle gelten seit 8. Oktober 2004 (§ 272 Abs 16 ArbVG). Die Fristen
werden nach § 169 ArbVG mit §§ 32 und 33 AVG gerechnet (`AVG.Fristen`).

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 221 ArbVG** (`NOR40053874`):
  * § 221 Abs 1: „Die Beschlüsse werden, soweit in diesem Bundesgesetz keine strengeren Erfordernisse festgesetzt sind, mit einfacher Mehrheit der Stimmen gefasst, sofern diese Mehrheit auch die einfache Mehrheit der Arbeitnehmer vertritt.“
  * § 221 Abs 2: „Das besondere Verhandlungsgremium kann mit mindestens zwei Drittel seiner Stimmen, die mindestens zwei Drittel der Arbeitnehmer in mindestens zwei Mitgliedstaaten vertreten, den Abschluss einer Vereinbarung beschließen, die eine Minderung der Mitbestimmungsrechte der Arbeitnehmer zur Folge hat. Eine solche Mehrheit ist jedoch nur dann erforderlich, wenn sich die Mitbestimmung im Fall einer Europäischen Gesellschaft, die“
  * § 221 Abs 2 Z 1: „durch Verschmelzung gegründet werden soll, auf mindestens 25% der Gesamtzahl der Arbeitnehmer der beteiligten Gesellschaften erstreckt;“
  * § 221 Abs 2 Z 2: „als Holdinggesellschaft oder als Tochtergesellschaft gegründet werden soll, auf mindestens 50% der Gesamtzahl der Arbeitnehmer der beteiligten Gesellschaften erstreckt.“
  * § 221 Abs 3: „Im Fall einer Europäischen Gesellschaft, die durch Umwandlung gegründet werden soll, kann ein Beschluss gemäß Abs. 2 nicht gefasst werden.“
  * § 221 Abs 4: „Unter einer Minderung der Mitbestimmungsrechte im Sinne des Abs. 2 ist jedenfalls die Verringerung des Anteils der nach einem der Verfahren gemäß § 212 Abs. 4 bestimmten Mitglieder des Aufsichts- oder Verwaltungsrats der Europäischen Gesellschaft gegenüber dem höchsten in den beteiligten Gesellschaften geltenden Anteil an Arbeitnehmervertretern in einem Aufsichts- oder Verwaltungsorgan zu verstehen.“
* **§ 222 ArbVG** (`NOR40053875`):
  * § 222 Abs 1: „Die Tätigkeitsdauer des besonderen Verhandlungsgremiums beginnt mit dem Tag der Konstituierung.“
  * § 222 Abs 2: „Die Tätigkeitsdauer des besonderen Verhandlungsgremiums endet,“
  * § 222 Abs 2 Z 1: „wenn das besondere Verhandlungsgremium einen Beschluss gemäß § 227 Abs. 1 fasst;“
  * § 222 Abs 2 Z 2: „wenn das Gericht die Errichtung (§ 215 Abs. 1) für ungültig erklärt; die Klage ist spätestens einen Monat nach Konstituierung des besonderen Verhandlungsgremiums einzubringen;“
  * § 222 Abs 2 Z 3: „mit dem Abschluss einer Vereinbarung gemäß den §§ 230 oder 231, sofern in der Vereinbarung nichts anderes bestimmt ist;“
  * § 222 Abs 2 Z 4: „im Fall des § 232 Abs. 1 Z 1;“
  * § 222 Abs 2 Z 5: „wenn innerhalb des gemäß § 226 maßgeblichen Zeitraumes keine Vereinbarung gemäß den §§ 230 oder 231 zustande gekommen ist.“
* **§ 223 ArbVG** (`NOR40053876`):
  * § 223 Abs 1: „Die Mitgliedschaft zum besonderen Verhandlungsgremium beginnt mit der Bekanntgabe des Entsendungsbeschlusses (§ 218 Abs. 4).“
  * § 223 Abs 2: „Die Mitgliedschaft zum besonderen Verhandlungsgremium endet, wenn“
  * § 223 Abs 2 Z 1: „die Tätigkeitsdauer des besonderen Verhandlungsgremiums endet;“
  * § 223 Abs 2 Z 2: „das Mitglied zurücktritt;“
  * § 223 Abs 2 Z 3: „das Organ der Arbeitnehmerschaft, das das Mitglied in das besondere Verhandlungsgremium entsendet hat, dieses abberuft, wobei dieses jedenfalls dann abzuberufen ist, wenn seine Mitgliedschaft zum Betriebsrat bzw. seine Tätigkeit bei der zuständigen freiwilligen Berufsvereinigung der Arbeitnehmer endet;“
  * § 223 Abs 2 Z 4: „der Betrieb bzw. das Unternehmen, dem das Mitglied angehört, aus der an der Gründung der Europäischen Gesellschaft beteiligten Gesellschaft bzw. Unternehmensgruppe oder aus der betroffenen Tochtergesellschaft ausscheidet;“
  * § 223 Abs 2 Z 5: „das Gericht den Entsendungsbeschluss (§ 217 Abs. 1) für ungültig erklärt; die Klage ist spätestens einen Monat nach Konstituierung des besonderen Verhandlungsgremiums einzubringen.“
  * § 223 Abs 3: „In den Fällen des Abs. 2 Z 2 bis 5 sind nach Maßgabe der §§ 217 und 218 neue Mitglieder in das besondere Verhandlungsgremium zu entsenden.“
* **§ 224 ArbVG** (`NOR40053877`):
  * § 224 Abs 1: „Dem besonderen Verhandlungsgremium sind zur ordnungsgemäßen Erfüllung seiner Aufgaben Sacherfordernisse in einem der Größe der Europäischen Gesellschaft und den Bedürfnissen des besonderen Verhandlungsgremiums angemessenen Ausmaß vom zuständigen Leitungs- oder Verwaltungsorgan der beteiligten Gesellschaften unentgeltlich zur Verfügung zu stellen.“
  * § 224 Abs 2: „Die für die ordnungsgemäße Erfüllung der Aufgaben erforderlichen Verwaltungsausgaben des besonderen Verhandlungsgremiums, insbesondere die für die Veranstaltung der Sitzungen und jeweils vorbereitenden Sitzungen anfallenden Kosten einschließlich der Dolmetschkosten und der Kosten für jedenfalls einen Sachverständigen sowie die Aufenthalts- und Reisekosten für die Mitglieder des besonderen Verhandlungsgremiums sind von den beteiligten Gesellschaften zu tragen.“
* **§ 225 ArbVG** (`NOR40053878`):
  * § 225 Abs 1: „Das besondere Verhandlungsgremium hat die Aufgabe, mit dem zuständigen Organ der beteiligten Gesellschaften in einer schriftlichen Vereinbarung die Beteiligung der Arbeitnehmer in der Europäischen Gesellschaft festzulegen.“
  * § 225 Abs 2: „Zu diesem Zweck hat das zuständige Organ der beteiligten Gesellschaften das besondere Verhandlungsgremium unmittelbar nach dessen Konstituierung über das Vorhaben der Gründung einer Europäischen Gesellschaft und das geplante Verfahren bis zu deren Eintragung zu unterrichten.“
* **§ 226 ArbVG** (`NOR40053879`):
  * § 226 Abs 1: „Die Verhandlungen zum Abschluss einer Vereinbarung gemäß den §§ 230 oder 231 sind binnen sechs Monaten ab der Konstituierung des besonderen Verhandlungsgremiums abzuschließen.“
  * § 226 Abs 2: „Das besondere Verhandlungsgremium und das zuständige Organ der beteiligten Gesellschaften können einvernehmlich beschließen, die Verhandlungen zum Abschluss einer Vereinbarung gemäß den §§ 230 oder 231 bis zur Dauer eines Jahres ab dem in Abs. 1 genannten Zeitpunkt fortzusetzen.“
* **§ 227 ArbVG** (`NOR40053880`):
  * § 227 Abs 1: „Das besondere Verhandlungsgremium kann mit mindestens zwei Dritteln seiner Stimmen, die mindestens zwei Drittel der Arbeitnehmer in mindestens zwei Mitgliedstaaten vertreten, beschließen, keine Verhandlungen zum Abschluss einer Vereinbarung im Sinne des § 226 Abs. 1 zu eröffnen oder die bereits eröffneten Verhandlungen abzubrechen.“
  * § 227 Abs 2: „Im Fall einer Europäischen Gesellschaft, die durch Umwandlung gegründet werden soll, kann das besondere Verhandlungsgremium einen Beschluss im Sinne des Abs. 1 nicht fassen, wenn in der umzuwandelnden Gesellschaft Vorschriften über die Mitbestimmung bestehen.“
  * § 227 Abs 3: „Das besondere Verhandlungsgremium ist auf schriftlichen Antrag von mindestens 10% der Arbeitnehmer der Europäischen Gesellschaft, ihrer Tochtergesellschaften und Betriebe oder von deren Vertretern frühestens zwei Jahre nach dem Beschluss gemäß Abs. 1 wieder einzuberufen, es sei denn, das besondere Verhandlungsgremium und das zuständige Organ der Europäischen Gesellschaft setzen eine kürzere Frist fest. Für die Verhandlungen treffen die Europäische Gesellschaft bzw. deren zuständiges Organ alle Pflichten, die bei Verhandlungen im Zusammenhang mit der Gründung einer Europäischen Gesellschaft den beteiligten Gesellschaften bzw. deren zuständigen Organen obliegen.“
  * § 227 Abs 4: „Im Fall eines Beschlusses gemäß Abs. 1 oder wenn innerhalb des für die gemäß Abs. 3 eingeleiteten Verhandlungen vorgesehenen Zeitraumes (§ 226) keine Vereinbarung zustande gekommen ist, finden die Bestimmungen des 3. Hauptstückes keine Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen des RIS (Justiz), je Norm ‚ArbVG §221‘ bis ‚ArbVG §227‘, am 26. Dezember 2026: 0 Treffer. VwGH und VfGH je Norm
nicht abgefragt.

* **RS0052030** (`ECLI:AT:OGH0002:1994:RS0052030`; 8ObA214/94): »In die Anfechtungsfrist der §§ 105 Abs 4 und 107 ArbVG sind gemäß § 169 ArbVG in Verbindung mit § 33 Abs 3 AVG die Tage des Postenlaufes nicht einzurechnen.« Zu §§ 105 und 107; für die Klagefristen der §§ 222 und 223 wird er als **Analogie** angewandt: Die Übergabe an die Post am letzten Tag genügt.

**Richtlinie.** Art 3 Abs 4 und 6 sowie Art 5 der Richtlinie 2001/86/EG (über CELLAR gelesen): Regelmehrheit ist die ‚absolute
Mehrheit seiner Mitglieder‘, die auch die absolute Mehrheit der Arbeitnehmer vertritt; Minderung der Mitbestimmung und Abbruch
brauchen ‚zwei Dritteln der Stimmen der Mitglieder‘, die mindestens zwei Drittel der Arbeitnehmer vertreten, aus mindestens zwei
Mitgliedstaaten. Die Verlängerung läuft ‚bis zu insgesamt einem Jahr ab der Einsetzung‘ des Gremiums. Das passt zu § 226 Abs 2,
dessen ‚in Abs. 1 genannten Zeitpunkt‘ die Konstituierung ist.

## Spannungen

### Einfache Mehrheit der Stimmen oder Mehrheit aller Mitglieder
**Art:** Unionsrecht

**Wortlaut:** § 221 Abs 1: „Die Beschlüsse werden, soweit in diesem Bundesgesetz keine strengeren Erfordernisse festgesetzt sind, mit einfacher Mehrheit der Stimmen gefasst, sofern diese Mehrheit auch die einfache Mehrheit der Arbeitnehmer vertritt.“

**Richtlinie:** Art 3 Abs 4 der Richtlinie 2001/86/EG: ‚mit der absoluten Mehrheit seiner Mitglieder, sofern diese Mehrheit auch die absolute Mehrheit der Arbeitnehmer vertritt‘.

**Modell:** ja, wenn die Mehrheit aller Mitglieder und aller vertretenen Arbeitnehmer zustimmt (beide Lesarten); nein, wenn nicht einmal die abgegebenen Stimmen überwiegen; sonst `offen` (`arbvg_se_einfache_mehrheit`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* ‚Seiner Stimmen‘ (§§ 221 Abs 2 und 227 Abs 1) wird als Stimmen aller Mitglieder gelesen, wo auch zwei Drittel der
  abgegebenen nicht erreicht sind als nein, dazwischen `offen`; die Richtlinie spricht von den Stimmen der Mitglieder.
* ‚Zwei Drittel der Arbeitnehmer in mindestens zwei Mitgliedstaaten‘ wird wie in der Richtlinie gelesen: zwei Drittel aller
  vertretenen Arbeitnehmer, wobei die Zustimmenden aus mindestens zwei Staaten kommen.

## Befunde

* **Minderung der Mitbestimmung nur mit zwei Dritteln, wenn die Schwelle erreicht ist (`arbvg_se_minderung_schwellen`).** Bei der
  Verschmelzung ab 25 %, bei Holding und Tochter ab 50 % mitbestimmter Arbeitnehmer. Darunter reicht die einfache Mehrheit, bei
  der Umwandlung ist eine Minderung ausgeschlossen.
* **Nach einem Jahr ist Schluss (`arbvg_se_verlaengerung_hoechstens_ein_jahr`).** Sechs Monate ab der Konstituierung, einvernehmlich
  höchstens zwölf Monate.

**Annahmen:** Jedes Mitglied hat eine Stimme. ‚Staaten dafür‘ ist die Zahl der Mitgliedstaaten, aus denen zustimmende Mitglieder
kommen. § 226 läuft ohne Verschiebung als Zeitablauf; für die Vereinbarung, die am freien letzten Tag geschlossen wird, ist
bis zum nächsten Werktag `offen`. Sonderregeln des Jahres 2020 zu Fristen bei Gerichten sind nicht geprüft: Klagefristen, die in
die Zeit von 16. März bis 30. April 2020 fallen, gibt das Modell als `offen` aus.

## Nicht modelliert

* @nicht-modelliert p223/abs2/satz1: Einleitung der Aufzählung; die Gründe stehen in Z 1 bis 5 (`MitgliedEnde`).
* @nicht-modelliert p223/abs2/z1: Ende mit der Tätigkeitsdauer des Gremiums, ohne eigene Voraussetzung; die Nachbesetzung
  rechnet `seNachbesetzung`.
* @nicht-modelliert p223/abs2/z2: Rücktritt ohne eigene Voraussetzung (`seNachbesetzung`).
* @nicht-modelliert p223/abs2/z4: Ausscheiden des Betriebs oder Unternehmens ist eine Eingabe ohne eigene Rechnung (`seNachbesetzung`).
* @nicht-modelliert p223/abs2/z5: Gerichtliche Ungültigerklärung; die Klagefrist rechnet `seKlageEnde`.
* @nicht-modelliert p224/abs1: Sacherfordernisse in ‚angemessenem‘ Ausmaß; reine Wertung ohne Zahl.
* @nicht-modelliert p225/abs2: Unterrichtung der Leitung ‚unmittelbar‘ nach der Konstituierung ohne Frist und ohne eigene Rechtsfolge.
* @nicht-modelliert p227/abs3/satz2: Verweis auf die Pflichten der Leitung bei Gründungsverhandlungen (§§ 215 ff), ohne eigene
  Voraussetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 221 bis 227 ArbVG (SE: Mehrheiten, Minderung der Mitbestimmung, Tätigkeitsdauer, Klagefristen, Verhandlungsdauer, Abbruch, Wiedereinberufung) | `arbvg_se_minderung_schwellen`, `arbvg_se_verlaengerung_hoechstens_ein_jahr`, `arbvg_se_klage_fristende`

namespace AustrianLawLean.ArbVG.SeBeschluesse221

open AustrianLawLean.ArbVG.SeGeltung208 (Gruendungsform seGeltungAb)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender verschiebe maxVerschiebung fristEndeMonate kalender2026 tagNr)

/-- Stimmen und vertretene Arbeitnehmer im Verhandlungsgremium. -/
structure Abstimmung where
  /-- Zahl der Mitglieder. -/
  mitglieder : Nat
  /-- Stimmen dafür. -/
  dafuer : Nat
  /-- Stimmen dagegen. -/
  dagegen : Nat
  /-- Von allen Mitgliedern vertretene Arbeitnehmer. -/
  arbeitnehmer : Nat
  /-- Von den zustimmenden Mitgliedern vertretene Arbeitnehmer. -/
  anDafuer : Nat
  /-- Von den ablehnenden Mitgliedern vertretene Arbeitnehmer. -/
  anDagegen : Nat
  /-- Mitgliedstaaten, aus denen zustimmende Mitglieder kommen. -/
  staatenDafuer : Nat

/-- Sind die Zahlen möglich? Mitglieder und Arbeitnehmer gibt es, nicht mehr Stimmen und Vertretene als insgesamt, Vertretene und
    Staaten nur bei zugehörigen Stimmen. -/
def moeglich (a : Abstimmung) : Bool :=
  decide (0 < a.mitglieder ∧ 0 < a.arbeitnehmer) && decide (a.dafuer + a.dagegen ≤ a.mitglieder) &&
  decide (a.anDafuer + a.anDagegen ≤ a.arbeitnehmer) && decide (a.staatenDafuer ≤ a.dafuer) &&
  decide (a.anDafuer = 0 ∨ 0 < a.dafuer) && decide (a.anDagegen = 0 ∨ 0 < a.dagegen)

/-- **§ 221 Abs 1:** Einfache Mehrheit der Stimmen, die auch die einfache Mehrheit der Arbeitnehmer vertritt. Ja nach beiden
    Lesarten, nein nach beiden, sonst `offen`; unmögliche Zahlen `offen`.
    @key p221/abs1 -/
def seEinfacheMehrheit (a : Abstimmung) : Wertung :=
  if moeglich a = false then offen
  else if a.mitglieder < 2 * a.dafuer ∧ a.arbeitnehmer < 2 * a.anDafuer then ja
  else if a.dagegen < a.dafuer ∧ a.anDagegen < a.anDafuer then offen
  else nein

/-- **§§ 221 Abs 2 Satz 1 und 227 Abs 1:** Zwei Drittel ‚seiner Stimmen‘, die zwei Drittel der Arbeitnehmer in mindestens zwei
    Mitgliedstaaten vertreten. Unmögliche Zahlen `offen`. -/
def seZweiDrittel (a : Abstimmung) : Wertung :=
  if moeglich a = false then offen
  else if a.staatenDafuer < 2 then nein
  else if 2 * a.mitglieder ≤ 3 * a.dafuer ∧ 2 * a.arbeitnehmer ≤ 3 * a.anDafuer then ja
  else if 3 * a.dafuer < 2 * (a.dafuer + a.dagegen) ∨ 3 * a.anDafuer < 2 * (a.anDafuer + a.anDagegen) then nein
  else offen

/-- **§ 221 Abs 2 Satz 2 und Z 1, 2:** Ist für eine Minderung die besondere Mehrheit nötig? Mitbestimmte Arbeitnehmer der
    beteiligten Gesellschaften mindestens 25 % (Verschmelzung) bzw. 50 % (Holding, Tochter).
    @key p221/abs2/satz2
    @key p221/abs2/z1
    @key p221/abs2/z2 -/
def seBesondereMehrheitNoetig (form : Gruendungsform) (mitbestimmt gesamt : Nat) : Bool :=
  match form with
  | .verschmelzung => decide (gesamt ≤ 4 * mitbestimmt)
  | .holding => decide (gesamt ≤ 2 * mitbestimmt)
  | .tochter => decide (gesamt ≤ 2 * mitbestimmt)
  | .umwandlung => false

/-- Ergebnis eines Beschlusses über eine Vereinbarung. -/
inductive Beschlussergebnis where
  /-- Angenommen. -/
  | angenommen
  /-- Nicht angenommen. -/
  | abgelehnt
  /-- Offen (Lesart der Mehrheit). -/
  | offen
  /-- Ein solcher Beschluss ist nicht möglich. -/
  | ausgeschlossen
  /-- Unmögliche Zahlen. -/
  | unmoeglich
  deriving DecidableEq

/-- Wertung als Beschlussergebnis. -/
def ergebnis : Wertung → Beschlussergebnis
  | .ja => .angenommen
  | .nein => .abgelehnt
  | .offen => .offen

/-- **§ 221 Abs 2 Satz 1 und Abs 3:** Beschluss über den Abschluss einer Vereinbarung. Mindert sie die Mitbestimmung, ist bei
    Umwandlung kein Beschluss möglich (Abs 3 mit § 230 Abs 3), sonst braucht es bei erreichter Schwelle zwei Drittel; in allen
    anderen Fällen die einfache Mehrheit nach Abs 1.
    @key p221/abs2/satz1
    @key p221/abs3 -/
def seAbschlussbeschluss (form : Gruendungsform) (mindert : Bool) (mitbestimmt gesamt : Nat) (a : Abstimmung) : Beschlussergebnis :=
  if moeglich a = false then .unmoeglich
  else if mindert = true ∧ form = .umwandlung then .ausgeschlossen
  else if mindert = true ∧ seBesondereMehrheitNoetig form mitbestimmt gesamt = true then ergebnis (seZweiDrittel a)
  else ergebnis (seEinfacheMehrheit a)

/-- **§ 221 Abs 4:** Ist es eine Minderung? Jedenfalls, wenn der Anteil in der SE (`neu` von `neuSitze`) kleiner ist als der
    höchste Anteil in den beteiligten Gesellschaften (`hoechst` von `hoechstSitze`); sonst nicht entschieden.
    @key p221/abs4 -/
def seIstMinderung (neu neuSitze hoechst hoechstSitze : Nat) : Wertung :=
  if neuSitze = 0 ∨ hoechstSitze = 0 then offen
  else if neu * hoechstSitze < hoechst * neuSitze then ja else offen

/-- Gründe, aus denen die Tätigkeitsdauer des Gremiums endet (§ 222 Abs 2). -/
inductive GremiumEnde where
  /-- Beschluss, nicht zu verhandeln oder abzubrechen (§ 227 Abs 1). -/
  | abbruchbeschluss
  /-- Gericht erklärt die Errichtung für ungültig. -/
  | gericht
  /-- Abschluss einer Vereinbarung; bestimmt sie etwas anderes? -/
  | vereinbarung (bestimmtAnderes : Bool)
  /-- Vereinbarung, die gesetzlichen Regeln anzuwenden (§ 232 Abs 1 Z 1). -/
  | gesetzlicheRegelnVereinbart
  /-- Ablauf des Verhandlungszeitraums (§ 226) ohne Vereinbarung. -/
  | fristablauf
  deriving DecidableEq

/-- **§ 222 Abs 2:** Beendet dieser Grund die Tätigkeit? Bestimmt die Vereinbarung etwas anderes, entscheidet sie (`offen`).
    @key p222/abs2 -/
def seGremiumEndet : GremiumEnde → Wertung
  | .abbruchbeschluss => ja
  | .gericht => ja
  | .vereinbarung false => ja
  | .vereinbarung true => offen
  | .gesetzlicheRegelnVereinbart => ja
  | .fristablauf => ja

/-- **§ 222 Abs 1:** Beginn mit dem Tag der Konstituierung.
    @key p222/abs1 -/
def seGremiumTaetigAb (konstituiert tag : Datum) : Bool := konstituiert.le tag

/-- Fristende einer Klage oder der Hinweis, dass Sonderregeln von 2020 nicht geprüft sind. -/
inductive Klageende where
  /-- Letzter Tag. -/
  | am (tag : Nat)
  /-- Frist im Frühjahr 2020: nicht geprüft. -/
  | ungeprueft2020
  /-- Vor dem 8. Oktober 2004 gibt es den VI. Teil nicht. -/
  | vorGeltung
  deriving DecidableEq

/-- **§§ 222 Abs 2 Z 2, 223 Abs 2 Z 5 (ebenso § 237) mit § 169:** Ein Monat ab Konstituierung, verschoben nach § 33 Abs 2 AVG. -/
def seKlageEnde (k : Kalender) (konstituiert : Datum) : Klageende :=
  if konstituiert.lt seGeltungAb then .vorGeltung
  else if Datum.le konstituiert ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 16⟩ (konstituiert.plusMonate 1) then .ungeprueft2020
  else .am (fristEndeMonate k konstituiert 1)

/-- Ist die Klage rechtzeitig, wenn sie an diesem Tag zur Post gegeben (oder bei Gericht eingebracht) wird? Postlauf
    nicht gerechnet (RS0052030, Analogie). -/
def seKlageRechtzeitig (k : Kalender) (konstituiert : Datum) (uebergabe : Nat) : Wertung :=
  match seKlageEnde k konstituiert with
  | .am ende => ofBool (decide (uebergabe ≤ ende))
  | .ungeprueft2020 => offen
  | .vorGeltung => offen

/-- **§ 223 Abs 1:** Die Mitgliedschaft beginnt mit der Bekanntgabe des Entsendungsbeschlusses.
    @key p223/abs1 -/
def seGremiumMitgliedAb (bekanntgabe tag : Datum) : Bool := bekanntgabe.le tag

/-- Gründe des Erlöschens (§ 223 Abs 2 Z 1 bis 5). -/
inductive MitgliedEnde where
  /-- Die Tätigkeitsdauer endet. -/
  | dauerEndet
  /-- Rücktritt. -/
  | ruecktritt
  /-- Abberufung durch das entsendende Organ. -/
  | abberufung
  /-- Betrieb oder Unternehmen scheidet aus. -/
  | ausscheiden
  /-- Gericht erklärt den Entsendungsbeschluss für ungültig. -/
  | gerichtUngueltig
  deriving DecidableEq

/-- Als was jemand entsandt wurde (§ 223 Abs 2 Z 3: ‚Betriebsrat bzw. ... Berufsvereinigung‘). -/
inductive Entsendungsart where
  /-- Als Betriebsratsmitglied. -/
  | betriebsratsmitglied
  /-- Als Funktionär oder Arbeitnehmer der Berufsvereinigung. -/
  | berufsvereinigung
  deriving DecidableEq

/-- **§ 223 Abs 2 Z 3:** Muss das entsendende Organ abberufen? Beim Ende der Funktion, in der entsandt wurde: als
    Betriebsratsmitglied die Mitgliedschaft zum Betriebsrat, sonst die Tätigkeit bei der Berufsvereinigung.
    @key p223/abs2/z3 -/
def seAbberufungPflicht (art : Entsendungsart) (mitgliedschaftBetriebsratEndet taetigkeitBerufsvereinigungEndet : Bool) : Bool :=
  match art with
  | .betriebsratsmitglied => mitgliedschaftBetriebsratEndet
  | .berufsvereinigung => taetigkeitBerufsvereinigungEndet

/-- **§ 223 Abs 3:** Ist ein neues Mitglied zu entsenden? Bei Z 2 bis 5, nicht beim Ende der Tätigkeitsdauer.
    @key p223/abs3 -/
def seNachbesetzung : MitgliedEnde → Bool
  | .dauerEndet => false
  | _ => true

/-- Arten von Kosten des Verhandlungsgremiums. -/
inductive Kosten where
  /-- Sitzungen und vorbereitende Sitzungen. -/
  | sitzungen
  /-- Dolmetsch. -/
  | dolmetsch
  /-- Ein Sachverständiger. -/
  | ersterSachverstaendiger
  /-- Ein weiterer Sachverständiger. -/
  | weitererSachverstaendiger
  /-- Aufenthalt und Reise der Mitglieder. -/
  | aufenthaltUndReise
  /-- Sonstige Verwaltungsausgaben. -/
  | sonstige
  deriving DecidableEq

/-- **§ 224 Abs 2:** Von den beteiligten Gesellschaften zu tragen? Die genannten Posten ja, andere, soweit erforderlich.
    @key p224/abs2 -/
def seKostenTragen (k : Kosten) (erforderlich : Wertung) : Wertung :=
  match k with
  | .sitzungen => ja
  | .dolmetsch => ja
  | .ersterSachverstaendiger => ja
  | .aufenthaltUndReise => ja
  | .weitererSachverstaendiger => erforderlich
  | .sonstige => erforderlich

/-- **§ 226 Abs 1 und 2:** Ende des Verhandlungszeitraums: sechs Monate ab Konstituierung; einvernehmlich bis zu einem Jahr ab
    Konstituierung (nie kürzer als sechs Monate). Vor dem 8. Oktober 2004 keine Antwort.
    @key p226/abs1
    @key p226/abs2 -/
def seVerhandlungsende (konstituiert : Datum) (verlaengertBis : Option Datum) : Option Datum :=
  if konstituiert.lt seGeltungAb then none else
  let sechs := konstituiert.plusMonate 6
  let jahr := konstituiert.plusMonate 12
  match verlaengertBis with
  | none => some sechs
  | some v => some (if v.lt sechs then sechs else if jahr.lt v then jahr else v)

/-- Ist der Abschluss an diesem Tag rechtzeitig? Nach dem Zeitraum nein; an einem freien letzten Tag bis zum nächsten Werktag offen.
    Ein Abschluss vor der Konstituierung ist unmöglich (`offen`). -/
def seVereinbarungRechtzeitig (k : Kalender) (konstituiert : Datum) (verlaengertBis : Option Datum) (abschluss : Datum) : Wertung :=
  match seVerhandlungsende konstituiert verlaengertBis with
  | none => offen
  | some ende =>
    if abschluss.lt konstituiert then offen
    else if abschluss.toTag ≤ ende.toTag then ja
    else if abschluss.toTag ≤ verschiebe k maxVerschiebung ende.toTag then offen
    else nein

/-- **§ 227 Abs 2:** Ist der Beschluss nach Abs 1 ausgeschlossen? Nur bei der Umwandlung, wenn in der umzuwandelnden Gesellschaft
    Mitbestimmung besteht.
    @key p227/abs2 -/
def seAbbruchAusgeschlossen227 (form : Gruendungsform) (mitbestimmungBesteht : Bool) : Bool :=
  form = .umwandlung && mitbestimmungBesteht

/-- **§ 227 Abs 1 und 2:** Beschluss, nicht zu verhandeln oder abzubrechen: zwei Drittel; bei Umwandlung ausgeschlossen, wenn in
    der umzuwandelnden Gesellschaft Mitbestimmung besteht.
    @key p227/abs1
    @key p227/abs2 -/
def seAbbruchbeschluss (form : Gruendungsform) (mitbestimmungBesteht : Bool) (a : Abstimmung) : Beschlussergebnis :=
  if moeglich a = false then .unmoeglich
  else if seAbbruchAusgeschlossen227 form mitbestimmungBesteht then .ausgeschlossen
  else ergebnis (seZweiDrittel a)

/-- **§ 227 Abs 3 Satz 1:** Ist das Gremium (wieder) einzuberufen? Antrag von mindestens 10 % der Arbeitnehmer, frühestens zwei
    Jahre nach dem Beschluss, früher nur bei vereinbarter kürzerer Frist. Am Jahrestag selbst `offen`; ebenso bei unmöglichen
    Zahlen (keine Arbeitnehmer, mehr Antragende als Arbeitnehmer) und für Beschlüsse vor dem 8. Oktober 2004.
    @key p227/abs3/satz1 -/
def seWiedereinberufung (antragende arbeitnehmer : Nat) (beschluss einberufung : Datum) (kuerzereFrist : Option Datum) : Wertung :=
  let zwei := beschluss.plusJahre 2
  let ende := match kuerzereFrist with
    | some e => if e.lt zwei then e else zwei
    | none => zwei
  if beschluss.lt seGeltungAb ∨ arbeitnehmer = 0 ∨ arbeitnehmer < antragende then offen
  else if 10 * antragende < arbeitnehmer then nein
  else if ende.lt einberufung then ja
  else if einberufung.lt ende then nein
  else offen

/-- **§ 227 Abs 4:** Fällt das 3. Hauptstück (gesetzliche Beteiligung) weg? Bei Abbruchbeschluss, oder wenn in den nach Abs 3
    eingeleiteten Verhandlungen keine Vereinbarung zustande kommt.
    @key p227/abs4 -/
def seDrittesHauptstueckAusgeschlossen (abbruchbeschluss wiederaufnahmeGescheitert : Bool) : Bool :=
  abbruchbeschluss || wiederaufnahmeGescheitert

/-! ## Grenzfälle -/

/-- **Satz (§ 221 Abs 1):** Mehrheit aller Mitglieder und Arbeitnehmer: ja. Nur Mehrheit der abgegebenen: offen. Stimmengleichheit
    oder nur die Stimmen, aber nicht die Arbeitnehmer: nein. -/
theorem arbvg_se_einfache_mehrheit :
    seEinfacheMehrheit ⟨10, 6, 4, 1000, 600, 400, 2⟩ = ja ∧ seEinfacheMehrheit ⟨10, 4, 3, 1000, 600, 300, 2⟩ = offen ∧
    seEinfacheMehrheit ⟨10, 5, 5, 1000, 600, 400, 2⟩ = nein ∧ seEinfacheMehrheit ⟨10, 6, 4, 1000, 500, 500, 2⟩ = nein ∧
    seEinfacheMehrheit ⟨10, 5, 4, 1000, 600, 400, 2⟩ = offen := by decide

/-- **Satz (§§ 221 und 227):** Leere Abstimmungen, mehr Stimmen oder Vertretene als insgesamt, Vertretene ohne Stimme und mehr
    Staaten als Zustimmende sind keine Entscheidung. -/
theorem arbvg_se_abstimmung_unmoeglich :
    seZweiDrittel ⟨0, 0, 0, 0, 0, 0, 2⟩ = offen ∧ seEinfacheMehrheit ⟨0, 0, 0, 0, 0, 0, 0⟩ = offen ∧
    seAbbruchbeschluss .holding false ⟨0, 0, 0, 0, 0, 0, 2⟩ = .unmoeglich ∧
    seZweiDrittel ⟨10, 0, 10, 1000, 700, 300, 2⟩ = offen ∧ seZweiDrittel ⟨10, 10, 0, 1000, 700, 300, 2⟩ = offen ∧
    seZweiDrittel ⟨10, 1, 0, 1000, 700, 0, 2⟩ = offen ∧ seZweiDrittel ⟨10, 7, 3, 1000, 700, 301, 2⟩ = offen ∧
    seEinfacheMehrheit ⟨10, 7, 4, 1000, 600, 400, 2⟩ = offen ∧ seZweiDrittel ⟨10, 7, 3, 0, 0, 0, 2⟩ = offen ∧
    seEinfacheMehrheit ⟨0, 0, 0, 1000, 0, 0, 0⟩ = offen ∧ seEinfacheMehrheit ⟨10, 0, 10, 1000, 700, 300, 0⟩ = offen := by decide

/-- **Satz (§§ 221 und 227), mögliche Randfälle:** Ein einziges Mitglied mit einem Arbeitnehmer, Zustimmung aus so vielen Staaten
    wie Stimmen, keine Ja-Stimme und eine einzige Gegenstimme sind gültige Abstimmungen. -/
theorem arbvg_se_abstimmung_moeglich :
    seEinfacheMehrheit ⟨1, 1, 0, 1, 1, 0, 1⟩ = ja ∧ seZweiDrittel ⟨3, 2, 0, 300, 300, 0, 2⟩ = ja ∧
    seEinfacheMehrheit ⟨10, 0, 10, 1000, 0, 700, 0⟩ = nein ∧ seEinfacheMehrheit ⟨10, 6, 1, 1000, 600, 100, 2⟩ = ja := by decide

/-- **Satz (§§ 221 Abs 2, 227 Abs 1):** Sieben von zehn mit 700 von 1000 Arbeitnehmern aus zwei Staaten genügen; aus einem Staat
    nicht; sechs von zehn bei voller Abstimmung nicht; 66 % der Arbeitnehmer nicht; Enthaltungen machen offen. -/
theorem arbvg_se_zwei_drittel :
    seZweiDrittel ⟨10, 7, 3, 1000, 700, 300, 2⟩ = ja ∧ seZweiDrittel ⟨10, 7, 3, 1000, 700, 300, 1⟩ = nein ∧
    seZweiDrittel ⟨10, 6, 4, 1000, 700, 300, 2⟩ = nein ∧ seZweiDrittel ⟨10, 7, 3, 1000, 666, 334, 2⟩ = nein ∧
    seZweiDrittel ⟨9, 6, 3, 900, 600, 300, 2⟩ = ja ∧ seZweiDrittel ⟨10, 6, 0, 1000, 600, 0, 2⟩ = offen ∧
    seZweiDrittel ⟨10, 6, 3, 1000, 600, 300, 2⟩ = offen := by decide

/-- **Satz (§ 221 Abs 2 Satz 2):** Die Schwellen beidseitig: 25 % bei Verschmelzung, 50 % bei Holding und Tochter. -/
theorem arbvg_se_minderung_schwellen :
    seBesondereMehrheitNoetig .verschmelzung 250 1000 = true ∧ seBesondereMehrheitNoetig .verschmelzung 249 1000 = false ∧
    seBesondereMehrheitNoetig .holding 500 1000 = true ∧ seBesondereMehrheitNoetig .holding 499 1000 = false ∧
    seBesondereMehrheitNoetig .tochter 500 1000 = true ∧ seBesondereMehrheitNoetig .tochter 499 1000 = false ∧
    seBesondereMehrheitNoetig .umwandlung 1000 1000 = false := by decide

/-- **Satz (§ 221 Abs 2 und 3):** Ab der Schwelle braucht die Minderung zwei Drittel, darunter reicht die einfache Mehrheit; bei
    Umwandlung ist sie ausgeschlossen, ohne Minderung nicht. -/
theorem arbvg_se_abschlussbeschluss :
    seAbschlussbeschluss .verschmelzung true 250 1000 ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .abgelehnt ∧
    seAbschlussbeschluss .verschmelzung true 249 1000 ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .angenommen ∧
    seAbschlussbeschluss .umwandlung true 1000 1000 ⟨10, 10, 0, 1000, 1000, 0, 3⟩ = .ausgeschlossen ∧
    seAbschlussbeschluss .umwandlung false 1000 1000 ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .angenommen ∧
    seAbschlussbeschluss .holding true 800 1000 ⟨10, 7, 3, 1000, 700, 300, 2⟩ = .angenommen ∧
    seAbschlussbeschluss .holding false 800 1000 ⟨10, 11, 0, 1000, 1000, 0, 2⟩ = .unmoeglich ∧
    seAbschlussbeschluss .holding false 800 1000 ⟨10, 6, 0, 1000, 1001, 0, 2⟩ = .unmoeglich ∧
    seAbschlussbeschluss .holding false 800 1000 ⟨10, 6, 5, 1000, 600, 400, 2⟩ = .unmoeglich ∧
    seAbschlussbeschluss .holding false 800 1000 ⟨10, 6, 4, 1000, 600, 500, 2⟩ = .unmoeglich := by decide

/-- **Satz (§ 221 Abs 4):** Weniger als der höchste Anteil ist Minderung, gleich viel oder mehr ist nicht entschieden. -/
theorem arbvg_se_minderung :
    seIstMinderung 3 10 1 3 = ja ∧ seIstMinderung 1 3 1 3 = offen ∧ seIstMinderung 4 10 1 3 = offen ∧
    seIstMinderung 0 1 1 3 = ja ∧ seIstMinderung 0 3 1 1 = ja ∧ seIstMinderung 0 0 1 3 = offen ∧ seIstMinderung 1 3 0 0 = offen := by decide

/-- **Satz (§ 222):** Jeder der genannten Gründe beendet die Tätigkeit, nur eine abweichende Vereinbarung lässt es offen; vor der
    Konstituierung ist das Gremium nicht tätig. -/
theorem arbvg_se_gremium_ende :
    seGremiumEndet .abbruchbeschluss = ja ∧ seGremiumEndet .gericht = ja ∧ seGremiumEndet (.vereinbarung false) = ja ∧
    seGremiumEndet (.vereinbarung true) = offen ∧ seGremiumEndet .gesetzlicheRegelnVereinbart = ja ∧
    seGremiumEndet .fristablauf = ja ∧ seGremiumTaetigAb ⟨2026, 4, 10⟩ ⟨2026, 4, 9⟩ = false ∧
    seGremiumTaetigAb ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ = true ∧
    seGremiumMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ seGremiumMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by decide

/-- **Satz (§ 223 Abs 2 und 3):** Abberufen muss das Organ beim Ende der Funktion, in der entsandt wurde; als Betriebsratsmitglied
    Entsandte trifft das Ende einer Nebentätigkeit bei der Berufsvereinigung nicht. Nachbesetzt wird bei jedem Grund außer dem
    Ende der Tätigkeitsdauer. -/
theorem arbvg_se_nachbesetzung :
    seAbberufungPflicht .betriebsratsmitglied true false = true ∧ seAbberufungPflicht .betriebsratsmitglied false true = false ∧
    seAbberufungPflicht .berufsvereinigung false true = true ∧ seAbberufungPflicht .berufsvereinigung true false = false ∧
    seNachbesetzung .dauerEndet = false ∧ seNachbesetzung .ruecktritt = true ∧ seNachbesetzung .abberufung = true ∧
    seNachbesetzung .ausscheiden = true ∧ seNachbesetzung .gerichtUngueltig = true := by decide

/-- **Satz (§ 224 Abs 2):** Genannte Posten sind zu tragen, auch wenn jemand die Erforderlichkeit bestreitet; der weitere
    Sachverständige nur, soweit erforderlich. -/
theorem arbvg_se_kosten_genannt :
    seKostenTragen .sitzungen nein = ja ∧ seKostenTragen .dolmetsch nein = ja ∧ seKostenTragen .ersterSachverstaendiger nein = ja ∧
    seKostenTragen .aufenthaltUndReise nein = ja ∧ seKostenTragen .weitererSachverstaendiger offen = offen ∧
    seKostenTragen .weitererSachverstaendiger nein = nein ∧ seKostenTragen .sonstige ja = ja := by decide

/-- **Satz (§ 226):** Konstituiert am 15. Jänner 2026: sechs Monate bis 15. Juli, höchstens bis 15. Jänner 2027; eine zu kurze
    Verlängerung verkürzt nichts, eine zu lange wird gekappt. -/
theorem arbvg_se_verlaengerung_hoechstens_ein_jahr :
    seVerhandlungsende ⟨2026, 1, 15⟩ none = some ⟨2026, 7, 15⟩ ∧
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2026, 9, 1⟩) = some ⟨2026, 9, 1⟩ ∧
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2027, 1, 16⟩) = some ⟨2027, 1, 15⟩ ∧
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2027, 1, 15⟩) = some ⟨2027, 1, 15⟩ ∧
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2026, 2, 1⟩) = some ⟨2026, 7, 15⟩ ∧
    seVerhandlungsende ⟨2004, 10, 7⟩ none = none ∧ seVerhandlungsende ⟨2004, 10, 8⟩ none = some ⟨2005, 4, 8⟩ ∧
    seVereinbarungRechtzeitig kalender2026 ⟨2004, 10, 7⟩ none ⟨2004, 12, 1⟩ = offen ∧
    seVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 2, 14⟩ = offen := by decide +kernel

/-- **Satz (§ 226):** Der 15. August 2026 ist ein Samstag und Feiertag: Am 15. rechtzeitig, am Montag, 17. August offen, am
    18. nicht mehr. -/
theorem arbvg_se_vereinbarung_am_freien_tag :
    seVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 8, 15⟩ = ja ∧
    seVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 8, 17⟩ = offen ∧
    seVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 8, 18⟩ = nein := by decide +kernel

/-- **Satz (§ 169 mit § 33 AVG):** Konstituiert am 10. April 2026: Ende Montag, 11. Mai (der 10. ist Sonntag). Übergabe an die
    Post an diesem Tag rechtzeitig, am 12. nicht. -/
theorem arbvg_se_klage_fristende :
    seKlageEnde kalender2026 ⟨2026, 4, 10⟩ = .am (tagNr 2026 5 11) ∧
    seKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (tagNr 2026 5 11) = ja ∧
    seKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (tagNr 2026 5 12) = nein := by decide +kernel

/-- **Satz (Frühjahr 2020):** Fristen, die die Zeit von 16. März bis 30. April 2020 berühren, gelten als ungeprüft; davor und
    danach wird gerechnet. -/
theorem arbvg_se_klage_2020 :
    seKlageEnde kalender2026 ⟨2020, 3, 1⟩ = .ungeprueft2020 ∧ seKlageEnde kalender2026 ⟨2020, 2, 16⟩ = .ungeprueft2020 ∧ seKlageEnde kalender2026 ⟨2020, 4, 30⟩ = .ungeprueft2020 ∧
    seKlageEnde kalender2026 ⟨2020, 5, 1⟩ ≠ .ungeprueft2020 ∧ seKlageEnde kalender2026 ⟨2020, 2, 15⟩ ≠ .ungeprueft2020 ∧
    seKlageRechtzeitig kalender2026 ⟨2020, 3, 20⟩ 0 = offen ∧ seKlageEnde kalender2026 ⟨2004, 10, 7⟩ = .vorGeltung ∧
    seKlageRechtzeitig kalender2026 ⟨2004, 10, 7⟩ 0 = offen ∧ seKlageEnde kalender2026 ⟨2004, 10, 8⟩ ≠ .vorGeltung := by
  decide +kernel

/-- **Satz (§ 227 Abs 1 und 2):** Bei Umwandlung mit Mitbestimmung ausgeschlossen, ohne sie oder bei anderer Gründung möglich. -/
theorem arbvg_se_abbruchbeschluss :
    seAbbruchbeschluss .umwandlung true ⟨10, 10, 0, 1000, 1000, 0, 3⟩ = .ausgeschlossen ∧
    seAbbruchbeschluss .umwandlung false ⟨10, 7, 3, 1000, 700, 300, 2⟩ = .angenommen ∧
    seAbbruchbeschluss .verschmelzung true ⟨10, 7, 3, 1000, 700, 300, 2⟩ = .angenommen ∧
    seAbbruchbeschluss .holding false ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .abgelehnt ∧
    seAbbruchbeschluss .holding false ⟨10, 11, 0, 1000, 1000, 0, 2⟩ = .unmoeglich := by decide

/-- **Satz (§ 227 Abs 3):** 10 % genügen, eine Person weniger nicht; vor dem Jahrestag nein, danach ja, am Tag selbst offen; eine
    kürzere Frist zieht den Zeitpunkt vor, eine längere nicht. -/
theorem arbvg_se_wiedereinberufung :
    seWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = ja ∧
    seWiedereinberufung 99 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = nein ∧
    seWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ none = offen ∧
    seWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2028, 2, 29⟩ none = nein ∧
    seWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) = ja ∧
    seWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ (some ⟨2029, 1, 1⟩) = ja ∧
    seWiedereinberufung 0 0 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = offen ∧
    seWiedereinberufung 1001 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = offen ∧
    seWiedereinberufung 1000 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = ja ∧
    seWiedereinberufung 100 1000 ⟨2004, 10, 7⟩ ⟨2028, 3, 2⟩ none = offen := by decide +kernel

/-- **Satz (§ 227 Abs 4):** Jeder der beiden Wege schließt die gesetzliche Beteiligung aus. -/
theorem arbvg_se_ausschluss_dritteshauptstueck :
    seDrittesHauptstueckAusgeschlossen true false = true ∧ seDrittesHauptstueckAusgeschlossen false true = true ∧
    seDrittesHauptstueckAusgeschlossen false false = false := by decide

end AustrianLawLean.ArbVG.SeBeschluesse221
