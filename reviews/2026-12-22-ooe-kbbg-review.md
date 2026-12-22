# Review PR #1263: Oö. KBBG (zweiter Leser)

Geprüft: Diff `main...HEAD` gegen den RIS-Text (Stand 22. Dezember 2026). Nichts gebaut, keine Mutation, kein Gate, nichts geändert.

**Ergebnis:** Keine falsche Zahl und keine verdrehte Ungleichung gefunden. K1: 0, K2: 1, K3: 2, K4: 7.

## Befunde

### 1. K2: Die Gegenlesart zum 1. September gilt nur für den Kindergarten, nicht für die Schule, und weicht von der Praxis des Repos ab
`AustrianLawLean/OoeKBBG/Kindergartenpflicht.lean:58-66, 182-188, 316-317`

Normtext § 2 Abs 1 SchPflG: „Die allgemeine Schulpflicht beginnt mit dem auf die Vollendung des sechsten Lebensjahres folgenden 1. September.“

* Der Befund sagt, nach der Gegenlesart läge das einzige Pflichtjahr in dem Arbeitsjahr, „in dem nach `SchPflG/` schon die Schulpflicht beginnt“ (ebenso das Beispiel Z. 317). Das mischt zwei Zählweisen: `schulbeginnJahr` rechnet fest mit der Ablaufregel. Zählt man auch für § 2 SchPflG erst mit dem Geburtstag, ist das sechste Jahr des am 1. September 2021 geborenen Kindes am 1. September 2027 vollendet, und der „folgende“ 1. September wäre nach derselben Überlegung 2028. Der scheinbare Systembruch folgt nicht aus der Gegenlesart, sondern aus der Mischung.
* `Grundlagen/Lebensalter.lean` sagt in den Befunden ohne Vorbehalt, wer am 1. September geboren ist, erfülle ‚bis zum 31. August vollendet‘. `SchPflG/Schulpflicht.lean` entscheidet so, `NOeKGG/Anschluss.lean` entscheidet so für den wortgleichen Art 5 Abs 1 der 15a-Vereinbarung und kennzeichnet es als Annahme. Der PR antwortet für dasselbe Kind „offen“. Das Modul nennt diese Abweichung nicht.
* `site/befunde.md` (neuer Eintrag) sagt Laien, das Gesetz sage den Beginn nicht. Das ist als Vorwurf nur mit dem Hinweis haltbar, dass die neuere Rechtsprechung zum Alter (95/08/0240) für „ja“ spricht.

Vorschlag: „offen“ kann bleiben (95/08/0240 nennt 2601/1977 selbst als abweichend). Dann den Schulbeginn-Satz streichen oder dazusagen, dass er die Ablaufregel für die Schule beibehält; die Abweichung von Lebensalter, SchPflG und NÖ im Kopf nennen; im Befund der Webseite sagen, wofür die neuere Rechtsprechung spricht.

### 2. K3: Unmögliche Eingaben liefern „kein Elternbeitrag“
`AustrianLawLean/OoeKBBG/Betrieb.lean:267-275`

Normtext § 3a Abs 1 Satz 3: „Kinder, die die Schule vorzeitig besuchen, sind von der Kindergartenpflicht ausgenommen.“

`beitragsart .sonstig .kindergarten false 840 true` (Schulkind, „verpflichtend“) und `beitragsart .sonstig .hort false 840 true` ergeben `keinElternbeitragWegenPflicht`. Der Docstring sagt nur, dass nicht geprüft wird. CONTRIBUTING „Inhalt“ verlangt, unmögliche Eingaben abzufangen. Vorschlag: den ersten Zweig an `vorSchuleintritt = true` und `e ≠ .hort` binden oder einen Ausgang für widersprüchliche Eingaben.

### 3. K3: Die Tabelle des § 7 Abs 1 ist nicht wertweise abgesichert
`AustrianLawLean/OoeKBBG/Gruppen.lean:137-165`

Nach Lesen (nicht mutiert) blieben etwa diese Änderungen unbemerkt: `hoechstTabelle .integrationKrabbelstube` 8 → 9, `.heilpaedagogisch` 12 → 13, `mindest .hort` 10 → 9. Kein Satz hält die 24 Zahlen fest; `aufteilung_unter_mindest_formen` ändert sich dabei nicht. Alle Werte stimmen derzeit mit dem Text. Vorschlag: ein Satz `Form.alle.map (fun f => (f.mindest, f.hoechstTabelle)) = [(6,10), (10,21), (10,23), (11,18), (11,21), (12,20), (6,8), (10,20), (10,15), (5,12), (5,8), (6,8)]` und je ein Wert für `ueberschreitung`.

### 4. K4: Funktionen ohne Datum sagen nicht, ab wann sie gelten
`Betrieb.lean:105, 267`; `Kindergartenpflicht.lean:236`

Bis 31. August 2024 lautete § 3 Abs 3a: „… ist ab dem vollendeten 30. Lebensmonat bis zum Schuleintritt für die Eltern bis 13.00 Uhr beitragsfrei“, und nur mit Hauptwohnsitz in Oberösterreich. `beitragsart` gäbe für ein 18 Monate altes Krabbelstubenkind im Jahr 2023 `beitragsfrei`. Die 47 Wochen gelten erst ab 1. September 2023 (davor vier Wochen Hauptferien mit Abweichungsmöglichkeit). `lage` antwortet für jedes Jahr, auch vor 2019. Die Dateiköpfe nennen „seit“, die Docstrings nicht. Vorschlag: „ab 1. September 2024“ bzw. „ab 1. September 2023“ in Docstring und Kopf (Annahme).

### 5. K4: 84/03/0354 (X02) ist gekürzt zitiert und falsch eingeordnet
`Kindergartenpflicht.lean:78-79`

Voller Satz: »Ein Lebensjahr wird am Geburtstag vollendet, sodaß der an die Vollendung des Geburtsjahres anknüpfende Rechtsverlust erst mit Ende dieses Tages (24 Uhr) eintritt«. X02 ist ein Stammrechtssatz aus 2601/77 (zu § 5 FamLAG) und betrifft einen Rechtsverlust; zur Strafmündigkeit ist X01 ergangen. Vorschlag: so zuordnen und den Halbsatz mitzitieren. Dass die Rechtsprechung auseinandergeht, trägt trotzdem.

### 6. K4: Die Lücken der Ausschnitte stehen nicht in den Modulen
`Gruppen.lean:81-90`, `Betrieb.lean:82-89`, Fragen, Fall

Aufnahme, Bewilligung, Aufsicht und Finanzierung nennt nur der PR-Text als nicht modelliert; Strafen nur `Kindergartenpflicht.lean`. Vorschlag: je ein Punkt unter „Nicht modelliert“, im Fragen-Kopf ein Satz.

### 7. K4: „7 von 12“ setzt zwei Gruppen derselben Organisationsform voraus
`Gruppen.lean:60-64, 413-426`, `site/befunde.md`

§ 7 Abs 4: „… sind die Kinder auf mehrere Gruppen aufzuteilen, soweit nicht Abs. 5 bis 7 anzuwenden sind.“ Die Form der neuen Gruppen schreibt er nicht vor (etwa bei Integrations- oder alterserweiterten Gruppen). Vorschlag: „in zwei Gruppen derselben Form“.

### 8. K4: Doppelte Bausteine und ein nicht eindeutiger Satzname
* `groessteGruppe` (`Gruppen.lean:380`) ist dieselbe Formel wie `gruppenzahl` (Z. 369).
* `ersterPflichtjahr` (`Kindergartenpflicht.lean:117`) wiederholt `NOeKGG.Anschluss.vereinbarungErsterJahr`; `vollendetBisAblauf_31_8` überschneidet sich mit `Datum.bis_31_august`.
* `le_trans'` (`Gruppen.lean:177`) gibt es als Satznamen schon mehrfach (u. a. `AlVG`, `IntG`, `BRPG`); CONTRIBUTING verlangt projektweit eindeutige Satznamen. Vorschlag: den vorhandenen Satz verwenden oder umbenennen.

### 9. K4: „Der erste 31. August nach der Vollendung“ rechnet den Tag der Vollendung mit
`Kindergartenpflicht.lean:80-81, 150-153, 188`

Normtext § 3a Abs 1 Satz 2: „Die Kindergartenpflicht dauert bis zum 31. August nach Vollendung des sechsten Lebensjahres.“ In der Gegenlesart endet die Pflicht eines am 31. August Geborenen an seinem sechsten Geburtstag selbst. Vorschlag: „am oder nach dem Tag der Vollendung“ (Lesart).

### 10. K4: Fragen ohne Stand, ein Begriff für Eltern unerklärt
`Fragen/OoeKinderbetreuung.lean`: Der Kopf nennt Vorbehalt, aber kein Datum. „weder freien noch betrieblichen Kindergartens“ braucht einen Halbsatz Erklärung; die Urlaubsfrage („Deckt das Beispiel …“) ist schwer lesbar.

## Antworten zu den Fragen

**1. §§ 3a bis 3c.** Stichtag, Ende, vorzeitiger Schulbesuch, Mindestanwesenheit (fünf Werktage, 20 Stunden), fünf Wochen Urlaub, 15. Juli, 31. März, 15. Oktober und die Abmeldungsgründe (Z 1 oder Z 2 mit beiden Bedingungen) stimmen. Eine eigene Befreiung kennt § 3a nicht; außer dem vorzeitigen Schulbesuch gibt es die Abmeldung nach § 3b. Wochentage nachgerechnet (15. Juli 2028 ist ein Samstag). Die zwei Lesarten sind am Text vertretbar, aber das Repo rechnet sonst mit Vollendung mit Ablauf des Vortags: siehe Befund 1.

**2. § 7.** Alle zwölf Paare stimmen. Übergang: 23 bis 31. August 2025, 22 bis 31. August 2028, danach 21 (Z 2 und Z 5), ebenso die Teilung in Z 3 des Abs 5. Teilungen 2/10, 2/18, 5/21, 5/23, 2/12 stimmen. Überschreitung um zwei, um eins in Integrationsgruppen und alterserweiterten Gruppen mit Kindern unter drei, mit Zustimmung; darüber Abs 7; Unterschreitung Abs 8: stimmt. ‚7 von 12‘ nachgerechnet: Z 1, 4, 6, 7, 9, 11, 12; trägt unter der genannten Annahme (Befund 7).

**3. §§ 3, 8, 9, 11, 27.** 47 Wochen, 30/25/20 Stunden, Zeitfenster, Randzeiten (mehr als drei bzw. fünf, eine Stunde), Assistenz ab dem sechsten Kind, zweite Fachkraft ab zwei Kindern außerhalb des Kindergartenalters, 13:00 Uhr, freie und betriebliche Einrichtungen, § 27 Abs 1a: stimmt. Ausnahme: Befund 2.

**4. Übergangsrecht.**

| Ereignis | Stichtag | Richtung | letzter Tag davor | erster Tag danach |
|---|---|---|---|---|
| Art XII Abs 1 Z 3 LGBl 47/2019: Bildungsdirektion, § 3b | 1. 9. 2019 | neu ab | 31. 8. 2019 | 1. 9. 2019 |
| Art III Abs 3 LGBl 56/2023: u. a. 47 Wochen (§ 8), § 9 | 1. 9. 2023 | neu ab | 31. 8. 2023 | 1. 9. 2023 |
| Art II Abs 1 LGBl 45/2024: u. a. Teilung (§ 7 Abs 5) | Ablauf des Kundmachungstags (Fassung ab 24. 5. 2024) | neu ab | 23. 5. 2024 | 24. 5. 2024 |
| Art II Abs 2 LGBl 45/2024: u. a. Beitragsfreiheit neu | 1. 9. 2024 | neu ab | 31. 8. 2024 | 1. 9. 2024 |
| Art III Abs 5 LGBl 56/2023: Höchstzahl 23 | bis 31. 8. 2025 | 23 → 22 | 31. 8. 2025: 23 | 1. 9. 2025: 22 |
| dieselbe: Höchstzahl 22 | bis 31. 8. 2028 | 22 → 21 | 31. 8. 2028: 22 | 1. 9. 2028: 21 |
| Art II Abs 4 LGBl 45/2024: gleichzeitig bei Teilung Z 3 | 31. 8. 2025 / 31. 8. 2028 | 23 → 22 → 21 | 23 bzw. 22 | 22 bzw. 21 |

Art III LGBl 59/2010 (Bewilligungen gelten weiter) berührt das Paket nicht. Die Fassung des § 7 ab 1. September 2028 entspricht Absatz für Absatz (1 bis 8) der geltenden; es entfallen nur die Anmerkungen zu Abs 1 und Abs 5. Die Funktionen mit Datum treffen beide Grenztage. Ohne Datum: Befund 4.

**5. Ausschnitte.** Siehe Befund 6. Nicht modelliert, aber im Kopf genannt: Zusammensetzung der Gruppen, § 7 Abs 2 bis 3b, Deckel nach Abs 6 Satz 2; `regulaer` ist im Docstring entsprechend eingeschränkt. Aus einem fehlenden Paragraphen habe ich kein falsches Ergebnis abgeleitet.

**6. Rechtsprechung.** Selbst abgefragt (Norm ‚OöKBBG‘; getrennt Suchworte ‚Kinderbildungs- und -betreuungsgesetz‘, ‚Kindergartenpflicht‘, ‚Oö. KBBG‘): nur die zwei Rechtssätze des LVwG OÖ von 2019 zum Gastbeitrag. VwGH und VfGH zum Oö. KBBG: nichts gesehen; die Volltexttreffer des LVwG betreffen Steiermark, Burgenland und Tirol. 95/08/0240 (X02) und 84/03/0354 (X02) tragen, dass die Rechtsprechung auseinandergeht (95/08/0240: »anders E 29.9.1978, 2601/1977«), siehe aber Befund 5.

**7. Fragen und Fall.** Antworten beginnen mit Ja, Nein oder Offen und passen zu den Sätzen; Fall fiktiv, mit Stand und Vorbehalt. Kleines: Befund 10.

**8.** `Wertung`-Voreinstellungen `offen`, `nein` bei ‚höchstens‘ und ‚dürfen … wie folgt‘ in Ordnung. Einschlägig sind die Befunde 2, 3 und 8. Keine tote Annahme gefunden.

**9.** `stand/` enthält die zitierten Paragraphen, die zwei Übergangsartikel mit Zahlen und die Fassung ab 2028; Art III LGBl 59/2010 (`LOO40018173`) und Art XII LGBl 47/2019 (`LOO40019914`) sind laut `Betrieb.lean` gelesen, aber ohne Dokumentnummer (Kleinigkeit). `THEMA_GESETZ` (2) und `FRAGEN_GRUPPE` (2) passen. Befund der Webseite: siehe 1 und 7.

Werkzeuge:
* `test_gesetze.py`: OK (58 Tests), Meldung: „Oberösterreich: Oö. KBBG hat noch keine Seite“ (nachholen mit `tools/gesetze_gliederung.py liste-land` und `abholen --land Oberösterreich --fehlende`).
* `test_ris.py`: OK (89). `hash_gate.py`: Exit 0. `stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0 Fehler. `kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des PR. `module_erzeugen.py --pruefen`: OK.
* `zitate.py --offline` (geänderte Lean-Dateien): OK, aber je Datei bis zu 8 Dokumente ohne Text im Zwischenspeicher, diese nicht geprüft.
* Lokale Pfade in den geänderten Dateien: keine gefunden.

## Definitionen, die eine Mutation brauchen
`Form.mindest`, `Form.hoechstTabelle`, `Form.ueberschreitung`, `Form.hoechst` (Grenztage), `Teilung.gleichzeitigHoechst`, `teilungErlaubt`, `belegung`, `ersterPflichtjahr`, `ersterPflichtjahrGeburtstag`, `pflichtEndeJahr`, `lageNach` (Reihenfolge der Zweige), `pflichtigW`, `Abmeldung.voraussetzungen`, `beitragsart` (Zweigreihenfolge), `randzeitNichtAusgeschlossen`, `regeloeffnungGenuegt`, `mindestanwesenheit`.

## Nicht geprüft
* Build, Beweise, Gate und Mutation (nichts gebaut).
* Volltexte der zwei LVwG-Entscheidungen und der VwGH-Erkenntnisse (nur Rechtssätze).
* LGBl 56/2023 selbst: ob Art I Z 15 genau die Z 2 und Z 5 meint (nur Anmerkung des RIS).
* Zitate mechanisch nur offline (siehe oben); die modellierten Stellen habe ich lesend gegen den RIS-Text gehalten.
* §§ 12, 20, 23, 25, 28 Oö. KBBG; Elternbeitragsverordnung; Oö. Schulzeitgesetz; Landtagsmaterialien.
* Erzeugte Webseite.
