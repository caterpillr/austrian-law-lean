# Review GewO 1994 Paket 10 (§§ 365t bis 373i2)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: Zweig gewo-10 gegen main. Nichts gebaut, keine Mutation, kein Gate, nichts geändert.

**Urteil: nicht reif.** § 365z1 ist falsch modelliert, und der Abschnitt „Nicht modelliert“ des Moduls `Aufbewahrung365y` beschreibt großteils Inhalte, die der Text nicht hat. Beides ist örtlich begrenzt, sollte aber nach dem Fix nochmals gelesen werden.

Pfade relativ zu `AustrianLawLean/`.

## Befunde

### Klasse 1: falsches Recht

1. **§ 365z1 Abs 1** (`10007517/p365z1/abs1`), `GewO/Aufbewahrung365y.lean:315-320` (auch Titel Z. 6): `beschwerdepflicht` legt Gewerbetreibenden Pflichten bei Beschwerden „über einen Verstoß gegen die Geldwäschebestimmungen“ auf; nach dem Text nimmt „Das Bundesministerium für Wirtschaft und Arbeit“ Beschwerden „über Versicherungsvermittler“ entgegen, ohne Beschränkung auf Geldwäsche. Richtig: Pflicht des Ministeriums (entgegennehmen, behandeln, beantworten, vermitteln, FMA verständigen); `andererGewerbetreibender` als beliebiger Gewerbetreibender entfällt, Doc und Modulkopf anpassen.
2. **§ 365z Abs 5 Satz 1** (`p365z/abs5/satz1`), `GewO/Aufbewahrung365y.lean:271-277`: Zusatzmaßnahmen und Meldung kommen nur heraus, wenn das Drittland weniger streng ist. Abs 5 knüpft allein daran an, dass die Strategien nach Abs 1 nach dem Recht des Drittlands „nicht zulässig“ sind. Richtig: diese Voraussetzung für Abs 5 streichen (sie gehört zu Abs 3).
3. **§ 370 Abs 1** (`p370/abs1`), `GewO/Verantwortung370.lean:151-156`, Kopf Z. 53: Ohne Geschäftsführer antwortet das Modell stets `vertretungsorgan`. Der Rechtssatz zu VwGH Ra 2021/04/0110 (16. 12. 2024) sagt »das zur Vertretung nach außen berufene Organ der juristischen Person nach § 9 VStG (bzw. allenfalls der nach § 9 Abs. 2 VStG bestellte verantwortliche Beauftragte)«. Richtig: den verantwortlichen Beauftragten als Fall vorsehen oder wenigstens in Kopf und Doc nennen.
4. **§ 366b Abs 5 Satz 1** (`p366b/abs5/satz1`), `GewO/GeldwaescheStrafen366b.lean:193-199`: `bekanntmachung` liefert `mitIdentitaet` ohne Voraussetzung der Rechtskraft und ohne Bezug zum Verstoß. Der Text erfasst nur „Rechtskräftige Entscheidungen“ wegen Verstößen gegen „§§ 365m1 bis 365z Abs. 7“ und gezielte finanzielle Sanktionen. Richtig: beides als Eingabe, sonst keine Bekanntmachung nach dieser Stelle.
5. **§ 371c Abs 1 und Abs 5 Z 2**, `Fragen/Gewerbe.lean:536`: Die Antwort „sie muss zuerst beraten“ nennt nicht, dass „einschlägige noch nicht getilgte Verwaltungsvorstrafen“ die Beratung ausschließen; auch die geringe Bedeutung des Rechtsguts fehlt. Wer vorbestraft ist, liest eine falsche Antwort. Richtig: Vorstrafe in den letzten Satz aufnehmen.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **§§ 365y, 365z**, `GewO/Aufbewahrung365y.lean:96-123`: „Nicht modelliert“ beschreibt anderen Text. Abs 4 ist die Einordnung als öffentliches Interesse (dort steht ‚Verweis auf das geltende Datenschutzrecht‘, das ist Abs 5). Abs 5 ist kein Auskunftskatalog und hat keine Z 1 bis 4. Abs 10 hat keine Z 1 und 2. Abs 11 betrifft die Behördenliste an die Kommission, nicht Statistiken. § 365z Abs 4 Satz 1 betrifft die Unterrichtung der EBA, Abs 4a Satz 1 die Aufsicht über Versicherungsvermittler in Gruppen. Richtig: die Liste aus dem geltenden Wortlaut neu schreiben, erfundene Schlüssel entfernen.
7. **§ 365y Abs 1 Z 2 Satz 2** (`p365y/abs1/z2/satz2`), `GewO/Aufbewahrung365y.lean:172`: Die Betriebspflicht, einer Anforderung der Geldwäschemeldestelle „zu entsprechen, selbst, wenn keine vorherige Meldung gemäß § 365t erstattet wurde“, wird nirgends gerechnet; der Schlüssel `abs1/z2` hängt nur an `umgang`. Richtig: eigene Funktion oder begründet als nicht modelliert führen.
8. **§§ 366, 367**, `GewO/Strafen366.lean:185-194, 196, 263`: Die Schlüssel der Katalogziffern hängen an Texttabellen (`Z366.norm`, `Z367.norm`), die nur Paragraphenangaben zurückgeben; Tatbestände wie die Zeitbedingung in § 366 Abs 1 Z 3b werden nicht gerechnet. Richtig: diese Schlüssel als nicht gerechnet ausweisen (der Modulkopf sagt es nur in Prosa).
9. **§ 367 Z 16** (`p367/z16`), `GewO/Strafen366.lean:473`: `z16Erfuellt` hängt nur an der Rechtzeitigkeit; der Text verlangt auch, dass jemand „ein Gewerbe in einer weiteren Betriebsstätte oder in einem neuen Standort ausübt“. Richtig: die Ausübung als Eingabe.

### Klasse 3: schwacher Satz oder Test

10. **§ 365y Abs 3**, `GewO/Aufbewahrung365y.lean:198`: `auskunftsfaehigNoetig .keine = some false`. Das System muss auch auf die Frage nach einer unbekannten Person Auskunft geben, ‚ob‘ eine Beziehung bestand. Richtig: Ergebnis als Inhalt der Auskunft fassen oder `keine` streichen.
11. **§ 366b Abs 5 Z 1 und 2**, `GewO/GeldwaescheStrafen366b.lean:203, 207`: `aufgeschobenBekanntzumachen` und `anonymZulaessig` geben nur die Eingabe zurück. Richtig: in `bekanntmachung` einbauen oder als Wertung nennen.
12. **§ 373i2 Abs 6 Schlussteil**, `GewO/Amtshilfe373i.lean:209`: Ohne gleichwertige Geheimhaltung folgt `gilt false`. Der Text sagt „zulässig, wenn gewährleistet ist“ und kein ‚nur‘. Richtig: prüfen, ob `nichtGeregelt` passt.
13. **Tests zu § 367**, `GewO/Strafen366.lean:574, 578, 604`: `gastgarten_anzeige`, `weitere_betriebsstaette_anzeige`, `katalog_nennt_die_stelle` prüfen kaum Rechtsgehalt (laut Paketbericht bricht sie kein Mutant). Richtig: mit Befund 9 schärfen oder streichen.

### Klasse 4: Prosa

14. **§ 365y**, `GewO/Aufbewahrung365y.lean:79, 81, 92`, Doc Z. 159: Als Wortlaut angeführte Stellen stehen nicht im Text (‚sofern nicht Vorschriften anderer Bundesgesetze eine längere Aufbewahrungsfrist vorsehen‘, ‚§ 365y Abs 5 Z 3 … die Aufbewahrungsfrist‘, ‚vor Erhalt des Auskunftsersuchens‘). Der Text sagt „sofern nicht nach anderen Bestimmungen eine Verpflichtung zur längeren Speicherung der Daten besteht“ und „vor der Anfrage“; „andere Bestimmungen“ ist weiter als ‚anderes Bundesgesetz‘.
15. **Spannungen**, `GewO/Strafen366.lean:128`, `GewO/Anerkennung373c.lean:99`: „Art: Wortlaut“ steht nicht in der Liste von AGENTS.md; beide Einträge haben keinen Rechtssatz und gehören unter „Wortlautfragen ohne eigenen Rechtssatz“ oder bekommen eine gültige Art.
16. **§ 373f Abs 2**, `GewO/Anerkennung373c.lean:102`: Codename `Fuehren.nach20` im Spannungstext; in Alltagssprache sagen.
17. **§ 367 Z 2**, `GewO/Strafen366.lean:265`: Die Normangabe „§§ 39 Abs 1, 95“ lässt §§ 8 Abs 2 und 3, 9 und 16 Abs 1 weg.
18. **Fehlerseite § 367 Z 49**, `site/fehler/gewo-367-z-49-verweis-155-abs-2.md:23`: BGBl I Nr. 111/2002 enthält Z 49 nicht „in dieser Form“; dort fehlt § 160 Abs 1. Richtig: ‚enthält den Verweis auf § 155 Abs. 2 schon so‘.
19. **Fassung**, `GewO/Strafen366.lean:17, 473-479`: Der Kopf sagt „Vor diesen Tagen gibt das Modul keine Antwort“; `z16Erfuellt`, `z24aErfuellt`, `z25aErfuellt` haben keinen Tag.
20. **§ 373a Abs 5 Z 3 lit d**, `Fragen/Gewerbe.lean:546`: „muss er erst die Antwort abwarten“ verschweigt, dass er nach zwei Monaten ohne Reaktion arbeiten darf.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `meldepflicht`, `trifft`, `meldekanalGenuegt`, `datenZuLoeschen` | § 365t | stimmt |
| `durchfuehrung`, `anordnungErmaechtigt`, `zuVerstaendigen`, `verstaendigungEnde`, `aufschubZulaessig`, `beschwerdeHinweisNoetig`, `aufzuheben`, `anordnungAusserKraft` | §§ 365u, 365v | stimmt (fünf Werktage mit zwei Lesarten) |
| `haftungGutglaeubig`, `schutzpflicht`, `benachteiligungVerboten`, `strafrechtlichGeschuetzt`, `schadenersatz`, `vereinbarungUnwirksam`, `beschwerdeMoeglich`, `anonymVerboten`, `behoerdeUnterrichtet`, `auskunftsersuchenErlaubt`, `rueckmeldungPflicht`, `weitergabe`, `sorgfaltAussetzen` | §§ 365u bis 365x | stimmt; zwei Parameter von `haftungGutglaeubig` sind absichtlich ohne Wirkung |
| `umgang` | § 365y Abs 1, 2 | stimmt; Befunde 7, 14 |
| `auskunftsfaehigNoetig` | Abs 3 | Befund 10 |
| `verwendungErlaubt`, `kundeninformationGenuegt`, `auskunftVerweigerbar` | Abs 6 bis 8 | stimmt |
| `gruppenstrategieNoetig`, `niederlassungsrechtEinzuhalten`, `behoerdeGreiftEin`, `gruppenaustausch`, `schulungPflicht` | § 365z | stimmt |
| `drittlandMassnahme` | § 365z Abs 3, 5 | Befund 2 |
| `beschwerdepflicht` | § 365z1 Abs 1 | Befund 1 |
| `strafrahmen`, `unbefugt`, `industrieAusnahme`, `z6Erfuellt`, `z8Erfuellt`, `z24bErfuellt`, `z367aErfuellt`, `p368Erfuellt`, `datenbekanntgabeRecht`, `trittZurueck` | §§ 366 bis 368 | stimmt |
| `z54Erfuellt` | § 367 Z 54 | stimmt |
| `z16Erfuellt` | § 367 Z 16 | Befund 9 |
| `z24aErfuellt`, `z25aErfuellt` | § 367 Z 24a, 25a | stimmt inhaltlich; Befund 19 |
| `grundHoechstbetrag`, `abs3Massnahmen`, `abs3Strafe`, `vermittlerStrafe`, `absehenZulaessig`, `mussZugaenglichBleiben`, `zuBeruecksichtigen`, `strafregisterauskunft`, `uebertretung366c`, `strafe366c`, `verbandStrafbar` | §§ 366b, 366c | stimmt |
| `bekanntmachung` | § 366b Abs 5 | Befund 4 |
| `verfallZulaessig`, `gfEntlastet`, `inhaberNebenGf`, `filialGfVerantwortlich`, `zustellort`, `verwaltungsuebertretungEntfaellt`, `sonstigeUebertretungNochStrafbar`, `lhDarfRevision`, `zufluss`, `betriebsanlagenUebertretung`, `verwendungZulaessig` | §§ 369 bis 372 | stimmt |
| `strafadressat` | § 370 Abs 1 | Befund 3 |
| `aufforderungNoetig371b`, `fristDreiWochen`, `fristgerecht371b`, `verfolgungUnzulaessig`, `erfasst`, `intensitaetGering`, `ausgeschlossen`, `beratungNoetig` | §§ 371b, 371c | stimmt |
| `beguenstigt`, `darfDienstleisten`, `befaehigungsnachweisEntfaellt`, `verbot`, `strafbestimmung`, `anzeigeNoetig`, `jaehrlichZuErneuern`, `unterlagen`, `pruefpflichtig`, `darfBeginnen`, `behoerdeRechtzeitig` | §§ 373a, 373b | stimmt (`unterlagen` bei Gesellschaften folgt dem Wortlaut von Abs 4 Z 5 Satz 2) |
| `zulaessigeBescheinigung`, `anerkennung`, `nachweisTauglich`, `gleichhaltung`, `wahlrecht`, `entscheidungRechtzeitig`, `unterlagenNachAnhang7`, `titelFuehren`, `bankwesengesetzGilt`, `bescheinigung373h` | §§ 373c bis 373h | stimmt; `titelFuehren` verweist bei ‚Meister‘ ohne weitere Prüfung auf § 20 |
| `ablehnungZulaessig`, `berufsgeheimnis`, `weitergabeZulaessig`, `geheimnisHindertNicht`, `verwendungZulaessig`, `strafverfolgungsAustausch`, `zugangZulaessig` | § 373i2 | stimmt |
| `austauschZulaessig` | § 373i2 Abs 6 | Befund 12 |

## Zusatzfragen

1. **Nicht modelliert.** § 365y Abs 4 und 5 enthalten kein Auskunftsrecht (Befund 6). § 365t Abs 1 Schlussteil ist in `trifft` erfasst. § 365z1 Abs 2, § 366b Abs 8, § 373b Abs 3, § 373c Abs 2 und 4, § 373d Abs 5 und 6, §§ 373i, 373i1: Gründe tragen, keine Betriebspflicht. Die fehlende Betriebspflicht steht in § 365y Abs 1 Z 2 Satz 2 (Befund 7).
2. **Strafen.** Rahmen 3 600, 2 180 und 1 090 Euro, Verfall und Auffangtatbestand stimmen. Z 54 nennt: ohne triftigen Grund, sich eine Tätigkeit besorgen lassen oder dazu veranlassen, obwohl man „wissen mußte“ oder nach Beruf oder Beschäftigung „wissen konnte“, dass der andere nach § 366 Abs 1 Z 1, Z 10 oder § 367 Z 8 übertritt, auch wenn dieser nicht strafbar ist. Die Kundin eines unbefugten Elektrikers ist bei diesen Voraussetzungen erfasst. Die Katalogziffern wurden nicht einzeln gegen RIS auf Vollständigkeit verglichen.
3. **Geldwäschestrafen.** `offen` zwischen zwei mit ‚oder‘ verbundenen Höchstbeträgen ist vertretbar, weil der Text keinen Vorrang nennt. Mangel nur bei der Veröffentlichung (Befunde 4, 11). § 366b regelt keine eigene Verjährung.
4. **Verantwortung.** Dulden und Auswahlsorgfalt stimmen; Lücke beim verantwortlichen Beauftragten (Befund 3). Die Frage zum Geschäftsführer trifft für gewerberechtliche Vorschriften zu.
5. **Beraten statt strafen.** ‚Muss‘ stimmt, Ausschlüsse im Modul vollständig; in der Frage nicht (Befund 5). Ein eigenes Modul zu § 33a VStG wurde nicht gefunden.
6. **Dienstleistung.** Ein-Monats- und Zwei-Monats-Frist stimmen am Grenztag; siehe Befund 20.
7. **Meldung.** Ob der Samstag bei ‚fünf Werktagen‘ zählt, lässt das Modell mit zwei Lesarten offen. Aufbewahrung fünf Jahre stimmt.
8. **Fehlerseiten.** § 367 Z 49: § 155 Abs 2 regelt die Geschäftsordnung, Abs 3 Z 3 das Stillschweigen; schon 2002 falsch verwiesen; Z 43 erfasst Abs 3. Ein Satz ist ungenau (Befund 18). § 373f Abs 2: alter § 20 Abs 2 regelte den ‚Meister‘; BGBl I Nr. 94/2017 hat §§ 20 bis 23 neu gefasst und § 373f nicht geändert; ‚§ 382 Abs 93‘ entspricht der Zählung im geltenden Gesetz. Das Zitat aus § 21 Abs 3 wurde nicht nachgeprüft.
9. **Fragen und Schnittstellen.** Befunde 5 und 20; die übrigen drei tragen ihre Antwort. Doppelte Funktionen zu Paketen 1 bis 9 wurden bei Stichproben (§§ 38, 39, 365o ff) nicht gefunden.
10. **Rechenproben** siehe unten.
11. **Nicht modellierte Stellen:** nur im Modul `Aufbewahrung365y` mangelhaft (Befunde 6, 7); in den übrigen tragen die Gründe.
12. **Ergebnistypen:** Befunde 9, 10, 11, 12.
13. **@key ohne Rechnung:** Befunde 7, 8.
14. **Rechtsprechung** siehe Tabelle.
15. **Übergang:** Vor der gelesenen Fassung `none`; Ausnahmen in Befund 19. Ergebnisändernde Übergangsbestimmungen in §§ 376 ff wurden nicht geprüft.
16. **Werkzeuge** siehe unten.

## Rechtsprechung (Rechtssatztexte, keine Entscheidungsvolltexte)

| Zitat im Modul | passt |
|---|---|
| VwGH Ro 2019/04/0012 (§ 368 als Auffangtatbestand) | ja |
| VwGH Ra 2024/04/0326 (fortgesetztes Delikt) | ja |
| VwGH Ro 2026/04/0085 (§ 367a, Ausweispflicht) | ja |
| VwGH Ra 2021/04/0110 (Vertretungsorgan) | Kern ja, Klammerzusatz fehlt (Befund 3) |
| VwGH Ra 2016/04/0055 | ja |
| VwGH Ra 2020/04/0075 (Insolvenzverwalter) | ja |
| VwGH 2006/04/0187 (Verfall, Parteistellung) | ja |
| VwGH Ra 2017/02/0146 | ja |
| VwGH Ra 2017/04/0087 | ja |
| VwGH 2010/04/0089 | ja |
| VwGH Ra 2024/04/0379 | ja |
| VwGH Ra 2023/04/0021 | ja |
| VwGH Ra 2026/04/0008 | nicht nachgeprüft |

Trefferzahlen (VwGH, nach Norm): § 365t 1 (Ra 2023/04/0269, ändert nichts); §§ 365u, 365w, 365y, 365z, 365z1, 366a, 366b, 366c, 372, 373b, 373f, 373g, 373h, 373i, 373i1, 373i2 je 0; § 371a 5 (nur Trefferliste); § 373 4 (betreffen §§ 373c, 373d); § 373e 1 (VwGH 2001/04/0212, § 373e als Sonderregel für Hochbauten, stimmig).

## Rechenproben

* Meldung: Anordnung vom 25. 8. 2026, sechs Monate: am 25. 2. 2027 wirksam, am 26. 2. außer Kraft.
* Aufbewahrung: Ende 1. 3. 2022: am 1. 3. 2027 aufbewahren, am 2. 3. löschen.
* Strafen: reglementiertes Gewerbe ohne Berechtigung: § 366 Abs 1 Z 1, bis 3 600 Euro.
* Geldwäschestrafe: Umsatz 80 Mio, 10 vH = 8 Mio: eine Strafe von 6 Mio liegt zwischen den beiden Grenzen, `offen`.
* Verantwortung: angezeigter Geschäftsführer: Strafe gegen ihn.
* Beratung: letzte Beratung 1. 1. 2025, Feststellung 25. 12. 2026: innerhalb drei Jahren, ausgeschlossen. Drei Wochen ab 1. 3. 2027: 22. 3.
* Dienstleistung: vollständig 1. 3. 2027: 1. 5. (Samstag) noch nicht, 3. 5. offen, 4. 5. ja.
* Anerkennung: vier Monate ab 1. 3. 2027: 1. 7. 2027.
* Amtshilfe: geschützte Geheimhaltung: `nichtGeregelt`.

## Werkzeuge

* stellen `--streng`: „181/181 Absätze, 393/393 Sätze zugeordnet; 0 Fehler, 0 Warnungen“. Das Werkzeug meldet Schlüssel nicht, die der Text nicht hat (etwa `p365y/abs5/z1`, `p365y/abs2/satz2`); deshalb blieb Befund 6 unbemerkt.
* hinweise: „0 Fehler, 0 Hinweise“, 0 Rechtssatz-Zitate geprüft.
* zitate_gate: 1501 Fehlzitate bei Bestand 1581 (unter Bestand).
* kernlogik: 0 harte Verstöße, eine allgemeine Warnung ohne Bezug zum Paket.
* doppelte-saetze: nur gleiche Satznamen in verschiedenen Namensräumen, unschädlich. spannung-namen: Befund 16.
* mutiere: nicht selbst gelaufen. Laut Paketbericht 1026 Mutanten, 941 gültig, 922 getötet, 19 überlebt, 85 ungültig; nicht nachgeprüft.
* Modulköpfe: jeder Kopf hat einen Abschnitt **Befunde**.

## Satz für Satz

§§ 365t bis 365x: keine Abweichung. § 365y: Befunde 6, 7, 10, 14. § 365z: Befunde 2, 6. § 365z1: Befund 1. §§ 366 bis 368: Befunde 8, 9, 13, 17, 19. §§ 366b, 366c: Befunde 4, 11. §§ 369, 371a, 372, 373: keine Abweichung. § 370: Befund 3. §§ 371b, 371c: Modul stimmt, Frage Befund 5. §§ 373a, 373b: Modul stimmt, Frage Befund 20. §§ 373c bis 373h: Befunde 15, 16. §§ 373i, 373i1: nicht modelliert, Gründe tragen. § 373i2: Befund 12.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation; Vollständigkeit der Kataloge §§ 366, 367 gegen RIS; die langen Gesetzeszitate der Modulköpfe nur teilweise Wort für Wort; Entscheidungsvolltexte; Materialien; §§ 376 ff; Paket 11.

## Zahl je Klasse

Klasse 1: 5. Klasse 2: 4. Klasse 3: 4. Klasse 4: 7.

## Erledigung

Alle 20 Befunde wurden am Normtext nachgeprüft und tragen.

| Befund | Erledigung |
|---|---|
| 1 | `beschwerde`: Pflichten des Ministeriums bei Beschwerden über Versicherungsvermittler, samt Verständigung der FMA; `andererGewerbetreibender` entfallen. |
| 2 | Abs 3 und Abs 5 getrennt: `drittlandAnforderungen` und `drittlandZusatz`; Abs 5 hängt nur an der Unzulässigkeit. |
| 3 | `strafadressat` kennt den verantwortlichen Beauftragten; Rechtssatz mit Klammer zitiert. |
| 4, 11 | `bekanntmachung` verlangt Rechtskraft und erfassten Verstoß oder Ermittlungsmaßnahme und rechnet Aufschub und Anonymität nach Z 1 und 2; die zwei durchreichenden Funktionen sind weg. |
| 5 | Frage nennt Schädigung, Vorstrafe und frühere Beratung als Ausschlüsse. |
| 6 | „Nicht modelliert“ aus dem geltenden Wortlaut neu geschrieben, erfundene Schlüssel entfernt. |
| 7 | Neue Funktion `anforderungZuEntsprechen`. |
| 8 | Nur gerechnete Ziffern tragen @key; die übrigen sind als nicht gerechnet ausgewiesen; § 366 Abs 1 Z 3b ist gerechnet (`z3bErfuellt`). |
| 9, 13 | `z16Erfuellt` hat die Ausübung als Eingabe; zwei Tests geschärft, `katalog_nennt_die_stelle` gestrichen. |
| 10 | `auskunftAufAnfrage` liefert den Inhalt der Auskunft, auch „keine Beziehung im Zeitraum“. |
| 12 | Ohne gleichwertige Geheimhaltung `nichtGeregelt`. |
| 14 | Zitate auf den Wortlaut berichtigt. |
| 15, 16 | Reine Wortlautfragen als Stichpunkte; Codename ersetzt. |
| 17 | Normangabe zu § 367 Z 2 vervollständigt. |
| 18 | Fehlerseite genau gefasst. |
| 19 | `z16Erfuellt`, `z24aErfuellt`, `z25aErfuellt` haben `tag`. |
| 20 | Frage nennt die Zwei-Monats-Frist, mit Beweis. |

Nachgeholt: Kataloge §§ 366 bis 368 und Doc-Texte verglichen (Ergebnis im Paketbericht). Doppelte Satznamen beseitigt (`fassungsgrenzen_…`, `behoerdenfristen_373a`, `aufbewahrung_fuenf_jahre`, `gericht_verdraengt_verwaltungsstrafe`, `nachweise_373d`).

**Offen:** Lesart „welche“ in § 366 Abs 1 Z 3b; § 367 Z 15, 17, 18, 58 nur Vorbehalt; einige Modulköpfe haben mehr als zwei Befund-Zeilen. Gate und Vollbau nicht gelaufen.

**Mutation** der geänderten Definitionen: 87 Mutanten, 76 gültig, 74 getötet, 2 überlebt (vertauschte Argumente, gleichwertig), 11 ungültig.
