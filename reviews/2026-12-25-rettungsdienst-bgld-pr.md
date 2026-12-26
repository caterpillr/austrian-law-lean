# Review: Burgenländisches Rettungsgesetz 2024 vor dem PR, `BgldRDG/Kosten`, `BgldRDG/Strafen`, `Fragen/Rettungsdienst4` (25. 12. 2026)

Inoffiziell, keine Rechtsauskunft.

Unabhängige Gegenprüfung nach dem Skill `semantische-pruefung`. Gelesen: §§ 13, 20 und 21 (`LBG40026282`, `LBG40026289`,
`LBG40029852`), aus der Gesamtfassung vom 25. 12. 2026 die §§ 1 bis 7, 9, 10, 12 bis 21, danach die drei Dateien. Kein RIS-Abruf,
kein Lean-Build. Die Signaturzeilen zeigten einzelne Beispielergebnisse schon vor dem Vergleich.

## Eigene Antworten aus dem Text

* Kosten: Ohne besondere gesetzliche Bestimmung oder Vereinbarung trägt sie, zu wessen Gunsten der Rettungseinsatz erfolgt ist. Gibt
  es keinen Begünstigten, ist nichts geregelt.
* Strafe: Ab 1. 7. 2024 bis 2 200 Euro durch die Bezirksverwaltungsbehörde, außer die Tat ist gerichtlich strafbar. Auch der Versuch
  ist strafbar. Z 1 und Z 2 nennen nur den örtlichen und überörtlichen Rettungsdienst.
* Grenztage: 30. 6. 2024 nach diesem Gesetz nicht geregelt, 1. 7. 2024 erfasst. Fristenden mit Feiertagen kommen in den modellierten
  Stellen nicht vor (die Vier-Wochen-Frist des § 16 Abs 5 ist als nicht modelliert ausgewiesen).

Geltungsbeginn, Grenztage, Höchstbetrag, Vorrang der gerichtlichen Strafbarkeit und der Versuch (als Teil von `erfuellt`, ausgewiesen)
stimmen mit dem Text überein.

## Befunde

### Klasse 2

1. `Fragen/Rettungsdienst4.lean`, zweite Frage. Die Frage setzt voraus, dass „niemand einzeln begünstigt war“. Das Beispiel gibt aber
   `zuGunsten := .offen` ein und antwortet ‚Offen‘; die Antwort sagt selbst, ob jemand begünstigt ist, sei offen. Mit dem Sachverhalt
   der Frage (`.nein`) liefert `Kosten.ergebnisAm` `nichtGeregelt`. Abhilfe: `.nein` und `nichtGeregelt` (‚Nicht geregelt‘), oder die
   Frage so stellen, dass offen ist, ob jemand begünstigt war.

### Klasse 3

2. `Fragen/Rettungsdienst4.lean`, erste Frage (und alle drei Fragen). Das „Ja“ beruht auf `besondereRegelung := false`, was die Frage
   nicht als Sachverhalt nennt. Ein Laie liest: Wer stürzt, zahlt. Ob Gesetze (etwa der Sozialversicherung) oder Vereinbarungen die
   Kosten anders regeln, ist nicht geprüft. Außerdem nennt keine Frage das Burgenland. Abhilfe: „im Burgenland“ in die Fragen; die
   Antwort mit „Ja, wenn kein anderes Gesetz und keine Vereinbarung den Ersatz regelt“ beginnen.
3. `BgldRDG/Kosten.lean`, `## Nicht modelliert`; § 3 Abs 1 Z 3. Das Gesetz selbst hat eine zweite Kostenregel: Bei Veranstaltungen ist
   das Personal samt Einrichtungen erforderlichenfalls auch an Ort und Stelle „auf Kosten des Veranstalters“ bereitzustellen. Sie fehlt
   im Modul (die Bestimmung galt in der Vorbereitung als ohne Einfluss). Abhilfe: unter `## Nicht modelliert` nennen und sagen, ob sie
   als besondere Regelung einzugeben ist.
4. `BgldRDG/Kosten.lean`, `Lage.ergebnis`; § 13 Satz 2. Die Kostenpflicht gilt für die „Aufwendungen des Rettungseinsatzes“, die
   Ausnahme spricht vom „öffentlichen Rettungsdienst“. Diese Voraussetzung ist weder Eingabe noch ausgewiesene Annahme: Bei einem
   bloßen Krankentransport (§ 2 Z 3; § 13 Satz 1 nennt den Transport eigens) oder einer Leistung des besonderen Rettungsdienstes
   (§ 9) antwortet das Modell mit `zuGunsten := .ja` ohne Weiteres `kostenpflichtig`. Ob Satz 2 diese Fälle erfasst, ist eine
   Wortlautfrage. Abhilfe: im Kopf und am Doc-Kommentar die Annahme ‚Rettungseinsatz des öffentlichen Rettungsdienstes‘ nennen oder
   sie als Wertung eingeben.
5. `BgldRDG/Kosten.lean` (`besondere_regel_vorrang`, `kein_nutzen_nicht_nein`) und `BgldRDG/Strafen.lean`
   (`nichtGeregelt_vor_inkrafttreten`, der Sache nach auch `gericht_geht_vor_bgld_rettung`). Die Sätze entfalten nur die Definition,
   stehen aber als Befunde und in der Modultabelle, ohne als solche ausgewiesen zu sein (AGENTS.md, ‚Namen, Überschriften und
   Befunde‘). Die Modultabelle von `Kosten` nennt außerdem `ergebnisAm`, eine Definition. Abhilfe: in den Doc-Kommentaren als
   Entfaltung der Definition kennzeichnen und aus der Satzspalte nehmen bzw. dort durch eine solche Kennzeichnung ergänzen.

### Klasse 4

6. `BgldRDG/Kosten.lean`, Befund ‚Schweigen ist nicht nein‘ und Doc-Kommentar von `kein_nutzen_nicht_nein`. `zuGunsten` bezieht sich
   laut Feld auf die Person, die zahlen soll; `.nein` heißt also ‚diese Person ist nicht begünstigt‘, nicht ‚es gibt keinen
   Begünstigten‘. „Keine Kostenpflicht; … ‚nicht geregelt‘“ sagt zudem mehr als der Ausgang. Abhilfe: „Ist die Person nicht
   begünstigt, legt § 13 ihr keine Kosten auf; das Modell sagt ‚nicht geregelt‘.“
7. `BgldRDG/Strafen.lean`, Doc-Kommentare von `einsatzBehindert` und `hilfeMissbraeuchlich`. Die Einschränkung von § 20 Abs 1 Z 1 und
   Z 2 auf den örtlichen oder überörtlichen Rettungsdienst fehlt (nur im Zitat im Kopf). Der besondere Rettungsdienst (§ 9) ist in
   diesen Ziffern nicht genannt.
8. `BgldRDG/Strafen.lean`, `Tat.ergebnis`. `erfuellt = .offen` mit `gerichtlichStrafbar = .ja` gibt `gerichtlichStrafbar`, die
   Verfeinerung `erfuellt = .nein` dagegen `keinTatbestand`: nicht monoton, ohne `Verfeinerbar`. In beiden Fällen gibt es keine
   Verwaltungsstrafe nach diesem Gesetz.
9. Hausstil: Eigene Wörter stehen noch in „…“ (etwa ‚nicht geregelt‘, ‚kostenfrei‘, ‚nein‘, ‚straflos‘ in den Köpfen und
   Doc-Kommentaren beider Module); vorgesehen ist ‚…‘.
10. `BgldRDG/Kosten.lean` verwendet § 21 Abs 1, nennt aber dessen Dokumentnummer nicht; `stand/BgldRettG-20001447.json` führt bei
    § 21 nur `Strafen.lean`. Die Vergleiche mit Salzburg § 4a Abs 2 und Vorarlberg § 8 Abs 4 stehen ohne Dokumentnummer und
    Fassung (Vorarlberg im Zwischenspeicher bestätigt, `LVB40003793`; Salzburg nur in einem älteren Fassungsdokument, `LSB12013994`).

## Stichprobe der als ohne Einfluss eingestuften Bestimmungen

Neu gelesen: § 3 (Einfluss auf Kosten, Befund 3), § 9 samt § 2 Z 6 (Reichweite von § 13 und § 20, Befunde 4 und 7), § 12 (bestätigt
ohne Einzelkostenersatz; Sonderausgaben nach Abs 3 treffen Land und Gemeinden).

Ergebnis: kein Befund der Klasse 1, 1 der Klasse 2, 4 der Klasse 3, 5 der Klasse 4.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Behoben: Frage 2 fragt nach ungeklärter Begünstigung. |
| 2 | Fragen nennen das Burgenland, Antwort 1 nennt den Vorbehalt. |
| 3 | § 3 Abs 1 Z 3 unter ‚Nicht modelliert‘. |
| 4 | Annahme im Kopf von `Kosten`. |
| 5 | Sätze ausgewiesen, `ergebnisAm` aus der Satzspalte. |
| 6, 7 | Wortlaut berichtigt. |
| 8 | Bleibt: beide Zweige ergeben keine Verwaltungsstrafe; `Verfeinerbar` ist nicht angebunden. |
| 9, 10 | Teilweise berichtigt; kleinere Formfragen bleiben. |
