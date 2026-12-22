import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Einstellung, Widerruf und Rückforderung des Arbeitslosengeldes (Art. 2 §§ 24 und 25 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 24 (`NOR40191789`), Art. 2 § 25 (`NOR40280222`).

§ 24 AlVG regelt die Einstellung und Neubemessung bei geänderten Voraussetzungen, das Bescheidbegehren binnen vier Wochen, den Widerruf und die Berichtigung mit der Dreijahresfrist. § 25 regelt die Rückforderung zu Unrecht bezogener Leistungen (unwahre Angaben, Erkennenmüssen, Steuerbescheid, Anrechnung nach § 21a, aufschiebende Wirkung), die Rückforderung für sechs oder acht Wochen bei der Betretung bei einer Tätigkeit, den Sonderbeitrag des Dienstgebers, die Haftung Dritter, die Aufrechnung bis zur Hälfte und die Dreijahresfrist. Ratenzahlung, Stundung und Zinsen sind Verwaltungsermessen und nicht modelliert.

Zitate:
* **Art. 2 § 24 AlVG:**
  * § 24 Abs 1 Satz 1: „Wenn eine der Voraussetzungen für den Anspruch auf Arbeitslosengeld wegfällt, ist es einzustellen; wenn sich eine für das Ausmaß des Arbeitslosengeldes maßgebende Voraussetzung ändert, ist es neu zu bemessen.“
  * § 24 Abs 1 Satz 2: „Die bezugsberechtigte Person ist von der amtswegigen Einstellung oder Neubemessung unverzüglich durch Mitteilung an die zuletzt bekannt gegebene Zustelladresse in Kenntnis zu setzen.“
  * § 24 Abs 1 Satz 3: „Die bezugsberechtigte Person hat das Recht, binnen vier Wochen nach Zustellung der Mitteilung einen Bescheid über die Einstellung oder Neubemessung zu begehren.“
  * § 24 Abs 1 Satz 4: „Wird in diesem Fall nicht binnen vier Wochen nach Einlangen des Begehrens ein Bescheid erlassen, so tritt die Einstellung oder Neubemessung rückwirkend außer Kraft und die vorenthaltene Leistung ist nachzuzahlen.“
  * § 24 Abs 1 Satz 5: „Ein späterer Widerruf gemäß Abs. 2 und eine spätere Rückforderung gemäß § 25 werden dadurch nicht ausgeschlossen.“
  * § 24 Abs 2 Satz 1: „Wenn die Zuerkennung des Arbeitslosengeldes gesetzlich nicht begründet war, ist die Zuerkennung zu widerrufen.“
  * § 24 Abs 2 Satz 2: „Wenn die Bemessung des Arbeitslosengeldes fehlerhaft war, ist die Bemessung rückwirkend zu berichtigen.“
  * § 24 Abs 2 Satz 3: „Der Widerruf oder die Berichtigung ist nach Ablauf von drei Jahren nach dem jeweiligen Anspruchs- oder Leistungszeitraum nicht mehr zulässig.“
  * § 24 Abs 2 Satz 4: „Wird die Berichtigung vom Leistungsempfänger beantragt, ist eine solche nur für Zeiträume zulässig, die zum Zeitpunkt der Antragstellung nicht länger als drei Jahre zurück liegen.“
  * § 24 Abs 2 Satz 5: „Die Frist von drei Jahren nach dem Anspruchs- oder Leistungszeitraum verlängert sich, wenn die zur Beurteilung des Leistungsanspruches erforderlichen Nachweise nicht vor Ablauf von drei Jahren vorgelegt werden (können), bis längstens drei Monate nach dem Vorliegen der Nachweise.“
* **Art. 2 § 25 AlVG:**
  * § 25 Abs 1 Satz 1: „Bei Einstellung, Herabsetzung, Widerruf oder Berichtigung einer Leistung ist der Empfänger des Arbeitslosengeldes zum Ersatz des unberechtigt Empfangenen zu verpflichten, wenn er den Bezug durch unwahre Angaben oder durch Verschweigung maßgebender Tatsachen herbeigeführt hat oder wenn er erkennen mußte, daß die Leistung nicht oder nicht in dieser Höhe gebührte.“
  * § 25 Abs 1 Satz 2: „Die Verpflichtung zum Ersatz des empfangenen Arbeitslosengeldes besteht auch dann, wenn im Falle des § 12 Abs. 8 das Weiterbestehen des Beschäftigungsverhältnisses festgestellt wurde, sowie in allen Fällen, in denen rückwirkend das Bestehen eines Beschäftigungsverhältnisses festgestellt oder vereinbart wird.“
  * § 25 Abs 1 Satz 3: „Der Empfänger einer Leistung nach diesem Bundesgesetz ist auch dann zum Ersatz des unberechtigt Empfangenen zu verpflichten, wenn sich ohne dessen Verschulden auf Grund eines nachträglich vorgelegten Einkommensteuer- oder Umsatzsteuerbescheides ergibt, daß die Leistung nicht oder nicht in diesem Umfang gebührte; in diesem Fall darf jedoch der Rückforderungsbetrag das erzielte Einkommen nicht übersteigen.“
  * § 25 Abs 1 Satz 4: „Ebenso ist der Empfänger des Arbeitslosengeldes (der Notstandshilfe) zum Ersatz des unberechtigt Empfangenen zu verpflichten, wenn nachträglich festgestellt wird, daß auf Grund einer Anrechnung von Einkommen aus vorübergehender Erwerbstätigkeit gemäß § 21a keine oder nur eine niedrigere Leistung gebührt.“
  * § 25 Abs 1 Satz 5: „Die Verpflichtung zum Rückersatz besteht auch hinsichtlich jener Leistungen, die wegen der aufschiebenden Wirkung eines Rechtsmittels oder auf Grund einer nicht rechtskräftigen Entscheidung des Bundesverwaltungsgerichtes gewährt wurden, wenn das Verfahren mit der Entscheidung geendet hat, dass die Leistungen nicht oder nicht in diesem Umfang gebührten.“
  * § 25 Abs 2 Satz 1: „Wird ein Empfänger von Arbeitslosengeld (Notstandshilfe) bei einer Tätigkeit gemäß § 12 Abs. 3 lit. a, b oder d durch öffentliche Organe, insbesondere Organe von Behörden oder Sozialversicherungsträgern oder Exekutivorgane, betreten, die er nicht unverzüglich der zuständigen regionalen Geschäftsstelle angezeigt hat (§ 50), so gilt die unwiderlegliche Rechtsvermutung, dass diese Tätigkeit Arbeitslosigkeit gemäß § 12 ausschließt.“
  * § 25 Abs 2 Satz 2: „Das Arbeitslosengeld (die Notstandshilfe) ist für zumindest sechs Wochen, für jede weitere Betretung bis zum Erwerb einer neuen Anwartschaft für acht Wochen, zurückzufordern.“
  * § 25 Abs 2 Satz 3: „Erfolgte in einem solchen Fall keine zeitgerechte Meldung durch den Dienstgeber an den zuständigen Träger der Krankenversicherung, so ist dem Dienstgeber von der regionalen Geschäftsstelle des Arbeitsmarktservice ein Sonderbeitrag in der doppelten Höhe des Dienstgeber- und des Dienstnehmeranteiles zur Arbeitslosenversicherung (§ 2 des Arbeitsmarktpolitik-Finanzierungsgesetzes, BGBl. Nr. 315/1994) für die Dauer von acht Wochen vorzuschreiben.“
  * § 25 Abs 2 Satz 4: „Als Bemessungsgrundlage dient der jeweilige Kollektivvertragslohn bzw., falls kein Kollektivvertrag gilt, der Anspruchslohn.“
  * § 25 Abs 2 Satz 5: „Die Vorschreibung gilt als vollstreckbarer Titel und ist im Wege der gerichtlichen Exekution eintreibbar.“
  * § 25 Abs 3: „Wenn eine dritte Person eine ihr nach diesem Bundesgesetz obliegende Anzeige vorsätzlich oder aus grober Fahrlässigkeit unterlassen oder falsche Angaben gemacht und hiedurch einen unberechtigten Bezug verursacht hat, kann sie zum Ersatz verpflichtet werden.“
  * § 25 Abs 4 Satz 1: „Rückforderungen, die gemäß Abs. 1 vorgeschrieben wurden, können auf die zu erbringenden Leistungen aus der Arbeitslosenversicherung mit der Maßgabe aufgerechnet werden, daß dem Leistungsbezieher die Hälfte des Leistungsbezuges freibleiben muß; sie vermindern den Anspruch auf die zu erbringenden Leistungen, auch wenn er gepfändet ist.“
  * § 25 Abs 4 Satz 2: „Die regionalen Geschäftsstellen können anläßlich der Vorschreibung von Rückforderungen Ratenzahlungen gewähren, wenn auf Grund der wirtschaftlichen Verhältnisse des Schuldners die Hereinbringung der Forderung in einem Betrag nicht möglich ist.“
  * § 25 Abs 4 Satz 3: „Die Höhe der Raten ist unter Berücksichtigung der wirtschaftlichen Verhältnisse des Schuldners festzusetzen.“
  * § 25 Abs 5: „Werden Rückforderungen gestundet oder Raten bewilligt, so sind keine Stundungszinsen auszubedingen.“
  * § 25 Abs 6 Satz 1: „Eine Verpflichtung zum Ersatz des unberechtigt Empfangenen einschließlich der Aberkennung des Anspruches auf Arbeitslosengeld gemäß Abs. 2 besteht nur, wenn eine solche innerhalb von drei Jahren nach dem jeweiligen Leistungszeitraum verfügt wird.“
  * § 25 Abs 6 Satz 2: „Eine Verfügung zur Nachzahlung ist nur für Zeiträume zulässig, die nicht länger als drei Jahre zurück liegen.“
  * § 25 Abs 6 Satz 3: „Wird eine Nachzahlung beantragt, so ist eine solche nur für Zeiträume zulässig, die nicht länger als drei Jahre vor dem Zeitpunkt der Antragstellung liegen.“
  * § 25 Abs 6 Satz 4: „Die Frist von drei Jahren nach dem Anspruchs- oder Leistungszeitraum verlängert sich, wenn die zur Beurteilung des Leistungsanspruches erforderlichen Nachweise nicht vor Ablauf von drei Jahren vorgelegt werden (können), bis längstens drei Monate nach dem Vorliegen der Nachweise.“
  * § 25 Abs 7 Satz 1: „Abs. 4 gilt auch für Forderungen auf Ersatz unberechtigt bezogener Beihilfen des Arbeitsmarktservice.“
  * § 25 Abs 7 Satz 2: „…“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §24“ und „AlVG §25“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 24 (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet), § 25 (4 Treffer). VwGH-Abfrage zu „AlVG §25“ am 22. Dezember 2026, nur für das Verschulden der Tatbestände des Abs 1 Satz 1 ausgewertet (die übrigen Treffer nicht); VfGH nicht abgefragt.
* **RS0050739** (`ECLI:AT:OGH0002:1990:RS0050739`, 10ObS329/90; 10ObS333/90; 10ObS68/99v; 10ObS90/11z; 2011-11-08), zu § 25 Abs 1: »Der dritte Rückforderungstatbestand des § 25 Abs 1 ALVG ist nur dann erfüllt, wenn dem Leistungsempfänger bei einer ihm nach den Umständen des Einzelfalls zumutbaren Aufmerksamkeit auffallen mußte, daß die Leistung nicht oder nicht in dieser Höhe gebührte, wobei weder der Grad der pflichtgemäßen Aufmerksamkeit überspannt (arg […]) noch - ganz allgemein - überdurchschnittliche geistige Fähigkeiten verlangt werden dürfen (arg […]). (Hier: Rückzahlungspflicht nach dem SUG verneint).« Das Modell führt das Erkennenmüssen als Wertung (`Rueckforderung.Tatbestaende.erkennenMusste`), die nur bei feststehendem Anderen offen bleiben darf.
* **RS0075208** (`ECLI:AT:OGH0002:1995:RS0075208`, 8ObA233/95; 10ObS70/99p; 1999-05-04), zu § 25 Abs 1: »Kommt es mangels Verständigung nicht zur Legalzession, besteht gemäß § 25 Abs 1 ALVG eine Rückzahlungspflicht des Arbeitslosengeldempfängers.« Die Verständigung des Arbeitgebers ist im Modul `AlVG.Ruhen` Voraussetzung des Übergangs; die Rückzahlungspflicht ist eine Folge von Abs 1 (kein eigenes Merkmal).
* **RS0045570** (`ECLI:AT:OGH0002:1993:RS0045570`, 9ObA155/93 (9ObA156/93); 1993-09-08), zu § 25: »Für den öffentlich - rechtlichen Anspruch auf Rückerstattung des zu Unrecht empfangenen Arbeitslosengeldes ist der Rechtsweg nicht zulässig.« Zuständigkeitsfrage des Rechtswegs; nicht modelliert (gelesen).
* **RS0050738** (`ECLI:AT:OGH0002:1990:RS0050738`, 10ObS333/90; 1990-11-06), zu § 25: »Die Rückforderung einer zu Unrecht geleisteten Sonderunterstützung wird nicht dadurch ausgeschlossen, daß das Arbeitsamt (ebenso wie dem Versicherten) ein Verschulden daran trifft, daß die Leistung zu Unrecht erbracht wurde.« Der Rechtssatz betrifft die Sonderunterstützung, wird aber hier als Hinweis geführt, dass ein Verschulden der Behörde am Zuviel die Rückforderung nicht ausschließt; das Modell kennt ein Behördenverschulden als Merkmal nicht (`Rueckforderung.ersatzPflicht`).

## Spannungen

### Unwahre Angaben und Verschweigung verlangen zumindest bedingten Vorsatz
**Art:** Ergänzung

**Wortlaut:** § 25 Abs 1 Satz 1 AlVG: „wenn er den Bezug durch unwahre Angaben oder durch Verschweigung maßgebender Tatsachen herbeigeführt hat“ (`NOR40280222`)

**Rechtsprechung:** VwGH 20. 8. 2025, Ra 2025/08/0044 (Stammrechtssatz wie VwGH 19. 5. 2022, Ra 2020/08/0177), ECLI:AT:VWGH:2025:RA2025080044.L01: »die ersten beiden Tatbestände bei Vorliegen eines bedingten Vorsatzes verwirklicht werden«

**Modell:** `Rueckforderung.Tatbestaende.unwahreAngaben` ist eine feststehende Tatsache des Aufrufers; `true` meint unwahre Angaben oder Verschweigung mit zumindest bedingtem Vorsatz. Das Modell prüft den Vorsatz nicht als eigenes Merkmal.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 24 Abs 2 Satz 5 und § 25 Abs 6 Satz 4: Die Frist verlängert sich, wenn die Nachweise nicht vor Ablauf von drei Jahren vorgelegt werden (können), „bis längstens drei Monate nach dem Vorliegen der Nachweise“. Wie weit die Verlängerung im Einzelnen reicht, sagt der Text nicht; das Modell lässt den Bereich zwischen dem Ende der drei Jahre und dem Ende der drei Monate offen (`Rueckforderung.zulaessig_beispiele`).
* § 25 Abs 3: „vorsätzlich oder aus grober Fahrlässigkeit unterlassen oder falsche Angaben gemacht“ lässt nach dem Satzbau offen, ob das Verschulden auch für die falschen Angaben verlangt ist. Das Modell trennt beide Eingaben: unterlassene Anzeige ohne Verschulden ist `nein`, falsche Angaben ohne Vorsatz und ohne grobe Fahrlässigkeit sind `offen` (`Rueckforderung.dritte_beispiele`).
* § 24 Abs 1 Satz 3 und 4: Das Begehren und die Vier-Wochen-Frist zur Bescheiderlassung sind Verfahrensfristen. Das Modell wendet § 33 Abs 2 AVG an (fällt das Fristende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, endet die Frist am nächsten Werktag), weil das AlVG nichts Abweichendes bestimmt und § 24 Abs 1 von einem Bescheid im Verfahren der Behörde spricht (`Rueckforderung.begehren_beispiele`, `Rueckforderung.ausser_kraft_beispiele`). Dass § 33 Abs 2 AVG auch für diese Frist gilt, ist eine Annahme aus dem Zusammenhang, kein Rechtssatz.
* § 24 Abs 2 Satz 3 bis 5 und § 25 Abs 6: Die Dreijahresfristen und die Dreimonatsfrist nach dem Vorliegen der Nachweise sind Fristen, vor deren Ablauf die Behörde handeln muss. Ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG), sagt der Text nicht, und Rechtsprechung dazu ist nicht abgefragt. Das Modell rechnet beide Lesarten: bis zum rechnerischen Ende ist die Maßnahme zulässig, am Tag des verschobenen Endes und davor offen, danach nicht mehr (`Rueckforderung.zulaessig_beispiele`, `Rueckforderung.zurueck_beispiele`).
* § 24 Abs 2 Satz 3: „nach Ablauf von drei Jahren nach dem jeweiligen Anspruchs- oder Leistungszeitraum“: Das Modell lässt die Frist am Tag gleichen Datums drei Jahre nach dem Ende des Zeitraums enden.
* § 25 Abs 1 Satz 3: Das Modell nimmt an, dass „bei Einstellung, Herabsetzung, Widerruf oder Berichtigung“ (Satz 1) auch für Satz 2 bis 5 gilt (`Rueckforderung.ersatzpflicht_beispiele`).
* § 25 Abs 2 Satz 2: „zumindest sechs Wochen“ und „für jede weitere Betretung ... acht Wochen“: Das Modell zählt die Betretungen seit dem Erwerb der letzten Anwartschaft (Eingabe).
* § 25 Abs 4 Satz 1: „die Hälfte des Leistungsbezuges freibleiben“: Bei ungeradem Cent-Betrag bleibt der größere Teil frei (`Rueckforderung.aufrechnung_beispiele`).

## Befunde

* **Einstellung, Bescheidbegehren und Außerkrafttreten (`Rueckforderung.folge_beispiele`, `Rueckforderung.begehren_beispiele`, `Rueckforderung.ausser_kraft_beispiele`, `Rueckforderung.massnahme_beispiele`).**
* **Die Dreijahresfrist mit offenem Bereich der Verlängerung (`Rueckforderung.zulaessig_beispiele`, `Rueckforderung.zurueck_beispiele`).**
* **Ersatzpflicht und Betragsgrenze bei Steuerbescheid (`Rueckforderung.ersatzpflicht_beispiele`, `Rueckforderung.betrag_beispiele`).**
* **Betretung, Sonderbeitrag und dritte Personen (`Rueckforderung.betretung_beispiele`, `Rueckforderung.sonderbeitrag_beispiele`, `Rueckforderung.dritte_beispiele`).**
* **Aufrechnung höchstens bis zur Hälfte (`Rueckforderung.aufrechnung_beispiele`, `Rueckforderung.aufrechnung_haelfte`).**

**Annahmen:** (1) Die Tatbestände des § 25 Abs 1 sind feststehende Tatsachen, mit Ausnahme der Wertung des Erkennenmüssens. (2) Die Vier-Wochen-Frist rechnet 28 Tage ab dem Tag nach der Zustellung und wird nach § 33 Abs 2 AVG verschoben; bei den Dreijahresfristen ist die Verschiebung offen. (3) Beträge sind Cent. (4) Die Zahl der Betretungen zählt seit dem Erwerb der letzten Anwartschaft.

## Mutationstest

Geprüft am 22. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 94 Mutanten, 87 gültig, 87 getötet, 0 überlebt, 7 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: sonderbeitragsGrundlage; gezielt von Hand mutiert (Anspruchslohn statt Kollektivvertragslohn, null statt Anspruchslohn): beide getötet.

## Nicht modelliert

* @nicht-modelliert art2p24/abs1/satz2: Mitteilungspflicht der Behörde (unverzüglich, an die zuletzt bekannte Zustelladresse): Verfahrenspflicht ohne Rechenfolge.
* @nicht-modelliert art2p24/abs1/satz5: Klarstellung, dass späterer Widerruf und Rückforderung nicht ausgeschlossen sind: keine eigene Rechenregel.
* @nicht-modelliert art2p25/abs2/satz5: Die Vorschreibung gilt als vollstreckbarer Titel: Vollstreckungsrecht ohne Rechenfolge.
* @nicht-modelliert art2p25/abs4/satz2: Ratenzahlung bei wirtschaftlicher Unmöglichkeit der Zahlung in einem Betrag: Ermessen der Geschäftsstelle ohne Rechenregel.
* @nicht-modelliert art2p25/abs4/satz3: Höhe der Raten nach den wirtschaftlichen Verhältnissen: Ermessen ohne Rechenregel.
* @nicht-modelliert art2p25/abs5: Keine Stundungszinsen: Verbot ohne Rechenwert.
* @nicht-modelliert art2p25/abs7/satz2: Anmerkung des RIS zur Aufhebung eines Absatzes: keine Rechtsregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25 AlVG | `folge_beispiele`, `begehren_beispiele`, `ausser_kraft_beispiele`, `massnahme_beispiele`, `zulaessig_beispiele`, `zurueck_beispiele`

namespace AustrianLawLean.AlVG.Rueckforderung

open AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 24: Einstellung, Neubemessung, Widerruf und Berichtigung -/

/-- Die Folge einer Änderung der Voraussetzungen (Abs 1 Satz 1). -/
inductive Folge where
  /-- Eine Voraussetzung ist weggefallen: einstellen. -/
  | einstellen
  /-- Eine für das Ausmaß maßgebende Voraussetzung hat sich geändert: neu bemessen. -/
  | neuBemessen
  /-- Es hat sich nichts geändert. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- Abs 1 Satz 1: Fällt eine Voraussetzung für den Anspruch weg, ist das Arbeitslosengeld einzustellen; ändert sich eine für das Ausmaß maßgebende
    Voraussetzung, ist neu zu bemessen. Fällt eine Voraussetzung weg, geht das Einstellen vor.
    @key art2p24/abs1/satz1 -/
def folge (voraussetzungWeggefallen ausmassGeaendert : Bool) : Folge :=
  if voraussetzungWeggefallen then .einstellen else if ausmassGeaendert then .neuBemessen else .unveraendert

/-- Abs 1 Satz 3: Binnen vier Wochen nach Zustellung der Mitteilung kann ein Bescheid begehrt werden (die Frist endet mit Ablauf des 28. Tages nach der Zustellung).
    @key art2p24/abs1/satz3 -/
def begehrenFristgerecht (zustellung begehren : Datum) : Bool :=
  Datum.le zustellung begehren && Datum.le begehren (fristendeAvg33 (Datum.plusTage zustellung 28))

/-- Abs 1 Satz 4: Wird auf ein fristgerechtes Begehren nicht binnen vier Wochen nach Einlangen ein Bescheid erlassen, tritt die Einstellung oder Neubemessung
    rückwirkend außer Kraft (und die vorenthaltene Leistung ist nachzuzahlen). `bescheid` ist der Tag des Bescheids, falls erlassen; `stichtag` der Tag der
    Beurteilung.
    @key art2p24/abs1/satz4 -/
def ausserKraft (zustellung begehren : Datum) (bescheid : Option Datum) (stichtag : Datum) : Bool :=
  begehrenFristgerecht zustellung begehren &&
    match bescheid with
    | some b => Datum.lt (fristendeAvg33 (Datum.plusTage begehren 28)) b
    | none => Datum.lt (fristendeAvg33 (Datum.plusTage begehren 28)) stichtag

/-- Die Maßnahme nach Abs 2 Satz 1 und 2. -/
inductive Massnahme where
  /-- Die Zuerkennung war gesetzlich nicht begründet: widerrufen. -/
  | widerruf
  /-- Die Bemessung war fehlerhaft: rückwirkend berichtigen. -/
  | berichtigung
  /-- Weder noch. -/
  | keine
  deriving DecidableEq, Repr

/-- Abs 2 Satz 1 und 2: Die Zuerkennung ist zu widerrufen, wenn sie gesetzlich nicht begründet war; war nur die Bemessung fehlerhaft, ist sie rückwirkend
    zu berichtigen.
    @key art2p24/abs2/satz1, art2p24/abs2/satz2 -/
def massnahme (zuerkennungBegruendet bemessungFehlerfrei : Bool) : Massnahme :=
  if !zuerkennungBegruendet then .widerruf else if !bemessungFehlerfrei then .berichtigung else .keine

/-- Ob die Nachweise rechtzeitig vorlagen. -/
inductive Nachweise where
  /-- Die Nachweise lagen vor Ablauf von drei Jahren vor (oder waren nicht erforderlich). -/
  | rechtzeitig
  /-- Die Nachweise liegen erst an diesem Tag vor. -/
  | spaeter (vorliegen : Datum)
  /-- Die Nachweise liegen noch nicht vor. -/
  | ausstehend
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 3 und 5, § 25 Abs 6 Satz 1 und 4: Ob eine Maßnahme für einen Leistungszeitraum, der am Tag `ende` endet, am Tag `tag` noch zulässig ist.
    Drei Jahre nach dem Zeitraum (bis zum Ablauf des Tages gleichen Datums) ist sie zulässig; endet die Frist an einem freien Tag, ist offen, ob sie auf den nächsten Werktag rückt (Lesart mit und ohne Verschiebung, siehe Spannungen). Danach nur, wenn die Nachweise nicht vor Ablauf der drei
    Jahre vorgelegt wurden (und können), und dann bis längstens drei Monate nach dem Vorliegen; wie weit die Verlängerung im Einzelnen reicht,
    sagt der Text nicht: zwischen dem Ende der drei Jahre und dem Ende der drei Monate ist es offen.
    @key art2p24/abs2/satz3, art2p24/abs2/satz5, art2p25/abs6/satz1, art2p25/abs6/satz4 -/
def zulaessig (ende : Datum) (nachweise : Nachweise) (tag : Datum) : Wertung :=
  Wertung.oder (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre ende 3) tag)
    (match nachweise with
    | .rechtzeitig => .nein
    | .spaeter vorliegen =>
      if Datum.le vorliegen (Datum.plusJahre ende 3) then .nein
      else Wertung.und .offen (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorliegen 3) tag)
    | .ausstehend => .offen)

/-- § 24 Abs 2 Satz 4, § 25 Abs 6 Satz 2 und 3: Auf Antrag (der Berichtigung, der Nachzahlung) oder bei Verfügung der Nachzahlung ist ein Tag nur zulässig, wenn er
    zum Zeitpunkt des Antrags (der Verfügung) nicht länger als drei Jahre zurückliegt (bei Ende an einem freien Tag offen, ob die Frist verschoben wird).
    @key art2p24/abs2/satz4, art2p25/abs6/satz2, art2p25/abs6/satz3 -/
def nichtLaengerAlsDreiJahreZurueck (tag zeitpunkt : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre tag 3) zeitpunkt

/-! ## § 25: Rückforderung -/

/-- Die Tatbestände des Abs 1, die zur Rückforderung führen. -/
structure Tatbestaende where
  /-- Satz 1: Der Bezug wurde durch unwahre Angaben oder Verschweigung maßgebender Tatsachen herbeigeführt. Nach VwGH Ra 2025/08/0044 setzt das zumindest bedingten Vorsatz voraus (siehe ‚Spannungen‘); `true` meint diese Tatsache samt Vorsatz. -/
  unwahreAngaben : Bool
  /-- Satz 1: Der Empfänger musste erkennen, dass die Leistung nicht oder nicht in dieser Höhe gebührte (Wertung; RS0050739). -/
  erkennenMusste : Wertung
  /-- Satz 2: Das Weiterbestehen des Beschäftigungsverhältnisses wurde im Fall des § 12 Abs 8 festgestellt, oder ein Beschäftigungsverhältnis wurde rückwirkend festgestellt oder vereinbart. -/
  beschaeftigungFestgestellt : Bool
  /-- Satz 3: Aus einem nachträglich vorgelegten Einkommensteuer- oder Umsatzsteuerbescheid ergibt sich ohne Verschulden, dass die Leistung nicht oder nicht in diesem Umfang gebührte. -/
  steuerbescheid : Bool
  /-- Satz 4: Nachträglich wird festgestellt, dass auf Grund einer Anrechnung nach § 21a keine oder nur eine niedrigere Leistung gebührt. -/
  anrechnungNach21a : Bool
  /-- Satz 5: Die Leistung wurde wegen aufschiebender Wirkung oder auf Grund einer nicht rechtskräftigen Entscheidung gewährt, und das Verfahren endete mit der Entscheidung, dass sie nicht oder nicht in diesem Umfang gebührte. -/
  aufschiebendeWirkung : Bool

/-- Abs 1 Satz 1 bis 5: Der Empfänger ist zum Ersatz zu verpflichten, wenn bei Einstellung, Herabsetzung, Widerruf oder Berichtigung einer der Tatbestände vorliegt.
    Es ist ohne Bedeutung, ob auch die Behörde ein Verschulden trifft (RS0050738), und nicht, ob der Rechtsweg offensteht (RS0045570).
    @key art2p25/abs1/satz1, art2p25/abs1/satz2, art2p25/abs1/satz3, art2p25/abs1/satz4, art2p25/abs1/satz5 -/
def ersatzPflicht (massnahmeGetroffen : Bool) (t : Tatbestaende) : Wertung :=
  Wertung.und (Wertung.ofBool massnahmeGetroffen)
    (Wertung.oder (Wertung.ofBool t.unwahreAngaben)
      (Wertung.oder t.erkennenMusste
        (Wertung.ofBool (t.beschaeftigungFestgestellt || t.steuerbescheid || t.anrechnungNach21a || t.aufschiebendeWirkung))))

/-- Abs 1 Satz 3: Beruht die Rückforderung nur auf dem nachträglich vorgelegten Steuerbescheid, darf der Rückforderungsbetrag das erzielte Einkommen nicht übersteigen.
    @key art2p25/abs1/satz3 -/
def rueckforderungsBetrag (nurSteuerbescheid : Bool) (unberechtigt einkommen : Nat) : Nat :=
  if nurSteuerbescheid then min unberechtigt einkommen else unberechtigt

/-- Abs 2 Satz 1: Wird ein Empfänger bei einer Tätigkeit nach § 12 Abs 3 lit a, b oder d durch öffentliche Organe betreten und hat er sie nicht unverzüglich angezeigt, gilt
    unwiderleglich, dass die Tätigkeit die Arbeitslosigkeit ausschließt.
    @key art2p25/abs2/satz1 -/
def schliesstArbeitslosigkeitAus (betretenBeiTaetigkeit nichtUnverzueglichAngezeigt : Bool) : Bool :=
  betretenBeiTaetigkeit && nichtUnverzueglichAngezeigt

/-- Abs 2 Satz 2: Zurückzufordern ist für zumindest sechs Wochen, für jede weitere Betretung bis zum Erwerb einer neuen Anwartschaft für acht Wochen
    (`none` ohne Betretung).
    @key art2p25/abs2/satz2 -/
def rueckforderungWochen (betretungen : Nat) : Option Nat :=
  if betretungen = 0 then none else if betretungen = 1 then some 6 else some 8

/-- Abs 2 Satz 3: Erfolgte in einem solchen Fall keine zeitgerechte Meldung des Dienstgebers an den Träger der Krankenversicherung, ist dem Dienstgeber ein
    Sonderbeitrag in der doppelten Höhe des Dienstgeber- und des Dienstnehmeranteils zur Arbeitslosenversicherung für acht Wochen vorzuschreiben
    (hier: die Höhe als Summe der doppelten Anteile; `none`, wenn kein solcher Fall vorliegt oder die Meldung zeitgerecht war).
    @key art2p25/abs2/satz3 -/
def sonderbeitragsHoehe (fall meldungZeitgerecht : Bool) (dienstgeberAnteil dienstnehmerAnteil : Nat) : Option Nat :=
  if fall && !meldungZeitgerecht then some (2 * (dienstgeberAnteil + dienstnehmerAnteil)) else none

/-- Abs 2 Satz 4: Die Bemessungsgrundlage ist der Kollektivvertragslohn, wenn kein Kollektivvertrag gilt, der Anspruchslohn.
    @key art2p25/abs2/satz4 -/
def sonderbeitragsGrundlage (kollektivvertragslohn : Option Nat) (anspruchslohn : Nat) : Nat :=
  match kollektivvertragslohn with
  | some l => l
  | none => anspruchslohn

/-- Abs 3: Eine dritte Person kann zum Ersatz verpflichtet werden, wenn sie eine ihr obliegende Anzeige vorsätzlich oder aus grober Fahrlässigkeit unterlassen oder falsche
    Angaben gemacht und dadurch einen unberechtigten Bezug verursacht hat. Das Ergebnis ist die Möglichkeit (der Text sagt „kann“). Ohne verursachten Bezug `nein`; bei Vorsatz oder grober
    Fahrlässigkeit `ja`, wenn die Anzeige unterlassen oder eine falsche Angabe gemacht wurde. Ohne Verschulden ist die unterlassene Anzeige `nein`; falsche Angaben sind `offen`, weil der
    Satzbau nicht sagt, ob das Verschulden auch für sie verlangt ist. `vorsatz` und `grobeFahrlaessigkeit` betreffen die jeweilige Handlung.
    @key art2p25/abs3 -/
def drittePersonErsatzMoeglich (anzeigeUnterlassen falscheAngaben vorsatz grobeFahrlaessigkeit bezugVerursacht : Bool) : Wertung :=
  if !bezugVerursacht then .nein
  else if vorsatz || grobeFahrlaessigkeit then Wertung.ofBool (anzeigeUnterlassen || falscheAngaben)
  else if falscheAngaben then .offen
  else .nein

/-- Abs 4 Satz 1 und Abs 7 Satz 1: Rückforderungen können auf zu erbringende Leistungen aufgerechnet werden, wenn dem Leistungsbezieher die Hälfte des
    Leistungsbezuges freibleibt; das gilt auch für unberechtigt bezogene Beihilfen. Der höchstens aufrechenbare Betrag (Cent).
    @key art2p25/abs4/satz1, art2p25/abs7/satz1 -/
def hoechstensAufrechenbar (leistung : Nat) : Nat := leistung / 2

/-! ## Beispiele und Sätze -/

/-- Befund: Wegfall geht vor Änderung. -/
theorem folge_beispiele :
    folge true false = .einstellen ∧ folge true true = .einstellen ∧ folge false true = .neuBemessen ∧ folge false false = .unveraendert := by decide

/-- Befund: Das Begehren innerhalb von vier Wochen (28 Tage) nach Zustellung. Fällt der 28. Tag auf einen Sonntag (Zustellung 1. 3. 2026), endet die
    Frist am Montag, dem 30. 3., und der 31. 3. ist zu spät. Zustellung am Samstag, dem 5. 12. 2026: der 28. Tag ist der Samstag 2. 1. 2027, die Frist läuft
    wegen des Feiertags am 1. 1. und des Wochenendes bis Montag, 4. 1. 2027; der 5. 1. ist zu spät. Ein gewöhnlicher Werktag als Fristende bleibt unverschoben
    (Zustellung 3. 3. 2026, der 28. Tag ist Dienstag, 31. 3.). Fällt der 28. Tag auf den Karfreitag (Zustellung 6. 3. 2026, der 3. 4.), geht die Frist über Wochenende und
    Ostermontag bis Dienstag, 7. 4. Fällt er auf den 24. Dezember
    (Zustellung 26. 11. 2026), geht die Frist über Weihnachten und das Wochenende bis Montag, 28. 12. -/
theorem begehren_beispiele :
    begehrenFristgerecht ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = true ∧ begehrenFristgerecht ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = false ∧
    begehrenFristgerecht ⟨2026, 12, 5⟩ ⟨2027, 1, 4⟩ = true ∧ begehrenFristgerecht ⟨2026, 12, 5⟩ ⟨2027, 1, 5⟩ = false ∧
    begehrenFristgerecht ⟨2026, 3, 3⟩ ⟨2026, 3, 31⟩ = true ∧ begehrenFristgerecht ⟨2026, 3, 3⟩ ⟨2026, 4, 1⟩ = false ∧
    begehrenFristgerecht ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = true ∧ begehrenFristgerecht ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩ = false ∧
    begehrenFristgerecht ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = true ∧ begehrenFristgerecht ⟨2026, 11, 26⟩ ⟨2026, 12, 29⟩ = false ∧
    begehrenFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = true ∧ begehrenFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = false ∧
    begehrenFristgerecht ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ begehrenFristgerecht ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false := by decide +kernel

/-- Befund: Ohne Bescheid binnen vier Wochen nach dem Begehren tritt die Einstellung rückwirkend außer Kraft; mit Bescheid am 28. Tag nicht. -/
theorem ausser_kraft_beispiele :
    ausserKraft ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ none ⟨2026, 4, 7⟩ = false ∧
    ausserKraft ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ none ⟨2026, 4, 8⟩ = true ∧
    ausserKraft ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ (some ⟨2026, 4, 7⟩) ⟨2026, 6, 1⟩ = false ∧
    ausserKraft ⟨2026, 3, 1⟩ ⟨2026, 3, 10⟩ (some ⟨2026, 4, 8⟩) ⟨2026, 6, 1⟩ = true ∧
    ausserKraft ⟨2026, 3, 1⟩ ⟨2026, 4, 10⟩ none ⟨2026, 9, 1⟩ = false ∧
    ausserKraft ⟨2026, 5, 20⟩ ⟨2026, 6, 2⟩ none ⟨2026, 6, 30⟩ = false ∧
    ausserKraft ⟨2026, 5, 20⟩ ⟨2026, 6, 2⟩ none ⟨2026, 7, 1⟩ = true ∧
    ausserKraft ⟨2026, 5, 20⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 6, 30⟩) ⟨2026, 9, 1⟩ = false ∧
    ausserKraft ⟨2026, 5, 20⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 7, 1⟩) ⟨2026, 9, 1⟩ = true := by decide +kernel

/-- Befund: Widerruf bei fehlender Begründung, Berichtigung bei fehlerhafter Bemessung. -/
theorem massnahme_beispiele :
    massnahme false true = .widerruf ∧ massnahme false false = .widerruf ∧ massnahme true false = .berichtigung ∧ massnahme true true = .keine := by decide

/-- Befund: Die Frist von drei Jahren nach dem Leistungszeitraum: der letzte Tag ist der Tag gleichen Datums; danach nur bei später vorliegenden Nachweisen, offen bis
    drei Monate nach dem Vorliegen, danach nicht mehr. Endet die Frist an einem freien Tag (Leistungszeitraum bis 31. 5. 2023: Sonntag, 31. 5. 2026), ist der Folgetag offen
    (mit oder ohne Verschiebung auf Montag, 1. 6.), der übernächste nicht mehr zulässig. Ebenso beim Ende der drei Monate nach dem Vorliegen (Vorliegen am 15. 8. 2026,
    Sonntag, 15. 11.: offen bis 16. 11., ab 17. 11. nein). -/
theorem zulaessig_beispiele :
    zulaessig ⟨2023, 5, 29⟩ .rechtzeitig ⟨2026, 5, 29⟩ = .ja ∧
    zulaessig ⟨2023, 5, 29⟩ .rechtzeitig ⟨2026, 5, 30⟩ = .nein ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 8, 12⟩) ⟨2026, 5, 29⟩ = .ja ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 8, 12⟩) ⟨2026, 5, 30⟩ = .offen ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 8, 12⟩) ⟨2026, 11, 12⟩ = .offen ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 8, 12⟩) ⟨2026, 11, 13⟩ = .nein ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 5, 20⟩) ⟨2026, 5, 30⟩ = .nein ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 5, 29⟩) ⟨2026, 5, 30⟩ = .nein ∧
    zulaessig ⟨2023, 5, 29⟩ (.spaeter ⟨2026, 5, 30⟩) ⟨2026, 5, 31⟩ = .offen ∧
    zulaessig ⟨2023, 5, 29⟩ .ausstehend ⟨2026, 5, 29⟩ = .ja ∧
    zulaessig ⟨2023, 5, 29⟩ .ausstehend ⟨2026, 5, 30⟩ = .offen ∧
    zulaessig ⟨2023, 5, 31⟩ .rechtzeitig ⟨2026, 5, 31⟩ = .ja ∧
    zulaessig ⟨2023, 5, 31⟩ .rechtzeitig ⟨2026, 6, 1⟩ = .offen ∧
    zulaessig ⟨2023, 5, 31⟩ .rechtzeitig ⟨2026, 6, 2⟩ = .nein ∧
    zulaessig ⟨2023, 5, 31⟩ (.spaeter ⟨2026, 8, 15⟩) ⟨2026, 11, 15⟩ = .offen ∧
    zulaessig ⟨2023, 5, 31⟩ (.spaeter ⟨2026, 8, 15⟩) ⟨2026, 11, 16⟩ = .offen ∧
    zulaessig ⟨2023, 5, 31⟩ (.spaeter ⟨2026, 8, 15⟩) ⟨2026, 11, 17⟩ = .nein := by decide +kernel

/-- Befund: Auf Antrag oder Verfügung höchstens drei Jahre zurück (am Tag gleichen Datums noch, einen Tag später nicht mehr); fällt der Tag gleichen Datums auf einen freien
    Tag, ist der Folgetag offen. -/
theorem zurueck_beispiele :
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 29⟩ ⟨2026, 5, 29⟩ = .ja ∧
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 29⟩ ⟨2026, 5, 30⟩ = .nein ∧
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 29⟩ ⟨2024, 1, 1⟩ = .ja ∧
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 31⟩ ⟨2026, 5, 31⟩ = .ja ∧
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 31⟩ ⟨2026, 6, 1⟩ = .offen ∧
    nichtLaengerAlsDreiJahreZurueck ⟨2023, 5, 31⟩ ⟨2026, 6, 2⟩ = .nein := by decide +kernel

/-- Befund: Die Ersatzpflicht: nur bei getroffener Maßnahme und einem Tatbestand; die Wertung „erkennen mußte“ darf offen bleiben, solange ein anderer Tatbestand
    feststeht. -/
theorem ersatzpflicht_beispiele :
    ersatzPflicht true ⟨true, .nein, false, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .ja, false, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, true, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, false, true, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, false, false, true, false⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, false, false, false, true⟩ = .ja ∧
    ersatzPflicht true ⟨false, .nein, false, false, false, false⟩ = .nein ∧
    ersatzPflicht false ⟨true, .ja, true, true, true, true⟩ = .nein ∧
    ersatzPflicht true ⟨false, .offen, false, false, false, false⟩ = .offen ∧
    ersatzPflicht true ⟨true, .offen, false, false, false, false⟩ = .ja ∧
    ersatzPflicht false ⟨false, .offen, false, false, false, false⟩ = .nein := by decide

/-- Befund: Bei einer Rückforderung nur wegen des Steuerbescheids ist der Betrag auf das erzielte Einkommen begrenzt. -/
theorem betrag_beispiele :
    rueckforderungsBetrag true 5000 3000 = 3000 ∧ rueckforderungsBetrag true 2000 3000 = 2000 ∧
    rueckforderungsBetrag false 5000 3000 = 5000 := by decide

/-- Befund: Die Betretung schließt die Arbeitslosigkeit nur ohne unverzügliche Anzeige aus; zurückgefordert wird für sechs, dann acht Wochen. -/
theorem betretung_beispiele :
    schliesstArbeitslosigkeitAus true true = true ∧ schliesstArbeitslosigkeitAus true false = false ∧
    schliesstArbeitslosigkeitAus false true = false ∧
    rueckforderungWochen 0 = none ∧ rueckforderungWochen 1 = some 6 ∧ rueckforderungWochen 2 = some 8 ∧ rueckforderungWochen 5 = some 8 := by decide

/-- Befund: Der Sonderbeitrag: nur bei verspäteter oder fehlender Meldung, doppelte Summe der Anteile; die Grundlage ist der Kollektivvertragslohn oder der Anspruchslohn. -/
theorem sonderbeitrag_beispiele :
    sonderbeitragsHoehe true false 3 3 = some 12 ∧ sonderbeitragsHoehe true true 3 3 = none ∧ sonderbeitragsHoehe false false 3 3 = none ∧
    sonderbeitragsGrundlage (some 2000) 1800 = 2000 ∧ sonderbeitragsGrundlage none 1800 = 1800 := by decide

/-- Befund: Die dritte Person: Anzeige unterlassen oder falsche Angaben, Verschulden, Bezug verursacht; falsche Angaben ohne Verschulden bleiben offen. -/
theorem dritte_beispiele :
    drittePersonErsatzMoeglich true false true false true = .ja ∧ drittePersonErsatzMoeglich true false false true true = .ja ∧
    drittePersonErsatzMoeglich false true true false true = .ja ∧ drittePersonErsatzMoeglich false true false true true = .ja ∧
    drittePersonErsatzMoeglich true false false false true = .nein ∧ drittePersonErsatzMoeglich false true false false true = .offen ∧
    drittePersonErsatzMoeglich true true false false true = .offen ∧ drittePersonErsatzMoeglich false false true true true = .nein ∧
    drittePersonErsatzMoeglich false false false false true = .nein ∧ drittePersonErsatzMoeglich true true true true false = .nein ∧
    drittePersonErsatzMoeglich false true false false false = .nein := by decide

/-- Befund: Aufrechenbar ist höchstens die Hälfte der Leistung; der Rest bleibt frei. -/
theorem aufrechnung_beispiele :
    hoechstensAufrechenbar 3000 = 1500 ∧ hoechstensAufrechenbar 3001 = 1500 ∧ hoechstensAufrechenbar 0 = 0 := by decide

/-- Befund: Der aufrechenbare Betrag lässt immer mindestens die Hälfte der Leistung frei. -/
theorem aufrechnung_haelfte (l : Nat) : hoechstensAufrechenbar l ≤ l - hoechstensAufrechenbar l := by
  unfold hoechstensAufrechenbar; omega

end AustrianLawLean.AlVG.Rueckforderung
