# Zweites Review: Burgenland EU-BA-G § 9 und Tiroler Anpassungslehrgang und Eignungsprüfung (§§ 6, 8, 9)

Geprüft: `AustrianLawLean/BgldEUBAG/Vorwarnung.lean`, `AustrianLawLean/TirBQAnpV/Anpassung.lean`,
`AustrianLawLean/Fragen/DienstleistungBerufe2.lean`. Maßstab: die RIS-Texte `LBG40020038`, `LTI40038764`, `LTI40038766`,
`LTI40038767` aus dem Zwischenspeicher, für Randfragen die Vorfassung `LBG40017671` und die zwischengespeicherten Gesamtfassungen beider
Vorschriften. Keine RIS-Abfrage, nichts gebaut. Die Ergebnisse der Beispiele sind von Hand nachgerechnet.

Die Obergrenzen des § 6 (vier, sechs, sechs Wochen, jeweils einschließlich), die Und-oder-Verknüpfung in § 8 Abs 5 (a oder b), „höchstens
einmal“, „höchstens zweimal“, der letzte Tag der Drei-Tage-Frist (Mittwoch, 3. 3. 2027, bis Samstag, 6. 3. 2027) und das Inkrafttreten
stimmen.

## Klasse 1: falsches Rechtsergebnis

### 1. Das Fenster von einer Woche gibt `offen`, wo nach jeder Lesart `nein` gilt

`BgldEUBAG.Vorwarnung.offenFenster`, `verschiebePuffer`, `rechtzeitig`.

Offen ist nur, ob das Ende auf den nächsten Werktag rückt. Eine Meldung nach diesem Werktag ist nach beiden Lesarten verspätet. Das Modell
gibt trotzdem sieben Tage lang `offen`. Gegenbeispiel: Entscheidung Mittwoch, 3. 3. 2027, Ende Samstag, 6. 3., nächster Werktag Montag,
8. 3. Die Meldung am Dienstag, 9. 3., oder am Freitag, 12. 3., ergibt `some .offen`; richtig ist `nein`. Ebenso bei
`rechtzeitig ⟨2027,3,1⟩ ⟨2027,3,11⟩ true` (Ende Donnerstag als Feiertag).

Die Prosa widerspricht sich selbst: Der Dateikopf und der Docstring von `feiertag_macht_offen` sagen „bis zum nächsten Werktag“, Definition
und Satz reichen aber eine Woche weit. Zudem rechnet das Modul das Ende von Hand mit einer Eingabe `feiertagAmEnde` (AGENTS.md, „Fristen nie
von Hand rechnen“). Karfreitag und 24. Dezember hängen an einer unklaren Anweisung an den Aufrufer.

Vorschlag: Für die Verschiebung `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage ereignis 3) meldung` verwenden
(`ja` bis zum rechnerischen Ende, `offen` bis zum verschobenen, danach `nein`; Feiertage, Karfreitag und 24. Dezember aus dem Kalender).
`feiertagAmEnde`, `istWerktag` und `verschiebePuffer` entfallen. Satz und Beispiele anpassen, mit den Grenzfällen 8. 3. (`offen`) und 9. 3.
(`nein`).

### 2. Frühjahr 2020: Es ginge um eine Unterbrechung mit Neubeginn, nicht um eine Hemmung

`BgldEUBAG.Vorwarnung.hemmungPuffer`, `offenFenster`, Dateikopf „Frühjahr 2020“.

Für Fristen in Verfahren der Verwaltungsbehörden ordnet § 1 Abs 1 COVID-19-VwBG eine Unterbrechung an: Die Frist beginnt neu zu laufen, mit
dem 1. Mai 2020 als Ereignistag. Die 40 Tage stammen aus der Hemmungsrechnung. Gegenbeispiel: Entscheidung Freitag, 20. 3. 2020, Ende
Montag, 23. 3.; das Fenster reicht bis 2. 5. Die Meldung am Montag, 4. 5. 2020, ergibt `nein`, wäre bei Anwendung des § 1 aber rechtzeitig.
Das Modul lässt die Anwendung ausdrücklich offen, also muss das Ergebnis `offen` sein. Dasselbe gilt für den 21. 3. 2020.

Vorschlag: Berührt die Frist den Zeitraum, `offen` bis zum Ende einer am 1. 5. 2020 neu begonnenen Frist (4. 5. 2020), danach `nein`. Im
Kopf „Unterbrechung (§ 1 Abs 1 COVID-19-VwBG), Anwendung nicht geprüft“ statt „gehemmt, höchstens 40 Tage“.

## Klasse 2: Prosa und Satz passen nicht, oder eine Bedingung fehlt

### 3. Die Schweiz ohne die Bedingung der IMI-Teilnahme

Antwort zu `frage_bgld_untersagung_frist` und Dateikopf von `Vorwarnung.lean`. § 9 Abs 1 nennt die Schweiz nur, „sobald diese am
EU-Binnenmarkt-Informationssystem (IMI) teilnimmt“, und Abs 2 übermittelt „die im Abs. 1 genannten Angaben“. Die Antwort sagt ohne
Vorbehalt, die Angaben gingen auch an die Schweiz. Es fehlt auch der Weg über die Verbindungsstelle; die Frage nennt „das Land“, das Gesetz
die zuständige Behörde.

Vorschlag: „… und, sobald sie am IMI teilnimmt, der Schweiz; die zuständige Behörde übermittelt im Wege der Verbindungsstelle“.

### 4. Die Antwort „Ja, informieren“ hat keinen Satz dahinter

`frage_bgld_faelschung_frist`. Die Frage lautet, ob informiert werden muss. Der Satz sagt nur, dass eine Meldung am 4. 3. 2027 zu einem
Ereignis am 1. 3. 2027 rechtzeitig ist; die Daten kommen in der Frage nicht vor, und die Pflicht ist nicht modelliert.

Vorschlag: Die Frage auf die Frist umstellen („Bis wann muss …“) und die Daten in die Frage schreiben.

### 5. Worte in Anführungszeichen, die nicht in der Verordnung stehen

`TirBQAnpV/Anpassung.lean`, Lesart „Wiederholung“ und Docstring von `scheitern`: „zu allen Punkten davor“ steht in § 8 Abs 5 nicht. „…“ ist
dem Wortlaut vorbehalten.

Vorschlag: Ohne Zitat schreiben: „Der Nachsatz ‚ist der Anpassungslehrgang zu wiederholen‘ gilt für a) und b).“

### 6. § 2 und § 4 lit a geben keine Wahl

`TirBQAnpV/Anpassung.lean`, „Nicht modelliert“, erster Punkt. Danach gewähren §§ 2, 4 und 7 eine Anerkennung mit „Ergänzungsprüfung oder
Anpassungslehrgang nach Wahl des Antragstellers“. § 2 (Schilehrer) und § 4 lit a (Berg- und Schiführer) kennen nur die Ergänzungsprüfung.
Die Wahl haben nur § 4 lit b (Bergwanderführer, Schluchtenführer, Sportkletterlehrer) und § 7 (Sozialbetreuung).

Vorschlag: Den Punkt entsprechend teilen.

## Klasse 4: Wortlaut und kleinere Punkte

7. `frage_bgld_untersagung_frist`: Auf „Bis wann …?“ beginnt die Antwort mit „Ja,“. „Ja,“ streichen.
8. `Vorwarnung.lean`, Kopf: „Dokumentnummer im PR-Text“ (zweimal) gehört nicht in eine Datei; `LBG40017671` nennen. „geändert hat § 15
   Abs 2 mit der Fassung LGBl. Nr. 40/2018 die Angaben“ ist verdreht: § 15 Abs 2 regelt nur das Inkrafttreten; in § 9 Abs 2 wurde aus
   „folgender Daten“ „folgender personenbezogener Daten“.
9. `Vorwarnung.lean`, „Nicht modelliert“: Die Daten des § 9 Abs 2 Z 1 bis 4 fehlen in der Liste; `ja` sagt nichts über die Vollständigkeit
   der Übermittlung.
10. `Anpassung.lean`: „der Lehrgang ist keineWiederholungNoetig“ (Docstring von `Ausgang.keineWiederholungNoetig`, Beispiel weiter unten)
    ist kein deutscher Satz. Besser: „eine Wiederholung ist nicht vorgeschrieben“.
11. `Anpassung.lean`: `dauer_ueber_hoechstdauer`, `nach_wiederholung_keine_weitere` und `zweite_wiederholung_unmoeglich` entfalten nur die
    Definition und sind nicht so ausgewiesen; die Hypothese `s = true` in `nach_wiederholung_keine_weitere` ist eine Umschreibung von `true`.
    Die Modultabellen-Zeile nennt Definitionen statt Sätze.
12. Grenzfälle des § 6: Sieben Wochen Schluchtenführer sowie sechs und sieben Wochen Sportkletterlehrer haben kein Beispiel.

## Ohne Befund

Stichprobe der als wirkungslos geführten Bestimmungen: § 2 Abs 5 EU-BA-G („dritten Werktag“, nur Entscheidungsfristen), § 12 (das
Landesverwaltungsgericht ist auch Behörde, ohne Einfluss auf die Rechnung), § 10 und § 11 der Tiroler Verordnung (Bestätigung, Eintragung,
Verweisungen): keine Wirkung auf die modellierten Ergebnisse. § 9 Abs 5 Satz 2 der Tiroler Verordnung (§ 22 Abs 5 und 6 der
Ausbildungsverordnung, nicht gelesen) ist als nicht modelliert ausgewiesen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `rechtzeitig` nutzt `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`; die Eingabe `feiertagAmEnde` und der 7-Tage-Puffer sind weg. |
| 2 | Behoben: bei berührter Frist `offen` bis 4. 5. 2020 (Unterbrechung und Neubeginn), Kopf angepasst. |
| 3 | Behoben: Verbindungsstelle, zuständige Behörde und IMI-Vorbehalt der Schweiz in Kopf und Frage. |
| 4 | Behoben: Ja/Nein-Frage mit den Daten, Satz belegt beide Tage. |
| 5 | Behoben: Umschreibung ohne Anführungszeichen. |
| 6 | Behoben: Aufzählungspunkt nach Wahlrecht geteilt (Wortlaut §§ 2, 4, 7). |
| 7 | Behoben: Frage als Ja/Nein-Frage gestellt. |
| 8 | Behoben: `LBG40017671` genannt, Satz zur Novelle berichtigt. |
| 9 | Behoben: § 9 Abs 2 Z 1 bis 4 unter „Nicht modelliert“. |
| 10 | Behoben. |
| 11 | Behoben: entfaltende Sätze ausgewiesen, Hypothese entfernt, `dauer_monoton` ergänzt, Modultabelle nennt Sätze. |
| 12 | Behoben: Grenzbeispiele für Schluchtenführer und Sportkletterlehrer. |
