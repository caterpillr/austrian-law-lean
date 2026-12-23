# Review: AußStrG Paket 4 (§§ 101 bis 116), Stand Commit 2036ab03

Hinweis: Bericht eines KI-Agenten, 23. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

Pfade ab Wurzel des Repos. Modulpfade ohne Ordner liegen in `AustrianLawLean/AussStrG/`.

## Befunde

1. **Klasse 1.** § 110 Abs 2 Satz 4 (`20003047/p110/abs2/satz4`), `DurchsetzungObsorge.lean:150-155` (dazu Modulkopf Zeile 69 und `ausstr_durchsetzung_zwang_und_absehen`): unmittelbarer Zwang zur Durchsetzung von Kontaktregelungen ergibt ‚nichtGeregelt‘.
   Richtig wäre ‚ausgeschlossen‘: Die ErläutRV 224 BlgNR XXII. GP zu § 110 sagen, unmittelbarer Zwang komme bei Obsorgeentscheidungen ‚und nur bei diesen‘ in Betracht und eine zwangsweise Durchsetzung des Rechts auf persönlichen Verkehr durch unmittelbaren Zwang sei nicht vorgesehen; auch § 79 Abs 2 zählt ihn nicht auf. Die Volltextsuche (drei Abfragen) ergab keine Entscheidung dazu. Die Rückgabe nach dem HKÜ ist davon zu unterscheiden (RS0125726).

2. **Klasse 1.** § 104 Abs 1 und 3 und § 108 (`p104/abs1/satz1`, `p104/abs3/satz1`, `p108/t1`), `MinderjaehrigeImVerfahren.lean:141-143` und `:166-169`, `Obsorgeverfahren.lean:254-257`: Geprüft wird nur das vollendete 14. Lebensjahr, sodass auch Volljährige als Minderjährige behandelt werden (selbstständiges Handeln, Verfahrenshilfe ohne Vermögensprüfung, Abweisung des Kontaktantrags); die Sätze verwenden selbst Geburtstage 1990.
   Richtig wäre zusätzlich ‚noch nicht 18‘ am Anknüpfungstag.

3. **Klasse 1.** § 107 Abs 1 Z 1 mit § 6 Abs 1, `AustrianLawLean/Fragen/Ausserstreit.lean:114` (`frage_obsorge_anwalt`): Die Antwort ‚Du darfst dich selbst vertreten‘ gilt ohne Einschränkung, im Revisionsrekurs besteht aber Vertretungszwang (`Vertretung.vertretungspflicht6 .revisionsrekurs` ergibt ‚besteht‘).
   Richtig wäre ‚in erster und zweiter Instanz; für den Revisionsrekurs brauchst du eine Vertretung‘ (vgl. OGH 7. 9. 2021, 1 Ob 116/21x, zur gleich gebauten Regel im Unterhalt).

4. **Klasse 1.** § 107 Abs 3 (`p107/abs3/satz1`), `Obsorgeverfahren.lean:215-222`: Für eine nicht genannte Maßnahme (`.sonstige`) ergibt das Modell ‚besteht‘, sobald die Wertungen erfüllt sind, also auch für eine verpflichtende Psychotherapie.
   Richtig wäre, die Psychotherapie auszuschließen und für andere nicht genannte Maßnahmen die Gleichwertigkeit als eigene Voraussetzung zu verlangen: OGH 17. 9. 2014, 4 Ob 139/14s, RS0129658 (»nicht aber die Verpflichtung zur Teilnahme an der Behandlung …«), wiedergegeben in OGH 26. 4. 2017, 7 Ob 46/17s. Der Modulkopf (Zeile 75) führt RS0129658 als ‚nicht einschlägig‘; das ist unrichtig.

5. **Klasse 1.** § 114 Abs 3 mit § 48 Abs 2, `Vollstreckbarerklaerung.lean:199` und `:272-273` (`ausstr_vollstreck_rekurs_und_beantwortung`): Der Satz behauptet, das Ende der Rekursbeantwortung rechne sich ab der Zustellung der Entscheidung und sei vom Tag der Zustellung der Gleichschrift (`z`) unabhängig.
   Richtig läuft die Beantwortungsfrist „ab dem Zeitpunkt der Zustellung an sie“ (§ 48 Abs 2), nur mit der Länge nach § 114 Abs 3; Rekurs und Beantwortung brauchen je ein eigenes Startdatum.

6. **Klasse 2.** § 114 Abs 3 Satz 1, `Vollstreckbarerklaerung.lean:199`: `eigenfrist114` hat keinen Parameter für die Instanz, die Monatsfrist kommt daher auch für einen Revisionsrekurs heraus (die Einschränkung steht nur im Docstring).
   Richtig wäre ein Parameter ‚gegen Entscheidung erster Instanz‘, sonst ‚keine eigene Frist‘.

7. **Klasse 2.** § 110 Abs 1 und § 107 Abs 3 Z 4, `DurchsetzungObsorge.lean:114-121` und `Obsorgeverfahren.lean:222`: Fehlt die hinreichende Bestimmtheit oder fehlen die Anhaltspunkte für eine Mitnahme ins Ausland, ergibt das Modell ‚nichtGeregelt‘, obwohl die zitierten Rechtssätze beides als Voraussetzung nennen (RS0130949, RS0129701).
   Richtig wäre in diesen Fällen ‚ausgeschlossen‘.

8. **Klasse 4.** `AustrianLawLean/Fragen/Ausserstreit.lean:123` und `:133`: ‚hört das Kind an‘ verschweigt die Ausnahmen des § 105 Abs 2 (und Abs 1 Satz 2), ‚eine Ablehnung bindet nicht für immer‘ ist nicht belegt, und ‚so können du … oder das Kind‘ ist grammatisch falsch.
   Richtig wäre ‚hört das Kind grundsätzlich an‘, der zweite Teil mit Beleg oder gestrichen, und ‚so kannst du … oder kann das Kind‘.

9. **Klasse 4.** § 102 Abs 1, `Geltung.lean:199` und `:284`: `stand 102 1` ergibt für 2004 ‚altesRecht‘, `auskunftspflicht102` antwortet für 2004 aber ‚besteht‘ (§ 204 Abs 4).
   Richtig wäre ein Satz im Docstring oder eine eigene Zeile für diesen früheren Beginn.

## Werkzeuge

* `tools/stellen.py` (sieben neue Module, `--streng`): 82/82 Absätze, 173/173 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* `tools/hinweise.py`: 0 Fehler, 0 Hinweise; 76 Rechtssatz-Zitate geprüft, 0 nicht prüfbar. Nichts einzuordnen.
* `tools/mutiere.py`: nicht ausgeführt (Bauen verboten).
* `verify/zitate_gate.py`: 1554 Fehlzitate in 435 Dateien (Bestand 1581), 175 Dateien ohne Text offline übersprungen; keine Datei über ihrem Bestand.

## Satz für Satz

Geprüft wurden die Funktionen und Sätze zu den genannten Stellen, durch Lesen.

| Stelle | Ergebnis |
|---|---|
| § 101 Abs 1 bis 5 | in Ordnung |
| § 102 Abs 1 bis 4 | in Ordnung, siehe Befund 9 |
| § 103 | in Ordnung |
| § 104 Abs 1, Abs 3 | Befund 2 |
| § 104 Abs 2 | in Ordnung |
| § 104a | in Ordnung |
| § 105, § 106 bis § 106c | in Ordnung |
| § 107 Abs 1 | in Ordnung im Modul, Befund 3 in der Frage |
| § 107 Abs 2, Abs 4, Abs 5 | in Ordnung |
| § 107 Abs 3 | Befund 4, Befund 7 |
| § 107a | in Ordnung (Frage: Befund 8) |
| § 107b | in Ordnung |
| § 108 | Befund 2 |
| § 109 | in Ordnung |
| § 110 Abs 1 | Befund 7 |
| § 110 Abs 2 bis 4 | Befund 1 |
| § 111 | in Ordnung |
| § 111a bis § 111f | in Ordnung |
| § 112, § 113 | in Ordnung |
| § 114 Abs 3 | Befund 5, Befund 6 |
| § 114 Abs 1, 2, 4 bis 6, § 115, § 116 | in Ordnung |

## Eigene Mutanten

Keine ausgeführt: Bauen war verboten.

## Zu den Zusatzfragen

**1. Übergangsrecht.** Die neuen Einträge in `Geltung` wurden gegen die einzeln abgerufenen früheren Fassungen gelesen. Jeder Absatz, der jetzt ‚frühere Fassung‘ liefert, hat sich im Wortlaut wirklich geändert, teils nur in der Terminologie:

* 1. 2. 2013: § 101 Abs 1, § 104 Abs 1, § 107 Abs 2 bis 5, § 108, § 109, § 110 Abs 1 und 2, § 111, § 112 Abs 1, § 115.
* § 101 Abs 5: 14. 1. 2006. § 102 Abs 3: 1. 7. 2018 (die Fassung ab 26. 4. 2017 sprach noch von ‚Pflegebefohlenen‘).
* § 105 Abs 1, § 106 Abs 1, § 110 Abs 4: 26. 4. 2017. § 107 Abs 1: 14. 7. 2023.
* § 104a (2010 und 2013), § 106a Abs 3, § 107a (neu 2013), § 111a ff: Einträge passen zum Verlauf.
* Unverändert und zu Recht ohne Eintrag: § 101 Abs 2 bis 4, § 102 Abs 1, 2, 4, § 103, § 110 Abs 3, § 112 Abs 2, §§ 113, 114, 116.

Der Text der §§ 207a, f, i, m, n, q, u passt zu den verwendeten Stichtagen; §§ 207s, t, e berühren die neuen Wortlaute nicht. Die Grenztage stehen in `uebergang_paket4_grenzen` und `stand_ausstrg_grenzen_paket4`. Kleinigkeit: `unmittelbarerZwang110` ist erst ab 26. 4. 2017 beantwortet, obwohl sich Abs 2 Satz 4 damals nicht geändert hat (Folge der Konvention ‚heutiger Wortlaut‘, kein Befund). Aufhebungen durch den VfGH: nicht eigens nachgeprüft.

**2. §§ 101 bis 103.** Relative Anwaltspflicht über 5.000 Euro, Kostenersatz bei Minderjährigen ausgeschlossen, Kosten nach der Volljährigkeit offen gelassen (deckt sich mit RS0123811), Auskunftspflicht, Ersuchen und Dienstgeber passen zum Text. Die Folgen einer Weigerung (§ 79) und Verweigerungsrechte sind als nicht modelliert ausgewiesen. Streitwertbewertung und Verhältnis zu §§ 4 bis 6 sind nicht modelliert; einen Unterhaltsvorschuss behandelt das Modul nicht, ein Widerspruch dazu fiel nicht auf.

**3. §§ 104 bis 106c.** Alter am Geburtstag: `vollendetAmAnfang` zählt den Geburtstag selbst als vollendet. Fehlende Obergrenze: Befund 2. Kinderbeistand (unter 14, bis unter 16 bei besonderem Bedarf und Zustimmung) passt; ein Antragsrecht besteht nicht (OGH 1 Ob 72/15t, auszugsweise gelesen). `befragung105` wird von `anhoerung90` und von § 105 gemeinsam verwendet, es ist also eine Antwort.

**4. §§ 107 bis 109.** Bis auf Befunde 2, 3, 4, 7 in Ordnung. Eine ‚Abkühlungsphase‘ steht im geltenden § 107 Abs 1 bis 5 nicht. Die Abschaffung des Vetorechts der Eltern passt zu OGH 20. 5. 2020, 4 Ob 59/20k; § 108 erst ab 14 zu OGH 30. 8. 2017, 1 Ob 136/17g.

**5. §§ 107a, 107b.** Die drei Tage nennt Satz 4 nur für den Rekurs. Die 14 Tage für die Beantwortung (§ 48 Abs 2) sind nach dem Wortlaut vertretbar fest zu beantworten. Weder ErläutRV 2004 BlgNR XXIV. GP noch AB 2087 BlgNR XXIV. GP sagen etwas zur Beantwortung; in den dazu gelesenen OGH-Texten (5 Ob 246/21v) ebenfalls nichts. Die andere Lesart steht im Modulkopf. Die Fristfunktionen haben kein Geltungstor und rechnen für jeden Tag. Von Hand, Zustellung bzw. Beginn und letzter Tag:

| Frist | Beginn | Ende |
|---|---|---|
| 4 Wochen | 2. 3. 2026 | 30. 3. 2026 |
| 4 Wochen | 6. 3. 2026 | 7. 4. 2026 (Karfreitag, Wochenende, Ostermontag) |
| 4 Wochen | 26. 11. 2026 | 28. 12. 2026 (24. 12.) |
| 4 Wochen | 27. 11. 2026 | 28. 12. 2026 |
| 3 Tage | 2. 3. 2026 | 5. 3. 2026 |
| 3 Tage | 4. 3. 2026 | 9. 3. 2026 |
| 3 Tage | 21. 12. 2026 | 28. 12. 2026 |
| 3 Tage | 30. 4. 2026 | 4. 5. 2026 |
| 3 Tage | 29. 12. 2026 | 4. 1. 2027 |
| 3 Monate | 2. 3. 2026 | 2. 6. 2026 |
| 3 Monate | 24. 9. 2026 | 28. 12. 2026 |
| 3 Monate | 30. 11. 2026 | 1. 3. 2027 |

**6. §§ 110, 111.** ‚nicht geregelt‘ beim unmittelbaren Zwang für Kontakte ist nicht richtig (Befund 1). Absehen von der Durchsetzung (Abs 3) und Besuchsbegleitung passen; die Anordnung der Begleitung ohne Antrag deckt sich mit OGH 9 Ob 94/09b (auszugsweise gelesen).

**7. §§ 111a bis 111f.** Kein Befund. Nummer und Anwendungsbeginn der VO (EU) 2019/1111 werden in den Modulen des Pakets nicht behauptet (nur ‚Brüssel IIb-Verordnung‘ als nicht modelliert), dort ist also nichts zu prüfen.

**8. §§ 112 bis 116.** Befunde 5 und 6. Keine zweite Antwort neben `AuslandsAnerkennung`, das andere Entscheidungsarten betrifft; der Vorrang wird von dort übernommen.

**9. Widersprüche zu anderen Modulen.** Gefunden: Befund 3 gegen `Vertretung`. In `Fragen/Familie` und `Fragen/Unterhaltsvorschuss` zeigte die Stichwortsuche keinen Widerspruch; ABGB, B-KJHG, UVG und EO wurden nicht systematisch abgeglichen.

**10. Rechtsprechung.** Gelesen (alle OGH), teils vollständig, teils auszugsweise: 10 Ob 65/15d und 1 Ob 116/21x (§ 101); 6 Ob 45/23w, 8 Ob 153/25w, 4 Ob 105/25g, 1 Ob 72/15t (§§ 104 bis 105); 5 Ob 246/21v, 3 Ob 135/16y (§ 107a); 4 Ob 139/14s, 7 Ob 46/17s, 4 Ob 225/16s, 5 Ob 100/23a, 1 Ob 136/17g (§ 107); 4 Ob 59/20k, 1 Ob 125/25a, 7 Ob 8/09s (§ 108); 4 Ob 4/25d, 6 Ob 113/14g (§ 110); 6 Ob 83/21f, 6 Ob 152/17x, 6 Ob 143/18z (§§ 111a ff); 9 Ob 94/09b (§ 111); 2 Ob 19/11z (§ 105); 3 Ob 95/08d (§ 101 Abs 2). Abweichend vom Modell ist RS0129658 (Befund 4). Sonst fiel nichts auf.

**11. Fragen.** Anwalt: Befund 3. Kontaktablehnung ab 14 und Fristen nach Kindesabnahme: inhaltlich richtig bis auf Befund 8; Annahmen, Stand und praktischer Weg sind genannt, die Fristbeispiele stimmen.

**12. Acht Definitionen ohne gültigen Mutanten** (von Hand, nicht ausgeführt; je naheliegende Änderung am Ergebnis oder an der Frist):

* `abaenderungsverfahren107`: fester Wert oder Stichtag geändert, bricht die Satzprüfungen mit 2013-Grenztagen.
* `rechtsmittel107a`: Zweige vertauscht oder angeglichen, bricht den Satz mit beiden Aussprüchen.
* `eigenfrist107a`: `.keine` oder andere Tageszahl, bricht `ausstr_kjht_rekurs_einheitlich` (rfl) bzw. die Fristbeispiele.
* `beantwortungsfrist107a`: andere Eigenfrist, bricht das Beispiel 2. 3. bis 16. 3.
* `uebersetzungAufBundeskosten111c`, `kontaktSicherung111c`: Verneinung entfernt, bricht die Sätze mit `.ja` und `.nein`.
* `abaenderungUndKostenHkue111d`: Zweige vertauscht, bricht den Satz mit ‚ausgeschlossen‘.
* `eigenfrist114`: Monate vertauscht, bricht die Beispiele 2. 4. und 4. 5.

Es zeigte sich also keine Lücke; die fehlenden gültigen Mutanten liegen nach dieser Einschätzung am Werkzeug.

**13. Vollständigkeit.** Stichprobe von zwölf Markern (§ 101 Abs 5, § 104 Abs 2 Satz 2, § 104a Abs 2 Satz 3 und Abs 3 Satz 3, § 106a Abs 2 Satz 2, § 107 Abs 3 Z 2, § 107a Abs 1 Satz 3 und Abs 2 Satz 1, § 111a Abs 3 Satz 1 und 2, § 111d Abs 1 Satz 2, § 114 Abs 3 Satz 1): alle werden in der markierten Funktion berechnet. Beim ‚nicht Modellierten‘ wurde nur die Liste mit ihren Begründungen gelesen, nicht jeder Satz gegen den Gesetzestext.

**14. `zitate_gate`.** Keine Datei über ihrem Bestand.

## RIS-Schreibfehler (nur genannt)

§ 111c Abs 3 ‚an das zuständige Bezirksgerichts‘; § 111f ‚erfüllten‘ statt ‚erfüllen‘; § 107 Abs 1 Z 2a endet mit Punkt statt Strichpunkt.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; die Mutationszahlen und die Einstufung der Überlebenden im Paketbericht wurden nicht nachgeprüft.
* VfGH-Entscheidungen.
* Die Aussage des Paketberichts, kein Modul habe `stand` für diese Absätze aufgerufen.
* Systematischer Abgleich mit ABGB, B-KJHG, UVG und EO.
* HKÜ und VO (EU) 2019/1111 selbst.

## Zahl je Klasse

Klasse 1: 5 (Befunde 1 bis 5). Klasse 2: 2 (6, 7). Klasse 3: 0. Klasse 4: 2 (8, 9).

1. Unmittelbarer Zwang bei Kontakten ist ausgeschlossen, nicht ‚nicht geregelt‘.
2. §§ 104 und 108 ohne Altersgrenze 18.
3. Frage zum Anwalt verschweigt den Vertretungszwang im Revisionsrekurs.
4. Psychotherapie kann als ‚sonstige‘ Maßnahme angeordnet werden.
5. Rekursbeantwortung nach § 114 rechnet ab der falschen Zustellung.
6. `eigenfrist114` ohne Instanz.
7. Fehlende Voraussetzung ergibt ‚nicht geregelt‘ statt ‚ausgeschlossen‘.
8. Ungenaue und grammatisch falsche Stellen in zwei Antworten.
9. `stand 102 1` und `auskunftspflicht102` widersprechen sich für 2004.

## Erledigung

23. Dezember 2026. Jeder Befund wurde am Normtext und, wo genannt, an Materialien oder Entscheidung geprüft. Alle neun tragen; Befund 6 ist schwächer, als er klingt (ein Rekurs richtet sich immer gegen eine Entscheidung erster Instanz, die Instanz ist jetzt trotzdem Eingabe).

1. **Erledigt.** ErläutRV 224 BlgNR XXII. GP zu § 110 selbst gelesen (parlament.gv.at, `XXII/I/224`): unmittelbarer Zwang ‚nur‘ bei Obsorgeentscheidungen, beim persönlichen Verkehr ‚nicht vorgesehen‘. `unmittelbarerZwang110` gibt für Kontakte ‚ausgeschlossen‘. Keine zweite Antwort: `Durchsetzung.zwangsmittelZulaessig79` führt ihn nicht als Zwangsmittel, § 85 Abs 3 (Gewebeproben) ist ein anderer Fall, in Fragen und ABGB-Modulen kommt er beim Kontaktrecht nicht vor (Stichwortsuche).
2. **Erledigt.** Minderjährig ist, wer noch nicht 18 ist (§ 21 Abs 2 ABGB), am Tag der Verfahrenshandlung, bei § 104 Abs 3 am Tag des Antrags, bei § 108 am Tag der Entscheidung. Neu `minderjaehrigAm`; geprüft in `selbststaendigHandeln104` (auch Annahme nach § 90 Abs 2), `verfahrenshilfeRevisionsrekurs104`, `befragungInPflegeUndKontakt105` (**neuer Parameter `geburtstag`**), `anhoerungDurchAndereInPflege105` und `ablehnungDurchKind108`. Volljährige: ‚nicht geregelt‘ durch die Sonderregel. Grenztage 14 und 18 beidseitig samt 29. Februar (`ausstr_kind_minderjaehrigkeit_grenzen`, `ausstr_obsorge_ablehnung108`). § 104a endet ohnehin unter 16; `anhoerung90` hat die Minderjährigkeit als Eingabe. Für ein beim 18. Geburtstag anhängiges Verfahren fand sich in den abgefragten Rechtssätzen nichts; das Modell regelt es nicht.
3. **Erledigt.** `frage_obsorge_anwalt`: erste und zweite Instanz selbst, Revisionsrekurs nur mit Vertretung; der Satz rechnet beides aus `Vertretung`.
4. **Erledigt.** RS0129658, 4 Ob 139/14s und 4 Ob 83/18m im Volltext gelesen. Neue Maßnahmenart `psychotherapie` (ausgeschlossen); für `sonstige` neue Wertung `gleichwertig` (Voreinstellung offen). Modulkopf berichtigt.
5. **Erledigt.** Die Beantwortungsfrist läuft ab der Zustellung der Gleichschrift: neu `beantwortungsfrist114`; der Satz hat für Rekurs und Beantwortung getrennte Beginne. `beantwortungsfrist107a` nimmt schon die Zustellung der Gleichschrift. In `AuslandsAnerkennung` (§§ 91b, 98) ist `zustellung` bereits als die an diese Partei, bei der Beantwortung die der Gleichschrift, beschrieben (`rechtzeitigAnerkennung`); sonst rechnet niemand mit `Eigenfrist46` eine Beantwortung ab der Zustellung der Entscheidung. Kein Ergebnis früherer Pakete geändert.
6. **Erledigt.** `eigenfrist114` hat den Parameter `gegenEntscheidungErsterInstanz`; sonst ‚keine eigene Frist‘.
7. **Erledigt, etwas weiter.** `durchsetzbar110` gibt bei feststehend fehlender Bestimmtheit ‚ausgeschlossen‘ (RS0130949), `unmittelbarerZwang110` bei feststehend unangemessenem Zwang (RS0008614), `massnahmeAnzuordnen107` bei jeder feststehend fehlenden Voraussetzung: Erforderlichkeit (RS0129700), Anhaltspunkte (RS0129701) und die Grenze ‚soweit … nicht‘, weil Abs 3 die Grundlage des Eingriffs ist.
8. **Erledigt.** ‚hört das Kind grundsätzlich an‘, der unbelegte Satz zum Gespräch und zur Ablehnung gestrichen, ‚so kannst du … oder kann das Kind‘; die Altersangabe nennt jetzt auch den 18. Geburtstag.
9. **Erledigt.** `stand 102 1`, `2` und `4` geben ab 13. Dezember 2003 ‚geltendeFassung‘ (§ 204 Abs 4). Zeile in `CORRECTIONS.md`, ebenso für die Stichtage, die Paket 4 in `stand` eingetragen hat.

**Geänderte Signaturen:** `eigenfrist114` (Instanz), `befragungInPflegeUndKontakt105` (Geburtstag), `Massnahmenlage107` (Feld `gleichwertig`), `Massnahme107` (`psychotherapie`). Neu: `beantwortungsfrist114`, `minderjaehrigAm`. `Geltung`: nur `stand` ändert Ergebnisse, Signatur gleich.

**VfGH zu §§ 101 bis 116:** Normabfrage je `AußStrG §101` bis `§116` (samt 107a, 107b, 111a): nur KI 3/2024, G 217/2026 und KI 18/2019. Textsuche ‚AußStrG AND Obsorge AND aufgehoben‘ (0), ‚§ 107 AußStrG‘ (G 97/2019, G 219/2016, beide zurückgewiesen), ‚§ 107a AußStrG‘ (0), ‚§ 108 AußStrG‘ (G 329/2018 zu anderen Bestimmungen, G 208/02 zum alten Recht), ‚§ 110 AußStrG‘ (G 164/2020 zum VVG). Keine Aufhebung in §§ 101 bis 116 gefunden.

**Offen:**
* `besuchsbegleitung111`: verlangt das Wohl die Begleitung nicht, bleibt es ‚nicht geregelt‘, obwohl RS0118258 das Wohl als Voraussetzung nennt (nicht Teil der Befunde).
* Die Verhältnismäßigkeit nach RS0129701 ist keine eigene Eingabe; sie steckt in den Grenzen des § 107 Abs 3.
* Verfahren, in denen das Kind 18 wird.

**Mutation** (`tools/mutiere.py -j 1`, nur geänderte und neue Definitionen):

| Modul | Mutanten | gültig | getötet | überlebt |
| --- | --- | --- | --- | --- |
| DurchsetzungObsorge | 19 | 12 | 9 | 3 |
| Obsorgeverfahren | 39 | 36 | 30 | 6 |
| MinderjaehrigeImVerfahren | 51 | 41 | 35 | 6 |
| Vollstreckbarerklaerung | 8 | 4 | 4 | 0 |
| Geltung (`stand`) | 20 | 20 | 20 | 0 |

Die 15 Überlebenden sind gleichwertig: 12 ändern in `nurGeltend p a` eine Nummer auf eine Stelle mit demselben Geltungsbeginn (die Grenzsätze prüfen den Tag davor und danach), 3 vertauschen die Argumente von `Wertung.und`.

## Gate

Gate am 23. 12. 2026 auf Stand 259e1560: alle Prüfungen grün. Die Negativkontrollen liefen nicht, weil kein Prüfcode geändert wurde.
