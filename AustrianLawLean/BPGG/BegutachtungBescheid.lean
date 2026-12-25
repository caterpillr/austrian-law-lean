import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begutachtung, Mitwirkung, Bescheid und Entscheidungsfrist (§§ 25a bis 28 BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 25a (`NOR40215217`), § 26 (`NOR40253093`), § 27 (`NOR40130117`), § 28 (`NOR12107023`).

Das Modul erfasst die Mitwirkungspflicht (§ 26: wann das Pflegegeld wegen fehlender Mitwirkung abgelehnt, gemindert oder entzogen werden kann und dass dafür kein Nachzahlungsanspruch besteht), die Bescheide (§ 27: Bescheidpflicht, Inhalt der Rechtsmittelbelehrung, Richtigstellung bei Irrtum) und die Entscheidungsfrist von sechs Monaten (§ 28). Die Regeln über die Begutachtung (§ 25a) sind Vorschriften über die Ermittlung und nur zitiert. Die Antragstellung und die Zuständigkeit stehen in `AustrianLawLean.BPGG.Entscheidungstraeger`, der Vorschuss und das Ruhen in `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`.

Zitate:
* **§ 25a BPGG:**
  * § 25a Abs 1 Satz 1: „Auf Wunsch des Pflegebedürftigen oder seines gesetzlichen Vertreters (§ 1034 ABGB) ist bei der Untersuchung die Anwesenheit und Anhörung einer Person seines Vertrauens zu ermöglichen.“
  * § 25a Abs 1 Satz 2: „Hieraus entstehende Kosten werden nicht ersetzt.“
  * § 25a Abs 2: „Bei der Begutachtung von pflegebedürftigen Personen in stationären Einrichtungen sind zur Beurteilung der konkreten Pflegesituation auch Informationen des Pflegepersonals einzuholen und die Pflegedokumentation zu berücksichtigen.“
  * § 25a Abs 3: „Bei pflegebedürftigen Personen, die durch ambulante Dienste betreut werden, sind bei der Begutachtung zur Verfügung gestellte Pflegedokumentationen zu berücksichtigen.“
  * § 25a Abs 4 Satz 1: „Bei pflegebedürftigen Personen, die im Rahmen eines Betreuungsverhältnisses im Sinne des HBeG oder gemäß § 159 GewO 1994 betreut werden, sind bei der Begutachtung Informationen der Betreuungskräfte zur Beurteilung der konkreten Pflegesituation einzuholen und zur Verfügung gestellte Betreuungsdokumentationen und Haushaltsbücher zu berücksichtigen.“
  * § 25a Abs 4 Satz 2: „Die Betreuungskräfte sind dabei zur Auskunft verpflichtet; hieraus entstehende Kosten werden nicht ersetzt.“
  * § 25a Abs 5: „Für die Ausbildung von Personen, die zur Erstellung von Gutachten in Angelegenheiten des Pflegegeldes herangezogen werden dürfen, haben die Pensionsversicherungsträger nach dem ASVG – gemeinsam mit den Trägern der Pensionsversicherung nach dem GSVG und dem BSVG, der Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau und dem Bundesamt für Soziales und Behindertenwesen – im Rahmen eines gemeinnützigen Vereines eine Akademie für ärztliche und pflegerische Begutachtung aufzubauen und zu betreiben.“
* **§ 26 BPGG:**
  * § 26 Abs 1 Satz 1: „Die Leistung des Pflegegeldes kann abgelehnt, gemindert oder entzogen werden, wenn und solange der Anspruchsberechtigte oder Anspruchswerber ohne triftigen Grund“
  * § 26 Abs 1 Z 1: „einer schriftlichen Aufforderung zum Erscheinen zu einer Untersuchung nicht entspricht oder“
  * § 26 Abs 1 Z 2: „eine für die Entscheidungsfindung unerläßliche Untersuchung verweigert oder“
  * § 26 Abs 1 Z 3: „sich weigert, die zur Durchführung des Verfahrens unerläßlichen Angaben zu machen oder“
  * § 26 Abs 1 Z 4: „Ansprüche auf anrechenbare Geldleistungen nach ausländischen Vorschriften gemäß § 7 trotz schriftlicher Aufforderung nicht nachweislich geltend macht.“
  * § 26 Abs 2 Satz 1: „Voraussetzung für eine bescheidmäßige Verfügung nach Abs. 1 ist jedoch, daß der Anspruchsberechtigte oder Anspruchswerber auf die Folgen seines Verhaltens nachweislich aufmerksam gemacht worden ist.“
  * § 26 Abs 2 Satz 2: „Eine Nachzahlung für die Zeit der Ablehnung, Minderung oder Entziehung des Pflegegeldes hat zu unterbleiben.“
* **§ 27 BPGG:**
  * § 27 Abs 1: „Bescheide nach diesem Bundesgesetz sind schriftlich zu erlassen.“
  * § 27 Abs 2: „Bescheide haben auf die Möglichkeit, eine Klage beim zuständigen Gerichtshof erster Instanz als Arbeits- und Sozialgericht bzw. beim Arbeits- und Sozialgericht Wien einzubringen, auf die dabei einzuhaltende Frist, die Form der Einbringung und auf das Erfordernis des hinreichend bestimmten Klagebegehrens gemäß § 82 des Arbeits- und Sozialgerichtsgesetzes (ASGG), BGBl. Nr. 104/1985, hinzuweisen.“
  * § 27 Abs 3: „Im Falle der Neubemessung des Pflegegeldes als Folge von Änderungen dieses Bundesgesetzes oder der Anpassung des Pflegegeldes besteht keine Verpflichtung zur Erlassung eines Bescheides.“
  * § 27 Abs 4: „Im Verfahren gemäß §§ 13 und 18 Abs. 2 haben die Entscheidungsträger gegenüber den Trägern der Sozialhilfe oder den Empfängern des Kostenersatzes keinen Bescheid zu erlassen.“
  * § 27 Abs 5: „Ergibt sich nachträglich, daß eine Geldleistung bescheidmäßig infolge eines wesentlichen Irrtums über den Sachverhalt oder eines offenkundigen Versehens zu Unrecht abgelehnt, entzogen, eingestellt, zu niedrig bemessen oder zum Ruhen gebracht wurde, so ist mit Wirkung vom Tage der Auswirkung des Irrtums oder Versehens der gesetzliche Zustand herzustellen.“
* **§ 28 BPGG:**
  * § 28 Abs 1 Satz 1: „Bescheide über Anträge auf Zuerkennung des Pflegegeldes sind binnen sechs Monaten nach dem Einlangen des Antrages zu erlassen.“
  * § 28 Abs 1 Satz 2: „Zeiten, während derer das Verfahren gemäß § 38 zweiter Satz AVG ausgesetzt ist, sind in diese Frist nicht einzurechnen.“
  * § 28 Abs 2: „Hat der Entscheidungsträger einen Bescheid zu erlassen, kann er dies aber innerhalb der Frist nach Abs. 1 nicht, weil der Sachverhalt noch nicht genügend geklärt ist, so hat er, wenn seine Leistungspflicht dem Grunde nach feststeht, die Leistung zu bevorschussen; § 8 Abs. 2 und 3 sind anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraf: § 25a (1 Treffer), § 26 (2), § 27 (2), § 28 (0). Nicht abgefragt: VwGH und VfGH. Gesichtet und nicht übernommen: RI0100161 (§ 25a: im gerichtlichen Verfahren genügt in der Regel ein Sachverständiger aus der Allgemeinmedizin; betrifft das Gerichtsverfahren, nicht die Begutachtung durch den Entscheidungsträger) und RS0106512 (§ 27: Streitigkeiten über Pflegegeld sind Sozialrechtssachen; Frage der Zuständigkeit der Gerichte). Rechtssätze im Wortlaut:
* § 26, OGH **RS0083949** (`ECLI:AT:OGH0002:1995:RS0083949`, 10ObS286/94; 10ObS188/04a; 10ObS88/07z; 10ObS134/07i; 10ObS136/07h; 10ObS93/10i; 10ObS50/17a; 10ObS21/21t; 10ObS25/23h; 10Obs62/24a; 2024-11-19): »Eine Entziehung ("Versagung") gemäß § 99 Abs 2 ASVG kommt nur in Betracht, wenn der Leistungsberechtigte trotz ausdrücklichen Hinweises auf die Folgen seines (Fehlverhaltens) Verhaltens Anordnungen des zuständigen Versicherungsträgers nicht befolgt.« Einordnung: Der Rechtssatz betrifft die Entziehung nach § 99 Abs 2 ASVG, gilt aber für die gleich gebaute Regel des § 26 Abs 2 Satz 1 sinngemäß: Ohne nachweislichen Hinweis auf die Folgen gibt es keine Verfügung (`aufmerksamGemacht` in `massnahmeMoeglich`). Ob die Übertragung zulässig ist, ist eine Annahme.
* § 26, OGH **RS0134345** (`ECLI:AT:OGH0002:2023:RS0134345`, 10ObS25/23h; 2023-04-25): »Wenn eine Untersuchung nur der Überprüfung der Höhe der Leistungsberechtigung dient, das Weiterbestehen der Leistungsberechtigung in einem bestimmten Ausmaß aber unstrittig ist, ist eine gänzliche Entziehung der Leistung unzulässig.« Einordnung: Das Modell folgt dem Rechtssatz in `massnahmeZulaessig`: Eine gänzliche Entziehung ist unzulässig, wenn die Untersuchung nur die Höhe prüft und das Weiterbestehen in einem Ausmaß unstrittig ist.
* § 27, OGH **RS0109682** (`ECLI:AT:OGH0002:1998:RS0109682`, 10ObS108/98z; 1998-03-31): »Auf behauptete Ruhenszeiten (hier: zufolge stationärer Aufenthalte im Krankenhaus) kann nicht Bedacht genommen werden, wenn es an einem hiefür erforderlichen (Ruhensbescheid)Bescheid mangelt (vergleiche 10 ObS 407/97v).« Einordnung: Das Modell folgt dem Rechtssatz in `ruhenBeruecksichtigt`: Ein Ruhen wird ohne Ruhensbescheid nicht berücksichtigt.

## Spannungen

### Entziehung bei bloßer Prüfung der Höhe
**Art:** Höchstgericht

**Wortlaut:** § 26 Abs 1 Satz 1: „Die Leistung des Pflegegeldes kann abgelehnt, gemindert oder entzogen werden, wenn und solange der Anspruchsberechtigte oder Anspruchswerber ohne triftigen Grund“ (`NOR40253093`)

**Rechtsprechung:** OGH (RS0134345): »Wenn eine Untersuchung nur der Überprüfung der Höhe der Leistungsberechtigung dient, das Weiterbestehen der Leistungsberechtigung in einem bestimmten Ausmaß aber unstrittig ist, ist eine gänzliche Entziehung der Leistung unzulässig.«

**Modell:** Der Wortlaut nennt Ablehnung, Minderung und Entziehung ohne Unterschied; das Modell folgt dem Rechtssatz und schließt die Entziehung in diesem Fall aus (`massnahmeZulaessig`); Ablehnung und Minderung bleiben möglich.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Übertragung der Rechtsprechung zu § 99 Abs 2 ASVG.** **Wortlaut:** § 26 Abs 2 Satz 1: „Voraussetzung für eine bescheidmäßige Verfügung nach Abs. 1 ist jedoch, daß der Anspruchsberechtigte oder Anspruchswerber auf die Folgen seines Verhaltens nachweislich aufmerksam gemacht worden ist.“ (`NOR40253093`)
  **Modell:** Der Wortlaut verlangt den nachweislichen Hinweis ausdrücklich; die Rechtsprechung zu § 99 Abs 2 ASVG (RS0083949) bestätigt dasselbe für die gleich gebaute Regel des ASVG. Das Modell braucht die Übertragung nicht, es folgt dem Wortlaut.

## Befunde

* **Hinweis auf die Folgen ist Voraussetzung (`massnahmeMoeglich_beispiele`):** Ohne nachweislichen Hinweis ist keine Verfügung möglich, auch nicht bei klarer Weigerung; ein triftiger Grund schließt sie ebenfalls aus.
* **Keine Nachzahlung (`nachzahlung_beispiele`):** Für die Zeit der Ablehnung, Minderung oder Entziehung wird nichts nachgezahlt, auch nicht, wenn die Mitwirkung später nachgeholt wird.
* **Bescheidpflicht (`bescheidNoetig_beispiele`):** Keine Pflicht zum Bescheid bei Neubemessung als Folge einer Gesetzesänderung oder der Anpassung und gegenüber Sozialhilfeträgern und Kostenersatzempfängern in den Verfahren nach §§ 13 und 18 Abs 2.
* **Entscheidungsfrist (`entscheidungsfristEnde_beispiele`):** Sechs Monate ab Einlangen, um die Zeit einer Aussetzung nach § 38 zweiter Satz AVG verlängert; fällt das Ende auf einen freien Tag, gilt § 33 Abs 2 AVG. Beispiel: Einlangen am Dienstag, 30. 6. 2026: Ende am 30. 12. 2026 (Mittwoch); Einlangen am 31. 8. 2026: Ende am 28. 2. 2027 ist ein Sonntag, also Montag, 1. 3. 2027.
* **Richtigstellung ab dem Tag der Auswirkung (`berichtigung_beispiele`):** Der gesetzliche Zustand wird mit Wirkung vom Tag der Auswirkung des Irrtums oder Versehens hergestellt.

**Annahmen:**

* **Fristrechnung:** Nach § 24 BPGG gilt vor den Sozialversicherungsträgern das ASVG (§§ 354, 358 bis 361, 362a bis 367) und nur vor den übrigen Entscheidungsträgern das AVG. Alle Entscheidungsträger des § 22 Abs 1 sind Sozialversicherungsträger, das ASVG ist also der Regelfall. Die Entscheidungsfrist des § 28 Abs 1 hat deshalb einen Parameter für das Verfahrensrecht: Im AVG-Zweig rechnet sie nach § 32 Abs 2 und § 33 Abs 2 AVG (Monatsfrist, Verschiebung auf den nächsten Werktag); im ASVG-Zweig ist das Ergebnis `none` (offen), weil die ASVG-Fristregeln nicht gelesen sind. Dass die Verschiebung nach § 33 Abs 2 AVG auch für Entscheidungsfristen der Behörde gilt, ist eine Annahme.
* **Aussetzung:** Die Dauer der Aussetzung nach § 38 zweiter Satz AVG liefert der Aufrufer als Zahl von Kalendertagen; sie wird zum rechnerischen Fristende hinzugezählt, danach wird verschoben.
* **Mitwirkung:** Ob die Untersuchung unerlässlich ist und ob ein triftiger Grund vorliegt, sind Wertungen mit Voreinstellung offen. „Solange“ in § 26 Abs 1 Satz 1 ist als Dauer des Verhaltens gelesen (`dauertAn`): Fällt das Verhalten weg, endet die Möglichkeit der Maßnahme.
* **Rechtsfolge fehlender Belehrung:** § 27 Abs 2 nennt nur den Inhalt der Belehrung, keine Rechtsfolge; das Modell prüft nur die Vollständigkeit.
* **Richtigstellung nach Abs 5:** Die Voraussetzung eines wesentlichen Irrtums über den Sachverhalt ist eine Wertung (offen als Voreinstellung); „offenkundiges Versehen“ gilt als feststehend, wenn der Aufrufer es angibt; für andere Fehler sagt Abs 5 nichts (`offen`).

## Nicht modelliert

* @nicht-modelliert p25a/abs1: Anwesenheit und Anhörung einer Vertrauensperson bei der Untersuchung auf Wunsch, Kosten werden nicht ersetzt; Verfahrensrecht ohne Rechenregel.
* @nicht-modelliert p25a/abs2: Einholung von Informationen des Pflegepersonals und Berücksichtigung der Pflegedokumentation in stationären Einrichtungen; Ermittlungsvorschrift ohne Rechenregel.
* @nicht-modelliert p25a/abs3: Berücksichtigung zur Verfügung gestellter Pflegedokumentationen ambulanter Dienste; Ermittlungsvorschrift ohne Rechenregel.
* @nicht-modelliert p25a/abs4: Einholung von Informationen der Betreuungskräfte, Auskunftspflicht ohne Kostenersatz; Ermittlungsvorschrift ohne Rechenregel.
* @nicht-modelliert p25a/abs5: Aufbau und Betrieb einer Akademie für ärztliche und pflegerische Begutachtung durch die Pensionsversicherungsträger; Organisationsvorschrift.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 41 Mutanten, 40 gültig, 39 getötet, 1 überlebt, 1 ungültig.

* **Überlebende:** Ein Überlebender, gleichwertig: das vertauschte Argument von `Wertung.und` in `massnahmeMoeglich` (kommutativ).
* **Sätze ohne brechenden Mutanten:** Keine.
* **Definitionen ohne gültigen Mutanten:** Keine.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25a bis 28 BPGG, OGH RS0083949, RS0134345, RS0109682 | `massnahmeMoeglich_beispiele`, `massnahmeMoeglich_ohne_hinweis`, `massnahmeZulaessig_beispiele`, `nachzahlung_beispiele`

namespace AustrianLawLean.BPGG.BegutachtungBescheid

open AustrianLawLean.AVG.Fristen (Datum Tag Kalender verschiebe maxVerschiebung plusMonate kalender2026 tagNr)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Mitwirkungspflicht (§ 26) -/

/-- Das Verhalten des Anspruchsberechtigten oder Anspruchswerbers nach § 26 Abs 1 Satz 1.
@key p26/abs1/satz1 -/
inductive Verhalten where
  /-- Z 1: Einer Aufforderung zum Erscheinen zur Untersuchung wurde nicht entsprochen; `schriftlich`: Die Aufforderung war schriftlich. -/
  | nichtErschienen (schriftlich : Bool)
  /-- Z 2: Eine Untersuchung wurde verweigert; `unerlaesslich`: Sie war für die Entscheidungsfindung unerlässlich (Wertung). -/
  | untersuchungVerweigert (unerlaesslich : Wertung)
  /-- Z 3: Die Angaben wurden verweigert; `unerlaesslich`: Sie waren zur Durchführung des Verfahrens unerlässlich (Wertung). -/
  | angabenVerweigert (unerlaesslich : Wertung)
  /-- Z 4: Anrechenbare Geldleistungen nach ausländischen Vorschriften wurden trotz Aufforderung nicht nachweislich geltend gemacht; `schriftlich`: Die Aufforderung war schriftlich. -/
  | auslandsansprucheNichtGeltendGemacht (schriftlich : Bool)
  /-- Kein solches Verhalten. -/
  | keines
  deriving DecidableEq, Repr

/-- Ob der Tatbestand des Abs 1 Z 1 bis 4 vorliegt (ohne den Ausschluss durch einen triftigen Grund).
@key p26/abs1/z1
@key p26/abs1/z2
@key p26/abs1/z3
@key p26/abs1/z4 -/
def tatbestand : Verhalten → Wertung
  | .nichtErschienen s => Wertung.ofBool s
  | .untersuchungVerweigert u => u
  | .angabenVerweigert u => u
  | .auslandsansprucheNichtGeltendGemacht s => Wertung.ofBool s
  | .keines => .nein

/-- Die Lage zu § 26. -/
structure Lage26 where
  /-- Das Verhalten. -/
  verhalten : Verhalten
  /-- Gibt es einen triftigen Grund für das Verhalten? (Wertung.) -/
  triftigerGrund : Wertung := .offen
  /-- Dauert das Verhalten an („wenn und solange“)? -/
  dauertAn : Bool
  /-- War die Person nachweislich auf die Folgen ihres Verhaltens aufmerksam gemacht worden? -/
  aufmerksamGemacht : Bool
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1 Satz 1 und Abs 2 Satz 1:** Eine Maßnahme (Ablehnung, Minderung oder Entziehung) kann bescheidmäßig verfügt werden, wenn der Tatbestand vorliegt, kein triftiger Grund besteht,
das Verhalten andauert und die Person nachweislich auf die Folgen aufmerksam gemacht wurde. Ein feststehendes „nein“ schlägt die offene Wertung.
@key p26/abs1/satz1
@key p26/abs2/satz1 -/
def massnahmeMoeglich (l : Lage26) : Wertung :=
  if l.dauertAn = false || l.aufmerksamGemacht = false then .nein
  else Wertung.und (tatbestand l.verhalten) (Wertung.nicht l.triftigerGrund)

/-- Die Maßnahmen des Abs 1. -/
inductive Massnahme where
  | ablehnen
  | mindern
  | entziehen
  deriving DecidableEq, Repr

/-- **RS0134345:** Die gänzliche Entziehung ist unzulässig, wenn die Untersuchung nur der Prüfung der Höhe dient und das Weiterbestehen des Anspruchs in einem bestimmten Ausmaß unstrittig ist;
Ablehnung und Minderung bleiben möglich. -/
def massnahmeZulaessig (m : Massnahme) (untersuchungNurHoehe bestandUnstrittig : Bool) : Bool :=
  !(m = .entziehen && untersuchungNurHoehe && bestandUnstrittig)

/-- **§ 26 Abs 2 Satz 2:** Für die Zeit der Ablehnung, Minderung oder Entziehung wird nichts nachgezahlt (Cent); außerhalb dieser Zeit bleibt der Betrag.
@key p26/abs2/satz2 -/
def nachzahlung (imMassnahmezeitraum : Bool) (betrag : Nat) : Nat := if imMassnahmezeitraum then 0 else betrag

/-! ## Bescheide (§ 27) -/

/-- Der Anlass eines Bescheids.
@key p27/abs3
@key p27/abs4 -/
inductive Anlass where
  /-- Neubemessung als Folge von Änderungen des Gesetzes oder der Anpassung des Pflegegeldes. -/
  | neubemessungGesetzOderAnpassung
  /-- Verfahren nach §§ 13 und 18 Abs 2 gegenüber Trägern der Sozialhilfe oder Empfängern des Kostenersatzes. -/
  | verfahren13und18Abs2
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 27 Abs 3 und 4:** Eine Pflicht zur Erlassung eines Bescheids besteht nicht bei der Neubemessung als Folge einer Gesetzesänderung oder der Anpassung und in den Verfahren nach §§ 13 und 18 Abs 2
gegenüber den Trägern der Sozialhilfe oder den Empfängern des Kostenersatzes. Für andere Anlässe sagt § 27 nur, dass Bescheide schriftlich zu erlassen sind (Abs 1); ob ein Bescheid zu erlassen ist, ergibt sich aus
anderen Vorschriften (`offen`).
@key p27/abs3
@key p27/abs4 -/
def bescheidNoetig : Anlass → Wertung
  | .neubemessungGesetzOderAnpassung => .nein
  | .verfahren13und18Abs2 => .nein
  | .sonstiger => .offen

/-- Der Inhalt der Rechtsmittelbelehrung nach Abs 2: vier Hinweise. -/
structure Belehrung where
  /-- Hinweis auf die Möglichkeit der Klage beim Arbeits- und Sozialgericht. -/
  klageMoeglichkeit : Bool
  /-- Hinweis auf die einzuhaltende Frist. -/
  frist : Bool
  /-- Hinweis auf die Form der Einbringung. -/
  form : Bool
  /-- Hinweis auf das Erfordernis des hinreichend bestimmten Klagebegehrens nach § 82 ASGG. -/
  bestimmtesBegehren : Bool
  deriving DecidableEq, Repr

/-- **§ 27 Abs 1 und 2:** Der Bescheid ist schriftlich zu erlassen und enthält alle vier Hinweise der Belehrung.
@key p27/abs1
@key p27/abs2 -/
def bescheidFormrichtig (schriftlich : Bool) (b : Belehrung) : Bool :=
  schriftlich && b.klageMoeglichkeit && b.frist && b.form && b.bestimmtesBegehren

/-- **RS0109682:** Ein Ruhen wird nur berücksichtigt, wenn ein Ruhensbescheid vorliegt. -/
def ruhenBeruecksichtigt (ruhtNachGesetz ruhensbescheid : Bool) : Bool := ruhtNachGesetz && ruhensbescheid

/-- Der Fehler nach § 27 Abs 5. -/
inductive Fehler where
  /-- Wesentlicher Irrtum über den Sachverhalt (die Wesentlichkeit ist eine Wertung). -/
  | irrtum (wesentlich : Wertung)
  /-- Offenkundiges Versehen. -/
  | versehen
  /-- Anderer Fehler. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Das Ergebnis der Richtigstellung: ob sie zulässig ist und ab wann der gesetzliche Zustand herzustellen ist. -/
structure Berichtigung where
  zulaessig : Wertung
  wirkungAb : Datum
  deriving DecidableEq, Repr

/-- **§ 27 Abs 5:** Wurde eine Geldleistung bescheidmäßig wegen eines wesentlichen Irrtums über den Sachverhalt oder eines offenkundigen Versehens zu Unrecht abgelehnt, entzogen, eingestellt,
zu niedrig bemessen oder zum Ruhen gebracht, ist der gesetzliche Zustand mit Wirkung vom Tag der Auswirkung herzustellen; für andere Fehler sagt Abs 5 nichts.
@key p27/abs5 -/
def berichtigung (f : Fehler) (auswirkung : Datum) : Berichtigung :=
  match f with
  | .irrtum w => ⟨w, auswirkung⟩
  | .versehen => ⟨.ja, auswirkung⟩
  | .sonstiger => ⟨.offen, auswirkung⟩

/-! ## Entscheidungsfrist (§ 28) -/

/-- **§ 28 Abs 1:** Das Ende der Entscheidungsfrist: sechs Monate nach dem Einlangen, um die Tage der Aussetzung nach § 38 zweiter Satz AVG verlängert, danach Verschiebung nach § 33 Abs 2 AVG
im AVG-Zweig des § 24; im ASVG-Zweig ist das Ergebnis offen (`none`, siehe Annahmen).
@key p28/abs1/satz1
@key p28/abs1/satz2 -/
def entscheidungsfristEnde (v : Verfahren) (k : Kalender) (einlangen : Datum) (ausgesetzteTage : Nat) : Option Tag :=
  nachVerfahren v (verschiebe k maxVerschiebung ((plusMonate einlangen 6).toTag + ausgesetzteTage))

/-- **§ 28 Abs 2:** Kann der Bescheid innerhalb der Frist nicht erlassen werden, weil der Sachverhalt noch nicht genügend geklärt ist, ist ein Vorschuss zu leisten, wenn die Leistungspflicht dem Grunde nach
feststeht (Wertung; § 8 Abs 2 und 3 gelten). Vor Fristablauf oder bei geklärtem Sachverhalt gilt Abs 2 nicht.
@key p28/abs2 -/
def vorschussPflicht (fristAbgelaufen sachverhaltUngeklaert : Bool) (leistungspflichtDemGrundeNach : Wertung) : Wertung :=
  if fristAbgelaufen = false || sachverhaltUngeklaert = false then .nein else leistungspflichtDemGrundeNach

/-- Die Frist ist abgelaufen, wenn der Tag nach dem Ende liegt. -/
def fristAbgelaufen (ende heute : Tag) : Bool := decide (ende < heute)

/-! ## Sätze -/

/-- Beispiele zu § 26: alle Bedingungen erfüllt ja; ohne Hinweis nein; Verhalten beendet nein; triftiger Grund nein; offene Unerlässlichkeit offen; mündliche Aufforderung nein; kein Verhalten nein. -/
theorem massnahmeMoeglich_beispiele :
    massnahmeMoeglich ⟨.untersuchungVerweigert .ja, .nein, true, true⟩ = .ja ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .ja, .nein, true, false⟩ = .nein ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .ja, .nein, false, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .ja, .ja, true, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .ja, .offen, true, true⟩ = .offen ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .offen, .nein, true, true⟩ = .offen ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .nein, .nein, true, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.angabenVerweigert .ja, .nein, true, true⟩ = .ja ∧
    massnahmeMoeglich ⟨.nichtErschienen true, .nein, true, true⟩ = .ja ∧
    massnahmeMoeglich ⟨.nichtErschienen false, .nein, true, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.auslandsansprucheNichtGeltendGemacht true, .nein, true, true⟩ = .ja ∧
    massnahmeMoeglich ⟨.auslandsansprucheNichtGeltendGemacht false, .nein, true, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.keines, .nein, true, true⟩ = .nein ∧
    massnahmeMoeglich ⟨.untersuchungVerweigert .offen, .offen, true, false⟩ = .nein := by
  decide

/-- Ein feststehender Mangel (kein Hinweis) schlägt die offene Wertung, und offene Wertungen werden durch eine feststehende Bedingung nicht entschieden. -/
theorem massnahmeMoeglich_ohne_hinweis (v : Verhalten) (t : Wertung) (d : Bool) :
    massnahmeMoeglich ⟨v, t, d, false⟩ = .nein := by
  simp [massnahmeMoeglich]

/-- Entziehung unzulässig bei Prüfung nur der Höhe und unstrittigem Bestand; sonst und für Ablehnung und Minderung zulässig. -/
theorem massnahmeZulaessig_beispiele :
    massnahmeZulaessig .entziehen true true = false ∧ massnahmeZulaessig .entziehen true false = true ∧
    massnahmeZulaessig .entziehen false true = true ∧ massnahmeZulaessig .entziehen false false = true ∧
    massnahmeZulaessig .mindern true true = true ∧ massnahmeZulaessig .ablehnen true true = true := by
  decide

/-- Keine Nachzahlung für die Maßnahmezeit, auch nicht bei hohem Betrag; sonst bleibt der Betrag. -/
theorem nachzahlung_beispiele :
    nachzahlung true 59260 = 0 ∧ nachzahlung false 59260 = 59260 ∧ nachzahlung true 0 = 0 := by
  decide

/-- Die Bescheidpflicht entfällt in den zwei genannten Fällen, sonst offen. -/
theorem bescheidNoetig_beispiele :
    bescheidNoetig .neubemessungGesetzOderAnpassung = .nein ∧ bescheidNoetig .verfahren13und18Abs2 = .nein ∧ bescheidNoetig .sonstiger = .offen := by
  decide

/-- Die Belehrung muss alle vier Hinweise enthalten und der Bescheid schriftlich sein; jedes Fehlen macht den Bescheid formfehlerhaft. -/
theorem bescheidFormrichtig_beispiele :
    bescheidFormrichtig true ⟨true, true, true, true⟩ = true ∧ bescheidFormrichtig false ⟨true, true, true, true⟩ = false ∧
    bescheidFormrichtig true ⟨false, true, true, true⟩ = false ∧ bescheidFormrichtig true ⟨true, false, true, true⟩ = false ∧
    bescheidFormrichtig true ⟨true, true, false, true⟩ = false ∧ bescheidFormrichtig true ⟨true, true, true, false⟩ = false := by
  decide

/-- Ein Ruhen zählt nur mit Ruhensbescheid. -/
theorem ruhenBeruecksichtigt_beispiele :
    ruhenBeruecksichtigt true true = true ∧ ruhenBeruecksichtigt true false = false ∧ ruhenBeruecksichtigt false true = false := by
  decide

/-- Die Richtigstellung wirkt ab dem Tag der Auswirkung; das Versehen ist feststehend, der Irrtum nach Wertung, andere Fehler offen. -/
theorem berichtigung_beispiele (d : Datum) :
    (berichtigung .versehen d).wirkungAb = d ∧ (berichtigung (.irrtum .offen) d).wirkungAb = d ∧ (berichtigung .sonstiger d).wirkungAb = d ∧
    (berichtigung .versehen d).zulaessig = .ja ∧ (berichtigung (.irrtum .ja) d).zulaessig = .ja ∧ (berichtigung (.irrtum .nein) d).zulaessig = .nein ∧
    (berichtigung (.irrtum .offen) d).zulaessig = .offen ∧ (berichtigung .sonstiger d).zulaessig = .offen := by
  simp [berichtigung]

/-- Die Entscheidungsfrist: Einlangen 30. 6. 2026 endet am 30. 12. 2026; mit 10 Tagen Aussetzung am 9. 1. 2027 (Samstag): verschoben auf Montag, 11. 1. 2027; Einlangen 31. 8. 2026: 28. 2. 2027 ist ein Sonntag,
also Montag, 1. 3. 2027. -/
theorem entscheidungsfristEnde_beispiele :
    entscheidungsfristEnde .avg kalender2026 ⟨2026, 6, 30⟩ 0 = some (tagNr 2026 12 30) ∧
    entscheidungsfristEnde .avg kalender2026 ⟨2026, 6, 30⟩ 10 = some (tagNr 2027 1 11) ∧
    entscheidungsfristEnde .avg kalender2026 ⟨2026, 8, 31⟩ 0 = some (tagNr 2027 3 1) ∧
    entscheidungsfristEnde .asvg kalender2026 ⟨2026, 6, 30⟩ 0 = none := by
  decide +kernel

/-- Vorschuss nur nach Fristablauf bei ungeklärtem Sachverhalt, dann nach der Wertung zur Leistungspflicht. -/
theorem vorschussPflicht_beispiele :
    vorschussPflicht true true .ja = .ja ∧ vorschussPflicht true true .offen = .offen ∧ vorschussPflicht true true .nein = .nein ∧
    vorschussPflicht false true .ja = .nein ∧ vorschussPflicht true false .ja = .nein := by
  decide

/-- Fristablauf: am Endtag noch nicht, am Tag danach ja. -/
theorem fristAbgelaufen_grenze :
    fristAbgelaufen 100 100 = false ∧ fristAbgelaufen 100 101 = true ∧ fristAbgelaufen 100 99 = false := by
  decide

end AustrianLawLean.BPGG.BegutachtungBescheid
