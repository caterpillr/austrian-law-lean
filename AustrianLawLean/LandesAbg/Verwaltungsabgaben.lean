import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-!
# Landes- und Gemeindeverwaltungsabgaben der neun Länder (Landesrecht, Rahmen und allgemeine Tarifposten)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, die Tarifbeträge 2027 für Burgenland, Niederösterreich und Vorarlberg am 1. Jänner 2027, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`; Kundmachungen im Landesgesetzblatt über die Landesgesetzblatt-Suche des RIS,
Anwendung `LgblAuth`, ohne Dokumentnummer; die Anlagen mehrerer Tarife stehen im RIS nur als PDF-Anhang und wurden daraus gelesen).
Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) ist bei allen gelesenen Gesetzen und Verordnungen gleich;
**die Beträge ändern sich durch Kundmachungen und Verordnungen außerhalb des konsolidierten Textes**: Niederösterreich
(Valorisierung zu Jahresbeginn nach § 2 Abs 5; Landestarif 2027 LGBl. Nr. 65/2026, Gemeindetarif 2027 LGBl. Nr. 71/2026),
Burgenland (Anlage 1 beider Verordnungen ab 1. Jänner 2027 neu, LGBl. Nr. 100/2026 und 101/2026; Höchstbetrag 2027 nicht
gefunden), Vorarlberg (Tarif ab 1. Jänner 2027, LGBl. Nr. 55/2026), Steiermark (Landes-Verwaltungsabgabenverordnung 2026, LGBl. Nr. 99/2026, in Kraft
seit 1. 12. 2026, im konsolidierten RIS noch nicht eingearbeitet; Gemeinde-Verwaltungsabgaben-Verordnung 2026, LGBl. Nr. 92/2026, seit 1. 11. 2026),
Kärnten (Höchstbetragsverordnung 2025, LGBl. Nr. 75/2025, seit 1. 1. 2026), Wien (Verordnung LGBl. Nr. 15/2026, Tarif seit 1. 9. 2026).

Verwaltungsabgaben sind **Landes- und Gemeindeverwaltungsabgaben**: Die Parteien zahlen für Amtshandlungen im Privatinteresse eine feste Abgabe nach
einem **Tarif**, den die **Landesregierung durch Verordnung** erlässt, bis zu einem **Höchstbetrag im Einzelfall, den das Landesgesetz nennt**.
Landesverwaltungsabgaben fließen dem Land, Gemeindeverwaltungsabgaben (eigener Wirkungsbereich der Gemeinde) der Gemeinde zu. Es gibt zwei Tarife
(Landes- und Gemeindetarif), außer in Wien, Salzburg, Tirol und Vorarlberg, wo ein einziger Tarif oder zwei inhaltlich gleiche Tarife gelten.
Das Modell trennt den **Höchstbetrag im Gesetz** (`Stufe.grundbetrag`) vom **geltenden Höchstbetrag** nach Verordnung oder Valorisierung (`Stufe.geltend`)
und führt **zwei allgemeine Tarifposten**: Verleihung einer Berechtigung oder Erteilung einer Bewilligung auf Antrag (`Tarifpost.berechtigung`) und
Bescheinigungen, Legitimationen, Zeugnisse oder sonstige Bestätigungen (`Tarifpost.bescheinigung`).

| Land | Gesetz (Höchstbetrag) | Landestarif | Gemeindetarif | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|---|---|
| Wien | Wiener Verwaltungsabgabengesetz 1985 § 2: 4.000 Euro | Tarif I der Verordnung (ein Tarif für Landes- und Gemeindeverwaltung) | gleich | `LWI40002437`, `LWI40018002`, `LWI40018003`, `LWI40002440`, `LWI40018077` |
| Burgenland | Landes- und Gemeindeverwaltungsabgabengesetz § 3: 3.000 Euro | Landes-Verwaltungsabgabenverordnung 2012, Anl. 1 | Gemeinde-Verwaltungsabgabenverordnung 2014, Anl. 1 (PDF) | `LBG40029784`, `LBG40022449`, `LBG40013532`, `LBG40020643`, `LBG40015328`, `LBG40023472` |
| Kärnten | K-LVAG § 1 Abs 3: 872 Euro, geltend 1.567 Euro | Landesverwaltungsabgabenverordnung 2026 | K-GVAV 2024 | `LKT40016143`, `LKT40020921`, `LKT40019585` |
| Niederösterreich | NÖ Landes- und Gemeinde-Verwaltungsabgabengesetz § 2: 1.000 Euro, geltend 1.417 Euro | NÖ Landes-Verwaltungsabgabentarif 2026 | NÖ Gemeinde-Verwaltungsabgabentarif 2026 | `LNO40063399`, `LNO40084068`, `LNO40083566` |
| Oberösterreich | Oö. Verwaltungsabgabengesetz 1974 § 2: 1.200 Euro | Oö. Landesverwaltungsabgabenverordnung 2011 | Oö. Gemeindeverwaltungsabgabenverordnung 2012 | `LOO40011601`, `LOO40021239`, `LOO40027135`, `LOO40024988` |
| Salzburg | Salzburger Landes- und Gemeindeverwaltungsabgabengesetz 1969 § 3: **kein Höchstbetrag im Gesetz** | Verwaltungsabgaben- und Kommissionsgebührenverordnung 2023, Anlage (PDF), ein Tarif | gleich | `LSB40016257`, `LSB40024865`, `LSB40024866`, `LSB12002025`, `LSB40030656` |
| Steiermark | Landes- und Gemeinde-Verwaltungsabgabengesetz 1968 § 1 Abs 3: 1.826 Euro | Landes-Verwaltungsabgabenverordnung 2026 (LGBl. Nr. 99/2026) | Gemeinde-Verwaltungsabgaben-Verordnung 2026 (LGBl. Nr. 92/2026) | `LST40036614`, `LST40032757` (bisherige Verordnung 2016) |
| Tirol | Tiroler Verwaltungsabgabengesetz 2019 § 2: 1.100 Euro | Landes-Verwaltungsabgabenverordnung 2025, Anlage (PDF) | Gemeinde-Verwaltungsabgabenverordnung 2025, Anlage (PDF) | `LTI40042255`, `LTI40052549`, `LTI40052544` |
| Vorarlberg | Verwaltungsabgabengesetz § 2: 1.090 Euro (Grundverkehr, Baupolizei 3.600 Euro, UVP 5.400 Euro) | Tarif zur Verwaltungsabgabenverordnung, Anlage (PDF), ein Tarif | gleich | `LVB40041020`, `LVB40045404` |

Zitate (Wortlaut RIS):
* **Wien, § 2 Abs 1 (`LWI40018002`):** „Für das Ausmaß der Verwaltungsabgaben sind durch Verordnung der Landesregierung zu erlassende Tarife maßgebend, in denen die Abgaben mit festen Ansätzen, die nach objektiven Merkmalen abgestuft sein können, bis zum Höchstbetrag von 4.000 Euro im einzelnen Fall festzusetzen sind.“
  Tarif I (`LWI40018077`): „1. Bescheide, durch die eine Berechtigung verliehen oder eine Bewilligung erteilt wird 11,00 Euro“ und „3. Bescheinigungen, Legitimationen, Zeugnisse oder sonstige Bestätigungen, ausgenommen Hilfsbedürftigkeitszeugnisse 5,00 Euro“.
* **Burgenland, § 3 Abs 1 (`LBG40029784`):** „Für das Ausmaß der Verwaltungsabgaben ist ein durch Verordnung der Landesregierung zu erlassender Tarif maßgebend, in dem die Abgaben mit festen Ansätzen, die nach sachlichen Merkmalen abgestuft sein können, bis zum Höchstbetrag von 3 000 Euro, in Angelegenheiten des Glücksspiels bis zu 30 000 Euro festzusetzen sind.“;
  Abs 4: „Die sich aus Abs. 1 ergebenden Beträge unterliegen einer jährlichen Valorisierung entsprechend des von Statistik Österreich verlautbarten Verbraucherpreisindex 2020 oder eines an seine Stelle tretenden Indexes. Ab dem Jahr 2027 werden die Beträge jährlich mit Februar angepasst.“
  Landestarif (`LBG40020643`): „1. Bescheide, durch die auf ein Parteiansuchen eine Berechtigung verliehen oder eine Bewilligung erteilt wird 8,90“; Verordnung § 1 Abs 3 (`LBG40013532`): „Treffen bei einer Amtshandlung mehrere Ansätze des Tarifes zu, ist die Verwaltungsabgabe nur einmal, und zwar mit dem höchsten Satz einzuheben.“
* **Kärnten, § 1 Abs 3 K-LVAG (`LKT40016143`):** „Die Verwaltungsabgabe darf im Einzelfall 872 Euro nicht übersteigen.“; Abs 3a: Die Landesregierung darf den Höchstbetrag „durch Verordnung entsprechend den Änderungen des vom Österreichischen Statistischen Zentralamt vorgelegten Verbraucherpreisindexes 1986 oder eines jeweils an seine Stelle tretenden Indexes neu festsetzen, wenn die Änderung dieses Indexes seit der letztmaligen Festsetzung mindestens 5 v. H. beträgt.“
  Höchstbetragsverordnung 2025, LGBl. Nr. 75/2025 (Landesgesetzblatt-Suche, `LGBLA_KA_20251210_75`): „wird mit Euro 1.567,- festgesetzt“, in Kraft ab 1. Jänner 2026.
  Landesverwaltungsabgabenverordnung 2026 (`LKT40020921`): „I.1.a) ohne Rechtsanspruch auf Verleihung (§ 10) 946,00“.
* **Niederösterreich, § 2 Abs 1 und 5 (`LNO40063399`):** „Die Abgabe darf im einzelnen Falle € 1.000,–, jedoch in Naturschutzangelegenheiten € 2.750,–, in Angelegenheiten des Glücksspiels € 20.000,– und in Angelegenheiten des Ausländergrundverkehrs € 1.350,– nicht übersteigen.“ und „Der Tarif und die in Abs. 1 angeführten Beträge verändern sich ab 1. Jänner 2024 jährlich mit Beginn eines jeden Kalenderjahres“;
  Landestarif 2026 (`LNO40084068`): „statt € 1.000,- € 1.417,-“ und „1. Entscheidungen, durch die auf Parteiansuchen eine Berechtigung verliehen oder eine Bewilligung erteilt oder eine Berechtigung oder Bewilligung verlängert wird 11,20“.
* **Oberösterreich, § 2 Abs 1 (`LOO40011601`):** „Für das Ausmaß der Verwaltungsabgaben sind die von der Landesregierung durch Verordnung zu erlassenden Tarife maßgebend, die für den einzelnen Abgabefall das Ausmaß von 1.200 Euro nicht überschreiten dürfen.“
  Landestarif (`LOO40027135`): „1. Verleihung von Berechtigungen 14 Euro 2. Ausstellung von Bescheinigungen, Ausweisen, Zeugnissen und sonstigen Bestätigungen (ausgenommen Übernahmebestätigungen und dgl.) 6 Euro“.
* **Salzburg, § 5 Abs 2 (`LSB12002025`):** „Macht die Behandlung eines Geschäftsfalles mehrere Amtshandlungen erforderlich, so sind alle in Betracht kommenden Verwaltungsabgaben nebeneinander zu entrichten.“ (Der Gesetzestext § 3 Abs 1 nennt keinen Höchstbetrag.)
* **Steiermark, § 1 Abs 3 und 3a (`LST40036614`):** „Die Verwaltungsabgabe darf im Einzelfall 1 826 Euro, in Angelegenheiten des Glücksspiels 26 920 Euro nicht übersteigen.“ und „Der Vergleichsstichtag für die erste Inflationsanpassung ist der 31. Dezember 2026.“
  Bisherige Verordnung 2016 (`LST40032757`): „€ 13,50“ je Tarifpost 1.
  Landes-Verwaltungsabgabenverordnung 2026 (Landesgesetzblatt-Suche, `LGBLA_ST_20261130_99`): „1. Bescheide, durch die auf Parteiansuchen eine Berechtigung verliehen oder eine Bewilligung erteilt wird, sofern nicht eine andere Tarifpost Anwendung findet € 18,00“ und „Diese Verordnung tritt mit 1. Dezember 2026 in Kraft.“
* **Tirol, § 2 Abs 1 (`LTI40042255`):** „Die Verwaltungsabgabe darf im Einzelfall den Betrag von 1.100,– Euro nicht übersteigen.“
* **Vorarlberg, § 2 (`LVB40041020`):** „Die Verwaltungsabgabe darf im Einzelfall 1.090 Euro, in Angelegenheiten des Grundverkehrs und der Baupolizei jedoch 3.600 Euro sowie in Angelegenheiten des Umweltverträglichkeitsprüfungsrechtes 5.400 Euro nicht übersteigen.“
* **Befreiung bei Geburt:** Kärnten § 1 Abs 5 Z 1 (`LKT40016143`): „für Amtshandlungen, die unmittelbar durch die Geburt eines Kindes veranlasst sind, sofern sie innerhalb von zwei Jahren ab der Geburt durchgeführt werden; dies gilt nicht für die Verleihung der Staatsbürgerschaft oder die Erstreckung der Verleihung der Staatsbürgerschaft sowie eine damit im Zusammenhang stehende Ausstellung eines Staatsbürgerschaftsnachweises“;
  Burgenland § 2 Abs 4 (`LBG40022449`): „Schriften, die unmittelbar durch die Geburt eines Kindes veranlasst sind (insbesondere die Ausstellung eines Staatsbürgerschaftsnachweises und in diesem Zusammenhang stehende Amtshandlungen), sofern sie innerhalb von zwei Jahren ab der Geburt ausgestellt werden, sind von den Landesverwaltungsabgaben befreit.“;
  Oberösterreich § 1 Abs 2 lit e (`LOO40021239`): „Amtshandlungen, die unmittelbar durch die Geburt eines Kindes veranlasst sind, sofern sie innerhalb von zwei Jahren ab der Geburt durchgeführt werden; nicht befreit ist die Verleihung der Staatsbürgerschaft oder die Erstreckung der Verleihung der Staatsbürgerschaft sowie eine damit im Zusammenhang stehende Ausstellung eines Staatsbürgerschaftsnachweises.“;
  Salzburg § 2 Abs 1 Z 8 (`LSB40024865`): „die Ausstellung von Bestätigungen, die unmittelbar durch die Geburt eines Kindes veranlasst sind, wenn sie innerhalb von zwei Jahren ab der Geburt erfolgt“;
  Steiermark § 1 Abs 5a (`LST40036614`): „die Ausstellung des Staatsbürgerschaftsnachweises für Kinder innerhalb von zwei Jahren nach der Geburt und alle damit im Zusammenhang stehenden Amtshandlungen“, befreit sind „Landesverwaltungsabgaben“.

## Rechtsprechung

* VfGH 11. 3. 1987, V77/86 (Wiener Verwaltungsabgabengesetz 1925 und Verwaltungsabgabenverordnung 1982, Tarif I Post 36 lit b): Rechtssatz: Die Verwaltungsabgabe ist nach überkommenem Verständnis die **Gegenleistung für die behördliche Amtshandlung**;
  im Rahmen der Höchstgrenze sind der Aufwand der Behörde und der Wert der Amtshandlung für den Interessenten maßgebend. Sie ist nicht auf die Deckung der Kosten beschränkt und darf Erträge abwerfen (VfSlg. 1411/1931), aber nicht die Gelegenheit einer Amtshandlung
  zur Erschließung einer gleichsam dauernden Einnahmequelle nutzen (Tarif, der je angefangenen Monat bemaß, als gesetzwidrig aufgehoben). **Zahlen** zu heutigen Tarifposten liefert der Rechtssatz nicht.
* Die Suche im RIS (VfGH, VwGH) nach „Verwaltungsabgabe Tarif“ ergab sonst keinen Rechtssatz zu den Landes-Verwaltungsabgabengesetzen. Die Aussagen des Moduls (Höchstbetrag, Tarifposten, Befreiungen) beruhen ausschließlich auf dem Wortlaut.
  Der **Fall** (`Faelle.Landesabgaben2`) ist erfunden und kein Praxisfall.
* Zur Befreiung bei Geburt (Suche im RIS am 24. 12. 2026, Rechtssätze und Texte): VwGH ‚Verwaltungsabgabe Geburt‘ drei Treffer
  (2013/01/0048 bis 0050, Staatsbürgerschaft, die Abgabe nur am Rande), VwGH ‚unmittelbar durch die Geburt‘ und ‚Verwaltungsabgabe
  Staatsbürgerschaftsnachweis Kind‘ keine, VfGH ‚Verwaltungsabgabe Geburt‘ keine, LVwG ‚Verwaltungsabgabe Geburt‘ drei Treffer ohne
  Bezug zur Befreiung. Nach den Normen wurde nur für Oberösterreich beim LVwG gesucht (keine Treffer, Schreibweise der Norm nicht
  bestätigt); von 13 LVwG-Treffern zum Gesetzesnamen wurde nur die Trefferliste gelesen. Zum Zusammenhang und zur Unmittelbarkeit wurde keine Entscheidung gefunden.

## Die zwei Jahre ab der Geburt

Eingabe sind der Tag der Geburt und der Tag der Amtshandlung bzw. der Ausstellung (beim Zusammenhang mit dem Nachweis: der Tag, an
dem beides geschieht). Die Landesgesetze sagen nicht, wie zu zählen ist; die Bundesabgabenordnung gilt nach ihrem § 1 Abs 1 nicht
für Verwaltungsabgaben (`NOR40217471`). Das Modell zählt wie § 902 Abs 2 ABGB (`NOR12018626`): Die Frist endet an dem Tag zwei Jahre
später, der nach seiner Zahl dem Tag der Geburt entspricht; fehlt er (Geburt am 29. Februar), am letzten Tag des Monats. § 32 Abs 2
AVG (`NOR12063019`) führt zum selben Tag. **Ob ein freier letzter Tag etwas ändert, ist `offen`:** Die Amtshandlung nimmt die Behörde
vor, nicht die Partei; das gelesene Landesrecht sagt nicht, ob das Ende dann rückt, und die unten genannten Suchen ergaben dazu keine Entscheidung. Fällt der letzte Tag auf
einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist das Ergebnis deshalb bis zum nächsten Werktag offen
(`Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`, `zweiJahre`).

## Geltungsbeginn

`geburtBefreit` gibt die am 7. Dezember 2026 geltende Fassung wieder und ist für frühere Tage nicht geprüft. Die
oberösterreichische lit e gilt seit 1. Mai 2008 und nur für Sachverhalte nach dem 30. April 2008 (LGBl. Nr. 43/2008, Art II).
Die Kärntner Regel stand bis 22. Dezember 2021 in § 1 Abs 4 lit g, inhaltlich gleich. Der burgenländische § 2 Abs 4 wurde mit
LGBl. Nr. 74/2008 angefügt. Seit wann der steirische § 1 Abs 5a Z 1 besteht und wie § 1 vor LGBl. Nr. 84/2026 lautete, wurde
nicht festgestellt.

## Befunde

* **Kärnten: Tarifposten über dem Grundbetrag des Gesetzes.** Das Gesetz erlaubt höchstens 872 Euro im Einzelfall (§ 1 Abs 3), aber der Landestarif verlangt für die Verleihung der Staatsbürgerschaft ohne Rechtsanspruch 946,00 Euro, und der Gemeindetarif
  nennt als Höchstabgabe je Bauantrag 968,20 Euro. Das ist nur wegen der **Höchstbetragsverordnung 2025 (LGBl. Nr. 75/2025: 1.567 Euro seit 1. 1. 2026)** zulässig; wer nur den Gesetzestext liest, hielte beide Posten für gesetzwidrig (`ktn_posten_ueber_grundbetrag`).
* **Niederösterreich: Gesetz 1.000 Euro, geltend 1.417 Euro (2027: 1.462 Euro).** Der Höchstbetrag und alle Tarifposten ändern sich zu Jahresbeginn automatisch nach dem Verbraucherpreisindex (§ 2 Abs 5, Kundmachung im Landesgesetzblatt, 2026: 11,20 Euro nach 10,90 Euro im Jahr 2025, Höchstbetrag 1.417 Euro nach 1.371 Euro).
  2027 sind es für die Berechtigung 11,60 Euro, für die Bescheinigung beim Land 2,95 Euro und bei der Gemeinde 4,30 Euro (`verwaltungsabgaben_2027`).
* **Steiermark: drei Werte.** Das konsolidierte RIS zeigt für die Landesverwaltungsabgabe 13,50 Euro (Verordnung 2016), die Kundmachung LGBl. Nr. 99/2026 setzt ab 1. 12. 2026 18,00 Euro fest; der Höchstbetrag des Gesetzes beträgt 1.826 Euro. Die Gemeindeverwaltungsabgabe beträgt 18 Euro seit 1. 11. 2026 (`stmk_drei_werte`).
  Die erste Inflationsanpassung hat den Vergleichsstichtag 31. 12. 2026 und tritt frühestens am 1. 7. 2027 in Kraft; am 1. 1. 2027 gelten die Beträge unverändert.
* **Burgenland: neue Tarife ab 2027.** Die Anlage 1 beider Verordnungen ist ab 1. Jänner 2027 neu (LGBl. Nr. 100/2026 für das Land, `LBG40029958`; LGBl. Nr. 101/2026 für die Gemeinden, `LBG40029960`, ausgegeben am 28. Dezember 2026): Berechtigung 13,00 Euro, Bescheinigung 7,00 Euro, bei Land und Gemeinde gleich (`verwaltungsabgaben_2027`). Bis 31. Dezember 2026 haben Landes- und Gemeindetarif verschiedene Beträge (8,90 und 9,70 Euro, `bgld_zwei_tarife`).
  Das Gesetz sieht seit der Kundmachung LGBl. Nr. 77/2026 (17. 11. 2026) eine jährliche Anpassung des Höchstbetrags „mit Februar“ ab 2027 vor; ob der Höchstbetrag am 1. 1. 2027 ein anderer ist, lässt der Wortlaut offen: das Modell antwortet dafür `geltenderWertNichtGelesen`.
* **Vorarlberg: neuer Tarif ab 2027.** LGBl. Nr. 55/2026 (ausgegeben am 18. Dezember 2026): Berechtigung 10,20 Euro, Bescheinigung 4,20 Euro (2026: 9,80 und 4,10 Euro).
* **Salzburg: kein Höchstbetrag im Gesetz.** Das Gesetz ermächtigt die Landesregierung zum Tarif mit festen Beträgen und lässt nur „allenfalls den Betrag, der in diesem Fall für den einzelnen abgabepflichtigen Tatbestand nicht überschritten werden darf“, im Tarif festlegen (§ 3 Abs 1 Z 2 lit b);
  eine gesetzliche Obergrenze gibt es nicht (`sbg_kein_hoechstbetrag`). Die Tarifpost für Bescheide im Privatinteresse beträgt 46 Euro, für Bescheinigungen 24 Euro (die Tarifposten 1 und 2 der Anlage; so seit der Valorisierung 2024, LGBl. Nr. 89/2023).
  **Die Beträge sind wertgesichert:** Nach § 3 Abs 6 verändern sich die Tarifbeträge mit Wirkung ab 1. Jänner eines Jahres, wenn der Verbraucherpreisindex 2005 (Juni des Vorjahres) gegenüber dem Basisjahr um mehr als 5 % gestiegen ist; die neuen Beträge sind im Landesgesetzblatt kundzumachen. Eine Kundmachung für 1. 1. 2027 wurde bis 7. 12. 2026 nicht gefunden; ob die Schwelle erreicht ist, wurde nicht gerechnet. Das Modell antwortet für 2027 daher `geltenderWertNichtGelesen`, nicht „unverändert“.
* **Befreiung bei Geburt: fünf Länder, vier Reichweiten** (Kärnten und Oberösterreich gleich). Burgenland und Steiermark befreien nur die **Landes**verwaltungsabgaben (Staatsbürgerschaftsnachweis, Burgenland auch Schriften); Kärnten und Oberösterreich alle Amtshandlungen, die unmittelbar durch die Geburt veranlasst sind,
  ausgenommen (in beiden Ländern mit gleichem Wortlaut) die Verleihung der Staatsbürgerschaft, die Erstreckung der Verleihung und ein damit im Zusammenhang stehender Staatsbürgerschaftsnachweis (`geburt_verleihung_ausgenommen`);
  Salzburg nur Bestätigungen (`geburt_reichweiten`). Die Steiermark befreit auch die mit dem Nachweis im Zusammenhang stehenden Amtshandlungen, das Burgenland nennt sie als Beispiel der befreiten Schriften (`geburt_zusammenhang_nachweis`). In Niederösterreich, Tirol, Vorarlberg und Wien wurde im gelesenen Gesetz keine Befreiung gefunden (nicht „gibt es nicht“, der Tarif könnte sie enthalten).
* **Zusammentreffen mehrerer Tarifposten.** Das Burgenland nimmt bei **einer** Amtshandlung nur den höchsten Satz (Verordnung § 1 Abs 3); Salzburg verlangt bei mehreren Amtshandlungen eines Geschäftsfalls alle Abgaben nebeneinander (§ 5 Abs 2). Das sind verschiedene Fälle
  (eine Amtshandlung mit mehreren zutreffenden Ansätzen gegenüber mehreren Amtshandlungen) und dürfen nicht miteinander verglichen werden (`bgld_hoechster_satz`, `sbg_nebeneinander`).

**Annahmen:** (1) Beträge in Cent. (2) Die Tarifpost `berechtigung` ist die erste Tarifpost des Allgemeinen Teils (Verleihung einer Berechtigung oder Erteilung einer Bewilligung; Wien, Kärnten, Niederösterreich, Oberösterreich, Steiermark, Tirol, Vorarlberg, Burgenland), in Salzburg die Tarifpost 1
(Bescheide im Privatinteresse); `bescheinigung` ist die Tarifpost für Bescheinigungen, Legitimationen, Zeugnisse und sonstige Bestätigungen (Tarifpost 3 in Wien, Burgenland, Kärnten, Niederösterreich, Steiermark, Tirol, Vorarlberg, Tarifpost 2 in Oberösterreich und Salzburg; Lesart der Zuordnung).
(3) Der Höchstbetrag ist der allgemeine Höchstbetrag im Einzelfall; Sonderhöchstbeträge (Glücksspiel, Naturschutz, Grundverkehr, Baupolizei, UVP) stehen nicht im Modell. (4) `stichtag2026` ist der 7. Dezember 2026, `ab2027` der 1. Jänner 2027. (5) „innerhalb von zwei Jahren ab der Geburt“ ist wie eine Jahresfrist nach § 902 Abs 2 ABGB gezählt, der zweite Jahrestag zählt noch dazu (Lesart, siehe „Die zwei Jahre ab der Geburt“).
(6) Salzburg, Tirol, Vorarlberg und Wien haben je einen Tarif für Landes- und Gemeindeverwaltung (Salzburg, Vorarlberg, Wien) oder inhaltsgleiche Tarife (Tirol: beide 18,- und 6,- Euro).

## Nicht modelliert

* Die Besonderen Teile der Tarife (Bauwesen, Staatsbürgerschaft, Gewerbe u. a.), Tarifposten nach Fläche oder Baumasse, Mindest- und Höchstabgaben je Tarifpost, Sonderhöchstbeträge, Zusammentreffen im Übrigen.
* Befreiungen außer der bei Geburt (Rechtsträger der Vollziehung, Gebietskörperschaften, Katastrophenschäden, Berufsvertretungen, Wien § 3 Abs 3 Fahrrad, Salzburg § 2 Abs 1 Z 7, Bescheide über den Erwerb der Staatsbürgerschaft durch Anzeige nach Kärnten § 1 Abs 5 Z 3 und Steiermark § 1 Abs 5a Z 2).
* Befreiungen bei Geburt in den Verordnungen über die Gemeindeverwaltungsabgaben. Die Burgenländische Gemeinde-Verwaltungsabgabenverordnung 2014
  samt Tarif enthält keine (gelesen am 24. 12. 2026). Die steirische Gemeinde-Verwaltungsabgabenverordnung 2026 (Gesetzesnummer
  20001955, §§ 1 bis 7 `LST40036654` bis `LST40036660`, Anlage `LST40036661`, in Kraft seit 1. November 2026) enthält ebenfalls keine
  (gelesen am 24. 12. 2026).
* Amtshandlungen im Zusammenhang mit einem Nachweis nach Verleihung oder Erstreckung (kein eigener `Gegenstand`).
* Ob ein Zusammenhang mit einer Verleihung oder mit dem Nachweis besteht (mit der Wahl des `Gegenstand` vorausgesetzt), Nachsicht, Zahlungsarten, Vorauszahlung, Eintritt der Abgabepflicht, Erstattung (Salzburg § 4).
* Die Verwaltungsabgaben des Bundes (Bundesverwaltungsabgabenverordnung, `BVwAbgV.Tarif`) und die Gebühren des Bundes.
* Die Höhe der Tarifposten im Besonderen Teil, Kommissionsgebühren (Wien, Salzburg) und die Wertsicherung in Wien (Schwelle 3 vH, Stichtag 30. Juni, erste Valorisierung nach dem 30. 6. 2027).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Landes- und Gemeindeverwaltungsabgaben der neun Länder: Höchstbetrag im Einzelfall (Grundbetrag des Gesetzes und geltender Wert getrennt: Kärnten 872 und 1.567 Euro, Niederösterreich 1.000 und 1.417 Euro (2027 1.462 Euro), Salzburg ohne Höchstbetrag), zwei allgemeine Tarifposten je Ebene und Land (Wien, Burgenland, Kärnten, Niederösterreich, Oberösterreich, Salzburg, Steiermark mit Kundmachungen 2026, Tirol, Vorarlberg), Befreiung bei Geburt (vier Reichweiten in fünf Ländern), Zusammentreffen mehrerer Ansätze (Burgenland höchster Satz, Salzburg nebeneinander); VfGH V77/86 | `hoechstbetrag_grund_und_geltend`, `ktn_posten_ueber_grundbetrag`, `verwaltungsabgaben_2027`, `stmk_drei_werte`, `sbg_kein_hoechstbetrag`, `bgld_zwei_tarife`, `ein_tarif`, `tarifposten_im_rahmen`, `geburt_reichweiten`, `geburt_frist`, `geburt_freier_letzter_tag`, `geburt_schalttag`, `geburt_nicht_gefunden`, `bgld_hoechster_satz`, `sbg_nebeneinander`

namespace AustrianLawLean.LandesAbg.Verwaltungsabgaben

open Wohnsitzabgaben (Land Fassung Stufe)
open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Landesverwaltungsabgabe oder Gemeindeverwaltungsabgabe. -/
inductive Ebene where
  | land
  | gemeinde
  deriving DecidableEq, Repr

/-- Zwei allgemeine Tarifposten (Annahme 2). -/
inductive Tarifpost where
  /-- Verleihung einer Berechtigung oder Erteilung einer Bewilligung (Salzburg: Bescheide im Privatinteresse). -/
  | berechtigung
  /-- Bescheinigungen, Legitimationen, Zeugnisse und sonstige Bestätigungen. -/
  | bescheinigung
  deriving DecidableEq, Repr

/-- Das Ergebnis einer Abfrage nach einem Betrag in Cent. -/
inductive Wert where
  /-- Der Betrag in Cent. -/
  | cent (n : Nat)
  /-- Der geltende Wert steht nicht im gelesenen Landesrecht. -/
  | geltenderWertNichtGelesen
  /-- Das Gesetz regelt diesen Betrag nicht (Salzburg: kein Höchstbetrag). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der Höchstbetrag im Einzelfall in Cent: `grundbetrag` Wortlaut des Gesetzes, `geltend` nach Verordnung oder Valorisierung. -/
def hoechstbetrag (l : Land) (f : Fassung) (s : Stufe) : Wert :=
  match l, s, f with
  | .wien, _, _ => .cent 400000
  | .burgenland, .grundbetrag, _ => .cent 300000
  | .burgenland, .geltend, .stichtag2026 => .cent 300000
  | .burgenland, .geltend, .ab2027 => .geltenderWertNichtGelesen
  | .kaernten, .grundbetrag, _ => .cent 87200
  | .kaernten, .geltend, _ => .cent 156700
  | .niederoesterreich, .grundbetrag, _ => .cent 100000
  | .niederoesterreich, .geltend, .stichtag2026 => .cent 141700
  | .niederoesterreich, .geltend, .ab2027 => .cent 146200
  | .oberoesterreich, _, _ => .cent 120000
  | .salzburg, _, _ => .nichtGeregelt
  | .steiermark, _, _ => .cent 182600
  | .tirol, _, _ => .cent 110000
  | .vorarlberg, _, _ => .cent 109000

/-- Der Betrag einer allgemeinen Tarifpost in Cent (2026 am Stichtag, ab 2027 nach der Kundmachung für 2027). -/
def tarifbetrag (l : Land) (e : Ebene) (f : Fassung) (t : Tarifpost) : Wert :=
  match l, e, f, t with
  | .wien, _, _, .berechtigung => .cent 1100
  | .wien, _, _, .bescheinigung => .cent 500
  | .burgenland, _, .ab2027, .berechtigung => .cent 1300
  | .burgenland, _, .ab2027, .bescheinigung => .cent 700
  | .burgenland, .land, .stichtag2026, .berechtigung => .cent 890
  | .burgenland, .land, .stichtag2026, .bescheinigung => .cent 440
  | .burgenland, .gemeinde, .stichtag2026, .berechtigung => .cent 970
  | .burgenland, .gemeinde, .stichtag2026, .bescheinigung => .cent 480
  | .kaernten, .land, _, .berechtigung => .cent 1300
  | .kaernten, .land, _, .bescheinigung => .cent 700
  | .kaernten, .gemeinde, _, .berechtigung => .cent 680
  | .kaernten, .gemeinde, _, .bescheinigung => .cent 400
  | .niederoesterreich, _, .ab2027, .berechtigung => .cent 1160
  | .niederoesterreich, .land, .ab2027, .bescheinigung => .cent 295
  | .niederoesterreich, .gemeinde, .ab2027, .bescheinigung => .cent 430
  | .niederoesterreich, .land, .stichtag2026, .berechtigung => .cent 1120
  | .niederoesterreich, .land, .stichtag2026, .bescheinigung => .cent 285
  | .niederoesterreich, .gemeinde, .stichtag2026, .berechtigung => .cent 1120
  | .niederoesterreich, .gemeinde, .stichtag2026, .bescheinigung => .cent 415
  | .oberoesterreich, .land, _, .berechtigung => .cent 1400
  | .oberoesterreich, .land, _, .bescheinigung => .cent 600
  | .oberoesterreich, .gemeinde, _, .berechtigung => .cent 1640
  | .oberoesterreich, .gemeinde, _, .bescheinigung => .cent 650
  | .salzburg, _, .ab2027, _ => .geltenderWertNichtGelesen
  | .salzburg, _, _, .berechtigung => .cent 4600
  | .salzburg, _, _, .bescheinigung => .cent 2400
  | .steiermark, _, _, .berechtigung => .cent 1800
  | .steiermark, _, _, .bescheinigung => .cent 800
  | .tirol, _, _, .berechtigung => .cent 1800
  | .tirol, _, _, .bescheinigung => .cent 600
  | .vorarlberg, _, .stichtag2026, .berechtigung => .cent 980
  | .vorarlberg, _, .stichtag2026, .bescheinigung => .cent 410
  | .vorarlberg, _, .ab2027, .berechtigung => .cent 1020
  | .vorarlberg, _, .ab2027, .bescheinigung => .cent 420

/-- Die konsolidierte Fassung der steirischen Landes-Verwaltungsabgabenverordnung 2016 im RIS (bis 30. 11. 2026): Tarifposten 1 und 3 in Cent. -/
def stmkLandesTarifBisNovember2026 : Nat × Nat := (1350, 620)

/-- Eine Amtshandlung und ihr Gegenstand für die Befreiung bei Geburt (Annahme 5). -/
inductive Gegenstand where
  /-- Staatsbürgerschaftsnachweis für das Kind, der **nicht** mit einer Verleihung oder Erstreckung der Verleihung zusammenhängt
      (sonst `nachweisZurVerleihung`). Angenommen ist, dass er unmittelbar durch die Geburt veranlasst ist. -/
  | nachweis
  /-- Sonstige Bestätigung, die unmittelbar durch die Geburt veranlasst ist und nicht mit dem Nachweis zusammenhängt
      (außerhalb Salzburgs sonst `veranlassteAmtshandlungZumNachweis`). -/
  | bestaetigung
  /-- Sonstige Amtshandlung, unmittelbar durch die Geburt veranlasst, ohne Zusammenhang mit dem Nachweis (sonst
      `veranlassteAmtshandlungZumNachweis`). -/
  | sonstigeAmtshandlung
  /-- Verleihung der Staatsbürgerschaft. -/
  | verleihung
  /-- Erstreckung der Verleihung der Staatsbürgerschaft. -/
  | erstreckungVerleihung
  /-- Staatsbürgerschaftsnachweis, der mit einer Verleihung oder Erstreckung der Verleihung im Zusammenhang steht. -/
  | nachweisZurVerleihung
  /-- Amtshandlung im Zusammenhang mit der Ausstellung des Nachweises (`nachweis`) des Kindes, von der nicht feststeht, dass sie
      unmittelbar durch die Geburt veranlasst ist (sonst `veranlassteAmtshandlungZumNachweis`). Ob der Zusammenhang besteht, beurteilt wer den
      Fall einordnet; das Modell prüft ihn nicht. Der Tag ist hier der Tag der Ausstellung des Nachweises und der Amtshandlung;
      fallen die beiden auseinander, entscheidet das Modell nicht. -/
  | amtshandlungZumNachweis
  /-- Wie `amtshandlungZumNachweis`, aber unmittelbar durch die Geburt veranlasst (beides zugleich). -/
  | veranlassteAmtshandlungZumNachweis
  deriving DecidableEq, Repr

/-- Das Ergebnis der Befreiungsprüfung. -/
inductive Befreiung where
  | befreit
  | nichtBefreit
  /-- Der letzte Tag der zwei Jahre ist frei und der Tag liegt danach, aber nicht nach dem nächsten Werktag: offen. -/
  | offen
  /-- Die Tage sind kein Kalendertag oder die Amtshandlung liegt vor der Geburt. -/
  | unmoeglicheEingabe
  /-- Der gelesene Wortlaut regelt diesen Fall nicht. -/
  | nichtGeregelt
  /-- Im gelesenen Gesetz keine Befreiung gefunden (**nicht „gibt es nicht“**). -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- „innerhalb von zwei Jahren ab der Geburt“ (Steiermark: „nach der Geburt“): `ja` bis zum zweiten Jahrestag (Zählung wie § 902 Abs 2
ABGB, der 29. Februar endet am 28. Februar). Ist dieser Tag frei, ist es bis zum nächsten Werktag `offen`, danach `nein` (Kopf). -/
def zweiJahre (geburt tag : Datum) : Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (geburt.plusJahre 2) tag

/-- Sind beide Daten Kalendertage und liegt die Amtshandlung nicht vor der Geburt? -/
def moeglicheTage (geburt tag : Datum) : Bool :=
  geburt.gueltig && tag.gueltig && !Datum.lt tag geburt

/-- Das Ergebnis eines Zweigs, der nur innerhalb der zwei Jahre gilt: innerhalb `innen`, danach `nichtBefreit`. -/
def mitFrist (innen : Befreiung) (geburt tag : Datum) : Befreiung :=
  if moeglicheTage geburt tag then
    match zweiJahre geburt tag with
    | .ja => innen
    | .nein => .nichtBefreit
    | .offen => .offen
  else .unmoeglicheEingabe

/-- Befreiung von der Verwaltungsabgabe bei Geburt eines Kindes: Eingaben sind der Tag der Geburt und der Tag der Amtshandlung bzw. der
Ausstellung (die zwei Jahre rechnet `zweiJahre`).
Kärnten § 1 Abs 5 Z 1 und Oberösterreich § 1 Abs 2 lit e: Verleihung, Erstreckung und der damit zusammenhängende Nachweis
sind ausgenommen; ob eine bloß mit dem Nachweis zusammenhängende Amtshandlung „unmittelbar durch die Geburt“ veranlasst ist,
sagt der Wortlaut nicht (innerhalb der zwei Jahre `nichtGeregelt`, danach `nichtBefreit`). Burgenland § 2 Abs 4 nennt neben dem Nachweis „in diesem Zusammenhang stehende
Amtshandlungen“ als Beispiel der befreiten Schriften; zum Nachweis nach einer Verleihung sagt er nichts (`nichtGeregelt`, Lesart:
offen, ob er unmittelbar durch die Geburt veranlasst ist). Steiermark § 1 Abs 5a Z 1 befreit „die Ausstellung des
Staatsbürgerschaftsnachweises für Kinder“ innerhalb der zwei Jahre ohne Ausnahme für die Art des Erwerbs (Lesart: auch nach
einer Verleihung) „und alle damit im Zusammenhang stehenden Amtshandlungen“. -/
def geburtBefreit (l : Land) (e : Ebene) (g : Gegenstand) (geburt tag : Datum) : Befreiung :=
  match l with
  | .kaernten | .oberoesterreich =>
      match g with
      | .verleihung | .erstreckungVerleihung | .nachweisZurVerleihung => .nichtBefreit
      | .amtshandlungZumNachweis => mitFrist .nichtGeregelt geburt tag
      | .nachweis | .bestaetigung | .sonstigeAmtshandlung | .veranlassteAmtshandlungZumNachweis => mitFrist .befreit geburt tag
  | .salzburg =>
      match g with
      | .bestaetigung => mitFrist .befreit geburt tag
      | _ => .nichtGeregelt
  | .burgenland =>
      match e, g with
      | .land, .nachweis => mitFrist .befreit geburt tag
      | .land, .bestaetigung => mitFrist .befreit geburt tag
      | .land, .amtshandlungZumNachweis => mitFrist .befreit geburt tag
      | .land, .veranlassteAmtshandlungZumNachweis => mitFrist .befreit geburt tag
      | .land, .nachweisZurVerleihung => mitFrist .nichtGeregelt geburt tag
      | _, _ => .nichtGeregelt
  | .steiermark =>
      match e, g with
      | .land, .nachweis => mitFrist .befreit geburt tag
      | .land, .nachweisZurVerleihung => mitFrist .befreit geburt tag
      | .land, .amtshandlungZumNachweis => mitFrist .befreit geburt tag
      | .land, .veranlassteAmtshandlungZumNachweis => mitFrist .befreit geburt tag
      | _, _ => .nichtGeregelt
  | _ => .nichtGefunden

/-! Beispieltage: Geburt am 15. Juni 2027; ein halbes Jahr später, der zweite Jahrestag (Freitag, 15. Juni 2029) und der Tag danach. -/

/-- Beispiel: Tag der Geburt. -/
def beispielGeburt : Datum := ⟨2027, 6, 15⟩
/-- Beispiel: ein halbes Jahr nach der Geburt. -/
def beispielHalbesJahr : Datum := ⟨2027, 12, 15⟩
/-- Beispiel: der letzte Tag der zwei Jahre. -/
def beispielJahrestag : Datum := ⟨2029, 6, 15⟩
/-- Beispiel: der Tag nach dem letzten Tag der zwei Jahre. -/
def beispielDanach : Datum := ⟨2029, 6, 16⟩

/-- Burgenland, Verordnung § 1 Abs 3: Treffen bei **einer** Amtshandlung mehrere Ansätze zu, wird nur der höchste Satz einmal eingehoben (Cent). -/
def bgldHoechsterSatz (ansaetze : List Nat) : Nat := ansaetze.foldl max 0

/-- Salzburg § 5 Abs 2: Erfordert ein Geschäftsfall mehrere Amtshandlungen, werden alle Verwaltungsabgaben nebeneinander entrichtet (Summe in Cent). -/
def sbgNebeneinander (betraege : List Nat) : Nat := betraege.foldl (· + ·) 0

/-- Ein Betrag im Rahmen: der Tarifbetrag steht nicht über dem geltenden Höchstbetrag (nur wo beide gelesen sind). -/
def imRahmen (l : Land) (e : Ebene) (f : Fassung) (t : Tarifpost) : Bool :=
  match tarifbetrag l e f t, hoechstbetrag l f .geltend with
  | .cent b, .cent h => decide (b ≤ h)
  | _, _ => true

/-! ## Höchstbeträge -/

/-- Grundbetrag des Gesetzes und geltender Höchstbetrag fallen auseinander: Kärnten (872 und 1.567 Euro), Niederösterreich 2026 (1.000 und 1.417 Euro). -/
theorem hoechstbetrag_grund_und_geltend :
    hoechstbetrag .kaernten .stichtag2026 .grundbetrag = .cent 87200 ∧
    hoechstbetrag .kaernten .stichtag2026 .geltend = .cent 156700 ∧
    hoechstbetrag .niederoesterreich .stichtag2026 .grundbetrag = .cent 100000 ∧
    hoechstbetrag .niederoesterreich .stichtag2026 .geltend = .cent 141700 := by decide

/-- Kärnten: Der Landestarif (Staatsbürgerschaft ohne Rechtsanspruch, 946,00 Euro) und die Höchstabgabe je Bauantrag im Gemeindetarif (968,20 Euro)
überschreiten den Grundbetrag (872 Euro), liegen aber im geltenden Höchstbetrag (1.567 Euro). -/
theorem ktn_posten_ueber_grundbetrag :
    (87200 < 94600 ∧ 94600 ≤ 156700) ∧ (87200 < 96820 ∧ 96820 ≤ 156700) ∧
    hoechstbetrag .kaernten .stichtag2026 .geltend = .cent 156700 := by decide

/-- Die Tarifbeträge 2027 für Niederösterreich (LGBl. Nr. 65 und 71/2026), Burgenland (LGBl. Nr. 100 und 101/2026) und
Vorarlberg (LGBl. Nr. 55/2026) und der NÖ Höchstbetrag 2027. Der burgenländische Höchstbetrag 2027 bleibt offen. -/
theorem verwaltungsabgaben_2027 :
    hoechstbetrag .niederoesterreich .ab2027 .geltend = .cent 146200 ∧
    tarifbetrag .niederoesterreich .land .ab2027 .berechtigung = .cent 1160 ∧
    tarifbetrag .niederoesterreich .land .ab2027 .bescheinigung = .cent 295 ∧
    tarifbetrag .niederoesterreich .gemeinde .ab2027 .bescheinigung = .cent 430 ∧
    tarifbetrag .burgenland .land .ab2027 .berechtigung = .cent 1300 ∧
    tarifbetrag .burgenland .gemeinde .ab2027 .bescheinigung = .cent 700 ∧
    tarifbetrag .vorarlberg .land .stichtag2026 .berechtigung = .cent 980 ∧
    tarifbetrag .vorarlberg .land .ab2027 .berechtigung = .cent 1020 ∧
    tarifbetrag .vorarlberg .gemeinde .ab2027 .bescheinigung = .cent 420 ∧
    hoechstbetrag .burgenland .ab2027 .geltend = .geltenderWertNichtGelesen ∧
    hoechstbetrag .burgenland .ab2027 .grundbetrag = .cent 300000 := by decide

/-- Steiermark: die konsolidierte Verordnung 2016 hat 13,50 Euro, die Kundmachung LGBl. Nr. 99/2026 18,00 Euro; der Höchstbetrag ist 1.826 Euro. -/
theorem stmk_drei_werte :
    stmkLandesTarifBisNovember2026.1 = 1350 ∧
    tarifbetrag .steiermark .land .stichtag2026 .berechtigung = .cent 1800 ∧
    tarifbetrag .steiermark .gemeinde .ab2027 .berechtigung = .cent 1800 ∧
    hoechstbetrag .steiermark .ab2027 .geltend = .cent 182600 := by decide

/-- Salzburg: das Gesetz nennt keinen Höchstbetrag. Das Ergebnis heißt `nichtGeregelt` (der gelesene Wortlaut nennt keinen), nicht „nicht gefunden“. -/
theorem sbg_kein_hoechstbetrag :
    (∀ f s, hoechstbetrag .salzburg f s = .nichtGeregelt) := fun _ _ => rfl

/-- Burgenland: Landes- und Gemeindetarif haben verschiedene Beträge. -/
theorem bgld_zwei_tarife :
    tarifbetrag .burgenland .land .stichtag2026 .berechtigung = .cent 890 ∧
    tarifbetrag .burgenland .gemeinde .stichtag2026 .berechtigung = .cent 970 := by decide

/-- Wien, Salzburg, Vorarlberg: ein Tarif für Landes- und Gemeindeverwaltung (gleiche Beträge auf beiden Ebenen). -/
theorem ein_tarif :
    (∀ f t, tarifbetrag .wien .land f t = tarifbetrag .wien .gemeinde f t) ∧
    (∀ f t, tarifbetrag .salzburg .land f t = tarifbetrag .salzburg .gemeinde f t) ∧
    (∀ f t, tarifbetrag .vorarlberg .land f t = tarifbetrag .vorarlberg .gemeinde f t) := by
  refine ⟨?_, ?_, ?_⟩ <;> intro f t <;> cases f <;> cases t <;> rfl

/-- Ausgewiesen (Prüfung durch Berechnung): Die allgemeinen Tarifposten liegen in allen Ländern im geltenden Höchstbetrag, wo beide gelesen sind. -/
theorem tarifposten_im_rahmen :
    ∀ l e f t, imRahmen l e f t = true := by
  intro l e f t
  cases l <;> cases e <;> cases f <;> cases t <;> decide

/-! ## Befreiung und Zusammentreffen -/

/-- Befreiung bei Geburt: Die Reichweite ist verschieden. Kärnten und Oberösterreich befreien alle durch die Geburt veranlassten Amtshandlungen, nicht die Verleihung der Staatsbürgerschaft;
Salzburg nur Bestätigungen; Burgenland und Steiermark nur die Landesverwaltungsabgaben. -/
theorem geburt_reichweiten :
    geburtBefreit .kaernten .gemeinde .sonstigeAmtshandlung beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .kaernten .land .verleihung beispielGeburt beispielHalbesJahr = .nichtBefreit ∧
    geburtBefreit .oberoesterreich .land .nachweis beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .salzburg .land .bestaetigung beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .salzburg .land .sonstigeAmtshandlung beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .burgenland .land .nachweis beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .burgenland .gemeinde .nachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .steiermark .land .nachweis beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .steiermark .gemeinde .nachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt := by decide +kernel

/-- Kärnten und Oberösterreich nehmen Verleihung, Erstreckung der Verleihung und den damit zusammenhängenden
    Staatsbürgerschaftsnachweis aus, auf beiden Ebenen und zu jedem Zeitpunkt (§ 1 Abs 5 Z 1 K-LVAG, § 1 Abs 2 lit e Oö.
    Verwaltungsabgabengesetz 1974). -/
theorem geburt_verleihung_ausgenommen (e : Ebene) (b t : Datum) (l : Land) (hl : l = .kaernten ∨ l = .oberoesterreich) :
    geburtBefreit l e .verleihung b t = .nichtBefreit ∧
    geburtBefreit l e .erstreckungVerleihung b t = .nichtBefreit ∧
    geburtBefreit l e .nachweisZurVerleihung b t = .nichtBefreit := by
  rcases hl with rfl | rfl <;> exact ⟨rfl, rfl, rfl⟩

-- derselbe Nachweis, ein halbes Jahr nach der Geburt: ohne Verleihung befreit, nach einer Verleihung nicht
example : geburtBefreit .kaernten .land .nachweis beispielGeburt beispielHalbesJahr = .befreit ∧
    geburtBefreit .kaernten .land .nachweisZurVerleihung beispielGeburt beispielHalbesJahr = .nichtBefreit :=
  ⟨by decide +kernel, (geburt_verleihung_ausgenommen .land _ _ .kaernten (.inl rfl)).2.2⟩

/-- Amtshandlungen im Zusammenhang mit dem Nachweis: Burgenland und Steiermark befreien sie bei den Landesverwaltungsabgaben
    innerhalb der zwei Jahre und danach nicht. Sind sie zugleich unmittelbar durch die Geburt veranlasst, befreien auch Kärnten und
    Oberösterreich; steht das nicht fest, nennt ihr Wortlaut den bloßen Zusammenhang nicht. Bei den Gemeindeverwaltungsabgaben
    (Burgenland, Steiermark) und in Salzburg sagt der gelesene Wortlaut zum Zusammenhang nichts. -/
theorem geburt_zusammenhang_nachweis :
    geburtBefreit .burgenland .land .amtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .burgenland .land .amtshandlungZumNachweis beispielGeburt beispielDanach = .nichtBefreit ∧
    geburtBefreit .steiermark .land .amtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .steiermark .land .amtshandlungZumNachweis beispielGeburt beispielDanach = .nichtBefreit ∧
    geburtBefreit .steiermark .gemeinde .amtshandlungZumNachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .burgenland .gemeinde .amtshandlungZumNachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .kaernten .land .amtshandlungZumNachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .oberoesterreich .land .amtshandlungZumNachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .salzburg .land .amtshandlungZumNachweis beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .kaernten .land .amtshandlungZumNachweis beispielGeburt beispielDanach = .nichtBefreit ∧
    geburtBefreit .burgenland .land .veranlassteAmtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .steiermark .land .veranlassteAmtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .kaernten .gemeinde .veranlassteAmtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .oberoesterreich .land .veranlassteAmtshandlungZumNachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .oberoesterreich .land .veranlassteAmtshandlungZumNachweis beispielGeburt beispielDanach = .nichtBefreit ∧
    geburtBefreit .burgenland .land .nachweisZurVerleihung beispielGeburt beispielDanach = .nichtBefreit ∧
    geburtBefreit .burgenland .land .nachweisZurVerleihung beispielGeburt beispielHalbesJahr = .nichtGeregelt := by decide +kernel

/-- Der zweite Jahrestag zählt noch dazu, der Tag danach nicht (Geburt 15. Juni 2027, der 15. Juni 2029 ist ein Werktag). -/
theorem geburt_frist :
    geburtBefreit .kaernten .land .nachweis beispielGeburt beispielJahrestag = .befreit ∧
    geburtBefreit .kaernten .land .nachweis beispielGeburt beispielDanach = .nichtBefreit := by decide +kernel

/-- **Freier letzter Tag:** Geburt am 10. März 2027, der zweite Jahrestag ist Samstag, 10. März 2029. Bis dahin befreit, am Sonntag
    und Montag `offen`, ab Dienstag nicht mehr. Ebenso am Feiertag: Geburt am 1. Mai 2027, der 2. Mai 2029 ist `offen`. -/
theorem geburt_freier_letzter_tag :
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 10⟩ = .befreit ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 11⟩ = .offen ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 12⟩ = .offen ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 13⟩ = .nichtBefreit ∧
    geburtBefreit .salzburg .land .bestaetigung ⟨2027, 5, 1⟩ ⟨2029, 5, 2⟩ = .offen ∧
    geburtBefreit .salzburg .land .bestaetigung ⟨2027, 5, 1⟩ ⟨2029, 5, 3⟩ = .nichtBefreit := by decide +kernel

/-- **Geburt am 29. Februar:** Geboren am 29. Februar 2028, endet die Frist am Donnerstag, 28. Februar 2030. -/
theorem geburt_schalttag :
    geburtBefreit .steiermark .land .nachweis ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = .befreit ∧
    geburtBefreit .steiermark .land .nachweis ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = .nichtBefreit := by decide +kernel

/-- Eine Amtshandlung vor der Geburt und ein Tag, den es nicht gibt, sind keine möglichen Eingaben; am Tag der Geburt selbst gilt die Befreiung. -/
theorem geburt_unmoegliche_tage :
    geburtBefreit .kaernten .land .nachweis ⟨2027, 6, 15⟩ ⟨2027, 6, 14⟩ = .unmoeglicheEingabe ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 2, 29⟩ ⟨2027, 6, 14⟩ = .unmoeglicheEingabe ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 6, 15⟩ ⟨2027, 6, 31⟩ = .unmoeglicheEingabe ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 6, 15⟩ ⟨2027, 6, 15⟩ = .befreit := by decide +kernel

/-- Niederösterreich, Tirol, Vorarlberg und Wien: im gelesenen Gesetz **nicht gefunden** (nicht „gibt es nicht“). -/
theorem geburt_nicht_gefunden :
    (∀ e g b t, geburtBefreit .niederoesterreich e g b t = .nichtGefunden) ∧
    (∀ e g b t, geburtBefreit .tirol e g b t = .nichtGefunden) ∧
    (∀ e g b t, geburtBefreit .vorarlberg e g b t = .nichtGefunden) ∧
    (∀ e g b t, geburtBefreit .wien e g b t = .nichtGefunden) :=
  ⟨fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun _ _ _ _ => rfl, fun _ _ _ _ => rfl⟩

/-- Burgenland: Treffen bei einer Amtshandlung die Ansätze 8,90 und 4,40 Euro zu, wird nur 8,90 Euro eingehoben. -/
theorem bgld_hoechster_satz : bgldHoechsterSatz [890, 440] = 890 ∧ bgldHoechsterSatz [] = 0 := by decide

/-- Der eingehobene Satz ist nie niedriger als jeder einzelne Ansatz. -/
theorem bgld_hoechster_satz_obergrenze (a b : Nat) :
    a ≤ bgldHoechsterSatz [a, b] ∧ b ≤ bgldHoechsterSatz [a, b] := by
  simp only [bgldHoechsterSatz, List.foldl_cons, List.foldl_nil, Nat.zero_max]
  exact ⟨Nat.le_max_left _ _, Nat.le_max_right _ _⟩

/-- Salzburg: Antrag auf eine Bewilligung (46 Euro) und eine Bescheinigung (24 Euro) in einem Geschäftsfall: 70 Euro nebeneinander. -/
theorem sbg_nebeneinander :
    sbgNebeneinander [4600, 2400] = 7000 ∧
    tarifbetrag .salzburg .land .stichtag2026 .berechtigung = .cent 4600 ∧
    tarifbetrag .salzburg .land .stichtag2026 .bescheinigung = .cent 2400 := by decide

end AustrianLawLean.LandesAbg.Verwaltungsabgaben
