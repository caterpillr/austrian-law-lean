# Review 2026-12-29: BekenntnisgemeinschaftenG, Anerkennungsgesetz 1874, Fragen Religionsgesellschaften

Geprüft: `BekenntnisgemeinschaftenG/Rechtspersoenlichkeit.lean`, `AnerkennungG1874/Anerkennung.lean`, `Fragen/Religionsgesellschaften.lean` (je unter `AustrianLawLean/`). Zuerst Antworten aus dem Gesetzestext, dann Vergleich mit dem Code. `tools/zitate.py` über die beiden Module: OK. Gebaut wurde nicht.

**Gesamturteil: mit Änderungen.** Vor dem Commit muss mindestens Befund 1 behoben werden.

## Befunde

1. **Klasse 1** · `AnerkennungG1874.paragraph1` (auch `anerkennung`, `anerkennung_ohne_cultusgemeinde`, `Fragen…frage_anerkennung_ohne_cultusgemeinde`, Lesart „§ 1 Z 2“) · § 1 Z 2: Verlangt ist, „daß die Errichtung und der Bestand“ einer Cultusgemeinde „gesichert ist“, nicht, dass es schon eine gibt. Meine Antwort auf „noch keine Cultusgemeinde“: offen (ja, wenn Errichtung und Bestand gesichert sind). Modell und Frage: nein. Umgekehrt gibt `cultusgemeinden = 1` ein ja, ohne dass der gesicherte Bestand geprüft ist. Auch §§ 2, 4, 5 und 7 setzen die Genehmigung der Gemeinde nicht vor die Anerkennung. Vorschlag: Zahl durch eine Wertung „Errichtung und Bestand gesichert“ ersetzen.
2. **Klasse 2** · `anstellungFrei`, Parameter `einwendung` · § 11 Satz 3: Eine Einwendung nach Ablauf der 30 Tage hindert nicht (Antwort: ja). Das Modell hat weder ein Datum noch die Annahme „fristgerecht“; eine verspätete Einwendung ergibt `offen` oder mit `berufungAbgewiesen` `nein`. Docstring und Kopf: nur fristgerechte Einwendung, oder Datum als Eingabe.
3. **Klasse 2** · `anstellungFrei`, Kopf („hemmt sie“, „gilt die Hemmung des § 2“), `frage_seelsorge_fruehjahr_2020` · Ob das eine Entscheidungsfrist (§ 2 COVID-19-VwBG) oder eine Frist im anhängigen Verfahren (§ 1 Abs 1: Neubeginn am 1. Mai) ist, lässt `GrundverkehrFrist` offen. `behoerdenfrist` rechnet nur § 2. Nach der anderen Lesart liefe die Frist ab 1. Mai neu (31. 5. 2020, verschoben bis 2. 6.). Das Modell sagt am 12. Mai 2020 sicher `ja`, meine Antwort: offen. Entweder `leistungsfristAnhaengig` mit dem neuen Ende verwenden oder die Lesart nennen.
4. **Klasse 3** · `anstellungFrei`, `frage_seelsorge_ohne_einwendung` („Darf sie … angestellt werden? Ja“) · §§ 10, 11 Satz 6: `ja` heißt nur „keine Einwendung steht entgegen“. Staatsbürgerschaft, Gymnasium, Vorwurfsfreiheit und bei mehr als einer Gemeinde die Bestätigung des Ministers bleiben nötig. Die Frage nennt das nicht.
5. **Klasse 3** · `aufhebungNach11a` · § 11a Abs 1 Z 1 erfasst nur Voraussetzungen nach § 11 Z 2 bis 4, nicht Z 1 (Dauer, 2 vT). Z 3 bis 5 verlangen Aufforderung und Fortbestehen bzw. Nichterfüllung. Docstring und Parameternamen sagen beides nicht; wer 17 999 Angehörige als `z1Wegfall = ja` eingibt, bekommt fälschlich die Aufhebung.
6. **Klasse 3** · `frage_grundeinstellung_offen` · § 11 Z 4: Die Frage nennt Zahlen, Dauer und Zweckbindung, das Theorem setzt zusätzlich Z 4 = ja. Annahme nennen. „anerkennungsfähig“ prüft nur § 11, nicht § 1 des Gesetzes von 1874.
7. **Klasse 3** · `konstituierungZulaessig`, `seelsorgerZulaessig` · § 5 Satz 2 und § 10 nennen notwendige Bedingungen („Vor … darf … nicht“, „nur“). Das `ja` bei erfüllter Bedingung verspricht mit „Zulässig“ zu viel (etwa ohne Anzeige nach § 11). Offen lassen oder im Docstring begrenzen.
8. **Klasse 3** · `anerkennung` · § 1 Einleitung: „eines bisher gesetzlich nicht anerkannten Religionsbekenntnisses“ fehlt als Eingabe und als Annahme; ein schon anerkanntes Bekenntnis bekommt `ja`.
9. **Klasse 4** · `Anerkennung.lean`, Kopf und Docstrings · § 11 ist falsch gezählt: Die 30 Tage sind Satz 3, die Berufung Satz 4, „nicht stattfinden“ Satz 5, die Bestätigung Satz 6 (im Modul: Satz 1, 1–4, 4, 5).
10. **Klasse 4** · `Anerkennung.lean`, „Nicht modelliert“ · § 7 regelt die Beitrittserklärung vor der politischen Behörde (mit Wirkung einer Austrittserklärung), nicht den „Austritt“.
11. **Klasse 4** · `Anerkennung.lean`, Lesart Einwendungsfrist · Sie nennt „§ 33 Abs 2 AVG oder Art 5 EuFrÜb“; `behoerdenfrist` (`endeMitOderOhne`) rechnet nur den AVG-Werktag, offen ob überhaupt verschoben wird.
12. **Klasse 4** · `Rechtspersoenlichkeit.lean`, Beispiel zu `dreihundertPersonen` · „Vertretungsbedingung (§ 3 Abs 3)“: Es ist die Mitgliederzahl; die Vertretung steht in Abs 1.
13. **Klasse 4** · `Rechtspersoenlichkeit.lean`, Kopf · Abschnitt „Nicht modelliert“ fehlt (etwa § 9 Abs 1 und Abs 2 Z 1, 3, 4; § 11a Abs 2; § 3 Abs 1, 2, 4). Beim VwGH-Satz X05 fehlt die Bedingung: „andere geeignete Form“ nur, wenn die Volkszählung den Nachweis nicht erlaubt.
14. **Klasse 4** · `Fragen` · `frage_austritt_gegenueber_gemeinschaft` belegt „wäre ein Austritt“ mit `austritt_nie_nein`, der nur „nie nein“ sagt. In `frage_seelsorge_ohne_einwendung` ist der Satz „danach hat die Landesbehörde keine Einwendung mehr erhoben“ unverständlich (gemeint: ohne Einwendung bis dahin ist die Anstellung frei).

## Selbst gerechnete Grenzfälle

| Fall | meine Antwort | Modell |
| --- | --- | --- |
| 299 / 300 Personen (§ 3 Abs 3) | nein / ja | trifft |
| 17 999 / 18 000 bei 9 000 000; 16 803 / 16 804 bei 8 401 940 | nein / ja | trifft |
| 239 / 240 Monate (§ 11 Z 1 lit a); `(a ∨ b ∨ c) ∧ d` | nein / ja; Lesart nötig | trifft, Lesart genannt |
| Anzeige 2. 3. 2026: 1. 4. / 2. 4. ohne Einwendung | offen / keine Einwendung hindert | trifft (siehe Befund 4) |
| 30. Tag ein Samstag (Anzeige 28. 5. 2026): 29. 6. / 30. 6. | offen / frei | trifft |
| Anzeige 10. 3. 2020: 11. 5. / 12. 5. | offen / offen | 12. 5.: `ja` (Befund 3) |
| Organlos ab 29. 12. 2025: 28. / 29. 12. 2026 | noch nicht / ja | trifft |
| Organlos ab 29. 2. 2024: 27. / 28. 2. 2025 | noch nicht / ja | trifft (Klemmregel genannt) |
| Stichtag vor 19. 8. 2011 (§ 11) | offen | trifft |
| Austritt anders als vor der BVB („jedenfalls“) | offen | trifft |
| Keine Cultusgemeinde, Errichtung gesichert | ja möglich | `nein` (Befund 1) |

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1) | Behoben: `paragraph1` und `anerkennung` nehmen die Wertung `cultusgemeinde` (gesichert), keine Zahl mehr; Beispiel und Frage `frage_anerkennung_ohne_cultusgemeinde` nun nein (nicht gesichert) und offen (Sicherung offen). |
| 2 | Im Docstring, im Kopf und in der Frage als fristgerechte Einwendung festgelegt. Ein Datum als Eingabe der Einwendung ist nicht eingeführt (offen gelassen). |
| 3 | Behoben: in der Zeit vom 22. März bis 30. April 2020 liefert `anstellungFrei` `offen` (beide Lesarten nicht entschieden); Frage und Beispiel angepasst. |
| 4 | Behoben: Frage nennt, dass nur „keine Einwendung steht entgegen“ folgt; Staatsbürgerschaft, Gymnasium, Vorwurfsfreiheit und Bestätigung bleiben nötig. |
| 5 | Behoben: Parameter `z1Wegfall` nur für § 11 Z 2 bis 4; Docstring nennt Aufforderung und Fortbestehen für Z 3 bis 5. |
| 6 | Behoben: Annahme Z 4 bejaht im Docstring der Frage; Hinweis auf § 1 des Gesetzes von 1874. |
| 7 | Behoben: umbenannt in `konstituierungBedingungErfuellt` und `seelsorgerBedingungErfuellt`, Docstring „notwendige Bedingung“. |
| 8 | Behoben: Eingabe `neu` (bisher nicht anerkannt) in `paragraph1` und `anerkennung`. |
| 9 | Behoben: § 11 Satz 3 (Frist), Satz 4 (Berufung), Satz 5 (Verbot) im Kopf, in den Docstrings und im Abgleich. |
| 10 | Behoben: § 7 als Beitrittserklärung mit der Wirkung eines Austritts. |
| 11 | Behoben: Kopf nennt `endeMitOderOhne` (offen, ob verschoben) und § 33 AVG / Art 5 EuFrÜb nur als Lesart. |
| 12 | Behoben: Beispiel spricht von der Mitgliederzahl. |
| 13 | Behoben: Abschnitt „Nicht modelliert“ für das Bekenntnisgemeinschaftengesetz ergänzt; Bedingung „andere geeignete Form“ im Kopf genannt. |
| 14 | Behoben: Austritt-Frage nennt `austrittVorBVB true = .ja`; Satz zur Frist neu gefasst. |

Erneut geprüft: `tools/zitate.py` über alle drei Dateien OK; `gate.sh` (ganz) GATE OK auf dem Stand dieser Erledigung.
