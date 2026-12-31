# Review: Kinder- und Jugendhilfe-Verordnungen Burgenland (20001232) und Tirol (20000867)

**Gelesen:** beide Verordnungstexte ganz (vor dem Modell), `BgldKJHEV/Einrichtungen.lean`, `TirKJHEV/Voraussetzungen.lean`, `Fragen/KjhVerordnungen.lean`, Prüfblatt. Nichts gebaut, kein RIS. B = Einrichtungen, T = Voraussetzungen, F = Fragen; Zahlen = Zeilen.

## Befunde

Klasse 1 (falsche Antwort, nach der jemand handeln könnte)

1. F:80–88 `frage_tir_einstellung`. Gesetz (§ 12 Abs 2): „Während dieser Frist ist die Einrichtung weiter zu betreiben“. Die Frage „Muss sie bis dahin (31. 7.) weiterbetrieben werden?“ wird mit „Nein“ beantwortet; richtig ist Ja (ohne Zustimmung zu früherem Ende). Vorschlag: Antwort umkehren; in T:119 `weiterbetriebPflicht` sagen, dass `nein` nur heißt: das geplante Ende braucht keine Zustimmung.
2. T:99 `ausbildungsEinsatz`. Gesetz (§ 6 Abs 5): Haupt- und Nachtdienste nur mit zwei Dritteln der Ausbildung; Nachtdienst zusätzlich mit Rufbereitschaft; „mehr als drei dieser Personen“ (mit zwei Dritteln) nur für Nachtdienste mit eigenem Team. Modell: sechs Personen ohne zwei Drittel, `nurNachtdienstMitTeam = true`, ergibt `.ja`; eine Dienstart fehlt als Eingabe. Auch F:72 nennt die Zwei-Drittel-Bedingung nicht. Vorschlag: Eingaben Dienstart, Zwei-Drittel, Rufbereitschaft.
3. B:153 `krisenMindestVZAE` = 10. Gesetz (§ 13 Abs 6): „In allen Wohnformen“ Leitung mindestens 0,5 VZÄ zusätzlich; Abs 7: 0,5 VZÄ Biografie- und Elternarbeit. Modell nennt 10 als Mindest-VZÄ des Krisenzentrums (`zusatzVZAE` gäbe 1, wird nicht addiert). Vorschlag: addieren oder als bloßen Abs-4-Wert benennen.
4. B:158/183 `hoechstGruppe`, `gruppe`. Gesetz (§ 15 Abs 2): in Eltern-Kind-Einrichtungen „maximal fünf Familien“. Modell: `.elternKind` ergibt `nichtGeregelt`, Docstring B:170 „der Text nennt für diesen Fall keine Höchstzahl“; Abs 2 steht auch nicht unter „Nicht modelliert“. Vorschlag: Familienzahl modellieren.

Klasse 2 (Grenze, Ausnahme, Frist fehlt oder falsch)

5. B:139/183 `gesamtVZAEStationaer`, `gruppe`. § 22 gibt bestehenden Einrichtungen für §§ 13 und 15 ein Jahr. Modell: 13er-Gruppe am 1. 8. 2024 `unzulaessig`, ohne Eingabe „Bestand“. B:215 `bestandMussErfuellen` sagt auch für 2020 „muss nicht“, obwohl die alte Fassung nicht gelesen ist. Der Verlust der Bewilligung bei verfehlter § 11-Frist (1. 10. 2023) fehlt (§ 22 Satz 2).
6. B:221/226 `nachweisFristEnde`, `hauptverantwortlichAb` (ebenso Kopf B:24–29). § 21 Abs 2 nennt nur § 10 Abs 1 und § 14 Abs 4 und 7 als neu; § 10 Abs 3, 6 und § 14 Abs 6 gelten seit 1. 10. 2019. Modell: `none` vor dem 19. 7. 2024 mit falscher Begründung. Vorschlag: erst gegen LBG40021365/…369 prüfen.
7. B:225 `hauptverantwortlichAb`. Dienstbeginn 31. 1. 2027 ergibt „ab 28. 2.“, derselbe Tag, den `plusMonate` sonst als Fristende führt (B:337); Docstring: „Ab dem Tag, der auf das Ende folgt“. Die Zählweise (1. 3. → 1. 4.) ist nicht als Lesart genannt. Personen nach § 11 Abs 5 Z 2 dürfen nie hauptverantwortlich Dienst versehen; die Funktion nennt auch ihnen ein Datum.
8. B:135 `zusatzVZAE`. „zusätzlich“ steht nur in Abs 6 (Leitung), nicht in Abs 7 (Biografie/Eltern). Dass das halbe VZÄ aus Abs 7 auf die Zahl des Abs 1 kommt, ist eine nicht ausgewiesene Lesart; davon hängt „7 6/7“ in F:32 ab (das „Nein“ bleibt).
9. B:105 `vollzeitStunden` und B:52. § 2 Z 13 (zweites VZÄ) verweist auf den SWÖ-KV, nicht auf 38 Stunden; nur die zweite Z 12 nennt 38. Zwei widersprüchliche Definitionen: als Spannung bzw. Fehlerseite führen.
10. B:31, T:25 (COVID) und T:21–31 (Geltung). `meldefristEnde` ist nicht begrenzt und rechnet März/April 2020; `aufstellungFrist 2019` = 31. 3. 2020. T:82/85/105 (§ 6) haben keinen Stichtag, obwohl der Kopf für § 6 vor dem 8. 12. 2023 `offen` verspricht.
11. B:45–48, B:220–245, T:82. Kopf: „die Antwort ist dort `offen`“; alle Funktionen liefern ein festes Datum (z. B. 28. 2. 2027 ist ein Sonntag). Fristen mit `plusMonate`/`plusTage` statt `Grundlagen/Fristende.lean`; Prüfblatt Abschnitt 2 behauptet ebenfalls `offen`.
12. B:240 `leitungsausbildungAbschlussFrist`. „innerhalb weiterer zwei Jahre“ kann ab dem tatsächlichen Beginn oder ab Ende des ersten Jahres zählen; fest 36 Monate, nicht als Lesart genannt.
13. B:268/269 (§ 20 Abs 2), T:77 (§ 3 Abs 3). „bis zum vollendeten … Lebensjahr“ am Geburtstag: `Grundlagen/Lebensalter.lean` führt das als offen (VwGH 84/03/0354 gegen 95/08/0240). Bgld: nicht unter „Lesarten“; Tirol: Gegenlesart fehlt, `Bool` statt `offen`. § 903 ABGB (Rechtserwerb) trägt das nicht allein.
14. T:72 `platzzahlZulaessig`, F:55. § 4 Abs 4 gilt „Für soziale Dienste mit stationären Angeboten“. Ohne Eingabe sagt das Modell auch für stationäre Angebote nach § 41 TKJHG (Eltern-Kind-Wohnen) `false`; die Frage lässt „soziale Dienste“ weg. T:77 `gruenflaecheNoetig` fragt nicht nach stationär/teilstationär.
15. T:94 `ausbildungsEinsatz`. „und die ordnungsgemäße Besorgung der Aufgaben … gewährleistet ist“ fehlt; `absatz2` deckt nur Abs 2.
16. T:119 `weiterbetriebPflicht`. „sechs Monate vorher“ ist rückwärts zu rechnen; Anzeige 29. bis 31. 8. 2026 gilt für ein Ende am 28. 2. 2027 als rechtzeitig. AGENTS: Rückwärtsfrist am Monatsende als offene Lesart führen.
17. B:59–76 „Nicht modelliert“: „ohne Zahl“ ist falsch für § 7 Abs 2 (drei Jahre) und § 8 (jährlich, 14. Lebensjahr). Ganz ungenannt: § 2 Z 7 (16 Jahre, drei Jahre Erfahrung), § 10 Abs 4 (alle zwei Jahre; Prüfblatt behauptet, es stehe dort), § 11 Abs 4 (fünf Jahre), Abs 5 Z 2 (zwei Drittel, zwei Jahre), Abs 6 Z 1 (drei Jahre), Z 3 (höchstens 1 VZÄ).
18. T:50–55 „Pflichten ohne Zahl“: § 6 Abs 2 (Strafregisterbescheinigung höchstens drei Monate alt, alle drei Jahre) und § 10 Abs 2 lit g (drei Monate) haben Zahlen. Prüfblatt „no effect“ für diese falsch.

Klasse 3 (Text behauptet mehr als der Satz zeigt)

19. F:90–92. „Muss sie diese … abschließen? Ja.“: § 6 Abs 4 macht den Abschluss zur Bedingung, als fachlich qualifiziert zu gelten (nur lit a bis g), nicht zur Pflicht. Der Satz zeigt nur ein Datum.
20. T:16, B:17. „keine Rechtssätze zu dieser Verordnung im RIS“ (T) folgt nicht aus einer Titelsuche; nach §§, Kurztiteln, KJHG/TKJHG wurde nicht gesucht. Köpfe datieren die Suche auf den 31. 12., Prüfblatt auf den Nachtabruf 30. 12. Ich konnte die Suche nicht wiederholen.
21. F:57 „Mit 14 Plätzen ist sie zulässig“: geprüft ist nur die Platzzahl.

Klasse 4

22. B:75 „§ 13 Abs 9“ muss § 11 Abs 9 heißen; B:69 nennt § 13 Abs 10 (Dienstübergabe) als Bescheid-Fall. T:56 und T:103: Nachtdienstteam ist § 6 Abs 5 vierter Satz. T:155 „Vorjahr 2027 (Berichtsjahr 2026)“: Vorjahr ist 2026. B:212 Datum von Hand statt `plusMonate`.

## Geprüft ohne Befund

Schlüssel 1,75/1,25/0,75 samt Lesart und Untergrenze 5,5; Gruppengrößen Abs 1 und Abs 4; Quoten 50/75 %; Fristdauern §§ 10, 11 Abs 3, 12 Abs 1, 18; § 19 Abs 5, 7; Doppel-/Dreifachbesetzung; Tirol 14, 18 Monate, 100 Stunden, höchstens drei und 20 %, 31. 3./30. 9.; Fassungsdaten stimmen mit dem Index.

## Offen

Alte Fassungen (§§ 10, 14 Bgld; § 6 Tirol) und Rechtsprechung nicht nachgelesen. § 11 Abs 6 Z 2 verweist auf „Abs. 3“ (gemeint wohl Abs 4): Fehlerverdacht, Fassungsgeschichte prüfen. `stand/`-Einträge und `-- Modultabelle:` sah ich für beide Module nicht.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 Einstellung (Fragen) | Frage auf Einstellung am 30. Juli umgestellt; Ja (Pflicht bis zum Ende der Frist); Theorem geändert. |
| 2 Tirol Personen in Ausbildung | `ausbildungsEinsatz` mit Dienstart, zwei Dritteln, Rufbereitschaft, Nachtdienstteam; Frage angepasst. |
| 3 Krisenzentrum Mindest-VZÄ | `krisenMindestVZAE` addiert Leitung und Biografiearbeit (Ergebnis 11). |
| 4 Eltern-Kind-Familien | neue Funktion `familienGruppe` (§ 15 Abs 2, fünf Familien, ohne Zustimmung). |
| 5 Bestand § 22 | Lesart im Kopf: Bestandsfrist nicht als Eingabe; offen. |
| 6 Frühere Fassung §§ 10 Abs 3, 6, 14 Abs 6 | Guard auf 1. 10. 2019 (`fassung2019Ab`); Begründung im Kopf korrigiert. |
| 7 Einschulung am Monatsende | Lesart im Kopf und Docstring; Person nach § 11 Abs 5 Z 2 offen (nicht modelliert). |
| 8 Zusatz-VZÄ Abs 7 | Lesart im Kopf. |
| 9 Zwei VZÄ-Definitionen | `vollzeitStunden` entfernt; Spannung im Kopf. |
| 10 COVID, Stichtage | `fruehjahr2020Beruehrt` in den Fristen; Tirol-Funktionen mit Stichtag (§ 6 ab 2023, Fassung ab 2021). |
| 11 Kalendertag statt Fristende | im Kopf und im Prüfblatt offen gelassen (keine Verschiebung gerechnet). |
| 12 Leitungsausbildung 36 Monate | Lesart im Kopf. |
| 13 Lebensalter am Geburtstag | `altersgrenzePflicht` (Bgld) und Tirol § 3 Abs 3: `offen` am Geburtstag. |
| 14 Platzzahl stationär | `platzzahlZulaessig` mit Angebotsart; Grünfläche mit Angebotsart. |
| 15 Ordnungsgemäße Besorgung | in `absatz2` als Eingabe ausgewiesen. |
| 16 Rückwärtsfrist | Lesart im Kopf; Monatsende offen (PR-Text). |
| 17 Nicht modelliert (Bgld) | Liste neu gefasst, Zahlen genannt. |
| 18 Nicht modelliert (Tirol) | § 6 Abs 2 und § 10 Abs 2 lit g genannt. |
| 19 Frage Zusatzqualifikation | Antwort: Ja, sonst keine fachliche Qualifikation. |
| 20 Titelsuche | im Kopf und Prüfblatt als Titelsuche bezeichnet; Rechtsprechung offen. |
| 21 Frage Platzzahl | Antwort mit „stationär“. |
| 22 Klasse 4 | Verweise bereinigt (§ 11 Abs 9); Berichtsjahr korrigiert; Datumsrechnung mit `plusMonate`. |
