# Zweite Gegenprüfung: Vlbg. Pflegeheimgesetz, Anzeigen, Untersagungsfrist, Übergang (§§ 15, 16, 19)

## Geprüft

* `AustrianLawLean/VbgPflegeheimG/Anzeige.lean` und `AustrianLawLean/Fragen/VbgPflegeheimG.lean` gegen `LVB40033035` (§ 15),
  `LVB40033036` (§ 16) und `LVB40043840` (§ 19). Zuerst nur Gesetzestext, Fragen und Signaturen mit eigenen Antworten, dann das Modell.
* Für Befunde zusätzlich aus dem Zwischenspeicher: §§ 2, 17, 18, 20 (Gesamtfassung der Gesetzesnummer 20000409), im Prüfblatt als
  „no effect“ geführt.
* Kein RIS-Abruf und kein `lake`-Lauf. Keine Rechtsauskunft.

## Ergebnis

Kein Befund der Klasse 1. Die Fristenden (31. Mai 2027; 28. Februar bzw. 1. März 2027; 17. Oktober 2002 und 28. Februar 2003 als reine
Rechnung), der Tag der Erklärung und die Anlässe je Paragraph stimmen mit der eigenen Lösung überein. Sechs Befunde der Klasse 2, einer
der Klasse 3, drei der Klasse 4.

## Befunde

### 1 (Klasse 2): Nach Fristablauf sicheres „nein“ zur Untersagung, aber „offen“ zum Beginn, ohne Gegenlesart

`untersagungNoch` gibt nach Fristende `.nein`, `baubeginn` am selben Tag `.offen` (`frage_schweigen_offen`, `untersagung_nach_ablauf_nein`).
Der Text sagt „binnen zwei Monaten … zu untersagen“, aber nichts über die Folge des Ablaufs. Für die Befristung spricht § 15 Abs 3 Satz 2:
„bereits vor Ablauf dieser Frist“ setzt voraus, dass nach Ablauf begonnen werden darf. Dasselbe Argument spräche für `.ja` in `baubeginn`.
Das Modell nutzt die eine Folgerung und lässt die andere offen, ohne den Satz „bereits“ zu nennen; Annahme 3 sagt nur, der Text erlaube den
Beginn nicht ausdrücklich. Eine Lesart der Gegenseite (Ordnungsfrist, spätere Untersagung möglich) wird weder genannt noch gezeigt.

Vorschlag: In Annahme 3, im Befund und in der Antwort von `frage_schweigen_offen` beides nennen: Aus „bereits vor Ablauf“ lässt sich
schließen, dass nach Ablauf ohne Untersagung begonnen werden darf; darauf stützt sich die Befristung. Ausdrücklich angeordnet ist keines
von beidem. Dann entweder auch `untersagungNoch` nach Ablauf auf `.offen` setzen (mit angepassten Sätzen) oder die Lesart „Fallfrist“ mit
Gegenlesart ausweisen.

### 2 (Klasse 2): „Bloß geringfügig“ ist eine Wertung, modelliert als `Bool`

`Anlass.zuUmbau (nichtGeringfuegig : Bool)`, `pflichtZu15`, `pflichtZu16`, Befund „Zu- und Umbauten“ und `frage_zubau`. Der Befund nennt das
eine Tatfrage und „kein unbestimmter Rechtsbegriff“, zugleich „die Auslegung von ‚bloß geringfügig‘ ist offen“. Es ist ein unbestimmter
Rechtsbegriff wie „wesentlich“, das als `Wertung` geführt wird; einen Offen-Ausgang gibt es so nicht.

Vorschlag: `zuUmbau (geringfuegig : Wertung)` mit `.ja => .nein`, `.nein => .ja`, `.offen => .offen`; Satz für den offenen Fall ergänzen und
den Befund anpassen.

### 3 (Klasse 2): Verpachtung: Wer anzeigt, ist nicht gesagt

`frage_verpachtung` antwortet dem Verpächter („Sie verpachten … Müssen Sie das anzeigen?“) mit „Ja … als Anzeige der Betriebsaufnahme“.
§ 16 Abs 4 nennt nur den Anlass. Sinngemäß nach Abs 1 („Wer ein Pflegeheim betreiben will“) liegt die Anzeige beim neuen Betreiber. Für den
Verpächter spricht § 18 Abs 1 lit b: Bestraft wird, wer ohne das erforderliche Verfahren verpachtet oder überträgt. `pflichtZu16` hat kein
Subjekt.

Vorschlag: Antwort etwa: „Die Verpachtung ist nach § 16 Abs 4 anzuzeigen. Wer die Anzeige einbringt, sagt Abs 4 nicht; sinngemäß nach Abs 1
ist es, wer das Heim betreiben will. Auch wer verpachtet, muss auf das Verfahren achten: Ohne es zu verpachten ist strafbar (§ 18 Abs 1
lit b).“ Die Stelle bei `pflichtZu16` ebenso vermerken.

### 4 (Klasse 2): Begriff „Pflegeheim“ (§ 2 Abs 1) weder Eingabe noch Annahme

Das Prüfblatt führt § 2 als „no effect: Begriff ist Eingabe der Anzeige“. Eine solche Eingabe gibt es nicht: `pflichtZu15 .errichtung` und
`pflichtZu16` antworten immer. § 2 Abs 1 verlangt eine entgeltlich geführte stationäre Einrichtung für pflegebedürftige ältere Menschen,
schließt Tages- und Nachtbetreuung ein und nimmt bestimmte stationäre Hospize nach dem Spitalgesetz aus.

Vorschlag: Unter den Annahmen: „Vorausgesetzt ist ein Pflegeheim im Sinn des § 2 Abs 1 (…); für Hospize nach dem Spitalgesetz gelten die
Funktionen nicht.“ Prüfblatt berichtigen.

### 5 (Klasse 2): „Geltungsbeginn“ widerspricht sich und dem Code

Modulkopf: Die Funktionen „gelten für Anzeigen nach 2020 und sagen für frühere Zeiten nichts (offen)“; der nächste Absatz: „für Anzeigen nach
dem 1. Jänner 2018“, frühere rechnen nach heutiger Fassung. Keine Funktion gibt wegen des Datums `.offen` aus. Außerdem gab es 2020 und 2021
Sonderbestimmungen mit Abweichungen von §§ 14 bis 16 (§ 21; erwähnt in § 19 Abs 7 ff der Vorfassung `LVB40042764`), die nicht gelesen sind.

Vorschlag: Ein Absatz: „Die Funktionen rechnen für jedes Datum ab 2000 nach der heutigen Fassung. Sie sind nur für Anzeigen ab 1. Jänner 2018
gedacht. Für 2020 und 2021 sind die COVID-19-Fristenregeln und die Sonderbestimmungen nach § 21 nicht berücksichtigt.“ Die Klammer
„§ 21 nicht im RIS-Text“ beim Inkrafttreten streichen oder begründen: Dass § 21 das Inkrafttreten regelt, ist nicht belegt.

### 6 (Klasse 2): Übergangsfrist: falsche Begründung, unbelegtes Datum, fehlende Voraussetzungen

* Docstring `uebergangsfristEnde`: Die Verschiebung sei unerheblich, „weil die Frist nur als verstrichen oder nicht verstrichen gelesen wird“.
  Gerade davon hängt am Fristende ab, ob sie verstrichen ist. Vorschlag: „Rechnerisches Ende; eine Verschiebung auf den nächsten Werktag ist
  nicht gerechnet.“
* „frühestes RIS-Datum (17. April 2002)“ (Befund, `uebergang_2002`): Das Datum steht in keinem der zwischengespeicherten Texte des Gesetzes.
  Vorschlag: Quelle mit Dokumentnummer nennen oder das Datum ausdrücklich als Rechenbeispiel ohne Beleg führen.
* § 19 Abs 2 gilt nur für bestehende Heime ohne spitalsrechtliche Bewilligung, gegenüber der Bezirkshauptmannschaft, und verlangt neben der
  Auflistung den Nachweis der bisherigen Nutzung. Dass die sechs Monate ab Inkrafttreten laufen, steht in Abs 2 nicht (anders Abs 4) und ist
  eine Lesart. Vorschlag: beides im Docstring und unter den Annahmen nennen.

### 7 (Klasse 3): Entfaltungssätze als Befunde und Schlüsselsätze

`verpachtung_nur_betrieb`, `zubau_geringfuegig`, `richtlinien_wesentlich_offen` und `uebergang_2002` entfalten nur die jeweilige Definition,
sind nicht als solche ausgewiesen und stehen in `## Befunde` bzw. in der Zeile `-- Modultabelle:`.

Vorschlag: Im Docstring „ausgewiesen (entfaltet die Definition)“ ergänzen; in der Modultabelle nur `untersagung_wochenende_offen`,
`baubeginn_erklaerung_ab_tag`, `baubeginn_vor_ablauf_nein` und `baubeginn_nach_ablauf_offen` führen.

### 8 (Klasse 4): Rechtsprechung „nicht abgefragt“

Modulkopf, `## Rechtsprechung` und `## Nicht modelliert`. Laut Prüfblatt wurde am 31. Dezember 2026 abgefragt (LVwG, VwGH, VfGH: je kein
Treffer). Vorschlag: Das so hinschreiben („Suche nach ‚Pflegeheimgesetz‘“), ohne daraus mehr zu folgern.

### 9 (Klasse 4): Grenztag des Beginns fehlt

Für `baubeginn` ist nur der 1. April und der 1. Juni geprüft, nicht der letzte Tag der Frist und der erste danach.
Vorschlag: `baubeginn` ohne Erklärung am 31. Mai 2027 `.nein` neben dem 1. Juni `.offen`.

### 10 (Klasse 4): Kopftexte

* Annahme 5: „eine Untersagung nach Fristablauf ist nicht vorgesehen und wird als `nein` gelesen“ ist unklar; `baubeginn` gibt bei
  `untersagt = true` ohne Erklärung immer `.nein`, unabhängig vom Zeitpunkt der Untersagung. Vorschlag: so sagen.
* Annahme 6: „Voreinstellung nur `offen`“; es gibt keine Voreinstellung. Vorschlag: streichen.
* `## Nicht modelliert`: „Abs 4 und 2 werden nicht gerechnet; nur die Frist des Abs 2 ist modelliert“. Vorschlag: „Abs 4 wird nicht
  gerechnet; von Abs 2 ist nur die Frist modelliert.“ Beim ersten Punkt „§ 15 Abs 1 und 2 …: die Unterlagen“ Abs 1 streichen, er ist
  modelliert.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 | Lesart beibehalten, in Annahme 3, Befund und Antwort mit dem Satz „bereits vor Ablauf“ begründet; Gegenlesart `untersagungNochGegenlesart` und Satz `untersagung_lesarten_verschieden` ergänzt. |
| 2 | `Anlass.zuUmbau` trägt eine `Wertung`; offener Fall in `zubau_geringfuegig`. |
| 3 | Antwort und Befund sagen, wer nach dem Text nicht genannt ist, und nennen § 18 Abs 1 lit b. |
| 4 | Annahme 7 ergänzt, Prüfblatt berichtigt. |
| 5 | Abschnitt „Geltungsbeginn“ neu gefasst; die Behauptung zu § 21 gestrichen. |
| 6 | Docstring berichtigt, Voraussetzungen und Lesart genannt; Datum mit `LVB40005801` belegt und als Annahme geführt. |
| 7 | Sätze als ausgewiesen gekennzeichnet, Modultabelle auf andere Sätze umgestellt. |
| 8 | Abfrage mit Ergebnis genannt. |
| 9 | 31. Mai 2027 `nein` in `baubeginn_nach_ablauf_offen`. |
| 10 | Kopftexte berichtigt. |
