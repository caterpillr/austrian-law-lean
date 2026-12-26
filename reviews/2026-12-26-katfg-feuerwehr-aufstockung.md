# Review: § 5 Abs 2b KatFG 1996, Aufstockung der Feuerwehr-Mittel

Geprüft: `AustrianLawLean/KatFG/Feuerwehr2024.lean` und `AustrianLawLean/Fragen/KatFGFeuerwehr.lean`. Keine Rechtsauskunft.

## Ergebnis

Die Formel für Jahre ab 2024 stimmt: Fehlbetrag bis 140 Millionen Euro, bei genauer Erreichung 0, ein Cent darunter 1 Cent, darüber 0. Die Zitate stimmen in der Stichprobe. Nicht in Ordnung ist:

* Für die Jahre vor 2024 gibt das Modell 0 aus, obwohl die Vorfassung eine Aufstockung auf 95 Millionen Euro ab 2013 anordnete (Befund 1).
* Die Rücklage als harte Obergrenze übergeht § 5 Abs 4 (Befund 2).
* Ein Docstring sagt das Gegenteil seines Satzes (Befund 3).
* Beide Module sind nicht in `AustrianLawLean.lean` importiert (Befund 4).

So nicht fertig.

## Schritt 1 (ohne Modell)

Nur aus `katfg-par5-par7.txt` und den Signaturen. Die Signaturen verraten schon Satznamen wie `vor_2024_keine_erhoehung`.

* (a) Abs 2b gilt ab dem Jahr 2024, als Jahresregel (Aufkommen Oktober bis September bzw. November bis Oktober), nicht taggenau.
* (b) Genau 140 Millionen Euro: keine Erhöhung. Ein Cent darunter: ein Cent.
* (c) 130 Millionen Euro: 2024 sind es 10 Millionen Euro. Für 2023 gibt Abs 2b in dieser Fassung nichts (Erwartung damals: 0; durch Befund 1 überholt, was die Begründung betrifft).
* (d) „aus der Rücklage“: höchstens die vorhandene Rücklage (Deckel 30 Millionen Euro). Abs 4 („Abs. 2 bis 3“, also auch 2b) erlaubt aber bei erschöpfter Rücklage Mittel aus § 3 Z 4 lit. a und b.
* (e) Über 140 Millionen Euro: keine Erhöhung und keine Kürzung.
* Grenztage: 31.12.2023 erwartet 0 aus dieser Regel, 1.1.2024 den Fehlbetrag. § 7 enthält im Auszug keine Inkrafttretensregel für Abs 2b.

## Befunde

### 1. Klasse 1: Vor 2024 gab es eine Aufstockung, das Modell sagt 0

`erhoehung`, `vor_2024_keine_erhoehung`, das Beispiel mit 31.12.2023 und `frage_2023_keine_aufstockung`.

Die Vorfassung von § 5 (`NOR40216919`, in Kraft 1.9.2019 bis 22.7.2024, im RIS nachgelesen) lautet in Abs 2b: „Ab dem Jahr 2013 werden die Mittel … um den Betrag erhöht, um den die Summe … den Betrag von 95 Millionen Euro unterschreitet.“

* `erhoehung ⟨2023, 12, 31⟩ 0 0 = 0` ist falsch. Nach der Vorfassung wären es 95 Millionen Euro.
* Eine Summe von 90 Millionen Euro im Jahr 2023 ergibt 5 Millionen Euro, das Modell sagt 0.
* Die Antwort „Nein“ bei 130 Millionen Euro trifft im Ergebnis zu, aber nur weil 130 über 95 liegt. Die Begründung („ab dem Jahr 2024“) ist falsch.
* „Ob für frühere Jahre eine andere Regel galt, ist nicht geprüft“ rechtfertigt keine 0. Schweigen oder „nicht modelliert“ ist `none`, nicht „keine Erhöhung“.

Vorschlag: Für Jahre vor 2024 `none` (Ergebnistyp `Option Nat`), oder die Vorfassung mit 95 Millionen Euro für 2013 bis 2023 modellieren und davor `none`. Satz, Beispiele, Frage und „Geltungsbeginn“ entsprechend ändern.

### 2. Klasse 1: Die Rücklage als Obergrenze ist nicht gesichert

`erhoehungAusRuecklage`, `frage_aufstockung_130`, Abschnitt „Lesarten“, „Nicht modelliert“.

§ 5 Abs 4: „Wenn die Rücklage erschöpft ist, können für die Finanzierung der Leistungen gemäß den Abs. 2 bis 3 die Mittel aus dem Anteil gemäß § 3 Z 4 lit. a und b … verwendet werden.“ Abs 2b liegt in diesem Bereich. Ob die Aufstockung eine „Leistung“ in diesem Sinn ist, ist eine Auslegungsfrage, und die Verwendung ist ein „können“. Das Modell entscheidet sie still:

* Die Antwort „bleibt die Erhöhung bei 5 Millionen Euro“ steht als Ergebnis da.
* „Eine Erhöhung über die Rücklage hinaus … dann wäre der Betrag nicht gedeckt“ stimmt so nicht, weil Abs 4 eine Deckung vorsehen kann.
* „§ 5 Abs 4 spricht nur von Mitteln aus § 3 Z 4“ verschweigt die Folge für Abs 2b.

Dazu kommt: Nach Abs 2 dient dieselbe Rücklage auch den Naturkatastrophenschäden. `ruecklage` kann daher nur der für Abs 2b verfügbare Betrag sein, das steht nirgends.

Vorschlag: Abs 4 als offene Lesart nennen. Den Rest über der Rücklage als offen ausgeben (oder `erhoehungAusRuecklage` ausdrücklich „der aus der Rücklage gedeckte Teil“ nennen) und die Antwort der Frage so formulieren.

### 3. Klasse 2: Docstring sagt das Gegenteil

`ruecklage_begrenzt`: „Die Rücklage begrenzt die Erhöhung nie.“ Der Satz `erhoehungAusRuecklage s f a r ≤ r` sagt, dass sie sie immer begrenzt. Gemeint ist: „Die Erhöhung aus der Rücklage ist nie höher als die Rücklage.“

### 4. Klasse 3: Module nicht im Gesamtimport

`python3 tools/module_erzeugen.py --pruefen` meldet: In `AustrianLawLean.lean` fehlen `AustrianLawLean.KatFG.Feuerwehr2024` und `AustrianLawLean.Fragen.KatFGFeuerwehr`. Damit baut `lake build AustrianLawLean` die beiden nicht, und das Gate scheitert.

### 5. Klasse 2: Angaben zur Kundmachung sind falsch

Kopf, „Geltungsbeginn“ und Fassungsabsatz: Abs 2b sei „nicht mit einer Kundmachung versehen“. Die zwischengespeicherte Datei zu `NOR40263051` nennt „zuletzt geändert durch BGBl. I Nr. 126/2024“, und das RIS führt für diese Fassung das Inkrafttretensdatum 23.07.2024. Richtig bleibt, dass § 7 im konsolidierten Text keine eigene Regel zu § 5 nennt. (Den Text von BGBl. I Nr. 126/2024 selbst habe ich nicht gelesen.) Der Satz steht außerdem zweimal.

### 6. Klasse 3: Der Stichtag als `Datum` suggeriert einen Tagesbeginn

Die Fassung mit 140 Millionen Euro ist seit 23.7.2024 in Kraft und erfasst nach ihrem Wortlaut das Jahr 2024. Der 31.12.2023 und der 1.1.2024 sind daher Jahresgrenzen der Summe, keine Stichtage des Inkrafttretens. Wer als `stichtag` einen Zahlungs- oder Abfragetag einsetzt, etwa im Jänner 2025 für die Summe 2024 oder umgekehrt, bekommt die Regel eines anderen Jahres. Feld und Docstring sollten „Jahr der Summe“ sagen.

### 7. Klasse 2: Rechtsprechung überzogen

„Die Gerichte haben die Vorschrift nach diesem Stand nicht ausgelegt.“ Belegt ist nur, dass die Abfragen (laut `KatFG.Landesmittel`: VwGH 5 Treffer, Justiz 0) keine Entscheidung ergeben haben. Der Satz sollte dabei bleiben.

### 8. Klasse 4: Prosa

* `unter_grenze_fuellt_auf`: „füllt die Summe genau auf“ gilt nur ohne Begrenzung durch die Rücklage. Das sollte dort stehen.
* „Die Wortfolge „unterschreitet“ verlangt Gleichheit als Erreichen“ ist unverständlich. Gemeint ist: Bei Gleichheit wird die Grenze nicht unterschritten.
* `ruecklage_begrenzt` und `ausRuecklage_le_erhoehung` entfalten nur `min`. Das sollte im Docstring ausgewiesen sein.

## Hinweise

* `stand/`: Der Eintrag zu § 5 KatFG (`NOR40263051`) nennt unter `dateien` nur `Landesmittel.lean`, nicht das neue Modul.
* `KatFG/Landesmittel.lean` führt die Aufstockung nach § 5 Abs 2b noch unter „Nicht modelliert“.
* Dem Modul fehlt die Zeile `-- Modultabelle:`.
* Geprüft durch Lesen und im RIS. Die Lean-Dateien habe ich nicht neu übersetzt.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Klasse 1, Vorjahre 2013 bis 2023) | Nicht übernommen als Tatsache: die behauptete Fassung NOR40216919 ist im Zwischenspeicher nicht vorhanden und nicht abgefragt. Das Modell gibt vor 2024 `none` aus („nicht geregelt“), nicht 0; `vor_2024_nicht_geregelt` und `frage_2023_nicht_geregelt` sagen das. Die Fassungsgeschichte steht in RIS-WANT.md. |
| 2 (Klasse 1, Rücklage als Obergrenze) | Behoben: `erhoehungAusRuecklage` und die Rücklage-Sätze entfernt; § 5 Abs 4 und die Verwendung der Rücklage stehen als offen unter „Nicht modelliert“. |
| 3 (Klasse 2, Docstring) | Behoben: der Satz zur Rücklage mit dem Gegenteil ist mit Befund 2 entfallen. |
| 4 (Klasse 3, Gesamtimport) | Offen für die Integration (`module_erzeugen.py` läuft erst im Integrationscommit). |
| 5 (Klasse 2, Kundmachung) | Behoben: die Aussage zur fehlenden Kundmachung steht nur noch als „im Zwischenspeicher nicht enthalten“; die Fundstelle von Abs 2b ist offen (RIS-WANT.md). |
| 6 (Klasse 3, Datum) | Behoben: `Datum` bleibt nur als Stichtag der Rechnung; der Geltungsbeginn ist im Dateikopf genannt. |
| 7 (Klasse 2, Rechtsprechung) | Behoben: der Satz „Die Gerichte haben … nicht ausgelegt“ ist gestrichen; es steht nur, dass die bisherige Abfrage nichts zu § 5 ergab. |
| 8 (Klasse 4) | Behoben: Satz zur Lesart überarbeitet; `unter_grenze_fuellt_auf` nennt die Summe-Bedingung; die Rücklage-Sätze sind entfernt. |
