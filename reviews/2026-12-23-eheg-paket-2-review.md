# Review EheG Paket 2 (Commit 399b8d50): §§ 67–80, 84–98, 104–110

Gelesen und nachgerechnet; nichts gebaut, keine Mutation, kein Gate. Pfade relativ zum Repo (`EheG/` = `AustrianLawLean/EheG/`).

## Befunde

### Klasse 1: falsches Recht

1. **§ 68a / § 69b (`p68a/abs1/satz1`, `p68a/abs2/satz1`, `p69b/t1`)**, `EheG/UnterhaltUnabhaengig.lean:82, 110, 166`: `Geltung.unterhalt1999` wird nirgends aufgerufen; `betreuungsunterhalt`, `gestaltungsunterhalt` und `anwendbar69b` bejahen auch für Scheidungen mit Verhandlungsschluss vor dem 1. 1. 2000. Richtig nach Art VII Z 4 BGBl I 125/1999 (`NOR12160385`, gelesen): Tag des Verhandlungsschlusses als Eingabe, davor nicht anzuwenden. Der Paketbericht führt die Weiche unter ‚Wo gerechnet‘.
2. **§ 97 Abs 5 (`p97/abs2`, `p97/abs3`, `p97/abs5`)**, `EheG/AufteilungVertraege.lean:103`: `abweichung97` hat keine Eingabe `imVerfahren` und erlaubt das Abweichen auch von Vereinbarungen im Zusammenhang mit dem Scheidungsverfahren. Text: „Die Abs. 1 bis 4 gelten nicht“. Richtig: in diesem Fall kein Abweichen nach Abs 2 bis 4.
3. **§ 97 Abs 2, 3, Übergang**, `EheG/AufteilungVertraege.lean:103`: `abweichung97` hat keinen Antragstag und wendet die Fassung 2009 auf jeden Fall an. Die alte Fassung (`NOR12024838`, gelesen) kennt keine Abs 2 bis 4; Art 18 § 3 BGBl I 75/2009 gilt erst für Anträge nach dem 31. 12. 2009. Richtig: Weiche `neu2009Nr75`, davor nicht geregelt.
4. **§ 97, Ehewohnung**, `EheG/AufteilungVertraege.lean:103`: `abweichung97 .ehewohnung false = .nein` und der Kopf (‚nur die Nutzung‘) lassen die zweite Hälfte der tragenden Entscheidung weg. OGH 1 Ob 95/24p (Volltext, Punkt 8.2): »Bildet die Ehewohnung aber ganz oder teilweise eheliche Errungenschaft, so ist unter den Voraussetzungen des § 97 Abs 2 EheG die Auferlegung einer Ausgleichszahlung möglich.« Richtig: Eingabe Errungenschaft und eigener Ausgang ‚Ausgleichszahlung möglich‘.
5. **Frage Mietwohnung (§ 82 Abs 2, § 87 Abs 2)**, `Fragen/Eherecht.lean` (vor Zeile 87): Die Antwort sagt ‚Möglich‘ und hängt alles an der Billigkeit. Eine vor der Ehe angemietete (eingebrachte), geerbte oder geschenkte Ehewohnung fällt aber nach § 82 Abs 2 nur bei Vereinbarung, Angewiesensein oder Bedarf eines gemeinsamen Kindes in die Aufteilung (`Aufteilung.aufteilbar`). Richtig: diese Bedingung in einem Satz nennen; sie ist für Laien der häufigste Fall.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

6. **§ 69a Abs 2 (`p69a/abs2`)**, `EheG/UnterhaltAndereGruende.lean:119`: Vor dem 1. 1. 2000 gab es den Absatz nicht (`NOR12024810`, Stand 31. 12. 1999, gelesen); die Funktion liefert dennoch den Billigkeitsbetrag. Der Kopf sagt selbst ‚nichts geprüft‘. Richtig: Tag als Eingabe, für Altfälle `none`.
7. **§ 70 Abs 1 Satz 3 (`p70/abs1/satz3`)**, `EheG/Unterhaltsleistung.lean:61`: `@nicht-modelliert` trägt nicht. Der Satz ist eine Regel mit Bedingung und Rechtsfolge („hat Sicherheit zu leisten, wenn die Gefahr besteht“). Richtig: Wertung `gefahr` → Pflicht zur Sicherheit. (Satz 4 kann zitiert bleiben.)
8. **§ 98 Abs 3 und § 110**, `EheG/Kredithaftung.lean:101`, `EheG/Sondervorschriften.lean:61`: ‚Verfahrensregel‘ trägt nicht; beide haben Bedingung und Rechtsfolge (Streitverkündung → Einwendungen nur wie der Hauptschuldner; altes Urteil sperrt bestimmte Tatsachen nicht). Richtig: je eine kleine Funktion.
9. **§ 90 Abs 1 (`p86/abs1`, `p87/abs1/satz1`)**, `EheG/AufteilungAnordnungen.lean:100, 138`: Die Schranke ‚nur wenn anders nicht möglich‘ wird auch auf die Übertragung sonstiger bzw. bestehender dinglicher Rechte gelegt. § 90 Abs 1 nennt nur „Übertragung des Eigentums“ und „Begründung von dinglichen Rechten“. Richtig: Übertragung anderer Rechte als eigener Fall, oder die Erstreckung als Lesart benennen.
10. **§ 96 (`p96/t1`)**, `EheG/AufteilungDurchfuehrung.lean:93`: `max anerkannt geltendGemacht` setzt voraus, dass der eine Teil im anderen enthalten ist. 300 anerkannt und weitere 500 eingeklagt ergeben 500 statt 800. Richtig: eine Eingabe für den insgesamt anerkannten oder geltend gemachten Teil.

### Klasse 3: schwacher Satz oder Test

11. **§ 98 Abs 1 Satz 2**, `EheG/Kredithaftung.lean:120`: `ehegAntragNachFrist` prüft weder den letzten Tag plus eins noch ein Ende an einem freien Tag (AGENTS-Fristenregel). Richtig: Rechtskraft so wählen, dass das Jahr auf einen Feiertag fällt, und beide Nachbartage zeigen.

### Klasse 4: Prosa

12. **§ 68, RS0047949 und RS0057450**, `EheG/UnterhaltBemessung.lean:33`, `EheG/Unterhaltsleistung.lean:27`: ‚§ 68 erst nach den Verwandten‘ stammt aus der alten Fassung, die die Verwandten im Text nannte (`NOR12024808`, gelesen); seit 2000 sind sie gestrichen. RS0057450 sagt als Text gar nichts über die Reihenfolge. Richtig: als Judikatur zur alten Fassung kennzeichnen.
13. **Frage neue Beziehung**, `Fragen/Eherecht.lean` (vor Zeile 74): Es fehlt, dass ein Unterhaltsvertrag etwas anderes vorsehen kann (RS0016547: die Übernahme auch für diesen Fall »ist aber nicht sittenwidrig«).
14. **Frage Mietwohnung**, `Fragen/Eherecht.lean:85`: ‚kündigen Sie bis dahin nichts‘ richtet sich an die falsche Person, denn der Vertrag läuft auf den anderen. Richtig: rasch beraten lassen, wenn der andere kündigen will.
15. **Frage Betreuungsunterhalt**, `Fragen/Eherecht.lean` (vor Zeile 62): Es fehlen §§ 50 und 52 bei ‚niemand ist schuld‘, die Möglichkeit, von der Befristung abzusehen, und der Hinweis, früh zu fordern (§ 72: rückwirkend erst ab Verzug oder Klage).
16. **§ 75 / Ruhen**, `EheG/UnterhaltWegfall.lean:102`: `ruht` ist ab dem Tag des Beginns `true`; nach dem selbst zitierten RS0001011 ist der Monat noch zu leisten. Richtig: im Doc-Text von `ruht` sagen.
17. **Paketbericht**: ‚§§ 87, 97, 98: … `neu2009Nr75`‘ trifft nur auf `formWirksam` und `zulaessig87` zu. Die Fassungen von §§ 75, 87 und 88 sind seit 1978 nicht unverändert (Partnerschaft 2010; § 87 Abs 1 Satz 2).
18. **`EheG/Aufteilung.lean:116–121`**: ‚Nicht modelliert‘ nennt noch §§ 87 und 94 (Raten); beide sind jetzt modelliert.

## Wortvergleich je Funktion

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausdruecklichZuBeruecksichtigen`, `befreit`, `betrag67` | § 67 | stimmt |
| `beitrag68`, `befristbar` | § 68 | stimmt (Einordnung: 12) |
| `unzumutbar`, `betreuungsunterhalt` | § 68a Abs 1 | Wortlaut stimmt; Übergang (1) |
| `befristungHoechstens`, `befristungZwingend` | § 68a Abs 1 S 3, 4 | stimmt, Lesart genannt |
| `gestaltungsunterhalt`, `befristung68a2` | § 68a Abs 2 | stimmt; Übergang (1) |
| `unbillig`, `nachUnbilligkeit`, `kuerzung68a4` | § 68a Abs 3, 4 | stimmt |
| `anwendbar69b` | § 69b | Gründe und Fassung 2018 stimmen; Übergang (1) |
| `gelten6667`, `gilt94`, `unterhalt94MitBeitraegen`, `beiBemessung69`, `unterhaltOhneSchuld` | § 69 | stimmt |
| `gesetzlicherTeil`, `vertraglicherTeil` | § 69a Abs 1 | stimmt |
| `unterhaltOhneVereinbarung` | § 69a Abs 2 | Abweichung (6) |
| `faelligAm`, `abfindungVerlangbar`, `monatsbetrag` | § 70 | stimmt; Satz 3 fehlt (7) |
| `ehegattenAnteil`, `verwandtenAnteil`, `verwandteHaftenAuch`, `uebergang`, `fuerVerwandten` | § 71 | stimmt (‚vor‘ als Aufteilung; der Ausfall der Verwandten ist nicht gerechnet) |
| `fruehestens`, `forderbar` | § 72 | stimmt |
| `unterhalt73`, `mitMehrbedarf`, `verwirkt`, `erloschen` | §§ 73–75 | stimmt; `ruht` siehe 16 |
| `bleibtNachTod`, `bestattungskosten`, `gehtAufErben`, `erbenBetrag` | §§ 77, 78 | stimmt |
| `nichtAnzuwenden107`, `vereinbarungNichtig80` | §§ 107, 80 | stimmt |
| `gerichtEntscheidet`, `drittesEigentumZulaessig`, `beiGemeinsamemWE`, `erlaubt89` | §§ 85, 86 Abs 2, 90 Abs 2, 89 | stimmt |
| `zulaessig86`, `zulaessig87` | §§ 86, 87, 90 Abs 1 | Abweichung (9) |
| `zustimmungNoetig88`, `entgeltFestsetzen`, `wohnrechtBesteht88` | § 88 | stimmt |
| `innenverhaeltnisBestimmbar`, `ausgleichsbetrag`, `stundungOderRaten` | §§ 92, 94 | stimmt |
| `uebertragbarerBetrag` | § 96 | Abweichung (10) |
| `formWirksam` | § 97 Abs 1, 5 | stimmt |
| `abweichung97` | § 97 Abs 2, 3 | Abweichung (2, 3, 4) |
| `ausspruch98`, `antragRechtzeitig`, `buergeBelangbar` | § 98 | stimmt (‚Kreditverbindlichkeit‘ ist Annahme der Eingabe) |
| `gilt43Abs2Satz2`, `giltAlsScheidung` | §§ 104, 109 | stimmt |

## Zusatzfragen

1. **Übergang:** Art VII Z 4: Ereignis Verhandlungsschluss erster Instanz, Stichtag 1. 1. 2000, Grenztage in `Geltung.unterhalt1999` richtig, aber unbenutzt (1). Art XXIII § 3 Abs 4: nur als Eingabe `urteilAlt55`; Abs 5/6 zu § 67 nicht gerechnet (Text nicht gelesen). Art 18 § 3: 31. 12. 2009 / 1. 1. 2010 richtig in `formWirksam` und `zulaessig87`, fehlt in `abweichung97` (3); in § 98 unschädlich (nur der Verweis § 97 Abs 2 statt Abs 5). 2. ErwSchG: 30. 6. / 1. 7. 2018 richtig. BGBl I 135/2009: keine Weiche nötig. BGBl I 52/2004: siehe 5. KindRÄG 2001: in den verglichenen Bestimmungen keine Änderung bemerkt. Fassungsvergleich 1979 und 31. 12. 2009: §§ 70, 71, 73, 74, 77, 78, 80, 85, 94 gleich; § 68 (1979) nennt die Verwandten; § 75 und § 88 ohne Partnerschaft; § 97 alt anders; § 98 erst später eingefügt (1986 vorhanden, 1984 nicht); § 69a ohne Abs 2 bis 1999.
2. **§ 67/§ 68:** Null ist zulässig; ganz befreit nur bei Gefährdung und Vermögensstamm (Abs 2). § 68 ‚kann‘ geht im Billigkeitsbetrag auf; Verwandte siehe 12.
3. **§ 68a:** Vermutung endet am fünften Geburtstag (richtig); beidseitig widerlegbar ist Lesart und genannt. Absehen von der Befristung bleibt `offen` (richtig). Abs 2 und Abs 3 vollständig; Gewicht der Verfehlungen steckt in der Wertung. Übergang: 1.
4. **§ 69:** Abs 1 bis 3, § 94 ABGB samt Beiträgen und Abs 2 Satz 3 in Ordnung. § 69a bei unwirksamer Vereinbarung: Abs 2 greift; Altfälle: 6.
5. **§§ 70–72:** monatlich im Voraus, Kapitalabfindung nur auf Verlangen des Berechtigten, voller Sterbemonat richtig. Der Erste als Fälligkeitstag wird an freien Tagen nicht verschoben (Lesart, nicht genannt). G 76/01 (Volltext) hebt genau die Wortfolge zur Jahresgrenze auf, mit Ablauf des 31. 7. 2004; im Anlassfall und für spätere Tatbestände gilt sie nicht, für früher verwirklichte schon. OGH 3 Ob 78/05z wendet in einem erstinstanzlich am 18. 6. 2004 entschiedenen Verfahren die alte Fassung an. Die Grenze ist damit für Neues ganz weg; der Mischfall `offen` ist vertretbar. Verjährung (§ 1480 ABGB) bleibt und ist als nicht modelliert genannt.
6. **§§ 73–78:** sittliches Verschulden, Verwirkung, Erlöschen, Übergang auf die Erben richtig. § 78 Abs 2 gegen RS0057452: die Lesart ist vertretbar; die Obergrenze des RS ist der Umfang der Pflicht, der Text nimmt nur § 67 aus. Reinnachlassgrenze (RS0123573) nur genannt.
7. **§§ 85–96:** Befunde 9, 10. Dienstwohnung und Zustimmungen richtig. `ausgleichsbetrag` ruft `Aufteilung.ausgleichszahlungAnB` auf (Anteil von A abgerundet auf Cent).
8. **§ 97:** Form je Gegenstand richtig; Abweichung: 2, 3, 4.
9. **§ 98:** Ausfallsbürgschaft und drei Schritte richtig; ‚angemessene Frist‘ nicht Eingabe (genannt). RS0119988 verlangt, dass die Verbindlichkeit Gegenstand der Aufteilungsentscheidung ist; das Ergebnis `offen` ist dennoch vorsichtig genug.
10. **§§ 104–110:** § 107 steht nicht im Widerspruch zu `UnterhaltKindUndVertrag`. § 109: `false` für Tisch und Bett ist ein Umkehrschluss, der Doc-Text ‚die § 109 nennt‘ trifft für diesen Konstruktor nicht zu; ohne Ergebniswirkung nicht gezählt. § 110: 8.
11. **Fristen:** §§ 95/98 rücken am freien Tag (`inJahresfrist95`), Karfreitag `offen`. § 68a-Befristung und die alte Jahresgrenze des § 72 sind Zeiträume ohne Handlung am Ende und bleiben zu Recht stehen. Test: 11.
12. **Ergebnistypen:** siehe 1, 3, 6. Tote Parameter keine gefunden.
13. **@key / @nicht-modelliert:** §§ 70 Abs 1 S 3, 98 Abs 3, 110 tragen nicht (7, 8); §§ 70 Abs 1 S 4, 84, 93, 97 Abs 4 tragen; § 108 aufgehoben. `p80/t1/satz1` wird nur zitiert, nicht gerechnet (unschädlich).
14. Siehe Tabelle unten.
15. **Andere Module:** `betrag67` = EPG (bewiesen), frühester Tag § 72 = § 22 Abs 2 EPG (bewiesen). Zu `Aufteilung` passt § 87; Frage Mietwohnung übergeht § 82 Abs 2 (5). Keine widersprechende Antwort in ABGB, AußStrG, MRG, WEG gesehen (nicht systematisch).
16. **Fragen:** verständlich, kurz, mit praktischem Weg; Frist des § 95 genannt. Mängel: 5, 13, 14, 15.
17. **Geänderte veröffentlichte Ergebnisse:** keine (nur neue Module, neue Weiche, neue Fragen; Zeilenumbruch in `Wiederverheiratung`). Kein Eintrag in CORRECTIONS.md nötig.
18. Siehe Werkzeuge.

**Paket 1:** Keine Signatur, die Paket 2 benutzt, ist von dessen Befunden betroffen. Befund 14 dort (Ruhen fehlt bei `UnterhaltGrundsatz`) kann beim Fix auf `UnterhaltWegfall.ruht` verweisen. Beim Zusammenführen auf `Geltung` und `Fragen/Eherecht.lean` achten.

## Rechtsprechung: Einordnung gegen den Rechtssatztext

| Nummer | Ergebnis |
|---|---|
| RS0126687, RS0126860, RS0130962, RS0126684, RS0126871, RS0114253 | passt |
| RS0047949, RS0057450 | passt nicht (12) |
| RS0117322, RS0118836, RS0118901, RS0126685, RS0128684 | passt |
| RS0116387 | passt, im Code nicht umgesetzt (1) |
| RS0115545, RS0057332, RS0057266, RS0114830, RS0114831, RS0122991, RS0109252 | passt |
| RS0107630, RS0108788 | passt |
| RS0114142, RS0106452, RS0122059, RS0057365, RS0120230, RS0033341, RS0034969 | passt |
| RS0109823, RS0057383, RS0078153, RS0057404, RS0114621, RS0114056, RS0016547, RS0047108, RS0047086, RS0001011, RS0129443 | passt (RS0001011: 16) |
| RS0123573, RS0012991, RS0057473, RS0057452, RS0057522, RS0057510 | passt |
| RS0057884, RS0057905, RS0057652, RS0057760, RS0057770, RS0057757, RS0131428, RS0057804, RS0057867, RS0057830 | passt |
| RS0126545, RS0057385, RS0008548, RS0130109, RS0057550, RS0057583, RS0134902, RS0134903 | passt |
| RS0135264, RS0113794, RS0057619, RS0057710, RS0125296, RS0057629 | passt |
| RS0135265 | Satz passt, Darstellung unvollständig (4) |
| RS0119988, RS0057638, RS0127851, RS0057723, RS0057729, RS0056361 | passt |

Im Volltext gelesen (teils nur die einschlägigen Stellen): G 76/01, 1 Ob 95/24p, 3 Ob 78/05z; in 10 Ob 85/04d, 10 Ob 90/05s und 5 Ob 63/05h nur kurze Auszüge.

## Werkzeuge

* `stellen --streng`: 61/61 Absätze, 96/96 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (Paketmodule, `Geltung`, `Fragen/Eherecht`): 0 Fehler, 0 Hinweise; 79 Zitate geprüft. `hinweise --nur-fehler` (Repo): 0.
* `zitate_gate`: unter dem Bestand, keine Zeile zu EheG.
* `kernlogik`: 0 harte Verstöße, 2 allgemeine Warnungen.
* `doppelte-saetze`: nichts zu EheG.
* `mutiere`: nicht gelaufen (Vorgabe); Angaben des Paketberichts nicht geprüft.

## Satz für Satz

§ 67 ok · § 68 12 · § 68a 1 · § 69 ok · § 69a 6 · § 69b 1 · § 70 7 · § 71 ok · § 72 ok · §§ 73, 74 ok · § 75 16 · §§ 77, 78, 80 ok · §§ 85, 88, 89, 92, 94 ok · §§ 86, 87, 90 9 · § 96 10 · § 97 2, 3, 4 · § 98 8, 11 · §§ 104, 107, 109 ok · § 110 8 · §§ 76, 79, 84, 93, 108 nur Zuordnung.

## Eigene Mutanten

Keine (nichts gebaut).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Kompilieren, Gate, Mutation. Wortlaut von Art XXIII BGBl 280/1978 und der übrigen Novellenartikel außer Art VII BGBl I 125/1999 (Art 18 § 3 nach dem Zitat im Modul `AussStrG/Uebergangsrecht`). Fassungen der §§ 72, 76, 79, 84, 86, 89, 90, 92, 93, 95, 96, 104–110. Volltext zu RS0057452. Nicht abgefragte Rechtssätze. RIS-Schreibfehler: nur ‚Herabseztung‘ in § 78 Abs 2 (so in der Konsolidierung).

## Summe und Urteil

Klasse 1: 5 · Klasse 2: 5 · Klasse 3: 1 · Klasse 4: 7.

1. K1: §§ 68a, 69b ohne Weiche 2000.
2. K1: § 97 Abs 5 fehlt beim Abweichen.
3. K1: § 97 Abweichen ohne Übergang 2010.
4. K1: Ausgleichszahlung bei Errungenschaftswohnung fehlt.
5. K1: Frage Mietwohnung ohne § 82 Abs 2.
6. K2: § 69a Abs 2 für Altfälle.
7. K2: § 70 Abs 1 Satz 3 nicht gerechnet.
8. K2: § 98 Abs 3, § 110 nicht gerechnet.
9. K2: § 90 Abs 1 zu weit.
10. K2: § 96 Höchstwert statt Gesamtteil.
11. K3: § 98 Fristtest ohne Grenztage.
12. K4: RS0047949/RS0057450 alte Fassung.
13. K4: Frage neue Beziehung ohne Vertrag.
14. K4: Frage Mietwohnung, falscher Adressat beim Kündigen.
15. K4: Frage Betreuungsunterhalt, Lücken.
16. K4: `ruht` und Beginnmonat.
17. K4: Paketbericht zum Übergang.
18. K4: ‚Nicht modelliert‘ in `Aufteilung` veraltet.

**Urteil: nicht reif.** Die Fixes sind klein und klar umrissen, ändern aber Signaturen (`abweichung97`, die Funktionen zu § 68a, § 69b und § 69a Abs 2); danach kurz nachprüfen.

## Erledigung

Alle 18 Befunde am Normtext und an den Entscheidungen geprüft; alle tragen. Stand: 23. Dezember 2026.

| Nr | Erledigung |
|---|---|
| 1 | `betreuungsunterhalt`, `gestaltungsunterhalt` und `anwendbar69b` haben den Tag des Verhandlungsschlusses als Eingabe (`Geltung.unterhalt1999`). Art VII Z 4 sagt, §§ 68a und 69b sind nur auf Scheidungen ohne geschlossene Verhandlung anzuwenden; für Altfälle gibt es daraus nichts (`some 0`, `.nein`), so auch RS0116387. |
| 2 | `abweichung97` hat `imVerfahren`: bei Vereinbarungen nach Abs 5 `keinAbweichen` (kein Verbot aus anderen Gründen). |
| 3 | `abweichung97` hat den Antragstag; vor 2010 `nichtGeregelt` (die alte Fassung `NOR12024838` kennt keine Abs 2 bis 4). |
| 4 | Eingabe `errungenschaft`, eigener Ausgang `ausgleichszahlung` (1 Ob 95/24p, Volltext gelesen, Punkt 8.2). Ergebnis als Typ `Abweichung` mit `Verfeinerbar` und `abweichung97_monoton`. |
| 5 | Die Antwort nennt § 82 Abs 2; der Beweis zeigt `Aufteilung.aufteilbar` mit und ohne die drei Ausnahmen. |
| 6 | `unterhaltOhneVereinbarung` hat den Tag; § 69a Abs 2 gab es vor 2000 nicht (`NOR12024810`), Art VII regelt ihn nicht: für Altfälle `none`, außer das Ergebnis ist in beiden Lesarten null. |
| 7 | `sicherheitZuLeisten` (§ 70 Abs 1 Satz 3). |
| 8 | `einwendungGesperrt983` (§ 98 Abs 3) und `tatsacheFreiNach110` (§ 110). |
| 9 | § 90 Abs 1 nach Wortlaut: die Übertragung anderer Rechte ist ein eigener Fall ohne die Schranke (§§ 86, 87). Das Anwartschaftsrecht auf Wohnungseigentum behält sie (Analogie, RS0057900). RS0057673 fasst § 90 Abs 1 als ‚Übertragung oder Begründung von dinglichen Rechten‘ zusammen; er entscheidet die Frage nicht und steht mit diesem Vorbehalt im Kopf. |
| 10 | `uebertragbarerBetrag` hat eine Eingabe für den insgesamt anerkannten oder geltend gemachten Teil. |
| 11 | `ehegAntragNachFrist` mit letztem Tag, Tag danach, Feiertag (6. Jänner 2026) und Karfreitag 2026. |
| 12 | RS0047949 und RS0057450 als Judikatur zur alten Fassung (`NOR12024808`) gekennzeichnet. |
| 13 | Die Frage nennt den Vertrag; `zahlungRuht` mit Satz (RS0016547). |
| 14 | Antwort: rasch beraten lassen, wenn die andere Person kündigen will. |
| 15 | Antwort mit §§ 50, 52, Absehen von der Befristung und § 72. |
| 16 | Doc-Text von `ruht` nennt den Beginnmonat (RS0001011). |
| 17 | Paketbericht zum Übergang, zu den Lesarten und zum Wortvergleich berichtigt. |
| 18 | ‚Nicht modelliert‘ in `Aufteilung` nachgezogen. |

Dazu: der Erste als Fälligkeitstag rückt nicht (als Lesart in `Unterhaltsleistung`); zu § 109 und der Trennung von Tisch und Bett heißt
`false` nur, dass § 109 nicht gleichstellt; `UnterhaltGrundsatz` verweist zum Ruhen auf `UnterhaltWegfall.ruht`.

**Geänderte Signaturen:** `betreuungsunterhalt`, `gestaltungsunterhalt`, `anwendbar69b`, `unterhaltOhneVereinbarung` (je `schluss` zuerst);
`abweichung97` (`antrag`, `imVerfahren`, `errungenschaft`, Ergebnis `Abweichung`); `uebertragbarerBetrag` (zwei statt drei Argumente);
`Anordnung86` (`eigentumUnbeweglich`, `anwartschaftWohnungseigentum`, `sonstigeRechteUnbeweglich` statt `unbeweglichUebertragen`);
`Anordnung87` (`eigentumUebertragen`, `dinglichesRechtUebertragen` statt `dinglichUebertragen`). `Geltung`, `neu2009Nr75` und
`forderbar` sind unverändert. Kein veröffentlichtes Ergebnis ist geändert, daher kein Eintrag in CORRECTIONS.md.

**Mutation** (`tools/mutiere.py -j 1` über die neun geänderten Module mit Definitionen): keine Definition ohne Killer. Überlebende:
vertauschte Argumente von `Wertung.und`/`Wertung.oder` (auch über `befreit`) und `befristungHoechstens` mit `<` statt `<=` (gleiches
Ergebnis). Eine Lücke bei `zahlungRuht` (Ende und Mahnung vertauscht) ist durch ein Beispiel geschlossen. Ohne brechenden Mutanten
bleibt nur der Hilfssatz `ehegAusWertung_monoton`.

**Offen:** Ob § 69a Abs 2 für Scheidungen vor 2000 gilt; ob vor 2010 nach früherer Rechtsprechung von Vereinbarungen abgewichen werden
konnte (nicht geprüft); ob eine vor der Ehe gemietete Wohnung ‚eingebracht‘ ist, ist nicht an einem Rechtssatz geprüft (4 Ob 194/11z
nennt sie nur im Sachverhalt so). Kein Gate, kein Vollbau.


## Gate

Volles Gate am 23. Dezember 2026 auf `5baf7e2c`: alle Spalten 0; die Negativkontrollen wurden übersprungen, weil kein Prüfcode geändert ist.
