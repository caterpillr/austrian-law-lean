import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Schlichtungsstelle: Bestellung, Beschlussfassung, Zuständigkeit (§§ 144 bis 146, 159 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 144 (`NOR40149311`), § 145 (`NOR12112284`), § 146 (`NOR40149312`), § 159 (`NOR12097144`).

Welche Betriebsvereinbarungen vor die Schlichtungsstelle gehören, sagen andere Paragrafen (§§ 97, 96a); hier geht es um Errichtung und Verfahren.

Zitate:
* **§ 144 ArbVG:**
  * § 144 Abs 1 Satz 1: „Zur Entscheidung von Streitigkeiten über den Abschluß, die Änderung oder die Aufhebung von Betriebsvereinbarungen in Angelegenheiten, in welchen das Gesetz die Entscheidung durch Schlichtungsstellen vorsieht, ist auf Antrag eines der Streitteile eine Schlichtungsstelle zu errichten.“
  * § 144 Abs 1 Satz 2: „Die Schlichtungsstelle ist am Sitz des mit Arbeits- und Sozialrechtssachen in erster Instanz befaßten Gerichtshofes, in dessen Sprengel der Betrieb liegt, zu errichten.“
  * § 144 Abs 1 Satz 3: „Bei Streitigkeiten über den Abschluß, die Änderung oder Aufhebung von Betriebsvereinbarungen, deren Geltungsbereich Betriebe umfaßt, die in zwei oder mehreren Sprengeln liegen, ist der Sitz des Unternehmens, dem die Betriebe angehören, maßgebend.“
  * § 144 Abs 1 Satz 4: „Durch Vereinbarung der Streitteile kann die Schlichtungsstelle am Sitz eines anderen mit Arbeits- und Sozialrechtssachen in erster Instanz befaßten Gerichtshofes errichtet werden.“
  * § 144 Abs 1 Satz 5: „Ein Antrag auf Entscheidung einer Streitigkeit durch die Schlichtungsstelle ist an den Präsidenten des in Betracht kommenden Gerichtshofes zu richten.“
  * § 144 Abs 2 Satz 1: „Die Schlichtungsstelle besteht aus einem Vorsitzenden und vier Beisitzern.“
  * § 144 Abs 2 Satz 2: „Der Vorsitzende ist vom Präsidenten des Gerichtshofes auf einvernehmlichen Antrag der Streitteile zu bestellen.“
  * § 144 Abs 2 Satz 3: „Kommt eine Einigung der Streitteile auf die Person des Vorsitzenden innerhalb von zwei Wochen ab Antragstellung (Abs. 1) nicht zustande, so ist er auf Antrag eines der Streitteile vom Präsidenten des Gerichtshofes zu bestellen.“
  * § 144 Abs 2 Satz 4: „Die Bestellung hat aus dem Kreise der Berufsrichter zu erfolgen, die bei dem Gerichtshof mit Arbeits- und Sozialrechtssachen befaßt sind.“
  * § 144 Abs 2 Satz 5: „Sie bedarf der Zustimmung des zu Bestellenden.“
  * § 144 Abs 2a Satz 1: „Der Vorsitzende und die Beisitzer der Schlichtungsstelle sind weisungsfrei.“
  * § 144 Abs 2a Satz 2: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz kann die Mitglieder der Schlichtungsstelle jederzeit aus wichtigem Grund abberufen.“
  * § 144 Abs 2a Satz 3: „Der Bundesminister für Arbeit, Soziales und Konsumentenschutz ist berechtigt, sich über alle Gegenstände der Geschäftsführung der Schlichtungsstelle zu unterrichten.“
  * § 144 Abs 3 Satz 1: „Jeder der Streitteile hat zwei Beisitzer namhaft zu machen, davon einen aus einer Beisitzerliste; der zweite Beisitzer soll aus dem Kreise der im Betrieb Beschäftigten namhaft gemacht werden.“
  * § 144 Abs 3 Satz 2: „Hat einer der Streitteile binnen zwei Wochen ab Antragstellung (Abs. 1) die Nominierung der Beisitzer nicht vorgenommen, so hat der Präsident des in Betracht kommenden Gerichtshofes sie aus der Liste der Beisitzer jener Gruppe (Arbeitgeber oder Arbeitnehmer), welcher der Säumige angehört, zu bestellen.“
  * § 144 Abs 4: „Die Streitteile haben die Einigung auf die Person des Vorsitzenden und die Nominierung der Beisitzer dem Präsidenten des in Betracht kommenden Gerichtshofes mitzuteilen, der den Vorsitzenden der Schlichtungsstelle und die Beisitzer unverzüglich zu bestellen hat.“
* **§ 145 ArbVG:**
  * § 145 Abs 1 Satz 1: „Der Bundesminister für soziale Verwaltung hat auf Grund von Vorschlägen eine Liste der Beisitzer aus dem Kreise der Arbeitgeber und eine Liste der Beisitzer aus dem Kreise der Arbeitnehmer zu erstellen.“
  * § 145 Abs 1 Satz 2: „Bei Erstattung der Vorschläge und Erstellung der Listen ist auf die fachliche Qualifikation der Beisitzer und auf regionale Gesichtspunkte entsprechend Bedacht zu nehmen.“
  * § 145 Abs 2: „Die Vorschläge für die Liste der Beisitzer aus dem Kreise der Arbeitgeber sind von der Wirtschaftskammer Österreich, jene für die Liste der Beisitzer aus dem Kreise der Arbeitnehmer von der Bundeskammer für Arbeiter und Angestellte zu erstatten, wobei die Bundeskammer auf Vorschläge der Landeskammern und die Bundeskammer für Arbeiter und Angestellte auf Vorschläge der Arbeiterkammern Bedacht zu nehmen haben.“
  * § 145 Abs 2a Satz 1: „Die Aufnahme von Personen in eine der im Abs. 1 genannten Listen erfolgt für eine Amtsdauer von fünf Jahren.“
  * § 145 Abs 2a Satz 2: „Das Amt von Beisitzern, die innerhalb der allgemeinen fünfjährigen Amtsdauer in die Liste aufgenommen werden, endet mit deren Ablauf.“
  * § 145 Abs 2a Satz 3: „Die infolge des Ablaufs der Amtsdauer ausscheidenden Beisitzer haben ihr Amt bis zur Nachbesetzung auszuüben.“
  * § 145 Abs 2a Satz 4: „Eine neuerliche Aufnahme von ausgeschiedenen Beisitzern ist zulässig.“
  * § 145 Abs 3 Satz 1: „Hinsichtlich der Erfordernisse zur Aufnahme von Personen in eine der in Abs. 1 genannten Listen ist § 24 ASGG sinngemäß anzuwenden.“
  * § 145 Abs 3 Satz 2: „Der Bundesminister für soziale Verwaltung kann die Aufnahme einer vorgeschlagenen Person in eine Liste nur verweigern, wenn ein gesetzliches Hindernis vorliegt.“
  * § 145 Abs 4 Satz 1: „Die Aufnahme von Personen in eine der im Abs. 1 genannten Listen, die Ablehnung der Aufnahme einer vorgeschlagenen Person sowie die Streichung einer Person aus einer Liste vor Ablauf der Amtsdauer hat mit Bescheid zu erfolgen.“
  * § 145 Abs 4 Satz 2: „§ 141 Abs. 6 ist sinngemäß anzuwenden.“
  * § 145 Abs 5: „Ausfertigungen der Beisitzerlisten sind den mit Arbeits- und Sozialrechtssachen in erster Instanz befaßten Gerichtshöfen (§ 144 Abs. 1), der Wirtschaftskammer Österreich und der Bundeskammer für Arbeiter und Angestellte sowie binnen zwei Wochen ab Stellung eines Antrages auf Entscheidung der Schlichtungsstelle den Streitteilen zu übermitteln; dies gilt sinngemäß auch für Änderungen derselben.“
  * § 145 Abs 6: „Die in Abs. 1 genannten Listen können bei den mit Arbeits- und Sozialrechtssachen in erster Instanz befaßten Gerichtshöfen (§ 144 Abs. 1) während der Amtsstunden von jedermann eingesehen werden.“
* **§ 146 ArbVG:**
  * § 146 Abs 1 Satz 1: „Die Schlichtungsstelle ist – soweit im folgenden nichts anderes bestimmt wird – verhandlungs- und beschlußfähig, wenn sowohl der Vorsitzende als auch von jedem der Streitteile zwei Beisitzer anwesend sind.“
  * § 146 Abs 1 Satz 2: „Wurde eine Verhandlung der Schlichtungsstelle bereits einmal vertagt, weil ein Beisitzer ohne rechtmäßigen Hinderungsgrund nicht erschienen ist, und ist in der fortgesetzten Verhandlung abermals derselbe oder ein anderer von der gleichen Partei namhaft gemachter Beisitzer unentschuldigt nicht erschienen, so wird die Verhandlung und Entscheidung nicht gehindert, sofern der Vorsitzende und mindestens ein Beisitzer anwesend sind.“
  * § 146 Abs 1 Satz 3: „Bei der Beschlußfassung hat sich der Vorsitzende zunächst der Stimme zu enthalten; kommt eine Stimmenmehrheit nicht zustande, so nimmt der Vorsitzende nach weiterer Beratung an der erneuten Beschlußfassung teil.“
  * § 146 Abs 1 Satz 4: „Er gibt seine Stimme als letzter ab.“
  * § 146 Abs 1 Satz 5: „Stimmenthaltung ist unzulässig.“
  * § 146 Abs 2 Satz 1: „Die Schlichtungsstelle hat die Entscheidung möglichst rasch innerhalb der durch die Anträge der Parteien bestimmten Grenzen und unter Abwägung der Interessen des Betriebes einerseits und der Belegschaft andererseits zu fällen.“
  * § 146 Abs 2 Satz 2: „Sie ist dabei an das übereinstimmende Vorbringen und die übereinstimmenden Anträge der Streitteile gebunden.“
  * § 146 Abs 2 Satz 3: „Die Entscheidung gilt als Betriebsvereinbarung.“
  * § 146 Abs 2 Satz 4: „Gegen die Entscheidung der Schlichtungsstelle kann Beschwerde an das Bundesverwaltungsgericht erhoben werden.“
  * § 146 Abs 2a: „Über Angelegenheiten gemäß § 97 Abs. 1 Z 2 in Verbindung mit einer kollektivvertraglichen Ausdehnung des Durchrechnungszeitraumes gemäß § 4 Abs. 6 Arbeitszeitgesetz, BGBl. Nr. 461/1969, in der jeweils geltenden Fassung, hat die Schlichtungsstelle binnen vier Wochen zu entscheiden.“
  * § 146 Abs 3 Satz 1: „Auf das Verfahren vor der Schlichtungsstelle sind im übrigen die für das Verfahren vor dem Bundeseinigungsamt geltenden Vorschriften anzuwenden.“
  * § 146 Abs 3 Satz 2: „§ 7 Abs. 1 AVG ist nur auf die aus einer Beisitzerliste namhaft gemachten Beisitzer anzuwenden.“
  * § 146 Abs 3 Satz 3: „§ 40 Abs. 1 AVG ist mit der Maßgabe anzuwenden, daß auf einvernehmlichen Antrag der Streitteile die Verhandlungen im Betrieb stattzufinden haben.“
* **§ 159 ArbVG:**
  * § 159: „In allen Angelegenheiten, in denen das Gesetz bei Nichtzustandekommen einer Einigung über den Abschluß, die Aufhebung oder die Abänderung einer Betriebsvereinbarung die Anrufung der Schlichtungsstelle zuläßt, hat diese zwischen den Streitteilen zu vermitteln, Vorschläge zur Beilegung der Streitfragen zu erstatten und auf eine Vereinbarung der Streitteile hinzuwirken; falls erforderlich, hat sie eine Entscheidung zu fällen.“

## Rechtsprechung

Abfragen des RIS vom 26. Dezember 2026. VwGH nicht abgefragt.

* **VfGH B596/99** (`AT:VFGH:1999:B596.1999`; B596/99; 1999-10-14): »Eine Schlichtungsstelle nach ArbVG ist eine nach Art133 Z4 B-VG eingerichtete Verwaltungsbehörde, gegen deren Entscheidungen gemäß §146 Abs2 ArbVG kein Rechtsmittel zulässig ist (s. VfSlg. 15.058/1997). Der administrative Instanzenzug ist also erschöpft und auch die übrigen Prozeßvoraussetzungen liegen vor. §21 und §23 des Bundeskollektivvertrags vom 12.10.92, abgeschlossen zwischen der Bundesinnung der Fleischer und dem Österreichischen Gewerkschaftsbund - Gewerkschaft Agrar, Nahrung, Genuß -, gültig ab 01.01.93, treffen keine Regelung über einen Sozialplan, sondern wiederholen lediglich die sich bereits aus dem ArbVG ergebenden Voraussetzungen für eine Betriebsvereinbarung (§21) und regeln das Verhalten der Kollektivvertragspartner und die Schlichtung von Auffassungsunterschieden bei Anwendung und Auslegung des Kollektivvertrages (§23). Auch §22 Abs1 verweist hinsichtlich der Regelung der aus dem Arbeitsverhältnis aller Arbeitnehmer entstammenden Angelegenheiten zwischen Betriebsleitung und Betriebsrat nur auf das ArbVG. Anhaltspunkte für die Annahme, daß die Kollektivvertragsparteien etwaige Ansprüche der Arbeitnehmer bei Betriebsänderung (durch Stillschweigen) ausschließen wollten, finden sich gleichfalls nicht, sodaß es sich erübrigt, Zulässigkeit und Wirkungen einer solchen Regelung zu erörtern. Das Arbeitsverfassungsgesetz schließt die Entscheidung der Schlichtungsstelle aber nur aus, soweit Kollektivvertrag oder Satzung eine Regelung dieser Angelegenheit enthalten.« (Zum Rechtsmittel nach der damaligen Fassung des § 146 Abs 2; die geltende Fassung lässt die Beschwerde an das Bundesverwaltungsgericht zu.)

Die Rechtssätze RS0104170, RS0104171 und RS0104174 sind Entscheidungen zum deutschen Betriebsverfassungsgesetz (Einigungsstelle) und hier nicht herangezogen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Späte Einigung über den Vorsitzenden (§ 144 Abs 2):** Kommt die Einigung nach den zwei Wochen zustande, während ein Streitteil schon allein beantragt hat,
  sagt der Text nicht, welcher Antrag vorgeht (offen).
* **Beginn der Vierwochenfrist (§ 146 Abs 2a):** Ab wann die Frist läuft, sagt der Text nicht; der Aufrufer gibt den Beginn.

## Befunde

* **Befund:** Ist der Vorsitz nach zwei Wochen nicht vereinbart, bestellt ihn der Präsident nur auf Antrag eines Streitteils (`arbvg_schlichtung_vorsitz`).
* **Befund:** Bei zwei zu zwei Stimmen der Beisitzer entscheidet die Stimme des Vorsitzenden (`arbvg_schlichtung_beschluss`).

## Annahmen

* Die Fristen ‚innerhalb von zwei Wochen ab Antragstellung‘ werden mit §§ 32, 33 AVG gerechnet (§ 169); den Kalender gibt der Aufrufer.
* ‚Stimmenmehrheit‘ ist als Mehrheit der Beisitzerstimmen für oder gegen den Antrag verstanden.

## Nicht modelliert

* § 144 Abs 2a (Weisungsfreiheit, Abberufung), § 144 Abs 4, § 145 Abs 1, 2, 2a, 4 und 6 (Listen), § 146 Abs 3 (Verfahrensvorschriften).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 144 bis 146, 159 ArbVG (Vorsitz, Beisitzer, Beschlussfassung), VfGH B596/99 | `arbvg_schlichtung_vorsitz`, `arbvg_schlichtung_beisitzer`, `arbvg_schlichtung_beschluss`

namespace AustrianLawLean.ArbVG.Schlichtungsstelle144

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 fristEndeWochen fristEndeMonate tagNr)

/-! ## Errichtung und Sitz (§ 144 Abs 1) -/

/-- **Errichtung (§ 144 Abs 1 Satz 1):** bei Streitigkeiten über Abschluss, Änderung oder Aufhebung einer Betriebsvereinbarung in einer Angelegenheit, für die das
    Gesetz die Schlichtungsstelle vorsieht, auf Antrag eines Streitteils.
    @key 10008329/p144/abs1/satz1 -/
def arbvgSchlichtungErrichten (gesetzSiehtSieVor : Wertung) (antrag : Bool) : Wertung := und gesetzSiehtSieVor (ofBool antrag)

/-- Ort der Schlichtungsstelle. -/
inductive Sitz where
  /-- Der von den Streitteilen vereinbarte Gerichtshof. -/
  | vereinbarterGerichtshof
  /-- Der Gerichtshof, in dessen Sprengel der Betrieb liegt. -/
  | gerichtshofDesBetriebes
  /-- Bei mehreren Sprengeln: der Gerichtshof am Sitz des Unternehmens. -/
  | gerichtshofDesUnternehmens
  deriving DecidableEq, Repr

/-- **Sitz (§ 144 Abs 1 Satz 2 bis 4):** eine Vereinbarung geht vor; sonst der Sprengel des Betriebes, bei Betrieben in mehreren Sprengeln der Sitz des
    Unternehmens. Der Antrag ist an den Präsidenten dieses Gerichtshofes zu richten.
    @key 10008329/p144/abs1/satz2
    @key 10008329/p144/abs1/satz3
    @key 10008329/p144/abs1/satz4
    @key 10008329/p144/abs1/satz5 -/
def arbvgSitz (vereinbart : Bool) (sprengel : Nat) : Sitz :=
  if vereinbart then .vereinbarterGerichtshof else if 2 ≤ sprengel then .gerichtshofDesUnternehmens else .gerichtshofDesBetriebes

/-! ## Vorsitz und Beisitzer (§ 144 Abs 2 bis 4) -/

/-- **Ende der Zweiwochenfrist ab Antragstellung** (mit § 33 Abs 2 AVG). -/
def arbvgZweiWochenEnde (k : Kalender) (antrag : Datum) : Datum := Datum.ofTag (fristEndeWochen k antrag.toTag 2)

/-- Stand der Bestellung des Vorsitzenden. -/
inductive Vorsitzstand where
  | einvernehmlich
  | durchPraesidentAufAntrag
  | fristLaeuft
  | antragNoetig
  | offen
  deriving DecidableEq, Repr

/-- **Bestellung des Vorsitzenden (§ 144 Abs 2):** auf einvernehmlichen Antrag; kommt binnen zwei Wochen ab Antragstellung keine Einigung zustande, bestellt ihn
    der Präsident auf Antrag eines Streitteils. `einigung` ist der Tag, an dem die Einigung zustande kam. Zu bestellen ist ein Berufsrichter des Gerichtshofes mit
    seiner Zustimmung (nicht gerechnet).
    @key 10008329/p144/abs2/satz1
    @key 10008329/p144/abs2/satz2
    @key 10008329/p144/abs2/satz3
    @key 10008329/p144/abs2/satz4
    @key 10008329/p144/abs2/satz5 -/
def arbvgVorsitzBestellung (k : Kalender) (antrag stichtag : Datum) (einigung : Option Datum) (einseitigerAntrag : Bool) : Vorsitzstand :=
  let ende := arbvgZweiWochenEnde k antrag
  match einigung with
  | some e =>
    if Datum.le e ende then .einvernehmlich else if einseitigerAntrag then .offen else .einvernehmlich
  | none =>
    if Datum.le stichtag ende then .fristLaeuft else if einseitigerAntrag then .durchPraesidentAufAntrag else .antragNoetig

/-- **Richter des Gerichtshofes als Vorsitzender (§ 144 Abs 2 Satz 4 und 5).** -/
def arbvgVorsitzBestellbar (berufsrichterDesGerichtshofs zustimmung : Bool) : Bool := berufsrichterDesGerichtshofs && zustimmung

/-- **Beisitzer einer Partei (§ 144 Abs 3 Satz 1):** zwei, davon mindestens einer aus der Liste; der zweite soll aus dem Betrieb kommen (keine Voraussetzung).
    @key 10008329/p144/abs3/satz1
    @key 10008329/p144/abs4 -/
def arbvgBeisitzerOrdnungsgemaess (anzahl ausListe : Nat) : Bool := anzahl == 2 && 1 ≤ ausListe

/-- Wer die Beisitzer einer Partei bestimmt. -/
inductive Beisitzerstand where
  | partei
  | praesidentAusListeIhrerGruppe
  | fristLaeuft
  deriving DecidableEq, Repr

/-- **Säumige Partei (§ 144 Abs 3 Satz 2):** wer binnen zwei Wochen ab Antragstellung nicht nominiert, bekommt die Beisitzer vom Präsidenten aus der Liste der
    eigenen Gruppe. `nominiert` ist der Tag der Nominierung.
    @key 10008329/p144/abs3/satz2 -/
def arbvgBeisitzerStand (k : Kalender) (antrag stichtag : Datum) (nominiert : Option Datum) : Beisitzerstand :=
  let ende := arbvgZweiWochenEnde k antrag
  match nominiert with
  | some n => if Datum.le n ende then .partei else .praesidentAusListeIhrerGruppe
  | none => if Datum.le stichtag ende then .fristLaeuft else .praesidentAusListeIhrerGruppe

/-! ## Listen (§ 145) -/

/-- **Aufnahme in die Beisitzerliste (§ 145 Abs 3 Satz 2):** verweigert werden darf sie nur bei gesetzlichem Hindernis.
    @key 10008329/p145/abs3/satz1
    @key 10008329/p145/abs3/satz2
    @nicht-modelliert 10008329/p145/abs1/satz1: Erstellung der Listen
    @nicht-modelliert 10008329/p145/abs1/satz2: Auswahlkriterien
    @nicht-modelliert 10008329/p145/abs2: Vorschlagsrecht der Kammern
    @nicht-modelliert 10008329/p145/abs2a/satz1: Amtsdauer der Listen
    @nicht-modelliert 10008329/p145/abs2a/satz2: Ende bei späterer Aufnahme
    @nicht-modelliert 10008329/p145/abs2a/satz3: Weiterausübung bis zur Nachbesetzung
    @nicht-modelliert 10008329/p145/abs2a/satz4: neuerliche Aufnahme
    @nicht-modelliert 10008329/p145/abs4/satz1: Bescheidform
    @nicht-modelliert 10008329/p145/abs4/satz2: Verweis auf § 141 Abs 6
    @nicht-modelliert 10008329/p145/abs6: Einsicht -/
def arbvgAufnahmePflicht (vorgeschlagen gesetzlichesHindernis : Bool) : Bool := vorgeschlagen && !gesetzlichesHindernis

/-- **Übermittlung der Listen an die Streitteile (§ 145 Abs 5):** binnen zwei Wochen ab Antrag.
    @key 10008329/p145/abs5 -/
def arbvgListenFristEnde (k : Kalender) (antrag : Datum) : Datum := arbvgZweiWochenEnde k antrag

/-! ## Verhandlung und Beschlussfassung (§ 146) -/

/-- **Fähigkeit (§ 146 Abs 1 Satz 1 und 2):** Vorsitzender und je zwei Beisitzer; nach einer Vertagung wegen unentschuldigten Fernbleibens und erneutem
    unentschuldigtem Fernbleiben eines Beisitzers derselben Partei genügen Vorsitzender und mindestens ein Beisitzer.
    @key 10008329/p146/abs1/satz1
    @key 10008329/p146/abs1/satz2 -/
def arbvgSchlichtungFaehig (vorsitz : Bool) (beisitzerA beisitzerB : Nat) (wiederholtSaeumigeSeite : Bool) : Bool :=
  vorsitz && (if wiederholtSaeumigeSeite then 1 ≤ beisitzerA + beisitzerB else 2 ≤ beisitzerA && 2 ≤ beisitzerB)

/-- **Beschluss (§ 146 Abs 1 Satz 3 bis 5):** zuerst ohne den Vorsitzenden; ohne Stimmenmehrheit stimmt er nach weiterer Beratung zuletzt mit.
    Stimmenthaltung ist unzulässig, deshalb sind `ja` und `nein` alle anwesenden Beisitzer.
    @key 10008329/p146/abs1/satz3
    @key 10008329/p146/abs1/satz4
    @key 10008329/p146/abs1/satz5 -/
def arbvgSchlichtungBeschluss (ja nein : Nat) (vorsitzJa : Bool) : Bool :=
  if nein < ja then true else if ja < nein then false else vorsitzJa

/-- **Entscheidung (§ 146 Abs 2):** innerhalb der Anträge, an übereinstimmendes Vorbringen und übereinstimmende Anträge gebunden.
    @key 10008329/p146/abs2/satz1
    @key 10008329/p146/abs2/satz2 -/
def arbvgEntscheidungZulaessig (innerhalbDerAntraege uebereinstimmendEingehalten : Wertung) : Wertung :=
  und innerhalbDerAntraege uebereinstimmendEingehalten

/-- **Wirkung (§ 146 Abs 2 Satz 3 und 4):** die Entscheidung gilt als Betriebsvereinbarung; Beschwerde an das Bundesverwaltungsgericht ist möglich.
    @key 10008329/p146/abs2/satz3
    @key 10008329/p146/abs2/satz4 -/
structure Entscheidungswirkung where
  alsBetriebsvereinbarung : Bool
  beschwerdeBvwg : Bool
  deriving DecidableEq, Repr

/-- Die Wirkung einer Entscheidung. -/
def arbvgSchlichtungWirkung : Entscheidungswirkung := ⟨true, true⟩

/-- **Vierwochenfrist (§ 146 Abs 2a):** nur für § 97 Abs 1 Z 2 mit kollektivvertraglicher Ausdehnung des Durchrechnungszeitraumes (§ 4 Abs 6 AZG); der
    Beginn ist Eingabe.
    @key 10008329/p146/abs2a
    @nicht-modelliert 10008329/p146/abs3/satz1: Verfahrensvorschriften
    @nicht-modelliert 10008329/p146/abs3/satz2: § 7 AVG
    @nicht-modelliert 10008329/p146/abs3/satz3: § 40 AVG
    @nicht-modelliert 10008329/p146/abs3/satz4: Verweis -/
def arbvgEntscheidungsFrist (k : Kalender) (beginn : Datum) (ausgedehnterDurchrechnungszeitraum : Bool) : Option Datum :=
  if ausgedehnterDurchrechnungszeitraum then some (Datum.ofTag (fristEndeWochen k beginn.toTag 4)) else none

/-! ## Aufgabe (§ 159) -/

/-- **Aufgabe (§ 159):** vermitteln, Vorschläge machen und auf eine Vereinbarung hinwirken; entscheiden nur, falls erforderlich. `einigung` sagt, ob die
    Streitteile sich geeinigt haben.
    @key 10008329/p159/t1
    @nicht-modelliert 10008329/p144/abs2a/satz1: Weisungsfreiheit
    @nicht-modelliert 10008329/p144/abs2a/satz2: Abberufung
    @nicht-modelliert 10008329/p144/abs2a/satz3: Unterrichtungsrecht des Ministers -/
def arbvgEntscheidungNoetig (einigung : Bool) : Bool := !einigung

/-! ## Sätze -/

/-- **Satz (Vorsitz):** Antrag am Montag, 2. März 2026, Ende am 16. März: Einigung am 16. einvernehmlich; am 16. Stichtag läuft die Frist; danach Bestellung durch
    den Präsidenten auf Antrag, sonst Antrag nötig; späte Einigung mit einseitigem Antrag: offen; Sitz und Errichtung. -/
theorem arbvg_schlichtung_vorsitz :
    arbvgZweiWochenEnde kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ (some ⟨2026, 3, 16⟩) true = .einvernehmlich ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ none true = .fristLaeuft ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none true = .durchPraesidentAufAntrag ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none false = .antragNoetig ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ (some ⟨2026, 3, 18⟩) true = .offen ∧
    arbvgVorsitzBestellung kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ (some ⟨2026, 3, 18⟩) false = .einvernehmlich ∧
    arbvgVorsitzBestellbar true true = true ∧ arbvgVorsitzBestellbar true false = false ∧ arbvgVorsitzBestellbar false true = false ∧
    arbvgSitz true 3 = .vereinbarterGerichtshof ∧ arbvgSitz false 2 = .gerichtshofDesUnternehmens ∧ arbvgSitz false 1 = .gerichtshofDesBetriebes ∧
    arbvgSchlichtungErrichten ja true = ja ∧ arbvgSchlichtungErrichten ja false = nein ∧ arbvgSchlichtungErrichten offen true = offen := by
  decide +kernel

/-- **Satz (Beisitzer):** zwei, einer aus der Liste; wer säumig ist, verliert die Wahl an den Präsidenten; Listen binnen zwei Wochen. -/
theorem arbvg_schlichtung_beisitzer :
    arbvgBeisitzerOrdnungsgemaess 2 1 = true ∧ arbvgBeisitzerOrdnungsgemaess 2 0 = false ∧ arbvgBeisitzerOrdnungsgemaess 3 1 = false ∧
    arbvgBeisitzerStand kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ none = .fristLaeuft ∧
    arbvgBeisitzerStand kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ none = .praesidentAusListeIhrerGruppe ∧
    arbvgBeisitzerStand kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ (some ⟨2026, 3, 16⟩) = .partei ∧
    arbvgBeisitzerStand kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ (some ⟨2026, 3, 17⟩) = .praesidentAusListeIhrerGruppe ∧
    arbvgAufnahmePflicht true false = true ∧ arbvgAufnahmePflicht true true = false ∧ arbvgAufnahmePflicht false false = false ∧
    arbvgListenFristEnde kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ := by decide +kernel

/-- **Satz (Fähigkeit, Beschluss, Entscheidung):** je zwei Beisitzer nötig, nach wiederholtem Fernbleiben genügt einer; zwei zu zwei entscheidet der Vorsitzende;
    entschieden wird nur ohne Einigung; die Vierwochenfrist nur beim ausgedehnten Durchrechnungszeitraum (4 Wochen ab 2. März 2026: 30. März). -/
theorem arbvg_schlichtung_beschluss :
    arbvgSchlichtungFaehig true 2 2 false = true ∧ arbvgSchlichtungFaehig true 2 1 false = false ∧ arbvgSchlichtungFaehig true 1 2 false = false ∧ arbvgSchlichtungFaehig true 0 1 true = true ∧
    arbvgSchlichtungFaehig true 0 0 true = false ∧ arbvgSchlichtungFaehig false 2 2 false = false ∧
    arbvgSchlichtungBeschluss 3 1 false = true ∧ arbvgSchlichtungBeschluss 1 3 true = false ∧ arbvgSchlichtungBeschluss 2 2 true = true ∧
    arbvgSchlichtungBeschluss 2 2 false = false ∧ arbvgEntscheidungZulaessig ja nein = nein ∧ arbvgEntscheidungZulaessig ja offen = offen ∧
    arbvgEntscheidungZulaessig ja ja = ja ∧ arbvgSchlichtungWirkung = ⟨true, true⟩ ∧
    arbvgEntscheidungNoetig false = true ∧ arbvgEntscheidungNoetig true = false ∧
    arbvgEntscheidungsFrist kalender2026 ⟨2026, 3, 2⟩ true = some ⟨2026, 3, 30⟩ ∧
    arbvgEntscheidungsFrist kalender2026 ⟨2026, 3, 2⟩ false = none := by decide +kernel

end AustrianLawLean.ArbVG.Schlichtungsstelle144
