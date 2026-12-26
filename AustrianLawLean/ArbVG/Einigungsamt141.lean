import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Bundeseinigungsamt: Errichtung, Senate, Kollektivvertragsstreitigkeiten, Zuständigkeiten (§§ 141 bis 158 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 141 (`NOR12112283`), § 142 (`NOR12097126`), § 147 (`NOR12097131`), § 148 (`NOR12097132`), § 149 (`NOR40229116`), § 150 (`NOR12097134`), § 151 (`NOR12097136`), § 153 (`NOR12097138`), § 154 (`NOR12097139`), § 155 (`NOR12097140`), § 158 (`NOR40229117`).

Die Schlichtungsstelle (§§ 144 bis 146, 159) steht in einem eigenen Modul.

Zitate:
* **§ 141 ArbVG:**
  * § 141 Abs 1 Satz 1: „Beim Bundesministerium für soziale Verwaltung ist ein Bundeseinigungsamt zu errichten.“
  * § 141 Abs 1 Satz 2: „Sein Wirkungsbereich erstreckt sich auf das ganze Bundesgebiet.“
  * § 141 Abs 1 Satz 3: „Das Bundeseinigungsamt besteht aus einem Vorsitzenden und nach Bedarf aus einem oder mehreren Stellvertretern sowie aus der erforderlichen Zahl von Mitgliedern, die aus den Gruppen der Arbeitgeber und der Arbeitnehmer bestellt werden.“
  * § 141 Abs 2 Satz 1: „Der Vorsitzende und seine Stellvertreter werden vom Bundesminister für soziale Verwaltung nach Anhörung der Wirtschaftskammer Österreich und der Bundeskammer für Arbeiter und Angestellte für unbestimmte Zeit und auf Widerruf ernannt.“
  * § 141 Abs 2 Satz 2: „Sie haben, wenn sie nicht schon als öffentlich Bedienstete zur unparteiischen und gewissenhaften Ausübung der Amtspflichten verpflichtet wurden, dieses Gelöbnis vor dem Bundesminister für soziale Verwaltung zu leisten.“
  * § 141 Abs 3 Satz 1: „Die Mitglieder werden vom Bundesminister für soziale Verwaltung auf Grund von Vorschlägen bestellt, die von der Wirtschaftskammer Österreich für die Mitglieder aus dem Kreise der Arbeitgeber und von der Bundeskammer für Arbeiter und Angestellte für die Mitglieder aus dem Kreise der Arbeitnehmer erstattet werden; soweit es sich um Personengruppen handelt, die nicht diesen gesetzlichen Interessenvertretungen angehören, obliegt die Erstattung der Vorschläge den zuständigen Kammern oder, wenn solche nicht bestehen, den sonstigen Interessenvertretungen der Arbeitgeber einerseits und der Arbeitnehmer andererseits.“
  * § 141 Abs 3 Satz 2: „Wird das Vorschlagsrecht nicht binnen zwei Monaten nach Aufforderung ausgeübt, so ist der Bundesminister für soziale Verwaltung bei der Bestellung an Vorschläge nicht gebunden.“
  * § 141 Abs 4: „Hinsichtlich der Erfordernisse der Bestellung der Mitglieder ist § 24 ASGG sinngemäß anzuwenden.“
  * § 141 Abs 5 Satz 1: „Die Mitglieder werden für eine Amtsdauer von fünf Jahren bestellt.“
  * § 141 Abs 5 Satz 2: „Sie haben vor Antritt ihres Amtes dem Vorsitzenden durch Handschlag gewissenhafte und unparteiische Ausübung des Amtes zu geloben.“
  * § 141 Abs 5 Satz 3: „Das Amt von Mitgliedern, die innerhalb der allgemeinen fünfjährigen Amtsdauer bestellt wurden, endet mit deren Ablauf.“
  * § 141 Abs 5 Satz 4: „Die infolge des Ablaufs der Amtsdauer ausscheidenden Mitglieder haben ihr Amt bis zur Wiederbesetzung auszuüben.“
  * § 141 Abs 5 Satz 5: „Wiederbestellung ist zulässig.“
  * § 141 Abs 6 Satz 1: „Der Bundesminister für soziale Verwaltung hat ein Mitglied seines Amtes zu entheben, wenn ein gesetzliches Hindernis (Abs. 4) bekannt wird oder wenn es ohne genügende Entschuldigung die Pflichten seines Amtes wiederholt vernachlässigt.“
  * § 141 Abs 6 Satz 2: „Ein Mitglied ist auch dann zu entheben, wenn in seiner Berufstätigkeit eine solche Änderung eintritt, daß es nicht mehr geeignet erscheint, die Interessen der Berufsgruppe wahrzunehmen, zu deren Vertretung es bestellt wurde oder wenn es selbst um seine Amtsenthebung ersucht.“
* **§ 142 ArbVG:**
  * § 142 Abs 1: „Das Bundeseinigungsamt verhandelt und entscheidet in Senaten, die vom Vorsitzenden tunlichst unter Bedachtnahme auf den Verhandlungsgegenstand und erforderlichenfalls auf regionale Gesichtspunkte gebildet werden.“
  * § 142 Abs 2: „Ein Senat des Bundeseinigungsamtes ist verhandlungs- und beschlußfähig, wenn außer dem Vorsitzenden oder dessen Stellvertreter je zwei Mitglieder aus der Gruppe der Arbeitgeber und der Arbeitnehmer anwesend sind.“
  * § 142 Abs 3 Satz 1: „Sind die Mitglieder einer Gruppe in der Überzahl, so haben in dieser Gruppe die dem Alter nach jüngsten Mitglieder, soweit sie überzählig sind, kein Stimmrecht.“
  * § 142 Abs 3 Satz 2: „Die Beschlüsse werden mit einfacher Mehrheit der Stimmberechtigten gefaßt; der Vorsitzende gibt seine Stimme als letzter ab.“
  * § 142 Abs 3 Satz 3: „Der Vorsitzende darf sich der Stimme nicht enthalten.“
  * § 142 Abs 4: „Das Bundeseinigungsamt kann zu den Verhandlungen Sachverständige und Auskunftspersonen beiziehen.“
* **§ 147 ArbVG:**
  * § 147 Satz 1: „Die Leitung des Bundeseinigungsamtes obliegt, sofern nicht die Beschlußfassung Senaten vorbehalten ist, dem Vorsitzenden.“
  * § 147 Satz 2: „Im Verhinderungsfall leitet der Stellvertreter des Vorsitzenden das Amt.“
  * § 147 Satz 3: „Mit der Führung der laufenden Geschäfte und der Vorbereitung der Verhandlungen unter der Leitung des Vorsitzenden können Bedienstete des Bundesministeriums für soziale Verwaltung betraut werden.“
  * § 147 Satz 4: „Die Kanzleigeschäfte des Bundeseinigungsamtes sind von Bediensteten aus dem Personalstand des Bundesministeriums für soziale Verwaltung, die der Schlichtungsstelle von Bediensteten aus dem Personalstand des jeweils zuständigen mit Arbeits- und Sozialrechtssachen in erster Instanz befaßten Gerichtshofes (§ 144 Abs. 1) zu besorgen.“
* **§ 148 ArbVG:**
  * § 148 Abs 1: „Die Mitglieder des Bundeseinigungsamtes üben ihre Tätigkeit ehrenamtlich aus.“
  * § 148 Abs 2: „Der Vorsitzende, dessen Stellvertreter sowie die Mitglieder des Bundeseinigungsamtes, ferner die Vorsitzenden und Beisitzer der Schlichtungsstellen, die im öffentlichen Dienst stehen, erhalten Reisegebühren nach den für sie geltenden Vorschriften; die übrigen Vorsitzenden (Stellvertreter), Mitglieder und Beisitzer haben Anspruch auf Ersatz der notwendigen Reise- und Aufenthaltskosten sowie auf die Entschädigung für Zeitversäumnis nach den Bestimmungen und Tarifen, die für Schöffen nach dem Gebührenanspruchsgesetz, BGBl. Nr. 136/1975, gelten.“
  * § 148 Abs 3 Satz 1: „Der Vorsitzende des Bundeseinigungsamtes, dessen Stellvertreter sowie die Vorsitzenden und Beisitzer der Schlichtungsstellen erhalten eine Aufwandsentschädigung, deren Höhe vom Bundesminister für soziale Verwaltung festgesetzt wird.“
  * § 148 Abs 3 Satz 2: „Die Vorsitzenden und Beisitzer der Schlichtungsstelle erhalten Aufwandsentschädigungen nur nach Maßgabe ihrer tatsächlichen Inanspruchnahme.“
  * § 148 Abs 4: „Die mit der Geschäftsführung des Bundeseinigungsamtes betrauten Bediensteten sowie das Kanzlei- und Schreibpersonal des Bundeseinigungsamtes und der Schlichtungsstellen erhalten für die Ausübung ihrer Funktionen eine Aufwandsentschädigung, deren Höhe vom Bundesminister für soziale Verwaltung im Einvernehmen mit dem Bundesminister für Finanzen festgesetzt wird.“
  * § 148 Abs 5 Satz 1: „Hinsichtlich der Geltendmachung, der Bestimmung und Zahlung der Gebühr nach dem Gebührenanspruchsgesetz finden die Bestimmungen des Gebührenanspruchsgesetzes sinngemäß mit der Maßgabe Anwendung, daß der Vorsitzende des Bundeseinigungsamtes, bezüglich der Schlichtungsstellen der Präsident des Gerichtshofes, einen geeigneten Bediensteten dieses Amtes mit der Bestimmung der Gebühr beauftragt und daß gegen die Bestimmung der Gebühr die Beschwerde an den Vorsitzenden des Bundeseinigungsamtes (Präsidenten des Gerichtshofes) zulässig ist.“
  * § 148 Abs 5 Satz 2: „Handelt es sich um eine Beschwerde des Vorsitzenden des Bundeseinigungsamtes, so entscheidet hierüber der Stellvertreter des Vorsitzenden.“
* **§ 149 ArbVG:**
  * § 149: „Die vom Bundeseinigungsamt beschlossenen Mindestlohntarife, Satzungen und Lehrlingseinkommen und die beim Bundesministerium für soziale Verwaltung hinterlegten Kollektivverträge können während der Amtsstunden von jedermann eingesehen werden.“
* **§ 150 ArbVG:**
  * § 150 Abs 1: „Die im Verfahren vor dem Bundeseinigungsamt und den Schlichtungsstellen erforderlichen Schriften und Amtshandlungen sind von den Stempelgebühren und den Bundesverwaltungsabgaben befreit.“
  * § 150 Abs 2: „Barauslagen gemäß § 76 Abs. 1 AVG, die im Verfahren vor dem Bundeseinigungsamt und vor der Schlichtungsstelle erwachsen, sind von Amts wegen zu tragen.“
* **§ 151 ArbVG:**
  * § 151: „Alle Behörden, die gesetzlichen Interessenvertretungen der Arbeitgeber und der Arbeitnehmer sowie der Träger der Sozialversicherung haben das Bundeseinigungsamt und die Schlichtungsstellen bei Erfüllung ihrer Aufgaben zu unterstützten.“
* **§ 153 ArbVG:**
  * § 153: „Das Bundeseinigungsamt ist berufen, bei den Verhandlungen über den Abschluß oder die Änderung von Kollektivverträgen mitzuwirken, wenn ein Antrag von einer der beteiligten Vertragsparteien gestellt wird.“
* **§ 154 ArbVG:**
  * § 154 Abs 1: „Bei Streitigkeiten über den Abschluß oder die Änderung eines Kollektivvertrages hat das Bundeseinigungsamt über Antrag einer der am Streit beteiligten Parteien Einigungsverhandlungen einzuleiten.“
  * § 154 Abs 2: „Das Bundeseinigungsamt hat zwischen den Streitteilen zu vermitteln und auf eine Vereinbarung der Streitteile zwecks Beilegung der Streitigkeit hinzuwirken.“
  * § 154 Abs 3: „Schriftliche Vereinbarungen im Sinne des Abs. 2 gelten als Kollektivverträge.“
* **§ 155 ArbVG:**
  * § 155 Satz 1: „Das Bundeseinigungsamt kann zur Beilegung von Streitigkeiten gemäß § 154 einen Schiedsspruch nur fällen, wenn die Streitteile vorher eine schriftliche Erklärung abgeben, daß sie sich dem Schiedsspruch unterwerfen.“
  * § 155 Satz 2: „Schiedssprüche gelten als Kollektivverträge.“
* **§ 158 ArbVG:**
  * § 158 Abs 1 Satz 1: „Das Bundeseinigungsamt ist weiters berufen“
  * § 158 Abs 1 Z 1: „zur Entscheidung über die Zuerkennung und Aberkennung der Kollektivvertragsfähigkeit gemäß § 5;“
  * § 158 Abs 1 Z 2: „auf Ersuchen eines Gerichts oder einer Verwaltungsbehörde ein Gutachten über die Auslegung eines Kollektivvertrages abzugeben;“
  * § 158 Abs 1 Z 3 Satz 1: „nach Maßgabe der Bestimmungen des 2. und 3.“
  * § 158 Abs 1 Z 3 Satz 2: „Hauptstückes des I. Teiles dieses Bundesgesetzes Kollektivverträge zur Satzung zu erklären und Mindestlohntarife festzusetzen sowie dieselben abzuändern oder aufzuheben;“
  * § 158 Abs 1 Z 4: „zur Festsetzung, Abänderung und Aufhebung von Lehrlingseinkommen nach Maßgabe der Bestimmungen des 4. Hauptstückes des I. Teiles dieses Bundesgesetzes;“
  * § 158 Abs 1 Z 5: „einen Kataster der von ihm beschlossenen Satzungen, Mindestlohntarife und Lehrlingseinkommen zu führen.“
  * § 158 Abs 2: „Gegen einen Bescheid des Bundeseinigungsamtes kann Beschwerde an das Bundesverwaltungsgericht erhoben werden.“

Zum Vergleich § 54 Abs 1 ASGG (nicht Gegenstand dieses Moduls): Er regelt Feststellungsklagen über Rechte, die mindestens drei Arbeitnehmer betreffen. Das
Gutachten des Bundeseinigungsamtes nach § 158 Abs 1 Z 2 ist keine Entscheidung eines Rechtsstreites.

## Rechtsprechung

Unter „ArbVG §141“ bis „ArbVG §158“ ergaben die Abfragen des RIS (Justiz, 26. Dezember 2026) für diese Paragrafen keinen Rechtssatz, den dieses Modul nutzt. VwGH
und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Mündliche Einigung (§ 154 Abs 3):** Als Kollektivvertrag gelten schriftliche Vereinbarungen. Was eine mündliche Einigung bewirkt, sagt der Text nicht (offen).

## Befunde

* **Befund:** Im Senat hat jede Gruppe so viele Stimmen wie die kleinere Gruppe Anwesende: die überzähligen Jüngsten stimmen nicht mit (`arbvg_einigungsamt_senat`).
* **Befund:** Ein Schiedsspruch setzt die vorherige schriftliche Unterwerfungserklärung voraus; sonst gibt es ihn nicht (`arbvg_einigungsamt_schiedsspruch`).

## Annahmen

* Die Stimmen der Mitglieder werden als Zahl der Ja-Stimmen der Stimmberechtigten eingegeben.
* Die zweimonatige Vorschlagsfrist läuft von der Aufforderung mit §§ 32, 33 AVG (§ 169); den Kalender gibt der Aufrufer.

## Nicht modelliert

* §§ 147 bis 151: Geschäftsführung, Gebühren, Einsicht, Gebührenfreiheit und Amtshilfe (reine Verwaltung).
* Die Gelöbnisse (§ 141 Abs 2 und 5) und die Sachverständigen (§ 142 Abs 4).
* Errichtung und Zusammensetzung des Amtes (§ 141 Abs 1), die Wiederbestellung (Abs 5 Satz 5) und die Aufzählung der Zuständigkeiten (§ 158 Abs 1 außer Z 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 141 bis 158 ArbVG (Bestellung, Senate, Einigungsverhandlung, Schiedsspruch) | `arbvg_einigungsamt_senat`, `arbvg_einigungsamt_schiedsspruch`, `arbvg_einigungsamt_bestellung`

namespace AustrianLawLean.ArbVG.Einigungsamt141

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 fristEndeWochen fristEndeMonate tagNr)

/-! ## Errichtung und Bestellung (§ 141) -/

/-- **Ernennung des Vorsitzenden und der Stellvertreter (§ 141 Abs 2):** durch den Bundesminister nach Anhörung der beiden Kammern.
    @nicht-modelliert 10008329/p141/abs1/satz1: Errichtung des Amtes, Organisation
    @nicht-modelliert 10008329/p141/abs1/satz2: Wirkungsbereich im ganzen Bundesgebiet
    @nicht-modelliert 10008329/p141/abs1/satz3: Zusammensetzung nach Bedarf, keine Entscheidung im Einzelfall
    @nicht-modelliert 10008329/p141/abs2/satz2: Gelöbnis, keine Rechtsfolge im Modell -/
structure Vorsitzernennung where
  anhoerungWko : Bool
  anhoerungBak : Bool

/-- Beide Kammern wurden angehört (die Voraussetzung des § 141 Abs 2 Satz 1; unbestimmte Zeit und Widerruf sind nicht gerechnet).
    @key 10008329/p141/abs2/satz1 -/
def arbvgErnennungNachAnhoerung (e : Vorsitzernennung) : Bool := e.anhoerungWko && e.anhoerungBak

/-- **Vorschlagsfrist (§ 141 Abs 3 Satz 2):** zwei Monate ab der Aufforderung.
    @key 10008329/p141/abs3/satz2 -/
def arbvgVorschlagsfristEnde (k : Kalender) (aufforderung : Datum) : Datum := Datum.ofTag (fristEndeMonate k aufforderung 2)

/-- **Bindung an den Vorschlag (§ 141 Abs 3):** der Minister ist an Vorschläge gebunden, wenn sie fristgerecht erstattet wurden; sonst nicht. `vorschlag` ist
    der Tag des Vorschlags, `none`: keiner.
    @key 10008329/p141/abs3/satz1
    @key 10008329/p141/abs3/satz2 -/
def arbvgBindungAnVorschlag (k : Kalender) (aufforderung : Datum) (vorschlag : Option Datum) : Bool :=
  match vorschlag with
  | none => false
  | some v => Datum.le v (arbvgVorschlagsfristEnde k aufforderung)

/-- Gründe der Amtsenthebung eines Mitgliedes (§ 141 Abs 6). -/
structure Enthebungslage where
  gesetzlichesHindernis : Bool
  wiederholtOhneEntschuldigungVernachlaessigt : Wertung
  berufAendertEignung : Wertung
  eigenesErsuchen : Bool

/-- **Enthebung (§ 141 Abs 4 und 6):** bei einem gesetzlichen Hindernis (§ 24 ASGG), wiederholter Pflichtvernachlässigung ohne genügende Entschuldigung,
    Eignungsverlust durch geänderte Berufstätigkeit oder auf eigenes Ersuchen.
    @key 10008329/p141/abs4
    @key 10008329/p141/abs6/satz1
    @key 10008329/p141/abs6/satz2 -/
def arbvgEnthebung (l : Enthebungslage) : Wertung :=
  oder (ofBool (l.gesetzlichesHindernis || l.eigenesErsuchen))
    (oder l.wiederholtOhneEntschuldigungVernachlaessigt l.berufAendertEignung)

/-- **Ende der Amtsdauer (§ 141 Abs 5):** fünf Jahre; die während der allgemeinen Amtsdauer Bestellten enden mit deren Ablauf; bis zur Wiederbesetzung wird
    weiter ausgeübt. `wiederbesetzt` sagt, ob der Nachfolger bestellt ist.
    @key 10008329/p141/abs5/satz1
    @key 10008329/p141/abs5/satz3
    @key 10008329/p141/abs5/satz4
    @nicht-modelliert 10008329/p141/abs5/satz5: Wiederbestellung zulässig, ohne Voraussetzung oder Grenze
    @nicht-modelliert 10008329/p141/abs5/satz2: Gelöbnis -/
def arbvgAmtOffen (amtsdauerBeginn stichtag : Datum) (wiederbesetzt : Bool) : Bool :=
  Datum.le stichtag (Datum.plusJahre amtsdauerBeginn 5) || !wiederbesetzt

/-! ## Senat (§ 142) -/

/-- **Verhandlungs- und Beschlußfähigkeit (§ 142 Abs 2):** Vorsitzender oder Stellvertreter und je zwei Mitglieder der Gruppen.
    @key 10008329/p142/abs1
    @key 10008329/p142/abs2 -/
def arbvgSenatBeschlussfaehig (vorsitz : Bool) (arbeitgeber arbeitnehmer : Nat) : Bool := vorsitz && 2 ≤ arbeitgeber && 2 ≤ arbeitnehmer

/-- **Stimmberechtigte Mitglieder (§ 142 Abs 3 Satz 1):** die überzähligen jüngsten haben kein Stimmrecht; jede Gruppe stimmt mit der kleineren Zahl.
    @key 10008329/p142/abs3/satz1 -/
def arbvgStimmberechtigte (arbeitgeber arbeitnehmer : Nat) : Nat := 2 * min arbeitgeber arbeitnehmer + 1

/-- **Beschluss (§ 142 Abs 3):** einfache Mehrheit der Stimmberechtigten; der Vorsitzende stimmt zuletzt und darf sich nicht enthalten. `jaMitglieder` sind die
    Ja-Stimmen der stimmberechtigten Mitglieder, `jaVorsitz` die des Vorsitzenden. `none`: nicht beschlussfähig oder mehr Ja-Stimmen als Berechtigte.
    @key 10008329/p142/abs3/satz2
    @key 10008329/p142/abs3/satz3
    @nicht-modelliert 10008329/p142/abs4: Sachverständige und Auskunftspersonen -/
def arbvgSenatBeschluss (vorsitz : Bool) (arbeitgeber arbeitnehmer jaMitglieder : Nat) (jaVorsitz : Bool) : Option Bool :=
  if !arbvgSenatBeschlussfaehig vorsitz arbeitgeber arbeitnehmer || 2 * min arbeitgeber arbeitnehmer < jaMitglieder then none
  else some (decide (arbvgStimmberechtigte arbeitgeber arbeitnehmer < 2 * (jaMitglieder + if jaVorsitz then 1 else 0)))

/-! ## Geschäftsführung und Verwaltung (§§ 147 bis 151)

@nicht-modelliert 10008329/p147/t1/satz1: Leitung des Amtes, Verwaltung
@nicht-modelliert 10008329/p147/t1/satz2: Vertretung in der Leitung, Verwaltung
@nicht-modelliert 10008329/p147/t1/satz3: laufende Geschäfte, Verwaltung
@nicht-modelliert 10008329/p147/t1/satz4: Kanzleigeschäfte, Verwaltung
@nicht-modelliert 10008329/p148/abs1: Ehrenamt, Gebühren
@nicht-modelliert 10008329/p148/abs2: Reisegebühren
@nicht-modelliert 10008329/p148/abs3/satz1: Aufwandsentschädigung
@nicht-modelliert 10008329/p148/abs3/satz2: Aufwandsentschädigung
@nicht-modelliert 10008329/p148/abs4: Aufwandsentschädigung der Bediensteten
@nicht-modelliert 10008329/p148/abs5/satz1: Verfahren zur Gebührenbestimmung
@nicht-modelliert 10008329/p148/abs5/satz2: Verfahren zur Gebührenbestimmung
@nicht-modelliert 10008329/p149/t1: Einsichtnahme
@nicht-modelliert 10008329/p150/abs1: Gebührenfreiheit
@nicht-modelliert 10008329/p150/abs2: Barauslagen
@nicht-modelliert 10008329/p151/t1: Amtshilfe -/

/-! ## Kollektivvertragsstreitigkeiten (§§ 153 bis 155) -/

/-- Wer beim Bundeseinigungsamt den Antrag stellt. -/
inductive Antragsteller where
  | beteiligtePartei
  | sonstige
  | niemand
  deriving DecidableEq, Repr

/-- **Mitwirkung bei Verhandlungen und Einigungsverhandlungen (§ 153, § 154 Abs 1 und 2):** nur auf Antrag einer beteiligten Partei.
    @key 10008329/p153/t1
    @key 10008329/p154/abs1
    @key 10008329/p154/abs2 -/
def arbvgBeaTaetig : Antragsteller → Bool
  | .beteiligtePartei => true
  | .sonstige | .niemand => false

/-- **Gilt die Vereinbarung als Kollektivvertrag (§ 154 Abs 3)?** Schriftlich: ja; mündlich: nicht geregelt (offen).
    @key 10008329/p154/abs3 -/
def arbvgVereinbarungIstKv (schriftlich : Bool) : Wertung := if schriftlich then ja else offen

/-- **Schiedsspruch (§ 155):** nur wenn die Streitteile vorher schriftlich erklären, sich zu unterwerfen. `erklaerungen` hat je Streitteil einen Wahrheitswert
    (mindestens zwei Streitteile, sonst kein Streit). Ob er dann gefällt wird, steht im Ermessen (‚kann‘); die Funktion sagt nur, ob er zulässig ist. Ein
    Schiedsspruch gilt als Kollektivvertrag.
    @key 10008329/p155/t1/satz1
    @key 10008329/p155/t1/satz2 -/
def arbvgSchiedsspruchZulaessig (erklaerungen : List Bool) : Bool := decide (2 ≤ erklaerungen.length) && erklaerungen.all id

/-! ## Sonstige Zuständigkeiten (§ 158)

@nicht-modelliert 10008329/p158/abs1/satz1: Aufzählung der Zuständigkeiten, ohne Fallentscheidung
@nicht-modelliert 10008329/p158/abs1/z1: Zuständigkeit für die Kollektivvertragsfähigkeit (§ 5)
@nicht-modelliert 10008329/p158/abs1/z3/satz1: Zuständigkeit für Satzung und Mindestlohntarif
@nicht-modelliert 10008329/p158/abs1/z3/satz2: Zuständigkeit für Satzung und Mindestlohntarif
@nicht-modelliert 10008329/p158/abs1/z4: Zuständigkeit für Lehrlingseinkommen
@nicht-modelliert 10008329/p158/abs1/z5: Führung eines Katasters -/

/-- Wer um ein Gutachten ersucht. -/
inductive Ersucher where
  | gericht
  | verwaltungsbehoerde
  | sonstige
  deriving DecidableEq, Repr

/-- **Gutachten über die Auslegung eines Kollektivvertrages (§ 158 Abs 1 Z 2):** nur auf Ersuchen eines Gerichtes oder einer Verwaltungsbehörde.
    @key 10008329/p158/abs1/z2 -/
def arbvgGutachtenAufErsuchen : Ersucher → Bool
  | .gericht | .verwaltungsbehoerde => true
  | .sonstige => false

/-! @nicht-modelliert 10008329/p158/abs2: Beschwerde an das Bundesverwaltungsgericht, keine Fallentscheidung im Modell -/

/-! ## Sätze -/

/-- **Satz (Senat):** Fähigkeit ab je zwei Mitgliedern; bei drei zu zwei stimmen zwei zu zwei; fünf Stimmberechtigte, drei Ja sind die Mehrheit, zwei nicht. -/
theorem arbvg_einigungsamt_senat :
    arbvgSenatBeschlussfaehig true 2 2 = true ∧ arbvgSenatBeschlussfaehig true 1 3 = false ∧ arbvgSenatBeschlussfaehig true 3 1 = false ∧ arbvgSenatBeschlussfaehig false 2 2 = false ∧
    arbvgStimmberechtigte 3 2 = 5 ∧ arbvgStimmberechtigte 4 4 = 9 ∧
    arbvgSenatBeschluss true 3 2 2 true = some true ∧ arbvgSenatBeschluss true 3 2 2 false = some false ∧
    arbvgSenatBeschluss true 3 2 1 true = some false ∧ arbvgSenatBeschluss true 3 2 4 true = some true ∧
    arbvgSenatBeschluss true 3 2 5 true = none ∧ arbvgSenatBeschluss true 1 2 1 true = none := by decide

/-- **Satz (Vorschlagsfrist und Amtsdauer):** Aufforderung am 2. März 2026, Ende am 4. Mai (der 2. Mai ist ein Samstag): ein Vorschlag am 4. Mai bindet, am 5. nicht;
    ohne Vorschlag keine Bindung; die Amtsdauer läuft fünf Jahre und bis zur Wiederbesetzung weiter. -/
theorem arbvg_einigungsamt_bestellung :
    arbvgVorschlagsfristEnde kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 5, 4⟩ ∧
    arbvgBindungAnVorschlag kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 5, 4⟩) = true ∧
    arbvgBindungAnVorschlag kalender2026 ⟨2026, 3, 2⟩ (some ⟨2026, 5, 5⟩) = false ∧
    arbvgBindungAnVorschlag kalender2026 ⟨2026, 3, 2⟩ none = false ∧
    arbvgAmtOffen ⟨2021, 6, 1⟩ ⟨2026, 6, 1⟩ true = true ∧ arbvgAmtOffen ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ true = false ∧
    arbvgAmtOffen ⟨2021, 6, 1⟩ ⟨2027, 6, 2⟩ false = true ∧
    arbvgErnennungNachAnhoerung ⟨true, true⟩ = true ∧ arbvgErnennungNachAnhoerung ⟨true, false⟩ = false ∧
    arbvgEnthebung ⟨false, nein, nein, true⟩ = ja ∧ arbvgEnthebung ⟨false, offen, nein, false⟩ = offen ∧
    arbvgEnthebung ⟨false, nein, nein, false⟩ = nein ∧ arbvgEnthebung ⟨true, nein, nein, false⟩ = ja := by decide +kernel

/-- **Satz (Schiedsspruch und Einigung):** ohne schriftliche Erklärung aller Streitteile kein Schiedsspruch; schriftliche Einigung ist Kollektivvertrag; ohne
    Antrag keine Einigungsverhandlung; Gutachten nur auf Ersuchen von Gericht oder Behörde. -/
theorem arbvg_einigungsamt_schiedsspruch :
    arbvgSchiedsspruchZulaessig [true, true] = true ∧ arbvgSchiedsspruchZulaessig [true, false] = false ∧ arbvgSchiedsspruchZulaessig [true, true, false] = false ∧
    arbvgSchiedsspruchZulaessig [true] = false ∧ arbvgSchiedsspruchZulaessig [] = false ∧
    arbvgVereinbarungIstKv true = ja ∧ arbvgVereinbarungIstKv false = offen ∧ arbvgBeaTaetig .niemand = false ∧ arbvgBeaTaetig .sonstige = false ∧ arbvgBeaTaetig .beteiligtePartei = true ∧
    arbvgGutachtenAufErsuchen .gericht = true ∧ arbvgGutachtenAufErsuchen .sonstige = false := by decide

end AustrianLawLean.ArbVG.Einigungsamt141
