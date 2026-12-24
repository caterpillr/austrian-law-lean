# Semantische Gegenprüfung: KHVG, Fristende an freien Tagen (§§ 14, 14a, 16, 27, 29)

Gegenstand: `KHVG/Laufzeit.lean`, `KHVG/Direktanspruch.lean`, `KHVG/LaufzeitAllaussagen.lean`, `Fragen/Kfzversicherung.lean`
und das Prüfblatt des Pakets. Quellen: die gespeicherte RIS-Gesamtfassung des KHVG und die gespeicherten Trefferlisten;
kein neuer RIS-Abruf. Ablauf: zuerst eigene Antworten aus dem Gesetzestext, dann Vergleich mit dem Diff.

## Vergleich mit den eigenen Antworten

| Fall | eigene Antwort | Modell |
|---|---|---|
| § 14a, Mitteilung 28. 1. 2027 | letzter Tag 1. 3.; Wirkung offen (28. 2. oder 1. 3.) | gleich |
| § 14a, Mitteilung 26. 2. 2027 | 26. 3. sicher, bis 30. 3. offen | gleich |
| § 16, Antrag 30. 1. 2027 | 15. 2. | gleich |
| § 29, Kenntnis 30. 1. 2027 | 1. 3. | gleich |
| § 27, Ereignis 6. 3. 2028 | 8. 3. 2038, vorbehaltlich Hemmung | gleich |
| § 14, Ende 1. 4. 2027 | 27. 2. ja, 28. 2. offen, 1. 3. nach strenger Lesart nein (mild: ja) | gleich (`kuendigungZumAblaufW`) |

Abweichung nur beim gesuchten Altfall zu § 27 (Befund 1).

Die Äquivalenz in `kuendigungZumAblaufW` (nächster Werktag ab Erklärung noch rechtzeitig, gleichbedeutend mit Erklärung bis
zum vorangehenden Werktag des letzten Tags) hält: `kuendigungRechtzeitig` ist in der Erklärung monoton, und für jedes `e` gilt
`nächsterWerktag e ≤ D` genau dann, wenn `e ≤ vorangehenderWerktag D`. Zusätzlich für Abläufe am Monatsersten
(Jänner bis Juni, November, Dezember 2027, 2028, 2033) über die 60 Tage davor ausgewertet: keine Abweichung. Vor 2000 ist die
Tageszählung aller Funktionen unbrauchbar (`Datum.toTag`), das ist kein Fehler dieses Pakets.

## Klasse 1: falsches Ergebnis

### 1. `verjaehrungEnde` übergeht die Hemmung im Frühjahr 2020

`KHVG/Direktanspruch.lean`, `verjaehrungEnde`; Annahme 5 („Alle Daten ab dem Jahr 2000“).

Beispiel (ausgewertet): `verjaehrungEnde (tagNr 2050 1 1) ⟨2012, 1, 10⟩ = .am` 10. 1. 2022. Die zehn Jahre liefen aber vom
22. März bis 30. April 2020. Nach § 2 1. COVID-19-JuBG wird diese Zeit in Klagefristen nicht eingerechnet; das Repository
rechnet das für Verjährungsfristen selbst so (`ABGB.VerjaehrungKlage.endeMitCovid`, `AHG.Haftung.covidTage`, dort OGH
1 Ob 87/23k). Mit 40 Tagen endet die Frist rechnerisch am 19. 2. 2022 (Samstag), also am 21. 2. 2022. Betroffen sind
Schadenereignisse, deren Zehnjahresfrist am 22. 3. 2020 lief.

Offen ist, ob § 2 auch die Höchstfrist des § 27 Abs 1 erfasst: OGH 4 Ob 199/22a verneint das für die zehn Jahre des § 13 PHG
(siehe `PHG/Haftung.lean`), eine Entscheidung zu § 27 KHVG liegt nicht vor. Ein bestimmter Tag `.am` ist darum nicht
gedeckt. Vorschlag: in diesen Fällen `offen` zwischen dem jetzigen Ende und dem mit den COVID-Tagen (nur soweit
`gegenVersicherten` später liegt), oder die Lücke in Annahme 5 und „Nicht modelliert“ nennen.

Das Prüfblatt (Abschnitt 2) verwirft den Punkt mit einer falschen Begründung: Die Hemmung ist eine Fortlaufhemmung und trifft
jede im Frühjahr 2020 laufende Frist, nicht nur die, die damals endete.

## Klasse 2: sachlicher Widerspruch

Keiner aus diesem Paket.

Hinweis zum Bestand (nicht neu): `kuendigungWirksamAb` rechnet „mit Ablauf eines Monats“ fest ab Mitteilung, obwohl Annahme 3
die Frage offen nennt (andere Lesart: ab der Kündigung). Der neue Typ `Ende` bildet nur die Verschiebung als offen ab, nicht
diese Lesart. Ein `.am`-Ergebnis steht also unter Annahme 3.

## Klasse 3: überzogene Behauptung oder fehlender Teil

### 2. „endet spätestens mit dem zehnten Jahrestag“ ohne Vorbehalt der Hemmung

`KHVG/Direktanspruch.lean`, Befund „Verjährung“ und Docstring von `verjaehrung_hoechstens_zehn_jahre` („endet nie nach …“).
Ob eine Hemmung nach § 27 Abs 2 die Grenze hinausschiebt, lässt Annahme 5 ausdrücklich ungerechnet. Der Satz gilt nur für die
Rechnung ohne Hemmung; das gehört in den Befund und in den Docstring. Der Befund nennt Annahme 5 nur für die freien Tage.

### 3. `frage_zehn_jahre_samstag`: Voraussetzungen zu eng

`Fragen/Kfzversicherung.lean`. Vorausgesetzt wird nur „nicht gemeldet“. Nach § 27 Abs 2 letzter Satz wirkt auch eine Hemmung
oder Unterbrechung der noch laufenden Verjährung gegen den Versicherten gegen den Versicherer, ohne jede Meldung. Ergänzen:
keine Hemmung und keine Unterbrechung, auch nicht gegenüber dem Versicherten (etwa keine Klage).

## Klasse 4: Text

### 4. Befunde in `Laufzeit.lean` zum 28. Februar 2027

`KHVG/Laufzeit.lean`, Befund „Kündigung bis einen Monat vor Ablauf“: „am 28. Februar rechtzeitig“. Die neue Funktion
`kuendigungZumAblaufW` und die Frage `frage_kuendigung_letzter_tag` sagen für diesen Sonntag `offen`. Der Befund sollte das
nennen (sicher ist der 27. Februar).

### 5. `frage_praemienerhoehung_vier_wochen`: zitierter Satz hat jetzt eine Hypothese

„rechnerisch … höchstens 31 Tage (`erhoehung_fenster_hoechstens`)“: Der Satz verlangt nun `hfrei` (Ende kein freier Tag) und
sagt nur, dass ab Tag 32 nicht mehr rechtzeitig ist. Die rechnerische Länge beweist `Datum.monatsfrist_laenge`; diesen Namen
nennen oder die Bedingung dazuschreiben.

### 6. `erhoehung_karfreitag_offen`: „bis dahin `offen`“

Der Docstring sagt für die Frist bis 30. März „bis dahin `offen`“. Bis einschließlich 26. März ist das Ergebnis `ja`; offen ist
es erst nach dem 26. März bis zum 30. März.

## Prüfblatt

* Drei Gruppen „kein Effekt“ nachgelesen (§§ 1 bis 13; §§ 15 und 17 bis 23; §§ 30 bis 35): Die dort stehenden Fristen (§ 6
  Wochenfrist, § 15 drei Monate, § 17 ein Monat, § 18 drei Monate, § 20 zwei Wochen, §§ 31a, 31b sieben Jahre, § 34b) werden
  von keiner geänderten Funktion gerechnet. Die Einordnung stimmt.
* Abfrage wiederholt: Norm „KHVG 1994 §27“ zeigt in der gespeicherten Liste 4 Rechtssätze (RS0080149, RS0065855, RS0102109,
  RS0119627); die Kurzinformationen betreffen Anmeldung und Hemmung, keine das Fristende. Die übrigen Listen (§ 29 Norm 1
  Treffer RS0130909; § 14, § 14a und Suchworte 0) passen zum Prüfblatt.
* Falsch ist die COVID-Zeile in Abschnitt 2 (Befund 1).

## Ergebnis

Die neue Verschiebung an freien Tagen, die Grenztage, die Sätze und die Antworten (Ja/Nein/Offen) stimmen mit der eigenen
Rechnung überein. Vor dem PR zu klären ist Befund 1; 2 bis 6 sind Textkorrekturen.

## Erledigung

| Befund | Ergebnis |
|---|---|
| 1 (COVID 2020, § 27) | behoben: `covidLaeuft`; `verjaehrungEnde` ist dort offen zwischen dem Ende ohne und mit 40 Tagen; `verjaehrung_covid_offen`; `verjaehrung_hoechstens_zehn_jahre` und `verjaehrungEnde_monoton` setzen `covidLaeuft = false` voraus, neu `verjaehrung_nie_nach_versicherten` |
| 2 (Hemmung im Befund) | behoben in Befund, Docstring und Annahme 5 von `KHVG/Direktanspruch.lean` |
| 3 (`frage_zehn_jahre_samstag`) | behoben: keine Hemmung und Unterbrechung auch gegenüber dem Versicherten |
| 4 (28. Februar) | behoben im Befund von `KHVG/Laufzeit.lean` |
| 5 (zitierter Satz) | behoben: `Datum.monatsfrist_laenge` |
| 6 (`erhoehung_karfreitag_offen`) | behoben |
| Hinweis `kuendigungWirksamAb` | bestand schon; Annahme 3 unverändert |
| Prüfblatt, COVID-Zeile | berichtigt |

Nach dem Review ergänzt und nicht Gegenstand dieser Prüfung: Geltungsbeginn der Zweiwochenfrist des § 16 Abs 1
(`bescheinigungRechtzeitig` für Anträge vor dem 1. Juli 2007 `offen`) und der Abschnitt `## Geltungsbeginn` in
`KHVG/Laufzeit.lean`.
