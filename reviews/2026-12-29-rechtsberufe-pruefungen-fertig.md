# Review: Rechtsanwalts- und Notariatsprüfung, Anrechnung (RAPG, NPG, ABAG), 29. 12. 2026

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Zuerst wurden nur Gesetzestext, Fragen und Signaturen
gelesen und eigene Antworten notiert, dann das Modell. Geprüft: `RAPG/Pruefung.lean`, `NotPG/Pruefung.lean`, `ABAG/Anrechnung.lean`,
`Faelle/Berufspruefung.lean`, `Fragen/Rechtsanwaltspruefung.lean`, `Fragen/Berufspruefungen.lean`. Nichts gebaut, nur gelesen.
Klasse 1 = falsches Ergebnis oder falsche Behauptung, 2 = fehlende Bedingung oder unbelegte Behauptung, 3 = Formulierung.

## Klasse 1

### 1.1 Zweijahresfrist, Bescheid und Sperre gelten im Modell auch für alte Zulassungsanträge

`RAPG.Pruefung.muendlichNachVerhinderung`, `bescheidNoetig`, `antrittNachSperre`, `Antritt.nichtAbgeschlossen` (und damit
`nicht_abgeschlossen_zaehlt_nicht`); `NotPG.Pruefung.muendlichNachVerhinderung`, `antrittNachSperre`.

§ 10 Abs 3 und 4 gelten nach § 29 Abs 4 RAPG bzw. § 29 Abs 2 NPG nur für Anträge auf Zulassung nach dem 31. 7. 2026. Die früheren
Fassungen (`NOR12033863`, `NOR12034193`) kennen weder die Zweijahresfrist noch die Sperre. Diese Funktionen haben keinen Antragstag.
Gegenbeispiel: Antrag 2023, letzte schriftliche Prüfung 2. 4. 2024, mündliche 4. 5. 2026: `muendlichNachVerhinderung` sagt `.nein` (schriftliche
neu abzulegen), das damalige Recht ordnet das nicht an. Der Kopf beider Module sagt, für diese Fälle komme `nichtGeregelt`; das stimmt nur
für `nichtWahrgenommen` und `abbruch`. Behebung: Antragstag als Eingabe (Ausgang „nicht geregelt“) oder die Grenze in Docstring und Kopf nennen.

### 1.2 § 2 Abs 1 RAPG: Siebenmonatsregel hängt am Tag des Prüfungsantrags

`RAPG.Pruefung.gerichtMindestMonate` (Zweig `Datum.lt pruefungsantrag ⟨2025, 7, 1⟩ → some 7`), `ohne_praxisantrag`.

Die Übergangsregeln (§ 29 Abs 3, Art VII BGBl. I Nr. 39/2016) knüpfen nur an den Antrag auf Gerichtspraxis. Keine knüpft an den Antrag auf
Zulassung zur Prüfung. § 2 Abs 1 regelt, wann die Prüfung abgelegt werden kann; seit 1. 7. 2025 sind das fünf Monate. Wegen § 6 Abs 2 kann der
Antrag bis sechs Monate früher gestellt werden. Gegenbeispiel: Prüfungsantrag 15. 6. 2025, Prüfung im Herbst 2025, kein Antrag auf
Gerichtspraxis mit erfüllten Voraussetzungen: das Modell verlangt sieben Monate, der Wortlaut fünf. Behebung: auf den Tag der Ablegung
abstellen, oder für Prüfungsanträge vor dem 1. 7. 2025 `none` bzw. eine ausgewiesene Lesart.

## Klasse 2

### 2.1 ABAG: „Nicht modelliert“ ist unvollständig

`ABAG/Anrechnung.lean`, Kopf. Weder modelliert noch genannt:

* § 13 Abs 1 Satz 1 (Befreiung bei der Richteramtsprüfung) und Abs 2 (einheitliche Prüfung statt Teilprüfungen, sinngemäß § 11 Abs 1 und 2,
  § 14 Abs 2). Modelliert ist nur Abs 1 Satz 2, die Modultabelle nennt aber „§ 13“.
* § 7 Abs 2 Satz 1 bis 3 (geheime Beratung, Stimmenmehrheit, Stichentscheid des Vorsitzes). Die Liste nennt nur „Satz 4 und 5“.
* § 7 Abs 1 Satz 1, 3 und 4 (Aufteilung, mündliche Gesamtprüfung, Einzelprüfer).
* § 6 Abs 3 (Senat: drei Universitätsprofessoren, ein Richter als Vorsitz) und § 6 Abs 1 Satz 2; § 5 Abs 1 Satz 1 und 3.

### 2.2 Frage zu den zehn Prozent: falsche Ergänzungsprüfung möglich

`Fragen.Berufspruefungen.frage_zehn_prozent`. „Die Gebühren der Ergänzungsprüfung“ folgt direkt auf die Frage zur Anrechnung. § 8 Abs 3 ABAG
gilt aber nur für die Gebühren nach §§ 2, 3 Abs 3 und 5 Abs 1 (ausländische Ausbildung). Für die Ergänzungsprüfung nach § 10 gelten nach
§ 14 Abs 2 die Gebühren der Berufsprüfung (§ 28 RAPG bzw. NPG, Verordnung ohne diese Indexregel). Die Frage muss „nach einem ausländischen
Studium“ sagen. „Nach der Verlautbarung“ meint die Verlautbarung der Indexveränderung durch die Statistik Austria, nicht die der Verordnung.

### 2.3 § 6 Abs 2: vorwärts statt rückwärts gerechnet

`RAPG.Pruefung.antragFruehGenug`, ebenso `NotPG.Pruefung.antragFruehGenug`. „Frühestens sechs Monate vor Erfüllung“ rechnet von der Erfüllung
zurück; das Modell rechnet `plusMonate antrag 6` mit Klemmung am Monatsende. Gegenbeispiel: Erfüllung 31. 8. 2027, Antrag 28. 2. 2027. Sechs
Monate vor dem 31. 8. ist der 28. 2.; das Modell sagt „zu früh“ (28. 8. < 31. 8.). Der Kopf nennt die Vorwärtsrechnung als Lesart, die
Gegenlesart und das offene Ergebnis fehlen.

### 2.4 ABAG: Übergangsregel zu §§ 6 und 7 fehlt im Geltungsbeginn

Kopf: „§§ 5 bis 7, 10 und 14 gelten in dieser Fassung seit 1. Jänner 2008“. Für den ersten Abschnitt gilt Art XVII § 7 BGBl. I Nr. 111/2007
(Antrag nach dem 31. 8. 2009); das RIS vermerkt das auch bei §§ 6 und 7 (`NOR40094933`, `NOR40094934`).

## Klasse 3

* `NotPG.Pruefung.ergebnis`: „wortgleich mit § 23 RAPG (‚überdies‘ …)“ widerspricht sich; „überdies“ steht nur im NPG.
* `RAPG/Pruefung.lean`, Geltungsbeginn: „**§§ 10 (BGBl. I Nr. 63/2026).**“ soll „§ 10 Abs 3 und 4“ heißen.
* `RAPG/Pruefung.lean`, „Nicht modelliert“: § 16 Abs 1 fehlt.
* `ABAG.Anrechnung.befreiteZiffern`: Bei Wiederholung zählt der erstmalige Antrag (Art XVII § 18 letzter Satz); der Parameter sagt das nicht.
* `Faelle/Berufspruefung.lean`: Titel „und zurück“, ein Rückweg kommt nicht vor; „§§ 2, 24, 25 NPG, §§ 10, 14 ABAG“, aber §§ 24, 25 NPG und
  § 14 ABAG werden nicht verwendet. Beim Antrag auf Gerichtspraxis fehlt in der Prosa die Annahme „mit allen Voraussetzungen“.

## Ohne Befund

Die übrigen Antworten der Fragen stimmen mit den eigenen überein. Geprüft wurden auch: Fristen der §§ 9, 18, 19, 25 samt Grenztagen, § 18 und
§ 24 NPG, §§ 7 und 8 ABAG (Grenzen, Rundung, Monatserster). Die Angaben zu früheren Fassungen (§ 2 RAPG fünf und sieben Monate, §§ 9, 18, 19,
25 RAPG, §§ 2, 18, 19 NPG) stimmen mit den gelesenen Dokumenten. Eine Abfrage wurde wiederholt (`judikatur "RAPG"`): 13 Treffer Justiz wie
angegeben; RS0071781, RS0071970 und RS0120473 sind richtig wiedergegeben. Die übrigen Trefferzahlen wurden nicht nachgeprüft.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 Regeln des § 10 Abs 3 und 4 ohne Antragstag | `muendlichNachVerhinderung`, `bescheidNoetig`, `antrittNachSperre` und `weitererAntritt` (RAPG, NPG) nehmen den Antragstag; für Anträge bis 31. 7. 2026 `none`. `nochEinAntritt` bleibt ein reiner Zählbaustein. |
| 1.2 Siebenmonatsregel am Prüfungsantrag | `gerichtMindestMonate` und `voraussetzungen` nehmen den Tag der Prüfung; Kopf, Sätze und Frage angepasst. |
| 2.1 „Nicht modelliert“ im ABAG | Die fehlenden Sätze sind aufgezählt. |
| 2.2 Frage zu den Gebühren | Frage und Antwort nennen den Weg nach ausländischem Studium und den Unterschied zu § 10. |
| 2.3 Monatsende bei § 6 Abs 2 | `antragFruehGenug` ist dreiwertig; wo nur das Zurückzählen zum Ja führt, `offen`, mit Beispiel. |
| 2.4 Übergang Art XVII § 7 | Im Kopf des ABAG-Moduls genannt. |
| Klasse 3 | Wortlaut im Docstring, Kopf, „Nicht modelliert“, `befreiteZiffern` und der Fall berichtigt. |
