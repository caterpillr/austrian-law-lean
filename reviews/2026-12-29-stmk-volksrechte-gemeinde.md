# Semantisches Review vom 29. Dezember 2026: Steiermärkisches Volksrechtegesetz, Volksrechte in der Gemeinde (§§ 116 bis 186)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst Normtext und öffentliche
Fragen mit Signaturen, dann der Vergleich mit dem Modell. Kein `lake`, keine RIS-Abrufe, Gegenbeispiele von Hand.

## Gegenstand

`AustrianLawLean/StmkVolksrechteG/Initiative.lean`, `GemeindeAbstimmung.lean`, `GemeindeBefragung.lean`, `Versammlung.lean`,
`AustrianLawLean/Fragen/VolksrechteSteiermarkGemeinde.lean`, die wiederverwendeten Bausteine in `StmkVolksrechteG/Volksrechte.lean`, dazu
Prüfblatt, Übergabe und Übersichtszeilen des Pakets.

## Gesamturteil

Schwellen, Fristenlängen und Grenztage stimmen mit der Blindrechnung überein, keine verdrehte Ungleichung. Die Zitate im Wortlaut und die vier
in »…« zitierten Rechtsprechungsstellen stehen so im Text bzw. in den gespeicherten Rechtssätzen. Fehler liegen bei Bedingungen: ein falscher
Satz im Befund der Übergabe, ein verlorenes „soweit“, eine Auflagefrist im Ergebnis für den Befragungstag, fehlende Voraussetzungen. Zur
Initiative liegen zwei Entscheidungen von 2025 vor, die niemand gelesen hat.

## Klasse 1: falsches Ergebnis

### 1. Befund der Übergabe: Ortsteil unter 30 sei auch für die Volksbefragung ausgeschlossen (`uebergabe.json`, Feld `befund`)

Behauptet wird, Initiative **und** Volksbefragung seien für einen Ortsteil mit weniger als 30 Wahlberechtigten unmöglich. § 155 Abs 4 lit c
(Verlangen des Gemeinderates) braucht keine Unterschrift. Gegenbeispiel: `befragungTeilDurchzufuehren true 29 0 = some true`. Außerdem gilt
die Grenze von 10.000 nur für lit a, nicht für den Teil der Gemeinde. Vorschlag: »Eine Initiative für einen Ortsteil mit weniger als 30
Wahlberechtigten ist unmöglich; eine Befragung dort kann nur der Gemeinderat verlangen. Für die ganze Gemeinde sind höchstens 10.000
Unterschriften nötig.«

### 2. `beschwerdeAufzuklaeren` verliert das „soweit“ (`Versammlung.lean`)

§ 186 Abs 1: „soweit dem nicht Geheimhaltungspflichten oder sonstige gesetzliche Bestimmungen entgegenstehen“. Gegenbeispiel: Von zwei
Punkten einer Beschwerde unterliegt einer der Geheimhaltung. `beschwerdeAufzuklaeren .ja = .nein`, der andere Punkt ist aber aufzuklären.
Vorschlag: Eingaben `etwasEntgegen` und `allesEntgegen`, Ausgänge `ganz`, `soweitZulaessig`, `nicht`; oder die Funktion je Punkt benennen
(`punktAufzuklaeren`) und das im Docstring sagen.

### 3. `befragungstagZulaessig` macht eine späte Auflage zum unzulässigen Tag (`GemeindeBefragung.lean`)

§ 161 regelt den Tag, § 160 die Auflage. Gegenbeispiel: Kundmachung 4. 1. 2027, Tag 4. 4. 2027, Auflage ab 8. 3.:
`befragungstagZulaessig … = .nein`, der Tag erfüllt § 161 aber. Die verspätete Auflage ist ein Verfahrensfehler (§ 175 Abs 3 fragt nach dem
Einfluss). Vorschlag: die Funktion nur auf § 161 stützen; die Auflage prüft schon `auflageVorTagRechtzeitig`.

## Klasse 2: irreführend oder Bedingung fehlt

### 4. Erläuterung ohne Zeit (`beschwerdeBehandlungEntfaellt`, `eingabeBehandlungEntfaellt`, `Versammlung.lean`)

§ 186 Abs 5 knüpft an „binnen einer … Frist keine Erläuterung“. Es gibt nur `erlaeutert : Bool`. Gegenbeispiele: Erläuterung am 20. Tag einer
14-Tage-Frist, Eingabe `erlaeutert = true`, Ergebnis `.nein` (weiter verpflichtet), nach dem Text ist das Organ frei. Am 3. Tag der laufenden
Frist mit `erlaeutert = false` ergibt sich `.ja` (nicht mehr verpflichtet). Vorschlag (§ 186): Felder `fristAbgelaufen` und
`fristgerechtErlaeutert`. Für § 182 Abs 3 (keine Frist im Text) die Lesart nennen.

### 5. `eingabeZuBehandeln`: Begehren ohne allgemeine Art ergibt `.nein` (`Versammlung.lean`)

§ 181 Abs 2 Satz 3 schließt nur anonyme Eingaben und solche ohne erkennbares Begehren aus. Ob »allgemeiner Art« auch das Begehren
qualifiziert und ob ein Verstoß gegen Satz 1 die Behandlung ausschließt, ist eine Lesart; sie steht nirgends. Gegenbeispiel: unterschriebenes
Begehren in eigener Sache, `eingabeZuBehandeln true .ja .nein = .nein`. Vorschlag: bei `allgemeineArt = .nein` und erkennbarem Begehren
`.offen`, oder die Lesart nennen und mit einem Satz zeigen.

### 6. Volksbefragung: Voraussetzungen fehlen (`GemeindeBefragung.lean`)

* `befragungDurchzufuehren` antwortet `some true` allein nach Zahl oder Gemeinderatsverlangen. § 155 Abs 3 gilt auch für den Gemeinderat:
  Verlangen über eine Personalfrage ergibt im Modell »durchzuführen«. Ebenso genügen die Unterschriften nicht ohne §§ 156, 157. Vorschlag:
  umbenennen (`befragungVerlangt`) oder die Zulässigkeit als `Wertung` hereinnehmen.
* § 156 Abs 5 Satz 1 („hat den Teil der Gemeinde zu bezeichnen“) fehlt in `befragungsantragVollstaendig` und steht nicht unter »Nicht
  modelliert«, obwohl `@key p156/abs5` die Stelle beansprucht. Gegenbeispiel: Teilantrag ohne Bezeichnung des Teils ist »vollständig«.
* `befragungTeilDurchzufuehren` nimmt eine rohe Anzahl, `befragungDurchzufuehren` zählt Mehrfacheintragungen nach § 157 Abs 2 heraus.
  Gegenbeispiel: 30 Eintragungen von 20 Personen in einem Teil mit 300 ergeben `some true`. Vorschlag: auch hier `eintragungen : List Nat`.
  Für die Versammlung (§ 178 Abs 3) im Docstring sagen, dass die Zahl verschiedene Personen meint.

### 7. `befragungTeilnahme` übergeht das Verzeichnis (`GemeindeBefragung.lean`)

`teilnahmeGemeinde` sagt im Docstring »ebenso §§ 163, 164« und antwortet `.offen`, wenn jemand am Tag stimmberechtigt ist und nicht im
Verzeichnis steht. `befragungTeilnahme true false false false = true` für dieselbe Lage. Vorschlag: `befragungTeilnahme` auf
`teilnahmeGemeinde` stützen.

### 8. Ergänzung nach §§ 119 Abs 3, 121 Abs 2, 158 Abs 3 (`ergaenzungZulaessig`)

* „vom Zustellungsbevollmächtigten“ fehlt: Bringt ein anderer die ergänzte Initiative ein, sagt das Modell trotzdem `.ja`. Vorschlag: Eingabe
  `bevollmaechtigter : Bool`.
* `formalZuWenig` lädt dazu ein, jeden Formmangel einzusetzen. LVwG 41.8-4015/2014 (gespeicherter Rechtssatz) sagt, dass fehlende Aufstellung
  und Begründung nach §§ 119 Abs 3 und 121 Abs 2 nicht verbesserbar sind; nur fehlende Unterstützungen. Der Modulkopf berichtet die
  Entscheidung ohne diesen Satz. Vorschlag: Satz in Docstring und `## Rechtsprechung`, Eingabe etwa `nurZuWenigUnterstuetzungen`.

### 9. Angaben zur Rechtsprechung

* `GemeindeAbstimmung.lean` sagt, es gebe zu §§ 130 bis 154 keine Rechtssätze in der Abfrage. Die Trefferliste führt VwGH 22. 2. 1995,
  93/01/1002 (zu § 130, zweiter Rechtssatz zu § 133 Abs 3); das Prüfblatt weiß davon. Vorschlag: nennen, als zur früheren Fassung ergangen
  und ungelesen.
* LVwG 41.9-4708/2024 (§§ 116 Abs 2 und 4 lit a, 119 Abs 3, 121 Abs 2) und 41.9-4709/2024 (§§ 116, 118 Abs 2 lit d), beide 2025, treffen
  genau die modellierten Stellen. Ihr Wortlaut liegt nicht vor (steht in `RIS-WANT.md`), der Modulkopf von `Initiative.lean` erwähnt sie nicht.
  Vorschlag: vor der Veröffentlichung lesen; sonst im Kopf als ungelesen nennen. Ebenso VwGH 88/01/0085, 2000/01/0537 und 2013/01/0126 bei der
  Befragung.

## Klasse 3: unvollständig

10. **Auflage nur am Beginn geprüft** (`auflageVorTagRechtzeitig`): § 138 verlangt die Auflage „während der letzten vier Wochen“. Begonnen am
    1. 3. und am 10. 3. abgenommen ergibt `true`. Vorschlag: Ende als Eingabe oder die Grenze unter »Nicht modelliert«.
11. **`@key` weiter als die Funktion:** `p118/abs2` deckt auch die Sätze über die weiteren Blätter und die Nummerierung, `p179/abs2` auch
    Inhalt (Tag, Zeit, Ort, Gegenstand) und ortsübliche Bekanntmachung. Vorschlag: Satzschlüssel und `@nicht-modelliert` mit Grund.
12. **Rückwärtsfristen ohne genannte Lesart:** Die 28 Tage der Auflage und die Woche nach § 179 Abs 2 werden nie verschoben, auch wenn der
    letzte Tag ein Sonntag ist (7. 3. 2027). `AGENTS.md` verlangt dafür eine genannte Lesart oder `offen`. Vorschlag: unter `## Lesarten`.
13. **Ergänzung zwischen den Beginnen:** Zustellung 4. 1., Verlautbarung 8. 1., Einbringen 5. 1. ergibt `.offen`, weil der Tag vor der
    Verlautbarung liegt. Verspätet ist das nach keiner Lesart. Vorschlag: `.ja` (oder die Lesart zum verfrühten Einbringen nennen). Der Befund
    »Zwischen den beiden Beginnen … offen« meint außerdem die beiden Fristenden.
14. **Unterfragen:** `befragungsKuvert` kennt je Blatt nur eine Antwort, § 156 Abs 2 erlaubt Unterfragen. Unter »Nicht modelliert« nennen.
15. **Prüfblatt »no effect«** (nachgelesen: §§ 168, 180/180a, 189 bis 192): § 168 gibt dem Zustellungsbevollmächtigten ein Recht unter einer
    Bedingung, § 191 eine Pflicht zur Rechtsmittelbelehrung, § 192 Befreiung von Verwaltungsabgaben, § 189 schließt das Widerspruchsrecht aus.
    Keine Rechnung, aber Rechtsfolgen; § 180 (Wortentzug) trifft Bürger. Vorschlag: im Prüfblatt und Modulkopf als nicht modellierte
    Rechtsfolge führen, nicht als wirkungslos.

## Klasse 4: Wortlaut

16. `GemeindeBefragung.lean`, Geltungsbeginn: § 156 Abs 4 enthielt nie den ordentlichen Wohnsitz (`LST40021648`), nur § 156 Abs 5 und § 155
    Abs 4 lit b.
17. `frage_stmk_bauprojekt`: Die Antwort nennt nur künftige Entscheidungen und Planungen; § 155 Abs 1 nennt auch Fragen der Vollziehung, und
    das Nein stützt sich auf LVwG 41.18-3300/2016, die fehlt. Vorschlag: beides ergänzen.
18. `frage_stmk_versammlung`: »Wie viele Unterschriften genügen, 150?« mit Antwort »Ja«. Vorschlag: »Genügen 150 Unterschriften?«.
19. `frage_stmk_eingangsmitteilung`: Die Bedingungen (Name und Adresse, erkennbares Begehren, § 181 Abs 2) fehlen in der Antwort.
20. Docstring `auflageVorTagRechtzeitig`: zweiter Satz ist unvollständig. Kopf `Initiative.lean`: Die Listen in LVwG 41.8-4015/2014 enthielten
    laut Rechtssatz auch keine Begründung (§ 118 Abs 2 lit b).

## Blindrechnung der Grenztage (vor dem Lesen des Modells)

Ereignis Montag, 4. 1. 2027: zwei Wochen 18. 1., drei Wochen 25. 1., 21. Tag 25. 1., vier Wochen 1. 2., sechs Wochen 15. 2., drei Monate
4. 4. 2027 (Sonntag). 28 Tage vor dem 4. 4.: 7. 3. (Sonntag, Verschiebung offen). Ein Jahr ab 1. 3. 2027: 1. 3. 2028; ab 29. 2. 2028:
28. 2. 2029. Schwellen: 3.000 → 300 und Versammlung 150; 200.000 → 10.000 und Versammlung 10.000; Teil 400 → 40 und 20; Teil 29 → 30
(unerreichbar) und 15; 3.001 → 301. Drei Monate ab 28. 12. 2026 enden am Ostersonntag, 28. 3. 2027; ob der Ostermontag oder 30. 3. noch
zählt, ist offen. Alle Werte stimmen mit dem Modell überein.

Nachgeprüft an der Rechtsprechungsdatei: LVwG 41.18-3300/2016, Rechtssatz zum Bauprojekt, wörtlich wie im Kopf.

## Erledigung

| Fund | Was geschehen ist |
| --- | --- |
| 1 | Befund der Übergabe berichtigt: Befragung im kleinen Ortsteil nur auf Verlangen des Gemeinderates, 10.000 nur für die ganze Gemeinde. |
| 2 | `beschwerdeAufzuklaeren` heißt `punktAufzuklaeren` und gilt je Punkt der Beschwerde; der Docstring sagt, dass der Rest aufzuklären bleibt. |
| 3 | `befragungstagZulaessig` rechnet nur § 161; die Auflage bleibt `auflageVorTagRechtzeitig` (jetzt auch mit dem Schlüssel zu § 160). |
| 4 | § 186: Eingaben `fristgerechtErlaeutert` und `fristAbgelaufen`. § 182: Wertung `bleibtAus`, Lesart im Kopf (keine Frist im Text). |
| 5 | Erkennbares Begehren, das nicht allgemeiner Art ist: `offen`, mit genannter Lesart und Beispiel. |
| 6 | `befragungVerlangt` und `befragungTeilVerlangt` (nur § 155 Abs 4, so im Docstring); Teilbezeichnung in `befragungsantragVollstaendig`; der Teil zählt verschiedene Personen; bei der Versammlung im Docstring gesagt. |
| 7 | `befragungTeilnahme` stützt sich auf `teilnahmeGemeinde` und gibt ohne Verzeichniseintrag `offen`. |
| 8 | `ergaenzungZulaessig` verlangt den Zustellungsbevollmächtigten und nur fehlende Unterstützungen (LVwG 41.8-4015/2014, im Kopf ergänzt). |
| 9 | VwGH 93/01/1002, 88/01/0085, 2000/01/0537 und 2013/01/0126 in den Köpfen genannt, mit dem Vermerk, was nicht gelesen ist; die Rechtssätze zu 88/01/0085 und 2000/01/0537 sind nachgelesen. LVwG 41.9-4708/2024 und 4709/2024: Rechtssätze gelesen und in `Initiative.lean` genannt; § 121 Abs 2 rechnet seither ab der Verlautbarung (`ergaenzungNachEinspruchZulaessig`). |
| 10 | Unter „Nicht modelliert“: bei § 138 nur Beginn und Lokale. |
| 11 | Schlüssel je Satz bei § 118 Abs 2; § 179 Abs 2: Inhalt und ortsübliche Bekanntmachung unter „Nicht modelliert“. |
| 12 | Rückwärtsfristen als Lesart genannt (nicht verschoben). |
| 13 | Einbringen zwischen den beiden Beginnen ist nicht verfrüht (`ja`), Lesart genannt, Befund spricht von den Fristenden. |
| 14 | Unter „Nicht modelliert“ genannt. |
| 15 | §§ 168, 180, 189, 191, 192 als nicht modellierte Rechtsfolgen in Köpfen und Prüfblatt. |
| 16 bis 20 | Wortlaut berichtigt (Geltungsbeginn, drei Fragen, Docstring, Listen in LVwG 41.8-4015/2014). |
