# Review: Stiftungsgesetze Kärnten (K-SFG) und Wien (WrLSFG), Fristen

Geprüft: `AustrianLawLean/KtnSFG/Fristen.lean`, `AustrianLawLean/WrSFG/Fristen.lean`, `AustrianLawLean/Fragen/StiftungenLaender.lean`.
Quellen: Volltexte K-SFG (10000097) und WrLSFG (20000164) aus dem Abruf vom 30. 12. 2026. Kein RIS- oder Webabruf im Review.
Zwei Schritte: zuerst nur die Gesetzestexte mit eigenen Antworten auf die Grenzfälle, danach der Vergleich mit dem Modell.

## Ergebnis des Vergleichs

| Frage | Antwort aus dem Gesetz | Modell |
| --- | --- | --- |
| Kurator 15. 3. 2027, Kärnten | 15. 9. 2027 rechtzeitig, sechs Monate | gleich |
| Kurator 15. 3. 2027, Wien | 15. 6. 2027; 15. 9. zu spät | gleich |
| Montag 13. 9. 2027 nach Sonntagsende | Gesetz schweigt | `offen` |
| Rechnungsabschluss 2027, Wien | bis Ende Juni 2028 | Frage richtig; Docstring falsch (siehe Punkt 1) |
| Abschlussprüfung | erst über 1 Mio. Euro | gleich |
| Folgen einer Fristversäumnis | Abberufung, Änderung von Amts wegen | nicht modelliert |

Klasse 1: 1. Klasse 2: 9. Klasse 3: 4.

## Erledigung

| Nr | Klasse | Befund | Erledigung |
| --- | --- | --- | --- |
| 1 | 1 | Docstring `abschluss_ende_juni`: Abschluss 2027 als Frist 30. 6. 2027 bezeichnet; der Parameter war das Abgabejahr. | `abschlussEnde jahr` ist jetzt der 30. Juni des Folgejahres; Satz `abschluss_ende_juni` und Frage geprüft; Befund und Abgleich korrigiert. |
| 2 | 2 | Kopf K-SFG: § 33 Abs 2 AVG gelte für Landesbehörden nur über ein Landesgesetz. | Satz gestrichen; Frage der Verfahrens- oder materiellen Frist als offen benannt. |
| 3 | 2 | K-SFG „Nicht modelliert“ nannte § 9 Abs 6 und § 14 Abs 2 für die Änderung von Amts wegen. | Auf § 15 Abs 6 umgeschrieben; § 9 Abs 6 ist modelliert. |
| 4 | 2 | WrSFG „Nicht modelliert“ nannte § 12 Abs 6 und § 28 Abs 6 als nicht modelliert. | Konkret gesetzte Frist benannt; Obergrenze ist modelliert; Abberufung (§ 12 Abs 7, § 28 Abs 7) gesondert. |
| 5 | 2 | WrSFG Kopf: Fonds-Fristen als eigene Fälle; § 23 Abs 6 und § 24 Abs 2 fehlten. | Kopf korrigiert: § 24 Abs 2 und § 23 Abs 6 haben die Zahlen von § 8 Abs 2 und § 7 Abs 6 und laufen über dieselben Funktionen. |
| 6 | 2 | `abschlussRechtzeitig` ohne Geltungsbeginn (Abgabejahr 2000 ergab ein Ergebnis). | Vor 2014 `offen` eingeführt; Satz `abschluss_ende_juni` prüft den Fall. |
| 7 | 2 | WrSFG Befund 1: der Satz über Kärnten war nicht durch den Satz belegt. | Umformuliert; Kärnten mit `kaernten_fristen_beispiele` belegt. |
| 8 | 2 | WrSFG Kopf: „eine vier Wochen nicht übersteigende Frist“ ist kein Wortlaut. | Wortlaut „einer vier Wochen nicht übersteigenden Frist“ (Kopf und Docstring); Zitatprüfung grün. |
| 9 | 2 | `satzungAuftrag`-Docstring las sich als Verbot. | Docstring nach dem Wortlaut neu gefasst. |
| 10 | 2 | Zwei Fragen fragten „Bis wann?“ und begannen mit „Ja“. | Fragen als Ja/Nein-Fragen gefasst (Kärnten Bekanntgabe, Wien Abschluss). |
| 11 | 3 | Frühjahr 2020: bis zum rechnerischen Ende bleibt die Frist `ja`. | Umgesetzt: `ja` bis zum rechnerischen Ende, danach `offen`. |
| 12 | 3 | `## Rechtsprechung` fehlte. | Abschnitt in beiden Köpfen; ohne Rechtssatz, mit Hinweis auf die VwGH-Entscheidung zu § 14 Abs 3. |
| 13 | 3 | § 6 Abs 6 als „Entscheidung der Behörde“ beschrieben. | Umformuliert: das Gesetz ordnet die Abberufung an. |
| 14 | 3 | Sprache: „Der Tag“, „Index“, unverständlicher Satz. | Korrigiert. |

Offen bleibt: Eine Abfrage der Judikatur je Frist ist nicht gemacht (siehe `PR.md`).
