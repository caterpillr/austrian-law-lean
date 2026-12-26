import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.AVG.MuendlicheVerhandlung
import AustrianLawLean.AVG.ZweckGangErmittlungsverfahrens

/-!
# Großverfahren: Edikt, Erörterung, Zustellung durch Edikt (§§ 44a bis 44g AVG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, AVG (Gesetzesnummer `10005768`): § 44a (`NOR40272695`), § 44b (`NOR40272696`), § 44c (`NOR12066802`), § 44d (`NOR40272697`), § 44e (`NOR40272698`), § 44f (`NOR40272699`), § 44g (`NOR40272700`).
Die Fristen rechnen nach `AVG.Fristen` (§§ 32, 33 AVG). Die Präklusion im gewöhnlichen Verfahren steht in `AVG.MuendlicheVerhandlung`, der Schluss des Ermittlungsverfahrens in `AVG.ZweckGangErmittlungsverfahrens`.

Zitate:
* **§ 44a AVG:**
  * § 44a Abs 1: „Sind an einer Verwaltungssache oder an verbundenen Verwaltungssachen voraussichtlich insgesamt mehr als 50 Personen beteiligt, so kann die Behörde den Antrag oder die Anträge durch Edikt kundmachen.“
  * § 44a Abs 2 Satz 1: „Das Edikt hat zu enthalten:“
  * § 44a Abs 2 Z 1: „den Gegenstand des Antrages und eine Beschreibung des Vorhabens;“
  * § 44a Abs 2 Z 2: „eine Frist von mindestens sechs Wochen, innerhalb derer bei der Behörde schriftlich Einwendungen erhoben werden können;“
  * § 44a Abs 2 Z 3: „den Hinweis auf die Rechtsfolgen des § 44b;“
  * § 44a Abs 2 Z 4: „den Hinweis, daß die Kundmachungen und Zustellungen im Verfahren durch Edikt vorgenommen werden können.“
  * § 44a Abs 3 Satz 1: „Das Edikt ist im redaktionellen Teil zweier im Bundesland weitverbreiteter Tageszeitungen und im … Amtsblatt zur Wiener Zeitung … zu verlautbaren.“
  * § 44a Abs 3 Satz 2: „Ist in den Verwaltungsvorschriften für die Kundmachung der mündlichen Verhandlung eine besondere Form vorgesehen, so ist der Inhalt des Edikts darüber hinaus in dieser Form kundzumachen; im übrigen kann die Behörde jede geeignete Form der Kundmachung wählen.“
* **§ 44b AVG:**
  * § 44b Abs 1 Satz 1: „Wurde ein Antrag durch Edikt kundgemacht, so hat dies zur Folge, dass Personen ihre Stellung als Partei verlieren, soweit sie nicht rechtzeitig bei der Behörde schriftlich Einwendungen erheben.“
  * § 44b Abs 1 Satz 2: „§ 42 Abs. 3 ist sinngemäß anzuwenden.“
  * § 44b Abs 2 Satz 1: „Der Antrag, die Antragsunterlagen und die vorliegenden Gutachten der Sachverständigen sind, soweit sie nicht von der Akteneinsicht ausgenommen sind, während der Einwendungsfrist bei der Behörde und bei der Gemeinde zur öffentlichen Einsicht aufzulegen.“
  * § 44b Abs 2 Satz 2: „Die Beteiligten können sich hievon Abschriften selbst anfertigen oder auf ihre Kosten Kopien oder Ausdrucke erstellen lassen.“
  * § 44b Abs 2 Satz 3: „Soweit die Behörde die die Sache betreffenden Akten elektronisch führt, kann den Beteiligten auf Verlangen die Akteneinsicht in jeder technisch möglichen Form gewährt werden.“
  * § 44b Abs 2 Satz 4: „Erforderlichenfalls hat die Behörde der Gemeinde eine ausreichende Anzahl von Kopien oder Ausdrucken zur Verfügung zu stellen.“
  * § 44b Abs 3 Satz 1: „§ 39 Abs. 3 ist mit der Maßgabe anzuwenden, dass der Schluss des Ermittlungsverfahrens auch für einzelne Teilbereiche der Sache erklärt werden kann.“
  * § 44b Abs 3 Satz 2: „§ 39 Abs. 4 erster und zweiter Satz und Abs. 5 ist nicht anzuwenden.“
* **§ 44c AVG:**
  * § 44c Abs 1 Satz 1: „Die Behörde kann unter den in § 44a Abs. 1 genannten Voraussetzungen eine öffentliche Erörterung des Vorhabens durchführen.“
  * § 44c Abs 1 Satz 2: „Ort, Zeit und Gegenstand der Erörterung sind gemäß § 44a Abs. 3 zu verlautbaren.“
  * § 44c Abs 2 Satz 1: „Zur öffentlichen Erörterung können Sachverständige beigezogen werden.“
  * § 44c Abs 2 Satz 2: „Es ist jedermann gestattet, Fragen zu stellen und sich zum Vorhaben zu äußern.“
  * § 44c Abs 3: „Über die öffentliche Erörterung ist eine Niederschrift nicht zu erstellen.“
* **§ 44d AVG:**
  * § 44d Abs 1: „Die Behörde kann eine mündliche Verhandlung gemäß § 44a Abs. 3 durch Edikt anberaumen, wenn der Antrag gemäß § 44a Abs. 1 kundgemacht worden ist oder gleichzeitig kundgemacht wird.“
  * § 44d Abs 2 Satz 1: „Das Edikt hat zu enthalten:“
  * § 44d Abs 2 Z 1: „den Gegenstand der Verhandlung, eine Beschreibung des Vorhabens und einen etwaigen Zeitplan;“
  * § 44d Abs 2 Z 2: „Ort und Zeit der Verhandlung.“
  * § 44d Abs 3 Satz 1: „Die Behörde kann im Edikt eine angemessene, spätestens eine Woche vor dem Tag der mündlichen Verhandlung endende Frist bestimmen, innerhalb derer Parteien zu ihren Einwendungen gemäß § 44b Abs. 1 schriftlich weiteres Vorbringen erstatten können.“
  * § 44d Abs 3 Satz 2: „Nach Ablauf dieser Frist erstattetes Vorbringen ist von der Behörde nicht zu berücksichtigen.“
  * § 44d Abs 3 Satz 3: „Auf diese Rechtsfolge ist im Edikt hinzuweisen.“
* **§ 44e AVG:**
  * § 44e Abs 1: „Die durch Edikt anberaumte mündliche Verhandlung ist öffentlich.“
  * § 44e Abs 2: „§ 25 Abs. 1 bis 4 des Verwaltungsgerichtsverfahrensgesetzes – VwGVG, BGBl. I Nr. 33/2013, ist sinngemäß anzuwenden.“
  * § 44e Abs 3 Satz 1: „Die Verhandlungsschrift ist spätestens zwei Wochen nach dem Schluss der mündlichen Verhandlung bei der Behörde und bei der Gemeinde während der Amtsstunden mindestens vier Wochen zur öffentlichen Einsicht aufzulegen.“
  * § 44e Abs 3 Satz 2: „Wurde eine Aufzeichnung oder ein Stenogramm in Vollschrift übertragen, so können die Beteiligten während der Einsichtsfrist bei der Behörde Einwendungen wegen behaupteter Unvollständigkeit oder Unrichtigkeit der Übertragung erheben.“
  * § 44e Abs 3 Satz 3: „Die Beteiligten können sich von der Verhandlungsschrift Abschriften selbst anfertigen oder auf ihre Kosten Kopien oder Ausdrucke erstellen lassen.“
  * § 44e Abs 3 Satz 4: „Erforderlichenfalls hat die Behörde der Gemeinde eine ausreichende Anzahl von Kopien oder Ausdrucken zur Verfügung zu stellen.“
  * § 44e Abs 3 Satz 5: „Nach Maßgabe der vorhandenen technischen Möglichkeiten hat die Behörde die Verhandlungsschrift im Internet bereitzustellen.“
* **§ 44f AVG:**
  * § 44f Abs 1 Satz 1: „Ist der Antrag gemäß § 44a Abs. 1 kundgemacht worden, so kann die Behörde Schriftstücke durch Edikt zustellen.“
  * § 44f Abs 1 Satz 2: „Hiezu hat sie gemäß § 44a Abs. 3 zu verlautbaren, daß ein Schriftstück bestimmten Inhalts bei der Behörde zur öffentlichen Einsicht aufliegt; auf die Bestimmungen des Abs. 2 ist hinzuweisen.“
  * § 44f Abs 1 Satz 3: „Mit Ablauf von zwei Wochen nach dieser Verlautbarung gilt das Schriftstück als zugestellt.“
  * § 44f Abs 1 Satz 4: „Frühere Zustellungen desselben Schriftstückes werden damit unwirksam.“
  * § 44f Abs 2 Satz 1: „Die Behörde hat das Schriftstück während der Amtsstunden mindestens sechs Wochen zur öffentlichen Einsicht aufzulegen.“
  * § 44f Abs 2 Satz 2: „Sie hat den Beteiligten auf Verlangen Ausfertigungen des Schriftstückes auszufolgen und den Parteien auf Verlangen unverzüglich zuzusenden.“
  * § 44f Abs 2 Satz 3: „Nach Maßgabe der vorhandenen technischen Möglichkeiten hat sie das Schriftstück im Internet bereitzustellen.“
* **§ 44g AVG:**
  * § 44g Satz 1: „Die Kosten der Verlautbarung des Edikts im … Amtsblatt zur Wiener Zeitung … sind von Amts wegen zu tragen.“
  * § 44g Satz 2: „Die Behörde kann nach Prüfung der sachlichen und rechnerischen Richtigkeit den Antragsteller auffordern, jene Kosten, die ihr sonst als Barauslagen erwachsen würden, binnen zwei Wochen direkt zu zahlen.“
  * § 44g Satz 3: „Läuft diese Frist ohne Nachweis der Zahlung ab, kann die Behörde dem Antragsteller die direkte Zahlung mit Bescheid auftragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, RIS Justiz, mit Text, erste 10 Treffer je Paragraph: §§ 44a, 44b, 44c, 44d, 44e, 44f und 44g (je 0 Treffer). Nicht abgefragt: VwGH und VfGH. 0 Treffer heißt nur, dass unter „AVG §44a“ bis „AVG §44g“ im RIS (Justiz) nichts verzeichnet ist; das Großverfahren kommt vor allem in Verfahren vor den Verwaltungsgerichten und dem VwGH vor.

## Spannungen

Keine belegte Spannung (keine Rechtsprechung abgefragt gefunden).

## Befunde

* **Edikt (`edikt_grenze_fuenfzig`, `edikt_inhalt_grenzen`, `edikt_verlautbarung`):** Das Edikt ist ab mehr als 50 voraussichtlich Beteiligten möglich (50 beidseitig geprüft); die Einwendungsfrist beträgt mindestens sechs Wochen; zu verlautbaren ist in zwei Tageszeitungen und im Amtsblatt; Inhalt des Edikts zur Verhandlung (`verhandlung_edikt_inhalt`) und der Verlautbarung eines Schriftstücks (`verlautbarung_schriftstueck`) sind geprüft.
* **Präklusion (`einwendung_edikt_grenze`):** Wer nicht rechtzeitig schriftlich Einwendungen erhebt, verliert die Parteistellung; am Fristende ist es noch rechtzeitig; die nachträgliche Einwendung nach § 42 Abs 3 gilt sinngemäß (`AVG.MuendlicheVerhandlung.nachtragZulaessig`).
* **Wegfall von Regeln (`abs5_nicht_anwendbar`):** Im Großverfahren gelten die Fortsetzung auf Antrag (§ 39 Abs 4 Satz 1 und 2) und die Achtwochenregel (§ 39 Abs 5) nicht; die Modelle `fortsetzungGeboten` und `schlussGilt` aus `AVG.ZweckGangErmittlungsverfahrens` liefern dort `nein` beziehungsweise `offen`.
* **Weiteres Vorbringen (`vorbringen_frist_eine_woche`, `vorbringen_nach_frist`):** Die Frist für weiteres Vorbringen muss spätestens eine Woche vor der Verhandlung enden; später erstattetes Vorbringen ist nicht zu berücksichtigen, aber nur, wenn das Edikt darauf hinweist.
* **Verhandlungsschrift (`auflage_rechtzeitig_grenze`):** Auflage spätestens zwei Wochen nach dem Schluss, mindestens vier Wochen lang.
* **Zustellung durch Edikt (`zustellung_edikt_zwei_wochen`, `fruehere_zustellung_unwirksam`):** Das Schriftstück gilt mit Ablauf von zwei Wochen nach der Verlautbarung als zugestellt; frühere Zustellungen werden unwirksam.
* **Kosten (`kosten_zahlung_frist`):** Die Aufforderung zur direkten Zahlung setzt die Prüfung voraus; der Bescheid ist erst nach Ablauf von zwei Wochen ohne Nachweis möglich.

**Wortlautfragen, die das Modell nicht entscheidet:**
* Ab wann die Einwendungsfrist des Edikts läuft, bestimmt § 44a Abs 2 Z 2 nicht; das Modell lässt den Aufrufer den Beginn (letzte Verlautbarung) nennen.
* Ob „zweier … Tageszeitungen“ genau zwei oder mindestens zwei bedeutet, sagt der Text nicht; das Modell verlangt mindestens zwei.
* Ob § 33 Abs 2 AVG (freie Tage am Fristende) auf die nach Wochen bestimmten Fristen und Zeitpunkte dieser Paragraphen anwendbar ist (§ 44e Abs 3 Satz 1, § 44f Abs 1 Satz 3, § 44g Satz 2 und 3), sagt der Text nicht; das Modell rechnet sie wie jede nach Wochen bestimmte Frist mit der Verschiebung (`fristEndeWochen`), einheitlich mit § 39 Abs 5 und § 42 Abs 3. Bei § 44f Abs 1 Satz 3 („mit Ablauf von zwei Wochen“) kommt hinzu, dass der Text nicht sagt, ob die Zustellung am vierzehnten Tag oder am Tag danach eintritt; das Modell nimmt den Tag, an dem die Frist endet.
* Ob die Zahlungsfrist des § 44g Satz 2 mit der Aufforderung beginnt, ist nicht ausdrücklich; das Modell nimmt es an.
* Ob die Wirksamkeit des Edikts davon abhängt, dass es ordnungsgemäß verlautbart wurde, sagt § 44b Abs 1 nicht; das Modell führt das als Wertung (`ediktRechtmaessig`).

**Annahmen:**
* Zeiten sind ganze Tage (`AVG.Fristen`); der Aufrufer nennt den Kalender der freien Tage und den Tag des Einlangens.
* Ob das Edikt rechtmäßig verlautbart wurde, ist eine Wertung mit der Voreinstellung offen.

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Das Edikt wird heute statt im Amtsblatt auf EVI verlautbart; die beiden Tageszeitungen bleiben. Der Parameter `amtsblatt` meint diese Verlautbarung.

## Nicht modelliert

* @nicht-modelliert p44b/abs2/satz2: Recht der Beteiligten auf Abschriften und Kopien, ohne Tatbestand.
* @nicht-modelliert p44b/abs2/satz3: Form der Akteneinsicht bei elektronischer Aktenführung („in jeder technisch möglichen Form“), im Ermessen.
* @nicht-modelliert p44b/abs2/satz4: Organisationspflicht der Behörde gegenüber der Gemeinde („erforderlichenfalls“) ohne messbaren Maßstab.
* @nicht-modelliert p44c/abs1/satz2: Verweis auf die Verlautbarung nach § 44a Abs 3; die Verlautbarung ist in `ediktVerlautbarungOk` abgebildet, hier nur Gegenstand der Erörterung.
* @nicht-modelliert p44c/abs2/satz1: Befugnis, Sachverständige beizuziehen („können“).
* @nicht-modelliert p44c/abs2/satz2: Recht jedermanns auf Fragen und Äußerung, ohne Voraussetzung und Rechtsfolge, die zu rechnen wären.
* @nicht-modelliert p44c/abs3: Negativaussage (keine Niederschrift).
* @nicht-modelliert p44e/abs1: Öffentlichkeit der durch Edikt anberaumten Verhandlung: ein Merkmal ohne Voraussetzung, das nichts zu berechnen lässt.
* @nicht-modelliert p44e/abs2: Verweis auf § 25 Abs 1 bis 4 VwGVG; das VwGVG-Modul dieses Paketes enthält die Vorschrift nicht, der Verweis ist nur zitiert.
* @nicht-modelliert p44e/abs3/satz3: Recht auf Abschriften und Kopien auf eigene Kosten, ohne Tatbestand.
* @nicht-modelliert p44e/abs3/satz4: Organisationspflicht gegenüber der Gemeinde („erforderlichenfalls“) ohne messbaren Maßstab.
* @nicht-modelliert p44e/abs3/satz5: Pflicht „nach Maßgabe der vorhandenen technischen Möglichkeiten“, also nach einem Maßstab, den der Text nicht festlegt.
* @nicht-modelliert p44f/abs2/satz2: Pflicht zur Ausfolgung und Zusendung auf Verlangen, ohne Frist („unverzüglich“) und ohne Rechenregel.
* @nicht-modelliert p44f/abs2/satz3: Pflicht „nach Maßgabe der vorhandenen technischen Möglichkeiten“, kein Maßstab im Text.
* @nicht-modelliert p44g/t1/satz1: Kostentragungsregel (von Amts wegen) ohne Beträge und Zuordnung zu rechnen.
* Die Zustellung im Einzelnen (siehe `ZustG`), das Rechtsmittel und die Verwaltungsvorschriften über die besondere Kundmachung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44a bis 44g AVG (Großverfahren: Edikt ab mehr als 50 Beteiligten, Einwendungsfrist, Präklusion, Zustellung durch Edikt, Kosten) | `edikt_grenze_fuenfzig`, `edikt_inhalt_grenzen`, `einwendung_edikt_grenze`, `abs5_nicht_anwendbar`, `zustellung_edikt_zwei_wochen`, `kosten_zahlung_frist`

namespace AustrianLawLean.AVG.Grossverfahren

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen kalender2026 tagNr)
open AustrianLawLean.AVG.MuendlicheVerhandlung (nachtragZulaessig)
open AustrianLawLean.AVG.ZweckGangErmittlungsverfahrens (schlussGilt fortsetzungGeboten)

/-- Die Schwelle: mehr als 50 voraussichtlich beteiligte Personen. -/
def schwelleBeteiligte : Nat := 50

/-- § 44a Abs 1 und § 44c Abs 1: Sind voraussichtlich insgesamt mehr als 50 Personen beteiligt, kann die Behörde den Antrag durch
    Edikt kundmachen (und eine öffentliche Erörterung durchführen). Die Zahl der voraussichtlich Beteiligten ist eine Tatsache
    des Aufrufers.
    @key p44a/abs1, p44c/abs1/satz1 -/
def ediktMoeglich (voraussichtlicheZahl : Nat) : Bool := decide (schwelleBeteiligte < voraussichtlicheZahl)

/-- Mindestdauer der Einwendungsfrist im Edikt in Wochen (§ 44a Abs 2 Z 2). -/
def mindestWochenEinwendung : Nat := 6

/-- § 44a Abs 2: Das Edikt enthält den Gegenstand des Antrags und die Beschreibung des Vorhabens (Z 1), eine Frist von mindestens
    sechs Wochen für schriftliche Einwendungen (Z 2), den Hinweis auf die Rechtsfolgen des § 44b (Z 3) und den Hinweis, dass
    Kundmachungen und Zustellungen durch Edikt erfolgen können (Z 4).
    @key p44a/abs2/satz1, p44a/abs2/z1, p44a/abs2/z2, p44a/abs2/z3, p44a/abs2/z4 -/
def ediktInhaltOk (gegenstandUndBeschreibung : Bool) (einwendungsfristWochen : Nat) (hinweis44b hinweisEdiktZustellung : Bool) : Bool :=
  gegenstandUndBeschreibung && decide (mindestWochenEinwendung ≤ einwendungsfristWochen) && hinweis44b && hinweisEdiktZustellung

/-- § 44a Abs 3 Satz 1 und 2: Das Edikt ist im redaktionellen Teil von mindestens zwei im Bundesland weitverbreiteten
    Tageszeitungen und im Amtsblatt zur Wiener Zeitung zu verlautbaren; ist für die Kundmachung der Verhandlung eine besondere
    Form vorgesehen, darüber hinaus auch in dieser.
    @key p44a/abs3/satz1, p44a/abs3/satz2 -/
def ediktVerlautbarungOk (zeitungen : Nat) (amtsblatt besondereFormVorgeschrieben besondereFormEingehalten : Bool) : Bool :=
  decide (2 ≤ zeitungen) && amtsblatt && (!besondereFormVorgeschrieben || besondereFormEingehalten)

/-- § 44b Abs 1 Satz 1 und 2: Wer nicht rechtzeitig schriftlich bei der Behörde Einwendungen erhebt, verliert die Parteistellung;
    § 42 Abs 3 (nachträgliche Einwendung) ist sinngemäß anzuwenden. `einwendungEinlangen` ist der Tag, an dem die Einwendung bei der
    Behörde einlangte (`none`: keine), `fristEnde` das Ende der Einwendungsfrist, `nachtrag` das Ergebnis von
    `AVG.MuendlicheVerhandlung.nachtragZulaessig` (die Frist und die Voraussetzungen nach § 42 Abs 3 gelten sinngemäß unverändert).
    Ist das Edikt nicht rechtmäßig verlautbart (`ediktRechtmaessig`), entfällt der Verlust.
    @key p44b/abs1/satz1, p44b/abs1/satz2 -/
def parteistellungBleibtBeiEdikt (ediktRechtmaessig : Wertung) (einwendungEinlangen : Option Tag) (fristEnde : Tag) (nachtrag : Wertung) :
    Wertung :=
  match einwendungEinlangen with
  | some t => if t ≤ fristEnde then ja else oder nachtrag (nicht ediktRechtmaessig)
  | none => oder nachtrag (nicht ediktRechtmaessig)

/-- § 44b Abs 2 Satz 1: Antrag, Unterlagen und Gutachten sind während der Einwendungsfrist bei der Behörde und bei der Gemeinde
    öffentlich aufzulegen (soweit nicht von der Akteneinsicht ausgenommen).
    @key p44b/abs2/satz1 -/
def auflageOk (beiBehoerde beiGemeinde : Bool) : Bool := beiBehoerde && beiGemeinde

/-- § 44b Abs 3 Satz 1: Der Schluss des Ermittlungsverfahrens kann im Großverfahren auch für Teilbereiche erklärt werden. Im
    gewöhnlichen Verfahren sagt § 39 Abs 3 dazu nichts: offen.
    @key p44b/abs3/satz1 -/
def teilschlussZulaessig (grossverfahren : Bool) : Wertung := if grossverfahren then ja else offen

/-- § 44b Abs 3 Satz 2 (§ 39 Abs 5): Im Großverfahren ist § 39 Abs 5 nicht anzuwenden. Das Ergebnis von
    `AVG.ZweckGangErmittlungsverfahrens.schlussGilt` (Verfahren gilt als geschlossen oder nicht geschlossen) gibt es dann nicht: Das
    Modell liefert `offen` (ob das Verfahren geschlossen ist, bestimmt dann § 39 Abs 3 allein). Außerhalb des Großverfahrens gilt
    `schlussGilt` unverändert.
    @key p44b/abs3/satz2 -/
def schlussGiltImGrossverfahren (grossverfahren : Bool) (k : Kalender) (erstmalsGeschlossen : Tag) (erlassen : Option Tag) (heute : Tag)
    (vorschriftBestimmtAnderes : Bool) : Wertung :=
  if grossverfahren then offen else schlussGilt k erstmalsGeschlossen erlassen heute vorschriftBestimmtAnderes

/-- § 44b Abs 3 Satz 2: Im Großverfahren sind § 39 Abs 4 Satz 1 und 2 (Fortsetzung auf Antrag) nicht anzuwenden: Der Antrag gebietet
    keine Fortsetzung (`nein`; Abs 4 Satz 3, die Fortsetzung von Amts wegen, bleibt unberührt). Außerhalb des Großverfahrens gilt
    `AVG.ZweckGangErmittlungsverfahrens.fortsetzungGeboten` unverändert.
    @key p44b/abs3/satz2 -/
def fortsetzungGebotenImGrossverfahren (grossverfahren antrag : Bool) (glaubhaftGemacht ohneVerschulden anderslautendVoraussichtlich : Wertung) :
    Wertung :=
  if grossverfahren then nein else fortsetzungGeboten antrag glaubhaftGemacht ohneVerschulden anderslautendVoraussichtlich

/-- § 44d Abs 1: Die Behörde kann die Verhandlung durch Edikt anberaumen, wenn der Antrag nach § 44a Abs 1 kundgemacht wurde
    oder gleichzeitig kundgemacht wird.
    @key p44d/abs1 -/
def verhandlungDurchEdiktMoeglich (antragKundgemacht gleichzeitigKundgemacht : Bool) : Bool := antragKundgemacht || gleichzeitigKundgemacht

/-- § 44d Abs 2: Das Edikt hat zu enthalten: den Gegenstand der Verhandlung, eine Beschreibung des Vorhabens und einen etwaigen
    Zeitplan (Z 1) sowie Ort und Zeit der Verhandlung (Z 2). Ein Zeitplan ist nur anzugeben, wenn es einen gibt.
    @key p44d/abs2 -/
def verhandlungsEdiktInhaltOk (gegenstand beschreibung zeitplanVorhanden zeitplanAngegeben ort zeit : Bool) : Bool :=
  gegenstand && beschreibung && (!zeitplanVorhanden || zeitplanAngegeben) && ort && zeit

/-- § 44d Abs 3 Satz 1: Die Frist für weiteres schriftliches Vorbringen muss spätestens eine Woche vor dem Verhandlungstag enden. -/
def vorbringenFristZulaessig (fristEnde verhandlungstag : Tag) : Bool := decide (fristEnde + 7 ≤ verhandlungstag)

/-- § 44d Abs 3 Satz 2 und 3: Nach Ablauf der gesetzten Frist erstattetes Vorbringen ist nicht zu berücksichtigen (`ja`), wenn das
    Edikt darauf hingewiesen hat; fehlt der Hinweis, sagt der Text zur Rechtsfolge nichts: offen. Ohne gesetzte Frist: `nein`.
    @key p44d/abs3/satz1, p44d/abs3/satz2, p44d/abs3/satz3 -/
def vorbringenAusgeschlossen (fristEnde : Option Tag) (vorbringenTag : Tag) (hinweisImEdikt : Bool) : Wertung :=
  match fristEnde with
  | none => nein
  | some e => if vorbringenTag ≤ e then nein else if hinweisImEdikt then ja else offen

/-- § 44e Abs 3 Satz 1: Die Verhandlungsschrift ist spätestens zwei Wochen nach dem Schluss der Verhandlung aufzulegen. -/
def auflageRechtzeitig (k : Kalender) (schluss auflageBeginn : Tag) : Bool :=
  decide (auflageBeginn ≤ fristEndeWochen k schluss 2)

/-- § 44e Abs 3 Satz 1: Die Auflage dauert mindestens vier Wochen. -/
def auflageDauerOk (wochen : Nat) : Bool := decide (4 ≤ wochen)

/-- § 44e Abs 3 Satz 2: Wurde eine Aufzeichnung oder ein Stenogramm in Vollschrift übertragen, können die Beteiligten während der
    Einsichtsfrist Einwendungen wegen Unvollständigkeit oder Unrichtigkeit der Übertragung erheben.
    @key p44e/abs3/satz1, p44e/abs3/satz2 -/
def uebertragungsEinwendungMoeglich (uebertragen : Bool) (auflageBeginn auflageEnde einwendungTag : Tag) : Bool :=
  uebertragen && decide (auflageBeginn ≤ einwendungTag) && decide (einwendungTag ≤ auflageEnde)

/-- § 44f Abs 1 Satz 2: Die Verlautbarung erfolgt gemäß § 44a Abs 3 (wie das Edikt, siehe `ediktVerlautbarungOk`) und enthält die
    Angabe, dass ein Schriftstück bestimmten Inhalts bei der Behörde zur öffentlichen Einsicht aufliegt, sowie den Hinweis auf die
    Bestimmungen des Abs 2.
    @key p44f/abs1/satz2 -/
def schriftstueckVerlautbarungOk (zeitungen : Nat) (amtsblatt besondereFormVorgeschrieben besondereFormEingehalten : Bool)
    (hinweisAufliegen hinweisAufAbs2 : Bool) : Bool :=
  ediktVerlautbarungOk zeitungen amtsblatt besondereFormVorgeschrieben besondereFormEingehalten && hinweisAufliegen && hinweisAufAbs2

/-- § 44f Abs 1 Satz 3: Mit Ablauf von zwei Wochen nach der Verlautbarung gilt das Schriftstück als zugestellt; das Modell rechnet
    die Frist wie jede nach Wochen bestimmte (`fristEndeWochen`, mit der Verschiebung nach § 33 Abs 2, siehe Wortlautfragen).
    Voraussetzung ist, dass der Antrag nach § 44a Abs 1 kundgemacht wurde; sonst gibt es diese Zustellform nicht (`none`).
    @key p44f/abs1/satz1, p44f/abs1/satz3 -/
def zustellungDurchEdikt (k : Kalender) (antragKundgemacht : Bool) (verlautbarung : Tag) : Option Tag :=
  if antragKundgemacht then some (fristEndeWochen k verlautbarung 2) else none

/-- § 44f Abs 1 Satz 4: Frühere Zustellungen desselben Schriftstücks werden mit der Zustellung durch Edikt unwirksam.
    @key p44f/abs1/satz4 -/
def fruehereZustellungWirksam (zustellungDurchEdiktEingetreten : Bool) : Bool := !zustellungDurchEdiktEingetreten

/-- § 44f Abs 2 Satz 1: Das Schriftstück liegt während der Amtsstunden mindestens sechs Wochen zur Einsicht auf.
    @key p44f/abs2/satz1 -/
def schriftstueckAuflageDauerOk (wochen : Nat) : Bool := decide (6 ≤ wochen)

/-- § 44g Satz 2: Die Behörde kann nach Prüfung der sachlichen und rechnerischen Richtigkeit den Antragsteller auffordern, die
    sonst als Barauslagen erwachsenden Kosten binnen zwei Wochen direkt zu zahlen.
    @key p44g/t1/satz2 -/
def kostenAufforderungZulaessig (geprueft : Bool) : Bool := geprueft

/-- § 44g Satz 3: Läuft die Zahlungsfrist ohne Nachweis der Zahlung ab, kann die Behörde die direkte Zahlung mit Bescheid auftragen.
    Die Frist läuft zwei Wochen ab der Aufforderung (siehe Wortlautfragen); am Fristende ist der Bescheid noch nicht möglich.
    @key p44g/t1/satz2, p44g/t1/satz3 -/
def kostenBescheidMoeglich (k : Kalender) (aufforderungGeprueft : Bool) (aufforderung heute : Tag) (nachweisZahlung : Bool) : Bool :=
  aufforderungGeprueft && decide (fristEndeWochen k aufforderung 2 < heute) && !nachweisZahlung

theorem edikt_grenze_fuenfzig :
    ediktMoeglich 50 = false ∧ ediktMoeglich 51 = true ∧ ediktMoeglich 0 = false := by decide

theorem edikt_inhalt_grenzen :
    ediktInhaltOk true 6 true true = true ∧ ediktInhaltOk true 5 true true = false ∧
    ediktInhaltOk false 6 true true = false ∧ ediktInhaltOk true 6 false true = false ∧
    ediktInhaltOk true 6 true false = false := by decide

theorem edikt_verlautbarung :
    ediktVerlautbarungOk 2 true false false = true ∧ ediktVerlautbarungOk 1 true false false = false ∧
    ediktVerlautbarungOk 2 false false false = false ∧ ediktVerlautbarungOk 2 true true false = false ∧
    ediktVerlautbarungOk 2 true true true = true := by decide

/-- Einwendung am Fristende rechtzeitig, am Folgetag nicht; ohne Einwendung verloren, ist das Edikt rechtmäßig; ein
    unrechtmäßiges Edikt führt nicht zum Verlust; offene Rechtmäßigkeit bleibt offen. Nach § 44b Abs 1 Satz 2 erhält eine zulässige
    nachträgliche Einwendung (`AVG.MuendlicheVerhandlung.nachtragZulaessig`) die Parteistellung. -/
theorem einwendung_edikt_grenze :
    parteistellungBleibtBeiEdikt .ja (some 10) 10 .nein = ja ∧ parteistellungBleibtBeiEdikt .ja (some 11) 10 .nein = nein ∧
    parteistellungBleibtBeiEdikt .ja none 10 .nein = nein ∧ parteistellungBleibtBeiEdikt .nein none 10 .nein = ja ∧
    parteistellungBleibtBeiEdikt .offen none 10 .nein = offen ∧ parteistellungBleibtBeiEdikt .offen (some 10) 10 .nein = ja ∧
    parteistellungBleibtBeiEdikt .ja (some 11) 10 .ja = ja ∧ parteistellungBleibtBeiEdikt .ja none 10 .ja = ja ∧
    parteistellungBleibtBeiEdikt .ja (some 11) 10 .offen = offen ∧
    parteistellungBleibtBeiEdikt .ja (some 40) 10 (nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 21) none) = ja ∧
    parteistellungBleibtBeiEdikt .ja (some 40) 10 (nachtragZulaessig kalender2026 .ja .ja .ja (tagNr 2026 12 7) (tagNr 2026 12 22) none) = nein := by
  decide +kernel

theorem auflage_beide :
    auflageOk true true = true ∧ auflageOk true false = false ∧ auflageOk false true = false := by decide

theorem teilschluss_im_grossverfahren :
    teilschlussZulaessig true = ja ∧ teilschlussZulaessig false = offen := by decide

/-- § 44b Abs 3 Satz 2: Im Großverfahren gelten die Achtwochenregel und die Fortsetzung auf Antrag nicht; außerhalb gelten
    `schlussGilt` und `fortsetzungGeboten` unverändert. Beispiel: Ein Bescheid einen Tag nach dem Ende der Achtwochenfrist
    (Schlusserklärung Montag, 7. Dezember 2026, Ende Montag, 1. Februar 2027) lässt das Verfahren sonst als nicht geschlossen
    gelten, im Großverfahren steht nichts fest. -/
theorem abs5_nicht_anwendbar :
    schlussGiltImGrossverfahren false kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 2)) (tagNr 2027 2 2) false = nein ∧
    schlussGiltImGrossverfahren true kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 2)) (tagNr 2027 2 2) false = offen ∧
    schlussGiltImGrossverfahren false kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 1)) (tagNr 2027 2 1) false = ja ∧
    schlussGiltImGrossverfahren true kalender2026 (tagNr 2026 12 7) (some (tagNr 2027 2 1)) (tagNr 2027 2 1) false = offen ∧
    fortsetzungGebotenImGrossverfahren false true .ja .ja .ja = ja ∧ fortsetzungGebotenImGrossverfahren true true .ja .ja .ja = nein := by
  decide +kernel

theorem verhandlung_durch_edikt :
    verhandlungDurchEdiktMoeglich true false = true ∧ verhandlungDurchEdiktMoeglich false true = true ∧
    verhandlungDurchEdiktMoeglich false false = false := by decide

/-- Die Frist für weiteres Vorbringen darf eine Woche vor dem Verhandlungstag enden, nicht später. -/
theorem vorbringen_frist_eine_woche :
    vorbringenFristZulaessig 93 100 = true ∧ vorbringenFristZulaessig 94 100 = false := by decide

theorem vorbringen_nach_frist :
    vorbringenAusgeschlossen (some 93) 93 true = nein ∧ vorbringenAusgeschlossen (some 93) 94 true = ja ∧
    vorbringenAusgeschlossen (some 93) 94 false = offen ∧ vorbringenAusgeschlossen none 94 true = nein := by decide

/-- Die Verhandlungsschrift: Schluss am Montag, 7. Dezember 2026; spätestens zwei Wochen danach (Montag, 21. Dezember 2026)
    aufzulegen, einen Tag später nicht mehr; die Dauer verlangt mindestens vier Wochen. -/
theorem auflage_rechtzeitig_grenze :
    auflageRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21) = true ∧
    auflageRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22) = false ∧
    auflageDauerOk 4 = true ∧ auflageDauerOk 3 = false := by
  decide +kernel

theorem uebertragung_einwendung :
    uebertragungsEinwendungMoeglich true 10 38 10 = true ∧ uebertragungsEinwendungMoeglich true 10 38 38 = true ∧
    uebertragungsEinwendungMoeglich true 10 38 39 = false ∧ uebertragungsEinwendungMoeglich true 10 38 9 = false ∧
    uebertragungsEinwendungMoeglich false 10 38 20 = false := by decide

/-- Zustellung durch Edikt zwei Wochen nach der Verlautbarung; frühere Zustellungen sind dann unwirksam. -/
theorem zustellung_edikt_zwei_wochen :
    zustellungDurchEdikt kalender2026 true (tagNr 2026 12 7) = some (tagNr 2026 12 21) ∧
    zustellungDurchEdikt kalender2026 true (tagNr 2026 12 5) = some (tagNr 2026 12 21) ∧
    zustellungDurchEdikt kalender2026 false (tagNr 2026 12 7) = none := by decide +kernel

theorem verlautbarung_schriftstueck :
    schriftstueckVerlautbarungOk 2 true false false true true = true ∧ schriftstueckVerlautbarungOk 1 true false false true true = false ∧
    schriftstueckVerlautbarungOk 2 true false false false true = false ∧ schriftstueckVerlautbarungOk 2 true false false true false = false ∧
    schriftstueckVerlautbarungOk 2 true true false true true = false := by decide

theorem verhandlung_edikt_inhalt :
    verhandlungsEdiktInhaltOk true true true true true true = true ∧ verhandlungsEdiktInhaltOk true true false false true true = true ∧
    verhandlungsEdiktInhaltOk true true true false true true = false ∧ verhandlungsEdiktInhaltOk false true false false true true = false ∧
    verhandlungsEdiktInhaltOk true false false false true true = false ∧ verhandlungsEdiktInhaltOk true true false false false true = false ∧
    verhandlungsEdiktInhaltOk true true false false true false = false := by decide

theorem fruehere_zustellung_unwirksam :
    fruehereZustellungWirksam true = false ∧ fruehereZustellungWirksam false = true := by decide

theorem schriftstueck_auflage_sechs_wochen :
    schriftstueckAuflageDauerOk 6 = true ∧ schriftstueckAuflageDauerOk 5 = false := by decide

/-- Kosten: Aufforderung am Montag, 7. Dezember 2026; die Frist endet Montag, 21. Dezember 2026; am Fristende ist der Bescheid
    noch nicht möglich, einen Tag danach ja, nicht bei Nachweis der Zahlung, nicht ohne Prüfung. -/
theorem kosten_zahlung_frist :
    kostenAufforderungZulaessig true = true ∧ kostenAufforderungZulaessig false = false ∧
    kostenBescheidMoeglich kalender2026 true (tagNr 2026 12 7) (tagNr 2026 12 21) false = false ∧
    kostenBescheidMoeglich kalender2026 true (tagNr 2026 12 7) (tagNr 2026 12 22) false = true ∧
    kostenBescheidMoeglich kalender2026 true (tagNr 2026 12 7) (tagNr 2026 12 22) true = false ∧
    kostenBescheidMoeglich kalender2026 false (tagNr 2026 12 7) (tagNr 2026 12 22) false = false := by
  decide +kernel

end AustrianLawLean.AVG.Grossverfahren
