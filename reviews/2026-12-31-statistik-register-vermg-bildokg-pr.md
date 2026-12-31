# Review vor dem PR: VermG-Fristen (`VermG/Fristen`), BilDokG-Löschfristen (`BiDokG/Loeschfristen`), `Fragen/StatistikRegisterBund` (31. 12. 2026)

Unabhängig, gegen den Gesetzestext (Fassung 31. 12. 2026), § 31 VStG und die gespeicherte Trefferauswertung; ohne neuen RIS-Abruf.
Die Antworten wurden zuerst aus Text und Signaturen hergeleitet. Einig bei: Fallfrist 15. 3. 2026 bzw. 17. 3. 2026, zwei Jahre SV-Nummer,
60/20 Jahre, 42 Tage, Klemmtage am Monatsende. Abweichungen siehe Tabelle. Vier Gegeneingaben wurden mit Lean ausgewertet (Nr. 1, 5, 6).

| Nr | Kl | Datei, Deklaration | Satz des Gesetzes, Eingabe | Fund → Behebung |
|---|---|---|---|---|
| 1 | 2 | `VermG/Fristen`, `erkenntnisRechtzeitig`; `frage_straferkenntnis_fuenf_jahre` | § 51 Abs 3; § 31 Abs 2 Z 4 VStG: nicht eingerechnet wird „die Zeit eines Verfahrens vor dem Verwaltungsgerichtshof, vor dem Verfassungsgerichtshof oder vor dem Gerichtshof der Europäischen Union“. Tat 1. 7. 2024, Erkenntnis aufgehoben, ein Jahr beim VwGH, Ersatzerkenntnis 2. 7. 2029 | Modell und Frage sagen sicher `nein` („Nein“). Der Kopf sagt selbst, das Zusammenwirken mit § 31 VStG samt Hemmungen sei nicht geregelt bzw. nicht gerechnet; dann kann auch das „nein“ nicht feststehen. → Eingabe für Hemmungszeiten bzw. `hemmungMoeglich : Wertung` (nur `.nein` ergibt `nein`), oder die Annahme „keine nicht einzurechnende Zeit, Verhalten am Tag `beginn` abgeschlossen und Erfolg eingetreten (§ 31 Abs 1 Satz 2 VStG)“ in Docstring, Kopf, Beispiel und Frage nennen. |
| 2 | 2 | `VermG/Fristen`, Kopf „Erkenntnisfrist“ und „Nicht modelliert“ | § 51 Abs 3: „Die Verjährungsfrist beträgt drei Jahre“; § 31 Abs 1 VStG: ein Jahr | „Daneben gilt § 31 VStG (… binnen eines Jahres …)“ ist als feststehend behauptet. Naheliegend ist ebenso, dass die drei Jahre des VermG als Sonderregel die Jahresfrist des § 31 Abs 1 verdrängen (die fünf Jahre dann die drei des Abs 2). Beleg für eine der beiden Lesarten gibt es nicht. → Beide Lesarten nennen, „daneben gilt“ streichen. Das Ergebnis `offen` vor Ablauf bleibt richtig. |
| 3 | 2 | `BiDokG/Loeschfristen`, `studiumMerkmaleSpeicherende`, Kopf | § 10 Abs 11 letzter Satz: „§ 4 Abs. 7 erster Satz ist anzuwenden.“ | Der Satz fehlt in Zitat, Modell und „Nicht modelliert“, obwohl `p10/abs11` als modelliert markiert ist: SV-Nummern und Ersatzkennzeichen sind auch im Datenverbund der Universitäten und Hochschulen spätestens zwei Jahre nach dem Abgang zu löschen. Wer nach dem Modul fragt, findet für § 10 nur Speicherpflichten. → Zitat ergänzen; in den Docstrings von `loeschfristSvNummer` (`@key … p10/abs11`) den Verweis nennen; die Acht-Semester-Regel unter „Nicht modelliert“ führen. |
| 4 | 2 | `BiDokG/Loeschfristen`, „Rechtsprechung“, DSB 2025-0.710.441 | Entscheidung zu § 4 Abs 1 Z 3 mit § 5 Abs 3 und 4 und Art 17 Abs 3 lit b DSGVO | „Das betrifft die Löschfristen des § 4 Abs 7 unmittelbar“ geht über die Entscheidung hinaus (sie nennt Abs 7 nicht) und widerspricht dem Punkt davor. → Satz streichen; „ob das für die Fristen des Abs 7 gilt, ist offen“. „siehe Lesart unten“ → „oben“. |
| 5 | 3 | `festsetzungsantragRechtzeitig`, `fallfristRechtzeitig` | § 5 Abs 3: „binnen drei Monaten nach Zustellung“. Zustellung 1. 3. 2025, Antrag 1. 1. 2024; Maßnahme 15. 3. 2025, Begehren 1. 1. 2024 | Beide `ja`. → Liegt die Handlung vor Zustellung bzw. Maßnahme: `offen` oder `nein`, mit Grenzbeispiel. |
| 6 | 3 | `VermG/Fristen`, Kopf „COVID-19-Hemmung“; `bescheinigungRechtzeitig` | „Berührt ein Zeitraum einer Frist die Zeit vom 22. März bis 30. April 2020, gibt das Modul `offen`“. Erteilt 1. 10. 2018, Einlangen 4. 5. 2020 | Ergebnis `nein`: Die §-39-Funktionen prüfen das nicht. → Kopf auf die drei Funktionen mit Prüfung beschränken (mit Begründung für § 39) oder auch dort `offen`. |
| 7 | 3 | `naturstandErklaerungNoetig` | § 37 Abs 2: Bei Plänen nur mit durch neue Flureinteilung untergegangenen Grundstücken sind „die die Vermessung und die Kennzeichnung der Grenzen betreffenden Angaben nicht erforderlich“ | Die Ausnahme kann die Erklärung erfassen; sie ist weder Eingabe noch Annahme („nur Angaben entfallen“). → Annahme „kein Plan nach § 37 Abs 2“ in Docstring und Kopf. |
| 8 | 3 | `loeschfristSchulleitungZ2`, `loeschungUeberfaellig`, Kopf „Spätestens“ | § 4 Abs 7 Satz 2: „spätestens“ steht in Z 1, Z 2 sagt nur „60 Jahre“ | Der Kopf behauptet für beide einen spätesten Tag. Z 2 kann auch als Aufbewahrung bis dahin gelesen werden. → Als Lesart mit Gegenlesart nennen. |
| 9 | 3 | `fallfristRechtzeitig`, `festsetzungsantragRechtzeitig` | § 33 Abs 3 AVG (Postlauf), § 89 GOG | Nicht gesagt, welcher Tag bei Postaufgabe als `begehren` bzw. `einbringung` einzugeben ist; ein `nein` kann sonst falsch sein. → Annahme im Docstring und in `frage_schadloshaltung_zu_spaet`. |
| 10 | 4 | `VermG/Fristen`, Beispiel zur COVID-Hemmung | Beginn 1. 6. 2019, ein Jahr | Kommentar „Frist vom 1. Juni 2019 bis 1. Mai 2020“ ist falsch: Ende 1. 6. 2020; 1. 5. 2020 ist der Tag des Begehrens. → berichtigen. |
| 11 | 4 | `BiDokG/Loeschfristen`, Kopf und Docstrings | Funktionen mit `Option Datum` | „gibt `offen`“ (Fassung, 2000) stimmt nur für `loeschungUeberfaellig`, sonst `none`; dort heißt das Ergebnis `.offen`, nicht „`none` heißt“. Die Prüfung `< 2000` ist wirkungslos neben `< 1. 9. 2025`. „Eingabe, welches Datum gemeint ist“: es gibt keine, sondern zwei Funktionen; lit o (sonderpädagogischer Förderbedarf, nur Schüler) benennen. |
| 12 | 4 | `frage_personenbezug_statistik` | § 4 Abs 8: „nach der letzten Datenmeldung zu dieser Schülerin oder diesem Schüler“ | „Meine letzte Meldung an die Statistik Austria“: gemeldet wird von der Einrichtung. → „Die letzte Datenmeldung zu mir“. |
| 13 | 4 | beide Modulköpfe, „Rechtsprechung“ | — | Arbeitsinterne Angaben im Text → streichen, nur Datum, Datenbank und Suchwort nennen. |

Ohne Fund: die Wortlaute in „…“ (gegen den Volltext gelesen), 18 Monate und drei Monate samt Klemmtagen, § 29 Abs 1 Z 3, die Richtung aller Vergleiche.

## Erledigung

| Nr | Was getan wurde |
|---|---|
| 1 | Eingabe `nichtEingerechneteZeit` in `erkenntnisRechtzeitig`; nur `.nein` ergibt `nein`. Kopf, Docstring, Beispiele, Frage nachgezogen |
| 2 | „Daneben gilt § 31 VStG“ durch beide Lesarten ersetzt |
| 3 | Letzter Satz des § 10 Abs 11 zitiert, `@key` und Docstring bei `loeschfristSvNummer`. Die Acht-Semester-Regel stand schon unter „Nicht modelliert“ |
| 4 | Satz zur DSB-Entscheidung ersetzt (offen); Verweis „oben“ |
| 5 | Handlung vor Zustellung oder Maßnahme ist `offen`, mit Beispielen |
| 6 | §-39-Funktionen: ein `nein` mit Berührung des Frühjahrs 2020 ist `offen` |
| 7 | Annahme „kein Plan nach § 37 Abs 2“ in Kopf und Docstring |
| 8, 9 | Lesart zu „spätestens“ und Annahme zum maßgeblichen Tag ergänzt |
| 10–13 | Kommentar, `none`/`.offen`, wirkungslose Prüfung, Frage, interne Hinweise berichtigt. Dazu § 57 Abs 12 (§ 37 Abs 1 Z 2 seit 1. November 2016) im Kopf |
