import AustrianLawLean.Grundlagen.Wertung

/-!
# Einkunftsarten, Einkommen und zeitliche Zuordnung (§§ 2, 15, 19, 21, 22, 23 EStG 1988)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 2 (`NOR40246516`), § 15 (`NOR40282694`), § 19 (`NOR40246107`), § 21 (`NOR40218825`), § 23 (`NOR40078674`), § 22 (`NOR40254896`, abgerufen am 28. Dezember 2026).
Zitate ohne Änderungsvermerk wurden am 15. Dezember 2026 gelesen, damals: § 15 `NOR40254894`.

Das Modul beantwortet, welche Einkunftsart vorliegt und wie das Einkommen aus den Einkünften entsteht (§ 2), was Einnahmen und geldwerte Vorteile sind (§ 15), wann sie zufließen (§ 19), was zu den Einkünften aus Land- und Forstwirtschaft (§ 21) und aus Gewerbebetrieb (§ 23) zählt. Wertungen des Gesetzes (Gewinnabsicht, gewichtiger Grund, kurze Zeit) bleiben Eingaben vom Typ `Wertung`.

Zitate:
* **§ 22 Z 1 lit a EStG 1988:**
  * Satz 2: „Dazu zählen auch Einkünfte aus Stipendien für eine der genannten Tätigkeiten, wenn diese wirtschaftlich einen Einkommensersatz darstellen und keine Einkünfte aus nichtselbständiger Arbeit sind.“
  * Satz 3: „Stipendien stellen keinen wirtschaftlichen Einkommensersatz dar, soweit sie jährlich insgesamt nicht höher sind als die Studienbeihilfe nach Selbsterhalt gemäß § 31 Abs. 4 des Studienförderungsgesetzes 1992.“
* **§ 2 EStG 1988:**
  * § 2 Abs 1: „Der Einkommensteuer ist das Einkommen zugrunde zu legen, das der Steuerpflichtige innerhalb eines Kalenderjahres bezogen hat.“
  * § 2 Abs 2: „Einkommen ist der Gesamtbetrag der Einkünfte aus den im Abs. 3 aufgezählten Einkunftsarten nach Ausgleich mit Verlusten, die sich aus einzelnen Einkunftsarten ergeben, und nach Abzug der Sonderausgaben (§ 18) und außergewöhnlichen Belastungen (§§ 34 und 35) sowie des Freibetrags nach § 105.“
  * § 2 Abs 2a Satz 1: „Weder ausgleichsfähig noch gemäß § 18 Abs. 6 vortragsfähig sind negative Einkünfte“
  * § 2 Abs 2a Strich 1 Satz 1: „aus einer Beteiligung an Gesellschaften oder Gemeinschaften, wenn das Erzielen steuerlicher Vorteile im Vordergrund steht.“
  * § 2 Abs 2a Strich 1 Satz 2: „Dies ist insbesondere dann der Fall, wenn“
  * § 2 Abs 2a Strich 1 Strich 1: „der Erwerb oder das Eingehen derartiger Beteiligungen allgemein angeboten wird“
  * § 2 Abs 2a Strich 1 Strich 2: „und auf der Grundlage des angebotenen Gesamtkonzeptes aus derartigen Beteiligungen ohne Anwendung dieser Bestimmung Renditen erreichbar wären, die nach Steuern mehr als das Doppelte der entsprechenden Renditen vor Steuern betragen,“
  * § 2 Abs 2a Strich 2: „aus Betrieben, deren Unternehmensschwerpunkt(e) im Verwalten unkörperlicher Wirtschaftsgüter oder in der gewerblichen Vermietung von Wirtschaftsgütern gelegen ist.“
  * § 2 Abs 2a Schlussteil: „Solche negativen Einkünfte sind mit positiven Einkünften aus dieser Betätigung oder diesem Betrieb frühestmöglich zu verrechnen.“
  * § 2 Abs 3 Satz 1: „Der Einkommensteuer unterliegen nur:“
  * § 2 Abs 3 Z 1: „Einkünfte aus Land- und Forstwirtschaft (§ 21),“
  * § 2 Abs 3 Z 2: „Einkünfte aus selbständiger Arbeit (§ 22),“
  * § 2 Abs 3 Z 3: „Einkünfte aus Gewerbebetrieb (§ 23),“
  * § 2 Abs 3 Z 4: „Einkünfte aus nichtselbständiger Arbeit (§ 25),“
  * § 2 Abs 3 Z 5: „Einkünfte aus Kapitalvermögen (§ 27),“
  * § 2 Abs 3 Z 6: „Einkünfte aus Vermietung und Verpachtung (§ 28),“
  * § 2 Abs 3 Z 7: „sonstige Einkünfte im Sinne des § 29.“
  * § 2 Abs 4 Satz 1: „Einkünfte im Sinne des Abs. 3 sind:“
  * § 2 Abs 4 Z 1: „Der Gewinn (§§ 4 bis 14) bei Land- und Forstwirtschaft, selbständiger Arbeit und Gewerbebetrieb.“
  * § 2 Abs 4 Z 2: „Der Überschuss der Einnahmen über die Werbungskosten (§§ 15 und 16) bei den anderen Einkunftsarten.“
  * § 2 Abs 4 Schlussteil Satz 1: „Als gewerbliche Einkünfte (Abs. 3 Z 3) gelten stets und in vollem Umfang Einkünfte aus der Tätigkeit der offenen Gesellschaften, Kommanditgesellschaften und anderer Gesellschaften, bei denen die Gesellschafter als Mitunternehmer eines Gewerbebetriebes anzusehen sind.“
  * § 2 Abs 4 Schlussteil Satz 2: „Betriebsstätten von nach bürgerlichem Recht nicht rechtsfähigen Personenvereinigungen gelten anteilig als Betriebsstätten der Mitglieder, wenn sich ihr alleiniger Zweck auf die Erfüllung eines einzigen Werkvertrages oder Werklieferungsvertrages beschränkt und der mit dem Auftraggeber bei Auftragsvergabe vereinbarte Auftragswert 700 000 Euro (ohne Umsatzsteuer) nicht übersteigt.“
  * § 2 Abs 4a Satz 1: „Einkünfte aus einer Tätigkeit als organschaftlicher Vertreter einer Körperschaft sowie aus einer höchstpersönlichen Tätigkeit sind der leistungserbringenden natürlichen Person zuzurechnen, wenn die Leistung von einer Körperschaft abgerechnet wird, die unter dem Einfluss dieser Person steht und über keinen eigenständigen, sich von dieser Tätigkeit abhebenden Betrieb verfügt.“
  * § 2 Abs 4a Satz 2: „Höchstpersönliche Tätigkeiten sind nur solche als Künstler, Schriftsteller, Wissenschaftler, Sportler und Vortragender.“
  * § 2 Abs 5 Satz 1: „Gewinnermittlungszeitraum ist das Wirtschaftsjahr.“
  * § 2 Abs 5 Satz 2: „Das Wirtschaftsjahr deckt sich grundsätzlich mit dem Kalenderjahr.“
  * § 2 Abs 5 Satz 3: „Buchführende Land- und Forstwirte und rechnungslegungspflichtige Gewerbetreibende (§ 5) dürfen jedoch ein vom Kalenderjahr abweichendes Wirtschaftsjahr haben; in diesem Fall ist der Gewinn bei Ermittlung des Einkommens für jenes Kalenderjahr zu berücksichtigen, in dem das Wirtschaftsjahr endet.“
  * § 2 Abs 6 Satz 1: „Das Wirtschaftsjahr umfaßt einen Zeitraum von zwölf Monaten.“
  * § 2 Abs 6 Satz 2: „Einen kürzeren Zeitraum darf es dann umfassen, wenn“
  * § 2 Abs 6 Z 1: „ein Betrieb eröffnet oder aufgegeben wird oder“
  * § 2 Abs 6 Z 2: „das Wirtschaftsjahr bei einem buchführenden Land- und Forstwirt oder einem rechnungslegungspflichtigen Gewerbetreibenden auf einen anderen Stichtag umgestellt wird.“
  * § 2 Abs 7 Satz 1: „Die Umstellung des Wirtschaftsjahres auf einen anderen Stichtag ist nur zulässig, wenn gewichtige betriebliche Gründe vorliegen und das Finanzamt vorher bescheidmäßig zugestimmt hat.“
  * § 2 Abs 7 Satz 2: „Das Finanzamt muß zustimmen, wenn solche Gründe vorliegen.“
  * § 2 Abs 7 Satz 3: „Die Erzielung eines Steuervorteils gilt nicht als gewichtiger betrieblicher Grund.“
  * § 2 Abs 8 Satz 1: „Soweit im Einkommen oder bei Berechnung der Steuer ausländische Einkünfte zu berücksichtigen sind, gilt Folgendes:“
  * § 2 Abs 8 Z 1: „Für die Ermittlung der ausländischen Einkünfte sind die Bestimmungen dieses Bundesgesetzes maßgebend.“
  * § 2 Abs 8 Z 2 Satz 1: „Der Gewinn ist nach der Gewinnermittlungsart zu ermitteln, die sich ergäbe, wenn der Betrieb im Inland gelegen wäre.“
  * § 2 Abs 8 Z 2 Satz 2: „Wird der Gewinn des Betriebes im Ausland nach einem vom Kalenderjahr abweichenden Wirtschaftsjahr ermittelt, ist dies auch für das Inland maßgebend.“
  * § 2 Abs 8 Z 2 Satz 3: „Die Gewinnermittlung für eine Betriebsstätte richtet sich nach der für den gesamten Betrieb maßgebenden Gewinnermittlung.“
  * § 2 Abs 8 Z 3 Satz 1: „Im Ausland nicht berücksichtigte Verluste sind bei der Ermittlung des Einkommens höchstens in Höhe der nach ausländischem Steuerrecht ermittelten Verluste des betreffenden Wirtschaftsjahres anzusetzen.“
  * § 2 Abs 8 Z 3 Satz 2: „Die angesetzten Verluste sind in der Steuererklärung an der dafür vorgesehenen Stelle auszuweisen.“
  * § 2 Abs 8 Z 4 Satz 1: „Sind ausländische Einkünfte von der Besteuerung im Inland ausgenommen, erhöhen die nach Z 3 angesetzten ausländischen Verluste in jenem Kalenderjahr ganz oder teilweise den Gesamtbetrag der Einkünfte, in dem sie im Ausland ganz oder teilweise berücksichtigt werden oder berücksichtigt werden könnten.“
  * § 2 Abs 8 Z 4 Satz 2: „Angesetzte Verluste aus einem Staat, mit dem keine umfassende Amtshilfe besteht, erhöhen jedoch spätestens im dritten Jahr nach deren Ansatz den Gesamtbetrag der Einkünfte.“
* **§ 15 EStG 1988:**
  * § 15 Abs 1 Satz 1: „Einnahmen liegen vor, wenn dem Steuerpflichtigen Geld oder geldwerte Vorteile im Rahmen der Einkunftsarten des § 2 Abs. 3 Z 4 bis 7 zufließen.“
  * § 15 Abs 1 Satz 2: „Die Veräußerung von Wirtschaftsgütern führt nur dann zu Einnahmen, wenn dies ausdrücklich angeordnet ist.“
  * § 15 Abs 1 Satz 3: „Hinsichtlich der durchlaufenden Posten ist § 4 Abs. 3 anzuwenden.“
  * § 15 Abs 1 Satz 4: „Geldwerte Vorteile (Wohnung, Heizung, Beleuchtung, Kleidung, Kost, Waren, Überlassung von Kraftfahrzeugen zur Privatnutzung und sonstige Sachbezüge) sind mit den um übliche Preisnachlässe verminderten üblichen Endpreisen des Abgabeortes anzusetzen.“
  * § 15 Abs 1 Z 2: „Der Bundesminister für Finanzen wird ermächtigt, im Einvernehmen mit dem Bundesminister für Arbeit, Soziales und Konsumentenschutz die Höhe geldwerter Vorteile mit Verordnung festzulegen sowie in der Verordnung für Kraftfahrzeuge, Krafträder und Fahrräder im Interesse ökologischer Zielsetzungen Ermäßigungen und Befreiungen vorzusehen.“
  * § 15 Abs 1 Z 3 Satz 1: „Für Mitarbeiterrabatte im Sinne des § 3 Abs. 1 Z 21 gilt Folgendes:“
  * § 15 Abs 1 Z 3 lit a Satz 1: „Ist die Höhe des geldwerten Vorteils nicht mit Verordnung gemäß Z 2 festgelegt, ist für Mitarbeiterrabatte der geldwerte Vorteil abweichend von Z 1 von jenem um übliche Preisnachlässe verminderten Endpreis zu bemessen, zu dem der Arbeitgeber Waren oder Dienstleistungen fremden Letztverbrauchern im allgemeinen Geschäftsverkehr anbietet.“
  * § 15 Abs 1 Z 3 lit a Satz 2: „Sind die Abnehmer des Arbeitgebers keine Letztverbraucher (beispielsweise Großhandel), ist der um übliche Preisnachlässe verminderte übliche Endpreis des Abgabeortes anzusetzen.“
  * § 15 Abs 1 Z 3 lit b: „Liegen die Voraussetzungen gemäß § 3 Abs. 1 Z 21 vor, ist für Mitarbeiterrabatte der geldwerte Vorteil insoweit mit null zu bemessen.“
  * § 15 Abs 3 Satz 1: „Für Zuwendungen an und von Privatstiftungen sind die Z 1 und 2 zu beachten.“
  * § 15 Abs 3 Z 1: „Für Zuwendungen an Privatstiftungen sowie an ausländische Stiftungen oder sonstige Vermögensmassen, die jeweils mit einer nicht unter § 5 Z 6 des Körperschaftsteuergesetzes 1988 fallenden privatrechtlichen Stiftung vergleichbar sind, gilt Folgendes: Die zugewendeten Wirtschaftsgüter sind mit dem Betrag anzusetzen, der für die Ermittlung von Einkünften beim Stifter im Zeitpunkt der Zuwendung maßgeblich war oder maßgeblich gewesen wäre.“
  * § 15 Abs 3 Z 2 Satz 1: „Für Zuwendungen von Privatstiftungen sowie von ausländischen Stiftungen oder sonstigen Vermögensmassen, die jeweils mit einer nicht unter § 5 Z 6 des Körperschaftsteuergesetzes 1988 fallenden privatrechtlichen Stiftung vergleichbar sind, gilt Folgendes:“
  * § 15 Abs 3 Z 2 lit a: „Die zugewendeten Wirtschaftsgüter und zugewendetes sonstiges Vermögen gelten bei Ermittlung der Einkünfte als angeschafft; zugewendete sonstige geldwerte Vorteile gelten als zugeflossen.“
  * § 15 Abs 3 Z 2 lit b Satz 1: „Die Zuwendungen sind mit dem Betrag anzusetzen, der für das einzelne Wirtschaftsgut, für sonstiges Vermögen oder sonstige geldwerte Vorteile im Zeitpunkt der Zuwendung hätte aufgewendet werden müssen (insbesondere fiktive Anschaffungskosten).“
  * § 15 Abs 3 Z 2 lit b Satz 2: „Die fiktiven Anschaffungskosten sind um negative Anschaffungskosten des zugewendeten Wirtschaftsgutes bzw. negative Buchwerte des zugewendeten sonstigen Vermögens zu vermindern.“
  * § 15 Abs 3 Z 2 lit b Satz 3: „Die sich ergebenden Anschaffungskosten sind evident zu halten.“
  * § 15 Abs 4: „§ 4 Abs. 12 ist entsprechend anzuwenden.“
* **§ 19 EStG 1988:**
  * § 19 Abs 1 Satz 1: „Einnahmen sind in jenem Kalenderjahr bezogen, in dem sie dem Steuerpflichtigen zugeflossen sind.“
  * § 19 Abs 1 Satz 2: „Abweichend davon gilt:“
  * § 19 Abs 1 Z 1: „Regelmäßig wiederkehrende Einnahmen, die dem Steuerpflichtigen kurze Zeit vor Beginn oder kurze Zeit nach Beendigung des Kalenderjahres, zu dem sie wirtschaftlich gehören, zugeflossen sind, gelten als in diesem Kalenderjahr bezogen.“
  * § 19 Abs 1 Z 2 Satz 1: „In dem Kalenderjahr, für das der Anspruch besteht bzw. für das sie getätigt werden, gelten als zugeflossen:“
  * § 19 Abs 1 Z 2 Strich 1: „Nachzahlungen von Pensionen, über deren Bezug bescheidmäßig abgesprochen wird, Bezüge gemäß § 25 Abs. 1 Z 1 lit. c, das Rehabilitationsgeld gemäß § 143a ASVG und das Wiedereingliederungsgeld gemäß § 143d ASVG,“
  * § 19 Abs 1 Z 2 Strich 2: „das versicherungsmäßige Arbeitslosengeld, das Umschulungsgeld gemäß § 39b AlVG und die Notstandshilfe oder an deren Stelle tretende Ersatzleistungen,“
  * § 19 Abs 1 Z 2 Strich 3: „Nachzahlungen im Insolvenzverfahren sowie“
  * § 19 Abs 1 Z 2 Strich 4: „Förderungen und Zuschüsse aus öffentlichen Mitteln im Sinne des § 3 Abs. 4, mit Ausnahme der in § 3 Abs. 2 genannten Bezüge.“
  * § 19 Abs 1 Z 3 Satz 1: „Bezüge gemäß § 79 Abs. 2 gelten als im Vorjahr zugeflossen.“
  * § 19 Abs 1 Z 3 Satz 2: „Die Lohnsteuer ist im Zeitpunkt der tatsächlichen Zahlung einzubehalten.“
  * § 19 Abs 1 Z 3 Satz 3: „Für das abgelaufene Kalenderjahr ist ein Lohnzettel gemäß § 84 an das Finanzamt zu übermitteln.“
  * § 19 Abs 2 Satz 1: „Ausgaben sind für das Kalenderjahr abzusetzen, in dem sie geleistet worden sind.“
  * § 19 Abs 2 Satz 2: „Für regelmäßig wiederkehrende Ausgaben gilt Abs. 1 zweiter Satz.“
  * § 19 Abs 2 Satz 3: „Rückzahlungen von Einnahmen gemäß Abs. 1 Z 2 erster und zweiter Teilstrich gelten in dem Kalenderjahr als abgeflossen, für das der Anspruch bestand bzw. für das sie getätigt wurden.“
  * § 19 Abs 2 Satz 4: „Die Vorschriften über die Gewinnermittlung bleiben unberührt.“
  * § 19 Abs 3: „Vorauszahlungen von Beratungs-, Bürgschafts-, Fremdmittel-, Garantie-, Miet-, Treuhand-, Vermittlungs-, Vertriebs- und Verwaltungskosten müssen gleichmäßig auf den Zeitraum der Vorauszahlung verteilt werden, außer sie betreffen lediglich das laufende und das folgende Jahr.“
* **§ 21 EStG 1988:**
  * § 21 Abs 1 Satz 1: „Einkünfte aus Land- und Forstwirtschaft sind:“
  * § 21 Abs 1 Z 1 Satz 1: „Einkünfte aus dem Betrieb von Landwirtschaft, Forstwirtschaft, Weinbau, Gartenbau, Obstbau, Gemüsebau und aus allen Betrieben, die Pflanzen und Pflanzenteile mit Hilfe der Naturkräfte gewinnen.“
  * § 21 Abs 1 Z 1 Satz 2: „Werden Einkünfte auch aus zugekauften Erzeugnissen erzielt, dann gilt für die Abgrenzung zum Gewerbebetrieb § 30 Abs. 9 bis 11 des Bewertungsgesetzes 1955.“
  * § 21 Abs 1 Z 2: „Einkünfte aus Tierzucht- und Tierhaltungsbetrieben im Sinne des § 30 Abs. 3 bis 7 des Bewertungsgesetzes 1955.“
  * § 21 Abs 1 Z 3: „Einkünfte aus Binnenfischerei, Fischzucht und Teichwirtschaft sowie aus Bienenzucht.“
  * § 21 Abs 1 Z 4: „Einkünfte aus Jagd, wenn diese mit dem Betrieb einer Landwirtschaft oder einer Forstwirtschaft im Zusammenhang steht.“
  * § 21 Abs 1 Z 5: „Einkünfte aus übrigem land- und forstwirtschaftlichem Vermögen im Sinne des § 50 des Bewertungsgesetzes 1955.“
  * § 21 Abs 2 Satz 1: „Zu den Einkünften im Sinne des Abs. 1 gehören auch:“
  * § 21 Abs 2 Z 1 Satz 1: „Einkünfte aus einem land- und forstwirtschaftlichen Nebenbetrieb.“
  * § 21 Abs 2 Z 1 Satz 2: „Als Nebenbetrieb gilt ein Betrieb, der dem land- und forstwirtschaftlichen Hauptbetrieb zu dienen bestimmt ist.“
  * § 21 Abs 2 Z 2 Satz 1: „Gewinnanteile der Gesellschafter von Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind, sowie die Vergütungen, die die Gesellschafter von der Gesellschaft für ihre Tätigkeit im Dienste der Gesellschaft oder für die Hingabe von Darlehen oder für die Überlassung von Wirtschaftsgütern bezogen haben.“
  * § 21 Abs 2 Z 2 Satz 2: „Voraussetzung ist jedoch, daß die Tätigkeit der Gesellschaft ausschließlich als land- und forstwirtschaftliche Tätigkeit anzusehen ist.“
  * § 21 Abs 2 Z 3: „Veräußerungsgewinne im Sinne des § 24.“
* **§ 23 EStG 1988:**
  * § 23 Satz 1: „Einkünfte aus Gewerbebetrieb sind:“
  * § 23 Z 1: „Einkünfte aus einer selbständigen, nachhaltigen Betätigung, die mit Gewinnabsicht unternommen wird und sich als Beteiligung am allgemeinen wirtschaftlichen Verkehr darstellt, wenn die Betätigung weder als Ausübung der Land- und Forstwirtschaft noch als selbständige Arbeit anzusehen ist.“
  * § 23 Z 2: „Gewinnanteile der Gesellschafter von Gesellschaften, bei denen die Gesellschafter als Mitunternehmer anzusehen sind (wie insbesondere offene Gesellschaften und Kommanditgesellschaften), sowie die Vergütungen, die die Gesellschafter von der Gesellschaft für ihre Tätigkeit im Dienste der Gesellschaft, für die Hingabe von Darlehen oder für die Überlassung von Wirtschaftsgütern bezogen haben.“
  * § 23 Z 3: „Veräußerungsgewinne im Sinne des § 24.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt im Rechtsinformationssystem (Justiz) am 15. Dezember 2026, jeweils die ersten zehn Treffer. VwGH und VfGH: nicht abgefragt.

* **§ 2:** Zwei Rechtssätze verzeichnet. RS0105192 (`ECLI:AT:OGH0002:1996:RS0105192`): »Bei der Beurteilung der Frage, ob eine Einkunftsquelle vorliegt, kommt der Absicht des Steuerpflichtigen nur untergeordnete Bedeutung zu; entscheidend ist vielmehr in erster Linie die objektive Gewinnerzielungsmöglichkeit sowie, wie der Steuerpflichtige seine auf Gewinn ausgerichtete Tätigkeit tatsächlich gestaltet (VwGH 20.9.1989, 88/13/0044 = ÖStZB 1990, 83 = RdW 1990, 36 mwN).« Gelesen und eingeordnet: Das betrifft die Gewinnabsicht (§ 23 Z 1) und bleibt als Wertung Eingabe; das Modul entscheidet sie nicht. RS0108701 (`ECLI:AT:OGH0002:1997:RS0108701`) betrifft die Anrechnung von Einkünften auf die Witwenpension nach dem ASVG und ist für diese Normen nicht einschlägig (gestrichen).
* **§ 15:** RS0110542 (`ECLI:AT:OGH0002:1998:RS0110542`, Hausbesorger): Geld anstelle eines Sachbezugs unterliegt dem Einnahmenbegriff des Abs 1; das bestätigt den Wortlaut des Abs 1 und ändert im Modell nichts.
* **§§ 19, 21, 23:** Ein Ergebnis von null Treffern heißt nur: Unter dieser Norm ist im RIS (Justiz) nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft.

## Spannungen

Keine belegten Spannungen zwischen Wortlaut und Rechtsprechung. Offene Wortlautfragen (Mitunternehmer in der Land- und Forstwirtschaft, § 2 Abs 4 Schlussteil gegen § 21 Abs 2 Z 2) sind unter den Befunden als zwei Lesarten dargestellt.

## Befunde

* **Mitunternehmer: zwei Lesarten (`lesarten_gehen_auseinander`):** Der Schlussteil des § 2 Abs 4 verweist Gewinnanteile von Mitunternehmern auf den Gewerbebetrieb, § 21 Abs 2 Z 2 auf die Land- und Forstwirtschaft, wenn die Gesellschaft ausschließlich land- und forstwirtschaftlich tätig ist. Beide Lesarten sind gerechnet und gehen genau bei der ausschließlich land- und forstwirtschaftlichen Gesellschaft auseinander.
* **Regelbeispiel genau beim Doppelten (`rendite_grenze`):** Das Gesetz sagt „mehr als das Doppelte“; genau das Doppelte erfüllt es nicht.
* **Allein ein Steuervorteil ist kein Grund (`steuervorteil_allein_kein_grund`).**
* **Die Voraussetzungen des § 3 Abs 1 Z 21 schlagen die Verordnung (`z21_schlaegt_verordnung`).**
* **Stipendien über der Studienbeihilfe (§ 22 Z 1 lit a, Offenes Recht Befund 22):** „soweit“ spricht für einen Freibetrag, „insgesamt nicht höher“ kann als Freigrenze gelesen werden; der Wortlaut sagt nicht ausdrücklich, ob bei Überschreiten das ganze Stipendium oder nur der Überschuss Einkommensersatz ist (`stipendiumEinkommensersatzCent`, `stipendium_lesarten_weichen_ab_gdw`). **EStR 2000 Rz 5254c** (Register-Id `bmf-findok/estr-2000/rz-5254c`): „Für die Berechnung des nicht steuerbaren Betrags sind daher ab September jeweils die erhöhten Monatsbeträge heranzuziehen“; das spricht für den Freibetrag, ohne den Fall über der Grenze zu nennen. VwGH: Rechtssätze mit den Suchworten Stipendium und Studienbeihilfe, ein Treffer (2009/10/0106, betrifft das Studienförderungsgesetz; 28. Dezember 2026).

**Annahmen:** Beträge in Cent; die Grenzen des Abs 2a (Rendite) und der Arbeitsgemeinschaft (700 000 Euro) sind als Promille bzw. Cent aus dem Gesetzestext gelesen. „Kurze Zeit“ (§ 19) ist eine Wertung und nicht auf Tage festgelegt. Mitarbeiterrabatt (§ 15 Abs 1 Z 3 lit c „insoweit“): alles oder nichts gelesen, nicht betragsmäßig geteilt. Mitunternehmer: Der Schlussteil des § 2 Abs 4 gilt für Mitunternehmer eines Gewerbebetriebes; eine freiberufliche Mitunternehmerschaft ist damit nicht gesagt (`mitunternehmerLesartSpezial` liefert dort `none`). Umgründung (§ 12 Abs 10 Strich 2) steht im Modul `Gewinnfreibetrag`. Rundung: Der Wortlaut sagt zur Rundung nichts; durchgehend wird abgerundet (ganzzahlige Division, Cent). Grenzfallsätze unterscheiden Ab- von Aufrundung.

## Mutationstest

Kein Mutant überlebt. Definitionen ohne gültigen Mutanten (`einkommensjahr`, `zustimmungsanspruch`, `rueckzahlungAbflussJahr`, `jagdGehoertZuLandForst`, `istNebenbetrieb`, `mitunternehmerGewinnanteilLandForst`, `gewerblicheMitunternehmerEinkuenfte`) sind bewusste Durchreichungen: Der Wortlaut nennt dort nur die Wertung oder das Jahr selbst, es gibt keine Rechnung, die mutiert werden könnte; sie tragen den Stellenschlüssel, damit die Stelle einer Definition zugeordnet ist. Satz 3 des § 19 Abs 2 gilt nur für Rückzahlungen nach Abs 1 Z 2 erster und zweiter Strich; die Funktion beschränkt das nicht (Hinweis im Doc-Kommentar).

## Nicht modelliert

* @nicht-modelliert p22/t1, p22/z1/satz1, p22/z1/satz2, p22/z1/strich1, p22/z1/strich2, p22/z1/s1, p22/z1/lita/satz1, p22/z1/lita/satz2, p22/z1/litb, p22/z1/litc: § 22 ist hier nur für den Stipendiensatz (Z 1 lit a Satz 3) erfasst; die Kataloge der selbständigen Einkünfte gehören nicht zum Befund.
* @nicht-modelliert p22/z2, p22/z3, p22/z4, p22/z5: Weitere Arten selbständiger Arbeit; außerhalb des Stipendienfalls, noch nicht modelliert.
* @nicht-modelliert p2/abs8/satz1: Einleitungssatz zu Z 1 bis 4 (ausländische Einkünfte); die Ziffern sind einzeln zugeordnet oder begründet.
* @nicht-modelliert p2/abs8/z1: Verweisnorm: Für ausländische Einkünfte gelten die Bestimmungen dieses Bundesgesetzes; sie hat keine eigene Rechenregel und keine Voraussetzung.
* @nicht-modelliert p2/abs8/z2: Gewinnermittlungsart, Wirtschaftsjahr und Betriebsstätte ausländischer Betriebe richten sich nach der inländischen Gewinnermittlung (§§ 4, 5, 2 Abs 5); der Satz ordnet nur zu und hat keine Zahl oder Frist, die zu prüfen wäre.
* @nicht-modelliert p2/abs8/z3/satz2: Erklärungspflicht (Ausweis der Verluste in der Steuererklärung an dafür vorgesehener Stelle), reine Verfahrenspflicht ohne Rechenregel.
* @nicht-modelliert p15/abs1/satz3: Verweis auf § 4 Abs 3 für durchlaufende Posten; die Rechnung steht in `AustrianLawLean.EStG.Gewinnermittlung.gewinnOhneDurchlauf`, hier gibt es keine eigene Regel.
* @nicht-modelliert p15/abs1/z2: Verordnungsermächtigung ohne Rechenregel im Gesetz; die Verordnung ist nicht Teil dieses Moduls.
* @nicht-modelliert p15/abs3: Zuwendungen an und von Privatstiftungen: Bewertungsregeln, die auf den Ansatz beim Stifter, fiktive Anschaffungskosten und negative Buchwerte verweisen; die dafür nötigen Eingaben (Wertverlauf beim Stifter) gehören zu § 4 Abs 12 und zur Stiftungsbesteuerung außerhalb dieses Pakets.
* @nicht-modelliert p15/abs4: Verweis auf § 4 Abs 12 (Wertansatz); § 4 steht nicht in diesem Paket, und der Satz enthält keine eigene Rechenregel.
* @nicht-modelliert p19/abs2/satz4: Vorbehalt zugunsten der Vorschriften über die Gewinnermittlung (kein Rechenschritt, er grenzt nur den Anwendungsbereich des § 19 ab).

**Änderung BGBl. I Nr. 129/2026** (§ 15 Abs 3, `NOR40282694`, seit 29. Dezember 2026): Die Zuwendungsregeln gelten auch für ausländische Stiftungen und Vermögensmassen, die mit einer nicht unter § 5 Z 6 KStG fallenden privatrechtlichen Stiftung vergleichbar sind. Sie sind weiter nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 15, 19, 21, 23 EStG 1988 (Einkunftsarten, Einkommen, Zufluss, Land- und Forstwirtschaft, Gewerbebetrieb) | `paragraphen_verschieden`, `ermittlung_je_einkunftsart`, `gewinn_gdw_ziffer_hoechstens_drei`

namespace AustrianLawLean.EStG.Einkunftsarten

open AustrianLawLean.Grundlagen.Wertung

/-! ## Die sieben Einkunftsarten (§ 2 Abs 3, Abs 4) -/

/-- Die Einkunftsarten des § 2 Abs 3. Die Reihenfolge ist die der Ziffern 1 bis 7.
    @key p2/abs3/satz1
    @key p2/abs3/z1
    @key p2/abs3/z2
    @key p2/abs3/z3
    @key p2/abs3/z4
    @key p2/abs3/z5
    @key p2/abs3/z6
    @key p2/abs3/z7 -/
inductive Einkunftsart where
  | landForstwirtschaft
  | selbstaendigeArbeit
  | gewerbebetrieb
  | nichtselbstaendigeArbeit
  | kapitalvermoegen
  | vermietungVerpachtung
  | sonstige
  deriving DecidableEq, Repr

/-- Der Paragraph, der die Einkunftsart regelt (§ 2 Abs 3 Z 1 bis 7: § 21, § 22, § 23, § 25, § 27, § 28, § 29). -/
def Einkunftsart.paragraph : Einkunftsart → Nat
  | .landForstwirtschaft => 21
  | .selbstaendigeArbeit => 22
  | .gewerbebetrieb => 23
  | .nichtselbstaendigeArbeit => 25
  | .kapitalvermoegen => 27
  | .vermietungVerpachtung => 28
  | .sonstige => 29

/-- Die Ziffer des § 2 Abs 3, unter der die Einkunftsart steht. -/
def Einkunftsart.ziffer : Einkunftsart → Nat
  | .landForstwirtschaft => 1
  | .selbstaendigeArbeit => 2
  | .gewerbebetrieb => 3
  | .nichtselbstaendigeArbeit => 4
  | .kapitalvermoegen => 5
  | .vermietungVerpachtung => 6
  | .sonstige => 7

/-- Die Einkunftsarten mit Gewinn (§ 2 Abs 4 Z 1): Land- und Forstwirtschaft, selbständige Arbeit, Gewerbebetrieb. -/
def Einkunftsart.hatGewinn : Einkunftsart → Bool
  | .landForstwirtschaft | .selbstaendigeArbeit | .gewerbebetrieb => true
  | _ => false

/-- Wie die Einkünfte ermittelt werden: Gewinn (§§ 4 bis 14) oder Überschuss der Einnahmen über die Werbungskosten
    (§§ 15 und 16).
    @key p2/abs4/satz1
    @key p2/abs4/z1
    @key p2/abs4/z2 -/
inductive Ermittlung where
  | gewinn
  | ueberschuss
  deriving DecidableEq, Repr

/-- Die Ermittlungsart der Einkünfte nach § 2 Abs 4 Z 1 und Z 2. -/
def Einkunftsart.ermittlung (a : Einkunftsart) : Ermittlung :=
  if a.hatGewinn then .gewinn else .ueberschuss

/-- Die sieben Ziffern und Paragraphen sind verschieden: keine Einkunftsart ist doppelt aufgezählt. -/
theorem paragraphen_verschieden :
    [Einkunftsart.landForstwirtschaft, .selbstaendigeArbeit, .gewerbebetrieb, .nichtselbstaendigeArbeit,
        .kapitalvermoegen, .vermietungVerpachtung, .sonstige].map Einkunftsart.paragraph =
      [21, 22, 23, 25, 27, 28, 29] := by decide

/-- Befund (§ 2 Abs 4): Gewinn gibt es bei den ersten drei, den Überschuss bei den übrigen vier Einkunftsarten. -/
theorem ermittlung_je_einkunftsart :
    Einkunftsart.landForstwirtschaft.ermittlung = .gewinn ∧ Einkunftsart.selbstaendigeArbeit.ermittlung = .gewinn ∧
      Einkunftsart.gewerbebetrieb.ermittlung = .gewinn ∧ Einkunftsart.nichtselbstaendigeArbeit.ermittlung = .ueberschuss ∧
      Einkunftsart.kapitalvermoegen.ermittlung = .ueberschuss ∧ Einkunftsart.vermietungVerpachtung.ermittlung = .ueberschuss ∧
      Einkunftsart.sonstige.ermittlung = .ueberschuss := by decide

/-- Die Ziffern 1 bis 3 sind genau die Einkunftsarten mit Gewinn: höchstens die Ziffer 3 hat Gewinn. -/
theorem gewinn_gdw_ziffer_hoechstens_drei (a : Einkunftsart) : a.hatGewinn = true ↔ a.ziffer ≤ 3 := by
  cases a <;> decide

/-! ## Einkommen (§ 2 Abs 1 und 2) -/

/-- Das Einkommen in Cent: Gesamtbetrag der Einkünfte aus den Einkunftsarten des Abs 3 nach Ausgleich mit Verlusten,
    abzüglich Sonderausgaben (§ 18), außergewöhnlicher Belastungen (§§ 34 und 35) und des Freibetrags nach § 105.
    Der Gesamtbetrag ist die Eingabe (der Ausgleich mit Verlusten steht in `AustrianLawLean.EStG.Verlustausgleich` und
    in § 2 Abs 2a unten); das Gesetz sagt nichts über ein Einkommen unter null, daher bleibt das Ergebnis eine ganze Zahl.
    @key p2/abs2 -/
def einkommenCent (gesamtbetragEinkuenfteCent : Int) (sonderausgabenCent aussergewoehnlicheBelastungenCent
    freibetrag105Cent : Nat) : Int :=
  gesamtbetragEinkuenfteCent - sonderausgabenCent - aussergewoehnlicheBelastungenCent - freibetrag105Cent

/-- Jeder der drei Abzüge senkt das Einkommen um genau seinen Betrag. -/
theorem einkommen_abzuege_additiv (g : Int) (s a f : Nat) :
    einkommenCent g s a f = einkommenCent g 0 0 0 - s - a - f := by
  simp [einkommenCent]

/-- Mehr Sonderausgaben bedeuten nie mehr Einkommen. -/
theorem einkommen_monoton_sonderausgaben (g : Int) {s s' : Nat} (a f : Nat) (h : s ≤ s') :
    einkommenCent g s' a f ≤ einkommenCent g s a f := by
  unfold einkommenCent; omega

/-- Beispiel: 40 000 Euro Gesamtbetrag, 1 000 Euro Sonderausgaben, 500 Euro außergewöhnliche Belastung, 100 Euro
    Freibetrag: 38 400 Euro. -/
theorem einkommen_beispiel : einkommenCent 4000000 100000 50000 10000 = 3840000 := by decide

/-- Das Einkommen ist das, was innerhalb eines Kalenderjahres bezogen wurde (§ 2 Abs 1): Bezugsjahr ist das Kalenderjahr.
    @key p2/abs1 -/
def einkommensjahr (kalenderjahrDesBezugs : Nat) : Nat := kalenderjahrDesBezugs

/-! ## Verlustausgleichsverbot (§ 2 Abs 2a) -/

/-- Wofür negative Einkünfte nach § 2 Abs 2a nicht ausgleichsfähig sind: Beteiligung (Strich 1) oder Betrieb (Strich 2).
    @key p2/abs2a/satz1 -/
inductive Quelle2a where
  | beteiligung
  | betrieb
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 2 Abs 2a. `offen` heißt: Ob der Tatbestand erfüllt ist, hängt an einer nicht
    entschiedenen Wertung. -/
inductive Ausgleich where
  | ausgleichsfaehig
  | nichtAusgleichsfaehig
  | offen
  deriving DecidableEq, Repr

/-- Das Regelbeispiel des Strich 1: Der Erwerb der Beteiligung wird allgemein angeboten, und ohne Anwendung der Bestimmung
    wären Renditen erreichbar, die nach Steuern mehr als das Doppelte der Renditen vor Steuern betragen.
    Renditen in Promille, damit die Grenze genau liegt: „mehr als das Doppelte“ heißt echt größer (genau das Doppelte
    genügt nicht).
    @key p2/abs2a/strich1/satz2
    @key p2/abs2a/strich1/strich1
    @key p2/abs2a/strich1/strich2 -/
def regelbeispielBeteiligung (allgemeinAngeboten : Bool) (renditeVorSteuernPromille renditeNachSteuernPromille : Nat) : Bool :=
  allgemeinAngeboten && decide (2 * renditeVorSteuernPromille < renditeNachSteuernPromille)

/-- Prüfung des Verlustausgleichsverbots. Für die Beteiligung gilt: Ein erfülltes Regelbeispiel („insbesondere dann“)
    macht die Beteiligung zu einer, bei der steuerliche Vorteile im Vordergrund stehen; sonst entscheidet die Wertung
    `vorteileImVordergrund`. Für den Betrieb entscheidet die Wertung `schwerpunktUnkoerperlichOderVermietung`.
    @key p2/abs2a/strich1/satz1
    @key p2/abs2a/strich2 -/
def ausgleich (q : Quelle2a) (regelbeispiel : Bool) (vorteileImVordergrund schwerpunktUnkoerperlichOderVermietung : Wertung) :
    Ausgleich :=
  let tatbestand : Wertung :=
    match q with
    | .beteiligung => if regelbeispiel then Wertung.ja else vorteileImVordergrund
    | .betrieb => schwerpunktUnkoerperlichOderVermietung
  match tatbestand with
  | .ja => .nichtAusgleichsfaehig
  | .nein => .ausgleichsfaehig
  | .offen => .offen

/-- Das Regelbeispiel macht die Beteiligung nicht ausgleichsfähig, auch wenn die Wertung „Vorteile im Vordergrund“
    noch offen ist oder verneint wird. -/
theorem regelbeispiel_schlaegt_wertung (v w : Wertung) :
    ausgleich .beteiligung true v w = .nichtAusgleichsfaehig := by
  simp [ausgleich]

/-- Ohne Regelbeispiel entscheidet allein die Wertung; bei offener Wertung bleibt das Ergebnis offen. -/
theorem ohne_regelbeispiel_offen (w : Wertung) : ausgleich .beteiligung false .offen w = .offen := by
  simp [ausgleich]

/-- Bei der Beteiligung ist der Schwerpunkt des Betriebs gleichgültig, bei dem Betrieb das Regelbeispiel und die
    Beteiligungswertung. -/
theorem quellen_getrennt (r r' : Bool) (v v' w w' : Wertung) :
    (ausgleich .betrieb r v w = ausgleich .betrieb r' v' w ∧ ausgleich .beteiligung r v w = ausgleich .beteiligung r v w') ∧
      ausgleich .beteiligung true .nein .ja = .nichtAusgleichsfaehig ∧ ausgleich .beteiligung false .nein .ja = .ausgleichsfaehig ∧
      ausgleich .betrieb false .ja .nein = .ausgleichsfaehig := by
  refine ⟨?_, by decide, by decide, by decide⟩
  constructor <;> simp [ausgleich]

/-- Grenzfall der Rendite: genau das Doppelte (vorher 100, nachher 200 Promille) erfüllt das Regelbeispiel nicht; ein
    Promille mehr erfüllt es. -/
theorem rendite_grenze :
    regelbeispielBeteiligung true 100 200 = false ∧ regelbeispielBeteiligung true 100 201 = true ∧
      regelbeispielBeteiligung false 100 201 = false := by decide

/-- Der Schlussteil: Solche negativen Einkünfte sind mit positiven Einkünften aus derselben Betätigung oder demselben
    Betrieb frühestmöglich zu verrechnen. Ergebnis: (verrechnet, noch offener Rest des Verlusts), beides in Cent.
    @key p2/abs2a/s1 -/
def verrechnung (verlustCent positiveEinkuenfteCent : Nat) : Nat × Nat :=
  (min verlustCent positiveEinkuenfteCent, verlustCent - min verlustCent positiveEinkuenfteCent)

/-- Verrechnet und Rest ergeben den Verlust. -/
theorem verrechnung_summe (v p : Nat) : (verrechnung v p).1 + (verrechnung v p).2 = v := by
  unfold verrechnung; omega

/-- Es wird nie mehr verrechnet, als positive Einkünfte da sind. -/
theorem verrechnung_hoechstens_positive (v p : Nat) : (verrechnung v p).1 ≤ p := by
  unfold verrechnung; omega

/-- Beispiel: 10 000 Euro Verlust, 4 000 Euro positive Einkünfte: 4 000 Euro verrechnet, 6 000 Euro offen; bei 10 000 Euro
    positiven Einkünften ist nichts offen (Grenzfall), bei 9 999 Euro bleiben 1 Euro offen. -/
theorem verrechnung_beispiele :
    verrechnung 1000000 400000 = (400000, 600000) ∧ verrechnung 1000000 1000000 = (1000000, 0) ∧
      verrechnung 1000000 999900 = (999900, 100) := by decide

/-! ## Mitunternehmerschaften (§ 2 Abs 4 Schlussteil, § 21 Abs 2 Z 2, § 23 Z 2) -/

/-- Lesart A: Gesellschaften mit Mitunternehmern haben nach dem Schlussteil des § 2 Abs 4 „stets und in vollem Umfang“
    gewerbliche Einkünfte, auch wenn die Tätigkeit ausschließlich land- und forstwirtschaftlich ist.
    @key p2/abs4/s1/satz1 -/
def mitunternehmerLesartAbs4 : Einkunftsart := .gewerbebetrieb

/-- Lesart B: Ist die Tätigkeit der Gesellschaft ausschließlich land- und forstwirtschaftlich, gehören die Gewinnanteile
    nach § 21 Abs 2 Z 2 zu den Einkünften aus Land- und Forstwirtschaft. Sonst (oder wenn „ausschließlich“ nicht entschieden
    ist) trifft diese Bestimmung keine Aussage (`none`): Der Schlussteil des § 2 Abs 4 gilt nur für Mitunternehmer eines
    Gewerbebetriebes, eine freiberufliche Mitunternehmerschaft gehört nicht automatisch dazu. -/
def mitunternehmerLesartSpezial (ausschliesslichLandForst : Wertung) : Option Einkunftsart :=
  match ausschliesslichLandForst with
  | .ja => some .landForstwirtschaft
  | .nein => none
  | .offen => none

/-- Die beiden Lesarten gehen genau bei einer ausschließlich land- und forstwirtschaftlichen Gesellschaft auseinander. -/
theorem lesarten_gehen_auseinander :
    mitunternehmerLesartAbs4 = .gewerbebetrieb ∧ mitunternehmerLesartSpezial .ja ≠ some mitunternehmerLesartAbs4 ∧
      mitunternehmerLesartSpezial .nein = none := by decide

/-- Die Voraussetzung der Arbeitsgemeinschaft nach dem Schlussteil Satz 2: Der alleinige Zweck ist die Erfüllung eines
    einzigen Werk- oder Werklieferungsvertrages, und der bei Auftragsvergabe vereinbarte Auftragswert (ohne Umsatzsteuer)
    übersteigt 700 000 Euro nicht (Cent). Auf die Rechtsfolge („gelten anteilig als Betriebsstätten der Mitglieder“) schließt
    nur `true`; `false` sagt nur, dass diese Voraussetzung nicht erfüllt ist.
    @key p2/abs4/s1/satz2 -/
def argeBetriebsstaetteVoraussetzung (einzigerWerkvertrag : Bool) (auftragswertOhneUstCent : Nat) : Bool :=
  einzigerWerkvertrag && decide (auftragswertOhneUstCent ≤ 70000000)

/-- Grenzfälle: genau 700 000 Euro genügt, ein Cent mehr nicht; ohne einzigen Werkvertrag genügt auch ein kleiner Wert nicht. -/
theorem arge_grenze :
    argeBetriebsstaetteVoraussetzung true 70000000 = true ∧ argeBetriebsstaetteVoraussetzung true 70000001 = false ∧
      argeBetriebsstaetteVoraussetzung false 1000 = false := by decide

/-! ## Zurechnung bei Körperschaften (§ 2 Abs 4a) -/

/-- Tätigkeiten des § 2 Abs 4a: organschaftlicher Vertreter, höchstpersönliche Tätigkeit (nur Künstler, Schriftsteller,
    Wissenschaftler, Sportler, Vortragender) oder eine andere.
    @key p2/abs4a/satz2 -/
inductive Taetigkeit4a where
  | organschaftlicherVertreter
  | kuenstler
  | schriftsteller
  | wissenschaftler
  | sportler
  | vortragender
  | andere
  deriving DecidableEq, Repr

/-- Von der Zurechnung erfasst sind der organschaftliche Vertreter und die fünf höchstpersönlichen Tätigkeiten. -/
def Taetigkeit4a.erfasst : Taetigkeit4a → Bool
  | .andere => false
  | _ => true

/-- Die Einkünfte sind der leistungserbringenden natürlichen Person zuzurechnen, wenn die Leistung von einer Körperschaft
    abgerechnet wird, die unter dem Einfluss dieser Person steht und keinen eigenständigen, sich von dieser Tätigkeit
    abhebenden Betrieb hat. „Einfluss“ und „eigenständiger Betrieb“ sind Wertungen.
    @key p2/abs4a/satz1 -/
def zurechnungAnPerson (t : Taetigkeit4a) (koerperschaftRechnetAb : Bool) (einfluss eigenerBetrieb : Wertung) : Wertung :=
  if !(t.erfasst && koerperschaftRechnetAb) || einfluss = .nein || eigenerBetrieb = .ja then .nein
  else if einfluss = .offen || eigenerBetrieb = .offen then .offen
  else .ja

/-- Eine andere Tätigkeit wird nicht zugerechnet, gleichgültig wie die Wertungen ausgehen. -/
theorem andere_taetigkeit_nie (b : Bool) (e g : Wertung) : zurechnungAnPerson .andere b e g = .nein := by
  cases e <;> cases g <;> simp [zurechnungAnPerson, Taetigkeit4a.erfasst]

/-- Beispiel: Ein Vortragender, dessen Körperschaft abrechnet, unter seinem Einfluss steht und keinen eigenen Betrieb hat:
    ja; hat die Körperschaft einen eigenständigen Betrieb, nein; ist der Einfluss offen, bleibt es offen. -/
theorem zurechnung_beispiele :
    zurechnungAnPerson .vortragender true .ja .nein = .ja ∧ zurechnungAnPerson .vortragender true .ja .ja = .nein ∧
      zurechnungAnPerson .vortragender true .offen .nein = .offen := by decide

/-! ## Wirtschaftsjahr (§ 2 Abs 5 bis 7) -/

/-- Ein Wirtschaftsjahr: Beginn (Kalenderjahr und Monat 1 bis 12) und Dauer in Monaten. -/
structure Wirtschaftsjahr where
  beginnJahr : Nat
  beginnMonat : Nat
  dauerMonate : Nat
  deriving DecidableEq, Repr

/-- Das Kalenderjahr, in dem das Wirtschaftsjahr endet. Nach § 2 Abs 5 Satz 3 ist der Gewinn bei einem abweichenden
    Wirtschaftsjahr für dieses Kalenderjahr zu berücksichtigen. Bei Beginn im Monat `m` und Dauer `d` ist der letzte Monat
    der `(m - 1 + d - 1)`-te Monat nach Jänner des Beginnjahres.
    @key p2/abs5/satz1
    @key p2/abs5/satz3 -/
def Wirtschaftsjahr.endeJahr (w : Wirtschaftsjahr) : Nat :=
  w.beginnJahr + (w.beginnMonat - 1 + w.dauerMonate - 1) / 12

/-- Ein Wirtschaftsjahr deckt sich mit dem Kalenderjahr, wenn es im Jänner beginnt und zwölf Monate dauert.
    @key p2/abs5/satz2 -/
def Wirtschaftsjahr.istKalenderjahr (w : Wirtschaftsjahr) : Bool :=
  w.beginnMonat == 1 && w.dauerMonate == 12

/-- Das Kalenderjahr als Wirtschaftsjahr endet im selben Jahr, in dem es beginnt. -/
theorem kalenderjahr_endet_im_selben_jahr (j : Nat) : (Wirtschaftsjahr.mk j 1 12).endeJahr = j := by
  simp [Wirtschaftsjahr.endeJahr]

/-- Beispiel: Ein Wirtschaftsjahr vom 1. Juli 2025 bis 30. Juni 2026 endet 2026, eines vom 1. Jänner 2026 bis 31. Dezember
    2026 ebenfalls; ein Rumpfjahr vom 1. Oktober bis 31. Dezember 2026 endet 2026. -/
theorem wirtschaftsjahr_beispiele :
    (Wirtschaftsjahr.mk 2025 7 12).endeJahr = 2026 ∧ (Wirtschaftsjahr.mk 2026 1 12).endeJahr = 2026 ∧
      (Wirtschaftsjahr.mk 2026 10 3).endeJahr = 2026 ∧ (Wirtschaftsjahr.mk 2026 10 4).endeJahr = 2027 := by decide

/-- Ein vom Kalenderjahr abweichendes Wirtschaftsjahr dürfen nur buchführende Land- und Forstwirte und
    rechnungslegungspflichtige Gewerbetreibende (§ 5) haben. Die Antwort `true` sagt, dass das Gesetz es erlaubt; für alle
    anderen Steuerpflichtigen gilt nach dem Wortlaut („grundsätzlich“, „jedoch“) das Kalenderjahr.
    @key p2/abs5/satz3 -/
def abweichendesWirtschaftsjahrErlaubt (buchfuehrenderLandForstwirt rechnungslegungspflichtigerGewerbetreibender : Bool) : Bool :=
  buchfuehrenderLandForstwirt || rechnungslegungspflichtigerGewerbetreibender

/-- Zulässige Dauer nach Abs 6: zwölf Monate; kürzer nur, wenn ein Betrieb eröffnet oder aufgegeben wird (Z 1) oder wenn bei
    einem buchführenden Land- und Forstwirt oder rechnungslegungspflichtigen Gewerbetreibenden auf einen anderen Stichtag
    umgestellt wird (Z 2). Annahme: Satz 2 („darf … dann … wenn“) nennt die Ausnahmen abschließend; länger als zwölf Monate
    kennt der Wortlaut nicht.
    @key p2/abs6/satz1
    @key p2/abs6/satz2
    @key p2/abs6/z1
    @key p2/abs6/z2 -/
def dauerVereinbarMitAbs6 (monate : Nat) (betriebEroeffnetOderAufgegeben umgestelltBeiBuchfuehrer : Bool) : Bool :=
  decide (0 < monate ∧ monate ≤ 12) &&
    (decide (monate = 12) || betriebEroeffnetOderAufgegeben || umgestelltBeiBuchfuehrer)

/-- Grenzfälle der Dauer: zwölf Monate immer, elf nur mit Ausnahme, dreizehn nie, null nie. -/
theorem dauer_grenzfaelle :
    dauerVereinbarMitAbs6 12 false false = true ∧ dauerVereinbarMitAbs6 11 false false = false ∧
      dauerVereinbarMitAbs6 11 true false = true ∧ dauerVereinbarMitAbs6 11 false true = true ∧
      dauerVereinbarMitAbs6 13 true true = false ∧ dauerVereinbarMitAbs6 0 true true = false := by decide

/-- Gründe der Umstellung des Wirtschaftsjahres: Steuervorteil oder ein betrieblicher Grund (dessen Gewicht eine
    Wertung ist). -/
inductive Grund where
  | steuervorteil
  | betrieblich (gewichtig : Wertung)

/-- Gewicht eines Grundes: Die Erzielung eines Steuervorteils gilt nicht als gewichtiger betrieblicher Grund (Satz 3).
    @key p2/abs7/satz3 -/
def Grund.gewicht : Grund → Wertung
  | .steuervorteil => .nein
  | .betrieblich w => w

/-- Mindestens ein gewichtiger betrieblicher Grund (Kleene-Oder über alle Gründe; leer: nein). -/
def gewichtigerGrund (gruende : List Grund) : Wertung :=
  if gruende.any (fun g => g.gewicht = .ja) then .ja
  else if gruende.any (fun g => g.gewicht = .offen) then .offen
  else .nein

/-- Ergebnis der Umstellungsprüfung nach Abs 7. -/
inductive Umstellung where
  | zulaessig
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- Satz 1: Die Umstellung ist nur zulässig, wenn gewichtige betriebliche Gründe vorliegen und das Finanzamt vorher
    bescheidmäßig zugestimmt hat. Fehlt die vorherige Zustimmung, ist sie unzulässig (Feststehendes schlägt Offenes).
    @key p2/abs7/satz1 -/
def umstellungZulaessig (gruende : List Grund) (vorherBescheidmaessigZugestimmt : Bool) : Umstellung :=
  if !vorherBescheidmaessigZugestimmt then .unzulaessig
  else
    match gewichtigerGrund gruende with
    | .ja => .zulaessig
    | .nein => .unzulaessig
    | .offen => .offen

/-- Satz 2: Das Finanzamt muss zustimmen, wenn solche Gründe vorliegen. Ein Zustimmungsanspruch besteht nur bei
    gewichtigen Gründen; ob er besteht, ist die Wertung über die Gründe.
    @key p2/abs7/satz2 -/
def zustimmungsanspruch (gruende : List Grund) : Wertung := gewichtigerGrund gruende

/-- Allein ein Steuervorteil ist kein Grund: weder zulässig noch ein Zustimmungsanspruch. -/
theorem steuervorteil_allein_kein_grund :
    zustimmungsanspruch [Grund.steuervorteil] = .nein ∧ umstellungZulaessig [Grund.steuervorteil] true = .unzulaessig := by
  decide

/-- Ein gewichtiger Grund neben dem Steuervorteil genügt, wenn vorher zugestimmt wurde; ohne Zustimmung nicht. -/
theorem gewichtiger_grund_genuegt :
    umstellungZulaessig [Grund.steuervorteil, Grund.betrieblich .ja] true = .zulaessig ∧
      umstellungZulaessig [Grund.steuervorteil, Grund.betrieblich .ja] false = .unzulaessig ∧
      umstellungZulaessig [Grund.betrieblich .offen] true = .offen ∧
      umstellungZulaessig [Grund.betrieblich .offen] false = .unzulaessig := by decide

/-! ## Ausländische Einkünfte (§ 2 Abs 8) -/

/-- Z 3 Satz 1: Im Ausland nicht berücksichtigte Verluste sind höchstens in Höhe der nach ausländischem Steuerrecht
    ermittelten Verluste des betreffenden Wirtschaftsjahres anzusetzen (Cent).
    @key p2/abs8/z3/satz1 -/
def auslandsverlustAnsatzCent (nichtBeruecksichtigtCent ausAuslandsrechtCent : Nat) : Nat :=
  min nichtBeruecksichtigtCent ausAuslandsrechtCent

/-- Der Ansatz übersteigt nie die ausländisch ermittelten Verluste. -/
theorem ansatz_hoechstens_auslandsrecht (a b : Nat) : auslandsverlustAnsatzCent a b ≤ b := by
  unfold auslandsverlustAnsatzCent; omega

/-- Z 4: Sind ausländische Einkünfte im Inland ausgenommen, erhöhen die angesetzten Verluste den Gesamtbetrag der
    Einkünfte in dem Kalenderjahr, in dem sie im Ausland berücksichtigt werden oder berücksichtigt werden könnten
    (`auslandJahr`; `none`: noch nicht). Bei einem Staat ohne umfassende Amtshilfe erhöhen sie jedoch spätestens im dritten
    Jahr nach dem Ansatz den Gesamtbetrag der Einkünfte. Ergebnis: das Jahr der Hinzurechnung, `none`, wenn noch kein Jahr
    feststeht.
    @key p2/abs8/z4/satz1
    @key p2/abs8/z4/satz2 -/
def hinzurechnungsjahr (ansatzJahr : Nat) (auslandJahr : Option Nat) (umfassendeAmtshilfe : Bool) : Option Nat :=
  if umfassendeAmtshilfe then auslandJahr
  else
    match auslandJahr with
    | some j => some (min j (ansatzJahr + 3))
    | none => some (ansatzJahr + 3)

/-- Grenzfälle: ohne Amtshilfe spätestens im dritten Jahr nach dem Ansatz (Ansatz 2026: 2029), mit Amtshilfe gibt es
    keine Frist. -/
theorem hinzurechnung_beispiele :
    hinzurechnungsjahr 2026 none false = some 2029 ∧ hinzurechnungsjahr 2026 (some 2028) false = some 2028 ∧
      hinzurechnungsjahr 2026 (some 2029) false = some 2029 ∧ hinzurechnungsjahr 2026 (some 2030) false = some 2029 ∧
      hinzurechnungsjahr 2026 none true = none ∧ hinzurechnungsjahr 2026 (some 2035) true = some 2035 := by decide

/-! ## Einnahmen (§ 15) -/

/-- Einnahmen liegen vor, wenn dem Steuerpflichtigen Geld oder geldwerte Vorteile im Rahmen der Einkunftsarten des
    § 2 Abs 3 Z 4 bis 7 zufließen: Z 4 bis 7 sind die nichtselbständige Arbeit, das Kapitalvermögen, die Vermietung und
    Verpachtung und die sonstigen Einkünfte.
    @key p15/abs1/satz1 -/
def Einkunftsart.hatEinnahmenImSinneVon15 (a : Einkunftsart) : Bool := decide (4 ≤ a.ziffer)

/-- Die Einnahmen des § 15 gibt es genau bei den Einkunftsarten ohne Gewinn. -/
theorem einnahmen_gdw_kein_gewinn (a : Einkunftsart) : a.hatEinnahmenImSinneVon15 = !a.hatGewinn := by
  cases a <;> decide

/-- Die Veräußerung von Wirtschaftsgütern führt nur dann zu Einnahmen, wenn dies ausdrücklich angeordnet ist.
    @key p15/abs1/satz2 -/
def veraeusserungIstEinnahme (ausdruecklichAngeordnet : Bool) : Bool := ausdruecklichAngeordnet

/-- Geldwerter Vorteil nach Satz 4: Ansatz mit dem um übliche Preisnachlässe verminderten üblichen Endpreis des
    Abgabeortes (Cent).
    @key p15/abs1/satz4 -/
def geldwerterVorteilCent (endpreisCent preisnachlassCent : Nat) : Nat := endpreisCent - preisnachlassCent

/-- Ein Preisnachlass senkt den Vorteil, ein Nachlass über den Endpreis hinaus führt nie zu einem negativen Vorteil. -/
theorem vorteil_nachlass (e n : Nat) (h : n ≤ e) : geldwerterVorteilCent e n + n = e := by
  unfold geldwerterVorteilCent; omega

/-- Mitarbeiterrabatte (Z 3): Liegen die Voraussetzungen des § 3 Abs 1 Z 21 vor, ist der geldwerte Vorteil null (lit c). Sonst
    gilt, wenn die Höhe nicht mit Verordnung nach Z 2 festgelegt ist, der um übliche Preisnachlässe verminderte Endpreis
    gegenüber fremden Letztverbrauchern (lit a); sind die Abnehmer keine Letztverbraucher, der übliche Endpreis des
    Abgabeortes (lit b). Ist die Höhe verordnet, gilt die Verordnung. Ob die Voraussetzungen des § 3 Abs 1 Z 21 vorliegen
    (Paragraph außerhalb dieses Moduls), ist eine Wertung; `offen` liefert `none`. Lesart: Das Wort „insoweit“ in lit c wird
    alles oder nichts gelesen (die Voraussetzungen liegen für den ganzen Rabatt vor oder nicht); eine betragsmäßige Teilung
    steht in § 3 und nicht in diesem Modul.
    @key p15/abs1/z3/satz1
    @key p15/abs1/z3/lita/satz1
    @key p15/abs1/z3/lita/satz2
    @key p15/abs1/z3/litb -/
def mitarbeiterrabattVorteilCent (z21Voraussetzungen : Wertung) (verordneterVorteilCent : Option Nat)
    (endpreisLetztverbraucherCent : Option Nat) (endpreisAbgabeortCent : Nat) : Option Nat :=
  match z21Voraussetzungen with
  | .ja => some 0
  | .offen => none
  | .nein =>
    match verordneterVorteilCent with
    | some v => some v
    | none =>
      match endpreisLetztverbraucherCent with
      | some p => some p
      | none => some endpreisAbgabeortCent

/-- Die Voraussetzungen des § 3 Abs 1 Z 21 machen den Vorteil null, auch wenn eine Verordnung einen Betrag nennt. -/
theorem z21_schlaegt_verordnung (v : Option Nat) (p : Option Nat) (a : Nat) :
    mitarbeiterrabattVorteilCent .ja v p a = some 0 := rfl

/-- Beispiele: Verordnung vor Endpreis; Endpreis gegenüber Letztverbrauchern vor dem Endpreis des Abgabeortes. -/
theorem rabatt_beispiele :
    mitarbeiterrabattVorteilCent .nein (some 500) (some 900) 1000 = some 500 ∧
      mitarbeiterrabattVorteilCent .nein none (some 900) 1000 = some 900 ∧
      mitarbeiterrabattVorteilCent .nein none none 1000 = some 1000 ∧
      mitarbeiterrabattVorteilCent .offen none none 1000 = none := by decide

/-! ## Zeitliche Zuordnung (§ 19) -/

/-- Bezugsjahr einer Einnahme (Abs 1 Satz 1 und 2): Grundsätzlich das Kalenderjahr des Zuflusses. Regelmäßig wiederkehrende
    Einnahmen, die kurze Zeit vor Beginn oder nach Ende des Kalenderjahres zugeflossen sind, zu dem sie wirtschaftlich
    gehören, gelten als in diesem Kalenderjahr bezogen. Was „kurze Zeit“ ist, sagt der Wortlaut nicht: Wertung. Ist sie
    offen (und das Zuflussjahr ein Nachbarjahr des wirtschaftlichen Jahres), ist das Ergebnis `none`.
    @key p19/abs1/satz1
    @key p19/abs1/satz2
    @key p19/abs1/z1 -/
def bezugsjahr (zuflussJahr wirtschaftlichesJahr : Nat) (regelmaessigWiederkehrend : Bool) (kurzeZeit : Wertung) :
    Option Nat :=
  if regelmaessigWiederkehrend && (decide (zuflussJahr + 1 = wirtschaftlichesJahr) || decide (zuflussJahr = wirtschaftlichesJahr + 1))
  then
    match kurzeZeit with
    | .ja => some wirtschaftlichesJahr
    | .nein => some zuflussJahr
    | .offen => none
  else some zuflussJahr

/-- Beispiele: Eine Miete für Jänner 2027, die am 28. Dezember 2026 zufließt, gilt (kurze Zeit) 2027 als bezogen; liegt sie nicht
    „kurze Zeit“ davor, 2026; eine nicht regelmäßig wiederkehrende Einnahme gilt im Zuflussjahr. -/
theorem bezugsjahr_beispiele :
    bezugsjahr 2026 2027 true .ja = some 2027 ∧ bezugsjahr 2026 2027 true .nein = some 2026 ∧
      bezugsjahr 2026 2027 true .offen = none ∧ bezugsjahr 2026 2027 false .ja = some 2026 ∧
      bezugsjahr 2026 2026 true .offen = some 2026 ∧ bezugsjahr 2026 2028 true .ja = some 2026 := by decide

/-- Arten der Einnahmen, die im Jahr des Anspruchs als zugeflossen gelten (Abs 1 Z 1 bis 3, lit a bis c).
    @key p19/abs1/z2 -/
inductive RueckwirkendeEinnahme where
  | pensionNachzahlung
  | bezugNachParagraph25
  | rehabilitationsgeldWiedereingliederungsgeld
  | arbeitslosengeldUmschulungsgeldNotstandshilfe
  | insolvenzNachzahlung
  | foerderungOeffentlicheMittel
  deriving DecidableEq, Repr

/-- Das Jahr, in dem die Einnahme als zugeflossen gilt: das Jahr, für das der Anspruch besteht bzw. für das sie getätigt
    wird. Bei Förderungen und Zuschüssen gilt das nicht für die in § 3 Abs 2 genannten Bezüge (Annahme: die Ausnahme
    „mit Ausnahme der in § 3 Abs 2 genannten Bezüge“ bezieht sich nur auf Förderungen und Zuschüsse, nicht auf die
    ganze Aufzählung; der Wortlaut hängt sie an den letzten Aufzählungspunkt). Dann gilt das Zuflussjahr.
    @key p19/abs1/z2 -/
def zuflussFiktionJahr (e : RueckwirkendeEinnahme) (anspruchsJahr zuflussJahr : Nat) (bezugNachParagraph3Abs2 : Bool) : Nat :=
  match e with
  | .foerderungOeffentlicheMittel => if bezugNachParagraph3Abs2 then zuflussJahr else anspruchsJahr
  | _ => anspruchsJahr

/-- Bezüge nach § 79 Abs 2 gelten als im Vorjahr zugeflossen.
    @key p19/abs1/z3 -/
def zuflussJahrBezug79 (jahr : Nat) : Nat := jahr - 1

/-- Ausgaben sind für das Kalenderjahr abzusetzen, in dem sie geleistet worden sind (Abs 2 Satz 1); für regelmäßig
    wiederkehrende Ausgaben gilt Abs 1 Satz 2 (Satz 2) entsprechend.
    @key p19/abs2/satz1
    @key p19/abs2/satz2 -/
def abzugsjahr (leistungsJahr wirtschaftlichesJahr : Nat) (regelmaessigWiederkehrend : Bool) (kurzeZeit : Wertung) :
    Option Nat :=
  bezugsjahr leistungsJahr wirtschaftlichesJahr regelmaessigWiederkehrend kurzeZeit

/-- Rückzahlungen von Einnahmen gelten in dem Kalenderjahr als abgeflossen, für das der Anspruch bestand bzw. für das sie
    getätigt wurden (Abs 2 Satz 3). Nach dem Wortlaut gilt Satz 3 nur für Rückzahlungen
    von Einnahmen nach Abs 1 Z 2 erster und zweiter Strich; die Funktion beschränkt das nicht (der Aufrufer prüft es).
    @key p19/abs2/satz3 -/
def rueckzahlungAbflussJahr (anspruchsJahr : Nat) : Nat := anspruchsJahr

/-- Arten von Vorauszahlungen, die Abs 3 nennt. -/
inductive Kostenart where
  | beratung
  | buergschaft
  | fremdmittel
  | garantie
  | miete
  | treuhand
  | vermittlung
  | vertrieb
  | verwaltung
  | andere
  deriving DecidableEq, Repr

/-- Abs 3: Vorauszahlungen bestimmter Kosten müssen gleichmäßig auf den Zeitraum der Vorauszahlung verteilt werden, außer
    sie betreffen lediglich das laufende und das folgende Jahr. `none`: Für andere Kostenarten sagt Abs 3 nichts; es bleibt
    bei Abs 2 (Ausgabe im Jahr der Leistung).
    @key p19/abs3 -/
def gleichmaessigVerteilen (k : Kostenart) (zahlungsJahr letztesJahrDesZeitraums : Nat) : Option Bool :=
  match k with
  | .andere => none
  | _ => some (decide (zahlungsJahr + 1 < letztesJahrDesZeitraums))

/-- Grenzfälle: Ein Zeitraum bis ins folgende Jahr wird nicht verteilt, bis ins übernächste Jahr schon; eine nicht genannte
    Kostenart ist nicht geregelt. -/
theorem verteilung_grenzfaelle :
    gleichmaessigVerteilen .miete 2026 2026 = some false ∧ gleichmaessigVerteilen .miete 2026 2027 = some false ∧
      gleichmaessigVerteilen .miete 2026 2028 = some true ∧ gleichmaessigVerteilen .andere 2026 2030 = none := by decide

/-! ## Die Einkunftsarten in den §§ 21 und 23 -/

/-- Die Arten land- und forstwirtschaftlicher Einkünfte des § 21 Abs 1 und 2.
    @key p21/abs1/satz1
    @key p21/abs1/z1
    @key p21/abs1/z2
    @key p21/abs1/z3
    @key p21/abs1/z4
    @key p21/abs1/z5
    @key p21/abs2/satz1
    @key p21/abs2/z3 -/
inductive LandForstEinkunft where
  | pflanzenNaturkraefte
  | tierzuchtTierhaltung
  | fischereiBienenzucht
  | jagdMitBetrieb
  | uebrigesVermoegen
  | nebenbetrieb
  | mitunternehmerGewinnanteil
  | veraeusserungsgewinn24
  deriving DecidableEq, Repr

/-- Alle Arten gehören zu den Einkünften aus Land- und Forstwirtschaft. -/
def LandForstEinkunft.einkunftsart (_ : LandForstEinkunft) : Einkunftsart := .landForstwirtschaft

/-- Jede Art des § 21 ist ein Einkunftsart-Fall der Ziffer 1. -/
theorem landForst_ziffer_eins (e : LandForstEinkunft) : e.einkunftsart.ziffer = 1 := rfl

/-- Die Jagd gehört nur dann zu den Einkünften aus Land- und Forstwirtschaft, wenn sie mit dem Betrieb einer Landwirtschaft
    oder Forstwirtschaft im Zusammenhang steht (Abs 1 Z 4).
    @key p21/abs1/z4 -/
def jagdGehoertZuLandForst (zusammenhangMitBetrieb : Wertung) : Wertung := zusammenhangMitBetrieb

/-- Nebenbetrieb ist ein Betrieb, der dem land- und forstwirtschaftlichen Hauptbetrieb zu dienen bestimmt ist (Abs 2 Z 1).
    @key p21/abs2/z1 -/
def istNebenbetrieb (dientHauptbetrieb : Wertung) : Wertung := dientHauptbetrieb

/-- Gewinnanteile von Mitunternehmern gehören zur Land- und Forstwirtschaft nur, wenn die Tätigkeit der Gesellschaft
    ausschließlich als land- und forstwirtschaftliche anzusehen ist (Abs 2 Z 2).
    @key p21/abs2/z2 -/
def mitunternehmerGewinnanteilLandForst (ausschliesslichLandForst : Wertung) : Wertung := ausschliesslichLandForst

/-- Einkünfte aus Gewerbebetrieb (§ 23 Z 1): selbständige, nachhaltige Betätigung mit Gewinnabsicht, die sich als
    Beteiligung am allgemeinen wirtschaftlichen Verkehr darstellt, wenn sie weder Land- und Forstwirtschaft noch
    selbständige Arbeit ist. Jedes Merkmal ist eine Wertung; ein feststehendes „nein“ schlägt ein offenes Merkmal.
    @key p23/t1/satz1
    @key p23/z1 -/
def gewerbebetriebTatbestand (selbstaendig nachhaltig gewinnabsicht allgemeinerVerkehr landForstOderSelbstaendigeArbeit : Wertung) :
    Wertung :=
  let merkmale : List Wertung :=
    [selbstaendig, nachhaltig, gewinnabsicht, allgemeinerVerkehr, Wertung.nicht landForstOderSelbstaendigeArbeit]
  if merkmale.any (fun m => m = .nein) then .nein
  else if merkmale.any (fun m => m = .offen) then .offen
  else .ja

/-- Ein feststehend fehlendes Merkmal schließt den Gewerbebetrieb aus, auch wenn die übrigen offen sind. -/
theorem fehlendes_merkmal_schliesst_aus :
    gewerbebetriebTatbestand .offen .nein .offen .offen .offen = .nein := by decide

/-- Sind alle Merkmale bejaht und die Abgrenzung zur Land- und Forstwirtschaft bzw. selbständigen Arbeit verneint, liegt ein
    Gewerbebetrieb vor; ist dabei die Abgrenzung offen, bleibt es offen. -/
theorem tatbestand_beispiele :
    gewerbebetriebTatbestand .ja .ja .ja .ja .nein = .ja ∧ gewerbebetriebTatbestand .ja .ja .ja .ja .offen = .offen ∧
      gewerbebetriebTatbestand .ja .ja .ja .ja .ja = .nein := by decide

/-- Gewinnanteile und Vergütungen der Mitunternehmer (§ 23 Z 2) sowie Veräußerungsgewinne im Sinne des § 24 (Z 3) sind
    Einkünfte aus Gewerbebetrieb. Ob jemand Mitunternehmer ist, ist eine Wertung.
    @key p23/z2
    @key p23/z3 -/
def gewerblicheMitunternehmerEinkuenfte (mitunternehmer : Wertung) : Wertung := mitunternehmer


/-- Die Ziffern des § 2 Abs 3 in der Reihenfolge des Gesetzes. -/
theorem ziffern_in_reihenfolge :
    [Einkunftsart.landForstwirtschaft, .selbstaendigeArbeit, .gewerbebetrieb, .nichtselbstaendigeArbeit, .kapitalvermoegen,
      .vermietungVerpachtung, .sonstige].map Einkunftsart.ziffer = [1, 2, 3, 4, 5, 6, 7] := by decide

/-- Alle drei Ausgänge der Prüfung des Verlustausgleichsverbots beim Betrieb. -/
theorem ausgleich_betrieb_ausgaenge :
    ausgleich .betrieb false .nein .ja = .nichtAusgleichsfaehig ∧ ausgleich .betrieb false .nein .nein = .ausgleichsfaehig ∧
      ausgleich .betrieb false .nein .offen = .offen := by decide

/-- Die Lesart des § 21 Abs 2 Z 2: ausschließlich land- und forstwirtschaftlich gibt Land- und Forstwirtschaft, offen bleibt offen. -/
theorem lesart_spezial_ausgaenge :
    mitunternehmerLesartSpezial .ja = some .landForstwirtschaft ∧ mitunternehmerLesartSpezial .nein = none ∧
      mitunternehmerLesartSpezial .offen = none := by decide

/-- Die Zurechnung hängt vom Einfluss (muss ja sein) und vom eigenständigen Betrieb (muss nein sein) ab. -/
theorem zurechnung_beide_richtungen :
    zurechnungAnPerson .vortragender true .nein .nein = .nein ∧ zurechnungAnPerson .vortragender true .nein .ja = .nein ∧
      zurechnungAnPerson .vortragender true .ja .offen = .offen ∧ zurechnungAnPerson .vortragender false .ja .nein = .nein := by
  decide

/-- Nur ein Wirtschaftsjahr, das im Jänner beginnt und zwölf Monate dauert, ist ein Kalenderjahr. -/
theorem kalenderjahr_grenzfaelle :
    (Wirtschaftsjahr.mk 2026 1 12).istKalenderjahr = true ∧ (Wirtschaftsjahr.mk 2026 2 12).istKalenderjahr = false ∧
      (Wirtschaftsjahr.mk 2026 1 11).istKalenderjahr = false ∧ (Wirtschaftsjahr.mk 2026 1 13).istKalenderjahr = false ∧
      (Wirtschaftsjahr.mk 2026 0 12).istKalenderjahr = false ∧ (Wirtschaftsjahr.mk 2026 7 6).istKalenderjahr = false := by decide

/-- Ein abweichendes Wirtschaftsjahr ist erlaubt, wenn einer der beiden Fälle vorliegt, sonst nicht. -/
theorem abweichendes_wirtschaftsjahr_faelle :
    abweichendesWirtschaftsjahrErlaubt true false = true ∧ abweichendesWirtschaftsjahrErlaubt false true = true ∧
      abweichendesWirtschaftsjahrErlaubt true true = true ∧ abweichendesWirtschaftsjahrErlaubt false false = false := by decide

/-- Zulässige Dauer: ein Monat mit Ausnahme zulässig, null Monate nie, dreizehn nie, zwölf immer. -/
theorem dauer_weitere_grenzfaelle :
    dauerVereinbarMitAbs6 1 true false = true ∧ dauerVereinbarMitAbs6 0 true true = false ∧
      dauerVereinbarMitAbs6 13 true true = false ∧ dauerVereinbarMitAbs6 12 false false = true ∧
      dauerVereinbarMitAbs6 1 false false = false := by decide

/-- Drei Gründe mit gemischten Wertungen: ein bejahter genügt; ohne bejahten und mit offenem bleibt es offen. -/
theorem gewichtiger_grund_gemischt :
    gewichtigerGrund [Grund.steuervorteil, .betrieblich .ja] = .ja ∧
      gewichtigerGrund [Grund.betrieblich .offen, .steuervorteil] = .offen ∧
      gewichtigerGrund [Grund.betrieblich .nein] = .nein ∧ gewichtigerGrund [] = .nein ∧
      gewichtigerGrund [Grund.betrieblich .offen, .betrieblich .ja] = .ja := by decide

/-- Die Veräußerung ist nur bei ausdrücklicher Anordnung eine Einnahme. -/
theorem veraeusserung_nur_bei_anordnung :
    veraeusserungIstEinnahme true = true ∧ veraeusserungIstEinnahme false = false := ⟨rfl, rfl⟩

/-- Das Bezugsjahr in beiden Nachbarrichtungen und in der Ferne. -/
theorem bezugsjahr_nachbarn :
    bezugsjahr 2027 2026 true .ja = some 2026 ∧ bezugsjahr 2028 2026 true .ja = some 2028 ∧
      bezugsjahr 2027 2026 true .nein = some 2027 ∧ bezugsjahr 2027 2026 true .offen = none ∧
      bezugsjahr 2026 2027 false .offen = some 2026 ∧ bezugsjahr 2025 2027 true .ja = some 2025 := by decide

/-- Die Fiktion des Zuflussjahres bei Förderungen, die nicht nach § 3 Abs 2 bezogen werden, und bei den übrigen Arten. -/
theorem zuflussfiktion_faelle :
    zuflussFiktionJahr .foerderungOeffentlicheMittel 2025 2026 true = 2026 ∧
      zuflussFiktionJahr .foerderungOeffentlicheMittel 2025 2026 false = 2025 ∧
      zuflussFiktionJahr .pensionNachzahlung 2025 2026 true = 2025 ∧ zuflussFiktionJahr .insolvenzNachzahlung 2025 2026 false = 2025 := by
  decide

/-- Bezüge nach § 79 Abs 2 gelten als im Vorjahr zugeflossen. -/
theorem bezug79_vorjahr : zuflussJahrBezug79 2027 = 2026 ∧ zuflussJahrBezug79 2001 = 2000 := by decide

/-- Das Abzugsjahr folgt für regelmäßig wiederkehrende Ausgaben dem wirtschaftlichen Jahr, sonst dem Leistungsjahr. -/
theorem abzugsjahr_faelle :
    abzugsjahr 2026 2027 true .ja = some 2027 ∧ abzugsjahr 2026 2027 false .ja = some 2026 ∧ abzugsjahr 2026 2027 true .offen = none := by
  decide

/-- Jedes Merkmal des Gewerbebetriebs einzeln verneint ergibt „nein“; ein einzelnes offenes Merkmal ergibt „offen“. -/
theorem tatbestand_einzeln :
    gewerbebetriebTatbestand .nein .ja .ja .ja .nein = .nein ∧ gewerbebetriebTatbestand .ja .nein .ja .ja .nein = .nein ∧
      gewerbebetriebTatbestand .ja .ja .nein .ja .nein = .nein ∧ gewerbebetriebTatbestand .ja .ja .ja .nein .nein = .nein ∧
      gewerbebetriebTatbestand .offen .ja .ja .ja .nein = .offen ∧ gewerbebetriebTatbestand .ja .offen .ja .ja .nein = .offen ∧
      gewerbebetriebTatbestand .ja .ja .offen .ja .nein = .offen ∧ gewerbebetriebTatbestand .ja .ja .ja .offen .nein = .offen := by
  decide

/-! ## § 22 Z 1 lit a: Stipendien und Studienbeihilfe nach Selbsterhalt -/

/-- Wie die Grenze der Studienbeihilfe nach Selbsterhalt wirkt: als Freigrenze (bis zu ihr kein Einkommensersatz,
    darüber das ganze Stipendium) oder als Freibetrag (nur der übersteigende Teil). -/
inductive StipendiumGrenze where
  | freigrenze
  | freibetrag
  deriving DecidableEq, Repr

/-- Der Teil eines Stipendiums in Cent, der wirtschaftlich Einkommensersatz ist, nach der gewählten Lesart. Der Text
    sagt „keinen wirtschaftlichen Einkommensersatz …, soweit sie jährlich insgesamt nicht höher sind“. Ob das
    Stipendium sonst Einkommensersatz ist und die Befreiung nach § 3 Abs 1 Z 3 lit e sind nicht Teil der Rechnung.
    @key p22/z1/lita/satz3 -/
def stipendiumEinkommensersatzCent (l : StipendiumGrenze) (stipendiumCent studienbeihilfeCent : Nat) : Nat :=
  match l with
  | .freigrenze => if stipendiumCent ≤ studienbeihilfeCent then 0 else stipendiumCent
  | .freibetrag => stipendiumCent - studienbeihilfeCent

/-- Die Lesarten weichen genau dann ab, wenn das Stipendium die Studienbeihilfe übersteigt und diese nicht null ist. -/
theorem stipendium_lesarten_weichen_ab_gdw (s g : Nat) :
    stipendiumEinkommensersatzCent .freigrenze s g ≠ stipendiumEinkommensersatzCent .freibetrag s g ↔
      g < s ∧ 0 < g := by
  unfold stipendiumEinkommensersatzCent
  simp only
  split <;> omega

/-- Stipendium 12 000 Euro, Studienbeihilfe 10 000 Euro: als Freigrenze 12 000, als Freibetrag 2 000 Euro; bis zur
    Studienbeihilfe in beiden Lesarten nichts. -/
theorem stipendium_fall :
    stipendiumEinkommensersatzCent .freigrenze 1200000 1000000 = 1200000 ∧
    stipendiumEinkommensersatzCent .freibetrag 1200000 1000000 = 200000 ∧
    stipendiumEinkommensersatzCent .freigrenze 1000000 1000000 = 0 ∧
    stipendiumEinkommensersatzCent .freibetrag 1000000 1000000 = 0 := by
  decide

end AustrianLawLean.EStG.Einkunftsarten
