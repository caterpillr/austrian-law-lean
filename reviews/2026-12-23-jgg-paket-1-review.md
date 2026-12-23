# Review JGG 1988, Paket 1 (§§ 5 bis 39), Commit ba10727a

Urteil: **nicht reif**. 21 Befunde: Klasse 1: 8, Klasse 2: 8, Klasse 3: 2, Klasse 4: 3.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 19 Abs 4 Z 1, Raub** (`Fragen/Jugendstrafrecht.lean:31`, Satz `frage_raub_mit_siebzehn_und_neunzehn`): Die Antwort nimmt an, Raub sei keine strafbare Handlung gegen Leib und Leben, und sagt, mit 19 falle das Mindestmaß weg. Nach OGH RS0134129 (12 Os 140/21m, gelesen; ebenso 11 Os 90/22b, gelesen) ist Raub in der Begehungsform »Gewalt gegen eine Person« eine strafbare Handlung gegen Leib und Leben. Das Mindestmaß von einem Jahr bleibt also. Richtig: anderes Beispiel oder `tatArt := .ja` mit Ergebnis ein bis zehn Jahre; den Rechtssatz in `JGG/Strafdrohung.lean` aufnehmen. Die Form »Drohung« deckt der Rechtssatz nicht.
2. **§ 39 Abs 1 Z 1, § 37 Abs 1** (`Fragen/Jugendstrafrecht.lean:18`, `beiziehung37`, `JGG/Verteidigung.lean:158`): „ebenso bei Verdacht eines Verbrechens … ab der Information“ muss eine Verteidigung *dabei sein*. § 39 verlangt, dass der Jugendliche „vertreten“ ist. Anwesenheit bei der Vernehmung verlangt § 37 Abs 1 Satz 1 nur in den dort genannten Fällen. Satz 2 knüpft die Vertrauensperson daran, dass er „nicht durch einen Verteidiger vertreten ist“. Richtig: in der Antwort „vertreten sein“; `notwendigNach39 → .verteidiger` als Lesart unter Spannungen begründen oder streichen.
3. **§ 61 StGB** (`JGG/Strafdrohung.lean:51`): „OGH 12 Os 23/23h: § 19 Abs 1 in der Fassung BGBl I 154/2015 ist auf Taten vor seinem Inkrafttreten nicht anzuwenden.“ Das steht dort nicht. 12 Os 23/23h: Weil im Günstigkeitsvergleich das Tatzeitrecht günstiger war, war insgesamt Tatzeitrecht anzuwenden, also § 36 StGB alt statt § 19 Abs 1. 12 Os 107/19f wendet § 19 Abs 1 (Fassung vor BGBl I 105/2019) als günstigeres Urteilszeitrecht ausdrücklich auf Taten ab 1991 an. Beide gelesen. Richtig: Satz ersetzen; `none` vor 2016 als „nicht modelliert“ begründen, nicht als Rückwirkungsverbot.
4. **§ 35 Abs 1 Satz 2** (`uHaftNachVerhaeltnis35`, `JGG/Haft.lean:84`): Für Erwachsene `.ja`, auch bei Missverhältnis (`jggHaft_tabelle`: `uHaftNachVerhaeltnis35 25 25 .ja = .ja`). Nach § 173 Abs 1 Satz 3 StPO ist die Haft auch dann unzulässig. Richtig: außerhalb § 35 „nicht geregelt“.
5. **§ 39 Abs 1** (`notwendig39`, `nichtigkeit39`, `JGG/Verteidigung.lean:90, 99`): Für Erwachsene `some false` bzw. `false`; `jggVerteidigung_verbrechen` behauptet das für ein Verbrechen in der Hauptverhandlung. § 61 Abs 1 Z 4 bis 6 StPO verlangt dort Verteidigung. Richtig: „nicht nach § 39 geregelt“ (`none` oder `Ausgang`). Dasselbe Muster bei `bereitschaftsverteidiger39` (§ 59 Abs 4 StPO).
6. **§ 35 Abs 4** (`festnahmeVerstaendigen35`, `JGG/Haft.lean:177`): Von 2008 bis 2015 antwortet die Funktion `.ja` zur Verständigung u. a. der Jugendgerichtshilfe. Die damalige Fassung (NOR40093030, gelesen) nennt die Jugendgerichtshilfe nicht; sie kam 2016 dazu. Richtig: `none` vor dem 1. Jänner 2016 oder Fassung unterscheiden.
7. **§ 64, Übergang** (`JGG/Zustaendigkeit.lean:50`): „§ 63 und § 64 Abs 1 bis 4: anhängige Verfahren nach dem bisherigen Recht“. § 64 hat keine Absätze, betrifft nur das Stammgesetz 1989 und sagt zur Novelle 2016 nichts. § 63 enthält eine Anhängigkeitsregel nur punktuell (Abs 5 Satz 2, Abs 7). Richtig: Annahme streichen oder als eigene Lesart ohne Gesetzeszitat bezeichnen.
8. **§ 32a Abs 3** (`gerichtPruefPflicht32a`, `JGG/Verfahren.lean:166`): Liefert `false`, wenn informiert wurde. Die Prüfpflicht besteht „ab der ersten Amtshandlung“ immer; vom Ergebnis hängt nur die Ergänzung ab. Richtig: umbenennen in eine Ergänzungspflicht oder den Parameter streichen.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

9. **§ 32 Abs 2 und 4** (`protokollsvermerkZulaessig32`, `mandatsverfahrenZulaessig32`, `JGG/Verfahren.lean:123, 132`): `.ja` („zulässig“) für Erwachsene bzw. ohne Vorbehalt. Das Gesetz verbietet nur; ob Mandatsverfahren oder Vermerk zulässig sind, richtet sich nach der StPO. Richtig: `.nichtGeregelt`.
10. **Übergang, Funktionen ohne Datum**: Der Bericht sagt „Vor dem jeweiligen Tag liefern die Funktionen `none`“. Das stimmt nicht. Ohne Datum antworten u. a. `verfahrensbestimmungFuerJunge` samt `gilt32`, `nichterscheinen32`, `mandats…`, `uHaftNachVerhaeltnis35`, `p170Abs2Anwendbar35`; `enthaftungZwingend35`, `haftverhandlung35`, `haftortAenderungZulaessig36`; `stundenZulaessig`, `geldzahlungVorschlagen8`, `tatausgleichOhneZustimmung` (§ 8 Abs 1, 2, 4 erst seit 2016 in dieser Fassung); `wertstrafe…`, `verfallAbsehen…`; `strafausspruchPflicht15` (§ 15 Abs 1 geändert 2016); `beigebung39`, `bereitschaftsverteidiger39`, `aerztlicheUntersuchung37a`. § 46a Abs 2 nannte 2016 bis 2022 ganz § 32 und § 37 (NOR40177410), 2001 bis 2015 weder § 35 Abs 1b noch § 35a (NOR40016963); § 35 Abs 1b hatte bis 2023 einen anderen Wortlaut. Vor 2000 gelten die heutigen Antworten ebenso. Richtig: Datum mit `gilt`, oder im Dateikopf und Bericht ausdrücklich „nur geltendes Recht“.
11. **§ 5 Z 2 bis 5, Stichtag 1. Jänner 2008** (`jugendDrohung`, `JGG/Strafdrohung.lean:117`): § 63 Abs 4 nennt nur § 5 **Z 7**. Z 2 bis 5 sind seit 1989 wortgleich (NOR12034430 gegen NOR40093021 gelesen; so auch 12 Os 23/25m für Z 4). Die Zeile der Übergangstabelle ist falsch, `none` für 1989 bis 2007 unbegründet (betrifft auch `absehen6`). Richtig: Stammfassung; für Z 7 gesondert (bis 2007 § 42 StGB statt § 191 StPO). Die Altersgrenze war bis 30. Juni 2001 das 19. Lebensjahr. Dazu fehlt überall, dass für geänderte Strafbestimmungen das **Urteil erster Instanz** maßgebend ist (Art 4 Abs 2 BGBl I 19/2001, Art 6 BGBl I 93/2007, Art 7 BGBl I 109/2007, jeweils gelesen).
12. **§ 4 Abs 1** (`jugendDrohung`, `drohung`): Unter 14 wird die allgemeine Strafdrohung ausgegeben. Unmündige sind nicht strafbar. Richtig: `none` oder eigener Ausgang.
13. **§ 37 Abs 3** (`vertrauenspersonInBetracht37`, `JGG/Verteidigung.lean:175`): `.ja` auch für einen tatverdächtigen gesetzlichen Vertreter. § 160 Abs 2 Satz 3 StPO erlaubt den Ausschluss Verdächtiger, von Zeugen und Beteiligten. Die Begründung „nicht modelliert: sinngemäße Anwendung“ trägt nicht. Richtig: Ausschlussgründe als Eingabe. Auch die Laienantwort nennt den Ausschluss nicht.
14. **§ 38 Abs 2 Satz 2** (`bekanntzumachen38`, `JGG/GesetzlicherVertreter.lean:85`): `@key p38/abs2/satz2` wird nicht gerechnet. `Schriftstueck38` hat keinen Fall „Anordnung einer mündlichen Verhandlung“; als `.sonstiges` käme `.nein`. Richtig: eigener Konstruktor oder Funktion. Das `nein` für sonstige Schriftstücke ist mit RS0134901 vertretbar.
15. **Persönlicher Anwendungsbereich ohne Alter**: `geschworeneBesetzung28`, `schoeffenBesetzung28`, `wertstrafeHoechstensZ6`, `verfallAbsehenHoechstensZ6a`, `nachsichtJugend`, `gutachtenGenuegt17b` (für junge Erwachsene seit 18. April 2024 nicht mehr), `sachverstaendigerGenuegt32`, `haftverhandlung35` antworten auch für Erwachsene. Richtig: Alter als Parameter.
16. **§ 35a, § 46a Abs 2** (`konferenz35a`, `JGG/Haft.lean:195`): Der Parameter „Jugendsache“ schließt junge Erwachsene aus (§ 1 Abs 1 Z 4), obwohl § 46a Abs 2 auch § 35a auf sie erstreckt. Richtig: `verfahrensbestimmungFuerJunge` verwenden.

### Klasse 3 (schwacher Satz oder Test)

17. **§ 5 Z 5, 7 und 11**: `zusammenrechnungZ11` und `einteilungsRahmen` runden still ab, während `jugendDrohung` beide Lesarten führt. `einteilungsRahmen` lässt bei Z-4-Drohungen auch die Tagessätze unhalbiert, obwohl Z 7 nur Z 4 ausnimmt; bei Z 2 und 3 werden sie halbiert (`jggRand_z7`).
18. **Grenztests** fehlen für 30. Juni / 1. Juli 2001 (`schuldspruchOhneStrafe12`, `vorbehalt13`, `beendigungZulaessig18`) und für die 2016-Grenze von § 35 Abs 4.

### Klasse 4 (Prosa)

19. **RS0086961** (`JGG/Diversion.lean:39`): betrifft § 8 alter Fassung (vor 2000), steht ohne den Hinweis „alte Rechtslage“.
20. **»…« für Gesetzeswortlaut** im Paketbericht (Lesarten) und in den Spannungen von Strafdrohung, Geltung, Schuldspruch, Haft, Verteidigung, GesetzlicherVertreter. Richtig: „…“.
21. **Verunglückte Doc-Texte**: `jggAbs4_ab_2020` („25 Jahre lebenslang“), `jggEntlassung_ein_monat`, `jggKatalog_tabelle` („Raub mit Todesfolge ist keine; Mord § 75“; § 75 steht nicht im Katalog und wird nicht geprüft).

RIS-Schreibfehler (nur genannt): „des des Landesgerichts“ in § 35 Abs 3.

## Zusatzfragen

1. **Übergang**: Befunde 6, 7, 10, 11. Nicht jede Funktion geht über `Geltung`.

   | Zeile der Berichtstabelle | Prüfung |
   |---|---|
   | 1.1.1989 | stimmt (§ 62 Abs 1) |
   | 1.7.2001 §§ 12, 13, 18 | Datum stimmt (Art 4 BGBl I 19/2001), Ereignis Entscheidung passt; Grenztest fehlt |
   | 1.1.2008 | §§ 6, 7, 29, 33, 35 Abs 4 stimmen (§ 63 Abs 4), § 17 über BGBl I 109/2007; **§ 5 Z 2 bis 5 falsch** (Befund 11); § 35 Abs 4 Inhalt falsch (Befund 6) |
   | 1.1.2016 | stimmt (§ 63 Abs 11); § 5 Z 6a, § 8 Abs 1, 2, 4, § 15 Abs 1 fehlen in Code und Tabelle |
   | 1.1.2020 | stimmt (Abs 12) |
   | 1.6.2020 | stimmt (Abs 13; § 37 nur Abs 1) |
   | 1.9.2023 | stimmt (Abs 14, 15) |
   | 18.4.2024 | stimmt (Abs 18; Versionsdaten im RIS) |

2. **§ 5**: Z 2, 3, 4 stimmen (Altersgrenze 16, lebenslang, 10 bis 20 Jahre). Z 5 stimmt. Beide Rundungen als `Spanne` sind vertretbar; praktisch kommt eine ungerade Monatszahl kaum vor (12 Os 23/25m halbiert 15 Jahre auf siebeneinhalb). Eine Rechtsprechung zur Rundung wurde nicht gesucht. Z 11: Summe und „höhere Drohung“ stimmen; Befunde 12, 15, 17. Nicht behandelt ist das Zusammentreffen nach § 28 StGB mit Taten nach dem 18. Geburtstag (RS0086935 zur alten Altersgrenze liegt im Paketmaterial).
3. **§ 19**: Höchstmaß 15, Mindestmaß, Schwelle 5 Jahre, Deckel 20 und die fünf Gruppen stimmen. § 19 Abs 2 samt Vorfassungen stimmt. § 36 StGB verweist auf § 19; `strafdrohung36 abs1Drohung` bildet Abs 4 nicht ab, der geänderte Kommentar sagt das richtig. Praktisch falsch wird es beim Raub (Befund 1).
4. **§§ 6 bis 8**: „hat“ und „kann“, Angehörigentod, Schuld, 6/20/120 Stunden stimmen; Anschluss an `StPO.Diversion` widerspruchsfrei. Datum siehe Befund 10.
5. **§§ 12 bis 16**: Beginn mit Rechtskraft, 1 bis 3 Jahre, Fristanker und Verschiebung als `offen` stimmen.
6. **§§ 17, 18**: ein Monat, keine Generalprävention, mindestens ein Jahr stimmen. Fallkonferenz alle drei Jahre stimmt. `bewaehrungshelferHoeren18` gibt nur die Eingabe zurück.
7. **§§ 27 bis 34**: Katalog entspricht § 31 Abs 2 Z 2 bis 12 StPO, Besetzungszahlen und § 34 stimmen. Befunde 7, 15. `gemeinsamZuFuehren34` ist nur die Verneinung der Eingabe.
8. **§ 35**: 3 Monate, 1 Jahr, 6 Monate, Haftfristen stimmen. `offen` am Ablauftag ist vertretbar: RS0087040 schließt nur die Verschiebung nach den Fristregeln aus und sagt zum Ablauftag selbst nichts. Befunde 4, 6, 10, 16.
9. **§§ 36 bis 37a**: Aufzeichnung, fünf Jahre, Untersuchungen stimmen. Befunde 2, 13.
10. **§§ 38, 39**: Fristbeginn, Übergang auf den Verteidiger, Verzicht, Kosten, Bereitschaftsverteidiger stimmen für Jugendliche. Befunde 5, 14.
11. **Fragen**: Frage 3 (Ladendiebstahl) stimmt und ist brauchbar. Frage 1: Befunde 2, 13. Frage 2: Befund 1. Keine Doppelung mit `Fragen/JungeErwachsene` gefunden (dort andere Materie nach den Satznamen; nicht im Volltext verglichen).
12. **Nicht modelliert**: Die Begründungen tragen außer bei p37/abs3 (Befund 13). Eingabe wird nur zurückgegeben bei `bewaehrungshelferHoeren18`, `angehoerigeBeiziehbar17c`, `haftortAenderungZulaessig36`. VwGH und VfGH wurden auch in diesem Review nicht abgefragt.
13. **Ergebnistypen**: Befunde 4, 5, 9, 12, 15. Tote Parameter meldet `hinweise` keine.
14. **@key**: Nicht gerechnet: p38/abs2/satz2 (Befund 14). p7/abs1/z1 bis z4 sind nur Paragraphennummern. Sonst wird an den Stellen gerechnet.
15. **Rechtsprechung** (Texte aus dem Paketmaterial; RS0134129 und die drei Entscheidungen aus dem RIS):

    | Nummer | Ergebnis |
    |---|---|
    | RS0103987 | passt (Text aus `JGG/Strafmuendigkeit`); Übertragung auf 16, 18, 21 offengelegt |
    | RS0086923, RS0102161, RS0086955, RS0086946 | passt |
    | RS0134432 | passt; der allgemeinere RS0134129 fehlt (Befund 1) |
    | 12 Os 107/19f, 12 Os 23/25m | passt (keine Mischung der Rechtsschichten) |
    | 12 Os 23/23h | **passt nicht** (Befund 3) |
    | RS0086961 | alte Rechtslage nicht bezeichnet (Befund 19) |
    | RS0086964, RS0087031, RS0087032, RS0087055, RS0087053, RS0120788, RS0109119 | passt als „frühere Fassung“ bzw. Randbemerkung |
    | RS0106273, RS0096655, RS0086993, RS0086990, RS0086998, RS0075175, RS0108372, RS0086987, RS0106210 | passt |
    | RS0134413, RS0086916 | passt |
    | RS0109116, RS0066077, RS0087025, RS0087018, RS0087020 | passt |
    | RS0134882, RS0087040, RS0107397, RS0134901 | passt |

    Spätere Gegenentscheidungen wurden nicht systematisch gesucht. Zu RS0134129 nennt der Rechtssatz eine frühere abweichende Entscheidung (15 Os 122/21m); die spätere Kette reicht bis 13 Os 60/26m.
16. **Widersprüche**: StPO (Befunde 4, 5, 9). Geänderte veröffentlichte Ergebnisse gegen `main`: keine, in `StGB/Strafbemessung` nur ein Kommentar, und der ist richtig. StVG: `pruefe17` liefert für Erwachsene `none`, kein Widerspruch.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `aenderung5` | § 5 Z 2 bis 5 | stimmt |
| `jugendDrohung`, `drohung` | § 5 | Stichtag und Unmündige: Befunde 11, 12 |
| `abs1Drohung`, `abs4Drohung`, `abs4Tat`, `drohung19` | § 19 Abs 1, 4 | stimmt |
| `zusammenrechnung…` | § 5 Z 11, § 19 Abs 3 | stimmt; Rundung Befund 17 |
| `wertstrafeHoechstensZ6`, `verfallAbsehen…`, `nachsichtJugend` | § 5 Z 6, 6a, 9 | Wortlaut stimmt; Alter fehlt (15) |
| `anlassTatZ6b`, `abs2Normen…`, `rechtsfolgeZ10`, `freiheitsentzugZ12`, `giltFuerJunge` | § 5 Z 6b, 8, 10, 12, § 19 Abs 2 | stimmt |
| `einteilungsRahmen`, `abgrenzungsRahmen27` | § 5 Z 7, § 27 Abs 2 | stimmt bis auf Tagessätze (17) |
| `beruecksichtigen14`, `absehen6`, `verstaendigung6`, `gerichtStellt6Ein` | §§ 14, 6 | stimmt |
| `ruecktritt7`, `todZulaesst`, `gerichtStellt7Ein` | § 7 | stimmt |
| `geldzahlung…`, `stundenZulaessig`, `tatausgleich…` | § 8 | Wortlaut stimmt; Datum (10) |
| `schuldspruchOhneStrafe12`, `vorbehalt13`, `probezeit…` | §§ 12, 13 | stimmt |
| `strafausspruch…`, `massnahmenPruefen15`, `zustaendig16` | §§ 15, 16 | stimmt für heute; Datum (10) |
| `beendigungZulaessig18`, `bewaehrungshelferHoeren18` | § 18 | stimmt |
| `pruefe17`, `entlassungskonferenz17a`, `fallkonferenz…`, `einberufer17c`, `angehoerige…` | §§ 17, 17a, 17c | stimmt |
| `gutachtenGenuegt17b`, `sachverstaendigerGenuegt32` | §§ 17b, 32 Abs 5 | Alter fehlt (15) |
| `geschworenengericht27` | § 27 Abs 1 | stimmt |
| `…Besetzung28` | § 28 | Zahlen und „und“ stimmen; Alter fehlt (15) |
| `oertlich29`, `abtrennenZulaessig34`, `gemeinsamZuFuehren34` | §§ 29, 34 | stimmt |
| `nichterscheinen32`, `berichtspflichtUnmuendige32` | § 32 Abs 1, 3 | stimmt; Datum (10) |
| `protokollsvermerk…`, `mandatsverfahren…` | § 32 Abs 2, 4 | Befund 9 |
| `information32a` / `gerichtPruefPflicht32a` | § 32a | stimmt / Befund 8 |
| `verstaendigung…33`, `schulbehoerde…`, `weitereVerstaendigung…` | § 33 | stimmt (Alternativen als Lesart offengelegt) |
| `freizulassen35`, `uHaftUnzulaessigBg35`, `p170Abs2…` | § 35 Abs 1, 1a, 1b | stimmt; Datum (10) |
| `uHaftNachVerhaeltnis35` | § 35 Abs 1 Satz 2 | Befund 4 |
| `enthaftungZwingend35`, `aufrechtUeber…`, `haftfrist…`, `haftverhandlung35` | § 35 Abs 3, 3a | stimmt; Datum und Alter (10, 15) |
| `festnahmeVerstaendigen35` / `konferenz35a` | §§ 35 Abs 4, 35a | Befund 6 / 16 |
| `haftort…`, `zuTrennen36`, `einzelhaft…` | § 36 | stimmt |
| `aufzeichnung36a`, `loeschenSpaetestens36a`, `…Untersuchung37a` | §§ 36a, 37a | stimmt |
| `beiziehung37` / `vertrauenspersonInBetracht37` | § 37 | Befund 2 / 13 |
| `vertreterRecht38`, `akteneinsicht38`, `belehrung…`, `rechtsmittel…`, `fristbeginn…`, `verteidigerHat…`, `zustellverzicht…` | § 38 | stimmt |
| `bekanntzumachen38` | § 38 Abs 2 | Befund 14 |
| `notwendig39`, `nichtigkeit39` | § 39 Abs 1 | für Jugendliche stimmt; Befund 5 |
| `beigebung39`, `bereitschafts…`, `ladung…`, `berichtNach39` | § 39 Abs 2 bis 4 | stimmt |

## Werkzeuge

* `stellen --streng` (zehn Module): 109/109 Absätze, 202/202 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise --nur-fehler` (mit Fragen): 0 Fehler; Rechtssatz-Zitate 1 geprüft, 4 nicht prüfbar.
* `zitate_gate`: 1530 Fehlzitate (Bestand 1581), kein Anstieg.
* `kernlogik`: Bestände unverändert; 2 Warnungen in fremden Dateien (EO, KMG).
* `doppelte-saetze`, `spannung-namen` mit den neuen Modulen: keine Ausgabe.
* `mutiere`: nicht gelaufen (Vorgabe); die Zahlen im Paketbericht sind ungeprüft.

## Satz für Satz

In Ordnung: §§ 6, 7, 12, 13, 14, 16, 17, 17a, 17c, 18, 29, 34, 36, 36a, 37a. Mit Befund: § 5 (10 bis 12, 15, 17), § 8 und § 15 (10), § 17b (15), § 19 (1, 3), § 27 (7), § 28 (15), § 32 (9, 15), § 32a (8), § 33 (in Ordnung), § 35 (4, 6, 10), § 35a (16), § 37 (2, 13), § 38 (14), § 39 (2, 5). §§ 30, 31, 31a: nur nicht modelliert, in Ordnung.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Nichts gebaut; Beweise und Testwerte nur gelesen.
* VwGH und VfGH; Volltextsuchen zu § 35 Abs 3a, § 5 Z 11, § 39 Abs 1 Z 2; zu § 19 Abs 4 nur die Suche zum Raub. Ob weitere Delikte des Laienbeispiels betroffen sind, ist offen.
* Fassung des § 15 bis 2015; ob Art 7 BGBl I 109/2007 auch die bedingte Entlassung nach § 17 erfasst.
* Webseitenerzeugung der Frage-Gruppe.
* Die Grenze von 25 zusätzlichen RIS-Abrufen wurde überschritten (rund 40, je 3 Sekunden Abstand).

## Erledigung

Jeder Befund wurde am Normtext beziehungsweise an der Entscheidung nachgeprüft; alle trugen.

1. RS0134129 und die tragenden Entscheidungen gelesen. Der Rechtssatz steht in `JGG/Strafdrohung`; die Frage rechnet Raub mit Gewalt (`tatArt := .ja`, ein bis zehn Jahre mit 19) und sagt, dass Raub nur mit Drohung nicht geklärt ist (15 Os 122/21m).
2. Die Antwort trennt „vertreten sein“ (§ 39) von der Anwesenheit (§ 37 Abs 1 Satz 1) und nennt die Folgen ohne Verteidiger (§ 39 Abs 2 und 3, § 164 Abs 2 StPO). Der Parameter `notwendigNach39` ist gestrichen.
3. Der Satz zu 12 Os 23/23h ist ersetzt; `none` vor 2016 ist als ‚nicht modelliert‘ begründet.
4. `uHaftNachVerhaeltnis35` liefert `ausgeschlossen`, `nichtGeregelt` oder `offen`, nie ‚zulässig‘.
5. `notwendig39`, `nichtigkeit39`, `beigebung39`, `bereitschaftsverteidiger39` und die übrigen Funktionen zu §§ 36a bis 39 liefern für Erwachsene `nichtGeregelt`.
6. `festnahmeVerstaendigen35` antwortet erst ab 1. Jänner 2016.
7. Die Annahme mit dem Gesetzeszitat ist gestrichen.
8. `gerichtPruefPflicht32a` liefert `nurPruefen` oder `pruefenUndErgaenzen`.
9. `protokollsvermerkZulaessig32` und `mandatsverfahrenZulaessig32` liefern nur `ausgeschlossen`, `nichtGeregelt` oder `offen`.
10. Die Funktionen nehmen den Tag entgegen und liefern vor dem jeweiligen Stichtag `none` (`Geltung.gilt`); `nennt46a` bildet die Fassungen der Aufzählung des § 46a Abs 2 ab. Die Tabelle im Paketbericht ist neu.
11. § 5 Z 2 bis 5 antworten ab 1. Jänner 1989, mit Altersgrenze 19 bis 30. Juni 2001 (`istJugendlichAm`); maßgebend ist das Urteil erster Instanz.
12. Unter 14 liefert `jugendDrohung` `nichtStrafbar` (Altersgruppe aus `Strafmuendigkeit`).
13. `vertrauenspersonInBetracht37` verwendet `StPO.ZeugenvernehmungDurchfuehrung.ausschlussDerVertrauensperson` und kennt `kannAusgeschlossenWerden`; die Laienantwort nennt den Ausschluss.
14. Neuer Konstruktor `anordnungMuendlicheVerhandlung`.
15. Die genannten Funktionen nehmen Alter (und Tag) entgegen; außerhalb des Bereichs `nichtGeregelt`.
16. `konferenz35a` verwendet `jugendOderJunge` (§ 46a Abs 2) statt „Jugendsache“.
17. `zusammenrechnungZ11` und `einteilungsRahmen` führen beide Rundungen (`Spanne`); Tagessätze werden auch bei Z-4-Drohungen halbiert, weil Z 7 nur Z 4 ausnimmt.
18. Grenztests 30. Juni / 1. Juli 2001 und 31. Dezember 2015 / 1. Jänner 2016 ergänzt.
19. RS0086961 ist als alte Rechtslage bezeichnet.
20. Gesetzeswortlaut steht in „…“, auch im Paketbericht.
21. Die drei Doc-Texte sind berichtigt.

Zusatzfrage 2 (Zusammentreffen nach § 28 StGB mit Taten nach dem 18. Geburtstag) steht unter ‚nicht modelliert‘. Gestrichen als reine Eingaberückgaben: `bewaehrungshelferHoeren18`, `angehoerigeBeiziehbar17c`, `haftortAenderungZulaessig36`, `gemeinsamZuFuehren34` (jeweils `@nicht-modelliert` mit Grund).

VwGH und VfGH zu §§ 19, 35, 39 abgefragt: VwGH § 19 ein Treffer (ohne Bedeutung), sonst keine.

Offen: die früheren Fassungen vor den Stichtagen; § 61 StGB-Günstigkeitsvergleich; § 46a Abs 3; Paket 2.

### Mutation nach der Erledigung

941 Mutanten in den zehn Modulen, 237 ungültig (Definition bricht), 704 gültig. Erster Lauf: 668 getötet, 36 überlebt; sieben davon waren Lücken (Alter 14 in `istJugendlichAm` und `vor21`, unbekanntes Alter in `verstaendigungBeendigung33`, § 33 Abs 5 Z 1 oder 2 allein) und sind durch neue Sätze getötet (Nachlauf der drei Module). Stand: 675 getötet, 29 überlebt, alle gleichwertig oder Testdaten:

* 12 vertauschen die Argumente von `Wertung.und` oder `Wertung.oder` (`abs4Tat`, `absehen6`, `ruecktritt7`, `strafausspruchZulaessigWeisung`, `katalog2bis12`, `abtrennenZulaessig34`, `festnahmeVerstaendigen35`, `beigebung39`, `bereitschaftskostenTraegtJugendlicher39`, `vertrauenspersonInBetracht37`, `altersUntersuchung37a`).
* `jugendOderJunge`: `getD .nein` gegen `getD .offen` ist unerreichbar, denn wo `nennt46a` gilt, liefert `verfahrensbestimmungFuerJunge` einen Wert.
* `bereich19` (zwei Mutanten an der Grenze 14): mit 14 greift schon der erste Zweig (Jugendstraftat).
* `geschworenengericht27` (zwei): die Grenze 18 bildet mit den jungen Erwachsenen (18 bis 20) dieselbe Menge.
* 12 ändern Felder der Beispieltat `jggMusterTat`, die das Ergebnis nicht bestimmen.

## Gate

Volles Gate am 23. Dezember 2026 auf `636c4b64`: alle Spalten 0, auch die Negativkontrollen.
