# Review: Landessanitätsrat Salzburg und Niederösterreich

Unabhängige semantische Prüfung von `SbgLSRG/Gesetz.lean`, `NOeLSRG/Gesetz.lean` und `Fragen/Landessanitaetsrat.lean` gegen den
Gesetzestext in Kraft am 2. Januar 2027 (Salzburg, Gesetzesnummer 10000911; Niederösterreich, Gesetzesnummer 20001269).
Kein Fund der Klasse 1. Die Rechtsprechungssuche konnte nicht wiederholt werden (kein gespeichertes Ergebnis). Keine Rechtsauskunft.

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogen oder nicht mitbewiesen, 4 kleinere Unschärfe.

| Nr. | Klasse | Stelle | Quelle | Fund | Vorschlag |
|---|---|---|---|---|---|
| 1 | 2 | `Fragen/Landessanitaetsrat.lean`, `frage_sbg_gleichstand` | Salzburg § 8 Abs 1, 3 und 4: außer dem Vorsitz mindestens sieben Teilnehmer; „Stimmenthaltung ist unzulässig.“; Befangene stimmen nicht ab | Drei Ja und drei Nein (samt Vorsitz) sind sechs Stimmen. Die Antwort setzt voraus, dass die Sitzung beschlussfähig war und niemand befangen war. Dann stimmen aber mindestens acht Personen ab. Der Sachverhalt kann so nicht vorkommen. | Vier Ja und vier Nein, `beschluss 4 4 false = some false`. |
| 2 | 2 | `frage_sbg_funktionsende` (Antwort); `SbgLSRG/Gesetz.lean`, Annahmen („Nur die Ersteinsetzung“, „nur für die erste Bestellung“), Docstring `funktionsendeAm` | Salzburg § 3: „jeweils für die Dauer von fünf Jahren“; nur „Nachbestellungen“ laufen auf die Restdauer des Vorgängers | Die Ausnahme ist die Nachbestellung, nicht jede spätere Bestellung. Eine Wiederbestellung für eine neue Periode läuft ebenfalls fünf Jahre. „Ja, bei der ersten Bestellung“ schließt sie zu Unrecht aus. | „Ja, außer Sie wurden für einen ausgeschiedenen Vorgänger nachbestellt; dann endet die Funktion mit dessen Periode.“ Annahmen und Docstring ebenso („jede Bestellung außer der Nachbestellung“). |
| 3 | 3 | `frage_noe_amtsdauer`; `NOeLSRG/Gesetz.lean`, `## Nicht modelliert` zu § 3 | NÖ § 3 Abs 4: „Während dieses Zeitraumes dürfen unaufschiebbare Beschlüsse von den bisherigen Mitgliedern des Landessanitätsrates gefasst werden“; § 2 Abs 7: Ersatzmitglied „für den Rest der Funktionsdauer“ | Die Antwort „vorbei am 31. Jänner 2028“ nennt weder die Fortführung bis zur Konstituierung (unaufschiebbare Beschlüsse der bisherigen Mitglieder, Geschäfte beim bisherigen Vorsitz) noch die Nachbestellung für den Rest der Funktionsdauer. § 3 ist nur als „Verfahren“ geführt. | In der Antwort ergänzen: „Wurden Sie für ein abberufenes Mitglied bestellt, endet Ihr Amt mit dessen Funktionsdauer. Bis sich der neue Landessanitätsrat konstituiert hat, dürfen die bisherigen Mitglieder noch unaufschiebbare Beschlüsse fassen (§ 3 Abs 4).“ Unter `## Nicht modelliert` § 3 Abs 4 so benennen. |
| 4 | 3 | `NOeLSRG/Gesetz.lean`, `beschlussNoe` (Docstring: „`ja` ist ein Beschluss, wenn die Mehrheit … erreicht ist“) | NÖ § 5 Abs 1: Anwesenheit der Hälfte der ordentlichen Mitglieder „Zur Beratung und Beschlussfassung“; Stimmübertragung nach Satz 2 | Die Funktion prüft die Beschlussfähigkeit nicht und sagt das nicht. Mit übertragenen Stimmen ist `beschlussNoe 4 0 7 false = .ja` auch bei nur einem Anwesenden möglich. Das Salzburger Modul nennt die entsprechende Voraussetzung. | In Docstring und Annahmen: „prüft die Beschlussfähigkeit nicht; die Stimmen müssen aus einer beschlussfähigen Sitzung stammen“. |
| 5 | 4 | `frage_sbg_funktionsende`, `frage_noe_amtsdauer` | Beide Gesetze nennen weder Beginn noch Zählweise (Annahmen der Module) | Die Antworten „Ja“ legen den letzten Tag fest, ohne die Lesart zu nennen (ob der 15. März 2031 noch zur Periode gehört). | Anfügen: „Ob dieser Tag noch dazugehört, sagt das Gesetz nicht; hier gilt er als erster Tag ohne Amt.“ |
| 6 | 4 | `NOeLSRG/Gesetz.lean`, `begruendungInFrist`, Annahmen; `frage_noe_ohne_vorbehalt` („Sicher ist nur …“) | NÖ § 5 Abs 5: „längstens innerhalb von acht Tagen“, ohne Beginn | Der Beginn mit dem Tag der Abstimmung ist eine Lesart, anders als im Salzburger Modul aber nicht so bezeichnet; `nein` hängt daran. | „(Lesart: ab der Abstimmung; der Text nennt keinen Beginn)“ in Annahmen und Antwort. |
| 7 | 4 | `NOeLSRG/Gesetz.lean`, `## Befunde`, letzter Punkt | § 5 Abs 5 | „Setzt einen Vorbehalt voraus“ heißt: ohne Vorbehalt nein. Das Modell sagt `offen`. | „Der Text gibt die Nachreichung nur mit Vorbehalt; was ohne ihn gilt, sagt er nicht.“ |
| 8 | 4 | `## Nicht modelliert` beider Module (NÖ § 7 Abs 2, Salzburg § 9) | NÖ § 7 Abs 2: drei Monate „ab Einlangen der Anzeige“; Salzburg § 9: zwei Drittel der abgegebenen Stimmen | Beide Gründe tragen nicht ganz: Beginn und Mehrheit stehen im Text und wären mit Eingaben rechenbar. | Als „noch nicht modelliert“ bezeichnen statt mit fehlender Regel begründen. |

Geprüft ohne Fund: Quoren (sieben außer dem Vorsitz; Hälfte der ordentlichen Mitglieder), Gleichstand, Zwei-Monats- und Acht-Tage-Grenzen
samt Wochenende, Geltungsbeginn, die drei Sätze gegen ihre Docstrings.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 1 | Frage auf vier Ja und vier Nein samt Vorsitz umgestellt, Satz ebenso. |
| 2 | Antwort, Annahmen und Docstring nennen die Nachbestellung als einzige Ausnahme. |
| 3 | Antwort nennt § 3 Abs 4 und § 2 Abs 7; § 3 Abs 4 steht unter „Nicht modelliert“. |
| 4 | Docstring von `beschlussNoe` sagt, dass die Beschlussfähigkeit nicht geprüft wird. |
| 5 | Die Salzburger und die NÖ-Antwort nennen die Zählweise als Annahme. |
| 6, 7 | Beginn der Acht-Tage-Frist als Lesart bezeichnet; Befund zum Vorbehalt berichtigt. |
| 8 | Beide Stellen als noch nicht modelliert bezeichnet. |
