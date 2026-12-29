# Review (PR): Medienförderung und politische Werbung (PubFG 10000784, PresseFG 20003079, PolWerbG 20013159)

Geprüft gegen die lokalen Volltexte der drei Gesetze (Stand 29. 12. 2026) und VwGH 11. 10. 2007, 2007/04/0185. Kein
Lean-Build, keine RIS- oder Webabfrage.
Klasse 1: falsches Rechtsergebnis. 2: irreführend oder fehlende Bedingung. 3: klein. 4: Wortlaut.
Schritt 1: Die eigenen Antworten und Grenztage entstanden aus Normtext und Fragen. Beim ersten Auslesen der Fragendatei
standen die Anfänge zweier Antworten (Klubstärke, 150 Euro) mit in der Ausgabe; der Schritt war insoweit nicht unabhängig.

## Funde

1. **Klasse 1**, `AustrianLawLean/PubFG/Foerderung.lean`, `rueckforderungNochMoeglich` (Zeile 267),
   `rueckforderung_grenze`; `AustrianLawLean/Fragen/MedienFoerderung.lean`, `frage_rueckforderung_2024`. Die Hemmung des
   Frühjahrs 2020 fehlt. § 2 1. COVID-19-JuBG (`NOR40221458`, im Repo in `AHG.Haftung.covidTage` zitiert) rechnet die Zeit
   vom 22. März bis 30. April 2020 nicht in die Zeit ein, in der bei einem Gericht eine Klage zu erheben ist. Die
   Rückforderung gehört nach § 5 PubFG vor die ordentlichen Gerichte. Bei Gewährungen 2015 bis 2019 lief die Frist in
   diesem Zeitraum. Gegenbeispiel: Gewährung 2019, das Modell sagt am 1. Jänner 2025 `nein` und die Antwort „am
   2. Jänner 2025 nein“. Mit 40 Tagen Hemmung endet die Frist rechnerisch erst am 9. Februar 2025 (Sonntag). Der
   Modulkopf nennt das Frühjahr 2020 für § 4 Abs 3 nicht (nur für die Auszahlungstermine).
   Vorschlag: für 2015 bis 2019 die Tage mit `covidTage` bzw. `Grundlagen.HemmungFruehjahr2020` dazurechnen (oder ab
   1. Jänner bis zum verlängerten Ende `offen`, falls man die Anwendbarkeit als Lesart führt); Satz und Antwort anpassen:
   2019 bis 9. Februar 2025 noch möglich, 10. Februar `offen`, ab 11. Februar `nein` (ohne § 209 BAO).

2. **Klasse 2**, `Fragen/MedienFoerderung.lean`, `frage_spende_150_euro`. „ab 150,01 Euro wäre sie eine Spende, die sie
   nicht annehmen darf“ gilt nur, wenn keine andere Ausnahme des § 5a Abs 3 greift (Z 4: Zuwendungen von Klubs und
   Parteien in jeder Höhe; Z 1, 2, 3, 5, 7, 8). Der Satz setzt `anderAusnahme := false`, die Antwort sagt es nicht.
   Vorschlag: „sofern keine andere Ausnahme des § 5a Abs 3 greift“ ergänzen.

3. **Klasse 3**, `PubFG/Foerderung.lean`, bei `zusatzJeTraeger` (Zeile 168). § 2 Abs 2 verteilt Zusatzbetrag **und**
   Betrag für internationale Bildungsarbeit nach Abgeordneten; je Rechtsträger ist nur der Zusatzbetrag gerechnet, und
   „Nicht modelliert“ nennt das nicht. Vorschlag: `internationalJeTraeger` mit Beispiel.

4. **Klasse 3**, `PubFG/Foerderung.lean`, „Nicht modelliert“ (Zeile 114). Es fehlen oder sind ohne tragenden Grund
   ausgelassen: § 4 Abs 1 („nur dann fördern, wenn“ sich der Rechtsträger zum Bericht bis 31. März verpflichtet; eine
   Bedingung mit Frist, gleich gebaut wie das modellierte § 8 Abs 4 PolWerbG) und § 2 Abs 3 Satz 1 (keine Anlage in
   unbeweglichem Vermögen; genannt sind nur die Übergangsjahre). Vorschlag: modellieren oder mit Grund nennen.

5. **Klasse 3**, `voraussetzungen` in `PubFG/Foerderung.lean` (Zeile 385) und `PresseFG/Foerderung.lean` (Zeile 173).
   `erfuellt` trotz rechtskräftiger Verurteilung nach § 7 Abs 5 PubFG bzw. § 2 Abs 8b PresseFG. Der Docstring sagt es,
   aber die Verurteilung ist eine einfache Tatsache. Die Jahre sind verschieden (PubFG: Jahr der Verurteilung; PresseFG:
   das folgende Kalenderjahr, mit Ausnahme für Außenstehende). Vorschlag: als Eingabe führen.

6. **Klasse 3**, `PresseFG/Foerderung.lean`, `tagesBetrag` (Zeile 259) und `nationalFuehrend` (Zeile 339). Zwei offene
   Fragen kommen als feste Werte heraus: gekürzte Beträge ohne Umverteilung (dabei zählt auch ein nicht mehr geförderter
   sechster Titel im Teiler) und Gleichstand als Marktführerschaft beider. Beides heißt Lesart, aber kein Satz zeigt den
   Unterschied zur Gegenlesart. Vorschlag: Gegenlesart mit Satz oder Ausgang `offen`.

7. **Klasse 3**, als ohne Wirkung bzw. Organisation geführte Abschnitte (nachgelesen: PubFG §§ 3 und 9, PolWerbG § 7).
   PolWerbG § 7 ist zu Recht ohne Rechnung. PubFG § 9 Abs 4 und 6 (drei Kalenderjahre, höchstens zwei Perioden
   hintereinander, Beschlussfähigkeit ab der Hälfte mit Vorsitz) und § 3 Abs 4 und 5 (Zweidrittelmehrheit) enthalten
   dagegen Rechenregeln. Dasselbe gilt für die Fristen in § 4 Abs 3 und 4 PolWerbG (sieben Jahre, drei Jahre), obwohl der
   Kopf dort „keine Rechenregel“ sagt, und in § 4 Abs 2 und 7 PresseFG (sechs Wochen, zwei Wochen), wo nur „Ermessen“
   steht. Vorschlag: Grund berichtigen oder nachziehen.

8. **Klasse 4**, `Fragen/MedienFoerderung.lean`, `frage_werbung_plattform`. Die Antwort „Ja“ nennt die zeitliche
   Bedingung nicht: nur Sachverhalte nach dem 31. Mai 2026 (§ 11 Abs 1 PolWerbG). Vorschlag: Halbsatz ergänzen.

9. **Klasse 4**, `PresseFG/Foerderung.lean`, `teilbetrag` (Zeile 380). Bei ungerader Cent-Summe ergeben zwei Raten nicht
   den Gesamtbetrag; das Beispiel zeigt nur eine gerade Summe. Vorschlag: Ergebnis `Option` (`none` bei ungerader Summe)
   oder die Restrate ausweisen.

10. **Klasse 4**, `PubFG/Foerderung.lean`, „Rechtsprechung“ (Zeile 62). Das gelesene Erkenntnis führt für die
    Zuständigkeit der Gerichte VfGH 12. 6. 1999, A 9/97 (VfSlg 15.515) an; die Abfrage meldet für den VfGH keinen Treffer.
    Vorschlag: die Entscheidung als „dort angeführt, nicht gelesen“ nennen.

## Ohne Befund

Die übrigen acht Antworten stimmen mit den eigenen überein (Frage zur Rückforderung: Ergebnis am 1. Juni 2024 ebenfalls
ja). Geprüft und ohne Abweichung: Schwellen der §§ 2 und 7 PubFG und der §§ 2, 6 und 8 PresseFG, die Höchstbeträge des
§ 6 PolWerbG, das Inkrafttreten (§ 11 PolWerbG, § 12 Abs 11, 12, 15, 16 PubFG, § 12 Abs 12 PresseFG), die beiden
Lesarten des § 7 Abs 3 PresseFG. In den drei Volltexten ist keiner der verwendeten Beträge an eine Valorisierung oder
Verordnung gebunden. Die früheren Fassungen (§ 7 Abs 3 PubFG bis 30. Juni 2024) waren nicht nachprüfbar.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Hemmung Frühjahr 2020) | Behoben: Gewährungen 2015 bis 2019 bis zum verlängerten Ende `offen`; Satz und Frage neu. |
| 2 (150 Euro) | Behoben: Vorbehalt der anderen Ausnahmen in der Antwort. |
| 3, 4, 7 | Unter „Nicht modelliert“ ergänzt (PubFG). |
| 5, 6 | Nicht geändert: im Docstring ausgewiesen. |
| 8 | Behoben: Antwort nennt den 31. Mai 2026. |
| 9, 10 | Nicht geändert: ohne Wirkung auf ein Ergebnis. |
