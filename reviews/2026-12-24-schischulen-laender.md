# Review: Schischulbewilligung Salzburg und Kärnten (24. 12. 2026)

Geprüft gegen die gespeicherten RIS-Texte. Kurzformen: Sbg = `AustrianLawLean/SbgSSchG/Schischulbewilligung.lean`, Ktn = `AustrianLawLean/KtnSSchG/Schischulbewilligung.lean`, Fragen = `AustrianLawLean/Fragen/SchischulenLaender.lean`. Zeilen: Name der Deklaration bzw. Abschnitt.

## Ergebnisse

### Klasse 1 (falsches Ergebnis oder falsche Behauptung)
- **K1-1, Sbg `unbeschraenktZulaessig`, Befunde, Fragen (Frage 2):** § 8 Abs 5 sperrt nur, wo schon „eine oder mehrere solche Schischulen“ stehen, also unbeschränkte. Modell und Prosa sagen „schon Schischulen“. Bei nur beschränkten Schulen ergibt `true` zu Unrecht `nein`/`offen`. Feld/Doku/Frage: „unbeschränkte Schischulen“.
- **K1-2, Sbg `erteilung`:** § 6 Abs 1 verlangt „die Voraussetzungen gemäß den §§ 7 und 8“, dazu gehört § 8 Abs 5. `erteilung` liest ihn nicht und hat keine Art der Bewilligung; `ja` ist möglich, obwohl die unbeschränkte Bewilligung nicht erteilt werden darf. Docstring („wenn alle Voraussetzungen erfüllt sind“) falsch, nicht unter „Nicht modelliert“. Abs 5 einbinden oder als Grenze nennen (auch Frage 1).
- **K1-3, Sbg `persoenlich`, `praxis_grenze`, Befunde:** § 7 Abs 6: „Von den Voraussetzungen nach Abs 1 lit b und d mit Ausnahme … der staatlichen Schilehrerprüfung kann abgesehen werden, wenn …“ (lit a bis c). Modell gibt bei fehlendem Hauptwohnsitz, 24 Wochen oder fehlender Befähigung ein festes `nein`; der Befund nennt das „klar nicht erfüllt“. Die Nennung unter „Nicht modelliert“ trägt das nicht: Eingabe „Absehen“ als `Wertung` oder dort `offen`; „24 Wochen genügen nicht“ um „ohne Absehen“ ergänzen.
- **K1-4, Sbg `fassungSeit`, `geltung_grenze`:** Der Kopf selbst nennt § 6 ab 1. 12. 2018 und § 7 ab 1. 7. 2017; `erteilungGeltend` wendet beide ab 19. 11. 2015 an, der Satz behauptet am 19. 11. 2015 `ja`. Grenze auf 1. 12. 2018 setzen (mit Beispielen 30. 11./1. 12.).
- **K1-5, Sbg `unbeschraenkt_besetzt_nie_ja`:** Der Name behauptet „besetzt nie ja“; `unbeschraenktZulaessig true nein = ja` (Beispiel direkt darunter). Umbenennen.
- **K1-6, Ktn `stichtag`, Fragen `frage_kaernten_alter`:** § 3 Abs 1 nennt „Voraussetzungen für die Erteilung“; maßgeblich ist die Entscheidung, nicht der Antrag. Wer am 23. 12. 2024 beantragt und am 24. 12. 24 wird, ist nicht allein deshalb abzuweisen. `stichtag` als Entscheidungstag führen und die Frage so stellen.
- **K1-7, Ktn `staatsbuergerschaftEU`:** § 1a Abs 1 stellt EU-Bürgern u. a. Staatsangehörige mit Niederlassungsfreiheit aus Staatsverträgen und berechtigte Drittstaatsangehörige gleich. Das Feld nennt nur EU/Österreich, ergibt also für sie `nein`; „Nicht modelliert“ rettet das nicht. Gleichgestellte in Feld und Docstring aufnehmen.
- **K1-8, Ktn Befunde:** zitiert `mangel_schlaegt_offen`; diesen Satz gibt es im Kärntner Modul nicht. Satz ergänzen (fehlende Anforderung bei offener Persönlichkeit ergibt `nein`) oder Verweis streichen.
- **K1-9, Ktn „Nicht modelliert“, Lücke:** behauptet, der Inkrafttretensartikel von LGBl 69/2022 sei nicht gefunden und die Geltung offen. Er ist Art IV (Kopf, `fassungSeit`); offen ist nur 51/2024 (nur § 21). Berichtigen.

### Klasse 2 (fehlende Voraussetzung)
- **Sbg `Bewerber`:** § 7 Abs 1 „nur einer natürlichen Person“ fehlt als Eingabe und Grenze.
- **Sbg § 7 Abs 5:** „Liegt die Berufspraxis bereits länger als zehn Jahre zurück“, ist eine Überprüfung nötig; fehlt und ist nicht benannt („Zeitraum der Tätigkeit“ deckt das nicht). „frühestens drei Kalenderjahre“ ausdrücklich nennen.
- **Sbg § 7 Abs 2:** Die Verurteilung schließt die Verläßlichkeit fest aus; die Unklarheit betrifft höchstens Entziehung/Untersagung (naheliegend eigene Gründe). Anders als in Ktn bleibt alles beim Aufrufer; „feststehend schlägt offen“ fehlt.
- **Sbg § 8 Abs 5 Satz 3:** verordnete Schischulgebiete („Das Gleiche gilt …“) fehlen und sind nicht benannt.
- **Ktn § 4 Abs 4:** „Die im Abs. 1 lit. a bis c genannten Grundflächen müssen in einem Schigebiet liegen.“ Weder Eingabe noch „Nicht modelliert“.

### Klasse 3 (Wortlaut, Prosa)
- Ktn `alter_grenze`/Befund: Text sagt „am 23. Geburtstag“, bewiesen ist der 23. 12. 2024 (Tag vor dem 24.). Der Satz prüft nur `lebensalter`, nicht `alterGenug`/`erteilung`; ein Mutant 24→23 überlebt dort (nur Frage 3 bindet).
- Ktn „Nicht modelliert“: § 2 heißt „Ausnahmen“, nicht „Schischulen als Unternehmen“.
- Ktn `zweiSaisonen`: „an einer inländischen Schischule … nach Ablegung“ im Docstring ergänzen; `raeume`: sanitäre Anlagen ergänzen.
- „Inkrafttretensdatum“, „Umsetzung von Unionsrecht“, Suchwörter: nach Hausstil ‚…‘, nicht „…“.
- Sbg § 9 Abs 2a (Bewilligung gilt nach drei Monaten ohne Bescheid als erteilt) wäre unter „Nicht modelliert“ zu nennen.

### Ohne Befund
Die Normzitate in „…“ (§§ 6, 7 Abs 5, 8 Abs 5 SSchG; §§ 1, 3, Art IV K) stimmen wörtlich (bis auf die Aufzählungsmarken); keine `true`-Voreinstellungen; Ktn 8./9. 8. 2022 richtig; Frage 4 stimmt.

## Eigene Antworten (vor Lektüre der Modelle)
- Frage 1: ja, sofern alle übrigen Voraussetzungen samt § 8 Abs 5 und die Zeitregeln des § 7 Abs 5 erfüllt sind.
- Frage 2: offen (bei bestehenden unbeschränkten Schulen).
- Frage 3: am 23. 12. 2024 noch nicht 24; bei Entscheidung ab 24. 12. ja (Antragstag nicht entscheidend).
- Frage 4: nein (§ 3 Abs 3 lit a).
- § 7 Abs 5: 24 Wochen reichen nicht, Absehen nach Abs 6 möglich; 25 Wochen reichen (mit 2/3 alpin, drei Saisonen).
- Alter: 23. 12. 2024 = 23 Jahre; 24. 12. 2024 = 24 (§ 903 ABGB als Lesart).
- Inkrafttreten Ktn: 8. 8. 2022 alte Fassung, 9. 8. 2022 neue.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 § 8 Abs 5 gilt nur bei bestehenden unbeschränkten Schulen | Feld `vorhandeneSchulen` als „schon unbeschränkte Schulen“ erklärt; Befunde und Frage angepasst |
| 2 § 8 Abs 5 nicht in `erteilung` | `erteilung` prüft § 8 Abs 5 bei unbeschränktem Antrag (Felder `unbeschraenkt`, `beeintraechtigt`) |
| 3 § 7 Abs 6 fehlte | Wertung `ausnahme6` für lit b und die Praxis; Prüfung und Schilehrerprüfung unabhängig; Satz `ausnahme6 := offen` → `offen` |
| 4 Geltungsdatum | Modell auf 1. 12. 2018 gesetzt (jüngste der drei geltenden Fassungen); Satz `geltung_grenze` angepasst |
| 5 Name `unbeschraenkt_besetzt_nie_ja` falsch | umbenannt in `unbeschraenkt_beeintraechtigt_nicht_ja` |
| 6 Kärnten Stichtag = Antragstag | Stichtag als Tag der Entscheidung definiert; Frage 3 neu gefasst |
| 7 Kärnten Staatsbürgerschaft § 1a | Gleichstellung als Eingabe, unter „Nicht modelliert“ |
| 8 Verweis auf `mangel_schlaegt_offen` in Kärnten | Befund verweist auf `verlaesslich_feststehend` und `erteilung` |
| 9 „Lücke“ bei LGBl 69/2022 | Lücke auf LGBl 51/2024 beschränkt; 69/2022 mit Art IV belegt |
| Klasse 2: natürliche Person, Praxis über zehn Jahre, feste Verurteilung, verordnete Schischulgebiete, Grundflächen im Schigebiet | zuerst nur unter „Nicht modelliert“ benannt; nach der zweiten Prüfung Eingaben des Modells |
| Klasse 3 (Prosa) | korrigiert, zum Teil erst nach der zweiten Prüfung (`reviews/2026-12-24-schischulen-laender-pr.md`) |
