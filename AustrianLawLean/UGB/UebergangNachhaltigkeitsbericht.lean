import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.LageberichtPflichten
import AustrianLawLean.UGB.RechnungslegungBegriffe

/-!
# Übergang zum Nachhaltigkeitsberichtsgesetz (§ 908 UGB), Vollziehung und Umsetzungshinweise (§ 909, Artikel)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 908 (`NOR40275592`), § 909 (`NOR40167732`), Art. 8 (`NOR40034183`), Art. 2 § 1 (`NOR40046953`), Art. 8 § 1 (`NOR40061614`), Art. 11 § 1 (`NOR40098027`), Art. 2 (`NOR40114069`), Art. 11 § 2 (`NOR40109011`), Art. 9 (`NOR40148649`), Art. 1 (`NOR40195736`), Art. 1 (`NOR40200914`), Art. 2 (`NOR40276910`).

§ 908 (Nachhaltigkeitsberichtsgesetz, BGBl. I Nr. 6/2026, kundgemacht am 18. Februar 2026, in Kraft ab 19. Februar 2026) regelt, ab wann wer nach neuem Recht berichten muss. § 909 und die Artikel aus den Novellen sind Vollziehungsklausel und Umsetzungshinweise ohne eigene Rechnung.

**Was heute wirkt:** die neue Fassung mit ihren Befreiungen und Übergängen; außer Kraft sind seit dem 1. April 2026 § 277 Abs 2, 2a und 8 und seit dem 1. Juli 2026 (wo die neuen Offenlegungspflichten gelten) § 282 Abs 2a.

**Lesarten.** Die neue Fassung setzt ein Geschäftsjahr ab 2024, einen Abschlussstichtag ab dem Inkrafttreten und das Überschreiten beider Größenschwellen voraus (Abs 2a: ‚oder‘ befreit). ‚Nachhaltigkeitsbericht‘ meint den nach der neuen Fassung aufgestellten Bericht; ob §§ 243b oder 267a selbst verpflichten, rechnet für den Einzelbericht `einzelberichtPflichtNeu` mit den Größen des § 221 und dem öffentlichen Interesse des § 189a Z 1 (dass die Größenmerkmale dort über zwei Jahre wirken, ist vorausgesetzt), sonst ist es eine Eingabe. Die Tochterbefreiung des § 243b Abs 7 bis 9 ist eine Eingabe. Außerkrafttreten ‚mit Ablauf‘ heißt: am genannten Tag gilt die Bestimmung noch. Der gebührenfreie Abruf nach Abs 12 wird für Einreichungen nach dem 31. März 2026 beantwortet.

Zitate:
* **§ 908 UGB:**
  * § 908 Abs 1 Satz 1: „Die Bezeichnung des dritten Buches, § 189 Abs. 1, § 189a Z 5, 8, 13 und 14, § 243 Abs. 2a, § 243b samt Überschrift, § 243ba, § 243c Abs. 2 Z 3, § 245 Abs. 2 Z 2, § 251 Abs. 3, § 267 Abs. 2a und 4, § 267a samt Überschrift, die Bezeichnung des ersten Titels des vierten Abschnitts im dritten Buch, § 268, § 269 Abs. 2 bis 4, § 269a, § 270 Abs. 1 bis 3a, § 271 Abs. 2, 4 und 5, § 271d samt Überschrift, § 271e samt Überschrift, § 273 Abs. 1 und 5, § 274 Abs. 5 und 5a, § 274a samt Überschrift, § 275 Abs. 1 und § 281 Abs. 1, 2 und 4 in der Fassung des Nachhaltigkeitsberichtsgesetzes, BGBl. I Nr. 6/2026, treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 908 Abs 1 Satz 2: „Die Bestimmungen sind – vorbehaltlich der Abs. 2 bis 2b – auf Geschäftsjahre anzuwenden, die am oder nach dem 1. Jänner 2024 beginnen.“
  * § 908 Abs 1 Satz 3: „§ 243b Abs. 10, § 267a Abs. 11 und § 268 Abs. 1 Z 2 lit. c sind erstmalig auf Geschäftsjahre anzuwenden, für die die erforderlichen Änderungen der Delegierten Verordnung (EU) 2019/815 der Kommission gemäß Art. 29d der Bilanz-Richtlinie erstmals anzuwenden sind.“
  * § 908 Abs 2: „Unternehmen sind nicht zur Anwendung der Bestimmungen des Abs. 1 erster Satz verpflichtet, wenn der Abschlussstichtag des relevanten Geschäftsjahres vor dem Datum des Inkrafttretens des Nachhaltigkeitsberichtsgesetzes liegt.“
  * § 908 Abs 2a Satz 1: „Unternehmen, die am Abschlussstichtag bis zu 450 Mio. Euro Umsatzerlöse erzielen oder im Jahresdurchschnitt nicht mehr als 1 000 Arbeitnehmer beschäftigen, sind ebenfalls nicht zur Anwendung der Bestimmungen über die Einzelberichterstattung verpflichtet, können sie aber freiwillig anwenden.“
  * § 908 Abs 2a Satz 2: „Dasselbe gilt für Mutterunternehmen in Bezug auf die Bestimmungen über die Konzernberichterstattung, wenn die Gruppe auf konsolidierter Basis bis zu 450 Mio. Euro Umsatzerlöse erzielt oder im Jahresdurchschnitt nicht mehr als 1 000 Arbeitnehmer beschäftigt.“
  * § 908 Abs 2b Satz 1: „Unternehmen nach Abs. 2 und 2a haben, soweit sie sich nicht für eine freiwillige Anwendung der Bestimmungen des Abs. 1 erster Satz entscheiden, die entsprechenden Bestimmungen in der Fassung vor dem Nachhaltigkeitsberichtsgesetz anzuwenden.“
  * § 908 Abs 2b Satz 2: „Für die Prüfung gilt § 269 Abs. 3 zweiter Satz in der Fassung vor dem Nachhaltigkeitsberichtsgesetz.“
  * § 908 Abs 2b Satz 3: „Eine Prüfung der Nachhaltigkeitsberichterstattung für Geschäftsjahre, die am oder nach dem 1. Jänner 2024 beginnen, gilt für die Zwecke des Art. 4 Abs. 2 zweiter Unterabsatz der Verordnung (EU) Nr. 537/2014 auch dann als erforderlich, wenn im Zeitpunkt der Erbringung der Prüfungsleistungen die Verpflichtung zur Prüfung der Nachhaltigkeitsberichterstattung noch nicht in Kraft war.“
  * § 908 Abs 3: „Unternehmen nach Abs. 2 und 2a haben im Bericht anzugeben, ob er nach bisherigem Recht aufgestellt wurde – in diesem Fall ist er als … (konsolidierter) nichtfinanzieller Bericht … oder … (konsolidierte) nichtfinanzielle Erklärung … zu bezeichnen –, oder nach den Bestimmungen in der Fassung des Nachhaltigkeitsberichtsgesetzes.“
  * § 908 Abs 4 Satz 1: „§ 275 Abs. 2 in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft und ist auf Prüfungen der Nachhaltigkeitsberichterstattung anzuwenden, die auf einem Standard für die Erlangung hinreichender Prüfungssicherheit beruhen, der von der Europäischen Kommission mit einem delegierten Rechtsakt in Entsprechung von Art. 26a Abs. 3 Unterabsatz 2 der Abschlussprüfungs-Richtlinie erlassen wurde, spätestens ab dem Datum, ab dem nach diesem delegierten Rechtsakt das in § 268 Abs. 1 Z 2 genannte Urteil auf einen Auftrag zur Erlangung hinreichender Prüfungssicherheit gestützt werden muss.“
  * § 908 Abs 4 Satz 2: „Für bis zu diesen Zeitpunkt durchgeführte Prüfungen der Nachhaltigkeitsberichterstattung gelten die halben in § 275 Abs. 2 vierter Satz angeführten Haftungshöchstbeträge.“
  * § 908 Abs 5 Satz 1: „Wenn nicht alle erforderlichen Informationen über die Wertschöpfungskette verfügbar sind, um der Angabepflicht nach § 243b Abs. 4 erster Satz oder § 267a Abs. 4 erster Satz nachzukommen, haben Unternehmen in den ersten drei Geschäftsjahren der Anwendbarkeit nach Abs. 1 darzustellen:“
  * § 908 Abs 5 Z 1: „welche Anstrengungen unternommen wurden, um die erforderlichen Informationen über die Wertschöpfungskette zu erhalten,“
  * § 908 Abs 5 Z 2: „warum nicht alle erforderlichen Informationen eingeholt werden konnten, und“
  * § 908 Abs 5 Z 3: „die Pläne, um künftig die erforderlichen Informationen einzuholen.“
  * § 908 Abs 6 Satz 1: „Wenn bis zum 6. Jänner 2030 ein Tochterunternehmen,“
  * § 908 Abs 6 Z 1: „das Art. 19a oder Art. 29a der Bilanz-Richtlinie unterliegt und“
  * § 908 Abs 6 Z 2: „dessen Mutterunternehmen nicht den Rechtsvorschriften eines Mitgliedstaats der EU oder eines Vertragsstaats des EWR unterliegt (Drittlandunternehmen) und“
  * § 908 Abs 6 Z 3: „das in mindestens einem der fünf vorangegangenen Geschäftsjahre von allen Tochterunternehmen des Drittlandunternehmens in der EU und im EWR die größten Umsatzerlöse, gegebenenfalls auf konsolidierter Basis, erzielt hat,“
  * § 908 Abs 6 Satz 1: „eine konsolidierte Nachhaltigkeitsberichterstattung nach den Anforderungen des Art. 29a Bilanz-Richtlinie erstellt und gemäß Art. 30 der Bilanz-Richtlinie offenlegt, die alle Tochterunternehmen des Drittlandunternehmens in der EU und im EWR einschließt, die den Art. 19a oder Art. 29a der Bilanz-Richtlinie unterliegen, und die alle in Art. 8 der Taxonomie-Verordnung festgelegten Angaben enthält, die sich auf die Tätigkeit dieser Tochterunternehmen beziehen, gilt eine solche Berichterstattung als Berichterstattung auf Ebene des Mutterunternehmens im Sinne des § 243b Abs. 7 bzw. des § 267a Abs. 8, und die Angaben nach Art. 8 der Taxonomie-Verordnung gelten als Erfüllung der Bedingung nach § 243b Abs. 8 Z 4 bzw. § 267a Abs. 9 Z 4.“
  * § 908 Abs 7: „§ 221 Abs. 3 und 5 in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 908 Abs 8 Satz 1: „§ 194, § 222 Abs. 1 zweiter und dritter Satz, § 244 Abs. 1 und § 267c Abs. 1 in der Fassung des Nachhaltigkeitsberichtsgesetzes treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft und sind erstmals auf Unterlagen für Geschäftsjahre anzuwenden, die nach dem 31. März 2025 beginnen.“
  * § 908 Abs 8 Satz 2: „§ 223 Abs. 4 letzter Satz und § 223 Abs. 6 treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt außer Kraft und müssen nicht mehr auf Abschlüsse angewendet werden, die nach diesem Zeitpunkt aufgestellt werden.“
  * § 908 Abs 8 Satz 3: „Der fünfte Abschnitt des Dritten Buches in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 908 Abs 9 Satz 1: „§ 277 Abs. 1, Abs. 4 und Abs. 6 und § 280 Abs. 1 und Abs. 3 in der Fassung des Nachhaltigkeitsberichtsgesetzes treten mit Ablauf des Tages der Kundmachung im Bundesgesetzblatt in Kraft.“
  * § 908 Abs 9 Satz 2: „§ 277 Abs. 1 und Abs. 6 zweiter bis vierter Satz und § 280 Abs. 1 sind auf Einreichungen anzuwenden, die nach dem Tag der Kundmachung im Bundesgesetzblatt bei Gericht einlangen.“
  * § 908 Abs 9 Satz 3: „§ 277 Abs. 4 und § 280 Abs. 3 sind auf Einreichungen anzuwenden, die nach dem 30. Juni 2026 bei Gericht einlangen.“
  * § 908 Abs 9 Satz 4: „§ 282 Abs. 2a tritt mit Ablauf des 30. Juni 2026 außer Kraft und ist nicht mehr anzuwenden, sobald die gesetzlichen Vertreter des Unternehmens den Pflichten nach § 277 Abs. 4 oder § 280 Abs. 3 in der Fassung des Nachhaltigkeitsberichtsgesetzes unterliegen.“
  * § 908 Abs 10: „Wenn ein Unternehmen im Zeitpunkt des Inkrafttretens des Nachhaltigkeitsberichtsgesetzes noch keinen Prüfer für die Nachhaltigkeitsberichterstattung eines Geschäftsjahres beauftragt hat, dessen Abschlussstichtag innerhalb eines halben Jahres vor oder nach dem Inkrafttreten liegt, dann gilt der Prüfer als bestellt, der für die Prüfung des Abschlusses bestellt worden ist, wenn er zu einer Prüfung der Nachhaltigkeitsberichterstattung befugt ist.“
  * § 908 Abs 11 Satz 1: „§ 198 Abs. 7 tritt mit Ablauf des 31. Dezember 2026 außer Kraft und ist auf Jahresabschlüsse für Geschäftsjahre nicht mehr anzuwenden, die nach dem 31. Dezember 2026 beginnen.“
  * § 908 Abs 11 Satz 2: „§ 211 Abs. 1 zweiter Satz in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt am 1. Jänner 2027 in Kraft und ist erstmals auf Jahresabschlüsse für Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2026 beginnen.“
  * § 908 Abs 11 Satz 3: „Die Behandlung von Verbindlichkeiten, die in Jahresabschlüssen für Geschäftsjahre anzusetzen waren, die den Geschäftsjahren der erstmaligen Anwendung vorangingen, und der zugehörigen Aufwendungen darf nach den für diese vormaligen Geschäftsjahre geltenden Bestimmungen fortgeführt werden.“
  * § 908 Abs 12 Satz 1: „§ 277 Abs. 2, 2a und 8 tritt mit Ablauf des 31. März 2026 außer Kraft.“
  * § 908 Abs 12 Satz 2: „§ 277 Abs. 6 erster Satz ist erstmals auf Jahresabschlüsse anzuwenden, die nach dem 31. März 2026 beim Firmenbuchgericht eingereicht werden.“
  * § 908 Abs 12 Satz 3: „Konzernabschlüsse einer großen Aktiengesellschaft nach § 280 Abs. 1 sind dann gebührenfrei abfragbar, wenn sie nach dem 31. März 2026 beim Firmenbuchgericht eingereicht werden.“
  * § 908 Abs 13 Satz 1: „§ 284 samt Überschrift in der Fassung des Nachhaltigkeitsberichtsgesetzes tritt mit 1. April 2026 in Kraft und ist auf Zwangsstrafen anzuwenden, die wegen eines Verstoßes in Bezug auf Unterlagen der Unternehmensberichterstattung verhängt werden, die auf einen Abschlussstichtag nach dem 31. März 2026 aufzustellen sind.“
  * § 908 Abs 13 Satz 2: „Für Unterlagen mit einem Abschlussstichtag bis zum 31. März 2026 ist § 284 in der Fassung vor dem Nachhaltigkeitsberichtsgesetz weiterhin anzuwenden.“
  * § 908 Abs 13 Satz 3: „Verstöße gegen die inhaltliche Richtigkeit und Vollständigkeit der Nachhaltigkeitsberichterstattung nach § 243b und § 267b können in den ersten drei Geschäftsjahren der Anwendbarkeit dieses Bundesgesetzes nur dann mit Zwangsstrafen nach § 284 Abs. 1 geahndet werden, wenn die gesetzlichen Vertreter der Gesellschaft und die Gesellschaft selbst einer rechtskräftigen Aufforderung des Gerichts, eine Angabe richtigzustellen oder nachzureichen, nicht nachkommen.“
* **§ 909 UGB:**
  * § 909: „Mit der Vollziehung dieses Bundesgesetzes ist der Bundesminister für Justiz betraut.“
* **Art. 8 UGB (BGBl. I Nr. 118/2002):**
  * Art 8: „Mit diesem Bundesgesetz wird die Richtlinie 2000/35/EG zur Bekämpfung von Zahlungsverzug im Geschäftsverkehr, ABl. Nr. L 200 vom 8. August 2000, S 35, umgesetzt.“
* **Art. 2 § 1 UGB (BGBl. I Nr. 118/2003):**
  * Art 2 § 1: „Durch dieses Bundesgesetz werden Art. 1 und 2 der Richtlinie 2001/65/EG des Europäischen Parlaments und des Rates vom 27. September 2001 zur Änderung der Richtlinien 78/660/EWG, 83/349/EWG und 86/635/EWG des Rates im Hinblick auf die im Jahresabschluss bzw. im konsolidierten Abschluss von Gesellschaften bestimmter Rechtsformen und von Banken und anderen Finanzinstituten zulässigen Wertansätze ( … Fair Value-Richtlinie … ) umgesetzt.“
* **Art. 8 § 1 UGB (BGBl. I Nr. 161/2004):**
  * Art 8 § 1: „Durch dieses Bundesgesetz werden Art. 5 lit. b) und Art. 9 der Verordnung (EG) Nr. 1606/2002 betreffend die Anwendung internationaler Rechnungslegungsstandards ( … IAS-Verordnung … ), Abl. Nr. L 243 vom 11.9.2002 S.1, die Richtlinie 2003/51/EG zur Änderung der Richtlinien 78/660/EWG, 83/349/EWG, 86/635/EWG und 91/674/EWG über den Jahresabschluss und den konsolidierten Abschluss von Gesellschaften bestimmter Rechtsformen, von Banken und anderen Finanzinstituten sowie von Versicherungsunternehmen ( … Modernisierungsrichtlinie … ), ABl. Nr. L 178 S. 16 vom 17.7.2003, sowie die Richtlinie 2003/38/EG zur Änderung der Richtlinie 78/660/EWG über den Jahresabschluss von Gesellschaften bestimmter Rechtsformen hinsichtlich der in Euro ausgedrückten Beträge ( … Schwellenwertrichtlinie … ), ABl. Nr. L 120 S. 22 vom 15.5.2003, umgesetzt.“
* **Art. 11 § 1 UGB (BGBl. I Nr. 70/2008):**
  * Art 11 § 1: „Durch dieses Bundesgesetz werden die Richtlinie 2006/43/EG des Europäischen Parlaments und des Rates vom 17.5.2006 über Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen, zur Änderung der Richtlinien 78/660/EWG und 83/349/EWG des Rates und zur Aufhebung der Richtlinie 48/253/EWG des Rates, ABl. Nr. L 157 S. 87 vom 9.6.2006, sowie die Richtlinie 2006/46/EG des Europäischen Parlaments und des Rates vom 14.6.2006 zur Änderung der Richtlinien des Rats 78/660/EWG über den Jahresabschluss von Gesellschaften bestimmter Rechtsformen, 83/349/EWG über den konsolidierten Abschluss, 86/635/EWG über den Jahresabschluss und den konsolidierten Abschluss von Banken und anderen Finanzinstituten und 91/674/EWG über den Jahresabschluss und den konsolidierten Abschluss von Versicherungsunternehmen, ABl. Nr. L 224 S. 1 vom 16.8.2006, umgesetzt.“
* **Art. 2 UGB (BGBl. I Nr. 140/2009):**
  * Art 2: „Durch dieses Bundesgesetz (Art. I Z 10 [§ 249 Abs. 2 UGB]) wird die Richtlinie 2009/49/EG zur Änderung der Richtlinien 78/660/EWG und 83/349/EWG im Hinblick auf bestimmte Angabepflichten mittlerer Gesellschaften sowie die Pflicht zur Erstellung eines konsolidierten Abschlusses, ABl. Nr. L 164 vom 26.06.2009 S. 42-44, in Ansehung von Art. 2 dieser Richtlinie umgesetzt.“
* **Art. 11 § 2 UGB (BGBl. I Nr. 71/2009):**
  * Art 11 § 2: „Mit diesem Bundesgesetz wird die Richtlinie 2007/36/EG des Europäischen Parlaments und des Rates vom 11. Juli 2007 über die Ausübung bestimmter Rechte von Aktionären in börsenotierten Gesellschaften, ABl. Nr. L 184 vom 14.7.2007, S. 17, umgesetzt.“
* **Art. 9 UGB (BGBl. I Nr. 50/2013):**
  * Art 9: „Mit diesem Bundesgesetz werden die Richtlinie 2011/7/EU zur Bekämpfung von Zahlungsverzug im Geschäftsverkehr, ABl. Nr. L 48 vom 23. Februar 2011, S. 1, und die Richtlinie 2011/90/EU zur Änderung von Anhang I Teil II der Richtlinie 2008/48/EG mit zusätzlichen Annahmen für die Berechnung des effektiven Jahreszinses, ABl. Nr. L 296 vom 15. November 2011, S. 35, umgesetzt.“
* **Art. 1 UGB (BGBl. I Nr. 107/2017):**
  * Art 1 Satz 1: „Mit diesem Bundesgesetz werden folgende Rechtsakte der Europäischen Union umgesetzt:“
  * Art 1 Z 1: „die Richtlinie 2014/65/EU über Märkte für Finanzinstrumente sowie zur Änderung der Richtlinien 2002/92/EG und 2011/61/EU, ABl. Nr. L 173 vom 12.06.2014 S. 349, zuletzt geändert durch die Richtlinie (EU) 2016/1034, ABl. Nr. L 175 vom 23.06.2016 S. 8, in der Fassung der Berichtigung, ABl. Nr. L 64 vom 10.03.2017 S. 116 und“
  * Art 1 Z 2: „die delegierte Richtlinie (EU) 2017/593 zur Ergänzung der Richtlinie 2014/65/EU im Hinblick auf den Schutz der Finanzinstrumente und Gelder von Kunden, Produktüberwachungspflichten und Vorschriften für die Entrichtung beziehungsweise Gewährung oder Entgegennahme von Gebühren, Provisionen oder anderen monetären oder nicht-monetären Vorteilen, ABl. Nr. L 87 S. 500.“
  * Art 1 Satz 1: „Weiters dient dieses Bundesgesetz dem wirksamen Vollzug folgender Rechtsakte der Europäischen Union:“
  * Art 1 Z 1: „der Verordnung (EU) Nr. 600/2014 über Märkte für Finanzinstrumente und zur Änderung der Verordnung (EU) Nr. 648/2012, ABl. Nr. L 173 vom 12.06.2014 S. 84, zuletzt geändert durch die Verordnung (EU) 2016/1033, ABl. Nr. L 175 vom 23.06.2016 S. 1,“
  * Art 1 Z 2: „der delegierten Verordnung (EU) 2017/565 zur Ergänzung der Richtlinie 2014/65/EU in Bezug auf die organisatorischen Anforderungen an Wertpapierfirmen und die Bedingungen für die Ausübung ihrer Tätigkeit sowie in Bezug auf die Definition bestimmter Begriffe für die Zwecke der genannten Richtlinie, ABl. Nr. L 87 S. 1, und“
  * Art 1 Z 3: „der delegierten Verordnung (EU) 2017/567 zur Ergänzung der Verordnung (EU) Nr. 600/2014 im Hinblick auf Begriffsbestimmungen, Transparenz, Portfoliokomprimierung und Aufsichtsmaßnahmen zur Produktintervention und zu den Positionen, ABl. Nr. L 87 S. 90.“
* **Art. 1 UGB (BGBl. I Nr. 17/2018):**
  * Art 1: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2015/2366 über Zahlungsdienste im Binnenmarkt, zur Änderung der Richtlinien 2002/65/EG, 2009/110/EG und 2013/36/EU und der Verordnung (EU) Nr. 1093/2010 sowie zur Aufhebung der Richtlinie 2007/64/EG, ABl. Nr. L 337 vom 23.12.2015 S. 35, umgesetzt.“
* **Art. 2 UGB (BGBl. I Nr. 26/2026):**
  * Art 2: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2022/2381 zur Gewährleistung einer ausgewogeneren Vertretung von Frauen und Männern unter den Direktoren börsenotierter Gesellschaften und über damit zusammenhängende Maßnahmen, ABl. Nr. L 315 vom 7.12.2022 S. 44, umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: ‚UGB §908‘ und ‚HGB §908‘ (Justiz) 0 Treffer; Wortsuche ‚HaRÄG‘ betrifft die Übergangsregeln, nicht § 908. Zu §§ 908, 909 und den Artikeln nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

## Befunde

* **Befund:** Den Nachhaltigkeitsbericht nach neuem Recht müssen nur große Unternehmen von öffentlichem Interesse (im Kern börsenotierte Unternehmen, Banken, Versicherungen) erstellen, und auch diese erst über 450 Millionen Euro Umsatz und über 1000 Arbeitnehmern; wer eine Schwelle nicht übersteigt, ist befreit, kann aber freiwillig (`schwellen_908`, `regime_908`, `einzelbericht_908`).
* **Befund:** Befreite, die weiter nach altem Recht berichten, müssen das im Bericht sagen (`bezeichnung_908`).
* **Befund:** Übergangserleichterungen (halber Haftungshöchstbetrag, fehlende Angaben zur Wertschöpfungskette in den ersten drei Jahren, Drittlandtöchter bis 2030) und die Stichtage für einzelne Regeln (`abs1_bis_4_908`, `abs5_6_908`, `abs7_10_908`, `abs11_13_908`).

**Annahmen:** Umsatz und Arbeitnehmer sind die des Unternehmens oder, beim Konzern, die auf konsolidierter Basis; Wahl der Freiwilligkeit ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10001702/p908/abs2b/satz2: Verweis auf § 269 Abs 3 Satz 2 in der alten Fassung (Prüfungsregel, hier nicht gerechnet).
* @nicht-modelliert 10001702/p908/abs5/z1: Inhalt der Darstellung (Anstrengungen), nicht gerechnet.
* @nicht-modelliert 10001702/p908/abs5/z2: Inhalt der Darstellung (Gründe), nicht gerechnet.
* @nicht-modelliert 10001702/p908/abs5/z3: Inhalt der Darstellung (Pläne), nicht gerechnet.
* @nicht-modelliert 10001702/p909/t1: Vollziehungsklausel (Bundesminister für Justiz).
* @nicht-modelliert 10001702/art2@NOR40114069/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art2p1/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art8@NOR40034183/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art8p1/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art9/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art11p1/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art11p2/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art1@NOR40195736/t1/satz1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art1@NOR40195736/z1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art1@NOR40195736/z2: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art1@NOR40195736/z3: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art1@NOR40200914/t1: Umsetzungshinweis auf Unionsrecht.
* @nicht-modelliert 10001702/art2@NOR40276910/t1: Umsetzungshinweis auf Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 908, 909 und Art 1 bis 11 UGB (Übergang Nachhaltigkeitsbericht, Vollziehung, Umsetzungshinweise) | `schwellen_908`, `regime_908`, `einzelbericht_908`, `bezeichnung_908`, `abs1_bis_4_908`, `abs5_6_908`, `abs7_10_908`, `abs11_13_908`

namespace AustrianLawLean.UGB.UebergangNachhaltigkeitsbericht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag der Kundmachung des Nachhaltigkeitsberichtsgesetzes (BGBl. I Nr. 6/2026, eli/bgbl/I/2026/6/20260218). -/
def kundmachung : Datum := ⟨2026, 2, 18⟩

/-- ‚Mit Ablauf des Tages der Kundmachung‘: in Kraft ab dem Folgetag. -/
def inkrafttreten : Datum := Datum.folgetag kundmachung

/-! ## Wer muss die neuen Regeln anwenden? (Abs 1 bis 2b) -/

/-- Größenmerkmale. Bei der Einzelberichterstattung die des Unternehmens, bei der Konzernberichterstattung die der Gruppe auf konsolidierter Basis. -/
structure Groesse where
  /-- Umsatzerlöse am Abschlussstichtag (Euro). -/
  umsatzEuro : Nat
  /-- Arbeitnehmer im Jahresdurchschnitt. -/
  arbeitnehmer : Nat
  deriving DecidableEq, Repr

/-- § 908 Abs 2a: Befreit, wenn der Umsatz bis zu 450 Mio. Euro beträgt oder nicht mehr als 1000 Arbeitnehmer beschäftigt sind (eines genügt).

@key 10001702/p908/abs2a/satz1
@key 10001702/p908/abs2a/satz2 -/
def befreitNachGroesse (g : Groesse) : Bool := decide (g.umsatzEuro ≤ 450000000) || decide (g.arbeitnehmer ≤ 1000)

structure Unternehmen where
  gjBeginn : Datum
  abschlussstichtag : Datum
  groesse : Groesse
  /-- Wahl der freiwilligen Anwendung der Bestimmungen des Abs 1 erster Satz. -/
  freiwillig : Bool
  deriving DecidableEq, Repr

inductive Regime where
  /-- Bestimmungen in der Fassung des Nachhaltigkeitsberichtsgesetzes. -/
  | neu
  /-- Freiwillige Anwendung der neuen Fassung. -/
  | neuFreiwillig
  /-- Fassung vor dem Nachhaltigkeitsberichtsgesetz. -/
  | bisher
  deriving DecidableEq, Repr

/-- Verpflichtung zur neuen Fassung nach Abs 1 Satz 2, Abs 2 und 2a: Geschäftsjahr ab 1. Jänner 2024, Abschlussstichtag nicht vor dem Inkrafttreten, und nicht durch die Größe befreit. -/
def verpflichtet (u : Unternehmen) : Bool :=
  Datum.le ⟨2024, 1, 1⟩ u.gjBeginn && !Datum.lt u.abschlussstichtag inkrafttreten && !befreitNachGroesse u.groesse

/-- § 908 Abs 1 Satz 2, Abs 2, 2a, 2b Satz 1: Welche Fassung gilt für das Geschäftsjahr? Für vor 2024 begonnene nur die bisherige (eine freiwillige Anwendung ist dort nicht vorgesehen).

@key 10001702/p908/abs1/satz2
@key 10001702/p908/abs2
@key 10001702/p908/abs2b/satz1 -/
def regime (u : Unternehmen) : Regime :=
  if Datum.lt u.gjBeginn ⟨2024, 1, 1⟩ then .bisher
  else if verpflichtet u then .neu
  else if u.freiwillig then .neuFreiwillig
  else .bisher

/-- Ob berichtet werden muss: Die Pflicht des § 243b bzw. § 267a (Eingabe `paragraphPflicht`) besteht in neuer Fassung nur im Regime ‚neu‘. ‚ja‘: nach neuer Fassung verpflichtet; ‚nein‘: nach neuer Fassung nicht (die alte kann aber eine eigene Berichtspflicht enthalten). -/
def neueBerichtspflicht (paragraphPflicht : Wertung) (r : Regime) : Wertung :=
  match r with
  | .neu => paragraphPflicht
  | _ => .nein

/-- Muss ein Unternehmen den eigenen Nachhaltigkeitsbericht nach neuer Fassung erstellen (§ 243b Abs 1: große Gesellschaft von öffentlichem Interesse mit mehr als 500 Arbeitnehmern, § 908 Abs 2a: über 450 Millionen Euro Umsatz und über 1000 Arbeitnehmer)? `befreitNachAbs7bis9`: die Befreiung der Tochter. -/
def einzelberichtPflichtNeu (u : RechnungslegungBegriffe.OeffentlichesInteresse) (m : Rechnungslegung.Merkmale) (gjBeginn abschlussstichtag : Datum) (befreitNachAbs7bis9 : Wertung) : Wertung :=
  neueBerichtspflicht
    (Wertung.und (Wertung.ofBool (LageberichtPflichten.nachhaltigkeitsberichtPflicht m (RechnungslegungBegriffe.oeffentlichesInteresse u))) befreitNachAbs7bis9.nicht)
    (regime ⟨gjBeginn, abschlussstichtag, ⟨m.umsatz, m.arbeitnehmer⟩, false⟩)

/-- § 908 Abs 1 Satz 3: § 243b Abs 10, § 267a Abs 11 und § 268 Abs 1 Z 2 lit c erst für Geschäftsjahre, für die die nötigen Änderungen der Delegierten Verordnung (EU) 2019/815 erstmals gelten. `erstesGeschaeftsjahrBeginn`: Beginn des ersten solchen Geschäftsjahrs; `none` (noch nicht bestimmt oder unbekannt): `offen`.

@key 10001702/p908/abs1/satz3 -/
def elektronischesFormatAnwendbar (erstesGeschaeftsjahrBeginn : Option Datum) (gjBeginn : Datum) : Wertung :=
  match erstesGeschaeftsjahrBeginn with
  | some d => Wertung.ofBool (Datum.le d gjBeginn)
  | none => .offen

/-- § 908 Abs 2b Satz 3: Eine Prüfung für Geschäftsjahre ab 2024 gilt für Art 4 Abs 2 Unterabsatz 2 der Verordnung (EU) Nr. 537/2014 als erforderlich, auch wenn die Pflicht bei Erbringung noch nicht in Kraft war; für andere sagt der Satz nichts.

@key 10001702/p908/abs2b/satz3 -/
def pruefungGiltAlsErforderlich (gjBeginn : Datum) : Wertung :=
  if Datum.le ⟨2024, 1, 1⟩ gjBeginn then .ja else .offen

/-- Die Bezeichnung des Berichts. -/
inductive Bezeichnung where
  /-- ‚(konsolidierter) nichtfinanzieller Bericht‘ oder ‚(konsolidierte) nichtfinanzielle Erklärung‘, mit dem Hinweis auf das bisherige Recht. -/
  | nichtfinanziell
  /-- Angabe, dass nach der neuen Fassung aufgestellt wurde. -/
  | nachNeuemRecht
  deriving DecidableEq, Repr

/-- § 908 Abs 3: Im Bericht ist anzugeben, nach welchem Recht er aufgestellt wurde. Gilt für die Unternehmen nach Abs 2 und 2a (nicht für Verpflichtete) und nur, wenn sie einen Bericht erstellen: sonst `none`.

@key 10001702/p908/abs3 -/
def bezeichnungAbs3 (u : Unternehmen) (berichtWirdErstellt : Bool) : Option Bezeichnung :=
  if berichtWirdErstellt ∧ Datum.le ⟨2024, 1, 1⟩ u.gjBeginn ∧ verpflichtet u = false then
    some (if u.freiwillig then .nachNeuemRecht else .nichtfinanziell)
  else none

/-! ## Haftung, Wertschöpfungskette, Drittland (Abs 4 bis 6) -/

/-- § 908 Abs 4 Satz 2: Bis zur hinreichenden Prüfungssicherheit gilt die Hälfte des Haftungshöchstbetrags des § 275 Abs 2 vierter Satz.

@key 10001702/p908/abs4/satz2 -/
def haftungshoechstbetragCent (vollCent : Nat) (vorHinreichenderPruefungssicherheit : Bool) : Nat :=
  if vorHinreichenderPruefungssicherheit then vollCent / 2 else vollCent

/-- § 908 Abs 4 Satz 1: § 275 Abs 2 neu gilt für Prüfungen auf dem von der Kommission erlassenen Standard, spätestens ab dem Tag, ab dem dieser das Urteil auf hinreichende Sicherheit verlangt. `none`, wenn der Tag noch nicht bestimmt ist.

@key 10001702/p908/abs4/satz1 -/
def hinreichendeSicherheitGilt (pruefungAufDemStandard : Wertung) (verlangtAb : Option Datum) (tag : Datum) : Wertung :=
  match pruefungAufDemStandard, verlangtAb with
  | .ja, _ => .ja
  | _, some d => if Datum.le d tag then .ja else pruefungAufDemStandard
  | w, none => w

/-- § 908 Abs 5 Satz 1: In den ersten drei Geschäftsjahren der Anwendbarkeit ist bei fehlender Information etwas darzustellen (`ja`); sonst sagt Abs 5 nichts (`offen`). Der Inhalt der Darstellung (Z 1 bis 3) wird nicht gerechnet.

@key 10001702/p908/abs5/satz1 -/
def darstellungspflichtAbs5 (geschaeftsjahrDerAnwendung : Nat) (alleInformationenVerfuegbar : Bool) : Wertung :=
  if 1 ≤ geschaeftsjahrDerAnwendung ∧ geschaeftsjahrDerAnwendung ≤ 3 ∧ alleInformationenVerfuegbar = false then .ja
  else .offen

structure Drittlandfall where
  unterliegtArt19aOder29a : Wertung
  mutterAusDrittland : Wertung
  groessterUmsatzInFuenfJahren : Wertung
  berichtNachArt29aOffengelegtMitAllenToechtern : Wertung
  taxonomieAngaben : Wertung
  deriving DecidableEq, Repr

/-- § 908 Abs 6: Bis 6. Jänner 2030 gilt der konsolidierte Bericht eines Tochterunternehmens eines Drittlandunternehmens als Berichterstattung des Mutterunternehmens, wenn alle Voraussetzungen erfüllt sind; danach sagt Abs 6 nichts.

@key 10001702/p908/abs6/satz1
@key 10001702/p908/abs6/z1
@key 10001702/p908/abs6/z2
@key 10001702/p908/abs6/z3 -/
def giltAlsBerichtDerMutter (f : Drittlandfall) (tag : Datum) : Wertung :=
  if Datum.lt ⟨2030, 1, 6⟩ tag then .offen
  else Wertung.und (Wertung.und (Wertung.und f.unterliegtArt19aOder29a f.mutterAusDrittland)
    (Wertung.und f.groessterUmsatzInFuenfJahren f.berichtNachArt29aOffengelegtMitAllenToechtern)) f.taxonomieAngaben

/-! ## Weitere Inkrafttreten (Abs 7 bis 13) -/

/-- § 908 Abs 1 Satz 1, Abs 4 Satz 1, Abs 7, Abs 8 Satz 1 und 3, Abs 9 Satz 1: Die dort genannten Bestimmungen sind ab dem Tag nach der Kundmachung in Kraft.

@key 10001702/p908/abs1/satz1
@key 10001702/p908/abs7
@key 10001702/p908/abs8/satz3
@key 10001702/p908/abs9/satz1 -/
def inKraftAb (tag : Datum) : Bool := Datum.le inkrafttreten tag

/-- § 908 Abs 8 Satz 1: §§ 194, 222 Abs 1 Sätze 2 und 3, 244 Abs 1, 267c Abs 1 neu erstmals für Geschäftsjahre, die nach dem 31. März 2025 beginnen.

@key 10001702/p908/abs8/satz1 -/
def abs8Anwendbar (gjBeginn : Datum) : Bool := Datum.lt ⟨2025, 3, 31⟩ gjBeginn

/-- § 908 Abs 8 Satz 2: § 223 Abs 4 letzter Satz und Abs 6 müssen auf nach dem Inkrafttreten aufgestellte Abschlüsse nicht mehr angewendet werden.

@key 10001702/p908/abs8/satz2 -/
def paragraf223NichtMehrAnzuwenden (abschlussAufgestellt : Datum) : Bool := Datum.lt kundmachung abschlussAufgestellt

/-- § 908 Abs 9 Satz 2: § 277 Abs 1 und Abs 6 Sätze 2 bis 4 und § 280 Abs 1 neu für Einreichungen, die nach dem Tag der Kundmachung bei Gericht einlangen.

@key 10001702/p908/abs9/satz2 -/
def abs9KundmachungAnwendbar (eingelangt : Datum) : Bool := Datum.lt kundmachung eingelangt

/-- § 908 Abs 9 Satz 3: § 277 Abs 4 und § 280 Abs 3 neu für Einreichungen, die nach dem 30. Juni 2026 einlangen.

@key 10001702/p908/abs9/satz3 -/
def abs9SpaeterAnwendbar (eingelangt : Datum) : Bool := Datum.lt ⟨2026, 6, 30⟩ eingelangt

/-- § 908 Abs 9 Satz 4: § 282 Abs 2a ist außer Kraft mit Ablauf des 30. Juni 2026 und nicht mehr anzuwenden, sobald die Pflichten nach § 277 Abs 4 oder § 280 Abs 3 neu gelten.

@key 10001702/p908/abs9/satz4 -/
def paragraf282Abs2aNochAnzuwenden (tag : Datum) (pflichtenNachNeuFassung : Bool) : Bool :=
  Datum.le tag ⟨2026, 6, 30⟩ && !pflichtenNachNeuFassung

/-- § 908 Abs 10: Ist bei Inkrafttreten noch kein Prüfer der Nachhaltigkeitsberichterstattung bestellt und liegt der Abschlussstichtag innerhalb eines halben Jahres davor oder danach, gilt der befugte Abschlussprüfer als bestellt. ‚nein‘: Voraussetzungen fehlen.

@key 10001702/p908/abs10 -/
def abschlusspruefergiltAlsBestellt (nochNichtBeauftragt : Bool) (abschlussstichtag : Datum) (abschlussprueferBefugt : Wertung) : Wertung :=
  if nochNichtBeauftragt && Datum.le ⟨2025, 8, 19⟩ abschlussstichtag && Datum.le abschlussstichtag ⟨2026, 8, 19⟩ then abschlussprueferBefugt
  else .nein

/-- § 908 Abs 11 Satz 1: § 198 Abs 7 (Disagio) außer Kraft mit Ablauf des 31. Dezember 2026; nicht mehr auf Geschäftsjahre anzuwenden, die danach beginnen.

@key 10001702/p908/abs11/satz1 -/
def paragraf198Abs7Anzuwenden (gjBeginn : Datum) : Bool := Datum.le gjBeginn ⟨2026, 12, 31⟩

/-- § 908 Abs 11 Satz 2: § 211 Abs 1 Satz 2 neu erstmals auf Jahresabschlüsse für Geschäftsjahre, die nach dem 31. Dezember 2026 beginnen.

@key 10001702/p908/abs11/satz2 -/
def paragraf211Neu (gjBeginn : Datum) : Bool := Datum.lt ⟨2026, 12, 31⟩ gjBeginn

/-- § 908 Abs 11 Satz 3: Die Behandlung von Verbindlichkeiten aus früheren Jahresabschlüssen darf nach altem Recht fortgeführt werden; für andere sagt der Satz nichts.

@key 10001702/p908/abs11/satz3 -/
def fortfuehrungErlaubt (ausFrueheremJahresabschluss : Wertung) : Wertung :=
  if ausFrueheremJahresabschluss = .ja then .ja else .offen

/-- § 908 Abs 12 Satz 1: § 277 Abs 2, 2a und 8 treten mit Ablauf des 31. März 2026 außer Kraft; an diesem Tag gelten sie noch.

@key 10001702/p908/abs12/satz1 -/
def paragraf277Abs2NochAnzuwenden (tag : Datum) : Bool := Datum.le tag ⟨2026, 3, 31⟩

/-- § 908 Abs 12 Satz 2: § 277 Abs 6 Satz 1 und die gebührenfreie Abfrage von Konzernabschlüssen großer Aktiengesellschaften für Einreichungen nach diesem Tag.

@key 10001702/p908/abs12/satz2 -/
def abs12NeuFuerEinreichung (eingereicht : Datum) : Bool := Datum.lt ⟨2026, 3, 31⟩ eingereicht

/-- § 908 Abs 12 Satz 3: Konzernabschlüsse einer großen AG sind gebührenfrei abfragbar, wenn nach dem 31. März 2026 eingereicht; für andere sagt der Satz nichts.

@key 10001702/p908/abs12/satz3 -/
def gebuehrenfreiAbfragbar (konzernabschlussGrosserAG : Wertung) (eingereicht : Datum) : Wertung :=
  if konzernabschlussGrosserAG = .ja ∧ abs12NeuFuerEinreichung eingereicht then .ja else .offen

/-- § 908 Abs 13 Satz 1 und 2: § 284 neu für Zwangsstrafen wegen Unterlagen mit Abschlussstichtag nach dem 31. März 2026, sonst die bisherige Fassung.

@key 10001702/p908/abs13/satz1
@key 10001702/p908/abs13/satz2 -/
def zwangsstrafeNeu (abschlussstichtag : Datum) : Bool := Datum.lt ⟨2026, 3, 31⟩ abschlussstichtag

/-- § 908 Abs 13 Satz 3: Inhaltliche Verstöße der Nachhaltigkeitsberichterstattung werden in den ersten drei Geschäftsjahren nur bestraft, wenn Vertreter und Gesellschaft einer rechtskräftigen Aufforderung nicht nachkommen; danach sagt der Satz nichts.

@key 10001702/p908/abs13/satz3 -/
def zwangsstrafeInhaltZulaessig (geschaeftsjahrDerAnwendung : Nat) (rechtskraeftigeAufforderungNichtBefolgt : Wertung) : Wertung :=
  if 1 ≤ geschaeftsjahrDerAnwendung ∧ geschaeftsjahrDerAnwendung ≤ 3 then rechtskraeftigeAufforderungNichtBefolgt else .offen

/-! ## Sätze -/

/-- Beispiel: Geschäftsjahr 2026, Stichtag 31. 12. 2026, groß. -/
def beispiel : Unternehmen :=
  { gjBeginn := ⟨2026, 1, 1⟩, abschlussstichtag := ⟨2026, 12, 31⟩, groesse := ⟨450000001, 1001⟩, freiwillig := false }

/-- **Befund (§ 908 Abs 2a):** Verpflichtet ist nur, wer beide Schwellen übersteigt. -/
theorem schwellen_908 :
    befreitNachGroesse ⟨450000001, 1001⟩ = false ∧ befreitNachGroesse ⟨450000000, 1001⟩ = true ∧
      befreitNachGroesse ⟨450000001, 1000⟩ = true ∧ befreitNachGroesse ⟨450000000, 1000⟩ = true ∧
      befreitNachGroesse ⟨900000000, 500⟩ = true ∧ befreitNachGroesse ⟨100, 5000⟩ = true := by decide

/-- **Befund (§ 908 Abs 1, 2, 2a, 2b):** Neue Fassung nur ab Geschäftsjahr 2024, bei Abschlussstichtag ab Inkrafttreten und über beiden Schwellen; sonst freiwillig oder bisheriges Recht. -/
theorem regime_908 :
    inkrafttreten = ⟨2026, 2, 19⟩ ∧
      regime beispiel = .neu ∧
      regime { beispiel with gjBeginn := ⟨2025, 2, 20⟩, abschlussstichtag := ⟨2026, 2, 19⟩ } = .neu ∧
      regime { beispiel with gjBeginn := ⟨2025, 2, 19⟩, abschlussstichtag := ⟨2026, 2, 18⟩ } = .bisher ∧
      regime { beispiel with gjBeginn := ⟨2025, 1, 1⟩, abschlussstichtag := ⟨2025, 12, 31⟩, freiwillig := true } = .neuFreiwillig ∧
      regime { beispiel with groesse := ⟨450000000, 5000⟩ } = .bisher ∧
      regime { beispiel with groesse := ⟨450000000, 5000⟩, freiwillig := true } = .neuFreiwillig ∧
      regime { beispiel with gjBeginn := ⟨2023, 12, 31⟩, abschlussstichtag := ⟨2024, 12, 30⟩, freiwillig := true } = .bisher ∧
      regime { beispiel with gjBeginn := ⟨2024, 1, 1⟩, abschlussstichtag := ⟨2024, 12, 31⟩, freiwillig := true } = .neuFreiwillig ∧
      neueBerichtspflicht .ja .neu = .ja ∧ neueBerichtspflicht .ja .bisher = .nein ∧
      neueBerichtspflicht .ja .neuFreiwillig = .nein ∧ neueBerichtspflicht .offen .neu = .offen := by decide +kernel

/-- **Befund (§ 243b Abs 1, § 908 Abs 2a):** Den eigenen Bericht müssen nur große Unternehmen von öffentlichem Interesse über beiden Schwellen erstellen: Bei 800 Arbeitnehmern nicht, ohne öffentliches Interesse auch bei 1001 nicht, und eine befreite Tochter nicht. -/
theorem einzelbericht_908 :
    einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .ja ∧
      einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 800 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .nein ∧
      einzelberichtPflichtNeu ⟨false, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .nein ∧
      einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .ja = .nein ∧
      einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .offen = .offen := by decide +kernel

/-- **Befund (§ 908 Abs 3):** Befreite nennen ihren Bericht nichtfinanziell, freiwillige geben die neue Fassung an; Verpflichtete und wer keinen Bericht erstellt, sind nicht erfasst. -/
theorem bezeichnung_908 :
    bezeichnungAbs3 beispiel true = none ∧
      bezeichnungAbs3 { beispiel with groesse := ⟨1, 1⟩ } true = some .nichtfinanziell ∧
      bezeichnungAbs3 { beispiel with groesse := ⟨1, 1⟩ } false = none ∧
      bezeichnungAbs3 { beispiel with groesse := ⟨1, 1⟩, freiwillig := true } true = some .nachNeuemRecht ∧
      bezeichnungAbs3 { beispiel with gjBeginn := ⟨2023, 1, 1⟩, abschlussstichtag := ⟨2023, 12, 31⟩, groesse := ⟨1, 1⟩ } true = none ∧
      bezeichnungAbs3 { beispiel with gjBeginn := ⟨2023, 12, 31⟩, abschlussstichtag := ⟨2024, 12, 30⟩, groesse := ⟨1, 1⟩ } true = none ∧
      bezeichnungAbs3 { beispiel with gjBeginn := ⟨2024, 1, 1⟩, abschlussstichtag := ⟨2024, 12, 31⟩, groesse := ⟨1, 1⟩ } true = some .nichtfinanziell ∧
      verpflichtet { beispiel with gjBeginn := ⟨2023, 12, 31⟩ } = false ∧ verpflichtet { beispiel with gjBeginn := ⟨2024, 1, 1⟩ } = true := by decide +kernel

/-- **Befund (§ 908 Abs 1 Satz 3, Abs 2b Satz 3, Abs 4):** Das elektronische Format erst ab dem ersten Geschäftsjahr, für das die Verordnung geändert gilt; halber Höchstbetrag bis zur hinreichenden Sicherheit. -/
theorem abs1_bis_4_908 :
    elektronischesFormatAnwendbar none ⟨2027, 1, 1⟩ = .offen ∧ elektronischesFormatAnwendbar (some ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ = .ja ∧
      elektronischesFormatAnwendbar (some ⟨2027, 1, 1⟩) ⟨2026, 12, 31⟩ = .nein ∧
      pruefungGiltAlsErforderlich ⟨2024, 1, 1⟩ = .ja ∧ pruefungGiltAlsErforderlich ⟨2023, 12, 31⟩ = .offen ∧
      haftungshoechstbetragCent 1000 true = 500 ∧ haftungshoechstbetragCent 1000 false = 1000 ∧
      hinreichendeSicherheitGilt .ja none ⟨2027, 1, 1⟩ = .ja ∧
      hinreichendeSicherheitGilt .nein none ⟨2027, 1, 1⟩ = .nein ∧
      hinreichendeSicherheitGilt .nein (some ⟨2028, 1, 1⟩) ⟨2027, 12, 31⟩ = .nein ∧
      hinreichendeSicherheitGilt .nein (some ⟨2028, 1, 1⟩) ⟨2028, 1, 1⟩ = .ja ∧
      hinreichendeSicherheitGilt .offen none ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- **Befund (§ 908 Abs 5, 6):** Die Darstellungen nur in den ersten drei Jahren; die Drittlandregel bis 6. 1. 2030. -/
theorem abs5_6_908 :
    darstellungspflichtAbs5 1 false = .ja ∧ darstellungspflichtAbs5 3 false = .ja ∧
      darstellungspflichtAbs5 4 false = .offen ∧ darstellungspflichtAbs5 0 false = .offen ∧ darstellungspflichtAbs5 1 true = .offen ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .ja, .ja, .ja⟩ ⟨2030, 1, 6⟩ = .ja ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .ja, .ja, .ja⟩ ⟨2030, 1, 7⟩ = .offen ∧
      giltAlsBerichtDerMutter ⟨.nein, .ja, .ja, .ja, .ja⟩ ⟨2027, 1, 1⟩ = .nein ∧
      giltAlsBerichtDerMutter ⟨.ja, .nein, .ja, .ja, .ja⟩ ⟨2027, 1, 1⟩ = .nein ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .nein, .ja, .ja⟩ ⟨2027, 1, 1⟩ = .nein ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .ja, .nein, .ja⟩ ⟨2027, 1, 1⟩ = .nein ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .ja, .ja, .nein⟩ ⟨2027, 1, 1⟩ = .nein ∧
      giltAlsBerichtDerMutter ⟨.ja, .ja, .ja, .ja, .offen⟩ ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- **Befund (§ 908 Abs 7 bis 10):** Grenztage der Inkrafttreten und Einreichungsregeln. -/
theorem abs7_10_908 :
    inKraftAb ⟨2026, 2, 19⟩ = true ∧ inKraftAb ⟨2026, 2, 18⟩ = false ∧
      abs8Anwendbar ⟨2025, 4, 1⟩ = true ∧ abs8Anwendbar ⟨2025, 3, 31⟩ = false ∧
      paragraf223NichtMehrAnzuwenden ⟨2026, 2, 19⟩ = true ∧ paragraf223NichtMehrAnzuwenden ⟨2026, 2, 18⟩ = false ∧
      abs9KundmachungAnwendbar ⟨2026, 2, 19⟩ = true ∧ abs9KundmachungAnwendbar ⟨2026, 2, 18⟩ = false ∧
      abs9SpaeterAnwendbar ⟨2026, 7, 1⟩ = true ∧ abs9SpaeterAnwendbar ⟨2026, 6, 30⟩ = false ∧
      paragraf282Abs2aNochAnzuwenden ⟨2026, 6, 30⟩ false = true ∧ paragraf282Abs2aNochAnzuwenden ⟨2026, 7, 1⟩ false = false ∧
      paragraf282Abs2aNochAnzuwenden ⟨2026, 6, 30⟩ true = false ∧
      abschlusspruefergiltAlsBestellt true ⟨2025, 8, 19⟩ .ja = .ja ∧ abschlusspruefergiltAlsBestellt true ⟨2025, 8, 18⟩ .ja = .nein ∧
      abschlusspruefergiltAlsBestellt true ⟨2026, 8, 19⟩ .ja = .ja ∧ abschlusspruefergiltAlsBestellt true ⟨2026, 8, 20⟩ .ja = .nein ∧
      abschlusspruefergiltAlsBestellt false ⟨2025, 12, 31⟩ .ja = .nein ∧
      abschlusspruefergiltAlsBestellt true ⟨2025, 12, 31⟩ .offen = .offen := by decide +kernel

/-- **Befund (§ 908 Abs 11 bis 13):** Grenztage der Übergänge um 2026/2027. -/
theorem abs11_13_908 :
    paragraf198Abs7Anzuwenden ⟨2026, 12, 31⟩ = true ∧ paragraf198Abs7Anzuwenden ⟨2027, 1, 1⟩ = false ∧
      paragraf211Neu ⟨2027, 1, 1⟩ = true ∧ paragraf211Neu ⟨2026, 12, 31⟩ = false ∧
      fortfuehrungErlaubt .ja = .ja ∧ fortfuehrungErlaubt .nein = .offen ∧
      paragraf277Abs2NochAnzuwenden ⟨2026, 3, 31⟩ = true ∧ paragraf277Abs2NochAnzuwenden ⟨2026, 4, 1⟩ = false ∧
      abs12NeuFuerEinreichung ⟨2026, 4, 1⟩ = true ∧ abs12NeuFuerEinreichung ⟨2026, 3, 31⟩ = false ∧
      gebuehrenfreiAbfragbar .ja ⟨2026, 4, 1⟩ = .ja ∧ gebuehrenfreiAbfragbar .ja ⟨2026, 3, 31⟩ = .offen ∧
      gebuehrenfreiAbfragbar .nein ⟨2026, 4, 1⟩ = .offen ∧
      zwangsstrafeNeu ⟨2026, 4, 1⟩ = true ∧ zwangsstrafeNeu ⟨2026, 3, 31⟩ = false ∧
      zwangsstrafeInhaltZulaessig 3 .nein = .nein ∧ zwangsstrafeInhaltZulaessig 1 .ja = .ja ∧
      zwangsstrafeInhaltZulaessig 4 .nein = .offen ∧ zwangsstrafeInhaltZulaessig 0 .nein = .offen := by decide +kernel

end AustrianLawLean.UGB.UebergangNachhaltigkeitsbericht
