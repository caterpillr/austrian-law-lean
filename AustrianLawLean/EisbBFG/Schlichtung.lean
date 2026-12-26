import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EisbBFG.Geltung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Beförderungsausschluss, Beschwerdefristen und Schlichtung durch apf (§§ 19, 20 EisbBFG; §§ 22a, 78a EisbG; §§ 1, 2, 5, 6, 8a PFAG; §§ 1, 2, 4, 6, 14, 16, 18, 19 AStG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026. EisbBFG § 19 (`NOR40263513`), § 20
(`NOR40263514`); EisbG § 22a (`NOR40263518`), § 78a (`NOR40263520`); Passagier- und
Fahrgastrechteagenturgesetz (PFAG, Bundesgesetz über die Agentur für Passagier- und Fahrgastrechte,
BGBl. I Nr. 61/2015) § 1 (`NOR40263457`), § 2 (`NOR40263458`), § 5 (`NOR40263460`), § 6
(`NOR40263461`), § 8a (`NOR40263464`); Alternative-Streitbeilegung-Gesetz (AStG, BGBl. I Nr. 105/2015)
§ 1 (`NOR40173782`), § 2 (`NOR40173783`), § 4 (`NOR40173785`), § 6 (`NOR40173787`), § 14
(`NOR40173795`), § 16 (`NOR40173797`), § 18 (`NOR40173799`), § 19 (`NOR40173800`).
Unionsrecht (amtlicher deutscher Wortlaut aus EUR-Lex/CELLAR, ABl. L 172 vom 17.05.2021, S. 1,
CELEX 32021R0782): VO (EU) 2021/782 Art. 28 Abs. 2.

Zitate:
* **§ 19 Abs 1 bis 3 EisbBFG:** „(1) Das Eisenbahnunternehmen kann Fahrgäste, welche 1. die
  vorgeschriebene Ordnung oder Sicherheit […] nicht beachten, 2. eine Gefahr für die Sicherheit […]
  darstellen, 3. bei tätlichen Angriffen […] oder 4. sonst auf Grund ihres Zustandes oder ihres
  Verhaltens die Mitreisenden in unzumutbarer Weise belästigen, von der Beförderung ohne Vorliegen
  eines rechtskräftigen Straferkenntnisses für maximal sechs Monate ausschließen; Fahrgäste mit
  Behinderung dürfen jedoch nicht aufgrund ihres auf die Behinderung zurückzuführenden Verhaltens
  ausgeschlossen werden. Soweit der Ausschluss rechtmäßig erfolgt ist, haben die Fahrgäste diesfalls
  keinen Anspruch auf Erstattung des Fahrpreises und der sonstigen Kosten oder auf Entschädigung.
  (2) Fahrgäste, gegen die ein rechtskräftiges Straferkenntnis wegen schwerwiegender bzw.
  wiederholter Verstöße […] vorliegt, können vom Eisenbahnunternehmen befristet oder gegebenenfalls
  auch dauerhaft von der Beförderung ausgeschlossen werden. (3) Das Eisenbahnunternehmen hat dem
  Fahrgast schriftlich über einen Beförderungsausschluss nach den Abs. 1 und 2 zu unterrichten.
  Unbeschadet der Zuständigkeit der ordentlichen Gerichte können betroffene Fahrgäste sich zur
  Überprüfung der Recht- und Verhältnismäßigkeit eines ausgesprochenen befristeten oder dauerhaften
  Beförderungsausschlusses an die Agentur für Passagier- und Fahrgastrechte wenden.
  Eisenbahnunternehmen haben, die Fahrgäste im Zuge des schriftlich ausgesprochenen
  Beförderungsausschlusses über diese Überprüfungsmöglichkeit zu informieren.“
* **§ 20 Abs 7 und 8 EisbBFG:** „(7) Unbeschadet Art. 28 der Verordnung (EU) 2021/782 haben
  Eisenbahnunternehmen, Bahnhofsbetreiber, Fahrkartenverkäufer und
  Verkehrsverbundorganisationsgesellschaften die Fahrgäste darüber zu informieren, wie diese
  Beschwerden wegen behaupteter Verstöße gegen anzuwendende Bestimmungen der Verordnung (EU)
  2021/782, dieses Bundesgesetzes oder der Beilage 1 der Verordnung über die Einführung des
  Klimatickets […] sowie wegen behaupteter rechtswidriger Regelungen in den Beförderungsbedingungenen,
  einschließlich der Entschädigungsbedingungen gemäß § 22a EisbG, einbringen können. (8) Der Fahrgast
  hat die Beschwerde innerhalb von drei Monaten nach dem Vorfall einzubringen. Die Beantwortung der
  Beschwerde hat innerhalb von einem Monat, in entsprechend begründeten Fällen innerhalb höchstens
  drei Monate nach Einreichung der Beschwerde zu erfolgen.“
* **§ 22a EisbG:** „Die Tarife für die Erbringung von Eisenbahnverkehrsdiensten im Personenverkehr auf
  Hauptbahnen und vernetzten Nebenbahnen haben die Beförderungsbedingungen einschließlich der
  Entschädigungsbedingungen insbesondere gemäß dem Eisenbahn-Beförderungs- und
  Fahrgastrechtegesetz (EisbBFG), BGBl. I Nr. 40/2013, und der Verordnung (EU) 2021/782 […] zu
  enthalten.“
* **§ 78a Abs 2, 4 und 6 EisbG:** „(2) Unbeschadet der Zuständigkeit der ordentlichen Gerichte können
  Interessenvertretungen und Fahrgäste insbesondere auch Beschwerden wegen behaupteter Verstöße gegen
  anzuwendende Bestimmungen der Verordnung (EU) 2021/782, des Eisenbahn-Beförderungs- und
  Fahrgastrechtegesetzes oder der Beilage 1 der Verordnung über die Einführung des Klimatickets
  […] sowie wegen behaupteter rechtswidriger Regelungen in den Beförderungsbedingungen
  einschließlich der Entschädigungsbedingungen (§ 22a) bei der Agentur für Passagier- und
  Fahrgastrechte einbringen. […] (4) Eine Beschwerde gemäß Abs. 2 kann bei der Agentur für
  Passagier- und Fahrgastrechte eingebracht werden, nachdem die Interessenvertretung oder der
  Fahrgast das Eisenbahnunternehmen, den Fahrkartenverkäufer oder den Bahnhofsbetreiber gemäß Art. 28
  Abs. 2 der Verordnung (EU) 2021/782 befasst hat und es zu keiner Einigung gekommen ist oder binnen
  einem Monat, in begründeten Fällen binnen höchstens drei Monaten ab Eingang der Beschwerde keine
  endgültige Beantwortung durch das Eisenbahnunternehmen, den Fahrkartenverkäufer oder den
  Bahnhofsbetreiber erfolgte. […] (6) Die Agentur für Passagier- und Fahrgastrechte hat die
  Schienen-Control Kommission über gemäß Abs. 2 behandelte Beschwerden zu informieren, wenn es zu
  keiner einvernehmlichen Lösung kommt. Die Schienen-Control Kommission kann bei einer Beschwerde
  eines Fahrgasts über die Fahrpreisentschädigung, Erstattung sowie Hilfeleistung bei Verspätungen oder
  Zugausfällen, über den erhöhtem Fahrpreis oder sonstige Nebengebühren sowie über den Ausschluss von
  der Beförderung aussprechen, dass die Empfehlung der Agentur für Passagier- und Fahrgastrechte […]
  für verbindlich erklärt wird.“
* **§ 1 und § 2 Z 1 PFAG:** „Die Agentur für Passagier- und Fahrgastrechte ist einzurichten, um
  Streit- bzw. Beschwerdefälle über Verpflichtungen aus einem entgeltlichen Vertrag mit einem
  Verbraucher bzw. einer Verbraucherin und einem in § 2 Z 2 genannten Unternehmen und im Rahmen der
  Beförderung von Fahrgästen bzw. Fluggästen auf Eisenbahnen, mit Kraftfahrlinien, in der Luftfahrt
  und in der Schifffahrt bei einer unabhängigen Schlichtungsstelle zu klären und außergerichtlich
  beizulegen.“ — § 2 Z 1 erfasst Beschwerden gemäß § 78a EisbG (Eisenbahnen), § 32b KflG
  (Kraftfahrlinien), § 139a LFG (Luftfahrt) und §§ 71a, 87a SchFG (Schifffahrt).
* **§ 5 Abs 1 bis 3 und § 8a PFAG:** „(1) Vor der Einbringung einer Beschwerde an die Agentur für
  Passagier- und Fahrgastrechte ist mit dem Anliegen der betroffene Unternehmer zu befassen. Anliegen,
  die dabei nicht befriedigend gelöst worden sind, können mit Beschwerde bei der Agentur für
  Passagier- und Fahrgastrechte eingebracht werden. […] (3) Die gemäß § 2 Z 2 lit. a bis e betroffenen
  Unternehmer haben bei der Beantwortung einer Beschwerde von Fahrgästen bzw. Fluggästen auf die
  Möglichkeit der Schlichtung bei der Agentur für Passagier- und Fahrgastrechte angemessen
  hinzuweisen.“ — **§ 8a PFAG:** „Wer gegen die Verpflichtungen aus § 5 Abs. 2, 3 und 4 sowie§ 8 Abs. 2
  verstößt, begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer
  Geldstrafte bis zu 7 000 Euro zu bestrafen.“
* **§ 6 Abs 1 bis 4 PFAG:** „(1) Die Agentur für Passagier- und Fahrgastrechte hat eine Beschwerde mit
  dem Ziel der Schlichtung zwischen den Beteiligten binnen neunzig Tagen zu behandeln. Wenn sich bei
  dieser Behandlung ergeben sollte, dass es sich um eine hochkomplexe Streitigkeit handelt, so kann die
  Agentur für Passagier- und Fahrgastrechte die Behandlung auch in einem längeren Zeitraum vornehmen.
  (2) Die Agentur für Passagier- und Fahrgastrechte kann die Behandlung einer Beschwerde jedoch
  ablehnen, wenn bei der Einbringung der Beschwerde der Zeitpunkt der Befassung des betroffenen
  Unternehmers mit dem Anliegen mehr als ein Jahr zurückliegt, oder wenn das Vorbringen in der
  Beschwerde mutwillig oder derartig erscheint, dass seine Behandlung den effektiven Betrieb der
  Agentur für Passagier- und Fahrgastrechte ernsthaft beeinträchtigen würde. […] (3) Das Einbringen
  einer Beschwerde und die entsprechende Fortsetzung eines Schlichtungsverfahrens von der Agentur für
  Passagier- und Fahrgastrechte hemmen den Anfang und den Fortlauf der Verjährung sowie der sonstigen
  Fristen zur Geltendmachung der vom Schlichtungsverfahren betroffenen Rechte und Ansprüche. (4) Wenn
  die Agentur für Passagier- und Fahrgastrechte die Behandlung einer Beschwerde ablehnt, hat sie dies
  dem Einbringer bzw. der Einbringerin umgehend mitzuteilen. […] Sie kann dabei, wenn dies zur Lösung
  beitragen könnte, auch eine Empfehlung schriftlich abgeben, die unverbindlich und nicht anfechtbar
  ist.“
* **§ 1 Abs 1, § 2 und § 4 AStG:** „(1) Dieses Bundesgesetz regelt das von den Stellen zur
  alternativen Streitbeilegung gemäß § 4 Abs. 1 durchzuführende Verfahren zur alternativen Beilegung
  von Streitigkeiten über Verpflichtungen aus einem entgeltlichen Vertrag zwischen einem in Österreich
  niedergelassenen Unternehmer und einem in Österreich oder in einem sonstigen Vertragsstaat des
  Abkommens über den Europäischen Wirtschaftsraum wohnhaften Verbraucher (§ 1 des
  Konsumentenschutzgesetzes, BGBl. Nr. 140/1979).“ — **§ 2 AStG:** „Im Fall der Kollision geht eine
  Bestimmung dieses Bundesgesetzes einer anderen Gesetzesbestimmung vor, die der Umsetzung eines
  sektorspezifischen Unionsrechtsaktes über von einem Verbraucher gegen einen Unternehmer eingeleitete
  außergerichtliche Rechtsbehelfsverfahren dient.“ — **§ 4 AStG:** „(1) AS-Stellen im Sinne dieses
  Bundesgesetzes sind im Rahmen ihrer Zuständigkeit […] 4. die Agentur für Passagier- und
  Fahrgastrechte, […] und 8. die Schlichtung für Verbrauchergeschäfte. (2) Für die Behandlung von
  Beschwerden, die nicht in die Zuständigkeit einer der in Abs. 1 Z 1 bis 7 genannten AS-Stellen
  fallen, ist die Schlichtung für Verbrauchergeschäfte gemäß Abs. 1 Z 8 als Auffangschlichtungsstelle
  zusätzlich zuständig.“
* **§ 6 Abs 6 Z 1, 4 und 5 sowie Abs 7, § 14, § 16 Abs 2, § 18 und § 19 Abs 3 AStG:**
  **§ 6 Abs 6 Z 1, 4, 5 und Abs 7 AStG:** „(6) Gesetzlich oder durch Verfahrensregeln kann vorgesehen
  werden, dass die Bearbeitung einer Beschwerde abgelehnt wird, wenn 1. die Beschwerde mutwillig oder
  schikanös ist, […] 4. der Verbraucher die Beschwerde nicht innerhalb einer in den Verfahrensregeln
  festgesetzten Frist von zumindest einem Jahr ab dem Zeitpunkt, zu dem er die Beschwerde beim
  Unternehmer vorgebracht hat, bei der AS-Stelle eingereicht hat, 5. die Behandlung der Streitigkeit den
  effektiven Betrieb der AS-Stelle ernsthaft beeinträchtigen würde, […] (7) Lehnt die AS-Stelle die
  Behandlung einer Beschwerde ab, hat sie die Parteien nach Maßgabe des § 14 innerhalb von drei Wochen
  nach Eingang der vollständigen Unterlagen, unter Angabe der Gründe für die Ablehnung, zu verständigen.“
  — **§ 14 Abs 1 und 2 AStG:** „(1) Das Ergebnis des Verfahrens ist den Parteien binnen 90 Tagen nach
  Eingang der vollständigen Beschwerde schriftlich oder auf einem anderen dauerhaften Datenträger unter
  Darlegung der Gründe mitzuteilen. (2) Bei hochkomplexen Streitigkeiten kann die AS-Stelle die Frist
  gemäß Abs. 1 verlängern. Darüber sind die Parteien zu informieren.“ — **§ 16 Abs 2 AStG:** „(2) Den
  Parteien steht es frei, diesem Lösungsvorschlag zuzustimmen. Die Parteien sind vor der Erteilung einer
  Zustimmung darüber zu informieren, 1. dass sie die Wahl haben, dem Lösungsvorschlag zuzustimmen oder
  ihn abzulehnen, 2. dass die Beteiligung am Verfahren die Möglichkeit nicht ausschließt, die
  Durchsetzung ihrer Rechte vor Gericht zu suchen, […]“ — **§ 18 AStG:** „Das Einbringen einer Beschwerde
  und die gehörige Fortsetzung eines Verfahrens vor einer zuständigen AS-Stelle hemmen Anfang und
  Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der vom Verfahren betroffenen Rechte
  und Ansprüche.“ — **§ 19 Abs 3 AStG:** „Können der Unternehmer und der Verbraucher in einer Streitigkeit
  keine Einigung erzielen, so hat der Unternehmer den Verbraucher auf Papier oder einem anderen dauerhaften
  Datenträger auf die für ihn zuständige AS-Stelle oder zuständigen AS-Stellen hinzuweisen. Der Unternehmer
  hat zugleich anzugeben, ob er an einem Verfahren teilnehmen wird.“

Quelle aller nationalen Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlautabgleich mit Art. 28 Abs. 2 VO (EU) 2021/782 (CELEX 32021R0782)

Art. 28 Abs. 2 Satz 2 VO (EU) 2021/782 (ABl. L 172 vom 17.05.2021, S. 1) bestimmt wörtlich: »Eine solche
Beschwerde muss innerhalb von drei Monaten nach dem Vorfall, auf den sich die Beschwerde bezieht,
eingereicht werden.« Nach Satz 1 und 3 können Fahrgäste Beschwerden beim Eisenbahnunternehmen oder
Bahnhofsbetreiber je nach Zuständigkeitsbereich einreichen, und der Adressat gibt innerhalb eines Monats
nach Eingang eine mit Gründen versehene Antwort oder teilt in begründeten Fällen mit, dass innerhalb von
höchstens drei Monaten ab Eingang Antwort ergeht. § 20 Abs 7 und 8 EisbBFG erweitern den Kreis der
Adressaten auf Fahrkartenverkäufer und Verkehrsverbundorganisationsgesellschaften; weder Art. 28 Abs. 2
noch § 20 Abs 8 nennen eine ausdrückliche Präklusionsfolge bei Überschreitung der Dreimonatsfrist.

## Rechtsprechung

Abgefragt am 10. Dezember 2026 (`ris.py judikatur` nach Norm und Suchworten):

* **VwGH zu § 22a EisbG** (Norm `EisenbahnG 1957 §22a`): VwGH 23. 10. 2013, 2013/03/0105
  (`ECLI:AT:VWGH:2013:2013030105.X01`, `.X03`, `.X05`, gestützt auf EuGH 26. 9. 2013, C-509/11, ÖBB-Personenverkehr): Rechtssatz `.X01`: Der Ausschluss einer Fahrpreisentschädigung in Fällen höherer Gewalt in den Entschädigungsbedingungen sei »nicht mit Art 17 der Verordnung (EG) 1371/2007 … vereinbar«. Rechtssatz `.X03`: Die Entschädigungsbedingungen seien „Bedingungen des Eisenbahnunternehmens“, die das Unternehmen nach
  § 22a EisenbahnG 1957 in die Tarife aufnehmen müsse; der Schienen-Control-Kommission obliege es, sie nach dem
  Maßstab des Art 17 der VO 1371/2007 zu prüfen und gegebenenfalls ganz oder teilweise für unwirksam zu erklären.
  Beide Rechtssätze betreffen die Fassung 2010 und die VO (EG) 1371/2007; die neue VO (EU) 2021/782 (CELLAR,
  10. Dezember 2026) regelt Befreiungsgründe ausdrücklich in Art 19 Abs 10 UAbs 1 („außerhalb des
  Eisenbahnbetriebs liegende, außergewöhnliche Umstände wie extreme Witterungsbedingungen, große
  Naturkatastrophen oder schwere Krisen im Bereich der öffentlichen Gesundheit“, Verschulden des Fahrgasts,
  Drittverhalten) und nimmt „Streiks des Personals des Eisenbahnunternehmens“ in UAbs 2 von der
  Drittverhaltens-Ausnahme aus (siehe `EisbBFG.Entschaedigung`). Das Modul zitiert § 22a nur als Rahmennorm.
* **VwGH, Justiz und VfGH zu `EisbBFG`, `PFAG` und `AStG` (Alternative-Streitbeilegung-Gesetz):** 0
  einschlägige Treffer (die Justiz-Treffer zu „AStG“ betreffen das alte Ausfuhr- und
  Arbeitslosensteuerrecht bzw. Allgemeine Bedingungen, nicht das Alternative-Streitbeilegung-Gesetz
  BGBl. I Nr. 105/2015).
* **BVwG zu § 78a EisbG** (kein Höchstgericht, bindet nicht):
  * **BVwG 16. 10. 2025, W282 2315826-1** (`ECLI:AT:BVWG:2025:W282.2315826.1.00`,
    `BVWGT_20251016_W282_2315826_1_00`, Beschluss): Vorlage an den EuGH zu Art 3 Nr 17 und Nr 18, Art 17,
    Art 18 Abs 1 und Art 19 Abs 1 VO (EU) 2021/782 (Vorverlegung der Abfahrtszeit, Türfreigabe).
  * **BVwG 27. 5. 2024, W187 2285881-1** (`ECLI:AT:BVWG:2024:W187.2285881.1.00`,
    `BVWGT_20240527_W187_2285881_1_00`, Erkenntnis: Bescheid der Schienen-Control Kommission ersatzlos
    behoben, ordentliche Revision nach Art 133 Abs 4 B-VG zugelassen). Kernbegründung (Pkt. 3.2.3–3.2.4):
    Die Schienen-Control Kommission kann nur dann Verbindlichkeiten auferlegen, wenn die apf eine
    unverbindliche Empfehlung nach § 6 Abs 4 PFAG abgegeben hat, und ist auch vom Umfang her an diese
    Empfehlung gebunden; eine autonome Auferlegung von Verbindlichkeiten durch die Schienen-Control
    Kommission ist nicht vorgesehen. Als Nebenpunkt (Pkt. 3.2.5) hält das BVwG fest, dass nach § 74 Abs 1
    AVG jeder Beteiligte seine Kosten selbst trägt. **Analogie:** Das Erkenntnis erging zu § 78a Abs 5 EisbG
    aF; die Übertragung auf die Verbindlicherklärung in § 78a Abs 6 Satz 2 EisbG nF ist eine Analogie.

## Befunde

* **Ohne rechtskräftiges Straferkenntnis höchstens sechs Monate Ausschluss; Behindertenklausel als
  Lesartenpaar (`ausschluss_dauer_grenze`, `behinderung_sperrt_ausschluss`,
  `behindertenklausel_lesarten_divergenz`):** Ein präventiver Beförderungsausschluss nach § 19 Abs 1 darf
  maximal sechs Monate dauern; erst ein rechtskräftiges Straferkenntnis wegen schwerwiegender oder
  wiederholter Verstöße trägt längere oder dauerhafte Ausschlüsse (§ 19 Abs 2). Ein auf Behinderung
  zurückzuführendes Verhalten sperrt den Ausschluss nach Abs 1 (`behinderung_sperrt_ausschluss`); ob die
  Klausel auch Abs 2 sperrt, sagt der Wortlaut nicht und wird als Lesartenpaar (`BehindertenklauselLesart`)
  modelliert (`behindertenklausel_lesarten_divergenz`).
* **apf-Vorbefassung, Antwortfristen und offene Rechtsfolge des § 20 Abs 8 (`apf_braucht_vorbefassung`,
  `apf_antwortfrist_grenze`, `beschwerdefrist_lesarten_divergenz`, `pfag_strafe_7000_grenze`):** Vor der
  apf ist stets das Unternehmen zu befassen (§ 5 Abs 1 PFAG, § 78a Abs 4 EisbG); danach genügt fehlende
  Einigung oder Ablauf von 1 bzw. 3 Monaten ohne endgültige Antwort. Ob das Versäumen der 3-Monats-Frist
  des § 20 Abs 8 Satz 1 EisbBFG die apf-Beschwerde sperrt oder bloße Ordnungsvorschrift ist, trennt
  `BeschwerdefristLesart`. Die Hinweispflicht auf die apf bei Beschwerdebeantwortung steht in § 5 Abs 3
  PFAG (sowie § 19 Abs 3 AStG und § 19 Abs 3 Satz 3 EisbBFG); Verstöße gegen § 5 Abs 2–3 PFAG sind nach
  § 8a PFAG mit bis zu 7 000 Euro Geldstrafe bedroht, während eine materiell-rechtliche Folge im Gesetz
  nicht geregelt ist.
* **PFAG § 6 und AStG: Zuständigkeit, 90 Tage, 1 Jahr, 3 Wochen (AStG-Höchstfrist) und Verjährungshemmung
  (`apf_vorrang_vor_auffangstelle`, `pfag_90_tage_frist_grenze`, `pfag_ein_jahr_ablehnung_grenze`,
  `astg_ablehnung_drei_wochen_grenze`, `hemmung_verlaengert_frist`, `hemmung_rettet_anspruch_grenze`):**
  Die apf ist als AS-Stelle nach § 4 Abs 1 Z 4 AStG in den ihr zugewiesenen Verkehrsträgern allein
  zuständig, weil die Auffangschlichtungsstelle („Schlichtung für Verbrauchergeschäfte“, § 4 Abs 2 AStG)
  nur außerhalb der Zuständigkeit der Stellen nach § 4 Abs 1 Z 1 bis 7 AStG greift. Sie behandelt
  Beschwerden binnen 90 Tagen (verlängerbar bei hochkomplexen Streitigkeiten, § 6 Abs 1 PFAG, § 14 AStG),
  kann Beschwerden ablehnen, wenn die Befassung des Unternehmers mehr als ein Jahr zurückliegt (§ 6 Abs 2
  PFAG; § 6 Abs 6 Z 4 AStG erlaubt Verfahrensregeln mit zumindest einem Jahr), verständigt bei Ablehnung
  nach der AStG-Höchstfrist des § 6 Abs 7 AStG binnen höchstens drei Wochen (21 Tagen) bzw. nach § 6 Abs 4
  Satz 1 PFAG „umgehend“ (Wertungsparameter), und das gehörig fortgesetzte Schlichtungsverfahren hemmt
  Anfang und Fortlauf der Verjährung und sonstiger Fristen (§ 6 Abs 3 PFAG, § 18 AStG; im Modell ist die
  Fortlaufshemmung abgebildet).
* **Verbindlicherklärung durch Schienen-Control Kommission (`sck_verbindlichkeit_nach_bereich`,
  `keine_verbindlicherklaerung_ohne_empfehlung`):** Die Empfehlung der apf ist für sich unverbindlich und
  nicht anfechtbar (§ 6 Abs 4 Satz 4 PFAG; auch nach § 16 Abs 2 AStG ist ein Lösungsvorschlag unverbindlich:
  „Den Parteien steht es frei, diesem Lösungsvorschlag zuzustimmen“). Nur in den in § 78a Abs 6 Satz 2 EisbG
  aufgezählten Fällen kann die Schienen-Control Kommission nach erfolglosem Schlichtungsversuch **nur eine
  abgegebene Empfehlung, nur in deren Umfang** für verbindlich erklären (Analogie zu BVwG W187 2285881-1,
  Pkt. 3.2.3–3.2.4, zu § 78a Abs 5 EisbG aF; ohne abgegebene apf-Empfehlung nach § 6 Abs 4 PFAG keine
  autonome Auferlegung von Verbindlichkeiten).

## Wertungen

Die unbestimmten Rechtsbegriffe „begründeter Fall“ für die dreimonatige Antwortfrist (`BeschwerdeLage.begruendeterFallDreiMonate`,
Voreinstellung `.offen`), „hochkomplexe Streitigkeit“ (§ 6 Abs 1 PFAG, § 14 Abs 2 AStG), Mutwilligkeit oder
ernsthafte Beeinträchtigung des effektiven Betriebs (§ 6 Abs 2 PFAG, § 6 Abs 6 Z 1 und 5 AStG), „umgehend“
(§ 6 Abs 4 Satz 1 PFAG), „gehörige Fortsetzung“ (§ 6 Abs 3 PFAG, § 18 AStG) sowie in § 19 EisbBFG der
Tatbestand nach Abs 1 Z 1 bis 4 (u. a. unzumutbare Belästigung) und das auf eine Behinderung zurückzuführende
Verhalten (`AusschlussLage.grundZ1BisZ4`, `AusschlussLage.aufBehinderungZurueckzufuehren`; Ergebnis von
`ausschlussZulaessig` ebenfalls `Wertung`) sind als `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`)
modelliert. `ApfZulassung`, `ApfAblehnungsgrund` und `HemmungsErgebnis` tragen dafür eigene Offen-Ausgänge
(`.begruendeterFallOffen`, `.mutwilligOderBeeintraechtigungOffen`, `.fortsetzungOffen`); `apfBehandlungFristgerecht`
und `pfagAblehnungMitteilungFristgerecht` liefern unmittelbar eine `Wertung` nach Kleene-Logik.

**Annahmen:** (1) Die Monatsfristen des § 78a Abs 4 EisbG werden als volle Monate (`wartezeitMonate`)
angegeben; für die Jahresfrist des § 6 Abs 2 PFAG und die Verjährungshemmung des § 6 Abs 3 PFAG / § 18 AStG
wird tagesgenau über `AVG.Fristen` (`Datum`, `Tag`, `plusJahre`) gerechnet. Fällt der Jahrestag auf einen
freien Tag, ist der Ausgang bis zum nächsten Werktag offen (`.jahresfristOffen`, Issue #932): Ob Art 5 EuFrÜb auf diesen Jahrestag anzuwenden ist, sagt
weder der Text noch eine gelesene Entscheidung. (2) Unzumutbare Belästigung (Abs 1 Z 1 bis 4),
schwerwiegender Verstoß, begründeter Fall (3 Monate), Hochkomplexität (§ 6 Abs 1 PFAG), Mutwilligkeit
(§ 6 Abs 2 PFAG), „umgehend“ (§ 6 Abs 4 Satz 1 PFAG) und „gehörige Fortsetzung“ (§ 6 Abs 3 PFAG / § 18 AStG)
sind Parameter (Wertungen als `Grundlagen.Wertung.Wertung`, siehe Abschnitt „Wertungen“). (3) **Lesarten zu
§ 20 Abs 8 Satz 1 EisbBFG:** Art 28 Abs 2 VO (CELLAR, 10. Dezember 2026) stützt die Einordnung als Beschwerde
beim Unternehmen: Fahrgäste können die Beschwerde „bei jedem Eisenbahnunternehmen oder Bahnhofsbetreiber“
einreichen, und sie „muss innerhalb von drei Monaten nach dem Vorfall, auf den sich die Beschwerde bezieht,
eingereicht werden“; eine Rechtsfolge der Versäumung nennt weder die VO noch § 20 Abs 8 EisbBFG.
`apfZulassung` verwendet aus Kontinuität `BeschwerdefristLesart.sperrtApf`; `apfZulassungNach` stellt ihr
`BeschwerdefristLesart.ordnungsvorschriftOhneApfSperre` gegenüber (`beschwerdefrist_lesarten_divergenz`).
Die Hinweispflichten auf die apf stehen nicht in § 20 Abs 8, sondern in § 5 Abs 2–3 PFAG (sanktioniert in
§ 8a PFAG), § 19 Abs 3 Satz 3 EisbBFG und § 19 Abs 3 AStG; ob ein unterlassener Hinweis materiell-rechtliche
Folgen auslöst, ist nicht geregelt (`none`). (4) **Lesarten zu § 19 EisbBFG (Behindertenklausel):**
`ausschlussZulaessig` folgt `BehindertenklauselLesart.nurAbs1` (Wortlautstellung in Abs 1);
`ausschlussZulaessigNach` stellt `BehindertenklauselLesart.abs1UndAbs2` gegenüber
(`behindertenklausel_lesarten_divergenz`; das BGStG ist nicht modelliert). (5) **Verjährungshemmung:**
§ 6 Abs 3 PFAG und § 18 AStG ordnen Anfangs- und Fortlaufshemmung an; das Modell bildet nur die
Fortlaufshemmung ab und addiert bei Einbringung und angenommener gehöriger Fortsetzung (`.ja`) die
Hemmungsdauer in Tagen zum ursprünglichen Fristende (bei `.offen` `.fortsetzungOffen`; ohne
Kalendersonderregeln wie § 903 ABGB; Anfangshemmung siehe „Nicht modelliert“). Bei `.nein` ist das Ende **nicht feststehend**: Es liegt zwischen den beiden
Lesarten (`AStG.Verjaehrungshemmung.Lesart`, Issue #993), `HemmungsErgebnis.fristEndeZwischen`: nach der strengen gab es nie eine Hemmung (ursprüngliches Ende), nach der
anderen hemmt die Beschwerde bis zum Ende der gehörigen Fortsetzung, höchstens um die ganze Hemmungsdauer. (6) **Definitionssätze:**
`behinderung_sperrt_ausschluss`, `behindertenklausel_ohne_straferkenntnis_einig`, `apf_braucht_vorbefassung`,
`sck_verbindlichkeit_nach_bereich`, `keine_verbindlicherklaerung_ohne_empfehlung` und
`apf_vorrang_vor_auffangstelle` entfalten die Definitionen; die Grenzsätze prüfen alle Schwellen beidseitig.

## Nicht modelliert

* Die Anfangshemmung der Verjährung und sonstiger Fristen nach § 6 Abs 3 PFAG und § 18 AStG (das Modell
  bildet nur die Fortlaufshemmung ab) sowie Kalendersonderregeln (etwa § 903 ABGB).
* § 19 Abs 1 Satz 2 EisbBFG (kein Anspruch auf Erstattung oder Entschädigung bei rechtmäßigem Ausschluss)
  und die Rechtsfolgen eines unzulässigen Ausschlusses; `ausschlussZulaessig` beantwortet nur die Zulässigkeit
  (als `Wertung`, `.offen` = nicht entschieden).
* Der Umfang der Verbindlicherklärung („nur in deren Umfang“, § 78a Abs 6 EisbG; Beleg BVwG W187 2285881-1
  Pkt. 3.2.4 zur Vorgängerfassung): `sckVerbindlichMoeglich` beantwortet nur, ob eine Verbindlicherklärung
  möglich ist, nicht deren Reichweite, und bildet auch „wegen eines behaupteten Verstoßes“ (Abs 6 Satz 2)
  nicht ab.
* Die Kollisionsregel des § 2 AStG (Vorrang des AStG gegenüber sektorspezifischen Umsetzungsbestimmungen,
  hier nur zitiert) sowie die Abgrenzung der Verbraucher- und Inlandsunternehmensgrenze des § 1 Abs 1 AStG
  (und § 1 PFAG) gegenüber der sektorspezifischen apf-Zuständigkeit und dem Verhältnis zwischen „umgehend“
  (§ 6 Abs 4 Satz 1 PFAG) und der Drei-Wochen-Höchstfrist (§ 6 Abs 7 AStG) — bewusst nicht modelliert,
  Kandidat für Folge-Issue.
* Die Spezialgesetze der übrigen Verkehrsträger in § 2 Z 1 PFAG (§ 32b KflG, § 139a LFG,
  §§ 71a, 87a SchFG) sind in diesem Paket nicht gelesen; ihre besonderen Zuständigkeitsvoraussetzungen
  werden nicht geprüft.
* Verfahrenskostenbeiträge für gewerbliche Durchsetzungsunternehmen (§ 6 Abs 2 Satz 2 PFAG) und die
  Verfahrensrichtlinien der apf (§ 6 Abs 5 PFAG) sowie die sonstigen AS-Stellen nach § 4 Abs 1 Z 1–3 und
  5–7 AStG (Energie, Telekom, Post, Kreditwirtschaft, Internet Ombudsmann, Fertighaus) und Vertraulichkeit
  sowie Kollegialorgane (§§ 11, 15 AStG).
* Die gerichtliche Anfechtung von Schienen-Control-Bescheiden (§ 84 EisbG), § 22a EisbG (nur zitiert),
  die Pflichten der Unternehmen im Schlichtungsverfahren (§ 78a Abs 3 EisbG) und § 19 Abs 4 EisbBFG.
* Fahrgastbeirat (§ 22 EisbBFG) und reine Güterbeförderung (§§ 23 ff EisbBFG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 20 Abs 7–8 EisbBFG; §§ 22a, 78a EisbG; §§ 1, 2, 5, 6, 8a PFAG; §§ 1, 2, 4, 6, 14, 16, 18, 19 AStG; Art. 28 Abs. 2 VO (EU) 2021/782; BVwG W187 2285881-1 (Beförderungsausschluss & Behindertenklausel-Lesarten, § 20 Abs 8-Lesarten & 7 000-€-Hinweispflicht-Strafe, apf-Alleinzuständigkeit vs. AStG-Auffangstelle, 90-Tage-/1-Jahr-/3-Wochen-Fristen, Verjährungshemmung, SCK-Verbindlichkeit nur für abgegebene Empfehlung) | `behinderung_sperrt_ausschluss`, `behindertenklausel_lesarten_divergenz`, `ausschluss_dauer_grenze`, `apf_braucht_vorbefassung`, `beschwerdefrist_lesarten_divergenz`, `pfag_strafe_7000_grenze`, `apf_vorrang_vor_auffangstelle`, `pfag_90_tage_frist_grenze`, `pfag_ein_jahr_ablehnung_grenze`, `astg_ablehnung_drei_wochen_grenze`, `hemmung_rettet_anspruch_grenze`, `keine_verbindlicherklaerung_ohne_empfehlung`, `sck_verbindlichkeit_nach_bereich`

namespace AustrianLawLean.EisbBFG.Schlichtung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## § 19 EisbBFG: Beförderungsausschluss und Behindertenklausel-Lesarten -/

/-- Prüfung eines Beförderungsausschlusses nach § 19 Abs 1 und 2 EisbBFG. Die Wertungsfragen
    (`grundZ1BisZ4`, `aufBehinderungZurueckzufuehren`) sind `Grundlagen.Wertung.Wertung` ohne Voreinstellung
    zugunsten eines Ausgangs; Tatsachen (Straferkenntnis, Dauer) sind `Bool` bzw. `Option Nat`. -/
structure AusschlussLage where
  /-- Liegt ein Tatbestand nach § 19 Abs 1 Z 1 bis 4 vor (u. a. unzumutbare Belästigung; Wertung)? -/
  grundZ1BisZ4 : Wertung
  /-- Handelt es sich bloß um ein auf eine Behinderung zurückzuführendes Verhalten (Abs 1 Halbsatz 2;
      Wertung)? Ohne Angabe bleibt die Frage `.offen`. -/
  aufBehinderungZurueckzufuehren : Wertung := .offen
  /-- Liegt ein rechtskräftiges Straferkenntnis wegen schwerwiegender oder wiederholter Verstöße gegen die
      Ordnung oder Sicherheit vor (§ 19 Abs 2; Tatsache)? -/
  rechtskraeftigesStraferkenntnis : Bool := false
  /-- Vorgesehene Ausschlussdauer in Monaten (`none` = dauerhaft). -/
  dauerMonate : Option Nat
  deriving DecidableEq, Repr

/-- Lesarten zur Reichweite der Behindertenklausel des § 19 Abs 1 Satz 1 Halbsatz 2 EisbBFG im Verhältnis
    zu Abs 2 (Ausschluss bei rechtskräftigem Straferkenntnis). Rechtsprechung im RIS: keine gefunden. -/
inductive BehindertenklauselLesart where
  /-- Enge Wortlautlesart: Die Klausel steht nur in Abs 1 und sperrt einen Ausschluss nach Abs 2 nicht. -/
  | nurAbs1
  /-- Systematisch-teleologische Lesart: Die Behindertenklausel sperrt auch Ausschlüsse nach Abs 2. -/
  | abs1UndAbs2
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2 EisbBFG mit ausdrücklicher Lesart (`BehindertenklauselLesart`): Ist der Ausschluss
    zulässig (`Wertung`)? Abs 2 verlangt nur das rechtskräftige Straferkenntnis (dann befristet oder
    dauerhaft), nicht zusätzlich einen Tatbestand nach Abs 1 Z 1 bis 4. Abs 1 gilt ohne Straferkenntnis:
    Tatbestand Z 1 bis 4, höchstens sechs Monate, nicht wegen eines auf die Behinderung zurückzuführenden
    Verhaltens. `.offen` bedeutet: nach den angegebenen Wertungen ist die Zulässigkeit nicht entschieden
    (nicht „zulässig“ und nicht „unzulässig“). Dass ein rechtmäßiger Ausschluss keinen Anspruch auf
    Erstattung oder Entschädigung auslöst (§ 19 Abs 1 Satz 2), ist nicht modelliert. -/
def ausschlussZulaessigNach (l : BehindertenklauselLesart) (a : AusschlussLage) : Wertung :=
  let abs2Erlaubt := match l with
    | .nurAbs1 => Wertung.ofBool a.rechtskraeftigesStraferkenntnis
    | .abs1UndAbs2 =>
        Wertung.und (Wertung.ofBool a.rechtskraeftigesStraferkenntnis) (Wertung.nicht a.aufBehinderungZurueckzufuehren)
  let abs1Erlaubt :=
    Wertung.und (Wertung.und a.grundZ1BisZ4 (Wertung.nicht a.aufBehinderungZurueckzufuehren))
      (match a.dauerMonate with
       | none => .nein
       | some m => Wertung.ofBool (decide (m ≤ 6)))
  Wertung.oder abs2Erlaubt abs1Erlaubt

/-- § 19 Abs 1 und 2 EisbBFG in der engen Wortlautlesart (`BehindertenklauselLesart.nurAbs1`). Siehe
    `ausschlussZulaessigNach` für die Gegenlesart (`BehindertenklauselLesart.abs1UndAbs2`). -/
def ausschlussZulaessig (a : AusschlussLage) : Wertung :=
  ausschlussZulaessigNach .nurAbs1 a

/-- Befund (§ 19 Abs 1 Halbsatz 2; Definitionssatz, ausgewiesen): Ohne rechtskräftiges Straferkenntnis darf ein
    nachweislich auf die Behinderung zurückzuführendes Verhalten (`.ja`) nicht zum Ausschluss führen. -/
theorem behinderung_sperrt_ausschluss (a : AusschlussLage)
    (h : a.aufBehinderungZurueckzufuehren = .ja) (h2 : a.rechtskraeftigesStraferkenntnis = false) :
    ausschlussZulaessig a = .nein := by
  unfold ausschlussZulaessig ausschlussZulaessigNach
  rw [h, h2]
  cases a.grundZ1BisZ4 <;> cases a.dauerMonate <;> simp [Wertung.ofBool, Wertung.und, Wertung.oder, Wertung.nicht]

/-- Befund (§ 19 Abs 1 EisbBFG; Definitionssatz, ausgewiesen): Ohne rechtskräftiges Straferkenntnis stimmen
    beide Lesarten der Behindertenklausel für alle Fälle überein. -/
theorem behindertenklausel_ohne_straferkenntnis_einig (a : AusschlussLage)
    (h : a.rechtskraeftigesStraferkenntnis = false) :
    ausschlussZulaessigNach .nurAbs1 a = ausschlussZulaessigNach .abs1UndAbs2 a := by
  simp [ausschlussZulaessigNach, h, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- Befund (§ 19 Abs 1 vs. Abs 2 EisbBFG, Lesartenvergleich): Liegt ein rechtskräftiges Straferkenntnis vor,
    beruht das Verhalten aber nachweislich auf einer Behinderung, trennen sich die Lesarten (`nurAbs1` =
    `.ja`, `abs1UndAbs2` = `.nein`). -/
theorem behindertenklausel_lesarten_divergenz :
    ausschlussZulaessigNach .nurAbs1
      { grundZ1BisZ4 := .nein, aufBehinderungZurueckzufuehren := .ja,
        rechtskraeftigesStraferkenntnis := true, dauerMonate := some 12 } = .ja ∧
    ausschlussZulaessigNach .abs1UndAbs2
      { grundZ1BisZ4 := .nein, aufBehinderungZurueckzufuehren := .ja,
        rechtskraeftigesStraferkenntnis := true, dauerMonate := some 12 } = .nein := by
  decide

/-- Befund (§ 19 Abs 1 vs. Abs 2): Beidseitige Grenze bei 6 Monaten ohne Straferkenntnis, soweit die
    Wertungen entschieden sind (Tatbestand `.ja`, keine Behinderung `.nein`): 6 Monate zulässig, 7 Monate
    (oder dauerhaft) unzulässig; mit Straferkenntnis dauerhaft zulässig, auch ohne Tatbestand nach Abs 1
    Z 1 bis 4. Bleibt die Behinderungsfrage offen, ist auch das Ergebnis `.offen` und nicht „zulässig“. -/
theorem ausschluss_dauer_grenze :
    ausschlussZulaessig { grundZ1BisZ4 := .ja, aufBehinderungZurueckzufuehren := .nein,
                          dauerMonate := some 6 } = .ja ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, aufBehinderungZurueckzufuehren := .nein,
                          dauerMonate := some 7 } = .nein ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, aufBehinderungZurueckzufuehren := .nein,
                          dauerMonate := none } = .nein ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, rechtskraeftigesStraferkenntnis := true,
                          dauerMonate := none } = .ja ∧
    ausschlussZulaessig { grundZ1BisZ4 := .nein, rechtskraeftigesStraferkenntnis := true,
                          dauerMonate := none } = .ja ∧
    ausschlussZulaessig { grundZ1BisZ4 := .nein, dauerMonate := some 1 } = .nein ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, dauerMonate := some 6 } = .offen := by
  decide

/-! ## § 20 Abs 7–8 EisbBFG, Art. 28 Abs. 2 VO (EU) 2021/782, § 78a EisbG und § 5 / § 8a PFAG -/

/-- Beschwerde des Fahrgasts nach § 20 Abs 8 EisbBFG, Art 28 Abs 2 VO (EU) 2021/782 und § 78a Abs 4
    EisbG. -/
structure BeschwerdeLage where
  /-- Wurde die Beschwerde binnen drei Monaten nach dem Vorfall beim Adressaten nach § 20 Abs 7 EisbBFG bzw.
      Art 28 Abs 2 VO (EU) 2021/782 eingebracht (§ 20 Abs 8 Satz 1)? Muss explizit angegeben werden (keine
      Voreinstellung `true`). -/
  binnenDreiMonatenEingebracht : Bool
  /-- Wurde das Unternehmen gemäß Art 28 Abs 2 VO (EU) 2021/782 und § 5 Abs 1 PFAG bereits vorbefasst? -/
  unternehmenVorbefasst : Bool
  /-- Kam es nach der Vorbefassung zu keiner Einigung (§ 78a Abs 4 EisbG)? `false` heißt: Einigung oder noch
      offen. -/
  keineEinigung : Bool := false
  /-- Volle Monate seit Eingang der Beschwerde beim Unternehmen. -/
  wartezeitMonate : Nat := 0
  /-- Liegt ein begründeter Fall vor, in dem die Beantwortung bis zu drei Monate statt einen Monat dauern darf
      (§ 20 Abs 8 Satz 2 EisbBFG, Art 28 Abs 2 VO, § 78a Abs 4 EisbG; Wertung, Voreinstellung `.offen`)? -/
  begruendeterFallDreiMonate : Wertung := .offen
  /-- Liegt bereits eine endgültige Beantwortung durch das Unternehmen vor? -/
  endgueltigeAntwortVorhanden : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang der Zulässigkeitsprüfung für eine apf-Schlichtung nach § 78a Abs 4 EisbG und § 20 Abs 8
    EisbBFG (mit eigenem Offen-Ausgang für die Wertung `begruendeterFallDreiMonate`). -/
inductive ApfZulassung where
  /-- Zulässig nach § 78a Abs 4 EisbG (Vorbefassung erfolgt und keine Einigung bzw. Fristablauf). -/
  | zulaessig
  /-- Erst muss das Unternehmen befasst werden (§ 5 Abs 1 PFAG, § 78a Abs 4 EisbG). -/
  | erstUnternehmenBefassen
  /-- Antwortfrist (1 bzw. begründet 3 Monate) läuft noch ohne endgültige Ablehnung. -/
  | antwortfristLaeuftNoch
  /-- Wartezeit liegt bei 1 oder 2 Monaten ohne endgültige Antwort, aber ob ein begründeter Fall für die
      dreimonatige Antwortfrist vorliegt, ist offen (`Wertung.offen`). -/
  | begruendeterFallOffen
  /-- Das Unternehmen hat endgültig geantwortet und es kam zu einer Einigung. -/
  | einigungErzielt
  /-- Beschwerdefrist von 3 Monaten beim Unternehmen versäumt (§ 20 Abs 8 Satz 1; nur unter
      `BeschwerdefristLesart.sperrtApf`). -/
  | beschwerdefristVersaeumt
  deriving DecidableEq, Repr

/-- Lesarten zur Rechtsfolge der Dreimonatsfrist in § 20 Abs 8 Satz 1 EisbBFG (und Art. 28 Abs. 2 Satz 2
    VO (EU) 2021/782), da der Wortlaut keine ausdrückliche Ausschlussfolge nennt. -/
inductive BeschwerdefristLesart where
  /-- Strenge Lesart: Versäumung der Dreimonatsfrist sperrt auch die Anrufung der apf. -/
  | sperrtApf
  /-- Offene Ordnungsvorschrift-Lesart: Mangels ausdrücklicher Präklusion sperrt § 20 Abs 8 Satz 1 die apf
      nicht (für die apf gilt allein die Ein-Jahres-Ablehnungsgrenze ab Befassung nach § 6 Abs 2 PFAG). -/
  | ordnungsvorschriftOhneApfSperre
  deriving DecidableEq, Repr

/-- § 78a Abs 4 EisbG iVm § 20 Abs 8 EisbBFG mit ausdrücklicher Lesart (`BeschwerdefristLesart`): Bei 0
    Monaten Wartezeit steht `.antwortfristLaeuftNoch`, ab 3 Monaten `.zulaessig` schon bei offenem
    `begruendeterFallDreiMonate` fest; nur bei 1 oder 2 Monaten entscheidet die Wertung (`.offen` →
    `.begruendeterFallOffen`). -/
def apfZulassungNach (l : BeschwerdefristLesart) (b : BeschwerdeLage) : ApfZulassung :=
  if !b.unternehmenVorbefasst then .erstUnternehmenBefassen
  else if l == .sperrtApf && !b.binnenDreiMonatenEingebracht then .beschwerdefristVersaeumt
  else if b.keineEinigung then .zulaessig
  else if b.endgueltigeAntwortVorhanden then .einigungErzielt
  else if b.wartezeitMonate = 0 then .antwortfristLaeuftNoch
  else if 3 ≤ b.wartezeitMonate then .zulaessig
  else match b.begruendeterFallDreiMonate with
    | .nein => .zulaessig
    | .ja => .antwortfristLaeuftNoch
    | .offen => .begruendeterFallOffen

/-- § 78a Abs 4 EisbG iVm § 20 Abs 8 EisbBFG in der strengen Lesart (`BeschwerdefristLesart.sperrtApf`).
    Siehe `apfZulassungNach` für die Ordnungsvorschrift-Lesart. -/
def apfZulassung (b : BeschwerdeLage) : ApfZulassung :=
  apfZulassungNach .sperrtApf b

/-- Befund (§ 78a Abs 4 EisbG, § 5 Abs 1 PFAG; Definitionssatz, ausgewiesen): Ohne Vorbefassung des
    Unternehmens ist der direkte Weg zur apf nach beiden Lesarten versperrt. -/
theorem apf_braucht_vorbefassung (b : BeschwerdeLage) (h : b.unternehmenVorbefasst = false) :
    apfZulassung b = .erstUnternehmenBefassen := by
  simp [apfZulassung, apfZulassungNach, h]

/-- Befund (§ 20 Abs 8 Satz 1 EisbBFG, Lesartenvergleich): Wurde das Unternehmen erst nach mehr als drei
    Monaten befasst und antwortet binnen eines Monats nicht (Wertung: kein begründeter Fall für 3 Monate,
    `.nein`), trennen sich die beiden Lesarten: `sperrtApf` liefert `.beschwerdefristVersaeumt`,
    `ordnungsvorschriftOhneApfSperre` liefert `.zulaessig`. -/
theorem beschwerdefrist_lesarten_divergenz :
    apfZulassungNach .sperrtApf
      { unternehmenVorbefasst := true, binnenDreiMonatenEingebracht := false,
        wartezeitMonate := 1, begruendeterFallDreiMonate := .nein }
      = .beschwerdefristVersaeumt ∧
    apfZulassungNach .ordnungsvorschriftOhneApfSperre
      { unternehmenVorbefasst := true, binnenDreiMonatenEingebracht := false,
        wartezeitMonate := 1, begruendeterFallDreiMonate := .nein }
      = .zulaessig := by
  decide

/-- § 78a Abs 4 EisbG: Beidseitige Grenzabsicherung der Wartefrist vor apf: Bei 0 Monaten läuft die Frist
    selbst bei offener Wertung (`.offen`), ab 3 Monaten ist die Beschwerde selbst bei `.offen` zulässig; bei
    1 Monat entscheidet die Wertung `begruendeterFallDreiMonate` (`.offen` → `.begruendeterFallOffen`,
    `.nein` → `.zulaessig`, `.ja` bei 2 Monaten → `.antwortfristLaeuftNoch`); keine Einigung genügt sofort. -/
theorem apf_antwortfrist_grenze :
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 0 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 1 }
      = .begruendeterFallOffen ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   begruendeterFallDreiMonate := .nein, wartezeitMonate := 1 }
      = .zulaessig ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   begruendeterFallDreiMonate := .ja, wartezeitMonate := 2 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 3 }
      = .zulaessig ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   keineEinigung := true, wartezeitMonate := 0 }
      = .zulaessig := by
  decide

/-- Rechtsfolge eines Verstoßes gegen die Hinweispflicht auf die apf (§ 5 Abs 2–3 iVm § 8a PFAG; vgl. auch
    § 19 Abs 3 Satz 3 EisbBFG und § 19 Abs 3 AStG): Das Gesetz normiert für § 5 Abs 2–3 PFAG eine
    Verwaltungsstrafe bis 7 000 Euro (700 000 Cent); eine materiell-rechtliche Folge (etwa Fristverlängerung
    oder Unwirksamkeit) regelt das Gesetz nicht (`materiellRechtlicheFolge = none`). -/
structure HinweisVerstossFolge where
  /-- Zulässige Höchstgeldstrafe nach § 8a PFAG in Cent (700 000 Cent bei Verstoß gegen § 5 Abs 2–3 PFAG). -/
  maxVerwaltungsstrafeCent : Nat
  /-- Materiell-rechtliche Rechtsfolge eines unterlassenen Hinweises (`none` = im Gesetz nicht geregelt). -/
  materiellRechtlicheFolge : Option Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 2–3 iVm § 8a PFAG: Prüfung der gesetzlichen Rechtsfolge bei unterlassenem Hinweis auf die
    Schlichtungsmöglichkeit bei der apf durch einen Unternehmer gemäß § 2 Z 2 lit. a bis e PFAG. -/
def hinweisPflichtFolgePfag (hinweisAufApfErfolgt : Bool) : HinweisVerstossFolge :=
  if hinweisAufApfErfolgt then
    { maxVerwaltungsstrafeCent := 0, materiellRechtlicheFolge := none }
  else
    { maxVerwaltungsstrafeCent := 700000, materiellRechtlicheFolge := none }

/-- § 8a PFAG: Liegt eine verhängte Geldstrafe wegen Verletzung des § 5 Abs 2–3 PFAG innerhalb des
    gesetzlichen Strafrahmens von bis zu 7 000 Euro (700 000 Cent)? -/
def verwaltungsstrafePfagZulaessig (strafeCent : Nat) : Bool :=
  decide (strafeCent ≤ 700000)

/-- § 8a PFAG (Definitionssatz, ausgewiesen): Beidseitige Grenzabsicherung des Strafrahmens
    (700 000 Cent zulässig, 700 001 Cent über dem gesetzlichen Maximum) sowie ehrliche Abbildung der
    offenen materiell-rechtlichen Folge (`none`). -/
theorem pfag_strafe_7000_grenze :
    verwaltungsstrafePfagZulaessig 700000 = true ∧
    verwaltungsstrafePfagZulaessig 700001 = false ∧
    (hinweisPflichtFolgePfag false).maxVerwaltungsstrafeCent = 700000 ∧
    (hinweisPflichtFolgePfag false).materiellRechtlicheFolge = none ∧
    (hinweisPflichtFolgePfag true).maxVerwaltungsstrafeCent = 0 := by
  decide

/-! ## §§ 1, 2, 6 PFAG und §§ 1, 4, 6, 14, 18 AStG: Zuständigkeit, Fristen und Verjährungshemmung -/

/-- Sachlicher Streitbereich zur Abgrenzung der Zuständigkeit zwischen apf (§§ 1, 2 Z 1 PFAG, § 4 Abs 1 Z 4
    AStG) und der Auffangschlichtungsstelle „Schlichtung für Verbrauchergeschäfte“ (§ 4 Abs 2 AStG). -/
inductive StreitBereich where
  /-- Eisenbahnverkehr (§ 2 Z 1 lit. a PFAG iVm § 78a EisbG). -/
  | eisenbahnFahrgast
  /-- Kraftfahrlinien (§ 2 Z 1 lit. b PFAG iVm § 32b KflG). -/
  | kraftfahrlinie
  /-- Luftfahrt (§ 2 Z 1 lit. c PFAG iVm § 139a LFG). -/
  | luftfahrt
  /-- Schifffahrt (§ 2 Z 1 lit. d PFAG iVm §§ 71a, 87a SchFG). -/
  | schifffahrt
  /-- Sonstiger entgeltlicher Verbrauchervertrag ohne branchenspezifische AS-Stelle nach § 4 Abs 1 Z 1–7 AStG. -/
  | sonstigerVerbrauchervertrag
  /-- Vom AStG ausgenommener Bereich (§ 1 Abs 2 AStG: Gesundheit, öffentliche Bildung, nichtwirtschaftliche
      Dienste, Immobilienkauf). -/
  | ausnahmeNachAstgAbs2
  deriving DecidableEq, Repr

/-- Zuständige Stelle für alternative Streitbeilegung nach §§ 1, 2 PFAG und §§ 1, 4 AStG. -/
inductive ZustaendigeStelle where
  /-- Agentur für Passagier- und Fahrgastrechte (§ 4 Abs 1 Z 4 AStG, §§ 1, 2 PFAG). -/
  | apf
  /-- Schlichtung für Verbrauchergeschäfte als Auffangschlichtungsstelle (§ 4 Abs 1 Z 8 und Abs 2 AStG). -/
  | schlichtungFuerVerbrauchergeschaefte
  /-- Bereich gemäß § 1 Abs 2 AStG vom AStG ausgenommen. -/
  | nichtZustaendigAstgAusnahme
  /-- Keine AStG-Verbrauchereigenschaft bzw. kein Unternehmer mit Niederlassung in Österreich (§ 1 Abs 1 AStG). -/
  | nichtZustaendigKeinVerbraucher
  deriving DecidableEq, Repr

/-- §§ 1, 2 Z 1 PFAG und §§ 1, 4 AStG: Bestimmung der zuständigen Schlichtungsstelle. In den vier
    Verkehrsträgern (Eisenbahn, Kraftfahrlinie, Luftfahrt, Schifffahrt) ist die apf als spezialisierte
    AS-Stelle (§ 4 Abs 1 Z 4 AStG) allein zuständig, da die Auffangschlichtungsstelle (§ 4 Abs 2 AStG) nur
    außerhalb der Zuständigkeit der Stellen nach § 4 Abs 1 Z 1 bis 7 AStG greift. Hinweis zu den Grenzen:
    Im Eisenbahnverkehr öffnet § 78a Abs 2 EisbG den Zugang auch für Interessenvertretungen und Fahrgäste
    über Verbraucher hinaus; für Kraftfahrlinien (§ 32b KflG), Luftfahrt (§ 139a LFG) und Schifffahrt
    (§§ 71a, 87a SchFG) sind die Spezialgesetze hier nicht gelesen, sodass die Zuordnung `.apf` allein der
    Aufzählung in § 2 Z 1 PFAG folgt und deren besondere Voraussetzungen sowie die Verbraucher- und
    Inlandsunternehmensgrenze des § 1 Abs 1 AStG (und § 1 PFAG) dort nicht geprüft werden (siehe „Nicht
    modelliert“). Bei sonstigen Verbraucherverträgen zwischen österreichischem Unternehmer und
    EWR-Verbraucher greift die Auffangschlichtungsstelle (§ 4 Abs 2 iVm § 1 Abs 1 AStG). -/
def zustaendigeSchlichtungsstelle (bereich : StreitBereich)
    (verbraucherInEwr unternehmerInOesterreich : Bool) : ZustaendigeStelle :=
  match bereich with
  | .eisenbahnFahrgast | .kraftfahrlinie | .luftfahrt | .schifffahrt => .apf
  | .ausnahmeNachAstgAbs2 => .nichtZustaendigAstgAusnahme
  | .sonstigerVerbrauchervertrag =>
    if verbraucherInEwr && unternehmerInOesterreich then .schlichtungFuerVerbrauchergeschaefte
    else .nichtZustaendigKeinVerbraucher

/-- Befund (§ 4 Abs 1 Z 4 und Abs 2 AStG, §§ 1, 2 PFAG; Definitionssatz, ausgewiesen): Im Eisenbahnverkehr
    ist allein die apf zuständig, nicht die Auffangschlichtungsstelle; außerhalb der spezialisierten
    AS-Stellen (§ 4 Abs 1 Z 1 bis 7 AStG) greift bei EWR-Verbraucher und österreichischem Unternehmer die
    Schlichtung für Verbrauchergeschäfte, außer in den Ausschlussbereichen des § 1 Abs 2 AStG. -/
theorem apf_vorrang_vor_auffangstelle :
    zustaendigeSchlichtungsstelle .eisenbahnFahrgast true true = .apf ∧
    zustaendigeSchlichtungsstelle .eisenbahnFahrgast false true = .apf ∧
    zustaendigeSchlichtungsstelle .sonstigerVerbrauchervertrag true true
      = .schlichtungFuerVerbrauchergeschaefte ∧
    zustaendigeSchlichtungsstelle .sonstigerVerbrauchervertrag false true
      = .nichtZustaendigKeinVerbraucher ∧
    zustaendigeSchlichtungsstelle .ausnahmeNachAstgAbs2 true true
      = .nichtZustaendigAstgAusnahme := by
  decide

/-- § 6 Abs 1 PFAG und § 14 Abs 1–2 AStG: Ist die Behandlungsdauer der apf noch innerhalb der gesetzlichen
    90-Tage-Frist (`Wertung`)? Bis 90 Tage ist die Frist stets gewahrt (`.ja`, auch bei `hochkomplex = .offen`);
    ab 91 Tagen entscheidet die Wertung `hochkomplex` (`.ja` = Verlängerung zulässig, `.nein` = überschritten,
    `.offen` = offen). -/
def apfBehandlungFristgerecht (dauerTage : Nat) (hochkomplex : Wertung) : Wertung :=
  Wertung.oder (if decide (dauerTage ≤ 90) then .ja else .nein) hochkomplex

/-- § 6 Abs 1 PFAG, § 14 AStG: Beidseitige Grenzabsicherung der 90-Tage-Behandlungsfrist: bis 90 Tage gilt
    `.ja` auch bei offener Hochkomplexitätswertung; ab 91 Tagen trennen sich `.nein`, `.ja` und `.offen`. -/
theorem pfag_90_tage_frist_grenze :
    apfBehandlungFristgerecht 90 .offen = .ja ∧
    apfBehandlungFristgerecht 91 .nein = .nein ∧
    apfBehandlungFristgerecht 91 .ja = .ja ∧
    apfBehandlungFristgerecht 91 .offen = .offen := by
  decide

/-- Ablehnungsgründe der apf nach § 6 Abs 2 PFAG (vgl. § 6 Abs 6 Z 1, 4 und 5 AStG), mit eigenem
    Offen-Ausgang für die Wertung der Mutwilligkeit bzw. ernsthaften Betriebsbeeinträchtigung. -/
inductive ApfAblehnungsgrund where
  /-- Kein Ablehnungsgrund nach § 6 Abs 2 PFAG. -/
  | keiner
  /-- Zeitpunkt der Befassung des Unternehmers liegt bei Einbringung mehr als ein Jahr zurück (§ 6 Abs 2
      PFAG; § 6 Abs 6 Z 4 AStG gestattet Verfahrensregeln mit einer Frist von zumindest einem Jahr). -/
  | befassungUeberEinJahr
  /-- Der Jahrestag fällt auf einen freien Tag und die Beschwerde ging bis zum nächsten Werktag ein: ob das Jahr dann noch läuft, ist offen. -/
  | jahresfristOffen
  /-- Mutwilliges Vorbringen oder ernsthafte Beeinträchtigung des effektiven Betriebs der apf (§ 6 Abs 2
      PFAG, § 6 Abs 6 Z 1 und 5 AStG). -/
  | mutwilligOderBetriebsbeeintraechtigend
  /-- Die Ein-Jahres-Frist ist gewahrt, aber die Wertung zur Mutwilligkeit oder ernsthaften
      Betriebsbeeinträchtigung ist noch offen (`Wertung.offen`). -/
  | mutwilligOderBeeintraechtigungOffen
  deriving DecidableEq, Repr

/-- § 6 Abs 2 PFAG (§ 6 Abs 6 Z 4 AStG erlaubt Verfahrensregeln mit zumindest einem
    Jahr): Darf die apf die Behandlung der Beschwerde ablehnen? „mehr als ein Jahr zurückliegt“ bedeutet
    nach dem Wortlaut „nach dem Jahrestag“. Fällt der Jahrestag auf einen Samstag, Sonntag oder Feiertag, ist offen, ob er nach
    Art 5 EuFrÜb auf den nächsten Werktag rückt (**Lesart**: die Frist wird wie eine Handlungsfrist des Verbrauchers gerechnet;
    Gegenlesart: ein bloßer Zeitablauf; der Karfreitag nach Issue #832 kommt dazu; ebenso, ob das Jahr als zurückberechnete Frist nach Art 1 Abs 1 EuFrÜb ausgenommen ist). Bis zum Jahrestag steht kein Ablauf, nach dem spätesten
    verschobenen Ende steht er fest, auch bei `mutwilligOderBeeintraechtigend = .offen`; dazwischen ist `.jahresfristOffen`, außer die Mutwilligkeit steht
    schon fest (`.ja`): dann darf abgelehnt werden, wie immer das Jahr ausgeht. -/
def apfAblehnungPruefen (befassungDatum : Datum) (einbringungTag : Tag)
    (mutwilligOderBeeintraechtigend : Wertung) : ApfAblehnungsgrund :=
  if (Regel.zivilrecht.ende (argKalender) (plusJahre befassungDatum 1).toTag).spaet < einbringungTag then .befassungUeberEinJahr
  else match mutwilligOderBeeintraechtigend with
    | .ja => .mutwilligOderBetriebsbeeintraechtigend
    | m => if (plusJahre befassungDatum 1).toTag < einbringungTag then .jahresfristOffen
      else match m with
        | .offen => .mutwilligOderBeeintraechtigungOffen
        | _ => .keiner

/-- § 6 Abs 2 PFAG: Bis zum Jahrestag der Befassung kommt nie der Ablehnungsgrund der Jahresfrist und nie ihr Offen-Ausgang. -/
theorem pfag_bis_jahrestag_kein_jahresgrund (d : Datum) (t : Tag) (m : Wertung) (h : t ≤ (plusJahre d 1).toTag) :
    apfAblehnungPruefen d t m ≠ .befassungUeberEinJahr ∧ apfAblehnungPruefen d t m ≠ .jahresfristOffen := by
  have h1 : ¬ (plusJahre d 1).toTag < t := Nat.not_lt.mpr h
  have h2 : ¬ (Regel.zivilrecht.ende (argKalender) (plusJahre d 1).toTag).spaet < t := by
    refine Nat.not_lt.mpr (Nat.le_trans h ?_)
    exact Nat.le_trans (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _) (Grundlagen.Fristende.ende_frueh_le_spaet _ _ _)
  cases m <;> simp [apfAblehnungPruefen, h1, h2]

example : apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 15) .nein ≠ .jahresfristOffen :=
  (pfag_bis_jahrestag_kein_jahresgrund _ _ _ (by decide)).2

/-- § 6 Abs 2 PFAG: Beidseitige Grenzabsicherung der Ein-Jahres-Ablehnungsgrenze. Befassung am Freitag, 13. März 2026: am Samstag, 13. März 2027, liegt das Jahr nicht zurück, am Montag, 15. März, ist es offen (der Jahrestag ist ein Samstag),
    am 16. März steht `.befassungUeberEinJahr` auch bei `.offen` fest. Befassung am 15. März 2025 (Jahrestag Sonntag): am 16. März 2026 ist es offen, am 17. März steht der Ablauf fest. -/
theorem pfag_ein_jahr_ablehnung_grenze :
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 13) .nein = .keiner ∧
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 13) .offen = .mutwilligOderBeeintraechtigungOffen ∧
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 15) .nein = .jahresfristOffen ∧
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 15) .offen = .jahresfristOffen ∧
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 15) .ja = .mutwilligOderBetriebsbeeintraechtigend ∧
    apfAblehnungPruefen ⟨2026, 3, 13⟩ (tagNr 2027 3 16) .offen = .befassungUeberEinJahr ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 15) .nein = .keiner ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 16) .nein = .jahresfristOffen ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 17) .nein = .befassungUeberEinJahr := by
  decide

/-- § 6 Abs 7 AStG (AStG-Höchstfrist): Verständigungsfrist von höchstens drei Wochen (21 Tagen) nach Eingang
    der vollständigen Unterlagen, wenn die AS-Stelle die Behandlung einer Beschwerde ablehnt. Das
    sektorspezifische § 6 Abs 4 Satz 1 PFAG verlangt darüber hinaus eine „umgehende“ Mitteilung (siehe
    `pfagAblehnungMitteilungFristgerecht`). -/
def ablehnungVerstaendigungFristgerecht (tageAbVollstaendigenUnterlagen : Nat) : Bool :=
  decide (tageAbVollstaendigenUnterlagen ≤ 21)

/-- § 6 Abs 4 Satz 1 PFAG iVm der AStG-Höchstfrist des § 6 Abs 7 AStG: Kombiniert die starre
    Drei-Wochen-Höchstfrist (21 Tage) per Kleene-Und (`Wertung.und`) mit der Wertung `umgehendNachPfag`
    („umgehend“, § 6 Abs 4 Satz 1 PFAG; Kollisionsverhältnis nach § 2 AStG siehe „Nicht modelliert“). Ab 22
    Tagen steht `.nein` auch bei `umgehendNachPfag = .offen` fest; bis 21 Tage bleibt `.offen` offen. -/
def pfagAblehnungMitteilungFristgerecht (tageAbVollstaendigenUnterlagen : Nat)
    (umgehendNachPfag : Wertung) : Wertung :=
  Wertung.und umgehendNachPfag
    (if ablehnungVerstaendigungFristgerecht tageAbVollstaendigenUnterlagen then .ja else .nein)

/-- § 6 Abs 7 AStG und § 6 Abs 4 Satz 1 PFAG: Beidseitige Grenzabsicherung der AStG-Höchstfrist von drei
    Wochen (21 vs. 22 Tage) sowie Kleene-Wirkung der Wertung für „umgehend“ nach § 6 Abs 4 PFAG (22 Tage sind
    auch bei `.offen` verfristet; 21 Tage bleiben bei `.offen` offen). -/
theorem astg_ablehnung_drei_wochen_grenze :
    ablehnungVerstaendigungFristgerecht 21 = true ∧
    ablehnungVerstaendigungFristgerecht 22 = false ∧
    pfagAblehnungMitteilungFristgerecht 21 .ja = .ja ∧
    pfagAblehnungMitteilungFristgerecht 21 .nein = .nein ∧
    pfagAblehnungMitteilungFristgerecht 21 .offen = .offen ∧
    pfagAblehnungMitteilungFristgerecht 22 .offen = .nein := by
  decide

/-- Ergebnis der Verjährungshemmungs-Prüfung nach § 6 Abs 3 PFAG und § 18 AStG (ehrlicher Ergebnistyp mit
    Offen-Ausgang für die Wertung der gehörigen Fortsetzung). -/
inductive HemmungsErgebnis where
  /-- Feststehendes (ggf. um die Hemmungsdauer verlängertes) Fristende. -/
  | fristEnde (tag : Tag)
  /-- Die gehörige Fortsetzung ist verneint: Die Lesart des § 18 AStG entscheidet (Issue #993). Das Ende liegt zwischen `streng` (die Beschwerde hat nie
      gehemmt: ursprüngliches Ende) und höchstens `weit` (die Beschwerde hat bis zum Ende der gehörigen Fortsetzung gehemmt, längstens um die ganze
      Hemmungsdauer). -/
  | fristEndeZwischen (streng weit : Tag)
  /-- Beschwerde eingebracht und Hemmungsdauer positiv, aber ob das Verfahren gehörig fortgesetzt wurde, ist
      offen (`Wertung.offen`). -/
  | fortsetzungOffen
  deriving DecidableEq, Repr

/-- § 6 Abs 3 PFAG und § 18 AStG: Hemmung des Fortlaufs der Verjährung und sonstiger Fristen durch
    Einbringen der Beschwerde und gehörige Fortsetzung (`gehoerigFortgesetzt : Wertung`; Annahme 5:
    Verlängerung des Fristendes um die Hemmungsdauer in Tagen). Ohne Einbringung oder bei 0 Tagen Hemmung
    bleibt das ursprüngliche Ende auch bei `.offen` bestimmt. Bei `.nein` steht das Ende nicht fest: Nach der strengen Lesart des § 18 AStG
    (gehörige Fortsetzung und Einbringen zusammen) hat es nie eine Hemmung gegeben, nach der anderen hemmt die Beschwerde bis zum Ende der gehörigen
    Fortsetzung (`AStG.Verjaehrungshemmung.Lesart`); `fristEndeZwischen` nennt beide Grenzen. -/
def fristEndeMitHemmung (urspruenglichesEnde : Tag)
    (beschwerdeEingebracht : Bool) (gehoerigFortgesetzt : Wertung)
    (hemmungsDauerTage : Nat) : HemmungsErgebnis :=
  if !beschwerdeEingebracht || hemmungsDauerTage = 0 then .fristEnde urspruenglichesEnde
  else match gehoerigFortgesetzt with
    | .ja => .fristEnde (urspruenglichesEnde + hemmungsDauerTage)
    | .nein => .fristEndeZwischen urspruenglichesEnde (urspruenglichesEnde + hemmungsDauerTage)
    | .offen => .fortsetzungOffen

/-- Befund (§ 6 Abs 3 PFAG, § 18 AStG): Die Verjährungshemmung verkürzt das ursprüngliche Fristende für
    keinen feststehenden Ausgang und für keine der beiden Lesarten (`fristEndeZwischen`). -/
theorem hemmung_verlaengert_frist (ende dauer : Tag) (eingebracht : Bool) (fortgesetzt : Wertung) :
    (∀ e, fristEndeMitHemmung ende eingebracht fortgesetzt dauer = .fristEnde e → ende ≤ e) ∧
    (∀ f s, fristEndeMitHemmung ende eingebracht fortgesetzt dauer = .fristEndeZwischen f s → ende = f ∧ f ≤ s) := by
  unfold fristEndeMitHemmung
  by_cases h0 : (!eingebracht || decide (dauer = 0)) = true
  · simp [h0]
  · simp only [h0]
    cases fortgesetzt <;> simp <;> omega

/-- Befund (§ 6 Abs 3 PFAG, § 18 AStG, Issue #993): Bei verneinter gehöriger Fortsetzung steht das Fristende nie fest, wenn die Beschwerde gehemmt haben
    könnte (eingebracht, Hemmungsdauer größer als null): Es liegt zwischen den beiden Lesarten. -/
theorem hemmung_nein_nie_feststehend (ende dauer : Tag) (h : 0 < dauer) :
    fristEndeMitHemmung ende true .nein dauer = .fristEndeZwischen ende (ende + dauer) := by
  simp [fristEndeMitHemmung, Nat.pos_iff_ne_zero.mp h]

/-- § 6 Abs 3 PFAG, § 18 AStG: Beidseitige Grenzabsicherung der Verjährungshemmung (ursprüngliches Fristende
    Tag 100, 30 Tage Schlichtungsverfahren: mit angenommener gehöriger Fortsetzung `.ja` ergibt sich Fristende
    Tag 130, ohne gehörige Fortsetzung `.nein` zwischen Tag 100 (strenge Lesart) und höchstens Tag 130 (andere Lesart),
    bei offener Wertung `.offen` `.fortsetzungOffen`). -/
theorem hemmung_rettet_anspruch_grenze :
    fristEndeMitHemmung 100 true .ja 30 = .fristEnde 130 ∧
    fristEndeMitHemmung 100 true .nein 30 = .fristEndeZwischen 100 130 ∧
    fristEndeMitHemmung 100 true .offen 30 = .fortsetzungOffen ∧
    fristEndeMitHemmung 100 false .offen 30 = .fristEnde 100 := by
  decide

/-! ## § 78a Abs 6 EisbG: Verbindlicherklärung durch die Schienen-Control Kommission -/

/-- Beschwerdegegenstände mit ausdrücklicher Verbindlichkeitserklärungsbefugnis der Schienen-Control
    Kommission nach § 78a Abs 6 Satz 2 EisbG. -/
inductive Beschwerdegegenstand where
  | fahrpreisEntschaedigung
  | erstattung
  | hilfeleistungVerspaetungAusfall
  | erhoehterFahrpreisNebengebuehren
  | befoerderungsausschluss
  | sonstigerTarifverstoss
  deriving DecidableEq, Repr

/-- § 78a Abs 6 EisbG iVm § 6 Abs 4 PFAG (Analogie zu BVwG W187 2285881-1, Pkt. 3.2.3–3.2.4, ergangen zu
    § 78a Abs 5 EisbG aF): Darf die Schienen-Control Kommission eine Empfehlung der apf nach erfolglosem
    Schlichtungsversuch für verbindlich erklären? Voraussetzung ist neben dem einschlägigen Gegenstand
    (Satz 2) und dem Ausbleiben einer einvernehmlichen Lösung (Satz 1, als Lesart mitgeprüft) zwingend,
    dass die apf eine unverbindliche Empfehlung gemäß § 6 Abs 4 PFAG abgegeben hat (`empfehlungNach6Abs4 =
    true`); die Kommission ist auch vom Umfang her an diese Empfehlung gebunden und kann keine autonomen
    Verbindlichkeiten auferlegen. `false` bei `sonstigerTarifverstoss` heißt nur, dass Satz 2 der Kommission
    dort keine Befugnis gibt, nicht, dass die Beschwerde unzulässig wäre. Satz 2 spricht von einer Beschwerde
    „eines Fahrgasts“; Beschwerden von Interessenvertretungen sind nicht modelliert. -/
def sckVerbindlichMoeglich (keineEinvernehmlicheLoesung empfehlungNach6Abs4 : Bool) :
    Beschwerdegegenstand → Bool
  | .sonstigerTarifverstoss => false
  | _ => keineEinvernehmlicheLoesung && empfehlungNach6Abs4

/-- Befund (§ 78a Abs 6 Satz 2 EisbG iVm § 6 Abs 4 PFAG; Analogie zu BVwG W187 2285881-1, Pkt. 3.2.3–3.2.4;
    Definitionssatz, ausgewiesen): Ohne eine nach § 6 Abs 4 PFAG abgegebene Empfehlung der apf kann die
    Schienen-Control Kommission für keinen Beschwerdegegenstand eine Verbindlicherklärung aussprechen (keine
    autonome Auferlegung von Verbindlichkeiten). -/
theorem keine_verbindlicherklaerung_ohne_empfehlung (keineEinigung : Bool)
    (g : Beschwerdegegenstand) :
    sckVerbindlichMoeglich keineEinigung false g = false := by
  cases g <;> simp [sckVerbindlichMoeglich]

/-- Befund (§ 78a Abs 6; Definitionssatz, ausgewiesen): Nicht einvernehmliche apf-Fälle mit abgegebener
    Empfehlung nach § 6 Abs 4 PFAG über Entschädigung, Erstattung oder Ausschluss erlauben
    Verbindlichkeitserklärung durch die Schienen-Control Kommission (nur in deren Umfang); bei einvernehmlicher
    Lösung, ohne Empfehlung oder bei sonstigem Verstoß außerhalb der Aufzählung greift Abs 6 Satz 2 nicht. -/
theorem sck_verbindlichkeit_nach_bereich :
    sckVerbindlichMoeglich true true .fahrpreisEntschaedigung = true ∧
    sckVerbindlichMoeglich true true .erstattung = true ∧
    sckVerbindlichMoeglich true true .befoerderungsausschluss = true ∧
    sckVerbindlichMoeglich false true .fahrpreisEntschaedigung = false ∧
    sckVerbindlichMoeglich true false .fahrpreisEntschaedigung = false ∧
    sckVerbindlichMoeglich true true .sonstigerTarifverstoss = false := by
  decide

/-- Nicht-Leerheit: Alle sechs Zweige von `apfZulassung` (einschließlich `.begruendeterFallOffen`) sowie
    alle Verkehrsträger von `zustaendigeSchlichtungsstelle` werden erreicht. -/
example :
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := false }
      = .erstUnternehmenBefassen ∧
    apfZulassung { binnenDreiMonatenEingebracht := false, unternehmenVorbefasst := true }
      = .beschwerdefristVersaeumt ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 0 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 1 }
      = .begruendeterFallOffen ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   endgueltigeAntwortVorhanden := true, keineEinigung := false }
      = .einigungErzielt ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   endgueltigeAntwortVorhanden := true, keineEinigung := true }
      = .zulaessig ∧
    zustaendigeSchlichtungsstelle .kraftfahrlinie true true = .apf ∧
    zustaendigeSchlichtungsstelle .luftfahrt true true = .apf ∧
    zustaendigeSchlichtungsstelle .schifffahrt true true = .apf := by
  decide

end AustrianLawLean.EisbBFG.Schlichtung
