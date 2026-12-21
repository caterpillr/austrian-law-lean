import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.VerhandlungsleitungOrdnung
import AustrianLawLean.StPO.UrteilVerkuendungAusfertigung
import AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil

/-!
# Gerichtstag zur öffentlichen Verhandlung beim Obersten Gerichtshof (§§ 286, 287, 291 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 286 (`NOR40267193`), § 287 (`NOR40189473`), § 291 (`NOR40093286`).

Das Modul rechnet, **wer vom Gerichtstag zu verständigen und zu laden ist und wie viel Zeit zur Vorbereitung bleiben muss** (§ 286 Abs 1), **die Vorführung des verhafteten Angeklagten und die Beigabe eines Verteidigers** (§ 286 Abs 2 und 4), **die Öffentlichkeit und den Ablauf der Verhandlung** (§ 287: Berichterstatter, Beschwerdeführer, Gegner, letzte Äußerung, Vorlesung der Schriften des nicht erschienenen Teils) und **die Verkündung des Urteils samt Zustellung an den abwesenden Angeklagten** (§ 291). Brücken: Die Öffentlichkeit der Verhandlung nach §§ 228 bis 230a rechnet über `OeffentlichkeitHauptverhandlung.ausschlussZulaessig` (`oeffentlichkeitGerichtstag`); die sinngemäßen Verweise auf §§ 233 bis 237 (§ 287 Abs 1 Satz 2) und auf §§ 260 und 268 bis 271 (§ 291 Satz 2) übernehmen das Ergebnis der verwiesenen Vorschrift (`sinngemaesserVerweis233Bis237`, `verweis260Und268Bis271`, Beispiele über `VerhandlungsleitungOrdnung.entfernungDesAngeklagten` und `ProtokollHauptverhandlungUrteil.nichtigkeitWegenFehlendemProtokoll`); die Verhinderung am Gerichtstag stützt sich auf § 226 Abs 1 Z 1 (Beispiel über `VorbereitungHauptverhandlung.vertagungMoeglich`).

Zitate:
* **§ 286 StPO:**
  * § 286 Abs 1 Satz 1: „Vom Termin des Gerichtstags zur öffentlichen Verhandlung über die Nichtigkeitsbeschwerde sind die Beteiligten des Verfahrens zu verständigen.“
  * § 286 Abs 1 Satz 2: „Der Angeklagte, sein Verteidiger sowie der allenfalls einschreitende Privatbeteiligte oder Privatankläger sind so rechtzeitig zu laden, dass ihnen eine Vorbereitungszeit von acht Tagen verbleibt.“
  * § 286 Abs 1 Satz 3: „In der Ladung sind sie darauf aufmerksam zu machen, dass im Fall ihres Ausbleibens ihre Ausführungen und Beschwerden vorgetragen und der Entscheidung zu Grunde gelegt werden würden.“
  * § 286 Abs 2 Satz 1: „Ist der Angeklagte verhaftet, so ist dessen Vorführung zum Gerichtstag zu veranlassen, es sei denn, dieser hat durch seinen Verteidiger ausdrücklich darauf verzichtet.“
  * § 286 Abs 2 Satz 2: „In den in § 174 Abs. 1 zweiter Satz geregelten Fällen kann gemäß § 153 Abs. 4 vorgegangen werden.“
  * § 286 Abs 4 Satz 1: „Hat er noch keinen Verteidiger, so ist ihm von Amts wegen ein Rechtsanwalt als Verteidiger beizugeben (§ 61 Abs. 3).“
  * § 286 Abs 4 Satz 2: „Liegen die Voraussetzungen des § 61 Abs. 2 vor, so ist dem Angeklagten nach dieser Gesetzesstelle ein Rechtsanwalt als Verteidiger beizugeben.“
* **§ 287 StPO:**
  * § 287 Abs 1 Satz 1: „Die Verhandlung der Sache vor dem Obersten Gerichtshof am angesetzten Gerichtstag ist öffentlich nach den Vorschriften der §§ 228 bis 230a.“
  * § 287 Abs 1 Satz 2: „Die §§ 233 bis 237 gelten sinngemäß.“
  * § 287 Abs 2: „Zuerst trägt der Berichterstatter eine Darstellung des bisherigen Ganges des Strafverfahrens vor und bezeichnet die vom Beschwerdeführer aufgestellten Nichtigkeitsgründe und die sich daraus ergebenden Streitpunkte, ohne eine Ansicht über die zu fällende Entscheidung zu äußern.“
  * § 287 Abs 3 Satz 1: „Hierauf erhält der Beschwerdeführer das Wort zur Begründung seiner Beschwerde und sodann sein Gegner zur Erwiderung.“
  * § 287 Abs 3 Satz 2: „Dem Angeklagten oder seinem Verteidiger gebührt jedenfalls das Recht der letzten Äußerung.“
  * § 287 Abs 3 Satz 3: „Ist ein Teil nicht erschienen, so wird dessen Beschwerdeschrift oder Gegenausführung vorgelesen.“
  * § 287 Abs 3 Satz 4: „Hierauf zieht sich der Gerichtshof in sein Beratungszimmer zurück.“

* **§ 291 StPO:**
  * § 291 Satz 1: „Das Urteil des Obersten Gerichshofes ist, nachdem sich dieser in den Gerichtssaal zurückbegeben hat, samt den Entscheidungsgründen mündlich zu verkünden; hat der Angeklagte der Verhandlung beim Obersten Gerichtshofe nicht beigewohnt, so ist ihm ohne Verzug eine amtlich beglaubigte Abschrift des Urteiles durch das Landesgericht zuzustellen.“
  * § 291 Satz 2: „Für die Ausfertigung des Urteiles und die Führung des Protokolls bei den Verhandlungen des Obersten Gerichtshofes sind die in den §§ 260, 268 bis 271 enthaltenen Vorschriften zu beobachten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 286: 45 Treffer, § 287: 11, § 291: 2; je 10 bzw. alle gelesen, **die übrigen Treffer zu § 286 und § 287 nicht abgefragt**). Nicht abgefragt: VwGH und VfGH.
* **OGH RS0115803** (`ECLI:AT:OGH0002:2001:RS0115803`): »Die Abwesenheit des Verteidigers hindert die Durchführung des Gerichtstages nicht, weil auch durch das StRÄG 1993 an § 41 Abs 1 Z 4 StPO inhaltlich keine Änderung eingetreten ist (vgl RV 924 BlgNR 18. GP 18). Die Bestimmungen über die notwendige Verteidigung vor dem Obersten Gerichtshof sind dahin zu verstehen, dass der Angeklagte im Zeitpunkt des Gerichtstages zwar einen Verteidiger haben, nicht aber auch dass dieser tatsächlich erscheinen muss.« Der Rechtssatz stützt sich auf § 41 Abs 1 Z 4 StPO in der Fassung vor dem Strafprozessreformgesetz (heute die Bestimmungen über die notwendige Verteidigung, § 61); er ist ein Rechtssatz zu früherer Fassung der Bestimmung, und ebenso RS0100134 (§ 286 Abs 1 zweiter Satz aF) und RS0112230. Gerechnet in `gerichtstagDurchfuehrbar` (der Angeklagte muss im Zeitpunkt des Gerichtstags einen Verteidiger haben: notwendige Bedingung; die Abwesenheit des Verteidigers ist kein Hindernis, das sagt der Rechtssatz, ein Ausschluss folgt daraus nicht).
* **OGH RS0074885** (`ECLI:AT:OGH0002:1970:RS0074885`): »1./ Die Vorladung zum Gerichtstag ist dem Angeklagten nicht zur eigenen Hand zuzustellen. 2./ Es ist Sache des Angeklagten, Vorsorge zu treffen, daß er von der zu erwartenden Anberaumung des Gerichtstages rechtzeitig verständigt werden kann; entzieht er sich der Zustellung der Vorladung, so ist dies ein schlüssiger Verzicht auf sein Recht der Beteiligung am Gerichtstag und hindert dessen Abführung trotz Unmöglichkeit der Ladungszustellung nicht.« Gerechnet in `gerichtstagBeiEntziehungVonDerZustellung` (wer sich der Zustellung der Ladung entzieht, verzichtet schlüssig auf die Beteiligung; die Abführung des Gerichtstags ist nicht gehindert).
* **OGH RS0100163** (`ECLI:AT:OGH0002:1984:RS0100163`): »Für einen Gerichtstag zur öffentlichen Verhandlung über eine von der Generalprokuratur erhobene Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ist weder die Beigebung eines Verteidigers gemäß dem § 41 Abs 2 StPO noch die Vorführung des in Haft befindlichen Angeklagten (Verurteilten) vorgesehen.« Gerechnet in `vorfuehrungNach286Abs2` und `verteidigerBeigeben` (für den Gerichtstag über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes weder Verteidigerbeigabe noch Vorführung), ebenso RS0053176.
* **OGH RS0097890** (`ECLI:AT:OGH0002:1959:RS0097890`): »Bei notwendiger Verteidigung kann dem Angeklagten ein ex offo-Verteidiger nur für die Hauptverhandlung und vom OGH für den Gerichtstag bestellt werden; zur Rechtsmittelausführung ist dies nicht möglich. Es wäre bei Vorliegen der Voraussetzungen nur die Bestellung eines Armenverteidigers hiefür zulässig.« Gerechnet in `verteidigerBeigeben` (bei notwendiger Verteidigung kann der Oberste Gerichtshof für den Gerichtstag einen Verteidiger bestellen, nicht für die Rechtsmittelausführung).
* **OGH RS0100134** (`ECLI:AT:OGH0002:1975:RS0100134`): »Aus den Bestimmungen der §§ 286 Abs 1 zweiter Satz und 287 Abs 3 dritter Satz StPO, wonach die Beschwerdeschrift des nichterschienenen Teils (Angeklagter, Privatankläger) im Gerichtstag zu verlesen ist - welche Bestimmungen trotz der durch Art I § 89 StPAG eingeführten Generalisierung der notwendigen Verteidigung vor dem OGH aufrechtgeblieben sind - ergibt sich, daß die Bestimmung über die notwendige Verteidigung beim Gerichtstag vor dem OGH lediglich dahin zu verstehen sind, daß der Angeklagte im Zeitpunkt des Gerichtstages einen Verteidiger zwar haben, nicht aber auch, daß dieser tatsächlich erscheinen muß.« Rechtssatz zu früherer Fassung (§ 286 Abs 1 zweiter Satz aF und Art I § 89 StPAG, vor dem Strafprozessreformgesetz): Gerechnet in `vorlesungImGerichtstag` (die Beschwerdeschrift des nicht erschienenen Teils wird verlesen) nur, soweit § 287 Abs 3 Satz 3 es heute selbst sagt, und in `gerichtstagDurchfuehrbar`.
* **OGH RS0100169** (`ECLI:AT:OGH0002:1993:RS0100169`): »Im Gerichtstag zur Verhandlung über eine Nichtigkeitsbeschwerde und Berufung vor dem OGH ist gemäß § 287 Abs 3 StPO lediglich die Beschwerdeschrift oder Gegenausführung des nicht erschienen Teils, wie dies in der Regel auf die Staatsanwaltschaft zutrifft, zu verlesen. Verlesungen von Aktenstücken, die Tatsachen (einschließlich der Angaben von Sachverständigen) betreffen, sieht das Gesetz nicht vor. Was der Beschwerdeführer hiezu vorzubringen hat, hat er in der Ausführung der Nichtigkeitsbeschwerde vorzutragen, von welcher es nur eine Ausführung gibt, die keine Nachträge leidet und in deren Rahmen Neuerungen unzulässig sind.« Gerechnet in `vorlesungImGerichtstag` (nur die Beschwerdeschrift oder Gegenausführung des nicht erschienenen Teils wird verlesen, keine Verlesung von Aktenstücken über Tatsachen).
* **OGH RS0099923** (`ECLI:AT:OGH0002:1969:RS0099923`): »Eine Erweiterung der Nichtigkeitsbeschwerde im Gerichtstag über die schriftlichen Beschwerdeausführungen hinaus ist bei formalrechtlichen Nichtigkeitsgründen unzulässig.« Gerechnet in `erweiterungImGerichtstag` (Erweiterung der Nichtigkeitsbeschwerde im Gerichtstag über die schriftlichen Ausführungen hinaus ist bei formalrechtlichen Nichtigkeitsgründen unzulässig).
* **OGH RS0097951** (`ECLI:AT:OGH0002:1984:RS0097951`): »§ 226 zweiter Satz StPO ist sinngemäß auf die Durchführung des Gerichtstags vor dem Obersten Gerichtshof anzuwenden.« Rechtssatz zu früherer Fassung (§ 226 zweiter Satz aF; geltend ist § 226 Abs 1 Z 1: ‚unabwendbares oder doch sehr erhebliches Hindernis‘ (so die Zusammenfassung des Wortlauts des § 226 Abs 1 Z 1, Quelle in `VorbereitungHauptverhandlung`)), ebenso RS0097925 (eine geplante Urlaubsreise ist keine unabwendbare Verhinderung: Einzelfall zu § 226 zweiter Satz aF). Gerechnet in `verhinderungAmGerichtstag` nur als Lesart (die sinngemäße Anwendung des § 226 auf den Gerichtstag ist Eingabe), der Maßstab ist der geltende § 226 Abs 1 Z 1.

Gelesen und nicht übernommen: RS0074875 (die gesetzliche Verteidigerpflicht verletzt Art 6 Abs 3 lit c MRK nicht: Konventionsrecht ohne Bedingung), RS0100090 und RS0100155 (Einzelfälle zu Abwesenheit und unbekanntem Aufenthalt), RS0096215 (Berichterstattung bei der Berufung gegen bezirksgerichtliche Urteile), RS0105625 (EGMR Waffengleichheit), RS0098234 (kein zeitlich gesonderter Vortrag von Nichtigkeitsbeschwerde und Berufung: Form der Schlussvorträge), RS0125853 und RS0099080 (Protokollführung und Aufzeichnung: Modul `ProtokollHauptverhandlungUrteil`).

## Spannungen

* **Rechtssätze zu früherer Fassung (RS0115803, RS0100134, RS0112230; RS0097951, RS0097925):** Die Rechtssätze zur notwendigen Verteidigung beim Gerichtstag nennen § 41 Abs 1 Z 4 und § 286 Abs 1 zweiter Satz in früherer Fassung, die zur Verhinderung § 226 zweiter Satz aF. Das Modell stützt sich auf den geltenden Wortlaut (§ 61, § 226 Abs 1 Z 1) und rechnet aus den Rechtssätzen nur: kein Verteidiger bei notwendiger Verteidigung hindert den Gerichtstag (notwendige Bedingung), die Abwesenheit des Verteidigers sagt `nichtGeregelt`. Ob die sinngemäße Anwendung des § 226 auf den Gerichtstag noch gilt, ist Eingabe.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Vorbereitungszeit von acht Tagen‘ (§ 286 Abs 1 Satz 2):** Das Modell rechnet die Zeit zwischen dem Tag der Ladung (er zählt nicht) und dem Gerichtstag (er zählt nicht mit): Es bleiben acht Tage, wenn der Gerichtstag mindestens acht Tage nach dem Ladungstag liegt (Lesart; § 84 Abs 1 Z 3 ist nur sinngemäß).
* **‚Es sei denn, dieser hat ausdrücklich darauf verzichtet‘ (§ 286 Abs 2 Satz 1):** Der Verzicht des Angeklagten durch seinen Verteidiger nimmt die Pflicht zur Vorführung aus; er schließt sie nicht aus (`nichtGeregelt`).
* **‚Ohne Verzug‘ (§ 291 Satz 1):** Wertung; das Modell macht daraus keine Frist.

## Befunde

* **Der Gerichtstag über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes hat keine Vorführung und keine Verteidigerbeigabe (`vorfuehrungNach286Abs2`, `verteidigerBeigeben`):** Nach RS0100163 und RS0053176 sind sie dafür nicht vorgesehen.
* **Die Öffentlichkeit folgt §§ 228 bis 230a (`oeffentlichkeitGerichtstag`):** Ein zulässiger Ausschluss macht die Verhandlung nicht öffentlich; sonst ist sie es.

**Annahmen:** Die Wertungen und Tatsachen (verhaftet, Verzicht, Verteidiger vorhanden, erschienen) sind Eingaben. Tage sind Nat-Tage.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026): 67 Mutanten, 63 gültig, 62 getötet, 1 überlebt, 4 ungültig. Der Überlebende vertauscht nur die Operanden von `Wertung.und` in `verhinderungAmGerichtstag` (kommutativ); er ist gleichwertig. Definitionen ohne gültigen Mutanten: `verteidigerNach61Abs2`, `oeffentlichkeitGerichtstag`, `letzteAeusserungRecht`, `berichtsinhalt`.

## Nicht modelliert

* @nicht-modelliert p286/abs1/satz4: Anmerkung der Redaktion (Abs 1a aufgehoben durch BGBl I Nr 157/2024), keine Rechtsnorm.
* @nicht-modelliert p286/abs2/satz3: Anmerkung der Redaktion (Abs 3 aufgehoben durch BGBl I Nr 93/2007), keine Rechtsnorm.
* @nicht-modelliert p287/abs3/satz4: Der Rückzug des Gerichtshofs in das Beratungszimmer ist Verfahrensgang ohne Voraussetzung und Rechtsfolge, die rechenbar wäre.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 286, 287, 291 StPO, OGH RS0115803, RS0074885, RS0100163, RS0097890, RS0100134, RS0100169, RS0099923, RS0097951 | `ladung_286_beispiele`, `vorfuehrung_286_beispiele`, `verhandlung_287_beispiele`, `urteil_291_beispiele`

namespace AustrianLawLean.StPO.GerichtstagOgh

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 286 Abs 1: Verständigung und Ladung -/

/-- Wer am Gerichtstag beteiligt sein kann. -/
inductive Beteiligter where
  /-- Der Angeklagte. -/
  | angeklagter
  /-- Der Verteidiger. -/
  | verteidiger
  /-- Der Privatbeteiligte. -/
  | privatbeteiligter
  /-- Der Privatankläger. -/
  | privatanklaeger
  /-- Die Staatsanwaltschaft (Generalprokuratur). -/
  | staatsanwaltschaft
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- § 286 Abs 1 Satz 1: Vom Termin des Gerichtstags sind die Beteiligten des Verfahrens zu verständigen (`besteht` für einen Beteiligten, sonst `nichtGeregelt`).
    * @key p286/abs1/satz1 -/
def verstaendigung (beteiligterDesVerfahrens : Bool) : Ausgang :=
  if beteiligterDesVerfahrens then .besteht else .nichtGeregelt

/-- § 286 Abs 1 Satz 2 und 3: Der Angeklagte, sein Verteidiger sowie der allenfalls einschreitende Privatbeteiligte oder Privatankläger sind zu laden, und zwar so rechtzeitig, dass ihnen eine Vorbereitungszeit von acht Tagen verbleibt; in der Ladung sind sie darauf aufmerksam zu machen, dass im Fall ihres Ausbleibens ihre Ausführungen und Beschwerden vorgetragen und der Entscheidung zu Grunde gelegt werden. Die Ladung (mit dem Hinweis) `besteht` für Angeklagten und Verteidiger sowie für Privatbeteiligten und Privatankläger, wenn sie einschreiten; für andere (Staatsanwaltschaft, andere Personen) sagt der Satz nichts (`nichtGeregelt`).
    * @key p286/abs1/satz2, p286/abs1/satz3 -/
def ladungMitHinweis (b : Beteiligter) (einschreitend : Bool) : Ausgang :=
  match b with
  | .angeklagter | .verteidiger => .besteht
  | .privatbeteiligter | .privatanklaeger => if einschreitend then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 286 Abs 1 Satz 2: Bleibt eine Vorbereitungszeit von acht Tagen? (Lesart: der Gerichtstag liegt mindestens acht Tage nach dem Tag der Ladung.)
    * @key p286/abs1/satz2 -/
def vorbereitungszeitAchtTage (ladungstag gerichtstag : Tag) : Bool := decide (ladungstag + 8 ≤ gerichtstag)

/-- Rechtsprechung (RS0074885) zu § 286: Entzieht sich der Angeklagte der Zustellung der Ladung, ist das ein schlüssiger Verzicht auf die Beteiligung am Gerichtstag, und die Abführung des Gerichtstags ist trotz Unmöglichkeit der Ladungszustellung nicht gehindert (`besteht`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 286. -/
def gerichtstagBeiEntziehungVonDerZustellung (ladungUnzustellbar angeklagterEntziehtSichDerZustellung : Bool) : Ausgang :=
  if ladungUnzustellbar && angeklagterEntziehtSichDerZustellung then .besteht else .nichtGeregelt

/-- Beispiele zu § 286 Abs 1: Wer zu verständigen und zu laden ist; acht Tage (die Ladung am 1. Dezember trägt den Gerichtstag ab 9. Dezember, nicht am 8.); Entziehung von der Zustellung. -/
theorem ladung_286_beispiele :
    verstaendigung true = .besteht ∧ verstaendigung false = .nichtGeregelt ∧
    ladungMitHinweis .angeklagter false = .besteht ∧ ladungMitHinweis .verteidiger false = .besteht ∧
    ladungMitHinweis .privatbeteiligter true = .besteht ∧ ladungMitHinweis .privatanklaeger true = .besteht ∧
    ladungMitHinweis .privatbeteiligter false = .nichtGeregelt ∧ ladungMitHinweis .privatanklaeger false = .nichtGeregelt ∧
    ladungMitHinweis .staatsanwaltschaft true = .nichtGeregelt ∧ ladungMitHinweis .andere true = .nichtGeregelt ∧
    vorbereitungszeitAchtTage 20 28 = true ∧ vorbereitungszeitAchtTage 20 27 = false ∧
    gerichtstagBeiEntziehungVonDerZustellung true true = .besteht ∧ gerichtstagBeiEntziehungVonDerZustellung true false = .nichtGeregelt ∧
    gerichtstagBeiEntziehungVonDerZustellung false true = .nichtGeregelt := by
  decide

/-! ## § 286 Abs 2 und 4: Vorführung und Verteidiger -/

/-- § 286 Abs 2 Satz 1 und RS0100163, RS0053176: Ist der Angeklagte verhaftet, so ist dessen Vorführung zum Gerichtstag zu veranlassen (`besteht`), es sei denn, dieser hat durch seinen Verteidiger ausdrücklich darauf verzichtet (dann `nichtGeregelt`). Für den Gerichtstag über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ist die Vorführung nicht vorgesehen (`ausgeschlossen`). Ist der Angeklagte nicht verhaftet, sagt der Satz nichts (`nichtGeregelt`).
    * @key p286/abs2/satz1 -/
def vorfuehrungNach286Abs2 (verhaftet verzichtDurchVerteidigerAusdruecklich nichtigkeitsbeschwerdeZurWahrungDesGesetzes : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeZurWahrungDesGesetzes then .ausgeschlossen
  else if verhaftet && !verzichtDurchVerteidigerAusdruecklich then .besteht
  else .nichtGeregelt

/-- § 286 Abs 2 Satz 2: In den in § 174 Abs 1 zweiter Satz geregelten Fällen kann gemäß § 153 Abs 4 vorgegangen werden (`besteht` die Befugnis, wenn der Fall des § 174 Abs 1 zweiter Satz vorliegt; sonst `nichtGeregelt`).
    * @key p286/abs2/satz2 -/
def vorgehenNach153Abs4 (fallDes174Abs1Satz2 : Bool) : Ausgang :=
  if fallDes174Abs1Satz2 then .besteht else .nichtGeregelt

/-- § 286 Abs 4 Satz 1 (mit RS0097890, RS0100163): Hat der Angeklagte noch keinen Verteidiger, so ist ihm von Amts wegen ein Rechtsanwalt als Verteidiger beizugeben (§ 61 Abs 3): die Pflicht `besteht`, wenn er keinen hat; hat er einen, sagt der Satz nichts (`nichtGeregelt`); beim Gerichtstag über die Nichtigkeitsbeschwerde zur Wahrung des Gesetzes ist die Beigabe nicht vorgesehen (`ausgeschlossen`).
    * @key p286/abs4/satz1 -/
def verteidigerBeigeben (hatVerteidiger nichtigkeitsbeschwerdeZurWahrungDesGesetzes : Bool) : Ausgang :=
  if nichtigkeitsbeschwerdeZurWahrungDesGesetzes then .ausgeschlossen
  else if hatVerteidiger then .nichtGeregelt
  else .besteht

/-- § 286 Abs 4 Satz 2: Liegen die Voraussetzungen des § 61 Abs 2 vor, so ist dem Angeklagten nach dieser Gesetzesstelle ein Rechtsanwalt als Verteidiger beizugeben (hinreichende Bedingung: `ja` ist `besteht`, `nein` sagt nichts, `offen` bleibt `offen`).
    * @key p286/abs4/satz2 -/
def verteidigerNach61Abs2 (voraussetzungenNach61Abs2 : Wertung) : Ausgang :=
  vonWertungHinreichend voraussetzungenNach61Abs2

/-- Rechtsprechung (RS0115803, RS0100134, RS0112230, Rechtssätze zu früherer Fassung) zu § 286: Die Bestimmungen über die notwendige Verteidigung beim Gerichtstag verlangen, dass der Angeklagte im Zeitpunkt des Gerichtstags einen Verteidiger hat, nicht, dass dieser tatsächlich erscheint. Bei notwendiger Verteidigung ohne Verteidiger ist die Durchführung `ausgeschlossen` (notwendige Bedingung); mit Verteidiger sagt der Rechtssatz nichts weiter (`nichtGeregelt`), die Abwesenheit des Verteidigers ist kein Hindernis und deshalb kein Eingabewert; ohne notwendige Verteidigung sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 286. -/
def gerichtstagDurchfuehrbar (verteidigungNotwendig hatVerteidiger : Bool) : Ausgang :=
  if verteidigungNotwendig && !hatVerteidiger then .ausgeschlossen else .nichtGeregelt

/-- Beispiele zu § 286 Abs 2 und 4: Vorführung des verhafteten Angeklagten, außer bei Verzicht durch den Verteidiger und bei der Nichtigkeitsbeschwerde zur Wahrung des Gesetzes; Beigabe eines Verteidigers; Durchführung nur mit Verteidiger bei notwendiger Verteidigung (seine Abwesenheit ist kein Hindernis). -/
theorem vorfuehrung_286_beispiele :
    vorfuehrungNach286Abs2 true false false = .besteht ∧ vorfuehrungNach286Abs2 true true false = .nichtGeregelt ∧
    vorfuehrungNach286Abs2 false false false = .nichtGeregelt ∧ vorfuehrungNach286Abs2 true false true = .ausgeschlossen ∧
    vorfuehrungNach286Abs2 true true true = .ausgeschlossen ∧
    vorgehenNach153Abs4 true = .besteht ∧ vorgehenNach153Abs4 false = .nichtGeregelt ∧
    verteidigerBeigeben false false = .besteht ∧ verteidigerBeigeben true false = .nichtGeregelt ∧ verteidigerBeigeben false true = .ausgeschlossen ∧
    verteidigerNach61Abs2 .ja = .besteht ∧ verteidigerNach61Abs2 .nein = .nichtGeregelt ∧ verteidigerNach61Abs2 .offen = .offen ∧
    gerichtstagDurchfuehrbar true true = .nichtGeregelt ∧ gerichtstagDurchfuehrbar true false = .ausgeschlossen ∧ gerichtstagDurchfuehrbar false false = .nichtGeregelt := by
  decide

/-! ## § 287: Verhandlung -/

/-- § 287 Abs 1 Satz 1 (Brücke zu `OeffentlichkeitHauptverhandlung.ausschlussZulaessig`): Die Verhandlung ist öffentlich nach den Vorschriften der §§ 228 bis 230a: Ist der Ausschluss der Öffentlichkeit zulässig und angeordnet (`besteht`), ist sie nicht öffentlich (`ausgeschlossen`); sonst `besteht` die Öffentlichkeit (der Ausschluss ist `ausgeschlossen` oder `nichtGeregelt`); ist der Ausschluss `offen`, bleibt es `offen`.
    * @key p287/abs1/satz1 -/
def oeffentlichkeitGerichtstag (ausschlussZulaessigUndAngeordnet : Ausgang) : Ausgang :=
  match ausschlussZulaessigUndAngeordnet with
  | .besteht => .ausgeschlossen
  | .offen => .offen
  | _ => .besteht

/-- Die Vorträge der Verhandlung in der Reihenfolge des § 287 Abs 2 und 3. -/
inductive Vortrag where
  /-- Der Berichterstatter (ohne Äußerung einer Ansicht über die Entscheidung). -/
  | berichterstatter
  /-- Der Beschwerdeführer (Begründung der Beschwerde). -/
  | beschwerdefuehrer
  /-- Der Gegner (Erwiderung). -/
  | gegner
  /-- Die letzte Äußerung des Angeklagten oder seines Verteidigers. -/
  | letzteAeusserung
  deriving DecidableEq, Repr

/-- Die Stelle des Vortrags in der Reihenfolge. -/
def Vortrag.rang : Vortrag → Nat
  | .berichterstatter => 1 | .beschwerdefuehrer => 2 | .gegner => 3 | .letzteAeusserung => 4

/-- § 287 Abs 2 und Abs 3 Satz 1 und 2: Zuerst trägt der Berichterstatter vor, hierauf erhält der Beschwerdeführer das Wort, sodann sein Gegner; dem Angeklagten oder seinem Verteidiger gebührt jedenfalls das Recht der letzten Äußerung. Der erste Vortrag folgt in der Reihenfolge nach dem zweiten (`true`).
    * @key p287/abs2, p287/abs3/satz1, p287/abs3/satz2 -/
def folgtNach (a b : Vortrag) : Bool := decide (b.rang < a.rang)

/-- § 287 Abs 3 Satz 2: Dem Angeklagten oder seinem Verteidiger gebührt jedenfalls das Recht der letzten Äußerung (`besteht`); andere haben es nicht ausdrücklich (`nichtGeregelt`).
    * @key p287/abs3/satz2 -/
def letzteAeusserungRecht (b : Beteiligter) : Ausgang :=
  match b with
  | .angeklagter | .verteidiger => .besteht
  | _ => .nichtGeregelt

/-- Inhalte des Vortrags des Berichterstatters (§ 287 Abs 2). -/
inductive Berichtsinhalt where
  /-- Eine Darstellung des bisherigen Ganges des Strafverfahrens. -/
  | gangDesVerfahrens
  /-- Die Bezeichnung der vom Beschwerdeführer aufgestellten Nichtigkeitsgründe. -/
  | nichtigkeitsgruende
  /-- Die Bezeichnung der sich daraus ergebenden Streitpunkte. -/
  | streitpunkte
  /-- Die Äußerung einer Ansicht über die zu fällende Entscheidung. -/
  | ansichtUeberEntscheidung
  deriving DecidableEq, Repr

/-- § 287 Abs 2: Der Berichterstatter trägt eine Darstellung des bisherigen Ganges des Strafverfahrens vor und bezeichnet die vom Beschwerdeführer aufgestellten Nichtigkeitsgründe und die sich daraus ergebenden Streitpunkte, ohne eine Ansicht über die zu fällende Entscheidung zu äußern: Die drei Teile des Vortrags sind Pflicht (`besteht`), die Äußerung einer Ansicht über die Entscheidung ist `ausgeschlossen`.
    * @key p287/abs2 -/
def berichtsinhalt (i : Berichtsinhalt) : Ausgang :=
  match i with
  | .gangDesVerfahrens | .nichtigkeitsgruende | .streitpunkte => .besteht
  | .ansichtUeberEntscheidung => .ausgeschlossen

/-- § 287 Abs 1 Satz 2: Die §§ 233 bis 237 gelten sinngemäß. Für eine Vorschrift dieser Paragraphen (Eingabe: die Nummer des Paragraphen) gilt das Ergebnis der verwiesenen Vorschrift (Eingabe: ihr Ausgang, gerechnet in `VerhandlungsleitungOrdnung` und den übrigen Modulen zur Verhandlung); für jeden anderen Paragraphen sagt der Verweis nichts (`nichtGeregelt`). Das ‚sinngemäß‘ ist nicht weiter ausgeführt: Anpassungen an die Verhandlung des Obersten Gerichtshofs sind in der Eingabe des Ergebnisses enthalten.
    * @key p287/abs1/satz2 -/
def sinngemaesserVerweis233Bis237 (paragraph : Nat) (ergebnisDerVorschrift : Ausgang) : Ausgang :=
  if 233 ≤ paragraph && paragraph ≤ 237 then ergebnisDerVorschrift else .nichtGeregelt

/-- Was im Gerichtstag verlesen wird. -/
inductive Vorlesung where
  /-- Die Beschwerdeschrift. -/
  | beschwerdeschrift
  /-- Die Gegenausführung. -/
  | gegenausfuehrung
  /-- Ein Aktenstück über Tatsachen. -/
  | aktenstueckUeberTatsachen
  deriving DecidableEq, Repr

/-- § 287 Abs 3 Satz 3 mit RS0100134 und RS0100169: Ist ein Teil nicht erschienen, so wird dessen Beschwerdeschrift oder Gegenausführung vorgelesen (`besteht`); Aktenstücke über Tatsachen werden nicht verlesen, das Gesetz sieht das nicht vor (`ausgeschlossen`). Erscheint der Teil, sagt der Satz nichts (`nichtGeregelt`).
    * @key p287/abs3/satz3 -/
def vorlesungImGerichtstag (v : Vorlesung) (teilErschienen : Bool) : Ausgang :=
  match v with
  | .aktenstueckUeberTatsachen => .ausgeschlossen
  | .beschwerdeschrift | .gegenausfuehrung => if teilErschienen then .nichtGeregelt else .besteht

/-- Rechtsprechung (RS0099923) zu § 287: Eine Erweiterung der Nichtigkeitsbeschwerde im Gerichtstag über die schriftlichen Beschwerdeausführungen hinaus ist bei formalrechtlichen Nichtigkeitsgründen unzulässig (`ausgeschlossen`); bei anderen Gründen sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 287. -/
def erweiterungImGerichtstag (formalrechtlicherNichtigkeitsgrund : Bool) : Ausgang :=
  if formalrechtlicherNichtigkeitsgrund then .ausgeschlossen else .nichtGeregelt

/-- § 226 Abs 1 Z 1 sinngemäß auf den Gerichtstag (Rechtsprechung RS0097951, Rechtssatz zu § 226 zweiter Satz aF, als Lesart): Ein Hindernis an der Teilnahme begründet die Vertagung, wenn § 226 auf den Gerichtstag sinngemäß anwendbar ist und sich dem rechtzeitigen Erscheinen ein unabwendbares oder doch sehr erhebliches Hindernis entgegenstellt (hinreichende Bedingung: beides `ja` ist `besteht`, `nein` sagt nichts, `offen` bleibt `offen`). Ob ein bestimmter Grund (etwa eine geplante Urlaubsreise, RS0097925) ein solches Hindernis ist, ist die Wertung der Eingabe.
    * Rechtsprechung zu § 287. -/
def verhinderungAmGerichtstag (paragraph226AufGerichtstagAnwendbar hindernisUnabwendbarOderSehrErheblich : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.und paragraph226AufGerichtstagAnwendbar hindernisUnabwendbarOderSehrErheblich)

/-- Beispiele zu § 287: Die Öffentlichkeit folgt dem Ausschluss nach den §§ 228 bis 230a (Brücke: ein Ausschluss von Amts wegen aus Gründen des § 229 Abs 1 Z 1 macht die Verhandlung nicht öffentlich); die Reihenfolge der Vorträge; die letzte Äußerung; die Vorlesung bei Abwesenheit; die Erweiterung im Gerichtstag; die Verhinderung (Brücke: gleiche Antwort wie `vertagungMoeglich` bei einem Hindernis nach § 226 Abs 1 Z 1); die Inhalte des Vortrags des Berichterstatters; die sinngemäßen Verweise. -/
theorem verhandlung_287_beispiele :
    Vortrag.berichterstatter.rang = 1 ∧ Vortrag.beschwerdefuehrer.rang = 2 ∧ Vortrag.gegner.rang = 3 ∧ Vortrag.letzteAeusserung.rang = 4 ∧
    oeffentlichkeitGerichtstag .besteht = .ausgeschlossen ∧ oeffentlichkeitGerichtstag .ausgeschlossen = .besteht ∧
    oeffentlichkeitGerichtstag .nichtGeregelt = .besteht ∧ oeffentlichkeitGerichtstag .offen = .offen ∧
    oeffentlichkeitGerichtstag (AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung.ausschlussZulaessig .vonAmtsWegen .ja .nein .nein) = .ausgeschlossen ∧
    oeffentlichkeitGerichtstag (AustrianLawLean.StPO.OeffentlichkeitHauptverhandlung.ausschlussZulaessig .vonAmtsWegen .nein .nein .nein) = .besteht ∧
    berichtsinhalt .gangDesVerfahrens = .besteht ∧ berichtsinhalt .nichtigkeitsgruende = .besteht ∧ berichtsinhalt .streitpunkte = .besteht ∧
    berichtsinhalt .ansichtUeberEntscheidung = .ausgeschlossen ∧
    sinngemaesserVerweis233Bis237 234 (AustrianLawLean.StPO.VerhandlungsleitungOrdnung.entfernungDesAngeklagten
      { ermahnt := true, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := true, ungeziemendesBenehmenStoertDieOrdnung := .ja }) = .besteht ∧
    sinngemaesserVerweis233Bis237 234 (AustrianLawLean.StPO.VerhandlungsleitungOrdnung.entfernungDesAngeklagten
      { ermahnt := false, entfernungAngedroht := true, setztBenehmenFort := true, schuldhaft := true, ungeziemendesBenehmenStoertDieOrdnung := .ja }) = .ausgeschlossen ∧
    sinngemaesserVerweis233Bis237 238 .besteht = .nichtGeregelt ∧ sinngemaesserVerweis233Bis237 232 .besteht = .nichtGeregelt ∧
    sinngemaesserVerweis233Bis237 233 .besteht = .besteht ∧ sinngemaesserVerweis233Bis237 237 .offen = .offen ∧
    folgtNach .beschwerdefuehrer .berichterstatter = true ∧ folgtNach .gegner .beschwerdefuehrer = true ∧ folgtNach .letzteAeusserung .gegner = true ∧
    folgtNach .berichterstatter .gegner = false ∧ folgtNach .gegner .gegner = false ∧
    letzteAeusserungRecht .angeklagter = .besteht ∧ letzteAeusserungRecht .verteidiger = .besteht ∧ letzteAeusserungRecht .staatsanwaltschaft = .nichtGeregelt ∧
    vorlesungImGerichtstag .beschwerdeschrift false = .besteht ∧ vorlesungImGerichtstag .gegenausfuehrung false = .besteht ∧
    vorlesungImGerichtstag .beschwerdeschrift true = .nichtGeregelt ∧ vorlesungImGerichtstag .aktenstueckUeberTatsachen false = .ausgeschlossen ∧
    erweiterungImGerichtstag true = .ausgeschlossen ∧ erweiterungImGerichtstag false = .nichtGeregelt ∧
    verhinderungAmGerichtstag .ja .ja = .besteht ∧ verhinderungAmGerichtstag .ja .nein = .nichtGeregelt ∧
    verhinderungAmGerichtstag .nein .ja = .nichtGeregelt ∧ verhinderungAmGerichtstag .ja .offen = .offen ∧ verhinderungAmGerichtstag .offen .ja = .offen ∧
    verhinderungAmGerichtstag .ja .ja = AustrianLawLean.StPO.VorbereitungHauptverhandlung.vertagungMoeglich .sonstiger .ja .nein .nein .nein := by
  decide

/-! ## § 291: Urteil -/

/-- § 291 Satz 1, erster Teil: Das Urteil des Obersten Gerichtshofes ist, nachdem sich dieser in den Gerichtssaal zurückbegeben hat, samt den Entscheidungsgründen mündlich zu verkünden: Die Pflicht `besteht`, sobald der Gerichtshof in den Gerichtssaal zurückgekehrt ist; vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p291/t1/satz1 -/
def verkuendungMuendlich (gerichtshofInDenGerichtssaalZurueckgekehrt : Bool) : Ausgang :=
  if gerichtshofInDenGerichtssaalZurueckgekehrt then .besteht else .nichtGeregelt

/-- § 291 Satz 1, zweiter Teil: Hat der Angeklagte der Verhandlung beim Obersten Gerichtshof nicht beigewohnt, ist ihm ohne Verzug eine amtlich beglaubigte Abschrift des Urteils durch das Landesgericht zuzustellen (`besteht`); hat er beigewohnt, sagt der Satz nichts (`nichtGeregelt`).
    * @key p291/t1/satz1 -/
def abschriftZuzustellen (angeklagterHatBeigewohnt : Bool) : Ausgang :=
  if angeklagterHatBeigewohnt then .nichtGeregelt else .besteht

/-- § 291 Satz 2: Für die Ausfertigung des Urteils und die Führung des Protokolls sind die in den §§ 260, 268 bis 271 enthaltenen Vorschriften zu beobachten. Für eine Vorschrift dieser Paragraphen (Eingabe: die Nummer) gilt das Ergebnis der verwiesenen Vorschrift (Eingabe: ihr Ausgang, gerechnet in `UrteilVerkuendungAusfertigung` und `ProtokollHauptverhandlungUrteil`); für jeden anderen Paragraphen sagt der Verweis nichts (`nichtGeregelt`).
    * @key p291/t1/satz2 -/
def verweis260Und268Bis271 (paragraph : Nat) (ergebnisDerVorschrift : Ausgang) : Ausgang :=
  if paragraph == 260 || (268 ≤ paragraph && paragraph ≤ 271) then ergebnisDerVorschrift else .nichtGeregelt

/-- Beispiele zu § 291: Mündliche Verkündung erst nach der Rückkehr in den Gerichtssaal; Abschrift nur an den abwesenden Angeklagten; der Verweis auf §§ 260 und 268 bis 271 (Brücke: ohne Protokoll ist das Urteil nach § 271 nichtig). -/
theorem urteil_291_beispiele :
    verkuendungMuendlich true = .besteht ∧ verkuendungMuendlich false = .nichtGeregelt ∧
    abschriftZuzustellen false = .besteht ∧ abschriftZuzustellen true = .nichtGeregelt ∧
    verweis260Und268Bis271 271 (AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil.nichtigkeitWegenFehlendemProtokoll false) = .besteht ∧
    verweis260Und268Bis271 271 (AustrianLawLean.StPO.ProtokollHauptverhandlungUrteil.nichtigkeitWegenFehlendemProtokoll true) = .nichtGeregelt ∧
    verweis260Und268Bis271 260 .besteht = .besteht ∧ verweis260Und268Bis271 268 .offen = .offen ∧ verweis260Und268Bis271 267 .besteht = .nichtGeregelt ∧
    verweis260Und268Bis271 272 .besteht = .nichtGeregelt ∧ verweis260Und268Bis271 261 .besteht = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.GerichtstagOgh
