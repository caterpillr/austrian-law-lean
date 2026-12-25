import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.ZPO.Rekursverfahren521
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Gerichtliche Aufkündigung und Übergabsauftrag: Termine, Fristen, Zustellung (§§ 560 bis 564 und 567 ZPO)

Das Modul erfasst die gerichtliche Aufkündigung von Bestandverträgen: Kündigungstermine und Kündigungsfristen nach Vertragsart und die Rückrechnung der Frist (§ 560), die Befugnis zur gerichtlichen Aufkündigung und ihre Inbetriebnahme (§ 561), Form, Inhalt und Zurückweisung (§ 562), die rechtzeitige Anbringung und die Folgen verspäteter Zustellung (§ 563), die Zustellung des Auftrags (§ 564) und den Antrag auf einen Auftrag zur Übergabe oder Übernahme bei befristeten Bestandverträgen (§ 567). Das weitere Verfahren (§§ 568 bis 572) steht im Modul `Bestandverfahren568`. Bausteine: `folgeWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `tagesfristEnde` (`Bevollmaechtigte34`) und `Ende` (`Grundlagen.Fristende`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 560 (`NOR12020706`), § 561 (`NOR12020707`), § 562 (`NOR12039902`), § 563 (`NOR40105063`), § 564 (`NOR40105064`), § 567 (`NOR40105065`).

Zitate:
* **§ 560 ZPO:**
  * § 560 Abs 1 Satz 1: „Insofern die Aufkündigung eines Bestandvertrages über Grundstücke, Gebäude und andere unbewegliche oder gesetzlich für unbeweglich erklärte Sachen, über Schiffmühlen und auf Schiffen errichtete andere Bauwerke sowie über Unternehmen, zu denen Gegenstände der angeführten Art gehören, nach den Vorschriften des bürgerlichen Rechtes notwendig ist, um der stillschweigenden Erneuerung des Bestandvertrages vorzubeugen oder dessen Auflösung zu bewirken, darf sie:“
  * § 560 Abs 1 Z 1: „im Falle eines besonderen Übereinkommens der Parteien über den Termin und die Frist zur Aufkündigung und Zurückstellung des Bestandgegenstandes in der Regel nur unter Einhaltung dieser Termine und Fristen erfolgen.“
  * § 560 Abs 1 Z 2 Satz 1: „Wenn es an einem solchen Übereinkommen fehlt, sind ohne Rücksicht auf Sonn- und Feiertage folgende Kündigungstermine und Kündigungsfristen einzuhalten:“
  * § 560 Abs 1 Z 2 lit a: „Pachtverträge über forstwirtschaftlich genutzte Liegenschaften und über forstwirtschaftliche Betriebe sind zum 30. November derart aufzukündigen, daß die Aufkündigung dem Gegner der aufkündigenden Partei spätestens ein Jahr vor dem Kündigungstermin zugestellt wird.“
  * § 560 Abs 1 Z 2 lit b: „Pachtverträge über landwirtschaftlich oder gärtnerisch genutzte Liegenschaften und über landwirtschaftliche oder gärtnerische Betriebe sind zum 31. März oder zum 30. November derart aufzukündigen, daß die Aufkündigung dem Gegner der aufkündigenden Partei spätestens sechs Monate vor dem Kündigungstermin zugestellt wird.“
  * § 560 Abs 1 Z 2 lit c: „Pachtverträge anderer Art sind zum 30. Juni oder zum 31. Dezember derart aufzukündigen, daß die Aufkündigung dem Gegner der aufkündigenden Partei spätestens sechs Monate vor dem Kündigungstermin zugestellt wird.“
  * § 560 Abs 1 Z 2 lit d: „Mietverträge über Wohnungen oder Wohnräume sind zum letzten Tag eines Monates derart aufzukündigen, daß die Aufkündigung dem Gegner der aufkündigenden Partei, wenn der Zins in monatlichen oder kürzeren Abständen zu bezahlen ist, spätestens einen Monat, wenn der Zins in längeren Abständen zu bezahlen ist, spätestens drei Monate vor dem Kündigungstermin zugestellt wird.“
  * § 560 Abs 1 Z 2 lit e: „Mietverträge anderer Art, insbesondere Mietverträge über Geschäftsräumlichkeiten, sind zum 31. März, 30. Juni, 30. September oder 31. Dezember derart aufzukündigen, daß die Aufkündigung dem Gegner der aufkündigenden Partei spätestens drei Monate vor dem Kündigungstermin zugestellt wird.“
  * § 560 Abs 2: „Sind mit demselben Bestandvertrag Gegenstände zur Benützung überlassen, für die nach den Bestimmungen des vorstehenden Absatzes verschiedene Kündigungstermine oder Kündigungsfristen in Betracht kommen, so richten sich der Termin und die Frist, die bei der Aufkündigung einzuhalten sind, nach der Hauptsache; jedoch ist bei der Aufkündigung von Liegenschaften, die auch nur zum Teil forstwirtschaftlich genutzt werden, und bei Betrieben, die die Forstwirtschaft nicht hauptsächlich zum Gegenstand haben, Z 2 lit. a anzuwenden.“
* **§ 561 ZPO:**
  * § 561 Abs 1: „Bestandverträge können sowohl vom Bestandgeber als auch vom Bestandnehmer auch gerichtlich aufgekündigt werden.“
  * § 561 Abs 2: „Die von einer Partei wirksam vorgenommene gerichtliche Aufkündigung kann gegen dieselbe von der anderen Partei in Vollzug gesetzt werden.“
* **§ 562 ZPO:**
  * § 562 Abs 1 Satz 1: „Die gerichtliche Aufkündigung kann mittels Schriftsatz oder mündlich angebracht werden.“
  * § 562 Abs 1 Satz 2: „Der Schriftsatz oder das über die Aufkündigung aufgenommene Protokoll hat insbesondere die Bezeichnung des Bestandgegenstandes, die Angabe des Zeitpunktes, in welchem der Bestandvertrag endigen soll, und endlich den Antrag zu enthalten, dem Gegner aufzutragen, entweder den Bestandgegenstand zur bestimmten Zeit bei sonstiger Execution zu übergeben oder zu übernehmen, oder gegen die Aufkündigung seine Einwendungen bei Gericht anzubringen.“
  * § 562 Abs 1 Satz 3: „Zur Anbringung der Einwendungen ist eine Frist von vier Wochen zu bestimmen.“
  * § 562 Abs 2 Satz 1: „Aufkündigungen, welche diesen Vorschriften nicht entsprechen oder bei einem unzuständigen Gerichte angebracht werden, sind, falls nicht der vorhandene Mangel gemäß §.“
  * § 562 Abs 2 Satz 2: „84 behoben werden kann, von amtswegen durch Beschluss zurückzuweisen.“
* **§ 563 ZPO:**
  * § 563 Abs 1 Satz 1: „Eine gerichtliche Aufkündigung muss vor Beginn der für den darin genannten Kündigungstermin gemäß § 560 Abs. 1 Z 1 und 2 einzuhaltenden Kündigungsfrist bei Gericht angebracht werden.“
  * § 563 Abs 1 Satz 2: „Nach Fristbeginn angebrachte Aufkündigungen sind von Amts wegen durch Beschluss zurückzuweisen.“
  * § 563 Abs 1 Satz 3: „Hingegen sind vor Fristbeginn angebrachte Aufkündigungen dem Gegner auch dann zuzustellen, wenn die Zustellung nicht mehr vor Beginn der Kündigungsfrist bewirkt werden kann.“
  * § 563 Abs 2 Satz 1: „Eine gerichtliche Aufkündigung ist für den darin genannten Kündigungstermin wirksam, wenn sie dem Gegner vor Beginn der für diesen Kündigungstermin gemäß § 560 Abs. 1 Z 1 und 2 einzuhaltenden Kündigungsfrist zugestellt wird oder wenn der Gegner bei verspäteter Zustellung gegen sie keine Einwendungen erhebt oder die Verspätung nicht rügt.“
  * § 563 Abs 2 Satz 2: „Wenn der Gegner die Verspätung aber rügt, ist die Aufkündigung für den ersten späteren Kündigungstermin wirksam, für den die Frist zum Zeitpunkt ihrer Zustellung noch offen war.“
* **§ 564 ZPO:**
  * § 564 Satz 1: „Der über die Aufkündigung vom Gerichte an den Gegner der aufkündigenden Partei gemäß §.“
  * § 564 Satz 2: „562 erlassene Auftrag ist dem Gegner unter Mittheilung eines Exemplares des Schriftsatzes oder einer Protokollsabschrift nach den für die Zustellung von Klagen maßgebenden Vorschriften unverzüglich zuzustellen.“
* **§ 567 ZPO:**
  * § 567 Abs 1: „Bei Bestandverträgen, welche ohne vorhergegangene Aufkündigung nach Ablauf einer bestimmten Zeit erlöschen, kann jede Partei noch vor Ablauf der Bestandzeit eine gerichtliche Verfügung beantragen, mittels welcher dem Gegner aufgetragen wird, den Bestandgegenstand zur bestimmten Zeit bei sonstiger Execution zu übergeben oder zu übernehmen, oder gegen diesen Auftrag binnen vier Wochen Einwendungen bei Gericht anzubringen.“
  * § 567 Abs 2: „Wenn das Bestandverhältnis für mehr als sechs Monate eingegangen ist, kann dieser Antrag nur in den letzten sechs Monaten gestellt werden.“
  * § 567 Abs 3 Satz 1: „Die Bestimmung des §.“
  * § 567 Abs 3 Satz 2: „564 ist auch auf die Zustellung solcher Anträge anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 560 (105 Treffer), § 561 (26 Treffer), § 562 (156 Treffer), § 563 (8 Treffer), § 564 (4 Treffer), § 567 (32 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen, die übrigen Treffer nicht (die gelesenen sind nur ein Ausschnitt). Nicht abgefragt: VwGH und VfGH. Gelesen und gestrichen, weil ohne Bezug zur Vorschrift: RS0083978 (betrifft die Zustellung durch Hinterlegung nach dem Zustellgesetz (Beginn der Rechtsmittelfrist gegen eine Strafverfügung), kein Bezug zu § 564). Rechtssätze im Wortlaut:
* § 560, OGH **RS0044752** (`ECLI:AT:OGH0002:1953:RS0044752`, 3Ob266/53; 1Ob169/59; 3Ob221/58; 5Ob416/58; 6Ob2/64; 6Ob211/65; 6Ob326/66; 2Ob347/67; 6Ob300/68; 5Ob80/71; 5Ob65/71; 1Ob232/69; 6Ob123/74; 1Ob300/75; 5Ob619/76; 1Ob700/76; 5Ob616/78 (5Ob617/78); 6Ob710/78; 1Ob738/80; 6Ob723/82; 2Ob523/83; 1Ob764/83; 3Ob550/85; 8Ob597/85; 1Ob602/94; 7Ob631/94; 4Ob262/98b; 10Ob143/99y; 10Ob22/00h; 4Ob63/19x; 5Ob5/24g; 4Ob180/25m; 5Ob82/26h; 2026-07-14): »Grundsätzlich ist im Kündigungsstreit, in dem über die Wirksamkeit einer Rechtshandlung, nämlich der Aufkündigung, entschieden wird, der Zeitpunkt der Aufkündigung, daß heißt ihrer Zustellung, maßgebend. Eine Durchbrechung dieses Grundsatzes wurde von der Rechtsprechung nur ausnahmsweise anerkannt, wenn - wie insbesondere bei Wegfall des Kündigungsgrundes des Eigenbedarfes - die Durchführung des Grundsatzes des § 572 ZPO offenbar zu unbilligen Entscheidungen führen würde.« Einordnung: Im Kündigungsstreit ist grundsätzlich der Zeitpunkt der Aufkündigung (Zustellung) maßgebend, Ausnahmen sind nur ausnahmsweise anerkannt (Entscheidungen von 1953 bis 2026); der Grundsatz des § 572, in `massgeblicherZeitpunkt572` (Modul `Bestandverfahren568`).
* § 560, OGH **RS0020951** (`ECLI:AT:OGH0002:1972:RS0020951`, 1Ob194/72; 5Ob164/73; 7Ob598/78; 2Ob549/80; 6Ob686/81; 1Ob650/82; 8Ob9/88; 3Ob600/89; 2Ob50/98m; 2Ob232/08v; 2Ob117/10k; 4Ob1/25p; 2025-03-18): »Die Aufkündigung ist eine einseitige empfangsbedürftige Willenserklärung (EvBl 1970/317; MietSlg 9441 uva; Klang 2. Auflage V 105) und damit jedenfalls auch ein privatrechtlicher Akt (vgl Fasching IV 628 f).« Einordnung: Die Aufkündigung ist eine einseitige empfangsbedürftige Willenserklärung und ein privatrechtlicher Akt (Entscheidungen von 1972 bis 2025); Einordnung, nicht modelliert.
* § 560, OGH **RS0044897** (`ECLI:AT:OGH0002:1924:RS0044897`, 2Ob449/24; 4Ob114/35; 7Ob185/62; 1Ob686/85; 7Ob322/00d; 1Ob158/24b; 2024-11-19): »Die eine sofortige Vertragsauflösung ersetzende Kündigung ist an die gesetzlichen Kündigungsfristen nicht gebunden.« Einordnung: Eine Kündigung, die eine sofortige Vertragsauflösung ersetzt, ist an die gesetzlichen Kündigungsfristen nicht gebunden (Entscheidungen von 1924 bis 2024); modelliert in `aufkuendigungNachUebereinkommen560` (Eingabe `ersetztSofortigeAufloesung`) und `aufkuendigungsvorschriften560`, siehe Spannungen.
* § 560, OGH **RS0044863** (`ECLI:AT:OGH0002:1987:RS0044863`, 3Ob567/87 (3Ob568/87); 1Ob535/91; 5Ob513/94 (5Ob514/94); 5Ob131/95; 7Ob137/99v; 6Ob165/99d; 1Ob196/01g; 5Ob120/10y; 10Ob1/12p; 2Ob164/12z; 7Ob87/16v; 4Ob125/17m; 4Ob205/17a; 2Ob15/18x; 4Ob132/18t; 8Ob67/21t; 5Ob81/24h; 2024-05-28): »Die Frage, ob Wohnungsmiete oder Geschäftsraummiete vorliegt, ist nach dem bei Vertragsabschluss bestehenden Vertragszweck zu beurteilen.« Einordnung: Ob Wohnungs- oder Geschäftsraummiete vorliegt, bestimmt der Vertragszweck bei Vertragsabschluss (Entscheidungen von 1987 bis 2024); im Doc-Kommentar von `Vertrag560` genannt, die Wahl der Vertragsart ist Eingabe.
* § 560, OGH **RS0044763** (`ECLI:AT:OGH0002:1974:RS0044763`, 4Ob591/74; 1Ob208/08g; 5Ob219/22z; 2023-01-19): »Wird eine gerichtliche Aufkündigung für rechtswirksam erkannt, dann endet das Bestandverhältnis immer mit dem gemäß § 562 Abs 1 ZPO in der Kündigung anzugebenden Zeitpunkt, gleichgültig, ob das die Kündigung für rechtswirksam erklärende Urteil des Gerichtes vor oder nach diesem Zeitpunkt ergeht.« Einordnung: Wird die Aufkündigung für rechtswirksam erkannt, endet das Bestandverhältnis immer zu dem nach § 562 Abs 1 angegebenen Zeitpunkt, gleichgültig, ob das Urteil vorher oder nachher ergeht (Entscheidungen von 1974 bis 2023); Wirkung des Urteils, Modul `Bestandverfahren568` (`endeDesBestandverhaeltnisses572`).
* § 560, OGH **RS0020856** (`ECLI:AT:OGH0002:1948:RS0020856`, 3Ob51/48; 6Ob211/71; 6Ob128/72; 7Ob579/78; 3Ob601/79; 2Ob527/80; 6Ob710/80; 1Ob516/83; 5Ob522/81; 7Ob715/88; 3Ob582/90; 6Ob589/91; 8Ob634/93; 3Ob274/02v; 10Ob10/03y; 7Ob74/03p; 7Ob75/03k; 3Ob54/08z; 4Ob158/22x; 10Ob29/22w; 2023-01-17): »Eine gerichtliche Aufkündigung setzt das Vorliegen eines Bestandverhältnisses voraus. Mangels eines solchen kann sie eine Räumungsklage nicht ersetzen.« Einordnung: Eine gerichtliche Aufkündigung setzt ein Bestandverhältnis voraus und kann mangels eines solchen eine Räumungsklage nicht ersetzen (Entscheidungen von 1948 bis 2023); Voraussetzung der Anwendung, nicht modelliert.
* § 560, OGH **RS0044714** (`ECLI:AT:OGH0002:1978:RS0044714`, 7Ob579/78; 3Ob601/79; 5Ob522/81; 8Ob629/87; 8Ob603/87; 8Ob534/89; 6Ob589/91; 6Ob31/98x; 2Ob3/98z; 3Ob195/98t; 7Ob95/07g; 2Ob64/10s; 4Ob187/12x; 4Ob158/22x; 2022-09-23): »Die Anwendung der Vorschriften über das Bestandverfahren, insbesondere auch jene über die gerichtliche Kündigung eines Bestandvertrages, setzt die widerspruchslose Behauptung eines Bestandvertrages voraus. Das gleiche gilt für die Entscheidung über die Rechtswirksamkeit einer Aufkündigung.« Einordnung: Die Vorschriften über das Bestandverfahren setzen die widerspruchslose Behauptung eines Bestandvertrags voraus (Entscheidungen von 1978 bis 2022); Voraussetzung der Anwendung, nicht modelliert.
* § 560, OGH **RS0039445** (`ECLI:AT:OGH0002:1955:RS0039445`, 1Ob619/55; 6Ob320/70; 1Ob728/76; 1Ob712/83; 4Ob2239/96k; 3Ob24/98w; 1Ob284/99t; 1Ob18/09t; 2Ob9/10b; 2Ob103/21t; 2021-06-24): »Berichtigung eines durch einen Schreibfehler unrichtigen Kündigungstermines.« Einordnung: Berichtigung eines durch Schreibfehler unrichtigen Kündigungstermins (Entscheidungen von 1955 bis 2021); Berichtigung, nicht modelliert.
* § 560, OGH **RS0133597** (`ECLI:AT:OGH0002:2021:RS0133597`, 3Ob218/20k; 2021-03-24): »Die ursprüngliche Unzulässigkeit der Verbindung eines im allgemeinen Streitverfahren zu erhebenden Anspruchs mit einem Übergabeauftrag (einer Aufkündigung) kann nach Erlassung der Aufträge und Erhebung von Einwendungen nicht mehr wahrgenommen werden. Über die Ansprüche ist dann meritorisch zu entscheiden.« Einordnung: Die ursprüngliche Unzulässigkeit der Verbindung eines Anspruchs des allgemeinen Streitverfahrens mit einem Übergabeauftrag kann nach Erhebung von Einwendungen nicht mehr wahrgenommen werden (einzige Entscheidung 2021); Verfahrensverbindung, nicht modelliert.
* § 560, OGH **RS0037228** (`ECLI:AT:OGH0002:1979:RS0037228`, 3Ob601/79; 8Ob636/92; 2Ob178/12h; 10Ob46/19s; 2020-01-21): »Ein Räumungseventualbegehren wegen titelloser Benützung von Teilen eines Hauses kann neben einen Kündigungsbegehren nicht gestellt werden; wurde aber über das Eventualbegehren ohne Widerspruch verhandelt und zusammen mit dem Kündigungshauptbegehren entschieden, so kann die Frage der Zulässigkeit dieser Vorgangsweise im Berufungsverfahren nicht mehr aufgeworfen werden (SZ 2/134, MietSlg 2232/43).« Einordnung: Ein Räumungseventualbegehren wegen titelloser Benützung kann neben einem Kündigungsbegehren nicht gestellt werden; wurde ohne Widerspruch darüber verhandelt, ist die Frage in der Berufung nicht mehr aufzuwerfen (Entscheidungen von 1979 bis 2020); Klagshäufung, nicht modelliert.
* § 561, OGH **RS0020369** (`ECLI:AT:OGH0002:1953:RS0020369`, 3Ob510/53; 2Ob214/54; 1Ob960/54; 1Ob469/56; 3Ob130/52; 5Ob303/60; 3Ob60/71; 5Ob196/71; 4Ob515/72; 6Ob80/72; 1Ob110/72; 6Ob678/77; 5Ob588/83; 5Ob28/83; 8Ob331/97b; 8Ob284/00y; 9Ob42/03x; 3Ob241/14h; 1Ob156/18z; 3Ob227/19g; 2Ob2/21i; 14Os1/26t; 2026-07-02): »Sind beide Ehegatten Mitmieter einer Wohnung, so bilden sie hinsichtlich dieser Wohnung eine Gemeinschaft nach § 825 ABGB. Der mit ihnen abgeschlossene Bestandvertrag kann nur von beiden Ehegatten aufgekündigt werden.« Einordnung: Sind beide Ehegatten Mitmieter einer Wohnung, kann der Bestandvertrag nur von beiden aufgekündigt werden (Entscheidungen von 1953 bis 2026); Parteistellung, nicht modelliert.
* § 561, OGH **RS0044775** (`ECLI:AT:OGH0002:1970:RS0044775`, 5Ob190/70; 6Ob717/87; 5Ob202/17t; 4Ob27/23h; 2023-03-28): »Der im Zeitpunkt der Aufkündigung vorliegende Mangel der Aktivlegitimation kann nachträglich nicht saniert werden.« Einordnung: Der im Zeitpunkt der Aufkündigung vorliegende Mangel der Aktivlegitimation kann nachträglich nicht saniert werden (Entscheidungen von 1970 bis 2023); modelliert in `sanierungDerAktivlegitimation561`, siehe Spannungen.
* § 561, OGH **RS0013437** (`ECLI:AT:OGH0002:1950:RS0013437`, 2Ob507/49; 3Ob150/49 (3Ob151/49); 3Ob19/58; 3Ob468/58; 5Ob296/65; 5Ob222/65; 8Ob362/67; 5Ob190/70; 7Ob649/84 (7Ob650/84); 5Ob61/84; 5Ob1086/92; 5Ob41/93; 5Ob458/97g; 5Ob44/98a; 5Ob238/98f; 8Ob349/99b; 8Ob207/02b; 1Ob89/06d; 3Ob21/13d; 3Ob129/15i; 5Ob127/15k; 4Ob100/18m; 5Ob136/20s; 2021-03-04): »Hat ein Miteigentümer einer Liegenschaft, dem nicht die Mehrheit der Anteile gehört, einen Bestandvertrag im eigenen Namen gekündigt, so genügt es, wenn er im Zuge des Kündigungsverfahrens die Zustimmung solcher Miteigentümer nachweist, denen mit ihm zusammen die Mehrheit der Anteile gehört. Dieses Einverständnis muss nicht schon zugleich mit der Kündigung nachgewiesen werden.« Einordnung: Ein Miteigentümer ohne Anteilsmehrheit, der im eigenen Namen kündigt, kann im Verfahren die Zustimmung der Mehrheit nachweisen (Entscheidungen von 1950 bis 2021); modelliert in `sanierungDerAktivlegitimation561` (Eingabe `nurNachweisDerMehrheitFehlt`).
* § 561, OGH **RS0107643** (`ECLI:AT:OGH0002:1997:RS0107643`, 6Ob52/97h; 6Ob231/97g; 5Ob44/98a; 6Ob63/98b; 5Ob238/98f; 5Ob146/99b; 5Ob202/99p; 8Ob349/99b; 2Ob249/00g; 8Ob207/02b; 5Ob143/02v; 8Ob63/03b; 5Ob266/03h; 5Ob200/10p; 2Ob109/14i; 4Ob100/18m; 2018-11-27): »Wurde einem Miteigentümer der physische Besitz eines Teiles der Liegenschaft durch Benützungsregelung allein überlassen, liegt darin auch eine Verwaltungsvollmacht zur Vermietung dieses Teiles, die ihn auch berechtigt, das von ihm eingegangene Mietverhältnis ohne Zustimmung der anderen Miteigentümer aufzukündigen. Dies ändert nichts daran, daß als Partei des Kündigungsstreites nicht der Minderheitseigentümer allein, sondern alle Miteigentümer als Bestandgeber anzusehen sind, als deren Vertreter beziehungsweise Verwalter der Nutzungsberechtigte auftritt. Die rechtsgestaltende Wirkung der Aufkündigung erstreckt sich auch auf sie als einheitliche Streitpartei. Wurde hinsichtlich einzelner Miteigentümer Wohnungseigentum begründet, ist Partei des Kündigungsstreites auf Aktivseite materiellrechtlich die Wohnungseigentümergemeinschaft.« Einordnung: Mit der Benützungsregelung verbundene Verwaltungsvollmacht zur Vermietung berechtigt den Miteigentümer zur Aufkündigung; Partei sind alle Miteigentümer (Entscheidungen von 1997 bis 2018); Parteistellung, nicht modelliert.
* § 561, OGH **RS0021030** (`ECLI:AT:OGH0002:1953:RS0021030`, 1Ob872/53; 7Ob70/56; 3Ob297/50; 1Ob17/55; 5Ob190/70; 6Ob717/87; 5Ob202/17t; 2018-03-13): »Die Aktivlegitimation des Kündigenden muß schon im Zeitpunkt der Kündigung gegeben sein. Eine grundbücherliche Einverleibung erst während des Verfahrens vor Schluß der mündlichen Verhandlung und damit die Anwendung des § 406 ZPO ist ausgeschlossen.« Einordnung: Die Aktivlegitimation muss schon im Zeitpunkt der Kündigung gegeben sein; eine Einverleibung während des Verfahrens und die Anwendung des § 406 sind ausgeschlossen (Entscheidungen von 1953 bis 2018); modelliert in `sanierungDerAktivlegitimation561`.
* § 561, OGH **RS0011855** (`ECLI:AT:OGH0002:1958:RS0011855`, 3Ob19/58; 6Ob124/59; 3Ob204/58; 3Ob3/50; 2Ob92/54; 3Ob468/58; 3Ob786/54; 1Ob211/62; 1Ob98/63; 7Ob320/64; 4Ob502/66; 6Ob237/67; 4Ob517/70; 6Ob632/76; 5Ob714/79; 6Ob697/82; 4Ob506/89; 7Ob142/02m; 9Ob55/07i; 1Ob93/07v; 2Ob161/09d; 5Ob193/12m; 2012-10-23): »Dem Fruchtnießer eines ideellen Teiles der Sache stehen hinsichtlich der Benützung und Verwaltung der gemeinsamen Sache jene Rechte zu, die sonst dem Eigentümer zustünden. Er allein ist daher gegebenenfalls neben Miteigentümer zur Kündigung legitimiert.« Einordnung: Der Fruchtnießer eines ideellen Teils ist neben Miteigentümern zur Kündigung legitimiert (Entscheidungen von 1958 bis 2012); Parteistellung, nicht modelliert.
* § 561, OGH **RSA0000047** (`ECLI:AT:LG00569:2007:RSA0000047`, 54R94/07y; 2007-05-22): »Im Bestandverfahren nach den §§ 560 ff ZPO steht der kündigenden Partei vor Erhebung von Einwendungen gegen die Aufkündigung nur dann ein Kostenersatzanspruch zu, wenn die Aufkündigung (ausschließlich) auf einen der Gründe der §§ 1117 f ABGB gestützt wird.« Einordnung: Vor Erhebung von Einwendungen steht der kündigenden Partei nur dann ein Kostenersatz zu, wenn die Aufkündigung auf §§ 1117 f ABGB gestützt wird (einzige Entscheidung 2007); Kostenrecht, nicht modelliert.
* § 561, OGH **RS0035707** (`ECLI:AT:OGH0002:1951:RS0035707`, 1Ob188/51; 3Ob510/53; 2Ob214/54; 7Ob335/98k; 1999-04-28): »Haben zwei Ehegatten gemeinsam einen Mietvertrag abgeschlossen und wird ihnen gekündigt, so wirken die von einem Gatten erhobenen Einwendungen auch zugunsten des anderen.« Einordnung: Haben zwei Ehegatten gemeinsam gemietet und wird ihnen gekündigt, wirken die von einem Gatten erhobenen Einwendungen auch für den anderen (Entscheidungen von 1951 bis 1999); Wirkung der Einwendungen, nicht modelliert.
* § 561, OGH **RLI0000016** (`ECLI:AT:LG00458:1998:RLI0000016`, 11R140/98d; 1998-04-16): »Im Bestandverfahren nach den §§ 560ff ZPO steht der kündigenden Partei vor Erhebung von Einwendungen gegen die Aufkündigung nur dann ein Kostenersatzanspruch zu, wenn die Aufkündigung auf einen der Gründe der §§ 1117f ABGB gestützt wird.« Einordnung: Vor Erhebung von Einwendungen steht der kündigenden Partei nur dann ein Kostenersatz zu, wenn die Aufkündigung auf §§ 1117 f ABGB gestützt wird (einzige Entscheidung 1998); Kostenrecht, nicht modelliert.
* § 561, OGH **RS0044784** (`ECLI:AT:OGH0002:1956:RS0044784`, 1Ob294/56; 8Ob516/77; 6Ob639/93 (6Ob640/93); 1993-12-22): »Der Umstand, daß eine spätere Kündigung rechtskräftig aufrechterhalten wurde, hindert nicht die Verhandlung und Entscheidung über eine frühere Kündigung zwischen den gleichen Parteien.« Einordnung: Eine spätere rechtskräftig aufrechterhaltene Kündigung hindert nicht die Entscheidung über eine frühere Kündigung zwischen denselben Parteien (Entscheidungen von 1956 bis 1993); Verfahren über mehrere Kündigungen, nicht modelliert.
* § 562, OGH **RS0044870** (`ECLI:AT:OGH0002:1963:RS0044870`, 8Ob25/63; 7Ob309/64; 8Ob358/64; 7Ob149/66; 5Ob700/83; 8Ob1600/92; 7Ob523/96; 18OCg1/23f; 2024-02-02): »Wird bloß der Schriftsatz über die gerichtliche Aufkündigung, nicht aber der gerichtliche Räumungsauftrag (Gerichtsbeschluß) der gekündigten Partei zugestellt, dann kann mangels Zustellung dieses Beschlusses auch die Frist zur Erhebung der Einwendungen nicht in Gang gesetzt werden. Unterbleibt die Zustellung des Gerichtsbeschlusses, dann ist diese Zustellung nachzuholen. Es kann aber nicht die Wiedereinsetzung gegen die Versäumung der Frist zur Erhebung der Einwendungen erhoben werden, weil diese Frist nicht von der Zustellung des Kündigungsschriftsatzes, sondern von der Zustellung des gerichtlichen Räumungsauftrages in Gang gesetzt wird.« Einordnung: Wird nur der Schriftsatz, nicht der gerichtliche Auftrag zugestellt, kann die Einwendungsfrist nicht in Gang gesetzt werden (Entscheidungen von 1963 bis 2024); modelliert in `fristbeginnDerEinwendungen564`.
* § 562, OGH **RS0039937** (`ECLI:AT:OGH0002:1989:RS0039937`, 8Ob580/88; 6Ob626/94 (6Ob627/94); 3Ob191/98d; 8Ob72/23f; 2023-08-29): »Sofern nicht die Zuständigkeit des Prozeßgerichtes berührt wird, muß eine Klageänderung selbst dann für zulässig angesehen werden, wenn damit gleichzeitig auf eine andere Verfahrensart übergegangen wird, wenn daraus keine erhebliche Erschwerung oder Verzögerung der Verhandlung zu besorgen ist (hier: Änderung eines Kündigungsbegehren in ein Räumungsbegehren).« Einordnung: Eine Klagsänderung ist auch beim Übergang auf eine andere Verfahrensart zulässig, wenn keine erhebliche Erschwerung der Verhandlung zu besorgen ist (Entscheidungen von 1989 bis 2023); Klagsänderung, nicht modelliert.
* § 562, OGH **RS0020806** (`ECLI:AT:OGH0002:1975:RS0020806`, 2Ob93/75; 6Ob686/81; 5Ob212/10b; 3Ob181/18s; 1Ob94/23i; 2023-06-27): »Im Verfahren über eine Räumungsklage bedarf es nicht der Prüfung, ob die seinerzeitige Aufkündigung den Vorschriften des § 562 ZPO entsprach, sondern es ist lediglich zu untersuchen, ob die außergerichtliche Aufkündigung nach den Bestimmungen des bürgerlichen Rechtes geeignet war, das Bestandverhältnis rechtswirksam zu beenden. Diese Frage ist im Sinne der §§ 1116, 1114 ABGB zu beurteilen.« Einordnung: Im Verfahren über eine Räumungsklage ist nur zu prüfen, ob die frühere außergerichtliche Aufkündigung nach bürgerlichem Recht (§§ 1116, 1114 ABGB) wirksam war (Entscheidungen von 1975 bis 2023); Räumungsklage, nicht modelliert.
* § 562, OGH **RS0000083** (`ECLI:AT:OGH0002:1974:RS0000083`, 5Ob151/74; 5Ob640/79; 3Ob627/83; 3Ob108/85; 3Ob515/88; 8Ob635/91; 6Ob206/97f; 10Ob87/01v; 6Ob19/08z; 7Ob6/15f; 4Ob36/23g; 2023-05-31): »Die gerichtliche Aufkündigung muß den aufgekündigten Bestandgegenstand so genau bezeichnen, daß kein Zweifel bestehen kann, auf welches Objekt sich die Aufkündigung bezieht. Nur bei unwesentlichen Fehlern in der Bezeichnung des Bestandgegenstandes, die keinen Zweifel an der Identität aufkommen lassen, ist eine Präzisierung oder Richtigstellung der Bezeichnung des Bestandgegenstandes nachträglich zulässig (vgl MietSlg 18.689, 21.289, 22.642 ua). Um einen solchen unbedeutenden Fehler handelt es sich aber nicht vom Gekündigten gemietete Wohnung aufgekündigt wird.« Einordnung: Die Aufkündigung muss den Bestandgegenstand so genau bezeichnen, dass kein Zweifel an der Identität besteht (Entscheidungen von 1974 bis 2023); im Doc-Kommentar von `inhaltDerAufkuendigung562` genannt.
* § 562, OGH **RS0041748** (`ECLI:AT:OGH0002:1946:RS0041748`, 1Ob50/46; 1Ob980/52 (1Ob981/52); 3Ob232/59; 5Ob343/62; 5Ob94/69; 5Ob289/70; 6Ob48/74; 3Ob238/74; 5Ob756/80; 5Ob751/81; 2Ob516/82; 9ObA150/98v; 9Ob191/98y; 4Ob13/99m; 6Ob293/01h; 2Ob31/06g; 3Ob57/09t; 5Ob13/09m; 2Ob232/08v; 7Ob147/11k; 7Ob217/14h; 7Ob33/17d; 9ObA61/17m; 4Ob9/18d; 6Ob182/19m; 2Ob79/19k; 9Ob54/20m; 5Ob11/23p; 2023-03-14): »Die Berufung kann auch vor Urteilszustellung erhoben werden.« Einordnung: Die Berufung kann auch vor Urteilszustellung erhoben werden (Entscheidungen von 1946 bis 2023); Rechtsmittelrecht, nicht modelliert.
* § 562, OGH **RS0009125** (`ECLI:AT:OGH0002:1963:RS0009125`, 5Ob364/63; 4Ob359/81; 1Ob70/11t; 5Ob94/21s; 2021-08-05): »Die gegen eine "Gesandtschaft" eines ausländischen Staates eingebrachte Kündigung ist zurückzuweisen, da die gekündigte Partei als Behörde oder Amt des ausländischen Staates nicht parteifähig ist.« Einordnung: Eine gegen die Gesandtschaft eines ausländischen Staates eingebrachte Kündigung ist wegen fehlender Parteifähigkeit zurückzuweisen (Entscheidungen von 1963 bis 2021); Parteifähigkeit, nicht modelliert.
* § 562, OGH **RS0044846** (`ECLI:AT:OGH0002:1994:RS0044846`, 1Ob629/93; 1Ob18/09t; 2Ob9/10b; 1Ob194/20s; 2Ob103/21t; 2021-06-24): »Die Nennung eines Kündigungstermins ist essentielles Erfordernis für eine gerichtliche Aufkündigung.« Einordnung: Die Nennung eines Kündigungstermins ist essentielles Erfordernis der gerichtlichen Aufkündigung (Entscheidungen von 1994 bis 2021); im Doc-Kommentar von `inhaltDerAufkuendigung562` genannt (Zeitpunkt der Beendigung).
* § 563, OGH **RS0131166** (`ECLI:AT:OGH0002:2016:RS0131166`, 6Ob167/16a; 2016-11-29): »§ 563 Abs 2 Satz 2 ZPO ist auch der Fall zu unterstellen, dass der Aufkündigende zunächst einen falschen Termin wählte, sodann aber im Verfahren über die Einwendungen des Kündigungsgegners den richtigen Termin nennt und zu diesem Zeitpunkt die Kündigungsfrist noch offen ist.« Einordnung: Wählt der Aufkündigende zunächst einen falschen Termin und nennt später den richtigen, gilt § 563 Abs 2 Satz 2, solange die Frist noch offen ist (einzige Entscheidung 2016); im Doc-Kommentar von `ersterSpaeterTermin563` genannt, siehe Wortlautfragen.
* § 563, OGH **RS0044794** (`ECLI:AT:OGH0002:1986:RS0044794`, 3Ob608/86; 4Ob25/97y; 1Ob284/99t; 3Ob71/05w; 2005-04-27): »Trotz unterbliebener Zurückweisung ist die verspätete Anbringung der Aufkündigung wahrnehmbar, wenn über rechtzeitig angebrachte Einwendungen das Verfahren nach den §§ 571 f ZPO eingeleitet wurde. In einem solchen Fall hat das Gericht die Verspätung auf Antrag, aber auch ohne eine solche ausdrückliche Einwendung von Amts wegen wahrzunehmen und die Aufkündigung nach § 572 ZPO mit Urteil aufzuheben; eine ausdrückliche Einwendung ist dann nicht notwendig, wenn sich die Umstände, aus denen sich die verspätete Anbringung der Aufkündigung ergibt, zB bereits aus dem unbestritten gebliebenen Vorbringen in der Aufkündigung ergeben.« Einordnung: Die verspätete Anbringung ist trotz unterbliebener Zurückweisung wahrnehmbar, wenn über rechtzeitige Einwendungen das Verfahren nach §§ 571 f eingeleitet wurde (Entscheidungen von 1986 bis 2005); im Doc-Kommentar von `zurueckweisungNachFristbeginn563` genannt, siehe Wortlautfragen.
* § 563, OGH **RS0044795** (`ECLI:AT:OGH0002:1964:RS0044795`, 6Ob32/64; 5Ob128/67; 1Ob191/74; 1Ob648/78; 6Ob656/85; 3Ob507/89; 8Ob1600/92; 7Ob523/96; 6Ob47/97y; 9Ob6/01z; 3Ob71/05w; 2005-04-27): »Verspätet zugestellte Kündigungen sind, wenn die Verspätung eingewendet wird, unwirksam. Postverzögerungen gehen zu Lasten des Aufkündigenden.« Einordnung: Verspätet zugestellte Kündigungen sind unwirksam, wenn die Verspätung eingewendet wird; Postverzögerungen gehen zu Lasten des Aufkündigenden (Entscheidungen von 1964 bis 2005); Wirkung der Rüge nach § 563 Abs 2, modelliert in `wirksamFuerGenanntenTermin563`.
* § 563, OGH **RS0110246** (`ECLI:AT:OGH0002:1998:RS0110246`, 2Ob174/98x; 1998-06-25): »Nach Erlassung eines Übernahmsauftrages kann die Aufkündigung nicht mehr wegen Verspätung zurückgewiesen werden; der Übernahmsauftrag kann gemäß § 572 ZPO nur nach mündlicher Verhandlung aufgrund von Einwendungen durch Urteil aufgehoben werden.« Einordnung: Nach Erlassung eines Übernahmsauftrags kann die Aufkündigung nicht mehr wegen Verspätung zurückgewiesen werden (einzige Entscheidung 1998; Geltung heute nicht geprüft); im Doc-Kommentar von `zurueckweisungNachFristbeginn563` genannt, siehe Wortlautfragen.
* § 563, OGH **RS0036508** (`ECLI:AT:OGH0002:1989:RS0036508`, 6Ob609/89; 1989-05-31): »Die Beschwer gegen die Bestellung eines zwischenzeitig wieder enthobenen Kurators ist nicht weggefallen, wenn es darum geht, ob die Zustellung einer gerichtlichen Aufkündigung an ihn nach § 563 ZPO rechtzeitig war.« Einordnung: Die Beschwer gegen die Bestellung eines wieder enthobenen Kurators ist nicht weggefallen, wenn es um die Rechtzeitigkeit der Zustellung nach § 563 geht (einzige Entscheidung 1989); Kuratorbestellung, nicht modelliert.
* § 563, OGH **RS0044891** (`ECLI:AT:OGH0002:1985:RS0044891`, 6Ob656/85; 1985-10-30): »Die Bestimmung des § 563 Abs 1 ZPO gilt unabhängig davon, ob der Aufgekündigte von der Kündigungsabsicht des anderen Teiles erstmalig durch die verspätete gerichtliche Ankündigung Kenntnis erlangt oder hievon schon vorher Kenntnis hatte. Somit hängt auch die materiellrechtliche Wirksamkeit der Aufkündigung nur von der rechtzeitigen Zustellung desselben ab.« Einordnung: Die Wirksamkeit der Aufkündigung hängt nur von der rechtzeitigen Zustellung ab, gleichgültig, ob der Aufgekündigte schon vorher von der Absicht wusste (einzige Entscheidung 1985); Wortlaut des § 563 Abs 1, modelliert in `zustellungRechtzeitig560`.
* § 563, OGH **RS0044747** (`ECLI:AT:OGH0002:1978:RS0044747`, 1Ob648/78; 1978-06-28): »Verspätet ist eine Kündigung, die nach Beginn einer zufolge Gesetz oder Vereinbarung einzuhaltenden Kündigungsfrist an den Gekündigten zugestellt wurde.« Einordnung: Verspätet ist eine Kündigung, die nach Beginn der einzuhaltenden Frist zugestellt wurde (einzige Entscheidung 1978); modelliert in `zustellungRechtzeitig560`.
* § 564, OGH **RS0130410** (`ECLI:AT:OGH0002:2015:RS0130410`, 3Ob163/15i; 2015-09-17): »Werden gegen die gerichtliche Aufkündigung eines Bestandsverhältnisses keine Einwendungen erhoben, wird mit Rechtskraftwirkung für Folgeprozesse nur über den Leistungsbefehl zur Übergabe des Bestandgegenstandes abgesprochen, nicht aber darüber, ob und welche Kündigungsgründe verwirklicht wurden.« Einordnung: Werden keine Einwendungen erhoben, wird mit Rechtskraftwirkung nur über den Leistungsbefehl zur Übergabe abgesprochen, nicht über die Kündigungsgründe (einzige Entscheidung 2015); Rechtskraftwirkung, nicht modelliert.
* § 567, OGH **RS0032945** (`ECLI:AT:OGH0002:1992:RS0032945`, 6Ob504/92; 3Ob523/92; 1Ob42/92; 8Ob1662/93; 2Ob527/94; 6Ob643/94; 7Ob1666/94; 5Ob1559/95; 4Ob601/95; 4Ob2158/96y; 4Ob2194/96t; 5Ob17/98f; 1Ob286/98k; 5Ob97/99x; 6Ob189/04v; 5Ob13/07h; 6Ob198/08y; 2Ob196/11d; 6Ob79/13f; 5Ob3/14y; 6Ob31/15z; 7Ob104/18x; 3Ob143/25p; 2025-10-28): »Auch eine vor dem Endtermin eines Zeitmietvertrages abgegebene eindeutige Erklärung des Bestandgebers, das Bestandverhältnis nicht fortsetzen zu wollen, schließt ein "Bewendenlassen" im Sinne des § 1114 ABGB aus. Eine solche eindeutige Erklärung liegt nicht nur in einer Verfahrenshandlung nach § 567 ZPO, sondern kann auch außergerichtlich erfolgen. Sie ist aber nur dann beachtlich, wenn sie im unmittelbaren zeitlichen Zusammenhang mit dem Endtermin abgegeben wird (in casu: zehn Tage vor dem Endtermin).« Einordnung: Eine vor dem Endtermin abgegebene eindeutige Erklärung des Bestandgebers, nicht fortzusetzen, schließt ein Bewendenlassen aus; sie ist nur im unmittelbaren zeitlichen Zusammenhang mit dem Endtermin beachtlich (Entscheidungen von 1992 bis 2025); Frage des § 1114 ABGB, nicht modelliert.
* § 567, OGH **RS0044915** (`ECLI:AT:OGH0002:1994:RS0044915`, 1Ob569/94; 7Ob85/99x; 7Ob215/01w; 7Ob109/05p; 1Ob127/06t; 1Ob22/08d; 1Ob223/17a; 4Ob100/18m; 4Ob60/19f; 3Ob218/20k; 2Ob237/22z; 2023-01-17): »Der Übergabsauftrag erfüllt - beim Bestandvertrag auf bestimmte Dauer - verfahrensrechtlich die gleiche Funktion wie die gerichtliche Kündigung.« Einordnung: Der Übergabsauftrag erfüllt bei befristeten Verträgen die gleiche Funktion wie die gerichtliche Kündigung (Entscheidungen von 1994 bis 2023); Einordnung, in `antragAufUebergabeauftrag567` vorausgesetzt.
* § 567, OGH **RS0032952** (`ECLI:AT:OGH0002:1992:RS0032952`, 3Ob523/92; 1Ob42/92; 3Ob116/92; 6Ob643/94; 4Ob601/95; 6Ob189/04v; 6Ob198/08y; 2Ob196/11d; 5Ob3/14y; 7Ob104/18x; 2018-11-21): »Einer in einem unmittelbaren zeitlichen Zusammenhang mit dem Ablauf der Bestandzeit eines befristeten Mietverhältnisses dem Mieter zugegangenen Willensäußerung des Vermieters, jede Erneuerung des Vertrages oder Verlängerung in ein unbefristetes Mietverhältnis abzulehnen, kommt ein der Annahme einer stillschweigenden Erneuerung des Vertrages entgegenstehender Erklärungswert zu, auch wenn die eindeutige ausdrückliche Ablehnung dem Mieter nicht gerade in der an die Bestanddauer anschließenden Zeit von vierzehn Tagen zugegangen ist, sondern wenige Tage zuvor.« Einordnung: Auch eine wenige Tage vor dem Ende der Bestandzeit zugegangene ausdrückliche Ablehnung der Erneuerung steht einer stillschweigenden Erneuerung entgegen (Entscheidungen von 1992 bis 2018); Frage des § 1114 ABGB, nicht modelliert.
* § 567, OGH **RS0131950** (`ECLI:AT:OGH0002:2018:RS0131950`, 1Ob223/17a; 2018-01-30): »§ 14 KSchG ist auch im Verfahren über einen Übergabsauftrag anzuwenden, weil eine gerichtliche Aufkündigung gemäß § 571 Abs 2 ZPO in ihrer Funktion einer Klage gleichgestellt ist.« Einordnung: § 14 KSchG ist auch im Verfahren über einen Übergabsauftrag anzuwenden, weil die gerichtliche Aufkündigung nach § 571 Abs 2 einer Klage gleichgestellt ist (einzige Entscheidung 2018); Verbraucherrecht, nicht modelliert.
* § 567, OGH **RS0043001** (`ECLI:AT:OGH0002:1994:RS0043001`, 1Ob569/94; 7Ob85/99x; 7Ob215/01w; 6Ob10/03v; 7Ob109/05p; 1Ob22/08d; 1Ob223/17a; 2018-01-30): »Auch die Entscheidung über einen Übergabsauftrag fällt unter diese Ausnahmebestimmung.« Einordnung: Auch die Entscheidung über einen Übergabsauftrag fällt unter eine Ausnahmebestimmung (Entscheidungen von 1994 bis 2018; die Bestimmung nennt der Rechtssatz nicht); nicht modelliert.
* § 567, OGH **RS0020731** (`ECLI:AT:OGH0002:1994:RS0020731`, 1Ob629/93; 1Ob609/95; 4Ob2158/96y; 8Ob88/14w; 2014-09-29): »Die Rechtsfolgen eines auf bestimmte Zeit abgeschlossenen Bestandvertrags werden unter anderem durch einen vor Ablauf der Bestanddauer zu beantragender Übergabsauftrag im Sinne des § 567 ZPO, der prozessual der Kündigung nach §§ 560 ff ZPO gleicht, durchgesetzt.« Einordnung: Die Rechtsfolgen eines befristeten Bestandvertrags werden unter anderem durch einen vor Ablauf der Bestanddauer zu beantragenden Übergabsauftrag durchgesetzt, der prozessual der Kündigung gleicht (Entscheidungen von 1994 bis 2014); Einordnung, in `antragAufUebergabeauftrag567` vorausgesetzt.
* § 567, OGH **RS0044885** (`ECLI:AT:OGH0002:1952:RS0044885`, 1Ob814/52; 7Ob601/91; 4Ob2158/96y; 1Ob127/06t; 8Ob88/14w; 2014-09-29): »Die Anwendung des § 567 ZPO ist an zwei Voraussetzungen geknüpft: 1. Vorliegen eines Bestandvertrages von bestimmter Dauer und 2. Erlöschen des Bestandvertrages laut Vertragsinhalt durch bloßen Zeitablauf allein (vgl auch 1 Ob 463/52).« Einordnung: Die Anwendung des § 567 setzt einen Bestandvertrag von bestimmter Dauer und Erlöschen durch bloßen Zeitablauf voraus (Entscheidungen von 1952 bis 2014); modelliert in `antragAufUebergabeauftrag567`.
* § 567, OGH **RS0039180** (`ECLI:AT:OGH0002:1931:RS0039180`, 2Ob665/31; 4Ob187/12x; 2012-11-28): »Streitanhängigkeit besteht nicht, wenn der Vermieter gegen den Mieter eine Kündigung einbringt und daneben für den gleichen Zeitpunkt einen Räumungsauftrag nach § 567 ZPO erwirkt und gegen beide Einwendungen erhoben werden.« Einordnung: Keine Streitanhängigkeit zwischen einer Kündigung und einem Auftrag nach § 567 für denselben Zeitpunkt (Entscheidungen von 1931 bis 2012); Streitanhängigkeit, nicht modelliert.
* § 567, Landesgericht **RSP0000076** (`ECLI:AT:LG00199:2008:RSP0000076`, 21R40/08b; 2008-02-28): »Dem Übergabsauftrag, gegen den keine Einwendungen erhoben werden, kommt nicht der Charakter der Einleitung eines streitähnlichen Verfahrens zu. Dem Vermieter steht daher für den Antrag kein Kostenersatz zu.« Einordnung: Dem Übergabsauftrag ohne Einwendungen kommt nicht der Charakter der Einleitung eines streitähnlichen Verfahrens zu, dem Vermieter steht kein Kostenersatz zu (einzige Entscheidung 2008, Landesgericht); Kostenrecht, nicht modelliert.

## Spannungen

### Einhaltung des vereinbarten Kündigungstermins bei Ersatz einer sofortigen Vertragsauflösung
**Art:** Einschränkung

**Wortlaut:** § 560 Abs 1 Z 1 ZPO: „im Falle eines besonderen Übereinkommens der Parteien über den Termin und die Frist zur Aufkündigung und Zurückstellung des Bestandgegenstandes in der Regel nur unter Einhaltung dieser Termine und Fristen erfolgen.“ (`NOR12020706`).

**Rechtsprechung:** OGH RS0044897, Entscheidungen von 1924 bis 2024: »Die eine sofortige Vertragsauflösung ersetzende Kündigung ist an die gesetzlichen Kündigungsfristen nicht gebunden.«

**Modell:** Der Text verlangt die Einhaltung vereinbarter Termine und Fristen ‚in der Regel‘; die Rechtsprechung nimmt Kündigungen aus, die eine sofortige Vertragsauflösung ersetzen. `aufkuendigungNachUebereinkommen560` rechnet bei verfehlter Einhaltung `offen` (wegen ‚in der Regel‘), bei Ersatz einer sofortigen Auflösung ‚nicht geregelt‘; der Satz `termin560_folgen` zeigt es.

### Aktivlegitimation des Kündigenden im Zeitpunkt der Aufkündigung
**Art:** Ergänzung

**Wortlaut:** § 561 Abs 1 ZPO: „Bestandverträge können sowohl vom Bestandgeber als auch vom Bestandnehmer auch gerichtlich aufgekündigt werden.“ (`NOR12020707`).

**Rechtsprechung:** OGH RS0044775, Entscheidungen von 1970 bis 2023: »Der im Zeitpunkt der Aufkündigung vorliegende Mangel der Aktivlegitimation kann nachträglich nicht saniert werden.« OGH RS0013437, Entscheidungen von 1950 bis 2021: »Hat ein Miteigentümer einer Liegenschaft, dem nicht die Mehrheit der Anteile gehört, einen Bestandvertrag im eigenen Namen gekündigt, so genügt es, wenn er im Zuge des Kündigungsverfahrens die Zustimmung solcher Miteigentümer nachweist, denen mit ihm zusammen die Mehrheit der Anteile gehört. Dieses Einverständnis muss nicht schon zugleich mit der Kündigung nachgewiesen werden.«

**Modell:** Der Text nennt die Befugnis von Bestandgeber und Bestandnehmer, aber keine Heilung eines Legitimationsmangels; die Rechtsprechung schließt die nachträgliche Sanierung aus, lässt aber den Nachweis der Mehrheit der Miteigentümer zu. `sanierungDerAktivlegitimation561` rechnet die Sanierung als `ausgeschlossen`, es sei denn, nur der Nachweis der Mehrheit fehlt; der Satz `aufkuendigung561_562_beispiele` zeigt es.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Von Amts wegen zurückzuweisen‘ (§ 563 Abs 1 Satz 2):** Nach OGH RS0110246 (1998, Geltung nicht geprüft) kann die Aufkündigung nach Erlassung eines Übernahmsauftrags nicht mehr wegen Verspätung zurückgewiesen werden; nach OGH RS0044794 (2005) ist die Verspätung auch ohne Zurückweisung wahrnehmbar, wenn über rechtzeitige Einwendungen das Verfahren nach §§ 571 f eingeleitet wurde. Das Modell rechnet die Zurückweisung nach dem Wortlaut (`zurueckweisungNachFristbeginn563`); die beiden Einschränkungen stehen nur im Doc-Kommentar.
* **‚Für den ersten späteren Kündigungstermin, für den die Frist zum Zeitpunkt ihrer Zustellung noch offen war‘ (§ 563 Abs 2 Satz 2):** OGH RS0131166 (2016) wendet die Bestimmung auch an, wenn der Aufkündigende zunächst einen falschen Termin wählte und im Verfahren den richtigen nennt, solange die Frist noch offen ist; das Modell rechnet ab der Zustellung (`ersterSpaeterTermin563`) und bildet die späteren Termine aus den Terminregeln der Vertragsart (`spaetereKuendigungstermine563`); der genannte Termin muss dafür kein Kündigungstermin sein, so dass auch der Fall des Rechtssatzes (falscher Termin zunächst gewählt) gerechnet wird (Satz `spaeterer_termin563_beispiele`).
* **‚Ohne Rücksicht auf Sonn- und Feiertage‘ und die Rückrechnung (§ 560 Abs 1 Z 2):** Der Text sagt nicht, wie die Monate zurückzurechnen sind; das Modell führt zwei benannte Lesarten (`Rueckrechnung560.zahlgleich`, `Rueckrechnung560.monatsende`) und liefert bei Abweichung ein offenes Fristende (`rueckwaertsfrist560_beispiele`).


## Befunde

Das Modul `Aufkuendigung560` bildet §§ 560 bis 564 und 567 in Definitionen und Sätzen ab; alle Sätze sind ohne `sorry` bewiesen.

* **Fristen und Termine (`kuendigungsfristen560_beispiele`, `kuendigungstermine560_beispiele`, `termin560_folgen`, `rueckwaertsfrist560_beispiele`, `abs2_560_beispiele`):** Die Kündigungsfristen in Monaten und die Kündigungstermine folgen der Vertragsart; ein Termin außerhalb der Termine der Vertragsart ist `ausgeschlossen`, weil ‚einzuhalten‘ eine notwendige Bedingung ist; die Rückrechnung der Frist hat zwei Lesarten; bei gemischten Gegenständen entscheidet die Hauptsache, bei forstwirtschaftlicher Nutzung lit a.
* **Befugnis, Form, Inhalt und Zurückweisung (`aufkuendigung561_562_beispiele`, `zurueckweisung562_beispiele`):** Beide Vertragsteile können gerichtlich aufkündigen; die Sanierung eines Legitimationsmangels ist `ausgeschlossen`; fehlt eines der drei Merkmale des Inhalts, ist der Inhalt unvollständig; die Zurückweisung setzt einen nicht behebbaren Mangel voraus.
* **Rechtzeitigkeit und Wirkung (`fristbeginn563_beispiele`, `zustellung563_unerheblich`, `zustellung563_folgen`, `spaeterer_termin563_beispiele`, `spaetere_termine563_sind_termine`):** Die Anbringung vor Fristbeginn ist notwendig; vor Fristbeginn angebrachte Aufkündigungen werden auch bei verspäteter Zustellung zugestellt; bei Rüge der Verspätung wirkt die Aufkündigung für den ersten späteren Termin.
* **Übergabsauftrag (`uebergabeauftrag567_beispiele`):** Der Antrag ist nur bei befristetem, durch Zeitablauf erlöschendem Vertrag und nur in den letzten sechs Monaten zulässig; die Einwendungsfrist beträgt 28 Tage.


**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss). „Einzuhalten“ (§ 560 Abs 1 Z 2) und „nur“ (§ 567 Abs 2) sind notwendige Bedingungen; „in der Regel“ (Z 1) lässt Ausnahmen offen.
* Die Fristen sind nach `Grundlagen.Fristende` gerechnet; ‚ohne Rücksicht auf Sonn- und Feiertage‘ heißt, dass das Ende rechnerisch gilt und weder vor- noch zurückrückt.
* Die Rückrechnung der Monate (§ 560 Abs 1 Z 2) hat zwei Lesarten (`zahlgleich`, `monatsende`); weichen sie ab, ist das Fristende `offen` zwischen beiden.
* Der Fristbeginn (§ 563 Abs 1) ist der Tag nach dem letzten Zustelltag; der Beginn der letzten sechs Monate (§ 567 Abs 2) ist der Tag nach dem rückgerechneten Datum. Beides ist eine Annahme, der Text sagt es nicht.
* Die Frist von vier Wochen (§ 562 Abs 1 Satz 3, § 567 Abs 1) wird als 28 Tage ab Zustellung des Auftrags gerechnet.
* Die Rechtssätze RS0110246 und RS0131166 stützen sich auf je eine Entscheidung; sie sind im Doc-Kommentar genannt und ohne eigene Geltungsangabe.


## Mutationstest

`tools/mutiere.py` (ohne Musterlagen und Beispiele, `-j 2`, mit `timeout`, Verzeichnis `~/scratch/mut/z15/`) und Handmutanten (je Definition ohne gültigen Werkzeug-Mutanten; `.ausgeschlossen`, `.nichtGeregelt`, `.besteht` zyklisch vertauscht, `folgeWenn`, `ausschlussWenn` und `notwendigeBedingung` gegeneinander getauscht, Zahlen und Vergleiche verschoben, Wahrheitswerte vertauscht): 227 Mutanten, 206 gültig, 197 getötet, 9 überlebt, 21 ungültig. Im ersten Lauf überlebten 18; neun davon zeigten eine echte Lücke in `istKuendigungstermin560` (Monat und Tag je Vertragsart, `&&` statt `||`); `kuendigungstermine560_beispiele` prüft jetzt je Vertragsart auch Tage und Monate, die nur zur Hälfte passen, und die Grenzmonate der Wohnungsmiete. Die 9 verbleibenden Überlebenden sind gleichwertig: Operandentausch in `Wertung.und` und `Wertung.oder` (`aufkuendigungsvorschriften560`, `massgebendeVertragsart560`, `inhaltDerAufkuendigung562`, `zurueckweisungDerAufkuendigung562`) und in den Summanden von `tagesfristEnde` (`einwendungsfristEnde562`); die Monatsgrenzen `0 ≤` und `≤ 13` in der Wohnungsmiete betreffen nur Monate außerhalb von 1 bis 12 (ungültige Daten); `zustellungRechtzeitig560` statt `vorFristbeginnAngebracht563` in `zurueckweisungNachFristbeginn563` und `ersterSpaeterTermin563` ist gleichwertig, weil der Fristbeginn definitionsgemäß der Tag nach dem letzten Zustelltag ist (deshalb auch ‚Definition ohne Killer‘: `zurueckweisungNachFristbeginn563`).

**Nachlauf nach dem Review (19. Dezember 2026, Befund 5, `tools/mutiere.py` mit `--def spaetereKuendigungstermine563 --def ersterRechtzeitigerTermin563 --def ersterSpaeterTermin563`, Verzeichnis `~/scratch/mut/z15-fix/`):** 30 Mutanten, 22 gültig, 21 getötet, 1 überlebt, 8 ungültig. Der Überlebende ersetzt in `ersterRechtzeitigerTermin563` die Prüfung `zustellungRechtzeitig560` durch `vorFristbeginnAngebracht563` und ist gleichwertig (Fristbeginn ist der Tag nach dem letzten Zustelltag, beide Lesarten rechnen dieselben Grenzen). `ersterSpaeterTermin563` hat keinen gültigen Werkzeug-Mutanten (reine Zusammensetzung): 3 Handmutanten (genannten Termin ignoriert, Reihenfolge umgekehrt, nur der erste spätere Termin ohne Prüfung), alle getötet.

Satz ohne brechenden Mutanten: `zustellung563_unerheblich` (`rfl`-Satz zur Unerheblichkeit einer Eingabe). Definitionen ohne gültigen Werkzeug-Mutanten (`zustellungRechtzeitig560`, `formDerAufkuendigung562`, `zustellungVorFristbeginnAngebrachter563`, `einwendungsfristEnde567`): 9 Handmutanten, alle gültig und getötet.

## Nicht modelliert

Nicht abgebildet sind die Parteistellung bei mehreren Mietern, Miteigentümern und Fruchtnießern (RS0020369, RS0107643, RS0011855, RS0035707), die Voraussetzungen des Bestandverhältnisses (RS0020856, RS0044714), die Verbindung mit anderen Ansprüchen und die Klagsänderung (RS0133597, RS0037228, RS0039937), die Kosten (RSA0000047, RLI0000016, RSP0000076) und die Fragen der stillschweigenden Erneuerung nach § 1114 ABGB (RS0032945, RS0032952).
* @nicht-modelliert p567/abs3/satz3: Anmerkung des Gesetzgebers: Abs 4 aufgehoben durch BGBl. I Nr. 30/2009; keine Regelung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 560 bis 564 und 567 ZPO, OGH RS0044897, RS0044863, RS0044775, RS0013437, RS0021030, RS0044870, RS0000083, RS0044846, RS0131166, RS0044794, RS0110246, RS0044885 | `kuendigungsfristen560_beispiele`, `kuendigungstermine560_beispiele`, `termin560_folgen`, `rueckwaertsfrist560_beispiele`, `abs2_560_beispiele`, `aufkuendigung561_562_beispiele`, `zurueckweisung562_beispiele`, `fristbeginn563_beispiele`, `zustellung563_unerheblich`, `zustellung563_folgen`, `spaeterer_termin563_beispiele`, `spaetere_termine563_sind_termine`, `uebergabeauftrag567_beispiele`

namespace AustrianLawLean.ZPO.Aufkuendigung560

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (tageImMonat)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn notwendigeBedingung folgeWenn)

/-! ## Kündigungstermine und Kündigungsfristen (§ 560) -/

/-- Die Art des Bestandvertrags für die Kündigungstermine und -fristen des § 560 Abs 1 Z 2: Pacht über forstwirtschaftlich genutzte Liegenschaften und Betriebe (lit a), Pacht über landwirtschaftlich oder gärtnerisch genutzte Liegenschaften und Betriebe (lit b), Pacht anderer Art (lit c), Miete über Wohnungen oder Wohnräume (lit d; die Zinszahlung in monatlichen oder kürzeren Abständen unterscheidet die Frist) oder Miete anderer Art, insbesondere über Geschäftsräumlichkeiten (lit e). Ob Wohnungs- oder Geschäftsraummiete vorliegt, ist nach dem bei Vertragsabschluss bestehenden Vertragszweck zu beurteilen (OGH RS0044863). -/
inductive Vertrag560 where
  | forstwirtschaftlichePacht
  | landwirtschaftlichOderGaertnerischePacht
  | anderePacht
  | wohnungsmiete (zinsInMonatlichenOderKuerzerenAbstaenden : Bool)
  | andereMiete
  deriving DecidableEq, Repr

/-- Die Zahl der Monate, die die Zustellung der Aufkündigung spätestens vor dem Kündigungstermin liegen muss (§ 560 Abs 1 Z 2 lit a bis e): ein Jahr (zwölf Monate) bei lit a, sechs Monate bei lit b und c, ein Monat bei lit d mit Zins in monatlichen oder kürzeren Abständen, sonst drei Monate; drei Monate bei lit e.
    * @key p560/abs1/z2/lita
    * @key p560/abs1/z2/litb
    * @key p560/abs1/z2/litc
    * @key p560/abs1/z2/litd
    * @key p560/abs1/z2/lite -/
def kuendigungsfristMonate560 : Vertrag560 → Nat
  | .forstwirtschaftlichePacht => 12
  | .landwirtschaftlichOderGaertnerischePacht => 6
  | .anderePacht => 6
  | .wohnungsmiete true => 1
  | .wohnungsmiete false => 3
  | .andereMiete => 3

/-- Ob der Tag mit Monat und Tag ein Kündigungstermin der Art des Vertrags ist (§ 560 Abs 1 Z 2 lit a bis e): 30. November bei lit a; 31. März oder 30. November bei lit b; 30. Juni oder 31. Dezember bei lit c; der letzte Tag eines Monats bei lit d; 31. März, 30. Juni, 30. September oder 31. Dezember bei lit e. Das Jahr bestimmt, ob der 29. Februar der letzte Tag des Februars ist (Wohnungsmiete).
    * @key p560/abs1/z2/lita
    * @key p560/abs1/z2/litb
    * @key p560/abs1/z2/litc
    * @key p560/abs1/z2/litd
    * @key p560/abs1/z2/lite -/
def istKuendigungstermin560 (v : Vertrag560) (t : Datum) : Bool :=
  match v with
  | .forstwirtschaftlichePacht => t.monat == 11 && t.tag == 30
  | .landwirtschaftlichOderGaertnerischePacht => (t.monat == 3 && t.tag == 31) || (t.monat == 11 && t.tag == 30)
  | .anderePacht => (t.monat == 6 && t.tag == 30) || (t.monat == 12 && t.tag == 31)
  | .wohnungsmiete _ => 1 ≤ t.monat && t.monat ≤ 12 && t.tag == tageImMonat t.jahr t.monat
  | .andereMiete =>
      (t.monat == 3 && t.tag == 31) || (t.monat == 6 && t.tag == 30) || (t.monat == 9 && t.tag == 30) || (t.monat == 12 && t.tag == 31)

/-- Die Lesart der Rückwärtsrechnung der Monatsfristen: ‚zahlgleich‘ (der Tag mit derselben Zahl im Zielmonat, sonst der letzte Tag dieses Monats) oder ‚Monatsende‘ (liegt der Termin am letzten Tag seines Monats, der letzte Tag des Zielmonats). Der Text nennt keine der beiden. -/
inductive Rueckrechnung560 where
  | zahlgleich
  | monatsende
  deriving DecidableEq, Repr

/-- Das rechnerische Datum, `n` Monate vor dem Termin, nach der Lesart der Rückwärtsrechnung: ‚zahlgleich‘ ist `monateZurueck`; ‚Monatsende‘ ist bei einem Termin am letzten Tag seines Monats der letzte Tag des Zielmonats, sonst wie ‚zahlgleich‘.
    * Keine Stelle des Gesetzes; Baustein für die Rückwärtsfristen. -/
def monateVorTermin560 (l : Rueckrechnung560) (termin : Datum) (n : Nat) : Datum :=
  let z := monateZurueck termin n
  match l with
  | .zahlgleich => z
  | .monatsende => if termin.tag == tageImMonat termin.jahr termin.monat then ⟨z.jahr, z.monat, tageImMonat z.jahr z.monat⟩ else z

/-- **§ 560 Abs 1 Z 2 Satz 1 (letzter Tag der Zustellung):** Die Aufkündigung muss dem Gegner spätestens (die Frist) vor dem Kündigungstermin zugestellt werden, ‚ohne Rücksicht auf Sonn- und Feiertage‘: Das Ende ist das rechnerische, es rückt weder vor noch zurück (Fristfunktion der Zählung ohne Verschiebung). Weil der Text die Rückrechnung der Monate nicht nennt, gibt es zwei benannte Lesarten; weichen sie voneinander ab, ist das Ende `offen` zwischen beiden (`Ende.aus`).
    * @key p560/abs1/z2/satz1 -/
def letzterZustelltag560 (v : Vertrag560) (termin : Datum) : Ende :=
  Ende.aus (monateVorTermin560 .zahlgleich termin (kuendigungsfristMonate560 v)).toTag
    (monateVorTermin560 .monatsende termin (kuendigungsfristMonate560 v)).toTag

/-- Ob die Aufkündigung rechtzeitig zugestellt wird: `ja` (bis zum frühesten Ende der beiden Lesarten), `nein` (nach dem spätesten), sonst `offen`.
    * Keine eigene Stelle: Prüfung zu `letzterZustelltag560`. -/
def zustellungRechtzeitig560 (v : Vertrag560) (termin : Datum) (zustellung : Tag) : Wertung :=
  (letzterZustelltag560 v termin).rechtzeitig zustellung

/-- **§ 560 Abs 1 Satz 1 (Anwendungsbereich):** Die Vorschriften über die Aufkündigung gelten, insofern die Aufkündigung eines Bestandvertrags über unbewegliche oder gesetzlich für unbeweglich erklärte Sachen, Schiffmühlen und auf Schiffen errichtete andere Bauwerke sowie über Unternehmen, zu denen solche Gegenstände gehören, nach den Vorschriften des bürgerlichen Rechts notwendig ist, um der stillschweigenden Erneuerung vorzubeugen oder die Auflösung zu bewirken: `besteht`, wenn der Gegenstand ein erfasster ist und die Aufkündigung notwendig ist; ‚nicht geregelt‘, wenn eines fehlt; `offen`, wenn eines offen ist und keines fehlt. Eine Kündigung, die eine sofortige Vertragsauflösung ersetzt, ist an die gesetzlichen Kündigungsfristen nicht gebunden (OGH RS0044897).
    * @key p560/abs1/satz1 -/
def aufkuendigungsvorschriften560 (gegenstandErfasst aufkuendigungNotwendig : Wertung) : Ausgang :=
  folgeWenn (Wertung.und gegenstandErfasst aufkuendigungNotwendig)

/-- **§ 560 Abs 1 Z 1:** Im Falle eines besonderen Übereinkommens der Parteien über den Termin und die Frist zur Aufkündigung und Zurückstellung des Bestandgegenstandes darf die Aufkündigung in der Regel nur unter Einhaltung dieser Termine und Fristen erfolgen: Mit Übereinkommen ist die Einhaltung eine notwendige Bedingung, aber nur ‚in der Regel‘, Ausnahmen bleiben offen: Wird sie verfehlt (`nein`), ist es `offen` (nicht `ausgeschlossen`), außer die Kündigung ersetzt eine sofortige Vertragsauflösung (OGH RS0044897: dann nicht gebunden: ‚nicht geregelt‘); erfüllt, ‚nicht geregelt‘; ohne Übereinkommen ‚nicht geregelt‘ (dann gilt Z 2).
    * @key p560/abs1/z1 -/
def aufkuendigungNachUebereinkommen560 (uebereinkommenUeberTerminUndFrist : Bool) (terminUndFristEingehalten : Wertung)
    (ersetztSofortigeAufloesung : Bool) : Ausgang :=
  if !uebereinkommenUeberTerminUndFrist || ersetztSofortigeAufloesung then .nichtGeregelt
  else match terminUndFristEingehalten with
    | .ja => .nichtGeregelt
    | .nein => .offen
    | .offen => .offen

/-- **§ 560 Abs 1 Z 2 Satz 1:** Fehlt ein Übereinkommen, sind ohne Rücksicht auf Sonn- und Feiertage die Kündigungstermine und -fristen der lit a bis e einzuhalten: `ausgeschlossen`, wenn der Termin keiner der Termine der Vertragsart ist (‚einzuhalten‘ ist eine notwendige Bedingung); sonst ‚nicht geregelt‘ (der Termin genügt allein nicht, die Zustellung muss dazu rechtzeitig sein, siehe `zustellungRechtzeitig560`).
    * @key p560/abs1/z2/satz1 -/
def kuendigungstermin560 (v : Vertrag560) (termin : Datum) (uebereinkommenUeberTerminUndFrist : Bool) : Ausgang :=
  if uebereinkommenUeberTerminUndFrist then .nichtGeregelt
  else if istKuendigungstermin560 v termin then .nichtGeregelt else .ausgeschlossen

/-- **§ 560 Abs 2:** Sind mit demselben Bestandvertrag Gegenstände überlassen, für die verschiedene Kündigungstermine oder -fristen in Betracht kommen, richten sich Termin und Frist nach der Hauptsache; bei Liegenschaften, die auch nur zum Teil forstwirtschaftlich genutzt werden, und bei Betrieben, die die Forstwirtschaft nicht hauptsächlich zum Gegenstand haben, ist aber lit a anzuwenden: Die maßgebende Vertragsart ist die forstwirtschaftliche Pacht, wenn einer der beiden Fälle `ja` ist; sonst die der Hauptsache (`some`); `none`, wenn ein Fall offen ist und keiner feststeht. Zur Lesart der zweiten Gruppe (Betriebe mit Forstwirtschaft als Nebengegenstand) siehe Annahmen im Modulkopf. Gibt es nur eine Art von Gegenständen, ist es die der Hauptsache.
    * @key p560/abs2 -/
def massgebendeVertragsart560 (mehrereArtenInDemselbenVertrag : Bool) (hauptsache : Vertrag560)
    (liegenschaftAuchTeilweiseForstwirtschaftlich betriebMitForstwirtschaftNichtHauptsaechlich : Wertung) : Option Vertrag560 :=
  if !mehrereArtenInDemselbenVertrag then some hauptsache
  else match Wertung.oder liegenschaftAuchTeilweiseForstwirtschaftlich betriebMitForstwirtschaftNichtHauptsaechlich with
    | .ja => some .forstwirtschaftlichePacht
    | .nein => some hauptsache
    | .offen => none

/-! ## Gerichtliche Aufkündigung (§§ 561 bis 564) -/

/-- **§ 561 Abs 1:** Bestandverträge können sowohl vom Bestandgeber als auch vom Bestandnehmer auch gerichtlich aufgekündigt werden: `besteht` (die Befugnis) für den Bestandgeber und den Bestandnehmer; sonst ‚nicht geregelt‘ (ein Dritter ist nicht erfasst).
    * @key p561/abs1 -/
def gerichtlicheAufkuendigung561 (istBestandgeber istBestandnehmer : Bool) : Ausgang :=
  if istBestandgeber || istBestandnehmer then .besteht else .nichtGeregelt

/-- **§ 561 Abs 2:** Die von einer Partei wirksam vorgenommene gerichtliche Aufkündigung kann gegen dieselbe von der anderen Partei in Vollzug gesetzt werden: `besteht` (die Befugnis der anderen Partei), wenn die Aufkündigung wirksam ist und die Partei die andere ist; sonst ‚nicht geregelt‘.
    * @key p561/abs2 -/
def inVollzugSetzen561 (aufkuendigungWirksam vonDerAnderenParteiBetrieben : Bool) : Ausgang :=
  if aufkuendigungWirksam && vonDerAnderenParteiBetrieben then .besteht else .nichtGeregelt

/-- Der im Zeitpunkt der Aufkündigung vorliegende Mangel der Aktivlegitimation kann nachträglich nicht saniert werden, auch nicht durch Einverleibung während des Verfahrens (OGH RS0044775, RS0021030); ein Miteigentümer ohne Mehrheit der Anteile, der im eigenen Namen kündigt, kann aber im Zuge des Verfahrens die Zustimmung der Mehrheit nachweisen (RS0013437): `ausgeschlossen` ist die Sanierung beim Mangel der Aktivlegitimation im Zeitpunkt der Aufkündigung, außer wenn nur der Nachweis der Mehrheit fehlt; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 561. -/
def sanierungDerAktivlegitimation561 (mangelImZeitpunktDerAufkuendigung nurNachweisDerMehrheitFehlt : Bool) : Ausgang :=
  if mangelImZeitpunktDerAufkuendigung && !nurNachweisDerMehrheitFehlt then .ausgeschlossen else .nichtGeregelt

/-- Die Form der Anbringung der gerichtlichen Aufkündigung: Schriftsatz, mündlich (zu Protokoll) oder eine andere Form. -/
inductive Form562 where
  | schriftsatz
  | muendlich
  | andere
  deriving DecidableEq, Repr

/-- **§ 562 Abs 1 Satz 1:** Die gerichtliche Aufkündigung kann mittels Schriftsatz oder mündlich angebracht werden: `besteht` für Schriftsatz und mündliche Anbringung; für eine andere Form ‚nicht geregelt‘ (kein Umkehrschluss).
    * @key p562/abs1/satz1 -/
def formDerAufkuendigung562 : Form562 → Ausgang
  | .schriftsatz => .besteht
  | .muendlich => .besteht
  | .andere => .nichtGeregelt

/-- Der Inhalt des Schriftsatzes oder Protokolls der Aufkündigung (§ 562 Abs 1 Satz 2), je Merkmal als Wertung ohne Voreinstellung. -/
structure Aufkuendigungsinhalt562 where
  /-- Die Bezeichnung des Bestandgegenstandes. -/
  bestandgegenstandBezeichnet : Wertung
  /-- Die Angabe des Zeitpunktes, in dem der Bestandvertrag enden soll (der Kündigungstermin, ein essentielles Erfordernis, OGH RS0044846). -/
  zeitpunktDerEndigungAngegeben : Wertung
  /-- Der Antrag, dem Gegner aufzutragen, den Bestandgegenstand zur bestimmten Zeit bei sonstiger Exekution zu übergeben oder zu übernehmen, oder gegen die Aufkündigung Einwendungen bei Gericht anzubringen. -/
  antragAufUebergabeOderUebernahmeOderEinwendungen : Wertung

/-- **§ 562 Abs 1 Satz 2:** Der Schriftsatz oder das Protokoll hat insbesondere die Bezeichnung des Bestandgegenstandes, die Angabe des Zeitpunktes, in dem der Bestandvertrag endigen soll, und den Antrag zu enthalten: `ausgeschlossen` (der Inhalt ist unvollständig), wenn eines der drei Merkmale fehlt; sonst ‚nicht geregelt‘ (‚insbesondere‘ heißt, die Aufzählung ist nicht abschließend, daher folgt aus Vollständigkeit der drei nichts); `offen`, wenn eines offen ist und keines fehlt. Der Gegenstand muss so genau bezeichnet sein, dass kein Zweifel an der Identität besteht (OGH RS0000083).
    * @key p562/abs1/satz2 -/
def inhaltDerAufkuendigung562 (i : Aufkuendigungsinhalt562) : Ausgang :=
  notwendigeBedingung
    (Wertung.und i.bestandgegenstandBezeichnet (Wertung.und i.zeitpunktDerEndigungAngegeben i.antragAufUebergabeOderUebernahmeOderEinwendungen))

/-- Ein Beispiel für die Sätze (keine Voreinstellung der Eingabe): alle drei Merkmale vorhanden. -/
def aufkuendigungsinhaltMuster : Aufkuendigungsinhalt562 :=
  { bestandgegenstandBezeichnet := .ja, zeitpunktDerEndigungAngegeben := .ja, antragAufUebergabeOderUebernahmeOderEinwendungen := .ja }

/-- **§ 562 Abs 2:** Aufkündigungen, die den Vorschriften nicht entsprechen oder bei einem unzuständigen Gericht angebracht werden, sind, falls nicht der vorhandene Mangel gemäß § 84 behoben werden kann, von Amts wegen durch Beschluss zurückzuweisen: `besteht` (Zurückweisung geboten), wenn ein Mangel feststeht (nicht vorschriftsmäßig oder unzuständiges Gericht) und er nicht behebbar ist; ‚nicht geregelt‘, wenn kein Mangel vorliegt oder er behebbar ist (dann gilt § 84); `offen` sonst.
    * @key p562/abs2/satz1
    * @key p562/abs2/satz2 -/
def zurueckweisungDerAufkuendigung562 (entsprichtVorschriften gerichtZustaendig mangelBehebbarNach84 : Wertung) : Ausgang :=
  folgeWenn
    (Wertung.und (Wertung.oder (Wertung.nicht entsprichtVorschriften) (Wertung.nicht gerichtZustaendig)) (Wertung.nicht mangelBehebbarNach84))

/-- **§ 562 Abs 1 Satz 3:** Zur Anbringung der Einwendungen ist eine Frist von vier Wochen zu bestimmen: Das Ende dieser Frist von vier Wochen (28 Tage) ab Zustellung des Auftrags (`Bevollmaechtigte34.tagesfristEnde`); die Zustellung selbst regelt § 564. Dieselbe Frist gilt für den Auftrag nach § 567 (`einwendungsfristEnde567`).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p562/abs1/satz3 -/
def einwendungsfristEnde562 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 28) zustellung

/-- **§ 564 Satz 1 und 2:** Der über die Aufkündigung vom Gericht an den Gegner nach § 562 erlassene Auftrag ist dem Gegner unter Mitteilung eines Exemplares des Schriftsatzes oder einer Protokollsabschrift nach den für die Zustellung von Klagen maßgebenden Vorschriften unverzüglich zuzustellen: `besteht` (Zustellung geboten), wenn der Auftrag erlassen ist; sonst ‚nicht geregelt‘.
    * @key p564/t1/satz1
    * @key p564/t1/satz2 -/
def zustellungDesAuftrags564 (auftragErlassen : Bool) : Ausgang :=
  if auftragErlassen then .besteht else .nichtGeregelt

/-- Wird bloß der Schriftsatz über die gerichtliche Aufkündigung, nicht aber der gerichtliche Auftrag (Beschluss) zugestellt, kann die Frist zur Erhebung der Einwendungen nicht in Gang gesetzt werden; die Zustellung des Beschlusses ist nachzuholen (OGH RS0044870): `ausgeschlossen` ist der Fristbeginn, solange der Beschluss nicht zugestellt ist; sonst ‚nicht geregelt‘.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 562 und § 564. -/
def fristbeginnDerEinwendungen564 (beschlussZugestellt : Bool) : Ausgang :=
  if beschlussZugestellt then .nichtGeregelt else .ausgeschlossen

/-! ## Wirksamkeit bei verspäteter Zustellung (§ 563) -/

/-- Die Lesart des Beginns der Kündigungsfrist: Der Beginn ist der Tag nach dem letzten Tag der rechtzeitigen Zustellung (`letzterZustelltag560`); ein Fristbeginn am letzten Zustelltag selbst widerspräche dem ‚spätestens‘ des § 560 (siehe Annahmen im Modulkopf). -/
def fristbeginn563 (v : Vertrag560) (termin : Datum) : Ende :=
  match letzterZustelltag560 v termin with
  | .am t => .am (t + 1)
  | .offen a b => Ende.aus (a + 1) (b + 1)

/-- Ob die Aufkündigung vor Beginn der Kündigungsfrist bei Gericht angebracht wird: `ja` (vor dem frühesten Beginn), `nein` (ab dem spätesten Beginn), sonst `offen`.
    * Keine eigene Stelle: Prüfung zu § 563 Abs 1. -/
def vorFristbeginnAngebracht563 (v : Vertrag560) (termin : Datum) (anbringung : Tag) : Wertung :=
  match fristbeginn563 v termin with
  | .am b => Wertung.ofBool (anbringung < b)
  | .offen a b => if anbringung < a then .ja else if b ≤ anbringung then .nein else .offen

/-- **§ 563 Abs 1 Satz 1 und 2:** Eine gerichtliche Aufkündigung muss vor Beginn der Kündigungsfrist bei Gericht angebracht werden; nach Fristbeginn angebrachte Aufkündigungen sind von Amts wegen durch Beschluss zurückzuweisen: `besteht` (Zurückweisung geboten), wenn sie feststehend nach Fristbeginn angebracht ist; ‚nicht geregelt‘, wenn vor Fristbeginn; `offen`, wenn offen. Die verspätete Anbringung ist auch ohne Zurückweisung wahrnehmbar, wenn über rechtzeitige Einwendungen das Verfahren nach §§ 571 f eingeleitet wurde (OGH RS0044794), nicht mehr aber nach Erlassung eines Übernahmsauftrags (RS0110246; siehe `Bestandverfahren568`).
    * @key p563/abs1/satz1
    * @key p563/abs1/satz2 -/
def zurueckweisungNachFristbeginn563 (v : Vertrag560) (termin : Datum) (anbringung : Tag) : Ausgang :=
  folgeWenn (Wertung.nicht (vorFristbeginnAngebracht563 v termin anbringung))

/-- **§ 563 Abs 1 Satz 3:** Vor Fristbeginn angebrachte Aufkündigungen sind dem Gegner auch dann zuzustellen, wenn die Zustellung nicht mehr vor Beginn der Kündigungsfrist bewirkt werden kann: `besteht` (die Zustellung ist geboten), wenn die Aufkündigung vor Fristbeginn angebracht wurde (`ja`), unabhängig davon, ob die Zustellung noch rechtzeitig ist (`_zustellungNochVorFristbeginnMoeglich` ist unerheblich, Satz `zustellung563_unerheblich`); ‚nicht geregelt‘ bei `nein`; `offen` bei `offen`.
    * @key p563/abs1/satz3 -/
def zustellungVorFristbeginnAngebrachter563 (vorFristbeginnAngebracht : Wertung) (_zustellungNochVorFristbeginnMoeglich : Bool) : Ausgang :=
  folgeWenn vorFristbeginnAngebracht

/-- Die Wirkung der Aufkündigung (§ 563 Abs 2): wirksam für den genannten Kündigungstermin oder wirksam für den ersten späteren Kündigungstermin, für den die Frist zum Zeitpunkt der Zustellung noch offen war. -/
inductive Wirkung563 where
  | fuerGenanntenTermin
  | fuerErstenSpaeterenTermin (termin : Datum)
  deriving DecidableEq, Repr

/-- **§ 563 Abs 2 Satz 1:** Eine gerichtliche Aufkündigung ist für den genannten Kündigungstermin wirksam, wenn sie dem Gegner vor Beginn der Kündigungsfrist zugestellt wird oder wenn der Gegner bei verspäteter Zustellung gegen sie keine Einwendungen erhebt oder die Verspätung nicht rügt: `besteht`, wenn die Zustellung rechtzeitig ist (`ja`) oder der Gegner bei verspäteter Zustellung keine Einwendungen erhebt oder die Verspätung nicht rügt; ‚nicht geregelt‘ (dann gilt Satz 2), wenn die Zustellung verspätet ist und der Gegner Einwendungen erhebt und die Verspätung rügt; `offen` bei offener Rechtzeitigkeit.
    * @key p563/abs2/satz1 -/
def wirksamFuerGenanntenTermin563 (zustellungVorFristbeginn : Wertung) (gegnerErhebtEinwendungen gegnerRuegtVerspaetung : Bool) : Ausgang :=
  match zustellungVorFristbeginn with
  | .ja => .besteht
  | .nein => if !gegnerErhebtEinwendungen || !gegnerRuegtVerspaetung then .besteht else .nichtGeregelt
  | .offen => if !gegnerErhebtEinwendungen || !gegnerRuegtVerspaetung then .besteht else .offen

/-- Die Kündigungstermine der Vertragsart, die nach dem Tag `d` liegen (aufsteigend), innerhalb der folgenden 24 Monatsenden (ab dem Ende des Monats von `d`): alle Kündigungstermine des § 560 Abs 1 Z 2 sind Monatsenden (30. November, 31. März, 30. Juni, 31. Dezember, 30. September, der letzte Tag eines Monats), und innerhalb von zwei Jahren kommt jeder Termin jeder Vertragsart vor. `d` muss kein Kündigungstermin sein (Aufkündigung zu einem falschen Termin, OGH RS0131166).
    * Keine Stelle des Gesetzes; Baustein für § 563 Abs 2 Satz 2. -/
def spaetereKuendigungstermine563 (v : Vertrag560) (d : Datum) : List Datum :=
  ((List.range 24).map fun i =>
      let gm := d.jahr * 12 + (d.monat - 1) + i
      let j := gm / 12
      let m := gm % 12 + 1
      (⟨j, m, tageImMonat j m⟩ : Datum)).filter
    fun t => d.toTag < t.toTag && istKuendigungstermin560 v t

/-- Aus den Terminen der Liste der erste, für den die Zustellung rechtzeitig (`ja`) ist; `none`, wenn für einen früheren Termin der Liste die Rechtzeitigkeit offen ist oder kein Termin passt.
    * Keine eigene Stelle: Teil von § 563 Abs 2 Satz 2. -/
def ersterRechtzeitigerTermin563 (v : Vertrag560) (zustellung : Tag) : List Datum → Option Datum
  | [] => none
  | t :: rest =>
      match zustellungRechtzeitig560 v t zustellung with
      | .ja => some t
      | .nein => ersterRechtzeitigerTermin563 v zustellung rest
      | .offen => none

/-- **§ 563 Abs 2 Satz 2:** Rügt der Gegner die Verspätung, ist die Aufkündigung für den ersten späteren Kündigungstermin wirksam, für den die Frist zum Zeitpunkt ihrer Zustellung noch offen war: Aus den Kündigungsterminen der Vertragsart nach dem genannten Termin (`spaetereKuendigungstermine563`, aufsteigend, keine Eingabeliste) der erste, für den die Zustellung rechtzeitig (`ja`) ist; `none`, wenn für einen früheren Termin die Rechtzeitigkeit offen ist oder kein Termin der folgenden zwei Jahre passt. Auch wenn der Aufkündigende zunächst einen falschen Termin wählte (der genannte Termin ist dann kein Kündigungstermin der Vertragsart) und im Verfahren über die Einwendungen den richtigen nennt, solange die Frist noch offen ist, gilt dies (OGH RS0131166).
    * @key p563/abs2/satz2 -/
def ersterSpaeterTermin563 (v : Vertrag560) (genannterTermin : Datum) (zustellung : Tag) : Option Datum :=
  ersterRechtzeitigerTermin563 v zustellung (spaetereKuendigungstermine563 v genannterTermin)

/-! ## Auftrag zur Übergabe oder Übernahme des Bestandgegenstandes (§ 567) -/

/-- **§ 567 Abs 1 Satz 1 (Antrag):** Bei Bestandverträgen, die ohne vorhergegangene Aufkündigung nach Ablauf einer bestimmten Zeit erlöschen, kann jede Partei noch vor Ablauf der Bestandzeit eine gerichtliche Verfügung beantragen, die dem Gegner aufträgt, den Bestandgegenstand zur bestimmten Zeit bei sonstiger Exekution zu übergeben oder zu übernehmen, oder dagegen binnen vier Wochen Einwendungen bei Gericht anzubringen: `besteht` (die Befugnis), wenn der Vertrag von bestimmter Dauer ist und durch bloßen Zeitablauf erlischt (`ja`; OGH RS0044885: beide Voraussetzungen) und der Antrag spätestens am letzten Tag der Bestandzeit gestellt wird; ‚nicht geregelt‘ bei `nein` oder bei einem Antrag nach Ablauf (der Text sagt dazu nichts); `offen` bei `offen`.
    * @key p567/abs1 -/
def antragAufUebergabeauftrag567 (befristetUndErloeschtDurchZeitablauf : Wertung) (bestandzeitEnde : Datum) (antrag : Tag) : Ausgang :=
  if bestandzeitEnde.toTag < antrag then .nichtGeregelt else folgeWenn befristetUndErloeschtDurchZeitablauf

/-- **§ 567 Abs 1 Satz 1 (Einwendungsfrist):** Das Ende der Frist von vier Wochen (28 Tage) ab Zustellung des Auftrags, binnen der Einwendungen bei Gericht anzubringen sind (`Bevollmaechtigte34.tagesfristEnde`).
    * @key p567/abs1 -/
def einwendungsfristEnde567 (k : Fristkalender) (zustellung : Tag) : Tag :=
  einwendungsfristEnde562 k zustellung

/-- Der Beginn der letzten sechs Monate der Bestandzeit (§ 567 Abs 2), als Tag nach dem rückgerechneten Datum, in beiden Lesarten der Rückrechnung (`Rueckrechnung560`); weichen sie voneinander ab, ist der Beginn `offen` zwischen beiden. Die Wahl des Tages nach dem rückgerechneten Datum ist eine Annahme (siehe Modulkopf).
    * Keine eigene Stelle: Baustein zu § 567 Abs 2. -/
def antragsbeginn567 (bestandzeitEnde : Datum) : Ende :=
  Ende.aus ((monateVorTermin560 .zahlgleich bestandzeitEnde 6).toTag + 1) ((monateVorTermin560 .monatsende bestandzeitEnde 6).toTag + 1)

/-- **§ 567 Abs 2:** Wenn das Bestandverhältnis für mehr als sechs Monate eingegangen ist, kann der Antrag nur in den letzten sechs Monaten gestellt werden: ‚nur‘ nennt eine notwendige Bedingung: `ausgeschlossen`, wenn der Antrag vor Beginn der letzten sechs Monate gestellt wird; ab dem Beginn ‚nicht geregelt‘ (die Zulässigkeit folgt aus Abs 1); `offen`, wenn der Beginn offen ist; ‚nicht geregelt‘, wenn das Bestandverhältnis nicht für mehr als sechs Monate eingegangen ist.
    * @key p567/abs2 -/
def antragszeitraum567 (fuerMehrAlsSechsMonate : Bool) (bestandzeitEnde : Datum) (antrag : Tag) : Ausgang :=
  if !fuerMehrAlsSechsMonate then .nichtGeregelt
  else match antragsbeginn567 bestandzeitEnde with
    | .am b => notwendigeBedingung (Wertung.ofBool (b ≤ antrag))
    | .offen a b => notwendigeBedingung (if b ≤ antrag then .ja else if antrag < a then .nein else .offen)

/-- **§ 567 Abs 3 Satz 1 und 2:** Die Bestimmung des § 564 ist auch auf die Zustellung solcher Anträge anzuwenden: `besteht` (die Zustellung nach § 564 gilt), wenn der Auftrag erlassen ist; sonst ‚nicht geregelt‘.
    * @key p567/abs3/satz1
    * @key p567/abs3/satz2 -/
def zustellungDesUebergabeauftrags567 (auftragErlassen : Bool) : Ausgang :=
  zustellungDesAuftrags564 auftragErlassen

/-! ## Sätze -/

theorem kuendigungsfristen560_beispiele :
    kuendigungsfristMonate560 .forstwirtschaftlichePacht = 12 ∧
    kuendigungsfristMonate560 .landwirtschaftlichOderGaertnerischePacht = 6 ∧
    kuendigungsfristMonate560 .anderePacht = 6 ∧
    kuendigungsfristMonate560 (.wohnungsmiete true) = 1 ∧ kuendigungsfristMonate560 (.wohnungsmiete false) = 3 ∧
    kuendigungsfristMonate560 .andereMiete = 3 := by decide

/-- Die Termine je Vertragsart nach § 560 Abs 1 Z 2 lit a bis e (Jahr 2026). -/
theorem kuendigungstermine560_beispiele :
    istKuendigungstermin560 .forstwirtschaftlichePacht ⟨2026, 11, 30⟩ = true ∧
    istKuendigungstermin560 .forstwirtschaftlichePacht ⟨2026, 3, 31⟩ = false ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 3, 31⟩ = true ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 11, 30⟩ = true ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 6, 30⟩ = false ∧
    istKuendigungstermin560 .anderePacht ⟨2026, 6, 30⟩ = true ∧ istKuendigungstermin560 .anderePacht ⟨2026, 12, 31⟩ = true ∧
    istKuendigungstermin560 .anderePacht ⟨2026, 3, 31⟩ = false ∧
    istKuendigungstermin560 (.wohnungsmiete true) ⟨2026, 2, 28⟩ = true ∧ istKuendigungstermin560 (.wohnungsmiete true) ⟨2026, 2, 27⟩ = false ∧
    istKuendigungstermin560 (.wohnungsmiete false) ⟨2028, 2, 29⟩ = true ∧ istKuendigungstermin560 (.wohnungsmiete false) ⟨2028, 2, 28⟩ = false ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 3, 31⟩ = true ∧ istKuendigungstermin560 .andereMiete ⟨2026, 6, 30⟩ = true ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 9, 30⟩ = true ∧ istKuendigungstermin560 .andereMiete ⟨2026, 12, 31⟩ = true ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 11, 30⟩ = false ∧
    istKuendigungstermin560 .forstwirtschaftlichePacht ⟨2026, 11, 29⟩ = false ∧
    istKuendigungstermin560 .forstwirtschaftlichePacht ⟨2026, 10, 30⟩ = false ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 3, 30⟩ = false ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 5, 31⟩ = false ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 11, 29⟩ = false ∧
    istKuendigungstermin560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 10, 30⟩ = false ∧
    istKuendigungstermin560 .anderePacht ⟨2026, 6, 29⟩ = false ∧ istKuendigungstermin560 .anderePacht ⟨2026, 7, 30⟩ = false ∧
    istKuendigungstermin560 .anderePacht ⟨2026, 12, 30⟩ = false ∧ istKuendigungstermin560 .anderePacht ⟨2026, 5, 31⟩ = false ∧
    istKuendigungstermin560 (.wohnungsmiete true) ⟨2026, 1, 31⟩ = true ∧ istKuendigungstermin560 (.wohnungsmiete true) ⟨2026, 12, 31⟩ = true ∧
    istKuendigungstermin560 (.wohnungsmiete true) ⟨2026, 11, 30⟩ = true ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 3, 30⟩ = false ∧ istKuendigungstermin560 .andereMiete ⟨2026, 5, 31⟩ = false ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 6, 29⟩ = false ∧ istKuendigungstermin560 .andereMiete ⟨2026, 7, 30⟩ = false ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 9, 29⟩ = false ∧ istKuendigungstermin560 .andereMiete ⟨2026, 8, 30⟩ = false ∧
    istKuendigungstermin560 .andereMiete ⟨2026, 12, 30⟩ = false ∧ istKuendigungstermin560 .andereMiete ⟨2026, 10, 31⟩ = false := by decide

theorem termin560_folgen :
    kuendigungstermin560 .andereMiete ⟨2026, 3, 31⟩ false = .nichtGeregelt ∧
    kuendigungstermin560 .andereMiete ⟨2026, 4, 30⟩ false = .ausgeschlossen ∧
    kuendigungstermin560 .andereMiete ⟨2026, 4, 30⟩ true = .nichtGeregelt ∧
    aufkuendigungNachUebereinkommen560 true .nein false = .offen ∧
    aufkuendigungNachUebereinkommen560 true .nein true = .nichtGeregelt ∧
    aufkuendigungNachUebereinkommen560 true .ja false = .nichtGeregelt ∧
    aufkuendigungNachUebereinkommen560 true .offen false = .offen ∧
    aufkuendigungNachUebereinkommen560 false .nein false = .nichtGeregelt ∧
    aufkuendigungsvorschriften560 .ja .ja = .besteht ∧ aufkuendigungsvorschriften560 .nein .ja = .nichtGeregelt ∧
    aufkuendigungsvorschriften560 .ja .nein = .nichtGeregelt ∧ aufkuendigungsvorschriften560 .ja .offen = .offen := by decide

/-- Die Rückwärtsfrist: Bei einem Termin am 31. 12. 2026 und sechs Monaten rechnen beide Lesarten den 30. 6. 2026 (die Zahl gleich, der letzte Tag des Juni); bei einem Termin am 30. 6. 2026 rechnet ‚zahlgleich‘ den 30. 12. 2025, ‚Monatsende‘ den 31. 12. 2025, die Frist ist `offen`; zum Zustellungstag am 30. 12. 2025 ist die Rechtzeitigkeit `ja`, am 31. 12. 2025 `offen`, am 1. 1. 2026 `nein`. Bei einem Termin am 31. 3. 2026 und einem Monat (Wohnung) endet die Zustellung nach ‚zahlgleich‘ am 28. 2. 2026, nach ‚Monatsende‘ am 28. 2. 2026: gleich. Die Rückrechnung geht ohne Rücksicht auf Sonn- und Feiertage (der 28. 2. 2026 ist ein Samstag, es rückt nichts). -/
theorem rueckwaertsfrist560_beispiele :
    letzterZustelltag560 .anderePacht ⟨2026, 12, 31⟩ = .am (tagNr 2026 6 30) ∧
    letzterZustelltag560 .anderePacht ⟨2026, 6, 30⟩ = .offen (tagNr 2025 12 30) (tagNr 2025 12 31) ∧
    zustellungRechtzeitig560 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2025 12 30) = .ja ∧
    zustellungRechtzeitig560 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2025 12 31) = .offen ∧
    zustellungRechtzeitig560 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2026 1 1) = .nein ∧
    letzterZustelltag560 (.wohnungsmiete true) ⟨2026, 3, 31⟩ = .am (tagNr 2026 2 28) ∧
    letzterZustelltag560 .forstwirtschaftlichePacht ⟨2026, 11, 30⟩ = .am (tagNr 2025 11 30) ∧
    letzterZustelltag560 .landwirtschaftlichOderGaertnerischePacht ⟨2026, 3, 31⟩ = .am (tagNr 2025 9 30) ∧
    letzterZustelltag560 (.wohnungsmiete false) ⟨2026, 3, 31⟩ = .am (tagNr 2025 12 31) ∧
    letzterZustelltag560 .andereMiete ⟨2026, 9, 30⟩ = .am (tagNr 2026 6 30) := by decide

theorem abs2_560_beispiele :
    massgebendeVertragsart560 false .anderePacht .nein .nein = some .anderePacht ∧
    massgebendeVertragsart560 true .anderePacht .nein .nein = some .anderePacht ∧
    massgebendeVertragsart560 true .anderePacht .ja .nein = some .forstwirtschaftlichePacht ∧
    massgebendeVertragsart560 true .anderePacht .nein .ja = some .forstwirtschaftlichePacht ∧
    massgebendeVertragsart560 true .anderePacht .offen .nein = none ∧
    massgebendeVertragsart560 true .anderePacht .offen .ja = some .forstwirtschaftlichePacht ∧
    massgebendeVertragsart560 false .anderePacht .ja .ja = some .anderePacht := by decide

theorem aufkuendigung561_562_beispiele :
    gerichtlicheAufkuendigung561 true false = .besteht ∧ gerichtlicheAufkuendigung561 false true = .besteht ∧
    gerichtlicheAufkuendigung561 false false = .nichtGeregelt ∧
    inVollzugSetzen561 true true = .besteht ∧ inVollzugSetzen561 false true = .nichtGeregelt ∧
    inVollzugSetzen561 true false = .nichtGeregelt ∧
    sanierungDerAktivlegitimation561 true false = .ausgeschlossen ∧ sanierungDerAktivlegitimation561 true true = .nichtGeregelt ∧
    sanierungDerAktivlegitimation561 false false = .nichtGeregelt ∧
    formDerAufkuendigung562 .schriftsatz = .besteht ∧ formDerAufkuendigung562 .muendlich = .besteht ∧
    formDerAufkuendigung562 .andere = .nichtGeregelt ∧
    inhaltDerAufkuendigung562 aufkuendigungsinhaltMuster = .nichtGeregelt ∧
    inhaltDerAufkuendigung562 { aufkuendigungsinhaltMuster with bestandgegenstandBezeichnet := .nein } = .ausgeschlossen ∧
    inhaltDerAufkuendigung562 { aufkuendigungsinhaltMuster with zeitpunktDerEndigungAngegeben := .nein } = .ausgeschlossen ∧
    inhaltDerAufkuendigung562 { aufkuendigungsinhaltMuster with antragAufUebergabeOderUebernahmeOderEinwendungen := .nein } = .ausgeschlossen ∧
    inhaltDerAufkuendigung562 { aufkuendigungsinhaltMuster with zeitpunktDerEndigungAngegeben := .offen } = .offen ∧
    inhaltDerAufkuendigung562 { aufkuendigungsinhaltMuster with zeitpunktDerEndigungAngegeben := .offen, bestandgegenstandBezeichnet := .nein } = .ausgeschlossen := by decide

theorem zurueckweisung562_beispiele :
    zurueckweisungDerAufkuendigung562 .nein .ja .nein = .besteht ∧
    zurueckweisungDerAufkuendigung562 .ja .nein .nein = .besteht ∧
    zurueckweisungDerAufkuendigung562 .nein .ja .ja = .nichtGeregelt ∧
    zurueckweisungDerAufkuendigung562 .ja .ja .nein = .nichtGeregelt ∧
    zurueckweisungDerAufkuendigung562 .nein .ja .offen = .offen ∧
    zurueckweisungDerAufkuendigung562 .offen .ja .nein = .offen ∧
    zurueckweisungDerAufkuendigung562 .offen .nein .nein = .besteht ∧
    zustellungDesAuftrags564 true = .besteht ∧ zustellungDesAuftrags564 false = .nichtGeregelt ∧
    fristbeginnDerEinwendungen564 false = .ausgeschlossen ∧ fristbeginnDerEinwendungen564 true = .nichtGeregelt := by decide

/-- § 563: Bei einem Termin am 31. 12. 2026 (andere Pacht, sechs Monate) ist der letzte Zustelltag der 30. 6. 2026; der Fristbeginn ist der 1. 7. 2026. Am 30. 6. angebracht ist vor Fristbeginn, am 1. 7. nicht mehr. -/
theorem fristbeginn563_beispiele :
    fristbeginn563 .anderePacht ⟨2026, 12, 31⟩ = .am (tagNr 2026 7 1) ∧
    vorFristbeginnAngebracht563 .anderePacht ⟨2026, 12, 31⟩ (tagNr 2026 6 30) = .ja ∧
    vorFristbeginnAngebracht563 .anderePacht ⟨2026, 12, 31⟩ (tagNr 2026 7 1) = .nein ∧
    zurueckweisungNachFristbeginn563 .anderePacht ⟨2026, 12, 31⟩ (tagNr 2026 6 30) = .nichtGeregelt ∧
    zurueckweisungNachFristbeginn563 .anderePacht ⟨2026, 12, 31⟩ (tagNr 2026 7 1) = .besteht ∧
    vorFristbeginnAngebracht563 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2025 12 30) = .ja ∧
    vorFristbeginnAngebracht563 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2025 12 31) = .offen ∧
    vorFristbeginnAngebracht563 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2026 1 1) = .nein ∧
    zurueckweisungNachFristbeginn563 .anderePacht ⟨2026, 6, 30⟩ (tagNr 2025 12 31) = .offen := by decide

theorem zustellung563_unerheblich (v : Wertung) :
    zustellungVorFristbeginnAngebrachter563 v true = zustellungVorFristbeginnAngebrachter563 v false := rfl

theorem zustellung563_folgen :
    zustellungVorFristbeginnAngebrachter563 .ja false = .besteht ∧ zustellungVorFristbeginnAngebrachter563 .nein true = .nichtGeregelt ∧
    zustellungVorFristbeginnAngebrachter563 .offen true = .offen ∧
    wirksamFuerGenanntenTermin563 .ja true true = .besteht ∧
    wirksamFuerGenanntenTermin563 .nein false true = .besteht ∧
    wirksamFuerGenanntenTermin563 .nein true false = .besteht ∧
    wirksamFuerGenanntenTermin563 .nein true true = .nichtGeregelt ∧
    wirksamFuerGenanntenTermin563 .offen true true = .offen ∧
    wirksamFuerGenanntenTermin563 .offen false true = .besteht := by decide

/-- § 563 Abs 2 Satz 2: Die späteren Kündigungstermine folgen aus der Vertragsart (andere Miete: 30. 6., 30. 9., 31. 12., 31. 3.; Forstpacht: nur der 30. 11. des nächsten Jahres innerhalb der zwei Jahre; Wohnungsmiete: jedes Monatsende; nur Termine nach dem genannten Tag, auch wenn der genannte Tag kein Termin ist). Bei Zustellung am 15. 3. 2026 einer Aufkündigung zum 31. 3. 2026 (andere Miete, drei Monate) ist die Frist für diesen Termin versäumt (letzter Zustelltag wäre der 30. 12. 2025 oder 31. 12. 2025); der erste spätere Termin, für den sie noch offen war, ist der 30. 6. 2026 (letzter Zustelltag 30. 3. 2026). Bei Zustellung am 31. 3. 2026 ist die Rechtzeitigkeit für den 30. 6. 2026 offen (die Zahlen der beiden Lesarten des Fristbeginns unterscheiden sich), das Ergebnis `none`. Bei Zustellung am 30. 12. 2026 für den 30. 9. 2026 ist der 31. 12. 2026 zu spät und der 31. 3. 2027 rechtzeitig. Der genannte Termin selbst gehört nicht zu den späteren. -/
theorem spaeterer_termin563_beispiele :
    spaetereKuendigungstermine563 .andereMiete ⟨2026, 3, 31⟩ =
      [⟨2026, 6, 30⟩, ⟨2026, 9, 30⟩, ⟨2026, 12, 31⟩, ⟨2027, 3, 31⟩, ⟨2027, 6, 30⟩, ⟨2027, 9, 30⟩, ⟨2027, 12, 31⟩] ∧
    spaetereKuendigungstermine563 .andereMiete ⟨2026, 3, 15⟩ ≠ [] ∧
    (spaetereKuendigungstermine563 .andereMiete ⟨2026, 3, 15⟩).head? = some ⟨2026, 3, 31⟩ ∧
    spaetereKuendigungstermine563 .forstwirtschaftlichePacht ⟨2026, 11, 30⟩ = [⟨2027, 11, 30⟩] ∧
    (spaetereKuendigungstermine563 (.wohnungsmiete true) ⟨2026, 1, 31⟩).take 3 = [⟨2026, 2, 28⟩, ⟨2026, 3, 31⟩, ⟨2026, 4, 30⟩] ∧
    (spaetereKuendigungstermine563 (.wohnungsmiete true) ⟨2026, 3, 31⟩).length = 23 ∧
    (spaetereKuendigungstermine563 (.wohnungsmiete true) ⟨2026, 3, 31⟩).getLast? = some ⟨2028, 2, 29⟩ ∧
    ersterSpaeterTermin563 .andereMiete ⟨2026, 3, 31⟩ (tagNr 2026 3 15) = some ⟨2026, 6, 30⟩ ∧
    ersterSpaeterTermin563 .andereMiete ⟨2026, 3, 15⟩ (tagNr 2026 3 15) = some ⟨2026, 6, 30⟩ ∧
    zustellungRechtzeitig560 .andereMiete ⟨2026, 6, 30⟩ (tagNr 2026 3 31) = .offen ∧
    ersterSpaeterTermin563 .andereMiete ⟨2026, 3, 31⟩ (tagNr 2026 3 31) = none ∧
    ersterSpaeterTermin563 .andereMiete ⟨2026, 9, 30⟩ (tagNr 2026 12 30) = some ⟨2027, 3, 31⟩ ∧
    ersterRechtzeitigerTermin563 .andereMiete (tagNr 2026 3 15) [] = none := by decide

/-- § 563 Abs 2 Satz 2: Jeder spätere Kündigungstermin ist ein Kündigungstermin der Vertragsart (`istKuendigungstermin560`) und liegt nach dem genannten Tag; die Liste kommt nicht vom Aufrufer, sondern aus den Terminregeln des § 560. -/
theorem spaetere_termine563_sind_termine (v : Vertrag560) (d t : Datum) (h : t ∈ spaetereKuendigungstermine563 v d) :
    istKuendigungstermin560 v t = true ∧ d.toTag < t.toTag := by
  unfold spaetereKuendigungstermine563 at h
  simp only [List.mem_filter, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.2.2, h.2.1⟩

/-- § 567: Der Antrag am letzten Tag der Bestandzeit ist noch vor Ablauf, danach ist nichts geregelt; ‚nur in den letzten sechs Monaten‘: Bei Bestandzeitende am 31. 12. 2026 beginnen die letzten sechs Monate am 1. 7. 2026 (beide Lesarten); der 30. 6. ist ausgeschlossen, der 1. 7. nicht. Bei Ende am 30. 6. 2026 ist der Beginn `offen` zwischen 31. 12. 2025 (zahlgleich 30. 12. + 1) und 1. 1. 2026 (Monatsende 31. 12. + 1). -/
theorem uebergabeauftrag567_beispiele :
    antragAufUebergabeauftrag567 .ja ⟨2026, 12, 31⟩ (tagNr 2026 12 31) = .besteht ∧
    antragAufUebergabeauftrag567 .ja ⟨2026, 12, 31⟩ (tagNr 2027 1 1) = .nichtGeregelt ∧
    antragAufUebergabeauftrag567 .nein ⟨2026, 12, 31⟩ (tagNr 2026 12 1) = .nichtGeregelt ∧
    antragAufUebergabeauftrag567 .offen ⟨2026, 12, 31⟩ (tagNr 2026 12 1) = .offen ∧
    einwendungsfristEnde562 kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 29 ∧
    einwendungsfristEnde567 kalender2026 (tagNr 2026 11 27) = tagNr 2026 12 28 ∧
    einwendungsfristEnde567 kalender2026 (tagNr 2026 11 30) = tagNr 2026 12 28 ∧
    einwendungsfristEnde567 kalender2026 (tagNr 2026 12 1) = tagNr 2026 12 29 ∧
    antragsbeginn567 ⟨2026, 12, 31⟩ = .am (tagNr 2026 7 1) ∧
    antragsbeginn567 ⟨2026, 6, 30⟩ = .offen (tagNr 2025 12 31) (tagNr 2026 1 1) ∧
    antragszeitraum567 true ⟨2026, 12, 31⟩ (tagNr 2026 6 30) = .ausgeschlossen ∧
    antragszeitraum567 true ⟨2026, 12, 31⟩ (tagNr 2026 7 1) = .nichtGeregelt ∧
    antragszeitraum567 false ⟨2026, 12, 31⟩ (tagNr 2026 6 30) = .nichtGeregelt ∧
    antragszeitraum567 true ⟨2026, 6, 30⟩ (tagNr 2025 12 30) = .ausgeschlossen ∧
    antragszeitraum567 true ⟨2026, 6, 30⟩ (tagNr 2025 12 31) = .offen ∧
    antragszeitraum567 true ⟨2026, 6, 30⟩ (tagNr 2026 1 1) = .nichtGeregelt ∧
    zustellungDesUebergabeauftrags567 true = .besteht ∧ zustellungDesUebergabeauftrags567 false = .nichtGeregelt := by decide

end AustrianLawLean.ZPO.Aufkuendigung560