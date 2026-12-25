# Review AktG Paket 7b (§§ 225c bis 234), Zweig aktg-7b

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Unabhängiger zweiter Leser. Stand 25. Dezember 2026. Nichts gebaut, nichts mutiert, kein Gate, im Zweig nichts geändert.

**Urteil: nicht reif.** Drei Stellen rechnen falsches Recht (B1 bis B3), eine vierte ältere liegt in GmbHG (B4). Die Korrekturen sind klein, ändern aber Ergebnisse und Sätze.

## Befunde

1. **Klasse 1, § 225h Abs 1 Satz 2 (`10002070/p225h/abs1/satz2`), AktG/Gremium225g.lean:370.** `vergleichWirkung225h` sagt ab 1. August 2009 ‚ein Vergleich beendet das Schlichtungsverfahren‘. Diesen Satz gibt es erst seit 1. August 2019 (die alte Fassung `NOR12038739` hat ihn nicht), und § 262 Abs 42 nennt § 225h Abs 1. Richtig: diese Komponente über `Regime225` führen (alt: nicht geregelt) und den Satz `geltung_225g` anpassen.
2. **Klasse 1, § 225m Abs 6 Satz 2 (`10002070/p225m/abs6/satz2`), AktG/Gremium225g.lean:429.** `berichtsverguetung225m` gibt `none` für Anträge bis 31. Juli 2010. § 262 Abs 21 nimmt gerade diesen (vorletzten) Satz aus: „§ 225m Abs. 6 vorletzter Satz … ist anzuwenden, wenn das Gutachten gemäß § 225g Abs. 1 nach dem 31. Juli 2010 erstattet wurde.“ Richtig: auf den Tag der Gutachtenerstattung abstellen; Doc-Text und Satz mitziehen. § 262 Abs 21 auch im Modulkopf nennen.
3. **Klasse 1, § 233 Abs 2 (`10002070/p233/abs2/satz1`, `satz2`), AktG/Neugruendung233.lean:157.** `bestellungWirksam233` macht ‚Satzung ist Teil des Vertrags‘ (Satz 1) zur Voraussetzung der Bestellung, gibt bei weniger als zwei Zustimmungen ‚nein‘ und bei allen Zustimmungen ‚ja, wirksam‘. Satz 1 ist keine Voraussetzung, Satz 2 nennt mit „bedarf“ nur eine notwendige. Richtig: Satz 1 getrennt rechnen; fehlende Zustimmung schließt aus, sonst nicht geregelt; unvollständige Liste `none`.
4. **Klasse 1 (bestand schon auf main), § 226 Abs 1 über § 96 Abs 2 GmbHG, GmbHG/Verschmelzung96.lean:346.** `sicherheit96` rechnet für jede Eintragung sechs Monate ab der Eintragung. Für Eintragungen vor dem 1. Dezember 2022 lief die Frist „nach der Veröffentlichung der Eintragung“ (`NOR40119932`). Vorschlag: den Rechenkern ohne Datumsgrenze abtrennen (den `sicherheit226` mit dem Veröffentlichungstag braucht) und `sicherheit96` vor dem 1. Dezember 2022 `none` geben lassen oder den Veröffentlichungstag verlangen. CORRECTIONS-Zeile: ‚**Gläubigerschutz bei GmbH-Verschmelzung, `GmbHG/Verschmelzung96.lean` (§ 96 Abs 2 GmbHG mit § 226 Abs 1 AktG):** alt: `sicherheit96` zählte die sechs Monate auch für Eintragungen vor dem 1. Dezember 2022 ab der Eintragung, eine Meldung knapp nach diesem Ende war `ausgeschlossen`; neu: Frist ab der Veröffentlichung der Eintragung (bzw. ohne diesen Tag keine Antwort).‘
5. **Klasse 2, § 225e Abs 2 Satz 3 (`p225e/abs2/satz3`), AktG/Ueberpruefung225c.lean:193 und Satz `raender_225e`.** Ein Antrag nach dem ersten Monat, aber vor der Bekanntmachung eines fremden Antrags ist hier entschieden ‚verspätet‘. Der Text sagt nur, dass man „binnen eines weiteren Monats nach dieser Bekanntmachung“ stellen kann; über einen verfrühten Antrag sagt er nichts ausdrücklich. Richtig: `offen` (bei erfüllter Z 1) oder als Lesart benennen.
6. **Klasse 2, § 225l Abs 3 (`p225l/abs3`), AktG/Ausgleich225i.lean:262 und :289.** Die erste Rechtsfolge fehlt: Bei mangelhaften Erläuterungen ist der Antrag „jedenfalls als zur zweckentsprechenden Rechtsverfolgung gestellt anzusehen (Abs. 1)“. `antragstellerKosten225l` kennt den Mangel nicht und kann den Antragstellern trotzdem Kosten nach Billigkeit zuweisen. Richtig: den Mangel als Eingabe führen; bei offener Wertung in Abs 3 `offen` statt `none`.
7. **Klasse 2, § 225m Abs 2 (`p225m/abs2/z1`, `z3`), AktG/Gremium225g.lean:395.** `besetzungVollstaendig225m` meldet ‚vollständig‘ ohne Vorsitzenden, ohne die zwei Beisitzer der Z 2 samt Ersatzmitgliedern und ohne die Beisitzer der Z 3 selbst (nur deren Ersatzmitglieder werden gezählt). Richtig: alle bestellten Funktionen als Eingaben oder die Funktion enger benennen und ‚nicht geregelt‘ statt `true`.
8. **Klasse 2, § 227 Abs 1 mit § 232 Abs 1 Satz 2, AktG/Glaeubiger226.lean:171.** `ersatz227` sagt ‚schuldet‘ auch dort, wo bei Alleinbesitz gegenüber der Gesellschaft und ihrem Aktionär keine Haftung besteht (`haftung232`). Richtig: Geschädigten und Alleinbesitz als Eingaben, oder an `haftung232` anschließen.
9. **Klasse 2, § 228 Abs 1 Satz 3 (`p228/abs1/satz3`), AktG/Glaeubiger226.lean:205.** Seit der Aufhebung ist jedes Aktionärsantragsrecht `offen`, auch für jemanden, der die alten Schwellen erfüllt. Ob man den Verweis als leer (keine Schwelle) oder als starr (alte Schwellen) liest: Wer die Schwellen erfüllt, ist nach beiden Lesarten berechtigt. Richtig: dann `besteht`, sonst `offen` (eigene Wertung des Reviews; die dritte Lesart ‚niemand mehr‘ halte ich für fernliegend, sie wäre zu benennen).
10. **Klasse 2, § 230 Abs 1 mit OGH RS0133049, AktG/Glaeubiger226.lean:62 und :291.** Nach 6Ob210/19d kann nach der Eintragung »selbst bei schwersten Mängeln keine Anfechtungs- oder Nichtigkeitsklage erhoben werden«. `klagegegner230` nennt nur den Klagegegner, und die Spannung behandelt nur ‚kann/müssen‘. Richtig: den ersten Halbsatz als eigene Sicht (neue Klage nach Eintragung) führen oder in der Spannung ausdrücklich nennen.
11. **Klasse 2, § 228 Abs 3 Satz 2 (`p228/abs3/satz2`), AktG/Glaeubiger226.lean:261.** Bei ungleichen Einlagen gibt `verteilung228` keine Aktionärsanteile aus, obwohl § 212 Abs 2 sinngemäß gilt und Paket 7a das rechnet (`Verteilung212.verteilung212`). Richtig: nach dem Mergen daran anschließen.
12. **Klasse 3, Frage `frage_verschmelzung_zu_wenig_aktien`, Fragen/Gesellschaften.lean:282.** Der Satz trägt weder die Monatsfrist noch ‚durchgehend Aktionär‘ (kein Fall mit ‚nein‘). Richtig: `antragRechtzeitig225e` (rechtzeitig und zu spät) und `antragsberechtigt225c … .nein` aufnehmen.
13. **Klasse 3, Frage `frage_verschmelzung_sicherheit`, Fragen/Gesellschaften.lean:295.** Der Schlusssatz ‚Soweit Sie schon Zahlung verlangen können, bekommen Sie keine Sicherheit‘ steht nicht im Satz; das Modell antwortet in diesem Fall ‚nicht geregelt‘. Richtig: Fall aufnehmen und das Ergebnis passend machen (der Text „soweit sie nicht Befriedigung verlangen können“ trägt ein ‚ausgeschlossen‘).
14. **Klasse 3, tote Parameter und Nachsprechen.** Ohne Wirkung: `_begehrtCent` (Ausgleich225i:149), `_beschlussDerHauptversammlung`, `_mangel`, `_voraussetzungen235` (Glaeubiger226), `_g`, `_wer` (Neugruendung233), `_e` (`erforderlich232`); darauf ruhen `rfl`-Sätze. `zuzahlungJeAktie225i` gibt seine Eingabe zurück. Im Wesentlichen nur Nachsprechen: `antragsgegner225e`, `ermaechtigungsantrag225e`, `vorschussZulaessig225f`, `prueferKannVerschmelzungspruefer233`, `ersatzorgan234`, `empfaengerNeuerAktien225j`. `gmbhSeite_234` prüft nur eine Funktion des GmbHG-Moduls. `abschnittBestimmtAnderes` (Neugruendung233:212) ist ein Bool, der bei „soweit“ alle Gründungsunterlagen erlässt.
15. **Klasse 3, @key ohne Rechnung.** `p225m/abs6/satz3` an `zunaechstTraegt225l` (keine Fallart Gremiumsvergütung), `p234/abs2/satz1` an `ersatzorgan234` (die sinngemäße Geltung der §§ 220 bis 233 wird nicht gerechnet), `p225f/abs2/satz1` an `haftungVertreter225f` (Stellung und Ermessen werden nicht gerechnet).
16. **Klasse 4, Spannungen ohne gültige ‚Art‘.** ‚Teleologische Reduktion‘ (Ueberpruefung225c:58, Ausgleich225i:50) und ‚Verschärfung‘ (Glaeubiger226:62) sind keine Schlüssel aus AGENTS.md; `site/build.py` warnt. Richtig: ‚Einschränkung‘, ‚Einschränkung‘ und für RS0133049 ‚Einschränkung‘ oder ‚Höchstgericht‘.
17. **Klasse 4, Prosa.** (a) Befund in Vereinfacht231:50 sagt ‚entfallen … Haftung‘; es entfällt nur die Haftung gegenüber Gesellschaft und Aktionär, nicht gegenüber Gläubigern. (b) `beantwortungsberechtigt225e`: Parameter `selberEinzelne` unverständlich, Doc sagt ‚nicht‘, Ergebnis ist ‚nicht geregelt‘. (c) Frage 1: ‚bekommen Sie einen Ausgleich in Geld‘; die Gesellschaft kann ermächtigt werden, Aktien zu geben (§ 225e Abs 3). (d) Bei RS0113264 fehlt, dass Aktionäre mit zurückgewiesenem Antrag vom gemeinsamen Vertreter vertreten werden; `Nichtantragsteller225f` sollte das sagen. (e) `gesamtwert225i`, `ratgVorGremium225l`, `kostengrundlage225l` geben bei `Regime225.offen` `none`, andere Funktionen `offen`.

## Werkzeuge

* `tools/stellen.py --streng`: 69/69 Absätze, 140/140 Sätze; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py` und `--nur-fehler`: 0 Fehler, 0 Hinweise; 18 Rechtssatz-Zitate offline nicht prüfbar (nicht im Zwischenspeicher).
* `verify/zitate_gate.py`: Bestand unter der Marke (1512 gegen 1581), keine Zeile zu den neuen Dateien.
* `verify/kernlogik.py`: 0 harte Verstöße; keine Zeile zu den neuen Modulen.
* `doppelte-saetze.py`, `spannung-namen.py`: ohne Ausgabe.
* Mutation: kein Lauf (Vorgabe). Die Zahlen und die ‚19 gleichwertigen‘ im Paketbericht sind **nicht nachgeprüft**.
* Modulköpfe: jedes Modul hat einen verständlichen Abschnitt **Befunde** und den Schlusssatz.
* Grenztests: die Fristen und Schwellen haben Randfälle. Es fehlen Fälle für B2 (Antrag vor, Gutachten nach dem 31. Juli 2010) und B1 (Regime alt).

## Zusatzfragen

1. **§§ 225c, 225d.** Aktionär vom Beschluss bis zur Antragstellung, kein Verzicht, Glaubhaftmachung nur für lit a: stimmt. VfGH G175/10 (21. 9. 2011) im Volltext: aufgehoben ist genau die Wortfolge ‚, und 2. entweder a) … oder b) …‘ in § 225c Abs 3, also die ganze Z 2; „Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“; keine Frist, keine Rückwirkung; § 228 wird nicht berührt. Alte Fassung bis 9. 11. 2011 (`NOR40109374`), neue ab 10. 11. 2011 (`NOR40132743`); die Stichtage stimmen. Der Anlassfall ist berücksichtigt. `offen` für § 228 trägt nur für Aktionäre unter den alten Schwellen (B9).
2. **§ 225e.** Ein Monat ab Bekanntmachung der Eintragung, weiterer Monat: stimmt (B5 zum verfrühten Antrag). Freier letzter Tag: beide Lesarten, bei Abweichung `offen`; richtig, denn 6Ob317/03s (OGH) ließ die Einordnung ausdrücklich offen. Rekurs vier Wochen: stimmt. Abs 4 gegen RS0133932 (6Ob148/21i, OGH, Volltext): Einordnung richtig, nur Antragsteller gegen Antragsteller; zum gemeinsamen Vertreter sagt die Stelle nichts, das Modell schränkt dort nichts ein.
3. **§§ 225f bis 225h, 225m.** Unterbleiben nur bei Verzicht aller Antragsberechtigten ohne Antrag: stimmt; leere Menge `offen` ist vertretbar. Innehalten: Zustellung 10. 3. 2025, Gutachten 1. 7. bis 1. 10. 2025 (92 Tage), Ende 10. 6. 2026, Verlangen ab 11. 6.: nachgerechnet, stimmt. Drei bzw. fünf Mitglieder, alle anwesend, mehr als die Hälfte sämtlicher Stimmen: stimmt. Vergleichsform: Der Befund zum Verweis ist bestätigt (alte Fassung: Satz 1 ‚Das Gremium hat … hinzuwirken‘, Satz 2 die Form; neu steht die Form in Satz 1). Alter 75, fünf Jahre: stimmt. Vergütung: 61 Minuten sind drei halbe Stunden, Vorsitz 3 × 200 = 600 Euro, übriges Mitglied 300 Euro; vor dem 1. 12. 2022 160 und 80. Deckel 2500 bzw. 4000 Euro: Beträge stimmen, der Stichtag nicht (B2). Ein Deckel für Sitzungsgelder steht nicht im Text.
4. **§§ 225i bis 225l.** Gleiche Zuzahlung je Aktie ohne Verzicht: stimmt; RS0132876 passt. Zinsen ab dem Tag nach der Eintragung: stimmt; 100 000 Euro × (1,53 + 2) % × 365/365 = 3530 Euro. ‚zu diesem Zeitpunkt‘ trägt den festen Satz; ‚jeweils‘ ist nur eine benannte Gegenlesart. Zusätzliche Aktien, Bekanntmachung, getrennte Kosten: stimmen; Lücke in Abs 3 (B6).
5. **§ 226.** Sechs Monate, Gefährdung glaubhaft, Stichtag 1. 12. 2022 (§ 262 Abs 44, ohne eigene Übergangsregel; der Abs sollte im Modulkopf genannt werden): stimmt. `sicherheit96` ist für ältere Eintragungen falsch (B4). Abs 3: stimmt. Unterschied zu § 178: im Kopf genannt (dort keine Gefährdung verlangt).
6. **§§ 227 bis 230.** Gegenbeweis, § 84 Abs 4 Satz 1 nicht, fünf Jahre ab Bekanntmachung, besonderer Vertreter, Gläubiger: stimmen (B8, B9). Verteilung: Erlös 1000, offene Forderung 700 − 200 = 500, säumiger Gläubiger 0, Rest 500 im Verhältnis 300 : 100 = 375 und 125, Säumige 0: stimmt (B11). § 230 gegen RS0133049 (6Ob210/19d, Volltext): Bestandschutz und Schadenersatz stimmen; der OGH erstreckt ihn auch auf die Nichtigkeit und lässt Straftaten offen; zur neuen Klage nach Eintragung B10.
7. **§§ 231, 232.** 1000 − 10 − 10 = 980; 9 × 980 = 8820 = 10 × 882: entbehrlich. Zehn Prozent: 100 von 1000 ja, 101 nein. Fünf Prozent ‚erreichen‘ und ein Monat: stimmen. Alle Aktien direkt oder indirekt: stimmt. Keine Hauptversammlung der übertragenden bei Alleinbesitz; Wartemonat, wenn in keiner eine stattfindet: stimmt. Verzicht aller: §§ 220a bis 220c und § 221a Abs 1 bis 3 entfallen, Abs 4 bis 6 nicht: stimmt.
8. **§§ 233, 234.** Verweisliste Wort für Wort richtig: gelten §§ 220 bis 222, 224 Abs 1 Z 2, Abs 2, 4, 5, §§ 225 bis 228, 230, 232 Abs 2; nicht §§ 223, 224 Abs 1 Z 1 und Abs 3, 229, 231, 232 Abs 1, 1a, 3. Altes Recht zur Prüfung (`NOR40070176`) stimmt. GmbH-Seite §§ 97 bis 100 GmbHG, drei Viertel: stimmt. ‚jedenfalls dann‘ ohne Umkehrschluss: stimmt. B3 zu Abs 2.
9. **Fragen und Schnittstellen.** Beide Antworten beginnen klar, haben höchstens fünf Sätze, sprechen mit ‚Sie‘, keine Sätze über das Modell; keine falsche Entwarnung. ‚Umtauschverhältnis‘ ist der Fachbegriff des Gesetzes. Mängel: B12, B13, B17c. Zu Paketen 1 bis 6 keine abweichende Rechnung gefunden (§ 230 überlässt die Anfechtungsgründe Paket 6). Paket 7a: nur B11 und die Fragen-Datei beim Mergen; §§ 220 bis 225b werden nicht nachgebaut. `UmwG/Umwandlung` rechnet Zinsen nach eigener Vorschrift, keine Doppelung. Verjährung und § 10 UGB: keine abweichende Rechnung gesehen (nur stichprobenweise gesucht). `GmbHG/Verschmelzung96`: B4; `rechteInhaber96` und `sonderrechteGewahrt226` rechnen denselben Abs 3 verschieden tief. Die ungelesenen Textsuch-Treffer zu §§ 225f, 225j, 227, 228, 231 wurden **nicht** stichprobenweise gelesen (Abrufgrenze).
10. **Rechenprobe.** 225c: Eintragung 10. 3. 2026, Ende Freitag 10. 4.; Antrag 15. 4. bekannt gemacht, weiterer Monat bis 15. 5. Gremium: siehe 3. Ausgleich: siehe 4. Gläubiger: Eintragung 8. 6. 2026, Ende am Feiertag 8. 12., daher 9. 12. Vereinfacht: siehe 7. Neugründung: drei Ja von vier sind 75 %, nicht verfehlt.
11. **Nicht modellierte Stellen.** Ueberpruefung225c und Vereinfacht231 haben keine. Gremium225g: `p225f/abs5/satz2` (Grund deckt nur die Höhe, nicht ‚Teil der Verfahrenskosten‘; über `zunaechstTraegt225l` abgedeckt), `p225g/abs1/satz1` trägt, `abs3` trägt, `abs4` trägt, `abs6/satz1` trägt (Kostenfolge über `.schlichtung`), `p225h/abs2/satz1` und `satz4` tragen, `p225m/abs5` trägt. Ausgleich225i: `p225j/abs2/satz5` trägt (Verweis auf § 223 Abs 1). Glaeubiger226: `p228/abs4/satz2` und `satz3` tragen (Ermessen). Neugruendung233: keine. Keine dieser Stellen gibt eine Frist her.
12. **Ergebnistypen.** B1, B3, B5, B6, B7, B9, B14, B17e.
13. **@key.** B15. Die übrigen stichprobenweise in Ordnung.
14. **Rechtsprechung** (Gericht und Geschäftszahl aus dem gelesenen Dokument):

| Nummer | Gericht, Geschäftszahl | Einordnung |
|---|---|---|
| RS0112536 | OGH 6Ob199/99d | passt |
| RS0133932 | OGH 6Ob148/21i (Volltext) | passt |
| RS0113264 | OGH 6Ob31/00b, 6Ob170/01w, 6Ob161/05b | passt, unvollständig genutzt (B17d) |
| RS0130979 | OGH 6Ob31/16a | passt (der Ausschluss des Antragstellers steht im Rechtssatz selbst) |
| RS0132876 | OGH 6Ob138/19s | passt |
| RS0132877 | OGH 6Ob138/19s | passt; an keine Funktion gebunden |
| RS0114654 | OGH 6Ob121/00p | passt; nicht gerechnet |
| RS0133049 | OGH 6Ob210/19d (Volltext) | passt, siehe B10 |
| RS0133048 | OGH 6Ob210/19d | passt |
| RS0131266 | OGH 6Ob253/16y | passt |
| 6Ob246/20z | OGH (Volltext) | passt: § 225i Abs 1 neu nicht anwendbar, Beschluss vom 23. 6. 2016; Satz 3 neu als Klarstellung aufgefasst |
| 6Ob317/03s | OGH (Volltext) | passt: offen gelassen |
| G175/10 | VfGH (Volltext) | passt |
| RS0118335, RS0124449, RS0123026, RS0112747 | nicht gelesen | **nicht geprüft** |

VfGH zu §§ 225c, 225g, 225m, 226, 232 (Normsuche): kein Treffer. VwGH: §§ 225c, 225g, 225m kein Treffer; § 226 sieben, § 232 einer (u. a. 2011/07/0221), nur aus der Liste, **nicht gelesen**; ob einer ein Ergebnis ändert, ist offen.

Abrufe: 16 Entscheidungsdokumente statt höchstens 15 (ein Rechtssatz-Dokument zu G175/10 zusätzlich zum Volltext).

15. **Übergang.** Vor den verwendeten Fassungen meist `none`: richtig. Ohne Datum und damit zeitlos: `zuzahlungJeAktie225i`, `zunaechstTraegt225l`, `antragstellerKosten225l`, `vertretungskosten225l`, `vollErsatzBeiMangelhaftenBerichten225l`, `vergleichFormgerecht225h`, `fristbeginn231`, `mitglieder225g`, `besetzungVollstaendig225m`; bei gleichem altem Text unschädlich, sonst zu nennen. § 262 Abs 42 und Abs 24 sind richtig erwähnt (bei § 225h Abs 1 nicht befolgt, B1); Abs 21 fehlt (B2), Abs 44 fehlt als Fundstelle. Abs 16 (Einberufung vor dem 1. 8. 2009, §§ 225g Abs 2, 225m Abs 2) ist nicht erwähnt; der alte Wortlaut dazu wurde nicht verglichen.
16. **Werkzeuge.** Siehe oben.

## Wortvergleich je Funktion

‚stimmt‘ heißt: Parameter, Verknüpfung, Ausnahme, Rechtsfolge, Beträge gegen den Stellentext gelesen.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `anspruch225c` | § 225c Abs 1 | stimmt |
| `mindestbeteiligungErfuellt225c` | § 225c Abs 3 Z 2 alt | stimmt |
| `antragsberechtigt225c` | § 225c Abs 3, 4 | stimmt |
| `verzichtWirkt225d` | § 225d | stimmt |
| `aussStrGAnwendbar225e` | § 225e Abs 1 | stimmt |
| `monatsende225e`, `rechtzeitig225e` | § 225e Abs 2 Satz 1 | stimmt |
| `antragRechtzeitig225e` | § 225e Abs 2 Satz 1, 3 | B5 |
| `bekanntmachungInOrdnung225e` | Abs 2 Satz 2, 3 | stimmt |
| `antragsgegner225e`, `ermaechtigungsantrag225e` | Abs 3 | stimmt (B14) |
| `rechtsmittelbefugnis225e` | Abs 4 Satz 1, 2 | stimmt |
| `rekursfristEnde225e`, `rekursRechtzeitig225e` | Abs 4 Satz 3 | stimmt |
| `beantwortungsfristEnde225e` | Abs 4 Satz 4 | stimmt |
| `beantwortungsberechtigt225e` | Abs 4 Satz 4 | stimmt, Prosa B17b |
| `regime225` | § 262 Abs 42 | stimmt; ‚ohne Beschluss neu‘ ist eigene Lesart |
| `vertreterBestellen225f` | § 225f Abs 1, 4 | stimmt (B17d) |
| `haftungVertreter225f`, `bestellbar225f` | Abs 2, 3 | stimmt |
| `entlohnungVertreter225f`, `vorschussZulaessig225f`, `weiterfuehren225f` | Abs 5, 6 | stimmt |
| `jahresende225g`, `fortsetzungVerlangbar225g` | § 225g Abs 1 | stimmt |
| `mitglieder225g`, `beschlussfaehig225g`, `beschlossen225g` | Abs 2, 5 | stimmt |
| `berichtFaelligBis225g`, `neuerlicheBeauftragung225g` | Abs 6 | stimmt (Fristbeginn als Lesart) |
| `auskunftspflicht225g` | Abs 7 | stimmt |
| `vergleichFormgerecht225h`, `genehmigungZuErteilen225h` | § 225h Abs 1 Satz 1, Abs 2 Satz 2 | stimmt |
| `vergleichWirkung225h` | § 225h Abs 1 Satz 2, Abs 2 Satz 3 | B1 |
| `bestellbar225m`, `beisitzerGeeignet225m`, `funktionsende225m` | § 225m Abs 1 bis 4 | stimmt |
| `besetzungVollstaendig225m` | Abs 2 | B7 |
| `satz225m`, `sitzungsverguetung225m` | Abs 6 Satz 1 | stimmt |
| `berichtsverguetung225m` | Abs 6 Satz 2 | B2 |
| `wirkt225i`, `wirksam225i`, `gesamtwert225i` | § 225i | stimmt (B17e) |
| `zuzahlungJeAktie225i` | Abs 1 Satz 3 | Aktien-Alternative fehlt, B14 |
| `zinssatz225j`, `zinsen225j` | § 225j Abs 1 | stimmt |
| `aktienquellen225j`, `neueAusFreienRuecklagen225j`, `neueAktienZulaessig225j`, `pruefungNoetig225j`, `empfaengerNeuerAktien225j` | § 225j Abs 2 | stimmt |
| `bekanntzumachen225k` | § 225k | stimmt |
| `zunaechstTraegt225l`, `vertretungskosten225l`, `ratgVorGremium225l`, `kostengrundlage225l` | § 225l Abs 1, 2 | stimmt (B15) |
| `antragstellerKosten225l` | Abs 1 Satz 2 | B6 |
| `vollErsatzBeiMangelhaftenBerichten225l` | Abs 3 | zweite Folge stimmt, erste fehlt (B6) |
| `sicherheit226` | § 226 Abs 1, 2 | stimmt; ‚soweit‘ als ‚nicht geregelt‘ (B13) |
| `hinweisInVeroeffentlichung226`, `sonderrechteGewahrt226` | § 226 Abs 1 Satz 2, Abs 3 | stimmt |
| `ersatz227` | § 227 Abs 1 | B8 |
| `vereinigung227`, `rechtzeitig227` | Abs 2, 3, § 229 | stimmt (Straftat-Vorbehalt eigene Lesart) |
| `geltendmachung228`, `antragGlaeubiger228`, `aufforderungInOrdnung228`, `auslagenErsatz228` | § 228 | stimmt |
| `antragAktionaer228` | Abs 1 Satz 3 | B9 |
| `offeneForderung228`, `verteilung228` | Abs 3 | B11, sonst stimmt |
| `klagegegner230` | § 230 Abs 1 | Text stimmt, B10 |
| `wirkungBleibt230`, `aenderungOhne235_230` | Abs 2 | stimmt |
| `zustimmungUebernehmende231`, `offenlegungstag231`, `verlangenBerechtigt231`, `hinweisInVeroeffentlichung231`, `verlangenRechtzeitig231` | § 231 | stimmt |
| `fristbeginn231`, `eintragungNachWartefrist232` | § 232 Abs 1a Satz 2 | stimmt |
| `alleAktien232`, `erforderlich232`, `haftung232`, `zustimmungUebertragendeErforderlich232` | Abs 1, 1a | stimmt |
| `anwendbarTrotzVerzicht232`, `informationAufsichtsrat232`, `arbeitnehmerInfo232` | Abs 2, 3 | stimmt |
| `verweisung233`, `giltAls233`, `gruendungsvorschrift233`, `uebernahmePflicht233` | § 233 Abs 1, 3 | stimmt (§ 34 nur Abs 1, die Funktion kennt nur den Paragraphen) |
| `bestellungWirksam233` | Abs 2 | B3 |
| `pruefungNeueGesellschaft233`, `prueferKannVerschmelzungspruefer233` | Abs 3 Satz 4, 5 | stimmt |
| `anmeldungRichtig233`, `eintragungZugleich233`, `veroeffentlichung233` | Abs 4 bis 6 | stimmt |
| `anmeldungVollstaendig233` | Abs 4 Satz 3 | ‚soweit‘ als Bool (B14) |
| `verschmelzbar234`, `ersatzorgan234`, `gmbhRecht234`, `pruefungPflicht234` | § 234 | stimmt (B15) |

## Satz für Satz

§ 225c in Ordnung; § 225d in Ordnung; § 225e B5; § 225f in Ordnung (B15); § 225g in Ordnung; § 225h B1; § 225i B14; § 225j in Ordnung; § 225k in Ordnung; § 225l B6; § 225m B2, B7; § 226 in Ordnung (B4 im GmbHG, B13); § 227 B8; § 228 B9, B11; § 229 in Ordnung; § 230 B10; § 231 in Ordnung; § 232 in Ordnung (B17a); § 233 B3; § 234 in Ordnung.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## RIS-Schreibfehler

§ 225g Abs 6 Satz 3: fehlender Beistrich nach „verlangt hat“.

## Nicht geprüft

Bau, Gate, Mutation; die Angaben des Paketberichts dazu. Vier Rechtssätze (siehe Tabelle) und die VwGH-Treffer. Die ungelesenen Textsuch-Treffer. Ob 6Ob148/21i etwas zu § 225j enthält. Alte Fassungen nur für §§ 225c, 225f, 225g, 225h, 225i, 225k, 225l, 225m, 226, 233.

## Zahl je Klasse

Klasse 1: 4 (davon 1 schon auf main). Klasse 2: 7. Klasse 3: 4. Klasse 4: 2.

**Urteil: nicht reif.**

## Erledigung

Behoben am 25. Dezember 2026 vom Fix-Agenten; jeder Befund wurde am Normtext nachgeprüft (RIS, dazu die früheren Fassungen der §§ 225g, 225h, 225l, 225m und 226). Keiner wurde zurückgewiesen.

1. `vergleichWirkung225h` führt die Beendigung des Schlichtungsverfahrens über `Regime225` (alt nicht geregelt); die alte Fassung `NOR12038739` hat den Satz nicht. Beispiele für neu, alt, offen.
2. `berichtsverguetung225m` nimmt den Tag der Erstattung (§ 262 Abs 21, selbst gelesen); Beispiele für Antrag vor und Gutachten nach dem 31. Juli 2010 und umgekehrt. Abs 16, 21 und 44 stehen im Modulkopf.
3. `bestellungWirksam233` ist geteilt: `vertragVollstaendig233` (Satz 1) und `bestellungZustimmung233` (Satz 2: fehlt eine Zustimmung, ausgeschlossen; alle da, nicht geregelt; weniger als zwei Werte `none`).
4. `GmbHG.Verschmelzung96`: Rechenkern `sicherheitKern96`; `sicherheit96` verlangt für Eintragungen vor dem 1. Dezember 2022 den Tag der Veröffentlichung. Alle Aufrufer gebaut, Zeile in `CORRECTIONS.md`.
5. Verfrühter Antrag vor der Bekanntmachung des fremden Antrags: `offen` (bei erfüllter Z 1), als Lesart und Wortlautfrage ausgewiesen.
6. `antragstellerKosten225l` nimmt den Mangel und die Art des Aufwands: der Antrag selbst ist bei mangelhaften Berichten zweckentsprechend; bei offenem Mangel `offen`. `vollErsatzBeiMangelhaftenBerichten225l` gibt bei offenem Mangel `offen`. Der Text stellt die Fiktion auf den Antrag ab, darum greift sie nicht bei späterem Aufwand.
7. `besetzungVollstaendig225m` fragt alle bestellten Funktionen ab; ‚ausreichende Anzahl‘ ist eine Wertung.
8. `ersatz227` nimmt Geschädigten und Alleinbesitz und schließt an `haftung232` an (vor dem 1. August 2011 bei Alleinbesitz `none`).
9. `antragAktionaer228`: ab den alten Schwellen `besteht`, darunter `offen`; ‚niemand mehr‘ im Kopf genannt.
10. Neu `neueKlageNachEintragung230` (Wortlaut nicht geregelt, RS0133049 ausgeschlossen) und eigener Spannungseintrag.
11. Nicht angeschlossen (Paket 7a nicht auf main). Ergebnis heißt jetzt `nichtGerechnet`; Folgearbeit im Paketbericht.
12. Frage ‚zu wenige Aktien‘ trägt Monatsfrist (rechtzeitig und zu spät), ‚nicht durchgehend‘ und den Ermächtigungsantrag.
13. ‚Soweit … Befriedigung verlangen können‘ ergibt `ausgeschlossen` (auch in `GmbHG`, zweite Zeile in `CORRECTIONS.md`); die Frage trägt den Fall.
14. Wirkungslose Parameter gestrichen. Gestrichen: `zuzahlungJeAktie225i` (Stelle als `@nicht-modelliert`), `antragsgegner225e`, `prueferKannVerschmelzungspruefer233`, `ersatzorgan234` (je `@nicht-modelliert`), `gmbhSeite_234` und die `rfl`-Sätze. Behalten, weil eine Folge daran hängt: `ermaechtigungsantrag225e` (nur erste Instanz), `vorschussZulaessig225f` (ohne Verlangen keiner), `empfaengerNeuerAktien225j` (ausschließlich die Anspruchsberechtigten, keine Einlage). `anmeldungVollstaendig233` prüft ‚soweit‘ je Unterlage.
15. `p225m/abs6/satz3` hängt an der neuen Kostenart `gremiumsverguetung`; `p234/abs2/satz1` und `p225f/abs2/satz1` sind `@nicht-modelliert`.
16. Arten: zweimal ‚Einschränkung‘ statt ‚Teleologische Reduktion‘, für RS0133049 ‚Höchstgericht‘.
17. (a) Haftung nur gegenüber Gesellschaft und Aktionär; (b) Parameter `eigenerRekurs`, Doc-Text passt zum Ergebnis; (c) Frage 1 nennt die Aktien; (d) `Nichtantragsteller225f` und der Kopf nennen die zurückgewiesenen Antragsteller; (e) `Betrag225` mit `offen` statt `none`.

Zusatzfrage 15: `zunaechstTraegt225l` verlangt jetzt `Regime225` (die alte Fassung `NOR12038743` nennt kein Schlichtungsverfahren), `fristbeginn231` ein Datum; die übrigen Funktionen ohne Datum nennen die Geltung im Doc-Text bzw. Modulkopf. Nebenbei berichtigt: ein Verweis auf den nicht vorhandenen Namen `zustimmungUebertragendeEntbehrlich232` in `Vereinfacht231`.

Rechtssätze nachgeholt: RS0118335 (Akteneinsicht beim Gremium, passt), RS0124449 (Ausschluss: Anfechtung neben §§ 225c ff, passt), RS0123026 (§ 226 über § 5 Abs 5 UmwG, passt), RS0112747 (passt; der Kopf nennt jetzt, dass die Schutzbestimmungen erst nach der Wirksamkeit greifen). RS0113264 im Text gelesen (bestätigt 17d). VwGH 2011/07/0221 im Rechtssatz gelesen (betrifft die frühere Fassung des § 226 Abs 4), die übrigen Treffer nur nach der Normangabe.

**Mutation** (nur geänderte und neue Definitionen, `-j 1`): 233 Mutanten, 169 gültig, 161 getötet, 8 überlebt, alle gleichwertig (Einzelheiten im Paketbericht).

**Offen:** Verteilung bei ungleichen Einlagen (Befund 11); kein Gate und kein Vollbau.
