# Review GrEStG Paket 3 (§§ 4 bis 7, Rest § 18)

Stand der Prüfung: 23. Dezember 2026. Gelesen: §§ 4 bis 7 und 18 im Text, ältere Fassungen der §§ 4 und 7, die vier neuen Module, die geänderten Definitionen. Nichts gebaut, keine Lean-Läufe: die Ergebnisse unten sind von Hand nachgerechnet.

## Befunde

1. **Klasse 1. § 7 Abs 1 Z 3 (Schlüssel `p7/abs1/z2/litc/satz3`), `GrEStG/Tarif.lean`, `steuerErwerb`, Zweig `s.luf`.** Für Nichtangehörige liefert das Modell bei Land- und Forstwirtschaft `none`: bei Erbanfall und Vermächtnis, beim Kauf unter dem Einheitswert, bei unbekannter Gegenleistung und bei § 14 WEG (dort auch unter Angehörigen).
   Richtig sind 3,5 %: lit a gilt nur für den Grundstückswert nach § 6 Abs 1 Z 2, lit b bis d greifen nicht, Z 3 sagt „In allen übrigen Fällen beträgt die Steuer 3,5%“. Also `runden (base * 35)`; `grest_luf_fremde_offen`, die „Wortlautfrage“ im Kopf und die Lesart im Paketbericht streichen. Dasselbe Modul wendet Z 3 bei Gesellschaftsvorgängen schon an.
2. **Klasse 1. § 7 Abs 1 Z 1 lit c und § 4 Abs 2 Z 1, Abs 3 Z 1, `Bemessungsgrundlage.lean` (`basis`, `familieLuf`) und `Tarif.lean` (`einstufung`).** `.pflichtteil false` (Vereinbarung nach der Einantwortung) zählt auch unter Angehörigen nach der Gegenleistung.
   Das ist dann ein Erwerb unter Lebenden im Personenkreis: unentgeltlich (lit c), Bemessung vom Wert, bei Land- und Forstwirtschaft Einheitswert und 2 %. Lit b macht den Erwerb nur zusätzlich unentgeltlich, sie nimmt lit c nichts weg.
3. **Klasse 1. § 5 Abs 1 Z 1, `Fragen/Wohnungskauf.lean`, `grest_kauf_mit_kredituebernahme`.** Die Frage lautet „ich übernehme den Wohnbaukredit“, die Antwort macht das Mitzählen von der Schad- und Klagloshaltung abhängig und nennt sonst 7 000 Euro.
   Wer den Kredit übernimmt, übernimmt die Schuld; das zählt als Gegenleistung, als befreiende Übernahme (§ 1405 ABGB) wie als Erfüllungsübernahme (§ 1404 ABGB): VwGH 23. 4. 2025, Ra 2023/16/0081. Die Schad- und Klagloshaltung ist die Bedingung für die bloß pfandrechtlich sichergestellte Forderung. Antwort: 10 500 Euro; 7 000 Euro nur, wenn die verkaufende Seite den Kredit aus dem Kaufpreis oder selbst tilgt und nichts übernommen wird. `uebernommeneHypothek` entsprechend beschreiben oder um die Schuldübernahme ergänzen.
4. **Klasse 1. § 4 Abs 1, `Bemessungsgrundlage.bemessung`.** Bei `gegenleistung = none` wird bei Land- und Forstwirtschaft der Einheitswert genommen, mit der Begründung, 50 % lägen unter der Mindestbemessung.
   § 7 Abs 1 Z 1 lit d spricht vom Grundstückswert, den es dort nicht gibt; die Gegenleistung ist zu schätzen und kann den Einheitswert weit übersteigen. Für `luf` ohne Personenkreis: kein Ergebnis.
5. **Klasse 1 (Bestand, nicht vom Zweig geändert). § 7 Abs 1 Z 2 lit c, Abs 2, `PSG/Grunderwerb`, `GrEStG/Anteile`, `UmgrStG/Grunderwerbsteuer`, `GrEStG/Steuer`.** Ohne Stichtag geben sie für frühere Vorgänge heutige Beträge aus und widersprechen `Tarif` (Einzelheiten unten, Zusatzfrage 8).
6. **Klasse 2. § 5, § 7 Abs 1 Z 1 lit d, `Gegenleistung.drittleistung`/`uebernommeneHypothek` und `Sachverhalt.gegenleistung`.** `none` heißt dort „noch nicht beurteilt“, im Sachverhalt aber „Höhe nicht zu ermitteln“; wer das eine ins andere einsetzt, bekommt still 50 % und eine Steuer.
   Eigener Typ für die Gegenleistung (bekannt, nicht ermittelbar, offen).
7. **Klasse 2. § 7 Abs 1 Z 2 lit b, `Betriebsfreibetrag.steuerNachFreibetrag`.** „höchstens 0,5% vom Grundstückswert“ wird nur als ganzer Wert gerechnet, die Gegenlesart (steuerpflichtiger Rest) steht nur im Text. Bei 1 500 000 Euro und 900 000 Euro Freibetrag: 7 500 gegen 3 000 Euro.
   Lesart als Parameter oder beide Ergebnisse ausgeben.
8. **Klasse 2. dieselbe Funktion, Parameter `z2`.** Freier Bool ohne Verbindung zur Befreiung: `z2 = true` mit `befreit = 0` deckelt auch, wenn § 3 Abs 1 Z 2 nicht erfüllt ist (etwa Übergeberalter 54).
   Aus dem Ergebnis von `betriebsbefreiung` ableiten.
9. **Klasse 2. § 4 Abs 4 Satz 3, 4, Z 1, Z 2, Schlussteil, `Anteile.immobiliengesellschaft`, `Sachverhalt.immobiliengesellschaft`.** Der „Schwerpunkt“ ist ein Bool, und die Funktion sagt `false`, obwohl die Kriterien nur „insbesondere“ gelten; die neu gesetzten Marken Z 1 Satz 2 und Schlussteil (gemischte Nutzung) werden nicht gerechnet.
   `Wertung` mit `.offen`; die zwei Stellen als nicht modelliert führen.
10. **Klasse 2. § 4 Abs 5, `Bemessungsgrundlage.tausch`.** Die Funktion kennt weder Personenkreis noch Land- und Forstwirtschaft und gibt unter Angehörigen die Gegenleistung aus, obwohl Abs 2 und 3 den Wert verlangen.
    Je Erwerber über `bemessung` rechnen.
11. **Klasse 2. § 4 Abs 4 in der Fassung 1. 7. bis 23. 12. 2025.** „Abweichend von Abs. 3“ trägt den Einheitswert, „für alle vom Erwerbsvorgang umfassten Grundstücke vom gemeinen Wert“ trägt auch die Gegenlesart; gerechnet ist nur eine.
    Gegenlesart zeigen.
12. **Klasse 3. § 204 BAO, `Tarif` (Kopf, „Befunde“), `grest_rundung_gegen_abrunden`, Paketbericht.** „beide liegen höchstens 1 Cent auseinander“ ist falsch; der Satz prüft nur `regelSteuer`.
    Gegenbeispiel teilentgeltlich, Gegenleistung 10 000 057 Cent, Grundstückswert 25 000 256 Cent, fremd: `Steuer.steuer` = 425 001, `Tarif` = 425 003.
13. **Klasse 4. § 18 Abs 2x Satz 1.** Der 24. 12. 2025 steht zweimal als Zahl in `Bemessungsgrundlage` und `Tarif`, ohne `Uebergang.Regel` und ohne Marke; `Uebergang` führt die Stelle weiter als nicht modelliert.
    Eine Regel mit Beleg (Inkrafttretensdatum der RIS-Fassung), beide Module darauf.
14. **Klasse 4. § 7 Abs 1 Z 2 lit a, `Tarif.zaehlt`.** Kopf: der Tag fünf Jahre vor der neuen Schuld zählt, mit Klemmregel. Für neu = 29. 2. 2024 und Vorerwerb 28. 2. 2019 liefert der Code `false`.
    Fünf Jahre rückwärts rechnen oder die Annahme ändern.
15. **Klasse 4. § 7 Abs 1 Z 2 lit a, `Tarif.Vorerwerb.wert`.** „Wert, mit dem er damals besteuert wurde“: bei einem teilentgeltlichen Vorerwerb zählt nur der unentgeltliche Teil („soweit die Steuer nach dieser Litera berechnet wurde“).
    Im Feld so sagen.
16. **Klasse 4. `Tarif` (Kopf).** „§ 7 (`NOR40273540`, ab 1. Jänner 2026)“: das RIS führt dieses Dokument mit Inkrafttreten 1. April 2026.
    Datum berichtigen und sagen, woraus der Stand vom 1. 1. bis 31. 3. 2026 kommt.

## Zusatzfragen

### 1. Übergangsrecht

| Regel | maßgebendes Ereignis | Stichtag | Grenztage | gerechnet in | Urteil |
|---|---|---|---|---|---|
| §§ 4, 7 (Abs 2p Satz 1) | Verwirklichung oder Tod | 1. 1. 2016 | 31. 12. 2015 nein, 1. 1. 2016 ja | `fassung2016` | richtig |
| Wahlrecht (Abs 2p Satz 3) | Schuld ab 2016, Vorgang/Tod davor | 1. 1. 2016 | getestet | `gewaehlt2016` | richtig; `grundstueckswertAm` kennt die Wahl nicht |
| § 7 Abs 2 idF 2018 (Abs 2r) | Inkrafttreten | 15. 8. 2018 | nicht getrennt | `zuschlag` | Bedingung „eine Steuer gemäß Abs. 1 anfällt“ gilt im Modell schon ab 2016 (praktisch ohne Wirkung) |
| § 7 Abs 1 Z 2 lit a idF 110/2023 (Abs 2u Satz 2) | Kundmachung | 22. 7. 2023 laut RIS | nicht getrennt | `zaehlt` | neuer Wortlaut ab 2016 angewandt; nicht erwähnt |
| §§ 4, 6, 7 Z 1 lit a und c, Z 2 lit a und c idF 25/2025 (Abs 2w Satz 1) | Entstehung | 1. 7. 2025 | 30. 6. alt, 1. 7. neu | `gemeinerWertMassgeblich` | richtig |
| § 1 Abs 2a alt (Abs 2w Satz 2) | Entstehung | 1. 7. 2025 | 30. 6. ja, 1. 7. kein Ergebnis | `basis` | richtig |
| § 7 Abs 2, 3,5 % (Abs 2v) | Entstehung | 1. 1. 2026 | 31. 12. 2025 2,5 %, 1. 1. 2026 3,5 % | `aequivalentPromille` | richtig |
| §§ 4 Abs 4, 7 Abs 2 idF 97/2025 (Abs 2x Satz 1) | Tag nach Kundmachung, angeknüpft an die Entstehung (Folgerung) | 24. 12. 2025 | 23. 12. alt, 24. 12. neu | `Bemessungsgrundlage`, `Tarif.zuschlag` | Datum deckt sich mit den RIS-Fassungen; Befund 13 |
| § 7 Abs 3 Aufhebung (Abs 2x Satz 3) | Tag der Abgabenerklärung (Folgerung) | 1. 1. 2027 | 31. 12. 2026 ja, 1. 1. 2027 nein | `jahresbetrag` | als Folgerung ausgewiesen; Gegenlesart (Entstehung) nicht im Ergebnis |

Am 23. 12. 2026: §§ 4 und 6 wie geltend, § 7 mit 3,5 % Zuschlag und Land- und Forst-Regel ab 24. 12. 2025, § 7 Abs 3 noch anwendbar. Ab 1. 1. 2027 fällt nur § 7 Abs 3 weg (und §§ 10 bis 16 wechseln).

### 2. § 4
Abs 1, Abs 2 Z 3 und 4, Abs 3 Z 2, Abs 4 Satz 1 und 2 stimmen; § 1 Abs 2a alt richtig nur bis 30. 6. 2025. Fehler: Befunde 2, 4, 10, 11. Der Personenkreis ist eine Eingabe (`angehoerig`).

### 3. § 5
Alle Ziffern des Abs 1, Abs 2 (dauernde Lasten nur bei Z 2 abgezogen), Abs 3 (beide Richtungen) und Abs 4 sind gedeckt. Gelesen: VwGH 25. 6. 2025, Ra 2023/16/0007 (Stellen zur finalen Verknüpfung): Leistungen „an wen auch immer“ zählen, wenn sie mit dem Erwerb final verknüpft sind; `drittleistung` passt und ist eine Wertung. Hypothek: Befunde 3 und 6. Umsatzsteuer: nur die Darstellung im Modul gesehen, die Entscheidung nicht gelesen.

### 4. § 6
Nachweis: Wertung (`widerlegt`, `gelungen`), Gutachten wirkt bis zur Widerlegung, `min` mit dem Verordnungswert: in Ordnung. Untereinheit und besonderer Einheitswert: richtig verknüpft. Zeitpunkt ist Teil der Eingaben. `teilbetrag = none` heißt still „keine Untereinheit“.

### 5. § 7, von Hand gerechnet (Cent)

| Fall | erwartet | Modell |
|---|---|---|
| unentgeltlich 249 999 € | 125 000 | gleich |
| 250 000 € / 250 001 € | 125 000 / 125 002 | gleich |
| 399 999 € / 400 000 € / 400 001 € | 424 998 / 425 000 / 425 004 | gleich |
| 1 100 € / 1 101 € | 0 / 551 | gleich |
| GW 250 000 €, Entgelt genau 30 % | 125 000 | gleich |
| 30 % + 1 Cent | 350 000 | gleich |
| genau 70 % | 650 000 | gleich |
| 70 % + 1 Cent (3,5 % vom GW) | 875 000 | gleich |
| Vorerwerb 200 000 €, neu 100 000 € | 125 000 | gleich |
| Vorerwerb genau fünf Jahre vorher / ein Tag mehr | zählt / zählt nicht | gleich (Sonderfall Befund 14) |
| Erbanfall fremd 500 000 € | 775 000 | gleich |
| Schenkung an Fremde, GW 500 000 €, Wohnrecht 100 000 € | 775 000 | gleich |
| Betrieb 1 500 000 €, Freibetrag 900 000 € | 750 000 (Lesart ganzer Wert) | gleich |
| Betrieb 1 000 000 €, Freibetrag 900 000 € | 50 000 (beide Lesarten) | gleich |
| Kauf 300 000 € | 1 050 000 | gleich |
| Stiftung, 800 000 €, 2025 / 2026 | 2 000 000 / 2 800 000 | gleich |
| 1 050 000 auf 2/3/4/5 Jahre | 546 000 / 371 000 / 283 500 / 231 000 | gleich |

Der Angehörigenkreis ist Eingabe; § 26a GGG wurde nicht nachgeprüft.

### 6. Deckel und Freigrenze
Lit b gilt nur für Erwerbe, die unter § 3 Abs 1 Z 2 fallen (also mit allen Voraussetzungen dieser Ziffer; Z 2a nennt lit b nicht), bei Teilentgelt nur für den unentgeltlichen Teil, nicht bei Nacherhebung. So rechnet das Modell, aber die Voraussetzung hängt am freien `z2` (Befund 8). „Vom Grundstückswert“: der Wortlaut spricht für den ganzen Wert, die Gegenlesart ist vertretbar (Befund 7). Drei VwGH-Suchen zum Deckel: keine Treffer. BMF-Praxis nicht geprüft. Die Freigrenze bei Freibetrag 0 ist jetzt wie in `Steuer.steuer` (`z2`-Zweig: 110 000 → 0, 110 001 → 550).

### 7. Rundung
In den gesehenen Beispielen aus `Fragen` und `Faelle` sind die Beträge glatte Tausender; dort ändert sich nichts. Abweichungen entstehen bei ungeraden Eurobeträgen oder Cent (1 101 €: 551 gegen 550; 400 001 €: 425 004 gegen 425 003; teilentgeltlich bis 2 Cent). Lösung: eine Funktion `runden` in `Grundlagen`; `Steuer` rechnet Stufen- und 3,5-%-Anteil in Tausendstel Cent und rundet einmal; `regelSteuer`, `stufenSteuer`, `PSG.aequivalent`, `Anteile.steuer`, `UmgrStG.steuer` darauf umstellen. Auch `zuschlag` wird heute getrennt gerundet und dann addiert.

### 8. Module ohne Stichtag
* `PSG/Grunderwerb`: 3,5 % auch vor 2026 (richtig wären 2,5 %), StiftEG-Bedingung auch vor dem 24. 12. 2025. Vorschlag: Parameter Steuerschuld, Zuschlag aus `Tarif.zuschlag`.
* `Anteile.steuer`: vor dem 1. 7. 2025 falsch bei Immobiliengesellschaften (damals 0,5 % vom Grundstückswert). Vorschlag: Stichtag, sonst `none`, oder aus `Tarif.steuer` ableiten.
* `UmgrStG/Grunderwerbsteuer`: ebenso; der Kopf beschränkt sich im Text auf die Zeit „nach der Änderung“ und datiert sie auf BGBl. I Nr. 97/2025, die 3,5 % gelten aber seit 1. 7. 2025 (Nr. 25/2025). Vorschlag: wie `Anteile`.

### 9. „kein Ergebnis“
Nicht offen: Z 3 (Befund 1). Erläuterungen und Verwaltungspraxis nicht geprüft; der Gesetzestext genügt hier. Still ein Wert trotz Vorgängerfassung: in `Tarif`/`Bemessungsgrundlage` nur die zwei Zeilen in der Tabelle zu 1 (Abs 2r, 2u); ohne Stichtag rechnen die Module aus 8 sowie `Steuer.steuer` und `steuerNachFreibetrag`.

### 10. Neue Fragen und Marken
Tauschfrage: Rechnung richtig, Annahme fremde Person genannt, Stand genannt; der praktische Weg ist knapp. Kreditfrage: Befund 3. Zehn Marken: `p7/…/litc/satz3`, `satz2` (lit a), `p5/abs1/z4/satz1`, `p5/abs2/satz1`, `p6/abs4/strich1/satz2`, `p7/…/litb/satz3` werden gerechnet; `satz7` (Reihenfolge) und `p6/abs2/satz2` (Zerlegung) sind nur Eingabe; `p4/abs4/z1/satz2` und `abs4/s1` nicht gerechnet (Befund 9).

### 11. Häufigste Fehler
Offen statt Ergebnis: Befund 1. Wertung als Bool: 9. Tote Parameter: keine. Zwei Antworten auf dieselbe Frage: `Steuer`/`Tarif`, `PSG`/`Tarif` (5, 12). Nur Eingabe zurück: `verordnungswert (.preisspiegel w)` (vertretbar). Gleicher Name, andere Sache: `Tarif.nacherhebung` und `Betriebsfreibetrag.nacherhebung`. Keine doppelten Satznamen in den vier neuen Modulen. Keine neue Rechnung mit `toTag`.

### 12. Zitate-Gate
1564 Fehlzitate bei Bestand 1581; keine Datei über Bestand gemeldet.

## Werkzeuge
* stellen (`--streng`, alle `GrEStG`-Module): 96/96 Absätze, 349/349 Sätze, 0 Fehler, 0 Warnungen.
* hinweise: 0 Fehler, 0 Hinweise; 10 Rechtssatz-Zitate mangels Text nicht prüfbar.
* mutiere: nicht gelaufen (VM-Last); Zahlen des Paketberichts nicht nachgeprüft. Die dort genannten Überlebenden sind begründet. `grest_luf_fremde_offen` tötet Mutanten eines falschen Ergebnisses.

## Satz für Satz
* § 4: in Ordnung bis auf Befunde 2, 4, 9, 10, 11.
* § 5: in Ordnung bis auf Befunde 3, 6.
* § 6: in Ordnung.
* § 7: Abs 1 Z 1 Befund 2; Z 2 lit a Befunde 14, 15; lit b 7, 8; lit c, d in Ordnung; Z 3 Befund 1; Abs 2, 3 in Ordnung (Tabelle zu 1).
* § 18: Befund 13.

## Eigene Mutanten
keine (nichts gebaut).

## Gegenprobe Offenes Recht
nicht gemacht.

## Nicht geprüft
Lean-Lauf, Mutation, Gate; § 26a GGG; § 3 im Wortlaut; die übrigen im Modul genannten Entscheidungen (auch Ro 2023/16/0008); Erläuterungen, BMF-Praxis; Grundstückswertverordnung.

## Zahl je Klasse
Klasse 1: 5 (davon 1 Bestand). Klasse 2: 6. Klasse 3: 1. Klasse 4: 4.

1. K1 Land- und Forstwirtschaft fremd: 3,5 % statt „kein Ergebnis“.
2. K1 Pflichtteil nach Einantwortung unter Angehörigen fälschlich nach Gegenleistung.
3. K1 Kreditfrage: übernommene Schuld zählt.
4. K1 Unbekannte Gegenleistung bei Land- und Forstwirtschaft wird zum Einheitswert.
5. K1 (Bestand) Ältere Module ohne Stichtag.
6. K2 `none` mit zwei Bedeutungen bei der Gegenleistung.
7. K2 Deckel: zweite Lesart fehlt im Ergebnis.
8. K2 `z2` ohne Verbindung zur Befreiung.
9. K2 Immobiliengesellschaft als Bool.
10. K2 `tausch` ohne Personenkreis und Land- und Forstwirtschaft.
11. K2 Abs 4 alt: Gegenlesart fehlt.
12. K3 Rundungsabweichung bis 2 Cent, nicht 1.
13. K4 24. 12. 2025 ohne Übergangsregel und Beleg.
14. K4 Fünfjahresfrist am 29. Februar gegen die Annahme.
15. K4 Wert des teilentgeltlichen Vorerwerbs ungenau beschrieben.
16. K4 Inkrafttretensdatum zu `NOR40273540`.

RIS-Schreibfehler: keine aufgefallen.

## Erledigung

Alle 16 Befunde am Normtext geprüft; jeder trägt.

1. Land- und Forstwirtschaft außerhalb des Personenkreises: 3,5 %; `grest_luf_fremde_regelsatz` statt `grest_luf_fremde_offen`, Wortlautfrage gestrichen.
2. `Bemessungsgrundlage` und `Tarif.einstufung`: der Personenkreis macht auch die Vereinbarung nach der Einantwortung unentgeltlich.
3. Kreditfrage neu gefasst nach VwGH Ra 2023/16/0081 (Volltext gelesen): übernommene Schuld 10 500 Euro, ohne Verpflichtung 7 000 Euro.
4. Unbekannte Gegenleistung bei Land- und Forstwirtschaft außerhalb des Personenkreises: kein Ergebnis.
5. Stichtage in `Steuer`, `Anteile`, `UmgrStG/Grunderwerbsteuer`, `PSG/Grunderwerb`; Zeilen in `CORRECTIONS.md`.
6. Eigener Typ `Gegenleistung.Hoehe`; noch nicht beurteilt ergibt nie eine Steuer.
7. `Deckellesart` mit drei Lesarten; Hauptlesart nach den Erläuterungen (ErlRV 684 BlgNR 25. GP).
8. `z2` entfällt; `steuerBetrieb` leitet aus `betriebsbefreiung` ab.
9. `immobiliengesellschaft : Wertung`; § 4 Abs 4 Z 1 Satz 2 und Schlusssatz als nicht modelliert geführt.
10. `tausch` rechnet je Erwerber über `bemessung`.
11. Gegenlesart über `Sachverhalt.abs4Lesart`.
12. Eine Funktion `Steuer.runden` (auf `EStG.Abzugsteuer.rundeKaufm`), einmal je Steuerfall; `grest_tarif_wie_steuer` und `grest_rundung_einmal`
    statt `grest_rundung_gegen_abrunden`.
13. `Uebergang.Regel.novelle2025`.
14. `Tarif.zaehlt` rechnet fünf Jahre zurück.
15. Feldbeschreibung `Vorerwerb.wert` berichtigt.
16. Kopf berichtigt: `NOR40273540` ab 1. April 2026, davor `NOR40273538`.

Zu den Zusatzfragen: §§ 7 Abs 2 und Abs 1 Z 2 lit a in den älteren Fassungen: Begründung im Kopf von `Tarif`; treffen Vorerwerbe von derselben
Person und an derselben Einheit zusammen, gibt `vorerwerbeSumme` kein Ergebnis. § 26a Abs 1 Z 1 GGG ist in `GGG.Eintragungsgebuehr.beguenstigt`
gerechnet, der Kopf verweist darauf.

Zusätzlich gefunden (nicht im Review): § 7 Abs 3 ist seit 1. April 2026 aufgehoben, nicht erst ab 2027; `jahresbetrag` und die Zeile in der Tabelle
zu Zusatzfrage 1 sind damit überholt.

Offen: BMF-Praxis nicht geprüft; `grundstueckswertAm` ohne Wahlrecht; Gegenlesart zur Anknüpfung des § 7 Abs 3 nicht gerechnet. Gate und Vollbau
nicht gelaufen (VM-Last): gebaut mit `--wfail` sind die geänderten Module und alle, die sie importieren.

### Mutation

341 gültige Mutanten der geänderten und neuen Definitionen, 337 getötet, 4 ohne Wirkung auf ein Ergebnis (Einzelheiten im Paketbericht). Drei
zunächst überlebende (Voreinstellung der Deckellesart, Rundung beim Rest, Zusammentreffen der Vorerwerbe) haben neue Sätze bekommen.

