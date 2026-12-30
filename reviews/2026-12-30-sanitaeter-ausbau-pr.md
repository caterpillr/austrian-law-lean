# Review vor dem PR: Sanitätergesetz, Ausbau

Zweite semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, mit Schwerpunkt auf den Änderungen nach dem ersten Review
(`reviews/2026-12-30-sanitaeter-ausbau.md`), vor allem in `SanG/Pflichten.lean`. Keine Rechtsauskunft.

## Geprüft

- `AustrianLawLean/SanG/Kompetenzen.lean`, `Pflichten.lean`, `Ruhen.lean`, `Umfang.lean`, `Zulassung.lean`, `AustrianLawLean/Fragen/Sanitaeter.lean`,
  die Kommentaränderungen in `SanG/Ausbildung.lean` und `SanG/Berufsberechtigung.lean`, `site/beitraege/befunde/SanG.md`.
- Gesetzestext der in den Modulen genannten Dokumentnummern. Nichts neu aus dem RIS abgerufen, nichts gebaut.
- Die Wortlaute der angeführten Entscheidungen (VwGH, LVwG) lagen nicht im Zwischenspeicher und sind hier **nicht** nachgeprüft.

## Schritt 1: eigene Antworten (vor dem Lesen des Modells)

| Frage | Eigene Antwort | Grenztage |
|---|---|---|
| 17. Geburtstag am 1. März 2027 | Ja, Nachweise liegen vor | 28. Februar 2027 nein |
| 150 Einsatzstunden | Nein | 159 nein, 160 ja |
| Defibrillation trotz verfügbarem Arzt | Nein | ohne Arzt ja |
| Venenzugang, Arzt anwesend ohne Anweisung | Nein | ohne Arzt nach Verständigung des Notarztes ja |
| 10 Stunden Fortbildung | Nein | 15 nein, 16 ja |
| Nachgeholt ohne Erfolgskontrolle | Nein | |
| Verdacht auf Kindesmisshandlung | Ja, wenn keine Ausnahme greift | Fassung seit 30. Oktober 2019 |
| Wille der erwachsenen Patientin, keine Gefahr | Nein | |

Alle acht Antworten stimmen mit dem Modell überein.

## Befunde

Klassen: 1 falsches Rechtsergebnis; 2 fehlende Voraussetzung oder Überzeichnung; 3 und 4 kleinere Unschärfen.

| Nr | Kl | Datei, Deklaration | Was ist falsch | Beispiel | Vorschlag |
|---|---|---|---|---|---|
| 1 | 1 | `SanG/Pflichten.lean`, `anzeigepflicht` | Steht fest, dass der Verdacht **nicht** in Ausübung der beruflichen Tätigkeit entstanden ist (§ 5a Abs 1), ist das Ergebnis `offen` (bei Angehörigen auch `darfUnterbleiben`) statt keiner Pflicht. Nur `begruendet = .nein` wird vorab ausgeschieden. | `{ beispielKind with inBeruflicherTaetigkeit := .nein }` ergibt `some .offen`, richtig `some .keinePflicht` | In der ersten Bedingung `\|\| l.inBeruflicherTaetigkeit = .nein` ergänzen; Beispiel dazu. |
| 2 | 1 | `SanG/Pflichten.lean`, `Offenlegung`, `offenlegungZulaessig` | Die Auskunftspflicht nach § 7 Abs 1 (gesetzliche Vertreter, benannte Personen) fehlt als Grund. Das Ergebnis ist ein sicheres `nein`, obwohl die Auskunft über die gesetzten Maßnahmen zu erteilen ist. Nach dem ersten Review kam nur Abs 2 dazu. | Auskunft an die gesetzliche Vertreterin, alle anderen Felder leer: `some .nein` (`beispielGeheim`) | Feld `auskunftNachAbs1 : Bool` (Auskunft über gesetzte Maßnahmen an eine Person nach § 7 Abs 1) in die `ofBool`-Disjunktion, Beispiel; Docstring „§ 6 und § 7“. Die Einsicht nach § 5 Abs 2 dort mitnennen oder unter „Nicht modelliert“ sagen, dass `nein` sie nicht erfasst. |
| 3 | 2 | `SanG/Pflichten.lean`, Felder von `Lage` | Keine Eingabe und kein Feld-Docstring nennt „durch eine gerichtlich strafbare Handlung“; bei Z 2 und 3 fehlt auch „misshandelt, gequält, vernachlässigt oder sexuell missbraucht“. Wer die Felder nach ihrem Docstring füllt, bekommt für einen Unfalltod oder für jedes Kind eine Pflicht. | `schwereFolge := true` („Tod …“) nach einem Unfall ohne Straftat: `pflicht` | Die drei Docstrings vervollständigen („Verdacht, dass durch eine gerichtlich strafbare Handlung …“). |
| 4 | 3 | `SanG/Kompetenzen.lean`, `besondereBefristet` | `offen` bis ein Jahr nach dem Ende auch dann, wenn von der ausgenommenen Zeit nur wenige Tage in die Frist fallen. | Abschluss 1. März 2021, Stichtag 1. Februar 2024: `offen`, die Verlängerung kann höchstens 21 Tage betragen | Obergrenze aus den überlappenden Tagen bilden, oder in den Lesarten „großzügig offen“ sagen (der Satz „länger als die ausgenommene Zeit“ erklärt nur das ganze Jahr). |
| 5 | 3 | `SanG/Kompetenzen.lean`, „Geltungsbeginn“ | `besondereBefristet` fehlt in der Liste der Funktionen ohne Geltungsprüfung; sie antwortet für Tage vor dem 1. Juli 2002. | `besondereBefristet ⟨2000,1,1⟩ ⟨2001,1,1⟩ = .ja` | In den Satz aufnehmen. |
| 6 | 4 | `SanG/Pflichten.lean`, `sang_aufbewahrung_grenze`; Befunde | Der Satz entfaltet nur die Definition, steht aber in Befunden und Modultabelle, ohne als solcher ausgewiesen zu sein. Im Befund fehlt „mindestens“. | | Docstring „ausgewiesen“; „mindestens zehn … sieben Jahre“. |
| 7 | 4 | `SanG/Umfang.lean`, `stundensummen` | Die ersten drei Gleichungen sind reine Zahlenrechnung ohne Bezug zu den Definitionen. | | Als ausgewiesen kennzeichnen. |
| 8 | 4 | `SanG/Umfang.lean`, `berufsmodul` | `alle = .offen` und `haelfte = .nein` ergibt `offen`; wer nicht einmal die Hälfte hat, hat nicht alles. | `berufsmodul true .offen .nein = .offen` | `haelfte = .nein && alle ≠ .ja` ergibt `ganz`. |
| 9 | 4 | `SanG/Zulassung.lean`, `## Befunde` | „umgekehrt nicht“ ist durch den genannten Satz nicht gezeigt. | | Halbsatz streichen oder Beispiel nennen (`zugang .arzneimittellehre ⟨true,false,false,0⟩ = true`). |

## Ohne Befund

`SanG/Ruhen.lean` und `SanG/Zulassung.lean` (außer Nr 9): Schwellen 100/101, 15/16, 31. März/1. April 2021, 159/160, 499/500 Stunden und der
17. Geburtstag entsprechen dem Text. Die Aufsichtsbedingung des § 23 Abs 1 ist im RIS ein Schlussteil zu allen Ziffern, wie das Modell sie liest.
Die Änderungen aus dem ersten Review zu den Ziffern des § 5a Abs 1, zu Abs 3 und zum Kostenträger sind stimmig. Die Fragen und
`gefahr_hebt_willen_auf` sagen nicht mehr, als bewiesen ist.

## Erledigung

| Nr. | Behandlung |
|---|---|
| 1 | Behoben: ohne Ausübung der beruflichen Tätigkeit `keinePflicht`, mit Beispiel. |
| 2 | Behoben: Feld `auskunftNachAbs1`, Beispiel; § 5 Abs 2 als nicht modelliert genannt. |
| 3 | Behoben (Feldbeschreibungen). |
| 4 | Beschrieben: als großzügig offen in den Lesarten; die ausgenommenen Tage werden nicht gerechnet. |
| 5 | Behoben. |
| 6 | Behoben (ausgewiesen, Mindestdauer, nicht mehr Schlüsselsatz). |
| 7 | Behoben. |
| 8 | Behoben: ohne die Hälfte der Inhalte das ganze Berufsmodul. |
| 9 | Behoben (gestrichen). |
