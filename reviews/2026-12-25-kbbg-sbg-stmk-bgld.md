# Review: Besuchspflicht Salzburg, Steiermark, Burgenland (25. 12. 2026)

## Ergebnis

Klasse 1: 2, Klasse 2: 4, Klasse 3: 5. Alter, Stichtage am 1./2. September, Fristdaten und Fragen-Antworten stimmen mit den gelesenen Texten.

## Befunde

1. **Klasse 1.** `AustrianLawLean/SbgKBBG/Besuchspflicht.lean`, `umfang` (samt Lesart „Umfang als Mindestmaß?“). § 22 Abs 4: „Die Besuchspflicht besteht im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche.“ Die Zahl bestimmt, wie weit die Pflicht reicht; längerer Besuch verletzt sie nicht.
   Fall: `umfang 5 30 = .offen` für ein Kind, das fünf Tage je sechs Stunden da ist. Die Pflicht ist erfüllt. Der Docstring von `Umfang` spricht selbst von „Mindestzahl“. `umfang_grenzen` schreibt `umfang 4 21 = .offen` fest.
2. **Klasse 1.** `AustrianLawLean/StmkKBBG/Besuchspflicht.lean`, `umfang`. § 38 Abs 1: „dass ihr Kind die Einrichtung an fünf Tagen pro Woche für insgesamt 20 Stunden besucht“.
   Fall: `umfang 5 30 = .offen` (ebenso `umfang 6 20`). Wer 30 Stunden an fünf Tagen besucht, besucht auch 20 Stunden an fünf Tagen.
3. **Klasse 2.** `SbgKBBG` und `StmkKBBG`, Kopf „Geltungsbeginn“, gegen `fassungAb`, `muster_*`/`grenze_*` und `Fragen/Kinderbetreuung.lean`. Salzburg: „gilt für Besuchspflichten, die im Kalenderjahr 2026 oder später beginnen; frühere Beginnjahre sind nicht geprüft“. Steiermark: „in einem Betriebsjahr ab 2026“.
   Fall: Geburt 1. 9. 2020. `frage_sbg_1_september` und `frage_stmk_1_september` antworten ohne Vorbehalt „Ja“ für 2025, also außerhalb des erklärten Bereichs. In der Steiermark steht zudem `fassungAb` auf 14. 9. 2020. Das Ergebnis selbst stimmt: Die alten Texte (LSB40026082, LST40025113/114) sind in den tragenden Sätzen gleich.
4. **Klasse 2.** `SbgKBBG`, Kopf „Geltungsbeginn“: „Die Fassung bis 30. 4. 2026 (LSB40026082, Fassung vom 1. 9. 2025)“. LSB40026082 nennt als Geltung 15. 07. 2022 bis 31. 12. 2025 (LGBl 51/2022). Die Fassung zwischen 1. 1. und 30. 4. 2026 ist damit eine andere und wird nicht genannt.
5. **Klasse 2.** `BgldKBBG`, `Kind.schulpflichtImFolgejahr` / `pflichtig`. § 24 Abs 4: „im Folgejahr schulpflichtig werden“ hängt am jeweiligen Jahr `j`; das Feld ist von `j` unabhängig.
   Fall: `pflichtig musterKind 2027 = true` (geboren 31. 8. 2020, seit 2026 schulpflichtig). `frage_bgld_15_oktober` setzt für `j = 2025` das Feld `true` (also Schulpflicht 2026), die Frage sagt 2027. Das Ergebnis dort stimmt wegen des Alters. Der Docstring sagt nicht, dass die Eingabe je `j` neu zu wählen ist.
6. **Klasse 2.** `BgldKBBG`, Kopf „Geltungsbeginn“: „§ 24 Abs 4 lautet in der Fassung vom 1. 6. 2022 (LBG40021480) und 1. 10. 2024 (LBG40026986) gleich“. LBG40021480 ist die Fassung LGBl 70/2019 (01. 11. 2019 bis 11. 07. 2022), keine vom 1. 6. 2022. Sie sagt in Abs 4 „Kinderbetreuungseinrichtungen“ statt „Kinderbildungs- und -betreuungseinrichtungen“. Die Fassung von Juli 2022 bis September 2024 wird damit nicht belegt.
7. **Klasse 3.** `SbgKBBG` und `BgldKBBG`, Theorem `stichtag_vor_fassung`: Der Docstring beschreibt die Befreiung, nicht den Stichtag. Er gehört zu `befreit_nicht_besuchspflichtig` bzw. `ausnahme_nie_pflichtig`.
8. **Klasse 3.** `SbgKBBG`, Befunde, dritter Punkt („ob der Hauptwohnsitz im Land Salzburg ist, wenn der Antrag läuft“): unverständlich, kein Befund aus dem Modell.
9. **Klasse 3.** `SbgKBBG`, Kopf zu § 83: „§ 26: Personal in Kleinkindgruppen“. Der geänderte § 26 Abs 5 betrifft das Zusatzpersonal nach Abs 4, also Kindergartengruppen. Am Ergebnis (kein Einfluss auf § 22) ändert das nichts. Dasselbe im Prüfblatt, Tabelle 1.
10. **Klasse 3.** `BgldKBBG`, Kopf: „zuletzt geändert durch LGBl. Nr. 60/2024 bzw. 99/2025“. Die gelesenen Texte (§§ 16, 24, 35) belegen 99/2025 nicht.
11. **Klasse 3.** Alle drei Köpfe: „Vfgh nicht abgefragt“. Das Prüfblatt (Tabelle 3) und `jud-vfgh.txt` zeigen eine Abfrage mit 0 Treffern.

## Schritt 1: eigene Antworten

- Salzburg: Hauptwohnsitz; 5. Lebensjahr bis 31. 8. (Abs 1); Beginn zweiter Montag im September (Abs 3); 20 Stunden an mindestens vier Werktagen; befreit: vorzeitige Volksschule, sonst auf Antrag (bis Ende Februar).
  31. 8. und 1. 9. 2020: 2025. 2. 9., 15. 10., 15. 12. 2020: Abs 1 nennt 2026, Abs 3 2025 (offen). 1. 1. 2020: 2025 gegen 2024 (offen).
- Steiermark: Fenster 1. 9. bis 31. 8., Besuch im folgenden Betriebsjahr; fünf Tage, 20 Stunden; Bekanntgabe 15. 3. (früher 30. 4.), Anträge 31. 12.
  31. 8., 1. 9. und 1. 1. 2020: 2025. 2. 9., 15. 10., 15. 12. 2020: 2026.
- Burgenland: 5. Lebensjahr vor dem 1. 9. und im Folgejahr schulpflichtig; mindestens vier Tage und 20 Stunden; Ausnahmen auf Antrag bis Ende Februar.
  31. 8., 1. 9. und 1. 1. 2020: 2025. 2. 9., 15. 10., 15. 12. 2020: 2026.
- Fragen: Salzburg Ja / offen; Steiermark Ja / Nein (vier Tage); Burgenland Ja / Nein / Ja.
- Vermutete Bruchstellen: alte Fassungen, 1. Jänner, das jahresunabhängige Schulpflicht-Feld.
- Einschränkung: Die Docstrings der Fragendatei waren beim Suchen der Signaturen schon sichtbar; die Antworten zu den Fragen sind daher nicht ganz unabhängig. Befunde 1 und 2 fielen erst in Schritt 2 auf.

## Nicht geprüft

- Salzburg § 22 in der Fassung 1. 1. bis 30. 4. 2026 (nicht abgerufen; kein RIS-Abruf in diesem Review).
- Burgenland § 24 in der Fassung Juli 2022 bis September 2024; SchPflG, Schulzeitgesetze, §§ der Begriffsbestimmungen.
- Rechtsprechung: nur die gespeicherten Suchergebnisse, keine neuen Abfragen.
- Kein `lake build`; Aussagen über Funktionswerte beruhen auf dem Lesen der Definitionen. Wortlautzitate: gespeicherte Prüfausgabe `zitate.txt` („OK“) und Stichproben.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (Klasse 1, Salzburg `umfang`) | Behoben: mehr Tage oder Stunden erfüllen die Untergrenzen; `umfang` ist ein Bool, `umfang_grenzen` prüft 5 Tage mit 30 Stunden |
| 2 (Klasse 1, Steiermark `umfang`) | Behoben: fünf oder mehr Tage mit mindestens 20 Stunden erfüllen § 38 Abs 1 (Untergrenzen); `umfang 5 30` ist `true` |
| 3 (Klasse 2, Geltungsbeginn/Fragen 2025) | Behoben: Salzburg-Fassung ab 1. 9. 2025 (LSB40026082) abgerufen; Abs 1, 3, 4 gleich; `fassungAb` auf 1. 9. 2025 gesetzt, Stichtag-Test ergänzt. Steiermark: Kopf an `fassungAb` 14. 9. 2020 angepasst |
| 4 (Klasse 2, LSB40026082-Geltung) | Behoben: Geltung der Fassung 1. 9. 2025 durch den Abruf belegt; Kopf nennt sie nicht mehr als „vom 1. 9. 2025 bis 30. 4. 2026“ |
| 5 (Klasse 2, Bgld `schulpflichtImFolgejahr` je `j`) | Behoben: Docstring des Feldes sagt, dass es für das Kindergartenjahr `j` gilt und bei anderem `j` neu zu setzen ist |
| 6 (Klasse 2, Bgld Fassungen 2022/2024) | Behoben: LBG40021480 als Fassung LGBl. 70/2019 benannt; die Fassung ab 1. 6. 2022 ist nicht behauptet; Zwischenfassungen als nicht verglichen ausgewiesen |
| 7 (Klasse 3, Docstring `stichtag_vor_fassung`) | Behoben: Docstrings den richtigen Sätzen zugeordnet |
| 8 (Klasse 3, unverständlicher Befund) | Behoben: Befund gestrichen |
| 9 (Klasse 3, § 26 Titel) | Behoben: Titel „zusätzliches Betreuungspersonal“ (Kopf und Prüfblatt) |
| 10 (Klasse 3, Bgld 99/2025) | Behoben: nicht mehr genannt; Änderung auf LGBl. 60/2024 beschränkt |
| 11 (Klasse 3, Vfgh) | Behoben: Vfgh-Abfrage mit 0 Treffern im Kopf und im Prüfblatt genannt |
