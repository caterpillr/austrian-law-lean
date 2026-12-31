# Review: Disziplinarfristen der Tierärzte- und Apothekerkammer (§§ 62, 65 TÄKG; §§ 40, 67 ApoKG)

Frische Prüfung: zuerst Gesetzestext (dazu §§ 61, 64, 72, 84 TÄKG; §§ 39, 41, 70, 82 ApoKG) und eigene Antworten, dann das Modell. Keine
RIS-Abfrage. Befunde 1 und 2 sind durch Auswertung der Funktionen bestätigt.

## Befunde

1. **Klasse 1**, `TAeKG.Disziplinar.verfolgbar`, `ApoKG.Disziplinar.verfolgbarApo`: Eine einzige Zahl von Hemmungstagen verlängert Z 1 und Z 2
   (ApoKG auch Z 3), obwohl die Fristen an verschiedenen Tagen beginnen und nur die in ihren Lauf fallende Zeit hemmt. Beispiel: Beendigung
   1. 1. 2021, Verfahren nach der StPO 1. 2. 2021 bis 1. 2. 2022 (365 Tage), Kenntnis erst 1. 1. 2023, erste Verfolgungshandlung 3. 6. 2024.
   Die Z 1 ist am 1. 1. 2024 abgelaufen; `verfolgbar` mit 365 gibt `ja`. Dazu setzt § 62 Abs 2 Z 2 TÄKG voraus, dass die Berechtigung „während
   des Laufes der Verjährungsfrist erlischt“; das steht nirgends. **Ändern:** Hemmungstage je Frist als eigene Eingabe (nur Tage im Lauf dieser
   Frist), die Voraussetzung in Docstring und Kopf nennen, das Beispiel als Satz.
2. **Klasse 1**, `Kammern.Disziplinarfristen.tilgungsEnde`: Gezählt werden Strafen, § 67 Abs 5 ApoKG und § 65 Abs 5 TÄKG verlängern um die Zahl der
   „Verurteilungen“. Nach § 41 Abs 2 ApoKG können Strafen „nebeneinander verhängt werden“: ein Erkenntnis mit Verweis (Rechtskraft 4. 5. 2020) und
   Geldstrafe (bezahlt 1. 6. 2020) endet am 1. 6. 2026, das Modell sagt 1. 6. 2027. Im TÄKG ist nach § 64 Abs 3 „nur eine Disziplinarstrafe zu
   verhängen“; der Satz in Annahme 4 (ein Erkenntnis mit zwei Strafen als zwei Einträge) trägt dort nicht. Die ausgewiesene Lesart widerspricht
   dem Wortlaut. **Ändern:** Eingabe als Liste von Verurteilungen, jede mit ihren Strafen; gemeinsame Tilgung bei mehr als einer Strafe,
   Zuschlag nach der Zahl der Verurteilungen. Beispiel „Verweis und Verbot“ anpassen.
3. **Klasse 2**, `frage_tierarztin_fuenf_jahre`: „4. März 2027“ liegt ein Jahr nach dem Grenztag (Ende 3. 3. 2026) und nach dem Stand. Im Satz ist
   wegen Kenntnis = Beendigung auch die Z 1 abgelaufen, „Schon diese Frist genügt“ wird also nicht gezeigt. „Hemmung … unterbrochen“ ist falsch.
   **Ändern:** 4. März 2026; Satz mit Kenntnis 1. 6. 2025, Verfolgungshandlung 1. 7. 2025, Einleitungsbeschluss und heute 4. 3. 2026; „gehemmt“.
4. **Klasse 3**, `frage_apothekerin_schlussteil`: Die Zehn-Jahres-Frist ab dem Erfolg endete am 1. 6. 2026. Am Stand ist die Verfolgung ohne
   Erkenntnis bis dahin (und ohne Hemmung oder strafrechtliche Frist) ausgeschlossen; „prüft diese Antwort nicht“ führt in die Irre.
   **Ändern:** diesen Satz aufnehmen. „Verfahren eingeleitet“ in beiden Fragen als „Einleitungsbeschluss gefasst“ fassen.
5. **Klasse 3**, `frage_apotheker_verbot_tilgung`, `frage_tierarzt_verweis_getilgt`: „Am 8. Mai 2035 … in jedem Fall getilgt“ gilt nicht bei einer
   weiteren Verurteilung (Abs 5); die Frage nennt keine Voraussetzung. Beim Verweis schließt „seither keine weitere Strafe“ eine frühere,
   ungetilgte nicht aus. **Ändern:** „keine andere noch nicht getilgte Strafe“ in beide Fragen; „die Tilgung erst am 8. Mai eintritt“.
6. **Klasse 3**, ApoKG „Nicht modelliert“ zu § 40 Abs 4: „Wiederholt sich das Vergehen“ ist zu eng; der Text erfasst jedes neuerliche
   Disziplinarvergehen (nur § 62 Abs 4 TÄKG verlangt ein gleichartiges). **Ändern:** so schreiben.
7. **Klasse 3**, `getilgtAm` (beide): Ist eine Geldstrafe weder bezahlt noch uneinbringlich, hat die Frist nicht begonnen; fest steht „nicht
   getilgt“, das Modell gibt `none`. **Ändern:** `some .nein`.
8. **Klasse 4**: (a) Kopf `Disziplinarfristen`, Annahme 2: „der Karfreitag ist offen“ trifft für `avg33` und `zpo126` nicht zu (Wortlaut, nie
   offen); Art 5 EuFrÜb als Gegenlesart fehlt. (b) „§ 41 Z 3“ muss „§ 41 Abs 1 Z 3 bis 5“ heißen. (c) Befundtitel „keine Tilgungsfrist für die
   Verfolgung“ ist unverständlich. (d) Die einzigen Sätze der Module sind Konstantenvergleiche; ein nicht-trivialer Satz fehlt (etwa: `verfolgbar`
   ist genau dann `ja`, wenn Z 1 und Z 2 `ja` sind). (e) Kein Beispiel für den ersten Tag nach der Z 2 (4. 3. 2026).

## Ohne Befund

Fristlängen und Tilgungsfristen, Schlussteil zum Erfolg, § 70 Abs 1 ApoKG mit § 84 Abs 1 Z 5 StPO, § 72 Abs 1 Z 1 TÄKG, Fassungsgrenzen.

## Prüfblatt, Stichprobe „ohne Wirkung“

- TÄKG §§ 66 bis 71: bestätigt.
- TÄKG §§ 73 bis 81: Ergebnis bestätigt, Begründung teils falsch: § 73 Abs 8 nennt die Verjährung nicht (nur Abs 2 Z 2).
- ApoKG §§ 42 bis 50: bestätigt (§ 44 Abs 3 nennt die Verjährung, ohne eigene Frist).

## Erledigung

| Befund | Ergebnis |
| --- | --- |
| 1 | Behoben: Hemmung je Frist (TÄKG `hemmung1`, `hemmung2`; ApoKG `Hemmung` für Z 1 bis 3), Voraussetzung des § 62 Abs 2 Z 2 im Kopf; Sätze `takg_hemmung_je_frist`, `apo_hemmung_je_frist`. |
| 2 | Behoben: Eingabe als Liste von Verurteilungen mit ihren Strafen, Zuschlag nach Zahl der Verurteilungen; `apo_ein_erkenntnis_zwei_strafen`. § 64 Abs 3 im TÄKG-Kopf genannt; zwei Strafen werden dort nicht abgewiesen. |
| 3 | Behoben: Einleitungsbeschluss 4. März 2026, Z 1 im Satz eingehalten, „gehemmt“. |
| 4 | Behoben: Ende der Z 3 am 1. Juni 2026 in Frage und Satz, „Einleitungsbeschluss gefasst“. |
| 5 | Behoben: „keine andere noch nicht getilgte Strafe“, „Tilgung erst am 8. Mai“. |
| 6 | Behoben (ApoKG; beim TÄKG zugleich „gleichartiges“ ausgeschrieben). |
| 7 | Behoben: Geldstrafe ohne Beginn ergibt `some .nein` (`Kammern.Disziplinarfristen.tilgungsStand`); fehlt einer anderen Strafe die Rechtskraft, `none`. |
| 8a | Behoben: Karfreitag bei `avg33` und `zpo126` nicht offen, Art 5 EuFrÜb als Gegenlesart genannt. |
| 8b | Behoben: § 41 Abs 1 Z 3 bis 5. |
| 8c | Behoben: Befundtitel neu. |
| 8d | Behoben: `takg_verfolgbar_gdw`, `apo_verfolgbar_gdw` mit Beispielen. |
| 8e | Behoben: Beispiel 4. März 2026. |
| Prüfblatt | § 73 Abs 8 aus der Begründung gestrichen. |
