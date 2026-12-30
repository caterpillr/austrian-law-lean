# Review SbgLehrerPVWO (Wahl.lean, Fragen) gegen Verordnungstext (Stand 30. 12. 2026)

Schritt 1 (vor dem Lesen des Modells): 19 → nicht geregelt; 20/300 → 3; 301/1000 → 5; 1001 → 7; Frage 1: 5; Dienstbeginn 1. 3., Ausschreibung 31. 3.: noch kein Monat;
31. 1. / 28. 2.: offen (Monatsende ungeregelt); 400/200/200, 3 Sitze: Wahlzahl 200, Anspruch 2+1+1=4, Los; Karfreitag 26. 3. 2027 → Di 30. 3.; Sa 6. 3. → Mo 8. 3.
Einschränkung: Die Suche nach den Signaturen zeigte die Ergebnisse der Fragen-Sätze mit; Schritt 1 war insoweit nicht blind.

W = `AustrianLawLean/SbgLehrerPVWO/Wahl.lean`, F = `AustrianLawLean/Fragen/SbgLehrerPVWO.lean`

| # | Datei:Zeile | Kl. | Verordnung | Modell / Fehler |
|---|---|---|---|---|
| 1 | F:35-37 | 2 | § 25 Abs 1 lit c: „mehrere Wählergruppen den gleichen Anspruch auf ein Mandat“ | Frage: „zwei Listen gleich viele Stimmen, nur ein Sitz frei“. Bei 400/200/200 (3 Sitze) ist nur das 1. Mandat der stärksten Liste sicher: **zwei** Sitze sind offen, **drei** Ansprüche (auch der zweite der 400er-Liste, 400/2=200) konkurrieren. Wer nach der Antwort nur B gegen C lost, liegt falsch. Zahlen oder Frage ändern (z. B. 400/200/200 „drei Anwärter auf zwei Sitze“). |
| 2 | W:48, W:64-65; F:36-37; site/beitraege/befunde/APneu.md (Eintrag „Wahlzahl und Fristende“) | 2 | § 25 Abs 1 lit a–c | „Bei Gleichstand an der Wahlzahl überschreiten die Mandate die Sitzzahl“ ist als Allaussage falsch: 200/200, 2 Sitze → Wahlzahl 200, 1+1=2; 400/200, 3 Sitze → 2+1=3. Nur ein Beispiel ist bewiesen. Richtig: „können … überschreiten“. |
| 3 | W:69-77 | 2 | § 3 Abs 1 (Ermittlungszahl, zwei Dezimalstellen, Restquotienten), § 3a Abs 2 (drei), § 4 (zwei Arbeitstage), § 9 Abs 3 (drei Arbeitstage, sechs Wochen), § 11 Abs 5 (zehnter Tag), § 26 Abs 2 (eine Woche), § 32 (fünf), § 34 (acht Tage), § 46 Abs 1 (acht Wochen) | Behauptet, §§ u. a. 26–44 seien „Verfahren, keine Rechtsfolge mit Zahl, Frist oder Schwelle“. Falsch. § 32, § 34 und § 26 Abs 2 liegen im genannten Bereich; § 3 enthält eine zweite Rechenregel. Ehrlich: „nicht modelliert“. |
| 4 | W:150-163 | 2 | § 11 Abs 3: „darf … nur dann die Zulassung verweigern, wenn“ | Notwendige Bedingung, das Modell gibt bei einem Grund aber `.ja` (= Verweigerung zulässig), also hinreichend; AGENTS.md („nur … wenn“): erfüllt ≠ schon „ja“. Befund W:62 sagt selbst „notwendige Bedingung“. Außerdem unerwähnt: § 11 Abs 1 verlangt, festgestellte Mängel mit drei Arbeitstagen Behebungsfrist mitzuteilen; ein behebbarer Mangel erlaubt nicht sofort die Verweigerung. Entweder `.offen`/Name „Grund liegt vor“ oder als Lesart ausweisen. |
| 5 | W:42-43, W:126-142 | 2 | § 8 Abs 1: „noch nicht einen Monat“; § 45 regelt keine Monate | 31. 1. + 1 Monat: `.ja` schon am 28. 2., während beim 1. 3. erst am 1. 4. (nach vollem Monat) `.ja` kommt. Bei Klemmung endet die Frist mit Ablauf des 28. 2., voll also erst am 1. 3. (sonst zählt der 31. 1. wie der 28. 1.). Offene Lesart, wird aber fest als `.ja` bewiesen (`monatsfrist_klemme`); AGENTS.md verlangt dort `.offen`. |
| 6 | W:49, W:206, W:79 | 2 | § 45 Abs 3: „Der Beginn und der Lauf einer Frist wird … nicht behindert“ | „Äquivalenz Fristende (§ 45 Abs 3 und 4)“: Abs 3 ist nicht modelliert (die Funktion kennt weder Beginn noch Lauf). Nur Abs 4 nennen. § 45 Abs 6 (Definition „Arbeitstage“: Werktage ohne Samstage und Karfreitag) fehlt als Zitat, obwohl Abs 4 darauf beruht; „Äquivalenz“ ist nur Prosa, kein Satz. |
| 7 | W:49-50 | 3 | § 45 Abs 4: „Sonn- oder Feiertag“ | „Für Landesfeiertage gibt es keinen Unterschied“ ist unbelegt (Rupertitag, 24. 9., steht nicht in `argKalender`; ob er „Feiertag“ ist, ist eine Lesart). Die Wahl des ARG-Kalenders als Lesart benennen oder den Satz streichen. |
| 8 | W:47 | 3 | § 25 Abs 1 lit a: „Die Wahlzahl ist in Dezimalzahlen zu errechnen“ | „Der Text lässt … zu“: es ist eine Pflicht. Die exakte Bruchrechnung (keine Rundung, Stellenzahl ungeregelt) ist eine Lesart und sollte so heißen. |
| 9 | W:208-210 | 4 | § 45 Abs 4 gilt für jede Frist (auch Wochen) | Docstring beschränkt auf „nach Tagen bestimmte“ Fristen (das ist Abs 1). „`Datum.toTag` zählt erst ab 2000“ ist falsch: `Datum.lean` zählt ab 1600; die Sperre `< 2000` ist so unbegründet. |
| 10 | W:21 | 4 | § 47 Abs 1: § 25 Abs 1 i. d. F. LGBl 96/1975 | „§ 25 und § 45 haben keine abweichende frühere Fassung im Text“: § 47 zeigt für § 25 Abs 1 gerade eine Novelle. W:17-18 „nach diesem Tag“ (Code: ab 26. 10. 2004) und „Die Funktionen unten“ (nur zwei haben die Sperre). W:12-13 Satzbau („seit 12. 11. 1975 dieser Fassung“). |
| 11 | W:83 | 4 | AGENTS.md 3d: „Bestimmungen \| Beispiele für Sätze“ | Zweite Spalte nennt Definitionen statt Sätze; „§ 45“ statt „§ 45 Abs 4“. |

## Sätze
- Bloße Entfaltungen (`decide` über die Definition): `verweigerung_ohne_grund`, `verweigerung_ein_grund` (prüft nur eine der drei Stellen); `sbg_frage_gleichstand` wiederholt `gleichstand_beispiel` wörtlich.
- `wahlzahl_beispiel`: Docstring „zusammen 3“ folgt aus den drei Werten, ist aber nicht eigens ausgesagt (harmlos).

## Geprüft und richtig
- § 2: Schwellen 19/20/300/301/1000/1001 = none/3/3/5/5/7; `wahlausschuss_ungerade`; Wortlautzitat.
- § 8 Abs 1: Stichtag ist die Ausschreibung; 1. 3. → 31. 3. `.nein`, 1. 4. `.ja`; § 15 BPVG offen gelassen und in Frage 2 gesagt.
- § 11 Abs 3: drei Gründe lit a–c vollständig, Kleene-`oder` richtig; `verweigerung_ja_braucht_grund` sagt, was der Docstring sagt.
- § 25: `istWahlzahl` = n-größter Quotient mit Vielfachheit; `mandate` = ⌊v·q/p⌋; beide Beispiele nachgerechnet; `mandate_mono`.
- § 45 Abs 4: `Regel.art5` mit Karfreitag = So, Feiertag, Sa, Karfreitag; 24. 12. richtig nicht frei; 26. 3. 2027 → 30. 3.; 6. 3. → 8. 3.; 25. 3. bleibt.
- § 47 Abs 6: §§ 6, 7, 9, 33 ab 1. 1. 2027 zutreffend ausgenommen. Frage 1 und Frage 3 stimmen mit meiner Antwort.
Nicht geprüft: kein `lake build`, RIS-Dokumentnummern/Daten, Rechtsprechungssuche.

## Erledigung

| # | Erledigung |
| --- | --- |
| 1 | Frage umformuliert: drei Sitze, Liste A 400, B und C je 200; Satz `sbg_frage_gleichstand` zählt die Quotienten (4 und 1) statt der Wiederholung. |
| 2 | Befund und Docstrings: „können … überschreiten“ (Beispiel 4 für 3 Sitze). Die Allaussage ist gestrichen. |
| 3 | „Nicht modelliert“ nennt jede Frist und Zahl der übrigen Paragraphen mit Nummer (§§ 3, 4, 9, 11 Abs 1/2, 12, 16, 26 Abs 2, 32, 34, 46 Abs 1); PRUEFBLATT Tabelle 1 angepasst. |
| 4 | Umbenannt in `verweigerungNichtAusgeschlossen`: `ja` heißt nur, dass § 11 Abs 3 nicht entgegensteht; die Mängelbehebung nach Abs 1 ist im Kopf als ungeprüfte Bedingung genannt. |
| 5 | `monatsfristErfuellt`: der Klemmtag (28. Februar) ist `offen`, der Tag danach `ja`; Satz `monatsfrist_klemme` entsprechend. |
| 6 | § 45 Abs 3 als „ohne Wirkung, weil nur das Ende gerechnet wird“ ausgewiesen; Abs 6 („Arbeitstage“) als nur mittelbar im Modell genannt. |
| 7 | Landesfeiertage als Lesart und nicht geprüft benannt; kein Satz mehr, der „keinen Unterschied“ behauptet. |
| 8 | „lässt … zu“ durch „verlangt Dezimalzahlen“ ersetzt; exakte Bruchrechnung als Lesart. |
| 9 | Docstring auf Fristen nach Tagen (Abs 1) begrenzt; die Sperre unter 2000 ist als Gate-Z2-Vorsicht benannt. Die Aussage des Prüfers, `Datum.toTag` zähle ab 1600, ist nicht als Gate-Begründung gesetzt; die Sperre bleibt, weil das Gate sie verlangt. |
| 10 | Geltungsbeginn: § 25 mit der Novelle LGBl. 96/1975 nach § 47 Abs 1; die Sperre-Aussage nennt nur die zwei Funktionen mit Stichtag. |
| 11 | Überschrift und Spalte „Beispiele“ nennen Sätze; readme-Zeile mit `§ 45 Abs 4`. |
