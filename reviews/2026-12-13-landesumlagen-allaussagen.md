# Review: Landesumlage und Bezirksumlage, Allaussagen

Gemini nicht verfügbar (Kontingent erschöpft); Review durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`, ohne Netz (Zitate gegen den Kopf von `AustrianLawLean/LandesAbg/Umlagen.lean`; Zitate gegen das RIS mit `tools/zitate.py` geprüft). Geprüft: `AustrianLawLean/LandesAbg/UmlagenAllaussagen.lean`, `AustrianLawLean/Fragen/Landesumlagen.lean`. Kein Fund der Klasse 1; die Grenzfälle der Oberösterreichischen Schwellen wurden unabhängig nachgerechnet (Schwellen 41 095 890 411 und 41 095 890 273 Cent, Gegenbeispiel 288/289/301).

## Funde und Erledigung

| Nr | Kl. | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | Aufteilung im Verhältnis und Abrundung nur teilweise als Lesart gekennzeichnet | Kopf: Gesetz sagt nur „richtet sich nach“, Verhältnis und Abrundung sind Annahme; `anteil_einzige_gemeinde` mit „(Lesart …)“ |
| 2 | 3 | Kopf sagt „steigen“, bewiesen ist „nicht fallend“ | Kopf berichtigt, strenges Steigen nur im Beispiel zu `ktnSatz` |
| 3 | 3 | Zusammenhang `finanzkraft` und `anteil` nicht bewiesen | unter „Nicht modelliert“ genannt |
| 4 | 3 | Frage Tirol ohne Hinweis auf Befristung des FAG 2024 | Antwort ergänzt |
| 5 | 4 | Frage Tirol ohne Annahme zur Bemessungsgrundlage | Annahme in der Antwort |
| 6 | 4 | Antwort Oberösterreich verschweigt die Rundungslücke | Halbsatz mit Verweis auf `ooe_rundung_nicht_monoton` |
| 7 | 4 | Berechnungsgrundlage der Bezirksumlage als Eingabe nicht genannt | unter „Nicht modelliert“ ergänzt |
