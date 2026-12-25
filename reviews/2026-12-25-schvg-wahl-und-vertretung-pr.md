# Semantische Prüfung: SchVG §§ 4, 8 bis 34 (Wahl, Bundesvertretung, Sitzungen), Gesamtdurchsicht 25. 12. 2026

Keine Rechtsauskunft. Siehe README.

Geprüft: der ganze Diff zu `AustrianLawLean/SchVG/{Wahl,Bund,Sitzungen,Landesvertretung}.lean` und
`AustrianLawLean/Fragen/Schuelervertretung.lean` gegen den bereitgestellten Volltext. Die Gegenbeispiele sind von Hand ausgewertet.
Die früheren Reviews `2026-12-25-schvg-*` wurden erst danach gelesen; ihre behobenen Punkte sind nicht wiederholt.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund. Die Grenzen (binnen, höchstens vier, nicht länger als eine Woche, Hälfte, ein Drittel, zwei Drittel, eine Stunde,
20. September, 15. Oktober) stimmen.

## Klasse 2 (sachlicher Widerspruch)

### 2.1 `Wahl.anfechtung` und `ungueltigZuErklaeren`: festes Ja, obwohl ein offener Ausschluss das Ergebnis noch ändern kann

`[musterRuege, ⟨.ja, .ja, .offen, false⟩]` mit `true .ja` ergibt `.soweitUngueltig` bzw. `.ja`. Wird der offene Ausschluss des
zweiten Grundes mit `ja` entschieden, ist das genau der Fall von `anfechtung_gemischt_offen` und `ungueltig_faelle`: `.offen`.
Ursache: `gemischt` sieht nur entschiedene `.ja` und `.nein`. Nach der im Modul offen gehaltenen Frage (fällt die ganze Anfechtung
oder nur der ausgeschlossene Grund?) darf die Antwort hier nicht feststehen.
**Vorschlag:** Gemischt ist auch „ein Grund sicher nicht ausgeschlossen, ein anderer `offen`“; dann `.offen`. Satz mit diesem Beispiel.
Die Korrektur aus dem früheren Review (offener Ausschluss neben unerheblichem Grund) deckt den Fall nicht ab.

## Klasse 3 (zu weite Behauptung, fehlende Voraussetzung)

### 3.1 `Sitzungen.jugendvertreterEinladung`: `.ja` aus einer nur notwendigen Bedingung

Die Funktion gibt `.ja`, sobald Anwesenheit und Mehrheit passen. § 34 Abs 2 regelt nur den Beschluss. Der Vertreter wird „als
Sachverständiger“ eingeladen, und dafür verlangt § 34 Abs 1 zusätzlich Zweckmäßigkeit, gesicherte Finanzierung und sparsame,
angemessene Kosten (nicht modelliert). **Vorschlag:** in `jugendvertreterBeschluss` umbenennen und im Docstring sagen, dass `.ja`
nur den Beschluss betrifft, oder die Voraussetzungen des Abs 1 als Wertung aufnehmen.

### 3.2 `Bund.interim`: Der Bundesschulsprecher kann als sein eigener Stellvertreter nachfolgen

`interim .ausscheiden false none [(1,40),(2,30),(3,10)] 2` ergibt `some 1`. Ist 1 der Bundesschulsprecher und scheidet der
Stellvertreter 2 desselben Bereichs aus, führt das Modell 1 auch als Stellvertreter. Der Docstring sagt „Lesart wie bei § 20“, § 20
ist im Modul aber „ohne den Zurückgetretenen und ohne das höhere Amt“; `interim` übergibt fest `none` als `hoeheresAmt`.
**Vorschlag:** `hoeheresAmt` als Parameter durchreichen, Beispiel ergänzen.

## Klasse 4 (kleinere Unschärfen)

* Satznamen nicht projektweit eindeutig: `antrag_grenzen`, `abwahl_grenzen` (`Bund`), `einwendung_grenzen`, `status_beispiel`
  (`Wahl`), `verlangen_grenzen`, `beschluss_grenzen` (`Sitzungen`) gibt es auch in anderen Modulen.
* Unmögliche Eingaben liefern noch Ergebnisse: `abwahlSitzungRechtzeitig` mit Sitzung 5. 11. vor der Einberufung 10. 11. 2026
  (Antrag 2. 11.) ist `.ja`; `abgewaehlt .bundesschulsprecher 29 9 20 30 20` ist `true` (mehr Ja als gültige Stimmen);
  `beschluss` prüft weder `ja ≤ gueltig ≤ abgegeben` noch `abgegeben ≤ anwesend`.
* `waehlbar (some .ahs) .stellvertreter true false` ist `.offen`, obwohl eine AHS keine ganzjährige Berufsschule ist
  (`darfAbstimmen` fängt das ab, `waehlbar` nicht).
* `entscheidungRechtzeitig` gibt für eine Entscheidung vor dem Auflageende `.ja` („nach Beendigung“; die anderen Fristfunktionen
  weisen Tage vor dem Auslöser ab).
* `Fragen.frage_anfechtung_samstag` antwortet „Nein“, ohne zu nennen, dass die Anwendung des AVG eine Lesart ist.
* `tools/stellen.py` warnt für diese Module: Sätze ohne Zuordnung, darunter § 28 Satz 4 (die modellierte Stundenregel; nur Satz 1
  ist getaggt), § 7 Abs 4 Sätze 2 und 3, § 23 Abs 1 Satz 1 und Abs 2 Satz 1.

## Nicht geprüft

* Kein `lake build`, kein `#eval`, nicht das ganze Gate; keine RIS- oder Webabfragen.
* Frühere Fassungen, Dokumentnummern, „gültig ab“-Daten (etwa 13. 7. 2018), Rechtsprechungsangaben (BVwG).
* Unveränderte Teile von `Landesvertretung` und die Grundlagen (AVG-Fristen, Feiertage).

## Erledigung

2.1: `gemischt` zählt auch einen offenen Ausschluss neben einem sicher nicht ausgeschlossenen Grund; Satz
`schvg_anfechtung_offener_ausschluss`. 3.1: Die Funktion heißt `jugendvertreterBeschluss`, der Docstring sagt, dass `ja` nur den
Beschluss betrifft. 3.2: `interim` nimmt das höhere Amt als Parameter, Beispiel ergänzt. Klasse 4: Satznamen mit Kürzel
eindeutig gemacht. Nicht geändert: Zählwerte werden nicht auf Plausibilität geprüft (etwa mehr Ja als gültige Stimmen),
`waehlbar` gibt für unpassende Schularten `offen`, `entscheidungRechtzeitig` prüft nicht, ob die Entscheidung vor dem Auflageende
liegt, und die Warnungen der Stellenzuordnung bleiben. Die Antwort zum Samstag hängt nicht an der Lesart zum AVG, weil die Frist
dort an einem Freitag endet.
