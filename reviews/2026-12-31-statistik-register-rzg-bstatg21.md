# Review: RZG §§ 1, 7 und BStatG § 21 (`RZG/Stichtag.lean`, `BStatG/Klassifikation.lean`, `Fragen/StatistikRegister.lean`)

Unabhängige Prüfung gegen den bereitgestellten RIS-Wortlaut; ohne Lean-Lauf und ohne RIS-Abfrage.
Klassen: 1 = Ergebnis oder Richtigkeitsaussage falsch, 2 = Wortlaut oder Behauptung zu weit, 3 = Kleinigkeit.
Kalender (nachgerechnet): 1. 3. 2026 Sonntag, 29. 3. Sonntag, 30. 3. Montag, 24. 12. 2026 Donnerstag, 28. 12. Montag.

## Funde

1. **[1] `abaenderungMoeglich` (Klassifikation).** Text: „binnen vier Wochen nach Einbringung des Antrages gemäß Abs. 4 und allfälliger weiterer Ermittlungen“.
   Lean: 28 Tage ab Einbringung, danach `.nein`; die Ermittlungen kommen nirgends vor (auch nicht unter Lesarten). Nach der Lesart „nach Einbringung und
   nach weiteren Ermittlungen“ liefe die Frist später; das `nein` ist dann falsch. Vorschlag: Lesart benennen und nach 28 Tagen `offen`, wenn ermittelt wurde
   (Eingabe `ermittlungen`).
2. **[1] `frage_einspruch_heiligabend`.** Die Frage lautet „noch vor Weihnachten einbringen?“, die Antwort „Das ist offen“. Das Modell (und der Satz) sagt bis
   24. 12. `ja`. Zudem sagt die Frage „Die Mitteilung kam am 26. November“ (Zugang), Text und Modell rechnen ab „Zusendung“ (ob Absendung oder Zugang, lässt
   das Modul offen; bei früherer Absendung endet die Frist früher). Vorschlag: „wurde am 26. November versandt; reicht ein Antrag am 25. Dezember?“ oder „Ja, bis 24. 12.“.
3. **[2] Befunde „Ein Frist-Ende …“ und Lesart „Freier Tag“.** Behauptet: Samstag, Sonntag oder Feiertag, beide Rahmen auf denselben Werktag, „das Ende steht fest“.
   Falsch z. B. für rechnerisches Ende Samstag 22. 12. 2029 (Zusendung 24. 11. 2029): § 33 Abs 2 AVG führt auf 27. 12., Art 5 EuFrÜb auf Montag 24. 12.: offen.
   Auch der Karfreitag (z. B. rechnerisch 3. 4. 2026) gibt `offen`, fehlt aber in Befund und Lesart. Vorschlag: auf „wenn danach nicht 24. 12. oder Karfreitag“ einschränken.
4. **[2] `abaenderungMoeglich`, `abaenderung_beispiel`.** Abs 6 ist eine Höchstfrist der Behörde („spätestens jedoch nach Ablauf dieser Frist“ vorzulegen).
   AGENTS.md verlangt dort keine stille Verschiebung; `Fristende.lean` hat dafür `rechtzeitigMitOderOhneVerschiebung`. So wäre der 30. 3. `offen`, nicht `ja`.
   Vorschlag: diese Funktion verwenden oder die Verschiebung als Lesart mit Gegenlesart nennen.
5. **[2] `antragRechtzeitig`, `frage_einspruch_bis_30_maerz`.** „am Dienstag, 31. März 2026, ist der Antrag zu spät“. Nicht gesagt ist, ob `antrag` Postaufgabe oder
   Einlangen ist; nach § 33 Abs 3 AVG (Postlauf nicht eingerechnet, nicht im bereitgestellten Text) kann ein am 30. aufgegebener, am 31. eingelangter Antrag
   rechtzeitig sein. Vorschlag: Eingabe definieren und unter Lesarten/Nicht modelliert nennen.
6. **[2] `frage_zuzug_ab_91_tagen`.** „wenn ich den Hauptwohnsitz von diesem Stichtag an ununterbrochen hatte“: Der Text zählt Tage, „welche den Stichtag einschließen“,
   also auch davor. Außerdem sagt Abs 3 „nur dann … zu berücksichtigen, wenn“ (notwendige Bedingung; `zuzugAusAuslandZaehlt`-Docstring lässt „nur dann“ weg), und
   § 5 Abs 4 kann von der Zählung ausschließen. Vorschlag: „durchgehend über den Stichtag hinweg“; `ja` als „die Schranke des Abs 3 steht nicht entgegen“ beschreiben.
7. **[2] Kopf `Stichtag.lean`, Lesart „Stichtage“.** „Die Zählung 2021 ist in der geltenden Fassung genannt“: § 1 nennt nur 2011 (und 2016 für die Zwischenzählung);
   2021 kommt nur als Inkrafttretensdatum und in Zitaten von BGBl. und ABl. vor. Vorschlag: Satz streichen, 2021 ist ebenfalls Lesart der „Wende“.
8. **[2] `stichtag_2021_und_nicht_2026`, `stichtagFuer`.** „2026 ist kein Stichtag“ / „`none`“: § 1 Abs 2 erlaubt eine Zwischenzählung per Verordnung fünf Jahre nach
   der Zählung, also zum 31. 10. 2026. Vorschlag: „kein Stichtag nach Abs 1; Zwischenzählung nach Abs 2 nicht geprüft“.
9. **[2] Nicht modelliert, § 6.** „Die Fristen des § 6 Abs 4 … und des § 6 Abs 5 … gelten für die Bundesanstalt“. Abs 5: die Übermittlung „hat innerhalb eines Monats
   nach Verlangen durch die Bundesanstalt zu erfolgen“, das bindet die Dateninhaber; in Abs 4 auch das Melderegister. Vorschlag: „gelten für Bundesanstalt und Dateninhaber“.
10. **[3] Sätze versus Prosa (`Stichtag.lean`).** `zuzug_ja_erst_ab_91` beweist nur `ja → 91 ≤ t`, nicht „beide Seiten“; `fruehere_gemeinde_ja_bis_179` sagt auch
    „`nein` ab 181“ ohne allgemeinen Satz; der Befund „91 Tage und mehr … `ja`“ hat nur Beispiele. Zur Unabhängigkeit der drei Bedingungen (Abs 4) gibt es nur den
    Satz zur Lücke, für `nach < 90` nicht einmal ein Beispiel. Vorschlag: Sätze ergänzen oder Docstrings kürzen.
11. **[3] `frühereGemeindeZurechnen`.** Verlegung vor und Rückverlegung nach dem Stichtag sind weder Eingabe noch ausdrücklich „prüft der Aufrufer“ (ohne Rückverlegung
    wäre `ja` falsch). Vorschlag: Satz wie bei Abs 3.
12. **[3] Geltungsbeginn (`Klassifikation.lean`).** „geben die Funktionen `offen`“: `einspruchsfristEnde` gibt `none`. `ungeklaert` erfasst auch 1. 1. bis 22. 2. 2020,
    wo die genannte Hemmung nicht berührt ist; der Docstring-Satz dazu ist unverständlich. `abaenderungMoeglich` gibt für `tag` vor der Einbringung `ja`.
13. **[3] Fragen.** „Bis wann“ und „Ab wann“ sind keine Ja/Nein-Fragen, die Antworten beginnen trotzdem mit „Ja“. Vorschlag: als Ja/Nein-Frage stellen.

## Geprüft und richtig

Schwellen 89/90/91 und 179/180/181 samt Richtung (Abs 2 „nicht mindestens über 180“), 90 bei Abs 4 eingeschlossen, Lücke „weniger als 90“, Zuordnung samt Gleichstand;
die offene Behandlung von genau 90/180 ist als Lesart ausgewiesen. Die „…“-Zitate zu §§ 1 und 7 sowie § 21 Abs 3, 4, 6, 7 stimmen mit dem Wortlaut überein.
29. 3. auf 30. 3. 2026 und 24. 12. auf offen (24. bis 28. 12.) rechnen richtig nach; `wirksamOhneAntrag` passt zu „mit Ablauf der Frist“.
Nicht geprüft: Dokumentnummern, Fassungsvergleiche, Rechtsprechungsangaben, ob alles übersetzt und bewiesen wird.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Abs 6 „und allfälliger weiterer Ermittlungen“) | Behoben: `abaenderungMoeglich` gibt nach dem rechnerischen Ende `offen`, nicht `nein`; Lesart im Kopf; Beispielsatz angepasst. |
| 2 (Heiligabend-Frage) | Behoben: Frage fragt nach „versandt“, Antwort „Ja, bis 24. 12.“, „offen“ nur nach dem 24. 12. |
| 3 (Befund „Ende steht fest“) | Behoben: Befund auf „liefern beide Rahmen denselben Tag“ eingeschränkt; Karfreitag-Fall dem Fristende-Modul überlassen. |
| 4 (Behördenfrist in Abs 6 still verschoben) | Teilweise: Frist beider Rahmen als Lesart im Kopf benannt; `rechtzeitigMitOderOhneVerschiebung` nicht übernommen (offene Lesart statt Festlegung). |
| 5 (Postaufgabe / Einlangen) | Als offene Lesart im Kopf benannt; die Postlauf-Regel des AVG nicht angewendet (nicht aus dem Gesetzestext gelesen). |
| 6 (Zuzug „von diesem Stichtag an“, „nur dann“, § 5 Abs 4) | Behoben: Frage neu gefasst; „nur dann“ im Docstring; § 5 Abs 4 unter „Nicht modelliert“. |
| 7 (Zählung 2021 „in der Fassung genannt“) | Behoben: Kopf sagt, dass der Text 2021 nicht nennt, die Zählung ist Lesart. |
| 8 (2026 „kein Stichtag“) | Behoben: Satz nennt die Zwischenzählung nach § 1 Abs 2 als Vorbehalt. |
| 9 (§ 6 Abs 4 und 5 nur für die Bundesanstalt) | Behoben: Kopf nennt die Dateninhaber. |
| Klasse 3 (Docstrings zu weit, Abs 2 Aufrufer, Geltungsbeginn) | Teilweise: die auffälligsten Sätze korrigiert; „Bis wann“-Fragen bleiben mit „Ja, bis …“ beantwortet (Vorgabe: Antwort beginnt mit Ja, Nein oder Das ist offen). |
