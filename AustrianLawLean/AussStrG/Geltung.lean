import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Zeitliches Regime des AußStrG (§§ 199, 202 bis 204, 207a bis 207r)

Ab welchem Tag ein Absatz der §§ 1 bis 100 im heutigen Wortlaut gilt, steht in `fassungAb` (für Teile eines Absatzes in eigenen Konstanten); `Geltung.stand` entscheidet danach. Wo eine Bestimmung an dem Tag gar nicht galt (§§ 192 bis 198 seit 1. Jänner 2009, § 191 von 1. Jänner 2009 bis 16. August 2015, § 182 Abs 4 bis 16. August 2015), ist der Ausgang `nichtInGeltung`. Datiert rechnen die Funktionen, die einen Tag als Eingabe nehmen. Nicht datiert sind unter anderem §§ 1 bis 3, die Verfahrensregeln der §§ 81 bis 100, die keinen Tag als Eingabe nehmen (etwa §§ 83 Abs 1 bis 4, 84, 85, 87, 93 Abs 1 bis 3, 94, 96), `selbstHandeln`, `vertreterBefugt6`, `vertretungspflicht6`, `auftragBevollmaechtigten`, § 9, § 10 Abs 6, §§ 14 bis 17, § 21, § 23 Abs 2, § 26, `fortsetzungNachRuhen`, § 28 Abs 4 bis 6 und §§ 32 bis 34: Sie gelten für die heutige Rechtslage, und für eine frühere sagen sie nichts. Maßgeblicher Tag ist der in § 203 bzw. § 207h genannte Anknüpfungstag, sonst der Tag der Verfahrenshandlung. Für §§ 116a bis 142 (Paket 5) steht der Beginn je Absatz in `fassungAb` und in eigenen Konstanten (etwa `fassungAb116a` für die Buchstabenparagrafen); die Übergangsbestimmungen sind §§ 207j, 207m, 207p, 207q, 207s und 207t. Spätere Pakete erweitern `fassungAb` und die Übergangsregeln.

Vorfassungen: am 23. Dezember 2026 über die Fassungen des RIS je Stichtag gelesen und Absatz für Absatz verglichen. Seit 1. Jänner 2005 wortgleich (die Vorfassungen änderten nur andere Absätze): § 4 Abs 2; § 5 Abs 1, 3, 4; § 6 Abs 1, 4; § 7 Abs 2; § 10 Abs 1 bis 5; § 13 Abs 1, 3; § 18 Abs 1; § 19 Abs 1, 3, 4, 5; § 20 Abs 1 Satz 1 und 2, Abs 2; § 23 Abs 2; § 25 Abs 1 Z 1 bis 3 und 5, Abs 2; § 30 Abs 1, Abs 2 Satz 1 und 2, Abs 3; § 31 Abs 1 bis 5. Geändert: § 4 Abs 1 (2018), Abs 3 (2009, BGBl I 30/2009); § 5 Abs 2 (2009 und 2018, nur die ABGB-Verweise; das Modell rechnet ab der heutigen Fassung von 2018); § 6 Abs 2 (2018), Abs 3 (26. April 2017, BGBl I 59/2017); § 7 Abs 1 (2009, BGBl I 40/2009); § 10 Abs 6 neu (2011, BGBl I 111/2010); § 13 Abs 2, § 19 Abs 2, § 20 Abs 1 Satz 3 (2018, BGBl I 59/2017); § 23 Abs 1 (2011, BGBl I 111/2010); § 25 Abs 1 Z 4 (2010, BGBl I 58/2010); §§ 18 Abs 2 und 3, 30 Abs 2 Satz 3, 31 Abs 6 neu (2023, BGBl I 77/2023); § 35 (2009: zuerst Bild und Ton, BGBl I 30/2009, dann abgesonderte und Minderjährigenvernehmung, BGBl I 40/2009).

§ 59 Abs 3: Der VfGH hat mit Erkenntnis vom 4. Dezember 2014, G135/2014, die Wortfolge „und 60 Abs. 2“ mit Ablauf des 31. Juli 2015 aufgehoben (Kundmachung BGBl I 1/2015); seit dem 1. August 2015 lautet Abs 3 wie heute. Für den Anlassfall gilt die Aufhebung schon vorher (Art 140 Abs 7 B-VG); das Modell rechnet nur den Stichtag.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 199 (`NOR40079150`), § 202 (`NOR40046830`), § 203 (`NOR40046831`), § 204 (`NOR40079151`), § 205 (`NOR40046833`), § 207a (`NOR40072371`), § 207c (`NOR40105098`), § 207d (`NOR40105200`), § 207e (`NOR40108868`), § 207f (`NOR40114071`), § 207g (`NOR40120171`), § 207h (`NOR40124993`), § 207i (`NOR40147068`), § 207j (`NOR40154224`), § 207k (`NOR40173175`), § 207m (`NOR40192644`), § 207n (`NOR40194087`), § 207o (`NOR40204952`), § 207p (`NOR40245816`), § 207q (`NOR40254144`), § 207r (`NOR40263295`), § 207s (`NOR40270044`), § 207s (`NOR40271291`), § 207t (`NOR40272258`), § 207u (`NOR40277954`).

Zitate:


* § 199 AußStrG: „(1) Dieses Bundesgesetz tritt am 1. Jänner 2005 in Kraft. Es ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor dem In-Kraft-Treten anhängig geworden sind. (2) § 122 Abs. 3 und 4, § 123 Abs. 1 Z 6 und 7, § 124 Abs. 1, § 126 Abs. 1, 3 und 4, § 127 und § 130 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2006 treten mit 1. Juli 2007 in Kraft. Sie sind – soweit im Folgenden nicht anderes bestimmt wird – auch auf Verfahren anzuwenden, die vor dem In-Kraft-Treten dieses Bundesgesetzes anhängig geworden sind.“
* § 202 AußStrG: „Dieses Bundesgesetz ist auf vor dem In-Kraft-Treten dieses Bundesgesetzes anhängig gewordene Streitigkeiten in Angelegenheiten, die statt im streitigen Verfahren nunmehr im Verfahren außer Streitsachen durchzusetzen wären, nicht anzuwenden.“
* § 203 AußStrG: „(1) Die Bestimmungen über die Vertretung im Rekursverfahren und im Revisionsrekursverfahren (§ 6) sind nur dann anzuwenden, wenn das Datum der angefochtenen Entscheidung nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Vertretung im Rechtsmittelverfahren weiter anzuwenden. (2) Die Bestimmungen über die Anfechtbarkeit der Entscheidung über die Verfahrenshilfe (§ 7 Abs. 1) sind nur dann anzuwenden, wenn das Datum der Entscheidung über den Antrag nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Anfechtbarkeit solcher Entscheidungen weiter anzuwenden. (3) Die Bestimmungen über die Zurücknahme des Antrags (§ 11) sind nur dann anzuwenden, wenn der Antrag nach dem 31. Dezember 2004 bei Gericht eingelangt ist. Auf alle bereits vorher eingelangten Anträge sind die bisher in Geltung gestandenen Vorschriften über die Zurücknahme eines Antrags weiter anzuwenden. (4) Die Bestimmungen über die Bekanntmachung von Edikten (§ 24 Abs. 3) sind nur dann anzuwenden, wenn das Datum der bekannt zu machenden Entscheidung nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Edikte sind die bisher in Geltung gestandenen Vorschriften über die Bekanntmachung weiter anzuwenden. (5) Die Bestimmungen über die Unterbrechung und das Ruhen (§§ 25 bis 28) sind nur dann anzuwenden, wenn der den Stillstand auslösende Umstand nach dem 31. Dezember 2004 eingetreten ist. Auf alle vorher eingetretenen Umstände sind die bisher in Geltung gestandenen Vorschriften weiter anzuwenden. (6) Die Bestimmungen über die Beschlusswirkungen und die vorläufige Vollstreckbarkeit (§§ 43 und 44) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt. Für alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Beschlusswirkungen und Vollstreckbarkeit weiter anzuwenden. (7) Die Bestimmungen über den Rekurs und den Revisionsrekurs mit Ausnahme des § 52 (§§ 45 bis 51 und 53 bis 71) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt. Auf alle vorher ergangenen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über Rechtsmittel weiter anzuwenden. § 52 ist bereits ab In-Kraft-Treten dieses Bundesgesetzes anzuwenden. (8) Die Bestimmungen über das Abänderungsverfahren (§§ 72 bis 77) sind nur dann anzuwenden, wenn das Datum der Entscheidung erster Instanz, deren Abänderung beantragt wird, nach dem 31. Dezember 2004 liegt. (9) Die Bestimmungen über den Kostenersatz sind nur dann anzuwenden, wenn die Sache nach dem 31. Dezember 2004 anhängig wurde. Auf alle vorher anhängig gewordenen Verfahren sind die bisher in Geltung gestandenen Vorschriften über den Kostenersatz weiter anzuwenden. (10) Die Bestimmungen über Vollstreckung und Zwangsmittel (§§ 79 und 80) sind nur dann anzuwenden, wenn das Vollstreckungsverfahren oder die Durchsetzung der Verfügung nach dem 31. Dezember 2004 eingeleitet wurde. Auf alle anderen Verfahren zur Durchsetzung von außerstreitigen Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Vollziehung weiter anzuwenden.“
* § 207c AußStrG: „§§ 4, 5, 35 und 83 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2009 treten mit 1. April 2009 in Kraft.“
* § 207d AußStrG: „§§ 7, 10a und § 35 in der Fassung des 2. Gewaltschutzgesetzes, BGBl. I Nr. 40/2009, treten mit 1. Juni 2009 in Kraft.“
* § 207g AußStrG: „Die §§ 25 Abs. 1 und 154 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
* § 207h AußStrG: „Die §§ 10 und 46 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Juli 2011 in Kraft. Die §§ 23 und 47 in der Fassung des Budgetbegleitgesetzes 2011, BGBl. I Nr. 111/2010, treten mit 1. Mai 2011 in Kraft. § 10 in der Fassung des genannten Bundesgesetzes ist auf Schriftsätze anzuwenden, die nach dem 30. Juni 2011 bei Gericht einlangen. § 46 in der Fassung des Budgetbegleitgesetzes 2011 ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. Juni 2011 liegt. § 47 in der Fassung des Budgetbegleitgesetzes 2011 ist anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 30. April 2011 liegt.“
* § 207m AußStrG: „(1) Die §§ 4, 6 Abs. 2, 13, 19, 20, 82, 102 Abs. 3, 116a bis 131c, 131e, 131g, 132, 132a, 133 bis 141, 145a und 154 samt Überschriften sowie die Überschrift des 10. Abschnittes in der Fassung des 2. Erwachsenenschutz-Gesetzes, BGBl. I Nr. 59/2017 (2. ErwSchG), treten, soweit im Folgenden nichts anderes bestimmt ist, mit 1. Juli 2018 in Kraft und sind auf Verfahren anzuwenden, die nach dem 30. Juni 2018 anhängig sind oder anhängig werden. (2) Die §§ 6 Abs. 3, 88, 90, 102 Abs. 3, 105, 106, 106a, 107a, 110, 133 Abs. 3, 135 Abs. 1 und 140 in der Fassung des Art. 6 Z 3 2. ErwSchG treten mit dem auf die Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft. (3) Ein im Zeitpunkt des Inkrafttretens des 2. ErwSchG anhängiges Verfahren über die Bestellung eines Sachwalters ist nach den §§ 116a bis 126 in der Fassung des 2. ErwSchG in erster Instanz fortzusetzen; ein in höherer Instanz anhängiges Verfahren ist – wenn noch Entscheidungsgrundlagen fehlen – dem Erstgericht zu überweisen und von diesem so fortzusetzen, als ob das Rechtsmittelgericht die Entscheidung aufgehoben und das Verfahren an die erste Instanz zurückverwiesen hätte. Es liegt im Ermessen des Gerichts, ob es den Erwachsenenschutzverein (§ 1 ErwSchVG) mit einer Abklärung im Sinn des § 117a beauftragt. Ist ein einstweiliger Sachwalter bestellt, so ist er mit Inkrafttreten des 2. ErwSchG einstweiliger Erwachsenenvertreter. (4) Für im Zeitpunkt des Inkrafttretens des 2. ErwSchG anhängige Verfahren auf Änderung, Übertragung oder Beendigung der Sachwalterschaft gilt Abs. 3 sinngemäß.“
* § 207o AußStrG: „§§ 5, 120, 126, 128, 135, 137, 156, 157, 167, 176, 178 und 181 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2018, treten mit 1. August 2018 in Kraft.“
* § 207k Abs 1 AußStrG: „Die §§ 59, 123, 145, 145a, 151, 152, 155, 156, 158, 165 Abs. 1 Z 2 und Abs. 2, 166, 168, 174, 174a, 178 und 181 in der Fassung des Erbrechts-Änderungsgesetzes 2015 (ErbRÄG 2015), BGBl. I Nr. 87/2015, treten mit 1. Jänner 2017 in Kraft.“
* § 207f AußStrG: „§ 104a in der Fassung des Bundesgesetzes BGBl. I Nr. 137/2009 tritt mit 1. Juli 2010 in Kraft.“
* § 207n AußStrG: „Der 7a. Abschnitt in der Fassung des KindRückG 2017, BGBl. I Nr. 130/2017, tritt mit 1. September 2017 in Kraft.“
* § 207u AußStrG: „§ 107b samt Überschrift in der Fassung des Bundesgesetzes BGBl. I Nr. 40/2026, tritt mit 12. Juni 2026 in Kraft und ist auf Verfahren anzuwenden, die nach dem 11. Juni 2026 anhängig werden.“
* § 207q AußStrG: „§ 18 Abs. 2 und 3, § 30 Abs. 2, § 31 Abs. 6, § 78 Abs. 4, § 95 Abs. 2, § 107 Abs. 1 Z 2a, § 118 Abs. 4, § 120a, § 121 Abs. 6 und § 131 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 77/2023 treten mit 14. Juli 2023 in Kraft.“
* § 204 AußStrG: „(1) Auf vor In-Kraft-Treten dieses Bundesgesetzes erklärte Zustimmungen zu Annahmen an Kindes statt sind die bisher geltenden Bestimmungen weiter anzuwenden. (2) Die Bestimmungen über die Vertretung im Scheidungsverfahren (§ 93 Abs. 1 letzter Satz) sind nur dann anzuwenden, wenn der Scheidungsantrag nach dem 31. Dezember 2004 bei Gericht eingelangt ist. Sonst sind die bisher in Geltung gestandenen Vorschriften über die Vertretung im Scheidungsverfahren weiter anzuwenden. (3) Die Bestimmungen über die Wirksamkeit einer Verzichtserklärung im Scheidungsverfahren (§ 95 Abs. 2) sind nur auf Erklärungen anzuwenden, die nach dem 31. Dezember 2004 abgegeben wurden. (4) Die Bestimmungen über Auskunftspflichten in Unterhaltssachen (§ 102) treten mit dem der Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft. (5) Die Bestimmungen über die Gewährung von Verfahrenshilfe an Minderjährige zur Erhebung eines Revisionsrekurses (§ 104 Abs. 3) sind nur dann anzuwenden, wenn das Datum der anzufechtenden Entscheidung nach dem 31. Dezember 2004 liegt. (6) Die Bestimmungen über das Verfahren zur zwangsweisen Durchsetzung einer gerichtlichen oder gerichtlich genehmigten Regelung der Obsorge oder des Rechts auf persönlichen Verkehr (§ 110) sind nur dann anzuwenden, wenn das Vollstreckungsverfahren oder die Durchsetzung der Verfügung nach dem 31. Dezember 2004 eingeleitet wurde. Auf alle anderen Verfahren zur Durchsetzung solcher Entscheidungen sind die bisher in Geltung gestandenen Vorschriften über die Vollziehung weiter anzuwenden. (7) Die Bestimmungen über die Rechnungslegung (§§ 134 bis 138) sind auf solche Rechnungslegungsperioden anzuwenden, die nach dem 31. Dezember 2004 beginnen. Sonst sind die bisher in Geltung gestandenen Vorschriften über die Rechnungslegung weiter anzuwenden. (8) § 130 in der Fassung des Bundesgesetzes BGBl. I Nr. 92/2006 hat auf vom Gericht vor dem In-Kraft-Treten dieses Bundesgesetzes festgelegte Fristen keinen Einfluss. Ist zu diesem Zeitpunkt seit der letzten Berichterstattung über ein Jahr verstrichen und ist keine gerichtliche Frist festgelegt, so hat der Sachwalter längstens binnen eines halben Jahres zu berichten.“
* § 207a AußStrG: „§ 82 Abs. 3 und § 101 Abs. 5 jeweils in der Fassung des Bundesgesetzes BGBl. I Nr. 8/2006 treten mit dem der Kundmachung dieses Bundesgesetzes folgenden Tag in Kraft. Diese Bestimmungen sind auch auf Verfahren anzuwenden, die vor ihrem In-Kraft-Treten anhängig geworden sind und zum Zeitpunkt ihres In-Kraft-Tretens noch anhängig sind; § 64 Abs. 3 ZPO bleibt unberührt.“
* § 207e AußStrG: „Die §§ 90, 91a bis 91d, 95, 106 und 111a in der Fassung des Bundesgesetzes BGBl. I Nr. 75/2009 treten mit 1. Jänner 2010 in Kraft. Die §§ 95 und 111a AußStrG sind in der Fassung dieses Bundesgesetzes anzuwenden, wenn der Antrag nach dem 31. Dezember 2009 bei Gericht eingebracht wird.“
* § 207i AußStrG: „(1) Die §§ 89, 106a, 106b und 106c in der Fassung des Kindschafts- und Namensrechts-Änderungsgesetzes 2013, BGBl. I Nr. 15/2013, treten mit dem auf die Kundmachung dieses Bundesgesetzes im Bundesgesetzblatt folgenden Tag in Kraft. (2) Die Aufhebung des 3. Abschnitts im II. Hauptstück tritt mit 1. Jänner 2016 in Kraft. (3) Die §§ 95, 101, 104, 104a, 105, 106, 107, 107a, 107b, 108, 109, 110, 111, 112, 115, 132 und 140 in der Fassung des Kindschafts- und Namensrechts-Änderungsgesetzes 2013, BGBl. I Nr. 15/2013, treten mit 1. Februar 2013 in Kraft. Die §§ 101 und 107 Abs. 1 Z 1 in der Fassung dieses Bundesgesetzes sind auf Verfahren anzuwenden, in denen der verfahrenseinleitende Antrag nach dem 31. Jänner 2013 bei Gericht angebracht wurde. § 107a Abs. 2 in der Fassung dieses Bundesgesetzes ist anzuwenden, wenn die Maßnahme des Jugendwohlfahrtsträgers nach dem 31. Jänner 2013 beendet wurde.“
* § 207r AußStrG: „§ 93 Abs. 4 und § 178 Abs. 4. in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2024 treten mit 1. September 2024 in Kraft.“
* § 207j AußStrG: „Der 9a. Abschnitt in der Fassung des Bundesgesetzes BGBl. I Nr. 158/2013 tritt mit 1. November 2013 in Kraft. Er ist auch auf die Anerkennung, Vollstreckbarerklärung und Vollstreckung von Entscheidungen, die vor seinem Inkrafttreten getroffen wurden, sowie auf im Zeitpunkt ihres Inkrafttretens bereits anhängige Verfahren anzuwenden.“
* § 207p AußStrG: „§ 131b in der Fassung des Bundesgesetzes BGBl. I Nr. 147/2022 tritt mit 1. September 2022 in Kraft.“
* § 207s AußStrG: „§ 128 Abs. 3 in der Fassung des Budgetbegleitgesetzes 2025, BGBl. I Nr. 25/2025, tritt mit 1. Juli 2025 in Kraft und ist auch auf alle zu diesem Zeitpunkt bereits eingerichteten gerichtlichen Erwachsenenvertretungen anzuwenden.“
* § 207t AußStrG: „§ 128 Abs. 3 Z 1 in der Fassung des Erwachsenenschutz-Anpassungsgesetz 2025, BGBl. I Nr. 74/2025, tritt mit Ablauf des Tages seiner Kundmachung im Bundesgesetzblatt in Kraft und ist auch auf alle zu diesem Zeitpunkt bereits eingerichteten gerichtlichen Erwachsenenvertretungen anzuwenden.“

@nicht-modelliert p207i/abs2: Aufhebung des 3. Abschnitts im II. Hauptstück, kein Geltungsbeginn der hier modellierten Bestimmungen.

@nicht-modelliert p199/abs2: Inkrafttreten der §§ 122 Abs 3 und 4, 123 Abs 1 Z 6 und 7, 124 Abs 1, 126 Abs 1, 3 und 4, 127 und 130 in der Fassung BGBl I 92/2006 am 1. Juli 2007; das ist Sachwalterrecht vor dem 1. Juli 2018 und wird nicht gerechnet.

## Rechtsprechung

Zum Übergangsrecht der §§ 199 und 203 (Justiz, § 203: 11 Treffer, alle abgefragt):
* § 203, OGH **RS0120055** (`ECLI:AT:OGH0002:2005:RS0120055`, 7Ob90/05v; 6Ob134/24k; 2024-08-27): »In Verfahren, in denen einander Anträge zweier oder mehrerer Parteien gegenüberstehen können, müssen sich die Parteien im Revisionsrekursverfahren anwaltlich vertreten lassen, wenn das Datum der angefochtenen Entscheidung nach dem 31.12.2004 liegt.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Geltung.stand`: beim Revisionsrekurs zählt das Datum der angefochtenen Entscheidung.
* § 203, OGH **RS0121471** (`ECLI:AT:OGH0002:2006:RS0121471`, 1Ob202/06x; 9Ob113/06t; 6Ob290/07a; 2018-03-22): »Die Übergangsbestimmung des § 205 AußStrG betrifft trotz ihrer uneingeschränkten Formulierung nur die besonderen Regeln der §§ 143 bis 185 AußStrG zum Verlassenschaftsverfahren im III. Hauptstück des Gesetzes; demnach bleiben die Übergangsbestimmungen zum I. Hauptstück des Gesetzes unberührt und sind gemäß § 203 Abs 7 AußStrG die neuen Regeln über den Rekurs und den Revisionsrekurs anzuwenden, wenn das Datum der Entscheidung erster Instanz nach dem 31. 12. 2004 liegt; dies bezieht sich auch auf die Anfechtbarkeitsregeln (so schon: 6 Ob 76/06d, 6 Ob 55/06s und 8 Ob 6/06z).« Einordnung: nicht modelliert: § 205 betrifft das Verlassenschaftsverfahren (Paket 6).

## Annahmen

* Ein geänderter Wortlaut gilt erst ab dem Tag der Änderung, auch wenn der Inhalt derselbe geblieben ist (§ 5 Abs 2, § 23 Abs 1): Davor kein Ergebnis.
* **§ 6 und das anhängige Verfahren:** § 207m Abs 1 knüpft § 6 Abs 2 in der Fassung 2018 an das am oder nach dem 1. Juli 2018 anhängige Verfahren, § 203 Abs 1 die Einführung 2005 an das Datum der angefochtenen Entscheidung. Die Pflicht zur Vertretung im Revisionsrekurs ist nach Abs 1 und nach beiden Fassungen des Abs 2 dieselbe; geändert haben sich nur die aufgezählten Verfahren. Das Modell braucht daher für `vertretungspflichtAm` die Anhängigkeit nicht. Abs 3 rechnet ab 26. April 2017 nach dem Datum der angefochtenen Entscheidung; davor kein Ergebnis, auch wenn das Rechtsmittel erst später erhoben wurde.
* Bei § 18 ist der Anfang 14. Juli 2023 (§ 207q); das RIS führt das heutige Dokument ab 20. Juli 2023, die Fassung davor lautet gleich.
* Wo § 203 einen anderen Tag nennt als den Tag der Verfahrenshandlung, ist er Eingabe der jeweiligen Funktion.

## Nicht modelliert

* **Übergangsbestimmungen anderer Module:** § 205 und § 207k Abs 3 für §§ 143 bis 160a (Verlassenschaftsverfahren, Paket 6); §§ 206, 207b, 207l und § 207k Abs 3 für § 191 in `AussStrG.Beurkundungen`; §§ 200, 201, 207 und die Artikel in `AussStrG.Uebergangsrecht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 199, 202 bis 205, 207a bis 207t AußStrG (Geltungsbeginn je Absatz, Übergangsrecht, ein gemeinsames Zeitregime für die späteren Pakete) | `stand_ausstrg_grenzen`, `nurGeltend_vor_inkrafttreten`

namespace AustrianLawLean.AussStrG.Geltung

open AustrianLawLean.Grundlagen.Fristende (argKalender Regel)

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welches Recht am Anknüpfungstag gilt. -/
inductive Stand where
  /-- Die hier gelesene, geltende Fassung der Bestimmung. -/
  | geltendeFassung
  /-- Das AußStrG gilt, unter dieser Nummer aber ein früherer Wortlaut; das kann auch eine andere Materie sein (§§ 191 bis 198 von 2005 bis 2008: freiwillige Feilbietung). -/
  | fruehereFassung
  /-- Das AußStrG gilt, die Bestimmung dieser Nummer aber nicht: aufgehoben und (noch) nicht neu belegt. -/
  | nichtInGeltung
  /-- Vor dem 1. Jänner 2005: das AußStrG 1854, nicht modelliert. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens des AußStrG (§ 199 Abs 1 Satz 1).
    * @key 20003047/p199/abs1/satz1 -/
def inkrafttreten : Datum := ⟨2005, 1, 1⟩

/-- Ab diesem Tag sind die §§ 191 bis 198 in der Fassung von 2005 (freiwillige Feilbietung) aufgehoben (BGBl I 68/2008, Art 12 § 1 Abs 2; RIS: letzter Tag 31. Dezember 2008). § 191 ist seit 17. August 2015 neu belegt. -/
def aufhebungFeilbietung : Datum := ⟨2009, 1, 1⟩

/-- Die §§ 192 bis 198 gibt es seit 2009 nicht mehr; zu ihnen gibt es keine geltende Fassung. -/
def istAufgehoben (paragraph : Nat) : Bool := 192 ≤ paragraph && paragraph ≤ 198

/-- Kein Tag liegt danach: Für die aufgehobenen §§ 192 bis 198 gibt es keine heutige Fassung. -/
def niemals : Datum := ⟨9999, 1, 1⟩

/-- Ab wann der heutige Wortlaut des Absatzes `absatz` des § `paragraph` gilt (§ 199, §§ 207a bis 207r; unnumerierte Paragrafen haben den Absatz 1). Alles nicht Genannte
    gilt seit dem Inkrafttreten. § 207m Abs 2 setzt § 6 Abs 3 mit dem Tag nach der Kundmachung in Kraft (BGBl I 59/2017, RIS: 26. April 2017). §§ 10a und 35: eigene
    Funktionen. §§ 165 bis 184: maßgeblicher Anknüpfungstag je Absatz ist bei §§ 165 Abs 1 und 2, 166 Abs 3, 168 Abs 1, 174 Abs 1, 178 Abs 2 und 181 Abs 1 der Beginn
    des Verfahrens (§ 207k Abs 2; die Z 6 und 7 des § 165 Abs 1 richten sich nach dem Todestag, § 207k Abs 3), bei §§ 182 Abs 4 und 184 Abs 1 der Todestag (§ 207k Abs 3),
    bei §§ 167, 176 Abs 2, 178 Abs 5 und 181 Abs 2 der Tag der Handlung (§ 207o nennt keine Verfahren), bei § 178 Abs 4 der Beschlusstag (§ 207r). Die §§ 174a, 181a,
    181b, 182a und 184a gab es vorher nicht; sie sind hier nicht eingetragen (`fassungAbEuErbVO` und eigene Konstanten). Auch § 182 Abs 4 gab es vorher nicht (`stand`: `nichtInGeltung`).
    * @key 20003047/p207c/t1
    * @key 20003047/p207d/t1
    * @key 20003047/p207g/t1
    * @key 20003047/p207h/t1/satz1-2
    * @key 20003047/p207m/abs1
    * @key 20003047/p207m/abs2
    * @key 20003047/p207o/t1
    * @key 20003047/p207q/t1 -/
def fassungAb (paragraph absatz : Nat) : Datum :=
  match paragraph, absatz with
  | 4, 1 => ⟨2018, 7, 1⟩
  | 4, 3 => ⟨2009, 4, 1⟩
  | 5, 2 => ⟨2018, 8, 1⟩
  | 6, 2 => ⟨2018, 7, 1⟩
  | 6, 3 => ⟨2017, 4, 26⟩
  | 7, 1 => ⟨2009, 6, 1⟩
  | 10, 6 => ⟨2011, 7, 1⟩
  | 13, 2 => ⟨2018, 7, 1⟩
  | 18, 2 => ⟨2023, 7, 14⟩
  | 18, 3 => ⟨2023, 7, 14⟩
  | 19, 2 => ⟨2018, 7, 1⟩
  | 20, 1 => ⟨2018, 7, 1⟩
  | 23, 1 => ⟨2011, 5, 1⟩
  | 25, 1 => ⟨2010, 8, 1⟩
  | 30, 2 => ⟨2023, 7, 14⟩
  | 31, 6 => ⟨2023, 7, 14⟩
  | 46, 3 => ⟨2011, 7, 1⟩
  | 47, 1 => ⟨2011, 5, 1⟩
  | 59, 2 => ⟨2017, 1, 1⟩
  | 59, 3 => ⟨2015, 8, 1⟩
  | 62, 3 => ⟨2009, 7, 1⟩
  | 62, 5 => ⟨2009, 7, 1⟩
  | 63, 1 => ⟨2009, 7, 1⟩
  | 63, 4 => ⟨2019, 5, 23⟩
  | 78, 4 => ⟨2023, 7, 14⟩
  | 82, 2 => ⟨2018, 7, 1⟩
  | 82, 3 => ⟨2006, 1, 14⟩
  | 83, 5 => ⟨2009, 4, 1⟩
  | 88, 1 => ⟨2017, 4, 26⟩
  | 89, 2 => ⟨2013, 1, 12⟩
  | 90, 1 => ⟨2017, 4, 26⟩
  | 90, 3 => ⟨2010, 1, 1⟩
  | 93, 4 => ⟨2024, 9, 1⟩
  | 95, 1 => ⟨2010, 1, 1⟩
  | 95, 2 => ⟨2023, 7, 14⟩
  | 95, 3 => ⟨2020, 1, 1⟩
  | 101, 1 => ⟨2013, 2, 1⟩
  | 101, 5 => ⟨2006, 1, 14⟩
  | 102, 3 => ⟨2018, 7, 1⟩
  | 104, 1 => ⟨2013, 2, 1⟩
  | 105, 1 => ⟨2017, 4, 26⟩
  | 106, 1 => ⟨2017, 4, 26⟩
  | 107, 1 => ⟨2023, 7, 14⟩
  | 107, 2 => ⟨2013, 2, 1⟩
  | 107, 3 => ⟨2013, 2, 1⟩
  | 107, 4 => ⟨2013, 2, 1⟩
  | 107, 5 => ⟨2013, 2, 1⟩
  | 108, 1 => ⟨2013, 2, 1⟩
  | 109, _ => ⟨2013, 2, 1⟩
  | 110, 1 => ⟨2013, 2, 1⟩
  | 110, 2 => ⟨2013, 2, 1⟩
  | 110, 4 => ⟨2017, 4, 26⟩
  | 111, 1 => ⟨2013, 2, 1⟩
  | 112, 1 => ⟨2013, 2, 1⟩
  | 115, 1 => ⟨2013, 2, 1⟩
  | 117, 1 => ⟨2018, 7, 1⟩
  | 117, 2 => ⟨2018, 7, 1⟩
  | 118, 1 => ⟨2018, 7, 1⟩
  | 118, 2 => ⟨2018, 7, 1⟩
  | 118, 3 => ⟨2018, 7, 1⟩
  | 118, 4 => ⟨2023, 7, 14⟩
  | 119, 1 => ⟨2018, 7, 1⟩
  | 120, 1 => ⟨2018, 7, 1⟩
  | 120, 2 => ⟨2018, 7, 1⟩
  | 120, 3 => ⟨2018, 8, 1⟩
  | 121, 1 => ⟨2018, 7, 1⟩
  | 121, 2 => ⟨2018, 7, 1⟩
  | 121, 3 => ⟨2018, 7, 1⟩
  | 121, 4 => ⟨2018, 7, 1⟩
  | 121, 5 => ⟨2018, 7, 1⟩
  | 121, 6 => ⟨2023, 7, 14⟩
  | 122, 1 => ⟨2018, 7, 1⟩
  | 122, 2 => ⟨2018, 7, 1⟩
  | 122, 3 => ⟨2018, 7, 1⟩
  | 122, 4 => ⟨2018, 7, 1⟩
  | 123, 1 => ⟨2018, 7, 1⟩
  | 123, 2 => ⟨2018, 7, 1⟩
  | 123, 3 => ⟨2018, 7, 1⟩
  | 124, 1 => ⟨2018, 7, 1⟩
  | 125, 1 => ⟨2018, 7, 1⟩
  | 126, 1 => ⟨2018, 7, 1⟩
  | 126, 2 => ⟨2018, 8, 1⟩
  | 127, 1 => ⟨2018, 7, 1⟩
  | 127, 2 => ⟨2018, 7, 1⟩
  | 127, 3 => ⟨2018, 7, 1⟩
  | 127, 4 => ⟨2018, 7, 1⟩
  | 128, 1 => ⟨2018, 7, 1⟩
  | 128, 2 => ⟨2018, 7, 1⟩
  | 128, 3 => ⟨2025, 11, 4⟩
  | 128, 4 => ⟨2018, 7, 1⟩
  | 128, 5 => ⟨2018, 8, 1⟩
  | 129, 1 => ⟨2018, 7, 1⟩
  | 130, 1 => ⟨2018, 7, 1⟩
  | 130, 2 => ⟨2018, 7, 1⟩
  | 130, 3 => ⟨2018, 7, 1⟩
  | 131, 1 => ⟨2018, 7, 1⟩
  | 131, 2 => ⟨2018, 7, 1⟩
  | 131, 3 => ⟨2018, 7, 1⟩
  | 131, 4 => ⟨2023, 7, 14⟩
  | 132, 1 => ⟨2018, 7, 1⟩
  | 132, 2 => ⟨2018, 7, 1⟩
  | 133, 1 => ⟨2018, 7, 1⟩
  | 133, 2 => ⟨2018, 7, 1⟩
  | 133, 3 => ⟨2018, 7, 1⟩
  | 135, 1 => ⟨2018, 8, 1⟩
  | 135, 2 => ⟨2018, 8, 1⟩
  | 135, 3 => ⟨2018, 7, 1⟩
  | 135, 4 => ⟨2018, 7, 1⟩
  | 136, 1 => ⟨2018, 7, 1⟩
  | 137, 2 => ⟨2018, 8, 1⟩
  | 137, 3 => ⟨2018, 7, 1⟩
  | 138, 1 => ⟨2018, 7, 1⟩
  | 138, 2 => ⟨2018, 7, 1⟩
  | 138, 3 => ⟨2018, 7, 1⟩
  | 139, 1 => ⟨2018, 7, 1⟩
  | 140, 1 => ⟨2018, 7, 1⟩
  | 141, 1 => ⟨2018, 7, 1⟩
  | 141, 2 => ⟨2018, 7, 1⟩
  | 143, 2 => ⟨2015, 8, 17⟩
  | 145, 1 => ⟨2017, 1, 1⟩
  | 145, 2 => ⟨2017, 1, 1⟩
  | 146, 4 => ⟨2025, 9, 1⟩
  | 147, 4 => ⟨2015, 8, 17⟩
  | 150, 1 => ⟨2015, 8, 17⟩
  | 151, 1 => ⟨2017, 1, 1⟩
  | 152, 1 => ⟨2017, 1, 1⟩
  | 153, 1 => ⟨2015, 8, 17⟩
  | 153, 2 => ⟨2015, 8, 17⟩
  | 154, 1 => ⟨2015, 8, 17⟩
  | 154, 2 => ⟨2019, 5, 23⟩
  | 155, 1 => ⟨2017, 1, 1⟩
  | 155, 2 => ⟨2017, 1, 1⟩
  | 156, 1 => ⟨2017, 1, 1⟩
  | 156, 3 => ⟨2018, 8, 1⟩
  | 157, 3 => ⟨2018, 8, 1⟩
  | 158, 1 => ⟨2017, 1, 1⟩
  | 158, 2 => ⟨2017, 1, 1⟩
  | 162, 1 => ⟨2009, 7, 1⟩
  | 165, 1 => ⟨2017, 1, 1⟩
  | 165, 2 => ⟨2017, 1, 1⟩
  | 166, 3 => ⟨2017, 1, 1⟩
  | 167, 1 => ⟨2018, 8, 1⟩
  | 167, 2 => ⟨2018, 8, 1⟩
  | 168, 1 => ⟨2017, 1, 1⟩
  | 174, 1 => ⟨2017, 1, 1⟩
  | 176, 2 => ⟨2018, 8, 1⟩
  | 178, 2 => ⟨2017, 1, 1⟩
  | 178, 4 => ⟨2024, 9, 1⟩
  | 178, 5 => ⟨2018, 8, 1⟩
  | 181, 1 => ⟨2017, 1, 1⟩
  | 181, 2 => ⟨2018, 8, 1⟩
  | 182, 4 => ⟨2015, 8, 17⟩
  | 184, 1 => ⟨2015, 8, 17⟩
  | 187, _ => ⟨2010, 1, 1⟩
  | 188, 2 => ⟨2016, 7, 1⟩
  | 188, _ => ⟨2010, 1, 1⟩
  | 189, _ => ⟨2010, 1, 1⟩
  | 190, 1 => ⟨2010, 1, 1⟩
  | 191, _ => ⟨2015, 8, 17⟩
  | 192, _ | 193, _ | 194, _ | 195, _ | 196, _ | 197, _ | 198, _ => niemals
  | _, _ => inkrafttreten

/-- Ab wann § 10a gilt (§ 207d).
    * @key 20003047/p207d/t1 -/
def fassungAb10a : Datum := ⟨2009, 6, 1⟩

/-- Ab wann § 80a Abs 1 (Verweis auf § 528b ZPO) gilt. Das RIS nennt für die erste Fassung (`NOR40166314`, BGBl I 92/2014) als Inkrafttreten den 17. Dezember 2014; das Modell setzt den 1. Jänner 2015, weil der Parteiantrag auf Normenkontrolle, auf den § 528b ZPO reagiert, erst ab dann gestellt werden kann. -/
def fassungAb80a1 : Datum := ⟨2015, 1, 1⟩

/-- Ab wann § 80a Abs 2 im heutigen Wortlaut gilt (§ 254 ABGB statt § 283; BGBl I 38/2019). -/
def fassungAb80a2 : Datum := ⟨2019, 5, 23⟩

/-- Ab wann §§ 91a bis 91d gelten (§ 207e).
    * @key 20003047/p207e/t1/satz1 -/
def fassungAb91a : Datum := ⟨2010, 1, 1⟩

/-- Ab wann § 95 Abs 1a gilt (§ 207i Abs 3).
    * @key 20003047/p207i/abs3/satz1 -/
def fassungAb95a : Datum := ⟨2013, 2, 1⟩

/-- Die Gruppen des § 35, nach dem Tag, ab dem das Gesetz sie nennt. -/
inductive Teil35 where
  /-- Ersuchter Richter, Beweisaufnahme im Ausland, einzelne Beweismittel und die drei Ausnahmen (seit 2005). -/
  | ursprung
  /-- Bild- und Tonübertragung (§ 207c). -/
  | bildUndTon
  /-- Abgesonderte Vernehmung und Vernehmung Minderjähriger (§ 207d). -/
  | schutzVernehmungen
  deriving DecidableEq, Repr

/-- Ab wann § 35 die Gruppe nennt.
    * @key 20003047/p207c/t1
    * @key 20003047/p207d/t1 -/
def fassungAb35 : Teil35 → Datum
  | .ursprung => inkrafttreten
  | .bildUndTon => ⟨2009, 4, 1⟩
  | .schutzVernehmungen => ⟨2009, 6, 1⟩

/-- **§ 204 Abs 4:** Die Auskunftspflichten in Unterhaltssachen (§ 102 Abs 1, 2 und 4) gelten ab dem Tag nach der Kundmachung, also schon vor dem Gesetz (13. Dezember 2003, Nationalratsbeschluss kundgemacht im BGBl. I Nr. 111/2003).
    * @key 20003047/p204/abs4 -/
def auskunftAb102 : Datum := ⟨2003, 12, 13⟩

/-- Ab wann § 104a Abs 1 in der heutigen Fassung gilt (KindNamRÄG 2013, § 207i Abs 3). -/
def fassungAb104a1 : Datum := ⟨2013, 2, 1⟩

/-- Ab wann §§ 104a Abs 2 bis 6 gelten (§ 207f).
    * @key 20003047/p207f/t1 -/
def fassungAb104a : Datum := ⟨2010, 7, 1⟩

/-- Ab wann §§ 106a Abs 1, 2 und 4, 106b und 106c gelten (§ 207i Abs 1).
    * @key 20003047/p207i/abs1 -/
def fassungAb106a : Datum := ⟨2013, 1, 12⟩

/-- Ab wann § 106a Abs 3 im heutigen Wortlaut gilt (2. ErwSchG, § 207m Abs 2). -/
def fassungAb106a3 : Datum := ⟨2017, 4, 26⟩

/-- Ab wann § 107 Abs 1 Z 2a gilt (§ 207q). -/
def fassungAb107z2a : Datum := ⟨2023, 7, 14⟩

/-- Ab wann § 107 Abs 1 Z 1 bis 4 gelten (§ 207i Abs 3). -/
def fassungAb107z : Datum := ⟨2013, 2, 1⟩

/-- Ab wann § 107a im heutigen Wortlaut gilt (§ 207m Abs 2: nur die Bezeichnung Kinder- und Jugendhilfeträger). -/
def fassungAb107a : Datum := ⟨2017, 4, 26⟩

/-- Ab wann § 107b gilt (§ 207u; anzuwenden auf Verfahren, die nach dem 11. Juni 2026 anhängig werden).
    * @key 20003047/p207u/t1 -/
def fassungAb107b : Datum := ⟨2026, 6, 12⟩

/-- Ab wann §§ 111a bis 111f gelten (7a. Abschnitt, § 207n).
    * @key 20003047/p207n/t1 -/
def fassungAb111a : Datum := ⟨2017, 9, 1⟩

/-- Ab wann § 111c Abs 2 im heutigen Wortlaut gilt (Dachverband, BGBl. I Nr. 100/2018). -/
def fassungAb111c2 : Datum := ⟨2020, 1, 1⟩

/-- **§ 204 Abs 5:** Gilt § 104 Abs 3 (Verfahrenshilfe beim Revisionsrekurs)? Nur wenn das Datum der anzufechtenden Entscheidung nach dem 31. Dezember 2004 liegt.
    * @key 20003047/p204/abs5 -/
def anwendbar104Abs3 (datumAnzufechtendeEntscheidung : Datum) : Bool := (⟨2004, 12, 31⟩ : Datum).lt datumAnzufechtendeEntscheidung

/-- **§ 204 Abs 6:** Gilt das Verfahren des § 110 für eine Durchsetzung, die an diesem Tag eingeleitet wurde? Sonst gelten die früheren Vorschriften.
    * @key 20003047/p204/abs6/satz1
    * @key 20003047/p204/abs6/satz2 -/
def anwendbar110 (eingeleitet : Datum) : Bool := (⟨2004, 12, 31⟩ : Datum).lt eingeleitet

/-- **§ 207i Abs 3 Satz 2:** Gelten §§ 101 und 107 Abs 1 Z 1 in der Fassung 2013? Nur wenn der verfahrenseinleitende Antrag nach dem 31. Jänner 2013 angebracht wurde.
    * @key 20003047/p207i/abs3/satz2 -/
def antragNach2013 (verfahrenseinleitenderAntrag : Datum) : Bool := (⟨2013, 1, 31⟩ : Datum).lt verfahrenseinleitenderAntrag

/-- **§ 207i Abs 3 Satz 3:** Gilt § 107a Abs 2 (Ausspruch nach Beendigung der Maßnahme)? Nur wenn sie nach dem 31. Jänner 2013 beendet wurde.
    * @key 20003047/p207i/abs3/satz3 -/
def anwendbar107a2 (massnahmeBeendet : Datum) : Bool := (⟨2013, 1, 31⟩ : Datum).lt massnahmeBeendet

/-- Die Übergangsstichtage, je beide Seiten. -/
theorem uebergang_paket4_grenzen :
    anwendbar104Abs3 ⟨2004, 12, 31⟩ = false ∧ anwendbar104Abs3 ⟨2005, 1, 1⟩ = true ∧ anwendbar110 ⟨2004, 12, 31⟩ = false ∧ anwendbar110 ⟨2005, 1, 1⟩ = true ∧
    antragNach2013 ⟨2013, 1, 31⟩ = false ∧ antragNach2013 ⟨2013, 2, 1⟩ = true ∧ anwendbar107a2 ⟨2013, 1, 31⟩ = false ∧ anwendbar107a2 ⟨2013, 2, 1⟩ = true ∧
    fassungAb107z2a = ⟨2023, 7, 14⟩ ∧ fassungAb107z = ⟨2013, 2, 1⟩ ∧ fassungAb111a = ⟨2017, 9, 1⟩ ∧ fassungAb111c2 = ⟨2020, 1, 1⟩ := by decide

/-- **Die eine Funktion, die über das zeitliche Regime entscheidet.** `beginn` ist der Tag, ab dem der heutige Wortlaut gilt, `tag` der Anknüpfungstag. -/
def standAb (beginn tag : Datum) : Stand :=
  if tag.lt inkrafttreten then .altesRecht
  else if tag.lt beginn then .fruehereFassung
  else .geltendeFassung

/-- Der Stand eines Absatzes am Anknüpfungstag. § 102 Abs 1, 2 und 4 gelten schon vor dem Gesetz (§ 204 Abs 4, `auskunftAb102`). Regel (§ 199 Abs 1 Satz 2): Das Gesetz gilt auch für Verfahren, die vorher anhängig waren; maßgeblich ist dann der
    Tag der Verfahrenshandlung. Abweichend nach § 203: § 6 das Datum der angefochtenen Entscheidung (Abs 1), § 7 Abs 1 das Datum der Entscheidung über den Antrag
    (Abs 2), § 11 das Einlangen des Antrags (Abs 3), § 24 Abs 3 das Datum der bekannt zu machenden Entscheidung (Abs 4), §§ 25 bis 28 der Eintritt des Umstands, der
    den Stillstand auslöst (Abs 5); §§ 43 und 44 das Datum der Entscheidung erster Instanz (Abs 6), §§ 45 bis 51 und 53 bis 71 ebenso (Abs 7; § 52 ab Inkrafttreten), §§ 72 bis 77 das Datum der Entscheidung erster
    Instanz, deren Abänderung beantragt wird (Abs 8), § 78 der Tag des Anhängigwerdens der Sache (Abs 9), §§ 79 und 80 der Tag der Einleitung der Vollstreckung oder Durchsetzung (Abs 10); § 10 der Eingang des
    Schriftsatzes (§ 207h).
    * @key 20003047/p199/abs1/satz2
    * @key 20003047/p203/abs1
    * @key 20003047/p203/abs2
    * @key 20003047/p203/abs3
    * @key 20003047/p203/abs4
    * @key 20003047/p203/abs5
    * @key 20003047/p203/abs6
    * @key 20003047/p203/abs7
    * @key 20003047/p203/abs8
    * @key 20003047/p203/abs9
    * @key 20003047/p203/abs10
    * @key 20003047/p207h/t1/satz3
    * @key 20003047/p207k/abs1
    * @key 20003047/p207q/t1 -/
def stand (paragraph absatz : Nat) (tag : Datum) : Stand :=
  if paragraph == 102 && (absatz == 1 || absatz == 2 || absatz == 4) && !tag.lt auskunftAb102 then .geltendeFassung
  else if istAufgehoben paragraph then
    if tag.lt inkrafttreten then .altesRecht else if tag.lt aufhebungFeilbietung then .fruehereFassung else .nichtInGeltung
  else if paragraph == 191 && !tag.lt aufhebungFeilbietung && tag.lt (fassungAb 191 1) then .nichtInGeltung
  else if paragraph == 182 && absatz == 4 && !tag.lt inkrafttreten && tag.lt (fassungAb 182 4) then .nichtInGeltung
  else standAb (fassungAb paragraph absatz) tag

/-- Ein Ergebnis nur, wenn am Anknüpfungstag der Wortlaut mit Beginn `beginn` gilt. -/
def nurAb {α : Type} (beginn tag : Datum) (ergebnis : α) : Option α :=
  if standAb beginn tag = .geltendeFassung then some ergebnis else none

/-- Ein Ergebnis nur, wenn am Anknüpfungstag der heutige Wortlaut des Absatzes gilt; sonst kein Ergebnis (`none`). Zu den aufgehobenen §§ 192 bis 198 gibt es nie eines (`fassungAb`). -/
def nurGeltend {α : Type} (paragraph absatz : Nat) (tag : Datum) (ergebnis : α) : Option α :=
  nurAb (fassungAb paragraph absatz) tag ergebnis

/-- **§ 202:** Ist das AußStrG auf eine Angelegenheit anzuwenden, die vor seinem Inkrafttreten im **streitigen** Verfahren anhängig geworden ist und nun im
    Außerstreitverfahren durchzusetzen wäre? Dann nicht (`ausgeschlossen`); für andere Fälle regelt § 202 nichts (ein vorher anhängiges Außerstreitverfahren
    fällt unter § 199 Abs 1 Satz 2).
    * @key 20003047/p202/t1 -/
def aufAlteStreitsacheAnwendbar (nunAusserstreitsache vorherStreitverfahren : Bool) (anhaengigSeit : Datum) : Ausgang :=
  if nunAusserstreitsache && vorherStreitverfahren && anhaengigSeit.lt inkrafttreten then .ausgeschlossen else .nichtGeregelt

/-- Am 31. Dezember 2004 noch altes Recht, am 1. Jänner 2005 der heutige Wortlaut, soweit der Absatz seither unverändert ist. -/
theorem stand_inkrafttreten :
    stand 8 1 ⟨2004, 12, 31⟩ = .altesRecht ∧ stand 8 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 6 2 ⟨2005, 1, 1⟩ = .fruehereFassung ∧
    stand 6 1 ⟨2005, 1, 1⟩ = .geltendeFassung := by decide

/-- Jeder geänderte Absatz beginnt an seinem Tag, nicht einen Tag davor. -/
theorem stand_ausstrg_grenzen :
    stand 4 1 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 4 1 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 4 3 ⟨2009, 3, 31⟩ = .fruehereFassung ∧ stand 4 3 ⟨2009, 4, 1⟩ = .geltendeFassung ∧ stand 4 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 5 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 5 2 ⟨2018, 8, 1⟩ = .geltendeFassung ∧ stand 5 4 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 6 2 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 6 2 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 6 3 ⟨2017, 4, 25⟩ = .fruehereFassung ∧ stand 6 3 ⟨2017, 4, 26⟩ = .geltendeFassung ∧
    stand 7 1 ⟨2009, 5, 31⟩ = .fruehereFassung ∧ stand 7 1 ⟨2009, 6, 1⟩ = .geltendeFassung ∧
    stand 10 6 ⟨2011, 6, 30⟩ = .fruehereFassung ∧ stand 10 6 ⟨2011, 7, 1⟩ = .geltendeFassung ∧
    stand 13 2 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 13 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 18 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 18 2 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 18 2 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 18 3 ⟨2023, 7, 13⟩ = .fruehereFassung ∧
    stand 19 2 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 19 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 20 1 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 20 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 23 1 ⟨2011, 4, 30⟩ = .fruehereFassung ∧ stand 23 1 ⟨2011, 5, 1⟩ = .geltendeFassung ∧ stand 23 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 25 1 ⟨2010, 7, 31⟩ = .fruehereFassung ∧ stand 25 1 ⟨2010, 8, 1⟩ = .geltendeFassung ∧ stand 25 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 30 2 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 30 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 31 6 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 31 6 ⟨2023, 7, 14⟩ = .geltendeFassung ∧ stand 31 5 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    fassungAb10a = ⟨2009, 6, 1⟩ ∧ fassungAb35 .ursprung = ⟨2005, 1, 1⟩ ∧ fassungAb35 .bildUndTon = ⟨2009, 4, 1⟩ ∧
    fassungAb35 .schutzVernehmungen = ⟨2009, 6, 1⟩ := by decide

/-- §§ 191 bis 198: bis 2008 der frühere Wortlaut (Feilbietung), seit 2009 nicht in Geltung; § 191 seit 17. August 2015 neu (BGBl I 87/2015). § 199 und § 190 sind davon nicht berührt. -/
theorem stand_ausstrg_grenzen_feilbietung :
    stand 191 1 ⟨2004, 12, 31⟩ = .altesRecht ∧ stand 191 1 ⟨2005, 1, 1⟩ = .fruehereFassung ∧ stand 191 1 ⟨2008, 12, 31⟩ = .fruehereFassung ∧
    stand 191 1 ⟨2009, 1, 1⟩ = .nichtInGeltung ∧ stand 191 1 ⟨2015, 8, 16⟩ = .nichtInGeltung ∧ stand 191 1 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 192 1 ⟨2004, 12, 31⟩ = .altesRecht ∧ stand 192 1 ⟨2005, 1, 1⟩ = .fruehereFassung ∧ stand 192 1 ⟨2008, 12, 31⟩ = .fruehereFassung ∧
    stand 192 1 ⟨2009, 1, 1⟩ = .nichtInGeltung ∧ stand 192 1 ⟨2026, 12, 1⟩ = .nichtInGeltung ∧ stand 198 1 ⟨2008, 12, 31⟩ = .fruehereFassung ∧
    stand 198 1 ⟨2009, 1, 1⟩ = .nichtInGeltung ∧ stand 199 1 ⟨2009, 1, 1⟩ = .geltendeFassung ∧ stand 190 1 ⟨2012, 1, 1⟩ = .geltendeFassung ∧
    nurGeltend 192 1 ⟨2008, 1, 1⟩ (1 : Nat) = none ∧ nurGeltend 198 1 ⟨2026, 12, 1⟩ (1 : Nat) = none ∧
    nurGeltend 199 1 ⟨2008, 1, 1⟩ (1 : Nat) = some 1 := by decide

/-- Vor dem Inkrafttreten gibt es für keinen Absatz ein Ergebnis. -/
theorem nurGeltend_vor_inkrafttreten {α : Type} (p a : Nat) (e : α) : nurGeltend p a ⟨2004, 12, 31⟩ e = none := by
  have h : standAb (fassungAb p a) ⟨2004, 12, 31⟩ = .altesRecht := by
    have : (⟨2004, 12, 31⟩ : Datum).lt inkrafttreten = true := by decide
    simp [standAb, this]
  simp [nurGeltend, nurAb, h]

theorem nurGeltend_beispiele :
    nurGeltend 6 3 ⟨2026, 3, 1⟩ (1 : Nat) = some 1 ∧ nurGeltend 6 3 ⟨2017, 4, 25⟩ (1 : Nat) = none := by decide

theorem alteStreitsache_beispiele :
    aufAlteStreitsacheAnwendbar true true ⟨2004, 12, 31⟩ = .ausgeschlossen ∧ aufAlteStreitsacheAnwendbar true true ⟨2005, 1, 1⟩ = .nichtGeregelt ∧
    aufAlteStreitsacheAnwendbar true false ⟨2004, 12, 31⟩ = .nichtGeregelt ∧
    aufAlteStreitsacheAnwendbar false true ⟨2004, 12, 31⟩ = .nichtGeregelt := by decide

/-- Am ersten Tag der Änderung gilt schon die heutige Fassung. -/
theorem stand_erster_tag_der_aenderung :
    stand 13 2 ⟨2018, 7, 1⟩ = .geltendeFassung ∧ stand 18 3 ⟨2023, 7, 14⟩ = .geltendeFassung ∧ stand 19 2 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 20 1 ⟨2018, 7, 1⟩ = .geltendeFassung ∧ stand 30 2 ⟨2023, 7, 14⟩ = .geltendeFassung := by decide

/-- Die Änderungen der §§ 46 bis 80a: jeder Absatz beginnt an seinem Tag, nicht einen Tag davor. -/
theorem stand_ausstrg_grenzen_paket2 :
    stand 46 3 ⟨2011, 6, 30⟩ = .fruehereFassung ∧ stand 46 3 ⟨2011, 7, 1⟩ = .geltendeFassung ∧ stand 46 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 47 1 ⟨2011, 4, 30⟩ = .fruehereFassung ∧ stand 47 1 ⟨2011, 5, 1⟩ = .geltendeFassung ∧ stand 47 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 59 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 59 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧ stand 59 3 ⟨2015, 7, 31⟩ = .fruehereFassung ∧
    stand 59 3 ⟨2015, 8, 1⟩ = .geltendeFassung ∧ stand 59 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 62 3 ⟨2009, 6, 30⟩ = .fruehereFassung ∧ stand 62 3 ⟨2009, 7, 1⟩ = .geltendeFassung ∧ stand 62 5 ⟨2009, 6, 30⟩ = .fruehereFassung ∧
    stand 62 5 ⟨2009, 7, 1⟩ = .geltendeFassung ∧ stand 62 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 63 1 ⟨2009, 6, 30⟩ = .fruehereFassung ∧ stand 63 1 ⟨2009, 7, 1⟩ = .geltendeFassung ∧
    stand 63 4 ⟨2019, 5, 22⟩ = .fruehereFassung ∧ stand 63 4 ⟨2019, 5, 23⟩ = .geltendeFassung ∧
    stand 78 4 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 78 4 ⟨2023, 7, 14⟩ = .geltendeFassung ∧ stand 78 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    fassungAb80a1 = ⟨2015, 1, 1⟩ ∧ fassungAb80a2 = ⟨2019, 5, 23⟩ := by decide

/-- Die Änderungen der §§ 82 bis 95: jeder Absatz beginnt an seinem Tag, nicht einen Tag davor. -/
theorem stand_ausstrg_grenzen_paket3 :
    stand 82 2 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 82 2 ⟨2018, 7, 1⟩ = .geltendeFassung ∧ stand 82 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 82 3 ⟨2006, 1, 13⟩ = .fruehereFassung ∧ stand 82 3 ⟨2006, 1, 14⟩ = .geltendeFassung ∧
    stand 83 5 ⟨2009, 3, 31⟩ = .fruehereFassung ∧ stand 83 5 ⟨2009, 4, 1⟩ = .geltendeFassung ∧
    stand 88 1 ⟨2017, 4, 25⟩ = .fruehereFassung ∧ stand 88 1 ⟨2017, 4, 26⟩ = .geltendeFassung ∧
    stand 89 2 ⟨2013, 1, 11⟩ = .fruehereFassung ∧ stand 89 2 ⟨2013, 1, 12⟩ = .geltendeFassung ∧
    stand 90 1 ⟨2017, 4, 25⟩ = .fruehereFassung ∧ stand 90 1 ⟨2017, 4, 26⟩ = .geltendeFassung ∧
    stand 90 3 ⟨2009, 12, 31⟩ = .fruehereFassung ∧ stand 90 3 ⟨2010, 1, 1⟩ = .geltendeFassung ∧
    stand 93 4 ⟨2024, 8, 31⟩ = .fruehereFassung ∧ stand 93 4 ⟨2024, 9, 1⟩ = .geltendeFassung ∧
    stand 95 1 ⟨2009, 12, 31⟩ = .fruehereFassung ∧ stand 95 1 ⟨2010, 1, 1⟩ = .geltendeFassung ∧
    stand 95 2 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 95 2 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 95 3 ⟨2019, 12, 31⟩ = .fruehereFassung ∧ stand 95 3 ⟨2020, 1, 1⟩ = .geltendeFassung ∧
    fassungAb91a = ⟨2010, 1, 1⟩ ∧ fassungAb95a = ⟨2013, 2, 1⟩ := by decide

/-- Die Änderungen der §§ 101 bis 115: jeder Absatz beginnt an seinem Tag, nicht einen Tag davor. -/
theorem stand_ausstrg_grenzen_paket4 :
    stand 101 1 ⟨2013, 1, 31⟩ = .fruehereFassung ∧ stand 101 1 ⟨2013, 2, 1⟩ = .geltendeFassung ∧ stand 101 5 ⟨2006, 1, 13⟩ = .fruehereFassung ∧
    stand 101 5 ⟨2006, 1, 14⟩ = .geltendeFassung ∧ stand 101 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 102 3 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 102 3 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 102 1 ⟨2003, 12, 12⟩ = .altesRecht ∧ stand 102 1 ⟨2003, 12, 13⟩ = .geltendeFassung ∧ stand 102 2 ⟨2004, 6, 1⟩ = .geltendeFassung ∧
    stand 102 4 ⟨2004, 6, 1⟩ = .geltendeFassung ∧ stand 102 3 ⟨2004, 6, 1⟩ = .altesRecht ∧
    stand 104 1 ⟨2013, 1, 31⟩ = .fruehereFassung ∧ stand 104 1 ⟨2013, 2, 1⟩ = .geltendeFassung ∧ stand 104 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 105 1 ⟨2017, 4, 25⟩ = .fruehereFassung ∧ stand 105 1 ⟨2017, 4, 26⟩ = .geltendeFassung ∧ stand 106 1 ⟨2017, 4, 25⟩ = .fruehereFassung ∧
    stand 107 1 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 107 1 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 107 3 ⟨2013, 1, 31⟩ = .fruehereFassung ∧ stand 107 3 ⟨2013, 2, 1⟩ = .geltendeFassung ∧
    stand 110 4 ⟨2017, 4, 25⟩ = .fruehereFassung ∧ stand 110 4 ⟨2017, 4, 26⟩ = .geltendeFassung ∧ stand 110 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 112 1 ⟨2013, 1, 31⟩ = .fruehereFassung ∧ stand 112 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 115 1 ⟨2013, 2, 1⟩ = .geltendeFassung := by decide


/-! ## Paket 5: §§ 116a bis 142 -/

/-- Ab wann §§ 116a und 117a in der Fassung des 2. Erwachsenenschutz-Gesetzes gelten (§ 207m Abs 1); ebenso die Sätze, die seither gleichlauten, obwohl ihr Absatz später geändert wurde (§ 120 Abs 3 Satz 1 bis 3, § 120a Satz 1 bis 4,
    § 126 Abs 2 Satz 2, § 131 Abs 4 Satz 1, 3 und 4).
    * @key 20003047/p207m/abs1 -/
def fassungAb116a : Datum := ⟨2018, 7, 1⟩

/-- Ab wann § 120a Satz 5 gilt (BGBl. I Nr. 77/2023, § 207q); die Sätze 1 bis 4 gelten seit 1. Juli 2018.
    * @key 20003047/p207q/t1 -/
def fassungAb120a5 : Datum := ⟨2023, 7, 14⟩

/-- Ab wann der 9a. Abschnitt (§§ 131a bis 131g) gilt (§ 207j; BGBl. I Nr. 158/2013). Er gilt auch für Entscheidungen und anhängige Verfahren von vorher.
    * @key 20003047/p207j/t1 -/
def fassungAb131a : Datum := ⟨2013, 11, 1⟩

/-- Ab wann § 131b Abs 4 im heutigen Wortlaut gilt (BGBl. I Nr. 147/2022, § 207p). Die Module rechnen §§ 131b und 131e schon ab `fassungAb131a`, weil sich nur Bezeichnungen und Zitate geändert haben.
    * @key 20003047/p207p/t1 -/
def fassungAb131b4 : Datum := ⟨2022, 9, 1⟩

/-- Ab wann § 128 Abs 3 Z 2 und 3 im heutigen Wortlaut gelten (Budgetbegleitgesetz 2025, § 207s); Z 1 wurde nochmals durch das Erwachsenenschutz-Anpassungsgesetz 2025 geändert (`fassungAb 128 3`). Beide gelten auch für schon eingerichtete Vertretungen.
    * @key 20003047/p207s@NOR40270044/t1 -/
def fassungAb128z2 : Datum := ⟨2025, 7, 1⟩

/-- Ab wann § 128 Abs 3 Z 1 im heutigen Wortlaut gilt (§ 207t: mit Ablauf des Kundmachungstages des BGBl. I Nr. 74/2025; das RIS führt die neue Fassung ab dem 4. November 2025).
    * @key 20003047/p207t/t1 -/
def fassungAb128z1 : Datum := ⟨2025, 11, 4⟩

/-- **§ 207m Abs 1:** Ist ein Verfahren nach dem 30. Juni 2018 nach den neuen Bestimmungen zu führen? Ja, wenn es dann noch anhängig ist oder später anhängig wird; war es vorher beendet, sagt § 207m Abs 1 dazu nichts Neues.
    * @key 20003047/p207m/abs1 -/
def neuesRecht207m (anhaengigNach30Juni2018 : Bool) : Ausgang := if anhaengigNach30Juni2018 then .besteht else .nichtGeregelt

/-- Die Lage eines bei Inkrafttreten anhängigen Verfahrens (§ 207m Abs 3 und 4: Bestellung eines Sachwalters, Änderung, Übertragung, Beendigung der Sachwalterschaft). -/
inductive Altverfahren207m where
  /-- In erster Instanz anhängig. -/
  | ersteInstanz
  /-- In höherer Instanz anhängig; `grundlagenFehlen`: Entscheidungsgrundlagen fehlen noch. -/
  | hoehereInstanz (grundlagenFehlen : Wertung)
  deriving DecidableEq, Repr

/-- Wie ein bei Inkrafttreten anhängiges Verfahren weitergeht. -/
inductive Fortsetzung207m where
  /-- In erster Instanz nach §§ 116a bis 126 in der neuen Fassung fortsetzen. -/
  | fortsetzenNeu
  /-- Dem Erstgericht überweisen; dort weiter, als wäre die Entscheidung aufgehoben und zurückverwiesen worden. -/
  | ueberweisen
  /-- Dazu sagt der Absatz nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- **§ 207m Abs 3 Satz 1 und Abs 4:** Fortsetzung eines bei Inkrafttreten anhängigen Verfahrens.
    * @key 20003047/p207m/abs3/satz1
    * @key 20003047/p207m/abs4 -/
def fortsetzung207m : Altverfahren207m → Fortsetzung207m
  | .ersteInstanz => .fortsetzenNeu
  | .hoehereInstanz .ja => .ueberweisen
  | .hoehereInstanz .nein => .nichtGeregelt
  | .hoehereInstanz .offen => .offen

/-- **§ 207m Abs 3 Satz 3:** Wird ein bestellter einstweiliger Sachwalter zum einstweiligen Erwachsenenvertreter? Ja, mit Inkrafttreten.
    * @key 20003047/p207m/abs3/satz3 -/
def einstweiligerWirdErwachsenenvertreter (einstweiligerSachwalterBestellt : Bool) (tag : Datum) : Bool :=
  einstweiligerSachwalterBestellt && !tag.lt fassungAb116a

/-- **§ 204 Abs 7:** Gelten §§ 134 bis 138 für diesen Rechnungszeitraum? Nur wenn er nach dem 31. Dezember 2004 beginnt; sonst die früheren Vorschriften.
    * @key 20003047/p204/abs7/satz1
    * @key 20003047/p204/abs7/satz2 -/
def anwendbar134 (periodenbeginn : Datum) : Bool := (⟨2004, 12, 31⟩ : Datum).lt periodenbeginn

/-- Was § 204 Abs 8 (§ 130 in der Fassung BGBl. I Nr. 92/2006, ab 1. Juli 2007) für den Bericht eines Sachwalters anordnet. -/
inductive Bericht204 where
  /-- Eine vom Gericht vorher festgelegte Frist bleibt unberührt. -/
  | gerichtlicheFristBleibt
  /-- Spätestens binnen eines halben Jahres berichten: bis zum genannten Tag. -/
  | berichtenBis (tag : Datum)
  /-- Dazu sagt Abs 8 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 204 Abs 8:** Bericht nach der Novelle 2006. Ohne gerichtliche Frist und wenn seit der letzten Berichterstattung am 1. Juli 2007 über ein Jahr verstrichen ist, längstens binnen eines halben Jahres: sechs Monate ab 1. Juli 2007 (§ 23 AußStrG mit §§ 125, 126 ZPO); der rechnerisch letzte Tag, 1. Jänner 2008, ist ein Feiertag, das Ende rückt auf den 2. Jänner 2008.
    @nicht-modelliert 20003047/p207m/abs3/satz2: Ermessen des Gerichts, den Verein mit der Abklärung zu beauftragen; keine Pflicht und kein gesetzlicher Maßstab.
    * @key 20003047/p204/abs8/satz1
    * @key 20003047/p204/abs8/satz2 -/
def bericht204Abs8 (gerichtlicheFrist : Bool) (letzterBericht : Datum) : Bericht204 :=
  if gerichtlicheFrist then .gerichtlicheFristBleibt
  else if letzterBericht.lt ⟨2006, 7, 1⟩ then .berichtenBis (Datum.ofTag (Regel.zpo126.verschiebe argKalender false ((⟨2007, 7, 1⟩ : Datum).plusMonate 6).toTag))
  else .nichtGeregelt

/-- Die Stichtage des Pakets 5, je beide Seiten. -/
theorem stand_ausstrg_grenzen_paket5 :
    stand 117 2 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 117 2 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 118 4 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 118 4 ⟨2023, 7, 14⟩ = .geltendeFassung ∧
    stand 120 3 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 120 3 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 121 6 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 121 5 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 126 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 128 3 ⟨2025, 11, 3⟩ = .fruehereFassung ∧
    stand 128 3 ⟨2025, 11, 4⟩ = .geltendeFassung ∧ stand 128 5 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 131 4 ⟨2023, 7, 13⟩ = .fruehereFassung ∧ stand 133 4 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 134 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 135 1 ⟨2018, 7, 31⟩ = .fruehereFassung ∧
    stand 135 1 ⟨2018, 8, 1⟩ = .geltendeFassung ∧ stand 135 3 ⟨2018, 7, 1⟩ = .geltendeFassung ∧
    stand 136 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 137 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧
    stand 139 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 139 1 ⟨2018, 6, 30⟩ = .fruehereFassung ∧
    stand 140 1 ⟨2018, 6, 30⟩ = .fruehereFassung ∧ stand 140 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 142 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ fassungAb131a = ⟨2013, 11, 1⟩ ∧ fassungAb131b4 = ⟨2022, 9, 1⟩ ∧
    fassungAb128z2 = ⟨2025, 7, 1⟩ ∧ fassungAb128z1 = ⟨2025, 11, 4⟩ ∧ fassungAb120a5 = ⟨2023, 7, 14⟩ ∧ fassungAb116a = ⟨2018, 7, 1⟩ := by decide

theorem uebergang_paket5_beispiele :
    neuesRecht207m true = .besteht ∧ neuesRecht207m false = .nichtGeregelt ∧
    fortsetzung207m .ersteInstanz = .fortsetzenNeu ∧ fortsetzung207m (.hoehereInstanz .ja) = .ueberweisen ∧
    fortsetzung207m (.hoehereInstanz .nein) = .nichtGeregelt ∧ fortsetzung207m (.hoehereInstanz .offen) = .offen ∧
    einstweiligerWirdErwachsenenvertreter true ⟨2018, 7, 1⟩ = true ∧ einstweiligerWirdErwachsenenvertreter true ⟨2018, 6, 30⟩ = false ∧
    einstweiligerWirdErwachsenenvertreter false ⟨2018, 7, 1⟩ = false ∧
    anwendbar134 ⟨2004, 12, 31⟩ = false ∧ anwendbar134 ⟨2005, 1, 1⟩ = true ∧
    bericht204Abs8 true ⟨2000, 1, 1⟩ = .gerichtlicheFristBleibt ∧ bericht204Abs8 false ⟨2006, 6, 30⟩ = .berichtenBis ⟨2008, 1, 2⟩ ∧
    bericht204Abs8 false ⟨2006, 7, 1⟩ = .nichtGeregelt := by decide +kernel

/-! ## Verlassenschaftsverfahren (§§ 143 bis 164)

Der Anknüpfungstag von `stand` ist hier je Bestimmung verschieden: Für §§ 143 Abs 2, 147 Abs 4, 150, 153, 154 Abs 1 und 160a der **Todestag** (§ 207k Abs 3), für §§ 145, 145a,
155, 156 und 158 der Tag, an dem das Verfahren anhängig wurde (§ 207k Abs 2), für § 162 der Tag des verfahrenseinleitenden Antrags (BGBl I 52/2009, Art 16 Abs 5), sonst der Tag der Verfahrenshandlung. -/

/-- Ab wann § 145a in der Fassung des ErbRÄG 2015 gilt (§ 207k Abs 1 und 2); seine Abs 1 und 2 sind seither unverändert. -/
def fassungAb145a : Datum := ⟨2017, 1, 1⟩

/-- Ab wann § 145a Abs 3 gilt (2. ErwSchG, § 207m Abs 1: Verfahren, die nach dem 30. Juni 2018 anhängig sind oder werden). Verglichen wird mit dem Tag der Handlung im anhängigen Verfahren, nicht mit seinem Beginn. -/
def fassungAb145a3 : Datum := ⟨2018, 7, 1⟩

/-- Ab wann § 160a gilt (§ 207k Abs 3: Todesfälle ab diesem Tag). -/
def fassungAb160a : Datum := ⟨2015, 8, 17⟩

/-- **§ 205:** Sind die §§ 143 bis 185 auf dieses Verlassenschaftsverfahren anzuwenden? Ja, wenn es nach dem 31. Dezember 2004 erstmals bei Gericht oder beim Gerichtskommissär
    anhängig wurde und nicht schon früher eingeleitet hätte werden können; sonst gelten die früheren Vorschriften (`ausgeschlossen`).
    * @key 20003047/p205/t1/satz1
    * @key 20003047/p205/t1/satz2 -/
def anwendbar205 (erstmalsAnhaengig : Datum) (haetteFrueherEingeleitetWerdenKoennen : Bool) : Ausgang :=
  if (⟨2004, 12, 31⟩ : Datum).lt erstmalsAnhaengig && !haetteFrueherEingeleitetWerdenKoennen then .besteht else .ausgeschlossen

/-- Ab wann § 165 Abs 1 Z 7 gilt (ErbRÄG 2015, § 207k Abs 3: Todesfälle ab diesem Tag). -/
def fassungAb165z7 : Datum := ⟨2015, 8, 17⟩

/-- Ab wann § 168 Abs 1 Satz 2 gilt (§ 207k Abs 1 und 2: Verfahren, die nach dem 31. Dezember 2016 anhängig werden). -/
def fassungAb168Aeusserung : Datum := ⟨2017, 1, 1⟩

/-- Ab wann § 174a gilt (§ 207k Abs 1 und 2). -/
def fassungAb174a : Datum := ⟨2017, 1, 1⟩

/-- Ab wann § 178 Abs 4 Satz 2 gilt (§ 207r). -/
def fassungAb178Amtswegig : Datum := ⟨2024, 9, 1⟩

/-- Ab wann § 181 Abs 1 Satz 2 gilt (Vereinbarungen über Pflegeleistungen und Pflichtteilsstundung; §§ 207k Abs 1 und 2). -/
def fassungAb181Pflege : Datum := ⟨2017, 1, 1⟩

/-- Ab wann §§ 181a, 181b, 182 Abs 4, 182a, 184 Abs 1 Satz 1 und 184a gelten (§ 207k Abs 3: Todesfälle ab diesem Tag). -/
def fassungAbEuErbVO : Datum := ⟨2015, 8, 17⟩

/-- Die Anfangstage der §§ 165 bis 184a: beide Seiten.
    * @key 20003047/p207r/t1 -/
theorem ausstr_stand_einantwortung_grenzen :
    standAb fassungAb165z7 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ standAb fassungAb165z7 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    standAb fassungAb168Aeusserung ⟨2016, 12, 31⟩ = .fruehereFassung ∧ standAb fassungAb168Aeusserung ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    standAb fassungAb174a ⟨2016, 12, 31⟩ = .fruehereFassung ∧ standAb fassungAb174a ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    standAb fassungAb178Amtswegig ⟨2024, 8, 31⟩ = .fruehereFassung ∧ standAb fassungAb178Amtswegig ⟨2024, 9, 1⟩ = .geltendeFassung ∧
    standAb fassungAb181Pflege ⟨2016, 12, 31⟩ = .fruehereFassung ∧ standAb fassungAb181Pflege ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    standAb fassungAbEuErbVO ⟨2015, 8, 16⟩ = .fruehereFassung ∧ standAb fassungAbEuErbVO ⟨2015, 8, 17⟩ = .geltendeFassung := by decide

/-- Die Übergangsbestimmung zum Informationsfreiheits-Anpassungsgesetz (§ 207s, BGBl. I Nr. 50/2025) und die Stichtage des § 207k: beide Seiten.
    * @key 20003047/p207k/abs2
    * @key 20003047/p207k/abs3
    * @key 20003047/p207s@NOR40271291/t1 -/
theorem ausstr_stand_verlassenschaft_grenzen :
    stand 143 2 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 143 2 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 145 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 145 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 145 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 145 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 146 4 ⟨2025, 8, 31⟩ = .fruehereFassung ∧ stand 146 4 ⟨2025, 9, 1⟩ = .geltendeFassung ∧
    stand 147 4 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 147 4 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 150 1 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 150 1 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 151 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 151 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 152 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 152 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 153 1 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 153 1 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 153 2 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 153 2 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 154 1 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 154 1 ⟨2015, 8, 17⟩ = .geltendeFassung ∧
    stand 154 2 ⟨2019, 5, 22⟩ = .fruehereFassung ∧ stand 154 2 ⟨2019, 5, 23⟩ = .geltendeFassung ∧
    stand 155 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 155 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 155 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 155 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 156 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 156 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 156 3 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 156 3 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 157 3 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 157 3 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 158 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 158 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 158 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 158 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 162 1 ⟨2009, 6, 30⟩ = .fruehereFassung ∧ stand 162 1 ⟨2009, 7, 1⟩ = .geltendeFassung ∧
    stand 144 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧ stand 161 1 ⟨2004, 12, 31⟩ = .altesRecht ∧
    fassungAb145a = ⟨2017, 1, 1⟩ ∧ fassungAb145a3 = ⟨2018, 7, 1⟩ ∧ fassungAb160a = ⟨2015, 8, 17⟩ := by decide

/-- Die Absätze der §§ 165 bis 184, die nach 2005 einen neuen Wortlaut bekamen (auch nur in der Wortwahl): jeder beginnt an seinem Tag, nicht einen davor. -/
theorem ausstr_stand_einantwortung_absaetze :
    stand 165 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 165 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 165 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 165 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 166 3 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 166 3 ⟨2017, 1, 1⟩ = .geltendeFassung ∧ stand 166 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 167 1 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 167 1 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 167 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 167 2 ⟨2018, 8, 1⟩ = .geltendeFassung ∧ stand 167 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 168 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 168 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧ stand 168 2 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 174 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 174 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 176 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 176 2 ⟨2018, 8, 1⟩ = .geltendeFassung ∧ stand 176 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 178 2 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 178 2 ⟨2017, 1, 1⟩ = .geltendeFassung ∧ stand 178 1 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 178 4 ⟨2024, 8, 31⟩ = .fruehereFassung ∧ stand 178 4 ⟨2024, 9, 1⟩ = .geltendeFassung ∧
    stand 178 5 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 178 5 ⟨2018, 8, 1⟩ = .geltendeFassung ∧
    stand 181 1 ⟨2016, 12, 31⟩ = .fruehereFassung ∧ stand 181 1 ⟨2017, 1, 1⟩ = .geltendeFassung ∧
    stand 181 2 ⟨2018, 7, 31⟩ = .fruehereFassung ∧ stand 181 2 ⟨2018, 8, 1⟩ = .geltendeFassung ∧ stand 181 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 182 4 ⟨2004, 12, 31⟩ = .altesRecht ∧ stand 182 4 ⟨2005, 1, 1⟩ = .nichtInGeltung ∧ stand 182 4 ⟨2015, 8, 16⟩ = .nichtInGeltung ∧ stand 182 4 ⟨2015, 8, 17⟩ = .geltendeFassung ∧ stand 182 3 ⟨2005, 1, 1⟩ = .geltendeFassung ∧
    stand 184 1 ⟨2015, 8, 16⟩ = .fruehereFassung ∧ stand 184 1 ⟨2015, 8, 17⟩ = .geltendeFassung ∧ stand 184 2 ⟨2005, 1, 1⟩ = .geltendeFassung := by decide

theorem ausstr_anwendbar205_grenzen :
    anwendbar205 ⟨2004, 12, 31⟩ false = .ausgeschlossen ∧ anwendbar205 ⟨2005, 1, 1⟩ false = .besteht ∧ anwendbar205 ⟨2005, 1, 1⟩ true = .ausgeschlossen := by decide

end AustrianLawLean.AussStrG.Geltung
