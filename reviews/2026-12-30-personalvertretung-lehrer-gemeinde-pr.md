# Zweitprüfung: Salzburger Landeslehrer-Personalvertretungs-Wahlordnung (Modul und Fragen)

Stand 30. Dezember 2026. Geprüft gegen den ganzen Verordnungstext (Gesetzesnummer 10000153). W = `AustrianLawLean/SbgLehrerPVWO/Wahl.lean`,
F = `AustrianLawLean/Fragen/SbgLehrerPVWO.lean`. Kein Fund der Klassen 1 oder 2.

## Funde

### 1 (Klasse 3): F, `sbg_frage_gleichstand`: die Frage nennt nur den dritten Sitz als offen

* **Text:** § 25 Abs 1 lit c: „Haben nach dieser Berechnung mehrere Wählergruppen den gleichen Anspruch auf ein Mandat, so entscheidet das Los.“
* **Fall:** A 400, B 200, C 200, drei Sitze. Sicher ist nur das erste Mandat von A. Um **zwei** Sitze stehen drei gleiche Ansprüche (zweites Mandat A, B, C).
  „Wer bekommt den dritten Sitz?“ lässt glauben, der zweite sei vergeben. Die Erledigung zu Fund 1 der früheren Prüfung ist damit nur halb umgesetzt.
* **Kleinste Korrektur:** Frage „Wer bekommt die Sitze?“, Antwort: „Einen sicher A; um die zwei anderen lost man zwischen dem zweiten Anspruch von A, B und C.“
  Dabei „vier Quotienten mit Wahlzahl 200 oder mehr“ zu „vier Quotienten von 200 oder mehr, davon einer darüber“.

### 2 (Klasse 3): W, `fristende`: zurückberechnete Fristen sind nicht abgegrenzt

* **Text:** § 11 Abs 5 „spätestens am zehnten Tage vor dem (ersten) Wahltage“; ebenso §§ 6 Abs 2, 7 Abs 1, 9 Abs 1, 34. § 45 Abs 4: „so endet die Frist am
  nächstfolgenden Arbeitstag“, ohne zu sagen, ob das auch rückwärts gilt.
* **Fall:** Der zehnte Tag vor dem Wahltag ist Samstag, 6. März 2027. `fristende ⟨2027, 3, 6⟩` liefert Montag, 8. März, als sicheres Ende. Die Arbeitsregeln
  des Projekts verlangen rückwärts eine offene Lesart.
* **Kleinste Korrektur:** Im Docstring und unter „Nicht modelliert“: „Nur vorwärts laufende Fristen; ob § 45 Abs 4 eine vom Wahltag zurückgerechnete Frist
  verschiebt, ist offen und hier nicht gerechnet.“

### 3 (Klasse 4): W, `wahlausschuss_ungerade`

* Der Docstring („eine Mehrheit, die eindeutig ist“) sagt mehr als der Satz `m % 2 = 1`: Stimmenthaltung und Abwesenheit sind nicht geprüft, und § 46 Abs 3
  (Übergangsbestimmung) gibt entsandten Vertretern Stimmrecht. Korrektur: den Halbsatz streichen.

### 4 (Klasse 4): W, „Geltungsbeginn“ zu § 8 Abs 1

* § 47 Abs 1 und 3: Abs 1 wurde zuletzt mit 12. November 1975 geändert, 2004 nur Abs 3. `monatsfristErfuellt` ist vor dem 26. Oktober 2004 darum vorsichtiger
  als nötig (`offen`, kein falsches Ergebnis). Korrektur: im Kopf so sagen.

### 5 (Klasse 4): W, Docstring von `fristende`

* „(Gate Z2)“ ist ein Werkzeugname ohne Aussage für Lesende. Korrektur: streichen.

## Geprüft und richtig

* § 2: 19 nicht geregelt, 20 und 300 → 3, 301 und 1 000 → 5, 1 001 → 7.
* § 8 Abs 1: 1. 3. → 31. 3. nein, 1. 4. ja; Klemmtage (28. 2. 2026, 29. 2. 2028, 30. 4.) offen.
* § 11 Abs 3: drei Gründe vollständig; `ja` heißt nur „nicht ausgeschlossen“.
* § 25: n-größter Quotient mit Vielfachheit, `mandate` abgerundet, beide Beispiele nachgerechnet. Die exakte Bruchrechnung ist als Lesart ausgewiesen (eine
  aufgerundete Dezimalzahl 66,67 gäbe einer einzigen Liste mit 200 Stimmen nur zwei von drei Mandaten).
* § 45 Abs 4, nachgerechnet: Karfreitag 2018, 2020 und 2027, 1. 5., 6. 1. und 26. 10. 2027 verschoben; 24. 12. und 31. 12. bleiben.
* § 47 Abs 6: die Änderungen ab 1. Jänner 2027 sind richtig ausgenommen. Zitate (`tools/zitate.py`) in Ordnung.
* Frühere Prüfung: die übrigen als erledigt geführten Punkte stehen im Code.

Nicht geprüft: Rechtsprechungssuche, Bundes-Personalvertretungsgesetz, frühere Fassungen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Frage `sbg_frage_gleichstand` neu gefasst: nur ein Sitz ist sicher, um zwei Sitze entscheidet das Los. |
| 2 | Docstring von `fristende` und „Nicht modelliert“: nur vorwärts laufende Fristen. |
| 3 | Halbsatz zur Mehrheit gestrichen. |
| 4 | Im Kopf gesagt, dass `offen` bzw. `none` vor 2004 vorsichtig ist und nicht abgeglichen wurde. |
| 5 | Interner Vermerk im Docstring gestrichen. |
