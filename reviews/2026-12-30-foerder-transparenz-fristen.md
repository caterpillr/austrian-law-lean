# Review: Fördertransparenz, Fristen (NÖ FTG 2025, Wiener FTG), 30. Dezember 2026

Geprüft: `Foerdertransparenz/Fristen.lean`, `NOeFTG/Fristen.lean`, `WrFTG/Fristen.lean`, `Fragen/FoerdertransparenzFristen.lean`
(alle unter `AustrianLawLean/`) gegen die gespeicherten RIS-Texte (Gesamtfassung am 30. 12. 2026). Kein Netz, kein Build.
Zitate in „…“ und die Wochentage der Beispiele stimmen; verbotene Konstrukte und `-/` im Kommentar wurden nicht gefunden.

## 1.1 `richtlinienPflicht` rechnet mit dem falschen Inkrafttreten (Klasse 1)

`WrFTG/Fristen.lean` Z. 59–60, 88–91, 116–118; Kopf Z. 6–8, 29.

§ 19 Abs 1 und 2 meinen mit „dieses Gesetz“ das Stammgesetz (LGBl. Nr. 35/2021), nicht die Novelle LGBl. Nr. 53/2025. Das zeigt schon
§ 19 Abs 3 (Förderbericht „spätestens im Jahr 2023 für das Kalenderjahr 2022“). Der 19. 11. 2025 ist nur das Inkrafttretensdatum der
heutigen Dokumentfassung. Für ein 2024 beschlossenes Förderprogramm liefert `richtlinienPflicht` `.nein`, obwohl § 4 anzuwenden ist.
Behebung: Tag des Inkrafttretens des Stammgesetzes im RIS nachlesen (LGBl. 35/2021) und verwenden, oder vor dem nicht gelesenen Tag `offen`;
Beispiele Z. 116–118 ersetzen.

## 1.2 Verspätung am verschobenen Tag wird `ja` statt `offen` (Klasse 1)

`Foerdertransparenz/Fristen.lean` Z. 69–73.

Nur `.spaet` wird geprüft. Ereignis 4. 7. 2026: das Ende ist `offen` (18. 7. / 20. 7., Beispiel Z. 129), aber
`mitteilungRechtzeitig ⟨2026,7,4⟩ ⟨2026,7,20⟩ .ja = .ja`. Liegt die Meldung nach `.frueh` und nicht nach `.spaet`, muss das Ergebnis
`offen` sein (`Ende.rechtzeitig` aus `Grundlagen.Fristende` tut das). Ein Beispiel dazu fehlt.

## 1.3 § 18 Abs 2 NÖ hat keine Ausnahme für entgegenstehende Verpflichtungen (Klasse 1)

`NOeFTG/Fristen.lean` Z. 109–113; `Foerdertransparenz/Fristen.lean` Z. 91–101.

„sofern keine rechtliche Verpflichtung dem entgegensteht“ steht in § 17 Abs 2 (und Wien § 17 Abs 8), nicht in § 18 Abs 2.
`hoechstfristDaten … .ja = .nein` ist dort nicht gedeckt. Ebenso wenig gibt es dort eine „frühere selektive Löschung“. Parameter für NÖ
entfernen, oder die Übertragung als Lesart ausweisen und `offen` liefern.

## 1.4 Am Jahrestag: „nach Ablauf“ und Aufbewahrung um einen Tag falsch (Klasse 1)

`Foerdertransparenz/Fristen.lean` Z. 84–89, 106–111; `NOeFTG/Fristen.lean` Z. 121–122, 152–157.

Nach der eigenen Zählweise (Jahresfrist endet mit Ablauf des Jahrestags, so in `hoechstfristUeberschritten` und
`hoechstdauerEingehalten`):
* § 18 Abs 5 „ist nach Ablauf von drei Jahren zu löschen“: `loeschungVeroeffentlichung ⟨2026,6,1⟩ ⟨2029,6,1⟩` ist `.ja`, richtig `.nein`
  (erst ab 2. 6. 2029).
* § 18 Abs 3 „drei Jahre lang aufzubewahren“: `protokollAufbewahrung ⟨2026,6,1⟩ ⟨2029,6,1⟩ .nein` ist `.nein`, richtig `.ja`
  (der 1. 6. 2029 liegt noch in der Frist).

## 1.5 `abweichung = .ja` hebt die Aufbewahrungspflicht auch bei längerer Aufbewahrung auf (Klasse 1)

`Foerdertransparenz/Fristen.lean` Z. 103–111; `NOeFTG/Fristen.lean` Z. 115–118.

§ 18 Abs 3 erlaubt die Abweichung, wenn der Datenbestand „früher gelöscht oder länger aufbewahrt wird“, und nur „in jenem Ausmaß“. Eine
längere Aufbewahrung hebt die drei Jahre nicht auf. Die Funktion liefert dann innerhalb der Frist `.nein` und danach ebenfalls `.nein`,
obwohl länger aufbewahrt werden darf. Die beiden Richtungen als getrennte Eingaben führen (früher gelöscht / länger aufbewahrt).

## 1.6 NÖ: Meldung und Vollständigkeit ohne Geltungsbeginn (Klasse 1)

`NOeFTG/Fristen.lean` Z. 24–26, 35, 94–102.

Der Kopf sagt, `mitteilungRechtzeitigNOe` antworte für frühere Tage nicht mit einem tragenden Ergebnis und die Fristen gälten nur, wo die
Pflicht gilt. Der Code prüft nichts: `mitteilungRechtzeitigNOe ⟨2026,1,5⟩ ⟨2026,1,10⟩ .ja = .ja` (vor dem Pflichtbeginn).
`vollstaendigkeitNOe 2025` liefert eine Frist am 1./2. 3. 2026, vor dem Inkrafttreten und vor dem Pflichtbeginn;
`vollstaendigkeitNOe 2024` ebenso. Wie in `mitteilungRechtzeitigWien` den Beginn abfangen (Kategorie als Parameter) bzw. `offen`/`none`.

## 2.1 Wien: Aussagen zu Fassung und Inkrafttreten falsch (Klasse 2)

`WrFTG/Fristen.lean` Z. 6–8, 23–30, 59, 63; `Fragen/FoerdertransparenzFristen.lean` Z. 41–43.

* „§§ 4 bis 19 stehen in der Fassung LGBl. Nr. 53/2025“: § 5 (`LWI40017711`) steht in der Fassung LGBl. Nr. 39/2025, in Kraft seit
  1. 9. 2025 (gespeichertes RIS-HTML). Auch „Die Fassung gilt ab dem 19. November 2025“ trifft § 5 nicht.
* „§ 19 Abs 1: Inkrafttreten …, also 19. November 2025“: siehe 1.1.
* „Das RIS kennt für § 15 keine frühere Fassung“ / „gibt das RIS keine Vorgängerregel“: aus dem gespeicherten Text nicht belegt (nur die
  geltende Fassung wurde abgerufen). Besser: „frühere Fassungen nicht gelesen“. `offen` als Ergebnis bleibt vertretbar.

## 2.2 Karfreitag ist in der Rechnung nicht offen (Klasse 2)

`Foerdertransparenz/Fristen.lean` Z. 26–29, 53–54.

`Regel.avg33` behandelt den Karfreitag immer als freien Tag (`Grundlagen/Fristende.lean`, `Regel.frei`); `Fristkalender.karfreitagNotifiziert`
wirkt hier nicht. „der Karfreitag ist `offen`“ streichen.

## 2.3 „Satz 2“ ist Satz 3 (Klasse 2)

`Foerdertransparenz/Fristen.lean` Z. 104, `NOeFTG/Fristen.lean` Z. 116. „Davon darf …“ ist der dritte Satz des § 18 Abs 3.

## 2.4 Frage zum Förderbericht ohne Veröffentlichungstag, Zusatz nicht gedeckt (Klasse 2)

`Fragen/FoerdertransparenzFristen.lean` Z. 47–49.

Die Frage nennt nicht, wann veröffentlicht wurde; „Nein“ gilt nur für eine Veröffentlichung vor dem 2. 6. 2026 (im Satz: 1. 6. 2026).
„die Stelle muss die Daten nicht ausdrücklich löschen“ stützt kein Satz und liest sich, als dürften sie stehen bleiben. Vorschlag: „Eine
Löschung ordnet § 5 Abs 3 nicht ausdrücklich an.“

## 2.5 „Nicht modelliert“ widerspricht dem Modul (Klasse 2)

`NOeFTG/Fristen.lean` Z. 53–54: „§ 18 Abs 1 bis 4“ als nicht modelliert, obwohl Abs 2 (`hoechstfristDaten`) und Abs 3
(`protokollAufbewahrung`) modelliert sind.

## 3.1 Ausnahmen von der Mitteilungspflicht fehlen (Klasse 3)

`NOeFTG/Fristen.lean` Z. 86–92; `WrFTG/Fristen.lean` Z. 62–66; Fragen Z. 27–31.

§ 12 Abs 1 (NÖ) und § 15 Abs 1 (Wien) nehmen Entschädigungen (§ 4 bzw. § 7 Abs 1 Z 6) und Daten aus, die nach § 23 Abs 1 Z 3 TDBG 2012
übermittelt werden. Weder Eingabe noch Annahme noch „Nicht modelliert“; `…Pflicht` liefert auch dafür `.ja`, und die Frage zum 15. 10.
antwortet ohne Vorbehalt „Ja“. Wien: auch die Rechnungshofkontrolle der leistenden Stelle (§ 11) als Annahme nennen.

## 3.2 Fristbeginn in § 18 Abs 2 und 3 nicht ausgewiesen (Klasse 3)

`NOeFTG/Fristen.lean` Z. 37–42, 109–118. § 18 Abs 2 („spätestens nach Ablauf von sieben Jahren“) und Abs 3 (Protokolldaten) nennen keinen
Beginn. Das Modell nimmt still das Ende der Abwicklung bzw. das Entstehen der Daten; nur für Abs 5 steht die Annahme da.

## 4 Wortlaut und Form (Klasse 4)

* `Foerdertransparenz/Fristen.lean` Z. 37–38: „Die Wertung nimmt die Eingabe `unverzueglich` auf, wird aber nicht gerechnet“ ist unklar
  (gemeint: Unzumutbarkeit und Unverzüglichkeit werden nicht aus Tatsachen bestimmt). Z. 91–92: Klammer im Docstring verunglückt.
* Modulköpfe ohne `## Rechtsprechung` und ohne `-- Modultabelle:`; die neuen Module sind noch nicht in `AustrianLawLean.lean` erzeugt.

## Erledigung

Alle Befunde sind geprüft; Commit „Fördertransparenz: Prüfbefunde umgesetzt“ (Dateien unter `AustrianLawLean/Foerdertransparenz/`, `NOeFTG/`, `WrFTG/`, `Fragen/FoerdertransparenzFristen.lean`).

| Nr | Befund | Erledigung |
| --- | --- | --- |
| 1 | `WrFTG.richtlinienPflicht` vor dem Inkrafttreten | geändert: `offen` vor dem 19. 11. 2025; nicht entschieden, welches Inkrafttreten § 19 Abs 2 meint (Kopf) |
| 2 | `mitteilungRechtzeitig` nur `.spaet` geprüft | geändert: `ja` nur bis zum frühesten Ende; zwischen beiden `offen`; Beispiel 20. Juli |
| 3 | `hoechstfristDaten` NÖ mit Ausnahme | geändert: keine Ausnahme mehr (§ 18 Abs 2 hat keine) |
| 4 | Jahrestag-Tage | nicht geändert: die Zählweise „Zeitraum in Jahren endet am Tag vor dem Jahrestag“ steht als Annahme im Kopf; danach ist „nach Ablauf von drei Jahren“ ab dem Jahrestag fällig und der Aufbewahrungszeitraum endet am Tag davor. Beide Funktionen folgen dieser Zählweise |
| 5 | `aufbewahrungPflicht` Abweichung | geändert: Parameter `frueherLoeschbar`; „länger aufbewahrt“ ist keine Ausnahme und steht im Kopf |
| 6 | NÖ ohne Inkrafttreten | geändert: `mitteilungRechtzeitigNOe` vor 17. 3. 2026 `offen`; `vollstaendigkeitNOe` gibt `Option` (`none` vor 2026) |
| 7 | Wien-Fassung falsch | geändert: Kopf nennt LGBl. 35/2021, 39/2025 (§ 5, ab 1. 9. 2025), 53/2025 (ab 19. 11. 2025) |
| 8 | Karfreitag offen unter `avg33` | geändert: Kopf und `kal` sagen, dass `avg33` den Karfreitag immer als frei zählt |
| 9 | „Satz 2“ statt „Satz 3“ | geändert |
| 10 | Wien-Frage ohne Datum | geändert: Frage nennt Veröffentlichung am 1. 6. 2026; Satz „muss nicht ausdrücklich löschen“ gestrichen |
| 11 | „§ 18 Abs 1 bis 4“ | geändert: „Abs 1 und 4“ |
| 12 | Ausnahmen des Meldesatzes | geändert: Eingaben `ausgenommen` (NÖ und Wien), `kontrolle` (Wien) |
| 13 | Beginn § 18 Abs 2 und 3 | geändert: Annahme im Kopf; Beginn ist Eingabe |
| Kl. 4 | Satz zu `unverzueglich`, Rechtsprechung, Modultabelle, Erzeugung | Satz neu gefasst; Rechtsprechung in PR.md offen (Reader angefordert); Modultabelle nicht nötig; Erzeugung in der Integration |
