# Review: Oö. Sexualdienstleistungsgesetz (`OoeProstG`)

Geprüft: `OoeProstG/Querschnitt.lean` und der Oö.-Teil von `Fragen/ProstitutionLaender.lean` gegen den lokalen RIS-Text
(Fassung 23. 12. 2026, §§ 3, 4, 5, 6, 11, 17, 19), mit `LandesProstitution/Gemeinsam.lean`, `Wertung` und `Lebensalter`.
Kein RIS-, Web- oder Build-Lauf. Die eigenen Antworten wurden vor dem Lesen des Modells gebildet.

Ohne Fund: 149 m `nein`, 151 m `ja`, genau 150 m nach Lesart (Voreinstellung `offen`, der Text entscheidet nicht ausdrücklich).
Geburt 1. 3. 2009: Verbot am 28. 2. 2027, nicht mehr am 1. 3. 2027. Beträge in Cent nach § 17 Abs 3 und 4 (10 000/20 000,
5 000/10 000 Euro). § 5 Abs 2 Z 1 bis 3 genügen je für `nein` („insbesondere dann der Fall, wenn“), sonst `offen`.
Die drei Ja/Nein-Antworten passen zu ihren Sätzen.

## Funde

| Klasse | Datei und Deklaration | Abweichung | Text des Gesetzes |
|---|---|---|---|
| 1 | `abstandOoe` (samt Docstring, `oo_abgrenzung_hebt_schutz`) | Ein Bool `abgegrenzt` hebt den ganzen Schutz auf, der Abstand gilt aber nur der „nächsten Einrichtung“. Nächste Einrichtung 40 m hinter einer Mauer, zweite Schule 100 m ohne Abgrenzung: die Eingabe `true (some 40)` ergibt `.ja`, richtig ist `nein`. „Der Schutzbereich besteht nicht“ ist falsch. | § 6 Abs 1 Z 1: Ausgenommen ist die Abgrenzung „zwischen Schutzobjekt und dem Standort“, also je Schutzobjekt. |
| 2 | `frage_bordell_abstand_schule`, `abstandOoe`, Dateikopf „Nicht modelliert“ | Die Frage sagt „betrieben werden … Nein“. Für bestehende Bordelle und später entstandene Einrichtungen stimmt das nicht. Die Ausnahme von Z 1 und die 18 Monate nach § 19 Abs 4 fehlen (genannt sind nur drei und sechs Monate). § 11 fehlt als Einschränkung der Antwort. | § 19 Abs 4: Für ein bestehendes Bordell ist § 6 Abs 1 Z 1 „nicht erforderlich“. § 11 Abs 2: nachträglich entstandene Einrichtungen „bilden keinen Schließungsgrund“. |
| 2 | Befund „Abgrenzung hebt den Schutz auf“, Docstrings von `abstandOoe` und `oo_abgrenzung_hebt_schutz`, beide Fragen zum Abstand | Bahntrasse oder Mauer (auch „ohne Sichtverbindung“) genügt scheinbar. Die zweite Bedingung, keine direkten Verbindungswege innerhalb des Schutzbereichs, fehlt außer im Zitat (Mauer mit Tor). | „keine direkten Verbindungswege und keine Sichtverbindung“; Bahntrasse und Mauer sind nur Beispiele dafür. |
| 2 | Befund „Wiederholung verdoppelt den Strafrahmen“ | Bewiesen ist nur die Verdoppelung der Geldstrafe (`oo_wiederholung_verdoppelt`). Die Freiheitsstrafe verdoppelt sich in Abs 3 nicht. Sie ist nicht modelliert und steht auch nicht unter „Nicht modelliert“. | § 17 Abs 3: vier auf sechs Wochen (Abs 4: zwei auf vier). |
| 2 | `fassung2018Gilt`, `mindestalterVerbot`, Abschnitt „Geltungsbeginn“ | Der Kopf sagt, das Modell rechne erst ab der Fassung 2018, und lässt den Tag für §§ 3, 5, 6 offen. `mindestalterVerbotAb` wendet den Tag von § 2 trotzdem auf § 3 an und liefert ab 30. 3. 2018 ein bestimmtes Ergebnis. `mindestalterVerbot`, `abstandOoe`, `geldstrafeHoechstCent` und `verlaesslichkeitOoe` haben keine Sperre. | § 19 Abs 1 nennt nur „mit Ablauf des Tages seiner Kundmachung“. |
| 2 | Dateikopf „Modelliert sind …“, Zeile `Modultabelle`, „Nicht modelliert“ | § 4 Abs 1 (Bewilligungspflicht) und § 3 Abs 3 Z 1 werden als modelliert genannt, dafür gibt es keine Definition. „Eingaben der Bewilligung“ (§ 3 Abs 1 Z 2 bis 4, § 5) gibt es nicht. § 5 Abs 2 (`verlaesslichkeitOoe`) fehlt in der Liste. | § 4 Abs 1, § 3 Abs 3 Z 1. |
| 3 | Abschnitt „Geltungsbeginn“ | „diese Novelle §§ 2, 3, 5 und 6 geändert“ ist unvollständig: Der Vermerk LGBl. Nr. 27/2018 steht auch bei §§ 7, 8, 11, 17 und 18. | Anmerkungen im RIS-Text. |
| 3 | Docstring `verlaesslichkeitOoe` | „Ist eine der Fälle“ statt „einer der Fälle“. | |
| 3 | Dateikopf, erster Absatz | „keine Übergangsfrist, die hier modelliert wird“ liest sich, als kenne das Gesetz keine. Verwiesen wird nur auf § 19 Abs 5 und 6, nicht auf Abs 4. | § 19 Abs 4 bis 6. |

## Nicht entscheidbar mit den erlaubten Dateien

- Der Tag 30. 3. 2018 („Trefferliste für § 2“) steht nicht im Gesetzestext.
- Wortlaut und Einordnung des Rechtssatzes LVwG-850015/4/BMa/AK und die Angaben zur Judikatursuche wurden nicht geprüft.
- Dokumentnummern wurden nicht geprüft.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 1, Abgrenzung je Schutzobjekt | behoben: `abstandOoe` gilt je Schutzobjekt, ein Aufruf je Objekt |
| Klasse 2, bestehende Bordelle und § 19 Abs 4, § 11 Abs 2 | Frage nennt die Übergangsregel; beide unter „Nicht modelliert“ |
| Klasse 2, zweite Bedingung der Abgrenzung | behoben in Docstrings, Fragen und Befund |
| Klasse 2, Freiheitsstrafe | Befund spricht nur vom Geldstrafenhöchstbetrag; Freiheitsstrafe unter „Nicht modelliert“ |
| Klasse 2, Stichtag | Kopf nennt, dass nur `mindestalterVerbotAb` gesperrt ist |
| Klasse 2, Modelliert-Liste und Modultabelle | berichtigt, § 5 Abs 2 genannt |
| Klasse 3 | Texte berichtigt |
