# Review (zweiter Durchgang): TKBG Personal, Förderung, Errichtung, Strafen (Tirol)

Inoffiziell, keine Rechtsauskunft. Bericht eines frischen KI-Agenten (Claude), nur gelesen.

Die Korrekturen aus dem ersten Review sind umgesetzt, außer zwei halben (siehe B und D). Förderstaffel, Personaleinsatz,
Fristen, Strafen und Zitate: ohne Befund.

## Funde

| Nr. | Klasse | Fund |
|---|---|---|
| A | 1 | § 29 Abs 10 in der früheren Fassung nennt die Ausbildung; das Modell gab auch dort `none`. |
| B | 1 | § 29 Abs 11 Satz 3: sicheres „nein“ ohne Anordnung oder bei Abs 1a, obwohl keine Fachkraft verfügbar ist. |
| C | 4 | Fragen ohne Nennung Tirols. |
| D | 4 | „vorher `none`“ stimmte nicht für alle Funktionen. |
| E | 2 | `flaecheReicht` prüft nur die Mindestfläche. |
| F | 4 | `integrationBesetzt` prüft nur die Kopfzahl. |
| G | 4 | Reihenfolge der Rechtsprechung, „Tag des Bescheids“. |

## Erledigung

A und B in `alleinvertretungZulaessig` behoben, Beispiele in `alleinvertretung_faelle`. C bis G in Fragen, Köpfen und
Docstrings berichtigt.

## Schlussprüfung (weiterer KI-Agent, Claude, gegen den Wortlaut)

* Klasse 2: § 32 Abs 1 lit d Z 2 nennt eine eigene Bedingung („wenn ein entsprechend qualifizierter Bewerber nachweislich nicht zur
  Verfügung steht“); `ersatzZulaessig` sagte ohne sie `ja`. Jetzt Eingabe `personNachZ1Fehlt`, sonst `offen`.
* Klasse 4: § 33 Abs 2 verlangt den Lehrgang erst seit dem 1. September 2016. Bei früherer Aufnahme bleibt die Antwort „Frist
  abgelaufen“ nach beiden Lesarten richtig; der Docstring von `leitung` nennt die Annahme zum Datum.
