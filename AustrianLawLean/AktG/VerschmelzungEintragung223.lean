import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Verschmelzung, Kapitalerhöhung, Anmeldung und Wirkungen (§§ 223 bis 225b AktG)

Die übernehmende Gesellschaft gibt den Aktionären der übertragenden in der Regel eigene Aktien, oft aus einer **Kapitalerhöhung**, manchmal gar keine. Dann wird die Verschmelzung beim Firmenbuch
angemeldet und eingetragen. Mit der Eintragung bei der übernehmenden Gesellschaft geht das Vermögen samt Schulden im Ganzen über (**Gesamtrechtsnachfolge**), die übertragende Gesellschaft erlischt.
Ein **Treuhänder** nimmt die neuen Aktien und Zuzahlungen für die Aktionäre in Empfang. Die Überprüfung des Umtauschverhältnisses durch ein Gericht und der Gläubigerschutz (§§ 225c bis 234) sind das Paket 7b.
Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem Beginn der gelesenen Fassung ist die Antwort `none`.

Die Wirkungen der Eintragung und die Verschmelzung von der Mutter auf die Tochter rechnen wie `GmbHG.Verschmelzung96` (`wirkung96`, `eintragungDownstream96`).

Fassung: RIS, geltende Fassung am 25. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 223 (`NOR40130156`), seit 1. August 2011, § 224 (`NOR40109370`), seit 1. August 2009, § 225 (`NOR40194647`), seit 3. Jänner 2018, § 225a (`NOR12038732`) und § 225b (`NOR12038733`), beide seit 1. Juli 1996.
Die Vorfassungen werden nicht gerechnet.

Zitate:
* **§ 223 AktG:**
  * § 223 Abs 1 Satz 1 AktG: „Erhöht die übernehmende Gesellschaft zur Durchführung der Verschmelzung das Grundkapital, so sind § 149 Abs. 4, § 151 Abs. 2, §§ 152, 153, § 154 Abs. 1 sowie § 155 Abs. 2 und Abs. 3 Z 1 nicht anzuwenden; dies gilt auch dann, wenn das Grundkapital durch Ausgabe neuer Aktien auf Grund der Ermächtigung gemäß § 169 erhöht wird.“
  * § 223 Abs 1 Satz 2 AktG: „In diesem Fall ist außerdem § 170 Abs. 3 nicht anzuwenden.“
  * § 223 Abs 2 Satz 1 AktG: „Im Fall einer Kapitalerhöhung nach Abs. 1 hat bei der übernehmenden Gesellschaft eine Prüfung durch einen oder mehrere Prüfer stattzufinden; § 25 Abs. 3 bis 5, §§ 26, 27, 42 und 44 gelten sinngemäß.“
  * § 223 Abs 2 Satz 2 AktG: „Der Prüfer kann gleichzeitig Verschmelzungsprüfer sein.“
* **§ 224 AktG:**
  * § 224 Abs 1 Satz 1 AktG: „Die übernehmende Gesellschaft darf keine Aktien gewähren, soweit“
  * § 224 Abs 1 Z 1 AktG: „sie Aktien der übertragenden Gesellschaft besitzt;“
  * § 224 Abs 1 Z 2 AktG: „eine übertragende Gesellschaft eigene Aktien besitzt.“
  * § 224 Abs 2 Satz 1 AktG: „Die übernehmende Gesellschaft darf von der Gewährung von Aktien absehen, soweit“
  * § 224 Abs 2 Z 1 AktG: „die Gesellschafter sowohl an der übernehmenden als auch an der übertragenden Gesellschaft im gleichen Verhältnis unmittelbar oder mittelbar beteiligt sind, es sei denn, daß dies dem Verbot der Rückgewähr der Einlagen oder der Befreiung von Einlageverpflichtungen widerspricht;“
  * § 224 Abs 2 Z 2 AktG: „Gesellschafter der übertragenden Gesellschaft auf die Gewährung von Aktien verzichten.“
  * § 224 Abs 3 AktG: „Sofern die übertragende Gesellschaft Aktien an der übernehmenden Gesellschaft besitzt, sind diese, soweit erforderlich, zur Abfindung der Gesellschafter der übertragenden Gesellschaft zu verwenden.“
  * § 224 Abs 4 AktG: „Dem Besitz durch eine Gesellschaft steht der Besitz durch einen im eigenen Namen, jedoch für Rechnung dieser Gesellschaft handelnden Dritten gleich.“
  * § 224 Abs 5 AktG: „Leistet die übernehmende Gesellschaft bare Zuzahlungen, so dürfen diese zehn vom Hundert des auf die gewährten Aktien der übernehmenden Gesellschaft entfallenden anteiligen Betrages ihres Grundkapitals nicht übersteigen.“
* **§ 225 AktG:**
  * § 225 Abs 1 Satz 1 AktG: „Der Vorstand jeder Gesellschaft hat die Verschmelzung zur Eintragung beim Gericht, in dessen Sprengel seine Gesellschaft ihren Sitz hat, anzumelden.“
  * § 225 Abs 1 Satz 2 AktG: „Der Anmeldung der übernehmenden Gesellschaft sind in Urschrift, Ausfertigung oder beglaubigter Abschrift beizufügen:“
  * § 225 Abs 1 Z 1 AktG: „der Verschmelzungsvertrag;“
  * § 225 Abs 1 Z 2 AktG: „die Niederschriften der Verschmelzungsbeschlüsse;“
  * § 225 Abs 1 Z 3 AktG: „wenn die Verschmelzung einer behördlichen Genehmigung bedarf, die Genehmigungsurkunde;“
  * § 225 Abs 1 Z 4 AktG: „die Verschmelzungsberichte (§ 220a);“
  * § 225 Abs 1 Z 5 AktG: „die Prüfungsberichte (§ 220b);“
  * § 225 Abs 1 Z 6 AktG: „die Schlußbilanz der übertragenden Gesellschaft (§ 220 Abs. 3);“
  * § 225 Abs 1 Z 7 AktG: „den Nachweis der Veröffentlichung gemäß § 221a Abs. 1 oder 1a, es sei denn, daß bei den Hauptversammlungen alle Aktionäre erschienen oder vertreten waren und der Beschlußfassung nicht widersprochen haben.“
  * § 225 Abs 2 Satz 1 AktG: „Weiters sind dem Gericht, in dessen Sprengel die übernehmende Gesellschaft ihren Sitz hat, eine Erklärung des Vorstands jeder beteiligten Gesellschaft vorzulegen, daß eine Klage auf Anfechtung oder Feststellung der Nichtigkeit des Verschmelzungsbeschlusses innerhalb eines Monats nach der Beschlußfassung nicht erhoben oder zurückgezogen worden ist oder daß alle Aktionäre durch notariell beurkundete Erklärung auf eine solche Klage verzichtet haben.“
  * § 225 Abs 2 Satz 2 AktG: „Können diese Erklärungen nicht vorgelegt werden, so hat das Gericht gemäß § 19 FBG vorzugehen.“
  * § 225 Abs 2 Satz 3 AktG: „Verzichtet der Vorstand der übernehmenden Gesellschaft gemäß § 231 Abs. 1 auf die Einholung der Zustimmung der Hauptversammlung, so hat er überdies eine Erklärung abzugeben, daß die Aktionäre der übernehmenden Gesellschaft von ihrem Recht gemäß § 231 Abs. 3, die Einberufung einer Hauptversammlung zu verlangen, nicht Gebrauch gemacht oder auf dieses Recht schriftlich verzichtet haben.“
  * § 225 Abs 2a Satz 1 AktG: „Ist die übertragende Gesellschaft im Inland börsenotiert, so darf die Verschmelzung erst zur Eintragung angemeldet werden, nachdem unter Hinweis auf die geplante Verschmelzung innerhalb der letzten sechs Monate vor der Anmeldung oder unter Hinweis auf die gefassten Verschmelzungsbeschlüsse eine Angebotsunterlage nach dem 5. Teil des ÜbG veröffentlicht wurde.“
  * § 225 Abs 2a Satz 2 AktG: „Ein solches Angebot ist jedoch dann nicht erforderlich, wenn für die zu gewährenden Beteiligungspapiere der übernehmenden Gesellschaft die Zulassung und der Handel an zumindest einem geregelten Markt in einem EWR-Vertragsstaat gewährleistet sind, an dem für einen Widerruf der Zulassung zum Handel an diesem Markt mit § 38 Abs. 6 bis 8 BörseG 2018 gleichwertige Voraussetzungen gelten.“
  * § 225 Abs 3 Satz 1 AktG: „Wenn die übertragende und die übernehmende Gesellschaft ihren Sitz nicht im selben Sprengel haben, hat das Gericht, in dessen Sprengel die übertragende Gesellschaft ihren Sitz hat, die Beendigung seiner Zuständigkeit auszusprechen und dies dem Gericht, in dessen Sprengel die übernehmende Gesellschaft ihren Sitz hat, mitzuteilen.“
  * § 225 Abs 3 Satz 2 AktG: „Weiters hat es diesem Gericht von Amts wegen die bei ihm aufbewahrten Urkunden und sonstigen Schriftstücke zu übersenden.“
* **§ 225a AktG:**
  * § 225a Abs 1 Satz 1 AktG: „Das Gericht, in dessen Sprengel die übernehmende Gesellschaft ihren Sitz hat, hat die Verschmelzung bei allen beteiligten Gesellschaften gleichzeitig einzutragen; wird zur Durchführung der Verschmelzung das Grundkapital erhöht, so ist gleichzeitig mit der Verschmelzung der Beschluß über die Erhöhung des Grundkapitals sowie die Durchführung der Erhöhung des Grundkapitals einzutragen.“
  * § 225a Abs 1 Satz 2 AktG: „In den Eintragungen sind die Firmen aller übrigen beteiligten Gesellschaften unter Hinweis auf ihre Firmenbuchnummern anzugeben.“
  * § 225a Abs 2 Satz 1 AktG: „Die übertragende Gesellschaft hat einen Treuhänder für den Empfang der zu gewährenden Aktienurkunden und der allfälligen baren Zuzahlungen zu bestellen.“
  * § 225a Abs 2 Satz 2 AktG: „Die Verschmelzung darf erst eingetragen werden, wenn der Treuhänder dem Gericht, in dessen Sprengel die übernehmende Gesellschaft ihren Sitz hat, angezeigt hat, daß er im Besitz der Aktienurkunden und der allfälligen baren Zuzahlungen ist.“
  * § 225a Abs 2 Satz 3 AktG: „Die §§ 158 und 164 stehen der Ausgabe der Aktienurkunden an den Treuhänder nicht entgegen.“
  * § 225a Abs 3 Satz 1 AktG: „Mit der Eintragung der Verschmelzung bei der übernehmenden Gesellschaft treten folgende Rechtswirkungen ein:“
  * § 225a Abs 3 Z 1 Satz 1 AktG: „Das Vermögen der übertragenden Gesellschaft geht einschließlich der Schulden auf die übernehmende Gesellschaft über.“
  * § 225a Abs 3 Z 1 Satz 2 AktG: „Treffen bei einer Verschmelzung aus gegenseitigen Verträgen, die zur Zeit der Verschmelzung von keiner Seite vollständig erfüllt sind, Abnahme-, Lieferungs- oder ähnliche Verpflichtungen zusammen, die miteinander unvereinbar sind oder die beide zu erfüllen eine schwere Unbilligkeit für die übernehmende Gesellschaft bedeuten würde, so bestimmt sich der Umfang der Verpflichtungen nach Billigkeit unter Würdigung der vertraglichen Rechte aller Beteiligten.“
  * § 225a Abs 3 Z 2 Satz 1 AktG: „Die übertragende Gesellschaft erlischt.“
  * § 225a Abs 3 Z 2 Satz 2 AktG: „Einer besonderen Löschung der übertragenden Gesellschaft bedarf es nicht.“
  * § 225a Abs 3 Z 3 AktG: „Die Aktionäre der übertragenden Gesellschaft werden Aktionäre der übernehmenden Gesellschaft, soweit sich aus § 224 nichts anderes ergibt.“
  * § 225a Abs 3 Z 4 AktG: „Der Mangel der notariellen Beurkundung des Verschmelzungsvertrags wird geheilt.“
  * § 225a Abs 4 AktG: „Für den Umtausch der Aktien der übertragenden Gesellschaft gilt § 67, bei Zusammenlegung von Aktien § 179 über die Kraftloserklärung von Aktien sinngemäß; einer Genehmigung des Gerichts bedarf es nicht.“
* **§ 225b AktG:**
  * § 225b AktG: „Die Anfechtung des Beschlusses, durch den die Hauptversammlung einer beteiligten Gesellschaft dem Verschmelzungsvertrag zugestimmt hat, kann nicht darauf gestützt werden, daß das Umtauschverhältnis oder die allfälligen baren Zuzahlungen nicht angemessen festgelegt sind oder daß die in den Verschmelzungsberichten (§ 220a), den Prüfungsberichten (§ 220b) oder den Berichten der Aufsichtsräte (§ 220c) enthaltenen Erläuterungen des Umtauschverhältnisses oder der baren Zuzahlungen den gesetzlichen Bestimmungen nicht entsprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. und 25. Dezember 2026), `--gericht Justiz`, Rechtssätze: ‚AktG §223‘ und ‚§225b‘ keine, ‚§224‘ acht (gelesen), ‚§225‘ vier (gelesen: Spaltung und Umwandlung), ‚§225a‘ sechs (gelesen). Entscheidungstexte zu Einlagenrückgewähr und Treuhänder: die Trefferlisten gesehen, keine davon hier gelesen.

* **OGH RS0112744** (6Ob4/99b, `ECLI:AT:OGH0002:1999:RS0112744`), Verschmelzung von der Mutter auf die Tochter (GmbH): »Die Verschmelzung setzt einen positiven Verkehrswert des übertragenen Vermögens der Muttergesellschaft voraus.« Gerechnet über `eintragungDownstream96` (`eintragungDownstream224`).
* **OGH RS0112745** (6Ob4/99b, `ECLI:AT:OGH0002:1999:RS0112745`): »Die übernehmende Gesellschaft erwirbt Aktien, die im Wege der Gesamtrechtsnachfolge zulässigerweise (§ 65 Abs 1 Z 3 AktG) zu eigenen Aktien werden, welche sie aber unmittelbar an die Aktionäre der übertragenden Gesellschaft weiterleiten (auskehren) muß; dies ist schon im Verschmelzungsvertrag bei sonstiger Nichtigkeit festzulegen.«
  Sie leitet die Zulässigkeit der Down-Stream-Verschmelzung bei der AG ab.
* **OGH RS0125870** (6Ob226/09t, `ECLI:AT:OGH0002:2010:RS0125870`): »Das Verbot der Einlagenrückgewähr (§ 224 Abs 2 AktG) ist nur anzuwenden, sofern ein gewisser „Österreichbezug“ besteht.« Geht in die Wertung `widersprichtRueckgewaehrverbot` ein.
* **OGH RS0112749** (6Ob4/99b, `ECLI:AT:OGH0002:1999:RS0112749`): Das Firmenbuchgericht prüft die Werthaltigkeit des übertragenen Vermögens; vorzulegen ist die komplette, geprüfte Schlussbilanz.
* **OGH RS0123152** (1Ob130/07k, `ECLI:AT:OGH0002:2007:RS0123152`): »Die Gesamtrechtsnachfolge auf Grund von Verschmelzung erfasst auch vinkulierte Anteile an einer Kapitalgesellschaft.« Gerechnet in `wirkung96`.
* **OGH RS0122219 und RS0122220** (4Ob51/07i): Fortsetzung einer Kommanditgesellschaft mit dem Rechtsnachfolger und Verschmelzung in eine SE; nicht gerechnet.
* **OGH RS0108209** (6Ob124/97x, `ECLI:AT:OGH0002:1997:RS0108209`), zur Umwandlung: »Knüpft aber das Gesetz an eine solche Anmeldung materiellrechtliche Wirkungen, kann nur das Einlangen der Anmeldung beim Firmenbuchgericht ausschlaggebend sein.«

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚In diesem Fall‘ (§ 223 Abs 1 Satz 2):** Gelesen als der Fall der Erhöhung auf Grund der Ermächtigung nach § 169; dann ist außerdem § 170 Abs 3 nicht anzuwenden.
* **Verzicht und Rückgewährverbot (§ 224 Abs 2):** Die Einschränkung ‚es sei denn …‘ steht nur bei Z 1; der Verzicht nach Z 2 wird ohne sie gerechnet.
* **Down Stream bei der AG:** Die Voraussetzungen aus RS0112744 betreffen die GmbH; ob sie ebenso für die AG gelten, sagt der Rechtssatz nicht.
* **Treuhänder ohne Gegenleistung (§ 225a Abs 2):** Gelesen wird, dass es nur dann auf seine Anzeige ankommt, wenn Aktienurkunden oder Zuzahlungen zu gewähren sind.

## Befunde

* **Bei der Kapitalerhöhung für die Verschmelzung gelten einige Vorschriften über Kapitalerhöhungen nicht (`vorschriften223_beispiele`).**
* **Für Aktien der übertragenden Gesellschaft, die die übernehmende oder die übertragende selbst hält, gibt es keine neuen Aktien; bare Zuzahlungen sind auf ein Zehntel begrenzt (`aktien224_beispiele`).**
* **Die Erklärung, dass nicht geklagt wurde, kann erst nach einem Monat abgegeben werden (`anmeldung225_beispiele`).** Eine erst nach diesem Monat erhobene Klage hindert sie nicht.
* **Eine börsennotierte übertragende Gesellschaft braucht zuvor ein Übernahmeangebot (`boerse225_beispiele`).**
* **Eingetragen wird erst, wenn der Treuhänder die Aktien und das Geld hat (`eintragung225a_beispiele`).**
* **Mit der Eintragung geht alles über, die übertragende Gesellschaft erlischt; die fehlende Form wird geheilt (`wirkung225a_beispiele`).**
* **Ein zu niedriges Umtauschverhältnis ist kein Anfechtungsgrund (`anfechtung225b_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Pflicht, Recht oder Folge besteht, `ausgeschlossen` = sie ist ausgeschlossen, verboten oder nicht gewahrt, `nichtGeregelt` = der Text sagt nichts (bei einer Bedingung: erfüllt), `offen` = Wertung oder Lesart fehlt. (2) ‚Im Inland börsennotiert‘ und ‚gleichwertige Voraussetzungen‘ sind Eingaben oder Wertungen. (3) Geld in Cent, Aktien in Stück.

## Nicht modelliert

* Die §§ 25 bis 27, 42 und 44 (Prüfer), § 19 FBG, das ÜbG, § 67 und § 179 im Einzelnen; §§ 225c bis 234 (Paket 7b).
* @nicht-modelliert 10002070/p225a/abs1/satz2: Angabe der Firmen und Firmenbuchnummern in der Eintragung (Register).
* @nicht-modelliert 10002070/p225a/abs2/satz3: §§ 158 und 164 stehen der Ausgabe an den Treuhänder nicht entgegen (nicht modellierte Sperren aus Paket 5).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 223 bis 225b AktG, OGH RS0112744, RS0112745 und RS0125870 | `vorschriften223_beispiele`, `aktien224_beispiele`, `anmeldung225_beispiele`, `boerse225_beispiele`, `eintragung225a_beispiele`, `wirkung225a_beispiele`, `anfechtung225b_beispiele`

namespace AustrianLawLean.AktG.VerschmelzungEintragung223

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.GmbHG.Verschmelzung96 (Position96 wirkung96 Downstream96)

/-- Erster Tag der gelesenen Fassung des § 223. -/
def ab223 : Datum := ⟨2011, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 224. -/
def ab224 : Datum := ⟨2009, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 225. -/
def ab225 : Datum := ⟨2018, 1, 3⟩
/-- Erster Tag der gelesenen Fassungen der §§ 225a und 225b. -/
def ab225a : Datum := ⟨1996, 7, 1⟩

/-! ## Kapitalerhöhung (§ 223) -/

/-- Die Kapitalerhöhung der übernehmenden Gesellschaft. -/
inductive Erhoehung223 where
  | keine
  /-- Durch Beschluss der Hauptversammlung. -/
  | hauptversammlung
  /-- Durch Ausgabe neuer Aktien auf Grund der Ermächtigung nach § 169. -/
  | genehmigtesKapital
  deriving DecidableEq, Repr

/-- Die in § 223 genannten Vorschriften (und eine andere). -/
inductive Vorschrift223 where
  | p149abs4 | p151abs2 | p152 | p153 | p154abs1 | p155abs2 | p155abs3z1 | p170abs3 | andere
  deriving DecidableEq, Repr

/-- **§ 223 Abs 1:** Ist die Vorschrift bei dieser Erhöhung anzuwenden? Die aufgezählten nicht (`ausgeschlossen`), § 170 Abs 3 nur beim genehmigten Kapital nicht; im Übrigen sagt der Absatz nichts.
    * @key 10002070/p223/abs1/satz1
    * @key 10002070/p223/abs1/satz2 -/
def ausgeschlossen223 (tag : Datum) (e : Erhoehung223) (v : Vorschrift223) : Option Ausgang :=
  giltAb ab223 tag (match e, v with
    | .keine, _ => .nichtGeregelt
    | _, .andere => .nichtGeregelt
    | .genehmigtesKapital, .p170abs3 => .ausgeschlossen
    | _, .p170abs3 => .nichtGeregelt
    | _, _ => .ausgeschlossen)

/-- **§ 223 Abs 2 Satz 1:** Hat eine Prüfung durch Prüfer stattzufinden? Bei einer Erhöhung nach Abs 1 (die verwiesenen §§ 25 bis 27, 42 und 44 gelten sinngemäß).
    * @key 10002070/p223/abs2/satz1 -/
def pruefung223 (tag : Datum) (e : Erhoehung223) : Option Ausgang :=
  giltAb ab223 tag (folgeWenn (Wertung.ofBool (e != .keine)))

/-- **§ 223 Abs 2 Satz 2:** Darf der Prüfer zugleich Verschmelzungsprüfer sein? Ja (nur, wenn es die Prüfung gibt).
    * @key 10002070/p223/abs2/satz2 -/
def prueferDarfVerschmelzungsprueferSein223 (tag : Datum) (e : Erhoehung223) : Option Ausgang :=
  giltAb ab223 tag (folgeWenn (Wertung.ofBool (e != .keine)))

/-! ## Unterbleiben der Gewährung (§ 224) -/

/-- **§ 224 Abs 1 und 4:** Für wie viele Aktien der übertragenden Gesellschaft darf keine neue Aktie gewährt werden? Für jene, die die übernehmende Gesellschaft (`uebernehmende`) oder die übertragende
    selbst (`eigene`) hält, auch durch Dritte für ihre Rechnung (`…Dritte`), höchstens alle (`gesamt`).
    * @key 10002070/p224/abs1/satz1
    * @key 10002070/p224/abs1/z1
    * @key 10002070/p224/abs1/z2
    * @key 10002070/p224/abs4 -/
def ohneAktienGewaehrung224 (tag : Datum) (gesamt uebernehmende uebernehmendeDritte eigene eigeneDritte : Nat) : Option Nat :=
  giltAb ab224 tag (min gesamt (uebernehmende + uebernehmendeDritte + eigene + eigeneDritte))

/-- **§ 224 Abs 2:** Darf die übernehmende Gesellschaft von der Gewährung absehen? Bei Verzicht der Gesellschafter der übertragenden (Z 2) oder bei gleichem unmittelbarem oder mittelbarem Verhältnis, außer das
    widerspräche dem Verbot der Einlagenrückgewähr oder der Befreiung von Einlagepflichten (Z 1; Wertung, OGH RS0125870: nur bei Österreichbezug). Sonst sagt der Absatz nichts. Das Gesetz sagt
    ‚soweit‘: Die Antwort gilt nur für die Aktien, auf die der Grund zutrifft (beim Verzicht: die der verzichtenden Gesellschafter); die Funktion rechnet je Gruppe.
    * @key 10002070/p224/abs2/satz1
    * @key 10002070/p224/abs2/z1
    * @key 10002070/p224/abs2/z2 -/
def absehenDuerfen224 (tag : Datum) (gleichesVerhaeltnis : Bool) (widersprichtRueckgewaehrverbot : Wertung) (verzicht : Bool) : Option Ausgang :=
  giltAb ab224 tag (
    if verzicht then .besteht
    else if gleichesVerhaeltnis then (match widersprichtRueckgewaehrverbot with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)
    else .nichtGeregelt)

/-- **§ 224 Abs 3:** Wie viele der Aktien an der übernehmenden Gesellschaft, die die übertragende hält (`gehalten`), sind zur Abfindung zu verwenden? Soweit erforderlich.
    * @key 10002070/p224/abs3 -/
def zurAbfindung224 (tag : Datum) (gehalten erforderlich : Nat) : Option Nat :=
  giltAb ab224 tag (min gehalten erforderlich)

/-- Verschmelzung von der Mutter auf die Tochter (Down Stream): die Voraussetzungen nach OGH RS0112744 (`eintragungDownstream96`; RS0112745 zur AG). -/
def eintragungDownstream224 (tag : Datum) (d : Downstream96) : Option Ausgang :=
  (AustrianLawLean.GmbHG.Verschmelzung96.eintragungDownstream96 d).bind fun a => giltAb ab224 tag a

/-- **§ 224 Abs 5:** Dürfen die baren Zuzahlungen so hoch sein? Höchstens ein Zehntel des anteiligen Betrags des Grundkapitals, der auf die gewährten Aktien entfällt (Cent).
    * @key 10002070/p224/abs5 -/
def zuzahlungZulaessig224 (tag : Datum) (zuzahlungen anteiligerBetrag : Nat) : Option Ausgang :=
  giltAb ab224 tag (notwendigeBedingung (Wertung.ofBool (decide (zuzahlungen * 10 ≤ anteiligerBetrag))))

/-! ## Anmeldung (§ 225) -/

/-- Eine Beilage der Anmeldung der übernehmenden Gesellschaft (§ 225 Abs 1). -/
inductive Beilage225 where
  | verschmelzungsvertrag
  | niederschriftenDerBeschluesse
  | genehmigungsurkunde
  | verschmelzungsberichte
  | pruefungsberichte
  | schlussbilanz
  | veroeffentlichungsnachweis
  deriving DecidableEq, Repr

/-- **§ 225 Abs 1 Z 1 bis 7:** Was ist beizufügen? Die Genehmigungsurkunde nur bei behördlicher Genehmigung; der Veröffentlichungsnachweis nicht, wenn alle Aktionäre erschienen oder vertreten waren und
    nicht widersprochen haben. (Ob Berichte verzichtbar sind, regelt § 232: Paket 7b.)
    * @key 10002070/p225/abs1/satz2
    * @key 10002070/p225/abs1/z1
    * @key 10002070/p225/abs1/z2
    * @key 10002070/p225/abs1/z3
    * @key 10002070/p225/abs1/z4
    * @key 10002070/p225/abs1/z5
    * @key 10002070/p225/abs1/z6
    * @key 10002070/p225/abs1/z7 -/
def beilagen225 (tag : Datum) (genehmigungNoetig alleErschienenOhneWiderspruch : Bool) : Option (List Beilage225) :=
  giltAb ab225 tag ([.verschmelzungsvertrag, .niederschriftenDerBeschluesse] ++ (if genehmigungNoetig then [.genehmigungsurkunde] else []) ++
    [.verschmelzungsberichte, .pruefungsberichte, .schlussbilanz] ++ (if alleErschienenOhneWiderspruch then [] else [.veroeffentlichungsnachweis]))

/-- Wie eine Beilage vorgelegt wird. -/
inductive Vorlageform225 where
  | urschrift | ausfertigung | beglaubigteAbschrift | einfacheKopie
  deriving DecidableEq, Repr

/-- **§ 225 Abs 1 Satz 2:** Genügt die Form? Urschrift, Ausfertigung oder beglaubigte Abschrift.
    * @key 10002070/p225/abs1/satz2 -/
def beilagenForm225 (tag : Datum) (f : Vorlageform225) : Option Ausgang :=
  giltAb ab225 tag (notwendigeBedingung (Wertung.ofBool (f != .einfacheKopie)))

/-- **§ 225 Abs 1 Satz 1:** Meldet der Vorstand bei seinem Gericht an? Jeder Vorstand beim Gericht, in dessen Sprengel seine Gesellschaft ihren Sitz hat.
    * @key 10002070/p225/abs1/satz1 -/
def anmeldestelle225 (tag : Datum) (gerichtAmSitz : Bool) : Option Ausgang :=
  giltAb ab225 tag (notwendigeBedingung (Wertung.ofBool gerichtAmSitz))

/-- Stand der Klage auf Anfechtung oder Nichtigkeit. -/
inductive Klagestand225 where
  /-- Bis jetzt keine erhoben. -/
  | keine
  /-- Erhoben und wieder zurückgezogen. -/
  | zurueckgezogen
  /-- Am Tag `erhoben` erhoben und anhängig. -/
  | anhaengig (erhoben : KalenderTag)
  deriving DecidableEq, Repr

/-- **§ 225 Abs 2 Satz 1:** Ende des Monats nach der Beschlussfassung, binnen dessen die Klage erhoben sein müsste. -/
def klagemonatEnde225 (k : Fristkalender) (beschluss : KalenderTag) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k beschluss.val (fun d => Datum.plusMonate d 1)

/-- **§ 225 Abs 2 Satz 1:** Steht am Tag `tag` fest, dass im Monat nach dem Beschluss keine Klage erhoben wurde oder jede zurückgezogen ist? Ohne Stichtag; dieselbe Erklärung verlangt § 3 Abs 1 Z 7 UmwG.
    Vor dem Ende des Monats nur bei Verzicht aller, weil bis dahin noch jemand klagen kann, auch wenn eine erste Klage schon zurückgezogen ist. -/
def klagefreiStand225 (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (verzichtAllerNotariell : Bool) : Wertung :=
  let monatVorbei := Wertung.nicht ((klagemonatEnde225 k beschluss).rechtzeitig tag.val.toTag)
  if verzichtAllerNotariell then .ja
  else match klage with
    | .keine | .zurueckgezogen => monatVorbei
    | .anhaengig erhoben => Wertung.und (Wertung.nicht ((klagemonatEnde225 k beschluss).rechtzeitig erhoben.val.toTag)) monatVorbei

/-- **§ 225 Abs 2 Satz 1:** Kann der Vorstand am Tag `tag` die Erklärung abgeben? Ja bei Verzicht aller Aktionäre in notariell beurkundeter Erklärung; ohne Klage oder nach ihrer Zurückziehung erst nach
    Ablauf des Monats (bis zum Ende `nein`, am freien Tag offen); eine anhängige Klage, die binnen des Monats erhoben wurde, hindert (`nein`); eine danach erhobene nicht (nach dem Monat `ja`); ist offen,
    ob sie noch im Monat lag, ist die Antwort `offen`. Tag vor dem Beschluss: `none`.
    * @key 10002070/p225/abs2/satz1 -/
def erklaerungMoeglich225 (k : Fristkalender) (beschluss tag : KalenderTag) (klage : Klagestand225) (verzichtAllerNotariell : Bool) : Option Wertung :=
  if tag.val.toTag < beschluss.val.toTag then none
  else giltAb ab225 tag.val (klagefreiStand225 k beschluss tag klage verzichtAllerNotariell)

/-- **§ 225 Abs 2 Satz 2:** Muss das Gericht nach § 19 FBG vorgehen? Wenn die Erklärungen nicht vorgelegt werden können.
    * @key 10002070/p225/abs2/satz2 -/
def vorgehenNach19FBG225 (tag : Datum) (erklaerungenVorlegbar : Wertung) : Option Ausgang :=
  giltAb ab225 tag (folgeWenn (Wertung.nicht erklaerungenVorlegbar))

/-- **§ 225 Abs 2 Satz 3:** Braucht die übernehmende Gesellschaft die weitere Erklärung, und kann sie abgegeben werden? Hat der Vorstand nach § 231 Abs 1 auf die Zustimmung der Hauptversammlung verzichtet:
    Aktionäre haben die Einberufung nicht verlangt oder schriftlich darauf verzichtet (Wertung: `besteht` = Erklärung nötig und möglich, `ausgeschlossen` = nötig, aber nicht möglich).
    * @key 10002070/p225/abs2/satz3 -/
def weitereErklaerung225 (tag : Datum) (verzichtNach231Abs1 einberufungNichtVerlangt schriftlichVerzichtet : Bool) : Option Ausgang :=
  giltAb ab225 tag (
    if !verzichtNach231Abs1 then .nichtGeregelt
    else if einberufungNichtVerlangt || schriftlichVerzichtet then .besteht else .ausgeschlossen)

/-- Die veröffentlichte Angebotsunterlage (§ 225 Abs 2a). -/
structure Angebot225 where
  veroeffentlicht : KalenderTag
  /-- Sie weist auf die gefassten Verschmelzungsbeschlüsse hin (sonst auf die geplante Verschmelzung). -/
  hinweisAufBeschluesse : Bool

/-- **§ 225 Abs 2a:** Darf die Verschmelzung einer im Inland börsennotierten übertragenden Gesellschaft angemeldet werden? Nach einer Angebotsunterlage nach dem 5. Teil des ÜbG: bei Hinweis auf die Beschlüsse
    jederzeit, bei Hinweis auf den Plan nur, wenn sie in den letzten sechs Monaten vor der Anmeldung veröffentlicht wurde. Ohne Angebot, wenn die Aktien der übernehmenden an einem geregelten EWR-Markt mit
    gleichwertigem Schutz vor dem Widerruf gewährleistet sind (Wertung). Nicht börsennotiert: nicht geregelt.
    * @key 10002070/p225/abs2a/satz1
    * @key 10002070/p225/abs2a/satz2 -/
def anmeldbar225Abs2a (anmeldung : KalenderTag) (boersenotiert : Bool) (angebot : Option Angebot225) (gewaehrleisteterHandel : Wertung) : Option Ausgang :=
  let angebotGenuegt : Bool := match angebot with
    | none => false
    | some a => decide (a.veroeffentlicht.val.toTag ≤ anmeldung.val.toTag) &&
        (a.hinweisAufBeschluesse || decide ((monateZurueck anmeldung.val 6).toTag ≤ a.veroeffentlicht.val.toTag))
  giltAb ab225 anmeldung.val (
    if !boersenotiert then .nichtGeregelt
    else notwendigeBedingung (Wertung.oder (Wertung.ofBool angebotGenuegt) gewaehrleisteterHandel))

/-- Was das Gericht der übertragenden Gesellschaft nach § 225 Abs 3 zu tun hat. -/
inductive Akt225 where
  | zustaendigkeitBeenden
  | mitteilen
  | urkundenSenden
  deriving DecidableEq, Repr

/-- **§ 225 Abs 3:** Was tut das Gericht der übertragenden Gesellschaft? Bei verschiedenen Sprengeln: Zuständigkeit beenden, mitteilen, Urkunden übersenden; sonst nichts davon.
    * @key 10002070/p225/abs3/satz1
    * @key 10002070/p225/abs3/satz2 -/
def gerichtsakte225 (tag : Datum) (verschiedeneSprengel : Bool) : Option (List Akt225) :=
  giltAb ab225 tag (if verschiedeneSprengel then [.zustaendigkeitBeenden, .mitteilen, .urkundenSenden] else [])

/-! ## Eintragung und Wirkungen (§ 225a) -/

/-- Was das Gericht der übernehmenden Gesellschaft einträgt. -/
inductive Eintrag225a where
  | verschmelzungBeiAllen
  | erhoehungsbeschluss
  | durchfuehrungDerErhoehung
  deriving DecidableEq, Repr

/-- **§ 225a Abs 1 Satz 1:** Was ist gleichzeitig einzutragen? Die Verschmelzung bei allen beteiligten Gesellschaften, bei einer Kapitalerhöhung auch der Beschluss und die Durchführung.
    * @key 10002070/p225a/abs1/satz1 -/
def gleichzeitigeEintragungen225a (tag : Datum) (kapitalerhoehung : Bool) : Option (List Eintrag225a) :=
  giltAb ab225a tag ([.verschmelzungBeiAllen] ++ (if kapitalerhoehung then [.erhoehungsbeschluss, .durchfuehrungDerErhoehung] else []))

/-- **§ 225a Abs 2 Satz 1 und 2:** Darf eingetragen werden? Sind Aktienurkunden oder Zuzahlungen zu gewähren, braucht es den bestellten Treuhänder und seine Anzeige, dass er im Besitz ist; sonst ist die
    Eintragung von ihm nicht abhängig. `besteht` als Bedingung heißt ‚nicht geregelt‘.
    * @key 10002070/p225a/abs2/satz1
    * @key 10002070/p225a/abs2/satz2 -/
def eintragbarTreuhaender225a (tag : Datum) (etwasZuGewaehren treuhaenderBestellt anzeige : Bool) : Option Ausgang :=
  giltAb ab225a tag (notwendigeBedingung (Wertung.ofBool (!etwasZuGewaehren || (treuhaenderBestellt && anzeige))))

/-- **§ 225a Abs 3 (Einleitung), Z 1 Satz 1, Z 2 Satz 1:** Tritt die Wirkung am Tag `tag` ein? Ab der Eintragung bei der übernehmenden Gesellschaft gehen Vermögen und Schulden über und die übertragende
    erlischt (`wirkung96`).
    * @key 10002070/p225a/abs3/satz1
    * @key 10002070/p225a/abs3/z1/satz1
    * @key 10002070/p225a/abs3/z2/satz1 -/
def wirkung225a (eintragung : Option KalenderTag) (tag : KalenderTag) (p : Position96) : Option Ausgang :=
  giltAb ab225a tag.val (wirkung96 eintragung tag p)

/-- **§ 225a Abs 3 Z 1 Satz 2:** Bestimmt sich der Umfang von Verpflichtungen nach Billigkeit? Wenn Abnahme-, Lieferungs- oder ähnliche Verpflichtungen aus noch nicht vollständig erfüllten gegenseitigen
    Verträgen zusammentreffen, die unvereinbar sind oder deren beider Erfüllung für die übernehmende Gesellschaft eine schwere Unbilligkeit wäre.
    * @key 10002070/p225a/abs3/z1/satz2 -/
def billigkeit225a (tag : Datum) (beiderseitsNichtVollErfuellt aehnlicheVerpflichtungenTreffenZusammen : Bool) (unvereinbar schwereUnbilligkeit : Wertung) : Option Ausgang :=
  giltAb ab225a tag (folgeWenn (Wertung.und (Wertung.ofBool (beiderseitsNichtVollErfuellt && aehnlicheVerpflichtungenTreffenZusammen))
    (Wertung.oder unvereinbar schwereUnbilligkeit)))

/-- **§ 225a Abs 3 Z 2 Satz 2:** Braucht die übertragende Gesellschaft eine besondere Löschung? Nein.
    * @key 10002070/p225a/abs3/z2/satz2 -/
def besondereLoeschung225a (tag : Datum) : Option Ausgang := giltAb ab225a tag .ausgeschlossen

/-- **§ 225a Abs 3 Z 3:** Wird dieser Aktionär der übertragenden Gesellschaft Aktionär der übernehmenden? Ja, soweit § 224 für seine Aktien nichts anderes ergibt (`nachParagraf224Ausgenommen`: etwa eigene
    Aktien oder Verzicht).
    * @key 10002070/p225a/abs3/z3 -/
def wirdAktionaer225a (tag : Datum) (eingetragen nachParagraf224Ausgenommen : Bool) : Option Ausgang :=
  giltAb ab225a tag (
    if !eingetragen then .nichtGeregelt
    else if nachParagraf224Ausgenommen then .nichtGeregelt else .besteht)

/-- **§ 225a Abs 3 Z 4:** Ist der Mangel der notariellen Beurkundung geheilt? Mit der Eintragung.
    * @key 10002070/p225a/abs3/z4 -/
def formmangelGeheilt225a (tag : Datum) (eingetragen : Bool) : Option Ausgang :=
  giltAb ab225a tag (folgeWenn (Wertung.ofBool eingetragen))

/-- Was beim Umtausch der Aktien gilt. -/
inductive Umtauschregel225a where
  | p67
  | p179
  | gerichtsgenehmigung
  deriving DecidableEq, Repr

/-- **§ 225a Abs 4:** Gilt die Regel für den Umtausch? § 67 sinngemäß; bei Zusammenlegung § 179 über die Kraftloserklärung; eine Genehmigung des Gerichts ist nicht nötig.
    * @key 10002070/p225a/abs4 -/
def umtausch225a (tag : Datum) (zusammenlegung : Bool) (r : Umtauschregel225a) : Option Ausgang :=
  giltAb ab225a tag (match r with
    | .p67 => .besteht
    | .p179 => folgeWenn (Wertung.ofBool zusammenlegung)
    | .gerichtsgenehmigung => .ausgeschlossen)

/-! ## Ausschluss der Anfechtung (§ 225b) -/

/-- Worauf die Anfechtung des Zustimmungsbeschlusses gestützt wird. -/
inductive Anfechtungsgrund225b where
  | umtauschverhaeltnisUnangemessen
  | zuzahlungUnangemessen
  | erlaeuterungenInBerichtenMangelhaft
  | andere
  deriving DecidableEq, Repr

/-- **§ 225b:** Kann die Anfechtung darauf gestützt werden? Auf die Angemessenheit von Umtauschverhältnis oder Zuzahlungen und auf die Erläuterungen dazu in den Berichten nicht; über andere Gründe sagt
    der Paragraf nichts.
    * @key 10002070/p225b/t1 -/
def anfechtungsgrund225b (tag : Datum) (g : Anfechtungsgrund225b) : Option Ausgang :=
  giltAb ab225a tag (match g with
    | .andere => .nichtGeregelt
    | _ => .ausgeschlossen)

/-! ## Sätze -/

/-- **§ 223:** Bei der Erhöhung zur Verschmelzung gelten die aufgezählten Vorschriften nicht; § 170 Abs 3 nur bei genehmigtem Kapital nicht. -/
theorem vorschriften223_beispiele :
    ausgeschlossen223 ⟨2026, 12, 25⟩ .hauptversammlung .p153 = some .ausgeschlossen ∧ ausgeschlossen223 ⟨2026, 12, 25⟩ .genehmigtesKapital .p149abs4 = some .ausgeschlossen ∧
    ausgeschlossen223 ⟨2026, 12, 25⟩ .hauptversammlung .p155abs3z1 = some .ausgeschlossen ∧ ausgeschlossen223 ⟨2026, 12, 25⟩ .hauptversammlung .p170abs3 = some .nichtGeregelt ∧
    ausgeschlossen223 ⟨2026, 12, 25⟩ .genehmigtesKapital .p170abs3 = some .ausgeschlossen ∧ ausgeschlossen223 ⟨2026, 12, 25⟩ .hauptversammlung .andere = some .nichtGeregelt ∧
    ausgeschlossen223 ⟨2026, 12, 25⟩ .keine .p153 = some .nichtGeregelt ∧ pruefung223 ⟨2026, 12, 25⟩ .hauptversammlung = some .besteht ∧
    pruefung223 ⟨2026, 12, 25⟩ .keine = some .nichtGeregelt ∧ prueferDarfVerschmelzungsprueferSein223 ⟨2026, 12, 25⟩ .genehmigtesKapital = some .besteht ∧
    ausgeschlossen223 ⟨2011, 7, 31⟩ .hauptversammlung .p153 = none := by decide

/-- **§ 224:** 100 Aktien, 30 bei der Übernehmenden, 5 bei einem Dritten für sie, 10 eigene: 45 ohne neue Aktien. Höchstzuzahlung ein Zehntel: bei anteiligem Betrag 1 000 000 Cent genau 100 000 Cent. -/
theorem aktien224_beispiele :
    ohneAktienGewaehrung224 ⟨2026, 12, 25⟩ 100 30 5 10 0 = some 45 ∧ ohneAktienGewaehrung224 ⟨2026, 12, 25⟩ 40 30 5 10 0 = some 40 ∧
    absehenDuerfen224 ⟨2026, 12, 25⟩ true .nein false = some .besteht ∧ absehenDuerfen224 ⟨2026, 12, 25⟩ true .ja false = some .ausgeschlossen ∧
    absehenDuerfen224 ⟨2026, 12, 25⟩ true .offen false = some .offen ∧ absehenDuerfen224 ⟨2026, 12, 25⟩ false .ja true = some .besteht ∧
    absehenDuerfen224 ⟨2026, 12, 25⟩ false .nein false = some .nichtGeregelt ∧
    zurAbfindung224 ⟨2026, 12, 25⟩ 200 150 = some 150 ∧ zurAbfindung224 ⟨2026, 12, 25⟩ 100 150 = some 100 ∧
    zuzahlungZulaessig224 ⟨2026, 12, 25⟩ 100000 1000000 = some .nichtGeregelt ∧ zuzahlungZulaessig224 ⟨2026, 12, 25⟩ 100001 1000000 = some .ausgeschlossen ∧
    eintragungDownstream224 ⟨2026, 12, 25⟩ ⟨.nein, 10000000, 3500000, .ja, .ja⟩ = some .offen ∧
    ohneAktienGewaehrung224 ⟨2009, 7, 31⟩ 1 1 0 0 0 = none := by decide

/-- **§ 225 Abs 1 und 2:** Beschluss am 15. April 2026, Monatsende Freitag, 15. Mai. Ohne Klage am 15. Mai noch nicht, am 16. Mai ja, ebenso nach einer zurückgezogenen Klage; anhängig nein; Verzicht aller sofort. -/
theorem anmeldung225_beispiele :
    beilagen225 ⟨2026, 12, 25⟩ false true = some [.verschmelzungsvertrag, .niederschriftenDerBeschluesse, .verschmelzungsberichte, .pruefungsberichte, .schlussbilanz] ∧
    beilagen225 ⟨2026, 12, 25⟩ true false = some [.verschmelzungsvertrag, .niederschriftenDerBeschluesse, .genehmigungsurkunde, .verschmelzungsberichte, .pruefungsberichte, .schlussbilanz, .veroeffentlichungsnachweis] ∧
    beilagenForm225 ⟨2026, 12, 25⟩ .urschrift = some .nichtGeregelt ∧ beilagenForm225 ⟨2026, 12, 25⟩ .einfacheKopie = some .ausgeschlossen ∧
    anmeldestelle225 ⟨2026, 12, 25⟩ false = some .ausgeschlossen ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 5 15) .keine false = some .nein ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 5 16) .keine false = some .ja ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 5 15) .zurueckgezogen false = some .nein ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 5 16) .zurueckgezogen false = some .ja ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 9 1) (.anhaengig (kt 2026 5 15)) false = some .nein ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 9 1) (.anhaengig (kt 2026 5 16)) false = some .ja ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 4 16) (.anhaengig (kt 2026 4 16)) true = some .ja ∧
    erklaerungMoeglich225 argKalender (kt 2026 4 15) (kt 2026 4 14) .keine true = none ∧
    vorgehenNach19FBG225 ⟨2026, 12, 25⟩ .nein = some .besteht ∧ vorgehenNach19FBG225 ⟨2026, 12, 25⟩ .ja = some .nichtGeregelt ∧
    weitereErklaerung225 ⟨2026, 12, 25⟩ true true false = some .besteht ∧ weitereErklaerung225 ⟨2026, 12, 25⟩ true false true = some .besteht ∧
    weitereErklaerung225 ⟨2026, 12, 25⟩ true false false = some .ausgeschlossen ∧ weitereErklaerung225 ⟨2026, 12, 25⟩ false false false = some .nichtGeregelt ∧
    gerichtsakte225 ⟨2026, 12, 25⟩ true = some [.zustaendigkeitBeenden, .mitteilen, .urkundenSenden] ∧ gerichtsakte225 ⟨2026, 12, 25⟩ false = some [] := by decide +kernel

/-- **§ 225 Abs 2a:** Anmeldung am 10. September 2026: Angebot mit Hinweis auf den Plan vom 10. März genügt, vom 9. März nicht; mit Hinweis auf die Beschlüsse auch älter. Ohne Angebot nur mit gewährleistetem Handel. -/
theorem boerse225_beispiele :
    anmeldbar225Abs2a (kt 2026 9 10) true (some ⟨kt 2026 3 10, false⟩) .nein = some .nichtGeregelt ∧
    anmeldbar225Abs2a (kt 2026 9 10) true (some ⟨kt 2026 3 9, false⟩) .nein = some .ausgeschlossen ∧
    anmeldbar225Abs2a (kt 2026 9 10) true (some ⟨kt 2025 1 1, true⟩) .nein = some .nichtGeregelt ∧
    anmeldbar225Abs2a (kt 2026 9 10) true (some ⟨kt 2026 9 11, true⟩) .nein = some .ausgeschlossen ∧
    anmeldbar225Abs2a (kt 2026 9 10) true none .ja = some .nichtGeregelt ∧ anmeldbar225Abs2a (kt 2026 9 10) true none .offen = some .offen ∧
    anmeldbar225Abs2a (kt 2026 9 10) true none .nein = some .ausgeschlossen ∧ anmeldbar225Abs2a (kt 2026 9 10) false none .nein = some .nichtGeregelt := by decide +kernel

/-- **§ 225a Abs 1 und 2:** Mit Kapitalerhöhung drei Eintragungen; ohne Anzeige des Treuhänders nicht. -/
theorem eintragung225a_beispiele :
    gleichzeitigeEintragungen225a ⟨2026, 12, 25⟩ false = some [.verschmelzungBeiAllen] ∧
    gleichzeitigeEintragungen225a ⟨2026, 12, 25⟩ true = some [.verschmelzungBeiAllen, .erhoehungsbeschluss, .durchfuehrungDerErhoehung] ∧
    eintragbarTreuhaender225a ⟨2026, 12, 25⟩ true true true = some .nichtGeregelt ∧ eintragbarTreuhaender225a ⟨2026, 12, 25⟩ true true false = some .ausgeschlossen ∧
    eintragbarTreuhaender225a ⟨2026, 12, 25⟩ true false true = some .ausgeschlossen ∧ eintragbarTreuhaender225a ⟨2026, 12, 25⟩ false false false = some .nichtGeregelt := by decide

/-- **§ 225a Abs 3 und 4:** Vor der Eintragung am 1. Juli 2026 keine Wirkung, ab ihr gehen Vermögen und Schulden über; vinkulierte Anteile mit; Billigkeit bei unvereinbaren Verträgen; § 179 nur bei Zusammenlegung. -/
theorem wirkung225a_beispiele :
    wirkung225a (some (kt 2026 7 1)) (kt 2026 6 30) .vermoegenUndSchulden = some .nichtGeregelt ∧
    wirkung225a (some (kt 2026 7 1)) (kt 2026 7 1) .vermoegenUndSchulden = some .besteht ∧
    wirkung225a (some (kt 2026 7 1)) (kt 2026 7 2) .erloeschenDerUebertragenden = some .besteht ∧
    wirkung225a (some (kt 2026 7 1)) (kt 2026 7 2) .vinkulierteAnteile = some .besteht ∧
    wirkung225a none (kt 2026 7 2) .vermoegenUndSchulden = some .nichtGeregelt ∧
    billigkeit225a ⟨2026, 12, 25⟩ true true .ja .nein = some .besteht ∧ billigkeit225a ⟨2026, 12, 25⟩ true true .nein .ja = some .besteht ∧
    billigkeit225a ⟨2026, 12, 25⟩ true true .nein .offen = some .offen ∧ billigkeit225a ⟨2026, 12, 25⟩ false true .ja .ja = some .nichtGeregelt ∧
    billigkeit225a ⟨2026, 12, 25⟩ true false .ja .ja = some .nichtGeregelt ∧
    besondereLoeschung225a ⟨2026, 12, 25⟩ = some .ausgeschlossen ∧
    wirdAktionaer225a ⟨2026, 12, 25⟩ true false = some .besteht ∧ wirdAktionaer225a ⟨2026, 12, 25⟩ true true = some .nichtGeregelt ∧
    wirdAktionaer225a ⟨2026, 12, 25⟩ false false = some .nichtGeregelt ∧
    formmangelGeheilt225a ⟨2026, 12, 25⟩ true = some .besteht ∧ formmangelGeheilt225a ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    umtausch225a ⟨2026, 12, 25⟩ false .p67 = some .besteht ∧ umtausch225a ⟨2026, 12, 25⟩ false .p179 = some .nichtGeregelt ∧
    umtausch225a ⟨2026, 12, 25⟩ true .p179 = some .besteht ∧ umtausch225a ⟨2026, 12, 25⟩ true .gerichtsgenehmigung = some .ausgeschlossen := by decide +kernel

/-- **§ 225b:** Angemessenheit und Erläuterungen scheiden als Anfechtungsgrund aus. -/
theorem anfechtung225b_beispiele :
    anfechtungsgrund225b ⟨2026, 12, 25⟩ .umtauschverhaeltnisUnangemessen = some .ausgeschlossen ∧ anfechtungsgrund225b ⟨2026, 12, 25⟩ .zuzahlungUnangemessen = some .ausgeschlossen ∧
    anfechtungsgrund225b ⟨2026, 12, 25⟩ .erlaeuterungenInBerichtenMangelhaft = some .ausgeschlossen ∧ anfechtungsgrund225b ⟨2026, 12, 25⟩ .andere = some .nichtGeregelt ∧
    anfechtungsgrund225b ⟨1996, 6, 30⟩ .andere = none := by decide

/-- **Fassungsgrenzen (§§ 223 bis 224):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung223_grenzen :
    ausgeschlossen223 ⟨2011, 8, 1⟩ .hauptversammlung .p153 = some .ausgeschlossen ∧
    pruefung223 ⟨2011, 7, 31⟩ .hauptversammlung = none ∧ pruefung223 ⟨2011, 8, 1⟩ .hauptversammlung = some .besteht ∧
    prueferDarfVerschmelzungsprueferSein223 ⟨2011, 7, 31⟩ .hauptversammlung = none ∧ prueferDarfVerschmelzungsprueferSein223 ⟨2011, 8, 1⟩ .hauptversammlung = some .besteht ∧
    ohneAktienGewaehrung224 ⟨2009, 7, 31⟩ 9 1 1 1 1 = none ∧ ohneAktienGewaehrung224 ⟨2009, 8, 1⟩ 9 1 1 1 1 = some 4 ∧
    absehenDuerfen224 ⟨2009, 7, 31⟩ true .nein false = none ∧ absehenDuerfen224 ⟨2009, 8, 1⟩ true .nein false = some .besteht ∧
    zurAbfindung224 ⟨2009, 7, 31⟩ 3 2 = none ∧ zurAbfindung224 ⟨2009, 8, 1⟩ 3 2 = some 2 ∧
    eintragungDownstream224 ⟨2009, 7, 31⟩ ⟨.nein, 10000000, 3500000, .ja, .ja⟩ = none ∧ eintragungDownstream224 ⟨2009, 8, 1⟩ ⟨.nein, 10000000, 3500000, .ja, .ja⟩ = some .offen ∧
    zuzahlungZulaessig224 ⟨2009, 7, 31⟩ 0 0 = none ∧ zuzahlungZulaessig224 ⟨2009, 8, 1⟩ 0 0 = some .nichtGeregelt := by decide +kernel

/-- **Fassungsgrenzen (§ 225):** ab 3. Jänner 2018. -/
theorem fassung225_grenzen :
    beilagen225 ⟨2018, 1, 2⟩ false false = none ∧ beilagen225 ⟨2018, 1, 3⟩ false false ≠ none ∧
    beilagenForm225 ⟨2018, 1, 2⟩ .urschrift = none ∧ beilagenForm225 ⟨2018, 1, 3⟩ .urschrift = some .nichtGeregelt ∧
    anmeldestelle225 ⟨2018, 1, 2⟩ true = none ∧ anmeldestelle225 ⟨2018, 1, 3⟩ true = some .nichtGeregelt ∧
    erklaerungMoeglich225 argKalender (kt 2017 12 1) (kt 2018 1 2) .keine true = none ∧ erklaerungMoeglich225 argKalender (kt 2018 1 3) (kt 2018 1 3) .keine true = some .ja ∧
    vorgehenNach19FBG225 ⟨2018, 1, 2⟩ .nein = none ∧ vorgehenNach19FBG225 ⟨2018, 1, 3⟩ .nein = some .besteht ∧
    weitereErklaerung225 ⟨2018, 1, 2⟩ false false false = none ∧ weitereErklaerung225 ⟨2018, 1, 3⟩ false false false = some .nichtGeregelt ∧
    anmeldbar225Abs2a (kt 2018 1 2) false none .nein = none ∧ anmeldbar225Abs2a (kt 2018 1 3) false none .nein = some .nichtGeregelt ∧
    anmeldbar225Abs2a (kt 2026 9 10) true (some ⟨kt 2026 9 10, false⟩) .nein = some .nichtGeregelt ∧
    gerichtsakte225 ⟨2018, 1, 2⟩ true = none ∧ gerichtsakte225 ⟨2018, 1, 3⟩ true ≠ none := by decide +kernel

/-- **Fassungsgrenzen (§§ 225a und 225b):** ab 1. Juli 1996. -/
theorem fassung225a_grenzen :
    gleichzeitigeEintragungen225a ⟨1996, 6, 30⟩ false = none ∧ gleichzeitigeEintragungen225a ⟨1996, 7, 1⟩ false ≠ none ∧
    eintragbarTreuhaender225a ⟨1996, 6, 30⟩ false false false = none ∧ eintragbarTreuhaender225a ⟨1996, 7, 1⟩ false false false = some .nichtGeregelt ∧
    wirkung225a none (kt 2000 1 1) .vermoegenUndSchulden = some .nichtGeregelt ∧
    billigkeit225a ⟨1996, 6, 30⟩ true true .ja .ja = none ∧ billigkeit225a ⟨1996, 7, 1⟩ true true .ja .ja = some .besteht ∧
    besondereLoeschung225a ⟨1996, 6, 30⟩ = none ∧ besondereLoeschung225a ⟨1996, 7, 1⟩ = some .ausgeschlossen ∧
    wirdAktionaer225a ⟨1996, 6, 30⟩ true false = none ∧ wirdAktionaer225a ⟨1996, 7, 1⟩ true false = some .besteht ∧
    formmangelGeheilt225a ⟨1996, 6, 30⟩ true = none ∧ formmangelGeheilt225a ⟨1996, 7, 1⟩ true = some .besteht ∧
    umtausch225a ⟨1996, 6, 30⟩ false .p67 = none ∧ umtausch225a ⟨1996, 7, 1⟩ false .p67 = some .besteht ∧
    anfechtungsgrund225b ⟨1996, 6, 30⟩ .andere = none ∧ anfechtungsgrund225b ⟨1996, 7, 1⟩ .andere = some .nichtGeregelt := by decide +kernel

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG), beide Grenztage. -/
example :
    klagemonatEnde225 argKalender (kt 2020 3 2) = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 5 12) ∧
    klagemonatEnde225 argKalender (kt 2020 2 19) = .am (AustrianLawLean.AVG.Fristen.tagNr 2020 3 19) := by decide +kernel

end AustrianLawLean.AktG.VerschmelzungEintragung223
