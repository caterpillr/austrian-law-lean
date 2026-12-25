import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Verfahren vor den Bezirksgerichten: Anleitung, Vergleichsversuch, Klage (§§ 431 bis 437 ZPO)

Das Modul erfasst den Dritten Theil der ZPO (Verfahren vor den Bezirksgerichten) bis zur Ladung des Klägers: die Anwendung der Vorschriften der Gerichtshöfe und die Ausübung der Senatsbefugnisse durch den Einzelrichter (§ 431), die Anleitungs- und Belehrungspflicht samt dem Auftrag zur neuerlichen Einbringung eines unverständlichen Schriftsatzes (§ 432), den Vergleichsversuch vor Einbringung der Klage und den Vergleich über eine Mediations- oder Schlichtungsvereinbarung (§§ 433, 433a), das Anbringen zu Protokoll (§ 434), die Behandlung der Klage (§ 435), die Anberaumung am selben Tag (§ 436) und die Ladung des Klägers (§ 437). Die Folgen eines fehlenden oder unrichtigen Rechtsmittelhinweises (§ 432 Abs 2, § 447) stehen hier und werden in `Bezirksgericht443` aufgerufen.

Fassung: RIS, geltende Fassung vom 18. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 431 (`NOR12020569`), § 432 (`NOR40030262`), § 433 (`NOR12020571`), § 433a (`NOR40243673`), § 434 (`NOR40030263`), § 435 (`NOR12020573`), § 436 (`NOR12020574`), § 437 (`NOR40243674`).

Zitate:
* **§ 431 ZPO:**
  * § 431 Abs 1: „Auf das Verfahren vor den Bezirksgerichten finden, sofern nichts anderes bestimmt ist, die Vorschriften über das Verfahren vor den Gerichtshöfen erster Instanz Anwendung.“
  * § 431 Abs 2: „Die durch die Vorschriften des zweiten Theiles für den Senat oder dessen Vorsitzenden begründeten Befugnisse und Obliegenheiten sind im Verfahren vor Bezirksgerichten durch den Einzelrichter auszuüben.“
* **§ 432 ZPO:**
  * § 432 Abs 1: „Der Richter hat Parteien, welche rechtsunkundig und nicht durch Rechtsanwälte vertreten sind, erforderlichenfalls die zur Vornahme ihrer Processhandlungen nöthige Anleitung zu geben und dieselben über die mit ihren Handlungen oder Unterlassungen verbundenen Rechtsfolgen zu belehren.“
  * § 432 Abs 2: „Insbesondere hat der Richter solche Parteien bei Verkündung seiner Entscheidungen auf die Frist, binnen welcher eine Entscheidung durch ein Rechtsmittel angefochten werden kann, und auf die gesetzlichen Bestimmungen, welche die Bestellung eines Rechtsanwalts als Processbevollmächtigten für die Ergreifung des Rechtsmittels vorschreiben, aufmerksam zu machen.“
  * § 432 Abs 3 Satz 1: „Einer Partei, die sich in einem Schriftsatz nicht verständlich auszudrücken vermag, ist unter Setzung einer angemessenen Frist der Auftrag zu erteilen, den Schriftsatz nach Bestellung eines geeigneten Bevollmächtigten, erforderlichenfalls eines Rechtsanwalts, neuerlich einzubringen, andernfalls der Schriftsatz als nicht eingebracht anzusehen ist.“
  * § 432 Abs 3 Satz 2: „§ 84 Abs. 3 gilt sinngemäß.“
* **§ 433 ZPO:**
  * § 433 Abs 1 Satz 1: „Wer eine Klage zu erheben beabsichtigt, ist berechtigt, vor deren Einbringung bei dem Bezirksgerichte des Wohnsitzes des Gegners dessen Ladung zum Zwecke des Vergleichsversuches zu beantragen.“
  * § 433 Abs 1 Satz 2: „An Orten, an welchen mehrere Bezirksgerichte bestehen, kann eine solche Ladung außerdem an alle Personen ergehen, die an diesem Orte, wenngleich außerhalb des Sprengels des zuständigen Bezirksgerichtes, ihren Wohnsitz haben.“
  * § 433 Abs 2: „Gegen die Entscheidung über einen solchen Antrag ist ein Rechtsmittel nicht zulässig.“
* **§ 433a ZPO:**
  * § 433a: „Über den Inhalt der in einem Mediationsverfahren oder in einem Schlichtungsverfahren über Verbraucherstreitigkeiten nach dem Alternative-Streitbeilegung-Gesetz, BGBl. I Nr. 105/2015, über eine Zivilsache erzielten schriftlichen Vereinbarung kann vor jedem Bezirksgericht ein gerichtlicher Vergleich geschlossen werden.“
* **§ 434 ZPO:**
  * § 434 Abs 1: „Die Klage, sowie alle außerhalb der mündlichen Verhandlung vorzubringenden Gesuche, Anträge und Mittheilungen können die Parteien, wenn sie nicht durch Rechtsanwalt vertreten sind, zu Protokoll anbringen.“
  * § 434 Abs 2: „Klagen und Widersprüche gegen ein Versäumungsurteil können von einer Partei auch beim Bezirksgericht ihres Aufenthalts mündlich zu Protokoll erklärt werden; dieses Bezirksgericht hat das Protokoll dem Prozeßgericht unverzüglich zu übersenden.“
* **§ 435 ZPO:**
  * § 435 Abs 1: „Wenn die schriftlich überreichte Klage nach Ansicht des Richters in irgend einem Punkte einer Ergänzung oder Aufklärung bedarf, oder wenn sich gegen die Einleitung des Verfahrens Bedenken ergeben, hat der Richter dem Kläger, wenn derselbe nicht durch einen Rechtsanwalt vertreten ist, vor Erledigung der Klage, zu den entsprechenden Vervollständigungen oder Richtigstellungen die nöthige Anleitung zu geben.“
  * § 435 Abs 2 Satz 1: „Erscheint die mündlich zu Protokoll gegebene Klage wegen Unzulässigkeit des Rechtsweges, Unzuständigkeit des Gerichtes, wegen Mangels der persönlichen Befugnis zur Klage oder wegen mangelnder Processfähigkeit des Beklagten unzulässig, so ist hierüber dem Kläger mündlich oder auf Verlangen schriftlich Belehrung zu ertheilen.“
  * § 435 Abs 2 Satz 2: „Ebenso ist, wenn die Klage offenbar unbegründet erscheint, dem Kläger mündlich eine angemessene Belehrung zu ertheilen.“
  * § 435 Abs 2 Satz 3: „Die Aufnahme der Klage darf jedoch nicht verweigert werden, wenn der Kläger trotz der Belehrung auf der Protokollirung besteht.“
* **§ 436 ZPO:**
  * § 436: „Die Tagsatzung zur mündlichen Verhandlung über die Klage kann in dringenden Fällen und insbesondere bei Klagen wegen Besitzstörung auf den nämlichen Tag anberaumt werden, an welchem die Klage bei Gericht angebracht wurde.“
* **§ 437 ZPO:**
  * § 437 Satz 1: „Der Kläger ist durch Zustellung einer Ausfertigung des über die Klage ergehenden Beschlusses mit der Aufforderung zur mündlichen Verhandlung zu laden, die während der Verhandlung in Augenschein zu nehmenden Gegenstände und die sich auf den Rechtsstreit beziehenden, dem Gerichte noch nicht vorliegenden Urkunden zur Tagsatzung mitzubringen.“
  * § 437 Satz 2: „In der Ladung ist dem Kläger bekannt zu geben, welche Nachtheile das Gesetz mit dem Versäumen der Tagsatzung verbindet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 18. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 431 (1 Treffer), § 432 (32 Treffer), § 433 (8 Treffer), § 433a (0 Treffer), § 434 (8 Treffer), § 435 (2 Treffer), § 436 (0 Treffer), § 437 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 431, OGH **RS0108043** (`ECLI:AT:OGH0002:1997:RS0108043`, 3Ob87/97h; 3Ob208/97b; 1997-11-12): »Die Wiedereinsetzung gegen die Versäumung der Frist zum Widerspruch ist zulässig.« Einordnung: Die Wiedereinsetzung gegen die Versäumung der Widerspruchsfrist ist zulässig; modelliert in `wiedereinsetzungNebenWiderspruch` im Modul `Versaeumungsurteil396`.
* § 432, OGH **RS0007245** (`ECLI:AT:OGH0002:1992:RS0007245`, 7Ob1610/92 (7Ob1611/92); 10Ob223/00t; 6Ob116/13x; 5Ob54/18d; 2018-04-10): »Einen Verfahrensmangel könnte nur eine unterlassene oder unvollständige Belehrung oder Anleitung begründen (Fasching ZPR 2. Auflage RZ 655); eine unrichtige (Rechts)belehrung oder Anleitung bewirkt keinen Verfahrensmangel.« Einordnung: Nur eine unterlassene oder unvollständige Belehrung oder Anleitung kann einen Verfahrensmangel begründen, eine unrichtige bewirkt keinen; modelliert in `verfahrensmangelDurchVerstoss`.
* § 432, OGH **RS0036429** (`ECLI:AT:OGH0002:1980:RS0036429`, 1Ob21/80; 1Ob9/81; 3Ob89/86; 2Ob530/88; 6Ob255/03y; 8Ob2/08i; 5Ob26/09y; 1Ob167/10f; 1Ob60/11x; 1Ob28/12t; 4Ob118/13a; 9Ob72/13y; 4Ob26/14y; 1Ob18/18f; 1Ob9/21m; 5Ob236/21y; 8Ob97/25k; 2025-09-30): »Das Gesetz (§ 520 Abs 1 ZPO) ordnet für schriftliche Rekurse ausdrücklich an, dass sie mit der Unterschrift eines Rechtsanwaltes versehen sein müssen; ein Verbesserungsauftrag bei Fehlen einer solchen Unterschrift kann nur darin bestehen, sie nachzuholen. Daraus, dass ein Teil der Rechtsprechung beim Bezirksgericht für eine nicht durch einen Rechtsanwalt vertretene Partei eine zulässige Verbesserung auch darin erblickte, dass der Rekurs dann beim Bezirksgericht zu Protokoll genommen wurde, ist nicht der Schluss zu ziehen, dass auch schon der Verbesserungsauftrag diese Form der Verbesserung erwähnen muss. Jedenfalls ist die Unterlassung eine vertretbare Rechtsauffassung und kann daher keinen Amtshaftungsanspruch begründen.« Einordnung: Für schriftliche Rekurse verlangt § 520 Abs 1 die Unterschrift eines Rechtsanwalts; ein Verbesserungsauftrag kann nur darin bestehen, sie nachzuholen, die unterlassene Erwähnung der Protokollierung beim Bezirksgericht begründet keinen Amtshaftungsanspruch; Rekursrecht und Amtshaftung, nicht modelliert.
* § 432, OGH **RS0036661** (`ECLI:AT:OGH0002:1960:RS0036661`, 4Ob149/59; 6Ob205/11g; 2011-09-14): »Behauptet die durch einen Rechtsanwalt nicht vertretene beklagte Partei auf Grund einer Ladung zur ersten Tagsatzung in einer schriftlichen Eingabe an das Gericht, dass sie infolge ihrer Arbeitslosigkeit und Mittellosigkeit die Kosten für die Zureise zum Verhandlungsort nicht bestreiten könne und den Prozess im Armenrecht führen müsse, so ist dies als Erstreckungsantrag nach § 134 Z 1 ZPO zu behandeln. Der Richter hat überdies zufolge seiner Manuduktionspflicht (§ 432 ZPO) die betreffende Partei über das Armenrecht und die Möglichkeit der Bestellung eines Armenvertreters zu belehren.« Einordnung: Die Behauptung der Mittellosigkeit in einer Eingabe auf eine Ladung ist als Erstreckungsantrag nach § 134 Z 1 zu behandeln und löst die Belehrung über die Verfahrenshilfe aus; Einzelfall der Anleitung, nicht modelliert.
* § 432, OGH **RS0036701** (`ECLI:AT:OGH0002:1964:RS0036701`, 5Ob409/63; 3Ob83/66; 6Ob112/74; 3Ob104/75; 4Ob303/76; 3Ob150/76; 4Ob349/80; 5Ob549/81; 4Ob336/82; 4Ob67/82; 3Ob558/83; 7Ob661/83; 3Ob512/84; 6Ob568/84; 6Ob14/84; 3Ob552/84; 1Ob642/84; 6Ob713/85; 6Ob513/86; 7Ob613/86; 9ObA217/90; 8Ob177/99h; 6Ob289/99i; 8Ob121/01d; 7Ob290/04d; 8Ob66/07z; 3Ob160/07m; 6Ob250/10y; 2Ob163/16h (2Ob209/16y); 7Ob64/18i; 4Ob203/23s; 2023-11-21): »Eine unrichtige Rechtsmittelbelehrung kann die gesetzliche Rechtsmittelfrist nicht verlängern; sie kann aber einen Wiedereinsetzungsgrund bilden.« Einordnung: Eine unrichtige Rechtsmittelbelehrung kann die gesetzliche Rechtsmittelfrist nicht verlängern, sie kann aber einen Wiedereinsetzungsgrund bilden; modelliert in `wirkungDesBelehrungsmangels` und `belehrungsmangelWiedereinsetzungsgrund`.
* § 432, OGH **RS0037335** (`ECLI:AT:OGH0002:1982:RS0037335`, 6Ob742/82; 1Ob666/87; 3Ob119/16w; 9ObA78/18p; 3Ob69/20y; 2020-06-15): »Der vom Berufungsgericht angenommene Verstoß des Erstgerichtes gegen die ihm nach § 432 Abs 1 ZPO obliegende Anleitungspflicht begründet keine Nichtigkeit und darf vom Berufungsgericht nicht wie eine solche von Amts wegen aufgegriffen werden. Die amtswegige Wahrnehmung eines zu Unrecht als Nichtigkeit gewerteten Verfahrensverstoßes stellt einen Mangel der Berufungsentscheidung dar.« Einordnung: Der Verstoß des Erstgerichts gegen die Anleitungspflicht begründet keine Nichtigkeit und darf vom Berufungsgericht nicht wie eine solche von Amts wegen aufgegriffen werden; modelliert in `anleitungsmangelNichtigkeit`.
* § 432, OGH **RS0041478** (`ECLI:AT:OGH0002:1984:RS0041478`, 3Ob512/84; 3Ob187/14t; 4Ob194/14d; 9Ob41/17w; 3Ob150/17f; 2018-01-24): »Durch eine unrichtige Rechtsmittelbelehrung wird ein Rechtsmittel, das vom Gesetz ausgeschlossen ist, nicht zulässig.« Einordnung: Durch eine unrichtige Rechtsmittelbelehrung wird ein vom Gesetz ausgeschlossenes Rechtsmittel nicht zulässig; modelliert in `wirkungDesBelehrungsmangels`.
* § 432, OGH **RS0041485** (`ECLI:AT:OGH0002:1989:RS0041485`, 2Ob507/89; 6Ob47/04m; 6Ob250/10y; 7Ob206/13i (7Ob207/13m); 4Ob203/23s; 5Ob212/24y; 5Ob79/26t; 2026-10-01): »Das Fehlen einer Rechtsmittelbelehrung hat auf das Wirksamwerden eines Beschlusses keinen Einfluss.« Einordnung: Das Fehlen einer Rechtsmittelbelehrung hat auf das Wirksamwerden eines Beschlusses keinen Einfluss; modelliert in `wirkungDesBelehrungsmangels`.
* § 432, OGH **RS0048529** (`ECLI:AT:OGH0002:1976:RS0048529`, 6Ob524/76; 1Ob602/78; 5Ob794/81; 3Ob646/82; 3Ob575/85; 8Ob602/85; 1Ob562/86; 6Ob540/90; 1Ob83/04v; 6Ob105/07w; 10Ob35/08g; 6Ob115/08t; 5Ob143/08b; 5Ob265/09w; 1Ob18/09t; 2Ob9/10b; 3Ob19/11g (3Ob37/11d); 3Ob46/11b; 3Ob119/16w; 4Ob179/17b; 2017-10-24): »Die Unterlassung der Belehrungspflicht begründet den Revisionsgrund des § 503 Z 2 ZPO und nicht des § 503 Z 4 ZPO.« Einordnung: Die Unterlassung der Belehrungspflicht begründet den Revisionsgrund des § 503 Z 2, nicht den der Z 4; in der Beschreibung von `anleitungsmangelNichtigkeit` erwähnt, der Revisionsgrund selbst nicht modelliert.
* § 432, OGH **RS0080096** (`ECLI:AT:OGH0002:1995:RS0080096`, 1Ob589/95; 7Ob90/05v; 5Ob143/08b; 1Ob18/09t; 2Ob9/10b; 2Ob174/19f; 2019-12-17): »Die Pflicht des Gerichts zur Erteilung von Verbesserungsaufträgen ist ein wesentlicher Teil der Anleitungs- und Belehrungspflicht im Rahmen der materiellen Prozessleitungspflicht eines Richters. Die Verbesserungspflicht besteht unter anderem bei Formgebrechen, zu welchen auch der Mangel einer Anwaltsunterschrift in Prozessen mit Anwaltspflicht gehört.« Einordnung: Die Pflicht zum Verbesserungsauftrag ist Teil der Anleitungs- und Belehrungspflicht und besteht auch bei Formgebrechen wie der fehlenden Anwaltsunterschrift; die Verbesserung nach §§ 84, 85 ist im Modul `SchriftsatzVerbesserung` abgebildet, hier nur der Auftrag zur neuerlichen Einbringung (`verbesserungsauftragErteilen`).
* § 432, OGH **RS0109747** (`ECLI:AT:OGH0002:1956:RS0109747`, 2Ob97/56; 5Ob220/62; 6Ob258/63; 5Ob409/63; 6Ob588/78; 5Ob751/81; 6Ob310/02k; 3Ob224/04v; 7Ob290/04d; 10ObS43/07g; 6Ob250/10y; 6Ob26/15i; 2Ob163/16h (2Ob209/16y); 4Ob203/23s; 2023-11-21): »Sollte entgegen der Vorschrift der §§ 432 Abs 2 und 447 ZPO dem Beklagten keine Rechtsmittelbelehrung erteilt worden sein, würde diese Unterlassung an der Verspätung der Berufung nichts ändern, doch könnte dies allenfalls einen Wiedereinsetzungsgrund bilden.« Einordnung: Fehlt entgegen §§ 432 Abs 2 und 447 die Rechtsmittelbelehrung, ändert das an der Verspätung der Berufung nichts, könnte aber einen Wiedereinsetzungsgrund bilden; modelliert in `wirkungDesBelehrungsmangels` und `belehrungsmangelWiedereinsetzungsgrund`.
* § 433, OGH **RS0000106** (`ECLI:AT:OGH0002:1955:RS0000106`, 2Ob414/55; 1955-06-29): »Im außerstreitigen Verfahren geschlossene Vergleiche sind ebenso wie Vergleiche nach § 433 ZPO. Exekutionstitel nach § 1 Z 5 EO.« Einordnung: Im außerstreitigen Verfahren geschlossene Vergleiche sind wie Vergleiche nach § 433 Exekutionstitel nach § 1 Z 5 EO; Exekutionsrecht, nicht modelliert.
* § 433, OGH **RS0029729** (`ECLI:AT:OGH0002:1980:RS0029729`, 4Ob45/79; 1980-03-04): »In der Antragstellung nach § 433 ZPO ist noch keine "gerichtliche Geltendmachung" von Ersatzansprüchen gelegen.« Einordnung: Der Antrag nach § 433 ist noch keine gerichtliche Geltendmachung von Ersatzansprüchen; Verjährungsrecht, nicht modelliert.
* § 433, OGH **RS0035609** (`ECLI:AT:OGH0002:1978:RS0035609`, 1Ob594/78; 3Ob50/83; 1983-06-15): »Im Verfahren nach § 433 ZPO herrscht kein Anwaltszwang, selbst wenn die Rechtssache, falls im Klageweg über sie zu entscheiden wäre, in die Zuständigkeit des Gerichtshofes fiele. In Ehesachen gilt für den Vergleich über die vermögensrechtliche Ansprüche nichts anderes.« Einordnung: Im Verfahren nach § 433 herrscht kein Anwaltszwang, auch nicht in Ehesachen für den Vergleich über vermögensrechtliche Ansprüche; modelliert in `anwaltszwangImVerfahrenNach433`.
* § 433, OGH **RS0035637** (`ECLI:AT:OGH0002:1983:RS0035637`, 3Ob50/83; 1983-06-15): »Ein Grundsatz, daß ein Vergleichsabschluß vor Gericht nur zwischen allseits unvertretenen oder allseits anwaltlich vertretenen Parteien möglich sei, ist dem Gesetz nicht zu entnehmen. In den Fällen, wo ein Vergleich ohne Beteiligung eines Anwaltes abgeschlossen werden kann (zB bei der ersten Tagsatzung, im Rahmen des § 433 ZPO, in Rechtsstreiten, in denen an und für sich kein Anwaltszwang besteht), ist es Sache jeder einzelnen Partei, von ihrem Recht, sich eines Anwaltes zu bedienen, Gebrauch zu machen. Bedenken in Richtung einer Verletzung des verfassungsrechtlich geschützten Gleichgrundsatzes sind daher nicht gegeben.« Einordnung: Ein Grundsatz, dass ein Vergleichsabschluss vor Gericht nur zwischen allseits unvertretenen oder allseits anwaltlich vertretenen Parteien möglich ist, ist dem Gesetz nicht zu entnehmen; der Abschluss selbst, nicht der Antrag nach § 433, nicht modelliert.
* § 433, OGH **RS0037191** (`ECLI:AT:OGH0002:1972:RS0037191`, 5Ob118/72 (5Ob119/72); 4Ob522/76; 6Ob830/80; 3Ob509/88; 8Ob565/87; 3Ob567/91; 8Ob521/94; 5Ob247/21s; 2022-06-23): »Der gerichtliche Vergleich ersetzt einen vorgeschriebenen Notariatsakt (so auch schon JBl 1968, 32; JBl 1971, 263).« Einordnung: Der gerichtliche Vergleich ersetzt einen vorgeschriebenen Notariatsakt; Wirkung des Vergleichs im bürgerlichen Recht, nicht modelliert.
* § 434, LG Eisenstadt (zweite Instanz, Rechtssatz RES0000069; nicht OGH) **RES0000069** (`ECLI:AT:LG00309:2005:RES0000069`, 13R17/05f; 2005-03-03): »1. Im Hinblick auf den offenen Wortlaut des § 520 Abs. 1 ZPO kann ein Rekurs auch beim Wohnsitzgericht wirksam zu Protokoll erklärt werden, gleichgültig, ob die rekurswerbende Partei Verfahrenshilfe genießt oder nicht. Das Gleiche gilt auch dann, wenn der schriftlich und ohne Anwaltsunterfertigung eingebrachte Rekurs zur Verbesserung zurückgestellt wurde. 2. Ob ein Unterhaltsschuldner nach seiner wirtschaftlichen Leistungsfähigkeit in der Lage ist, einen bestimmten Unterhaltsonderbedarf des Kindes mitzufinanzieren, muss im Einzelfall beurteilt werden. Im Zuge der Herabsetzung nach § 292b Z 1 EO ist dem Verpflichteten jedenfalls so viel zu belassen, als er für seinen eigenen notwendigen Unterhalt braucht. Nach allgemeiner Meinung umfasst der notwendige Unterhalt Nahrung, Wohnung mit Licht und Heizung, Kleidung, Hausrat und auch ein Taschengeld in einem bescheideneren Umfang.« Einordnung: Ein Rekurs kann im Hinblick auf den offenen Wortlaut des § 520 Abs 1 auch beim Wohnsitzgericht zu Protokoll erklärt werden; Rekursrecht, nicht modelliert.
* § 434, OGH **RS0035711** (`ECLI:AT:OGH0002:1982:RS0035711`, 3Ob115/82; 3Ob74/89 (3Ob75/89); 3Ob108/91; 6Ob1559/92; 10ObS85/98t; 10ObS276/98f; 1Ob83/15k; 2015-06-18): »Auch im bezirksgerichtlichen Verfahren wird das Erlöschen der Vollmacht erst mit der Anzeige wirksam; sie muss aber nicht in Form eines Schriftsatzes erfolgen; es genügt, wenn die fernmündliche Anzeige vom Richter zur Kenntnis genommen und im Verhandlungsprotokoll festgehalten wurde (ähnlich schon EvBl 1964/228; RZ 1968,54).« Einordnung: Auch im bezirksgerichtlichen Verfahren wird das Erlöschen der Vollmacht erst mit der Anzeige wirksam, die auch fernmündlich erfolgen und im Verhandlungsprotokoll festgehalten werden kann; Vollmachtsrecht, nicht modelliert.
* § 434, OGH **RS0036436** (`ECLI:AT:OGH0002:1981:RS0036436`, 4Ob534/81; 6Ob694/90; 5Ob607/90; 3Ob17/91; 1991-05-22): »Widersprüche gegen Versäumungsurteile können nur im bezirksgerichtlichen Verfahren, nicht aber auch im Gerichtshofverfahren zu Protokoll erklärt werden. Der dennoch fristgerecht - wenn auch in unzulässiger Weise - zu Protokoll erklärte und sodann - wenn auch nach Fristablauf - an das Erstgericht übermittelte Widerspruch ist jedoch in seiner Wirksamkeit einem von der Partei selbst geschriebenen, mangels Anwaltsfertigung nicht formgerechten Schriftsatz gleichzuhalten, sodaß auf ihn die §§ 84 f ZPO über die Verbesserung von Formgebrechen anzuwenden sind. Das Erstgericht hat den Beklagten über die Unzulässigkeit des (bereits erfolgten) Protokollaranbringens zu belehren und das Verbesserungsverfahren einzuleiten.« Einordnung: Widersprüche gegen Versäumungsurteile können nur im bezirksgerichtlichen Verfahren, nicht im Gerichtshofverfahren zu Protokoll erklärt werden; der dennoch zu Protokoll erklärte Widerspruch ist einem von der Partei geschriebenen, mangels Anwaltsunterschrift nicht formgerechten Schriftsatz gleichzuhalten; modelliert in `protokollarischBeimAufenthaltsgericht`.
* § 434, OGH **RS0041506** (`ECLI:AT:OGH0002:1989:RS0041506`, 9ObA286/89; 1989-10-18): »Keine verfassungsrechtlichen Bedenken gegen § 434 ZPO und § 39 Abs 1 Z 2 ASGG.« Einordnung: Keine verfassungsrechtlichen Bedenken gegen § 434 und § 39 Abs 1 Z 2 ASGG; ohne Rechtsfolge für das Verfahren, nicht modelliert.
* § 434, OGH **RS0080098** (`ECLI:AT:OGH0002:1995:RS0080098`, 1Ob589/95; 7Ob90/05v; 2005-05-11): »Ein förmliches Verbesserungsverfahren zur Behebung des Mangels einer Anwaltsunterschrift in Prozessen mit Anwaltspflicht hat auch bei einer zu Gericht aufgenommenen Protokollarklage stattzufinden. Dem Kläger muß Gelegenheit geboten werden, während angemessener Frist zu überdenken, ob er dem Verbesserungsauftrag nachkommen will oder nicht.« Einordnung: Auch bei einer zu Gericht aufgenommenen Protokollarklage ist bei fehlender Anwaltsunterschrift in Prozessen mit Anwaltspflicht ein förmliches Verbesserungsverfahren durchzuführen; Verbesserung nach §§ 84, 85, im Modul `SchriftsatzVerbesserung`, hier nicht modelliert.
* § 434, OGH **RS0109541** (`ECLI:AT:OGH0002:1998:RS0109541`, 10ObS85/98t; 10ObS276/98f; 1Ob4/99s; 5Ob234/01z; 2Ob163/07w; 4Ob179/08i; 8ObA53/10t; 4Ob42/11x; 10Ob7/12w; 7Ob178/11v; 6Ob99/20g; 2020-12-17): »Grundsätzlich ist für Rechtsstreitigkeiten, in denen kein absoluter Anwaltszwang herrscht, die Kündigung oder der Widerruf der Vollmacht gegenüber Gericht und Gegenpartei erst mit der Mitteilung an sie wirksam. Wenngleich also im Innenverhältnis das Vollmachtsverhältnis durch Kündigung oder Widerruf im Zeitpunkt der Willenserklärung erlischt, ist der Eintritt der Wirkungen gegenüber Gericht und Gegenpartei von deren Benachrichtigung abhängig. Das Gericht hat, auch wenn ihm auf andere Weise Widerruf oder Kündigung der Vollmacht zur Kenntnis gelangt sind, bis zum Einlangen des Schriftsatzes den bisherigen Bevollmächtigten als voll befugten Parteienvertreter zu behandeln (§ 36 Abs 1 ZPO; EvBl 1976/68; EvBl 1963/451; ZBl 1937/707). Im bezirksgerichtlichen Verfahren könnte der Schriftsatz auch durch gerichtliches Protokoll ersetzt werden, wenn die Partei nicht durch Rechtsanwälte vertreten ist (§ 434 Abs 1 ZPO; EvBl 1964/228). Diese auch in Arbeitsrechtssachen und Sozialrechtssachen geltende Verfahrensbesonderheit ist allerdings ausgeschlossen, wenn die Partei durch eine qualifizierte Person vertreten ist (§§ 39 Abs 2 Z 2, 40 Abs 1 ASGG).« Einordnung: Kündigung oder Widerruf der Vollmacht wirken in Verfahren ohne absoluten Anwaltszwang gegenüber Gericht und Gegner erst mit der Mitteilung; Vollmachtsrecht (§ 36), nicht modelliert.
* § 434, OGH **RS0133038** (`ECLI:AT:OGH0002:2020:RS0133038`, 6Ob19/20t; 2020-02-28): »Die Form des Protokollarantrags steht für anwaltlich vertretene Parteien nicht zur Verfügung.« Einordnung: Die Form des Protokollarantrags steht für anwaltlich vertretene Parteien nicht zur Verfügung; modelliert in `anbringenZuProtokoll`.
* § 435, OGH **RS0108819** (`ECLI:AT:OGH0002:1997:RS0108819`, 1Ob144/97a; 6Ob201/99y; 1999-10-21): »Wenngleich das Prozeßvorbringen der nach § 432 ZPO anzuleitenden Partei nicht zu eng verstanden werden darf (vergleiche 3 Ob 545/93), steckt selbst im bezirksgerichtlichen Verfahren grundsätzlich der geltend gemachte Anspruch den Bereich der Manuduktionspflicht des Richters ab.« Einordnung: Auch im bezirksgerichtlichen Verfahren steckt grundsätzlich der geltend gemachte Anspruch den Bereich der Manuduktionspflicht des Richters ab; Reichweite der Anleitung, nicht eigens modelliert (die Wertung ‚erforderlich‘ in `anleitungUndBelehrung` und ‚Bedarf‘ in `anleitungVorErledigungDerKlage` nimmt die Eingabe vor).

Gelesen und als nicht einschlägig gestrichen: Rechtssätze zu Vergleichen und Vollmachten ohne Bezug zum Antrag nach § 433 (Leistungsfrist im Vergleich und Exekution RS0001176, Vergleich eines Dritten im Gerichtshofverfahren RS0035644, Vollmacht zum Vergleich über ein anderes Verfahren RS0035988); Rechtssatz zum Außerstreitverfahren (protokollarisches Anbringen nach § 4 Abs 3 AußStrG: RS0005932); Rechtssatz zum Rechtsmittelrecht (Beschwerdegegenstand bei Kosten im bezirksgerichtlichen Verfahren: RS0041513).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Rechtsunkundig und erforderlich (§ 432 Abs 1):** Ob eine Partei rechtsunkundig ist und die Anleitung erforderlich ist, sind Wertungen der Eingabe; anwaltliche Vertretung nimmt die Pflicht aus der Vorschrift (`anleitungUndBelehrung`: `nichtGeregelt`).
* **Wiedereinsetzungsgrund bei fehlender Belehrung:** OGH RS0109747 nennt die fehlende Belehrung ‚allenfalls‘ einen Wiedereinsetzungsgrund, RS0110450 (zu § 447) ‚in der Regel‘; die Rechtssätze beschreiben dasselbe Ergebnis mit verschiedener Strenge, das Modell überlässt es einer Wertung (`belehrungsmangelWiedereinsetzungsgrund`).
* **Auftrag zur neuerlichen Einbringung (§ 432 Abs 3):** Ob ein Schriftsatz „nicht verständlich“ ist, ist eine Wertung (`verbesserungsauftragErteilen`); die Länge der „angemessenen“ Frist ist Eingabe (`neuerlicheEinbringungFristEnde`). § 432 Abs 3 Satz 2 verweist auf § 84 Abs 3; das Modell bildet nur die Rechtskraftgrenze der Verbesserung ab (`verbesserungDarfRechtskraftNichtBeruehren`).
* **Protokoll beim Aufenthaltsgericht (§ 434 Abs 2):** Der Absatz sagt „von einer Partei“ und knüpft, anders als Abs 1, nicht an das Fehlen anwaltlicher Vertretung; ob die Einschränkung des Abs 1 (OGH RS0133038) auch Abs 2 erfasst, sagt der Text nicht, das Modell setzt sie in Abs 2 nicht an (`protokollarischBeimAufenthaltsgericht`).
* **Tagsatzung am selben Tag (§ 436):** Der Text nennt Klagen wegen Besitzstörung als Beispiel eines dringenden Falls („insbesondere“); ob sie stets dringend sind, sagt er nicht, das Modell überlässt die Dringlichkeit einer Wertung (`tagsatzungAmTagDerKlage`).
* **Erstreckung des Rechtsmittelhinweises (§ 432 Abs 2):** Der Text spricht von der „Verkündung seiner Entscheidungen“; ob der Hinweis auch bei schriftlicher Entscheidung geboten ist, sagt er nicht; das Modell verlangt die Verkündung (`rechtsmittelhinweis`).

## Befunde

Das Modul `Bezirksgericht431` bildet § 431 bis § 437 in 33 Definitionen und Typen ab; alle Sätze sind ohne `sorry` bewiesen. Die Befunde im Einzelnen:

* **Anwendung der Gerichtshofvorschriften (`verfahren431_beispiele`):** Im bezirksgerichtlichen Verfahren gelten die Vorschriften der Gerichtshöfe, soweit nichts anderes bestimmt ist; die Befugnisse von Senat und Vorsitzendem übt der Einzelrichter aus.
* **Anleitung und Rechtsmittelhinweis (`anleitung432_beispiele`, `anleitung_monoton`, `belehrung432_beispiele`):** Die Pflicht trifft nur rechtsunkundige, nicht anwaltlich vertretene Parteien; fehlender oder unrichtiger Rechtsmittelhinweis ändert Wirksamwerden und Rechtsmittelfrist nicht und macht ein ausgeschlossenes Rechtsmittel nicht zulässig, kann aber im Einzelfall ein Wiedereinsetzungsgrund sein; nur unterlassene oder unvollständige Belehrung ist ein Verfahrensmangel, nie eine Nichtigkeit.
* **Neuerliche Einbringung (`verbesserungsauftrag_beispiele`):** Einem Auftrag, der am 11. 12. 2026 zugestellt wird, folgt bei 14 Tagen Frist das Ende am 28. 12. 2026 (der 25. 12. ist ein Feiertag); am 28. 12. neu eingebracht ist rechtzeitig, am 29. 12. oder gar nicht neu eingebracht gilt der Schriftsatz als nicht eingebracht.
* **Vergleichsversuch (`vergleichsversuch433_beispiele`):** Der Antrag auf Ladung zum Vergleichsversuch ist beim Bezirksgericht des Wohnsitzes des Gegners möglich, gegen die Entscheidung gibt es kein Rechtsmittel, und es herrscht kein Anwaltszwang; der gerichtliche Vergleich nach § 433a setzt eine schriftliche Vereinbarung über eine Zivilsache aus Mediation oder Verbraucherschlichtung voraus.
* **Protokoll und Klage (`protokoll434_beispiele`, `klage435_beispiele`, `keine_schriftliche_belehrung_bei_unbegruendeter_klage`):** Nur nicht anwaltlich vertretene Parteien können zu Protokoll anbringen; bei einer zu Protokoll gegebenen Klage mit Bedenken ist zu belehren, bei offenbar unbegründeter Klage nur mündlich, und die Aufnahme darf nicht verweigert werden, wenn der Kläger trotz der Belehrung besteht.
* **Ladung des Klägers (`ladung437_beispiele`, `tagsatzung_am_tag_der_klage_monoton`):** Die Ladung ist vollständig mit Beschlussausfertigung, Aufforderung zur Verhandlung, Aufforderung zur Mitnahme von Gegenständen und Urkunden und Bekanntgabe der Nachteile des Versäumens.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, Voraussetzung feststehend verfehlt oder Verbot = `ausgeschlossen`, ‚Norm schweigt‘ = `nichtGeregelt`.
* Rechtsunkundigkeit, Erforderlichkeit der Anleitung, Unverständlichkeit eines Schriftsatzes, Bedenken gegen die Klage und Dringlichkeit sind Wertungen der Eingabe; das Modell setzt keinen Standardwert (offene Eingaben bleiben `offen`).
* Die Frist für die neuerliche Einbringung ist richterlich und endet nach § 126 Abs 2 am nächsten Werktag, wenn das rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder Karfreitag fällt.
* Ohne Auftrag nach § 432 Abs 3 regelt die Vorschrift die Folgen eines unverständlichen Schriftsatzes nicht.

## Nicht modelliert

Nicht abgebildet sind die Wirkungen des gerichtlichen Vergleichs (Ersatz des Notariatsakts, Exekutionstitel), das Vollmachtsrecht, die Verbesserung nach §§ 84, 85 im Einzelnen (Modul `SchriftsatzVerbesserung`), die Rekursfragen zu § 520 und die Verfahrenshilfe.

## Mutationstest

Prüfung mit `tools/mutiere.py` (18. Dezember 2026, `-j 2`): 65 Mutanten, 64 gültig, 62 getötet, 2 überlebt, 1 ungültig (Fehler in einer Definition; zählen nicht).
* **Sätze ohne brechenden Mutanten (3 von 11):** `anleitung_monoton`, `keine_schriftliche_belehrung_bei_unbegruendeter_klage`, `tagsatzung_am_tag_der_klage_monoton`. Jeder ist durch mindestens einen Handmutanten gebrochen (gezielte Handmutanten, siehe unten).
* **Definitionen ohne Killer (1):** `neuerlicheEinbringungFristEnde`: Die Mutanten des Werkzeugs sind gleichwertig (siehe Überlebende); gebrochen durch Handmutanten (Tage, Zustellungstag um einen Tag verschoben).
* **Definitionen ohne gültigen Mutanten (6):** `belehrungsmangelWiedereinsetzungsgrund`, `wirkungDesBelehrungsmangels`, `verfahrensmangelDurchVerstoss`, `verbesserungsauftragErteilen`, `belehrungDesKlaegers`, `tagsatzungAmTagDerKlage`. Dafür Handmutanten (Konstruktoren `Ausgang`, Wertungen, Bool-Literale tauschen; offene Wertungen entscheiden; Zweige und Literale ändern), siehe unten: alle gebildet, gültig und getötet, 0 überlebt.
* **Überlebende (2), alle gleichwertig:** Vertauschung von Zustellungstag und Tagesanzahl in `neuerlicheEinbringungFristEnde` und im Aufruf in `schriftsatzGiltAlsNichtEingebracht` (beide gehen nur als Summe in `tagesfristEnde` ein, die Addition ist kommutativ).
* **Gezielte Handmutanten (23, alle gültig und getötet):**
  * `anleitungUndBelehrung`: offen als nicht geregelt entschieden; offen als besteht entschieden: bricht `anleitung432_beispiele`, `anleitung_monoton`.
  * `schriftlicheBelehrungAufVerlangen`: bei offenbar unbegründeter Klage auf Verlangen: bricht `keine_schriftliche_belehrung_bei_unbegruendeter_klage`, `klage435_beispiele`.
  * `belehrungsmangelWiedereinsetzungsgrund`: offen als besteht; offen als nicht geregelt; ja als nicht geregelt: bricht `belehrung432_beispiele`.
  * `wirkungDesBelehrungsmangels`: Wirksamwerden besteht; Fristverlängerung besteht; ausgeschlossenes Rechtsmittel zulässig besteht; Wirksamwerden nicht geregelt; andere ausgeschlossen: bricht `belehrung432_beispiele`.
  * `verfahrensmangelDurchVerstoss`: unterlassen nicht geregelt; unvollständig ausgeschlossen; unrichtig besteht: bricht `belehrung432_beispiele`.
  * `verbesserungsauftragErteilen`: offen als nicht geregelt; offen als besteht: bricht `verbesserungsauftrag_beispiele`.
  * `belehrungDesKlaegers`: keine Bedenken: besteht; Bedenken: nicht geregelt: bricht `klage435_beispiele`.
  * `tagsatzungAmTagDerKlage`: offen als nicht geregelt; offen als besteht: bricht `ladung437_beispiele`, `tagsatzung_am_tag_der_klage_monoton`.
  * `neuerlicheEinbringungFristEnde`: Tage plus eins; Zustellung plus eins; Tage minus eins: bricht `verbesserungsauftrag_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 431 bis 437 ZPO, OGH RS0041485, RS0109747, RS0036701, RS0037335, RS0007245, RS0041478, RS0035609, RS0133038, RS0036436 | `verfahren431_beispiele`, `anleitung432_beispiele`, `anleitung_monoton`, `belehrung432_beispiele`, `verbesserungsauftrag_beispiele`, `vergleichsversuch433_beispiele`, `protokoll434_beispiele`, `klage435_beispiele`, `keine_schriftliche_belehrung_bei_unbegruendeter_klage`, `ladung437_beispiele`, `tagsatzung_am_tag_der_klage_monoton`

namespace AustrianLawLean.ZPO.Bezirksgericht431

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)

/-! ## Verfahren vor den Bezirksgerichten (§ 431) -/

/-- **§ 431 Abs 1:** Auf das Verfahren vor den Bezirksgerichten finden, sofern nichts anderes bestimmt ist, die Vorschriften über das Verfahren vor den Gerichtshöfen erster Instanz Anwendung: `besteht` für eine
    Frage, zu der keine abweichende Bestimmung für das bezirksgerichtliche Verfahren besteht; wo es eine gibt, `ausgeschlossen` (die Gerichtshof-Regel gilt dort nicht); für ein anderes Gericht regelt der Absatz nichts.
    * @key p431/abs1 -/
def gerichtshofvorschriftenAnwendbar (verfahrenVorBezirksgericht abweichendBestimmt : Bool) : Ausgang :=
  if !verfahrenVorBezirksgericht then .nichtGeregelt
  else if abweichendBestimmt then .ausgeschlossen else .besteht

/-- Ein Organ, dem die Vorschriften des zweiten Teils Befugnisse und Obliegenheiten zuweisen. -/
inductive Organ431 where
  /-- Der Senat. -/
  | senat
  /-- Der Vorsitzende des Senats. -/
  | vorsitzender
  /-- Ein anderes Organ (etwa der Einzelrichter selbst, die Parteien). -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 431 Abs 2:** Die durch die Vorschriften des zweiten Teils für den Senat oder dessen Vorsitzenden begründeten Befugnisse und Obliegenheiten sind im Verfahren vor Bezirksgerichten durch den Einzelrichter auszuüben:
    `besteht` für Senat und Vorsitzenden vor dem Bezirksgericht; sonst regelt der Absatz nichts.
    * @key p431/abs2 -/
def einzelrichterUebtAus (verfahrenVorBezirksgericht : Bool) (o : Organ431) : Ausgang :=
  if verfahrenVorBezirksgericht && (o == .senat || o == .vorsitzender) then .besteht else .nichtGeregelt

/-! ## Anleitung und Belehrung (§ 432) -/

/-- **§ 432 Abs 1:** Der Richter hat Parteien, die rechtsunkundig und nicht durch Rechtsanwälte vertreten sind, erforderlichenfalls die zur Vornahme ihrer Prozesshandlungen nötige Anleitung zu geben und sie über die
    mit ihren Handlungen oder Unterlassungen verbundenen Rechtsfolgen zu belehren. Der Text knüpft die Pflicht an das Fehlen anwaltlicher Vertretung („nicht durch Rechtsanwälte vertreten“); mit Vertretung sagt er nichts (`nichtGeregelt`); ob die Partei
    rechtsunkundig ist und die Anleitung erforderlich, sind Wertungen (`ja` beider: `besteht`; ein feststehendes `nein`: `nichtGeregelt`; sonst `offen`).
    * @key p432/abs1 -/
def anleitungUndBelehrung (anwaltlichVertreten : Bool) (rechtsunkundig erforderlich : Wertung) : Ausgang :=
  if anwaltlichVertreten then .nichtGeregelt
  else Ausgang.ausWertung (Wertung.und rechtsunkundig erforderlich)

/-- **§ 432 Abs 2:** Insbesondere hat der Richter solche Parteien bei Verkündung seiner Entscheidungen auf die Frist, binnen der eine Entscheidung durch ein Rechtsmittel angefochten werden kann, und auf die
    Bestimmungen aufmerksam zu machen, die die Bestellung eines Rechtsanwalts für das Rechtsmittel vorschreiben: `besteht` bei Verkündung gegenüber einer rechtsunkundigen, nicht anwaltlich vertretenen Partei;
    ohne Verkündung oder bei Vertretung `nichtGeregelt`.
    * @key p432/abs2 -/
def rechtsmittelhinweis (anwaltlichVertreten verkuendung : Bool) (rechtsunkundig : Wertung) : Ausgang :=
  if anwaltlichVertreten || !verkuendung then .nichtGeregelt
  else Ausgang.ausWertung rechtsunkundig

/-- Ob ein Belehrungsmangel einen Wiedereinsetzungsgrund bildet, hängt vom Einzelfall ab (OGH RS0109747: ‚allenfalls‘, RS0110450: ‚in der Regel‘, Wertung): `besteht` bei `ja`, `offen` bei `offen`, sonst
    `nichtGeregelt`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 432 und § 447. -/
def belehrungsmangelWiedereinsetzungsgrund (imEinzelfall : Wertung) : Ausgang := Ausgang.ausWertung imEinzelfall

/-- Das Fehlen oder die Unrichtigkeit der Rechtsmittelbelehrung wirkt nicht auf das Wirksamwerden des Beschlusses (OGH RS0041485: `ausgeschlossen`), verlängert die gesetzliche Rechtsmittelfrist nicht (RS0036701,
    RS0109747: `ausgeschlossen`) und macht ein vom Gesetz ausgeschlossenes Rechtsmittel nicht zulässig (RS0041478: `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 432. -/
inductive Wirkung432 where
  /-- Das Wirksamwerden der Entscheidung. -/
  | wirksamwerden
  /-- Die gesetzliche Rechtsmittelfrist. -/
  | rechtsmittelfristVerlaengerung
  /-- Die Zulässigkeit eines vom Gesetz ausgeschlossenen Rechtsmittels. -/
  | ausgeschlossenesRechtsmittelWirdZulaessig
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Wirkung eines fehlenden oder unrichtigen Hinweises auf die Rechtsmittel (siehe `Wirkung432`). -/
def wirkungDesBelehrungsmangels : Wirkung432 → Ausgang
  | .wirksamwerden => .ausgeschlossen
  | .rechtsmittelfristVerlaengerung => .ausgeschlossen
  | .ausgeschlossenesRechtsmittelWirdZulaessig => .ausgeschlossen
  | .andere => .nichtGeregelt

/-- Die Art des Verstoßes gegen die Anleitungs- und Belehrungspflicht. -/
inductive Verstoss432 where
  /-- Die Anleitung oder Belehrung unterbleibt. -/
  | unterlassen
  /-- Die Anleitung oder Belehrung ist unvollständig. -/
  | unvollstaendig
  /-- Die Anleitung oder Belehrung ist unrichtig. -/
  | unrichtig
  deriving DecidableEq, Repr

/-- Nur eine unterlassene oder unvollständige Belehrung oder Anleitung kann einen Verfahrensmangel begründen (`besteht`); eine unrichtige Rechtsbelehrung bewirkt keinen Verfahrensmangel (OGH RS0007245:
    `ausgeschlossen`).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 432. -/
def verfahrensmangelDurchVerstoss : Verstoss432 → Ausgang
  | .unterlassen => .besteht
  | .unvollstaendig => .besteht
  | .unrichtig => .ausgeschlossen

/-- Der Verstoß gegen die Anleitungspflicht begründet keine Nichtigkeit und darf vom Berufungsgericht nicht wie eine solche von Amts wegen aufgegriffen werden (OGH RS0037335: `ausgeschlossen`); die Unterlassung der
    Belehrung ist der Revisionsgrund des § 503 Z 2, nicht der des § 503 Z 4 (RS0048529).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 432. -/
def anleitungsmangelNichtigkeit (verstossGegenAnleitungspflicht : Bool) : Ausgang :=
  if verstossGegenAnleitungspflicht then .ausgeschlossen else .nichtGeregelt

/-- **§ 432 Abs 3 Satz 1:** Einer Partei, die sich in einem Schriftsatz nicht verständlich auszudrücken vermag, ist unter Setzung einer angemessenen Frist der Auftrag zu erteilen, den Schriftsatz nach Bestellung eines
    geeigneten Bevollmächtigten, erforderlichenfalls eines Rechtsanwalts, neuerlich einzubringen: `besteht` bei Unverständlichkeit (Wertung; Unverständlichkeit verneint `nichtGeregelt`; offen `offen`).
    Das Fehlen einer Anwaltsunterschrift ist ein Formgebrechen, das die Verbesserung nach den §§ 84, 85 verlangt (OGH RS0080096).
    * @key p432/abs3/satz1 -/
def verbesserungsauftragErteilen (unverstaendlich : Wertung) : Ausgang := Ausgang.ausWertung unverstaendlich

/-- Das Ende der Frist von `tage` Tagen, die das Gericht für die neuerliche Einbringung setzt (die Länge ist ‚angemessen‘ und Eingabe): Der Zustellungstag zählt nicht mit, das Ende rückt von einem
    Samstag, Sonntag, Feiertag oder Karfreitag auf den nächsten anderen Tag (richterliche Frist, `Bevollmaechtigte34.tagesfristEnde`).
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key p432/abs3/satz1 -/
def neuerlicheEinbringungFristEnde (k : Fristkalender) (zustellungDesAuftrags : Tag) (tage : Nat) : Tag :=
  letzterTag (fun a => tagesfristEnde k a tage) zustellungDesAuftrags

/-- **§ 432 Abs 3 Satz 1, zweiter Teil:** Wird der Schriftsatz nach dem Auftrag nicht rechtzeitig neu eingebracht, ist er als nicht eingebracht anzusehen (`besteht`); wird er rechtzeitig neu eingebracht, nicht
    (`ausgeschlossen`); ohne Auftrag regelt der Satz nichts (`nichtGeregelt`).
    * @key p432/abs3/satz1 -/
def schriftsatzGiltAlsNichtEingebracht (k : Fristkalender) (auftragErteilt : Bool) (zustellungDesAuftrags : Tag) (tage : Nat) (neuEingebrachtAm : Option Tag) : Ausgang :=
  if !auftragErteilt then .nichtGeregelt
  else match neuEingebrachtAm with
    | none => .besteht
    | some t => if t ≤ neuerlicheEinbringungFristEnde k zustellungDesAuftrags tage then .ausgeschlossen else .besteht

/-- **§ 432 Abs 3 Satz 2:** § 84 Abs 3 gilt sinngemäß: War bei der Überreichung eine Frist einzuhalten, so ist auch dann wie bei einem Formgebrechen vorzugehen, wenn Erklärungen oder sonstiges Vorbringen fehlen,
    die für die Prozesshandlung vorgeschrieben sind. Die Verbesserung darf das Vorbringen nicht so ändern, dass in eine bereits eingetretene Rechtskraft eingegriffen würde. Das Modell bildet nur die Rechtskraftgrenze
    ab: ändert die Verbesserung das Vorbringen so, dass in die Rechtskraft eingegriffen würde, ist sie `ausgeschlossen`, sonst regelt der Satz nichts.
    * @key p432/abs3/satz2 -/
def verbesserungDarfRechtskraftNichtBeruehren (griffeInRechtskraftEin : Bool) : Ausgang :=
  if griffeInRechtskraftEin then .ausgeschlossen else .nichtGeregelt

/-! ## Vergleichsversuch vor Klage (§§ 433, 433a) -/

/-- **§ 433 Abs 1 Satz 1:** Wer eine Klage zu erheben beabsichtigt, ist berechtigt, vor deren Einbringung bei dem Bezirksgericht des Wohnsitzes des Gegners dessen Ladung zum Vergleichsversuch zu beantragen
    (`besteht`); bei einem anderen Gericht oder ohne Klageabsicht regelt der Satz nichts.
    * @key p433/abs1/satz1 -/
def ladungZumVergleichsversuchBeantragbar (klageBeabsichtigt bezirksgerichtDesWohnsitzesDesGegners : Bool) : Ausgang :=
  if klageBeabsichtigt && bezirksgerichtDesWohnsitzesDesGegners then .besteht else .nichtGeregelt

/-- **§ 433 Abs 1 Satz 2:** An Orten, an denen mehrere Bezirksgerichte bestehen, kann eine solche Ladung außerdem an alle Personen ergehen, die an diesem Ort, wenngleich außerhalb des Sprengels des zuständigen
    Bezirksgerichts, ihren Wohnsitz haben (`besteht`); sonst regelt der Satz nichts.
    * @key p433/abs1/satz2 -/
def ladungAnPersonenImOrtMitMehrerenBezirksgerichten (ortMitMehrerenBezirksgerichten wohnsitzAmOrt : Bool) : Ausgang :=
  if ortMitMehrerenBezirksgerichten && wohnsitzAmOrt then .besteht else .nichtGeregelt

/-- **§ 433 Abs 2:** Gegen die Entscheidung über einen solchen Antrag ist ein Rechtsmittel nicht zulässig (`ausgeschlossen`); ohne Antrag nach Abs 1 regelt der Absatz nichts. Im Verfahren nach § 433 herrscht kein
    Anwaltszwang (OGH RS0035609).
    * @key p433/abs2 -/
def rechtsmittelGegenEntscheidungUeberVergleichsantrag (entscheidungUeberAntragNach433Abs1 : Bool) : Ausgang :=
  if entscheidungUeberAntragNach433Abs1 then .ausgeschlossen else .nichtGeregelt

/-- Im Verfahren nach § 433 herrscht kein Anwaltszwang, auch wenn die Sache im Klageweg vor den Gerichtshof gehörte und in Ehesachen für den Vergleich über vermögensrechtliche Ansprüche (OGH RS0035609:
    `ausgeschlossen`, dass Anwaltszwang herrscht).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 433. -/
def anwaltszwangImVerfahrenNach433 (verfahrenNach433 : Bool) : Ausgang :=
  if verfahrenNach433 then .ausgeschlossen else .nichtGeregelt

/-- Die Vereinbarung, über deren Inhalt nach § 433a ein gerichtlicher Vergleich geschlossen werden kann. -/
inductive Vereinbarung433a where
  /-- In einem Mediationsverfahren erzielt. -/
  | mediation
  /-- In einem Schlichtungsverfahren über Verbraucherstreitigkeiten nach dem Alternative-Streitbeilegung-Gesetz erzielt. -/
  | verbraucherSchlichtung
  /-- Eine andere Vereinbarung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 433a:** Über den Inhalt der in einem Mediationsverfahren oder in einem Schlichtungsverfahren über Verbraucherstreitigkeiten erzielten schriftlichen Vereinbarung über eine Zivilsache kann vor jedem
    Bezirksgericht ein gerichtlicher Vergleich geschlossen werden (`besteht`); bei einer anderen Vereinbarung, einer anderen Sache, einer nur mündlichen Vereinbarung oder einem anderen Gericht regelt die Vorschrift nichts.
    * @key p433a/t1 -/
def gerichtlicherVergleichUeberVereinbarung (v : Vereinbarung433a) (schriftlich zivilsache vorBezirksgericht : Bool) : Ausgang :=
  if v != .andere && schriftlich && zivilsache && vorBezirksgericht then .besteht else .nichtGeregelt

/-! ## Anbringen zu Protokoll (§ 434) -/

/-- **§ 434 Abs 1:** Die Klage sowie alle außerhalb der mündlichen Verhandlung vorzubringenden Gesuche, Anträge und Mitteilungen können die Parteien, wenn sie nicht durch einen Rechtsanwalt vertreten sind, zu Protokoll
    anbringen: `besteht` ohne anwaltliche Vertretung; für anwaltlich vertretene Parteien steht die Form nicht zur Verfügung (OGH RS0133038: `ausgeschlossen`).
    * @key p434/abs1 -/
def anbringenZuProtokoll (anwaltlichVertreten : Bool) : Ausgang := if anwaltlichVertreten then .ausgeschlossen else .besteht

/-- Ein Anbringen, das nach § 434 Abs 2 beim Bezirksgericht des Aufenthalts zu Protokoll erklärt werden kann. -/
inductive Anbringen434 where
  /-- Eine Klage. -/
  | klage
  /-- Ein Widerspruch gegen ein Versäumungsurteil. -/
  | widerspruchGegenVersaeumungsurteil
  /-- Ein anderes Gesuch oder eine andere Mitteilung. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 434 Abs 2 erster Halbsatz:** Klagen und Widersprüche gegen ein Versäumungsurteil können von einer Partei auch beim Bezirksgericht ihres Aufenthalts mündlich zu Protokoll erklärt werden (`besteht`); für ein anderes
    Anbringen regelt der Absatz nichts. Im Gerichtshofverfahren können Widersprüche nicht zu Protokoll erklärt werden (OGH RS0036436: `ausgeschlossen`, aber der trotzdem zu Protokoll erklärte und übermittelte Widerspruch
    gilt wie ein Schriftsatz ohne Anwaltsunterschrift, der zu verbessern ist).
    * @key p434/abs2 -/
def protokollarischBeimAufenthaltsgericht (a : Anbringen434) (verfahrenVorBezirksgericht : Bool) : Ausgang :=
  match a with
  | .klage => .besteht
  | .widerspruchGegenVersaeumungsurteil => if verfahrenVorBezirksgericht then .besteht else .ausgeschlossen
  | .sonstiges => .nichtGeregelt

/-- **§ 434 Abs 2 zweiter Halbsatz:** Dieses Bezirksgericht hat das Protokoll dem Prozessgericht unverzüglich zu übersenden (`besteht`, wenn die Erklärung beim Aufenthaltsgericht zu Protokoll ging).
    * @key p434/abs2 -/
def protokollUnverzueglichAnProzessgericht (beimAufenthaltsgerichtErklaert : Bool) : Ausgang :=
  if beimAufenthaltsgerichtErklaert then .besteht else .nichtGeregelt

/-! ## Behandlung der Klage (§ 435) -/

/-- **§ 435 Abs 1:** Wenn die schriftlich überreichte Klage nach Ansicht des Richters in irgendeinem Punkt einer Ergänzung oder Aufklärung bedarf oder sich gegen die Einleitung des Verfahrens Bedenken ergeben, hat der
    Richter dem Kläger, wenn er nicht durch einen Rechtsanwalt vertreten ist, vor Erledigung der Klage die nötige Anleitung zu geben: `besteht`, wenn der Richter Bedarf oder Bedenken sieht (Wertung des Richters)
    und der Kläger nicht anwaltlich vertreten ist; sonst `nichtGeregelt`.
    * @key p435/abs1 -/
def anleitungVorErledigungDerKlage (schriftlichUeberreicht klaegerAnwaltlichVertreten : Bool) (bedarfOderBedenken : Wertung) : Ausgang :=
  if !schriftlichUeberreicht || klaegerAnwaltlichVertreten then .nichtGeregelt
  else Ausgang.ausWertung bedarfOderBedenken

/-- Die Bedenken gegen eine mündlich zu Protokoll gegebene Klage nach § 435 Abs 2. -/
inductive Bedenken435 where
  /-- Unzulässigkeit des Rechtswegs. -/
  | rechtswegUnzulaessig
  /-- Unzuständigkeit des Gerichts. -/
  | gerichtUnzustaendig
  /-- Mangel der persönlichen Befugnis zur Klage. -/
  | persoenlicheBefugnisFehlt
  /-- Mangelnde Prozessfähigkeit des Beklagten. -/
  | beklagterNichtProzessfaehig
  /-- Die Klage erscheint offenbar unbegründet. -/
  | offenbarUnbegruendet
  /-- Keine Bedenken. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 435 Abs 2 Satz 1 und 2:** Erscheint die mündlich zu Protokoll gegebene Klage wegen Unzulässigkeit des Rechtswegs, Unzuständigkeit des Gerichts, Mangels der persönlichen Befugnis zur Klage oder mangelnder
    Prozessfähigkeit des Beklagten unzulässig, ist dem Kläger mündlich oder auf Verlangen schriftlich Belehrung zu erteilen (Satz 1); ebenso ist ihm bei offenbar unbegründeter Klage mündlich eine angemessene
    Belehrung zu erteilen (Satz 2). Ohne Bedenken regelt die Vorschrift nichts.
    * @key p435/abs2/satz1
    * @key p435/abs2/satz2 -/
def belehrungDesKlaegers : Bedenken435 → Ausgang
  | .keine => .nichtGeregelt
  | _ => .besteht

/-- **§ 435 Abs 2 Satz 1:** Auf Verlangen ist die Belehrung schriftlich zu erteilen: bei den Bedenken des Satzes 1 `besteht` das Recht auf schriftliche Belehrung, wenn der Kläger sie verlangt; bei offenbar
    unbegründeter Klage nennt Satz 2 nur die mündliche Belehrung (`nichtGeregelt`).
    * @key p435/abs2/satz1
    * @key p435/abs2/satz2 -/
def schriftlicheBelehrungAufVerlangen (b : Bedenken435) (verlangt : Bool) : Ausgang :=
  match b with
  | .rechtswegUnzulaessig | .gerichtUnzustaendig | .persoenlicheBefugnisFehlt | .beklagterNichtProzessfaehig =>
    if verlangt then .besteht else .nichtGeregelt
  | .offenbarUnbegruendet | .keine => .nichtGeregelt

/-- **§ 435 Abs 2 Satz 3:** Die Aufnahme der Klage darf nicht verweigert werden, wenn der Kläger trotz der Belehrung auf der Protokollierung besteht (`ausgeschlossen`: die Verweigerung); sonst regelt der Satz nichts.
    * @key p435/abs2/satz3 -/
def verweigerungDerAufnahme (belehrt klaegerBestehtTrotzdemAufProtokollierung : Bool) : Ausgang :=
  if belehrt && klaegerBestehtTrotzdemAufProtokollierung then .ausgeschlossen else .nichtGeregelt

/-! ## Anberaumung und Ladung des Klägers (§§ 436, 437) -/

/-- **§ 436:** Die Tagsatzung zur mündlichen Verhandlung über die Klage kann in dringenden Fällen und insbesondere bei Klagen wegen Besitzstörung auf den nämlichen Tag anberaumt werden, an dem die Klage bei Gericht
    angebracht wurde: Die Befugnis `besteht` bei einem dringenden Fall (Wertung; Verneinung `nichtGeregelt`, offen `offen`). Die Besitzstörungsklage ist ein Beispiel für Dringlichkeit; ob sie stets dringend ist,
    sagt der Text nicht (Wortlautfrage; § 455 verlangt dort besondere Rücksicht auf die Dringlichkeit).
    * @key p436/t1 -/
def tagsatzungAmTagDerKlage (dringend : Wertung) : Ausgang := Ausgang.ausWertung dringend

/-- Die Ladung des Klägers (§ 437): Jedes Feld ist ein Pflichtfeld. -/
structure LadungKlaeger437 where
  /-- Eine Ausfertigung des über die Klage ergehenden Beschlusses ist zugestellt (Satz 1). -/
  beschlussausfertigungZugestellt : Bool
  /-- Mit der Aufforderung zur mündlichen Verhandlung (Satz 1). -/
  aufforderungZurVerhandlung : Bool
  /-- Mit der Aufforderung, die in Augenschein zu nehmenden Gegenstände und die dem Gericht noch nicht vorliegenden Urkunden mitzubringen (Satz 1). -/
  aufforderungGegenstaendeUndUrkundenMitzubringen : Bool
  /-- In der Ladung ist bekannt gegeben, welche Nachteile das Gesetz mit dem Versäumen der Tagsatzung verbindet (Satz 2). -/
  nachteileDesVersaeumensBekanntgegeben : Bool

/-- **§ 437 Satz 1 und 2:** Der Kläger ist durch Zustellung einer Ausfertigung des über die Klage ergehenden Beschlusses mit der Aufforderung zur mündlichen Verhandlung zu laden und aufzufordern, die Gegenstände und
    Urkunden mitzubringen (Satz 1); in der Ladung sind ihm die Nachteile des Versäumens bekannt zu geben (Satz 2). Die Ladung ist vollständig (`besteht`), wenn alles zutrifft, sonst fehlt etwas (`ausgeschlossen`).
    * @key p437/t1/satz1
    * @key p437/t1/satz2 -/
def ladungDesKlaegersVollstaendig (l : LadungKlaeger437) : Ausgang :=
  if l.beschlussausfertigungZugestellt && l.aufforderungZurVerhandlung && l.aufforderungGegenstaendeUndUrkundenMitzubringen && l.nachteileDesVersaeumensBekanntgegeben
  then .besteht else .ausgeschlossen

/-! ## Sätze und Beispiele -/

/-- Anwendung der Gerichtshofvorschriften im Verfahren vor dem Bezirksgericht, und wer die Befugnisse des Senats ausübt. -/
theorem verfahren431_beispiele :
    gerichtshofvorschriftenAnwendbar true false = .besteht ∧ gerichtshofvorschriftenAnwendbar true true = .ausgeschlossen ∧
    gerichtshofvorschriftenAnwendbar false false = .nichtGeregelt ∧ gerichtshofvorschriftenAnwendbar false true = .nichtGeregelt ∧
    einzelrichterUebtAus true .senat = .besteht ∧ einzelrichterUebtAus true .vorsitzender = .besteht ∧
    einzelrichterUebtAus true .anderes = .nichtGeregelt ∧ einzelrichterUebtAus false .senat = .nichtGeregelt := by decide

/-- Anleitung: Anwaltliche Vertretung nimmt die Pflicht aus § 432 heraus; sonst richtet sie sich nach den beiden Wertungen (ein feststehendes ‚nein‘ schlägt ein offenes). -/
theorem anleitung432_beispiele :
    anleitungUndBelehrung false .ja .ja = .besteht ∧ anleitungUndBelehrung true .ja .ja = .nichtGeregelt ∧
    anleitungUndBelehrung false .nein .ja = .nichtGeregelt ∧ anleitungUndBelehrung false .ja .nein = .nichtGeregelt ∧
    anleitungUndBelehrung false .nein .offen = .nichtGeregelt ∧ anleitungUndBelehrung false .ja .offen = .offen ∧
    anleitungUndBelehrung false .offen .ja = .offen := by decide

/-- Die Anleitungspflicht ist monoton in beiden Wertungen. -/
theorem anleitung_monoton (v : Bool) (e : Wertung) : Monoton (fun w : Wertung => anleitungUndBelehrung v w e) := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases v <;> cases e <;> cases z <;> cases z' <;> revert h <;> decide

/-- Hinweis auf die Rechtsmittel bei Verkündung; Belehrungsmangel: ohne Wirkung auf Wirksamwerden und Frist, Wiedereinsetzungsgrund nach Einzelfall; nur unterlassene oder unvollständige Belehrung ist ein Verfahrensmangel. -/
theorem belehrung432_beispiele :
    rechtsmittelhinweis false true .ja = .besteht ∧ rechtsmittelhinweis false false .ja = .nichtGeregelt ∧ rechtsmittelhinweis true true .ja = .nichtGeregelt ∧
    rechtsmittelhinweis false true .offen = .offen ∧ rechtsmittelhinweis false true .nein = .nichtGeregelt ∧
    wirkungDesBelehrungsmangels .wirksamwerden = .ausgeschlossen ∧ wirkungDesBelehrungsmangels .rechtsmittelfristVerlaengerung = .ausgeschlossen ∧
    wirkungDesBelehrungsmangels .ausgeschlossenesRechtsmittelWirdZulaessig = .ausgeschlossen ∧ wirkungDesBelehrungsmangels .andere = .nichtGeregelt ∧
    belehrungsmangelWiedereinsetzungsgrund .ja = .besteht ∧ belehrungsmangelWiedereinsetzungsgrund .offen = .offen ∧ belehrungsmangelWiedereinsetzungsgrund .nein = .nichtGeregelt ∧
    verfahrensmangelDurchVerstoss .unterlassen = .besteht ∧ verfahrensmangelDurchVerstoss .unvollstaendig = .besteht ∧ verfahrensmangelDurchVerstoss .unrichtig = .ausgeschlossen ∧
    anleitungsmangelNichtigkeit true = .ausgeschlossen ∧ anleitungsmangelNichtigkeit false = .nichtGeregelt := by decide

/-- Verbesserungsauftrag und Folge: Zustellung des Auftrags am 11. 12. 2026 mit einer Frist von 14 Tagen: das rechnerische Ende ist der 25. 12. (Feiertag), das Ende rückt auf den 28. 12. (bei Zustellung am 10. 12. endet die Frist am 24. 12., bei Zustellung am 14. 12. am 28. 12.); am 28. 12. neu eingebracht
    ist rechtzeitig (kein ‚nicht eingebracht‘), am 29. 12. oder gar nicht neu eingebracht gilt der Schriftsatz als nicht eingebracht; ohne Auftrag regelt die Vorschrift nichts. -/
theorem verbesserungsauftrag_beispiele :
    verbesserungsauftragErteilen .ja = .besteht ∧ verbesserungsauftragErteilen .nein = .nichtGeregelt ∧ verbesserungsauftragErteilen .offen = .offen ∧
    neuerlicheEinbringungFristEnde kalender2026 (tagNr 2026 12 11) 14 = tagNr 2026 12 28 ∧
    neuerlicheEinbringungFristEnde kalender2026 (tagNr 2026 12 10) 14 = tagNr 2026 12 24 ∧
    neuerlicheEinbringungFristEnde kalender2026 (tagNr 2026 12 14) 14 = tagNr 2026 12 28 ∧
    schriftsatzGiltAlsNichtEingebracht kalender2026 true (tagNr 2026 12 11) 14 (some (tagNr 2026 12 28)) = .ausgeschlossen ∧
    schriftsatzGiltAlsNichtEingebracht kalender2026 true (tagNr 2026 12 11) 14 (some (tagNr 2026 12 29)) = .besteht ∧
    schriftsatzGiltAlsNichtEingebracht kalender2026 true (tagNr 2026 12 11) 14 none = .besteht ∧
    schriftsatzGiltAlsNichtEingebracht kalender2026 false (tagNr 2026 12 11) 14 none = .nichtGeregelt ∧
    verbesserungDarfRechtskraftNichtBeruehren true = .ausgeschlossen ∧ verbesserungDarfRechtskraftNichtBeruehren false = .nichtGeregelt := by decide

/-- Vergleichsversuch vor der Klage; Rechtsmittel gegen die Entscheidung nie; kein Anwaltszwang; Mediationsvergleich nur über eine schriftliche Vereinbarung einer Zivilsache aus Mediation oder Verbraucherschlichtung. -/
theorem vergleichsversuch433_beispiele :
    ladungZumVergleichsversuchBeantragbar true true = .besteht ∧ ladungZumVergleichsversuchBeantragbar true false = .nichtGeregelt ∧
    ladungZumVergleichsversuchBeantragbar false true = .nichtGeregelt ∧
    ladungAnPersonenImOrtMitMehrerenBezirksgerichten true true = .besteht ∧ ladungAnPersonenImOrtMitMehrerenBezirksgerichten true false = .nichtGeregelt ∧
    ladungAnPersonenImOrtMitMehrerenBezirksgerichten false true = .nichtGeregelt ∧
    rechtsmittelGegenEntscheidungUeberVergleichsantrag true = .ausgeschlossen ∧ rechtsmittelGegenEntscheidungUeberVergleichsantrag false = .nichtGeregelt ∧
    anwaltszwangImVerfahrenNach433 true = .ausgeschlossen ∧ anwaltszwangImVerfahrenNach433 false = .nichtGeregelt ∧
    gerichtlicherVergleichUeberVereinbarung .mediation true true true = .besteht ∧ gerichtlicherVergleichUeberVereinbarung .verbraucherSchlichtung true true true = .besteht ∧
    gerichtlicherVergleichUeberVereinbarung .andere true true true = .nichtGeregelt ∧ gerichtlicherVergleichUeberVereinbarung .mediation false true true = .nichtGeregelt ∧
    gerichtlicherVergleichUeberVereinbarung .mediation true false true = .nichtGeregelt ∧ gerichtlicherVergleichUeberVereinbarung .mediation true true false = .nichtGeregelt := by decide

/-- Anbringen zu Protokoll: nur ohne anwaltliche Vertretung; Klage und Widerspruch beim Aufenthaltsgericht (der Widerspruch nur im bezirksgerichtlichen Verfahren). -/
theorem protokoll434_beispiele :
    anbringenZuProtokoll false = .besteht ∧ anbringenZuProtokoll true = .ausgeschlossen ∧
    protokollarischBeimAufenthaltsgericht .klage true = .besteht ∧ protokollarischBeimAufenthaltsgericht .klage false = .besteht ∧
    protokollarischBeimAufenthaltsgericht .widerspruchGegenVersaeumungsurteil true = .besteht ∧
    protokollarischBeimAufenthaltsgericht .widerspruchGegenVersaeumungsurteil false = .ausgeschlossen ∧
    protokollarischBeimAufenthaltsgericht .sonstiges true = .nichtGeregelt ∧
    protokollUnverzueglichAnProzessgericht true = .besteht ∧ protokollUnverzueglichAnProzessgericht false = .nichtGeregelt := by decide

/-- Anleitung bei Klagen und Belehrung bei Protokollklagen. -/
theorem klage435_beispiele :
    anleitungVorErledigungDerKlage true false .ja = .besteht ∧ anleitungVorErledigungDerKlage true true .ja = .nichtGeregelt ∧
    anleitungVorErledigungDerKlage false false .ja = .nichtGeregelt ∧ anleitungVorErledigungDerKlage true false .nein = .nichtGeregelt ∧
    anleitungVorErledigungDerKlage true false .offen = .offen ∧
    belehrungDesKlaegers .rechtswegUnzulaessig = .besteht ∧ belehrungDesKlaegers .gerichtUnzustaendig = .besteht ∧
    belehrungDesKlaegers .persoenlicheBefugnisFehlt = .besteht ∧ belehrungDesKlaegers .beklagterNichtProzessfaehig = .besteht ∧
    belehrungDesKlaegers .offenbarUnbegruendet = .besteht ∧ belehrungDesKlaegers .keine = .nichtGeregelt ∧
    schriftlicheBelehrungAufVerlangen .gerichtUnzustaendig true = .besteht ∧ schriftlicheBelehrungAufVerlangen .gerichtUnzustaendig false = .nichtGeregelt ∧
    schriftlicheBelehrungAufVerlangen .offenbarUnbegruendet true = .nichtGeregelt ∧ schriftlicheBelehrungAufVerlangen .keine true = .nichtGeregelt ∧
    verweigerungDerAufnahme true true = .ausgeschlossen ∧ verweigerungDerAufnahme true false = .nichtGeregelt ∧ verweigerungDerAufnahme false true = .nichtGeregelt := by decide

/-- Bei offenbar unbegründeter Klage gibt es nur die mündliche Belehrung: Das Recht auf schriftliche Belehrung hängt vom Verlangen nicht ab (`nichtGeregelt` in jedem Fall). -/
theorem keine_schriftliche_belehrung_bei_unbegruendeter_klage (v : Bool) :
    schriftlicheBelehrungAufVerlangen .offenbarUnbegruendet v = .nichtGeregelt := by
  cases v <;> rfl

/-- Anberaumung am Tag der Klage nur in dringenden Fällen (Wertung); die Ladung des Klägers ist vollständig, wenn alle Teile da sind. -/
theorem ladung437_beispiele :
    tagsatzungAmTagDerKlage .ja = .besteht ∧ tagsatzungAmTagDerKlage .nein = .nichtGeregelt ∧ tagsatzungAmTagDerKlage .offen = .offen ∧
    ladungDesKlaegersVollstaendig ⟨true, true, true, true⟩ = .besteht ∧ ladungDesKlaegersVollstaendig ⟨false, true, true, true⟩ = .ausgeschlossen ∧
    ladungDesKlaegersVollstaendig ⟨true, false, true, true⟩ = .ausgeschlossen ∧ ladungDesKlaegersVollstaendig ⟨true, true, false, true⟩ = .ausgeschlossen ∧
    ladungDesKlaegersVollstaendig ⟨true, true, true, false⟩ = .ausgeschlossen := by decide

/-- Die Anordnung am Tag der Klage ist monoton in der Wertung ‚dringend‘. -/
theorem tagsatzung_am_tag_der_klage_monoton : Monoton tagsatzungAmTagDerKlage := by
  intro z z' h
  simp only [Verfeinerbar.Verfeinert, Wertung.Verfeinert] at *
  cases z <;> cases z' <;> revert h <;> decide

end AustrianLawLean.ZPO.Bezirksgericht431
