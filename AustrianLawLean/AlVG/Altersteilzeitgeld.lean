import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Rueckforderung

/-!
# Altersteilzeitgeld des Arbeitgebers (Art. 2 §§ 27 und 28 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 27 (`NOR40280223`), Art. 2 § 28 (`NOR40270646`).

§ 27 AlVG gibt dem Arbeitgeber, der älteren Arbeitnehmern bei verringerter Arbeitszeit einen Lohnausgleich gewährt, Anspruch auf Altersteilzeitgeld: für längstens drei Jahre, bei 884 Wochen Beschäftigung in 25 Jahren, bei Verringerung der Arbeitszeit auf 40 bis 60 vH, mit mindestens 50 vH Lohnausgleich und Beiträgen und Abfertigung nach der früheren Arbeitszeit. Das Altersteilzeitgeld deckt 80 vH des zusätzlichen Aufwands. § 28 schließt Mehrarbeit und weitere Beschäftigungen aus. Die Höchstbeitragsgrundlage und die Geringfügigkeitsgrenze sind Eingaben. Die Mitteilungspflichten und die Umsatzsteuerfrage bleiben außen.

Zitate:
* **Art. 2 § 27 AlVG:**
  * § 27 Abs 1: „Ein Arbeitgeber, der ältere ArbeitnehmerInnen beschäftigt, die ihre Arbeitszeit verringern, und diesen einen Lohnausgleich gewährt, hat Anspruch auf Altersteilzeitgeld.“
  * § 27 Abs 2 Satz 1: „Altersteilzeitgeld gebührt für längstens drei Jahre für Personen, die in spätestens drei Jahren die Anspruchsvoraussetzungen für die Korridorpension (§ 4 Abs. 2, ausgenommen Z 2, APG) erfüllen oder das Regelpensionsalter vollenden sowie“
  * § 27 Abs 2 Z 1 Satz 1: „in den letzten 25 Jahren vor der Geltendmachung des Anspruches (Rahmenfrist) 884 Wochen arbeitslosenversicherungspflichtig beschäftigt waren, wobei auf die Anwartschaft anzurechnende Zeiten gemäß § 14 Abs. 4 und 5 berücksichtigt und die Rahmenfrist“
  * § 27 Abs 2 Z 1 Strich 1: „um arbeitslosenversicherungsfreie Zeiten der Betreuung von Kindern bis zur Vollendung des 15. Lebensjahres und“
  * § 27 Abs 2 Z 1 Strich 2: „um arbeitslosenversicherungsfreie Zeiträume einer selbständigen Erwerbstätigkeit, die der Pflichtversicherung in der Pensionsversicherung unterliegen oder gemäß § 5 GSVG von der Pflichtversicherung in der Pensionsversicherung ausgenommen sind,“
  * § 27 Abs 2 Z 1 Schlussteil: „erstreckt werden,“
  * § 27 Abs 2 Z 2: „auf Grund einer vertraglichen Vereinbarung ihre Normalarbeitszeit, die im letzten Jahr der gesetzlichen oder kollektivvertraglich geregelten Normalarbeitszeit entsprochen oder diese höchstens um 40 vH unterschritten hat, auf 40 bis 60 vH verringert haben,“
  * § 27 Abs 2 Z 3 Satz 1: „auf Grund eines Kollektivvertrages, einer Betriebsvereinbarung oder einer vertraglichen Vereinbarung“
  * § 27 Abs 2 Z 3 lit a: „bis zu 75 Prozent der Höchstbeitragsgrundlage gemäß § 45 ASVG einen Lohnausgleich in der Höhe von mindestens 50 vH des Unterschiedsbetrages zwischen dem in den letzten zwölf vollen Kalendermonaten (bei kürzerer Beschäftigungszeit in einem neuen Betrieb während dieser kürzeren, mindestens drei volle Kalendermonate betragenden Zeit) vor der Herabsetzung der Normalarbeitszeit durchschnittlich für die Normalarbeitszeit gebührenden Entgelt (Oberwert) und dem Entgelt, das im gleichen Zeitraum bei entsprechend verringerter Arbeitszeit gebührt hätte (Unterwert), erhalten und“
  * § 27 Abs 2 Z 3 lit b: „für die der Arbeitgeber die Sozialversicherungsbeiträge für die Beitragsgrundlage entrichtet, die der Arbeitszeit vor der Herabsetzung der Normalarbeitszeit entspricht, wobei die auf den Arbeitnehmer entfallenden Sozialversicherungsbeiträge zwischen dieser erhöhten Beitragsgrundlage und der aktuellen Beitragsgrundlage der Arbeitgeber allein zu tragen hat, und“
  * § 27 Abs 2 Z 4: „auf Grund eines Kollektivvertrages, einer Betriebsvereinbarung oder einer vertraglichen Vereinbarung Anspruch auf Berechnung einer zustehenden Abfertigung auf der Grundlage der Arbeitszeit vor der Herabsetzung der Normalarbeitszeit haben; für die Berechnung einer Abfertigung nach dem BUAG gilt § 13d Abs. 3 BUAG.“
  * § 27 Abs 2 Satz 1: „…“
  * § 27 Abs 3 Satz 1: „Zulässige Arbeitszeitvereinbarungen gemäß Abs. 2 Z 2 sind auch Vereinbarungen, bei denen die Arbeitszeit innerhalb eines Durchrechnungszeitraumes von sechs Monaten mindestens 20 vH und höchstens 80 vH der vorherigen Normalarbeitszeit beträgt und die Schwankungen insgesamt ausgeglichen werden.“
  * § 27 Abs 3 Satz 2: „Zeiträume, in denen Wiedereingliederungsgeld oder Kurzarbeitsunterstützung bezogen wurde, sind hinsichtlich der Beurteilung der Voraussetzungen des Abs. 2 Z 2 und 3 so zu behandeln, als ob keine Herabsetzung der Arbeitszeit und keine Verminderung des Entgelts vorgelegen wären.“
  * § 27 Abs 4 Satz 1: „Für Personen, die eine Leistung aus der gesetzlichen Pensionsversicherung aus einem Versicherungsfall des Alters, ein Sonderruhegeld nach dem Nachtschwerarbeitsgesetz, BGBl. Nr. 354/1981, oder einen Ruhegenuss aus einem Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft beziehen oder die Anspruchsvoraussetzungen für eine dieser Leistungen erfüllen oder das Regelpensionsalter vollendet haben, gebührt kein Altersteilzeitgeld.“
  * § 27 Abs 4 Satz 2: „Die Erfüllung der Anspruchsvoraussetzungen für eine vorzeitige Alterspension wegen langer Versicherungsdauer steht dem Erhalt von Altersteilzeitgeld für den Zeitraum von bis zu einem Jahr, längstens bis zur Erfüllung der Anspruchsvoraussetzungen auf eine Korridorpension gemäß § 4 Abs. 2, ausgenommen Z 2, APG nicht entgegen.“
  * § 27 Abs 5 Satz 1: „Das Altersteilzeitgeld hat dem Arbeitgeber einen Anteil des zusätzlichen Aufwandes abzugelten, der durch einen Lohnausgleich bis zu 75 Prozent der Höchstbeitragsgrundlage in der Höhe von 50 vH des Unterschiedsbetrages zwischen dem Oberwert und dem Unterwert gemäß Abs. 2 sowie durch die Entrichtung der Beiträge zur Sozialversicherung (Pensions-, Kranken-, Unfall- und Arbeitslosenversicherung einschließlich IESG-Zuschlag) entsprechend der Beitragsgrundlage vor der Herabsetzung der Normalarbeitszeit entsteht.“
  * § 27 Abs 5 Satz 2: „Der Aufwand für den Lohnausgleich entspricht dem zusätzlichen Entgelt sowie den entsprechenden Dienstgeberbeiträgen zur Sozialversicherung.“
  * § 27 Abs 5 Satz 3: „Der zusätzliche Aufwand für die Entrichtung der Beiträge zur Sozialversicherung entspricht dem Unterschiedsbetrag zwischen den entsprechend der Beitragsgrundlage vor der Herabsetzung der Normalarbeitszeit entrichteten Dienstgeber- und Dienstnehmerbeiträgen (Pensions-, Kranken-, Unfall- und Arbeitslosenversicherung einschließlich IESG-Zuschlag) und den dem Entgelt (einschließlich Lohnausgleich) entsprechenden Dienstgeber- und Dienstnehmerbeiträgen zur Sozialversicherung.“
  * § 27 Abs 5 Satz 4: „Die Abgeltung hat in monatlichen Teilbeträgen gleicher Höhe unter anteiliger Berücksichtigung der steuerlich begünstigten Sonderzahlungen zu erfolgen.“
  * § 27 Abs 5 Satz 5: „Jährliche kollektivvertragliche Lohnerhöhungen sind entsprechend dem Tariflohnindex zu berücksichtigen.“
  * § 27 Abs 5 Satz 6: „Sonstige Lohnerhöhungen aufgrund von Kollektivverträgen oder vergleichbaren kollektiven Rechtsvorschriften sind nach entsprechender Mitteilung durch Anpassung der monatlichen Teilbeträge zu berücksichtigen, sofern der Unterschied zwischen dem tatsächlichen Lohn und dem der Altersteilzeitgeldberechnung zu Grunde gelegten indexierten Lohn mehr als 20 € monatlich beträgt.“
  * § 27 Abs 5 Satz 7: „Der abzugeltende Anteil beträgt 80 vH des zusätzlichen Aufwandes.“
  * § 27 Abs 5 Satz 8: „Wird der Anspruch auf Altersteilzeitgeld erst nach Beginn der Altersteilzeitbeschäftigung geltend gemacht, so gebührt das Altersteilzeitgeld rückwirkend bis zum Höchstausmaß von drei Monaten.“
  * § 27 Abs 6: „Der Arbeitgeber hat jede für das Bestehen oder für das Ausmaß des Anspruches auf Altersteilzeitgeld maßgebliche Änderung unverzüglich der zuständigen regionalen Geschäftsstelle des Arbeitsmarktservice anzuzeigen.“
  * § 27 Abs 7: „Das Altersteilzeitgeld stellt kein Entgelt im Sinne des Umsatzsteuergesetzes 1994 (UStG 1994), BGBl. Nr. 663, dar.“
  * § 27 Abs 8 Satz 1: „Wenn eine der Voraussetzungen für den Anspruch auf Altersteilzeitgeld wegfällt, ist es einzustellen; wenn sich eine für das Ausmaß des Altersteilzeitgeldes maßgebende Voraussetzung ändert, ist es neu zu bemessen.“
  * § 27 Abs 8 Satz 2: „Wenn sich die Zuerkennung oder die Bemessung des Altersteilzeitgeldes als gesetzlich nicht begründet herausstellt, ist die Zuerkennung zu widerrufen oder die Bemessung rückwirkend zu berichtigen.“
  * § 27 Abs 8 Satz 3: „Bei Einstellung, Herabsetzung, Widerruf oder Berichtigung einer Leistung ist der Empfänger des Altersteilzeitgeldes zum Ersatz des unberechtigt Empfangenen zu verpflichten.“
  * § 27 Abs 8 Satz 4: „Die Verpflichtung zum Rückersatz besteht auch hinsichtlich jener Leistungen, die wegen der aufschiebenden Wirkung eines Rechtsmittels oder auf Grund einer nicht rechtskräftigen Entscheidung des Bundesverwaltungsgerichtes gewährt wurden, wenn das Verfahren mit der Entscheidung geendet hat, dass die Leistungen nicht oder nicht in diesem Umfang gebührten.“
* **Art. 2 § 28 AlVG:**
  * § 28 Abs 1: „Leistet der Arbeitnehmer über die Altersteilzeitarbeit hinaus Mehrarbeit, die üblicherweise zu einem Einkommen führt, welches die Geringfügigkeitsgrenze für den Kalendermonat gemäß § 5 Abs. 2 ASVG überschreitet, so gebührt für diesen Zeitraum kein Altersteilzeitgeld.“
  * § 28 Abs 2 Satz 1: „Ist ein Arbeitnehmer während der Altersteilzeit zusätzlich bei einem anderen Arbeitgeber beschäftigt, so hat er dies dem Arbeitsmarktservice unverzüglich mitzuteilen.“
  * § 28 Abs 2 Satz 2: „Wurde die Beschäftigung beim anderen Arbeitgeber nicht bereits regelmäßig im Jahr vor Beginn der Altersteilzeit ausgeübt, so gebührt für jene Monate, in denen eine Beschäftigung bei einem anderen Arbeitgeber ausgeübt wird, kein Altersteilzeitgeld und somit kein Lohnausgleich; § 44 Abs. 1 Z 10 ASVG gilt in diesen Fällen nicht.“
  * § 28 Abs 2 Satz 3: „Ein Dienstnehmer, der mehrere Dienstverhältnisse hat, kann nur mit einem Arbeitgeber eine Altersteilzeitvereinbarung abschließen, für die Altersteilzeitgeld gemäß § 27 gebührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §27“ und „AlVG §28“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 27 (7 Treffer), § 28 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Die Rechtssätze betreffen das Arbeitsverhältnis zwischen Arbeitgeber und Arbeitnehmer (Krankenstand, Urlaub, Überstunden) und nicht den Anspruch des Arbeitgebers auf Altersteilzeitgeld; sie sind gelesen und nicht modelliert.
* **RS0121539** (`ECLI:AT:OGH0002:2006:RS0121539`, 9ObA182/05p; 8ObA23/09d; 9ObA11/13b; 10ObS23/23i; 2024-01-16), zu § 27: »Bei vereinbarter Altersteilzeit sind Erkrankungen in der Zeitausgleichsphase ohne Auswirkung auf das Arbeitsverhältnis und begründen keinen Anspruch auf Krankengeld aus der gesetzlichen Sozialversicherung.«
* **RS0125588** (`ECLI:AT:OGH0002:2009:RS0125588`, 8ObA34/09x; 9ObA125/22f; 2022-12-19), zu § 27: »§ 27 AlVG (Altersteilzeitgeld) regelt die Voraussetzungen, bei deren Vorliegen der Arbeitgeber Anspruch auf eine arbeitsmarktpolitische Förderung erwirbt. Die privatrechtlichen Rahmenvereinbarungen zur Erreichung des vom Gesetzgeber verfolgten Ziels können durch Vereinbarung der Parteien des Arbeitsvertrags geregelt werden.« Das stützt die Lesart des Moduls: § 27 regelt den Anspruch des Arbeitgebers, nicht das Arbeitsverhältnis.
* **RS0127106** (`ECLI:AT:OGH0002:2011:RS0127106`, 9ObA51/11g; 2011-07-27), zu § 27: »Mangels anderslautender Absprachen lebt nach dem Auslaufen der Altersteilzeitvereinbarung das ursprüngliche Arbeitsverhältnis in Vollbeschäftigung bzw mit dem ursprünglichen Beschäftigungsausmaß wieder auf.«
* **RS0119870** (`ECLI:AT:OGH0002:2005:RS0119870`, 9ObA96/04i; 9ObA82/05g; 8ObA30/08g; 9ObA127/10g; 2011-02-28), zu § 27: »Die Sonderregelung des § 19e AZG erfasst somit auch alle Arbeiten, die im Zeitpunkt ihrer Leistung nicht als Überstunden qualifiziert sind, aber durch die Beendigung des Arbeitsverhältnisses zu einem Guthaben an Normalarbeitszeit geführt haben. Die vorzeitige Beendigung des Arbeitsverhältnisses während einer laufenden Vereinbarung von Altersteilzeit nach § 27 AlVG ist als Anwendungsfall dieser Bestimmung zu qualifizieren. […]«
* **RS0125527** (`ECLI:AT:OGH0002:2009:RS0125527`, 8ObA23/09d; 2009-09-29), zu § 27: »Der in der Freizeitphase des […] entstehende Urlaubsanspruch wird in der Regel durch den Konsum der in der Arbeitsphase Jahr für Jahr erworbenen […] […].«
* **RS0125526** (`ECLI:AT:OGH0002:2009:RS0125526`, 8ObA23/09d; 2009-09-29), zu § 27: »Bei Vereinbarung einer Altersteilzeit im Rahmen eines […] entsteht auch in den in der Freizeitphase liegenden Zeiträumen des Arbeitsverhältnisses der Urlaubsanspruch des Arbeitnehmers im gesetzlich vorgesehenen Ausmaß.«
* **RS0122355** (`ECLI:AT:OGH0002:2007:RS0122355`, 9ObA19/07w; 2007-08-08), zu § 27: »Im […] erwirbt der Arbeitnehmer durch Krankenstände in der Vollzeitphase, soweit die Entgeltfortzahlung nur mehr 50 % beträgt, nur ein 50 %iges Guthaben für die Freizeitphase und, soweit die maximale Entgeltfortzahlungsdauer überschritten ist, kein Guthaben für die Freizeitphase.«
* **RS0107144** (`ECLI:AT:OGH0002:1997:RS0107144`, 8Ob79/97v; 1997-03-27), unter § 28 verzeichnet: der Rechtssatz betrifft laut seinem Text den Familienzuschlag beim damaligen Karenzurlaubsgeld und den Unterhalt, nicht die Altersteilzeit; gelesen, nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 27 Abs 2 Z 3 lit a: „bis zu 75 Prozent der Höchstbeitragsgrundlage“. Ob die Grenze den Oberwert, den Unterwert oder das Entgelt einschließlich Lohnausgleich begrenzt, sagt der Text nicht; das Modell nimmt Ober- und Unterwert als vom Aufrufer begrenzte Eingabe (`Altersteilzeitgeld.lohnausgleich_beispiele`).
* § 27 Abs 2 Z 2: „auf 40 bis 60 vH verringert“: Das Modell bezieht die 40 bis 60 vH auf die bisherige Normalarbeitszeit. Hat die bisherige Arbeitszeit die gesetzliche oder kollektivvertragliche Normalarbeitszeit überschritten, sagt der Text weder, dass sie ihr entsprach, noch dass sie sie unterschritt; das Modell gibt dann offen (`Altersteilzeitgeld.verringert_beispiele`).
* § 27 Abs 5 Satz 1 und 2: Der Aufwand für den Lohnausgleich ist durch den Lohnausgleich „in der Höhe von 50 vH des Unterschiedsbetrages“ begrenzt; das Modell begrenzt das zusätzliche Entgelt auf diesen Betrag, die Dienstgeberbeiträge sind Eingabe (`Altersteilzeitgeld.aufwand_beispiele`).
* § 27 Abs 3 Satz 1: „Durchrechnungszeitraumes von sechs Monaten“: Ein kürzerer Zeitraum ist offen, ein längerer nicht zulässig (`Altersteilzeitgeld.durchrechnung_beispiele`).
* § 27 Abs 4 Satz 2: Der Beginn des Jahres der Ausnahme ist im Text nicht genannt; das Modell nimmt ihn als Eingabe (`Altersteilzeitgeld.lange_beispiele`).
* § 27 Abs 5 Satz 8: „bis zum Höchstausmaß von drei Monaten“: Das Modell zählt drei Monate vor der Geltendmachung (`Altersteilzeitgeld.rueckwirkend_beispiele`).

## Befunde

* **Dauer, Pensionsnähe, Wochen und Rahmenfrist (`Altersteilzeitgeld.bezugsende_beispiele`, `Altersteilzeitgeld.wochen_beispiele`, `Altersteilzeitgeld.rahmen_beispiele`).**
* **Arbeitszeitverringerung, Durchrechnung und Lohnausgleich (`Altersteilzeitgeld.verringert_beispiele`, `Altersteilzeitgeld.durchrechnung_beispiele`, `Altersteilzeitgeld.lohnausgleich_beispiele`).**
* **Anspruch des Arbeitgebers dem Grunde nach und Zeiten von Wiedereingliederungsgeld oder Kurzarbeit (`Altersteilzeitgeld.anspruch_beispiele`, `Altersteilzeitgeld.massgeblich_beispiele`, `Altersteilzeitgeld.anspruch_und_abgeltung`).**
* **Ausschluss und Ausnahme bei langer Versicherungsdauer (`Altersteilzeitgeld.ausschluss_beispiele`, `Altersteilzeitgeld.lange_beispiele`).**
* **Aufwand, Abgeltung zu 80 vH, Anpassung und Rückwirkung (`Altersteilzeitgeld.aufwand_beispiele`, `Altersteilzeitgeld.anpassung_beispiele`, `Altersteilzeitgeld.rueckwirkend_beispiele`).**
* **Einstellung, Ersatz und § 28 (`Altersteilzeitgeld.einstellung_beispiele`, `Altersteilzeitgeld.mehrarbeit_beispiele`).**

**Annahmen:** (1) Beträge sind Cent, Arbeitszeiten in derselben Einheit. (2) Die 884 Wochen sind bereits einschließlich der nach § 14 Abs 4 und 5 anzurechnenden Zeiten gezählt. (3) Die erstreckenden Tage der Rahmenfrist sind Eingabe. (4) Der Tariflohnindex und die Teilbeträge in Monatsraten sind nicht modelliert.

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 155 Mutanten, 149 gültig, 149 getötet, 0 überlebt, 6 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert art2p27/abs2/satz1: Anmerkung des RIS zum Außerkrafttreten eines Absatzes: keine Rechtsregel.
* @nicht-modelliert art2p27/abs5/satz4: Auszahlung in monatlichen Teilbeträgen gleicher Höhe unter Berücksichtigung der Sonderzahlungen: Zahlungsmodalität.
* @nicht-modelliert art2p27/abs5/satz5: Jährliche kollektivvertragliche Lohnerhöhungen nach dem Tariflohnindex: der Index ist nicht Teil des Gesetzestextes.
* @nicht-modelliert art2p27/abs6: Anzeigepflicht des Arbeitgebers bei maßgeblichen Änderungen: Pflicht ohne Rechenfolge.
* @nicht-modelliert art2p27/abs7: Das Altersteilzeitgeld ist kein Entgelt im Sinne des UStG: steuerrechtliche Klarstellung ohne Rechenregel.
* @nicht-modelliert art2p28/abs2/satz1: Mitteilungspflicht des Arbeitnehmers über weitere Beschäftigung: Pflicht ohne Rechenfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27, 28 AlVG | `bezugsende_beispiele`, `wochen_beispiele`, `rahmen_beispiele`, `verringert_beispiele`, `durchrechnung_beispiele`, `lohnausgleich_beispiele`

namespace AustrianLawLean.AlVG.Altersteilzeitgeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 27 Abs 2 bis 4: Voraussetzungen -/

/-- Abs 2 Satz 1: Das Altersteilzeitgeld gebührt für längstens drei Jahre: der letzte Tag des Anspruchs ist der Tag vor dem dritten Jahrestag des Beginns.
    @key art2p27/abs2/satz1 -/
def bezugsende (beginn : Datum) : Datum := Datum.vortag (Datum.plusJahre beginn 3)

/-- Abs 2 Satz 1: Die Person erfüllt spätestens in drei Jahren die Voraussetzungen für die Korridorpension (ausgenommen Z 2 APG) oder vollendet das Regelpensionsalter:
    der Tag, an dem das geschieht, liegt höchstens drei Jahre nach dem Beginn.
    @key art2p27/abs2/satz1 -/
def pensionsnaehe (beginn pensionsvoraussetzung : Datum) : Bool :=
  Datum.le pensionsvoraussetzung (Datum.plusJahre beginn 3)

/-- Abs 2 Z 1: In den letzten 25 Jahren vor der Geltendmachung (Rahmenfrist) 884 Wochen arbeitslosenversicherungspflichtig beschäftigt (Anwartschaftszeiten nach § 14 Abs 4 und 5
    sind in den Wochen schon enthalten).
    @key art2p27/abs2/z1/satz1 -/
def wochenErfuellt (wochen : Nat) : Bool := 884 ≤ wochen

/-- Abs 2 Z 1 Strich 1 und 2: Die Rahmenfrist von 25 Jahren wird um arbeitslosenversicherungsfreie Zeiten der Kinderbetreuung bis zum 15. Lebensjahr und um Zeiträume einer selbständigen
    Erwerbstätigkeit in Tagen erstreckt (hier als Eingabe); ob ein Tag in der Rahmenfrist liegt: Er liegt höchstens so weit zurück, wie 25 Jahre plus die erstreckenden Tage reichen.
    @key art2p27/abs2/z1/strich1, art2p27/abs2/z1/strich2, art2p27/abs2/z1/s1 -/
def imRahmen (tag geltendmachung : Datum) (kinderbetreuungTage selbstaendigTage : Nat) : Bool :=
  Datum.le tag geltendmachung &&
    Datum.le geltendmachung (Datum.plusTage (Datum.plusJahre tag 25) (kinderbetreuungTage + selbstaendigTage))

/-- Abs 2 Z 2: Die Normalarbeitszeit entsprach im letzten Jahr der gesetzlichen oder kollektivvertraglichen Normalarbeitszeit oder unterschritt sie um höchstens 40 vH, und wurde auf
    40 bis 60 vH der bisherigen verringert (Arbeitszeiten in derselben Einheit, etwa Minuten je Woche). Lag die bisherige Arbeitszeit über der gesetzlichen oder kollektivvertraglichen,
    sagt der Text nichts: dann ist die Antwort offen (außer die Verringerung ist ohnehin nicht 40 bis 60 vH: nein).
    @key art2p27/abs2/z2 -/
def arbeitszeitVerringert (bisher gesetzlichOderKV neu : Nat) : Wertung :=
  Wertung.und
    (if gesetzlichOderKV < bisher then .offen else Wertung.ofBool (60 * gesetzlichOderKV ≤ 100 * bisher))
    (Wertung.ofBool (40 * bisher ≤ 100 * neu && 100 * neu ≤ 60 * bisher))

/-- Abs 3 Satz 1: Zulässig sind auch Vereinbarungen mit einem Durchrechnungszeitraum von sechs Monaten, in dem die Arbeitszeit mindestens 20 vH und höchstens 80 vH der bisherigen
    Normalarbeitszeit beträgt und die Schwankungen insgesamt ausgeglichen werden. Ein kürzerer Zeitraum ist offen, ein längerer nicht zulässig.
    @key art2p27/abs3/satz1 -/
def durchrechnungZulaessig (monate bisher niedrigste hoechste : Nat) (ausgeglichen : Bool) : Wertung :=
  if 100 * niedrigste ≥ 20 * bisher && 100 * hoechste ≤ 80 * bisher && ausgeglichen then
    (if monate < 6 then .offen else if monate = 6 then .ja else .nein)
  else .nein

/-- Abs 2 Z 3 lit a: Der Lohnausgleich beträgt mindestens 50 vH des Unterschiedsbetrags zwischen dem Entgelt für die Normalarbeitszeit (Oberwert) und dem Entgelt bei verringerter
    Arbeitszeit (Unterwert): der Mindestbetrag in Cent (halbe Cent zugunsten des Arbeitnehmers aufgerundet). Ober- und Unterwert sind vom Aufrufer auf die Grenze von 75 Prozent der Höchstbeitragsgrundlage
    begrenzt.
    @key art2p27/abs2/z3/satz1, art2p27/abs2/z3/lita -/
def lohnausgleichMindestens (oberwert unterwert : Nat) : Nat := (oberwert - unterwert + 1) / 2

/-- Abs 2 Z 3 lit a und b, Z 4: Lohnausgleich in ausreichender Höhe, Sozialversicherungsbeiträge auf die frühere Beitragsgrundlage und Abfertigung nach der früheren Arbeitszeit.
    @key art2p27/abs2/z3/litb, art2p27/abs2/z4 -/
def entgeltUndAbfertigungErfuellt (lohnausgleich oberwert unterwert : Nat) (beitraegeAufFruehereGrundlage abfertigungNachFruehererArbeitszeit : Bool) : Bool :=
  lohnausgleichMindestens oberwert unterwert ≤ lohnausgleich && beitraegeAufFruehereGrundlage && abfertigungNachFruehererArbeitszeit

/-- Abs 3 Satz 2: Zeiträume, in denen Wiedereingliederungsgeld oder Kurzarbeitsunterstützung bezogen wurde, sind bei der Beurteilung der Voraussetzungen des Abs 2 Z 2 und 3 so zu
    behandeln, als ob keine Herabsetzung der Arbeitszeit und keine Verminderung des Entgelts vorgelegen wären: für einen solchen Zeitraum zählt der unverminderte Wert (Arbeitszeit oder Entgelt),
    sonst der tatsächliche.
    @key art2p27/abs3/satz2 -/
def massgeblicherWert (imBezugszeitraum : Bool) (tatsaechlich unvermindert : Nat) : Nat :=
  if imBezugszeitraum then unvermindert else tatsaechlich

/-- Abs 1: Der Anspruch des Arbeitgebers dem Grunde nach: er beschäftigt eine ältere Arbeitnehmerin oder einen älteren Arbeitnehmer (Pensionsnähe nach Abs 2 Satz 1 mit `beginn` und dem Tag
    der Pensionsvoraussetzung, Wochen nach Z 1, nicht ausgeschlossen nach Abs 4), die die Arbeitszeit verringern (Z 2) und denen er einen Lohnausgleich gewährt (Z 3 und 4). In Zeiträumen mit
    Wiedereingliederungsgeld oder Kurzarbeit (`imBezugszeitraum`) zählen die bisherige Arbeitszeit (Z 2) und der Oberwert (Z 3) unvermindert (Abs 3 Satz 2, `massgeblicherWert`). Die Wertung
    der Arbeitszeitverringerung bestimmt das Ergebnis, wenn alles andere erfüllt ist. Die Höhe der Abgeltung ist eine eigene Frage (Abs 5, `lohnausgleichAufwand`, `abgeltung`).
    @key art2p27/abs1 -/
def anspruchDemGrunde (beginn pensionsvoraussetzung : Datum) (wochen : Nat) (imBezugszeitraum : Bool)
    (bisherTatsaechlich bisherUnvermindert gesetzlichOderKV neu : Nat)
    (lohnausgleich oberwertTatsaechlich oberwertUnvermindert unterwert : Nat)
    (beitraegeAufFruehereGrundlage abfertigungNachFruehererArbeitszeit ausgeschlossen : Bool) : Wertung :=
  Wertung.und
    (Wertung.ofBool (pensionsnaehe beginn pensionsvoraussetzung && wochenErfuellt wochen &&
      entgeltUndAbfertigungErfuellt lohnausgleich (massgeblicherWert imBezugszeitraum oberwertTatsaechlich oberwertUnvermindert) unterwert
        beitraegeAufFruehereGrundlage abfertigungNachFruehererArbeitszeit && !ausgeschlossen))
    (arbeitszeitVerringert (massgeblicherWert imBezugszeitraum bisherTatsaechlich bisherUnvermindert) gesetzlichOderKV neu)

/-- Abs 4 Satz 1: Kein Altersteilzeitgeld für Personen, die eine Alterspension, ein Sonderruhegeld oder einen Ruhegenuss beziehen oder die Anspruchsvoraussetzungen dafür erfüllen
    oder das Regelpensionsalter vollendet haben.
    @key art2p27/abs4/satz1 -/
def ausgeschlossen (altersleistungBezug sonderruhegeldBezug ruhegenussBezug voraussetzungenErfuellt regelpensionsalterVollendet : Bool) : Bool :=
  altersleistungBezug || sonderruhegeldBezug || ruhegenussBezug || voraussetzungenErfuellt || regelpensionsalterVollendet

/-- Abs 4 Satz 2: Die Erfüllung der Voraussetzungen für eine vorzeitige Alterspension bei langer Versicherungsdauer steht dem Altersteilzeitgeld für bis zu ein Jahr nicht entgegen,
    längstens bis zur Erfüllung der Voraussetzungen für die Korridorpension (hier: der Tag liegt im Jahr ab `beginn` und vor dem Tag der Korridorpension).
    @key art2p27/abs4/satz2 -/
def langeVersicherungAusnahme (beginn korridor tag : Datum) : Bool :=
  Datum.le beginn tag && Datum.le tag (Datum.vortag (Datum.plusJahre beginn 1)) && Datum.lt tag korridor

/-! ## § 27 Abs 5 bis 8: Höhe, Rückwirkung, Einstellung -/

/-- Abs 5 Satz 1 und 2: Der Aufwand für den Lohnausgleich entspricht dem zusätzlichen Entgelt sowie den entsprechenden Dienstgeberbeiträgen (Cent). Abgegolten wird aber nur
    der Lohnausgleich „in der Höhe von 50 vH des Unterschiedsbetrages zwischen dem Oberwert und dem Unterwert“: ein höherer Lohnausgleich erhöht den Aufwand nicht. Die Dienstgeberbeiträge
    sind die zum angesetzten Entgelt gehörenden (Eingabe).
    @key art2p27/abs5/satz1, art2p27/abs5/satz2 -/
def lohnausgleichAufwand (zusaetzlichesEntgelt dienstgeberbeitraege oberwert unterwert : Nat) : Nat :=
  min zusaetzlichesEntgelt (lohnausgleichMindestens oberwert unterwert) + dienstgeberbeitraege

/-- Abs 5 Satz 3: Der zusätzliche Aufwand für die Sozialversicherungsbeiträge entspricht dem Unterschiedsbetrag zwischen den Beiträgen nach der Beitragsgrundlage vor der Herabsetzung und den
    Beiträgen nach dem aktuellen Entgelt einschließlich Lohnausgleich (Cent).
    @key art2p27/abs5/satz3 -/
def sozialversicherungAufwand (beitraegeVorHerabsetzung beitraegeAktuell : Nat) : Nat := beitraegeVorHerabsetzung - beitraegeAktuell

/-- Abs 5 Satz 1 und 7: Das Altersteilzeitgeld gilt einen Anteil des zusätzlichen Aufwands ab: 80 vH (als Bruch Zähler, Nenner in Cent, weil der Text keine Rundung nennt).
    @key art2p27/abs5/satz1, art2p27/abs5/satz7 -/
def abgeltung (lohnausgleichAufwand sozialversicherungAufwand : Nat) : Nat × Nat :=
  (80 * (lohnausgleichAufwand + sozialversicherungAufwand), 100)

/-- Abs 5 Satz 6: Sonstige Lohnerhöhungen sind nach Mitteilung durch Anpassung der Teilbeträge zu berücksichtigen, sofern der Unterschied zwischen dem tatsächlichen Lohn und dem
    indexierten Lohn mehr als 20 € monatlich beträgt (Cent).
    @key art2p27/abs5/satz6 -/
def anpassungErforderlich (tatsaechlich indexiert : Nat) : Bool :=
  max tatsaechlich indexiert - min tatsaechlich indexiert > 2000

/-- Abs 5 Satz 8: Wird der Anspruch erst nach Beginn geltend gemacht, gebührt das Altersteilzeitgeld rückwirkend bis zum Höchstausmaß von drei Monaten: ein Tag zählt, wenn
    er nicht vor dem Beginn und nicht mehr als drei Monate vor der Geltendmachung liegt.
    @key art2p27/abs5/satz8 -/
def rueckwirkendGebuehrt (beginn geltendmachung tag : Datum) : Bool :=
  Datum.le beginn tag && Datum.le tag geltendmachung && Datum.le geltendmachung (Datum.plusMonate tag 3)

/-- Abs 8 Satz 1 und 2: Einstellung, Neubemessung, Widerruf und Berichtigung wie beim Arbeitslosengeld (§ 24).
    @key art2p27/abs8/satz1, art2p27/abs8/satz2 -/
def folge (voraussetzungWeggefallen ausmassGeaendert : Bool) : AlVG.Rueckforderung.Folge :=
  AlVG.Rueckforderung.folge voraussetzungWeggefallen ausmassGeaendert

/-- Abs 8 Satz 3 und 4: Bei Einstellung, Herabsetzung, Widerruf oder Berichtigung ist der Empfänger zum Ersatz des unberechtigt Empfangenen zu verpflichten, auch für Leistungen,
    die wegen aufschiebender Wirkung oder nicht rechtskräftiger Entscheidung gewährt wurden und deren Anspruch das Verfahren endgültig verneint hat.
    @key art2p27/abs8/satz3, art2p27/abs8/satz4 -/
def ersatzPflicht (massnahmeGetroffen aufschiebendeWirkungVerneint : Bool) (unberechtigt : Nat) : Nat :=
  if massnahmeGetroffen || aufschiebendeWirkungVerneint then unberechtigt else 0

/-! ## § 28: Mehrarbeit und weitere Beschäftigung -/

/-- § 28 Abs 1: Leistet der Arbeitnehmer über die Altersteilzeit hinaus Mehrarbeit, die üblicherweise zu einem Einkommen über der Geringfügigkeitsgrenze führt, gebührt für den
    Zeitraum kein Altersteilzeitgeld.
    @key art2p28/abs1 -/
def mehrarbeitSchliesstAus (uebliches geringfuegigkeitsgrenze : Nat) : Bool := geringfuegigkeitsgrenze < uebliches

/-- § 28 Abs 2 Satz 2: Wurde die Beschäftigung bei einem anderen Arbeitgeber nicht bereits regelmäßig im Jahr vor Beginn der Altersteilzeit ausgeübt, gebührt für die Monate, in denen
    sie ausgeübt wird, kein Altersteilzeitgeld.
    @key art2p28/abs2/satz2 -/
def monatOhneAltersteilzeitgeld (beschaeftigungBeiAnderemArbeitgeber regelmaessigImVorjahr : Bool) : Bool :=
  beschaeftigungBeiAnderemArbeitgeber && !regelmaessigImVorjahr

/-- § 28 Abs 2 Satz 3: Ein Dienstnehmer mit mehreren Dienstverhältnissen kann nur mit einem Arbeitgeber eine Vereinbarung schließen, für die Altersteilzeitgeld gebührt.
    @key art2p28/abs2/satz3 -/
def vereinbarungMoeglich (bereitsMitAnderemArbeitgeber : Bool) : Bool := !bereitsMitAnderemArbeitgeber

/-! ## Beispiele und Sätze -/

/-- Befund: Höchstens drei Jahre: ab 1. 3. 2026 bis zum 28. 2. 2029 (Tag vor dem Jahrestag); die Pensionsnähe bis zum dritten Jahrestag. -/
theorem bezugsende_beispiele :
    bezugsende ⟨2026, 3, 1⟩ = ⟨2029, 2, 28⟩ ∧ bezugsende ⟨2026, 1, 1⟩ = ⟨2028, 12, 31⟩ ∧
    pensionsnaehe ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ pensionsnaehe ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = false := by decide +kernel

/-- Befund: 884 Wochen genügen, 883 nicht. -/
theorem wochen_beispiele : wochenErfuellt 884 = true ∧ wochenErfuellt 883 = false ∧ wochenErfuellt 1300 = true := by decide

/-- Befund: Die Rahmenfrist von 25 Jahren, erstreckt um Tage: der 1. 3. 2001 liegt noch in der Rahmenfrist vom 1. 3. 2026; ein früherer Tag nur mit erstreckenden Tagen. -/
theorem rahmen_beispiele :
    imRahmen ⟨2001, 3, 1⟩ ⟨2026, 3, 1⟩ 0 0 = true ∧ imRahmen ⟨2001, 2, 28⟩ ⟨2026, 3, 1⟩ 0 0 = false ∧
    imRahmen ⟨2001, 2, 28⟩ ⟨2026, 3, 1⟩ 1 0 = true ∧ imRahmen ⟨2001, 2, 28⟩ ⟨2026, 3, 1⟩ 0 1 = true ∧
    imRahmen ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ 0 0 = false ∧ imRahmen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 0 0 = true ∧
    imRahmen ⟨2001, 1, 1⟩ ⟨2026, 3, 1⟩ 29 29 = false ∧ imRahmen ⟨2001, 1, 1⟩ ⟨2026, 3, 1⟩ 29 30 = true := by decide +kernel

/-- Befund: Die Verringerung auf 40 bis 60 vH mit beidseitigen Grenzfällen; die frühere Arbeitszeit mindestens 60 vH der Normalarbeitszeit (Wochenstunden mal zehn: 38,5 Stunden); liegt die bisherige Arbeitszeit darüber, ist es offen. -/
theorem verringert_beispiele :
    arbeitszeitVerringert 385 385 154 = .ja ∧ arbeitszeitVerringert 385 385 231 = .ja ∧
    arbeitszeitVerringert 385 385 153 = .nein ∧ arbeitszeitVerringert 385 385 232 = .nein ∧
    arbeitszeitVerringert 231 385 100 = .ja ∧ arbeitszeitVerringert 230 385 100 = .nein ∧
    arbeitszeitVerringert 400 385 160 = .offen ∧ arbeitszeitVerringert 400 385 100 = .nein ∧
    arbeitszeitVerringert 386 385 155 = .offen := by decide

/-- Befund: Durchrechnung über sechs Monate: zwischen 20 und 80 vH und ausgeglichen; kürzere Zeiträume offen, längere nicht. -/
theorem durchrechnung_beispiele :
    durchrechnungZulaessig 6 100 20 80 true = .ja ∧ durchrechnungZulaessig 6 100 19 80 true = .nein ∧
    durchrechnungZulaessig 6 100 20 81 true = .nein ∧ durchrechnungZulaessig 6 100 20 80 false = .nein ∧
    durchrechnungZulaessig 5 100 20 80 true = .offen ∧ durchrechnungZulaessig 7 100 20 80 true = .nein ∧
    durchrechnungZulaessig 6 101 20 80 true = .nein ∧ durchrechnungZulaessig 6 100 21 80 true = .ja ∧
    durchrechnungZulaessig 6 1000 200 801 true = .nein ∧ durchrechnungZulaessig 6 1000 200 800 true = .ja ∧
    durchrechnungZulaessig 0 100 20 80 true = .offen := by decide

/-- Befund: Der Lohnausgleich: mindestens die Hälfte des Unterschieds (aufgerundet), samt Beiträgen und Abfertigung. -/
theorem lohnausgleich_beispiele :
    lohnausgleichMindestens 4000 2000 = 1000 ∧ lohnausgleichMindestens 4001 2000 = 1001 ∧ lohnausgleichMindestens 2000 2000 = 0 ∧
    entgeltUndAbfertigungErfuellt 1000 4000 2000 true true = true ∧ entgeltUndAbfertigungErfuellt 999 4000 2000 true true = false ∧
    entgeltUndAbfertigungErfuellt 1000 4000 2000 false true = false ∧ entgeltUndAbfertigungErfuellt 1000 4000 2000 true false = false := by decide

/-- Befund: Der Ausschluss gilt bei jedem der fünf Fälle. -/
theorem ausschluss_beispiele :
    ausgeschlossen false false false false false = false ∧ ausgeschlossen true false false false false = true ∧
    ausgeschlossen false true false false false = true ∧ ausgeschlossen false false true false false = true ∧
    ausgeschlossen false false false true false = true ∧ ausgeschlossen false false false false true = true := by decide

/-- Befund: Die Ausnahme der langen Versicherungsdauer: ein Jahr, nicht über die Korridorpension hinaus. -/
theorem lange_beispiele :
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 2, 28⟩ = true ∧
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ = true ∧
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = false ∧
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    langeVersicherungAusnahme ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ ⟨2026, 3, 1⟩ = true := by decide +kernel

/-- Befund: Der Aufwand: Lohnausgleich plus Dienstgeberbeiträge, Mehraufwand der Sozialversicherung nie negativ, davon 80 vH. -/
theorem aufwand_beispiele :
    lohnausgleichAufwand 1000 220 4000 2000 = 1220 ∧ lohnausgleichAufwand 1500 220 4000 2000 = 1220 ∧ lohnausgleichAufwand 900 220 4000 2000 = 1120 ∧
    sozialversicherungAufwand 1500 1200 = 300 ∧ sozialversicherungAufwand 1200 1500 = 0 ∧
    abgeltung 1220 300 = (80 * 1520, 100) ∧ abgeltung 0 0 = (0, 100) := by decide

/-- Befund (Abs 1): Der Anspruch dem Grunde nach braucht alle Voraussetzungen und keinen Ausschluss; die Wertung der Arbeitszeit schlägt durch, außer ein anderes Merkmal fehlt. Das Muster:
    Beginn 1. 3. 2026, Pensionsvoraussetzung 1. 3. 2028, 884 Wochen, bisherige Arbeitszeit gleich der Normalarbeitszeit (385), verringert auf 154, Lohnausgleich 1000 bei Oberwert 4000 und
    Unterwert 2000, Beiträge und Abfertigung nach der früheren Arbeitszeit, nicht ausgeschlossen. -/
theorem anspruch_beispiele :
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 1000 4000 4000 2000 true true false = .ja ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ 884 false 385 385 385 154 1000 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 883 false 385 385 385 154 1000 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 153 1000 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 999 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 1000 4000 4000 2000 false true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 1000 4000 4000 2000 true false false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 1000 4000 4000 2000 true true true = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 400 400 385 160 1000 4000 4000 2000 true true false = .offen ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ 884 false 400 400 385 160 1000 4000 4000 2000 true true false = .nein := by decide +kernel

/-- Befund (Abs 3 Satz 2 mit Abs 2 Z 2 und 3): In Zeiten von Wiedereingliederungsgeld oder Kurzarbeit zählen die bisherige Arbeitszeit und der Oberwert unvermindert. Die bisherige Arbeitszeit
    100 statt 385 würde die Z 2 verfehlen (unter 60 vH der Normalarbeitszeit), zählt im Bezugszeitraum aber mit 385; der tatsächliche Oberwert 3000 statt 4000 senkt den verlangten
    Lohnausgleich von 1000 auf 500, im Bezugszeitraum gilt der Oberwert 4000. -/
theorem massgeblich_beispiele :
    massgeblicherWert true 100 385 = 385 ∧ massgeblicherWert false 100 385 = 100 ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 true 100 385 385 154 1000 4000 4000 2000 true true false = .ja ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 100 385 385 154 1000 4000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 true 385 385 385 154 600 3000 4000 2000 true true false = .nein ∧
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 600 3000 4000 2000 true true false = .ja := by decide +kernel

/-- Befund (Abs 1 mit Abs 5): Der Anspruch dem Grunde nach und die Höhe der Abgeltung gehören zusammen: im Muster mit Lohnausgleich 1000 (Unterschied 4000 zu 2000, die Hälfte 1000) und
    Dienstgeberbeiträgen 220 beträgt der Aufwand 1220; ein höherer Lohnausgleich 1500 erhöht ihn nicht. -/
theorem anspruch_und_abgeltung :
    anspruchDemGrunde ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ 884 false 385 385 385 154 1500 4000 4000 2000 true true false = .ja ∧
    abgeltung (lohnausgleichAufwand 1500 220 4000 2000) 300 = (80 * 1520, 100) := by decide +kernel

/-- Befund: Die Anpassung der Teilbeträge erst bei mehr als 20 Euro Unterschied, in beide Richtungen. -/
theorem anpassung_beispiele :
    anpassungErforderlich 202000 200000 = false ∧ anpassungErforderlich 202001 200000 = true ∧
    anpassungErforderlich 198000 200000 = false ∧ anpassungErforderlich 197999 200000 = true := by decide

/-- Befund: Rückwirkend bis zu drei Monate vor der Geltendmachung, nicht vor dem Beginn und nicht danach. -/
theorem rueckwirkend_beispiele :
    rueckwirkendGebuehrt ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    rueckwirkendGebuehrt ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    rueckwirkendGebuehrt ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 3, 31⟩ = false ∧
    rueckwirkendGebuehrt ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ = true ∧
    rueckwirkendGebuehrt ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = false ∧
    rueckwirkendGebuehrt ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = true := by decide +kernel

/-- Befund: Einstellung, Neubemessung und Ersatz wie beim Arbeitslosengeld. -/
theorem einstellung_beispiele :
    folge true false = .einstellen ∧ folge false true = .neuBemessen ∧ folge false false = .unveraendert ∧
    ersatzPflicht true false 1000 = 1000 ∧ ersatzPflicht false true 1000 = 1000 ∧ ersatzPflicht false false 1000 = 0 := by decide

/-- Befund: § 28: Mehrarbeit über der Grenze schließt aus, an der Grenze nicht; andere Beschäftigung nur ohne regelmäßige Ausübung im Vorjahr; nur eine Vereinbarung. -/
theorem mehrarbeit_beispiele :
    mehrarbeitSchliesstAus 55001 55000 = true ∧ mehrarbeitSchliesstAus 55000 55000 = false ∧
    monatOhneAltersteilzeitgeld true false = true ∧ monatOhneAltersteilzeitgeld true true = false ∧
    monatOhneAltersteilzeitgeld false false = false ∧
    vereinbarungMoeglich false = true ∧ vereinbarungMoeglich true = false := by decide

end AustrianLawLean.AlVG.Altersteilzeitgeld
