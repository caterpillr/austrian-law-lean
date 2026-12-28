# Review: Salzburger L-VBG 2000, Teilzeit, Karenz, Auszeiten, Entgelt (vor dem PR), 28. 12. 2026

Geprüft: `SbgLVBG/Teilzeit.lean`, `Karenz.lean`, `Auszeiten.lean`, `Entgelt.lean`, `Fragen/SbgLandesdienstAuszeiten.lean` und die
drei neuen Zeilen in `site/meldepflichten.md` und `site/fristen.md`, gegen den gespeicherten Gesetzestext. Keine RIS-Abfrage, nicht mit
Lean nachgerechnet (die Ergebnisse folgen aus den Definitionen). Einschränkung des ersten Schritts: Die Fragetexte wurden zusammen mit
den Antworten ausgegeben, die eigenen Antworten sind daher nicht unbeeinflusst. Das frühere Review wurde erst danach gelesen.
Kein Mensch hat die rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Teilzeit.herabsetzungImRahmen`, `bildungsteilzeitVereinbar`, `wiedereingliederungVereinbar`.** Das Modell rechnet die
   Herabsetzung als Vollzeit minus neue Dienstzeit. Das stimmt nur, wenn vorher Vollzeit gearbeitet wird.
   § 22a Abs 1 verlangt eine Herabsetzung „um mindestens ein Viertel und höchstens die Hälfte des für Vollbeschäftigung vorgesehenen
   Ausmaßes“: Die Vollzeit ist nur das Maß, herabgesetzt wird die bisherige Wochendienstzeit. § 22b Abs 3 nennt die Vollzeit gar nicht,
   sondern die „Herabsetzung der regelmäßigen Wochendienstzeit“.
   Gegenbeispiele (§ 22a, Vollzeit 40 Stunden, bisher 30): auf 24 Stunden sind es 6 Stunden, weniger als ein Viertel, das Modell
   sagt `ja`; auf 18 Stunden sind es 12 Stunden, zulässig, das Modell sagt `nein`. § 22b, bisher 30, neu 24: 20 % der eigenen Zeit,
   das Modell sagt mit `vollMinuten := 2400` `ja`.
   Vorschlag: Feld `bisherMinuten`. § 22a: `vollMinuten ≤ 4 * (bisherMinuten - neuMinuten)` und
   `2 * (bisherMinuten - neuMinuten) ≤ vollMinuten`; § 22b: beide Grenzen an `bisherMinuten`. Docstring anpassen.
2. **`Teilzeit.neuerlicheBildungsteilzeit`, `Karenz.abstandEingehalten` (und die beiden Vereinbarkeiten).** Beide Sperren gelten für
   den Tag der Vereinbarung: „kann frühestens nach dem Ablauf von vier Jahren ab dem Antritt der letzten Bildungsteilzeit vereinbart
   werden“ (§ 22a Abs 2), „kann erst drei Jahre nach der Rückkehr aus einer Bildungskarenz vereinbart werden“ (§ 35a Abs 1). Das
   Modell vergleicht den `beginn` der neuen Teilzeit bzw. Karenz.
   Gegenbeispiel: letzter Antritt 1. 3. 2022, Vereinbarung am 10. 1. 2026 mit Beginn 1. 4. 2026: Modell `ja`, nach dem Text darf
   noch nicht vereinbart werden.
   Vorschlag: Feld `vereinbartAm` (wie bei `Wiedereingliederung`) und damit vergleichen.
3. **`Auszeiten.hospizZuGewaehren`, Parameter `vorher`.** Der Docstring zählt „frühere Freistellungen für dasselbe Kind“. § 41b
   Abs 1a zählt „je Anlassfall“, die zwei weiteren Male betreffen eine weitere Therapie desselben Falls.
   Gegenbeispiel: Freistellung wegen einer früheren Erkrankung, Jahre später neuer Anlassfall, fünf Monate:
   `vorher = 1`, `weitereTherapie = false` ergibt `false`; nach dem Text sind sie zu gewähren.
   Vorschlag: `vorher` als „frühere Freistellungen für denselben Anlassfall“ beschreiben; „dieses Anlassfalls“ bei `monate` als
   „dieser Freistellung“.

## Klasse 2: falsche oder nicht gedeckte Aussage

4. **`Fragen.frage_hospiz_neun`.** Antwort „Ja“, ohne den gemeinsamen Haushalt zu nennen. § 41b Abs 1 erfasst nur „im gemeinsamen
   Haushalt lebende schwerst erkrankte Kinder“. Vorschlag: in der Frage „Ihr schwerst erkranktes Kind, das bei Ihnen lebt“, in der
   Antwort die Bedingung.
5. **Kopf `Karenz`, Lesarten, § 38 Abs 1 Z 3.** Dort steht, „gemäß Z 2“ werde so gelesen, „dass auch die gänzliche Beanspruchung …
   nötig ist“. `anspruchAngehoerige` gibt ohne sie `.offen`, so sagt es auch sein Docstring. Vorschlag: Lesart auf „ist offen“ ändern.
6. **Kopf `Karenz`, ‚Nicht modelliert‘.** „§ 35 Abs 1 … außer als Voraussetzung `zwingendeGruende`“: Keine Funktion zu § 35 hat
   diese Eingabe, sie gehört zur Bildungskarenz (§ 35a). Vorschlag: „§ 35 Abs 1 (Gewährung nach Ansuchen, zwingende dienstliche
   Gründe) ist nicht modelliert“.
7. **`Fragen.frage_pflegekarenz_vorrueckung` und `frage_sonstige_karenz`.** Beide antworten allgemein zur Vorrückung. § 36 Abs 3
   spricht von den Entlohnungsstufen nach § 53; § 53 steht im 8. Abschnitt, der nach § 41c nur für vor 2016 begründete
   Dienstverhältnisse ohne Erklärung gilt. Vorschlag: in beide Fragen „altes Dienstverhältnis“ (wie bei `frage_vorrueckung`).
8. **`site/befunde.md`, „Auszeiten im Salzburger Landesdienst“.** „Die Bildungsteilzeit braucht drei Jahre Dienst“ ohne die
   Ausnahme (SALK, Mangelberuf: sechs Monate, § 22a Abs 1). Vorschlag: „in der Regel drei Jahre“ mit der Ausnahme.

## Klasse 3

Kein Fund.

## Klasse 4: Unschärfen

9. `site/meldepflichten.md`, Frühkarenz: „vor dem Geburtstermin“; § 35b Abs 2 sagt „vor dem voraussichtlichen Geburtstermin“
   (ebenso der Docstring `kind_fruehkarenz_salzburg_land`).
10. Die SALK-Ausnahme verlangt auch eine „im Dienstgeberinteresse gelegene Ausbildung“; das fehlt in der Antwort zu
    `frage_bildungsteilzeit_zu_frueh`, im Zitatblock und im Befund von `Teilzeit`.
11. `Karenz.meldungRechtzeitig`: verschiebt ein Ende am freien Tag (dann `offen`), weder Docstring noch Lesarten sagen das.
12. `Karenz`: Vorzeitiges Ende bei Aufhebung des Haushalts (§ 35b Abs 1 letzter Satz) und die unverzügliche Mitteilung (§ 35b Abs 2
    letzter Satz) sind weder modelliert noch unter ‚Nicht modelliert‘.
13. `Auszeiten.kurVoraussetzungen`: `gutachtenImAusland` ersetzt die Voraussetzungen nur für Bedienstete mit Dienst im Ausland
    bei einer österreichischen Dienststelle oder als Vertreter bei einer zwischenstaatlichen Organisation (§ 40 Abs 3); der
    Docstring nennt das nicht.
14. `Teilzeit`, ‚Nicht modelliert‘: „§ 1 Abs 2 und 3“; Abs 2 ist entfallen.
15. `antritt_grenze`: Der Docstring nennt den 2. 4. als spätesten Antritt, geprüft werden nur 2. 4. und 8. 4.; der 3. 4. (`.nein`)
    fehlt im Satz (er steht nur mittelbar in der Fristenübersicht).

## Ohne Befund

* Übersichtszeilen: Paragraphen, Dauer, Beginn, Adressat und Dokumentnummern (`LSB40023122`, `LSB40027290`, `LSB40020227`) stimmen
  mit Text und Modulköpfen. „Nicht mehr möglich“ beim verspäteten Antritt folgt aus „muss spätestens … angetreten werden“; eine
  Rechtsfolge nennt der Text nicht ausdrücklich.
* Prüfblatt: §§ 34 und 41 als „ohne Wirkung“ nachgelesen, dazu § 87 Abs 7 (Ersatz-Beförderungsstichtag, betrifft nur die nicht
  modellierte Beförderung). Keine Einwände.
* Grenztage § 22b Abs 5, § 35 Abs 3, § 35b, § 37 Abs 1, § 41a, § 53 Abs 3; Haftkürzung; Außerkrafttreten am 30. 6. 2027.
* Fragen zu Frühkarenz, Pflegegeldstufe 2, Rahmenzeit, Entgelt, Vorrückung und Wiedereingliederung.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `herabsetzungImRahmen` misst von der bisherigen Wochendienstzeit (Feld `bisherMinuten`); Maß bei § 22a das Vollausmaß, bei § 22b die bisherige Zeit (als Lesart genannt); Beispiele mit 30 Stunden. |
| 2 | Die Sperren rechnen bis zum Tag der Vereinbarung (Feld `vereinbartAm`). |
| 3 | `vorher` und `monate` im Docstring auf den Anlassfall bzw. diese Freistellung bezogen. |
| 4 bis 8 | Frage mit gemeinsamem Haushalt, Lesart zu § 38 Abs 1 Z 3 auf offen, „Nicht modelliert“ zu § 35 Abs 1 berichtigt, Fragen zur Vorrückung mit altem Dienstverhältnis, Befund mit Ausnahme der SALK. |
| 9 bis 15 | „voraussichtlich“, „im Dienstgeberinteresse“, Lesart zum freien Tag, § 35b unter „Nicht modelliert“, § 40 Abs 3, § 1 Abs 3, `antritt_grenze` mit dem 3. April. |
| Nachprüfung vor dem PR, 1 | `vorrueckungstermin`, `frage_vorrueckung`: Ein Vorrückungsstichtag 2022 ist bei Dienstverhältnissen aus der Zeit vor 2016 nicht möglich (§ 54 Abs 3: mindestens zwei Jahre vor der Anstellung). Ab dem 1. 1. 2014 jetzt `none`; Beispiele und Frage auf 2012 umgestellt. |
| Nachprüfung vor dem PR, 2 | `hospizZuGewaehren`: Eine frühere Freistellung im selben Anlassfall zählt zur Gesamtdauer (§ 41b Abs 1a Satz 2); bisher ergab eine zweite Sterbebegleitung von drei Monaten ein sicheres Ja. Jetzt `none`. |
