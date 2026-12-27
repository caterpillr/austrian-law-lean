# UrlG und EFZG, Paket 1: alles, was noch fehlte

Branch `urlg-1`, 27. Dezember 2026.

## Umfang

Neue Module: `UrlG.Geltung1`, `UrlG.Antritt2`, `UrlG.Nachtschwerarbeit10a`, `UrlG.Pflegeurlaub16`, `UrlG.DiagrammKrankImUrlaub`,
`EFZG.GeltungWiederholung1`, `Fragen.UrlaubImAlltag`. In alten Modulen nur `@key`-Stellen und die entfallenen
`@nicht-modelliert`-Zeilen (`Pflegefreistellung`, `Meldung`). Keine Signatur geändert, kein veröffentlichtes Ergebnis geändert,
daher keine Zeile in `CORRECTIONS.md`.

`tools/stellen.py --streng` über die Module der beiden Gesetze: 131/131 Absätze, 274/274 Sätze zugeordnet, 0 Fehler,
0 Warnungen.

Dazu: Diagramm „Krank im Urlaub: Bekomme ich die Tage zurück?“ (`site/krank-im-urlaub-diagramm.md`,
`site/dot/krank-im-urlaub.*`), fünf Fragen, drei Punkte in `site/befunde.md`, eine RIS-Abweichung
(`site/ris-abweichungen/bgbl-1976-390-15-landarbeitsgesetz.md`).

## Wortvergleich (Auswahl der tragenden Stellen)

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `Geltung1.erholungsurlaubGilt` | § 1 Abs 2 Z 4 | „die den Urlaubsanspruch zwingend regeln“ |
| `Geltung1.pflegeGilt` | § 15 Abs 2 Z 4 | „welche den wesentlichen Inhalt des Arbeitsverhältnisses zwingend regeln“ |
| `Geltung1.aufzeichnungenVollstaendig` | § 8 Abs 2 | „auch dann erfüllt, wenn diese Angaben aus Aufzeichnungen hervorgehen“ |
| `Geltung1.strafeNachUrlGCent` | § 13 | „sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt“, „bis 218 Euro“ |
| `Geltung1.verlaengerungHalbeTage` | Art. 9 | „die Hälfte dieses Urlaubsanspruchs, höchstens jedoch sieben Werktage“ |
| `Antritt2.umstellungWirksam` | § 2 Abs 4 Satz 1 | „in Betrieben ohne Betriebsrat durch schriftliche Einzelvereinbarung“ |
| `Antritt2.anspruchUmstellung` | § 2 Abs 4 Z 3 | „ein voller Urlaubsanspruch und ein zusätzlicher aliquoter Anspruch“ |
| `Antritt2.antrittOhneEinigung` | § 4 Abs 4 | „nicht mehr als acht und nicht weniger als sechs Wochen“ |
| `Antritt2.pflichtenErfuellt` | § 5 Abs 3 | „nach dreitägiger Krankheitsdauer die Erkrankung unverzüglich mitzuteilen“ |
| `Antritt2.arbeitszeitFuerErsatz` | § 10 Abs 4 | „in dem Urlaubsjahr, in dem der Urlaubsanspruch entstanden ist, … überwiegend zu leisten war“ |
| `Nachtschwerarbeit10a.anspruchEntsteht` | § 10a Abs 1, 1a | „weniger als 50mal, mindestens jedoch 40mal“, „insgesamt mindestens 100mal“ |
| `Nachtschwerarbeit10a.abfindung` | § 10a Abs 8 | „durch Kündigung seitens des Arbeitgebers, einvernehmliche Lösung oder durch den Tod“ |
| `Pflegeurlaub16.zweiteWoche` | § 16 Abs 2, 4 | „das zwölfte Lebensjahr noch nicht überschritten hat“, „auch jener Arbeitnehmer … der nicht … im gemeinsamen Haushalt lebt“ |
| `Pflegeurlaub16.fristEnde` | § 18a | „bis zum Ablauf von zwei Wochen nach Ende der Pflegefreistellung gehemmt“ |
| `GeltungWiederholung1.oeffentlichAusgenommen` | EFZG § 1 Abs 3 | „zwingend zumindest genauso günstig regeln“ |
| `GeltungWiederholung1.halbeWochenEinheiten` | EFZG § 2 Abs 8 lit a | „weniger als sechs Monate“, „nur bis zur Hälfte“ |
| `GeltungWiederholung1.verloreneTage` | EFZG § 4 Abs 4 | „für die Dauer der Säumnis“ |
| `GeltungWiederholung1.anspruchsDauerWochen` | EFZG § 7 | „günstiger regeln, bleiben insoweit unberührt“ |

## Nicht modelliert

Je Stelle mit Grund in den Dateiköpfen: Inkrafttreten und Vollziehung (§ 19 UrlG, § 20 EFZG, Art. 2, 8, 10, 11), die
Zuschüsse 1974 bis 1976 (Art. 7 EFZG), das Sammelgesetz in Art. 79 UrlG, die Überschrift „Pfändungsschutz“ in § 10a Abs 9
Satz 2, § 4 Abs 1 Satz 2 (Leitlinie), § 16 Abs 5 Satz 2 und 6, § 105 Abs 5 ArbVG.

## Offene Punkte

* Landarbeitsgesetz: §§ 1 und 15 UrlG und § 1 EFZG nennen das Gesetz von 1948. Ob das LAG 2021 darunter fällt, stellen die Module
  nicht fest (Eingabe „die Ziffer ist erfüllt“).
* § 2 Abs 4 Z 3: keine Rundungsregel im Gesetz; OGH-Suche nach Rundung bei der Umstellung: 0 Treffer
  (Rechtssätze, Justiz, Suchworte „Umstellung Urlaubsjahr Kalenderjahr aliquot Urlaubsanspruch Aufrundung“).
* § 3 Abs 2 Z 1 und 6 „im Inland“: Spannung zur Praxis nach C-437/17 (in `Antritt2`).
* Vertragliches Rücktrittsrecht vom vereinbarten Urlaub: nicht im Gesetz, nicht modelliert.
* Ansprüche auf Zusatzurlaub bei unberechtigtem Austritt nach Unionsrecht: nicht entschieden.
* Altersgrenzen „unter 10“ und „unter 12“ (§ 16) stehen schon auf `site/altersgrenzen.md`.
* Branch `angg-1` (§ 9a AngG, Gegenstück zu § 18a UrlG) ist nicht verwendet.

## Prüfungen

`lake build --wfail` der geänderten Module und ihrer Aufrufer; `tools/zitate.py` je neuer Datei (mit RIS); `verify/`
(test_gesetze, check_sources `--ohne-tests`, zitate_gate, test_ris, test_rechtsprechung, hash_gate, kernlogik);
`tools/hinweise.py --nur-fehler`: 0 Fehler. Kein Gate, kein Vollbau (Auftrag). `tools/dot_export.sh --pruefen` nicht
ausgeführt, weil es alle Diagramm-Module bräuchte; nur das neue Bild wurde erzeugt und angesehen.

## Mutation

`tools/mutiere.py`, `-j 1`, nach den ergänzten Sätzen:

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `UrlG.Geltung1` | 53 | 53 | 0 |
| `UrlG.Antritt2` | 120 | 115 | 5 |
| `UrlG.Nachtschwerarbeit10a` | 117 | 116 | 1 |
| `UrlG.Pflegeurlaub16` | 68 | 66 | 2 |
| `UrlG.DiagrammKrankImUrlaub` | 39 | 39 | 0 |
| `EFZG.GeltungWiederholung1` | 101 | 101 | 0 |

Die acht Überlebenden ändern kein Ergebnis: Schwellenwerte, die nur gegen 3 Monate und 6 bis 8 Wochen verglichen werden
(`antrittOhneEinigung`, vier), der Monat 0 statt 1 bei der Tageszählung, 61 statt 60 Monate Höchstausmaß vor der Division durch
12, und in `fristEnde` ein um einen Tag verschobener oder einschließender Vergleich, der am Grenztag denselben Tag liefert.
Der erste Lauf hatte 231 Überlebende.
