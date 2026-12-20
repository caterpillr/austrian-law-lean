import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.VernehmungBeschuldigter
import AustrianLawLean.StPO.Verfahrensgrundsaetze

/-!
# Vernehmung des Angeklagten in der Hauptverhandlung (§ 245 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 245 (`NOR40093205`).

Das Modul rechnet, **wie der Angeklagte in der Hauptverhandlung über die Anklage vernommen wird** (§ 245 Abs 1: Vernehmung nach dem Anklagevortrag, Eröffnung des Rechts zur zusammenhängenden Erklärung, Befragung nach den Gründen einer Abweichung, Vorlesen früherer Protokolle und Vorführen technischer Aufnahmen), **die Vernehmung über privatrechtliche Ansprüche** (Abs 1a), **die Geltung des § 164 Abs 4** (Abs 2) und **die Besprechung mit dem Verteidiger** (Abs 3). Brücken führen zu `StPO.VernehmungBeschuldigter` (Fragen, Verteidigungsverhalten) und `StPO.Verfahrensgrundsaetze` (Schlüsse aus dem Schweigen).

Zitate:
* **§ 245 StPO:**
  * § 245 Abs 1 Satz 1: „Hierauf wird der Angeklagte vom Vorsitzenden über den Inhalt der Anklage vernommen.“
  * § 245 Abs 1 Satz 2: „Beantwortet der Angeklagte die Anklage mit der Erklärung, er sei nicht schuldig, so hat ihm der Vorsitzende zu eröffnen, daß er berechtigt sei, der Anklage eine zusammenhängende Erklärung des Sachverhaltes entgegenzustellen und nach Anführung jedes einzelnen Beweismittels seine Bemerkungen darüber vorzubringen.“
  * § 245 Abs 1 Satz 3: „Weicht der Angeklagte von seinen früheren Aussagen ab, so ist er um die Gründe dieser Abweichung zu befragen.“
  * § 245 Abs 1 Satz 4: „Der Vorsitzende kann in diesem Falle sowie dann, wenn der Angeklagte eine Antwort verweigert, das über die früheren Aussagen aufgenommene Protokoll ganz oder teilweise vorlesen sowie technische Aufnahmen über die Vernehmung des Beschuldigten (§ 172 Abs. 1) vorführen lassen.“
  * § 245 Abs 1a: „Der Angeklagte ist auch über die gegen ihn erhobenen privatrechtlichen Ansprüche (§§ 67 Abs. 1 und 1 Abs. 3) zu vernehmen und zur Erklärung aufzufordern, ob und in welchem Umfang er diese anerkennt (§ 69 Abs. 2).“
  * § 245 Abs 2: „Für die Vernehmung des Angeklagten gilt § 164 Abs. 4.“
  * § 245 Abs 3: „Der Angeklagte darf sich während der Hauptverhandlung mit seinem Verteidiger besprechen, jedoch nicht über die Beantwortung einzelner Fragen beraten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer): § 245: 30 Treffer, 10 gelesen. Nicht abgefragt: die übrigen 20 Treffer, VwGH und VfGH.

* **OGH RS0098061** (`ECLI:AT:OGH0002:1979:RS0098061`, 12Os178/78; 13Os171/84; 11Os54/05h; 12Os80/07t; 15Os112/20i (15Os113/20m); 14Os71/24h; 2024-11-05; zu § 245): »Eine Verletzung der Vorschrift des § 245 StPO begründet keine Nichtigkeit nach § 281 Abs 1 Z 3 StPO.«
  Gerechnet in `nichtigkeitWegenVerletzung245` (eine Verletzung des § 245 begründet keine Nichtigkeit nach § 281 Abs 1 Z 3).
* **OGH RS0113446** (`ECLI:AT:OGH0002:2000:RS0113446`, 13Os23/00; 11Os124/02; 12Os99/06k; 14Os69/07i; 11Os161/07x; 13Os150/09x; 13Os52/11p; 14Os18/16b; 14Os24/17m; 15Os4/18d; 13Os149/17m (13Os150/17h); 15Os47/18b; 12Os92/18y; 15Os39/19b; 12Os3/20p; 12Os128/21x; 12Os20/22s; 15Os67/22z (15Os68/22x); 14Os133/23z; 14Os35/24i; 15Os82/24h; 2024-12-09; zu § 245): »Im Rahmen der Vernehmung des Angeklagten gemäß § 245 Abs 1 StPO über den Inhalt der Anklage fällt die auf dieser gesetzlichen Grundlage geschehene "Anführung" - anders als deren "Vorführung" im Rahmen des Beweisverfahrens (siehe § 246 Abs 1 sowie § 325 Abs 1 StPO) - einer Aussage nicht unter die Verlesung und die damit verbundenen Beschränkungen des § 252 Abs 1 StPO.«
  Gerechnet in `unterVerlesungsverbot` (die ‚Anführung‘ bei der Vernehmung fällt nicht unter die Verlesung und die Beschränkungen des § 252 Abs 1; die ‚Vorführung‘ im Beweisverfahren schon; der Verweis auf § 248 Abs 4 gehört zur früheren Zählung, siehe Wortlautfragen).
* **OGH RS0117390** (`ECLI:AT:OGH0002:2003:RS0117390`, 11Os124/02; 11Os63/07k; 11Os65/15s; 15Os47/18b; 11Os62/18d; 12Os92/18y; 12Os3/20p; 14Os3/22f; 13Os52/23f; 14Os71/24h; 2024-11-05; zu § 245): »Vorhalte bei der Vernehmung des Angeklagten sind nicht Gegenstand des Verlesungsverbotes nach § 252 Abs 1 StPO (vgl § 245 Abs 1 zweiter Satz StPO), sodass Nichtigkeit nach § 281 Abs 1 Z 3 StPO auch mit Blick auf § 252 Abs 4 StPO nicht in Betracht kommt.«
  Gerechnet in `unterVerlesungsverbot` (Vorhalte bei der Vernehmung des Angeklagten sind nicht Gegenstand des Verlesungsverbots des § 252 Abs 1; auch keine Umgehung nach Abs 4).
* **OGH RS0101197** (`ECLI:AT:OGH0002:1957:RS0101197`, 5Os1204/56; 6Os511/57; 9Os270/59; 11Os136/66; 11Os91/68; 11Os130/67; 11Os51/70; 11Os265/71; 11Os38/72; 13Os28/72; 13Os86/72; 13Os154/73; 11Os113/73; 9Os111/74; 9Os130/78; 11Os165/79; 13Os93/80; 12Os118/80; 12Os42/81; 9Os32/81; 13Os156/81; 13Os191/81; 12Os169/82; 9Os164/82; 10Os85/83 (10Os86/83); 12Os46/83 (12Os47/83); 12Os107/84; 9Os167/84; 11Os153/84; 11Os126/84; 13Os15/85; 13Os23/86; 12Os76/86; 12Os21/87; 11Os12/87; 14Os80/87; 12Os10/87; 16Os1/89; 16Os18/89; 13Os108/90; 11Os146/91 (11Os147/91); 11Os72/92; 12Os86/93 (12Os87/93); 13Os95/95; 11Os96/98; 15Os86/99; 13Os169/99; 11Os81/08h (11Os82/08f); 11Os192/08g (11Os193/08d); 13Os80/10d (13Os81/10a; 13Os82/10y; 13Os83/10w; 13Os84/10t); 12Os156/10y (12Os168/10g; 12Os169/10k; 12Os170/10g; 12Os171/10d; 12Os172/10a); 15Os39/11s (15Os40/11p); 14Os100/11d (14Os101/11a; 14Os102/11y; 14Os103/11w; 14Os104/11t; 14Os105/11i; 14Os106/11m); 15Os73/15x (15Os74/15v); 12Os33/17w (12Os34/17t; 12Os35/17i); 15Os52/17m (15Os53/17h); 13Os37/17s (13Os38/17p); 13Os149/17m (13Os150/17h); 12Os107/19f; 12Os53/21t (12Os54/21i; 12Os55/21m; 12Os56/21h; 12Os57/21f); 14Os121/21g (14Os25/22s; 14Os26/22p); 14Os17/26w; 2026-03-17; zu § 245): »Ohne Anhören des Angeklagten kann eine Entscheidung über die privatrechtlichen Ansprüche nicht erfolgen.«
  Gerechnet in `entscheidungUeberAnsprueche` (notwendige Bedingung: ohne Anhören keine Entscheidung; Rechtssatz zur früheren Fassung, siehe Wortlautfragen).
* **OGH RS0126899** (`ECLI:AT:OGH0002:2011:RS0126899`, 13Os134/10w; 14Os61/23m; 2025-03-25; zu § 245): »§ 245 Abs 3 StPO gewährt kein Recht auf jederzeitige Besprechung zwischen Verteidiger und Angeklagtem.«
  Gerechnet in `besprechungMitVerteidiger` (kein Recht auf jederzeitige Besprechung).
* **OGH RS0120768** (`ECLI:AT:OGH0002:2006:RS0120768`, 15Os18/06w; 12Os167/08m; 14Os56/15i; 24Ds4/17y; 12Os126/25h; 2025-12-10; zu § 245): »Die beweiswürdigende Wertung des Schweigens des Angeklagten zur Schuldfrage (§ 245 Abs 2 StPO) ist nicht unter allen Umständen ausgeschlossen. Unvereinbar mit dem Recht zu schweigen ist es lediglich, eine Verurteilung ausschließlich oder hauptsächlich auf das Schweigen des Angeklagten oder auf die Weigerung, Fragen zu beantworten oder gegen sich selbst auszusagen, zu stützen. Voraussetzung für die Zulässigkeit von Schlussfolgerungen aus dem Schweigen des Angeklagten ist, dass die belastenden Beweise nach einer Erklärung durch den Angeklagten rufen (vgl WK-StPO § 245 Rz 47).«
  Gerechnet in `StPO.Verfahrensgrundsaetze.schluesseAusSchweigen` (Brücke `bruecke_164_abs4_245`: eine Verurteilung ausschließlich oder hauptsächlich auf das Schweigen zu stützen, ist unvereinbar mit dem Recht zu schweigen).
* **OGH RS0132356** (`ECLI:AT:OGH0002:2018:RS0132356`, 11Os108/18v; 2018-12-11; zu § 245): »Dem Angeklagten darf aus seinem Verteidigungsverhalten im Strafverfahren prinzipiell (auch bei der Sanktionsfindung) kein Nachteil erwachsen. Dies folgt aus dem – verfassungsrechtlich aus Art 6 Abs 2 MRK abzuleitenden, einfachgesetzlich in § 7 Abs 2 erster Satz StPO ausdrücklich normierten – Verbot des Zwangs zur Selbstbelastung (nemo tenetur se ipsum accusare) und aus dem Recht des Beschuldigten, seine Verantwortung (überhaupt) frei zu wählen (§§ 49 Z 4, 164 Abs 1, Abs 4, 245 Abs 2 StPO).«
  Gerechnet in `StPO.VernehmungBeschuldigter.nachteilAusVerteidigungsverhalten` (Brücke `bruecke_164_abs4_245`: aus dem Verteidigungsverhalten darf prinzipiell kein Nachteil erwachsen).
* **OGH RS0097675** (`ECLI:AT:OGH0002:1983:RS0097675`, 11Os181/83 (11Os196/83); 15Os145/07y (15Os146/07w; 15Os147/07t); 14Os123/17w; 13Os52/23f; 13Os75/25s; 2025-09-24; zu § 245): »Eine zeugenschaftliche Vernehmung einer Person in einer auch gegen sie als Angeklagten (Beschuldigten) durchgeführten Hauptverhandlung ist unzulässig, mag auch die Vernehmung zu einer Tat vorgenommen werden, deretwegen sie nicht unter Anklage steht.«
  Gerechnet in `StPO.ZeugenAussagepflichtBefreiung.istZeuge` (§ 154: der Angeklagte der Hauptverhandlung ist nicht Zeuge); hier nicht doppelt gerechnet.

Gelesen und nicht übernommen:
* RS0130728 (OGH, zu § 245): Es betrifft die Zugänglichkeit des Inhalts von Ton- und Bildaufnahmen für den Obersten Gerichtshof und das Antragsrecht nach § 271 Abs 1 letzter Satz (Rechtsmittelverfahren und Protokollierung, nicht Teil dieses Moduls).
* RS0101178 (OGH, zu § 245): Es betrifft die Folge im Rechtsmittelverfahren (Verweisung des Privatbeteiligten auf den Zivilrechtsweg nach § 366 Abs 2 in früherer Zählung) und nennt § 365 Abs 2 früherer Fassung als Rechtsgrundlage; die Rechtsfolge im Rechtsmittelverfahren ist nicht Teil dieses Moduls, der Kern (Anhören) steht in RS0101197.

## Spannungen

Keine Spannung zwischen Gesetz und Rechtsprechung gefunden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **RS0120768 und ‚§ 245 Abs 2‘:** Der Rechtssatz stützt das Recht zu schweigen auf § 245 Abs 2; der Wortlaut des Absatzes verweist nur auf § 164 Abs 4. Das Modell rechnet die Aussagen des Rechtssatzes in `StPO.Verfahrensgrundsaetze.schluesseAusSchweigen` (§ 7 Abs 2) und verweist hier mit einer Brücke darauf (`bruecke_schweigen_245`: die Ergebnisse gelten über die Verweisnorm des Absatzes 2 für den Angeklagten).
* **RS0101197 zu ‚privatrechtlichen Ansprüchen‘:** Der Rechtssatz stammt aus der Zeit vor der Neufassung des Hauptverfahrens und bezieht sich auf das Anhören des Beschuldigten zu den privatrechtlichen Ansprüchen (früher § 365 Abs 2). Das Modell übernimmt ihn für den heutigen Abs 1a als notwendige Bedingung der Entscheidung über die Ansprüche (Annahme, gestützt auf den Wortlaut ‚auch über die gegen ihn erhobenen privatrechtlichen Ansprüche zu vernehmen‘).
* **RS0113446 und ‚§ 248 Abs 4‘:** Der Rechtssatz verweist für Vorhalte aus Zeugenaussagen auf § 248 Abs 4; der geltende § 248 hat nur drei Absätze (Modul `StPO.ZeugenvernehmungHauptverhandlung`). Das Modell rechnet nur den Kern (die Anführung bei der Vernehmung fällt nicht unter das Verlesungsverbot).
* **‚In diesem Falle‘ in § 245 Abs 1 Satz 4:** Das Modell liest den Verweis als Abweichung von früheren Aussagen (Satz 3); dazu kommt die Verweigerung einer Antwort. Beide Fälle sind hinreichende Bedingungen der Befugnis.
* **‚Anführung‘ und ‚Vorführung‘ in RS0113446:** Das Modell trennt die Anführung bei der Vernehmung (nicht erfasst) von der Vorführung im Beweisverfahren; für die Vorführung sagt der Rechtssatz nur im Gegensatz, dass sie anders sei, das Modell lässt sie ‚nicht geregelt‘.

## Befunde

* **Vernehmung (`vernehmung_beispiele_245`):** Der Angeklagte wird nach dem Anklagevortrag vernommen; bei der Erklärung ‚nicht schuldig‘ eröffnet der Vorsitzende das Recht zur zusammenhängenden Erklärung; bei einer Abweichung wird er nach den Gründen befragt, der Vorsitzende kann Protokolle vorlesen und technische Aufnahmen vorführen lassen; Vorhalte fallen nicht unter das Verlesungsverbot des § 252.
* **Privatrechtliche Ansprüche (`ansprueche_beispiele_245`):** Die Vernehmung dazu ist geboten; ohne Anhören keine Entscheidung.
* **Verteidigerbesprechung und Schweigen (`besprechung_beispiele_245`, `bruecke_164_abs4_245`, `bruecke_schweigen_245`):** Besprechung ja, aber nicht über einzelne Antworten und nicht jederzeit; § 164 Abs 4 gilt für den Angeklagten (Verweisnorm: seine Ergebnisse gelten bei der Vernehmung des Angeklagten, für andere nicht).

**Annahmen:** Alle Wertungen sind Eingaben; die Voreinstellung ist ‚offen‘.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 13 Mutanten, 13 gültig, 12 getötet, 1 überlebt, 0 ungültig. Der Überlebende vertauscht nur die Operanden von `Wertung.oder` in `vorlesenOderVorfuehrenBefugt`; er ist gleichwertig. Jeder Satz hat einen brechenden Mutanten.

## Nicht modelliert

Nicht gerechnet: der Inhalt der Anklage und der Erklärung des Angeklagten, die Beweiswürdigung seines Schweigens im Einzelnen, die Voraussetzungen der technischen Aufnahme (§ 172 Abs 1) und die Folgen im Rechtsmittelverfahren (RS0130728, RS0101178).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 245 StPO, OGH RS0098061, RS0113446, RS0117390, RS0101197, RS0126899, RS0120768, RS0132356, RS0097675 | `vernehmung_beispiele_245`, `ansprueche_beispiele_245`, `besprechung_beispiele_245`, `bruecke_164_abs4_245`, `bruecke_schweigen_245`

namespace AustrianLawLean.StPO.VernehmungAngeklagterHauptverhandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.VorbereitungHauptverhandlung (Rolle)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 245 Abs 1: Vernehmung über die Anklage -/

/-- § 245 Abs 1 Satz 1: Hierauf wird der Angeklagte vom Vorsitzenden über den Inhalt der Anklage vernommen: Nach dem Vortrag der Anklage besteht die Vernehmung (`besteht`), vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p245/abs1/satz1 -/
def vernehmungUeberDieAnklage (anklagevortragErfolgt : Bool) : Ausgang :=
  if anklagevortragErfolgt then .besteht else .nichtGeregelt

/-- § 245 Abs 1 Satz 2: Beantwortet der Angeklagte die Anklage mit der Erklärung, er sei nicht schuldig, so hat ihm der Vorsitzende zu eröffnen, dass er berechtigt sei, der Anklage eine zusammenhängende Erklärung des Sachverhaltes entgegenzustellen und nach Anführung jedes einzelnen Beweismittels seine Bemerkungen darüber vorzubringen: Die Pflicht besteht (`besteht`), wenn der Angeklagte erklärt, nicht schuldig zu sein (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p245/abs1/satz2 -/
def eroeffnungDerErklaerungsrechte (erklaertNichtSchuldig : Wertung) : Ausgang :=
  vonWertungHinreichend erklaertNichtSchuldig

/-- § 245 Abs 1 Satz 3: Weicht der Angeklagte von seinen früheren Aussagen ab, so ist er um die Gründe dieser Abweichung zu befragen: Die Pflicht besteht (`besteht`) bei Abweichung (hinreichende Bedingung), sonst `nichtGeregelt`.
    * @key p245/abs1/satz3 -/
def befragungUmGruendeDerAbweichung (weichtVonFruehererenAussagenAb : Wertung) : Ausgang :=
  vonWertungHinreichend weichtVonFruehererenAussagenAb

/-- § 245 Abs 1 Satz 4: Der Vorsitzende kann in diesem Falle (Abweichung von den früheren Aussagen) sowie dann, wenn der Angeklagte eine Antwort verweigert, das über die früheren Aussagen aufgenommene Protokoll ganz oder teilweise vorlesen sowie technische Aufnahmen über die Vernehmung des Beschuldigten vorführen lassen: Die Befugnis besteht (`besteht`), wenn der Angeklagte abweicht oder die Antwort verweigert (hinreichende Bedingung, Ermächtigung), sonst `nichtGeregelt`.
    * @key p245/abs1/satz4 -/
def vorlesenOderVorfuehrenBefugt (weichtAb verweigertAntwort : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder weichtAb verweigertAntwort)

/-- Wie ein früheres Beweisstück bei der Vernehmung zur Sprache kommt. -/
inductive Vorfuehrungsart where
  | anfuehrungBeiDerVernehmungDesAngeklagten
  | vorfuehrungImBeweisverfahren
  deriving DecidableEq, Repr

/-- Rechtsprechung (RS0113446, RS0117390) zu § 245 Abs 1: Im Rahmen der Vernehmung des Angeklagten über den Inhalt der Anklage fällt die ‚Anführung‘ einer Aussage, anders als deren ‚Vorführung‘ im Beweisverfahren, nicht unter die Verlesung und die damit verbundenen Beschränkungen des § 252 Abs 1; Vorhalte bei der Vernehmung sind nicht Gegenstand des Verlesungsverbots, sodass auch keine Umgehung nach § 252 Abs 4 in Betracht kommt: Die Anführung unterliegt dem Verlesungsverbot nicht (`ausgeschlossen`); für die Vorführung im Beweisverfahren sagen die Rechtssätze nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 245 Abs 1. -/
def unterVerlesungsverbot : Vorfuehrungsart → Ausgang
  | .anfuehrungBeiDerVernehmungDesAngeklagten => .ausgeschlossen
  | .vorfuehrungImBeweisverfahren => .nichtGeregelt

/-- Rechtsprechung (RS0098061) zu § 245: Eine Verletzung der Vorschrift des § 245 begründet keine Nichtigkeit nach § 281 Abs 1 Z 3: Bei einem Verstoß ist die Nichtigkeit `ausgeschlossen`, sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 245. -/
def nichtigkeitWegenVerletzung245 (verstossGegen245 : Bool) : Ausgang :=
  if verstossGegen245 then .ausgeschlossen else .nichtGeregelt

/-! ## § 245 Abs 1a bis 3 -/

/-- § 245 Abs 1a: Der Angeklagte ist auch über die gegen ihn erhobenen privatrechtlichen Ansprüche (§§ 67 Abs 1 und 1 Abs 3) zu vernehmen und zur Erklärung aufzufordern, ob und in welchem Umfang er diese anerkennt (§ 69 Abs 2): Die Pflicht besteht (`besteht`), wenn privatrechtliche Ansprüche gegen den Angeklagten erhoben sind; sonst `nichtGeregelt`.
    * @key p245/abs1a -/
def vernehmungUeberAnsprueche (privatrechtlicheAnspruecheGegenAngeklagtenErhoben : Bool) : Ausgang :=
  if privatrechtlicheAnspruecheGegenAngeklagtenErhoben then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101197) zu § 245 Abs 1a: Ohne Anhören des Angeklagten kann eine Entscheidung über die privatrechtlichen Ansprüche nicht erfolgen (notwendige Bedingung: ohne Anhören `ausgeschlossen`, sonst `nichtGeregelt`). Rechtssatz zur früheren Fassung (Anhören nach § 365 Abs 2 alt).
    * Rechtsprechung zu § 245 Abs 1a. -/
def entscheidungUeberAnsprueche (angeklagterAngehoert : Bool) : Ausgang :=
  if angeklagterAngehoert then .nichtGeregelt else .ausgeschlossen

/-- § 245 Abs 2: Für die Vernehmung des Angeklagten gilt § 164 Abs 4 (Verbot von Versprechungen, Drohungen und Zwangsmitteln, Anforderungen an die Fragen): Verweisnorm. Bei der Vernehmung des Angeklagten gilt das Ergebnis der Prüfung nach § 164 Abs 4 (Eingabe: das Ergebnis einer Funktion aus `StPO.VernehmungBeschuldigter`, etwa `frageAlsZugestandenBehandelt` oder `vorhaltFrageNachAbs4`); für andere Rollen sagt der Absatz nichts (`nichtGeregelt`).
    * @key p245/abs2 -/
def paragraph164Abs4Gilt (r : Rolle) (ergebnisNachParagraph164Abs4 : Ausgang) : Ausgang :=
  if r = .angeklagter then ergebnisNachParagraph164Abs4 else .nichtGeregelt

/-- Worüber sich der Angeklagte mit dem Verteidiger bespricht. -/
inductive Besprechungsgegenstand where
  | allgemein
  | beantwortungEinzelnerFragen
  deriving DecidableEq, Repr

/-- § 245 Abs 3 mit RS0126899: Der Angeklagte darf sich während der Hauptverhandlung mit seinem Verteidiger besprechen, jedoch nicht über die Beantwortung einzelner Fragen beraten: Allgemein ist es erlaubt (`besteht`), über die Beantwortung einzelner Fragen `ausgeschlossen`; ein Recht auf jederzeitige Besprechung gewährt der Absatz nicht (`ausgeschlossen`, wenn die Besprechung jederzeit verlangt wird).
    * @key p245/abs3 -/
def besprechungMitVerteidiger (g : Besprechungsgegenstand) (jederzeitVerlangt : Bool) : Ausgang :=
  match g with
  | .beantwortungEinzelnerFragen => .ausgeschlossen
  | .allgemein => if jederzeitVerlangt then .ausgeschlossen else .besteht

/-- Beispiele zu § 245 Abs 1. -/
theorem vernehmung_beispiele_245 :
    vernehmungUeberDieAnklage true = .besteht ∧ vernehmungUeberDieAnklage false = .nichtGeregelt ∧
    eroeffnungDerErklaerungsrechte .ja = .besteht ∧ eroeffnungDerErklaerungsrechte .nein = .nichtGeregelt ∧ eroeffnungDerErklaerungsrechte .offen = .offen ∧
    befragungUmGruendeDerAbweichung .ja = .besteht ∧ befragungUmGruendeDerAbweichung .nein = .nichtGeregelt ∧ befragungUmGruendeDerAbweichung .offen = .offen ∧
    vorlesenOderVorfuehrenBefugt .ja .nein = .besteht ∧ vorlesenOderVorfuehrenBefugt .nein .ja = .besteht ∧
    vorlesenOderVorfuehrenBefugt .nein .nein = .nichtGeregelt ∧ vorlesenOderVorfuehrenBefugt .nein .offen = .offen ∧
    unterVerlesungsverbot .anfuehrungBeiDerVernehmungDesAngeklagten = .ausgeschlossen ∧ unterVerlesungsverbot .vorfuehrungImBeweisverfahren = .nichtGeregelt ∧
    nichtigkeitWegenVerletzung245 true = .ausgeschlossen ∧ nichtigkeitWegenVerletzung245 false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 245 Abs 1a. -/
theorem ansprueche_beispiele_245 :
    vernehmungUeberAnsprueche true = .besteht ∧ vernehmungUeberAnsprueche false = .nichtGeregelt ∧
    entscheidungUeberAnsprueche false = .ausgeschlossen ∧ entscheidungUeberAnsprueche true = .nichtGeregelt := by
  decide

/-- Beispiele zu § 245 Abs 2 und 3. -/
theorem besprechung_beispiele_245 :
    paragraph164Abs4Gilt .angeklagter .ausgeschlossen = .ausgeschlossen ∧ paragraph164Abs4Gilt .angeklagter .besteht = .besteht ∧
    paragraph164Abs4Gilt .zeuge .ausgeschlossen = .nichtGeregelt ∧ paragraph164Abs4Gilt .verteidiger .besteht = .nichtGeregelt ∧
    besprechungMitVerteidiger .allgemein false = .besteht ∧ besprechungMitVerteidiger .allgemein true = .ausgeschlossen ∧
    besprechungMitVerteidiger .beantwortungEinzelnerFragen false = .ausgeschlossen ∧ besprechungMitVerteidiger .beantwortungEinzelnerFragen true = .ausgeschlossen := by
  decide

/-- Brücke zu § 164 Abs 4 (`StPO.VernehmungBeschuldigter`): Die Ergebnisse der Prüfung nach § 164 Abs 4 gelten über § 245 Abs 2 für den Angeklagten, nicht für andere Rollen. Die Fragen, die eine nicht zugestandene Tatsache als zugestanden behandeln, sind danach auch in der Hauptverhandlung unzulässig; Vorhaltfragen ohne Erforderlichkeit zum Verständnis des Zusammenhangs ebenso. -/
theorem bruecke_164_abs4_245 :
    paragraph164Abs4Gilt .angeklagter (VernehmungBeschuldigter.frageAlsZugestandenBehandelt true) = .ausgeschlossen ∧
    paragraph164Abs4Gilt .angeklagter (VernehmungBeschuldigter.frageAlsZugestandenBehandelt false) = .nichtGeregelt ∧
    paragraph164Abs4Gilt .zeuge (VernehmungBeschuldigter.frageAlsZugestandenBehandelt true) = .nichtGeregelt ∧
    paragraph164Abs4Gilt .angeklagter (VernehmungBeschuldigter.vorhaltFrageNachAbs4 .nein) = .ausgeschlossen ∧
    paragraph164Abs4Gilt .angeklagter (VernehmungBeschuldigter.vorhaltFrageNachAbs4 .ja) = .nichtGeregelt ∧
    paragraph164Abs4Gilt .zeuge (VernehmungBeschuldigter.vorhaltFrageNachAbs4 .nein) = .nichtGeregelt := by
  decide

/-- Brücke zu RS0120768 (`StPO.Verfahrensgrundsaetze.schluesseAusSchweigen`) und RS0132356 (`StPO.VernehmungBeschuldigter.nachteilAusVerteidigungsverhalten`): Der Rechtssatz stützt das Recht zu schweigen auf § 245 Abs 2; die Ergebnisse gelten damit in der Hauptverhandlung für den Angeklagten (über die Verweisnorm), nicht für andere Rollen. -/
theorem bruecke_schweigen_245 :
    paragraph164Abs4Gilt .angeklagter (Verfahrensgrundsaetze.schluesseAusSchweigen true .ja) = .ausgeschlossen ∧
    paragraph164Abs4Gilt .angeklagter (VernehmungBeschuldigter.nachteilAusVerteidigungsverhalten .nein) = .ausgeschlossen ∧
    paragraph164Abs4Gilt .zeuge (VernehmungBeschuldigter.nachteilAusVerteidigungsverhalten .nein) = .nichtGeregelt := by
  decide

end AustrianLawLean.StPO.VernehmungAngeklagterHauptverhandlung
