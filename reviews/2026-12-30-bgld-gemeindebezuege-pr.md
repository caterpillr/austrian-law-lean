# Review: Burgenländisches Gemeindebezügegesetz (Bezüge der Gemeindeorgane), zweite Prüfung

Geprüft: `AustrianLawLean/BgldGBezG/Bezuege.lean` (B), `AustrianLawLean/Fragen/BgldGemeindebezuege.lean` (F),
`stand/Bgld-GBezG-10000510.json`, PRUEFBLATT.md, ABGLEICH.md, PR.md, uebergabe.json.
Gesetzestext: Gesamttext der geltenden Fassung (RIS, Gesetzesnummer 10000510, 30. 12. 2026), zuerst ohne das Modell gelesen.

## Eigene Antworten vor dem Modell

* § 6: Grenzen oben eingeschlossen (500 → 27,76 %, 501 → 31,72 %, 7 000 → 50,51 %, 7 001 → 54,13 %).
* § 10: 350/351, 700/701, 1 000/1 001 ebenso.
* Ein neuer Einwohnerstand wirkt erst ab dem übernächsten Jahr nach dem Stichtag (§ 25).
* §§ 7, 8 rechnen vom Bezug des Bürgermeisters; ob samt Zuschlag nach § 25b, ist offen. § 8 gilt für den Kassenführer nur, wenn er
  Mitglied des Gemeinderates ist.
* Gegenfälle zum erwarteten Ergebnis: § 3 Abs 4 (nur der höchste Bezug), § 24 (Ruhen; Stellvertreter erhält den Bezug des
  Bürgermeisters), § 25a (Kürzung), § 29 (zehn Elftel); Eisenstadt und Rust ohne Einwohnerstufen.
* Vor dem 1. 1. 2023 galten für §§ 6, 10, 11, 17 andere Fassungen.

Ergebnis: Alle Prozentsätze und Stufengrenzen im Modell stimmen mit dem Text überein.

## Klasse 1 (falsches Rechtsergebnis)

Keine Funde.

## Klasse 2 (zu sicher, fehlende Bedingung)

1. **B `vorstandBezugCent` / `vorstandProzent`.** § 8: „dem Kassenführer, **der Mitglied des Gemeinderates ist**“. Die Bedingung ist
   weder Eingabe noch Annahme und steht auch nicht unter „Nicht modelliert“ (ABGLEICH.md hält das als offenen Prüfpunkt fest).
   *Abhilfe:* im Doc-Kommentar und unter „Annahmen“ nennen („der Anspruch selbst ist vorausgesetzt: Vorstandsmitglied oder
   Kassenführer mit Gemeinderatsmandat“) oder als Eingabe führen.
2. **F `frage_buergermeister_501`.** „Ja, der Prozentsatz steigt“, wenn die Gemeinde von 500 auf 501 Einwohner wächst. Nach § 25
   zählt nicht der aktuelle Stand, sondern die Statistik zum 31. Oktober, und diese wirkt erst mit Beginn des übernächsten
   Kalenderjahres (Stichtag 31. 10. 2026 → ab 1. 1. 2028). *Abhilfe:* diesen Satz in die Antwort aufnehmen.
3. **Behauptungen zum Stichtag** (B `@nicht-modelliert 10000510/p33`, PR.md). B sagt, die Stichtage für §§ 6, 10, 11, 17 „gehen als
   Eingabe in die Funktionen ein“; PR.md sagt, die Stufen der vier Paragraphen gälten ab 2023, „vor diesem Tag geben die Funktionen
   `none`“. Einen Stichtag hat nur `buergermeisterBgoSeit` (§ 6). `ortsvorsteherProzent`, `bgmEisenstadtProzent`,
   `bgmRustProzent`, `vizeBezugCent`, `vorstandBezugCent` liefern immer die Werte von 2023. *Abhilfe:* beide Texte auf „nur § 6 hat
   eine Stichtagsfunktion; alle anderen Werte gelten ab 1. 1. 2023 und prüfen kein Datum“ ändern (oder die Funktionen ergänzen).
4. **B `vizeBezugCent`, `vorstandBezugCent`** (Zuschlag nach § 25b). Die Lesart „ohne Zuschlag“ ist benannt, aber kein Satz oder
   Beispiel zeigt den Unterschied, obwohl AGENTS.md das für eine fest verdrahtete Lesart verlangt; der Kopf sagt zugleich, wo eine
   Frage offen sei, stehe `offen`. *Abhilfe:* Beispiel mit beiden Werten (Vizebürgermeister bei 500 Einwohnern und 100 000 Cent:
   11 104 ohne, 13 880 mit Zuschlag) und den Satz „wo die Frage offen ist, steht `offen`“ im Abschnitt „Rechtsprechung“ streichen.

## Klasse 3 (Lücken in Prüfungen und Tests)

5. **B § 6, § 10, § 17.** Geprüft sind nur die Grenzen 500/501 und 7 000/7 001 sowie 1 200 Einwohner (§ 6) und 350/351 (§ 10).
   Die Grenzen 1 000, 1 500, 2 000, 2 500, 3 000, 4 000, 5 000 (§ 6), 700 und 1 000 (§ 10), die meisten Prozentsätze und
   `bgmRustProzent` sind durch kein Beispiel festgehalten; `buergermeisterProzentBgo_monoton` bemerkt etwa 3 864 → 3 865 nicht.
   PRUEFBLATT.md, Abschnitt 4, behauptet ein Beispiel für 1 000/1 001, das es nicht gibt. *Abhilfe:* je Stufe ein `decide` an beiden
   Seiten der Grenze, je eines für § 10 (700/701, 1 000/1 001) und § 17; PRUEFBLATT berichtigen.
6. **Umfang:** §§ 12, 13, 18, 19 sind feste Prozentsätze (35 % und 20 %) wie §§ 7, 8 und fehlen nur „für ein späteres Paket“.
   Empfehlung: mit aufnehmen (§ 19 lautet „20 % des Bürgermeisters“, ohne „Bezuges“). Kein Fehler im Modell.

## Klasse 4 (Prosa)

7. **F `frage_buergermeisterin_1200`:** „Stufe über 1 001 bis 1 500 Einwohner“ schließt 1 001 aus. Richtig: „Stufe von 1 001 bis
   1 500“. Dazu „Gemeinde nach der Gemeindeordnung (nicht Eisenstadt oder Rust)“.
8. **PR.md:** Rechtsprechung sei „für den Gesetzestitel und jede modellierte Bestimmung“ abgefragt. Laut B und PRUEFBLATT nur für
   den Titel und §§ 6, 22, 25b, 26, nicht für §§ 4, 7, 8, 10, 11, 17. *Abhilfe:* Satz an die tatsächlichen Abfragen anpassen.
9. **B `-- Modultabelle`:** `sitzungsgeldAnspruch` steht als Beispiel für Sätze, ist aber eine Definition ohne eigenen `theorem`.
10. **B „Annahmen“, Ausgangsbetrag:** § 2 Abs 1 bindet an die Kundmachung „mit Wirksamkeit zum 1. Jänner 2023“, danach Anpassung
    nach Abs 2. Ein halber Satz dazu verhindert, dass jemand eine beliebige Kundmachung einsetzt.
11. **Arbeitsdateien:** ABGLEICH.md führt noch Zeilen und Beispiele zu §§ 25b, 26, 27, uebergabe.json noch deren Normen (in
    `stand/` stehen sie richtigerweise nicht). PRUEFBLATT.md: § 30a („Verzicht“) ist nicht „ohne Wirkung“, ein Verzicht ändert den
    ausgezahlten Betrag, und ob ein Verzichtender nach § 22 Sitzungsgeld erhält, lässt der Text offen.

## Stichproben zum PRUEFBLATT

* Art. 3, § 28, § 30: „no effect“ für die modellierten Beträge bestätigt. § 30a: siehe Fund 11.
* Rechtsprechung wiederholt (30. 12. 2026): „Gemeindebezügegesetz“ (VwGH, Rechtssätze), „Bgld GBezG“ (Justiz, Rechtssätze),
  „Gemeindebezügegesetz Burgenland“ (LVwG, Entscheidungstexte): je 0 Treffer.

## Nicht geprüft

Kein Lean-Lauf (die Funde beruhen auf dem Lesen), keine früheren Fassungen, keine Materialien.

## Erledigung

Jeder Fund wurde gegen den Text geprüft. Keine Rechtsauskunft.

| Fund | Erledigung |
| --- | --- |
| 1 Kassenführer (§ 8) | Behoben: Anspruch als Annahme im Kopf und im Doc-Kommentar. |
| 2 Frage 500/501 | Behoben: Wirkung erst ab dem übernächsten Kalenderjahr (§ 25) in der Antwort. |
| 3 Stichtag | Behoben: Modul und Beschreibung sagen, dass nur § 6 eine Stichtagsfunktion hat. |
| 4 Zuschlag bei §§ 7, 8 | Behoben: Beispiel 11 104 gegen 13 880; der Satz zu `offen` ist gestrichen. |
| 5 Stufengrenzen | Behoben: Beispiele an allen Grenzen der §§ 6 und 10 und für § 17. |
| 6 §§ 12, 13, 18, 19 | Nicht aufgenommen: nur empfohlen, kein Fehler; bleiben unter „Nicht modelliert“. |
| 7 Frage 1 200 | Behoben. |
| 8 Rechtsprechungsabfragen | Behoben in der Beschreibung. |
| 9 Modultabelle | Behoben: `sitzungsgeldAnspruch` entfernt. |
| 10 Ausgangsbetrag | Behoben unter „Annahmen“. |
| 11 Arbeitsdateien, § 30a | Behoben: Zeilen zu §§ 25b, 26, 27 entfernt, § 30a berichtigt (auch im Modul). |
