# Semantisches Review vom 28. Dezember 2026: Straßengesetze Salzburg und Steiermark und die Fragen dazu

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Normtext und öffentliche
Fragen, dann der Vergleich mit dem Modell. Kein `lake`, Gegenbeispiele von Hand.

## Gegenstand

`AustrianLawLean/SbgStrG/Benuetzung.lean`, `AustrianLawLean/SbgStrG/Genossenschaft.lean`, `AustrianLawLean/StmkStrG/Beitraege.lean`,
`AustrianLawLean/StmkStrG/Kosten.lean`, `AustrianLawLean/Fragen/StrassengesetzeRest.lean` (auch die Fragen zu `BgldStrG` und `NOeStrG`).

## Gesamturteil

Keine verdrehte Ungleichung. Die Antworten der Fragen stimmen an ihren Beispielwerten; bei `frage_bgld_gueterweg` fehlt eine Voraussetzung.
Die Korrekturen aus `reviews/2026-12-27-strassengesetze-vier-laender-rest-teil2.md` Nr. 1 bis 11 und 13 sind umgesetzt, Nr. 12 nur teilweise
(Fund 7), bei Nr. 7 ist der neue Docstring ungenau (Fund 2).

## Klasse 1

Keine Funde.

## Klasse 2: Prosa widerspricht dem Text

### 1. Falsche Begründungen unter „Nicht modelliert“ (`StmkStrG/Kosten.lean`, Zeilen 52, 56, 57)

* `p32/abs3` heißt „Verfahren bei Auflassung oder Umlegung“. § 32 Abs 3 regelt die Instandhaltung: eigene Organe, Übertragung an Gemeinden
  gegen Kostenvergütung, Vereinbarungen mit Ländern; „Die Kosten werden den Gemeinden nur dann vergütet, wenn sich die Landesregierung von
  der ordnungsmäßigen Instandhaltung des Straßenzuges überzeugt hat.“ Vorschlag: so beschreiben und die Bedingung als nicht gerechnet nennen.
* `p33/abs1` heißt „Begriff der Eisenbahn-Zufahrtstraße“. Abs 1 regelt den Beschluss der Landesregierung über Herstellung, Umwandlung und
  Auflassung nach örtlicher Verhandlung.
* `p28/abs1/satz1` heißt „Erhaltung der Durchzugsstrecken durch das Land, Verweis auf die allgemeine Regel“. Der Satz begrenzt, was die
  Straßenverwaltung in geschlossenen Ortschaften für Ausführung und Erhaltung bestreitet: „nur mit jenem Betrage …, der auf die
  Straßenstrecken gleicher Länge, die im Freien an die Durchzugsstrecke anstoßen, entfällt“. Vorschlag: als offene Rechenregel benennen.

### 2. Docstring von `traeger` (`StmkStrG/Kosten.lean`, ab Zeile 140)

* § 28 Abs 1 betrifft „Die Kosten der Ausführung und Erhaltung“ samt Reinigung. Der Docstring nennt die Mehrkosten der Gemeinde nur „Beim
  Bau“; auch `.landesstrasseErhaltung = .land` steht unter diesem Vorbehalt.
* „nach der Übernahme ins Landesstraßennetz auch § 31 Abs 3“ ist ungenau: § 31 Abs 3 erlaubt dem Land, „diese“ (die Instandsetzungskosten
  des Abs 2) und die Kosten nach § 28 zu übernehmen, bei „auszubauenden oder zu verbessernden Straßen“ von besonderer Bedeutung.
* Vorschlag: „Bei Bau und Erhaltung bleiben in Ortschaften § 28 Abs 1 und eine vereinbarte Beteiligung (§ 30 Abs 2, nur Bau) unberührt; § 31
  Abs 3 lässt das Land Kosten nach Abs 2 und § 28 übernehmen.“

## Klasse 3: fehlende Voraussetzungen

### 3. `gemeindeTraegtMehrkosten` (`StmkStrG/Kosten.lean`, Zeile 76)

§ 28 Abs 1 gilt nur für „Strecken der Landes- oder Konkurrenzstraßen, die in geschlossenen Ortschaften liegen“. Die Funktion hat dafür weder
Eingabe noch genannte Annahme; für eine Gemeindestraße oder eine Strecke im Freien kommt `ja` heraus. Vorschlag: Eingabe
`landesOderKonkurrenzstrasseInOrtschaft` oder die Annahme im Docstring nennen.

### 4. Bringungsanlagen zu weit (`SbgStrG/Benuetzung.lean`, Zeilen 35 und 168)

§ 40 Abs 1 letzter Satz nimmt nur Bringungsanlagen „nach § 3 Abs 1 Z 1“ des Güter- und Seilwegegesetzes 1970 oder nach § 59 Abs 2
Forstgesetz aus. Lesart und Feld `bringungsanlage` sagen „nach dem Güter- und Seilwegegesetz oder dem Forstgesetz“. Vorschlag: die beiden
Stellen im Wortlaut nennen.

### 5. `frage_bgld_gueterweg` ohne die Vorlage der Satzung (`Fragen/StrassengesetzeRest.lean`, ab Zeile 28)

§ 19 Abs 4: Die Bildung „ist der Gemeinde unter Vorlage der Satzung anzuzeigen und gilt als genehmigt“. Frage und Antwort nennen nur die
Anzeige. Vorschlag: „… am 2. März 2026 der Gemeinde unter Vorlage der Satzung angezeigt“; die Annahme auch im Docstring von
`Gueterweg.genehmigt` nennen.

### 6. `beitragEntstanden` (`SbgStrG/Benuetzung.lean`, Zeile 126)

§ 7 Abs 7: Die Verpflichtung entsteht „im Streitfalle mit der Rechtskraft der Entscheidung“. Auch eine rechtskräftige Entscheidung, die die
Pflicht verneint, setzt `entscheidungRechtskraeftig = true` und gibt `true`. Vorschlag: Parameter `pflichtRechtskraeftigFestgestellt`.

## Klasse 4

### 7. Stellen-Zuordnung (`StmkStrG/Kosten.lean` Zeilen 47 bis 52, `StmkStrG/Beitraege.lean` Zeile 180)

`tools/stellen.py` meldet ohne Zuordnung: § 20 Abs 3 Satz 1, § 28 Abs 3 Satz 2, § 33 Abs 2 Satz 4. Der Tag `p33/abs2/satz3` („Aufteilung
zwischen mehreren Gemeinden“) sitzt auf dem falschen Satz: Satz 3 ist der modellierte Bahnhofsfall, die Aufteilung steht in Satz 4.
Vorschlag: `satz3` zu `herstellung`, die Begründung auf `satz4`; `p28/abs3` als Ganzes; `p20/abs3/satz1` ergänzen.

### 8. Weitere Kleinigkeiten

* `SbgStrG/Benuetzung.lean`, `## Spannungen`: Unter „Rechtsprechung“ steht kein Wortlaut in »…«. Vorschlag: »Es ist zwar zutreffend, dass zur
  Frage der Rechtserheblichkeit von Hinderungshandlungen nach Ablauf der 20-jährigen Frist des § 40 Slbg LStG 1972 die Bestimmung des § 1488
  ABGB analog heranzuziehen ist« (Ra 2014/06/0038).
* `SbgStrG/Genossenschaft.lean` hat keinen Abschnitt `## Rechtsprechung` (Abfragen §§ 32 bis 34: nachtragen, was abgefragt wurde).
* `beitrag_entsteht_erst_mit_vorschreibung` entfaltet nur die Definition; im Docstring so kennzeichnen.

## Stichproben

* „Ohne Wirkung“ (Steiermark §§ 40, 41 und § 61; Salzburg §§ 17 bis 19): Ergebnisse unberührt. Die Begründung „Verweis auf die
  Gemeindeverfassung“ trifft nur § 41; § 40 verlangt Bedachtnahme auf ortsübliche Benützung und Verkehr.
* Rechtsprechung: VwGH zu ‚LStVwG Stmk 1964 §32‘ 0 Treffer; zu ‚LStG Slbg 1972 §40‘ 76 Treffer, die ersten zehn passen zu den Angaben.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Die drei Begründungen unter „Nicht modelliert“ beschreiben jetzt den Inhalt der Stellen. |
| 2 | Docstring von `traeger` berichtigt. |
| 3 | Die Annahme (Landes- oder Konkurrenzstraße in geschlossener Ortschaft) steht im Docstring von `gemeindeTraegtMehrkosten`. |
| 4 | Die beiden Bestimmungen über Bringungsanlagen sind im Wortlaut genannt. |
| 5 | Frage und Docstring nennen die Vorlage der Satzung. |
| 6 | Parameter heißt `pflichtRechtskraeftigFestgestellt`. |
| 7 | Stellen-Zuordnung berichtigt. |
| 8 | Zitat unter „Spannungen“ ergänzt, Abschnitt `## Rechtsprechung` in `Genossenschaft`, Satz als Entfaltung gekennzeichnet und aus der Modultabelle genommen. |
