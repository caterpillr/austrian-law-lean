# Semantische Prüfung: Nacharbeit `AustrianLawLean/TNG/Abgrenzung.lean` und `AustrianLawLean/Fragen/Teilzeitnutzung.lean`

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` gegen `NOR40279239` (FAGG § 1), `NOR40204682` (KSchG § 3), `NOR40126614` und `NOR40126617` (TNG §§ 1, 4), den Wortlaut der §§ 6, 8 bis 10 TNG im Kopf von `TNG/Ruecktritt.lean` und die Richtlinie 2008/122/EG (`eu-text-v1` sha256:3cd898c1…). Beide Module bauen. § 8 Abs 4 FAGG wurde nicht gelesen (nicht im Zwischenspeicher, RIS-Fenster geschlossen).

## Ergebnis zu den Schwerpunkten

1. **Z 9 FAGG als Wertung:** `faggAusgenommen`, `unterFagg` und `kschgRecht` entscheiden keinen offenen Fall still. Feststehend schlägt offen stimmt: fehlende Voraussetzung des § 3 ergibt `nein`, `faggSonst = false` macht `unterFagg` zu `nein`, `versVG = true` sperrt. Im Fall des § 3 Abs 5 KSchG wirkt Z 4 über `unterFagg` und `versVG` richtig (ja: `nein`, offen: `offen`).
2. **`gesamtende`:** richtig; die Verknüpfung in `endeFuerVertrag` (`nicht kschgRecht` oder `kschgVerdraengt`) ist für Verträge im Anwendungsbereich des TNG richtig, außerhalb nicht (Fund 1).
3. **Spannung:** Die Zitate aus Erwägungsgrund 3, Art 1 Abs 2 und Art 6 Abs 3 lit b stehen wörtlich in der Richtlinie. Die Aussage geht nicht über die Quelle hinaus.
4. **Fristdaten:** 1. Juni 2028 plus drei Monate ist der 1. September 2028 (92 Tage), plus 14 Tage der 15. September 2028 (Freitag, Tag 106). Zwölf Monate und 14 Tage: 15. Juni 2029 (Freitag, Tag 379, kein 29. Februar dazwischen). Abstand 273. Alles richtig, ebenso `beispiel_spaete_uebergabe`.
5. **Fragen:** Sachverhalte und Antworten tragen; eine Unschärfe (Klasse 4, Fund 7).

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/TNG/Abgrenzung.lean`, `endeFuerVertrag`:** Die Funktion prüft nicht, ob das TNG-Recht besteht (`tngRuecktrittsrecht v`), und gibt `tngEnde` auch für Verträge außerhalb des TNG als letzten Tag aus. Nachgerechnet: `endeFuerVertrag Begriffe.jahresvertrag hotelVerkauf true false .nein .nein 100 379` ergibt `.am 100`. Dieser Vertrag ist kein TNG-Vertrag, und `kschgRecht` ist `nein` (Z 4, FAGG-Geschäft): Es gibt weder ein Recht nach § 8 TNG noch nach § 3 KSchG, die Funktion nennt trotzdem einen letzten Tag. Besteht nur das KSchG-Recht, wird ebenso ein TNG-Ende eingemischt. Kein Satz deckt die Funktion ab, und die Beispiele verwenden nur `zehnJahre`. Abhilfe: eigener Ausgang (oder `Option`) für `tngRuecktrittsrecht v = false`, oder die Voraussetzung als Hypothese in den Typ, dazu ein Gegenbeispiel.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine weiteren Funde.

### Klasse 4 — Kleinere Unschärfen

2. **`Abgrenzung.lean`, `## Nicht modelliert`:** „Rücktritt nach § 3 Abs 5 … KSchG“ steht als nicht modelliert, `kschgRecht` rechnet Abs 5 aber über `gewOVerstoss` mit, und `tng_recht_ohne_kschg_in_geschaeftsraeumen` hat ihn als Hypothese. Dabei gilt ungenannt die Lesart des KSchG-Moduls, dass Abs 5 auch in den Geschäftsräumen greift (dort als offen beschrieben): `kschgRecht` ergibt dann `ja`.
3. **`Abgrenzung.lean`, `## Befunde`, dritter Punkt:** „ändert das Ende nur, wenn das KSchG-Ende nach dem TNG-Ende liegt“ sagen `gesamtende_offen_gdw` und `feststehend_schlaegt_offen`, nicht die angeführten `gesamtende_monoton` und `gesamtende_exakt`.
4. **`Abgrenzung.lean`, `## Wo die beiden Fristen auseinandergehen`:** „steht ihm das Rücktrittsrecht nach KSchG zwölf Monate und 14 Tage zu“ ohne die Bedingungen (Recht nach § 3 besteht, keine Verdrängung).
5. **`Abgrenzung.lean`, `## Rechnung (Lesarten)`:** „Für die Sätze genügt das, sie vergleichen Abstände“ trifft auf `gesamtende` und `endeFuerVertrag` nicht zu: Sie geben einen Tag aus. Liegt ein 29. Februar im Zeitraum, ist das KSchG-Ende einen Tag zu früh (im Docstring von `kschgEnde` vermerkt, hier nicht).
6. **`Abgrenzung.lean`, Kopf, Z 9:** Der Vorbehalt „soweit in § 8 Abs. 4 nicht anderes bestimmt ist“ wird zitiert, aber weder modelliert noch unter `## Nicht modelliert` genannt. Ob er für `unterliegen` in § 3 Abs 3 Z 4 KSchG etwas ändert, ist nicht geprüft.
7. **`Fragen/Teilzeitnutzung.lean`, `frage_verkaufsveranstaltung_urlaub`:** Die Antwort sagt, die Verdrängung sei „im Modell offen“; der Satz beweist nur `kschgRecht … = .ja` und enthält keine offene Verdrängung. Die Offenheit zeigt erst `frage_frist_ohne_informationen`.
8. **`Abgrenzung.lean`, `## Spannungen`:** Wortlaut der Richtlinie steht in ‚…‘; nach dem Hausstil gehört er in „…“.
9. **`TNG/Begriffe.lean`, `## Nicht modelliert`:** Der umgebaute Satz („Die Abgrenzung zum … Gesetz: § 1 Abs 2 Z 9 FAGG nimmt Verträge aus, die … fallen, und das Verhältnis zu § 3 KSchG stehen in …“) ist grammatisch verrutscht und steht unter „Nicht modelliert“, obwohl er auf Modelliertes verweist.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 0, Klasse 4: 8

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2: `endeFuerVertrag` prüft das TNG-Recht nicht | Ergebnis ist `Option Ausgang`; `none` außerhalb des TNG, mit Gegenbeispiel (Jahresvertrag). |
| § 3 Abs 5 KSchG unter „Nicht modelliert“ | Zeile berichtigt: `kschgRecht` übernimmt Abs 5 samt Lesart des KSchG-Moduls. |
| Falsche Sätze im dritten Befund | `gesamtende_offen_gdw`, `feststehend_schlaegt_offen` genannt und als ausgewiesen gekennzeichnet. |
| KSchG-Recht ohne Bedingungen | „treffen die übrigen Voraussetzungen des § 3 zu“ ergänzt. |
| 29. Februar in „Rechnung“ | Abschnitt sagt jetzt, dass das ausgegebene KSchG-Ende dann einen Tag vor dem Kalender liegt. |
| Vorbehalt § 8 Abs 4 FAGG | Unter „Nicht modelliert“ aufgenommen. |
| Frage 1: „Verdrängung offen“ | Antwort verweist auf die offene Wertung und die nächste Frage, die sie beweist. |
| Richtlinienwortlaut in ‚…‘ | Bleibt: `tools/zitate.py` prüft EU-Texte nicht gegen CELEX und meldet „…“ als nicht gefunden; Fundstelle mit Hash steht daneben. |
| Satz in `TNG/Begriffe.lean` | Neu gefasst. |
