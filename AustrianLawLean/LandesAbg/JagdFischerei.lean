import AustrianLawLean.LandesAbg.Wohnsitzabgaben

/-!
# Jagd- und Fischereiabgaben der Länder (Landesrecht)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026, CC BY 4.0 (Abruf mit
`ris.py gesetz ... --land ... --datum 2026-12-07`; Kundmachungen im Landesgesetzblatt über die Landesgesetzblatt-Suche des RIS,
Anwendung `LgblAuth`, ohne Dokumentnummer). Die Fassung ab 1. Jänner 2027 (`--datum 2027-01-01`) ist bei den gelesenen Gesetzen
gleich; **die Beträge ändern sich mit Verordnungen und Kundmachungen**: Burgenland (Jagdkartenabgabenverordnung 2027, LGBl. Nr. 78/2026,
und Fischereikartenabgabenverordnung 2027, LGBl. Nr. 80/2026, beide ab 1. 1. 2027), Niederösterreich (Verordnung LGBl. Nr. 62/2026,
Artikel 2: Jagdkartenabgabe ab 1. 1. 2027), Steiermark (Steiermärkisches Abgabenanpassungsgesetz 2026, LGBl. Nr. 84/2026: neue Beträge
**erst für das Jagdjahr, das am 1. April 2027 beginnt, und für das Kalenderjahr 2027**; der Wortlaut davor ist im RIS am 7. 12. 2026 nur
mit früherem `--datum` lesbar).

Das Modell trennt **Grundbetrag** (Wortlaut des Gesetzes für das Jahr) und **geltenden Wert** (Verordnung oder Kundmachung) und rechnet
den Betrag aus Satz und Bemessungsgrundlage. Kartenbeträge gibt es nur für Zeiträume, die ein gelesenes Dokument belegt (siehe ‚Zeitraum der
Kartenbeträge‘); für andere Jahre antwortet das Modell mit `geltenderWertNichtGelesen`. Die Kartenbeträge sind gegen Gesetz und Kundmachungen verglichen
(Dokumentnummern in der Tabelle). Alle Abgaben sind **ausschließliche Landesabgaben** (Abgabenerfindungsrecht der Länder,
§ 8 Abs 3 F-VG 1948; die Landesgesetze nennen es teils ausdrücklich, etwa Tirol und Vorarlberg „ausschließliche Landesabgabe“).

| Land | Jagdkartenabgabe | Jagdabgabe (Prozent des Jagdwerts) | Fischereiabgabe, Fischerkartenabgabe | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|---|---|
| Burgenland | Bgld. JagdG 2017 § 68, Verordnung je Jagdjahr (Kalenderjahr) | nicht gefunden | Bgld. FischG 2022 § 31, Verordnung je Kalenderjahr | `LBG40023464`, `LBG40018956`, `LBG40028753`, `LBG40028754`, `LBG40024447`, `LBG40028757`, `LBG40028758` |
| Kärnten | nicht gefunden | K-JAG §§ 4, 5, 6a: 22 und 30 vH | nicht gefunden | `LKT40011973`, `LKT12000310`, `LKT12000312` |
| Niederösterreich | NÖ JG 1974 § 63, NÖ Jagdverordnung § 43 | nicht gefunden | NÖ FischG 2001 § 15: Höhe durch Verordnung des Landesfischereiverbands, nicht gelesen; Fischergastkarten ausgenommen | `LNO40085773`, `LNO40070400`, `LNO40010860`, `LNO40058526`, `LNO40003922` |
| Oberösterreich | nicht gefunden | Oö. Jagdabgabegesetz §§ 3, 4: 30 vH | nicht gefunden | `LOO40001942`, `LOO40001943` |
| Salzburg | nicht gefunden | nicht gefunden; Jagdrechtsabgabe je Hektar siehe `SbgJagdrAbgG.Abgabe` | Sbg. FischG 2002 § 50: 10 vH der Fischereiumlage | `LSB40011199` |
| Steiermark | Stmk. Jagdkartenabgabegesetz 1999 §§ 1, 1a | Stmk. Jagdabgabegesetz §§ 3, 8: 28 vH | Stmk. FischG 2000 § 9: Fischerkartenabgabe, Fischergastkarten | `LST40036618`, `LST40009688`, `LST40036620`, `LST40036619`, `LST40009800`, `LST40009805`, `LST40036621`, `LST40035343`, `LST40033159`, `LST40033147`, `LST40016583`, `LST40012405`, `LST40036622` |
| Tirol | nicht gefunden | Tiroler Jagdabgabegesetz §§ 4, 6: 20 vH | Tiroler Fischereiabgabegesetz §§ 4, 5: 20 vH | `LTI40009618`, `LTI40009620`, `LTI40035575`, `LTI40004819` |
| Vorarlberg | nicht gefunden | Jagdabgabegesetz §§ 3, 4: 15 und 35 vH | nicht gefunden | `LVB40004798`, `LVB40004799` |
| Wien | nicht gefunden | nicht gefunden | nicht gefunden | – |

## Zeitraum der Kartenbeträge

| Karte | Beträge ab | Beleg |
|---|---|---|
| Burgenland, Jagdkarte (Grundbetrag) | 2018 | Bgld. JagdG 2017 § 68 in Kraft seit 1. Mai 2017 (`LBG40018956`); 2017 nur zum Teil, daher nicht gerechnet |
| Burgenland, Jagdkarte (geltend) | 2026, 2027 | Verordnungen 2026 und 2027 |
| Burgenland, Fischereikarte | 2025 | § 31 Abs 1 und 2 Bgld. FischG 2022 in Kraft seit 1. Jänner 2025 (Anmerkung des RIS zu `LBG40024447`); geltend 2026 und 2027 |
| NÖ, Jagdkarte (Grundbetrag) | 2015 | § 63 NÖ JG, älteste gelesene Fassung `LNO40003922` (Erfassungsstichtag 1. Jänner 2015) |
| NÖ, Jagdkarte (geltend) | 2022 bis 2027 | § 43 NÖ Jagdverordnung: 35,40 Euro ab 1. 1. 2022 (`LNO40058526`), 37,90 Euro ab 1. 1. 2024, 40,40 Euro ab 1. 1. 2027 |
| NÖ, Fischereidokumente | 2015 | § 15 NÖ FischG 2001 (`LNO40010860`, Erfassungsstichtag 1. Jänner 2015) |
| Steiermark, Jagdkarte | Jagdjahr 2013 | § 5 Abs 5 JKAG: die Fassung LGBl. Nr. 24/2013 „tritt mit 1. Jänner 2013 in Kraft“ (`LST40009688`) |
| Steiermark, Fischer- und Gastkarten | 2013 | § 30 Abs 2 Stmk. FischG 2000: „tritt mit 1. Jänner 2013 in Kraft“ (Fassungen `LST40012405`, `LST40016583`, `LST40033147`, `LST40033159`, `LST40035343`: je 29 und 24 Euro) |

Die Grundbeträge nach dem Beginn gelten im Modell weiter, weil die gelesenen Gesetze kein Ende nennen (Steiermark ab 2027 die neuen Beträge). Der
geltende Wert nach 2027 ist nicht gelesen.

## Gegenstand, Schuldner und Bemessung

* **Jagdkartenabgabe** (Burgenland, Niederösterreich, Steiermark): Abgabe für die Jagdkarte (Jahreskarte) und für Jagdgastkarten.
  Burgenland nennt im Gesetz einen Ausgangsbetrag und lässt die Höhe durch Verordnung „unter Berücksichtigung der Lebenshaltungskosten“ festsetzen
  (§ 68 Abs 1); Niederösterreich nennt den Betrag von 13,08 Euro zum 1. Jänner 1980 und lässt die Höhe durch Verordnung „unter Berücksichtigung der Verbraucherpreise“ festsetzen
  (§ 63 Abs 1); die Steiermark nennt die Beträge im Gesetz (§ 1) und ermächtigt die Landesregierung zur jährlichen Inflationsanpassung durch Verordnung (§ 1a).
* **Jagdabgabe** (Kärnten, Oberösterreich, Steiermark, Tirol, Vorarlberg): jährliche Abgabe für die **Ausübung des Jagdrechts** in einem Jagdgebiet,
  Schuldner ist im Allgemeinen der Pächter, bei nicht verpachteten Jagden der Berechtigte (Eigenjagdberechtigter, Gemeinde oder Jagdgenossenschaft); die Schuldnerregeln der fünf Länder unterscheiden sich im Einzelnen (in Kärnten und Vorarlberg zudem nach Staatsangehörigkeit, siehe Annahme 4); Bemessung nach dem
  **Jagdwert**, das ist bei verpachteten Jagden der jährliche Pachtzins einschließlich Nebenleistungen.
* **Fischereiabgabe** (Tirol, Salzburg): Abgabe für die **fischereiwirtschaftliche Nutzung** (nicht für die Karte), Tirol 20 vH von Pachtzins oder Pachtwert, Salzburg 10 vH der Fischereiumlage.
  **Fischerkartenabgabe** (Burgenland, Steiermark, Niederösterreich): Abgabe für die Fischerkarte.

Zitate (Wortlaut RIS):
* **Burgenland, § 68 Abs 1 Bgld. JagdG 2017 (`LBG40023464`):** „Die Höhe der Jagdkartenabgabe ist durch Verordnung der Landesregierung unter Berücksichtigung der Lebenshaltungskosten ausgehend von folgenden Abgabenhöhen zum Inkrafttreten dieses Gesetzes festzusetzen: 1. Jagdkarte 57,40 Euro 2. Jagdgastkarte für a) einen Tag 18,00 Euro b) einen Monat 34,90 Euro“.
* **Burgenland, Jagdkartenabgabenverordnung 2026, § 1 (`LBG40028753`):** „Die Höhe der Jagdkartenabgabe wird mit folgenden Beträgen festgesetzt: 1. Jagdkarte 77,40 Euro 2. Jagdgastkarte für a) einen Tag 24,30 Euro b) einen Monat 46,90 Euro“;
  § 2 (`LBG40028754`): „Die Jagdkartenabgabe gilt für Jagdkarten des Jagdjahres 2026, das ist vom 1. Jänner 2026 bis 31. Dezember 2026.“
* **Burgenland, Jagdkartenabgabenverordnung 2027, LGBl. Nr. 78/2026 (Landesgesetzblatt-Suche, `LGBLA_BU_20261123_78`):** „1. Jagdkarte 79,90 Euro 2. Jagdgastkarte für a) einen Tag 25,10 Euro b) einen Monat 48,40 Euro“, in Kraft ab 1. Jänner 2027.
* **Burgenland, § 31 Abs 1 und 2 Bgld. FischG 2022 (`LBG40024447`):** „Die Höhe der Abgabe beträgt 1. für die Jahresfischereikarte a) bei jährlicher Bezahlung 25 Euro b) bei dreijähriger Bezahlung 50 Euro 2. für die Fischereigastkarte 15 Euro.“ und „Die Landesregierung hat mit Verordnung die Abgabe jährlich der Preissteigerungsrate anzupassen.“;
  Verordnung 2026 (`LBG40028757`): „a) bei jährlicher Bezahlung 25,30 Euro b) bei dreijähriger Bezahlung 50,70 Euro 2. für die Fischereigastkarte 15,20 Euro“;
  Verordnung 2027, LGBl. Nr. 80/2026 (`LGBLA_BU_20261127_80`): „a) bei jährlicher Bezahlung 26,10 Euro b) bei dreijähriger Bezahlung 52,30 Euro 2. für die Fischereigastkarte 15,70 Euro“.
* **Niederösterreich, § 63 Abs 1 NÖ JG 1974 (`LNO40085773`):** „deren Höhe durch Verordnung der Landesregierung unter Berücksichtigung der Verbraucherpreise ausgehend von einer Abgabenhöhe von € 13,08 zum 1. Jänner 1980 festgesetzt wird“;
  NÖ Jagdverordnung § 43 (`LNO40070400`): „Die jährliche Jagdkartenabgabe gemäß § 63 NÖ JG beträgt ab 1. Jänner 2024 € 37,90.“;
  davor (`LNO40058526`): „Die jährliche Jagdkartenabgabe gemäß § 63 NÖ JG beträgt ab 1. Jänner 2022 € 35,40.“;
  Verordnung LGBl. Nr. 62/2026, Artikel 2 Z 31 (Landesgesetzblatt-Suche, `LGBLA_NI_20261204_62`): „Die jährliche Jagdkartenabgabe gemäß § 63 NÖ JG beträgt ab 1. Jänner 2027 € 40,40.“ (jetzt im konsolidierten Landesrecht, § 43, `LNO40088703`)
* **Niederösterreich, § 15 Abs 1 NÖ FischG 2001 (`LNO40010860`):** „Besitzer von Fischereidokumenten (ausgenommen Fischergastkarten)“ sind zur Fischerkartenabgabe
  verpflichtet; Fischergastkarten sind davon ausgenommen (über eine Verwaltungsabgabe für die Ausstellung sagt das nichts).
* **Steiermark, § 9 Abs 4 Stmk. FischG 2000 (`LST40035343`):** „Fischergastkarten als Block zu 20 Stück ohne Angabe des Namens des Fischergastes gegen Entrichtung einer Abgabe von 24 Euro auszufolgen“;
  neu (`LST40036621`): „gegen Entrichtung einer Abgabe von 33,60 Euro auszufolgen“.
* **Niederösterreich, § 15 Abs 2 NÖ FischG 2001 (`LNO40010860`):** „Der NÖ Landesfischereiverband hat durch Verordnung jährlich die Höhe der Fischerkartenabgabe und des Verbandsbeitrages unter Berücksichtigung der Verbraucherpreise ausgehend von € 15,– für die Fischerkartenabgabe und € 5,– für den Verbandsbeitrag zum 1. Jänner 2002 festzusetzen.“
* **Steiermark, § 1 Abs 1 Jagdkartenabgabegesetz 1999 in der Fassung LGBl. Nr. 84/2026 (`LST40036618`):** „Die Jagdkartenabgabe je Jagdjahr (1. April bis 31. März) beträgt: 1. je Jagdkarte 38,40 2. je ermäßigter Jagdkarte des beeideten Jagdschutzpersonals 18,20“;
  davor (`LST40009688`, Fassung vom 31. 8. 2026): „a) je Landesjagdkarte für Angehörige der Mitgliedsstaaten der Europäischen Union und sonstiger Vertragspartner des EWR-Abkommens € 27,50 b) je Landesjagdkarte für Angehörige von Staaten, die nicht unter lit. a fallen € 209,00 c) sowie je ermäßigte Jagdkarte des beeideten Jagdschutzpersonals € 13,00“;
  § 5 Abs 7 (`LST40036619`): „§ 1 gilt erstmals für das mit 1. April 2027 beginnende Jagdjahr.“
* **Steiermark, § 9 Abs 5 und 5a Stmk. FischG 2000 (`LST40036621`):** „Die jährliche Abgabe für die Fischerkarte beträgt 40,50 Euro.“; davor (`LST40035343`): „Die Abgabe für die Fischerkarte beträgt € 29,00.“;
  § 30 Abs 9 (`LST40036622`): „§ 9 Abs. 4 und 5 gelten erstmals für das Kalenderjahr 2027.“
* **Kärnten, § 4 K-JAG (`LKT40011973`):** „Die Jagdabgabe beträgt a) 22 vH des Jagdwertes für 1. österreichische Staatsbürger“ und „b) 30 v. H. des Jagdwertes für alle übrigen Abgabenschuldner.“; § 6a Abs 1 (`LKT12000312`): „Ist der sich aus § 5 ergebende Jagdwert pro Hektar der Jagdgebietsfläche niedriger als 75 v.H. des durchschnittlichen jährlichen Pachtzinses pro Hektar für alle verpachteten Gemeindejagden im Landesgebiet“.
* **Oberösterreich, § 3 Abs 1 und § 4 Abs 2 Oö. Jagdabgabegesetz (`LOO40001942`, `LOO40001943`):** „Die Jagdabgabe beträgt 30 v.H. des Jagdwertes. Die Jagdabgabe ist für jedes Jagdjahr (1. April bis 31. März) zu entrichten.“ und „Ändert sich dieser Jagdwert bis zum folgenden 31. März um mehr als 75 Euro, so ist die Jagdabgabe für das abgelaufene Jagdjahr nach dem am 31. März gegebenen Jagdwert neu zu bemessen.“
* **Steiermark, § 3 Abs 1 Jagdabgabegesetz (`LST40009800`):** „Die jährliche Abgabe beträgt 28 % des Jagdwertes.“; § 8 (`LST40009805`): „Die Erträgnisse der Abgabe von verpachteten Jagden fließen zu 85 % dem Land Steiermark und zu 15 % der Steiermärkischen Landesjägerschaft zu“.
* **Tirol, § 6 Jagdabgabegesetz (`LTI40009620`):** „Die Jagdabgabe beträgt 20 v.H. der Bemessungsgrundlage.“; **§ 5 Fischereiabgabegesetz (`LTI40004819`):** „Die Abgabe beträgt 20 v. H. der Bemessungsgrundlage.“
* **Vorarlberg, § 4 Jagdabgabegesetz (`LVB40004799`):** „15 v.H. der Bemessungsgrundlage“ für Personen mit Hauptwohnsitz im Inland und Unionsbürger, „Für alle anderen Personen beträgt die Abgabe 35 v.H. der Bemessungsgrundlage.“
* **Salzburg, § 50 Abs 3 Fischereigesetz 2002 (`LSB40011199`):** „Bemessungsgrundlage der Fischereiabgabe ist die von den Abgabepflichtigen jährlich zu entrichtende Fischereiumlage. Die Fischereiabgabe beträgt 10 % dieses Betrages.“

## Rechtsprechung

* VfGH 29. 2. 2012, G36/11 (Oö. Jagdabgabegesetz § 3): Rechtssatz: Der Landesgesetzgeber darf den Jagdwert aus dem vereinbarten Pachtentgelt ableiten; die **Jagdabgabe ist keine Gebühr für behördliches Einschreiten, sondern eine Steuer**, die unabhängig von staatlicher Tätigkeit festgesetzt werden darf. Dass sie in bestimmten Fällen die Bemessungsgrundlage der Umsatzsteuer erhöht, ergibt sich aus der Systematik der Umsatzsteuer.
* VfGH 25. 2. 1999, G212/98, V90/98 (Stmk. Jagdabgabegesetz § 3 Abs 3): Rechtssatz: Die Durchschnittsbetrachtung (durchschnittlicher Hektarwert der verpachteten Jagden des politischen Bezirks) für nicht verpachtete Jagden ist nicht gleichheitswidrig.
* Rechtsprechung mit **Zahlen** zu den Sätzen liegt nicht vor (kein VfGH- oder VwGH-Rechtssatz mit durchgerechnetem Betrag zu Jagd- oder Fischereiabgaben). Der **Fall** (`Faelle.Landesabgaben2`) ist erfunden und kein Praxisfall.

## Befunde

* **Steiermark: der konsolidierte Gesetzestext nennt Beträge, die erst später gelten.** Das RIS zeigt am 7. 12. 2026 (und am 1. 1. 2027) für die Jagdkarte 38,40 Euro und für die Fischerkarte 40,50 Euro; nach
  den Inkrafttretensbestimmungen gelten diese Beträge erst für das **am 1. April 2027 beginnende Jagdjahr** und für das **Kalenderjahr 2027**. Im Jagdjahr 2026/27 (1. 4. 2026 bis 31. 3. 2027) gelten noch 27,50 Euro
  (EU/EWR), 209,00 Euro (Drittstaaten) und 13,00 Euro (ermäßigt), für die Fischerkarte 2026 gelten 29,00 Euro (`stmk_jagdkarte_erst_ab_2027`, `stmk_fischerkarte_erst_ab_2027`).
  Beide Gesetze ermächtigen die Landesregierung zur jährlichen Inflationsanpassung durch Verordnung; eine solche ist nicht gelesen: der **geltende Wert 2027 ist `geltenderWertNichtGelesen`**, der Gesetzesbetrag der Grundbetrag.
* **Burgenland: drei Beträge je Abgabe.** Jagdkarte 57,40 Euro im Gesetz, 77,40 Euro (2026) und 79,90 Euro (2027) nach den Verordnungen; Fischereikarte 25 Euro im Gesetz, 25,30 Euro (2026) und 26,10 Euro (2027) (`bgld_grund_und_geltend`).
  Die Verordnung gilt nur für Karten des jeweiligen Kalenderjahres (Geltungsbereich, § 2).
* **Niederösterreich: der Jagdkartenabgabe-Betrag steht in der Verordnung, nicht im Gesetz.** Das Gesetz nennt nur den Ausgangswert 13,08 Euro (1. 1. 1980); die Jagdverordnung nennt 35,40 Euro ab 1. 1. 2022, 37,90 Euro ab 1. 1. 2024, ab 1. 1. 2027
  40,40 Euro nach LGBl. Nr. 62/2026, das im konsolidierten RIS-Landesrecht noch nicht eingearbeitet ist (`noe_jagdkarte_2027`). Die Höhe der NÖ Fischerkartenabgabe setzt der Landesfischereiverband durch Verordnung fest und ist nicht im gelesenen Landesrecht: `geltenderWertNichtGelesen`.
* **Jagdabgabe: fünf Länder, vier Bemessungsregeln.** Kärnten 22 vH und 30 vH mit Mindestjagdwert (75 vH des Landesdurchschnitts je Hektar, § 6a); Oberösterreich 30 vH mit Neubemessung bei Änderung um mehr als 75 Euro;
  Steiermark 28 vH; Tirol 20 vH; Vorarlberg 15 vH und 35 vH. Die Sätze gelten jeweils vom Jagdwert, der bei verpachteten Jagden der Pachtzins samt Nebenleistungen ist
  (Kärnten: ohne Umsatzsteuer, § 5 Abs 2; Tirol bei der Fischereiabgabe: Umsatzsteuer gehört nicht zur Bemessungsgrundlage, § 4 Abs 2).
* **Nicht gefunden (nicht „gibt es nicht“):** Jagdabgabe nach dem Jagdwert oder Jagdkartenabgabe in Salzburg (die Suche nach „Jagdabgabe“, „Jagdkartenabgabe“ und „Fischereikarte Abgabe“ im Landesrecht ergab keinen Treffer; das Salzburger Jagdgesetz 1993 kennt nur einen Jahresbeitrag
  an die Salzburger Jägerschaft, und das Salzburger Verwaltungsabgabengesetz befreit die Ausstellung einer Jahresjagdkarte für bestimmte Personen, § 2 Abs 1 Z 6, `sbg_jagd_nicht_gefunden`), Jagdabgaben in Burgenland, Niederösterreich und Wien, Jagdkartenabgabe in Kärnten, Oberösterreich, Tirol, Vorarlberg und Wien,
  Fischerei- oder Fischerkartenabgaben in Kärnten, Oberösterreich, Vorarlberg und Wien. Salzburg hebt eine Jagdrechtsabgabe nach der Fläche des Jagdgebiets ein (Jagdrechtsabgabegesetz, `SbgJagdrAbgG.Abgabe`); dieses Modul rechnet nur Abgaben in Prozent des Jagdwerts.
  **Wien:** „nicht gefunden“ gilt für eine eigene Abgabe der Jagd- oder Fischereigesetze; die **Landesjagdkarte** (Tarifpost 84: 60 Euro, ermäßigt 22 Euro; Jagdgastkarte 20 Euro) und die **Fischerkarte** (Tarifpost 91: 20 Euro einjährig, 50 Euro dreijährig, Gastkarte 10 Euro, für Berufsfischer und Fischereiaufseher die Hälfte) unterliegen aber der **Verwaltungsabgabe** nach Tarif I der Verordnung LGBl. Nr. 104/2001 in der Fassung LGBl. Nr. 15/2026 (`LWI40018077`; § 28 Abs 1 Wiener Fischereigesetz, `LWI40014707`, setzt für Fischereiaufseher und Bewirtschafter eine ermäßigte Verwaltungsabgabe voraus). Das Modell führt diese Beträge nicht.
* **Zwei Arten von „Fischereiabgabe“.** Tirol und Salzburg besteuern die **Nutzung** (Prozentsatz vom Pachtzins bzw. von der Fischereiumlage), das Burgenland, die Steiermark und Niederösterreich die **Karte** (fester Betrag je Karte);
  das Modell führt beide getrennt (`fischereiAbgabeProzent`, `fischkartenabgabe`).

**Annahmen:** (1) Beträge in Cent, Prozentbeträge ganzzahlig und auf ganze Cent **abgerundet** (der Wortlaut regelt die Rundung des Betrags nicht; Lesart). (2) Das Jahr der Karte: Burgenland und
Niederösterreich Kalenderjahr (Jagdjahr = Kalenderjahr, Bgld.-Verordnung § 2; NÖ: „jährliche“ Abgabe mit Datum ab 1. Jänner), Steiermark das Jagdjahr, das am 1. April des genannten Jahres beginnt, bei der Fischerkarte das Kalenderjahr.
(3) Die Jagdkartenabgabe des Burgenlandes und der Steiermark hat die Arten Jahreskarte, ermäßigte Karte (nur Steiermark), Gastkarte kurz und lang; die steirische Drittstaaten-Jahreskarte (209 Euro) gibt es nur im Gesetz bis 31. 8. 2026 (bis Jagdjahr 2026/27). Wo das Gesetz keine eigene Karte für Drittstaatsangehörige oder keine ermäßigte Karte kennt (Burgenland; Steiermark ab dem Jagdjahr 2027), antwortet das Modell `nichtGeregelt`: Die Jagdkarte gilt dort ohne Rücksicht auf die Staatsangehörigkeit, die Antwort heißt nicht ‚abgabenfrei‘. Die Gastkarte kurz ist burgenländisch „einen Tag“ und steirisch „dreitägig“,
lang „einen Monat“ und „vierwöchig“ (Lesart: gleiche Kategorie). (4) Bei der Jagdabgabe sind die Schuldnergruppen auf zwei Gruppen verkürzt (`Schuldner`): Kärnten 22 vH für Staatsangehörige von EU/EWR-Staaten, Personen mit Hauptwohnsitz in Österreich nur hinsichtlich ihrer Kärntner Eigenjagdgebiete,
juristische Personen mit Hauptniederlassung in Österreich oder einem EU/EWR-Staat (Z 4) und Vereine im Sinn des § 18 Abs 4 Kärntner Jagdgesetz 2000 (Z 5; der Verein wird im Modell nicht eigens geprüft, er gilt als `euEwr`, Lesart), hier verkürzt auf `euEwr` oder, bei Eigenjagd, Hauptwohnsitz im Inland, 30 vH für alle übrigen; Vorarlberg 15 vH für Hauptwohnsitz im Inland, Unionsbürger oder nach dem Recht der Union Gleichgestellte (der Wortlaut nennt den EWR nicht; Lesart: EWR-Angehörige sind den Unionsbürgern gleichgestellt), sonst 35 vH.
(5) Mindestjagdwert in Kärnten: 75 vH des Durchschnittspachtzinses je Hektar mal Hektar, auf ganze Cent abgerundet; der Antrag auf 20 vH bei Schalenwildbeschränkung (§ 6a Abs 2) ist nicht modelliert.

## Nicht modelliert

* Fälligkeit, Zahlungserinnerung, Abgabenerklärung, Strafen, Verwendung der Erträge (außer die steirische Verteilung 85 zu 15), Befreiungen (NÖ § 63 Abs 2: Jagdaufseher, Anwärter, Jägerlehrlinge; steirische Ermäßigung der Fischerkarte um 50 % für Minderjährige und andere),
  die Abgabe je einzelner steirischer Fischergastkarte (das Gesetz bemisst je Block zu 20 Stück, siehe `Wert.blockabgabe`); die burgenländische Dreijahreszahlung nur als Betrag.
* Der Jagdwert bei nicht verpachteten Jagden (Durchschnittswerte je Hektar nach Land, Bezirk oder Nachbarjagd) ist Eingabe, nicht berechnet; ebenso Tiroler Pachtwert und Vorarlberger Jagdwert.
* Die Jagdkartenabgabe in Kärnten und Oberösterreich (nicht gefunden) und die Fischerkartenabgabe Niederösterreichs (Verordnung des Landesfischereiverbands, nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Jagd- und Fischereiabgaben der Länder: Jagdkartenabgabe (Burgenland, Niederösterreich, Steiermark) und Fischerkartenabgabe (Burgenland, Steiermark, Niederösterreich) mit Grundbetrag des Gesetzes und geltendem Wert nach Verordnung oder Kundmachung getrennt (Burgenland 2026 und 2027, NÖ Verordnung LGBl. Nr. 62/2026, Steiermark erst ab Jagdjahr 2027; Beträge nur für belegte Zeiträume; steirische Gastkarten je Block zu 20 Stück, niederösterreichische Gastfischer abgabenfrei), Jagdabgabe in Prozent des Jagdwerts (Kärnten mit Mindestjagdwert, Oberösterreich mit Neubemessung, Steiermark mit Ertragsverteilung, Tirol, Vorarlberg), Fischereiabgabe als Prozent (Tirol, Salzburg); Salzburger Jagdabgabe und weitere Länder: nicht gefunden (nicht „gibt es nicht“); VfGH G36/11, G212/98 | `bgld_grund_und_geltend`, `bgld_2027_gast`, `noe_jagdkarte_2027`, `stmk_jagdkarte_erst_ab_2027`, `stmk_fischerkarte_erst_ab_2027`, `noe_fischerkarte_nicht_gelesen`, `sbg_jagd_nicht_gefunden`, `jagdabgabe_laender`, `ktn_beispiel_inlaender`, `ktn_beispiel_drittstaat`, `ktn_mindestjagdwert`, `ooe_neubemessung_grenze`, `stmk_ertrag_verteilung`, `fischereiabgabe_laender`

namespace AustrianLawLean.LandesAbg.JagdFischerei

open Wohnsitzabgaben (Land Stufe)

/-- Das Ergebnis einer Abfrage nach einem Betrag in Cent. -/
inductive Wert where
  /-- Der Betrag in Cent. -/
  | cent (n : Nat)
  /-- Steirische Fischergastkarten: Abgabe in Cent für einen **Block zu 20 Stück** (§ 9 Abs 4 Stmk. FischG 2000), kein Betrag je Karte. -/
  | blockabgabe (cent : Nat)
  /-- Das Gesetz nimmt die Karte von der Abgabe aus (niederösterreichische Fischergastkarte, § 15 Abs 1 NÖ FischG 2001). -/
  | abgabenfrei
  /-- Für diese Stufe und dieses Jahr steht kein Betrag in den gelesenen Dokumenten. -/
  | geltenderWertNichtGelesen
  /-- Das gelesene Gesetz kennt keine eigene Karte dieser Art. Das heißt nicht ‚abgabenfrei‘ und nicht, dass die Person nichts zahlt. -/
  | nichtGeregelt
  /-- Kein Landesgesetz gefunden: **nicht gefunden, nicht „gibt es nicht“**. -/
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Die Art der Jagdkarte (Annahme 3). -/
inductive JagdKarte where
  | jahreskarte
  /-- Steiermark bis zum Jagdjahr 2026/27 (sonst keine eigene Karte): Jahreskarte für Angehörige von Staaten außerhalb von EU und EWR. -/
  | jahreskarteDrittstaat
  /-- Steiermark: ermäßigte Karte des beeideten Jagdschutzpersonals. -/
  | ermaessigt
  /-- Burgenland „einen Tag“, Steiermark „dreitägig“. -/
  | gastKurz
  /-- Burgenland „einen Monat“, Steiermark „vierwöchig“. -/
  | gastLang
  deriving DecidableEq, Repr

/-- Die Art der Fischerkarte. -/
inductive FischKarte where
  | jahreskarte
  /-- Burgenland: Jahresfischereikarte bei dreijähriger Bezahlung (Betrag für drei Jahre). -/
  | dreijahreskarte
  | gastkarte
  deriving DecidableEq, Repr

/-- Die Jagdkartenabgabe in Cent. `jahr`: Burgenland und Niederösterreich das Kalenderjahr, Steiermark das Jagdjahr, das am 1. April
des Jahres beginnt. `grundbetrag` ist der Wortlaut des Gesetzes für dieses Jahr, `geltend` der Wert nach Verordnung oder Kundmachung
(Steiermark bis zum Jagdjahr 2026: das Gesetz selbst). Zeiträume: siehe Dateikopf. -/
def jagdkartenabgabe (l : Land) (jahr : Nat) (s : Stufe) (k : JagdKarte) : Wert :=
  match l with
  | .burgenland =>
      match s, jahr, k with
      | .grundbetrag, _, k =>
          if jahr < 2018 then .geltenderWertNichtGelesen
          else match k with
            | .jahreskarte => .cent 5740
            | .gastKurz => .cent 1800
            | .gastLang => .cent 3490
            | _ => .nichtGeregelt
      | .geltend, 2026, .jahreskarte => .cent 7740
      | .geltend, 2026, .gastKurz => .cent 2430
      | .geltend, 2026, .gastLang => .cent 4690
      | .geltend, 2026, _ => .nichtGeregelt
      | .geltend, 2027, .jahreskarte => .cent 7990
      | .geltend, 2027, .gastKurz => .cent 2510
      | .geltend, 2027, .gastLang => .cent 4840
      | .geltend, 2027, _ => .nichtGeregelt
      | .geltend, _, _ => .geltenderWertNichtGelesen
  | .niederoesterreich =>
      if jahr < 2015 then .geltenderWertNichtGelesen
      else match s, k with
        | .grundbetrag, .jahreskarte => .cent 1308
        | .geltend, .jahreskarte =>
            if jahr = 2027 then .cent 4040
            else if 2024 ≤ jahr ∧ jahr ≤ 2026 then .cent 3790
            else if 2022 ≤ jahr ∧ jahr ≤ 2023 then .cent 3540
            else .geltenderWertNichtGelesen
        | _, _ => .nichtGeregelt
  | .steiermark =>
      if jahr < 2013 then .geltenderWertNichtGelesen
      else if jahr ≤ 2026 then
        match k with
        | .jahreskarte => .cent 2750
        | .jahreskarteDrittstaat => .cent 20900
        | .ermaessigt => .cent 1300
        | .gastKurz => .cent 1650
        | .gastLang => .cent 4100
      else
        match s, k with
        | _, .jahreskarteDrittstaat => .nichtGeregelt
        | .geltend, _ => .geltenderWertNichtGelesen
        | .grundbetrag, .jahreskarte => .cent 3840
        | .grundbetrag, .ermaessigt => .cent 1820
        | .grundbetrag, .gastKurz => .cent 2310
        | .grundbetrag, .gastLang => .cent 5730
  | _ => .nichtGefunden

/-- Die Fischerkartenabgabe in Cent. `jahr` ist das Kalenderjahr der Karte, bei steirischen Gastkartenblöcken das Jahr der Ausfolgung
(Lesart). Zeiträume: siehe Dateikopf. -/
def fischkartenabgabe (l : Land) (jahr : Nat) (s : Stufe) (k : FischKarte) : Wert :=
  match l with
  | .burgenland =>
      if jahr < 2025 then .geltenderWertNichtGelesen
      else match s, jahr, k with
        | .grundbetrag, _, .jahreskarte => .cent 2500
        | .grundbetrag, _, .dreijahreskarte => .cent 5000
        | .grundbetrag, _, .gastkarte => .cent 1500
        | .geltend, 2026, .jahreskarte => .cent 2530
        | .geltend, 2026, .dreijahreskarte => .cent 5070
        | .geltend, 2026, .gastkarte => .cent 1520
        | .geltend, 2027, .jahreskarte => .cent 2610
        | .geltend, 2027, .dreijahreskarte => .cent 5230
        | .geltend, 2027, .gastkarte => .cent 1570
        | .geltend, _, _ => .geltenderWertNichtGelesen
  | .steiermark =>
      if jahr < 2013 then .geltenderWertNichtGelesen
      else match s, k with
        | _, .dreijahreskarte => .nichtGeregelt
        | s, .jahreskarte =>
            if jahr ≤ 2026 then .cent 2900
            else match s with
              | .grundbetrag => .cent 4050
              | .geltend => .geltenderWertNichtGelesen
        | s, .gastkarte =>
            if jahr ≤ 2026 then .blockabgabe 2400
            else match s with
              | .grundbetrag => .blockabgabe 3360
              | .geltend => .geltenderWertNichtGelesen
  | .niederoesterreich =>
      if jahr < 2015 then .geltenderWertNichtGelesen
      else match s, k with
        | .grundbetrag, .jahreskarte => .cent 1500
        | .geltend, .jahreskarte => .geltenderWertNichtGelesen
        | _, .gastkarte => .abgabenfrei
        | _, .dreijahreskarte => .nichtGeregelt
  | _ => .nichtGefunden

/-- Schuldnergruppe der Jagdabgabe (Annahme 4). -/
structure Schuldner where
  /-- Staatsangehöriger eines EU- oder EWR-Staates (einschließlich Österreich) oder juristische Person mit Sitz dort. -/
  euEwr : Bool
  /-- Hauptwohnsitz im Inland. -/
  hauptwohnsitzInland : Bool
  /-- Kärnten: die Abgabe betrifft ein in Kärnten gelegenes Eigenjagdgebiet. -/
  eigenjagd : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis der Satzabfrage (Prozent). -/
inductive Prozent where
  | vh (n : Nat)
  | nichtGefunden
  deriving DecidableEq, Repr

/-- Der Prozentsatz der Jagdabgabe vom Jagdwert (Kärnten § 4, Oberösterreich § 3 Abs 1, Steiermark § 3 Abs 1, Tirol § 6, Vorarlberg § 4). -/
def jagdabgabeProzent (l : Land) (s : Schuldner) : Prozent :=
  match l with
  | .kaernten => if s.euEwr || (s.hauptwohnsitzInland && s.eigenjagd) then .vh 22 else .vh 30
  | .oberoesterreich => .vh 30
  | .steiermark => .vh 28
  | .tirol => .vh 20
  | .vorarlberg => if s.hauptwohnsitzInland || s.euEwr then .vh 15 else .vh 35
  | _ => .nichtGefunden

/-- Die Jagdabgabe in Cent aus dem Jagdwert (Cent), auf ganze Cent abgerundet. -/
def jagdabgabe (l : Land) (s : Schuldner) (jagdwert : Nat) : Option Nat :=
  match jagdabgabeProzent l s with
  | .vh p => some (jagdwert * p / 100)
  | .nichtGefunden => none

/-- Kärnten § 6a Abs 1: Mindestjagdwert bei verpachteten Jagden. `durchschnittJeHa`: durchschnittlicher jährlicher Pachtzins je Hektar für
alle verpachteten Gemeindejagden im Landesgebiet (§ 6 Abs 2), in Cent. Der Mindestjagdwert ist 75 vH davon mal Hektar. -/
def ktnMindestjagdwert (durchschnittJeHa hektar : Nat) : Nat := hektar * durchschnittJeHa * 75 / 100

/-- Kärnten § 5 und § 6a Abs 1: Jagdwert einer verpachteten Jagd: der Pachtzins samt Nebenleistungen (ohne Umsatzsteuer), mindestens der Mindestjagdwert. -/
def ktnJagdwert (pachtzinsOhneUst durchschnittJeHa hektar : Nat) : Nat :=
  max pachtzinsOhneUst (ktnMindestjagdwert durchschnittJeHa hektar)

/-- Oberösterreich § 4 Abs 2: Die Jagdabgabe wird für das abgelaufene Jagdjahr neu bemessen, wenn sich der Jagdwert vom 1. Juni
bis zum 31. März um mehr als 75 Euro (7500 Cent) ändert; die Änderung gilt nach oben und nach unten (Lesart: „ändert sich … um mehr als“). -/
def ooeNeubemessung (jagdwert1Juni jagdwert31Maerz : Nat) : Bool :=
  decide (7500 < (if jagdwert1Juni ≤ jagdwert31Maerz then jagdwert31Maerz - jagdwert1Juni else jagdwert1Juni - jagdwert31Maerz))

/-- Oberösterreich: der maßgebliche Jagdwert (Bemessungsgrundlage): 1. Juni, bei Neubemessung der 31. März. -/
def ooeMassgeblicherJagdwert (jagdwert1Juni jagdwert31Maerz : Nat) : Nat :=
  if ooeNeubemessung jagdwert1Juni jagdwert31Maerz then jagdwert31Maerz else jagdwert1Juni

/-- Steiermark § 8: Ertrag der Abgabe von verpachteten Jagden: 85 % Land (Cent, abgerundet), Rest Landesjägerschaft (15 %). -/
def stmkErtragLand (ertrag : Nat) : Nat := ertrag * 85 / 100

/-- Steiermark § 8: 15 % der verpachteten Jagden an die Landesjägerschaft. Als Rest berechnet, damit nichts verloren geht. -/
def stmkErtragJaegerschaft (ertrag : Nat) : Nat := ertrag - stmkErtragLand ertrag

/-- Tirol Fischereiabgabe § 5 und § 4: 20 vH der Bemessungsgrundlage (Pachtzins oder Pachtwert, ohne Umsatzsteuer). -/
def tirolFischereiabgabe (bemessungsgrundlage : Nat) : Nat := bemessungsgrundlage * 20 / 100

/-- Salzburg Fischereigesetz 2002 § 50 Abs 3: 10 vH der Fischereiumlage. -/
def sbgFischereiabgabe (fischereiumlage : Nat) : Nat := fischereiumlage * 10 / 100

/-- Der Satz der Fischereiabgabe (Nutzung, nicht Karte) in Prozent. -/
def fischereiAbgabeProzent (l : Land) : Prozent :=
  match l with
  | .tirol => .vh 20
  | .salzburg => .vh 10
  | _ => .nichtGefunden

/-! ## Sätze -/

/-- Burgenland: Grundbetrag 57,40 Euro, 2026 geltend 77,40 Euro, 2027 geltend 79,90 Euro (drei verschiedene Beträge für die Jagdkarte). -/
theorem bgld_grund_und_geltend :
    jagdkartenabgabe .burgenland 2026 .grundbetrag .jahreskarte = .cent 5740 ∧
    jagdkartenabgabe .burgenland 2026 .geltend .jahreskarte = .cent 7740 ∧
    jagdkartenabgabe .burgenland 2027 .geltend .jahreskarte = .cent 7990 ∧
    fischkartenabgabe .burgenland 2026 .grundbetrag .jahreskarte = .cent 2500 ∧
    fischkartenabgabe .burgenland 2026 .geltend .jahreskarte = .cent 2530 ∧
    fischkartenabgabe .burgenland 2027 .geltend .jahreskarte = .cent 2610 := by decide

/-- Burgenland: Die Gastkarten 2027 kosten einen Tag 25,10 Euro und einen Monat 48,40 Euro; die Dreijahreskarte 52,30 Euro. -/
theorem bgld_2027_gast :
    jagdkartenabgabe .burgenland 2027 .geltend .gastKurz = .cent 2510 ∧
    jagdkartenabgabe .burgenland 2027 .geltend .gastLang = .cent 4840 ∧
    fischkartenabgabe .burgenland 2027 .geltend .dreijahreskarte = .cent 5230 := by decide

/-- Niederösterreich: der Gesetzestext nennt nur den Ausgangswert 13,08 Euro; geltend 37,90 Euro (2026), 40,40 Euro ab 1. 1. 2027. -/
theorem noe_jagdkarte_2027 :
    jagdkartenabgabe .niederoesterreich 2026 .grundbetrag .jahreskarte = .cent 1308 ∧
    jagdkartenabgabe .niederoesterreich 2026 .geltend .jahreskarte = .cent 3790 ∧
    jagdkartenabgabe .niederoesterreich 2027 .geltend .jahreskarte = .cent 4040 ∧
    jagdkartenabgabe .niederoesterreich 2028 .geltend .jahreskarte = .geltenderWertNichtGelesen := by decide

/-- Steiermark: Im Jagdjahr 2026/27 gelten noch 27,50, 209,00 und 13,00 Euro (Gesetz bis 31. 8. 2026); 38,40 Euro gilt erst für das Jagdjahr ab 1. 4. 2027. -/
theorem stmk_jagdkarte_erst_ab_2027 :
    jagdkartenabgabe .steiermark 2026 .geltend .jahreskarte = .cent 2750 ∧
    jagdkartenabgabe .steiermark 2026 .geltend .jahreskarteDrittstaat = .cent 20900 ∧
    jagdkartenabgabe .steiermark 2026 .geltend .ermaessigt = .cent 1300 ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .jahreskarte = .cent 3840 ∧
    jagdkartenabgabe .steiermark 2027 .geltend .jahreskarte = .geltenderWertNichtGelesen ∧
    jagdkartenabgabe .steiermark 2027 .grundbetrag .jahreskarteDrittstaat = .nichtGeregelt := by decide

/-- Steiermark: Die Fischerkarte kostet 2026 noch 29,00 Euro; 40,50 Euro gilt erst für das Kalenderjahr 2027 (Grundbetrag), der geltende Wert 2027 ist nicht gelesen. -/
theorem stmk_fischerkarte_erst_ab_2027 :
    fischkartenabgabe .steiermark 2026 .geltend .jahreskarte = .cent 2900 ∧
    fischkartenabgabe .steiermark 2027 .grundbetrag .jahreskarte = .cent 4050 ∧
    fischkartenabgabe .steiermark 2027 .geltend .jahreskarte = .geltenderWertNichtGelesen := by decide

/-- Niederösterreich: Die Fischerkartenabgabe hat nur den Ausgangswert 15 Euro im Gesetz; die Höhe setzt der Landesfischereiverband fest (nicht gelesen). -/
theorem noe_fischerkarte_nicht_gelesen :
    fischkartenabgabe .niederoesterreich 2026 .grundbetrag .jahreskarte = .cent 1500 ∧
    fischkartenabgabe .niederoesterreich 2026 .geltend .jahreskarte = .geltenderWertNichtGelesen := by decide

/-- **Nicht gefunden (nicht „gibt es nicht“):** Salzburg, Wien, Kärnten, Oberösterreich, Tirol und Vorarlberg haben in den gelesenen Gesetzen keine Jagdkartenabgabe. -/
theorem sbg_jagd_nicht_gefunden :
    (∀ jahr s k, jagdkartenabgabe .salzburg jahr s k = .nichtGefunden) ∧
    (∀ jahr s k, jagdkartenabgabe .wien jahr s k = .nichtGefunden) ∧
    (∀ jahr s k, jagdkartenabgabe .kaernten jahr s k = .nichtGefunden) ∧
    (∀ jahr s k, fischkartenabgabe .oberoesterreich jahr s k = .nichtGefunden) := by
  refine ⟨fun _ _ _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl, fun _ _ _ => rfl⟩

/-- Die Jagdabgabe nach Land: nur in Kärnten, Oberösterreich, Steiermark, Tirol und Vorarlberg gefunden. -/
theorem jagdabgabe_laender :
    (∀ s, jagdabgabeProzent .burgenland s = .nichtGefunden) ∧
    (∀ s, jagdabgabeProzent .niederoesterreich s = .nichtGefunden) ∧
    (∀ s, jagdabgabeProzent .salzburg s = .nichtGefunden) ∧
    (∀ s, jagdabgabeProzent .wien s = .nichtGefunden) ∧
    (∀ s, jagdabgabeProzent .oberoesterreich s = .vh 30) ∧
    (∀ s, jagdabgabeProzent .steiermark s = .vh 28) ∧
    (∀ s, jagdabgabeProzent .tirol s = .vh 20) :=
  ⟨fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl⟩

/-- Kärnten: 22 vH für Staatsangehörige von EU- und EWR-Staaten, 30 vH für Drittstaatsangehörige ohne Eigenjagd mit Hauptwohnsitz (Lesart, Annahme 4). -/
theorem ktn_zwei_saetze :
    jagdabgabeProzent .kaernten ⟨true, true, false⟩ = .vh 22 ∧
    jagdabgabeProzent .kaernten ⟨false, true, false⟩ = .vh 30 ∧
    jagdabgabeProzent .kaernten ⟨false, true, true⟩ = .vh 22 ∧
    jagdabgabeProzent .kaernten ⟨false, false, true⟩ = .vh 30 := by decide

/-- Vorarlberg: 15 vH bei Hauptwohnsitz im Inland oder Unionsbürgerschaft, sonst 35 vH. -/
theorem vbg_zwei_saetze :
    jagdabgabeProzent .vorarlberg ⟨false, true, false⟩ = .vh 15 ∧
    jagdabgabeProzent .vorarlberg ⟨true, false, false⟩ = .vh 15 ∧
    jagdabgabeProzent .vorarlberg ⟨false, false, false⟩ = .vh 35 := by decide

/-- Die Fischereiabgabe (Nutzung): Tirol 20 vH, Salzburg 10 vH; sonst nicht gefunden. -/
theorem fischereiabgabe_laender :
    fischereiAbgabeProzent .tirol = .vh 20 ∧ fischereiAbgabeProzent .salzburg = .vh 10 ∧
    fischereiAbgabeProzent .wien = .nichtGefunden := by decide

/-! ## Beträge -/

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Pachtzins 12.000 Euro, Kärnten, EU-Bürger: 22 vH = 2.640 Euro. -/
theorem ktn_beispiel_inlaender :
    jagdabgabe .kaernten ⟨true, true, false⟩ 1200000 = some 264000 := by decide

/-- Dasselbe für einen Drittstaatsangehörigen ohne Eigenjagd: 30 vH = 3.600 Euro, also 960 Euro mehr. -/
theorem ktn_beispiel_drittstaat :
    jagdabgabe .kaernten ⟨false, false, false⟩ 1200000 = some 360000 ∧
    360000 - 264000 = 96000 := by decide

/-- Kärnten Mindestjagdwert (Beispiel mit erfundenen Zahlen): Pachtzins 2.000 Euro für 500 ha bei einem Landesdurchschnitt von 8 Euro je ha:
Mindestjagdwert 75 vH von 4.000 Euro = 3.000 Euro; der Pachtzins liegt darunter, der Jagdwert ist 3.000 Euro, die Abgabe bei 22 vH 660 Euro. -/
theorem ktn_mindestjagdwert :
    ktnMindestjagdwert 800 500 = 300000 ∧ ktnJagdwert 200000 800 500 = 300000 ∧
    jagdabgabe .kaernten ⟨true, true, false⟩ (ktnJagdwert 200000 800 500) = some 66000 := by decide

/-- Liegt der Pachtzins über dem Mindestjagdwert, gilt der Pachtzins (Kärnten). -/
theorem ktn_pachtzins_ueber_mindest : ktnJagdwert 500000 800 500 = 500000 := by decide

/-- Der Jagdwert ist nie kleiner als der Pachtzins. -/
theorem ktn_jagdwert_mindestens_pachtzins (p d h : Nat) : p ≤ ktnJagdwert p d h :=
  Nat.le_max_left _ _

/-- Oberösterreich: Änderung um genau 75 Euro löst keine Neubemessung aus („mehr als 75 Euro“), 75,01 Euro schon. -/
theorem ooe_neubemessung_grenze :
    ooeNeubemessung 100000 107500 = false ∧ ooeNeubemessung 100000 107501 = true ∧
    ooeMassgeblicherJagdwert 100000 107501 = 107501 ∧ ooeMassgeblicherJagdwert 100000 107500 = 100000 := by decide

/-- Oberösterreich: Beispiel mit erfundenen Zahlen: Jagdwert 20.000 Euro (1. Juni), 30 vH = 6.000 Euro. -/
theorem ooe_beispiel :
    jagdabgabe .oberoesterreich ⟨true, true, false⟩ 2000000 = some 600000 := by decide

/-- Steiermark: Ertrag von verpachteten Jagden 10.000 Euro: 8.500 Euro Land, 1.500 Euro Landesjägerschaft; die Teile ergeben den Ertrag. -/
theorem stmk_ertrag_verteilung :
    stmkErtragLand 1000000 = 850000 ∧ stmkErtragJaegerschaft 1000000 = 150000 := by decide

/-- Die beiden Teile ergeben immer den ganzen Ertrag (die Landesjägerschaft erhält den Rest). -/
theorem stmk_ertrag_summe (e : Nat) : stmkErtragLand e + stmkErtragJaegerschaft e = e := by
  unfold stmkErtragJaegerschaft
  have : stmkErtragLand e ≤ e := by unfold stmkErtragLand; omega
  omega

/-- Ausgewiesen (Beispiel mit erfundenen Zahlen): Tirol, Pachtzins eines Fischereireviers 5.000 Euro: Abgabe 1.000 Euro; Salzburg, Fischereiumlage 5.000 Euro: Abgabe 500 Euro. -/
theorem fischereiabgabe_beispiele :
    tirolFischereiabgabe 500000 = 100000 ∧ sbgFischereiabgabe 500000 = 50000 := by decide

end AustrianLawLean.LandesAbg.JagdFischerei
