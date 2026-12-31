# Review: Berufsjägerprüfung (K-BJPG Kärnten, Berufsjägergesetz Salzburg)

Geprüft gegen die Texte in `state/topics/jagd-besondere-1/` (Krnt-10000049, Slbg-10000774). Die erwarteten Ergebnisse wurden vor dem Lesen der Funktionsrümpfe aus dem Text bestimmt. Nichts wurde mit Lean ausgeführt; die Werte sind von Hand nachgerechnet.
`K` = `AustrianLawLean/KrntBJPG/Zulassung.lean`, `S` = `AustrianLawLean/SlbgBJG/Zulassung.lean`, `F` = `AustrianLawLean/Fragen/Berufsjaeger.lean`.

## Klasse 1: falsches Ergebnis für eine Person

### 1. S `neuesRecht`, `zulassungW` (auch Kopf „Stichtag der Ausbildung“, „Geltungsbeginn“, Beispiel mit 31. 8. 2017)
Gesetz, § 9 Abs 11: „Vor dem 1. September 2017 begonnene Ausbildungen können bis zum 31. August 2022 nach den bis zum 31. August 2017 geltenden Bestimmungen zu Ende geführt werden, danach gelten auch für sie die Bestimmungen des Gesetzes LGBl Nr 28/2017.“
Modell: Jede vor dem 1. 9. 2017 begonnene Ausbildung ergibt für immer `offen`. Der zitierte Satz fehlt im Modul.
Eingabe: `ausbildungsbeginn` 31. 8. 2017, `zulassungstag` 31. 12. 2026. Mit allen Voraussetzungen kommt `offen` statt `zugelassen`; ohne Schießprüfung `offen` statt `nichtZugelassen`, ebenso `ablehnungZulaessig` `offen` statt `ja`.
Richtig: `offen` höchstens bei altem Beginn und Zulassung bis 31. 8. 2022.

### 2. F `frage_salzburg_frueher_antritt` (auch S Beispiele zu `zeitErfuellt`)
Gesetz, § 2 Abs 1 Schlussteil: „Die Zeit eines nach lit f geforderten Kursbesuches wird auf das Erfordernis der dreijährigen Ausbildungszeit angerechnet. Die Zeit der Ausbildung nach lit g wird im Ausmaß der tatsächlichen Dauer, höchstens jedoch im Ausmaß von zwölf Monaten angerechnet.“
Modell und Antwort: Verwendung ab 1. 6. 2024, Antritt „Ja, wenn die übrigen Voraussetzungen erfüllt sind“; „Am 30. November 2026 wäre es noch nicht zulässig“; ohne Zustimmung „die volle Dreijahresfrist“. Die Sätze rechnen mit `kursMonate := 0`, `forstMonate := 0`.
Falsch: Wer die übrigen Voraussetzungen erfüllt, hat den mindestens dreimonatigen Kurs (lit f) und die forstliche Ausbildung (lit g). Bei Kurs 3 und zweijähriger Forstfachschule (`forstMonate := 24`) endet die Ausbildungszeit am 1. 3. 2026. Am 30. 11. 2026 ist sie längst abgelaufen, auch ohne Zustimmung. Schon der Kurs allein verschiebt das Ende auf spätestens 1. 3. 2027, den frühen Antritt auf 1. 9. 2026. Eine „volle Dreijahresfrist“ gibt es für keinen zulassungsfähigen Bewerber.

### 3. S `zeitErfuellt`, `Bewerber.zulassungstag` (Annahme „Der Zulassungstag ist zugleich der Prüfungstag“)
Gesetz, § 2 Abs 1 lit h: „kann die Berufsjägerprüfung frühestens sechs Monate vor dem Ende der Ausbildungszeit abgelegt werden“; § 3 Abs 4: „Die Entscheidung über das Zulassungsansuchen ist dem Prüfungswerber zeitgerecht vor dem Prüfungstermin zuzustellen.“
Modell: Die Sechsmonatsgrenze wird am Tag der Zulassungsentscheidung geprüft. Das Gesetz knüpft an das Ablegen, und die Entscheidung liegt zwingend vorher. Die Annahme widerspricht also § 3 Abs 4.
Eingabe: Verwendung ab 1. 6. 2025, Kurs 3, Forst 24, `vorzeitig`, Ende 1. 3. 2027, früher Antritt ab 1. 9. 2026. Entscheidung am 20. 8. 2026 für die Prüfung am 10. 9. 2026: `nichtZugelassen` und `ablehnungZulaessig = ja`, richtig wäre zuzulassen.
Vorschlag: eigenes Feld `pruefungstag` für lit h.

### 4. S `Bewerber.jagdbetriebAnerkannt`, `tatsachenErfuellt` (Kopf „Nicht modelliert“ § 2 Abs 2 bis 4)
Gesetz, § 2 Abs 3: „Eine in einem außerhalb des Landes Salzburg gelegenen Jagdbetrieb absolvierte Ausbildung ist der Verwendung in einem Salzburger Jagdbetrieb gleichzuhalten, wenn dieser Jagdbetrieb den Voraussetzungen des Abs. 2 entspricht.“
Modell: Pflicht ist die Anerkennung durch die Salzburger Jägerschaft. Der Kopf nennt Abs 3 eine „Verwaltungsentscheidung der Jägerschaft“; der Text ordnet die Gleichhaltung selbst an.
Eingabe: Verwendung in einem Tiroler Betrieb, der Abs 2 entspricht, ohne Salzburger Anerkennung (`jagdbetriebAnerkannt := false`): `nichtZugelassen`.

### 5. S `wiederholungFruehestens` (und F `frage_salzburg_wiederholung`)
Gesetz, § 6 Abs 6: „kann die Prüfung einmal frühestens nach einem Monat wiederholt werden.“
Modell: Am Monatstag selbst (`Datum.plusMonate pruefung 1`) bereits `ja`. „Nach einem Monat“ ist bei der üblichen Fristrechnung erst nach Ablauf dieses Tages; höchstens ist es eine Lesart, die nicht genannt ist. In `anerkennung` zählt dasselbe Modul den entsprechenden Tag noch zur Frist.
Eingabe: Prüfung 1. 3. 2027, Wiederholung am 1. 4. 2027: `ja`; erwartet `offen` oder `nein` (ab 2. 4.). Ebenso Prüfung 31. 1. 2027, Tag 28. 2. 2027: `ja`.

### 6. K `terminZulaessig`
Gesetz, § 4 Abs 2: „Der Landesjägermeister hat den Prüfungstermin mindestens drei Monate vorher festzulegen“.
Modell: rechnet vorwärts mit Klemmung am Monatsende, obwohl die Frist vom Prüfungstag zurückläuft.
Eingabe: festgelegt 30. 11. 2026, Prüfung 28. 2. 2027: `true`. Drei Monate vor dem 28. 2. 2027 ist der 28. 11. 2026 (`DatumZurueck.monateZurueck`); der 30. 11. ist zu spät.

## Klasse 2: falsche Aussage oder falscher Name im Modul

### 7. K Kopf „Befunde“, erster Punkt, `zulassung_feststehend_schlaegt_offen`
Behauptet: Jede feststehend fehlende Voraussetzung ohne Nachsicht ergibt `nichtZugelassen`. Bewiesen ist es nur für `beispielBewerber` mit `schulpflicht := false`. Weder andere Voraussetzungen noch eine `nein`-Wertung sind erfasst.

### 8. S Kopf „Befunde“, erster und zweiter Punkt
Erstens: „Fehlt eine Voraussetzung des § 2 Abs 1 feststehend, ist die Zulassung `nichtZugelassen`“ ist falsch bei Ausbildungsbeginn vor dem 1. 9. 2017 (dann `offen`); ein Satz dazu fehlt.
Zweitens: „Die Ausbildungszeit endet bei 24 Monaten Forstzeit 24 Monate nach Beginn, nicht früher“ gilt nur bei `kursMonate = 0`, was lit f ausschließt. Mit Kurs 3 sind es 21 Monate. Der genannte Satz `anrechnung_forst_hoechstens_zwoelf` beschränkt nur die Anrechnung, nicht das Ende.

### 9. S `Wertungen` (Docstring)
„Wertungen, die das Gesetz dem Landesbediensteten überlässt“. Nach § 3 Abs 4 gilt: „Über die Zulassung entscheidet der Vorsitzende der Prüfungskommission.“

### 10. K Kopf „Nicht modelliert“, § 12, § 14
„gleiche Regeln, die hier nur für die Berufsjägerprüfung gelten“ ist falsch. § 14 Abs 2 weicht ab: „an die Stelle der Verwendung in einem Praxisbetrieb eine Verwendung im Jagddienst tritt“, Jagdkarten während der gesamten Verwendung, kein Tagebuch und keine Fachkurse, österreichische Staatsbürgerschaft.

### 11. S Kopf „Nicht modelliert“, § 1
„keine Rechtsfolge“ ist falsch. § 1 Abs 1: „dürfen ausschließlich Personen bestellt werden, die … erfolgreich abgelegt haben und die die dreijährige Verwendung im Sinne des § 2 Abs 1 lit h unter Berücksichtigung der vorgesehenen Anrechnungen vollständig absolviert haben.“ Wer früh antritt, darf also noch nicht bestellt werden. Dieser Hinweis fehlt bei `zeitErfuellt` und in F.

### 12. S `einreichungRechtzeitig`
Gesetz, § 3 Abs 2: „Der Einreichungstermin muss mindestens drei Wochen vor dem Prüfungstermin liegen.“ Geprüft wird die Festsetzung des Termins durch den Vorsitzenden. Der Name klingt nach rechtzeitiger Einreichung durch den Bewerber: Wer 21 Tage vorher einreicht, obwohl der Termin 28 Tage vorher lag, erhält `true`.

## Klasse 3: fehlende Ausnahme oder fehlender Hinweis

### 13. K Kopf „Nicht modelliert“: § 1 Abs 3 und 4 fehlen
Gesetz: Forstwirte und Förster „sind Berufsjägern und Jagdaufsehern gleichgestellt“ (österreichische Staatsbürger, Kenntnisse des Kärntner Rechts); Forstassistenten und Forstadjunkten den Berufsjägern, „wenn ihnen zweimal eine Jagdkarte ausgestellt worden ist.“ Sie brauchen die Prüfung nicht. Das Modul nennt § 1 nirgends.

### 14. K `praxisErfuellt` (und `beispielNachsicht`)
Gesetz, § 7 Abs 1 lit e: „während dieser Verwendungszeit durch zwei volle Jahre im Besitz von Jagdkarten“.
Unmögliche Eingaben werden nicht abgefangen: `praxisMonate := 0, anrechnungMonate := 36, jagdkartenMonate := 24` ergibt `true` (nie Jagdpraktikant gewesen). `beispielNachsicht` hat 24 Jagdkartenmonate in 20 Praxismonaten.

### 15. S `anerkennung`
Gesetz, § 7 Abs 3: „kann die Frist um ein Jahr auf höchstens insgesamt drei Jahre erstreckt werden.“
Keine Eingabe, ob erstreckt wurde. Mit und ohne Bescheid über die Erstreckung heißt es im dritten Jahr `erstreckbar`. Ob nach Ablauf der zwei Jahre noch erstreckt werden kann, sagt der Text nicht; der Kopf nennt das nicht.

### 16. K `terminZulaessig`
§ 4 Abs 2 verlangt auch: „in der Kärntner Landeszeitung sowie im Mitteilungsblatt der Kärntner Jägerschaft kundzumachen.“ Weder Eingabe noch Hinweis; „zulässig“ sagt mehr, als geprüft ist.

### 17. S `wiederholungFruehestens`
§ 6 Abs 6 setzt voraus: „Hat der Kandidat die Prüfung nicht bestanden“. Anders als K `wiederholungZulaessig` gibt es dafür keine Eingabe und keine ausgewiesene Annahme im Docstring der Funktion über den Ergebniswert hinaus.

## Klasse 4: Stil (nicht in der Zählung)

* `PRUEFBLATT.md`, Abschnitt 4, Zeile `anerkennung`: Für den 11. 1. 2030 steht einmal `erstreckbar`; das Modell und das Beispiel geben `nichtMehrErstreckbar`. Ein Beispiel für den letzten Tag (10. 1. 2030) fehlt.
* K `wiederholung_nach_drei_nein` beweist nur den Wert 3, nicht jeden Wert ab 3.
* F `frage_salzburg_wiederholung`: Die Antwort auf „Wann … und wie oft?“ beginnt mit „Nein“.

Zusammenfassung: 17 Befunde (Klasse 1: 6, Klasse 2: 6, Klasse 3: 5)

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 `AustrianLawLean/SlbgBJG/Zulassung.lean` `neuesRecht`: § 9 Abs 11 Satz 3 | Behoben: neues Recht ab Ausbildungsbeginn 1. 9. 2017 oder Zulassung ab 1. 9. 2022; Beispiele 31. 8. 2022 (offen) und 1. 9. 2022 (zugelassen). |
| 2 `AustrianLawLean/Fragen/Berufsjaeger.lean` Salzburg-Antritt | Behoben: Antwort nennt die Annahme ohne Kurs- und Forstzeit. |
| 3 `zeitErfuellt`: Zulassungstag statt Prüfungstag | Nicht behoben, offen (siehe PR.md). Im Kopf und im Prüfblatt als Annahme genannt. |
| 4 `jagdbetriebAnerkannt`, § 2 Abs 3 | Docstring korrigiert (außerhalb Salzburgs gleichzuhalten); Entscheidung über die Gleichwertigkeit bleibt Eingabe. |
| 5 `wiederholungFruehestens`: Tag nach einem Monat | Behoben: der Tag genau einen Monat danach ist `offen`; Beispiel angepasst. |
| 6 `AustrianLawLean/KrntBJPG/Zulassung.lean` `terminZulaessig`: Klemmung | Behoben: Rückrechnung mit `DatumZurueck.monateZurueck` vom Prüfungstag; Beispiel 30. 11. 2026 / 28. 2. 2027 hinzugefügt. |
| 7 Befund zu `zulassung_feststehend_schlaegt_offen` | Behoben: Befund auf den einen Fall begrenzt. |
| 8 Salzburg-Befunde | Behoben: „ohne Kurs“ und Stichtag 2022 im Befund. |
| 9 Docstring `Wertungen` (Salzburg) | Behoben: Prüfungsvorsitz und Kommission. |
| 10 Kopf K-BJPG, §§ 12, 14 | Behoben: § 14 Abs 2 als abweichend genannt. |
| 11 § 1 Abs 1 Salzburg | Im Kopf unter „Nicht modelliert“ genannt. |
| 12 `einreichungRechtzeitig` | Docstring: Terminsetzung durch den Vorsitz. |
| 13 K-BJPG § 1 Abs 3 und 4 | Im Kopf unter „Nicht modelliert“. |
| 14 `praxisErfuellt`: Jagdkarten innerhalb der Verwendung | Behoben: Jagdkartenmonate höchstens Praxismonate. |
| 15 Erstreckung der Befristung | Im Kopf unter „Nicht modelliert“. |
| 16 Kundmachung § 4 Abs 2 | Im Kopf unter „Nicht modelliert“. |
| 17 Salzburg `wiederholungFruehestens`: „nicht bestanden“ | Nur im Docstring; als Eingabe nicht eingebaut (offen). |
| Klasse 4: Prüfblatt Grenztage; `wiederholung_nach_drei_nein` | Prüfblatt korrigiert; Satz gilt jetzt für alle n ≥ 3. |

Die COVID-Hemmung 2020 (COVID-19-VwBG) ist in beiden Modulen nicht eingebaut; der Review hat das nicht bemängelt, bleibt aber offen (siehe PRUEFBLATT.md).
