# Review MaklerG Paket 1 (`2816b80f..b1f7b4ba`)

Dateipfade relativ zu `AustrianLawLean/`. Gelesen, nicht gebaut und nicht mutiert (Last auf der VM). Vorfassungen und Entscheidungen wurden am RIS nachgelesen, höchstens 1 Abruf je Sekunde.

## Befunde

### Klasse 1: falsches Recht

1. **§ 27 Abs 2 / § 28, `p27/abs2`** (`MaklerG/Versicherungsmakler.lean:144`): `pflicht27` sagt für `.beratung` vor dem 29. 12. 2018 `nein`, für `.dokumentation` 2005 bis 2018 `nein`.
   * § 28 erster Satz verlangt schon in der Stammfassung (`NOR12038540`) „Aufklärung und Beratung des Versicherungskunden“.
   * § 28 Z 1 idF 2005 (`NOR40058541`) verlangt die „Dokumentationspflicht gemäß § 137g GewO 1994“; `geschuldet28 … .dokumentation` sagt dafür `ja`. Das sind zwei entgegengesetzte Antworten im selben Modul.
   * `pflichten27_grenzen` und die Befund-Zeile „Information samt Beratung erst ab 29. 12. 2018“ schreiben das fest.
   * Richtig: Beratung `ja` in allen Fassungen (über § 28 Satz 1), Dokumentation ab 15. 1. 2005 `ja`. `.information` vor 2005 nicht als `nein` („Aufklärung“ nach § 28 Satz 1), sondern `ja` oder `offen`.
2. **§ 39 Abs 4, `p39/abs4`** (`MaklerG/Personalkredit.lean:256`): `informationspflichtGewo136a` gibt für jeden Vertrag vor dem 20. 11. 2026 `ja`, auch für 1997.
   * Den Abs 4 mit § 136a Abs 1a GewO gibt es erst ab 11. 6. 2010 (`NOR40117825`). Davor (`NOR12038551`, `NOR40021883`) war Abs 4 die Regel „Rechtsbeziehungen unberührt“.
   * Der Modulkopf nennt beide Vorfassungen als gelesen.
   * Richtig: `ja` nur für 11. 6. 2010 bis 19. 11. 2026, davor `offen`; Grenztage testen.
3. **§ 26 Abs 3, `p26/abs3`** (`MaklerG/Versicherungsmakler.lean:122`): `bestimmungenAnwendbar` gibt bei `versvg43Anwendbar = .ja` insgesamt `nein` (Test in `anwendbar_grenzfaelle`).
   * Das Gesetz ist nach dem Wortlaut nur „auf die dort geregelten Fragen nicht anzuwenden“.
   * Richtig: den Ausschluss je Frage führen, oder bei `ja` höchstens `offen`.
4. **§ 39 Abs 2 Z 2, `p39/abs2/z2`** (`MaklerG/Personalkredit.lean:241`): Bei negativer Basis liefert `zinsAnKreditgeber` `some 0`, sagt also: der Kreditnehmer schuldet keine Zinsen.
   * Das folgt nur aus der eigenen Annahme. Negative Basiszinssätze gab es tatsächlich.
   * Richtig: `none` (offen), samt Test.
5. **§ 38 Z 1, `p38/z1`** (`MaklerG/Personalkredit.lean:204`): Z 1 wird auch auf Darlehen angewandt, die kein Kreditinstitut gewährt.
   * Dort kann `kreditinstitutAlsRemittent` nur `false` sein. Dann ist jeder Blankowechsel unzulässig, auch Zug um Zug, und Z 2 läuft leer.
   * Z 1 spricht von „das Kreditinstitut, das das Darlehen gewährt“.
   * Richtig: Z 1 an `vonKreditinstitut` binden. Der Testfall `⟨true, true, false, true, …⟩` setzt einen Remittenten „Kreditinstitut“ bei einem Nicht-Institut voraus.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **Übergangsrecht, ganzes Gesetz** (`MaklerG/Uebergang.lean:33`): Der Satz „Die anderen Module fragen hier … ohne Tag ist die Antwort `offen`, nie das heutige Recht“ ist falsch.
   * Ohne jede Tagesfrage antworten mit heutigem Recht: alle Funktionen in `Allgemein`, `Beendigung`, `Handelsmakler` und `Immobilienmakler` (außer `genannt`/`abweichung18`).
   * Ebenso `massstab`, `nachlassVermindert`, `aufwandsersatz`, die §§ 30, 31 in `Versicherungsmakler` und §§ 33 bis 38, § 39 Abs 2 und 3, § 40 in `Personalkredit`.
   * In `Versicherungsmakler` antworten auch die Funktionen mit Datum ohne Prüfung des Art 3, also für einen Vertrag von 1990.
   * § 34 Abs 2 und § 39 in den Fassungen vor 2010 und 2026 sind nur teilweise datiert.
   * Richtig: Art 3 an den Einstiegen abfragen, oder den Kopf auf das einschränken, was tatsächlich datiert ist, und je Modul „gilt nur für Verträge ab …“ nennen.
7. **§ 15, `p15/abs1/z2`, `z3`, `abs2/z2`, `z3`** (`MaklerG/Beendigung.lean:160`): Funktionen ohne ihren Tatbestand.
   * `.aufAndereArt (some true)` (nur „während der Dauer“) und `.andererMakler .ja (some true)` geben `ja`, ohne dass ein Geschäft zustande gekommen ist.
   * `.anderesGeschaeft` und `.weitergabe` fragen das Zustandekommen ebenfalls nicht.
   * Richtig: ein Feld „Geschäft zustande gekommen“ (samt „mit wem“) in jedem dieser Fälle.
8. **§ 15 / § 14 mit § 31 Abs 1 KSchG** (`MaklerG/Beendigung.lean:173`): `zulaessigNach15` gibt für Verbraucher `ja`, auch wenn die Vereinbarung mündlich ist. Sie ist dann nach § 31 Abs 1 Z 3 KSchG unwirksam, und die Funktion sagt das nicht (nur die Frage erwähnt es).
   * Richtig: Verbraucher und Form als Eingaben (`KSchG.Immobiliengeschaefte.wirksamAbs1`), oder im Docstring und Ergebnisnamen „nur nach § 15“.
9. **§ 23 und § 22, Umkehrschluss ohne ‚nur‘** (`MaklerG/Handelsmakler.lean:157`, `:143`):
   * `haelftigGeschuldet` gibt bei besonderer Vereinbarung, Ortsgebrauch oder Tätigkeit für nur eine Partei `nein`. § 23 sagt dort nichts (eine Vereinbarung kann gerade die Hälfte vorsehen): `offen`.
   * `gebunden (some false) …` gibt `nein`, obwohl § 22 Abs 1 nur den Fall der angenommenen Schlussnote mit Vorbehalt regelt: `offen`.
10. **§ 34 Abs 2 Z 2 vor 2010** (`MaklerG/Personalkredit.lean:130`): `verweisZ2` gibt vor dem 11. 6. 2010 `none`, der Konstruktor `.bwg33Abs2` wird nie erreicht.
    * Die Fassung ist gelesen (`NOR12038546`: § 33 Abs 2 Z 1, 2, 5 BWG), und der Docstring des Konstruktors behauptet die Zuordnung.
    * Richtig: `some .bwg33Abs2`, oder Konstruktor streichen und begründen.
11. **§ 39 Abs 1** (`MaklerG/Personalkredit.lean:219`): `mitgeteilt = none` gibt `nein`, auch wenn der Kreditwerber noch nicht gebunden ist. `none` heißt sonst im Paket „unbekannt“.
    * Richtig: „nie mitgeteilt“ als eigenen Fall führen, `none` gibt `offen`.

### Klasse 3: schwacher Satz oder Test

12. **§ 5 Abs 2 Satz 2** (`MaklerG/Allgemein.lean:167`): `maessigungNebenHerausgabe` hat einen toten Parameter, `maessigung_bleibt_unberuehrt` ist `rfl`, ein Aufrufer fehlt. Streichen und `p5/abs2/satz2` an `maessigung` hängen.
13. **§ 35** (`MaklerG/Personalkredit.lean:158`): `fristLaeuft` gibt auch für Tage vor dem Fristbeginn `true`. Untere Grenze und Test ergänzen.

### Klasse 4: Prosa

14. **§ 39** (`MaklerG/Personalkredit.lean:72`): „vor dem 1. 8. 2002 (Umstellung vom Eskontzinsfuß)“ ist falsch. Die Fassung mit Basiszinssatz (`NOR40021883`) gilt ab 1. 1. 2002. Maßgeblich wäre außerdem der Tag des Kreditvertrags.
15. **Art 3** (`MaklerG/Uebergang.lean:57`):
    * 1 Ob 384/97w fehlt. Der OGH sagt dort: auf vor dem 1. 7. 1996 geschlossene Maklerverträge ist das bisherige Recht anzuwenden, auch wenn sie darüber hinaus fortdauern. Die Entscheidung gehört in den Modulkopf.
    * „Weder das alte noch das neue Recht“ ist zu weit: Es fallen nur die in Abs 5 angeführten Vorschriften und das MaklerG weg. Das ABGB bleibt, und ob das MaklerG nach der Jahresfrist des Abs 3 doch greift, ist eine Auslegungsfrage.
16. **Art 3 Abs 2** (`MaklerG/Uebergang.lean:124`): „Artikel I und II (also das Maklergesetz außer § 30a KSchG)“ ist falsch. Artikel II ändert das KSchG, erfasst sind also auch §§ 30b, 30c und 31 KSchG.
17. **§ 14 Abs 2** (`MaklerG/Beendigung.lean:60`): Als „Spannung“ geführt, obwohl der Text selbst sagt, der Wortlaut bestimme die Folge nicht. Das ist eine Wortlautfrage.
    * Im geänderten `KSchG/Immobiliengeschaefte`, „Nicht modelliert“, steht außerdem ein verunglückter Satz mit zwei Klammern hintereinander.

## Zusatzfragen

### 1. Übergangsrecht

| Regel | Ereignis | Stichtag, Richtung | Grenztage | gerechnet in | Urteil |
|---|---|---|---|---|---|
| Art 3 Abs 1, 2 | Abschluss Maklervertrag | 1. 7. 1996, davor nicht | 30. 6. / 1. 7. | `stammgesetzAnwendbar` | richtig; 1 Ob 384/97w bestätigt |
| Art 3 Abs 3 | Tag der Beurteilung, Verhältnis besteht am 1. 7. 1996 | bis 30. 6. 1997 | 30. 6. / 1. 7. | `altrechtVersicherungsmaklerWeiter` | richtig |
| Art 3 Abs 4 | Vertragserklärung des Verbrauchers | ab 1. 7. 1996 | 30. 6. / 1. 7. | `paragraph30aAnwendbar` | vertretbar (Annahme offengelegt); ohne Aufrufer |
| § 41 Abs 1 (131/2004) | Handlung | 15. 1. 2005 | 14. 1. / 15. 1. | `regime2005` | Anknüpfung ist Annahme, offengelegt; alte Verträge `offen` |
| 28/2010 (§§ 34, 39) | Kreditvermittlungsvertrag | 11. 6. 2010 | 10. 6. / 11. 6. | nur `verweisZ2` | Befunde 2, 10; Übergangsregel der Novelle nicht gelesen |
| § 41 Abs 2 (34/2012) | Handlung | 1. 7. 2012 | 30. 6. / 1. 7. | `regime2012` | wie Abs 1 |
| § 41 Abs 3 (107/2017) | Tag der Beurteilung | bis 2. 1. 2018 | 2. 1. / 3. 1. | `boersegVorbehaltGilt` | richtig |
| § 41 Abs 4 (112/2018) | Handlung | 29. 12. 2018 | 28. 12. / 29. 12. | `regime2018` | Stichtag richtig: BGBl I 112/2018 am 28. 12. 2018 ausgegeben (RIS BGBl authentisch, geprüft) |
| § 41 Abs 5 (24/2023) | Vertragsschluss, Tathandlung | 1. 7. 2023 | 30. 6. / 1. 7. | `regime17a`, `regimeTathandlung` | richtig; Aufteilung als Annahme offengelegt |
| § 41 Abs 6 (36/2026) | Kreditvermittlungsvertrag | 20. 11. 2026 | 19. 11. / 20. 11. | `regimeKredit` | richtig |
| Eskont- zu Basiszinssatz (§ 39) | Kreditvertrag | 1. 1. 2002 | fehlt | nirgends | Befund 14 |

* **Heutiges Recht trotz offenem Übergang:** `vertragNachParagraph34` verlangt ohne Datum alle Angaben. `zinsAnKreditgeber` und `provisionNachVerletzung` haben kein Datum (die Basis ist Eingabe). `informationspflichtGewo136a` ist falsch datiert (Befund 2). Sonst siehe Befund 6.
* **Versicherungsmaklerverträge nach 1997:** Der Wortlaut trägt, dass weder die in Abs 5 genannten Vorschriften noch nach Abs 2 das MaklerG gelten. Er trägt nicht „ohne Recht“: ABGB (Auftrags- und Vertragsrecht) bleibt, § 5 ABGB spricht für die Fortgeltung des bei Abschluss geltenden Rechts, was Abs 3 gerade befristet. Ob die Materialien für solche Dauerverhältnisse ab 1. 7. 1997 das MaklerG meinen, habe ich nicht gelesen (Befund 15).

### 2. §§ 6, 7, 17a
In Ordnung nach Entstehen, Entfall, Teilausfall, Eigengeschäft, Naheverhältnis, Gleichwertigkeit und Erstauftraggeber samt Abs 3, 5, 6 und 7. Die Beweislast (RS0062829, RS0062994) wird nicht gerechnet: non liquet gibt `offen`, nicht „Anspruch bleibt“. Das ist zurückhaltend, nicht falsch. Die ImmMV ist sauber abgegrenzt.

### 3. §§ 8 bis 11, 15
§§ 8 bis 10 in Ordnung. § 11: Frist, Hemmung als Fortlaufshemmung und freie Tage in Ordnung. Die Hemmung wird auch auf Ansprüche des Maklers angewandt, die kein vermitteltes Geschäft voraussetzen (§§ 9, 15); dort bleibt das Ergebnis `offen`. Schriftlichkeit und Höchstdauer stehen nicht in § 15, sondern in §§ 30c, 31 KSchG (Befunde 7, 8).

RS0127104 (8 Ob 68/11z gelesen): Der OGH liest den Wortlaut **teleologisch** („ist dahin zu verstehen“, gestützt auf die Benachrichtigungsobliegenheit und RV 2 BlgNR 20. GP); das Berufungsgericht hatte „hätte erlangen können“ gelesen. Es ist also eine echte Abweichung vom engen Wortsinn, als Spannung vertretbar. Der Text sollte sagen, dass der OGH sie als Auslegung des Wortlauts versteht und die Frage entschieden ist; `rechtzeitig` gibt dort trotzdem `offen`.

### 4. §§ 12 bis 14
§§ 12, 13 und 14 Abs 1 in Ordnung. § 14 Abs 2 mit § 30c KSchG: „angemessen“ und Höchstdauer kumulativ, darüber mit besonderen Umständen `offen`; in Ordnung. RS0062788 (Geltung für die angemessene Zeit) wird nicht gerechnet, nur genannt. Siehe Befund 17.

### 5. Verhältnis zum KSchG
Befund 8 (Schriftform bei § 15). `gesetzlichesLoesungsrecht (some true) .nein = .nein` meint nur §§ 12, 13; Rücktrittsrechte nach §§ 3, 30a KSchG und FAGG stehen unter „Nicht modelliert“, der Funktionsname ist aber weiter als sein Inhalt. § 30c und § 30b sind richtig angebunden. `maessigungMoeglich` liefert dasselbe wie vorher.

### 6. §§ 19 bis 40
Befunde 1 bis 5, 9 bis 11, 13. § 31a: kein Verweisproblem gefunden. Eine gesetzliche Höchstprovision oder Strafe enthalten §§ 33 bis 40 nicht; die Aussage des Berichts stimmt. Zum negativen Basiszinssatz: offen lassen (Befund 4).

### 7. `@nicht-modelliert`
Berechtigt für `art1`, `art3/abs5` bis `abs9`, `p17a/abs4/satz2`, `p17a/abs5/s1`, `p19/abs1/satz2`, `p29/t1/satz1`, `p26/abs4`, `p39/abs5`, `p4/abs2`. Schwach bei `p24/abs1`: „Pflicht ohne Rechtsfolge“ trifft auch auf modellierte Pflichten zu (§ 21, § 27 Abs 3 Satz 3); die Begründung sollte „nur Form einer Buchführung“ lauten. Kein eigener Befund.

### 8. Fragen, Fälle, Webseite
Die drei neuen Fragen und die geänderte sind für Laien richtig und nennen beim § 17a den Geltungsbeginn. `makler_alleinauftrag_vorzeitig` nennt § 31 KSchG; `.ja .ja` setzt auch „vertragswidrig“ voraus, was der Antworttext nur mittelbar sagt. `site/module.md` in Ordnung. Die Liste der geänderten veröffentlichten Ergebnisse deckt die alten Funktionen ab; `dienstwohnung` unbekannt (früher `false`, jetzt `offen`) fällt unter Abs 6, nicht unter die Zeile zu Abs 3, und sollte dort mitgenannt werden.

### 9. Rechtsprechung
* Alle 69 Rechtssätze aus der Vorbereitung kommen in den Modulen vor. Die Vorbereitung enthält je Paragraph nur die ersten 10 Treffer (§ 6: 45, § 7: 23); der Rest ist nicht eingeordnet, das sollte so im Bericht stehen.
* VfGH: nur G168/2024, inhaltlich richtig eingeordnet. VwGH: nur Ro 2025/15/0017 (J01 bis J05), passt.
* 1 Ob 384/97w: gelesen, siehe Befund 15.
* Widerspruch zu einem Rechtssatz: keiner gefunden.

### 10. Häufige Fehler
Befunde 6, 7, 9, 11, 12. Keine gleichnamigen Sätze außerhalb von `MaklerG`. Sätze ohne brechenden Mutanten:
* behalten: `rahmenvereinbarung_unerheblich`, `aufwand_unabhaengig_vom_geschaeft` (Rechtsgehalt aus Satz 2 bzw. 3), `faelligkeit_grenze`;
* streichen: `maessigung_bleibt_unberuehrt`, `maessigung_15_beispiel`, `maklergesetz_novelle_nach_stammfassung` (samt `maklergesetz_kopf_beispiel`, das nur Konstanten wiederholt).

## Werkzeuge
* `stellen.py --streng`: 117/117 Absätze, 182/182 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py`: 0 Fehler, 0 Hinweise (57 Rechtssatz-Zitate geprüft, 3 nicht prüfbar).
* `mutiere.py`: nicht gelaufen (Last); laut Paketbericht 608 Mutanten, 540 gültig, 531 getötet, 9 als gleichwertig begründet. Nicht nachgeprüft. Die Befunde 1 bis 3 und 5 sind durch Testfälle festgeschrieben, die Mutation findet sie nicht.

## Satz für Satz

| §§ | Ergebnis |
|---|---|
| 1 bis 4 | in Ordnung |
| 5 | Befund 12 |
| 6, 7, 8, 9, 10 | in Ordnung |
| 11 | in Ordnung (Anmerkung unter Frage 3) |
| 12, 13 | in Ordnung |
| 14 | Befund 17 |
| 15 | Befunde 7, 8 |
| 16, 17, 17a, 18 | in Ordnung |
| 19, 20, 21, 24, 25 | in Ordnung |
| 22, 23 | Befund 9 |
| 26 | Befund 3 |
| 27, 28 | Befund 1 |
| 29 bis 32 | in Ordnung (Übergang: Befund 6) |
| 33, 36, 37, 40 | in Ordnung |
| 34 | Befund 10 |
| 35 | Befund 13 |
| 38 | Befund 5 |
| 39 | Befunde 2, 4, 11, 14 |
| 41, Art 1, Art 3 | Befunde 6, 15, 16 |
| § 0 | in Ordnung (triviale Sätze, Frage 10) |

## RIS-Schreibfehler (nur genannt)
* § 31a Satz 2: fehlender Punkt nach „§ 44 IO“.
* § 24 Abs 1 Satz 2: Doppelpunkt, wo ein Strichpunkt zu erwarten ist.
* § 39 idF bis 19. 11. 2026 (`NOR40117825`): „4)“ statt „(4)“.

## Eigene Mutanten
Keine (kein Bau erlaubt).

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
* Bau, Gate, Mutation.
* Übergangsbestimmungen in BGBl I 28/2010 selbst; die Materialien zu Art III MaklerG.
* ImmMV, GewO §§ 136a, 137 bis 137h, BWG.
* Rechtssätze über die ersten 10 Treffer je Paragraph hinaus.

## Zahl je Klasse
Klasse 1: 5 · Klasse 2: 6 · Klasse 3: 2 · Klasse 4: 4 (17 Befunde)

1. K1: `pflicht27` verneint Beratung und Dokumentation, die § 28 verlangt.
2. K1: `informationspflichtGewo136a` `ja` schon vor dem 11. 6. 2010.
3. K1: § 26 Abs 3 schließt das ganze Gesetz aus.
4. K1: negative Zinsbasis gibt 0 statt offen.
5. K1: § 38 Z 1 trifft auch Nicht-Kreditinstitute, Z 2 läuft leer.
6. K2: viele Funktionen antworten ohne Übergangsprüfung; Kopf behauptet das Gegenteil.
7. K2: § 15-Fälle ohne „Geschäft zustande gekommen“.
8. K2: § 15 `ja` ohne die Schriftform des § 31 KSchG.
9. K2: §§ 22, 23 `nein` durch Umkehrschluss.
10. K2: BWG-Verweis vor 2010 gelesen, aber nie geliefert.
11. K2: unbekannte Mitteilung gilt als unterlassen.
12. K3: `maessigungNebenHerausgabe` mit totem Parameter und `rfl`-Satz.
13. K3: `fristLaeuft` vor Fristbeginn `true`.
14. K4: falsches Datum der Zinsumstellung (1. 8. statt 1. 1. 2002).
15. K4: 1 Ob 384/97w fehlt; „weder alt noch neu“ zu weit.
16. K4: Art II umfasst auch §§ 30b bis 31 KSchG.
17. K4: § 14 Abs 2 ist keine Spannung; verunglückter Satz im KSchG-Kopf.

## Behebung

Alle 17 Befunde an Normtext oder Entscheidung geprüft und für berechtigt befunden.

1. Behoben. `pflicht27`: Information und Beratung `ja` in allen Fassungen (§ 28 Satz 1 verlangt Aufklärung und Beratung schon in der Stammfassung); Dokumentation = `dokumentationspflicht`, ab 15. 1. 2005 `ja`, davor `offen` (§ 28 nennt sie dort nicht, das verneint sie nicht). Satz `dokumentation27_wie_28`.
2. Behoben. `informationspflichtGewo136a` `ja` nur 11. 6. 2010 bis 19. 11. 2026; Grenztage in `informationspflicht_und_zwingend`.
3. Behoben. Ausschluss je Frage (`frageDortGeregelt`).
4. Behoben. Negative Basis gibt `none`; Test `zinsgrenze_grenzfaelle`.
5. Behoben. Z 1 nur bei `vonKreditinstitut`; Test `unzulaessig38_kein_anspruch`.
6. Behoben. Einstiege fragen den Vertragstag (`Uebergang.nurAbStamm`), Teilbausteine stehen im Modulkopf als „nur ab 1. 7. 1996“; Kopfsatz in `Uebergang` berichtigt; Sätze `vertragstag_*`.
7. Behoben. `Abschluss` als Eingabe in den Fällen des § 15, unbekannt `offen`. § 15 Abs 2 Z 1 verlangt nach dem Wortlaut kein Zustandekommen.
8. Behoben. `zulaessigNach15` nimmt Verbraucher und Form, über `KSchG.Immobiliengeschaefte.wirksamAbs1`; Satz `verbraucher_schriftform_15`.
9. Behoben. `haelftigGeschuldet` und `gebunden` `offen` statt `nein` in den nicht geregelten Fällen.
10. Behoben. `verweisZ2` gibt vor dem 11. 6. 2010 `.bwg33Abs2`.
11. Behoben. `Mitteilung.am`/`.nie`, unbekannt `offen`; Test `mitteilung_grenze`.
12. Behoben. `maessigungNebenHerausgabe` samt zwei Sätzen gestrichen, Schlüssel an `maessigung`.
13. Behoben. Untere Grenze; Test `kreditvermittlung_befristung_grenze`.
14. Behoben. Kopf nennt 1. 1. 2002.
15. Behoben. 1 Ob 384/97w im Modulkopf; Befund in `Uebergang`, `Versicherungsmakler` und Paketbericht enger (ABGB bleibt, Materialien nicht gelesen).
16. Behoben. Art II samt §§ 30b, 30c, 31 KSchG.
17. Behoben. Als Wortlautfrage geführt; verunglückten Satz in `KSchG.Immobiliengeschaefte` berichtigt.

* Zusatzfrage 3 (RS0127104, 8 Ob 68/11z gelesen): Der OGH versteht es als Auslegung des Wortlauts und hat entschieden; `rechtzeitig` folgt der Rechtsprechung, die Wortlautlesart steht als Gegenlesart im Kopf (Satz `verjaehrung_gegenlesart`).
* Zusatzfrage 5: Docstring von `gesetzlichesLoesungsrecht` auf §§ 12, 13 beschränkt.
* Zusatzfrage 7: Begründung zu `p24/abs1` ist „nur Form einer Buchführung“.
* Zusatzfrage 8: `dienstwohnung` unbekannt steht in der Tabelle der geänderten Ergebnisse.
* Zusatzfrage 9: weitere Rechtssätze zu §§ 6 und 7 in `Provision`; der Rest ist nur als Liste gesehen.
* Zusatzfrage 10: die genannten drei Sätze (samt `maklergesetz_kopf_beispiel`) und die nur dafür vorhandenen Konstanten gestrichen.
* `verify/bool_defaults.json` gesenkt (1454 auf 1442).
