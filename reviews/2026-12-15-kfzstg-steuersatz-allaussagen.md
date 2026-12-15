# Review: KfzStG § 5, Sätze für alle Eingaben (`KfzStG/SteuersatzAllaussagen.lean`, `Fragen/KfzsteuernAllaussagen.lean`)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`, mit Nachrechnen per `#eval` (alle Leistungen 0 bis 399 kW × Gewichte 0 bis 699 kg für `krad_elektro_vergleich_gdw`; Deckelgrenzen 134/135 kW und 126/127 kW; Beispielzahlen und Fragenantworten).

Ergebnis: keine Funde der Klassen 1 bis 3; vier Funde der Klasse 4 (Prosa).

## Erledigung

| Nr | Fund | Erledigung |
|---|---|---|
| 1 | Lesart der Mindestwerte beim Fassungsvergleich der Krafträder nicht genannt | Kopf und Docstring von `krad_elektro_vergleich_gdw` nennen die Lesart von `KfzStG.Steuersatz` |
| 2 | Kopf: „Verbrennungsmotor“ statt „anderer Antrieb“ (lit b); Vergleich nur mit lit c bewiesen | Kopf auf „anderer Antrieb“ und „lit c (nach dem 30. September 2020)“ korrigiert |
| 3 | Kopf: Zusatz „bei festem Jahr“ fehlte, `krad_elektro_2026_monoton` nicht aufgezählt | ergänzt |
| 4 | Docstring des Beispiels bei `wohnmobil_alt_nie_billiger` behauptete mehr als gezeigt | auf „Beispiel: bei 200 kW …“ verkürzt |
| Nebenbeobachtung | „Nicht modelliert“: Jahresgrenze 2020 zu streng formuliert | nur `pkw_wltp_jahr_monoton` braucht ein Jahr ab 2020; Text angepasst |
