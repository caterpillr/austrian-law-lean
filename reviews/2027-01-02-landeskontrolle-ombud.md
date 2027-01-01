# Review: Landeskontrolle und Ombud (Stmk KontrollinitiativeG, Tir. LVAG, Bgld. LUAG)

## Umfang

`StmkKontrollG/Kontrollinitiative.lean`, `TirLVAG/Landesvolksanwalt.lean`, `BgldLUAG/Umweltanwaltschaft.lean`, `Fragen/LandeskontrolleOmbud.lean`, Prüfblatt. Unabhängiges Review; Build und Gate nicht ausgeführt.

## Vorgehen

1. Nur Gesetzestexte und Fragen gelesen, eigene Ergebnisse notiert (`/tmp/landeskontrolle-review-step1.txt`).
2. Danach Modelle und Vorfassungen gelesen und verglichen. Schwellen (20 bzw. 21), 30. 3., 13. 4., 2. 6. 2026, Amtszeit bis 14. 1. 2031, Geburt 1./2. 3. 1960 und die Abberufung stimmen überein.

`verwandt.py` nennt zu allen drei Gesetzen nichts („nothing found“); keine Verordnung ändert eine Antwort. L-VG und TLO Art 59 lagen nicht vor.

## Funde

| Nr | Datei, Deklaration | Kl. | Quelle | Vorschlag |
|---|---|---|---|---|
| 1 | Stmk, `AntragInhalt`, `entsprichtVoraussetzungen` („§§ 1 bis 4“) | 1 | § 3 Abs 2: „Zum Nachweis der Wahlberechtigung sind dem Antrag Wahlrechtsbestätigungen anzuschließen.“ Ein Antrag ohne sie gilt im Modell als entsprechend. | Pflichtfeld `wahlrechtsbestaetigungen`, Gegenbeispiel; § 3 Abs 2 nicht mehr als „ohne Rechnung“ führen. § 2 Abs 3 (an die Landesregierung) ebenso aufnehmen oder als Annahme nennen. |
| 2 | Fragen, `frage_lkom_bgld_bericht` | 2 | § 9 Abs 1: „Bericht über ihre Tätigkeit in diesen beiden Jahren“. Am 29. 10. 2027 ist 2027 nicht zu Ende; ein Bericht für 2026 und 2027 kann da nicht vorliegen. Die Frist 31. 10. 2028 stimmt. | Datum Freitag, 27. Oktober 2028. |
| 3 | Bgld, Beispiel zu `berichtRechtzeitig 2026`, Annahme zu `letztesJahr` | 2 | Vorfassung `LBG40002850`: „Der Bericht für die Jahre 2002 und 2003 ist im Jahr 2004 zu erstatten.“ Bei zweijährigem Takt endet jeder Zeitraum in einem ungeraden Jahr; „bis 2026“ gibt es nicht. Auch das Prüfblatt („ohne Wirkung“) irrt. | Beispiel mit 2027 oder 2025 (Frist 31. 10. 2026, Samstag); Takt als Lesart nennen. |
| 4 | Tirol, `amtNachAltersgrenze`, `vollendungMonatsanfang` | 2 | Annahme und Docstring: `offen`, wenn die Vollendung vor dem 25. 3. 2023 liegt. Geprüft wird der Monatserste: Geburt 28. 3. 1958 (Vollendung 27./28. 3. 2023, nach der Fassung) gibt `offen`. Das Monatsende 31. 3. 2023 folgt aus § 10 Abs 1 lit c. | Tag der Vollendung (früheste Lesart) gegen `altersregelSeit` prüfen; Grenzbeispiel. |
| 5 | Fragen `frage_lkom_tir_ermessen`, `pruefungPflicht` | 2 | Gefragt ist „Muss …?“. § 3 Abs 1: ohne Betroffenheit „steht es im Ermessen“; eine Pflicht besteht „jedenfalls“ nur bei öffentlichem Interesse. Der Text beantwortet die Frage: Er muss nicht, er kann. „Das ist offen“ ist falsch. | `.nein` für die Pflicht (Ermessensübung getrennt); `pruefung_nie_nein` und Befund ersetzen. |
| 6 | Tirol, Kopf „Vorfassungen“; Prüfblatt Tab. 2 | 2 | „ob der Text bis 21. November 2025 die Regel schon hatte, ist offen“: `LTI40040596` galt 1. 7. 2018 bis 23. 6. 2025 und enthält die Drei-Monats-Regel. Offen ist nur 24. 6. bis 21. 11. 2025 (`LTI40052507` zeigt Abs 1 und 2). | Zeiträume so angeben. |
| 7 | Stmk, `## Befunde`, zweiter Punkt | 2 | „Wer nur mit Formfehlern einbringt“. § 5 Abs 4 gilt nur für Anträge, „denen aus formalen Gründen nicht genügend Unterstützungserklärungen zugrunde liegen“ (nicht z. B. fehlende Begründung). | Satz auf den Wortlaut einschränken; `nachreichungRechtzeitig` die Voraussetzung im Docstring nennen. |
| 8 | Bgld, `parteistellungAnhaengig` | 2 | § 11 Abs 3 regelt nur, ob „§ 3 … sinngemäß auf anhängige Verfahren anzuwenden“ ist. `.ja` heißt nicht Parteistellung (Anlage 1 und erhebliche Auswirkungen fehlen). | Umbenennen, etwa `paragraph3AnhaengigAnwendbar`; Anhängigkeit am 1. 7. 2002 als Annahme. |
| 9 | Alle drei Köpfe, Prüfblatt Tab. 3: „(Vwgh, Lvwg, Vfgh, Justiz) … keinen Treffer“ | 2 | `/tmp/lk-ris.log` hat nur Vwgh, Lvwg, Vfgh; für Justiz fand ich zu diesen Begriffen kein Protokoll. Gesucht wurde nur in Rechtssätzen. | Justiz nachholen oder streichen; „in den Rechtssätzen“ ergänzen. |
| 10 | Tirol, `pruefungPflicht` | 3 | § 3 Abs 5: Beschwerden außerhalb der Zuständigkeit sind weiterzuleiten; das Modell sagt auch für sie `.ja`. „Öffentliches Interesse“ ist eine Wertung, hier `Bool`. | Eingabe oder Annahme „zuständig (§ 2 Abs 1)“; `Wertung`. |
| 11 | Tirol, `pruefungPflicht`, `empfehlungRechtzeitig` | 3 | Kein Stichtag: Vor dem 24. 6. 2025 war „jede Beschwerde unverzüglich zu prüfen“ (`LTI40040596`). Die Frist rechnet ab 2000, das Gesetz gilt seit 1. 7. 2014. | Stichtag (davor `offen` bzw. alte Regel) oder im Kopf nennen. |
| 12 | Tirol, `empfehlungRechtzeitig` | 3 | § 3 Abs 3 lit a: „möglichst rasch, längstens aber binnen drei Monaten“. `.ja` am letzten Tag prüft „möglichst rasch“ nicht. | Docstring und Frage: nur die Höchstfrist. |
| 13 | Bgld, `imAmtszeit`; Tirol, Nicht modelliert § 1 | 3 | Jahrestag als festes `false`, obwohl der Text schweigt (offene Lesart gehört als `offen` oder mit Satz zur Gegenlesart). Fünf Jahre (Bgld) modelliert, sechs Jahre (Tirol § 1 Abs 1) bei gleicher Lücke nicht. | Wertung am Jahrestag; Tirol gleich behandeln. |
| 14 | Prüfblatt, Tirol § 7 „keine Rechnung“ | 3 | § 7 Abs 3: „bis zum 1. Juli eines jeden Jahres“ ist eine feste Frist. | Modellieren oder Grund nennen. |
| 15 | Bgld, `berichtRechtzeitig`, `beruehrtFruehjahr2020` | 3 | Geprüft wird der ganze Berichtszeitraum statt der Frist; Berichte mit Fälligkeit 2021 oder 2022 werden ohne Grund `offen`. | Nur den Bereich um den Fälligkeitstag prüfen. |
| 16 | Stmk, Docstrings `entspricht_verlangt_schwelle`, `ohne_listen_kein_antrag` | 4 | „Ein Antrag, der die Schwelle erfüllt, braucht auch die Schwelle“ ist zirkulär; „kein „nein“ der Schwelle“, obwohl das Ergebnis `false` ist. | Neu fassen. |
| 17 | Fragen, `frage_lkom_tir_empfehlung`, `frage_lkom_stmk_doppelt` | 4 | „Ja, bis 2. Juni“ auf eine „Bis wann“-Frage. Der Satz zur Doppeleintragung beweist nur 19/20, nicht § 4 Abs 2. | „Ja,“ streichen, „spätestens“; „im Modell zählt die Eingabe Personen“. |

## Prüfblatt und Rechtsprechung

Nachgelesen: Tirol § 5 (jährlicher Bericht ohne Termin, stimmt), Tirol § 7 (Fund 14), Bgld § 6 (Bedingungen ohne Zahl oder Frist, vertretbar). Eine RIS-Abfrage durfte ich nicht wiederholen (Auftrag: keine RIS-Abfragen); ersatzweise die Protokolle gelesen (Fund 9).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Pflichtfelder `wahlrechtsbestaetigungen` und `adressiert` in `AntragInhalt`, Beispiel ohne Nachweis; § 2 Abs 3 und § 3 Abs 2 getaggt. |
| 2 | Beispiel und Frage auf den Berichtszeitraum 2026 und 2027, Frist 31. Oktober 2028, Einreichung 27. Oktober 2028. |
| 3 | Zweijahrestakt als Lesart im Kopf, in der Annahme und bei `berichtFristEnde`; Beispiele mit Frist 2028. |
| 4 | `amtNachAltersgrenze` prüft die früheste Vollendung gegen 25. März 2023 (Beispiel 28. März 1958). |
| 5 | `pruefungPflicht` liefert `nein` ohne Betroffenheit und öffentliches Interesse; Ermessen ist nicht gerechnet. Frage angepasst. |
| 6 | Vorfassungen mit Zeiträumen im Kopf (bis 23. Juni 2025, 24. Juni bis 21. November 2025) und Prüfblatt. |
| 7 | Befund auf Formfehler nach § 5 Abs 4 eingeschränkt; Voraussetzung im Docstring von `nachreichungsfrist`. |
| 8 | Umbenannt in `paragraph3AnhaengigAnwendbar`; Befund sagt, dass Parteistellung nicht geprüft wird. |
| 9 | Prüfblatt: Justiz-Abfragen durchsuchen nur die Rechtssätze; Ergebnisse nach Protokoll. |
| 10 | `pruefungPflicht` mit Zuständigkeit (§ 3 Abs 5); öffentliches Interesse als `Wertung`. |
| 11 | Stichtag 24. Juni 2025 für die Prüfpflicht; vor dem Stichtag gilt die Pflicht für jede zuständige Beschwerde. |
| 12 | Höchstfrist ausdrücklich; „möglichst rasch“ nicht gerechnet. Frage auf „spätestens“ umgestellt. |
| 13 | `amtszeitWertung` mit `offen` am Jahrestag; Tirol § 1 Abs 1 (Amtsdauer) nicht gerechnet, weil der Beginn fehlt. |
| 14 | § 7 Abs 3 als Nicht-modelliert mit Grund im Kopf und im Prüfblatt. |
| 15 | Spring-2020-Prüfung auf den Zeitraum vom 31. Dezember des Berichtsjahrs bis zum Fälligkeitstag begrenzt. |
| 16 | Docstrings von `entspricht_verlangt_schwelle` und `ohne_listen_kein_antrag` neu gefasst. |
| 17 | Frage und Antwort zur Empfehlung und zur Doppeleintragung umformuliert. |
