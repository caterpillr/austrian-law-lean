# Review AktG Paket 3 (§§ 66a–95)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 24. Dezember 2026, Commit 80da3349a (`git diff main...aktg-3`). Nichts gebaut, keine Mutation, kein Gate; nur gelesen, von Hand nachgerechnet und die Python-Werkzeuge laufen lassen.

**Urteil: nach kleinem Fix.** Befunde: Klasse 1: 5, Klasse 2: 6, Klasse 3: 4, Klasse 4: 6.

## Befunde

### Klasse 1 (falsches Recht)

1. **p78h/abs2/satz1** · `AktG/ZugangsportalVorstand.lean:188` (`aufzufordern78h`): Die Aufforderung folgt aus der ganzen Mängelliste, also auch aus Verstößen gegen § 78f Abs 1 (nicht gleichzeitig, falsche Stelle). § 78h Abs 2 Satz 1 nennt nur „§ 78f Abs. 2 und 3“ samt delegierten Rechtsakten und Verordnungen nach Abs 4. Richtig: nach den Mängeln aus Abs 2 und 3 filtern und die beiden Gegenfälle als Sätze ergänzen. Der Doc-Text („Format und Metadaten“) sagt es schon richtig.
2. **p78b/abs2/satz1, p78b/abs1/satz1, p78d/abs1** · `AktG/VorstandBezuege.lean:285, 313, 437`: `zahlungZulaessig78b`, `abstimmungFaellig78b` und `vorlage78d` haben keinen Parameter ‚börsennotiert‘. Eine nicht börsennotierte AG ohne Politik bekommt `ausgeschlossen` (Zahlung), `ja` (Abstimmung) oder, als große AG, `ausgeschlossen` (bloße Erörterung). Die §§ 78a ff gelten für börsennotierte Gesellschaften (§ 78c Abs 1 Satz 1; die Politik nach § 78a). Richtig: Parameter wie bei `fehlendeAngaben78c`, sonst `nichtGeregelt` bzw. `nein`.
3. **p78b/abs2/satz1 mit p78a/abs8** · `AktG/VorstandBezuege.lean:313`: Jede Entlohnung, die der Politik nicht entspricht, ist `ausgeschlossen`, auch die nach § 78a Abs 8 erlaubte vorübergehende Abweichung, die `abweichungZulaessig78a` im selben Modul rechnet. Richtig: die zulässige Abweichung als Eingabe aufnehmen.
4. **p74/abs2** · `AktG/VorstandVertretung.lean:297` (`wirkungGegenDritte74`), Befund Z. ~74, Spannung Z. 59–62; `AktG/AufsichtsratAufgaben.lean` Befund Z. 78; `Fragen/Gesellschaften.lean:92` (`frage_ohne_zustimmung`): „wissen oder hätte wissen müssen“ (RS0019708, 1975) wird als heutiger Maßstab ausgegeben; die Eingabe `offenkundigOderWissenMuessen` = `ja` genügt. Die im Modulkopf genannte 6Ob35/19v (25. 4. 2019) fasst zusammen, der Vertrag sei schwebend unwirksam, wenn dem anderen Teil die Pflichtüberschreitung »bekannt war oder sich geradezu aufdrängen musste«; bloßes (leichtes) Kennenmüssen reicht danach nicht. Wer ‚hätte nachfragen können‘ bejaht, bekommt einen falschen Alarm. Richtig: Evidenz als Eingabe (nicht ‚Wissenmüssen‘), bloßes Kennenmüssen höchstens `offen` mit einer Spannung (Art: Gerichte), Befunde und Frage entsprechend (‚wussten oder es sich geradezu aufdrängte‘). Dazu: 6Ob35/19v betraf eine Privatstiftung (das sagt der Modulkopf nicht), und die Rechtsfolge ‚schwebend unwirksam‘ (genehmigungsfähig) fehlt.
5. **p95/abs5/z9** · `AktG/AufsichtsratAufgaben.lean:196` über `GmbHG/Aufsichtsrat30h.lean:497`: Die AG-Z 9 erfasst Grundsätze nur für „leitende Angestellte im Sinne des § 80 Abs. 1“. Der übernommene GmbH-Konstruktor heißt `anGeschaeftsfuehrerOderLeitende`; wer ihn für Grundsätze zum Vorstand (in der AG an Stelle der Geschäftsführer) mit `ja` füllt, bekommt `besteht`. Richtig: eigener AG-Fall oder ausdrücklicher Hinweis im Doc (‚ja nur für leitende Angestellte‘) mit Gegenfall.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

6. **p262/abs34 mit p79** · `AktG/VorstandPflichten.lean:103` (`beginn79`), Z. 85: § 79 in der Fassung 2015 gilt für Geschäftsjahre, die nach dem 31. 12. 2015 beginnen. Das Modul antwortet schon ab 20. 7. 2015, auch für Geschäftsjahre davor; der Modulkopf nennt Abs 34, die Funktionen setzen ihn nicht um. Richtig: Geschäftsjahresbeginn als Eingabe, davor `none`.
7. **p78c/abs1/satz2** · `AktG/VorstandBezuege.lean:384–386` (`verlangt78c`): Der Überblick über die Vergütung der „aktuellen und ehemaligen Mitglieder“ wird nur verlangt, wenn `ehemaligeOderVorteile` wahr ist. Ohne Ehemalige entfällt damit auch der Überblick über die aktuellen Mitglieder. Richtig: immer verlangen.
8. **p78/abs1/satz2** · `AktG/VorstandBezuege.lean:178` (`angemessen78`): Dass für Ruhegehälter u. ä. die langfristigen Anreize nicht zählen („sinngemäß“), ist als Lesart fest verdrahtet, ohne `offen`, benannte Gegenlesart oder Satz, der den Unterschied zeigt.
9. **p95/abs6** · `AktG/AufsichtsratAufgaben.lean:268` (`optionenberichtRechtzeitig95`): Die Rückwärtsfrist „spätestens zwei Wochen“ ist als Tagesaddition (`toTag + 14`) von Hand gerechnet, ohne Verschiebung und ohne Gegenlesart. Richtig: nach den Fristregeln des Projekts, am Wochenende oder Feiertag `offen`.
10. **p81/abs1/satz2** · `AktG/VorstandPflichten.lean:359` (`quartaleOhneBericht81`): ‚Quartal‘ ist fest das Kalenderquartal; ob bei abweichendem Geschäftsjahr dessen Quartale gemeint sind, bleibt offen. § 94 Abs 3 wird im selben Paket mit zwei Lesarten und `offen` geführt. Zumindest als Annahme nennen.
11. **p76/abs1** · `AktG/VorstandVertretung.lean:309` (`notbestellung76`): Die Rechtsfolge ‚für die Zeit bis zur Behebung des Mangels‘ kommt weder im Ergebnis noch in einer eigenen Funktion vor.

### Klasse 3 (schwacher Satz oder Bauweise)

12. **§ 13 Abs 6** · `AktG/VorstandBezuege.lean:317`, `AktG/AufsichtsratWahl.lean:195–200`: eigene Werktagsrechnung (`werktag78b`, `naechsterWerktag78b`, `werktagBis87`), obwohl `AktG.FormKonzern.werktag13` auf main dasselbe rechnet. Zusammenführen.
13. **p80/abs1/satz4** · `AktG/VorstandPflichten.lean:265, 286`: `kreditZulaessig80` liest nur `ausdruecklichZugestimmt`; eine länger als drei Monate zurückliegende Zustimmung bleibt folgenlos, wenn der Fall sie nicht selbst vorher mit `vorausZustimmungTraegt80` prüft. Verbinden oder im Doc sagen.
14. **Wiedergabe-Funktionen** · `AktG/AufsichtsratWahl.lean:171` (`reihungBeachtet87`, Listenvergleich), `AktG/ErwerbFinanzierung.lean:265` (`nochVorzuschiessen68`, bloße Differenz), `AktG/VorstandVertretung.lean:293` (`beschraenkungGegenDritte74`, konstant; als Gegenlesart zu Nr. 4 vertretbar).
15. **Grenzfälle zu Nr. 1–3 und 6, 7**: Es fehlen Sätze für: Aufforderung bei Mangel nur nach § 78f Abs 1; nicht börsennotierte AG bei § 78b; erlaubte Abweichung; Geschäftsjahr 2015; Bericht ohne Ehemalige.

### Klasse 4 (Prosa)

16. Alle 14 `###`-Einträge unter `## Spannungen` in den acht Modulen haben keine `**Art:**` und nicht die Felder der Vorlage (`site/build.py` warnt bei jedem). Echte Spannung mit Art: Wortlaut gegen Rechtsprechung zu § 74 Abs 2. Reine Wortlautfragen und GmbH-Unterschiede (z. B. `VorstandVertretung.lean:64`, `AufsichtsratWahl.lean:74`, `AufsichtsratSitzungen.lean:83`, `ZugangsportalVorstand.lean:51`) gehören unter ‚Wortlautfragen‘ oder in die Annahmen.
17. `VorstandBezuege.lean:104, 316` und `AufsichtsratWahl.lean:89`: § 13 Abs 6 sagt nur „Der Samstag ist kein Werktag im Sinn dieses Bundesgesetzes.“ Sonntag und Feiertag sind eine Annahme, nicht dessen Inhalt.
18. `Fragen/Gesellschaften.lean:83`: Die Antwort sagt nicht, was ohne Satzungsregel und Ermächtigung gilt (die Unterschrift allein bindet die AG nicht); die Ermächtigung durch den Aufsichtsrat fehlt, wird aber wenigstens nicht verneint. `:102`: ‚Wir haben 35 %‘ gegen ‚Sie/Ich‘ der übrigen Fragen angleichen; die Verhältniswahl wird nicht erwähnt.
19. `VorstandBezuege.lean`, ‚Nicht modelliert‘ zu § 262: Sammelbereiche (p262/abs15-29, abs35-40) enthalten auch Absätze, die dieses Paket betreffen (Abs 15, 23, 34, 38, 39); die Gleichformel trägt je Stelle wenig. `ErwerbFinanzierung.lean:71` nennt § 262 Abs 29, verweist aber nicht auf § 262 Abs 33, den `AktG.Inhaberaktien` schon rechnet.
20. `AufsichtsratSitzungen.lean:14, 299`: Der Kopf nennt nur § 93 Abs 2 bis 4 als unverändert; `teilnahme93` rechnet Abs 1 Satz 1 und 2 aber ab 2009. Entweder auch dafür die Unverändertheit belegen oder ab 19. 2. 2026 antworten.
21. `AufsichtsratWahl.lean`, `ergaenzung89`: Dass der Vorstand den GmbH-Antragsteller `geschaeftsfuehrer` ausfüllt, steht nicht im Doc.

## Werkzeuge

* `tools/stellen.py --streng` (8 Module): 148/148 Absätze, 326/326 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise; 18 Rechtssatz-Zitate geprüft, 3 nicht prüfbar.
* `verify/zitate_gate.py` (ganzes Repo): 1512 Fehlzitate in 422 Dateien (Bestand 1581), 261 ohne Text übersprungen.
* `verify/kernlogik.py`: 0 harte Verstöße, 2 Warnungen (beide außerhalb des Pakets).
* Doppelte Sätze, Spannung-Namen: keine Treffer.
* `mutiere`: nicht gelaufen (Vorgabe). Der Paketbericht nennt 848 gültige, 773 getötete, 75 überlebende Mutanten; nicht nachgeprüft.

## Satz für Satz (Wortvergleich je Funktion)

‚stimmt‘ heißt: Parameter, und/oder, Ausnahmen, Rechtsfolge und Zahlen mit dem Wortlaut verglichen.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| unterschreitet66a, erfasst66a, ausnahme66a, finanzierungsverbot66a | § 66a Satz 1–3 | stimmt (Satz 3 begrenzt beide Ausnahmen) |
| folge66a | § 66a Satz 4 | stimmt |
| grundTraegt67, voraussetzungen67, kraftlos67, genehmigungZuErteilen67 | § 67 Abs 1–2 | stimmt |
| ersatz67, anzeigeAnDasGericht67 | § 67 Abs 3 ff | stimmt |
| neueUrkunde68, nochVorzuschiessen68 | § 68 | stimmt; letztere bloße Differenz (Nr. 14) |
| scheine69 | § 69 | stimmt |
| alsVorstand85 | § 85 | stimmt |
| mitwirkende71, abweichung71, alsRegel18, alsAkt18, alleDabei71, wirksamVertreten71 | § 71 Abs 1–3 | stimmt |
| wirksamMitErmaechtigung71 | § 71 Abs 2 | stimmt |
| passivvertretung71 | § 71 Abs 2 | stimmt |
| zeichnungFormgerecht72 | § 72 | stimmt |
| maengelAnmeldung73, mangelEinwendbar73 | § 73 | stimmt; nicht eingetragen = nicht geregelt |
| innenGebunden74, beschraenkungGegenDritte74 | § 74 Abs 1, 2 | stimmt |
| wirkungGegenDritte74 | § 74 Abs 2 mit Rspr | Abweichung (Nr. 4) |
| notbestellung76, bestellungWirksam76 | § 76 | Dauer fehlt (Nr. 11); Wirksamkeit stimmt, ohne Zustellung nicht geregelt |
| angemessen78 | § 78 Abs 1 | Lesart zu Satz 2 (Nr. 8) |
| ersatzGrenze78 | § 78 | stimmt |
| verlangt78a, fehlendeAngaben78a, abweichungZulaessig78a | § 78a | stimmt |
| abstimmungFaellig78b | § 78b Abs 1 | j+4 richtig (jedes vierte Geschäftsjahr); börsennotiert fehlt (Nr. 2) |
| wirkung78b | § 78b Abs 1, 2 | stimmt (nicht bindend, nicht anfechtbar) |
| zahlungZulaessig78b | § 78b Abs 2 | Nr. 2, 3 |
| werktag78b, naechsterWerktag78b, veroeffentlichungsfrist78b, maengelVeroeffentlichung78b | § 78b Abs 3 mit § 13 Abs 6 | Frist stimmt; Nr. 12, 17 |
| verlangt78c, fehlendeAngaben78c | § 78c Abs 1, 2 | Nr. 7 |
| datenErlaubt78c, datenNochOeffentlich78c | § 78c Abs 4, 5 | stimmt (zehn Jahre) |
| vorlage78d | § 78d Abs 1, 2 | Nr. 2; KMU-Ausnahme stimmt |
| kmu78d, wirkung78d | § 78d | stimmt (ohne § 221 Abs 3 UGB, offengelegt) |
| zugang78e, zumFirmenbuchEinzureichen78e | § 78e | stimmt samt Ende 9. 1. 2030 |
| anwendbar78f, giltAn, uebermittlungspflicht78f | § 78f Abs 1, § 262 Abs 49 | stimmt |
| formatErfuellt78f, maengel78f, inUrkundensammlung78f | § 78f Abs 2, 3 | stimmt |
| aufzufordern78h | § 78h Abs 2 | Abweichung (Nr. 1) |
| fristEnde78h, zwangsverfahren78h | § 78h | stimmt (vier Wochen, über UGB) |
| verstoss79, anspruch79, nebeneinander79 | § 79 Abs 1, 2 | stimmt; Fassungsbeginn Nr. 6 |
| verjaehrung79 | § 79 Abs 3 | stimmt (drei Monate / fünf Jahre) |
| leitenderAngestellter80, zustimmungsorgan80, uebersteigtMonatsgehalt80, zustimmungNoetig80 | § 80 Abs 1–3 | stimmt (eine Lesart, unter Spannungen offengelegt) |
| kreditZulaessig80, vorausZustimmungTraegt80, maengelZustimmung80, sofortZurueckzuzahlen80 | § 80 | Nr. 13; sonst stimmt |
| empfaenger81, unverzueglich81, maengelBericht81, quartaleOhneBericht81 | § 81 | Nr. 10; sonst stimmt |
| pflichtErfuellt82 | § 82 | stimmt |
| halbesKapital83, einberufungspflicht83 | § 83 | stimmt (genau die Hälfte zählt) |
| vorWahlAbzustimmen87, fehlendeDarlegungen87, nichtBeachtet87, verbundeneAbstimmung87, reihungBeachtet87 | § 87 Abs 1–3 | stimmt |
| minderheitsvertreter87 | § 87 Abs 4 | stimmt |
| werktagBis87, werktagVor87, vorschlagsfrist87, einbeziehbar87 | § 87 Abs 6 | stimmt |
| haeltHoechstdauer87, widerruf87, ersterAufsichtsratEndet87, widerrufErsterAufsichtsrat87, gerichtlicheAbberufung87 | § 87 Abs 7 ff | stimmt (drei Viertel, ein Zehntel) |
| entsendungsrecht88, entsandteZulaessig88, abberufungEntsandter88, gerichtlicheAbberufungEntsandter88 | § 88 | stimmt (ein Drittel; börsennotiert anders) |
| ergaenzung89, antragspflicht89, abberufungGerichtlichBestellter89 | § 89 | stimmt; Nr. 21 |
| anmeldepflicht91 | § 91 | stimmt |
| maengelVorsitz92, zuAnmelden92, maengelNiederschrift92, ohneSitzung92 | § 92 Abs 1, 2 | stimmt |
| vorsitzNachVorstand92 | § 92 Abs 1a | stimmt (zwei Jahre, börsennotiert, Grenztag offen) |
| ausschussBestellbar92, betriebsratImAusschuss92, beschlussfaehig92, stimmabgabeEinzelner92 | § 92 Abs 4, 5 | stimmt |
| pruefungsausschussPflicht92, vorsitzOderFinanzexperte92, maengelPruefungsausschuss92, zusatzbericht92, beizuziehen92 | § 92 Abs 4a | stimmt |
| zuziehung93, teilnahme93, stimmabgabenUeberreichen93 | § 93 | stimmt; Nr. 20 |
| alsVerlangende30i, einberufungspflicht94, sitzungRechtzeitig94, selbsteinberufung94, sitzungspflicht94 | § 94 | stimmt (zwei Wochen; vier Sitzungen mit zwei Lesarten `offen`) |
| berichtsverlangen95, einsichtsrecht95, einberufungHV95, uebertragung95 | § 95 Abs 2–5 Satz 1 | stimmt |
| zustimmungspflichtig95 | § 95 Abs 5 Z 1–12, 14, 15 | Z 9: Nr. 5; sonst stimmt |
| leitendeStellung95 | § 95 Abs 5 Z 13 | stimmt |
| maengelGrenzen95, ohneZustimmungGegenDritte95 | § 95 Abs 5, § 74 Abs 2 | Außenwirkung wie Nr. 4 |
| berichtspflichtiger95, optionenberichtRechtzeitig95 | § 95 Abs 6 | Nr. 9 |
| ausuebungDurchAndere95, beschlussfaehigMitVertretung95 | § 95 Abs 7 | stimmt |

## Rechtsprechung

### Einordnung der Rechtssätze

| Zitat | Gegenstand | passt? |
|---|---|---|
| RS0134737 (OGH 6Ob42/23d) | § 66a | passt |
| RS0049274 | nur erwähnt | nicht gelesen |
| RS0052927 (OGH 1Ob538/95) | Gesamtakt | passt |
| RS0049503 (OGH 4Ob145/83) | gemischte Vertretung | passt |
| RS0019708 (OGH 7Ob46/75) | § 74 Abs 2 | Zitat richtig, Maßstab überholt bzw. enger (Nr. 4) |
| RS0049353 (OGH 6Ob31/85) | Notgeschäftsführer GmbH, „ähnlich“ § 74 Abs 2 AktG | passt als Analogie |
| RS0123687 (OGH 7Ob58/08t) | Bezüge | passt |
| RS0049422 (OGH 9ObA513/88) | Bezüge | passt |
| RS0049423, RS0049436 (OGH 3Ob555/85) | § 79 | passt |
| RS0049357, RS0049365 (OGH 3Ob536/77) | Vorstand | passt |
| RS0122607 (OGH 6Ob20/07w) | Aufsichtsratswahl | passt |
| RS0117440, RS0117442 (OGH 3Ob7/02d) | alte Fassung | passt |
| RS0132800 (OGH 6Ob1/19v) | GmbH | passt, als GmbH |
| RS0130782 (OGH 2Ob35/16k) | Aufsichtsrat | passt |
| RS0049282 (OGH 1Ob514/85) | spricht vom Aufsichtsrat der GmbH | passt mit Hinweis |
| RS0049279 (OGH 2Ob500/52) | Aufsichtsrat | passt |
| RS0049287 (OGH 1Ob374/54) | alt | passt |
| RS0133383 (OGH 6Ob209/20h) | § 95 Abs 5 | passt |
| RS0129740 (OGH 6Ob77/14p) | § 95 | passt |
| RS0029522 (OGH 8ObA276/94) | § 95 | passt (Zitatprüfung; Volltext nicht ganz gelesen) |
| RS0112071 (OGH 1Ob11/99w) | § 95 | passt |

### Volltexte und weitere Abfragen

* OGH 6Ob35/19v: ändert Nr. 4.
* OGH 6Ob209/20h (25. 11. 2020), Rz 38–39: Die Fälle des § 95 Abs 5 sind Beschränkungen nach § 74 Abs 1 und nach außen unwirksam. Bestätigt das Modell.
* Zu § 95 Abs 5 gab die eigene Suche (Aufsichtsrat, Zustimmung, Norm) zwölf Entscheidungstexte, nicht 18; gelesen die tragenden, darunter OGH 6Ob108/21g, 6Ob178/22b, 6Ob77/14p, 1Ob566/95 und OLG Innsbruck 3R58/23p. Keine ändert ein Ergebnis zur Außenwirkung oder zum Katalog.
* VwGH: § 74 und § 87 kein Treffer. § 78: VwGH 87/12/0117 (Burgenländisches Bezügegesetz, nach Titel und Normen nicht einschlägig, nicht gelesen). § 95: sieben Treffer; VwGH 91/17/0134 (25. 9. 1992) und 88/04/0036 (21. 8. 1990) bestätigen `uebertragung95`. VfGH: zu §§ 74, 78, 87, 95 kein Treffer. Kein Ergebnis ändert sich.

## Antworten auf die Zusatzfragen

1. **§§ 66a–69:** Verbot, beide Ausnahmen, Grenze und Folge (Geschäft bleibt wirksam) stimmen. Verbindung zu § 65 und § 52 nur als Verweis/Eingabe, keine Doppelrechnung. Kraftloserklärung §§ 67, 68 stimmt.
2. **Vertretung:** Gesamtvertretung, Satzungsvarianten, Prokurist (Unterschied zur GmbH benannt und als Satz), Passivvertretung stimmen. § 73: eingetragen nur bei Kenntnis einwendbar. § 74 Abs 2: Nr. 4 (Kollusion ist als Wissen mit erfasst). § 76: Antrag eines Beteiligten, Dringlichkeit, Wirksamkeit mit Zustimmung und Zustellung; Dauer fehlt (Nr. 11).
3. **§§ 78–78e:** Ruhebezüge: nur Angemessenheit (Nr. 8); eine nachträgliche Herabsetzung nach dem Ausscheiden ist nicht gerechnet, die gesichteten Rechtssätze zu § 78 (RS0123687, RS0049422 verwendet) tragen dazu nichts, die übrigen nicht gelesen. Politik: j+4 ist richtig. Ablehnung, KMU, zehn Jahre, Ausschluss der Anfechtung stimmen. Zweiter Werktag nach der Hauptversammlung: richtig gerechnet. Abweichung: Nr. 3.
4. **§§ 78f–78h:** Anwendung erst ab 10. 1. 2030 entspricht § 262 Abs 49. Vier Wochen und Zwangsstrafe über das UGB stimmen; Auslöser der Aufforderung: Nr. 1.
5. **§§ 79–83:** Wettbewerbsverbot mit beiden Alternativen, Mandaten und Einwilligung stimmt. § 79 nennt keine zehn Prozent; er verweist auf § 189a Z 2 UGB (dort nicht nachgelesen). Eintritt oder Schadenersatz, drei Monate/fünf Jahre mit Beginn, § 80 (Monatsgehalt, Angehörige, Ausnahmen, Rückzahlung), § 81, § 83 stimmen, bis auf Nr. 6, 10, 13.
6. **§§ 87–91:** Listen-/Einzelwahl, Minderheit, fünfter Werktag, Höchstdauer, drei Viertel, ein Drittel Entsendung, Ergänzung nach drei Monaten (Grenztag offen) stimmen. Zahlen zu Abs 4: je 35 von 100 in zwei Wahlgängen: `besteht`; 40 und 30: zusammen 70 von 200, aber einmal unter einem Drittel: `offen`. Zu `Grundzuege` §§ 86, 90 (Größe, Unvereinbarkeit) kein Widerspruch.
7. **§§ 92–95:** Abkühlzeit zwei Jahre stimmt; § 92 Abs 1a selbst hat keine Ausnahme (die Ausnahme zur Abkühlzeit für die Mitgliedschaft steht in § 86 Abs 4, nicht in diesem Paket). Prüfungsausschuss, Beschlussfähigkeit mit und ohne Vertretung, schriftliche Beschlüsse, vier Sitzungen, Selbsteinberufung, zwei Wochen stimmen. Katalog § 95 Abs 5 Z 1–15 vollständig (Z 13 eigene Funktion). Fehlende Betragsgrenzen: zustimmungspflichtig bzw. bei zwei Grenzen `offen`; keine Außenwirkung. Volltexttreffer: siehe oben, kein geändertes Ergebnis.
8. **Fragen:** Alle drei Sätze werden von den Funktionen gerechnet, sind kurz und mit ‚Sie‘ bzw. ‚Wir‘. `frage_vorstand_allein` lässt den Normalfall offen (Nr. 18), `frage_ohne_zustimmung` gibt falschen Alarm bei bloßem Kennenmüssen (Nr. 4) und gilt nicht ohne Weiteres für Organmitglieder selbst, `frage_minderheit` ist mit ‚Vielleicht‘ ehrlich. Fragen zu Bezügen, Abberufung oder Kredit fehlen (wünschenswert, nicht nötig).
9. **Schnittstellen:** kein Widerspruch zu Grundzuege, Paket 1/2, GmbHG, UGB gefunden. Doppelte Werktagsrechnung (Nr. 12). GmbH-Funktionen werden sinnvoll wiederverwendet; Vorbehalt Nr. 5, 21. Wiedergabe-Funktionen: Nr. 14.
10. **Rechenproben (von Hand):**

| Modul | Fall | Ergebnis |
|---|---|---|
| ErwerbFinanzierung | Nettoaktivvermögen 999 999 < 700 000 + 300 000 | Ausnahme trägt nicht: ausgeschlossen |
| VorstandVertretung | 1 von 2, gesetzliche Vertretung | ausgeschlossen |
| VorstandBezuege | Monatsschaden 10 000 Euro, Rest 36 Monate: × min(36, 24) | 240 000 Euro |
| ZugangsportalVorstand | Aufforderung 1. 4. 2030 + vier Wochen | 29. 4. 2030 |
| VorstandPflichten | Kenntnis 7. 5. 2026: + drei Monate; Verlust 3,5 Mio von 7 Mio | 7. 8. 2026; halbes Kapital erreicht |
| AufsichtsratWahl | Hauptversammlung 17. 6. 2026, fünfter Werktag davor | 10. 6. 2026 |
| AufsichtsratSitzungen | Einberufung 2. 3. 2026 + zwei Wochen | 16. 3. 2026 rechtzeitig, 17. 3. nicht |
| AufsichtsratAufgaben | Investition 501 bei Einzelgrenze 500; Bericht 1. 3., Beschluss 15. 3. | zustimmungspflichtig; rechtzeitig |

11. **Nicht modelliert (acht Module):** Erwerb: § 262 Abs 29 und p67/abs4 (Verweis § 179) tragen; Abs 33-Verweis fehlt (Nr. 19). Vertretung: Prokura/Vollmacht, § 97, Publizität: tragen. Bezüge: DSGVO, Abfertigungshöhe, p78c/abs4/satz1 tragen; p78e/abs2 ist eine Pflicht des Abschlussprüfers ‚ohne Rechtsfolge‘, die Begründung ist dünn (eine Pflichtfunktion wäre möglich); § 262-Sammelzeilen Nr. 19. Zugangsportal: p78f/abs4, p78g, § 24 FBG tragen; bei p78g/abs1/satz2 wird der Übermittlungszeitpunkt nur verwiesen. Pflichten: Berichtsinhalt, Insolvenzantrag, URG tragen; § 262 Abs 34 ist keine Auslassung, sondern Nr. 6. Wahl: Verhältniswahl, p87/abs1/satz1, p88/abs3 tragen. Sitzungen: Aufgabenkatalog p92/abs4a/z4 wäre aufzählbar (Vorbild `aufgaben30g`), ohne Fristen oder Folgen, vertretbar; p93/abs4 trägt. Aufgaben: p95/abs1, Überwachung tragen.
12. **Ergebnistypen:** Schweigen wird durchwegs als `nichtGeregelt` geführt; Ausnahmen davon: Nr. 2 (ausgeschlossen für nicht erfasste Gesellschaften), Nr. 8, 10 (feste Lesart). Keine toten Parameter gefunden; Nr. 13 (getrennte Eingaben), Nr. 14.
13. **@key:** Die verglichenen Schlüssel werden in ihrer Funktion gerechnet; Vorbehalt p95/abs6 (Nr. 9), p78h/abs2/satz1 (Nr. 1).
14. Siehe 9 und Abschnitt Rechtsprechung.
15. **Übergang:** Vor den verwendeten Fassungen antworten die Module mit `none`. § 262 Abs 14, 31, 41, 49 stimmen mit den Stichtagen; Abs 34 ist bei § 79 nicht umgesetzt (Nr. 6); Abs 38, 39 passen zu den Beginndaten.
16. **Werkzeuge:** oben. Fehlende Grenzfälle: Nr. 15. Spannungen ohne ‚Art‘: Nr. 16. Jeder Modulkopf hat verständliche **Befunde**; der zu § 74 ist nach Nr. 4 anzupassen.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation; die `decide`-Sätze sind nicht vom Kernel geprüft, die Zählung der Mutanten nicht nachvollzogen.
* Der Merge von main in den Zweig ist nicht gebaut.
* RS0049274, § 189a Z 2 UGB, VwGH 87/12/0117 und die nicht genannten Treffer der Rechtsprechungssuchen nicht gelesen.
* Frühere Fassungen nicht gegen den Wortlaut verglichen (außer soweit § 262 betroffen ist).
* Keine RIS-Schreibfehler bemerkt.

## Befunde in je einer Zeile

1. K1: § 78h-Aufforderung auch bei Verstoß gegen § 78f Abs 1.
2. K1: §§ 78b, 78d ohne ‚börsennotiert‘.
3. K1: erlaubte Abweichung (§ 78a Abs 8) gilt als unzulässige Zahlung.
4. K1: § 74 Abs 2: Kennenmüssen statt Evidenz; auch in Befunden und Frage.
5. K1: § 95 Abs 5 Z 9 lässt Vorstandsgrundsätze zu.
6. K2: § 262 Abs 34 bei § 79 nicht umgesetzt.
7. K2: Vergütungsüberblick entfällt ohne Ehemalige.
8. K2: Lesart zu § 78 Abs 1 Satz 2 fest verdrahtet.
9. K2: Zwei-Wochen-Rückwärtsfrist von Hand.
10. K2: Kalenderquartal fest verdrahtet.
11. K2: Dauer der Notbestellung fehlt.
12. K3: doppelte Werktagsrechnung.
13. K3: Vorabzustimmung nicht mit der Kreditzulässigkeit verbunden.
14. K3: Wiedergabe-Funktionen.
15. K3: fehlende Grenzfälle.
16. K4: Spannungen ohne Art.
17. K4: § 13 Abs 6 falsch zugeschrieben.
18. K4: zwei Fragen nachschärfen.
19. K4: ‚Nicht modelliert‘ zu § 262.
20. K4: Fassungsangabe zu § 93 Abs 1.
21. K4: Vorstand als ‚geschaeftsfuehrer‘ undokumentiert.

## Erledigung

Stand 24. Dezember 2026, Commit a3ce1a5bb. Alle 21 Befunde wurden am Normtext bzw. an der Entscheidung geprüft und halten.

1. `aufzufordern78h` filtert mit `aufforderungsgrund78h` auf Mängel nach § 78f Abs 2 und 3 samt Vorgaben nach Abs 4; die Gegenfälle stehen in `aufforderung78h_nur_format_und_metadaten`.
2. Alle Funktionen der §§ 78a bis 78e fragen nach der Börsennotierung; sonst `nichtGeregelt` bzw. keine Antwort (`nicht_boersennotiert_78a_bis_e`).
3. `zahlungZulaessig78b` rechnet die zulässige Abweichung über `abweichungZulaessig78a` (`abweichung78b_erlaubt`).
4. `wirkungGegenDritte74` mit drei Stufen und dem Ergebnis `Aussenwirkung74` (`wirkung74_stufen`, `wirkung74_monoton`). 6Ob35/19v (Privatstiftung) nennt im Volltext § 74 Abs 2 AktG und § 20 Abs 2 GmbHG; RS0019708 steht als Spannung (Gerichte). `AktG.AufsichtsratAufgaben` und die Frage sind angepasst.
5. Eigener AG-Fall für Z 9: nur leitende Angestellte, für den Vorstand `nichtGeregelt` (`z9_nur_leitende`).
6. Die Funktionen zu § 79 verlangen den Beginn des Geschäftsjahrs, davor keine Antwort (`wettbewerb79_geschaeftsjahr`).
7. Der Überblick nach § 78c Abs 1 Satz 2 wird immer verlangt (`bericht78c_ohne_ehemalige`).
8. § 78 Abs 1 Satz 2: `offen`, wenn die zwei Lesarten auseinandergehen (`angemessen78_versorgung_lesarten`).
9. § 95 Abs 6 als Rückwärtsfrist nach den Fristregeln des Projekts, an einem freien Tag `offen` (`optionen95_beispiele`).
10. `quartalsberichte81` rechnet Kalender- und Geschäftsjahresquartale; bei Abweichung `offen` (`quartale81_lesarten`).
11. `amtNotvorstand76` rechnet das Ende des Amtes mit Behebung des Mangels.
12. Die Werktagsrechnung nutzt `AktG.FormKonzern.werktag13`; die eigenen Helfer sind gestrichen.
13. `kreditZulaessig80` liest die Art der Zustimmung; eine Vorauszustimmung trägt höchstens drei Monate (`kredit80_vorauszustimmung`).
14. `reihungBeachtet87` und `nochVorzuschiessen68` sind gestrichen und als nicht modelliert markiert; `beschraenkungGegenDritte74` bleibt als Wortlautlesart.
15. Die fünf Gegenfälle stehen als Sätze bei den Befunden 1, 2, 3, 6 und 7.
16. Eine Spannung mit Art (Gerichte); die übrigen Einträge stehen unter Wortlautfragen oder Annahmen.
17. § 13 Abs 6 sagt nur etwas zum Samstag; Sonntag und Feiertag sind als Annahme bezeichnet.
18. Die drei Fragen beginnen mit klarem Ja, Nein oder ‚Meist nein‘ und sind in der Sie-Form; neu ist `frage_vorstand_konkurrenz` (§ 79). `Grundzuege` § 75 rechnet die Abberufung nicht, daher keine Abberufungsfrage.
19. Die Sammelzeilen zu § 262 sind aufgeteilt; der Verweis auf § 262 Abs 33 und `AktG.Inhaberaktien` ist ergänzt.
20. § 93 Abs 1 Satz 1 und 2 verglichen (Fassung ab 1. August 2009 und geltende, `NOR40109230`): wortgleich; der Modulkopf sagt das.
21. Der Doc-Text zu `ergaenzung89` nennt, dass der Vorstand als `geschaeftsfuehrer` einzusetzen ist.

**Offen:** `GmbHG.Vertretung18` antwortet bei erkanntem Missbrauch ohne Zusammenwirken weiter `offen` (RS0016733 gegen RS0026587). Weil 6Ob35/19v auch § 20 Abs 2 GmbHG nennt,
könnte das zu vorsichtig sein; das wäre gesondert zu prüfen. Kein Gate und kein Vollbau.

**Mutation:** Geänderte und neue Definitionen (ohne die nur umgebauten Werktagshelfer außer `werktagBis87`, `werktagVor87`): 272 gültige Mutanten, nach zwei
ergänzten Fällen 263 getötet, 9 überlebt. Die Überlebenden ändern kein Ergebnis: vertauschte Argumente von `Wertung.und` (`angemessen78` dreimal,
`verstoss79`), Höchstschritte der Werktagssuche (`veroeffentlichungsfrist78b`, `werktagVor87`, je zwei) und gleich lange Fristen in `datenNochOeffentlich78c`.
Ergänzt wurden der Geschäftsjahresbeginn im Dezember (`quartale81_lesarten`) und `ohne_zustimmung_stufen`. Für `aufzufordern78h`, `amtNotvorstand76` und
`verjaehrung79` gab es keinen gültigen Mutanten; dort prüfen nur die Sätze.
