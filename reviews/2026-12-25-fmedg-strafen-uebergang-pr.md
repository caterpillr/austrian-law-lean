# Review vor dem PR: FMedG, Strafen, Übergangsrecht 2015, Einrichtung und Aufzeichnungen, 25. 12. 2026

Zweite, unabhängige Durchsicht nach den Korrekturen aus `reviews/2026-12-25-fmedg-strafen-uebergang.md`. Geprüft:
`FMedG/Strafen.lean`, `FMedG/Uebergang.lean`, `FMedG/Einrichtung.lean`, `FMedG/Aufzeichnungen.lean`, die fünf neuen Fragen in
`Fragen/Kinderwunsch.lean` und die geänderten Absätze in `FMedG/Spende.lean` und `FMedG/Zulaessigkeit.lean`. Methode nach
`.agents/skills/semantische-pruefung/SKILL.md`: zuerst die Fragen und Grenztage aus den Normtexten beantwortet, dann
verglichen. Zwei Ausgaben wurden mit `#eval` nachgerechnet; der Gesamtbau war nicht Teil dieser Durchsicht. Kein Mensch hat die
rechtliche Richtigkeit geprüft.

## Ergebnis

Kein Fund der Klasse 1. Zwei Funde der Klasse 2, zwei der Klasse 3, vier der Klasse 4. Die fünf Fragen decken sich im
Ergebnis mit den eigenen Antworten. Die Korrekturen zu den Funden 1 bis 7 und 9 bis 13 des ersten Reviews halten; die zu
Fund 8 ist unvollständig (Fund 4 unten), die zu Fund 3 bringt Fund 8 unten mit sich.

## Klasse 2: Widerspruch zwischen Text und Modell

### 1. `Aufzeichnungen.pflichtAm`: Aufbewahrungspflicht vor dem Gesetz

`FMedG/Aufzeichnungen.lean`, Zeile 97. § 26 Abs 1: „Dieses Bundesgesetz tritt mit 1. Juli 1992 in Kraft.“ Die Funktion hat
keine Grenze bei 1992:

* `pflichtAm .behandlung ⟨1990,1,1⟩ ⟨2026,1,1⟩ false` ergibt `.anLandeshauptmannUebermitteln`;
* `pflichtAm .behandlung ⟨1990,1,1⟩ ⟨1991,1,1⟩ false` ergibt `.aufbewahren`, also eine Pflicht an einem Tag ohne Gesetz.

`meldung` und `ausnahmeAuskunft` im selben Modul grenzen bei 1992 ab. Das Verwaltungsgericht Wien (VGW-101/092/6960/2024,
5. 8. 2024, zu §§ 15, 18 Abs 3 und 20 Abs 2) verneint für Spenden vor dem Inkrafttreten eine Pflicht zu Aufzeichnungen nach
§ 15 und damit zur Aufbewahrung.

**Vorschlag:** Eigener Ausgang (`nichtModelliert`) für Stichtag oder Beginn vor dem 1. 7. 1992, mit Grenzbeispiel
30. 6./1. 7. 1992.

### 2. Rechtsprechung in `Aufzeichnungen.lean`: falscher Verweis, §§ 15 und 18 unvollständig abgefragt

`FMedG/Aufzeichnungen.lean`, Zeilen 48 und 49: „Zu §§ 20 und 21 siehe `FMedG/Spende.lean` (VGW-101/092/6960/2024).“

* `Spende.lean` nennt keine Abfrage zu § 21, und die Entscheidung betrifft § 21 nicht.
* Sie ist im RIS zu **§ 15, § 18 Abs 3 und § 20 Abs 2** verschlagwortet. Für § 15 wurden nur Justiz und VwGH abgefragt („kein
  Treffer“), für § 18, der hier modelliert ist, ist keine Abfrage genannt.

Nachgeholt am 25. 12. 2026: `"FMedG §18"` Justiz und VwGH kein Treffer, Verwaltungsgerichte nur VGW-101/092/6960/2024;
`"FMedG §21"` Justiz, VwGH und Verwaltungsgerichte kein Treffer.

**Vorschlag:** Die Entscheidung im Kopf bei §§ 15 und 18 Abs 3 führen (keine Pflicht vor dem Inkrafttreten, Fund 1) und die
Abfragen zu §§ 18 und 21 so nennen, wie sie gelaufen sind.

## Klasse 3: Behauptung geht über den Beweis hinaus

### 3. `untersagung_nur_bei_verletzung` beweist nicht „nur bei Verletzung“

`FMedG/Einrichtung.lean`, Zeile 53 (Befund) und 145. § 5 Abs 3 Satz 2 verlangt für die Untersagung, dass die Bestimmungen
„schwerwiegend oder trotz Ermahnung wiederholt verletzt worden sind“. Der Satz zeigt nur
`einschreiten .meldung a s w e = einschreiten .meldung b s w e`, also dass der Wegfall der Voraussetzungen nichts ändert.
Er bliebe auch wahr, wenn `einschreiten .meldung` immer `.untersagen` ergäbe.

**Vorschlag:** Zusätzlich beweisen:
`einschreiten .meldung a s w e = .untersagen ↔ s = .ja ∨ (w = true ∧ e = true)`, und den Befund auf diesen Satz stützen.

### 4. `meldefrist_2024`: Docstring ohne die Bedingung

`FMedG/Aufzeichnungen.lean`, Zeile 191: „Die Frist endet am 2. 4. 2024, nach beiden Regeln.“ § 21 Abs 1 sagt nur „spätestens
zum 31. März“, die Meldung geht an eine GmbH. Befund und „Nicht modelliert“ lassen offen, ob eine der Verschiebungsregeln
gilt; der Docstring stellt das Ende als Tatsache hin.

**Vorschlag:** „Wenn § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt, endet die Frist am 2. 4. 2024.“

## Klasse 4: Kleinere Unschärfen

### 5. Alter § 8 Abs 5 (ein Jahr) weder modelliert noch als fehlend genannt

`FMedG/Uebergang.lean`, Zeile 61, nennt als nicht modelliert nur „§§ 4, 6 und 7 vor 2015“. § 8 Abs 5 bis 23. 2. 2015
(`NOR40124518`): „darf … nicht älter als ein Jahr sein“; auch der Widerruf nach Abs 4 war anders geregelt (bei der
Vereinigung außerhalb des Körpers konnte der Mann nur bis zur Vereinigung widerrufen). `Verfahren.zustimmungAktuell` und
`Verfahren.maengel` haben keine Zeitgrenze: `zustimmungAktuell ⟨2012,1,1⟩ ⟨2013,6,1⟩` ergibt `true`, nach dem damaligen
Text war die Zustimmung zu alt. Seit dem 24. 2. 2015 sind es zwei Jahre (`NOR40168495`).

**Vorschlag:** § 8 Abs 2 bis 5 alt unter „Nicht modelliert“ nennen, mit dem Hinweis, dass `Verfahren` nur für Behandlungen
ab dem 24. 2. 2015 gilt.

### 6. `ausnahmeAuskunft`: „zum Wohl des Kindes“ fehlt

`FMedG/Aufzeichnungen.lean`, Zeile 131. § 20 Abs 2 Satz 2 (alt und neu) verlangt Auskunft „Zum Wohl des Kindes … in medizinisch
begründeten Ausnahmefällen“. Die Eingabe heißt nur `medizinischBegruendet`; `.erteilen` folgt ohne das Kindeswohl.

**Vorschlag:** Eigene Wertung, oder im Doc-Kommentar und in `frage_auskunft_altfall` sagen, dass die Eingabe beides umfasst.

### 7. `Strafen`: „Jede Funktion hier nimmt den Tag der Tat“

`FMedG/Strafen.lean`, Zeile 35. `verfall` (Zeile 255) nimmt keinen Tag und rechnet auch für Taten, die das Modul als
`nichtModelliert` führt. **Vorschlag:** „`rahmen` und `ahndung` nehmen den Tag der Tat; `verfall` hat keinen.“

### 8. `altErfasst : Bool` ist eine Rechtsfrage

`FMedG/Strafen.lean`, Zeile 156. Ob der alte Wortlaut ein Verhalten erfasst, ist eine Subsumtion des Aufrufers. Nach
AGENTS.md 3.2 hat eine Wertung den Typ `Wertung`, nie `Bool`; wer die Frage nicht beantworten kann, muss heute `true` oder
`false` wählen und bekommt „Strafe“ oder „kein Tatbestand“. **Vorschlag:** `Wertung`, bei `.offen` Ergebnis `offen`.

## Eigene Antworten an den Grenztagen

| Frage | Antwort aus dem Text | Modell |
|---|---|---|
| Arzt, Behandlung ohne Zustimmung, 2026 | bis 50 000 Euro, falls nicht gerichtlich strafbar; davor 36 000 | gleich |
| Zwei Frauen, Spendersamen, Jänner 2015 | §§ 2 und 3 erfüllt, Indikation und Samenschranke aufgehoben | gleich |
| Kind 2012, Auskunft an die obsorgende Person | nur mit Pflegschaftsgericht (§ 26 Abs 3, Lesart) | gleich (Fund 6) |
| Unterlagen vom 1. 3. 2000 am 25. 12. 2026 | nicht vernichten; nach 30 Jahren an den Landeshauptmann | gleich |
| In-vitro-Fertilisation in der Ordination nach Meldung | nein, Zulassung einer Krankenanstalt | gleich |
| Meldefrist für 2023 | 31. 3. 2024 ist Ostersonntag; 2. 4. nur bei Verschiebung | Fund 4 |
| Unterlagen zu einer Behandlung von 1990 | das Gesetz galt noch nicht | Fund 1 |

## Gegengelesen

* § 6 (`NOR40168493`), § 12 (`NOR40168499`), § 27 (`NOR40168516`): als „ohne Rechenfolge“ vertretbar. § 6 Abs 2 enthält ein
  Benachteiligungsverbot ohne eigene Rechtsfolge; § 12 wirkt über §§ 23 und 24, die modelliert sind.
* Abfrage `"FMedG §23"` (Verwaltungsgerichte) wiederholt: nur LVwG-S-2717/001-2017; Sachverhalt, Betrag, Zeitraum und
  Aufhebung wegen Unzuständigkeit sind in `Strafen.lean` richtig wiedergegeben.
* `"FMedG §24"` (Justiz, VwGH, Verwaltungsgerichte): kein Treffer. `"FMedG §25"`: Justiz und VwGH kein Treffer,
  Verwaltungsgerichte nur die Entscheidung oben.
* § 18 in der Fassung von 1992 (`NOR12036065`): 30 Jahre, wie im Kopf angegeben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `pflichtAm` gibt für Beginn oder Stichtag vor dem 1. 7. 1992 `nichtModelliert`; Grenzbeispiel 30. 6./1. 7. 1992. |
| 2 | Kopf von `FMedG/Aufzeichnungen.lean`: Entscheidung bei §§ 15, 18 Abs 3 und 20 Abs 2 geführt, Abfragen zu §§ 18 und 21 genannt. |
| 3 | Neuer Satz `untersagung_gdw` (genau dann); der Befund stützt sich darauf. |
| 4 | Docstring von `meldefrist_2024` nennt die Bedingung. |
| 5 | § 8 Abs 2 bis 5 alt unter „Nicht modelliert“ in `FMedG/Uebergang.lean`, mit der Zeitgrenze von `Verfahren`. |
| 6 | Docstring von `ausnahmeAuskunft` und die Frage sagen, dass die Wertung das Wohl des Kindes umfasst. |
| 7 | Kopfsatz auf `rahmen` und `ahndung` beschränkt. |
| 8 | `altErfasst` ist eine `Wertung`; `rahmen` hat den Ausgang `offen`, mit Beispiel. |
