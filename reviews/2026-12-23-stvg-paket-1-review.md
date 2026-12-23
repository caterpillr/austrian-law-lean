# Review StVG Paket 1 (§§ 0 bis 24), `0e8c549d..3f14c35f`

**Urteil: nicht reif.** Die Rechnung trägt weitgehend. Zwei Angaben zur Rechtsprechung sind aber falsch (Befund 1 ins Gegenteil verkehrt, Befund 2 dem falschen Paragraphen zugeordnet), und einige Funktionen geben für Tage vor dem 1. November 2026 neues Recht aus. Alle Korrekturen sind klein bis mittel.

Geprüft wurde nur lesend: kein Build, keine Mutation, kein Gate, keine eigenen Mutanten.

## Befunde

Klasse 1: falsches Recht. Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp. Klasse 3: schwacher Satz oder Test. Klasse 4: Prosa.

1. **Klasse 1, § 24** (`p24/abs3`), `StVG/Verguenstigungen.lean:55` und `:65`. „VwGH 97/20/0076: Ein Recht auf geeignete Vergünstigungen, nicht auf eine bestimmte“ ist das Gegenteil: Das Erkenntnis vom 21. 1. 1999 bezeichnet genau diese Ansicht für die in § 24 Abs 3 genannten Vergünstigungen als »unzutreffend«. Richtig: Bei Vorliegen der Voraussetzungen besteht ein Anspruch auf die genannte Vergünstigung. Auch der behauptete Widerspruch zu 92/01/0040 entfällt, weil 97/20/0076 selbst sagt, jenes Erkenntnis habe andere als die aufgezählten Vergünstigungen betroffen. Befunde, Spannung und eine etwaige Modultabelle anpassen.
2. **Klasse 1, § 4** (`p4/abs1`), `StVG/Aufschub.lean:71`. RL0000166, RS0134296 und RG0000098 ergingen nicht „zu § 133a“, sondern zu § 4 selbst. OLG Linz 26. 2. 2016, 9Bs49/16v: Nach zwei Dritteln stehen auch besondere generalpräventive Gründe dem vorläufigen Absehen nach § 4 nicht mehr entgegen. OGH 28. 2. 2023, 14Os4/23d: Bezugspunkt der generalpräventiven Gegenanzeige nach § 4 Satz 1 ist die Strafe des Verfahrens, § 4 kennt keine Stichtage. OLG Graz 13. 6. 2013, 10Bs153/13w: In schweren Fällen kein Absehen nach § 4 vor der Hälfte. Richtig: als Rechtsprechung zu „besondere Gründe“ in § 4 einordnen, mit der Spannung zwischen Graz und Linz.
3. **Klasse 1, §§ 15b, 15c, 15d, 20a** (`p15b/abs4a`, `p15c/abs5/z5`, `p15d`, `p20a`), `StVG/Vollzugsdaten.lean:211`, `:248`, `:261` bis `:283`, `StVG/Verguenstigungen.lean:102`. `fluchtdatenPflicht`, `drittdatenLoeschfristJahre`, `ersuchenZulaessig`, `betreuungsstelleDarfUebermitteln`, `ersuchenZuBegruenden`, `verweigerungZulaessig`, `gesundheitsdatenZulaessig` und `betreuungDurch` haben kein Datum. Sie geben das Recht der Novelle 2026 auch für frühere Tage aus (§ 15d und § 20a gab es nicht, § 15b Abs 4a und § 15c Abs 5 Z 5 auch nicht). Richtig: über die Weiche führen und vorher `none`.
4. **Klasse 1, § 6 Abs 2** (`p6/abs2`), `StVG/Aufschub.lean:357`. `aufschubNachAbs2Verfahren false false false` ergibt `true`, also Aufschub ohne jedes Verfahren. Der Text verlangt »im Falle eines Verfahrens« über Strafausspruch oder Widerruf. Richtig: Parameter für das anhängige Verfahren ergänzen und testen.
5. **Klasse 1, § 15b Abs 2** (`p15b/abs2`), `StVG/Vollzugsdaten.lean:180`. `andererZweckZulaessig` prüft nicht, ob der andere Zweck »in § 36 Abs. 1 DSG angeführt« ist, und erlaubt damit jeden Zweck. Richtig: diese Voraussetzung als Eingabe aufnehmen.
6. **Klasse 1, § 22 Abs 3** (`p22/abs3/satz1`), `StVG/Verguenstigungen.lean:152`. `formlos` gibt für die Ordnungsstrafverfügung und für jede „sonstige“ Anordnung „ohne förmliches Verfahren und ohne Bescheid“ aus. § 116a verlangt für die Verfügung aber Schriftlichkeit mit Mindestinhalt und nachweisliche Aushändigung. § 10 Abs 1a und § 16a Abs 1 Z 2 setzen Bescheide über Ortsänderungen voraus, und VwGH 95/20/0750 verlangt bei einem subjektiven Recht einen Bescheid. Richtig: „soweit im folgenden nichts anderes bestimmt wird“ als Eingabe führen oder bei `.sonstige` keine Antwort geben, und die Verfügung nach § 116a gesondert behandeln.
7. **Klasse 1, § 1 Z 5** (`p1/z5/satz2`), `StVG/Begriffe.lean:42` und Konstruktor `wiederfestgenommenVorUeberstellung`. RS0087280 und RS0087284 (beide OGH 6. 7. 1972, 9Os53/72) betreffen nicht die „Wiederfestnahme vor der Überstellung“, sondern geflohene Strafgefangene zwischen Festnahme und Wiedereinlieferung. Richtig: Konstruktor und Text entsprechend fassen.
8. **Klasse 1, § 5 Abs 3**, `Fragen/Strafvollzug.lean:94`. Die Antwort an die Schwangere sagt ohne Vorbehalt, der Vollzug sei aufzuschieben. Nach § 5 Abs 3 ist in den dort genannten Fällen (besondere Gefährlichkeit, mehr als drei Jahre mit Fluchtannahme, angeordnete Unterbringung) statt dessen eine Haft zu vollziehen. Richtig: ein Satz dazu.
9. **Klasse 2, § 15a** (`p15a`), `StVG/Vollzugsdaten.lean:118` und `:145`. `insassendatenErlaubt` und `drittdatenErlaubt` kennen die Bindung »für Zwecke des Strafvollzuges« nicht. Richtig: als Voraussetzung führen.
10. **Klasse 2, § 15d Abs 1** (`p15d/abs1`), `StVG/Vollzugsdaten.lean:261`. `ersuchenZulaessig` hat keinen Adressaten. Das Gesetz zählt die ersuchbaren Stellen auf und verlangt, dass sie die Daten rechtmäßig verarbeiten. Sonst ergibt jedes Ersuchen „ja“. Richtig: Adressat und rechtmäßige Verarbeitung als Eingaben.
11. **Klasse 2, § 16 Abs 2 Z 12** (`p16/abs2/z12`), `StVG/Vollzugsgericht.lean:168`, `StVG/VollzugsgerichtSenat.lean:213`. `gericht` und `besetzung` ignorieren »soweit in den §§ 179 und 180 nichts anderes bestimmt wird«. Beim Widerruf wegen neuer Verurteilung entscheidet nach § 179 Abs 2 das dort urteilende Gericht (§ 494a StPO). Richtig: Eingabe ergänzen oder den Fall ausdrücklich ausnehmen.
12. **Klasse 2, § 6 Abs 1 Schlussteil** (`p6/abs1/s1/satz2`), `StVG/Aufschub.lean:338`. Die Verlängerung über ein Jahr gilt nur für die »Förderung des späteren Fortkommens« zur Berufsausbildung. `hoechstdauer` gibt sie für jeden Antrag nach Z 2 (auch Betrieb, Unterhalt, Schadensgutmachung), sobald die Wertung „ja“ ist. Richtig: den Zweck in der Eingabe unterscheiden.
13. **Klasse 2, § 5 Abs 3 Schlussteil**, `StVG/Aufschub.lean:241`. `krankenanstaltErforderlichenfalls` berücksichtigt „erforderlichenfalls“ nicht und ergibt „ja“ auch bei Behandelbarkeit in der Anstalt. Richtig: Erforderlichkeit als Wertung.
14. **Klasse 2, § 6 Abs 1**, `StVG/Aufschub.lean` (Rechtsprechung und Spannung „Ermessen oder Pflicht“). Die Spannung führt nur RS0087418 (OGH 13. 1. 1976, 10Os168/75) an und nennt ihn „zu einer früheren Fassung“, was nicht belegt ist. Das im Modul selbst zitierte OLG Linz 22. 9. 2026, 9Bs222/26z, sagt aber, dass § 6 »anders als« § 5 Abs 2 einen Ermessensspielraum lasse. Richtig: diese aktuelle Gegenstimme nennen und die Lesart „Pflicht“ als strittig kennzeichnen.
15. **Klasse 4, § 7 Abs 3**, `Fragen/Strafvollzug.lean:80`. Der praktische Weg fehlt: Der Antrag allein genügt nicht in jedem Fall; die Anordnung des Vollzugs ist nur unter den Voraussetzungen des § 7 Abs 3 vorläufig zu hemmen. Richtig: ein Satz dazu.
16. **Klasse 4**, `Fragen/Strafvollzug.lean:92`. Die Überschrift „Schwanger und in Haft“ passt nicht, die Frage liegt vor dem Antritt. Richtig: „Schwanger vor dem Haftantritt“.
17. **Klasse 4**, `StVG/Aufschub.lean:14`, `StVG/Strafzeit.lean` („Nicht modelliert“). Das Modul nimmt die Antrittsfrist nicht aus `Strafzeit` (`antrittsfristEnde` wird nicht verwendet, der Antrittstag ist Eingabe), und `Strafzeit` nennt §§ 5 bis 7 noch als nicht modelliert. Richtig: beide Sätze berichtigen.
18. **Klasse 4**, `StVG/Aufschub.lean` (Rechtsprechung). RS0087422 sagt »Finanzstraftäter sind nicht "eigentumsgefährlich".«, ohne „nicht schon deshalb“. RS0087474 (14Os15/89) sagt weder „unverzüglich“ noch „kein anfechtbarer Beschluss“, sondern bezieht die Hemmung nach § 7 Abs 3 auf die Strafantrittsaufforderung. Richtig: getrennt und wortgetreu wiedergeben.
19. **Klasse 4**, Paketbericht und `StVG/Vollzugsgericht.lean:76`. „Materialien nicht gelesen“ lässt sich auflösen (siehe Zusatzfrage 2). Die Übergangstabelle nennt „13 bis 17“ (§ 13a ist unverändert), führt § 17 Abs 2 Z 2 nicht an und erwähnt nicht, dass § 181 Abs 26 für 2014 bei § 16 nur den Abs 3 nennt. Richtig: nachtragen.
20. **Klasse 4**, `StVG/Anstalten.lean:54`. VwGH 2005/06/0072 bejaht den Anspruch auf Erledigung ohne die Schranke „mehr als einjährig“; diese steht in 95/20/0750 und 2003/20/0222. Richtig: trennen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `istStrafurteil`, `istStatus` | §§ 1, 2 | stimmt |
| `strafblockZeit` | § 1 Z 5 Satz 1 | stimmt (über 30 Tage keine Antwort, dokumentiert) |
| `istStrafhaft`, `Haftlage` | § 1 Z 5 Satz 2 | Befund 7 |
| `anrechnungseinheiten`, `bruchteil`, `kuerzer`, `reihung`, `unterbrechenFuerKuerzere` | § 1 Z 5 | stimmt; `anrechnungseinheiten` verzweigt nur die Eingabe |
| `nachRueckkehr`, `beiAuslieferung`, `zeitraumEingehalten` | § 4 | stimmt |
| `aufschubWegenZustand` | § 5 Abs 1 | stimmt |
| `aufschubWegenEntbindung`, `einleitungAufVerlangen`, `aufschubNachAbs2` | § 5 Abs 2 | stimmt, Grenztage von Hand nachgerechnet |
| `haftOhne…`, `haftMit…`, `haftStattStrafe` | § 5 Abs 3 | stimmt |
| `krankenanstaltErforderlichenfalls` | § 5 Abs 3 | Befund 13 |
| `strafgrenzeMonate`, `antragZulaessig`, `grundErfuellt`, `aufschubNachAbs1` | § 6 Abs 1 | stimmt; vereinfacht bei „im Inland“ und „wichtige“ (lit c); „noch nicht im Vollzug“ dokumentiert nicht modelliert |
| `hoechstdauer` | § 6 Abs 1 Schlussteil | Befund 12 |
| `aufschubNachAbs2Verfahren` | § 6 Abs 2 | Befund 4 |
| `weisungenErteilen`, `widerruf` | § 6 Abs 3, 4 | stimmt |
| `zustaendig`, `vorlaeufigHemmen` | § 7 | stimmt |
| §§ 8 bis 10 (`Anstalten`) | §§ 8 bis 10 | stimmt |
| `Vollzugsbehoerden` | §§ 11 bis 15 | stimmt |
| `insassendatenErlaubt`, `drittdatenErlaubt` | § 15a | Befund 9 |
| `andererZweckZulaessig` | § 15b Abs 2 | Befund 5 |
| `fluchtdatenPflicht` | § 15b Abs 4a | Befund 3 |
| Löschfristen | § 15c | stimmt; `drittdatenLoeschfristJahre` Befund 3 |
| `ersuchenZulaessig` u. a. | § 15d | Befunde 3, 10 |
| `rechtswidrigkeit`, `beschwerdeZulaessig`, `aeusserungen`, `aufschiebendeWirkung`, `verfahrensrecht`, `verfahrenshilfeAnwendbar` | §§ 16 bis 17 | stimmt |
| `gericht` | § 16 Abs 2 | Befund 11 |
| `besetzung`, `abstimmung`, übrige Senatsregeln | §§ 18 bis 18d | stimmt bis auf Befund 11 |
| `betreuungDurch`, `datenAnBeigezogene` | § 20a | Befund 3; `datenAnBeigezogene` stimmt |
| `bescheidNoetig`, `formlos`, `muendlichBekanntzugeben`, `schriftlichMitZustellung`, `ausfertigungVerlangbar` | § 22 Abs 3 | Befund 6, sonst stimmt |
| `verguenstigungZuGewaehren`, `kostenersatzCent`, Entziehung | § 24 Abs 1 bis 4 | stimmt |

## Zusatzfragen

1. **Übergangsrecht.** Stichtage und Grenztage der Weiche stimmen (1. 1. 2014, 1. 3. 2023, 1. 1. 2026, 1. 7. 2026, 1. 11. 2026). § 181 hat zwei Absätze (34): einen zum 1. 7. 2026 (§ 17 Abs 2, § 52) und einen zur Novelle 2026; § 18c Abs 7 entfällt. Die Liste der am 1. 11. 2026 geänderten Paragraphen stimmt im Wesentlichen (§ 3 gehört zu `Strafzeit`; Befund 19). Eine Übergangsbestimmung zur Novelle habe ich weder in § 181 noch in den Erläuterungen gefunden. Die Lesart ‚Tag der Entscheidung‘ ist damit vertretbar; die längere Aufschubmöglichkeit nach § 6 wirkt dann auch auf offene Anträge (begünstigend). Lücke der Weiche: Befund 3.
2. **§ 17 Abs 1 Z 4.** Vorfassung: „Z 1 bis 3a, 6, 9, 10 und 12“; neu: „1, 2, 6, 9, 10 und 12“. Die Erläuterungen zur Regierungsvorlage der Strafvollzugsnovelle 2026 nennen nur den neuen Ausnahmefall für Beschwerden gegen das Absehen nach § 4; zum Wegfall von Z 3 und 3a sagen sie nichts. Ein Redaktionsversehen liegt nahe (die Ausnahme für die Nichteinrechnung blieb stehen), ist aber nicht belegt. Als Wortlaut rechnen ist richtig; keine Fehlerseite.
3. **§ 1 Z 5.** Block, Monat/Tage und Reihung sind mit eigenen Beispielen stimmig (6 M 20 T und 4 M 10 T ergeben 10 M 30 T; über 30 Tage keine Antwort). Die Erläuterungen sehen Ersatzfreiheitsstrafen »jedenfalls als letzte«, so rechnet das Modell. `kuerzer` behandelt 30 Tage als weniger als 1 Monat (Folge der Darstellung). Einen Widerspruch zu `Strafzeit` habe ich nicht gefunden.
4. **§ 4.** Rückkehr, Resthöhe, sechs Monate und Abs 2 stimmen; § 133a bleibt getrennt. Die Zuordnung der Rechtssätze ist falsch (Befund 2).
5. **§ 5.** Sechs Wochen (42 Tage einschließlich), ein Jahr (einschließlich), Anschluss nur bei Pflege, Verlangen und Abs 3 stimmen. Abs 2 ist Pflicht (9Bs222/26z). Befunde 8 und 13.
6. **§§ 6, 7.** Dauerstufen, Z 1 bis 3, Fristbeginn, Antrag Dritter, Weisungen, Widerruf, Hemmung und Zuständigkeit stimmen bis auf Befunde 4, 12 und 14. Ob der Aufschub einmalig oder wiederholt zu bewilligen ist, regelt das Modell nicht.
7. **§§ 8 bis 10.** Schwellen 3 und 18 Monate, Steyr/Linz, Ortsänderung und Sperre stimmen. Wohnsitz bei Steyr ist als Lesart gekennzeichnet.
8. **§§ 11 bis 15.** Kein Befund.
9. **§§ 15a bis 15d.** Die Fristen 10, 80, 3 und 5 Jahre und ihr Beginn stimmen (10 Jahre streng, 80 Jahre einschließlich als dokumentierte Lesart). Befunde 3, 5, 9, 10.
10. **§§ 16 bis 18d.** Katalog, Senat und Einzelrichter, drei Jahre, Verfahrenshilfe ab 1. 7. 2026 (davor keine, Aufhebung durch VfGH G133/2024), aufschiebende Wirkung und Stimmenmehrheit stimmen. § 17 enthält keine Abs 3 und 4 mehr. Befund 11.
11. **§§ 20a, 22, 24.** Kostenersatz und Entziehung stimmen. Befunde 1, 3, 6.
12. **Fragen.** Kurz und respektvoll. Haftantritt: Daten richtig, Befund 15. Schwangerschaft: Befunde 8, 16. Anstalt: stimmt; das subjektive Recht auf Entscheidung nach dieser Rechtsprechung setzt teils mehr als ein Jahr voraus, das Beispiel hat zwölf Monate.
13. **Nicht modelliert.** Die Begründungen tragen. Reine Durchreichung: `anrechnungseinheiten`, `ersuchenZuBegruenden` (Verneinung der Eingabe). Die nicht gelesenen Treffer habe ich nur teilweise nachgeholt; der VwGH zu § 22 kann Befund 6 noch schärfen.
14. **Ergebnistypen.** Befunde 3, 4, 6, 10, 11. Tage vor dem 1. 1. 2000 wirken sich bei den Datumsvergleichen nicht aus. Kein Umkehrschluss ohne „nur“ gefunden.
15. **@key.** Gerechnet wird an den geprüften Stellen; unvollständig gerechnet: `p6/abs1/s1/satz2`, `p6/abs2`, `p15b/abs2`, `p15d/abs1`, `p16/abs2/z12`, `p22/abs3/satz1`.
16. **Rechtsprechung.** Siehe Tabelle unten.
17. **Widersprüche.** Zu `Ausgang`, `Vollzugsformen`, `Hausarrest`, `BedingteEntlassung`, `Arbeitsverguetung`, StPO und JGG nichts gefunden; diese Module habe ich nicht vollständig gelesen. `Strafzeit`: Befund 17. Veröffentlichte Ergebnisse gegen `main` sind nicht geändert (neue Module und drei Fragen).
18. **Werkzeuge und Grenztests.** Siehe unten. Grenztests sind weitgehend vorhanden; es fehlen die Fälle zu den Befunden 3 und 4.

## Rechtsprechung

| Nummer | Ergebnis |
|---|---|
| VwGH 97/20/0076 | passt nicht (Befund 1) |
| VwGH 92/01/0040 (Zitat), 97/20/0742, 2005/06/0345, 2009/06/0220, 99/20/0261, 89/01/0048, 0813/79 | passt |
| RL0000166, RS0134296, RG0000098 | passt nicht (Befund 2) |
| RS0087280, RS0087284 | passt nicht (Befund 7) |
| RS0087418 | Text passt, Einordnung unvollständig (Befund 14) |
| RS0087422, RS0087474 | ungenau (Befund 18) |
| RS0087363, RS0143701 | passt |
| OLG Linz 9Bs222/26z (Volltext) | passt, eine Aussage fehlt (Befund 14) |
| RS0087375, RS0087378, RS0087427, RS0132035, RS0119768, RS0087423, RI0000014, RG0000105, RS0124881, RS0087459, RG0000030, RL0000124 | passt |
| RS0087254, RS0087290, RS0087337, RS0087340, RS0087344, RS0128144, RS0087466, RS0087464 | passt |
| RS0087272 | passt, Gegenstand enger (ausländische Auslieferungshaft eines Geflohenen) |
| VwGH 95/20/0750, 2003/20/0222, 2003/20/0275, 2011/01/0233 | passt |
| VwGH 2005/06/0072 | ungenau (Befund 20) |
| VfGH G133/2024, B245/85, B696/86, G13/95 | passt |
| RS0087486 (frühere Fassung), RS0134199, RS0087500, RS0112119, RS0132565, RS0087512, RS0087515, RS0131974, RS0133119, RG0000041, RS0087484 | passt |
| RW0000208 (frühere Fassung), RW0000955, RW0000766, RW0000767 | passt |

Nicht im Modul, aber einschlägig: RS0087424 (§ 6 auch bei Ersatzfreiheitsstrafen), RS0087426 (teilbedingte Strafe), RS0087254 Punkt 2 (Zuständigkeit des Vollzugsgerichts erst ab Strafantritt).

## Werkzeuge

* `tools/stellen.py --streng`: 118/118 Absätze, 286/286 Sätze, 0 Fehler, 0 Warnungen.
* `tools/hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise (ein Rechtssatz-Zitat geprüft, eines nicht prüfbar).
* `verify/zitate_gate.py`: erfolgreich, kein Eintrag zu den neuen Modulen. `verify/kernlogik.py`: keine harten Verstöße.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Mutation: nicht ausgeführt. Laut Paketbericht 641 gültige, 615 getötete, 26 überlebende (als gleichwertig eingestuft); nicht nachgeprüft.

## Satz für Satz

| Paragraph | Ergebnis |
|---|---|
| § 0 | in Ordnung |
| § 1 | Befund 7 |
| § 2 | in Ordnung |
| § 4 | Rechnung in Ordnung, Befund 2 |
| § 5 | Befunde 8, 13 |
| § 6 | Befunde 4, 12, 14 |
| § 7 | in Ordnung, Befunde 15, 18 |
| §§ 8 bis 10 | in Ordnung, Befund 20 |
| §§ 11 bis 15 | in Ordnung |
| § 15a | Befund 9 |
| § 15b | Befunde 3, 5 |
| § 15c | Befund 3 |
| § 15d | Befunde 3, 10 |
| §§ 16, 16a, 17 | Befunde 11, 19 |
| §§ 18 bis 18d | Befund 11 |
| § 19 | in Ordnung |
| § 20a | Befund 3 |
| §§ 20, 21, 23 | in Ordnung |
| § 22 | Befund 6 |
| § 24 | Befund 1 |

RIS-Schreibfehler, nur vermerkt: zweimal Abs (34) in § 181; „entwöhnungsbedüftige“ (§ 6 Abs 1); „Betreuungstellen“ (§ 15d Abs 1).

## Eigene Mutanten

Laut Auftrag keine.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build; dass die Sätze durchlaufen, stützt sich auf den Paketbericht.
* VwGH-Trefferlisten zu § 16 und zu § 22 (über die genannten Erkenntnisse hinaus); Entscheidungen der OLG zur Vollzugsortsänderung.
* Volltext zu RS0087418 (10Os168/75 im RIS nicht gefunden) und die Fassung des § 6 von 1976.
* Die bestehenden Vollzugsmodule und StPO/JGG nur punktuell auf Widersprüche.

## Zahl je Klasse

Klasse 1: 8 (Befunde 1 bis 8). Klasse 2: 6 (9 bis 14). Klasse 3: 0. Klasse 4: 6 (15 bis 20). Zusammen 20.

**Urteil: nicht reif.**

## Erledigung

Jeder Befund wurde am Normtext (RIS) und an den Entscheidungen nachgeprüft; alle 20 tragen. Gebaut wurden nur die geänderten Module und ihre Aufrufer (`--wfail`), kein Gate, kein Vollbau.

| Befund | Erledigung |
|---|---|
| 1 | VwGH 97/20/0076 im Volltext gelesen: Anspruch auf die in § 24 Abs 3 angeführte Vergünstigung; für nicht angeführte offengelassen. Text berichtigt, falsche Spannung gestrichen. Keine Funktion rechnete die falsche Ansicht (`verguenstigungZuGewaehren` kennt keine Wahl der Art). |
| 2 | Die drei Rechtssätze sowie RS0134296 (keine Stichtage) stehen bei § 4; neue Spannung ‚Halbe und zwei Drittel‘ (Art: Gerichte); die besonderen Gründe bleiben Eingabe. |
| 3 | `fluchtdatenPflicht`, `drittdatenLoeschfristJahre`, `ersuchenZulaessig`, `betreuungsstelleDarfUebermitteln`, `ersuchenZuBegruenden`, `verweigerungZulaessig`, `gesundheitsdatenZulaessig`, `betreuungDurch` nehmen den Tag über `Geltung.fassung`. §§ 15d, 20a und § 15b Abs 4a gab es vor dem 1. 11. 2026 nicht; die Fristen des § 15c Abs 5 galten ab dem 25. 5. 2018 schon gleich, außer für die Z 5 (Hausarrest), davor ist nichts gelesen. Grenztage in Sätzen. |
| 4 | `aufschubNachAbs2Verfahren` hat die Eingabe `verfahrenAnhaengig`; ohne Verfahren kein Aufschub nach Abs 2. |
| 5 | `andererZweckZulaessig` verlangt den in § 36 Abs 1 DSG angeführten Zweck als Wertung. |
| 6 | `bescheidNoetig` und `formlos` nehmen ‚anderes bestimmt‘ und ‚subjektives Recht verfolgt‘ als Wertungen; die Ordnungsstrafverfügung (§ 116a) gibt `none`; bei subjektivem Recht offen (VwGH 95/20/0750 gegen den Wortlaut, neue Spannung, Art: Höchstgericht). `ausfertigungVerlangbar` ebenso. |
| 7 | Konstruktor heißt `geflohenBisWiedereinlieferung`; RS0087272, RS0087280, RS0087284 nach ihrem Sachverhalt. Die Aussage zur Wiederfestnahme vor der Überstellung ist gestrichen. |
| 8 | Vorbehalt nach § 5 Abs 3 in der Antwort, in Sätzen geprüft. |
| 9 | `Voraussetzungen.zweckStrafvollzug`, gilt für Insassen- und Drittdaten. |
| 10 | `Adressat` (Aufzählung samt ‚andere Stelle‘ = nach § 15d nein) und rechtmäßige Verarbeitung als Wertung (Lesart: gilt für alle genannten Stellen). |
| 11 | `gericht` und `besetzung` nehmen `abweichendNachP179`; Ergebnis `nachP179` (nur bei Z 12). |
| 12 | `hoechstdauer` nimmt `ZweckZ2`; länger als ein Jahr nur für das spätere Fortkommen (`stvgLaengerAlsEinJahrNurFortkommen`). |
| 13 | `krankenanstaltErforderlichenfalls` nimmt die Erforderlichkeit als Wertung. |
| 14 | Spannung nennt RS0087418 (1976, ohne Aussage zur Fassung) und OLG Linz 9 Bs 222/26z; ‚Pflicht‘ als strittig gekennzeichnet, Gegenlesart `aufschubErmessensLesart`, `stvgErmessenStreitig`. |
| 15 | Satz zu § 7 Abs 3 in der Antwort, in Sätzen geprüft. |
| 16 | Überschrift ‚Schwanger vor dem Haftantritt‘. |
| 17 | Kopftexte in `Aufschub` und `Strafzeit` berichtigt. |
| 18 | RS0087422 wörtlich; RS0087363, RS0143701, RS0087474 getrennt. |
| 19 | Erläuterungen zur Regierungsvorlage 625 BlgNR XXVIII. GP (‚Zu Z 8, 19, 22 und 24‘) gelesen: zum Wegfall der Z 3 und 3a nichts. Übergangstabelle und `Geltung` berichtigt. |
| 20 | VwGH 2005/06/0072 ohne die Jahresschranke, getrennt geführt. |

Zusatzfrage 16: RS0087424 (Ersatzfreiheitsstrafen) und RS0087426 (teilbedingte Strafen) sind einschlägig und stehen bei § 6.

**Geänderte Signaturen:** `aufschubNachAbs2Verfahren`, `hoechstdauer`, `krankenanstaltErforderlichenfalls`, `betreuungDurch`, `bescheidNoetig`, `formlos`, `ausfertigungVerlangbar`,
`andererZweckZulaessig`, `fluchtdatenPflicht`, `drittdatenLoeschfristJahre`, `ersuchenZulaessig`, `betreuungsstelleDarfUebermitteln`, `ersuchenZuBegruenden`, `verweigerungZulaessig`, `gesundheitsdatenZulaessig`,
`gericht`, `besetzung`, Struktur `Voraussetzungen`, Konstruktoren `Gericht.nachP179`, `Besetzung.nachP179`, `Haftlage.geflohenBisWiedereinlieferung`. Neu: `aufschubErmessensLesart`, `ZweckZ2`, `Adressat`.
Keine der geänderten Definitionen wird außerhalb der Module dieses Pakets verwendet. Die Module sind noch nicht veröffentlicht, deshalb keine Zeile in `CORRECTIONS.md`.

**Mutation** (`tools/mutiere.py`, `-j 1`, nur die geänderten und neuen Definitionen): 130 gültige Mutanten; im ersten Lauf 11 Überlebende. Zehn vertauschen nur die Argumente einer symmetrischen Verknüpfung (gleichwertig); einer
(`ausfertigungVerlangbar` bei der Ordnungsstrafverfügung) war eine Testlücke, ergänzt und nachgeprüft. Stand: 120 getötet, 10 gleichwertig.

**Offen:** RS0087254 Punkt 2 (Vollzugsgericht erst ab Strafantritt) ist nicht ergänzt. Ob für Sachen nach § 179 eine Senatsbesetzung gilt, rechnet das Modell nicht. Die Entscheidungen zum subjektiven Recht ergingen zum Rechtszug vor 2014.

## Gate

Volles Gate am 23. Dezember 2026 auf `d0dd4633`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
