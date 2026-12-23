# Review JN Paket 5 (§§ 116 bis 123, Übergangsartikel, § 16, § 0)

Stand des Zweigs: `449ca34b` gegen `e5e8a7fb`. Nicht gebaut, keine Mutation, kein Gate, keine eigenen Mutanten. Keine Rechtsauskunft.

**Urteil: nach kleinem Fix.** Befunde 1 und 2 sind falsches Recht und gehören vor dem Merge behoben. Beide Korrekturen sind klein und örtlich begrenzt.

## Befunde

1. **Klasse 1, § 119** (`10001697/p119/t1/satz2`; `JN/RealUndGrundbuchsgericht.lean:50-53`, `site/fehler/jn-119-verweis-59-gbg.md`). Die Fehlerseite und der Modulbefund behaupten einen ins Leere gehenden Verweis. Den gibt es nicht. § 139 GBG 1955 (`NOR12025654`) lautet: „Soweit in anderen Bundesgesetzen die durch dieses Bundesgesetz aufgehobenen Vorschriften zitiert sind, treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes.“ Auch das RIS-Dokument des § 119 (`NOR12020916`) sagt in der Anmerkung, an die Stelle des § 59 sei § 60 GBG 1955 getreten. Richtig: Fehlerseite löschen (ohne Weiterleitung). Im Modulkopf und im Paketbericht § 139 GBG nennen. Die Sätze ‚wurde nicht geprüft‘ und ‚Befund‘ entfallen.
2. **Klasse 1, § 116** (`p116/abs1/satz1`, `satz2`, `abs2`; `JN/Fideikommiss.lean:20-22, 33-35, 73`). `fideikommissinstanz` nennt das Landesgericht des Stifters, die Statuteninstanz oder den bisherigen Gerichtshof. Der Kopf sagt, § 116 habe für die noch nicht abgewickelten Vermögen Bedeutung. Für genau diese Fälle gilt das nicht:
   * § 21 Abs 1 des Erlöschensgesetzes (`NOR12024633`): „Für das Land Österreich ist das Oberlandesgericht Wien Fideikommißgericht erster Instanz.“ Nach Abs 2 gehen die Aufgaben der Gerichte und Fideikommißstellen auf dieses Gericht über. § 22 überträgt sie einem Senat.
   * Art. III Abs 3 StGBl. Nr. 188/1945 (`NOR12024992`): Über die Rechtsmittel entscheidet der OGH. Dieses Gesetz steht im Anhang des 1. BRBG und gilt weiter.
   * Das Erlöschensgesetz ist mit 31. Dezember 1999 außer Kraft getreten (BGBl. I Nr. 191/1999, `NOR11001896`). Nach § 5 Abs 1 1. BRBG bleibt es auf Sachverhalte vor dem 1. Jänner 2000 anzuwenden. Das Modul verschweigt das Außerkrafttreten.
   * Die Rechtsprechung führt 1977 noch ein Fideikommissgericht: OGH 6Ob670/77, RS0039999 (Norm ‚FideikommisserlöschungsG §21‘).

   Richtig: eine eigene Instanz ‚Oberlandesgericht Wien‘ (seit 1938), für das heutige § 116-Ergebnis Vorrang davor; den Kopf und die Lesart 1 des Berichts entsprechend ändern.
3. **Klasse 2, § 122** (`p122/t1/satz1`; `JN/BeglaubigungBezirksgericht.lean:101`). Die Voraussetzung „bei dem Bezirksgericht an einem Ort anzubringen“ fehlt. Für eine außerstreitige Sache vor dem Gerichtshof (zum Beispiel Firmenbuch) nennt `zustaendigeAmOrt` trotzdem Bezirksgerichte. Richtig: Parameter für die sachliche Zuständigkeit des Bezirksgerichts, sonst `none`.
4. **Klasse 2, Art. 32 Abs 2 BGBl. I Nr. 120/2005** (`art32@NOR40071238/abs2/satz2`; `JN/Uebergangsartikel.lean:139`). `fakturaGerichtsstand` gibt `some true` allein aus ‚Unternehmer‘ und Annahmetag. Der Doc-Text fragt: ‚Begründet die angenommene Faktura den Gerichtsstand‘. Vermerk, Beanstandung und Zurückstellung nach § 88 Abs 2 JN werden nirgends gerechnet. Der Stichtag ist nur eine notwendige Bedingung. Richtig: die Funktion als ‚neue Fassung anwendbar‘ benennen und so dokumentieren (wie `par51Und87aNeu`).
5. **Klasse 2, § 1 Abs 2 Erlöschensgesetz** (`JN/Fideikommiss.lean:93`). Die Ausnahme verlangt ein Verfahren, „das bereits vor Inkrafttreten dieses Gesetzes eingeleitet worden ist“. Parameter und Doc-Text fragen nur, ob es am 1. Jänner 1939 schwebte. Richtig: die zweite Voraussetzung in Parameter und Text aufnehmen.
6. **Klasse 2, § 120 Abs 4 und 5** (`p120/abs4`, `abs5`; `JN/Firmenbuchgericht.lean:189, 197`). Der Kopf sagt, vor dem 1. April 2009 rechne das Modul nicht. `ueberweisung` und `delegation120` haben keinen Tag und antworten für jeden Zeitpunkt. Richtig: Tag als Parameter oder die Einschränkung im Doc-Text.
7. **Klasse 2, Bestand, nicht aus diesem Paket** (§§ 81, 88, 104 und andere; `JN/Zustaendigkeit.lean`). Der Bericht sagt, jede Bestimmung habe ein Modul. Das stimmt, aber nicht jede Stelle wird gerechnet oder trägt `@nicht-modelliert`; `stellen.py` sieht diese Dateien mangels Schlüsseln nicht. Es fehlen: § 81 Abs 2 (auch unter ‚Nicht modelliert‘ nicht genannt), § 88 Abs 2, § 104 Abs 1 Z 1, Abs 2 Satz 2 erster Fall, Abs 4, Abs 5, § 49 Abs 3 und 4 (samt Aufkündigung von Bestandverträgen und Seeverklarung), § 66 Abs 1 Satz 2 und Abs 2. Richtig: Folgepaket mit Schlüsseln.
8. **Klasse 4, § 118** (`JN/RealUndGrundbuchsgericht.lean:32-34, 166`). Ein ‚Bezirksgericht Graz-Ost I‘ gibt es heute nicht: § 1 Z 5 der Bezirksgerichte-Verordnung Steiermark 2015 (`NOR40165689`) führt ‚Graz-Ost‘ (Umbenennung mit 1. Jänner 2007, `NOR40167786`). Auch der historische Name stimmt nicht: Nach der RIS-Anmerkung zu `NOR12020915` hieß das Gericht seit 1971 ‚Bezirksgericht für Zivilrechtssachen Graz‘, ohne ‚I‘. Richtig: beides im Kopf sagen. ‚Graz-Ost I‘ ist ein Kandidat für einen RIS-Schreibfehler (nur genannt, PDF nicht geprüft).
9. **Klasse 4, Paketbericht** (`reviews/2026-12-23-jn-paket-5.md:99-101, 160-162`). Zwei Aussagen sind seit `449ca34b` überholt: `art5/t1` ist gesetzt und nicht mehr `@nicht-modelliert`, und der Eintrag in `UEBERGANGSPARAGRAPHEN` ist vorhanden. Richtig: beide Absätze nachziehen. Auch der Bericht zu Paket 4 (Tabelle zum Übergangsrecht, § 92c ‚30. April 1983‘) sollte berichtigt statt nur erwähnt werden.
10. **Klasse 4, Frage Beglaubigung** (`Fragen/FirmenbuchGericht.lean:26-28`). Der Testament-Satz stimmt, ist aber nur aus § 121 nicht ableitbar und nennt keinen Weg. Richtig: ‚Das Gesetz sieht seit 1. August 2026 kein Testament vor Gericht mehr vor (§§ 581, 582 ABGB sind weg); vor dem Notar geht es (§ 583 ABGB).‘ Die Gebühr wird nicht erwähnt.
11. **Klasse 4, RS0046212** (`JN/RealUndGrundbuchsgericht.lean:41`). Zitiert ist nur der Satz zur Anordnung. Die Durchführung durch das Sprengelgericht trägt erst der folgende Satz: »Nur für die Durchführung der Inventur und Schätzung ist das nach § 117 JN zu bestimmende Gericht zuständig, wobei gemäß § 37 Abs 2 JN im Rechtshilfeweg um Vollzug dann zu ersuchen ist, wenn eine Besichtigung durch Gerichtsorgane erforderlich.« Richtig: mitzitieren.

## Werkzeuge

* **stellen --streng** (neue Module): 56/56 Absätze, 170/170 Sätze, 0 Fehler, 0 Warnungen.
* **hinweise** (neue Module): 0 Fehler, 0 Hinweise, 8 Rechtssatz-Zitate geprüft. `--nur-fehler` (ganzes Repo): 0 Fehler.
* **zitate_gate:** kein Fehlzitat in den neuen Modulen (gesamt 1530 bei Bestand 1581).
* **kernlogik:** 0 harte Verstöße; 2 Warnungen außerhalb des Pakets (EO, KMG).
* **doppelte-saetze, spannung-namen:** ohne Treffer.
* **mutiere:** nicht gelaufen (Auftrag: nichts bauen). Die Zahlen im Paketbericht sind ungeprüft.
* **Grenztests:** Die Stichtage haben beide Grenztage. Ohne Tag sind nur `ueberweisung` und `delegation120` (Befund 6).

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `fideikommissinstanz` | § 116 Abs 1 | Wortlaut stimmt; für heute Befund 2 |
| `erloeschenBeimTod` | § 116 Abs 2 | stimmt; gibt nur die zwei Eingaben zurück; ‚Fideikommissgericht‘ siehe Befund 2 |
| `fideikommissBesteht` | § 1 Erlöschensgesetz | Befund 5 |
| `realakt117` | § 117, RS0046921, RS0046212 | stimmt (bewegliche Sachen `offen`, der Sache nach ‚§ 117 nicht einschlägig‘) |
| `grazerBezirksgericht` | § 118 Vorfassungen | Befund 8 |
| `landtafelGericht` | § 118 Z 1 alt | stimmt (lit a bis d) |
| `bergbuchGericht` | § 118 Z 2 lit a bis g | stimmt, Länder vollständig; Name lit a siehe Befund 8 |
| `buchgericht118` | § 118 Z 3, 4 | stimmt; `none` heißt ‚GBG gilt nicht‘ und ‚nicht gelesen‘ (dokumentiert) |
| `aufkuendigungBeimRichtigen` | § 119 | stimmt; Kopf dazu Befund 1 |
| `sachlichZustaendig` | § 120 Abs 1 | stimmt |
| `ortVon`, `fruehesteZweigniederlassung` | § 120 Abs 3 | stimmt (Errichtungstag als Annahme dokumentiert) |
| `oertlichZustaendig` | § 120 Abs 2, 3, 5a | stimmt |
| `eintragungsgericht` | § 120 Abs 6, 7 | stimmt, alle vier Fälle |
| `mitpruefung` | § 120 Abs 2 Satz 2 | stimmt |
| `ueberweisung` | § 120 Abs 4, RS0121901 | Inhalt stimmt; Befund 6 |
| `delegation120` | § 120 Abs 5 | Inhalt stimmt; Befund 6 |
| `bestaetigungsgericht` | § 120a | stimmt |
| `vornahmeAmBezirksgericht` | § 121 alt und neu | stimmt |
| `zustaendigeAmOrt` | § 122 | Befund 3; Rangfolge und freie Wahl stimmen |
| `neufassung148_2020` | § 123 Abs 1 | stimmt |
| `laienrichterBegriff` | § 123 Abs 2 Z 3 | stimmt |
| `neufassungPar39` | § 123 Abs 3 Satz 2 | stimmt |
| `neuesRecht` | Art. XVII § 2 Abs 1 Z 2, 6, 12 | stimmt |
| `alleKlagenNachStichtag` | Z 1 | stimmt |
| `eheverfahren` | Z 13 | stimmt |
| `aufAnhaengigeAnzuwenden` | Abs 2 Satz 1 | stimmt |
| `ferialsachenverfuegungWirkt` | Abs 2 Satz 2 | stimmt ab Erlass; für Stichtage vor dem Erlass antwortet es sinnlos `true` |
| `wgn1997Anwendbar` | Art. XXXII Z 8, 14 | stimmt |
| `stufeArt9`, `geltendeGrenzeArt9` | Art. 9 Abs 1 | stimmt |
| `par51Und87aNeu` | Art. 32 Abs 2 Satz 1 | stimmt |
| `fakturaGerichtsstand` | Art. 32 Abs 2 Satz 2 | Befund 4 |
| `verordnung112_2003` | Art. 31 | stimmt |
| `ehepaktBisherigesRecht` | Art. 18 § 4 | stimmt |
| `syndikatsrecht` | § 16 Abs 1, 2 | stimmt |
| Konstanten in `Gesetzeskopf` | § 0 | stimmt mit den Zitaten im Kopf (Dokument selbst nicht erneut gelesen) |

## Satz für Satz

§ 116: Befunde 2, 5. § 117: in Ordnung (11). § 118: in Ordnung (8). § 119: Befund 1. § 120: Befund 6, sonst in Ordnung. § 120a: in Ordnung. § 121: in Ordnung (10). § 122: Befund 3. § 123: in Ordnung. Art. XVII § 2: in Ordnung. Übrige Übergangsartikel: Befund 4, sonst in Ordnung. § 16: in Ordnung.

## Zusatzfragen

1. **Übergangsrecht.** Ereignis, Stichtag und Grenztage der Tabelle im Bericht passen zum Text. ‚Nach dem 31. Dezember 1986 … vor diesem Zeitpunkt‘: Die Lesart trägt, der 31. Dezember selbst ist altes Recht. Dieselbe Größe zweimal stimmt überein: 1. Jänner 1986 (§ 92c), 2005 (§§ 55, 101, 114), 2007 (§§ 51, 87a), 1. Juli 2009 (§§ 7a, 56, 60), 2010 (§ 114a), 1. Mai 2011 (§ 8a), 2014 (§ 53), 25. Mai 2018, 2021 (§ 59a), 1. Mai 2022, 25. Juli 2025 (§ 39). Die ergänzten `@key` stehen an Stellen, die den Stichtag rechnen.
2. **Z 12.** Der Text erfasst ausdrücklich § 51 Abs 1 Z 6 und 7. `neuesRecht .klagen51Und92b` rechnet das; `Handelssachen` rechnet die Wertgrenze erst ab 2007, also kein Widerspruch. Die Fassung vor BGBl. Nr. 70/1985 wurde auch hier nicht gelesen.
3. **§ 120.** Verschmelzung: übernehmende; Spaltung (Neugründung und Aufnahme): übertragende; Umwandlung: umzuwandelnde Gesellschaft, alles richtig. Abs 4 analog für Z 3 bis 5 trägt: OGH 6Ob39/07i, RS0121901: »§ 120 Abs 4 JN ist analog auf nachträgliche Änderungen der für die Zuständigkeitsanknüpfung maßgebenden Sachverhalte in den in § 120 Abs 1 Z 3 bis 5 JN (§ 120 Abs 5a JN) bezeichneten Angelegenheiten anzuwenden.« Wien und Graz werden im Modul nicht benannt. In den GmbHG-, UGB- und UmgrStG-Modulen fand die Suche keinen Widerspruch.
4. **§§ 120a, 117, 118, 119.** § 120a mit `offen` bei zwei Gerichtshöfen ist vertretbar. RS0046921 und RS0046212 im Volltext gelesen, sie tragen (Befund 11). Bergbücher vollständig; Landtafel-Grenze 30. April/1. Mai 2022 richtig. Graz: Befund 8. § 119: Die Verweisregel ist § 139 GBG 1955, die Seite trägt nicht (Befund 1). Das GBG 1871 wurde nicht gelesen; es kommt darauf nicht an.
5. **§ 116.** Aufhebung mit Beginn des 1. Jänner 1939 am Text bestätigt (`NOR12024613`). Das Ergebnis für heute ist nicht richtig (Befund 2).
6. **§§ 121, 122.** Alt: „Die Beglaubigung von Unterschriften, die Vidimirung von Abschriften und die gerichtliche Aufnahme letztwilliger Anordnungen können von jedem Bezirksgerichte vorgenommen werden.“ Neu: „Die Beglaubigung von Unterschriften und die Vidimirung von Abschriften können von jedem Bezirksgerichte vorgenommen werden.“ Die §§ 581 und 582 ABGB führt das RIS zum 31. Juli 2026, heute nicht mehr. `ABGB.Testierfaehigkeit` nennt nur noch den Notar; kein Widerspruch in ABGB/ oder Fragen/ gefunden. § 122: Befund 3.
7. **§ 16.** Abs 1 und 2 richtig gerechnet, Inkrafttreten 1. Februar 1949 laut RIS. Der Eintrag in `UEBERGANGSPARAGRAPHEN` nennt die beiden richtigen Dokumente.
8. **Fragen.** Firmenbuch: Alle Sätze stimmen (Gericht für Handelssachen am Sitz oder an der Hauptniederlassung; sonst früheste inländische Zweigniederlassung). Beglaubigung: ‚Nein, jedes Bezirksgericht‘ stimmt; Ausweis und Unterschrift vor Gericht passen zu § 188 Abs 1 AußStrG. Testament: Befund 10. Im Gesetz steht der Satz so nicht; er folgt aus der Streichung in § 121 und dem Wegfall der §§ 581, 582 ABGB.
9. **Nicht modelliert.** Die Begründungen tragen. Art. 39 Abs 1: Unter den JN-Dokumenten in `stand/` zeigt nur § 8a die BGBl. I Nr. 111/2010. Rechtsprechung nachgefragt (Justiz ‚Fideikommiss‘, ‚Fideikommissgericht‘, ‚Eheverfahren‘ mit dem Stichtag 1986; VfGH ‚JN §116‘, ‚JN §120‘; VwGH ‚JN §120‘): Nur RS0039999 ändert ein Ergebnis (Befund 2). VwGH 2002/16/0211 (RS zu § 120 Abs 1) betrifft den Umfang der Firmenbuchsachen und ändert nichts.
10. **Ergebnistypen.** Befunde 3 bis 6. `nichtInKraft` bei § 92c für 1983 bis 1985 ist ungenau: Die Bestimmung war eingefügt, aber auf diese Klagen nicht anzuwenden (stammt aus `e5e8a7fb`; kein eigener Befund). `erloeschenBeimTod` reicht nur Eingaben durch. Ein falscher Umkehrschluss oder tote Parameter fielen sonst nicht auf.
11. **Rechtsprechung.**

| Rechtssatz (Gericht, Geschäftszahl) | Einordnung |
|---|---|
| RS0046921 (OGH 5Nd30/61) | passt |
| RS0046212 (OGH 7Nd509/81) | passt; Zitat unvollständig (Befund 11) |
| RS0015711 (OGH 4Nd515/68) | passt |
| RS0046922 (OGH 5Ob91/92) | passt |
| RS0121901 (OGH 6Ob39/07i) | passt |
| RW0001097 (OLG Wien 6R109/24d) | passt |
| RS0133140 (OGH 6Ob229/19y) | passt (nicht Zuständigkeit) |
| RS0115385 (OGH 5Ob123/01a) | passt |
| RS0106074 (OGH 4Nd511/96) | passt |

12. **Vollständigkeit.** 160 Einträge in `stand/`, jeder mit mindestens einem Modul. Lücken in den alten Modulen ohne Schlüssel: Befund 7.
13. **Werkzeuge.** Siehe oben.

## Eigene Mutanten

Keine (Auftrag).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation. BGBl. I Nr. 62/2026 selbst nicht gelesen (Wegfall der §§ 581, 582 ABGB nur an den RIS-Fassungen geprüft). GBG 1871, ursprünglicher Art. XVII § 2, ältere Fassungen von §§ 117, 122 nicht gelesen. BGBl. I Nr. 78/2014 wurde gelesen und bestätigt die Lesart zu Art. 9. Die Entscheidung 5Ob7/21x (im Kopf zu § 121 genannt) nicht gelesen. Ob und welche Fideikommisssachen beim Oberlandesgericht Wien heute noch anfallen können, wurde nicht weiter untersucht.

## Zahl je Klasse

Klasse 1: 2. Klasse 2: 5 (davon 1 Bestand). Klasse 3: 0. Klasse 4: 4.

1. K1: § 119-Fehlerseite ist falsch (§ 139 GBG 1955).
2. K1: § 116 nennt nicht das Oberlandesgericht Wien als Fideikommissgericht.
3. K2: § 122 ohne die Voraussetzung ‚beim Bezirksgericht anzubringen‘.
4. K2: `fakturaGerichtsstand` bejaht allein aus dem Stichtag.
5. K2: § 1 Abs 2 Erlöschensgesetz ohne ‚vorher eingeleitet‘.
6. K2: § 120 Abs 4, 5 ohne Tag.
7. K2 (Bestand): Stellen in alten JN-Modulen weder gerechnet noch begründet.
8. K4: ‚Graz-Ost I‘ gibt es nicht mehr; historischer Name ungenau.
9. K4: Paketbericht in zwei Punkten überholt.
10. K4: Testament-Antwort ohne Notar.
11. K4: RS0046212 unvollständig zitiert.

**Urteil: nach kleinem Fix.**

## Erledigung

Alle elf Befunde wurden am Normtext geprüft und tragen; Befund 9 nur zum Teil (die Tabelle im Bericht zu Paket 4 nannte schon den
31. Dezember 1985).

1. § 119: Fehlerseite gelöscht (ohne Weiterleitung), Verweise entfernt, § 139 GBG 1955 im Modulkopf, Dokument in `stand/`.
2. § 116: Instanz ‚Oberlandesgericht Wien‘ nach Erlöschensgesetz §§ 21, 22, StGBl. Nr. 188/1945 und § 5 Abs 1 1. BRBG; die Zeit der Zweiten
   Kriegsmaßnahmenverordnung bleibt offen, ab dem 1. Jänner 2000 zählt, von wann der Sachverhalt stammt.
3. § 122: Eingabe, ob die Sache vor das Bezirksgericht gehört.
4. `fakturaGerichtsstand` heißt `fakturaNeueFassung` und sagt nur, welche Fassung gilt; § 88 Abs 2 selbst steht jetzt in
   `ZustaendigkeitErgaenzung.faktura88`.
5. § 1 Abs 2 Erlöschensgesetz: Tag der Einleitung des Verfahrens als Eingabe.
6. § 120 Abs 4 und 5: Tag als Eingabe, vor dem 1. April 2009 `offen`.
7. `@key` in `Zustaendigkeit`; neu `ZustaendigkeitErgaenzung` (§ 49 Abs 2 bis 4, § 54 Abs 1, § 66 Abs 1 Satz 2 und Abs 2, § 81 Abs 2,
   § 88 Abs 2, § 104 Abs 1 Z 1, Abs 2, 4, 5). Vorhandene Funktionen und Signaturen unverändert, kein veröffentlichtes Ergebnis geändert,
   deshalb keine Zeile in CORRECTIONS.md. `stellen.py --streng` vollständig.
8. § 118: Namen der Grazer Gerichte im Kopf richtiggestellt, Konstruktor `zivilrechtssachenGraz`.
9. Paketbericht nachgezogen.
10. Testament-Antwort nennt Notar und Zeugen (§ 583 ABGB).
11. RS0046212 um den zweiten Satz ergänzt. Zusatzfrage 10: § 92c vor 1986 im Doc-Text klargestellt.

**Mutation** (`-j 1`, geänderte Definitionen): 227 gültige Mutanten, 225 getötet, 2 gleichwertig. In `sachlich49` ist die Zuweisung an die
Gerichtshöfe bei einem Fall des § 49 Abs 2 ohne Wirkung. In `fideikommissinstanz` unterscheidet sich der Mutant nur, wenn der Sachverhalt
nach dem Beurteilungstag läge. Im ersten Lauf überlebten in `ZustaendigkeitErgaenzung` fünf weitere Mutanten; ergänzte Beispiele töten sie.

**Offen:** § 88 Abs 2 vor dem 1. Jänner 2007 nicht gelesen; Unionsrecht (EuGVVO) nur als Eingabe; „Graz-Ost I“ nicht am PDF geprüft; kein
Gate, kein Vollbau.


## Gate

Volles Gate am 23. Dezember 2026 auf `5b05cdb5`: alle Spalten 0, auch die Negativkontrollen (sie liefen, weil `verify/test_ris.py` geändert ist).
