# Zweites Review: Wiener Landessanitätsratsgesetz (30. 12. 2026)

Frischer Unteragent: zuerst blind aus dem Gesetzestext nachgerechnet, dann Modell und Sätze geprüft.

| Frage / Grenzfall | Meine Antwort | Modell |
|---|---|---|
| Wiederbestellung nach 3 Perioden (§ 2 Abs 3) | nein; nach >= 1 ausgelassenen Periode wieder bis 3 | gleich |
| Quorum (§ 6 Abs 1) | Vorsitz/Stv + 8 weitere o. M.; sind beide da, zählt der Stv wohl als „weiterer“ (offene Lesart) | Stv zählt nie mit (fest) |
| Enthaltung / Gleichstand | unzulässig; Vorsitz entscheidet | gleich |
| Geheim (§ 6 Abs 3) | zwingend bei § 1 Abs 2 + 3 Verlangen; sonst nicht verboten | `false` = „nicht geheim“ |
| 2 Wochen ab 1.12.2026 (§ 5 Abs 4) | 15.12. (Di) letzter Tag; 16.12. zu spät | 16.12. und jeder spätere Tag `offen` |
| 3 Monate ab 10.1.2026 (§ 9 Abs 2) | Ende 10.4. (Fr); ab 11.4. genehmigt | bis 17.4. `offen` |
| 3 Monate ab 30.11.2026 | Ende 28.2.2027 (So); 1.3. offen, ab 2.3. genehmigt | bis 7.3. `offen` |
## Funde
| # | Kl. | Datei/Deklaration | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `einberufungRechtzeitig`, `einberufung_nie_nein`, `einberufung_am_fuenfzehnten_tag` | Höchstfrist („längstens“) kann nie verletzt werden: auch Jahre später `offen`. Der Grund (Wochenende/Feiertag) trifft beim Beispiel nicht zu (15.12. Dienstag). `nie_nein` verkauft das als Eigenschaft. | `Fristende.rechtzeitigMitOderOhneVerschiebung` (offen nur zwischen den zwei Enden, danach `nein`); Satz, Befund, Annahme ändern |
| 2 | 1 | `geschaeftsordnungFiktiv` | Pauschal 7 Tage `offen`, auch bei Fristende am Werktag (11.4.2026 ist nach jeder Lesart genehmigt). Frist von Hand statt mit Kalender. | Ende über `endeAvgOderArt5`; danach `ja`; `example`s anpassen |
| 3 | 2 | Kopf „Annahmen“ gegen Docstring/Befund § 9 | Annahme sagt „keine Verschiebung im Modell“, Code und Befund geben 7 Tage `offen`. | nach Fund 2 einheitlich formulieren |
| 4 | 2 | `beschlussfaehig` | Stv nie unter den „weiteren“, auch wenn der Vorsitzende da ist: Vorsitz+Stv+7 = „nicht beschlussfähig“. Lesart fest verdrahtet, kein Satz zeigt den Unterschied. | Eingaben Vorsitz, Stv, übrige; der Fall `offen` (mindestens Gegenlesart nennen) |
| 5 | 2 | `einberufungRechtzeitig`, Annahme „Antrag“ | „welcher Fall vorliegt, ist Eingabe (nicht modelliert)“ widerspricht sich; weder dringender Fall noch 3 ordentliche Antragsteller sind Eingaben. Fristbeginn im Dringlichkeitsfall nicht geregelt. Einberufung 2020 auf Antrag 2026 = `ja`. Offen auch, ob Einladung oder Sitzung binnen 2 Wochen. | Eingaben (Antragsteller, dringend) oder Annahme ehrlich; Lesart „Einberufung = Einladung“ nennen; Tag vor Antrag abfangen |
| 6 | 2 | Befunde `beschluss`, `beschlussfaehig` | „sonst entscheidet die Mehrheit“ und „auch mit beliebig vielen“ sind nur mit Zahlen belegt (4:3; `false 20`). | Allsätze: `nein<ja → angenommen` für jedes `vorsitzJa` (und Gegenfall); `beschlussfaehig false n = false` |
| 7 | 2 | Befund § 9 „Untersagung nach dem Ende ist ohne Wirkung“ | Kein Satz und keine Eingabe trägt das (kein Untersagungsdatum). | Untersagungsdatum als Eingabe oder Satz streichen |
| 8 | 2 | `geheim_nie_ohne_personal`, `geheimAbstimmung` | „nie geheim“ sagt mehr als das Gesetz („in der Regel“; § 3 Abs 1 geheim). `false` heißt nur „nicht zwingend“. | `geheimZwingend` o. ä., Docstring entsprechend |
| 9 | 3 | `beschluss` | Quorum (§ 6 Abs 1) ist weder Eingabe noch Annahme (`beschluss 1 0 _` = angenommen). Stichentscheid, wenn Stv oder Dienstältester vorsitzt, ungeregelt/nicht genannt. | Annahme „Beschlussfähigkeit vorausgesetzt“; `vorsitzJa` bei Vertretung als Lesart |
| 10 | 4 | „Nicht modelliert“ | § 2 Abs 1: außerordentliche Mitglieder sind keine „eigenen Gremien“, sondern Mitglieder. § 11 Abs 3 Satz 2 (Verbleib im Amt) hat eine Rechtsfolge. § 4 Abs 3 und § 3 Abs 2 sind modellierbar („eigener Zuschnitt“/„eigene Liste“ trägt nicht). | Gründe berichtigen oder modellieren |
| 11 | 4 | Befund „Vierte Wiederbestellung“ | Gemeint ist die vierte Funktionsperiode (dritte Wiederbestellung). | umbenennen |
| 12 | 3 | `frage_wien_gleichstand` | Frage und Antwort „Nein“ zur Enthaltung; der Satz beweist nur den Gleichstand. | im Docstring sagen: folgt aus dem Text (Typ ohne Enthaltung) oder Frage umstellen |
| 13 | 4 | alle Sätze, Modultabelle | Sätze sind reine Entfaltungen (`decide`/`rfl`/`simp`), nicht als solche ausgewiesen; Tabellenspalte nennt Definitionen. | kennzeichnen; Sätze statt Definitionen eintragen |

## Erledigung

| # | Was geschah |
|---|---|
| 1 | `einberufungRechtzeitig` rechnet beide Fristenden (`Grundlagen.Fristende`): nach dem verschobenen Ende `nein`; `einberufung_nie_nein` entfällt. |
| 2, 3 | `geschaeftsordnungFiktiv` rechnet beide Fristenden statt sieben Tage pauschal; Annahme angepasst. |
| 4 | `beschlussfaehig` mit Vorsitz und Stellvertreter als Eingaben; der Fall mit beiden und sieben übrigen ist `offen`. |
| 5 | Annahme zum Anlass neu gefasst; Einberufung vor dem Anlass `offen`; Tag der Einberufung als Lesart genannt. |
| 6 | `beschluss_mehrheit` und `wrlsrg_beschlussfaehig_ohne_vorsitz` für alle Zahlen bewiesen. |
| 7 | `untersagt` meint nur die Untersagung innerhalb der Frist; die Aussage zur späteren Untersagung entfällt. |
| 8 | Satz umbenannt in `geheim_nicht_zwingend_ohne_personal`; Befund „zwingend geheim“. |
| 9 | Beschlussfähigkeit und Vertretung im Vorsitz als Annahmen genannt. |
| 10, 11 | „Nicht modelliert“ berichtigt; „vierte Funktionsperiode“. |
| 12 | Frage auf den Gleichstand umgestellt. |
| 13 | Befunde als Entfaltung ausgewiesen; Modultabelle nennt Sätze. |

Letzte Durchsicht vor dem PR (KI-Agent, Claude): Bestimmungen und Sätze noch einmal gelesen; ergänzt ist nur die Gegenlesart zur
Frist des § 9 Abs 2 im Frühjahr 2020.
