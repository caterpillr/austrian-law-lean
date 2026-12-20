import AustrianLawLean.StPO.SchutzBerufsgeheimnisse
import AustrianLawLean.StPO.VerwahrungRechtsschutzDaten
import AustrianLawLean.StPO.Akteneinsicht

/-!
# Besondere Durchführungsbestimmungen, Rechtsschutzbeauftragter und Schadenersatz (§§ 145, 147, 148 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 145 (`NOR40202524`), § 147 (`NOR40202526`), § 148 (`NOR40202527`).

Das Modul rechnet, **wie die Ergebnisse der Ermittlungsmaßnahmen des 4. bis 6. Abschnitts zu verwahren, an das Gericht zu übermitteln und zu löschen sind** (§ 145 Abs 1), **wann Anordnungen und Ergebnisse zum Akt zu nehmen sind, wer bis zur Zustellung von der Einsicht ausgenommen werden kann und was unter Verschluss zu bleiben hat** (§ 145 Abs 2 und 3), **was der Rechtsschutzbeauftragte prüft, was ihm zu übermitteln ist, wann er Einspruch oder Beschwerde erheben kann und was er nach Beendigung der Maßnahme verlangen darf** (§ 147) und **wann der Bund für vermögensrechtliche Nachteile aus einer Überwachung nach § 136 Abs 1 Z 3 oder einem Datenabgleich haftet** (§ 148). Es schließt den Verweis von `StPO.SchutzBerufsgeheimnisse` und von `StPO.Datenabgleich` auf den Rechtsschutzbeauftragten und ergänzt das Gegenstück in `StPO.VerwahrungRechtsschutzDaten` (§ 115l), dessen Absätze 4 bis 6 mit § 147 Abs 3 und 4 gleich lauten (Brücken `rechtsmittel_wie_115l_abs4`, `einsicht_nach_beendigung_wie_115l_abs6`, `vernichtung_wie_115l_abs5`, `entscheidung_wie_115l_abs5`).

Zitate:
* **§ 145 StPO:**
  * § 145 Abs 1 Satz 1: „Sämtliche Ergebnisse einer der im 4. bis 6.“
  * § 145 Abs 1 Satz 2: „Abschnitt geregelten Ermittlungsmaßnahmen sind von der Staatsanwaltschaft zu verwahren und dem Gericht beim Einbringen der Anklage zu übermitteln.“
  * § 145 Abs 1 Satz 3: „Das Gericht hat diese Ergebnisse nach rechtskräftigem Abschluss des Verfahrens zu löschen, soweit sie nicht in einem anderen, bereits anhängigen Strafverfahren als Beweismittel Verwendung finden.“
  * § 145 Abs 1 Satz 4: „Gleiches gilt für die Staatsanwaltschaft im Fall der Einstellung des Verfahrens.“
  * § 145 Abs 2 Satz 1: „Anordnungen und Genehmigungen dieser Ermittlungsmaßnahmen (Abs. 1), ihre gerichtlichen Bewilligungen sowie in Bild- oder Schriftform übertragene Ergebnisse (§ 134 Z 5) sind zunächst getrennt aufzubewahren und erst dann zum Akt zu nehmen, wenn die betreffende Anordnung dem Beschuldigten gegenüber rechtskräftig geworden ist, spätestens jedoch beim Einbringen der Anklage.“
  * § 145 Abs 2 Satz 2: „Bis zur Zustellung der Anordnung an den Beschuldigten können sie von der Einsicht durch diesen sowie durch Privatbeteiligte und Opfer ausgenommen werden, wenn zu befürchten ist, dass andernfalls der Zweck der Ermittlungen oder die Persönlichkeitsrechte von Personen, die von diesen Ermittlungsmaßnahmen betroffen sind, gefährdet wären; im Übrigen gilt § 51 Abs. 2.“
  * § 145 Abs 3 Satz 1: „Solange in Bild- oder Schriftform übertragene Ergebnisse einer Ermittlungsmaßnahme in den Fällen der § 135 Abs. 2, 2a und 3 sowie § 136 Abs. 1 Z 2 und 3 nicht zum Akt genommen werden, sind sie samt den zugehörigen Anordnungen, gerichtlichen Bewilligungen und sonstigen Aktenstücken unter Verschluss aufzubewahren.“
  * § 145 Abs 3 Satz 2: „Näheres hat der Bundesminister für Justiz durch Verordnung zu bestimmen.“
* **§ 147 StPO:**
  * § 147 Abs 1 Satz 1: „Dem Rechtsschutzbeauftragten obliegt die Prüfung und Kontrolle der Anordnung, Genehmigung, Bewilligung und Durchführung“
  * § 147 Abs 1 Z 1: „einer verdeckten Ermittlung nach § 131 Abs. 2,“
  * § 147 Abs 1 Z 2: „des Abschlusses eines Scheingeschäfts nach § 132, wenn dieses von der Staatsanwaltschaft anzuordnen ist (§ 133 Abs. 1),“
  * § 147 Abs 1 Z 3: „einer optischen und akustischen Überwachung von Personen nach § 136 Abs. 1 Z 3,“
  * § 147 Abs 1 Z 4: „eines automationsunterstützten Datenabgleichs nach § 141 sowie“
  * § 147 Abs 1 Z 5: „einer Ermittlungsmaßnahme nach § 135 Abs. 1, 2, 2a und 3 sowie einer optischen und akustischen Überwachung von Personen nach § 136 Abs. 1 Z 2, die gegen eine Person gerichtet ist, die gemäß § 157 Abs. 1 Z 2 bis 4 berechtigt ist, die Aussage zu verweigern (§ 144 Abs. 3).“
  * § 147 Abs 2 Satz 1: „Beantragt die Staatsanwaltschaft die gerichtliche Bewilligung einer in Abs. 1 angeführten Ermittlungsmaßnahme, so hat sie dem Rechtsschutzbeauftragten zugleich eine Ausfertigung dieses Antrags samt einer Ablichtung der Anzeige und der maßgebenden Ermittlungsergebnisse zu übermitteln.“
  * § 147 Abs 2 Satz 2: „Gleiches gilt für Anordnungen und Genehmigungen der im Abs. 1 Z 1, 2 und 5 angeführten Ermittlungsmaßnahmen durch die Staatsanwaltschaft.“
  * § 147 Abs 2 Satz 3: „Im Fall des § 144 Abs. 3 hat die Staatsanwaltschaft zugleich um Ermächtigung zur Antragstellung zu ersuchen.“
  * § 147 Abs 2 Satz 4: „Eine Ermächtigung zu einem Antrag auf Bewilligung der Anordnung einer Überwachung von Nachrichten nach § 135 Abs. 3 oder Überwachung verschlüsselter Nachrichten nach § 135a … von ausschließlich der Berufsausübung gewidmeten Computersystemen oder nach § 136 Abs. 1 Z 3 in den ausschließlich der Berufsausübung gewidmeten Räumen einer der in § 157 Abs. 1 Z 2 bis 4 erwähnten Personen darf der Rechtsschutzbeauftragte nur erteilen, wenn besonders schwerwiegende Gründe vorliegen, die diesen Eingriff verhältnismäßig erscheinen lassen.“
  * § 147 Abs 3 Satz 1: „Die Anordnung und die Bewilligung der im Abs. 1 angeführten Ermittlungsmaßnahme hat die Staatsanwaltschaft samt Kopien aller Aktenstücke, die für die Beurteilung der Anordnungsgründe von Bedeutung sein können, unverzüglich dem Rechtsschutzbeauftragten zu übermitteln.“
  * § 147 Abs 3 Satz 2: „Diesem steht gegen eine Anordnung nach Abs. 1 Z 1 oder 2 Einspruch, gegen die Bewilligung einer Ermittlungsmaßnahme nach Abs. 1 Z 2a bis 5 Beschwerde zu; dieses Recht erlischt mit dem Ablauf der Rechtsmittelfrist des Beschuldigten.“
  * § 147 Abs 4 Satz 1: „Nach Beendigung der Ermittlungsmaßnahme ist dem Rechtsschutzbeauftragten Gelegenheit zu geben, die gesamten Ergebnisse einzusehen und anzuhören, bevor diese zum Akt genommen werden (§ 145 Abs. 2).“
  * § 147 Abs 4 Satz 2: „Er ist ferner berechtigt, die Vernichtung von Ergebnissen oder Teilen von ihnen (§ 139 Abs. 4) zu beantragen und sich von der ordnungsgemäßen Vernichtung dieser Ergebnisse zu überzeugen.“
  * § 147 Abs 4 Satz 3: „Das Gleiche gilt für die ordnungsgemäße Löschung von Daten, die in einen Datenabgleich einbezogen oder durch ihn gewonnen wurden.“
  * § 147 Abs 4 Satz 4: „Beabsichtigt die Staatsanwaltschaft, einem solchen Antrag des Rechtsschutzbeauftragten nicht nachzukommen, so hat sie unverzüglich die Entscheidung des Gerichts einzuholen.“
* **§ 148 StPO:**
  * § 148 Satz 1: „Der Bund haftet für vermögensrechtliche Nachteile, die durch die Durchführung einer Überwachung von Personen nach § 136 Abs. 1 Z 3 oder eines Datenabgleichs nach § 141 entstanden sind.“
  * § 148 Satz 2: „Der Ersatzanspruch ist ausgeschlossen, wenn der Geschädigte die Anordnung vorsätzlich herbeigeführt hat.“
  * § 148 Satz 3: „Weitergehende Ansprüche bleiben unberührt.“
  * § 148 Satz 4: „Auf das Verfahren ist das Amtshaftungsgesetz, BGBl. Nr. 20/1949, anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 145: 6 Treffer, § 147: 2 Treffer, § 148: 1 Treffer). Nicht abgefragt: VwGH und VfGH. Kein Rechtssatz betrifft den Wortlaut der heutigen §§ 145, 147 und 148: Sieben stammen aus der früheren Gliederung der StPO (vor 2008; Hausdurchsuchung, Telefonüberwachung, Beschlagnahme von Briefen) und nennen Bestimmungen, die heute andere Nummern haben, einer ist nur ein Hinweis.
Gelesen und nicht übernommen: RS0071437 (Beschlagnahme von Briefen auf dem Postweg nur bei Korrespondenz eines Beschuldigten; Sicherstellung, nicht Gegenstand der §§ 145 und 147), RS0121836 (Datenträger aus der Hausdurchsuchung, § 149c Abs 2 alt), RS0120335 (Ablesen von Daten aus einem beschlagnahmten Beweismittel, §§ 149a ff alt), RS0103873 (Hinweis auf eine Veröffentlichung zu Tagebüchern, NStZ 1994, 350; der Rechtssatz enthält nur diesen Hinweis), RS0097389 und RS0097399 (Hausdurchsuchung bei Rechtsanwälten, § 152 Abs 1 Z 2 alt), RS0058964 (Anhören von Ferngesprächen, § 17 FG alt), RS0097479 (§ 160 alt, Hauptverhandlung). Zu § 148 gibt es keinen Rechtssatz, der den Schadenersatz nach heutigem Wortlaut betrifft; zum Amtshaftungsgesetz siehe `AHG.Haftung`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sämtliche Ergebnisse … verwahren und übermitteln‘ und ‚soweit sie nicht … Verwendung finden‘ (§ 145 Abs 1):** Ob ein Ergebnis zu einer Maßnahme des 4. bis 6. Abschnitts gehört und ob es in einem anderen, bereits anhängigen Strafverfahren Verwendung findet, sind Eingaben (Tatsachen, je Ergebnis); ‚soweit‘ heißt, dass die Löschpflicht für jedes Ergebnis einzeln gerechnet wird.
* **‚Zunächst … erst dann … spätestens‘ (§ 145 Abs 2 Satz 1):** Das Modell liest ‚erst dann‘ als notwendige Bedingung des Zum-Akt-Nehmens (vor der Rechtskraft der Anordnung und vor der Anklage ausgeschlossen), ‚spätestens beim Einbringen der Anklage‘ als Pflicht ab diesem Zeitpunkt. Zwischen Rechtskraft der Anordnung und Anklage sagt der Text nur, dass das Zum-Akt-Nehmen dann zulässig ist, nicht dass es dann zu geschehen hat (‚nicht geregelt‘).
* **‚Im Übrigen gilt § 51 Abs. 2‘ (§ 145 Abs 2 Satz 2):** Das Modell wendet § 51 Abs 2 Satz 2 (`Akteneinsicht.beschraenkungZulaessig`) an, wenn die Ausnahme des Halbsatzes 1 nicht gilt (nach der Zustellung der Anordnung oder für andere Einsichtsberechtigte). Die Gefahrenausnahme (§ 51 Abs 2 Satz 1) und die Haftregel (Satz 3) stehen in `Akteneinsicht` und sind hier nicht erneut gerechnet; ob ‚im Übrigen‘ auch Verteidiger und andere Berechtigte vor der Zustellung erfasst, sagt der Text nicht.
* **‚In Bild- oder Schriftform übertragene Ergebnisse … samt den zugehörigen Anordnungen‘ (§ 145 Abs 3 Satz 1):** Das Modell rechnet den Verschluss für alle Aktenstücke der genannten Maßnahmen (§ 135 Abs 2, 2a und 3, § 136 Abs 1 Z 2 und 3); die Einordnung eines Stücks als Ergebnis, Anordnung oder Bewilligung ist nicht nötig, weil Satz 1 alle gleich behandelt.
* **‚Gegen eine Person gerichtet, die gemäß § 157 Abs. 1 Z 2 bis 4 berechtigt ist (§ 144 Abs. 3)‘ (§ 147 Abs 1 Z 5, Abs 2 Satz 3):** Der Verweis auf § 144 Abs 3 kann als Verweis auf den dringenden Tatverdacht der Person (Abs 3 Satz 1) oder auf die Ermächtigung (Abs 3 Satz 2) gelesen werden; das Modell rechnet den Wortlaut (Z 5: jede Maßnahme der genannten Art gegen die Person; Abs 2 Satz 3: Ermächtigung nur ‚im Fall des § 144 Abs 3‘, also bei dringendem Tatverdacht, `ermaechtigungErsuchen`). Geistliche (§ 155 Abs 1 Z 1) nennt Z 5 nicht, § 144 Abs 3 Satz 2 aber auch für sie.
* **‚Z 2a bis 5‘ (§ 147 Abs 3 Satz 2):** Z 2a kommt im Text nicht vor (Anmerkung: tritt mit Ablauf des 31. 3. 2025 außer Kraft); das Modell rechnet Beschwerde nur für Z 3 bis 5.
* **‚Rechtsmittelfrist des Beschuldigten‘ (§ 147 Abs 3 Satz 2):** Wie bei § 115l Abs 4 führt das Ergebnis beide Enden (rechnerisch und nach § 84 Abs 1 Z 5 verschoben), weil der Text nicht sagt, ob das Recht des Rechtsschutzbeauftragten mit dem verschobenen Ende erlischt.
* **‚Nach Beendigung … Gelegenheit … bevor diese zum Akt genommen werden‘ (§ 147 Abs 4 Satz 1):** Die Gelegenheit ist Voraussetzung des Zum-Akt-Nehmens (‚bevor‘, `aktenaufnahmeNachGelegenheit`); ihr Fehlen schließt das Zum-Akt-Nehmen aus, ihr Vorliegen sagt für sich nichts.
* **‚Der Geschädigte die Anordnung vorsätzlich herbeigeführt hat‘ (§ 148 Satz 2) und ‚weitergehende Ansprüche‘ (Satz 3):** Vorsatz und Kausalität sind Wertungen als Eingaben (offen bleibt offen). Satz 2 schließt nach seinem Wortlaut ‚der Ersatzanspruch‘ aus, also den nach Satz 1; weitergehende Ansprüche bleiben unberührt (Satz 3) und werden vom Ausschluss nicht erfasst (`ersatzanspruch`).
* **Anmerkungen zum Außerkrafttreten (§ 145 Abs 3 Satz 3, § 147 Abs 1 Z 2, Abs 2 Satz 4, Abs 3 Satz 3, Abs 4 Satz 4):** Sie regeln kein Verhalten; sie sind nicht gedeutet. Der Satz in § 147 Abs 2 Satz 4 nennt neben § 135 Abs 3 auch § 135a; das Modell rechnet den Wortlaut (`Ermaechtigungsmassnahme`).

## Befunde

* **Verwahrung (`ergebnisse_verwahrung_beispiele`):** Die Staatsanwaltschaft verwahrt die Ergebnisse und übermittelt sie dem Gericht mit der Anklage; nach rechtskräftigem Abschluss löscht sie das Gericht, bei Einstellung die Staatsanwaltschaft, außer in einem anderen anhängigen Verfahren werden sie als Beweismittel verwendet.
* **Akt und Einsicht (`akt_beispiele`, `einsicht_ausnahme_beispiele`, `beschraenkung_im_uebrigen_wie_51_abs2`, `zum_akt_braucht_beides`):** Anordnungen, Bewilligungen und übertragene Ergebnisse sind bis zur Rechtskraft der Anordnung oder zur Anklage getrennt aufzubewahren; bis zur Zustellung können Beschuldigter, Privatbeteiligte und Opfer von der Einsicht ausgenommen werden, wenn der Zweck oder Persönlichkeitsrechte gefährdet sind; danach gilt § 51 Abs 2 (Brücke).
* **Verschluss (`verschluss_beispiele_145`):** Die genannten Maßnahmen verlangen Verschluss, solange nichts zum Akt genommen wird.
* **Aufgabe und Übermittlung (`kontrolle_beispiele`, `uebermittlung_beispiele_145`):** Die Aufgaben nach Z 1 bis 5, die Übermittlungspflichten bei Antrag und Anordnung, das Ersuchen um Ermächtigung bei dringendem Tatverdacht (Brücke zu `SchutzBerufsgeheimnisse.ermaechtigungErforderlich`) und die Voraussetzungen der Ermächtigung bei Berufsräumen (`ermaechtigung_wie_115l_abs1_satz4`).
* **Rechtsmittel (`rechtsmittel_beispiele_145`, `rechtsmittel_wie_115l_abs4`):** Einspruch gegen Anordnungen nach Z 1 und 2, Beschwerde gegen Bewilligungen nach Z 3 bis 5; erlischt mit dem Ende der Frist des Beschuldigten (beide Enden).
* **Nach der Maßnahme (`nach_massnahme_beispiele`, `einsicht_nach_beendigung_wie_115l_abs6`, `vernichtung_wie_115l_abs5`, `entscheidung_wie_115l_abs5`):** Gelegenheit zur Einsicht und Anhörung, Antrag auf Vernichtung, Überzeugung von Vernichtung und Löschung, Entscheidung des Gerichts bei Nichtentsprechen.
* **Schadenersatz (`schadenersatz_beispiele_145`):** Der Bund haftet für vermögensrechtliche Nachteile aus der Überwachung nach § 136 Abs 1 Z 3 und aus dem Datenabgleich, nicht bei vorsätzlichem Herbeiführen der Anordnung; weitergehende Ansprüche bleiben unberührt; Verfahren nach dem Amtshaftungsgesetz.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Wer die Ermächtigung erteilt, wie das Amtshaftungsverfahren abläuft (`AHG.Haftung`) und wie die Ergebnisse gelöscht werden (§ 115i Abs 5, `AufbereitungAuswertungDaten`), liegt außerhalb des Moduls.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 60 Mutanten, 40 gültig, 40 getötet, 0 überlebt, 20 ungültig. Kein Überlebender. Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke): `rechtsmittel_beispiele_145`, `rechtsmittel_wie_115l_abs4`, `vernichtung_wie_115l_abs5`, `ermaechtigung_ersuchen_und_144`.

## Nicht modelliert

Alle Stellen außer den folgenden sind einer Definition oder einem Satz zugeordnet (`@key`):

* @nicht-modelliert p145/abs3/satz2: Delegation an den Bundesminister für Justiz („Näheres … durch Verordnung“); der Text nennt keine Rechenregel, die Verordnung ist nicht Gegenstand des Moduls.
* @nicht-modelliert p145/abs3/satz3: Anmerkung zum Außerkrafttreten (Abs 4 tritt mit Ablauf des 31. 3. 2025 außer Kraft), kein Norminhalt.
* @nicht-modelliert p147/abs3/satz3: Anmerkung zum Außerkrafttreten (Abs 3a tritt mit Ablauf des 31. 3. 2025 außer Kraft), kein Norminhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 145, 147, 148 StPO | `ergebnisse_verwahrung_beispiele`, `akt_beispiele`, `einsicht_ausnahme_beispiele`, `beschraenkung_im_uebrigen_wie_51_abs2`, `zum_akt_braucht_beides`, `verschluss_beispiele_145`, `kontrolle_beispiele`, `uebermittlung_beispiele_145`, `rechtsmittel_beispiele_145`, `nach_massnahme_beispiele`, `schadenersatz_beispiele_145`, `rechtsmittel_wie_115l_abs4`, `einsicht_nach_beendigung_wie_115l_abs6`, `vernichtung_wie_115l_abs5`, `entscheidung_wie_115l_abs5`, `ermaechtigung_ersuchen_und_144`, `ermaechtigung_wie_115l_abs1_satz4`

namespace AustrianLawLean.StPO.UeberwachungDurchfuehrungSchadenersatz

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SchutzBerufsgeheimnisse (Massnahme)
open AustrianLawLean.StPO.VerwahrungRechtsschutzDaten (Schutzperson Rechtsmittel)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 145: Verwahrung, Akt, Verschluss -/

/-- § 145 Abs 1 Satz 1 und 2 (erster Teil): Sämtliche Ergebnisse einer der im 4. bis 6. Abschnitt geregelten Ermittlungsmaßnahmen sind von der Staatsanwaltschaft zu verwahren; für andere Ergebnisse sagt die Bestimmung nichts.
    * @key p145/abs1/satz1
    * @key p145/abs1/satz2 -/
def verwahrungDurch (ergebnisEinerMassnahmeDes4Bis6Abschnitts : Bool) : Option Stelle :=
  if ergebnisEinerMassnahmeDes4Bis6Abschnitts then some .staatsanwaltschaft else none

/-- § 145 Abs 1 Satz 2 (zweiter Teil): Die Ergebnisse sind dem Gericht beim Einbringen der Anklage zu übermitteln (`besteht`); vorher sagt der Satz nichts (`nichtGeregelt`).
    * @key p145/abs1/satz2 -/
def uebermittlungAnGericht (ergebnisEinerMassnahmeDes4Bis6Abschnitts anklageEingebracht : Bool) : Ausgang :=
  if ergebnisEinerMassnahmeDes4Bis6Abschnitts && anklageEingebracht then .besteht else .nichtGeregelt

/-- Der Anlass der Löschung (§ 145 Abs 1 Satz 3 und 4): rechtskräftiger Abschluss des Verfahrens, Einstellung des Verfahrens oder ein anderer Anlass. -/
inductive Loeschanlass where
  | rechtskraeftigerAbschluss
  | einstellung
  | anderer
  deriving DecidableEq, Repr

/-- § 145 Abs 1 Satz 3 und 4: Wer die Ergebnisse löscht: das Gericht nach rechtskräftigem Abschluss des Verfahrens, die Staatsanwaltschaft im Fall der Einstellung; bei einem anderen Anlass sagt die Bestimmung nichts (`none`).
    * @key p145/abs1/satz3
    * @key p145/abs1/satz4 -/
def loeschendeStelle : Loeschanlass → Option Stelle
  | .rechtskraeftigerAbschluss => some .gericht
  | .einstellung => some .staatsanwaltschaft
  | .anderer => none

/-- § 145 Abs 1 Satz 3 und 4: Die Löschpflicht besteht nach rechtskräftigem Abschluss oder Einstellung, soweit die Ergebnisse nicht in einem anderen, bereits anhängigen Strafverfahren als Beweismittel Verwendung finden (dann `ausgeschlossen`); bei einem anderen Anlass sagt die Bestimmung nichts (`nichtGeregelt`).
    * @key p145/abs1/satz3
    * @key p145/abs1/satz4 -/
def loeschungspflicht (a : Loeschanlass) (verwendungAlsBeweismittelInAnderemAnhaengigenVerfahren : Bool) : Ausgang :=
  match a with
  | .anderer => .nichtGeregelt
  | _ => if verwendungAlsBeweismittelInAnderemAnhaengigenVerfahren then .ausgeschlossen else .besteht

/-- Welche Unterlagen Abs 2 Satz 1 meint: Anordnungen und Genehmigungen, gerichtliche Bewilligungen, in Bild- oder Schriftform übertragene Ergebnisse (§ 134 Z 5); alle anderen sind ‚sonstige‘. -/
inductive Unterlage where
  | anordnungOderGenehmigung
  | gerichtlicheBewilligung
  | uebertragenesErgebnis
  | sonstige
  deriving DecidableEq, Repr

/-- § 145 Abs 2 Satz 1 (‚zunächst getrennt aufzubewahren‘): Die genannten Unterlagen sind getrennt aufzubewahren (`besteht`), solange die Anordnung dem Beschuldigten gegenüber nicht rechtskräftig geworden und die Anklage nicht eingebracht ist; danach und für sonstige Unterlagen sagt der Satz nichts (`nichtGeregelt`).
    * @key p145/abs2/satz1 -/
def getrennteAufbewahrung (u : Unterlage) (anordnungRechtskraeftig anklageEingebracht : Bool) : Ausgang :=
  match u with
  | .sonstige => .nichtGeregelt
  | _ => if !anordnungRechtskraeftig && !anklageEingebracht then .besteht else .nichtGeregelt

/-- § 145 Abs 2 Satz 1 (‚erst dann zum Akt zu nehmen … spätestens jedoch beim Einbringen der Anklage‘): Vor der Rechtskraft der Anordnung und vor der Anklage ist das Zum-Akt-Nehmen ausgeschlossen (‚erst dann‘); mit dem Einbringen der Anklage besteht die Pflicht (‚spätestens‘); dazwischen (Anordnung rechtskräftig, keine Anklage) sagt der Text nur, dass es zulässig ist (`nichtGeregelt`).
    * @key p145/abs2/satz1 -/
def zumAktNehmen (u : Unterlage) (anordnungRechtskraeftig anklageEingebracht : Bool) : Ausgang :=
  match u with
  | .sonstige => .nichtGeregelt
  | _ => if anklageEingebracht then .besteht else if anordnungRechtskraeftig then .nichtGeregelt else .ausgeschlossen

/-- Die Personen, die nach Abs 2 Satz 2 von der Einsicht ausgenommen werden können: der Beschuldigte, Privatbeteiligte und Opfer; für andere sagt der Halbsatz nichts. -/
inductive Einsichtsberechtigter where
  | beschuldigter
  | privatbeteiligter
  | opfer
  | andere
  deriving DecidableEq, Repr

/-- § 145 Abs 2 Satz 2: Bis zur Zustellung der Anordnung an den Beschuldigten können die Unterlagen von der Einsicht durch ihn sowie durch Privatbeteiligte und Opfer ausgenommen werden, wenn zu befürchten ist, dass andernfalls der Zweck der Ermittlungen oder die Persönlichkeitsrechte der betroffenen Personen gefährdet wären (hinreichende Bedingung der Befugnis, `besteht`; keine der beiden Befürchtungen `nein` ergibt `nichtGeregelt`, keine Aussage über ein Verbot). Danach und für andere Einsichtsberechtigte gilt ‚im Übrigen‘ § 51 Abs 2: Hier ist § 51 Abs 2 Satz 2 gerechnet (`Akteneinsicht.beschraenkungZulaessig`: nur vor Beendigung des Ermittlungsverfahrens und nur bei Gefährdung des Zwecks); Satz 1 und 3 des § 51 Abs 2 stehen in `Akteneinsicht`.
    * @key p145/abs2/satz2 -/
def einsichtBeschraenkung (e : Einsichtsberechtigter) (anordnungDemBeschuldigtenZugestellt ermittlungsverfahrenBeendet : Bool) (zweckGefaehrdet persoenlichkeitsrechteGefaehrdet : Wertung) : Ausgang :=
  match e with
  | .andere => AustrianLawLean.StPO.Akteneinsicht.beschraenkungZulaessig ermittlungsverfahrenBeendet zweckGefaehrdet
  | _ =>
      if anordnungDemBeschuldigtenZugestellt then AustrianLawLean.StPO.Akteneinsicht.beschraenkungZulaessig ermittlungsverfahrenBeendet zweckGefaehrdet
      else vonWertungHinreichend (Wertung.oder zweckGefaehrdet persoenlichkeitsrechteGefaehrdet)

/-- § 145 Abs 3 Satz 1: Solange in Bild- oder Schriftform übertragene Ergebnisse einer Ermittlungsmaßnahme nach § 135 Abs 2, 2a und 3 oder § 136 Abs 1 Z 2 und 3 nicht zum Akt genommen werden, sind sie samt den Anordnungen, Bewilligungen und sonstigen Aktenstücken unter Verschluss aufzubewahren (`besteht`); für andere Maßnahmen (auch § 135 Abs 1) und nach der Aktenaufnahme sagt der Satz nichts (`nichtGeregelt`).
    * @key p145/abs3/satz1 -/
def unterVerschluss (m : Massnahme) (zumAktGenommen : Bool) : Ausgang :=
  match m with
  | .paragraph135Abs2 | .paragraph135Abs2a | .paragraph135Abs3 | .paragraph136Abs1Z2 | .paragraph136Abs1Z3 =>
      if zumAktGenommen then .nichtGeregelt else .besteht
  | .paragraph135Abs1 | .andere => .nichtGeregelt

/-! ## § 147: Rechtsschutzbeauftragter -/

/-- Die Gegenstände der Prüfung und Kontrolle (Abs 1 Z 1 bis 5): verdeckte Ermittlung nach § 131 Abs 2, Scheingeschäft nach § 132 (Anordnung durch die Staatsanwaltschaft), optische und akustische Überwachung von Personen nach § 136 Abs 1 Z 3, Datenabgleich nach § 141, Maßnahme nach § 135 Abs 1, 2, 2a, 3 oder § 136 Abs 1 Z 2 gegen eine berechtigte Person nach § 157 Abs 1 Z 2 bis 4; alles andere ist ‚andere‘. -/
inductive Kontrollgegenstand where
  | verdeckteErmittlung131Abs2
  | scheingeschaeft132
  | ueberwachung136Abs1Z3
  | datenabgleich141
  | massnahmeGegenGeheimnistraeger
  | andere
  deriving DecidableEq, Repr

/-- § 147 Abs 1 Z 5: Eine Ermittlungsmaßnahme nach § 135 Abs 1, 2, 2a und 3 oder § 136 Abs 1 Z 2 ist Gegenstand der Kontrolle, wenn sie gegen eine Person gerichtet ist, die nach § 157 Abs 1 Z 2 bis 4 berechtigt ist, die Aussage zu verweigern; § 136 Abs 1 Z 3 ist Z 3, alle anderen Maßnahmen und Personen (auch Geistliche, § 155 Abs 1 Z 1) sind ‚andere‘.
    * @key p147/abs1/z3
    * @key p147/abs1/z5 -/
def kontrollgegenstandDer (m : Massnahme) (p : Schutzperson) : Kontrollgegenstand :=
  match m with
  | .paragraph136Abs1Z3 => .ueberwachung136Abs1Z3
  | .andere => .andere
  | _ =>
      match p with
      | .aussageverweigerungParagraph157Abs1Z2 | .aussageverweigerungParagraph157Abs1Z3 | .aussageverweigerungParagraph157Abs1Z4 => .massnahmeGegenGeheimnistraeger
      | .zeugnisverbotParagraph155Abs1Z1 | .keine => .andere

/-- § 147 Abs 1 Satz 1, Z 1, Z 2 und Z 4: Dem Rechtsschutzbeauftragten obliegt die Prüfung und Kontrolle der Anordnung, Genehmigung, Bewilligung und Durchführung der verdeckten Ermittlung (§ 131 Abs 2), des Scheingeschäfts (§ 132, wenn es von der Staatsanwaltschaft anzuordnen ist), der Überwachung nach § 136 Abs 1 Z 3, des Datenabgleichs nach § 141 und der Maßnahmen gegen Geheimnisträger (`besteht`); alles andere ist nicht geregelt.
    * @key p147/abs1/satz1
    * @key p147/abs1/z1
    * @key p147/abs1/z2
    * @key p147/abs1/z4 -/
def kontrollaufgabe : Kontrollgegenstand → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- § 147 Abs 2 Satz 1: Beantragt die Staatsanwaltschaft die gerichtliche Bewilligung einer in Abs 1 angeführten Maßnahme, hat sie dem Rechtsschutzbeauftragten zugleich eine Ausfertigung des Antrags samt Ablichtung der Anzeige und der maßgebenden Ermittlungsergebnisse zu übermitteln (`besteht`); sonst nichts.
    * @key p147/abs2/satz1 -/
def uebermittlungMitAntrag (g : Kontrollgegenstand) (antragAufBewilligungGestellt : Bool) : Ausgang :=
  if antragAufBewilligungGestellt then kontrollaufgabe g else .nichtGeregelt

/-- § 147 Abs 2 Satz 2: Gleiches gilt für Anordnungen und Genehmigungen der Maßnahmen nach Abs 1 Z 1, 2 und 5 durch die Staatsanwaltschaft (`besteht`); für Z 3 und Z 4 sagt der Satz nichts, ebenso nicht, wenn die Anordnung nicht von der Staatsanwaltschaft ausgeht.
    * @key p147/abs2/satz2 -/
def uebermittlungBeiAnordnung (g : Kontrollgegenstand) (anordnungOderGenehmigungDurchStaatsanwaltschaft : Bool) : Ausgang :=
  match g with
  | .verdeckteErmittlung131Abs2 | .scheingeschaeft132 | .massnahmeGegenGeheimnistraeger =>
      if anordnungOderGenehmigungDurchStaatsanwaltschaft then .besteht else .nichtGeregelt
  | _ => .nichtGeregelt

/-- § 147 Abs 2 Satz 3: Im Fall des § 144 Abs 3 (die geschützte Person ist selbst der Tat dringend verdächtig und die Maßnahme eine nach § 144 Abs 3 Satz 2 genannte) hat die Staatsanwaltschaft zugleich um Ermächtigung zur Antragstellung zu ersuchen (`besteht`); ohne dringenden Tatverdacht und für andere Maßnahmen sagt der Satz nichts (`nichtGeregelt`, hinreichende Bedingung, kein Verbot des Ersuchens); ist der Tatverdacht offen, bleibt es `offen`.
    * @key p147/abs2/satz3 -/
def ermaechtigungErsuchen (m : Massnahme) (dringenderTatverdacht : Wertung) : Ausgang :=
  match m with
  | .andere => .nichtGeregelt
  | _ => vonWertungHinreichend dringenderTatverdacht

/-- Die Maßnahmen, für die § 147 Abs 2 Satz 4 besondere Gründe verlangt: Überwachung von Nachrichten nach § 135 Abs 3, Überwachung verschlüsselter Nachrichten nach § 135a (Computersysteme) oder optische und akustische Überwachung nach § 136 Abs 1 Z 3 (Räume). -/
inductive Ermaechtigungsmassnahme where
  | nachrichten135Abs3
  | verschluesselteNachrichten135a
  | raeume136Abs1Z3
  | andere
  deriving DecidableEq, Repr

/-- § 147 Abs 2 Satz 4: Eine Ermächtigung zu einem Antrag auf Bewilligung einer solchen Überwachung von ausschließlich der Berufsausübung gewidmeten Computersystemen oder Räumen einer Person nach § 157 Abs 1 Z 2 bis 4 darf der Rechtsschutzbeauftragte „nur“ erteilen, wenn besonders schwerwiegende Gründe vorliegen, die diesen Eingriff verhältnismäßig erscheinen lassen (notwendige Bedingung wie in § 115l Abs 1 Satz 4: `VerwahrungRechtsschutzDaten.ermaechtigungErteilbar`; fehlt eine Voraussetzung, ist die Erteilung ausgeschlossen, sonst sagt der Satz nichts).
    * @key p147/abs2/satz4 -/
def ermaechtigungNurBeiSchwerwiegendenGruenden (m : Ermaechtigungsmassnahme) (p : Schutzperson) (ausschliesslichDerBerufsausuebungGewidmet : Bool)
    (gruendeBesondersSchwerwiegend eingriffVerhaeltnismaessig : Wertung) : Ausgang :=
  match m with
  | .andere => .nichtGeregelt
  | _ =>
      match p with
      | .aussageverweigerungParagraph157Abs1Z2 | .aussageverweigerungParagraph157Abs1Z3 | .aussageverweigerungParagraph157Abs1Z4 =>
          if ausschliesslichDerBerufsausuebungGewidmet then
            AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.ermaechtigungErteilbar gruendeBesondersSchwerwiegend eingriffVerhaeltnismaessig
          else .nichtGeregelt
      | .zeugnisverbotParagraph155Abs1Z1 | .keine => .nichtGeregelt

/-- § 147 Abs 3 Satz 1: Die Anordnung und die Bewilligung der in Abs 1 angeführten Maßnahme hat die Staatsanwaltschaft samt Kopien aller für die Beurteilung der Anordnungsgründe bedeutsamen Aktenstücke unverzüglich dem Rechtsschutzbeauftragten zu übermitteln (`besteht`).
    * @key p147/abs3/satz1 -/
def uebermittlungDerAnordnung (g : Kontrollgegenstand) (anordnungOderBewilligungVorliegt : Bool) : Ausgang :=
  if anordnungOderBewilligungVorliegt then kontrollaufgabe g else .nichtGeregelt

/-- § 147 Abs 3 Satz 2: Welches Rechtsmittel dem Rechtsschutzbeauftragten zusteht: Einspruch gegen eine Anordnung nach Z 1 oder 2, Beschwerde gegen die Bewilligung nach Z 3 bis 5 (Z 2a kommt im Text nicht vor); für anderes sagt der Satz nichts.
    * @key p147/abs3/satz2 -/
def rechtsmittelDesRechtsschutzbeauftragten : Kontrollgegenstand → Rechtsmittel
  | .verdeckteErmittlung131Abs2 | .scheingeschaeft132 => .einspruchGegenAnordnungOderDurchfuehrung
  | .ueberwachung136Abs1Z3 | .datenabgleich141 | .massnahmeGegenGeheimnistraeger => .beschwerdeGegenBewilligung
  | .andere => .anderes

/-- § 147 Abs 3 Satz 2 (Ende): Dieses Recht erlischt mit dem Ablauf der Rechtsmittelfrist des Beschuldigten: `besteht` bis zum Fristende (gerechnet wie in § 115l Abs 4, `VerwahrungRechtsschutzDaten.rechtsmittelRechtErloschen`), danach `ausgeschlossen`, zwischen dem rechnerischen und dem nach § 84 Abs 1 Z 5 verschobenen Ende `offen`. `beginn` ist der Tag der Bekanntmachung der Bewilligung an den Beschuldigten (Beschwerde, 14 Tage) bzw. der Kenntnis des Beschuldigten (Einspruch, sechs Wochen).
    * @key p147/abs3/satz2 -/
def rechtsmittelRecht (k : Fristkalender) (g : Kontrollgegenstand) (beginn tagDerEinlegung : Tag) : Ausgang :=
  AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.rechtsmittelRechtErloschen k (rechtsmittelDesRechtsschutzbeauftragten g) beginn tagDerEinlegung

/-- § 147 Abs 4 Satz 1 (Gelegenheit): Nach Beendigung der Ermittlungsmaßnahme ist dem Rechtsschutzbeauftragten Gelegenheit zu geben, die gesamten Ergebnisse einzusehen und angehört zu werden (`besteht`); vorher und für andere Gegenstände sagt der Satz nichts.
    * @key p147/abs4/satz1 -/
def einsichtUndAnhoerung (g : Kontrollgegenstand) (massnahmeBeendet : Bool) : Ausgang :=
  if massnahmeBeendet then kontrollaufgabe g else .nichtGeregelt

/-- § 147 Abs 4 Satz 1 (‚bevor diese zum Akt genommen werden‘): Die Gelegenheit ist Voraussetzung des Zum-Akt-Nehmens (§ 145 Abs 2): Fehlt sie, ist es ausgeschlossen; ist sie gegeben, sagt der Satz nichts (`nichtGeregelt`).
    * @key p147/abs4/satz1 -/
def aktenaufnahmeNachGelegenheit (g : Kontrollgegenstand) (gelegenheitGegeben : Bool) : Ausgang :=
  match g with
  | .andere => .nichtGeregelt
  | _ => if gelegenheitGegeben then .nichtGeregelt else .ausgeschlossen

/-- § 147 Abs 4 Satz 2 (Antrag): Der Rechtsschutzbeauftragte ist berechtigt, die Vernichtung von Ergebnissen oder Teilen von ihnen (§ 139 Abs 4) zu beantragen (`besteht`).
    * @key p147/abs4/satz2 -/
def antragAufVernichtung (g : Kontrollgegenstand) : Ausgang := kontrollaufgabe g

/-- § 147 Abs 4 Satz 2 (Überzeugung): Er ist ferner berechtigt, sich von der ordnungsgemäßen Vernichtung dieser Ergebnisse zu überzeugen (`besteht`).
    * @key p147/abs4/satz2 -/
def ueberzeugungVonVernichtung (g : Kontrollgegenstand) : Ausgang := kontrollaufgabe g

/-- § 147 Abs 4 Satz 3: Das Gleiche gilt für die ordnungsgemäße Löschung von Daten, die in einen Datenabgleich einbezogen oder durch ihn gewonnen wurden: Das Überzeugungsrecht besteht beim Datenabgleich (`besteht`), bei anderen Gegenständen sagt der Satz nichts.
    * @key p147/abs4/satz3 -/
def ueberzeugungVonLoeschungDatenabgleich : Kontrollgegenstand → Ausgang
  | .datenabgleich141 => .besteht
  | _ => .nichtGeregelt

/-- § 147 Abs 4 Satz 4: Beabsichtigt die Staatsanwaltschaft, einem Antrag nicht nachzukommen, hat sie unverzüglich die Entscheidung des Gerichts einzuholen (`besteht`); sonst nichts.
    * @key p147/abs4/satz4 -/
def entscheidungDesGerichts (beabsichtigtNichtNachzukommen : Bool) : Ausgang :=
  if beabsichtigtNichtNachzukommen then .besteht else .nichtGeregelt

/-! ## § 148: Schadenersatz -/

/-- Anlass der Haftung nach § 148 Satz 1: Durchführung einer Überwachung nach § 136 Abs 1 Z 3 oder eines Datenabgleichs nach § 141; alles andere ist ‚anderer‘. -/
inductive Haftungsanlass where
  | ueberwachung136Abs1Z3
  | datenabgleich141
  | anderer
  deriving DecidableEq, Repr

/-- Ob der Anspruch der nach Satz 1 oder ein weitergehender (Satz 3) ist. -/
inductive Anspruchsgrund where
  | nachSatz1
  | weitergehend
  deriving DecidableEq, Repr

/-- § 148 Satz 1 und 2: Der Bund haftet für vermögensrechtliche Nachteile, die durch die Durchführung einer Überwachung nach § 136 Abs 1 Z 3 oder eines Datenabgleichs entstanden sind (`besteht`); der Ersatzanspruch ist ausgeschlossen, wenn der Geschädigte die Anordnung vorsätzlich herbeigeführt hat. Ohne Nachteil durch die Durchführung gibt es nichts zu ersetzen (`nichtGeregelt`). Ist der Nachteil offen, ist es auch das Ergebnis, sobald es auf Satz 1 oder 2 ankommt. Weitergehende Ansprüche (Satz 3) bleiben unberührt: Der Ausschluss erfasst sie nicht, und ob sie bestehen, regeln andere Vorschriften (`nichtGeregelt`).
    * @key p148/t1/satz1
    * @key p148/t1/satz2
    * @key p148/t1/satz3 -/
def ersatzanspruch (a : Haftungsanlass) (g : Anspruchsgrund) (nachteilDurchDurchfuehrung vorsaetzlichHerbeigefuehrt : Wertung) : Ausgang :=
  match g with
  | .weitergehend => .nichtGeregelt
  | .nachSatz1 =>
      match a with
      | .anderer => .nichtGeregelt
      | _ =>
          match nachteilDurchDurchfuehrung with
          | .nein => .nichtGeregelt
          | .ja => (match vorsaetzlichHerbeigefuehrt with | .ja => .ausgeschlossen | .nein => .besteht | .offen => .offen)
          | .offen => .offen

/-- Das auf den Anspruch anzuwendende Verfahrensrecht. -/
inductive Verfahrensrecht where
  | amtshaftungsgesetz
  deriving DecidableEq, Repr

/-- § 148 Satz 4: Auf das Verfahren ist das Amtshaftungsgesetz, BGBl. Nr. 20/1949, anzuwenden: für den Anspruch nach Satz 1; für weitergehende Ansprüche sagt der Satz nichts (`none`). Die Rechenregeln des Amtshaftungsgesetzes stehen in `AHG.Haftung`.
    * @key p148/t1/satz4 -/
def verfahren : Anspruchsgrund → Option Verfahrensrecht
  | .nachSatz1 => some .amtshaftungsgesetz
  | .weitergehend => none

/-! ## Sätze -/

/-- Beispiele zu § 145 Abs 1: Die Staatsanwaltschaft verwahrt, das Gericht erhält die Ergebnisse mit der Anklage; nach Rechtskraft löscht das Gericht, bei Einstellung die Staatsanwaltschaft; die Verwendung in einem anderen anhängigen Verfahren nimmt die Pflicht. -/
theorem ergebnisse_verwahrung_beispiele :
    verwahrungDurch true = some .staatsanwaltschaft ∧ verwahrungDurch false = none ∧
    uebermittlungAnGericht true true = .besteht ∧ uebermittlungAnGericht true false = .nichtGeregelt ∧ uebermittlungAnGericht false true = .nichtGeregelt ∧
    loeschendeStelle .rechtskraeftigerAbschluss = some .gericht ∧ loeschendeStelle .einstellung = some .staatsanwaltschaft ∧ loeschendeStelle .anderer = none ∧
    loeschungspflicht .rechtskraeftigerAbschluss false = .besteht ∧ loeschungspflicht .einstellung false = .besteht ∧
    loeschungspflicht .rechtskraeftigerAbschluss true = .ausgeschlossen ∧ loeschungspflicht .einstellung true = .ausgeschlossen ∧
    loeschungspflicht .anderer false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 145 Abs 2 Satz 1: Bis zur Rechtskraft der Anordnung oder zur Anklage getrennt aufbewahren; Zum-Akt-Nehmen erst nach Rechtskraft oder Anklage (ausgeschlossen davor), mit der Anklage Pflicht. -/
theorem akt_beispiele :
    getrennteAufbewahrung .anordnungOderGenehmigung false false = .besteht ∧ getrennteAufbewahrung .gerichtlicheBewilligung false false = .besteht ∧
    getrennteAufbewahrung .uebertragenesErgebnis true false = .nichtGeregelt ∧ getrennteAufbewahrung .uebertragenesErgebnis false true = .nichtGeregelt ∧
    getrennteAufbewahrung .sonstige false false = .nichtGeregelt ∧
    zumAktNehmen .anordnungOderGenehmigung false false = .ausgeschlossen ∧ zumAktNehmen .anordnungOderGenehmigung true false = .nichtGeregelt ∧
    zumAktNehmen .anordnungOderGenehmigung false true = .besteht ∧ zumAktNehmen .uebertragenesErgebnis true true = .besteht ∧
    zumAktNehmen .sonstige false false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 145 Abs 2 Satz 2: Bis zur Zustellung kann der Beschuldigte, bei Gefährdung des Zwecks oder der Persönlichkeitsrechte, von der Einsicht ausgenommen werden; nach der Zustellung und für andere gilt § 51 Abs 2 Satz 2 (nur vor Beendigung des Ermittlungsverfahrens und nur bei Zweckgefährdung). -/
theorem einsicht_ausnahme_beispiele :
    einsichtBeschraenkung .beschuldigter false false .ja .nein = .besteht ∧ einsichtBeschraenkung .opfer false false .nein .ja = .besteht ∧
    einsichtBeschraenkung .privatbeteiligter false false .nein .nein = .nichtGeregelt ∧ einsichtBeschraenkung .beschuldigter false false .offen .nein = .offen ∧
    einsichtBeschraenkung .beschuldigter true false .nein .ja = .ausgeschlossen ∧ einsichtBeschraenkung .beschuldigter true false .ja .ja = .nichtGeregelt ∧
    einsichtBeschraenkung .beschuldigter true true .ja .ja = .ausgeschlossen ∧ einsichtBeschraenkung .andere false false .ja .ja = .nichtGeregelt ∧
    einsichtBeschraenkung .andere false false .nein .ja = .ausgeschlossen := by
  decide

/-- Brücke zu § 51 Abs 2 Satz 2 (`Akteneinsicht.beschraenkungZulaessig`): ‚Im Übrigen gilt § 51 Abs. 2‘ heißt hier: Nach der Zustellung und für andere Einsichtsberechtigte hängt die Beschränkung nur von der Beendigung des Ermittlungsverfahrens und der Zweckgefährdung ab, nicht von den Persönlichkeitsrechten. -/
theorem beschraenkung_im_uebrigen_wie_51_abs2 (e : Einsichtsberechtigter) (b : Bool) (z p : Wertung) :
    einsichtBeschraenkung e true b z p = AustrianLawLean.StPO.Akteneinsicht.beschraenkungZulaessig b z := by
  cases e <;> simp [einsichtBeschraenkung]

/-- Die Voraussetzungen des Zum-Akt-Nehmens aus § 145 Abs 2 und § 147 Abs 4 gelten nebeneinander: Ist die Anordnung rechtskräftig, aber dem Rechtsschutzbeauftragten die Gelegenheit nicht gegeben, bleibt das Zum-Akt-Nehmen nach § 147 Abs 4 ausgeschlossen, obwohl § 145 Abs 2 es erlaubt. -/
theorem zum_akt_braucht_beides :
    zumAktNehmen .anordnungOderGenehmigung true false = .nichtGeregelt ∧
    aktenaufnahmeNachGelegenheit .datenabgleich141 false = .ausgeschlossen ∧
    aktenaufnahmeNachGelegenheit .datenabgleich141 true = .nichtGeregelt ∧ aktenaufnahmeNachGelegenheit .andere false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 145 Abs 3 Satz 1: Verschluss für die Maßnahmen nach § 135 Abs 2, 2a, 3 und § 136 Abs 1 Z 2 und 3, bis zum Akt; nicht für § 135 Abs 1. -/
theorem verschluss_beispiele_145 :
    unterVerschluss .paragraph135Abs2 false = .besteht ∧ unterVerschluss .paragraph135Abs2a false = .besteht ∧ unterVerschluss .paragraph135Abs3 false = .besteht ∧
    unterVerschluss .paragraph136Abs1Z2 false = .besteht ∧ unterVerschluss .paragraph136Abs1Z3 false = .besteht ∧
    unterVerschluss .paragraph136Abs1Z3 true = .nichtGeregelt ∧ unterVerschluss .paragraph135Abs1 false = .nichtGeregelt ∧ unterVerschluss .andere false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 147 Abs 1: Die Aufgabe nach Z 1 bis 5; die Einordnung der Maßnahmen gegen Geheimnisträger (Z 5) und der Überwachung nach Z 3; Geistliche und andere Personen sind nicht Z 5. -/
theorem kontrolle_beispiele :
    kontrollaufgabe .verdeckteErmittlung131Abs2 = .besteht ∧ kontrollaufgabe .scheingeschaeft132 = .besteht ∧ kontrollaufgabe .ueberwachung136Abs1Z3 = .besteht ∧
    kontrollaufgabe .datenabgleich141 = .besteht ∧ kontrollaufgabe .massnahmeGegenGeheimnistraeger = .besteht ∧ kontrollaufgabe .andere = .nichtGeregelt ∧
    kontrollgegenstandDer .paragraph135Abs1 .aussageverweigerungParagraph157Abs1Z2 = .massnahmeGegenGeheimnistraeger ∧
    kontrollgegenstandDer .paragraph135Abs3 .aussageverweigerungParagraph157Abs1Z4 = .massnahmeGegenGeheimnistraeger ∧
    kontrollgegenstandDer .paragraph136Abs1Z2 .aussageverweigerungParagraph157Abs1Z3 = .massnahmeGegenGeheimnistraeger ∧
    kontrollgegenstandDer .paragraph136Abs1Z3 .keine = .ueberwachung136Abs1Z3 ∧
    kontrollgegenstandDer .paragraph135Abs1 .keine = .andere ∧ kontrollgegenstandDer .paragraph135Abs1 .zeugnisverbotParagraph155Abs1Z1 = .andere ∧
    kontrollgegenstandDer .andere .aussageverweigerungParagraph157Abs1Z2 = .andere := by
  decide

/-- Beispiele zu § 147 Abs 2 und 3 Satz 1: Übermittlung mit dem Antrag, bei Anordnung der Z 1, 2 und 5, das Ersuchen um Ermächtigung nur bei dringendem Tatverdacht und die Voraussetzungen der Ermächtigung bei Berufsräumen (nur wenn ausschließlich der Berufsausübung gewidmet). -/
theorem uebermittlung_beispiele_145 :
    uebermittlungMitAntrag .datenabgleich141 true = .besteht ∧ uebermittlungMitAntrag .datenabgleich141 false = .nichtGeregelt ∧ uebermittlungMitAntrag .andere true = .nichtGeregelt ∧
    uebermittlungBeiAnordnung .verdeckteErmittlung131Abs2 true = .besteht ∧ uebermittlungBeiAnordnung .scheingeschaeft132 true = .besteht ∧
    uebermittlungBeiAnordnung .massnahmeGegenGeheimnistraeger true = .besteht ∧ uebermittlungBeiAnordnung .datenabgleich141 true = .nichtGeregelt ∧
    uebermittlungBeiAnordnung .ueberwachung136Abs1Z3 true = .nichtGeregelt ∧ uebermittlungBeiAnordnung .scheingeschaeft132 false = .nichtGeregelt ∧
    ermaechtigungErsuchen .paragraph135Abs1 .ja = .besteht ∧ ermaechtigungErsuchen .paragraph135Abs1 .nein = .nichtGeregelt ∧ ermaechtigungErsuchen .paragraph135Abs1 .offen = .offen ∧
    ermaechtigungErsuchen .andere .ja = .nichtGeregelt ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .raeume136Abs1Z3 .aussageverweigerungParagraph157Abs1Z3 true .ja .ja = .nichtGeregelt ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .raeume136Abs1Z3 .aussageverweigerungParagraph157Abs1Z3 true .nein .ja = .ausgeschlossen ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .nachrichten135Abs3 .aussageverweigerungParagraph157Abs1Z2 true .ja .nein = .ausgeschlossen ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .nachrichten135Abs3 .aussageverweigerungParagraph157Abs1Z2 false .nein .nein = .nichtGeregelt ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .verschluesselteNachrichten135a .aussageverweigerungParagraph157Abs1Z4 true .offen .ja = .offen ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .andere .aussageverweigerungParagraph157Abs1Z4 true .nein .nein = .nichtGeregelt ∧
    ermaechtigungNurBeiSchwerwiegendenGruenden .nachrichten135Abs3 .keine true .nein .nein = .nichtGeregelt ∧
    uebermittlungDerAnordnung .scheingeschaeft132 true = .besteht ∧ uebermittlungDerAnordnung .scheingeschaeft132 false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 147 Abs 3 Satz 2: Einspruch gegen Anordnungen nach Z 1 und 2, Beschwerde gegen Bewilligungen nach Z 3 bis 5. Bekanntmachung der Bewilligung am Donnerstag, dem 3. Dezember 2026: Die Beschwerdefrist des Beschuldigten (14 Tage) endet am Donnerstag, dem 17. Dezember 2026; am 18. Dezember ist das Recht des Rechtsschutzbeauftragten erloschen. Bei Kenntnis am Montag, dem 2. November 2026 endet die Einspruchsfrist (sechs Wochen) am Montag, dem 14. Dezember 2026. -/
theorem rechtsmittel_beispiele_145 :
    rechtsmittelDesRechtsschutzbeauftragten .verdeckteErmittlung131Abs2 = .einspruchGegenAnordnungOderDurchfuehrung ∧ rechtsmittelDesRechtsschutzbeauftragten .scheingeschaeft132 = .einspruchGegenAnordnungOderDurchfuehrung ∧
    rechtsmittelDesRechtsschutzbeauftragten .ueberwachung136Abs1Z3 = .beschwerdeGegenBewilligung ∧ rechtsmittelDesRechtsschutzbeauftragten .datenabgleich141 = .beschwerdeGegenBewilligung ∧
    rechtsmittelDesRechtsschutzbeauftragten .massnahmeGegenGeheimnistraeger = .beschwerdeGegenBewilligung ∧ rechtsmittelDesRechtsschutzbeauftragten .andere = .anderes ∧
    rechtsmittelRecht (argKalender .offen) .datenabgleich141 (tagNr 2026 12 3) (tagNr 2026 12 17) = .besteht ∧
    rechtsmittelRecht (argKalender .offen) .datenabgleich141 (tagNr 2026 12 3) (tagNr 2026 12 18) = .ausgeschlossen ∧
    rechtsmittelRecht (argKalender .offen) .datenabgleich141 (tagNr 2026 12 5) (tagNr 2026 12 20) = .offen ∧
    rechtsmittelRecht (argKalender .offen) .scheingeschaeft132 (tagNr 2026 11 2) (tagNr 2026 12 14) = .besteht ∧
    rechtsmittelRecht (argKalender .offen) .scheingeschaeft132 (tagNr 2026 11 2) (tagNr 2026 12 15) = .ausgeschlossen ∧
    rechtsmittelRecht (argKalender .offen) .andere (tagNr 2026 11 2) (tagNr 2026 12 15) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu § 147 Abs 4: Gelegenheit nach Beendigung, Zum-Akt-Nehmen nur nach Gelegenheit, Antrag, Überzeugung, Löschung beim Datenabgleich, Entscheidung des Gerichts. -/
theorem nach_massnahme_beispiele :
    einsichtUndAnhoerung .ueberwachung136Abs1Z3 true = .besteht ∧ einsichtUndAnhoerung .ueberwachung136Abs1Z3 false = .nichtGeregelt ∧ einsichtUndAnhoerung .andere true = .nichtGeregelt ∧
    antragAufVernichtung .massnahmeGegenGeheimnistraeger = .besteht ∧ antragAufVernichtung .andere = .nichtGeregelt ∧
    ueberzeugungVonVernichtung .verdeckteErmittlung131Abs2 = .besteht ∧ ueberzeugungVonVernichtung .andere = .nichtGeregelt ∧
    ueberzeugungVonLoeschungDatenabgleich .datenabgleich141 = .besteht ∧ ueberzeugungVonLoeschungDatenabgleich .scheingeschaeft132 = .nichtGeregelt ∧
    entscheidungDesGerichts true = .besteht ∧ entscheidungDesGerichts false = .nichtGeregelt := by
  decide

/-- Beispiele zu § 148: Haftung bei Überwachung und Datenabgleich, Ausschluss bei vorsätzlichem Herbeiführen, offene Wertungen, weitergehende Ansprüche, Verfahren nach dem Amtshaftungsgesetz. -/
theorem schadenersatz_beispiele_145 :
    ersatzanspruch .ueberwachung136Abs1Z3 .nachSatz1 .ja .nein = .besteht ∧ ersatzanspruch .datenabgleich141 .nachSatz1 .ja .nein = .besteht ∧
    ersatzanspruch .datenabgleich141 .nachSatz1 .ja .ja = .ausgeschlossen ∧ ersatzanspruch .datenabgleich141 .nachSatz1 .ja .offen = .offen ∧
    ersatzanspruch .datenabgleich141 .nachSatz1 .nein .ja = .nichtGeregelt ∧ ersatzanspruch .datenabgleich141 .nachSatz1 .offen .nein = .offen ∧
    ersatzanspruch .anderer .nachSatz1 .ja .nein = .nichtGeregelt ∧ ersatzanspruch .datenabgleich141 .weitergehend .ja .ja = .nichtGeregelt ∧
    verfahren .nachSatz1 = some .amtshaftungsgesetz ∧ verfahren .weitergehend = none := by
  decide

/-- Brücke zu § 115l Abs 4 (`VerwahrungRechtsschutzDaten.rechtsmittelRechtErloschen`): Das Rechtsmittelrecht des Rechtsschutzbeauftragten nach § 147 Abs 3 Satz 2 wird für die Beschwerde und den Einspruch genauso gerechnet wie das nach § 115l Abs 4. -/
theorem rechtsmittel_wie_115l_abs4 (k : Fristkalender) (beginn tag : Tag) :
    rechtsmittelRecht k .datenabgleich141 beginn tag = AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.rechtsmittelRechtErloschen k .beschwerdeGegenBewilligung beginn tag ∧
    rechtsmittelRecht k .scheingeschaeft132 beginn tag = AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.rechtsmittelRechtErloschen k .einspruchGegenAnordnungOderDurchfuehrung beginn tag := by
  exact ⟨rfl, rfl⟩

/-- Brücke zu § 115l Abs 6 Satz 1 (`VerwahrungRechtsschutzDaten.einsichtNachBeendigungDerMassnahme`): Gelegenheit zur Einsicht nach Beendigung der Maßnahme gilt in beiden Normen gleich. -/
theorem einsicht_nach_beendigung_wie_115l_abs6 (g : Kontrollgegenstand) (b : Bool) (h : g ≠ .andere) :
    einsichtUndAnhoerung g b = AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.einsichtNachBeendigungDerMassnahme b := by
  cases g <;> cases b <;> simp_all [einsichtUndAnhoerung, kontrollaufgabe, AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.einsichtNachBeendigungDerMassnahme]

/-- Brücke zu § 115l Abs 5 Satz 1 (`VerwahrungRechtsschutzDaten.antragAufVernichtung`): Das Antragsrecht auf Vernichtung besteht in beiden Normen. -/
theorem vernichtung_wie_115l_abs5 :
    antragAufVernichtung .datenabgleich141 = AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.antragAufVernichtung ∧
    antragAufVernichtung .andere = .nichtGeregelt := by
  decide

/-- Brücke zu § 115l Abs 5 Satz 2 (`VerwahrungRechtsschutzDaten.entscheidungDesGerichtsEinzuholen`): Die Pflicht der Staatsanwaltschaft, die Entscheidung des Gerichts einzuholen, ist in beiden Normen gleich. -/
theorem entscheidung_wie_115l_abs5 (b : Bool) :
    entscheidungDesGerichts b = AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.entscheidungDesGerichtsEinzuholen b := rfl

/-- Brücke zu § 144 Abs 3 Satz 2 (`SchutzBerufsgeheimnisse.ermaechtigungErforderlich`): Wo die Staatsanwaltschaft nach § 147 Abs 2 Satz 3 um Ermächtigung ersuchen muss (dringender Tatverdacht bei einer Maßnahme nach § 135 oder § 136 Abs 1 Z 2 und 3), ist die Maßnahme ohne die Ermächtigung nach § 144 Abs 3 Satz 2 ausgeschlossen; liegt sie vor, sagt § 144 nichts mehr. -/
theorem ermaechtigung_ersuchen_und_144 :
    ermaechtigungErsuchen .paragraph135Abs3 .ja = .besteht ∧
    AustrianLawLean.StPO.SchutzBerufsgeheimnisse.ermaechtigungErforderlich .paragraph135Abs3 .ja false = .ausgeschlossen ∧
    AustrianLawLean.StPO.SchutzBerufsgeheimnisse.ermaechtigungErforderlich .paragraph135Abs3 .ja true = .nichtGeregelt ∧
    ermaechtigungErsuchen .paragraph136Abs1Z3 .nein = .nichtGeregelt ∧
    AustrianLawLean.StPO.SchutzBerufsgeheimnisse.ermaechtigungErforderlich .paragraph136Abs1Z3 .nein false = .nichtGeregelt := by
  decide

/-- Brücke zu § 115l Abs 1 Satz 4 (`VerwahrungRechtsschutzDaten.ermaechtigungErteilbar`): Die Erteilung der Ermächtigung hängt nach § 147 Abs 2 Satz 4 und § 115l Abs 1 Satz 4 gleich von den besonders schwerwiegenden Gründen und der Verhältnismäßigkeit ab. -/
theorem ermaechtigung_wie_115l_abs1_satz4 (g v : Wertung) :
    ermaechtigungNurBeiSchwerwiegendenGruenden .raeume136Abs1Z3 .aussageverweigerungParagraph157Abs1Z2 true g v =
      AustrianLawLean.StPO.VerwahrungRechtsschutzDaten.ermaechtigungErteilbar g v := rfl

end AustrianLawLean.StPO.UeberwachungDurchfuehrungSchadenersatz
