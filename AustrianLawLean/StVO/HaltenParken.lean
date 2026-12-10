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

**§ 24 StVO (Halte- und Parkverbote).**
* **Abs 1 (Halten und Parken verboten),** Auszug: „c) auf Schutzwegen und Radfahrerüberfahrten und, wenn deren Benützung nicht durch Lichtzeichen geregelt ist, 5 m vor dem Schutzweg
  oder der Radfahrerüberfahrt aus der Sicht des ankommenden Verkehrs, d) unbeschadet der Regelung des § 23 Abs. 3a im Bereich von weniger als 5 m vom nächsten Schnittpunkt
  einander kreuzender Fahrbahnränder, e) im Haltestellenbereich eines Massenbeförderungsmittels, das ist - sofern sich aus Bodenmarkierungen nichts anderes ergibt - der Bereich
  innerhalb von 15 m vor und nach den Haltestellentafeln, während der Betriebszeiten des Massenbeförderungsmittels“; „o) wenn Fußgänger, insbesondere auch Personen mit Kinderwagen oder
  Behinderte mit Rollstuhl, an der Benützung eines Gehsteiges, eines Gehweges oder eines Geh- und Radweges erheblich behindert sind“. Die übrigen Buchstaben (a, b, f bis n, p)
  sind Verbote im Bereich bestimmter Zeichen, Stellen und Lagen (Vorschriftszeichen, enge Stellen, Brücken, Hauptfahrbahnen, Nebel, Fußgängerzonen, Radwege, Sperrflächen, gelbe Linien); das Modul
  führt jedes als `Verbot` und lässt den Aufrufer entscheiden, ob es zutrifft.
* **Abs 2:** „Die in Abs. 1 lit. b bis n und Abs. 3 lit. d angeführten Verbote gelten nicht, wenn sich aus Straßenverkehrszeichen oder Bodenmarkierungen etwas anderes ergibt.“
* **Abs 2a:** „Im Bereich des im Abs. 1 lit. e genannten Halteverbotes sowie im Bereich einer Ladezone (§ 43 Abs. 1 lit. c) oder eines Taxistandplatzes (§ 96 Abs. 4) darf zum Aus-
  oder Einsteigen kurz gehalten werden.“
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

Abgefragt mit `ris.py judikatur` am 10. Dezember 2026: VwGH „StVO 1960 §24“ mit den Suchworten „Grundstückseinfahrt“ (37 Treffer, 20 gelesen), „Gehsteig“ (29 Treffer, 20 gelesen), „Schutzweg“ (6, alle gelesen), „abgestellt Lenker“
(6, alle gelesen), „StVO 1960 §24 Abs5“ (5, alle gelesen); VwGH „StVO 1960 §25“ (109 Treffer, 100 gelesen; für `StVO.Kurzparkzone`); OGH „StVO 1960 §24“ (1 Treffer), „§ 23“ (1 Treffer), VwGH „StVO 1960 §23“ (237 Treffer, nicht gelesen). Wörtlich gelesen:

* **Haus- und Grundstückseinfahrt: äußere Merkmale, Benützbarkeit (VwGH 2009/02/0305, 11. 9. 2013, `ECLI:AT:VWGH:2013:2009020305.X01`, Dokumentnummer `JWR_2009020305_20130911X01`):** „Für die Beurteilung der
  Frage, ob eine Haus- oder Grundstückseinfahrt iSd § 24 Abs. 3 lit. b StVO 1960 vorliegt, kommt es ausschließlich auf die äußeren Merkmale, nicht aber darauf an, ob für diese Einfahrt die nach anderen
  gesetzlichen Bestimmungen (etwa nach der Bauordnung) gegebenenfalls erforderlichen Bewilligungen erteilt wurden und ob die Einfahrt "auch tatsächlich" als solche benützt wird. Vielmehr kommt es nur darauf an, ob
  die Einfahrt überhaupt "benützbar" ist“ (Parameter `Einfahrt.aeussereMerkmale`; die Bewilligung und die tatsächliche Benützung spielen im Modell keine Rolle, `bewilligung_und_benuetzung_egal`).
* **Abschrägung ist nicht unerlässlich (VwGH 2009/02/0305, `ECLI:AT:VWGH:2013:2009020305.X02`, Dokumentnummer `JWR_2009020305_20130911X02`):** „Der VwGH hat zum Begriff der Haus- und Grundstückseinfahrt festgestellt, dass die
  Abschrägung des Gehsteiges kein unerlässliches Erfordernis ist, wenn der Niveauunterschied zwischen Gehsteig und Fahrbahn gering ist (vgl. E 27. Mai 1983, 81/02/0195).“ Und VwGH 88/02/0012 (`ECLI:AT:VWGH:1988:1988020012.X02`, Dokumentnummer
  `JWR_1988020012_19880928X02`): „Bei der Beurteilung der Frage, ob es sich um eine Hauseinfahrt handelt, kommt es nur auf äußere Merkmale (Haustor, kein Randstein, abgeschrägter Gehsteig) an und nicht darauf, ob die Einfahrt auch
  tatsächlich als solche benütz wird.“ (Die Schreibweise „benütz“ steht so im RIS. Das sind die Merkmale, die der Aufrufer in der Wertung `aeussereMerkmale` entscheidet.)
* **Benützbarkeit nicht an ein Ausmaß gebunden (VwGH 2002/02/0308, 7. 8. 2003, `ECLI:AT:VWGH:2003:2002020308.X04`, Dokumentnummer `JWR_2002020308_20030807X04`):** „Die "Benützbarkeit" iSd § 24 Abs 3 lit b StVO 1960 muss nicht für
  Fahrzeuge bestimmten Ausmaßes, insbesondere bestimmter Breite, gegeben sein; vielmehr kann diese Benützbarkeit etwa auch nur für schmale Fahrzeuge gegeben sein, sodass auch dann vom Vorliegen einer "Haus- und
  Grundstückseinfahrt" iSd § 24 Abs. 3 lit. b StVO 1960 auszugehen ist.“
* **Der allein Berechtigte (VwGH 90/02/0038, 29. 8. 1990, `ECLI:AT:VWGH:1990:1990020038.X01`, Dokumentnummer `JWR_1990020038_19900829X01`):** „§ 24 Abs 3 lit b StVO hat nur für den zur Benützung einer Hauseinfahrt oder
  Grundstückseinfahrt allein Berechtigten keine Geltung (Hinweis E 12.5.1964, 2261/63).“ **Die Erlaubnis Dritter (`ECLI:AT:VWGH:1990:1990020038.X02`, Dokumentnummer `JWR_1990020038_19900829X02`):** „Durch die einem Dritten gewährte
  Erlaubnis des Einfahrtsberechtigten, vor dessen Hauseinfahrt bzw Grundstückseinfahrt parken zu dürfen, kann die Strafbarkeit der Übertretung dieses Verbotes nicht aufgehoben werden (Hinweis E 25.3.1969, 119/65).“
  (`erlaubnis_aendert_nichts`; ebenso VwGH 91/03/0233, `ECLI:AT:VWGH:1992:1991030233.X02`.)
* **„Vor“ der Einfahrt, nicht gegenüber (VwGH 86/18/0251, 13. 2. 1987, `ECLI:AT:VWGH:1987:1986180251.X01`, Dokumentnummer `JWR_1986180251_19870213X01`):** „Ein Parken auf dem gegenüberliegenden Fahrbahnrand lässt sich nach dem Wortsinne des
  § 24 Abs 3 lit b StVO 1960 nicht mit dem Parken VOR einer Haus- und Grundstückseinfahrt gleichstellen.“ **Dann aber § 23 Abs 1 (`ECLI:AT:VWGH:1987:1986180251.X03`, Dokumentnummer `JWR_1986180251_19870213X03`):** „Bei der Beurteilung
  der Frage, ob durch das Abstellen eines Fahrzeuges an dem einer Haus- oder Grundstückseinfahrt gegenüberliegenden Fahrbahnrand der Tatbestand des § 23 Abs 1 StVO erfüllt ist, wird darauf abzustellen sein, ob ein
  durchschnittlich ausgebildeter und geschickter Fahrzeuglenker ohne komplizierte Lenkmanöver unter größerem Zeitaufwand - worunter freilich ein kurzes zwei bis dreimaliges Reversieren nicht zu verstehen sein wird -
  seine Fahrt fortsetzen kann.“ (`behindertDurchGegenueber`.)
* **Begriff auch bei Abs 3 (VwGH 97/02/0488, 25. 11. 1997, `ECLI:AT:VWGH:1997:1997020488.X01`, Dokumentnummer `JWR_1997020488_19971125X01`):** „Für die Auslegung des Begriffes der Hauseinfahrt oder (und) Grundstückseinfahrt iSd § 23
  Abs 3 StVO ist die Judikatur zu § 24 Abs 3 lit b StVO (wonach das Parken vor Hauseinfahrten und Grundstückseinfahrten verboten ist) heranziehbar.“
* **Schutzweg: ragt das Fahrzeug hinein (VwGH 86/02/0056, 3. 7. 1986, `ECLI:AT:VWGH:1986:1986020056.X01`, Dokumentnummer `JWR_1986020056_19860703X01`):** „Eine Übertretung des § 24 Abs 1 lit c StVO liegt nicht nur dann vor, wenn die Räder des Fahrzeuges auf dem
  Schutzweg stehen, sondern auch dann, wenn das Fahrzeug auf den Schutzweg ragt, sodass den Fußgängern nicht mehr die volle Breite des Schutzweges zur Verfügung steht.“ **Fünf Meter ohne Toleranz (VwGH 87/02/0056, 9. 7. 1987,
  `ECLI:AT:VWGH:1987:1987020056.X03`, Dokumentnummer `JWR_1987020056_19870709X03`):** „Es ist nicht entscheidend, wie weit das Fzg vom Schutzweg entfernt gestanden ist, sofern ein Teil desselben in den 5-Meter-Bereich hineinragte (keine Toleranz).“ (`schutzwegBereich`.)
* **Zwei Tatbestände in lit c (VwGH 83/02/0474, 15. 6. 1984, `ECLI:AT:VWGH:1984:1983020474.X01`, Dokumentnummer `JWR_1983020474_19840615X01`):** „§ 24 Abs 1 lit c StVO enthält zwei verschiedene Tatbestände; daher ist der alternative Vorwurf im
  Beschulidgten-Ladungsbescheid (Verfolgungshandlung), das Fahrzeug "auf, bzw unmittelbar vor einem Schutzweg abgestellt zu haben", nicht unzulässig.“ (Die Schreibweise „Beschulidgten“ steht so im RIS.)
* **Gehsteig, zwei Räder (VwGH 87/18/0029, 2. 4. 1987, `ECLI:AT:VWGH:1987:1987180029.X02`, Dokumentnummer `JWR_1987180029_19870402X02`):** „Das Abstellen eines Fahrzeuges in einem beschilderten Halteverbot mit zwei Rädern auf dem Gehsteig verstößt gegen
  § 24 Abs 1 lit a StVO 1960 und § 8 Abs 4 leg cit, weshalb der Beschuldigte zu Recht in Anwendung des § 22 VStG 1950 zweier Verwaltungsübertretungen schuldig erkannt und über ihn zwei Strafen verhängt wurden.“ Ebenso VwGH 95/03/0149
  (`ECLI:AT:VWGH:1995:1995030149.X02`, Dokumentnummer `JWR_1995030149_19951108X02`): „Das Abstellen eines Fahrzeuges in einem beschilderten Halteverbot mit zwei Rädern auf dem Gehsteig verstößt zwar gegen § 8 Abs 4 StVO, doch steht in einem
  solchen Fall der Annahme weiterer, durch die teilweise Abstellung des Fahrzeuges auch auf der Fahrbahn begangener Verstöße gegen straßenpolizeiliche Vorschriften nichts entgegen“ (`gehsteigAufstellen`).
* **Mindestbreite eines Fahrstreifens (VwGH 93/02/0042, 30. 6. 1993, `ECLI:AT:VWGH:1993:1993020042.X04`, Dokumentnummer `JWR_1993020042_19930630X04`; ebenso VwGH 2003/02/0240, `ECLI:AT:VWGH:2003:2003020240.X02`):** „Nach der stRsp des VwGH ist die
  Mindestbreite eines Fahrstreifens bei geradem Straßenverlauf mit 2,50 m anzunehmen.“ (`freibleibendeFahrstreifen`: 2,50 m je Fahrstreifen nur bei geradem Verlauf; beim kurvigen Verlauf gibt der Rechtssatz nichts her, das Modell liefert `none`.)
* **Arzt im Dienst (VwGH 89/17/0124, 21. 12. 1990, `ECLI:AT:VWGH:1990:1989170124.X02`, Dokumentnummer `JWR_1989170124_19901221X02`):** „Bei einer Fahrt zur Leistung ärztlicher Hilfe muß es sich um einen konkreten Fall der ärztlichen Hilfeleistung handeln.“ Und VwGH 89/18/0134 (19. 3. 1990, `ECLI:AT:VWGH:1990:1989180134.X02`, Dokumentnummer `JWR_1989180134_19900319X02`): „§ 24 Abs 5 StVO setzt nicht voraus, daß es sich um eine dringende Leistung ärztlicher Hilfe handelt.“ (`arztAusnahme`: `fahrtZurHilfe` meint einen konkreten Fall; Dringlichkeit ist keine Voraussetzung.) Zur Tafel nach Satz 2 wurde kein Rechtssatz gefunden (VwGH „StVO 1960 §24 Abs5“, 5 Treffer, alle gelesen).
* **Parkplatz (OGH RS0075113, `ECLI:AT:OGH0002:1968:RS0075113`):** „Als Parkplatz ist eine Verkehrsfläche anzusehen, die im Sinn der Bestimmungen der StVO für das Parken bestimmt und auf der das Parken zufolge ausdrücklicher behördlicher
  Anordnung erlaubt ist (VwGH vom 29.05.1963, Z 1832/62).“ (Für „außerhalb von Parkplätzen“ in § 23 Abs 2; das Modell führt es als Wertung `aufParkplatz`.)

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
* **Fahrstreifenbreite 2,50 m (`fahrstreifen_grenze`):** Bei geradem Straßenverlauf bleiben aus 499 cm Restbreite ein, aus 500 cm zwei Fahrstreifen frei; 249 cm ergeben keinen. Nach Abs 3 lit d (Gegenverkehr) ist Parken verboten, wenn weniger als zwei Fahrstreifen freibleiben.
* **Gehsteig und Fußgängerflächen (`gehsteig_beispiele`, `hineinragen_grenze`):** Ohne Bodenmarkierung ist das Aufstellen auf dem Gehsteig verboten; mit Bodenmarkierung und mehr als 3 500 kg ebenfalls (3 501 kg verboten, 3 500 kg nicht nach Satz 4); das Hineinragen auf Verkehrsflächen des Fußgängerverkehrs
  ist nur geringfügig oder für Ladetätigkeiten bis 10 Minuten ausgenommen (nicht verboten), und der freibleibende Querschnitt muss mindestens 1,5 m betragen (149 cm: verboten; 150 cm: erlaubt); für den Fahrradverkehr gibt es keine Ausnahme.
* **Arzt im Dienst (`arzt_beispiele`):** Die Ausnahme des Abs 5 greift nur für einen berechtigten Arzt auf der Fahrt zu einem konkreten Fall der Hilfeleistung, der selbst fährt, wenn in der Nähe kein Platz frei ist und die Sicherheit nicht leidet (VwGH 89/17/0124); dringend muss die Hilfe nicht sein (VwGH 89/18/0134). Fehlt die Tafel, bleibt das Ergebnis offen (Lesart, siehe Annahme 6).

**Annahmen:** (1) Jedes `Verbot` ist eine Eingabe in `Lage.trifft`; Voreinstellung `offen`. Der Aufrufer entscheidet, ob ein Zeichen, eine Zone oder ein Hindernis das Verbot auslöst und berücksichtigt dabei die Ziffern und Ausnahmen innerhalb des Buchstabens (zum Beispiel
Abs 1 lit i Z 1 bis 4 für Fußgängerzonen), die das Modul nicht einzeln abbildet. (2) Abs 2 („Straßenverkehrszeichen oder Bodenmarkierungen“) wirkt über `zeichenAnders` für lit b bis n und Abs 3 lit d; Voreinstellung `offen`. (3) „Unverzüglich“ in § 23 Abs 3 ist eine
Wertung des Aufrufers (`unverzueglichFreigemacht`). (4) Abstände sind in Zentimeter angegeben, gemessen am nächsten Fahrzeugteil; die 2,50-m-Regel gilt nur bei geradem Verlauf. (5) Die Wertungen `keinPlatzInNaehe` und `sicherheitNichtBeeintraechtigt` (Abs 5) sowie `geringfuegig` (§ 23 Abs 1) entscheidet der Aufrufer. (6) Lesart (Abs 5): Die Tafel „Arzt im Dienst“ verlangt Satz 2 „während einer solchen Aufstellung“; ob ihr Fehlen die Ausnahme nach Satz 1 entfallen lässt, sagt der Wortlaut nicht (kein Rechtssatz gefunden): fehlt die Tafel, ist das Ergebnis `offen`.

## Nicht modelliert

* Die Vorschriftszeichen und ihre Verordnungen (§ 52 Z 13a bis 13c, § 43), das Abschleppen (§ 89a), die Strafen (siehe `StVO.Strafen`), die Anzeige und das Verfahren, das Verschulden und die Haftung.
* § 24: Abs 2a (kurzes Halten zum Aus- oder Einsteigen im Haltestellenbereich, bei Ladezonen und Taxistandplätzen), Abs 5a bis 5c (Hauskrankenpflege, Feuerwehrkommandanten, Hebammen), Abs 6 (Eisenbahnübergänge: eisenbahnrechtlich), Abs 7 und 8 (Werbefahrzeuge, Bewilligung nach Abs 3 lit f), Abs 3 lit f und i (nächtliche
  Lkw und Omnibusse); die Ausnahme des § 23 Abs 3a (kurzes Anhalten von Taxis, Mietwagen und Krankentransporten) ändert die Verbote des Abs 1 lit d nicht im Modell (der Aufrufer entscheidet über `trifft`).
* § 23: Abs 2 Satz 2 und 3 (parallel zum Radfahrstreifen, platzsparend für einspurige Fahrzeuge), Abs 2a (Wohnstraßen und Begegnungszonen: Parken nur an gekennzeichneten Stellen), Abs 3a, 4, 5 und 6 (Taxi, Türen, Sichern, Fuhrwerke) und der Parkplatz-Begriff über die Wertung hinaus.
* Das Parken auf Autobahnen und Autostraßen (§§ 46 und 47, hier `anderweitigGeregelt`), die Abgabepflicht und Kurzparkzonen (`StVO.Kurzparkzone`), das Behindertenparken und die Ausnahmen für Ausweisinhaber (§ 29b, nicht abgefragt).

Keine Rechtsauskunft. Siehe README.
-/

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
    zehn Minuten (600 Sekunden) oder während einer Ladetätigkeit ist es Halten, sonst Parken. -/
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

/-- Abs 1 lit a bis p. -/
def verbote1 : List Verbot :=
  [.abs1a, .abs1b, .abs1c, .abs1d, .abs1e, .abs1f, .abs1g, .abs1h, .abs1i, .abs1j, .abs1k, .abs1l, .abs1m, .abs1n, .abs1o, .abs1p]

/-- Abs 3 lit a bis i. -/
def verbote3 : List Verbot :=
  [.abs3a, .abs3b, .abs3c, .abs3d, .abs3e, .abs3f, .abs3g, .abs3h, .abs3i]

/-- Abs 2: Die Verbote Abs 1 lit b bis n und Abs 3 lit d gelten nicht, wenn sich aus Straßenverkehrszeichen oder Bodenmarkierungen etwas
    anderes ergibt. Die übrigen (Abs 1 lit a, o, p; Abs 3 lit a, b, c, e bis i) sind davon nicht betroffen. -/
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
  /-- Abs 4: Autobahn oder Autostraße (dort gelten §§ 46 und 47). -/
  autobahnOderAutostrasse : Bool

/-- Das Verbot wirkt, wenn sein Tatbestand zutrifft und (bei Verboten nach Abs 2) kein Zeichen etwas anderes ergibt. `ja`: wirkt;
    `nein`: wirkt nicht; `offen`: nicht entschieden. -/
def verbotWirkt (l : Lage) (v : Verbot) : Wertung :=
  if v.zeichenAusnahmefaehig then und (l.trifft v) (nicht (l.zeichenAnders v)) else l.trifft v

/-- Das Ergebnis der Prüfung. `keinVerbotNachAbs1Und3` heißt **nicht** „darf aufgestellt werden“: Es sagt nur, dass kein Verbot der Abs 1 und 3 wirkt. -/
inductive Ergebnis where
  /-- Dieses Verbot wirkt (das erste in der Reihenfolge des Gesetzes). -/
  | verboten (v : Verbot)
  /-- Jedes Verbot der Abs 1 (bei Parken auch Abs 3) wirkt nicht; § 23, Zeichen und andere Vorschriften sind ungeprüft. -/
  | keinVerbotNachAbs1Und3
  /-- Abs 4: Autobahn oder Autostraße; es gelten §§ 46 und 47 (nicht modelliert). -/
  | anderweitigGeregelt
  /-- Erzwungenes Anhalten ist weder Halten noch Parken; die Verbote des § 24 greifen nicht. -/
  | keinHaltenOderParken
  /-- Nicht entschieden: eine Wertung ist offen und kein Verbot wirkt. -/
  | offen
  deriving DecidableEq, Repr

/-- Das erste Verbot der Liste, das wirkt (`ja`). -/
def erstesJa (l : Lage) : List Verbot → Option Verbot
  | [] => none
  | v :: vs => if verbotWirkt l v = ja then some v else erstesJa l vs

/-- Alle Verbote der Liste wirken sicher nicht (`nein`). -/
def alleNein (l : Lage) : List Verbot → Bool
  | [] => true
  | v :: vs => decide (verbotWirkt l v = nein) && alleNein l vs

/-- Prüfung einer Liste von Verboten: ein wirkendes Verbot gewinnt; sonst „kein Verbot“ nur, wenn alle `nein` sind; sonst `offen`. -/
def pruefeListe (l : Lage) (vs : List Verbot) : Ergebnis :=
  match erstesJa l vs with
  | some v => .verboten v
  | none => if alleNein l vs then .keinVerbotNachAbs1Und3 else .offen

/-- Die Verbote für Halten (nur Abs 1) und Parken (Abs 1 und 3). -/
def verboteFuer : Art → List Verbot
  | .halten => verbote1
  | .parken => verbote1 ++ verbote3
  | _ => []

/-- **Darf ich hier halten oder parken?** (§ 24 Abs 1 bis 4 StVO): Erzwungenes Anhalten ist weder Halten noch Parken; auf Autobahnen und Autostraßen gilt
    Abs 4; sonst prüft das Modul die Verbote des Abs 1 (Halten) beziehungsweise der Abs 1 und 3 (Parken). Ist die Art offen, bleibt das Ergebnis offen. -/
def pruefe (a : Art) (l : Lage) : Ergebnis :=
  match a with
  | .anhalten => .keinHaltenOderParken
  | .offen => .offen
  | .halten | .parken =>
      if l.autobahnOderAutostrasse then .anderweitigGeregelt else pruefeListe l (verboteFuer a)

theorem erstesJa_mem (l : Lage) : ∀ (vs : List Verbot) (v : Verbot), erstesJa l vs = some v → v ∈ vs ∧ verbotWirkt l v = ja := by
  intro vs
  induction vs with
  | nil => intro v h; simp [erstesJa] at h
  | cons w ws ih =>
    intro v h
    unfold erstesJa at h
    by_cases hw : verbotWirkt l w = ja
    · simp only [hw, ite_true] at h
      cases h
      exact ⟨List.mem_cons_self .., hw⟩
    · simp only [hw, ite_false] at h
      obtain ⟨h1, h2⟩ := ih v h
      exact ⟨List.mem_cons_of_mem _ h1, h2⟩

theorem erstesJa_none (l : Lage) : ∀ (vs : List Verbot), erstesJa l vs = none → ∀ v ∈ vs, verbotWirkt l v ≠ ja := by
  intro vs
  induction vs with
  | nil => intro _ v hv; cases hv
  | cons w ws ih =>
    intro h v hv
    unfold erstesJa at h
    by_cases hw : verbotWirkt l w = ja
    · simp only [hw, ite_true] at h; cases h
    · simp only [hw, ite_false] at h
      cases hv with
      | head => exact hw
      | tail _ hv' => exact ih h v hv'

theorem alleNein_iff (l : Lage) : ∀ (vs : List Verbot), alleNein l vs = true ↔ ∀ v ∈ vs, verbotWirkt l v = nein := by
  intro vs
  induction vs with
  | nil => simp [alleNein]
  | cons w ws ih =>
    simp only [alleNein, Bool.and_eq_true, decide_eq_true_eq, ih, List.mem_cons, forall_eq_or_imp]

/-- **Satz (kein Verbot nur, wenn alle `nein`):** Liefert die Prüfung einer Liste `keinVerbotNachAbs1Und3`, so wirkt kein Verbot der Liste (`nein` für jedes). -/
theorem keinVerbot_alle_nein (l : Lage) (vs : List Verbot) (h : pruefeListe l vs = .keinVerbotNachAbs1Und3) :
    ∀ v ∈ vs, verbotWirkt l v = nein := by
  unfold pruefeListe at h
  split at h
  · cases h
  · rename_i hnone
    split at h
    · rename_i halle; exact (alleNein_iff l vs).1 halle
    · cases h

/-- **Satz (ein bejahtes Verbot gewinnt):** Wirkt ein Verbot der Liste (`ja`), so ist das Ergebnis ein Verbot, gleichgültig, was die übrigen sind (auch offen). -/
theorem ja_gewinnt (l : Lage) (vs : List Verbot) (v : Verbot) (hv : v ∈ vs) (hja : verbotWirkt l v = ja) :
    ∃ w, pruefeListe l vs = .verboten w := by
  unfold pruefeListe
  cases h : erstesJa l vs with
  | some w => exact ⟨w, rfl⟩
  | none => exact absurd hja (erstesJa_none l vs h v hv)

/-- **Satz (offen ist nie „kein Verbot“):** Ist ein Verbot der Liste offen, so liefert die Prüfung nie `keinVerbotNachAbs1Und3`. -/
theorem offen_nie_keinVerbot (l : Lage) (vs : List Verbot) (v : Verbot) (hv : v ∈ vs) (hoff : verbotWirkt l v = offen) :
    pruefeListe l vs ≠ .keinVerbotNachAbs1Und3 := by
  intro h
  have := keinVerbot_alle_nein l vs h v hv
  rw [hoff] at this
  cases this

/-- Eine Lage, in der nur `v` die Wertung `w` hat und alle anderen Verbote `nein` sind (und kein Zeichen etwas anderes anordnet). -/
def lageNur (v : Verbot) (w : Wertung) (autobahn : Bool := false) : Lage :=
  { trifft := fun x => if x = v then w else nein, zeichenAnders := fun _ => nein, autobahnOderAutostrasse := autobahn }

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

/-! ## Abstände: Schutzweg, Kreuzung, Haltestelle -/

/-- § 24 Abs 1 lit c: Auf Schutzwegen und Radfahrerüberfahrten und, wenn deren Benützung nicht durch Lichtzeichen geregelt ist, 5 m davor (aus der Sicht des ankommenden
    Verkehrs). `abstandCm`: Abstand des nächsten Fahrzeugteils vor dem Schutzweg in Zentimetern auf der Seite des ankommenden Verkehrs; `some 0`: das Fahrzeug steht auf dem
    Schutzweg oder ragt hinein (VwGH 86/02/0056); `none`: kein Schutzweg in Betracht. Ab 5 m: genau 500 cm `offen` (der Wortlaut ordnet den Randpunkt nicht zu). `ja`: verboten. -/
def schutzwegBereich (abstandCm : Option Nat) (lichtgeregelt : Bool) : Wertung :=
  match abstandCm with
  | none => nein
  | some 0 => ja
  | some d => if lichtgeregelt then nein else if d < 500 then ja else if d = 500 then offen else nein

/-- § 24 Abs 1 lit d: „im Bereich von weniger als 5 m vom nächsten Schnittpunkt einander kreuzender Fahrbahnränder“; `abstandCm`: Abstand des nächsten Fahrzeugteils vom
    Schnittpunkt. `ja`: verboten (unter 500 cm), `nein` ab 500 cm (Wortlaut „weniger als“). -/
def kreuzungsBereich (abstandCm : Nat) : Wertung := if abstandCm < 500 then ja else nein

/-- § 24 Abs 1 lit e: Haltestellenbereich „innerhalb von 15 m vor und nach den Haltestellentafeln, während der Betriebszeiten“. `abstandZurTafelCm`: Abstand zur Haltestellentafel.
    Außerhalb der Betriebszeiten `nein`; ab 15 m `nein`; genau 1500 cm `offen` („innerhalb von 15 m“ ordnet den Randpunkt nicht ausdrücklich zu). -/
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
    anderen Standort entscheidet das Modul nicht (`offen`); vor der Einfahrt entscheiden die äußeren Merkmale. Die Erlaubnis des Berechtigten und die Bewilligung der Einfahrt ändern nichts. -/
def parkenVorEinfahrt (e : Einfahrt) : Wertung :=
  if e.alleinBerechtigt then nein
  else match e.lage with
    | .vor => e.aeussereMerkmale
    | .gegenueber => nein
    | .andere => offen

/-- § 23 Abs 1 beim Parken gegenüber der Einfahrt (VwGH 86/18/0251, Rechtssatz `.X03`): Der Tatbestand hängt davon ab, ob ein durchschnittlich ausgebildeter und geschickter
    Lenker „ohne komplizierte Lenkmanöver unter größerem Zeitaufwand“ wegfahren kann; „worunter freilich ein kurzes zwei bis dreimaliges Reversieren nicht zu verstehen sein wird“ (im Rechtssatz vorsichtig formuliert).
    Der Rechtssatz lässt zwei Lesarten zu: Behinderung, wenn eines der beiden Merkmale (komplizierte Lenkmanöver, größerer Zeitaufwand) vorliegt, oder erst, wenn beide zusammen vorliegen. Beide Lesarten ergeben dasselbe, wenn beide Merkmale `ja` oder beide `nein` sind;
    sonst entscheidet die Lesart, und das Ergebnis ist `offen`. `ja`: der Lenker der Einfahrt wird behindert. -/
def behindertDurchGegenueber (komplizierteManoever groessererZeitaufwand : Wertung) : Wertung :=
  if und komplizierteManoever groessererZeitaufwand = oder komplizierteManoever groessererZeitaufwand
  then und komplizierteManoever groessererZeitaufwand else offen

/-- § 23 Abs 3: Wer vor einer Einfahrt hält, muss im Fahrzeug bleiben und beim Herannahen eines Fahrzeugs, dessen Lenker die Einfahrt benützen will, unverzüglich freimachen. `ja`: Pflicht
    verletzt (nicht im Fahrzeug, oder trotz Herannahens nicht unverzüglich freigemacht). `unverzueglich` ist Wertung. -/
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

/-- Zahl der freibleibenden Fahrstreifen aus der Restbreite (VwGH 93/02/0042: Mindestbreite eines Fahrstreifens bei geradem Straßenverlauf 2,50 m). `none` bei nicht geradem
    Verlauf: Der Rechtssatz gibt dafür nichts her. -/
def freibleibendeFahrstreifen (geraderVerlauf : Bool) (restbreiteCm : Nat) : Option Nat :=
  if geraderVerlauf then some (restbreiteCm / 250) else none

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
    ein Fahrstreifen freibleibt. `ja`: das Verbot trifft zu (ein Zeichen nach Abs 2 bei lit d prüft `pruefe`). `nein`: es trifft nicht zu (auch auf der rechten Seite einer Einbahnstraße). `offen` bei unbekannter Zahl der freibleibenden Fahrstreifen. -/
def zuWenigFahrstreifen (f : Fahrbahn) (frei : Option Nat) : Wertung :=
  match f, frei with
  | .andere, _ => nein
  | _, none => offen
  | .gegenverkehr, some n => if n < 2 then ja else nein
  | .einbahnLinks, some n => if n < 1 then ja else nein

/-- Befund (Fahrstreifenbreite): Grenze beidseitig: 249 cm ergeben keinen, 250 einen, 499 einen, 500 zwei Fahrstreifen (gerader Verlauf); Gegenverkehr braucht zwei, die linke Seite einer Einbahnstraße einen, auf der rechten Seite einer Einbahnstraße gilt lit e nicht. -/
theorem fahrstreifen_grenze :
    freibleibendeFahrstreifen true 249 = some 0 ∧ freibleibendeFahrstreifen true 250 = some 1 ∧ freibleibendeFahrstreifen true 499 = some 1 ∧
    freibleibendeFahrstreifen true 500 = some 2 ∧ freibleibendeFahrstreifen false 500 = none ∧
    zuWenigFahrstreifen .gegenverkehr (some 1) = ja ∧ zuWenigFahrstreifen .gegenverkehr (some 2) = nein ∧
    zuWenigFahrstreifen .einbahnLinks (some 0) = ja ∧ zuWenigFahrstreifen .einbahnLinks (some 1) = nein ∧ zuWenigFahrstreifen .gegenverkehr none = offen ∧
    zuWenigFahrstreifen .andere (some 0) = nein ∧ zuWenigFahrstreifen .andere none = nein := by
  decide

/-! ## § 23 Abs 1 und 2: Hineinragen, Gehsteig -/

/-- Art der Verkehrsfläche, in die Fahrzeugteile hineinragen (§ 23 Abs 1 Satz 2). -/
inductive Flaeche where
  | fussgaenger
  | fahrrad
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Satz 2 bis 4: Hineinragen von Fahrzeugteilen auf eine Verkehrsfläche. Auf Flächen des Fahrradverkehrs verboten (keine Ausnahme). Auf Flächen des Fußgängerverkehrs ausgenommen:
    geringfügiges Ausmaß (Wertung) oder Ladetätigkeit bis 10 Minuten (600 Sekunden); „in jedem Fall“ muss der freibleibende Querschnitt mindestens 1,5 m (150 cm) betragen. `ja`: ausgenommen, das Hineinragen ist nach Satz 2 nicht verboten (andere Verbote, etwa nach § 24, bleiben ungeprüft); `nein`: verboten; `offen`: hängt an der Wertung. -/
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

/-- Aufstellen auf dem Gehsteig (§ 8 Abs 4, § 23 Abs 2 Satz 4): ohne Bodenmarkierung verboten; mit Bodenmarkierung nur bis 3 500 kg Gesamtgewicht (Wortlaut) und dann als Lesart zulässig (siehe Spannung). -/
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
    (auf einem Parkplatz, oder ein Zeichen ordnet etwas anderes an, oder am Rand und parallel); `nein`: Satz 1 ist verletzt (nicht auf einem Parkplatz, kein anderslautendes Zeichen, nicht am Rand und parallel). -/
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
    einer solchen Aufstellung“; **Lesart**: Ob ihr Fehlen die Ausnahme nach Satz 1 entfallen lässt, sagt der Wortlaut nicht; fehlt die Tafel, ist das Ergebnis höchstens `offen`. `ja`: Ausnahme greift; `nein`: sie greift sicher nicht; `offen`: nicht entschieden. -/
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
