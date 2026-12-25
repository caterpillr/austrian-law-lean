# Zweites Review: Besuchspflicht Salzburg, Steiermark, Burgenland (25. 12. 2026)

## Ergebnis

Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 7. Alter, Grenze 1./2. September, Umfang, Fristdaten und die Rechenergebnisse stimmen mit den gelesenen Texten.

## Befunde

### Klasse 2

1. **Salzburg, falsche Fassungsangabe (Erledigung von Befund 3/4 des ersten Reviews trägt nicht).** `SbgKBBG/Besuchspflicht.lean`, Kopf „Geltungsbeginn“ und Docstring `fassungAb`: „Die Fassung ab 1. 9. 2025 (LSB40026082, Geltung bis 31. 12. 2025)“. Die RIS-Metadaten von LSB40026082 sagen: LGBl. Nr. 51/2022, in Geltung **15. 7. 2022** bis 31. 12. 2025; „ab 1. 9. 2025“ ist durch nichts belegt. Zudem fehlt die Fassung 1. 1. bis 30. 4. 2026 (nicht gelesen), trotzdem gibt `pflichtZum ⟨2026, 2, 1⟩` eine Antwort und der Kopf sagt „Kalenderjahr 2025 oder später“. Richtig: die Geltung nennen, wie sie im RIS steht, und die Lücke ausweisen.
2. **Stichtag statt Beginnjahr, alle drei Module.** Salzburg: „gilt … für Besuchspflichten, die im Kalenderjahr 2025 oder später beginnen; … für sie gibt `pflichtZum` `nichtModelliert`“. Burgenland: „für Kindergartenjahre ab 2024/25“. `pflichtZum`/`pflichtigZum` prüfen aber nur den Tag der Frage. Gegenbeispiele: `SbgKBBG pflichtZum ⟨2026,12,25⟩ ⟨true,⟨2015,3,1⟩,false,false⟩ = .beginntIn 2020`; `BgldKBBG pflichtigZum ⟨2026,12,25⟩ musterKind 2020` gibt `some false` statt `none`. Steiermark ebenso (Geburt 2012 ergibt `beginntIn 2017`, vor dem Gesetz von 2019; der Kopf dort spricht von Stichtagen, behauptet also weniger). `pflicht`/`pflichtig` haben gar keine Grenze. Abhilfe: Grenze am Beginnjahr prüfen oder den Kopf auf „Tag der Frage“ ändern.

### Klasse 3

3. **`frage_sbg_1_september`:** „Muss … eine Kinderbetreuungseinrichtung besuchen? Ja.“ § 22 Abs 2a und 2b erlauben die Erfüllung auf Antrag in häuslicher Erziehung bzw. nach Anzeige bei Tageseltern. Die Antwort nennt nur die Befreiungen (Abs 5, 6). Ein Satz dazu fehlt.
4. **`frage_stmk_vier_tage`:** „Reicht es …, das Kind an vier Tagen … zu betreuen? Nein.“ Das gilt für den Besuch der Einrichtung (§ 38 Abs 1). Bei bewilligter Ausnahme nach § 37 Abs 1 Z 5 (Tageseltern, mindestens 20 Wochenstunden, keine Tageszahl) oder Z 6 (häusliche Erziehung) reicht es. Frage oder Antwort auf „die Einrichtung besuchen“ einschränken.
5. **`site/befunde.md`, „Drei Länder, drei Stichtage“:** Der Punkt zeigt in allen drei Ländern denselben Stichtag (1./2. September); unterschiedlich sind nur Salzburgs offene Lesart und die Schulpflicht im Burgenland. Auch fehlen das Geburtsjahr 2020 („ab September 2025“ gilt nur dafür) und „ohne Befreiung“.
6. **Burgenland, Antragsfrist:** § 24 Abs 7 Satz 2 erlaubt in begründeten Fällen den Antrag noch bis vor Beginn des Kindergartenjahres. Das steht weder beim Zitat noch bei `antragsfrist` noch unter „Nicht modelliert“; „Ende Februar“ wirkt wie eine Ausschlussfrist.

### Klasse 4

7. Salzburg, Lesart 1: „zwischen 2. September und 31. Dezember das fünfte Lebensjahr vollendet“. Richtig ist 1. September bis 31. Dezember (Geburt 2. 9. vollendet mit Ablauf des 1. 9.).
8. Salzburg, Zeile „Modultabelle“: offen ist die Geburt vom 2. 9. bis einschließlich 1. 1., nicht nur bis 31. 12. (`grenze_1_januar`).
9. `frage_bgld_15_oktober`: „erst am 15. Oktober 2025 vollendet“; nach der Zählweise des Moduls mit Ablauf des 14. Oktober. Der Satz setzt zudem für 2025 `schulpflichtImFolgejahr := true`, obwohl die Frage Schulpflicht erst 2027 nennt (gegen den Docstring des Feldes; Ergebnis wegen des Alters richtig).
10. Steiermark, Befunde: „Die Grenze entspricht Grenze des Salzburger Abs 1“ (Artikel fehlt); „Am 1. September geborene Kinder beginnen im Jahr 2025“ ohne Geburtsjahr 2020.
11. Salzburg, Kopf und Docstring `pflicht`: „Die Gegenlesart der Frage, welches Jahr gilt, ist …“ und „Lesart 1 … Beginn im Jahr des Wortlauts von Abs 3, wo die beiden Lesarten übereinstimmen“ sind kaum verständlich.
12. Salzburg: Das Ende der Pflicht (Abs 3, Beginn der Hauptferien) steht im Zitat, ist aber weder modelliert noch unter „Nicht modelliert“ genannt (dort nur Satz 2 bis 4).
13. Fragen für Laien: „das Fenster nach § 36 Abs 1 endet“, „Lesart im Modul, Kopf“, „Das Modell gibt beide Jahre an“ sind Werkstattsprache. Das Bundesland steht in jeder Frage, nicht in jeder Antwort (zusammen gelesen ausreichend).

## Eigene Antworten

| Geburt | Salzburg | Steiermark | Burgenland (schulpflichtig im Folgejahr) |
|---|---|---|---|
| 1. 1. 2020 | offen 2024/2025 | 2025 | 2025 |
| 29. 2. 2020, 31. 8. 2020, 1. 9. 2020 | 2025 | 2025 | 2025 |
| 2. 9. 2020, 31. 12. 2020, 1. 1. 2021 | Abs 1: 2026, Abs 3: 2025 | 2026 | 2026 |

Umfang: Salzburg und Burgenland vier Tage/20 Stunden als Untergrenzen, Steiermark fünf Tage/20 Stunden in der Einrichtung. Die Tabelle deckt sich mit dem Modell. Bei den Fragen weiche ich nur in den Vorbehalten ab (Befunde 3, 4). Die ersten Zeilen der Antworten waren beim Auslesen der Fragen schon sichtbar; insoweit ist der Vergleich nicht unabhängig.

## Nicht geprüft

- Salzburg § 22 in der Fassung 1. 1. bis 30. 4. 2026; Burgenland § 24 Juli 2022 bis September 2024.
- Steiermark §§ 68c, 69a und die Inkrafttretensbestimmung zu LGBl. Nr. 83/2026; SchPflG und Schulzeitgesetze.
- Rechtsprechung (keine Abfragen), Wortlautprüfung mit `tools/zitate.py`, `lake build`. Funktionswerte sind aus den Definitionen gelesen, nicht ausgeführt.

## Erledigung

1 und 2: Die Fassung LSB40026082 ist mit ihrer Geltung laut RIS genannt, die Lücke 1. 1. bis 30. 4. 2026 gibt `nichtModelliert`.
`pflichtZum` und `pflichtigZum` prüfen jetzt auch das Beginnjahr (Salzburg ab 2022, Steiermark ab 2021, Burgenland ab 2025/26);
`bekanntgabeFrist` gibt vor 2021 `none`. 3, 4: Vorbehalte in den Antworten ergänzt. 5: Befund neu gefasst. 6: Satz 2 zitiert und
unter „Nicht modelliert“ genannt. 7 bis 13: Texte berichtigt. Zusätzlich aus einer Prüfung nur der Sätze: je Modul ein Satz für
alle Geburtstage (`beginn_gleich`, `beginn_offen`, `fensterJahr_alle`, `alter_erfuellt_gdw`), Satznamen mit Landeskürzel.

Nachtrag aus der Schlussprüfung (25. 12. 2026): Die Salzburger Fassung vom 1. 1. bis 30. 4. 2026 (LSB40030208) ist jetzt gelesen. Die
modellierten Stellen lauten gleich, `pflichtZum` antwortet daher auch für diese Zeit. Die Antwort `offen` für Geburten im Herbst
nennt jetzt, dass das Jahr nach Abs 1 näher liegt. Steiermark: § 38 Abs 1 gilt seit 14. 9. 2020 (vorher stand dort das Datum der
Dokumentation).
