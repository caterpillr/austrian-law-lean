# Review: ZivMediatG, Ausbildung, Antrag, Ausbildungseinrichtungen, Gremien (ZivMediat-AV)

Gegenstand: `ZivMediatG/Antrag.lean`, `ZivMediatG/Ausbildung.lean`, `ZivMediatG/Ausbildungseinrichtung.lean`, `ZivMediatG/Gremien.lean`,
die Änderungen an `ZivMediatG/Eintragung.lean`, `ZivMediatG/Pflichten.lean` und `Fragen/Mediation.lean`. Reihenfolge: zuerst
Normtexte und VwGH-Rechtssätze, eigene Antworten, dann Modell.

## Eigene Antworten vor dem Blick auf das Modell (nur Wortlaut)

| Frage | Antwort |
| --- | --- |
| Strafregisterbescheinigung vom 15.9.2026, „nicht älter als drei Monate“ | Antrag am 15.12. reicht, am 16.12. nicht (bei Messung am Antragstag, Lesart) |
| § 34, Antragstag | 30.12.2004 ja, 31.12.2004 nein; verlangt ist theoretische **und** anwendungsorientierte Ausbildung |
| § 20 Satz 2 mit § 33 Abs 6 | Ende 15.3.2020 bleibt; 16.3.2020 bis 31.12.2020 wird 31.12.2021; 1.1.2021 bleibt |
| § 27, Bericht über 2028 | 1.7.2029 ist Sonntag, also 2.7.; bei Postaufgabe bis dahin auch späterer Eingang (§ 33 Abs 3 AVG) |
| § 25, Ende 15.6.2032 | von 15.6.2031 bis 15.3.2032; Lehrgang: nicht geregelt, weder für das Begehren noch für die Aufrechterhaltung |
| § 24, fünf Jahre ab 1.3.2026 | bis 1.3.2031 |
| Anlagen 1 bis 4 | Summen 200/165 und 136/84; jede Anlage verlangt in der Supervision „davon 3 Einheiten Einzelsupervisionen“; Ziviltechniker 8 zusätzlich |

## Ergebnis

Alle Zahlen der Anlagen 1 bis 4 je Inhalt, die Summen, die Zahl 27 (§ 4 Abs 2), die Grenztage zu Strafregister, § 20, § 24, § 25 und
§ 34 (Antragstag) stimmen. Die VwGH-Zitate (X03, X05, X02) stehen so im Rechtssatz. Funde: zwei der Klasse 1, fünf der Klasse 2,
drei der Klasse 3, einige Unschärfen.

## Funde

### 1. Klasse 1: `Lage.aufrechterhaltung` gibt einem Lehrgang die Aufrechterhaltung

`(sauber .lehrgang).aufrechterhaltung .ja = .ja` (mit Lean nachgerechnet). § 25 Abs 2 spricht von den Berichten „der
Ausbildungseinrichtung“, § 25 Abs 1 nennt nur diese, und der Dateikopf sagt selbst: „das Modell gibt für Lehrgänge `none`“. Die
Funktion liest `art` dafür nicht. Vorschlag: Ergebnis `Option Wertung`, für Lehrgänge `none`, mit Satz.

### 2. Klasse 1: Die Einzelsupervisionen der Anlagen fehlen

Alle vier Anlagen verlangen in Teil 2 Nr 5 „davon 3 Einheiten Einzelsupervisionen“ (Anl 1: 26, Anl 2 bis 4: 16). `Inhalt.supervision`
kennt nur die Gesamtzahl. `alleMindestErreicht` und `genuegt` sagen `ja`, auch wenn keine einzige Einheit Einzelsupervision war. Weder
`## Lesarten` noch `## Nicht modelliert` nennen die Bedingung. Vorschlag: eigene Eingabe mit Mindestzahl 3 und Grenzsatz (2 und 3).

### 3. Klasse 2: Anrechnung ohne die Schranke des VwGH (X04)

`genuegt .eins false (fun _ => 0) .ja = .ja`: ganz ohne Mediationsausbildung „genügt“ die Ausbildung. VwGH 2006/06/0220,
`ECLI:AT:VWGH:2010:2006060220.X04`: »Daraus kann nicht abgeleitet werden, dass die Ausbildung zu einem solchen Beruf die Ausbildung zum
Mediator gänzlich oder weitgehend ersetzen könnte.« Der Rechtssatz stand in der eigenen Abfrage zu § 29 und wird in `## Rechtsprechung`
nicht angeführt (X02, X03, X05 schon). Vorschlag: X04 anführen; die Grenze („weitgehend“) als Wertung führen oder die Eingabe
`anrechnungDeckt` ausdrücklich darauf beschränken, mit Satz am Fall null Einheiten.

### 4. Klasse 2: Befund „Ein Lehrgang hat nach dem Wortlaut kein Verlängerungsrecht“

Kopf von `Ausbildungseinrichtung.lean`, `## Befunde`. Das macht aus dem Schweigen ein „nein“ und widerspricht der eigenen Lesart, dem
Satz `lehrgang_nicht_geregelt` (`none`) und der Frage `frage_lehrgang_verlaengern` („Offen“). Vorschlag: „Ob ein Lehrgang … begehren
kann, sagt § 25 Abs 1 nicht.“

### 5. Klasse 2: Postlauf nicht genannt

`berichtRechtzeitig 2025 ⟨2026, 7, 3⟩ = some .nein` (Parameter `eingang`). Gilt § 33 Abs 3 AVG, ist ein am 1.7. zur Post gegebener
Bericht rechtzeitig, auch wenn er später einlangt. `Eintragung.lean` sagt „Postlauf (§ 33 Abs 3 AVG) ist nicht modelliert“; das neue
Modul, das dieselbe Fensterfunktion für § 25 übernimmt und § 27 dazurechnet, sagt es nirgends. Vorschlag: unter `## Nicht modelliert`
nennen und `eingang` als „Einlangen ohne Postlauf“ bezeichnen.

### 6. Klasse 2: `strafregisterGenuegt` sagt „nachgewiesen“, wo nur die Bescheinigung entfällt

Mit `gesetzlicheVoraussetzung = true` ist das Ergebnis `.ja`, auch bei vorgelegter Bescheinigung mit `zweifelhafteVerurteilung := .ja`
(nachgerechnet). § 11 Abs 2 Satz 2 sagt für diesen Fall nur, dass der Nachweis nicht durch die Strafregisterbescheinigung geführt werden
muss, nicht dass die Vertrauenswürdigkeit (§ 9 Abs 1 Z 3) feststeht; Satz 1 verlangt weiter Urkunden. Vorschlag: eigener Ausgang „nicht
erforderlich“ oder Name und Docstring auf „Bescheinigung steht dem Antrag nicht entgegen“ samt genannter Annahme.

### 7. Klasse 2: Docstring von `mindest_genuegt` sagt mehr als der Satz

Der Docstring behauptet auch „wer bei einem Inhalt eine weniger hat, ist ohne Anrechnung offen bzw. … nicht ausreichend“. Bewiesen ist
nur die Ja-Seite; die andere Hälfte zeigt `eine_einheit_zu_wenig` an einem Inhalt der Anlage 1. Vorschlag: Docstring kürzen oder den
Satz je Inhalt (mit Mindestzahl über 0) beweisen.

### 8. Klasse 3: `uebergang34` prüft nicht beide Teile

§ 34 verlangt „eine theoretische und anwendungsorientierte Ausbildung“. Die Eingabe ist nur `einheitenGesamt`; 200 rein theoretische
Einheiten ergeben mit `inhaltlichGleich := .ja` ein `ja`. Weder Eingabe noch ausgewiesene Annahme.

### 9. Klasse 3: Gate und Stand

`python3 tools/module_erzeugen.py --pruefen` schlägt fehl: die vier Module fehlen in `AustrianLawLean.lean` und `site/module.md`.
`stand/ZivMediatG-20002753.json` enthält die neuen Bestimmungen (§§ 4 bis 8, 11, 12, 23 bis 29, 33, 34) nicht, für die ZivMediat-AV
(20003180) gibt es keine Datei.

### 10. Klasse 3: `beschlossen` nimmt unmögliche Eingaben an

`beschlossen 27 14 20 0 = .ja` (mehr Ja-Stimmen als Anwesende); ebenso mehr Anwesende als Mitglieder. AGENTS.md verlangt, solche
Eingaben abzufangen.

### 11. Klasse 4: Fragen und Kleinigkeiten

* `frage_eine_einheit_zu_wenig`: „Offen, ohne eine Anrechnung aus Ihrem sonstigen Beruf“ liest sich wie das Gegenteil; gemeint ist
  „Offen, solange über die Anrechnung nicht entschieden ist“.
* `frage_jahresbericht`: Auf „Bis wann“ folgt „Ja, …“. Antwort mit „Bis Montag, 2. Juli 2029“ beginnen; der Satz sollte auch den
  3.7. als zu spät zeigen.
* `frage_strafregister_zu_alt`: „drei Monate waren am 15. Dezember um“, obwohl ein Antrag am 15.12. noch reicht; besser „mit Ablauf des
  15. Dezember“.
* `frage_ausbildung_rechtsanwaeltin`: nennt „mindestens 136/84“ ohne den Vorbehalt des § 3 (Abweichung im Einzelfall nach § 10 Abs 2).
* `ausschussGroesse` ist eine unbenutzte Konstante, `ausschussImAmt` eine bloße Verneinung.
* `dauerZulaessig`: die Rechnung nach § 902 Abs 2 ABGB ist eine Lesart, steht aber nicht unter `## Lesarten`.
* X02 beginnt mit »Ausführungen dazu, dass …« und ist ein Leitsatz; so bezeichnen.

## Prüfblatt

Nachgelesen: § 3 (`NOR40041408`, Bezeichnungen), § 23, § 26, alle drei ohne eigene Rechenregel; „no effect“ trägt. § 23 Satz 3 (Ausnahme
von der Kundmachung) ist eine Befugnis und im Modulkopf genannt. Die Zeile „1-3 … Gerichte“ beschreibt § 3 nicht. Wiederholte Abfrage
`ZivMediatG 2003 §28` (Vwgh, Rechtssätze): 0 Treffer, wie angegeben. Die BVwG- und Justiz-Abfragen wurden nicht wiederholt.

## Prüfungen

`lake build AustrianLawLean.Fragen.Mediation --wfail` erfolgreich; `tools/zitate.py` über die vier neuen Module ohne Fehler; die
genannten Gegenbeispiele mit `#eval` nachgerechnet.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1: `Lage.aufrechterhaltung` ohne Art | für Lehrgänge `none` (`aufrechterhaltung_faelle`) |
| Klasse 1: Einzelsupervisionen | Eingabe `einzelsupervisionen` in `genuegt` und `genuegtAm` (mindestens drei), Satz `einzelsupervision_und_null` |
| Klasse 2: `genuegt` bei null Einheiten, Rechtssatz X04 | ohne jede Einheit `nein` (Analogie, im Docstring); X04 im Abschnitt Rechtsprechung; Leitsatz X02 entfernt |
| Klasse 2: Befund Lehrgang | neu gefasst: für Lehrgänge nicht geregelt |
| Klasse 2: Postlauf | in den Lesarten genannt (nicht modelliert) |
| Klasse 2: `strafregisterGenuegt` bei gesetzlicher Voraussetzung | `none` statt `ja` |
| Klasse 2: Docstring `mindest_genuegt` | angepasst |
| Klasse 3: § 34 beide Teile | Theorie und Anwendung je über null, zusammen 200 |
| Klasse 3: Module, `stand/` | Integrationscommit |
| Klasse 3: unmögliche Stimmenzahlen | `beschlossen` gibt `none` |
| Klasse 4 | Fragetexte berichtigt, § 3 ergänzt, `ausschussGroesse` und `ausschussImAmt` entfernt, Lesart zur Höchstdauer ergänzt |
