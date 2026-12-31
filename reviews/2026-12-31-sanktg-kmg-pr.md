# Review 2026-12-31: Sanktionengesetz 2024 (§§ 16 bis 18) und Kriegsmaterialgesetz (§§ 1 bis 8), zweite Gegenprüfung

Geprüft: `KrMatG/Bewilligung.lean`, `KrMatG/Strafen.lean`, `SanktG/Strafbarkeit.lean`, `SanktG/Verwaltungsstrafen.lean`,
`Fragen/SanktionenKriegsmaterial.lean`. Ablauf: zuerst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann Modell.

## Eigene Antworten vor dem Lesen des Modells

1. Einfuhr aus Deutschland ohne Bewilligung nach § 3 KMG: ja unter § 5 Abs 2a Z 1 und 2; andere Verbote bleiben (§ 1 Abs 1 KMG, § 18 WaffG).
2. Anti-Personen-Minen: nicht befreit; Bewilligung nötig und nach § 3 Abs 6 KMG nicht zu erteilen.
3. Aufzeichnungen 2026: nach § 4 Abs 2 KMG bis Ende 2031; andere Aufbewahrungspflichten unberührt.
4. 90 000 Euro: nicht § 16; § 17, ausser der Gesamtwert mehrerer Taten erreicht die Grenze (§ 29 StGB) oder ein anderes gerichtliches Delikt greift.
5. Tat vom 20. 12. 2026: neuer Text nur, wenn günstiger (§§ 1, 61 StGB), sonst der frühere.
6. Juristische Person, wiederholte Auskunftsverletzung: ja, § 18 Abs 7 und 8 SanktG.

## Befunde

### Klasse 1

1. `Verwaltungsstrafen.Verstoss.obergrenze`: VStG § 22 Abs 1 fehlt („nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit
   der Gerichte fallenden strafbaren Handlung bildet“). Fall: vorsätzliche Transaktion entgegen EU-Sanktion (§ 16a Abs 1) oder ab 100 000 Euro
   entgegen nationaler Verordnung (§ 16); ebenso eine nach § 16b strafbare unterlassene Meldung. Modell: Geldstrafe nach § 17 bzw. § 18.
   Richtig: Eingabe `gerichtlichStrafbar` wie in `KrMatG.Strafen.VwTat`, dann eigener Ausgang. Das Prüfblatt führt § 22 VStG als Strafbemessung;
   er regelt das Zusammentreffen.
2. `KrMatG.Strafen.Tat.rahmen`: `zollNichtAbgefertigt` wirkt auf alle Tatbilder. § 7 Abs 3 betrifft die Strafbarkeit nach Abs 1 oder 2 bei Fehlen
   der Bewilligung. Fall: Z 2 (Erschleichen), Z 3 oder Z 4 mit `true`: Modell ‚nicht in diesem Paragraphen‘. Richtig: nur `z1` und `euRecht`; für die
   fahrlässige Tat (Abs 2a, in Abs 3 nicht genannt) als Lesart ausweisen oder offen lassen. Der Befund im Kopf („macht eine Tat vor der Abfertigung
   nicht strafbar“) ist entsprechend einzuschränken.

### Klasse 2

3. `Verwaltungsstrafen` (Kopf, `Obergrenze`, `Verstoss`, `juristisch_schwer_umsatz`) und `frage_sanktg_geldstrafe_schwer`: „§ 17 Abs 4 und 7“,
   „§ 17 Abs 7“ und „§ 17 Abs 8“ gibt es so nicht. § 17 hat Abs 1 bis 5; die juristische Person steht für Pflichtverletzungen in § 18 Abs 7, die
   Umsatzgrenze in § 18 Abs 8 (NOR40268369). § 17 Abs 4 gilt nur für Transaktionen und Dienstleistungen. Befund 1 des ersten Reviews war richtig
   und wurde zu Unrecht abgelehnt; auch die Beschreibung des Beitrags wiederholt den Irrtum.
4. Kopf `Verwaltungsstrafen`, Geltungsbeginn: ‚§ 18 Abs 5 bis 8, die die Gesamtfassung nicht enthält‘ ist falsch; § 18 hat Abs 1 bis 8. Abs 5 bis 8
   gelten nach § 23 Abs 3 ab 2026-01-01. Die Lücke ist zu streichen.
5. `Strafbarkeit`, Annahmen und `verstoss16_fahrlaessig_nicht`: die Vorsatzregel ist § 7 Abs 1 StGB, nicht § 5 StGB.
6. Kopf `KrMatG/Strafen`, Abschnitt Geltungsbeginn: § 7 Abs 1 und 2a ‚idF BGBl. I Nr. 72/2011 ab 2012-06-30‘ und Grenze 2012-09-01 widerspricht
   dem Kopf und dem Code (idF 161/2013 ab 2014-01-01, Stichtag § 7: 2020-07-01).
7. `Tat.rahmen`, `euRecht`: ‚offen‘ laut Kopf, im Code fest ‚bis drei Jahre‘ auch bei Gewerbsmäßigkeit, ohne Satz, der den Unterschied zeigt.
   „Ebenso ist zu bestrafen“ kann beide Sätze des Abs 1 meinen. Richtig: offener Ausgang oder Lesart mit Beispiel.
8. `Tat.rahmen`, `anderesStrenger`: verdrängt auch die Qualifikation (Abs 1 Satz 2, ohne eigene Klausel); bei § 16a Abs 2 SanktG liest das Paket
   denselben Aufbau umgekehrt. Als Lesart nennen.

### Klasse 3

9. § 16g: „Nach diesem Bundesgesetz ist nicht zu bestrafen“. `Verstoss.obergrenze` nennt eine Strafe ohne diese Ausnahme (im Kopf als offen
   benannt). Der Wortlaut lässt keine Wahl; eine Eingabe `Wertung` mit Voreinstellung `.offen` genügt.
10. `frage_kmg_einfuhr_eu_ohne_bewilligung`: ‚Darf ich ... einführen? Ja‘ sagt zu viel. Der Satz zeigt nur, dass keine Bewilligung nach § 3 KMG
    nötig ist; § 18 WaffG verbietet Erwerb und Besitz von Kriegsmaterial ohne Ausnahmebewilligung. Frage auf die Bewilligung nach § 3 umstellen.
11. `frage_kmg_aufbewahrung_2032`: ‚Nein‘ gilt nur für § 4 Abs 2 KMG (andere Pflichten, etwa nach Steuer- und Unternehmensrecht, nicht geprüft).
12. `frage_sanktg_unter_100000`: ‚Verordnung‘ kann eine EU-Verordnung sein; dann greift § 16a Abs 1 ohne Wertgrenze. Richtig: ‚eine einzelne
    Transaktion in Höhe von 90 000 Euro entgegen einer österreichischen Verordnung nach § 2 SanktG‘ (sonst § 29 StGB).
13. `frage_sanktg_vor_fassung`: der Satz wertet nur `inFassung` an einem beliebigen Rahmen aus. Die Antwort sollte §§ 1 und 61 StGB nennen:
    der neue Text gilt für die frühere Tat nur, wenn er günstiger ist.
14. `frage_kmg_minen_nicht_befreit`: die offene Restfrage beantwortet der Text (§ 1 Abs 1, § 3 Abs 6 KMG).

### Klasse 4

15. Fast alle Sätze entfalten nur eine Definition und sind nicht als solche gekennzeichnet; `verfolgung_vor_strafbarkeit` ist 3 < 5 über zwei
    Konstanten. Ein Rechtsprechungssatz fehlt in allen vier Modulen.
16. `verfolgungEnde` (‚Frühestes Ende‘), Annahmen und Befunde von `Verwaltungsstrafen`: die ‚Untergrenze‘ wegen unbekannter Hemmungen passt nicht
    mehr, seit die Hemmung nach dem Wortlaut nur die Strafbarkeitsfrist betrifft.
17. Die Beschreibung des Beitrags nennt fünf Fragen; es sind sechs.
18. `Zweck.ruecksendung`: ‚im Anschluss an einen derartigen Vorgang‘ (§ 5 Abs 3) steht nicht im Docstring.

## Rechtsprechung einzuarbeiten

Die Abfragen sind inzwischen beantwortet; ‚Ergebnis fehlt‘ in allen vier Modulen ist zu ersetzen. Keine Lesart ändert sich:
* KMG § 7: OGH ohne Treffer; VwGH 96/11/0356 und 97/01/1039 sagen in den gelesenen Rechtssätzen nichts zu § 7 KMG. § 8, § 4, § 5: ohne Treffer.
* SanktG 2024: OGH § 16 und § 18, VwGH § 16 und § 17 ohne Treffer; nichts zu § 16g oder § 16a Abs 2. Zu § 19 SanktG 2010 nichts gefunden.
* Nicht gesucht und so zu nennen: OGH § 17, VwGH § 18, VfGH nach Normen; die Volltexttreffer zu ‚Kriegsmaterial‘ nur teilweise gesichtet.
  Materialien nicht gelesen.

## Geprüft ohne Befund

100 000 Euro inklusiv (§ 16, § 16a Abs 2); Strafrahmen §§ 16, 16a, 16b, 16e, 16h; § 16b Abs 2; keine Subsidiarität in §§ 16e, 16h; Stichtag
24. 12. 2026; 40 000 und 25 000 Euro; 150 000 und 5 000 000 Euro; drei und fünf Jahre; § 5 Abs 2a und 3; Ausschlüsse der Globalbewilligung.
Nochmals gelesen, ohne Wirkung wie eingestuft: § 9 und § 15 SanktG, § 13 KMG.

Kein Build.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | behoben: Pflichtfeld `gerichtlichStrafbar` mit eigenem Ausgang, Satz `gerichtlich_keine_geldstrafe`; Prüfblatt berichtigt. |
| 2 | behoben: § 7 Abs 3 wirkt nur vorsätzlich auf Z 1 und Abs 2; sonst `offen`; fahrlässige Z 2 bleibt nicht erfasst. |
| 3 | behoben: Verweise auf § 18 Abs 7 und 8; Erledigung Nr. 1 des früheren Berichts berichtigt. |
| 4 | behoben: Geltungsbeginn berichtigt (§ 18 Abs 5 bis 8 ab 2026-01-01). |
| 5 | behoben: § 7 Abs 1 StGB. |
| 6 | behoben: Abschnitt Geltungsbeginn neu. |
| 7 | behoben: `euRecht` mit Qualifikationsmerkmal ergibt `offen`. |
| 8 | behoben: als Lesart mit Beispiel im Kopf. |
| 9 | behoben: Wertung `humanitaer` in `Verstoss`, Ausgänge `nichtZuBestrafen` und `offenHumanitaer`. |
| 10 | behoben: Frage nur nach der Bewilligung nach § 3. |
| 11 | behoben: auf § 4 Abs 2 KMG beschränkt. |
| 12 | behoben: einzelne Transaktion, österreichische Verordnung, § 29 StGB und § 16a genannt. |
| 13 | behoben: §§ 1, 61 StGB genannt. |
| 14 | behoben: § 1 Abs 1 und § 3 Abs 6 KMG beantworten die Restfrage. |
| 15 | teilweise: Sätze als ausgewiesen gekennzeichnet, `verfolgung_vor_strafbarkeit` entfernt; kein Rechtsprechungssatz, weil die Suche keine Entscheidung zu den modellierten Regeln ergab. |
| 16 | behoben. |
| 17 | behoben in der Beschreibung. |
| 18 | behoben im Docstring. |

Rechtsprechung: Die Abschnitte der vier Module nennen die im RIS ausgeführten Suchen und ihre Lücken.
