import AustrianLawLean.EO.Zuschlag182
import AustrianLawLean.ABGB.BestandAufhebung
import AustrianLawLean.EO.Fristart78

/-!
# Übernahme von Lasten, Berichtigung des Meistbots, Energie-Dienstbarkeiten, Kündigung und Superädifikat (§§ 200, 201, 202, 203, 204 EO)

Das Modul erfasst, welche Lasten der Ersteher ohne Anrechnung auf das Meistbot übernimmt und welche nur in Anrechnung, soweit sie Deckung finden (§ 200 Abs 1, mit den Lesarten von ‚eines … oder einem‘ und der Rechtsprechung zum Vorrang vor allen Pfandrechten), die Energie-Dienstbarkeit nach Erklärung binnen 14 Tagen (§ 200 Abs 1a über `Schaetzung140.erklaerung144`), die Löschung nicht ausgeübter Wiederkaufsrechte (Abs 2) und die Stellung des eingetragenen Bestandnehmers (Abs 3 über `ABGB.BestandAufhebung.lage1121`); die Berichtigung des Meistbots (§ 201): Frist von zwei Monaten ab Rechtskraft des Zuschlags oder der Wirksamerklärung (über `Zuschlag182.art183`), den zu erlegenden Betrag nach Abzug der übernommenen Posten und des Vadiums (`Termin177.Vadium180`), die Zinspflicht nach 14 Tagen und die Zinsen zu 4 %; den Übernahmebetrag der Energie-Dienstbarkeit (§ 202), die Kündigung übernommener Forderungen (§ 203) und den Eintritt in das Nutzungsverhältnis beim Superädifikat (§ 204). Grundtypen für §§ 205 ff: `zuErlegen201`, `abzug201`, `Abzug201`, `inAnrechnung200`, `rechtzeitig201`, `fristEnde201`, `zinsen201` und `ohneAnrechnung200`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 200 (`NOR40233701`), § 201 (`NOR40237162`), § 202 (`NOR40233708`), § 203 (`NOR40233709`), § 204 (`NOR40233710`).

Zitierte Normen (nicht vollständig modelliert): § 190 und § 191 Z 2 EO (über `Verwaltung188.antragNach190` und `Verwaltung188.einfluss191`), § 144 Abs 2 EO (über `Schaetzung140.erklaerung144`), § 238 EO (`NOR40233749`, über `Versteigerung133.liegenschaft238`), § 183 Abs 1 EO (über `Zuschlag182.art183`), §§ 179 und 180 EO (über `Termin177`), § 1121 ABGB (`NOR12018850`, über `ABGB.BestandAufhebung.lage1121`).

Frühere Gliederung (gelesen, zum Einordnen der Rechtsprechung, gleiche Gesetzesnummer): Die §§ 200 bis 204 standen vor der Neugliederung durch BGBl. I Nr. 86/2021 als §§ 150, 152, 152a, 153 und 153a in der EO. Fassung vom 30. Juni 2021 gelesen: § 150 (`NOR40163860`), § 152 (`NOR40009523`), § 152a (`NOR40096458`), § 153 (`NOR40009524`), § 153a (`NOR40009525`). Gleicher Wortlaut bis auf die Schreibung, mit einer Ausnahme: Im früheren § 152 Abs 3 fehlte ‚Wird das Meistbot nicht binnen 14 Tagen nach Erteilung des Zuschlags erlegt‘; die Zinsen liefen immer ab dem Zuschlag.

Zitate:
* **§ 200 EO:**
  * § 200 Abs 1 Satz 1: „Dienstbarkeiten, Ausgedinge und andere Reallasten, denen der Vorrang vor dem Befriedigungsrecht eines betreibenden Gläubigers oder einem eingetragenen Pfandrecht zukommt, sind vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen.“
  * § 200 Abs 1 Satz 2: „Nachfolgende Lasten sind nur insoweit zu übernehmen, als sie nach der ihnen zukommenden Rangordnung in der Verteilungsmasse Deckung finden.“
  * § 200 Abs 1a: „Dienstbarkeiten, die der leitungsgebundenen Energieversorgung dienen und nicht nach anderen Bestimmungen ohne Anrechnung auf das Meistbot zu übernehmen sind, sind dann ohne Anrechnung auf das Meistbot zu übernehmen, wenn der aus der Dienstbarkeit Berechtigte unwiderruflich erklärt hat, den vom Sachverständigen ermittelten Wert der Dienstbarkeit zu zahlen.“
  * § 200 Abs 2: „Nicht rechtzeitig ausgeübte Wiederkaufsrechte sind nach Durchführung des Versteigerungsverfahrens ohne Anspruch auf Entschädigung aus dem Meistbote zu löschen.“
  * § 200 Abs 3: „Für bücherlich eingetragene Bestandrechte bleiben die Vorschriften des § 1121 des a. b. G. B. maßgebend.“
* **§ 201 EO:**
  * § 201 Abs 1 Satz 1: „Das Meistbot ist binnen zwei Monaten ab Rechtskraft der Zuschlagserteilung bei Gericht zu erlegen.“
  * § 201 Abs 1 Satz 2: „Unterliegt die Übertragung des Eigentums landesgesetzlichen Grundverkehrsgesetzen, so beginnt die Frist mit der Rechtskraft des Beschlusses, womit der Zuschlag für wirksam erklärt wird.“
  * § 201 Abs 1 Satz 3: „Der zu erlegende Betrag vermindert sich um jene Beträge, die auf Forderungen von Pfandgläubigern, die aus dem Meistbote voraussichtlich zum Zug gelangen und mit der Übernahme der Schuld durch den Ersteher einverstanden sind oder auf pfandrechtlich sichergestellte Forderungen, Dienstbarkeiten, Ausgedinge und andere Reallasten, die vom Ersteher in Anrechnung auf das Meistbot übernommen werden müssen, entfallen.“
  * § 201 Abs 1 Satz 4: „Rückständige Renten, Unterhaltsgelder und andere wiederkehrende Leistungen, rückständige Zinsen der zur Übernahme bestimmten Forderungen sowie Prozess- und Exekutionskosten dürfen bei dieser Berechnung nicht in Anschlag gebracht werden.“
  * § 201 Abs 2: „Auch das bei Gericht erlegte Vadium vermindert den zu erlegenden Betrag des Meistbots.“
  * § 201 Abs 3 Satz 1: „Wird das Meistbot nicht binnen 14 Tagen nach Erteilung des Zuschlags erlegt, so hat der Ersteher das Meistbot, soweit es nicht auf Forderungen und Lasten aufzurechnen ist, vom Tag der Erteilung des Zuschlags bis zum Erlag mit 4% zu verzinsen.“
  * § 201 Abs 3 Satz 2: „Diese Zinsen sowie die Zinsen der bei Gericht erlegten Beträge des Meistbots fallen in die Verteilungsmasse.“
  * § 201 Abs 4 Satz 1: „Die für die Erwerbung der Liegenschaft zu entrichtenden Übertragungsgebühren dürfen nicht in das Meistbot eingerechnet werden.“
* **§ 202 EO:**
  * § 202 Abs 1 Satz 1: „Der Betrag, welcher für die Übernahme einer Dienstbarkeit, die der leitungsgebundenen Energieversorgung dient, zu leisten ist, ist binnen zwei Monaten ab Rechtskraft der Zuschlagserteilung bei Gericht zu erlegen.“
  * § 202 Abs 1 Satz 2: „Er ist dem Meistbot zuzuschlagen und mit diesem zu verteilen.“
  * § 202 Abs 2 Satz 1: „Wird dieser Betrag nicht fristgerecht erlegt, so ist dieser von Amts wegen durch Beschluss des Exekutionsgerichts festzustellen.“
  * § 202 Abs 2 Satz 2: „Der festgestellte Betrag ist mit 4 % zu verzinsen.“
  * § 202 Abs 2 Satz 3: „Zu seiner Hereinbringung findet nach Rechtskraft des Beschlusses Exekution statt.“
  * § 202 Abs 2 Satz 4: „Diese kann vom betreibenden Gläubiger sowie von jeder der übrigen auf das Meistbot gewiesenen Personen beim Exekutionsgericht beantragt und zugunsten der Verteilungsmasse durchgeführt werden.“
* **§ 203 EO:**
  * § 203 Abs 1: „Der Ersteher kann von ihm in Anrechnung auf das Meistbot übernommene pfandrechtlich sichergestellte Forderungen halbjährig kündigen und ohne Rücksicht auf die vertragsmäßig für die Rückzahlung geltenden Bestimmungen zurückzahlen, wenn die vertragsmäßig von der Forderung außer den Kapitalsabschlagszahlungen dem Gläubiger zu entrichtenden wiederkehrenden Leistungen in ihrem jährlichen Gesamtbetrag vier von Hundert übersteigen.“
  * § 203 Abs 2: „Sofern vertragsmäßig kürzere Kündigungsfristen gelten, kommen diese dem Ersteher zu statten.“
* **§ 204 EO:**
  * § 204 Satz 1: „Bei Versteigerung eines Superädifikats tritt der Ersteher in das bestehende Nutzungsverhältnis ein.“
  * § 204 Satz 2: „Der Eigentümer kann jedoch das Nutzungsverhältnis aus wichtigem Grund kündigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text. Unter der geltenden Nummer: § 200 (49 Treffer, nur die ersten zehn gelesen, die übrigen nicht gelesen), § 201 (4 Treffer), § 202 (3 Treffer), § 203 (1 Treffer), § 204 (6 Treffer); alle gelesenen Rechtssätze unter den geltenden Nummern betreffen die Paragraphen gleicher Nummer vor der Neugliederung (‚frühere Gliederung, anderer Inhalt‘) und sind nicht als Sicht verwendet. Unter der früheren Nummer: § 150 (37 Treffer, alle gelesen), § 152 (13 Treffer, alle gelesen), § 152a (0 Treffer), § 153 (0 Treffer), § 153a (3 Treffer, alle gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. VwGH und VfGH: nicht abgefragt. Bei nicht einschlägigen Rechtssätzen ist meist nur der erste Satz wiedergegeben. Rechtssätze:
* früher § 150 (heute § 200), OGH **RS0108175** (`ECLI:AT:OGH0002:1997:RS0108175`, 8Ob2170/96t; 8Ob16/00m; 6Ob95/04w; 5Ob281/08x; 4Ob111/12w; 2Ob108/13s; 10Ob8/23h; 2023-03-28): »Offenkundige, nicht verbücherte Servituten müssen im Zwangsversteigerungsverfahren vom Ersteher nur nach Maßgabe ihres durch den Begründungsakt (vollendete Ersitzung; Schaffung der Offenkundigkeit) geschaffenen Ranges ohne beziehungsweise in Anrechnung auf das Meistbot übernommen werden. Stützt sich der Servitutsberechtigte als Kläger auf ein auf der vom jeweiligen Beklagten ersteigerten Liegenschaft zu seinen Gunsten lastendes Servitutsrecht, muss er behaupten und beweisen, dass die von ihm geltend gemachte Dienstbarkeit nach dem für sie geforderten Rang den in bester Priorität stehenden betreibenden Gläubiger bzw einen in noch besseren Rang befindlichen Pfandgläubiger vorgeht, oder diesen zwar im Rang nachfolgt, doch im Meistbot Deckung gefunden hätte. Anders ist die Beweislast, wenn der Ersteher als klagende Partei die Freiheit der ersteigerten Liegenschaft von Servitutsrechten geltend macht.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Unverbücherte offenkundige Dienstbarkeiten nach dem Rang ihres Begründungsakts: bestimmt nur, welcher Rang als Eingabe von `vorrang200` gilt; die Ersitzung und Offenkundigkeit selbst sind nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003028** (`ECLI:AT:OGH0002:1950:RS0003028`, 2Ob25/50; 2Ob229/73 (2Ob230/73); 6Ob773/82; 2Ob632/87; 2Ob547/91; 10Ob68/98t; 1Ob128/98z; 7Ob14/99f; 4Ob285/00s; 7Ob176/01k; 1Ob300/01a; 5Ob141/04b; 7Ob142/04i; 8Ob11/23k; 2023-02-23): »Eine vertragliche, nicht verbücherte Dienstbarkeit ist gegenüber dem Rechtsnachfolger des Bestellers wirksam, wenn dieser von der Servitut Kenntnis hatte.« Einordnung: Betrifft die Wirkung unverbücherter vertraglicher Dienstbarkeiten gegenüber Rechtsnachfolgern (Sachenrecht); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0111211** (`ECLI:AT:OGH0002:1998:RS0111211`, 6Ob79/98f; 8Ob16/00m; 5Ob270/03x; 6Ob95/04w; 5Ob281/08x; 1Ob217/10h; 4Ob111/12w; 3Ob97/12d; 3Ob172/13k; 7Ob175/13f; 4Ob232/13s; 2Ob108/13s; 7Ob186/15a; 5Ob48/19y; 1Ob24/22v; 2022-02-21): »Die Offenkundigkeit einer Grunddienstbarkeit durchbricht den Eintragungsgrundsatz.« Einordnung: Betrifft den Eintragungsgrundsatz bei offenkundigen Dienstbarkeiten (Sachenrecht); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0105725** (`ECLI:AT:OGH0002:1996:RS0105725`, 2Ob2344/96m; 3Ob2432/96k; 1Ob243/97k; 1Ob344/99s; 7Ob53/01x; 3Ob300/01s; 1Ob248/03g; 2Ob142/07g; 3Ob208/10z; 9Ob31/11s; 8Ob76/20i; 9Ob28/21i; 2021-05-27): »Der Erwerber der Bestandsache tritt mit deren Übergabe in das an ihr bestehende, durch Rechtsbesitz geschützte Bestandverhältnis ex lege ein.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Bestätigt, dass § 1121 ABGB den Ersteher erfasst (Quelle für `bestand200`); die unverbücherten Bestandverträge liegen außerhalb von Abs 3 und sind nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003056** (`ECLI:AT:OGH0002:1985:RS0003056`, 1Ob611/85; 2Ob597/86; 7Ob539/87; 2Ob532/87; 6Ob668/90; 1Ob13/94; 8Ob613/93; 3Ob518/95; 8Ob2170/96t; 1Ob416/97a; 6Ob80/98b; 6Ob79/98f; 7Ob125/00h; 3Ob15/04h; 9Ob86/04v; 6Ob95/04w; 5Ob281/08x; 2Ob238/08a; 4Ob111/12w; 2Ob108/13s; 5Ob48/19y; 2019-06-13): »Der Ersteher im Zwangsversteigerungsverfahren hat nicht verbücherte und auch in den Versteigerungsbedingungen nicht erwähnte offenkundige Servituten wenn überhaupt, so jedenfalls nur nach Maßgabe ihres durch den Begründungsakt (vollendete Ersitzung; Schaffung der Offenkundigkeit; nicht hingegen durch Vertrag) geschaffenen Ranges ohne oder in Anrechnung auf das Meistbot zu übernehmen.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Wie RS0108175 (Rang des Begründungsakts, nicht durch Vertrag); Eingabe von `vorrang200`, nicht eigens modelliert.
* früher § 150 (heute § 200), OGH **RS0002893** (`ECLI:AT:OGH0002:1984:RS0002893`, 5Ob683/83; 2Ob527/86; 3Ob139/90 (3Ob1104/90); 8Ob547/93; 1Ob221/99b; 7Ob125/00h; 5Ob191/03d; 5Ob209/10m; 5Ob48/19y; 2019-06-13): »Der Umfang der vom Ersteher zu übernehmenden persönlichen Dienstbarkeiten wird ausschließlich durch die Versteigerungsbedingungen bestimmt.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Versteigerungsbedingungen bestimmen den Umfang; die abweichende Festlegung nach § 146 Abs 1 Z 4 (`Schaetzung140.festlegung146`) liest dieses Modul nicht (siehe Annahmen).
* früher § 150 (heute § 200), OGH **RS0003064** (`ECLI:AT:OGH0002:1983:RS0003064`, 7Ob523/83; 2Ob597/86; 8Ob547/93; 7Ob125/00h; 8Ob16/00m; 6Ob95/04w; 5Ob48/19y; 2019-06-13): »Nicht verbücherte, aber offenkundige Servituten sind vom Ersteher bei einer Zwangsversteigerung nur dann zu übernehmen, wenn sie bereits ersessen sind (wobei wegen des Erfordernisses des besseren Ranges in der Regel eine bereits längere Zeit zurückliegende Vollendung der Ersitzung notwendig sein wird.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Unverbücherte Dienstbarkeiten nur, wenn schon ersessen; Eingabe von `vorrang200`, nicht eigens modelliert.
* früher § 150 (heute § 200), OGH **RS0013795** (`ECLI:AT:OGH0002:1977:RS0013795`, 7Ob563/77; 1Ob612/77 (1Ob613/77); 5Ob581/78; 6Ob612/82; 3Ob171/83; 3Ob103/86; 3Ob18/88; 8Ob528/91; 3Ob81/92 (3Ob82/92, 3Ob83/92); 8Ob547/93; 2Ob212/98k; 9Ob336/98x; 1Ob221/99b; 5Ob21/00z; 7Ob125/00h; 3Ob70/00s; 3Ob220/00z; 5Ob191/03d; 3Ob15/04h; 6Ob95/04w; 3Ob141/05i; 5Ob281/08x; 5Ob209/10m; 9Ob7/12p; 7Ob108/15f; 5Ob144/18i; 5Ob48/19y; 2019-06-13): »Die Versteigerungsbedingungen allein sind dafür maßgebend, welche Lasten der Ersteher zu übernehmen hat. Die Absicht des Gesetzgebers ging dahin, dass der Ersteher der Liegenschaft frei von allen Lasten übernimmt, ausgenommen jene, die er nach den Bedingungen zu übernehmen hat.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Wie RS0002893; nicht eigens modelliert (siehe Annahmen).
* früher § 150 (heute § 200), OGH **RS0113377** (`ECLI:AT:OGH0002:2000:RS0113377`, 5Ob21/00z; 5Ob275/01d; 5Ob247/04s; 5Ob290/05s; 9Ob56/11t; 5Ob115/18z; 2018-07-18): »Bei der Kostenaufteilungsregel des § 19 WEG handelt es sich um eine von den exekutionsrechtlichen Vorschriften über die Übernahme von Belastungen eines versteigerten Miteigentumsanteils unabhängige Anspruchsgrundlage.« Einordnung: Betrifft § 19 WEG beim versteigerten Anteil; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0113376** (`ECLI:AT:OGH0002:2000:RS0113376`, 5Ob21/00z; 5Ob207/00b; 5Ob277/01y; 9Ob56/11t; 5Ob115/18z; 2018-07-18): »Mit dem Zuschlag in der Zwangsversteigerung ist der Ersteher in die Wohnungseigentümergemeinschaft eingetreten.« Einordnung: Betrifft den Eintritt des Erstehers in die Wohnungseigentümergemeinschaft; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002979** (`ECLI:AT:OGH0002:1958:RS0002979`, 3Ob25/58; 5Ob206/61; 5Ob189/64; 5Ob70/65; 6Ob188/65; 5Ob110/65; 5Ob347/68; 5Ob35/69; 5Ob140/69 (5Ob141/69); 7Ob54/70; 1Ob264/70; 1Ob16/71; 6Ob137/71; 6Ob232/71; 7Ob88/72; 6Ob94/73; 8Ob518/76; 1Ob741/76; 1Ob610/77; 5Ob620/78; 1Ob537/79; 5Ob647/79; 3Ob601/79; 3Ob672/80; 7Ob595/82; 7Ob732/81; 7Ob600/83; 7Ob630/83; 5Ob511/83; 7Ob568/85; 1Ob634/85; 2Ob594/86; 3Ob63/86; 3Ob18/88; 8Ob534/89; 8Ob1550/92; 6Ob602/93; 2Ob2344/96m; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Alle Bestimmungen des Bestandvertrages, soweit sie nicht die Dauer des Bestandvertrages betreffen, bleiben ohne Rücksicht auf die Kenntnis des Erwerbers aufrecht, mag es sich um ein verbüchertes oder nicht verbüchertes Bestandrecht, mag es sich um eine freiwillige oder zwangsweise gerichtliche Veräußerung des Bestandstückes handeln.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Bestandverträge bleiben im Übrigen aufrecht (§§ 1120 f ABGB); Quelle für `bestand200` über `ABGB.BestandAufhebung.lage1121`, Einzelheiten nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0116368** (`ECLI:AT:OGH0002:2002:RS0116368`, 3Ob318/01p; 3Ob267/02i; 3Ob83/04h; 5Ob138/08t; 5Ob281/08x; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Auch im Geltungsbereich der EO-Novelle 2000 ist an der bisherigen Rechtsprechung zu § 150 Abs 1 EO festzuhalten, dass eine im Grundbuch eingetragene Dienstbarkeit nur dann ohne Anrechnung auf das Meistbot zu übernehmen ist, wenn sie allen einverleibten Pfandrechten im Rang vorangeht. Dieser Grundsatz gilt auch dann, wenn das verbücherte Wohnungsrecht nur auf dem in Liegenschaftsexekution gezogenen Miteigentumsanteil einem Pfandrecht nachgeht, hingegen auf dem nicht in Liegenschaftsexekution gezogenen Miteigentumsanteil erstrangig ist.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Ausdrücklich auch für die Fassung seit der EO-Novelle 2000 (Wortlaut seither gleich): ohne Anrechnung nur bei Vorrang vor allen einverleibten Pfandrechten. Spannung (siehe dort), gerechnet in `ohneAnrechnungNach200 .rechtsprechung`.
* früher § 150 (heute § 200), OGH **RS0122434** (`ECLI:AT:OGH0002:2007:RS0122434`, 3Ob95/07b; 5Ob138/08t; 1Ob111/16d; 1Ob173/16x; 2016-10-19): »Der Zuschlag an den Ersteher lässt die im Grundbuch einverleibten Dienstbarkeiten unberührt, wenn sie vom Ersteher nach § 150 EO ohne Anrechnung auf das Meistbot zu übernehmen sind oder sonst (mit Anrechnung) im Meistbot volle Deckung finden.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Bestätigt Abs 1: Einverleibte Dienstbarkeiten bleiben, wenn ohne Anrechnung zu übernehmen oder in Anrechnung voll gedeckt (Quelle für `ohneAnrechnung200` und `inAnrechnung200_grenzen`).
* früher § 150 (heute § 200), OGH **RS0002949** (`ECLI:AT:OGH0002:1977:RS0002949`, 1Ob612/77 (1Ob613/77); 5Ob581/78; 3Ob601/79; 1Ob699/80; 6Ob612/82; 7Ob523/83; 12Os1/85; 3Ob1539/91; 8Ob547/93; 8Ob2170/96t; 1Ob221/99b; 7Ob125/00h; 8Ob16/00m; 3Ob15/04h; 6Ob95/04w; 1Ob253/11d; 2012-03-01): »Beim Erwerb einer Liegenschaft im Wege der Zwangsversteigerung bleiben nicht verbücherte Dienstbarkeiten gegenüber dem Ersteher wirkungslos, wenn sie nicht bis zur Versteigerung gegen den Verpflichteten mit der Klage zur Geltendmachung der Dienstbarkeit durchgesetzt und exekutiv oder durch eine freiwillig ausgestellte Erklärung des Verpflichteten verbüchert wurden.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Unverbücherte Dienstbarkeiten bleiben ohne Durchsetzung und Verbücherung vor der Versteigerung wirkungslos; nicht modelliert (siehe Nicht modelliert).
* früher § 150 (heute § 200), OGH **RS0002976** (`ECLI:AT:OGH0002:1961:RS0002976`, 3Ob138/61; 2Ob677/87; 1Ob157/07f; 2007-10-22): »Verpflichtungen des Liegenschaftseigentümers aus der Bauordnung und den auf diese gestützten Verfügungen der Baubehörde haften auf der Liegenschaft als öffentlich-rechtliche Lasten und treffen jeden Eigentümer.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Öffentlich-rechtliche Lasten aus der Bauordnung sind ohne Anrechnung zu übernehmen. Spannung (siehe dort), gerechnet in `ohneAnrechnungNach200` (`Art200.oeffentlich`).
* früher § 150 (heute § 200), OGH **RS0122788** (`ECLI:AT:OGH0002:2007:RS0122788`, 5Ob156/07p; 2007-10-16): »§ 3 Abs 2 LiegTeilG ist auf verbücherte Bestandrechte auch dann nicht anzuwenden, wenn dem Grundbuch eine räumliche Beschränkung auf einen Teil der gesamten Liegenschaft zu entnehmen ist.« Einordnung: Betrifft § 3 LiegTeilG und den Haftungsfonds des Bestandnehmers; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002872** (`ECLI:AT:OGH0002:1984:RS0002872`, 3Ob102/84; 3Ob89/89; 3Ob81/92 (3Ob82/92, 3Ob83/92); 1Ob13/94; 3Ob518/95; 3Ob318/01p; 3Ob267/02i; 3Ob85/07g; 2007-08-16): »Dienstbarkeiten und Reallasten, denen der Vorrang vor dem Befriedigungspfandrecht des in bester Priorität stehenden betreibenden Gläubigers zukommt, sind vom Ersteher nur dann ohne Anrechnung auf das Meistbot zu übernehmen (falls kein Antrag eines Berechtigten auf Abweichung von den Normativbedingungen gestellt und bewilligt wird), wenn sie zugleich allen anderen Pfandrechten vorgehen, oder wenn sie zwar anderen Pfandrechten nachstehen, aber durch die Überweisung derartiger Lasten an den Ersteher ohne Anrechnung auf das Meistbot nach Lage des Falles eine Benachteiligung der vorangehenden Gläubiger nicht bewirkt wird.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Vorrang vor dem besten betreibenden Gläubiger genügt nur, wenn die Last auch allen anderen Pfandrechten vorgeht oder die vorangehenden Gläubiger nicht benachteiligt werden. Spannung (siehe dort), gerechnet in `ohneAnrechnungNach200 .rechtsprechung` (Wertung keineBenachteiligung); der Antrag auf Abweichung (heute § 146 Abs 1 Z 4) ist nicht gelesen.
* früher § 150 (heute § 200), OGH **RS0003020** (`ECLI:AT:OGH0002:1984:RS0003020`, 3Ob102/84; 3Ob318/01p; 8Ob128/02k; 9Ob86/04v; 6Ob95/04w; 2005-06-23): »Das Rangprinzip stellt einen so wichtigen Grundsatz des Grundbuchsrechtes und Exekutionsrechtes dar, dass es nicht vertretbar wäre, den im besten Rang stehenden Hypothekargläubiger um seinen Befriedigungsfonds zu bringen, wenn diesem eine Dienstbarkeit, ein Ausgedinge oder eine andere Reallast im Range nachfolgt, aber im Range des in bester Priorität stehenden betreibenden Gläubigers vorgeht.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Begründet RS0002872 mit dem Rangprinzip; gleiche Spannung.
* früher § 150 (heute § 200), OGH **RS0013468** (`ECLI:AT:OGH0002:1993:RS0013468`, 8Ob547/93; 7Ob125/00h; 2000-06-14): »Im Fall dolosen und daher sittenwidrigen Zusammenwirkens zwischen dem Verpflichteten und dem Ersteher einer Wohnung in einer Versteigerung mit dem Ziel, den nur obligatorisch Berechtigten um seine Rechte - hier die Beklagte, um das ihr im Scheidungsvergleich vom Verpflichteten eingeräumte Wohnrecht - zu bringen, kann dieser seinen obligatorischen Wohnanspruch auch noch gegen den die Räumung betreibenden dolosen Ersteher geltend machen.« Einordnung: Betrifft obligatorische Rechte bei dolosem Zusammenwirken (Sittenwidrigkeit); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002964** (`ECLI:AT:OGH0002:1937:RS0002964`, 3Ob179/37; 3Ob117/88 (3Ob118/88); 3Ob217/99d; 2000-05-24): »Der Gläubiger, dem der Ausgedinger den Vorrang eingeräumt hat, kann im Range des Ausgedinges nicht mehr erhalten als der Ausgedingsberechtigte selbst.« Einordnung: Betrifft die Zuweisung bei Vorrangseinräumung durch den Ausgedingsberechtigten (Verteilung); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002936** (`ECLI:AT:OGH0002:1932:RS0002936`, 3Ob103/32; 7Ob563/77; 2Ob212/98k; 1998-09-10): »Die Bewertung der ohne Anrechnung auf das Meistbot zu übernehmenden Dienstbarkeiten und Reallasten im Versteigerungsverfahren ist für die Auslegung des Inhaltes der übernommenen Lasten dem Ersteher gegenüber nicht bindend.« Einordnung: Betrifft die Auslegung übernommener Lasten gegenüber dem Ersteher; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0110421** (`ECLI:AT:OGH0002:1998:RS0110421`, 3Ob154/98p; 1998-07-15): »Eine Wohnungsberechtigte, deren Recht in Anrechnung auf das Meistbot vom Ersteher zu übernehmen ist, ist nicht dadurch beschwert, wenn der Wert ihres Rechtes im Beschluß über den Schätzwert nicht angegeben ist.« Einordnung: Betrifft die Beschwer bei fehlender Wertangabe im Schätzwertbeschluss; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003033** (`ECLI:AT:OGH0002:1990:RS0003033`, 6Ob1624/90; 1990-11-29): »Die Verpflichtungen des Erstehers im Zwangsversteigerungsverfahren richten sich nach seinem dem Zuschlag zugrunde gelegten Gebot.« Einordnung: Betrifft das Gebot als verfahrensrechtliche Erklärung; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002973** (`ECLI:AT:OGH0002:1933:RS0002973`, 2Ob730/33; 3Ob135/88; 1989-01-25): »Die Vorschrift des § 150 EO bezieht sich nur auf privatrechtliche Lasten; öffentlich-rechtliche Dienstbarkeiten sind ohne Anrechnung auf das Meistbot zu übernehmen.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). § 150 nur für privatrechtliche Lasten; öffentlich-rechtliche Dienstbarkeiten ohne Anrechnung. Spannung (siehe dort), gerechnet in `ohneAnrechnungNach200` (`Art200.oeffentlich`).
* früher § 150 (heute § 200), OGH **RS0002748** (`ECLI:AT:OGH0002:1975:RS0002748`, 5Ob115/75; 8Ob580/77; 8Ob564/84; 8Ob50/89; 1989-01-18): »Zur Errechnung des Kapitalwertes einer indexgesicherten Leibrente im Konkurs: Grundlage sind individuelle Lebenserwartung (Beweis: medizinisches und versicherungsmathematisches Gutachten) und Zukunftsschätzung der Geldwertentwicklung (nationalökonomisches Gutachten als Voraussetzung für § 273 ZPO).« Einordnung: Betrifft den Kapitalwert einer Leibrente im Konkurs; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003042** (`ECLI:AT:OGH0002:1988:RS0003042`, 3Ob117/88 (3Ob118/88); 1988-11-16): »Liegt ein Fall der Vorrangseinräumung nach § 30 Abs 3 GBG vor, so ist so vorzugehen, daß bei der Meistbotsverteilung die Zinsen eines Deckungskapitals, die sonst gem § 225 Abs 2 Satz 2 EO dem Ersteher gebühren würden, zugunsten des vorgetretenen Rechtes zugewiesen werden, während die zurückgetretene, deswegen im Meistbot nicht mehr Deckung findende Dienstbarkeit bzw Reallast nicht zu übernehmen ist.« Einordnung: Betrifft die Vorrangseinräumung nach § 30 Abs 3 GBG bei der Verteilung; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003066** (`ECLI:AT:OGH0002:1987:RS0003066`, 3Ob110/86; 1987-10-07): »Dem Gesetz ist nicht zu entnehmen, daß Reallasten vom Ersteher immer ohne Anrechnung auf das Meistbot zu übernehmen sind, und zwar auch nicht für den Fall, daß ihnen der Vorrang vor dem Befriedigungs- oder Pfandrecht des betreibenden Gläubigers zukommt.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Reallasten sind nicht immer ohne Anrechnung zu übernehmen; bestätigt Abs 1 (Quelle).
* früher § 150 (heute § 200), OGH **RS0002946** (`ECLI:AT:OGH0002:1987:RS0002946`, 3Ob110/86; 1987-10-07): »Reallasten, welche die Bezahlung von Leibrenten zum Gegenstand haben, sind nach den Grundsätzen des § 150 EO zu behandeln.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Leibrenten-Reallasten nach § 150; bestätigt, dass sie als Reallast (`Art200.reallast`) zählen (Quelle).
* früher § 150 (heute § 200), OGH **RS0003048** (`ECLI:AT:OGH0002:1984:RS0003048`, 3Ob39/84; 1984-04-11): »Lag der Zweck einer vertraglichen Regelung in der Absicherung der Geschenkgeberin, daß sie a) im Haus wohnen bleiben und b) im Falle ihrer Krankheit und Gebrechlichkeit Wartung und Pflege in Anspruch nehmen könne, so besteht ihr Anspruch auf die ihr nach Inhalt des Vertrages zustehende Wartung und Pflege grundsätzlich fort, auch wenn die Wohnungsberechtigte von ihrem Recht nicht Gebrauch machen kann.« Einordnung: Betrifft den Fortbestand von Wartung und Pflege als Reallast; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003053** (`ECLI:AT:OGH0002:1984:RS0003053`, 3Ob39/84; 1984-04-11): »Ist die dingliche Wirkung einer einverleibten Dienstbarkeit der Wohnung zu verneinen, muß dies nicht zwingend die Gegenstandslosigkeit auch von sonstigen Ausgedingsrechten zur Folge haben.« Einordnung: Betrifft die dingliche Wirkung einer Wohnungsdienstbarkeit; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003037** (`ECLI:AT:OGH0002:1983:RS0003037`, 6Ob11/82; 1983-03-25): »Ob der Ersteher im Zwangsversteigerungsverfahren eine Last übernommen hat, muß nach der Grundbuchseintragung beurteilt werden, wenn nach dem Inhalt des Zwangsversteigerungsaktes nicht von einer ausdrücklichen Übernahme ausgegangen werden kann (hier: Zwangsversteigerungsakt bereits skartiert).« Einordnung: Betrifft den Nachweis der Übernahme aus dem Grundbuch; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0003039** (`ECLI:AT:OGH0002:1978:RS0003039`, 3Ob115/77; 1978-09-12): »Eine Beendigung der einstweiligen Verwaltung durch Richterspruch ist der Exekutionsordnung fremd.« Einordnung: Betrifft das Ende der einstweiligen Verwaltung (heute §§ 190 bis 192); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002890** (`ECLI:AT:OGH0002:1977:RS0002890`, 3Ob61/77; 1977-05-31): »Bei einem Beschluß, die Versteigerungsbedingungen "hiemit" zu genehmigen, handelt es sich nicht bloß um einen als prozeßleitende Verfügung anzusehenden Beschluß.« Einordnung: Betrifft die Anfechtbarkeit des Beschlusses über Versteigerungsbedingungen (frühere Fassung); nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002944** (`ECLI:AT:OGH0002:1964:RS0002944`, 8Ob286/64; 3Ob61/77; 1977-05-31): »Der Eigentümer einer für eine Rentenforderung pfandrechtlich simultan verhafteten Liegenschaft kann daraus, daß die Rentenbelastung auf der versteigerten mithaftenden Liegenschaft gesetzwidrig ohne Anrechnung auf das Meistbot vom Ersteher übernommen wurde, keine Rechte ableiten.« Einordnung: Betrifft Rechte des Eigentümers einer simultan haftenden Liegenschaft; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002970** (`ECLI:AT:OGH0002:1933:RS0002970`, 3Ob932/33; 1933-10-31): »Die den im § 150 EO bezeichneten Lasten nachfolgenden Gläubiger haben kein Recht darauf, daß die vorangehende Last ohne Anrechnung auf das Meistbot übernommen wurde.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Nachfolgende Gläubiger haben kein Recht auf Übernahme der vorangehenden Last ohne Anrechnung; nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002941** (`ECLI:AT:OGH0002:1932:RS0002941`, 2Ob638/32; 1932-09-27): »Das in der Baurechtseinlage eingetragene Pfandrecht für eine zur Sicherung eines Veräußerungsverbotes vereinbarte Konventionalstrafe sowie das zugunsten der Gemeinde verbücherte Vorkaufsrecht sind im Falle der Zwangsversteigerung des Baurechtes vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Beim Baurecht: Vorkaufsrecht und Konventionalstrafe-Pfandrecht ohne Anrechnung; Einzelfall, nicht modelliert.
* früher § 150 (heute § 200), OGH **RS0002937** (`ECLI:AT:OGH0002:1931:RS0002937`, 2Ob705/31; 1931-09-01): »Der Ersteher, der ein Ausgedinge ohne Anrechnung auf das Meistbot übernimmt, übernimmt es nur als Reallast.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 150 = heute § 200; Fassung vom 30. 6. 2021 gelesen, `NOR40163860`, gleicher Wortlaut bis auf die Schreibung). Das übernommene Ausgedinge gilt als Reallast; nicht eigens modelliert (`Art200.ausgedinge` und `Art200.reallast` rechnen gleich).
* früher § 152 (heute § 201), OGH **RS0130084** (`ECLI:AT:OGH0002:2015:RS0130084`, 3Ob202/14y; 2015-03-18): »Für die Beurteilung, ob das Meistbot (bzw ein Teil des Meistbots) „zweifelsfrei“ zur Befriedigung der Ansprüche des Erstehers zu dienen hat, ist grundsätzlich der Grundbuchstand maßgebend.« Einordnung: Rechtssatz zu früherer Gliederung und Fassung (früher § 152 = heute § 201; Fassung vom 30. 6. 2021 gelesen, `NOR40009523`: Abs 1, 2 und 4 gleich, in Abs 3 fehlte die Nachfrist von 14 Tagen). Ob das Meistbot zweifelsfrei der Befriedigung des Erstehers dient, nach dem Grundbuchstand; Spannung mit RS0118254, gerechnet in `zuErlegenNach201` (eigene als Eingabe).
* früher § 152 (heute § 201), OGH **RS0118253** (`ECLI:AT:OGH0002:2003:RS0118253`, 3Ob196/03z; 2003-10-22): »Jedenfalls bei Fehlen für die Bewertung der Liegenschaftsanteile maßgebender Belastungen kann in der Exekution nach §§352ff EO (idF der EO-Novelle 2000) einem bisherigen Miteigentümer, der den Zuschlag erhalten hat, in sinngemäßer Anwendung des §152 Abs1 dritter und vierter Satz EO der Erlag des auf seinen bisherigen Anteil entfallenden Teils des Meistbots vom Exekutionsgericht auch ohne Zustimmung der übrigen bisherigen Miteigentümer erlassen werden.« Einordnung: Betrifft die sinngemäße Anwendung bei der Exekution nach §§ 352 ff; nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0118254** (`ECLI:AT:OGH0002:2003:RS0118254`, 3Ob196/03z; 2003-10-22): »Es stellt einen Fall der Verminderung des bar zu erlegenden Betrags dar, wenn ein bei der Versteigerung zum Zuge kommender Buchberechtigter die Liegenschaft ersteht. In diesem Fall ist er (auf Antrag) vom Erlag jenes Teils des Meistbots zu befreien, der zweifelsfrei zur Befriedigung seiner eigenen Ansprüche zu dienen hat.« Einordnung: Rechtssatz zu früherer Gliederung und Fassung (früher § 152 = heute § 201; Fassung vom 30. 6. 2021 gelesen, `NOR40009523`: Abs 1, 2 und 4 gleich, in Abs 3 fehlte die Nachfrist von 14 Tagen). Ein Buchberechtigter als Ersteher ist auf Antrag vom Erlag des Teils zu befreien, der zweifelsfrei seine eigenen Ansprüche befriedigt. Spannung (siehe dort), gerechnet in `zuErlegenNach201`.
* früher § 152 (heute § 201), OGH **RS0012381** (`ECLI:AT:OGH0002:1993:RS0012381`, 3Ob63/93; 8Ob270/00i; 2001-06-11): »Der Grund für die Verzinsung des Meistbotes liegt darin, daß mit der Erteilung des Zuschlages alle Nutzungen der Liegenschaft, aber auch alle Lasten, soweit sie nicht durch die Versteigerung erlöschen, auf den Ersteher übergehen (§ 156 EO), und daß dem Ersteher der bar zu erlegende Teil des Meistbotes nur gestundet wird. Der betreibende Gläubiger hat bei Vorlage der Versteigerungsbedingungen die Möglichkeit, zulässigerweise einen Antrag auf Verzinsung des Meistbotes mit einem höheren oder geringeren Prozentsatz als jenem, der gesetzlich vorgeschrieben ist, zu stellen (Heller-Berger-Stix4 1276; RPflSlg E 1987/75). Für die Verzinsung des Meistbotes mit einem höheren Prozentsatz ist die einhellige Zustimmung der betreibenden Gläubiger und der Hypothekargläubiger erforderlich (Heller-Berger-Stix4 1284, RPflSlg E 1987/75), nicht aber die Zustimmung des Verpflichteten, der durch eine höhere Verzinsung ohnehin begünstigt ist.« Einordnung: Rechtssatz zu früherer Gliederung und Fassung (früher § 152 = heute § 201; Fassung vom 30. 6. 2021 gelesen, `NOR40009523`: Abs 1, 2 und 4 gleich, in Abs 3 fehlte die Nachfrist von 14 Tagen). Begründet die Verzinsung vom Zuschlag an; zur früheren Fassung ohne die 14 Tage. Spannung (Novelle, siehe dort); `zinspflicht201` folgt dem geltenden Wortlaut.
* früher § 152 (heute § 201), OGH **RS0110232** (`ECLI:AT:OGH0002:1998:RS0110232`, 3Ob124/98a; 1998-06-24): »Bei Normativbedingungen ist das Meistbot bereits mit der Erteilung des Zuschlages und nicht erst mit dem Tag der Feststellung der Grundverkehrsbehörde, daß die Übertragung den Vorschriften des niederösterreichischen Grundverkehrsgesetzes entspricht, zu verzinsen.« Einordnung: Rechtssatz zu früherer Gliederung und Fassung (früher § 152 = heute § 201; Fassung vom 30. 6. 2021 gelesen, `NOR40009523`: Abs 1, 2 und 4 gleich, in Abs 3 fehlte die Nachfrist von 14 Tagen). Verzinsung auch bei Grundverkehrsrecht vom Zuschlag an; zur früheren Fassung, der Beginn ‚vom Tag der Erteilung des Zuschlags‘ ist gleich geblieben. Bestätigt `zinspflicht201` (rechnet ab dem Zuschlag, nicht ab der Wirksamerklärung).
* früher § 152 (heute § 201), OGH **RS0003109** (`ECLI:AT:OGH0002:1992:RS0003109`, 7Ob634/92; 1992-12-10): »Das Meistbot ist jenes Entgelt, gegen das dem Ersteher bei dem vom Gericht abzuschließenden publizistischen Verkaufsgeschäft die versteigerte Sache überlassen wird.« Einordnung: Betrifft das Meistbot als Entgelt (§ 333 ABGB); nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0003122** (`ECLI:AT:OGH0002:1979:RS0003122`, 1Ob574/79; 6Ob614/80; 1Ob676/86; 1986-11-17): »Das Rechtsverhältnis zwischen den Parteien und dem Gericht, bei dem ein Betrag erliegt, gehört dem öffentlichen Recht an.« Einordnung: Betrifft das öffentlich-rechtliche Verhältnis beim Gerichtserlag; nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0002148** (`ECLI:AT:OGH0002:1980:RS0002148`, 3Ob145/80; 1980-11-26): »Eine Übernahme einer Forderung im Zuge des Verteilungsverfahrens ist im übrigen überhaupt nur in Ansehung pfandrechtlich sichergestellter Forderungen rechtlich möglich.« Einordnung: Betrifft die Übernahme von Forderungen im Verteilungsverfahren; nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0003111** (`ECLI:AT:OGH0002:1969:RS0003111`, 3Ob40/69; 3Ob111/78; 1979-09-26): »Die rechtzeitige und vollständige Berichtigung des Meistbotes ist dem Ersteher überlassen.« Einordnung: Betrifft die Berichtigung als Sache des Erstehers ohne gerichtliche Aufträge; nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0003127** (`ECLI:AT:OGH0002:1971:RS0003127`, 3Ob97/71; 1971-09-15): »Im Hinblick auf § 152 Abs 2 EO ist die Bestimmung, das Vadium könne auch in eine andere als in die letzte Meistbotsrate eingerechnet werden, unzulässig.« Einordnung: Rechtssatz zu früherer Fassung (Meistbotsraten, die der geltende § 201 nicht kennt); nicht einschlägig.
* früher § 152 (heute § 201), OGH **RS0003120** (`ECLI:AT:OGH0002:1937:RS0003120`, 3Ob769/37; 3Ob21/67; 1967-04-12): »Bei Feststellung des Ausfalles am Meistbote sind ihm die Zinsen zuzurechnen, die der säumige Ersteher gemäß § 152 Abs 2 EO zu erlegen gehabt hätte.« Einordnung: Betrifft den Ausfall am Meistbot bei der Wiederversteigerung (heute §§ 205 ff); nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0003115** (`ECLI:AT:OGH0002:1938:RS0003115`, 1Ob425/38; 1938-05-28): »Die Nichtberichtigung des Meistbotes durch den Ersteher hindert grundsätzlich die Anberaumung der Verteilungstagsatzung nicht.« Einordnung: Betrifft die Anberaumung der Verteilungstagsatzung; nicht modelliert.
* früher § 152 (heute § 201), OGH **RS0003118** (`ECLI:AT:OGH0002:1926:RS0003118`, 1Ob1015/26; 1926-12-21): »Der Erlag des Meistbotes muß auf die in den Versteigerungsbedingungen festgesetzte Art erfolgen, wenn nicht unter den Beteiligten etwas anderes vereinbart wurde.« Einordnung: Rechtssatz zu früherer Fassung (Art des Erlags nach den Versteigerungsbedingungen); nicht einschlägig.
* früher § 153a (heute § 204), OGH **RS0011249** (`ECLI:AT:OGH0002:1971:RS0011249`, 1Ob166/71; 6Ob9/72; 1Ob514/78; 7Ob768/81; 8Ob507/86; 5Ob8/20t; 2020-06-23): »Eine Aufhebung der Eigentumsgemeinschaft an einem Superädifikat und der Rechtsgemeinschaft an dem Bestandrecht an der Liegenschaft, auf der das Superädifikat errichtet wurde, durch gerichtliche Feilbietung ist nur möglich, wenn bereits im Zeitpunkt des Schlusses der Verhandlung erster Instanz die Zustimmung des Grundeigentümers zum Eintritt des Erwerbs in den bestehenden Bestandvertrag mit den Miteigentümer des Superädifikates vorliegt.« Einordnung: Betrifft die Zivilteilung eines Superädifikats durch gerichtliche Feilbietung (Zustimmung des Grundeigentümers); nicht modelliert. Das Verhältnis zu § 204 in 5Ob8/20t ist nicht gelesen.
* früher § 153a (heute § 204), OGH **RS0133200** (`ECLI:AT:OGH0002:2020:RS0133200`, 5Ob8/20t; 2020-06-23): »§ 153a EO normiert eine gesetzliche Vertragsübernahme. Der Grundeigentümer kann daher dem Übergang der Rechte und Pflichten auf den Ersteher nicht mit Erfolg entgegentreten.« Einordnung: Rechtssatz zu früherer Gliederung (früher § 153a = heute § 204; Fassung vom 30. 6. 2021 gelesen, `NOR40009525`, gleicher Wortlaut). Bestätigt Satz 1 (gesetzliche Vertragsübernahme; Quelle für `eintritt204`).
* früher § 153a (heute § 204), OGH **RS0011251** (`ECLI:AT:OGH0002:1972:RS0011251`, 6Ob9/72; 8Ob507/86; 5Ob8/20t; 2020-06-23): »Aufhebung der Eigentumsgemeinschaft an einem Superädifikat.« Einordnung: Wie RS0011249; nicht modelliert.
* § 200, OGH **RS0002844** (`ECLI:AT:OGH0002:1934:RS0002844`, 1Ob225/34; 2Ob419/54; 3Ob114/85; 3Ob135/88; 3Ob167/26v; 2026-10-28): »Das Exekutionsgericht kann den betreibenden Gläubiger zum Erlage eines Vorschusses auf die Kosten der Liegenschaftsschätzung mit der Androhung auffordern, es werde im Falle des Nichterlages angenommen werden, daß der betreibende Gläubiger mit der Einstellung der Exekution gemäß § 200 Z 3 EO einverstanden sei.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0001493** (`ECLI:AT:OGH0002:1966:RS0001493`, 3Ob135/66; 3Ob96/26b; 2026-06-23): »Nach Beginn der Versteigerung ist auch eine Einstellung der Exektution nach § 39 Abs 1 Z 6 EO nicht mehr zulässig.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0003034** (`ECLI:AT:OGH0002:1967:RS0003034`, 8Ob361/66; 6Ob78/69; 6Ob131/71; 1Ob96/72; 1Ob753/76; 8Ob528/85; 4Ob2328/96y; 7Ob2368/96b; 4Ob103/20f; 2020-08-11): »Auch dann, wenn der Verpflichtete den betreibenden Gläubiger dadurch befriedigt, dass er den geschuldeten Betrag einschließlich der Exekutionskosten dem Vollstreckungsorgan übergibt, um die Durchführung des angeordneten exekutiven Verkaufes der gepfändeten Gegenstände hintanzuhalten und die Einstellung der Exekution zu erwirken, liegt eine inkongruente Deckung nicht vor.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0125153** (`ECLI:AT:OGH0002:2009:RS0125153`, 3Ob50/09p; 2009-06-23): »Die rechtskräftige Anordnung einer erneuten Versteigerung nach § 19 Abs 3 TirGVG hat nicht zur Folge, dass der betreibende Gläubiger wiederum bis zum Beginn der Versteigerung nach § 200 Z 3 EO von der Exekution abstehen könnte.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0002965** (`ECLI:AT:OGH0002:1967:RS0002965`, 3Ob5/67; 1Ob16/91; 3Ob32/02f; 2003-03-26): »Nach Abberaumung des Versteigerungstermins sind auch solche Übernahmsanträge zu berücksichtigen, die später als acht Tage nach dem für die Versteigerung in Aussicht genommenen Termin eingebracht worden sind.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0003004** (`ECLI:AT:OGH0002:1962:RS0003004`, 3Ob27/62; 3Ob285/97a; 1997-10-15): »Bei Fortsetzung des Verkaufsverfahrens muß die Sechsmonatsfrist im Zeitpunkt der Beschlußfassung abgelaufen sein (daß der Antrag früher gestellt wurde, schadet nicht).« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0108641** (`ECLI:AT:OGH0002:1997:RS0108641`, 3Ob285/97a; 1997-10-15): »Hat der Gläubiger nur einen Teil seines vollstreckbaren Anspruches mit Exekution durch Zwangsversteigerung einer Liegenschaft betrieben, diese aber in der Folge mit den Wirkungen des § 200 Z 3 EO eingestellt, gilt die Sperrfrist auch für den Fall, daß er um einen weiteren Teil seiner vollstreckbaren Forderung durch Zwangsversteigerung auf dieselbe Liegenschaft betreibt.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0002982** (`ECLI:AT:OGH0002:1954:RS0002982`, 3Ob111/54 (3Ob112/54); 3Ob79/70; 3Ob136/73; 3Ob137/73; 3Ob166/93; 1993-10-20): »Der Ausspruch des Gerichtes, daß das Exekutionsverfahren gemäß §§ 200 Z 3, 282 EO eingestellt ist, hat nur deklarative Bedeutung und ist unanfechtbar.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 200, OGH **RS0002305** (`ECLI:AT:OGH0002:1973:RS0002305`, 3Ob137/73; 3Ob135/84; 3Ob166/93; 1993-10-20): »Beschlüsse auf Einstellung des Verkaufsverfahrens sind nur dann anfechtbar, wenn sie bereits formell nicht durch § 280 Abs 2 EO gedeckt und daher vom Rechtsmittelausschluß des 6.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 200 = heute § 148, Einstellung; Bankgarantie, inkongruente Deckung und Übernahmsanträge ebenso aus der früheren Gliederung); nicht einschlägig.
* § 201, OGH **RS0000007** (`ECLI:AT:OGH0002:1972:RS0000007`, 3Ob44/72; 1972-04-20): »Bei der Anwendung der exekutionsrechtlichen Schutzbestimmungen kommt es im allgemeinen nur darauf an, ob die gesetzlichen Voraussetzungen objektiv gegeben sind, nicht aber auch darauf, ob der Verpflichtete diese Maßnahme aus wirtschaftlichen oder sonstigen Erwägungen auch wirklich verdient.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 201: Zwangsverwaltung statt Versteigerung auf Antrag des Verpflichteten); nicht einschlägig.
* § 201, OGH **RS0002958** (`ECLI:AT:OGH0002:1972:RS0002958`, 3Ob44/72; 1972-04-20): »Verzicht des Schuldners im voraus auf die ihm gemäß § 201 Abs 1 EO als Verpflichteten zustehenden Antragsrechte ist unzulässig.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 201: Zwangsverwaltung statt Versteigerung auf Antrag des Verpflichteten); nicht einschlägig.
* § 201, OGH **RS0001833** (`ECLI:AT:OGH0002:1972:RS0001833`, 3Ob44/72; 1972-04-20): »"Kann" ist nicht als Ermessensbestimmung auszulegen.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 201: Zwangsverwaltung statt Versteigerung auf Antrag des Verpflichteten); nicht einschlägig.
* § 201, OGH **RS0002913** (`ECLI:AT:OGH0002:1937:RS0002913`, 3Ob1070/36; 1937-01-19): »Die Begünstigung des § 201 EO geht weder durch Zahlungsverzug und Terminverlust noch dadruch verloren, daß sich der Gläubiger neben der bedungenen fortlaufenden Abstattung das Recht auf Einforderung des ganzen Kapitals vorbehielt.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 201: Zwangsverwaltung statt Versteigerung auf Antrag des Verpflichteten); nicht einschlägig.
* § 202, OGH **RS0002965** (`ECLI:AT:OGH0002:1967:RS0002965`, 3Ob5/67; 1Ob16/91; 3Ob32/02f; 2003-03-26): »Nach Abberaumung des Versteigerungstermins sind auch solche Übernahmsanträge zu berücksichtigen, die später als acht Tage nach dem für die Versteigerung in Aussicht genommenen Termin eingebracht worden sind.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher §§ 202 ff: Übernahmsantrag); nicht einschlägig.
* § 202, OGH **RS0002963** (`ECLI:AT:OGH0002:1991:RS0002963`, 1Ob16/91; 1991-06-05): »Die im § 202 Abs 1 zweiter Satz EO vorgesehene Befristung knüpft die Unzulässigkeit der dort zeitlich näher eingeordneten Einstellungsanträge nicht an anberaumt gewesene, sondern an anberaumte Termine.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher §§ 202 ff: Übernahmsantrag); nicht einschlägig.
* § 202, OGH **RS0002961** (`ECLI:AT:OGH0002:1991:RS0002961`, 1Ob16/91; 1991-06-05): »Weist das Erstgericht einen Übernahmsantrag gesetzwidrigerweise zurück und wird die rechtliche Position des Übernahmswerber dadurch vereitelt, daß der Verpflichtete das Exekutionsobjekt verkaufte und die Einstellung der Exekution gemäß § 40 EO erwirkte, ehe noch das Exekutionsgericht über den Übernahmsantrag der Klägerin nach Aufhebung seines Zurückweisungsbeschlusses durch das Rekursgericht neuerlich entschied ist der dem Übernahmswerber hiedurch entstandene Schaden nicht als entgangener Gewinn, sondern als positiver Schaden zu beurteilen.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher §§ 202 ff: Übernahmsantrag); nicht einschlägig.
* § 203, OGH **RS0128151** (`ECLI:AT:OGH0002:2012:RS0128151`, 3Ob126/12v; 2012-08-08): »Die Aufschiebung des Zwangsversteigerungsverfahrens nach § 203 EO setzt voraus, dass im parallel geführten Fahrnisexekutionsverfahren bereits Sachen gepfändet wurden, die die betriebene Forderung voraussichtlich decken werden.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 203: Aufschiebung bei ausreichender Fahrnisexekution); nicht einschlägig.
* § 204, OGH **RS0107697** (`ECLI:AT:OGH0002:1997:RS0107697`, 3Ob4/97b; 5Ob81/98t; 7Ob164/01w; 4Ob172/03b; 3Ob156/06x; 8Ob95/25s; 3Ob51/26k; 2026-04-29): »Auch eine befristete Bankgarantie ist als Sicherheitsleistung geeignet, wenn sie weder zusätzliche Bedingungen noch Effektivklauseln enthält.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.
* § 204, OGH **RS0002402** (`ECLI:AT:OGH0002:1985:RS0002402`, 3Ob89/85; 3Ob93/87; 3Ob88/89; 3Ob126/89; 3Ob37/90; 3Ob205/93; 3Ob211/05h; 3Ob38/11a; 3Ob154/10h; 3Ob65/11x; 3Ob46/13f; 3Ob208/15g; 3Ob10/17t; 3Ob251/18k; 2019-02-20): »Nach herrschender Auffassung handelt es sich bei der Sonderregelung des § 81 Z 4 EO um eine Ausnahmeregel, von der nur sparsamster Gebrauch gemacht werden darf.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.
* § 204, OGH **RS0002966** (`ECLI:AT:OGH0002:1991:RS0002966`, 1Ob16/91; 1991-06-05): »Der Übernahmswerber hat Anspruch auf Genehmigung seines Anbotes, sofern es den gesetzlichen festgelegten Bedingungen entspricht, so daß bei einer Verletzung von Vorschriften der EO und einem dadurch bei ihm eingetretenen Schaden der Rechtswidrigkeitszusammenhang gegeben ist.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.
* § 204, OGH **RS0002710** (`ECLI:AT:OGH0002:1972:RS0002710`, 3Ob137/72; 1972-12-07): »Zur Überprüfbarkeit eines Übernahmsantrages bedarf es einer Ermittlung und Feststellung des Schätzwertes.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.
* § 204, OGH **RS0002968** (`ECLI:AT:OGH0002:1950:RS0002968`, 1Ob642/50; 3Ob482/31; 1950-11-22): »Hält der Freihandkäufer sein Anbot trotz ordnungsgemäßer Ladung zu einem Termin zur Durchführung der Übernahme nicht ein, so verfällt die Sicherheitsleistung.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.
* § 204, OGH **RS0002980** (`ECLI:AT:OGH0002:1932:RS0002980`, 2Ob298/32; 1932-03-23): »Das Bestehen eines verbücherten Wiederkaufsrechtes bildet keinen Grund zur Aufschiebung der Zwangsversteigerung.« Einordnung: Rechtssatz zu früherer Gliederung, anderer Inhalt (früher § 204: Übernahmsantrag; RS0107697 und RS0002402 betreffen Sicherheitsleistung und § 81 Z 4); nicht einschlägig.

## Spannungen

### Ohne Anrechnung nur bei Vorrang vor allen Pfandrechten
**Art:** Einschränkung

**Wortlaut:** § 200 Abs 1 Satz 1 EO: „Dienstbarkeiten, Ausgedinge und andere Reallasten, denen der Vorrang vor dem Befriedigungsrecht eines betreibenden Gläubigers oder einem eingetragenen Pfandrecht zukommt, sind vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen.“ (`NOR40233701`)

**Rechtsprechung:** OGH RS0116368, 3 Ob 318/01p (zuletzt 1 Ob 173/16x, 19. 10. 2016): »Auch im Geltungsbereich der EO-Novelle 2000 ist an der bisherigen Rechtsprechung zu § 150 Abs 1 EO festzuhalten, dass eine im Grundbuch eingetragene Dienstbarkeit nur dann ohne Anrechnung auf das Meistbot zu übernehmen ist, wenn sie allen einverleibten Pfandrechten im Rang vorangeht.« Dazu OGH RS0002872, 3 Ob 102/84 (zuletzt 3 Ob 85/07g, 16. 8. 2007): Vorrang vor dem besten betreibenden Gläubiger genügt, wenn die Last ‚zwar anderen Pfandrechten nachstehen, aber durch die Überweisung derartiger Lasten an den Ersteher ohne Anrechnung auf das Meistbot nach Lage des Falles eine Benachteiligung der vorangehenden Gläubiger nicht bewirkt wird‘ (gleich RS0003020).

**Modell:** `ohneAnrechnungNach200` rechnet beide Sichten: Nach dem Wortlaut beide Lesarten von ‚eines … oder einem‘ (`Lesart200`, gleich, dann dieser Ausgang, sonst `offen`), nach der Rechtsprechung Vorrang vor allen, sonst bei Vorrang vor allen betreibenden Gläubigern die Wertung keineBenachteiligung. `ohneAnrechnung200_beispiele` zeigt den Unterschied (Rang 3 zwischen Pfandrecht und betreibendem Gläubiger), `ohneAnrechnung200_vorAllen` den gemeinsamen Teil für alle Eingaben.

### Öffentlich-rechtliche Lasten sind ohne Anrechnung zu übernehmen
**Art:** Ergänzung

**Wortlaut:** § 200 Abs 1 Satz 1 EO: „Dienstbarkeiten, Ausgedinge und andere Reallasten, denen der Vorrang vor dem Befriedigungsrecht eines betreibenden Gläubigers oder einem eingetragenen Pfandrecht zukommt, sind vom Ersteher ohne Anrechnung auf das Meistbot zu übernehmen.“ (`NOR40233701`)

**Rechtsprechung:** OGH RS0002973, 2 Ob 730/33 (zuletzt 3 Ob 135/88, 25. 1. 1989): »Die Vorschrift des § 150 EO bezieht sich nur auf privatrechtliche Lasten; öffentlich-rechtliche Dienstbarkeiten sind ohne Anrechnung auf das Meistbot zu übernehmen.« Ebenso RS0002976 (Verpflichtungen aus der Bauordnung).

**Modell:** `Art200.oeffentlich`: nach dem Wortlaut ‚nicht geregelt‘ (eine Rangordnung, an die Abs 1 anknüpft, hat die öffentlich-rechtliche Last nicht), nach der Rechtsprechung `besteht`; `ohneAnrechnung200_beispiele` zeigt den Unterschied (`offen`).

### Der Buchberechtigte als Ersteher ist vom Erlag seines Anteils zu befreien
**Art:** Ergänzung

**Wortlaut:** § 201 Abs 1 Satz 3 EO: „Der zu erlegende Betrag vermindert sich um jene Beträge, die auf Forderungen von Pfandgläubigern, die aus dem Meistbote voraussichtlich zum Zug gelangen und mit der Übernahme der Schuld durch den Ersteher einverstanden sind oder auf pfandrechtlich sichergestellte Forderungen, Dienstbarkeiten, Ausgedinge und andere Reallasten, die vom Ersteher in Anrechnung auf das Meistbot übernommen werden müssen, entfallen.“ (`NOR40237162`)

**Rechtsprechung:** OGH RS0118254, 3 Ob 196/03z, 22. 10. 2003: »Es stellt einen Fall der Verminderung des bar zu erlegenden Betrags dar, wenn ein bei der Versteigerung zum Zuge kommender Buchberechtigter die Liegenschaft ersteht.« Er ist auf Antrag vom Erlag jenes Teils zu befreien, der zweifelsfrei zur Befriedigung seiner eigenen Ansprüche dient; maßgebend ist der Grundbuchstand (RS0130084). Zur früheren Fassung (§ 152 Abs 1 Satz 3 aF, `NOR40009523`, gleicher Wortlaut).

**Modell:** `zuErlegenNach201` rechnet beide Sichten: nach dem Wortlaut `zuErlegen201`, nach der Rechtsprechung zusätzlich abzüglich des eigenen Anteils (Eingabe). `zuErlegenNach201_beispiel` zeigt den Unterschied. Beträge lassen sich nicht wie `Ausgang` zu `offen` verbinden; die Sichten bleiben getrennt.

### Zinsen erst nach 14 Tagen (Novelle 2021)
**Art:** Novelle

**Wortlaut:** § 201 Abs 3 Satz 1 EO: „Wird das Meistbot nicht binnen 14 Tagen nach Erteilung des Zuschlags erlegt, so hat der Ersteher das Meistbot, soweit es nicht auf Forderungen und Lasten aufzurechnen ist, vom Tag der Erteilung des Zuschlags bis zum Erlag mit 4% zu verzinsen.“ (`NOR40237162`)

**Rechtsprechung:** OGH RS0012381, 3 Ob 63/93 (zuletzt 8 Ob 270/00i, 11. 6. 2001): »Der Grund für die Verzinsung des Meistbotes liegt darin, daß mit der Erteilung des Zuschlages alle Nutzungen der Liegenschaft, aber auch alle Lasten, soweit sie nicht durch die Versteigerung erlöschen, auf den Ersteher übergehen (§ 156 EO), und daß dem Ersteher der bar zu erlegende Teil des Meistbotes nur gestundet wird.« Zur früheren Fassung (§ 152 Abs 3 aF, `NOR40009523`: ‚Der Ersteher hat das Meistbot … vom Tag der Erteilung des Zuschlags bis zum Erlag mit 4% zu verzinsen‘, ohne Nachfrist).

**Modell:** `zinspflicht201` folgt dem geltenden Wortlaut (keine Zinsen bei Erlag binnen 14 Tagen); die Rechtssätze zur früheren Fassung sind keine eigene Sicht. Der Beginn ‚vom Tag der Erteilung‘ ist gleich geblieben, auch bei Grundverkehrsrecht (RS0110232); `zinspflicht201_grenze` zeigt die Grenze am 14. Tag.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚eines … oder einem‘ (§ 200 Abs 1 Satz 1):** Vorrang vor allen Befriedigungsrechten und Pfandrechten oder vor mindestens einem: `Lesart200`, beide gerechnet (`vorrang200_lesarten`: vor allen ist enger).
* **Grundlage der Zinsen (§ 201 Abs 3 Satz 1):** ‚soweit es nicht auf Forderungen und Lasten aufzurechnen ist‘ nennt das erlegte Vadium nicht: `Lesart201`, beide gerechnet (`zinsbasis201_lesarten`).
* **Rundung und Zinsjahr (§ 201 Abs 3 Satz 1, § 202 Abs 2 Satz 2):** Die EO sagt nicht, wie auf Cent gerundet wird: `Rundung201` (beide liegen höchstens einen Cent auseinander, `zinsen201_rundung`); das Jahr zu 365 Tagen ist Annahme.
* **Grundverkehr beim Übernahmebetrag (§ 202 Abs 1 Satz 1):** § 202 übernimmt den Beginn mit der Wirksamerklärung nach § 201 Abs 1 Satz 2 nicht. Das Modell folgt dem Wortlaut (`rechtzeitig202_grundverkehr` zeigt die Abweichung, `rechtzeitig202_wie_201` die Gleichheit ohne Grundverkehrsrecht).
* **Fristen ohne eigene Verschiebungsregel:** Ob ein Fristende an einem freien Tag rückt, sagt § 201 nicht selbst. Der Erlag des Meistbots (Abs 1) ist die Zahlung des Kaufpreises, dieselbe, an die Abs 3 die Zinsen knüpft; ob seine Frist verfahrensrechtlich oder materiell ist, lässt sich bestreiten. Das Modell rechnet sie materiell (`fristEnde201`, `Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt es offen (`rechtzeitig201_feiertag`, `rechtzeitig201_karfreitag`). Gegenlesart: Erlegt wird bei Gericht im laufenden Verfahren, dann rückte auch der Karfreitag fest (§ 126 Abs 2 ZPO über § 78 Abs 1 EO). Dasselbe gilt für den Übernahmebetrag (§ 202 Abs 1). Ebenso die 14 Tage, nach denen die Zinspflicht beginnt (Abs 3, `zinspflicht201_grenze`).
* **Verspätete Erklärung (§ 200 Abs 1a):** § 144 Abs 2 sagt nicht, was eine Erklärung nach 14 Tagen bewirkt; `erklaert200` gibt `offen` (wie `Schaetzung140.erklaerung144`: `nichtGeregelt`, kein ‚nur‘), die nachfolgende Energie-Dienstbarkeit ist dann offen.
* **‚halbjährig‘ und ‚vier von Hundert‘ (§ 203 Abs 1):** Kündigungsfrist von sechs Monaten (Annahme); die Leistungen im Jahr bezogen auf das Kapital der Forderung (Annahme), ‚übersteigen‘ heißt mehr als 4 % (`kuendigung203_grenze`).
* **Teildeckung eines Bestandrechts (§ 200 Abs 1 Satz 2 mit Abs 3):** Ein eingetragenes Bestandrecht ist unteilbar; ob es bei einer Deckung über null, aber unter seinem Wert (‚nur insoweit … als sie … Deckung finden‘) zu übernehmen ist, entscheidet der Text nicht: `Teildeckung200`, beide gerechnet (`bestand200`, `gedeckt200_lesarten`). Nach Wert null fragt das Modell nicht (dann gilt das Recht nur nach `Teildeckung200.volleDeckung` als gedeckt).
* **‚Liegenschaft‘ und § 238:** Abs 2 (Löschung im Buch) und Abs 1a (über § 144 Abs 2) rechnen beim Anteil, beim Superädifikat und beim Baurecht über `Versteigerung133.liegenschaft238`.

## Befunde

* **Grundtypen für §§ 205 ff:** `Abzug201` und `abzug201` (Posten, die den Erlag mindern), `zuErlegen201` (zu erlegender Betrag, `none` bei Posten über dem Meistbot), `inAnrechnung200` (übernommener Betrag einer nachfolgenden Last), `rechtzeitig201` und `fristEnde201` (Erlagsfrist), `zinspflicht201`, `zinsbasis201` und `zinsen201` (Zinsen), `ohneAnrechnung200` (Lasten ohne Anrechnung).
* **Zu erlegender Betrag (`zuErlegen201_grenzen`, `zuErlegen201_ohne_rueckstand_und_gebuehr`):** Für alle Eingaben nie mehr als das Meistbot, und mit Minderungen und Vadium deckt er es ganz; Rückstände, Kosten und Übertragungsgebühren ändern ihn nie. Ein Vadium über dem Rest ergibt null (`zuErlegen201_grenze`).
* **Vadium wie § 180 (`erlegt201_wie_180`):** Genügt das Vadium nach `Termin177.erlagGenuegt180`, mindert es den Erlag für alle Eingaben mindestens um das Vadium nach § 179 Abs 1.
* **Fristen (`rechtzeitig201_feiertag`, `zinspflicht201_grenze`):** Rechtskraft am 8. 10. 2026: Ende am Feiertag 8. 12., verschoben auf den 9. 12.; Zinsen ab dem 15. Tag nach dem Zuschlag.
* **Lesart und Rechtsprechung zum Vorrang (`ohneAnrechnung200_vorAllen`):** Mit Vorrang vor allen Pfandrechten ist eine private Last nach allen Lesarten und Sichten ohne Anrechnung zu übernehmen.
* **Säumnis aus der gesetzlichen Frist (`saeumnis201_wie_190_191`, `saeumnis201_feiertag`):** `nichtSaeumig201` rechnet die Säumnis des Erstehers aus der Frist des § 201 Abs 1; `antrag190Nach201` und `einfluss191Nach201` geben für alle Eingaben bei feststehender Säumnis dieselbe Antwort wie `Verwaltung188.antragNach190` und `Verwaltung188.einfluss191` mit der Säumnis als Tatsache. Verwaltung188 kann dieses Modul nicht importieren (Zuschlag182 importiert Verwaltung188); dort bleibt die Säumnis Tatsache.
* **Erklärung wie § 144 (`erklaert200_wie_144`):** Für alle Eingaben ist eine abgegebene Erklärung genau dann wirksam (`ja`), wenn `Schaetzung140.erklaerung144` `besteht` gibt, und nie `nein`; verspätet (dort `nichtGeregelt`) ist sie `offen`.
* **Bestandrecht bei Teildeckung, nachgezogen mit EO Paket 12 (`gedeckt200_lesarten`, `bestand200_beispiele`):** Bisher ließ `bestand200` den Ersteher ein eingetragenes Bestandrecht schon bei einer Deckung über null übernehmen; `Dienstbarkeit224.bestand227` (§ 227 Abs 2) verlangte volle Deckung. Beide nehmen jetzt die Lesart `Teildeckung200` (bisheriges Verhalten: `Teildeckung200.jedeDeckung`); für alle Eingaben und beide Lesarten passen sie zusammen (`Dienstbarkeit224.bestand200_und_227`).
* **Zuschlag unter Vorbehalt (`beginn201_wie_183`):** Die Erlagsfrist beginnt für alle Eingaben genau dann mit der Wirksamerklärung, wenn `Zuschlag182.art183` den Zuschlag unter Vorbehalt gibt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`); nach einem Beitritt kommt es auf den Antrag des führenden betreibenden Gläubigers an (§ 502 Abs 5). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung wie `EO.Termin177`: Pflicht, Befugnis oder Rechtsfolge = `besteht`; ausdrücklich verneint (‚nur insoweit‘, ‚ohne Anspruch‘, ‚dürfen nicht‘) = `ausgeschlossen`; Norm schweigt = ‚nicht geregelt‘; ‚kann … wenn‘ ohne Umkehrschluss.
* Beträge in Cent; Ränge im Grundbuch als Zeitpunkt des Einlangens (Zahl, wie `GBG.Rangordnung`); die Deckung einer Last nach ihrem Rang ist Eingabe (die Verteilung rechnen §§ 209 ff).
* Eine abweichende Festlegung nach § 146 Abs 1 Z 4 (`Schaetzung140.festlegung146`) liest dieses Modul nicht; es rechnet die gesetzliche Regel.

## Mutationstest

`tools/mutiere.py`, 21. Dezember 2026, `-j 1`: 153 Mutanten, 118 gültig, 113 getötet, 5 überlebt, 35 ungültig (Fehler in einer Definition). Den Ersatzwert in `erlegt201` bindet `erlegt201_beispiele`. Die fünf Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `ohneAnrechnungNach200` und `ohneAnrechnung200` (`beide5b` ist symmetrisch) und von `inAnrechnung200` in `bestand200` (das Minimum ist symmetrisch); in `zinsen201` 36 498 statt 36 499 beim Aufrunden (der Zähler basis mal 4 mal Tage ist gerade, sein Rest bei Division durch 36 500 also nie 1, und nur dann unterscheiden sich beide).

Nachlauf für die Säumnis (`--def nichtSaeumig201 --def antrag190Nach201 --def einfluss191Nach201`, `-j 1`): 25 Mutanten, 16 gültig, 13 getötet, 3 überlebt, 9 ungültig. Die drei Überlebenden sind gleichwertig: vertauschte Argumente von `beide5b` in `antrag190Nach201` und `einfluss191Nach201` (symmetrisch) und ‚<‘ statt ‚≤‘ beim Erlag in `nichtSaeumig201` (am selben Tag sind Erlag und Tag derselbe Tag).

Nachlauf nach dem Review (verspätete Erklärung `offen`; `--def erklaert200 --def nachfolgend200`, `-j 1`): 9 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 2 ungültig. Ein Zweig `ausgeschlossen → nein` in `erklaert200` überlebte zuerst gleichwertig (`erklaerung144` gibt nie `ausgeschlossen`) und ist entfernt.

Nachlauf mit EO Paket 12 (Lesart `Teildeckung200`; `--def bestand200 --def gedeckt200`, `-j 1`): 15 Mutanten, 13 gültig, 12 getötet, 1 überlebt, 2 ungültig. Der Überlebende ist gleichwertig: vertauschte Argumente von `inAnrechnung200` in `gedeckt200` bei `Teildeckung200.jedeDeckung` (das Minimum ist symmetrisch).

## Nicht modelliert

Nicht abgebildet sind unverbücherte, offenkundige Dienstbarkeiten (RS0108175, RS0003056, RS0003064, RS0002949; ihr Rang ist nur Eingabe), die Wirkung der Löschung im Grundbuch, die Entschädigung für ein Wiederkaufsrecht aus anderen Mitteln, die Exekution nach § 202 Abs 2 Satz 3 im Einzelnen und der wichtige Grund nach § 204 Satz 2 (Wertung).

* @nicht-modelliert p201/abs4/satz2: ‚(Anm.: Abs. 5 aufgehoben durch BGBl. I Nr. 59/2000)‘, kein geltender Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 200, 201, 202, 203, 204 EO, OGH RS0116368, RS0002872, RS0002973, RS0118254 | `ohneAnrechnung200_vorAllen`, `erklaert200_wie_144`, `zuErlegen201_grenzen`, `zuErlegen201_ohne_rueckstand_und_gebuehr`, `erlegt201_wie_180`, `rechtzeitig201_feiertag`, `zinspflicht201_grenze`

namespace AustrianLawLean.EO.Lasten200

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Versteigerung133 (liegenschaft238)
open AustrianLawLean.EO.Termin177 (Vadium180 Sicherheit179)
open AustrianLawLean.ABGB.BestandAufhebung (Lage1121 lage1121)

/-! ## Übernahme von Lasten (§ 200) -/

/-- Was ‚Vorrang vor dem Befriedigungsrecht eines betreibenden Gläubigers oder einem eingetragenen Pfandrecht‘ (§ 200 Abs 1 Satz 1) verlangt (Lesart, keine Voreinstellung). -/
inductive Lesart200 where
  /-- Vorrang vor jedem Befriedigungsrecht eines betreibenden Gläubigers und jedem eingetragenen Pfandrecht. -/
  | vorAllen
  /-- Vorrang vor mindestens einem davon (‚eines … oder einem‘). -/
  | vorEinem
  deriving DecidableEq, Repr

/-- **§ 200 Abs 1 Satz 1 (Rang, je Lesart):** Kommt der Last (Rang als Zeitpunkt des Einlangens, `GBG.Rangordnung.geht_vor`) der Vorrang zu? Verglichen wird mit den Befriedigungsrechten der betreibenden Gläubiger und den eingetragenen Pfandrechten. Ohne betreibenden Gläubiger gibt es keine Versteigerung, von der aus der Vorrang zu bestimmen wäre: `none`.
    * @key p200/abs1/satz1 -/
def vorrang200 (l : Lesart200) (rang : Nat) (betreibende pfandrechte : List Nat) : Option Bool :=
  if betreibende.isEmpty then none
  else some (match l with
    | .vorAllen => (betreibende ++ pfandrechte).all (fun r => GBG.Rangordnung.geht_vor rang r)
    | .vorEinem => (betreibende ++ pfandrechte).any (fun r => GBG.Rangordnung.geht_vor rang r))

/-- Die Art der Last (§ 200 Abs 1, 1a und 3, § 1121 ABGB). -/
inductive Art200 where
  /-- Eine Dienstbarkeit; das Feld sagt, ob sie der leitungsgebundenen Energieversorgung dient (Abs 1a). -/
  | dienstbarkeit (energie : Bool)
  /-- Ein Ausgedinge. -/
  | ausgedinge
  /-- Eine andere Reallast. -/
  | reallast
  /-- Ein bücherlich eingetragenes Bestandrecht (Abs 3: ‚gleich einer Dienstbarkeit zu behandeln‘ nach § 1121 Satz 1 ABGB). -/
  | bestandrecht
  /-- Eine öffentlich-rechtliche Last, etwa eine Verpflichtung aus der Bauordnung (RS0002973, RS0002976). -/
  | oeffentlich
  deriving DecidableEq, Repr

/-- Die Erklärung des aus einer Energie-Dienstbarkeit Berechtigten nach § 144 Abs 2 (Tatsachen): der Tag der Zustellung des Schätzgutachtens und der Tag der Erklärung (`none`: keine Erklärung). -/
structure Erklaerung200 where
  /-- Zustellung des Schätzgutachtens an den Berechtigten. -/
  zustellung : KalenderTag
  /-- Tag der unwiderruflichen Erklärung. -/
  erklaert : Option KalenderTag
  deriving DecidableEq, Repr

/-- **§ 200 Abs 1a mit § 144 Abs 2:** Hat der Berechtigte unwiderruflich erklärt, den Wert der Dienstbarkeit zu zahlen? Rechnet über `Schaetzung140.erklaerung144` (binnen 14 Tagen ab Zustellung des Schätzgutachtens, Gegenstand über § 238): wirksam `ja`, am offenen Fristende `offen`. Eine verspätete Erklärung (nach den 14 Tagen) gibt `erklaerung144` nur `nichtGeregelt`: Was sie bewirkt, sagt § 144 Abs 2 nicht, und Abs 1a verlangt nur, dass der Berechtigte ‚erklärt hat‘; daher `offen`. Keine Erklärung: `nein`. Erklärung vor der Zustellung: `none`.
    * @key p200/abs1a -/
def erklaert200 (g : Gegenstand97) (k : Fristkalender) (e : Erklaerung200) : Option Wertung :=
  match e.erklaert with
  | none => some .nein
  | some t => (Schaetzung140.erklaerung144 g true k e.zustellung t).map fun a =>
      match a with
      | .besteht => .ja
      | _ => .offen

/-- **§ 200 Abs 1 Satz 2 und Abs 1a:** Ist eine Last ohne Vorrang trotzdem ohne Anrechnung auf das Meistbot zu übernehmen? Eine nachfolgende Last ist ‚nur insoweit zu übernehmen, als sie … in der Verteilungsmasse Deckung‘ findet (Satz 2), also aus dem Meistbot und in Anrechnung darauf (§ 201 Abs 1 Satz 3): ohne Anrechnung `ausgeschlossen`. Ausnahme Abs 1a: Die nachfolgende Energie-Dienstbarkeit ist ohne Anrechnung zu übernehmen, wenn der Berechtigte erklärt hat (`erklaert200`): `besteht`, offen (auch nach verspäteter Erklärung) `offen`; ohne Erklärung bleibt es bei Satz 2. `none` wie `erklaert200`.
    * @key p200/abs1/satz2
    * @key p200/abs1a -/
def nachfolgend200 (g : Gegenstand97) (k : Fristkalender) (a : Art200) (e : Erklaerung200) : Option Ausgang :=
  match a with
  | .dienstbarkeit true => (erklaert200 g k e).map fun w =>
      match w with
      | .ja => .besteht
      | .offen => .offen
      | .nein => .ausgeschlossen
  | _ => some .ausgeschlossen

/-- **§ 200 Abs 1 und 1a, Abs 3 mit § 1121 ABGB (Wortlaut, je Lesart):** Ist die Last vom Ersteher **ohne Anrechnung** auf das Meistbot zu übernehmen? Mit Vorrang (`vorrang200`): `besteht` (Satz 1); sonst `nachfolgend200`. Das eingetragene Bestandrecht ist nach § 1121 Satz 1 ABGB (über Abs 3) ‚gleich einer Dienstbarkeit‘ zu behandeln. Zur öffentlich-rechtlichen Last sagt § 200 nichts: nicht geregelt. `none` wie `vorrang200` und `erklaert200`.
    * @key p200/abs1/satz1
    * @key p200/abs1/satz2
    * @key p200/abs1a
    * @key p200/abs3 -/
def ohneAnrechnungLesart200 (l : Lesart200) (g : Gegenstand97) (k : Fristkalender) (a : Art200) (rang : Nat)
    (betreibende pfandrechte : List Nat) (e : Erklaerung200) : Option Ausgang :=
  match a with
  | .oeffentlich => some .nichtGeregelt
  | _ =>
    match vorrang200 l rang betreibende pfandrechte with
    | none => none
    | some true => some .besteht
    | some false => nachfolgend200 g k a e

/-- **§ 200 Abs 1 und 1a (je Sicht):** Ist die Last ohne Anrechnung auf das Meistbot zu übernehmen? Wortlaut: beide Lesarten von ‚eines … oder einem‘ (`ohneAnrechnungLesart200`), gleich, dann dieser Ausgang, sonst `offen`. Rechtsprechung (RS0116368, RS0002872, RS0003020, RS0002973): Vorrang vor **allen** Pfandrechten; steht die Last vor allen betreibenden Gläubigern, aber hinter einem anderen Pfandrecht, nur dann, wenn die vorangehenden Gläubiger dadurch nicht benachteiligt werden (Wertung: `ja` `besteht`, `offen` `offen`, `nein` wie die nachfolgende Last); öffentlich-rechtliche Lasten immer (`besteht`). `none` wie `vorrang200` und `erklaert200`.
    * @key p200/abs1/satz1 -/
def ohneAnrechnungNach200 (s : Sicht5b) (g : Gegenstand97) (k : Fristkalender) (a : Art200) (rang : Nat)
    (betreibende pfandrechte : List Nat) (e : Erklaerung200) (keineBenachteiligung : Wertung) : Option Ausgang :=
  match s with
  | .wortlaut =>
    match ohneAnrechnungLesart200 .vorAllen g k a rang betreibende pfandrechte e,
      ohneAnrechnungLesart200 .vorEinem g k a rang betreibende pfandrechte e with
    | some x, some y => some (beide5b x y)
    | _, _ => none
  | .rechtsprechung =>
    match a with
    | .oeffentlich => some .besteht
    | _ =>
      match vorrang200 .vorAllen rang betreibende pfandrechte with
      | none => none
      | some true => some .besteht
      | some false =>
        if betreibende.all (fun r => GBG.Rangordnung.geht_vor rang r) then
          match keineBenachteiligung with
          | .ja => some .besteht
          | .offen => some .offen
          | .nein => nachfolgend200 g k a e
        else nachfolgend200 g k a e

/-- **§ 200 Abs 1 und 1a (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie dort.
    * @key p200/abs1/satz1 -/
def ohneAnrechnung200 (g : Gegenstand97) (k : Fristkalender) (a : Art200) (rang : Nat) (betreibende pfandrechte : List Nat)
    (e : Erklaerung200) (keineBenachteiligung : Wertung) : Option Ausgang :=
  match ohneAnrechnungNach200 .wortlaut g k a rang betreibende pfandrechte e keineBenachteiligung,
    ohneAnrechnungNach200 .rechtsprechung g k a rang betreibende pfandrechte e keineBenachteiligung with
  | some x, some y => some (beide5b x y)
  | _, _ => none

/-- **§ 200 Abs 1 Satz 2:** Mit welchem Betrag (Cent) ist eine nachfolgende Last in Anrechnung auf das Meistbot zu übernehmen? ‚nur insoweit …, als sie nach der ihnen zukommenden Rangordnung in der Verteilungsmasse Deckung finden‘: der Wert der Last (Kapitalbetrag, § 143 Abs 1 Satz 2), höchstens die Deckung nach ihrem Rang (Eingabe; die Rangordnung der Verteilung rechnen §§ 215 ff). Was darüber liegt, ist nicht zu übernehmen.
    * @key p200/abs1/satz2 -/
def inAnrechnung200 (wert deckung : Nat) : Nat :=
  min wert deckung

/-- Wann ein unteilbares eingetragenes Bestandrecht nach § 200 Abs 1 Satz 2 (‚nur insoweit …, als sie … Deckung finden‘) als gedeckt gilt, wenn die Deckung über null, aber unter seinem Wert liegt (Lesart, keine Voreinstellung; der Text entscheidet es nicht). -/
inductive Teildeckung200 where
  /-- Nur volle Deckung: Der Betrag in Anrechnung (`inAnrechnung200`) erreicht den Wert. -/
  | volleDeckung
  /-- Jede Deckung genügt: Der Betrag in Anrechnung liegt über null Cent (bis EO Paket 11 das einzige Verhalten von `bestand200`). -/
  | jedeDeckung
  deriving DecidableEq, Repr

/-- **§ 200 Abs 1 Satz 2 mit Abs 3 (je Lesart):** Ist ein eingetragenes Bestandrecht (Wert und Deckung nach seinem Rang in Cent) gedeckt, so dass der Ersteher es in Anrechnung übernehmen muss? Nach `Teildeckung200.volleDeckung`, wenn `inAnrechnung200` den Wert erreicht; nach `Teildeckung200.jedeDeckung`, wenn es über null liegt.
    * @key p200/abs3 -/
def gedeckt200 (t : Teildeckung200) (wert deckung : Nat) : Bool :=
  match t with
  | .volleDeckung => decide (inAnrechnung200 wert deckung = wert)
  | .jedeDeckung => decide (0 < inAnrechnung200 wert deckung)

/-- **§ 200 Abs 3 mit § 1121 ABGB (je Lesart):** Wie steht der Bestandnehmer eines bücherlich eingetragenen Bestandrechts? ‚bleiben die Vorschriften des § 1121 … maßgebend‘: `ABGB.BestandAufhebung.lage1121` mit der Eintragung (immer) und der Frage, ob der Ersteher das Recht übernehmen muss: ohne Anrechnung (`ohneAnrechnung200` `besteht`) oder in Anrechnung, wenn es nach der Lesart `Teildeckung200` gedeckt ist (`gedeckt200`). Muss er nicht übernehmen: Weichen nach gehöriger Aufkündigung (§ 1121 Satz 2). Ist offen, ob ohne Anrechnung zu übernehmen ist, und ist das Recht nicht gedeckt: `none` (die Stellung hängt an der offenen Frage).
    * @key p200/abs3 -/
def bestand200 (t : Teildeckung200) (ohneAnrechnung : Ausgang) (wert deckung : Nat) : Option Lage1121 :=
  match ohneAnrechnung with
  | .besteht => some (lage1121 true true)
  | .offen => if gedeckt200 t wert deckung then some (lage1121 true true) else none
  | _ => some (lage1121 true (gedeckt200 t wert deckung))

/-- **§ 200 Abs 2 (Löschung):** Ist das Wiederkaufsrecht zu löschen? ‚Nicht rechtzeitig ausgeübte Wiederkaufsrechte sind nach Durchführung des Versteigerungsverfahrens … zu löschen‘ (Tatsachen: ausgeübt, durchgeführt): `besteht`; die Löschung im Buch beim Anteil, beim Superädifikat und beim Baurecht über § 238 (`Versteigerung133.liegenschaft238`). Rechtzeitig ausgeübt oder vor der Durchführung sagt Abs 2 nichts.
    * @key p200/abs2 -/
def loeschung200 (g : Gegenstand97) (rechtzeitigAusgeuebt durchgefuehrt : Bool) : Ausgang :=
  if !rechtzeitigAusgeuebt && durchgefuehrt then liegenschaft238 g .besteht else .nichtGeregelt

/-- **§ 200 Abs 2 (Entschädigung):** Hat der Berechtigte des nicht rechtzeitig ausgeübten Wiederkaufsrechts Anspruch auf Entschädigung aus dem Meistbot? ‚ohne Anspruch auf Entschädigung aus dem Meistbote‘: `ausgeschlossen`; rechtzeitig ausgeübt sagt Abs 2 nichts. Eine Entschädigung aus anderen Mitteln regelt Abs 2 nicht.
    * @key p200/abs2 -/
def entschaedigung200 (rechtzeitigAusgeuebt : Bool) : Ausgang :=
  if rechtzeitigAusgeuebt then .nichtGeregelt else .ausgeschlossen

/-! ## Berichtigung des Meistbots (§ 201) -/

/-- Ein Posten, der den zu erlegenden Betrag des Meistbots mindern könnte (§ 201 Abs 1 Satz 3 und 4, Abs 4). Beträge in Cent. -/
inductive Abzug201 where
  /-- Die Forderung eines Pfandgläubigers: ihr Kapital, der Teil, mit dem sie aus dem Meistbot voraussichtlich zum Zug gelangt (Deckung), und ob der Gläubiger mit der Übernahme der Schuld durch den Ersteher einverstanden ist. -/
  | forderung (kapital deckung : Nat) (einverstanden : Bool)
  /-- Eine pfandrechtlich sichergestellte Forderung, Dienstbarkeit, ein Ausgedinge oder eine andere Reallast, die der Ersteher in Anrechnung auf das Meistbot übernehmen muss, mit dem Betrag der Anrechnung (etwa `inAnrechnung200`). -/
  | anrechnung (betrag : Nat)
  /-- Rückständige Renten, Unterhaltsgelder und andere wiederkehrende Leistungen, rückständige Zinsen der zur Übernahme bestimmten Forderungen, Prozess- und Exekutionskosten (Satz 4). -/
  | rueckstand (betrag : Nat)
  /-- Für die Erwerbung der Liegenschaft zu entrichtende Übertragungsgebühren (Abs 4). -/
  | gebuehr (betrag : Nat)
  deriving DecidableEq, Repr

/-- **§ 201 Abs 1 Satz 3 und 4, Abs 4:** Um welchen Betrag (Cent) mindert der Posten den zu erlegenden Betrag? Die Forderung eines einverstandenen Pfandgläubigers mit dem Teil, der ‚auf‘ sie entfällt (Kapital, höchstens die voraussichtliche Deckung; ohne Deckung gelangt er nicht zum Zug); ohne Einverständnis null. Was in Anrechnung zu übernehmen ist: der Betrag der Anrechnung. Rückstände und Kosten ‚dürfen … nicht in Anschlag gebracht werden‘ (Satz 4), Übertragungsgebühren ‚dürfen nicht in das Meistbot eingerechnet werden‘ (Abs 4): null.
    * @key p201/abs1/satz3
    * @key p201/abs1/satz4
    * @key p201/abs4/satz1 -/
def betrag201 : Abzug201 → Nat
  | .forderung kapital deckung einverstanden => if einverstanden then min kapital deckung else 0
  | .anrechnung b => b
  | .rueckstand _ => 0
  | .gebuehr _ => 0

/-- Die Summe der Minderungen nach § 201 Abs 1 Satz 3 (Cent).
    * Keine eigene Stelle; Baustein für § 201 Abs 1 Satz 3 und Abs 3. -/
def abzug201 (abzuege : List Abzug201) : Nat :=
  (abzuege.map betrag201).foldr (· + ·) 0

/-- **§ 201 Abs 2:** Welcher Betrag (Cent) des Vadiums ist ‚bei Gericht erlegt‘? Eine erlegte Sparurkunde mit ihrem Betrag (`Termin177.Vadium180`); eine andere Sache ist als Sicherheit nicht geeignet (`Termin177.geeignet179`), nichts erlegt: null. Ein nach § 180 Abs 2a erlassener Teil ist nicht erlegt.
    * @key p201/abs2 -/
def erlegt201 (v : Vadium180) : Nat :=
  match v.erlegt with
  | some (.sparurkunde _ b) => b
  | _ => 0

/-- **§ 201 Abs 1 Satz 3 und 4, Abs 2 und 4:** Welcher Betrag des Meistbots (Cent) ist bei Gericht zu erlegen? Das Meistbot, vermindert um die Posten (`betrag201`) und um das bei Gericht erlegte Vadium (Cent, etwa `erlegt201`). Übersteigen die Posten des Satzes 3 das Meistbot, ist die Eingabe unmöglich (sie ‚entfallen‘ auf Teile des Meistbots): `none`. Übersteigt das Vadium den Rest, ist nichts mehr zu erlegen (null); was mit dem Überschuss geschieht, sagt Abs 2 nicht.
    * @key p201/abs1/satz3
    * @key p201/abs1/satz4
    * @key p201/abs2
    * @key p201/abs4/satz1 -/
def zuErlegen201 (meistbot : Nat) (abzuege : List Abzug201) (vadium : Nat) : Option Nat :=
  if meistbot < abzug201 abzuege then none
  else some (meistbot - abzug201 abzuege - vadium)

/-- **§ 201 Abs 1 Satz 3 (je Sicht):** Welcher Betrag (Cent) ist zu erlegen, wenn ein Buchberechtigter ersteht, der aus dem Meistbot zum Zug kommt? Wortlaut: wie `zuErlegen201`, der Teil, der auf die eigene Forderung des Erstehers entfällt, mindert nur als Forderung eines einverstandenen Pfandgläubigers (dann schon in der Liste). Rechtsprechung (RS0118254, RS0130084): Er ist auf Antrag vom Erlag des Teils zu befreien, der zweifelsfrei zur Befriedigung seiner eigenen Ansprüche dient (eigene, Cent; null ohne Antrag oder ohne zweifelsfreien Anspruch). `none` wie `zuErlegen201`.
    * @key p201/abs1/satz3 -/
def zuErlegenNach201 (s : Sicht5b) (meistbot : Nat) (abzuege : List Abzug201) (vadium eigene : Nat) : Option Nat :=
  match s with
  | .wortlaut => zuErlegen201 meistbot abzuege vadium
  | .rechtsprechung => zuErlegen201 meistbot (abzuege ++ [.anrechnung eigene]) vadium

/-- **§ 201 Abs 1 Satz 1 und 2:** Mit welchem Tag beginnt die Frist für den Erlag? Ohne Grundverkehrsgesetz (Tatsache) mit der Rechtskraft der Zuschlagserteilung (Satz 1). Unterliegt die Übertragung landesgesetzlichen Grundverkehrsgesetzen, mit der Rechtskraft des Beschlusses, womit der Zuschlag für wirksam erklärt wird (Satz 2; `none`: noch nicht rechtskräftig, die Frist hat noch nicht begonnen).
    * @key p201/abs1/satz1
    * @key p201/abs1/satz2 -/
def beginn201 (grundverkehr : Bool) (rechtskraftZuschlag : KalenderTag) (rechtskraftWirksamerklaerung : Option KalenderTag) :
    Option KalenderTag :=
  if grundverkehr then rechtskraftWirksamerklaerung else some rechtskraftZuschlag

/-- **§ 201 Abs 1 Satz 1 (Fristende):** ‚binnen zwei Monaten ab‘ dem Beginn (`Datum.plusMonate`, Klemmregel am Monatsende); ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach § 903 Satz 3 ABGB mit Art 5 EuFrÜb, am Karfreitag ist das offen (`Fristart78.ende78`, materiell; Lesart, siehe Modulkopf).
    * @key p201/abs1/satz1 -/
def fristEnde201 (k : Fristkalender) (beginn : KalenderTag) : Ende :=
  Fristart78.ende78 .materiell k (Datum.plusMonate beginn.val 2).toTag

/-- **§ 201 Abs 1 Satz 1 und 2:** Ist der Erlag am Tag rechtzeitig? Bis zum Fristende `ja`, danach `nein` (`fristEnde201` ab `beginn201`). Hat die Frist noch nicht begonnen (Wirksamerklärung noch nicht rechtskräftig), ist der Erlag nicht verspätet: `ja`; ein Erlag vor dem Beginn ebenso.
    * @key p201/abs1/satz1
    * @key p201/abs1/satz2 -/
def rechtzeitig201 (k : Fristkalender) (grundverkehr : Bool) (rechtskraftZuschlag : KalenderTag)
    (rechtskraftWirksamerklaerung : Option KalenderTag) (erlag : KalenderTag) : Wertung :=
  match beginn201 grundverkehr rechtskraftZuschlag rechtskraftWirksamerklaerung with
  | none => .ja
  | some b => (fristEnde201 k b).rechtzeitig erlag.val.toTag

/-- **§ 201 Abs 3 Satz 1 (Pflicht):** Hat der Ersteher das Meistbot zu verzinsen? ‚Wird das Meistbot nicht binnen 14 Tagen nach Erteilung des Zuschlags erlegt‘: Tag der Erteilung zählt nicht, Ende über `Saeumnis55a.fristEnde56` als materielle Frist (`Fristart78.Art78.materiell`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, am Karfreitag bleibt das offen; Erlag nach dem Ende `ja`, sonst `nein`. Ein Erlag vor der Erteilung des Zuschlags ist unmöglich: `none`.
    * @key p201/abs3/satz1 -/
def zinspflicht201 (k : Fristkalender) (zuschlag erlag : KalenderTag) : Option Wertung :=
  if erlag.val.toTag < zuschlag.val.toTag then none
  else some (Wertung.nicht ((Saeumnis55a.fristEnde56 .materiell k zuschlag 14).rechtzeitig erlag.val.toTag))

/-- Ob das bei Gericht erlegte Vadium die Grundlage der Zinsen nach § 201 Abs 3 Satz 1 mindert (Lesart, keine Voreinstellung): ‚soweit es nicht auf Forderungen und Lasten aufzurechnen ist‘ nennt das Vadium nicht; es liegt aber schon bei Gericht (Abs 2). -/
inductive Lesart201 where
  /-- Nur die Posten des Abs 1 Satz 3 mindern die Grundlage. -/
  | ohneVadium
  /-- Auch das erlegte Vadium mindert sie. -/
  | mitVadium
  deriving DecidableEq, Repr

/-- **§ 201 Abs 3 Satz 1 (Grundlage, je Lesart):** Welcher Betrag (Cent) ist zu verzinsen? Das Meistbot, ‚soweit es nicht auf Forderungen und Lasten aufzurechnen ist‘: abzüglich der Posten des Abs 1 Satz 3 (`abzug201`); nach `Lesart201.mitVadium` auch abzüglich des erlegten Vadiums (höchstens bis null). Posten über dem Meistbot: `none` wie `zuErlegen201`.
    * @key p201/abs3/satz1 -/
def zinsbasis201 (l : Lesart201) (meistbot : Nat) (abzuege : List Abzug201) (vadium : Nat) : Option Nat :=
  if meistbot < abzug201 abzuege then none
  else some (match l with
    | .ohneVadium => meistbot - abzug201 abzuege
    | .mitVadium => meistbot - abzug201 abzuege - vadium)

/-- Wie die Zinsen auf ganze Cent gebracht werden (Lesart, keine Voreinstellung; die EO sagt es nicht). -/
inductive Rundung201 where
  /-- Abrunden. -/
  | ab
  /-- Aufrunden. -/
  | auf
  deriving DecidableEq, Repr

/-- **§ 201 Abs 3 Satz 1, § 202 Abs 2 Satz 2 (Betrag):** Die Zinsen zu 4 % im Jahr (Cent) auf die Grundlage (Cent) für die Zahl der Tage ‚vom Tag der Erteilung des Zuschlags bis zum Erlag‘ (bzw. ab der Feststellung). Das Jahr zu 365 Tagen (Annahme); die Rundung auf Cent als Lesart.
    * @key p201/abs3/satz1
    * @key p202/abs2/satz2 -/
def zinsen201 (r : Rundung201) (basis tage : Nat) : Nat :=
  match r with
  | .ab => basis * 4 * tage / 36500
  | .auf => (basis * 4 * tage + 36499) / 36500

/-- Wohin ein Betrag nach § 201 Abs 3 Satz 2 und § 202 fällt. -/
inductive Betrag201 where
  /-- Die Zinsen nach Abs 3 Satz 1. -/
  | zinsenAbs3
  /-- Die Zinsen der bei Gericht erlegten Beträge des Meistbots. -/
  | zinsenErlegt
  /-- Der Betrag für die Übernahme einer Energie-Dienstbarkeit (§ 202 Abs 1 Satz 2). -/
  | uebernahmebetrag
  /-- Ein anderer Betrag. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 201 Abs 3 Satz 2, § 202 Abs 1 Satz 2:** Fällt der Betrag in die Verteilungsmasse (wird er mit dem Meistbot verteilt)? Die Zinsen nach Abs 3 und die der erlegten Beträge ‚fallen in die Verteilungsmasse‘, der Übernahmebetrag ist ‚dem Meistbot zuzuschlagen und mit diesem zu verteilen‘: `besteht`; für andere Beträge sagen die Sätze nichts.
    * @key p201/abs3/satz2
    * @key p202/abs1/satz2 -/
def masse201 : Betrag201 → Ausgang
  | .anderer => .nichtGeregelt
  | _ => .besteht

/-! ## Säumnis des Erstehers (§ 201 Abs 1 mit §§ 190 und 191 Z 2) -/

/-- **§ 201 Abs 1 Satz 1 und 2 (Säumnis):** Ist der Ersteher am Tag mit dem Erlag des Meistbots nicht säumig? Hat er bis zum Tag erlegt (Tag des Erlags, `none`: noch nicht; ein späterer Erlag zählt am Tag nicht), zählt der Tag des Erlags, sonst der Tag selbst; rechtzeitig nach `rechtzeitig201`: `ja`, danach `nein`.
    * @key p201/abs1/satz1
    * @key p201/abs1/satz2 -/
def nichtSaeumig201 (k : Fristkalender) (grundverkehr : Bool) (rechtskraftZuschlag : KalenderTag)
    (rechtskraftWirksamerklaerung : Option KalenderTag) (erlag : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  let d := match erlag with
    | some e => if e.val.toTag ≤ tag.val.toTag then e else tag
    | none => tag
  rechtzeitig201 k grundverkehr rechtskraftZuschlag rechtskraftWirksamerklaerung d

/-- **§ 190 mit § 201 Abs 1 (je Sicht):** Kann der Ersteher am Tag die einstweilige Verwaltung beantragen, wenn seine Säumnis aus der gesetzlichen Frist folgt (`nichtSaeumig201`)? Nicht säumig: wie `Verwaltung188.antragNach190` für den nicht säumigen Ersteher; säumig: wie für den säumigen; offen: gleich, dann dieser Ausgang, sonst `offen`. `none` wie dort.
    * @key p201/abs1/satz1 -/
def antrag190Nach201 (s : Sicht5b) (g : Gegenstand97) (z : Verwaltung188.Zuschlag190) (uebergeben : Bool) (k : Fristkalender)
    (grundverkehr : Bool) (rechtskraftZuschlag : KalenderTag) (rechtskraftWirksamerklaerung erlag : Option KalenderTag)
    (tag : KalenderTag) : Option Ausgang :=
  let a := Verwaltung188.antragNach190 s g z uebergeben (.ersteher false)
  let b := Verwaltung188.antragNach190 s g z uebergeben (.ersteher true)
  match nichtSaeumig201 k grundverkehr rechtskraftZuschlag rechtskraftWirksamerklaerung erlag tag with
  | .ja => a
  | .nein => b
  | .offen =>
    match a, b with
    | some x, some y => some (beide5b x y)
    | _, _ => none

/-- **§ 191 Z 2 mit § 201 Abs 1:** Gilt für den Ersteher am Tag, was eine Vorschrift über die Zwangsverwaltung dem betreibenden Gläubiger an Einflussnahme gibt (Ausgang für ihn), wenn seine Säumnis aus der gesetzlichen Frist folgt? Wie `Verwaltung188.einfluss191` für den Ersteher (Tatsache: selbst Verwalter) mit der Säumnis nach `nichtSaeumig201`; offen: gleich, dann dieser Ausgang, sonst `offen`.
    * @key p201/abs1/satz1 -/
def einfluss191Nach201 (verwalter : Bool) (fuerBetreibenden : Ausgang) (k : Fristkalender) (grundverkehr : Bool)
    (rechtskraftZuschlag : KalenderTag) (rechtskraftWirksamerklaerung erlag : Option KalenderTag) (tag : KalenderTag) : Ausgang :=
  let a := Verwaltung188.einfluss191 (.ersteher verwalter false) fuerBetreibenden
  let b := Verwaltung188.einfluss191 (.ersteher verwalter true) fuerBetreibenden
  match nichtSaeumig201 k grundverkehr rechtskraftZuschlag rechtskraftWirksamerklaerung erlag tag with
  | .ja => a
  | .nein => b
  | .offen => beide5b a b

/-! ## Übernahmebetrag für Energie-Dienstbarkeiten (§ 202) -/

/-- **§ 202 Abs 1 Satz 1:** Ist der Übernahmebetrag am Tag rechtzeitig erlegt? ‚binnen zwei Monaten ab Rechtskraft der Zuschlagserteilung‘: Ende wie `fristEnde201`; einen Beginn mit der Wirksamerklärung nach Grundverkehrsrecht nennt § 202 nicht (anders § 201 Abs 1 Satz 2, `rechtzeitig202_grundverkehr`).
    * @key p202/abs1/satz1 -/
def rechtzeitig202 (k : Fristkalender) (rechtskraftZuschlag erlag : KalenderTag) : Wertung :=
  (fristEnde201 k rechtskraftZuschlag).rechtzeitig erlag.val.toTag

/-- **§ 202 Abs 2 Satz 1:** Ist der Betrag von Amts wegen durch Beschluss festzustellen? ‚Wird dieser Betrag nicht fristgerecht erlegt‘ (Wertung aus `rechtzeitig202`, verneint): Pflicht (`besteht`), offen `offen`; rechtzeitig erlegt sagt Satz 1 nichts.
    * @key p202/abs2/satz1 -/
def feststellung202 (rechtzeitig : Wertung) : Ausgang :=
  folgeWenn (Wertung.nicht rechtzeitig)

/-- Wer die Exekution nach § 202 Abs 2 Satz 4 beantragt. -/
inductive Antragsteller202 where
  /-- Der betreibende Gläubiger. -/
  | betreibenderGlaeubiger
  /-- Eine andere auf das Meistbot gewiesene Person. -/
  | gewiesen
  /-- Jemand anderer. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 202 Abs 2 Satz 3 und 4:** Findet auf Antrag der Person Exekution zur Hereinbringung des festgestellten Betrags statt (zugunsten der Verteilungsmasse)? ‚nach Rechtskraft des Beschlusses‘ (Tatsache) und beantragt vom betreibenden Gläubiger oder einer übrigen auf das Meistbot gewiesenen Person: Befugnis (`besteht`); vor der Rechtskraft und für andere Antragsteller sagen die Sätze nichts.
    * @key p202/abs2/satz3
    * @key p202/abs2/satz4 -/
def exekution202 (rechtskraeftig : Bool) : Antragsteller202 → Ausgang
  | .sonstiger => .nichtGeregelt
  | _ => if rechtskraeftig then .besteht else .nichtGeregelt

/-! ## Kündigung übernommener Forderungen (§ 203) -/

/-- **§ 203 Abs 1:** Kann der Ersteher die Forderung halbjährig kündigen und ohne Rücksicht auf die vertraglichen Rückzahlungsbestimmungen zurückzahlen? Nur für eine ‚von ihm in Anrechnung auf das Meistbot übernommene pfandrechtlich sichergestellte‘ Forderung (Tatsache; sonst sagt Abs 1 nichts) und wenn die vertraglichen wiederkehrenden Leistungen außer den Kapitalsabschlagszahlungen im Jahr (Cent) ‚vier von Hundert‘ der Forderung (Kapital, Cent; Bezug als Annahme) ‚übersteigen‘ (mehr als 4 %): Befugnis (`besteht`); bis 4 % sagt Abs 1 nichts (‚kann … wenn‘). Kapital null: `none`.
    * @key p203/abs1 -/
def kuendigung203 (uebernommen : Bool) (jahresleistung kapital : Nat) : Option Ausgang :=
  if kapital = 0 then none
  else if uebernommen && decide (4 * kapital < 100 * jahresleistung) then some .besteht
  else some .nichtGeregelt

/-- **§ 203 Abs 1 und 2:** Die Kündigungsfrist in Monaten: ‚halbjährig‘ als sechs Monate (Annahme); gelten vertraglich kürzere Kündigungsfristen (Monate; `none`: keine), ‚kommen diese dem Ersteher zu statten‘: die kürzere. Eine längere vertragliche Frist gilt für ihn nicht.
    * @key p203/abs1
    * @key p203/abs2 -/
def frist203 (vertraglich : Option Nat) : Nat :=
  match vertraglich with
  | some m => min m 6
  | none => 6

/-! ## Superädifikat (§ 204) -/

/-- **§ 204 Satz 1:** Tritt der Ersteher in das bestehende Nutzungsverhältnis ein? ‚Bei Versteigerung eines Superädifikats‘: `besteht`; bei anderen Gegenständen sagt Satz 1 nichts.
    * @key p204/t1/satz1 -/
def eintritt204 (g : Gegenstand97) : Ausgang :=
  if g = .superaedifikat then .besteht else .nichtGeregelt

/-- **§ 204 Satz 2:** Kann der Eigentümer (des Grundes) das Nutzungsverhältnis kündigen? ‚jedoch … aus wichtigem Grund‘ (Wertung): Befugnis (`besteht`); bei einem Superädifikat ohne wichtigen Grund sagt Satz 2 nichts (die vertraglichen und gesetzlichen Kündigungsrechte bleiben außerhalb); bei anderen Gegenständen ebenso.
    * @key p204/t1/satz2 -/
def kuendigung204 (g : Gegenstand97) (wichtigerGrund : Wertung) : Ausgang :=
  if g = .superaedifikat then folgeWenn wichtigerGrund else .nichtGeregelt

/-! ## Sätze -/

/-- **§ 200 Abs 1 Satz 1, Lesarten (für alle Eingaben):** Wer vor allen anderen Rängen steht, steht vor einem von ihnen; die Lesart `Lesart200.vorAllen` ist also enger. -/
theorem vorrang200_lesarten (rang : Nat) (b p : List Nat) (h : vorrang200 .vorAllen rang b p = some true) :
    vorrang200 .vorEinem rang b p = some true := by
  unfold vorrang200 at *
  cases b with
  | nil => simp at h
  | cons x xs =>
    simp only [List.isEmpty_cons, Bool.false_eq_true, ↓reduceIte, List.cons_append, List.all_cons, List.any_cons,
      Option.some.injEq, Bool.and_eq_true] at h ⊢
    simp [h.1]

/-- Musterfall der Energie-Dienstbarkeit: Schätzgutachten am 1. 10. 2026 zugestellt, Erklärung am Tag t (`none`: keine). -/
def erklaerungBsp200 (t : Option KalenderTag) : Erklaerung200 := { zustellung := kt 2026 10 1, erklaert := t }

/-- **§ 200 Abs 1 und 1a, Beispiele:** Betreibender Gläubiger mit Rang 5, weiteres Pfandrecht mit Rang 2. Eine Dienstbarkeit mit Rang 1 ist ohne Anrechnung zu übernehmen; mit Rang 7 nicht (`ausgeschlossen`, nur in Anrechnung, soweit gedeckt). Mit Rang 3 steht sie vor dem betreibenden Gläubiger, aber hinter dem Pfandrecht: die Lesarten gehen auseinander (`offen`), nach der Rechtsprechung entscheidet, ob die vorangehenden Gläubiger benachteiligt werden (`nein`: nicht ohne Anrechnung; `ja`: nach dem Wortlaut offen, also `offen`). Die nachfolgende Energie-Dienstbarkeit mit Erklärung am 15. 10. 2026 (binnen 14 Tagen): ohne Anrechnung; mit Erklärung am 16. 10. (verspätet, Wirkung nicht geregelt): `offen`; ohne Erklärung: nicht. Das Ausgedinge mit Rang 7 trotz Erklärung nicht. Die öffentlich-rechtliche Last: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung ohne Anrechnung (`offen`). Erklärung vor der Zustellung bei der nachfolgenden Energie-Dienstbarkeit und kein betreibender Gläubiger: `none`. -/
theorem ohneAnrechnung200_beispiele :
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit false) 1 [5] [2] (erklaerungBsp200 none) .nein = some .besteht ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit false) 7 [5] [2] (erklaerungBsp200 none) .ja = some .ausgeschlossen ∧
    ohneAnrechnungLesart200 .vorAllen .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) = some .ausgeschlossen ∧
    ohneAnrechnungLesart200 .vorEinem .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) = some .besteht ∧
    ohneAnrechnungNach200 .rechtsprechung .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) .nein = some .ausgeschlossen ∧
    ohneAnrechnungNach200 .rechtsprechung .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) .ja = some .besteht ∧
    ohneAnrechnungNach200 .rechtsprechung .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) .offen = some .offen ∧
    ohneAnrechnungNach200 .rechtsprechung .liegenschaft kalender2026 .reallast 6 [5] [2] (erklaerungBsp200 none) .ja = some .ausgeschlossen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) .nein = some .offen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 .reallast 3 [5] [2] (erklaerungBsp200 none) .ja = some .offen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit true) 7 [5] [2] (erklaerungBsp200 (some (kt 2026 10 15))) .nein = some .besteht ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit true) 7 [5] [2] (erklaerungBsp200 (some (kt 2026 10 16))) .nein = some .offen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit true) 7 [5] [2] (erklaerungBsp200 none) .nein = some .ausgeschlossen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 .ausgedinge 7 [5] [2] (erklaerungBsp200 (some (kt 2026 10 15))) .nein = some .ausgeschlossen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 .bestandrecht 1 [5] [2] (erklaerungBsp200 none) .nein = some .besteht ∧
    ohneAnrechnungNach200 .wortlaut .liegenschaft kalender2026 .oeffentlich 7 [5] [2] (erklaerungBsp200 none) .nein = some .nichtGeregelt ∧
    ohneAnrechnungNach200 .rechtsprechung .liegenschaft kalender2026 .oeffentlich 7 [5] [2] (erklaerungBsp200 none) .nein = some .besteht ∧
    ohneAnrechnung200 .liegenschaft kalender2026 .oeffentlich 7 [] [] (erklaerungBsp200 none) .nein = some .offen ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit true) 7 [5] [2] (erklaerungBsp200 (some (kt 2026 9 30))) .nein = none ∧
    ohneAnrechnung200 .liegenschaft kalender2026 (.dienstbarkeit false) 1 [] [2] (erklaerungBsp200 none) .nein = none := by
  decide +kernel

/-- **§ 200 Abs 1 Satz 1, Rechtsprechung enger (für alle Eingaben):** Ist eine private Last nach der Rechtsprechung ohne Anrechnung zu übernehmen, weil sie allen Pfandrechten vorgeht, so auch nach beiden Lesarten des Wortlauts. -/
theorem ohneAnrechnung200_vorAllen (g : Gegenstand97) (k : Fristkalender) (a : Art200) (rang : Nat) (b p : List Nat)
    (e : Erklaerung200) (w : Wertung) (ha : a ≠ .oeffentlich) (h : vorrang200 .vorAllen rang b p = some true) :
    ohneAnrechnung200 g k a rang b p e w = some .besteht := by
  have h2 := vorrang200_lesarten rang b p h
  cases a <;> first
    | exact absurd rfl ha
    | simp [ohneAnrechnung200, ohneAnrechnungNach200, ohneAnrechnungLesart200, h, h2, beide5b]

/-- **§ 200 Abs 1a, Grenze und § 238:** Wann wirkt die Erklärung? Am 14. Tag nach der Zustellung (15. 10. 2026) wirksam, am 15. Tag verspätet und damit offen (§ 144 Abs 2 regelt die Wirkung nicht); beim Superädifikat offen (über § 238 und § 144 Abs 2). -/
theorem erklaert200_grenze :
    erklaert200 .liegenschaft kalender2026 (erklaerungBsp200 (some (kt 2026 10 15))) = some .ja ∧
    erklaert200 .liegenschaft kalender2026 (erklaerungBsp200 (some (kt 2026 10 16))) = some .offen ∧
    erklaert200 .liegenschaft kalender2026 (erklaerungBsp200 none) = some .nein ∧
    erklaert200 .superaedifikat kalender2026 (erklaerungBsp200 (some (kt 2026 10 15))) = some .offen ∧
    erklaert200 .liegenschaft kalender2026 (erklaerungBsp200 (some (kt 2026 10 1))) = some .ja := by
  decide +kernel

/-- **§ 200 Abs 1a mit § 144 Abs 2, Brücke (für alle Eingaben):** Stimmt `erklaert200` mit `Schaetzung140.erklaerung144` überein? Für jede abgegebene Erklärung: `ja` genau dann, wenn § 144 Abs 2 `besteht` gibt; `none` genau dann, wenn dort `none`; was § 144 Abs 2 nicht regelt (`nichtGeregelt`) oder offen lässt, ist hier `offen`; `nein` nie. -/
theorem erklaert200_wie_144 (g : Gegenstand97) (k : Fristkalender) (z t : KalenderTag) :
    (erklaert200 g k ⟨z, some t⟩ = some .ja ↔ Schaetzung140.erklaerung144 g true k z t = some .besteht) ∧
    (erklaert200 g k ⟨z, some t⟩ = none ↔ Schaetzung140.erklaerung144 g true k z t = none) ∧
    (Schaetzung140.erklaerung144 g true k z t = some .nichtGeregelt → erklaert200 g k ⟨z, some t⟩ = some .offen) ∧
    (Schaetzung140.erklaerung144 g true k z t = some .offen → erklaert200 g k ⟨z, some t⟩ = some .offen) ∧
    erklaert200 g k ⟨z, some t⟩ ≠ some .nein := by
  unfold erklaert200
  cases h : Schaetzung140.erklaerung144 g true k z t with
  | none => simp [h]
  | some a => cases a <;> simp_all

/-- **§ 200 Abs 1 Satz 2 (für alle Beträge):** Der in Anrechnung übernommene Betrag übersteigt weder den Wert der Last noch ihre Deckung, und er erreicht den Wert, wenn sie voll gedeckt ist. -/
theorem inAnrechnung200_grenzen (wert deckung : Nat) :
    inAnrechnung200 wert deckung ≤ wert ∧ inAnrechnung200 wert deckung ≤ deckung ∧
    (wert ≤ deckung → inAnrechnung200 wert deckung = wert) := by
  unfold inAnrechnung200
  refine ⟨Nat.min_le_left _ _, Nat.min_le_right _ _, fun h => Nat.min_eq_left h⟩

/-- **§ 200 Abs 3 mit § 1121 ABGB, Beispiele (beide Lesarten):** Ohne Anrechnung zu übernehmen: wie eine Dienstbarkeit. Nachfolgend und mit 1 Cent gedeckt: nach `Teildeckung200.jedeDeckung` ebenso, nach `Teildeckung200.volleDeckung` Weichen nach Aufkündigung; voll gedeckt: in beiden wie eine Dienstbarkeit; ohne Deckung: in beiden Weichen. Offen und nicht gedeckt: `none`; offen und gedeckt: wie eine Dienstbarkeit. -/
theorem bestand200_beispiele :
    bestand200 .jedeDeckung .besteht 100000 0 = some .wieDienstbarkeit ∧
    bestand200 .volleDeckung .besteht 100000 0 = some .wieDienstbarkeit ∧
    bestand200 .jedeDeckung .ausgeschlossen 100000 1 = some .wieDienstbarkeit ∧
    bestand200 .volleDeckung .ausgeschlossen 100000 1 = some .weichtNachAufkuendigung ∧
    bestand200 .volleDeckung .ausgeschlossen 100000 99999 = some .weichtNachAufkuendigung ∧
    bestand200 .volleDeckung .nichtGeregelt 100000 100000 = some .wieDienstbarkeit ∧
    bestand200 .jedeDeckung .ausgeschlossen 100000 0 = some .weichtNachAufkuendigung ∧
    bestand200 .volleDeckung .ausgeschlossen 100000 0 = some .weichtNachAufkuendigung ∧
    bestand200 .jedeDeckung .offen 100000 0 = none ∧
    bestand200 .volleDeckung .offen 100000 1 = none ∧
    bestand200 .jedeDeckung .offen 100000 1 = some .wieDienstbarkeit ∧
    bestand200 .volleDeckung .offen 100000 100000 = some .wieDienstbarkeit := by decide

/-- **§ 200 Abs 3 (für alle Eingaben):** Wer nach `Teildeckung200.volleDeckung` übernehmen muss, muss es auch nach `Teildeckung200.jedeDeckung`, solange das Recht einen Wert über null hat; die Lesarten weichen genau bei einer Teildeckung (0 < Deckung < Wert) ab. -/
theorem gedeckt200_lesarten (w d : Nat) :
    (0 < w → gedeckt200 .volleDeckung w d = true → gedeckt200 .jedeDeckung w d = true) ∧
    (gedeckt200 .volleDeckung w d ≠ gedeckt200 .jedeDeckung w d ↔ (0 < d ∧ d < w) ∨ w = 0) := by
  unfold gedeckt200 inAnrechnung200
  by_cases h : w ≤ d
  · rw [Nat.min_eq_left h]; simp; omega
  · rw [Nat.min_eq_right (by omega)]; simp; omega

/-- **§ 200 Abs 2, Beispiele:** Nicht rechtzeitig ausgeübt und das Verfahren durchgeführt: zu löschen (beim Baurecht `offen` über § 238), ohne Entschädigung aus dem Meistbot; vor der Durchführung oder rechtzeitig ausgeübt sagt Abs 2 nichts zur Löschung. -/
theorem wiederkauf200_beispiele :
    loeschung200 .liegenschaft false true = .besteht ∧ loeschung200 .baurecht false true = .offen ∧
    loeschung200 .liegenschaft false false = .nichtGeregelt ∧ loeschung200 .liegenschaft true true = .nichtGeregelt ∧
    entschaedigung200 false = .ausgeschlossen ∧ entschaedigung200 true = .nichtGeregelt := by decide

/-- **§ 201 Abs 1 Satz 3 und Abs 2, Beispiel:** Meistbot 300 000 Euro; ein einverstandener Pfandgläubiger mit 100 000 Euro Kapital, voraussichtlich mit 80 000 Euro gedeckt; ein nicht einverstandener mit 50 000 Euro; eine Reallast in Anrechnung mit 10 000 Euro; Rückstände 5 000 Euro und Übertragungsgebühren 12 000 Euro zählen nicht; erlegtes Vadium 30 000 Euro: zu erlegen 180 000 Euro. -/
theorem zuErlegen201_beispiel :
    zuErlegen201 30000000 [.forderung 10000000 8000000 true, .forderung 5000000 5000000 false, .anrechnung 1000000,
      .rueckstand 500000, .gebuehr 1200000] 3000000 = some 18000000 := by decide

/-- **§ 201 Abs 1 Satz 3, Grenze:** Posten in Höhe des Meistbots (100 000 Euro): nichts zu erlegen; ein Cent mehr ist unmöglich (`none`). Das Vadium über dem Rest: null. -/
theorem zuErlegen201_grenze :
    zuErlegen201 10000000 [.anrechnung 10000000] 0 = some 0 ∧
    zuErlegen201 10000000 [.anrechnung 10000001] 0 = none ∧
    zuErlegen201 10000000 [.anrechnung 9000000] 1000000 = some 0 ∧
    zuErlegen201 10000000 [.anrechnung 9000000] 999999 = some 1 ∧
    zuErlegen201 10000000 [.anrechnung 9000000] 2000000 = some 0 := by decide

/-- Hilfssatz: Die Summe der Minderungen über eine angehängte Liste. -/
theorem abzug201_append (p q : List Abzug201) : abzug201 (p ++ q) = abzug201 p + abzug201 q := by
  unfold abzug201
  induction p with
  | nil => simp
  | cons x xs ih => simp only [List.cons_append, List.map_cons, List.foldr_cons, ih]; omega

/-- **§ 201 Abs 1 Satz 4 und Abs 4 (für alle Eingaben):** Rückstände, Kosten und Übertragungsgebühren ändern den zu erlegenden Betrag nicht, gleich in welcher Höhe. -/
theorem zuErlegen201_ohne_rueckstand_und_gebuehr (meistbot : Nat) (p : List Abzug201) (vadium x y : Nat) :
    zuErlegen201 meistbot (p ++ [.rueckstand x, .gebuehr y]) vadium = zuErlegen201 meistbot p vadium := by
  have h0 : abzug201 [.rueckstand x, .gebuehr y] = 0 := rfl
  unfold zuErlegen201
  rw [abzug201_append, h0, Nat.add_zero]

/-- **§ 201 Abs 1 Satz 3 und Abs 2 (für alle Eingaben):** Der zu erlegende Betrag übersteigt nie das Meistbot, und mit den Minderungen und dem Vadium deckt er es ganz. -/
theorem zuErlegen201_grenzen (meistbot : Nat) (p : List Abzug201) (vadium r : Nat) (h : zuErlegen201 meistbot p vadium = some r) :
    r ≤ meistbot ∧ meistbot ≤ r + abzug201 p + vadium := by
  unfold zuErlegen201 at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    omega

/-- **§ 201 Abs 1 Satz 3, Buchberechtigter als Ersteher (Beispiel):** Meistbot 300 000 Euro, Anrechnung 100 000 Euro, Vadium 30 000 Euro, der Ersteher ist Pfandgläubiger mit zweifelsfrei 50 000 Euro: nach dem Wortlaut 170 000 Euro, nach der Rechtsprechung 120 000 Euro zu erlegen; ohne eigenen Anspruch gleich. -/
theorem zuErlegenNach201_beispiel :
    zuErlegenNach201 .wortlaut 30000000 [.anrechnung 10000000] 3000000 5000000 = some 17000000 ∧
    zuErlegenNach201 .rechtsprechung 30000000 [.anrechnung 10000000] 3000000 5000000 = some 12000000 ∧
    zuErlegenNach201 .rechtsprechung 30000000 [.anrechnung 10000000] 3000000 0 = some 17000000 ∧
    zuErlegenNach201 .rechtsprechung 30000000 [.anrechnung 25000000] 0 5000001 = none := by decide

/-- **§ 201 Abs 1 Satz 3, Einverständnis:** Ohne Einverständnis des Pfandgläubigers mindert seine Forderung nichts, mit Einverständnis der voraussichtlich gedeckte Teil (100 000 Euro Kapital, 80 000 Euro Deckung). -/
theorem betrag201_einverstanden :
    betrag201 (.forderung 10000000 8000000 true) = 8000000 ∧ betrag201 (.forderung 10000000 8000000 false) = 0 ∧
    betrag201 (.forderung 10000000 0 true) = 0 ∧ betrag201 (.forderung 5000000 8000000 true) = 5000000 := by decide

/-- **§ 201 Abs 2 mit § 179 und § 180 (für alle Vadien):** Genügt das Vadium eines nicht befreiten Meistbietenden ohne Erlass (`Termin177.erlagGenuegt180`), so mindert es den zu erlegenden Betrag mindestens um das Vadium nach § 179 Abs 1 (`Termin177.hoehe179`). -/
theorem erlegt201_wie_180 (v : Vadium180) (hb : Termin177.befreit179 v.bieter = false) (he : v.erlassen = 0)
    (hg : Termin177.erlagGenuegt180 v = some true) : Termin177.hoehe179 v.schaetzwert ≤ erlegt201 v := by
  unfold Termin177.erlagGenuegt180 at hg
  unfold erlegt201
  rw [he, hb] at hg
  have hp : 0 < Termin177.hoehe179 v.schaetzwert := by
    unfold Termin177.hoehe179; exact Nat.lt_of_lt_of_le (by decide : 0 < 100000) (Nat.le_max_right _ _)
  cases hv : v.erlegt with
  | none => simp [hv] at hg; omega
  | some s =>
    cases s with
    | sparurkunde a b => simp [hv] at hg; simpa using hg
    | andere b => simp [hv] at hg; omega

/-- **§ 201 Abs 2, Beispiele:** Eine erlegte Sparurkunde über 30 000 Euro mindert um 30 000 Euro; eine andere, nicht geeignete Sache und kein Erlag mindern nichts. -/
theorem erlegt201_beispiele :
    erlegt201 { bieter := .sonstiger, schaetzwert := 30000000, erlassen := 0, erlegt := some (.sparurkunde .einfach 3000000) } = 3000000 ∧
    erlegt201 { bieter := .sonstiger, schaetzwert := 30000000, erlassen := 0, erlegt := some (.andere 3000000) } = 0 ∧
    erlegt201 { bieter := .sonstiger, schaetzwert := 30000000, erlassen := 0, erlegt := none } = 0 := by decide

/-- **§ 201 Abs 1 Satz 1 und 2, Fristende auf einem Feiertag:** Rechtskraft des Zuschlags am 8. 10. 2026: zwei Monate bis zum Feiertag 8. 12., verschoben auf den 9. 12.; am 8. und 9. 12. rechtzeitig, am 10. 12. verspätet. Mit Grundverkehrsgesetz und noch nicht rechtskräftiger Wirksamerklärung läuft die Frist nicht (`ja`); mit Rechtskraft der Wirksamerklärung am 30. 11. 2026 bis 1. 2. 2027 (der 30. 1. ist ein Samstag), am 29. 1. rechtzeitig. Am Tag des Beginns rechtzeitig. -/
theorem rechtzeitig201_feiertag :
    fristEnde201 kalender2026 (kt 2026 10 8) = .am (kt 2026 12 9).val.toTag ∧
    rechtzeitig201 kalender2026 false (kt 2026 10 8) none (kt 2026 12 8) = .ja ∧
    rechtzeitig201 kalender2026 false (kt 2026 10 8) none (kt 2026 12 9) = .ja ∧
    rechtzeitig201 kalender2026 false (kt 2026 10 8) none (kt 2026 12 10) = .nein ∧
    rechtzeitig201 kalender2026 true (kt 2026 10 8) none (kt 2026 12 10) = .ja ∧
    rechtzeitig201 kalender2026 true (kt 2026 10 8) (some (kt 2026 11 30)) (kt 2027 1 29) = .ja ∧
    rechtzeitig201 kalender2026 true (kt 2026 10 8) (some (kt 2026 11 30)) (kt 2027 2 2) = .nein ∧
    rechtzeitig201 kalender2026 false (kt 2026 10 8) none (kt 2026 10 8) = .ja := by
  decide +kernel

/-- **§§ 201 Abs 1 und 202 Abs 1, Ende am Karfreitag:** Rechtskraft des Zuschlags am 3. 2. 2026: die zwei Monate enden rechnerisch am Karfreitag, 3. 4. 2026. Die Frist ist materiell gerechnet: ob der Karfreitag nach Art 5 EuFrÜb zählt, ist offen, das Ende liegt am 3. oder am 7. 4. Erlag am 3. 4. rechtzeitig, am 7. 4. `offen`, am 8. 4. verspätet; ebenso der Übernahmebetrag. -/
theorem rechtzeitig201_karfreitag :
    fristEnde201 kalender2026 (kt 2026 2 3) = .offen (kt 2026 4 3).val.toTag (kt 2026 4 7).val.toTag ∧
    rechtzeitig201 kalender2026 false (kt 2026 2 3) none (kt 2026 4 3) = .ja ∧
    rechtzeitig201 kalender2026 false (kt 2026 2 3) none (kt 2026 4 7) = .offen ∧
    rechtzeitig201 kalender2026 false (kt 2026 2 3) none (kt 2026 4 8) = .nein ∧
    rechtzeitig202 kalender2026 (kt 2026 2 3) (kt 2026 4 7) = .offen := by
  decide +kernel

/-- **§ 202 Abs 1 Satz 1 und § 201 Abs 1 Satz 2, Abweichung:** Bei Grundverkehrsrecht beginnt die Frist für den Übernahmebetrag schon mit der Rechtskraft der Zuschlagserteilung (8. 10. 2026; am 10. 12. verspätet), die für das Meistbot erst mit der Rechtskraft der Wirksamerklärung (30. 11.; am 10. 12. rechtzeitig). Ohne Grundverkehrsrecht rechnen beide gleich (für alle Tage, `rechtzeitig202_wie_201`). -/
theorem rechtzeitig202_grundverkehr :
    rechtzeitig202 kalender2026 (kt 2026 10 8) (kt 2026 12 10) = .nein ∧
    rechtzeitig201 kalender2026 true (kt 2026 10 8) (some (kt 2026 11 30)) (kt 2026 12 10) = .ja := by
  decide +kernel

/-- **§ 202 Abs 1 Satz 1 und § 201 Abs 1 Satz 1 (für alle Eingaben):** Ohne Grundverkehrsrecht ist der Erlag des Übernahmebetrags genau dann rechtzeitig, wenn es der des Meistbots am selben Tag wäre. -/
theorem rechtzeitig202_wie_201 (k : Fristkalender) (r e : KalenderTag) (w : Option KalenderTag) :
    rechtzeitig202 k r e = rechtzeitig201 k false r w e := by
  simp [rechtzeitig202, rechtzeitig201, beginn201]

/-- **§ 201 Abs 3 Satz 1, Grenze:** Zuschlag am 1. 12. 2026: Erlag am 15. 12. (14. Tag) ohne Zinsen, am 16. 12. mit; am Tag des Zuschlags ohne; vor dem Zuschlag `none`. Zuschlag am 24. 11. 2026: der 14. Tag ist der Feiertag 8. 12., Erlag am 9. 12. noch ohne Zinsen. Zuschlag am 20. 3. 2026: der 14. Tag ist der Karfreitag, 3. 4., Erlag am 7. 4. `offen`, am 8. 4. mit Zinsen. -/
theorem zinspflicht201_grenze :
    zinspflicht201 kalender2026 (kt 2026 12 1) (kt 2026 12 15) = some .nein ∧
    zinspflicht201 kalender2026 (kt 2026 12 1) (kt 2026 12 16) = some .ja ∧
    zinspflicht201 kalender2026 (kt 2026 12 1) (kt 2026 12 1) = some .nein ∧
    zinspflicht201 kalender2026 (kt 2026 12 1) (kt 2026 11 30) = none ∧
    zinspflicht201 kalender2026 (kt 2026 11 24) (kt 2026 12 8) = some .nein ∧
    zinspflicht201 kalender2026 (kt 2026 11 24) (kt 2026 12 9) = some .nein ∧
    zinspflicht201 kalender2026 (kt 2026 3 20) (kt 2026 4 7) = some .offen ∧
    zinspflicht201 kalender2026 (kt 2026 3 20) (kt 2026 4 8) = some .ja ∧
    zinspflicht201 kalender2026 (kt 2026 11 24) (kt 2026 12 10) = some .ja := by
  decide +kernel

/-- **§ 201 Abs 3 Satz 1, Lesarten der Grundlage (für alle Eingaben):** Mit dem Vadium ist die Grundlage nie größer als ohne; sie gehen genau um das Vadium auseinander (höchstens bis null). Beispiel: Meistbot 300 000 Euro, Anrechnung 100 000 Euro, Vadium 30 000 Euro: 200 000 Euro oder 170 000 Euro. -/
theorem zinsbasis201_lesarten (m : Nat) (p : List Abzug201) (v a b : Nat) (ha : zinsbasis201 .ohneVadium m p v = some a)
    (hb : zinsbasis201 .mitVadium m p v = some b) : b ≤ a ∧ a ≤ b + v := by
  unfold zinsbasis201 at ha hb
  by_cases h : m < abzug201 p <;> simp [h] at ha hb
  omega

/-- Beispiel zu `zinsbasis201_lesarten`. -/
theorem zinsbasis201_beispiel :
    zinsbasis201 .ohneVadium 30000000 [.anrechnung 10000000] 3000000 = some 20000000 ∧
    zinsbasis201 .mitVadium 30000000 [.anrechnung 10000000] 3000000 = some 17000000 ∧
    zinsbasis201 .ohneVadium 30000000 [.anrechnung 30000001] 3000000 = none := by decide

/-- **§ 201 Abs 3 Satz 1, Rundung (für alle Eingaben):** Abgerundet und aufgerundet liegen höchstens einen Cent auseinander. Beispiele: 100 000 Euro ein Jahr (365 Tage): genau 4 000 Euro; 1 000 Euro einen Tag: 10,95… Cent, also 10 oder 11 Cent. -/
theorem zinsen201_rundung (basis tage : Nat) :
    zinsen201 .ab basis tage ≤ zinsen201 .auf basis tage ∧ zinsen201 .auf basis tage ≤ zinsen201 .ab basis tage + 1 := by
  simp only [zinsen201]
  omega

/-- Beispiele zu `zinsen201_rundung`. -/
theorem zinsen201_beispiele :
    zinsen201 .ab 10000000 365 = 400000 ∧ zinsen201 .auf 10000000 365 = 400000 ∧
    zinsen201 .ab 100000 1 = 10 ∧ zinsen201 .auf 100000 1 = 11 := by decide

/-- **§ 201 Abs 3 Satz 2 und § 202, Beispiele:** Zinsen und Übernahmebetrag fallen in die Verteilungsmasse; die Feststellung nach § 202 Abs 2 ist Pflicht, wenn nicht rechtzeitig erlegt ist; die Exekution nach Rechtskraft auf Antrag des betreibenden Gläubigers oder einer gewiesenen Person. -/
theorem masse202_beispiele :
    masse201 .zinsenAbs3 = .besteht ∧ masse201 .zinsenErlegt = .besteht ∧ masse201 .uebernahmebetrag = .besteht ∧
    masse201 .anderer = .nichtGeregelt ∧
    feststellung202 .nein = .besteht ∧ feststellung202 .ja = .nichtGeregelt ∧ feststellung202 .offen = .offen ∧
    exekution202 true .betreibenderGlaeubiger = .besteht ∧ exekution202 true .gewiesen = .besteht ∧
    exekution202 false .gewiesen = .nichtGeregelt ∧ exekution202 true .sonstiger = .nichtGeregelt := by decide

/-- **§ 203 Abs 1, Grenze:** Kapital 100 000 Euro: wiederkehrende Leistungen von 4 000 Euro im Jahr übersteigen vier von Hundert nicht (nicht geregelt), 4 000,01 Euro schon (Kündigung möglich); nicht in Anrechnung übernommen: nicht geregelt; Kapital null `none`. -/
theorem kuendigung203_grenze :
    kuendigung203 true 400000 10000000 = some .nichtGeregelt ∧ kuendigung203 true 400001 10000000 = some .besteht ∧
    kuendigung203 false 400001 10000000 = some .nichtGeregelt ∧ kuendigung203 true 400001 0 = none := by decide

/-- **§ 203 Abs 2 (für alle Eingaben):** Die Frist ist nie länger als ein halbes Jahr; eine kürzere vertragliche gilt (drei Monate), eine längere nicht (zwölf Monate: sechs). -/
theorem frist203_grenzen (v : Option Nat) : frist203 v ≤ 6 ∧ frist203 (some 3) = 3 ∧ frist203 (some 12) = 6 ∧ frist203 none = 6 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  cases v with
  | none => simp [frist203]
  | some m => exact Nat.min_le_right m 6

/-- **§ 204, Beispiele:** Beim Superädifikat tritt der Ersteher ein; der Eigentümer kann aus wichtigem Grund kündigen. Bei der Liegenschaft sagt § 204 nichts. -/
theorem superaedifikat204_beispiele :
    eintritt204 .superaedifikat = .besteht ∧ eintritt204 .liegenschaft = .nichtGeregelt ∧
    kuendigung204 .superaedifikat .ja = .besteht ∧ kuendigung204 .superaedifikat .offen = .offen ∧
    kuendigung204 .superaedifikat .nein = .nichtGeregelt ∧ kuendigung204 .baurecht .ja = .nichtGeregelt := by decide

/-- **§ 190 und § 191 Z 2 mit § 201 Abs 1 (für alle Eingaben):** Steht die Säumnis nach der gesetzlichen Frist fest, gibt `antrag190Nach201` dieselbe Antwort wie `Verwaltung188.antragNach190` und `einfluss191Nach201` dieselbe wie `Verwaltung188.einfluss191` mit dieser Säumnis als Tatsache. -/
theorem saeumnis201_wie_190_191 (s : Sicht5b) (g : Gegenstand97) (z : Verwaltung188.Zuschlag190) (ue : Bool) (v : Bool) (f : Ausgang)
    (k : Fristkalender) (gv : Bool) (r : KalenderTag) (w e : Option KalenderTag) (t : KalenderTag) :
    (nichtSaeumig201 k gv r w e t = .ja →
      antrag190Nach201 s g z ue k gv r w e t = Verwaltung188.antragNach190 s g z ue (.ersteher false) ∧
      einfluss191Nach201 v f k gv r w e t = Verwaltung188.einfluss191 (.ersteher v false) f) ∧
    (nichtSaeumig201 k gv r w e t = .nein →
      antrag190Nach201 s g z ue k gv r w e t = Verwaltung188.antragNach190 s g z ue (.ersteher true) ∧
      einfluss191Nach201 v f k gv r w e t = Verwaltung188.einfluss191 (.ersteher v true) f) := by
  refine ⟨fun h => ?_, fun h => ?_⟩ <;> simp [antrag190Nach201, einfluss191Nach201, h]

/-- **§ 190 und § 191 Z 2 mit § 201 Abs 1, Fristende auf einem Feiertag:** Rechtskraft des Zuschlags am 8. 10. 2026, Frist bis 9. 12. (der 8. 12. ist Feiertag), kein Erlag. Am 8. und 9. 12. nicht säumig: Antrag nach § 190 möglich, Einflussnahme wie der betreibende Gläubiger. Am 10. 12. säumig: Antrag nach der Rechtsprechung `ausgeschlossen`, nach dem Wortlaut nicht geregelt, Einflussnahme nicht geregelt. Am 1. 12. erlegt: am 10. 12. nicht säumig; Erlag erst am 11. 12.: am 10. 12. säumig. Ist der Ersteher selbst Verwalter, sagt Z 2 nichts. Übergabe ohne Zuschlag: `none` wie § 190. -/
theorem saeumnis201_feiertag :
    antrag190Nach201 .rechtsprechung .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none none (kt 2026 12 8) = some .besteht ∧
    antrag190Nach201 .rechtsprechung .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none none (kt 2026 12 9) = some .besteht ∧
    antrag190Nach201 .rechtsprechung .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none none (kt 2026 12 10) = some .ausgeschlossen ∧
    antrag190Nach201 .wortlaut .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none none (kt 2026 12 10) = some .nichtGeregelt ∧
    antrag190Nach201 .rechtsprechung .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none (some (kt 2026 12 1)) (kt 2026 12 10) = some .besteht ∧
    antrag190Nach201 .rechtsprechung .liegenschaft .erteilt false kalender2026 false (kt 2026 10 8) none (some (kt 2026 12 11)) (kt 2026 12 10) = some .ausgeschlossen ∧
    antrag190Nach201 .rechtsprechung .liegenschaft .nichtErteilt true kalender2026 false (kt 2026 10 8) none none (kt 2026 12 9) = none ∧
    einfluss191Nach201 false .besteht kalender2026 false (kt 2026 10 8) none none (kt 2026 12 8) = .besteht ∧
    einfluss191Nach201 false .besteht kalender2026 false (kt 2026 10 8) none none (kt 2026 12 9) = .besteht ∧
    einfluss191Nach201 false .besteht kalender2026 false (kt 2026 10 8) none none (kt 2026 12 10) = .nichtGeregelt ∧
    einfluss191Nach201 true .besteht kalender2026 false (kt 2026 10 8) none none (kt 2026 12 8) = .nichtGeregelt := by
  decide +kernel

/-- **§ 201 Abs 1 Satz 2 und § 183 Abs 1 Satz 4 (für alle Eingaben):** Wird der Zuschlag nach `Zuschlag182.art183` unter Vorbehalt erteilt, beginnt die Frist für den Erlag mit der Rechtskraft der Wirksamerklärung, sonst mit der der Zuschlagserteilung. -/
theorem beginn201_wie_183 (gv : Bool) (r : KalenderTag) (w : Option KalenderTag) :
    beginn201 gv r w = (if Zuschlag182.art183 gv = .vorbehalten then w else some r) := by
  cases gv <;> rfl


end AustrianLawLean.EO.Lasten200
