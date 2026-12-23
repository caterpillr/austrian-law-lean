# Bericht: Prüfungsfahrzeuge (§ 7 FSG-PV, § 12 Abs 2 FSG), 23. 12. 2026

Branch `fsg-pruefungsfahrzeug`, zweiter Teil von Issue #986. Kein Mensch hat die rechtliche Richtigkeit geprüft.

**Überholt durch `2026-12-23-pr1293-fix.md`:** Automatik (geregelt ab 19. 1. 2013, nicht erst ab 1. 1. 2014), Klasse C im Jahr 2013, Übergangsbestimmung § 17 Abs 3, D1 auf D erst seit 1. 10. 2015, Köpfe in `FSG/`, Mutationszahlen.

## Was dazukommt

* `FSGPV/Pruefungsfahrzeug.lean`: Mindestwerte für A1, A2 und A, für B, C1, C, D1 und D sowie für F; Funk; Einschränkung auf Automatik.
* `Fragen/Pruefungsfahrzeug.lean`: vier Fragen (A2 mit 300 ccm, Elektromotorrad für A, Automatik beim Lkw, alter Traktor).
* `stand/FSG-PV-10012725.json`, `site/gesetze/FSG-PV.json`: neues Gesetz im Bestand.

## Fassungen

Der Tag der Prüfung ist eine Eingabe. Verglichen sind die Fassungen seit 19. 1. 2013; davor ist das Ergebnis `offen`, bei Klasse F schon ab 1. 9. 2012 bestimmt, bei der Automatik erst ab 1. 1. 2014.

| Seit | Änderung |
|---|---|
| 1. 1. 2014 | A1 115 statt 120 ccm, A2 20 statt 25 kW und nur Motorräder der Klasse A2, Elektroregel für A1 und A2, C mit manueller Gangwahl statt acht Gängen |
| 1. 1. 2016 | Automatik: Prüfung mit Schaltgetriebe in jeder von zehn Klassen zählt, nicht nur in B |
| 1. 1. 2019 | A 50 statt 40 kW, über 175 kg, Elektroregel |
| 1. 10. 2019 | F mindestens 30 km/h |
| 1. 12. 2020 | A2 245 statt 395 ccm; Automatik: Ausnahme auch für BE, C1, C1E, D1, D1E |

## Auslegungen, bitte prüfen

* **Elektromotorräder:** Das Verhältnis kW/kg ersetzt nur den Hubraum; Leistung, Eigengewicht und Geschwindigkeit gelten weiter. Der Wortlaut der Verordnung sagt es nicht ausdrücklich, Anhang II Nr. 5.2 der Richtlinie 2006/126/EG in der Fassung der Richtlinie 2012/36/EU schon.
* **C1 auf einem Fahrzeug der Klasse C, D1 auf D:** Welche Werte gelten, ist nicht geregelt. `offen`, wenn nur die einen erfüllt sind.
* **Zugmaschinen über 50 km/h** fallen nicht in die Klasse F, § 7 Abs 3 schließt sie aber nicht aus: `offen`.

## Gesucht

Entscheidungstexte von VwGH, VfGH und Landesverwaltungsgerichten; Suchworte im Kopf des Moduls. Die Treffer sind nach Stichworten durchsucht, nicht ganz gelesen. Zur Auslegung des § 7 FSG-PV nichts gefunden.

## Nicht enthalten

* Fahrzeuge mit Anhänger (BE, C1E, CE, D1E, DE).
* Die Köpfe von `FSG/Pruefung` und `FSG/PruefungAllaussagen` sagen noch, die Verordnung sei nicht modelliert. PR #1292 ändert beide Dateien; der Verweis folgt nach dessen Merge.

## Veröffentlichte Ergebnisse, die sich ändern

Keine. Alle Antworten sind neu.

## Prüfungen

* Bau beider Module (`--wfail`): grün.
* Mutation: 322 Mutanten, 294 gültig. Im ersten Lauf überlebten acht; nach zwei neuen Sätzen und zwei weiteren Fällen sind bei den drei betroffenen Definitionen alle getötet.
* `check_sources.sh --ohne-tests`, die Selbsttests `verify/test_*.py` und `tools/zitate.py` für das neue Modul: ohne Fehler.
* `zitate_gate.py`: endet örtlich mit einer Meldung zu `BVG/Gleichheit`, das dieser PR nicht ändert.
* Nicht gelaufen: Gate, voller Build, Link-Check der Webseite.
