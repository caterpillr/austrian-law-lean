# Review: K-FLG, Vorstandswahl, Genehmigungsfiktion und Verfahrensfristen (§§ 11, 17, 20a, 20b, 116)

Geprüft: `AustrianLawLean/KtnFLG/Fristen.lean`, `AustrianLawLean/Fragen/FlurFristenKtn.lean`, die geänderten Kopfzeilen von
`AustrianLawLean/KtnFLG/Verfahren.lean`. Vorgehen: erst Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann die
Rümpfe. Keine Rechtsauskunft.

## Ergebnis

Keine verdrehte Ungleichung. Die vier Fragen und alle Grenztage (9./12./13. Oktober, 16./17. November, 13./14. Oktober,
13./14. Jänner, 29. September/6./7. Oktober, 15./16. September) stimmen mit der unabhängigen Rechnung aus dem Text überein.
Die offenen Punkte betreffen Aussagen im Dateikopf, die weiter reichen als der Code, und wenige Randfälle.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (direkter Widerspruch zwischen Prosa und Modell)

### 2.1 `stellungnahmeAuflage`: eindeutig rechtzeitige Stellungnahme im Frühjahr 2020 ist `offen`

`Fristen.lean`, Abschnitt `## Lesarten` („Frühjahr 2020“): nur „eine sonst verspätete oder zweifelhafte Handlung“ ist bis zum
verlängerten Ende `offen`. `stellungnahmeAuflage` gibt dagegen `offen`, sobald die Auflage den Zeitraum berührt, auch für den
zweiten Tag der Auflage: `auflage_stellungnahme` enthält `stellungnahmeAuflage ⟨2020,3,2⟩ ⟨2020,4,30⟩ ⟨2020,3,3⟩ true = .offen`.
Eine Nichteinrechnung oder Unterbrechung verlängert nur; alle anderen Fristen des Moduls lassen `ja` stehen
(`GrundverkehrFrist.offenBis`). Der Docstring der Funktion nennt das `offen`, begründet es aber nicht.
Vorschlag: nach dem Muster von `leistungsfristAnhaengig` rechnen (`ja` bleibt `ja`, späteres Tun bis zum verlängerten Ende
`offen`) und den Satz anpassen. Soll die Gültigkeit der Auflage selbst offen sein, das als Lesart mit Grund nennen.

## Klasse 3 (überzogene Behauptung, fehlender Teil)

### 3.1 „Davor antworten die Funktionen `offen`“ gilt nicht für alle Funktionen zu § 20b

`Fristen.lean`, `## Geltungsbeginn`. `umweltorganisationRuegt` und `planNichtGesperrt` haben keinen Stichtag und antworten
auch für Verfahren vor 2014 mit `ja` oder `nein` (§ 20b Abs 10 lautete laut Prüfblatt und `Verfahren.lean` bis 2013 anders).
`stellungnahmeAuflage` prüft `!schriftlich` und `tag < beginn` vor dem Datum: eine mündliche Stellungnahme 2013 ergibt
`nein`. Vorschlag: Stichtag als Eingabe (Datumsprüfung zuerst) oder den Satz auf die datierten Funktionen einschränken und
die beiden anderen ausdrücklich als „geltende Fassung“ bezeichnen.

### 3.2 `neuerEigentuemerUebernimmt .bestandteile`: § 17 Abs 4 Satz 3 übersehen

§ 17 Abs 4 Satz 3 nennt die Gegenstände der lit d, „welche der alte Eigentümer nicht entfernt hat und der neue Eigentümer
nicht übernehmen will“; die Zusammenlegungsgemeinschaft beseitigt sie. Der neue Eigentümer muss sie also nicht übernehmen.
Das Modell antwortet `offen` und begründet nur mit lit b; `## Nicht modelliert` beschreibt Abs 4 bloß als „wer die
Entschädigung trägt“. Vorschlag: `.bestandteile => .nein` (mit Verweis auf Abs 4 Satz 3, Beispiel anpassen) oder mindestens
den Satz im Kopf und unter „Nicht modelliert“ nennen und das Verhältnis zum Übergang nach Abs 2 lit a als Grund für `offen`
angeben.

### 3.3 `wahl_tausch`: „Die Reihenfolge der Bewerber ist gleichgültig“

Bewiesen ist nur: ohne Stichwahl (`stich = none`) und Ausgang `erster` wird nach dem Tausch `zweiter`. Stichwahl, Los und
eine Stichwahl mit Ergebnis sind nicht erfasst. Vorschlag: Docstring auf den bewiesenen Teil kürzen oder den Satz für
beliebiges `stich` (mit getauschtem Paar) und alle vier Ausgänge beweisen.

### 3.4 Rechtsprechung: die Rechtssätze zu VwGH 87/07/0074 und 87/07/0075 begrenzen § 116

Der Kopf zählt fünf Rechtssätze und nennt nur die zwei zu 2012/07/0114. VwGH 87/07/0074 (ECLI:AT:VWGH:1987:1987070074.X01,
gleich 87/07/0075 X01): bürgerlichrechtliche Nutzungsentgelte sind keine Kosten im Sinn des § 116 in Verbindung mit § 114;
das gilt auch für die daraus erwachsenen Verzugszinsen. Das betrifft den Anwendungsbereich von `zahlungsstreitAntrag` und
`zinsenBerechenbar`; LVwG KLVwG-S4-2066/6/2017 liest den Bereich mit Berufung auf 2012/07/0114 deutlich weiter.
Vorschlag: im Abschnitt `## Rechtsprechung` nennen und in den Docstrings „Kostenbeitrag (nicht: Nutzungsentgelt)“ sagen.

## Klasse 4 (kleinere Unschärfen)

* `## Spannungen`: Das Zitat aus KLVwG-S4-2066/6/2017 bricht vor der Aussage ab („… keine förmlichen
  Verbesserungsaufträge“). Dass der 1½ Monate später eingebrachte Antrag noch als rechtzeitig gewertet wurde, steht nicht
  darin. Zitat bis zur Folge verlängern.
* Modultabelle „§ 20b Abs 3 bis 7“: Abs 6 ist nach `## Nicht modelliert` nicht modelliert. Richtig: „Abs 3 bis 5, 7, 10“.
* `stimmen`: Wer allein ein Grundstück besitzt und zugleich Miteigentümer eines anderen ist, zählt bei der naheliegenden
  Eingabe doppelt. § 11 Abs 2 lit c sagt „Jedem Mitglied … eine Stimme“; die Frage schließt den Fall aus, der Docstring
  nicht. Als Lesart oder Annahme nennen.
* „Übergangsbestimmungen … sind nicht untersucht“: Im Gesamttext steht eine zu § 20b Abs 8 bis 10 (anzuwenden auf noch
  nicht abgeschlossene Verfahren) und eine zu §§ 20a, 20b (nicht auf Verfahren mit abgeschlossenem Planverfahren). Die erste
  berührt `umweltorganisationRuegt`; nennen.
* § 45 Z 3 (Flurbereinigung: kein Vorstand, die Vollversammlung übernimmt seine Aufgaben): `Verfahren.lean` nennt das nur
  für die Quoren. Für Wahl und Genehmigungsfiktion in `Fristen.lean` unter `## Nicht modelliert` ergänzen.

## Gegenprobe

* Abschnitte „ohne Einfluss“ nachgelesen: §§ 9, 12, 45. §§ 9 und 12 ändern an den modellierten Fristen nichts; zu § 45 siehe
  Klasse 4.
* Abfrage wiederholt (`ris.py judikatur "FlVfLG Krnt 1979 §N"`): § 17 VwGH 0 Treffer, § 116 VwGH 5 Treffer, § 116 LVwG
  3 Treffer (KLVwG-S4-2289/11/2024, -2066/6/2017, -1646-1647/5/2015). Die Zählung im Kopf stimmt; inhaltlich siehe 3.4.
* Nicht geprüft: die früheren Fassungen der §§ 20a, 20b selbst; kein eigener Build (die Sätze wurden gelesen, nicht neu
  übersetzt).

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Frühjahr 2020: rechtzeitige Stellungnahme bleibt `ja`, nur die sonst verspätete ist `offen`; Satz angepasst |
| 3.1 | Stichtag bei `umweltorganisationRuegt` und `planNichtGesperrt`; Datumsprüfung in `stellungnahmeAuflage` zuerst |
| 3.2 | `.bestandteile` jetzt `nein` mit § 17 Abs 4 Satz 3 |
| 3.3 | Docstring auf den bewiesenen Teil gekürzt |
| 3.4 | VwGH 87/07/0074 und 87/07/0075 im Abschnitt Rechtsprechung |
| 4 | Zitat verlängert, Modultabelle berichtigt, Annahme zu `stimmen`, Übergangsbestimmungen und § 45 Z 3 unter „Nicht modelliert“ |
