# Review K-DRG 1994: Urlaub, Pflegefreistellung, Sabbatical (1. 1. 2027)

Gegenstand: `AustrianLawLean/KtnDRG/Urlaub.lean`, `AustrianLawLean/KtnDRG/Verbrauch.lean`,
`AustrianLawLean/KtnDRG/Pflegefreistellung.lean`, `AustrianLawLean/KtnDRG/Sabbatical.lean`,
`AustrianLawLean/Fragen/KtnLandesdienstUrlaub.lean` und das Prüfblatt des Pakets. Maßstab ist die Gesamtfassung am
1. Jänner 2027 samt Anhang, für Fassungsangaben die gespeicherten früheren Fassungen. Die Fragen und Grenzfälle wurden
vor dem Lesen des Modells (Module und Diff) allein aus dem Gesetzestext und den Fragetexten der Sätze beantwortet. Kein
Build. Eine Abfrage beim RIS (Rechtssätze des VwGH zu § 74 K-DRG 1994, über die Schleuse): 0 Treffer, wie im Prüfblatt.

Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Aussage, 3 fehlende Ausnahme oder Ungenauigkeit, 4 Prosa.

## Vorab aus dem Text beantwortet

* 28 Jahre Dienstalter voll am 30. 9.: 264 Stunden schon in diesem Jahr; am 1. 10.: 224 (außer Dienstklasse VIII oder IX),
  jeweils ohne § 77, § 70 Abs 2, 3 und § 71.
* Urlaub 2026: mit Hinwirken und ohne Hinderung weg mit Ablauf des 31. 12. 2027; mit Hinderung mit Ablauf des 31. 12. 2028;
  Elternkarenz schiebt hinaus; ohne Hinwirken kein Verfall.
* Krank im Urlaub: 3 Tage keine Gutschrift; 4 Tage Gutschrift der Dienstplanstunden, wenn Mitteilung, Zeugnis und die
  übrigen Voraussetzungen vorliegen.
* Kind geboren 10. 3. 2015: 9. 3. 2027 Begleitung (lit c) und Alter für Abs 2a ja; 10. 3. 2027 lit c nein, Abs 2a nach dem
  Wortlaut ‚nicht überschritten‘ eher schon nein (vertretbar offen); 10. 3. 2028 beides nein.
* Sabbatical, Rahmenzeit ab 1. 1. 2027: Antrag spätestens 1. 10. 2026 (Donnerstag; strenge Zählung 30. 9.). Ab
  28. 2. 2027: 28. 11. 2026 (Samstag) oder, als Lesart zum Monatsende, 30. 11.
* Fünfjährige Rahmenzeit ab 1. 1. 2027: Freistellung frühestens ab 1. 1. 2029, **außer** nach der Übergangsbestimmung zur
  Korridorpension (siehe F1).

## Was übereinstimmt

* **§ 70 Abs 1 bis 5, § 77:** Stufen, Stichtag 30. September (eingeschlossen), Zwölftel und Verkürzung mit Aufrundung,
  Stunden der Erhöhung und Schwellen 40, 50, 60.
* **§ 74:** beide Verfallstermine, Karenz und § 74 Abs 2.
* **§ 76 Abs 1 bis 3:** Dreitagesgrenze, Obliegenheiten, Auslandsfall mit Krankenanstalt, Vorrang der Ausschlüsse.
* **§ 80:** nahe Angehörige, lit c am zwölften Geburtstag, Abs 2, 3 und 6.
* **§ 82 Abs 1, 3 und 6, § 147a Abs 1:** im Grundfall.
* **Fassungen:** Die Angaben zu §§ 70, 76, 80 und 147a decken sich mit den gespeicherten Fassungen.
* **Prüfblatt:** §§ 69, 75 und 81 nachgelesen; ‚keine Wirkung‘ bzw. ‚keine Zahl‘ trifft zu.

## Klasse 1: falsches Ergebnis

### F1. Übergangsbestimmung zu § 82 bei Korridorpension fehlt
Anhang, Artikel zu LGBl. Nr. 87/2025, Abs 5: „§ 82 des Kärntner Dienstrechtsgesetzes 1994 ist auf Beamte, die durch
schriftliche Erklärung nach § 15b aus dem Dienststand ausscheiden und vor dem 31. März 1966 geboren sind, mit der Maßgabe
anzuwenden, dass die Rahmenzeit ein Jahr und die Dienstfreistellung sechs Monate betragen.“ Die Freistellung darf nach
sechs Monaten Dienstleistungszeit angetreten werden; für vor dem 1. September 1965 Geborene genügt der Antrag einen Monat
vor Beginn der Rahmenzeit.

Gegenbeispiel: Beamtin, geboren am 1. 5. 1965, Erklärung nach § 15b, Antrag am 1. 11. 2026, Rahmenzeit ein Jahr ab
1. 2. 2027, Freistellung sechs Monate ab 1. 8. 2027. `Sabbatical.voraussetzungen` gibt `some .nein` (Rahmenzeit unter zwei
Jahren, Wartezeit ein Jahr, `antragRechtzeitig` verlangt drei Monate). Umgekehrt gibt es für dieselbe Person bei fünf Jahren
`some .ja`. `Antrag` hat weder Geburtstag noch Ausscheiden nach § 15b, die Bestimmung steht weder unter ‚Nicht modelliert‘
noch in den Fragen. Das Prüfblatt führt ‚§ 15b Übergang (nicht berührt)‘; das ist falsch. Auch
`frage_ktnlandesdiensturlaub_sabbatical` gilt für diesen Personenkreis nicht.

## Klasse 2: falsche oder überzogene Aussage

### F2. `antragRechtzeitig`: `offen`, wo die Frist sicher versäumt ist
Für die Rahmenzeit ab 1. 1. 2027 ist der 1. 10. 2026 ein Donnerstag. Keine Lesart zu Wochenenden oder Feiertagen kann das
Ende auf den 2. bis 6. Oktober schieben; ein Antrag am 6. 10. liegt keine drei Monate vor dem Beginn. Das Modell sagt
`.offen` (Beispiele mit 2. 10. und 6. 10.). Die fünf Tage sind von Hand gewählt (AGENTS.md, ‚Fristen nie von Hand
rechnen‘). Vorschlag: `offen` nur, wenn der errechnete Tag ein Samstag, Sonntag oder Feiertag ist, und nur bis zum nächsten
Werktag, über die Bausteine aus `Grundlagen`; die Monatsende-Lesart entsprechend begrenzen (heute für den 28. 2. 2027 auch
1. bis 3. Dezember `offen`).

### F3. `ersatzStunden`: verfallener Urlaub wird abgegolten
§ 170a Abs 3 bemisst nur Jahre, „aus dem ein noch nicht verbrauchter und nicht verfallener Anspruch auf Erholungsurlaub
vorhanden ist“. Die Funktion kennt weder Verfall noch das Vorhandensein eines Anspruchs, trägt aber `@key …/p170a/abs3`.
Gegenbeispiel: `ersatzStunden ⟨2027,1,1⟩ 40 365 365 0 0 = some 160` auch für das Jahr 2020, dessen Urlaub nach Hinwirken
verfallen ist. Vorschlag: Eingabe (oder `verfallen`) ergänzen oder die Voraussetzung im Doc-Kommentar und Kopf nennen.

### F4. Sätze, deren Name oder Befund mehr sagt als der Beweis
* `ersatzStunden_hoechstens`: Die entscheidende Schranke `4 * w * d / j ≤ 4 * w` ist Hypothese `hr`, obwohl die Funktion
  `d ≤ j` schon erzwingt. Der Befund ‚höchstens vier Wochendienstzeiten‘ ist so nicht bewiesen.
* `verfall_fruehestens`: beweist nur `j + 1 ≤ e.jahr`, nicht den 31. Dezember, und trägt die überflüssige Hypothese `hp`.
* `verbrauchsgrenze_nie_mehr`: zeigt nur Gleichheit bei `m = 12`, kein ‚nie mehr‘ für `m < 12`.

## Klasse 3: fehlende Ausnahme oder Ungenauigkeit

* **F5. `anspruchLitC`** gibt `some true` ohne Erkrankung des Kindes („seines erkrankten Kindes“) und ohne die
  nachweisliche Verhinderung an der Dienstleistung (Abs 1 Einleitung). Auch `anspruchLitA` und `anspruchLitB` führen den
  Nachweis nicht als Eingabe, obwohl der Kopf ihn unter den Wertungen nennt.
* **F6. § 76 Abs 5** nennt nur „Die Abs. 1 und 2“ und nur die Pflege nach § 80 Abs 1 lit a, Abs 2a und 6. Der Doc-Kommentar
  von `gutschrift` sagt ‚rechnen ebenso‘; die Funktion verlangt aber auch Abs 3 (`erwerbUrsaechlich`) und hat keine Eingabe
  für die Art der Pflege. `@key …/abs5` deckt das nicht.
* **F7. § 72 Abs 1 / § 73 Abs 2:** Die Ausnahme gilt nur „im ersten Kalenderjahr“, die Grenze des § 73 Abs 2 in den ersten
  zwölf Monaten, also oft auch im zweiten. `verbrauchsgrenze … ausVertragsdienst` und der Doc-Kommentar (‚im ersten Jahr‘)
  sagen nicht, dass `true` im zweiten Kalenderjahr falsch ist.
* **F8. § 73 Abs 2 zweiter Satz** (keine Rückerstattung im Jahr des Endes) ist weder modelliert noch als
  `@nicht-modelliert` geführt, der Tag deckt aber den ganzen Absatz.
* **F9. `ersatzStunden`, Abs 2 Z 1:** Dass die trotz Hinwirkens nicht verbrauchten Stunden von den vier Wochen (und nicht
  zuerst vom darüber liegenden Urlaub, etwa 224 gegen 160 Stunden) abgezogen werden, ist eine Lesart, die der Kopf nicht
  nennt.

## Klasse 4: Prosa

* `Verbrauch.lean`, ‚Spannungen‘: Das Zitat „Die Urlaubsersatzleistung gebührt nicht … 2. wenn …“ findet
  `python3 tools/zitate.py` nicht im RIS-Text (1 Zitat nicht gefunden).
* `Verbrauch.lean`, Kopf: ‚Nach Art. Abs 12 einer Übergangsbestimmung‘ ist verstümmelt (Artikel bzw. LGBl. nennen).
* `Urlaub.lean`: § 71 Abs 1 Z 2 lit a nimmt die Dienstfreistellung nach dem Landes-Personalvertretungsgesetz aus; der
  Doc-Kommentar von `geaendert` nennt die Ausnahme nicht.
* `Urlaub.lean`: Der Doc-Kommentar von `zuschlag_hoechstens` ist verdreht und behauptet die 312 Stunden, die erst
  `gesamt_hoechstens` beweist.
* `Sabbatical.lean`: `gaenzlicheFreistellung` deckt § 82 Abs 6 Z 2 samt Außerdienststellung; das steht nirgends.
* Die `example … : X = X := rfl` zu `klasse_immer_hoeher` und `verbrauchsgrenze_nie_mehr` prüfen nichts.
* `Fragen`: Bei der Verfallsfrage fehlt die Hinausschiebung durch Elternkarenz; bei der 28-Jahre-Frage gelten die 224
  Stunden vor § 77 und vor Aliquotierung.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| F1 | `Sabbatical.Antrag` hat `geburt` und `korridorpension`; `uebergangKorridor`, `zeitraumPasstKorridor`, `fristMonate` bilden die Übergangsbestimmung ab; Anträge dieses Personenkreises vor dem 1. Jänner 2026 sind `none`. Beispiele beiderseits beider Geburtsgrenzen; Frage um den Vorbehalt ergänzt. |
| F2 | `antragRechtzeitig` rechnet den letzten Tag und gibt `offen` nur bis zum nächsten Werktag (`fristendeAvg33`) oder im Zielmonat bei Rahmenbeginn am Monatsletzten. |
| F3 | `ersatzStunden` hat die Eingabe `jahrVerfallen`. |
| F4 | `ersatzStunden_hoechstens` ohne die Schranke als Hypothese; `verfall_ohne_karenz` nennt den Tag; `verbrauchsgrenze_nie_mehr` gilt für jede Monatszahl. |
| F5 | `anspruchLitA`, `anspruchLitB`, `anspruchLitC` haben `verhindert`, `anspruchLitC` dazu `erkrankt`. |
| F6 | `Krankheit.pflegeAngehoeriger`: bei Pflege gilt Abs 3 nicht. |
| F7 | Parameter heißt `erstesKalenderjahrNachVertragsdienst`, Doc-Kommentar sagt es. |
| F8 | `@nicht-modelliert` für § 73 Abs 2 Satz 2. |
| F9 | Lesart im Kopf von `Verbrauch.lean`. |
| Klasse 4 | Zitat geteilt, Übergangsbestimmung genannt, Doc-Kommentare berichtigt, leere Beispiele ersetzt, Fragen ergänzt. |
