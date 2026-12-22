# Review PR #1253: EO-Fristen an freien Tagen, Teil (b)

Stand: Branch pr-1253 mit main e9af8790 (`git diff origin/main...HEAD`). Nur gelesen; nichts gebaut, nichts geändert.

**Ergebnis: K1 0, K2 2, K3 1, K4 6** (zwei davon schon in main). Kein falsches Rechtsergebnis gefunden. Verfahrens- und materielle Frist unterscheiden sich nur am Karfreitag, und die materielle gibt dort `offen`; eine strittige Einordnung zwischen beiden führt also nie zu einem falschen festen Ergebnis.

## Befunde

### K2-1: 7 Ob 718/87 ist nur eine Hilfsbegründung, das steht nirgends
`EO/Anfechtungsfrist444.lean:38`, `EO/Fristart78.lean:50` („Entschieden ist er nur für die Anfechtungsfrist“), `CORRECTIONS.md:18` („Die Entscheidung zum Sonntag nach der AnfO lag schon vor“), `reviews/2026-12-22-eo-fristen-freie-tage.md:130`.

Der OGH trägt die Rechtzeitigkeit zuerst damit, dass die Klagefrist beim Veräußerungs- und Belastungsverbot erst ab der Verbücherung läuft. Die Passage zum Sonntag beginnt so: »Im übrigen wäre im vorliegenden Fall die zweijährige Frist nach § 2 Z 2 und 3 AnfO zum Zeitpunkt der Überreichung der Klage beim Erstgericht (18. November 1985) selbst dann noch nicht abgelaufen gewesen, wenn für die Beurteilung der Rechtzeitigkeit der Klage der Tag des Abschlusses des Notariatsaktes (17. November 1983) maßgeblich wäre.«

Vorschlag: an allen vier Stellen „in einer Hilfsbegründung (obiter)“ ergänzen. Weiters: Der Fall betrifft die AnfO, nicht die EO oder IO; entschieden ist nur der Sonntag.

Die Übernahme auf § 444 EO trägt das sonst: materiellrechtliche Klagefrist (RS0050744), Rechnung vorwärts ab der Handlung, § 903 Satz 3 ABGB analog. Sie ist aber die einzige direkte Stelle. Eine Gegenstimme habe ich nicht gefunden (RIS Justiz, etwa 12 Abfragen, Rechtssätze und Entscheidungstexte, Norm und Suchworte getrennt).

### K2-2: § 282b ist eine Zahlung an das Gericht und wird materiell gerechnet, gegen die eigene Definition
`EO/Fristart78.lean:86`, `EO/Fristart78.lean:50`, `EO/Erloes282b.lean:237`.

§ 282b Abs 1 Satz 2: „Er hat binnen vier Wochen nach Versteigerung oder Verkauf dem Gericht den Erlös abzüglich seiner Kosten zu überweisen.“

`Art78.materiell` ist beschrieben als „Zahlung an andere als das Gericht“. Die Annahme zu `verfahren` nennt den Erlag bei Gericht als Verfahrenshandlung. Unter „Eine Handlung bei Gericht betreffen auch“ stehen nur §§ 151, 152, 228 und 235, § 282b fehlt. Die Einordnung ist vertretbar (der Versteigerer ist nicht Partei, wie beim Drittschuldner), aber weder begründet noch mit Gegenlesart versehen. Am Ergebnis ändert sie nur den Karfreitagsfall (`verzugszinsen282b` am 7. 4. 2026: `offen` statt `besteht`).

Vorschlag: § 282b in den Satz „Eine Handlung bei Gericht betreffen auch …“ aufnehmen, mit Begründung; die Definition bei `Art78.materiell` um „oder streitige Zahlung an das Gericht (§§ 235, 282b)“ ergänzen.

### K3-1: § 444, die Gegenlesart „Rückrechnung“ hat keinen Satz, der den Unterschied zeigt
`EO/Anfechtungsfrist444.lean:57`. `Lesart444` und `innerhalbBeide444` sind entfallen; die Gegenlesart steht nur noch als Text.

§ 439 Z 2: „… in den letzten zwei Jahren vor der Anfechtung vorgenommen hat …“

Richtung: Das Modell rechnet vorwärts und verschiebt das Ende, erweitert also das Fenster zugunsten des Anfechtenden. Beispiel `freier_tag_444`: Handlung 8. 12. 2025, Anfechtung 9. 12. 2026, Modell `ja`. Zurückgerechnet beginnt das Jahr am 9. 12. 2025, die Handlung läge davor: `nein`. Nach 7 Ob 718/87 ist die Verschiebung richtig. Das Entfernen der Lesart als Eingabe ist vertretbar (Klagefrist nach RS0050744, keine Gegenstimme).

Vorschlag: kein neuer Parameter, aber eine kleine Gegenfunktion (Rückrechnung ohne Verschiebung) und ein Satz mit genau diesem Beispiel (`some .ja` gegen `nein`).

### K4-1: § 7 Abs 2 und § 409 ZPO widersprechen sich im selben Absatz
`EO/Bewilligung7.lean:237`. Zuerst: „Die Leistungsfrist gilt als materielle Frist (OGH 7 Ob 157/07z nennt die Leistungsfrist des § 409 ZPO als Beispiel …)“, dann: „Für Urteile mit Frist nach § 409 ZPO gilt § 126 ZPO“. § 7 Abs 2 Satz 1 erfasst „die in einem Urteil oder in einem anderen Exekutionstitel für die Leistung bestimmte Frist“ gemeinsam. Der Bericht verschiebt § 409 auf Teil (d).
Vorschlag: „Für Urteile rechnet `ZPO.Urteilsinhalt404` derzeit noch nach § 126 ZPO; das wird mit Teil (d) (#1176) angeglichen.“ Außerdem nennt 7 Ob 157/07z die Leistungsfrist nur als Beispiel in einer offen gelassenen Frage und verweist auf Lehre mit zwei Ansichten.

### K4-2: § 27a Abs 4, Begründung trägt nur halb
`EO/Mitwirkung27a.lean:94`. § 27a Abs 4 Satz 1: „… so ist dies im Pfändungsprotokoll zu vermerken und der Verpflichtete aufzufordern, die nach Abs. 3 erforderlichen Vorkehrungen binnen 14 Tagen nachzuholen.“ Die Aufforderung kommt vom Vollstreckungsorgan, einen privaten Gegenüber gibt es nicht. „keiner Handlung gegenüber dem Gericht“ ist also eine strittige Einordnung.
Vorschlag: als „streitig“ kennzeichnen, Gegenlesart § 126 ZPO nennen (Unterschied nur am Karfreitag).

### K4-3: § 304 Satz 3 ist eine Höchstdauer, `zeitablauf` nennt Höchstdauern
`EO/Fristart78.lean:88` (auch :37) gegen die Einordnung von § 304. § 304 Satz 3: „Der Drittschuldner kann mit der Leistung oder Hinterlegung bis zum nächsten Auszahlungstermin zuwarten, nicht jedoch länger als 8 Wochen.“ Materiell ist richtig, weil bis dahin geleistet werden muss.
Vorschlag: einen Satz dazu (Höchstdauer des Zuwartens ist eine Leistungsfrist).

### K4-4: CORRECTIONS nennt § 446 nicht
`CORRECTIONS.md:18` gegen `EO/Anfechtungsbefugnis443.lean:288`. `klageWahrt446` rechnete mit `innerhalbBeide444` (am freien Endtag `offen`), jetzt mit `innerhalb444` (`ja`). Das ist ein geändertes veröffentlichtes Ergebnis.
Vorschlag: „§§ 439, 440, 444, 446 EO“ und `Anfechtungsbefugnis443.klageWahrt446` ergänzen.

### K4-5 (schon in main): § 78 fehlt in der Fassungsangabe
`EO/Gewaltschutz.lean:91`. Das von `zitate.py` gemeldete Zitat ist wörtlich richtig: „Soweit in diesem Bundesgesetz nichts anderes angeordnet ist, sind auf das Verfahren die Jurisdiktionsnorm, die Zivilprozessordnung und ihre Einführungsgesetze sinngemäß anzuwenden.“ Es fällt nur durch, weil `NOR40233593` bei „Fassung“ (:8) fehlt.
Vorschlag: § 78 (`NOR40233593`) ergänzen.

### K4-6 (schon in main): Materialienzitat in falscher Form und still berichtigt
`EO/Gewaltschutz.lean:112`. Das Original (1102 BlgNR XXVII. GP) schreibt »Sicherheitspolzeigesetzes« (Schreibfehler im Original), das Modul „Sicherheitspolizeigesetzes“. Sonst stimmt der Text; „[…]“ lässt „, nämlich dem körperlichen Angriff, … Verhalten,“ aus.
Richtiger Wortlaut: ‚Die Beratung selbst hat – so wie die Beratung nach § 38a des Sicherheitspolzeigesetzes [sic] – binnen 14 Tagen zu beginnen.‘ Materialien gehören in ‚…‘, nicht in „…“.

## 1. Die umgestellten Fristen am Normtext

| § | Adressat: Handlung | Gegenüber | Einordnung | Urteil |
|---|---|---|---|---|
| 7 Abs 2 | Verpflichteter: Leistung nach dem Titel | Gläubiger | materiell | richtig (K4-1) |
| 27a Abs 4 | Verpflichteter: Vorkehrungen nachholen | Vollstreckung (Aufforderung im Protokoll) | materiell | vertretbar, streitig (K4-2) |
| 136 Abs 2 S2 | Wiederkaufsberechtigter: Recht ausüben | der Text nennt keinen | materiell | richtig |
| 151, 152 | Gläubiger: Antrag auf Pfandrecht | Exekutionsgericht | materiell (RS0002985: Präklusivfrist, Einlangen) | streitig, offengelegt; § 151 Löschung folgt der Antragsfrist, wie vorgeschlagen |
| 201 Abs 3 | Ersteher: Meistbot erlegen (Zinsfolge) | Gericht | materiell | streitig, offengelegt |
| 228 | Vorgemerkter: Rechtfertigung einleiten | Grundbuch/Gericht | materiell (RS0060996) | vertretbar, offengelegt |
| 235 | Ersteher: Meistbotsrest erlegen | Gericht | materiell, wie § 201 | streitig, offengelegt |
| 278 Abs 2 S2, S3 | Ersteher: übernehmen und wegbringen | Versteigerungshaus | materiell | richtig |
| 281 Abs 1 | Verpflichteter: abholen | Verwahrer | materiell | richtig |
| 281a Abs 1, 3 | Ersteher: zahlen, abholen | Versteigerer | materiell | richtig |
| 282b Abs 1 S2 | Versteigerer: Erlös überweisen | **Gericht** | materiell | vertretbar, nicht offengelegt (K2-2) |
| 292j Abs 2 S1 | Gläubiger/Verwalter: Quittung senden | Verpflichteter | materiell | richtig |
| 301 Abs 1 (328 Abs 5, 385 Abs 4) | Drittschuldner: Erklärung | Gericht, Abschrift an Gläubiger | materiell (Vorschlag) | streitig, Gegenlesart genannt |
| 301 Abs 4 | Drittschuldner: Beendigung mitteilen | Gläubiger | materiell | richtig |
| 303 Abs 2 S2 | Verwalter: unpfändbaren Betrag zahlen | Verpflichteter | materiell | richtig |
| 304 S3 | Drittschuldner: spätestens leisten | Gläubiger/Hinterlegung | materiell | richtig (K4-3); § 304 S1 (Sperre) bleibt unverschoben |
| 340 Abs 1, 3 | Käufer/Aufgriffsberechtigter: übernehmen, erklären, zahlen | Verwalter, privat | materiell | richtig |
| 354 Abs 2 | Verpflichteter: Handlung vornehmen | Gläubiger (Frist vom Gericht gesetzt) | materiell | richtig; Gegenlesart richterliche Frist wirkt nur am Karfreitag |
| 382f Abs 4 S1, S2 | Antragsgegner: kontaktieren; erste Beratung | Beratungsstelle | materiell | richtig, Gegenlesart genannt |
| 434 Abs 2 Z 3 | Empfangsberechtigter: abholen | Lager | materiell; Tag 15 fest | richtig |
| 444 (439, 440) | Gläubiger: anfechten (Klage) | Gericht, materielle Ausschlussfrist | materiell | richtig (K2-1, K3-1) |

Es fehlt keine Frist aus der Liste des Vorschlags. Ich fand keinen bloßen Zeitablauf, der fälschlich rückt. Die verbliebenen `ungeklaert`-Stellen sind Gerichtspflichten, Zeitabläufe oder Befugnisse. § 286a Abs 5 S3 („Die Gerichte haben Anfragen … längstens binnen 14 Tagen zu beantworten“) bleibt zu Recht offen, § 292j Abs 2 ist zu Recht materiell.

## 2. § 444
Siehe K2-1 und K3-1. Die Stellen mit `bisEnde444` (Hemmungsende, Vollstreckbarkeit, Mitteilung, §§ 439, 440, 446, 447) sind einheitlich nachgezogen.

## 3. § 382f Abs 4
Satz 1 und 2 sind Handlungen des Gefährders gegenüber der Beratungsstelle. Karfreitag `offen` ist richtig und vorsichtiger als vorher. Die 24.-Dezember-Aussage stimmt. Die Fragen `beratung_frist` und der Fall 6.6 rechnen § 38a Abs 8 SPG, nicht § 382f; sie sind unverändert und nicht verharmlosend. In `site/` fand ich keinen betroffenen Text.

## 4. § 434 Abs 2 Z 3
Wortlaut: „wenn er innerhalb von 14 Tagen nach Zustellung der Aufforderung die Sache nicht abgeholt hat, beginnend mit dem fünfzehnten Tag“. Das Modell passt dazu und zur Entscheidung „Fristende Lager“ (Zeitablauf bleibt, Handlungsfrist rückt). Von Hand: Zustellung Sa 28. 11. 2026, Tag 14 Sa 12. 12., also Mo 14. 12.; Tag 15 So 13. 12. Abholung am 14.: kein Zins; am 15.: Zins ab 13. Karfreitag: Zustellung 20. 3. 2026, Tag 14 am 3. 4.; am 7. 4. `offen`, am 8. 4. Zins. Richtig. (`ersteherZahlt434`, Z 2, nimmt „rechtzeitig“ als Eingabe; das war schon so.)

## 5. § 286a Abs 5 und § 292j Abs 2
Beides zu Recht. § 286a Abs 5 S3 ist eine Pflicht des Gerichts und bleibt offen; § 292j Abs 2 S1 ist eine Handlung gegenüber dem Verpflichteten und damit materiell.

## 6. Aufrufer
Außerhalb der EO ruft niemand eine geänderte Funktion auf (nur Importe von `EO.Gewaltschutz`). Innerhalb der EO nachgezogen (326, 383, 443, 447). Keine doppelte Verschiebung gefunden.

## 7. Beispielsätze
Jede Frist hat ein Beispiel an freiem Tag und Karfreitag, die meisten eines am Werktag; bei Monatsfristen (§ 340) bindet nur das Feiertagsbeispiel die Zahl der Monate, das sagt der Bericht. Geänderte Ergebnisse (`offen` zu fest) sind folgerichtig. `erklaerungsfrist301_woche` sagt jetzt fast nur noch, dass das rechnerische Ende `wochenfristEnde` ist; kein Befund.

Von Hand (Kalender 2026/2027): § 303 Abs 2: Einlangen 5. 12. 2026 + 3 = Di 8. 12. (Feiertag), also 9. 12. § 278 Abs 2 S2: 11. 12. + 1 = Sa 12. 12., also 14. 12. § 282b: 6. 3. 2026 + 28 = 3. 4. (Karfreitag), `offen` bis 7. 4. § 340: 3. 2. 2026 + 2 Monate = 3. 4., ebenso. § 301 Abs 4: Beendigung 15. 1. 2027, Ende Februar 28. 2. + 7 = So 7. 3., also 8. 3. Alle wie im Modell.

## 8. CORRECTIONS, Bericht, site/module.md
Drei Zeilen; es fehlt § 446 (K4-4). `site/module.md` passt. Im Teil (b) des Berichts keine lokalen Pfade.

## 9. Werkzeuge
`stellen.py --streng` (25 Dateien): 0 Fehler, 0 Warnungen. `hinweise.py`: 0/0. `zitate.py --offline`: die zwei bekannten Zitate (K4-5, K4-6). `check_sources.sh --ohne-tests`: OK (zwei Kernlogik-Warnungen, nicht aus diesem PR). `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft
Build, Mutation, Gate (Auftrag); die Angaben im Bericht dazu sind ungeprüft. Kommentarliteratur und die zitierten Stellen SZ 38/54, EvBl 1987/263, ZVR 1974/14, 7 Ob 596/87. 134 Dokumente ohne gespeicherten Text bei `zitate.py --offline`. VwGH und VfGH bei der Suche zu § 444. Die Webseite nur über die Quelldateien in `site/`.
