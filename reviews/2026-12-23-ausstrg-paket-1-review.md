# Review: AußStrG, Paket 1 (§§ 1 bis 35)

Stand 23. Dezember 2026, Stand des Zweigs `ausstr-1` (`git diff main...HEAD`). Nichts gebaut, nichts mutiert, kein Gate. Keine Rechtsauskunft.

## Befunde

### Klasse 1: falsches Recht

1. **§ 17 Satz 2, `p17/t1/satz2`** (`AussStrG/Verfahrensfuehrung.lean:133-146`, Satz `zugestanden_beispiele`): Jede Äußerung (`geaeussert := true`) schließt die Säumnisfolge ganz aus, `zugestandenerAnteil` gibt dann `none`; die Anteile wirken so nur, wenn gar nicht geantwortet wurde, also nichts bestritten ist, obwohl der Modulkopf RS0114222 (Folge auch für die Punkte ohne Vorbringen) als berücksichtigt führt. Richtig: Äußerung je Punkt; soweit kein Vorbringen erstattet wird, bleibt die Folge möglich.
2. **§ 6 Abs 3, `p6/abs1`, `p6/abs2`** (`AussStrG/Vertretung.lean:307-312`): `vertreterBefugt6` kennt nur Rechtsanwalt, Notar, andere; ein Kinder- und Jugendhilfeträger, die Finanzprokuratur usw. als Parteienvertreter erhalten im Rekurs und Revisionsrekurs `ausgeschlossen`, obwohl sie nach Abs 3 dort einschreiten und gleichzuhalten sind (OGH 10 Ob 67/24m, 8 Ob 65/22z). Richtig: eigene Vertreterart oder Eingabe `befreitNachAbs3`; `AussStrG/Parteien` ist nicht betroffen, `EO.Verfuegungsrekurs402.vertreterBefugt402` erbt den Fehler.
3. **Frage „Aufforderung“, § 21** (`Fragen/Ausserstreit.lean:29-32`): „hast du die Frist ohne Verschulden versäumt“ ist für Laien falsch, die Wiedereinsetzung steht auch bei minderem Grad des Versehens offen (§ 146 Abs 1 ZPO; OGH 9 Ob 36/06v). Richtig: „ohne grobes Verschulden“; außerdem sagen, dass eine Antwort nur zu einzelnen Punkten die übrigen nicht schützt (Befund 1; OGH 1 Ob 16/00k ist über 7 Ob 103/06g gelesen, dort wiedergegeben).
4. **§ 11 Abs 1 Satz 3 letzter Halbsatz, `p11/abs1/satz3`** (`AussStrG/Einleitung.lean:299-305`, `wirkungslos_beispiele`): Gibt es irgendeinen Kostenzuspruch an andere Parteien, antwortet `beschlussWirkungslos` für den Beschluss `ausgeschlossen`; das Gesetz nimmt nur den Kostenzuspruch von der Wirkungslosigkeit aus. Richtig: Eingabe „geprüfter Spruchteil ist Kostenzuspruch an andere“, oder Ergebnis „wirkungslos mit Ausnahme“.
5. **§ 28 Abs 1 mit Abs 5, `p28/abs1`** (`AussStrG/Stillstand.lean:283-288`): `ruhenDurchVereinbarung` gibt `besteht`, ohne zu fragen, ob das Verfahren schon einmal von Amts wegen fortgesetzt wurde; dann ist die Vereinbarung ohne Genehmigung nicht wirksam (`genehmigungNoetig` steht unverbunden daneben). Richtig: beide Tatbestandsmerkmale als Eingaben der Funktion.

### Klasse 2: fehlende Stelle, fehlender Tatbestand oder unehrlicher Ergebnistyp

6. **§ 18 Abs 2 Satz 2** (`AussStrG/Verhandlung.lean:104-122`): Die zweite Lesart ist nicht tragfähig; die Erläuterungen (2093 BlgNR 27. GP, zu § 18 über § 132a Abs 1 ZPO) verlangen Tunlichkeit und Technik immer, die Zustimmung ersetzt nur das Fehlen eines Widerspruchs, und `ZPO.TagsatzungAnberaumung.videotagsatzungMoeglich` rechnet denselben Wortlaut schon so. Richtig: Lesart A, `offen` und die Spannung streichen.
7. **§ 30 Abs 2 Satz 3** (`AussStrG/Vergleich.lean:22`): „Regel nicht gelesen“ trägt nicht; § 132a Abs 3 ZPO ist eine Rechenregel (Text sichtbar, vorgelesen oder abgespielt; Wille klar; § 209 Abs 3 Satz 2 und 3 nicht anzuwenden) und in `ZPO.TagsatzungAnberaumung` bereits modelliert. Richtig: verweisen und benützen.
8. **§ 31 Abs 6** (`AussStrG/Beweis.lean:109-113`): Nur das Gutachten ist gerechnet; die Vernehmung von Parteien, nur „in der ersten Tagsatzung“, fehlt trotz `@key p31/abs6`.
9. **§ 17 Satz 3** (`Verfahrensfuehrung.lean:135`): Ohne Hinweis `offen`. Satz 3 verlangt den Hinweis, und die Folge setzt alle Voraussetzungen voraus (OGH 5 Ob 86/24v Rz 13; 5 Ob 127/16m: besonders genaue Einhaltung). Richtig: `ausgeschlossen`.
10. **§ 17 mit RS0130167** (`Verfahrensfuehrung.lean:144-145`; Frage Zeile 31-32): Das „bestimmte Begehren“ wird für jede Säumnisfolge verlangt. OGH 3 Ob 63/15h spricht über ein unbestimmtes Unterhaltsbegehren ohne konkretes Vorbringen; für Anträge ohne Geldbegehren folgt daraus nichts. Richtig: auf das konkrete Tatsachenvorbringen abstellen oder auf Geldbegehren beschränken.
11. **§ 21** (`AussStrG/Verfahrensbehelfe.lean:73-80`): Hilft ein Rechtsmittel oder neuer Antrag, gibt das Modell `nichtGeregelt`. Ohne den Verweis gilt die ZPO-Wiedereinsetzung nicht (OGH 5 Ob 185/15i: kein Rückgriff auf die ZPO ohne Verweisung). Richtig: `ausgeschlossen`.
12. **§ 202** (`AussStrG/Geltung.lean:135-139`): Die Eingabe fragt nur „nun Außerstreitsache“; dass die Sache vorher als **Streitigkeit** anhängig war, ist keine Eingabe. Ein 2004 anhängiges altes Außerstreitverfahren kommt damit auf `ausgeschlossen`, obwohl § 199 Abs 1 Satz 2 das AußStrG anordnet. Richtig: Eingabe „vor dem 1. 1. 2005 im streitigen Verfahren anhängig geworden“.
13. **§§ 207c** (`Geltung.lean:81-96`): `@key p207c/t1` steht an `fassungAb`, der 1. April 2009 kommt dort aber nirgends vor. Richtig: `@nicht-modelliert` mit Grund (spätere Fassungen) oder abbilden.
14. **Übergangsrecht je Paragraf statt je Absatz** (`Geltung.lean:89-96`): Unveränderte Absätze geben Jahre lang kein Ergebnis (Tabelle unten). Dokumentiert, aber vermeidbar; die Vorfassungen sind in diesem Review gelesen.

### Klasse 3: schwacher Satz oder Test

15. `Saeumnislage.art` wird nirgends gelesen (toter Parameter, `Verfahrensfuehrung.lean:112`); `fortsetzungsweise` ignoriert das Merkmal „Vertretung geboten“ und fordert auch ohne Unterbrechung zur Vertreterbekanntgabe auf (`Stillstand.lean:269`).
16. `beschlussWirkungslos` benützt `none` für „falsches Stadium“, sonst heißt `none` „keine gelesene Fassung“ (`Einleitung.lean:305`).

### Klasse 4: Prosa

17. **Kopf `Geltung`**: „die anderen Module geben ohne die gelesene Fassung kein Ergebnis“ stimmt nicht. Ohne Datumsgrenze sind unter anderem §§ 1 bis 3, `selbstHandeln`, `vertreterBefugt6`, § 17, § 23 Abs 2, § 26, `fortsetzungNachRuhen`, § 28 Abs 4 bis 6, §§ 32 bis 34.
18. **`@nicht-modelliert p207m/abs2`** („andere Bestimmungen, Pakete 3 bis 6“): Abs 2 nennt § 6 Abs 3, also dieses Paket; dessen heutige Fassung gilt seit 2017, nicht erst seit 1. Juli 2018.
19. **`fortsetzen`** (`Stillstand.lean:212-214`): „sagt die Rechtsprechung widersprüchlich“ ist nicht belegt; RS0128680 ist ein einzelner Satz über unzumutbare Verzögerung.
20. **`Saeumnislage.angemesseneFrist`** hat den Doc-Kommentar „Zum Antrag einer anderen Partei … aufgefordert“ (`Verfahrensfuehrung.lean:113-114`).
21. **Frage „Anwalt“**: Ein Notar genügt nicht nur „in den in Abs 2 genannten Angelegenheiten“, sondern nach „Sonst“ in allen Verfahren ohne mögliche Gegenanträge.
22. Satzname `rechtsmittelfrist_wie_aussstrg` hat drei s (`MRG/Verfahren.lean`).

Außerhalb des Pakets: `ABGB/VaterschaftFeststellung.lean:20` (RS0128912) zitiert falsch. Richtig: „solange bestehen, als es nicht auf dem gesetzlich vorgesehenen Weg beseitigt wird“.

## Zusatzfragen

### 1. Übergangsrecht

Gerechnet in `Geltung.stand`; alle Grenztage stehen in `stand_inkrafttreten` und `stand_grenzen`.

| Regel | Ereignis | Grenztage | Unverändert (seit wann das Modell rechnen dürfte) | Urteil |
|---|---|---|---|---|
| § 199 Abs 1 | Verfahrenshandlung | 31. 12. 2004 / 1. 1. 2005 | — | richtig |
| § 4 (§ 207m Abs 1) | Verfahrenshandlung | 30. 6. / 1. 7. 2018 | Abs 2 seit 2005; Abs 3 seit 2009 (2005 eigene Gehörlosenregel) | zu eng |
| § 5 (§ 207o) | Verfahrenshandlung | 31. 7. / 1. 8. 2018 | Abs 1, 3, 4 und Abs 2 Z 1 lit b seit 2005 | zu eng |
| § 6 (§ 203 Abs 1; § 207m) | Datum der angefochtenen Entscheidung | 30. 6. / 1. 7. 2018 | Abs 1, Abs 3 Satz 2 seit 2005; Abs 3 Satz 1 seit 2017 | Anknüpfung nach § 207m Abs 1 wäre das anhängige Verfahren, das Entscheidungsdatum ist nur § 203; zu eng |
| § 7 (§§ 203 Abs 2, 207d) | Entscheidung über den Antrag | 31. 5. / 1. 6. 2009 | Abs 1 Satz 2 und 3, Abs 2 seit 2005 | zu eng |
| § 10 (§ 207h) | Einlangen des Schriftsatzes | 30. 6. / 1. 7. 2011 | Abs 1, 3, 4, 5 seit 2005 | zu eng |
| § 11 (§ 203 Abs 3) | Einlangen des Antrags | 31. 12. 2004 / 1. 1. 2005 | — | richtig |
| § 13 (§ 207m) | Verfahrenshandlung | 30. 6. / 1. 7. 2018 | Abs 3 seit 2005 | zu eng |
| § 18 (§ 207q) | Verfahrenshandlung | 13. / 14. 7. 2023 | Abs 1 seit 2005 | zu eng |
| §§ 19, 20 (§ 207m) | Verfahrenshandlung | 30. 6. / 1. 7. 2018 | § 19 Abs 1, 3, 4, 5, Abs 2 Z 1, 2; § 20 Abs 2, Abs 1 Satz 1, 2 seit 2005 | zu eng |
| § 23 (§ 207h) | Verfahrenshandlung | 30. 4. / 1. 5. 2011 | Abs 2 seit 2005; Abs 1 schloss auch vorher die Hemmung aus | zu eng |
| § 24 Abs 3 (§ 203 Abs 4) | Datum der Entscheidung | 31. 12. 2004 / 1. 1. 2005 | — | richtig |
| § 25 (§§ 203 Abs 5, 207g) | Stillstandsgrund | 31. 7. / 1. 8. 2010 | Abs 1 Z 1 bis 3, 5, Abs 2 seit 2005 | zu eng |
| §§ 26 bis 28 (§ 203 Abs 5) | Stillstandsgrund | 2005 | — | nur `ruhen…` ist datiert, § 26 und `fortsetzungNachRuhen` nicht (Befund 17) |
| § 30 (§ 207q) | Verfahrenshandlung | 13. / 14. 7. 2023 | Abs 1, Abs 2 Satz 1, 2, Abs 3 seit 2005 | zu eng |
| § 31 (§ 207q) | Verfahrenshandlung | 13. / 14. 7. 2023 | Abs 1 bis 5 seit 2005 | zu eng |
| § 35 (§ 207d) | Verfahrenshandlung | 31. 5. / 1. 6. 2009 | einzelne Beweismittel und Ausnahmen seit 2005 | zu eng |
| § 202 | anhängig als Streitigkeit | 31. 12. 2004 / 1. 1. 2005 | — | Befund 12 |

§ 202 erfasst „anhängig gewordene Streitigkeiten in Angelegenheiten, die statt im streitigen Verfahren nunmehr im Verfahren außer Streitsachen durchzusetzen wären“, keine anderen Verfahrensarten.

### 2. § 23: Fristen

Unabhängig vom Modell nachgerechnet (kleines Skript mit eigener Osterformel), dann am Code verglichen. Ereignis oder Beginn → letzter Tag:

* Tage: 20. 3. 2026 + 14 → 7. 4. (Karfreitag); 10. 12. + 14 → 24. 12. (kein freier Tag); 10. 7. + 14 → 24. 7. (keine Hemmung); 17. 4. + 14 → 4. 5. (1. Mai); 3. 4. + 14 → 17. 4. (Ereignis am Karfreitag ohne Wirkung); 11. 12. + 14 → 28. 12.; 23. 12. + 14 → 7. 1. 2027; 13. 2. + 14 → 27. 2.; 14. 5. + 3 → 18. 5. (Sonntag); 12. 3. 2027 + 14 → 30. 3.; 12. 10. 2026 + 14 → 27. 10.
* Wochen: 6. 3. 2026 + 4 → 7. 4.; 7. 4. + 1 → 14. 4.; 27. 2. + 6 → 10. 4.
* Monate: 31. 1. 2026 + 1 → 2. 3.; 29. 1. 2027 + 1 → 1. 3.; 28. 2. 2026 + 1 → 30. 3.; 30. 9. + 2 → 30. 11.; 31. 10. + 2 → 31. 12.; 3. 1. + 3 → 7. 4.

Alle entsprechen dem Code (`Regel.zpo126`) und den Sätzen `freie_tage`, `keine_hemmung_sommer`. UbG, HeimAufG und KartG rechnen jetzt über `tagesfrist23`/`wochenfrist23`/`monatsfrist23`, MRG stimmt laut Satz überein, EO/Verfuegungsrekurs402 rechnet keine Frist aus § 23. Die älteren AussStrG-Module rechnen keine Kalenderfristen.

Grenze (nicht neu): `kalender2026` kennt Feiertage nur 2026 und 2027; `UbG.Fristen.fristendeTage` mit Ereignis 31. 3. 2028 und 14 Tagen endet im Modell am Ostermontag 17. 4. statt am 18. 4. Seit der Umstellung ist nur der Karfreitag jahresunabhängig.

Die Verschiebung wird in `frist23` für jede `Fristbestimmung` angewendet; § 23 liefert keine Unterscheidung nach Handlungsfristen. Beim Ruhen ist sie richtig als Zweifel geführt (`offen` zwischen rechnerischem und verschobenem Ende). In UbG wird sie auch auf Gerichtsfristen angewendet (dort als Annahme genannt). Stundenfristen rechnet § 23 nicht.

### 3. §§ 2, 3

Parteibegriff vollständig (Z 1 bis 4); Behörden kommen über Z 4, ein eigener Tatbestand fehlt nicht. „Unmittelbar beeinflusst“ ist zu Recht `Wertung`. Dass Z 3 und Z 4 trotz Anregung tragen, steht als Annahme im Kopf und ist vertretbar. Nie Partei: nur wer offensichtlich bloß anregt. Rechtsmittellegitimation ist nicht Gegenstand dieser Paragrafen.

### 4. §§ 4 bis 7

| Instanz | Verfahrensart | Pflicht | Rechtsanwalt | Notar | andere |
|---|---|---|---|---|---|
| erste | alle | nicht geregelt | § 4 Abs 1 | § 4 Abs 1 | volljährig, geschäftsfähig, unvertreten |
| Rekurs | Gegenanträge möglich (sonstiges) | keine angeordnet | befugt | ausgeschlossen | ausgeschlossen |
| Rekurs | Abs-2-Verfahren und übrige | keine | befugt | befugt | ausgeschlossen |
| Revisionsrekurs | Gegenanträge | ja | befugt | ausgeschlossen | ausgeschlossen |
| Revisionsrekurs | übrige | ja | befugt | befugt | ausgeschlossen |
| Rekurs/Revisionsrekurs | Abs-3-Stellen | keine | — | — | Befund 2 |

Einen Wert kennt § 6 nicht. „Pflicht nur im Revisionsrekurs, im Rekurs nur Befugnisschranke“ stimmt mit Wortlaut überein; OGH 1 Ob 112/07p: OGH als zweite Instanz nur relative Pflicht (nicht modelliert, genannt). EO § 402 Abs 3a ist unverändert abgeleitet. MRG/WEG (Interessenvertreter) weichen ab, die Frage nennt das MRG; GBG nicht geprüft. § 5 Abs 4: Fristbeginn bei Zustellung vor Rechtskraft `offen`; Satz 3 wäre als speziellere Regel auch als eindeutig lesbar, Lesart dokumentiert, kein Befund. § 4 Abs 2: „Dolmetscher zuerst“ stützt sich auf RS0128808 (Entscheidung nicht gelesen).

### 5. §§ 8 bis 12

Unbestimmtes Begehren: richtig. Verbesserung: richtig. Zurücknahme: bis zur Entscheidung erster Instanz ohne Verzicht und Zustimmung (OGH 5 Ob 201/15t), danach nur bei zulässigem Rechtsmittel; neuerlicher Antrag nur bei wirksamem Verzicht ausgeschlossen: richtig. Wirkungslosigkeit: Befund 4. Anhängigkeit und Vorrang: richtig; Amtsverfahren erfasst.

### 6. §§ 13 bis 17

§ 17 ist als Befugnis modelliert („kann“), die Annahme bindet nicht. Zustellung: OGH 5 Ob 127/16m trägt `ausgeschlossen`. Nachholen im Rekurs: OGH 9 Ob 36/06v verneint es. Befunde 1, 9, 10. §§ 13 bis 16: Wertungen in Ordnung.

### 7. §§ 18 bis 20

Zwei Lesarten: nein (Befund 6). Öffentlichkeit, Ausschluss, eine Vertrauensperson, § 20: am Text in Ordnung. § 18 Abs 3 in Ordnung.

### 8. §§ 21, 24 bis 30

Wiedereinsetzung: Befund 11. Zustellung: in Ordnung. Unterbrechung: § 25 Abs 1 und 2 am Text in Ordnung. RS0116275 (gelesen: 4 Ob 86/02d, VfGH-Anfechtung, altes AußStrG) betrifft § 190 ZPO, **nicht** den Tod einer Partei; beim Tod der vertretenen Partei ist `ausgeschlossen` nach dem Katalog vertretbar. Für ein anhängiges VfGH-Normprüfungsverfahren gäbe `unterbrechungWegenVorfrage` je nach Eingabe `ausgeschlossen`; der Kopf nennt die Analogie nur als nicht modelliert, der Doc-Kommentar der Funktion sollte das sagen. Ruhen: Befund 5; drei Monate und Notfristen richtig. Innehalten als Summe je Sache: vertretbar, Annahme genannt. Vergleich: Befund 7; Genehmigungsvorbehalte genannt.

### 9. §§ 31 bis 35

Gegenüber der ZPO ausdrücklich ausgenommen (§ 35): Gemeinschaftlichkeit der Beweise, Fortsetzung ohne ausstehende Beweisaufnahme, eidliche Vernehmung: alle drei `ausgeschlossen`. Die übrigen genannten Gruppen (Bild und Ton, ersuchter Richter, abgesonderte Vernehmung, Minderjährige, Ausland, einzelne Beweismittel) `besteht`. § 31 Abs 2, 3, 6 weichen ab (ohne Vernehmung zum Sachverständigen, ohne § 277 ZPO); Abs 6 siehe Befund 8. §§ 32 bis 34 in Ordnung.

### 10. ZPO-Verweise, acht Zeilen

§ 2 Abs 3, § 4 Abs 3, § 10 Abs 5, § 10 Abs 6, § 21, § 23 Abs 1, § 26 Abs 3, § 30 Abs 2: Verweis am Text richtig, Modul passend, ausgenommen § 30 Abs 2 (Befund 7: falsches Modul genannt, das richtige ist `ZPO.TagsatzungAnberaumung`; die Ausfertigung über `ZPO.Vergleich204` ist in Ordnung). Keine doppelte Rechnung gefunden; § 18 Abs 2 gibt aber eine zweite Antwort (Befund 6). § 10a: Voraussetzungen stimmen mit § 75a Abs 1 ZPO.

### 11. Rechtsprechung im Volltext

* RS0130167, OGH 3 Ob 63/15h: Unterhalt; Teilbegehren und Teilbeschluss möglich (Befund 10).
* RS0130917, OGH 5 Ob 127/16m: trägt das Modell; § 17 braucht genaue Einhaltung.
* RS0120657, OGH 9 Ob 36/06v: kein Nachtragen im Rekurs, Wiedereinsetzung bei minderem Grad des Versehens.
* RS0122666, OGH 1 Ob 112/07p: relative Pflicht, wenn der OGH zweite Instanz ist.
* RS0116275, OGH 4 Ob 86/02d: nur § 190 ZPO.
* Zusätzlich: OGH 5 Ob 86/24v und 7 Ob 103/06g (§ 17), 5 Ob 201/15t (§ 11), 10 Ob 67/24m und 8 Ob 65/22z (§ 6 Abs 3), 5 Ob 185/15i (§ 21).

Zu §§ 9, 10 keine neuere abweichende Entscheidung gesucht außer den genannten; zu § 23 und § 28 lieferte die Suche Treffer (§ 23) bzw. keine zu Abs 5, die Texte zu § 23 sind nicht gelesen.

### 12. Fragen

Anwalt: Befunde 2 und 21. Erwachsenenschutz und Verlassenschaft fallen unter Abs 2 (Notar genügt), Mietrecht genannt, Grundbuch liegt in Abs 2. Aufforderung: Befunde 3 und 10. Ältere Fragen nennen das AußStrG nur zur Unterbringungsfrist (§ 23 Abs 1) und zu § 153 Abs 1; kein Widerspruch zu den neuen Fragen erkennbar.

### 13. `hinweise.py`

Siehe oben unter „Außerhalb des Pakets“; der Fehler steht schon auf `main`-Code, nicht in diesem Paket.

### 14. Zehn Marken

`p16/abs2`, `p23/abs1` (an `rechtzeitigBeiPost`; das ist Judikatur zum Postlauf, gerechnet), `p28/abs4`, `p29/abs2/satz1`, `p7/abs2/satz1`: gerechnet. `p19/abs4/satz1`: nur `min`, schwach. `p5/abs1/satz2`: nur „wahrzunehmen“, Vorsorgepflicht nicht abgebildet. `p31/abs6`: halb (Befund 8). `p207c/t1`: nicht (Befund 13). `p17/t1/satz2`: falsch (Befund 1).

### 15. `verify/zitate_gate.py`

1561 Fehlzitate bei Bestand 1581, keine Datei als über Bestand gemeldet.

## Werkzeuge

* stellen (`--streng`, elf neue Module): 119/119 Absätze, 208/208 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert`: tragen, ausgenommen Befunde 7, 18.
* hinweise (elf neue Module, `UbG/Fristen`, Fragen): 0 Fehler, 0 Hinweise. Gesamtlauf `--nur-fehler`: 1 Fehler (RS0128912, außerhalb).
* mutiere: nicht gelaufen (Vorgabe). Die im Paketbericht als gleichwertig eingeordneten Überlebenden sind nicht nachgeprüft.
* RIS-Schreibfehler: keine aufgefallen.

## Satz für Satz

§§ 1 bis 3, 7, 8, 12, 14 bis 16, 19, 20, 22, 24, 29, 32 bis 35: in Ordnung. § 4: in Ordnung (Übergang: 14). § 5: in Ordnung. § 6: Befunde 2, 14. § 9, § 10, § 10a: in Ordnung. § 11: 4, 16. § 13: in Ordnung. § 17: 1, 9, 10, 15, 20. § 18: 6. § 21: 11. § 23: in Ordnung. §§ 25 bis 27: 15, 19. § 28: 5. § 30: 7. § 31: 8. §§ 199, 202, 203, 207c bis 207q: 12, 13, 17, 18.

## Eigene Mutanten

Keine (Vorgabe: nicht bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Nichts kompiliert; die `decide`-Sätze sind nur gelesen.
* ZPO-Zielmodule nur, soweit oben genannt; `ZPO.UnterbrechungWirkung163`, `RuhenVerfahren168`, `VersaeumungWiedereinsetzung`, `ZustellungZivilprozess` nicht nachgelesen.
* Rechtssätze außer den unter 11 genannten nur nach dem Modulkopf; EU-Recht; GBG.

## Zahl je Klasse

Klasse 1: 5. Klasse 2: 9. Klasse 3: 2. Klasse 4: 6.

## Erledigung

Stand 23. Dezember 2026. Alle 22 Befunde tragen; bei den folgenden weicht die Erledigung vom Vorschlag ab oder ergänzt ihn. Keine Rechtsauskunft.

1. Die Äußerung zählt je Punkt: `Saeumnislage.bestritten` und `punktGiltAlsZugestanden` (statt `zugestandenerAnteil`). Die Folge bleibt eine Befugnis des Gerichts.
2. Neue Vertreterart `stelleNachAbs3` mit den vier Stellen des Abs 3; Ergebnis `nichtGeregelt`. Abs 3 nennt das Einschreiten „als Partei oder Parteienvertreter“. In `EO.Verfuegungsrekurs402` mitgezogen (§ 402 Abs 3a EO verweist auf das AußStrG).
3. Frage neu gefasst: ohne grobes Verschulden, jeder Punkt ist zu beantworten.
4. Die Eingabe fragt, ob der geprüfte Spruchteil ein Kostenzuspruch an andere ist.
5. `ruhenDurchVereinbarung` verlangt „bereits von Amts wegen fortgesetzt“ und „vom Gericht genehmigt“ (beide `Wertung`).
6. Lesart A nach 2093 BlgNR 27. GP (selbst gelesen); `videotagsatzung` rechnet über `ZPO.TagsatzungAnberaumung`; Spannung und `offen` gestrichen.
7. `vergleichInVideotagsatzung` verwendet `ZPO.TagsatzungAnberaumung.vergleichErfordernisse`.
8. `parteienVernehmungVideo`: in der ersten Tagsatzung möglich, später ausgeschlossen.
9. Ohne Hinweis `ausgeschlossen`.
10. RS0130167 und 3 Ob 63/15h gelesen: Das bestimmte Begehren wird nicht mehr verlangt; abgestellt wird auf das konkrete Vorbringen.
11. `ausgeschlossen`; 5 Ob 185/15i trägt es (kein Rückgriff auf die ZPO ohne Verweisung).
12. Die Eingabe fragt zusätzlich, ob die Sache vorher im streitigen Verfahren anhängig war.
13. und 14. `fassungAb` steht je Absatz mit den Fundstellen der Änderungen, `p207c/t1` wird dabei benützt. Vorfassungen je Stichtag gelesen. § 23 Abs 1 rechnet ab 1. Mai 2011: Der Wortlaut ist geändert, auch wenn die Hemmung schon vorher ausgeschlossen war.
15. `art` entfällt; `fortsetzungsweise` beachtet „Vertretung geboten“.
16. Außerhalb des offenen Rechtsmittels `nichtGeregelt` statt `none`.
17. bis 21. Berichtigt. Zu § 6: Das Modell rechnet nach dem Datum der angefochtenen Entscheidung; die Pflicht ist nach Abs 1 und beiden Fassungen des Abs 2 gleich (Annahmen in `Geltung`).
22. `rechtsmittelfrist_wie_ausstrg`.

Zusatzfrage 2: `UbG.Fristen` nimmt `Grundlagen.Fristende.argKalender` und `ARG.Feiertage`, also Feiertage jedes Jahres (`fristende_2028`). Zusatzfrage 8: Doc-Kommentar zum VfGH-Verfahren ergänzt. RS0128912 ist auf `main` berichtigt. Satznamen der neuen Module, die es anderswo schon gab, tragen jetzt `_ausstrg_`.

### Mutation

`tools/mutiere.py -j 1` über die elf neuen Module, `UbG/Fristen` und `EO/Verfuegungsrekurs402`. Danach zwei Grenzfall-Sätze ergänzt (`stand_erster_tag_der_aenderung`, ein gewöhnlicher Freitag als Werktag); `fassungAb` und `keinWerktag` erneut mutiert: kein Überlebender. Die übrigen Überlebenden sind gleichwertig:

* andere Paragrafen- oder Absatznummer im Zeitregime mit demselben Beginn;
* vertauschte Argumente von `Wertung.und`, `Wertung.oder` und der Monatssumme in `innehaltenAnfechtbar`; `ausfertigung` ist in beiden Eingaben symmetrisch;
* `Fristen.verschoben`: die Karfreitags-Wertung wirkt bei `Regel.zpo126` nicht;
* `EO.Verfuegungsrekurs402`: `.rekurs` gegen `.revisionsrekurs` in `vertreterBefugt402` (§ 6 Abs 1 und 2 behandeln beide gleich). Fünf weitere liegen in `zweiseitig402`, `rekursfristEnde402`, `rekursRechtzeitig402` und `rekursZulaessig402`, die dieser Stand nicht ändert; nicht näher beurteilt.

### Offen

* Kein Gate, kein Vollbau, kein Link-Check der Website.
* 10 Ob 67/24m (§ 6 Abs 3) nicht im Volltext gelesen.

## Gate

23. Dezember 2026, Stand `b4447ac2`: `verify/gate.sh` mit allen Spalten grün; die Negativkontrollen sind übersprungen (kein Prüfcode geändert).
