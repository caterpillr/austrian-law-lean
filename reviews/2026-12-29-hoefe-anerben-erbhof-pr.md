# Semantische Prüfung vor dem PR: Tiroler Höferechtsgesetz, Kärntner Erbhöfegesetz (29. 12. 2026)

Geprüft ohne Build und ohne RIS-Abruf: `AustrianLawLean/Hoefe/Gemeinsam.lean`, `KEHG/Erbhof.lean`, `THRG/Hoefe.lean`, `Fragen/HoefeErbe.lean`.
Die Erledigung in `reviews/2026-12-29-hoefe-anerben-erbhof.md` nennt zu Nr. 10 und 18 Änderungen, die in `Fragen/HoefeErbe.lean` fehlen.

## Klasse 1 (falsches Ergebnis)

1. `frage_nachtrag_kaernten` (Fragen Z. 43): „Grundstücke, die dem Hof dienen“ ist der Tiroler Wortlaut. KEHG § 22 Abs 1 Z 1 verlangt
   „gleichwertige Grundstücke“ oder die Erhaltung bzw. Steigerung der Leistungsfähigkeit. Ein nicht gleichwertiges, bloß dem Hof dienendes
   Grundstück ohne Steigerung befreit in Kärnten nicht.
2. `frage_kaernten_stundung` (Z. 28): „Nein“ gilt ohne Vorbehalt. Einigen sich die Miterben, sind fünf Jahre möglich (§ 13 Abs 1 Satz 1 und 3:
   nur „gegen den Willen“). Der Satz setzt `mangelsEinigung = true`, die Frage sagt das nicht.
3. `sofortFaelligW` (beide Gesetze): Ein minderjähriger Nachkomme, der auf dem Hof erhalten wird, bekommt `.ja`, wenn der Hof an Fremde geht.
   THRG § 23 Abs 1 Satz 2 („werden … nicht fällig“) und KEHG § 16 Abs 2 („können … nicht begehren“) sagen für die Dauer der Versorgung etwas
   anderes; § 22 Abs 3 bzw. § 13 Abs 3 heben nur die gewährte Frist auf. Weder Eingabe noch Annahme.

## Klasse 2 (irreführende Aussage oder fehlende Voraussetzung)

4. Tirol und Kärnten verschieden: THRG § 22 Abs 3 „werden … sogleich fällig“, KEHG § 13 Abs 3 „können die Abfindungsberechtigten … sogleich
   begehren“. `KEHG.sofortFaelligW` (Z. 124) und der Kopf `Gemeinsam` („macht die Ansprüche fällig“, Z. 21) geben den Tiroler Wortlaut für beide aus.
5. „Vor Ablauf“: Die Annahmen in `KEHG` (Z. 40) und `THRG` (Z. 38) sagen „am Tag vor dem Tag, an dem die Frist endet“. `sofortFaellig` und die
   Beispiele zählen den letzten Tag mit (`Datum.le`). Die Köpfe widersprechen dem Code und `Gemeinsam`.
6. Docstring von `angehoerige_nie_sofort` (KEHG Z. 182): spricht von Veräußerung an Fremde mit sofortiger Fälligkeit. Der Satz beweist das
   Gegenteil für Angehörige (`… true = false`).
7. `Gemeinsam` (Z. 104–105): Die zweite Übertragung durch den Angehörigen sei „im Wortlaut nicht geregelt“. Falsch: THRG § 25 Abs 3 („wohl aber
   für die Übertragung …“) und KEHG § 21 Abs 3 („wohl aber für die weitere Übertragung …“) regeln sie ausdrücklich.
8. `Gemeinsam` (Z. 32–33): Die Übergangsbestimmungen knüpften die Nachtragserbteilung auch „an den Erbfall nach diesem Tag“. Art 2 Z 2 Abs 2 THRG
   und § 24 Abs 3 KEHG knüpfen nur an die Übertragung (so richtig der Kopf `KEHG`).
9. Tausch: `THRG.nachtragPflicht` beansprucht § 25 Abs 1 bis 4, `verwendet` ist aber nur Z 1. Nach Abs 4 Z 2 unterbleibt die Nachtragserbteilung
   beim Tausch; das Modell sagt `.ja`, und „Nicht modelliert“ nennt den Tausch nicht. `KEHG` nennt Z 2 zugleich „Modelliert“ (Z. 27) und
   „Nicht modelliert“ (Z. 64). „Abs 1 bis 4“ bzw. „1 bis 3“ umfasst auch die nicht gerechnete Zwangsversteigerung.
10. `geltungsbereichW`: `.ja` ohne die Voraussetzung des § 1 Abs 1, dass der Verstorbene allein oder mit Ehegatte, Elternteil oder Kind Eigentümer
    war (Miteigentum mit einem Geschwister: Gesetz gilt nicht), und ohne Eingabe „gesetzliche Erbfolge“ (gewillkürt an Fremde: § 1 Abs 2 greift
    nicht). Die erste steht nirgends als Annahme.
11. Versorgung: § 23 Abs 1 schließt sie auch aus, wenn der Unterhalt „von anderer Seite“ erhältlich ist. `versorgungW` hat nur `selbsterhaltend`,
    kein Docstring nennt das. `frage_versorgung_tirol` (Z. 19–20) sagt „Ja“ zu „Ihr Sohn … 17“, ohne: Kind des Verstorbenen, Miterbe, ohne eigene
    Mittel und fremden Unterhalt.
12. Enkel (RS0124372: Verwandte in gerader Linie sind ausgenommen): Das Modell verdrahtet die Wortlaut-Lesart (`anFamilie`), ohne `.offen` und ohne
    Beispiel, das den Unterschied zeigt. Die Überschrift der Spannung (Weiterübertragung) passt nicht zum gezeigten Unterschied (Enkel).

## Klasse 3 (geringfügig)

13. `stundungZulaessigW` mit `antrag = .nein` gibt `.nein`; ohne Antrag entscheidet das Gericht über die Auszahlung nach billigem Ermessen
    (Satz 1), ein Aufschub ist damit nicht ausgeschlossen: eher `.offen`.
14. Versorgung: Der Verlust bei verweigerter Mithilfe (§ 23 Abs 1 Satz 3) fehlt unter „Nicht modelliert“.
15. `THRG` „Modelliert“: § 25 Abs 5 sei nicht modelliert, im nächsten Absatz steht das Erlöschen des Antragsrechts als gemeinsame Regel.

## Ohne Befund

Zehn Jahre ab Tod bzw. Volljährigkeit, drei Jahre ab Einverleibung und ab Rechtskraft, 500 Ar, Sechsfaches, Mehrbetrag samt Verbesserungen,
Todestag 1. 1. 1990, Fassungsgrenze 2019. Nachgelesen als „ohne Wirkung“: THRG § 28, KEHG § 20 und § 25: kein Einfluss auf die gerechneten Antworten.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Antwort nennt jetzt den Kärntner Wortlaut (gleichwertige Grundstücke, Erhaltung oder Steigerung der Leistungsfähigkeit). |
| 2 | Frage nennt jetzt, dass sich die Miterben nicht einigen; Antwort „Nein, nicht gegen den Willen der Berechtigten“. |
| 3 | `sofortFaelligW` (beide Gesetze) hat die Eingabe `versorgtAufHof`; ist sie wahr, `nein`. |
| 4 | Docstrings und Kopf trennen: Tirol „sogleich fällig“, Kärnten „sogleich begehren“. |
| 5 | Köpfe: „bis einschließlich zum Tag `frist`“. |
| 6 | Docstring von `angehoerige_nie_sofort` berichtigt. |
| 7 | Text berichtigt: § 25 Abs 3 und § 21 Abs 3 regeln die weitere Übertragung; nicht als eigene Rechnung modelliert. |
| 8 | Übergang knüpft nur an die Übertragung. |
| 9 | Eingabe `tausch`: bei Tausch `offen`; Abs 2 ausdrücklich nicht modelliert. |
| 10 | `geltungsbereichW` hat die Eingaben `eigentumAlleinOderFamilie` (sonst `nein`) und `gesetzlicheErbfolge` (sonst `offen`). |
| 11 | `versorgungW` hat die Wertung `vonAndererSeite`; die Frage nennt die Voraussetzungen. |
| 12 | Eingabe `weitereGeradeLinie`: `offen`; Überschrift der Spannung berichtigt. |
| 13 | Ohne Antrag innerhalb von drei Jahren jetzt `offen`. |
| 14 | Unter „Nicht modelliert“ ergänzt. |
| 15 | Kopf berichtigt: § 25 Abs 5 ohne eigene Funktion, Rechnung im gemeinsamen Modul. |
| Aussagen: `erbhof_flaeche_genau` | Satz ergänzt. |
| Aussagen: Fragen Nachtrag, Stundung, Versorgung | Fehlende Konjunkte (Mehrbetrag, Verwendung, 18. Geburtstag) ergänzt, siehe Nr. 1, 2, 11. |
