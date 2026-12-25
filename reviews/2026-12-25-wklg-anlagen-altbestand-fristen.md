# Review: Wiener Kleingartengesetz, Anlagen, Altbestand, Gemeinschaft, Fristen (25. 12. 2026)

Gegenstand: `WKlG/Anlagen`, `Altbestand`, `Gemeinschaft`, `Fristen`, `Fragen/KleingartenAnlagen`. Zuerst eigene Antworten aus dem RIS-Text,
dann Vergleich mit dem Code. Inoffiziell, keine Rechtsauskunft.

Bestätigt: die Zitate der vier Modulköpfe (Vergleich ohne Leerraum), die wörtlichen Rechtssätze samt ECLI, die Abfrage „§14“ (0 Treffer),
die Grenzwerte beidseitig, die Fristenden 10. 6. und 5. 7. 2027 und 15. 3. 2037.

## Klasse 1

Keine verdrehte Ungleichung oder Rundungsrichtung.

## Klasse 2: sachlicher Widerspruch

1. `WKlG/Gemeinschaft.lean`, `stellplatzBewilligbar` (§ 7 Abs 3 Satz 7): Eine fehlende Stellungnahme ergibt `nein` (`stellplatz_beispiele`,
   `⟨true, .offen, true, false⟩`). Der Text sagt nur „Dem Antrag ist eine Stellungnahme … anzuschließen“ und nennt keine Rechtsfolge
   (AGENTS.md: eine solche Ordnungsvorschrift ist kein Ausschlussgrund). Behebung: `stellungnahme` nicht in die Entscheidung nehmen oder
   eigener Ausgang „Beilage fehlt“.
2. `WKlG/Fristen.lean`, `einwendungNachtraeglich` (§ 8 Abs 8): Jede Einwendung vor der Kenntnis ist `offen`. Satz 1 sagt aber „ab Einreichung“
   und „bis längstens drei Monate“; Satz 5 verschiebt nur den Lauf der Frist. Gegenbeispiele bei Einreichung 1. 3., Kenntnis 10. 3.:
   Einwendung 9. 3. ist `offen` statt `ja`; Einwendung 1. 2. (vor der Einreichung) ist `offen`, `Verfahren.einwendungRechtzeitigW` gibt dort `nein`.
3. `WKlG/Anlagen.lean`, `dachNachSatz2`: Die „Gegenlesart“ rechnet nur die Fläche zu und übergeht die Ausladung.
   `⟨200, 70000, 1000, 500⟩` (2 m Ausladung, 7 m²) ergibt `nichts`, obwohl Satz 2 die Überschreitung der 1,20 m zurechnet. Behebung: Ausladung
   mitrechnen oder `ungeregelt`, dazu ein Satz.

## Klasse 3: überzogen oder nicht mitbewiesen

1. `Anlagen.lean`, `lichtschacht`: Ist der Schacht größer als die Fensteröffnung, heißt es, der Text nenne kein Maß. Die Fenstergröße ist
   eines der „Maße“ des Satzes 2; es fehlt nur die Eingabe (Breite der Öffnung). Behebung: Docstring als Modellgrenze formulieren oder rechnen.
2. `Altbestand.lean`, `daemmungAnrechnung`: Ohne Bestand 1997 wird die ganze Dämmung als anzurechnen ausgegeben (Umkehrschluss). § 23 Abs 5
   sagt dazu nichts, und ergänzend gilt die Bauordnung (§ 1 Abs 2, nicht geprüft). Behebung: `none`.
3. `Fragen/KleingartenAnlagen.lean`, `frage_altbau`: „Fehlt nur der Abstand zum Weg, braucht es sie nicht“ gilt nur bis 250 m³ und 5,50 m
   (der Befund im Modul nennt das, die Antwort nicht).
4. `Fristen.lean`, `bescheidRechtzeitig` und `frage_unzustellbar`: `ja` bei Absendung innerhalb der Frist ist eine Lesart. Die Begründung
   („sonst rechtzeitige Zustellung“) trägt sie nicht: Am letzten Tag Abgeschicktes wäre per Post nicht mehr fristgerecht zugestellt worden.
   `versuch` heißt einmal Absendung, einmal Zustellversuch. Die Antwort „Nein“ nennt die Lesart nicht.

## Klasse 4: kleinere Unschärfen

1. `Gemeinschaft.lean`, `spaeterer_kanal_unerheblich` ist `rfl`, steht aber ohne Kennzeichnung in Modultabelle und Befund.
2. `Gemeinschaft.lean`, `entsorgung`: Für vorübergehend genutzte Flächen `none`, obwohl Abs 4 (Senkgrube, wenn keine Pflicht besteht) nicht
   auf die Kleingartengebiete beschränkt ist. `⟨none, _, _, true⟩` ergibt `kanal` ohne Straßenkanal.
3. `Anlagen.lean`, Kopf: § 15 Abs 2 alt erfasste Nebengebäude gar nicht (auch kein Öffnungsverbot), nicht bloß „nicht ausdrücklich ausgenommen“.
4. `Anlagen.lean`, Rechtsprechung: Von den 25 Treffern zu § 15 wurden laut Prüfblatt nur die 10 neuesten gelesen; der Kopf sagt das nicht.
5. Prüfblatt: § 21 Abs 2 (Beschwerderecht) hat für Parteien Wirkung; § 5 Abs 1 Satz 1 ist ein „müssen“, keine Sollgröße.

## Erledigung

| Fund | Maßnahme |
|---|---|
| K2.1 Stellungnahme | `stellplatzBewilligbar`: fehlende Stellungnahme ergibt `offen` statt `nein`. |
| K2.2 Einwendung vor Kenntnis | `einwendungNachtraeglich` rechnet wie `Verfahren.einwendungRechtzeitigW` mit Fristlauf ab Kenntnis: ab Einreichung `ja`, davor `nein`. |
| K2.3 `dachNachSatz2` | Ausladung über 1,20 m ergibt `nichtBerechnet`. |
| K3.1 Lichtschacht | neuer Ausgang `nichtBerechnet` mit richtiger Begründung. |
| K3.2 § 23 Abs 5 | ohne Bestand 1997 `none`. |
| K3.3 `frage_altbau` | Grenzen 250 m³ und 5,50 m genannt. |
| K3.4 Unzustellbarkeit | Tag des Zustellversuchs als Lesart ausgewiesen, auch in der Frage. |
| K4.1 `spaeterer_kanal_unerheblich` | als ausgewiesen gekennzeichnet, aus der Modultabelle. |
| K4.2 Kanal | `verlangt` nur bei vorhandenem Straßenkanal; `none` für vorübergehende Flächen begründet. |
| K4.3 Kopf § 15 Abs 2 | berichtigt. |
| K4.4 Rechtsprechung § 15 | alle 25 Treffer abgerufen; dazu `ECLI:AT:VWGH:2014:2013050169.X08` und `ECLI:AT:VWGH:2008:2005050316.X02` als Eingaben in `kellerOhneAnrechnung` (neu nach dem Review). |
| K4.5 Prüfblatt | §§ 5 und 21 berichtigt und im Kopf von `Gemeinschaft` genannt. |
