# Review Praxisfall 34: Höchstbetrag des Kinderzuschusses (ASVG § 207, Analogie B-KUVG § 105)

Ohne Mutationstest. Gebaut: `Praxisfaelle.ASVGKinderzuschuss` und `BKUVG.Versehrtenrente` (`--wfail`, grün). Pfade sind relativ zu `AustrianLawLean/`, soweit nicht anders angegeben.
Anzahl: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 4.

## Befunde

### Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine.

### Klasse 2 (direkter Widerspruch, rotes Gate)

1. **Modul nicht eingebunden** (`Praxisfaelle/ASVGKinderzuschuss.lean`). `python3 tools/module_erzeugen.py --pruefen` scheitert: Der Import fehlt in `AustrianLawLean.lean`, die Zeile in `site/module.md`. Der Gesamtbau erfasst das Modul so nicht. Richtig: `python3 tools/module_erzeugen.py` ausführen und beide Dateien mitnehmen.
2. **„Der Spruch spricht zu § 207 ASVG Beträge zu“** (`BKUVG/Versehrtenrente.lean`, Kopf, „Praxis (Nachtrag)“). OGH 10 Ob S 314/01a nennt § 207 nirgends, weder im Spruch noch in den Gründen. Dass die Beträge auf § 207 ASVG beruhen, ist eine Einordnung des Moduls. Richtig: „Der Spruch spricht in einer Unfallversicherungssache nach dem ASVG Beträge zu; § 207 nennt er nicht“.

### Klasse 3 (überzogen oder Wesentliches fehlt)

3. **Die stärkere Entscheidung fehlt** (`Praxisfaelle/ASVGKinderzuschuss.lean`, Kopf und „Ergebnis“; `BKUVG/Versehrtenrente.lean`, „Praxis“). Dieselbe Suche (19 Treffer) liefert auch OGH 17. 8. 2006, 10 Ob S 113/06z (ECLI:AT:OGH0002:2006:010OBS00113.06Z.0817.000). Der OGH fasst dort den Spruch selbst neu und spricht für zwei Kinder zu: »im Betrag von EUR 101,28 zuzüglich Kinderzuschuss von je EUR 60,77 monatlich« (ab 1. 1. 2003 je EUR 61,07). Zusammen sind das 121,54 Euro, also mehr als 76,31 Euro. Mit einem gemeinsamen Höchstbetrag geht das nicht. Die Rechnung braucht weder ein Vierzehntel noch die Annahme einer unveränderten Rente, und sie betrifft die Euro-Fassung mit demselben Betrag wie heute (§ 207 Abs 1 ASVG, `NOR40021970`). Nebenbei passt 101,28 als 20 v. H. zu einer Rente von 506,40 und 60,77 als 10 v. H. von 607,68 (eigene Rechnung, die Rente steht nicht in der zitierten Stelle). Damit sind die Sätze, für die heutige Fassung gebe die Praxis nichts her (Kopf: „für 76,31 Euro … und für die heutige Fassung beider Normen entscheidet die Praxis von 1985 bis 1995 die Auslegung nicht“), zu eng gefasst. Richtig: 113/06z als zweiten, tragfähigeren Teil des Praxisfalls aufnehmen (Satz etwa `2 * 6077 > 7631`), ebenso nur als Praxis, nicht als Rechtssatz; die Gründe vorher auf eine Aussage zur Obergrenze lesen. Keine Namen der Kinder übernehmen.
4. **Geltung der 1 050 S für 1985 bis 1995 nicht belegt und nicht als Annahme geführt** (`Praxisfaelle/ASVGKinderzuschuss.lean`, „den damaligen Höchstbetrag“, „Gesetzestext“, „Annahmen“). Die zitierte Fassung `NOR12093701` gilt erst ab 1. 8. 1996, also nach allen sieben Zeiträumen. Für 1985, 1. 1. 1986, 1995 und 1996 führt das RIS keine Fassung (nachgeprüft für 1. 1. 1986, 1. 8. 1995, 1. 6. 1996). Richtig: unter „Annahmen“ aufnehmen. Als Beleg für 1985 bis 1987 eignet sich OGH 20. 12. 1988, 2 Ob 64/88 (Feststellungen der Vorinstanz, ein Kind: S 9.333,30, S 1.866,70 und S 1.050 im Jahr 1985, S 1.050 auch 1986 und 1987). Dort sind 10 v. H. der Versehrtenrente allein nur S 933, was auch die Lesart „von der Summe“ stützt.
5. **„also nur mit einem Höchstbetrag je Kind erklärbar sind“** (`BKUVG/Versehrtenrente.lean`, „Praxis“). Bewiesen ist weniger: `sprung_drei_auf_zwei` und `sprung_zwei_auf_eins` vergleichen genau zwei Lesarten und setzen voraus, dass sich Rente und Zusatzrente am Wegfalltag nicht ändern. Die Annahme steht nur im Praxisfall. Richtig: „mit einem gemeinsamen Höchstbetrag nicht erklärbar, wenn sich am Wegfalltag die Rente nicht ändert“.

### Klasse 4 (Prosa)

6. `BKUVG/Versehrtenrente.lean`, „Issue #157“: Der ältere Satz nennt als Ergebnis der „Volltextsuche“ nur 7Ob531/93 und RS0111442; die neue Suche in den Entscheidungstexten hat 19 Treffer. Richtig: die ältere Suche als das benennen, was sie war (vermutlich Rechtssätze), und klarstellen, dass die 19 Treffer nicht alle zur Obergrenze etwas hergeben.
7. `Praxisfaelle/ASVGKinderzuschuss.lean`, „Ergebnis“: „wortgleiche Obergrenze“. § 105 Abs 1 B-KUVG verweist auf § 104 statt § 205a und nennt Euro statt Schilling; wortgleich bis auf den Verweis ist er nur mit der Euro-Fassung des § 207. Die Zusatzrente ist zudem verschieden (B-KUVG 20 oder 50 v. H., ASVG 20 v. H.; unter „Verwendete Module“ genannt). Richtig: „bis auf Verweis und Betrag gleich“.
8. `Praxisfaelle/ASVGKinderzuschuss.lean`, „Gesetzestext“: § 205 Abs 2 in `NOR12093698` gilt ab 1. 1. 1986, der erste Zeitraum beginnt am 28. 9. 1985. Richtig: als Annahme nennen.
9. `Praxisfaelle/ASVGKinderzuschuss.lean`, Kopf: „heute 76,31 Euro“ ohne Fundstelle. Richtig: `NOR40021970` (§ 207 ASVG, geltend) nennen.

## Geprüft und in Ordnung

* **Tabelle:** Alle sieben Zeilen (Zeitraum, Ausmaß, Zahl der Kinder, Betrag) stimmen mit dem Spruch von 10 Ob S 314/01a überein. Datum, Urteilsform, Geschäftszahl, ECLI, Dokumentnummer, Arbeitsunfall 7. 3. 1985 und Bemessungsgrundlage S 338.100 stimmen; das Zitat in »…« steht wörtlich im Spruch.
* **Rechnung, unabhängig nachgerechnet:** 338 100 · 2/3 = 225 400, ein Vierzehntel 16 100; Zusatzrente 3 220; Summe 19 320; 10 v. H. = 1 932, gedeckelt 1 050; je Kind 22 470, gemeinsam 20 370; 338 100 / 14 = 24 150. Sprünge: 19 193,30 − 3 150 = 18 143,30 − 2 100 = 16 043,30; 22 392,10 − 2 100 = 21 342,10 − 1 050 = 20 292,10; 21 910,30 − 1 050 = 20 860,30 (gleich dem zugesprochenen Betrag der Folgezeile). 1 050 / 13,7603 = 76,31.
* **Sätze:** `spruch_erste_periode`, `insgesamt_kein_sprung`, `jeKind_sprung_gdw` (Grenze S 10.500,00 beidseitig), `sprung_drei_auf_zwei`, `sprung_zwei_auf_eins`, `ein_kind_gleich` und `modell_bkuvg_je_kind` sagen, was ihre Docstrings sagen. `modell_bkuvg_je_kind` ist eine Eigenschaft des Modells, kein Beleg für die Lesart.
* **Gesetzeszitate:** § 207 Abs 1 Satz 2 und § 205a Abs 1 wörtlich; `tools/zitate.py` grün, `tools/hinweise.py --nur-fehler` 0 Fehler.
* **Grenzen der Folgerung:** Dass der OGH die Frage nicht behandelt hat, die Beträge aus dem Bescheid stammen und die Übertragung auf das B-KUVG eine Analogie ist, steht richtig da.

## Erledigung

Nachgeprüft an den geänderten Stellen: Bau beider Module (`--wfail`), `tools/zitate.py`, `tools/hinweise.py --nur-fehler`, `tools/module_erzeugen.py --pruefen` und `tools/stand_daten.py pruefen` sind grün.

| Befund | Was geschah | Geprüft |
|---|---|---|
| 1 | Import und Tabellenzeile erzeugt | `module_erzeugen.py --pruefen` grün |
| 2 | Der Satz über § 207 im Spruch ist gestrichen | neuer Absatz im Kopf von `BKUVG/Versehrtenrente.lean` gelesen |
| 3 | 10 Ob S 113/06z steht voran; `jeKindEuro`, `insgesamtEuro`, `zwei_kinder_2002` | Zitat wörtlich im Spruch; Gegenstand und Schweigen der Gründe zur Obergrenze stimmen (Gründe ganz gelesen); der Satz sagt, was der Docstring sagt |
| 4 | Geltung 1985 bis 1995 als Annahme, mit 2 Ob 64/88 | Beträge S 1.050 für 1985 bis 1987 stimmen; zur Kinderzahl siehe Befund 10 |
| 5 | Bedingung „Rente unverändert“ genannt, nur zwei Lesarten verglichen | beide Dateien gelesen |
| 6 | Nachgetragen, dass die frühere Suche Entscheidungen übersah | gelesen; reicht |
| 7 | „bis auf den Verweis derselbe wie in § 207 Abs 1 ASVG“ | gegen `NOR40021970` und `NOR40151015` richtig |
| 8 | § 205 Abs 2 im September 1985 als Annahme | gelesen |
| 9 | `NOR40021970` genannt, Eintrag in `stand/` | RIS führt diese Fassung zum 1. 6. 2002; § 205 ist geltend `NOR12093698` |

### Neue Befunde (alle Klasse 4)

10. `Praxisfaelle/ASVGKinderzuschuss.lean`, „Annahmen“: „bei einem Kind“ steht so nicht in 2 Ob 64/88. Dort heißt es nur »1/10 Kinderzuschuß«, die Zahl der Kinder ist nicht genannt (auch Befund 4 dieses Reviews sagte „ein Kind“; das war ein Schluss). Richtig: „nennen … einen Kinderzuschuss von S 1.050“. Der Beleg für den Betrag bleibt.
11. Ebenda, „Ergebnis“ A: Zur Zusatzrente 101,28 als 20 v. H. passen Renten von 506,40 bis 506,44. Die abrundende Modellrechnung gibt 60,77 erst ab 506,42 (bei 506,40: 60,76). Die Datei sagt richtig, dass die Rente nicht genannt und die Rundung nicht prüfbar ist; „Modell stimmt“ gilt für A also nur für eine passende Rente. Richtig: das dort so sagen.
12. Ebenda, `example` zu `kinderzuschussGesamt 150000 50 …`: Außer Rente und Bemessungsgrundlage ist auch die Minderung von 50 v. H. gewählt (im Fall: Gesamtrente 40 v. H., Schwerversehrtheit aus der Summe mehrerer Renten). Richtig: mit nennen.
13. Ebenda, Kopf: „Eine zweite Entscheidung zeigt dasselbe“ steht ohne die Bedingung, dass sich die Rente am Wegfalltag nicht ändert (unter „Ergebnis“ B steht sie). Richtig: auch im Kopf nennen.

Befunde 10 bis 13 sind in `Praxisfaelle/ASVGKinderzuschuss.lean` umgesetzt: die Wörter „bei einem Kind“ gestrichen, die Rundungsbedingung unter „Nicht nachgerechnet“, die gewählte Minderung im Beispiel genannt, die Bedingung zur unveränderten Rente im Kopf.

## Zweite Prüfung (unabhängiger Prüfer, vor dem PR)

Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 3. Zum Absatz in `BKUVG/Versehrtenrente.lean` kein Fund.

## Erledigung

| Befund | Was geschah |
|---|---|
| K2: Vollrente im ersten Zeitraum steht nicht im Spruch | Tabelle geändert, als Annahme (nur B) geführt |
| K2: gewählter Wert 610,70 Euro passt nicht zur Zusatzrente 101,79 | `zwei_kinder_2002` rechnet mit 610,74 Euro |
| K3: Rundung in A, „Modell stimmt“ zu weit | auf die Frage je Kind begrenzt (Kopf, Ergebnis, Modultabelle), 506,40 genannt |
| K3: Gesamtrente von 40 v. H. fehlt | im Sachverhalt A ergänzt, Schwerversehrtheit als vorausgesetzt genannt |
| K4: Spanne der Rente, Annahme „von der Summe“, eigene Definitionen für B | im Kopf nachgetragen |
