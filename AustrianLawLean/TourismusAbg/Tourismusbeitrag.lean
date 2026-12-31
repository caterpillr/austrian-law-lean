import AustrianLawLean.TourismusAbg.Naechtigungsabgabe

/-!
# Tourismusbeiträge und Pflichtbeiträge der Unternehmen an Tourismusverbände und Gemeinden (Landesrecht der Länder)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026 (Abruf mit `ris.py ... --land ... --datum`) und die Fassungen ab 1. Jänner 2027, soweit im RIS kundgemacht: Das Salzburger Tourismusgesetz 2003 ändert ab 1. Jänner 2027 § 2 und § 39 (aus dem Mindestbetrag von
25 Euro wird ein Schwellenwert von 50 Euro); die Paragraphen der übrigen Länder lauten mit Stichtag 1. Jänner 2027 gleich (verglichen). **Nur Rahmen und gelesene Sätze:** Gelesen sind die Bestimmungen über Beitragspflicht, Bemessung, Beitragsgruppen, Mindest- und Höchstbeitrag; **nicht gelesen** sind
die Beitragsgruppenverordnungen und Ortsklassenverordnungen der Länder (welcher Beruf in welche Beitragsgruppe fällt), die Promillesätze der einzelnen Tourismusverbände (Tirol), die Hebesätze der Gemeinden (Vorarlberg) und die Kundmachungen der indexierten Beträge (Burgenland: Tarifblatt; Oberösterreich: Landesgesetzblatt;
in Oberösterreich nach § 43 Abs 4 Höchstbemessungsgrundlage und Mindestbeiträge, in Burgenland nach § 25 Abs 4; in Salzburg ein durch Verordnung neu festgesetzter Mindestbetrag nach § 39 Abs 2): **nicht gefunden, nicht „gibt es nicht“**; die Beträge sind der Grundbetrag im Gesetz, der geltende Wert kann abweichen.
Dass Niederösterreich keinen Pflichtbeitrag mehr kennt, folgt aus der Überschrift des § 27 („Abschaffung Interessentenbeitrag“), aus § 28 Abs 1 (Außerkrafttreten des NÖ Tourismusgesetzes 2010) und daraus, dass das NÖ Tourismusgesetz 2023 keine Beitragsbestimmung enthält (Befund aus dem gelesenen Gesetz, nicht ausdrücklich ausgesprochen).

| Land | Abgabe, Gesetz | RIS-Dokumente der gelesenen Bestimmungen |
|---|---|---|
| Burgenland | Tourismusförderungsbeitrag, Burgenländisches Tourismusgesetz 2021, §§ 23 bis 25; Tourismusbeitrag § 22 | `LBG40029032`, `LBG40029033`, `LBG40029034`; `LBG40029031` |
| Kärnten | Tourismusabgabe, Kärntner Tourismusabgabegesetz (K-TAG), §§ 1 bis 6 | `LKT40011683`, `LKT40007237`, `LKT12002745`, `LKT12002746`, `LKT12002747`, `LKT40020064` |
| Niederösterreich | kein Beitrag: NÖ Tourismusgesetz 2023, § 27 (Abschaffung des Interessentenbeitrags), § 28 Abs 1 | `LNO40083521`, `LNO40083522` |
| Oberösterreich | Tourismusbeitrag, Oö. Tourismusgesetz 2018, §§ 36 bis 43 | `LOO40018496`, `LOO40018497`, `LOO40019288`, `LOO40018501`, `LOO40024543` |
| Salzburg | Verbandsbeitrag, Salzburger Tourismusgesetz 2003, §§ 30, 32, 34, 39 (Fassung 2026 und ab 1. 1. 2027) | `LSB40027726` (ab 2027 `LSB40032037`), `LSB40019105`, `LSB40025925`, `LSB40019118` (ab 2027 `LSB40032041`), `LSB40019621` (ab 2027 `LSB40032036`) |
| Steiermark | Interessentenbeitrag, Steiermärkisches Tourismusgesetz 1992, §§ 27 bis 34; Tourismusinteressentenbeitrags-Verordnung 2026 | `LST40034480`, `LST40016686`, `LST40006644`, `LST40027844`; `LST40035448` |
| Tirol | Pflichtbeitrag, Tiroler Tourismusgesetz 2006, §§ 30 bis 36 und § 43 Abs 4 (Fonds) | `LTI40049640`, `LTI40051512`, `LTI40039584`, `LTI40051513`, `LTI40049643`; `LTI40049646` |
| Vorarlberg | Tourismusbeitrag, Tourismusgesetz, §§ 6 bis 12 | `LVB40008925`, `LVB40043720`, `LVB40008927`, `LVB40008928`, `LVB40043721`, `LVB40008936`, `LVB40043722` |
| Wien | kein Pflichtbeitrag im gelesenen Wiener Tourismusförderungsgesetz (alle 25 Bestimmungen, §§ 1 bis 23; das Wort „Beitrag“ kommt nicht vor); der Wiener Tourismusverband wird nach § 10 aus der Ortstaxe finanziert | `LWI40014671` |

Zitate (Wortlaut RIS):
* **Tirol, § 35 Abs 2, 3, 6 und 7 (`LTI40051513`):** „Die Grundzahl ist ein Prozentsatz des im Bemessungszeitraum in Tirol erzielten beitragspflichtigen Umsatzes oder der sonstigen Bemessungsgrundlage. Dieser Prozentsatz beträgt für die a) Beitragsgruppe I 100 v. H.“ (II 80, III 50, IV 35, V 15, VI 7,5, VII 2,5 v. H.).
  „Er ist von der Vollversammlung mit höchstens einer Dezimalstelle festzusetzen und darf nicht niedriger als 6 v. T. und nicht höher als 15,8 v. T sein.“ „Die Multiplikation des Promillesatzes mit der Grundzahl des Pflichtmitgliedes ergibt seinen Beitrag in Euro. Liegt der so ermittelte Betrag einschließlich des Beitrages an den Tiroler
  Tourismusförderungsfonds nach § 43 Abs. 4 unter 30,– Euro, so ist die Grundzahl in dem Maß zu erhöhen, dass ihre Multiplikation mit dem Promillesatz einschließlich des Beitrages an den Tiroler Tourismusförderungsfonds diesen Beitrag ergibt (Mindestbeitrag).“ „Die der Ermittlung des Beitrages zugrunde zu legenden Umsätze sind, soweit sie nicht
  auf einen vollen Betrag von zehn Euro enden, auf den nächst höheren Zehnerbetrag aufzurunden.“ Abs 8: Kleinunternehmer (Gesamtumsatz bis 55.000 Euro) zahlen in der Ortsklasse A in den Beitragsgruppen I bis III 54 Euro und IV bis VII 46 Euro, in der Ortsklasse B und im Gebiet des Tourismusverbandes Innsbruck 46 und 38 Euro, in der Ortsklasse C 38 und 30 Euro
  (einschließlich des Beitrages an den Fonds). § 36 Abs 2 (`LTI40049643`): „Sie sind auf einen Betrag von zehn Cent zu runden. Dabei sind Beträge unter fünf Cent abzurunden und Beträge ab fünf Cent aufzurunden.“ § 30 Abs 4 (`LTI40049640`): Bemessungszeitraum ist „das Kalenderjahr, das dem Haushaltsjahr des Tourismusverbandes entspricht“. § 43 Abs 4 (`LTI40049646`): Die Mitglieder haben an den Fonds „einen Beitrag in der Höhe von 1,2 v. T. der Grundzahl nach § 35 Abs. 2, der Mindestgrundzahl nach § 35 Abs. 6 oder der fiktiven Grundzahl, die dem Beitrag von Kleinunternehmern nach § 35 Abs. 8 entspricht, zu leisten“.
* **Vorarlberg, § 8 Abs 1 und 2, § 11 Abs 2 und 4, § 12 Abs 4 (`LVB40008927`, `LVB40008936`, `LVB40043722`):** „Die Höhe des Tourismusbeitrages ergibt sich aus der Vervielfachung der Bemessungsgrundlage mit dem Hebesatz.“ Die Bemessungsgrundlage beträgt für Abgabenschuldner der Abgabegruppe 1 90 v.H., 2 70, 3 50, 4 30, 5 15, 6 10, 7 5 v.H.
  „des abgabepflichtigen Umsatzes des zweitvorangegangenen Kalenderjahres“. § 11 Abs 2: Das veranschlagte Gesamtaufkommen darf nicht übersteigen: „a) der Anzahl der Gästenächtigungen in der Gemeinde, vervielfacht mit 50 v.H. des in diesem Zeitraum für die Gästetaxe gemäß § 16 Abs. 3 höchstzulässigen Betrages, b) 0,5 v.H. des Ertrages an
  gemeindeeigenen Steuern zuzüglich 0,5 v.H. der Ertragsanteile der Gemeinden an den gemeinschaftlichen Bundesabgaben und der von der Landesregierung nach einem festen Schlüssel verteilten Bedarfszuweisungen“; Abs 4: „statt mit 50 v.H. mit 130 v.H. des höchstzulässigen Betrages zu vervielfachen, wenn in der Gemeinde im zweitvorangegangenen Jahr auf je einen Einwohner mindestens
  80 Gästenächtigungen fielen.“ § 12 Abs 4: „Die Aufzeichnungen und die Entrichtung der Abgabe können unterbleiben, wenn der Abgabenbetrag 30 Euro nicht erreicht.“ Ortsklassen (§ 9 Abs 2): A ab 100, B ab 40 Gästenächtigungen je Einwohner im zweitvorangegangenen Jahr, sonst C.
* **Burgenland, § 25 Abs 1 und 2, § 24 Abs 1 (`LBG40029034`, `LBG40029033`):** „Unternehmen der Beitragsgruppe A: 1,5‰ der Bemessungsgrundlage, 2. Unternehmen der Beitragsgruppe B: 1,25‰ der Bemessungsgrundlage, höchstens jedoch 800 Euro, 3. Unternehmen der Beitragsgruppe C: 1‰ der Bemessungsgrundlage, höchstens jedoch 400 Euro, 4. Unternehmen der
  Beitragsgruppe D: 0,75‰ der Bemessungsgrundlage, höchstens jedoch 200 000 Euro.“ „Die Unternehmer der in der Verordnung der Landesregierung festgelegten Beitragsgruppe A, B und C haben in der Ortsklasse I 100%, in der Ortsklasse II 80%, in der Ortsklasse III 70% und in der Ortsklasse IV 50% des jeweiligen Promillesatzes zu entrichten, wobei für die Ortsklassen II, III und IV
  die jeweiligen Prozentsätze auch für die im ersten Satz angeführten Höchstbeiträge gelten. Ergibt sich nach dieser Berechnung eine Beitragsleistung von weniger als 20 Euro, so ist von einer Vorschreibung abzusehen.“ „Werden mehrere Beschäftigungen ausgeübt, welche in verschiedene Beitragsgruppen des Anhanges fallen, so sind die Tourismusförderungsbeiträge für jede dieser Tätigkeiten
  getrennt nach der jeweiligen Beitragsgruppe und dem jeweiligen Anteil am Gesamtumsatz, den der Beitragspflichtige bekannt zu geben hat, zu berechnen und in einem Gesamtbetrag zu entrichten.“ Die Privatzimmervermieter zahlen ein Pauschale von 200, 150, 125 und 100 Euro je Jahr in den Ortsklassen I bis IV (§ 25 Abs 3); die Ferienwohnungen 150 Euro (bis 100 Quadratmeter bebaute Fläche) oder
  350 Euro, in den Ortsklassen III und IV „ein Abschlag von 25 %“ (§ 22 Abs 3, `LBG40029031`). § 24 Abs 1: Bemessungsgrundlage ist „die Summe der im zweitvorangegangenen Veranlagungsjahr erzielten steuerbaren Umsätze“.
* **Oberösterreich, § 43 Abs 1 bis 3 (`LOO40024543`) und § 39 Abs 3 (`LOO40019288`):** Prozentsätze des beitragspflichtigen Umsatzes in den Ortsklassen A, B, C und St (Statutarstadt) für die Beitragsgruppen 1 bis 7 (zum Beispiel Ortsklasse A: 0,50, 0,35, 0,20, 0,15, 0,10, 0,05 und 0,00). „Die Höchstbemessungsgrundlage je Unternehmerin bzw. Unternehmer und
  Tourismusgemeinde beträgt 4.280.000 Euro des beitragspflichtigen Umsatzes. Im Fall des § 39 Abs. 3 hat die Berechnung der Tourismusbeiträge vom höchsten zum niedrigsten anzuwendenden Prozentsatz soweit zu erfolgen, bis die verrechneten Umsätze in Summe die Höchstbemessungsgrundlage erreichen.“ „Der Mindestbeitrag ist zu entrichten, wenn der aus dem Umsatz der Unternehmerin bzw. des Unternehmers errechnete
  Tourismusbeitrag unter dem jeweiligen Mindestbeitrag bleibt. Im Fall des § 39 Abs. 3 kommt ein Mindestbeitrag nur dann zur Anwendung, wenn die Summe der je Beitragsgruppe gemäß Abs. 1 ermittelten Tourismusbeiträge unter dem höchsten Mindestbeitrag der angewendeten Beitragsgruppen liegt.“ § 39 Abs 3: „so ist der Tourismusbeitrag nach Beitragsgruppen getrennt zu berechnen, jedoch in einem Gesamtbetrag zu entrichten.“
  § 43 Abs 4: Die Höchstbemessungsgrundlage und die Mindestbeiträge ändern sich mit 1. Jänner jedes Kalenderjahres nach dem Verbraucherpreisindex 2010, „soweit sich die Indexzahl um mehr als fünf Prozentpunkte geändert hat“; die Änderung „wird nur dann wirksam, wenn der geänderte Betrag von der Landesregierung vor dem Stichtag 1. Jänner im Landesgesetzblatt für Oberösterreich kundgemacht wurde“.
  **Kundmachung LGBl. Nr. 100/2026 (15. Dezember 2026):** *Die Höchstbemessungsgrundlage gemäß § 43 Abs. 2 Oö. Tourismusgesetz 2018 beträgt ab dem 1. Jänner 2027 4.680.000 Euro.* Die Mindestbeiträge ab demselben Tag (Beitragsgruppen 1 bis 7): Ortsklasse A 75,50, 56,00, 37,50 (Gruppen 3 bis 6), 0; B 56,00, 37,50 (Gruppen 2 bis 5), 0; C und Statutarstadt 37,50 (Gruppen 1 bis 5), 0.
* **Kärnten, K-TAG § 6 Abs 1 bis 3 (`LKT40020064`):** „Die Höhe der Abgabe beträgt für den Abgabepflichtigen in Gemeinden mit Nächtigungen je Einwohner: der Abgabegruppe: bis zu 40 von 40 bis 80 über 80 A 3,58 ‰ 3,78 ‰ 3,98 ‰ B 2,18 ‰ 2,30 ‰ 2,41 ‰ …“ „ihres im Land Kärnten im zweitvorangegangenen Jahr erzielten abgabepflichtigen Umsatzes, mindestens jedoch 16,35 Euro.“
  „Die Landeshauptstadt Klagenfurt am Wörthersee und die Stadt Villach gelten abweichend von Abs. 1 unabhängig von ihren Nächtigungszahlen als Gemeinden mit von 40 bis 80 Nächtigungen je Einwohner.“
* **Salzburg, § 39 Abs 1 und 2 (`LSB40019118`, ab 2027 `LSB40032041`):** „Die Höhe des vom Pflichtmitglied an den Tourismusverband zu leistenden Verbandsbeitrags beträgt unter Berücksichtigung der für das Pflichtmitglied zutreffenden Beitragsgruppe den nachstehenden Promillesatz des beitragspflichtigen Umsatzes (§§ 35 bis 38): Beitragsgruppe Promillesatz 1 3,6 2 3 3 1,8 4 1,2 5 0,9 6 0,6 7 0,3“.
  Fassung 2026: „Der Mindestbetrag beträgt 25 €.“ und (Abs 3 letzter Satz) „Die Änderung des Promillesatzes wirkt auch für den Mindestbeitrag gemäß Abs 2.“ Ab 1. Jänner 2027 (dieser Satz steht dann nicht mehr im Gesetz): „Der Schwellenwert beträgt 50 €.“ Die Vollversammlung kann „eine Erhöhung des Promillesatzes bis zur vierfachen Höhe“ beschließen (Abs 3). § 2 Abs 2 ab 2027: „Keine Unternehmer im Sinn dieses Gesetzes sind Personen (Abs. 1) deren Umsätze zur Gänze gemäß § 35 von der Beitragspflicht ausgenommen sind bzw bei denen der Schwellenwert von 50 € (§ 39 Abs 2) im jeweiligen Beitragsjahr nicht erreicht wurde.“ (davor endet der Satz nach „ausgenommen sind“).
* **Steiermark, § 34 Abs 1 und 2 (`LST40027844`) und Verordnung § 1 (`LST40035448`):** „Die Höhe des Interessentenbeitrages ergibt sich unter Berücksichtigung der für den Tourismusinteressenten zutreffenden Beitragsgruppe, Umsatzstufe und der Ortsklasse, in der jene Tourismusgemeinde eingestuft ist, in der die Beitragspflicht des Tourismusinteressenten (§ 28 Abs. 1) besteht, aus nachstehender Interessentenbeitragstabelle“ (Ortsklassen A, B, C; Beitragsgruppen 1 bis 7; 15 Umsatzstufen).
  „Die Landesregierung hat die Interessentenbeiträge gemäß Abs. 1 entsprechend dem von der Bundesanstalt Statistik Österreich kundgemachten Verbraucherpreisindex 1986 … durch Verordnung zu ändern. Dies hat erst zu erfolgen, wenn das Ausmaß der Änderung 10 % gegenüber den bisher maßgebenden Beiträgen beträgt.“ Die Verordnung (Tourismusinteressentenbeitrags-Verordnung 2026, in Kraft seit 1. Jänner 2026): „Die Höhe des Interessentenbeitrages wird wie folgt festgesetzt“.
* **Niederösterreich, § 27 Abs 1 und § 28 Abs 1 (`LNO40083521`, `LNO40083522`):** § 27 trägt die Überschrift „Übergangsbestimmung, Abschaffung Interessentenbeitrag“: „Für das Kalenderjahr 2023 ist entgegen § 13 Abs. 4 NÖ Tourismusgesetz 2010, LGBl. 7400 in der Fassung LGBl. Nr. 27/2022, kein Interessentenbeitrag zu entrichten.“ „Dieses Gesetz tritt am 1. Jänner 2024 in Kraft. Mit dem Inkrafttreten dieses Gesetzes tritt das NÖ Tourismusgesetz 2010, LGBl. 7400, außer Kraft.“
* **Wien, § 10 (`LWI40014671`):** „Die Kosten des Verbandes sind durch eigene Einnahmen, Subventionen oder Spenden und aus den Einzahlungen der Ortstaxe zu decken.“

## Rechtsprechung

* VwGH 23. 10. 2025, Ro 2025/13/0004 (Tiroler Tourismusgesetz 2006, Beitragspflichtiger Umsatz): Rechtssatz: »Mit den Bestimmungen der § 31 Abs. 1 lit. b und c TTG 2006 sollen Umsätze, die außerhalb Tirols erbracht werden, von der Beitragspflicht ausgenommen werden.« Das Modell nimmt als Umsatz den beitragspflichtigen Umsatz als Eingabe (keine Ermittlung nach § 31).
* Weitere Entscheidungen zu Pflichtbeiträgen (VwGH, 1999 bis 2018, Fremdenverkehrsabgaben nach älteren Gesetzen) wurden nicht gelesen; **kein Praxisfall** (keine gefestigte Rechtsprechung mit Zahlen zur geltenden Fassung gefunden).

## Spannungen

* **Salzburg 2027: „Schwellenwert“ statt „Mindestbetrag“: Lesart.** Das Gesetz sagt ab 1. 1. 2027 „Der Schwellenwert beträgt 50 €“ und nimmt in § 2 Abs 2 Personen aus, bei denen „der Schwellenwert von 50 € … im jeweiligen Beitragsjahr nicht erreicht wurde“. Was erreicht sein muss (der berechnete Beitrag oder der Umsatz), steht nicht im Wortlaut.
  Das Modell führt beide Lesarten (`SbgLesart`): Lesart 1 (`keinBeitragUnterSchwelle`): Wer mit dem berechneten Beitrag unter 50 Euro bleibt, ist kein Unternehmer im Sinn des Gesetzes und zahlt nichts; Lesart 2 (`schwelleAlsMindest`): Der Schwellenwert ist der neue Mindestbetrag (50 statt 25 Euro). Welche zutrifft, ist nicht belegt.
* **Salzburg 2026: Der Mindestbetrag wirkt mit dem erhöhten Promillesatz mit: Lesart.** § 39 Abs 3 letzter Satz (Fassung 2026) sagt: „Die Änderung des Promillesatzes wirkt auch für den Mindestbeitrag gemäß Abs 2.“ Das Modell liest: Bei einem Faktor der Vollversammlung von 4 beträgt der Mindestbetrag 4 mal 25 Euro (`sbgBeitrag`); ob der Mindestbetrag im selben Verhältnis wächst, sagt der Satz nicht ausdrücklich.
  Der Satz steht in der Fassung ab 1. 1. 2027 nicht mehr im Gesetz; dort wird der Schwellenwert nicht mit dem Faktor vervielfacht.
* **Tirol: Mindestbeitrag von 30 Euro „einschließlich des Beitrages an den Tiroler Tourismusförderungsfonds“.** Der Fondsbeitrag beträgt nach § 43 Abs 4 1,2 v. T. der Grundzahl (der Mindestgrundzahl, der fiktiven Grundzahl der Kleinunternehmer). Das Modell liest den Mindestbeitrag so: Liegt der Beitrag zusammen mit dem Fondsbeitrag unter 30 Euro, ist die Grundzahl so zu erhöhen, dass Verbandsbeitrag und Fondsbeitrag zusammen 30 Euro ergeben; der Verbandsbeitrag ist dann 30 Euro mal p/(p+1,2) (p der Promillesatz), der Fondsbeitrag 30 Euro mal 1,2/(p+1,2) (`tirolBeitrag`, `tirolFonds`).
  Bei den Kleinunternehmern ist der Fondsbeitrag im Betrag der Tabelle enthalten (§ 35 Abs 8); die Aufteilung nach der „fiktiven Grundzahl“ ist Lesart (`tirolFonds`). Ob beide Beträge einzeln auf zehn Cent gerundet werden (§ 43 Abs 5 verweist sinngemäß auf § 36), steht nicht im Wortlaut (Lesart: einzeln).
* **Kärnten, K-TAG § 6 Abs 3:** Die Anzahl der Nächtigungen ist „nach der dem Land im vorangegangenen Kalenderjahr übermittelten Nächtigungstaxe nach dem Kärntner Orts- und Nächtigungstaxengesetz zu ermitteln“; das Kärntner Aufenthaltsabgabegesetz (K-AAG) erhebt seit seinem Inkrafttreten die Aufenthaltsabgabe. Das K-AAG ist am 1. November 2026 in Kraft getreten und hat das K-ONTG außer Kraft gesetzt (§ 14 Abs 1 und 4 K-AAG, siehe `TourismusAbg.Naechtigungsabgabe`); § 6 Abs 3 K-TAG nennt das K-ONTG im RIS-Stand vom 7. Dezember 2026 trotzdem weiter (Verweis auf ein aufgehobenes Gesetz). Das Modell bezieht das Verhältnis aus den Nächtigungszahlen als Eingabe (`ktagBeitrag`) und entscheidet das nicht.
* **Kärnten: Grenzfälle der Spalten „bis zu 40“, „von 40 bis 80“, „über 80“:** Die Zugehörigkeit von genau 40 und genau 80 Nächtigungen je Einwohner ist nicht ausdrücklich geregelt. Lesart: bis einschließlich 40 die erste, bis einschließlich 80 die zweite Spalte (`ktagSpalte`).

## Befunde

* **Wien und Niederösterreich kennen keinen Pflichtbeitrag der Unternehmen** (`kein_pflichtbeitrag`): Niederösterreich hat den Interessentenbeitrag mit dem NÖ Tourismusgesetz 2023 abgeschafft (Inkrafttreten 1. Jänner 2024), in Wien finanziert die Ortstaxe den Verband. In den übrigen sieben Ländern bemessen sich die Beiträge nach dem Umsatz und der Beitragsgruppe (`rahmen`).
* **Das Umsatzjahr ist in sechs Ländern das zweitvorangegangene Jahr, nur in Tirol das Jahr des Haushaltsjahrs (`rahmen`, `umsatzjahr_abstand`).**
* **Oberösterreich: Die Höchstbemessungsgrundlage von 4,28 Millionen Euro gilt für den Gesamtumsatz aller Beitragsgruppen zusammen, nicht je Gruppe (`ooe_hoechstbemessung_gesamt`):** bei mehreren Beitragsgruppen wird vom höchsten zum niedrigsten Prozentsatz gerechnet, bis die Umsätze die Höchstbemessungsgrundlage erreichen. Eine Rechnung mit der Obergrenze je Gruppe ergäbe mehr. Ab dem Beitragsjahr 2027 sind es 4,68 Millionen Euro, und die Mindestbeiträge sind höher (`ooe_beitragsjahr_grenze`).
* **Burgenland: Die Staffelung nach Ortsklassen gilt nur für die Beitragsgruppen A, B und C; Gruppe D zahlt in allen Ortsklassen 0,75 Promille (`bgld_gruppe_d_ohne_ortsklasse`).** Die Höchstbeträge (800 und 400 Euro) werden mit dem Ortsklassensatz verkleinert; Gruppe A hat keine Höchstgrenze.
* **Steiermark: Die Interessentenbeiträge nach der Verordnung 2026 sind etwa doppelt so hoch wie die Grundbeträge im Gesetz (Mindestbeitrag der Gruppe 7 in Ortsklasse A: 31,98 Euro im Gesetz, 59 Euro in der Verordnung; `stmk_verordnung_ueber_gesetz`).**
* **Kärnten: Der Mindestbetrag von 16,35 Euro gilt unabhängig von der Beitragsgruppe (`ktag_mindestens`).**

**Annahmen:** (1) Beträge in Cent; Hundertsätze und Promillesätze sind ganzzahlige Verhältnisse; Promilleberechnungen werden auf ganze Cent abgerundet, wo der Wortlaut keine Rundung vorschreibt (Burgenland, Kärnten, Oberösterreich, Salzburg, Vorarlberg); Tirol rundet nach dem Wortlaut auf zehn Cent und den Umsatz auf zehn Euro auf.
(2) Die Beitragsgruppe und die Ortsklasse sind Eingaben (die Verordnungen sind nicht gelesen). (3) Der beitragspflichtige Umsatz ist Eingabe (die Ermittlung nach den Umsatzsteuerbestimmungen ist nicht modelliert). (4) Burgenland, mehrere Beitragsgruppen: Der Höchstbetrag gilt je Beitragsgruppe, weil Abs 2 die getrennte Berechnung je Gruppe anordnet (Lesart); die Grenze von 20 Euro prüft das Modell am Gesamtbetrag (Lesart, der Wortlaut sagt „nach dieser Berechnung“).
(5) Der **Grundbetrag** ist der Gesetzestext; der **geltende Wert** nach Verordnung oder Kundmachung wurde nur für die Steiermark (Verordnung 2026) und für Oberösterreich ab 2027 (LGBl. Nr. 100/2026) gelesen. `ooeBeitrag` rechnet mit den Beträgen im Gesetz (Beitragsjahr 2026), `ooeBeitragJahr` mit denen des Beitragsjahres (dass „ab dem 1. Jänner 2027“ das Beitragsjahr 2027 meint, ist Lesart; für 2028 und später `none`, weil § 43 Abs 4 eine neue Kundmachung erlaubt, und vor 2026 `none`, weil frühere Kundmachungen nicht gelesen sind). Die Fassungen sind: Tirol, Burgenland, Kärnten, Vorarlberg, Steiermark: 2026 und 2027 gleich; Oberösterreich ändert die Beträge ab 2027; Salzburg ändert sich ab 1. 1. 2027 (`sbgBeitrag`).

## Novellen

Tirol, LGBl. Nr. 107/2026 (Art 9, in Kraft ab 1. Jänner 2027) ändert beim Tiroler Tourismusgesetz 2006 die §§ 43 Abs 2 und 3, 45a
und 46 (Tourismusförderungsfonds). Der Fondsbeitrag nach § 43 Abs 4, den das Modell rechnet, bleibt unverändert.

## Nicht modelliert

* Die Zuordnung der Berufe zu den Beitragsgruppen (Beitragsgruppenordnungen, Anlage des K-TAG, Anhang des Burgenländischen Gesetzes), die Ortsklassen der Gemeinden und Tourismusverbände, die Erhöhung und Senkung der Interessentenbeiträge durch die Vollversammlung (Steiermark § 34 Abs 3 und 4), die Anfangsjahre und die Beendigung der Tätigkeit, die Pauschalierung, die Zweigstellen und die Aufteilung des Umsatzes auf Gemeinden,
  die Sonderfälle des Umsatzes (Banken, Versicherungen, Reisebüros), die Befreiungen der Kleinunternehmer außerhalb der gelesenen Tabellen, die Vorschreibung, Fälligkeit und Einhebung.
* Die Höchstgrenzen der Salzburger Promillesätze der Vollversammlung (vierfach) sind als Faktor 1 bis 4 zugelassen, die Beschlüsse selbst nicht gelesen.
* Oberösterreich: Nach § 43 Abs 5 kann die Vollversammlung die Prozentsätze (allenfalls einschließlich der Mindestbeiträge) für ein oder mehrere Kalenderjahre bis zur dreifachen Höhe anheben (nicht gelesen, nicht modelliert; das Modell rechnet mit den Sätzen des Gesetzes).
* Die Pflichtbeiträge der Kammern (Wirtschaftskammer, Landwirtschaftskammer) stehen in anderen Modulen (`WKG.Kammerumlage`, `LWKammer.Umlage.Land`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Tourismusbeiträge und Pflichtbeiträge der Unternehmen (Rahmen und gelesene Sätze): Tiroler TourismusG 2006 §§ 30 bis 36 (Grundzahl, Promillesatz, Mindestbeitrag, Kleinunternehmer, Rundung), Vbg. TourismusG §§ 6 bis 12 (Bemessungsgrundlage, Hebesatz, Obergrenze des Aufkommens), Bgld. TourismusG 2021 §§ 22 bis 25 (Beitragsgruppen A bis D, Ortsklassen, Höchstbeträge, Grenze 20 Euro), Oö. TourismusG 2018 §§ 36 bis 43 (Höchstbemessungsgrundlage über alle Gruppen, Mindestbeiträge), K-TAG (Promillesätze, Mindestbetrag 16,35 Euro), Sbg. TourismusG 2003 § 39 (Schwellenwert ab 2027, zwei Lesarten), Stmk. TourismusG 1992 § 34 mit StTIB-VO 2026 (Tabellen der Ortsklassen A, B, C); NÖ (abgeschafft) und Wien (kein Pflichtbeitrag gefunden); VwGH Ro 2025/13/0004 | `kein_pflichtbeitrag`, `ooe_hoechstbemessung_gesamt`, `bgld_gruppe_d_ohne_ortsklasse`, `bgld_hoechst_ortsklasse`, `tirol_mindestbeitrag`, `tirol_kleinunternehmer`, `vbg_aufkommen_grenze`, `ktag_mindestens`, `sbg_schwellenwert_lesarten_2027`, `stmk_verordnung_ueber_gesetz`, `stmk_tabellen_monoton`

namespace AustrianLawLean.TourismusAbg.Tourismusbeitrag

open Naechtigungsabgabe (Land)

/-- Der Rahmen des Pflichtbeitrags der Unternehmen in einem Land. -/
structure Rahmen where
  /-- Name der Abgabe nach dem Gesetz des Landes. -/
  name : String
  /-- Der Beitrag fließt dem Tourismusverband (Tirol, Salzburg, Steiermark über die Gemeinde, Oberösterreich), der Gemeinde (Burgenland, Vorarlberg, Steiermark) oder dem Land (Kärnten). -/
  empfaenger : String
  /-- Abstand in Jahren zwischen dem Beitragsjahr und dem Umsatzjahr (Tirol 0: Kalenderjahr des Haushaltsjahrs; sonst 2: zweitvorangegangenes Jahr). -/
  umsatzjahrAbstand : Nat
  /-- Zahl der Beitragsgruppen. -/
  gruppen : Nat
  /-- Das Gesetz nennt einen Mindestbeitrag oder Mindestbetrag. -/
  mindestbeitrag : Bool
  /-- Das Gesetz nennt eine Höchstgrenze des Beitrags oder der Bemessungsgrundlage. -/
  hoechstgrenze : Bool

/-- Der gelesene Rahmen je Land; `none`: kein Pflichtbeitrag der Unternehmen im gelesenen Gesetz (Niederösterreich: abgeschafft; Wien: nicht gefunden, der Verband wird aus der Ortstaxe finanziert). -/
def rahmen : Land → Option Rahmen
  | .burgenland => some ⟨"Tourismusförderungsbeitrag", "Gemeinde (Burgenland Tourismus GmbH nach § 21 für die Ortstaxe, hier nicht gelesen)", 2, 4, false, true⟩
  | .kaernten => some ⟨"Tourismusabgabe", "Land Kärnten", 2, 7, true, false⟩
  | .niederoesterreich => none
  | .oberoesterreich => some ⟨"Tourismusbeitrag", "Tourismusgemeinde (Einhebung durch die Landesregierung als Tourismusbeitragsstelle)", 2, 7, true, true⟩
  | .salzburg => some ⟨"Verbandsbeitrag", "Tourismusverband", 2, 7, true, false⟩
  | .steiermark => some ⟨"Interessentenbeitrag", "Tourismusverband über die Gemeinde", 2, 7, true, true⟩
  | .tirol => some ⟨"Pflichtbeitrag", "Tourismusverband (Einhebung durch die Landesregierung)", 0, 7, true, false⟩
  | .vorarlberg => some ⟨"Tourismusbeitrag", "Gemeinde", 2, 7, false, false⟩
  | .wien => none

/-! ## Tirol -/

/-- Die Ortsklasse in Tirol (der Tourismusverband Innsbruck und seine Feriendörfer steht außerhalb der Ortsklassen A bis C). -/
inductive TirolOrtsklasse where
  /-- Ortsklasse A. -/
  | a
  /-- Ortsklasse B. -/
  | b
  /-- Ortsklasse C. -/
  | c
  /-- Tourismusverband Innsbruck und seine Feriendörfer. -/
  | innsbruck
  deriving DecidableEq, Repr

/-- Der Prozentsatz der Grundzahl in Zehntel von Hundert (1000 sind 100 v. H.): Beitragsgruppe I 100, II 80, III 50, IV 35, V 15, VI 7,5, VII 2,5 v. H. (`0` außerhalb der Gruppen 1 bis 7). -/
def tirolProzent : Nat → Nat
  | 1 => 1000
  | 2 => 800
  | 3 => 500
  | 4 => 350
  | 5 => 150
  | 6 => 75
  | 7 => 25
  | _ => 0

/-- Der Beitrag der Kleinunternehmer (Gesamtumsatz bis 55.000 Euro) in Cent einschließlich des Beitrags an den Fonds (§ 35 Abs 8). -/
def tirolKlein (ok : TirolOrtsklasse) (gruppe : Nat) : Nat :=
  match ok with
  | .a => if gruppe ≤ 3 then 5400 else 4600
  | .b | .innsbruck => if gruppe ≤ 3 then 4600 else 3800
  | .c => if gruppe ≤ 3 then 3800 else 3000

/-- Den Umsatz in Cent auf den nächsten Zehnerbetrag in Euro (1000 Cent) aufrunden (§ 35 Abs 7). -/
def aufZehnEuro (umsatzCent : Nat) : Nat := (umsatzCent + 999) / 1000 * 1000

/-- Auf zehn Cent runden: Beträge unter fünf Cent ab, ab fünf Cent auf (§ 36 Abs 2). -/
def aufZehnCent (cent : Nat) : Nat := (cent + 5) / 10 * 10

/-- Die Grundzahl in Cent (Umsatz auf zehn Euro aufgerundet mal Prozentsatz der Beitragsgruppe). -/
def tirolGrundzahl (gruppe umsatzCent : Nat) : Nat := aufZehnEuro umsatzCent * tirolProzent gruppe / 1000

/-- Der Beitragssatz ist zulässig: Promillesatz in Zehntelpromille zwischen 60 und 158, Beitragsgruppe 1 bis 7. -/
def tirolZulaessig (gruppe promilleZehntel : Nat) : Bool :=
  !(promilleZehntel < 60 || 158 < promilleZehntel || gruppe < 1 || 7 < gruppe)

/-- Der Pflichtbeitrag an den Tourismusverband in Tirol in Cent (Beitragsgruppe 1 bis 7, Promillesatz in Zehntelpromille zwischen 60 und 158); `none` bei einem unzulässigen Promillesatz oder einer Gruppe außerhalb 1 bis 7.
    Kleinunternehmer (Gesamtumsatz bis 55.000 Euro) zahlen den Betrag der Tabelle (**einschließlich** des Fondsbeitrags, § 35 Abs 8); sonst Grundzahl mal Promillesatz auf zehn Cent gerundet. Liegt dieser Beitrag zusammen mit dem Fondsbeitrag (`tirolFonds`) unter 30 Euro,
    ist die Grundzahl so zu erhöhen, dass beide zusammen 30 Euro ergeben (Mindestbeitrag, § 35 Abs 6): der Verbandsbeitrag ist dann 30 Euro mal p/(p+1,2) (Lesart, siehe Spannungen). -/
def tirolBeitrag (ok : TirolOrtsklasse) (gruppe : Nat) (umsatzCent gesamtumsatzCent promilleZehntel : Nat) : Option Nat :=
  if !tirolZulaessig gruppe promilleZehntel then none
  else if gesamtumsatzCent ≤ 5500000 then some (tirolKlein ok gruppe)
  else
    let g := tirolGrundzahl gruppe umsatzCent
    if g * promilleZehntel / 10000 + g * 12 / 10000 < 3000 then some (aufZehnCent (3000 * promilleZehntel / (promilleZehntel + 12)))
    else some (aufZehnCent (g * promilleZehntel / 10000))

/-- Der Beitrag an den Tiroler Tourismusförderungsfonds in Cent (§ 43 Abs 4): 1,2 v. T. der Grundzahl, im Mindestbeitragsfall 30 Euro mal 1,2/(p+1,2) (die Differenz auf 30 Euro), bei Kleinunternehmern der Anteil 1,2/(p+1,2) am Betrag der Tabelle (Lesart der „fiktiven Grundzahl“);
    auf zehn Cent gerundet; `none` bei einem unzulässigen Promillesatz oder einer Gruppe außerhalb 1 bis 7. -/
def tirolFonds (ok : TirolOrtsklasse) (gruppe : Nat) (umsatzCent gesamtumsatzCent promilleZehntel : Nat) : Option Nat :=
  if !tirolZulaessig gruppe promilleZehntel then none
  else if gesamtumsatzCent ≤ 5500000 then some (aufZehnCent (tirolKlein ok gruppe * 12 / (promilleZehntel + 12)))
  else
    let g := tirolGrundzahl gruppe umsatzCent
    if g * promilleZehntel / 10000 + g * 12 / 10000 < 3000 then some (aufZehnCent (3000 * 12 / (promilleZehntel + 12)))
    else some (aufZehnCent (g * 12 / 10000))

/-! ## Vorarlberg -/

/-- Der Hundertsatz der Bemessungsgrundlage in Vorarlberg nach der Abgabegruppe: 90, 70, 50, 30, 15, 10 und 5 v. H. des Umsatzes (`0` außerhalb 1 bis 7). -/
def vbgProzent : Nat → Nat
  | 1 => 90
  | 2 => 70
  | 3 => 50
  | 4 => 30
  | 5 => 15
  | 6 => 10
  | 7 => 5
  | _ => 0

/-- Die Bemessungsgrundlage in Cent: Hundertsatz der Gruppe mal abgabepflichtiger Umsatz des zweitvorangegangenen Jahres. -/
def vbgBemessungsgrundlage (gruppe umsatzCent : Nat) : Nat := umsatzCent * vbgProzent gruppe / 100

/-- Der Tourismusbeitrag in Cent: Bemessungsgrundlage mal Hebesatz der Gemeinde (in Basispunkten, 1 Basispunkt ist ein Zehntausendstel; der Hebesatz ist Eingabe). -/
def vbgBeitrag (gruppe umsatzCent hebesatzBP : Nat) : Nat := vbgBemessungsgrundlage gruppe umsatzCent * hebesatzBP / 10000

/-- Die Entrichtung kann unterbleiben, wenn der Abgabenbetrag 30 Euro nicht erreicht (§ 12 Abs 4). -/
def vbgKannUnterbleiben (beitragCent : Nat) : Bool := beitragCent < 3000

/-- Die Obergrenze des veranschlagten Gesamtaufkommens einer Gemeinde in Cent (§ 11 Abs 2 und 4): Nächtigungen mal 50 v. H. (ab 80 Nächtigungen je Einwohner 130 v. H.) des höchstzulässigen Betrags der Gästetaxe, zuzüglich 0,5 v. H. der gemeindeeigenen Steuern und 0,5 v. H. der Ertragsanteile und Bedarfszuweisungen. -/
def vbgHoechstAufkommen (naechtigungen einwohner gaestetaxeHoechstCent steuernCent ertragsanteileCent : Nat) : Nat :=
  naechtigungen * gaestetaxeHoechstCent * (if 80 * einwohner ≤ naechtigungen then 130 else 50) / 100 + (steuernCent + ertragsanteileCent) / 200

/-- Die Ortsklasse in Vorarlberg nach den Gästenächtigungen je Einwohner im zweitvorangegangenen Jahr: A ab 100, B ab 40, sonst C (0, 1, 2 für A, B, C). -/
def vbgOrtsklasse (naechtigungen einwohner : Nat) : Nat :=
  if 100 * einwohner ≤ naechtigungen then 0 else if 40 * einwohner ≤ naechtigungen then 1 else 2

/-! ## Burgenland -/

/-- Die Beitragsgruppen des Tourismusförderungsbeitrags im Burgenland. -/
inductive BgldGruppe where
  /-- Gruppe A: 1,5 Promille. -/
  | a
  /-- Gruppe B: 1,25 Promille, höchstens 800 Euro. -/
  | b
  /-- Gruppe C: 1 Promille, höchstens 400 Euro. -/
  | c
  /-- Gruppe D: 0,75 Promille, höchstens 200.000 Euro. -/
  | d
  deriving DecidableEq, Repr

/-- Der Promillesatz in Hunderttausendsteln (1,5 Promille sind 150). -/
def bgldSatz : BgldGruppe → Nat
  | .a => 150
  | .b => 125
  | .c => 100
  | .d => 75

/-- Der Höchstbeitrag der Gruppe in Cent (`none` für Gruppe A). -/
def bgldHoechst : BgldGruppe → Option Nat
  | .a => none
  | .b => some 80000
  | .c => some 40000
  | .d => some 20000000

/-- Der Ortsklassensatz in Hundertteilen (Ortsklasse 1 bis 4: 100, 80, 70, 50); gilt für die Gruppen A, B und C, nicht für D (`0` außerhalb 1 bis 4). -/
def bgldOrtsklasseProzent : Nat → Nat
  | 1 => 100
  | 2 => 80
  | 3 => 70
  | 4 => 50
  | _ => 0

/-- Der Beitrag einer Beitragsgruppe in Cent vor der Grenze von 20 Euro: Umsatz mal Promillesatz mal Ortsklassensatz (nur A, B, C), begrenzt mit dem Höchstbeitrag, bei B und C ebenfalls mit dem Ortsklassensatz verkleinert. -/
def bgldBeitragGruppe (g : BgldGruppe) (ortsklasse umsatzCent : Nat) : Nat :=
  let pct := match g with
    | .d => 100
    | _ => bgldOrtsklasseProzent ortsklasse
  let roh := umsatzCent * bgldSatz g / 100000 * pct / 100
  match bgldHoechst g with
  | none => roh
  | some h => min roh (match g with | .d => h | _ => h * pct / 100)

/-- Der Beitrag bei mehreren Gruppen in Cent: Summe der getrennt berechneten Beträge; ergibt sich weniger als 20 Euro, wird nicht vorgeschrieben (null). -/
def bgldBeitrag (ortsklasse : Nat) (teile : List (BgldGruppe × Nat)) : Nat :=
  let s := (teile.map (fun t => bgldBeitragGruppe t.1 ortsklasse t.2)).foldl (· + ·) 0
  if s < 2000 then 0 else s

/-- Das Pauschale der Privatzimmervermieter in Cent je Jahr (Ortsklasse 1 bis 4: 200, 150, 125, 100 Euro; Grundbetrag, wertgesichert nach § 25 Abs 4; `0` außerhalb 1 bis 4). -/
def bgldPrivatzimmer : Nat → Nat
  | 1 => 20000
  | 2 => 15000
  | 3 => 12500
  | 4 => 10000
  | _ => 0

/-- Der Tourismusbeitrag für eine Ferienwohnung in Cent je Jahr: 150 Euro bis 100 Quadratmeter bebaute Fläche, sonst 350 Euro; in den Ortsklassen III und IV ein Abschlag von 25 % (§ 22 Abs 3, Grundbetrag). -/
def bgldFerienwohnung (ortsklasse qm : Nat) : Nat :=
  let b := if qm ≤ 100 then 15000 else 35000
  if ortsklasse ≥ 3 then b * 75 / 100 else b

/-! ## Oberösterreich -/

/-- Die Ortsklasse in Oberösterreich (A, B, C und Statutarstadt). -/
inductive OoeOrtsklasse where
  /-- Ortsklasse A. -/
  | a
  /-- Ortsklasse B. -/
  | b
  /-- Ortsklasse C. -/
  | c
  /-- Statutarstadt. -/
  | st
  deriving DecidableEq, Repr

/-- Der Prozentsatz des Umsatzes in Hunderttausendsteln (0,50 vH sind 500; 0,025 vH sind 25) nach Ortsklasse und Beitragsgruppe 1 bis 7 (`0` außerhalb). -/
def ooeSatz (ok : OoeOrtsklasse) (g : Nat) : Nat :=
  match ok, g with
  | .a, 1 => 500 | .a, 2 => 350 | .a, 3 => 200 | .a, 4 => 150 | .a, 5 => 100 | .a, 6 => 50 | .a, 7 => 0
  | .b, 1 => 450 | .b, 2 => 300 | .b, 3 => 150 | .b, 4 => 100 | .b, 5 => 50 | .b, 6 => 0 | .b, 7 => 0
  | .c, 1 => 400 | .c, 2 => 200 | .c, 3 => 100 | .c, 4 => 50 | .c, 5 => 25 | .c, 6 => 0 | .c, 7 => 0
  | .st, 1 => 400 | .st, 2 => 200 | .st, 3 => 100 | .st, 4 => 50 | .st, 5 => 25 | .st, 6 => 0 | .st, 7 => 0
  | _, _ => 0

/-- Der Mindestbeitrag in Cent nach Ortsklasse und Beitragsgruppe 1 bis 7 (Grundbetrag im Gesetz; `0` außerhalb und für Gruppen ohne Beitrag). -/
def ooeMindest (ok : OoeOrtsklasse) (g : Nat) : Nat :=
  match ok, g with
  | .a, 1 => 6900 | .a, 2 => 5100 | .a, 3 => 3450 | .a, 4 => 3450 | .a, 5 => 3450 | .a, 6 => 3450 | .a, 7 => 0
  | .b, 1 => 5100 | .b, 2 => 3450 | .b, 3 => 3450 | .b, 4 => 3450 | .b, 5 => 3450 | .b, 6 => 0 | .b, 7 => 0
  | .c, 1 => 3450 | .c, 2 => 3450 | .c, 3 => 3450 | .c, 4 => 3450 | .c, 5 => 3450 | .c, 6 => 0 | .c, 7 => 0
  | .st, 1 => 3450 | .st, 2 => 3450 | .st, 3 => 3450 | .st, 4 => 3450 | .st, 5 => 3450 | .st, 6 => 0 | .st, 7 => 0
  | _, _ => 0

/-- Die Höchstbemessungsgrundlage je Unternehmer und Tourismusgemeinde in Cent: 4.280.000 Euro (Grundbetrag im Gesetz; indexiert nach § 43 Abs 4, Kundmachung nicht gefunden). -/
def ooeHoechstbemessung : Nat := 428000000

/-- Ein Posten: (Satz, Umsatz, Mindestbeitrag). -/
abbrev OoePosten := Nat × Nat × Nat

/-- Einen Posten nach absteigendem Satz einfügen. -/
def ooeEinfuegen (p : OoePosten) : List OoePosten → List OoePosten
  | [] => [p]
  | q :: qs => if q.1 < p.1 then p :: q :: qs else q :: ooeEinfuegen p qs

/-- Die Posten nach absteigendem Satz ordnen (Einfügesortierung). -/
def ooeSortiere : List OoePosten → List OoePosten
  | [] => []
  | p :: ps => ooeEinfuegen p (ooeSortiere ps)

/-- Der Beitrag in Cent bei Umsätzen in mehreren Beitragsgruppen (Liste aus Beitragsgruppe und beitragspflichtigem Umsatz in Cent): Die Umsätze werden vom höchsten zum niedrigsten Satz bis zur Höchstbemessungsgrundlage von insgesamt 4.280.000 Euro berücksichtigt;
    der Mindestbeitrag gilt nur, wenn die Summe unter dem höchsten Mindestbeitrag der angewendeten Gruppen liegt. -/
def ooeBeitragMit (hoechst : Nat) (mindestbeitrag : OoeOrtsklasse → Nat → Nat) (ok : OoeOrtsklasse)
    (teile : List (Nat × Nat)) : Nat :=
  let posten := ooeSortiere (teile.map fun t => (ooeSatz ok t.1, t.2, mindestbeitrag ok t.1))
  let r := posten.foldl (fun (acc : Nat × Nat) p =>
    let nimm := min p.2.1 acc.1
    (acc.1 - nimm, acc.2 + nimm * p.1)) (hoechst, 0)
  let mindest := (posten.map (fun p => p.2.2)).foldl max 0
  max (r.2 / 100000) mindest

/-- Der Beitrag mit den Grundbeträgen des Gesetzes (§ 43 Abs 2 und 3): 4.280.000 Euro Höchstbemessungsgrundlage
(Beitragsjahr 2026). -/
def ooeBeitrag (ok : OoeOrtsklasse) (teile : List (Nat × Nat)) : Nat :=
  ooeBeitragMit ooeHoechstbemessung ooeMindest ok teile

/-- Die Mindestbeiträge in Cent ab 1. Jänner 2027 (Kundmachung LGBl. Nr. 100/2026, Z 2). -/
def ooeMindest2027 (ok : OoeOrtsklasse) (g : Nat) : Nat :=
  match ok, g with
  | .a, 1 => 7550 | .a, 2 => 5600 | .a, 3 => 3750 | .a, 4 => 3750 | .a, 5 => 3750 | .a, 6 => 3750 | .a, 7 => 0
  | .b, 1 => 5600 | .b, 2 => 3750 | .b, 3 => 3750 | .b, 4 => 3750 | .b, 5 => 3750 | .b, 6 => 0 | .b, 7 => 0
  | .c, 1 => 3750 | .c, 2 => 3750 | .c, 3 => 3750 | .c, 4 => 3750 | .c, 5 => 3750 | .c, 6 => 0 | .c, 7 => 0
  | .st, 1 => 3750 | .st, 2 => 3750 | .st, 3 => 3750 | .st, 4 => 3750 | .st, 5 => 3750 | .st, 6 => 0 | .st, 7 => 0
  | _, _ => 0

/-- Die Höchstbemessungsgrundlage in Cent ab 1. Jänner 2027: 4.680.000 Euro (Kundmachung LGBl. Nr. 100/2026, Z 1). -/
def ooeHoechstbemessung2027 : Nat := 468000000

/-- § 43 Abs 4: der Beitrag für das Beitragsjahr `jahr`. 2026 die Grundbeträge des Gesetzes, 2027 die der Kundmachung
LGBl. Nr. 100/2026; sonst `none`. Annahme: Im Tourismusverband läuft kein Beschluss nach § 43 Abs 5; sonst wird eine spätere
Anhebung erst mit dem Ende seiner Laufzeit wirksam (§ 43 Abs 4 letzter Satz, nicht modelliert). -/
def ooeBeitragJahr (jahr : Nat) (ok : OoeOrtsklasse) (teile : List (Nat × Nat)) : Option Nat :=
  if jahr = 2026 then some (ooeBeitrag ok teile)
  else if jahr = 2027 then some (ooeBeitragMit ooeHoechstbemessung2027 ooeMindest2027 ok teile)
  else none

/-! ## Kärnten -/

/-- Der Satz der Tourismusabgabe in Hunderttausendsteln des Umsatzes (3,58 Promille sind 358) nach Abgabegruppe 1 bis 7 (A bis G) und Spalte 0, 1, 2 (bis zu 40, von 40 bis 80, über 80 Nächtigungen je Einwohner); `0` außerhalb. -/
def ktagSatz (gruppe spalte : Nat) : Nat :=
  match gruppe, spalte with
  | 1, 0 => 358 | 1, 1 => 378 | 1, 2 => 398
  | 2, 0 => 218 | 2, 1 => 230 | 2, 2 => 241
  | 3, 0 => 115 | 3, 1 => 122 | 3, 2 => 128
  | 4, 0 => 71 | 4, 1 => 76 | 4, 2 => 79
  | 5, 0 => 58 | 5, 1 => 60 | 5, 2 => 64
  | 6, 0 => 38 | 6, 1 => 41 | 6, 2 => 43
  | 7, 0 => 29 | 7, 1 => 31 | 7, 2 => 32
  | _, _ => 0

/-- Die Spalte nach den Nächtigungen je Einwohner (Lesart der Grenzen: bis einschließlich 40 die erste, bis einschließlich 80 die zweite Spalte); Klagenfurt am Wörthersee und Villach immer die zweite (§ 6 Abs 2). -/
def ktagSpalte (statutarstadtKlVi : Bool) (naechtigungen einwohner : Nat) : Nat :=
  if statutarstadtKlVi then 1 else if naechtigungen ≤ 40 * einwohner then 0 else if naechtigungen ≤ 80 * einwohner then 1 else 2

/-- Die Tourismusabgabe in Kärnten in Cent: Satz mal Umsatz des zweitvorangegangenen Jahres, mindestens 16,35 Euro. -/
def ktagBeitrag (gruppe spalte umsatzCent : Nat) : Nat := max (umsatzCent * ktagSatz gruppe spalte / 100000) 1635

/-! ## Salzburg -/

/-- Zwei Lesarten des Schwellenwerts ab 1. 1. 2027 (siehe Spannungen). -/
inductive SbgLesart where
  /-- Wer unter dem Schwellenwert von 50 Euro bleibt, ist kein Unternehmer und zahlt nichts. -/
  | keinBeitragUnterSchwelle
  /-- Der Schwellenwert ist der neue Mindestbetrag (50 statt 25 Euro). -/
  | schwelleAlsMindest
  deriving DecidableEq, Repr

/-- Der Promillesatz in Zehntelpromille nach Beitragsgruppe 1 bis 7: 3,6; 3; 1,8; 1,2; 0,9; 0,6; 0,3 (`0` außerhalb). -/
def sbgSatz : Nat → Nat
  | 1 => 36
  | 2 => 30
  | 3 => 18
  | 4 => 12
  | 5 => 9
  | 6 => 6
  | 7 => 3
  | _ => 0

/-- Der Verbandsbeitrag in Salzburg in Cent für die Fassung `m` (Jahr mal 100 plus Monat): Promillesatz mal Faktor der Vollversammlung (1 bis 4) mal Umsatz; bis Ende 2026 mindestens 25 Euro, mit dem Faktor mal vervielfacht (§ 39 Abs 3 letzter Satz: „Die Änderung des Promillesatzes wirkt auch für den Mindestbeitrag“, Lesart: der Mindestbetrag wächst im selben Verhältnis), ab 2027 mit dem Schwellenwert von 50 Euro nach der gewählten Lesart (der Satz über den Mindestbeitrag steht dann nicht mehr im Gesetz). `none` bei einem Faktor außerhalb 1 bis 4. -/
def sbgBeitrag (m : Nat) (lesart : SbgLesart) (gruppe : Nat) (umsatzCent faktor : Nat) : Option Nat :=
  if faktor < 1 ∨ 4 < faktor then none
  else
    let roh := umsatzCent * (sbgSatz gruppe * faktor) / 10000
    if m < 202701 then some (max roh (2500 * faktor))
    else
      match lesart with
      | .keinBeitragUnterSchwelle => some (if roh < 5000 then 0 else roh)
      | .schwelleAlsMindest => some (max roh 5000)

/-! ## Steiermark -/

/-- Interessentenbeitragstabelle der Ortsklasse A nach der Verordnung (Euro; Zeilen von der höchsten zur niedrigsten Umsatzstufe: untere Grenze der Umsatzstufe in Euro, Beitrag der Beitragsgruppen 1 bis 7; die letzte Zeile ist der Mindestbeitrag unter 36.337 Euro Umsatz). -/
def stmkTabelleA : List (Nat × List Nat) := [
  (3633642, [28232, 25408, 14114, 7841, 5642, 2819, 1406]),
  (2906913, [22584, 20231, 11291, 6270, 4199, 2254, 1125]),
  (2180185, [16936, 15244, 8466, 4703, 3385, 1689, 843]),
  (1962167, [15244, 13718, 7619, 4231, 3043, 1521, 758]),
  (1744148, [13549, 12193, 6773, 3763, 2707, 1352, 674]),
  (1526130, [11856, 10669, 5927, 3291, 2368, 1181, 589]),
  (1308111, [10160, 9145, 5079, 2819, 2028, 1013, 503]),
  (1090093, [8466, 7619, 4231, 2348, 1689, 843, 420]),
  (872074, [6773, 6095, 3385, 1879, 1352, 674, 335]),
  (654056, [5079, 4571, 2537, 1406, 1013, 503, 250]),
  (436037, [3385, 3043, 1689, 937, 674, 335, 166]),
  (218019, [1689, 1521, 843, 467, 335, 166, 80]),
  (72673, [562, 503, 279, 152, 108, 106, 76]),
  (36337, [309, 279, 152, 129, 99, 90, 66]),
  (0, [152, 135, 121, 106, 90, 76, 59])]

/-- Interessentenbeitragstabelle der Ortsklasse B nach der Verordnung (Euro; Zeilen von der höchsten zur niedrigsten Umsatzstufe: untere Grenze der Umsatzstufe in Euro, Beitrag der Beitragsgruppen 1 bis 7; die letzte Zeile ist der Mindestbeitrag unter 36.337 Euro Umsatz). -/
def stmkTabelleB : List (Nat × List Nat) := [
  (3633642, [21173, 19054, 10584, 5880, 4231, 2113, 1017]),
  (2906913, [16936, 15244, 8466, 4703, 3385, 1689, 810]),
  (2180185, [12703, 11432, 6348, 3525, 2537, 1266, 632]),
  (1962167, [11432, 10288, 5715, 3173, 2283, 1138, 567]),
  (1744148, [10160, 9145, 5079, 2819, 2028, 1013, 503]),
  (1526130, [8890, 8002, 4444, 2466, 1775, 887, 440]),
  (1308111, [7619, 6858, 3808, 2113, 1521, 758, 376]),
  (1090093, [6348, 5715, 3173, 1761, 1266, 632, 316]),
  (872074, [5079, 4571, 2537, 1406, 1013, 503, 250]),
  (654056, [3808, 3427, 1902, 1055, 758, 376, 187]),
  (436037, [2537, 2283, 1266, 703, 503, 250, 122]),
  (218019, [1266, 1138, 632, 348, 250, 122, 76]),
  (72673, [420, 376, 207, 112, 80, 78, 66]),
  (36337, [231, 207, 112, 97, 76, 66, 63]),
  (0, [112, 103, 90, 78, 66, 59, 59])]

/-- Interessentenbeitragstabelle der Ortsklasse C (und Stadt Graz) nach der Verordnung (Euro; Zeilen von der höchsten zur niedrigsten Umsatzstufe: untere Grenze der Umsatzstufe in Euro, Beitrag der Beitragsgruppen 1 bis 7; die letzte Zeile ist der Mindestbeitrag unter 36.337 Euro Umsatz). -/
def stmkTabelleC : List (Nat × List Nat) := [
  (3633642, [14114, 12703, 7056, 3920, 2819, 1406, 703]),
  (2906913, [11291, 10160, 5642, 3133, 2254, 1125, 562]),
  (2180185, [8466, 7619, 4231, 2348, 1689, 843, 420]),
  (1962167, [7619, 6858, 3808, 2113, 1521, 758, 376]),
  (1744148, [6773, 6095, 3385, 1879, 1352, 674, 335]),
  (1526130, [5927, 5331, 2960, 1643, 1181, 589, 292]),
  (1308111, [5079, 4571, 2537, 1406, 1013, 503, 250]),
  (1090093, [4231, 3808, 2113, 1171, 843, 420, 207]),
  (872074, [3385, 3043, 1689, 937, 674, 335, 166]),
  (654056, [2537, 2283, 1266, 703, 503, 250, 122]),
  (436037, [1689, 1521, 843, 467, 335, 166, 80]),
  (218019, [843, 758, 420, 231, 166, 80, 66]),
  (72673, [279, 250, 135, 76, 71, 66, 60]),
  (36337, [152, 135, 76, 66, 66, 60, 59]),
  (0, [76, 66, 59, 59, 59, 59, 59])]

/-- Die Ortsklasse der Steiermark (C gilt auch für die Stadt Graz). -/
inductive StmkOrtsklasse where
  /-- Ortsklasse A. -/
  | a
  /-- Ortsklasse B. -/
  | b
  /-- Ortsklasse C und Stadt Graz. -/
  | c
  deriving DecidableEq, Repr

/-- Die Tabelle der Verordnung für die Ortsklasse. -/
def stmkTabelle : StmkOrtsklasse → List (Nat × List Nat)
  | .a => stmkTabelleA
  | .b => stmkTabelleB
  | .c => stmkTabelleC

/-- Der Interessentenbeitrag in Euro nach der Verordnung 2026: Zeile der Umsatzstufe (der Umsatz in Cent erreicht die untere Grenze der Stufe in Euro), Spalte der Beitragsgruppe 1 bis 7; `none` außerhalb der Gruppen 1 bis 7. -/
def stmkBeitrag (ok : StmkOrtsklasse) (gruppe umsatzCent : Nat) : Option Nat :=
  if gruppe < 1 ∨ 7 < gruppe then none
  else
    match (stmkTabelle ok).find? (fun r => r.1 * 100 ≤ umsatzCent) with
    | none => none
    | some r => r.2[gruppe - 1]?

/-- Die Beträge der Mindeststufe (Umsatz unter 36.337 Euro) im Gesetzestext (§ 34 Abs 1, Grundbeträge) in Cent für Beitragsgruppe 1 bis 7: Ortsklasse A 80,67 bis 31,98 Euro, B 60,32 bis 31,98 Euro, C 39,97 bis 31,98 Euro. -/
def stmkGrundMindest (ok : StmkOrtsklasse) : List Nat :=
  match ok with
  | .a => [8067, 7267, 6468, 5668, 4869, 3997, 3198]
  | .b => [6032, 5450, 4869, 4215, 3634, 3198, 3198]
  | .c => [3997, 3634, 3198, 3198, 3198, 3198, 3198]

/-- Sind die Zeilen der Tabelle von oben nach unten in jeder Spalte nicht steigend (höhere Umsatzstufe, höherer Beitrag)? -/
def zeilenAbfallend : List (Nat × List Nat) → Bool
  | a :: b :: rest => (a.2.zip b.2).all (fun p => p.2 ≤ p.1) && a.1 > b.1 && zeilenAbfallend (b :: rest)
  | _ => true

/-! ## Sätze -/

/-- Wien und Niederösterreich kennen im gelesenen Gesetz keinen Pflichtbeitrag der Unternehmen (Befund: Niederösterreich abgeschafft, Wien nicht gefunden); alle anderen sieben Länder schon (Definitionssatz, ausgewiesen: der Satz wiederholt die Tabelle `rahmen`, der Befund selbst stammt aus dem gelesenen Gesetz). -/
theorem kein_pflichtbeitrag :
    rahmen .wien = none ∧ rahmen .niederoesterreich = none ∧
    (rahmen .burgenland).isSome = true ∧ (rahmen .kaernten).isSome = true ∧ (rahmen .oberoesterreich).isSome = true ∧
    (rahmen .salzburg).isSome = true ∧ (rahmen .steiermark).isSome = true ∧ (rahmen .tirol).isSome = true ∧ (rahmen .vorarlberg).isSome = true := by
  decide

/-- Das Umsatzjahr: Tirol 0, die anderen sechs Länder mit Pflichtbeitrag 2 Jahre vor dem Beitragsjahr (Definitionssatz, ausgewiesen: der Satz wiederholt die Tabelle `rahmen`, der Befund selbst stammt aus dem gelesenen Gesetz). -/
theorem umsatzjahr_abstand :
    (rahmen .tirol).map (·.umsatzjahrAbstand) = some 0 ∧
    (rahmen .burgenland).map (·.umsatzjahrAbstand) = some 2 ∧ (rahmen .kaernten).map (·.umsatzjahrAbstand) = some 2 ∧
    (rahmen .oberoesterreich).map (·.umsatzjahrAbstand) = some 2 ∧ (rahmen .salzburg).map (·.umsatzjahrAbstand) = some 2 ∧
    (rahmen .steiermark).map (·.umsatzjahrAbstand) = some 2 ∧ (rahmen .vorarlberg).map (·.umsatzjahrAbstand) = some 2 := by
  decide

/-- Der Rahmen nennt für jedes Land mit Pflichtbeitrag einen Namen und mindestens eine Beitragsgruppe (Definitionssatz, ausgewiesen). -/
theorem rahmen_nicht_leer (l : Land) (r : Rahmen) (h : rahmen l = some r) : r.name ≠ "" ∧ 1 ≤ r.gruppen := by
  cases l <;> simp [rahmen] at h <;> subst h <;> decide

/-! ### Tirol -/

/-- Tirol, Beispiel: Ortsklasse A, Beitragsgruppe III (50 v. H.), Umsatz 200.000 Euro, Promillesatz 10,0 (100 Zehntelpromille): Grundzahl 100.000 Euro, Beitrag 1.000 Euro. -/
theorem tirol_beispiel : tirolBeitrag .a 3 20000000 20000000 100 = some 100000 := by decide

/-- Tirol: Die Prozentsätze der Grundzahl nehmen mit der Beitragsgruppe ab (1 bis 7), Gruppe I zahlt das Vierzigfache von Gruppe VII. -/
theorem tirol_prozent_fallend : tirolProzent 1 = 40 * tirolProzent 7 ∧
    tirolProzent 1 ≥ tirolProzent 2 ∧ tirolProzent 2 ≥ tirolProzent 3 ∧ tirolProzent 3 ≥ tirolProzent 4 ∧
    tirolProzent 4 ≥ tirolProzent 5 ∧ tirolProzent 5 ≥ tirolProzent 6 ∧ tirolProzent 6 ≥ tirolProzent 7 := by decide

/-- Tirol: Der Umsatz wird auf zehn Euro aufgerundet (19.995,01 Euro auf 20.000 Euro) und gleiche Zehnerbeträge bleiben (20.000 Euro). -/
theorem tirol_aufrunden : aufZehnEuro 1999501 = 2000000 ∧ aufZehnEuro 2000000 = 2000000 ∧ aufZehnEuro 1 = 1000 := by decide

/-- Tirol: Der Beitrag wird auf zehn Cent gerundet: 4 Cent ab, 5 Cent auf. -/
theorem tirol_runden : aufZehnCent 104 = 100 ∧ aufZehnCent 105 = 110 := by decide

/-- Tirol: Ein Promillesatz unter 6 oder über 15,8 Promille ist unzulässig (`none`), die Grenzen 6,0 und 15,8 zulässig. -/
theorem tirol_promille_grenzen :
    tirolBeitrag .a 1 20000000 20000000 59 = none ∧ tirolBeitrag .a 1 20000000 20000000 159 = none ∧
    (tirolBeitrag .a 1 20000000 20000000 60).isSome = true ∧ (tirolBeitrag .a 1 20000000 20000000 158).isSome = true := by decide

/-- Tirol: Ein Kleinunternehmer (Gesamtumsatz bis 55.000 Euro) zahlt den Betrag der Tabelle: Ortsklasse A Gruppe I bis III 54 Euro, Gruppe IV bis VII 46 Euro, Ortsklasse C 38 und 30 Euro. -/
theorem tirol_kleinunternehmer :
    tirolBeitrag .a 2 5000000 5000000 100 = some 5400 ∧ tirolBeitrag .a 5 5000000 5000000 100 = some 4600 ∧
    tirolBeitrag .c 1 5000000 5000000 100 = some 3800 ∧ tirolBeitrag .c 7 5000000 5000000 100 = some 3000 ∧
    tirolBeitrag .innsbruck 1 5000000 5000000 100 = tirolBeitrag .b 1 5000000 5000000 100 := by decide

/-- Tirol: Knapp über 55.000 Euro Gesamtumsatz entfällt die Tabelle; in der Gruppe VII (2,5 v. H.) ergibt sich bei 55.001 Euro Umsatz weniger als der Mindestbetrag. Bei 10,0 Promille sind es 30 Euro mal 10/11,2, das sind 26,80 Euro an den Verband,
    und 30 Euro mal 1,2/11,2, das sind 3,20 Euro an den Fonds (zusammen 30 Euro, Lesart des Mindestbeitrags einschließlich Fondsbeitrag). -/
theorem tirol_mindestbeitrag :
    tirolBeitrag .a 7 5500100 5500100 100 = some 2680 ∧ tirolFonds .a 7 5500100 5500100 100 = some 320 := by decide

/-- Tirol: Der Fondsbeitrag beträgt 1,2 v. T. der Grundzahl: bei 100.000 Euro Grundzahl (Gruppe III, 200.000 Euro Umsatz) 120 Euro neben dem Verbandsbeitrag von 1.000 Euro bei 10,0 Promille. -/
theorem tirol_fonds_beispiel : tirolFonds .a 3 20000000 20000000 100 = some 12000 := by decide

/-- Tirol: Mit gleichem Umsatz zahlt eine höhere Beitragsgruppe (kleinere Nummer) mindestens so viel (Gruppe 1 gegenüber Gruppe 2, 3, 4, 5, 6, 7). -/
theorem tirol_gruppe_monoton :
    ∀ g ∈ [2, 3, 4, 5, 6, 7], (tirolBeitrag .b g 30000000 30000000 80).getD 0 ≤ (tirolBeitrag .b 1 30000000 30000000 80).getD 0 := by decide

/-! ### Vorarlberg -/

/-- Vorarlberg, Beispiel: Gruppe 3 (50 v. H.), Umsatz 400.000 Euro, Hebesatz 4 vH der Bemessungsgrundlage (400 Basispunkte): Bemessungsgrundlage 200.000 Euro, Beitrag 8.000 Euro. -/
theorem vbg_beispiel : vbgBemessungsgrundlage 3 40000000 = 20000000 ∧ vbgBeitrag 3 40000000 400 = 800000 := by decide

/-- Vorarlberg: Unter 30 Euro darf die Entrichtung unterbleiben, ab 30 Euro nicht (die Grenze ist „nicht erreicht“). -/
theorem vbg_grenze_dreissig : vbgKannUnterbleiben 2999 = true ∧ vbgKannUnterbleiben 3000 = false := by decide

/-- Vorarlberg: Ab 80 Nächtigungen je Einwohner gilt der Satz von 130 statt 50 v. H. des Höchstbetrags (Grenzfall genau 80 Nächtigungen je Einwohner). -/
theorem vbg_aufkommen_grenze :
    vbgHoechstAufkommen 7999 100 380 0 0 = 7999 * 380 * 50 / 100 ∧ vbgHoechstAufkommen 8000 100 380 0 0 = 8000 * 380 * 130 / 100 := by decide

/-- Vorarlberg: Die Ortsklasse A beginnt bei genau 100, B bei genau 40 Nächtigungen je Einwohner. -/
theorem vbg_ortsklassen : vbgOrtsklasse 9999 100 = 1 ∧ vbgOrtsklasse 10000 100 = 0 ∧ vbgOrtsklasse 3999 100 = 2 ∧ vbgOrtsklasse 4000 100 = 1 := by decide

/-- Vorarlberg: Der Beitrag steigt mit dem Umsatz (Monotonie). -/
theorem vbg_beitrag_monoton (gruppe hebesatzBP : Nat) {a b : Nat} (h : a ≤ b) : vbgBeitrag gruppe a hebesatzBP ≤ vbgBeitrag gruppe b hebesatzBP := by
  unfold vbgBeitrag vbgBemessungsgrundlage
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.div_le_div_right (Nat.mul_le_mul_right _ h)))

/-! ### Burgenland -/

/-- Burgenland, Beispiel Gruppe B, Ortsklasse I: 1,25 Promille von 1.000.000 Euro Umsatz ergeben 1.250 Euro, begrenzt auf 800 Euro. -/
theorem bgld_hoechst_b : bgldBeitragGruppe .b 1 100000000 = 80000 := by decide

/-- Burgenland: Gruppe D hat keine Ortsklassenermäßigung: In Ortsklasse IV zahlt D wie in Ortsklasse I 0,75 Promille (Befund). -/
theorem bgld_gruppe_d_ohne_ortsklasse (umsatz : Nat) : bgldBeitragGruppe .d 4 umsatz = bgldBeitragGruppe .d 1 umsatz := by
  unfold bgldBeitragGruppe
  simp

/-- Burgenland: Gruppe A, Ortsklasse IV (50 %): 0,75 Promille von 400.000 Euro sind 300 Euro; Gruppe A hat keinen Höchstbetrag (Gruppe A, Ortsklasse I, 10 Millionen Euro: 15.000 Euro). -/
theorem bgld_gruppe_a : bgldBeitragGruppe .a 4 40000000 = 30000 ∧ bgldBeitragGruppe .a 1 1000000000 = 1500000 := by decide

/-- Burgenland: Die Höchstbeträge von B und C werden mit dem Ortsklassensatz verkleinert: B in Ortsklasse II höchstens 640 Euro, C in Ortsklasse IV höchstens 200 Euro. -/
theorem bgld_hoechst_ortsklasse :
    bgldBeitragGruppe .b 2 100000000 = 64000 ∧ bgldBeitragGruppe .c 4 100000000 = 20000 := by decide

/-- Burgenland: Unter 20 Euro wird nicht vorgeschrieben (19,99 Euro); ab 20 Euro schon. -/
theorem bgld_unter_zwanzig : bgldBeitrag 1 [(.c, 1999000)] = 0 ∧ bgldBeitrag 1 [(.c, 2000000)] = 2000 := by decide

/-- Burgenland: Das Pauschale der Privatzimmervermieter sinkt mit der Ortsklasse (Ortsklasse I 200 Euro, IV 100 Euro). -/
theorem bgld_privatzimmer : bgldPrivatzimmer 1 = 20000 ∧ bgldPrivatzimmer 4 = 10000 := by decide

/-- Burgenland: Der Abschlag von 25 % für Ferienwohnungen in den Ortsklassen III und IV: 150 Euro werden 112,50 Euro, 350 Euro werden 262,50 Euro. -/
theorem bgld_ferienwohnung :
    bgldFerienwohnung 1 100 = 15000 ∧ bgldFerienwohnung 3 100 = 11250 ∧ bgldFerienwohnung 4 101 = 26250 ∧ bgldFerienwohnung 2 101 = 35000 := by decide

/-! ### Oberösterreich -/

/-- Oberösterreich, eine Gruppe: Ortsklasse A, Gruppe 1 (0,50 vH), Umsatz 1.000.000 Euro: 5.000 Euro. -/
theorem ooe_beispiel : ooeBeitrag .a [(1, 100000000)] = 500000 := by decide

/-- Oberösterreich: Die Höchstbemessungsgrundlage von 4.280.000 Euro gilt für den Gesamtumsatz aller Gruppen zusammen (Befund). Beispiel: Ortsklasse A, 3.000.000 Euro in Gruppe 1 (0,50 vH) und 3.000.000 Euro in Gruppe 2 (0,35 vH): Gruppe 1 voll (15.000 Euro), von Gruppe 2 nur 1.280.000 Euro (4.480 Euro),
    zusammen 19.480 Euro; mit der Höchstbemessungsgrundlage je Gruppe wären es 25.500 Euro. -/
theorem ooe_hoechstbemessung_gesamt :
    ooeBeitrag .a [(1, 300000000), (2, 300000000)] = 1948000 ∧
    ooeBeitrag .a [(1, 300000000), (2, 300000000)] < (min 300000000 ooeHoechstbemessung * ooeSatz .a 1 + min 300000000 ooeHoechstbemessung * ooeSatz .a 2) / 100000 := by decide

/-- Oberösterreich: Die Reihenfolge der Eingabe ändert das Ergebnis nicht (es wird vom höchsten Satz her gerechnet). -/
theorem ooe_reihenfolge : ooeBeitrag .a [(2, 300000000), (1, 300000000)] = ooeBeitrag .a [(1, 300000000), (2, 300000000)] := by decide

/-- Oberösterreich: Der Mindestbeitrag gilt: Ortsklasse A, Gruppe 1, Umsatz 1.000 Euro ergibt 0,50 vH, das sind 5 Euro, also den Mindestbeitrag von 69 Euro; Gruppe 7 in Ortsklasse A zahlt nichts. -/
theorem ooe_mindest : ooeBeitrag .a [(1, 100000)] = 6900 ∧ ooeBeitrag .a [(7, 100000000)] = 0 := by decide

/-- Oberösterreich, mehrere Gruppen: Der Mindestbeitrag kommt nur zur Anwendung, wenn die Summe unter dem höchsten Mindestbeitrag der angewendeten Gruppen (69 Euro in Gruppe 1, 51 Euro in Gruppe 2) liegt: Umsatz je 6.000 Euro ergibt 30 Euro (Gruppe 1) und 21 Euro (Gruppe 2), zusammen 51 Euro und damit unter 69 Euro, also 69 Euro (nicht die Summe der beiden Mindestbeiträge, 120 Euro); Summen über 69 Euro bleiben (je 30.000 Euro: 255 Euro). -/
theorem ooe_mindest_mehrere :
    ooeBeitrag .a [(1, 600000), (2, 600000)] = 6900 ∧ ooeBeitrag .a [(1, 3000000), (2, 3000000)] = 25500 := by decide

/-- Beide Seiten der Jahresgrenze: Ortsklasse A, Gruppe 1. Bei 1.000 Euro Umsatz der Mindestbeitrag von 69 Euro (2026) und
75,50 Euro (2027); bei 5.000.000 Euro die Höchstbemessungsgrundlage, 21.400 Euro (2026) und 23.400 Euro (2027); für 2025 und 2028
sagt das Modell nichts. -/
theorem ooe_beitragsjahr_grenze :
    ooeBeitragJahr 2026 .a [(1, 100000)] = some 6900 ∧ ooeBeitragJahr 2027 .a [(1, 100000)] = some 7550 ∧
    ooeBeitragJahr 2026 .a [(1, 500000000)] = some 2140000 ∧ ooeBeitragJahr 2027 .a [(1, 500000000)] = some 2340000 ∧
    ooeBeitragJahr 2025 .a [(1, 100000)] = none ∧ ooeBeitragJahr 2028 .a [(1, 100000)] = none := by decide

/-- Für jede Ortsklasse, Beitragsgruppe und jeden Umsatz einer einzelnen Tätigkeit ist der Beitrag 2027 nie niedriger als
2026 (die Sätze bleiben, Höchstbemessungsgrundlage und Mindestbeiträge steigen). -/
theorem ooe_2027_nie_weniger (ok : OoeOrtsklasse) (g u : Nat) :
    ooeBeitrag ok [(g, u)] ≤ ooeBeitragMit ooeHoechstbemessung2027 ooeMindest2027 ok [(g, u)] := by
  have hm : ooeMindest ok g ≤ ooeMindest2027 ok g := by
    unfold ooeMindest ooeMindest2027
    split <;> simp_all
  have hh : min u ooeHoechstbemessung ≤ min u ooeHoechstbemessung2027 := by
    unfold ooeHoechstbemessung ooeHoechstbemessung2027
    omega
  have hu := Nat.div_le_div_right (c := 100000) (Nat.mul_le_mul_right (ooeSatz ok g) hh)
  simp only [ooeBeitrag, ooeBeitragMit, List.map_cons, List.map_nil, ooeSortiere, ooeEinfuegen, List.foldl_cons,
    List.foldl_nil, Nat.zero_add, Nat.zero_max]
  omega

/-- Anwendung auf 3.000.000 Euro Umsatz in Ortsklasse B, Gruppe 2. -/
example : ooeBeitrag .b [(2, 300000000)] ≤ ooeBeitragMit ooeHoechstbemessung2027 ooeMindest2027 .b [(2, 300000000)] :=
  ooe_2027_nie_weniger .b 2 300000000

/-! ### Kärnten -/

/-- Kärnten, Beispiel: Gruppe B, mittlere Spalte (3,78 Promille für A; 2,30 Promille für B), Umsatz 1.000.000 Euro: 2.300 Euro. -/
theorem ktag_beispiel : ktagBeitrag 2 1 100000000 = 230000 := by decide

/-- Kärnten, Befund: Mindestens 16,35 Euro, auch für kleinsten Umsatz in jeder Gruppe. -/
theorem ktag_mindestens (gruppe spalte umsatz : Nat) : 1635 ≤ ktagBeitrag gruppe spalte umsatz := by
  unfold ktagBeitrag
  exact Nat.le_max_right _ _

/-- Kärnten: Klagenfurt und Villach gelten als Gemeinden mit 40 bis 80 Nächtigungen je Einwohner, auch mit weniger oder mehr; die Grenzen 40 und 80 gehören (Lesart) zur ersten und zweiten Spalte. -/
theorem ktag_spalten :
    ktagSpalte true 0 100 = 1 ∧ ktagSpalte true 99999 100 = 1 ∧
    ktagSpalte false 4000 100 = 0 ∧ ktagSpalte false 4001 100 = 1 ∧ ktagSpalte false 8000 100 = 1 ∧ ktagSpalte false 8001 100 = 2 := by decide

/-- Kärnten: Die Sätze steigen mit der Spalte (mehr Nächtigungen je Einwohner, höherer Satz) in jeder Gruppe 1 bis 7. -/
theorem ktag_spalten_monoton : ∀ g ∈ [1, 2, 3, 4, 5, 6, 7], ktagSatz g 0 ≤ ktagSatz g 1 ∧ ktagSatz g 1 ≤ ktagSatz g 2 := by decide

/-! ### Salzburg -/

/-- Salzburg 2026: Mindestens 25 Euro: Gruppe 7 (0,3 Promille) bei 10.000 Euro Umsatz ergibt 3 Euro, daher 25 Euro. -/
theorem sbg_mindestbetrag_2026 :
    sbgBeitrag 202612 .keinBeitragUnterSchwelle 7 1000000 1 = some 2500 ∧ sbgBeitrag 202612 .schwelleAlsMindest 7 1000000 1 = some 2500 := by decide

/-- Salzburg 2026: Bei einer Erhöhung des Promillesatzes auf das Vierfache steigt auch der Mindestbetrag auf das Vierfache (100 Euro; Lesart): Gruppe 7, 10.000 Euro Umsatz, Faktor 4 ergeben 12 Euro berechnet, 100 Euro Mindestbetrag. -/
theorem sbg_mindestbetrag_faktor_2026 : sbgBeitrag 202612 .schwelleAlsMindest 7 1000000 4 = some 10000 := by decide

/-- Salzburg ab 1. 1. 2027: Die beiden Lesarten unterscheiden sich unter 50 Euro (Gruppe 7, 10.000 Euro Umsatz: 3 Euro berechnet): Lesart 1 null, Lesart 2 50 Euro; über 50 Euro stimmen sie überein (Gruppe 1, 100.000 Euro: 360 Euro). -/
theorem sbg_schwellenwert_lesarten_2027 :
    sbgBeitrag 202701 .keinBeitragUnterSchwelle 7 1000000 1 = some 0 ∧ sbgBeitrag 202701 .schwelleAlsMindest 7 1000000 1 = some 5000 ∧
    sbgBeitrag 202701 .keinBeitragUnterSchwelle 1 10000000 1 = sbgBeitrag 202701 .schwelleAlsMindest 1 10000000 1 := by decide

/-- Salzburg: Der Faktor der Vollversammlung ist 1 bis 4 (vierfache Höhe); 0 und 5 sind unzulässig. -/
theorem sbg_faktor : sbgBeitrag 202612 .schwelleAlsMindest 1 10000000 0 = none ∧ sbgBeitrag 202612 .schwelleAlsMindest 1 10000000 5 = none ∧
    sbgBeitrag 202612 .schwelleAlsMindest 1 10000000 4 = some 144000 := by decide

/-! ### Steiermark -/

/-- Steiermark, Verordnung: Ortsklasse A, Gruppe 1 ab 3.633.642 Euro Umsatz 28.232 Euro; der Mindestbeitrag der Gruppe 7 beträgt 59 Euro. -/
theorem stmk_verordnung_werte :
    stmkBeitrag .a 1 363364200 = some 28232 ∧ stmkBeitrag .a 7 100 = some 59 ∧ stmkBeitrag .a 1 3633641999 = some 28232 ∧ stmkBeitrag .a 1 363364199 = some 22584 := by decide

/-- Steiermark: Die Umsatzstufe beginnt genau an der unteren Grenze (36.337 Euro Umsatz: Stufe „36.337 bis unter 72.673“; 36.336,99 Euro: Mindeststufe). -/
theorem stmk_stufengrenze : stmkBeitrag .a 1 3633700 = some 309 ∧ stmkBeitrag .a 1 3633699 = some 152 := by decide

/-- Steiermark, Befund: Die Beträge der Verordnung 2026 liegen über den Grundbeträgen im Gesetz (Mindestbeitrag Gruppe 7, Ortsklasse A: 31,98 Euro im Gesetz, 59 Euro in der Verordnung). -/
theorem stmk_verordnung_ueber_gesetz :
    (stmkGrundMindest .a).getLast? = some 3198 ∧ stmkBeitrag .a 7 100 = some 59 ∧ 3198 < 59 * 100 ∧
    (stmkGrundMindest .a).head? = some 8067 ∧ stmkBeitrag .a 1 100 = some 152 := by decide

/-- Steiermark: Die Tabellen der Verordnung 2026 sind in jeder Ortsklasse in jeder Spalte nicht fallend mit der Umsatzstufe (höhere Stufe, höherer oder gleicher Beitrag). -/
theorem stmk_tabellen_monoton : zeilenAbfallend stmkTabelleA = true ∧ zeilenAbfallend stmkTabelleB = true ∧ zeilenAbfallend stmkTabelleC = true := by decide

/-- Steiermark: Die Beitragsgruppen außerhalb von 1 bis 7 haben keinen Beitrag (`none`). -/
theorem stmk_gruppe_ausser : stmkBeitrag .a 0 100000 = none ∧ stmkBeitrag .a 8 100000 = none := by decide

end AustrianLawLean.TourismusAbg.Tourismusbeitrag
