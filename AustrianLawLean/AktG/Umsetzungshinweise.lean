import AustrianLawLean.Grundlagen.Wertung

/-!
# Umsetzungshinweise aus elf Änderungsgesetzen zum Aktiengesetz (BGBl. I Nr. 70/2008 bis BGBl. I Nr. 25/2026)

Elf Artikel unter ‚Übergangsbestimmungen‘ sagen nur, welche Richtlinie oder Verordnung der Union das Änderungsgesetz umsetzt; einer (Art. 4 aus BGBl. I Nr. 25/2026) benennt außerdem die zuständige Stelle. Keiner nennt eine Voraussetzung, eine Rechtsfolge, einen Stichtag oder eine erste Anwendung: es gibt nichts zu rechnen. Das Modul ist ein Nachweis der Durchsicht und enthält keine Definition. Die Übergangsregeln mit Inhalt stehen in `AktG/UebergangNovellen` und `AktG/EuroUmstellung`.

| Novelle | Stelle | Rechtsakt der Union |
|---|---|---|
| BGBl. I Nr. 53/2011 | Art. 10 (`NOR40130165`) | Richtlinie 2009/109/EG (Berichts- und Dokumentationspflichten bei Verschmelzungen und Spaltungen) |
| BGBl. I Nr. 70/2008 | Art. 11 § 1 (`NOR40098229`) | Richtlinien 2006/43/EG und 2006/46/EG (Abschlussprüfung, Jahresabschluss) |
| BGBl. I Nr. 71/2009 | Art. 11 § 2 (`NOR40109488`) | Richtlinie 2007/36/EG (Aktionärsrechte) |
| BGBl. I Nr. 107/2017 | Art. 1 (`NOR40194641`) | Richtlinie 2014/65/EU, delegierte Richtlinie (EU) 2017/593; Vollzug der Verordnungen (EU) Nr. 600/2014, 2017/565, 2017/567 |
| BGBl. I Nr. 25/2026 | Art. 4 (`NOR40277162`) | Richtlinie (EU) 2022/2381 (Geschlechter in Leitungsorganen) |
| BGBl. I Nr. 63/2019 | Art. 5 (`NOR40216749`) | Richtlinie (EU) 2017/828 (Mitwirkung der Aktionäre) |
| BGBl. I Nr. 186/2022 | Art. 8 (`NOR40248486`) | Richtlinie (EU) 2019/1151 (digitale Werkzeuge) |
| BGBl. I Nr. 78/2023 | Art. 9 (`NOR40254308`) | Richtlinie (EU) 2019/2121 (grenzüberschreitende Umgründungen) |
| BGBl. I Nr. 43/2016 | Art. 15 (`NOR40181336`) | Richtlinie 2014/56/EU (Abschlussprüfung) |
| BGBl. I Nr. 69/2015 | Art. 1 (`NOR40171423`) | Verordnung (EU) Nr. 909/2014 (Zentralverwahrer) |
| BGBl. I Nr. 178/2023 | Art. 7 (`NOR40258377`) | Art. 13i der Richtlinie (EU) 2017/1132 in der Fassung der Richtlinie (EU) 2019/1151 |

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): Art. 10 (`NOR40130165`), Art. 11 § 1 (`NOR40098229`), Art. 11 § 2 (`NOR40109488`), Art. 1 (`NOR40194641`), Art. 4 (`NOR40277162`), Art. 5 (`NOR40216749`), Art. 8 (`NOR40248486`), Art. 9 (`NOR40254308`), Art. 15 (`NOR40181336`), Art. 1 (`NOR40171423`), Art. 7 (`NOR40258377`). Die Nummern ‚Art. 1‘, ‚Art. 5‘, ‚Art. 8‘ und ‚Art. 10‘ kommen beim AktG mehrfach vor; ihre Schlüssel tragen deshalb die Dokumentnummer.

Zitate:
* **Art. 10 AktG (BGBl. I Nr. 53/2011):**
  * Art 10: „Mit diesem Bundesgesetz wird die Richtlinie 2009/109/EG zur Änderung der Richtlinien 77/91/EWG, 78/855/EWG und 82/891/EWG des Rates sowie der Richtlinie 2005/56/EG hinsichtlich der Berichts- und Dokumentationspflichten bei Verschmelzungen und Spaltungen, ABl. Nr. L 259 vom 2.10.2009 S. 14, umgesetzt.“
* **Art. 11 § 1 AktG (BGBl. I Nr. 70/2008):**
  * Art 11 § 1: „Durch dieses Bundesgesetz werden die Richtlinie 2006/43/EG des Europäischen Parlaments und des Rates vom 17.5.2006 über Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen, zur Änderung der Richtlinien 78/660/EWG und 83/349/EWG des Rates und zur Aufhebung der Richtlinie 48/253/EWG des Rates, ABl. Nr. L 157 S. 87 vom 9.6.2006, sowie die Richtlinie 2006/46/EG des Europäischen Parlaments und des Rates vom 14.6.2006 zur Änderung der Richtlinien des Rats 78/660/EWG über den Jahresabschluss von Gesellschaften bestimmter Rechtsformen, 83/349/EWG über den konsolidierten Abschluss, 86/635/EWG über den Jahresabschluss und den konsolidierten Abschluss von Banken und anderen Finanzinstituten und 91/674/EWG über den Jahresabschluss und den konsolidierten Abschluss von Versicherungsunternehmen, ABl. Nr. L 224 S. 1 vom 16.8.2006, umgesetzt.“
* **Art. 11 § 2 AktG (BGBl. I Nr. 71/2009):**
  * Art 11 § 2: „Mit diesem Bundesgesetz wird die Richtlinie 2007/36/EG des Europäischen Parlaments und des Rates vom 11. Juli 2007 über die Ausübung bestimmter Rechte von Aktionären in börsenotierten Gesellschaften, ABl. Nr. L 184 vom 14.7.2007, S. 17, umgesetzt.“
* **Art. 1 AktG (BGBl. I Nr. 107/2017):**
  * Art 1 Satz 1: „Mit diesem Bundesgesetz werden folgende Rechtsakte der Europäischen Union umgesetzt:“
  * Art 1 Z 1 (erste Aufzählung): „die Richtlinie 2014/65/EU über Märkte für Finanzinstrumente sowie zur Änderung der Richtlinien 2002/92/EG und 2011/61/EU, ABl. Nr. L 173 vom 12.06.2014 S. 349, zuletzt geändert durch die Richtlinie (EU) 2016/1034, ABl. Nr. L 175 vom 23.06.2016 S. 8, in der Fassung der Berichtigung, ABl. Nr. L 64 vom 10.03.2017 S. 116 und“
  * Art 1 Z 2 (erste Aufzählung): „die delegierte Richtlinie (EU) 2017/593 zur Ergänzung der Richtlinie 2014/65/EU im Hinblick auf den Schutz der Finanzinstrumente und Gelder von Kunden, Produktüberwachungspflichten und Vorschriften für die Entrichtung beziehungsweise Gewährung oder Entgegennahme von Gebühren, Provisionen oder anderen monetären oder nicht-monetären Vorteilen, ABl. Nr. L 87 S. 500.“
  * Art 1 (zweiter Satz): „Weiters dient dieses Bundesgesetz dem wirksamen Vollzug folgender Rechtsakte der Europäischen Union:“
  * Art 1 Z 1 (zweite Aufzählung): „der Verordnung (EU) Nr. 600/2014 über Märkte für Finanzinstrumente und zur Änderung der Verordnung (EU) Nr. 648/2012, ABl. Nr. L 173 vom 12.06.2014 S. 84, zuletzt geändert durch die Verordnung (EU) 2016/1033, ABl. Nr. L 175 vom 23.06.2016 S. 1,“
  * Art 1 Z 2 (zweite Aufzählung): „der delegierten Verordnung (EU) 2017/565 zur Ergänzung der Richtlinie 2014/65/EU in Bezug auf die organisatorischen Anforderungen an Wertpapierfirmen und die Bedingungen für die Ausübung ihrer Tätigkeit sowie in Bezug auf die Definition bestimmter Begriffe für die Zwecke der genannten Richtlinie, ABl. Nr. L 87 S. 1, und“
  * Art 1 Z 3 (zweite Aufzählung): „der delegierten Verordnung (EU) 2017/567 zur Ergänzung der Verordnung (EU) Nr. 600/2014 im Hinblick auf Begriffsbestimmungen, Transparenz, Portfoliokomprimierung und Aufsichtsmaßnahmen zur Produktintervention und zu den Positionen, ABl. Nr. L 87 S. 90.“
* **Art. 4 AktG (BGBl. I Nr. 25/2026):**
  * Art 4 Abs 1: „Die Stelle zur Förderung, Analyse, Beobachtung und Unterstützung einer ausgewogenen Vertretung der Geschlechter in den Leitungsorganen börsenotierter Aktiengesellschaften ist das Bundesministerium für Frauen, Wissenschaft und Forschung.“
  * Art 4 Abs 2: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2022/2381 zur Gewährleistung einer ausgewogeneren Vertretung von Frauen und Männern unter den Direktoren börsenotierter Gesellschaften und über damit zusammenhängende Maßnahmen, ABl. Nr. L 315 vom 7.12.2022 S. 44, umgesetzt.“
* **Art. 5 AktG (BGBl. I Nr. 63/2019):**
  * Art 5: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2017/828 zur Änderung der Richtlinie 2007/36/EG im Hinblick auf die Förderung der langfristigen Mitwirkung der Aktionäre, ABl. Nr. L 132 vom 20.5.2017 S. 1, umgesetzt.“
* **Art. 8 AktG (BGBl. I Nr. 186/2022):**
  * Art 8: „Dieses Bundesgesetz dient der Umsetzung der Richtlinie (EU) 2019/1151 zur Änderung der Richtlinie (EU) 2017/1132 im Hinblick auf den Einsatz digitaler Werkzeuge und Verfahren im Gesellschaftsrecht, ABl. Nr. L 186 vom 11.07.2019 S. 80.“
* **Art. 9 AktG (BGBl. I Nr. 78/2023):**
  * Art 9: „Mit diesem Bundesgesetz wird die Richtlinie (EU) 2019/2121 zur Änderung der Richtlinie (EU) 2017/1132 in Bezug auf grenzüberschreitende Umwandlungen, Verschmelzungen und Spaltungen, ABl. Nr. L 321 vom 12.12.2019 S. 1, umgesetzt.“
* **Art. 15 AktG (BGBl. I Nr. 43/2016):**
  * Art 15: „Mit diesem Bundesgesetz wird die Richtlinie 2014/56/EU Richtlinie 2014/56/EU zur Änderung der Richtlinie 2006/43/EG über Abschlussprüfungen von Jahresabschlüssen und konsolidierten Abschlüssen, ABl. Nr. L 158 vom 27.05.2014 S. 196 umgesetzt.“
* **Art. 1 AktG (BGBl. I Nr. 69/2015):**
  * Art 1: „Dieses Bundesgesetz dient dem Wirksamwerden der Verordnung (EU) Nr. 909/2014 zur Verbesserung der Wertpapierlieferungen und -abrechnungen in der Europäischen Union und über Zentralverwahrer sowie zur Änderung der Richtlinien 98/26/EG und 2014/65/EU und der Verordnung (EU) Nr. 236/2012, ABl. Nr. L 257 vom 28.08.2014 S. 1.“
* **Art. 7 AktG (BGBl. I Nr. 178/2023):**
  * Art 7: „Mit diesem Bundesgesetz wird Art. 13i der Richtlinie (EU) 2017/1132 über bestimmte Aspekte des Gesellschaftsrechts, ABl. Nr. L 169 vom 30.06.2017 S. 46, in der Fassung der Richtlinie (EU) 2019/1151 betreffend den Einsatz digitaler Werkzeuge und Verfahren im Gesellschaftsrecht, ABl. Nr. L 186 vom 11.07.2019 S. 80, umgesetzt.“

Die Anmerkungen der RIS-Redaktion bei Art. 4 und Art. 7 sind kein Gesetzestext und werden nicht zitiert.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt: Die Texte haben keinen Tatbestand, zu dem Rechtsprechung zu erwarten wäre; das heißt nicht ‚keine Rechtsprechung‘.

## Spannungen

Keine. Die Texte enthalten nur Hinweise auf Unionsrecht und eine Benennung.

## Befunde

* **Nichts zu prüfen:** Die Texte haben keine prüfbare Voraussetzung, keine Rechtsfolge und keinen Tag. Ob und ab wann die geänderten Bestimmungen gelten, steht anderswo.
* **Inhalt der Rechtsakte:** Ob das Gesetz sie vollständig und richtig umsetzt, prüft das Modul nicht; ihr Wortlaut ist nicht gelesen.

**Annahmen:** Die Zuordnung eines Artikels zu seinem Änderungsgesetz stammt aus der Überschrift im RIS.

## Nicht modelliert

* @nicht-modelliert art10@NOR40130165/t1: Umsetzungshinweis (BGBl. I Nr. 53/2011); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art11p1/t1: Umsetzungshinweis (BGBl. I Nr. 70/2008); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art11p2/t1: Umsetzungshinweis (BGBl. I Nr. 71/2009); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art1@NOR40194641/t1/satz1: Umsetzungs- und Vollzugshinweis (BGBl. I Nr. 107/2017), zwei Sätze unter demselben Schlüssel; ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art1@NOR40194641/z1: Aufzählung der Rechtsakte zum Hinweis (BGBl. I Nr. 107/2017); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art1@NOR40194641/z2: Aufzählung der Rechtsakte zum Hinweis (BGBl. I Nr. 107/2017); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art1@NOR40194641/z3: Aufzählung der Rechtsakte zum Hinweis (BGBl. I Nr. 107/2017); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art4/t1/satz1: Nur die Anmerkung der RIS-Redaktion, kein Normtext.
* @nicht-modelliert art4/abs1: Reine Benennung der zuständigen Stelle (Bundesministerium für Frauen, Wissenschaft und Forschung); keine Voraussetzung und keine Frist, nichts zu rechnen.
* @nicht-modelliert art4/abs2: Umsetzungshinweis (BGBl. I Nr. 25/2026); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art5@NOR40216749/t1: Umsetzungshinweis (BGBl. I Nr. 63/2019); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art8@NOR40248486/t1: Umsetzungshinweis (BGBl. I Nr. 186/2022); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art9/t1: Umsetzungshinweis (BGBl. I Nr. 78/2023); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art15/t1: Umsetzungshinweis (BGBl. I Nr. 43/2016); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art1@NOR40171423/t1: Umsetzungshinweis (BGBl. I Nr. 69/2015); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.
* @nicht-modelliert art7/t1: Umsetzungshinweis (BGBl. I Nr. 178/2023); ohne Voraussetzung, Rechtsfolge oder Zeitbezug.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Umsetzungshinweise zum AktG (BGBl. I Nr. 70/2008 bis 25/2026, nur zitiert) | keine Sätze (Umsetzungshinweise ohne Rechtsfolge)

namespace AustrianLawLean.AktG.Umsetzungshinweise

end AustrianLawLean.AktG.Umsetzungshinweise
