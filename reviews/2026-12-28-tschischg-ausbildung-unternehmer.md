# Review: Tiroler Schischulgesetz 1995, Lehrgänge, Kommissionen, Anerkennung, Gebiete, 28. 12. 2026

Geprüft: `TSchischG/Lehrgaenge.lean`, `TSchischG/Kommission.lean`, `TSchischG/Anerkennung.lean`, `TSchischG/Gebiete.lean`, `Fragen/SchischuleAusbildung.lean`. Die Antworten auf die Fragen und die Grenztage wurden zuerst allein aus dem Gesetzestext bestimmt und dann mit dem Modell verglichen. Kein Mensch hat die rechtliche Richtigkeit geprüft. Die Gegenbeispiele sind am Code abgelesen, nicht eigens in Lean ausgewertet.

Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Aussage, 3 kleiner Fehler, 4 Prosa.

## Funde

### F1 (Klasse 1): Späte Zustimmung macht aus „dürfen“ ein „nein“

`Gebiete.lehrkraefteErlaubt`, Zweig `.zustimmung am`: `if am ≤ tag then .ja else .nein`. Gegenbeispiel: vollständige Anzeige am 2. 3. 2026, Zustimmung am 2. 5. 2026, Frage zum 15. 4. 2026. Modell: `nein`. § 6 Abs 1c: Die vier Wochen sind ohne Entscheidung abgelaufen, die Lehrkräfte dürfen verwendet werden.

Abhilfe: Für `tag < am` wie bei `.keine` rechnen, ab `am` `ja`. Dazu ein Satz und Beispiel mit später Zustimmung.

### F2 (Klasse 1): Späte Untersagung macht alle Tage offen

`Gebiete.lehrkraefteErlaubt`, Zweig `.untersagung am`, und `Gebiete.neuerNameZulaessig`, Zweig `some am`: Liegt `am` nach dem frühesten Fristende, ist das Ergebnis für jeden `tag` `offen`. Gegenbeispiele (Anzeige 2. 3. 2026, Untersagung 1. 6. 2026): am 10. 3. (Frist läuft) müsste `nein` herauskommen, am 15. 4. (Frist abgelaufen, nichts entschieden) `ja`. Offen ist nach der eigenen Lesart im Kopf nur, was ab der späten Untersagung gilt. In `lehrkraefteErlaubt` sind zudem beide Äste `.offen else .offen` gleich.

Abhilfe: Für `tag < am` wie ohne Entscheidung rechnen; erst ab `am` `offen` (bei `am` nach dem frühesten Ende) oder `nein`. Beide Funktionen.

### F3 (Klasse 1): § 23 Abs 4 entscheidet die offene Lesart, die § 34 offen lässt

`Lehrgaenge.erfuellt (.schifuehrer .alpin)` gibt mit nur `diplomSnowboard` `ja`. `Kommission.pruefungenPassen` gibt für dieselben Wörter „die Diplomschilehrerprüfung“ ohne Bereich `offen`. Gegen `ja` spricht: § 23 Abs 4 nennt Snowboard gesondert; § 36 Abs 3 erlaubt nach der Snowboard-Prüfung nur den Titel „Diplomsnowboardlehrer“; § 9 Abs 1 unterscheidet Diplomschilehrer und Diplomsnowboardlehrer. Dafür spricht § 22 Abs 1 (auch im Bereich Snowboard eine Diplomschilehrerprüfung) und § 1 Abs 3 (Snowboardfahren ist Schilaufen). Das ist eine offene Lesart, sie darf nicht im Code entschieden werden.

Abhilfe: nur `diplomSnowboard` ergibt `offen` (wie in `pruefungenPassen`), Beispiel in `lehrgang_beispiele` und Punkt unter „Nicht modelliert“ anpassen; § 1 Abs 3 und § 36 Abs 3 als Gründe beider Seiten nennen, auch beim Befund in `Kommission.lean`.

### F4 (Klasse 1): Vierwochenfrist im Frühjahr 2020 ohne COVID-Regel

`Gebiete.fristende` rechnet auch für Anzeigen ab 2012, die in das Frühjahr 2020 fallen, glatt vier Wochen. § 2 Abs 1 Z 2 Verwaltungsrechtliches COVID-19-Begleitgesetz (`NOR40222503`): Die Zeit vom 22. 3. bis 30. 4. 2020 wird in Entscheidungsfristen nicht eingerechnet, die Frist verlängert sich um sechs Wochen, eine kürzere nur im Ausmaß ihrer selbst. Beispiel: Anzeige am 10. 3. 2020, Frage zum 8. 4. 2020: Modell `ja`. Die Frist der Behörde nach § 6 Abs 1c und 4 dürfte eine solche Entscheidungsfrist sein (Rechtsprechung dazu nicht gesucht).

Abhilfe: Fristen, die den Zeitraum berühren, `offen` und unter „Nicht modelliert“ mit Fundstelle nennen, mit Beispiel; oder die Verlängerung rechnen.

### F5 (Klasse 1): `recht` gibt vor Inkrafttreten des Gesetzes `ja`

`Gebiete.recht .unterricht none ⟨1990, 1, 1⟩ = .ja`. Die ältere Fassung des § 7 gilt erst ab 3. 2. 1995.

Abhilfe: vor dem 3. 2. 1995 `offen`, Grenzbeispiel 2. 2. und 3. 2. 1995.

### F6 (Klasse 2): Fassungsdaten in zwei Modulköpfen falsch

`Gebiete.lean` nennt „Fassungen ab 1. Jänner 2012 (`LTI40029386`, `LTI40035713`)“; die beiden gelten ab 1. 10. 2010 und ab 1. 1. 2014. Die von 2019 bis 2. 1. 2026 geltende Fassung `LTI40041910` fehlt (in Abs 1c und 4 im Review verglichen: gleich). `Kommission.lean` nennt „Fassungen vom 1. Jänner 2012 (`LTI40029412`)“; sie gilt ab 1. 10. 2010. Der Satz „Vor dem 1. Jänner 2012 ist der Text nicht gelesen“ erklärt die Grenze, nicht den Fassungsbeginn.

Abhilfe: „zum Stichtag 1. 1. 2012 gelesen, gilt ab 1. 10. 2010“ schreiben, `LTI40041910` nennen.

### F7 (Klasse 2): Kinderbetreuungspersonen ohne die Grenze des § 10

Docstring zu `Gebiete.kinderbetreuung_unterricht` („dürfen unterrichten“) und der Befund sagen nicht, dass § 10 Abs 1 nur Kinder bis zum 7. Lebensjahr, Grundfertigkeiten, Pisten und Loipen erlaubt. `darfHeranziehen` gibt für `.unterricht` unbedingt `ja`; die Verweisung auf § 10 soll laut Docstring ein anderes Modul prüfen, im Review wurde dort nur § 10 Abs 2 gefunden. Außerdem ist die Befundüberschrift („Kinderbetreuungspersonen unterrichten dürfen, für die Anlagen nicht ausdrücklich“) kein verständlicher Satz.

Abhilfe: § 10 Abs 1 in Befund und Docstrings (auch in der Frage `betreuer_auf_tour`) nennen oder als Eingabe führen; Überschrift neu fassen.

### F8 (Klasse 3): `@key` deckt mehr als modelliert

`lehrkraefteErlaubt` trägt `p6/abs1c/satz2-8`. Der Auflagenbescheid und die Bestätigung sind nicht modelliert; `Entscheidung` kennt keinen Auflagenbescheid innerhalb der Frist.

Abhilfe: Tags auf die gerechneten Sätze einschränken, Rest `@nicht-modelliert`.

### F9 (Klasse 3): „erfolgreich abgelegt“ fehlt bei der Anerkennung

`Anerkennung.anerkennung` hat für § 37 Abs 4 und 5 keine Eingabe, ob die Prüfung bestanden ist. `altePruefungGilt` hat sie. Zweitens kann die Verordnung nach Abs 1 und 3 auch teilweise ersetzen („inwieweit“); `durchVerordnung` sagt das nicht.

Abhilfe: Eingabe `bestanden` oder ausgewiesene Annahme; Docstring von `durchVerordnung`: „im Umfang der Verordnung“.

### F10 (Klasse 3): Identität als Modell

`Kommission.widerrufPflicht w = w` ist kein Modell.

Abhilfe: streichen und als `@nicht-modelliert` führen, oder Voraussetzung und Rechtsfolge im Ergebnistyp abbilden.

### F11 (Klasse 4): `darfHeranziehen` ohne Stichtag

Bis 30. 9. 2010 durften nach § 7 Abs 2 alte Fassung Kinderbetreuungspersonen für alle Leistungen, auch auf Schitouren, herangezogen werden. Der Kopf erwähnt nur `recht`.

Abhilfe: im Abschnitt „Geltungsbeginn“ sagen, dass `darfHeranziehen` nur die geltende Fassung abbildet.

## Ohne Fund

* Grenztage: § 6 Abs 1c (30./31. 3. 2026; 4. bis 8. 4. 2026), §§ 21/23/33 (30. 9./1. 10. 2010), § 38 lit e (15./16. 11. 2024), § 34 (31. 12. 2011/1. 1. 2012) stimmen mit der eigenen Rechnung.
* Die Fragen zu §§ 17, 21, 34, 37 und 7 sind richtig beantwortet. § 34: sechs Monate für alle Prüfer nach lit a bis d; alpiner Schiführer mit nur Snowboard-Prüfungen `offen`.
* Prüfblatt, als ‚ohne Wirkung‘ nachgelesen: §§ 1 bis 3 (§ 1 Abs 3 ist für F3 erheblich), § 40, § 57.
* Rechtsprechung (nur Rechtssätze): § 34 beim VwGH wiederholt, 0 Treffer; § 23 beim LVwG neu abgefragt, 0 Treffer.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | `Gebiete.lehrkraefteErlaubt`: eine Zustimmung wirkt ab ihrem Tag; davor wie ohne Entscheidung (`ohneEntscheidung`), Beispiel in `frist_beispiele`. |
| F2 | `Gebiete.mitUntersagung`: vor dem Tag der Untersagung wie ohne Entscheidung, auch für `neuerNameZulaessig`; Beispiele. |
| F3 | `Lehrgaenge.erfuellt` (alpiner Schiführerlehrgang): mit nur dem Snowboard-Diplom `offen`, beide Seiten im Kopf genannt. |
| F4 | `Gebiete.covidBeruehrt`: Fristen, die den Zeitraum 22. März bis 30. April 2020 berühren, sind `offen` (Lesart). |
| F5 | `Gebiete.recht` antwortet vor dem 3. Februar 1995 mit `offen`, beidseitige Beispiele. |
| F6 | Angaben zu den gelesenen Fassungen in `Gebiete` und `Kommission` als „gelesen zum“ formuliert, `LTI40041910` ergänzt. |
| F7 | Beschränkung nach § 10 Abs 1 in Befund, Docstrings und Frage genannt; Überschrift neu. |
| F8 | `@key` auf Sätze 2 bis 4, 6 und 7 eingeschränkt; Sätze 5 und 8 als nicht modelliert. |
| F9 | Erfolgreiche Ablegung als Annahme genannt; `durchVerordnung` „soweit die Verordnung es bestimmt“. |
| F10 | `widerrufPflicht` entfernt, Stelle als nicht modelliert. |
| F11 | Satz im Abschnitt „Geltungsbeginn“ von `Gebiete`. |
