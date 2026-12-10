import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EisbBFG.Geltung

/-!
# Entschädigung bei Einzelfahrten und Zeitfahrkarten, Erstattung und erhöhter Fahrpreis (§§ 4, 5, 7, 8, 9, 15 EisbBFG; § 78b EisbG; § 902 ABGB; Art. 19 VO (EU) 2021/782)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. EisbBFG § 4 (`NOR40263470`), § 5
(`NOR40263471`), § 7 (`NOR40148437`), § 8 (`NOR40263473`), § 9 (`NOR40263482`), § 15
(`NOR40263512`); EisbG § 78b (`NOR40264203`); ABGB § 902 (`NOR12018626`).
Unionsrecht (amtlicher deutscher Wortlaut aus EUR-Lex/CELLAR, ABl. L 172 vom 17.05.2021, S. 1,
CELEX 32021R0782): VO (EU) 2021/782 Art. 19 Abs. 1 bis 4 und Abs. 7 bis 10.

Zitate:
* **§ 4 Abs 1 Z 2 bis 5 EisbBFG:** „2. Die vom Eisenbahnunternehmen vorgegebenen Modalitäten für die
  Fahrpreisentschädigung und die Höhe des Pünktlichkeitsgrades dürfen für die Fahrgäste nicht
  unangemessen und unzumutbar sein. 3. Bei Nichterreichen eines vom Eisenbahnunternehmen im
  Vorhinein bekanntzugebenden Pünktlichkeitsgrades erhalten Fahrgäste mit Jahreskarten einmal im Jahr
  zum Ende der Geltungsdauer unaufgefordert den sich aus Z 5 ergebenden Gesamtbetrag der
  Entschädigung. Die Entschädigung kann in Form von Gutscheinen erfolgen, auf Wunsch des Fahrgasts
  muss sie allerdings in Form eines Geldbetrages erfolgen. […] Die Höhe des Pünktlichkeitsgrades hat
  für Züge im Vorort- und Regionalverkehr mindestens 95% zu entsprechen. […] 4. Ob der
  Pünktlichkeitsgrad erreicht wird oder nicht, ist im Vorort- und Regionalverkehr jeweils pro Monat zu
  ermitteln. 5. […] Die Entschädigung ist anteilig für jeden Monat, in dem der Pünktlichkeitsgrad
  nicht erreicht wurde, festzusetzen. Die Beträge haben mindestens 10% des rechnerisch auf diesen Monat
  und auf das jeweilige Eisenbahnunternehmen entfallenden Fahrpreises des Bahnanteiles einer
  Jahreskarte oder bei streckenbezogenen Jahreskarten auf den konkret auf diese Strecke
  entfallenden Fahrpreises zu betragen und sind jedenfalls auf 50 Cent Beträge auf- oder abzurunden,
  wobei Beträge von 1 bis 25 Cent sowie von 51 bis 75 Cent abgerundet und alle anderen Beträge
  aufgerundet werden.“
* **§ 4 Abs 4 Satz 2 und 3 und Abs 5 EisbBFG:** „Alle Ansprüche auf Entschädigung sind erloschen,
  wenn sie beim Eisenbahnunternehmen nicht innerhalb einer Frist von einem Jahr geltend gemacht
  worden sind. Die Frist beginnt mit dem auf den Ablauf der Geltungsdauer der Jahreskarte folgenden
  Tag. (5) Die Bestimmungen des Abs. 1 bis 4 gelten auch für Zeitfahrkarten mit einer Geltungsdauer ab
  sechs Monaten.“
* **§ 5 EisbBFG:** „Für Zeitfahrkarten mit einer Geltungsdauer von ein bis fünf Monaten sind die
  Bestimmungen des § 4 sinngemäß, mit der Ausnahme der Streckenangabe gemäß § 4 Abs. 1 Z 1 und der
  unaufgeforderten Auszahlung gemäß § 4 Abs. 1 Z 3, anzuwenden. Die Entschädigung kann vom Fahrgast
  nach Ende der Geltungsdauer geltend gemacht werden. § 9 Abs. 3 zweiter Satz gilt sinngemäß.“
* **§ 7 EisbBFG:** „Versäumt ein Fahrgast die Abfahrt des Zuges, so hat er keinen Anspruch auf
  Entschädigung. In den Beförderungsbedingungen ist jedoch festzulegen, unter welchen Bedingungen der
  Fahrpreis zu erstatten ist.“
* **§ 8 Abs 1 EisbBFG:** „Bei einer Verspätung des Zuges gemäß Art. 18 Abs. 1 der Verordnung (EU)
  2021/782, einem Ausfall des Zuges, eines versäumten Anschlusses aufgrund einer Zugverspätung oder
  bei einer Zugräumung aufgrund einer Überfüllung des Zuges hat das Eisenbahnunternehmen, soweit
  erforderlich, die Geltungsdauer des Fahrausweises zu verlängern und diesen für eine Zuggattung mit
  höherem Fahrpreis gültig zu schreiben, sofern der Fahrgast seine Fahrt fortsetzt oder die
  unentgeltliche Rückbeförderung samt Hand- bzw. Reisegepäck zum Fahrtantrittsbahnhof bzw.
  -haltestelle beansprucht.“
* **§ 9 Abs 1 bis 5 und 7 EisbBFG:** „(1) Das Eisenbahnunternehmen hat bei Fahrausweisen für
  Einzelfahrten bis vor dem ersten Geltungstag, bei Zeitfahrkarten und Gruppenfahrausweisen innerhalb
  deren Geltungsdauer den Fahrpreis ganz oder teilweise zu erstatten, wenn der Fahrausweis nicht oder
  nur teilweise oder bei Gruppenfahrausweisen von einer geringeren Teilnehmeranzahl ausgenützt worden
  ist. (2) Das Eisenbahnunternehmen hat bei Reservierungen für einen Sitzplatz bis vor dem ersten
  Geltungstag den Preis ganz oder teilweise zu erstatten […] Eisenbahnunternehmen können für die
  Erstattung von Reservierungen eine angemessene Gebühr in Höhe von maximal 50% des Reservierungspreises
  vorsehen, sofern die Stornierung nicht mindestens zehn Tage vor dem Gültigkeitstag erfolgt. (3) […]
  Erstattungsbeträge unter vier Euro pro Person können von einer Auszahlung ausgeschlossen werden.
  […] (4) Der Erstattungsbetrag gemäß Abs. 1 und 2 ist auch nach dem ersten Geltungstag gebührenfrei
  auszuzahlen, wenn der Fahrausweis oder die Reservierung aus Gründen, die das Eisenbahnunternehmen zu
  vertreten hat, nicht oder nur teilweise ausgenutzt worden ist. Der Erstattungsbetrag ist dabei auch
  bei Beträgen die unter der in Abs. 3 festgelegten Betrag liegen, vollständig und ohne Erhebung von
  Gebühren auszubezahlen. (5) Die Zahlung bzw. die Zahlungsanweisung zur Erstattung hat außer in
  entsprechend begründeten Fällen innerhalb von 30 Tagen nach Einreichung des vollständigen Antrages auf
  Erstattung zu erfolgen. […] (7) Alle Ansprüche auf Erstattung sind erloschen, wenn sie beim
  Eisenbahnunternehmen nicht innerhalb einer Frist von einem Jahr geltend gemacht worden sind. Die
  Frist beginnt mit dem auf den Ablauf der Geltungsdauer des Fahrausweises folgenden Tag.“
* **§ 15 Abs 2 und 3 EisbBFG:** „(2) […] Begründete und binnen einem Monat erhobene Einsprüche sind
  inhaltlich zu beantworten, bevor eine Mahnung ergeht und weitere außergerichtliche Betreibungs- oder
  Einbringungsmaßnahmen durchgeführt werden. […] (3) Wenn ein Fahrgast nachweist, im Zeitpunkt der
  Feststellung Inhaber eines gültigen Fahrausweises gewesen zu sein, etwa durch Nachbringen eines
  namentlich auf seine Person ausgestellten Fahr-, Ermäßigungs-, Freifahrt- oder sonstigen Ausweises,
  ist der erhöhte Fahrpreis um mindestens 90% zu reduzieren.“
* **§ 78b Abs 1 und 2 EisbG:** „(1) Die Schienen-Control Kommission hat von Amts wegen
  Beförderungsbedingungen, einschließlich der Entschädigungsbedingungen, für die Erbringung von
  Eisenbahnverkehrsdiensten im Personenverkehr auf Hauptbahnen und vernetzten Nebenbahnen ganz oder
  teilweise für unwirksam zu erklären, wenn sie gegen bundesrechtliche, unmittelbar anzuwendende
  unionsrechtliche oder völkerrechtliche Rechtsvorschriften verstoßen. (2) […] Weiters kann die
  Schienen-Control Kommission die Herstellung des rechtmäßigen Zustandes auftragen, sofern das
  Eisenbahnunternehmen, der Fahrkartenverkäufer oder die Verkehrsverbundorganisationsgesellschaft der
  aufgetragenen Neuregelung nicht angemessen nachkommt.“
* **§ 902 Abs 1 und 2 ABGB:** „(1) Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich
  anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht
  mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt. (2) Das Ende einer
  nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder
  des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit
  dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag
  dieses Monats.“

Quelle aller nationalen Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlautabgleich mit Art 19 VO (EU) 2021/782 (CELEX 32021R0782)

Verordnung (EU) 2021/782 (CELEX 32021R0782, ABl. L 172 vom 17. 5. 2021, S. 1), **am Wortlaut aus CELLAR geprüft,
10. Dezember 2026** (Abruf wie im Kopf von `EisbBFG.Geltung`):

* **Art 19 Abs 1 (Staffel):** Ohne das Recht auf Beförderung zu verlieren, besteht bei Verspätungen zwischen
  Abfahrts- und Zielort (ohne Fahrpreiserstattung nach Art 18) Anspruch auf Mindestentschädigung von „25 % des
  Preises der Fahrkarte bei einer Verspätung von 60 bis 119 Minuten“ (Buchst. a) und „50 % des Preises der
  Fahrkarte ab einer Verspätung von 120 Minuten“ (Buchst. b). Im Vorort- und Regionalverkehr sind Art 19 Abs 1 bis 4
  und 7 bis 9 nach § 2 Abs 2 Satz 1 EisbBFG ausgenommen; im Fernverkehr gilt Art 19 unmittelbar.
* **Art 19 Abs 2 (Zeitfahrkarten im Fernverkehr):** „Wenn diesen Fahrgästen während der Gültigkeitsdauer ihrer
  Zeitfahrkarte wiederholt Verspätungen oder Zugausfälle widerfahren, haben sie Anspruch auf eine angemessene
  Entschädigung gemäß den Entschädigungsbedingungen des Eisenbahnunternehmens.“ Verspätungen unter 60 Minuten
  können zusammengerechnet werden.
* **Art 19 Abs 7 und 8 (Zahlungsfrist und 4-Euro-Grenze):** Zahlung binnen eines Monats (auf Wunsch als Geldbetrag,
  Abs 7). Art 19 Abs 8 Satz 2 und 3: „Die Eisenbahnunternehmen dürfen Mindestbeträge festlegen, unterhalb deren
  keine Entschädigungszahlungen vorgenommen werden. Dieser Mindestbetrag darf höchstens 4 EUR pro Fahrkarte
  betragen.“ Das ist eine Möglichkeit des Unternehmens („dürfen“), eine Obergrenze für dessen Mindestbetrag (nicht
  eine feste Schwelle) und bezogen auf die Fahrkarte; „Fahrkarte“ bestimmt Art 3 Nr 7 als „einen in beliebiger Form
  vorliegenden, gültigen Nachweis über den Abschluss eines Beförderungsvertrags“, eine „Zeitfahrkarte“ Art 3 Nr 19
  als „eine für eine unbegrenzte Anzahl von Fahrten gültige Fahrkarte“. Von einer Summe aller Ansprüche einer Fahrt,
  einem Anspruchsgegner, einer Einreichung oder einem Zeitkartenmonat sagt der Wortlaut nichts. Die Bagatellgrenze
  für Zeitfahrkarten von ein bis fünf Monaten in diesem Modul ist die nationale aus § 9 Abs 3 Satz 2 EisbBFG
  („unter vier Euro pro Person“, über § 5 Satz 3 sinngemäß), **nicht** Art 19 Abs 8 VO (Näheres in Annahme 6).
* **Art 19 Abs 9 (Ausschluss):** Kein Anspruch bei Information über die Verspätung vor dem Fahrkartenkauf oder bei
  Ankunftsverspätung unter 60 Minuten nach Fortsetzung der Reise mit geänderter Streckenführung.
* **Art 19 Abs 10 (Haftungsbefreiung und Gegenausnahme):** Keine Entschädigungspflicht bei nachgewiesener direkter
  Folge aus (a) „außerhalb des Eisenbahnbetriebs liegende, außergewöhnliche Umstände wie extreme
  Witterungsbedingungen, große Naturkatastrophen oder schwere Krisen im Bereich der öffentlichen Gesundheit“,
  (b) Verschulden des Fahrgasts oder (c) Verhalten eines Dritten (Betreten der Gleise, Kabeldiebstahl, Notfälle im
  Zug, Strafverfolgungsmaßnahmen, Sabotage, Terrorismus), bei Buchst. a und c sofern trotz „Anwendung der nach Lage
  des Falles gebotenen Sorgfalt“ nicht vermeidbar und abwendbar. Nach UAbs 2 fallen „Streiks des Personals des
  Eisenbahnunternehmens, Handlungen oder Unterlassungen eines anderen Unternehmens, das dieselbe
  Eisenbahninfrastruktur nutzt, und Handlungen oder Unterlassungen der Infrastrukturbetreiber und Bahnhofsbetreiber“
  ausdrücklich nicht unter Buchst. c.

## Rechtsprechung

Abgefragt am 10. Dezember 2026 (`ris.py judikatur` nach Norm und Suchworten):

* **Zu `EisbBFG` und `2021/782` beim VwGH, bei der Justiz und beim VfGH (sowie CURIA/EUR-Lex zu EuGH Art. 19 VO (EU) 2021/782):**
  Im RIS 0 Treffer beim VwGH, bei der Justiz und beim VfGH; auch eine Suche auf `curia.europa.eu` /
  `eur-lex.europa.eu` nach EuGH-Entscheidungen zu Art. 19 VO (EU) 2021/782 ergab keinen abgeschlossenen
  Entscheidungstreffer („nicht gefunden“). Die einzige im RIS nachgewiesene österreichische Entscheidung zur
  VO (EU) 2021/782 ist die Vorlage des BVwG W282 2315826-1 (16. 10. 2025,
  `ECLI:AT:BVWG:2025:W282.2315826.1.00`, `BVWGT_20251016_W282_2315826_1_00`) an den EuGH zum Begriff der
  Verspätung bei vorzeitiger Abfahrt (Art. 3 Z 17 und Art. 19 VO (EU) 2021/782).
* **Prüfkriterien der Schienen-Control Kommission (SCK) zum Pünktlichkeitsgrad nach § 4 Abs 1 Z 2 EisbBFG,
  wiedergegeben in BVwG-Beschlüssen** (kein Höchstgericht, bindet nicht):
  * **BVwG 11. 3. 2020, W271 2144103-1** (`ECLI:AT:BVWG:2020:W271.2144103.1.00`,
    `BVWGT_20200311_W271_2144103_1_00`, Beschluss; noch unter VO (EG) 1371/2007 und § 4 Abs 1 Z 2 EisbBFG):
    Beschwerde gegen einen Bescheid der SCK wegen Wegfalls des Rechtsschutzinteresses nach AGB-Änderung
    zurückgewiesen (keine Sachentscheidung des BVwG). Gibt die Prüfkriterien der SCK zu § 4 Abs 1 Z 2
    (Unangemessenheit und Unzumutbarkeit) wieder: Anhebung der Minutenschwelle für Verspätungen,
    Nichtberücksichtigung ausgefallener Züge, Abstand von sieben Prozentpunkten zwischen bekanntgegebenem und
    tatsächlich erreichtem Pünktlichkeitsgrad sowie Messung über die Gesamtstrecke statt Streckenabschnitte.
  * **BVwG 16. 12. 2022, W158 2234338-1** (`ECLI:AT:BVWG:2022:W158.2234338.1.00`,
    `BVWGT_20221216_W158_2234338_1_00`, Beschluss; noch unter VO (EG) 1371/2007 und § 4 Abs 1 Z 2 EisbBFG):
    Verfahren gegen einen Bescheid der SCK (GZ SCK-19-033), der bei einem reinen Fernverkehrsunternehmen
    einen Pünktlichkeitsgrad von 90,01 % für unwirksam erklärt und mindestens 92,00 % aufgetragen hatte, nach
    freiwilliger Anpassung auf 92,00 % eingestellt. In Pkt. IV.1.1 stellt das BVwG klar, dass im reinen
    Fernverkehr keine gesetzliche Quote nach § 4 Abs 1 Z 3 gilt, hält aber die behördliche Ermessensausübung
    der SCK nach § 4 Abs 1 Z 2 (unter Berücksichtigung von Verspätungsschwelle 5 Min. 29 Sek., Abstand zum
    Ist-Wert und fehlender ausländischer Verspätungsursachen) für nachvollziehbar (obiter: nach der tragenden
    Einstellung mangels fortdauernder Beschwer: „Selbst wenn man … davon ausginge“). Anders als nach der
    früheren Rechtslage (VwGH 23. 10. 2013, 2013/03/0105) erlaube § 78b Abs 2 letzter Satz EisbG idF
    BGBl. I Nr. 40/2013 nunmehr den Auftrag eines Mindestprozentsatzes zur Herstellung des rechtmäßigen
    Zustands.
* **VwGH 23. 10. 2013, 2013/03/0105** (`ECLI:AT:VWGH:2013:2013030105.X01`, `.X03`, `.X05`, gestützt auf
  EuGH 26. 9. 2013, C-509/11, ÖBB-Personenverkehr): Unter dem früheren Art. 17 VO (EG) 1371/2007 war der
  Ausschluss von Fahrpreisentschädigungen bei höherer Gewalt unzulässig (`.X01`); die Behörde konnte
  Entschädigungsbedingungen für unwirksam erklären, aber nach alter Rechtslage (§ 78b Abs 2 Z 1 und Z 2
  EisbG idF 2010) weder konkrete Inhalte noch bestimmte Pünktlichkeitswerte vorschreiben (`.X03`, `.X05`).
  Beide Punkte sind durch das geltende Recht überholt bzw. modifiziert: Art. 19 Abs. 10 VO (EU) 2021/782
  führt ausdrücklich eine Befreiung für außergewöhnliche Umstände (bei Gegenausnahme für Streik des eigenen
  Personals) ein, und § 78b Abs 2 letzter Satz EisbG erlaubt Aufträge zur Herstellung des rechtmäßigen
  Zustands.
* **OGH RS0017517** (2 Ob 213/77; 9 ObA 103/95; 2 Ob 192/24k, `ECLI:AT:OGH0002:1977:RS0017517`, zu § 902
  Abs 2 und § 1489 ABGB — **Analogie/Lesart**, keine Entscheidung zum EisbBFG): Beginnt die Verjährungsfrist
  am Unfallstag (dort 4. 11. 1973), endet sie nach § 902 Abs 2 ABGB am Tag gleicher Zahl (4. 11. 1976).
  **Folgerung (Lesart):** Versteht man den in § 4 Abs 4 und § 9 Abs 7 EisbBFG genannten Folgetag selbst als
  Ereignistag, stützt dies die Gegenlesart (`JahresfristLesart.folgetagAlsEreignistag`).

## Spannungen

### Pünktlichkeitsgrad: Starre 95-%-Schwelle gegenüber behördlicher Angemessenheits- und Modalitätenkontrolle (§ 4 Abs 1 Z 2 und Z 3 EisbBFG)
**Art:** Ergänzung

**Wortlaut:** § 4 Abs 1 Z 3 Satz 4 EisbBFG: „Die Höhe des Pünktlichkeitsgrades hat für Züge im Vorort- und Regionalverkehr mindestens 95% zu entsprechen.“ Daneben § 4 Abs 1 Z 2 EisbBFG: „Die vom Eisenbahnunternehmen vorgegebenen Modalitäten für die Fahrpreisentschädigung und die Höhe des Pünktlichkeitsgrades dürfen für die Fahrgäste nicht unangemessen und unzumutbar sein.“

**Rechtsprechung:** Prüfkriterien der Schienen-Control Kommission, wiedergegeben in BVwG 11. 3. 2020, W271 2144103-1 (`ECLI:AT:BVWG:2020:W271.2144103.1.00`, Zurückweisung mangels Rechtsschutzinteresses nach AGB-Änderung) und BVwG 16. 12. 2022, W158 2234338-1 (`ECLI:AT:BVWG:2022:W158.2234338.1.00`, Einstellung nach Anpassung; Pkt. IV.1.1 hält das behördliche Ermessen für nachvollziehbar und stellt klar, dass im reinen Fernverkehr keine gesetzliche Quote gilt; zu § 78b Abs 2 EisbG gegenüber VwGH 23. 10. 2013, 2013/03/0105, `ECLI:AT:VWGH:2013:2013030105.X05`): Die SCK prüft im Rahmen des § 4 Abs 1 Z 2 neben der 95-%-Untergrenze im Vorort- und Regionalverkehr auch Berechnungsmodalitäten (Ausfälle, Verspätungsschwelle, Streckenbildung, Abstand zum Ist-Wert) sowie Pünktlichkeitsgrade im reinen Fernverkehr (im Anlassfall SCK-19-033: 90,01 % unwirksam, mindestens 92,00 % aufgetragen).

**Modell:** `puenktlichkeitZulaessig` prüft nur die starre gesetzliche Prozentgrenze des § 4 Abs 1 Z 3 Satz 4 (im Fernverkehr `none`). `puenktlichkeitPruefen` ergänzt dies als ausdrückliche Lesart der SCK-Prüfpraxis (wiedergegeben in BVwG W271 2144103-1 und W158 2234338-1) um die Ausfallberücksichtigung und Angemessenheitskontrolle nach § 4 Abs 1 Z 2 samt Fernverkehrs-Einzelfallprüfung; `puenktlichkeit_modalitaeten_spannung` zeigt die Abweichung bei 95 % ohne Ausfallberücksichtigung sowie im Fernverkehr (90 % vs. 92 %).

### Höhere Gewalt bei Zugverspätungen: VwGH 2013/03/0105 (VO 1371/2007) gegenüber Art. 19 Abs. 10 VO (EU) 2021/782
**Art:** Unionsrecht

**Wortlaut:** Art. 19 Abs. 10 VO (EU) 2021/782 (ABl. L 172 vom 17.05.2021, S. 1) befreit Eisenbahnunternehmen bei nachgewiesenen außergewöhnlichen Umständen außerhalb des Eisenbahnbetriebs (lit. a), Fahrgastverschulden (lit. b) und Drittverhalten (lit. c) von der Entschädigungspflicht, nimmt jedoch Streiks des eigenen Personals sowie Handlungen oder Unterlassungen anderer Infrastrukturbenutzer, Infrastrukturbetreiber und Bahnhofsbetreiber ausdrücklich von lit. c aus (UAbs. 2).

**Rechtsprechung:** VwGH 23. 10. 2013, 2013/03/0105 (`ECLI:AT:VWGH:2013:2013030105.X01`), gestützt auf EuGH 26. 9. 2013, C-509/11 (ÖBB-Personenverkehr), hielt unter dem früheren Art. 17 VO (EG) 1371/2007 den Ausschluss der Fahrpreisentschädigung bei höherer Gewalt für unionsrechtswidrig.

**Modell:** Das Modell trennt die alte Rechtslage (`hoehereGewaltBefreitAltesRecht1371`, `some false` für höhere Gewalt, `none` für übrige Ursachen) und das geltende Recht (`art19Befreit`, mit `Grundlagen.Wertung.Wertung` für die Sorgfaltsklausel bei Buchst. a und c). `hoehere_gewalt_alt_vs_neu_2021_782` zeigt den Rechtswandel bei außergewöhnlichen Umständen (`some false` unter VO 1371/2007 gegen `Wertung.ja` unter Art 19 Abs 10 VO (EU) 2021/782 bei angenommener Unvermeidbarkeit trotz gebotener Sorgfalt), während `streik_eigenes_personal_nicht_befreit` beweist, dass Streiks des eigenen Personals sowie Handlungen oder Unterlassungen der Infrastruktur- und Bahnhofsbetreiber selbst bei offener Sorgfaltswertung nicht befreien (`Wertung.nein`).

## Befunde

* **Art 19 VO (EU) 2021/782 im Fernverkehr: 25 % / 50 %-Staffel, 4-Euro-Grenze und Befreiungsgründe
  (`art19_staffel_grenzen`, `art19_mindestbetrag_grenze`, `art19_entschaedigung_fernverkehr_vs_regional`,
  `hoehere_gewalt_alt_vs_neu_2021_782`, `streik_eigenes_personal_nicht_befreit`):** Im Fernverkehr gelten
  25 % Entschädigung bei 60 bis 119 Minuten und 50 % ab 120 Minuten Verspätung; der zulässige Mindestbetrag
  liegt bei höchstens 4 Euro (400 Cent) pro Fahrkarte (Abs 8). Außergewöhnliche Umstände nach Art 19 Abs
  10 Buchst. a (darunter extreme Witterungsbedingungen) befreien bei nachgewiesener Unvermeidbarkeit trotz
  gebotener Sorgfalt nun anders als unter VwGH 2013/03/0105 (VO 1371/2007) von der Entschädigung (bei offener
  Sorgfaltswertung `.befreiungSorgfaltOffen`); Streiks des Personals des Eisenbahnunternehmens sowie Handlungen
  oder Unterlassungen anderer Unternehmen auf derselben Infrastruktur und der Infrastrukturbetreiber und
  Bahnhofsbetreiber (Art 19 Abs 10 UAbs 2) jedoch nie. Im Vorort- und Regionalverkehr liefert
  `euEntschaedigungArt19Cent` `.nichtAnwendbarNachParagraph2` (§ 2 Abs 2 EisbBFG).
* **Stückweise 50-Cent-Rundung (§ 4 Abs 1 Z 5 Satz 3, `runde50Cent_grenzen`):** Beträge mit Rest
  1 bis 25 Cent über dem letzten 50-Cent-Schritt werden abgerundet, Rest 26 bis 49 Cent aufgerundet:
  25 Cent wird zu 0, 26 Cent zu 50, 75 Cent zu 50 und 76 Cent zu 100 Cent; alle Ergebnisse sind
  stets durch 50 teilbar (`runde50Cent_durch_50_teilbar`) und monoton (`runde50Cent_monoton`).
* **Jahreskarte und 6-Monats-Karte unaufgefordert, 1–5 Monate nur auf Antrag; 4-Euro-Lesarten
  (`zeitkarte_schwellen_grenze`, `bagatell_lesarten_divergenz`, `ab_sechs_monaten_keine_bagatellgrenze`):**
  Zeitfahrkarten ab 6 Monaten fallen unter § 4 Abs 5 (unaufgeforderte Auszahlung ohne 4-Euro-Ausschluss).
  Bei 1 bis 5 Monaten (§ 5) gilt § 9 Abs 3 Satz 2 sinngemäß; ob die 4-Euro-Grenze den Gesamtbetrag der
  Karte oder jeden einzelnen Monat betrifft, ist als Lesartenpaar (`BagatellLesart`) modelliert und führt
  bei zwei verfehlten Monaten à 300 Cent zu 600 Cent vs. 0 Cent.
* **Pünktlichkeitsgrad: 95-%-Untergrenze im Vorort- und Regionalverkehr plus § 4 Abs 1 Z 2 auch im
  Fernverkehr (`puenktlichkeit_grenze`, `puenktlichkeit_modalitaeten_spannung`,
  `puenktlichkeit_fernverkehr_einzelfall`):** Nur im Vorort- und Regionalverkehr setzt § 4 Abs 1 Z 3 Satz 4
  eine starre Untergrenze von 95 %; daneben greift überall außerhalb des Stadtverkehrs die
  Angemessenheitskontrolle nach § 4 Abs 1 Z 2 (im Fernverkehr iVm Art. 19 Abs. 2 VO (EU) 2021/782).
* **Jahresfrist als explizites Lesartenpaar (`jahresfrist_erloeschen_grenze`,
  `jahresfrist_gegenlesart_grenze`, `jahresfrist_lesarten_divergenz`):** Nach Lesart A
  (`JahresfristLesart.ablaufAlsEreignistag`) endet die Frist bei Geltungsende 31. 12. 2026 am 31. 12. 2027,
  nach Gegenlesart B (`JahresfristLesart.folgetagAlsEreignistag`, gestützt auf den Folgetag als Ereignistag
  iSd § 902 Abs 2 ABGB) erst am 1. 1. 2028; am 1. 1. 2028 weichen beide Lesarten voneinander ab.
* **4-Euro-Schwelle und 50-%-Stornogebühr entfallen bei Verschulden der Bahn
  (`unternehmen_schuldet_auch_unter_400_cent`, `reservierung_storno_frist_grenze`):** Muss die Bahn
  die Nichtausnutzung vertreten (§ 9 Abs 4), wird auch ein Betrag unter 400 Cent voll und ohne
  Reservierungsgebühr (sonst bis 50 % bei Storno weniger als 10 Tage vor Geltungstag) erstattet.
* **Mindestens 90 % Nachlass auf erhöhten Fahrpreis (`erhoehter_fahrpreis_nachlass_beispiel`):** Wer
  nachträglich einen im Kontrollzeitpunkt gültigen persönlichen Fahrausweis nachweist, schuldet
  höchstens noch 10 % des erhöhten Fahrpreises (auf Cent abgerundet).

## Wertungen

Die Sorgfaltsklausel des Art 19 Abs 10 UAbs 1 Buchst. a und c VO (EU) 2021/782 („trotz Anwendung der nach Lage
des Falles gebotenen Sorgfalt“, Parameter `sorgfaltUnvermeidbar`) sowie die behördliche Angemessenheits- und
Zumutbarkeitsbewertung nach § 4 Abs 1 Z 2 EisbBFG (`PuenktlichkeitsVorgabe.modalitaetenAngemessenNachZ2`,
Voreinstellung `.offen`) werden als `Grundlagen.Wertung.Wertung` modelliert. `Art19Entschaedigung` und
`PuenktlichkeitsPruefung` tragen eigene Offen-Ausgänge (`.befreiungSorgfaltOffen`, `.angemessenheitOffenZ2`,
`.einzelfallFernverkehrNachZ2 .offen`).

**Annahmen:** (1) Alle Geldbeträge in ganzen Cent (`Nat`), Monatsanteil einer Jahreskarte als
ganzzahlig abgerundeter Centbetrag (`preisCent / laufzeitMonate`). (2) Die Beförderungsbedingungen
legen konkrete Erstattungsquoten fest (hier als Parameter übergeben, sofern § 9 Abs 1 einschlägig).
(3) **Mindestbetrag:** § 4 Abs 1 Z 5 verlangt „mindestens 10 %“ und lässt das Unternehmen die Höhe im
Vorhinein bekanntgeben; das Modell rechnet den gesetzlichen Mindestbetrag, nie einen höheren. Die Rundung auf
50 Cent kann den Betrag unter 10 % drücken; das ordnet Z 5 selbst an („jedenfalls“).
(4) **Rundung und Bruchteile eines Cent:** Bei Zeitfahrkarten (§ 4 Abs 1 Z 5) werden erst der Monatsanteil
und dann die 10 % auf ganze Cent abgerundet; bei Bruchteilen eines Cent kann das Modell abrunden, wo eine
genaue Rechnung bei „alle anderen Beträge aufgerundet werden“ aufrunden würde (Lesart). Auch bei
`euEntschaedigungArt19Cent` (Art 19 Abs 1 VO (EU) 2021/782) rundet die ganzzahlige Division auf ganze Cent
ab, da die Verordnung keine Cent-Rundungsregel vorschreibt (ausdrückliche Annahme: etwa ergeben 50 % aus
3 333 Cent im Modell 1 666 Cent statt 1 666,5 Cent; geprüft in `art19_entschaedigung_fernverkehr_vs_regional`).
(5) **Verfehlte Monate, Ausfallberücksichtigung (Lesart) und Angemessenheit:** `verfehlteMonate` und
`modalitaetenAngemessenNachZ2` sind Eingaben (unbestimmter Rechtsbegriff bzw. behördliches Ermessen der SCK,
in BVwG W158 2234338-1 Pkt. IV.1.1 obiter als nachvollziehbar beurteilt). Dass `puenktlichkeitPruefen` fehlende
Ausfallberücksichtigung (`ausfaelleBeruecksichtigt = false`) eigenständig als Verstoß gegen § 4 Abs 1 Z 2
wertet, ist eine **Lesart** nach dem in BVwG W271 2144103-1 wiedergegebenen Prüfkriterium der SCK (im
Gesetzeswortlaut sind Zugausfälle in § 4 Abs 1 Z 2–3 nicht ausdrücklich genannt, und W271 wies mangels
Rechtsschutzinteresses zurück). Ob Art 19 Abs 10 VO (EU) 2021/782 auch auf die nationale
Zeitfahrkartenentschädigung der §§ 4–5 EisbBFG durchschlägt (da § 2 Abs 2 EisbBFG Art 19 Abs 10 nicht
ausnimmt, §§ 4–5 aber keinen Befreiungstatbestand nennen), ist bislang höchstgerichtlich nicht entschieden und
wird hier nicht vorentschieden.
(6) **Unter vier Euro (Lesartenpaar; pro Person vs. pro Fahrkarte):** § 9 Abs 3 Satz 2 sagt „können …
ausgeschlossen werden“; ob das Unternehmen die Grenze anwendet, ist Parameter (`bagatellGrenzeAngewandt`,
`minBetragAusgeschlossen`). Der Wortlaut des § 9 Abs 3 trägt „pro Person“, das Modell rechnet je Zeitfahrkarte
(`Zeitkarte`); das fällt auseinander, wenn eine Person mehrere Zeitfahrkarten hat (nicht modelliert).
`zeitkartenEntschaedigung` rechnet die Gesamtsummen-Lesart (`BagatellLesart.gesamtbetragProKarte`), die sich auf
§ 4 Abs 1 Z 3 („Gesamtbetrag“) sowie als **Analogie** auf Art 19 Abs 8 Satz 3 VO (EU) 2021/782 („pro Fahrkarte“;
Analogie, da Art 19 Abs 8 im Vorort- und Regionalverkehr nach § 2 Abs 2 EisbBFG nicht gilt und § 9 Abs 3 Satz 2
„pro Person“ sagt; ob die Grenze bei mehreren Verspätungen derselben Fahrkarte nach Art 19 Abs 2 auf die Summe
oder je Verspätung zu beziehen ist, sagt auch die VO nicht) stützt; `zeitkartenEntschaedigungNach` stellt ihr die
Einzelmonats-Lesart (`BagatellLesart.jeEinzelmonat`) gegenüber (`bagatell_lesarten_divergenz`).
(7) **Jahresfrist (Lesartenpaar):** `anspruchFristgerecht` rechnet `JahresfristLesart.ablaufAlsEreignistag`
(31. 12. 2026 → 31. 12. 2027); `anspruchFristgerechtNach` stellt ihr `JahresfristLesart.folgetagAlsEreignistag`
(1. 1. 2027 + 1 Jahr = 1. 1. 2028 über `Grundlagen.Datum.folgetag`) gegenüber (`jahresfrist_lesarten_divergenz`).
(8) **Definitionssätze:** `hoehere_gewalt_alt_vs_neu_2021_782`, `streik_eigenes_personal_nicht_befreit`,
`ab_sechs_monaten_keine_bagatellgrenze`, `puenktlichkeit_grenze`, `reservierung_storno_frist_grenze`,
`unternehmen_schuldet_auch_unter_400_cent`, `erhoehter_fahrpreis_nachlass_beispiel`, `art19_staffel_grenzen`
und `art19_mindestbetrag_grenze` entfalten die jeweilige Definition und sichern die Schwellen beidseitig ab.

## Nicht modelliert

* Aufteilung von Netz-Jahreskarten auf mehrere Eisenbahnunternehmen und Dienstqualitätsnormen nach
  § 4 Abs 2 und 3 EisbBFG sowie die konkrete Zumutbarkeit bei Zugüberfüllung (§ 8 Abs 2).
* Anteilige Fahrpreisberechnung bei Hin- und Rückfahrkarten oder aufeinanderfolgenden Teilstrecken
  (Art. 19 Abs. 3 VO (EU) 2021/782), Verspätungen außerhalb der Union (Abs. 4) sowie die Frage der
  Vorverlegung der Abfahrt (Vorlage BVwG W282 2315826-1 an den EuGH).
* Abweichungen in gerichtlichen Mahn- und Inkassoverfahren (§ 15 Abs 1 und 4) und die Einspruchsfrist von
  einem Monat (§ 15 Abs 2).
* § 8 Abs 1 EisbBFG (Verlängerung der Geltungsdauer, Höherwertigkeit, Rückbeförderung) ist nur zitiert, nicht
  modelliert; ebenso die Zahlungsfrist von 30 Tagen (§ 9 Abs 5) bzw. eines Monats (Art. 19 Abs. 7 VO), der
  Wahlweg Gutschein oder Geld (§ 4 Abs 1 Z 3 Satz 2) und die Erstattung nach § 9 Abs 1 selbst.
* Die monatliche Ermittlung der Pünktlichkeit nach § 4 Abs 1 Z 4 im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Entschaedigung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.EisbBFG.Geltung
open AustrianLawLean.Grundlagen.Wertung

/-! ## Art. 19 VO (EU) 2021/782: Verspätungsentschädigung im Fernverkehr und höhere Gewalt -/

/-- Ursachenkategorie für die Haftungsbefreiung bei Verspätungsentschädigung nach Art 19 Abs 10
    VO (EU) 2021/782 (ABl. L 172 vom 17.05.2021, S. 1). -/
inductive BefreiungsgrundArt19 where
  /-- Kein Befreiungsgrund (z. B. betriebsinterne Störung). -/
  | keiner
  /-- Art 19 Abs 10 UAbs 1 Buchst. a: Außerhalb des Eisenbahnbetriebs liegende außergewöhnliche Umstände
      (z. B. extreme Witterungsbedingungen, große Naturkatastrophen, schwere Krisen im Bereich der
      öffentlichen Gesundheit); Befreiung nur bei nachgewiesener Unvermeidbarkeit trotz gebotener Sorgfalt
      (`sorgfaltUnvermeidbar : Wertung`). -/
  | aussergewoehnlicheUmstaende
  /-- Art 19 Abs 10 UAbs 1 Buchst. b: Verschulden des Fahrgasts (befreit ohne Sorgfaltsklausel). -/
  | fahrgastVerschulden
  /-- Art 19 Abs 10 UAbs 1 Buchst. c: Verhalten eines Dritten (z. B. Betreten der Gleise, Kabeldiebstahl,
      Notfälle im Zug, Strafverfolgungsmaßnahmen, Sabotage, Terrorismus); Befreiung nur bei nachgewiesener
      Unvermeidbarkeit trotz gebotener Sorgfalt (`sorgfaltUnvermeidbar : Wertung`). -/
  | drittverhalten
  /-- Art 19 Abs 10 UAbs 2: Streik des Personals des Eisenbahnunternehmens (ausdrücklich nicht befreit). -/
  | streikEigenesPersonal
  /-- Art 19 Abs 10 UAbs 2: Handlungen oder Unterlassungen anderer Unternehmen auf derselben Infrastruktur
      oder der Infrastruktur- bzw. Bahnhofsbetreiber (ausdrücklich nicht befreit). -/
  | infrastrukturOderAnderesEvu
  deriving DecidableEq, Repr

/-- Art 19 Abs 10 VO (EU) 2021/782: Ist das Eisenbahnunternehmen von der Zahlung einer
    Fahrpreisentschädigung befreit (`Wertung`)? Bei Buchst. a und c entscheidet zusätzlich die
    Sorgfaltsklausel (`sorgfaltUnvermeidbar : Wertung`: „trotz Anwendung der nach Lage des Falles gebotenen
    Sorgfalt“ unvermeidbar und unabwendbar); bei Buchst. b (Verschulden des Fahrgasts) gilt keine
    Sorgfaltsklausel (`.ja` auch bei `.offen`); Streiks des Personals des Eisenbahnunternehmens sowie
    Handlungen oder Unterlassungen anderer Unternehmen auf derselben Infrastruktur und der Infrastruktur- und
    Bahnhofsbetreiber befreien nach UAbs 2 nie (`.nein` auch bei `.offen`). **Lesart:** Der Wortlaut von
    UAbs 2 nimmt diese Fälle nur von der „Ausnahme nach Unterabsatz 1 Buchstabe c“ aus; dass sie auch nicht
    über Buchst. a (außergewöhnliche Umstände) befreien, folgt aus dem Erwägungsgrund 37 („sollten sich nicht
    auf die Haftung für Verspätungen auswirken“) und ist hier als Zuordnung nach Ursache modelliert. Die
    Beweislast („nachweisen können“) liegt beim Eisenbahnunternehmen und ist nicht Teil des Modells. -/
def art19Befreit (g : BefreiungsgrundArt19) (sorgfaltUnvermeidbar : Wertung) : Wertung :=
  match g with
  | .aussergewoehnlicheUmstaende => sorgfaltUnvermeidbar
  | .drittverhalten => sorgfaltUnvermeidbar
  | .fahrgastVerschulden => .ja
  | .keiner => .nein
  | .streikEigenesPersonal => .nein
  | .infrastrukturOderAnderesEvu => .nein

/-- Historischer Vergleich (VO (EG) 1371/2007 Art. 17 nach EuGH 26. 9. 2013, C-509/11, ÖBB-Personenverkehr,
    und VwGH 23. 10. 2013, 2013/03/0105, `ECLI:AT:VWGH:2013:2013030105.X01`): Unter der Vorgängerverordnung
    befreite höhere Gewalt (außergewöhnliche Umstände) das Eisenbahnunternehmen nicht von der
    Fahrpreisentschädigung (`some false`). Für andere Ursachen (wie Fahrgastverschulden oder Drittverhalten)
    trifft der Rechtssatz `X01` keine Aussage (`none`, ehrlich nicht modelliert). -/
def hoehereGewaltBefreitAltesRecht1371 : BefreiungsgrundArt19 → Option Bool
  | .aussergewoehnlicheUmstaende => some false
  | _ => none

/-- Befund (Spannung Unionsrecht/Novelle: VwGH 2013/03/0105 vs. Art 19 Abs 10 VO (EU) 2021/782;
    Definitionssatz, ausgewiesen): Außergewöhnliche Umstände (höhere Gewalt) befreiten unter Art 17
    VO (EG) 1371/2007 nicht (`some false`), befreien jedoch nun ausdrücklich nach Art 19 Abs 10 Buchst. a
    VO (EU) 2021/782 (`Wertung.ja`), sofern Unvermeidbarkeit trotz gebotener Sorgfalt (`.ja`) angenommen ist;
    bei offener Sorgfaltswertung bleibt auch die Befreiung offen (`Wertung.offen`). -/
theorem hoehere_gewalt_alt_vs_neu_2021_782 :
    hoehereGewaltBefreitAltesRecht1371 .aussergewoehnlicheUmstaende = some false ∧
    art19Befreit .aussergewoehnlicheUmstaende .ja = .ja ∧
    art19Befreit .aussergewoehnlicheUmstaende .offen = .offen := by
  decide

/-- Befund (Art 19 Abs 10 UAbs 1 und 2 VO (EU) 2021/782; Definitionssatz, ausgewiesen): Streiks des eigenen
    Personals und Handlungen oder Unterlassungen von Infrastruktur- bzw. Bahnhofsbetreibern oder anderen EVU
    auf derselben Infrastruktur befreien selbst bei offener Sorgfaltswertung nie (`Wertung.nein`; Wortlaut
    UAbs 2 nur für Buchst. c, darüber hinaus Erwägungsgrund 37, siehe `art19Befreit`);
    Fahrgastverschulden befreit ohne Sorgfaltsklausel immer (`Wertung.ja`), Drittverhalten bei angenommener
    Unvermeidbarkeit trotz gebotener Sorgfalt (`.ja`). -/
theorem streik_eigenes_personal_nicht_befreit :
    art19Befreit .streikEigenesPersonal .offen = .nein ∧
    art19Befreit .infrastrukturOderAnderesEvu .offen = .nein ∧
    art19Befreit .fahrgastVerschulden .offen = .ja ∧
    art19Befreit .drittverhalten .ja = .ja := by
  decide

/-- Art. 19 Abs. 1 lit. a und b VO (EU) 2021/782: Mindestentschädigungssatz in Prozent des
    Fahrkartenpreises: 0 % unter 60 Minuten, 25 % bei 60 bis 119 Minuten, 50 % ab 120 Minuten. -/
def euEntschaedigungsSatzProzent (verspaetungMin : Nat) : Nat :=
  if verspaetungMin < 60 then 0
  else if verspaetungMin < 120 then 25
  else 50

/-- Art. 19 Abs. 1 VO (EU) 2021/782 (Definitionssatz, ausgewiesen): Beidseitige Grenzabsicherung der
    60- und 120-Minuten-Schwellen (59 vs. 60 und 119 vs. 120 Minuten). -/
theorem art19_staffel_grenzen :
    euEntschaedigungsSatzProzent 59 = 0 ∧
    euEntschaedigungsSatzProzent 60 = 25 ∧
    euEntschaedigungsSatzProzent 119 = 25 ∧
    euEntschaedigungsSatzProzent 120 = 50 := by
  decide

/-- Art. 19 Abs. 1 VO (EU) 2021/782: Mehr Verspätung führt nie zu einem niedrigeren Entschädigungssatz. -/
theorem euEntschaedigungsSatzProzent_monoton {a b : Nat} (h : a ≤ b) :
    euEntschaedigungsSatzProzent a ≤ euEntschaedigungsSatzProzent b := by
  by_cases ha1 : a < 60 <;> by_cases ha2 : a < 120 <;>
  by_cases hb1 : b < 60 <;> by_cases hb2 : b < 120 <;>
  simp [euEntschaedigungsSatzProzent, ha1, ha2, hb1, hb2] <;> omega

/-- Art. 19 Abs. 8 Satz 3 VO (EU) 2021/782: Ein vom Eisenbahnunternehmen festgelegter Mindestbetrag,
    unterhalb dessen keine Entschädigung ausgezahlt wird, darf höchstens 4 Euro (400 Cent) pro Fahrkarte
    betragen. -/
def euMindestbetragArt19Zulaessig (mindestbetragCent : Nat) : Bool :=
  decide (mindestbetragCent ≤ 400)

/-- Art. 19 Abs. 8 Satz 3 VO (EU) 2021/782 (Definitionssatz, ausgewiesen): Beidseitige Grenzabsicherung
    des zulässigen Mindestbetrags (400 Cent zulässig, 401 Cent unzulässig). -/
theorem art19_mindestbetrag_grenze :
    euMindestbetragArt19Zulaessig 400 = true ∧
    euMindestbetragArt19Zulaessig 401 = false := by
  decide

/-- Ergebnis der Verspätungsentschädigung nach Art 19 VO (EU) 2021/782 iVm § 2 Abs 1–2 EisbBFG (ehrlicher
    Ergebnistyp mit Offen-Ausgang für die Sorgfaltsklausel des Art 19 Abs 10). -/
inductive Art19Entschaedigung where
  /-- Feststehender Mindestentschädigungsbetrag in Cent (`0` bei Ausschluss, Befreiung oder unter Schwelle). -/
  | betragCent (cent : Nat)
  /-- Befreiungsgrund nach Art 19 Abs 10 Buchst. a oder c liegt vor, aber die Sorgfaltswertung
      (`sorgfaltUnvermeidbar`) ist noch offen. -/
  | befreiungSorgfaltOffen
  /-- Im Stadt-, Vorort- und Regionalverkehr sind Art 19 Abs 1 bis 4 und 7 bis 9 nach § 2 Abs 1–2 EisbBFG
      ausgenommen. -/
  | nichtAnwendbarNachParagraph2
  deriving DecidableEq, Repr

/-- Art 19 Abs 1, 8, 9 und 10 VO (EU) 2021/782 iVm § 2 Abs 1–2 EisbBFG: Mindestentschädigung in Cent
    für eine Einzelfahrkarte im Fernverkehr. Im Stadt-, Vorort- und Regionalverkehr sind Art 19 Abs 1–4
    und 7–9 durch § 2 Abs 1–2 EisbBFG ausgenommen (`.nichtAnwendbarNachParagraph2`). Ein angegebener
    `mindestbetragCent` wird nach Art 19 Abs 8 Satz 3 bei 400 Cent gekappt (`Nat.min mindestbetragCent 400`).
    Annahme 4 (Rundung): Da Art 19 keine Cent-Rundungsregel nennt, rundet die ganzzahlige Division auf ganze
    Cent ab (z. B. 50 % von 3 333 Cent = 1 666 Cent < 1 666,5 Cent). Bei Art 19 Abs 10 Buchst. a und c mit
    offener Sorgfaltswertung (`sorgfaltUnvermeidbar = .offen`) liefert die Funktion `.befreiungSorgfaltOffen`,
    sofern nicht schon Vorabinformation, Art-18-Erstattung oder Verspätung unter 60 Minuten auf `0` führen. -/
def euEntschaedigungArt19Cent (va : Verkehrsart) (fahrpreisCent verspaetungMin : Nat)
    (vorabInformiert erstattungNachArt18 : Bool) (befreiung : BefreiungsgrundArt19)
    (sorgfaltUnvermeidbar : Wertung) (mindestbetragCent : Nat) : Art19Entschaedigung :=
  match va with
  | .fernverkehr =>
    if vorabInformiert || erstattungNachArt18 || verspaetungMin < 60 then .betragCent 0
    else match art19Befreit befreiung sorgfaltUnvermeidbar with
      | .ja => .betragCent 0
      | .offen => .befreiungSorgfaltOffen
      | .nein =>
        let roh := fahrpreisCent * euEntschaedigungsSatzProzent verspaetungMin / 100
        let schwelle := Nat.min mindestbetragCent 400
        if roh < schwelle then .betragCent 0 else .betragCent roh
  | .stadtverkehr | .vorortverkehr | .regionalverkehr => .nichtAnwendbarNachParagraph2

/-- Befund (Art 19 VO (EU) 2021/782 iVm § 2 Abs 2 EisbBFG): Im Fernverkehr ergeben 100 Euro Fahrpreis bei
    60 Minuten 2 500 Cent, bei 120 Minuten 5 000 Cent; bei 3 333 Cent und 120 Minuten rundet das Modell
    nach Annahme 4 auf 1 666 Cent (< 1 666,5 Cent) ab; bei außergewöhnlichen Umständen entfällt die Zahlung
    bei angenommener Unvermeidbarkeit trotz gebotener Sorgfalt (`.ja`; bei `.offen` bleibt es
    `.befreiungSorgfaltOffen`), bei Streik des eigenen Personals bleibt sie auch bei `.offen` bestehen; die
    4-Euro-Grenze (Mindestbetrag 400 Cent) wirkt beidseitig (399 vs. 400 Cent); im Regionalverkehr gilt
    Art 19 Abs 1 nicht (`.nichtAnwendbarNachParagraph2`). -/
theorem art19_entschaedigung_fernverkehr_vs_regional :
    euEntschaedigungArt19Cent .fernverkehr 10000 60 false false .keiner .offen 400 = .betragCent 2500 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .keiner .offen 400 = .betragCent 5000 ∧
    euEntschaedigungArt19Cent .fernverkehr 3333 120 false false .keiner .offen 400 = .betragCent 1666 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .aussergewoehnlicheUmstaende .ja 400
      = .betragCent 0 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .aussergewoehnlicheUmstaende .offen 400
      = .befreiungSorgfaltOffen ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 60 false false .streikEigenesPersonal .offen 400
      = .betragCent 2500 ∧
    euEntschaedigungArt19Cent .fernverkehr 1596 60 false false .keiner .offen 400 = .betragCent 0 ∧
    euEntschaedigungArt19Cent .fernverkehr 1600 60 false false .keiner .offen 400 = .betragCent 400 ∧
    euEntschaedigungArt19Cent .regionalverkehr 10000 120 false false .keiner .offen 400
      = .nichtAnwendbarNachParagraph2 := by
  decide

/-! ## §§ 4, 5 EisbBFG: Zeitfahrkarten, 50-Cent-Rundung, Pünktlichkeitsgrad und 4-Euro-Lesarten -/

/-- § 4 Abs 1 Z 5 Satz 3 EisbBFG: Rundung auf 50-Cent-Beträge: Rest 1..25 (und 51..75, d. h. Rest
    1..25 mod 50) abrunden, Rest 26..49 (und 76..99) aufrunden, 0 und 50 exakt behalten. -/
def runde50Cent (cent : Nat) : Nat :=
  let r := cent % 50
  if r = 0 then cent
  else if r ≤ 25 then cent - r
  else cent + (50 - r)

/-- § 4 Abs 1 Z 5: Das gerundete Ergebnis ist stets ein Vielfaches von 50 Cent. -/
theorem runde50Cent_durch_50_teilbar (c : Nat) : runde50Cent c % 50 = 0 := by
  unfold runde50Cent
  by_cases h1 : c % 50 = 0
  · simp [h1]
  · by_cases h2 : c % 50 ≤ 25 <;> simp [h1, h2] <;> omega

/-- § 4 Abs 1 Z 5: Die 50-Cent-Rundung ist monoton (mehr Ausgangscent ergeben nie weniger
    Entschädigung). -/
theorem runde50Cent_monoton {a b : Nat} (h : a ≤ b) : runde50Cent a ≤ runde50Cent b := by
  unfold runde50Cent
  by_cases ha1 : a % 50 = 0 <;> by_cases ha2 : a % 50 ≤ 25 <;>
  by_cases hb1 : b % 50 = 0 <;> by_cases hb2 : b % 50 ≤ 25 <;>
  simp [ha1, ha2, hb1, hb2] <;> omega

/-- § 4 Abs 1 Z 5: Beidseitige Grenzabsicherung an den Sprungstellen 25/26 und 75/76 Cent. -/
theorem runde50Cent_grenzen :
    runde50Cent 25 = 0 ∧ runde50Cent 26 = 50 ∧
    runde50Cent 75 = 50 ∧ runde50Cent 76 = 100 := by
  decide

/-- §§ 4, 5 EisbBFG: Art der Zeitfahrkarte für die Fahrpreisentschädigung. -/
structure Zeitkarte where
  /-- Geltungsdauer in Monaten (`1..12`). -/
  laufzeitMonate : Nat
  /-- Auf die konkrete Bahnstrecke entfallender Gesamtfahrpreis in Cent. -/
  bahnanteilCent : Nat
  /-- Anzahl der Monate, in denen der bekanntgegebene Pünktlichkeitsgrad nicht erreicht wurde. -/
  verfehlteMonate : Nat
  /-- Geltungsdauer auf Haupt- oder vernetzten Nebenbahnen außerhalb des Stadtverkehrs (§ 3); muss vom
      Aufrufer explizit angegeben werden (Prüfung über `Geltung.zeitfahrkartenGelten`). -/
  anwendbarNachParagraph3 : Bool
  deriving DecidableEq, Repr

/-- §§ 4 Abs 1 Z 5, Abs 5 und § 5 EisbBFG: Gesetzlicher Mindestbetrag der Entschädigung je verfehltem Monat
    (10 % des auf den Monat entfallenden Bahnanteils, auf 50 Cent gerundet; Annahmen 3 und 4). `0` heißt hier
    auch „nicht erfasst“ (Laufzeit 0 oder Karte außerhalb des Anwendungsbereichs nach § 3), nicht „kein
    Anspruch“: in diesen Fällen trifft das Modell keine Aussage über den Anspruch. -/
def monatsEntschaedigungCent (z : Zeitkarte) : Nat :=
  if z.laufzeitMonate = 0 || !z.anwendbarNachParagraph3 then 0
  else
    let monatspreis := z.bahnanteilCent / z.laufzeitMonate
    let zehnProzent := monatspreis / 10
    runde50Cent zehnProzent

/-- Lesarten zur 4-Euro-Bagatellgrenze bei Zeitfahrkarten von 1 bis 5 Monaten (§ 5 Satz 3 iVm § 9 Abs 3
    Satz 2 EisbBFG, nationale Grenze, nicht Art 19 Abs 8 VO; Analogie zu Art 19 Abs 8 Satz 3 VO (EU) 2021/782
    „pro Fahrkarte“ — Analogie, da Art 19 Abs 8 im Vorort- und Regionalverkehr nach § 2 Abs 2 EisbBFG ausgenommen
    ist und § 9 Abs 3 Satz 2 „pro Person“ sagt). Rechtsprechung im RIS: keine gefunden. -/
inductive BagatellLesart where
  /-- Bezug auf den nach Ende der Geltungsdauer geltend gemachten Gesamtbetrag der Zeitfahrkarte (§ 4 Abs 1
      Z 3 „Gesamtbetrag“, § 5 Satz 2; Analogie zu Art 19 Abs 8 „pro Fahrkarte“). -/
  | gesamtbetragProKarte
  /-- Bezug auf den einzelnen nach § 4 Abs 1 Z 5 je verfehltem Monat ermittelten Betrag. -/
  | jeEinzelmonat
  deriving DecidableEq, Repr

/-- §§ 4, 5 EisbBFG mit ausdrücklicher Bagatellgrenzen-Lesart (`BagatellLesart`): Mindestbetrag der
    Gesamtentschädigung (das Unternehmen kann im Vorhinein höhere Beträge bekanntgeben) und Art der Auszahlung
    (`true` = unaufgefordert ab sechs Monaten, § 4 Abs 5; `false` = auf Antrag nach Ende der Geltungsdauer bei
    ein bis fünf Monaten, § 5, dann mit dem Ausschluss unter 400 Cent nach § 5 Satz 3 iVm § 9 Abs 3 Satz 2 —
    nationale Grenze, nicht Art 19 Abs 8 VO). Ab sechs Monaten greift die 4-Euro-Grenze nicht. -/
def zeitkartenEntschaedigungNach (l : BagatellLesart) (z : Zeitkarte)
    (bagatellGrenzeAngewandt : Bool) : Bool × Nat :=
  let proMonat := monatsEntschaedigungCent z
  let roh := z.verfehlteMonate * proMonat
  if z.laufzeitMonate ≥ 6 then (true, roh)
  else
    let ausgezahlt :=
      if !bagatellGrenzeAngewandt then roh
      else match l with
        | .gesamtbetragProKarte => if roh < 400 then 0 else roh
        | .jeEinzelmonat => if proMonat < 400 then 0 else roh
    (false, ausgezahlt)

/-- §§ 4, 5 EisbBFG: Mindestbetrag der Gesamtentschädigung und Art der Auszahlung nach der
    Gesamtbetrags-Lesart (`BagatellLesart.gesamtbetragProKarte`); `0` bei Anwendung der Bagatellgrenze heißt
    „Auszahlung ausgeschlossen“, nicht „kein Anspruch“; ebenso heißt `0` bei `anwendbarNachParagraph3 = false`
    oder Laufzeit 0 „nicht erfasst“ (siehe `monatsEntschaedigungCent`). -/
def zeitkartenEntschaedigung (z : Zeitkarte) (bagatellGrenzeAngewandt : Bool) : Bool × Nat :=
  zeitkartenEntschaedigungNach .gesamtbetragProKarte z bagatellGrenzeAngewandt

/-- Befund (§ 4 Abs 5 vs. § 5 EisbBFG): Grenze zwischen 5 und 6 Monaten Laufzeit entscheidet über
    unaufgeforderte Auszahlung (§ 4) vs. Antragspflicht + 4-Euro-Untergrenze (§ 5). -/
theorem zeitkarte_schwellen_grenze :
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).2 = 0 ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).1 = true ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).2 = 200 := by
  decide

/-- Befund (§ 5 Satz 3 iVm § 9 Abs 3 Satz 2 EisbBFG, Lesartenvergleich): Bei einer Fünfmonatskarte um
    150 Euro (3 000 Cent Monatsanteil, 300 Cent je verfehltem Monat) mit zwei verfehlten Monaten trennen sich
    die Lesarten: bezogen auf den Gesamtbetrag werden 600 Cent (≥ 400) ausgezahlt, bezogen auf jeden
    Einzelmonat (je 300 < 400) 0 Cent. -/
theorem bagatell_lesarten_divergenz :
    zeitkartenEntschaedigungNach .gesamtbetragProKarte ⟨5, 15000, 2, true⟩ true = (false, 600) ∧
    zeitkartenEntschaedigungNach .jeEinzelmonat ⟨5, 15000, 2, true⟩ true = (false, 0) := by
  decide

/-- Befund (§ 4 Abs 5 EisbBFG; Definitionssatz, ausgewiesen): Ab sechs Monaten Geltungsdauer stimmen beide
    Bagatellgrenzen-Lesarten überein, weil § 4 nicht auf die 4-Euro-Ausschlussgrenze des § 9 Abs 3 Satz 2
    verweist. -/
theorem ab_sechs_monaten_keine_bagatellgrenze (z : Zeitkarte) (b : Bool) (h : z.laufzeitMonate ≥ 6) :
    zeitkartenEntschaedigungNach .gesamtbetragProKarte z b = (true, z.verfehlteMonate * monatsEntschaedigungCent z) ∧
    zeitkartenEntschaedigungNach .jeEinzelmonat z b = (true, z.verfehlteMonate * monatsEntschaedigungCent z) := by
  simp [zeitkartenEntschaedigungNach, h]

/-- § 4 Abs 1 Z 3 Satz 4 EisbBFG: Darf der vom Unternehmen im Vorhinein bekanntzugebende Pünktlichkeitsgrad
    nach der starren gesetzlichen Prozentgrenze so niedrig sein? Für Züge im Vorort- und Regionalverkehr muss
    er mindestens 95 % betragen. Für andere Züge nennt Z 3 keine Zahl, dort gilt nur Z 2 („nicht unangemessen
    und unzumutbar“, im Fernverkehr iVm Art. 19 Abs. 2 VO (EU) 2021/782): `none` (nicht durch eine starre
    Zahl geregelt). Siehe `puenktlichkeitPruefen` für die umfassende Prüfung nach Z 2 und Z 3. -/
def puenktlichkeitZulaessig (va : Verkehrsart) (gradProzent : Nat) : Option Bool :=
  match va with
  | .vorortverkehr | .regionalverkehr => some (decide (95 ≤ gradProzent))
  | .stadtverkehr | .fernverkehr => none

/-- § 4 Abs 1 Z 3 Satz 4 (Definitionssatz, ausgewiesen): Beidseitige Grenzabsicherung im Regionalverkehr:
    94 % unzulässig, 95 % zulässig; außerhalb des Vorort- und Regionalverkehrs `none`. -/
theorem puenktlichkeit_grenze :
    puenktlichkeitZulaessig .regionalverkehr 94 = some false ∧
    puenktlichkeitZulaessig .regionalverkehr 95 = some true ∧
    puenktlichkeitZulaessig .vorortverkehr 95 = some true ∧
    puenktlichkeitZulaessig .fernverkehr 80 = none := by
  decide

/-- Vorgaben eines Eisenbahnunternehmens für den Pünktlichkeitsgrad nach § 4 Abs 1 Z 2 und Z 3 EisbBFG
    sowie den Prüfkriterien der Schienen-Control Kommission, wiedergegeben in BVwG W271 2144103-1
    (Zurückweisung mangels Rechtsschutzinteresses) und W158 2234338-1 (Einstellung; Pkt. IV.1.1: Ermessen
    nachvollziehbar, keine gesetzliche Quote im reinen Fernverkehr). -/
structure PuenktlichkeitsVorgabe where
  /-- Verkehrsart (§ 2 Abs 5 EisbBFG). -/
  verkehrsart : Verkehrsart
  /-- Bekanntgegebener Pünktlichkeitsgrad in ganzen Prozent (z. B. 95, 92, 90). -/
  gradProzent : Nat
  /-- Werden Zugausfälle bei der Pünktlichkeitsermittlung berücksichtigt (Prüfkriterium der SCK,
      wiedergegeben in BVwG W271 2144103-1; Anwendung als eigenständige Voraussetzung ist eine Lesart)? -/
  ausfaelleBeruecksichtigt : Bool
  /-- Bewertung der Schienen-Control Kommission, ob Grad und Berechnungsmodalitäten (Minutenschwelle,
      Streckenabschnitte, Abstand zum Ist-Wert) nach § 4 Abs 1 Z 2 nicht unangemessen und unzumutbar sind
      (behördliches Ermessen, `Grundlagen.Wertung.Wertung`, Voreinstellung `.offen`). -/
  modalitaetenAngemessenNachZ2 : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der zweistufigen Prüfung des Pünktlichkeitsgrades nach §§ 3, 4 Abs 1 Z 2 und Z 3 EisbBFG
    (im Fernverkehr iVm Art 19 Abs 2 VO (EU) 2021/782), mit eigenem Offen-Ausgang für die behördliche
    Angemessenheitsbewertung. -/
inductive PuenktlichkeitsPruefung where
  /-- Gesetzliche 95-%-Untergrenze (Z 3) und Angemessenheitsgebot (Z 2) erfüllt (Vorort- und Regionalverkehr). -/
  | zulaessig
  /-- Verstoß gegen die starre 95-%-Untergrenze des § 4 Abs 1 Z 3 Satz 4 (Vorort- und Regionalverkehr). -/
  | unzulaessigUnter95
  /-- Trotz mindestens 95 % Verstoß gegen § 4 Abs 1 Z 2 wegen unangemessener Modalitäten (Lesart nach dem
      Prüfkriterium der SCK, wiedergegeben in BVwG W271 2144103-1, etwa bei fehlender Ausfallberücksichtigung
      oder bei `modalitaetenAngemessenNachZ2 = .nein`). -/
  | unzulaessigUnangemessenZ2
  /-- Vorort- und Regionalverkehr: Mindestens 95 % und Ausfälle berücksichtigt, aber die behördliche
      Angemessenheitsbewertung nach § 4 Abs 1 Z 2 ist offen (`Wertung.offen`). -/
  | angemessenheitOffenZ2
  /-- Fernverkehr: Keine gesetzliche Prozentzahl in § 4 Abs 1 Z 3; maßgeblich ist die Einzelfall- und
      Ermessensprüfung nach § 4 Abs 1 Z 2 EisbBFG und Art 19 Abs 2 VO (EU) 2021/782 (`Wertung`: `.ja`,
      `.nein` oder `.offen`). -/
  | einzelfallFernverkehrNachZ2 (angemessen : Wertung)
  /-- Stadtverkehr: § 3 Satz 2 EisbBFG nimmt das 2. Hauptstück aus. -/
  | nichtAnwendbarStadtverkehr
  deriving DecidableEq, Repr

/-- §§ 3, 4 Abs 1 Z 2 und Z 3 EisbBFG (iVm Art 19 Abs 2 VO (EU) 2021/782): Zweistufige Prüfung von
    Pünktlichkeitsgrad und Berechnungsmodalitäten (**Lesart** nach der in BVwG W271 2144103-1 und W158
    2234338-1 wiedergegebenen Prüfpraxis der SCK). Im Vorort- und Regionalverkehr stehen ein Unterschreiten
    von 95 % (Z 3) und fehlende Ausfallberücksichtigung bereits bei offener Angemessenheitswertung fest;
    andernfalls meldet `modalitaetenAngemessenNachZ2 = .offen` den Ausgang `.angemessenheitOffenZ2`. Im
    Fernverkehr entscheidet allein Z 2 im Einzelfall; im Stadtverkehr ist das 2. Hauptstück nicht anwendbar. -/
def puenktlichkeitPruefen (v : PuenktlichkeitsVorgabe) : PuenktlichkeitsPruefung :=
  match v.verkehrsart with
  | .stadtverkehr => .nichtAnwendbarStadtverkehr
  | .vorortverkehr | .regionalverkehr =>
    if v.gradProzent < 95 then .unzulaessigUnter95
    else if !v.ausfaelleBeruecksichtigt || v.modalitaetenAngemessenNachZ2 = .nein then
      .unzulaessigUnangemessenZ2
    else if v.modalitaetenAngemessenNachZ2 = .offen then .angemessenheitOffenZ2
    else .zulaessig
  | .fernverkehr =>
    if !v.ausfaelleBeruecksichtigt then .einzelfallFernverkehrNachZ2 .nein
    else .einzelfallFernverkehrNachZ2 v.modalitaetenAngemessenNachZ2

/-- Befund (Ergänzung zu § 4 Abs 1 Z 2 vs. Z 3; Lesart nach dem Prüfkriterium der SCK, wiedergegeben in
    BVwG W271 2144103-1): Ein Pünktlichkeitsgrad von 95 % im Regionalverkehr erfüllt zwar die starre
    Prozentgrenze (`puenktlichkeitZulaessig = some true`), scheitert in der Lesart von `puenktlichkeitPruefen`
    aber schon bei offener Angemessenheitswertung an § 4 Abs 1 Z 2, wenn ausgefallene Züge nicht eingerechnet
    werden; ebenso steht unter 95 % (94 %) der Verstoß schon bei `.offen` fest, während 95 % mit
    Ausfallberücksichtigung bei `.offen` `.angemessenheitOffenZ2` und bei angenommener Angemessenheit (`.ja`)
    `.zulaessig` liefert. -/
theorem puenktlichkeit_modalitaeten_spannung :
    puenktlichkeitZulaessig .regionalverkehr 95 = some true ∧
    puenktlichkeitPruefen { verkehrsart := .regionalverkehr, gradProzent := 95,
                            ausfaelleBeruecksichtigt := false } = .unzulaessigUnangemessenZ2 ∧
    puenktlichkeitPruefen { verkehrsart := .regionalverkehr, gradProzent := 95,
                            ausfaelleBeruecksichtigt := true } = .angemessenheitOffenZ2 ∧
    puenktlichkeitPruefen { verkehrsart := .regionalverkehr, gradProzent := 95,
                            ausfaelleBeruecksichtigt := true,
                            modalitaetenAngemessenNachZ2 := .ja } = .zulaessig ∧
    puenktlichkeitPruefen { verkehrsart := .regionalverkehr, gradProzent := 94,
                            ausfaelleBeruecksichtigt := true } = .unzulaessigUnter95 := by
  decide

/-- Befund (Fernverkehr, § 4 Abs 1 Z 2 EisbBFG iVm Art 19 Abs 2 VO (EU) 2021/782; Prüfkriterium der SCK,
    wiedergegeben in BVwG W158 2234338-1, Pkt. IV.1.1): Im Fernverkehr gilt keine starre 95-%-Zahl
    (`puenktlichkeitZulaessig = none`), sondern die behördliche Angemessenheitsprüfung nach § 4 Abs 1 Z 2
    (Anlassfall W158 2234338-1: der Bescheid erklärte 90,01 % für unwirksam und trug 92,00 % auf; das BVwG
    stellte ein und beurteilte das Ermessen nur obiter als nachvollziehbar; die Beispiele 90 % `.nein` und
    92 % `.ja` sind Eingaben der Wertung, keine Entscheidung; ohne Angabe `.offen`);
    im Stadtverkehr greift unabhängig von der Wertung § 3 Satz 2 (`.nichtAnwendbarStadtverkehr`). -/
theorem puenktlichkeit_fernverkehr_einzelfall :
    puenktlichkeitZulaessig .fernverkehr 90 = none ∧
    puenktlichkeitPruefen { verkehrsart := .fernverkehr, gradProzent := 90,
                            ausfaelleBeruecksichtigt := true,
                            modalitaetenAngemessenNachZ2 := .nein } = .einzelfallFernverkehrNachZ2 .nein ∧
    puenktlichkeitPruefen { verkehrsart := .fernverkehr, gradProzent := 92,
                            ausfaelleBeruecksichtigt := true,
                            modalitaetenAngemessenNachZ2 := .ja } = .einzelfallFernverkehrNachZ2 .ja ∧
    puenktlichkeitPruefen { verkehrsart := .fernverkehr, gradProzent := 92,
                            ausfaelleBeruecksichtigt := true } = .einzelfallFernverkehrNachZ2 .offen ∧
    puenktlichkeitPruefen { verkehrsart := .stadtverkehr, gradProzent := 95,
                            ausfaelleBeruecksichtigt := true } = .nichtAnwendbarStadtverkehr := by
  decide

/-! ## §§ 4 Abs 4, 9 Abs 7 EisbBFG und § 902 Abs 2 ABGB: Jahresfrist-Lesarten -/

/-- Lesarten zur Berechnung des Fristendes der einjährigen Ausschlussfrist in §§ 4 Abs 4 Satz 2–3 und
    9 Abs 7 EisbBFG („beginnt mit dem auf den Ablauf der Geltungsdauer … folgenden Tag“). Rechtsprechung
    zum EisbBFG: keine gefunden. -/
inductive JahresfristLesart where
  /-- Lesart A: Der Ablauf der Geltungsdauer (z. B. 31. 12. 2026) ist das fristauslösende Ereignis; der
      Folgetag (1. 1. 2027) zählt als erster Tag der Jahresfrist, die am 31. 12. 2027 endet. -/
  | ablaufAlsEreignistag
  /-- Gegenlesart B (analog OGH RS0017517 zu § 902 Abs 2 ABGB): Der im Gesetz genannte Folgetag
      (1. 1. 2027) wird selbst als Ereignistag des Fristbeginns gelesen; die Jahresfrist endet dann am Tag
      gleicher Zahl ein Jahr später, dem 1. 1. 2028. -/
  | folgetagAlsEreignistag
  deriving DecidableEq, Repr

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG iVm § 902 Abs 2 ABGB: Letzter Tag der Jahresfrist je Lesart. -/
def jahresfristEndeTag (l : JahresfristLesart) (geltungEnde : Datum) : Tag :=
  match l with
  | .ablaufAlsEreignistag => (plusJahre geltungEnde 1).toTag
  | .folgetagAlsEreignistag => (plusJahre geltungEnde.folgetag 1).toTag

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG mit ausdrücklicher Lesart (`JahresfristLesart`): Ist der Anspruch am
    `eingereichtTag` noch nicht erloschen? -/
def anspruchFristgerechtNach (l : JahresfristLesart) (geltungEnde : Datum) (eingereichtTag : Tag) : Bool :=
  decide (eingereichtTag ≤ jahresfristEndeTag l geltungEnde)

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG: Erlöschen nach Ablauf eines Jahres in der Lesart
    `JahresfristLesart.ablaufAlsEreignistag` (Geltungsende 31. 12. 2026 → Fristende 31. 12. 2027). Siehe
    `anspruchFristgerechtNach` für die Gegenlesart (1. 1. 2028). -/
def anspruchFristgerecht (geltungEnde : Datum) (eingereichtTag : Tag) : Bool :=
  anspruchFristgerechtNach .ablaufAlsEreignistag geltungEnde eingereichtTag

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG, Lesart A: Beidseitige Grenze der Jahresfrist bei Geltungsende 31. 12. 2026
    (Fristende 31. 12. 2027; am 1. 1. 2028 erloschen). -/
theorem jahresfrist_erloeschen_grenze :
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2027 12 31) = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = false := by
  decide

/-- §§ 4 Abs 4, 9 Abs 7 EisbBFG, Gegenlesart B: Beidseitige Grenze bei Geltungsende 31. 12. 2026
    (Fristbeginn 1. 1. 2027 als Ereignistag → Fristende 1. 1. 2028; am 2. 1. 2028 erloschen). -/
theorem jahresfrist_gegenlesart_grenze :
    anspruchFristgerechtNach .folgetagAlsEreignistag ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = true ∧
    anspruchFristgerechtNach .folgetagAlsEreignistag ⟨2026, 12, 31⟩ (tagNr 2028 1 2) = false := by
  decide

/-- Befund (§§ 4 Abs 4, 9 Abs 7 EisbBFG, Lesartenvergleich): Bei Geltungsende 31. 12. 2026 trennen sich
    beide Lesarten genau am 1. Jänner 2028 (`false` nach Lesart A, `true` nach Gegenlesart B). -/
theorem jahresfrist_lesarten_divergenz :
    anspruchFristgerechtNach .ablaufAlsEreignistag ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = false ∧
    anspruchFristgerechtNach .folgetagAlsEreignistag ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = true := by
  decide

/-! ## §§ 7, 9, 15 EisbBFG: Reservierung, 4-Euro-Grenze bei Bahnverschulden, Abfahrtsversäumnis, Ausweisnachweis -/

/-- § 9 Abs 2 Satz 2 EisbBFG: Maximale Stornogebühr für Sitzplatzreservierungen in Prozent (0 %, wenn
    Storno ≥ 10 Tage vor Gültigkeitstag; sonst höchstens 50 %, bei Bahnverschulden immer 0 %). -/
def maxReservierungsGebuehrProzent (tageVorGueltigkeit : Nat) (vonBahnVertreten : Bool) : Nat :=
  if vonBahnVertreten || 10 ≤ tageVorGueltigkeit then 0 else 50

/-- § 9 Abs 2 Satz 2: Beidseitige Tagesgrenze: 9 Tage vor Gültigkeitstag max. 50 % Gebühr,
    ab 10 Tagen 0 %. -/
theorem reservierung_storno_frist_grenze :
    maxReservierungsGebuehrProzent 9 false = 50 ∧
    maxReservierungsGebuehrProzent 10 false = 0 := by
  decide

/-- § 9 Abs 3 und 4 EisbBFG: Tatsächlicher Auszahlungsbetrag einer Erstattung in Cent.
    Unter 400 Cent darf das Unternehmen nach Abs 3 die Auszahlung ausschließen (`minBetragAusgeschlossen
    = true`), außer das Eisenbahnunternehmen hat die Nichtausnutzung zu vertreten (Abs 4: immer volle
    Auszahlung, auch unter 400 Cent). -/
def erstattungAuszahlungCent (erstattungsBetragCent : Nat) (vonBahnVertreten minBetragAusgeschlossen : Bool) :
    Nat :=
  if vonBahnVertreten then erstattungsBetragCent
  else if minBetragAusgeschlossen && erstattungsBetragCent < 400 then 0
  else erstattungsBetragCent

/-- Befund (§ 9 Abs 4 vs. Abs 3): Bei vom Unternehmen zu vertretender Nichtausnutzung gibt es volle
    Erstattung auch bei Beträgen unter 4 Euro (400 Cent); sonst Sperre bis 399 Cent und Auszahlung ab
    400 Cent. -/
theorem unternehmen_schuldet_auch_unter_400_cent :
    erstattungAuszahlungCent 399 false true = 0 ∧
    erstattungAuszahlungCent 400 false true = 400 ∧
    erstattungAuszahlungCent 399 true true = 399 := by
  decide

/-- § 7 EisbBFG (Definitionssatz, ausgewiesen: bloße Verneinung): Versäumt der Fahrgast selbst die Abfahrt,
    gibt es keinen Entschädigungsanspruch (`false`), vorbehaltlich einer Erstattung nach den
    Beförderungsbedingungen; `true` heißt nur, dass § 7 dem Anspruch nicht entgegensteht, nicht, dass er
    besteht. -/
def entschaedigungNachAbfahrtsversaeumnis (fahrgastVersaeumtAbfahrt : Bool) : Bool :=
  !fahrgastVersaeumtAbfahrt

/-- § 15 Abs 3 EisbBFG: Höchstbetrag des verbleibenden erhöhten Fahrpreises (höchstens 10 % des
    ursprünglichen erhöhten Fahrpreises), wenn ein gültiger persönlicher Fahrausweis nachgewiesen wird. -/
def maxRestNachAusweisnachweisCent (erhoehterFahrpreisCent : Nat) (gueltigNachgewiesen : Bool) : Nat :=
  if gueltigNachgewiesen then erhoehterFahrpreisCent / 10 else erhoehterFahrpreisCent

/-- § 15 Abs 3 EisbBFG: Konkrete Berechnung: bei 10 500 Cent (105 Euro) erhöhtem Fahrpreis bleiben
    höchstens 1 050 Cent (10,50 Euro). -/
theorem erhoehter_fahrpreis_nachlass_beispiel :
    maxRestNachAusweisnachweisCent 10500 true = 1050 ∧
    maxRestNachAusweisnachweisCent 10500 false = 10500 := by
  decide

/-- Nicht-Leerheit: § 7 (beide Ausgänge), Stornogebühr bei Bahnverschulden, Zwölfmonatskarte, historisches
    `none` für Nicht-Höhere-Gewalt sowie Art-19-Ausschluss bei Vorabinformation, Art-18-Erstattung oder
    Fahrgastverschulden (auch bei `sorgfaltUnvermeidbar = .offen`). -/
example :
    entschaedigungNachAbfahrtsversaeumnis true = false ∧
    entschaedigungNachAbfahrtsversaeumnis false = true ∧
    maxReservierungsGebuehrProzent 5 true = 0 ∧
    zeitkartenEntschaedigung ⟨12, 120000, 2, true⟩ false = (true, 2000) ∧
    hoehereGewaltBefreitAltesRecht1371 .fahrgastVerschulden = none ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 true false .aussergewoehnlicheUmstaende .offen 400
      = .betragCent 0 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false true .aussergewoehnlicheUmstaende .offen 400
      = .betragCent 0 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .fahrgastVerschulden .offen 400
      = .betragCent 0 := by
  decide

end AustrianLawLean.EisbBFG.Entschaedigung
