# Review: K-FLG, Vorstandswahl, Genehmigungsfiktion, Verfahrensfristen (29. 12. 2026)

## Umfang

`AustrianLawLean/KtnFLG/Fristen.lean`, `AustrianLawLean/Fragen/FlurFristenKtn.lean`, Abschnitt „Nicht modelliert“ in
`AustrianLawLean/KtnFLG/Verfahren.lean`, dazu das Prüfblatt des Pakets. Zuerst wurden die Testfälle allein aus dem
Gesetzestext beantwortet, dann der Code gelesen. Build der beiden neuen Module mit `--wfail` und `tools/zitate.py` sind grün;
`tools/module_erzeugen.py --pruefen` schlägt fehl (Fund 6). Das übrige Gate lief nicht.

## Eigene Antworten vor dem Lesen des Codes

| | Antwort aus dem Text | Code |
| --- | --- | --- |
| a | Mitteilung 10. 9.: Versagung am 9. 10. rechtzeitig, am 13. 10. zu spät (Genehmigung gilt als erteilt). Monatsende Samstag 10. 10.; ob es auf Montag 12. 10. rückt, ist offen | gleich |
| b | § 17 Abs 5: 15. 11. ist ein Sonntag, letzter Tag 16. 11. Lit b und d gehen ohne Antrag entschädigungslos über, für a, c, e sagt der Text nichts | gleich |
| c | sechs Wochen ab 1. 9.: 13. 10.; drei Monate ab 13. 10.: 13. 1. 2027 | gleich |
| d | Beginn der vier Wochen nicht genannt: ab Zugang 8. 9. bis 6. 10., ab Fertigstellung bis 29. 9. Auflage 1. 9. bis 12. 10. sind 42 Tage | gleich |
| e | 15. 9. | gleich |
| f | Nein, Miteigentümer haben gemeinsam eine Stimme; offen nur, wenn ein Geschwisterteil daneben allein ein Grundstück hat | Frage ohne diesen Vorbehalt (Fund 11) |

Nachgesehen: Die Fassungen der §§ 20a und 20b vor 2014 (`LKT40003700`, `LKT40003701`) weichen in § 20a Abs 2 lit c und
§ 20b Abs 9 und 10 ab; die modellierten Sätze sind gleich.

## Funde

Klassen: 1 falsches Rechtsergebnis, 2 zu sicher oder Bedingung fehlt, 3 fehlende Prüfung oder Lücke, 4 Text.

| Nr | Klasse | Stelle | Fund | Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | 1 | `stellungnahmeAuflage` | Kein freier Tag am Fristende. Auflage 5. 9. bis 17. 10. 2026 (Samstag), schriftliche Stellungnahme Montag 19. 10.: `nein` (nachgerechnet). Nach § 33 Abs 2 AVG bzw. Art 5 EuFrÜb wäre sie rechtzeitig; alle anderen Parteienfristen des Moduls berücksichtigen das, und der Dateikopf sagt es für die „Fristen der Parteien“. | Ende über `endeAvgOderArt5` rechnen oder zwischen `ende` und verschobenem Ende `offen`; Beispiel. |
| 2 | 2 | Frage `frage_stadel_ohne_antrag` | „keinen Antrag gestellt … Bekommen Sie Geld? Nein.“ Die Frage sagt nicht, dass die zwei Monate abgelaufen sind. Solange sie laufen, kann der Antrag noch gestellt werden, die Antwort ist dann falsch. | „und die zwei Monate sind vorbei“ in die Frage. |
| 3 | 2 | `zinsenBerechenbar` | § 116 Abs 3 gilt für „rückständige Kostenbeiträge“. Der Rückstand ist keine Eingabe: auch für rechtzeitig Bezahltes `true`. | Eingabe `rueckstaendig` oder Annahme im Docstring. |
| 4 | 2 | `umweltanwaltAntrag`, Antragsfunktionen | (a) § 20a Abs 4 Satz 1 verlangt die Information „unter Anschluss von Unterlagen“; das ist weder Eingabe noch Annahme. (b) Das Modul sagt nicht, welchen Tag `antrag` meint. Bei Postaufgabe zählt nach § 33 Abs 3 AVG der Postlauf nicht; wer den Eingangstag eingibt, kann ein falsches `nein` bekommen. Das Prüfblatt nennt die Annahme, der Dateikopf nicht. | Beide Annahmen in den Dateikopf. |
| 5 | 3 | `## Rechtsprechung` | LVwG Kärnten 5. 3. 2018, KLVwG-S4-2066/6/2017, äußert sich zur Zweiwochenfrist des § 116: Sie sei „grundsätzlich“ einzuhalten, ein 1 ½ Monate später gestellter Antrag wegen unklaren Schriftverkehrs der Behörde aber noch rechtzeitig. Fehlt im Kopf. Dieselbe Entscheidung gibt an, der VwGH (2012/07/0114, 2010/07/0159) fasse den Anwendungsbereich des § 116 Abs 2 weit (nicht am VwGH-Text nachgelesen). | Nennen; das Modell kann beim Wortlaut bleiben. |
| 6 | 3 | Integration | `AustrianLawLean.lean` und `site/module.md` sind nicht neu erzeugt (beide neuen Module fehlen), `stand/` nennt `KtnFLG/Fristen.lean` nicht. Die Module sind damit nicht in der Bibliothek. | `tools/module_erzeugen.py`, Stand-Einträge, ganzes Gate. |
| 7 | 3 | `stellungnahmeAuflage` | Eine nicht schriftliche Stellungnahme ergibt bei Auflage im Frühjahr 2020 oder unter 42 Tagen `offen` statt `nein` (Feststehend schlägt offen). | `schriftlich = false` zuerst prüfen. |
| 8 | 3 | „Nicht modelliert“ | § 17 Abs 2 lit b (der neue Eigentümer hat zu übernehmen) sowie § 11 Abs 1 Satz 3 zweiter Halbsatz und Satz 4 (Nachrücken des Ersatzmanns, Gültigkeit früherer Beschlüsse) fehlen und sind nicht als fehlend genannt; `Verfahren.lean` verweist für diese Stellen auf `Fristen.lean`. „wesentliche Änderungen“ und „funktionsunfähig“ (Abs 2 lit e) sind `Bool` statt `Wertung`, ohne Hinweis. | Ergänzen oder nennen. |
| 9 | 4 | `Verfahren.lean`, Befund „Auflagefrist“ | „Den fertigen Plan regelt § 20b Abs 7 …, er ist nicht modelliert.“ Jetzt falsch (`planauflageGenuegt`). | Verweis auf `Fristen.lean`. |
| 10 | 4 | Dateikopf „Lesarten“ | „Die Fristen der Parteien werden mit § 33 Abs 2 AVG und mit Art 5 EuFrÜb gerechnet“: `stellungnahme4Wochen` nimmt `leistungsfristAnhaengig`, also „mit oder ohne Verschiebung“, ohne Art 5. | Ausnahme nennen. |
| 11 | 4 | Befund `ktnflg_schweigen_genehmigt`; Frage `frage_miteigentuemer` | Befund ohne „außerhalb der Parteienrechte“. Frage ohne „keiner von Ihnen hat daneben ein eigenes einbezogenes Grundstück“. | Halbsätze ergänzen. |

Ohne Fund: Wortlautzitate, Stichwahl und Los, Versagungsgründe, Monatsfrist, §-17-Ausgänge (außer oben),
Entscheidungsfrist, Vier-Wochen-Band, die Grenztage aller Sätze, die Zahl der Rechtssätze zu § 116 (fünf, wiederholt
abgefragt) und die Aussage zum LVwG-Erkenntnis von 2025.

## Prüfblatt

* §§ 8, 9, 12 nachgelesen: kein Einfluss auf die modellierten Fristen. Die VwGH-Abfrage zu § 116 bestätigt fünf Rechtssätze,
  keinen zur Frist.
* Zeile § 45: „ob § 11 dort sinngemäß gilt: offen“ ist zu weit. § 45 Z 3 sagt, dass es in der Flurbereinigung keinen Vorstand
  gibt (Obmann und Vollversammlung, diese mit den Aufgaben des Vorstands); eine Vorstandswahl findet also nicht statt. Offen
  ist die Übertragung der Quoren und der Genehmigung (§ 11 Abs 4) auf die Vollversammlung; `Verfahren.lean` nennt nur die Quoren.
* „1979-2013“ für die alten §§ 20a und 20b: Das RIS liefert die Fassung zwar auch für 1990, die Übergangsbestimmungen
  (LGBl. 10/2003, Art II) zeigen aber ein Inkrafttreten am 1. April 2003, mit Ausnahme abgeschlossener Planverfahren. Für die
  Ergebnisse ab 2014 ohne Folge, außer für sehr alte Planverfahren.

## Erledigung

Befund 5 nannte zuerst die falsche Entscheidung; Datum und Geschäftszahl sind oben berichtigt.

| Befund | erledigt durch |
|---|---|
| 1 | `stellungnahmeAuflage` rechnet das Ende am freien Tag mit beiden Regeln; Satz `ktnflg_auflage_wochenende`. |
| 2 | Frage zum Heustadel nennt den Ablauf der zwei Monate. |
| 3 | `zinsenBerechenbar` verlangt den Rückstand. |
| 4 | Eingabe `unterlagen` bei `umweltanwaltAntrag`; Bedeutung des Antragstags im Kommentar. |
| 5 | Spannung im Dateikopf; `zahlungsstreitAntrag` antwortet bei unklarem Schriftverkehr `offen`. |
| 6 | Integration (Modulliste, Tabelle, Stand) im letzten Schritt. |
| 7 | Nicht schriftliche oder verfrühte Stellungnahme wird zuerst als `nein` entschieden. |
| 8 | `neuerEigentuemerUebernimmt`; § 11 Abs 2 lit e mit Wertungen; Lücken unter „Nicht modelliert“ genannt. |
| 9 bis 11 | Texte berichtigt. |
