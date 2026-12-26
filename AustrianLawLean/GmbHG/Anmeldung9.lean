import AustrianLawLean.GmbHG.Gruendung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Anmeldung, vereinfachte Gründung, Einzahlung, Eintragung und Veröffentlichung (§§ 9 bis 12 GmbHG)

Das Modul erfasst die Anmeldung der Gesellschaft mit ihren Beilagen und der Zeichnung (§ 9), die vereinfachte Gründung (§ 9a), die Mindesteinzahlung, den Weg der Einzahlung, die Erklärungen und Nachweise der Anmeldung, die Haftung der Geschäftsführer für falsche Angaben und ihre Verjährung (§ 10), die Differenzhaftung bei Sacheinlagen (§ 10a), den Inhalt der Eintragung (§ 11) und die Veröffentlichung (§ 12). Beträge stehen in Cent. Das Modul `Gruendung` rechnet § 10 Abs 1 und § 9a schon vereinfacht; die Sätze `einzahlung10_wie_gruendung`, `einlage10_wie_gruendung` und `vereinfacht9a_wie_gruendung` vergleichen beide Fassungen für alle Eingaben, `vereinfacht9a_lesarten_gruendung` zeigt die Abweichung. Bausteine: `folgeWenn` und `notwendigeBedingung` (`Revisionszulaessigkeit502`), `Regel`, `Ende` und `argKalender` (`Grundlagen.Fristende`), `Datum.plusJahre` (`Grundlagen.Datum`).

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 9 (`NOR40078407`), § 9a (`NOR40258369`), § 10 (`NOR40258370`), § 10a (`NOR12037441`), § 11 (`NOR40161277`), § 12 (`NOR40152067`).

Zitate:
* **§ 9 GmbHG:**
  * § 9 Abs 1: „Die Eintragung der Gesellschaft in das Firmenbuch kann nur auf Grund einer Anmeldung erfolgen, die von sämtlichen Geschäftsführern unterzeichnet ist.“
  * § 9 Abs 2 Satz 1: „Der Anmeldung sind beizuschließen:“
  * § 9 Abs 2 Z 1: „der Gesellschaftsvertrag in notarieller Ausfertigung;“
  * § 9 Abs 2 Z 2: „die Urkunden über die Bestellung der Geschäftsführer und gegebenenfalls des Aufsichtsrats in beglaubigter Form.“
  * § 9 Abs 3: „Zugleich mit der Anmeldung haben die Geschäftsführer ihre Unterschrift vor dem Registergerichte zu zeichnen oder die Zeichnung in beglaubigter Form vorzulegen.“
* **§ 9a GmbHG:**
  * § 9a Abs 1: „Eine Gesellschaft kann nach Maßgabe der Abs. 2 bis 8 vereinfacht gegründet werden, wenn es sich um eine Gesellschaft gemäß § 3 Abs. 2 handelt, deren einziger Gesellschafter eine natürliche Person und zugleich einziger Geschäftsführer ist, und wenn ein Kreditinstitut die in Abs. 6 und 7 genannten Leistungen erbringt.“
  * § 9a Abs 2: „Das Stammkapital beträgt 10 000 Euro; darauf sind 5 000 Euro bar einzuzahlen.“
  * § 9a Abs 3: „Die Erklärung über die Errichtung der Gesellschaft beschränkt sich auf den Mindestinhalt des § 4 Abs. 1 und die Bestellung des Geschäftsführers sowie gegebenenfalls auf Regelungen über den Ersatz der Gründungskosten (§ 7 Abs. 2) bis zu einem Höchstbetrag von 500 Euro und über die Verteilung des Bilanzgewinns, wenn sie einer besonderen Beschlussfassung von Jahr zu Jahr vorbehalten wird (§ 35 Abs. 1 Z 1).“
  * § 9a Abs 4 Satz 1: „Die Erklärung über die Errichtung der Gesellschaft bedarf abweichend von § 4 Abs. 3 nicht der Form eines Notariatsakts, sondern hat in elektronischer Form auf eine Weise zu erfolgen, bei der die Identität des Gesellschafters zweifelsfrei festgestellt werden kann.“
  * § 9a Abs 4 Satz 2: „Der Bundesminister für Justiz hat den Inhalt der Errichtungserklärung sowie die technischen Details der bei der Abgabe der Erklärung einzuhaltenden Vorgangsweise durch Verordnung näher zu regeln.“
  * § 9a Abs 5 Satz 1: „Die Anmeldung der Gesellschaft zur Eintragung im Firmenbuch bedarf abweichend von § 11 Abs. 1 UGB nicht der beglaubigten Form, sondern hat in elektronischer Form auf eine Weise zu erfolgen, bei der die Identität des Gesellschafters zweifelsfrei festgestellt werden kann.“
  * § 9a Abs 5 Satz 2: „Der Bundesminister für Justiz hat den Inhalt der Anmeldung zum Firmenbuch sowie die technischen Details der bei der Anmeldung einzuhaltenden Vorgangsweise durch Verordnung näher zu regeln.“
  * § 9a Abs 6 Satz 1: „Das Kreditinstitut gemäß § 10 Abs. 2 hat anlässlich der Einzahlung der bar zu leistenden Stammeinlage auf ein neu eröffnetes Konto des zukünftigen Gesellschafters und Geschäftsführers dessen Identität durch persönliche Vorlage seines amtlichen Lichtbildausweises festzustellen und zu überprüfen (§ 6 FM-GwG).“
  * § 9a Abs 6 Satz 2: „Dies gilt auch dann, wenn der Gesellschafter und Geschäftsführer bereits Kunde des Kreditinstituts ist.“
  * § 9a Abs 6 Satz 3: „Der Gesellschafter und Geschäftsführer hat überdies abweichend von § 9 Abs. 3 seine Unterschrift vor dem Kreditinstitut zu zeichnen (Musterzeichnung).“
  * § 9a Abs 7 Satz 1: „Das Kreditinstitut hat nach Einholung einer entsprechenden Entbindung vom Bankgeheimnis (§ 38 Abs. 2 Z 5 BWG) die Bankbestätigung, eine Kopie des Lichtbildausweises des zukünftigen Gesellschafters und Geschäftsführers sowie die Musterzeichnung auf elektronischem Weg direkt an das Firmenbuch zu übermitteln.“
  * § 9a Abs 7 Satz 2: „Der Bundesminister für Justiz hat die technischen Details der bei dieser Übermittlung einzuhaltenden Vorgangsweise durch Verordnung näher zu regeln.“
  * § 9a Abs 8: „Die gemäß Abs. 4, 5 und 7 übermittelten Dokumente gelten als Originalurkunden.“
* **§ 10 GmbHG:**
  * § 10 Abs 1 Satz 1: „Auf jede bar zu leistende Stammeinlage muß mindestens ein Viertel, jedenfalls aber ein Betrag von 70 Euro eingezahlt sein; soweit auf eine Stammeinlage weniger als 70 Euro bar zu leisten sind, muß die Bareinlage voll eingezahlt sein.“
  * § 10 Abs 1 Satz 2: „Auf die bar zu leistenden Einlagen müssen mindestens insgesamt 5 000 Euro eingezahlt sein; sind sie gemäß § 6a Abs. 2 bis 4 niedriger, müssen sie bar voll eingezahlt sein.“
  * § 10 Abs 1 Satz 3: „Insofern auf eine Stammeinlage nach dem Gesellschaftsvertrag die Vergütung für übernommene Vermögensgegenstände angerechnet werden soll, muß die Leistung sofort im vollen Umfang bewirkt werden.“
  * § 10 Abs 2 Satz 1: „Der vor der Anmeldung der Gesellschaft eingeforderte Betrag kann nur durch Gutschrift bei einem inländischen Kreditinstitut oder einem CRR-Kreditinstitut im Sinn des § 9 BWG auf ein Konto der Gesellschaft oder der Geschäftsführer zu deren freien Verfügung oder auf ein Anderkonto des beurkundenden Notars als Treuhänder zur Verfügung des Treuhänders und Weiterleitung an die Gesellschaft nach Eintragung derselben eingezahlt werden.“
  * § 10 Abs 2 Satz 2: „Forderungen der Geschäftsführer aus diesen Einzahlungen gegen Kreditinstitute gelten als Forderungen der Gesellschaft.“
  * § 10 Abs 3 Satz 1: „In der Anmeldung ist die Erklärung abzugeben, daß die bar zu leistenden Stammeinlagen in dem eingeforderten Betrag bar eingezahlt sind und daß die eingezahlten Beträge sowie die Vermögensgegenstände, die nach dem Gesellschaftsvertrag nicht bar auf die Stammeinlagen zu leisten sind, sich in der freien Verfügung der Geschäftsführer oder des Treuhänders gemäß Abs. 2 befinden.“
  * § 10 Abs 3 Satz 2: „Es ist nachzuweisen, daß die Geschäftsführer in der Verfügung über den eingezahlten Betrag nicht, namentlich nicht durch Gegenforderungen, beschränkt sind.“
  * § 10 Abs 3 Satz 3: „Der Nachweis der Einzahlung der in bar zu leistenden Einlagen ist jedenfalls durch Vorlage einer schriftlichen Bestätigung eines Kreditinstituts oder des Notars als Treuhänder zu führen; für die Richtigkeit der Bestätigung ist das Kreditinstitut oder der Notar als Treuhänder der Gesellschaft verantwortlich.“
  * § 10 Abs 3 Satz 4: „Sind von dem eingezahlten Betrag Abgaben, Gebühren und Kosten bezahlt worden, so ist dies nach Art und Höhe der Beträge nachzuweisen.“
  * § 10 Abs 4: „Für einen durch falsche Angaben verursachten Schaden haften die Geschäftsführer der Gesellschaft persönlich zur ungeteilten Hand.“
  * § 10 Abs 5: „Diese Ersatzansprüche verjähren in fünf Jahren von der Eintragung der Gesellschaft an.“
  * § 10 Abs 6: „Vergleiche und Verzichtleistungen hinsichtlich solcher Ansprüche haben keine rechtliche Wirkung, soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist.“
* **§ 10a GmbHG:**
  * § 10a Abs 1: „Erreicht der Wert einer Sacheinlage im Zeitpunkt der Anmeldung der Gesellschaft zur Eintragung in das Firmenbuch nicht den Betrag der dafür übernommenen Stammeinlage, so hat der Gesellschafter in Höhe des Fehlbetrags eine Einlage in Geld zu leisten.“
  * § 10a Abs 2: „Der Anspruch der Gesellschaft verjährt in fünf Jahren seit der Eintragung der Gesellschaft in das Firmenbuch.“
* **§ 11 GmbHG:**
  * § 11 Satz 1: „Die Eintragung der Gesellschaft wird durch Eintragung des Gesellschaftsvertrags in das Firmenbuch vorgenommen.“
  * § 11 Satz 2: „Bei der Eintragung sind die Firma, der Sitz sowie die für Zustellungen maßgebliche Geschäftsanschrift der Gesellschaft, der Tag des Abschlusses des Gesellschaftsvertrags, die Höhe des Stammkapitals, Name und Geburtsdatum der Gesellschafter, gegebenenfalls die Firmenbuchnummer, die Höhe ihrer Stammeinlagen und der darauf geleisteten Einzahlungen, Name und Geburtsdatum des Vorsitzenden, seines Stellvertreters und der übrigen Mitglieder des Aufsichtsrats, allfällige Bestimmungen des Gesellschaftsvertrags über die Zeitdauer der Gesellschaft sowie Name und Geburtsdatum der Geschaftsführer anzugeben.“
  * § 11 Satz 3: „Ferner ist einzutragen, welche Vertretungsbefugnis die Geschäftsführer haben.“
  * § 11 Satz 4: „Gegebenenfalls sind auch die Inanspruchnahme der Gründungsprivilegierung nach § 10b und die Höhe der für die einzelnen Gesellschafter festgesetzten gründungsprivilegierten Stammeinlagen einzutragen.“
* **§ 12 GmbHG:**
  * § 12 Satz 1: „Für die Veröffentlichung der Eintragung gilt § 10 UGB mit der Maßgabe, dass die Bekanntmachung im Amtsblatt zur Wiener Zeitung unterbleibt.“
  * § 12 Satz 2: „In die Veröffentlichung sind gegebenenfalls auch folgende Bestimmungen des Gesellschaftsvertrags aufzunehmen:“
  * § 12 Z 1: „Bestimmungen über die Art, in der die von der Gesellschaft ausgehenden Bekanntmachungen zu veröffentlichen sind;“
  * § 12 Z 2: „die in § 6 Abs. 4 bezeichneten Bestimmungen.“

Quelle aller Zitate: RIS, Bundesrecht konsolidiert, GmbHG in der geltenden Fassung vom 19. Dezember 2026 (CC BY 4.0). § 11 Satz 2 steht im RIS mit ‚Geschaftsführer‘ (ohne Umlaut); das Zitat gibt den RIS-Text unverändert wieder.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 9 (4 Treffer), § 9a (0 Treffer), § 10 (47 Treffer), § 10a (1 Treffer), § 11 (9 Treffer), § 12 (3 Treffer). Je Paragraph höchstens zehn Rechtssätze gelesen; bei § 10 sind die übrigen 37 Treffer nicht gelesen (die gelesenen sind nur ein Ausschnitt). 0 Treffer zu § 9a heißt nur, dass unter dieser Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. RS0126313 ist unter § 10 und § 10a verzeichnet und steht hier einmal. Rechtssätze im Wortlaut:
* § 9, OGH **RS0005933** (`ECLI:AT:OGH0002:1979:RS0005933`, 6Ob14/78; 6Ob17/91; 6Ob193/97v; 6Ob330/98t; 6Ob33/20a; 6Ob77/25d; 2026-04-22): »Der Geschäftsführer einer Gesellschaft mbH, der gemäß § 51 GmbHG die Abänderung des Gesellschaftsvertrages zum Handelsregister anmeldet, kann in dieser Eigenschaft auch im eigenen Namen gegen den Beschluß des Registergerichtes Rekurs erheben. Die hiezu von ihm erteilte Vollmacht muß er daher nicht firmenmäßig zeichnen.« Einordnung: Der Geschäftsführer, der die Änderung des Gesellschaftsvertrags anmeldet, kann im eigenen Namen Rekurs erheben (Entscheidungen von 1979 bis 2026); betrifft § 51 und das Rechtsmittelverfahren, nicht modelliert.
* § 9, OGH **RS0059344** (`ECLI:AT:OGH0002:1970:RS0059344`, 7Ob158/70; 8Ob260/02x; 2003-02-13): »Die nach dem Gesetz von sämtlichen Geschäftsführern zu unterzeichnende Anmeldung kann nicht von einem Geschäftsführer zurückgenommen werden.« Einordnung: Die von sämtlichen Geschäftsführern zu unterzeichnende Anmeldung kann nicht von einem Geschäftsführer zurückgenommen werden (Entscheidungen von 1970 und 2003); modelliert in `zuruecknahmeDerAnmeldung9` (einer von mehreren: `ausgeschlossen`; mehrere, aber nicht alle: `offen`).
* § 9, OGH **RS0006925** (`ECLI:AT:OGH0002:1977:RS0006925`, 6Ob3/77; 6Ob1/79; 6Ob2/85; 6Ob23/88; 6Ob330/98t; 1999-05-20): »Das Interesse des einzelnen Gesellschafters an der Aufrechterhaltung der Eintragung ist nur ein wirtschaftliches.« Einordnung: Das Interesse des einzelnen Gesellschafters an der Aufrechterhaltung der Eintragung ist nur ein wirtschaftliches (Entscheidungen von 1977 bis 1999); Rechtsmittelbefugnis im Firmenbuchverfahren, nicht modelliert.
* § 9, OGH **RS0059346** (`ECLI:AT:OGH0002:1978:RS0059346`, 1Ob752/77; 3Ob21/90; 1990-01-24): »Der Gesellschafterliste kommt keine Publizitätswirkung zu, sie begründet keine Rechte und gewährt keinen Gutglaubensschutz.« Einordnung: Der Gesellschafterliste kommt keine Publizitätswirkung zu (Entscheidungen von 1978 und 1990); die Liste ist keine Beilage nach dem geltenden § 9 Abs 2, nicht modelliert.
* § 10, OGH **RS0059584** (`ECLI:AT:OGH0002:1991:RS0059584`, 4Ob546/91; 8Ob629/93; 3Ob323/97i; 4Ob284/99i; 2Ob144/00s; 6Ob76/00w; 7Ob65/01m; 3Ob99/08t; 1Ob170/25v; 2026-01-27): »Die Bank haftet, wenn die Bestätigung nach § 10 Abs 3 GmbHG schon im Zeitpunkt ihrer Ausstellung bedenklich war.« Einordnung: Die Bank haftet, wenn die Bestätigung schon bei der Ausstellung bedenklich war (Entscheidungen von 1991 bis 2026); modelliert in `haftungFuerDieBestaetigung10` (Wertung ohne Voreinstellung).
* § 10, OGH **RS0049450** (`ECLI:AT:OGH0002:1987:RS0049450`, 8Ob543/87; 8Ob624/88; 8Ob4/91; 9ObA416/97k; 1Ob228/99g; 9Ob99/00z; 8Ob165/99v; 6Ob287/00z; 1Ob144/01k; 7Ob65/01m; 8Ob259/02z; 6Ob196/05z; 6Ob72/06s; 3Ob235/12y; 6Ob122/14f; 17Ob2/25f; 2025-06-26): »Auf Delikt beruhende Schadenersatzansprüche von Gesellschaftsgläubigern gegen Organe der Gesellschaft sind kein Bestandteil des Vermögens der Gesellschaft und können daher nicht vom Masseverwalter der Gesellschaft geltend gemacht werden.« Einordnung: Deliktische Ansprüche von Gesellschaftsgläubigern gegen Organe gehören nicht zum Vermögen der Gesellschaft (Entscheidungen von 1987 bis 2025); Insolvenzrecht, nicht modelliert; Gläubiger als Anspruchsteller sind in `haftungDerGeschaeftsfuehrer10` ‚nicht geregelt‘.
* § 10, OGH **RS0059448** (`ECLI:AT:OGH0002:1991:RS0059448`, 4Ob546/91; 7Ob65/01m; 6Ob214/24z; 2025-04-30): »Dem schuldhaft gegen § 10 Abs 3 GmbHG verstoßenden Geschäftsführer ist die Einwendung, daß es im Fall des Nichtabgebens der unrichtigen Erklärung (mangels entsprechender eine gesetzmäßige Eintragung der Gesellschaft ermöglichender Mittel) gar nicht zur Entstehung der Gesellschaft gekommen wäre, so daß sie auch nicht Träger von Schadenersatzansprüchen sein könne, auf Grund des Zweckes dieser Schadenersatzbestimmung, welche sonst gänzlich unanwendbar wäre, versagt. Es ist daher stets zu fingieren, daß die Gesellschaft ohne die falschen Angaben des Geschäftsführers ordnungsgemäß dotiert und daher eingetragen worden wäre. Die Geschäftsführer haben infolge dessen als Ersatz jedenfalls den auf die Stammeinlage (beziehungsweise den nach § 10 Abs 1 GmbHG einzuzahlenden Teil) fehlenden Betrag zu leisten. Dasselbe gilt auch für die Ersatzpflicht der Bank gegenüber der Gesellschaft.« Einordnung: Dem schuldhaft gegen § 10 Abs 3 verstoßenden Geschäftsführer ist der Einwand versagt, die Gesellschaft wäre sonst nicht entstanden; als Ersatz ist jedenfalls der fehlende Betrag zu leisten (Entscheidungen von 1991 bis 2025); modelliert in `mindestersatz10`, siehe Spannungen.
* § 10, OGH **RS0059432** (`ECLI:AT:OGH0002:1977:RS0059432`, 6Ob575/77; 8Ob546/81; 4Ob546/91; 1Ob617/91; 6Ob244/97v; 8ObA182/97s; 1Ob126/01p; 9Ob208/02g; 6Ob265/02t; 8Ob260/02x; 10Ob4/03s; 6Ob9/16s; 6Ob41/18z; 1Ob81/18w; 6Ob189/19s; 6Ob209/20h; 6Ob132/21m; 5Ob171/22s; 1Ob12/25h; 2025-02-25): »Nach dem Entstehen der Gesellschaft mit beschränkter Haftung haftet jeder Geschäftsführer nur der Gesellschaft gegenüber, eine Haftung des Geschäftsführers dem einzelnen Gesellschafter gegenüber wird im Gesetz nicht statuiert.« Einordnung: Nach dem Entstehen der Gesellschaft haftet jeder Geschäftsführer nur der Gesellschaft gegenüber, eine Haftung gegenüber dem einzelnen Gesellschafter wird im Gesetz nicht statuiert (Entscheidungen von 1977 bis 2025); modelliert in `haftungDerGeschaeftsfuehrer10` (gegenüber dem Gesellschafter ‚nicht geregelt‘, kein Ausschluss).
* § 10, OGH **RS0132873** (`ECLI:AT:OGH0002:2019:RS0132873`, 6Ob112/19t; 2019-09-24): »Bei der vorzeitigen Beendigung der Gründungsprivilegierung nach § 10b Abs 5 GmbHG gilt für die Art der Erfüllung der Einzahlungspflichten § 10 Abs 2 GmbHG entsprechend. Weiters sind die Erklärungen und Nachweise nach § 10 Abs 3 GmbHG abzugeben.« Einordnung: Bei vorzeitiger Beendigung der Gründungsprivilegierung nach § 10b Abs 5 gelten § 10 Abs 2 und 3 entsprechend (2019); betrifft den außer Kraft getretenen § 10b, nicht modelliert.
* § 10, OGH **RS0131800** (`ECLI:AT:OGH0002:2017:RS0131800`, 6Ob194/17y; 2017-11-21): »Vor der Einforderung von Nachschüssen sind zunächst die offenen Stammeinlagen einzufordern. Dies trifft aber nur für solche Stammeinlagen zu, die auch tatsächlich eingefordert werden können. In der Phase einer Gründungsprivilegierung nach § 10b GmbHG muss die Gesellschaft daher nur die gründungsprivilegierten Stammeinlagen voll einfordern, bevor sie eine Nachschusspflicht durchsetzen kann.« Einordnung: Vor der Einforderung von Nachschüssen sind die offenen Stammeinlagen einzufordern, bei Gründungsprivilegierung nur die privilegierten (2017); betrifft Nachschüsse und § 10b, nicht modelliert.
* § 10, OGH **RS0130284** (`ECLI:AT:OGH0002:2015:RS0130284`, 6Ob147/15h; 6Ob74/16z; 6Ob65/17b; 2017-04-19): »GmbHG; § 54 Abs 3 GmbHG; § 10b GmbHG; § 127 GmbHG: Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag, a) in § 6 Abs 1 zweiter Satz GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) die Wortfolge „muss mindestens 35.000 Euro erreichen und“, b) § 10 Abs 1 zweiter Satz und § 54 Abs 3 erster Satz GmbHG jeweils in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13), c) § 10b GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) und d) § 127 Abs 13 bis Abs 16 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) als verfassungswidrig aufzuheben.« Einordnung: Antrag des OGH an den VfGH auf Aufhebung von Bestimmungen in der Fassung des AbgÄG 2014 (Entscheidungen von 2015 bis 2017); Beträge einer früheren Fassung, nicht modelliert.
* § 10, OGH **RS0131364** (`ECLI:AT:OGH0002:2017:RS0131364`, 6Ob65/17b; 2017-04-19): »§ 6 Abs 1 und § 10 Abs 1 GmbHG idF des Abgabenänderungsgesetzes 2014, BGBl I 2014/13 sind nicht verfassungswidrig.« Einordnung: § 6 Abs 1 und § 10 Abs 1 in der Fassung des AbgÄG 2014 sind nicht verfassungswidrig (2017); frühere Fassung, nicht modelliert.
* § 10, OGH **RS0129708** (`ECLI:AT:OGH0002:2014:RS0129708`, 6Ob111/14p; 2014-10-09): »Der Oberste Gerichtshof stellt gemäß Art 89 Abs 2 B‑VG (Art 140 B‑VG) an den Verfassungsgerichtshof den Antrag, a) in § 6 Abs 1 und in § 54 Abs 3 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) jeweils den Betrag „35.000“, b) in § 10 Abs 1 GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) den Betrag „17.500“ und c) § 10b GmbHG in der Fassung des Abgabenänderungsgesetzes 2014 (AbgÄG 2014, BGBl I 2014/13) als verfassungswidrig aufzuheben. An Stelle der unter a) und b) genannten Beträge mögen wieder die davor geltenden Beträge laut der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2013 (GesRÄG 2013, BGBl I 2013/109), nämlich in § 6 Abs 1 und § 54 Abs 3 GmbHG „10.000“ und in § 10 Abs 1 GmbHG „5.000“ in Geltung gesetzt werden.« Einordnung: Antrag des OGH an den VfGH zu den Beträgen in der Fassung des AbgÄG 2014 (2014); frühere Fassung, nicht modelliert.
* § 10 und § 10a, OGH **RS0126313** (`ECLI:AT:OGH0002:2010:RS0126313`, 3Ob86/10h; 2010-10-13): »Sind bei Erhöhung des Stammkapitals einer GmbH aus Gesellschaftsmitteln (nominelle Kapitalerhöhung) die in der Bilanz ausgewiesenen, in Stammkapital umgewandelten Rücklagen nicht ausreichend werthaltig, besteht für die Gesellschafter gegenüber der GmbH dennoch keine Einlagenverpflichtung (zur realen Kapitalaufbringung) durch Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (§§ 6a, 10, 10a GmbHG).« Einordnung: Bei der nominellen Kapitalerhöhung besteht keine Pflicht zur Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (2010); modelliert in `differenzhaftungAnwendbar10a`.
* § 11, OGH **RS0113659** (`ECLI:AT:OGH0002:2000:RS0113659`, 6Ob8/00w; 6Ob7/00y; 6Ob81/02h; 6Ob123/06s; 2006-08-31): »Die Einbringung einer atypischen stillen Beteiligung ist als Sacheinlage zu beurteilen. Es gilt der Grundsatz der realen Kapitalaufbringung, insbesondere auch bei Kapitalerhöhungen. Bei unzulässigen wertlosen Sacheinlagen ist das Eintragungsgesuch abzuweisen. Die Gesellschaft ist an die Bilanzansätze des Einbringers nicht gebunden. Es besteht keine sichere Gewähr, dass die Schlussbilanz des einbringenden Unternehmens den wahren Wert zum Ausdruck bringt. Die Prüfpflicht des Firmenbuchgerichts besteht immer dann, wenn Zweifel an der korrekten Bewertung von Sacheinlagen auftreten.« Einordnung: Atypische stille Beteiligung als Sacheinlage, Grundsatz der realen Kapitalaufbringung, Prüfpflicht des Firmenbuchgerichts (Entscheidungen von 2000 bis 2006); Prüfung durch das Gericht, nicht modelliert.
* § 11, OGH **RS0087648** (`ECLI:AT:OGH0002:1995:RS0087648`, 10Ob514/95; 6Ob519/96; 1996-05-08): »Da der gutgläubige Erwerb eines exekutiven Pfandrechtes nicht möglich ist, kann ein Gesellschaftsgläubiger nicht im Vertrauen auf die Noch-Richtigkeit der Eintragung im Firmenbuch die vermeintlich ausständige, in Wahrheit aber voll aufgebrachte Stammeinlage pfänden und daher vom betreffenden Gesellschafter nicht ein zweites Mal die Zahlung der bereits geleisteten Stammeinlage verlangen.« Einordnung: Kein gutgläubiger Erwerb eines exekutiven Pfandrechts an einer schon aufgebrachten Stammeinlage im Vertrauen auf das Firmenbuch (Entscheidungen von 1995 und 1996); Exekutionsrecht, nicht modelliert.
* § 11, OGH **RS0103900** (`ECLI:AT:OGH0002:1996:RS0103900`, 1Ob509/96; 1996-04-23): »Durch die Eintragung im Firmenbuch erlangt eine Gesellschaft mit beschränkter Haftung die Rechtsstellung einer juristischen Person.« Einordnung: Durch die Eintragung erlangt die Gesellschaft die Rechtsstellung einer juristischen Person (1996); modelliert in `rechtspersoenlichkeit11`.
* § 11, OGH **RS0059773** (`ECLI:AT:OGH0002:1990:RS0059773`, 6Ob11/90; 6Ob12/90; 6Ob13/90; 1990-05-31): »Eine Umschreibung der beabsichtigten wesentlichen Geschäftstätigkeit der Gesellschaft durch Zitierung der dafür in Betracht kommenden gewerberechtlichen Grundlagen nach der Gewerbeordnung kann dem Erfordernis des § 4 Abs 1 Z 2 GmbHG entsprechen. Sachlich gerechtfertigte Zweifel am Wahrheitsgehalt des im Gesellschaftsvertrag festgelegten Unternehmensgegenstandes hat das Registergericht aufzugreifen und den Geschäftsführer zur Beseitigung dieser Zweifel aufzufordern.« Einordnung: Umschreibung des Unternehmensgegenstands und Prüfung durch das Registergericht (1990); betrifft § 4 Abs 1 Z 2, nicht modelliert.
* § 11, OGH **RS0059639** (`ECLI:AT:OGH0002:1973:RS0059639`, 6Ob96/73; 8Ob253/75; 6Ob1/79; 1979-02-28): »Das Registergericht hat sich nicht auf eine Prüfung der formellen Voraussetzungen der Eintragung zu beschränken, sondern muß auch die sachlichen (materiellen) Voraussetzungen prüfen.« Einordnung: Das Registergericht prüft auch die materiellen Voraussetzungen der Eintragung (Entscheidungen von 1973 bis 1979); Prüfung durch das Gericht, nicht modelliert.
* § 11, OGH **RS0087395** (`ECLI:AT:OGH0002:1978:RS0087395`, 6Ob1/78; 1978-02-20): »Das Gesetz legt weder den Umfang der Prüfungspflicht des Registergerichtes fest noch enthält es Bestimmungen darüber, wie die Sacheinlagen bei einer Vereinigung von Gesellschaften mit beschränkter Haftung zu bewerten sind. Die Ansicht, daß § 11 Abs 1 GmbHG bei der Anmeldung der Verschmelzung von Gesellschaften mit beschränkter Haftung anzuwenden ist, ist nicht offenbar gesetzwidrig.« Einordnung: Umfang der Prüfungspflicht bei der Verschmelzung (1978); nennt einen ‚§ 11 Abs 1‘, den der geltende § 11 nicht hat (frühere Gliederung, nicht geprüft), nicht modelliert.
* § 11, OGH **RS0059507** (`ECLI:AT:OGH0002:1977:RS0059507`, 6Ob28/76; 1977-04-14): »Durch die Bewilligung der Eintragung durch das Erstgericht und deren Vollzug im Handelsregister ist die Gesellschaft mit beschränkter Haftung zunächst einmal jedenfalls existent geworden und ihr rechtsgeschäftliches Handeln im Geschäftsverkehr keinesfalls ohne Wirkung. Mit Rücksicht auf die Gläubiger der Gesellschaft und überhaupt auf die Sicherheit des Rechtsverkehrs kann ein Erfolg des gegen die Bewilligung der Eintragung gerichteten Rekurses in einem solchen Fall nicht auf den Zeitpunkt der seinerzeitigen Eintragung zurückbezogen werden.« Einordnung: Nach Eintragung ist die Gesellschaft existent; ein erfolgreicher Rekurs gegen die Eintragung wirkt nicht zurück (1977); Rechtsmittelverfahren, nicht modelliert.
* § 11, OGH **RS0059165** (`ECLI:AT:OGH0002:1966:RS0059165`, 1Ob75/66; 8Ob237/66; 8Ob133/67; 6Ob79/69; 6Ob4/73; 6Ob96/73; 1973-04-26): »Genossenschaften ist eine Beteiligung an Gesellschaften (hier: GmbH) insoweit gestattet, als diese der Förderung des Erwerbes oder der Wirtschaft der Mitglieder der Genossenschaft zu dienen bestimmt ist.« Einordnung: Beteiligung von Genossenschaften an einer GmbH (Entscheidungen von 1966 bis 1973); Genossenschaftsrecht, nicht modelliert.
* § 11, OGH **RS0059686** (`ECLI:AT:OGH0002:1958:RS0059686`, 2Ob341/58; 1958-12-17): »Bezüglich der im Gesetze nicht vorgesehenen Eintragungen sind die Vorschriften über die Publizitätswirkung des Handelsregisters (§ 15 HGB) nicht wirksam. § 11 Abs 2 GmbHG muß im Zusammenhalte mit § 12 GmbHG verstanden werden. Für die Publizitätswirkung des Handelsregisters müssen Eintragung und Bekanntmachung zusammentreffen.« Einordnung: Publizitätswirkung nach § 15 HGB nur für vorgesehene Eintragungen; Eintragung und Bekanntmachung müssen zusammentreffen (1958); nennt einen ‚§ 11 Abs 2‘, den der geltende § 11 nicht hat, und das HGB, nicht modelliert.
* § 12, OGH **RS0059691** (`ECLI:AT:OGH0002:1982:RS0059691`, 6Ob708/81; 1982-03-12): »Sind die beiden Geschäftsführer der KomplementärGmbH einzelvertretungsbefugt, ist bei einer Klage eines der beiden Geschäftsführer der KomplementärGmbH gegen die Kommanditgesellschaft diese durch den anderen Geschäftsführer der KomplementärGmbH ausreichend vertreten. Der Bestellung eines (Kollisionskurators) Kurators für sie bedarf es daher nicht.« Einordnung: Vertretung der KG durch den anderen einzelvertretungsbefugten Geschäftsführer der Komplementär-GmbH (1982); Vertretung, nicht modelliert.
* § 12, OGH **RS0035330** (`ECLI:AT:OGH0002:1974:RS0035330`, 4Ob330/74; 2Ob188/76; 1976-10-07): »Eine GmbH kann nur unter der Firma, die für sie im Handelsregister eingetragen ist, klagen; Prozeßführung unter anderer - im Geschäftsverkehr verwendeter Bezeichnung - unzulässig.« Einordnung: Eine GmbH kann nur unter der eingetragenen Firma klagen (Entscheidungen von 1974 und 1976); Prozessrecht, nicht modelliert.
* § 12, OGH **RS0087475** (`ECLI:AT:OGH0002:1968:RS0087475`, 8Ob188/68; 1968-09-24): »Es ist keine offenbare Gesetzwidrigkeit gemäß § 16 Abs 1 AußStrG gegeben, wenn die Unterinstanzen die Bezeichnung der Geschäftsführer einer Gesellschaft mit beschränkter Haftung mit "Generaldirektor" bzw "Zentraldirektor" als Berufsbezeichnung im Handelsregister für nicht eintragungsfähig halten.« Einordnung: Bezeichnungen wie ‚Generaldirektor‘ für Geschäftsführer sind nicht eintragungsfähig, keine offenbare Gesetzwidrigkeit (1968); nicht modelliert.

Außerhalb der Abfrage gelesen (für die Verjährung nach § 10 Abs 5 und § 10a Abs 2), OGH **RS0017550** (`ECLI:AT:OGH0002:1965:RS0017550`, 2Ob15/65; 2Ob138/72; 2Ob173/72; 8Ob16/84; 7Ob596/87; 7Ob718/87; 4Ob546/92; 1Ob37/93; 1994-02-16): »Die Bestimmung des § 903 letzter Satz ABGB ist ausdehnend auch auf Verjährungsfristen anzuwenden (abweichend von 3 Ob 348/58 = JBl 1959,101 = VersR 1960,115)« Einordnung: Ein Ende der Verjährungsfrist am Sonntag oder Feiertag rückt auf den nächsten Werktag (Entscheidungen von 1965 bis 1994); modelliert als Rahmen `Regel.abgb903` in `verjaehrungsende10`; zum Samstag sagt der Rechtssatz nichts.

## Spannungen

### Mindestersatz bei falschen Angaben: fingierte ordnungsgemäße Dotierung
**Art:** Ergänzung

**Wortlaut:** § 10 Abs 4 GmbHG: „Für einen durch falsche Angaben verursachten Schaden haften die Geschäftsführer der Gesellschaft persönlich zur ungeteilten Hand.“ (`NOR40258370`).

**Rechtsprechung:** OGH RS0059448, Entscheidungen von 1991 bis 2025: »Es ist daher stets zu fingieren, daß die Gesellschaft ohne die falschen Angaben des Geschäftsführers ordnungsgemäß dotiert und daher eingetragen worden wäre. Die Geschäftsführer haben infolge dessen als Ersatz jedenfalls den auf die Stammeinlage (beziehungsweise den nach § 10 Abs 1 GmbHG einzuzahlenden Teil) fehlenden Betrag zu leisten.«

**Modell:** Der Text nennt den ‚verursachten Schaden‘, ohne zu sagen, wie er zu bemessen ist, wenn die Gesellschaft ohne die falschen Angaben gar nicht entstanden wäre; der Rechtssatz fingiert die ordnungsgemäße Dotierung und setzt als Ersatz jedenfalls den fehlenden Betrag an. `mindestersatz10` rechnet die Untergrenze je Einlage (Mindesteinzahlung nach § 10 Abs 1 Satz 1 abzüglich der Einzahlung; die ganze Stammeinlage, die der Rechtssatz daneben nennt, ist der größere Betrag und nicht gerechnet); `haftungDerGeschaeftsfuehrer10` bleibt beim Text. Sätze `haftung10_beispiele` und `haftung10_allgemein`.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Sind 5 000 Euro bar einzuzahlen‘ (§ 9a Abs 2):** fester Betrag oder Mindestbetrag? Hier ist die vereinfachte Gründung bei mehr als 5 000 Euro (bis zum Stammkapital) `offen` (`vereinfachtMoeglich9a`, Sätze `vereinfacht9a_grenzen` und `vereinfacht9a_lesarten_gruendung`). Das Modul `Gruendung` führt die Frage seit dem Review als Lesart `bareinzahlung9a` (Voreinstellung ‚genau‘).
* **Verschulden (§ 10 Abs 4):** Der Text nennt kein Verschulden; RS0059448 spricht vom ‚schuldhaft‘ verstoßenden Geschäftsführer, ohne es als Voraussetzung auszusprechen. Die Lesart ist eine Wertung ohne Voreinstellung (`haftungDerGeschaeftsfuehrer10`, Satz `haftung10_beispiele`).
* **Ende der Verjährung am Samstag (§ 10 Abs 5, § 10a Abs 2):** RS0017550 verschiebt das Ende am Sonntag und Feiertag; ob auch ein Samstag verschiebt (Art 5 EuFrÜb), entscheidet weder der Text noch ein gelesener Rechtssatz. `verjaehrungsende10` rechnet beide Rahmen und gibt dazwischen `offen` (Satz `verjaehrung10_samstag`).
* **Verweis auf § 10b (§ 11 Satz 4):** § 10b ist mit Ablauf des 31. Dezember 2023 außer Kraft getreten (§ 127 Abs 29 Satz 2 GmbHG, im RIS am 19. Dezember 2026 gelesen); nach § 127 Abs 30 ist er auf Gesellschaften weiter anzuwenden, bei denen die Inanspruchnahme der Gründungsprivilegierung am 1. Jänner 2024 im Firmenbuch eingetragen ist. Der Verweis geht daher nicht ins Leere; für eine Eintragung der Gesellschaft ab dem 1. Jänner 2024 sagt der Text aber nicht, was er noch bedeutet. `gruendungsprivilegierungEinzutragen11` gibt dafür `offen` (Satz `privilegierung11_beispiele`). Keine Fehlerseite.
* **‚Geschaftsführer‘ (§ 11 Satz 2):** Der RIS-Text schreibt das Wort ohne Umlaut; die im RIS abrufbare Fassung vom 31. Jänner 2014 schreibt es ebenso. Gemeint sind nach dem Zusammenhang die Geschäftsführer; das Zitat bleibt wörtlich.
* **§ 9 Abs 2 Z 1 und § 9a Abs 4 und 8:** Bei der vereinfachten Gründung gibt es keinen Gesellschaftsvertrag in notarieller Ausfertigung; die elektronisch übermittelte Erklärung gilt als Originalurkunde. Das Modell rechnet die Beilagen nach § 9 Abs 2 und die Urkunden nach § 9a Abs 8 getrennt (`fehlendeBeilagen9`, `giltAlsOriginalurkunde9a`); wie beide zusammenwirken, sagt der Text nicht ausdrücklich.
* **Rest der Ansprüche (§ 10 Abs 6):** Für den Teil des Vergleichs oder Verzichts, der zur Befriedigung der Gläubiger nicht erforderlich ist, sagt Abs 6 nichts (`unwirksamerTeil10`).
* **Zurücknahme durch mehrere Geschäftsführer (RS0059344):** Der Rechtssatz nennt nur die Zurücknahme ‚von einem Geschäftsführer‘; nehmen mehrere, aber nicht alle zurück, ist das Ergebnis `offen` (`zuruecknahmeDerAnmeldung9`).

## Befunde

Das Modul `Anmeldung9` bildet §§ 9 bis 12 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Anmeldung (`anmeldung9_beispiele`, `anmeldung9_saemtliche`, `zeichnung9_beispiele`, `zeichnung9a_zeitpunkt_unerheblich`):** ‚Nur auf Grund einer Anmeldung‘ (§ 9 Abs 1) ist eine notwendige Bedingung: fehlt eine Unterschrift, ist die Eintragung ausgeschlossen, für alle Anzahlen bewiesen; die Musterzeichnung vor dem Kreditinstitut genügt nur bei der vereinfachten Gründung und dort ohne Rücksicht auf den Zeitpunkt.
* **Vereinfachte Gründung (`vereinfacht9a_beispiele`, `vereinfacht9a_grenzen`, `form9a_beispiele`):** Jede Voraussetzung des Abs 1 und jede Leistung des Kreditinstituts ist nötig; Grenzen auf den Cent bei 10 000 Euro, 5 000 Euro und 500 Euro.
* **Übereinstimmung mit dem Modul `Gruendung` (`betraege_wie_gruendung9`, `einlage10_wie_gruendung`, `einzahlung10_wie_gruendung`, `vereinfacht9a_wie_gruendung`):** § 10 Abs 1 rechnet hier (aufgerundetes Viertel) für alle Einlagen und alle Listen gleich wie `Gruendung.einzahlungOk` (Kreuzmultiplikation). § 9a stimmt mit `Gruendung.vereinfachtMoeglich` für alle möglichen Eingaben überein: `besteht` hier genau in der Lesart ‚genau 5 000 Euro‘, `besteht` oder `offen` genau in der Lesart ‚mindestens 5 000 Euro‘.
* **§ 9a Abs 2 in `Gruendung` (`vereinfacht9a_lesarten_gruendung`):** Im ersten Stand dieses Pakets entschied `Gruendung` die Wortlautfrage stillschweigend für den festen Betrag (mehr als 5 000 Euro: dort `false`, hier `offen`). Nach dem Review führt `Gruendung` sie als Lesart `bareinzahlung9a`; die Voreinstellung ‚genau‘ erhält die bisherigen Ergebnisse der Prüfungen, die beide Lesarten zusammen ergeben das `offen` dieses Moduls.
* **Mindesteinzahlung (`einzahlung10_grenzen`, `einzahlung10_insgesamt_grenzen`, `mindesteinzahlung10_allgemein`):** Grenzen auf den Cent bei 70 Euro, beim Viertel (280 Euro und 400,01 Euro) und bei 5 000 Euro insgesamt, mit und ohne die Ausnahme nach § 6a Abs 2 bis 4.
* **Einzahlung und Anmeldung (`einzahlungsweg10_beispiele`, `anmeldeunterlagen10_beispiele`):** Jeder andere Weg als die Gutschrift nach Abs 2 ist ausgeschlossen; jede Erklärung und jeder Nachweis nach Abs 3 fehlt für sich.
* **Haftung (`haftung10_beispiele`, `haftung10_allgemein`, `verzicht10_beispiele`):** Zur ungeteilten Hand leisten die Geschäftsführer zusammen nie mehr als den Schaden; ohne Verschulden gehen die Lesarten auseinander.
* **Verjährung (`verjaehrung10_beispiele`, `verjaehrung10_samstag`, `verjaehrung10a_wie_10`):** Eintragung am 29. Februar 2028 endet am 28. Februar 2033; Ende am Feiertag 8. Dezember 2031 und am Sonntag 15. Juni 2031 rückt in beiden Rahmen auf den Folgetag; Ende am Samstag ist zwischen Samstag und Montag `offen`, ebenso nach Eintragung am 29. Februar 2032 (rechnerisches Ende Samstag, 28. Februar 2037).
* **Differenzhaftung (`differenzhaftung10a_beispiele`, `differenzhaftung10a_nur_anmeldetag`):** Nur der Wert am Tag der Anmeldung zählt, für alle Bewertungen bewiesen.
* **Eintragung und Veröffentlichung (`eintragung11_beispiele`, `privilegierung11_beispiele`, `veroeffentlichung12_beispiele`):** Jede Angabe fehlt für sich, die bedingten nur, wenn es sie gibt.

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur‘ (§ 9 Abs 1, § 10 Abs 2) ist eine notwendige Bedingung.
* Beträge in Cent; ‚ein Viertel‘ wird auf den Cent aufgerundet (gleichwertig zur Kreuzmultiplikation im Modul `Gruendung`, Satz `einlage10_wie_gruendung`).
* Fünf Jahre von der Eintragung an enden am Tag, der der Zahl nach dem Eintragungstag entspricht; vom 29. Februar auf den 28. Februar (`Datum.plusJahre`). ‚Seit‘ (§ 10a Abs 2) und ‚von … an‘ (§ 10 Abs 5) werden gleich gelesen. Die Veröffentlichung (§ 12, § 10 UGB) verschiebt den Beginn nicht. Hemmung und Unterbrechung sind nicht gerechnet; welche Fassung des § 903 ABGB die Frist trifft, ist nicht geprüft; der Karfreitag ist eine Wertung des Kalenders (`argKalender`).
* ‚Zur ungeteilten Hand‘: jeder haftet für das Ganze, zusammen nicht mehr als den Schaden (`restschuld10`); die Bestimmungen des ABGB darüber sind nicht zitiert.
* Ohne Geschäftsführer gibt es keine Anmeldung durch sämtliche Geschäftsführer (`eintragungAufGrundDerAnmeldung9`).
* Der Inhalt des § 10 UGB (Bekanntmachung durch Aufnahme in die Ediktsdatei) wird in `veroeffentlichung12` nicht zitiert, nur als Weg der Veröffentlichung geführt.

## Mutationstest

`tools/mutiere.py` (ohne Musterlagen, `-j 1`, Verzeichnis `~/scratch/mut/gmbhg/Anmeldung9/`): 180 Mutanten, 157 gültig, 155 getötet, 2 überlebt, 23 ungültig. Beide Überlebenden sind gleichwertig: Operandentausch in der kommutativen `Wertung.und` (`haftungDerGeschaeftsfuehrer10`, mit und ohne Verschulden). Der Satz `differenzhaftung10a_nur_anmeldetag` bricht keinen Mutanten (die Beispiele binden `einlageInGeld10a`).

Definitionen ohne gültigen Werkzeug-Mutanten (`giltAlsOriginalurkunde9a`, `Einlage10.zuGruendung`, `forderungGiltAlsForderungDerGesellschaft10`, `haftungFuerDieBestaetigung10`, `klageVorVerjaehrung10`, `differenzhaftungAnwendbar10a`, `veroeffentlichung12`): 15 Handmutanten (Ausgänge vertauscht, Fälle verschoben, `folgeWenn` gegen `notwendigeBedingung` getauscht, Tag der Klage verschoben, Felder der Umwandlung vertauscht), alle gültig und getötet.

**Nachlauf nach dem Review** (`--def` auf `zuruecknahmeDerAnmeldung9`, `vereinfachtMoeglich9a`, `restschuld10`, `mindestersatz10`, `-j 2`, `~/scratch/mut/gmbhg/fix1/anm9`): 36 Mutanten, 23 gültig, 23 getötet, 0 überlebt, 13 ungültig.

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Die Ausnahme des § 12 Satz 1 gilt der Bekanntmachung im Amtsblatt; folgt man dem, entfällt bei der Gründung auch die Verlautbarung auf EVI, die § 10 UGB heute an dessen Stelle vorsieht (Lesart; der Text sagt dazu nichts).

## Nicht modelliert

Nicht abgebildet sind die Rechtsmittel im Firmenbuchverfahren (RS0005933, RS0006925, RS0059507), die Prüfung durch das Firmenbuchgericht (RS0113659, RS0059639, RS0059773, RS0087395), Insolvenz- und Exekutionsrecht (RS0049450, RS0087648), die außer Kraft getretene Gründungsprivilegierung und frühere Fassungen (RS0132873, RS0131800, RS0130284, RS0131364, RS0129708), die Publizität nach dem HGB (RS0059686), die Gesellschafterliste (RS0059346) sowie Genossenschafts-, Vertretungs- und Prozessfragen (RS0059165, RS0059691, RS0035330, RS0087475).
* @nicht-modelliert p9a/abs4/satz2: Verordnungsermächtigung des Bundesministers für Justiz (Inhalt der Errichtungserklärung, technische Details); keine Voraussetzung oder Folge zwischen den Beteiligten, der Inhalt steht in der Verordnung.
* @nicht-modelliert p9a/abs5/satz2: Verordnungsermächtigung des Bundesministers für Justiz (Inhalt der Anmeldung, technische Details); keine Voraussetzung oder Folge zwischen den Beteiligten.
* @nicht-modelliert p9a/abs7/satz2: Verordnungsermächtigung des Bundesministers für Justiz (technische Details der Übermittlung durch das Kreditinstitut); keine Voraussetzung oder Folge zwischen den Beteiligten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 12 GmbHG, OGH RS0059344, RS0059584, RS0059448, RS0059432, RS0126313, RS0103900, RS0017550 | `anmeldung9_saemtliche`, `vereinfacht9a_wie_gruendung`, `einzahlung10_wie_gruendung`, `haftung10_beispiele`, `verjaehrung10_samstag`, `privilegierung11_beispiele`

namespace AustrianLawLean.GmbHG.Anmeldung9

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)

/-! ## Anmeldung, Beilagen und Zeichnung (§ 9) -/

/-- **§ 9 Abs 1:** Die Eintragung der Gesellschaft in das Firmenbuch kann nur auf Grund einer Anmeldung erfolgen, die von sämtlichen Geschäftsführern unterzeichnet ist. ‚Nur‘ nennt eine notwendige Bedingung: Haben nicht alle Geschäftsführer unterzeichnet (weniger Unterzeichnende als Geschäftsführer), ist die Eintragung auf Grund dieser Anmeldung `ausgeschlossen`; haben alle unterzeichnet, folgt daraus allein noch keine Eintragung (‚nicht geregelt‘: die übrigen Voraussetzungen prüft das Gericht). Ohne Geschäftsführer (Anzahl null) gibt es keine Unterzeichnung durch sämtliche Geschäftsführer (Annahme; § 3 Abs 1 Z 2 verlangt ohnehin ihre Bestellung): `ausgeschlossen`.
    * @key p9/abs1 -/
def eintragungAufGrundDerAnmeldung9 (anzahlGeschaeftsfuehrer unterzeichnende : Nat) : Ausgang :=
  if 0 < anzahlGeschaeftsfuehrer ∧ anzahlGeschaeftsfuehrer ≤ unterzeichnende then .nichtGeregelt else .ausgeschlossen

/-- Die nach dem Gesetz von sämtlichen Geschäftsführern zu unterzeichnende Anmeldung kann nicht von einem Geschäftsführer zurückgenommen werden (OGH RS0059344, Entscheidungen von 1970 und 2003): `ausgeschlossen` ist die Zurücknahme durch einen einzelnen von mehreren Geschäftsführern; nehmen alle zurück (oder niemand), sagt der Rechtssatz nichts (‚nicht geregelt‘); nehmen mehrere, aber nicht alle zurück, nennt der Rechtssatz den Fall nicht (‚von einem Geschäftsführer‘): `offen` (eine Übertragung wäre Analogie). Mehr Zurücknehmende als Geschäftsführer ist eine unmögliche Eingabe: `none`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 9 Abs 1. -/
def zuruecknahmeDerAnmeldung9 (anzahlGeschaeftsfuehrer zuruecknehmende : Nat) : Option Ausgang :=
  if anzahlGeschaeftsfuehrer < zuruecknehmende then none
  else some (if zuruecknehmende = 0 ∨ anzahlGeschaeftsfuehrer ≤ zuruecknehmende then .nichtGeregelt
    else if zuruecknehmende = 1 then .ausgeschlossen
    else .offen)

/-- Eine Beilage der Anmeldung nach § 9 Abs 2. -/
inductive Beilage9 where
  /-- Z 1: der Gesellschaftsvertrag in notarieller Ausfertigung. -/
  | gesellschaftsvertragInNotariellerAusfertigung
  /-- Z 2: die Urkunden über die Bestellung der Geschäftsführer in beglaubigter Form. -/
  | bestellungDerGeschaeftsfuehrerBeglaubigt
  /-- Z 2: gegebenenfalls die Urkunden über die Bestellung des Aufsichtsrats in beglaubigter Form. -/
  | bestellungDesAufsichtsratsBeglaubigt
  deriving DecidableEq, Repr

/-- Was der Anmeldung beiliegt (§ 9 Abs 2), als Tatsachen ohne Voreinstellung. -/
structure Beilagen9 where
  /-- Der Gesellschaftsvertrag liegt in notarieller Ausfertigung bei (Z 1). -/
  gesellschaftsvertragInNotariellerAusfertigung : Bool
  /-- Die Urkunden über die Bestellung der Geschäftsführer liegen in beglaubigter Form bei (Z 2). -/
  bestellungDerGeschaeftsfuehrerBeglaubigt : Bool
  /-- Die Gesellschaft hat einen Aufsichtsrat bestellt (‚gegebenenfalls‘ in Z 2). -/
  aufsichtsratBestellt : Bool
  /-- Die Urkunden über die Bestellung des Aufsichtsrats liegen in beglaubigter Form bei (Z 2). -/
  bestellungDesAufsichtsratsBeglaubigt : Bool
  deriving DecidableEq, Repr

/-- **§ 9 Abs 2 Satz 1, Z 1 und Z 2:** Der Anmeldung sind beizuschließen: der Gesellschaftsvertrag in notarieller Ausfertigung (Z 1) und die Urkunden über die Bestellung der Geschäftsführer und gegebenenfalls des Aufsichtsrats in beglaubigter Form (Z 2). Die fehlenden Beilagen in der Reihenfolge des Gesetzes; die Bestellung des Aufsichtsrats nur, wenn einer bestellt ist. Wie § 9 Abs 2 Z 1 bei der vereinfachten Gründung zu lesen ist (die Erklärung ist dort elektronisch, § 9a Abs 4, und gilt nach § 9a Abs 8 als Originalurkunde), sagt der Text nicht (Wortlautfrage, siehe Spannungen); die Funktion rechnet die allgemeine Regel.
    * @key p9/abs2/satz1
    * @key p9/abs2/z1
    * @key p9/abs2/z2 -/
def fehlendeBeilagen9 (b : Beilagen9) : List Beilage9 :=
  (if b.gesellschaftsvertragInNotariellerAusfertigung then [] else [.gesellschaftsvertragInNotariellerAusfertigung]) ++
  (if b.bestellungDerGeschaeftsfuehrerBeglaubigt then [] else [.bestellungDerGeschaeftsfuehrerBeglaubigt]) ++
  (if b.aufsichtsratBestellt && !b.bestellungDesAufsichtsratsBeglaubigt then [.bestellungDesAufsichtsratsBeglaubigt] else [])

/-- Wie ein Geschäftsführer seine Unterschrift gezeichnet hat. -/
inductive Zeichnung9 where
  /-- Vor dem Registergericht (§ 9 Abs 3). -/
  | vorDemRegistergericht
  /-- Die Zeichnung in beglaubigter Form vorgelegt (§ 9 Abs 3). -/
  | inBeglaubigterFormVorgelegt
  /-- Vor dem Kreditinstitut (Musterzeichnung, § 9a Abs 6 Satz 3). -/
  | vorDemKreditinstitut
  /-- Nicht gezeichnet. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 9 Abs 3 und § 9a Abs 6 Satz 3:** Zugleich mit der Anmeldung haben die Geschäftsführer ihre Unterschrift vor dem Registergericht zu zeichnen oder die Zeichnung in beglaubigter Form vorzulegen (§ 9 Abs 3). Bei der vereinfachten Gründung hat der Gesellschafter und Geschäftsführer abweichend davon seine Unterschrift vor dem Kreditinstitut zu zeichnen (Musterzeichnung, § 9a Abs 6 Satz 3); dort genügt nur diese, und der Zeitpunkt ‚zugleich mit der Anmeldung‘ gilt nicht (Satz `zeichnung9_beispiele`). `true`, wenn die Zeichnung der Pflicht entspricht.
    * @key p9/abs3
    * @key p9a/abs6/satz3 -/
def zeichnungGenuegt9 (vereinfachteGruendung : Bool) (z : Zeichnung9) (zugleichMitDerAnmeldung : Bool) : Bool :=
  if vereinfachteGruendung then z == .vorDemKreditinstitut
  else zugleichMitDerAnmeldung && (z == .vorDemRegistergericht || z == .inBeglaubigterFormVorgelegt)

/-! ## Vereinfachte Gründung (§ 9a) -/

/-- Die Leistungen des Kreditinstituts nach § 9a Abs 6 und 7, als Tatsachen ohne Voreinstellung. -/
structure Leistungen9a where
  /-- Die bar zu leistende Stammeinlage wird auf ein neu eröffnetes Konto des zukünftigen Gesellschafters und Geschäftsführers eingezahlt (Abs 6 Satz 1). -/
  einzahlungAufNeuEroeffnetesKonto : Bool
  /-- Das Kreditinstitut hat die Identität durch persönliche Vorlage des amtlichen Lichtbildausweises festgestellt und überprüft (Abs 6 Satz 1). -/
  identitaetDurchPersoenlicheVorlageFestgestellt : Bool
  /-- Die Unterschrift wurde vor dem Kreditinstitut gezeichnet (Musterzeichnung, Abs 6 Satz 3). -/
  musterzeichnungVorDemKreditinstitut : Bool
  /-- Eine entsprechende Entbindung vom Bankgeheimnis (§ 38 Abs 2 Z 5 BWG) wurde eingeholt (Abs 7 Satz 1). -/
  entbindungVomBankgeheimnisEingeholt : Bool
  /-- Die Bankbestätigung wurde übermittelt (Abs 7 Satz 1). -/
  bankbestaetigungUebermittelt : Bool
  /-- Eine Kopie des Lichtbildausweises wurde übermittelt (Abs 7 Satz 1). -/
  kopieDesLichtbildausweisesUebermittelt : Bool
  /-- Die Musterzeichnung wurde übermittelt (Abs 7 Satz 1). -/
  musterzeichnungUebermittelt : Bool
  /-- Die Übermittlung erfolgte auf elektronischem Weg direkt an das Firmenbuch (Abs 7 Satz 1). -/
  elektronischDirektAnDasFirmenbuch : Bool
  deriving DecidableEq, Repr

/-- **§ 9a Abs 6 Satz 1 und Abs 7 Satz 1:** Ob das Kreditinstitut die in Abs 6 und 7 genannten Leistungen erbringt (Voraussetzung des Abs 1): Identitätsfeststellung durch persönliche Vorlage des Lichtbildausweises anlässlich der Einzahlung auf ein neu eröffnetes Konto, Musterzeichnung vor dem Kreditinstitut, und nach Entbindung vom Bankgeheimnis die elektronische Übermittlung von Bankbestätigung, Kopie des Lichtbildausweises und Musterzeichnung direkt an das Firmenbuch. `true` nur, wenn alles erbracht ist.
    * @key p9a/abs6/satz1
    * @key p9a/abs7/satz1 -/
def leistungenErbracht9a (l : Leistungen9a) : Bool :=
  l.einzahlungAufNeuEroeffnetesKonto && l.identitaetDurchPersoenlicheVorlageFestgestellt && l.musterzeichnungVorDemKreditinstitut &&
  l.entbindungVomBankgeheimnisEingeholt && l.bankbestaetigungUebermittelt && l.kopieDesLichtbildausweisesUebermittelt &&
  l.musterzeichnungUebermittelt && l.elektronischDirektAnDasFirmenbuch

/-- **§ 9a Abs 6 Satz 1 und 2:** Das Kreditinstitut gemäß § 10 Abs 2 hat anlässlich der Einzahlung der bar zu leistenden Stammeinlage auf ein neu eröffnetes Konto des zukünftigen Gesellschafters und Geschäftsführers dessen Identität durch persönliche Vorlage seines amtlichen Lichtbildausweises festzustellen und zu überprüfen; das gilt auch, wenn er bereits Kunde des Kreditinstituts ist (Satz 2). `besteht` die Pflicht bei vereinfachter Gründung und Einzahlung auf ein neu eröffnetes Konto; sonst ‚nicht geregelt‘. Ob der Gesellschafter schon Kunde ist, ist nach Satz 2 unerheblich: Die Funktion hat dafür keine Eingabe.
    * @key p9a/abs6/satz1
    * @key p9a/abs6/satz2 -/
def identitaetspruefungGeboten9a (vereinfachteGruendung einzahlungAufNeuEroeffnetesKonto : Bool) : Ausgang :=
  if vereinfachteGruendung && einzahlungAufNeuEroeffnetesKonto then .besteht else .nichtGeregelt

/-- Die Angaben zur vereinfachten Gründung nach § 9a Abs 1 und 2 (Tatsachen ohne Voreinstellung; Beträge in Cent). -/
structure Gruendung9a where
  /-- Die Gesellschaft wird nur durch eine Person errichtet (Gesellschaft gemäß § 3 Abs 2). -/
  errichtungDurchEinePerson : Bool
  /-- Der einzige Gesellschafter ist eine natürliche Person. -/
  einzigerGesellschafterNatuerlichePerson : Bool
  /-- Er ist zugleich einziger Geschäftsführer. -/
  zugleichEinzigerGeschaeftsfuehrer : Bool
  /-- Was das Kreditinstitut nach Abs 6 und 7 leistet. -/
  leistungen : Leistungen9a
  /-- Das Stammkapital. -/
  stammkapital : Nat
  /-- Der bar eingezahlte Betrag. -/
  barEingezahlt : Nat
  deriving DecidableEq, Repr

/-- **§ 9a Abs 2:** Das Stammkapital der vereinfachten Gründung, 10 000 Euro in Cent. -/
def stammkapital9a : Nat := 1000000

/-- **§ 9a Abs 2:** Der bar einzuzahlende Betrag der vereinfachten Gründung, 5 000 Euro in Cent. -/
def bareinzahlung9a : Nat := 500000

/-- **§ 9a Abs 1 und 2:** Eine Gesellschaft kann nach Maßgabe der Abs 2 bis 8 vereinfacht gegründet werden, wenn sie durch eine Person errichtet wird (§ 3 Abs 2), deren einziger Gesellschafter eine natürliche Person und zugleich einziger Geschäftsführer ist, und wenn ein Kreditinstitut die in Abs 6 und 7 genannten Leistungen erbringt (Abs 1); das Stammkapital beträgt 10 000 Euro, darauf sind 5 000 Euro bar einzuzahlen (Abs 2). `besteht` die Möglichkeit, wenn alle Voraussetzungen des Abs 1 vorliegen, das Stammkapital genau 10 000 Euro beträgt und genau 5 000 Euro bar eingezahlt sind. Fehlt eine Voraussetzung, regelt § 9a nichts (‚nicht geregelt‘; es gelten die allgemeinen Regeln der Gründung, kein Umkehrschluss); ebenso bei weniger als 5 000 Euro. Sind mehr als 5 000 Euro (bis zum Stammkapital) bar eingezahlt, ist offen, ob ‚sind 5 000 Euro bar einzuzahlen‘ einen festen Betrag oder einen Mindestbetrag meint (Wortlautfrage ohne Rechtssatz): `offen`. Mehr bar eingezahlt als das Stammkapital ist eine unmögliche Eingabe: `none`. Abs 3 bis 8 (Inhalt, Form, Kreditinstitut, Urkunden) stehen in eigenen Funktionen.
    * @key p9a/abs1
    * @key p9a/abs2 -/
def vereinfachtMoeglich9a (g : Gruendung9a) : Option Ausgang :=
  if g.stammkapital < g.barEingezahlt then none
  else some (if g.errichtungDurchEinePerson && g.einzigerGesellschafterNatuerlichePerson && g.zugleichEinzigerGeschaeftsfuehrer &&
      leistungenErbracht9a g.leistungen && g.stammkapital == stammkapital9a then
    if g.barEingezahlt < bareinzahlung9a then .nichtGeregelt
    else if g.barEingezahlt = bareinzahlung9a then .besteht
    else .offen
  else .nichtGeregelt)

/-- Regelung über die Verteilung des Bilanzgewinns in der Errichtungserklärung (§ 9a Abs 3). -/
inductive Bilanzgewinnregelung9a where
  /-- Keine Regelung. -/
  | keine
  /-- Die Verteilung wird einer besonderen Beschlussfassung von Jahr zu Jahr vorbehalten (§ 35 Abs 1 Z 1). -/
  | vorbehaltDerBeschlussfassungVonJahrZuJahr
  /-- Eine andere Regelung. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 9a Abs 3:** Höchstbetrag für den Ersatz der Gründungskosten, 500 Euro in Cent. -/
def hoechstbetragGruendungskosten9a : Nat := 50000

/-- Der Inhalt der Errichtungserklärung bei der vereinfachten Gründung, soweit Abs 3 ihn begrenzt. -/
structure Errichtungserklaerung9a where
  /-- Die Regelung über den Ersatz der Gründungskosten (§ 7 Abs 2): ihr Höchstbetrag in Cent; `none` heißt, die Erklärung enthält keine solche Regelung (keine Unbekannte). -/
  gruendungskostenHoechstbetrag : Option Nat
  /-- Die Regelung über die Verteilung des Bilanzgewinns. -/
  bilanzgewinn : Bilanzgewinnregelung9a
  /-- Die Erklärung enthält weitere Regelungen über den Mindestinhalt des § 4 Abs 1 und die Bestellung des Geschäftsführers hinaus (etwa die Festsetzung einer Sacheinlage nach § 6 Abs 4). -/
  weitereRegelungen : Bool
  deriving DecidableEq, Repr

/-- **§ 9a Abs 3:** Die Erklärung über die Errichtung der Gesellschaft beschränkt sich auf den Mindestinhalt des § 4 Abs 1 und die Bestellung des Geschäftsführers sowie gegebenenfalls auf Regelungen über den Ersatz der Gründungskosten (§ 7 Abs 2) bis zu einem Höchstbetrag von 500 Euro und über die Verteilung des Bilanzgewinns, wenn sie einer besonderen Beschlussfassung von Jahr zu Jahr vorbehalten wird. `true`, wenn der Inhalt in diesen Grenzen bleibt: keine weiteren Regelungen, Gründungskosten höchstens 500 Euro, beim Bilanzgewinn nur der Vorbehalt von Jahr zu Jahr. Die Funktion prüft nur die Grenze nach oben; dass der Mindestinhalt des § 4 Abs 1 vorliegt, verlangt § 4 Abs 1 selbst.
    * @key p9a/abs3 -/
def inhaltInDenGrenzen9a (e : Errichtungserklaerung9a) : Bool :=
  !e.weitereRegelungen && e.bilanzgewinn != .andere &&
  (match e.gruendungskostenHoechstbetrag with
   | none => true
   | some b => decide (b ≤ hoechstbetragGruendungskosten9a))

/-- **§ 9a Abs 4 Satz 1 und Abs 5 Satz 1:** Bei der vereinfachten Gründung bedürfen die Erklärung über die Errichtung (abweichend von § 4 Abs 3) nicht der Form eines Notariatsakts und die Anmeldung zum Firmenbuch (abweichend von § 11 Abs 1 UGB) nicht der beglaubigten Form, sondern sie haben in elektronischer Form auf eine Weise zu erfolgen, bei der die Identität des Gesellschafters zweifelsfrei festgestellt werden kann. `besteht` (die Form genügt), wenn die vereinfachte Gründung vorliegt, die Erklärung oder Anmeldung elektronisch ist und die Identität zweifelsfrei feststellbar ist; `ausgeschlossen` (genügt nicht), wenn sie nicht elektronisch ist oder die Identität nicht zweifelsfrei feststellbar ist (‚hat … zu erfolgen‘); `offen` bei offener Feststellbarkeit; ohne vereinfachte Gründung ‚nicht geregelt‘ (es gelten § 4 Abs 3 und § 11 Abs 1 UGB).
    * @key p9a/abs4/satz1
    * @key p9a/abs5/satz1 -/
def elektronischeFormGenuegt9a (vereinfachteGruendung elektronisch : Bool) (identitaetZweifelsfreiFeststellbar : Wertung) : Ausgang :=
  if !vereinfachteGruendung then .nichtGeregelt
  else if !elektronisch then .ausgeschlossen
  else match identitaetZweifelsfreiFeststellbar with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Auf welchem Weg ein Dokument an das Firmenbuch übermittelt wurde (§ 9a Abs 8). -/
inductive Uebermittlung9a where
  /-- Die Errichtungserklärung in elektronischer Form nach Abs 4. -/
  | errichtungserklaerungNachAbs4
  /-- Die Anmeldung in elektronischer Form nach Abs 5. -/
  | anmeldungNachAbs5
  /-- Bankbestätigung, Kopie des Lichtbildausweises oder Musterzeichnung durch das Kreditinstitut nach Abs 7. -/
  | durchDasKreditinstitutNachAbs7
  /-- Ein anderer Weg. -/
  | andererWeg
  deriving DecidableEq, Repr

/-- **§ 9a Abs 8:** Die gemäß Abs 4, 5 und 7 übermittelten Dokumente gelten als Originalurkunden: `besteht` die Fiktion für diese drei Wege; für andere regelt Abs 8 nichts (‚nicht geregelt‘).
    * @key p9a/abs8 -/
def giltAlsOriginalurkunde9a (u : Uebermittlung9a) : Ausgang :=
  match u with
  | .errichtungserklaerungNachAbs4 | .anmeldungNachAbs5 | .durchDasKreditinstitutNachAbs7 => .besteht
  | .andererWeg => .nichtGeregelt

/-! ## Mindesteinzahlung (§ 10 Abs 1) -/

/-- **§ 10 Abs 1 Satz 1:** Der Betrag von 70 Euro in Cent. -/
def siebzigEuro10 : Nat := 7000

/-- **§ 10 Abs 1 Satz 2:** Der Mindestbetrag von insgesamt 5 000 Euro in Cent. -/
def mindestensInsgesamt10 : Nat := 500000

/-- **§ 10 Abs 1 Satz 1:** Auf jede bar zu leistende Stammeinlage muss mindestens ein Viertel, jedenfalls aber ein Betrag von 70 Euro eingezahlt sein; soweit auf eine Stammeinlage weniger als 70 Euro bar zu leisten sind, muss die Bareinlage voll eingezahlt sein. Der Mindestbetrag in Cent zum bar zu leistenden Betrag: unter 70 Euro der ganze Betrag, sonst das größere von einem Viertel (auf den Cent aufgerundet, denn ‚mindestens ein Viertel‘ heißt: viermal die Einzahlung ist nicht kleiner als die Bareinlage) und 70 Euro.
    * @key p10/abs1/satz1 -/
def mindesteinzahlung10 (bar : Nat) : Nat :=
  if bar < siebzigEuro10 then bar else max ((bar + 3) / 4) siebzigEuro10

/-- Die Einlage eines Gesellschafters für § 10 Abs 1 (Tatsachen ohne Voreinstellung, Beträge in Cent). -/
structure Einlage10 where
  /-- Der bar zu leistende Teil der Stammeinlage. -/
  bar : Nat
  /-- Der Teil, auf den nach dem Gesellschaftsvertrag die Vergütung für übernommene Vermögensgegenstände angerechnet werden soll. -/
  sach : Nat
  /-- Der auf die Bareinlage eingezahlte Betrag. -/
  eingezahlt : Nat
  /-- Die Sachleistung ist sofort im vollen Umfang bewirkt. -/
  sachleistungSofortVollBewirkt : Bool
  deriving DecidableEq, Repr

/-- Die Einlage in der Form des Moduls `Gruendung` (für die Konsistenzsätze). -/
@[reducible] def Einlage10.zuGruendung (e : Einlage10) : Gruendung.Einlage :=
  { bar := e.bar, sach := e.sach, eingezahlt := e.eingezahlt, sachBewirkt := e.sachleistungSofortVollBewirkt }

/-- **§ 10 Abs 1 Satz 1:** Auf die Bareinlage ist mindestens `mindesteinzahlung10` eingezahlt.
    * @key p10/abs1/satz1 -/
def bareinzahlungGenuegt10 (e : Einlage10) : Bool :=
  decide (mindesteinzahlung10 e.bar ≤ e.eingezahlt)

/-- **§ 10 Abs 1 Satz 3:** Insofern auf eine Stammeinlage nach dem Gesellschaftsvertrag die Vergütung für übernommene Vermögensgegenstände angerechnet werden soll, muss die Leistung sofort im vollen Umfang bewirkt werden: `true`, wenn keine Sacheinlage vereinbart ist oder sie sofort voll bewirkt ist.
    * @key p10/abs1/satz3 -/
def sachleistungGenuegt10 (e : Einlage10) : Bool :=
  decide (e.sach = 0) || e.sachleistungSofortVollBewirkt

/-- Summe einer Größe über alle Einlagen. -/
def summe10 (f : Einlage10 → Nat) : List Einlage10 → Nat
  | [] => 0
  | e :: es => f e + summe10 f es

/-- **§ 10 Abs 1 Satz 2:** Auf die bar zu leistenden Einlagen müssen mindestens insgesamt 5 000 Euro eingezahlt sein; sind sie gemäß § 6a Abs 2 bis 4 niedriger, müssen sie bar voll eingezahlt sein. Ob die Bareinlagen ‚gemäß § 6a Abs 2 bis 4‘ niedriger sein dürfen, ist eine Eingabe (die Ausnahmen des § 6a stehen nicht hier).
    * @key p10/abs1/satz2 -/
def einzahlungInsgesamtGenuegt10 (niedrigerNach6a : Bool) (es : List Einlage10) : Bool :=
  decide (mindestensInsgesamt10 ≤ summe10 Einlage10.eingezahlt es) ||
  (niedrigerNach6a && decide (summe10 Einlage10.bar es < mindestensInsgesamt10) &&
    decide (summe10 Einlage10.bar es ≤ summe10 Einlage10.eingezahlt es))

/-- **§ 10 Abs 1 Satz 1 bis 3:** Alle Einzahlungsregeln zusammen: jede Einlage nach Satz 1 und 3, alle zusammen nach Satz 2.
    * @key p10/abs1/satz1
    * @key p10/abs1/satz2
    * @key p10/abs1/satz3 -/
def einzahlungGenuegt10 (niedrigerNach6a : Bool) (es : List Einlage10) : Bool :=
  es.all (fun e => bareinzahlungGenuegt10 e && sachleistungGenuegt10 e) && einzahlungInsgesamtGenuegt10 niedrigerNach6a es

/-! ## Einzahlung über Kreditinstitut oder Notar (§ 10 Abs 2) -/

/-- Auf welchem Weg der vor der Anmeldung eingeforderte Betrag eingezahlt wird. -/
inductive Einzahlungsweg10 where
  /-- Gutschrift auf ein Konto der Gesellschaft. -/
  | gutschriftAufKontoDerGesellschaft
  /-- Gutschrift auf ein Konto der Geschäftsführer. -/
  | gutschriftAufKontoDerGeschaeftsfuehrer
  /-- Gutschrift auf ein Anderkonto des beurkundenden Notars als Treuhänder. -/
  | gutschriftAufAnderkontoDesBeurkundendenNotars
  /-- Ein anderer Weg (etwa Barzahlung an einen Geschäftsführer oder ein Konto eines Dritten). -/
  | andererWeg
  deriving DecidableEq, Repr

/-- **§ 10 Abs 2 Satz 1:** Der vor der Anmeldung der Gesellschaft eingeforderte Betrag kann nur durch Gutschrift bei einem inländischen Kreditinstitut oder einem CRR-Kreditinstitut im Sinn des § 9 BWG auf ein Konto der Gesellschaft oder der Geschäftsführer zu deren freien Verfügung oder auf ein Anderkonto des beurkundenden Notars als Treuhänder zur Verfügung des Treuhänders und Weiterleitung an die Gesellschaft nach Eintragung eingezahlt werden. ‚Nur‘ ist eine notwendige Bedingung: `ausgeschlossen` bei einem anderen Weg, bei einem anderen Kreditinstitut oder wenn die Verfügung nicht wie vorgeschrieben ist (beim Konto: zur freien Verfügung der Gesellschaft oder der Geschäftsführer; beim Anderkonto: zur Verfügung des Treuhänders und Weiterleitung nach Eintragung); sind alle Bedingungen erfüllt, folgt daraus allein nichts (‚nicht geregelt‘); `offen` bei offener Verfügung. Für Beträge, die nicht vor der Anmeldung eingefordert sind, regelt Satz 1 nichts.
    * @key p10/abs2/satz1 -/
def einzahlungAufDiesemWeg10 (vorDerAnmeldungEingefordert : Bool) (w : Einzahlungsweg10) (kreditinstitutInlaendischOderCRR : Bool)
    (verfuegungWieVorgeschrieben : Wertung) : Ausgang :=
  if !vorDerAnmeldungEingefordert then .nichtGeregelt
  else match w with
    | .andererWeg => .ausgeschlossen
    | _ => if kreditinstitutInlaendischOderCRR then notwendigeBedingung verfuegungWieVorgeschrieben else .ausgeschlossen

/-- **§ 10 Abs 2 Satz 2:** Forderungen der Geschäftsführer aus diesen Einzahlungen gegen Kreditinstitute gelten als Forderungen der Gesellschaft: `besteht` die Fiktion bei Gutschrift auf ein Konto der Geschäftsführer; sonst ‚nicht geregelt‘ (das Konto der Gesellschaft braucht keine Fiktion, das Anderkonto nennt Satz 2 nicht).
    * @key p10/abs2/satz2 -/
def forderungGiltAlsForderungDerGesellschaft10 (w : Einzahlungsweg10) : Ausgang :=
  match w with
  | .gutschriftAufKontoDerGeschaeftsfuehrer => .besteht
  | _ => .nichtGeregelt

/-! ## Erklärung und Nachweise in der Anmeldung (§ 10 Abs 3) -/

/-- Wer die schriftliche Bestätigung über die Einzahlung ausgestellt hat (§ 10 Abs 3 Satz 3). -/
inductive Bestaetigung10 where
  | kreditinstitut
  | notarAlsTreuhaender
  /-- Ein anderer Aussteller. -/
  | andere
  /-- Keine schriftliche Bestätigung vorgelegt. -/
  | keine
  deriving DecidableEq, Repr

/-- Was die Anmeldung nach § 10 Abs 3 enthält (Tatsachen ohne Voreinstellung). -/
structure Anmeldeunterlagen10 where
  /-- Erklärung, dass die bar zu leistenden Stammeinlagen in dem eingeforderten Betrag bar eingezahlt sind (Satz 1). -/
  erklaerungEingeforderterBetragBarEingezahlt : Bool
  /-- Erklärung, dass die eingezahlten Beträge und die nicht bar zu leistenden Vermögensgegenstände sich in der freien Verfügung der Geschäftsführer oder des Treuhänders befinden (Satz 1). -/
  erklaerungFreieVerfuegung : Bool
  /-- Nachweis, dass die Geschäftsführer in der Verfügung über den eingezahlten Betrag nicht beschränkt sind, namentlich nicht durch Gegenforderungen (Satz 2). -/
  nachweisKeineBeschraenkung : Bool
  /-- Die vorgelegte schriftliche Bestätigung (Satz 3). -/
  bestaetigung : Bestaetigung10
  /-- Vom eingezahlten Betrag wurden Abgaben, Gebühren oder Kosten bezahlt (Satz 4). -/
  abgabenGebuehrenOderKostenBezahlt : Bool
  /-- Das wurde nach Art und Höhe der Beträge nachgewiesen (Satz 4). -/
  nachArtUndHoeheNachgewiesen : Bool
  deriving DecidableEq, Repr

/-- Ein Mangel der Anmeldung nach § 10 Abs 3. -/
inductive Mangel10 where
  | erklaerungUeberDieEinzahlung
  | erklaerungUeberDieFreieVerfuegung
  | nachweisDerUnbeschraenktenVerfuegung
  | bestaetigungDerEinzahlung
  | nachweisDerAbgabenGebuehrenUndKosten
  deriving DecidableEq, Repr

/-- **§ 10 Abs 3 Satz 1 bis 4:** In der Anmeldung ist die Erklärung abzugeben, dass die bar zu leistenden Stammeinlagen in dem eingeforderten Betrag bar eingezahlt sind und sich die eingezahlten Beträge sowie die nicht bar zu leistenden Vermögensgegenstände in der freien Verfügung der Geschäftsführer oder des Treuhänders befinden (Satz 1); es ist nachzuweisen, dass die Geschäftsführer in der Verfügung nicht beschränkt sind (Satz 2); der Nachweis der Einzahlung ist jedenfalls durch eine schriftliche Bestätigung eines Kreditinstituts oder des Notars als Treuhänder zu führen (Satz 3); sind vom eingezahlten Betrag Abgaben, Gebühren und Kosten bezahlt worden, ist dies nach Art und Höhe nachzuweisen (Satz 4). Die Mängel in der Reihenfolge des Gesetzes.
    * @key p10/abs3/satz1
    * @key p10/abs3/satz2
    * @key p10/abs3/satz3
    * @key p10/abs3/satz4 -/
def maengelDerAnmeldung10 (u : Anmeldeunterlagen10) : List Mangel10 :=
  (if u.erklaerungEingeforderterBetragBarEingezahlt then [] else [.erklaerungUeberDieEinzahlung]) ++
  (if u.erklaerungFreieVerfuegung then [] else [.erklaerungUeberDieFreieVerfuegung]) ++
  (if u.nachweisKeineBeschraenkung then [] else [.nachweisDerUnbeschraenktenVerfuegung]) ++
  (match u.bestaetigung with
   | .kreditinstitut | .notarAlsTreuhaender => []
   | .andere | .keine => [.bestaetigungDerEinzahlung]) ++
  (if u.abgabenGebuehrenOderKostenBezahlt && !u.nachArtUndHoeheNachgewiesen then [.nachweisDerAbgabenGebuehrenUndKosten] else [])

/-- Wer der Gesellschaft für die Richtigkeit der Bestätigung verantwortlich ist. -/
inductive Verantwortlicher10 where
  | kreditinstitut
  | notarAlsTreuhaender
  deriving DecidableEq, Repr

/-- **§ 10 Abs 3 Satz 3 (zweiter Halbsatz):** Für die Richtigkeit der Bestätigung ist das Kreditinstitut oder der Notar als Treuhänder der Gesellschaft verantwortlich: der Aussteller der Bestätigung; für andere Aussteller oder ohne Bestätigung regelt Satz 3 nichts (`none`).
    * @key p10/abs3/satz3 -/
def verantwortlichFuerDieRichtigkeit10 (b : Bestaetigung10) : Option Verantwortlicher10 :=
  match b with
  | .kreditinstitut => some .kreditinstitut
  | .notarAlsTreuhaender => some .notarAlsTreuhaender
  | .andere | .keine => none

/-- Die Bank haftet, wenn die Bestätigung nach § 10 Abs 3 schon im Zeitpunkt ihrer Ausstellung bedenklich war (OGH RS0059584, Entscheidungen von 1991 bis 2026): `besteht` die Haftung des Kreditinstituts, das die Bestätigung ausgestellt hat, wenn sie bei der Ausstellung bedenklich war; sonst sagt der Rechtssatz nichts (‚nicht geregelt‘: ein hinreichender Grund, kein Umkehrschluss); `offen` bei offener Wertung. Für einen Notar als Treuhänder nennt der Rechtssatz nichts.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 10 Abs 3. -/
def haftungFuerDieBestaetigung10 (b : Bestaetigung10) (beiDerAusstellungBedenklich : Wertung) : Ausgang :=
  match b with
  | .kreditinstitut => folgeWenn beiDerAusstellungBedenklich
  | _ => .nichtGeregelt

/-! ## Haftung der Geschäftsführer (§ 10 Abs 4 bis 6) -/

/-- Wer den Ersatz nach § 10 Abs 4 verlangt. -/
inductive Anspruchsteller10 where
  | gesellschaft
  /-- Ein einzelner Gesellschafter. -/
  | gesellschafter
  /-- Ein Gläubiger der Gesellschaft. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 10 Abs 4:** Für einen durch falsche Angaben verursachten Schaden haften die Geschäftsführer der Gesellschaft persönlich zur ungeteilten Hand. `besteht` die Haftung gegenüber der Gesellschaft, wenn falsche Angaben gemacht wurden und sie den Schaden verursacht haben; ob zusätzlich Verschulden nötig ist, sagt der Text nicht (OGH RS0059448 spricht vom ‚schuldhaft‘ verstoßenden Geschäftsführer, ohne Verschulden als Voraussetzung zu nennen): Die Lesart ist die Wertung `verschuldenIstVoraussetzung` (bei `offen` beide Lesarten, `offen`, wo sie auseinandergehen). Fehlen falsche Angaben oder die Verursachung, sagt Abs 4 nichts (‚nicht geregelt‘). Gegenüber einem einzelnen Gesellschafter wird eine Haftung im Gesetz nicht statuiert (OGH RS0059432): ‚nicht geregelt‘, nicht ausgeschlossen; Gläubiger nennt Abs 4 nicht.
    * @key p10/abs4 -/
def haftungDerGeschaeftsfuehrer10 (a : Anspruchsteller10) (falscheAngaben schadenDadurchVerursacht verschulden verschuldenIstVoraussetzung : Wertung) : Ausgang :=
  match a with
  | .gesellschaft =>
    let ohneVerschulden := folgeWenn (Wertung.und falscheAngaben schadenDadurchVerursacht)
    let mitVerschulden := folgeWenn (Wertung.und (Wertung.und falscheAngaben schadenDadurchVerursacht) verschulden)
    match verschuldenIstVoraussetzung with
    | .ja => mitVerschulden
    | .nein => ohneVerschulden
    | .offen => if mitVerschulden = ohneVerschulden then mitVerschulden else .offen
  | .gesellschafter | .glaeubiger => .nichtGeregelt

/-- **§ 10 Abs 4 (‚zur ungeteilten Hand‘):** Was die Gesellschaft von jedem haftenden Geschäftsführer noch verlangen kann: den Schaden abzüglich dessen, was die Geschäftsführer zusammen schon geleistet haben. Jeder haftet für das Ganze, aber zusammen nie mehr als den Schaden (Annahme nach dem Begriff der Haftung zur ungeteilten Hand; die Bestimmungen des ABGB darüber sind nicht zitiert). Haben sie zusammen mehr als den Schaden geleistet, regelt § 10 Abs 4 das nicht (Rückforderung): `none`.
    * @key p10/abs4 -/
def restschuld10 (schaden : Nat) (geleistet : List Nat) : Option Nat :=
  let summe := geleistet.foldr (· + ·) 0
  if schaden < summe then none else some (schaden - summe)

/-- Die Geschäftsführer haben als Ersatz jedenfalls den auf den nach § 10 Abs 1 einzuzahlenden Teil fehlenden Betrag zu leisten; es ist zu fingieren, dass die Gesellschaft ohne die falschen Angaben ordnungsgemäß dotiert und eingetragen worden wäre (OGH RS0059448, Entscheidungen von 1991 bis 2025): der Mindestbetrag des Ersatzes je Einlage, die Mindesteinzahlung (`mindesteinzahlung10`) abzüglich der tatsächlichen Einzahlung. Der Rechtssatz nennt auch die ganze Stammeinlage (‚beziehungsweise‘); das Modell rechnet den kleineren Betrag als Untergrenze (‚jedenfalls‘). Ist mindestens die Mindesteinzahlung geleistet, ist der Mindestersatz null; mehr eingezahlt als die Bareinlage ist eine unmögliche Eingabe: `none`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 10 Abs 3 und 4. -/
def mindestersatz10 (e : Einlage10) : Option Nat :=
  if e.bar < e.eingezahlt then none else some (mindesteinzahlung10 e.bar - e.eingezahlt)

/-- **§ 10 Abs 5 und § 10a Abs 2 (Ende der Frist, ein Rahmen):** Fünf Jahre von der Eintragung der Gesellschaft an: Das rechnerische Ende ist der Tag, der der Zahl nach dem Eintragungstag entspricht, fünf Jahre später (`Datum.plusJahre` mit Klemmregel: vom 29. Februar auf den 28. Februar; Annahme). Fällt er auf einen freien Tag, verschiebt ihn der Rahmen `r`.
    * Keine Stelle des Gesetzes; Baustein für § 10 Abs 5 und § 10a Abs 2. -/
def fuenfJahreAbEintragungNach10 (r : Regel) (k : Fristkalender) (eintragung : Datum) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate r k eintragung (fun d => Datum.plusJahre d 5)

/-- **§ 10 Abs 5:** Die Ersatzansprüche verjähren in fünf Jahren von der Eintragung der Gesellschaft an. Das Ende, bis zu dem die Klage zu erheben ist: Ein Ende am Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 Satz 3 ABGB, nach OGH RS0017550 ausdehnend auch auf Verjährungsfristen anzuwenden: `Regel.abgb903`); ob auch ein Samstag (und der notifizierte Karfreitag) das Ende verschiebt (Art 5 EuFrÜb: `Regel.art5`), entscheiden weder der Text noch ein gelesener Rechtssatz. `Ende.aus` des frühesten und des spätesten Endes der beiden Rahmen, `offen` dazwischen, wenn sie sich unterscheiden (Satz `verjaehrung10_samstag`).
    * @key p10/abs5 -/
def verjaehrungsende10 (k : Fristkalender) (eintragung : Datum) : Ende :=
  let a := fuenfJahreAbEintragungNach10 .abgb903 k eintragung
  let z := fuenfJahreAbEintragungNach10 .art5 k eintragung
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-- **§ 10 Abs 5:** Ist eine Klage am Tag `klage` vor Ablauf der Verjährung erhoben? `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen (Hemmung und Unterbrechung nicht gerechnet).
    * @key p10/abs5 -/
def klageVorVerjaehrung10 (k : Fristkalender) (eintragung klage : Datum) : Wertung :=
  (verjaehrungsende10 k eintragung).rechtzeitig klage.toTag

/-- **§ 10 Abs 6:** Vergleiche und Verzichtleistungen hinsichtlich solcher Ansprüche haben keine rechtliche Wirkung, soweit der Ersatz zur Befriedigung der Gläubiger erforderlich ist: der Teil des verglichenen oder erlassenen Betrags, der keine Wirkung hat (das Kleinere von erlassenem und zur Gläubigerbefriedigung erforderlichem Betrag). `none`, wenn der erforderliche Betrag nicht feststeht. Für den übrigen Teil regelt Abs 6 nichts.
    * @key p10/abs6 -/
def unwirksamerTeil10 (erlassenerBetrag : Nat) (zurBefriedigungDerGlaeubigerErforderlich : Option Nat) : Option Nat :=
  zurBefriedigungDerGlaeubigerErforderlich.map (fun n => min erlassenerBetrag n)

/-! ## Differenzhaftung bei Sacheinlagen (§ 10a) -/

/-- **§ 10a Abs 1:** Erreicht der Wert einer Sacheinlage im Zeitpunkt der Anmeldung der Gesellschaft zur Eintragung in das Firmenbuch nicht den Betrag der dafür übernommenen Stammeinlage, so hat der Gesellschafter in Höhe des Fehlbetrags eine Einlage in Geld zu leisten. Der Betrag in Cent: übernommene Stammeinlage abzüglich des Werts am Tag der Anmeldung (`wertAm anmeldung`); erreicht der Wert die Stammeinlage, entsteht nach Abs 1 kein Anspruch (`some 0`); `none`, wenn der Wert an diesem Tag nicht feststeht. Der Wert an anderen Tagen ist unerheblich (Satz `differenzhaftung10a_nur_anmeldetag`).
    * @key p10a/abs1 -/
def einlageInGeld10a (uebernommeneStammeinlage : Nat) (wertAm : Datum → Option Nat) (anmeldung : Datum) : Option Nat :=
  (wertAm anmeldung).map (fun w => uebernommeneStammeinlage - w)

/-- Wie das Stammkapital aufgebracht wird. -/
inductive Kapitalaufbringung10a where
  /-- Durch eine Sacheinlage bei der Gründung (Anmeldung der Gesellschaft). -/
  | sacheinlageBeiDerGruendung
  /-- Durch Umwandlung von Rücklagen (Kapitalerhöhung aus Gesellschaftsmitteln). -/
  | nominelleKapitalerhoehung
  deriving DecidableEq, Repr

/-- Sind bei der Erhöhung des Stammkapitals aus Gesellschaftsmitteln die umgewandelten Rücklagen nicht ausreichend werthaltig, besteht für die Gesellschafter dennoch keine Einlagenverpflichtung durch Zahlung des Fehlbetrags analog den Sacheinlagevorschriften (OGH RS0126313, 2010): Die Pflicht nach § 10a Abs 1 `besteht` für die Sacheinlage bei der Gründung (wenn der Wert zurückbleibt) und ist für die nominelle Kapitalerhöhung `ausgeschlossen`.
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 10a. -/
def differenzhaftungAnwendbar10a (k : Kapitalaufbringung10a) : Ausgang :=
  match k with
  | .sacheinlageBeiDerGruendung => .besteht
  | .nominelleKapitalerhoehung => .ausgeschlossen

/-- **§ 10a Abs 2:** Der Anspruch der Gesellschaft verjährt in fünf Jahren seit der Eintragung der Gesellschaft in das Firmenbuch. Dieselbe Rechnung wie § 10 Abs 5 (`verjaehrungsende10`): ‚seit‘ und ‚von … an‘ werden gleich gelesen (Annahme).
    * @key p10a/abs2 -/
def verjaehrungsende10a (k : Fristkalender) (eintragung : Datum) : Ende :=
  let a := fuenfJahreAbEintragungNach10 .abgb903 k eintragung
  let z := fuenfJahreAbEintragungNach10 .art5 k eintragung
  Ende.aus (min a.frueh z.frueh) (max a.spaet z.spaet)

/-! ## Inhalt der Eintragung (§ 11) -/

/-- Eine Angabe der Eintragung nach § 11. -/
inductive Angabe11 where
  | gesellschaftsvertrag
  | firma
  | sitz
  | geschaeftsanschrift
  | tagDesAbschlusses
  | stammkapital
  | gesellschafter
  | firmenbuchnummer
  | stammeinlagenUndEinzahlungen
  | aufsichtsrat
  | zeitdauer
  | geschaeftsfuehrer
  | vertretungsbefugnis
  deriving DecidableEq, Repr

/-- Was die Eintragung enthält und was nach den Umständen einzutragen ist (Tatsachen ohne Voreinstellung). -/
structure Eintragung11 where
  /-- Der Gesellschaftsvertrag ist in das Firmenbuch eingetragen (Satz 1). -/
  gesellschaftsvertragEingetragen : Bool
  /-- Firma angegeben. -/
  firma : Bool
  /-- Sitz angegeben. -/
  sitz : Bool
  /-- Die für Zustellungen maßgebliche Geschäftsanschrift angegeben. -/
  geschaeftsanschrift : Bool
  /-- Tag des Abschlusses des Gesellschaftsvertrags angegeben. -/
  tagDesAbschlusses : Bool
  /-- Höhe des Stammkapitals angegeben. -/
  stammkapital : Bool
  /-- Name und Geburtsdatum der Gesellschafter angegeben. -/
  gesellschafter : Bool
  /-- Ein Gesellschafter hat eine Firmenbuchnummer (‚gegebenenfalls‘). -/
  gesellschafterMitFirmenbuchnummer : Bool
  /-- Die Firmenbuchnummer angegeben. -/
  firmenbuchnummer : Bool
  /-- Höhe der Stammeinlagen und der darauf geleisteten Einzahlungen angegeben. -/
  stammeinlagenUndEinzahlungen : Bool
  /-- Die Gesellschaft hat einen Aufsichtsrat. -/
  aufsichtsratBestellt : Bool
  /-- Name und Geburtsdatum des Vorsitzenden, seines Stellvertreters und der übrigen Mitglieder des Aufsichtsrats angegeben. -/
  aufsichtsrat : Bool
  /-- Der Gesellschaftsvertrag enthält Bestimmungen über die Zeitdauer der Gesellschaft (‚allfällige‘). -/
  zeitdauerImVertrag : Bool
  /-- Diese Bestimmungen angegeben. -/
  zeitdauer : Bool
  /-- Name und Geburtsdatum der Geschäftsführer angegeben. -/
  geschaeftsfuehrer : Bool
  /-- Die Vertretungsbefugnis der Geschäftsführer eingetragen (Satz 3). -/
  vertretungsbefugnis : Bool
  deriving DecidableEq, Repr

/-- **§ 11 Satz 1 bis 3:** Die Eintragung der Gesellschaft wird durch Eintragung des Gesellschaftsvertrags vorgenommen (Satz 1); dabei sind Firma, Sitz, Geschäftsanschrift, Tag des Abschlusses, Stammkapital, Name und Geburtsdatum der Gesellschafter, gegebenenfalls die Firmenbuchnummer, die Stammeinlagen und Einzahlungen, die Mitglieder des Aufsichtsrats, allfällige Bestimmungen über die Zeitdauer sowie Name und Geburtsdatum der Geschäftsführer anzugeben (Satz 2); ferner die Vertretungsbefugnis der Geschäftsführer (Satz 3). Die fehlenden Angaben in der Reihenfolge des Gesetzes; Firmenbuchnummer, Aufsichtsrat und Zeitdauer nur, wenn es sie gibt. Satz 4 steht in `gruendungsprivilegierungEinzutragen11`.
    * @key p11/t1/satz1
    * @key p11/t1/satz2
    * @key p11/t1/satz3 -/
def fehlendeAngaben11 (e : Eintragung11) : List Angabe11 :=
  (if e.gesellschaftsvertragEingetragen then [] else [.gesellschaftsvertrag]) ++
  (if e.firma then [] else [.firma]) ++
  (if e.sitz then [] else [.sitz]) ++
  (if e.geschaeftsanschrift then [] else [.geschaeftsanschrift]) ++
  (if e.tagDesAbschlusses then [] else [.tagDesAbschlusses]) ++
  (if e.stammkapital then [] else [.stammkapital]) ++
  (if e.gesellschafter then [] else [.gesellschafter]) ++
  (if e.gesellschafterMitFirmenbuchnummer && !e.firmenbuchnummer then [.firmenbuchnummer] else []) ++
  (if e.stammeinlagenUndEinzahlungen then [] else [.stammeinlagenUndEinzahlungen]) ++
  (if e.aufsichtsratBestellt && !e.aufsichtsrat then [.aufsichtsrat] else []) ++
  (if e.zeitdauerImVertrag && !e.zeitdauer then [.zeitdauer] else []) ++
  (if e.geschaeftsfuehrer then [] else [.geschaeftsfuehrer]) ++
  (if e.vertretungsbefugnis then [] else [.vertretungsbefugnis])

/-- Der Tag, ab dem § 10b nicht mehr gilt (§ 127 Abs 29 Satz 2: außer Kraft mit Ablauf des 31. Dezember 2023). -/
def ersterTagOhneParagraph10b : Datum := ⟨2024, 1, 1⟩

/-- **§ 11 Satz 4:** Gegebenenfalls sind auch die Inanspruchnahme der Gründungsprivilegierung nach § 10b und die Höhe der für die einzelnen Gesellschafter festgesetzten gründungsprivilegierten Stammeinlagen einzutragen. `besteht` die Pflicht bei einer Eintragung vor dem 1. Jänner 2024, wenn die Gesellschaft die Gründungsprivilegierung in Anspruch nimmt; ohne Inanspruchnahme ‚nicht geregelt‘. Ab dem 1. Jänner 2024 ist § 10b außer Kraft (§ 127 Abs 29 Satz 2); weiter anzuwenden ist er nur auf Gesellschaften, bei denen die Inanspruchnahme am 1. Jänner 2024 schon eingetragen ist (§ 127 Abs 30 Satz 1). Für eine Eintragung der Gesellschaft ab diesem Tag sagt der Text nicht, was der Verweis noch bedeutet (Wortlautfrage, siehe Spannungen): `offen`.
    * @key p11/t1/satz4 -/
def gruendungsprivilegierungEinzutragen11 (eintragung : Datum) (inAnspruchGenommen : Bool) : Ausgang :=
  if !inAnspruchGenommen then .nichtGeregelt
  else if Datum.lt eintragung ersterTagOhneParagraph10b then .besteht
  else .offen

/-- Durch die Eintragung im Firmenbuch erlangt eine Gesellschaft mit beschränkter Haftung die Rechtsstellung einer juristischen Person (OGH RS0103900, 1996): `besteht` mit der Eintragung; vor der Eintragung sagt der Rechtssatz nichts (‚nicht geregelt‘).
    * Keine Stelle des Gesetzes; Rechtsprechung zu § 11. -/
def rechtspersoenlichkeit11 (eingetragen : Bool) : Ausgang :=
  if eingetragen then .besteht else .nichtGeregelt

/-! ## Veröffentlichung (§ 12) -/

/-- Wo die Eintragung veröffentlicht wird. -/
inductive Veroeffentlichung12 where
  /-- Nach § 10 UGB, ohne das Amtsblatt zur Wiener Zeitung. -/
  | nachParagraph10UGB
  /-- Bekanntmachung im Amtsblatt zur Wiener Zeitung. -/
  | amtsblattZurWienerZeitung
  deriving DecidableEq, Repr

/-- **§ 12 Satz 1:** Für die Veröffentlichung der Eintragung gilt § 10 UGB mit der Maßgabe, dass die Bekanntmachung im Amtsblatt zur Wiener Zeitung unterbleibt: `besteht` die Veröffentlichung nach § 10 UGB; die Bekanntmachung im Amtsblatt zur Wiener Zeitung ist `ausgeschlossen`. Was § 10 UGB im Einzelnen verlangt, ist nicht modelliert.
    * @key p12/t1/satz1 -/
def veroeffentlichung12 (v : Veroeffentlichung12) : Ausgang :=
  match v with
  | .nachParagraph10UGB => .besteht
  | .amtsblattZurWienerZeitung => .ausgeschlossen

/-- Eine Bestimmung des Gesellschaftsvertrags, die nach § 12 Satz 2 in die Veröffentlichung gehört. -/
inductive Bestimmung12 where
  /-- Z 1: Bestimmungen über die Art, in der die von der Gesellschaft ausgehenden Bekanntmachungen zu veröffentlichen sind. -/
  | artDerBekanntmachungen
  /-- Z 2: die in § 6 Abs 4 bezeichneten Bestimmungen. -/
  | bestimmungenNachParagraph6Abs4
  deriving DecidableEq, Repr

/-- Welche Bestimmungen der Gesellschaftsvertrag enthält und welche veröffentlicht sind (Tatsachen ohne Voreinstellung). -/
structure Veroeffentlichungsinhalt12 where
  /-- Der Vertrag enthält Bestimmungen über die Art der Bekanntmachungen (Z 1). -/
  vertragHatBekanntmachungsbestimmungen : Bool
  /-- Sie sind in die Veröffentlichung aufgenommen. -/
  bekanntmachungsbestimmungenAufgenommen : Bool
  /-- Der Vertrag enthält Bestimmungen nach § 6 Abs 4 (Z 2). -/
  vertragHatBestimmungenNach6Abs4 : Bool
  /-- Sie sind in die Veröffentlichung aufgenommen. -/
  bestimmungenNach6Abs4Aufgenommen : Bool
  deriving DecidableEq, Repr

/-- **§ 12 Satz 2, Z 1 und Z 2:** In die Veröffentlichung sind gegebenenfalls auch die Bestimmungen des Gesellschaftsvertrags über die Art der Bekanntmachungen der Gesellschaft (Z 1) und die in § 6 Abs 4 bezeichneten Bestimmungen (Z 2) aufzunehmen: die fehlenden, soweit der Vertrag solche Bestimmungen enthält (‚gegebenenfalls‘).
    * @key p12/t1/satz2
    * @key p12/z1
    * @key p12/z2 -/
def fehlendeBestimmungen12 (v : Veroeffentlichungsinhalt12) : List Bestimmung12 :=
  (if v.vertragHatBekanntmachungsbestimmungen && !v.bekanntmachungsbestimmungenAufgenommen then [.artDerBekanntmachungen] else []) ++
  (if v.vertragHatBestimmungenNach6Abs4 && !v.bestimmungenNach6Abs4Aufgenommen then [.bestimmungenNachParagraph6Abs4] else [])

/-! ## Sätze -/

/-! ### § 9 -/

/-- § 9 Abs 1: Bei drei Geschäftsführern genügen zwei Unterschriften nicht, drei schon (dann folgt die Eintragung aber nicht schon daraus). Zurücknahme: einer von drei `ausgeschlossen` (RS0059344), zwei von drei `offen`, alle ‚nicht geregelt‘, mehr Zurücknehmende als Geschäftsführer `none` (unmögliche Eingabe). Beilagen: die Bestellung des Aufsichtsrats nur, wenn einer bestellt ist. -/
theorem anmeldung9_beispiele :
    eintragungAufGrundDerAnmeldung9 3 3 = .nichtGeregelt ∧ eintragungAufGrundDerAnmeldung9 3 2 = .ausgeschlossen ∧
    eintragungAufGrundDerAnmeldung9 1 1 = .nichtGeregelt ∧ eintragungAufGrundDerAnmeldung9 1 0 = .ausgeschlossen ∧
    eintragungAufGrundDerAnmeldung9 0 0 = .ausgeschlossen ∧
    zuruecknahmeDerAnmeldung9 3 1 = some .ausgeschlossen ∧ zuruecknahmeDerAnmeldung9 3 2 = some .offen ∧
    zuruecknahmeDerAnmeldung9 3 3 = some .nichtGeregelt ∧ zuruecknahmeDerAnmeldung9 1 1 = some .nichtGeregelt ∧
    zuruecknahmeDerAnmeldung9 2 1 = some .ausgeschlossen ∧ zuruecknahmeDerAnmeldung9 3 0 = some .nichtGeregelt ∧
    zuruecknahmeDerAnmeldung9 2 3 = none ∧ zuruecknahmeDerAnmeldung9 0 1 = none ∧
    fehlendeBeilagen9 ⟨true, true, false, false⟩ = [] ∧
    fehlendeBeilagen9 ⟨true, true, true, false⟩ = [.bestellungDesAufsichtsratsBeglaubigt] ∧
    fehlendeBeilagen9 ⟨true, true, true, true⟩ = [] ∧
    fehlendeBeilagen9 ⟨false, true, false, true⟩ = [.gesellschaftsvertragInNotariellerAusfertigung] ∧
    fehlendeBeilagen9 ⟨true, false, false, false⟩ = [.bestellungDerGeschaeftsfuehrerBeglaubigt] := by decide

/-- § 9 Abs 1 für alle Eingaben: Bei mindestens einem Geschäftsführer ist die Eintragung auf Grund der Anmeldung genau dann ausgeschlossen, wenn weniger unterzeichnet haben, als es Geschäftsführer gibt. -/
theorem anmeldung9_saemtliche (n u : Nat) (h : 0 < n) :
    eintragungAufGrundDerAnmeldung9 n u = .ausgeschlossen ↔ u < n := by
  unfold eintragungAufGrundDerAnmeldung9
  by_cases hu : n ≤ u
  · simp [h, hu] <;> omega
  · simp [hu] <;> omega

/-- § 9 Abs 3 und § 9a Abs 6 Satz 3: Bei der allgemeinen Gründung genügen die Zeichnung vor dem Registergericht und die beglaubigte Zeichnung, zugleich mit der Anmeldung; die Musterzeichnung vor dem Kreditinstitut genügt nur bei der vereinfachten Gründung, und dort nur sie. -/
theorem zeichnung9_beispiele :
    zeichnungGenuegt9 false .vorDemRegistergericht true = true ∧ zeichnungGenuegt9 false .inBeglaubigterFormVorgelegt true = true ∧
    zeichnungGenuegt9 false .vorDemRegistergericht false = false ∧ zeichnungGenuegt9 false .inBeglaubigterFormVorgelegt false = false ∧
    zeichnungGenuegt9 false .vorDemKreditinstitut true = false ∧ zeichnungGenuegt9 false .keine true = false ∧
    zeichnungGenuegt9 true .vorDemKreditinstitut false = true ∧ zeichnungGenuegt9 true .vorDemKreditinstitut true = true ∧
    zeichnungGenuegt9 true .vorDemRegistergericht true = false ∧ zeichnungGenuegt9 true .inBeglaubigterFormVorgelegt true = false ∧
    zeichnungGenuegt9 true .keine true = false := by decide

/-- § 9a Abs 6 Satz 3: Bei der vereinfachten Gründung ist der Zeitpunkt ‚zugleich mit der Anmeldung‘ (§ 9 Abs 3) für jede Art der Zeichnung unerheblich. -/
theorem zeichnung9a_zeitpunkt_unerheblich (z : Zeichnung9) :
    zeichnungGenuegt9 true z true = zeichnungGenuegt9 true z false := by
  cases z <;> rfl

/-! ### § 9a -/

/-- Ein Beispiel für die Sätze (keine Voreinstellung der Eingabe): alle Leistungen des Kreditinstituts erbracht. -/
def musterLeistungen9a : Leistungen9a := ⟨true, true, true, true, true, true, true, true⟩

/-- Ein Beispiel für die Sätze: eine vereinfachte Gründung mit 10 000 Euro Stammkapital und 5 000 Euro Bareinzahlung. -/
def musterGruendung9a : Gruendung9a := ⟨true, true, true, musterLeistungen9a, 1000000, 500000⟩

/-- § 9a Abs 1, Abs 6 und 7: Jede Voraussetzung des Abs 1 und jede Leistung des Kreditinstituts ist nötig; fehlt eine, regelt § 9a nichts. -/
theorem vereinfacht9a_beispiele :
    vereinfachtMoeglich9a musterGruendung9a = some .besteht ∧
    vereinfachtMoeglich9a { musterGruendung9a with errichtungDurchEinePerson := false } = some .nichtGeregelt ∧
    vereinfachtMoeglich9a { musterGruendung9a with einzigerGesellschafterNatuerlichePerson := false } = some .nichtGeregelt ∧
    vereinfachtMoeglich9a { musterGruendung9a with zugleichEinzigerGeschaeftsfuehrer := false } = some .nichtGeregelt ∧
    leistungenErbracht9a musterLeistungen9a = true ∧
    leistungenErbracht9a { musterLeistungen9a with einzahlungAufNeuEroeffnetesKonto := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with identitaetDurchPersoenlicheVorlageFestgestellt := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with musterzeichnungVorDemKreditinstitut := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with entbindungVomBankgeheimnisEingeholt := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with bankbestaetigungUebermittelt := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with kopieDesLichtbildausweisesUebermittelt := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with musterzeichnungUebermittelt := false } = false ∧
    leistungenErbracht9a { musterLeistungen9a with elektronischDirektAnDasFirmenbuch := false } = false ∧
    vereinfachtMoeglich9a { musterGruendung9a with leistungen := { musterLeistungen9a with bankbestaetigungUebermittelt := false } } = some .nichtGeregelt ∧
    identitaetspruefungGeboten9a true true = .besteht ∧ identitaetspruefungGeboten9a true false = .nichtGeregelt ∧
    identitaetspruefungGeboten9a false true = .nichtGeregelt := by decide

/-- § 9a Abs 2 und 3, Grenzen auf den Cent: Stammkapital genau 10 000 Euro (999 999 und 1 000 001 Cent nicht); bar eingezahlt 4 999,99 Euro zu wenig, genau 5 000 Euro `besteht`, ab 5 000,01 Euro bis zum Stammkapital `offen` (fester Betrag oder Mindestbetrag), darüber `none` (unmögliche Eingabe). Gründungskosten bis 500 Euro, 500,01 Euro nicht mehr. -/
theorem vereinfacht9a_grenzen :
    vereinfachtMoeglich9a { musterGruendung9a with stammkapital := 999999 } = some .nichtGeregelt ∧
    vereinfachtMoeglich9a { musterGruendung9a with stammkapital := 1000001 } = some .nichtGeregelt ∧
    vereinfachtMoeglich9a { musterGruendung9a with barEingezahlt := 499999 } = some .nichtGeregelt ∧
    vereinfachtMoeglich9a { musterGruendung9a with barEingezahlt := 500001 } = some .offen ∧
    vereinfachtMoeglich9a { musterGruendung9a with barEingezahlt := 1000000 } = some .offen ∧
    vereinfachtMoeglich9a { musterGruendung9a with barEingezahlt := 1000001 } = none ∧
    inhaltInDenGrenzen9a ⟨some 50000, .keine, false⟩ = true ∧ inhaltInDenGrenzen9a ⟨some 50001, .keine, false⟩ = false ∧
    inhaltInDenGrenzen9a ⟨none, .vorbehaltDerBeschlussfassungVonJahrZuJahr, false⟩ = true ∧
    inhaltInDenGrenzen9a ⟨none, .andere, false⟩ = false ∧ inhaltInDenGrenzen9a ⟨none, .keine, true⟩ = false := by decide

/-- § 9a Abs 4, 5 und 8: Die elektronische Form mit zweifelsfrei feststellbarer Identität genügt bei der vereinfachten Gründung; eine andere Form genügt dort nicht; ohne vereinfachte Gründung regelt § 9a die Form nicht. Die nach Abs 4, 5 und 7 übermittelten Dokumente gelten als Originalurkunden. -/
theorem form9a_beispiele :
    elektronischeFormGenuegt9a true true .ja = .besteht ∧ elektronischeFormGenuegt9a true true .nein = .ausgeschlossen ∧
    elektronischeFormGenuegt9a true true .offen = .offen ∧ elektronischeFormGenuegt9a true false .ja = .ausgeschlossen ∧
    elektronischeFormGenuegt9a true false .offen = .ausgeschlossen ∧
    elektronischeFormGenuegt9a false true .ja = .nichtGeregelt ∧ elektronischeFormGenuegt9a false false .nein = .nichtGeregelt ∧
    giltAlsOriginalurkunde9a .errichtungserklaerungNachAbs4 = .besteht ∧ giltAlsOriginalurkunde9a .anmeldungNachAbs5 = .besteht ∧
    giltAlsOriginalurkunde9a .durchDasKreditinstitutNachAbs7 = .besteht ∧ giltAlsOriginalurkunde9a .andererWeg = .nichtGeregelt := by decide

/-- Die Beträge stimmen mit dem Modul `Gruendung` überein: 70 Euro (§ 10 Abs 1 Satz 1 hier, § 6 Abs 1 dort), 5 000 Euro insgesamt (§ 10 Abs 1 Satz 2) und 10 000 Euro (§ 9a Abs 2 hier, Mindeststammkapital nach § 6 Abs 1 dort). Ausgewiesen: die Zahlen werden nur verglichen. -/
theorem betraege_wie_gruendung9 :
    siebzigEuro10 = Gruendung.mindestStammeinlage ∧ mindestensInsgesamt10 = Gruendung.mindestEinzahlungGesamt ∧
    stammkapital9a = Gruendung.mindestStammkapital := by decide

/-- § 9a Abs 1 und 2 gegen `Gruendung.vereinfachtMoeglich`, für alle möglichen Eingaben (Bareinzahlung höchstens das Stammkapital): Hat der Vertrag
    genau eine Einlage und fasst seine Voraussetzung die des Abs 1 zusammen, dann `besteht` die vereinfachte Gründung hier genau dann, wenn
    `Gruendung.vereinfachtMoeglich` in der Lesart ‚genau 5 000 Euro‘ `true` ergibt, und sie `besteht` oder ist `offen` genau dann, wenn es in der
    Lesart ‚mindestens 5 000 Euro‘ `true` ergibt. `offen` ist sie hier also genau dort, wo die beiden Lesarten in `Gruendung` auseinandergehen. -/
theorem vereinfacht9a_wie_gruendung (v : Gruendung.Vertrag) (e : Gruendung.Einlage) (g : Gruendung9a)
    (hv : v.einlagen = [e])
    (hvor : v.vereinfachtVoraussetzungen = (g.errichtungDurchEinePerson && g.einzigerGesellschafterNatuerlichePerson &&
      g.zugleichEinzigerGeschaeftsfuehrer && leistungenErbracht9a g.leistungen))
    (hk : g.stammkapital = e.bar + e.sach) (hb : g.barEingezahlt = e.eingezahlt) (hmax : e.eingezahlt ≤ e.bar + e.sach) :
    (vereinfachtMoeglich9a g = some .besteht ↔
      Gruendung.vereinfachtMoeglich { v with bareinzahlung9a := .genau } = true) ∧
    ((vereinfachtMoeglich9a g = some .besteht ∨ vereinfachtMoeglich9a g = some .offen) ↔
      Gruendung.vereinfachtMoeglich { v with bareinzahlung9a := .mindestens } = true) := by
  unfold vereinfachtMoeglich9a Gruendung.vereinfachtMoeglich
  simp only [hv, hvor, hk, hb]
  simp only [Gruendung.stammkapital, Gruendung.summe, Gruendung.Einlage.stammeinlage, Gruendung.mindestStammkapital,
    stammkapital9a, bareinzahlung9a]
  generalize (g.errichtungDurchEinePerson && g.einzigerGesellschafterNatuerlichePerson && g.zugleichEinzigerGeschaeftsfuehrer &&
      leistungenErbracht9a g.leistungen) = c
  have hn : ¬ e.bar + e.sach < e.eingezahlt := by omega
  by_cases hs : e.bar + e.sach = 1000000 <;> by_cases hz : e.eingezahlt = 500000 <;>
    by_cases hl : e.eingezahlt < 500000 <;> cases c <;> simp [hn, hs, hz, hl] <;> omega

/-- § 9a Abs 2 am Beispiel, in beiden Modulen: Bei 6 000 Euro Bareinzahlung ist die vereinfachte Gründung hier `offen` (fester Betrag oder
    Mindestbetrag); in `Gruendung.vereinfachtMoeglich` ist sie in der Lesart ‚genau‘ (Voreinstellung) `false`, in der Lesart ‚mindestens‘ `true`. -/
theorem vereinfacht9a_lesarten_gruendung :
    vereinfachtMoeglich9a { musterGruendung9a with barEingezahlt := 600000 } = some .offen ∧
    Gruendung.vereinfachtMoeglich { Gruendung.beispielVertrag with einlagen := [Gruendung.bareinlage 1000000 600000], vereinfachtVoraussetzungen := true } = false ∧
    Gruendung.vereinfachtMoeglich { Gruendung.beispielVertrag with einlagen := [Gruendung.bareinlage 1000000 600000], vereinfachtVoraussetzungen := true, bareinzahlung9a := .mindestens } = true := by decide

/-! ### § 10 -/

/-- § 10 Abs 1 Satz 1, Grenzen auf den Cent: unter 70 Euro der volle Betrag (69,99 Euro: 69,98 zu wenig); ab 70 Euro mindestens 70 Euro (100 Euro: 69,99 zu wenig, 70 genug); ein Viertel geht erst über 280 Euro über 70 Euro hinaus (280 Euro: 70; 280,01 Euro: 70,01); bei 400,01 Euro sind 100 Euro zu wenig, 100,01 genug (aufgerundet). Satz 3: Die Sachleistung muss sofort voll bewirkt sein. -/
theorem einzahlung10_grenzen :
    mindesteinzahlung10 6999 = 6999 ∧ mindesteinzahlung10 7000 = 7000 ∧ mindesteinzahlung10 10000 = 7000 ∧
    mindesteinzahlung10 28000 = 7000 ∧ mindesteinzahlung10 28001 = 7001 ∧ mindesteinzahlung10 40000 = 10000 ∧
    mindesteinzahlung10 40001 = 10001 ∧ mindesteinzahlung10 0 = 0 ∧
    bareinzahlungGenuegt10 ⟨6999, 0, 6998, false⟩ = false ∧ bareinzahlungGenuegt10 ⟨6999, 0, 6999, false⟩ = true ∧
    bareinzahlungGenuegt10 ⟨10000, 0, 6999, false⟩ = false ∧ bareinzahlungGenuegt10 ⟨10000, 0, 7000, false⟩ = true ∧
    bareinzahlungGenuegt10 ⟨40001, 0, 10000, false⟩ = false ∧ bareinzahlungGenuegt10 ⟨40001, 0, 10001, false⟩ = true ∧
    sachleistungGenuegt10 ⟨0, 0, 0, false⟩ = true ∧ sachleistungGenuegt10 ⟨0, 1, 0, false⟩ = false ∧
    sachleistungGenuegt10 ⟨0, 1, 0, true⟩ = true := by decide

/-- § 10 Abs 1 Satz 2, Grenzen auf den Cent: Bei einer Bareinlage von 19 999,96 Euro genügt ein Viertel (4 999,99 Euro) für die Einlage, aber nicht insgesamt (5 000 Euro); mit 5 000 Euro genügt es. Sind die Bareinlagen nach § 6a Abs 2 bis 4 niedriger (4 999,99 Euro), genügt die volle Einzahlung, ohne diese Ausnahme nicht; ein Cent weniger genügt nicht. Zwei Einlagen von je 10 000 Euro mit je 2 500 Euro genügen, mit einem Cent weniger auf einer nicht. Eine nicht bewirkte Sacheinlage macht die Einzahlung ungenügend. -/
theorem einzahlung10_insgesamt_grenzen :
    einzahlungGenuegt10 false [⟨1999996, 0, 499999, false⟩] = false ∧
    einzahlungGenuegt10 false [⟨1999996, 0, 500000, false⟩] = true ∧
    bareinzahlungGenuegt10 ⟨1999996, 0, 499999, false⟩ = true ∧
    einzahlungGenuegt10 true [⟨499999, 0, 499999, false⟩] = true ∧
    einzahlungGenuegt10 false [⟨499999, 0, 499999, false⟩] = false ∧
    einzahlungGenuegt10 true [⟨499999, 0, 499998, false⟩] = false ∧
    einzahlungGenuegt10 true [⟨500000, 0, 499999, false⟩] = false ∧
    einzahlungGenuegt10 false [⟨1000000, 0, 250000, false⟩, ⟨1000000, 0, 250000, false⟩] = true ∧
    einzahlungGenuegt10 false [⟨1000000, 0, 250000, false⟩, ⟨1000000, 0, 249999, false⟩] = false ∧
    einzahlungGenuegt10 false [⟨1000000, 500000, 500000, false⟩] = false ∧
    einzahlungGenuegt10 false [⟨1000000, 500000, 500000, true⟩] = true := by decide

/-- § 10 Abs 1 Satz 1 für jeden Betrag: Die Mindesteinzahlung ist nie größer als die Bareinlage; ab 70 Euro ist sie mindestens 70 Euro und mindestens ein Viertel (viermal die Mindesteinzahlung ist nicht kleiner als die Bareinlage). -/
theorem mindesteinzahlung10_allgemein (bar : Nat) :
    mindesteinzahlung10 bar ≤ bar ∧
    (siebzigEuro10 ≤ bar → siebzigEuro10 ≤ mindesteinzahlung10 bar ∧ bar ≤ 4 * mindesteinzahlung10 bar) := by
  unfold mindesteinzahlung10 siebzigEuro10
  by_cases h : bar < 7000
  · simp [h]; omega
  · simp only [h, ↓reduceIte, Nat.max_def]
    split <;> omega

/-- § 10 Abs 1 Satz 1 und 3 gegen `Gruendung.einzahlungEinlageOk`, für jede Einlage: Beide Fassungen rechnen gleich (hier als aufgerundetes Viertel, dort als Kreuzmultiplikation). -/
theorem einlage10_wie_gruendung (e : Einlage10) :
    (bareinzahlungGenuegt10 e && sachleistungGenuegt10 e) =
      Gruendung.einzahlungEinlageOk Gruendung.mindestStammeinlage e.zuGruendung := by
  rcases e with ⟨b, s, z, w⟩
  simp only [bareinzahlungGenuegt10, sachleistungGenuegt10, Gruendung.einzahlungEinlageOk,
    mindesteinzahlung10, siebzigEuro10, Gruendung.mindestStammeinlage]
  congr 1
  by_cases h0 : b = 0
  · subst h0; simp
  · by_cases h1 : b < 7000
    · simp [h0, h1]
    · simp only [h0, h1, ↓reduceIte]
      apply Bool.eq_iff_iff.mpr
      simp only [Bool.and_eq_true, decide_eq_true_eq, Nat.max_le]
      constructor
      · intro ⟨h2, h3⟩
        exact ⟨by omega, decide_eq_true h3⟩
      · intro ⟨h2, h3⟩
        exact ⟨by omega, of_decide_eq_true h3⟩

/-- Hilfssatz: Summen über Einlagen in beiden Formen. -/
theorem summe10_wie_gruendung (f : Gruendung.Einlage → Nat) (g : Einlage10 → Nat) (h : ∀ e, f e.zuGruendung = g e)
    (es : List Einlage10) : Gruendung.summe f (es.map Einlage10.zuGruendung) = summe10 g es := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [Gruendung.summe, summe10, h, ih]

/-- § 10 Abs 1 gegen `Gruendung.einzahlungOk`, für alle Listen von Einlagen und beide Werte der Ausnahme nach § 6a: Beide Fassungen rechnen gleich. -/
theorem einzahlung10_wie_gruendung (niedrigerNach6a : Bool) (es : List Einlage10) :
    einzahlungGenuegt10 niedrigerNach6a es =
      Gruendung.einzahlungOk Gruendung.mindestStammeinlage niedrigerNach6a (es.map Einlage10.zuGruendung) := by
  unfold einzahlungGenuegt10 Gruendung.einzahlungOk einzahlungInsgesamtGenuegt10 Gruendung.einzahlungGesamtOk
  rw [summe10_wie_gruendung Gruendung.Einlage.eingezahlt Einlage10.eingezahlt (fun _ => rfl),
    summe10_wie_gruendung Gruendung.Einlage.bar Einlage10.bar (fun _ => rfl)]
  simp only [List.all_map]
  congr 1
  apply List.all_congr rfl
  intro e
  exact einlage10_wie_gruendung e

/-- § 10 Abs 2: Nur Gutschrift bei einem inländischen oder CRR-Kreditinstitut auf ein Konto der Gesellschaft oder der Geschäftsführer zur freien Verfügung oder auf ein Anderkonto des beurkundenden Notars; jeder andere Weg ist ausgeschlossen. Satz 2: Die Forderung vom Konto der Geschäftsführer gilt als Forderung der Gesellschaft. -/
theorem einzahlungsweg10_beispiele :
    einzahlungAufDiesemWeg10 true .gutschriftAufKontoDerGesellschaft true .ja = .nichtGeregelt ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufKontoDerGesellschaft true .nein = .ausgeschlossen ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufKontoDerGesellschaft true .offen = .offen ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufKontoDerGeschaeftsfuehrer false .ja = .ausgeschlossen ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufKontoDerGeschaeftsfuehrer true .ja = .nichtGeregelt ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufAnderkontoDesBeurkundendenNotars true .ja = .nichtGeregelt ∧
    einzahlungAufDiesemWeg10 true .gutschriftAufAnderkontoDesBeurkundendenNotars false .ja = .ausgeschlossen ∧
    einzahlungAufDiesemWeg10 true .andererWeg true .ja = .ausgeschlossen ∧
    einzahlungAufDiesemWeg10 false .andererWeg true .ja = .nichtGeregelt ∧
    einzahlungAufDiesemWeg10 false .gutschriftAufKontoDerGesellschaft false .nein = .nichtGeregelt ∧
    forderungGiltAlsForderungDerGesellschaft10 .gutschriftAufKontoDerGeschaeftsfuehrer = .besteht ∧
    forderungGiltAlsForderungDerGesellschaft10 .gutschriftAufKontoDerGesellschaft = .nichtGeregelt ∧
    forderungGiltAlsForderungDerGesellschaft10 .gutschriftAufAnderkontoDesBeurkundendenNotars = .nichtGeregelt ∧
    forderungGiltAlsForderungDerGesellschaft10 .andererWeg = .nichtGeregelt := by decide

/-- Ein Beispiel für die Sätze: vollständige Unterlagen mit Bestätigung eines Kreditinstituts, ohne bezahlte Abgaben. -/
def musterUnterlagen10 : Anmeldeunterlagen10 := ⟨true, true, true, .kreditinstitut, false, false⟩

/-- § 10 Abs 3: Jede Erklärung und jeder Nachweis fehlt für sich; die Bestätigung muss von einem Kreditinstitut oder dem Notar als Treuhänder stammen; der Nachweis der Abgaben ist nur nötig, wenn welche bezahlt wurden. Verantwortlich für die Richtigkeit ist der Aussteller; die Bank haftet bei Bedenklichkeit schon bei der Ausstellung (RS0059584). -/
theorem anmeldeunterlagen10_beispiele :
    maengelDerAnmeldung10 musterUnterlagen10 = [] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with bestaetigung := .notarAlsTreuhaender } = [] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with bestaetigung := .andere } = [.bestaetigungDerEinzahlung] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with bestaetigung := .keine } = [.bestaetigungDerEinzahlung] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with erklaerungEingeforderterBetragBarEingezahlt := false } = [.erklaerungUeberDieEinzahlung] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with erklaerungFreieVerfuegung := false } = [.erklaerungUeberDieFreieVerfuegung] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with nachweisKeineBeschraenkung := false } = [.nachweisDerUnbeschraenktenVerfuegung] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with abgabenGebuehrenOderKostenBezahlt := true } = [.nachweisDerAbgabenGebuehrenUndKosten] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with abgabenGebuehrenOderKostenBezahlt := true, nachArtUndHoeheNachgewiesen := true } = [] ∧
    maengelDerAnmeldung10 { musterUnterlagen10 with nachArtUndHoeheNachgewiesen := true } = [] ∧
    verantwortlichFuerDieRichtigkeit10 .kreditinstitut = some .kreditinstitut ∧
    verantwortlichFuerDieRichtigkeit10 .notarAlsTreuhaender = some .notarAlsTreuhaender ∧
    verantwortlichFuerDieRichtigkeit10 .andere = none ∧ verantwortlichFuerDieRichtigkeit10 .keine = none ∧
    haftungFuerDieBestaetigung10 .kreditinstitut .ja = .besteht ∧ haftungFuerDieBestaetigung10 .kreditinstitut .nein = .nichtGeregelt ∧
    haftungFuerDieBestaetigung10 .kreditinstitut .offen = .offen ∧ haftungFuerDieBestaetigung10 .notarAlsTreuhaender .ja = .nichtGeregelt := by decide

/-- § 10 Abs 4: Die Haftung gegenüber der Gesellschaft besteht bei falschen Angaben und verursachtem Schaden; ob Verschulden nötig ist, ist eine Lesart: ohne Verschulden gehen die Lesarten auseinander (`offen`), mit Verschulden nicht. Gegenüber einem Gesellschafter oder Gläubiger regelt Abs 4 nichts. Zur ungeteilten Hand: von jedem die Restschuld. Mindestersatz nach RS0059448: der fehlende Betrag der Mindesteinzahlung (10 000 Euro Bareinlage, 2 000 Euro eingezahlt: 500 Euro fehlen). -/
theorem haftung10_beispiele :
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .ja .ja = .besteht ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .nein .ja = .nichtGeregelt ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .nein .nein = .besteht ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .nein .offen = .offen ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .ja .offen = .besteht ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .ja .offen .ja = .offen ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .nein .ja .ja .offen = .nichtGeregelt ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .ja .nein .ja .nein = .nichtGeregelt ∧
    haftungDerGeschaeftsfuehrer10 .gesellschaft .offen .ja .ja .nein = .offen ∧
    haftungDerGeschaeftsfuehrer10 .gesellschafter .ja .ja .ja .ja = .nichtGeregelt ∧
    haftungDerGeschaeftsfuehrer10 .glaeubiger .ja .ja .ja .ja = .nichtGeregelt ∧
    restschuld10 100000 [] = some 100000 ∧ restschuld10 100000 [30000, 20000] = some 50000 ∧
    restschuld10 100000 [60000, 40000] = some 0 ∧ restschuld10 100000 [60000, 50000] = none ∧
    mindestersatz10 ⟨1000000, 0, 200000, false⟩ = some 50000 ∧ mindestersatz10 ⟨1000000, 0, 300000, false⟩ = some 0 ∧
    mindestersatz10 ⟨6000, 0, 1000, false⟩ = some 5000 ∧ mindestersatz10 ⟨6000, 0, 6001, false⟩ = none := by decide

/-- § 10 Abs 4 für alle Eingaben: Die Restschuld ist genau dann `none`, wenn die Geschäftsführer zusammen mehr als den Schaden geleistet haben; sonst ist sie nie größer als der Schaden, und Restschuld und Geleistetes ergeben genau den Schaden. RS0059448: Bei möglicher Eingabe ist der Mindestersatz genau dann null, wenn die Mindesteinzahlung nach § 10 Abs 1 Satz 1 geleistet ist; `none` genau dann, wenn mehr als die Bareinlage eingezahlt ist. -/
theorem haftung10_allgemein (schaden : Nat) (geleistet : List Nat) (e : Einlage10) :
    (restschuld10 schaden geleistet = none ↔ schaden < geleistet.foldr (· + ·) 0) ∧
    (∀ r, restschuld10 schaden geleistet = some r → r ≤ schaden ∧ r + geleistet.foldr (· + ·) 0 = schaden) ∧
    (e.eingezahlt ≤ e.bar → (mindestersatz10 e = some 0 ↔ bareinzahlungGenuegt10 e = true)) ∧
    (mindestersatz10 e = none ↔ e.bar < e.eingezahlt) := by
  unfold restschuld10 mindestersatz10 bareinzahlungGenuegt10
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_cases h : schaden < geleistet.foldr (· + ·) 0 <;> simp [h]
  · intro r hr
    by_cases h : schaden < geleistet.foldr (· + ·) 0 <;> simp [h] at hr
    omega
  · intro hle
    have : ¬ e.bar < e.eingezahlt := by omega
    simp [this]
    omega
  · by_cases h : e.bar < e.eingezahlt <;> simp [h]

/-- § 10 Abs 5 und § 10a Abs 2: Eintragung am Dienstag, 29. 2. 2028: rechnerisches Ende am Montag, 28. 2. 2033 (Klemmregel), Klage an diesem Tag rechtzeitig, am 1. 3. 2033 nicht mehr. Eintragung am Dienstag, 8. 12. 2026: Ende am Feiertag, Montag, 8. 12. 2031, beide Rahmen verschieben auf Dienstag, 9. 12. 2031. Eintragung am Montag, 15. 6. 2026: Ende am Sonntag, 15. 6. 2031, beide Rahmen verschieben auf Montag, 16. 6. 2031. -/
theorem verjaehrung10_beispiele :
    verjaehrungsende10 (argKalender .offen) ⟨2028, 2, 29⟩ = .am (tagNr 2033 2 28) ∧
    klageVorVerjaehrung10 (argKalender .offen) ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = .ja ∧
    klageVorVerjaehrung10 (argKalender .offen) ⟨2028, 2, 29⟩ ⟨2033, 3, 1⟩ = .nein ∧
    verjaehrungsende10 (argKalender .offen) ⟨2026, 12, 8⟩ = .am (tagNr 2031 12 9) ∧
    verjaehrungsende10 (argKalender .offen) ⟨2026, 6, 15⟩ = .am (tagNr 2031 6 16) ∧
    verjaehrungsende10a (argKalender .offen) ⟨2026, 12, 8⟩ = .am (tagNr 2031 12 9) ∧
    verjaehrungsende10a (argKalender .offen) ⟨2026, 6, 15⟩ = .am (tagNr 2031 6 16) ∧
    verjaehrungsende10a (argKalender .offen) ⟨2028, 2, 29⟩ = .am (tagNr 2033 2 28) := by decide +kernel

/-- § 10 Abs 5 und § 10a Abs 2, Samstag: Eintragung am 14. 6. 2026 (die Rechnung hängt nicht am Wochentag der Eintragung), rechnerisches Ende am Samstag, 14. 6. 2031. Nach § 903 Satz 3 ABGB bleibt es der Samstag, nach Art 5 EuFrÜb ist es Montag, 16. 6. 2031; das Modell gibt dazwischen `offen`: Klage am Samstag `ja`, am Montag `offen`, am Dienstag `nein`. Ebenso der 29. 2. 2032 als Eintragungstag: rechnerisches Ende Samstag, 28. 2. 2037 (Klemmregel), `offen` bis Montag, 2. 3. 2037. -/
theorem verjaehrung10_samstag :
    fuenfJahreAbEintragungNach10 .abgb903 (argKalender .offen) ⟨2026, 6, 14⟩ = .am (tagNr 2031 6 14) ∧
    fuenfJahreAbEintragungNach10 .art5 (argKalender .offen) ⟨2026, 6, 14⟩ = .am (tagNr 2031 6 16) ∧
    verjaehrungsende10 (argKalender .offen) ⟨2026, 6, 14⟩ = .offen (tagNr 2031 6 14) (tagNr 2031 6 16) ∧
    klageVorVerjaehrung10 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 14⟩ = .ja ∧
    klageVorVerjaehrung10 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 16⟩ = .offen ∧
    klageVorVerjaehrung10 (argKalender .offen) ⟨2026, 6, 14⟩ ⟨2031, 6, 17⟩ = .nein ∧
    verjaehrungsende10a (argKalender .offen) ⟨2026, 6, 14⟩ = .offen (tagNr 2031 6 14) (tagNr 2031 6 16) ∧
    verjaehrungsende10 (argKalender .offen) ⟨2032, 2, 29⟩ = .offen (tagNr 2037 2 28) (tagNr 2037 3 2) ∧
    verjaehrungsende10a (argKalender .offen) ⟨2032, 2, 29⟩ = .offen (tagNr 2037 2 28) (tagNr 2037 3 2) := by decide +kernel

/-- § 10 Abs 5 und § 10a Abs 2 rechnen gleich (ausgewiesen: beide Definitionen haben denselben Rumpf). -/
theorem verjaehrung10a_wie_10 (k : Fristkalender) (eintragung : Datum) :
    verjaehrungsende10a k eintragung = verjaehrungsende10 k eintragung := rfl

/-- § 10 Abs 6: Erlassen sind 1 000 Euro; sind 999,99 Euro für die Gläubiger erforderlich, sind 999,99 Euro ohne Wirkung; sind 1 000 Euro oder mehr erforderlich, der ganze erlassene Betrag; steht der erforderliche Betrag nicht fest, `none`. -/
theorem verzicht10_beispiele :
    unwirksamerTeil10 100000 (some 99999) = some 99999 ∧ unwirksamerTeil10 100000 (some 100000) = some 100000 ∧
    unwirksamerTeil10 100000 (some 100001) = some 100000 ∧ unwirksamerTeil10 100000 (some 0) = some 0 ∧
    unwirksamerTeil10 100000 none = none := by decide

/-! ### § 10a -/

/-- § 10a Abs 1: Stammeinlage 10 000 Euro, Wert der Sacheinlage bei der Anmeldung 8 000 Euro: 2 000 Euro in Geld; Wert 9 999,99 Euro: ein Cent; Wert 10 000 Euro: nichts; Wert unbekannt: `none`. Maßgeblich ist der Wert am Tag der Anmeldung, nicht ein späterer. RS0126313: keine Differenzhaftung bei nomineller Kapitalerhöhung. -/
theorem differenzhaftung10a_beispiele :
    einlageInGeld10a 1000000 (fun _ => some 800000) ⟨2026, 3, 2⟩ = some 200000 ∧
    einlageInGeld10a 1000000 (fun _ => some 999999) ⟨2026, 3, 2⟩ = some 1 ∧
    einlageInGeld10a 1000000 (fun _ => some 1000000) ⟨2026, 3, 2⟩ = some 0 ∧
    einlageInGeld10a 1000000 (fun _ => none) ⟨2026, 3, 2⟩ = none ∧
    einlageInGeld10a 1000000 (fun d => if d = ⟨2026, 3, 2⟩ then some 700000 else some 1200000) ⟨2026, 3, 2⟩ = some 300000 ∧
    differenzhaftungAnwendbar10a .sacheinlageBeiDerGruendung = .besteht ∧
    differenzhaftungAnwendbar10a .nominelleKapitalerhoehung = .ausgeschlossen := by decide

/-- § 10a Abs 1 für alle Eingaben: Nur der Wert am Tag der Anmeldung zählt; zwei Bewertungen, die an diesem Tag übereinstimmen, ergeben denselben Betrag, wie immer sie an anderen Tagen lauten. -/
theorem differenzhaftung10a_nur_anmeldetag (stammeinlage : Nat) (wert wert' : Datum → Option Nat) (anmeldung : Datum)
    (h : wert anmeldung = wert' anmeldung) :
    einlageInGeld10a stammeinlage wert anmeldung = einlageInGeld10a stammeinlage wert' anmeldung := by
  simp [einlageInGeld10a, h]

/-! ### §§ 11 und 12 -/

/-- Ein Beispiel für die Sätze: eine vollständige Eintragung ohne Aufsichtsrat, ohne Gesellschafter mit Firmenbuchnummer und ohne Bestimmungen über die Zeitdauer. -/
def musterEintragung11 : Eintragung11 :=
  ⟨true, true, true, true, true, true, true, false, false, true, false, false, false, false, true, true⟩

/-- § 11 Satz 1 bis 3: Jede Angabe fehlt für sich; Firmenbuchnummer, Aufsichtsrat und Zeitdauer nur, wenn es sie gibt. -/
theorem eintragung11_beispiele :
    fehlendeAngaben11 musterEintragung11 = [] ∧
    fehlendeAngaben11 { musterEintragung11 with gesellschaftsvertragEingetragen := false } = [.gesellschaftsvertrag] ∧
    fehlendeAngaben11 { musterEintragung11 with firma := false } = [.firma] ∧
    fehlendeAngaben11 { musterEintragung11 with sitz := false } = [.sitz] ∧
    fehlendeAngaben11 { musterEintragung11 with geschaeftsanschrift := false } = [.geschaeftsanschrift] ∧
    fehlendeAngaben11 { musterEintragung11 with tagDesAbschlusses := false } = [.tagDesAbschlusses] ∧
    fehlendeAngaben11 { musterEintragung11 with stammkapital := false } = [.stammkapital] ∧
    fehlendeAngaben11 { musterEintragung11 with gesellschafter := false } = [.gesellschafter] ∧
    fehlendeAngaben11 { musterEintragung11 with gesellschafterMitFirmenbuchnummer := true } = [.firmenbuchnummer] ∧
    fehlendeAngaben11 { musterEintragung11 with gesellschafterMitFirmenbuchnummer := true, firmenbuchnummer := true } = [] ∧
    fehlendeAngaben11 { musterEintragung11 with stammeinlagenUndEinzahlungen := false } = [.stammeinlagenUndEinzahlungen] ∧
    fehlendeAngaben11 { musterEintragung11 with aufsichtsratBestellt := true } = [.aufsichtsrat] ∧
    fehlendeAngaben11 { musterEintragung11 with aufsichtsratBestellt := true, aufsichtsrat := true } = [] ∧
    fehlendeAngaben11 { musterEintragung11 with zeitdauerImVertrag := true } = [.zeitdauer] ∧
    fehlendeAngaben11 { musterEintragung11 with zeitdauerImVertrag := true, zeitdauer := true } = [] ∧
    fehlendeAngaben11 { musterEintragung11 with geschaeftsfuehrer := false } = [.geschaeftsfuehrer] ∧
    fehlendeAngaben11 { musterEintragung11 with vertretungsbefugnis := false } = [.vertretungsbefugnis] := by decide

/-- § 11 Satz 4: Eintragung am 31. 12. 2023 mit Gründungsprivilegierung: Pflicht; ab 1. 1. 2024 (§ 10b außer Kraft) `offen`; ohne Inanspruchnahme ‚nicht geregelt‘. RS0103900: Rechtspersönlichkeit mit der Eintragung. -/
theorem privilegierung11_beispiele :
    gruendungsprivilegierungEinzutragen11 ⟨2023, 12, 31⟩ true = .besteht ∧
    gruendungsprivilegierungEinzutragen11 ⟨2024, 1, 1⟩ true = .offen ∧
    gruendungsprivilegierungEinzutragen11 ⟨2026, 12, 19⟩ true = .offen ∧
    gruendungsprivilegierungEinzutragen11 ⟨2023, 12, 31⟩ false = .nichtGeregelt ∧
    gruendungsprivilegierungEinzutragen11 ⟨2026, 12, 19⟩ false = .nichtGeregelt ∧
    rechtspersoenlichkeit11 true = .besteht ∧ rechtspersoenlichkeit11 false = .nichtGeregelt := by decide

/-- § 12: Veröffentlichung nach § 10 UGB, nicht im Amtsblatt zur Wiener Zeitung; die Bestimmungen nach Z 1 und Z 2 nur, wenn der Vertrag welche enthält. -/
theorem veroeffentlichung12_beispiele :
    veroeffentlichung12 .nachParagraph10UGB = .besteht ∧ veroeffentlichung12 .amtsblattZurWienerZeitung = .ausgeschlossen ∧
    fehlendeBestimmungen12 ⟨true, false, true, false⟩ = [.artDerBekanntmachungen, .bestimmungenNachParagraph6Abs4] ∧
    fehlendeBestimmungen12 ⟨true, true, true, true⟩ = [] ∧ fehlendeBestimmungen12 ⟨false, false, false, false⟩ = [] ∧
    fehlendeBestimmungen12 ⟨true, false, false, false⟩ = [.artDerBekanntmachungen] ∧
    fehlendeBestimmungen12 ⟨false, false, true, false⟩ = [.bestimmungenNachParagraph6Abs4] := by decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG), beide Grenztage. -/
example :
    fuenfJahreAbEintragungNach10 .abgb903 (argKalender .offen) ⟨2015, 4, 1⟩ = .am (tagNr 2020 5 11) := by decide +kernel

end AustrianLawLean.GmbHG.Anmeldung9
