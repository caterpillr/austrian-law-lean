import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.HaftHoechstdauer

/-!
# Vorläufige Unterbringung (§§ 431, 432, 433 StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 431 (`NOR40250168`), § 432 (`NOR40250169`), § 433 (`NOR40250170`).

Das Modul rechnet, **wann die vorläufige Unterbringung anzuordnen ist** (§ 431 Abs 1 und 2: dringender Verdacht, hinreichende Gründe für § 21 Abs 1 oder 2 StGB und ein Haftgrund; die Zulässigkeit nach § 173 Abs 1, 3 und 5 über die Brücke zu `Haft.pruefeUhaft` und die Höchstdauer nach § 178 Abs 1 über die Brücke zu `HaftHoechstdauer.hoechstdauerMonate`; die Sperre, wenn der Zweck anders erreichbar ist, auch durch den gleichzeitigen Vollzug einer Strafhaft nach Abs 3 Satz 1), **die Folgen der Strafhaft** (Abs 3: Abweichungen, Unterbrechung), **den Ort** (§ 432: forensisch-therapeutisches Zentrum, Krankenanstalt, Änderung durch die Bundesministerin für Justiz mit der Entscheidungsfrist von vier Wochen, Überstellung aus der Untersuchungshaft, Anhörungen und Verständigungen) und **den Vollzug** (§ 433: Behandlungsplan, Pflichten der Leiter, vorläufige Bewährungshilfe, Anrechnung auf Freiheits- und Geldstrafen).

Zitate:
* **§ 431 StPO:**
  * § 431 Abs 1 Satz 1: „Ist der Betroffene einer strafbaren Handlung dringend verdächtig und liegen hinreichende Gründe für die Annahme, dass die Voraussetzungen des § 21 Abs. 1 oder 2 StGB gegeben seien, sowie einer der in § 173 Abs. 2 und 6 angeführten Haftgründe vor, so ist der Betroffene vorläufig in einem forensisch-therapeutischen Zentrum unterzubringen.“ (Der Verweis auf § 173 Abs 6 geht ins Leere: Abs 6 ist laut RIS durch den VfGH aufgehoben, BGBl. I Nr. 1/2023; es bleiben die Haftgründe des Abs 2.)
  * § 431 Abs 1 Satz 2: „Über die Zulässigkeit der vorläufigen Unterbringung ist in sinngemäßer Anwendung des § 173 Abs. 1, 3 und 5 sowie der §§ 174 bis 178 zu entscheiden.“
  * § 431 Abs 2 Satz 1: „Die vorläufige Unterbringung darf nicht angeordnet, aufrechterhalten oder fortgesetzt werden, wenn ihr Zweck durch den gleichzeitigen Vollzug einer Unterbringung in einem forensisch-therapeutischen Zentrum oder auch dadurch erreicht werden kann, dass der Betroffene ohne eine solche behandelt und betreut wird.“
  * § 431 Abs 2 Satz 2: „Das Gericht kann den Leiter einer Geschäftsstelle der Bewährungshilfe vor der Entscheidung über das Absehen von der vorläufigen Unterbringung mit der Durchführung einer Sozialnetzkonferenz (§ 29e BewHG) und der Vorlage eines Plans für die Anwendung alternativer Maßnahmen und nach Entscheidung über das Absehen von der vorläufigen Unterbringung mit der Überwachung der festgelegten Bedingungen sowie der Berichterstattung an das Gericht beauftragen.“
  * § 431 Abs 2 Satz 3: „§§ 157a bis 157e StVG über die Festlegung von Bedingungen für ein vorläufiges Absehen vom Vollzug einer Unterbringung gelten sinngemäß.“
  * § 431 Abs 3 Satz 1: „Dem Vollzug einer Unterbringung in einem forensisch-therapeutischen Zentrum ist in Verfahren zur Unterbringung nach § 21 Abs. 2 StGB der Vollzug einer Strafhaft gleichzusetzen.“
  * § 431 Abs 3 Satz 2: „Die Staatsanwaltschaft hat in diesem Fall die Abweichungen vom Vollzug anzuordnen, die für die Zwecke der vorläufigen Unterbringung unentbehrlich sind.“
  * § 431 Abs 3 Satz 3: „Wird die vorläufige Unterbringung dennoch angeordnet, so tritt eine Unterbrechung des Vollzugs der Unterbringung oder der Strafhaft ein.“
  * § 431 Abs 4: „§ 172 Abs. 4 und § 181a gelten sinngemäß.“
* **§ 432 StPO:**
  * § 432 Abs 1 Satz 1: „Die vorläufige Unterbringung erfolgt in einem forensisch-therapeutischen Zentrum, wobei vorläufig Untergebrachte nicht in Gemeinschaft mit rechtskräftig Untergebrachten angehalten werden sollen.“
  * § 432 Abs 1 Satz 2: „Sie kann in einer öffentlichen Krankenanstalt für Psychiatrie oder in einer öffentlichen Krankenanstalt mit einer Abteilung für Psychiatrie erfolgen, wenn dies zweckmäßig ist und der Betroffene dort angemessen behandelt und betreut werden kann.“
  * § 432 Abs 1 Satz 3: „Die öffentlichen Krankenanstalten für Psychiatrie und die öffentlichen Krankenanstalten mit einer Abteilung für Psychiatrie sind verpflichtet, den Betroffenen aufzunehmen und für die erforderliche Sicherung seiner Person zu sorgen.“
  * § 432 Abs 1 Satz 4: „§ 71 Abs. 2 StVG gilt sinngemäß mit der Maßgabe, dass für den Fall, dass durch die strafrechtliche Unterbringung in öffentlichen Krankenanstalten zusätzliche Aufwendungen entstehen, der Bund mit dem Rechtsträger der Krankenanstalt eine Vereinbarung über die Vergütung solcher Aufwendungen abschließen kann.“
  * § 432 Abs 2 Satz 1: „Der Betroffene ist in einem dem zuständigen Gericht möglichst nahe liegenden geeigneten forensisch-therapeutischen Zentrum unterzubringen.“
  * § 432 Abs 2 Satz 2: „Näheres bestimmt die Bundesministerin für Justiz durch Verordnung.“
  * § 432 Abs 2 Satz 3: „Die Bundesministerin für Justiz kann im Einzelfall den Vollzug in einem anderen forensisch-therapeutischen Zentrum oder in einer anderen öffentlichen Krankenanstalt für Psychiatrie oder einer anderen öffentlichen Krankenanstalt mit einer Abteilung für Psychiatrie anordnen, wenn dies im Interesse des Betroffenen oder zur Erreichung des Unterbringungszwecks geboten ist.“
  * § 432 Abs 2 Satz 4: „Mit Zustimmung des Betroffenen kann eine solche Anordnung auch zur Vermeidung eines Überbelags getroffen werden.“
  * § 432 Abs 2 Satz 5: „Beantragt der Betroffene eine Änderung des Unterbringungsortes, so hat die Bundesministerin für Justiz darüber binnen vier Wochen zu entscheiden; § 16a StVG gilt sinngemäß.“
  * § 432 Abs 3: „Befindet sich der Betroffene in Untersuchungshaft, so ist er nach Entscheidung über die vorläufige Unterbringung in das forensisch-therapeutische Zentrum zu überstellen, in dem die vorläufige Unterbringung zu vollziehen ist.“
  * § 432 Abs 4: „Vor einer Änderung des Unterbringungsortes nach Abs. 2 sind der Betroffene und dessen gesetzlicher Vertreter, die Staatsanwaltschaft und das Gericht zu hören; nach der Überstellung sind die Staatsanwaltschaft, das Gericht, der Verteidiger und der gesetzliche Vertreter des Betroffenen durch das nunmehr zuständige forensisch-therapeutische Zentrum unverzüglich zu verständigen.“
* **§ 433 StPO:**
  * § 433 Abs 1: „Für den Vollzug der vorläufigen Unterbringung gelten die Bestimmungen über den Vollzug der Unterbringung in einem forensisch-therapeutischen Zentrum nach §§ 164 bis 167a StVG sinngemäß.“
  * § 433 Abs 2: „Für den Verkehr mit der Außenwelt gelten § 188 und § 189 sinngemäß.“
  * § 433 Abs 3 Satz 1: „Der Betroffene ist mit dem Ziel zu behandeln und zu betreuen, seinen Zustand nach Möglichkeit so weit zu bessern, dass die Anordnung einer Unterbringung durch das erkennende Gericht entbehrlich wird oder vom Vollzug vorläufig abgesehen werden kann (§ 434g; § 157a StVG).“
  * § 433 Abs 3 Satz 2: „Der Leiter des forensisch-therapeutischen Zentrums hat den Behandlungsplan und die entsprechende Umsetzungsdokumentation der Staatsanwaltschaft, nach Einbringung des Antrags auf Unterbringung oder der Anklageschrift dem Gericht zu übermitteln und über den bisherigen Behandlungserfolg zu berichten.“
  * § 433 Abs 3 Satz 3: „Die Pflichten des Leiters des forensisch-therapeutischen Zentrums treffen im Fall der vorläufigen Unterbringung in einer öffentlichen Krankenanstalt für Psychiatrie oder in einer öffentlichen Krankenanstalt mit einer Abteilung für Psychiatrie den Leiter der Krankenanstalt bzw. der Abteilung.“
  * § 433 Abs 4: „Kann auf Grund bestimmter Tatsachen angenommen werden, dass im Falle einer Unterbringung von deren Vollzug vorläufig abgesehen werden könnte (§ 157a StVG, § 434g), so hat das Gericht auf Antrag des Betroffenen oder der Staatsanwaltschaft, auf Anregung des Leiters des forensisch-therapeutischen Zentrums oder von Amts wegen bereits während der vorläufigen Unterbringung vorläufige Bewährungshilfe (§ 179) anzuordnen.“
  * § 433 Abs 5: „Im Falle eines Strafurteils (§ 21 Abs. 2 StGB, § 434b Abs. 1 zweiter Satz) ist die vorläufige Unterbringung auf Freiheits- und Geldstrafen anzurechnen (§ 38 StGB).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer je Paragraph). Treffer: § 431: 7 (gelesen: 7); § 432: 2 (gelesen: 2); § 433: 25 (gelesen: 10). **Bei § 433 sind 15 weitere Treffer nicht gelesen.** Nicht abgefragt: VwGH und VfGH. Die Rechtssätze zu § 431 und § 432 sind zur Fassung vor dem Maßnahmenvollzugsanpassungsgesetz 2022 ergangen: Damals regelte § 431 den gesetzlichen Vertreter (heute § 434c), § 432 die Entscheidung des Schwurgerichtshofs (heute § 434e) und § 433 die Rechtsmittel (heute § 434f); sie sind in `EntscheidungDurchUrteil` mitgerechnet, soweit sie dort einen Satz tragen.

Gelesen und nicht übernommen:
* **§ 431 (alte Fassung):** RS0127577, RS0097313, RS0090358, RS0101695, RS0101698, RS0101701, RS0101703 (alle zum gesetzlichen Vertreter und zu den Zustellungen in der früheren Zählung, heute § 434c; dort gerechnet).
* **§ 432 (alte Fassung):** RS0089955 (Entscheidung des Schwurgerichtshofs gemeinsam mit den Geschworenen, heute § 434e Abs 2; dort gerechnet), RS0090145 (Feststellungen nach § 23 StGB und Nichtigkeitsgrund der Z 5: kein Bezug zu einer Rechenregel des heutigen § 432).
* **§ 433 (alte Fassung):** RS0090341, RS0113980, RS0126727, RS0090390, RS0132762, RS0116498, RS0101709, RS0113981, RS0120576, RS0090372 (Anfechtung des Ausspruchs über die Unterbringung, heute § 434f und § 443; dort gerechnet oder begründet nicht übernommen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚so ist der Betroffene vorläufig … unterzubringen‘ (§ 431 Abs 1 Satz 1):** Die Voraussetzungen sind hinreichend (keine Einschränkung durch ‚nur‘); Abs 2 Satz 1 sperrt. Das Modell rechnet die Sperre als Wertung ‚Zweck anderweitig erreichbar‘ und lässt sie vorgehen.
* **‚soll‘ (§ 432 Abs 1 Satz 1):** Die Trennung von rechtskräftig Untergebrachten ist eine Sollvorschrift (Wertung ohne Rechenfolge): nicht gerechnet.
* **‚nach Einbringung des Antrags … dem Gericht‘ (§ 433 Abs 3 Satz 2):** Ob die Staatsanwaltschaft den Plan weiter erhält, sagt der Text nicht; das Modell lässt es offen (nicht geregelt).
* **‚binnen vier Wochen‘ (§ 432 Abs 2 Satz 5):** Das Modell rechnet vier Wochen über `Fristberechnung84.wochenfristEnde` (vier mal sieben Tage; Annahme: die Fristregeln des § 84 gelten auch für die Bundesministerin).
* **‚in sinngemäßer Anwendung des § 173 Abs. 1, 3 und 5 sowie der §§ 174 bis 178‘ (§ 431 Abs 1 Satz 2):** Gerechnet sind die Zulässigkeit nach § 173 Abs 1, 3 und 5 (Brücke zu `Haft.pruefeUhaft`) und die Höchstdauer nach § 178 Abs 1 (Brücke zu `HaftHoechstdauer.hoechstdauerMonate`, gerechnet ab dem Beginn der vorläufigen Unterbringung: Annahme). Nicht gerechnet sind die Haftverhandlung (§ 174), die Haftfristen (§ 175), die Haftprüfung (§§ 176, 177) und § 178 Abs 2 und 3: Ob und wie sie bei der vorläufigen Unterbringung ‚sinngemäß‘ gelten, sagt der Text nicht; der Schlüssel des Satzes steht an den beiden gerechneten Teilen. § 173 Abs 4 (Haft anderer Art) nennt Satz 2 nicht; die Sperre durch den gleichzeitigen Vollzug regelt Abs 2 Satz 1 eigens, daher ist dieses Feld der Haftlage in der Brücke neutralisiert (`ohneAndereHaft`).
* **‚§ 173 Abs. 2 und 6‘ (§ 431 Abs 1 Satz 1):** § 173 Abs 6 ist laut RIS durch den VfGH aufgehoben (BGBl. I Nr. 1/2023); das Modell rechnet die Haftgründe über die Haftlage nach § 173 Abs 2.
* **‚wird angeordnet‘ (§ 431 Abs 3 Satz 3, § 432 Abs 3):** Die Unterbrechung des Vollzugs und die Überstellung knüpfen an die tatsächliche Anordnung der vorläufigen Unterbringung (ein Ereignis), nicht an die Pflicht ‚ist anzuordnen‘ des Abs 1; das Modell führt sie daher als Tatsache (wahr oder falsch).

## Befunde

* **Anordnung (`anordnung_beispiele`, `anordnung_nie_bei_sperre`, `anordnung_nur_bei_zulaessiger_haft`, `hoechstdauer_beispiele`, `ueberschreitung_nur_vor_hauptverhandlung_mit_haftgrund`):** Eine feststehende Sperre schlägt jedes offene Merkmal; die Anordnung folgt nur, wenn § 173 Abs 1, 3 und 5 sie zulässt (ohne Abs 4); die Höchstdauer nach § 178 Abs 1 schließt eine längere Unterbringung bis zum Beginn der Hauptverhandlung aus.
* **Strafhaft (`vollzug_beispiele`, `unterbrechung_beispiele`):** Die Strafhaft gilt nur im Verfahren nach § 21 Abs 2 als gleichzeitiger Vollzug; die Abweichungen sind nur für die unentbehrlichen angeordnet (die übrigen sind nicht geregelt).
* **Änderung des Orts (`aenderung_beispiele`, `entscheidungsfrist_beispiele`):** Interesse des Betroffenen oder Unterbringungszweck; Frist von vier Wochen.
* **Anhörungen (`anhoerung_beispiele`):** Je Person getrennt, der gesetzliche Vertreter nur, wenn es einen gibt.

**Annahmen:** Alle Wertungen sind Eingaben (Voreinstellung nur offen).

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 53 Mutanten, 48 gültig, 46 getötet, 2 überlebt, 5 ungültig. Die 2 Überlebenden vertauschen Operanden von `Wertung.und` in `ortZulaessig` beziehungsweise ordnen `Wertung.oder` in `aenderungDesOrtsMoeglich` um (gleichwertig). Sätze ohne brechenden Mutanten des Werkzeugs: `anordnung_nie_bei_sperre`, `anordnung_nur_bei_zulaessiger_haft`; für `vorlaeufigeUnterbringungAnzuordnen` und `vorlaeufigeBewaehrungshilfe` hat das Werkzeug keinen gültigen Mutanten. Sieben gezielte Mutanten (Sperre ja zu nicht geregelt, andere Haft nicht abgezogen, Höchstdauer nein zu nicht geregelt, Fristen gelten, Hinreichend gegen Auslösend bei `abweichungenAnordnen`, `&&` zu `||` bei `unterbrechungDesVollzugs` und `ueberstellung`) wurden getötet. Siehe den Bericht zum Paket (`reviews/2026-12-21-stpo-paket-16.md`).

## Nicht modelliert

* @nicht-modelliert p431/abs2/satz2: Ermessensermächtigung des Gerichts ohne tatbestandliche Voraussetzung; keine Rechenregel.
* @nicht-modelliert p431/abs2/satz3: Verweis auf §§ 157a bis 157e StVG (Strafvollzugsgesetz), nicht Teil dieses Pakets.
* @nicht-modelliert p431/abs4: Verweis auf § 172 Abs 4 und § 181a; die Bestimmungen sind im Paket nicht berührt.
* @nicht-modelliert p432/abs1/satz4: Verweis auf § 71 Abs 2 StVG und Ermächtigung zu einer Vergütungsvereinbarung des Bundes ohne Voraussetzung.
* @nicht-modelliert p432/abs2/satz1: ‚möglichst nahe liegend‘ ist ein Maß ohne Rechenfolge (Sollvorschrift).
* @nicht-modelliert p432/abs2/satz2: Verordnungsermächtigung, kein Inhalt.
* @nicht-modelliert p433/abs1: Verweis auf §§ 164 bis 167a StVG.
* @nicht-modelliert p433/abs2: Verweis auf §§ 188 und 189 (Verkehr mit der Außenwelt in der Untersuchungshaft), nicht Teil dieses Pakets.
* @nicht-modelliert p433/abs3/satz1: Zielbestimmung der Behandlung (‚nach Möglichkeit‘), keine Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 431, 432, 433 StPO, §§ 173, 178 StPO | `anordnung_beispiele`, `anordnung_nie_bei_sperre`, `anordnung_nur_bei_zulaessiger_haft`, `hoechstdauer_beispiele`, `ueberschreitung_nur_vor_hauptverhandlung_mit_haftgrund`, `vollzug_beispiele`, `unterbrechung_beispiele`, `aenderung_beispiele`, `entscheidungsfrist_beispiele`, `anhoerung_beispiele`

namespace AustrianLawLean.StPO.VorlaeufigeUnterbringung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.Fristberechnung84 (wochenfristEnde)
open AustrianLawLean.StPO.HaftHoechstdauer (hoechstdauerMonate hoechstdauerEingehalten fristenGelten hoechstdauer_setzt_haftgrund_voraus)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.StPO.Haft (Haftlage pruefeUhaft haftgrund)

/-! ## § 431 Abs 3 Satz 1: Strafhaft als gleichzeitiger Vollzug -/

/-- Welcher Vollzug gleichzeitig läuft. -/
inductive Vollzug where
  | unterbringung
  | strafhaft
  | keiner
  deriving DecidableEq, Repr

/-- § 431 Abs 3 Satz 1: Dem Vollzug einer Unterbringung im forensisch-therapeutischen Zentrum ist in Verfahren zur Unterbringung nach § 21 Abs 2 StGB der Vollzug einer Strafhaft gleichzusetzen: Die Unterbringung gilt immer, die Strafhaft nur im Verfahren nach § 21 Abs 2, kein Vollzug nie.
    * @key p431/abs3/satz1 -/
def giltAlsGleichzeitigerVollzug (v : Vollzug) (verfahrenNach21Abs2 : Bool) : Bool :=
  match v with
  | .unterbringung => true
  | .strafhaft => verfahrenNach21Abs2
  | .keiner => false

/-- Beispiele zur Gleichsetzung (beidseitig). -/
theorem vollzug_beispiele :
    giltAlsGleichzeitigerVollzug .unterbringung false = true ∧ giltAlsGleichzeitigerVollzug .strafhaft true = true ∧
    giltAlsGleichzeitigerVollzug .strafhaft false = false ∧ giltAlsGleichzeitigerVollzug .keiner true = false := by
  decide

/-! ## § 431 Abs 1 und 2: Anordnung -/

/-- § 431 Abs 2 Satz 1: Die vorläufige Unterbringung darf nicht angeordnet, aufrechterhalten oder fortgesetzt werden, wenn ihr Zweck durch den gleichzeitigen Vollzug einer Unterbringung (oder nach Abs 3 Satz 1 einer Strafhaft) oder dadurch erreicht werden kann, dass der Betroffene ohne eine solche behandelt und betreut wird: Die Sperre ist die Wertung, dass einer der beiden Wege den Zweck erreicht.
    * @key p431/abs2/satz1 -/
def zweckAnderweitigErreichbar (v : Vollzug) (verfahrenNach21Abs2 : Bool) (zweckDurchVollzug zweckDurchBehandlungOhneUnterbringung : Wertung) : Wertung :=
  Wertung.oder (Wertung.und (Wertung.ofBool (giltAlsGleichzeitigerVollzug v verfahrenNach21Abs2)) zweckDurchVollzug) zweckDurchBehandlungOhneUnterbringung

/-- Die Haftlage für die Brücke zu § 173: Satz 2 nennt § 173 Abs 1, 3 und 5, nicht Abs 4 (Haft anderer Art genügt); den gleichzeitigen Vollzug regelt Abs 2 Satz 1 eigens (Sperre `zweckAnderweitigErreichbar`). Das Feld der Haftlage zu Abs 4 ist daher neutralisiert. -/
def ohneAndereHaft (l : Haftlage) : Haftlage := { l with andereHaftGenuegt := false }

/-- § 431 Abs 1 Satz 1 und Satz 2 (erster Teil), Abs 2 Satz 1: Der Betroffene ist vorläufig unterzubringen, wenn er dringend verdächtig ist, hinreichende Gründe für § 21 Abs 1 oder 2 StGB vorliegen und ein Haftgrund besteht, und die Zulässigkeit nach § 173 Abs 1, 3 und 5 gegeben ist (Brücke zu `Haft.pruefeUhaft` ohne Abs 4, siehe `ohneAndereHaft`: Hindernisse des § 173 schließen aus; die Merkmale Tatverdacht und Haftgrund stecken in der Haftlage). Hinreichend, aber gesperrt, wenn der Zweck anderweitig erreichbar ist: Eine feststehende Sperre schlägt offene Merkmale; eine offene Sperre macht das Ergebnis offen. Die Höchstdauer nach § 178 (Satz 2, zweiter Teil) rechnet `hoechstdauerNichtUeberschritten`; die übrigen sinngemäß geltenden Bestimmungen (§§ 174 bis 177, § 178 Abs 2 und 3) sind nicht gerechnet.
    * @key p431/abs1/satz1
    * @key p431/abs1/satz2
    * @key p431/abs2/satz1 -/
def vorlaeufigeUnterbringungAnzuordnen (l : Haftlage) (hinreichendeGruendeNach21 sperre : Wertung) : Ausgang :=
  match sperre with
  | .ja => .ausgeschlossen
  | .offen => (match pruefeUhaft (ohneAndereHaft l) with | .unzulaessig _ => .ausgeschlossen | _ => .offen)
  | .nein =>
    (match pruefeUhaft (ohneAndereHaft l) with
      | .unzulaessig _ => .ausgeschlossen
      | .zulaessig => vonWertungHinreichend hinreichendeGruendeNach21
      | _ => .offen)

/-- Brücke (Allsatz): Bei feststehender Sperre wird die Unterbringung nie angeordnet. -/
theorem anordnung_nie_bei_sperre (l : Haftlage) (g : Wertung) :
    vorlaeufigeUnterbringungAnzuordnen l g .ja = .ausgeschlossen := rfl

/-- Brücke zu § 173 (Allsatz): Angeordnet wird nur bei zulässiger Untersuchungshaft nach `Haft.pruefeUhaft` (ohne Abs 4), ohne Sperre und mit hinreichenden Gründen. -/
theorem anordnung_nur_bei_zulaessiger_haft (l : Haftlage) (g s : Wertung) (h : vorlaeufigeUnterbringungAnzuordnen l g s = .besteht) :
    pruefeUhaft (ohneAndereHaft l) = .zulaessig ∧ s = .nein ∧ g = .ja := by
  unfold vorlaeufigeUnterbringungAnzuordnen at h
  cases s <;> cases g <;> cases hu : pruefeUhaft (ohneAndereHaft l) <;> simp [hu, vonWertungHinreichend] at h ⊢

/-- Beispiele (beidseitig): zulässige Haft, hinreichende Gründe, keine Sperre: Anordnung; Sperre; ohne Gründe; offene Sperre; unzulässige Haft; ‚Haft anderer Art genügt‘ (§ 173 Abs 4) ändert nichts, weil Satz 2 Abs 4 nicht nennt. -/
theorem anordnung_beispiele :
    let basis : Haftlage :=
      { drohung := .freiheitsstrafeMonate 12 120, antrag := .ja, dringenderTatverdacht := .ja,
        vernommen := .ja, fluchtgefahr := true, verhaeltnismaessig := .ja }
    vorlaeufigeUnterbringungAnzuordnen basis .ja .nein = .besteht ∧
    vorlaeufigeUnterbringungAnzuordnen basis .nein .nein = .nichtGeregelt ∧
    vorlaeufigeUnterbringungAnzuordnen basis .offen .nein = .offen ∧
    vorlaeufigeUnterbringungAnzuordnen basis .ja .offen = .offen ∧
    vorlaeufigeUnterbringungAnzuordnen { basis with dringenderTatverdacht := .nein } .ja .nein = .ausgeschlossen ∧
    vorlaeufigeUnterbringungAnzuordnen { basis with dringenderTatverdacht := .nein } .ja .offen = .ausgeschlossen ∧
    vorlaeufigeUnterbringungAnzuordnen { basis with dringenderTatverdacht := .offen } .ja .nein = .offen ∧
    vorlaeufigeUnterbringungAnzuordnen { basis with andereHaftGenuegt := true } .ja .nein = .besteht ∧
    vorlaeufigeUnterbringungAnzuordnen { basis with gelindereMittelGenuegen := true } .ja .nein = .ausgeschlossen ∧
    zweckAnderweitigErreichbar .strafhaft true .ja .nein = .ja ∧ zweckAnderweitigErreichbar .strafhaft false .ja .nein = .nein ∧
    zweckAnderweitigErreichbar .keiner true .ja .ja = .ja ∧ zweckAnderweitigErreichbar .unterbringung false .offen .nein = .offen := by
  decide

/-- § 431 Abs 1 Satz 2 (§ 178 Abs 1 sinngemäß): Bis zum Beginn der Hauptverhandlung darf die vorläufige Unterbringung die Höchstdauer der Untersuchungshaft nicht übersteigen (Brücke zu `HaftHoechstdauer.hoechstdauerMonate` und `HaftHoechstdauer.hoechstdauerEingehalten`, gerechnet ab dem Beginn der vorläufigen Unterbringung: Annahme): Nach dem Ende der Höchstdauer `ausgeschlossen`; zwischen dem rechnerischen und dem nach § 84 Abs 1 Z 5 verschobenen Ende offen; bis dahin folgt daraus allein nichts (nicht geregelt). Nach Beginn der Hauptverhandlung gelten die Fristen nicht (`HaftHoechstdauer.fristenGelten`: nicht geregelt), ohne Haftgrund gibt es keine Höchstdauer (nicht geregelt). Nicht gerechnet sind die übrigen sinngemäß geltenden Bestimmungen (§§ 174 bis 177, § 178 Abs 2 und 3).
    * @key p431/abs1/satz2 -/
def hoechstdauerNichtUeberschritten (l : Haftlage) (vorsaetzlich hauptverhandlungBegonnen : Bool) (k : Fristkalender)
    (beginn : { d : Datum // d.gueltig = true }) (heute : Tag) : Ausgang :=
  if fristenGelten hauptverhandlungBegonnen = .ausgeschlossen then .nichtGeregelt
  else match hoechstdauerMonate l vorsaetzlich with
    | none => .nichtGeregelt
    | some m =>
      (match hoechstdauerEingehalten k beginn m heute with
        | .ja => .nichtGeregelt
        | .nein => .ausgeschlossen
        | .offen => .offen)

/-- Brücke zu § 178 (Allsatz): Ausgeschlossen wegen der Höchstdauer ist die Unterbringung nur vor Beginn der Hauptverhandlung und bei einem Haftgrund nach `Haft.haftgrund`. -/
theorem ueberschreitung_nur_vor_hauptverhandlung_mit_haftgrund (l : Haftlage) (v h : Bool) (k : Fristkalender)
    (b : { d : Datum // d.gueltig = true }) (t : Tag)
    (hh : hoechstdauerNichtUeberschritten l v h k b t = .ausgeschlossen) : h = false ∧ haftgrund l = true := by
  unfold hoechstdauerNichtUeberschritten at hh
  cases h <;> simp [fristenGelten] at hh ⊢
  cases hm : hoechstdauerMonate l v with
  | none => simp [hm] at hh
  | some m => exact hoechstdauer_setzt_haftgrund_voraus l v m hm

/-- Beispiele zur Höchstdauer (Vergehen mit Fluchtgefahr: sechs Monate; Beginn am 10. Dezember 2026, Ende am 10. Juni 2027): am Ende nichts, einen Tag später ausgeschlossen; nach Beginn der Hauptverhandlung und ohne Haftgrund keine Aussage. -/
theorem hoechstdauer_beispiele :
    let vergehen : Haftlage := { drohung := .freiheitsstrafeMonate 0 36, fluchtgefahr := true }
    hoechstdauerNichtUeberschritten vergehen true false (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 6 10) = .nichtGeregelt ∧
    hoechstdauerNichtUeberschritten vergehen true false (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 6 11) = .ausgeschlossen ∧
    hoechstdauerNichtUeberschritten vergehen true true (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 6 11) = .nichtGeregelt ∧
    hoechstdauerNichtUeberschritten { vergehen with fluchtgefahr := false } true false (argKalender .offen) ⟨⟨2026, 12, 10⟩, by decide⟩ (tagNr 2027 6 11) = .nichtGeregelt ∧
    hoechstdauerNichtUeberschritten vergehen true false (argKalender .offen) ⟨⟨2026, 12, 13⟩, by decide⟩ (tagNr 2027 6 14) = .offen := by
  decide +kernel

/-- § 431 Abs 3 Satz 2: Die Staatsanwaltschaft hat in diesem Fall die Abweichungen vom Vollzug anzuordnen, die für die Zwecke der vorläufigen Unterbringung unentbehrlich sind: Pflicht für die unentbehrlichen (`besteht`); der Text sagt ohne ‚nur‘ nichts über die übrigen Abweichungen (nicht geregelt); ohne Strafhaft nicht geregelt.
    * @key p431/abs3/satz2 -/
def abweichungenAnordnen (strafhaftGleichgesetzt : Bool) (unentbehrlich : Wertung) : Ausgang :=
  if strafhaftGleichgesetzt then vonWertungHinreichend unentbehrlich else .nichtGeregelt

/-- § 431 Abs 3 Satz 3: Wird die vorläufige Unterbringung dennoch angeordnet, tritt eine Unterbrechung des Vollzugs der Unterbringung oder der Strafhaft ein (`besteht`, wenn sie tatsächlich angeordnet wurde und ein Vollzug läuft; sonst nicht geregelt). Der Parameter ist das Ereignis ‚wird angeordnet‘, nicht die Pflicht ‚ist anzuordnen‘ nach Abs 1.
    * @key p431/abs3/satz3 -/
def unterbrechungDesVollzugs (tatsaechlichAngeordnet vollzugLaeuft : Bool) : Ausgang :=
  if tatsaechlichAngeordnet && vollzugLaeuft then .besteht else .nichtGeregelt

/-- Beispiele zu Abweichungen und Unterbrechung. -/
theorem unterbrechung_beispiele :
    abweichungenAnordnen true .ja = .besteht ∧ abweichungenAnordnen true .nein = .nichtGeregelt ∧ abweichungenAnordnen true .offen = .offen ∧
    abweichungenAnordnen false .ja = .nichtGeregelt ∧
    unterbrechungDesVollzugs true true = .besteht ∧ unterbrechungDesVollzugs true false = .nichtGeregelt ∧
    unterbrechungDesVollzugs false true = .nichtGeregelt ∧ unterbrechungDesVollzugs false false = .nichtGeregelt := by
  decide

/-! ## § 432: Ort -/

/-- Der Ort der vorläufigen Unterbringung. -/
inductive Ort where
  | forensischTherapeutischesZentrum
  | krankenanstaltPsychiatrie
  deriving DecidableEq, Repr

/-- § 432 Abs 1 Satz 1 und 2: Die vorläufige Unterbringung erfolgt in einem forensisch-therapeutischen Zentrum (Regel: `besteht`); in einer öffentlichen Krankenanstalt für Psychiatrie kann sie erfolgen, wenn es zweckmäßig ist und der Betroffene dort angemessen behandelt und betreut werden kann (hinreichend bei beidem ja; nein: nicht geregelt; offen: offen).
    * @key p432/abs1/satz1
    * @key p432/abs1/satz2 -/
def ortZulaessig (o : Ort) (zweckmaessig angemessenBehandelbar : Wertung) : Ausgang :=
  match o with
  | .forensischTherapeutischesZentrum => .besteht
  | .krankenanstaltPsychiatrie => vonWertungHinreichend (Wertung.und zweckmaessig angemessenBehandelbar)

/-- § 432 Abs 1 Satz 3: Die öffentlichen Krankenanstalten sind verpflichtet, den Betroffenen aufzunehmen und für die erforderliche Sicherung zu sorgen (Pflicht, `besteht`, wenn die Unterbringung dort erfolgt; sonst nicht geregelt).
    * @key p432/abs1/satz3 -/
def krankenanstaltAufnahmepflicht (o : Ort) (unterbringungDortAngeordnet : Bool) : Ausgang :=
  if o = .krankenanstaltPsychiatrie && unterbringungDortAngeordnet then .besteht else .nichtGeregelt

/-- § 432 Abs 2 Satz 3 und 4: Die Bundesministerin für Justiz kann im Einzelfall den Vollzug an einem anderen Ort anordnen, wenn es im Interesse des Betroffenen oder zur Erreichung des Unterbringungszwecks geboten ist (hinreichend); mit Zustimmung des Betroffenen auch zur Vermeidung eines Überbelags.
    * @key p432/abs2/satz3
    * @key p432/abs2/satz4 -/
def aenderungDesOrtsMoeglich (imInteresseOderZweckGeboten ueberbelagVermeiden zustimmungBetroffener : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder imInteresseOderZweckGeboten (Wertung.und ueberbelagVermeiden zustimmungBetroffener))

/-- § 432 Abs 2 Satz 5: Beantragt der Betroffene eine Änderung des Unterbringungsortes, hat die Bundesministerin binnen vier Wochen zu entscheiden: Das Ende der Frist, vier Wochen über `Fristberechnung84.wochenfristEnde`.
    * @key p432/abs2/satz5 -/
def entscheidungsfristEnde (k : Fristkalender) (antrag : Tag) : Tag := wochenfristEnde k antrag 4

/-- Beispiele zum Ort, zur Änderung und zur Frist (Antrag am 1. Dezember 2026: Ende am 29. Dezember 2026). -/
theorem aenderung_beispiele :
    ortZulaessig .forensischTherapeutischesZentrum .nein .nein = .besteht ∧
    ortZulaessig .krankenanstaltPsychiatrie .ja .ja = .besteht ∧ ortZulaessig .krankenanstaltPsychiatrie .ja .nein = .nichtGeregelt ∧
    ortZulaessig .krankenanstaltPsychiatrie .ja .offen = .offen ∧
    krankenanstaltAufnahmepflicht .krankenanstaltPsychiatrie true = .besteht ∧ krankenanstaltAufnahmepflicht .forensischTherapeutischesZentrum true = .nichtGeregelt ∧
    krankenanstaltAufnahmepflicht .krankenanstaltPsychiatrie false = .nichtGeregelt ∧
    aenderungDesOrtsMoeglich .ja .nein .nein = .besteht ∧ aenderungDesOrtsMoeglich .nein .ja .ja = .besteht ∧
    aenderungDesOrtsMoeglich .nein .ja .nein = .nichtGeregelt ∧ aenderungDesOrtsMoeglich .nein .ja .offen = .offen := by
  decide

/-- Beispiel zur Frist: Beginn am Dienstag, dem 1. Dezember 2026; 28 Tage später Dienstag, der 29. Dezember 2026. -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfristEnde (argKalender .offen) (tagNr 2026 12 1) = tagNr 2026 12 29 := by
  decide +kernel

/-- Die Frist beträgt nie weniger als 28 Tage (Allsatz). -/
theorem entscheidungsfrist_nie_kuerzer (k : Fristkalender) (t : Tag) : t + 28 ≤ entscheidungsfristEnde k t :=
  AustrianLawLean.StPO.Fristberechnung84.fristende_nie_frueher k t 28

/-- § 432 Abs 3: Befindet sich der Betroffene in Untersuchungshaft, ist er nach der Entscheidung über die vorläufige Unterbringung in das Zentrum zu überstellen, in dem sie zu vollziehen ist (Pflicht, `besteht`, wenn die vorläufige Unterbringung tatsächlich angeordnet wurde; sonst nicht geregelt). Der Parameter ist das Ereignis der Anordnung, nicht die Pflicht nach § 431 Abs 1.
    * @key p432/abs3 -/
def ueberstellung (inUntersuchungshaft tatsaechlichAngeordnet : Bool) : Ausgang :=
  if inUntersuchungshaft && tatsaechlichAngeordnet then .besteht else .nichtGeregelt

/-- Die Personen und Stellen des Abs 4. -/
inductive Beteiligter where
  | betroffener
  | gesetzlicherVertreter
  | staatsanwaltschaft
  | gericht
  | verteidiger
  deriving DecidableEq, Repr

/-- § 432 Abs 4 (erster Teil): Vor einer Änderung des Unterbringungsortes sind der Betroffene und dessen gesetzlicher Vertreter, die Staatsanwaltschaft und das Gericht zu hören; der gesetzliche Vertreter nur, wenn es einen gibt, der Verteidiger ist nicht genannt (nicht geregelt).
    * @key p432/abs4 -/
def vorAenderungAnzuhoeren (p : Beteiligter) (hatGesetzlichenVertreter : Bool) : Ausgang :=
  match p with
  | .betroffener | .staatsanwaltschaft | .gericht => .besteht
  | .gesetzlicherVertreter => if hatGesetzlichenVertreter then .besteht else .nichtGeregelt
  | .verteidiger => .nichtGeregelt

/-- § 432 Abs 4 (zweiter Teil): Nach der Überstellung sind die Staatsanwaltschaft, das Gericht, der Verteidiger und der gesetzliche Vertreter durch das nunmehr zuständige Zentrum unverzüglich zu verständigen; der Betroffene selbst ist nicht genannt (nicht geregelt).
    * @key p432/abs4 -/
def nachUeberstellungZuVerstaendigen (p : Beteiligter) (hatGesetzlichenVertreter : Bool) : Ausgang :=
  match p with
  | .staatsanwaltschaft | .gericht | .verteidiger => .besteht
  | .gesetzlicherVertreter => if hatGesetzlichenVertreter then .besteht else .nichtGeregelt
  | .betroffener => .nichtGeregelt

/-- Beispiele zu Überstellung und Anhörungen (beidseitig, je Person). -/
theorem anhoerung_beispiele :
    ueberstellung true true = .besteht ∧ ueberstellung false true = .nichtGeregelt ∧ ueberstellung true false = .nichtGeregelt ∧
    vorAenderungAnzuhoeren .betroffener false = .besteht ∧ vorAenderungAnzuhoeren .gesetzlicherVertreter true = .besteht ∧
    vorAenderungAnzuhoeren .gesetzlicherVertreter false = .nichtGeregelt ∧ vorAenderungAnzuhoeren .verteidiger true = .nichtGeregelt ∧
    nachUeberstellungZuVerstaendigen .verteidiger false = .besteht ∧ nachUeberstellungZuVerstaendigen .betroffener true = .nichtGeregelt ∧
    nachUeberstellungZuVerstaendigen .gesetzlicherVertreter false = .nichtGeregelt := by
  decide

/-! ## § 433: Vollzug -/

/-- Wer den Behandlungsplan erhält. -/
inductive Empfaenger where
  | staatsanwaltschaft
  | gericht
  deriving DecidableEq, Repr

/-- § 433 Abs 3 Satz 2: Der Leiter des Zentrums hat den Behandlungsplan und die Umsetzungsdokumentation der Staatsanwaltschaft, nach Einbringung des Antrags auf Unterbringung oder der Anklageschrift dem Gericht zu übermitteln: Vor der Einbringung der Staatsanwaltschaft, nach ihr dem Gericht; ob die Staatsanwaltschaft weiter erhält, sagt der Text nicht (nicht geregelt).
    * @key p433/abs3/satz2 -/
def behandlungsplanAn (e : Empfaenger) (antragOderAnklageEingebracht : Bool) : Ausgang :=
  match e with
  | .staatsanwaltschaft => if antragOderAnklageEingebracht then .nichtGeregelt else .besteht
  | .gericht => if antragOderAnklageEingebracht then .besteht else .nichtGeregelt

/-- Der Träger der Pflichten nach Abs 3 Satz 2. -/
inductive Pflichtentraeger where
  | leiterDesZentrums
  | leiterDerKrankenanstaltOderAbteilung
  deriving DecidableEq, Repr

/-- § 433 Abs 3 Satz 3: Bei vorläufiger Unterbringung in einer öffentlichen Krankenanstalt für Psychiatrie oder einer Krankenanstalt mit einer Abteilung für Psychiatrie treffen die Pflichten den Leiter der Krankenanstalt beziehungsweise der Abteilung; sonst den Leiter des Zentrums.
    * @key p433/abs3/satz3 -/
def pflichtentraegerNachOrt (o : Ort) : Pflichtentraeger :=
  match o with
  | .forensischTherapeutischesZentrum => .leiterDesZentrums
  | .krankenanstaltPsychiatrie => .leiterDerKrankenanstaltOderAbteilung

/-- § 433 Abs 4: Kann aufgrund bestimmter Tatsachen angenommen werden, dass im Fall einer Unterbringung vom Vollzug vorläufig abgesehen werden könnte, hat das Gericht (auf Antrag des Betroffenen oder der Staatsanwaltschaft, auf Anregung des Leiters oder von Amts wegen) vorläufige Bewährungshilfe anzuordnen: hinreichend (ja: `besteht`; nein: nicht geregelt; offen: offen). Die Art der Einleitung ist ohne Rechenfolge: Das Gericht handelt auch von Amts wegen.
    * @key p433/abs4 -/
def vorlaeufigeBewaehrungshilfe (bestimmteTatsachenFuerAbsehen : Wertung) : Ausgang :=
  vonWertungHinreichend bestimmteTatsachenFuerAbsehen

/-- Die Strafarten, auf die angerechnet wird. -/
inductive Strafart where
  | freiheitsstrafe
  | geldstrafe
  | andere
  deriving DecidableEq, Repr

/-- § 433 Abs 5: Im Fall eines Strafurteils (§ 21 Abs 2 StGB, § 434b Abs 1 zweiter Satz) ist die vorläufige Unterbringung auf Freiheits- und Geldstrafen anzurechnen (§ 38 StGB): Pflicht für diese beiden Strafarten, bei anderen und ohne Strafurteil nicht geregelt.
    * @key p433/abs5 -/
def anrechnungAufStrafe (strafurteil : Bool) (s : Strafart) : Ausgang :=
  if strafurteil && (s = .freiheitsstrafe || s = .geldstrafe) then .besteht else .nichtGeregelt

/-- Beispiele zum Vollzug (beidseitig). -/
theorem vollzug_433_beispiele :
    behandlungsplanAn .staatsanwaltschaft false = .besteht ∧ behandlungsplanAn .staatsanwaltschaft true = .nichtGeregelt ∧
    behandlungsplanAn .gericht true = .besteht ∧ behandlungsplanAn .gericht false = .nichtGeregelt ∧
    pflichtentraegerNachOrt .krankenanstaltPsychiatrie = .leiterDerKrankenanstaltOderAbteilung ∧
    pflichtentraegerNachOrt .forensischTherapeutischesZentrum = .leiterDesZentrums ∧
    vorlaeufigeBewaehrungshilfe .ja = .besteht ∧ vorlaeufigeBewaehrungshilfe .nein = .nichtGeregelt ∧ vorlaeufigeBewaehrungshilfe .offen = .offen ∧
    anrechnungAufStrafe true .freiheitsstrafe = .besteht ∧ anrechnungAufStrafe true .geldstrafe = .besteht ∧
    anrechnungAufStrafe true .andere = .nichtGeregelt ∧ anrechnungAufStrafe false .freiheitsstrafe = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VorlaeufigeUnterbringung
