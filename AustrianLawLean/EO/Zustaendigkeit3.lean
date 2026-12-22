import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.JN.Zustaendigkeit
import AustrianLawLean.EO.Uebergang502

/-!
# Sachliche und örtliche Zuständigkeit des Exekutionsgerichts (§§ 3, 4, 5, 5a EO)

Das Modul erfasst die sachliche Zuständigkeit der Bezirksgerichte für Bewilligung und Vollzug der Exekution auf Grund der Titel der §§ 1 und 2 (§ 3), die örtliche Zuständigkeit bei der Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen nach dem allgemeinen Gerichtsstand der verpflichteten Partei und, wenn sie im Inland keinen hat, nach der Belegenheit des Vermögens, bei Geldforderungen nach dem allgemeinen Gerichtsstand des Drittschuldners, bei Vermögensrechten nach der stärksten Beziehung (§ 4), die Wahl des betreibenden Gläubigers unter mehreren allgemeinen Gerichtsständen und die Überweisung an das Gericht, das zuerst bewilligt hat (§ 5), und die Überweisung nach Verlegung des allgemeinen Gerichtsstands (§ 5a). Den allgemeinen Gerichtsstand rechnet es über `JN.Zustaendigkeit.allgemeineGerichtsstaende` (§§ 65, 66 JN), den Titel über `EO.Exekutionstitel1.exekutionstitel2`. Die zentralen Bausteine für die folgenden Paragraphen (§ 5c verweist auf § 4, § 6 wählt unter mehreren zuständigen Gerichten) sind `gerichteNach4`, `oertlichZustaendig4` und `wahl5`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 3 (`NOR40233490`), § 4 (`NOR40233491`), § 5 (`NOR40233492`), § 5a (`NOR40233498`).

Zitate:
* **§ 3 EO:**
  * § 3: „Zur Bewilligung und zum Vollzug der Exekution auf Grund der in §§ 1 und 2 angeführten Exekutionstitel sind, soweit dieses Gesetz nichts anderes bestimmt, die Bezirksgerichte in Zivilsachen zuständig (Exekutionsgericht).“
* **§ 4 EO:**
  * § 4 Abs 1: „Zur Bewilligung und zum Vollzug der Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen ist, soweit nichts anderes bestimmt wird, das Bezirksgericht zuständig, in dessen Sprengel die Person, gegen die Exekution geführt werden soll (verpflichtete Partei), ihren allgemeinen Gerichtsstand hat.“
  * § 4 Abs 2 Satz 1: „Hat die verpflichtete Partei im Inland keinen allgemeinen Gerichtsstand, so ist das Bezirksgericht zuständig, in dessen Sprengel sich das bewegliche Vermögen, auf das Exekution geführt werden soll, befindet.“
  * § 4 Abs 2 Satz 2: „Die Belegenheit von Geldforderungen richtet sich nach dem allgemeinen Gerichtsstand des Drittschuldners.“
  * § 4 Abs 2 Satz 3: „Vermögensrechte (§§ 326 ff) gelten als an jenem Ort belegen, zu dem ihre stärkste Beziehung besteht.“
* **§ 5 EO:**
  * § 5 Abs 1: „Hat die verpflichtete Partei bei mehreren inländischen Bezirksgerichten ihren allgemeinen Gerichtsstand, so hat die anspruchsberechtigte Partei (betreibender Gläubiger) die Wahl, bei welchem Exekutionsgericht sie die Bewilligung der Exekution beantragt.“
  * § 5 Abs 2: „Wenn von einem Gläubiger oder mehreren Gläubigern gegen eine verpflichtete Partei bei mehreren Gerichten, in deren Sprengeln die verpflichtete Partei einen allgemeinen Gerichtsstand hat, Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen geführt wird, so sind die Verfahren an das Gericht zu überweisen, das die Exekution zuerst bewilligt hat.“
  * § 5 Abs 3: „Hat die verpflichtete Partei im Inland keinen allgemeinen Gerichtsstand und wird von einem Gläubiger oder mehreren Gläubigern gegen die verpflichtete Partei bei mehreren Gerichten Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen geführt, so sind die Verfahren nur dann an das Gericht zu überweisen, das die Exekution zuerst bewilligt hat, wenn dies zur Vereinfachung des Exekutionsverfahrens, zur vorteilhafteren Verwertung der Vermögensobjekte oder zur Verminderung der Exekutionskosten geeignet ist.“
* **§ 5a EO:**
  * § 5a Satz 1: „Verlegt der Verpflichtete seinen allgemeinen Gerichtsstand im Inland, so sind die Exekutionsverfahren zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen an das Gericht, in dessen Sprengel die verpflichtete Partei ihren allgemeinen Gerichtsstand hat, zu überweisen.“
  * § 5a Satz 2: „Innerhalb eines Ortes mit mehreren Sprengeln hat eine Überweisung nur stattzufinden, wenn dies zur Vereinfachung des Exekutionsverfahrens, zur vorteilhafteren Verwertung der Vermögensobjekte oder zur Verminderung der Exekutionskosten geeignet ist.“
  * § 5a Satz 3: „Von der Überweisung nicht umfasst ist die Durchführung des Verteilungsverfahrens eines bereits erzielten Erlöses.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 3 (76 Treffer; nur die ersten zehn gelesen, die übrigen 66 nicht gelesen), § 4 (47 Treffer; nur die ersten zehn gelesen, die übrigen 37 nicht gelesen), § 5 (1 Treffer, gelesen), § 5a (0 Treffer; das heißt nur, dass unter ‚EO §5a‘ nichts verzeichnet ist). VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 3, OGH **RS0000072** (`ECLI:AT:OGH0002:1979:RS0000072`, 3Ob88/79; 3Ob172/09d; 3Ob201/12y; 3Ob89/14f; 3Ob242/14f; 3Ob85/26k; 3Ob95/26f; 2026-09-29): »Die Frage, ob die Exekutionsbewilligung durch den Exekutionstitel gedeckt ist, kann nicht Gegenstand einer Impugnationsklage sein; diese ist vielmehr auf die im § 36 Abs 1 EO angeführten Einwendungen beschränkt.« Einordnung: Impugnationsklage (§ 36 EO), nicht die Zuständigkeit; nicht modelliert.
* § 3, OGH **RS0013464** (`ECLI:AT:OGH0002:1993:RS0013464`, 3Ob160/93; 3Ob102/06f; 3Ob169/07k; 3Ob17/09k; 3Ob210/10v; 3Ob13/17h; 3Ob215/16p; 3Ob33/16y; 3Ob173/18i; 3Ob193/18f; 3Ob51/19z (3Ob52/19x; 3Ob53/19v; 3Ob54/19s; 3Ob55/19p; 3Ob56/19k); 3Ob44/26f; 2026-04-29): »Die materielle Berechtigung des betriebenen Anspruchs ist, soweit davon nicht die Bestimmung des § 7 Abs 1 (eingeschränkt durch § 10a EO) und Abs 2 EO betroffen sind, vor der Exekutionsbewilligung nicht zu prüfen (hier: Verjährung des betriebenen Unterhaltsrückstandes).« Einordnung: Prüfung bei der Bewilligung (§ 7 EO); nicht modelliert.
* § 3, OGH **RS0106418** (`ECLI:AT:OGH0002:1996:RS0106418`, 3Ob2286/96i; 3Ob207/25z; 3Ob196/25g; 2026-03-25): »Bereits mit der Stellung des Exekutionsantrages wird in die Rechtssphäre des Verpflichteten eingegriffen; mit diesem Zeitpunkt wird das Vollstreckungsrechtsverhältnis begründet, der Verpflichtete ist damit antragslegitimiert und rechtsmittellegitimiert.« Einordnung: Beginn des Vollstreckungsrechtsverhältnisses und Legitimation; nicht modelliert.
* § 3, OGH **RS0000031** (`ECLI:AT:OGH0002:1974:RS0000031`, 3Ob222/73; 3Ob70/92; 3Ob133/99a; 3Ob113/05x; 3Ob102/06f; 3Ob17/09k; 3Ob215/16p; 3Ob208/25x; 2026-01-27): »Bei der Entscheidung über den Exekutionsantrag sind grundsätzlich nur das Vorbringen des betreibenden Gläubigers und die seinem Antrag angeschlossenen Urkunden (Exekutionstitel udgl) zu berücksichtigen (§ 54 EO).« Einordnung: Entscheidungsgrundlage der Bewilligung (§ 54 EO); nicht modelliert.
* § 3, OGH **RS0000122** (`ECLI:AT:OGH0002:1960:RS0000122`, 3Ob516/59; 3Ob178/65; 3Ob150/66; 3Ob15/69; 3Ob29/74; 3Ob1042/95; 3Ob21/03i; 3Ob180/14p; 3Ob215/16p; 3Ob193/18f; 3Ob208/25x; 2026-01-27): »Bei der Bewilligung der Exekution ist der Exekutionstitel und die beantragte Exekutionsart zu prüfen.« Einordnung: Prüfungsumfang der Bewilligung; nicht modelliert.
* § 3, OGH **RS0000989** (`ECLI:AT:OGH0002:1973:RS0000989`, 3Ob76/73 (3Ob77/73-3Ob81/73); 3Ob4/74; 3Ob131/75; 3Ob44/77; 3Ob164/79; 3Ob205/07d; 3Ob127/10p; 3Ob132/25w; 2025-11-26): »Die Klage nach § 36 Abs 1 Z 1 EO ist nur aus dem angeführten Grunde (§§ 7 Abs 2, 9 EO) berechtigt, nicht aber, wenn bei der Exekutionsbewilligung sonstige Grundsätze des § 7 EO verletzt wurden und aus diesem Grund Einwendungen nach § 36 EO erhoben werden.« Einordnung: Impugnationsklage; nicht modelliert.
* § 3, OGH **RS0121588** (`ECLI:AT:OGH0002:2006:RS0121588`, 3Ob146/06a; 3Ob181/07z; 17Ob28/07b; 3Ob205/07d; 4Ob83/12b; 4Ob182/13p; 10ObS24/23m; 3Ob99/25t; 2025-07-23): »Nach der Entscheidung des EuGH Rs C-234/04 gebietet es der sich aus Art 10 EG ergebende Grundsatz der Zusammenarbeit einem nationalen Gericht nicht, von der Anwendung innerstaatlicher Verfahrensvorschriften zu dem Zweck abzusehen, eine in Rechtskraft erwachsene gerichtliche Entscheidung zu überprüfen und aufzuheben, falls sich zeigt, dass sie gegen Gemeinschaftsrecht verstößt.« Einordnung: Rechtskraft und Unionsrecht; nicht einschlägig, nicht modelliert.
* § 3, OGH **RS0000020** (`ECLI:AT:OGH0002:1950:RS0000020`, 2Ob254/50; 2Ob337/50; 3Ob406/52; 3Ob521/53; 7Ob198/57; 3Ob319/58; 3Ob560/57; 3Ob606/53; 3Ob105/55; 2Ob353/35; 2Ob600/38; 3Ob752/37; 3Ob27/62; 3Ob144/62; 1Ob457/55; 3Ob151/68; 3Ob101/69; 3Ob140/10z; 3Ob178/13t; 3Ob234/24v; 2025-01-22): »Für die Beurteilung der Zulässigkeit einer Exekutionsbewilligung ist der Zeitpunkt der Antragstellung maßgebend.« Einordnung: Angewandt auf den Titel in `EO.Exekutionstitel1.amZeitpunkt1` (Folgerung; Spannung zu RS0000019 dort).
* § 3, OGH **RS0000019** (`ECLI:AT:OGH0002:1935:RS0000019`, 2Ob353/35; 1Ob457/55; 3Ob151/68; 3Ob101/69; 3Ob39/70; 3Ob124/71; 3Ob33/72; 3Ob23/76; 3Ob72/76; 3Ob98/78; 3Ob146/78; 3Ob22/79; 3Ob22/82; 3Ob200/82; 3Ob94/83; 3Ob85/86; 3Ob93/86; 3Ob75/90; 3Ob83/90; 3Ob28/91; 3Ob46/95; 3Ob118/95; 3Ob170/03a; 3Ob229/03b; 3Ob162/06d; 3Ob168/06m; 3Ob56/07t; 3Ob18/07d; 3Ob140/10z; 3Ob182/12d; 3Ob178/13t; 3Ob234/24v; 2025-01-22): »Für die Beurteilung des Exekutionsansuchens ist der Zeitpunkt der Beschlussfassung maßgebend.« Einordnung: Ebenso (`EO.Exekutionstitel1.amZeitpunkt1`).
* § 3, OGH **RS0000085** (`ECLI:AT:OGH0002:1955:RS0000085`, 1Ob454/55; 7Ob18/57 (7Ob202/57); 3Ob180/55; 3Ob29/74; 3Ob120/80; 3Ob58/82; 3Ob23/84; 3Ob53/88; 3Ob74/92; 3Ob63/95; 3Ob2021/96v; 3Ob28/99k; 3Ob133/99a; 3Ob149/02m; 3Ob21/03i; 3Ob170/03a; 3Ob226/03m; 3Ob309/04v; 3Ob113/05x; 3Ob22/06s; 3Ob217/05s; 3Ob16/06h; 3Ob102/06f; 9Ob83/06f; 3Ob26/08g; 3Ob264/09h; 3Ob217/10y; 3Ob86/11k; 3Ob136/13s; 3Ob180/14p; 3Ob223/23z; 2024-04-03): »In die Prüfung der Frage, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt besteht, hat sich das zur Bewilligung der Exekution berufene Gericht nicht einzulassen.« Einordnung: Prüfungsumfang der Bewilligung; das Modell rechnet die Belegenheit einer Forderung (§ 4 Abs 2 Satz 2) nach dem behaupteten Drittschuldner, ohne den Bestand der Forderung zu prüfen.
* § 4, OGH **RS0135250** (`ECLI:AT:OGH0002:2024:RS0135250`, 3Ob152/24k; 3Ob32/25i; 2025-06-24): »Für die Rechteexekution auf die Top-Level-Domain „at“ ist jenes Gericht zuständig, in dessen Sprengel sich der Sitz der österreichischen Registrierungsstelle befindet. Für eine Exekution auf die Top-Level-Domain „com“ fehlt hingegen die internationale Zuständigkeit.« Einordnung: Anwendung des § 4 Abs 2 Satz 3 auf ein Vermögensrecht; im Modell ist der Sprengel der stärksten Beziehung Eingabe (`domain4_beispiele`). Dass für ‚com‘ die internationale Zuständigkeit fehlt, gibt das Modell als ‚nicht geregelt‘ (kein Ort im Inland), nicht als eigenen Ausschluss.
* § 4, OGH **RS0001639** (`ECLI:AT:OGH0002:1992:RS0001639`, 3Ob100/92; 8Ob139/22g; 2022-11-21): »Wird die Bewilligung der Exekution beim Titelgericht beantragt, so hat dieses das Vorliegen der Voraussetzungen für den Eintritt der Vollstreckbarkeit von Amts wegen zu prüfen.« Einordnung: Ergangen zu einer früheren Fassung des § 4 (Bewilligung beim Titelgericht); der geltende § 4 kennt das Titelgericht nicht. Nicht modelliert.
* § 4, OGH **RS0110127** (`ECLI:AT:OGH0002:1998:RS0110127`, 3Ob393/97h (3Ob394/97f); 8Ob139/22g; 2022-11-21): »Ist der handelsrechtliche Sitz einer Gesellschaft eine "reine Briefkastenadresse", tritt an die Stelle dieses Sitzes als Abgabestelle jener Ort, an dem deren Hauptverwaltung geführt wird.« Einordnung: Abgabestelle für die Zustellung, nicht der allgemeine Gerichtsstand; nicht modelliert.
* § 4, OGH **RS0000190** (`ECLI:AT:OGH0002:1951:RS0000190`, 3Ob48/51; 3Ob320/51; 1Ob640/92; 5Ob83/19w; 2019-07-31): »Die Erhebung eines unzulässigen Rechtsmittels schiebt weder den Eintritt der Rechtskraft, noch den der Vollstreckbarkeit hinaus.« Einordnung: Betrifft den Titel (§ 1 Z 1), nicht den geltenden § 4; im Modul `EO.Exekutionstitel1` in der Wertung zum hemmenden Rechtsmittel enthalten (Folgerung).
* § 4, OGH **RS0000131** (`ECLI:AT:OGH0002:1962:RS0000131`, 3Ob166/62; 3Ob108/69; 3Ob120/71; 3Ob183/76; 3Ob120/85; 3Ob171/88; 3Ob53/90; 3Ob48/90; 3Ob103/90; 3Ob15/95; 3Ob119/95; 3Ob153/18y; 2018-12-19): »Das Fehlen eines urkundlichen Nachweises im Sinne des Art 7 Abs 2 obigen Vertrages rechtfertigt nicht die Abweisung des Gesuches; es handelt sich um ein Formgebrechen, das durch einen Auftrag zur Verbesserung gemäß §§ 84, 85 ZPO, § 78 EO behoben werden kann (JBl 1958,629)« Einordnung: Verbesserung von Formgebrechen des Antrags (zu einer früheren Fassung des § 4); nicht modelliert.
* § 4, OGH **RS0000176** (`ECLI:AT:OGH0002:1976:RS0000176`, 3Ob272/75; 3Ob183/76; 3Ob35/78; 3Ob47/82; 3Ob147/83; 3Ob55/84; 3Ob169/88; 3Ob119/95; 3Ob100/17b; 3Ob153/18y; 2018-12-19): »Der gemäß §§ 4 Abs 2, 54 EO mit dem Exekutionsantrag vorzulegende Exekutionstitel ist durch Vorlage einer geschäftsordnungsmäßigen Ausfertigung des Titelgerichtes beizubringen.« Einordnung: Nennt einen § 4 Abs 2 über die Vorlage des Titels, den es in der geltenden Gliederung nicht gibt (früherer Fassung); nicht modelliert.
* § 4, OGH **RS0000114** (`ECLI:AT:OGH0002:1957:RS0000114`, 7Ob139/57; 1Ob43/58; 3Ob269/59; 3Ob116/73; 3Ob50/89; 3Ob77/04a; 3Ob321/04h; 3Ob70/18t; 2018-05-23): »Das im § 4 Abs 2 EO aufgestellte Erfordernis der Beisetzung der Vollstreckbarkeitsbestätigung gilt auch für Vergleiche.« Einordnung: Ebenso frühere Fassung (Vollstreckbarkeitsbestätigung, heute § 7 EO); nicht modelliert.
* § 4, OGH **RS0000166** (`ECLI:AT:OGH0002:1978:RS0000166`, 3Ob98/78; 4Ob587/78; 1Ob633/82; 1Ob541/88; 4Ob1505/91; 7Ob550/91; 2Ob528/92; 1Ob602/92; 10Ob1600/95; 1Ob571/95; 1Ob98/97m; 4Ob164/98s; 4Ob231/99w; 2Ob319/99x; 9Ob34/01t; 1Ob16/02p; 7Ob77/02b; 3Ob204/02z; 6Ob37/03i; 2Ob133/07h; 9Ob71/10x; 10Ob80/11d; 1Ob117/13g; 3Ob238/13s; 10Ob56/13b; 1Ob44/17b; 2017-05-24): »Gerichtliche Unterhaltsvergleiche betreffend eheliche Kinder bedürfen zu ihrer Gültigkeit und zu ihrer Rechtswirksamkeit als Exekutionstitel auch nach der neuen Rechtslage der pflegschaftsbehördlichen Genehmigung.« Einordnung: Wirksamkeit eines Vergleichs als Titel (§ 1 Z 5), nicht die Zuständigkeit; nicht modelliert.
* § 4, OGH **RS0000188** (`ECLI:AT:OGH0002:1961:RS0000188`, 3Ob345/61; 3Ob16/72; 3Ob93/72; 3Ob49/79; 3Ob289/04b; 2Ob232/08v; 4Ob16/10x; 1Ob22/14p; 2014-02-27): »Die Bestätigung der Vollstreckbarkeit bedeutet nicht nur, dass der Titel keinem, die Exekution hemmenden Rechtszug unterliegt, sondern auch, dass die Leistungsfrist, deren Beginn sich aus dem Titel allein nicht ergibt, verstrichen ist.« Einordnung: Vollstreckbarkeitsbestätigung (§ 7 EO); nicht modelliert.
* § 4, OGH **RS0000184** (`ECLI:AT:OGH0002:1984:RS0000184`, 3Ob55/84; 3Ob106/86; 3Ob106/92; 3Ob69/11k; 2011-07-06): »Auch für den Bereich des New Yorker Unterhaltsschutzabkommens ist auf der Beibringung einer beweiskräftigen Ausfertigung der Entscheidung zu bestehen, die im anderen Staat vollstreckt werden soll.« Einordnung: Vorlage ausländischer Titel; nicht modelliert.
* § 5, OGH **RS0121675** (`ECLI:AT:OGH0002:2007:RS0121675`, 2Ob192/06h; 3Ob19/07a; 8Ob148/06g; 2Ob155/07v; 3Ob138/08b; 9Ob74/07h; 10Ob60/09k; 10Ob46/09a; 2Ob130/09w; 10Ob3/10d; 1Ob160/09z; 2010-05-05): »Im Abschöpfungsverfahren mit Restschuldbefreiung (§§ 199 ff KO) sind die vom unterhaltspflichtigen Schuldner dem Treuhänder abgetretenen Forderungen aus einem Arbeitsverhältnis (Abschöpfungsbeträge) von der Unterhaltsbemessungsgrundlage ebenso abzuziehen wie die aufgrund eines gerichtlich bestätigten Zahlungsplans geleisteten Schuldenzahlungen.« Einordnung: Unterhaltsbemessung; betrifft nicht § 5 EO (Treffer der Volltextsuche), nicht modelliert.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚zuerst bewilligt‘ am selben Tag (§ 5 Abs 2 und 3):** Haben zwei Gerichte die Exekution am selben Tag bewilligt, sagt der Text nicht, welches zuerst bewilligt hat; die Stunde ist nicht Eingabe: `offen` (`ueberweisung5`).
* **Alte und neue Verfahren nebeneinander (§ 5 Abs 2 und 3, § 502 Abs 1):** Ob ein Verfahren mit Antrag bis 30. Juni 2021 bei der Zahl der Gerichte und bei ‚zuerst bewilligt‘ mitzählt, sagt der Text nicht: `offen`, wenn es darauf ankommt (`ueberweisung5_stichtag`).
* **Mehrere Gerichte nach § 502 Abs 4:** Abs 4 spricht von ‚dem‘ zuständigen Bezirksgericht. Sind mehrere zuständig und dort Verfahren anhängig oder ist auch das bisherige zuständig, sagt er nicht, an welches: `offen` (`ueberweisungAlt502`). Der Verweis auf „§§ 4 ff“ umfasst dem Wortlaut nach auch § 5 Abs 2; danach käme das Gericht in Betracht, das die Exekution zuerst bewilligt hat. Diese Lesart ist möglich, aber nicht gerechnet: `ueberweisungAlt502` wendet nur § 4 an.
* **Mehrere neue allgemeine Gerichtsstände (§ 5a Satz 1):** Verlegt der Verpflichtete seinen Gerichtsstand und hat er danach mehrere, sagt der Text nicht, an welches Gericht zu überweisen ist: `offen` (`ueberweisung5a`).
* **‚nur dann … wenn‘ (§ 5 Abs 3, § 5a Satz 2):** Die Eignung ist notwendige Bedingung. Die Pflicht zur Überweisung steht in § 5 Abs 3 im selben Satz (‚sind … zu überweisen‘), in § 5a in Satz 1; ist die Eignung gegeben, gilt diese Pflicht (`besteht`).
* **Drittschuldner mit mehreren allgemeinen Gerichtsständen (§ 4 Abs 2 Satz 2):** Nach § 66 Abs 3 JN ist bei jedem dieser Gerichte ein allgemeiner Gerichtsstand begründet; die Forderung ist deshalb an jedem belegen, und jedes dieser Bezirksgerichte ist nach § 4 Abs 2 zuständig (`belegenheit4`).

## Befunde

Das Modul `Zustaendigkeit3` bildet §§ 3, 4, 5 und 5a EO in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `JN.Zustaendigkeit` (§ 49 JN, `exekutionsgericht3_49_beispiel`):** Für Exekutionen auf Grund der Titel der §§ 1 und 2 sind ohne andere Bestimmung der EO die Bezirksgerichte zuständig, ohne Wertgrenze; im Beispiel gehört eine Forderung von 20 000 Euro im Streitverfahren vor den Gerichtshof erster Instanz. `exekutionsgericht3` hat keinen Parameter für den Wert.
* **Rangfolge des § 4 (`abs1_vor_abs2_4`, `abs2_4`):** Hat die verpflichtete Partei im Inland einen allgemeinen Gerichtsstand, ist die Belegenheit des Vermögens für alle Eingaben unerheblich; nur ohne ihn entscheidet sie.
* **Abgleich mit § 66 JN (`geldforderung4_wie_66`, `wahl5_wie_66`):** Eine Geldforderung ist für alle Eingaben genau bei den allgemeinen Gerichtsständen des Drittschuldners nach `JN.Zustaendigkeit.allgemeineGerichtsstaende` belegen. Hat die verpflichtete Partei mehrere allgemeine Gerichtsstände, kann der Gläubiger genau dort wählen, wo nach `JN.Zustaendigkeit.moeglicheGerichte` eine Klage ohne Erfüllungsort und Vereinbarung anzubringen wäre.
* **Überweisung (`ueberweisung5_beispiele`, `ueberweisung5_abs3`, `verteilung5a_nie_besteht`):** Bewilligt am 9. und 10. 12. 2026: an das Gericht vom 9. 12.; am selben Tag `offen`. Ohne allgemeinen Gerichtsstand im Inland nur bei Eignung. Das Verteilungsverfahren eines erzielten Erlöses wird nach Verlegung für alle Eingaben nie überwiesen.

**Annahmen:**

* **Übergangsrecht:** §§ 3 bis 5a gelten in der geltenden Fassung nur für Verfahren, in denen der Exekutionsantrag nach dem 30. Juni 2021 bei Gericht eingelangt ist (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). `ueberweisung5` und `ueberweisung5a` prüfen das, die übrigen Funktionen setzen es voraus; die Überweisung älterer Verfahren auf bewegliche Sachen rechnet `ueberweisungAlt502` (§ 502 Abs 4).
* Kodierung: Zuständigkeit oder Pflicht zur Überweisung = `besteht`; ‚nur dann … wenn‘ nicht erfüllt oder ‚nicht umfasst‘ = `ausgeschlossen`; der Text schweigt (anderes Gericht, andere Exekutionsart, eine andere Bestimmung geht vor) = ‚nicht geregelt‘. Eine örtliche Zuständigkeit eines anderen Gerichts schließt § 4 nicht aus (kein ‚nur‘).
* Gerichte und Sprengel sind natürliche Zahlen als Kennung des Bezirksgerichts; die allgemeinen Gerichtsstände kommen aus `JN.Zustaendigkeit.Gerichtsstandslage` (Wohnsitze und gewöhnliche Aufenthalte, nur inländische Sprengel; der Sitz einer juristischen Person nach § 75 JN ist dort nicht modelliert und wird als Wohnsitz eingegeben). Doppelte Sprengel zählen einmal.
* Ob eine andere Bestimmung der EO vorgeht (§ 3, § 4 Abs 1), ist eine Wertung. Die Eignung nach § 5 Abs 3 und § 5a Satz 2 ist eine Wertung je Fall (die drei Zwecke zusammen). §§ 3 bis 5a enthalten keine Frist; Tage (`KalenderTag`) braucht das Modell nur für ‚zuerst bewilligt‘.

## Mutationstest

`tools/mutiere.py` (22. Dezember 2026, mit Übergangsrecht, voller Lauf): 61 Mutanten, 43 gültig, 42 getötet, 1 überlebt, 18 ungültig. Der Überlebende vertauscht zwei Bedingungen in `ueberweisungAlt502`, die beide erfüllt sein müssen (gleichwertig). Fünf Handmutanten zum Übergangsrecht (`ueberweisung5`, `ueberweisung5a`, `ueberweisungAlt502`), alle getötet. Nach dem Review nur `ueberweisung5`: 14 Mutanten, 8 gültig, 7 getötet, 1 überlebt, 6 ungültig; der Überlebende (nur die Rechnung mit allen Verfahren) bricht jetzt am ergänzten Beispiel in `ueberweisung5_abs3_stichtag`, ebenso vier weitere Handmutanten.

Handmutanten für die Definitionen ohne gültigen Werkzeug-Mutanten (Kopien unter `~/scratch/eo/tmp-Zustaendigkeit3/`), alle getötet: `belegenheit4` mit nur den Wohnsitzen des Drittschuldners (`gerichteNach4_beispiele`, `geldforderung4_wie_66`) und ohne Sprengel für die Sache (`gerichteNach4_beispiele`, `oertlichZustaendig4_beispiele`); `gerichteNach4` mit der Belegenheit auch bei allgemeinem Gerichtsstand (`gerichteNach4_beispiele`, `abs1_vor_abs2_4`, `oertlichZustaendig4_beispiele`) und ohne das Entfernen doppelter Sprengel (`gerichteNach4_beispiele`, `abs1_vor_abs2_4`).

## Nicht modelliert

Nicht abgebildet sind die Bestimmungen der EO, die etwas anderes bestimmen (§ 3, § 4 Abs 1; als Wertung), die internationale Zuständigkeit (RS0135250 zu ‚com‘), der Sitz juristischer Personen (§ 75 JN), die Prüfung bei der Bewilligung (§§ 7, 54 EO) und die Impugnationsklage (die gelesenen Rechtssätze zu § 3), und die Rechtssätze zu früheren Fassungen des § 4.

Alle Stellen der §§ 3, 4, 5 und 5a sind in Definitionen oder Sätzen zugeordnet; es gibt keine `@nicht-modelliert`-Stelle.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 5, 5a EO, OGH RS0135250 | `ueberweisung5_stichtag`, `ueberweisungAlt502_beispiele`, `exekutionsgericht3_49_beispiel`, `abs1_vor_abs2_4`, `geldforderung4_wie_66`, `wahl5_wie_66`, `ueberweisung5_beispiele`, `verteilung5a_nie_besteht`

namespace AustrianLawLean.EO.Zustaendigkeit3

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsstandslage allgemeineGerichtsstaende)
open AustrianLawLean.EO.Uebergang502 (anwendbar502 nach502 ueberweisung502)

/-! ## Sachliche Zuständigkeit (§ 3) -/

/-- **§ 3:** Ist das Bezirksgericht in Zivilsachen zur Bewilligung und zum Vollzug zuständig (Exekutionsgericht)? `titel` ist das Ergebnis nach §§ 1 und 2 (`EO.Exekutionstitel1.exekutionstitel2`). ‚soweit dieses Gesetz nichts anderes bestimmt‘ geht vor: Bestimmt die EO anderes, ‚nicht geregelt‘ (es gilt die andere Bestimmung). Sonst bei einem Titel nach §§ 1 und 2 `besteht`; ist er ‚nicht geregelt‘ oder ausgeschlossen, regelt § 3 die Sache nicht; offen bleibt offen. Der Wert der Forderung ist unerheblich (anders als § 49 JN).
    * @key p3/t1 -/
def exekutionsgericht3 (titel : Ausgang) (andereBestimmungDerEO : Wertung) : Ausgang :=
  let basis : Ausgang := match titel with
    | .besteht => .besteht
    | .offen => .offen
    | _ => .nichtGeregelt
  match andereBestimmungDerEO with
  | .ja => .nichtGeregelt
  | .nein => basis
  | .offen => if basis = .besteht then .offen else basis

/-! ## Örtliche Zuständigkeit bei Fahrnisexekution (§ 4) -/

/-- Die Exekutionsart, soweit §§ 4 bis 5a nach ihr unterscheiden. -/
inductive Exekutionsart4 where
  /-- Hereinbringung einer Geldforderung auf das bewegliche Vermögen (§§ 4, 5 Abs 2 und 3, 5a). -/
  | geldforderungBeweglichesVermoegen
  /-- Hereinbringung einer Geldforderung auf das unbewegliche Vermögen (§ 5b). -/
  | geldforderungUnbeweglichesVermoegen
  /-- Erwirkung von Handlungen, Duldungen oder Unterlassungen (§ 5c). -/
  | handlungDuldungUnterlassung
  deriving DecidableEq, Repr

/-- Das bewegliche Vermögen, auf das Exekution geführt werden soll (§ 4 Abs 2). -/
inductive Vermoegen4 where
  /-- Eine bewegliche Sache, die sich im Sprengel `sprengel` befindet (Satz 1). -/
  | sache (sprengel : Nat)
  /-- Eine Geldforderung gegen einen Drittschuldner (Satz 2). -/
  | geldforderung (drittschuldner : Gerichtsstandslage)
  /-- Ein Vermögensrecht (§§ 326 ff EO, Satz 3): Sprengel des Ortes der stärksten Beziehung; `none`, wenn dieser Ort nicht im Inland liegt. -/
  | vermoegensrecht (staerksteBeziehung : Option Nat)
  deriving DecidableEq, Repr

/-- **§ 4 Abs 2 Satz 1 bis 3:** Die Sprengel, in denen das Vermögen belegen ist: die Sache dort, wo sie sich befindet; die Geldforderung beim allgemeinen Gerichtsstand des Drittschuldners (`JN.Zustaendigkeit.allgemeineGerichtsstaende`, bei mehreren an jedem, § 66 Abs 3 JN); das Vermögensrecht am Ort der stärksten Beziehung.
    * @key p4/abs2/satz1
    * @key p4/abs2/satz2
    * @key p4/abs2/satz3 -/
def belegenheit4 : Vermoegen4 → List Nat
  | .sache s => [s]
  | .geldforderung d => (allgemeineGerichtsstaende d).eraseDups
  | .vermoegensrecht o => match o with
    | some s => [s]
    | none => []

/-- **§ 4 Abs 1 und 2:** Die Bezirksgerichte (Sprengel), die nach § 4 zuständig sind. Hat die verpflichtete Partei im Inland einen allgemeinen Gerichtsstand (`JN.Zustaendigkeit.allgemeineGerichtsstaende`), jedes Gericht eines solchen (Abs 1; mehrere: § 5 Abs 1); sonst die Gerichte der Belegenheit des Vermögens (Abs 2, `belegenheit4`). Ohne allgemeinen Gerichtsstand und ohne Vermögen (`none`, etwa für § 5c Abs 2) keines. Baustein für § 5c und § 6.
    * @key p4/abs1
    * @key p4/abs2/satz1 -/
def gerichteNach4 (verpflichteter : Gerichtsstandslage) (vermoegen : Option Vermoegen4) : List Nat :=
  let allg := (allgemeineGerichtsstaende verpflichteter).eraseDups
  if allg.isEmpty then
    match vermoegen with
    | some v => belegenheit4 v
    | none => []
  else allg

/-- **§ 4 (Ausgang):** Ist das Bezirksgericht `gericht` zur Bewilligung und zum Vollzug der Exekution zuständig? Nur für die Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen (sonst ‚nicht geregelt‘). ‚soweit nichts anderes bestimmt wird‘ geht vor (Wertung: ja ‚nicht geregelt‘). Ein Gericht aus `gerichteNach4` `besteht`, ein anderes ‚nicht geregelt‘ (§ 4 schließt es nicht aus); ist offen, ob eine andere Bestimmung gilt, und wäre das Gericht zuständig, `offen`.
    * @key p4/abs1
    * @key p4/abs2/satz1 -/
def oertlichZustaendig4 (art : Exekutionsart4) (andereBestimmung : Wertung) (verpflichteter : Gerichtsstandslage)
    (vermoegen : Vermoegen4) (gericht : Nat) : Ausgang :=
  if art ≠ .geldforderungBeweglichesVermoegen then .nichtGeregelt
  else
    let basis : Ausgang := if (gerichteNach4 verpflichteter (some vermoegen)).contains gericht then .besteht else .nichtGeregelt
    match andereBestimmung with
    | .ja => .nichtGeregelt
    | .nein => basis
    | .offen => if basis = .besteht then .offen else basis

/-! ## Mehrere allgemeine Gerichtsstände (§ 5) -/

/-- **§ 5 Abs 1:** Hat der betreibende Gläubiger die Wahl, die Bewilligung beim Gericht `gewaehlt` zu beantragen? Hat die verpflichtete Partei bei mindestens zwei inländischen Bezirksgerichten einen allgemeinen Gerichtsstand und ist das gewählte eines davon, `besteht`; sonst ‚nicht geregelt‘ (bei einem Gerichtsstand gilt § 4 Abs 1 allein). Baustein für § 6.
    * @key p5/abs1 -/
def wahl5 (verpflichteter : Gerichtsstandslage) (gewaehlt : Nat) : Ausgang :=
  let allg := (allgemeineGerichtsstaende verpflichteter).eraseDups
  if 2 ≤ allg.length ∧ allg.contains gewaehlt then .besteht else .nichtGeregelt

/-- Ein Exekutionsverfahren zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen (§ 5 Abs 2 und 3). -/
structure Verfahren5 where
  /-- Das Gericht, bei dem es geführt wird. -/
  gericht : Nat
  /-- Der Tag, an dem der Exekutionsantrag eingelangt ist (§ 502 Abs 1). -/
  eingelangt : KalenderTag
  /-- Der Tag der Bewilligung. -/
  bewilligt : KalenderTag
  deriving DecidableEq, Repr

/-- Die Gerichte, die unter den Verfahren am frühesten bewilligt haben; mehrere, wenn mehrere Gerichte am selben frühesten Tag bewilligt haben.
    * Keine eigene Stelle; Baustein für § 5 Abs 2 und 3 (‚das die Exekution zuerst bewilligt hat‘). -/
def ersteGerichte5 (verfahren : List Verfahren5) : List Nat :=
  match verfahren with
  | [] => []
  | v :: rest =>
    let m := rest.foldl (fun m w => min m w.bewilligt.val.toTag) v.bewilligt.val.toTag
    ((verfahren.filter (fun w => w.bewilligt.val.toTag == m)).map (·.gericht)).eraseDups

/-- Ist `ziel` das Gericht, das zuerst bewilligt hat? Allein `besteht`, am selben Tag mit einem anderen `offen`, sonst ‚nicht geregelt‘.
    * Keine eigene Stelle; Baustein für § 5 Abs 2 und 3. -/
def zuerstBewilligt5 (verfahren : List Verfahren5) (ziel : Nat) : Ausgang :=
  let erste := ersteGerichte5 verfahren
  if !erste.contains ziel then .nichtGeregelt
  else if erste.length = 1 then .besteht
  else .offen

/-- **§ 5 Abs 2 und 3 (ohne Übergangsrecht):** Sind die Verfahren zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen an das Gericht `ziel` zu überweisen, wenn alle Verfahren der Liste zählen? **Abs 2:** Hat die verpflichtete Partei im Inland einen allgemeinen Gerichtsstand, zählen die Verfahren bei Gerichten solcher Gerichtsstände; sind es mindestens zwei Gerichte, an das Gericht, das zuerst bewilligt hat (`zuerstBewilligt5`). **Abs 3:** Ohne allgemeinen Gerichtsstand im Inland zählen alle Verfahren; bei mindestens zwei Gerichten ‚nur dann‘, wenn die Überweisung geeignet ist (notwendige Bedingung: nicht geeignet `ausgeschlossen`; die Pflicht steht im selben Satz). Weniger als zwei Gerichte: ‚nicht geregelt‘.
    * @key p5/abs2
    * @key p5/abs3 -/
def ueberweisungAlle5 (verpflichteter : Gerichtsstandslage) (verfahren : List Verfahren5) (geeignet : Wertung) (ziel : Nat) : Ausgang :=
  let allg := (allgemeineGerichtsstaende verpflichteter).eraseDups
  if allg.isEmpty then
    if ((verfahren.map (·.gericht)).eraseDups.length < 2) then .nichtGeregelt
    else
      let b := zuerstBewilligt5 verfahren ziel
      if b = .nichtGeregelt then .nichtGeregelt
      else match geeignet with
        | .nein => .ausgeschlossen
        | .offen => .offen
        | .ja => b
  else
    let vs := verfahren.filter (fun v => allg.contains v.gericht)
    if ((vs.map (·.gericht)).eraseDups.length < 2) then .nichtGeregelt
    else zuerstBewilligt5 vs ziel

/-- **§ 5 Abs 2 und 3:** Sind die Verfahren an das Gericht `ziel` zu überweisen (`ueberweisungAlle5`)? § 5 gilt nur für Verfahren, deren Exekutionsantrag nach dem 30. Juni 2021 eingelangt ist (§ 502 Abs 1 Satz 2); nur über diese sagt das Ergebnis etwas (für ältere: `ueberweisungAlt502`). Gibt es keines, ‚nicht geregelt‘. Ob ältere Verfahren bei der Zahl der Gerichte und bei ‚zuerst bewilligt‘ mitzählen, sagt der Text nicht: Kommt es darauf an, `offen`; ergibt aber keine der beiden Rechnungen eine Überweisung (die eine ‚ausgeschlossen‘, die andere ‚nicht geregelt‘), ‚nicht geregelt‘. Andere Exekutionsart: ‚nicht geregelt‘. Keine Verfahren oder eine Bewilligung vor dem Einlangen des Antrags: `none`.
    * @key p5/abs2
    * @key p5/abs3 -/
def ueberweisung5 (art : Exekutionsart4) (verpflichteter : Gerichtsstandslage) (verfahren : List Verfahren5)
    (geeignet : Wertung) (ziel : Nat) : Option Ausgang :=
  let neue := verfahren.filter (fun v => anwendbar502 (.exekutionsantrag v.eingelangt))
  if verfahren.isEmpty || verfahren.any (fun v => Datum.lt v.bewilligt.val v.eingelangt.val) then none
  else if art ≠ .geldforderungBeweglichesVermoegen ∨ neue.isEmpty then some .nichtGeregelt
  else
    let nurNeue := ueberweisungAlle5 verpflichteter neue geeignet ziel
    let alle := ueberweisungAlle5 verpflichteter verfahren geeignet ziel
    some (if nurNeue = alle then nurNeue
      else if [nurNeue, alle].any (fun x => x = .besteht || x = .offen) then .offen
      else .nichtGeregelt)

/-! ## Ältere Verfahren auf bewegliche Sachen (§ 502 Abs 4) -/

/-- **§ 502 Abs 4 Satz 1 mit § 4:** Ist ein Exekutionsverfahren auf bewegliche Sachen, dessen Antrag bis 30. Juni 2021 eingelangt ist, an das Gericht `ziel` zu überweisen (`Uebergang502.ueberweisung502`)? `weiterantrag`: Antrag auf Fortsetzung oder neuerlichen Vollzug; `sprengel`: wo sich die Sachen befinden (zählt nur ohne allgemeinen Gerichtsstand im Inland, § 4 Abs 2); `anhaengig`: Gerichte, bei denen schon ein Exekutionsverfahren auf bewegliche Sachen anhängig ist. Sind mehrere solche Gerichte zuständig oder ist es auch das bisherige, sagt der Text nicht, an welches zu überweisen ist: `offen`. An das bisherige Gericht wird nicht überwiesen: ‚nicht geregelt‘.
    * @key p502/abs4/satz1 -/
def ueberweisungAlt502 (eingelangt : KalenderTag) (weiterantrag : Bool) (verpflichteter : Gerichtsstandslage) (sprengel : Nat)
    (anhaengig : List Nat) (bisheriges ziel : Nat) : Ausgang :=
  let zustaendig := gerichteNach4 verpflichteter (some (.sache sprengel))
  let moeglich := zustaendig.filter (fun g => anhaengig.contains g || g == bisheriges)
  if ziel = bisheriges then .nichtGeregelt
  else ueberweisung502 eingelangt weiterantrag (anhaengig.contains ziel)
    (if !zustaendig.contains ziel then .nichtGeregelt else if moeglich.length = 1 then .besteht else .offen)

/-! ## Verlegung des allgemeinen Gerichtsstands (§ 5a) -/

/-- Was überwiesen werden soll (§ 5a Satz 3). -/
inductive Gegenstand5a where
  /-- Das Exekutionsverfahren. -/
  | exekutionsverfahren
  /-- Die Durchführung des Verteilungsverfahrens eines bereits erzielten Erlöses. -/
  | verteilungEinesErzieltenErloeses
  deriving DecidableEq, Repr

/-- **§ 5a Satz 1 bis 3:** Ist nach Verlegung des allgemeinen Gerichtsstands an das Gericht `ziel` zu überweisen? `bisherigesGericht`: wo das Verfahren anhängig ist; `neu`: die Lage nach der Verlegung. Nur für die Exekution zur Hereinbringung einer Geldforderung auf das bewegliche Vermögen. Kein allgemeiner Gerichtsstand mehr im Inland, das bisherige Gericht weiter ein allgemeiner Gerichtsstand oder `ziel` keiner: ‚nicht geregelt‘. Satz 3: Das Verteilungsverfahren eines erzielten Erlöses ist ‚nicht umfasst‘ (`ausgeschlossen`). Mehrere neue allgemeine Gerichtsstände: `offen` (Wortlautfrage). Satz 2: innerhalb eines Ortes mit mehreren Sprengeln nur bei Eignung (notwendige Bedingung; die Pflicht gibt Satz 1). Sonst `besteht`. Exekutionsantrag (`eingelangt`) bis 30. Juni 2021: altes Recht, ‚nicht geregelt‘ (§ 502 Abs 1).
    * @key p5a/t1/satz1
    * @key p5a/t1/satz2
    * @key p5a/t1/satz3 -/
def ueberweisung5a (eingelangt : KalenderTag) (art : Exekutionsart4) (gegenstand : Gegenstand5a) (bisherigesGericht : Nat) (neu : Gerichtsstandslage)
    (innerhalbEinesOrtesMitMehrerenSprengeln : Bool) (geeignet : Wertung) (ziel : Nat) : Ausgang :=
  let allg := (allgemeineGerichtsstaende neu).eraseDups
  nach502 (.exekutionsantrag eingelangt) (
  if art ≠ .geldforderungBeweglichesVermoegen then .nichtGeregelt
  else if allg.isEmpty || allg.contains bisherigesGericht || !allg.contains ziel then .nichtGeregelt
  else if gegenstand = .verteilungEinesErzieltenErloeses then .ausgeschlossen
  else if 2 ≤ allg.length then .offen
  else if innerhalbEinesOrtesMitMehrerenSprengeln then
    match geeignet with
    | .nein => .ausgeschlossen
    | .offen => .offen
    | .ja => .besteht
  else .besteht)

/-! ## Sätze -/

/-- **§ 3:** Titel nach § 1 und keine andere Bestimmung: Bezirksgericht `besteht`; andere Bestimmung geht vor (‚nicht geregelt‘), offen `offen`; ohne Titel nach §§ 1 und 2 ‚nicht geregelt‘; mit dem Modul `EO.Exekutionstitel1` für ein rechtskräftiges Urteil. -/
theorem exekutionsgericht3_beispiele :
    exekutionsgericht3 .besteht .nein = .besteht ∧ exekutionsgericht3 .besteht .ja = .nichtGeregelt ∧
    exekutionsgericht3 .besteht .offen = .offen ∧ exekutionsgericht3 .nichtGeregelt .nein = .nichtGeregelt ∧
    exekutionsgericht3 .ausgeschlossen .offen = .nichtGeregelt ∧ exekutionsgericht3 .offen .nein = .offen ∧
    exekutionsgericht3 .offen .ja = .nichtGeregelt ∧
    exekutionsgericht3 (Exekutionstitel1.exekutionstitel2 .wortlaut .inland (.urteil .ja .nein) .ja) .nein = .besteht ∧
    exekutionsgericht3 (Exekutionstitel1.exekutionstitel2 .rechtsprechung .inland (.urteil .ja .nein) .nein) .nein = .nichtGeregelt := by
  decide

/-- **Abweichung von § 49 JN (Beispiel):** Eine Forderung von 20 000 Euro (2 000 000 Cent) gehört im Streitverfahren vor den Gerichtshof erster Instanz; für die Exekution auf Grund eines Titels nach §§ 1 und 2 über dieselbe Forderung ist ohne andere Bestimmung der EO das Bezirksgericht zuständig. `exekutionsgericht3` hat keinen Parameter für den Wert; dass der Wert für § 3 unerheblich ist, folgt aus der Signatur, nicht aus diesem Satz. -/
theorem exekutionsgericht3_49_beispiel :
    JN.Zustaendigkeit.sachlichZustaendig none false 2000000 = .gerichtshofErsterInstanz ∧
    exekutionsgericht3 .besteht .nein = .besteht := by
  decide

/-- **§ 4 Abs 1 und 2:** Wohnsitz in Sprengel 3 und Aufenthalt in 4: Gerichte 3 und 4, das Vermögen zählt nicht. Ohne allgemeinen Gerichtsstand im Inland: Sache in 7 → 7; Forderung gegen einen Drittschuldner mit Wohnsitz in 5 → 5; Drittschuldner ohne inländischen Gerichtsstand → keines; Vermögensrecht → Ort der stärksten Beziehung; ohne Vermögen keines. -/
theorem gerichteNach4_beispiele :
    gerichteNach4 { wohnsitze := [3], aufenthalte := [4] } (some (.sache 7)) = [3, 4] ∧
    gerichteNach4 { wohnsitze := [3], aufenthalte := [3] } (some (.sache 7)) = [3] ∧
    gerichteNach4 {} (some (.sache 7)) = [7] ∧
    gerichteNach4 {} (some (.geldforderung { wohnsitze := [5] })) = [5] ∧
    gerichteNach4 {} (some (.geldforderung { wohnsitze := [5], aufenthalte := [6, 5] })) = [5, 6] ∧
    gerichteNach4 {} (some (.geldforderung {})) = [] ∧
    gerichteNach4 {} (some (.vermoegensrecht (some 9))) = [9] ∧
    gerichteNach4 {} (some (.vermoegensrecht none)) = [] ∧
    gerichteNach4 {} none = [] ∧
    gerichteNach4 { wohnsitze := [3] } none = [3] := by decide

/-- **§ 4 Abs 1 vor Abs 2 (für alle Lagen und alles Vermögen):** Hat die verpflichtete Partei im Inland einen allgemeinen Gerichtsstand, sind genau dessen Gerichte zuständig, gleich welches Vermögen. -/
theorem abs1_vor_abs2_4 (l : Gerichtsstandslage) (v : Option Vermoegen4) (h : allgemeineGerichtsstaende l ≠ []) :
    gerichteNach4 l v = (allgemeineGerichtsstaende l).eraseDups := by
  have h1 : (allgemeineGerichtsstaende l).eraseDups.isEmpty = false := by
    cases hl : allgemeineGerichtsstaende l with
    | nil => exact absurd hl h
    | cons a t =>
      have : a ∈ (a :: t).eraseDups := List.mem_eraseDups.mpr (List.mem_cons_self ..)
      cases he : (a :: t).eraseDups with
      | nil => rw [he] at this; simp at this
      | cons _ _ => rfl
  simp [gerichteNach4, h1]

/-- **§ 4 Abs 2 (für alle Lagen und alles Vermögen):** Ohne allgemeinen Gerichtsstand im Inland entscheidet allein die Belegenheit. -/
theorem abs2_4 (l : Gerichtsstandslage) (v : Vermoegen4) (h : allgemeineGerichtsstaende l = []) :
    gerichteNach4 l (some v) = belegenheit4 v := by
  simp [gerichteNach4, h, List.eraseDups]

/-- **Abgleich mit § 66 JN (§ 4 Abs 2 Satz 2, für alle Drittschuldner und Gerichte):** Die Geldforderung ist genau in den Sprengeln belegen, in denen der Drittschuldner nach `JN.Zustaendigkeit.allgemeineGerichtsstaende` einen allgemeinen Gerichtsstand hat. -/
theorem geldforderung4_wie_66 (d : Gerichtsstandslage) (g : Nat) :
    g ∈ belegenheit4 (.geldforderung d) ↔ g ∈ allgemeineGerichtsstaende d := by
  simp [belegenheit4, List.mem_eraseDups]

/-- **§ 4 (Ausgang):** Fahrnisexekution gegen eine Partei mit Wohnsitz in 3: Gericht 3 zuständig, Gericht 7 (Lage der Sache) ‚nicht geregelt‘; andere Bestimmung geht vor; offen `offen`; Exekution auf das unbewegliche Vermögen ‚nicht geregelt‘ (§ 5b). -/
theorem oertlichZustaendig4_beispiele :
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein { wohnsitze := [3] } (.sache 7) 3 = .besteht ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein { wohnsitze := [3] } (.sache 7) 7 = .nichtGeregelt ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein {} (.sache 7) 7 = .besteht ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .ja { wohnsitze := [3] } (.sache 7) 3 = .nichtGeregelt ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .offen { wohnsitze := [3] } (.sache 7) 3 = .offen ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .offen { wohnsitze := [3] } (.sache 7) 7 = .nichtGeregelt ∧
    oertlichZustaendig4 .geldforderungUnbeweglichesVermoegen .nein { wohnsitze := [3] } (.sache 7) 3 = .nichtGeregelt ∧
    oertlichZustaendig4 .handlungDuldungUnterlassung .nein { wohnsitze := [3] } (.sache 7) 3 = .nichtGeregelt := by decide

/-- **§ 4 Abs 2 Satz 3 und RS0135250:** Rechteexekution auf eine Domain ‚at‘ gegen eine Partei ohne inländischen Gerichtsstand: zuständig das Gericht des Sprengels der Registrierungsstelle (hier 1, Eingabe); für ‚com‘ liegt kein Ort im Inland: ‚nicht geregelt‘. -/
theorem domain4_beispiele :
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein {} (.vermoegensrecht (some 1)) 1 = .besteht ∧
    oertlichZustaendig4 .geldforderungBeweglichesVermoegen .nein {} (.vermoegensrecht none) 1 = .nichtGeregelt := by decide

/-- **§ 5 Abs 1 (Grenze):** Ein allgemeiner Gerichtsstand (auch Wohnsitz und Aufenthalt im selben Sprengel): keine Wahl nach § 5; zwei: Wahl zwischen beiden, nicht für ein drittes Gericht. -/
theorem wahl5_grenze :
    wahl5 { wohnsitze := [3] } 3 = .nichtGeregelt ∧ wahl5 { wohnsitze := [3], aufenthalte := [3] } 3 = .nichtGeregelt ∧
    wahl5 { wohnsitze := [3], aufenthalte := [4] } 3 = .besteht ∧ wahl5 { wohnsitze := [3], aufenthalte := [4] } 4 = .besteht ∧
    wahl5 { wohnsitze := [3], aufenthalte := [4] } 5 = .nichtGeregelt ∧ wahl5 {} 3 = .nichtGeregelt := by decide

/-- **Abgleich mit § 66 Abs 3 JN (für alle Lagen mit mindestens zwei allgemeinen Gerichtsständen):** Der Gläubiger kann genau dort wählen, wo nach `JN.Zustaendigkeit.moeglicheGerichte` eine Klage (nicht dinglich, keine Vertragsklage, keine wirksame Vereinbarung) anzubringen wäre. -/
theorem wahl5_wie_66 (l : Gerichtsstandslage) (g : Nat) (h : 2 ≤ (allgemeineGerichtsstaende l).eraseDups.length) :
    wahl5 l g = .besteht ↔ g ∈ JN.Zustaendigkeit.moeglicheGerichte l false false false := by
  have he : JN.Zustaendigkeit.moeglicheGerichte l false false false = allgemeineGerichtsstaende l := by
    unfold JN.Zustaendigkeit.moeglicheGerichte
    cases l.erfuellungsort <;> cases l.vereinbart <;> simp
  rw [he]
  simp only [wahl5]
  by_cases hg : g ∈ allgemeineGerichtsstaende l
  · simp [h, hg]
  · simp [hg]

/-- **§ 5 Abs 2:** Wohnsitze in 3 und 4; Bewilligung in 3 am 9. 12. 2026, in 4 am 10. 12.: an 3 zu überweisen, an 4 nicht; beide am 9. 12.: `offen`; nur ein Gericht: ‚nicht geregelt‘; ein Verfahren bei einem Gericht ohne allgemeinen Gerichtsstand zählt nicht; keine Verfahren `none`; andere Exekutionsart ‚nicht geregelt‘. -/
theorem ueberweisung5_beispiele :
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨4, kt 2026 11 2, kt 2026 12 10⟩] .nein 3 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨4, kt 2026 11 2, kt 2026 12 10⟩, ⟨3, kt 2026 11 2, kt 2026 12 9⟩] .nein 3 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨4, kt 2026 11 2, kt 2026 12 10⟩] .nein 4 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨4, kt 2026 11 2, kt 2026 12 9⟩] .nein 4 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨3, kt 2026 11 2, kt 2026 12 10⟩] .nein 3 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨7, kt 2026 11 2, kt 2026 12 8⟩, ⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨4, kt 2026 11 2, kt 2026 12 10⟩] .nein 3 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨7, kt 2026 11 2, kt 2026 12 8⟩, ⟨3, kt 2026 11 2, kt 2026 12 9⟩] .nein 3 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [] .nein 3 = none ∧
    ueberweisung5 .handlungDuldungUnterlassung { wohnsitze := [3, 4] } [⟨3, kt 2026 11 2, kt 2026 12 9⟩, ⟨4, kt 2026 11 2, kt 2026 12 10⟩] .nein 3 = some .nichtGeregelt := by
  decide +kernel

/-- **Grenze des § 502 Abs 1 bei § 5:** Zwei Verfahren (Gerichte 3 und 4) mit Anträgen vom 1. Juli 2021: an das Gericht, das zuerst bewilligt hat. Beide vom 30. Juni 2021: ‚nicht geregelt‘. Nur das zuerst bewilligte alt: `offen` (zählt es mit?). Ein drittes, später bewilligtes altes Verfahren ändert nichts. Bewilligung vor dem Einlangen: `none`. -/
theorem ueberweisung5_stichtag :
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2021 7 1, kt 2021 7 5⟩, ⟨4, kt 2021 7 1, kt 2021 7 6⟩] .nein 3 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2021 6 30, kt 2021 7 5⟩, ⟨4, kt 2021 6 30, kt 2021 7 6⟩] .nein 3 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2021 6 30, kt 2021 7 5⟩, ⟨4, kt 2021 7 1, kt 2021 7 6⟩] .nein 3 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] }
      [⟨3, kt 2021 7 1, kt 2021 7 5⟩, ⟨4, kt 2021 7 1, kt 2021 7 6⟩, ⟨4, kt 2021 6 30, kt 2021 7 7⟩] .nein 3 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2021 7 6, kt 2021 7 5⟩, ⟨4, kt 2021 7 1, kt 2021 7 6⟩] .nein 3 = none ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen { wohnsitze := [3, 4] } [⟨3, kt 2021 7 5, kt 2021 7 5⟩, ⟨4, kt 2021 7 1, kt 2021 7 6⟩] .nein 3 = some .besteht := by
  decide +kernel

/-- **§ 5 Abs 3 mit § 502 Abs 1, ohne allgemeinen Gerichtsstand im Inland:** Altes Verfahren bei Gericht 7, neues bei 8, das alte zuerst bewilligt. Nicht geeignet: Nach keiner Rechnung wird überwiesen, ‚nicht geregelt‘. Geeignet oder Eignung offen: `offen` für das Gericht 7. Mit einem weiteren neuen Verfahren bei 9 auch `offen` für das Gericht 8, das unter den neuen zuerst bewilligt hat. -/
theorem ueberweisung5_abs3_stichtag :
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2021 6 30, kt 2021 7 5⟩, ⟨8, kt 2021 7 1, kt 2021 7 6⟩] .nein 7 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2021 6 30, kt 2021 7 5⟩, ⟨8, kt 2021 7 1, kt 2021 7 6⟩] .ja 7 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2021 6 30, kt 2021 7 5⟩, ⟨8, kt 2021 7 1, kt 2021 7 6⟩] .offen 7 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2021 6 30, kt 2021 7 5⟩, ⟨8, kt 2021 7 1, kt 2021 7 6⟩, ⟨9, kt 2021 7 1, kt 2021 7 7⟩] .ja 8 = some .offen := by
  decide +kernel

/-- **§ 502 Abs 4 Satz 1:** Altes Verfahren bei Gericht 3, Verpflichteter jetzt mit Wohnsitz bei Gericht 4: bei einem Antrag auf Fortsetzung oder neuerlichen Vollzug an das Gericht 4, wenn dort schon ein Verfahren anhängig ist; sonst, ohne solchen Antrag oder mit Exekutionsantrag vom 1. Juli 2021 ‚nicht geregelt‘. Zwei zuständige Gerichte mit anhängigen Verfahren, oder auch das bisherige zuständig: `offen`. Ohne Gerichtsstand im Inland zählt der Ort der Sachen. -/
theorem ueberweisungAlt502_beispiele :
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [4] } 3 [4] 3 4 = .besteht ∧
    ueberweisungAlt502 (kt 2021 7 1) true { wohnsitze := [4] } 3 [4] 3 4 = .nichtGeregelt ∧
    ueberweisungAlt502 (kt 2021 6 30) false { wohnsitze := [4] } 3 [4] 3 4 = .nichtGeregelt ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [4] } 3 [] 3 4 = .nichtGeregelt ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [4] } 3 [5] 3 5 = .nichtGeregelt ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [4, 5] } 3 [4, 5] 3 4 = .offen ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [4, 5] } 3 [4] 3 4 = .besteht ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [3, 4] } 3 [4] 3 4 = .offen ∧
    ueberweisungAlt502 (kt 2021 6 30) true { wohnsitze := [3] } 3 [3] 3 3 = .nichtGeregelt ∧
    ueberweisungAlt502 (kt 2021 6 30) true {} 7 [7] 3 7 = .besteht := by
  decide +kernel

/-- **Grenze des § 502 Abs 1 bei § 5a:** Exekutionsantrag vom 30. Juni 2021 ‚nicht geregelt‘, vom 1. Juli 2021 Überweisung. -/
theorem ueberweisung5a_stichtag :
    ueberweisung5a (kt 2021 6 30) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } false .nein 4 = .nichtGeregelt ∧
    ueberweisung5a (kt 2021 7 1) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } false .nein 4 = .besteht := by
  decide +kernel

/-- **§ 5 Abs 3:** Ohne allgemeinen Gerichtsstand im Inland; Bewilligung in 7 am 9. 12. 2026 und in 8 am 10. 12.: an 7 nur bei Eignung (`besteht`), nicht geeignet `ausgeschlossen`, offen `offen`; an 8 ‚nicht geregelt‘; ein Gericht ‚nicht geregelt‘. -/
theorem ueberweisung5_abs3 :
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨8, kt 2026 11 2, kt 2026 12 10⟩] .ja 7 = some .besteht ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨8, kt 2026 11 2, kt 2026 12 10⟩] .nein 7 = some .ausgeschlossen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨8, kt 2026 11 2, kt 2026 12 10⟩] .offen 7 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨8, kt 2026 11 2, kt 2026 12 10⟩] .nein 8 = some .nichtGeregelt ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨8, kt 2026 11 2, kt 2026 12 9⟩] .ja 7 = some .offen ∧
    ueberweisung5 .geldforderungBeweglichesVermoegen {} [⟨7, kt 2026 11 2, kt 2026 12 9⟩, ⟨7, kt 2026 11 2, kt 2026 12 10⟩] .ja 7 = some .nichtGeregelt := by
  decide +kernel

/-- **§ 5a:** Verfahren in 3, neuer Wohnsitz in 4: an 4 `besteht`, an 5 ‚nicht geregelt‘; innerhalb eines Ortes nur bei Eignung; Verteilungsverfahren nicht umfasst; Wegzug ins Ausland, kein Wechsel oder mehrere neue Gerichtsstände; andere Exekutionsart. -/
theorem ueberweisung5a_beispiele :
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } false .nein 4 = .besteht ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } false .nein 5 = .nichtGeregelt ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } true .ja 4 = .besteht ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } true .nein 4 = .ausgeschlossen ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } true .offen 4 = .offen ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .verteilungEinesErzieltenErloeses 3 { wohnsitze := [4] } false .ja 4 = .ausgeschlossen ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 {} false .ja 4 = .nichtGeregelt ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [3, 4] } false .ja 4 = .nichtGeregelt ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4, 5] } false .ja 4 = .offen ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungBeweglichesVermoegen .verteilungEinesErzieltenErloeses 3 { wohnsitze := [4, 5] } false .ja 4 = .ausgeschlossen ∧
    ueberweisung5a (kt 2026 11 2) .geldforderungUnbeweglichesVermoegen .exekutionsverfahren 3 { wohnsitze := [4] } false .nein 4 = .nichtGeregelt := by
  decide

/-- **§ 5a Satz 3 (für alle Eingaben):** Das Verteilungsverfahren eines bereits erzielten Erlöses ist nie an das neue Gericht zu überweisen. -/
theorem verteilung5a_nie_besteht (t : KalenderTag) (art : Exekutionsart4) (b : Nat) (neu : Gerichtsstandslage) (o : Bool) (w : Wertung) (z : Nat) :
    ueberweisung5a t art .verteilungEinesErzieltenErloeses b neu o w z ≠ .besteht := by
  unfold ueberweisung5a nach502
  by_cases h : (allgemeineGerichtsstaende neu).eraseDups.isEmpty || (allgemeineGerichtsstaende neu).eraseDups.contains b ||
      !(allgemeineGerichtsstaende neu).eraseDups.contains z
  · simp only [h, ite_true]
    split <;> (try split) <;> simp
  · simp only [h, Bool.false_eq_true, ite_false, ite_true]
    split <;> (try split) <;> simp

end AustrianLawLean.EO.Zustaendigkeit3
