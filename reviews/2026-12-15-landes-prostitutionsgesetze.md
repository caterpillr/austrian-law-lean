# Review: Landes-Prostitutionsgesetze (Wien, Steiermark, Kärnten, NÖ)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Subagenten nach der Skill-Vorlage
(`.agents/skills/semantische-pruefung/SKILL.md`). Geprüft: `WrProstG/Querschnitt.lean`, `StmkProstG/Querschnitt.lean`,
`KtnProstG/Querschnitt.lean`, `NOeProstG/Querschnitt.lean`, `LandesProstitution.lean`, `Fragen/LandesProstitution.lean`,
gegen die RIS-Texte der vier Gesetze, ABGB § 21 und die gespeicherten Judikaturtexte.

## Funde

| # | Datei / Deklaration | Wortlaut | Code / Prosa | Klasse |
|---|---|---|---|---|
| F1 | KtnProstG, Befund Standort | § 7 lit b: „im Umkreis von 300 m“ | Befund widersprach sich selbst („weniger als 300 m“ scheidet aus, 300 m noch im Umkreis) | 1 |
| F2 | LandesProstitution, `altersgrenze_gleich`, Beispiel | Kärnten kennt keine pflegschaftlichen Bedenken | Beispiel behauptete das für alle vier Länder | 1 |
| F3 | WrProstG, Nicht modelliert | § 17 Abs 8 ist ein Strafverzicht, keine Frist | Bezeichnung „Frist“ | 1 |
| F4 | StmkProstG, `mindeststrafe` | § 15 Abs 2 Z 1: Untergrenze 1.000 im Wiederholungsfall | Code gab 500 auch im Wiederholungsfall | 1 |
| F5 | Fragen NÖ Hausbesuch; NOeProstG `Ort` | Ausnahme gilt für die Wohnung der Person, die die Dienste nur für sich in Anspruch nimmt (Kunde) | Frage und Docstring sprachen von der Wohnung der Anbieterin | 1 |
| F6 | KtnProstG, `meldungRechtzeitig` | „einen Tag vor“ | Lesart nicht markiert | 2 |
| F7 | StmkProstG, `meldungRechtzeitig`; Frage | „längstens binnen drei Tagen“ | Zählweise als Lesart nicht markiert | 2 |
| F8 | Fragen Wien, Ktn, NÖ | Umkreis und Wochenfrist sind Auslegungen | Antworten nannten die Lesart nicht | 2 |
| F9 | StmkProstG, Rechtsprechung | LVwG 30.33-547/2024 geht über den Wortlaut hinaus | Nicht als Auslegung gekennzeichnet | 2 |
| F10 | WrProstG, Befund Straßenprostitution | § 9 Abs 2 lit b, c | Befund nannte nur das Wohngebiet | 3 |
| F11 | StmkProstG, Befund und Frage Vertreter-Fiktion | § 11a Abs 2 bis 4 | Antwort „Ja“ ohne Vorbehalt | 3 |
| F12 | StmkProstG, `standortNaheOffen` | § 7 Z 1 unbestimmt | Docstring behauptete eine Entscheidung; Befundname existierte nicht | 3 |
| F13 | KtnProstG, Befund; Frage Sechs-Monats-Fiktion | § 5 Abs 4 Satz 2: K-DLG sinngemäß | K-DLG fehlte | 3 |
| F14 | LandesProstitution, Kopfsatz | Vergleich nur gleicher Regeln | Kopf behauptete mehr, als der Vergleich zeigt | 3 |
| F15 | WrProstG, Nicht modelliert | § 17 Abs 4 lit c, Abs 4a | fehlte | 4 |
| F16 | StmkProstG, Nicht modelliert | § 15 Abs 3 Versuch | fehlte | 4 |
| F17 | StmkProstG, Befund Altersgrenze | § 21 Abs 2 ABGB: gleiche Grenze | Formulierung suggerierte einen Unterschied | 4 |
| F18 | WrProstG, `betreiberAnzeigeWoche` | Ausgang `true` nicht in Beispielen | Beispiel ergänzt | 4 |
| F19 | KtnProstG, `verlaesslichkeitAusgeschlossen` | einschlägige Verurteilung | Ausgang nicht in Beispielen | 4 (nicht behoben) |

Zitate: die beiden Rechtssätze (VwGH Ra 2024/03/0002 L08; LVwG Steiermark 30.33-547/2024) stimmen wörtlich mit den
gespeicherten Judikaturtexten überein; `zitate.py` meldet sie nur, weil es Rechtssätze nicht gegen den Gesetzestext prüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Befund umformuliert: höchstens 300 m liegt im Umkreis (Lesart) |
| F2 | Beispiel auf Wien, Steiermark und NÖ eingeschränkt; Kärnten ausdrücklich ausgenommen |
| F3 | Nicht modelliert: „Strafverzicht für 14- bis 17-Jährige nach § 17 Abs 8“ |
| F4 | `mindeststrafe` nimmt jetzt `wiederholt` auf (500 / 1.000); Satz `mindest_unter_hoechst` |
| F5 | Frage und Docstring auf die Wohnung des Kunden umgestellt; Antwort Ja mit Begründung |
| F6 | Docstring und Befund als Lesart („spätestens einen Tag vorher“) |
| F7 | Lesart markiert; Antwort nennt die Lesart |
| F8 | Antworten nennen die Lesart (Wien sieben Tage, Ktn 300 m, NÖ 250 m) |
| F9 | „Auslegung (über den Wortlaut hinaus):“ vorangestellt |
| F10 | Befund nennt Friedhof, Haltestelle und Beschränkung nach § 10 |
| F11 | Antwort mit Vorbehalt (Zustellung, Mängelfreiheit); Abs 3 und 4 nicht modelliert |
| F12 | Docstring auf das tatsächliche Verhalten gekürzt; Befundname korrigiert; Beispiel `.offen` |
| F13 | K-DLG-Verweis unter Nicht modelliert; Antwort mit Vorbehalt |
| F14 | Kopfsatz angepasst: ungleiche Pflichten werden als solche genannt |
| F15 | Nicht modelliert ergänzt |
| F16 | Nicht modelliert ergänzt |
| F17 | Befund: dieselbe Grenze wie § 21 Abs 2 ABGB |
| F18 | Beispiel `betreiberAnzeigeWoche 7 = true` ergänzt |
| F19 | nicht behoben: ein Beispiel für den Ausgang „einschlägig verurteilt“ folgt in einer späteren Runde |
