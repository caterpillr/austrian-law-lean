# Review: Landes-Volksabstimmungsgesetz Vorarlberg (20000076), 29. 12. 2026

**Geprüft:** `AustrianLawLean/VbgVolksabstG/Abstimmung.lean`, `AustrianLawLean/Fragen/VolksrechteVbg.lean`. Der Prüfer (ein frischer
Unteragent) las erst den Wortlaut (RIS-Gesamtfassung und Einzelseiten des Lesers), dann Modell und Fragen. Befunde: Klasse 1: 1, Klasse 2: 4,
Klasse 3: 8, Klasse 4: 2.

## Befunde und Erledigung

| Nr | Klasse | Stelle | Befund | Erledigung |
| --- | --- | --- | --- | --- |
| 1 | 1 | Fragen `frage_vbg_16_wochen` | Die Frage setzte die Kenntnis gleich dem Beschluss (§ 39 Abs 4, § 31 Abs 2). | Kenntnistag als Annahme in der Frage genannt; Doc: Kenntnistag eingeschlossen. |
| 2 | 2 | § 37 Abs 2 (Nachreichung) | Monatsfrist für neue Unterstützungserklärungen fehlt. | Unter „Nicht modelliert“; `nein` für neue Erklärungen nach der Antragsfrist dort genannt. |
| 3 | 2 | § 6 Abs 1 Satz 2 (Postenlauf) | Satz fehlt in Lesart. | In den Lesarten zitiert, nicht modelliert. |
| 4 | 2 | `stimmkarteMuendlich`, telefonisch | Telefonischer Antrag am Donnerstag `ja`. | Doc und „Nicht modelliert“: persönlicher Antrag wird vorausgesetzt. |
| 5 | 3 | Lesart Fristberechnung | Liste der Funktionen falsch. | Korrigiert: Eintragung und Stimmkarte ohne Verschiebung. |
| 6 | 3 | „Nicht modelliert“ §§ 19 bis 31 | Falsche Zuordnung. | Korrigiert. |
| 7 | 3 | Bestimmungen ohne Nennung | § 15 Abs 1, § 39, § 57 Abs 1 und 3, § 49 Abs 1, § 2 Abs 2. | In „Nicht modelliert“ aufgenommen. |
| 8 | 3 | `kundmachungVbg` | Docstring: Landesgesetzblatt, nicht Amtsblatt. | Korrigiert. |
| 9 | 3 | `abstimmungstagVbg` | Docstring: Kenntnisnorm, Kenntnistag, außerordentliche Lage. | Korrigiert. |
| 10 | 3 | `zehnProzentErreicht` | § 15 Abs 1 Satz 2 nur für Gesetzgebung. | Doc korrigiert. |
| 11 | 3 | `entscheidungInnerhalb` | „ergibt offen“ war zu weit. | Doc korrigiert: nur im Hemmungsfall. |
| 12 | 2 | `sechzehnJahreAm` | Vollendungsregel im Kopf als Lesart genannt, für dieses Gesetz nicht geprüft. | Offen: Hinweis, keine Änderung. |
| 13 | 3 | § 97 Abs 2 im Kopf | Wortlaut „Kundmachungen, Verlautbarungen bzw. Auflagen“. | Korrigiert. |
| 14 | 3 | § 50 „Fristen am Freitag“ | Irreführend; Frist nach Abs 4 ist das Schließen des Lokals. | Entfernt, § 50 Abs 4 in „Nicht modelliert“. |
| 15 | 4 | Geltungsbeginn § 10; Zitat der Entscheidung in „…“; `auslandsfristLandesbuerger` | Fehlende Angabe; Zitat ist Entscheidungstext. | § 10 ergänzt; Zitat als »…« markiert; Doc nicht geändert (Hinweis). |

Die übrigen Prüfpunkte (§ 9, §§ 10, 11, 15, 32, 34 bis 36, 37 Abs 1, 39 Abs 4 und 5, 41, 49 Abs 3, 51, 52, 57 Abs 2, § 2 Abs 1, Zitate in „…“,
Fragen mit Ja, Nein, Offen) wurden vom Prüfer als in Ordnung gemeldet.
