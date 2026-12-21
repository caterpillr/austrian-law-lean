import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.VollstreckungVermoegensanordnung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zahlungsaufschub und Ratenzahlung bei Geldstrafen (§ 409a StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 409a (`NOR40173775`).

Das Modul rechnet, **wann der Vorsitzende einen Aufschub der Zahlung gewährt** (Abs 1: wenn die unverzügliche Zahlung unbillig hart träfe, auf Antrag, durch Beschluss), **wie lange er höchstens dauern darf**
(Abs 2: ein Jahr bei Zahlung auf einmal oder bei Teilzahlung von höchstens 180 Tagessätzen, zwei Jahre bei mehr als 180 und höchstens 360, drei Jahre bei mehr als 360 Tagessätzen, fünf Jahre bei einer nicht in
Tagessätzen bemessenen Strafe in Teilbeträgen), **welche Zeiten nicht eingerechnet werden und wie Schadensgutmachung wirkt** (Abs 3: Anhaltung auf behördliche Anordnung, Zahlungen an den Geschädigten, Verlängerung um ein
Jahr) und **wann Teilbeträge sofort fällig werden** (Abs 4: Verzug mit mindestens zwei Raten; Ratenzahlung nur mit dieser Maßgabe). Der Abs 5 ist aufgehoben (BGBl. I Nr. 93/2007). Die Oberlandesgerichte dehnen den Aufschub in entsprechender Anwendung auf Geldstrafen aller Art,
Kosten des Strafverfahrens, Geldsanktionen nach dem EU-JZG und Geldbußen nach dem Kartellgesetz aus; das Modell führt diese Ausdehnung als Lesart (Eingabe `Ausdehnung`, bei Divergenz offen). Fristen sind Daten (`Datum.plusMonate`, Tage der Anhaltung `Datum.plusTage`). Die Brücke führt zu `StPO.VollstreckungVermoegensanordnung` (die Zahlungsaufforderung
nach § 409 mit ihrer Frist von vierzehn Tagen).

Zitate:
* **§ 409a StPO:**
  * § 409a Abs 1: „Wenn die unverzügliche Zahlung einer Geldstrafe oder eines Geldbetrages nach § 20 StGB den Zahlungspflichtigen unbillig hart träfe, hat der Vorsitzende auf Antrag durch Beschluß einen angemessenen Aufschub zu gewähren.“
  * § 409a Abs 2 Satz 1: „Der Aufschub darf jedoch“
  * § 409a Abs 2 Z 1: „bei Zahlung der ganzen Strafe oder des gesamten Geldbetrages nach § 20 StGB auf einmal oder bei Entrichtung einer 180 Tagessätze nicht übersteigenden Strafe in Teilbeträgen nicht länger sein als ein Jahr,“
  * § 409a Abs 2 Z 2: „bei Entrichtung einer 180, nicht aber 360 Tagessätze übersteigenden Strafe in Teilbeträgen nicht länger als zwei Jahre und“
  * § 409a Abs 2 Z 2a: „bei Entrichtung einer 360 Tagessätze übersteigenden Strafe in Teilbeträgen nicht länger als drei Jahre sowie“
  * § 409a Abs 2 Z 3: „bei Entrichtung einer nicht in Tagessätzen bemessenen Geldstrafe oder eines Geldbetrages nach § 20 StGB in Teilbeträgen nicht länger als fünf Jahre.“
  * § 409a Abs 3 Satz 1: „In die gewährte Aufschubsfrist werden Zeiten, in denen der Zahlungspflichtige auf behördliche Anordnung angehalten worden ist, nicht eingerechnet.“
  * § 409a Abs 3 Satz 2: „Leistet der Zahlungspflichtige zur Schadloshaltung oder Genugtuung eines durch die strafbare Handlung Geschädigten Zahlungen, so ist dies bei der Entscheidung über einen Antrag auf Aufschub angemessen zu berücksichtigen.“
  * § 409a Abs 3 Satz 3: „Mit Rücksicht auf Entschädigungszahlungen, die innerhalb der zur Zahlung der Geldstrafe oder des Geldbetrages nach § 20 StGB gewährten Frist geleistet werden, kann der Aufschub angemessen längstens aber um ein weiteres Jahr verlängert werden.“
  * § 409a Abs 4 Satz 1: „Die Entrichtung einer Geldstrafe oder eines Geldbetrages nach § 20 StGB in Teilbeträgen darf nur mit der Maßgabe gestattet werden, daß alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Zahlungspflichtige mit mindestens zwei Ratenzahlungen in Verzug ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 409a: 14 (gelesen: 10; davon 9 gerechnet, 1 nicht übernommen). **Die weiteren 4 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OLG Linz RL0000169** (`ECLI:AT:OLG0459:2016:RL0000169`, 8Bs43/16d; 2016-03-18; Norm StPO § 409a): »- Schließung der Gesetzeslücke, welche im Einbringungsverfahren hinsichtlich von ordentlichen Gerichten in Strafsachen verhängten Geldstrafen aller Art sowie für verfallen erklärten Geldbeträge betreffende Stundungsgesuche besteht, durch analoge Anwendung des § 409a Abs 1 StPO - Zuständigkeit des Gerichtes zur Entscheidung über von ordentlichen Gerichten in Strafsachen verhängte Geldstrafen aller Art sowie für verfallen erklärte Geldbeträge betreffende Stundungsgesuche im Einbringungsverfahren.« Gerechnet in `aufschubAnwendbar` (Geldstrafen aller Art und für verfallen erklärte Geldbeträge: entsprechende Anwendung von Abs 1; die Geldstrafe selbst und der Geldbetrag nach § 20 StGB stehen im Wortlaut).
* **OLG Linz RL0000164** (`ECLI:AT:OLG0459:2015:RL0000164`, 8Bs236/15k; 2015-12-01; Norm StPO § 409a): »- Schließung der Gesetzeslücke, welche im Einbringungsverfahren hinsichtlich Kosten des Strafverfahrens betreffende Ratenzahlungsgesuche besteht, durch analoge Anwendung des § 409a Abs 1 StPO. - Zuständigkeit des Gerichtes zur Entscheidung über Kosten des Strafverfahrens betreffende Ratenzahlungsgesuche im Einbringungsverfahren.« Gerechnet in `aufschubAnwendbar` (Ratenzahlungsgesuche über Kosten des Strafverfahrens: entsprechende Anwendung von Abs 1, nur mit der Lesart `Ausdehnung.analogieDerOberlandesgerichte`).
* **OLG Linz RL0000136** (`ECLI:AT:OLG0459:2013:RL0000136`, 9Bs263/13k; 2013-08-21; Norm StPO § 409a): »Bei der Eintreibung einer nach dem vierten Abschnitt des EU-JZG zur Vollstreckung übernommenen Geldsanktion ist wie bei der Eintreibung einer inländischen Geldstrafe vorzugehen, sodass auch § 409a StPO anzuwenden ist, wenngleich § 53d Abs 5 EU-JZG nur ein Vorgehen nach § 409 StPO normiert.« Gerechnet in `aufschubAnwendbar` (Geldsanktion nach dem EU-JZG wie eine inländische Geldstrafe, nur mit der Lesart `Ausdehnung.analogieDerOberlandesgerichte`).
* **OLG Wien RW0000441** (`ECLI:AT:OLG0009:2009:RW0000441`, 25Kt12/07; 2009-01-19; Norm StPO § 409a): »Gemäß § 143a KartG 1988 (nunmehr: § 32 KartG 2005) ist die Geldbuße nach den Bestimmungen über die Eintreibung von gerichtlichen Geldstrafen einzubringen. Die Behandlung eines Ratenzahlungsansuchens bezüglich gerichtlicher Geldstrafen ist im XXIII. Hauptstück der StPO (§ 409a) geregelt. Wenn zur Einbringung kartellgerichtlicher Geldbußen auf die Eintreibung von gerichtlichen Geldstrafen verwiesen wird, hat dafür daher die Bestimmung des § 409a StPO Anwendung zu finden.« Gerechnet in `aufschubAnwendbar` (Geldbuße nach dem Kartellgesetz, nur mit der Lesart `Ausdehnung.analogieDerOberlandesgerichte`: zur Fassung des § 143a KartG 1988, nunmehr § 32 KartG 2005; Altersvermerk).
* **OLG Innsbruck RI0000133** (`ECLI:AT:OLG0819:2005:RI0000133`, 6Bs42/05k; 2005-03-01; Norm StPO § 409a): »Der in Befolgung einer nach § 51 Abs. 3 StGB ergangenen Weisung bedingte stationäre Aufenthalt zur Entzugstherapie ist nicht einer Anhaltung auf behördliche Anordnung gleichzuhalten.« Gerechnet in `anhaltungAufBehoerdlicheAnordnung` (stationäre Therapie nach Weisung § 51 Abs 3 StGB ist keine Anhaltung).
* **OLG Linz RL0000036** (`ECLI:AT:OLG0459:1999:RL0000036`, 8Bs376/98; 1999-01-05; Norm StPO § 409a): »Die Ableistung des Präsenzdienstes beim Österreichischen Bundesheer ist einer Anhaltung auf behördliche Anordnung nicht gleichzuhalten; die Dauer dieses Dienstes ist in die Aufschubsfrist des § 409a StPO daher einzurechnen.« Gerechnet in `anhaltungAufBehoerdlicheAnordnung` (der Präsenzdienst ist keine Anhaltung; Altersvermerk: von 1999, vor der Aufhebung des Abs 5 durch BGBl. I Nr. 93/2007, Wortlaut der damaligen Fassung nicht verglichen).
* **OLG Linz RL0000018** (`ECLI:AT:OLG0459:1997:RL0000018`, 8Bs369/96; 1997-01-10; Norm StPO § 409a): »Wird einem zu einer Geldstrafe Verurteilten sogleich nach Verkündung des Urteils Ratenzahlung oder Stundung gewährt, so wird damit auch die ein- bzw. zweijährige Frist in Gang gesetzt. Die 14-tägige Frist des § 409 Abs.1 ist in diesem Fall obsolet.« Gerechnet in `aufforderungsfristNach409` und `vierzehntaegigeFristGilt` (Ratenzahlung sogleich nach Verkündung: die vierzehntägige Frist des § 409 Abs 1 ist obsolet; Altersvermerk: von 1997, nennt die ein- beziehungsweise zweijährige Frist, vor der heutigen Z 2a mit drei Jahren).
* **OGH RS0101513** (`ECLI:AT:OGH0002:1989:RS0101513`, 12Os110/89; 1989-09-14; zu § 396): »Die Entscheidung über ein Ratengesuch des Verurteilten betreffend eine auf Grund des Widerrufs der bedingten Strafnachsicht nunmehr zu begleichenden Geldstrafe kommt nach der ratio legis des § 494 a StPO (359 BlgNR 17.GP, 53) nicht mehr jenem Gericht zu, welches seinerzeit die bedingte Strafnachsicht gewährt hatte. Solche Entscheidungen sind vielmehr in dem Verfahren zu treffen, in dem der jeweilige Wiederruf ausgesprochen worden ist.« Gerechnet in `zustaendigesGerichtFuerRatengesuch` (Rechtssatz zu § 396, hier eingeordnet: Ratengesuch nach Widerruf der bedingten Strafnachsicht entscheidet das Gericht des Widerrufs; Altersvermerk: von 1989, nennt § 494a).
* **OGH RS0119768** (`ECLI:AT:OGH0002:2005:RS0119768`, 13Os156/04 (13Os157/04); 2005-02-09; zu § 409a): »Nach Anordnung des Vollzuges der Ersatzfreiheitsstrafe als Folge eingetretenen Terminverlustes kommt die Gewährung eines Zahlungsaufschubes keinesfalls mehr in Betracht; diesfalls läge nämlich ein - nur nach Maßgabe der für Freiheitsstrafen an sich geltenden Bestimmungen möglicher (§ 409 Abs 3 StPO) - Aufschub der Ersatzfreiheitsstrafe vor, den die §§ 5f StVG aber zum Zwecke der Zahlung einer Geldstrafe nicht vorsehen.« Gerechnet in `aufschubNachAnordnungDerErsatzfreiheitsstrafe` (nach Anordnung des Vollzugs wegen Terminverlusts kein Zahlungsaufschub mehr).

Gelesen und nicht übernommen:
* **§ 409a:** OLG Graz RG0000173 (`ECLI:AT:OLG0639:2019:RG0000173`, 10Bs218/19p; 2019-08-05; Norm StPO § 409a): »Ratenzahlung von Gebühren nach § 381 Abs 1 StPO« (nur ein Stichwort ohne Voraussetzung, Höhe oder Frist; ob Gebühren nach § 381 Abs 1 dem Aufschub unterliegen, ist eine Frage der Ausdehnung auf Kosten des Strafverfahrens und läuft über `Zahlungsgegenstand.kostenDesStrafverfahrens`), RS0101608 (OGH, 1987; eine weitere Anfechtung der im Rechtsmittelverfahren ergangenen Entscheidung ist dem österreichischen Strafprozess fremd: derselbe Gedanke wie RS0107396, gerechnet in `StPO.VollstreckungStrafurteil.rechtsmittelGegen`, ohne eigenen Rechenschritt des § 409a).

## Spannungen

### § 409a Abs 1: Aufschub nur bei Geldstrafe und Geldbetrag nach § 20 StGB (Wortlaut) gegen die Ausdehnung auf Kosten und andere Geldsanktionen (Rechtsprechung)
**Art:** Ergänzung

**Wortlaut:** § 409a Abs 1: „Wenn die unverzügliche Zahlung einer Geldstrafe oder eines Geldbetrages nach § 20 StGB den Zahlungspflichtigen unbillig hart träfe, hat der Vorsitzende auf Antrag durch Beschluß einen angemessenen Aufschub zu gewähren.“

**Rechtsprechung:** OLG Linz RL0000169 (`ECLI:AT:OLG0459:2016:RL0000169`) und RL0000164 (`ECLI:AT:OLG0459:2015:RL0000164`): Die Gesetzeslücke im Einbringungsverfahren hinsichtlich der von ordentlichen Gerichten in Strafsachen verhängten Geldstrafen aller Art, der für verfallen erklärten Geldbeträge und der Kosten des Strafverfahrens betreffenden Stundungs- und Ratenzahlungsgesuche wird durch analoge Anwendung des § 409a Abs 1 geschlossen. OLG Linz RL0000136: Geldsanktion nach dem EU-JZG wie eine inländische Geldstrafe. OLG Wien RW0000441 (`ECLI:AT:OLG0009:2009:RW0000441`): Geldbuße nach dem Kartellgesetz.

**Modell:** Der Text nennt die Geldstrafe und den Geldbetrag nach § 20 StGB. Diese sind unabhängig von der Lesart `besteht`. Die weiteren Gegenstände (Kosten, EU-Geldsanktionen, Kartellbußen) hängen von der Eingabe `Ausdehnung` ab: ohne Analogie ‚nicht geregelt‘, mit der Analogie der Oberlandesgerichte `besteht`, bei Divergenz (Voreinstellung) `offen`. Die Rechtssätze sind Rechtsprechung der Oberlandesgerichte, nicht des Obersten Gerichtshofs; ob der Oberste Gerichtshof sie bestätigt, ist nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Unbillig hart‘ (Abs 1):** Eine Wertung ohne feste Grenze; das Modell führt sie als Wertung (Voreinstellung offen).
* **‚Angemessener Aufschub‘ (Abs 1):** Die Länge im Einzelfall bestimmt der Vorsitzende; das Modell rechnet nur die Höchstgrenze nach Abs 2 und Abs 3.
* **‚180, nicht aber 360 Tagessätze übersteigend‘ (Abs 2 Z 2):** Das Modell liest: von 181 bis 360 Tagessätze; bei 360 Tagessätzen zwei Jahre, bei 361 drei Jahre.
* **‚Nicht länger als ein Jahr‘ (Abs 2 Z 1):** Ein Jahr rechnet das Modell als zwölf Monate ab dem Beginn des Aufschubs (`Datum.plusMonate`, Klemmregel am Monatsende), das Ende ist ein Datum: „zwölf Monate und ein Tag“ ist darstellbar und ausgeschlossen. Ob § 84 Abs 1 Z 5 ein Ende auf einen Werktag verschiebt, sagt der Text nicht (der Aufschub ist eine vom Gericht gesetzte Frist, nicht eine Verfahrensfrist), das Modell rechnet daher ohne Verschiebung (Annahme). Der Beginn des Aufschubs ist das Datum des Beschlusses (Annahme; der Text nennt ihn nicht).
* **‚Um ein weiteres Jahr‘ (Abs 3 Satz 3):** Der Text verlängert den gewährten Aufschub um höchstens ein Jahr. Das Modell begrenzt das Ende mit dem äußersten Maß, der Höchstdauer nach Abs 2 plus zwölf Monate (Annahme): Da die gewährte Frist höchstens so lang ist wie die Höchstdauer, ist das dasselbe Höchstmaß wie ‚gewährte Frist plus zwölf Monate‘; die Länge der Verlängerung im Einzelfall rechnet das Modell nicht.
* **‚Nicht eingerechnet‘ (Abs 3 Satz 1):** Die Tage der Anhaltung verlängern das Ende der gewährten Frist um ebenso viele Tage (`aufschubsfristEnde`, Annahme); sie zählen nicht gegen die Höchstdauer nach Abs 2, die die gewährte Frist begrenzt.
* **‚Mit mindestens zwei Ratenzahlungen in Verzug‘ (Abs 4 Satz 1):** Das Modell zählt die Raten im Verzug als Zahl (Eingabe).
* **‚Nur mit der Maßgabe‘ (Abs 4 Satz 1):** Notwendige Bedingung der Gestattung von Teilbeträgen: Ohne die Maßgabe im Beschluss ist die Ratenzahlung nicht zu gestatten (`ratenzahlungGestattet`, `ausgeschlossen`); mit ihr folgt die Gestattung daraus allein nicht. Die Folge (alle Teilbeträge fällig) rechnet `ZahlungsaufschubGeldstrafe.terminverlust`.

## Befunde

* **Aufschub (`aufschub_beispiele`):** Bei unbillig harter Zahlung auf Antrag Pflicht; die Ausdehnung auf Kosten, Geldbußen und EU-Geldsanktionen als Lesart (ohne Analogie nichts geregelt, bei Divergenz offen).
* **Höchstdauer (`hoechstdauer_beispiele`):** Die Grenzen 180/181 und 360/361 Tagessätze beidseitig, ein Jahr bei Zahlung auf einmal, fünf Jahre bei einer nicht in Tagessätzen bemessenen Strafe, die Verlängerung um ein Jahr; Enden als Daten, „zwölf Monate und ein Tag“ ist ausgeschlossen.
* **Anrechnung (`anhaltung_beispiele`):** Haft zählt nicht zur Aufschubsfrist (das Ende rückt um die Tage der Anhaltung), wohl aber der Präsenzdienst und die stationäre Therapie nach Weisung; eine Anhaltung länger als die verstrichene Zeit ist unmöglich.
* **Terminverlust (`terminverlust_beispiele`):** Bei Verzug mit zwei Raten werden alle Teilbeträge fällig; Ratenzahlung nur mit der Maßgabe; nach der Anordnung der Ersatzfreiheitsstrafe kein Aufschub; die vierzehntägige Frist des § 409 Abs 1 bei Aufschub sogleich nach der Verkündung.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent, Tagessätze sind Zahlen, Fristen sind Daten.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 59 Mutanten, 49 gültig, 49 getötet, 0 überlebt, 10 ungültig. Sätze ohne brechenden Mutanten: `wortlaut_unabhaengig_von_der_ausdehnung` und `ausdehnung_nur_bei_den_rechtsprechungsfaellen`; von Hand gebrochen (die Geldstrafe ‚nicht geregelt‘; Kosten ohne Analogie ‚besteht‘), der Bau scheitert jeweils am Satz und an einem Beispiel. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `aufschubAnwendbar`, `anhaltungAufBehoerdlicheAnordnung` und `aufschubsfristEnde`; je von Hand gebrochen (andere Zahlungen ‚besteht‘; stationäre Therapie ‚besteht‘; Tage der Anhaltung 0), die Beispiele (`aufschub_beispiele`, `anhaltung_beispiele`) brechen.

## Nicht modelliert

* @nicht-modelliert p409a/abs4/satz2: Anmerkung „(Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 93/2007)“ ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 409a StPO, OLG RL0000169, RL0000164, RL0000136, RW0000441, RI0000133, RL0000036, RL0000018, OGH RS0119768, RS0101513 | `aufschub_beispiele`, `hoechstdauer_beispiele`, `anhaltung_beispiele`, `terminverlust_beispiele`, `hoechstdauer_nie_ueber_fuenf_jahre`, `aeusserstes_mass_nie_ueber_sechs_jahre`, `bruecke_aufforderung_409`, `ausdehnung_nur_bei_den_rechtsprechungsfaellen`

namespace AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft (hinreichend)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Aufschub -/

/-- Die Zahlungen, für die ein Aufschub in Betracht kommt. -/
inductive Zahlungsgegenstand where
  /-- Eine Geldstrafe (Abs 1). -/
  | geldstrafe
  /-- Ein Geldbetrag nach § 20 StGB (Abs 1). -/
  | geldbetragNach20Stgb
  /-- Kosten des Strafverfahrens (RL0000164). -/
  | kostenDesStrafverfahrens
  /-- Eine Geldsanktion nach dem vierten Abschnitt des EU-JZG (RL0000136). -/
  | geldsanktionNachEuJzg
  /-- Eine Geldbuße nach dem Kartellgesetz (RW0000441). -/
  | geldbusseNachKartellgesetz
  /-- Eine andere Zahlung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ob der Aufschub auch für die von den Oberlandesgerichten einbezogenen Zahlungen gilt: nur nach dem Wortlaut (keine Analogie), nach der Analogie der Oberlandesgerichte, oder offen (die Lesarten gehen auseinander; Voreinstellung der Eingabe). -/
inductive Ausdehnung where
  /-- Nur der Wortlaut des Abs 1: Geldstrafe und Geldbetrag nach § 20 StGB. -/
  | keine
  /-- Die entsprechende Anwendung des Abs 1 nach der Rechtsprechung der Oberlandesgerichte (RL0000169, RL0000164, RL0000136, RW0000441). -/
  | analogieDerOberlandesgerichte
  /-- Offen, welche Lesart gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 409a Abs 1 (Wortlaut) und Rechtsprechung (RL0000169, RL0000164, RL0000136, RW0000441): Der Aufschub nach Abs 1 gilt für die Geldstrafe und den Geldbetrag nach § 20 StGB (`besteht`, unabhängig von der Lesart). Die Oberlandesgerichte wenden ihn in entsprechender Anwendung auch auf Kosten des Strafverfahrens, Geldsanktionen nach dem EU-JZG und Geldbußen nach dem Kartellgesetz an: mit der Analogie `besteht`, ohne sie `nichtGeregelt`, bei offener Lesart `offen`. Für andere Zahlungen sagt die Bestimmung nichts.
    * @key p409a/abs1 -/
def aufschubAnwendbar (l : Ausdehnung) : Zahlungsgegenstand → Ausgang
  | .geldstrafe | .geldbetragNach20Stgb => .besteht
  | .andere => .nichtGeregelt
  | .kostenDesStrafverfahrens | .geldsanktionNachEuJzg | .geldbusseNachKartellgesetz =>
    match l with
    | .keine => .nichtGeregelt
    | .analogieDerOberlandesgerichte => .besteht
    | .offen => .offen

/-- § 409a Abs 1: Wenn die unverzügliche Zahlung den Zahlungspflichtigen unbillig hart träfe (Wertung), hat der Vorsitzende auf Antrag durch Beschluss einen angemessenen Aufschub zu gewähren (hinreichend: Antrag, Anwendbarkeit und unbillige Härte ergeben `besteht`; fehlt der Antrag oder die Anwendbarkeit, `nichtGeregelt`; ist die Anwendbarkeit offen und die Härte nicht ausgeschlossen, oder die Härte offen, `offen`).
    * @key p409a/abs1 -/
def aufschubZuGewaehren (l : Ausdehnung) (g : Zahlungsgegenstand) (antragGestellt : Bool) (unbilligHart : Wertung) : Ausgang :=
  if !antragGestellt then .nichtGeregelt
  else match aufschubAnwendbar l g with
    | .besteht => vonWertungHinreichend unbilligHart
    | .offen => (match vonWertungHinreichend unbilligHart with
      | .nichtGeregelt => .nichtGeregelt
      | _ => .offen)
    | _ => .nichtGeregelt

/-- Wer über das Ratengesuch entscheidet. -/
inductive Ratengericht where
  /-- Der Vorsitzende des Gerichts, das die Geldstrafe verhängt hat (Abs 1). -/
  | vorsitzenderDesUrteilsgerichts
  /-- Das Gericht, in dessen Verfahren der Widerruf der bedingten Strafnachsicht ausgesprochen wurde (RS0101513). -/
  | gerichtDesWiderrufs
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0101513, zu § 396) zu § 409a Abs 1: Betrifft das Ratengesuch eine Geldstrafe, die auf Grund des Widerrufs der bedingten Strafnachsicht nunmehr zu begleichen ist, entscheidet nicht das Gericht, das seinerzeit die bedingte Strafnachsicht gewährt hat, sondern das Gericht, in dessen Verfahren der Widerruf ausgesprochen worden ist. Sonst entscheidet der Vorsitzende nach Abs 1. Altersvermerk: der Rechtssatz stammt von 1989 und nennt § 494a als Widerrufsnorm.
    * Rechtsprechung zu § 409a. -/
def zustaendigesGerichtFuerRatengesuch (geldstrafeBeruhtAufWiderruf : Bool) : Ratengericht :=
  if geldstrafeBeruhtAufWiderruf then .gerichtDesWiderrufs else .vorsitzenderDesUrteilsgerichts

/-! ## Abs 2 und 3: Höchstdauer, Anhaltung, Verlängerung -/

/-- Wie die Strafe bemessen ist: in Tagessätzen (Anzahl) oder anders (Abs 2 Z 3). -/
inductive Bemessung where
  /-- In der angegebenen Zahl von Tagessätzen. -/
  | tagessaetze (n : Nat)
  /-- Nicht in Tagessätzen (zum Beispiel ein Geldbetrag nach § 20 StGB). -/
  | nichtInTagessaetzen
  deriving DecidableEq, Repr

/-- Wie gezahlt wird: auf einmal oder in Teilbeträgen. -/
inductive Zahlungsweise where
  | aufEinmal
  | teilbetraege
  deriving DecidableEq, Repr

/-- § 409a Abs 2 Z 1, 2, 2a und 3: Die längste Dauer des Aufschubs in Monaten: bei Zahlung auf einmal ein Jahr; bei Teilbeträgen einer Strafe von höchstens 180 Tagessätzen ein Jahr, von mehr als 180 und höchstens 360 Tagessätzen zwei Jahre, von mehr als 360 Tagessätzen drei Jahre; bei einer nicht in Tagessätzen bemessenen Strafe oder einem Geldbetrag nach § 20 StGB in Teilbeträgen fünf Jahre.
    * @key p409a/abs2/satz1
    * @key p409a/abs2/z1
    * @key p409a/abs2/z2
    * @key p409a/abs2/z2a
    * @key p409a/abs2/z3 -/
def hoechstdauerMonate (w : Zahlungsweise) (b : Bemessung) : Nat :=
  match w, b with
  | .aufEinmal, _ => 12
  | .teilbetraege, .nichtInTagessaetzen => 60
  | .teilbetraege, .tagessaetze n => if n ≤ 180 then 12 else if n ≤ 360 then 24 else 36

/-- § 409a Abs 3 Satz 3: Mit Rücksicht auf Entschädigungszahlungen, die innerhalb der zur Zahlung gewährten Frist geleistet werden, kann der Aufschub angemessen, längstens aber um ein weiteres Jahr (zwölf Monate) verlängert werden (Ermächtigung, hinreichend: Entschädigungszahlungen innerhalb der Frist ergeben `besteht`).
    * @key p409a/abs3/satz3 -/
def verlaengerungMoeglich (entschaedigungszahlungenInnerhalbDerFrist : Bool) : Ausgang := hinreichend entschaedigungszahlungenInnerhalbDerFrist

/-- Die äußerste Dauer des Aufschubs in Monaten einschließlich einer Verlängerung nach Abs 3 Satz 3 (Annahme: zwölf Monate zusätzlich zur Höchstdauer nach Abs 2; die gewährte Frist ist höchstens so lang wie diese, das Höchstmaß ist dasselbe wie ‚gewährte Frist plus zwölf Monate‘).
    * @key p409a/abs3/satz3 -/
def aeusserstesMass (w : Zahlungsweise) (b : Bemessung) (entschaedigungszahlungenInnerhalbDerFrist : Bool) : Nat :=
  hoechstdauerMonate w b + (if verlaengerungMoeglich entschaedigungszahlungenInnerhalbDerFrist = .besteht then 12 else 0)

/-- Das späteste zulässige Ende des Aufschubs: der Beginn (das Datum des Beschlusses, Annahme) plus das äußerste Maß in Monaten (`Datum.plusMonate`, ohne Verschiebung nach § 84 Abs 1 Z 5, Annahme).
    * @key p409a/abs2/satz1 -/
def hoechstesEnde (w : Zahlungsweise) (b : Bemessung) (entschaedigungszahlungenInnerhalbDerFrist : Bool) (beginn : { d : Datum // d.gueltig = true }) : Datum :=
  beginn.val.plusMonate (aeusserstesMass w b entschaedigungszahlungenInnerhalbDerFrist)

/-- § 409a Abs 2 (der Aufschub darf nicht länger sein): Ein gewährter Aufschub, dessen Ende nach dem spätesten zulässigen Ende liegt (auch nur um einen Tag, „zwölf Monate und ein Tag“), ist unzulässig (`ausgeschlossen`); sonst sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p409a/abs2/satz1 -/
def aufschubdauerZulaessig (w : Zahlungsweise) (b : Bemessung) (entschaedigungszahlungenInnerhalbDerFrist : Bool) (beginn gewaehrtesEnde : { d : Datum // d.gueltig = true }) : Ausgang :=
  if (hoechstesEnde w b entschaedigungszahlungenInnerhalbDerFrist beginn).lt gewaehrtesEnde.val then .ausgeschlossen else .nichtGeregelt

/-- Die Arten einer Anhaltung oder Unterbringung, die in der Aufschubsfrist zu prüfen sind. -/
inductive Anhaltungsart where
  /-- Eine Haft oder Unterbringung auf behördliche Anordnung. -/
  | haftOderUnterbringung
  /-- Ein stationärer Aufenthalt zur Entzugstherapie in Befolgung einer Weisung nach § 51 Abs 3 StGB (RI0000133). -/
  | stationaereTherapieNachWeisung
  /-- Der Präsenzdienst beim Bundesheer (RL0000036). -/
  | praesenzdienst
  deriving DecidableEq, Repr

/-- § 409a Abs 3 Satz 1 mit RI0000133 und RL0000036: Zeiten, in denen der Zahlungspflichtige auf behördliche Anordnung angehalten worden ist, werden in die Aufschubsfrist nicht eingerechnet (`besteht`); die stationäre Therapie nach Weisung und der Präsenzdienst sind keine Anhaltung auf behördliche Anordnung (`ausgeschlossen`), die Zeit ist einzurechnen.
    * @key p409a/abs3/satz1 -/
def anhaltungAufBehoerdlicheAnordnung : Anhaltungsart → Ausgang
  | .haftOderUnterbringung => .besteht
  | .stationaereTherapieNachWeisung | .praesenzdienst => .ausgeschlossen

/-- Die in die Aufschubsfrist eingerechnete Zeit in Tagen: die verstrichene Zeit ohne die Tage der Anhaltung auf behördliche Anordnung (§ 409a Abs 3 Satz 1). Eine Anhaltung, die länger dauert als die verstrichene Zeit, ist unmöglich (`none`).
    * @key p409a/abs3/satz1 -/
def eingerechneteTage (verstricheneTage tageDerAnhaltung : Nat) : Option Nat :=
  if tageDerAnhaltung ≤ verstricheneTage then some (verstricheneTage - tageDerAnhaltung) else none

/-- Das Ende der gewährten Aufschubsfrist unter Berücksichtigung der Anhaltung: Beginn plus die gewährten Monate (`Datum.plusMonate`), dazu die Tage der Anhaltung auf behördliche Anordnung (`Datum.plusTage`, für Jahre ab 2000), weil sie nicht eingerechnet werden (§ 409a Abs 3 Satz 1; Annahme).
    * @key p409a/abs3/satz1 -/
def aufschubsfristEnde (beginn : { d : Datum // d.gueltig = true }) (gewaehrteMonate tageDerAnhaltung : Nat) : Datum :=
  (beginn.val.plusMonate gewaehrteMonate).plusTage tageDerAnhaltung

/-- § 409a Abs 3 Satz 2: Leistet der Zahlungspflichtige zur Schadloshaltung oder Genugtuung eines durch die strafbare Handlung Geschädigten Zahlungen, so ist dies bei der Entscheidung über einen Antrag auf Aufschub angemessen zu berücksichtigen (Pflicht, `besteht`, wenn Zahlungen geleistet werden).
    * @key p409a/abs3/satz2 -/
def zahlungenAnDenGeschaedigtenBeruecksichtigen (leistetZahlungen : Bool) : Ausgang := hinreichend leistetZahlungen

/-! ## Abs 4: Terminverlust -/

/-- § 409a Abs 4 Satz 1: Die Entrichtung in Teilbeträgen darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Zahlungspflichtige mit mindestens zwei Ratenzahlungen in Verzug ist (`besteht` die Fälligkeit bei zwei oder mehr Raten im Verzug; bei weniger sagt der Satz nichts).
    * @key p409a/abs4/satz1 -/
def terminverlust (ratenImVerzug : Nat) : Ausgang := hinreichend (2 ≤ ratenImVerzug)

/-- § 409a Abs 4 Satz 1 („nur mit der Maßgabe“): Die Entrichtung in Teilbeträgen darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge bei Verzug mit mindestens zwei Raten sofort fällig werden. Notwendige Bedingung: Ohne die Maßgabe im Beschluss ist die Gestattung von Teilbeträgen `ausgeschlossen`; mit ihr folgt die Gestattung daraus allein nicht (`nichtGeregelt`); bei Zahlung auf einmal sagt Abs 4 nichts (`nichtGeregelt`).
    * @key p409a/abs4/satz1 -/
def ratenzahlungGestattet (w : Zahlungsweise) (massgabeAufgenommen : Bool) : Ausgang :=
  match w with
  | .aufEinmal => .nichtGeregelt
  | .teilbetraege => if massgabeAufgenommen then .nichtGeregelt else .ausgeschlossen

/-- Rechtsprechung (RS0119768) zu § 409a: Nach Anordnung des Vollzugs der Ersatzfreiheitsstrafe als Folge eingetretenen Terminverlusts kommt die Gewährung eines Zahlungsaufschubs keinesfalls mehr in Betracht (`ausgeschlossen`).
    * Rechtsprechung zu § 409a. -/
def aufschubNachAnordnungDerErsatzfreiheitsstrafe (vollzugAngeordnetWegenTerminverlusts : Bool) : Ausgang :=
  if vollzugAngeordnetWegenTerminverlusts then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RL0000018) zu § 409a: Wird dem zu einer Geldstrafe Verurteilten sogleich nach Verkündung des Urteils Ratenzahlung oder Stundung gewährt, wird damit die ein- beziehungsweise zweijährige Frist in Gang gesetzt, und die vierzehntägige Frist des § 409 Abs 1 ist obsolet (`ausgeschlossen`).
    * Rechtsprechung zu § 409a. -/
def aufforderungsfristNach409 (aufschubSogleichNachVerkuendungGewaehrt : Bool) : Ausgang :=
  if aufschubSogleichNachVerkuendungGewaehrt then .ausgeschlossen else .nichtGeregelt

/-- § 409 Abs 1 mit RL0000018 und § 409a: Die vierzehntägige Frist der Zahlungsaufforderung gilt, wenn die Aufforderung nach `VollstreckungVermoegensanordnung.zahlungsaufforderung` zu ergehen hat (`besteht`) und kein Aufschub sogleich nach der Verkündung gewährt ist; ist er gewährt, ist die Frist obsolet (`ausgeschlossen`). Ob die Aufforderung selbst entfällt, sagt der Rechtssatz nicht: die Pflicht der `zahlungsaufforderung` bleibt unverändert.
    * Rechtsprechung zu § 409a. -/
def vierzehntaegigeFristGilt (a : AustrianLawLean.StPO.VollstreckungVermoegensanordnung.Zahlungsanspruch) (rechtskraeftig : Bool) (betragCent : Nat)
    (n : AustrianLawLean.StPO.VollstreckungVermoegensanordnung.BedingteNachsicht) (nichtUnverzueglichErlegt aufschubSogleichGewaehrt : Bool) : Ausgang :=
  match aufforderungsfristNach409 aufschubSogleichGewaehrt with
  | .ausgeschlossen => .ausgeschlossen
  | _ => AustrianLawLean.StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung a rechtskraeftig betragCent n nichtUnverzueglichErlegt

/-! ## Sätze -/

/-- Die längste Dauer des Aufschubs nach Abs 2 übersteigt nie fünf Jahre (60 Monate), für jede Zahlungsweise und jede Bemessung (jede Tagessatzzahl). -/
theorem hoechstdauer_nie_ueber_fuenf_jahre (w : Zahlungsweise) (b : Bemessung) : hoechstdauerMonate w b ≤ 60 := by
  unfold hoechstdauerMonate
  split <;> try omega
  split <;> try omega
  split <;> omega

/-- Das äußerste Maß einschließlich der Verlängerung nach Abs 3 Satz 3 übersteigt nie sechs Jahre (72 Monate), für jede Zahlungsweise, jede Bemessung und jede Eingabe zur Entschädigung. -/
theorem aeusserstes_mass_nie_ueber_sechs_jahre (w : Zahlungsweise) (b : Bemessung) (e : Bool) : aeusserstesMass w b e ≤ 72 := by
  have h := hoechstdauer_nie_ueber_fuenf_jahre w b
  unfold aeusserstesMass
  split <;> omega

/-- Je mehr Tagessätze, desto länger darf der Aufschub bei Teilzahlung dauern, nie kürzer (für alle Zahlen). -/
theorem hoechstdauer_monoton (m n : Nat) (h : m ≤ n) :
    hoechstdauerMonate .teilbetraege (.tagessaetze m) ≤ hoechstdauerMonate .teilbetraege (.tagessaetze n) := by
  unfold hoechstdauerMonate
  by_cases h1 : m ≤ 180 <;> by_cases h2 : m ≤ 360 <;> by_cases h3 : n ≤ 180 <;> by_cases h4 : n ≤ 360 <;> simp [h1, h2, h3, h4] <;> omega

/-- Bei Zahlung auf einmal gilt immer ein Jahr, unabhängig von der Bemessung (§ 409a Abs 2 Z 1). -/
theorem auf_einmal_immer_ein_jahr (b : Bemessung) : hoechstdauerMonate .aufEinmal b = 12 := by
  cases b <;> rfl

/-- Brücke zu `StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung` (RL0000018, § 409 Abs 1): Ist sofort nach der Verkündung ein Aufschub gewährt, ist die vierzehntägige Frist der Zahlungsaufforderung obsolet (`ausgeschlossen`), für jeden Anspruch, jeden Betrag und jede Nachsicht; ist keiner gewährt, gilt die Frist genau so, wie die Aufforderung besteht. -/
theorem bruecke_aufforderung_409 (a : AustrianLawLean.StPO.VollstreckungVermoegensanordnung.Zahlungsanspruch) (r : Bool) (b : Nat)
    (n : AustrianLawLean.StPO.VollstreckungVermoegensanordnung.BedingteNachsicht) (e : Bool) :
    vierzehntaegigeFristGilt a r b n e true = .ausgeschlossen ∧
    vierzehntaegigeFristGilt a r b n e false = AustrianLawLean.StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung a r b n e := by
  simp [vierzehntaegigeFristGilt, aufforderungsfristNach409]

/-- Der Aufschub gilt für die Geldstrafe und den Geldbetrag nach § 20 StGB unabhängig von der Lesart (Wortlaut), für die weiteren Gegenstände ändert die Lesart das Ergebnis (für jede Lesart und jeden Gegenstand). -/
theorem wortlaut_unabhaengig_von_der_ausdehnung (l : Ausdehnung) :
    aufschubAnwendbar l .geldstrafe = .besteht ∧ aufschubAnwendbar l .geldbetragNach20Stgb = .besteht := by
  cases l <;> decide

/-- Ohne die Analogie der Oberlandesgerichte sagt § 409a für Kosten, EU-Geldsanktionen und Kartellbußen nichts (`nichtGeregelt`), mit ihr `besteht` der Aufschub, bei offener Lesart ist das Ergebnis `offen` (für jeden dieser drei Gegenstände). -/
theorem ausdehnung_nur_bei_den_rechtsprechungsfaellen (g : Zahlungsgegenstand) (h1 : g ≠ .geldstrafe) (h2 : g ≠ .geldbetragNach20Stgb) (h3 : g ≠ .andere) :
    aufschubAnwendbar .keine g = .nichtGeregelt ∧ aufschubAnwendbar .analogieDerOberlandesgerichte g = .besteht ∧ aufschubAnwendbar .offen g = .offen := by
  cases g <;> simp_all [aufschubAnwendbar]

/-- Eine Anhaltung, die nicht länger dauert als die verstrichene Zeit, lässt die eingerechnete Zeit und die Anhaltung zusammen die verstrichene Zeit ergeben (für alle Zahlen). -/
theorem eingerechnet_plus_anhaltung (v a : Nat) (h : a ≤ v) : ∃ e, eingerechneteTage v a = some e ∧ e + a = v := by
  refine ⟨v - a, ?_, by omega⟩
  simp [eingerechneteTage, h]

/-- Ratenzahlung in Teilbeträgen ist ohne die Maßgabe nie zu gestatten (`ausgeschlossen`) und mit ihr nie schon dadurch geboten (nie `besteht`). -/
theorem ratenzahlung_nur_mit_massgabe (m : Bool) : (ratenzahlungGestattet .teilbetraege false = .ausgeschlossen) ∧ ratenzahlungGestattet .teilbetraege m ≠ .besteht := by
  cases m <;> decide

/-- Bei Terminverlust (zwei Raten im Verzug) sind alle Teilbeträge fällig, bei höchstens einer Rate im Verzug nicht (für jede Zahl). -/
theorem terminverlust_ab_zwei_raten (n : Nat) : terminverlust n = .besteht ↔ 2 ≤ n := by
  unfold terminverlust hinreichend
  split <;> simp_all

/-! ## Beispiele -/

/-- Beispiele zum Aufschub: Bei unbillig harter Zahlung auf Antrag `besteht` die Pflicht für die Geldstrafe und den Geldbetrag nach § 20 StGB (in jeder Lesart) und mit der Analogie der Oberlandesgerichte für Kosten, EU-Geldsanktionen und Kartellbußen; ohne Analogie nichts geregelt, bei offener Lesart offen (außer die Härte ist ausgeschlossen); ohne Antrag oder bei anderer Zahlung nichts; offene Härte bleibt offen; das Gericht bei Widerruf. -/
theorem aufschub_beispiele :
    aufschubZuGewaehren .keine .geldstrafe true .ja = .besteht ∧ aufschubZuGewaehren .keine .geldbetragNach20Stgb true .ja = .besteht ∧
    aufschubZuGewaehren .analogieDerOberlandesgerichte .kostenDesStrafverfahrens true .ja = .besteht ∧
    aufschubZuGewaehren .analogieDerOberlandesgerichte .geldsanktionNachEuJzg true .ja = .besteht ∧ aufschubZuGewaehren .analogieDerOberlandesgerichte .geldbusseNachKartellgesetz true .ja = .besteht ∧
    aufschubZuGewaehren .keine .kostenDesStrafverfahrens true .ja = .nichtGeregelt ∧ aufschubZuGewaehren .keine .geldsanktionNachEuJzg true .ja = .nichtGeregelt ∧
    aufschubZuGewaehren .keine .geldbusseNachKartellgesetz true .ja = .nichtGeregelt ∧
    aufschubZuGewaehren .offen .kostenDesStrafverfahrens true .ja = .offen ∧ aufschubZuGewaehren .offen .kostenDesStrafverfahrens true .offen = .offen ∧
    aufschubZuGewaehren .offen .kostenDesStrafverfahrens true .nein = .nichtGeregelt ∧ aufschubZuGewaehren .offen .geldstrafe true .ja = .besteht ∧
    aufschubZuGewaehren .keine .geldstrafe false .ja = .nichtGeregelt ∧ aufschubZuGewaehren .keine .geldstrafe true .nein = .nichtGeregelt ∧ aufschubZuGewaehren .keine .geldstrafe true .offen = .offen ∧
    aufschubZuGewaehren .keine .andere true .ja = .nichtGeregelt ∧
    zustaendigesGerichtFuerRatengesuch true = .gerichtDesWiderrufs ∧ zustaendigesGerichtFuerRatengesuch false = .vorsitzenderDesUrteilsgerichts := by
  decide

/-- Beispiele zur Höchstdauer (Monate), beidseitig: Zahlung auf einmal 12; Teilbeträge: bis 180 Tagessätze 12, 181 bis 360 Tagessätze 24, ab 361 Tagessätzen 36, nicht in Tagessätzen 60; mit Entschädigungszahlungen jeweils 12 mehr. Ein Aufschub ab dem Beschluss am 21. Dezember 2026 darf bei 100 Tagessätzen in Teilbeträgen bis zum 21. Dezember 2027 dauern, mit Entschädigungszahlungen bis 21. Dezember 2028; ein Tag mehr („zwölf Monate und ein Tag“) ist ausgeschlossen; bei Beschluss am 31. Jänner 2027 und 12 Monaten endet das Höchstmaß am 31. Jänner 2028, bei Beschluss am 29. Februar 2028 am 28. Februar 2029 (Klemmregel). -/
theorem hoechstdauer_beispiele :
    hoechstdauerMonate .aufEinmal (.tagessaetze 500) = 12 ∧ hoechstdauerMonate .aufEinmal .nichtInTagessaetzen = 12 ∧
    hoechstdauerMonate .teilbetraege (.tagessaetze 1) = 12 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 180) = 12 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 181) = 24 ∧
    hoechstdauerMonate .teilbetraege (.tagessaetze 360) = 24 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 361) = 36 ∧ hoechstdauerMonate .teilbetraege .nichtInTagessaetzen = 60 ∧
    aeusserstesMass .teilbetraege (.tagessaetze 100) true = 24 ∧ aeusserstesMass .teilbetraege (.tagessaetze 100) false = 12 ∧ aeusserstesMass .teilbetraege .nichtInTagessaetzen true = 72 ∧
    hoechstesEnde .teilbetraege (.tagessaetze 100) false ⟨⟨2026, 12, 21⟩, by decide⟩ = ⟨2027, 12, 21⟩ ∧
    hoechstesEnde .teilbetraege (.tagessaetze 100) true ⟨⟨2026, 12, 21⟩, by decide⟩ = ⟨2028, 12, 21⟩ ∧
    hoechstesEnde .teilbetraege (.tagessaetze 100) false ⟨⟨2027, 1, 31⟩, by decide⟩ = ⟨2028, 1, 31⟩ ∧
    hoechstesEnde .teilbetraege (.tagessaetze 100) false ⟨⟨2028, 2, 29⟩, by decide⟩ = ⟨2029, 2, 28⟩ ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2027, 12, 21⟩, by decide⟩ = .nichtGeregelt ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2027, 12, 22⟩, by decide⟩ = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) true ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2028, 12, 21⟩, by decide⟩ = .nichtGeregelt ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) true ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2028, 12, 22⟩, by decide⟩ = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 361) false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2029, 12, 21⟩, by decide⟩ = .nichtGeregelt ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 361) false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2029, 12, 22⟩, by decide⟩ = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege .nichtInTagessaetzen false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2031, 12, 21⟩, by decide⟩ = .nichtGeregelt ∧
    aufschubdauerZulaessig .teilbetraege .nichtInTagessaetzen false ⟨⟨2026, 12, 21⟩, by decide⟩ ⟨⟨2031, 12, 22⟩, by decide⟩ = .ausgeschlossen ∧
    verlaengerungMoeglich true = .besteht ∧ verlaengerungMoeglich false = .nichtGeregelt ∧
    zahlungenAnDenGeschaedigtenBeruecksichtigen true = .besteht ∧ zahlungenAnDenGeschaedigtenBeruecksichtigen false = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zur Anhaltung: Haft und Unterbringung werden nicht eingerechnet; Präsenzdienst und stationäre Therapie nach Weisung sind keine Anhaltung; von 365 verstrichenen Tagen mit 30 Tagen Haft zählen 335, eine Anhaltung von 30 Tagen bei 10 verstrichenen Tagen ist unmöglich; das Ende eines Aufschubs von 12 Monaten ab 21. Dezember 2026 mit 30 Tagen Haft ist der 20. Jänner 2028, ohne Anhaltung der 21. Dezember 2027. -/
theorem anhaltung_beispiele :
    anhaltungAufBehoerdlicheAnordnung .haftOderUnterbringung = .besteht ∧ anhaltungAufBehoerdlicheAnordnung .stationaereTherapieNachWeisung = .ausgeschlossen ∧
    anhaltungAufBehoerdlicheAnordnung .praesenzdienst = .ausgeschlossen ∧ eingerechneteTage 365 30 = some 335 ∧ eingerechneteTage 10 30 = none ∧ eingerechneteTage 30 30 = some 0 ∧
    aufschubsfristEnde ⟨⟨2026, 12, 21⟩, by decide⟩ 12 30 = ⟨2028, 1, 20⟩ ∧ aufschubsfristEnde ⟨⟨2026, 12, 21⟩, by decide⟩ 12 0 = ⟨2027, 12, 21⟩ := by
  decide +kernel

/-- Beispiele zum Terminverlust: Bei zwei oder mehr Raten im Verzug sind alle Teilbeträge fällig, bei einer oder keiner nicht; Ratenzahlung nur mit der Maßgabe; nach Anordnung der Ersatzfreiheitsstrafe wegen Terminverlusts kein Aufschub; bei Aufschub sogleich nach Verkündung ist die vierzehntägige Frist des § 409 Abs 1 obsolet, die Pflicht zur Aufforderung bleibt. -/
theorem terminverlust_beispiele :
    terminverlust 2 = .besteht ∧ terminverlust 3 = .besteht ∧ terminverlust 1 = .nichtGeregelt ∧ terminverlust 0 = .nichtGeregelt ∧
    ratenzahlungGestattet .teilbetraege false = .ausgeschlossen ∧ ratenzahlungGestattet .teilbetraege true = .nichtGeregelt ∧ ratenzahlungGestattet .aufEinmal false = .nichtGeregelt ∧
    aufschubNachAnordnungDerErsatzfreiheitsstrafe true = .ausgeschlossen ∧ aufschubNachAnordnungDerErsatzfreiheitsstrafe false = .nichtGeregelt ∧
    aufforderungsfristNach409 false = .nichtGeregelt ∧
    vierzehntaegigeFristGilt .geldstrafe true 100000 .keine true true = .ausgeschlossen ∧ vierzehntaegigeFristGilt .geldstrafe true 100000 .keine true false = .besteht ∧
    vierzehntaegigeFristGilt .geldstrafe true 100000 .keine false false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe
