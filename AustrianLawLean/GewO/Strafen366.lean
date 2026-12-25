import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Betriebsstaetten46
import AustrianLawLean.GewO.Gastgarten76a
import AustrianLawLean.GewO.Gastgewerbe111
import AustrianLawLean.GewO.Pruefung82b

/-!
# Gewerbeordnung: Verwaltungsstrafen (§§ 366 bis 368 GewO 1994)

Wer ohne Berechtigung ein Gewerbe ausübt oder eine genehmigungspflichtige Betriebsanlage ohne Genehmigung errichtet oder betreibt, dem droht eine Geldstrafe bis zu
3 600 Euro (§ 366), für die übrigen aufgezählten Verstöße bis zu 2 180 Euro (§ 367), für den Alkoholausschank an Jugendliche von 180 bis 3 600 Euro (§ 367a) und für
alle anderen Verstöße gegen die Gewerbeordnung bis zu 1 090 Euro (§ 368). Das Modul sagt, welche Strafbestimmung für die gewöhnliche Schwarzarbeit gilt, rechnet den
Strafrahmen und die Tatbestände mit eigenen Bedingungen (§ 366 Abs 1 Z 1, 3b, 8, 10; § 367 Z 6, 8, 16, 24a, 24b, 25a, 54 und die Vorbehalte der Z 15, 17, 18, 58). Die übrigen Ziffern sind nur als
Katalog mit der verletzten Norm geführt und werden nicht gerechnet.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 366 (`NOR40281314`) und § 367 (`NOR40281315`), beide seit
30. Oktober 2026 (BGBl I Nr. 100/2026); § 366a (`NOR12082639`), seit 19. März 1994; § 367a (`NOR40096374`) und § 368 (`NOR40096375`), seit 27. Februar 2008. Vor diesen
Tagen gibt das Modul keine Antwort; ältere Fassungen sind nicht gelesen.

Zitate:
* **§ 366 GewO 1994:**
  * § 366 Abs 1 Satz 1: „Eine Verwaltungsübertretung, die mit Geldstrafe bis zu 3 600 € zu bestrafen ist, begeht, wer“
  * § 366 Abs 1 Z 1: „ein Gewerbe ausübt, ohne die erforderliche Gewerbeberechtigung erlangt zu haben, und nicht Z 10 oder § 367 Z 8 anzuwenden sind;“
  * § 366 Abs 1 Z 2: „eine genehmigungspflichtige Betriebsanlage (§ 74) ohne die erforderliche Genehmigung errichtet oder betreibt;“
  * § 366 Abs 1 Z 3: „eine genehmigte Betriebsanlage ohne die erforderliche Genehmigung ändert oder nach der Änderung betreibt (§§ 81f);“
  * § 366 Abs 1 Z 3a: „einen Gastgarten entgegen einem Bescheid gemäß § 76a Abs. 4 oder Abs. 5 betreibt;“
  * § 366 Abs 1 Z 3b: „wer nach dem in § 382 Abs. 122 bestimmten Zeitpunkt eine E-Ladestation für elektrisch betriebene Kraftfahrzeuge, eine Photovoltaikanlage oder einen elektrischen Batteriespeicher im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c EABG errichtet, die Gegenstand oder Bestandteil einer gewerblichen Betriebsanlage ist, welche nicht von einem uneingeschränkt im Sinne der §§ 76b Abs. 2 und 80a Abs. 2 zur Ausübung des Gewerbes der Elektrotechnik oder uneingeschränkt zur Ausübung des Gewerbes der Baumeister befugten Gewerbetreibenden geplant und errichtet worden ist;“
  * § 366 Abs 1 Z 4: „entgegen § 69 Abs. 1 oder § 71 Maschinen, Geräte, Ausrüstungen oder deren Teile oder Zubehör in den inländischen Verkehr bringt oder im Inland ausstellt;“
  * § 366 Abs 1 Z 5: „eine Übereinstimmungserklärung gemäß § 71 Abs. 3 abgibt oder ein Zeichen oder eine Plakette gemäß § 71 Abs. 6 anbringt, obwohl die Maschine, das Gerät, die Ausrüstung oder deren Teile oder Zubehör nicht den Anforderungen der gemäß § 71 Abs. 4 erlassenen Verordnungen oder den in der Übereinstimmungserklärung angeführten Bestimmungen einschlägiger Normen entsprechen;“
  * § 366 Abs 1 Z 6: „die Hinweispflicht gemäß § 71 Abs. 7 verletzt;“
  * § 366 Abs 1 Z 6a: „seinen Verpflichtungen gemäß Art. 4 Abs. 1, 3 oder 4, Art. 5 oder Art. 7 der Verordnung (EU) 2019/1020, soweit sie sich auf Produkte beziehen, die unter die Maschinen-Sicherheitsverordnung 2010 – MSV 2010, BGBl. II Nr. 282/2008 in der jeweils geltenden Fassung, sowie die Verordnung des Bundesministers für Wirtschaft und Arbeit über Geräuschemissionen von zur Verwendung im Freien vorgesehenen Geräten und Maschinen, BGBl. II Nr. 249/2001 in der jeweils geltenden Fassung fallen, oder einer Anordnung der Behörde nach § 338 Abs. 9 in sinngemäßer Anwendung des § 7 MING zuwiderhandelt;“
  * § 366 Abs 1 Z 7: „entgegen § 84c nicht alle notwendigen Maßnahmen ergreift, um schwere Unfälle zu verhüten oder deren Folgen für die menschliche Gesundheit und die Umwelt zu begrenzen;“
  * § 366 Abs 1 Z 8: „die Tätigkeit der Versicherungsvermittlung (§ 137 Abs. 1) ausübt, ohne in einem Mitgliedstaat im Sinne der Richtlinie 2002/92/EG eingetragen zu sein, soweit nicht Z 1 zutrifft; dem ist gleich zu halten, wenn eine Tätigkeit der Versicherungsvermittlung ausgeübt wird, obwohl eine Ruhendmeldung im GISA (Versicherungs- und Kreditvermittlerregister) vermerkt worden ist;“
  * § 366 Abs 1 Z 9: „eine Pauschalreise veranstaltet oder eine verbundene Reiseleistung vermittelt, ohne über die erforderliche Reiseleistungsausübungsberechtigung zu verfügen;“
  * § 366 Abs 1 Z 10: „wiederholt ein freies Gewerbe ausübt, ohne die erforderliche Berechtigung zur Ausübung des von der Gewerbelizenz umfassten Gewerbes erlangt zu haben;“
  * § 366 Abs 1 Z 11: „wer in Bescheiden gemäß § 358a Abs. 3 auferlegte Maßnahmen nicht trifft.“
  * § 366 Abs 2: „Abs. 1 Z 1 ist nicht anzuwenden, wenn eine Gewerbeberechtigung, die auf ein an einen Befähigungsnachweis gebundenes Gewerbe lautet, in der Form eines Industriebetriebes ausgeübt wird; desgleichen ist Abs. 1 Z 1 nicht anzuwenden, wenn eine Gewerbeberechtigung, die auf ein in der Form eines Industriebetriebes ausgeübtes Gewerbe lautet, nicht in der Form eines Industriebetriebes ausgeübt wird, sofern in diesem Fall der Gewerbeinhaber den für diese Tätigkeit erforderlichen Befähigungsnachweis erbringt.“
* **§ 366a GewO 1994:**
  * § 366a: „Die Behörden des Bundes, die Gemeinden und die Träger der Sozialversicherung haben das Recht, der Gewerbebehörde diejenigen Daten bekanntzugeben, die für eine allfällige Entziehung der Gewerbeberechtigung (§ 87 Abs. 1 Z 3) im Zusammenhang mit der rechtswidrigen Beschäftigung von Bedeutung sind.“
* **§ 367 GewO 1994:**
  * § 367 Satz 1: „Eine Verwaltungsübertretung, die mit Geldstrafe bis zu 2 180 € zu bestrafen ist, begeht, wer“
  * § 367 Z 1: „trotz der gemäß § 8 Abs. 2 oder 3 oder gemäß § 9 oder gemäß § 16 Abs. 1 bestehenden Verpflichtung zur Bestellung eines Geschäftsführers ein Gewerbe ausübt, ohne die Anzeige gemäß § 39 Abs. 4 über die Bestellung eines dem § 39 Abs. 2 entsprechenden Geschäftsführers erstattet zu haben;“
  * § 367 Z 2: „trotz der gemäß § 8 Abs. 2 oder 3 oder gemäß § 9 oder gemäß § 16 Abs. 1 oder gemäß § 39 Abs. 1 bestehenden Verpflichtung zur Bestellung eines Geschäftsführers eines der im § 95 angeführten Gewerbe ausübt, ohne die Genehmigung der Bestellung eines Geschäftsführers erhalten zu haben;“
  * § 367 Z 3: „entgegen § 21 Abs. 4 die Worte … Meister … , … Meisterbetrieb … oder Worte ähnlichen Inhalts oder ein den betreffenden Betrieb als … Meisterbetrieb … kennzeichnendes Gütesiegel unbefugt verwendet oder bei der Verwendung des Gütesiegels der Verordnung gemäß § 21 Abs. 4 zuwiderhandelt;“
  * § 367 Z 4: „entgegen § 22 Abs. 3 die Worte … staatlich geprüft … bzw. … staatlich geprüfte … oder Worte ähnlichen Inhalts oder ein das betreffende als … staatlich geprüft … kennzeichnendes Gütesiegel unbefugt verwendet oder bei Verwendung des Gütesiegels der Verordnung gemäß § 22 Abs. 3 zuwiderhandelt;“
  * § 367 Z 5: „sich für die Ausübung eines Gewerbes eines Geschäftsführers bedient, der nicht mehr den im § 39 Abs. 2 festgelegten Voraussetzungen entspricht;“
  * § 367 Z 6: „die Funktion des Geschäftsführers entgegen § 39 Abs. 2 dritter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 399/1988 bei mehr als zwei verschiedenen Gewerbetreibenden ausübt, soweit für Personen, die am 1. Juli 1993 als Geschäftsführer bestellt waren, die Bestimmung des § 39 Abs. 2 dritter Satz in der Fassung des Bundesgesetzes BGBl. Nr. 399/1988 weiterhin anzuwenden ist;“
  * § 367 Z 7: „sich für die Ausübung eines Gewerbes eines Geschäftsführers bedient, der sich entgegen § 39 Abs. 3 nicht im Betrieb entsprechend betätigt;“
  * § 367 Z 8: „ein freies Gewerbe ausübt, ohne die erforderliche Berechtigung zur Ausübung des von der Gewerbelizenz umfassten Gewerbes erlangt zu haben und nicht § 366 Abs. 1 Z 10 anzuwenden ist;“
  * § 367 Z 9: „ein Fortbetriebsrecht für ein Gewerbe ausübt, ohne die gemäß § 41 Abs. 4 erforderliche Bestellung eines Geschäftsführers angezeigt zu haben;“
  * § 367 Z 10: „in den Fällen der §§ 107 Abs. 6, 125 Abs. 5, 132 Abs. 2 und 147 Abs. 1 ein Gewerbe trotz Untersagung in einer weiteren Betriebsstätte oder im neuen Standort ausübt;“
  * § 367 Z 11: „sich für die Ausübung eines Gewerbes in einer weiteren Betriebsstätte eines Filialgeschäftsführers bedient, der entgegen § 47 Abs. 2 nicht mehr seinen Wohnsitz im Inland hat oder nicht mehr in der Lage ist, sich in der weiteren Betriebsstätte entsprechend zu betätigen;“
  * § 367 Z 14: „mit den im § 50 Abs. 2 genannten oder durch auf Grund des § 50 Abs. 3 erlassene Verordnungen bezeichneten Waren entgegen diesen Bestimmungen den Versandhandel ausübt oder solche aus eigener Erzeugung stammende Waren oder zugekaufte Waren in der Art des Versandhandels an Letztverbraucher absetzt;“
  * § 367 Z 15: „ein Gewerbe mittels Automaten entgegen § 52 Abs. 2 oder entgegen den Bestimmungen einer Verordnung gemäß § 52 Abs. 3 oder 4 ausübt, wenn nicht der Tatbestand des § 366 Abs. 1 Z 1 oder § 366 Abs. 1 Z 10 oder § 367 Z 8 gegeben ist;“
  * § 367 Z 16: „ein Gewerbe in einer weiteren Betriebsstätte oder in einem neuen Standort ausübt, ohne die Anzeige gemäß § 46 Abs. 2 rechtzeitig erstattet zu haben;“
  * § 367 Z 17: „ein Gewerbe unzulässigerweise im Umherziehen von Ort zu Ort oder von Haus zu Haus ausübt, auch wenn hiebei fortwährend Anzeigen über die Verlegung des Betriebes in die wechselnden Standorte erstattet werden und nicht der Tatbestand des § 366 Abs. 1 Z 1 oder § 366 Abs. 1 Z 10 oder § 367 Z 8 gegeben ist;“
  * § 367 Z 18: „das den Bestimmungen der §§ 53 oder 53a unterliegende Feilbieten im Umherziehen von Ort zu Ort und von Haus zu Haus entgegen den Bestimmungen der §§ 53 oder 53a ausübt, wenn nicht der Tatbestand des § 366 Abs. 1 Z 1 oder § 366 Abs. 1 Z 10 oder § 367 Z 8 gegeben ist;“
  * § 367 Z 19: „als Land- und Forstwirt in seinem land- und forstwirtschaftlichen Betrieb hervorgebrachte Erzeugnisse entgegen den Bestimmungen des § 53 Abs. 5 im Umherziehen von Ort zu Ort oder von Haus zu Haus feilbietet;“
  * § 367 Z 20: „die Bestimmungen über das Sammeln und die Entgegennahme von Bestellungen (§§ 54, 57 bis 59, 61 und 133 Abs. 4) oder die Bestimmungen der auf Grund der §§ 54 Abs. 2 oder 57 Abs. 2 erlassenen Verordnungen nicht einhält;“
  * § 367 Z 20a: „eine Werbeveranstaltung durchführt, obwohl diese von der Behörde untersagt wurde oder die Anzeige gemäß § 57 Abs. 5 nicht erstattet wurde;“
  * § 367 Z 20b: „eine Werbeveranstaltung anbietet, obwohl das Anbieten von der Behörde gemäß § 57 Abs. 7a untersagt wurde oder die Anzeige gemäß § 57 Abs. 5 zweiter Satz nicht erstattet wurde;“
  * § 367 Z 21: „die Bestimmungen des § 68 Abs. 1 über die Führung des Bundeswappens nicht einhält oder das Verbot der Führung des Bundeswappens nach § 68 Abs. 5 nicht befolgt;“
  * § 367 Z 22: „die Bestimmungen von gemäß § 69 Abs. 1 oder 2 erlassenen Verordnungen oder die gemäß § 69 Abs. 4 erlassenen Aufträge eines Bescheides nicht einhält;“
  * § 367 Z 23: „entgegen den Bestimmungen von gemäß § 70 Abs. 1 erlassenen Verordnungen Arbeiten von Personen ausführen läßt, die nicht die für diese Arbeiten festgelegte fachliche Befähigung nachweisen können;“
  * § 367 Z 24: „entgegen § 72 Abs. 1 Maschinen oder Geräte in den inländischen Verkehr bringt oder die Bestimmungen der gemäß § 72 Abs. 2 erlassenen Verordnungen nicht einhält;“
  * § 367 Z 24a: „entgegen § 76a Abs. 3 den Betrieb des Gastgartens nicht anzeigt;“
  * § 367 Z 24b: „wer eine E-Ladestation für elektrisch betriebene Kraftfahrzeuge, eine Photovoltaikanlage oder einen elektrischen Batteriespeicher im Sinne des Anhangs 1 Z 16 lit. c oder Z 17 lit. c EABG betreibt, die Gegenstand oder Bestandteil einer gewerblichen Betriebsanlage ist, und für welche entgegen §§ 76b Abs. 3, 80a Abs. 3 oder 376 Z 73 keine Überprüfung durchgeführt worden ist, oder für welche entgegen §§ 76b Abs. 4, 80a Abs. 4 oder 376 Z 73 der Prüfbericht und die Dokumentation oder die Ausführungsbestätigung nicht zur jederzeitigen Einsichtnahme durch die Behörde bereitgehalten wird;“
  * § 367 Z 24c: „entgegen § 81b Abs. 1 die Mitteilung nicht erstattet oder die zur Anpassung an den Stand der Technik erforderlichen Anpassungsmaßnahmen nicht trifft;“
  * § 367 Z 24d: „entgegen § 81d Abs. 1 die Behörde nicht informiert oder die erforderlichen Maßnahmen nicht ergreift;“
  * § 367 Z 25: „Gebote oder Verbote von gemäß § 82 Abs. 1 oder § 84m erlassenen Verordnungen nicht befolgt oder die gemäß den Bestimmungen der §§ 74 bis 83 und 359b in Bescheiden vorgeschriebenen Auflagen oder Aufträge nicht einhält;“
  * § 367 Z 25a: „die Prüfbescheinigung gemäß § 82b nicht, unvollständig oder mit unrichtigen Angaben erstellt;“
  * § 367 Z 26: „den Bestimmungen des § 338 zuwiderhandelt;“
  * § 367 Z 27: „die gemäß § 84 in Bescheiden vorgeschriebenen Aufträge nicht einhält;“
  * § 367 Z 28: „das im § 92 Abs. 1 festgelegte Verbot der Ausübung eines Gewerbes oder des Betriebes einer gewerblichen Betriebsanlage nicht befolgt;“
  * § 367 Z 31: „höhere Entgelte als die in den gemäß § 101 Abs. 4 und § 125 Abs. 1 erlassenen Höchsttarifen festgelegten Entgelte verlangt oder annimmt;“
  * § 367 Z 33: „Arbeitnehmer beschäftigt, die nicht die gemäß § 32 Abs. 1 Z 9, Abs. 2 und 3, § 98 Abs. 1, § 99 Abs. 2, § 104 Abs. 5, § 106 Abs. 4, § 108 Abs. 7, § 116 Abs. 5, § 119 Abs. 3, § 130 Abs. 8, § 137b Abs. 1 erforderliche Eignung besitzen;“
  * § 367 Z 35: „entgegen der Bestimmung des § 112 Abs. 5 Alkohol ausschenkt;“
  * § 367 Z 36: „die Bestimmungen des § 112 Abs. 2 oder Gebote oder Verbote von auf Grund des § 112 Abs. 2 erlassenen Verordnungen nicht befolgt;“
  * § 367 Z 37: „bei der Ausübung des Altwarenhandels oder bei der Ausübung des Handels mit Antiquitäten und Kunstgegenständen die Bestimmungen des § 154 Abs. 2 nicht befolgt;“
  * § 367 Z 39: „die in den §§ 151 und 152 festgelegten Gebote oder Verbote nicht befolgt;“
  * § 367 Z 40: „Forderungen entgegen den Vorschriften des § 118 Abs. 2 oder 3 einzieht;“
  * § 367 Z 42: „entgegen § 126 Abs. 4 keine Vorsorge für einen geeigneten Reisebetreuer trifft;“
  * § 367 Z 43: „bei der Ausübung des Gewerbes der Pfandleiher sich keiner dem § 155 Abs. 2 entsprechenden Geschäftsordnung bedient oder diese nicht ersichtlich macht oder das Gewerbe vor Genehmigung der Geschäftsordnung ausübt oder den Pflichten des § 155 Abs. 3 nicht nachkommt;“
  * § 367 Z 44: „sich bei Vornahme öffentlicher Versteigerungen (§ 117 Abs. 2 Z 6, § 158 Abs. 1) keiner dem § 158 Abs. 3 entsprechenden Geschäftsordnung bedient oder diese nicht ersichtlich macht;“
  * § 367 Z 45: „den Betrieb eines Waffengewerbes entgegen § 141 Abs. 2 nicht einstellt;“
  * § 367 Z 46: „bei der Ausübung eines Waffengewerbes die gemäß § 143 Abs. 1 und 2 erlassenen Verordnungen oder die gemäß § 143 Abs. 3 erster Satz erlassenen Aufträge eines Bescheides nicht einhält;“
  * § 367 Z 47: „bei der Ausübung eines Waffengewerbes die Bestimmungen des § 139 Abs. 3 oder 4 oder des § 144 Abs. 4 nicht einhält;“
  * § 367 Z 49: „gegen die Verschwiegenheitspflicht gemäß § 119 Abs. 4 oder § 130 Abs. 5 oder § 155 Abs. 2 oder § 160 Abs. 1 verstößt,“
  * § 367 Z 50: „Arbeitnehmer beschäftigt, die nicht die gemäß den §§ 106 Abs. 4, 116 Abs. 5 oder 130 Abs. 8 erforderliche Zuverlässigkeit besitzen;“
  * § 367 Z 51: „der Verpflichtung gemäß § 106 Abs. 5, § 116 Abs. 6 oder § 130 Abs. 9 zur Vorlage des Personalverzeichnisses oder zur Anzeige von Änderungen dieses Verzeichnisses nicht rechtzeitig nachgekommen ist;“
  * § 367 Z 52: „bei der Ausübung des Bewachungsgewerbes Uniformen entgegen § 129 Abs. 6 gebraucht;“
  * § 367 Z 54: „ohne sein Verhalten durch triftige Gründe rechtfertigen zu können, sich durch einen anderen eine Tätigkeit besorgen läßt oder einen anderen zu einer Tätigkeit veranlaßt, obwohl er wissen mußte, daß der andere durch die Ausübung dieser Tätigkeit eine Verwaltungsübertretung nach § 366 Abs. 1 Z 1 oder § 366 Abs. 1 Z 10 oder § 367 Z 8 begeht, oder dies nach seinem Beruf oder seiner Beschäftigung bei Anwendung entsprechender Aufmerksamkeit wissen konnte, und zwar auch dann, wenn der andere nicht strafbar ist;“
  * § 367 Z 55: „entgegen § 84d Abs. 1, Abs. 2, Abs. 3 oder Abs. 4 der Behörde nicht fristgerecht Mitteilung macht;“
  * § 367 Z 56: „entgegen § 84d Abs. 5 Mitteilungen an die Behörde unterlässt oder diese nicht aktualisiert,“
  * § 367 Z 57: „entgegen § 84e Abs. 1 und Abs. 2 ein Konzept zur Verhütung schwerer Unfälle oder eine Änderung des Konzeptes zur Verhütung schwerer Unfälle nicht ausarbeitet, verwirklicht und zur Einsichtnahme durch die Behörde bereithält;“
  * § 367 Z 57a: „Gebote oder Verbote nicht einhält, die in den im § 84r Abs. 1 und 2 angeführten Vorschriften festgelegt sind;“
  * § 367 Z 58: „den Bestimmungen der §§ 136a bis 138 zuwiderhandelt, soweit nicht § 366 Abs. 1 Z 1 vorliegt;“
  * § 367 Z 59: „den Bestimmungen der Art. 3, 5, 10, 11, 14, 18, 22, 23, 24, 25, 26, 29, 33, 34, 50 und 71 der Verordnung (EU) 2019/1238 im Zusammenwirken mit der Delegierten Verordnung (EU) 2021/473 sowie der Delegierten Verordnungen (EU) 2021/895, (EU) 2021/896 und der Durchführungsverordnung (EU) 2021/897 und etwaiger sonstiger auf diesen Grundlagen in Verordnungsform erlassener delegierter Rechtsakte oder Durchführungsrechtsakte der Europäischen Kommission zuwiderhandelt.“
* **§ 367a GewO 1994:**
  * § 367a: „Eine Verwaltungsübertretung, die mit Geldstrafe von mindestens 180 Euro bis zu 3 600 Euro zu bestrafen ist, begeht, wer entgegen der Bestimmung des § 114 Alkohol ausschenkt oder abgibt oder ausschenken oder abgeben lässt.“
* **§ 368 GewO 1994:**
  * § 368: „Eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 1 090 Euro zu bestrafen ist, begeht, wer andere als in den §§ 366, 367 und 367a genannte Gebote oder Verbote dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen oder der Bescheide, die auf Grund der Bestimmungen dieses Bundesgesetzes oder auf Grund dieses Bundesgesetzes erlassener Verordnungen ergangen sind, nicht einhält.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze, abgefragt nach der Norm (Volltext der Rechtssätze, nicht die Entscheidungstexte): § 366 164 Treffer (20 neueste gelesen), § 367 111 (10), § 367a 26 (10),
§ 368 31 (10). Eine Suche nach ‚wiederholt‘ zu § 366 gab einen Treffer, zu § 87, nicht zum Begriff in Z 10. Keine Ablehnungsbeschlüsse und keine Landesverwaltungsgerichte abgefragt.

* VwGH 3. 3. 2020, Ro 2019/04/0012 (`ECLI:AT:VWGH:2020:RO2019040012.J03`, `.J04`): § 368 ist ein Auffangtatbestand, der nur das Tatbild betrifft; zwischen § 366 und § 368 besteht keine Spezialität.
* VwGH 23. 8. 2024, Ra 2024/04/0326 (`ECLI:AT:VWGH:2024:RA2024040326.L07`): § 366 Abs 1 Z 1 ist ein fortgesetztes Delikt, die Verjährung läuft ab dem Ende.
* VwGH 15. 4. 2026, Ra 2026/04/0008: zum Automatenvertrieb von Alkohol (§ 52 Abs 2) unter § 367 Z 15.
* VwGH 30. 9. 2026, Ro 2026/04/0085 (`ECLI:AT:VWGH:2026:RO2026040085.J01`): § 367a setzt tatsächliches Ausschenken oder Abgeben voraus, eine bloße Gefahr genügt nicht. Zur Fassung des
  § 114 vor dem 30. Oktober 2026; dort hat der VwGH auch gesagt, dass die Pflicht zur Altersfeststellung (§ 114 Satz 2) nicht gesondert nach § 368 strafbar ist (`.J06`).

## Spannungen

### § 366 Abs 1 Z 8 verweist auf eine aufgehobene Richtlinie

**Art:** Unionsrecht

`z8Erfuellt`: Der Wortlaut verlangt die Eintragung in einem Mitgliedstaat im Sinne der Richtlinie 2002/92/EG. Diese Richtlinie wurde durch die Richtlinie (EU) 2016/97 ersetzt. Ob der
Verweis als Verweis auf die Nachfolgerin zu lesen ist, sagt die Gewerbeordnung nicht; das Modell nimmt die Eintragung als Eingabe. Amtliche Materialien sind nicht gelesen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 367 Z 49 nennt unter den Verschwiegenheitspflichten § 155 Abs 2; dieser Absatz regelt die Geschäftsordnung der Pfandleiher, das Stillschweigen steht in § 155 Abs 3 Z 3, und Z 43 erfasst die Pflichten des
  § 155 Abs 3 ohnehin. So steht es schon im Bundesgesetzblatt (BGBl I Nr. 111/2002). Das Modell lässt Z 49 auf die im Text genannten Stellen verweisen (`norm`) und rechnet keine Rechtsfolge daraus. Siehe die Seite zu den Fehlern.

## Befunde

* **Wer ein reglementiertes Gewerbe ohne Berechtigung ausübt, kann mit bis zu 3 600 Euro bestraft werden (`unbefugt_reglementiert`, `rahmen_je_bestimmung`).**
* **Beim freien Gewerbe ist der erste Verstoß milder geahndet als der wiederholte (`freies_gewerbe_einmal_und_wiederholt`): einmal § 367 Z 8 (bis 2 180 Euro), wiederholt § 366 Abs 1 Z 10.**
* **Ein Industriebetrieb entkommt unter Umständen der Strafe für die fehlende Berechtigung (`industrie_ausnahme`).**
* **Für Verstöße, die in keiner der drei Bestimmungen stehen, bleibt der Auffangtatbestand des § 368 (`auffang_nur_subsidiaer`).**

## Annahmen

* Ob eine Berechtigung die Tätigkeit deckt, ob jemand eine Gewerbelizenz hat und ob ein Verstoß wiederholt ist, sind Eingaben; ‚wiederholt‘ ist eine Wertung, weil die Stelle keine Zahl nennt und keine
  Rechtsprechung dazu gefunden wurde.
* Fehlt bei einem freien Gewerbe auch die Gewerbelizenz, wendet das Modell § 366 Abs 1 Z 1 an, weil Z 10 und § 367 Z 8 von der ‚von der Gewerbelizenz umfassten‘ Berechtigung sprechen.

## Nicht modelliert

* Die Tatbilder der Ziffern, die nur als Katalog geführt werden (`Z366.norm`, `Z367.norm`), werden nicht gerechnet; ihre Voraussetzungen stehen in den genannten Normen. Bei § 367 Z 15, 17, 18 und 58 rechnet das Modell nur den Vorbehalt (`trittZurueck`).
* @nicht-modelliert 10007517/p366/abs1/z2: Nur Katalog (genehmigungspflichtige Betriebsanlage ohne Genehmigung).
* @nicht-modelliert 10007517/p366/abs1/z3: Nur Katalog (Änderung ohne Genehmigung).
* @nicht-modelliert 10007517/p366/abs1/z3a: Nur Katalog (Gastgarten entgegen Bescheid).
* @nicht-modelliert 10007517/p366/abs1/z4: Nur Katalog (Inverkehrbringen von Maschinen).
* @nicht-modelliert 10007517/p366/abs1/z5: Nur Katalog (Übereinstimmungserklärung oder Zeichen).
* @nicht-modelliert 10007517/p366/abs1/z6: Nur Katalog (Hinweispflicht nach § 71 Abs 7).
* @nicht-modelliert 10007517/p366/abs1/z6a: Nur Katalog (Verpflichtungen nach der Verordnung (EU) 2019/1020).
* @nicht-modelliert 10007517/p366/abs1/z7: Nur Katalog (Maßnahmen gegen schwere Unfälle).
* @nicht-modelliert 10007517/p366/abs1/z9: Nur Katalog (Reiseleistungen ohne Berechtigung).
* @nicht-modelliert 10007517/p366/abs1/z11: Nur Katalog (Maßnahmen nach § 358a Abs 3 nicht getroffen).
* @nicht-modelliert 10007517/p367/z1: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z2: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z3: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z4: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z5: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z7: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z9: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z10: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z11: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z14: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z19: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z20: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z20a: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z20b: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z21: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z22: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z23: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z24: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z24c: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z24d: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z25: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z26: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z27: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z28: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z31: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z33: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z35: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z36: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z37: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z39: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z40: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z42: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z43: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z44: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z45: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z46: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z47: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z49: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z50: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z51: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z52: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z55: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z56: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z57: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z57a: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* @nicht-modelliert 10007517/p367/z59: Nur Katalog (`Z367.norm`), Tatbild nicht gerechnet.
* Die Strafbarkeit selbst (Verschulden, Verjährung, Kumulation) richtet sich nach dem VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 366 bis 368 GewO (Verwaltungsübertretungen, Strafrahmen, Daten an die Gewerbebehörde) | `unbefugt_reglementiert`, `freies_gewerbe_einmal_und_wiederholt`, `auffang_nur_subsidiaer`, `rahmen_je_bestimmung`

namespace AustrianLawLean.GewO.Strafen366

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 366 und 367. -/
def fassung366 : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des § 366a. -/
def fassung366a : Datum := ⟨1994, 3, 19⟩
/-- Beginn der gelesenen Fassung der §§ 367a und 368. -/
def fassung367a : Datum := ⟨2008, 2, 27⟩

/-! ## Die Ziffern -/

/-- Die Ziffern des § 366 Abs 1. -/
inductive Z366 where
  | z1 | z2 | z3 | z3a | z3b | z4 | z5 | z6 | z6a | z7 | z8 | z9 | z10 | z11
  deriving DecidableEq, Repr

/-- Die Ziffern des § 367 (die aufgehobenen Z 12, 13, 29, 30, 32, 34, 38, 41, 48 und 53 fehlen). -/
inductive Z367 where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7 | z8 | z9 | z10 | z11 | z14 | z15 | z16 | z17 | z18 | z19 | z20 | z20a | z20b
  | z21 | z22 | z23 | z24 | z24a | z24b | z24c | z24d | z25 | z25a | z26 | z27 | z28 | z31 | z33 | z35 | z36 | z37
  | z39 | z40 | z42 | z43 | z44 | z45 | z46 | z47 | z49 | z50 | z51 | z52 | z54 | z55 | z56 | z57 | z57a | z58 | z59
  deriving DecidableEq, Repr

/-- **§ 366 Abs 1:** Die verletzte Norm je Ziffer (Katalog; Bedingungen dort, hier nicht gerechnet). -/
def Z366.norm : Z366 → String
  | .z1 => "Gewerbeberechtigung (Z 1 nennt keine Bestimmung)"
  | .z2 => "§ 74"
  | .z3 => "§§ 81f"
  | .z3a => "§ 76a Abs 4 oder 5"
  | .z3b => "§§ 76b Abs 2, 80a Abs 2"
  | .z4 => "§§ 69 Abs 1, 71"
  | .z5 => "§ 71 Abs 3, 4, 6"
  | .z6 => "§ 71 Abs 7"
  | .z6a => "VO (EU) 2019/1020, § 338 Abs 9"
  | .z7 => "§ 84c"
  | .z8 => "§ 137 Abs 1"
  | .z9 => "Reiseleistungsausübungsberechtigung"
  | .z10 => "freies Gewerbe, Gewerbelizenz"
  | .z11 => "§ 358a Abs 3"

/-- **§ 367:** Die verletzte Norm je Ziffer (Katalog; Bedingungen dort, hier nicht gerechnet). Module: § 76a in `GewO.Gastgarten76a`, § 82b in `GewO.Pruefung82b`, § 46 in `GewO.Betriebsstaetten46`,
    §§ 111 bis 114 in `GewO.Gastgewerbe111`, § 69 in `GewO.Schutz69`. -/
def Z367.norm : Z367 → String
  | .z1 => "§§ 8 Abs 2, 3, 9, 16 Abs 1, 39 Abs 2, 4"
  | .z2 => "§§ 8 Abs 2, 3, 9, 16 Abs 1, 39 Abs 1, 95"
  | .z3 => "§ 21 Abs 4"
  | .z4 => "§ 22 Abs 3"
  | .z5 => "§ 39 Abs 2"
  | .z6 => "§ 39 Abs 2 dritter Satz in der Fassung BGBl 399/1988"
  | .z7 => "§ 39 Abs 3"
  | .z8 => "freies Gewerbe ohne Berechtigung"
  | .z9 => "§ 41 Abs 4"
  | .z10 => "§§ 107 Abs 6, 125 Abs 5, 132 Abs 2, 147 Abs 1"
  | .z11 => "§ 47 Abs 2"
  | .z14 => "§ 50 Abs 2, 3"
  | .z15 => "§ 52 Abs 2 bis 4"
  | .z16 => "§ 46 Abs 2"
  | .z17 => "Ausübung im Umherziehen"
  | .z18 => "§§ 53, 53a"
  | .z19 => "§ 53 Abs 5"
  | .z20 => "§§ 54, 57 bis 59, 61, 133 Abs 4"
  | .z20a => "§ 57 Abs 5"
  | .z20b => "§ 57 Abs 5, 7a"
  | .z21 => "§ 68 Abs 1, 5"
  | .z22 => "§ 69 Abs 1, 2, 4"
  | .z23 => "§ 70 Abs 1"
  | .z24 => "§ 72 Abs 1, 2"
  | .z24a => "§ 76a Abs 3"
  | .z24b => "§§ 76b Abs 3, 4, 80a Abs 3, 4, 376 Z 73"
  | .z24c => "§ 81b Abs 1"
  | .z24d => "§ 81d Abs 1"
  | .z25 => "§§ 74 bis 83, 82 Abs 1, 84m, 359b"
  | .z25a => "§ 82b"
  | .z26 => "§ 338"
  | .z27 => "§ 84"
  | .z28 => "§ 92 Abs 1"
  | .z31 => "§§ 101 Abs 4, 125 Abs 1"
  | .z33 => "§§ 32 Abs 1 Z 9, Abs 2, 3, 98 Abs 1, 99 Abs 2, 104 Abs 5, 106 Abs 4, 108 Abs 7, 116 Abs 5, 119 Abs 3, 130 Abs 8, 137b Abs 1"
  | .z35 => "§ 112 Abs 5"
  | .z36 => "§ 112 Abs 2"
  | .z37 => "§ 154 Abs 2"
  | .z39 => "§§ 151, 152"
  | .z40 => "§ 118 Abs 2, 3"
  | .z42 => "§ 126 Abs 4"
  | .z43 => "§ 155 Abs 2, 3"
  | .z44 => "§§ 117 Abs 2 Z 6, 158 Abs 1, 3"
  | .z45 => "§ 141 Abs 2"
  | .z46 => "§ 143 Abs 1 bis 3"
  | .z47 => "§§ 139 Abs 3, 4, 144 Abs 4"
  | .z49 => "§§ 119 Abs 4, 130 Abs 5, 155 Abs 2, 160 Abs 1"
  | .z50 => "§§ 106 Abs 4, 116 Abs 5, 130 Abs 8"
  | .z51 => "§§ 106 Abs 5, 116 Abs 6, 130 Abs 9"
  | .z52 => "§ 129 Abs 6"
  | .z54 => "§ 366 Abs 1 Z 1, Z 10, § 367 Z 8 durch einen anderen"
  | .z55 => "§ 84d Abs 1 bis 4"
  | .z56 => "§ 84d Abs 5"
  | .z57 => "§ 84e Abs 1, 2"
  | .z57a => "§ 84r Abs 1, 2"
  | .z58 => "§§ 136a bis 138"
  | .z59 => "VO (EU) 2019/1238"

/-- Die vier Strafbestimmungen. -/
inductive Bestimmung where
  | p366 | p367 | p367a | p368
  deriving DecidableEq, Repr

/-- Der Strafrahmen in Cent; `mindestCent = 0`, wo keine Mindeststrafe genannt ist. -/
structure Rahmen where
  mindestCent : Nat
  hoechstCent : Nat
  deriving DecidableEq, Repr

/-- **Die Strafrahmen** (ohne Beschränkung auf Geldstrafen anderer Gesetze).
    * @key 10007517/p366/abs1/satz1
    * @key 10007517/p367/t1/satz1
    * @key 10007517/p367a/t1
    * @key 10007517/p368/t1 -/
def strafrahmen (tag : Datum) (b : Bestimmung) : Option Rahmen :=
  seit (match b with | .p366 | .p367 => fassung366 | .p367a | .p368 => fassung367a) tag
    (match b with
     | .p366 => ⟨0, 360000⟩
     | .p367 => ⟨0, 218000⟩
     | .p367a => ⟨18000, 360000⟩
     | .p368 => ⟨0, 109000⟩)

/-! ## Gewerbe ohne Berechtigung -/

/-- Art des ausgeübten Gewerbes. -/
inductive Gewerbeart where
  | reglementiert
  | frei
  deriving DecidableEq, Repr

/-- Die Ausübung eines Gewerbes. -/
structure Ausuebung where
  art : Gewerbeart
  /-- Die erforderliche Gewerbeberechtigung für diese Tätigkeit liegt vor. -/
  berechtigt : Bool
  /-- Es besteht eine Gewerbelizenz (§ 38 Abs 2), die die Tätigkeit nicht umfasst oder für die nicht die Berechtigung erlangt wurde. -/
  gewerbelizenz : Bool
  /-- Die unbefugte Ausübung geschieht wiederholt. -/
  wiederholt : Wertung

/-- Das Ergebnis zur unbefugten Ausübung. -/
inductive Unbefugt where
  | keinVerstoss
  | nach366 (z : Z366)
  | nach367 (z : Z367)
  | offen
  deriving DecidableEq, Repr

/-- **Welche Strafbestimmung?** Ein reglementiertes Gewerbe ohne Berechtigung: § 366 Abs 1 Z 1; ein freies Gewerbe mit Gewerbelizenz: einmal § 367 Z 8, wiederholt § 366 Abs 1 Z 10.
    * @key 10007517/p366/abs1/z1
    * @key 10007517/p366/abs1/z10
    * @key 10007517/p367/z8 -/
def unbefugt (tag : Datum) (a : Ausuebung) : Option Unbefugt :=
  seit fassung366 tag
    (if a.berechtigt then .keinVerstoss
     else match a.art with
       | .reglementiert => .nach366 .z1
       | .frei =>
         if a.gewerbelizenz then
           match a.wiederholt with
           | .ja => .nach366 .z10
           | .nein => .nach367 .z8
           | .offen => .offen
         else .nach366 .z1)

/-- Die zwei Fälle des § 366 Abs 2. -/
inductive Industriefall where
  /-- Die Berechtigung lautet auf ein an einen Befähigungsnachweis gebundenes Gewerbe. -/
  | befaehigungsgebunden (alsIndustriebetrieb : Bool)
  /-- Die Berechtigung lautet auf ein in Industrieform ausgeübtes Gewerbe. -/
  | industrieberechtigung (alsIndustriebetrieb : Bool) (befaehigungsnachweis : Wertung)
  deriving DecidableEq, Repr

/-- **§ 366 Abs 2:** Ist § 366 Abs 1 Z 1 nicht anzuwenden? `nein` heißt nur: diese Ausnahme greift nicht.
    * @key 10007517/p366/abs2 -/
def industrieAusnahme (tag : Datum) (f : Industriefall) : Option Wertung :=
  seit fassung366 tag
    (match f with
     | .befaehigungsgebunden i => Wertung.ofBool i
     | .industrieberechtigung i n => if i then .nein else n)

/-- **§ 366 Abs 1 Z 8:** Versicherungsvermittlung ohne Eintragung (oder trotz eingetragener Ruhendmeldung), soweit nicht Z 1 gilt.
    * @key 10007517/p366/abs1/z8 -/
def z8Erfuellt (tag : Datum) (vermittelt eingetragenInMitgliedstaat ruhendVermerkt z1Trifft : Bool) : Option Bool :=
  seit fassung366 tag (vermittelt && !z1Trifft && (!eingetragenInMitgliedstaat || ruhendVermerkt))

/-- Eine Ladestation, Photovoltaikanlage oder ein Batteriespeicher, der errichtet wird (§ 366 Abs 1 Z 3b). -/
structure Errichtung3b where
  /-- Errichtet wird ein Gerät im Sinne der Stelle (E-Ladestation, Photovoltaikanlage oder Batteriespeicher nach Anhang 1 Z 16 lit c oder Z 17 lit c EABG). -/
  erfasstesGeraet : Bool
  /-- Gegenstand oder Bestandteil einer gewerblichen Betriebsanlage. -/
  teilDerBetriebsanlage : Bool
  /-- Geplant und errichtet von einem uneingeschränkt zur Elektrotechnik oder zum Baumeistergewerbe befugten Gewerbetreibenden. -/
  vonBefugtemGeplantUndErrichtet : Bool

/-- **§ 366 Abs 1 Z 3b:** Errichtung ohne Planung und Errichtung durch Befugte. `errichtet` ist der Tag der Errichtung.
    Die Bedingung ‚nach dem in § 382 Abs. 122 bestimmten Zeitpunkt‘ ist für jeden Tag der gelesenen Fassung (ab 30. Oktober 2026) erfüllt, nach dem Wortlaut (19. Mai 2026) wie nach
    der anderen Lesart mit § 382 Abs 123 (29. Oktober 2026); deshalb steht kein eigener Vergleich in der Funktion (`zeitbedingung_3b_erfuellt`).
    * @key 10007517/p366/abs1/z3b -/
def z3bErfuellt (errichtet : Datum) (e : Errichtung3b) : Option Bool :=
  seit fassung366 errichtet (e.erfasstesGeraet && e.teilDerBetriebsanlage && !e.vonBefugtemGeplantUndErrichtet)

/-! ## Bedingte Ziffern des § 367 -/

/-- **§ 367 Z 6:** Alte Geschäftsführer (am 1. Juli 1993 bestellt) bei mehr als zwei Gewerbetreibenden.
    * @key 10007517/p367/z6 -/
def z6Erfuellt (tag : Datum) (amStichtag1993Bestellt : Bool) (gewerbetreibende : Nat) : Option Bool :=
  seit fassung366 tag (amStichtag1993Bestellt && decide (2 < gewerbetreibende))

/-- Eine Ladestation, Photovoltaikanlage oder ein Batteriespeicher (§ 367 Z 24b). -/
structure Anlage24b where
  betreibt : Bool
  /-- Gegenstand oder Bestandteil einer gewerblichen Betriebsanlage. -/
  teilDerBetriebsanlage : Bool
  /-- Die Überprüfung nach §§ 76b Abs 3, 80a Abs 3 oder 376 Z 73 fehlt. -/
  ueberpruefungFehlt : Bool
  /-- Prüfbericht, Dokumentation oder Ausführungsbestätigung werden nicht zur Einsicht bereitgehalten. -/
  unterlagenNichtBereit : Bool

/-- **§ 367 Z 24b:** Betrieb ohne Überprüfung oder ohne bereitgehaltene Unterlagen.
    * @key 10007517/p367/z24b -/
def z24bErfuellt (tag : Datum) (a : Anlage24b) : Option Bool :=
  seit fassung366 tag (a.betreibt && a.teilDerBetriebsanlage && (a.ueberpruefungFehlt || a.unterlagenNichtBereit))

/-- Wer einen anderen eine Tätigkeit besorgen lässt (§ 367 Z 54). -/
structure Veranlassung where
  /-- Lässt sich besorgen oder veranlasst dazu. -/
  veranlasst : Bool
  triftigeGruende : Wertung
  /-- Er musste wissen, dass der andere dadurch eine Übertretung nach § 366 Abs 1 Z 1 oder Z 10 oder § 367 Z 8 begeht. -/
  wissenMuessen : Wertung
  /-- Er konnte es nach Beruf oder Beschäftigung bei entsprechender Aufmerksamkeit wissen. -/
  nachBerufWissenKoennen : Wertung

/-- **§ 367 Z 54:** Auch der Auftraggeber von Schwarzarbeit ist strafbar, ohne triftige Gründe; ob der andere strafbar ist, spielt keine Rolle (der Begriff kommt darum nicht vor).
    * @key 10007517/p367/z54 -/
def z54Erfuellt (tag : Datum) (v : Veranlassung) : Option Wertung :=
  seit fassung366 tag
    (Wertung.und (Wertung.ofBool v.veranlasst)
      (Wertung.und (Wertung.nicht v.triftigeGruende) (Wertung.oder v.wissenMuessen v.nachBerufWissenKoennen)))

/-! ## Vorbehalte: wann eine Ziffer des § 367 zurücktritt -/

/-- Eine schon erfüllte Ziffer. -/
inductive Schon where
  | z366_1 | z366_10 | z367_8
  deriving DecidableEq, Repr

/-- **§ 367 Z 15, 17, 18 und 58:** Die Ziffer tritt zurück, wenn der Tatbestand der unbefugten Ausübung gegeben ist (bei Z 58 nur § 366 Abs 1 Z 1).
    * @key 10007517/p367/z15
    * @key 10007517/p367/z17
    * @key 10007517/p367/z18
    * @key 10007517/p367/z58 -/
def trittZurueck (tag : Datum) (z : Z367) (s : Schon) : Option Bool :=
  seit fassung366 tag
    (match z, s with
     | .z15, _ => true
     | .z17, _ => true
     | .z18, _ => true
     | .z58, .z366_1 => true
     | _, _ => false)

/-! ## Die Verknüpfung mit anderen Modulen -/

/-- **§ 367 Z 16:** Ein Gewerbe in einer weiteren Betriebsstätte oder an einem neuen Standort ausüben, ohne die Anzeige nach § 46 Abs 2 rechtzeitig erstattet zu haben.
    `rechtzeitig` kommt aus `GewO.Betriebsstaetten46.anzeigeRechtzeitig`.
    * @key 10007517/p367/z16 -/
def z16Erfuellt (tag : Datum) (uebtDortAus : Bool) (rechtzeitig : Wertung) : Option Wertung :=
  seit fassung366 tag (Wertung.und (Wertung.ofBool uebtDortAus) (Wertung.nicht rechtzeitig))

/-- **§ 367 Z 24a:** Der Betrieb des Gastgartens ist nicht angezeigt worden; `vorher` kommt aus `GewO.Gastgarten76a.anzeigeVorher`.
    * @key 10007517/p367/z24a -/
def z24aErfuellt (tag : Datum) (vorher : Wertung) : Option Wertung := seit fassung366 tag (Wertung.nicht vorher)

/-- **§ 367 Z 25a:** Die Prüfbescheinigung ist nicht oder unvollständig erstellt oder enthält unrichtige Angaben; die Vollständigkeit kommt aus `GewO.Pruefung82b.bescheinigungVollstaendig`.
    * @key 10007517/p367/z25a -/
def z25aErfuellt (tag : Datum) (vollstaendig unrichtigeAngaben : Bool) : Option Bool := seit fassung366 tag (!vollstaendig || unrichtigeAngaben)

/-- **§ 367a:** Alkohol entgegen § 114 ausgeschenkt, abgegeben oder ausschenken oder abgeben lassen. Verboten sein muss es (`GewO.Gastgewerbe111.alkoholAbgabeVerboten`), und
    tatsächlich geschehen.
    * @key 10007517/p367a/t1 -/
def z367aErfuellt (tag : Datum) (tatsaechlichAbgegeben verbotenNach114 : Bool) : Option Bool :=
  seit fassung367a tag (tatsaechlichAbgegeben && verbotenNach114)

/-- **§ 368:** Auffangtatbestand für andere Gebote und Verbote des Gesetzes, seiner Verordnungen und Bescheide.
    * @key 10007517/p368/t1 -/
def p368Erfuellt (tag : Datum) (gebotOderVerbotVerletzt inP366p367OderP367a : Bool) : Option Bool :=
  seit fassung367a tag (gebotOderVerbotVerletzt && !inP366p367OderP367a)

/-! ## § 366a: Daten an die Gewerbebehörde -/

/-- Wer Daten bekanntgeben will. -/
inductive Datenquelle where
  | bundesbehoerde | gemeinde | sozialversicherungstraeger | andere
  deriving DecidableEq, Repr

/-- **§ 366a:** Recht (nicht Pflicht) zur Bekanntgabe von Daten, die für eine Entziehung nach § 87 Abs 1 Z 3 im Zusammenhang mit rechtswidriger Beschäftigung von Bedeutung sind.
    * @key 10007517/p366a/t1 -/
def datenbekanntgabeRecht (tag : Datum) (q : Datenquelle) (bedeutsamFuerEntziehungWegenBeschaeftigung : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung366a tag
    (match q with
     | .andere => .nichtGeregelt
     | _ => if bedeutsamFuerEntziehungWegenBeschaeftigung then .gilt true else .nichtGeregelt)

/-! ## Sätze -/

theorem rahmen_je_bestimmung :
    strafrahmen ⟨2026, 12, 25⟩ .p366 = some ⟨0, 360000⟩ ∧
    strafrahmen ⟨2026, 12, 25⟩ .p367 = some ⟨0, 218000⟩ ∧
    strafrahmen ⟨2026, 12, 25⟩ .p367a = some ⟨18000, 360000⟩ ∧
    strafrahmen ⟨2026, 12, 25⟩ .p368 = some ⟨0, 109000⟩ ∧
    strafrahmen ⟨2026, 10, 29⟩ .p366 = none ∧
    strafrahmen ⟨2026, 10, 29⟩ .p368 = some ⟨0, 109000⟩ ∧
    strafrahmen ⟨2008, 2, 26⟩ .p367a = none := by decide

theorem unbefugt_reglementiert :
    unbefugt ⟨2026, 12, 25⟩ ⟨.reglementiert, false, false, .nein⟩ = some (.nach366 .z1) ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.reglementiert, false, true, .ja⟩ = some (.nach366 .z1) ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.reglementiert, true, false, .nein⟩ = some .keinVerstoss := by decide

theorem freies_gewerbe_einmal_und_wiederholt :
    unbefugt ⟨2026, 12, 25⟩ ⟨.frei, false, true, .nein⟩ = some (.nach367 .z8) ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.frei, false, true, .ja⟩ = some (.nach366 .z10) ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.frei, false, true, .offen⟩ = some .offen ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.frei, false, false, .nein⟩ = some (.nach366 .z1) ∧
    unbefugt ⟨2026, 12, 25⟩ ⟨.frei, true, false, .ja⟩ = some .keinVerstoss ∧
    unbefugt ⟨2026, 10, 29⟩ ⟨.frei, false, true, .ja⟩ = none := by decide

theorem industrie_ausnahme :
    industrieAusnahme ⟨2026, 12, 25⟩ (.befaehigungsgebunden true) = some .ja ∧
    industrieAusnahme ⟨2026, 12, 25⟩ (.befaehigungsgebunden false) = some .nein ∧
    industrieAusnahme ⟨2026, 12, 25⟩ (.industrieberechtigung false .ja) = some .ja ∧
    industrieAusnahme ⟨2026, 12, 25⟩ (.industrieberechtigung false .nein) = some .nein ∧
    industrieAusnahme ⟨2026, 12, 25⟩ (.industrieberechtigung true .ja) = some .nein := by decide

theorem versicherungsvermittlung_ohne_eintragung :
    z8Erfuellt ⟨2026, 12, 25⟩ true false false false = some true ∧
    z8Erfuellt ⟨2026, 12, 25⟩ true true true false = some true ∧
    z8Erfuellt ⟨2026, 12, 25⟩ true true false false = some false ∧
    z8Erfuellt ⟨2026, 12, 25⟩ true false false true = some false ∧
    z8Erfuellt ⟨2026, 12, 25⟩ false false true false = some false := by decide

theorem alte_geschaeftsfuehrer :
    z6Erfuellt ⟨2026, 12, 25⟩ true 3 = some true ∧
    z6Erfuellt ⟨2026, 12, 25⟩ true 2 = some false ∧
    z6Erfuellt ⟨2026, 12, 25⟩ false 3 = some false := by decide

theorem ladestation_pruefung :
    z24bErfuellt ⟨2026, 12, 25⟩ ⟨true, true, true, false⟩ = some true ∧
    z24bErfuellt ⟨2026, 12, 25⟩ ⟨true, true, false, true⟩ = some true ∧
    z24bErfuellt ⟨2026, 12, 25⟩ ⟨true, true, false, false⟩ = some false ∧
    z24bErfuellt ⟨2026, 12, 25⟩ ⟨true, false, true, true⟩ = some false ∧
    z24bErfuellt ⟨2026, 12, 25⟩ ⟨false, true, true, true⟩ = some false := by decide

theorem auftraggeber_auch_strafbar :
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .nein, .ja, .nein⟩ = some .ja ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .nein, .nein, .ja⟩ = some .ja ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .ja, .ja, .ja⟩ = some .nein ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .nein, .nein, .nein⟩ = some .nein ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨false, .nein, .ja, .ja⟩ = some .nein ∧
    z54Erfuellt ⟨2026, 12, 25⟩ ⟨true, .offen, .ja, .nein⟩ = some .offen := by decide

theorem vorbehalte :
    trittZurueck ⟨2026, 12, 25⟩ .z15 .z366_10 = some true ∧
    trittZurueck ⟨2026, 12, 25⟩ .z17 .z367_8 = some true ∧
    trittZurueck ⟨2026, 12, 25⟩ .z18 .z366_1 = some true ∧
    trittZurueck ⟨2026, 12, 25⟩ .z58 .z366_1 = some true ∧
    trittZurueck ⟨2026, 12, 25⟩ .z58 .z367_8 = some false ∧
    trittZurueck ⟨2026, 12, 25⟩ .z58 .z366_10 = some false ∧
    trittZurueck ⟨2026, 12, 25⟩ .z16 .z366_1 = some false := by decide

theorem gastgarten_anzeige :
    (Gastgarten76a.anzeigeVorher ⟨2026, 12, 25⟩ ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩).bind (z24aErfuellt ⟨2026, 12, 25⟩) = some .ja ∧
    (Gastgarten76a.anzeigeVorher ⟨2026, 12, 25⟩ ⟨2026, 4, 30⟩ ⟨2026, 5, 1⟩).bind (z24aErfuellt ⟨2026, 12, 25⟩) = some .nein ∧
    z24aErfuellt ⟨2026, 12, 25⟩ .offen = some .offen := by decide

theorem weitere_betriebsstaette_anzeige :
    (Betriebsstaetten46.anzeigeRechtzeitig ⟨2026, 12, 25⟩ .beginnWeitere ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 1⟩⟩ ⟨2027, 3, 5⟩).bind (z16Erfuellt ⟨2027, 3, 5⟩ true) = some .ja ∧
    (Betriebsstaetten46.anzeigeRechtzeitig ⟨2026, 12, 25⟩ .beginnWeitere ⟨⟨2027, 3, 1⟩, ⟨2027, 3, 1⟩⟩ ⟨2027, 3, 5⟩).bind (z16Erfuellt ⟨2027, 3, 5⟩ false) = some .nein ∧
    z16Erfuellt ⟨2026, 12, 25⟩ true .ja = some .nein ∧ z16Erfuellt ⟨2026, 12, 25⟩ true .offen = some .offen := by decide +kernel

theorem pruefbescheinigung :
    (Pruefung82b.bescheinigungVollstaendig ⟨2026, 12, 25⟩ true false).bind (z25aErfuellt ⟨2026, 12, 25⟩ · false) = some true ∧
    z25aErfuellt ⟨2026, 12, 25⟩ false false = some true ∧ z25aErfuellt ⟨2026, 12, 25⟩ true true = some true ∧ z25aErfuellt ⟨2026, 12, 25⟩ true false = some false := by decide

theorem ladestation_ohne_befugte :
    z3bErfuellt ⟨2026, 12, 25⟩ ⟨true, true, false⟩ = some true ∧
    z3bErfuellt ⟨2026, 12, 25⟩ ⟨true, true, true⟩ = some false ∧
    z3bErfuellt ⟨2026, 12, 25⟩ ⟨true, false, false⟩ = some false ∧
    z3bErfuellt ⟨2026, 12, 25⟩ ⟨false, true, false⟩ = some false := by decide

/-- Beide Lesarten des § 382-Verweises liegen vor dem ersten Tag der gelesenen Fassung. -/
theorem zeitbedingung_3b_erfuellt :
    Datum.lt ⟨2026, 5, 19⟩ fassung366 = true ∧ Datum.lt ⟨2026, 10, 29⟩ fassung366 = true := by decide

theorem alkohol_an_jugendliche :
    Gastgewerbe111.alkoholAbgabeVerboten ⟨2026, 12, 25⟩ .wien 15 .spirituose = some true ∧
    z367aErfuellt ⟨2026, 12, 25⟩ true true = some true ∧
    z367aErfuellt ⟨2026, 12, 25⟩ false true = some false ∧
    z367aErfuellt ⟨2026, 12, 25⟩ true false = some false := by decide +kernel

theorem auffang_nur_subsidiaer :
    p368Erfuellt ⟨2026, 12, 25⟩ true false = some true ∧
    p368Erfuellt ⟨2026, 12, 25⟩ true true = some false ∧
    p368Erfuellt ⟨2026, 12, 25⟩ false false = some false := by decide

theorem daten_an_die_behoerde :
    datenbekanntgabeRecht ⟨2026, 12, 25⟩ .gemeinde true = some (.gilt true) ∧
    datenbekanntgabeRecht ⟨2026, 12, 25⟩ .bundesbehoerde true = some (.gilt true) ∧
    datenbekanntgabeRecht ⟨2026, 12, 25⟩ .sozialversicherungstraeger true = some (.gilt true) ∧
    datenbekanntgabeRecht ⟨2026, 12, 25⟩ .gemeinde false = some .nichtGeregelt ∧
    datenbekanntgabeRecht ⟨2026, 12, 25⟩ .andere true = some .nichtGeregelt := by decide

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_366 :
    (z3bErfuellt ⟨2026, 10, 29⟩ ⟨true, true, false⟩).isNone = true ∧
    (z3bErfuellt ⟨2026, 10, 30⟩ ⟨true, true, false⟩).isSome = true ∧
    (z16Erfuellt ⟨2026, 10, 29⟩ true .nein).isNone = true ∧
    (z16Erfuellt ⟨2026, 10, 30⟩ true .nein).isSome = true ∧
    (z24aErfuellt ⟨2026, 10, 29⟩ .nein).isNone = true ∧
    (z24aErfuellt ⟨2026, 10, 30⟩ .nein).isSome = true ∧
    (z25aErfuellt ⟨2026, 10, 29⟩ false false).isNone = true ∧
    (z25aErfuellt ⟨2026, 10, 30⟩ false false).isSome = true ∧
    (strafrahmen ⟨2026, 10, 29⟩ .p366).isNone = true ∧
    (strafrahmen ⟨2026, 10, 30⟩ .p366).isSome = true ∧
    (strafrahmen ⟨2026, 10, 29⟩ .p367).isNone = true ∧
    (strafrahmen ⟨2026, 10, 30⟩ .p367).isSome = true ∧
    (unbefugt ⟨2026, 10, 29⟩ ⟨.reglementiert, true, false, .nein⟩).isNone = true ∧
    (unbefugt ⟨2026, 10, 30⟩ ⟨.reglementiert, true, false, .nein⟩).isSome = true ∧
    (industrieAusnahme ⟨2026, 10, 29⟩ (.befaehigungsgebunden true)).isNone = true ∧
    (industrieAusnahme ⟨2026, 10, 30⟩ (.befaehigungsgebunden true)).isSome = true ∧
    (z8Erfuellt ⟨2026, 10, 29⟩ true true false false).isNone = true ∧
    (z8Erfuellt ⟨2026, 10, 30⟩ true true false false).isSome = true ∧
    (z6Erfuellt ⟨2026, 10, 29⟩ true 3).isNone = true ∧
    (z6Erfuellt ⟨2026, 10, 30⟩ true 3).isSome = true ∧
    (z24bErfuellt ⟨2026, 10, 29⟩ ⟨true, true, true, true⟩).isNone = true ∧
    (z24bErfuellt ⟨2026, 10, 30⟩ ⟨true, true, true, true⟩).isSome = true ∧
    (z54Erfuellt ⟨2026, 10, 29⟩ ⟨true, .nein, .ja, .ja⟩).isNone = true ∧
    (z54Erfuellt ⟨2026, 10, 30⟩ ⟨true, .nein, .ja, .ja⟩).isSome = true ∧
    (trittZurueck ⟨2026, 10, 29⟩ .z15 .z366_1).isNone = true ∧
    (trittZurueck ⟨2026, 10, 30⟩ .z15 .z366_1).isSome = true ∧
    (datenbekanntgabeRecht ⟨1994, 3, 18⟩ .gemeinde true).isNone = true ∧
    (datenbekanntgabeRecht ⟨1994, 3, 19⟩ .gemeinde true).isSome = true ∧
    (strafrahmen ⟨2008, 2, 26⟩ .p367a).isNone = true ∧
    (strafrahmen ⟨2008, 2, 27⟩ .p367a).isSome = true ∧
    (strafrahmen ⟨2008, 2, 26⟩ .p368).isNone = true ∧
    (strafrahmen ⟨2008, 2, 27⟩ .p368).isSome = true ∧
    (z367aErfuellt ⟨2008, 2, 26⟩ true true).isNone = true ∧
    (z367aErfuellt ⟨2008, 2, 27⟩ true true).isSome = true ∧
    (p368Erfuellt ⟨2008, 2, 26⟩ true false).isNone = true ∧
    (p368Erfuellt ⟨2008, 2, 27⟩ true false).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Strafen366
