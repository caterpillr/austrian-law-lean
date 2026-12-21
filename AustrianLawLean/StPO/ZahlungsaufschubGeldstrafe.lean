import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.ZustaendigkeitStaatsanwaltschaft
import AustrianLawLean.StPO.VollstreckungVermoegensanordnung

/-!
# Zahlungsaufschub und Ratenzahlung bei Geldstrafen (§ 409a StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 409a (`NOR40173775`).

Das Modul rechnet, **wann der Vorsitzende einen Aufschub der Zahlung gewährt** (Abs 1: wenn die unverzügliche Zahlung unbillig hart träfe, auf Antrag, durch Beschluss), **wie lange er höchstens dauern darf**
(Abs 2: ein Jahr bei Zahlung auf einmal oder bei Teilzahlung von höchstens 180 Tagessätzen, zwei Jahre bei mehr als 180 und höchstens 360, drei Jahre bei mehr als 360 Tagessätzen, fünf Jahre bei einer nicht in
Tagessätzen bemessenen Strafe in Teilbeträgen), **welche Zeiten nicht eingerechnet werden und wie Schadensgutmachung wirkt** (Abs 3: Anhaltung auf behördliche Anordnung, Zahlungen an den Geschädigten, Verlängerung um ein
Jahr) und **wann Teilbeträge sofort fällig werden** (Abs 4: Verzug mit mindestens zwei Raten). Der Abs 5 ist aufgehoben (BGBl. I Nr. 93/2007). Die Rechtsprechung dehnt den Aufschub in entsprechender Anwendung auf Geldstrafen aller Art,
Kosten des Strafverfahrens, Geldsanktionen nach dem EU-JZG und Geldbußen nach dem Kartellgesetz aus. Die Brücken führen zu `StPO.VollstreckungVermoegensanordnung` (die Zahlungsaufforderung
nach § 409 und die Ersatzfreiheitsstrafe).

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

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 409a: 14 (gelesen: 10). **Die weiteren 4 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OLG Linz RL0000169** (`ECLI:AT:OLG0459:2016:RL0000169`, 8Bs43/16d; 2016-03-18; Norm StPO § 409a): »- Schließung der Gesetzeslücke, welche im Einbringungsverfahren hinsichtlich von ordentlichen Gerichten in Strafsachen verhängten Geldstrafen aller Art sowie für verfallen erklärten Geldbeträge betreffende Stundungsgesuche besteht, durch analoge Anwendung des § 409a Abs 1 StPO - Zuständigkeit des Gerichtes zur Entscheidung über von ordentlichen Gerichten in Strafsachen verhängte Geldstrafen aller Art sowie für verfallen erklärte Geldbeträge betreffende Stundungsgesuche im Einbringungsverfahren.« Gerechnet in `aufschubAnwendbar` (Geldstrafen aller Art und für verfallen erklärte Geldbeträge: entsprechende Anwendung von Abs 1).
* **OLG Linz RL0000164** (`ECLI:AT:OLG0459:2015:RL0000164`, 8Bs236/15k; 2015-12-01; Norm StPO § 409a): »- Schließung der Gesetzeslücke, welche im Einbringungsverfahren hinsichtlich Kosten des Strafverfahrens betreffende Ratenzahlungsgesuche besteht, durch analoge Anwendung des § 409a Abs 1 StPO. - Zuständigkeit des Gerichtes zur Entscheidung über Kosten des Strafverfahrens betreffende Ratenzahlungsgesuche im Einbringungsverfahren.« Gerechnet in `aufschubAnwendbar` (Ratenzahlungsgesuche über Kosten des Strafverfahrens: entsprechende Anwendung von Abs 1).
* **OLG Graz RG0000173** (`ECLI:AT:OLG0639:2019:RG0000173`, 10Bs218/19p; 2019-08-05; Norm StPO § 409a): »Ratenzahlung von Gebühren nach § 381 Abs 1 StPO« Gerechnet in `aufschubAnwendbar` (Ratenzahlung von Gebühren nach § 381 Abs 1).
* **OLG Linz RL0000136** (`ECLI:AT:OLG0459:2013:RL0000136`, 9Bs263/13k; 2013-08-21; Norm StPO § 409a): »Bei der Eintreibung einer nach dem vierten Abschnitt des EU-JZG zur Vollstreckung übernommenen Geldsanktion ist wie bei der Eintreibung einer inländischen Geldstrafe vorzugehen, sodass auch § 409a StPO anzuwenden ist, wenngleich § 53d Abs 5 EU-JZG nur ein Vorgehen nach § 409 StPO normiert.« Gerechnet in `aufschubAnwendbar` (Geldsanktion nach dem EU-JZG wie eine inländische Geldstrafe).
* **OLG Wien RW0000441** (`ECLI:AT:OLG0009:2009:RW0000441`, 25Kt12/07; 2009-01-19; Norm StPO § 409a): »Gemäß § 143a KartG 1988 (nunmehr: § 32 KartG 2005) ist die Geldbuße nach den Bestimmungen über die Eintreibung von gerichtlichen Geldstrafen einzubringen. Die Behandlung eines Ratenzahlungsansuchens bezüglich gerichtlicher Geldstrafen ist im XXIII. Hauptstück der StPO (§ 409a) geregelt. Wenn zur Einbringung kartellgerichtlicher Geldbußen auf die Eintreibung von gerichtlichen Geldstrafen verwiesen wird, hat dafür daher die Bestimmung des § 409a StPO Anwendung zu finden.« Gerechnet in `aufschubAnwendbar` (Geldbuße nach dem Kartellgesetz: zur Fassung des § 143a KartG 1988, nunmehr § 32 KartG 2005; Altersvermerk).
* **OLG Innsbruck RI0000133** (`ECLI:AT:OLG0819:2005:RI0000133`, 6Bs42/05k; 2005-03-01; Norm StPO § 409a): »Der in Befolgung einer nach § 51 Abs. 3 StGB ergangenen Weisung bedingte stationäre Aufenthalt zur Entzugstherapie ist nicht einer Anhaltung auf behördliche Anordnung gleichzuhalten.« Gerechnet in `anhaltungAufBehoerdlicheAnordnung` (stationäre Therapie nach Weisung § 51 Abs 3 StGB ist keine Anhaltung).
* **OLG Linz RL0000036** (`ECLI:AT:OLG0459:1999:RL0000036`, 8Bs376/98; 1999-01-05; Norm StPO § 409a): »Die Ableistung des Präsenzdienstes beim Österreichischen Bundesheer ist einer Anhaltung auf behördliche Anordnung nicht gleichzuhalten; die Dauer dieses Dienstes ist in die Aufschubsfrist des § 409a StPO daher einzurechnen.« Gerechnet in `anhaltungAufBehoerdlicheAnordnung` (der Präsenzdienst ist keine Anhaltung).
* **OLG Linz RL0000018** (`ECLI:AT:OLG0459:1997:RL0000018`, 8Bs369/96; 1997-01-10; Norm StPO § 409a): »Wird einem zu einer Geldstrafe Verurteilten sogleich nach Verkündung des Urteils Ratenzahlung oder Stundung gewährt, so wird damit auch die ein- bzw. zweijährige Frist in Gang gesetzt. Die 14-tägige Frist des § 409 Abs.1 ist in diesem Fall obsolet.« Gerechnet in `aufforderungsfristNach409` (Ratenzahlung sogleich nach Verkündung: die Frist des § 409 Abs 1 ist obsolet).
* **OGH RS0101513** (`ECLI:AT:OGH0002:1989:RS0101513`, 12Os110/89; 1989-09-14; zu § 396): »Die Entscheidung über ein Ratengesuch des Verurteilten betreffend eine auf Grund des Widerrufs der bedingten Strafnachsicht nunmehr zu begleichenden Geldstrafe kommt nach der ratio legis des § 494 a StPO (359 BlgNR 17.GP, 53) nicht mehr jenem Gericht zu, welches seinerzeit die bedingte Strafnachsicht gewährt hatte. Solche Entscheidungen sind vielmehr in dem Verfahren zu treffen, in dem der jeweilige Wiederruf ausgesprochen worden ist.« Gerechnet in `zustaendigesGerichtFuerRatengesuch` (Rechtssatz zu § 396, hier eingeordnet: Ratengesuch nach Widerruf der bedingten Strafnachsicht entscheidet das Gericht des Widerrufs; Altersvermerk: von 1989, nennt § 494a).
* **OGH RS0119768** (`ECLI:AT:OGH0002:2005:RS0119768`, 13Os156/04 (13Os157/04); 2005-02-09; zu § 409a): »Nach Anordnung des Vollzuges der Ersatzfreiheitsstrafe als Folge eingetretenen Terminverlustes kommt die Gewährung eines Zahlungsaufschubes keinesfalls mehr in Betracht; diesfalls läge nämlich ein - nur nach Maßgabe der für Freiheitsstrafen an sich geltenden Bestimmungen möglicher (§ 409 Abs 3 StPO) - Aufschub der Ersatzfreiheitsstrafe vor, den die §§ 5f StVG aber zum Zwecke der Zahlung einer Geldstrafe nicht vorsehen.« Gerechnet in `aufschubNachAnordnungDerErsatzfreiheitsstrafe` (nach Anordnung des Vollzugs wegen Terminverlusts kein Zahlungsaufschub mehr).

Gelesen und nicht übernommen:
* **§ 409a:** RS0101608 (OGH, 1987; eine weitere Anfechtung der im Rechtsmittelverfahren ergangenen Entscheidung ist dem österreichischen Strafprozess fremd: derselbe Gedanke wie RS0107396, gerechnet in `StPO.VollstreckungStrafurteil.rechtsmittelGegen`, ohne eigenen Rechenschritt des § 409a).

## Spannungen

### § 409a Abs 1: Aufschub nur bei Geldstrafe und Geldbetrag nach § 20 StGB (Wortlaut) gegen die Ausdehnung auf Kosten und andere Geldsanktionen (Rechtsprechung)
**Art:** Ergänzung

**Wortlaut:** § 409a Abs 1: „Wenn die unverzügliche Zahlung einer Geldstrafe oder eines Geldbetrages nach § 20 StGB den Zahlungspflichtigen unbillig hart träfe, hat der Vorsitzende auf Antrag durch Beschluß einen angemessenen Aufschub zu gewähren.“

**Rechtsprechung:** OLG Linz RL0000169 (`ECLI:AT:OLG0459:2016:RL0000169`) und RL0000164 (`ECLI:AT:OLG0459:2015:RL0000164`): Die Gesetzeslücke im Einbringungsverfahren hinsichtlich der von ordentlichen Gerichten in Strafsachen verhängten Geldstrafen aller Art, der für verfallen erklärten Geldbeträge und der Kosten des Strafverfahrens betreffenden Stundungs- und Ratenzahlungsgesuche wird durch analoge Anwendung des § 409a Abs 1 geschlossen. OLG Graz RG0000173 (`ECLI:AT:OLG0639:2019:RG0000173`): Ratenzahlung von Gebühren nach § 381 Abs 1. OLG Linz RL0000136: Geldsanktion nach dem EU-JZG wie eine inländische Geldstrafe. OLG Wien RW0000441 (`ECLI:AT:OLG0009:2009:RW0000441`): Geldbuße nach dem Kartellgesetz.

**Modell:** Der Text nennt die Geldstrafe und den Geldbetrag nach § 20 StGB. Das Modell nimmt diese als Wortlaut (`besteht`) und die weiteren Gegenstände als entsprechende Anwendung kraft Rechtsprechung (ebenfalls `besteht`, aber im Docstring als Rechtsprechung gekennzeichnet). Die Rechtssätze sind Rechtsprechung der Oberlandesgerichte, nicht des Obersten Gerichtshofs.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Unbillig hart‘ (Abs 1):** Eine Wertung ohne feste Grenze; das Modell führt sie als Wertung (Voreinstellung offen).
* **‚Angemessener Aufschub‘ (Abs 1):** Die Länge im Einzelfall bestimmt der Vorsitzende; das Modell rechnet nur die Höchstgrenze nach Abs 2 und Abs 3.
* **‚180, nicht aber 360 Tagessätze übersteigend‘ (Abs 2 Z 2):** Das Modell liest: von 181 bis 360 Tagessätze; bei 360 Tagessätzen zwei Jahre, bei 361 drei Jahre.
* **‚Nicht länger als ein Jahr‘ (Abs 2 Z 1):** Ein Jahr rechnet das Modell als zwölf Monate; ob § 84 Abs 1 Z 5 ein Ende auf einen Werktag verschiebt, sagt der Text nicht (der Aufschub ist eine vom Gericht gesetzte Frist, nicht eine Verfahrensfrist), das Modell rechnet daher ohne Verschiebung (Annahme).
* **‚Um ein weiteres Jahr‘ (Abs 3 Satz 3):** Das Modell addiert zwölf Monate zur gewährten Frist (Annahme), nicht zur Höchstdauer nach Abs 2.
* **‚Mit mindestens zwei Ratenzahlungen in Verzug‘ (Abs 4 Satz 1):** Das Modell zählt die Raten im Verzug als Zahl (Eingabe).
* **‚Die Maßgabe‘ (Abs 4 Satz 1):** Der Text verlangt die Maßgabe im Beschluss; das Modell rechnet die Folge (alle Teilbeträge fällig) und den Inhalt der Maßgabe als Pflicht.

## Befunde

* **Aufschub (`aufschub_beispiele`):** Bei unbillig harter Zahlung auf Antrag Pflicht; die Ausdehnung auf Kosten, Geldbußen und EU-Geldsanktionen.
* **Höchstdauer (`hoechstdauer_beispiele`):** Die Grenzen 180/181 und 360/361 Tagessätze beidseitig, ein Jahr bei Zahlung auf einmal, fünf Jahre bei einer nicht in Tagessätzen bemessenen Strafe, die Verlängerung um ein Jahr.
* **Anrechnung (`anhaltung_beispiele`):** Haft zählt nicht zur Aufschubsfrist, wohl aber der Präsenzdienst und die stationäre Therapie nach Weisung.
* **Terminverlust (`terminverlust_beispiele`):** Bei Verzug mit zwei Raten werden alle Teilbeträge fällig; nach der Anordnung der Ersatzfreiheitsstrafe kein Aufschub.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent, Tagessätze und Monate sind Zahlen.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem ersten Lauf): 44 Mutanten, 41 gültig, 41 getötet, 0 überlebt, 3 ungültig. Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `aufschubAnwendbar`, `anhaltungAufBehoerdlicheAnordnung`.

## Nicht modelliert

* @nicht-modelliert p409a/abs4/satz2: Anmerkung „(Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 93/2007)“ ohne Rechtsinhalt.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 409a StPO, OLG RL0000169, RL0000164, RG0000173, RL0000136, RW0000441, RI0000133, RL0000036, RL0000018, OGH RS0119768, RS0101513 | `aufschub_beispiele`, `hoechstdauer_beispiele`, `anhaltung_beispiele`, `terminverlust_beispiele`, `hoechstdauer_nie_ueber_fuenf_jahre`, `bruecke_aufforderung_409`

namespace AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe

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
  /-- Kosten des Strafverfahrens (RL0000164, RG0000173). -/
  | kostenDesStrafverfahrens
  /-- Eine Geldsanktion nach dem vierten Abschnitt des EU-JZG (RL0000136). -/
  | geldsanktionNachEuJzg
  /-- Eine Geldbuße nach dem Kartellgesetz (RW0000441). -/
  | geldbusseNachKartellgesetz
  /-- Eine andere Zahlung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 409a Abs 1 (Wortlaut) und Rechtsprechung (RL0000169, RL0000164, RG0000173, RL0000136, RW0000441): Der Aufschub nach Abs 1 gilt für die Geldstrafe und den Geldbetrag nach § 20 StGB; die Oberlandesgerichte wenden ihn in entsprechender Anwendung auch auf Geldstrafen aller Art, für verfallen erklärte Geldbeträge, Kosten des Strafverfahrens, Geldsanktionen nach dem EU-JZG und Geldbußen nach dem Kartellgesetz an (je `besteht`); für andere Zahlungen sagt die Bestimmung nichts.
    * @key p409a/abs1 -/
def aufschubAnwendbar : Zahlungsgegenstand → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 409a Abs 1: Wenn die unverzügliche Zahlung den Zahlungspflichtigen unbillig hart träfe (Wertung), hat der Vorsitzende auf Antrag durch Beschluss einen angemessenen Aufschub zu gewähren (hinreichend: Antrag, Anwendbarkeit und unbillige Härte ergeben `besteht`; fehlt eine Bedingung, `nichtGeregelt`; ist die Härte offen, `offen`).
    * @key p409a/abs1 -/
def aufschubZuGewaehren (g : Zahlungsgegenstand) (antragGestellt : Bool) (unbilligHart : Wertung) : Ausgang :=
  if antragGestellt && aufschubAnwendbar g = .besteht then vonWertungHinreichend unbilligHart else .nichtGeregelt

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

/-- Die äußerste Dauer des Aufschubs in Monaten einschließlich einer Verlängerung nach Abs 3 Satz 3 (Annahme: zwölf Monate zusätzlich zur nach Abs 2 gewährten Frist).
    * @key p409a/abs3/satz3 -/
def aeusserstesMass (w : Zahlungsweise) (b : Bemessung) (entschaedigungszahlungenInnerhalbDerFrist : Bool) : Nat :=
  hoechstdauerMonate w b + (if verlaengerungMoeglich entschaedigungszahlungenInnerhalbDerFrist = .besteht then 12 else 0)

/-- § 409a Abs 2 (der Aufschub darf nicht länger sein): Ein gewährter Aufschub (Monate) ist unzulässig (`ausgeschlossen`), wenn er das äußerste Maß übersteigt; sonst sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p409a/abs2/satz1 -/
def aufschubdauerZulaessig (w : Zahlungsweise) (b : Bemessung) (entschaedigungszahlungenInnerhalbDerFrist : Bool) (gewaehrtMonate : Nat) : Ausgang :=
  if aeusserstesMass w b entschaedigungszahlungenInnerhalbDerFrist < gewaehrtMonate then .ausgeschlossen else .nichtGeregelt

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

/-- Die in die Aufschubsfrist eingerechnete Zeit in Tagen: die verstrichene Zeit ohne die Tage der Anhaltung auf behördliche Anordnung (§ 409a Abs 3 Satz 1).
    * @key p409a/abs3/satz1 -/
def eingerechneteTage (verstricheneTage tageDerAnhaltung : Nat) : Nat := verstricheneTage - tageDerAnhaltung

/-- § 409a Abs 3 Satz 2: Leistet der Zahlungspflichtige zur Schadloshaltung oder Genugtuung eines durch die strafbare Handlung Geschädigten Zahlungen, so ist dies bei der Entscheidung über einen Antrag auf Aufschub angemessen zu berücksichtigen (Pflicht, `besteht`, wenn Zahlungen geleistet werden).
    * @key p409a/abs3/satz2 -/
def zahlungenAnDenGeschaedigtenBeruecksichtigen (leistetZahlungen : Bool) : Ausgang := hinreichend leistetZahlungen

/-! ## Abs 4: Terminverlust -/

/-- § 409a Abs 4 Satz 1: Die Entrichtung in Teilbeträgen darf nur mit der Maßgabe gestattet werden, dass alle noch aushaftenden Teilbeträge sofort fällig werden, wenn der Zahlungspflichtige mit mindestens zwei Ratenzahlungen in Verzug ist (`besteht` die Fälligkeit bei zwei oder mehr Raten im Verzug; bei weniger sagt der Satz nichts).
    * @key p409a/abs4/satz1 -/
def terminverlust (ratenImVerzug : Nat) : Ausgang := hinreichend (2 ≤ ratenImVerzug)

/-- Rechtsprechung (RS0119768) zu § 409a: Nach Anordnung des Vollzugs der Ersatzfreiheitsstrafe als Folge eingetretenen Terminverlusts kommt die Gewährung eines Zahlungsaufschubs keinesfalls mehr in Betracht (`ausgeschlossen`).
    * Rechtsprechung zu § 409a. -/
def aufschubNachAnordnungDerErsatzfreiheitsstrafe (vollzugAngeordnetWegenTerminverlusts : Bool) : Ausgang :=
  if vollzugAngeordnetWegenTerminverlusts then .ausgeschlossen else .nichtGeregelt

/-- Rechtsprechung (RL0000018) zu § 409a: Wird dem zu einer Geldstrafe Verurteilten sogleich nach Verkündung des Urteils Ratenzahlung oder Stundung gewährt, wird damit die ein- beziehungsweise zweijährige Frist in Gang gesetzt, und die vierzehntägige Frist des § 409 Abs 1 ist obsolet (`ausgeschlossen`).
    * Rechtsprechung zu § 409a. -/
def aufforderungsfristNach409 (aufschubSogleichNachVerkuendungGewaehrt : Bool) : Ausgang :=
  if aufschubSogleichNachVerkuendungGewaehrt then .ausgeschlossen else .nichtGeregelt

/-! ## Sätze -/

/-- Die längste Dauer des Aufschubs übersteigt nie fünf Jahre (60 Monate), und mit Verlängerung nie 72 Monate (für jede Zahlungsweise, jede Bemessung und jede Tagessatzzahl). -/
theorem hoechstdauer_nie_ueber_fuenf_jahre (w : Zahlungsweise) (b : Bemessung) (e : Bool) :
    hoechstdauerMonate w b ≤ 60 ∧ aeusserstesMass w b e ≤ 72 := by
  have h : hoechstdauerMonate w b ≤ 60 := by
    unfold hoechstdauerMonate
    split <;> try omega
    split <;> try omega
    split <;> omega
  refine ⟨h, ?_⟩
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

/-- Brücke zu `StPO.VollstreckungVermoegensanordnung`: Ist sofort nach der Verkündung ein Aufschub gewährt, entfällt die Zahlungsaufforderung des § 409 Abs 1: Sie wird nicht verlangt, auch wenn die Geldstrafe fällig ist und nicht unverzüglich erlegt wurde; die Pflicht zur Aufforderung besteht sonst. -/
theorem bruecke_aufforderung_409 :
    aufforderungsfristNach409 true = .ausgeschlossen ∧
    AustrianLawLean.StPO.VollstreckungVermoegensanordnung.zahlungsaufforderung .besteht true = .besteht := by
  decide

/-- Bei Terminverlust (zwei Raten im Verzug) sind alle Teilbeträge fällig, bei höchstens einer Rate im Verzug nicht (für jede Zahl). -/
theorem terminverlust_ab_zwei_raten (n : Nat) : terminverlust n = .besteht ↔ 2 ≤ n := by
  unfold terminverlust hinreichend
  split <;> simp_all

/-! ## Beispiele -/

/-- Beispiele zum Aufschub: Bei unbillig harter Zahlung auf Antrag `besteht` die Pflicht für die Geldstrafe, den Geldbetrag nach § 20 StGB und kraft Rechtsprechung für Kosten, EU-Geldsanktionen und Kartellbußen; ohne Antrag oder bei anderer Zahlung nichts; offene Härte bleibt offen; das Gericht bei Widerruf. -/
theorem aufschub_beispiele :
    aufschubZuGewaehren .geldstrafe true .ja = .besteht ∧ aufschubZuGewaehren .geldbetragNach20Stgb true .ja = .besteht ∧ aufschubZuGewaehren .kostenDesStrafverfahrens true .ja = .besteht ∧
    aufschubZuGewaehren .geldsanktionNachEuJzg true .ja = .besteht ∧ aufschubZuGewaehren .geldbusseNachKartellgesetz true .ja = .besteht ∧
    aufschubZuGewaehren .geldstrafe false .ja = .nichtGeregelt ∧ aufschubZuGewaehren .geldstrafe true .nein = .nichtGeregelt ∧ aufschubZuGewaehren .geldstrafe true .offen = .offen ∧
    aufschubZuGewaehren .andere true .ja = .nichtGeregelt ∧
    zustaendigesGerichtFuerRatengesuch true = .gerichtDesWiderrufs ∧ zustaendigesGerichtFuerRatengesuch false = .vorsitzenderDesUrteilsgerichts := by
  decide

/-- Beispiele zur Höchstdauer (Monate), beidseitig: Zahlung auf einmal 12; Teilbeträge: bis 180 Tagessätze 12, 181 bis 360 Tagessätze 24, ab 361 Tagessätzen 36, nicht in Tagessätzen 60; mit Entschädigungszahlungen jeweils 12 mehr; ein Aufschub über dem äußersten Maß ist ausgeschlossen. -/
theorem hoechstdauer_beispiele :
    hoechstdauerMonate .aufEinmal (.tagessaetze 500) = 12 ∧ hoechstdauerMonate .aufEinmal .nichtInTagessaetzen = 12 ∧
    hoechstdauerMonate .teilbetraege (.tagessaetze 1) = 12 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 180) = 12 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 181) = 24 ∧
    hoechstdauerMonate .teilbetraege (.tagessaetze 360) = 24 ∧ hoechstdauerMonate .teilbetraege (.tagessaetze 361) = 36 ∧ hoechstdauerMonate .teilbetraege .nichtInTagessaetzen = 60 ∧
    aeusserstesMass .teilbetraege (.tagessaetze 100) true = 24 ∧ aeusserstesMass .teilbetraege (.tagessaetze 100) false = 12 ∧ aeusserstesMass .teilbetraege .nichtInTagessaetzen true = 72 ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) false 12 = .nichtGeregelt ∧ aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) false 13 = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) true 24 = .nichtGeregelt ∧ aufschubdauerZulaessig .teilbetraege (.tagessaetze 100) true 25 = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege (.tagessaetze 361) false 36 = .nichtGeregelt ∧ aufschubdauerZulaessig .teilbetraege (.tagessaetze 361) false 37 = .ausgeschlossen ∧
    aufschubdauerZulaessig .teilbetraege .nichtInTagessaetzen false 60 = .nichtGeregelt ∧ aufschubdauerZulaessig .teilbetraege .nichtInTagessaetzen false 61 = .ausgeschlossen ∧
    verlaengerungMoeglich true = .besteht ∧ verlaengerungMoeglich false = .nichtGeregelt ∧
    zahlungenAnDenGeschaedigtenBeruecksichtigen true = .besteht ∧ zahlungenAnDenGeschaedigtenBeruecksichtigen false = .nichtGeregelt := by
  decide

/-- Beispiele zur Anhaltung: Haft und Unterbringung werden nicht eingerechnet; Präsenzdienst und stationäre Therapie nach Weisung sind keine Anhaltung; von 365 verstrichenen Tagen mit 30 Tagen Haft zählen 335. -/
theorem anhaltung_beispiele :
    anhaltungAufBehoerdlicheAnordnung .haftOderUnterbringung = .besteht ∧ anhaltungAufBehoerdlicheAnordnung .stationaereTherapieNachWeisung = .ausgeschlossen ∧
    anhaltungAufBehoerdlicheAnordnung .praesenzdienst = .ausgeschlossen ∧ eingerechneteTage 365 30 = 335 ∧ eingerechneteTage 10 30 = 0 := by
  decide

/-- Beispiele zum Terminverlust: Bei zwei oder mehr Raten im Verzug sind alle Teilbeträge fällig, bei einer oder keiner nicht; nach Anordnung der Ersatzfreiheitsstrafe wegen Terminverlusts kein Aufschub; bei Aufschub sogleich nach Verkündung ist die Frist des § 409 Abs 1 obsolet. -/
theorem terminverlust_beispiele :
    terminverlust 2 = .besteht ∧ terminverlust 3 = .besteht ∧ terminverlust 1 = .nichtGeregelt ∧ terminverlust 0 = .nichtGeregelt ∧
    aufschubNachAnordnungDerErsatzfreiheitsstrafe true = .ausgeschlossen ∧ aufschubNachAnordnungDerErsatzfreiheitsstrafe false = .nichtGeregelt ∧
    aufforderungsfristNach409 false = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.ZahlungsaufschubGeldstrafe
