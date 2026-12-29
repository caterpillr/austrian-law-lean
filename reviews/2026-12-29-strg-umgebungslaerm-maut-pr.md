# Review: Straßenlärm (Vorarlberg, Kärnten) und Maut (Vorarlberg)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `VbgStrG/Umgebungslaerm.lean`, `VbgStrG/Maut.lean`,
`KtnStrG/Umgebungslaerm.lean`, `Fragen/StrassenLaermMaut.lean` (Vorarlberger Straßengesetz §§ 1 Abs 2, 30 Abs 2, 53 bis 57, 58a bis 58g,
62, 68; Kärntner Straßengesetz 2017 §§ 65 bis 69). Die Fragen wurden zuerst allein aus dem Normtext beantwortet.

## Klasse 1: falsches Ergebnis

### 1. Kärnten: Der Aufschub der 2023 fälligen Überprüfung bis 18. 7. 2024 fehlt

`KtnStrG/Umgebungslaerm.lean`, `ueberpruefungRechtzeitig` (Z. 188) und das Beispiel Z. 231.

* § 69 Abs 4 (seit 5. 11. 2020, `LKT40015079`) verweist für Überprüfung und Überarbeitung auf Art 8 Abs 5 der Richtlinie 2002/49/EG.
* § 73 Abs 3 Z 1 (`LKT40019958`) meint die Richtlinie zuletzt geändert durch die Delegierte Richtlinie (EU) 2021/1226.
* Art 8 Abs 5 hat seit der Verordnung (EU) 2019/1010 (CELEX `32019R1010`, Art 2 Z 2) einen zweiten Unterabsatz: „Die Überprüfungen und
  Überarbeitungen, die gemäß Unterabsatz 1 im Jahr 2023 stattfinden sollten, werden verschoben und finden spätestens bis zum 18. Juli 2024
  statt.“

Im Modul ist nur die Stammfassung der Richtlinie von 2002 gelesen (`32002L0049`); sie enthält den Unterabsatz nicht.

Gegenbeispiel: Plan vom 1. 6. 2018, erste Überprüfung am 5. 6. 2023 (ebenso Anfang 2024). Das Modell sagt `some .nein`, nach dem geltenden
Verweis ist sie bis 18. 7. 2024 rechtzeitig. Das Beispiel Z. 231 schreibt das falsche Ergebnis fest.

Vorschlag: Fällt `faellig` in das Jahr 2023, gilt als Ende der 18. 7. 2024. Für einen `anker` vor dem 5. 11. 2020 gilt 2023 ebenfalls der
neue Abs 4; wer die alte Zählweise weitergelten lassen will, muss dort mindestens `offen` liefern. Dazu Grenztage 18. und 19. 7. 2024, Zitat
und Fassung der Richtlinie im Kopf berichtigen.

## Klasse 3: überzogene Behauptung

### 2. Motorräder sind nach dem Wortlaut nicht sicher „keine Personenkraftwagen“

`VbgStrG/Maut.lean`, Kopf Z. 43 f. („Für andere leichte Fahrzeuge (etwa Motorräder) gibt es keine Höchstsätze im Text“), `klasse` (Z. 108),
Docstring von `maengel` (Z. 291).

§ 58a lit e definiert selbst: Personenkraftwagen ist jedes leichte Nutzfahrzeug (lit d: jedes Fahrzeug bis 3,5 t), „das für die Beförderung
von bis zu acht Fahrgästen (zusätzlich zum Lenker) bestimmt ist“. Ein Motorrad mit Sozius erfüllt das dem Wortlaut nach; dann gälten die
Höchstsätze des § 58c Abs 3 und bei einem Ausweis auch die Befreiung des § 58b Abs 7. `klasse 200 (.personen 1)` ergibt `.pkw`,
`klasse 200 .sonstiges` ergibt `.leichtSonstiges`; die Wahl trifft die Frage, ohne dass der Kopf sie als offen nennt. Vorschlag: als
Wortlautfrage mit beiden Lesarten führen und die Aussage „keine Höchstsätze“ nicht auf Motorräder beziehen.

## Klasse 4: Text und kleine Unschärfen

3. `KtnStrG/Umgebungslaerm.lean`, Kopf Z. 35 („`ueberpruefungRechtzeitig` unterscheidet“) und Docstring Z. 183 („Die Fassung richtet sich
   nach dem `anker`“): Die Funktion unterscheidet nichts; sie rechnet immer `anker` plus `5 · n` Jahre. Nur die Bedeutung des `anker` wechselt.
4. `KtnStrG/Umgebungslaerm.lean`, Z. 118: „Abs lit a Satz 2“ statt „§ 66 lit a Satz 2“.
5. `VbgStrG/Maut.lean`, `gewerblichHoeher` (Z. 298): Die leere Liste (kein gemeinsamer Zeitraum) ergibt `.ja`, ohne dass etwas verglichen
   wurde. Im Docstring nennen oder `.offen` liefern.
6. `VbgStrG/Umgebungslaerm.lean`, `umweltpruefung` (Z. 243): `uvpRahmen = .ja` mit `rahmenVorhaben = .nein` ist widersprüchlich (ein Rahmen
   für UVP-Vorhaben ist ein Rahmen für Vorhaben). Mit `geringfuegigOderKlein = .ja` und `erheblich = .ja` ergibt das still `.nein`.
   Vorschlag: in Abs 3 `uvpRahmen` mitlesen.
7. `VbgStrG/Umgebungslaerm.lean`, `ueberpruefungRechtzeitig`: § 55 Abs 6 sagt „im Jahr 2024“, Art 8 Abs 5 der Richtlinie „bis zum
   18. Juli 2024“. Das Modell folgt dem Landestext (ja bis 31. 12. 2024); der Unterschied gehört in den Abschnitt „Spannungen“.

## Ohne Befund

* Schwellen (drei und sechs Millionen, 3,5 t, acht Fahrgäste, 1 000 je km², 100 000, 100 Euro, Höchstsätze) sind richtig gerichtet.
* Termine nach §§ 53 bis 55, 68 und 69 Abs 1 und 2, Anhörung alt und neu samt Grenztagen, § 57 Abs 2 gegen Abs 3, § 58e, § 68, § 62.
* Die neun Fragen stimmen mit dem Normtext überein.
* Sätze gegen Docstrings: kein Widerspruch außer Punkt 4.
* Prüfblatt: Vbg § 59, § 67 und K-StrG § 72 nachgelesen, „ohne Wirkung“ trifft zu. Die Abfrage `K-StrG § 69` (VwGH, Rechtssätze) ergibt
  wieder 0 Treffer. Die Zeile zu § 73 („Art 8 Abs 5 unverändert“) ist falsch (Punkt 1), ebenso die Grenztagzeile „Ktn, Plan vom 1.6.2018:
  2.6.2023 nein“.


## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Bestätigt an der Verordnung (EU) 2019/1010, Art 2 (CELLAR `32019R1010`): Überprüfungen mit Fälligkeit 2023 sind bis 18. 7. 2024 rechtzeitig oder `offen`, danach nein; Beispiele für 18. und 19. 7. 2024; Kopf ergänzt. |
| 2 | Als Wortlautfrage mit beiden Lesarten im Kopf von `VbgStrG/Maut`. |
| 3, 4 | Berichtigt. |
| 5 | `gewerblichHoeher []` ist `offen`. |
| 6 | Ein Rahmen nach § 57 Abs 1 lit a zählt auch für Abs 3. |
| 7 | Unterschied im Kopf von `VbgStrG/Umgebungslaerm` festgehalten. |
