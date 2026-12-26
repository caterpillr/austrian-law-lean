import AustrianLawLean.Grundlagen.Wertung

/-!
# Halten und Parken: Aufstellen, Halte- und Parkverbote (§§ 23, 24 StVO)

Fassung: RIS, geltende Fassung vom 10. Dezember 2026, CC BY 4.0. Die Abfrage zum 1. Juli 2027 liefert für beide Paragraphen denselben Text; eine künftige
Fassung ist nicht bekannt. StVO 1960 (Gesetzesnummer 10011336): § 23 `NOR40245674`, § 24 `NOR40261448`; als Verweise § 2 Abs 1 Z 26 bis 28 (Begriffe, `NOR40276985`)
und § 8 Abs 4 (`NOR40245667`). Die Kurzparkzonen (§ 25) stehen in `StVO.Kurzparkzone`, die Strafen (§ 99) in `StVO.Strafen`.

**Begriffe (§ 2 Abs 1 StVO).** „26. Anhalten: das durch die Verkehrslage oder durch sonstige wichtige Umstände erzwungene Zum-Stillstand-Bringen eines Fahrzeuges; 27. Halten: eine
nicht durch die Verkehrslage oder durch sonstige wichtige Umstände erzwungene Fahrtunterbrechung bis zu zehn Minuten oder für die Dauer der Durchführung einer Ladetätigkeit
(§ 62); 28. Parken: das Stehenlassen eines Fahrzeuges für eine längere als die in Z 27 angeführte Zeitdauer;“ Erzwungenes Anhalten ist daher weder Halten noch Parken.

**§ 23 StVO (Aufstellen zum Halten oder Parken).**
* **Abs 1 Satz 1:** „Der Lenker hat das Fahrzeug zum Halten oder Parken unter Bedachtnahme auf die beste Ausnützung des vorhandenen Platzes so aufzustellen, daß kein
  Straßenbenützer gefährdet und kein Lenker eines anderen Fahrzeuges am Vorbeifahren oder am Wegfahren gehindert wird.“
* **Abs 1 Satz 2 bis 4:** „Das Hineinragen von Teilen des aufgestellten Fahrzeuges auf Verkehrsflächen, die dem Fußgängerverkehr oder dem Fahrradverkehr vorbehalten sind, ist verboten.
  Ausgenommen davon ist im Falle von Verkehrsflächen des Fußgängerverkehrs ein Hineinragen in geringfügigem Ausmaß (z. B. Seitenspiegel, Stoßstange) sowie für Ladetätigkeiten
  bis zu 10 Minuten. In jedem Fall hat dabei der freibleibende Querschnitt mindestens 1, 5 m zu betragen.“ (Die Schreibweise „1, 5 m“ steht so im RIS.)
* **Abs 2 Satz 1 und 4:** „Außerhalb von Parkplätzen ist ein Fahrzeug, sofern sich aus Bodenmarkierungen oder Straßenverkehrszeichen nichts anderes ergibt, zum Halten oder Parken
  am Rand der Fahrbahn und parallel zum Fahrbahnrand aufzustellen.“ „Ist auf Grund von Bodenmarkierungen das Aufstellen von Fahrzeugen auf Gehsteigen vorgesehen, so dürfen auf
  diesen Flächen nur Fahrzeuge mit einem Gesamtgewicht von nicht mehr als 3 500 kg aufgestellt werden.“
* **Abs 3:** „Hält der Lenker eines Fahrzeuges vor einer Haus- oder Grundstückseinfahrt, so hat er im Fahrzeug zu verbleiben und hat beim Herannahen eines Fahrzeuges, dessen Lenker
  die Haus- oder Grundstückseinfahrt benützen will, die Aus- oder Einfahrt unverzüglich freizumachen.“
* **Abs 3a:** „Wenn die Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs nicht beeinträchtigt wird und innerhalb von 50 m ein Halten nach Abs. 2 nicht möglich ist, darf mit Personen- und Kombinationskraftwagen
  des Taxi-, Mietwagen- und Gästewagen-Gewerbes sowie mit Krankentransportfahrzeugen neben den nach Abs. 2 aufgestellten Fahrzeugen sowie im Bereich von weniger als 5 m vom nächsten Schnittpunkt einander kreuzender
  Fahrbahnränder außer auf Schutzwegen und Radfahrerüberfahrten und, wenn deren Benützung nicht durch Lichtzeichen geregelt ist, 5 m vor dem Schutzweg oder der Radfahrerüberfahrt aus der Sicht des ankommenden
  Verkehrs, zum Aus- oder Einsteigenlassen kurz angehalten werden.“ (Modelliert ist nur der zweite Fall, der Kreuzungsbereich.)

**§ 24 StVO (Halte- und Parkverbote).**
* **Abs 1 (Halten und Parken verboten),** Auszug: „c) auf Schutzwegen und Radfahrerüberfahrten und, wenn deren Benützung nicht durch Lichtzeichen geregelt ist, 5 m vor dem Schutzweg
  oder der Radfahrerüberfahrt aus der Sicht des ankommenden Verkehrs, d) unbeschadet der Regelung des § 23 Abs. 3a im Bereich von weniger als 5 m vom nächsten Schnittpunkt
  einander kreuzender Fahrbahnränder, e) im Haltestellenbereich eines Massenbeförderungsmittels, das ist - sofern sich aus Bodenmarkierungen nichts anderes ergibt - der Bereich
  innerhalb von 15 m vor und nach den Haltestellentafeln, während der Betriebszeiten des Massenbeförderungsmittels“; „o) wenn Fußgänger, insbesondere auch Personen mit Kinderwagen oder
  Behinderte mit Rollstuhl, an der Benützung eines Gehsteiges, eines Gehweges oder eines Geh- und Radweges erheblich behindert sind“. Die übrigen Buchstaben (a, b, f bis n, p)
  sind Verbote im Bereich bestimmter Zeichen, Stellen und Lagen (Vorschriftszeichen, enge Stellen, Brücken, Hauptfahrbahnen, Nebel, Fußgängerzonen, Radwege, Sperrflächen, gelbe Linien); das Modul
  führt jedes als `Verbot` und lässt den Aufrufer entscheiden, ob es zutrifft.
* **Abs 2:** „Die in Abs. 1 lit. b bis n und Abs. 3 lit. d angeführten Verbote gelten nicht, wenn sich aus Straßenverkehrszeichen oder Bodenmarkierungen etwas anderes ergibt.“
* **Abs 2a:** „Im Bereich des im Abs. 1 lit. e genannten Halteverbotes sowie im Bereich einer Ladezone (§ 43 Abs. 1 lit. c) oder eines Taxistandplatzes (§ 96 Abs. 4) darf zum
  Aus- oder Einsteigen kurz gehalten werden.“
* **Abs 3 (zusätzlich Parken verboten),** Auszug: „b) vor Haus- und Grundstückseinfahrten, […] d) auf Fahrbahnen mit Gegenverkehr, wenn nicht mindestens zwei Fahrstreifen für den fließenden
  Verkehr freibleiben, e) auf der linken Seite von Einbahnstraßen, wenn nicht mindestens ein Fahrstreifen für den fließenden Verkehr freibleibt“. Eingeleitet wird Abs 3 mit
  „Das Parken ist außer in den im Abs. 1 angeführten Fällen noch verboten“; die Buchstaben a, c, f bis i betreffen Zeichen, Gleise und Busstreifen, Lkw und Omnibusse in Wohngebieten nachts,
  Vorrangstraßen im Dunkeln und Tankstellen.
* **Abs 4:** „Die Bestimmungen der vorstehenden Absätze gelten nicht für das Halten und Parken auf Autobahnen und Autostraßen; hiefür sind die Bestimmungen der §§ 46 und 47 maßgebend.“
* **Abs 5 Satz 1:** „Ärzte, die zur selbständigen Berufsausübung berechtigt sind, dürfen bei einer Fahrt zur Leistung ärztlicher Hilfe das von ihnen selbst gelenkte Fahrzeug für die Dauer
  der Hilfeleistung auch auf einer Straßenstelle, auf der das Halten oder Parken verboten ist, abstellen, wenn in der unmittelbaren Nähe des Aufenthaltes des Kranken oder Verletzten kein
  Platz frei ist, auf dem gehalten oder geparkt werden darf, und durch das Aufstellen des Fahrzeuges die Sicherheit des Verkehrs nicht beeinträchtigt wird.“ Satz 2 verlangt die Tafel „Arzt im Dienst“.

**§ 8 Abs 4 Satz 1 StVO (Gehsteige), Verweis:** „Die Benützung von Gehsteigen, Gehwegen und Schutzinseln mit Fahrzeugen aller Art und die Benützung von Radfahranlagen mit Fahrzeugen, die keine
Fahrräder sind, insbesondere mit Motorfahrrädern, ist verboten.“ Der Satz steht hier nur, soweit er das Parken auf dem Gehsteig trifft; § 8 ist im Übrigen nicht modelliert.

## Rechtsprechung

Abgefragt mit `ris.py judikatur` am 16. Dezember 2026: VwGH „StVO 1960 §24 Abs3 lite“ (4 Treffer), „§24 Abs3 litd“ (15), „§24 Abs2a“ (5), „§23 Abs3a“ (6), alle gelesen; 93/02/0042, 2003/02/0240, 97/02/0489 und Ra 2017/02/0272 auch im Volltext. Am 10. Dezember 2026: VwGH „StVO 1960 §24“ mit den Suchworten ‚Grundstückseinfahrt‘ (37 Treffer, 20 gelesen), ‚Gehsteig‘ (29 Treffer, 20 gelesen), ‚Schutzweg‘ (6, alle gelesen), „abgestellt Lenker“
(6, alle gelesen), „StVO 1960 §24 Abs5“ (5, alle gelesen); VwGH „StVO 1960 §25“ (109 Treffer, 100 gelesen; für `StVO.Kurzparkzone`); OGH „StVO 1960 §24“ (1 Treffer), „§ 23“ (1 Treffer), VwGH „StVO 1960 §23“ (237 Treffer, nicht gelesen). Wörtlich gelesen:

* **Haus- und Grundstückseinfahrt: äußere Merkmale, Benützbarkeit (VwGH 2009/02/0305, 11. 9. 2013, `ECLI:AT:VWGH:2013:2009020305.X01`, Dokumentnummer `JWR_2009020305_20130911X01`):** »Für die Beurteilung der
  Frage, ob eine Haus- oder Grundstückseinfahrt iSd § 24 Abs. 3 lit. b StVO 1960 vorliegt, kommt es ausschließlich auf die äußeren Merkmale, nicht aber darauf an, ob für diese Einfahrt die nach anderen
  gesetzlichen Bestimmungen (etwa nach der Bauordnung) gegebenenfalls erforderlichen Bewilligungen erteilt wurden und ob die Einfahrt "auch tatsächlich" als solche benützt wird. Vielmehr kommt es nur darauf an, ob
  die Einfahrt überhaupt "benützbar" ist« (Parameter `Einfahrt.aeussereMerkmale`; die Bewilligung und die tatsächliche Benützung spielen im Modell keine Rolle, `bewilligung_und_benuetzung_egal`).
* **Abschrägung ist nicht unerlässlich (VwGH 2009/02/0305, `ECLI:AT:VWGH:2013:2009020305.X02`, Dokumentnummer `JWR_2009020305_20130911X02`):** »Der VwGH hat zum Begriff der Haus- und Grundstückseinfahrt festgestellt, dass die
  Abschrägung des Gehsteiges kein unerlässliches Erfordernis ist, wenn der Niveauunterschied zwischen Gehsteig und Fahrbahn gering ist (vgl. E 27. Mai 1983, 81/02/0195).« Und VwGH 88/02/0012 (`ECLI:AT:VWGH:1988:1988020012.X02`, Dokumentnummer
  `JWR_1988020012_19880928X02`): »Bei der Beurteilung der Frage, ob es sich um eine Hauseinfahrt handelt, kommt es nur auf äußere Merkmale (Haustor, kein Randstein, abgeschrägter Gehsteig) an und nicht darauf, ob die Einfahrt auch
  tatsächlich als solche benütz wird.« (Die Schreibweise „benütz“ steht so im RIS. Das sind die Merkmale, die der Aufrufer in der Wertung `aeussereMerkmale` entscheidet.)
* **Benützbarkeit nicht an ein Ausmaß gebunden (VwGH 2002/02/0308, 7. 8. 2003, `ECLI:AT:VWGH:2003:2002020308.X04`, Dokumentnummer `JWR_2002020308_20030807X04`):** »Die "Benützbarkeit" iSd § 24 Abs 3 lit b StVO 1960 muss nicht für
  Fahrzeuge bestimmten Ausmaßes, insbesondere bestimmter Breite, gegeben sein; vielmehr kann diese Benützbarkeit etwa auch nur für schmale Fahrzeuge gegeben sein, sodass auch dann vom Vorliegen einer "Haus- und
  Grundstückseinfahrt" iSd § 24 Abs. 3 lit. b StVO 1960 auszugehen ist.«
* **Der allein Berechtigte (VwGH 90/02/0038, 29. 8. 1990, `ECLI:AT:VWGH:1990:1990020038.X01`, Dokumentnummer `JWR_1990020038_19900829X01`):** »§ 24 Abs 3 lit b StVO hat nur für den zur Benützung einer Hauseinfahrt oder
  Grundstückseinfahrt allein Berechtigten keine Geltung (Hinweis E 12.5.1964, 2261/63).« **Die Erlaubnis Dritter (`ECLI:AT:VWGH:1990:1990020038.X02`, Dokumentnummer `JWR_1990020038_19900829X02`):** »Durch die einem Dritten gewährte
  Erlaubnis des Einfahrtsberechtigten, vor dessen Hauseinfahrt bzw Grundstückseinfahrt parken zu dürfen, kann die Strafbarkeit der Übertretung dieses Verbotes nicht aufgehoben werden (Hinweis E 25.3.1969, 119/65).«
  (`erlaubnis_aendert_nichts`; ebenso VwGH 91/03/0233, `ECLI:AT:VWGH:1992:1991030233.X02`.)
* **„Vor“ der Einfahrt, nicht gegenüber (VwGH 86/18/0251, 13. 2. 1987, `ECLI:AT:VWGH:1987:1986180251.X01`, Dokumentnummer `JWR_1986180251_19870213X01`):** »Ein Parken auf dem gegenüberliegenden Fahrbahnrand lässt sich nach dem Wortsinne des
  § 24 Abs 3 lit b StVO 1960 nicht mit dem Parken VOR einer Haus- und Grundstückseinfahrt gleichstellen.« **Dann aber § 23 Abs 1 (`ECLI:AT:VWGH:1987:1986180251.X03`, Dokumentnummer `JWR_1986180251_19870213X03`):** »Bei der Beurteilung
  der Frage, ob durch das Abstellen eines Fahrzeuges an dem einer Haus- oder Grundstückseinfahrt gegenüberliegenden Fahrbahnrand der Tatbestand des § 23 Abs 1 StVO erfüllt ist, wird darauf abzustellen sein, ob ein
  durchschnittlich ausgebildeter und geschickter Fahrzeuglenker ohne komplizierte Lenkmanöver unter größerem Zeitaufwand - worunter freilich ein kurzes zwei bis dreimaliges Reversieren nicht zu verstehen sein wird -
  seine Fahrt fortsetzen kann.« (`behindertDurchGegenueber`.)
* **Begriff auch bei Abs 3 (VwGH 97/02/0488, 25. 11. 1997, `ECLI:AT:VWGH:1997:1997020488.X01`, Dokumentnummer `JWR_1997020488_19971125X01`):** »Für die Auslegung des Begriffes der Hauseinfahrt oder (und) Grundstückseinfahrt iSd § 23
  Abs 3 StVO ist die Judikatur zu § 24 Abs 3 lit b StVO (wonach das Parken vor Hauseinfahrten und Grundstückseinfahrten verboten ist) heranziehbar.«
* **Schutzweg: ragt das Fahrzeug hinein (VwGH 86/02/0056, 3. 7. 1986, `ECLI:AT:VWGH:1986:1986020056.X01`, Dokumentnummer `JWR_1986020056_19860703X01`):** »Eine Übertretung des § 24 Abs 1 lit c StVO liegt nicht nur dann vor, wenn die Räder des Fahrzeuges auf dem
  Schutzweg stehen, sondern auch dann, wenn das Fahrzeug auf den Schutzweg ragt, sodass den Fußgängern nicht mehr die volle Breite des Schutzweges zur Verfügung steht.« **Fünf Meter ohne Toleranz (VwGH 87/02/0056, 9. 7. 1987,
  `ECLI:AT:VWGH:1987:1987020056.X03`, Dokumentnummer `JWR_1987020056_19870709X03`):** »Es ist nicht entscheidend, wie weit das Fzg vom Schutzweg entfernt gestanden ist, sofern ein Teil desselben in den 5-Meter-Bereich hineinragte (keine Toleranz).« (`schutzwegBereich`.)
* **Zwei Tatbestände in lit c (VwGH 83/02/0474, 15. 6. 1984, `ECLI:AT:VWGH:1984:1983020474.X01`, Dokumentnummer `JWR_1983020474_19840615X01`):** »§ 24 Abs 1 lit c StVO enthält zwei verschiedene Tatbestände; daher ist der alternative Vorwurf im
  Beschulidgten-Ladungsbescheid (Verfolgungshandlung), das Fahrzeug "auf, bzw unmittelbar vor einem Schutzweg abgestellt zu haben", nicht unzulässig.« (Die Schreibweise „Beschulidgten“ steht so im RIS.)
* **Gehsteig, zwei Räder (VwGH 87/18/0029, 2. 4. 1987, `ECLI:AT:VWGH:1987:1987180029.X02`, Dokumentnummer `JWR_1987180029_19870402X02`):** »Das Abstellen eines Fahrzeuges in einem beschilderten Halteverbot mit zwei Rädern auf dem Gehsteig verstößt gegen
  § 24 Abs 1 lit a StVO 1960 und § 8 Abs 4 leg cit, weshalb der Beschuldigte zu Recht in Anwendung des § 22 VStG 1950 zweier Verwaltungsübertretungen schuldig erkannt und über ihn zwei Strafen verhängt wurden.« Ebenso VwGH 95/03/0149
  (`ECLI:AT:VWGH:1995:1995030149.X02`, Dokumentnummer `JWR_1995030149_19951108X02`): »Das Abstellen eines Fahrzeuges in einem beschilderten Halteverbot mit zwei Rädern auf dem Gehsteig verstößt zwar gegen § 8 Abs 4 StVO, doch steht in einem
  solchen Fall der Annahme weiterer, durch die teilweise Abstellung des Fahrzeuges auch auf der Fahrbahn begangener Verstöße gegen straßenpolizeiliche Vorschriften nichts entgegen« (`gehsteigAufstellen`).
* **Mindestbreite eines Fahrstreifens und Subsidiarität des Parkens links (VwGH 93/02/0042, 30. 6. 1993, `ECLI:AT:VWGH:1993:1993020042.X04`, Dokumentnummer `JWR_1993020042_19930630X04`):** »Nach der stRsp des VwGH ist die
  Mindestbreite eines Fahrstreifens bei geradem Straßenverlauf mit 2,50 m anzunehmen. § 24 Abs 3 lit e StVO ordnet somit das Parken in Einbahnstraßen derart, daß jedenfalls ein Fahrstreifen für den fließenden Verkehr frei bleiben muß, daß ferner
  primär auf der rechten Straßenseite geparkt werden muß und das Parken am linken Fahrbahnrand nur dann zulässig ist, wenn ungeachtet des von der betreffenden Person am linken Fahrbahnrand geparkten Fahrzeuges und ungeachtet eines allenfalls am
  rechten Fahrbahnrand zulässigerweise abgestellten Fahrzeuges noch 2,50 m frei bleiben (Hinweis E 13.6.1985, 85/02/0049). Wenn auch zum Zeitpunkt, zu dem der Pkw am linken Fahrbahnrand abgestellt wurde, tatsächlich trotz beiderseitiger Verparkung
  ein Fahrstreifen von 2,5 m freigeblieben sein sollte, so hätte der Lenker angesichts der Subsidiarität des Parkens am linken Fahrbahnrand davon ausgehen müssen, daß am rechten Fahrbahnrand in der Folge ein breiteres Fahrzeug abgestellt werden und
  dadurch - wie die Verhältnisse am nächsten Vormittag zeigten - nicht mindestens ein Fahrstreifen für den fließenden Verkehr frei bleiben könnte« (`EinbahnLinks.rechtsZulaessigCm`, `rechts_frei_genuegt_nicht`).
* **Kurze Lücken rechts, gerader Fahrstreifen (VwGH 85/02/0049, 13. 6. 1985, `ECLI:AT:VWGH:1985:1985020049.X01`, Dokumentnummer `JWR_1985020049_19850613X01`):** »Dabei kommt es nicht darauf an, ob am rechten Fahrbahnrand auf kurzen Strecken
  (hier eine Hauseinfahrt) nicht geparkt wird oder nicht geparkt werden darf. Der freizuhaltende Fahrstreifen muss insofern gerade sein, als ein sich darauf bewegendes Fahrzeug nicht zu einem "Zick-Zack-Kurs" gezwungen werden darf.«
* **2,50 m korrigiert auf 2,60 m samt Sicherheitsabstand (VwGH 2003/02/0240, 21. 11. 2003, `ECLI:AT:VWGH:2003:2003020240.X02`, Dokumentnummer `JWR_2003020240_20031121X02`):** Der Rechtssatz übernimmt die ersten zwei Sätze von 93/02/0042, sagt aber, dass die
  Aussage wegen der größeren zulässigen Breiten nach dem KFG »insofern zu korrigieren ist, dass nunmehr 2,60 m samt zusätzlichem Sicherheitsabstand frei zu bleiben haben«. »Bleiben nur 2,40 m frei, so besteht die begründete Besorgnis einer Hinderung des Verkehrs zurecht.«
  Wie breit der Sicherheitsabstand sein muss, sagt der Rechtssatz nicht (`zuWenigRestbreite`: bis 2,60 m sicher zu wenig, darüber Wertung `restbreiteReicht`). Er bleibt eine Wertung: Anhaltspunkte gibt nur die Rechtsprechung zum Abschleppen (§ 89a Abs 2), nicht zu § 24,
  und sie nennt keine feste Grenze. VwGH 2006/02/0165, 22. 12. 2006 (`ECLI:AT:VWGH:2006:2006020165.X01`, Dokumentnummer `JWR_2006020165_20061222X01`), bestätigt die 2,60 m: »Mit der Benützung von Fahrbahnen/Fahrstreifen durch Fahrzeuge, die eine dem § 4 Abs. 6 Z. 2 lit. a KFG 1967 entsprechende
  größte zulässige Breite aufweisen, ist grundsätzlich jederzeit zu rechnen, sodass insoweit 2,60 m samt "zusätzlichem" Sicherheitsabstand frei zu bleiben haben (Hinweis E 21.11.2003, 2003/02/0240).« Ebenso VwGH 2007/02/0296, 14. 12. 2007 (`ECLI:AT:VWGH:2007:2007020296.X01`,
  Dokumentnummer `JWR_2007020296_20071214X01`, im RIS als gleichlautender Rechtssatz mit 2006/02/0165 RS 1 gekennzeichnet). Zum Sicherheitsabstand: `ECLI:AT:VWGH:2006:2006020165.X02` (Dokumentnummer `JWR_2006020165_20061222X02`; ebenso 2007/02/0296 `.X02`, `JWR_2007020296_20071214X02`):
  »Beträgt der erforderliche Sicherheitsabstand für ein durchfahrendes Fahrzeug insgesamt - also links und rechts in Summe - höchstens 10 cm, so liegt es auf der Hand, dass damit ein "risikoloses" Vorbeifahren (Hinweis E 18.10.1989, 89/02/0026) nicht möglich ist.« Im entschiedenen Fall verblieb
  nach dem Rechtssatz eine Restbreite von höchstens 2,70 m, also 10 cm in Summe. Das ist ein starker Anhaltspunkt, dass 10 cm zu wenig sind, aber kein Rechtssatz zu § 24 und keine Grenze für das Modell.
* **Gegenverkehr: mindestens 5 m (VwGH 1352/67, 20. 5. 1968, VwSlg 7356 A/1968, `ECLI:AT:VWGH:1968:1967001352.X01`, Dokumentnummer `JWR_1967001352_19680520X01`; übernommen in VwGH 88/03/0138, 15. 3. 1989, `ECLI:AT:VWGH:1989:1988030138.X05`):** »Vom Freibleiben zweier Fahrstreifen kann nur dann
  gesprochen werden, wenn die restliche Fahrbahnbreite mindestens 5 m beträgt«. Das ist eine notwendige Bedingung (»nur dann«); ob 5 m seit der Korrektur in 2003/02/0240 noch genügen, wurde in keinem gelesenen Rechtssatz zu lit d gefunden (Lesart 2).
* **Kurzes Halten zum Aus- oder Einsteigen, nur in den genannten Bereichen (VwGH 93/02/0071, 24. 11. 1993, `ECLI:AT:VWGH:1993:1993020071.X03`, Dokumentnummer `JWR_1993020071_19931124X03`):** Das Aussteigenlassen hebt die Rechtswidrigkeit des Abstellens im verordneten Halteverbot (Abs 1 lit a) nicht auf; »solches wäre
  gemäß § 24 Abs 2a StVO nur in Ansehung von Haltestellen und Massenbeförderungsmitteln (§ 24 Abs 1 lit e StVO), in Ladezonen und auf Taxistandplätzen der Fall« (`ausnahmeKurz`, `abs2a_nur_lit_e`). **Warten zählt nicht (VwGH 2009/02/0307, 18. 12. 2009, `ECLI:AT:VWGH:2009:2009020307.X03`):**
  »Das Warten auf einen Fahrgast ist nicht von der Ausnahme vom Halteverbot zum Zweck des raschen Ein- oder raschen Aussteigens erfasst.« (Dann ist `kurzAusEinsteigen` mit `nein` anzugeben.)
* **»Angehalten« in § 23 Abs 3a meint Halten (VwGH 2001/02/0102, 11. 6. 2001, `ECLI:AT:VWGH:2001:2001020102.X01`, Dokumentnummer `JWR_2001020102_20010611X01`):** »Der Begriff "angehalten" in § 23 Abs. 3a StVO ist wegen der gesetzlichen Bestimmung des Begriffes "Anhalten" missverständlich.« Die Befugnis
  besteht »nur für die zum Ein- und Aussteigenlassen der Fahrgäste unbedingt notwendige Dauer« (gesagt zum Halten in »zweiter Spur«). **Aufsuchen des Fahrgastes zählt nicht (VwGH 90/02/0150, 23. 1. 1991, `ECLI:AT:VWGH:1991:1990020150.X02`):** Unter den Begriff kann »nicht auch das darüber hinausgehende Aufsuchen eines
  (späteren) Fahrgastes in einem Gebäude verstanden werden« (dann ist `Abs3aLage.kurzAusEinsteigenlassen` mit `nein` anzugeben).
* **Arzt im Dienst (VwGH 89/17/0124, 21. 12. 1990, `ECLI:AT:VWGH:1990:1989170124.X02`, Dokumentnummer `JWR_1989170124_19901221X02`):** »Bei einer Fahrt zur Leistung ärztlicher Hilfe muß es sich um einen konkreten Fall der ärztlichen Hilfeleistung handeln.« Und VwGH 89/18/0134 (19. 3. 1990, `ECLI:AT:VWGH:1990:1989180134.X02`, Dokumentnummer `JWR_1989180134_19900319X02`): »§ 24 Abs 5 StVO setzt nicht voraus, daß es sich um eine dringende Leistung ärztlicher Hilfe handelt.« (`arztAusnahme`: `fahrtZurHilfe` meint einen konkreten Fall; Dringlichkeit ist keine Voraussetzung.) Zur Tafel nach Satz 2 wurde kein Rechtssatz gefunden (VwGH „StVO 1960 §24 Abs5“, 5 Treffer, alle gelesen).
* **Parkplatz (OGH RS0075113, `ECLI:AT:OGH0002:1968:RS0075113`):** »Als Parkplatz ist eine Verkehrsfläche anzusehen, die im Sinn der Bestimmungen der StVO für das Parken bestimmt und auf der das Parken zufolge ausdrücklicher behördlicher
  Anordnung erlaubt ist (VwGH vom 29.05.1963, Z 1832/62).« (Für „außerhalb von Parkplätzen“ in § 23 Abs 2; das Modell führt es als Wertung `aufParkplatz`.)

## Lesarten

1. **Restbreite links in der Einbahnstraße (Abs 3 lit e):** Maßgeblich ist nicht, was beim Abstellen gerade frei ist, sondern was bei einem rechts zulässigerweise abgestellten, auch breiteren Fahrzeug frei bliebe (VwGH 93/02/0042). Welche Breite dafür anzusetzen ist, sagt der Rechtssatz nicht allgemein; sie ist
   Eingabe (`rechtsZulaessigCm`), unbekannt bleibt das Ergebnis offen, außer es ist schon ohne Fahrzeug rechts zu eng.
2. **Gegenverkehr (Abs 3 lit d):** Unter 5 m Restbreite ist das Parken verboten (VwGH 1352/67, 88/03/0138). Ab 5 m entscheidet die Wertung `restbreiteReicht`: Die Korrektur auf 2,60 m samt Sicherheitsabstand (2003/02/0240) betrifft lit e; ob sie auch bei Gegenverkehr gilt (zwei Fahrstreifen, also mehr als 5,20 m), sagt kein gelesener Rechtssatz, und sie zu übertragen wäre eine Analogie. Zu lit d
   hat VwGH 81/03/0051, 21. 9. 1983 (`ECLI:AT:VWGH:1983:1981030051.X01`, Dokumentnummer `JWR_1981030051_19830921X01`) entschieden: »Das Abstellen eines 1,70 m breiten Pkws auf einer höchstens 6,10 m breiten Fahrbahn, sodaß für den in beiden Richtungen fließenden Verkehr nur mehr eine Fahrbahnbreit von 4,40 m verbleibt, ist gesetzwidrig (§ 24 Abs 3 lit d StVO).
   Handelt es sich um eine Durchzugsstraße in einem Wintersportort, die zu frequentierten Wintersportstätten führt, die auch von Autobussen angefahren werden, so müssen zwei Fahrstreifen a' 2,50 m frei bleiben.« Dort waren 4,40 m zu wenig, begründet mit dem Busverkehr (zwei Fahrstreifen à 2,50 m, zusammen 5 m); das liegt unter der Grenze von 5 m, ersetzt aber die Wertung ab 5 m nicht. VwGH 97/02/0489
   (31. 7. 1998, `ECLI:AT:VWGH:1998:1997020489.X01`) hält »Eine Fahrbahnbreite von 4,83 m in einer Nebengasse« für »in der Regel ausreichend, um den dort zulässigen Gegenverkehr abwickeln zu können«; das betrifft die Breite der ganzen Fahrbahn (ob dort Gegenverkehr stattfindet), nicht die Restbreite neben dem geparkten
   Fahrzeug (so auch VwGH Ra 2017/02/0272, 19. 12. 2018, `ECLI:AT:VWGH:2018:RA2017020272.L01`), und ändert die Grenze hier nicht.
3. **Kurzes Halten (§ 24 Abs 2a, § 23 Abs 3a):** Beide Ausnahmen wirken nur beim Halten, nie beim Parken: Abs 2a sagt „kurz gehalten“, § 23 Abs 3a meint nach VwGH 2001/02/0102 ebenfalls das Halten. Ob „kurz“ erfüllt ist, ist eine Wertung und folgt nicht schon aus den zehn Minuten des § 2 Abs 1 Z 27.

## Spannungen

### Parken auf dem Gehsteig mit Bodenmarkierung: § 8 Abs 4 und § 23 Abs 2 Satz 4
**Art:** Ergänzung

**Wortlaut:** § 8 Abs 4 Satz 1 verbietet die Benützung von Gehsteigen mit Fahrzeugen aller Art; die Ausnahmen in Z 1 bis 3 nennen das Aufstellen nicht (`NOR40245667`). § 23 Abs 2 Satz 4: „Ist auf Grund von Bodenmarkierungen das Aufstellen von Fahrzeugen auf Gehsteigen vorgesehen,
so dürfen auf diesen Flächen nur Fahrzeuge mit einem Gesamtgewicht von nicht mehr als 3 500 kg aufgestellt werden.“ (`NOR40245674`).

**Rechtsprechung:** VwGH 87/18/0029 und 95/03/0149 (oben): Abstellen mit zwei Rädern auf dem Gehsteig verstößt gegen § 8 Abs 4. Zur Bodenmarkierung auf dem Gehsteig wurde kein Rechtssatz gelesen.

**Modell:** Ohne Bodenmarkierung: verboten nach § 8 Abs 4 (Rechtssätze). Mit Bodenmarkierung über 3 500 kg: verboten nach § 23 Abs 2 Satz 4 (Wortlaut). Mit Bodenmarkierung bis 3 500 kg: `zulaessigNachAbs2Satz4`, **Lesart**: Satz 4 setzt das Aufstellen auf Gehsteigen
voraus, wo Bodenmarkierungen es vorsehen, und beschränkt es nur nach dem Gewicht; eine ausdrückliche Ausnahme in § 8 Abs 4 gibt es nicht (`gehsteig_beispiele`). Ob andere Verbote (etwa § 24 Abs 1 lit o) hinzukommen, prüft `pruefe`.

## Befunde

* **Erzwungenes Anhalten ist weder Halten noch Parken (`art_grenzen`):** Das Verbot des § 24 trifft nur das Halten und das Parken; wer etwa in der Kolonne stehen bleiben muss, hält nicht. Zehn Minuten (600 Sekunden) sind noch Halten, 601 Sekunden Parken,
  eine Ladetätigkeit ist Halten, solange sie dauert.
* **Die Verbote gelten nur für Halten und Parken zusammen oder nur für Parken (`pruefe`, `parken_strenger_als_halten`):** Abs 1 verbietet Halten und Parken, Abs 3 nur das Parken: Wer vor einer Einfahrt nur hält, verstößt nicht gegen
  Abs 3 lit b (aber unter Umständen gegen § 23 Abs 3). Ein Halteverbot nach Abs 1 trifft auch den, der parkt.
* **„Kein Verbot“ ist nicht „erlaubt“ (`pruefe`, `keinVerbot_alle_nein`, `offen_nie_keinVerbot`):** Das Ergebnis `keinVerbotNachAbs1Und3` entsteht nur, wenn jedes Verbot der Abs 1 und 3 `nein` ist; ob § 23 eingehalten ist und ob
  Verordnungen oder Zeichen etwas anderes anordnen, sagt es nicht. Ist ein Verbot offen und keines bejaht, bleibt das Ergebnis `offen`. Ein bejahtes Verbot gewinnt immer, auch wenn andere offen sind (`ja_gewinnt`).
* **Schutzweg: 5 m ohne Toleranz, Grenze beidseitig (`schutzweg_grenze`, `kreuzung_grenze`):** Auf dem Schutzweg (auch hineinragend) ist es immer verboten (lit c erster Teil); davor nur bis 5 m und nur, wenn der Schutzweg nicht durch Lichtzeichen geregelt ist (499 cm: verboten; 501 cm: nicht; genau 500 cm: `offen`,
  weil „5 m vor“ den Randpunkt nicht ausdrücklich zuordnet). An Kreuzungen gilt „weniger als 5 m“ vom Schnittpunkt: 499 cm verboten, 500 cm nicht (Wortlaut).
* **Einfahrt: äußere Merkmale, nicht Erlaubnis (`einfahrt_beispiele`, `erlaubnis_aendert_nichts`):** Parken vor der Einfahrt ist nach Abs 3 lit b verboten, wenn die Einfahrt äußerlich als solche erkennbar ist; die Erlaubnis des Berechtigten ändert das nicht; nur der allein
  Berechtigte darf; gegenüber der Einfahrt gilt lit b nicht (aber § 23 Abs 1).
* **Kurzes Halten (`abs2a_greift`, `abs2a_nicht_beim_parken`, `abs3a_greift`, `abs3a_nicht_beim_parken`):** Wer im Haltestellenbereich nur kurz zum Aus- oder Einsteigen hält, verstößt nicht gegen lit e; wer dort parkt, schon. Dasselbe gilt für begünstigte Fahrzeuge (Taxi, Krankentransport) im Kreuzungsbereich (lit d). Ist
  nicht entschieden, ob die Ausnahme greift, ist das Ergebnis beim Halten `offen`, nicht „verboten“ (`abs2a_offen`, `abs3a_offen`).
* **„Verboten“ nur ohne Ausnahme (`verboten_nur_ohne_ausnahme`):** Sagt `pruefe` „verboten nach lit …“, so steht fest, dass der Tatbestand zutrifft, dass (bei Abs 1 lit b bis n und Abs 3 lit d) kein Zeichen und keine Bodenmarkierung etwas anderes ergibt und dass keine der beiden Ausnahmen für kurzes Halten greift.
* **Restbreite (`restbreite_grenze`, `rechts_frei_genuegt_nicht`):** Links in der Einbahnstraße sind bis 2,60 m Restbreite sicher zu wenig (260 cm: verboten; 261 cm: Wertung), bei Gegenverkehr unter 5 m (499 cm: verboten; 500 cm: Wertung), jeweils bei geradem Verlauf. Links zählt die Breite, die neben einem rechts zulässigerweise abgestellten
  Fahrzeug bliebe: Dass rechts gerade niemand oder nur ein schmaler Pkw steht, genügt nicht.
* **Gehsteig und Fußgängerflächen (`gehsteig_beispiele`, `hineinragen_grenze`):** Ohne Bodenmarkierung ist das Aufstellen auf dem Gehsteig verboten; mit Bodenmarkierung und mehr als 3 500 kg ebenfalls (3 501 kg verboten, 3 500 kg nicht nach Satz 4); das Hineinragen auf Verkehrsflächen des Fußgängerverkehrs
  ist nur geringfügig oder für Ladetätigkeiten bis 10 Minuten ausgenommen (nicht verboten), und der freibleibende Querschnitt muss mindestens 1,5 m betragen (149 cm: verboten; 150 cm: erlaubt); für den Fahrradverkehr gibt es keine Ausnahme.
* **Arzt im Dienst (`arzt_beispiele`):** Die Ausnahme des Abs 5 greift nur für einen berechtigten Arzt auf der Fahrt zu einem konkreten Fall der Hilfeleistung, der selbst fährt, wenn in der Nähe kein Platz frei ist und die Sicherheit nicht leidet (VwGH 89/17/0124); dringend muss die Hilfe nicht sein (VwGH 89/18/0134). Fehlt die Tafel, bleibt das Ergebnis offen (Lesart, siehe Annahme 6).

**Annahmen:** (1) Jedes `Verbot` ist eine Eingabe in `Lage.trifft`; Voreinstellung `offen`. Der Aufrufer entscheidet, ob ein Zeichen, eine Zone oder ein Hindernis das Verbot auslöst und berücksichtigt dabei die Ziffern und Ausnahmen innerhalb des Buchstabens (zum Beispiel
Abs 1 lit i Z 1 bis 4 für Fußgängerzonen), die das Modul nicht einzeln abbildet. (2) Abs 2 („Straßenverkehrszeichen oder Bodenmarkierungen“) wirkt über `zeichenAnders` für lit b bis n und Abs 3 lit d; Voreinstellung `offen`; die Ausnahmen nach Abs 2a und § 23 Abs 3a wirken über `kurzAusEinsteigen` (lit e) und `kurzAnhaltenAbs3a` (lit d), Voreinstellung `offen`. (3) „Unverzüglich“ in § 23 Abs 3 ist eine
Wertung des Aufrufers (`unverzueglichFreigemacht`). (4) Abstände sind in Zentimeter angegeben, gemessen am nächsten Fahrzeugteil; die Grenzen für die Restbreite gelten nur bei geradem Verlauf. (5) Die Wertungen `keinPlatzInNaehe` und `sicherheitNichtBeeintraechtigt` (Abs 5) sowie `geringfuegig` (§ 23 Abs 1) entscheidet der Aufrufer. (6) Lesart (Abs 5): Die Tafel „Arzt im Dienst“ verlangt Satz 2 „während einer solchen Aufstellung“; ob ihr Fehlen die Ausnahme nach Satz 1 entfallen lässt, sagt der Wortlaut nicht (kein Rechtssatz gefunden): fehlt die Tafel, ist das Ergebnis `offen`.

## Nicht modelliert

* Die Vorschriftszeichen und ihre Verordnungen (§ 52 Z 13a bis 13c, § 43, siehe `StVO.Verkehrszeichen` und `StVO.Verkehrsverordnung`), das Abschleppen (§ 89a, siehe `StVO.Abschleppen`), die Strafen (siehe `StVO.Strafen`), die Anzeige und das Verfahren, das Verschulden und die Haftung.
* § 24: Abs 2a für Ladezonen und Taxistandplätze (beide kommen im Modell nicht als eigenes Verbot vor; nur der Haltestellenbereich ist erfasst), der Vorbehalt in Abs 1 lit e („sofern sich aus Bodenmarkierungen nichts anderes ergibt“), soweit eine Markierung den Haltestellenbereich über 15 m hinaus **ausdehnt**, Abs 5a bis 5c (Hauskrankenpflege, Feuerwehrkommandanten, Hebammen), Abs 6 (Eisenbahnübergänge: eisenbahnrechtlich), Abs 7 und 8 (Werbefahrzeuge, Bewilligung nach Abs 3 lit f), Abs 3 lit f und i (nächtliche
  Lkw und Omnibusse).
* § 23: Abs 2 Satz 2 und 3 (parallel zum Radfahrstreifen, platzsparend für einspurige Fahrzeuge), Abs 2a (Wohnstraßen und Begegnungszonen: Parken nur an gekennzeichneten Stellen), Abs 3a, soweit er das Halten „neben den nach Abs. 2 aufgestellten Fahrzeugen“ („zweite Spur“) erlaubt, Abs 4, 5 und 6 (Türen, Sichern, Fuhrwerke) und der Parkplatz-Begriff über die Wertung hinaus.
* Das Parken auf Autobahnen und Autostraßen (§§ 46 und 47, siehe `StVO.Autobahn`; hier `anderweitigGeregelt`), die Abgabepflicht und Kurzparkzonen (`StVO.Kurzparkzone`), das Behindertenparken und die Ausnahmen für Ausweisinhaber (§ 29b, siehe `StVO.Behindertenausweis`; hier nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23, 24 StVO, § 2 Abs 1 Z 26–28, § 8 Abs 4, VwGH 2009/02/0305, 88/02/0012, 2002/02/0308, 90/02/0038, 86/18/0251, 97/02/0488, 83/02/0474, 93/02/0042, 2003/02/0240, 1352/67, 93/02/0071, 2001/02/0102, OGH RS0075113 | `art_grenzen`, `parken_strenger_als_halten`, `ja_gewinnt`, `offen_nie_keinVerbot`, `schutzweg_grenze`, `einfahrt_beispiele`, `erlaubnis_aendert_nichts`, `abs2a_greift`, `abs3a_greift`, `verboten_nur_ohne_ausnahme`, `restbreite_grenze`, `rechts_frei_genuegt_nicht`, `gehsteig_beispiele`, `hineinragen_grenze`, `abs2_satz1_beispiele`, `arzt_beispiele`

namespace AustrianLawLean.StVO.HaltenParken

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 2 Abs 1 Z 26 bis 28: Anhalten, Halten, Parken -/

/-- Die Art des Zum-Stehen-Bringens nach § 2 Abs 1 Z 26 bis 28 StVO. `offen`, wenn nicht entschieden ist, ob die Fahrtunterbrechung
    erzwungen war. -/
inductive Art where
  /-- Z 26: durch Verkehrslage oder wichtige Umstände erzwungen. -/
  | anhalten
  /-- Z 27: nicht erzwungen, bis zu zehn Minuten oder für die Dauer einer Ladetätigkeit. -/
  | halten
  /-- Z 28: länger als Halten. -/
  | parken
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Z 26 bis 28: `erzwungen` ist eine Wertung („durch die Verkehrslage oder durch sonstige wichtige Umstände“). Nicht erzwungen: bis zu
    zehn Minuten (600 Sekunden) oder während einer Ladetätigkeit ist es Halten, sonst Parken.
    * @key 10011336/p2/abs1/z26
    * @key 10011336/p2/abs1/z27
    * @key 10011336/p2/abs1/z28 -/
def art (erzwungen : Wertung) (dauerSekunden : Nat) (ladetaetigkeit : Bool) : Art :=
  match erzwungen with
  | .ja => .anhalten
  | .offen => .offen
  | .nein => if ladetaetigkeit || dauerSekunden ≤ 600 then .halten else .parken

/-! ## § 24 Abs 1 bis 4: Die Verbote -/

/-- Die Verbote des § 24: Abs 1 lit a bis p (Halten und Parken), Abs 3 lit a bis i (nur Parken). -/
inductive Verbot where
  | abs1a | abs1b | abs1c | abs1d | abs1e | abs1f | abs1g | abs1h | abs1i | abs1j | abs1k | abs1l | abs1m | abs1n | abs1o | abs1p
  | abs3a | abs3b | abs3c | abs3d | abs3e | abs3f | abs3g | abs3h | abs3i
  deriving DecidableEq, Repr

/-- Abs 1 lit a bis p.
    * @key 10011336/p24/abs1/satz1
    * @key 10011336/p24/abs1/lita
    * @key 10011336/p24/abs1/litb
    * @key 10011336/p24/abs1/litf
    * @key 10011336/p24/abs1/litg
    * @key 10011336/p24/abs1/lith
    * @key 10011336/p24/abs1/litj
    * @key 10011336/p24/abs1/litk
    * @key 10011336/p24/abs1/litl
    * @key 10011336/p24/abs1/litm
    * @key 10011336/p24/abs1/litn
    * @key 10011336/p24/abs1/lito
    * @key 10011336/p24/abs1/litp
    * @key 10011336/p24/abs1/liti/satz1 -/
def verbote1 : List Verbot :=
  [.abs1a, .abs1b, .abs1c, .abs1d, .abs1e, .abs1f, .abs1g, .abs1h, .abs1i, .abs1j, .abs1k, .abs1l, .abs1m, .abs1n, .abs1o, .abs1p]

/-- Abs 3 lit a bis i.
    * @key 10011336/p24/abs3/satz1
    * @key 10011336/p24/abs3/lita
    * @key 10011336/p24/abs3/litc
    * @key 10011336/p24/abs3/litg
    * @key 10011336/p24/abs3/lith -/
def verbote3 : List Verbot :=
  [.abs3a, .abs3b, .abs3c, .abs3d, .abs3e, .abs3f, .abs3g, .abs3h, .abs3i]

/-- Abs 2: Die Verbote Abs 1 lit b bis n und Abs 3 lit d gelten nicht, wenn sich aus Straßenverkehrszeichen oder Bodenmarkierungen etwas
    anderes ergibt. Die übrigen (Abs 1 lit a, o, p; Abs 3 lit a, b, c, e bis i) sind davon nicht betroffen.
    * @key 10011336/p24/abs2 -/
def Verbot.zeichenAusnahmefaehig : Verbot → Bool
  | .abs1a | .abs1o | .abs1p => false
  | .abs3a | .abs3b | .abs3c | .abs3e | .abs3f | .abs3g | .abs3h | .abs3i => false
  | _ => true

/-- Die Lage der Stelle, an der aufgestellt werden soll. Jedes Verbot ist eine Wertung des Aufrufers (`trifft`: sein Tatbestand liegt vor;
    `zeichenAnders`: ein Zeichen oder eine Bodenmarkierung ordnet nach Abs 2 etwas anderes an). Voreinstellung `offen`. -/
structure Lage where
  /-- Der Tatbestand des Verbots trifft auf die Stelle zu. -/
  trifft : Verbot → Wertung := fun _ => offen
  /-- Abs 2: Zeichen oder Bodenmarkierung ergeben etwas anderes (nur für `zeichenAusnahmefaehig`). -/
  zeichenAnders : Verbot → Wertung := fun _ => offen
  /-- Abs 2a: Es wird nur kurz zum Aus- oder Einsteigen gehalten. Wirkt nur beim Halten und nur gegen Abs 1 lit e. Warten auf einen Fahrgast: `nein` (VwGH 2009/02/0307). -/
  kurzAusEinsteigen : Wertung := offen
  /-- § 23 Abs 3a: Die Voraussetzungen für das kurze Anhalten von Taxis, Mietwagen, Gästewagen und Krankentransporten liegen vor (`abs3aAusnahme`). Wirkt nur beim Halten und nur gegen Abs 1 lit d. -/
  kurzAnhaltenAbs3a : Wertung := offen
  /-- Abs 4: Autobahn oder Autostraße (dort gelten §§ 46 und 47). -/
  autobahnOderAutostrasse : Bool

/-- Der Sachverhalt zu § 23 Abs 3a, soweit er den Kreuzungsbereich betrifft (§ 24 Abs 1 lit d). -/
structure Abs3aLage where
  /-- Personen- oder Kombinationskraftwagen des Taxi-, Mietwagen- oder Gästewagen-Gewerbes oder Krankentransportfahrzeug. -/
  beguenstigtesFahrzeug : Bool
  /-- „außer auf Schutzwegen und Radfahrerüberfahrten“ und, ohne Lichtzeichen, 5 m davor: Das Fahrzeug steht in diesem Bereich (für Schutzwege: `schutzwegBereich`). -/
  aufOderVorSchutzweg : Wertung := offen
  /-- Innerhalb von 50 m ist ein Halten nach § 23 Abs 2 möglich. -/
  haltenIn50mMoeglich : Wertung := offen
  /-- Sicherheit, Leichtigkeit und Flüssigkeit des Verkehrs werden nicht beeinträchtigt. -/
  verkehrNichtBeeintraechtigt : Wertung := offen
  /-- Es wird nur kurz zum Aus- oder Einsteigenlassen gehalten (nicht: Aufsuchen des Fahrgastes in einem Gebäude, VwGH 90/02/0150). -/
  kurzAusEinsteigenlassen : Wertung := offen
  deriving DecidableEq, Repr

/-- § 23 Abs 3a: `ja`, wenn alle Voraussetzungen feststehen; `nein`, sobald eine sicher fehlt; sonst `offen`.
    * @key 10011336/p23/abs3a -/
def abs3aAusnahme (e : Abs3aLage) : Wertung :=
  und (ofBool e.beguenstigtesFahrzeug) (und (nicht e.aufOderVorSchutzweg) (und (nicht e.haltenIn50mMoeglich)
    (und e.verkehrNichtBeeintraechtigt e.kurzAusEinsteigenlassen)))

/-- Die Ausnahmen für kurzes Halten: § 24 Abs 2a gegen Abs 1 lit e, § 23 Abs 3a gegen Abs 1 lit d („unbeschadet der Regelung des § 23 Abs. 3a“). Beim Parken und bei jedem anderen Verbot greift keine (`nein`). -/
def ausnahmeKurz (a : Art) (l : Lage) (v : Verbot) : Wertung :=
  match a, v with
  | .halten, .abs1e => l.kurzAusEinsteigen
  | .halten, .abs1d => l.kurzAnhaltenAbs3a
  | _, _ => nein

/-- Das Verbot wirkt, wenn sein Tatbestand zutrifft, (bei Verboten nach Abs 2) kein Zeichen etwas anderes ergibt und keine Ausnahme für kurzes Halten greift (`ausnahmeKurz`). `ja`: wirkt;
    `nein`: wirkt nicht; `offen`: nicht entschieden. -/
def verbotWirkt (a : Art) (l : Lage) (v : Verbot) : Wertung :=
  und (if v.zeichenAusnahmefaehig then und (l.trifft v) (nicht (l.zeichenAnders v)) else l.trifft v) (nicht (ausnahmeKurz a l v))

/-- Das Ergebnis der Prüfung. `keinVerbotNachAbs1Und3` heißt **nicht** „darf aufgestellt werden“: Es sagt nur, dass kein Verbot der Abs 1 und 3 wirkt. -/
inductive Ergebnis where
  /-- Dieses Verbot wirkt (das erste in der Reihenfolge des Gesetzes). -/
  | verboten (v : Verbot)
  /-- Jedes Verbot der Abs 1 (bei Parken auch Abs 3) wirkt nicht; § 23, Zeichen und andere Vorschriften sind ungeprüft. -/
  | keinVerbotNachAbs1Und3
  /-- Abs 4: Autobahn oder Autostraße; es gelten §§ 46 und 47 (`StVO.Autobahn`). -/
  | anderweitigGeregelt
  /-- Erzwungenes Anhalten ist weder Halten noch Parken; die Verbote des § 24 greifen nicht. -/
  | keinHaltenOderParken
  /-- Nicht entschieden: eine Wertung ist offen und kein Verbot wirkt. -/
  | offen
  deriving DecidableEq, Repr

/-- Das erste Verbot der Liste, das wirkt (`ja`). -/
def erstesJa (a : Art) (l : Lage) : List Verbot → Option Verbot
  | [] => none
  | v :: vs => if verbotWirkt a l v = ja then some v else erstesJa a l vs

/-- Alle Verbote der Liste wirken sicher nicht (`nein`). -/
def alleNein (a : Art) (l : Lage) : List Verbot → Bool
  | [] => true
  | v :: vs => decide (verbotWirkt a l v = nein) && alleNein a l vs

/-- Prüfung einer Liste von Verboten: ein wirkendes Verbot gewinnt; sonst „kein Verbot“ nur, wenn alle `nein` sind; sonst `offen`. -/
def pruefeListe (a : Art) (l : Lage) (vs : List Verbot) : Ergebnis :=
  match erstesJa a l vs with
  | some v => .verboten v
  | none => if alleNein a l vs then .keinVerbotNachAbs1Und3 else .offen

/-- Die Verbote für Halten (nur Abs 1) und Parken (Abs 1 und 3). -/
def verboteFuer : Art → List Verbot
  | .halten => verbote1
  | .parken => verbote1 ++ verbote3
  | _ => []

/-- **Darf ich hier halten oder parken?** (§ 24 Abs 1 bis 4 StVO): Erzwungenes Anhalten ist weder Halten noch Parken; auf Autobahnen und Autostraßen gilt
    Abs 4; sonst prüft das Modul die Verbote des Abs 1 (Halten) beziehungsweise der Abs 1 und 3 (Parken). Ist die Art offen, bleibt das Ergebnis offen.
    * @key 10011336/p24/abs4 -/
def pruefe (a : Art) (l : Lage) : Ergebnis :=
  match a with
  | .anhalten => .keinHaltenOderParken
  | .offen => .offen
  | .halten | .parken =>
      if l.autobahnOderAutostrasse then .anderweitigGeregelt else pruefeListe a l (verboteFuer a)

theorem erstesJa_mem (a : Art) (l : Lage) : ∀ (vs : List Verbot) (v : Verbot), erstesJa a l vs = some v → v ∈ vs ∧ verbotWirkt a l v = ja := by
  intro vs
  induction vs with
  | nil => intro v h; simp [erstesJa] at h
  | cons w ws ih =>
    intro v h
    unfold erstesJa at h
    by_cases hw : verbotWirkt a l w = ja
    · simp only [hw, ite_true] at h
      cases h
      exact ⟨List.mem_cons_self .., hw⟩
    · simp only [hw, ite_false] at h
      obtain ⟨h1, h2⟩ := ih v h
      exact ⟨List.mem_cons_of_mem _ h1, h2⟩

theorem erstesJa_none (a : Art) (l : Lage) : ∀ (vs : List Verbot), erstesJa a l vs = none → ∀ v ∈ vs, verbotWirkt a l v ≠ ja := by
  intro vs
  induction vs with
  | nil => intro _ v hv; cases hv
  | cons w ws ih =>
    intro h v hv
    unfold erstesJa at h
    by_cases hw : verbotWirkt a l w = ja
    · simp only [hw, ite_true] at h; cases h
    · simp only [hw, ite_false] at h
      cases hv with
      | head => exact hw
      | tail _ hv' => exact ih h v hv'

theorem alleNein_iff (a : Art) (l : Lage) : ∀ (vs : List Verbot), alleNein a l vs = true ↔ ∀ v ∈ vs, verbotWirkt a l v = nein := by
  intro vs
  induction vs with
  | nil => simp [alleNein]
  | cons w ws ih =>
    simp only [alleNein, Bool.and_eq_true, decide_eq_true_eq, ih, List.mem_cons, forall_eq_or_imp]

/-- **Satz (kein Verbot nur, wenn alle `nein`):** Liefert die Prüfung einer Liste `keinVerbotNachAbs1Und3`, so wirkt kein Verbot der Liste (`nein` für jedes). -/
theorem keinVerbot_alle_nein (a : Art) (l : Lage) (vs : List Verbot) (h : pruefeListe a l vs = .keinVerbotNachAbs1Und3) :
    ∀ v ∈ vs, verbotWirkt a l v = nein := by
  unfold pruefeListe at h
  split at h
  · cases h
  · rename_i hnone
    split at h
    · rename_i halle; exact (alleNein_iff a l vs).1 halle
    · cases h

/-- **Satz (ein bejahtes Verbot gewinnt):** Wirkt ein Verbot der Liste (`ja`), so ist das Ergebnis ein Verbot, gleichgültig, was die übrigen sind (auch offen). -/
theorem ja_gewinnt (a : Art) (l : Lage) (vs : List Verbot) (v : Verbot) (hv : v ∈ vs) (hja : verbotWirkt a l v = ja) :
    ∃ w, pruefeListe a l vs = .verboten w := by
  unfold pruefeListe
  cases h : erstesJa a l vs with
  | some w => exact ⟨w, rfl⟩
  | none => exact absurd hja (erstesJa_none a l vs h v hv)

/-- **Satz (offen ist nie „kein Verbot“):** Ist ein Verbot der Liste offen, so liefert die Prüfung nie `keinVerbotNachAbs1Und3`. -/
theorem offen_nie_keinVerbot (a : Art) (l : Lage) (vs : List Verbot) (v : Verbot) (hv : v ∈ vs) (hoff : verbotWirkt a l v = offen) :
    pruefeListe a l vs ≠ .keinVerbotNachAbs1Und3 := by
  intro h
  have := keinVerbot_alle_nein a l vs h v hv
  rw [hoff] at this
  cases this

/-- Eine Lage, in der nur `v` die Wertung `w` hat und alle anderen Verbote `nein` sind, kein Zeichen und keine Bodenmarkierung etwas anderes ergibt (Abs 2) und keine Ausnahme für kurzes Halten greift (Abs 2a, § 23 Abs 3a). -/
def lageNur (v : Verbot) (w : Wertung) (autobahn : Bool := false) : Lage :=
  { trifft := fun x => if x = v then w else nein, zeichenAnders := fun _ => nein, kurzAusEinsteigen := nein, kurzAnhaltenAbs3a := nein, autobahnOderAutostrasse := autobahn }

/-- Befund (Art): Erzwungenes Anhalten ist weder Halten noch Parken; Grenze beidseitig: 600 Sekunden Halten, 601 Parken; Ladetätigkeit ist Halten. -/
theorem art_grenzen :
    art ja 5000 false = .anhalten ∧ art nein 600 false = .halten ∧ art nein 601 false = .parken ∧ art nein 5000 true = .halten ∧
    art offen 60 false = .offen := by
  decide

/-- Befund (Parken strenger als Halten): Wer vor einer Einfahrt nur hält, verstößt nicht gegen Abs 3 lit b; wer dort parkt, schon. Ein Halteverbot (hier Schutzweg,
    lit c) trifft beides. -/
theorem parken_strenger_als_halten :
    pruefe .halten (lageNur .abs3b ja) = .keinVerbotNachAbs1Und3 ∧ pruefe .parken (lageNur .abs3b ja) = .verboten .abs3b ∧
    pruefe .halten (lageNur .abs1c ja) = .verboten .abs1c ∧ pruefe .parken (lageNur .abs1c ja) = .verboten .abs1c := by
  decide

/-- Befund (Ergebnisse): `keinVerbot`, `offen`, Anhalten, Autobahn, und dass ein Zeichen nach Abs 2 das Verbot aufhebt (lit b, Brücke), nicht aber bei lit a. -/
theorem pruefe_ergebnisse :
    pruefe .parken (lageNur .abs1c nein) = .keinVerbotNachAbs1Und3 ∧ pruefe .parken (lageNur .abs1c offen) = .offen ∧
    pruefe .anhalten (lageNur .abs1c ja) = .keinHaltenOderParken ∧ pruefe .parken (lageNur .abs1c ja true) = .anderweitigGeregelt ∧
    pruefe .offen (lageNur .abs1c ja) = .offen ∧
    -- Abs 2: Zeichen hebt lit b auf, nicht aber lit a
    pruefe .parken { lageNur .abs1b ja with zeichenAnders := fun x => if x = .abs1b then ja else nein } = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken { lageNur .abs1a ja with zeichenAnders := fun x => if x = .abs1a then ja else nein } = .verboten .abs1a ∧
    -- offener Zeichenhinweis hält das Verbot offen
    pruefe .parken { lageNur .abs1b ja with zeichenAnders := fun _ => offen } = .offen := by
  decide

/-! ## Ausnahmen: Zeichen (Abs 2) und kurzes Halten (Abs 2a, § 23 Abs 3a) -/

/-- Ergebnis, wenn nur das Verbot `v` in Frage steht. -/
def ergebnisAus (v : Verbot) : Wertung → Ergebnis
  | .ja => .verboten v
  | .nein => .keinVerbotNachAbs1Und3
  | .offen => .offen

/-- **Satz (nur ein Verbot in Frage):** Treffen alle anderen Verbote der Liste sicher nicht zu, ist das Ergebnis der Liste genau das des einen Verbots. -/
theorem pruefeListe_nur (a : Art) (l : Lage) (v : Verbot) (hs : ∀ x, x ≠ v → l.trifft x = nein) :
    ∀ vs : List Verbot, v ∈ vs → pruefeListe a l vs = ergebnisAus v (verbotWirkt a l v) := by
  have hn : ∀ x, x ≠ v → verbotWirkt a l x = nein := by
    intro x hx
    unfold verbotWirkt
    rw [hs x hx]
    split <;> simp [und]
  intro vs hv
  cases hw : verbotWirkt a l v with
  | ja =>
    obtain ⟨w, h⟩ := ja_gewinnt a l vs v hv hw
    have hwv : w = v := by
      unfold pruefeListe at h
      split at h
      · rename_i u hu
        have := (erstesJa_mem a l vs u hu).2
        cases h
        exact Classical.byContradiction fun hne => by rw [hn _ hne] at this; cases this
      · split at h <;> cases h
    rw [h, hwv]; rfl
  | nein =>
    have hall : ∀ x ∈ vs, verbotWirkt a l x = nein := fun x _ => by
      by_cases hx : x = v
      · rw [hx, hw]
      · exact hn x hx
    unfold pruefeListe
    cases he : erstesJa a l vs with
    | some u => have h := erstesJa_mem a l vs u he; rw [hall u h.1] at h; cases h.2
    | none => simp [(alleNein_iff a l vs).2 hall, ergebnisAus]
  | offen =>
    unfold pruefeListe
    cases he : erstesJa a l vs with
    | some u =>
      have h := (erstesJa_mem a l vs u he).2
      by_cases hx : u = v
      · rw [hx, hw] at h; cases h
      · rw [hn u hx] at h; cases h
    | none =>
      have : alleNein a l vs ≠ true := fun h => by
        have := (alleNein_iff a l vs).1 h v hv; rw [hw] at this; cases this
      simp [this, ergebnisAus]

/-- `pruefeListe_nur` für `pruefe`: außerhalb von Autobahnen und Autostraßen, Halten oder Parken. -/
theorem pruefe_nur (a : Art) (l : Lage) (v : Verbot) (hv : v ∈ verboteFuer a) (hauto : l.autobahnOderAutostrasse = false)
    (hs : ∀ x, x ≠ v → l.trifft x = nein) : pruefe a l = ergebnisAus v (verbotWirkt a l v) := by
  cases a with
  | halten => simpa [pruefe, hauto] using pruefeListe_nur .halten l v hs _ hv
  | parken => simpa [pruefe, hauto] using pruefeListe_nur .parken l v hs _ hv
  | anhalten => cases hv
  | offen => cases hv

/-- **Satz („verboten“ nur ohne Ausnahme):** Sagt `pruefe` „verboten nach `v`“, so trifft der Tatbestand zu, kein Zeichen und keine Bodenmarkierung ergibt etwas anderes (wo Abs 2 das zulässt), und
    keine Ausnahme für kurzes Halten greift; alles drei steht fest (nicht bloß `offen`). -/
theorem verboten_nur_ohne_ausnahme (a : Art) (l : Lage) (v : Verbot) (h : pruefe a l = .verboten v) :
    l.trifft v = ja ∧ (v.zeichenAusnahmefaehig = true → l.zeichenAnders v = nein) ∧ ausnahmeKurz a l v = nein := by
  have hl : ∀ vs, pruefeListe a l vs = .verboten v → verbotWirkt a l v = ja := by
    intro vs h
    unfold pruefeListe at h
    split at h
    · rename_i u hu; cases h; exact (erstesJa_mem a l vs _ hu).2
    · split at h <;> cases h
  have hw : verbotWirkt a l v = ja := by
    cases a <;> simp only [pruefe] at h
    · cases h
    · split at h
      · cases h
      · exact hl _ h
    · split at h
      · cases h
      · exact hl _ h
    · cases h
  unfold verbotWirkt at hw
  cases h1 : l.trifft v <;> cases h2 : l.zeichenAnders v <;> cases h3 : ausnahmeKurz a l v <;> cases h4 : v.zeichenAusnahmefaehig <;>
    simp_all [und, nicht]

/-- **Satz (Abs 2a greift):** Wird nur kurz zum Aus- oder Einsteigen gehalten, ist das Halten nie nach lit e verboten, gleichgültig, wie die Lage sonst ist. -/
theorem abs2a_greift (l : Lage) (h : l.kurzAusEinsteigen = ja) : pruefe .halten l ≠ .verboten .abs1e := by
  intro hp
  have := (verboten_nur_ohne_ausnahme _ _ _ hp).2.2
  simp [ausnahmeKurz, h] at this

/-- **Satz (Abs 2a greift nicht beim Parken):** Für das Parken ist das Ergebnis dasselbe, welche Wertung auch für das kurze Halten eingesetzt wird. -/
theorem abs2a_nicht_beim_parken (l : Lage) (w : Wertung) : pruefe .parken { l with kurzAusEinsteigen := w } = pruefe .parken l := by
  have e : ∀ vs, erstesJa .parken { l with kurzAusEinsteigen := w } vs = erstesJa .parken l vs := by
    intro vs; induction vs with
    | nil => rfl
    | cons v vs ih => simp only [erstesJa, ih]; rfl
  have n : ∀ vs, alleNein .parken { l with kurzAusEinsteigen := w } vs = alleNein .parken l vs := by
    intro vs; induction vs with
    | nil => rfl
    | cons v vs ih => simp only [alleNein, ih]; rfl
  simp only [pruefe, pruefeListe, e, n]

/-- **Satz (offen bleibt offen, Abs 2a):** Steht nur lit e in Frage, trifft zu und ist kein Zeichen im Spiel, so bleibt das Halten `offen`, solange nicht entschieden ist, ob nur kurz zum Aus- oder Einsteigen gehalten wird. -/
theorem abs2a_offen (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs1e → l.trifft x = nein)
    (ht : l.trifft .abs1e = ja) (hz : l.zeichenAnders .abs1e = nein) (h : l.kurzAusEinsteigen = offen) : pruefe .halten l = .offen := by
  rw [pruefe_nur .halten l .abs1e (by decide) hauto hs]
  simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, h, und, nicht, ergebnisAus]

/-- **Satz (Abs 2a nur gegen lit e):** Gegen jedes andere Verbot hilft das kurze Aus- oder Einsteigen nicht (VwGH 93/02/0071 zu lit a): Ob das Verbot wirkt, hängt nicht davon ab. -/
theorem abs2a_nur_lit_e (a : Art) (l : Lage) (w : Wertung) (v : Verbot) (hv : v ≠ .abs1e) :
    verbotWirkt a { l with kurzAusEinsteigen := w } v = verbotWirkt a l v := by
  cases a <;> cases v <;> first | rfl | exact absurd rfl hv

/-- **Satz (§ 23 Abs 3a greift):** Liegen die Voraussetzungen vor, ist das Halten nie nach lit d verboten, gleichgültig, wie die Lage sonst ist. -/
theorem abs3a_greift (l : Lage) (h : l.kurzAnhaltenAbs3a = ja) : pruefe .halten l ≠ .verboten .abs1d := by
  intro hp
  have := (verboten_nur_ohne_ausnahme _ _ _ hp).2.2
  simp [ausnahmeKurz, h] at this

/-- **Satz (§ 23 Abs 3a greift nicht beim Parken):** wie `abs2a_nicht_beim_parken`. -/
theorem abs3a_nicht_beim_parken (l : Lage) (w : Wertung) : pruefe .parken { l with kurzAnhaltenAbs3a := w } = pruefe .parken l := by
  have e : ∀ vs, erstesJa .parken { l with kurzAnhaltenAbs3a := w } vs = erstesJa .parken l vs := by
    intro vs; induction vs with
    | nil => rfl
    | cons v vs ih => simp only [erstesJa, ih]; rfl
  have n : ∀ vs, alleNein .parken { l with kurzAnhaltenAbs3a := w } vs = alleNein .parken l vs := by
    intro vs; induction vs with
    | nil => rfl
    | cons v vs ih => simp only [alleNein, ih]; rfl
  simp only [pruefe, pruefeListe, e, n]

/-- **Satz (offen bleibt offen, § 23 Abs 3a):** Steht nur lit d in Frage, trifft zu und ist kein Zeichen im Spiel, so bleibt das Halten `offen`, solange die Voraussetzungen des § 23 Abs 3a nicht entschieden sind. -/
theorem abs3a_offen (l : Lage) (hauto : l.autobahnOderAutostrasse = false) (hs : ∀ x, x ≠ .abs1d → l.trifft x = nein)
    (ht : l.trifft .abs1d = ja) (hz : l.zeichenAnders .abs1d = nein) (h : l.kurzAnhaltenAbs3a = offen) : pruefe .halten l = .offen := by
  rw [pruefe_nur .halten l .abs1d (by decide) hauto hs]
  simp [verbotWirkt, Verbot.zeichenAusnahmefaehig, ausnahmeKurz, ht, hz, h, und, nicht, ergebnisAus]

/-- **Satz (Voraussetzungen des § 23 Abs 3a):** Die Ausnahme steht genau dann fest, wenn alle fünf Voraussetzungen feststehen. -/
theorem abs3a_ja_gdw (e : Abs3aLage) : abs3aAusnahme e = ja ↔
    e.beguenstigtesFahrzeug = true ∧ e.aufOderVorSchutzweg = nein ∧ e.haltenIn50mMoeglich = nein ∧ e.verkehrNichtBeeintraechtigt = ja ∧ e.kurzAusEinsteigenlassen = ja := by
  obtain ⟨b, s, h, v, k⟩ := e
  cases b <;> cases s <;> cases h <;> cases v <;> cases k <;> decide

/-! ## Abstände: Schutzweg, Kreuzung, Haltestelle -/

/-- § 24 Abs 1 lit c: Auf Schutzwegen und Radfahrerüberfahrten und, wenn deren Benützung nicht durch Lichtzeichen geregelt ist, 5 m davor (aus der Sicht des ankommenden
    Verkehrs). `abstandCm`: Abstand des nächsten Fahrzeugteils vor dem Schutzweg in Zentimetern auf der Seite des ankommenden Verkehrs; `some 0`: das Fahrzeug steht auf dem
    Schutzweg oder ragt hinein (VwGH 86/02/0056); `none`: kein Schutzweg in Betracht. Ab 5 m: genau 500 cm `offen` (der Wortlaut ordnet den Randpunkt nicht zu). `ja`: verboten.
    * @key 10011336/p24/abs1/litc -/
def schutzwegBereich (abstandCm : Option Nat) (lichtgeregelt : Bool) : Wertung :=
  match abstandCm with
  | none => nein
  | some 0 => ja
  | some d => if lichtgeregelt then nein else if d < 500 then ja else if d = 500 then offen else nein

/-- § 24 Abs 1 lit d: „im Bereich von weniger als 5 m vom nächsten Schnittpunkt einander kreuzender Fahrbahnränder“; `abstandCm`: Abstand des nächsten Fahrzeugteils vom
    Schnittpunkt. `ja`: verboten (unter 500 cm), `nein` ab 500 cm (Wortlaut „weniger als“).
    * @key 10011336/p24/abs1/litd -/
def kreuzungsBereich (abstandCm : Nat) : Wertung := if abstandCm < 500 then ja else nein

/-- § 24 Abs 1 lit e: Haltestellenbereich „innerhalb von 15 m vor und nach den Haltestellentafeln, während der Betriebszeiten“. `abstandZurTafelCm`: Abstand zur Haltestellentafel.
    Außerhalb der Betriebszeiten `nein`; ab 15 m `nein`; genau 1500 cm `offen` („innerhalb von 15 m“ ordnet den Randpunkt nicht ausdrücklich zu).
    * @key 10011336/p24/abs1/lite -/
def haltestellenBereich (abstandZurTafelCm : Nat) (betriebszeit : Bool) : Wertung :=
  if !betriebszeit then nein
  else if abstandZurTafelCm < 1500 then ja else if abstandZurTafelCm = 1500 then offen else nein

/-- Befund (Schutzweg und Kreuzung): Grenze beidseitig; auf dem Schutzweg immer, davor nur ohne Lichtzeichen und unter 5 m; an der Kreuzung unter 5 m. -/
theorem schutzweg_grenze :
    schutzwegBereich (some 0) true = ja ∧ schutzwegBereich (some 499) false = ja ∧ schutzwegBereich (some 500) false = offen ∧
    schutzwegBereich (some 501) false = nein ∧ schutzwegBereich (some 499) true = nein ∧ schutzwegBereich none false = nein := by
  decide

theorem kreuzung_grenze :
    kreuzungsBereich 499 = ja ∧ kreuzungsBereich 500 = nein ∧ haltestellenBereich 1499 true = ja ∧ haltestellenBereich 1500 true = offen ∧
    haltestellenBereich 1501 true = nein ∧ haltestellenBereich 100 false = nein := by
  decide

/-- Beispiel (Abs 2a): 8 m (800 cm) von der Haltestellentafel in der Betriebszeit. Kurz zum Aussteigen halten: kein Verbot; halten und warten: verboten nach lit e; nicht entschieden: `offen`; parken: verboten, auch wenn dabei jemand aussteigt. -/
example :
    pruefe .halten { lageNur .abs1e (haltestellenBereich 800 true) with kurzAusEinsteigen := ja } = .keinVerbotNachAbs1Und3 ∧
    pruefe .halten { lageNur .abs1e (haltestellenBereich 800 true) with kurzAusEinsteigen := nein } = .verboten .abs1e ∧
    pruefe .halten { lageNur .abs1e (haltestellenBereich 800 true) with kurzAusEinsteigen := offen } = .offen ∧
    pruefe .parken { lageNur .abs1e (haltestellenBereich 800 true) with kurzAusEinsteigen := ja } = .verboten .abs1e ∧
    -- `lageNur` setzt beide Ausnahmen auf `nein`
    pruefe .halten (lageNur .abs1e (haltestellenBereich 800 true)) = .verboten .abs1e ∧ pruefe .halten (lageNur .abs1d (kreuzungsBereich 300)) = .verboten .abs1d ∧
    -- im verordneten Halteverbot (lit a) hilft Abs 2a nicht (VwGH 93/02/0071)
    pruefe .halten { lageNur .abs1a ja with kurzAusEinsteigen := ja } = .verboten .abs1a := by
  decide

/-- Ein Taxi, bei dem alle Voraussetzungen des § 23 Abs 3a feststehen (Beispiel). -/
def beispielTaxi : Abs3aLage :=
  { beguenstigtesFahrzeug := true, aufOderVorSchutzweg := nein, haltenIn50mMoeglich := nein, verkehrNichtBeeintraechtigt := ja, kurzAusEinsteigenlassen := ja }

/-- Beispiel (§ 23 Abs 3a): 3 m (300 cm) vom Schnittpunkt der Fahrbahnränder. Das Taxi darf kurz halten; parken darf es nicht; ein privater Pkw nicht; 3 m vor einem Schutzweg ohne Lichtzeichen greift die Ausnahme nicht; ist offen, ob in 50 m ein Platz ist, bleibt es `offen`. -/
example :
    pruefe .halten { lageNur .abs1d (kreuzungsBereich 300) with kurzAnhaltenAbs3a := abs3aAusnahme beispielTaxi } = .keinVerbotNachAbs1Und3 ∧
    pruefe .parken { lageNur .abs1d (kreuzungsBereich 300) with kurzAnhaltenAbs3a := abs3aAusnahme beispielTaxi } = .verboten .abs1d ∧
    pruefe .halten { lageNur .abs1d (kreuzungsBereich 300) with kurzAnhaltenAbs3a := abs3aAusnahme { beispielTaxi with beguenstigtesFahrzeug := false } } = .verboten .abs1d ∧
    pruefe .halten { lageNur .abs1d (kreuzungsBereich 300) with
      kurzAnhaltenAbs3a := abs3aAusnahme { beispielTaxi with aufOderVorSchutzweg := schutzwegBereich (some 300) false } } = .verboten .abs1d ∧
    pruefe .halten { lageNur .abs1d (kreuzungsBereich 300) with kurzAnhaltenAbs3a := abs3aAusnahme { beispielTaxi with haltenIn50mMoeglich := offen } } = .offen := by
  decide

/-! ## § 24 Abs 3 lit b und § 23 Abs 3: Haus- und Grundstückseinfahrt -/

/-- Wo steht das Fahrzeug im Verhältnis zur Einfahrt? -/
inductive EinfahrtLage where
  /-- Vor der Einfahrt. -/
  | vor
  /-- Auf dem gegenüberliegenden Fahrbahnrand (VwGH 86/18/0251: nicht „vor“ der Einfahrt). -/
  | gegenueber
  /-- Sonst (etwa seitlich daneben): das Modell entscheidet nicht. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Einfahrt und der Lenker. -/
structure Einfahrt where
  /-- Lage des Fahrzeugs. -/
  lage : EinfahrtLage
  /-- Äußere Merkmale einer benützbaren Einfahrt (Haustor, kein Randstein, abgeschrägter Gehsteig oder geringer Niveauunterschied; VwGH 2009/02/0305, 88/02/0012):
      Wertung des Aufrufers. -/
  aeussereMerkmale : Wertung := offen
  /-- Der Lenker ist der zur Benützung der Einfahrt allein Berechtigte (VwGH 90/02/0038). -/
  alleinBerechtigt : Bool
  /-- Der Einfahrtsberechtigte hat die Erlaubnis zum Parken erteilt (ohne Wirkung, VwGH 90/02/0038). -/
  erlaubnisDesBerechtigten : Bool
  deriving DecidableEq, Repr

/-- § 24 Abs 3 lit b: Wirkt das Parkverbot vor Haus- und Grundstückseinfahrten? `ja`: verboten. Für den allein Berechtigten und für das Parken gegenüber gilt lit b nicht; bei einem
    anderen Standort entscheidet das Modul nicht (`offen`); vor der Einfahrt entscheiden die äußeren Merkmale. Die Erlaubnis des Berechtigten und die Bewilligung der Einfahrt ändern nichts.
    * @key 10011336/p24/abs3/litb -/
def parkenVorEinfahrt (e : Einfahrt) : Wertung :=
  if e.alleinBerechtigt then nein
  else match e.lage with
    | .vor => e.aeussereMerkmale
    | .gegenueber => nein
    | .andere => offen

/-- § 23 Abs 1 beim Parken gegenüber der Einfahrt (VwGH 86/18/0251, Rechtssatz `.X03`): Der Tatbestand hängt davon ab, ob ein durchschnittlich ausgebildeter und geschickter
    Lenker „ohne komplizierte Lenkmanöver unter größerem Zeitaufwand“ wegfahren kann; „worunter freilich ein kurzes zwei bis dreimaliges Reversieren nicht zu verstehen sein wird“ (im Rechtssatz vorsichtig formuliert).
    Der Rechtssatz lässt zwei Lesarten zu: Behinderung, wenn eines der beiden Merkmale (komplizierte Lenkmanöver, größerer Zeitaufwand) vorliegt, oder erst, wenn beide zusammen vorliegen. Beide Lesarten ergeben dasselbe, wenn beide Merkmale `ja` oder beide `nein` sind;
    sonst entscheidet die Lesart, und das Ergebnis ist `offen`. `ja`: der Lenker der Einfahrt wird behindert.
    * @key 10011336/p23/abs1/satz1 -/
def behindertDurchGegenueber (komplizierteManoever groessererZeitaufwand : Wertung) : Wertung :=
  if und komplizierteManoever groessererZeitaufwand = oder komplizierteManoever groessererZeitaufwand
  then und komplizierteManoever groessererZeitaufwand else offen

/-- § 23 Abs 3: Wer vor einer Einfahrt hält, muss im Fahrzeug bleiben und beim Herannahen eines Fahrzeugs, dessen Lenker die Einfahrt benützen will, unverzüglich freimachen. `ja`: Pflicht
    verletzt (nicht im Fahrzeug, oder trotz Herannahens nicht unverzüglich freigemacht). `unverzueglich` ist Wertung.
    * @key 10011336/p23/abs3 -/
def haltenVorEinfahrtVerletzt (imFahrzeug herannahendMitEinfahrtswunsch : Bool) (unverzueglichFreigemacht : Wertung) : Wertung :=
  if !imFahrzeug then ja
  else if herannahendMitEinfahrtswunsch then nicht unverzueglichFreigemacht
  else nein

/-- Befund (Einfahrt): Vor einer äußerlich erkennbaren Einfahrt verboten; gegenüber nicht (Abs 3 lit b); der allein Berechtigte nicht; ohne Erkennbarkeit nicht; offen, wenn die Erkennbarkeit offen ist. -/
theorem einfahrt_beispiele :
    parkenVorEinfahrt { lage := .vor, aeussereMerkmale := ja, alleinBerechtigt := false, erlaubnisDesBerechtigten := false } = ja ∧
    parkenVorEinfahrt { lage := .vor, aeussereMerkmale := nein, alleinBerechtigt := false, erlaubnisDesBerechtigten := false } = nein ∧
    parkenVorEinfahrt { lage := .vor, aeussereMerkmale := offen, alleinBerechtigt := false, erlaubnisDesBerechtigten := false } = offen ∧
    parkenVorEinfahrt { lage := .gegenueber, aeussereMerkmale := ja, alleinBerechtigt := false, erlaubnisDesBerechtigten := false } = nein ∧
    parkenVorEinfahrt { lage := .vor, aeussereMerkmale := ja, alleinBerechtigt := true, erlaubnisDesBerechtigten := false } = nein ∧
    parkenVorEinfahrt { lage := .andere, aeussereMerkmale := ja, alleinBerechtigt := false, erlaubnisDesBerechtigten := false } = offen := by
  decide

/-- Hauptsatz (VwGH 90/02/0038 `.X02`): Die Erlaubnis des Einfahrtsberechtigten ändert das Ergebnis nicht. -/
theorem erlaubnis_aendert_nichts (e : Einfahrt) :
    parkenVorEinfahrt { e with erlaubnisDesBerechtigten := true } = parkenVorEinfahrt { e with erlaubnisDesBerechtigten := false } := by
  simp only [parkenVorEinfahrt]

/-- Hauptsatz (VwGH 2009/02/0305 `.X01`): Die Bewilligung der Einfahrt und ihre tatsächliche Benützung sind keine Eingaben; die Wertung der äußeren Merkmale entscheidet allein. Beispiel:
    ist sie `ja`, so verstößt das Parken vor ihr, wer nicht allein berechtigt ist. -/
theorem bewilligung_und_benuetzung_egal (e : Einfahrt) (h1 : e.lage = .vor) (h2 : e.alleinBerechtigt = false) :
    parkenVorEinfahrt e = e.aeussereMerkmale := by
  simp [parkenVorEinfahrt, h1, h2]

theorem halten_vor_einfahrt_beispiele :
    haltenVorEinfahrtVerletzt true false ja = nein ∧ haltenVorEinfahrtVerletzt false false ja = ja ∧
    haltenVorEinfahrtVerletzt true true ja = nein ∧ haltenVorEinfahrtVerletzt true true nein = ja ∧
    haltenVorEinfahrtVerletzt true true offen = offen ∧
    behindertDurchGegenueber nein nein = nein ∧ behindertDurchGegenueber ja ja = ja ∧ behindertDurchGegenueber ja nein = offen ∧
    behindertDurchGegenueber nein offen = offen ∧ behindertDurchGegenueber offen offen = offen := by
  decide

/-! ## Abs 3 lit d und e: Fahrstreifen für den fließenden Verkehr -/

/-- Die Fahrbahn, auf der geparkt wird, für Abs 3 lit d und e. -/
inductive Fahrbahn where
  /-- Fahrbahn mit Gegenverkehr (lit d: mindestens zwei Fahrstreifen müssen freibleiben). -/
  | gegenverkehr
  /-- Linke Seite einer Einbahnstraße (lit e: mindestens ein Fahrstreifen muss freibleiben). -/
  | einbahnLinks
  /-- Weder noch (zum Beispiel die rechte Seite einer Einbahnstraße): lit d und e treffen nicht zu. -/
  | andere
  deriving DecidableEq, Repr

/-- Abs 3 lit d: Parken auf Fahrbahnen mit Gegenverkehr ist verboten, wenn nicht mindestens zwei Fahrstreifen für den fließenden Verkehr freibleiben; Abs 3 lit e: auf der **linken Seite** von Einbahnstraßen, wenn nicht mindestens
    ein Fahrstreifen freibleibt. `ja`: das Verbot trifft zu (ein Zeichen nach Abs 2 bei lit d prüft `pruefe`). `nein`: es trifft nicht zu (auch auf der rechten Seite einer Einbahnstraße). `offen` bei unbekannter Zahl der freibleibenden Fahrstreifen.
    Das ist nur der Wortlaut, gerechnet mit der **Zahl** der Fahrstreifen; ob eine Breite in Zentimetern einen Fahrstreifen ergibt und welche Breite links zählt, sagt die Rechtsprechung (`zuWenigRestbreite`, `parkenLinksZuWenig`).
    * @key 10011336/p24/abs3/litd -/
def zuWenigFahrstreifen (f : Fahrbahn) (frei : Option Nat) : Wertung :=
  match f, frei with
  | .andere, _ => nein
  | _, none => offen
  | .gegenverkehr, some n => if n < 2 then ja else nein
  | .einbahnLinks, some n => if n < 1 then ja else nein

/-- Restbreite, bei der (gerader Verlauf) sicher zu wenig Fahrstreifen freibleiben: links in der Einbahnstraße bis 260 cm, denn es müssen »2,60 m samt zusätzlichem Sicherheitsabstand« frei bleiben (VwGH 2003/02/0240; bei genau
    260 cm bleibt kein Sicherheitsabstand); bei Gegenverkehr unter 500 cm (VwGH 1352/67, 88/03/0138: »mindestens 5 m«). -/
def restbreiteSicherZuWenig : Fahrbahn → Nat → Bool
  | .gegenverkehr, r => decide (r < 500)
  | .einbahnLinks, r => decide (r ≤ 260)
  | .andere, _ => false

/-- Abs 3 lit d und e mit der Restbreite in Zentimetern. `restbreiteReicht` (Wertung): Die Breite reicht samt Sicherheitsabstand für die nötigen Fahrstreifen; sie zählt nur oberhalb der sicheren Grenze. Bei nicht geradem Verlauf `offen` (die
    Rechtssätze gelten für den geraden). `ja`: das Verbot trifft zu. Für lit e ist die Restbreite neben einem rechts zulässigerweise abgestellten Fahrzeug gemeint; die berechnet `parkenLinksZuWenig`. -/
def zuWenigRestbreite (f : Fahrbahn) (geraderVerlauf : Bool) (restbreiteCm : Nat) (restbreiteReicht : Wertung) : Wertung :=
  match f with
  | .andere => nein
  | _ => if !geraderVerlauf then offen else if restbreiteSicherZuWenig f restbreiteCm then ja else nicht restbreiteReicht

/-- Parken am linken Fahrbahnrand einer Einbahnstraße (Abs 3 lit e), Breiten in Zentimetern. -/
structure EinbahnLinks where
  /-- Breite der Fahrbahn. -/
  fahrbahnCm : Nat
  /-- Breite, die das eigene Fahrzeug links beansprucht (samt Abstand zum Fahrbahnrand). -/
  eigenesCm : Nat
  /-- Breite, die ein rechts **zulässigerweise** abgestelltes Fahrzeug beansprucht, auch ein breiteres, das erst später kommt (VwGH 93/02/0042); nicht bloß das, was gerade dort steht. Kurze Strecken ohne Parken rechts, etwa eine Hauseinfahrt, zählen nicht
      (VwGH 85/02/0049). `some 0`: rechts darf nicht geparkt werden; `none`: nicht bekannt. -/
  rechtsZulaessigCm : Option Nat
  /-- Gerader Verlauf (auch kein »Zick-Zack-Kurs«, VwGH 85/02/0049). -/
  geraderVerlauf : Bool
  /-- Die verbleibende Breite reicht samt Sicherheitsabstand für einen Fahrstreifen. -/
  restbreiteReicht : Wertung := offen
  deriving DecidableEq, Repr

/-- Abs 3 lit e mit der Subsidiarität des Parkens links (VwGH 93/02/0042): Es zählt die Breite, die neben dem eigenen und einem rechts zulässigerweise abgestellten Fahrzeug bleibt. Ist die Breite rechts unbekannt, ist das Ergebnis `offen`, außer es ist
    schon ohne Fahrzeug rechts zu eng.
    * @key 10011336/p24/abs3/lite -/
def parkenLinksZuWenig (e : EinbahnLinks) : Wertung :=
  match e.rechtsZulaessigCm with
  | some b => zuWenigRestbreite .einbahnLinks e.geraderVerlauf (e.fahrbahnCm - e.eigenesCm - b) e.restbreiteReicht
  | none => zuWenigRestbreite .einbahnLinks e.geraderVerlauf (e.fahrbahnCm - e.eigenesCm) offen

/-- Befund (Zahl der Fahrstreifen, Wortlaut): Gegenverkehr braucht zwei, die linke Seite einer Einbahnstraße einen; auf der rechten Seite einer Einbahnstraße gelten lit d und e nicht. -/
theorem fahrstreifen_grenze :
    zuWenigFahrstreifen .gegenverkehr (some 1) = ja ∧ zuWenigFahrstreifen .gegenverkehr (some 2) = nein ∧
    zuWenigFahrstreifen .einbahnLinks (some 0) = ja ∧ zuWenigFahrstreifen .einbahnLinks (some 1) = nein ∧ zuWenigFahrstreifen .gegenverkehr none = offen ∧
    zuWenigFahrstreifen .andere (some 0) = nein ∧ zuWenigFahrstreifen .andere none = nein := by
  decide

/-- Befund (Restbreite, Rechtsprechung): Grenze beidseitig: links in der Einbahnstraße 260 cm sicher zu wenig, 261 cm nach der Wertung; bei Gegenverkehr 499 cm sicher zu wenig, 500 cm nach der Wertung. Die früher im Modell genügenden 250 cm reichen links nicht (VwGH 2003/02/0240). -/
theorem restbreite_grenze :
    zuWenigRestbreite .einbahnLinks true 240 ja = ja ∧ zuWenigRestbreite .einbahnLinks true 250 ja = ja ∧ zuWenigRestbreite .einbahnLinks true 260 ja = ja ∧
    zuWenigRestbreite .einbahnLinks true 261 ja = nein ∧ zuWenigRestbreite .einbahnLinks true 261 nein = ja ∧ zuWenigRestbreite .einbahnLinks true 261 offen = offen ∧
    zuWenigRestbreite .gegenverkehr true 499 ja = ja ∧ zuWenigRestbreite .gegenverkehr true 500 ja = nein ∧ zuWenigRestbreite .gegenverkehr true 500 offen = offen ∧
    zuWenigRestbreite .einbahnLinks false 240 ja = offen ∧ zuWenigRestbreite .andere true 100 offen = nein := by
  decide

/-- Rechtsprechungssatz (VwGH 93/02/0042, Subsidiarität): Es genügt nicht, dass jetzt genug frei ist. Fahrbahn 5,90 m wie im entschiedenen Fall (so im Entscheidungstext, `JWT_1993020042_19930630X00`, nicht im Rechtssatz); die Fahrzeugbreiten (links 1,70 m, rechts ein Pkw mit 1,60 m oder ein Lkw mit 2,50 m) sind angenommen. Darf rechts niemand stehen (4,20 m frei)
    und reicht das, trifft lit e nicht zu; darf rechts ein Lkw stehen (1,70 m frei), ist das Parken links verboten, auch wenn er noch nicht da ist. Schon neben dem Pkw (2,60 m frei) ist es seit VwGH 2003/02/0240 zu eng. Unbekannt, was rechts stehen darf: `offen`. -/
theorem rechts_frei_genuegt_nicht :
    let e : EinbahnLinks := { fahrbahnCm := 590, eigenesCm := 170, rechtsZulaessigCm := some 0, geraderVerlauf := true, restbreiteReicht := ja }
    parkenLinksZuWenig e = nein ∧ parkenLinksZuWenig { e with rechtsZulaessigCm := some 160 } = ja ∧
    parkenLinksZuWenig { e with rechtsZulaessigCm := some 250 } = ja ∧ parkenLinksZuWenig { e with rechtsZulaessigCm := none } = offen ∧
    -- 4,30 m Fahrbahn: schon ohne Fahrzeug rechts bleiben nur 2,60 m
    parkenLinksZuWenig { e with fahrbahnCm := 430, rechtsZulaessigCm := none } = ja := by
  decide

/-! ## § 23 Abs 1 und 2: Hineinragen, Gehsteig -/

/-- Art der Verkehrsfläche, in die Fahrzeugteile hineinragen (§ 23 Abs 1 Satz 2). -/
inductive Flaeche where
  | fussgaenger
  | fahrrad
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Satz 2 bis 4: Hineinragen von Fahrzeugteilen auf eine Verkehrsfläche. Auf Flächen des Fahrradverkehrs verboten (keine Ausnahme). Auf Flächen des Fußgängerverkehrs ausgenommen:
    geringfügiges Ausmaß (Wertung) oder Ladetätigkeit bis 10 Minuten (600 Sekunden); „in jedem Fall“ muss der freibleibende Querschnitt mindestens 1,5 m (150 cm) betragen. `ja`: ausgenommen, das Hineinragen ist nach Satz 2 nicht verboten (andere Verbote, etwa nach § 24, bleiben ungeprüft); `nein`: verboten; `offen`: hängt an der Wertung.
    * @key 10011336/p23/abs1/satz2
    * @key 10011336/p23/abs1/satz3
    * @key 10011336/p23/abs1/satz4 -/
def hineinragenErlaubt (f : Flaeche) (geringfuegig : Wertung) (ladetaetigkeitSekunden : Option Nat) (freierQuerschnittCm : Nat) : Wertung :=
  match f with
  | .fahrrad => nein
  | .fussgaenger =>
      if freierQuerschnittCm < 150 then nein
      else oder geringfuegig (ofBool (match ladetaetigkeitSekunden with | none => false | some s => s ≤ 600))

/-- Befund (Hineinragen): Grenze beidseitig: 149 cm Querschnitt verboten, 150 erlaubt (bei Ausnahme); Ladetätigkeit 600 Sekunden erlaubt, 601 nicht; Fahrradflächen nie. -/
theorem hineinragen_grenze :
    hineinragenErlaubt .fussgaenger ja none 150 = ja ∧ hineinragenErlaubt .fussgaenger ja none 149 = nein ∧
    hineinragenErlaubt .fussgaenger nein (some 600) 150 = ja ∧ hineinragenErlaubt .fussgaenger nein (some 601) 150 = nein ∧
    hineinragenErlaubt .fussgaenger nein none 300 = nein ∧ hineinragenErlaubt .fussgaenger offen none 150 = offen ∧
    hineinragenErlaubt .fahrrad ja (some 60) 400 = nein := by
  decide

/-- Ergebnis für das Aufstellen auf dem Gehsteig. -/
inductive GehsteigErgebnis where
  /-- § 8 Abs 4 Satz 1 verbietet die Benützung des Gehsteigs mit Fahrzeugen; keine Bodenmarkierung sieht das Aufstellen vor. -/
  | verbotenAbs8Abs4
  /-- § 23 Abs 2 Satz 4: Eine Bodenmarkierung sieht es vor, aber das Gesamtgewicht beträgt mehr als 3 500 kg. -/
  | verbotenGewicht
  /-- **Lesart:** Eine Bodenmarkierung sieht es vor, das Fahrzeug wiegt höchstens 3 500 kg: nach § 23 Abs 2 Satz 4 zulässig; andere Verbote bleiben zu prüfen. -/
  | zulaessigNachAbs2Satz4
  /-- Nicht entschieden, ob eine Bodenmarkierung das Aufstellen vorsieht. -/
  | offen
  deriving DecidableEq, Repr

/-- Aufstellen auf dem Gehsteig (§ 8 Abs 4, § 23 Abs 2 Satz 4): ohne Bodenmarkierung verboten; mit Bodenmarkierung nur bis 3 500 kg Gesamtgewicht (Wortlaut) und dann als Lesart zulässig (siehe Spannung).
    * @key 10011336/p23/abs2/satz4 -/
def gehsteigAufstellen (bodenmarkierungSiehtVor : Wertung) (gesamtgewichtKg : Nat) : GehsteigErgebnis :=
  match bodenmarkierungSiehtVor with
  | .nein => .verbotenAbs8Abs4
  | .offen => .offen
  | .ja => if gesamtgewichtKg ≤ 3500 then .zulaessigNachAbs2Satz4 else .verbotenGewicht

/-- Befund (Gehsteig): Ohne Bodenmarkierung verboten; mit Markierung bis 3 500 kg zulässig (Lesart), ab 3 501 kg verboten; offene Markierung bleibt offen. -/
theorem gehsteig_beispiele :
    gehsteigAufstellen nein 1500 = .verbotenAbs8Abs4 ∧ gehsteigAufstellen ja 3500 = .zulaessigNachAbs2Satz4 ∧ gehsteigAufstellen ja 3501 = .verbotenGewicht ∧
    gehsteigAufstellen offen 1500 = .offen := by
  decide

/-- § 23 Abs 2 Satz 1: Außerhalb von Parkplätzen am Fahrbahnrand und parallel dazu, sofern sich aus Bodenmarkierungen oder Straßenverkehrszeichen nichts anderes ergibt. `aufParkplatz` und `zeichenAnders` sind Wertungen. `ja`: Satz 1 steht dem Aufstellen nicht entgegen
    (auf einem Parkplatz, oder ein Zeichen ordnet etwas anderes an, oder am Rand und parallel); `nein`: Satz 1 ist verletzt (nicht auf einem Parkplatz, kein anderslautendes Zeichen, nicht am Rand und parallel).
    * @key 10011336/p23/abs2/satz1 -/
def abs2Satz1Erfuellt (aufParkplatz zeichenAnders : Wertung) (amRandUndParallel : Bool) : Wertung :=
  oder aufParkplatz (oder zeichenAnders (ofBool amRandUndParallel))

/-- Befund (Abs 2 Satz 1): Verletzt nur, wenn alle drei Wege fehlen: nicht auf einem Parkplatz, kein anderslautendes Zeichen und nicht am Rand und parallel; ein offener Parkplatz-Begriff bleibt offen, solange nicht ein anderer Weg offen steht. -/
theorem abs2_satz1_beispiele :
    abs2Satz1Erfuellt nein nein false = nein ∧ abs2Satz1Erfuellt nein nein true = ja ∧ abs2Satz1Erfuellt ja nein false = ja ∧ abs2Satz1Erfuellt nein ja false = ja ∧
    abs2Satz1Erfuellt offen nein false = offen ∧ abs2Satz1Erfuellt offen nein true = ja := by
  decide

/-! ## § 24 Abs 5: Arzt im Dienst -/

/-- § 24 Abs 5 Satz 1 und 2: Ein zur selbständigen Berufsausübung berechtigter Arzt darf auf einer Stelle mit Halte- oder Parkverbot abstellen, wenn er bei einer Fahrt zur ärztlichen Hilfe (konkreter Fall, VwGH 89/17/0124; nicht notwendig dringend, VwGH 89/18/0134)
    sein selbst gelenktes Fahrzeug für die Dauer der Hilfeleistung abstellt, in der unmittelbaren Nähe kein Platz frei ist (`keinPlatzInNaehe`, Wertung) und die Sicherheit des Verkehrs nicht beeinträchtigt wird (`sicherheitNichtBeeintraechtigt`, Wertung). Die Tafel „Arzt im Dienst“ mit Amtssiegel verlangt Satz 2 „während
    einer solchen Aufstellung“; **Lesart**: Ob ihr Fehlen die Ausnahme nach Satz 1 entfallen lässt, sagt der Wortlaut nicht; fehlt die Tafel, ist das Ergebnis höchstens `offen`. `ja`: Ausnahme greift; `nein`: sie greift sicher nicht; `offen`: nicht entschieden.
    * @key 10011336/p24/abs5/satz1
    * @key 10011336/p24/abs5/satz2 -/
def arztAusnahme (berechtigterArzt fahrtZurHilfe selbstGelenkt tafel : Bool) (keinPlatzInNaehe sicherheitNichtBeeintraechtigt : Wertung) : Wertung :=
  und (ofBool (berechtigterArzt && fahrtZurHilfe && selbstGelenkt)) (und (und keinPlatzInNaehe sicherheitNichtBeeintraechtigt) (if tafel then ja else offen))

/-- Befund (Arzt): Nur bei allen Voraussetzungen `ja`; ohne Tafel `offen` (Lesart), außer eine andere Voraussetzung fehlt sicher (dann `nein`); Sicherheit offen ergibt `offen`. -/
theorem arzt_beispiele :
    arztAusnahme true true true true ja ja = ja ∧ arztAusnahme true true true false ja ja = offen ∧ arztAusnahme true true true false ja nein = nein ∧
    arztAusnahme true true true true ja nein = nein ∧ arztAusnahme true true true true ja offen = offen ∧ arztAusnahme false true true true ja ja = nein := by
  decide

/-- Nicht-Leerheit: Hauptsatz `keinVerbot_alle_nein` hat Beispiele, die seine Annahme erfüllen (jedes Verbot `nein`, Parken) und solche mit offenem Verbot. -/
theorem nicht_leer :
    pruefe .parken (lageNur .abs1c nein) = .keinVerbotNachAbs1Und3 ∧ pruefe .parken (lageNur .abs3b offen) = .offen ∧
    pruefe .halten (lageNur .abs3b offen) = .keinVerbotNachAbs1Und3 := by
  decide

end AustrianLawLean.StVO.HaltenParken
