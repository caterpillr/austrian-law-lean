import AustrianLawLean.EStG.Werbungskosten
import AustrianLawLean.Grundlagen.Wertung

/-!
# Werbungskosten im Überblick (§ 16 EStG 1988)

Fassung: RIS, geltende Fassung seit 1. Jänner 2027, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 16 (`NOR40282687`; Vorfassung `NOR40282686`).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 16 `NOR40274823`.

Das Modul bringt die allgemeinen Regeln des § 16 (Abzugsfähigkeit, Renten, Krankenversicherung, Erstattungen, Grundanteil bei Gebäuden) und verbindet sie mit den Pauschalen des Moduls `AustrianLawLean.EStG.Werbungskosten` durch Sätze, die dessen Rechnungen für die Pendlerpauschale bestätigen.

Zitate:
* **§ 16 EStG 1988:**
  * § 16 Abs 1 Satz 1: „Werbungskosten sind die Aufwendungen oder Ausgaben zur Erwerbung, Sicherung oder Erhaltung der Einnahmen.“
  * § 16 Abs 1 Satz 2: „Aufwendungen und Ausgaben für den Erwerb oder Wertminderungen von Wirtschaftsgütern sind nur insoweit als Werbungskosten abzugsfähig, als dies im folgenden ausdrücklich zugelassen ist.“
  * § 16 Abs 1 Satz 3: „Hinsichtlich der durchlaufenden Posten ist § 4 Abs. 3 anzuwenden.“
  * § 16 Abs 1 Satz 4: „Werbungskosten sind bei der Einkunftsart abzuziehen, bei der sie erwachsen sind.“
  * § 16 Abs 1 Satz 5: „Werbungskosten sind auch:“
  * § 16 Abs 1 Z 1 Satz 1: „Schuldzinsen und auf besonderen Verpflichtungsgründen beruhende Renten und dauernde Lasten, soweit sie mit einer Einkunftsart in wirtschaftlichem Zusammenhang stehen.“
  * § 16 Abs 1 Z 1 Satz 2: „Abzuziehen sind auch Renten und dauernde Lasten sowie Abfindungen derselben, wenn die Renten und dauernden Lasten zum Erwerb einer Einkunftsquelle gedient haben.“
  * § 16 Abs 1 Z 1 Satz 3: „Ein Abzug ist jedoch nur insoweit zulässig, als die Summe der verausgabten Beträge (Renten, dauernde Lasten, gänzliche oder teilweise Abfindungen derselben sowie allfällige Einmalzahlungen) den Wert der Gegenleistung (§ 29 Z 1) übersteigt.“
  * § 16 Abs 1 Z 2: „Abgaben und Versicherungsbeiträge, soweit sie sich auf Wirtschaftsgüter beziehen, die dem Steuerpflichtigen zur Einnahmenerzielung dienen.“
  * § 16 Abs 1 Z 3 lit a: „Pflichtbeiträge zu gesetzlichen Interessenvertretungen auf öffentlich-rechtlicher Grundlage sowie Betriebsratsumlagen.“
  * § 16 Abs 1 Z 3 lit b Satz 1: „Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden und Interessenvertretungen.“
  * § 16 Abs 1 Z 3 lit b Satz 2: „Die Beiträge sind nur unter folgenden Voraussetzungen abzugsfähig:“
  * § 16 Abs 1 Z 3 lit b Strich 1: „Die Berufsverbände und Interessenvertretungen müssen sich nach ihrer Satzung und tatsächlichen Geschäftsführung ausschließlich oder überwiegend mit der Wahrnehmung der beruflichen Interessen ihrer Mitglieder befassen.“
  * § 16 Abs 1 Z 3 lit b Strich 2: „Die Beiträge können nur in angemessener, statutenmäßig festgesetzter Höhe abgezogen werden.“
  * § 16 Abs 1 Z 4 lit a: „Beiträge des Versicherten zur Pflichtversicherung in der gesetzlichen Sozialversicherung.“
  * § 16 Abs 1 Z 4 lit b: „Beiträge zu den zusätzlichen Pensionsversicherungen, die vom Pensionsinstitut der Linz AG, vom Pensionsinstitut für Verkehr und öffentliche Einrichtungen und nach der Bundesforste-Dienstordnung durchgeführt werden.“
  * § 16 Abs 1 Z 4 lit c: „Pensions(Provisions)pflichtbeiträge der Bediensteten der Gebietskörperschaften und Pflichtbeiträge der Bediensteten öffentlich-rechtlicher Körperschaften zu Versorgungseinrichtungen, soweit auf Grund öffentlich-rechtlicher Vorschriften eine Verpflichtung zur Teilnahme an einer solchen Versorgungseinrichtung besteht.“
  * § 16 Abs 1 Z 4 lit d: „Beiträge auf Grund gesetzlicher Verpflichtungen der von § 25 Abs. 1 Z 4 und § 29 Z 4 erfaßten Personen.“
  * § 16 Abs 1 Z 4 lit e Satz 1: „Pflichtbeiträge zu Versorgungs- und Unterstützungseinrichtungen der Kammern der selbständig Erwerbstätigen, soweit diese Einrichtungen der Kranken-, Unfall-, Alters-, Invaliditäts- und Hinterbliebenenversorgung dienen; weiters Beiträge zu einer inländischen gesetzlichen Krankenversicherung sowie Beiträge zu einer Krankenversicherung auf Grund einer in- oder ausländischen gesetzlichen Versicherungspflicht.“
  * § 16 Abs 1 Z 4 lit e Satz 2: „Beiträge zu Einrichtungen, die der Krankenversorgung dienen, Beiträge zu inländischen gesetzlichen Krankenversicherungen sowie Beiträge zu einer Krankenversicherung auf Grund einer in- oder ausländischen gesetzlichen Versicherungspflicht sind nur insoweit abzugsfähig, als sie der Höhe nach insgesamt Pflichtbeiträgen in der gesetzlichen Sozialversicherung entsprechen.“
  * § 16 Abs 1 Z 4 lit f: „Beiträge von Arbeitnehmern zu einer ausländischen Pflichtversicherung, die einer inländischen gesetzlichen Sozialversicherung entspricht.“
  * § 16 Abs 1 Z 4 lit g Satz 1: „Beiträge von Grenzgängern zu einer inländischen oder ausländischen gesetzlichen Krankenversicherung.“
  * § 16 Abs 1 Z 4 lit g Satz 2: „Grenzgänger sind im Inland ansässige Arbeitnehmer, die im Ausland ihren Arbeitsort haben und sich in der Regel an jedem Arbeitstag von ihrem Wohnort dorthin begeben.“
  * § 16 Abs 1 Z 4 lit h: „Beiträge von Arbeitnehmern zu ausländischen Pensionskassen, die auf Grund einer ausländischen gesetzlichen Verpflichtung zu leisten sind.“
  * § 16 Abs 1 Z 5: „Von Arbeitnehmern beim Steuerabzug vom Arbeitslohn entrichtete Wohnbauförderungsbeiträge im Sinne des Bundesgesetzes über die Einführung eines Wohnbauförderungsbeitrages, BGBl. Nr. 13/1952.“
  * § 16 Abs 1 Z 6 Satz 1: „Ausgaben des Steuerpflichtigen für Fahrten zwischen Wohnung und Arbeitsstätte.“
  * § 16 Abs 1 Z 6 Satz 2: „Für die Berücksichtigung dieser Aufwendungen gilt:“
  * § 16 Abs 1 Z 6 lit a Satz 1: „Diese Ausgaben sind durch den Verkehrsabsetzbetrag (§ 33 Abs. 5 Z 1) abgegolten.“
  * § 16 Abs 1 Z 6 lit a Satz 2: „Nach Maßgabe der lit. b bis j steht zusätzlich ein Pendlerpauschale sowie nach Maßgabe des § 33 Abs. 5 Z 4 ein Pendlereuro zu.“
  * § 16 Abs 1 Z 6 lit a Satz 3: „Mit dem Verkehrsabsetzbetrag, dem Pendlerpauschale und dem Pendlereuro sind alle Ausgaben für Fahrten zwischen Wohnung und Arbeitsstätte abgegolten.“
  * § 16 Abs 1 Z 6 lit b: „Wird dem Arbeitnehmer ein arbeitgebereigenes Kraftfahrzeug für Fahrten zwischen Wohnung und Arbeitsstätte zur Verfügung gestellt, steht kein Pendlerpauschale zu; dies gilt nicht wenn ein arbeitgebereigenes Fahrrad oder Elektrofahrrad zur Verfügung gestellt wird.“
  * § 16 Abs 1 Z 6 lit c: „Beträgt die Entfernung zwischen Wohnung und Arbeitsstätte mindestens 20 km und ist die Benützung eines Massenbeförderungsmittels zumutbar, beträgt das Pendlerpauschale: Bei mindestens 20 km bis 40 km 696 Euro jährlich, bei mehr als 40 km bis 60 km 1 356 Euro jährlich, bei mehr als 60 km 2 016 Euro jährlich.“
  * § 16 Abs 1 Z 6 lit d: „Ist dem Arbeitnehmer die Benützung eines Massenbeförderungsmittels zwischen Wohnung und Arbeitsstätte zumindest hinsichtlich der halben Entfernung nicht zumutbar, beträgt das Pendlerpauschale abweichend von lit. c: Bei mindestens 2 km bis 20 km 372 Euro jährlich, bei mehr als 20 km bis 40 km 1 476 Euro jährlich, bei mehr als 40 km bis 60 km 2 568 Euro jährlich, bei mehr als 60 km 3 672 Euro jährlich.“
  * § 16 Abs 1 Z 6 lit e Satz 1: „Voraussetzung für die Berücksichtigung eines Pendlerpauschales gemäß lit. c oder d ist, dass der Arbeitnehmer an mindestens elf Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte fährt.“
  * § 16 Abs 1 Z 6 lit e Satz 2: „Ist dies nicht der Fall gilt Folgendes:“
  * § 16 Abs 1 Z 6 lit e Strich 1 Satz 1: „Fährt der Arbeitnehmer an mindestens acht Tagen, aber an nicht mehr als zehn Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte, steht das jeweilige Pendlerpauschale zu zwei Drittel zu.“
  * § 16 Abs 1 Z 6 lit e Strich 1 Satz 2: „Werden Fahrtkosten als Familienheimfahrten berücksichtigt, steht kein Pendlerpauschale für die Wegstrecke vom Familienwohnsitz (§ 20 Abs. 1 Z 2 lit. e) zur Arbeitsstätte zu.“
  * § 16 Abs 1 Z 6 lit e Strich 2 Satz 1: „Fährt der Arbeitnehmer an mindestens vier Tagen, aber an nicht mehr als sieben Tagen im Kalendermonat von der Wohnung zur Arbeitsstätte, steht das jeweilige Pendlerpauschale zu einem Drittel zu.“
  * § 16 Abs 1 Z 6 lit e Strich 2 Satz 2: „Werden Fahrtkosten als Familienheimfahrten berücksichtigt, steht kein Pendlerpauschale für die Wegstrecke vom Familienwohnsitz (§ 20 Abs. 1 Z 2 lit. e) zur Arbeitsstätte zu.“
  * § 16 Abs 1 Z 6 lit e Schlussteil: „Einem Steuerpflichtigen steht im Kalendermonat höchstens ein Pendlerpauschale in vollem Ausmaß zu.“
  * § 16 Abs 1 Z 6 lit f: „Bei Vorliegen mehrerer Wohnsitze ist für die Berechnung des Pendlerpauschales entweder der zur Arbeitsstätte nächstgelegene Wohnsitz oder der Familienwohnsitz (§ 20 Abs. 1 Z 2 lit. e) maßgeblich.“
  * § 16 Abs 1 Z 6 lit g Satz 1: „Für die Inanspruchnahme des Pendlerpauschales hat der Arbeitnehmer dem Arbeitgeber auf einem amtlichen Formular eine Erklärung über das Vorliegen der Voraussetzungen abzugeben oder elektronisch zu übermitteln.“
  * § 16 Abs 1 Z 6 lit g Satz 2: „Der Arbeitgeber hat die Erklärung des Arbeitnehmers zum Lohnkonto (§ 76) zu nehmen.“
  * § 16 Abs 1 Z 6 lit g Satz 3: „Änderungen der Verhältnisse für die Berücksichtigung des Pendlerpauschales muss der Arbeitnehmer dem Arbeitgeber innerhalb eines Monates melden.“
  * § 16 Abs 1 Z 6 lit h: „Das Pendlerpauschale ist auch für Feiertage sowie für Lohnzahlungszeiträume zu berücksichtigen, in denen sich der Arbeitnehmer im Krankenstand oder Urlaub befindet.“
  * § 16 Abs 1 Z 6 lit i Satz 1: „Liegen bei einem Arbeitnehmer die Voraussetzungen für die Berücksichtigung eines Pendlerpauschales vor, gilt bezüglich § 26 Z 5 Folgendes:“
  * § 16 Abs 1 Z 6 lit i lit aa Satz 1: „Nutzt der Arbeitnehmer an der Mehrzahl der Arbeitstage im Lohnzahlungszeitraum einen Werkverkehr gemäß § 26 Z 5 lit. a, steht ein Pendlerpauschale nur für jene Wegstrecke zu, die nicht von § 26 Z 5 lit. a umfasst ist.“
  * § 16 Abs 1 Z 6 lit i lit aa Satz 2: „Kostenbeiträge des Arbeitnehmers für die Beförderung im Werkverkehr stellen Werbungskosten dar.“
  * § 16 Abs 1 Z 6 lit i lit aa Satz 3: „Das zustehende Pendlerpauschale und ein zu leistender Kostenbeitrag sind dabei insgesamt mit der Höhe des sich aus lit. c, d oder e ergebenden Betrages für die Gesamtstrecke zwischen Wohnung und Arbeitsstätte begrenzt.“
  * § 16 Abs 1 Z 6 lit i lit bb Satz 1: „Bei Zuwendungen gemäß § 26 Z 5 lit. b vermindert sich das Pendlerpauschale gemäß lit. c, d oder e um die vom Arbeitgeber getragenen Kosten.“
  * § 16 Abs 1 Z 6 lit i lit bb Satz 2: „Die Zuwendungen sind verhältnismäßig auf den gesamten Zeitraum der Gültigkeit der Wochen-, Monats- oder Jahreskarte zu verteilen.“
  * § 16 Abs 1 Z 6 lit j: „Der Bundesminister für Finanzen wird ermächtigt, Kriterien zur Festlegung der Entfernung und der Zumutbarkeit der Benützung eines Massenverkehrsmittels mit Verordnung festzulegen.“
  * § 16 Abs 1 Z 7 Satz 1: „Ausgaben für Arbeitsmittel (zB Werkzeug und Berufskleidung).“
  * § 16 Abs 1 Z 7 Satz 2: „Ausgaben für digitale Arbeitsmittel zur Verwendung eines in der Wohnung eingerichteten Arbeitsplatzes sind um ein Telearbeitspauschale gemäß § 26 Z 9 und Werbungskosten gemäß Z 7a lit. b zu kürzen.“
  * § 16 Abs 1 Z 7 Satz 3: „Ist die Nutzungsdauer der Arbeitsmittel länger als ein Jahr, ist Z 8 anzuwenden.“
  * § 16 Abs 1 Z 7a Satz 1: „Ausgaben und Beträge eines Arbeitnehmers, bei dem keine Ausgaben für ein Arbeitszimmer gemäß § 20 Abs. 1 Z 2 lit. d berücksichtigt werden:“
  * § 16 Abs 1 Z 7a lit a Satz 1: „Ausgaben für ergonomisch geeignetes Mobiliar (insbesondere Schreibtisch, Drehstuhl, Beleuchtung) für einen vom Arbeitnehmer in der Wohnung eingerichteten Arbeitsplatz bis zu insgesamt 300 Euro (Höchstbetrag pro Kalenderjahr), wenn der Arbeitnehmer zumindest 26 Telearbeitstage gemäß § 26 Z 9 lit. a im Kalenderjahr geleistet hat.“
  * § 16 Abs 1 Z 7a lit a Satz 2: „Übersteigen die Anschaffungs- oder Herstellungskosten insgesamt den Höchstbetrag, kann der Überschreitungsbetrag innerhalb des Höchstbetrages jeweils ab dem Folgejahr geltend gemacht werden. Z 8 ist nicht anzuwenden.“
  * § 16 Abs 1 Z 7a lit b: „Soweit das Telearbeitspauschale gemäß § 26 Z 9 lit. a den Höchstbetrag von drei Euro pro Telearbeitstag nicht erreicht, die Differenz auf drei Euro.“
  * § 16 Abs 1 Z 8 Satz 1: „Absetzungen für Abnutzungen und für Substanzverringerungen (§§ 7 und 8).“
  * § 16 Abs 1 Z 8 Satz 2: „Gehört ein abnutzbares Wirtschaftsgut (insbesondere Gebäude) nicht zu einem Betriebsvermögen, gilt für die Bemessung der Absetzung für Abnutzung oder Substanzverringerung Folgendes:“
  * § 16 Abs 1 Z 8 lit a Satz 1: „Grundsätzlich sind die tatsächlichen Anschaffungs- oder Herstellungskosten zu Grunde zu legen.“
  * § 16 Abs 1 Z 8 lit a Satz 2: „Bei der Ermittlung der Anschaffungs- oder Herstellungskosten sind § 6 Z 11 und 12 zu berücksichtigen.“
  * § 16 Abs 1 Z 8 lit a Satz 3: „§ 13 ist anzuwenden.“
  * § 16 Abs 1 Z 8 lit b: „Wird ein Wirtschaftsgut unentgeltlich erworben, ist die Absetzung für Abnutzung des Rechtsvorgängers fortzusetzen.“
  * § 16 Abs 1 Z 8 lit c Satz 1: „Wird ein zum 31. März 2012 nicht steuerverfangenes Grundstück im Sinne des § 30 Abs. 1 erstmalig zur Erzielung von Einkünften verwendet, können auf Antrag der Bemessung der Absetzung für Abnutzung die fiktiven Anschaffungskosten zum Zeitpunkt der erstmaligen Nutzung zur Einkünfteerzielung zu Grunde gelegt werden.“
  * § 16 Abs 1 Z 8 lit c Satz 2: „Dies gilt entsprechend, wenn ein unentgeltlich erworbenes Gebäude vom Rechtsvorgänger vor dem 1. Jänner 2013 letztmalig zur Erzielung von Einkünften genutzt wurde.“
  * § 16 Abs 1 Z 8 lit d Satz 1: „Bei Gebäuden, die der Erzielung von Einkünften aus Vermietung und Verpachtung dienen, können ohne Nachweis der Nutzungsdauer jährlich 1,5% der Bemessungsgrundlage (lit. a bis c) als Absetzung für Abnutzung geltend gemacht werden.“
  * § 16 Abs 1 Z 8 lit d Satz 2: „Ohne Nachweis eines anderen Aufteilungsverhältnisses sind von den Anschaffungskosten eines bebauten Grundstückes 40% als Anteil des Grund und Bodens auszuscheiden.“
  * § 16 Abs 1 Z 8 lit d Satz 3: „Dies gilt nicht, wenn die tatsächlichen Verhältnisse offenkundig erheblich davon abweichen.“
  * § 16 Abs 1 Z 8 lit d Satz 4: „Der Bundesminister für Finanzen wird ermächtigt, an Hand geeigneter Kriterien (z. B. Lage, Bebauung) abweichende Aufteilungsverhältnisse von Grund und Boden und Gebäude im Verordnungswege festzulegen.“
  * § 16 Abs 1 Z 8 lit e: „Im Jahr der erstmaligen Berücksichtigung der Absetzung für Abnutzung beträgt diese abweichend von lit. d höchstens das Dreifache und im darauffolgenden Jahr höchstens das Zweifache des Prozentsatzes gemäß lit. d. § 7 Abs. 2 ist nicht anzuwenden.“
  * § 16 Abs 1 Z 9 Satz 1: „Mehraufwendungen des Steuerpflichtigen für Verpflegung und Unterkunft bei ausschließlich beruflich veranlassten Reisen.“
  * § 16 Abs 1 Z 9 Satz 2: „Diese Aufwendungen sind ohne Nachweis ihrer Höhe als Werbungskosten anzuerkennen, soweit sie die sich aus § 26 Z 4 ergebenden Beträge nicht übersteigen.“
  * § 16 Abs 1 Z 9 Satz 3: „Dabei steht das volle Tagesgeld für 24 Stunden zu.“
  * § 16 Abs 1 Z 9 Satz 4: „Höhere Aufwendungen für Verpflegung sind nicht zu berücksichtigen.“
  * § 16 Abs 1 Z 10 Satz 1: „Aufwendungen für Aus- und Fortbildungsmaßnahmen im Zusammenhang mit der vom Steuerpflichtigen ausgeübten oder einer damit verwandten beruflichen Tätigkeit und Aufwendungen für umfassende Umschulungsmaßnahmen, die auf eine tatsächliche Ausübung eines anderen Berufes abzielen.“
  * § 16 Abs 1 Z 10 Satz 2: „Aufwendungen für Nächtigungen sind jedoch höchstens im Ausmaß des den Bundesbediensteten zustehenden Nächtigungsgeldes der Höchststufe bei Anwendung des § 13 Abs. 7 der Reisegebührenvorschrift zu berücksichtigen.“
  * § 16 Abs 1 Z 11 Satz 1: „Aufwendungen für die berufliche Nutzung eines Kraftfahrzeuges, Kraftrades oder Fahrrades für Fahrten, die nicht die Strecke zwischen Wohnung und Arbeitsstätte betreffen.“
  * § 16 Abs 1 Z 11 Satz 2: „§ 4 Abs. 4 Z 6 zweiter Satz gilt entsprechend.“
  * § 16 Abs 1 Z 12 Satz 1: „Aufwendungen für die berufliche Nutzung einer Fahrkarte für ein Massenbeförderungsmittel für Fahrten, die nicht die Strecke zwischen Wohnung und Arbeitsstätte betreffen.“
  * § 16 Abs 1 Z 12 Satz 2: „§ 26 Z 4 lit. f gilt entsprechend.“
  * § 16 Abs 2 Satz 1: „Zu den Werbungskosten zählt auch die Erstattung (Rückzahlung) von Einnahmen, sofern weder der Zeitpunkt des Zufließens der Einnahmen noch der Zeitpunkt der Erstattung willkürlich festgesetzt wurde.“
  * § 16 Abs 2 Satz 2: „Steht ein Arbeitnehmer in einem aufrechten Dienstverhältnis zu jenem Arbeitgeber, dem er Arbeitslohn zu erstatten (rückzuzahlen) hat, so hat der Arbeitgeber die Erstattung (Rückzahlung) beim laufenden Arbeitslohn als Werbungskosten zu berücksichtigen.“
  * § 16 Abs 3 Satz 1: „Für Werbungskosten, die bei nichtselbständigen Einkünften erwachsen, ist ohne besonderen Nachweis ein Pauschbetrag von 132 Euro jährlich abzusetzen.“
  * § 16 Abs 3 Satz 2: „Dies gilt nicht, wenn diese Einkünfte den Anspruch auf den Pensionistenabsetzbetrag (§ 33 Abs. 6 und § 57 Abs. 4) begründen.“
  * § 16 Abs 3 Satz 3: „Der Abzug des Pauschbetrages darf nicht zu einem Verlust aus nichtselbständiger Arbeit führen.“
  * § 16 Abs 3 Satz 4: „Ohne Anrechnung auf den Pauschbetrag sind abzusetzen:“
  * § 16 Abs 3 Strich 1: „Werbungskosten im Sinne des Abs. 1 Z 3 mit Ausnahme der Betriebsratsumlagen“
  * § 16 Abs 3 Strich 2: „Werbungskosten im Sinne des Abs. 1 Z 4, 5 und 7a“
  * § 16 Abs 3 Strich 3: „der Pauschbetrag gemäß Abs. 1 Z 6“
  * § 16 Abs 3 Strich 4: „dem Arbeitnehmer für den Werkverkehr erwachsende Kosten (Abs. 1 Z 6 lit. i letzter Satz) und“
  * § 16 Abs 3 Strich 5: „Werbungskosten im Sinne des Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt. Zu § 16: Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen.

## Befunde

* **Pendlerpauschale (`kleines_pendlerpauschale_stufen`, `grosses_pendlerpauschale_stufen`, `dienstwagen_kein_pendlerpauschale`):** Die Stufen des Gesetzes stimmen mit der bestehenden Rechnung überein.
* **Arbeitgeberkarte (`arbeitgeberkarte_zehrt_pauschale_auf`):** Eine Fahrkarte des Arbeitgebers mindert das Pauschale.
* **Grundanteil (`grundanteil_beispiele`) und Gebäudeabsetzung ohne Nachweis (`gebaeude_afa_beispiele`):** 40 Prozent bzw. 15 Promille.

**Annahmen:** Beträge in Cent; die Verkehrsabsetzbeträge und Pauschalen des § 26 sind Eingaben. Die Rundung (40 Prozent Grundanteil, 1,5 Prozent Gebäudeabsetzung, Zwölftel des Monatspauschales im bestehenden Modul) ist abgerundet. Renten und dauernde Lasten: Die Beschränkung auf den die Gegenleistung übersteigenden Betrag gilt nur beim Erwerb einer Einkunftsquelle (Satz 2 und 3). Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Die Sätze zu den Pendlerpauschalen, den Fahrtagen, dem Mobiliar und dem Pauschbetrag prüfen Grenzfälle von Definitionen des bestehenden Moduls `AustrianLawLean.EStG.Werbungskosten`, das hier nicht verändert wird; Mutanten dieser Datei können sie nicht brechen, sie erscheinen deshalb unter ‚Sätze ohne brechenden Mutanten‘. Sie sind echte Grenzfallprüfungen gegen den Wortlaut, keine Abschriften. `bemessungsgrundlageUnentgeltlichCent` ist eine bewusste Durchreichung ohne gültigen Mutanten.

## Nicht modelliert

* @nicht-modelliert p16/abs1/satz3: Verweis auf § 4 Abs 3 für durchlaufende Posten; die Rechnung steht in `AustrianLawLean.EStG.Gewinnermittlung.gewinnOhneDurchlauf`, hier ohne eigene Regel.
* @nicht-modelliert p16/abs1/satz4: Zuordnungsregel: Werbungskosten sind bei der Einkunftsart abzuziehen, bei der sie erwachsen sind; sie hat keine Zahl und keinen Rechenschritt, nur eine Zuordnung zur Einkunftsart (siehe `AustrianLawLean.EStG.Verlustausgleich` für den Ausgleich).
* @nicht-modelliert p16/abs1/satz5: Einleitungssatz zu den Z 1 bis 12 der besonderen Werbungskosten.
* @nicht-modelliert p16/abs1/z2: Abgaben und Versicherungsbeiträge, soweit sie sich auf Wirtschaftsgüter beziehen, die der Einnahmenerzielung dienen: Zusammenhang mit der Einnahmenerzielung ist Wertung ohne Zahl.
* @nicht-modelliert p16/abs1/z3: Pflichtbeiträge zu gesetzlichen Interessenvertretungen, Betriebsratsumlagen und Beiträge zu Berufsverbänden unter den Voraussetzungen Satzungszweck und angemessene, statutenmäßig festgesetzte Höhe: Abzugsfähigkeit hängt an der Satzung des Verbands, die nicht Eingabe ist; Beträge sind nicht begrenzt.
* @nicht-modelliert p16/abs1/z4/lita: Pflichtbeiträge zur gesetzlichen Sozialversicherung: Abzugsfähigkeit dem Grunde nach ohne Betragsgrenze; die Höhe ist Eingabe, keine Rechenregel.
* @nicht-modelliert p16/abs1/z4/litb: Beiträge zu zusätzlichen Pensionsversicherungen bestimmter Einrichtungen (Pensionsinstitute, Bundesforste-Dienstordnung): Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z4/litc: Pensionspflichtbeiträge der Bediensteten der Gebietskörperschaften und Pflichtbeiträge zu Versorgungseinrichtungen: Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z4/litd: Beiträge auf Grund gesetzlicher Verpflichtungen der von § 25 Abs 1 Z 4 und § 29 Z 4 erfassten Personen: Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z4/lite/satz1: Pflichtbeiträge zu Versorgungseinrichtungen der Kammern der Selbständigen, Beiträge zu inländischen gesetzlichen Krankenversicherungen: Abzug dem Grunde nach; die Begrenzung in Satz 2 ist in `AustrianLawLean.EStG.WerbungskostenAllgemein.krankenversicherungAbzugCent` modelliert.
* @nicht-modelliert p16/abs1/z4/litf: Beiträge von Arbeitnehmern zu einer ausländischen Pflichtversicherung, die einer inländischen gesetzlichen Sozialversicherung entspricht: Entsprechung ist Wertung, Abzug dem Grunde nach.
* @nicht-modelliert p16/abs1/z4/litg: Beiträge von Grenzgängern zu einer inländischen oder ausländischen gesetzlichen Krankenversicherung und Begriff des Grenzgängers (tägliche Fahrt zum ausländischen Arbeitsort): Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z4/lith: Beiträge von Arbeitnehmern zu ausländischen Pensionskassen auf Grund ausländischer gesetzlicher Verpflichtung: Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z5: Vom Arbeitgeber beim Lohnsteuerabzug entrichtete Wohnbauförderungsbeiträge nach dem Wohnbauförderungsbeitragsgesetz: Abzug dem Grunde nach ohne Betragsgrenze.
* @nicht-modelliert p16/abs1/z6/satz1: Obersatz: Ausgaben für Fahrten zwischen Wohnung und Arbeitsstätte.
* @nicht-modelliert p16/abs1/z6/satz2: Einleitungssatz zu lit a bis j.
* @nicht-modelliert p16/abs1/z6/lita: Abgeltung der Fahrtausgaben durch Verkehrsabsetzbetrag, Pendlerpauschale und Pendlereuro (lit a): Abgeltungswirkung; die Beträge regelt `AustrianLawLean.EStG.Werbungskosten` und der Verkehrsabsetzbetrag in `AustrianLawLean.EStG.Absetzbetraege`.
* @nicht-modelliert p16/abs1/z6/lite/strich1/satz2: Familienheimfahrten: Wird bei Familienheimfahrten ein Fahrtkostenabzug berücksichtigt, steht kein Pendlerpauschale für die Strecke zum Familienwohnsitz zu: Der Abzug der Familienheimfahrten ist in § 20 geregelt, der nicht in diesem Paket steht.
* @nicht-modelliert p16/abs1/z6/lite/strich2/satz2: Familienheimfahrten: wie bei den acht bis zehn Tagen, kein Pendlerpauschale für die Strecke zum Familienwohnsitz (§ 20 Abs 1 Z 2 lit e, nicht in diesem Paket).
* @nicht-modelliert p16/abs1/z6/litf: Bei mehreren Wohnsitzen ist der nächstgelegene Wohnsitz oder der Familienwohnsitz maßgeblich: Wahl zwischen Wohnsitzen; die Entfernung ist Eingabe, die Wahl nicht modelliert.
* @nicht-modelliert p16/abs1/z6/litg: Erklärung des Arbeitnehmers an den Arbeitgeber (amtliches Formular), Aufnahme zum Lohnkonto und Meldung von Änderungen innerhalb eines Monats: Verfahrens- und Meldepflichten.
* @nicht-modelliert p16/abs1/z6/lith: Das Pendlerpauschale ist auch für Feiertage und für Zeiträume mit Krankenstand oder Urlaub zu berücksichtigen: Das Modell zählt Fahrtage je Monat nach lit e; die Regel ist als Klarstellung nicht eigens gerechnet.
* @nicht-modelliert p16/abs1/z6/liti/satz1: Einleitungssatz zu sublit aa und bb (Werkverkehr und Zuwendungen nach § 26 Z 5).
* @nicht-modelliert p16/abs1/z6/liti/litaa: Werkverkehr: Bei Nutzung an der Mehrzahl der Arbeitstage steht Pendlerpauschale nur für die nicht erfasste Strecke zu, Kostenbeiträge sind Werbungskosten, Obergrenze Gesamtstrecke: Die Teilstrecken des Werkverkehrs (§ 26 Z 5 lit a) sind nicht Eingabe.
* @nicht-modelliert p16/abs1/z6/liti/litbb/satz2: Zuwendungen für Wochen-, Monats- oder Jahreskarten sind verhältnismäßig auf den Gültigkeitszeitraum zu verteilen: Verteilung nach der Gültigkeit der Karte, die nicht Eingabe ist; die jährliche Kürzung ist in `AustrianLawLean.EStG.Werbungskosten.jahrespauschaleCent` gerechnet.
* @nicht-modelliert p16/abs1/z6/litj: Verordnungsermächtigung ohne Rechenregel im Gesetz; die Verordnung ist nicht Teil dieses Moduls.
* @nicht-modelliert p16/abs1/z7/satz1: Ausgaben für Arbeitsmittel (Werkzeug, Berufskleidung): Abzug dem Grunde nach ohne Betragsgrenze; Beispiele ohne Zahl.
* @nicht-modelliert p16/abs1/z7/satz2: Bei Nutzungsdauer von mehr als einem Jahr ist Z 8 anzuwenden (Absetzung für Abnutzung): Verweis auf `AustrianLawLean.EStG.AbsetzungAbnutzung.linearJahrCent` ohne eigene Regel.
* @nicht-modelliert p16/abs1/z7a/satz2: Überschreitungsbetrag über 300 Euro kann ab dem Folgejahr innerhalb des Höchstbetrags geltend gemacht werden; Z 8 ist nicht anzuwenden: Mehrjähriger Vortrag, der den Verlauf früherer Jahre als Eingabe braucht; im Modell `AustrianLawLean.EStG.Werbungskosten` als nicht modelliert vermerkt.
* @nicht-modelliert p16/abs1/z8/satz1: Absetzungen für Abnutzung und Substanzverringerung (§§ 7 und 8): Verweis auf §§ 7 und 8.
* @nicht-modelliert p16/abs1/z8/satz2: Einleitungssatz zu lit a bis e für nicht zu einem Betriebsvermögen gehörende abnutzbare Wirtschaftsgüter.
* @nicht-modelliert p16/abs1/z8/lita: Bemessungsgrundlage: tatsächliche Anschaffungs- oder Herstellungskosten, Beachtung von § 6 Z 11 und 12 und Anwendung von § 13: Verweise ohne eigene Zahl (§ 13 ist in `AustrianLawLean.EStG.AbsetzungAbnutzung.geringwertigesWirtschaftsgut` gerechnet).
* @nicht-modelliert p16/abs1/z8/litc: Fiktive Anschaffungskosten bei erstmaliger Nutzung eines zum 31. März 2012 nicht steuerverfangenen Grundstücks auf Antrag: Bewertung zum Zeitpunkt der Nutzung, Eingabe des Marktwerts ist nicht modelliert (Altvermögen siehe `AustrianLawLean.EStG.Altbestand`).
* @nicht-modelliert p16/abs1/z8/litd/satz4: Verordnungsermächtigung ohne Rechenregel im Gesetz; die Verordnung ist nicht Teil dieses Moduls.
* @nicht-modelliert p16/abs1/z9: Mehraufwendungen für Verpflegung und Unterkunft bei beruflich veranlassten Reisen ohne Nachweis bis zu den Beträgen des § 26 Z 4 (Tagesgeld für 24 Stunden): Die Beträge stehen in § 26 und nicht in diesem Paket; Satz 4 schließt höhere Verpflegungsaufwendungen aus, Beträge sind nicht Eingabe.
* @nicht-modelliert p16/abs1/z10: Aus- und Fortbildungsmaßnahmen und umfassende Umschulungsmaßnahmen: Zusammenhang mit der ausgeübten Tätigkeit ist Wertung; Nächtigungsaufwand höchstens im Ausmaß des Nächtigungsgeldes der Höchststufe nach der Reisegebührenvorschrift, die nicht im Modell steht.
* @nicht-modelliert p16/abs1/z11: Aufwendungen für die berufliche Nutzung eines Fahrzeugs für andere Fahrten als zwischen Wohnung und Arbeitsstätte; Satz 2 verweist auf § 4 Abs 4 Z 6 zweiter Satz (nicht in diesem Paket).
* @nicht-modelliert p16/abs1/z12: Aufwendungen für die berufliche Nutzung einer Fahrkarte für ein Massenbeförderungsmittel; Satz 2 verweist auf § 26 Z 4 lit f (nicht in diesem Paket).
* @nicht-modelliert p16/abs2/satz2: Pflicht des Arbeitgebers, die Erstattung beim laufenden Arbeitslohn als Werbungskosten zu berücksichtigen, wenn ein aufrechtes Dienstverhältnis besteht: Lohnverrechnungspflicht ohne Rechenregel.

**Ab der Veranlagung 2027** (`NOR40282687`, § 124b Z 497 und 506): Z 7a lit b und die Kürzung digitaler Arbeitsmittel entfallen (`telearbeitDifferenzImJahrCent`, `digitaleArbeitsmittelAbzugImJahrCent`). BGBl. I Nr. 129/2026 ergänzt Z 6 lit e: „Hat der Arbeitnehmer mit dem Arbeitgeber Telearbeit vereinbart (zB gemäß § 2h des Arbeitsvertragsrechts-Anpassungsgesetzes – AVRAG, BGBl. Nr. 459/1993), kann bei der Ermittlung des zustehenden Ausmaßes auf diese Vereinbarung abgestellt werden, sofern die Telearbeitstage nicht aufgezeichnet werden.“ (Ermessen, nicht modelliert).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 EStG 1988 (Werbungskosten im Überblick) | `renten_grenze`, `krankenversicherung_hoechstens`, `erstattung_beispiele`

namespace AustrianLawLean.EStG.WerbungskostenAllgemein

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EStG.Werbungskosten

/-! ## Begriff (§ 16 Abs 1 Satz 1 bis 5, Z 1 und Z 4) -/

/-- Aufwendungen und Ausgaben für den Erwerb oder Wertminderungen von Wirtschaftsgütern sind nur insoweit als
    Werbungskosten abzugsfähig, als dies im Folgenden ausdrücklich zugelassen ist.
    @key p16/abs1/satz1
    @key p16/abs1/satz2 -/
def erwerbAbzugsfaehig (ausdruecklichZugelassen : Bool) : Bool := ausdruecklichZugelassen

/-- Renten und dauernde Lasten, die zum Erwerb einer Einkunftsquelle gedient haben (Z 1 Satz 2 und 3): Ein Abzug ist nur
    insoweit zulässig, als die Summe der verausgabten Beträge den Wert der Gegenleistung (§ 29 Z 1) übersteigt (Cent). Für
    Renten und dauernde Lasten aus anderen besonderen Verpflichtungsgründen (Satz 1) gilt die Beschränkung nicht: Dort ist die
    verausgabte Summe abzugsfähig, soweit ein wirtschaftlicher Zusammenhang mit einer Einkunftsart besteht (Wertung, hier
    Eingabe).
    @key p16/abs1/z1/satz1
    @key p16/abs1/z1/satz2
    @key p16/abs1/z1/satz3 -/
def abzugsfaehigeRentenCent (zumErwerbEinerEinkunftsquelle : Bool) (summeVerausgabtCent wertGegenleistungCent : Nat) : Nat :=
  if zumErwerbEinerEinkunftsquelle then summeVerausgabtCent - wertGegenleistungCent else summeVerausgabtCent

/-- Grenzfall: Beim Erwerb einer Einkunftsquelle ist eine Summe genau in Höhe der Gegenleistung nicht abzugsfähig, ein Cent
    mehr schon; sonst ist die Summe abzugsfähig. -/
theorem renten_grenze :
    abzugsfaehigeRentenCent true 1000000 1000000 = 0 ∧ abzugsfaehigeRentenCent true 1000001 1000000 = 1 ∧
      abzugsfaehigeRentenCent true 500000 1000000 = 0 ∧ abzugsfaehigeRentenCent false 500000 1000000 = 500000 := by decide

/-- Beiträge zu Einrichtungen der Krankenversorgung, zu inländischen gesetzlichen Krankenversicherungen und zu Krankenversicherungen auf
    Grund einer gesetzlichen Versicherungspflicht sind nur insoweit abzugsfähig, als sie der Höhe nach insgesamt
    Pflichtbeiträgen in der gesetzlichen Sozialversicherung entsprechen (Cent).
    @key p16/abs1/z4/lite/satz2 -/
def krankenversicherungAbzugCent (beitraegeCent entsprechenderPflichtbeitragCent : Nat) : Nat :=
  min beitraegeCent entsprechenderPflichtbeitragCent

/-- Der Abzug übersteigt weder die Beiträge noch den entsprechenden Pflichtbeitrag. -/
theorem krankenversicherung_hoechstens (b p : Nat) :
    krankenversicherungAbzugCent b p ≤ b ∧ krankenversicherungAbzugCent b p ≤ p := by
  unfold krankenversicherungAbzugCent; omega

/-- Die Erstattung (Rückzahlung) von Einnahmen zählt zu den Werbungskosten, sofern weder der Zeitpunkt des Zufließens der
    Einnahmen noch der Zeitpunkt der Erstattung willkürlich festgesetzt wurde. „Willkürlich“ ist eine Wertung; steht eine
    Willkür fest, ist die Antwort „nein“.
    @key p16/abs2/satz1 -/
def erstattungIstWerbungskosten (zuflussWillkuerlich erstattungWillkuerlich : Wertung) : Wertung :=
  if zuflussWillkuerlich = .ja || erstattungWillkuerlich = .ja then .nein
  else if zuflussWillkuerlich = .offen || erstattungWillkuerlich = .offen then .offen
  else .ja

/-- Beispiele: Keine Willkür: ja; Willkür beim Zufluss: nein, auch wenn die Erstattung offen ist; sonst offen. -/
theorem erstattung_beispiele :
    erstattungIstWerbungskosten .nein .nein = .ja ∧ erstattungIstWerbungskosten .ja .offen = .nein ∧
      erstattungIstWerbungskosten .nein .offen = .offen ∧ erstattungIstWerbungskosten .offen .ja = .nein := by decide

/-! ## Fahrten zwischen Wohnung und Arbeitsstätte (Z 6), Verweis auf `AustrianLawLean.EStG.Werbungskosten` -/

/-- lit c: Das kleine Pendlerpauschale beträgt bei mindestens 20 km bis 40 km 696 Euro, bei mehr als 40 km bis 60 km 1 356 Euro,
    bei mehr als 60 km 2 016 Euro jährlich; unter 20 km gibt es keines. Die Stufen sind in
    `AustrianLawLean.EStG.Werbungskosten.jahrespauschaleEuro` modelliert; hier die Grenzfälle beidseitig.
    @key p16/abs1/z6/litc -/
theorem kleines_pendlerpauschale_stufen :
    jahrespauschaleEuro .klein 19999 = 0 ∧ jahrespauschaleEuro .klein 20000 = 696 ∧ jahrespauschaleEuro .klein 40000 = 696 ∧
      jahrespauschaleEuro .klein 40001 = 1356 ∧ jahrespauschaleEuro .klein 60000 = 1356 ∧ jahrespauschaleEuro .klein 60001 = 2016 := by
  decide

/-- lit d: Das große Pendlerpauschale beträgt bei mindestens 2 km bis 20 km 372 Euro, bei mehr als 20 km bis 40 km 1 476 Euro,
    bei mehr als 40 km bis 60 km 2 568 Euro, bei mehr als 60 km 3 672 Euro jährlich.
    @key p16/abs1/z6/litd -/
theorem grosses_pendlerpauschale_stufen :
    jahrespauschaleEuro .gross 1999 = 0 ∧ jahrespauschaleEuro .gross 2000 = 372 ∧ jahrespauschaleEuro .gross 20000 = 372 ∧
      jahrespauschaleEuro .gross 20001 = 1476 ∧ jahrespauschaleEuro .gross 40000 = 1476 ∧ jahrespauschaleEuro .gross 40001 = 2568 ∧
      jahrespauschaleEuro .gross 60000 = 2568 ∧ jahrespauschaleEuro .gross 60001 = 3672 := by decide

/-- lit b: Mit einem arbeitgebereigenen Kraftfahrzeug für die Fahrten steht kein Pendlerpauschale zu.
    @key p16/abs1/z6/litb -/
theorem dienstwagen_kein_pendlerpauschale (art : Pendlerart) (meter tage : Nat) :
    monatspauschaleCent true art meter tage = 0 := dienstwagen_kein_pauschale art meter tage

/-- lit e: Das Pendlerpauschale steht an mindestens elf Tagen im Kalendermonat voll, an acht bis zehn Tagen zu zwei Dritteln,
    an vier bis sieben Tagen zu einem Drittel zu, sonst nicht.
    @key p16/abs1/z6/lite/satz1
    @key p16/abs1/z6/lite/satz2
    @key p16/abs1/z6/lite/strich1/satz1
    @key p16/abs1/z6/lite/strich2/satz1 -/
theorem pendlerpauschale_fahrtage :
    fahrtageAnteil 11 = (1, 1) ∧ fahrtageAnteil 10 = (2, 3) ∧ fahrtageAnteil 8 = (2, 3) ∧
      fahrtageAnteil 7 = (1, 3) ∧ fahrtageAnteil 4 = (1, 3) ∧ fahrtageAnteil 3 = (0, 1) := fahrtage_stufen

/-- lit i sublit bb: Das Pendlerpauschale vermindert sich um die vom Arbeitgeber getragenen Kosten einer Wochen-, Monats- oder
    Jahreskarte; Beispiel: Zahlt der Arbeitgeber die Jahreskarte in Höhe des kleinen Pauschales (696 Euro), bleibt nichts.
    @key p16/abs1/z6/liti/litbb/satz1 -/
theorem arbeitgeberkarte_zehrt_pauschale_auf :
    jahrespauschaleCent false .klein 35000 zwoelfMalVoll 69600 = 0 ∧ jahrespauschaleCent false .klein 35000 zwoelfMalVoll 0 = 69600 ∧
      jahrespauschaleCent false .klein 35000 zwoelfMalVoll 10000 = 59600 := by decide

/-! ## Arbeitsmittel und Mobiliar (Z 7 und Z 7a) -/

/-- Z 7a lit a: Ausgaben für ergonomisch geeignetes Mobiliar bis zu insgesamt 300 Euro je Kalenderjahr, wenn zumindest 26
    Telearbeitstage geleistet wurden. Grenzfälle: 25 Tage nichts, 26 Tage bis 300 Euro, 30 000 Cent Höchstbetrag.
    @key p16/abs1/z7a/satz1 -/
theorem mobiliar_grenzfaelle :
    mobiliarCent 25 100000 = 0 ∧ mobiliarCent 26 100000 = 30000 ∧ mobiliarCent 26 30000 = 30000 ∧
      mobiliarCent 26 29999 = 29999 := by
  decide

/-- Z 7a lit b: Soweit das Telearbeitspauschale den Höchstbetrag von drei Euro je Telearbeitstag nicht erreicht, die Differenz
    auf drei Euro (Cent; Pauschale je Tag und Zahl der Tage).
    Vorfassung bis zur Veranlagung 2026, im geltenden Text ohne Stelle. -/
def telearbeitDifferenzCent (pauschaleJeTagCent telearbeitstage : Nat) : Nat := (300 - pauschaleJeTagCent) * telearbeitstage

/-- Beispiel: Bei einem Pauschale von 2,50 Euro je Tag und 20 Tagen fehlen 10 Euro; erreicht es drei Euro, nichts. -/
theorem telearbeit_beispiele :
    telearbeitDifferenzCent 250 20 = 1000 ∧ telearbeitDifferenzCent 300 20 = 0 ∧ telearbeitDifferenzCent 0 1 = 300 := by decide

/-! ## Absetzung für Abnutzung bei Einkünften ohne Betriebsvermögen (Z 8) -/

/-- Ohne Nachweis eines anderen Aufteilungsverhältnisses sind von den Anschaffungskosten eines bebauten Grundstückes 40 Prozent
    als Anteil des Grund und Bodens auszuscheiden; das gilt nicht, wenn die tatsächlichen Verhältnisse offenkundig erheblich
    davon abweichen (Wertung). Ergebnis: der Anteil von Grund und Boden in Cent; `none`, wenn er nach den tatsächlichen
    Verhältnissen oder offen zu bestimmen ist.
    @key p16/abs1/z8/litd/satz2
    @key p16/abs1/z8/litd/satz3 -/
def grundAnteilCent (anschaffungskostenCent : Nat) (nachgewiesenerAnteilCent : Option Nat) (offenkundigErheblichAbweichend : Wertung) :
    Option Nat :=
  match nachgewiesenerAnteilCent with
  | some g => some g
  | none =>
    match offenkundigErheblichAbweichend with
    | .nein => some (anschaffungskostenCent * 40 / 100)
    | _ => none

/-- Ein Nachweis geht dem Pauschalsatz von 40 Prozent vor; ohne Nachweis und ohne offenkundige Abweichung gilt er. -/
theorem grundanteil_beispiele :
    grundAnteilCent 30000000 none .nein = some 12000000 ∧ grundAnteilCent 30000000 (some 9000000) .ja = some 9000000 ∧
      grundAnteilCent 30000000 none .ja = none ∧ grundAnteilCent 30000000 none .offen = none := by decide

/-- Bei Gebäuden, die der Erzielung von Einkünften aus Vermietung und Verpachtung dienen, können ohne Nachweis der
    Nutzungsdauer jährlich 1,5 Prozent der Bemessungsgrundlage als Absetzung geltend gemacht werden (Cent, abgerundet).
    @key p16/abs1/z8/litd/satz1 -/
def gebaeudeAfaOhneNachweisCent (bemessungsgrundlageCent : Nat) : Nat := bemessungsgrundlageCent * 15 / 1000

/-- Im Jahr der erstmaligen Berücksichtigung beträgt die Absetzung abweichend von lit d höchstens das Dreifache, im darauf
    folgenden Jahr höchstens das Zweifache des Prozentsatzes (Promille: 45 und 30); für spätere Jahre sagt lit e nichts
    (`none`; dort gilt lit d mit 15 Promille).
    @key p16/abs1/z8/lite -/
def hoechstsatzPromilleNachJahr (jahrNrSeitErstmaligerBeruecksichtigung : Nat) : Option Nat :=
  if jahrNrSeitErstmaligerBeruecksichtigung = 1 then some 45
  else if jahrNrSeitErstmaligerBeruecksichtigung = 2 then some 30
  else none

/-- Beispiel: 1,5 Prozent von 300 000 Euro sind 4 500 Euro; im ersten Jahr höchstens das Dreifache (13 500 Euro), im zweiten
    das Zweifache; im dritten Jahr trifft lit e nichts. -/
theorem gebaeude_afa_beispiele :
    gebaeudeAfaOhneNachweisCent 30000000 = 450000 ∧ hoechstsatzPromilleNachJahr 1 = some 45 ∧
      hoechstsatzPromilleNachJahr 2 = some 30 ∧ hoechstsatzPromilleNachJahr 3 = none ∧
      30000000 * 45 / 1000 = 3 * gebaeudeAfaOhneNachweisCent 30000000 := by decide

/-- Wird ein Wirtschaftsgut unentgeltlich erworben, ist die Absetzung für Abnutzung des Rechtsvorgängers fortzusetzen: Die
    Bemessungsgrundlage ist die des Rechtsvorgängers (Cent).
    @key p16/abs1/z8/litb -/
def bemessungsgrundlageUnentgeltlichCent (rechtsvorgaengerBemessungsgrundlageCent : Nat) : Nat := rechtsvorgaengerBemessungsgrundlageCent

/-! ## Pauschbetrag (Abs 3), Verweis auf `AustrianLawLean.EStG.Werbungskosten` -/

/-- Satz 1: Der Pauschbetrag beträgt 132 Euro jährlich; der Abzug darf nach Satz 3 nicht zu einem Verlust aus nichtselbständiger
    Arbeit führen, und er entfällt nach Satz 2 bei Anspruch auf den Pensionistenabsetzbetrag. Die Rechnung steht in
    `AustrianLawLean.EStG.Werbungskosten.werbungskostenAbzugCent`.
    @key p16/abs3/satz1
    @key p16/abs3/satz2
    @key p16/abs3/satz3 -/
theorem pauschbetrag_132_pensionist_kein_verlust :
    pauschbetragCent = 13200 ∧
      werbungskostenAbzugCent { bezuegeCent := 3000000, ohneAnrechnungCent := 150000, nachgewiesenCent := 0 } = 13200 ∧
      werbungskostenAbzugCent { bezuegeCent := 3000000, ohneAnrechnungCent := 150000, nachgewiesenCent := 0, pensionist := true } = 0 ∧
      einkuenfteCent { bezuegeCent := 10000, ohneAnrechnungCent := 0, nachgewiesenCent := 0 } = 0 := by decide

/-- Satz 4: Ohne Anrechnung auf den Pauschbetrag sind abzusetzen (unter anderem Beiträge nach Z 3 und Z 4, der Pauschbetrag
    nach Z 6, Kosten des Werkverkehrs, Erstattungen nach Abs 2): Sie mindern die Einkünfte vor dem Pauschbetrag.
    @key p16/abs3/satz4
    @key p16/abs3/strich1
    @key p16/abs3/strich2
    @key p16/abs3/strich3
    @key p16/abs3/strich4
    @key p16/abs3/strich5 -/
theorem ohne_anrechnung_mindert_einkuenfte_vor_pauschbetrag (e : Eingabe) :
    einkuenfteVorCent e = (e.bezuegeCent : Int) - e.ohneAnrechnungCent := rfl

/-- Nur ausdrücklich zugelassene Aufwendungen sind abzugsfähig. -/
theorem erwerb_nur_wenn_zugelassen : erwerbAbzugsfaehig true = true ∧ erwerbAbzugsfaehig false = false := ⟨rfl, rfl⟩

/-- Die Telearbeitsdifferenz: Differenz auf drei Euro je Tag, nie negativ. -/
theorem telearbeit_weitere_beispiele :
    telearbeitDifferenzCent 299 1 = 1 ∧ telearbeitDifferenzCent 301 5 = 0 ∧ telearbeitDifferenzCent 0 2 = 600 := by decide

/-- Erstattungen: jede einzelne Willkür schließt aus, jede einzelne offene Frage lässt offen. -/
theorem erstattung_alle_faelle :
    erstattungIstWerbungskosten .ja .nein = .nein ∧ erstattungIstWerbungskosten .nein .ja = .nein ∧
      erstattungIstWerbungskosten .offen .nein = .offen ∧ erstattungIstWerbungskosten .nein .offen = .offen ∧
      erstattungIstWerbungskosten .nein .nein = .ja ∧ erstattungIstWerbungskosten .offen .offen = .offen := by decide

/-- Ausgaben für digitale Arbeitsmittel zur Verwendung eines in der Wohnung eingerichteten Arbeitsplatzes sind um das
    Telearbeitspauschale (§ 26 Z 9) und die Werbungskosten nach Z 7a lit b zu kürzen (Cent; nie unter null). Beide Beträge sind
    Eingaben.
    Vorfassung bis zur Veranlagung 2026, im geltenden Text ohne Stelle. -/
def digitaleArbeitsmittelAbzugCent (ausgabenCent telearbeitspauschaleCent z7aLitbCent : Nat) : Nat :=
  ausgabenCent - telearbeitspauschaleCent - z7aLitbCent

/-- Grenzfälle der Kürzung. -/
theorem digitale_arbeitsmittel_beispiele :
    digitaleArbeitsmittelAbzugCent 1000 300 200 = 500 ∧ digitaleArbeitsmittelAbzugCent 500 300 200 = 0 ∧
      digitaleArbeitsmittelAbzugCent 100 300 200 = 0 ∧ digitaleArbeitsmittelAbzugCent 1000 0 0 = 1000 := by decide

/-- Einem Steuerpflichtigen steht im Kalendermonat höchstens ein Pendlerpauschale in vollem Ausmaß zu: Bei mehreren Strecken
    zählt das höchste (Cent).
    @key p16/abs1/z6/lite/s1 -/
def hoechstesPendlerpauschaleImMonatCent (pauschalenCent : List Nat) : Nat := pauschalenCent.foldl max 0

/-- Beispiele: Das höchste von mehreren, kein Pauschale bei keiner Strecke. -/
theorem hoechstes_pauschale_beispiele :
    hoechstesPendlerpauschaleImMonatCent [10000, 30000, 20000] = 30000 ∧ hoechstesPendlerpauschaleImMonatCent [] = 0 ∧
      hoechstesPendlerpauschaleImMonatCent [5] = 5 := by decide

/-- Rundung (Annahme: abgerundet): 40 Prozent von 101 Cent sind 40 Cent (nicht 41), 15 Promille von 101 Cent sind 1 Cent
    (nicht 2). -/
theorem rundung_abgerundet :
    grundAnteilCent 101 none .nein = some 40 ∧ gebaeudeAfaOhneNachweisCent 101 = 1 ∧ gebaeudeAfaOhneNachweisCent 133 = 1 := by decide

/-! ## Ab 2027 ohne Telearbeitspauschale (BGBl. I Nr. 62/2026, § 124b Z 497) -/

/-- § 16 Abs 1 Z 7a lit b entfällt ab der Veranlagung 2027: Bis 2026 die Differenz auf drei Euro, ab 2027 nichts. -/
def telearbeitDifferenzImJahrCent (jahr pauschaleJeTagCent telearbeitstage : Nat) : Nat :=
  if jahr < 2027 then telearbeitDifferenzCent pauschaleJeTagCent telearbeitstage else 0

/-- § 16 Abs 1 Z 7: Ab 2027 werden digitale Arbeitsmittel nicht mehr um das Telearbeitspauschale und die
    Werbungskosten nach Z 7a lit b gekürzt. -/
def digitaleArbeitsmittelAbzugImJahrCent (jahr ausgabenCent telearbeitspauschaleCent z7aLitbCent : Nat) : Nat :=
  if jahr < 2027 then digitaleArbeitsmittelAbzugCent ausgabenCent telearbeitspauschaleCent z7aLitbCent
  else ausgabenCent

theorem telearbeit_entfaellt_2027 :
    telearbeitDifferenzImJahrCent 2026 250 20 = 1000 ∧ telearbeitDifferenzImJahrCent 2027 250 20 = 0 ∧
    digitaleArbeitsmittelAbzugImJahrCent 2026 1000 300 200 = 500 ∧
    digitaleArbeitsmittelAbzugImJahrCent 2027 1000 300 200 = 1000 := by decide

end AustrianLawLean.EStG.WerbungskostenAllgemein
