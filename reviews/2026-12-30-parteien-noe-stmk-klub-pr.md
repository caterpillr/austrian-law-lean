# Review: NÖ Parteienfinanzierungsgesetz 2012 und Stmk Landtagsklubfinanzierung

Stand 30. 12. 2026. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Gesetzestext, Fragen und Signaturen, dann das Modell.

**Ergebnis: nicht reif zum Einreichen.** Zwei Funde der Klasse 1, beide ändern das Ergebnis der Hauptfunktionen.

## Klasse 1 (falsche Rechtsfolge)

### 1.1 Stmk: 1,90 Euro ist der Ausgangsbetrag von 2013, nicht der Betrag für 2026

* **Stellen:** `AustrianLawLean/StmkLKlubFinVG/Zuwendung.lean`: `jahresbetragCent`, Kopf („Geltungsbeginn“, „Annahmen“, „Nicht modelliert“), Beispiele zu `jahresbetragCent`; `AustrianLawLean/Fragen/ParteienKlubs.lean`: `frage_stmk_zwei_von_zehn` und Dateikopf.
* **Gesetz:** § 3 Abs 1 bis 3 stehen wortgleich schon in der Fassung von 2013 (`LST40000277`, 1. 1. 2013 bis 31. 12. 2025, liegt in `.ris-cache/LST40000277.txt`): derselbe Satz „1,90 Euro“, und Abs 3 indexiert ihn „in den folgenden Jahren“ nach dem VPI 2010. Die Novelle LGBl. Nr. 3/2026 hat nach § 8a nur den letzten Satz von Abs 4 aufgehoben. Der Betrag 2026 ist also 1,90 Euro mal Indexveränderung seit 2013, nicht 1,90 Euro.
* **Modell:** `jahresbetragCent 2026 n = some (190 * n)` und `none` für jedes andere Jahr. Die Frage sagt „38.000 Euro für das Jahr 2026“ und antwortet ja. Das ist zu niedrig.
* **Lösung:** 190 Cent nur für 2013 (oder Name `grundbetragCent`); für spätere Jahre `none` oder die Indexveränderung als Pflichteingabe. Die Frage auf 2013 stellen oder den Jahresbetrag als Annahme nennen. Kopf, Fragenkopf, ABGLEICH, PR-Text und die Aussage „Vorfassung nicht gelesen“ nachziehen.

### 1.2 NÖ: Die authentische Interpretation fehlt, das Modell entscheidet das Gegenteil

* **Stellen:** `AustrianLawLean/NOePartFinG/Foerderung.lean`: `wahlwerbendeFoerderung`, `wahlwerbendGilt`, Kopf „Annahmen“ (Lesart zu § 4); `Fragen/ParteienKlubs.lean`: `frage_noe_wahlwerbend`.
* **Gesetz:** Authentische Interpretation NÖ Parteienfinanzierungsgesetz 2012, Gesetzesnummer 20000011, § 1 (`LNO40000073`, ab 6. 11. 2013): „§ 2 Z 2 des NÖ Parteienfinanzierungsgesetzes 2012, LGBl. 0301–0, ist so auszulegen, dass davon Parteien gemäß § 2 Z 1 nicht erfasst sind. Eine Förderung nach § 3 schließt eine Förderung nach § 4 aus.“
* **Modell:** § 4 gelte auch für Landtagsparteien, die Gegenlesart sei „offen“. Eine Partei mit 3.000 von 100.000 Stimmen und einem Mandat bekommt `.betrag 1629000`; nach dem Gesetz hat sie keinen Anspruch nach § 4.
* **Lösung:** Pflichtfeld `imLandtag : Bool` ohne Voreinstellung; bei `true` ist `wahlwerbendGilt` `.nein` bzw. die Förderung `.keinAnspruch`, mit Satz und Beispiel. `LNO40000073` in Kopf, `stand/` (neue Datei für 20000011) und Prüfblatt aufnehmen, die Lesart streichen. Die erste Frage muss sagen, dass die Partei nicht im Landtag vertreten ist. PR-Text nachziehen.

## Klasse 2 (zu sicher, Bedingung fehlt)

### 2.1 NÖ: Grundbetrag 2012 als Förderbetrag ausgegeben

`Foerderung.lean`: `wahlwerbendeFoerderung` (`Ergebnis.betrag`), `jahresbetragCent`. § 6 erhöht die Förderungen mit dem Gehalt VII/1; die Landtagswahlen unter diesem Gesetz liegen nach 2012. Die Funktionen haben keinen Stichtag, und das Ergebnis heißt schlicht „Betrag“. Kopf, Docstring und Frage sagen es, der Typ nicht. **Lösung:** Konstruktor und Funktion als Grundbetrag benennen (`grundbetrag2012`, `grundbetragJahrCent`) oder die Valorisierung als Eingabe führen.

## Klasse 3 (Lücke in Sätzen und Prüfungen)

* **3.1** `klubAnteil_teilbar`, `aufHundertEuroBruch_teilbar`: Sie zeigen nur das Vielfache von 100 Euro; auch „immer abrunden“ oder „immer 0“ erfüllt sie. Es fehlt der Satz, dass das Ergebnis höchstens 50 Euro vom exakten Bruch abliegt (für `.cent n`: `2 * n * sitze` und `2 * gesamtbetrag * mitglieder` unterscheiden sich um weniger als `10000 * sitze`). Die Richtungen decken bisher nur Einzelbeispiele.
* **3.2** `wahlwerbendGilt_ja_ok`: nur eine Richtung der Definition. Besser ein `gdw` (mit dem neuen Feld aus 1.2), im Docstring als Entfaltung ausgewiesen.

## Klasse 4 (Prosa)

* **4.1** `Zuwendung.lean`, „Geltungsbeginn“ und „Nicht modelliert“ (§ 3 Abs 4): Die Frage, welcher Satz aufgehoben ist, ist nicht offen. `LST40000277` hat als letzten Satz „Für die Indexberechnung ist in diesem Fall der Wahltag der Stichtag.“; er fehlt in `LST40035628`. Der angezeigte Satz gilt. Ebenso PR-Text „Offene Punkte“.
* **4.2** `frage_stmk_zwei_von_zehn`, Antwort: „Ohne Antrag bis 31. Dezember“ gilt nicht im Wahljahr (§ 2 Abs 1 Satz 2: drei Monate ab dem Wahltag).
* **4.3** `frage_noe_wahlwerbend`: Die Frage sagt „einen Prüfbericht vorgelegt“, der Satz setzt voraus, dass er die ausschließliche Verwendung für die Wahlwerbung bestätigt (§ 4 Abs 1). Das gehört in Frage oder Antwort. Ebenso deckt `pruefberichtBestaetigt = false` im Docstring von `wahlwerbendeFoerderung` nur den fehlenden Bericht ab, nicht den, der nicht bestätigt.
* **4.4** `ruecklageInGrenze`: Zeitraum in ganzen Jahren; 4 Jahre und 6 Monate lassen sich nicht eingeben (Monate verwenden oder die Annahme nennen).
* **4.5** PRUEFBLATT § 3 sagt, Justiz sei nicht abgefragt; der Kopf von `Zuwendung.lean` nennt Justiz. Die Abfrage wurde hier nachgeholt (Titel, Justiz, Rechtssätze: 0 Treffer); der Kopf stimmt damit, das Prüfblatt ist nachzuziehen.

## Gegengeprüft ohne Fund

* Abschnitte „no effect“: NÖ § 1, NÖ §§ 7 und 8, Stmk §§ 1, 5 und 6 (im Volltext nachgelesen).
* NÖ § 2 Z 2 Schwellen (genau 2 % nein, 14/15 Wahlkreise), 5,43 × 3.000 = 16.290 Euro, Anteil nach § 3 Abs 1; Stmk Rundung am exakten Bruch und Mitte `offen`.
* Kein Lean-Lauf: Die Funde folgen aus den Definitionen und dem Gesetzestext.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben: `jahresbetragCent` antwortet nur für 2013; Frage, Kopf, Befunde und PR-Text nennen den Ausgangsbetrag. `LST40000277` steht im Kopf und als `historisch` in `stand/`. |
| 1.2 | Behoben: Pflichtfeld `imLandtag`, `wahlwerbendGilt` dann `nein`, Satz `landtagspartei_keine_foerderung`; `LNO40000073` in Kopf und `stand/` (20000011); Lesart gestrichen. |
| 2.1 | Behoben: `Ergebnis.grundbetrag2012`, `grundbetragJahrCent`. |
| 3.1 | Behoben: `aufHundertEuroBruch_abstand`, `klubAnteil_abstand` (weniger als 50 Euro vom exakten Bruch). |
| 3.2 | Behoben: `wahlwerbendGilt_ja_gdw`, als Entfaltung ausgewiesen. |
| 4.1 | Behoben: der aufgehobene Satz ist der zum Stichtag der Indexberechnung; der angezeigte Satz gilt. |
| 4.2 | Behoben: Antwort nennt die Dreimonatsfrist im Wahljahr. |
| 4.3 | Behoben: Frage und Docstring nennen die Bestätigung im Prüfbericht. |
| 4.4 | Behoben: `ruecklageInGrenze` rechnet mit dem Tag der Bildung und dem Tag der Verwendung. |
| 4.5 | Behoben im Prüfblatt. |
