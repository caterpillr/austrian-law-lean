# Review: NÖ Vater-Karenzurlaubsgesetz 2000

Unabhängige Gegenprüfung (Rechtstext, Fragen, Grenztage) von `AustrianLawLean/NOeVKG/Karenzurlaub.lean` und
`AustrianLawLean/Fragen/NoeVaterKarenzurlaub.lean` gegen die zwischengespeicherten Texte (`LNO…`) und die Gesamtfassung des
Gesetzes. Zuerst eigene Antworten zu Fragen und Grenztagen, dann Vergleich mit dem Modell. Kein RIS-Abruf. Die Abweichungen der
Funktionswerte wurden mit `#eval` nachgerechnet. Die fünf Fragen stimmen im Ergebnis mit den eigenen Antworten überein.

Klassen: 1 = falsches Ergebnis, 2 = ungenau oder überzogen, 3 = kosmetisch.

## Klasse 1

### 1.1 `dauerZweiMonateReicht`, `aufschubFrist`, `spaetestesEnde`: am Monatsende ein Tag zu viel abgezogen

Alle drei rechnen `(plusMonate …).vortag`. Fehlt der Tag im Zielmonat, hat `plusMonate` schon auf den letzten Tag gekürzt; nach der
im Kopf genannten Klemmregel endet die Frist an diesem Tag, das Modell zieht noch einen ab.

* `spaetestesEnde ⟨2028,2,29⟩` = 27. 2. 2030; erwartet 28. 2. 2030.
* `aufschubFrist ⟨2027,5,31⟩ false` = 27. 2. 2029; erwartet 28. 2. 2029 (ein Ende am 28. 2. wird zu Unrecht verneint).
* `dauerZweiMonateReicht ⟨2026,12,31⟩ ⟨2027,2,27⟩` = `true`; erwartet erst ab 28. 2. 2027. Ebenso 31. 7. bis 29. 9. 2027
  (erwartet 30. 9.).

Behebung: gemeinsame Hilfsfunktion `let z := d.plusMonate n; if z.tag < d.tag then z else z.vortag`, für alle drei verwenden;
Beispiele für 29. 2., 31. 5. und 31. 12. ergänzen. Wird die Zählweise für offen gehalten, dann an diesen Tagen beide Enden führen und
dazwischen `offen`.

### 1.2 `teilungZulaessig`: drei Teile des Vaters gelten als zulässig

§ 6 Abs 1: „kann zweimal geteilt und abwechselnd mit der Mutter in Anspruch genommen werden“. Zweimal geteilt und abwechselnd ergibt
höchstens drei Teile für beide Eltern zusammen (Vater, Mutter, Vater), für den Vater also höchstens zwei; § 10 Abs 3 Z 2 kennt auch
nur den „zweiten Karenzurlaubsteil des Vaters“. `teilung_grenzen` behauptet `teilungZulaessig [2, 2, 2] = true`, ohne zu sagen,
wessen Teile die Liste enthält. `VKG/Karenz.lean` führt die gleichlautende Regel als Plan abwechselnder Teile beider Eltern.

Behebung: die Liste ausdrücklich als alle Teile beider Eltern in ihrer Reihenfolge führen (Docstring, Kopf, Satz dazu, dass auf den
Vater höchstens zwei fallen; die Mindestdauer nur auf die Teile des Vaters anwenden), oder die Liste als Teile des Vaters führen und
auf höchstens zwei begrenzen.

### 1.3 `anspruchNachParagraph3`: `ja`, obwohl § 3 die Karenz ausschließt

§ 3 zweiter Halbsatz: gleichzeitige Karenz beider Elternteile ist außer im Fall des § 6 Abs 2 „nicht zulässig“. Die Funktion hat dafür
keine Eingabe und gibt `ja` auch, wenn die Mutter zugleich in Karenz ist. „Nicht modelliert“ sagt das, ein feststehender Ausschluss
darf aber nicht als Anspruch ausgegeben werden.

Behebung: Pflichtfelder `mutterGleichzeitigInKarenz : Bool` und `einMonatNachParagraph6Abs2 : Bool` in `Vater`; ohne die Ausnahme
`nein`. Beispiele für beide Seiten.

## Klasse 2

### 2.1 `aufschubFrist`, `spaetestesEnde`, Frage `frage_aufschub_frist`: Vorverlegung nach § 6 Abs 2 fehlt

Wird der gemeinsame Monat genommen, „endet der Anspruch auf Karenzurlaub einen Monat vor“ dem Zeitpunkt des § 4 Abs 4 erster Fall oder
§ 7 Abs 1 Satz 2. Für das Kind vom 1. 3. 2027 also 31. 10. 2028 statt 30. 11. 2028 (nur Vater). `aufschubFristEingehalten` bejaht den
30. 11. 2028, und die Antwort nennt ihn ohne Vorbehalt. Behebung: Parameter `gemeinsamerMonat : Bool` in beiden Funktionen
(Grenze 20 bzw. 17 Monate, 23 Monate für das Ende), mindestens aber der Vorbehalt in Antwort, Befund und Docstring.

### 2.2 `meldefristFruehesterBeginn`: Ende am Samstag oder Feiertag nicht verschoben

Geburt 6. 3. 2027: Ergebnis 1. 5. 2027 (Samstag und Staatsfeiertag); nach § 903 ABGB mit Art 5 EuFrÜb wie nach § 33 Abs 2 AVG ist der
3. 5. 2027 der letzte Tag. Offen ist zwischen den Rahmen nur Karfreitag und 24. Dezember, nicht Samstag, Sonntag, Feiertag. Behebung:
`Grundlagen/Fristende.lean` verwenden (wo die Rahmen auseinandergehen, ein `Ende` zwischen zwei Tagen), Grenzbeispiel ergänzen,
Text in „Nicht modelliert“ und Prüfblatt anpassen.

### 2.3 `fruehesterBeginn`: Betriebshilfe nach GSVG/BSVG liefert ein festes Datum

§ 4 Abs 2 Satz 2 verschiebt den Beginn „entsprechend dieser Verkürzung“. Eine selbständige Mutter ohne Karenzanspruch ist gerade der
Fall der ersten Frage; die Funktion hat keine Eingabe und gibt das Datum ohne Verschiebung. Die Begründung, der Wortlaut lasse offen,
ob die Tage dazukommen, ist zu stark: verschoben wird um die Verkürzung. Behebung: Eingabe `verkuerzungTage : Nat` (0, wenn keine
Betriebshilfe mit Verkürzung) und addieren, oder `Option` mit `none` in diesem Fall.

### 2.4 Befunde aus reinen Definitionsentfaltungen

`anspruch_nie_bei_bundesrecht`, `schutz_nie_vor_geburt`, `schutz_vor_geburt_bekanntgabe` und `versaeumnis_offen_bleibt` geben nur die
Definition wieder (der letzte ist `rfl`), stehen aber als „Befunde“ und zum Teil in der Modultabelle; die Docstrings weisen das nicht
aus. „Versäumte Meldung ist kein Ausschluss“ sagt zudem mehr als `offen = offen`: § 5 Abs 1 gibt nur ein „kann“, keinen Anspruch.
Behebung: im Docstring als ausgewiesen kennzeichnen, aus „Befunde“ und Modultabelle nehmen oder als Lesehinweis ohne Befundton führen;
das „kann“ nennen.

### 2.5 `## Geltungsbeginn`: Übergangsregel ohne Grundlage

„Annahme: Für Geburten davor ist die Vorfassung maßgeblich“ hat keine Stütze: Das Gesetz enthält zur Novelle 2021 keine an den
Geburtstag anknüpfende Regel (der Kopf sagt das selbst). Behebung: nur sagen, dass Fälle mit früherer Geburt nicht geprüft sind und
`gilt_fuer_geburt` deshalb `offen` gibt.

### 2.6 Justiz-Rechtsprechung mit falschem Grund nicht abgefragt

Das Prüfblatt begründet das mit der „Zuständigkeit Verwaltungsgerichte“. Das Gesetz erfasst jedes Dienstverhältnis zum Land und zu
Gemeinden, also auch Vertragsbedienstete, deren Streit (etwa über eine Kündigung) vor die Arbeits- und Sozialgerichte kommt.
Behebung: Justiz abfragen (§ 10, gleichlautende Regeln des VKG) oder den Grund berichtigen und „nicht abgefragt“ stehen lassen.

## Klasse 3

* Kopf und Fragen: „in Kraft am 29. Dezember 2026“ ist kein Inkrafttretensdatum; gemeint ist der Fassungsstichtag (Abruf 28. 12. 2026).
* `frage_aufschub_frist` beweist nur `false` für den 1. 12. 2028; den in der Antwort genannten 30. 11. 2028 ins Theorem aufnehmen.
* `frage_ein_monat`: Die Antwort nennt als zulässig „1. März bis 30. April 2027“; bei Geburt am 1. März (wie in den Fragen davor) läge
  der Beginn zu früh. Andere Monate wählen oder sagen, dass es nur um die Dauer geht.

## Stichproben ohne Befund

§ 1 (Ziel), § 15 (eigener Wirkungsbereich) und § 16 (Richtlinien) als „no effect“ bestätigt. Wortlaut-Zitate im Kopf gegen die
Gesamtfassung gelesen: keine Abweichung. Früh- und Normalgeburt (27. 4. und 25. 5. 2027), Schutzbeginn und Schutzende stimmen mit der
eigenen Rechnung.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1.1 | Behoben: `fristEnde` für alle drei Funktionen, Beispiele für 29. 2., 31. 5. und 31. 12. |
| 1.2 | Behoben: Die Liste sind die Teile des Vaters, höchstens zwei; Lesart im Docstring. |
| 1.3 | Behoben: Felder `mutterGleichzeitigInKarenz` und `einMonatNachParagraph6Abs2`. |
| 2.1 | Behoben: Parameter `gemeinsamerMonat`. |
| 2.2 | Behoben: `meldefristEnde` mit `Grundlagen/Fristende.lean`, Rahmen als Eingabe. |
| 2.3 | Behoben: Eingabe `verkuerzungTage`. |
| 2.4 | Behoben: als ausgewiesen gekennzeichnet, aus Befunden und Modultabelle genommen. |
| 2.5 | Behoben. |
| 2.6 | Justiz nach dem Titel abgefragt (28. Dezember 2026, keine Treffer in den Rechtssätzen). |
| 3 | Behoben. |
