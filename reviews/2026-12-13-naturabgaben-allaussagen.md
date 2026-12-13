# Review: Naturabgaben, Allaussagen (`AustrianLawLean/LandesAbg/NaturabgabenAllaussagen.lean`, `AustrianLawLean/Fragen/Naturabgaben.lean`)

Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch ein frisches Claude-Subagent nach `.agents/skills/semantische-pruefung/SKILL.md`.
Ergebnis: keine Funde der Klasse 1; Zahlen, Grenzen (40 013/40 014 m², 40 000 m², Bagatellgrenzen) und Richtungen von Hand nachgerechnet, ohne Beanstandung.

## Erledigung

| Fund | Klasse | Erledigung |
|---|---|---|
| F1 `vbg_steine_halb`: Wortlaut § 13 Abs 4 Satz 2 nicht im Ausgangsmodul zitiert | 2 | Docstring: nur Paraphrase im Befund des Ausgangsmoduls |
| F2 `geltend_2027_nicht_unter_2026`: nur NÖ und OÖ haben gelesene 2027-Werte | 2 | Docstring und Kopf: übrige Länder Fortschreibung des Wertes 2026 |
| F3 Frage Gesetz gegen Verordnung: Tiroler Vorhaben nicht bewiesen | 3 | Antwort eingeschränkt auf Sätze je Mengeneinheit des Abbaus |
| F4 Frage Aufteilen: 300 Teilungen nicht bewiesen, Sachverhalt unrealistisch | 3 | Frage auf zwei Betreiber umgestellt, Nichtmodellierung der Vorschreibungseinheit genannt |
| F5 ganze m² nicht genannt | 3 | im Kopf (Befund, Nicht modelliert) und in der Frage genannt |
| F6 Docstring `tirol_sport_geltend_nicht_unter_grund` | 4 | „steigt mit der Fläche“ gestrichen, Verweis auf `tirol_sport_mono` |
| F7 Überschrift Aufteilen | 4 | „spart höchstens einen Cent je Teilung“ |
| F8 Analogie zu VwGH Ra 2023/13/0005, Jahr als Lesart | 4 | in der Frage gekennzeichnet |
| F9 Gesetzesgrenze einseitig | 4 | 39 999 m² in Frage und Satz aufgenommen |
| F10 Oberösterreich fehlt, 36,01 Euro | 4 | OÖ ergänzt, Salzburg „ab 36,01 Euro“ |
| F11 Docstrings »ausgewiesen« | 4 | Hinweis „Definitionssatz“ ergänzt |
| F12 Verneinung Überweisungspflicht | 4 | Formulierung berichtigt, Verweis auf `kaernten_bagatelle` |
| F13 Überschrift „nie unter“ | 4 | „in den gelesenen Quellen“ |
| F14 Folge ohne Satz (NÖ Beträge) | 4 | als Folge der Monotonie der Division gekennzeichnet, kein eigener Satz |
| F15 Rundung des Gemeindeanteils | 4 | unter „Nicht modelliert“ ergänzt |
