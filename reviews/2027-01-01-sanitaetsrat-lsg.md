# Review: Landessanitätsrat Salzburg und Niederösterreich (1. Jänner 2027)

## Prüfung
Zuerst wurden die Fragen nur aus dem Gesetzestext beantwortet, dann `AustrianLawLean/SbgLSRG/Gesetz.lean`, `AustrianLawLean/NOeLSRG/Gesetz.lean` und `AustrianLawLean/Fragen/Landessanitaetsrat.lean` verglichen.
Kein RIS-Abruf, kein Lean-Lauf; die Ergebnisse unten sind aus den Definitionen abgelesen.

## Befunde
1. **Klasse 1.** `sitzungFristgerecht` (Salzburg), `begruendungInFrist` (NÖ): Jeder Tag nach dem Fristende ergibt `offen`, auch Jahre später (Antrag 31. 1. 2026, Sitzung 31. 1. 2030: `offen`).
   Gesetz: „längstens innerhalb von zwei Monaten“ (Sbg § 5 Abs 2), „längstens innerhalb von acht Tagen“ (NÖ § 5 Abs 5).
   Offen ist nur, ob ein Endtag auf Samstag, Sonntag oder Feiertag verschoben wird. Nach dem spätesten so verschobenen Tag steht `nein` fest; fällt das Ende auf einen Werktag, schon am Folgetag (beide Enden über `Grundlagen/Fristende.lean`).
2. **Klasse 2.** `frage_noe_ohne_vorbehalt`, `begruendungInFrist`, Befunde (NÖ): „nur wer sich die Begründung in der Sitzung vorbehält“ und „Das Gesetz verlangt dafür eine Erklärung in der Sitzung“.
   Gesetz: „Jedes Mitglied kann sich vorbehalten, die nähere Begründung seiner Ansicht schriftlich nachzutragen.“ Von „in der Sitzung“ steht dort nichts.
   Die Annahmen nennen es Lesart, die Antwort gibt es als Gesetz aus und widerspricht sich im nächsten Halbsatz („ob eine spätere Erklärung genügt, ist hier nicht entschieden“).
3. **Klasse 2.** `funktionsende`/`funktionsendeAm`, `amtsende`/`amtsendeAm`, `frage_sbg_funktionsende`, `frage_noe_amtsdauer`: immer die volle Dauer.
   Sbg § 3: „Erforderliche Nachbestellungen sind auf die restliche Dauer der Funktionsperiode des Vorgängers vorzunehmen.“ und „Die Funktionsperiode des Stellvertreters des Vorsitzenden endet mit der Wahl eines neuen Stellvertreters.“
   NÖ § 2 Abs 7: „Ein abberufenes Mitglied ist für den Rest der Funktionsdauer durch ein neues zu ersetzen.“ Wer nachbestellt ist, bekommt ein falsches Datum.
   Die Tags `p3/t1/satz2`, `satz3` („Personenfrage“) und `p2/abs7` („ohne Rechenwert“) tragen nicht: Alle drei ändern das Ende. Nötig sind Eingabe oder ausgewiesene Annahme, auch in den Fragen; in NÖ zudem Verzicht und Abberufung.
4. **Klasse 2.** `beschlussfaehig` (Salzburg): Die Voraussetzung „nach ordnungsgemäßer Einberufung“ (§ 8 Abs 1) fehlt als Eingabe und als Annahme. `beschlussfaehig true 7 = true` auch ohne ordnungsgemäße Einberufung; `frage_sbg_beschlussfaehig_sechs` bleibt richtig.
5. **Klasse 2.** `funktionsende`, `amtsende`, Annahmen beider Module: „der Bestellungstag zählt nicht mit, das Ende ist der erste Tag ohne Funktion“ passt nicht zum Ergebnis. Zählt der 15. 3. 2026 nicht mit, ist der 15. 3. 2031 der letzte Tag mit Funktion, nicht der erste ohne.
   Beim 29. 2. 2028 ist der 28. 2. 2033 schon „ohne Funktion“. Das Gesetz nennt weder Beginn noch Zählweise („für die Dauer von fünf Jahren“ bzw. „beträgt drei Jahre“). Die Fragen antworten mit „Ja“ ohne diese Lesart zu nennen.
6. **Klasse 2.** `beschluss` (Salzburg): `vorsitzJa : Bool` kann einen befangenen Vorsitz nicht ausdrücken (§ 8 Abs 4: „hat es an der Beratung und Abstimmung nicht teilzunehmen“); bei Gleichstand entscheidet das Modell dann trotzdem.
   `beschluss` prüft auch die Beschlussfähigkeit nicht, ohne das zu sagen. `frage_sbg_gleichstand` (3 zu 3) ist bei Beschlussfähigkeit (Vorsitz und sieben weitere, keine Enthaltung) nur mit Befangenen nach der Sitzungsteilnahme denkbar; ein Beispiel mit 4 zu 4 wäre richtig.
7. **Klasse 2.** `sitzungFristgerecht`: Dass die zwei Monate mit dem Antragstag beginnen (Stellung oder Einlangen), sagt § 5 Abs 2 nicht; es ist nicht als Lesart mit Gegenlesart ausgewiesen. Eine Sitzung vor dem Antrag ergibt zudem `ja`.
8. **Klasse 2.** Unmögliche Eingaben liefern ein Ergebnis: NÖ `beschlussfaehig 0 0 = true` (mindestens zwei ordentliche Mitglieder, Obergrenze sieben ungeprüft, auch in `beschlussNoe`); Sbg `beschlussfaehig true 100 = true` (zwölf Mitglieder, § 2 Abs 1).
9. **Klasse 3.** Abschnitt „Geltungsbeginn“ beider Module: „Vor diesem Tag geben die Funktionen keine Antwort“ bzw. „Davor gibt das Modell keine Antwort“ stimmt nicht. `beschlussfaehig`, `beschluss`, `beschlussNoe`, `antragsberechtigt` haben kein Datum; `amtsende`, `funktionsende`, `sitzungFristgerecht`, `begruendungInFrist` antworten auch davor.
10. **Klasse 4.** NÖ Befunde: „nach dem Wortlaut offen“ und zugleich „der Text verlangt die Mehrheit der ordentlichen Mitglieder“; offen ist es wegen der zwei Lesarten, nicht nach dem Wortlaut. `mehrheitDerMitglieder` wird nirgends verwendet.
    Salzburg: Die Befunde „nicht nach einer Sitzungsperiode“ und „einen Tag später hat das Gesetz keinen Endtag mit Verschiebung geregelt“ sowie „Zählregel, nicht eine Zusatzzahl“ sind unverständlich; eigene Wörter „offen“, „nein“ stehen in Gesetzeszitat-Zeichen.

## Was geprüft und in Ordnung ist
- Die Gesetzeszitate in beiden Modulköpfen stehen wortgleich im Text (Leerzeichen und §-Zeichen bereinigt). Die zitierten NÖ-Sätze (§ 2 Abs 1 und 5, § 5 Abs 1, 2, 5) stehen gleich in den Vorfassungen.
- Sbg: zwei Antragsberechtigte, sieben Teilnehmer außer dem Vorsitz, einfache Mehrheit und Entscheidung des Vorsitzes bei Gleichstand (Vorsitz stimmt mit).
- NÖ: drei Jahre, zwei bis sieben ordentliche Mitglieder, Hälfte als Anwesenheit (vier von sieben); übertragene Stimme als offene Lesart ausgewiesen.
- `beschlussNoe`: `ja` bei Mehrheit aller ordentlichen Mitglieder, `nein` bei mehr Nein als Ja, sonst die beiden Lesarten als `offen`; `frage_noe_drei_zu_eins` ist gedeckt. `ja_impliziert_stimmenmehrheit`, `gleichstand_entscheidet_vorsitz`, `beschlussfaehig_mehr` sagen, was ihre Docstrings sagen.
- `tools/stellen.py`: alle Stellen zugeordnet. Die NÖ-Verordnung zum Landesbeitrag betrifft den Gesundheits- und Sozialfonds, nicht die modellierten Paragraphen.

## Offene Punkte
- Frühjahr 2020: Dass die COVID-19-Hemmung beide Fristen nicht erfasst, ist als Lesart ausgewiesen, aber ohne Beispiel und ohne gelesene Quelle in diesem Review. Nach Behebung von Befund 1 wirkt sie auf das Ergebnis (`nein` im Frühjahr 2020).
- Geltungsbeginn Salzburg: „ohne spätere Änderung“ wurde nicht unabhängig geprüft (nur Gesamtfassung und Zwischenspeicher, kein RIS).
- „0 Treffer“ der Rechtsprechungssuche wurde nicht nachgeprüft.
- Nicht modelliert, obwohl rechenbar: Sbg § 9 (zwei Drittel der abgegebenen Stimmen), NÖ § 7 Abs 2 (drei Monate); „kein Rechenwert“ bei § 9 trifft nicht zu.

## Erledigung

| Befund | Klasse | Was geschehen ist |
| --- | --- | --- |
| 1 Fristende ohne Grenze | 1 | `sitzungFristgerecht` und `begruendungInFrist` geben `nein` nach der äußersten Grenze (`Fristende.fristendeAvg33`, § 33 Abs 2 AVG als spätestes Ende); dazwischen `offen`. Beispiele 2. 2. 2027 (nein), 1. 2. 2027 (offen), 10. 8./11. 8. 2026. |
| 2 NÖ „in der Sitzung“ | 2 | Ohne Vorbehalt jetzt `offen` (nicht `nein`); Annahme und Frage geändert, die Frage sagt „Das ist offen“. |
| 3 Nachbestellung, Abberufung | 2 | Annahme „nur die Ersteinsetzung“ (Salzburg), Nachbestellung nach Abberufung nicht gerechnet (NÖ); Tags `p3/t1/satz2`, `satz3` und `p2/abs7` mit der richtigen Begründung; Frage: „bei der ersten Bestellung“. |
| 4 ordnungsgemäße Einberufung | 2 | Eingabe `einberufenOrdnungsgemaess` in `beschlussfaehig` und `beschlussfaehigBool`. |
| 5 Zählweise der Funktionsperiode | 2 | Annahme neu gefasst: die Funktion beginnt mit dem Bestellungstag, der Tag fünf Jahre später ist der erste Tag ohne Funktion; NÖ entsprechend. |
| 6 Befangenheit des Vorsitzes, Beschlussfähigkeit | 2 | `beschluss` prüft die Beschlussfähigkeit nicht (Annahme, im Kopf und im Doc-Kommentar); Befangene sind nicht ausdrückbar (Annahme). Die Frage zum Gleichstand nennt jetzt die Voraussetzung (beschlussfähig, niemand befangen). Das Beispiel 4 zu 4 ist nicht ergänzt: 3 zu 3 bleibt, weil es dasselbe zeigt. |
| 7 Beginn der Zwei-Monats-Frist | 2 | Annahme „Beginn am Antragstag; ob das Einlangen ist, sagt der Text nicht (Lesart)“; eine Sitzung vor dem Antragstag ist `offen`. |
| 8 unmögliche Eingaben | 2 | `beschlussfaehig` (Salzburg) `none` bei mehr als elf Teilnehmern ohne Vorsitz; (NÖ) `none` außerhalb 2 bis 7 Mitglieder und bei mehr Anwesenden als Mitgliedern; `beschlussNoe` `offen` außerhalb 2 bis 7. |
| 9 Geltungsbeginn-Abschnitt | 3 | Text neu: nur die Funktionen mit Datum (`funktionsendeAm`, `sitzungFristgerechtAm`, `amtsendeAm`, `begruendungAm`) antworten vor dem Geltungsbeginn. |
| 10 Befunde und Wortwahl | 4 | NÖ „nach dem Wortlaut offen“ ersetzt; `mehrheitDerMitglieder` wird in `beschlussNoe` verwendet; Salzburg-Befunde neu formuliert. |

Offen bleibt: die COVID-19-Lesart (Frühjahr 2020) ist nur als Lesart im Kopf und in der Zeit-Antwort ausgewiesen, nicht aus einer gelesenen Quelle; die Rechtsprechungssuche ist nur nach Wort gemacht, nicht nach Norm; „ohne spätere Änderung“ (Salzburg) nur aus der Gesamtfassung und der RIS-Tabelle, nicht unabhängig. § 9 Salzburg (Zweidrittel für die Geschäftsordnung) und NÖ § 7 (drei Monate) bleiben nicht modelliert, mit Grund im Kopf.
