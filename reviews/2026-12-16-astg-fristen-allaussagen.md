Gemini nicht verfügbar (Kontingent); Review durch einen Claude-Subagenten.

# Review: `AStG/VerfahrenAllaussagen.lean` und `Fragen/StreitbeilegungFristen.lean`

Geprüft gegen `AStG/Verfahren.lean` (Kopf und Definitionen) und `Grundlagen/Datum.lean`, `DatumJahre.lean`. Das RIS wurde nicht abgefragt. Gebaut: `AustrianLawLean.AStG.VerfahrenAllaussagen --wfail` ist grün.

## Nachgerechnet (ohne Fund)

* Drei Jahre 1095 bis 1096 Tage, Beginn +1 also 1096 bis 1097, drei Monate 89 bis 92 Tage, Ende minus Beginn 88 bis 91 (beide Enden gezählt 89 bis 92): stimmt, Richtungen richtig.
* Schranken von `loeschlage_sicher`: nicht fällig bis 1095 (Beginn mindestens 1096), im Zeitraum von 1097 (Beginn höchstens 1097) bis 1184 (Ende mindestens 1095 + 89), überfällig ab 1189 (Ende höchstens 1096 + 92 = 1188). Band 1096 und 1185 bis 1188: stimmt.
* Beispiele in `loeschzeitraum_schranken_erreicht` und `loeschlage_band_beispiele` von Hand nachgerechnet (1. 1. 2025: 1096; 1. 3. 2025: 1097 wegen 29. 2. 2028; 31. 1. 2027: 89 Tage bis 30. 4. 2030; 1. 7. 2027: 92 Tage; 31. 1. 2098 bis 30. 4. 2101: 1095 + 89 = 1184; 1. 3. 2025 bis 1. 6. 2028: 1096 + 92 = 1188). Alle Docstring-Daten stimmen. Die Beispiele erreichen 1095, 1096, 1097, 1184, 1185 und 1188; sie sind nicht leer.
* Zwölf Monate: `monateObergrenzeScharf 12 = 366`, Untergrenze 365. 365/366/367: richtig (15. 3. 2026 bis 15. 3. 2027 = 365 Tage; 15. 3. 2027 bis 15. 3. 2028 = 366 Tage). 20. 5. 2027 bis 19. 5. 2028 sind 365 Tage (Schalttag 29. 2. 2028 liegt dazwischen): richtig.
* 4. 1. 2027 + 21 = 25. 1. 2027, + 90 = 4. 4. 2027 (2027 kein Schaltjahr), Abstand 69: richtig.
* Hypothesen der Sätze (gültig, ab 2000) sind gesetzt und in den Befunden genannt. Die Annahme „Eingang der Unterlagen = Eingang der Beschwerde“ ist in Kopf, Docstring und Frage ausdrücklich als Annahme gekennzeichnet. Rechtsprechung: „keine“ stimmt mit dem Kopf von `AStG.Verfahren` überein.

## Funde

1. **Klasse 1.** `AStG/VerfahrenAllaussagen.lean`, `loeschlage_gdw` (Docstring, Zeilen 118 bis 120): „ohne die Voraussetzung stimmen die erste und die dritte Aussage nicht“. Falsch ist nur die dritte. Die erste (`nochNichtFaellig ↔ heute < Beginn`) und die zweite gelten nach der Definition von `loeschlage` auch bei Beginn nach Ende. Gegenbeispiel zur dritten: Beginn > Ende und Ende < heute < Beginn ergibt `nochNichtFaellig`, die rechte Seite „Ende < heute“ ist aber wahr. Vorschlag: „ohne die Voraussetzung stimmt die dritte Aussage nicht“.

2. **Klasse 2.** `AStG/VerfahrenAllaussagen.lean`, `loeschlage_band_beispiele` (Docstring, Zeile 314): „Die Schranke 1184 wird also nur in einem Jahrhundertjahr-Fenster erreicht.“ Das Beispiel zeigt nur ein Datum (31. 1. 2098); „nur“ ist weder bewiesen noch geprüft. Der Befund-Absatz im Kopf (Zeile 33) sagt es richtig („nicht bewiesen“), der Docstring widerspricht dem. Vorschlag: „wird im Beispiel mit Beginn 2098 erreicht (ob auch außerhalb der Lücke um 2100, ist nicht bewiesen)“.

3. **Klasse 2.** `AStG/VerfahrenAllaussagen.lean`, Befunde (Zeile 38 bis 39) und Docstring von `ablehnbar_zwoelf_monate_nach_366` (Zeile 219): „nach 366 Tagen nur dann [ablehnbar], wenn kein Schalttag in die Frist fällt“. Der Satz beweist nur die Schranken (bis 365 nie, ab 367 immer); die Genau-dann-Aussage für den 366. Tag (Länge 365 gegenüber 366) ist nicht bewiesen, nur durch zwei Beispiele gezeigt. Außerdem ist „fällt in die Frist“ bei einem Vorbringen am 29. Februar unscharf (die Frist hat dann 365 Tage, obwohl der Schalttag der Starttag ist). Vorschlag: „hängt vom Datum ab (zwei Beispiele)“ oder den Satz nachziehen.

4. **Klasse 1 (Zahl im Beispieltext, Kleinigkeit).** `AStG/VerfahrenAllaussagen.lean`, Docstring des `example` zu `ablehnbar_zwoelf_monate_nach_366` (Zeile 337 bis 338): „Eingang 367 Tage danach (20. Mai 2028 plus 1 = 21. Mai 2028 und ein Tag mehr)“. Der Eingang am 22. Mai 2028 liegt 368 Tage nach dem 20. Mai 2027 (der 21. Mai 2028 wäre der 367. Tag). Der Satz gilt (368 > 366), aber Zahl und Klammer stimmen nicht und sind verwirrend. Vorschlag: „Eingang am 22. Mai 2028 (368 Tage danach)“. Die Schranke 367 selbst wird in `einreichfrist_schranken_erreicht` erreicht.

5. **Klasse 2.** `AStG/VerfahrenAllaussagen.lean`, `verstaendigung_vor_ergebnisfrist` (Docstring Zeile 275 bis 277) und Befunde (Zeile 43 bis 45): „Wer rechtzeitig nach § 6 Abs 7 verständigt, teilt auch rechtzeitig nach § 14 Abs 1 mit“. Bewiesen ist es nur für denselben Tag (die Verständigung und die Mitteilung des Ergebnisses haben im Satz dasselbe Datum `tag`). Vorschlag: „am selben Tag“ ergänzen.

6. **Klasse 2.** `Fragen/StreitbeilegungFristen.lean`, `frage_loeschung_spaetestens` (Antwort): „Allgemein beginnt der Zeitraum 1096 oder 1097 Tage nach der Mitteilung“. Das beweist der Satz der Frage nicht, nur `loeschzeitraum_beginn_tage` im Modul (die Frage beweist die Allaussage 1188 und drei Daten). Zulässig, aber die Frage sollte auf diesen Satz verweisen oder die Zahl in den Satz aufnehmen. Die Zahl selbst ist richtig.

7. **Klasse 4.** `Fragen/StreitbeilegungFristen.lean`, `frage_ablehnung_und_ergebnis`: Doppelfrage („War das rechtzeitig, und kann sie zugleich noch bis zum Ende der 90 Tage mitteilen?“). Die Antwort beginnt mit „Ja“ für den ersten Teil; der zweite Teil wird nur unter der Annahme (gleicher Beginn) beantwortet. Vorschlag: den zweiten Teil ausdrücklich beantworten („Unter der Annahme ja, bis zum 4. April 2027“) oder getrennt fragen.

8. **Klasse 4.** `AStG/VerfahrenAllaussagen.lean`: `verstaendigung_frueher_bleibt`, `ergebnislage_mitteilung_mono`, `ergebnislage_eingang_mono` entfalten über die vorhandenen Genau-dann-Sätze nur die Definition, tragen aber im Gegensatz zu `ablehnbar_spaeter_bleibt` kein „ausgewiesen“. Ebenso `ablehnbar_nach_obergrenze` (Anwendung von `monate_obergrenze_scharf`). Vorschlag: „ausgewiesen: folgt aus …“ ergänzen.

9. **Klasse 4.** Befunde (Zeile 34), Satzname `loeschlage_rang_mono`: „Die Lage der Löschung wird nie besser“. „Besser“ ist eine Wertung ohne Maßstab; der Satz sagt nur, dass die Lage in der Reihenfolge nicht fällig, im Zeitraum, überfällig nie zurückgeht. Vorschlag: „geht nie zurück“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (`loeschlage_gdw`, „erste und dritte“) | Docstring: nur die dritte Aussage braucht die Voraussetzung. |
| 4 (Beispieltext 367 Tage) | Text: Eingang am 22. Mai 2028, 368 Tage danach. |
| 2 (Jahrhundertjahr-Fenster) | Satz gestrichen; gesagt wird nur, dass das Beispiel 1184 erreicht und anderes nicht bewiesen ist. |
| 3 (366. Tag „nur wenn kein Schalttag“) | Kopf, Befund und Frage: „je nach Datum“, beide Fälle kommen vor. |
| 5 (`verstaendigung_vor_ergebnisfrist`) | Annahme „derselbe Tag“ steht im Docstring und im Kopf; unverändert. |
| 6 (Antwort „1096 oder 1097“) | Antwort der Frage auf den bewiesenen Satz (überfällig nach mehr als 1188 Tagen) umgestellt. |
| 7 (Doppelfrage) | Die Annahme steht in der Antwort; unverändert. |
| 8 („ausgewiesen“ fehlt) | Bei den vier Sätzen ergänzt. |
| 9 („wird nie besser“) | umbenannt in „geht nie zurück“. |
