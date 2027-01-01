# Review: Vlbg Schulerhaltungsgesetz, Beiträge und Beitragsverfahren (2027-01-01)

Gesetzesnummer 20000206. Dateien: `VlbgSchulerhaltungsG/Beitraege.lean` (B), `VlbgSchulerhaltungsG/Verfahren.lean` (V), `Fragen/VlbgSchulerhaltung.lean` (F). Klassen: 1 = falsches Ergebnis für eine Person, 2 = falsche Behauptung in Kommentar/Kopf, 3 = Wortlaut/Kleinigkeit. Mit `#eval` geprüft: Nr. 1, 4, 8, 9.

## Funde

1. **Klasse 1, V `faellig`.** § 22 Abs 4 Satz 2: „Wenn rechtzeitig Einwendungen erhoben werden, tritt die Fälligkeit nach Ablauf von sechs Wochen ab schriftlicher Einigung oder vom Tag der Rechtskraft der Entscheidung der Bildungsdirektion ein.“
   Es gibt keine Eingabe für Einwendungen; nach 42 Tagen kommt immer `ja`, auch wenn die Gemeinde rechtzeitig Einwendungen erhoben hat. Kopf („bleibt offen“) und `@key p22/abs4` („§ 22 Abs 4“) behaupten mehr. Abhilfe: Einwendungen als Eingabe, dann `offen` (oder Ende ab Einigung/Rechtskraft).
2. **Klasse 1, F Frage 2.** § 22 Abs 1: „Schulerhaltungsbeiträge für das vergangene Kalenderjahr“. Die Frage „Müssen wir auch im Jahr 2026 noch einen Anteil zahlen?“ wird mit „Nein“ beantwortet. Im Jahr 2026 wird aber das Kalenderjahr 2025 abgerechnet und bezahlt, nach dem Modell mit der 15. Rate. Richtig: „für das Abrechnungsjahr 2026“. Außerdem setzt „beteiligt sich seit 2010“ nicht voraus, dass der Aufwand 2010 entstanden ist. § 21 Abs 4 („über die Beitragspflicht abweichend … entscheiden“) und § 20 Abs 7 (Vereinbarung) fehlen in der Antwort.
3. **Klasse 1, V `anspruchVerfallen`, `faellig`; F Frage 3.** § 20 Abs 7: „Besteht keine derartige Vereinbarung, dann richtet sich die Beitragsleistung nach den Vorschriften der §§ 21 und 22.“ Bei rechtsgültiger Vereinbarung ist diese maßgebend; trotzdem liefert das Modell Verfall und Fälligkeit nach § 22, ohne Eingabe oder ausgewiesene Annahme. `betriebsanteil`/`investitionsanteil` nutzen `massgeblich` ebenfalls nicht (bei B im Kopf erwähnt, in V und Frage 3 nicht).
4. **Klasse 1, V `faelligkeitEnde`.** § 22 Abs 4 Satz 1: „werden nach Ablauf von sechs Wochen vom Tag der Zustellung der Zahlungsaufforderung fällig“. Verwendet wird `Fristfunktion.handlung r`, obwohl an diesem Ende keine Handlung vorzunehmen ist (Art 5 EuFrÜb verlangt sie). Mit `.zivilrecht` und Zustellung 25.3.2027 (Ende 6.5., Feiertag) ist am 7.5. `nein`, mit `.keine` `ja`. Nach AGENTS.md: `zeitablauf` mit Gegenlesart oder `offen`.
5. **Klasse 1, B `betriebsanteil`/`investitionsanteil`.** § 21 Abs 1: „Bei öffentlichen Pflichtschulen, die von Gemeinden oder Gemeindeverbänden erhalten werden“. Für Schulen des Landes (§ 2 Abs 2 lit b: Berufsschulen, Landes-Sonderschulen) wird trotzdem gerechnet. Weder Eingabe noch Annahme im Kopf; auch „Nicht modelliert“ nennt die Grenze nicht.
6. **Klasse 1 (nach AGENTS.md, offene Lesart), B `raterAbrechnungsjahr`.** § 21 Abs 3 Satz 2: „in den ersten 15 Jahren nach Entstehung des Investitionsaufwandes“. Für das Entstehungsjahr und das 15. Folgejahr liefert das Modell eine feste Zahl bzw. null statt `offen`. Die Lesart ist benannt, aber kein Satz zeigt den Unterschied zur Gegenlesart an einem Beispiel.
7. **Klasse 2/1, V `bekanntgabeRechtzeitig`/`anspruchVerfallen`.** § 22 Abs 1: „mittels schriftlicher Zahlungsaufforderung“; „Die Zahlungsaufforderung hat die Höhe des Schulerhaltungsbeitrages, den Aufteilungsschlüssel, einen Hinweis auf die Fälligkeit und eine Belehrung … zu enthalten.“ Geprüft wird nur der Tag: Eine mündliche Mitteilung gilt als „nicht verfallen“. Form und Inhalt fehlen als Eingabe und unter „Nicht modelliert“, der `@key p22/abs1` deckt sie dennoch.
8. **Klasse 3, V.** `bekanntgabeRechtzeitig .keine 2026 ⟨2026,6,1⟩ = ja`: vor Ablauf des Kalenderjahres sagt der Text nichts zu („Binnen zwei Monaten nach Ablauf“).
9. **Klasse 3, B `kopfquoteAnteil`.** Unmögliche Eingabe nicht abgefangen: 500 Schüler der Gemeinde von 400 ergibt 12 500 Euro bei 10 000 Euro Aufwand. Ebenso `raterAbrechnungsjahr 1990 2000 = true`, obwohl § 36 Abs 1 dafür die alte Fassung anordnet (nur `investitionsanteil` sperrt).
10. **Klasse 2, B.** Satzzählung § 20 Abs 4: „Abschreibungen vom Anlagewert …“ ist Satz 3 (Kopf: „Satz 2“), „Einnahmen bzw. Zuwendungen …“ ist Satz 4 (`betriebsaufwandNetto`: „Satz 3“).
11. **Klasse 2, B `Anteil.nenner`.** „Schülerzahl; bei Raten 45“: Bei `investitionsanteil` ist der Nenner 45 mal Schülerzahl (Beispiel 18000). Der Kopf nennt beim Beispiel „Nenner 15“, der Code 45.
12. **Klasse 2/3, F Frage 3.** „Das ist offen“ steht nur in der Prosa; der Satz beweist je Regel `ja` bzw. `nein`, kein `offen`.
13. **Klasse 3.** F Frage 1: „Ja“ auf eine „Wie viel“-Frage; die Voraussetzungen „verumlagbar, um Einnahmen gekürzt“ und Schule einer Gemeinde fehlen. V Kopf: ‚Monatsende‘ steht in „…“, ist aber kein Normzitat. B: Name `raterAbrechnungsjahr` (gemeint: Raten). B „Befunde“: „ohne Schüler im Nenner `none`“ gilt nicht für nicht beitragspflichtige Gemeinden und nach dem 15. Jahr. B: Die Jahressperre `< 2021` ist mit der § 20-Fassung begründet, gerechnet wird aber § 21 (gilt seit 2019); vorsichtig, kein falsches Ergebnis.
14. **Klasse 2, V `faellig` (während des Reviews hinzugekommene Änderung).** Die Sperre `offen` greift nur bei Zustellung vom 22.3. bis 30.4.2020. Bei Zustellung z. B. am 1.3.2020 läuft die Sechswochenfrist (bis 12.4.) ebenfalls in diesen Zeitraum, liefert aber ein festes Ergebnis. Die Begründung „wurden Fristen … gehemmt“ ist ohne Fundstelle und laut Kopf selbst nicht geprüft.

## Eigene Antworten (vor dem Lesen der Lean-Dateien) gegen das Modell

- (a) 10 000 / 400 x 100 = 2 500 Euro: stimmt überein.
- (b) Aufwand 2010: Für das Abrechnungsjahr 2026 keine Rate (2011 bis 2025; Gegenlesart 2010 bis 2024): stimmt. Aber die Zahlung *im* Jahr 2026 (für 2025) enthält noch die letzte Rate: Frage 2 weicht ab (Nr. 2).
- (c) Frist für 2026 endet Sonntag 28.2.2027; 1.3. nur bei Verschiebung rechtzeitig (offen): stimmt. Einwendungsfrist bei Zustellung 1.3.: 1.4.2027 (nicht modelliert, so ausgewiesen). Sechs Wochen: Ende 12.4., fällig ab 13.4.: stimmt, ausser bei Einwendungen (Nr. 1).
- Grenztage und Ausnahmen: 31.12.1997/1.1.1998 (§ 36 Abs 1) und Gemeindeverbands-Ausnahme/lit b (als Eingabe) stimmen; 1. Februar nur als Eingabe (ausgewiesen); Vereinbarung nur teilweise (Nr. 3); Schule des Landes fehlt (Nr. 5); § 21 Abs 4 ausgewiesen, in Frage 2 nicht genannt.
- Fehlende Schülerzahl: 0 im Nenner ergibt `none`, richtig. Bei Verschiebung als Parameter gibt das Modell nirgends „nein“, wo nur die Regel offen ist; „nein“ trotz Schweigens bzw. anderer Regel: Nr. 3, 4; `ja` trotz Einwendungen: Nr. 1.

## Erledigung

Die Module wurden neu gefasst (`VlbgSchulerhaltungsG/Beitraege.lean`, `Verfahren.lean`, `Fragen/VlbgSchulerhaltung.lean`).

| Nr. | Erledigung |
|---|---|
| 1 | Behoben: `Einwendungen` als Eingabe, Fälligkeit nach Einigung oder Rechtskraft. |
| 2 | Behoben: Frage gestrichen; Randjahre der Raten `offen`. |
| 3 | Behoben: `nachGesetz` in `anspruchVerfallen`, `faellig`, `kopfquote`. |
| 4 | Behoben: keine Verschiebung von Hand; Zeitablauf mit benannter Gegenlesart. |
| 5 | Behoben: `Erhalter`, Land ergibt `none`. |
| 6 | Behoben: `rateFaellt` ist im Entstehungs- und 15. Jahr `offen`. |
| 7 | Behoben: `Aufforderung` mit Schriftform und Inhalt. |
| 8 | Behoben: vor Jahresende `offen`. |
| 9 | Behoben: unmögliche Zahlen `none`. |
| 10 | Behoben: Satzzählung aus dem Kopf entfernt. |
| 11 | Behoben. |
| 12 | Behoben: Antwort und Satz beide `offen`. |
| 13 | Behoben: Fragen neu gefasst, `raterAbrechnungsjahr` ersetzt, Jahresgrenze 2019 begründet. |
| 14 | Behoben: Wartezeit ohne Sperre; Einwendungsfrist im Fenster `offen`. |
