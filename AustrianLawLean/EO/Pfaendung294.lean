import AustrianLawLean.EO.Kontenschutz292i
import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Vermoegensverzeichnis47
import AustrianLawLean.EO.Verwahrung258
import AustrianLawLean.ZPO.Zustellungsbevollmaechtigter
import AustrianLawLean.AbgEO.Forderungen

/-!
# Pfändung von Geldforderungen, Anfrage beim Dachverband, öffentliche Drittschuldner, Handpfand (§§ 294, 295, 296, 297, 298 EO)

Was das Gericht bei Bewilligung der Forderungsexekution anordnet und wie das Zahlungsverbot zuzustellen ist, was der Verwalter mitteilt, wann die Pfändung bewirkt ist und wann ein Konzernunternehmen weiterleiten darf, welche Behelfe der Drittschuldner hat (§ 294); wann das Gericht den Dachverband der Sozialversicherungsträger nach dem Drittschuldner fragt und wann neuerlich, wer Auskunft gibt und wann ein Vermögensverzeichnis aufzunehmen ist (§ 295); wann eine solche Exekution nach einer Fahrnisexekution bewilligt werden darf (§ 296); an wen das Zahlungsverbot bei einer juristischen Person des öffentlichen Rechts geht (§ 297); wann ein Handpfand in Verwahrung zu nehmen ist (§ 298). Die gemeinsamen Typen für Drittschuldner und Zahlungsverbot (`Drittschuldner294`, `Empfaenger294`, `Zugang294`) legt dieses Modul an. Es verwendet `Kontenschutz292i.abgelaufen292i` für die Wartezeiten, `Forderungen289.bezug289` und `Forderungen289.beschraenkt290a`, die Zustellung von Klagen aus `ZPO.Zustellungsbevollmaechtigter`, `Einstellung39.antrag39`, `Vermoegensverzeichnis47.z2_47`, `Verwahrung258.verwahrung259` und `AbgEO.Forderungen.gepfaendetAm`.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 294 (`NOR40233800`), § 295 (`NOR40233801`), § 296 (`NOR40233803`), § 297 (`NOR40233802`), § 298 (`NOR40234160`).

Zitierte Normen außerhalb der Fassung: EO § 39 Abs 2 (`NOR40237069`, in `Einstellung39`, über `Einstellung39.antrag39`), § 47 Abs 1 Z 2 (`NOR40233559`, in `Vermoegensverzeichnis47`, über `Vermoegensverzeichnis47.z2_47`), § 259 (`NOR40237117`, in `Verwahrung258`, über `Verwahrung258.verwahrung259`), § 289 Abs 3 (`NOR40233790`, in `Forderungen289`, über `Forderungen289.bezug289`), § 290a (`NOR40234147`, in `Forderungen289`, über `Forderungen289.beschraenkt290a`), § 19 (`NOR40233533`, in `Exekutionspaket19`, nur im Docstring von `zustellungen295`); ZPO § 106 Abs 1 (`NOR40106058`, in `ZPO.Zustellungsbevollmaechtigter`); AbgEO § 65 Abs 3 (`NOR40218089`, in `AbgEO.Forderungen`, über `AbgEO.Forderungen.gepfaendetAm`); frühere Fassungen § 294a (`NOR40214650`), § 295 (`NOR12021242`), § 296 (`NOR12021243`), § 297 (`NOR12021244`), § 298 (`NOR12021245`), je am 1. Juni 2021 abgefragt.

Frühere Fassungen (Geltung nach RIS, abgefragt mit Stichtag 1. 6. 2021, Gliederung vor BGBl. I Nr. 86/2021): Die Anfrage beim Dachverband stand in § 294a (`NOR40214650`); sein Abs 2 ließ eine Wiederholung vor Ablauf eines Jahres nur bei Glaubhaftmachung zu. Der heutige § 297 stand wortgleich in § 295 (`NOR12021242`). § 296 (`NOR12021243`) regelte die Pfändung von Forderungen aus Papieren, § 297 (`NOR12021244`) bei Gericht erliegende Papiere; beides ist heute anderer Inhalt. § 298 lautete (`NOR12021245`) wie heute.

Zitate:
* **§ 294 EO:**
  * § 294 Abs 1 Satz 1: „Das Gericht hat bei Bewilligung der Exekution dem Drittschuldner zu verbieten, an den Verpflichteten zu bezahlen.“
  * § 294 Abs 1 Satz 2: „Zugleich hat das Gericht dem Verpflichteten selbst jede Verfügung über seine Forderung und über ein allfälliges für diese bestelltes Pfand sowie insbesondere die Einziehung der Forderung zu untersagen.“
  * § 294 Abs 1 Satz 3: „Ihm ist aufzutragen, bei beschränkt pfändbaren Geldforderungen unverzüglich dem Drittschuldner allfällige Unterhaltspflichten und das Einkommen der Unterhaltsberechtigten bekanntzugeben.“
  * § 294 Abs 1 Satz 4: „Sowohl dem Drittschuldner wie dem Verpflichteten ist hiebei mitzuteilen, dass der betreibende Gläubiger an der betreffenden Forderung ein Pfandrecht erworben hat.“
  * § 294 Abs 1 Satz 5: „Die Zustellung des Zahlungsverbotes ist nach den Vorschriften über die Zustellung von Klagen vorzunehmen.“
  * § 294 Abs 2 Satz 1: „Ist ein Verwalter bestellt, so obliegt es ihm, dem Drittschuldner und dem Verpflichteten die vom Gericht ausgesprochenen Verbote sowie den Auftrag und die Mitteilungen nach Abs. 1 hinsichtlich der von ihm ermittelten und genau zu bezeichnenden Forderungen mitzuteilen.“
  * § 294 Abs 2 Satz 2: „Er kann den Drittschuldner zur Abgabe einer Drittschuldnererklärung nach § 301 auffordern.“
  * § 294 Abs 2 Satz 3: „Der Verwalter hat das Gericht und den betreibenden Gläubiger von der von ihm vorgenommenen Pfändung der Forderungen zu verständigen.“
  * § 294 Abs 3 Satz 1: „Die Pfändung ist mit Zustellung des Zahlungsverbotes an den Drittschuldner als bewirkt anzusehen.“
  * § 294 Abs 3 Satz 2: „Wird das Zahlungsverbot einem Konzernunternehmen zugestellt, das nicht Schuldner der im Exekutionsantrag genannten Forderung ist und ist Schuldner dieser Forderung ein anderes Unternehmen im selben Konzern, so ist der Empfänger des Zahlungsverbots berechtigt, dieses und den Auftrag zur Drittschuldnererklärung auf Gefahr des betreibenden Gläubigers an das andere Konzernunternehmen weiterzuleiten.“
  * § 294 Abs 3 Satz 3: „Er hat den betreibenden Gläubiger von der Weiterleitung zu verständigen.“
  * § 294 Abs 4: „Der Drittschuldner kann das Zahlungsverbot mit Rekurs anfechten oder dem Exekutionsgericht anzeigen, dass die Exekutionsführung nach den darüber bestehenden Vorschriften unzulässig sei.“
* **§ 295 EO:**
  * § 295 Abs 1 Satz 1: „Das Exekutionsgericht hat den Dachverband der Sozialversicherungsträger um die Bekanntgabe zu ersuchen, ob nach den bei ihm gespeicherten Daten (§ 30c Abs. 1 Z 2 ASVG) der Verpflichtete in einer Rechtsbeziehung steht, aus der ihm Forderungen im Sinn des § 290a zustehen können, und bejahendenfalls mit wem, wenn der betreibende Gläubiger“
  * § 295 Abs 1 Z 1: „Forderungsexekution auf Arbeitseinkommen oder sonstige Bezüge, ohne einen Drittschuldner zu nennen, oder“
  * § 295 Abs 1 Z 2: „Forderungsexekution, ohne die zu pfändenden Forderungen zu nennen,“
  * § 295 Abs 1 Schlussteil Satz 1: „beantragt hat, im Exekutionsantrag das Geburtsdatum des Verpflichteten angegeben hat und die verpflichtete Partei eine natürliche Person ist.“
  * § 295 Abs 1 Schlussteil Satz 2: „Gibt der Dachverband der Sozialversicherungsträger einen oder mehrere mögliche Drittschuldner bekannt, so hat das Gericht mit den in § 294 vorgesehenen Zustellungen an den Verpflichteten und den Drittschuldner vorzugehen, wenn der Gläubiger nicht auf die Pfändung von Forderungen gegenüber einer von ihm genannten Person verzichtet hat.“
  * § 295 Abs 2: „Auf Antrag des betreibenden Gläubigers oder Ersuchen des Verwalters hat das Gericht, solange das Exekutionsverfahren weder eingestellt noch unter vollständiger Befriedigung des Gläubigers beendet wurde, eine neuerliche Auskunft vom Dachverband der Sozialversicherungsträger einzuholen, wenn seit der letzten Abfrage mehr als drei Monate vergangen sind oder glaubhaft gemacht wird, dass der Verpflichtete zwischenzeitig einen Bezug im Sinne des § 289 Abs. 3 erworben hat.“
  * § 295 Abs 3: „Die Meldebehörden haben Personen, die ihnen eine Ausfertigung eines Exekutionstitels oder eine Ablichtung hievon vorlegen, aus dem Melderegister Auskunft über das Geburtsdatum des im Exekutionstitel genannten Schuldners zu erteilen.“
  * § 295 Abs 4: „Liegen die Voraussetzungen des § 47 Abs. 1 Z 2 vor und ist kein Vollzugsversuch bei der Exekution auf bewegliche Sachen durchzuführen, so hat das Gericht mit dem Verpflichteten nach dessen ordnungsgemäßer Ladung ein Vermögensverzeichnis aufzunehmen.“
  * § 295 Abs 5 Satz 1: „Die Anfrage an den Dachverband der Sozialversicherungsträger und dessen Antwort sind mit automationsunterstützer Datenverarbeitung durchzuführen.“
  * § 295 Abs 5 Satz 2: „Die Sozialversicherungsträger und der Dachverband der Sozialversicherungsträger sind verpflichtet, die in Abs. 1 angeführten Informationen den Gerichten zu übermitteln.“
* **§ 296 EO:**
  * § 296: „Eine Exekution nach § 295 ist nach Bewilligung einer Exekution auf bewegliche Sachen nur dann zu bewilligen, wenn seit Bewilligung ein Jahr vergangen ist oder der betreibende Gläubiger glaubhaft macht, dass er erst nach seinem Antrag auf Exekution auf bewegliche Sachen erfahren hat, dass dem Verpflichteten Forderungen im Sinn des § 290a zustehen.“
* **§ 297 EO:**
  * § 297 Abs 1 Satz 1: „Wird auf eine Geldforderung Exekution geführt, die dem Verpflichteten gegen eine juristische Person des öffentlichen Rechts gebührt, so ist das Zahlungsverbot der Stelle, die zur Anweisung der betreffenden Zahlung berufen ist, und auf Antrag des betreibenden Gläubigers auch dem Organe (Kasse oder Rechnungsdepartement, Rechnungsabteilung), das zur Liquidierung der dem Verpflichteten gebührenden Zahlung berufen ist, zuzustellen.“
  * § 297 Abs 1 Satz 2: „Mit der Zustellung des Zahlungsverbotes an die anweisende Stelle ist die Pfändung als bewirkt anzusehen.“
  * § 297 Abs 1 Satz 3: „Die Angabe des zur Liquidierung berufenen Organes obliegt dem betreibenden Gläubiger.“
  * § 297 Abs 1 Satz 4: „Inwiefern dieses Organ infolge eines empfangenen Zahlungsverbotes die Auszahlung fälliger Beträge an den Verpflichteten vorläufig zurückzuhalten befugt ist, bestimmt sich nach den dafür bestehenden Vorschriften.“
  * § 297 Abs 2: „Ergibt sich aus den sonstigen Angaben im Exekutionsantrag, insbesondere über die Art der zu pfändenden Forderung, dass der Empfänger des Zahlungsverbots für diese Forderung nicht anweisende Stelle im Sinn des Abs. 1 ist, so hat er das Zahlungsverbot und den Auftrag zur Drittschuldnererklärung der anweisenden Stelle auf Gefahr des betreibenden Gläubigers weiterzuleiten, wenn er die anweisende Stelle kennt und beide Stellen zur selben juristischen Person des öffentlichen Rechts gehören.“
* **§ 298 EO:**
  * § 298 Satz 1: „Ein für die gepfändete Forderung bestelltes Handpfand ist auf Antrag des betreibenden Gläubigers in Verwahrung zu nehmen (§ 259).“
  * § 298 Satz 2: „Der Antrag auf Einleitung der Verwahrung kann mit dem Antrag auf Bewilligung der Forderungspfändung verbunden oder abgesondert nach Bewilligung der Pfändung beim Exekutionsgericht gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 294 (194 Treffer), § 295 (19 Treffer), § 296 (32 Treffer), § 297 (2 Treffer), § 298 (0 Treffer); zu §§ 294, 295 und 296 sind nur die ersten zehn gelesen. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: LG für ZRS Wien (RWZ0000222, RWZ0000223), OLG Innsbruck (RI0000059). Die Treffer zu §§ 295, 296 und 297 stammen überwiegend aus der Zeit vor dem 1. 7. 2021, als diese Nummern anderen Inhalt hatten (siehe ‚Frühere Fassungen‘). Rechtssätze im Wortlaut:
* § 294, OGH **RS0084550** (`ECLI:AT:OGH0002:1995:RS0084550`, 3Ob63/95; 9Ob139/04p; 9ObA8/15i; 1Ob97/26k; 2026-09-25): »Rückgriffsansprüche sind als bedingte Forderungen pfändbar.« Einordnung: Pfändbarkeit einer Art von Forderungen; was gepfändet wird, ist hier keine Eingabe: nicht modelliert.
* § 294, OGH **RS0000122** (`ECLI:AT:OGH0002:1960:RS0000122`, 3Ob516/59; 3Ob178/65; 3Ob150/66; 3Ob15/69; 3Ob29/74; 3Ob1042/95; 3Ob21/03i; 3Ob180/14p; 3Ob215/16p; 3Ob193/18f; 3Ob208/25x; 2026-01-27): »Bei der Bewilligung der Exekution ist der Exekutionstitel und die beantragte Exekutionsart zu prüfen. In die Prüfung der Frage, ob die begehrte Exekution auch zu einem Erfolg führen wird, insbesondere, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt, oder doch in einer die Exekutionsbeschränkung übersteigenden Höhe besteht, hat sich das zur Exekutionsbewilligung berufene Gericht nicht einzulassen.« Einordnung: **Ergänzung** zur Bewilligung (siehe Spannungen): `abweisungNach294` mit `Umstand294.bestandZweifelhaft`.
* § 294, OGH **RS0003874** (`ECLI:AT:OGH0002:1976:RS0003874`, 3Ob284/75; 7Ob675/76; 3Ob119/77; 3Ob536/81; 14ObA14/87; 3Ob65/89; 5Ob529/91; 6Ob4/93; 2Ob509/96; 8Ob54/99w; 7Ob278/99d; 8ObA40/01t; 6Ob89/03m; 7Ob153/14x; 7Ob102/18b; 3Ob122/25z; 2025-09-24): »Die Überweisung einer gepfändeten Forderung zur Einziehung bewirkt gem § 308 EO vor allem, daß grundsätzlich nur mehr der Überweisungsgläubiger berechtigt ist, die überwiesene Forderung gegen den Drittschuldner im Prozeßverfahren (SpR 220 alt, GlUNF 6448, SZ 15/210, JBl 1965,591 = EvBl 1965/223, SZ 27/271, SZ 39/177) oder im Exekutionsverfahren geltend zu machen.« Einordnung: Betrifft die Überweisung (§ 308), nicht dieses Modul: nicht modelliert.
* § 294, OGH **RS0004125** (`ECLI:AT:OGH0002:1976:RS0004125`, 3Ob129/76; 1Ob687/85; 2Ob142/07g; 3Ob3/18i; 7Ob74/25w; 2025-08-07): »§ 12 Abs 3 KO gilt auch bei Überweisung gepfändeter Geldforderungen, weil auch hier der Grundsatz gelten muss, dass jene Gläubiger, welche ein richterliche Pfandrecht 60 Tage vor Konkurseröffnung erworben haben, rechtlich nicht anders als die übrigen Konkursgläubiger gestellt sein sollen (ebenso SZ 32/126 ua); es hat in diesem Fall der Drittschuldner grundsätzlich an den Masseverwalter zu zahlen.« Einordnung: Insolvenzrecht (§ 12 KO, heute IO): nicht modelliert.
* § 294, OGH **RS0106937** (`ECLI:AT:OGH0002:1996:RS0106937`, 3Ob98/95; 7Nd514/97; 7Ob139/02w; 3Nc20/25h; 2025-06-24): »Die Erlassung eines Zahlungsverbotes gegen einen Drittschuldner, der im Ausland wohnhaft ist oder dort seinen Sitz hat, greift nicht in die fremde Territorialhoheit ein.« Einordnung: Mit RS0106938 **Ergänzung** (siehe Spannungen): `abweisungNach294` mit `Umstand294.drittschuldnerImAusland`.
* § 294, OGH **RS0129063** (`ECLI:AT:OGH0002:2013:RS0129063`, 3Ob136/13s; 7Ob143/20k; 7Ob122/22z; 7Ob208/22x; 7Ob50/23p; 7Ob15/25v; 2025-04-22): »Bei dem aus der Rechtsschutzversicherung resultierenden Anspruch handelt es sich um keinen nach § 294 EO pfändbaren Geldanspruch. Nur wenn der Versicherungsnehmer seinen Kostengläubiger bereits selbst befriedigt hat, verwandelt sich sein ursprünglicher Freistellungsanspruch in einen pfändbaren Kostenerstattungsanspruch gegen seinen Rechtsschutzversicherer.« Einordnung: Pfändbarkeit einer Art von Ansprüchen: nicht modelliert.
* § 294, OGH **RS0004099** (`ECLI:AT:OGH0002:1958:RS0004099`, 7Ob44/58; 7Ob77/62; 3Ob42/72; 7Ob65/78; 2Ob26/80; 2Ob60/80; 7Ob125/98b; 8Ob26/03m; 7Ob108/11z; 7Ob130/17v; 7Ob175/18p; 7Ob139/18v; 7Ob94/24k; 2024-08-28): »Der geschädigte Haftpflichtgläubiger muss, um die dem Versicherungsnehmer vom Versicherer geschuldete Leistung zu erlangen, den dem Versicherungsnehmer zustehenden Befreiungsanspruch auf Grund eines gegen ihn erwirkten Exekutionstitel pfänden und sich überweisen lassen; diese Pfändung wandelt ebenso wie die Konkurseröffnung den Befreiungsanspruch des Versicherungsnehmers in einen Leistungsanspruch um. Der dem Versicherungsnehmer gegen den Versicherer zustehende Anspruch ist ein Bestandteil des Vermögens des Gemeinschuldners, das der Exekution unterliegt und daher in die Konkursmasse fällt.« Einordnung: Pfändbarkeit des Befreiungsanspruchs (Versicherungsrecht): nicht modelliert.
* § 294, OGH **RS0000085** (`ECLI:AT:OGH0002:1955:RS0000085`, 1Ob454/55; 7Ob18/57 (7Ob202/57); 3Ob180/55; 3Ob29/74; 3Ob120/80; 3Ob58/82; 3Ob23/84; 3Ob53/88; 3Ob74/92; 3Ob63/95; 3Ob2021/96v; 3Ob28/99k; 3Ob133/99a; 3Ob149/02m; 3Ob21/03i; 3Ob170/03a; 3Ob226/03m; 3Ob309/04v; 3Ob113/05x; 3Ob22/06s; 3Ob217/05s; 3Ob16/06h; 3Ob102/06f; 9Ob83/06f; 3Ob26/08g; 3Ob264/09h; 3Ob217/10y; 3Ob86/11k; 3Ob223/12h; 3Ob136/13s; 3Ob180/14p; 3Ob223/23z; 2024-04-03): »In die Prüfung der Frage, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt besteht, hat sich das zur Bewilligung der Exekution berufene Gericht nicht einzulassen.« Einordnung: Wie RS0000122 (`Umstand294.bestandZweifelhaft`).
* § 294, OGH **RS0084555** (`ECLI:AT:OGH0002:1995:RS0084555`, 3Ob63/95; 3Ob98/95; 3Ob239/97m; 3Ob377/97f; 3Ob126/98w; 3Ob170/03a; 3Ob226/03m; 3Ob270/05k; 3Ob16/06h; 3Ob146/06a; 3Ob86/11k; 3Ob136/13s; 3Ob180/14p; 3Ob73/18h; 3Ob84/18a; 3Ob146/19w; 3Ob204/19z; 3Ob223/23z; 2024-04-03): »Der Bewilligungsantrag ist aber abzuweisen, wenn schon aus dem Exekutionsantrag oder aus den Akten des Gerichtes das Nichtbestehen der Forderung hervorgeht.« Einordnung: **Ergänzung** (siehe Spannungen): `abweisungNach294` mit `Umstand294.nichtbestehenErsichtlich`.
* § 294, OGH **RS0106938** (`ECLI:AT:OGH0002:1996:RS0106938`, 3Ob98/95; 3Ob2231/96a; 3Ob100/99y; 3Ob41/02d; 3Ob172/07a; 3Ob95/23a; 3Ob223/23z; 2024-04-03): »Das Vollstreckungsinteresse des betreibenden Gläubigers ist Exekutionsvoraussetzung. Es fehlt nicht schon dann, wenn der Drittschuldner im Ausland wohnhaft ist oder dort seinen Sitz hat.« Einordnung: Mit RS0106937 (`Umstand294.drittschuldnerImAusland`).
* § 295, OGH **RS0135249** (`ECLI:AT:OGH0002:2024:RS0135249`, 3Ob134/24p; 2024-10-28): »Die Gehaltsexekution ist mit der Zustellung des Drittverbots zwar kanalisiert, aber damit in verjährungsrechtlicher Hinsicht nicht auch beendet. Vielmehr kann unter dem Gesichtspunkt der Verjährung von der Beendigung der Gehaltsexekution erst dann ausgegangen werden, wenn sie zur vollständigen Befriedigung des betreibenden Gläubigers geführt hat oder im Rahmen der laufenden Exekution keine Drittschuldnerzahlungen mehr zu erwarten sind und der betreibende Gläubiger keinen zur Fortführung dieser Exekution erforderlichen Antrag stellt und mit keinen weiteren, ohne sein Zutun erfolgenden Vollzugsschritten rechnen kann.« Einordnung: Beendigung für die Verjährung; ob das Verfahren im Sinn des Abs 2 noch läuft, ist in `neuerlichNach295` Tatsache: nicht modelliert.
* § 295, LG für ZRS Wien **RWZ0000222** (`ECLI:AT:LG00003:2021:RWZ0000222`, 47R169/21g; 2021-08-25): »Die Sperrfrist entspricht der bisherigen Rechtsprechung zu § 294a EO idF vor GREx und ist nur innerhalb einer anhängigen Forderungsexekution zu beachten. Sie ist kein Hindernis für die Bewilligung einer weiteren Forderungsexekution (auf Grund eines anderen Exekutionstitels oder zur Hereinbringung einer weiteren Forderung desselben Exekutionstitels).« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur geltenden Fassung; liest Abs 2 als Sperre (siehe Spannungen): `neuerlichNach295`; dass eine neue Forderungsexekution nicht gesperrt ist, entspricht dem Wortlaut (`anfrage295` kennt keine Wartezeit).
* § 295, OGH **RS0003317** (`ECLI:AT:OGH0002:1974:RS0003317`, 3Ob145/74; 3Ob34/84; 4Ob502/85; 3Ob143/07m; 3Ob156/13g; 2014-02-19): »Bei Pfändung der dem Verpflichteten zustehender Hyperocha kommt dem Exekutionsgericht als zur Durchführung des Verteilungsverfahrens und als für die Verwahrung des Meistbots zuständigem Verwahrschaftsgericht nach § 310 Geo die Stellung eines Drittschuldners zu. Als solches hat es Parteienstellung kraft dieser Bestimmung, obgleich es sonst keine Rechtspersönlichkeit besitzt. In dieser Rechtsstellung stehen ihm alle Rechte und Pflichten eines Drittschuldners zu, wenngleich etwaige Haftungsansprüche bei Pflichtverletzungen nur gegen den Rechtsträger, die Republik Österreich, geltend gemacht werden könnten.« Einordnung: Zur früheren Gliederung (§ 295 bis 30. 6. 2021, heute § 297): wer Drittschuldner ist, ist Eingabe (`Drittschuldner294`); nicht modelliert.
* § 295, OGH **RS0010325** (`ECLI:AT:OGH0002:1993:RS0010325`, 1Ob5/93; 1993-06-22): »Die Bestimmungen der Exekutionsordnung über die Fahrnispfändung als auch jene der Geschäftsordnung für die Gerichte erster und zweiter Instanz (Geo) und des Dienstbuches für die Vollstrecker (DV) sind als Schutzgesetze anzusehen.« Einordnung: Amtshaftung, zur früheren Gliederung: nicht modelliert.
* § 295, OGH **RS0003620** (`ECLI:AT:OGH0002:1990:RS0003620`, 6Ob625/90; 1990-06-28): »Der Gerichtskommissär ist, ungeachtet seiner amtlichen Befugnis, im Abhandlungsverfahren Erklärungen von Verfahrensbeteiligten mit Wirkung für das Gericht entgegenzunehmen, nicht befugt, in einem Exekutionsverfahren zur Verstrickung von Gegenständen oder Ansprüchen, in Ansehung deren der Abhandlungsbehörde nur die Ausübung einer Stellung eines dritten Gewahrsameinhabers iS des § 262 EO oder eines Drittschuldners iS der §§ 294, 295 EO zukommen kann, mit Wirksamkeit für das Abhandlungsgericht Rechtsakte zu setzen, im besonderen behördliche Sendungen mit Zustellungswirkung entgegenzunehmen.« Einordnung: Zur früheren Gliederung; wer Empfänger der Zustellung sein kann, ist Eingabe (`Empfaenger294`): nicht modelliert.
* § 295, OGH **RS0003857** (`ECLI:AT:OGH0002:1936:RS0003857`, 1Ob1035/36; 7Ob18/57 (3Ob202/57); 3Ob165/83; 3Ob34/84; 3Ob24/85; 3Ob53/88; 1988-05-18): »Ist im Exekutionsantrage die anweisende Behörde nicht angegeben, so hat das Gericht die Beseitigung dieses Formmangels anzuordnen, wenn ihm aber die anweisende Behörde bekannt ist, die erforderliche Zustellverfügung von Amts wegen zu treffen.« Einordnung: Zur früheren Gliederung (§ 295 bis 30. 6. 2021, wortgleich mit dem heutigen § 297, `NOR12021242`; die Fassung zur Zeit der Entscheidungen ist nicht gelesen, Fortgeltung ist Folgerung); **Ergänzung** (siehe Spannungen): `fehlendeAngabeNach297`.
* § 295, OGH **RS0003853** (`ECLI:AT:OGH0002:1988:RS0003853`, 3Ob53/88; 1988-05-18): »Bei der Exekution auf Forderungen, die dem Verpflichteten nach dem AHG gegen die Republik Österreich zustehen und die wie andere nicht unpfändbare Forderungen der Pfändung unterliegen, ist zwar auch die Finanzprokuratur zu verständigen, das Zahlungsverbot ist aber der Behörde, die zur Anweisung der betreffenden Zahlung in Betracht kommen wird, zuzustellen.« Einordnung: Zur früheren Gliederung (heute § 297 Abs 1 Satz 1); Quelle für `zustellung297` (Zustellung an die anweisende Stelle); die Verständigung der Finanzprokuratur ist nicht modelliert.
* § 295, OGH **RS0003866** (`ECLI:AT:OGH0002:1985:RS0003866`, 3Ob24/85; 1985-05-08): »Nach dem Zweck der Bestimmung des § 295 EO muß hier immer der weitere (organisatorische) Behördenbegriff maßgebend sein. Mag daher auch das Amt der Landesregierung vielleicht nur einen "Geschäfts- oder Hilfs-Apparat" des Landeshauptmannes darstellen, so fällt es doch unter den Behördenbegriff des § 295 EO.« Einordnung: Zur früheren Gliederung; welche Stelle anweisend ist, ist Eingabe (`Empfaenger294.anweisendeStelle`): nicht modelliert.
* § 295, OGH **RS0003879** (`ECLI:AT:OGH0002:1984:RS0003879`, 3Ob34/84; 1984-04-25): »Es ist grundsätzlich Sache der betreibenden Partei, die richtige anweisende Behörde ausfindig zu machen, da es bei der Vielfalt der in Betracht kommenden Behörden, die als anweisende Behörden einschreiten können, nicht Sache des Gerichtes sein kann, den richtigen Drittschuldner festzustellen.« Einordnung: Zur früheren Gliederung; mit RS0003857 (`fehlendeAngabeNach297`: ohne Kenntnis des Gerichts nur Verbesserung).
* § 295, OGH **RS0002736** (`ECLI:AT:OGH0002:1983:RS0002736`, 3Ob55/83; 1983-04-13): »Ob die Behörde, die zur Anweisung der Gehaltsbezüge des Verpflichteten berufen ist, nach dem jeweiligen Stand der Neuordnung des Besoldungsverfahrens des Bundes im Antrag richtig bezeichnet ist, ist bei der Exekutionsbewilligung nicht nachzuprüfen und kann nicht zum Anlaß genommen werden, die Exekutionsbewilligung zu verweigern, wenn namentlich die Stelle ohnehin an einem Ort gelegen ist und daher mit der Zumittlung an die richtige Dienststelle zu rechnen ist.« Einordnung: Zur früheren Gliederung; die Weiterleitung regelt heute § 297 Abs 2 (`weiterleitung297`); Einzelfall, nicht eigens modelliert.
* § 296, LG für ZRS Wien **RWZ0000223** (`ECLI:AT:LG00003:2021:RWZ0000223`, 47R169/21g; 2021-08-25): »Die Sperrfrist entspricht dem bisherigen § 14 Abs 3 EO idF vor GREx und ist nur zu beachten, wenn dem betreibenden Gläubiger zur Hereinbringung derselben Forderung die Fahrnisexekution bewilligt worden ist.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur geltenden Fassung; **Einschränkung** auf dieselbe Forderung (siehe Spannungen): `bewilligungNach296`.
* § 296, OGH **RS0004074** (`ECLI:AT:OGH0002:1980:RS0004074`, 3Ob21/80; 3Ob22/80; 3Ob180/14p; 2014-11-19): »Unter "Bankguthaben" sind Forderungen des Kunden gegen die Bank, insbesonders aus einem Kontokorrent- oder Girokonto, also primär nicht die gewöhnlich als "Spareinlagen" bezeichneten Forderungen aus einem Spareinlagebuch im Sinne des § 296 EO zu verstehen.« Einordnung: Zur früheren Gliederung (§ 296 bis 30. 6. 2021, `NOR12021243`, Forderungen aus Papieren); heute anderer Inhalt, nicht einschlägig.
* § 296, OGH **RS0003903** (`ECLI:AT:OGH0002:1967:RS0003903`, 1Ob81/67; 2Ob597/83; 6Ob56/99z; 1Ob190/04d; 6Ob222/07a; 2007-11-07): »Auch bei Erlassung einstweiliger Verfügungen nach § 382 EO kann auf Sparguthaben nicht durch Drittverbot, sondern nur in der im § 296 EO vorgesehenen Weise gegriffen werden.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.
* § 296, OGH **RS0003891** (`ECLI:AT:OGH0002:1978:RS0003891`, 3Ob68/78; 1Ob216/97i; 7Ob186/01f; 6Ob130/04t; 6Ob222/07a; 2007-11-07): »Pfandscheine sind Legitimationspapiere, Legitimationspapiere nehmen eine Mittelstellung zwischen Inhaber- und Namenspapieren ein. Sie teilen mit ersteren, dass der Schuldner sich durch die Leistung an dem Wertpapierinhaber befreien kann, wenn er nur den Mangel von dessen Papiereigentum bzw Ermächtigung nicht kannte. Mit letzteren haben sie gemeinsam, dass der Schuldner den Nachweis des Papiereigentums und damit der Gläubigerschaft auf gleiche Weise wie beim Namenspapier verlangen kann, widrigenfalls er die Leistung zu verweigern berechtigt ist.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.
* § 296, OGH **RS0003920** (`ECLI:AT:OGH0002:1985:RS0003920`, 4Ob502/85; 7Ob9/07k; 2007-03-08): »Ordnet das Verlassenschaftsgericht die Verwahrung der von der Nachlaßseparation unterliegenden Vermögen an und wird die Exekution in diese Vermögensmasse bewilligt, ist das Verlassenschaftsgericht als Verwahrschaftsgericht Drittschuldner. Die Pfändung des Anspruches auf Ausfolgung eines Verwahrnisses (hier: eines Einlagebuches im Sinne des § 296 Abs 1 EO) ist durch Zustellung des gerichtlichen Verbotes an das Verwahrschaftsgericht als bewirkt anzusehen. Im Exekutionsgesuch ist daher das Verwahrschaftsgericht als Drittschuldner anzuführen (§ 310 GeO).« Einordnung: Zur früheren Gliederung (Papiere); dass die Pfändung mit der Zustellung an den Drittschuldner bewirkt ist, folgt heute aus § 294 Abs 3 (Quelle für `bewirktAm294`).
* § 296, OGH **RS0120070** (`ECLI:AT:OGH0002:2005:RS0120070`, 3Ob113/05x; 2005-05-23): »Da bis zur eindeutigen Widerlegung die Angaben im Exekutionsantrag maßgebend sind, ist im Falle von Unklarheiten darüber, ob ein Wertpapier iSd § 296 EO in Exekution gezogen wird - soweit nicht ein Verbesserungsversuch Abhilfe schafft -, die beantragte Exekution nach § 294 EO zu bewilligen, außer es stünde die Qualifikation der angeblichen Forderung des Verpflichteten als eine solche nach § 296 EO eindeutig fest.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.
* § 296, OGH **RS0119565** (`ECLI:AT:OGH0002:2004:RS0119565`, 1Ob190/04d; 2004-11-23): »Die Pfändung sich in Sammelverwahrung befindlicher Wertpapiere, sohin des im Miteigentum des Verpflichteten (Depotkunden) stehenden Sammelbestandteils, erfolgt gemäß § 331 EO durch Verfügungsverbot an den Verpflichteten und Leistungsverbot an den Drittschuldner (Bank).« Einordnung: Zur früheren Gliederung; betrifft § 331: nicht einschlägig.
* § 296, OGH **RS0004069** (`ECLI:AT:OGH0002:1958:RS0004069`, 5Ob157/58; 2Ob597/83; 3Ob133/85; 2Ob563/87; 3Ob145/88; 1Ob190/04d; 2004-11-23): »§ 296 EO bestimmt den bei Pfändung von Forderungen aus Einlagebüchern allein zulässigen Weg. Eine Exekution auf die Einlage losgelöst von dem Einlagebuch ist dem Gesetze fremd. Auch die Erwirkung eines Drittverbotes hinsichtlich einer Spareinlage ist ausgeschlossen. Eine Befriedigung aus einer Einlage kann der betreibende Gläubiger nicht verlangen, wenn das Einlagebuch nicht vorhanden ist.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.
* § 296, OGH **RS0003925** (`ECLI:AT:OGH0002:1977:RS0003925`, 3Ob24/77; 3Ob133/85; 2Ob563/87; 3Ob1072/92; 3Ob129/03x; 2004-03-25): »Für die unmittelbare Exekutionsführung auf ein Spareinlagebuch gelten die Sonderbestimmungen des § 296 EO. Diese Bestimmung gilt auch dann, wenn sich das Sparbuch in der Gewahrsame eines Dritten befindet. Der betreibende Gläubiger kann aber auch die Exekution durch Pfändung und Verwertung des Anspruches auf Herausgabe des Sparbuches führen. Dies wird insbesondere dann erforderlich sein, wenn der Dritte zur Herausgabe nicht bereit ist. Die Verwertung des gepfändeten Anspruches auf Herausgabe des Sparbuches geschieht gem § 325 Abs 2 und 326 Abs 2 EO durch Überweisung zur Einziehung.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.
* § 296, OLG Innsbruck **RI0000059** (`ECLI:AT:OLG0819:1998:RI0000059`, 4R319/97m; 1998-01-08): »Die Kreditkarte selbst kann ebensowenig als Wertträger angesehen werden, wie eine Bankomatkarte (siehe diesbezüglich WBl 1989, 100 mit Anm Karollus; RZ 1997/50). Sie kann schon deshalb keine Geldforderung des Kreditkarteninhabers verbriefen, weil ihm keine Geldforderung Dritten gegenüber zusteht. Die Exekution auf Kreditkarten gemäß § 296 EO ist daher unmöglich und der entsprechende Antrag abzuweisen.« Einordnung: Rechtssatz eines Gerichts zweiter Instanz zur früheren Gliederung (Papiere); nicht einschlägig.
* § 297, OGH **RS0003931** (`ECLI:AT:OGH0002:1962:RS0003931`, 4Ob141/62; 3Ob295/03h; 7Ob102/18b; 2019-03-20): »Keine Unterbrechung der Verjährung durch die Pfändung und Überweisung der Forderung.« Einordnung: Zur früheren Gliederung (§ 297 bis 30. 6. 2021, `NOR12021244`, bei Gericht erliegende Papiere); Verjährung: nicht einschlägig.
* § 297, OGH **RS0003885** (`ECLI:AT:OGH0002:1986:RS0003885`, 3Ob133/85; 1986-02-12): »Die Verwertung eines gemäß § 296 EO gepfändeten Sparbuches geschieht entweder dadurch, daß das Exekutionsgericht das Vollstreckungsorgan im Sinne des § 297 Abs 2 EO ermächtigt, die fällige Forderung aus dem Sparbuch einzuziehen (zulässig nur bei Gefahr im Verzuge), oder daß die Forderung im Sinne des § 305 Abs 1 EO der betreibenden Partei durch Übergabe des Sparbuches mit zumindest in der Regel nötigem Anschluß einer Übertragungserklärung überwiesen wird.« Einordnung: Zur früheren Gliederung (Papiere); nicht einschlägig.

## Spannungen

### Prüfung der gepfändeten Forderung bei der Bewilligung
**Art:** Ergänzung

**Wortlaut:** § 294 Abs 1 Satz 1 EO (`NOR40233800`): „Das Gericht hat bei Bewilligung der Exekution dem Drittschuldner zu verbieten, an den Verpflichteten zu bezahlen.“

**Rechtsprechung:** OGH RS0000085, 3Ob223/23z, 2024-04-03: »In die Prüfung der Frage, ob die behauptete Forderung, deren Pfändung begehrt wird, überhaupt besteht, hat sich das zur Bewilligung der Exekution berufene Gericht nicht einzulassen.« OGH RS0084555, 3Ob223/23z, 2024-04-03: »Der Bewilligungsantrag ist aber abzuweisen, wenn schon aus dem Exekutionsantrag oder aus den Akten des Gerichtes das Nichtbestehen der Forderung hervorgeht.« OGH RS0106938, 3Ob223/23z, 2024-04-03: »Es fehlt nicht schon dann, wenn der Drittschuldner im Ausland wohnhaft ist oder dort seinen Sitz hat.«

**Modell:** `abweisungNach294` gibt nach dem Wortlaut ‚nicht geregelt‘ (§ 294 sagt nichts über die Abweisung), nach der Rechtsprechung bei zweifelhaftem Bestand und bei einem Drittschuldner im Ausland ‚keine Abweisung‘, bei ersichtlichem Nichtbestehen die Abweisung; `abweisung294` gibt die Verbindung (`abweisung294_beispiele`).

### Sperrfrist für die neuerliche Anfrage
**Art:** Gerichte

**Wortlaut:** § 295 Abs 2 EO (`NOR40233801`): „hat das Gericht, solange das Exekutionsverfahren weder eingestellt noch unter vollständiger Befriedigung des Gläubigers beendet wurde, eine neuerliche Auskunft vom Dachverband der Sozialversicherungsträger einzuholen, wenn seit der letzten Abfrage mehr als drei Monate vergangen sind oder glaubhaft gemacht wird“

**Rechtsprechung:** LG für ZRS Wien RWZ0000222, 47R169/21g, 2021-08-25: »Die Sperrfrist entspricht der bisherigen Rechtsprechung zu § 294a EO idF vor GREx und ist nur innerhalb einer anhängigen Forderungsexekution zu beachten.«

**Modell:** `neuerlichNach295` gibt vor Ablauf der drei Monate ohne Glaubhaftmachung nach dem Wortlaut ‚nicht geregelt‘ (‚wenn‘ ohne ‚nur‘), nach der Rechtsprechung ‚ausgeschlossen‘ (Sperrfrist); `neuerlich295` gibt dort offen (`neuerlich295_grenzen`).

### Fahrnisexekution wegen derselben Forderung
**Art:** Gerichte

**Wortlaut:** § 296 EO (`NOR40233803`): „Eine Exekution nach § 295 ist nach Bewilligung einer Exekution auf bewegliche Sachen nur dann zu bewilligen, wenn seit Bewilligung ein Jahr vergangen ist“

**Rechtsprechung:** LG für ZRS Wien RWZ0000223, 47R169/21g, 2021-08-25: »ist nur zu beachten, wenn dem betreibenden Gläubiger zur Hereinbringung derselben Forderung die Fahrnisexekution bewilligt worden ist.«

**Modell:** `bewilligungNach296` sperrt nach dem Wortlaut nach jeder Fahrnisexekution, nach der Rechtsprechung nur nach einer wegen derselben Forderung; `bewilligung296` gibt bei einer anderen Forderung offen (`bewilligung296_grenzen`).

### Fehlende Angabe der anweisenden Stelle
**Art:** Ergänzung

**Wortlaut:** § 297 Abs 1 Satz 1 EO (`NOR40233802`): „so ist das Zahlungsverbot der Stelle, die zur Anweisung der betreffenden Zahlung berufen ist, und auf Antrag des betreibenden Gläubigers auch dem Organe (Kasse oder Rechnungsdepartement, Rechnungsabteilung), das zur Liquidierung der dem Verpflichteten gebührenden Zahlung berufen ist, zuzustellen.“

**Rechtsprechung:** OGH RS0003857, 3Ob53/88, 1988-05-18: »Ist im Exekutionsantrage die anweisende Behörde nicht angegeben, so hat das Gericht die Beseitigung dieses Formmangels anzuordnen, wenn ihm aber die anweisende Behörde bekannt ist, die erforderliche Zustellverfügung von Amts wegen zu treffen.«

**Modell:** `fehlendeAngabeNach297` gibt nach dem Wortlaut ‚nicht geregelt‘, nach der Rechtsprechung (zur früheren Gliederung, Fortgeltung durch Wortlautvergleich mit `NOR12021242`) die Verbesserung oder, wenn das Gericht die Stelle kennt, die Zustellung von Amts wegen; `fehlendeAngabe297` verbindet beide (`fehlendeAngabe297_beispiele`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚mit Zustellung des Zahlungsverbotes an den Drittschuldner‘ (§ 294 Abs 3 Satz 1, § 297 Abs 1 Satz 2):** ob auch die Weiterleitung durch ein Konzernunternehmen (§ 294 Abs 3 Satz 2) oder durch eine nicht anweisende Stelle (§ 297 Abs 2) die Pfändung bewirkt, sagt der Text nicht (Weiterleitung ist keine Zustellung durch das Gericht). Lesart `Lesart294` als Eingabe von `bewirktAm294`; `gepfaendet294` gibt offen, wo die Lesarten abweichen (`gepfaendet294_grenzen`).
* **‚mehr als drei Monate‘ (§ 295 Abs 2), ‚ein Jahr vergangen‘ (§ 296):** ab der letzten Abfrage bzw. der Bewilligung der Fahrnisexekution, ohne Verschiebung (Zeitablauf, `Kontenschutz292i.abgelaufen292i`); am Monats- oder Jahrestag offen.

## Befunde

* **§ 294 Abs 3 (`bewirkt294_abgeo`):** Für jede Lesart und jeden Tag ist der Tag der Pfändung bei einer einzigen Zustellung an einen privaten Drittschuldner derselbe wie nach § 65 Abs 3 AbgEO (`AbgEO.Forderungen.gepfaendetAm`); auf das Verfügungsverbot an den Verpflichteten kommt es in beiden nicht an.
* **§ 294 Abs 3 (`gepfaendet294_ohne_zugang`, `gepfaendet294_bleibt`):** Für alle Eingaben ist ohne Zugang des Zahlungsverbots an den maßgeblichen Empfänger nichts gepfändet; ist die Forderung an einem Tag gepfändet, ist sie es an jedem späteren.
* **§ 294 Abs 4 (`behelf294_einstellung39`):** Für jede Sicht ist die Anzeige des Drittschuldners ein Antrag nach § 39 Abs 2 (`Einstellung39.antrag39`).
* **§ 295 Abs 4 (`verzeichnis295_ohne47`):** Für alle Eingaben ist ohne die Voraussetzungen des § 47 Abs 1 Z 2 kein Vermögensverzeichnis nach Abs 4 aufzunehmen (‚nicht geregelt‘).
* **§ 296 (`bewilligung296_grenzen`):** Fahrnisexekution bewilligt am 8. 12. 2025: am 7. 12. 2026 ohne Glaubhaftmachung ausgeschlossen, am Jahrestag offen, ab 9. 12. 2026 nicht geregelt.
* **§ 298 (`verwahrung298_259`):** Für alle Eingaben rechnet die Verwahrung des Handpfands auf Antrag wie § 259 (`Verwahrung258.verwahrung259`) auf Antrag mit derselben Eignung zum Erlag; die Eignung ist Eingabe und wird durchgereicht (keine feste Wertung).

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = ‚besteht‘; ‚nur dann … wenn‘ (§ 296) = notwendige Bedingung; ‚nicht einlassen‘ in der Rechtsprechung zu § 294 = ‚ausgeschlossen‘ (keine Abweisung); Schweigen des Textes, ‚wenn‘ ohne ‚nur‘ außerhalb = ‚nicht geregelt‘. Bei `behelf294`, `weiterleitung294`, `aufforderung294` und `antrag298` heißt ‚besteht‘ Befugnis, sonst Pflicht.
* Tage als `KalenderTag`. Bewilligung, Verwalter, Ermittlung, Zugang des Zahlungsverbots (Empfänger, Art, Tag), Konzern, Antrag, Geburtsdatum, natürliche Person, Bekanntgabe, Verzicht, Lauf des Verfahrens, Ladung, Vollzugsversuch, Handpfand und Transport sind Tatsachen; Glaubhaftmachung, Regelmäßigkeit des Bezugs und die Eignung des Handpfands zum gerichtlichen Erlag sind Wertungen.
* Unmögliche Eingaben ergeben `none`: eine neuerliche Anfrage vor der letzten Abfrage, eine Exekution nach § 295 vor der Bewilligung der Fahrnisexekution, eine Forderung von 0 Cent in § 47 Abs 1 Z 2 (wie `Vermoegensverzeichnis47.z2_47`).

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 147 Mutanten, 131 gültig, 116 getötet, 15 überlebt, 16 ungültig. Gegen die Überlebenden kamen Beispiele dazu (mehrere Zustellungen in umgekehrter Reihenfolge und die Lesarten einzeln in `gepfaendet294_grenzen`; Anfrage am Tag der letzten Abfrage in `neuerlich295_grenzen`; Antrag am Tag der Fahrnisbewilligung in `bewilligung296_grenzen`). Zweiter voller Lauf: 147 Mutanten, 131 gültig, 122 getötet, 9 überlebt, 16 ungültig. Die neun Überlebenden sind gleichwertig:
* `frueheste294`, `<` gegen `≤`: zwei gültige Kalendertage mit gleicher Tageszahl sind derselbe Tag, beide Zweige geben dasselbe.
* `abweisung294`, `neuerlich295`, `bewilligung296`, `fehlendeAngabe297`, vertauschte Argumente von `Zustaendigkeit5b.beide5b`: symmetrisch.
* `neuerlichNach295`, Reihenfolge in `Wertung.und`: symmetrisch.
* `bewilligung296` und `fehlendeAngabe297`, Negation einer Eingabe im Aufruf der Wortlaut-Sicht: diese Sicht liest die Eingabe nicht (Spannung, siehe dort).
* `verwahrung298` (vor dem Review-Fix): die fest übergebene Eignung zum Erlag geändert; `Verwahrung258.verwahrung259` liest sie auf Antrag nicht. Seit dem Review-Fix ist die Eignung Eingabe und wird durchgereicht (siehe Review-Fix unten).

`abweisung294_beispiele` bricht kein Werkzeug-Mutant, weil `abweisungNach294` keinen gültigen hat; ebenso `bewirktAm294`. Handmutanten (Kopie unter `~/scratch/eo/tmp-B16/hm`): `bewirktAm294` ohne Filter (bricht `gepfaendet294_grenzen`), `abweisungNach294` mit ‚keine Abweisung‘ bei ersichtlichem Nichtbestehen und mit Pflicht nach dem Wortlaut (brechen `abweisung294_beispiele`).

Review-Fix (Befund 7): gezielter Lauf auf `verwahrung298` (`-j 1`, Verzeichnis `~/scratch/mut/eo/fix16/Pfaendung294`): 7 Mutanten, 7 gültig, 7 getötet, 0 überlebt, 0 ungültig.

## Nicht modelliert

* @nicht-modelliert p295/abs5/satz1: Form der Anfrage (automationsunterstützt); eine Rechtsfolge bei anderer Form nennt der Satz nicht.
* @nicht-modelliert p297/abs1/satz4: Verweis auf nicht bezeichnete ‚dafür bestehende Vorschriften‘ über das Zurückhalten durch das Liquidierungsorgan; keine Rechtsfolge in der EO.
* ‚auf Gefahr des betreibenden Gläubigers‘ (§ 294 Abs 3 Satz 2, § 297 Abs 2): Haftungsfolge einer fehlgehenden Weiterleitung, nicht modelliert; die Drittschuldnererklärung (§ 301) gehört zu einem späteren Paket.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 294, 295, 296, 297, 298 EO, OGH RS0084555, RS0003857, LG für ZRS Wien RWZ0000222, RWZ0000223 | `gepfaendet294_grenzen`, `bewirkt294_abgeo`, `neuerlich295_grenzen`, `bewilligung296_grenzen`, `verwahrung298_259`

namespace AustrianLawLean.EO.Pfaendung294

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.EO.Zustaendigkeit5b (Sicht5b beide5b)
open AustrianLawLean.EO.Kontenschutz292i (abgelaufen292i)

/-! ## Gemeinsame Typen: Drittschuldner und Zahlungsverbot -/

/-- Wer Schuldner der gepfändeten Geldforderung ist (§ 294 Abs 3, § 297 Abs 1). -/
inductive Drittschuldner294 where
  /-- Eine Person, die keine juristische Person des öffentlichen Rechts ist. -/
  | privat
  /-- Eine juristische Person des öffentlichen Rechts (§ 297). -/
  | oeffentlich
  deriving DecidableEq, Repr

/-- Wem das Zahlungsverbot zugeht. -/
inductive Empfaenger294 where
  /-- Der Drittschuldner selbst (bei einer juristischen Person des öffentlichen Rechts: sie als solche, etwa über eine Stelle, die nicht anweisend ist). -/
  | drittschuldner
  /-- Die Stelle, die zur Anweisung der Zahlung berufen ist (§ 297 Abs 1 Satz 1). -/
  | anweisendeStelle
  /-- Das Organ, das zur Liquidierung der Zahlung berufen ist (§ 297 Abs 1 Satz 1). -/
  | liquidierungsorgan
  /-- Eine andere Person, etwa ein Konzernunternehmen, das nicht Schuldner der Forderung ist (§ 294 Abs 3 Satz 2). -/
  | andere
  deriving DecidableEq, Repr

/-- Wie das Zahlungsverbot zugeht. -/
inductive Zugangsart294 where
  /-- Zustellung durch das Gericht (§ 294 Abs 1 Satz 5). -/
  | zustellung
  /-- Weiterleitung durch einen anderen Empfänger (§ 294 Abs 3 Satz 2, § 297 Abs 2, § 299 Abs 4 Satz 2). -/
  | weiterleitung
  deriving DecidableEq, Repr

/-- Ein Zugang des Zahlungsverbots: an wen, wie und an welchem Tag. -/
structure Zugang294 where
  /-- Der Empfänger. -/
  an : Empfaenger294
  /-- Zustellung oder Weiterleitung. -/
  art : Zugangsart294
  /-- Der Tag des Zugangs. -/
  am : KalenderTag

/-- Ob eine Weiterleitung wie die Zustellung die Pfändung bewirkt (Wortlautfrage, siehe Kopf). -/
inductive Lesart294 where
  /-- Nur die Zustellung durch das Gericht. -/
  | nurZustellung
  /-- Auch die Weiterleitung an den maßgeblichen Empfänger. -/
  | auchWeiterleitung
  deriving DecidableEq, Repr

/-- **§ 294 Abs 3 Satz 1, § 297 Abs 1 Satz 2:** Der Empfänger, mit dessen Zugang die Pfändung bewirkt ist: bei einem privaten Drittschuldner dieser, bei einer juristischen Person des öffentlichen Rechts die anweisende Stelle.
    * @key p294/abs3/satz1
    * @key p297/abs1/satz2 -/
def massgeblich294 : Drittschuldner294 → Empfaenger294
  | .privat => .drittschuldner
  | .oeffentlich => .anweisendeStelle

/-- Der früheste Tag einer Liste (leer: `none`). -/
def frueheste294 : List KalenderTag → Option KalenderTag
  | [] => none
  | t :: ts => match frueheste294 ts with
    | none => some t
    | some u => if u.val.toTag < t.val.toTag then some u else some t

/-- Zählt der Zugang nach der Lesart für die Pfändung? An den maßgeblichen Empfänger (`massgeblich294`) und als Zustellung, nach `Lesart294.auchWeiterleitung` auch als Weiterleitung. -/
def zaehlt294 (l : Lesart294) (d : Drittschuldner294) (z : Zugang294) : Bool :=
  z.an == massgeblich294 d && (z.art == .zustellung || l == .auchWeiterleitung)

/-- **§ 294 Abs 3 Satz 1, § 297 Abs 1 Satz 2 (eine Lesart):** Der Tag, an dem die Pfändung bewirkt ist: der früheste zählende Zugang (`zaehlt294`); kein solcher: `none` (nicht gepfändet).
    * @key p294/abs3/satz1
    * @key p297/abs1/satz2 -/
def bewirktAm294 (l : Lesart294) (d : Drittschuldner294) (zs : List Zugang294) : Option KalenderTag :=
  frueheste294 ((zs.filter (zaehlt294 l d)).map (·.am))

/-- Ist die Pfändung am Tag bewirkt, wenn sie am Tag `b` bewirkt ist (`none`: nicht bewirkt)? `ja` ab diesem Tag, sonst `nein`. -/
def stand294 (b : Option KalenderTag) (tag : KalenderTag) : Wertung :=
  match b with
  | none => .nein
  | some t => Wertung.ofBool (decide (t.val.toTag ≤ tag.val.toTag))

/-- **§ 294 Abs 3 Satz 1, § 297 Abs 1 Satz 2 (beide Lesarten):** Ist die Forderung am Tag gepfändet? Je Lesart `ja`, wenn die Pfändung an diesem oder einem früheren Tag bewirkt ist, sonst `nein` (`stand294`); weichen die Lesarten ab, `offen`.
    * @key p294/abs3/satz1
    * @key p297/abs1/satz2 -/
def gepfaendet294 (d : Drittschuldner294) (zs : List Zugang294) (tag : KalenderTag) : Wertung :=
  let x := stand294 (bewirktAm294 .nurZustellung d zs) tag
  let y := stand294 (bewirktAm294 .auchWeiterleitung d zs) tag
  if x = y then x else .offen

/-! ## Anordnungen bei der Bewilligung (§ 294 Abs 1) -/

/-- Was das Gericht bei Bewilligung anordnet (§ 294 Abs 1). -/
inductive Anordnung294 where
  /-- Das Verbot an den Drittschuldner, an den Verpflichteten zu zahlen (Satz 1). -/
  | zahlungsverbot
  /-- Das Verbot an den Verpflichteten, über die Forderung und ein Pfand zu verfügen und sie einzuziehen (Satz 2). -/
  | verfuegungsverbot
  /-- Der Auftrag an den Verpflichteten, dem Drittschuldner Unterhaltspflichten und Einkommen der Unterhaltsberechtigten bekanntzugeben (Satz 3). -/
  | auftragUnterhalt
  /-- Die Mitteilung an Drittschuldner und Verpflichteten, dass der Gläubiger ein Pfandrecht erworben hat (Satz 4). -/
  | mitteilungPfandrecht
  deriving DecidableEq, Repr

/-- **§ 294 Abs 1 Satz 1 bis 4:** Hat das Gericht die Anordnung zu treffen? Bei Bewilligung der Exekution (Tatsache) die Verbote und die Mitteilung: `besteht`. Den Auftrag nach Satz 3 ‚bei beschränkt pfändbaren Geldforderungen‘: ob die Forderung ein beschränkt pfändbarer Anspruch nach § 290a ist, rechnet `Forderungen289.beschraenkt290a` (keine Forderung des § 290a: `none` als Eingabe, dann ‚nicht geregelt‘). Ohne Bewilligung sagt Abs 1 nichts.
    * @key p294/abs1/satz1
    * @key p294/abs1/satz2
    * @key p294/abs1/satz3
    * @key p294/abs1/satz4 -/
def anordnung294 (bewilligt : Bool) (anspruch : Option Forderungen289.Anspruch290a) : Anordnung294 → Ausgang
  | a =>
    if !bewilligt then .nichtGeregelt
    else match a with
      | .auftragUnterhalt => match anspruch with
        | none => .nichtGeregelt
        | some x => Forderungen289.beschraenkt290a x
      | _ => .besteht

/-- **§ 294 Abs 1 Satz 5 mit § 106 Abs 1 Satz 1 ZPO:** Ist das Schriftstück mit Zustellnachweis zuzustellen? Das Zahlungsverbot ist wie eine Klage zuzustellen (`ZPO.Zustellungsbevollmaechtigter.zustellnachweisPflicht`); für andere Schriftstücke sagt Satz 5 nichts.
    * @key p294/abs1/satz5 -/
def nachweis294 (zahlungsverbot : Bool) : Ausgang :=
  ZPO.Zustellungsbevollmaechtigter.zustellnachweisPflicht zahlungsverbot

/-- **§ 294 Abs 1 Satz 5 mit § 106 Abs 1 Satz 2 ZPO:** Ist die Zustellung des Zahlungsverbots an einen Ersatzempfänger zulässig? Wie bei einer Klage (`ZPO.Zustellungsbevollmaechtigter.klageAnErsatzempfaenger`, mit dem offenen Fall einer in § 16 Abs 2 ZustG genannten Person, die als Gegner beteiligt ist); für andere Schriftstücke sagt Satz 5 nichts.
    * @key p294/abs1/satz5 -/
def ersatzempfaenger294 (zahlungsverbot anErsatzempfaenger genannt16Abs2 alsGegnerBeteiligt : Bool) : Ausgang :=
  if zahlungsverbot then
    ZPO.Zustellungsbevollmaechtigter.klageAnErsatzempfaenger anErsatzempfaenger genannt16Abs2 alsGegnerBeteiligt
  else .nichtGeregelt

/-! ## Verwalter (§ 294 Abs 2) -/

/-- Die Pflichten des Verwalters nach § 294 Abs 2 Satz 1 und 3. -/
inductive Aufgabe294 where
  /-- Satz 1: Verbote, Auftrag und Mitteilungen an Drittschuldner und Verpflichteten; ob die Forderung vom Verwalter ermittelt ist (Tatsache). -/
  | mitteilung (ermittelt : Bool)
  /-- Satz 3: Verständigung von Gericht und Gläubiger; ob der Verwalter die Pfändung vorgenommen hat (Tatsache). -/
  | verstaendigung (vorgenommen : Bool)
  deriving DecidableEq, Repr

/-- **§ 294 Abs 2 Satz 1 und 3:** Trifft den Verwalter die Pflicht? Ist ein Verwalter bestellt (Tatsache): die Mitteilung hinsichtlich der von ihm ermittelten Forderungen, die Verständigung von der von ihm vorgenommenen Pfändung: `besteht`; sonst ‚nicht geregelt‘.
    * @key p294/abs2/satz1
    * @key p294/abs2/satz3 -/
def verwalter294 (bestellt : Bool) : Aufgabe294 → Ausgang
  | .mitteilung e => if bestellt && e then .besteht else .nichtGeregelt
  | .verstaendigung v => if bestellt && v then .besteht else .nichtGeregelt

/-- **§ 294 Abs 2 Satz 2:** Darf der Verwalter den Drittschuldner zur Drittschuldnererklärung nach § 301 auffordern (Befugnis)? Ist ein Verwalter bestellt und die Forderung von ihm ermittelt (Tatsachen; ‚Er‘ und ‚den Drittschuldner‘ beziehen sich auf Satz 1): `besteht`; sonst ‚nicht geregelt‘.
    * @key p294/abs2/satz2 -/
def aufforderung294 (bestellt ermittelt : Bool) : Ausgang :=
  if bestellt && ermittelt then .besteht else .nichtGeregelt

/-! ## Weiterleitung im Konzern (§ 294 Abs 3 Satz 2 und 3) -/

/-- **§ 294 Abs 3 Satz 2:** Darf der Empfänger das Zahlungsverbot und den Auftrag zur Drittschuldnererklärung an ein anderes Konzernunternehmen weiterleiten (Befugnis)? Ist der Empfänger ein Konzernunternehmen, das nicht Schuldner der genannten Forderung ist, und ist Schuldner ein anderes Unternehmen im selben Konzern (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p294/abs3/satz2 -/
def weiterleitung294 (konzernunternehmen nichtSchuldner schuldnerImKonzern : Bool) : Ausgang :=
  if konzernunternehmen && nichtSchuldner && schuldnerImKonzern then .besteht else .nichtGeregelt

/-- **§ 294 Abs 3 Satz 3:** Hat der Empfänger den betreibenden Gläubiger zu verständigen? Hat er weitergeleitet (Tatsache): `besteht`; sonst ‚nicht geregelt‘. Gilt gleich für § 299 Abs 4 Satz 3.
    * @key p294/abs3/satz3 -/
def verstaendigung294 (weitergeleitet : Bool) : Ausgang :=
  if weitergeleitet then .besteht else .nichtGeregelt

/-! ## Behelfe des Drittschuldners (§ 294 Abs 4) -/

/-- Die Behelfe des § 294 Abs 4. -/
inductive Behelf294 where
  /-- Rekurs gegen das Zahlungsverbot. -/
  | rekurs
  /-- Anzeige an das Exekutionsgericht, dass die Exekutionsführung unzulässig sei. -/
  | anzeige
  deriving DecidableEq, Repr

/-- **§ 294 Abs 4:** Kann die Person den Behelf ergreifen (Befugnis)? Der Drittschuldner (Tatsache): beide, `besteht`; andere Personen regelt Abs 4 nicht. Die Anzeige ist ein Antrag auf Einstellung nach § 39 Abs 2 (`behelf294_einstellung39`).
    * @key p294/abs4 -/
def behelf294 (drittschuldner : Bool) : Behelf294 → Ausgang
  | _ => if drittschuldner then .besteht else .nichtGeregelt

/-- Ein Umstand, der nach der Rechtsprechung bei der Bewilligung der Forderungsexekution zu beachten ist. -/
inductive Umstand294 where
  /-- Ob die Forderung besteht oder die Exekutionsbeschränkung übersteigt, ist ungeklärt (OGH RS0000085, RS0000122). -/
  | bestandZweifelhaft
  /-- Aus dem Exekutionsantrag oder den Akten des Gerichts geht das Nichtbestehen hervor (OGH RS0084555). -/
  | nichtbestehenErsichtlich
  /-- Der Drittschuldner wohnt im Ausland oder hat dort seinen Sitz (OGH RS0106937, RS0106938). -/
  | drittschuldnerImAusland
  deriving DecidableEq, Repr

/-- **§ 294 Abs 1 Satz 1 (Bewilligung, je Sicht):** Ist der Antrag auf Forderungsexekution wegen des Umstands abzuweisen? Nach dem **Wortlaut** sagt § 294 nichts (‚nicht geregelt‘). Nach der **Rechtsprechung**: bei zweifelhaftem Bestand und bei einem Drittschuldner im Ausland nicht (`ausgeschlossen`, ‚keine Abweisung‘), bei ersichtlichem Nichtbestehen `besteht`.
    * @key p294/abs1/satz1 -/
def abweisungNach294 (s : Sicht5b) (u : Umstand294) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => match u with
    | .nichtbestehenErsichtlich => .besteht
    | _ => .ausgeschlossen

/-- **§ 294 Abs 1 Satz 1 (Bewilligung, beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p294/abs1/satz1 -/
def abweisung294 (u : Umstand294) : Ausgang :=
  beide5b (abweisungNach294 .wortlaut u) (abweisungNach294 .rechtsprechung u)

/-! ## Anfrage beim Dachverband (§ 295) -/

/-- **§ 295 Abs 1 Satz 1, Z 1, Z 2, Schlussteil Satz 1:** Hat das Exekutionsgericht den Dachverband um Bekanntgabe zu ersuchen? Hat der Gläubiger Exekution auf Bezüge ohne Drittschuldner (Z 1) oder ohne Nennung der Forderungen (Z 2) beantragt, das Geburtsdatum angegeben, und ist der Verpflichtete eine natürliche Person (Tatsachen): `besteht`; sonst ‚nicht geregelt‘ (‚wenn‘ ohne ‚nur‘). Eine Wartezeit kennt Abs 1 nicht.
    * @key p295/abs1/satz1
    * @key p295/abs1/z1
    * @key p295/abs1/z2
    * @key p295/abs1/s1/satz1 -/
def anfrage295 (z1 z2 geburtsdatum natuerlichePerson : Bool) : Ausgang :=
  if (z1 || z2) && geburtsdatum && natuerlichePerson then .besteht else .nichtGeregelt

/-- **§ 295 Abs 1 Schlussteil Satz 2:** Hat das Gericht mit den Zustellungen nach § 294 an Verpflichteten und Drittschuldner vorzugehen? Gibt der Dachverband den Drittschuldner bekannt und hat der Gläubiger auf die Pfändung gegen ihn nicht verzichtet (Tatsachen; ob der Verzicht zulässig ist, regelt § 19, `Exekutionspaket19.verzicht19`): `besteht`; sonst ‚nicht geregelt‘.
    * @key p295/abs1/s1/satz2 -/
def zustellungen295 (bekanntgegeben verzichtet : Bool) : Ausgang :=
  if bekanntgegeben && !verzichtet then .besteht else .nichtGeregelt

/-- **§ 295 Abs 2 (je Sicht):** Hat das Gericht am Tag eine neuerliche Auskunft einzuholen? Nur auf Antrag des Gläubigers oder Ersuchen des Verwalters und solange das Verfahren weder eingestellt noch durch vollständige Befriedigung beendet ist (Tatsachen); sonst ‚nicht geregelt‘. Dann zählt, ob seit der letzten Abfrage mehr als drei Monate vergangen sind (`Kontenschutz292i.abgelaufen292i` ab dem Tag drei Monate danach, an ihm `offen`) oder glaubhaft gemacht ist (Wertung), dass der Verpflichtete einen Bezug im Sinne des § 289 Abs 3 erworben hat (`Forderungen289.bezug289`). Nach dem **Wortlaut** folgt daraus die Pflicht (‚wenn‘ ohne ‚nur‘, sonst ‚nicht geregelt‘), nach der **Rechtsprechung** (LG für ZRS Wien RWZ0000222) ist die Anfrage sonst gesperrt (`ausgeschlossen`). Ein Tag vor der letzten Abfrage: `none`.
    * @key p295/abs2 -/
def neuerlichNach295 (s : Sicht5b) (antrag laufend : Bool) (letzte : KalenderTag) (glaubhaft : Wertung)
    (geldleistung : Bool) (regelmaessig : Wertung) (tag : KalenderTag) : Option Ausgang :=
  if tag.val.toTag < letzte.val.toTag then none
  else if !(antrag && laufend) then some .nichtGeregelt
  else
    let w := Wertung.oder (abgelaufen292i (Datum.plusMonate letzte.val 3).toTag tag)
      (Wertung.und glaubhaft (Forderungen289.bezug289 geldleistung regelmaessig))
    match s with
    | .wortlaut => some (folgeWenn w)
    | .rechtsprechung => some (match w with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-- **§ 295 Abs 2 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `neuerlichNach295`.
    * @key p295/abs2 -/
def neuerlich295 (antrag laufend : Bool) (letzte : KalenderTag) (glaubhaft : Wertung)
    (geldleistung : Bool) (regelmaessig : Wertung) (tag : KalenderTag) : Option Ausgang :=
  match neuerlichNach295 .wortlaut antrag laufend letzte glaubhaft geldleistung regelmaessig tag,
    neuerlichNach295 .rechtsprechung antrag laufend letzte glaubhaft geldleistung regelmaessig tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- Wer nach § 295 Abs 3 und Abs 5 Satz 2 Auskunft gibt. -/
inductive Auskunft295 where
  /-- Die Meldebehörde (Abs 3); ob die Person einen Exekutionstitel oder eine Ablichtung vorlegt (Tatsache). -/
  | meldebehoerde (titelVorgelegt : Bool)
  /-- Sozialversicherungsträger und Dachverband (Abs 5 Satz 2); ob ein Gericht nach Abs 1 oder 2 angefragt hat (Tatsache). -/
  | sozialversicherung (angefragt : Bool)
  deriving DecidableEq, Repr

/-- **§ 295 Abs 3 und Abs 5 Satz 2:** Trifft die Stelle die Pflicht zur Auskunft (Geburtsdatum aus dem Melderegister bzw. die Informationen nach Abs 1)? Bei Vorlage des Titels bzw. auf Anfrage `besteht`; sonst ‚nicht geregelt‘.
    * @key p295/abs3
    * @key p295/abs5/satz2 -/
def auskunft295 : Auskunft295 → Ausgang
  | .meldebehoerde t => if t then .besteht else .nichtGeregelt
  | .sozialversicherung a => if a then .besteht else .nichtGeregelt

/-- **§ 295 Abs 4 mit § 47 Abs 1 Z 2:** Hat das Gericht mit dem Verpflichteten ein Vermögensverzeichnis aufzunehmen? Die Voraussetzungen des § 47 Abs 1 Z 2 rechnet `Vermoegensverzeichnis47.z2_47` (die Forderungsexekution nach § 295 ist hier gegeben; Anfrage ohne positives Ergebnis, Erlös im Jahr und Forderung in Cent). Liegen sie vor, ist kein Vollzugsversuch bei der Fahrnisexekution durchzuführen und ist der Verpflichtete ordnungsgemäß geladen (Tatsachen): `besteht`; sonst ‚nicht geregelt‘. Forderung 0 Cent: `none` (wie `Vermoegensverzeichnis47.z2_47`).
    * @key p295/abs4 -/
def verzeichnis295 (anfrageNichtPositiv : Bool) (erloesImJahr forderung : Nat) (vollzugsversuch geladen : Bool) : Option Ausgang :=
  (Vermoegensverzeichnis47.z2_47 true anfrageNichtPositiv erloesImJahr forderung).map fun z =>
    if vollzugsversuch || !geladen then .nichtGeregelt else folgeWenn z

/-! ## Sperre nach Fahrnisexekution (§ 296) -/

/-- **§ 296 (je Sicht):** Darf eine Exekution nach § 295 (Tatsache) am Tag bewilligt werden, nachdem eine Exekution auf bewegliche Sachen bewilligt wurde (Tag)? ‚nur dann …, wenn seit Bewilligung ein Jahr vergangen ist‘ (`Kontenschutz292i.abgelaufen292i`, Jahrestag `offen`) ‚oder der betreibende Gläubiger glaubhaft macht, dass er erst nach seinem Antrag … erfahren hat‘ (Wertung): notwendige Bedingung (fehlt sie, `ausgeschlossen`; sonst ‚nicht geregelt‘). Nach dem **Wortlaut** nach jeder Fahrnisexekution, nach der **Rechtsprechung** (LG für ZRS Wien RWZ0000223) nur nach einer zur Hereinbringung derselben Forderung (Tatsache); sonst ‚nicht geregelt‘. Ohne Fahrnisexekution oder ohne Exekution nach § 295 sagt § 296 nichts. Ein Tag vor der Bewilligung der Fahrnisexekution: `none`.
    * @key p296/t1 -/
def bewilligungNach296 (s : Sicht5b) (nach295 : Bool) (fahrnis : Option KalenderTag) (dieselbeForderung : Bool)
    (spaeterErfahren : Wertung) (tag : KalenderTag) : Option Ausgang :=
  match fahrnis with
  | none => some .nichtGeregelt
  | some b =>
    if tag.val.toTag < b.val.toTag then none
    else if !nach295 || (s == .rechtsprechung && !dieselbeForderung) then some .nichtGeregelt
    else some (notwendigeBedingung (Wertung.oder (abgelaufen292i (Datum.plusJahre b.val 1).toTag tag) spaeterErfahren))

/-- **§ 296 (beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`. `none` wie `bewilligungNach296`.
    * @key p296/t1 -/
def bewilligung296 (nach295 : Bool) (fahrnis : Option KalenderTag) (dieselbeForderung : Bool)
    (spaeterErfahren : Wertung) (tag : KalenderTag) : Option Ausgang :=
  match bewilligungNach296 .wortlaut nach295 fahrnis dieselbeForderung spaeterErfahren tag,
    bewilligungNach296 .rechtsprechung nach295 fahrnis dieselbeForderung spaeterErfahren tag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-! ## Öffentliche Drittschuldner (§ 297) -/

/-- **§ 297 Abs 1 Satz 1:** Ist das Zahlungsverbot dem Empfänger zuzustellen? Bei einer juristischen Person des öffentlichen Rechts als Drittschuldner: der anweisenden Stelle `besteht`, dem Liquidierungsorgan auf Antrag des Gläubigers (Tatsache) `besteht`; sonst ‚nicht geregelt‘. Bei einem privaten Drittschuldner sagt § 297 nichts.
    * @key p297/abs1/satz1 -/
def zustellung297 (d : Drittschuldner294) (antrag : Bool) : Empfaenger294 → Ausgang
  | e =>
    match d, e with
    | .oeffentlich, .anweisendeStelle => .besteht
    | .oeffentlich, .liquidierungsorgan => if antrag then .besteht else .nichtGeregelt
    | _, _ => .nichtGeregelt

/-- **§ 297 Abs 1 Satz 3:** Hat der Gläubiger das Liquidierungsorgan anzugeben? Will er die Zustellung an das Organ (Antrag, Tatsache): `besteht` (die Angabe obliegt ihm); sonst ‚nicht geregelt‘.
    * @key p297/abs1/satz3 -/
def angabe297 (antrag : Bool) : Ausgang :=
  if antrag then .besteht else .nichtGeregelt

/-- Was das Gericht tut, wenn im Antrag die anweisende Stelle nicht angegeben ist (OGH RS0003857). -/
inductive Massnahme297 where
  /-- Die Beseitigung des Formmangels anordnen (Verbesserung). -/
  | verbesserung
  /-- Die Zustellverfügung von Amts wegen treffen. -/
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- **§ 297 Abs 1 Satz 1 (fehlende Angabe, je Sicht):** Hat das Gericht die Maßnahme zu treffen, wenn die anweisende Stelle im Antrag nicht angegeben ist? Nach dem **Wortlaut** sagt § 297 nichts. Nach der **Rechtsprechung** (OGH RS0003857, mit RS0003879): kennt das Gericht die Stelle (Tatsache), die Zustellung von Amts wegen, sonst die Verbesserung (`besteht`); die jeweils andere Maßnahme regelt der Rechtssatz nicht.
    * @key p297/abs1/satz1 -/
def fehlendeAngabeNach297 (s : Sicht5b) (gerichtKennt : Bool) (m : Massnahme297) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung =>
    if (m == .vonAmtsWegen) == gerichtKennt then .besteht else .nichtGeregelt

/-- **§ 297 Abs 1 Satz 1 (fehlende Angabe, beide Sichten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p297/abs1/satz1 -/
def fehlendeAngabe297 (gerichtKennt : Bool) (m : Massnahme297) : Ausgang :=
  beide5b (fehlendeAngabeNach297 .wortlaut gerichtKennt m) (fehlendeAngabeNach297 .rechtsprechung gerichtKennt m)

/-- **§ 297 Abs 2:** Hat der Empfänger das Zahlungsverbot und den Auftrag zur Drittschuldnererklärung an die anweisende Stelle weiterzuleiten? Ergibt sich aus den Angaben im Antrag, dass er nicht anweisende Stelle ist, kennt er die anweisende Stelle und gehören beide zur selben juristischen Person des öffentlichen Rechts (Tatsachen): `besteht`; sonst ‚nicht geregelt‘.
    * @key p297/abs2 -/
def weiterleitung297 (ersichtlichNichtAnweisend kenntStelle dieselbePerson : Bool) : Ausgang :=
  if ersichtlichNichtAnweisend && kenntStelle && dieselbePerson then .besteht else .nichtGeregelt

/-! ## Handpfand (§ 298) -/

/-- **§ 298 Satz 1 mit § 259:** Ist das für die gepfändete Forderung bestellte Handpfand in Verwahrung zu nehmen? Ist ein Handpfand bestellt und beantragt der Gläubiger die Verwahrung (Tatsachen), rechnet `Verwahrung258.verwahrung259` auf Antrag (der Transport muss möglich sein), mit der Eignung zum gerichtlichen Erlag (Wertung) als Eingabe; auf Antrag liest § 259 sie nicht, sie wird nur durchgereicht, damit keine feste Wertung das Ergebnis bestimmt. Sonst sagt Satz 1 nichts.
    * @key p298/t1/satz1 -/
def verwahrung298 (handpfand antrag : Bool) (erlagGeeignet : Wertung) (transportNoetig transportBereit : Bool) : Ausgang :=
  if handpfand && antrag then Verwahrung258.verwahrung259 true erlagGeeignet transportNoetig transportBereit
  else .nichtGeregelt

/-- Wann der Antrag auf Verwahrung des Handpfands gestellt wird (§ 298 Satz 2). -/
inductive Antrag298 where
  /-- Verbunden mit dem Antrag auf Bewilligung der Forderungspfändung. -/
  | verbunden
  /-- Abgesondert nach Bewilligung der Pfändung; ob beim Exekutionsgericht (Tatsache). -/
  | nachBewilligung (beimExekutionsgericht : Bool)
  /-- Abgesondert vor Bewilligung der Pfändung. -/
  | vorBewilligung
  deriving DecidableEq, Repr

/-- **§ 298 Satz 2:** Kann der Antrag so gestellt werden (Befugnis)? Verbunden oder abgesondert nach Bewilligung beim Exekutionsgericht: `besteht`; sonst ‚nicht geregelt‘ (‚kann‘ ohne ‚nur‘).
    * @key p298/t1/satz2 -/
def antrag298 : Antrag298 → Ausgang
  | .verbunden => .besteht
  | .nachBewilligung g => if g then .besteht else .nichtGeregelt
  | .vorBewilligung => .nichtGeregelt

/-! ## Sätze -/

/-- **§ 294 Abs 3 Satz 1 und § 65 Abs 3 AbgEO (für alle Eingaben):** Bei einer einzigen Zustellung an einen privaten Drittschuldner ist die Pfändung nach jeder Lesart am selben Tag bewirkt wie nach `AbgEO.Forderungen.gepfaendetAm`, gleich wann das Verfügungsverbot zugeht. -/
theorem bewirkt294_abgeo (l : Lesart294) (t : KalenderTag) (v : Option Nat) :
    (bewirktAm294 l .privat [⟨.drittschuldner, .zustellung, t⟩]).map (fun x => x.val.toTag) =
      AbgEO.Forderungen.gepfaendetAm (some t.val.toTag) v := by
  simp [bewirktAm294, zaehlt294, massgeblich294, frueheste294, AbgEO.Forderungen.gepfaendetAm]

/-- **§ 294 Abs 3 und § 297 Abs 1 Satz 2 (Grenzen):** Privat: Zustellung am 7. 12. 2026, am 6. 12. nicht gepfändet, am 7. 12. gepfändet. Konzern: Zustellung an ein Konzernunternehmen am 1. 12., Weiterleitung an den Schuldner am 3. 12.: am 2. 12. nicht, ab 3. 12. offen (Lesart), mit späterer Zustellung am 10. 12. dort gepfändet. Öffentlich: Zustellung an das Liquidierungsorgan am 1. 12. und an die anweisende Stelle am 4. 12.: am 3. 12. nicht, am 4. 12. gepfändet. Mehrere Zustellungen: es zählt die früheste. Je Lesart: die Weiterleitung allein bewirkt die Pfändung nur nach `Lesart294.auchWeiterleitung`. -/
theorem gepfaendet294_grenzen :
    gepfaendet294 .privat [⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] (kt 2026 12 6) = .nein ∧
    gepfaendet294 .privat [⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] (kt 2026 12 7) = .ja ∧
    gepfaendet294 .privat [⟨.andere, .zustellung, kt 2026 12 1⟩, ⟨.drittschuldner, .weiterleitung, kt 2026 12 3⟩] (kt 2026 12 2) = .nein ∧
    gepfaendet294 .privat [⟨.andere, .zustellung, kt 2026 12 1⟩, ⟨.drittschuldner, .weiterleitung, kt 2026 12 3⟩] (kt 2026 12 3) = .offen ∧
    gepfaendet294 .privat [⟨.andere, .zustellung, kt 2026 12 1⟩, ⟨.drittschuldner, .weiterleitung, kt 2026 12 3⟩,
      ⟨.drittschuldner, .zustellung, kt 2026 12 10⟩] (kt 2026 12 10) = .ja ∧
    gepfaendet294 .oeffentlich [⟨.liquidierungsorgan, .zustellung, kt 2026 12 1⟩, ⟨.anweisendeStelle, .zustellung, kt 2026 12 4⟩] (kt 2026 12 3) = .nein ∧
    gepfaendet294 .oeffentlich [⟨.liquidierungsorgan, .zustellung, kt 2026 12 1⟩, ⟨.anweisendeStelle, .zustellung, kt 2026 12 4⟩] (kt 2026 12 4) = .ja ∧
    gepfaendet294 .oeffentlich [⟨.drittschuldner, .zustellung, kt 2026 12 1⟩] (kt 2026 12 4) = .nein ∧
    gepfaendet294 .privat [⟨.drittschuldner, .zustellung, kt 2026 12 10⟩, ⟨.drittschuldner, .zustellung, kt 2026 12 7⟩] (kt 2026 12 8) = .ja ∧
    bewirktAm294 .nurZustellung .privat [⟨.drittschuldner, .weiterleitung, kt 2026 12 3⟩] = none ∧
    bewirktAm294 .auchWeiterleitung .privat [⟨.drittschuldner, .weiterleitung, kt 2026 12 3⟩] = some (kt 2026 12 3) := by
  decide

/-- **§ 294 Abs 3 Satz 1, § 297 Abs 1 Satz 2 (für alle Eingaben):** Ohne Zugang an den maßgeblichen Empfänger ist nichts gepfändet. -/
theorem gepfaendet294_ohne_zugang (d : Drittschuldner294) (zs : List Zugang294) (tag : KalenderTag)
    (h : ∀ z ∈ zs, z.an ≠ massgeblich294 d) : gepfaendet294 d zs tag = .nein := by
  have hf : ∀ l, zs.filter (zaehlt294 l d) = [] := by
    intro l
    rw [List.filter_eq_nil_iff]
    intro z hz
    simp [zaehlt294, h z hz]
  simp [gepfaendet294, bewirktAm294, hf, frueheste294, stand294]

/-- **§ 294 Abs 3 Satz 1 (für alle Eingaben):** Ist die Forderung an einem Tag gepfändet, ist sie es an jedem späteren. -/
theorem gepfaendet294_bleibt (d : Drittschuldner294) (zs : List Zugang294) (t t' : KalenderTag)
    (h : gepfaendet294 d zs t = .ja) (ht : t.val.toTag ≤ t'.val.toTag) : gepfaendet294 d zs t' = .ja := by
  have bleibt : ∀ b : Option KalenderTag, stand294 b t = .ja → stand294 b t' = .ja := by
    intro b hb
    cases b with
    | none => simp [stand294] at hb
    | some x =>
      simp only [stand294] at hb ⊢
      by_cases hx : x.val.toTag ≤ t.val.toTag
      · have : x.val.toTag ≤ t'.val.toTag := by omega
        simp [this, Wertung.ofBool]
      · simp [hx, Wertung.ofBool] at hb
  unfold gepfaendet294 at h ⊢
  simp only at h ⊢
  split at h
  · rename_i heq
    have h2 := heq.symm.trans h
    simp [bleibt _ h, bleibt _ h2]
  · cases h

/-- **§ 294 Abs 1 (Beispiele):** Bei Bewilligung sind Zahlungs- und Verfügungsverbot und die Mitteilung anzuordnen; der Auftrag nach Satz 3 bei einem Arbeitseinkommen (§ 290a Abs 1 Z 1), bei einer Forderung außerhalb des § 290a nicht geregelt; ohne Bewilligung nicht geregelt. -/
theorem anordnung294_beispiele :
    anordnung294 true none .zahlungsverbot = .besteht ∧
    anordnung294 true none .verfuegungsverbot = .besteht ∧
    anordnung294 true none .mitteilungPfandrecht = .besteht ∧
    anordnung294 true none .auftragUnterhalt = .nichtGeregelt ∧
    anordnung294 true (some (.leistung .z1)) .auftragUnterhalt = .besteht ∧
    anordnung294 false (some (.leistung .z1)) .auftragUnterhalt = .nichtGeregelt ∧
    anordnung294 false none .zahlungsverbot = .nichtGeregelt := by
  decide

/-- **§ 294 Abs 1 Satz 5 (Beispiele):** Das Zahlungsverbot ist mit Zustellnachweis zuzustellen, an einen Ersatzempfänger zulässig (offen bei einem als Gegner beteiligten Ersatzempfänger nach § 16 Abs 2 ZustG); für andere Schriftstücke sagt Satz 5 nichts. -/
theorem zustellung294_beispiele :
    nachweis294 true = .besteht ∧ nachweis294 false = .nichtGeregelt ∧
    ersatzempfaenger294 true true false false = .besteht ∧
    ersatzempfaenger294 true true true true = .offen ∧
    ersatzempfaenger294 false true false false = .nichtGeregelt := by
  decide

/-- **§ 294 Abs 2 und Abs 3 Satz 2 und 3 (Beispiele):** Pflichten des Verwalters nur bei Bestellung und für seine Forderungen; Weiterleitung im Konzern nur, wenn der Empfänger nicht Schuldner ist und der Schuldner im selben Konzern; nach der Weiterleitung die Verständigung. -/
theorem verwalter294_beispiele :
    verwalter294 true (.mitteilung true) = .besteht ∧ verwalter294 true (.mitteilung false) = .nichtGeregelt ∧
    verwalter294 false (.mitteilung true) = .nichtGeregelt ∧
    verwalter294 true (.verstaendigung true) = .besteht ∧ verwalter294 true (.verstaendigung false) = .nichtGeregelt ∧
    aufforderung294 true true = .besteht ∧ aufforderung294 true false = .nichtGeregelt ∧
    aufforderung294 false true = .nichtGeregelt ∧
    weiterleitung294 true true true = .besteht ∧ weiterleitung294 true false true = .nichtGeregelt ∧
    weiterleitung294 true true false = .nichtGeregelt ∧ weiterleitung294 false true true = .nichtGeregelt ∧
    verstaendigung294 true = .besteht ∧ verstaendigung294 false = .nichtGeregelt := by
  decide

/-- **§ 294 Abs 4 und § 39 Abs 2 (für jede Sicht):** Der Drittschuldner kann anzeigen, und seine Anzeige bei einer Geldforderungsexekution ist ein Antrag nach `Einstellung39.antrag39`; andere Personen regelt Abs 4 nicht. -/
theorem behelf294_einstellung39 (s : Sicht5b) (b : Behelf294) :
    behelf294 true .anzeige = folgeWenn (Einstellung39.antrag39 s (.anzeigeDrittschuldner true)) ∧
    behelf294 false b = .nichtGeregelt := by
  cases b <;> simp [behelf294, Einstellung39.antrag39, folgeWenn, Wertung.ofBool]

/-- **§ 294 (Bewilligung, Beispiele):** Zweifelhafter Bestand und Drittschuldner im Ausland: nach dem Wortlaut nicht geregelt, nach der Rechtsprechung keine Abweisung, zusammen offen; ersichtliches Nichtbestehen: nach der Rechtsprechung abzuweisen, zusammen offen. -/
theorem abweisung294_beispiele :
    abweisungNach294 .rechtsprechung .bestandZweifelhaft = .ausgeschlossen ∧
    abweisungNach294 .rechtsprechung .drittschuldnerImAusland = .ausgeschlossen ∧
    abweisungNach294 .rechtsprechung .nichtbestehenErsichtlich = .besteht ∧
    abweisungNach294 .wortlaut .nichtbestehenErsichtlich = .nichtGeregelt ∧
    abweisung294 .bestandZweifelhaft = .offen ∧ abweisung294 .nichtbestehenErsichtlich = .offen := by
  decide

/-- **§ 295 Abs 1 (Beispiele):** Antrag nach Z 1 oder Z 2 mit Geburtsdatum gegen eine natürliche Person: anzufragen; ohne Geburtsdatum, gegen eine juristische Person oder ohne Z 1 und Z 2 nicht geregelt. Bekanntgabe ohne Verzicht: Zustellungen nach § 294; mit Verzicht oder ohne Bekanntgabe nicht geregelt. -/
theorem anfrage295_beispiele :
    anfrage295 true false true true = .besteht ∧ anfrage295 false true true true = .besteht ∧
    anfrage295 true false false true = .nichtGeregelt ∧ anfrage295 true false true false = .nichtGeregelt ∧
    anfrage295 false false true true = .nichtGeregelt ∧
    zustellungen295 true false = .besteht ∧ zustellungen295 true true = .nichtGeregelt ∧
    zustellungen295 false false = .nichtGeregelt := by
  decide

/-- **§ 295 Abs 2 (Grenzen):** Letzte Abfrage am 8. 9. 2026; drei Monate danach ist der 8. 12. (Feiertag, keine Verschiebung). Ohne Glaubhaftmachung: am 7. 12. nach dem Wortlaut nicht geregelt, nach der Rechtsprechung gesperrt, zusammen offen; am 8. 12. offen; am 9. 12. Pflicht. Mit glaubhaft gemachtem regelmäßigem Geldbezug sofort Pflicht. Ohne Antrag oder nach Einstellung nicht geregelt; vor der letzten Abfrage unmöglich. -/
theorem neuerlich295_grenzen :
    neuerlichNach295 .wortlaut true true (kt 2026 9 8) .nein true .ja (kt 2026 12 7) = some .nichtGeregelt ∧
    neuerlichNach295 .rechtsprechung true true (kt 2026 9 8) .nein true .ja (kt 2026 12 7) = some .ausgeschlossen ∧
    neuerlich295 true true (kt 2026 9 8) .nein true .ja (kt 2026 12 7) = some .offen ∧
    neuerlich295 true true (kt 2026 9 8) .nein true .ja (kt 2026 12 8) = some .offen ∧
    neuerlich295 true true (kt 2026 9 8) .nein true .ja (kt 2026 12 9) = some .besteht ∧
    neuerlich295 true true (kt 2026 9 8) .ja true .ja (kt 2026 10 1) = some .besteht ∧
    neuerlich295 true true (kt 2026 9 8) .ja false .ja (kt 2026 10 1) = some .offen ∧
    neuerlich295 false true (kt 2026 9 8) .ja true .ja (kt 2026 12 9) = some .nichtGeregelt ∧
    neuerlich295 true false (kt 2026 9 8) .ja true .ja (kt 2026 12 9) = some .nichtGeregelt ∧
    neuerlich295 true true (kt 2026 9 8) .ja true .ja (kt 2026 9 8) = some .besteht ∧
    neuerlich295 true true (kt 2026 9 8) .ja true .ja (kt 2026 9 7) = none := by
  decide

/-- **§ 295 Abs 3, Abs 4 und Abs 5 Satz 2 (Beispiele):** Auskunft der Meldebehörde bei Vorlage des Titels, der Sozialversicherung auf Anfrage. Vermögensverzeichnis: Anfrage ohne positives Ergebnis, kein Vollzugsversuch, geladen: aufzunehmen; mit Vollzugsversuch oder ohne Ladung nicht geregelt; Forderung 0 Cent unmöglich. -/
theorem verzeichnis295_beispiele :
    auskunft295 (.meldebehoerde true) = .besteht ∧ auskunft295 (.meldebehoerde false) = .nichtGeregelt ∧
    auskunft295 (.sozialversicherung true) = .besteht ∧ auskunft295 (.sozialversicherung false) = .nichtGeregelt ∧
    verzeichnis295 true 0 100000 false true = some .besteht ∧
    verzeichnis295 true 0 100000 true true = some .nichtGeregelt ∧
    verzeichnis295 true 0 100000 false false = some .nichtGeregelt ∧
    verzeichnis295 false 200000 100000 false true = some .nichtGeregelt ∧
    verzeichnis295 false 50000 100000 false true = some .besteht ∧
    verzeichnis295 true 0 0 false true = none := by
  decide

/-- **§ 295 Abs 4 (für alle Eingaben):** Fehlen die Voraussetzungen des § 47 Abs 1 Z 2, ist nach Abs 4 kein Verzeichnis aufzunehmen (‚nicht geregelt‘). -/
theorem verzeichnis295_ohne47 (a : Bool) (e f : Nat) (v g : Bool)
    (h : Vermoegensverzeichnis47.z2_47 true a e f = some .nein) :
    verzeichnis295 a e f v g = some .nichtGeregelt := by
  simp [verzeichnis295, h, folgeWenn]

/-- **§ 296 (Grenzen):** Fahrnisexekution bewilligt am 8. 12. 2025, Exekution nach § 295 ohne Glaubhaftmachung: am 7. 12. 2026 ausgeschlossen, am 8. 12. 2026 offen (Jahrestag), am 9. 12. 2026 nicht geregelt; mit Glaubhaftmachung jederzeit nicht geregelt. Andere Forderung: nach dem Wortlaut ausgeschlossen, nach der Rechtsprechung nicht geregelt, zusammen offen. Ohne Fahrnisexekution oder ohne Exekution nach § 295 nicht geregelt; vor der Bewilligung unmöglich. -/
theorem bewilligung296_grenzen :
    bewilligung296 true (some (kt 2025 12 8)) true .nein (kt 2026 12 7) = some .ausgeschlossen ∧
    bewilligung296 true (some (kt 2025 12 8)) true .nein (kt 2026 12 8) = some .offen ∧
    bewilligung296 true (some (kt 2025 12 8)) true .nein (kt 2026 12 9) = some .nichtGeregelt ∧
    bewilligung296 true (some (kt 2025 12 8)) true .ja (kt 2026 1 9) = some .nichtGeregelt ∧
    bewilligungNach296 .wortlaut true (some (kt 2025 12 8)) false .nein (kt 2026 1 9) = some .ausgeschlossen ∧
    bewilligungNach296 .rechtsprechung true (some (kt 2025 12 8)) false .nein (kt 2026 1 9) = some .nichtGeregelt ∧
    bewilligung296 true (some (kt 2025 12 8)) false .nein (kt 2026 1 9) = some .offen ∧
    bewilligung296 true none true .nein (kt 2026 1 9) = some .nichtGeregelt ∧
    bewilligung296 false (some (kt 2025 12 8)) true .nein (kt 2026 1 9) = some .nichtGeregelt ∧
    bewilligung296 true (some (kt 2025 12 8)) true .nein (kt 2025 12 8) = some .ausgeschlossen ∧
    bewilligung296 true (some (kt 2025 12 8)) true .nein (kt 2025 12 7) = none := by
  decide

/-- **§ 297 (Beispiele):** Bei einer juristischen Person des öffentlichen Rechts an die anweisende Stelle, an das Liquidierungsorgan nur auf Antrag (dann obliegt dem Gläubiger die Angabe); bei einem privaten Drittschuldner sagt § 297 nichts. Weiterleitung nur bei Kenntnis und derselben juristischen Person. Fehlende Angabe: nach der Rechtsprechung von Amts wegen, wenn das Gericht die Stelle kennt, sonst Verbesserung. -/
theorem zustellung297_beispiele :
    zustellung297 .oeffentlich false .anweisendeStelle = .besteht ∧
    zustellung297 .oeffentlich true .liquidierungsorgan = .besteht ∧
    zustellung297 .oeffentlich false .liquidierungsorgan = .nichtGeregelt ∧
    zustellung297 .oeffentlich true .drittschuldner = .nichtGeregelt ∧
    zustellung297 .privat true .anweisendeStelle = .nichtGeregelt ∧
    angabe297 true = .besteht ∧ angabe297 false = .nichtGeregelt ∧
    weiterleitung297 true true true = .besteht ∧ weiterleitung297 true false true = .nichtGeregelt ∧
    weiterleitung297 true true false = .nichtGeregelt ∧ weiterleitung297 false true true = .nichtGeregelt := by
  decide

/-- **§ 297 Abs 1 (fehlende Angabe, Beispiele):** Kennt das Gericht die anweisende Stelle: Zustellung von Amts wegen nach der Rechtsprechung, zusammen offen; sonst Verbesserung. Die andere Maßnahme und der Wortlaut: nicht geregelt. -/
theorem fehlendeAngabe297_beispiele :
    fehlendeAngabeNach297 .rechtsprechung true .vonAmtsWegen = .besteht ∧
    fehlendeAngabeNach297 .rechtsprechung true .verbesserung = .nichtGeregelt ∧
    fehlendeAngabeNach297 .rechtsprechung false .verbesserung = .besteht ∧
    fehlendeAngabeNach297 .rechtsprechung false .vonAmtsWegen = .nichtGeregelt ∧
    fehlendeAngabeNach297 .wortlaut true .vonAmtsWegen = .nichtGeregelt ∧
    fehlendeAngabe297 true .vonAmtsWegen = .offen ∧ fehlendeAngabe297 true .verbesserung = .nichtGeregelt := by
  decide

/-- **§ 298 Satz 1 mit § 259 (für alle Eingaben):** Auf Antrag rechnet die Verwahrung des Handpfands wie `Verwahrung258.verwahrung259` auf Antrag, bei jeder Eignung zum Erlag; ohne Antrag oder Handpfand sagt Satz 1 nichts. -/
theorem verwahrung298_259 (e : Wertung) (h tn tb : Bool) :
    verwahrung298 true true e tn tb = Verwahrung258.verwahrung259 true e tn tb ∧
    verwahrung298 h false e tn tb = .nichtGeregelt ∧ verwahrung298 false h e tn tb = .nichtGeregelt := by
  cases h <;> simp [verwahrung298]

/-- **§ 298 (Beispiele):** Auf Antrag in Verwahrung, bei jeder Eignung zum Erlag, nicht wenn ein nötiger Transport nicht bereitsteht; ohne Antrag sagt Satz 1 nichts, auch bei Eignung. Antrag verbunden oder nach Bewilligung beim Exekutionsgericht zulässig; vor Bewilligung abgesondert oder bei einem anderen Gericht nicht geregelt. -/
theorem antrag298_beispiele :
    verwahrung298 true true .nein false false = .besteht ∧
    verwahrung298 true true .offen true true = .besteht ∧
    verwahrung298 true true .ja true false = .ausgeschlossen ∧
    verwahrung298 true false .ja false false = .nichtGeregelt ∧
    antrag298 .verbunden = .besteht ∧ antrag298 (.nachBewilligung true) = .besteht ∧
    antrag298 (.nachBewilligung false) = .nichtGeregelt ∧ antrag298 .vorBewilligung = .nichtGeregelt := by
  decide

end AustrianLawLean.EO.Pfaendung294
