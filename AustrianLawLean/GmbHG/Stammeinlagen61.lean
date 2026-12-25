import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Haftung25
import AustrianLawLean.GmbHG.Kapitalerhoehung52
import AustrianLawLean.GmbHG.Kapitalherabsetzung54
import AustrianLawLean.Faelle.Kommanditgesellschaft

/-!
# Rechtsfähigkeit, Haftung und Stammeinlagen (§§ 61, 63 bis 65 GmbHG)

Das Modul erfasst die Rechtsverhältnisse der Gesellschaft und die Einzahlung der Stammeinlagen: die eigenen Rechte und Pflichten der eingetragenen Gesellschaft und die Haftung nur des Gesellschaftsvermögens mit dem Durchgriff der Rechtsprechung (§ 61), die Pflicht zur Einzahlung in voller Höhe nach Vertrag und Beschlüssen, das Verhältnis der Einzahlungen, das Verbot von Erlass, Stundung und Aufrechnung durch den Gesellschafter, das fehlende Zurückbehaltungsrecht, die befreiende Wirkung von Sachleistungen nur nach dem Gesellschaftsvertrag und die Wirkungslosigkeit von Vorbehalten (§ 63), die Anmeldung und Veröffentlichung jeder Einforderung mit der Haftung der Geschäftsführer und ihrer Verjährung (§ 64) sowie Verzugszinsen, Konventionalstrafen und die Form der Aufforderung (§ 65). Fristen und Termine rechnen über `Grundlagen.Fristende` mit offenem Rahmen (`Kapitalherabsetzung54.rahmenOffen54`, `Haftung25.fuenfJahreAb25`), Tage sind `ZPO.UebergangRegel.KalenderTag`. Das Verhältnis der Einzahlungen rechnet `Kapitalerhoehung52.imVerhaeltnis52`. Der Ausschluss säumiger Gesellschafter und die Haftung der Vormänner und Mitgesellschafter (§§ 66 bis 71) stehen in `GmbHG.Kaduzierung66`, das dieses Modul importiert.

Fassung: RIS, geltende Fassung vom 19. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 61 (`NOR40070217`), § 63 (`NOR12023062`), § 64 (`NOR12023063`), § 65 (`NOR12023064`).

Zitate:
* **§ 61 GmbHG:**
  * § 61 Abs 1: „Die Gesellschaft mit beschränkter Haftung als solche hat selbständig ihre Rechte und Pflichten; sie kann Eigentum und andere dingliche Rechte an Grundstücken erwerben, vor Gericht klagen und geklagt werden.“
  * § 61 Abs 2: „Für die Verbindlichkeiten der Gesellschaft haftet ihren Gläubigern nur das Gesellschaftsvermögen.“
* **§ 63 GmbHG:**
  * § 63 Abs 1: „Jeder Gesellschafter ist verpflichtet, die von ihm übernommene Stammeinlage in voller Höhe nach Maßgabe des Gesellschaftsvertrages und der von den Gesellschaftern gültig gefaßten Beschlüsse einzuzahlen.“
  * § 63 Abs 2: „Soweit durch den Gesellschaftsvertrag oder durch einen gültig gefaßten Abänderungsbeschluß nichts anderes bestimmt ist, sind die Einzahlungen auf die Stammeinlagen von sämtlichen Gesellschaftern nach Verhältnis ihrer in Barem zu leistenden Stammeinlagen zu machen.“
  * § 63 Abs 3 Satz 1: „Die Erfüllung dieser Zahlungspflicht kann einzelnen Gesellschaftern weder erlassen noch gestundet werden.“
  * § 63 Abs 3 Satz 2: „Durch Kompensation mit einer Forderung an die Gesellschaft kann ihr nicht genügt werden.“
  * § 63 Abs 4: „Ebensowenig findet an dem Gegenstande einer nicht in Geld zu leistenden Einlage wegen Forderungen, die sich nicht auf den Gegenstand beziehen, ein Zurückbehaltungsrecht statt.“
  * § 63 Abs 5: „Eine Leistung auf die Stammeinlage, die nicht in barem Gelde besteht, oder die durch Aufrechnung einer für die Überlassung von Vermögensgegenständen zu gewährenden Vergütung bewirkt wird, befreit den Gesellschafter von seiner Verpflichtung zur Zahlung der Stammeinlage nur insoweit, als sie in Ausführung einer im Gesellschaftsvertrage getroffenen Vereinbarung geschieht.“
  * § 63 Abs 6: „Vorbehalte und Einschränkungen bei der Übernahme oder Zahlung von Stammeinlagen sind wirkungslos.“
* **§ 64 GmbHG:**
  * § 64 Abs 1: „Jede Einforderung weiterer Einzahlungen nicht voll eingezahlter Stammeinlagen ist unter Angabe des eingeforderten Betrages von sämtlichen Geschäftsführern zum Firmenbuch anzumelden und vom Handelsgerichte zu veröffentlichen.“
  * § 64 Abs 2 Satz 1: „Für einen durch Unterlassung der Anmeldung oder durch falsche Angaben verursachten Schaden haften die Geschäftsführer dem dadurch Beschädigten persönlich zur ungeteilten Hand.“
  * § 64 Abs 2 Satz 2: „Diese Ersatzansprüche verjähren in fünf Jahren von dem Tage, an dem die beschädigte Partei von der Einforderung Kenntnis erhalten hat.“
* **§ 65 GmbHG:**
  * § 65 Abs 1 Satz 1: „Ein Gesellschafter, der die auf die Stammeinlage geforderten Einzahlungen nicht rechtzeitig leistet, ist unbeschadet einer weiteren Ersatzpflicht zur Zahlung von Verzugszinsen verpflichtet.“
  * § 65 Abs 1 Satz 2: „Im Gesellschaftsvertrage können für den Fall des Verzuges Konventionalstrafen festgesetzt werden.“
  * § 65 Abs 2: „Enthält der Gesellschaftsvertrag keine besonderen Vorschriften darüber, wie die Aufforderung zur Einzahlung zu geschehen hat, so genügt es, wenn die Aufforderung durch ein mit der Geschäftsführung betrautes Organ mittels rekommandierten Schreibens erfolgt ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text: § 61 (21 Treffer), § 63 (29 Treffer), § 64 (3 Treffer), § 65 (2 Treffer). Bei § 61 und § 63 sind nur die ersten zehn Treffer gelesen, bei § 64 und § 65 alle. RS0060084 steht unter § 63 und § 65 und ist nur einmal aufgeführt. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 61, OGH **RS0026106** (`ECLI:AT:OGH0002:1988:RS0026106`, 5Ob626/88; 4Ob27/99w; 2Ob264/00p; 9Ob64/03g; 1Ob19/04g; 4Ob123/06b; 6Ob190/08x; 6Ob100/12t; 6Ob17/13p; 7Ob26/13v; 6Ob169/16w; 6Ob215/16k; 8ObA50/20s; 6Ob49/22g; 6Ob65/24p; 6Ob146/24z; 2025-04-30): »Auch der Gesellschafter einer GmbH unterliegt der Treuepflicht, und zwar nicht nur der Gesellschaft, sondern auch den Mitgesellschaftern gegenüber. Sie orientiert sich an den Grundsätzen von Treu und Glauben sowie des redlichen Verkehrs und am Gebot der guten Sitten.« Einordnung: Treuepflicht der Gesellschafter; betrifft weder die Rechtsfähigkeit noch die Haftung des § 61, nicht modelliert.
* § 61, OGH **RS0060175** (`ECLI:AT:OGH0002:1988:RS0060175`, 5Ob626/88; 5Ob576/88; 6Ob37/08x; 2Ob209/10i; 6Ob60/12k; 6Ob106/12z; 6Ob100/12t; 6Ob17/13p; 6Ob215/16k; 6Ob41/18z; 6Ob90/19g; 6Ob105/19p; 8ObA50/20s; 6Ob155/20t; 6Ob49/22g; 6Ob192/21k; 6Ob64/24s; 6Ob65/24p; 6Ob146/24z; 2025-04-30): »Die Treuepflicht des Gesellschafters einer GmbH gebietet eine angemessene Berücksichtigung der berechtigten Interessen der Mitgesellschafter auch bei Ausübung des Stimmrechts in der Generalversammlung.« Einordnung: Treuepflicht bei der Stimmabgabe; nicht modelliert.
* § 61, OGH **RS0059495** (`ECLI:AT:OGH0002:1936:RS0059495`, 1Ob255/36; 4Ob64/66; 8Ob139/98v; 8Ob281/98a; 8Ob280/98d; 6Ob62/23w; 2024-01-17): »Durch die Eröffnung des Konkurses über das Vermögen eines zum Geschäftsführer bestellten Gesellschafters einer GmbH wird dessen Geschäftsführerbefugnis nicht berührt; die Ausübung seines Stimmrechtes geht jedoch auf den Konkursmasseverwalter über.« Einordnung: Konkurs eines Gesellschafters (Stimmrecht, Geschäftsführung); nicht modelliert.
* § 61, OGH **RS0009169** (`ECLI:AT:OGH0002:1983:RS0009169`, 5Ob714/81; 4Ob2040/96w; 7Ob20/23a; 2023-05-24): »Verletzen Gesellschafter, Geschäftsführer und Prokuristen einer Gesellschaft mbH ein mit dieser Gesellschaft vereinbartes Konkurrenzverbot (hier: Verbot des Vertriebes von Kfz konkurrierender Marken), so muss sich auf Grund ergänzender Vertragsauslegung die Gesellschaft mbH diese Verstöße gegen das vereinbarte Konkurrenzverbot zurechnen lassen, zumal es die Gesellschaft mbH in der Hand hatte, das vertragswidrige Verhalten zu verhindern.« Einordnung: Zurechnung bei einem Konkurrenzverbot (Vertragsauslegung); nicht modelliert.
* § 61, OGH **RS0049150** (`ECLI:AT:OGH0002:1977:RS0049150`, 6Ob575/77; 4Ob531/78; 9ObA92/02y; 1Ob207/09m; 2Ob238/09b; 1Ob242/22b; 2023-01-27): »Hat die Gesellschaft keine zur Vertretung befugten Organe, kann der Gläubiger, wenn nötig, für die Prozessführung nach § 8 ZPO für sie einen Kurator bestellen lassen; eine Vertretung der Gesellschaft durch einen Gesellschafter kommt nicht in Betracht.« Einordnung: Vertretung der Gesellschaft, die nach § 61 Abs 1 geklagt werden kann, durch einen Kurator; Prozessrecht, nicht modelliert.
* § 61, OGH **RS0059354** (`ECLI:AT:OGH0002:1977:RS0059354`, 6Ob575/77; 5Ob526/79; 2Ob596/79; 5Ob521/84; 3Ob549/86; 7Ob539/90; 1Ob617/91; 6Ob1039/95; 3Ob217/11z; 9ObA53/15g; 11Os56/22b; 2022-11-15): »Die Parteien des Geschäftsführungsvertrages sind die Gesellschaft und der Geschäftsführer, nicht der Gesellschafter und der Geschäftsführer.« Einordnung: Folge der eigenen Rechte und Pflichten der Gesellschaft (§ 61 Abs 1) für den Geschäftsführungsvertrag; Quelle, nicht modelliert.
* § 61, OGH **RS0059726** (`ECLI:AT:OGH0002:1972:RS0059726`, 7Ob64/72; Okt34/74; 3Ob666/82; 1Ob553/94; 9ObA416/97k; 8Ob90/98p; 8Ob202/98h; 4Ob232/12i; 6Ob43/13m; 6Ob14/18d; 6Ob32/20d; 2020-09-15): »Weder ein Gesellschafter oder Geschäftsführer einer GmbH noch ein Kommanditist ist Kaufmann.« Einordnung: Kaufmannseigenschaft; nicht modelliert.
* § 61, OGH **RS0115008** (`ECLI:AT:OGH0002:2001:RS0115008`, 8ObA98/00w; 2Ob308/02m; 6Ob113/17m; 2017-08-29): »Ein Haftungsdurchgriff im (faktischen) Konzern auf die Muttergesellschaft kommt nicht bereits dann in Betracht, wenn die Muttergesellschaft von ihrem pflichtgebundenen Leitungsrecht und Weisungsrecht Gebrauch macht, sondern nur dann, wenn diese bei der Einflussnahme auf die Tochtergesellschaft die Sorgfaltspflichten bei der Verwaltung fremden Vermögens verletzt hat.« Einordnung: Notwendige Bedingung des Durchgriffs auf die Muttergesellschaft; geht über den Wortlaut des § 61 Abs 2 hinaus (siehe Spannungen, `haftetGlaeubigern61`).
* § 61, OGH **RS0009107** (`ECLI:AT:OGH0002:1991:RS0009107`, 1Ob617/91; 1Ob562/92; 10Ob214/99i; 8ObA98/00w; 6Ob313/03b; 4Ob193/14g; 6Ob2/15k; 2015-01-29): »Unter Durchgriffshaftung wird die private Zusatzhaftung von Verbandsmitgliedern für Schulden der Verbandsperson verstanden. Aus Anlaß der Haftungserstreckung wird der mit der selbständigen Rechtsperson verbunden Schutzschild der Haftungsbeschränkung zur Seite geschoben, so daß Gesellschaftsgläubiger zusätzlich die Mitglieder der Gesellschaft persönlich mit ihrem Privatvermögen in Anspruch nehmen können; der Rechtsgrund der betriebenen Forderung bleibt demnach gleich, nur die Haftung wird erstreckt, es geht somit um die Frage, wem seine Schuld zuzuordnen sei.« Einordnung: Begriff der Durchgriffshaftung; die Voraussetzungen nennt der Rechtssatz nicht, das Modell führt den Durchgriffstatbestand als Wertung (`haftetGlaeubigern61`, siehe Spannungen).
* § 61, OGH **RS0059862** (`ECLI:AT:OGH0002:1983:RS0059862`, 5Ob679/82; 3Ob40/03h; 2Ob67/08d; 5Ob248/11y; 2012-01-17): »Die GmbH unterliegt als Handelsgesellschaft den für Kaufleute geltenden Bestimmungen. Ihre Geschäfte sind stets Handelsgeschäfte.« Einordnung: Handelsrecht; nicht modelliert.
* § 63, OGH **RS0059883** (`ECLI:AT:OGH0002:1992:RS0059883`, 4Ob550/92; 6Ob180/25a; 2026-06-30): »Zwischen dem Geschäftsanteil als Summe der Anteilsrechte eines Gesellschafters und der Stammeinlage, die einerseits ein bestimmter Bruchteil des Stammkapitals, also eine rein rechnerische Größe, andererseits die diesem Bruchteil entsprechende Vermögensleistung des Gesellschafters ist, muß streng unterschieden werden. Der Wert des Geschäftsanteils bestimmt sich daher nicht nach der Summe der Stammeinlage, sondern nach dem bei einer Übertragung bzw einem exekutiven Verkauf erzielbaren Preis.« Einordnung: Unterscheidung von Geschäftsanteil und Stammeinlage; im Modell ist die Stammeinlage ein Betrag in Cent, der Wert des Geschäftsanteils kommt nicht vor (der Verkaufspreis des § 68 ist Eingabe in `GmbHG.Kaduzierung66`).
* § 63, OGH **RS0060134** (`ECLI:AT:OGH0002:1991:RS0060134`, 6Ob12/91; 6Ob19/01i; 6Ob4/08v; 2Ob166/08p; 6Ob265/11f; 6Ob61/14k; 6Ob142/17a; 6Ob118/20a; 6Ob92/25k; 2025-07-03): »Als Vermögen können sowohl Ansprüche gegen frühere Gesellschafter, Geschäftsführer oder Liquidatoren als auch gegen andere Dritte angesehen werden. Dazu gehören aber nach Auffassung des erkennenden Senates auch Gewährleistungsansprüche der Gesellschaft als Bestellerin (Geldanspruch auf Preisminderung für Sachmängel, Ersatz der Verbesserungskosten und andere) und Geldansprüche auf Schadenersatz. Ebenso können noch offene Haftrücklässe und Bankgarantien Vermögen sein.« Einordnung: Vermögen der Gesellschaft (Löschung, Nachtragsliquidation); nicht modelliert.
* § 63, OGH **RS0059967** (`ECLI:AT:OGH0002:1967:RS0059967`, 8Ob330/67 (8Ob331/67); 5Ob337/68; 7Ob237/72; 1Ob752/77; 1Ob612/80; 7Ob564/81 (7Ob565/81); 7Ob760/81; 1Ob515/83; 1Ob676/84 (1Ob677/84); 4Ob540/89 (4Ob1517/89; 4Ob1518/89); 7Ob539/93; 6Ob563/94; 7Ob614/93; 8Ob64/98i; 9Ob138/00k; 6Ob19/01i; 6Ob128/17t; 6Ob136/23b; 2024-04-26): »Nur dem Gesellschafter ist die einseitige Aufrechnung verboten; die Gesellschaft selbst kann aber unter gewissen Voraussetzungen sowohl einseitig aufrechnen als auch einen Aufrechnungsvertrag schließen. Dabei muß die Forderung des Gesellschafters unbestritten sein und die Gesellschaft eine vollwertige Leistung erhalten. Die Vollwertigkeit fehlt insbesondere, wenn die Gesellschaft überschuldet oder zahlungsunfähig ist. Hiefür ist die wirkliche Sachlage maßgebend und nicht die Auffassung der Beteiligten. Entscheidend ist der Zeitpunkt des Abschlusses der Aufrechnungsvereinbarung, nicht jener der Verbuchung der Aufrechnung bei der GmbH.« Einordnung: Schränkt das Aufrechnungsverbot des § 63 Abs 3 Satz 2 auf den Gesellschafter ein und nennt die Voraussetzungen der Aufrechnung durch die Gesellschaft (siehe Spannungen, `aufrechnungGenuegt63`).
* § 63, OGH **RS0134249** (`ECLI:AT:OGH0002:2023:RS0134249`, 6Ob31/22k; 2023-01-25): »Ausnahmsweise haftet auch der Treugeber für die vom Treuhänder übernommene Einlagepflicht, wenn die Zwischenschaltung eines Treuhänders offenkundig Umgehungs- bzw Missbrauchszwecken dient. Dies ist regelmäßig dann anzunehmen, wenn der Treuhänder nur deshalb eingeschaltet wurde, um eine diesbezügliche Haftung des Treugebers zu vermeiden und der Treuhänder von vornherein nicht über die erforderlichen wirtschaftlichen Mittel verfügt, seiner Verpflichtung zur Leistung der Stammeinlage nachzukommen.« Einordnung: Haftung des Treugebers für die Einlagepflicht; nicht modelliert.
* § 63, OGH **RS0130869** (`ECLI:AT:OGH0002:2016:RS0130869`, 6Ob72/16f; 6Ob84/17x; 6Ob114/17h; 6Ob206/17p; 6Ob128/17t; 6Ob180/18s; 2018-11-21): »Ebenso wie die ursprüngliche Aufbringung der Stammeinlage nicht durch Aufrechnung erfolgen kann, ist auch eine Aufrechnung gegen Ansprüche aus der verbotenen Rückgewähr von Einlagen nicht zulässig. Der Zweck des § 83 GmbHG liegt eindeutig darin, der Gesellschaft das ihr entzogene Kapital alsbald wieder zu verschaffen.« Einordnung: Überträgt das Aufrechnungsverbot auf Ansprüche nach § 83; bestätigt für die Stammeinlage den Wortlaut des § 63 Abs 3 Satz 2 (Quelle); § 83 ist nicht modelliert.
* § 63, OGH **RS0114160** (`ECLI:AT:OGH0002:2000:RS0114160`, 6Ob132/00f; 8Ob24/01i; 6Ob81/02h; 6Ob196/03x; 6Ob219/03d; 6Ob162/09f; 9Ob68/13k; 6Ob165/16g; 2017-07-07): »Unter dem Begriff "verdeckte (verschleierte) Sacheinlage" werden Bareinlagen verstanden, die mit einem Rechtsgeschäft zwischen der Kapitalgesellschaft und dem einlegenden Gesellschafter in zeitlicher und sachlicher Hinsicht derart gekoppelt sind, dass - unter Umgehung der Sachgründungsvorschriften - wirtschaftlich der Erfolg einer Sacheinlage erreicht wird, etwa weil die Barmittel umgehend als Entgelt für eine Leistung des Gesellschafters an diesen zurückfließen. Dies hat zur Folge, dass die außerhalb des Gesellschaftsvertrages (und ohne Einhaltung der Sacheinlagevorschriften) getroffene Sacheinlagevereinbarung der Gesellschaft gegenüber unwirksam ist und der Gesellschafter nicht von seiner (Bar-)Einlagepflicht befreit wird. Er haftet daher weiter für die Erfüllung seiner Bareinlageverpflichtung. Er muss auch noch nach Jahren damit rechnen, im Fall eines Konkurses der GmbH zur Erfüllung der übernommenen Bareinzahlung herangezogen zu werden.« Einordnung: Eine Barzahlung, die als verdeckte Sacheinlage zurückfließt, befreit nicht; geht über den Wortlaut des § 63 Abs 5 hinaus (siehe Spannungen, `befreit63`).
* § 63, OLG **RG0000056** (`ECLI:AT:OLG0639:2008:RG0000056`, 4R60/08p; 2008-05-15): »Die nachträgliche Änderung der Bareinlage in eine Sacheinlage im Wege einer Satzungsänderung ist zulässig, wenn - mangels Erfordernis einer Gründungsprüfung - die Sacheinlage der Werthaltigkeitsprüfung des Firmenbuchgerichtes standhält.« Einordnung: Rechtssatz eines Oberlandesgerichts (zweite Instanz) zur nachträglichen Umwandlung einer Bareinlage durch Satzungsänderung; nicht modelliert (die befreiende Wirkung nach einer Vereinbarung im Gesellschaftsvertrag rechnet `befreit63`).
* §§ 63 und 65, OGH **RS0060084** (`ECLI:AT:OGH0002:1967:RS0060084`, 8Ob330/67 (8Ob331/67); 1Ob752/77; 6Ob563/94; 6Ob187/02x; 2003-04-24): »Vorzeitige Einzahlungen eines Gesellschafters auf seine Stammeinlage - vor der Einforderung durch die Generalversammlung - sind wirksam.« Einordnung: Eine Einzahlung vor der Einforderung zählt (`faelligerBetrag63`, `zahlungRechtzeitig65`); über den Wortlaut hinaus, der zur vorzeitigen Zahlung schweigt. Der zweite Satz (Zinsen, § 82 Abs 3) ist nicht modelliert.
* § 63, OGH **RS0116117** (`ECLI:AT:OGH0002:2002:RS0116117`, 1Ob258/01z; 2002-01-29): »Zahlt ein Gesellschafter, der zugleich Geschäftsführer ist, seine noch offene Stammeinlage in bar auf ein Bankkonto der Gesellschaft mit beschränkter Haftung ein, so liegt darin eine unmittelbare Zahlung des Gesellschafters.« Einordnung: Die Einzahlung auf ein Konto der Gesellschaft ist eine Barzahlung (`Leistungsart63.barGeld`); Quelle.
* § 63, OGH **RS0059999** (`ECLI:AT:OGH0002:1989:RS0059999`, 4Ob555/89; 6Ob61/98h; 1Ob258/01z; 2002-01-29): »Leistung der ausstehenden Stammeinlage durch Zahlung von Geschäftsschulden ohne ausdrückliche Widmung.« Einordnung: Nur ein Stichwort ohne Rechtsfolge; nicht modelliert.
* § 64, OGH **RS0060022** (`ECLI:AT:OGH0002:1978:RS0060022`, 1Ob752/77; 10Ob514/95; 6Ob519/96; 8Ob64/98i; 8Ob260/02x; 6Ob187/02x; 2003-04-24): »Die Bestimmung des § 64 Abs 1 GmbHG stellt lediglich eine Ordnungsvorschrift dar, deren Verletzung eine Schadenersatzpflicht der Geschäftsführer zur Folge haben kann (§ 64 Abs 2 GmbHG), wobei jedoch Einzahlungen auf das Stammkapital, die unter Außerachtlassung der Verfahrensbestimmung des § 64 Abs 1 GmbHG geleistet wurden, dennoch schuldbefreiend wirken.« Einordnung: Die Anmeldung ist keine Voraussetzung der Einzahlungspflicht; `faelligerBetrag63` liest sie nicht, `anmeldungDerEinforderung64` ist eine Tatfrage ohne Folge außer der Haftung (`haftung64`).
* § 64, OGH **RS0060069** (`ECLI:AT:OGH0002:1990:RS0060069`, 1Ob563/90; 1Ob2085/96s; 8Ob277/00v; 2000-12-21): »Im Konkurs über das Vermögen der GmbH ist der Masseverwalter zur Einforderung von Einzahlungen auf die Stammeinlagen berechtigt.« Einordnung: Insolvenzrecht; nicht modelliert.
* § 64, OGH **RS0087648** (`ECLI:AT:OGH0002:1995:RS0087648`, 10Ob514/95; 6Ob519/96; 1996-05-08): »Da der gutgläubige Erwerb eines exekutiven Pfandrechtes nicht möglich ist, kann ein Gesellschaftsgläubiger nicht im Vertrauen auf die Noch-Richtigkeit der Eintragung im Firmenbuch die vermeintlich ausständige, in Wahrheit aber voll aufgebrachte Stammeinlage pfänden und daher vom betreffenden Gesellschafter nicht ein zweites Mal die Zahlung der bereits geleisteten Stammeinlage verlangen.« Einordnung: Exekutionsrecht; im Modell ist nach voller Einzahlung nichts mehr offen (`offenerBetrag63`), die Pfändung ist nicht modelliert.
* § 65, OGH **RS0060064** (`ECLI:AT:OGH0002:1977:RS0060064`, 1Ob690/77; 1Ob612/80; 1980-07-09): »Wenn im Gesellschaftsvertrag kein Termin für die Einzahlung der Stammeinlagen vorgesehen ist, ist es Aufgabe der Generalversammlung, über die Einforderung von Einzahlungen auf die Stammeinlagen Beschluß zu fassen. Wenn es der Gesellschaftsvertrag nicht anders vorsah, war es dann Aufgabe der Geschäftsführerin, die Aufforderung zur Einzahlung an die Gesellschafter durchzuführen.« Einordnung: Wer einfordert und wer auffordert; die Einforderung ist Eingabe von `verzugszinsen65`, die Aufforderung durch die Geschäftsführung rechnet `aufforderungGenuegt65`.

## Spannungen

### Gesellschafter haften im Durchgriff über das Gesellschaftsvermögen hinaus
**Art:** Einschränkung

**Wortlaut:** § 61 Abs 2 GmbHG: „Für die Verbindlichkeiten der Gesellschaft haftet ihren Gläubigern nur das Gesellschaftsvermögen.“ (`NOR40070217`)

**Rechtsprechung:** OGH RS0009107, Entscheidungen von 1991 bis 2015: »so daß Gesellschaftsgläubiger zusätzlich die Mitglieder der Gesellschaft persönlich mit ihrem Privatvermögen in Anspruch nehmen können«; OGH RS0115008, Entscheidungen von 2001 bis 2017: »sondern nur dann, wenn diese bei der Einflussnahme auf die Tochtergesellschaft die Sorgfaltspflichten bei der Verwaltung fremden Vermögens verletzt hat.«

**Modell:** `haftetGlaeubigern61` rechnet beide Sichten: Nach dem Wortlaut ist die Haftung eines Gesellschafters ausgeschlossen, nach der Rechtsprechung entscheidet die Wertung des Durchgriffstatbestands, bei der Muttergesellschaft zusätzlich die verletzte Sorgfaltspflicht als notwendige Bedingung. `durchgriff61_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Die Gesellschaft kann gegen die Einlageforderung aufrechnen
**Art:** Einschränkung

**Wortlaut:** § 63 Abs 3 Satz 2 GmbHG: „Durch Kompensation mit einer Forderung an die Gesellschaft kann ihr nicht genügt werden.“ (`NOR12023062`)

**Rechtsprechung:** OGH RS0059967, Entscheidungen von 1967 bis 2024: »Nur dem Gesellschafter ist die einseitige Aufrechnung verboten; die Gesellschaft selbst kann aber unter gewissen Voraussetzungen sowohl einseitig aufrechnen als auch einen Aufrechnungsvertrag schließen.«

**Modell:** `aufrechnungGenuegt63` rechnet beide Sichten: Nach dem Wortlaut genügt keine Aufrechnung, nach dem Rechtssatz genügt die Aufrechnung durch die Gesellschaft oder der Aufrechnungsvertrag, wenn die Forderung unbestritten und die Leistung vollwertig ist. `aufrechnung63_wortlaut_und_rechtsprechung` zeigt den Unterschied.

### Eine verdeckte Sacheinlage befreit nicht von der Bareinlagepflicht
**Art:** Ergänzung

**Wortlaut:** § 63 Abs 5 GmbHG: „Eine Leistung auf die Stammeinlage, die nicht in barem Gelde besteht, oder die durch Aufrechnung einer für die Überlassung von Vermögensgegenständen zu gewährenden Vergütung bewirkt wird, befreit den Gesellschafter von seiner Verpflichtung zur Zahlung der Stammeinlage nur insoweit, als sie in Ausführung einer im Gesellschaftsvertrage getroffenen Vereinbarung geschieht.“ (`NOR12023062`)

**Rechtsprechung:** OGH RS0114160, Entscheidungen von 2000 bis 2017: »Dies hat zur Folge, dass die außerhalb des Gesellschaftsvertrages (und ohne Einhaltung der Sacheinlagevorschriften) getroffene Sacheinlagevereinbarung der Gesellschaft gegenüber unwirksam ist und der Gesellschafter nicht von seiner (Bar-)Einlagepflicht befreit wird.«

**Modell:** `befreit63` rechnet beide Sichten: Nach dem Wortlaut befreit eine Barzahlung, nach dem Rechtssatz nicht, wenn sie eine verdeckte Sacheinlage ist (Wertung). `verdeckt63_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚einzelnen Gesellschaftern‘ (§ 63 Abs 3 Satz 1):** Ob auch ein Erlass oder eine Stundung für alle Gesellschafter gemeint ist, sagt der Satz nicht. Das Modell liest ‚einzelnen‘ als ‚nicht allen‘ (Lesart): Für alle ‚nicht geregelt‘ (`erlassOderStundung63`); ein Erlass an alle ist dann eine Befreiung von der Volleinzahlung, die § 54 Abs 2 als Herabsetzung erfasst und § 54 Abs 1 an Beschluss und Aufgebot bindet (`erlass63_und_54`).
* **Einforderung über dem Verhältnis (§ 63 Abs 2):** Für den Teil über dem Verhältnis der Bareinlagen sagt Abs 2 nicht, ob er geschuldet ist; das Modell gibt dort ‚nicht geregelt‘ (`einforderungImVerhaeltnis63`).
* **Rahmen des Zahlungstermins (§ 65 Abs 1 Satz 1) und der Verjährung (§ 64 Abs 2 Satz 2):** Ob ein Termin oder Fristende am Samstag bleibt (§ 903 Satz 3 ABGB, `Regel.abgb903`) oder auf den Montag rückt (Art 5 EuFrÜb, `Regel.art5`), sagt der Text nicht; `zahlungRechtzeitig65` und `klageRechtzeitig64` geben dazwischen `offen` (`termin65_samstag`, `verjaehrung64_samstag`). Sonntage und Feiertage verschieben in beiden Rahmen (`termin65_feiertag`, `verjaehrung64_feiertag`).
* **Verschulden (§ 64 Abs 2 Satz 1):** Der Satz nennt kein Verschulden; `haftung64` verlangt nur den verursachten Schaden (Wertung). Ob § 1295 ABGB ein Verschulden fordert, ist nicht modelliert.
* **‚genügt es‘ (§ 65 Abs 2):** Die Aufforderung durch die Geschäftsführung per rekommandiertem Schreiben genügt; eine andere Form schließt der Satz nicht aus (`aufforderungGenuegt65` gibt ‚nicht geregelt‘).
* **‚als solche‘ (§ 61 Abs 1):** Ab wann die Gesellschaft ‚als solche‘ besteht, sagt § 61 nicht; das Modell knüpft an die Eintragung (Annahme nach `Anmeldung9.rechtspersoenlichkeit11`, OGH RS0103900).

## Befunde

Das Modul `Stammeinlagen61` bildet §§ 61 und 63 bis 65 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Rechtsfähigkeit wie `Anmeldung9` (`faehigkeit61_wie_11`):** Für alle Eingaben gibt § 61 Abs 1 im Modell dasselbe wie `Anmeldung9.rechtspersoenlichkeit11` (RS0103900): mit der Eintragung `besteht`, davor ‚nicht geregelt‘.
* **Haftung nur des Gesellschaftsvermögens (`durchgriff61_wortlaut_und_rechtsprechung`, `haftung61_wie_kommanditgesellschaft`):** Nach dem Wortlaut haftet ein Gesellschafter den Gläubigern nie, wie `Faelle.Kommanditgesellschaft` mit einem Zugriff von null rechnet; nach der Rechtsprechung haftet er bei einem Durchgriffstatbestand, die Muttergesellschaft nur bei verletzter Sorgfaltspflicht (Abweichung zu `Faelle.Kommanditgesellschaft`, das den Durchgriff nicht kennt).
* **Offene Einlage wie `Faelle.Kommanditgesellschaft` (`offen63_wie_kommanditgesellschaft`, `offen63_abweichung_kommanditgesellschaft`):** Für jede Bareinlage ohne Sachanteil mit einer Einzahlung bis zur Stammeinlage ist der offene Betrag des § 63 Abs 1 gleich `Kommanditgesellschaft.offeneEinlage`. Abweichungen: Eine bewirkte Sacheinlage zählt dort als offen, hier als befreiende Leistung; eine Einzahlung über der Stammeinlage gibt dort 0, hier `none`.
* **Verhältnis der Einzahlungen (`verhaeltnis63_grenze`):** Bareinlagen 6 000 und 4 000 Euro, eingefordert 5 000 Euro: Bis 2 000 Euro ist der Gesellschafter mit 4 000 Euro nach Abs 2 verpflichtet, für einen Cent mehr regelt Abs 2 nichts; die Rechnung ist `Kapitalerhoehung52.imVerhaeltnis52`.
* **Kein Erlass an einzelne (`erlass63_beispiele`, `erlass63_und_54`):** Erlass oder Stundung für zwei von drei Gesellschaftern ist ausgeschlossen; für alle regelt Abs 3 nichts, und § 54 Abs 2 zählt die Befreiung als Herabsetzung, die ohne Beschluss ausgeschlossen ist (`Kapitalherabsetzung54.herabsetzungMoeglich54`); die Stundung nach der Rechtsprechung zu § 54 (RS0060575).
* **Anmeldung der Einforderung wie § 55 und § 9 (`anmeldung64_wie_55`, `anmeldung64_wie_9`):** Für alle Zahlen ist die Anmeldung mit Betragsangabe genau dann durch sämtliche Geschäftsführer erfolgt, wenn `Kapitalherabsetzung54.anmeldungDurchSaemtliche55` es bejaht, und nicht durch sämtliche genau dann, wenn `Anmeldung9.eintragungAufGrundDerAnmeldung9` ausschließt. Anders als § 9 Abs 1 nennt § 64 Abs 1 keine Folge (Ordnungsvorschrift, RS0060022).
* **Verjährung wie § 25 Abs 6 (`verjaehrung64_wie_25`, `verjaehrung64_feiertag`, `verjaehrung64_samstag`):** Für alle Tage rechnet die Verjährung des § 64 Abs 2 Satz 2 wie `Haftung25.fuenfJahreRechtzeitig25` ab dem Tag der Kenntnis. Kenntnis am 8. 12. 2021: Ende am Feiertag 8. 12. 2026, verschoben auf den 9. 12.; Kenntnis am 5. 12. 2021: Ende am Samstag, die Klage am Montag ist `offen`.
* **Zahlungstermin (`termin65_feiertag`, `termin65_samstag`):** Termin am Feiertag 8. 12. 2026: Zahlung am 9. 12. rechtzeitig, keine Verzugszinsen; am 10. 12. Verzugszinsen. Termin am Samstag 5. 12. 2026: Zahlung am Montag `offen`.

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Rechtsfolge gegeben = `besteht`, ausdrücklich ausgeschlossen (‚nur‘, ‚nicht‘, ‚wirkungslos‘, ‚weder … noch‘) = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘. ‚befreit … nur insoweit, als‘ (§ 63 Abs 5) und ‚haftet … nur das Gesellschaftsvermögen‘ (§ 61 Abs 2) nennen die Rechtsfolge im selben Satz und begrenzen sie: soweit erfüllt `besteht`, darüber hinaus `ausgeschlossen`. Ordnungsvorschriften ohne genannte Folge (§ 64 Abs 1, RS0060022) sind Tatfragen und schließen nichts aus.
* Beträge stehen in Cent, Tage als `KalenderTag`. Die fünf Jahre des § 64 Abs 2 Satz 2 rechnen mit `Datum.plusJahre` ab dem Tag der Kenntnis (Jahrestag, Klemmregel vom 29. Februar auf den 28. Februar), der Rahmen offen zwischen `Regel.abgb903` und `Regel.art5`. Der Zahlungstermin des § 65 ist der Tag, den die Einforderung nennt; derselbe offene Rahmen. Eine Klage vor dem Tag der Kenntnis ist eine unmögliche Eingabe (`none`); eine Zahlung vor dem Termin ist rechtzeitig (RS0060084).
* Der ‚Tag der Zahlung‘ in `zahlungRechtzeitig65` ist bei einer ausbleibenden Zahlung der Tag, an dem gefragt wird.

## Mutationstest

`tools/mutiere.py` mit `-j 1`: 63 Mutanten, 52 gültig, 49 getötet, 3 überlebt, 11 ungültig. Der erste Lauf ließ 6 überleben; drei davon (die Grenzen ‚eingefordert gleich Stammeinlage‘ und ‚geleistet gleich Stammeinlage‘ in `faelligerBetrag63`, ein Gesellschafter in `erlassOderStundung63`) töten jetzt `faellig63_grenze` und `erlass63_beispiele`. Die drei übrigen vertauschen nur die beiden Argumente eines Kleene-‚und‘ (`haftetGlaeubigern61`, `aufrechnungGenuegt63`, `haftung64`); `Wertung.und` ist symmetrisch, die Mutanten sind gleichwertig.

Ohne gültigen Werkzeug-Mutanten waren `ausWertung61`, `befreit63`, `restschuld64` und `zahlungRechtzeitig65`. Handmutanten (Kopien außerhalb des Projekts): `ausWertung61` mit `offen` zu ‚nicht geregelt‘ und `nein` zu ‚nicht geregelt‘; `befreit63` mit Bargeld nach dem Wortlaut wie nach der Rechtsprechung, ohne Verneinung der verdeckten Sacheinlage und mit Sachleistung immer befreiend; `restschuld64` ohne die erste Leistung; `zahlungRechtzeitig65` mit Rahmen nur § 903 ABGB, nur Art 5 EuFrÜb und mit einem Tag Versatz. Alle 9 Handmutanten getötet.

## Nicht modelliert

Nicht abgebildet sind die Treuepflicht und die übrigen nicht einschlägigen Rechtssätze zu § 61 (RS0026106, RS0060175, RS0059495, RS0009169, RS0049150, RS0059354, RS0059726, RS0059862), der Durchgriff in anderen als den gelesenen Fällen über die Wertung hinaus, die Haftung des Treugebers (RS0134249), das Vermögen der gelöschten Gesellschaft (RS0060134), die Aufrechnung gegen Ansprüche nach § 83 (RS0130869), die Umwandlung einer Bareinlage durch Satzungsänderung (RG0000056), die Zinsen vorzeitiger Einzahlungen (§ 82 Abs 3, RS0060084 zweiter Satz), die Rechte des Masseverwalters (RS0060069), die Pfändung der Einlageforderung (RS0087648), die Höhe der Verzugszinsen (der Text nennt keinen Zinssatz; § 1000 ABGB und § 456 UGB sind nicht modelliert), die weitere Ersatzpflicht (‚unbeschadet‘: § 65 schließt sie nicht aus) und die richterliche Mäßigung einer Konventionalstrafe.

* @nicht-modelliert p61/abs3: aufgehoben durch BGBl. I Nr. 120/2005; der Absatz hat keinen Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61, 63 bis 65 GmbHG, OGH RS0009107, RS0115008, RS0059967, RS0114160, RS0060084, RS0060022 | `durchgriff61_wortlaut_und_rechtsprechung`, `aufrechnung63_wortlaut_und_rechtsprechung`, `offen63_wie_kommanditgesellschaft`, `anmeldung64_wie_55`, `verjaehrung64_wie_25`, `termin65_feiertag`

namespace AustrianLawLean.GmbHG.Stammeinlagen61

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Rechtsverhältnisse der Gesellschaft (§ 61) -/

/-- **§ 61 Abs 1:** Die Gesellschaft ‚als solche‘ hat selbständig ihre Rechte und Pflichten; sie kann Eigentum und andere dingliche Rechte an Grundstücken erwerben, vor Gericht klagen und geklagt werden. `besteht`, wenn die Gesellschaft im Firmenbuch eingetragen ist (Annahme: ‚als solche‘ besteht sie ab der Eintragung, wie `Anmeldung9.rechtspersoenlichkeit11` nach OGH RS0103900); vor der Eintragung sagt Abs 1 nichts (‚nicht geregelt‘; die Vorgesellschaft ist nicht modelliert). Jede der genannten Fähigkeiten folgt gleich.
    * @key p61/abs1 -/
def faehigkeit61 (eingetragen : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool eingetragen)

/-- Wessen Vermögen ein Gläubiger der Gesellschaft in Anspruch nimmt (§ 61 Abs 2). -/
inductive Vermoegen61 where
  /-- Das Gesellschaftsvermögen. -/
  | gesellschaftsvermoegen
  /-- Das Privatvermögen eines Gesellschafters. -/
  | vermoegenEinesGesellschafters
  /-- Das Vermögen einer Gesellschafterin, die als Muttergesellschaft im (faktischen) Konzern auf die Gesellschaft Einfluss nimmt (OGH RS0115008). -/
  | vermoegenDerMuttergesellschaft
  deriving DecidableEq, Repr

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht61 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Eine Wertung als Rechtsfolge, die bei `nein` ausdrücklich ausgeschlossen ist: `ja` = `besteht`, `nein` = `ausgeschlossen`, `offen` = `offen`.
    * Keine Stelle des Gesetzes; Baustein für Sätze, die eine Folge nennen und sie zugleich begrenzen (‚nur‘ mit der Folge im selben Satz). -/
def ausWertung61 : Wertung → Ausgang
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 61 Abs 2:** Für die Verbindlichkeiten der Gesellschaft haftet ihren Gläubigern ‚nur das Gesellschaftsvermögen‘: Das Gesellschaftsvermögen haftet (`besteht`, die Folge nennt der Satz selbst), das Vermögen eines Gesellschafters nach dem Wortlaut nicht (`ausgeschlossen`). Nach der Rechtsprechung (OGH RS0009107) können die Gläubiger im Durchgriff auch Gesellschafter persönlich in Anspruch nehmen; die Voraussetzungen nennt der Rechtssatz nicht, der Durchgriffstatbestand ist eine Wertung (`ja`: `besteht`, `nein`: `ausgeschlossen`). Bei der Muttergesellschaft im Konzern kommt der Durchgriff ‚nur dann‘ in Betracht, wenn sie bei der Einflussnahme die Sorgfaltspflichten bei der Verwaltung fremden Vermögens verletzt hat (OGH RS0115008, notwendige Bedingung, Kleene-‚und‘ mit dem Durchgriffstatbestand). Siehe Spannungen.
    * @key p61/abs2 -/
def haftetGlaeubigern61 (s : Sicht61) (v : Vermoegen61) (durchgriffstatbestand sorgfaltspflichtVerletzt : Wertung) : Ausgang :=
  match v, s with
  | .gesellschaftsvermoegen, _ => .besteht
  | _, .wortlaut => .ausgeschlossen
  | .vermoegenEinesGesellschafters, .rechtsprechung => ausWertung61 durchgriffstatbestand
  | .vermoegenDerMuttergesellschaft, .rechtsprechung => ausWertung61 (Wertung.und sorgfaltspflichtVerletzt durchgriffstatbestand)

/-! ## Einzahlungspflicht (§ 63 Abs 1 und 2) -/

/-- **§ 63 Abs 1:** Jeder Gesellschafter ist verpflichtet, die übernommene Stammeinlage ‚in voller Höhe‘ einzuzahlen: der noch offene Betrag in Cent, Stammeinlage abzüglich der befreienden Leistungen (Zahlungen und nach `befreit63` befreiende Sachleistungen). Eine Stammeinlage von null oder mehr befreiend geleistet als die Stammeinlage ist eine unmögliche Eingabe: `none`. Nach OGH RS0087648 kann nach voller Aufbringung nicht ein zweites Mal Zahlung verlangt werden (offen: 0).
    * @key p63/abs1 -/
def offenerBetrag63 (stammeinlage befreiendGeleistet : Nat) : Option Nat :=
  if stammeinlage = 0 ∨ stammeinlage < befreiendGeleistet then none
  else some (stammeinlage - befreiendGeleistet)

/-- **§ 63 Abs 1 (‚nach Maßgabe des Gesellschaftsvertrages und der … Beschlüsse‘):** Der jetzt zu zahlende Betrag in Cent: was Vertrag oder Beschlüsse bisher insgesamt eingefordert haben, abzüglich der befreienden Leistungen. Vorzeitige Einzahlungen vor der Einforderung sind wirksam (OGH RS0060084) und zählen mit; ist mehr geleistet als eingefordert, ist nichts zu zahlen (0). Die Anmeldung der Einforderung nach § 64 Abs 1 ist keine Voraussetzung (OGH RS0060022: Einzahlungen wirken trotzdem schuldbefreiend) und deshalb keine Eingabe. Eine Einforderung oder Leistung über der Stammeinlage und eine Stammeinlage von null sind unmöglich: `none`.
    * @key p63/abs1 -/
def faelligerBetrag63 (stammeinlage eingefordertInsgesamt befreiendGeleistet : Nat) : Option Nat :=
  if stammeinlage = 0 ∨ stammeinlage < eingefordertInsgesamt ∨ stammeinlage < befreiendGeleistet then none
  else some (eingefordertInsgesamt - befreiendGeleistet)

/-- **§ 63 Abs 2:** Soweit Gesellschaftsvertrag oder Abänderungsbeschluss nichts anderes bestimmen, sind die Einzahlungen von sämtlichen Gesellschaftern ‚nach Verhältnis ihrer in Barem zu leistenden Stammeinlagen‘ zu machen. Ist der von einem Gesellschafter geforderte Betrag innerhalb seines Anteils an der Gesamteinforderung (Kreuzmultiplikation auf den Cent, `Kapitalerhoehung52.imVerhaeltnis52`), besteht die Pflicht nach Abs 2 (`besteht`); für einen Betrag darüber regelt Abs 2 nichts (‚nicht geregelt‘, Wortlautfrage); mit anderer Bestimmung im Vertrag oder Abänderungsbeschluss ‚nicht geregelt‘. Keine Bareinlagen, eine eigene über der Summe oder keine Einforderung: `none`.
    * @key p63/abs2 -/
def einforderungImVerhaeltnis63 (andersBestimmt : Bool) (eigeneBareinlage summeBareinlagen eingefordertInsgesamt eigeneEinforderung : Nat) :
    Option Ausgang :=
  (Kapitalerhoehung52.imVerhaeltnis52 eigeneBareinlage summeBareinlagen eingefordertInsgesamt eigeneEinforderung).map fun v =>
    if andersBestimmt || !v then .nichtGeregelt else .besteht

/-! ## Kein Erlass, keine Stundung, keine Aufrechnung (§ 63 Abs 3 und 4) -/

/-- **§ 63 Abs 3 Satz 1:** Die Zahlungspflicht kann ‚einzelnen Gesellschaftern weder erlassen noch gestundet werden‘ (für Erlass und Stundung gleich). Bei weniger Begünstigten als Gesellschaftern `ausgeschlossen`; für alle Gesellschafter sagt der Satz nichts (‚nicht geregelt‘, Lesart: ‚einzelnen‘ = nicht allen; für alle gilt § 54, siehe `erlass63_und_54`). Kein Gesellschafter, kein Begünstigter oder mehr Begünstigte als Gesellschafter: `none`.
    * @key p63/abs3/satz1 -/
def erlassOderStundung63 (gesellschafter beguenstigte : Nat) : Option Ausgang :=
  if gesellschafter = 0 ∨ beguenstigte = 0 ∨ gesellschafter < beguenstigte then none
  else some (if beguenstigte < gesellschafter then .ausgeschlossen else .nichtGeregelt)

/-- Wer aufrechnet (§ 63 Abs 3 Satz 2 und OGH RS0059967). -/
inductive Aufrechnung63 where
  /-- Einseitige Aufrechnung durch den Gesellschafter. -/
  | einseitigDurchDenGesellschafter
  /-- Einseitige Aufrechnung durch die Gesellschaft. -/
  | einseitigDurchDieGesellschaft
  /-- Aufrechnungsvertrag zwischen Gesellschaft und Gesellschafter. -/
  | aufrechnungsvertrag
  deriving DecidableEq, Repr

/-- Welche Sicht gerechnet wird (keine Voreinstellung). -/
inductive Sicht63 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- **§ 63 Abs 3 Satz 2:** Genügt die Aufrechnung mit einer Forderung des Gesellschafters an die Gesellschaft der Zahlungspflicht? Nach dem Wortlaut nie (`ausgeschlossen`). Nach OGH RS0059967 ist nur dem Gesellschafter die einseitige Aufrechnung verboten (`ausgeschlossen`); die Gesellschaft kann einseitig oder durch Vertrag aufrechnen, wenn die Forderung unbestritten ist und die Gesellschaft eine vollwertige Leistung erhält (je eine Wertung, Kleene-‚und‘: `ja` `besteht`, `nein` `ausgeschlossen`). Ist die Gesellschaft überschuldet oder zahlungsunfähig, fehlt die Vollwertigkeit (»insbesondere«): dann `nein` ohne Rücksicht auf die Wertung. Siehe Spannungen.
    * @key p63/abs3/satz2 -/
def aufrechnungGenuegt63 (s : Sicht63) (a : Aufrechnung63) (forderungUnbestritten : Wertung)
    (ueberschuldetOderZahlungsunfaehig : Bool) (leistungVollwertig : Wertung) : Ausgang :=
  match s, a with
  | .wortlaut, _ => .ausgeschlossen
  | .rechtsprechung, .einseitigDurchDenGesellschafter => .ausgeschlossen
  | .rechtsprechung, _ =>
      ausWertung61 (Wertung.und forderungUnbestritten (if ueberschuldetOderZahlungsunfaehig then .nein else leistungVollwertig))

/-- **§ 63 Abs 4:** An dem Gegenstand einer nicht in Geld zu leistenden Einlage findet wegen Forderungen, die sich nicht auf den Gegenstand beziehen, kein Zurückbehaltungsrecht statt: `ausgeschlossen`, wenn sich die Forderung nicht auf den Gegenstand bezieht; bezieht sie sich darauf, sagt Abs 4 nichts (‚nicht geregelt‘); bei einer Geldeinlage ebenso ‚nicht geregelt‘.
    * @key p63/abs4 -/
def zurueckbehaltung63 (nichtInGeld : Bool) (forderungBeziehtSichAufDenGegenstand : Wertung) : Ausgang :=
  if nichtInGeld then ausschlussWenn (Wertung.nicht forderungBeziehtSichAufDenGegenstand) else .nichtGeregelt

/-! ## Sachleistungen und Vorbehalte (§ 63 Abs 5 und 6) -/

/-- Die Art der Leistung auf die Stammeinlage (§ 63 Abs 5). -/
inductive Leistungsart63 where
  /-- Zahlung in barem Gelde (auch auf ein Konto der Gesellschaft, OGH RS0116117). -/
  | barGeld
  /-- Eine Leistung, die nicht in barem Gelde besteht. -/
  | sachleistung
  /-- Aufrechnung einer für die Überlassung von Vermögensgegenständen zu gewährenden Vergütung. -/
  | aufrechnungDerVerguetung
  deriving DecidableEq, Repr

/-- **§ 63 Abs 5:** Befreit die Leistung von der Pflicht zur Zahlung der Stammeinlage? Eine Sachleistung und die Aufrechnung einer Vergütung für überlassene Vermögensgegenstände befreien ‚nur insoweit, als sie in Ausführung einer im Gesellschaftsvertrage getroffenen Vereinbarung geschieht‘ (Wertung; die Folge nennt der Satz selbst: `ja` `besteht`, `nein` `ausgeschlossen`). Eine Barzahlung befreit nach dem Wortlaut (`besteht`, Abs 1); nach OGH RS0114160 nicht, wenn sie eine verdeckte Sacheinlage ist (Wertung; Siehe Spannungen).
    * @key p63/abs5 -/
def befreit63 (s : Sicht63) (art : Leistungsart63) (inAusfuehrungEinerVereinbarungImGesellschaftsvertrag verdeckteSacheinlage : Wertung) : Ausgang :=
  match art, s with
  | .barGeld, .wortlaut => .besteht
  | .barGeld, .rechtsprechung => ausWertung61 (Wertung.nicht verdeckteSacheinlage)
  | _, _ => ausWertung61 inAusfuehrungEinerVereinbarungImGesellschaftsvertrag

/-- **§ 63 Abs 6:** Vorbehalte und Einschränkungen bei der Übernahme oder Zahlung von Stammeinlagen sind wirkungslos: `ausgeschlossen` (keine Wirkung), wenn ein Vorbehalt oder eine Einschränkung vorliegt; sonst ‚nicht geregelt‘.
    * @key p63/abs6 -/
def vorbehaltWirkt63 (vorbehaltOderEinschraenkung : Bool) : Ausgang :=
  ausschlussWenn (Wertung.ofBool vorbehaltOderEinschraenkung)

/-! ## Anmeldung der Einforderung und Haftung (§ 64) -/

/-- **§ 64 Abs 1:** Ist die Einforderung ‚unter Angabe des eingeforderten Betrages von sämtlichen Geschäftsführern‘ angemeldet? `some true` genau dann, wenn alle Geschäftsführer anmelden und der Betrag angegeben ist. Eine Ordnungsvorschrift (OGH RS0060022): Eine Folge außer der Haftung nach Abs 2 nennt der Absatz nicht. Kein Geschäftsführer oder mehr Anmeldende als Geschäftsführer: `none`.
    * @key p64/abs1 -/
def anmeldungDerEinforderung64 (geschaeftsfuehrer anmeldende : Nat) (betragAngegeben : Bool) : Option Bool :=
  if geschaeftsfuehrer = 0 ∨ geschaeftsfuehrer < anmeldende then none
  else some (decide (anmeldende = geschaeftsfuehrer) && betragAngegeben)

/-- **§ 64 Abs 1 (Veröffentlichung):** Das Handelsgericht hat die angemeldete Einforderung zu veröffentlichen: Pflicht `besteht`, sobald angemeldet; sonst ‚nicht geregelt‘.
    * @key p64/abs1 -/
def veroeffentlichung64 (angemeldet : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool angemeldet)

/-- **§ 64 Abs 2 Satz 1:** Haften die Geschäftsführer dem Beschädigten? Bei Unterlassung der Anmeldung oder falschen Angaben für den ‚dadurch verursachten Schaden‘ (Wertung): `besteht` bei Schaden, ‚nicht geregelt‘ ohne Schaden oder ohne Verstoß, `offen` bei offener Wertung. Ein Verschulden nennt der Satz nicht (Wortlautfrage).
    * @key p64/abs2/satz1 -/
def haftung64 (unterlassungOderFalscheAngaben : Bool) (schadenDadurchVerursacht : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool unterlassungOderFalscheAngaben) schadenDadurchVerursacht)

/-- **§ 64 Abs 2 Satz 1 (‚persönlich zur ungeteilten Hand‘):** Was der Beschädigte von jedem Geschäftsführer noch verlangen kann: Schaden abzüglich dessen, was alle zusammen geleistet haben (dieselbe Rechnung wie § 10 Abs 4: `Anmeldung9.restschuld10`); mehr geleistet als der Schaden: `none`.
    * @key p64/abs2/satz1 -/
def restschuld64 (schaden : Nat) (geleistet : List Nat) : Option Nat :=
  Anmeldung9.restschuld10 schaden geleistet

/-- **§ 64 Abs 2 Satz 2:** Die Ersatzansprüche verjähren in fünf Jahren ‚von dem Tage, an dem die beschädigte Partei von der Einforderung Kenntnis erhalten hat‘. Ist die Klage am Tag `klage` vor Ablauf erhoben? Ende über `Haftung25.fuenfJahreAb25` (Jahrestag, Rahmen offen zwischen § 903 Satz 3 ABGB und Art 5 EuFrÜb): `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen (Hemmung und Unterbrechung nicht gerechnet). Eine Klage vor dem Tag der Kenntnis ist unmöglich: `none`; am Tag der Kenntnis rechtzeitig.
    * @key p64/abs2/satz2 -/
def klageRechtzeitig64 (k : Fristkalender) (kenntnis klage : KalenderTag) : Option Wertung :=
  if klage.val.toTag < kenntnis.val.toTag then none
  else some ((Haftung25.fuenfJahreAb25 k kenntnis.val).rechtzeitig klage.val.toTag)

/-! ## Verzug und Aufforderung (§ 65) -/

/-- **§ 65 Abs 1 Satz 1 (‚rechtzeitig‘):** Ist die Einzahlung am Tag `zahlung` zum Termin der Einforderung rechtzeitig? Ein Termin am Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 903 Satz 3 ABGB, `Regel.abgb903`); ob auch ein Samstag verschiebt (Art 5 EuFrÜb, `Regel.art5`), sagt der Text nicht: `Kapitalherabsetzung54.rahmenOffen54`, `ja` bis zum frühesten Ende, `nein` nach dem spätesten, `offen` dazwischen. Eine Zahlung vor dem Termin ist rechtzeitig (vorzeitige Einzahlungen sind wirksam, OGH RS0060084). Bleibt die Zahlung aus, ist `zahlung` der Tag, an dem gefragt wird.
    * @key p65/abs1/satz1 -/
def zahlungRechtzeitig65 (k : Fristkalender) (termin zahlung : KalenderTag) : Wertung :=
  (Kapitalherabsetzung54.rahmenOffen54 .abgb903 .art5 k termin.val.toTag).rechtzeitig zahlung.val.toTag

/-- **§ 65 Abs 1 Satz 1:** Wer die ‚geforderten‘ Einzahlungen nicht rechtzeitig leistet, ist zur Zahlung von Verzugszinsen verpflichtet: `besteht` bei verspäteter Zahlung, ‚nicht geregelt‘ bei rechtzeitiger oder ohne Einforderung (wann eingefordert wird, entscheidet nach OGH RS0060064 ohne Termin im Vertrag die Generalversammlung), `offen` im offenen Rahmen. Die Höhe nennt der Text nicht; eine weitere Ersatzpflicht bleibt ‚unbeschadet‘ (nicht modelliert).
    * @key p65/abs1/satz1 -/
def verzugszinsen65 (k : Fristkalender) (eingefordert : Bool) (termin zahlung : KalenderTag) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool eingefordert) (Wertung.nicht (zahlungRechtzeitig65 k termin zahlung)))

/-- **§ 65 Abs 1 Satz 2:** Im Gesellschaftsvertrag ‚können‘ für den Fall des Verzuges Konventionalstrafen festgesetzt werden: Ist eine festgesetzt und tritt der Verzug ein (wie `verzugszinsen65`), ist sie verwirkt (`besteht`); ohne Festsetzung im Vertrag oder ohne Verzug ‚nicht geregelt‘ (die Befugnis schließt andere Grundlagen nicht aus), `offen` im offenen Rahmen.
    * @key p65/abs1/satz2 -/
def konventionalstrafe65 (k : Fristkalender) (imGesellschaftsvertragFestgesetzt eingefordert : Bool) (termin zahlung : KalenderTag) : Ausgang :=
  folgeWenn (Wertung.und (Wertung.ofBool imGesellschaftsvertragFestgesetzt)
    (Wertung.und (Wertung.ofBool eingefordert) (Wertung.nicht (zahlungRechtzeitig65 k termin zahlung))))

/-- **§ 65 Abs 2:** Enthält der Gesellschaftsvertrag keine besonderen Vorschriften über die Aufforderung, ‚genügt es‘, wenn ein mit der Geschäftsführung betrautes Organ mittels rekommandierten Schreibens auffordert (`besteht`: die Aufforderung genügt). Eine andere Form schließt der Satz nicht aus (‚nicht geregelt‘); mit Vorschriften im Vertrag gelten diese (‚nicht geregelt‘). Nach OGH RS0060064 führt mangels anderer Regelung die Geschäftsführung die Aufforderung durch.
    * @key p65/abs2 -/
def aufforderungGenuegt65 (vertragRegeltDieAufforderung durchGeschaeftsfuehrungsorgan rekommandiert : Bool) : Ausgang :=
  if vertragRegeltDieAufforderung then .nichtGeregelt
  else folgeWenn (Wertung.ofBool (durchGeschaeftsfuehrungsorgan && rekommandiert))

/-! ## Sätze -/

/-- **Satz (§ 61 Abs 1 wie `Anmeldung9`, für alle Eingaben):** Die Fähigkeiten des § 61 Abs 1 bestehen im Modell genau dann, wenn `Anmeldung9.rechtspersoenlichkeit11` die Rechtsstellung einer juristischen Person gibt; vor der Eintragung sagen beide nichts. -/
theorem faehigkeit61_wie_11 (eingetragen : Bool) : faehigkeit61 eingetragen = Anmeldung9.rechtspersoenlichkeit11 eingetragen := by
  cases eingetragen <;> rfl

/-- § 61 Abs 1: Eingetragen `besteht`, nicht eingetragen ‚nicht geregelt‘. -/
theorem faehigkeit61_beispiele : faehigkeit61 true = .besteht ∧ faehigkeit61 false = .nichtGeregelt := by decide

/-- **§ 61 Abs 2 (Spannung, RS0009107 und RS0115008):** Das Gesellschaftsvermögen haftet immer. Ein Gesellschafter haftet nach dem Wortlaut nicht, nach der Rechtsprechung bei einem Durchgriffstatbestand; die Muttergesellschaft nach der Rechtsprechung nur bei verletzter Sorgfaltspflicht (sonst ausgeschlossen, auch bei bejahtem Durchgriffstatbestand), bei offener Sorgfaltsfrage `offen`. -/
theorem durchgriff61_wortlaut_und_rechtsprechung :
    haftetGlaeubigern61 .wortlaut .gesellschaftsvermoegen .nein .nein = .besteht ∧
    haftetGlaeubigern61 .rechtsprechung .gesellschaftsvermoegen .nein .nein = .besteht ∧
    haftetGlaeubigern61 .wortlaut .vermoegenEinesGesellschafters .ja .ja = .ausgeschlossen ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenEinesGesellschafters .ja .nein = .besteht ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenEinesGesellschafters .nein .ja = .ausgeschlossen ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenEinesGesellschafters .offen .ja = .offen ∧
    haftetGlaeubigern61 .wortlaut .vermoegenDerMuttergesellschaft .ja .ja = .ausgeschlossen ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenDerMuttergesellschaft .ja .ja = .besteht ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenDerMuttergesellschaft .ja .nein = .ausgeschlossen ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenDerMuttergesellschaft .ja .offen = .offen ∧
    haftetGlaeubigern61 .rechtsprechung .vermoegenDerMuttergesellschaft .nein .ja = .ausgeschlossen := by decide

/-- **Abgleich mit `Faelle.Kommanditgesellschaft` (§ 61 Abs 2, für alle Eingaben):** Nach dem Wortlaut ist die Haftung eines Gesellschafters genau dann ausgeschlossen, wenn `Kommanditgesellschaft.gmbhGlaeubigerzugriff` für seine Einlage null ergibt (beides gilt immer). Abweichung: Nach der Rechtsprechung haftet er bei einem Durchgriffstatbestand (`besteht`), der Fall kennt den Durchgriff nicht (Zugriff null). -/
theorem haftung61_wie_kommanditgesellschaft (e : Gruendung.Einlage) (d s : Wertung) :
    (haftetGlaeubigern61 .wortlaut .vermoegenEinesGesellschafters d s = .ausgeschlossen ↔
      Faelle.Kommanditgesellschaft.gmbhGlaeubigerzugriff e = 0) ∧
    (haftetGlaeubigern61 .rechtsprechung .vermoegenEinesGesellschafters .ja s = .besteht ∧
      Faelle.Kommanditgesellschaft.gmbhGlaeubigerzugriff e = 0) := by
  simp [haftetGlaeubigern61, ausWertung61, Faelle.Kommanditgesellschaft.gmbhGlaeubigerzugriff]

/-- **Grenze (§ 63 Abs 1):** Stammeinlage 10 000 Euro: 9 999,99 Euro geleistet, offen 1 Cent; 10 000 Euro geleistet, offen 0; ein Cent mehr oder eine Stammeinlage von null: `none`. -/
theorem offen63_grenze :
    offenerBetrag63 1000000 999999 = some 1 ∧ offenerBetrag63 1000000 1000000 = some 0 ∧
    offenerBetrag63 1000000 1000001 = none ∧ offenerBetrag63 0 0 = none := by decide

/-- **Grenze (§ 63 Abs 1, nach Maßgabe der Einforderung):** Stammeinlage 10 000 Euro, eingefordert 5 000 Euro: geleistet 4 999,99 Euro, zu zahlen 1 Cent; geleistet 5 000 Euro, nichts; vorzeitig 6 000 Euro geleistet (RS0060084), nichts; eingefordert über der Stammeinlage: `none`; eingefordert oder geleistet genau die Stammeinlage: zulässig. -/
theorem faellig63_grenze :
    faelligerBetrag63 1000000 500000 499999 = some 1 ∧ faelligerBetrag63 1000000 500000 500000 = some 0 ∧
    faelligerBetrag63 1000000 500000 600000 = some 0 ∧ faelligerBetrag63 1000000 1000001 0 = none ∧
    faelligerBetrag63 1000000 500000 1000001 = none ∧ faelligerBetrag63 0 0 0 = none ∧
    faelligerBetrag63 1000000 1000000 0 = some 1000000 ∧ faelligerBetrag63 1000000 500000 1000000 = some 0 := by decide

/-- **Abgleich mit `Faelle.Kommanditgesellschaft` (§ 63 Abs 1, für alle Bareinlagen):** Bei einer Bareinlage ohne Sachanteil und einer Einzahlung bis zur Stammeinlage ist der offene Betrag gleich `Kommanditgesellschaft.offeneEinlage`. -/
theorem offen63_wie_kommanditgesellschaft (e : Gruendung.Einlage) (h0 : e.sach = 0) (h1 : 0 < e.bar) (h2 : e.eingezahlt ≤ e.bar) :
    offenerBetrag63 e.stammeinlage e.eingezahlt = some (Faelle.Kommanditgesellschaft.offeneEinlage e) := by
  have h3 : ¬ (e.bar = 0 ∨ e.bar < e.eingezahlt) := by omega
  simp [offenerBetrag63, Faelle.Kommanditgesellschaft.offeneEinlage, Gruendung.Einlage.stammeinlage, h0, h3]

/-- **Abweichung von `Faelle.Kommanditgesellschaft` (§ 63 Abs 1 und 5):** Bareinlage 5 000 Euro voll eingezahlt, Sacheinlage 5 000 Euro bewirkt: `Kommanditgesellschaft.offeneEinlage` zählt die Sacheinlage als offen (5 000 Euro), hier ist sie eine befreiende Leistung (offen 0). Eine Einzahlung über der Stammeinlage gibt dort 0, hier `none`. -/
theorem offen63_abweichung_kommanditgesellschaft :
    Faelle.Kommanditgesellschaft.offeneEinlage { bar := 500000, sach := 500000, eingezahlt := 500000, sachBewirkt := true } = 500000 ∧
    offenerBetrag63 1000000 (500000 + 500000) = some 0 ∧
    befreit63 .wortlaut .sachleistung .ja .nein = .besteht ∧
    Faelle.Kommanditgesellschaft.offeneEinlage { bar := 10000, eingezahlt := 20000 } = 0 ∧
    offenerBetrag63 10000 20000 = none := by decide

/-- **Grenze (§ 63 Abs 2):** Bareinlagen 6 000 und 4 000 Euro, eingefordert 5 000 Euro: Vom Gesellschafter mit 4 000 Euro sind 2 000 Euro nach dem Verhältnis geschuldet (`besteht`), 2 000,01 Euro nicht mehr nach Abs 2 (‚nicht geregelt‘); mit anderer Bestimmung im Vertrag ‚nicht geregelt‘; keine Einforderung: `none`. -/
theorem verhaeltnis63_grenze :
    einforderungImVerhaeltnis63 false 400000 1000000 500000 200000 = some .besteht ∧
    einforderungImVerhaeltnis63 false 400000 1000000 500000 200001 = some .nichtGeregelt ∧
    einforderungImVerhaeltnis63 true 400000 1000000 500000 200000 = some .nichtGeregelt ∧
    einforderungImVerhaeltnis63 false 400000 1000000 0 0 = none ∧
    einforderungImVerhaeltnis63 false 1000001 1000000 500000 0 = none := by decide

/-- § 63 Abs 3 Satz 1: Zwei von drei Gesellschaftern: ausgeschlossen; alle drei: ‚nicht geregelt‘; kein Begünstigter, mehr Begünstigte als Gesellschafter oder kein Gesellschafter: `none`. -/
theorem erlass63_beispiele :
    erlassOderStundung63 3 2 = some .ausgeschlossen ∧ erlassOderStundung63 3 1 = some .ausgeschlossen ∧
    erlassOderStundung63 3 3 = some .nichtGeregelt ∧ erlassOderStundung63 3 0 = none ∧
    erlassOderStundung63 3 4 = none ∧ erlassOderStundung63 0 0 = none ∧ erlassOderStundung63 1 1 = some .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Kapitalherabsetzung54` (§ 63 Abs 3 Satz 1 und § 54):** Für alle Gesellschafter regelt § 63 Abs 3 den Erlass nicht; die Befreiung von der Volleinzahlung gilt nach § 54 Abs 2 als Herabsetzung und ist ohne Beschluss ausgeschlossen (§ 54 Abs 1); die Stundung zählt nach der Rechtsprechung zu § 54 (RS0060575) ebenso, nach dessen Wortlaut nicht. Kein Widerspruch. -/
theorem erlass63_und_54 :
    erlassOderStundung63 2 2 = some .nichtGeregelt ∧
    Kapitalherabsetzung54.giltAlsHerabsetzung54 .wortlaut .befreiungVonDerVolleinzahlung 1000000 900000 = .besteht ∧
    Kapitalherabsetzung54.herabsetzungMoeglich54 .ordentlich false .ja = .ausgeschlossen ∧
    Kapitalherabsetzung54.giltAlsHerabsetzung54 .rechtsprechung .stundung 1000000 1000000 = .besteht ∧
    Kapitalherabsetzung54.giltAlsHerabsetzung54 .wortlaut .stundung 1000000 1000000 = .nichtGeregelt := by decide

/-- **§ 63 Abs 3 Satz 2 (Spannung, RS0059967):** Nach dem Wortlaut genügt keine Aufrechnung; nach der Rechtsprechung die einseitige des Gesellschafters nie, die der Gesellschaft oder der Vertrag bei unbestrittener Forderung und vollwertiger Leistung; bei Überschuldung oder Zahlungsunfähigkeit nicht, auch wenn die Wertung der Vollwertigkeit `ja` ist; offene Wertungen `offen`. -/
theorem aufrechnung63_wortlaut_und_rechtsprechung :
    aufrechnungGenuegt63 .wortlaut .einseitigDurchDieGesellschaft .ja false .ja = .ausgeschlossen ∧
    aufrechnungGenuegt63 .wortlaut .aufrechnungsvertrag .ja false .ja = .ausgeschlossen ∧
    aufrechnungGenuegt63 .rechtsprechung .einseitigDurchDenGesellschafter .ja false .ja = .ausgeschlossen ∧
    aufrechnungGenuegt63 .rechtsprechung .einseitigDurchDieGesellschaft .ja false .ja = .besteht ∧
    aufrechnungGenuegt63 .rechtsprechung .aufrechnungsvertrag .ja false .ja = .besteht ∧
    aufrechnungGenuegt63 .rechtsprechung .aufrechnungsvertrag .ja true .ja = .ausgeschlossen ∧
    aufrechnungGenuegt63 .rechtsprechung .aufrechnungsvertrag .nein false .ja = .ausgeschlossen ∧
    aufrechnungGenuegt63 .rechtsprechung .aufrechnungsvertrag .ja false .offen = .offen ∧
    aufrechnungGenuegt63 .rechtsprechung .einseitigDurchDieGesellschaft .offen false .ja = .offen := by decide

/-- § 63 Abs 4: Bei einer Sacheinlage kein Zurückbehaltungsrecht wegen fremder Forderungen; wegen einer Forderung, die sich auf den Gegenstand bezieht, ‚nicht geregelt‘; bei einer Geldeinlage ‚nicht geregelt‘; offen bleibt offen. -/
theorem zurueckbehaltung63_beispiele :
    zurueckbehaltung63 true .nein = .ausgeschlossen ∧ zurueckbehaltung63 true .ja = .nichtGeregelt ∧
    zurueckbehaltung63 true .offen = .offen ∧ zurueckbehaltung63 false .nein = .nichtGeregelt := by decide

/-- **§ 63 Abs 5 (Spannung, RS0114160):** Eine Sachleistung oder die Aufrechnung einer Vergütung befreit in Ausführung der Vereinbarung im Vertrag, sonst nicht, in beiden Sichten; eine Barzahlung nach dem Wortlaut immer, nach der Rechtsprechung nicht als verdeckte Sacheinlage. -/
theorem verdeckt63_wortlaut_und_rechtsprechung :
    befreit63 .wortlaut .sachleistung .ja .nein = .besteht ∧ befreit63 .rechtsprechung .sachleistung .nein .nein = .ausgeschlossen ∧
    befreit63 .wortlaut .aufrechnungDerVerguetung .nein .nein = .ausgeschlossen ∧
    befreit63 .rechtsprechung .aufrechnungDerVerguetung .offen .nein = .offen ∧
    befreit63 .wortlaut .barGeld .nein .ja = .besteht ∧ befreit63 .rechtsprechung .barGeld .nein .ja = .ausgeschlossen ∧
    befreit63 .rechtsprechung .barGeld .nein .nein = .besteht ∧ befreit63 .rechtsprechung .barGeld .nein .offen = .offen := by decide

/-- § 63 Abs 6: Vorbehalt wirkungslos; ohne Vorbehalt ‚nicht geregelt‘. -/
theorem vorbehalt63_beispiele : vorbehaltWirkt63 true = .ausgeschlossen ∧ vorbehaltWirkt63 false = .nichtGeregelt := by decide

/-- § 64 Abs 1: Drei Geschäftsführer melden mit Betrag an: ordnungsgemäß; ohne Betrag oder nur zwei: nicht; vier oder kein Geschäftsführer: `none`. Veröffentlichung nach der Anmeldung. -/
theorem anmeldung64_beispiele :
    anmeldungDerEinforderung64 3 3 true = some true ∧ anmeldungDerEinforderung64 3 3 false = some false ∧
    anmeldungDerEinforderung64 3 2 true = some false ∧ anmeldungDerEinforderung64 3 4 true = none ∧
    anmeldungDerEinforderung64 0 0 true = none ∧
    veroeffentlichung64 true = .besteht ∧ veroeffentlichung64 false = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Kapitalherabsetzung54` (§ 64 Abs 1 und § 55 Abs 1 Satz 1, für alle Zahlen):** Mit angegebenem Betrag rechnet die Anmeldung durch sämtliche Geschäftsführer genau wie `Kapitalherabsetzung54.anmeldungDurchSaemtliche55`, auch in den unmöglichen Fällen. -/
theorem anmeldung64_wie_55 (n u : Nat) :
    anmeldungDerEinforderung64 n u true = Kapitalherabsetzung54.anmeldungDurchSaemtliche55 n u := by
  simp [anmeldungDerEinforderung64, Kapitalherabsetzung54.anmeldungDurchSaemtliche55]

/-- **Abgleich mit `GmbHG.Anmeldung9` (§ 64 Abs 1 und § 9 Abs 1, für alle Zahlen):** Bei mindestens einem Geschäftsführer und höchstens so vielen Anmeldenden ist die Anmeldung mit Betrag genau dann nicht durch sämtliche erfolgt, wenn `Anmeldung9.eintragungAufGrundDerAnmeldung9` ausschließt. Die Folge weicht ab: § 9 Abs 1 (‚nur‘) schließt aus, § 64 Abs 1 ist Ordnungsvorschrift (RS0060022). -/
theorem anmeldung64_wie_9 (n u : Nat) (hn : 0 < n) (hu : u ≤ n) :
    anmeldungDerEinforderung64 n u true = some false ↔ Anmeldung9.eintragungAufGrundDerAnmeldung9 n u = .ausgeschlossen := by
  rw [anmeldung64_wie_55]
  exact Kapitalherabsetzung54.anmeldung55_wie_9 n u hn hu

/-- § 64 Abs 2 Satz 1: Haftung bei Unterlassung oder falschen Angaben mit Schaden; ohne Schaden oder ohne Verstoß ‚nicht geregelt‘; offen bleibt offen. Zur ungeteilten Hand: Schaden 1 000 Euro, geleistet 300 und 200 Euro, offen 500 Euro; mehr geleistet: `none`. -/
theorem haftung64_beispiele :
    haftung64 true .ja = .besteht ∧ haftung64 true .nein = .nichtGeregelt ∧ haftung64 false .ja = .nichtGeregelt ∧
    haftung64 true .offen = .offen ∧
    restschuld64 100000 [30000, 20000] = some 50000 ∧ restschuld64 100000 [100000, 1] = none := by decide

/-- **Satz (§ 64 Abs 2 Satz 2 wie § 25 Abs 6, für alle Tage):** Die Verjährung rechnet genau wie `Haftung25.fuenfJahreRechtzeitig25` ab dem Tag der Kenntnis. -/
theorem verjaehrung64_wie_25 (k : Fristkalender) (kenntnis klage : KalenderTag) :
    klageRechtzeitig64 k kenntnis klage = Haftung25.fuenfJahreRechtzeitig25 k kenntnis.val klage.val := by
  simp [klageRechtzeitig64, Haftung25.fuenfJahreRechtzeitig25, Haftung25.verjaehrungsende25]

/-- **§ 64 Abs 2 Satz 2, Fristende auf einem Feiertag:** Kenntnis am Mittwoch, 8. 12. 2021: Die fünf Jahre enden rechnerisch am Feiertag, Dienstag, 8. 12. 2026, beide Rahmen verschieben auf Mittwoch, 9. 12. Klage am 9. 12. rechtzeitig, am 10. 12. nicht; am Tag der Kenntnis rechtzeitig, davor `none`. -/
theorem verjaehrung64_feiertag :
    Haftung25.fuenfJahreAb25 (argKalender .offen) (kt 2021 12 8).val = .am (tagNr 2026 12 9) ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 8) (kt 2026 12 9) = some .ja ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 8) (kt 2026 12 10) = some .nein ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 8) (kt 2021 12 8) = some .ja ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 8) (kt 2021 12 7) = none := by decide +kernel

/-- **§ 64 Abs 2 Satz 2, Samstag (offener Rahmen):** Kenntnis am 5. 12. 2021: Ende rechnerisch am Samstag, 5. 12. 2026; Klage am Samstag `ja`, am Montag, 7. 12., `offen`, am Dienstag, 8. 12., `nein`. -/
theorem verjaehrung64_samstag :
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 5) (kt 2026 12 5) = some .ja ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 5) (kt 2026 12 7) = some .offen ∧
    klageRechtzeitig64 (argKalender .offen) (kt 2021 12 5) (kt 2026 12 8) = some .nein := by decide +kernel

/-- **§ 65 Abs 1 Satz 1, Termin auf einem Feiertag:** Termin am Dienstag, 8. 12. 2026 (Feiertag): Zahlung am 9. 12. rechtzeitig, keine Verzugszinsen; am 10. 12. verspätet, Verzugszinsen; eine Zahlung vor dem Termin ist rechtzeitig; ohne Einforderung ‚nicht geregelt‘. Konventionalstrafe nur, wenn im Vertrag festgesetzt. -/
theorem termin65_feiertag :
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 8) (kt 2026 12 9) = .ja ∧
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 8) (kt 2026 12 10) = .nein ∧
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 8) (kt 2026 11 1) = .ja ∧
    verzugszinsen65 (argKalender .offen) true (kt 2026 12 8) (kt 2026 12 9) = .nichtGeregelt ∧
    verzugszinsen65 (argKalender .offen) true (kt 2026 12 8) (kt 2026 12 10) = .besteht ∧
    verzugszinsen65 (argKalender .offen) false (kt 2026 12 8) (kt 2026 12 10) = .nichtGeregelt ∧
    konventionalstrafe65 (argKalender .offen) true true (kt 2026 12 8) (kt 2026 12 10) = .besteht ∧
    konventionalstrafe65 (argKalender .offen) false true (kt 2026 12 8) (kt 2026 12 10) = .nichtGeregelt ∧
    konventionalstrafe65 (argKalender .offen) true true (kt 2026 12 8) (kt 2026 12 9) = .nichtGeregelt ∧
    konventionalstrafe65 (argKalender .offen) true false (kt 2026 12 8) (kt 2026 12 10) = .nichtGeregelt := by decide +kernel

/-- **§ 65 Abs 1 Satz 1, Termin am Samstag (offener Rahmen):** Termin am 5. 12. 2026: Zahlung am Samstag rechtzeitig, am Montag `offen` (auch die Verzugszinsen und die Konventionalstrafe), am Dienstag verspätet. -/
theorem termin65_samstag :
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 5) = .ja ∧
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 7) = .offen ∧
    zahlungRechtzeitig65 (argKalender .offen) (kt 2026 12 5) (kt 2026 12 8) = .nein ∧
    verzugszinsen65 (argKalender .offen) true (kt 2026 12 5) (kt 2026 12 7) = .offen ∧
    konventionalstrafe65 (argKalender .offen) true true (kt 2026 12 5) (kt 2026 12 7) = .offen := by decide +kernel

/-- § 65 Abs 2: Ohne Regelung im Vertrag genügt die Aufforderung durch die Geschäftsführung per rekommandiertem Schreiben; ohne rekommandiertes Schreiben oder durch ein anderes Organ sagt der Satz nichts; mit Regelung im Vertrag ‚nicht geregelt‘. -/
theorem aufforderung65_beispiele :
    aufforderungGenuegt65 false true true = .besteht ∧ aufforderungGenuegt65 false true false = .nichtGeregelt ∧
    aufforderungGenuegt65 false false true = .nichtGeregelt ∧ aufforderungGenuegt65 true true true = .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.Stammeinlagen61
