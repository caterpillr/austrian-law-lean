# Review: Kraftfahrliniengesetz, Haltestellen, Erlöschen, Pflichten, Berufszugang

Geprüft: `AustrianLawLean/KflG/{Haltestellen,Erloeschen,Pflichten,Berufszugang}.lean`, `AustrianLawLean/Fragen/Kraftfahrlinien.lean`, die
Änderungen in `KflG/{Betrieb,Konzession}.lean`. Verfahren: zuerst Gesetzestext und eigene Antworten ohne Blick auf den Code, dann Vergleich.
Kein Bau, kein Gate. RIS: Rechtssätze zu §§ 9, 29, 33, 38 erneut abgefragt, dazu § 9 VStG.

## Eigene Antworten (kurz)

Anrufsammeltaxi nach Betriebsschluss ja; Taxi anwerben nein; 20 cm mangelhaft; aufgelassen: Schild weg, außer Übergang (§ 33 Abs 1b); Tod mit
Anzeige: kein Erlöschen, aber Fortbetrieb ohne Verkehrsleiter befristet; Verkauf: § 28 Abs 3 nennt ihn nicht (zuerst ‚nein‘, das ‚nicht
geregelt‘ des Modells ist vertretbar); Agentur nach drei Monaten nur wegen Verstößen gegen die VO (EU) 181/2011; nach zwei Wochen ohne
gescheiterte Einigung nein; 24 Stunden nicht anzeigepflichtig; 200 Tagessätze nicht zuverlässig; GmbH braucht Verkehrsleiter.
Grenzen: 240 cm erfüllt, darüber offen; § 28 ab Beginn des Rechts sechs, höchstens neun Monate; § 35 Abs 4 Wochenende offen; § 40 Abs 3 erst
nach Ablauf der drei Monate; Ende Februar samt Schaltjahr; § 9 Abs 2 verneint nur; § 39 Taxi nur ausnahmsweise mit Bewilligung; § 47 Abs 8
sagt zu anderen Personen nichts.

## Klasse 1: falsches Ergebnis oder Widerspruch

1. **`Pflichten.beschwerdeZulaessig`, `frage_beschwerde_ohne_antwort`: Voraussetzung des Abs 1 fehlt.** § 32b Abs 2 betrifft „Eine Beschwerde
   gemäß Abs. 1“, also nur „wegen behaupteter Verstöße gegen Ge- oder Verbote, die sich aus der Verordnung (EU) Nr. 181/2011 ergeben“. Das
   Modell sagt für jede Beschwerde `ja`, die Frage (‚wegen einer Busfahrt beschwert‘) ebenso. Vorschlag: Eingabe
   `verstossGegenVO181 : Wertung`, in Frage und Antwort nennen.
2. **`Erloeschen.weiterfuehrungOhneVerkehrsleiter`: Verlängerung anders gerechnet als angenommen.** Die Annahme sagt, die drei Monate liefen vom
   rechnerischen Ende der sechs; gerechnet wird `plusMonate (6 + v)` ab Beginn. Beginn 31. 8. 2026: sechs Monate enden am 28. 2. 2027, drei
   weitere am 28. 5. 2027; das Modell sagt am 31. 5. 2027 noch `ja`. Vorschlag: gestuft rechnen (oder Annahme ändern), Monatsende-Beispiel.

## Klasse 2: offene Lesart im Code entschieden, fehlende Bedingung

3. **`Haltestellen.erneuerungRechtzeitig`: Wochenende fest verschoben.** Weder Text noch Rechtssatz ordnen das für „Spätestens ein Jahr nach …“
   an; § 28 und § 32b im selben Paket geben dort `offen`. `erneuerung_grenzen` sagt für den 16. 3. 2026 `ja`. Vorschlag:
   `Ende.aus` rechnerisch/verschoben, 15. und 16. 3. 2026 `offen`.
4. **`Pflichten.beschwerdeZulaessig`: „zu keiner Einigung gekommen“ als ‚Einigung gescheitert‘.** Wörtlich liegt auch nach zwei Wochen keine
   Einigung vor. Die engere Lesart ist plausibel (sonst liefe die Dreimonatsalternative leer), steht aber nicht unter `## Annahmen`;
   `frage_beschwerde_zu_frueh` antwortet fest ‚Nein‘. Vorschlag: Lesart mit Gegenlesart nennen, `Wertung` oder Antwort einschränken.
5. **`Berufszugang.zuEntziehen`: gesetzte Frist genügt.** § 8 Abs 3 verlangt „trotz angemessener Fristsetzungen … nicht mehr erfüllt“; auch eine
   noch laufende Frist ergibt `ja`. Vorschlag: Eingabe ‚Fristen fruchtlos abgelaufen‘.
6. **`weiterfuehrungOhneVerkehrsleiter` vermischt § 28 Abs 1 und 2.** Abs 2 gilt nur für den geschäftsunfähigen Inhaber, „der die Funktion des
   Verkehrsleiters innehatte“, und verlängert „um drei Monate“, Abs 1 „um höchstens drei Monate“ für natürliche Personen. Weder Fall noch
   Voraussetzung sind Eingabe. Vorschlag: Anlass als Eingabe oder Annahme im Docstring.
7. **`frage_tod_fortbetrieb`: Antwort unvollständig.** Ohne Verkehrsleiter endet das Fortbetriebsrecht nach sechs (höchstens neun) Monaten
   (§ 28 Abs 1); das gehört in die Antwort.

## Klasse 3: überzogen

8. **`Pflichten`, Befund ‚haftet nur für Strafen der Beschäftigten in den genannten Rollen‘.** Abs 8 schweigt zu anderen (so auch `none` im
   Code); § 9 Abs 7 VStG lässt juristische Personen auch für Strafen der Vertretungsorgane und verantwortlichen Beauftragten haften.
   Vorschlag: ‚Abs 8 nennt nur Lenker und Verkehrsleiter‘.
9. **`Haltestellen.uebergang_schuetzt_zeichen` (‚was immer sonst vorliegt‘).** Gemeint ist der Übergang, der den bisherigen Unternehmer
   entlastet; wird die übergegangene Haltestelle später beim Nachfolger aufgelassen, muss dieser entfernen. Vorschlag: Parameter und Docstring
   auf den bisherigen Unternehmer beziehen.

## Klasse 4: kleinere Unschärfen

10. `fortbetrieb_wochenende`: Docstring ‚Samstag‘, der 14. 9. 2025 ist ein Sonntag.
11. `Berufszugang.strafeZaehlt`: 0 Monate und 100 Resttage ergeben `false`; Resttage begrenzen oder Dauer in Monaten und Tagen abfangen.
12. `Pflichten.Ereignis.stoerung` rechnet in ganzen Stunden: 24 Stunden 30 Minuten sind „mehr als 24 Stunden“. Minuten verwenden.
13. `Pflichten`, ‚Nicht modelliert‘: § 42 Abs 2 (Durchschrift der Unfallanzeige) fehlt. `Haltestellen`: § 38 Abs 1 Satz 3 (Rufbushinweis auf
    dem Zeichen) fehlt; `zeichenPruefung` sagt auch ohne ihn `entspricht`.
14. `Erloeschen`: Überschrift `## Geltungsbeginn` doppelt; VwGH 2011/03/0102 erging zur damaligen Rechtslage und sollte so bezeichnet sein.
15. `verkehrAufrechtzuerhalten true = false` gilt nur für den enthobenen Teil (§ 24 Abs 2); im Docstring nennen.
16. `Pflichten`, ‚Rechtsprechung‘: Die Wortsuche in „…“ gehört in ‚…‘. Die RIS-Wortsuche mit Entscheidungstexten hat zu §§ 28, 34, 39 Treffer
    (10, 5, 10), die niedrigeren Zahlen im Prüfblatt decken sie nicht; ‚Entscheidungstexte nicht gelesen‘ vermerken.

## Ohne Befund

Stichtage der `…Am`- und Datumsfunktionen (vor Fassungsbeginn `none`; bei §§ 32b, 28, 35 zählt das Anlassdatum). Beide Zitate in »…«
(2006/03/0014, 2012/03/0128) stimmen mit den Rechtssätzen überein; die Zusammenfassungen zu 2002/03/0157 und Ra 2016/03/0116 gehen nicht über
den Wortlaut hinaus. Normabfragen zu §§ 9, 33, 29, 38: 1, 2, 11, 1 Treffer wie im Prüfblatt. Nachgelesen: § 26 (ohne Wirkung, bestätigt),
§ 8a (Muster und Seriennummern), § 36 (hat Regeln, als ‚nicht modelliert‘ richtig geführt). Nicht geprüft: Art 6 VO (EG) Nr. 1071/2009 zu § 9.

## Erledigung

| Nr. | Was geschah |
|---|---|
| 1 | Behoben: `beschwerdeZulaessig` hat die Eingabe `verstossGegenVO181 : Wertung`; Frage und Antwort nennen die VO (EU) Nr. 181/2011. |
| 2 | Behoben: gestuft gerechnet; Satz `fortbetrieb_monatsende`. |
| 3 | Behoben: `erneuerungRechtzeitig` gibt zwischen rechnerischem und verschobenem Tag `offen`; Annahme und Beispiele angepasst. |
| 4 | Lesart mit Gegenlesart unter `## Annahmen`; `frage_beschwerde_zu_frueh` nennt die Annahme. |
| 5 | Behoben: Eingabe `fristenFruchtlosAbgelaufen`. |
| 6 | Behoben: Eingabe `Weiterfuehrung` (Abs 1 oder Abs 2); beim Sachwalter nur null oder drei Monate. |
| 7 | Antwort ergänzt. |
| 8 | Befund und Docstring auf den Wortlaut des Abs 8 beschränkt. |
| 9 | Docstrings auf den bisherigen Unternehmer bezogen. |
| 10 | Berichtigt (Sonntag). |
| 11 | `zuverlaessigAm` gibt bei mehr als 30 Resttagen `none`; Feld dokumentiert. |
| 12 | Dauer der Betriebsstörung in Minuten. |
| 13 | Beide Stellen unter ‚Nicht modelliert‘, `zeichenPruefung` nennt die Grenze. |
| 14 | Überschrift zusammengeführt; Entscheidung als ‚zur damaligen Rechtslage‘ bezeichnet. |
| 15 | Im Docstring genannt. |
| 16 | Anführung geändert; vermerkt, dass die Entscheidungstexte nicht gelesen sind (offen). |
