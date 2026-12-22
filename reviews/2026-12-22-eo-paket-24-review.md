## Befunde

1. **Klasse 1, § 454 Abs 1 mit § 456 Abs 1 Z 3 (`10001700/p454/abs1`), `AustrianLawLean/EO/Vollzugsgebuehr454.lean`, `pflicht454` (Sätze `pflicht454_je_mittel`, `pflicht454_uebergang`).** `pflicht454` antwortet für jeden betreibenden Gläubiger `.besteht` und hat weder eine Eingabe noch eine Annahme zur Gebührenfreiheit. § 456 Abs 1 Z 3 wendet aber §§ 8 bis 10, 12, 13 und 21 GGG „über die Gebührenfreiheit“ an; auch TP 4 Anm. 8 GGG befreit ausdrücklich von den „Vollzugsgebühren nach § 455 EO“ (Unterhaltsexekution Minderjähriger). Zum selben Sachverhalt sagt `verpflichteter456 .ja …`, dass der Verpflichtete zahlt, weil der Gläubiger befreit ist. Richtig wäre ein Wertungsparameter „befreit“ in `pflicht454` (ja: nein/ausgeschlossen, offen: offen) oder mindestens eine deutliche Annahme in Kopf und Docstring.

2. **Klasse 1, § 459 Abs 1 und 2 mit § 462 Abs 3 und § 466 Abs 2 (`10001700/p459/abs1`), `AustrianLawLean/EO/Verguetung457.lean`, `gesamt459`.** Die 2 Euro des § 466 Abs 2 haben keine der Kategorien Pfändung/Zahlung/Verwertung. Als „andere Handlung“ übergeben, werden sie aufgesogen: nachgerechnet ergibt `gesamt459 (kt 2026 3 2) 0 false 1400 0 200 0 = some (.cent 1400)`, wobei 1400 = `verguetung462 true 50000 100000` (gekürzter Sockel). Dadurch fehlen die 2 Euro nach beiden Lesarten, und `unterblieben459 50000 100000` sagt für dieselbe Lage `.offen`. Richtig wäre ein eigener Eingang für die unterbliebene Pfändung (oder Delegation an `unterblieben459`), jedenfalls keine feste Zahl. Als „Pfändung“ übergeben käme 1600 heraus; welche Eingabe gemeint ist, sagt der Docstring nicht.

3. **Klasse 2, § 462 Abs 3 gegen § 459 Abs 1, `Verguetung457.lean`, `unterblieben459` / `unterblieben459_offen`.** „Ab 10 Euro immer offen“ ist zu vorsichtig: § 462 Abs 3 ist die speziellere Norm und setzt voraus, dass die 2 Euro neben der Sockelvergütung zustehen. Bei „nur der höchste Betrag“ (`max 200 z` mit gekürztem `z`) würde doppelt gekürzt, und der Gläubiger der Zahlung bekäme weniger als ohne den erfolglosen Versuch, was Abs 3 sinnlos macht. Empfehlung: `200 + z`, die Gegenlesart im Kopf nennen (Ermessenssache des Hauptagenten; in diesem Fall mit Befund 2 zusammen erledigen).

4. **Klasse 4, §§ 464, 465 (`10001700/p464/t1`), `AustrianLawLean/EO/Handlungsverguetung464.lean`, `liegenschaft465` und Kopf „Spannungen“.** Für die Zwangsverwaltung (§ 464) wird `Versteigerung133.liegenschaft238` (§ 238, Zwangsversteigerung) aufgerufen, einschlägig wäre § 131 (`Zwangsverwaltung97.liegenschaft131`); das Ergebnis ist gleich. Im Kopf fehlt außerdem der Hinweis, dass § 131 und § 238 die Verweisregeln sind und warum sie hier trotzdem nur zu „offen“ führen (§ 465 steht im Sechsten Teil, „soweit das Gesetz nichts anderes bestimmt“).

### Zu den Zusatzfragen

1. **Übergangsrecht:** § 502 Abs 9 (Antrag bzw. Amtshandlung), § 505 Abs 1 bis 3 und § 506 Z 2 sind richtig angeknüpft; die Grenztage sind beidseitig belegt (30.6./1.7.2021, 31.12.2023/1.1.2024, 29./30.7.2026; 30.7. stimmt mit dem Inkrafttretensdatum von `NOR40279796`). `gesamt459` ab 1.1.2024 (§ 505 Abs 2) ist richtig. § 474, Auftrag vor und Amtshandlung ab 30.7.2026: „offen“ ist vertretbar. Für den neuen Satz spricht, dass § 506 Z 2 (anders als Z 1 und § 505 Abs 1) keine Anwendungsregel hat; kein Befund. Weitere Schlussbestimmungen nach § 506 zu §§ 454 ff habe ich nicht gefunden (Suche in der Gesamtfassung).
2. **Beträge:** §§ 455, 461, 462 (alle 33 Stufen, Sockel, Abzug, Bonusgrenzen), 464 bis 473, 474 (drei Fassungen, 2021 und 2024 gegen `NOR40234004`/`NOR40256433` geprüft), 480 stimmen. § 31a GGG ermächtigt nur zur Neufestsetzung der Beträge „in diesem Bundesgesetz und dessen Tarif“, nicht der des § 455 EO; eine Verordnung zu §§ 454 ff habe ich im Zwischenspeicher nicht gefunden. Keine Annahme nötig.
3. **§ 458 Satz 2:** Die wörtliche Lesart ist tragfähig: nach § 33 Abs 1 werden die Fahrnisverfahren gegen *einen* Verpflichteten verbunden, „nicht verbunden“ kann also z. B. Verfahren gegen mehrere Verpflichtete meinen, in denen eine Handlung (etwa Räumung) nur einmal anfällt (§ 33 Abs 4). Ein Redaktionsfehler liegt wegen des überraschenden Ergebnisses für verbundene Verfahren trotzdem nahe, ist aber nicht belegt. Empfehlung: Modell lassen, nichts eintragen, ohne Materialien/BGBl-PDF nicht als RIS-Fehler führen.
4. **§§ 459, 462, 466:** Staffeln, Schwellen, Höchstbetrag, Schlussteil (zwei Lesarten, vertretbar) stimmen; Rundung stellt sich bei Festbeträgen nicht. Kumulation: Befunde 2 und 3.
5. **§§ 464, 465:** Verweisregeln sind § 131 und § 238 („soweit das Gesetz nichts anderes bestimmt“, ausdrücklich Superädifikate und Baurechte). Projektüblich offen; nur Befund 4.
6. **§§ 454 bis 456, 474 bis 483a:** Rolle und Tatbestand stimmen, außer Befund 1.
7. **Häufige Fehler:** kein Grenztagfehler, keine Wertung als Bool in Ergebnissen; Funktion ohne eigene Voraussetzung: Befund 1; zwei Antworten auf dieselbe Frage: Befunde 1 und 2.

## Werkzeuge

* **stellen** (fünf Module und `Uebergang502`, `--streng`): 79/79 Absätze, 126/126 Sätze, 0 Fehler, 0 Warnungen. `@nicht-modelliert p483a/t1` trägt.
* **hinweise:** 0 Fehler, 0 Hinweise.
* **mutiere:** nicht selbst gerechnet, Bericht und Modulköpfe gelesen: `Zahlung462` 221/221, `Verguetung457` 94/96, `Handlungsverguetung464` 88/88, `Vollzugsgebiete474` 87/87, `Vollzugsgebuehr454` 126/127, `Uebergang502` 66/67 getötet/gültig. Die vier Überlebenden sind begründet; Definitionen ohne gültigen Mutanten durch Handmutanten abgedeckt. Keine unbehandelten Zeilen laut Bericht.

## Satz für Satz

Gelesen am Text (`saetze.py`) gegen den Code:

* §§ 455, 460, 461, 463, 464 bis 473 (Beträge), 475, 477, 478, 479, 480, 481, 482, 483, 505, 506 Z 2: in Ordnung (§ 464 Prosa: Befund 4).
* § 454: Befund 1; Abs 2, 3, Papiere nach § 321 und neuerliche Versteigerung in Altverfahren in Ordnung.
* § 456: in Ordnung; § 21 GGG Abs 1 und Abs 3 Satz 1 in Ordnung.
* §§ 457, 458: in Ordnung.
* § 459: Befunde 2 und 3; Schlussteil Satz 2 und Abs 3 in Ordnung.
* § 462: in Ordnung (Abs 3 im Zusammenspiel: Befunde 2 und 3).
* § 466: in Ordnung. § 474: in Ordnung. § 476: in Ordnung (Fristende offen, begründet).
* § 483a: nicht modelliert, begründet.

## Eigene Mutanten

Keine. Stattdessen eine Probe unter `/home/hsy/scratch/mut/p1246/Probe.lean` (Ergebnisse in Befund 2); dafür `lake build --wfail AustrianLawLean.EO.Verguetung457` in der Build-Kopie: erfolgreich.

## Gegenprobe Offenes Recht

nicht gemacht

## Nicht geprüft

Kein eigener Mutationslauf, kein Gate, kein Vollbau; Rechtsprechung (auch VwGH/VfGH); Gesetzesmaterialien zu § 458; `zitate.py` und Hashes (Automatik); Paketliste nur für Nr. 24.
