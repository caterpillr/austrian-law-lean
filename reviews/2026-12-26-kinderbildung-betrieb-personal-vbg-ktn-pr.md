# Review: Vorarlberger KBBG (Betrieb, Personal, Gruppen, Versorgung, Strafen)

Stand: 26. Dezember 2026. Frische semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst
Gesetzestext, Fragen und Signaturen, dann Definitionen und Sätze. Keine Rechtsauskunft.

Geprüft: `AustrianLawLean/VbgKBBG/{Betrieb,Personal,Gruppen,Versorgung,Strafen}.lean` und
`AustrianLawLean/Fragen/KinderbetreuungVorarlberg.lean` gegen die RIS-Texte (§§ 6, 9, 9a, 14 bis 19, 21 bis 25, 29, 32,
46, 47 samt früheren Fassungen; §§ 5, 13, 20, 28, 30, 34 bis 37 gelesen). `tools/zitate.py` über die fünf Module: OK.
Judikaturabfrage ‚Vbg KBBG‘ (LVwG) wiederholt: 0 Treffer. Die im Prüfblatt als folgenlos markierten §§ 13, 20, 28
(zusätzlich 35 und 36) enthalten keine Rechenregel.

## 1. Verdrehte Ungleichungen oder Rundungsrichtung

Keine.

## 2. Sachliche Widersprüche

### F1: `Strafen.uebertretung`, `Tat.leitung`: § 34 Abs 3 erst ab 11. September 2023

`.leitung` fasst § 14 Abs 4 und § 34 Abs 3 zusammen und setzt beide ab dem 11. September 2023 an. § 47 Abs 3 schiebt nur
§ 6 Abs 3, den zweiten und vierten Unterabschnitt (§§ 14 bis 19, 21 bis 23), §§ 24, 36 und 37 iVm 36 auf, nicht § 34.
Gegenbeispiel: `uebertretung ⟨2023, 3, 1⟩ .leitung = some false`, obwohl eine Spielgruppe ohne betraute Leitung damals
schon gegen § 46 Abs 1 lit b iVm § 34 Abs 3 verstieß.

Vorschlag: eigene `Tat` `.spielgruppenLeitung` (§ 34 Abs 3, auch iVm § 37) ab 1. Jänner 2023; Docstring und Lesart
„Vor dem Betreuungsjahr 2023/24“ anpassen.

### F2: `Personal.leitungZulaessig` und `anerkennungErloschen`: ein späterer Abschluss wirkt zurück

Liegt `abschluss` (bzw. `absolviert`) nach dem Fristende, kommt `nein` (bzw. „erloschen“ `ja`) auch für einen Tag
`heute` innerhalb der Frist.

* Übernahme 1. März 2024, Abschluss 2. März 2027, `heute` 1. Jänner 2025: `some .nein`. § 14 Abs 4 Satz 2 lässt die
  Leitung bis zum Ablauf der drei Jahre zu.
* Anerkennung 30. März 2026, Prüfung 2031, `heute` 1. Jänner 2027: `.ja` (erloschen). Die auflösende Bedingung nach
  § 18 Abs 4 Satz 3 kann erst nach vier Jahren eintreten.

Vorschlag: nur einen Abschluss mit `a ≤ heute` berücksichtigen (sonst wie `none` mit `heute` rechnen), dazu je ein Satz.

## 3. Überzogene Behauptungen, fehlende Teile

### F3: `Versorgung.aufnahmepflicht` übergeht die Ausnahme des § 24 Abs 4

§ 24 Abs 4 Satz 2: Der Rechtsträger kann mit Bescheid entscheiden, „dass eine Aufnahmepflicht abweichend von Abs. 3 nicht
besteht“. `aufnahmepflicht 2026 true true true = some true` gilt auch dann. „Nicht modelliert“ nennt Abs 4, aber Docstring
und Ergebnis sagen „muss aufnehmen“ ohne Vorbehalt.

Vorschlag: Eingabe `ausschlussbescheid : Bool` (dann `some false`), ein Satz dazu; in `frage_aufnahme` nachziehen.

### F4: § 18 Abs 5 fehlt und ist nicht als fehlend genannt

Die Eignungsprüfung muss „innerhalb von sechs Monaten nach der Entscheidung“ abgelegt werden können. `Personal`,
„Nicht modelliert“, nennt „§ 18 Abs 1 bis 3 und 6 bis 9“ und „nur die Fristen des Abs 4“; Abs 5 steht nirgends.

Vorschlag: modellieren (wie `entscheidungRechtzeitig`) oder unter „Nicht modelliert“ aufführen.

## 4. Kleinere Unschärfen

* **F5, `Personal.anerkennung_fristen`:** Docstring „der 30. Juni und 30. April 2026“; der Satz prüft den 30. **Juli**.
* **F6, `Personal.uebergangsFuehrung`:** `uebergangsFuehrung 2019 true true = true` (vor Inkrafttreten). Außerdem fällt
  bei `dreijaehrige = false` jede andere Gruppe (etwa überwiegend Zweijährige) unter lit b, die nur vier- und
  fünfjährige Kinder nennt. Vorschlag: `2023 ≤ jahr` verlangen und die Altersgruppe dreiwertig führen.
  `Versorgung.vorrang` hat ebenso kein Jahr, obwohl Abs 5 erst ab 2025/26 gilt.
* **F7, `Betrieb.einstellungRechtzeitig`:** `letzterBetriebstag` meint das Ende des Betreuungsjahres (immer ein Sonntag).
  Wer den letzten Öffnungstag eingibt (Freitag, 10. September 2027), bekommt `none`. Vorschlag: `einstellungZum` oder den
  Docstring deutlicher fassen.
* **F8, `Versorgung.sprachpruefungAuffordern`:** `regulaerSchulpflichtig` liest sich als „ist schulpflichtig“; lit b
  sagt „schulpflichtig werden“ (künftig). Mit `true` für ein Schulkind (geboren 2015) kommt `ja`. Vorschlag:
  `wirdRegulaerSchulpflichtig`, Docstring „noch nicht schulpflichtig“.
* **F9, `Betrieb.fiktion_beispiele`:** Die Randtage fehlen: 1. Mai 2026 (rechnerisches Ende, `nein`) und 4. Mai
  (verschobenes Ende, `offen`). Beide ergänzen.

## Ohne Befund

Fragen: Die Antworten decken sich mit dem Text. Fassungen des § 16 (7. September 2023, 10. August 2024, 18. August 2026),
§ 9 Abs 5 und § 9a (18. August 2026), § 15 Abs 1, Drei-Jahres-Grenze in § 9a, Altersstichtage in § 6 und § 25,
Anmeldefrist und Strafrahmen stimmen.

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | Eigene Tat `spielgruppenLeitung` (§ 34 Abs 3) ab 1. Jänner 2023; Satz. |
| F2 | `leitungZulaessig` und `anerkennungErloschen` rechnen einen Abschluss nach dem Stichtag nicht zurück. |
| F3 | `aufnahmepflicht` hat die Eingabe `ausschlussbescheid` (§ 24 Abs 4 Satz 2). |
| F4 | § 18 Abs 5 unter „Nicht modelliert“. |
| F5 | Docstring berichtigt (30. Juli). |
| F6 | `uebergangsFuehrung` vor 2023 `false`; `vorrang` vor dem Betreuungsjahr 2025/26 offen. |
| F7 | Parameter heißt `betriebsjahrEnde`, Docstring geschärft. |
| F8 | Parameter heißt `wirdRegulaerSchulpflichtig`. |
| F9 | Randtage im Satz ergänzt. |
