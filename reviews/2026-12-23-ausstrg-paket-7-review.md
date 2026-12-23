# Review AußStrG Paket 7 (§§ 165 bis 185)

Geprüft: `676f297e..e3879810`, 23. Dezember 2026. Gelesen und von Hand nachgerechnet, nichts gebaut, keine Mutation, kein Gate, im Zweig nichts geändert. Dateien ohne Pfad liegen in `AustrianLawLean/AussStrG/`.

**Urteil: nach kleinem Fix.** Klasse 1: 4, Klasse 2: 7, Klasse 3: 3, Klasse 4: 4. Alle Korrekturen sind örtlich; kein Modul muss neu aufgebaut werden.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 183 nach Überlassung an Zahlungs statt** (`folgen183`, `NachEinantwortung.lean:188`, `@key 20003047/p183/abs3`; Kopfabschnitt ‚Befunde‘, Paketbericht ‚Lesarten‘). Das Modell gibt `none` und sagt, § 183 regle den Fall nicht. OGH 2 Ob 4/25i (29. 4. 2025) sagt das Gegenteil: Rz 11 lässt nach Überlassung eine Fortsetzung »nur unter den Voraussetzungen des § 183 Abs 1 AußStrG« zu, Rz 15 lässt bei bisher unterbliebener Abhandlung (dort nach Überlassung) nach § 183 Abs 3 prüfen, ob Unterbleiben oder Überlassung weiter vorliegen oder abzuhandeln ist. Richtig: `.ueberlassungAnZahlungsStatt => some [.neuEntscheidenNachParagraph153ff]`, Einordnung von RS0135437 und `ausstr_nachtrag183` anpassen, in `frage_sparbuch_nachtraeglich` den Fall nennen.
2. **§ 181a, ‚nur insoweit‘** (`anwenden181a`, `Erbteilungsuebereinkommen.lean:107`, `p181a/t1`). Erfordern weder Schutz noch Rechtsübergang die Anwendung, ist das Ergebnis `nichtGeregelt` (`ausstr_fremdesRecht181a` belegt das). Das Gesetz regelt genau diesen Fall: „nur insoweit anzuwenden, als es … erfordern“. Richtig: `.nein => .ausgeschlossen`.
3. **§ 182a, erfundene Voraussetzung** (`beschlussArt31_182a`, `NachEinantwortung.lean:154`, `p182a/t1`). Ein Beschluss ist nur vorgesehen, wenn das Recht dem Antragsteller wirklich zusteht (`zustehtNachAnzuwendendemRecht`), sonst `nichtGeregelt`. Ob es zusteht, entscheidet gerade der Beschluss; auch die Abweisung ergeht mit Beschluss. Die Worte „das ihr … zusteht“ beschreiben die Behauptung der Person, die das Recht „geltend machen will“. Richtig: Parameter streichen oder als behauptet benennen.
4. **§ 181 Abs 2, Wirkung ohne Genehmigung** (`wirkung181`, `Erbteilungsuebereinkommen.lean:89`, `p181/abs1/satz3`). `wirkung181 true` gibt die Vergleichswirkung auch, wenn eine schutzberechtigte Person beteiligt ist und das Pflegschaftsgericht nicht genehmigt hat. Die Vereinbarung „bedarf“ der Genehmigung. Richtig: Beteiligung und Genehmigung als Eingaben, ohne Genehmigung keine Wirkung oder `offen`.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

5. **§ 181 Abs 1 Satz 2, ‚mehrere Erben‘** (`zuProtokollMoeglich181`, `:74`). Die Stundung des Pflichtteils wird zwischen Erbe und Pflichtteilsberechtigtem vereinbart. Mit einem Alleinerben gibt die Funktion `nichtGeregelt`, während `sinngemaess181 true true` (Abs 3) `besteht` sagt: zwei Antworten auf dieselbe Frage. Richtig: `mehrereErben` nur für Satz 1 verlangen oder bei Satz 2 `offen`.
6. **§ 175 Satz 2, ‚kann‘** (`vorlaeufigeEntziehung175`, `VertretungVerlassenschaft.lean:203`). Die Funktion heißt laut Doc ‚Darf das Gericht?‘, gibt aber die Eingabe `gerichtTut` zurück; entscheidet das Gericht dagegen, heißt es `nichtGeregelt`. Die Befugnis besteht bei offenem Antrag immer. Richtig: ohne `gerichtTut`, `besteht` bei offenem Antrag.
7. **§ 165 Abs 1, sicherer Teilanlass wird `offen`** (`umfang165`, `Inventar.lean:188`). Ist Z 5 `.offen`, ist das Ergebnis `.offen`, auch wenn Z 4 oder Z 6 feststeht. Dann sagt `inventarErforderlich` `offen`, obwohl sicher ein Inventar (mindestens im Umfang von Z 4 oder Z 6) zu errichten ist. Richtig: eigener Wert ‚mindestens soweit‘ oder `inventarErforderlich` hier `ja`.
8. **‚soweit‘ geht verloren** (`inventarErforderlich`, `:208`; `vermoegenserklaerung170`; `verzeichnis170`, `:414`). `.soweit` wird zu `.ja`; danach sagt das Modell, das Inventar stehe in der Abhandlung und zur Vermögenserklärung sei nichts geregelt, auch für den vom Teilinventar nicht erfassten Rest. § 170 sagt dazu nichts Sicheres. Richtig: bei `.soweit` `offen` oder ‚für den Rest‘.
9. **Sechs neue Stichtage, aber `fassungAb` nicht nachgezogen** (`Geltung.lean:100`). Die neuen Konstanten ab `:431` stehen neben der Tabelle. `fassungAb 165 1`, `168 1`, `174 1`, `178 4`, `181 1`, `182 4`, `184 1`, ebenso 166, 167, 176, 178 Abs 1, 2, 5 und 181 Abs 2, fallen auf 1. 1. 2005. `stand 182 4` meldet für 2010 damit ‚geltendeFassung‘ für einen Absatz, den es erst für Todesfälle ab 17. 8. 2015 gibt. Die Pakete davor haben ihre Absätze eingetragen, und der Kopf von `Geltung` führt auch wortgleiche Änderungen als neuen Stand. §§ 174a, 181a, 181b, 182a, 184a gab es vorher nicht.
10. **§ 180 Abs 1, Umkehrschluss** (`verzichtVorErlassungMoeglich180`, `Einantwortung.lean:292`). Entspricht der Beschluss nicht den Anträgen, ist der Verzicht `ausgeschlossen`. Der Satz erlaubt nur einen Fall und hat kein ‚nur‘. Richtig: `nichtGeregelt`, sofern keine andere Norm den Ausschluss trägt.
11. **`@nicht-modelliert` trägt zweimal nicht** (`Inventar.lean:87`, `NachEinantwortung`). § 168 Abs 3 ist eine Kostenregel (wer trägt), § 184 Abs 2 eine Pflicht („hat … zu enthalten“). Beide lassen sich mit je einer kleinen Funktion rechnen (§ 184 Abs 2 über `inhalt178`, `offen` bei ‚sinngemäß‘). § 169 Satz 2 und § 178 Abs 3 (Soll) sind vertretbar.

### Klasse 3 (schwacher Satz)

12. **`ausstr_einantwortung_abgb`** (`Einantwortung.lean:331`) übergibt das Ergebnis von § 177 als ‚übrige Voraussetzungen‘ an § 819 und ist damit fast leer. Zugleich geben die beiden Funktionen bei nicht feststehenden Quoten verschiedene Antworten (`einantwortung819`: `offen`, `einantwortung177`: `nein`); das sollte der Satz oder der Kopf nennen.
13. **`ausstr_inventar_vor_einantwortung`** (`Verlassenschaftsverfahren.lean:112`): Die erste Teilaussage (§ 165) hängt mit den beiden anderen nicht zusammen, dort wird `inventarErforderlich := .ja` von Hand gesetzt. `Einantwortung` importiert `Inventar` und nutzt es nur im Doc-Kommentar. Richtig: die Lage aus `Inventar.inventarErforderlich` bauen.
14. **Toter Parameter** `buch` in `amtsbestaetigung182` (`NachEinantwortung.lean:141`): `match buch with | .grundbuch | .firmenbuch => .besteht`. Dass Satz 2 gerechnet werde, ist so nur Schein; `ausstr_amtsbestaetigung182` kann nichts unterscheiden.

### Klasse 4 (Prosa, Abgleich)

15. **Einordnungen:** RS0008416 und RS0115929 stehen als altes Recht; OGH 2 Ob 4/25i Rz 15 wendet beide auf § 183 Abs 3 an (Bescheinigungslast, neue Prüfung). RS0123138 sagt, dass ‚Uneinigkeit‘ auch vorliegt (also Fall 1), die Einordnung nennt Fall 2. RS0135437 siehe Befund 1.
16. **Zwei Antworten zum Antrag auf Inventar:** `ABGB.Erbantritt.kannInventarBeantragen true false = true` (Erbe), in `Antragsteller165` ist ein Erbe nur `.andere` mit Wertung. Angleichen oder begründen.
17. **Doc-Texte:** Kopf `Inventar.lean:12` sagt, der Gesamtausgang rechne über `Einantwortung` ‚aus diesem Modul‘; das tut er nicht (Befund 13). `oeffnenBeiInventar168` sagt ‚öffnen nur zum Zweck des Inventars‘; nach `ausstr-6` ist ohne Zweck `nichtGeregelt`. `Faelle/HermannsTestament`: in der Aufzählung fehlt ein Komma vor ‚§§ 165 bis 170‘.
18. **Paketbericht, Zusammenführung** unvollständig (siehe Frage 9).

## Werkzeuge

* `stellen --streng` (sechs Module und `Geltung`): 100/100 Absätze, 160/160 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise`: 0 Fehler, 0 Hinweise, 52 Rechtssatz-Zitate geprüft. Den toten Parameter aus Befund 14 meldet es nicht.
* `zitate_gate`: nur die zwei bekannten Meldungen zu `FinStrG/Tatbestand` (1551 gegen Bestand 1581, 189 Dateien offline übersprungen).
* `kernlogik`: 0 harte Verstöße, 2 Warnungen (Bestand, andere Module).
* Doppelte Satznamen: keine.
* Mutation: nicht gelaufen (Vorgabe). Die Zahlen im Paketbericht sind nicht nachgeprüft.
* Nebenbei: `saetze.py` gibt für die Dokumentnummern der Vorfassungen den heutigen Wortlaut aus. Verglichen wurde deshalb mit den gespeicherten Texten der Vorfassungen selbst.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `antragBerechtigt165` | § 165 Abs 1 Z 6 | stimmt; Erbe siehe 16 |
| `umfang165` | § 165 Abs 1 Z 1 bis 7 | Ziffern, Oder-Verknüpfung, ‚wenn‘/‚soweit‘ stimmen; Befund 7 |
| `inventarErforderlich` | § 165 Abs 1 | Befund 8 |
| `aufforderungVonAmtsWegen165` | § 165 Abs 2 | stimmt |
| `gehoertInsVerzeichnis166` | § 166 Abs 1 | stimmt |
| `gerichtEntscheidet166`, `ausscheiden166` | § 166 Abs 2 | stimmt (‚nur dann‘ richtig) |
| `oderKontoAktiva` | RS0131966 | stimmt; bei Rest keine Zahl (Modellgrenze) |
| `duldungDritter166` | § 166 Abs 3 | stimmt |
| `massstab167`, `dreifacherEinheitswert167` | § 167 Abs 1 S 1, Abs 2 | stimmt |
| `angabenZugrundelegbar167` | § 167 Abs 1 S 2 | stimmt; offene Lesart beim Hausrat offen ausgewiesen |
| `schuldenAnzufuehren167`, `schuldBetrag167` | § 167 Abs 3 | stimmt |
| `oeffnenBeiInventar168` | § 168 Abs 1 S 1 | stimmt; Doc siehe 17 |
| `schaetzungBeiwohnen168` | § 168 Abs 1 S 2 | stimmt, Stichtag richtig |
| `beiziehung168`, `gebuehrenbeschluss168` | § 168 Abs 2 | stimmt |
| `uebermittlung169` | § 169 S 1 | stimmt |
| `vermoegenserklaerung170`, `erklaerungVollstaendig170`, `hinweisStrafrecht170`, `verzeichnis170` | § 170 | stimmt (Unterschrift, keine eidesstättige Form); Teilinventar siehe 8 |
| `wirksam171` | § 171 | stimmt |
| `amtsbestaetigung172` | § 172 | stimmt |
| `kuratorBestellen173` | § 173 Abs 1 S 1, RS0134764 | stimmt |
| `befugnisAnderer173`, `abfordern173` | § 173 Abs 1 S 2, Abs 2 | stimmt |
| `terminOeffentlich174`, `laden174`, `hinwirken174` | § 174 | stimmt |
| `pflichten174a` | § 174a | stimmt |
| `entscheidetGericht175`, `istSeparationskurator175` | § 175 S 1, 3 | stimmt |
| `vorlaeufigeEntziehung175` | § 175 S 2 | Befund 6 |
| `verstaendigen176` | § 176 Abs 1 | stimmt; der Nacherbe (RS0133655) fehlt als Art, im Kopf genannt |
| `sicherheitErforderlich176`, `hoechstbetrag176`, `hinterlegbar…`, `erlagAufzutragen176`, `sicherheitAusQuelle176` | § 176 Abs 2, 3 | stimmt |
| `einantwortung177` | § 177 | stimmt (Zusatzvoraussetzungen je mit Rechtssatz) |
| `inhalt178` | § 178 Abs 1, 2 | stimmt |
| `ausfertigung178` | § 178 Abs 4 | stimmt (je Anordnung gelesen) |
| `zustellen178`, `ohneBegruendung…`, `amtsbestaetigung178` | § 178 Abs 5 bis 7 | stimmt |
| `ueberwindetSperre179` | § 179 | stimmt |
| `verzichtVorErlassungMoeglich180` | § 180 Abs 1 | Befund 10 |
| `sofortVollziehbar180`; `ausstr_keine_abaenderung` | § 180 | stimmt |
| `zuProtokollMoeglich181` | § 181 Abs 1 S 1, 2 | Befund 5 |
| `wirkung181` | § 181 Abs 1 S 3 | Befund 4 |
| `genehmigung…181`, `sinngemaess181`, `teilungWirksam181` | § 181 Abs 2, 3, RS0008340 | stimmt |
| `anwenden181a` | § 181a | Befund 2; Oder-Verknüpfung vertretbar |
| `nachAussStrG181b`, `vorlegen181b` | § 181b | stimmt |
| `entscheidet182`, `gerichtskommissaerStelltAntrag182`, `entsprechend182` | § 182 Abs 1, 2, 4 | stimmt |
| `amtsbestaetigung182` | § 182 Abs 3 | Rechtsfolge stimmt; Befund 14. ‚Unklare Sach- und Rechtslage‘ (RS0125697) nicht modelliert |
| `beschlussArt31_182a` | § 182a | Befund 3 |
| `verstaendigen183`, `neuUeberGesamtwerte183`, `urkundeNachBeendigung183` | § 183 Abs 1, 3, 4 | stimmt |
| `folgen183` | § 183 Abs 2, 3 | Abs 2 stimmt; Befund 1 |
| `uebergabe184`, `schaetzung184`, `inventarZustellen184` | § 184 | stimmt, alte und neue Fassung |
| `anerkennungNachAussStrG184a` | § 184a | stimmt |
| `vertretungskostenErsatz185`, `oeffentlicheVerhandlung185` | § 185 | stimmt |

## Zusatzfragen

### 1. Übergangsrecht

| Stelle | Ereignis | Stichtag, Grenztage | Wo gerechnet | Urteil |
|---|---|---|---|---|
| §§ 165 bis 185 allgemein (§ 205) | erstmals anhängig | 31. 12. 2004 / 1. 1. 2005 | teils `anhaengig`, teils Todes- oder Beschlusstag | vertretbar: Bei Tod vor 2005 hätte das Verfahren früher eingeleitet werden können |
| § 165 Abs 1 Z 7 (§ 207k Abs 3) | Tod | 16./17. 8. 2015 | `umfang165` | richtig |
| § 165 Abs 1 Z 6 (§ 207k Abs 3) | Tod | 16./17. 8. 2015 | nicht datiert | richtig: Text 2005 wortgleich |
| § 165 Abs 1 Z 4 | unverändert | 2005 | – | richtig |
| § 165 Abs 1 Z 2, Abs 2, §§ 166, 174 (§ 207k Abs 1, 2) | Anhängigkeit | 31. 12. 2016 / 1. 1. 2017 | nicht datiert | nur Wortwahl; `fassungAb` siehe Befund 9 |
| § 168 Abs 1 S 2 | Anhängigkeit | 2016/2017 | `schaetzungBeiwohnen168` | richtig, fehlt in der Fassung 2005 |
| § 174a | Anhängigkeit | 2016/2017 | `pflichten174a` | richtig |
| § 181 Abs 1 S 2 | Anhängigkeit | 2016/2017 | `zuProtokollMoeglich181` | richtig, fehlt 2005 |
| §§ 181a, 181b, 182 Abs 4, 182a, 184 Abs 1 S 1, 184a | Tod | 16./17. 8. 2015 | je Funktion | richtig |
| § 178 Abs 4 S 2 (§ 207r) | Beschluss | 31. 8. / 1. 9. 2024 | `ausfertigung178` | richtig; § 207r enthält keine Anwendungsregel |
| §§ 167, 176, 178, 181 (§ 207o) | Inkrafttreten 1. 8. 2018 | – | nicht datiert | nur Wortwahl |
| §§ 169 bis 173, 175, 177, 179, 180, 183, 185 | unverändert | 2005 | – | richtig |

§§ 207d, 207g und 207m betreffen die §§ 165 bis 185 nicht. Die sechs neuen Konstanten in `Geltung` sind gegen §§ 207k und 207r richtig; die Vorfassungen bestätigen § 165 (ohne Z 7), § 168, § 181, § 182 (ohne Abs 4), § 184.

### 2. §§ 165 bis 170

Alle sieben Anlässe sind da, ‚soweit‘ nur bei Z 4 und Z 6 (Befunde 7, 8). Bewertung mit Ausnahmen richtig. Schätzung, Sachverständige, Gebühren richtig; die Kostentragung fehlt (11). Vermögenserklärung: Das Gesetz verlangt Unterschrift, keine eidesstättige Bekräftigung; so modelliert. § 804 ABGB: Befund 16. § 812 ABGB: Z 3 knüpft richtig an die Bewilligung an.

### 3. §§ 171 bis 175

Vertretung, Uneinigkeit, Kurator, Ladung richtig. Eine gerichtliche Genehmigung (§ 810 Abs 2 ABGB), Kuratorkosten und Auszahlung regeln diese Paragraphen nicht; die Genehmigung ist in `ABGB.VerlassenschaftVorkehrungenGlaeubiger` modelliert. Befund 6.

### 4. §§ 176 bis 180

Voraussetzungen vollständig mit Rechtssätzen belegt (Inventar samt Zustellung, keine Teileinantwortung, höchstens zwei Eigentümer der Wohnung nach OGH 2 Ob 209/24k, Verständigung, Sicherheit). Reihenfolge wird nicht behauptet. `offen` bei offenem Inventaranlass ohne errichtetes Inventar oder offenen übrigen Voraussetzungen, sonst `nein`, wenn eine fehlt. Abweichung zu § 819 ABGB siehe 12. Im Gesamtausgang wird ‚nein‘ zu ‚Verfahren läuft‘, richtig.

### 5. §§ 181 bis 185

Befunde 1 bis 5 und 14. Heimfall und Aneignung richtig getrennt; ‚soweit‘ beim Bund wird nur als ja/nein gerechnet. § 185 mit Ausnahme richtig.

### 6. Ergebnistypen

Befunde 2, 3, 6, 7, 10, 14. `none` heißt teils ‚vor dem Stichtag‘, teils ‚nicht geregelt‘ (`uebermittlung169`, `entscheidet182`, `wirkung181`, `folgen183`); nach Befund 1 entfällt der heikelste Fall. Funktionen, die vor 2005 ohne Datum antworten, entsprechen der Regel im Kopf von `Geltung`.

### 7. `@key` und `@nicht-modelliert`

An den Stellen wird gerechnet, mit den Einschränkungen aus 12 (Umfeld § 180 Abs 2 als Abgleichsatz, vertretbar), 14 (`p182/abs3/satz2`) und 4 (`p181/abs1/satz3` ohne Abs 2). Begründungen: siehe 11.

### 8. Rechtsprechung

| Rechtssatz | Einordnung |
|---|---|
| RS0135476, RS0121988, RS0126101 (§§ 165, 175), RS0132172, RS0007756 | passt |
| RS0122722, RS0121985, RS0006465, RS0131966, RS0131962 | passt |
| RS0127915, RS0007898, RS0130694, RS0122012, RS0130695 | passt |
| RS0135438 (§§ 169, 177), RS0127769 | passt |
| RS0123140, RS0134764, RS0007761, RS0122835 | passt |
| RS0123138 | nicht: ‚Uneinigkeit‘, nicht nur Fall 2 |
| RS0131313, RS0133509, RS0128163, RS0133511, RS0135286, RS0135267, RS0134705, RS0135287 | passt |
| RS0130972, RS0142767, RS0135455, RS0008316, RS0008145, RS0130873 | passt |
| RS0127060, RS0132780, RS0153242, RS0153241, RS0133655, RS0132523, RS0124995 | passt |
| RS0125696, RS0008340, RS0123019, RS0085835 | passt |
| RS0123307, RS0125697, RS0126597, RKL0000104, RS0127078 | passt |
| RS0135437 | nicht: Zusatz ‚§ 183 regelt diesen Fall sonst nicht‘ |
| RS0008416, RS0115929 | nicht: gelten fort (2 Ob 4/25i) |
| RS0133192, RS0008104, RS0123203 | passt |

Entscheidungstexte: OGH 2 Ob 4/25i (folgen183) vollständig. Auszüge: OGH 2 Ob 24/24d (Kurator trotz Einigkeit), OGH 2 Ob 209/24k (Wohnung), OGH 2 Ob 123/20g (Auflage). Von OGH 2 Ob 42/25b (Zustellung des Inventars) und OGH 2 Ob 137/25y (Teileinantwortung) nur Sachverhalt und Verfahrensgang; dort stützt sich die Einordnung auf den Rechtssatz.

§§ 174 und 178: Alle 111 und 74 Treffer abgefragt. Unter den Treffern jenseits der ersten 50 ist nach Datum keiner ab 2005. Von den nicht eingeordneten neueren sind für das Modell am ehesten erheblich: RS0124538 (Hinweis auf das Erbteilungsübereinkommen genügt zur Verbücherung) und RS0134184 (Anmerkung uneigentlicher Nachvermächtnisse von Amts wegen, OGH 2 Ob 104/22s). Kein Befund.

### 9. Zusammenführung mit `ausstr-6`

`git merge-tree` meldet Konflikte in `Verlassenschaftsverfahren.lean`, `Fragen/Testament.lean`, `verify/bool_defaults.json`. Benutzt werden `unterbleiben153`, `ueberlassung154`, `oeffnenBefugt`, `Vertrauensperson`; die Signaturen passen. §§ 157, 160a, 162 werden nicht aufgerufen.

* `unterbleiben153` gibt dort nie `.offen`; der Arm in `ausgang` wird tot, und der Kopftext ‚offen nach § 153‘ ist zu streichen. Der Befund aus Paket 6 (‚Eintragungen schließen das Unterbleiben aus‘) ist in den Kopf zu übernehmen.
* `frage_kleiner_nachlass`: **Antworttext und Theorem aus Paket 6** nehmen und nur `einantwortung := none` ergänzen. Die Fassung dieses Zweigs (`some .offen` bei Eintragung) wäre falsch. Der Paketbericht sagt das nur für `Verlassenschaftsverfahren`.
* `bool_defaults.json`: Wert 7.
* `ZahlungsStatt.erbantrittNachUeberlassung` (Fortsetzung wegen weiteren Vermögens) und `folgen183 = none` widersprechen sich heute (Befund 1).
* Der Paketbericht nennt als Kopf von `ausstr-6` `889e4670`; dazugekommen ist nur ein Bericht (`6967eb9c`).

### 10. Fragen

* `frage_sparbuch_nachtraeglich`: richtig, kurz, Weg klar (Notar). Fehlt: Ende durch Überlassung an Zahlungs statt (bei kleinen Nachlässen häufig). Ein mitfühlender Halbsatz ist nicht nötig, schadet aber nicht.
* `frage_anwaltskosten_verlassenschaft`: richtig und kurz.
* `frage_grundbuch_nach_einantwortung`: richtig. Praktisch hilfreich wäre: Ausfertigung mit Bestätigung der Rechtskraft mitnehmen oder den Notar mit dem Antrag beauftragen.
* `frage_kleiner_nachlass` (geändert): nur Signatur, Inhalt siehe 9.

### 11. Geänderte Ergebnisse gegen `main` (Vorschlag für CORRECTIONS.md, nur Paket 7)

| Modul oder Norm | Vorher | Nachher |
|---|---|---|
| § 177, `einzuantworten` (jetzt `einantwortung177`) | ja, wenn Erben, Quoten und ‚Voraussetzungen‘ feststehen | zusätzlich Verständigungen, Sicherheit für Schutzberechtigte, errichtetes und zugestelltes Inventar, keine Teileinantwortung, höchstens zwei Eigentümer der Wohnung; offen möglich |
| Gesamtausgang `ausgang` | Schalter `einantwortungsreif` | Lage nach § 177; neu `offen`, wenn eine Voraussetzung ungeklärt ist |
| § 165 Abs 1 Z 7 | Haftungsbeschränkung führte immer zum Inventar | erst bei Todesfällen ab 17. 8. 2015 |
| § 165 Abs 1 Z 4, Z 6 | Inventar ohne Einschränkung | nur insoweit, als der Anlass reicht |
| § 165 Abs 1 Z 5, Z 6 (andere Personen) | ja/nein | Wertung, offen möglich |
| § 165, Todesfälle vor 2005 | Antwort | keine Antwort |

Zeile 4 ändert in `inventarErforderlich` das Ergebnis nicht (bleibt ja), nur den Umfang. Die Änderungen zu §§ 143 bis 164 stehen schon in `ausstr-6`.

### 12. Werkzeuge

Siehe oben.

## Eigene Mutanten

Keine (Vorgabe: nichts bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Bau; die Sätze sind nur gelesen, der zusammengeführte Stand ist nicht gebaut.
* Mutationszahlen des Paketberichts.
* Die Nachweise der EuErbVO selbst, VwGH, VfGH G 27/2014 (nicht erneut gelesen).
* Rechtssätze vor 2005 zum AußStrG 1854.

## Erledigung

Jeder Befund wurde am Normtext (RIS, auch die Vorfassungen) und, wo er sich darauf stützt, an OGH 2 Ob 4/25i im Volltext geprüft. Alle 18 tragen, mit zwei Berichtigungen bei Befund 9.

| Befund | Erledigung |
|---|---|
| 1 | `folgen183 .ueberlassungAnZahlungsStatt` gibt `neuEntscheidenNachParagraph153ff` (Rz 11, 12, 15). `ZahlungsStatt.erbantrittNachUeberlassung` passt weiter: Rz 12 und 20 lassen die Erklärung nur bei Fortsetzung zu. Unverändert. |
| 2 | `anwenden181a`: verlangen weder Schutz noch Rechtsübergang die Anwendung, `ausgeschlossen`. |
| 3 | `beschlussArt31_182a`: Parameter `zustehtNachAnzuwendendemRecht` gestrichen. |
| 4 | `wirkung181` nimmt Beteiligung Schutzberechtigter und Genehmigung (`Wertung`): ohne nötige Genehmigung `ausgeschlossen`, offen `offen`. Die Pflicht kommt aus `genehmigungPflegschaftsgericht181`. |
| 5 | `zuProtokollMoeglich181`: ‚mehrere Erben‘ nur für Erbteilung und Benützung; Pflege und Stundung auch beim Alleinerben, wie `sinngemaess181`. Lesart im Kopf. |
| 6 | `vorlaeufigeEntziehung175` ohne `gerichtTut`: bei offenem Antrag `besteht`. |
| 7 | Neuer Wert `Umfang165.mindestensSoweit` (Z 5 offen, Z 4 oder 6 sicher); `inventarErforderlich` dafür `ja`. |
| 8 | `vermoegenserklaerung170` und `verzeichnis170` nehmen den Umfang: bei Teilinventar ist für den Rest `offen` bzw. `inventarSoweit`. |
| 9 | 15 Absätze in `Geltung.fassungAb` eingetragen, je mit Grenztag beidseitig (`ausstr_stand_einantwortung_absaetze`). Berichtigt: § 178 Abs 1 ist seit 2005 wortgleich und bleibt weg; § 166 hat nur in Abs 3 einen neuen Wortlaut, § 176 nur in Abs 2. Anknüpfung: Verfahrensbeginn (§ 207k Abs 2) für §§ 165 Abs 1 und 2, 166 Abs 3, 168 Abs 1, 174 Abs 1, 178 Abs 2, 181 Abs 1; Todestag (§ 207k Abs 3) für §§ 182 Abs 4, 184 Abs 1; Tag der Handlung (§ 207o) für §§ 167, 176 Abs 2, 178 Abs 5, 181 Abs 2; Beschlusstag (§ 207r) für § 178 Abs 4. § 207m betrifft keinen dieser Paragraphen; die datierten Funktionen des Pakets rechnen mit dem richtigen Tag (bei § 207k Abs 2 „anhängig werden“ ist das der Beginn). `Stand` ist unverändert. |
| 10 | `verzichtVorErlassungMoeglich180`: statt `ausgeschlossen` jetzt `nichtGeregelt`. |
| 11 | `kostenInventar168` (§ 168 Abs 3) und `angabeImUebergabebeschluss184` (§ 184 Abs 2, über `inhalt178`): Angaben zur Verlassenschaft `ja`, übrige nach § 178 nötige `offen`, sonst `nein`. |
| 12 | `ausstr_einantwortung_abgb` zeigt jetzt, wo § 177 und § 819 verschieden antworten; im Kopf genannt. |
| 13 | `ausstr_inventar_vor_einantwortung` rechnet die Inventarfrage aus `umfang165` und `inventarErforderlich`. |
| 14 | `amtsbestaetigung182` ohne `buch`, `Buch182` entfällt; Satz 2 im Doc. |
| 15 | Alle Einordnungen der §§ 165 bis 185 gegen den Rechtssatz gelesen (die ohne Wortlaut nachgeladen). Geändert: RS0123138, RS0135437, RS0008416, RS0115929. Die übrigen passen. |
| 16 | `Antragsteller165.erbe` (`ja`), gestützt auf §§ 803, 804 ABGB; `ABGB.Erbantritt` unverändert. |
| 17 | Kopf `Inventar`, Doc `oeffnenBeiInventar168`, Komma in `Faelle.HermannsTestament`. |
| 18 | Paketbericht: Schnittstellen und Folgestellen berichtigt. Köpfe nach dem Zusammenführen geprüft: In `Verlassenschaftsverfahren` steht kein ‚offen nach § 153‘ mehr, der Befund zu den Eintragungen ist im Kopf. |

Antwort 10: `frage_sparbuch_nachtraeglich` nennt die Überlassung an Zahlungs statt.

CORRECTIONS.md: sechs Zeilen (§ 177 zweimal, § 165 dreimal, `Geltung`).

### Mutation

`tools/mutiere.py`, `-j 1`. Geänderte und neue Definitionen der §§ 165 bis 185: 89 Mutanten, 71 gültig, alle 71 getötet. `nurSoweitWertung` und `vermoegenserklaerung170` hatten keinen gültigen Mutanten; je ein Handmutant wurde getötet. `Geltung.fassungAb` (ganze Tabelle): 361 Mutanten, 360 gültig, 322 getötet, 38 überlebt. Alle Überlebenden sind Zeilen der früheren Pakete (§§ 1 bis 162, Datum um einen Tag oder ein Jahr verschoben, ohne Satz mit Grenztag); die 30 Mutanten der 15 neuen Zeilen sind alle getötet.

### Offen

* §§ 174a, 181a, 181b, 182a und 184a gab es vor dem jeweiligen Stichtag nicht; auch § 182 Abs 4 ist neu. Sie sollen den Ausgang ‚nicht in Geltung‘ bekommen, den der Fix von Paket 8 an `Geltung.Stand` anlegt. § 182 Abs 4 steht vorläufig mit `fruehereFassung`.
* § 165 Abs 1 hat in `fassungAb` einen Tag (1. Jänner 2017, Z 2); die Z 6 und 7 gelten ab 17. August 2015 nach dem Todestag.
* Nicht gemacht (kein Befund): der Hinweis zur Rechtskraftbestätigung in `frage_grundbuch_nach_einantwortung`; die ‚unklare Sach- und Rechtslage‘ (RS0125697) bei der Amtsbestätigung.
* Kein Gate, kein Vollbau. Gebaut mit `--wfail`: die geänderten Module, alle direkten Importeure von `Geltung` und `Fragen.Testament`.
