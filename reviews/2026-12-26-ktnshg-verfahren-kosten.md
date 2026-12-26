# Review: K-SHG 2021, Notlage, Antrag, Sonderleistungen, Zuständigkeit, Kosten, Ersatzwege

Gegenstand: §§ 7, 10 Abs 1 bis 4, 15 bis 20, 21 Abs 1 und 9, 22, 24 Abs 3 bis 5, 25 Abs 4 und 5, 27, 31 Abs 1, 4 und 5, 35, 37, 38 K-SHG 2021 (Gesetzesnummer 20000380) in `AustrianLawLean/KtnSHG/{Notlage,Antrag,Sonderleistungen,Kosten,Ersatz}.lean` und `AustrianLawLean/Fragen/KtnSHGVerfahren.lean`, samt Fassungen 1. 1. 2021, 1. 5. 2023, 1. 1. 2025 und 1. 4. 2025. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Kein Lake-Build.

## Schritt 1: eigene Antworten vor Sichtung des Modells

1. Pfändung: keine soziale Notlage, soweit der Fehlbetrag auf dem gesetzlich zugelassenen Zugriff beruht (§ 7 Abs 1).
2. Pensionsalter: kein Verlust wegen fehlender Arbeitssuche (§ 10 Abs 5 Z 2); Integrationsmaßnahmen nennt § 7 Abs 2 Z 3 daneben.
3. Von Amts wegen, Jänner 2026: nur mit Zustimmung; fingiert bei Gefahr in Verzug und mangelnder Geschäftsfähigkeit. Bis 30. 4. 2023 Antrag nötig.
4. Falsche Gemeinde: Die Weiterleitungspflicht des § 27 Abs 2 gilt nur für die „angeführten Stellen“, also Gemeinde oder BVB des Aufenthalts und Landesregierung. Für eine andere Gemeinde gilt nur § 6 AVG (Weiterleitung auf Gefahr des Einschreiters).
5. Anpassung: kein Bescheid von selbst, auf Verlangen binnen zwei Monaten.
6. Waschmaschine: kein Anspruch (§§ 15, 21 Abs 1).
7. Bezirk: Hauptwohnsitz (seit 1. 5. 2023).
8. Finanzkraft: bei gleicher Volkszahl höherer Anteil.
9. Verzicht: Er bindet nicht, solange nicht glaubhaft gemacht ist, dass er nicht auf Sozialhilfe zielte.
10. Abgaben: keine Landes- und Gemeindeverwaltungsabgaben.

## Schritt 2: Vergleich mit dem Modell

Die Fassungsgrenzen (§§ 15, 27, 35, 37), die Zuständigkeiten, die Gewichtung, die Fristen und die Antworten 1 bis 3, 5 bis 8 und 10 stimmen im Ergebnis, mit den Einschränkungen unten.

### Klasse 1 (verdrehte Ungleichung, Rundung)

Keine Funde.

### Klasse 2 (direkter Widerspruch zum Text)

1. `Fragen/KtnSHGVerfahren.lean`, `frage_ktn_verzicht`: Die Antwort lautet „Offen, solange Sie nicht glaubhaft machen …“. § 24 Abs 3 sagt „bindet die Behörde **nur, wenn** der Hilfe Suchende glaubhaft macht“. Solange das nicht gelungen ist, bindet der Verzicht also nicht: Die Antwort ist „Nein“. `offen` passt nur auf die Frage, ob die Glaubhaftmachung gelungen ist. Auch „Gelingt das, bindet der Verzicht“ geht über „nur wenn“ hinaus (notwendige, nicht hinreichende Bedingung). Vorschlag: Antwort und Satz auf `verzichtBindet … true nein = some nein` umstellen.
2. `KtnSHG/Antrag.lean`, `einbringen`, `einbringen_faelle`, `Fragen.frage_falsche_gemeinde`: `.gemeinde false` und `.bezirksverwaltungsbehoerde false` ergeben `.weiterleiten`, mit dem Docstring „Die genannte, aber unzuständige Stelle“. Diese Stellen sind aber nicht genannt: § 27 Abs 2 nennt Gemeinde und BVB, „in deren Wirkungsbereich sich die Hilfe suchende Person aufhält“, und die Landesregierung. Umgekehrt kommt der Fall, den Satz 2 regelt (genannte, aber unzuständige Stelle, etwa die Aufenthaltsgemeinde oder die Landesregierung bei Leistungen nach § 12, die nach § 35 Abs 1 die BVB entscheidet), nie als `.weiterleiten` vor. Die Antwort „Nein, nicht verloren. Die Gemeinde muss …“ ist für eine Gemeinde außerhalb des Aufenthalts nicht aus § 27 ableitbar (dort nur § 6 Abs 1 AVG, auf Gefahr der Person). Vorschlag: nicht genannte Stellen `.nichtGeregelt`; Zuständigkeit als eigene Eingabe; Frage auf die Aufenthaltsgemeinde oder die Landesregierung stellen.

### Klasse 3 (überzogen, Voraussetzung fehlt)

3. `KtnSHG/Antrag.lean`, `bescheidPflicht`: § 31 Abs 5 nimmt nur die „Neubemessung von Dauerleistungen“ aus. Die Funktion wendet `anpassung` auf jeden Gegenstand an: `bescheidPflicht s .rueckerstattung true false false = some false`, ebenso für `.einstellung`, `.kuerzung` und `.eigeneMittel`. Eine Rückerstattungspflicht oder Einstellung braucht nach Abs 4 immer den Bescheid. `verschlechterung_bescheid` fängt nur `schlechter = true`. Vorschlag: Ausnahme nur für `.leistung`.
4. `KtnSHG/Sonderleistungen.lean`, `krankenversorgung`: § 16 Abs 2 setzt Krankheit, Schwangerschaft oder Entbindung voraus. Ohne diese Eingabe liefert `bezieht12 = false` für jede Person `.krankheit16`, woran `rechtsanspruch` einen Anspruch knüpft. Vorschlag: Versorgungsfall als Eingabe oder als ausgewiesene Annahme im Docstring.

### Klasse 4 (kleinere Unschärfen)

5. `Fragen.frage_finanzkraft`: „Ja, bei gleicher Volkszahl“ ist allgemein, bewiesen ist nur das Beispiel Faktor 2 gegen 1 und nur für `gewicht`, nicht für den Betrag (`anteil`). Es fehlt ein Monotonie-Satz, oder die Antwort sagt „zum Beispiel“.
6. `KtnSHG/Kosten.lean`, `## Befunde`: „die Hälfte der um Kostenersätze verminderten Kosten (`ktn_anteile_summe`), aufgeteilt nach der gewichteten Volkszahl“. Der Satz gilt für beliebiges `k`; Abs 6 steckt nicht in ihm, und bis 31. 3. 2025 (sowie in anhängigen Verfahren) wird der Anteil nach § 14 nicht so aufgeteilt (Abs 5).
7. `KtnSHG/Kosten.lean`, `abgabenfrei`: `true false false = some false`. § 38 schweigt dort; `some false` heißt nur „§ 38 befreit nicht“. Das sollte im Docstring stehen oder `none` sein.
8. `KtnSHG/Kosten.lean`, `darfEingreifen`: Der Text ordnet eine Pflicht an („hat … zu treffen“). Der Name sagt „darf“, und `false` ohne Gefahr in Verzug liest sich auch für die zuständige BVB als Verbot.
9. `KtnSHG/Antrag.lean`, `uebertragungWirksam`: § 21 Abs 9 Satz 2 sagt „nur mit Zustimmung“. `true` ergibt `some true`, obwohl die Zustimmung nur notwendig ist. Satz 1 (Pfändungs- und Verpfändungsverbot) wird zitiert, aber weder modelliert noch unter „Nicht modelliert“ genannt.
10. `KtnSHG/Antrag.lean`, `hilfeplan`: „mehr als drei Monate“ mit ganzen Monaten; bei drei Monaten und einigen Tagen entsteht mit der Eingabe 3 `keinePflicht`. Als Annahme nennen (etwa „angefangene Monate zählen“).
11. `KtnSHG/Antrag.lean`, `maengelstand`: `behobenAm` ist nicht als Tag der Postaufgabe oder des Einlangens bestimmt; nach § 33 Abs 3 AVG zählt der Postlauf nicht.
12. `KtnSHG/Ersatz.lean`, `uebergangsBetrag`: § 24 Abs 4 verlangt einen Anspruch „für die Zeit, für die diese Leistungen gewährt werden“ und zur Deckung eines Bedarfs nach § 5; beides ist weder Eingabe noch ausgewiesene Annahme. Ohne schriftliche Anzeige steht fest, dass nichts übergeht; `none` statt `some 0` wirkt wie „unbekannt“.
13. `KtnSHG/Ersatz.lean`, `weg`: Liest man das „oder“ in § 25 Abs 5 wörtlich (deshalb `none` bei übergegangenem Anspruch), trifft „kein Anspruch … übergeht“ auch bei aufrechter Vereinbarung zu. `some .vereinbarung` ist sinnvoll, sollte aber als Lesart genannt sein.

## Prüfblatt

Stichproben §§ 29, 36 und 5 (RIS). §§ 36 und 5: keine eigene Rechtsfolge für Betroffene, bestätigt. § 29: Die Einordnung „Behördenpflichten, keine Rechtsfolge für Betroffene“ stimmt nicht ganz: Abs 3 und 4 verpflichten Dienstgeber und Bestandgeber (diese nur subsidiär, auf konkrete Anfrage) zur Auskunft, Abs 5 und 6 weitere private Einrichtungen (Klasse 4; unter „Nicht modelliert“ nennen).

Rechtsprechung (LVwG, 26. 12. 2026) wiederholt: § 24 0 Treffer, § 31 2 Treffer (KLVwG-118/2/2024, KLVwG-94/5/2022), wie im Prüfblatt. Die Entscheidungstexte wurden nicht erneut gelesen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Frage neu gestellt (nicht glaubhaft gemacht: nein, § 24 Abs 3 „nur“); `frage_ktn_verzicht`. |
| 2 | `KtnSHG.Antrag.einbringen` nimmt die Zuständigkeit als Eingabe; Weiterleitung nur für genannte Stellen; andere Gemeinde `nichtGeregelt`; Frage angepasst. |
| 3 | `bescheidPflicht`: Die Ausnahme des § 31 Abs 5 wirkt nur auf die Leistung (Lesart genannt), Beispiel für die Rückerstattung. |
| 4 | `krankenversorgung` hat die Eingabe Krankheit, Schwangerschaft oder Entbindung; sonst `none`. |
| 5 | Neuer Satz `KtnSHG.Kosten.gewicht_monoton`, die Frage stützt sich darauf. |
| 6 | Befund in `KtnSHG/Kosten.lean` nennt Abs 5 und Abs 6 als vorausgesetzt. |
| 7 | `abgabenfrei` gibt außerhalb der Fälle des § 38 `none`. |
| 8 | In `mussEingreifen` umbenannt. |
| 9 | `uebertragungWirksam` gibt mit Zustimmung `none`; neu `pfaendbar` (§ 21 Abs 9 Satz 1). |
| 10, 11 | Annahmen (ganze Monate; Tag der Verbesserung samt Postlauf) im Docstring. |
| 12, 13 | Voraussetzungen und Lesart im Docstring von `uebergangsBetrag` und `weg`; `none` ohne Anzeige bleibt (der Text sagt dort nichts über eine Höhe). |
| 14 | Prüfblatt berichtigt (§ 29 mit Auskunftspflichten, nicht modelliert). |
