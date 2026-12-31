# Zweitprüfung: Gleichbehandlung im Landesdienst (Oberösterreich, Salzburg, Steiermark)

Stand 31. 12. 2026. Geprüft: Module `OoeGlBG/`, `OoeAntidiskrVerfV/`, `SbgGlBG/`, `StmkLGlBG/` und
`Fragen/AntidiskriminierungOeSbgStmk.lean` gegen den Gesetzestext im RIS. Zuerst wurden die Fragen und Grenztage nur aus
dem Gesetzestext beantwortet, dann mit dem Modell verglichen. Einzelne Ergebnisse wurden mit `#eval` nachgerechnet.
Keine Rechtsauskunft.

## Klasse 1: falsche Rechnung

1. `SbgGlBG/Fristen.lean`, `fristEndeCovid` mit `neunMonateNachUnterlassen`. § 55 Abs 1 knüpft an das fristauslösende
   Ereignis und an die laufende Frist. Beim Unterlassen beginnt die Frist erst sechs Monate nach der Einbringung
   (§ 20 Abs 1 Z 1 Satz 2). Die Funktion behandelt die Einbringung als Ereignis.
   * Einbringung 1. 1. 2020: Modell 17. 5. 2021. Die Frist beginnt erst am 1. 7. 2020, ist also nicht zu hemmen: 1. 4. 2021.
   * Einbringung 20. 3. 2020: Modell 30. 7. 2021. Fristbeginn 20. 9. 2020, also 20. 6. 2021.

   Richtig: die Sonderregel auf den Fristbeginn (Einbringung plus sechs Monate) anwenden und zwei Beispiele ergänzen. Z 2 gilt
   nur, wenn der Zeitraum in die laufende Frist fällt.

## Klasse 2: Widerspruch zum Text oder zur eigenen Rechnung

2. `Fragen`, `frage_stmk_hemmung_ende` (auch `StmkLGlBG/Fristen.lean`, Beispiel zu `endeNachHemmung`). „Bis zum
   14. November 2027“: Das ist ein Sonntag. `rechtzeitigMitHemmung ⟨2027,11,14⟩ ⟨2027,11,15⟩ .nein` gibt `ja`. Richtig:
   rechnerisches Ende 14. 11., eine Klage am Montag, 15. 11., ist noch rechtzeitig; dazu ein Satz. Dass der Tag der
   Antragstellung nicht zum Rest zählt (136 statt 137 Tage), ist außerdem als Lesart zu nennen.
3. `Fragen`, `frage_sbg_bewerbung_mindestens`. „Dazu kommt der Ersatz des Vermögensschadens“. Nach § 12 Abs 1 umfasst der
   Ersatzanspruch Vermögensschaden und Entschädigung, und dieser Ersatzanspruch beträgt mindestens drei Monatsbezüge. Der
   Vermögensschaden kommt nicht zu den 9 000 Euro hinzu. So auch die Lesarten im Kopf von `SbgGlBG/Entschaedigung.lean`
   („umfasst“); der Satz „die Rechnung betrifft nur die Monatsbeträge“ ist entsprechend zu fassen (ebenso in
   `StmkLGlBG/Entschaedigung.lean`, § 17 Abs 2).
4. `OoeAntidiskrVerfV/Bestellung.lean`, `stellungnahmeRechtzeitig`. Bis Tag 56 ergibt sich `ja`, schon am ersten Tag. § 4
   Abs 1 verlangt eine „angemessene Frist“, die acht Wochen nicht überschreiten darf: acht Wochen sind die Obergrenze.
   Richtig: innerhalb der Grenze `offen` (oder Angemessenheit als Eingabe), danach `nein`.
5. `OoeGlBG/Entgelttransparenz.lean`, `korrekturPflicht` und Befund „Bei 4,99 Prozent entsteht keine Pflicht“. § 8c Abs 4
   letzter Satz verlangt Abhilfe bei jedem nicht gerechtfertigten Entgeltunterschied, ohne Schwelle. Die 5 Prozent des
   Abs 5 lösen die gemeinsame Entgeltbewertung aus, keine allgemeine „Korrekturpflicht“. Richtig: Funktion und Befund so
   benennen (etwa `bewertungsPflicht`) und Abs 4 letzter Satz nennen.
6. `StmkLGlBG/Fristen.lean`, `dreiJahre`: „Der Beginn der Verjährung steht nicht im Gesetz“. Für § 27 Abs 6 steht er dort
   (Beendigung der Belästigung). Die Aussage auf Abs 2 beschränken.
7. `StmkLGlBG/Fristen.lean`, Befund zu § 24 Abs 1: „die Verschiebung an freien Tagen fällt weg“. „Kalendertage“ sagt nur,
   wie gezählt wird, nicht, dass das Ende nicht verschoben wird. Richtig: als offen führen.

## Klasse 3: fehlende Teile, überzogene Aussagen

8. `StmkLGlBG/Fristen.lean`: Für § 27 Abs 3 in der neuen Fassung (sechs Monate, §§ 19, 20, 22; Beamte auch § 21) gibt es
   keine Funktion, ebenso wenig für Abs 5 Satz 2. Die Modultabelle nennt „§ 27 Abs 1 bis 9“. Das ist die wichtigste Änderung
   der Novelle 2026: Funktion und Grenzfälle ergänzen.
9. `OoeGlBG/Fristen.lean`: Für die dreijährige Verjährung nach § 19 Abs 2 (§§ 11 bis 13, 16) gibt es keinen Fall in `Frist`;
   `belaestigungDreiJahre` ist als § 18 beschrieben.
10. Weder gerechnet noch unter „Nicht modelliert“ genannt: Sbg § 29 Abs 1 (Entschädigung mindestens 400 Euro, 5. Teil);
    StLGBG § 32 Abs 3 (dreijährige Verjährung für Ansprüche nach § 29), § 44 Abs 1 Z 15 (Auskunft binnen zwei Monaten) und
    § 51a mit § 57b (Einkommensbericht der Gemeinden zum 7. Juni, nach Größe; vier Wochen für Klarstellungen). Die
    Einordnung dieser Abschnitte als ohne Frist und Betrag trifft nicht zu.
11. `Fragen`, `frage_sbg_kommission_antrag`: „Bis zum 1. August 2027“ ist ein Sonntag. Sagen, dass das der rechnerische Tag
    ist und die Verschiebung auf den 2. 8. offen ist (ebenso das Beispiel in `StmkLGlBG/Fristen.lean`).
12. `StmkLGlBG/Fristen.lean`, `endeNachHemmung`: Fällt das rechnerische Ende auf einen freien Tag und kommt der Antrag am
    folgenden Werktag, gibt die Funktion `some rechnerisch` (17. 7. 2027, Samstag; Antrag 19. 7.), obwohl die verschobene Frist
    noch lief. Richtig: `none` für diesen Bereich.

## Klasse 4: Unschärfen

* `StmkLGlBG/Entschaedigung.lean`, Befund: „die Zahlen sind nicht gleich“; bei § 17 und § 21 sind es beide Male sechs und drei.
* `StmkLGlBG/Fristen.lean`: „§ 40 Abs 7 (zwei Wochen): gerechnet“, es gibt keine Funktion. `Antragsart.diskriminierung`
  nennt „§ 5 bis § 8“; § 40 Abs 1 nennt §§ 5, 8, 9, 10, 11, 12 und das Gleichstellungsgebot.
* `Fragen`: „Ihre Bewerbung wurde Ihnen … zugestellt“ (gemeint: die Ablehnung). „Das Land Oberösterreich, bei dem 180
  Bedienstete arbeiten“ ist kein brauchbares Beispiel (eine Gemeinde nehmen). Zur Verordnung: „Das Gesetz knüpft“ und „muss
  die Stelle … ausschreiben“. Salzburg, COVID-19: Die Klagefrist gilt für Vertragsbedienstete und Bewerber, Beamte stellen
  einen Antrag; der letzte Satz der Antwort ist unverständlich.
* `funktionsende` (`beginn.plusJahre 6`) ist bei Amtsantritt am `beginn` der Tag nach dem letzten Amtstag; Lesart nennen.
* `OoeGlBG/Fristen.lean`, `endeAb`: prüft auch für § 24 das Datum der Fassung des § 19.
* `fristEndeCovid`: Endet die Frist rechnerisch am Sonntag, 15. 3. 2020, lief sie am 16. 3. noch (Verschiebung); das Modell
  hemmt nicht.
* `entgelt_nach_oben_offen`, `bewerbung_z2_keine_untergrenze`: entfalten nur die Definition; die Namen sagen mehr.
* `SbgGlBG/Fristen.lean`: Unter „Nicht modelliert“ stehen gerechnete Fristen; die Beispiele zu § 36 liegen vor dem 1. 9. 2024.
* Kein Modul hat einen Abschnitt `## Rechtsprechung`. Ergänzen: Titelsuche in Justiz und Landesverwaltungsgericht ohne
  Treffer, VwGH und VfGH nicht abgefragt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: `endeUnterlassenCovid` setzt § 55 am Beginn der Frist an (als Lesart genannt), zwei Beispiele. |
| 2 | Behoben: Frage und Satz zeigen den 15. November 2027; der Antragstag als Teil des Rests ist als Annahme genannt. |
| 3 | Behoben: Die Monatsbezüge begrenzen den ganzen Ersatzanspruch (Frage und Lesarten in Salzburg und Steiermark). |
| 4 | Behoben: `stellungnahmeRechtzeitig` hat die Eingabe `angemessen` (Voreinstellung offen); nach acht Wochen `nein`. |
| 5 | Behoben: `abhilfePflicht` (Abs 4 letzter Satz), `korrekturPflicht` heißt nun `bewertungPflicht` (Abs 5), Befund neu. |
| 6 | Behoben: Docstring von `dreiJahre`. |
| 7 | Behoben: Befund zu § 24 Abs 1 lässt die Verschiebung offen. |
| 8 | Behoben: `leistungFrist` (§ 27 Abs 3) und `provisorischErsatz6Monate` (Abs 5 Satz 2) mit Beispielen. |
| 9 | Behoben: Fall `diskriminierungDreiJahre` (§ 19 Abs 2). |
| 10 | Unter ‚Nicht modelliert‘ genannt (Salzburg § 29; Steiermark §§ 32 Abs 3, 44 Abs 1 Z 15, 51a). |
| 11 | Behoben in der Salzburger Frage (Sonntag, Montag offen). |
| 12 | Behoben: `endeNachHemmung` gibt `none`, wenn eine Verschiebung die Frist offen gehalten haben kann. |
| Klasse 4 | Behoben: Befund zu § 21, Hinweis zu § 40 Abs 7, Docstring `Antragsart`, Wortlaut der Fragen, die zwei Definitionssätze entfernt, ‚Nicht modelliert‘ in Salzburg, Beispieljahre, Abschnitte ‚Rechtsprechung‘. Als Annahme genannt: `funktionsende`, das Fristende am 15. März 2020, die Fassungsprüfung von `endeAb` auch für § 24. |
