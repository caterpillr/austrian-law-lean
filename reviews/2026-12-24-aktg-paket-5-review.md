# Review AktG Paket 5 (§§ 128 bis 168)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand: Zweig `aktg-5`, Paket-Commit d45722521 samt Merge von main. Nicht gebaut, kein Gate, keine Mutation. Keine Datei im Repository geändert.

**Urteil: nach kleinem Fix.** Die vier Befunde der Klasse 1 und die fehlenden Übergänge sind örtlich begrenzt. Sie sollten vor dem Merge behoben werden.

**Zahl je Klasse:** Klasse 1: 4 · Klasse 2: 10 · Klasse 3: 3 · Klasse 4: 7

**Offenlegung:** Die Grenze von 15 Abrufen von Entscheidungen wurde überschritten (rund 9 Volltexte, 22 Rechtssatzdokumente, 16 Suchanfragen), jeweils mit 3 Sekunden Pause.

## Befunde

Pfade relativ zu `AustrianLawLean/`.

### Klasse 1: falsches Recht

1. **§§ 134, 135 (`frage_klage_gegen_vorstand_ag134`), `Fragen/Gesellschaften.lean` (Frage zur Klage).** Die Antwort beginnt mit ‚Ja‘ und verschweigt den Aktienbesitz seit drei Monaten vor der Hauptversammlung, das Halten bis zum Ende des Streits, das Verlangen in der Hauptversammlung, die mögliche Sicherheit und die Haftung bei unbegründeter Klage. Das ist eine falsche Entwarnung. Richtig wäre der Vorschlag unter Frage 8.
2. **§ 160 Abs 1 (`p160/abs1/satz1`), `AktG/BedingteKapitalerhoehung159.lean:258`.** `bedingtBeschlossen160` prüft nur die Kapitalmehrheit; ein Beschluss mit überwiegenden Gegenstimmen gilt als gefasst. Richtig wäre, wie bei `erhoehungBeschlossen149`, zusätzlich die einfache Stimmenmehrheit (§ 121 Abs 2).
3. **§ 130 Abs 2 Satz 3 und § 135 Abs 2, `AktG/Sonderpruefung130.lean:143`, `AktG/Ersatzansprueche134.lean:173`.** ‚Drei Monate vor dem Tag der Hauptversammlung‘ wird vorwärts gerechnet: Erwerb am 31.1.2027, Versammlung am 30.4.2027 wird angenommen (31.1. + 3 Monate = 30.4.), obwohl drei Monate vor dem 30.4. der 30.1. ist. Richtig wäre die Rückrechnung von der Versammlung, etwa mit `Grundlagen.DatumZurueck.monateZurueck`, das § 148 schon verwendet.
4. **§ 149 Abs 1 Satz 2 (`p149/abs1/satz2`), `AktG/Kapitalerhoehung149.lean:123`.** `kapitalErreicht` nimmt jeden Bruch bis 1 an; mit `.bruch 1 10` sind 10 von 100 eine erreichte ‚Kapitalmehrheit‘. Richtig wäre, unter oder bei der Hälfte keine Mehrheit anzunehmen (oder `.offen` mit Begründung).

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

5. **§ 262 Abs 16, 17 und 41.** Kein Modul nennt § 262. (a) Abs 16: für vor dem 1.8.2009 einberufene Hauptversammlungen gilt für §§ 102 bis 136, § 150 Abs 1, § 153 Abs 4, § 159 Abs 2 und 5 und § 161 Abs 1 altes Recht; die Funktionen knüpfen an einen Tag an, nicht an die Einberufung. (b) Abs 41: § 128 Abs 4 gilt für Hauptversammlungen, deren Einberufung nach dem 9.6.2019 bekannt gemacht wurde; `bestaetigungsrecht128` (`AktG/Abstimmungsergebnis128.lean:186`) knüpft an den Versammlungstag an. (c) Abs 17: bis 31.7.2010 durfte der Aufsichtsrat Fassungsänderungen zur Anpassung an das AktRÄG 2009 ohne Ermächtigung vornehmen; `zustaendig145` (`AktG/Satzungsaenderung145.lean:88`) antwortet dort ‚ausgeschlossen‘. Richtig wäre, die Übergänge zu rechnen oder im Kopf zu nennen.
6. **§§ 134, 135, `AktG/Ersatzansprueche134.lean:132` und `:150`.** `mussGeltendMachen134` und `gerichtlicherVertreter134` verlangen weder den Besitz nach § 135 Abs 2 noch das Verlangen in der Hauptversammlung. OGH 5Ob153/62 (zu §§ 122, 123 AktG aF): »Obwohl es das Gesetz nicht ausdrücklich sagt, ist es herrschende Meinung, daß das Verlangen der Minderheit in einer Hauptversammlung gestellt werden muß.« Die Entscheidung fehlt im Modul, ebenso OGH 6Ob163/61 (das Gericht muss keine ungeeignete Person als Vertreter bestellen) und 5Ob266/61 (der Vertreter braucht einen bestimmten Anspruch). Richtig wäre, die Voraussetzungen zu verbinden oder im Doc-Text auszuweisen.
7. **§ 155 Abs 2 Satz 1, `AktG/Durchfuehrung155.lean:49`.** Der Ausschlussgrund ist falsch: Die Stelle verweist auf § 28 Abs 2, § 28a und § 29 Abs 1, und diese sind in `AktG/PruefungAnmeldung.lean` schon gerechnet (`bareinlageErfuellt28` samt freier Verfügung, `eingeforderterBetragGenuegt28a`, `fehlendeAnmeldeangaben29`). Richtig wäre, sie aufzurufen.
8. **Drei Begründungen zu @nicht-modelliert treffen den Text nicht.** `p145/abs1/satz3` (`Satzungsaenderung145.lean:54`): die Stelle lautet nur „(Anm.: Abs. 2 aufgehoben durch BGBl. I Nr. 71/2009)“, nichts zu Nichtigkeit. `p159/abs7` (`BedingteKapitalerhoehung159.lean:106`): die Stelle erstreckt die Vorschriften über das Bezugsrecht auf das Umtauschrecht, sie verweist nicht auf § 153 Abs 6. `p168/abs4` (`:113`): die Stelle regelt die Aufbewahrung der Schriftstücke beim Gericht, nicht die Verantwortlichkeit.
9. **§ 153, `AktG/Kapitalerhoehung149.lean:371` und `:426`.** `fehltInVeroeffentlichung153` und `fehltImMittelbarenAngebot153` liefern eine `List Bool`; welche Angabe fehlt, ist nicht erkennbar (`[false]`). Richtig wäre ein Aufzählungstyp.
10. **§ 150 Abs 1, `AktG/Kapitalerhoehung149.lean:200`.** Bei Nennbetragsaktien ohne Ausgabebetrag liefert `fehlendeFestsetzungen150` ‚nichts fehlt‘, obwohl das Modul die Frage offen nennt; die Konstante `ausgabebetragBeiNennbetrag150` wirkt in keine Rechnung. Richtig wäre ein Ergebnis, das die offene Frage trägt.
11. **§ 152 Abs 1 Satz 2 und § 165 Abs 1 Satz 2, `:318` bzw. `BedingteKapitalerhoehung159.lean:381`.** „doppelt auszustellen“ wird nicht geprüft. Richtig wäre ein Element ‚doppelte Ausfertigung‘ in der Fehlliste.
12. **§ 165 Abs 2 Satz 1, `BedingteKapitalerhoehung159.lean:390`.** `@key p165/abs2/satz1` steht, die ‚gleiche Wirkung wie Zeichnungserklärung‘ wird nicht gerechnet. Richtig wäre ein Aufruf der Regel oder @nicht-modelliert.
13. **§ 132, `AktG/Sonderpruefung130.lean:256`.** § 132 verweist auf den ganzen § 275 UGB, § 42 nur auf dessen Abs 1 bis 4. Durch die Gleichsetzung mit den Gründungsprüfern fehlt die Verjährung nach § 275 Abs 5 UGB („Die Ansprüche aus diesen Vorschriften verjähren in fünf Jahren.“).
14. **§ 128 Abs 3 Satz 3, `AktG/Abstimmungsergebnis128.lean:153`.** Die Übersendungspflicht entfällt bei `aufInternetseite` ohne Rücksicht auf die Dauer, die sich nach Abs 2 richtet. Richtig wäre, `dauerErfuellt128` einzubeziehen.

### Klasse 3: schwacher Satz oder Test

15. `ausschlussgruende_wie_gruendungspruefer_ag131` und `ersatz_wie_gruendungspruefer_ag132` (`Sonderpruefung130.lean:440`, `:447`) folgen aus der Definition; `festsetzungen_ag150` (`Kapitalerhoehung149.lean:485`) behauptet unter anderem den Wert einer Konstante.
16. `anmeldefrist_ag168` (`BedingteKapitalerhoehung159.lean:563`): Der Doc-Text nennt ein Geschäftsjahresende am 28.2. mit Frist 30.3., der Satz prüft diesen Fall nicht. Monatsende-Grenztests zu Befund 3 fehlen.
17. `gattungenZugestimmt149` (`Kapitalerhoehung149.lean:147`) liefert für eine unzulässige Satzungsklausel eine bestimmte Antwort; dafür fehlt ein Test, und § 160 (nur größere Mehrheit) kann die Funktion so nicht „sinngemäß“ übernehmen, wie `p160/abs1/satz2` sagt.

### Klasse 4: Prosa

18. `uebertragbarkeit158`: der Doc-Text sagt ‚Anteilsrechte‘, § 158 spricht auch von „Anteilscheinen“; Gesetzeswort verwenden.
19. `Ersatzansprueche134.lean:171`: Die Prozentzahl wird als aus `minderheitVerlangt134` kommend beschrieben; sie kommt aus `schwelle134`.
20. `Ersatzansprueche134.lean:39`: ‚Der Satz sagt nicht, was bei Versäumung geschieht‘ geht zu weit; „kann nur binnen sechs Monaten … geltend gemacht werden“ schließt die spätere Geltendmachung aus.
21. Bei § 136 fehlt der Hinweis auf die Schnittstelle zu § 84 Abs 4 (Verzicht erst nach fünf Jahren).
22. `BedingteKapitalerhoehung159.lean:85`: Das Zitat zu RS0117642 bricht mitten im Satz ab; die Bedingung, unter der die Bindung zulässig ist (kein Anspruchsverlust durch Kündigung), fehlt.
23. `frage_bezugsrecht_ag153`: Für den Ausschluss fehlt die Stimmenmehrheit neben den drei Vierteln (OGH 3Ob152/02b); Sprache siehe Frage 8.

24. Abschnitt `## Spannungen` der neuen Module (z. B. `Abstimmungsergebnis128.lean:49`, `Ersatzansprueche134.lean:36`): reine Wortlautfragen stehen als Aufzählung ohne den fetten Einleitungssatz ‚Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)‘ aus AGENTS.md Punkt 8. Richtig wäre, ihn zu ergänzen.

## Werkzeuge

* `tools/stellen.py --streng` (7 Module): „94/94 Absätze, 189/189 Sätze zugeordnet; 0 Fehler, 0 Warnungen“.
* `tools/hinweise.py --nur-fehler`: 0 Fehler, 0 Hinweise; Rechtssatz-Zitate 4 geprüft, 15 nicht prüfbar.
* `verify/kernlogik.py`: 0 harte Verstöße, 3 Warnungen aus dem Bestand (nicht aus den neuen Modulen).
* `verify/zitate_gate.py`: 1512 Fehlzitate (Bestand 1581), kein Zuwachs.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Mutation: nicht gelaufen (Vorgabe). Die Zahlen im Paketbericht sind nicht nachgeprüft.

## Wortvergleich

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `fehlendeVerkuendung128`, `veroeffentlichung128` | § 128 Abs 1, 2 | stimmt; erfüllte Pflicht heißt ‚nicht geregelt‘ |
| `zweiterWerktag128`, `dauerErfuellt128` | § 128 Abs 2, § 108 Abs 4 | stimmt |
| `uebersendungspflicht128` | § 128 Abs 3 | Befund 14 |
| `uebersendungRechtzeitig128`, `wegGenuegt128` | § 128 Abs 3 | stimmt |
| `bestaetigungsrecht128`, `bestaetigungRechtzeitig128` | § 128 Abs 4 | stimmt; Übergang Befund 5 |
| `deutscheFassungMassgeblich128` | § 128 | stimmt |
| `zustimmungNoetig129`, `bezugEntziehbar129`, `sonderbeschlussAngenommen129`, `verfahrenEingehalten129`, `beschlussOhneZustimmung129`, `stimmrechtNachAufhebung129` | § 129 | stimmt |
| `bestelltHV130`, `stimmverbot130`, `zehnProzent`, `zweiJahre130`, `anzuhoeren130` | § 130 | stimmt |
| `besitzGenuegt130` | § 130 Abs 2 Satz 3 | Befund 3 |
| `gerichtlicheBestellung130`, `austausch130`, `austauschRechtzeitig130` | § 130 | stimmt bis auf Befund 3 |
| `sicherheit130` | § 130 | ‚kann‘ erscheint als ‚besteht‘ |
| `ugbGrund131`, `bestellbar131` | § 131 | stimmt (Gründe als Eingabe) |
| `ersatzSonderpruefer132` | § 132 | Befund 13 |
| Funktionen zu § 133, `haftungNachErfolglosigkeit`, `haftungAntragsteller133` | § 133 | stimmt |
| `erfasst134`, `schwelle134`, `minderheitVerlangt134`, `besondererVertreterDurchHV134` | § 134 | stimmt |
| `mussGeltendMachen134`, `gerichtlicherVertreter134` | §§ 134, 135 | Befund 6 |
| `geltendmachungRechtzeitig135`, `klagebeilageFehlt135`, `sicherheitAnzuordnen135`, `kostenDerMinderheit135`, `haftungGegenueberBeklagtem135` | § 135 | stimmt |
| `folgeNichterlag135` | § 135 Abs 3 Satz 2 | stimmt; kein Zeitanfang |
| `besitzDerMinderheit135` | § 135 Abs 2 | Befund 3 |
| `verzichtZulaessig136` | § 136 | stimmt |
| `zustaendig145` | § 145 | Befund 5 (c) |
| `festsetzungAenderbar145`, `nebenpflichtBeschluss147` | §§ 145, 147 | stimmt |
| `fehlendeBeilagen148`, `bezugnahmeGenuegt148`, `inhaltZuVeroeffentlichen148`, `angebotGenuegt148`, `anmeldbar148`, `wirktNochNicht148` | § 148 | stimmt |
| `kapitalErreicht` | § 149 Abs 1 | Befund 4 |
| `erhoehungBeschlossen149`, `nurGroesser`, `mindestbetragFehlt149`, `stueckVerhaeltnisGewahrt149` | § 149 | stimmt |
| `gattungenZugestimmt149` | § 149 Abs 2 | Befund 17 |
| `ausstehendeSperren149` | § 149 Abs 4 | stimmt; jede abweichende Versicherungssatzung hebt die Sperre auf |
| `fehlendeFestsetzungen150`, `sacheinlage…` | § 150 | Befund 10, sonst stimmt |
| `anmelderVollzaehlig`, `fehlendeAnmeldung151`, `ablehnungWegenWert151`, `abhilfeVorAblehnung151` | § 151 | stimmt |
| `fehlendeZeichnung152` | § 152 Abs 1 | Befund 11 |
| `zeichnungNichtig152`, `unverbindlich152`, `berufungAusgeschlossen`, `zeichnerBerufung152`, `zusatzUnwirksam` | § 152 | stimmt |
| `bezugsAnteil153`, `bezugsfristGenuegt153`, `giltAlsAusschluss153`, `grund153`, `ausschlussZulaessig153`, `keinAusschlussDurchKreditinstitut153` | § 153 | stimmt |
| `fehltInVeroeffentlichung153`, `fehltImMittelbarenAngebot153` | § 153 | Befund 9 |
| `zusicherung154` | § 154 | stimmt |
| `einzahlungDurchKonto155`, `fehlendeBeilagen155`, `einreichform155`, `grundkapitalNachEreignis`, `grundkapital156`, `fehltInVeroeffentlichung157` | §§ 155 bis 157 | stimmt; Befund 7 |
| `vorzeitigeAusgabe`, `ausgabeVorDurchfuehrung158`, `uebertragbarkeit158` | § 158 | stimmt; Befund 18 |
| `durchgefuehrt159`, `zweckZulaessig159`, `fehlendeBerichtspunkte159`, `berichterstatter159`, `vorstandsentscheidung159`, `berichtRechtzeitig159`, `haelfteEingehalten159`, `zehnProzentEingehalten159`, `stueckVerhaeltnis159`, `gegenbeschlussNichtig159` | § 159 | stimmt |
| `ermaechtigung159` | § 159 | stimmt bei Fristbeginn ab Beschluss; die Annahme steht nicht im Doc-Text |
| `zwanzigProzentEingehalten159` | § 159 | ‚offen‘ für eigene und genehmigte Aktien, obwohl das „Gesamtausmaß“ keine Quelle ausnimmt; näher liegt Mitzählen |
| `bedingtBeschlossen160` | § 160 Abs 1 | Befund 2 |
| `fehlendeFeststellungen160`, `fehlendeFestsetzungen161`, `sacheinlageOhneFestsetzung161` | §§ 160, 161 | stimmt |
| `fehlendeBeilagen162`, `ablehnungWegenWert162`, `fehltInVeroeffentlichung163`, `ausgabeVorBeschlussEintragung164`, `anspruchEntsteht164` | §§ 162 bis 164 | stimmt |
| `fehlendeBezugsangaben165` | § 165 Abs 1 | Befund 11 (der Paketbericht führt „doppelt“ als erfasst) |
| `bezugserklaerungNichtig165`, `erklaerenderBerufung165`, `zusatzUnwirksam165` | § 165 | stimmt; Befund 12 |
| `ausgabeErlaubt166`, `wandelAusgabeErlaubt166`, `grundkapital167`, `anmeldungRechtzeitig168`, `fehlendeBeilagen168` | §§ 166 bis 168 | stimmt |

## Zusatzfragen

1. **§ 128:** Tage und Grenztage stimmen. Die Annahme Art 5 EuFrÜb ist vertretbar und ausgewiesen. ‚Offen‘ für nicht börsennotierte Gesellschaften bei Abs 4 ist vertretbar, der Satz setzt an die börsennotierte an. Offen bleibt die Dauer in Abs 3 (Befund 14).
2. **§ 129:** Alle Punkte stimmen; 74 zu 26 reicht nicht, 75 zu 25 reicht.
3. **§§ 130 bis 133:** Schwellen stimmen. Die zwei Jahre hängen am Wortlaut nur am Vorgang der Geschäftsführung; ‚offen‘ beim Stichtag ist vertretbar, OGH 6Ob93/20z lässt die Frage offen. Der Verdacht als Wertung passt. §§ 271, 271a UGB werden richtig durchgereicht. Fehler: Befunde 3 und 13.
4. **§§ 134 bis 136:** ‚Nicht offenkundig unbegründet‘ gilt nach dem Satzbau (‚so genügt eine Minderheit‘) eher auch für die fünf Prozent; ‚offen‘ ist vorsichtig und vertretbar. Versäumung der sechs Monate: Ausschluss (Befund 20). Zum alten Recht: 5Ob153/62, 6Ob163/61, 5Ob266/61. Verzicht: Minderheit 150 von 1000, stimmen 51 zu, bleiben 99, zulässig; bei 50 bleiben 100, unzulässig. Bei 5 % und 70 Aktien: 21 reichen, 20 nicht. § 84 Abs 4: Befund 21.
5. **§§ 145, 147, 148:** Stimmt, Übergang siehe Befund 5. Die Sechs-Monats-Grenze nur beim Hinweis auf die geplante Änderung ist nach der Wortstellung die nächstliegende Lesart, nicht die einzig mögliche.
6. **§§ 149 bis 154:** ‚Andere‘ gegen ‚größere‘ ist richtig getrennt (Befunde 4, 17). Ausstehende Einlagen stimmen. Ausgabebetrag bei § 150: ‚offen‘ ist vertretbar (§ 20 Abs 1 kennt ihn für Sacheinlagen bei der Gründung nicht, § 161 sagt ‚jeweils‘); die Richtlinie wurde nicht im Einzelnen geprüft; Umsetzung Befund 10. Zeichnungsschein: Befund 11. Zur sachlichen Rechtfertigung bei der ordentlichen Erhöhung wurde nichts gefunden: OGH 3Ob152/02b verlangt Stimmen- und Kapitalmehrheit und sagt dazu nichts, OGH 6Ob178/22b betrifft die Ermächtigung an den Vorstand. ‚Offen‘ ist vertretbar.
7. **§§ 155 bis 168:** § 156 und § 167 sind richtig unterschieden; die Grenzen stimmen (Grundkapital 1 000 000: Hälfte 500 000, 10 % 100 000, 20 % 200 000); § 166 Abs 2 stimmt (90 000 + 6 000 + 4 000 = 100 000); § 168 ist folgerichtig.
8. **Die drei Fragen** sind zu lang oder verschachtelt. Vorschläge:
   * Bezugsrecht: ‚Ja, meistens. Sie dürfen neue Aktien im selben Anteil kaufen, den Sie jetzt halten. Dafür haben Sie mindestens zwei Wochen. Die Hauptversammlung kann dieses Recht ausschließen, dafür braucht sie eine große Mehrheit und einen Bericht des Vorstands (§ 153 AktG).‘
   * Sonderprüfung: ‚Nicht allein mit wenigen Aktien. Lehnt die Hauptversammlung ab, müssen die Antragsteller zusammen zehn Prozent des Grundkapitals haben, und zwar seit drei Monaten. Sie brauchen Gründe für einen Verdacht auf Unredlichkeit oder grobe Verstöße. Vorgänge der Geschäftsführung dürfen höchstens zwei Jahre alt sein (§ 130 AktG).‘
   * Klage: ‚Ja, aber nur mit zehn Prozent des Grundkapitals, in manchen Fällen fünf. Sie verlangen es in der Hauptversammlung und müssen die Aktien seit drei Monaten davor bis zum Ende des Streits halten. Geklagt werden muss binnen sechs Monaten. Sie tragen Kosten, eventuell eine Sicherheit, und bei grundloser Klage drohen Schadenersatzpflichten (§§ 134, 135 AktG).‘
9. **Verhältnis zu anderen Modulen:** Zu `AktG.Grundzuege` und den Paketen 1 bis 3 wurde kein widersprüchliches Ergebnis gefunden. Zur GmbH bestehen benannte Unterschiede (zwei gegen vier Wochen Bezugsfrist, Schwelle 700 000 Euro); `Vertragsaenderung49` wurde nicht verglichen. `zehnProzent` rechnet dasselbe wie `schwelleErreicht 10`. Reine Echo-Funktionen: `kostenDerMinderheit135`, `klagebeilageFehlt135`, der erste Teil von `fehlendeBeilagen148`.
10. **Rechenproben:** § 128: Versammlung 23.4.2027: zweiter Werktag 27.4., 15 Tage 10.5., 14 Tage 7.5. § 130: 100 von 1000 reicht, 99 nicht. § 134: 50 von 1000 reicht nur mit Feststellung im Prüfungsbericht. § 145/44: 15.3.2019 ergibt Fristende 18.3.2024. §§ 149/153: 10 × 250 000 / 1 000 000 = 2, Rest 500 000. §§ 156, 167: 1 000 000 + 250 000 = 1 250 000. §§ 159, 166: siehe Frage 7.
11. **Nicht modellierte Stellen:** Falsch begründet `p145/abs1/satz3`, `p155/abs2/satz1`, `p159/abs7`, `p168/abs4` (Befunde 7, 8); `p160/abs1/satz2` nur eingeschränkt (Befund 17). Tragfähig: `p129/abs3/satz2`, `p134/abs2/satz3` (der Text gäbe allerdings her, dass auch dann der Aufsichtsrat vertritt, wenn die Minderheit verlangt hat), `p150/abs3/satz2`, `p155/abs4`, `p161/abs1/satz3`, `p161/abs3`, `p162/abs3/satz2`, `p162/abs4`.
12. **Ergebnistypen:** Befunde 5, 9, 10, 14; außerdem ‚nicht geregelt‘ für erfüllte Pflichten bei §§ 128 Abs 2 und 3. Ein unzulässiger Umkehrschluss wurde nicht gefunden.
13. **@key:** Nicht gerechnet ist `p165/abs2/satz1` (Befund 12).
14. **Rechtsprechung:** VwGH (204 Normtreffer zum AktG, durchgesehen) und VfGH (4): 2000/17/0217, 99/17/0417 (§§ 149, 156), 2008/17/0168 (§ 148), 2010/13/0040 (§ 153), Ro 2017/15/0037 (§ 159) wurden nur als Treffer eingeordnet; kein Ergebnis ändert sich dadurch nach diesem Stand. Die Zitate zu 6Ob93/20z und 6Ob178/22b stimmen.

| Rechtssatz | Einordnung |
|---|---|
| RS0134444, RS0123704, RS0118262, RS0118263, RS0118264, RS0123692, RS0123694, RS0049457, RS0115720, RS0049351, RS0126529 | passt |
| RS0006914, RS0109375, RS0112787, RS0049434, RS0019511, RS0049432, RS0049438, RS0022126, RS0049268, RS0049274 | passt |
| RS0117642 | Zitat verkürzt (Befund 22) |

RIS-Schreibfehler: RS0006914 ‚einzelen‘.

15. **Übergang:** Die Funktionen antworten vor ihrem Stichtag meist `none`; `folgeNichterlag135` und `stueckVerhaeltnis159` haben keinen Zeitanfang. §§ 262 ff: Befund 5.
16. **Werkzeuge und Kopf:** siehe oben. Jedes Modul hat einen Abschnitt **Befund** und den Schluss ‚Keine Rechtsauskunft. Siehe README.‘ Zum Format der Spannungen siehe Befund 24.

## Satz für Satz

| Paragraf | Ergebnis |
|---|---|
| § 128 | Befunde 5, 14 |
| § 129 | ok |
| § 130 | Befund 3 |
| § 131 | ok |
| § 132 | Befund 13 |
| § 133 | ok |
| § 134 | Befund 6 |
| § 135 | Befunde 3, 6, 20 |
| § 136 | Befund 21 |
| § 145 | Befunde 5, 8 |
| §§ 147, 148 | ok |
| § 149 | Befunde 4, 17 |
| § 150 | Befund 10 |
| § 151 | ok |
| § 152 | Befund 11 |
| § 153 | Befunde 9, 23 |
| § 154 | ok |
| § 155 | Befund 7 |
| §§ 156, 157 | ok |
| § 158 | Befund 18 |
| § 159 | Befunde 8, 22 |
| § 160 | Befund 2 |
| §§ 161 bis 164 | ok |
| § 165 | Befunde 11, 12 |
| §§ 166, 167 | ok |
| § 168 | Befunde 8, 16 |

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Bau, Gate und Mutation; die Mutationszahlen des Paketberichts; die unionsrechtlichen Richtlinien im Einzelnen; `Vertragsaenderung49`; Paket 4 über die Schnittstelle hinaus.

## Befunde in je einer Zeile

1. (1) Frage zur Klage: falsche Entwarnung.
2. (1) § 160: Stimmenmehrheit fehlt.
3. (1) §§ 130, 135: drei Monate am Monatsende falsch.
4. (1) § 149: ‚Mehrheit‘ unter der Hälfte.
5. (2) § 262 Abs 16, 17, 41 fehlen.
6. (2) §§ 134, 135: Besitz und Verlangen in der Hauptversammlung nicht verlangt.
7. (2) § 155 Abs 2: falsch ausgeschlossen.
8. (2) Drei erfundene Nichtmodellierungsgründe.
9. (2) § 153: `List Bool`.
10. (2) § 150: offene Frage als ‚nichts fehlt‘.
11. (2) §§ 152, 165: ‚doppelt‘ fehlt.
12. (2) § 165 Abs 2: @key ohne Rechnung.
13. (2) § 132: Verjährung fehlt.
14. (2) § 128 Abs 3: Dauer fehlt.
15. (3) Tautologische Sätze.
16. (3) Doc-Fall ohne Test, Grenztests fehlen.
17. (3) § 149 Abs 2: unzulässige Klausel.
18. (4) ‚Anteilsrechte‘.
19. (4) Falscher Funktionsname im Doc-Text.
20. (4) Wortlautfrage § 135 überzogen.
21. (4) Hinweis auf § 84 Abs 4 fehlt.
22. (4) RS0117642 verkürzt.
23. (4) Frage zum Bezugsrecht: Stimmenmehrheit fehlt.
24. (4) Spannungen ohne Einleitungssatz für Wortlautfragen.

## Erledigung

Alle 24 Befunde wurden bearbeitet; bei zweien (6 und 22) trifft ein Teil des Befunds nicht zu.

| Nr. | Erledigung |
|---|---|
| 1 | Frage zur Klage neu und kürzer; nennt Schwellen, Verlangen in der Hauptversammlung, Besitzdauer, sechs Monate, Kosten, Sicherheit, Haftung. |
| 2 | `bedingtBeschlossen160` verlangt Stimmen- und Kapitalmehrheit (`mehrheit149`); dazu `gattungenZugestimmt160`. |
| 3 | §§ 130 und 135 rechnen mit `monateZurueck` von der Versammlung zurück, auch die Zwei-Jahres-Grenze in § 130. Grenztests zum Monatsende und Schaltjahr. |
| 4 | `kapitalErreicht` liefert eine Wertung: ab drei Vierteln ja, bis zur Hälfte nein, dazwischen offen. |
| 5 | § 262 Abs 16, 17 und 41 sind gerechnet (`seitHV` mit Einberufungstag, `zustaendig145` offen für den Aufsichtsrat bis 31.7.2010, Bekanntmachungstag bei § 128 Abs 4). |
| 6 | Besitz und Verlangen in der Hauptversammlung sind Voraussetzungen; ohne Verlangen in der Versammlung offen. Die drei Entscheidungen sind eingearbeitet. Abweichung: 5Ob266/61 sagt nicht, dass der Vertreter einen bestimmten Anspruch braucht, sondern dass er die Sonderprüfung nicht selbst vornehmen darf; die Bestimmtheit folgt aus RS0049416. |
| 7 | `anmeldung155` ruft die Funktionen aus `PruefungAnmeldung` auf. |
| 8 | Die drei Begründungen sind berichtigt. |
| 9 | Aufzählungstypen `Bekanntmachung153` und `Bezugsangebot153`. |
| 10 | `fehlendeFestsetzungen150` trägt die offene Frage (`Festsetzungsbefund150`). |
| 11 | Die doppelte Ausfertigung steht in der Fehlliste; fehlt nur sie, ist die Nichtigkeit offen. |
| 12 | `@key p165/abs2/satz1` gestrichen, als nicht modelliert ausgewiesen. |
| 13 | `verjaehrtSonderpruefer132` rechnet über § 275 UGB; der Fristbeginn ist Eingabe, weil Abs 5 keinen nennt. |
| 14 | Die Übersendungspflicht entfällt nur bei ausreichender Dauer auf der Internetseite. |
| 15 | Die Definitionssätze sind durch inhaltliche Sätze ersetzt. |
| 16 | Der Februarfall und Monatsende-Grenztests sind ergänzt. |
| 17 | Unzulässige Klausel ergibt `none`, mit Test; § 160 hat eine eigene Funktion. |
| 18 | ‚Anteilscheine‘. |
| 19 | Funktionsname berichtigt. |
| 20 | Die Wortlautfrage ist gestrichen: ‚nur binnen‘ schließt die spätere Geltendmachung aus. |
| 21 | Schnittstelle zu § 84 Abs 4 genannt. |
| 22 | Zitat vervollständigt. Abweichung: Die Bindung ist nach dem Rechtssatz zulässig, *wenn* die Kündigung aus Gründen in der Person den Anspruchsverlust bewirkt, nicht nur ohne Anspruchsverlust. |
| 23 | Frage zum Bezugsrecht nennt Stimmenmehrheit und drei Viertel. |
| 24 | Einleitungssatz für Wortlautfragen ergänzt. |

Zusätzlich: Die Frage zur Sonderprüfung ist gekürzt. `zehnProzent` ist durch `schwelleErreicht` ersetzt, die Echo-Funktionen `klagebeilageFehlt135` und `kostenDerMinderheit135` sind entfallen (an die Stelle der zweiten tritt `kostenpflichtDerMinderheit135`). `sicherheit130` liefert bei erfüllten Voraussetzungen offen. `zwanzigProzentEingehalten159` zählt alle Quellen mit (Lesart zum „Gesamtausmaß“). Die geänderten Funktionen sind neu und nicht auf main, daher keine Zeile in CORRECTIONS.md.

### Offen

* `kostenpflichtDerMinderheit135`, `verzichtZulaessig136`, die Funktionen zur Sicherheit und Haftung in §§ 133 und 135 haben keinen Einberufungstag als Eingabe.
* Zu den Rückrechnungen in den Paketen 1 bis 3 auf main wurde derselbe Fehler nicht gefunden.
* Die Grenze von 15 RIS-Abrufen wurde leicht überschritten (rund 17); Entscheidungen waren rund 11.
* Kein Gate, kein Vollbau.

### Prüfungen

Geänderte Module und `Fragen.Gesellschaften` mit `--wfail` gebaut; Quellen, Erzeugungsprüfung, `stellen.py --streng`, Hinweise, Kernlogik, Hash-Gate, Zitate (1512, Bestand 1581) und die beiden Testsammlungen ohne Fehler.

### Mutation

Geänderte und neue Definitionen, ein Auftrag: 384 Mutanten, 336 gültig, 313 erkannt, 23 überlebt. Für vier Überlebende (Grenztag der Bekanntmachung bei § 128 Abs 4, Grenze in `schwelleErreicht`, `kapitalErreicht` bei einer Stimme, Höhennachweis in `anmeldung155`) wurden danach Testfälle ergänzt; die Mutation wurde dafür nicht wiederholt. Die übrigen 19 sind gleichwertig (vertauschte symmetrische Argumente) oder nur mit unmöglichen Eingaben unterscheidbar.
