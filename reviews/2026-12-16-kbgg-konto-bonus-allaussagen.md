# Review: KBGG Allaussagen (Konto, Partnerschaftsbonus, einkommensabhängiger Tagesbetrag, Ruhen)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten nach `.agents/skills/semantische-pruefung/SKILL.md`.
Geprüft: `AustrianLawLean/KBGG/KinderbetreuungsgeldAllaussagen.lean`, `AustrianLawLean/Fragen/KinderbetreuungsgeldAllaussagen.lean`. Klasse 1: keine Funde; alle Zahlen nachgerechnet.

## Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 2 | Frage zum Wochengeld liest sich, als gebe es das KBG insgesamt nicht | Frage und Befund auf „an Tagen mit Wochengeld“ eingeengt; Hinweis, dass danach der Tagesbetrag voll gebührt (Tage nicht modelliert) |
| 2 | 3/4 | Knickstelle 51,43 hängt an der Abrundung | Im Befund und Docstring genannt; 100,15 als rundungsfrei vermerkt |
| 3 | 4 | § 5b „Satz 1 und 3“ falsch; Rechtsfolge § 24d fehlt | „Satz 1 und 2“; Zitat § 24d bis „in Höhe von 41,14 Euro täglich“ verlängert; Modell rechnet nur § 24a Abs 1 Z 1 |
| 4 | 4 | „für alle Eingaben“ zu weit; d > 0; 454/1064 kein Gesetzesinhalt | Kopf trennt Allaussagen und Grenzbeispiele; „über 0“; Docstring von `konto_max_raender` |
| 5 | 4 | `bezug_grenzen`: Beispiel e2 = 366 nicht isoliert | Beispiel ⟨90, 366, 1, 90⟩ (Summe 456) |
| 6 | 4 | Fragen: „186 Tage Abstand“ falsch, Ja groß, Vorbehalt | Umformuliert, Vorbehalt zu Antrag und übrigen Voraussetzungen ergänzt |
