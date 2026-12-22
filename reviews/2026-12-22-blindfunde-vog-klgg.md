# Review: Offene Grenzfälle in VOG § 10 und KlGG § 11a Abs 3

Geprüft am 22. 12. 2026: `VOG/Antrag.lean`, `VOG/AntragAllaussagen.lean`, `Fragen/VerbrechensopferAntrag.lean`, `KlGG/Pachtzins.lean`, dazu die Nutzer
`Fragen/Verbrechensopfer.lean` und `Faelle/Konzertueberfall.lean`. Normtext: § 10 VOG (`NOR40218028`), § 11a KlGG (`NOR40021790`), beide aus dem
Zwischenspeicher. Kein RIS-Abruf, kein Lean-Build.

## Ergebnis

Keine Funde der Klasse 1 oder 2. Ein Fund der Klasse 3, fünf der Klasse 4.

**Zu den Prüffragen:**

1. `fristwahrung` stimmt für Abs 1 Satz 1 und Abs 1a im Monatsraster: Drei Jahre ab einem Tag im Monat `e` enden frühestens in `e + 36`, also ist bis
   `e + 35` sicher gewahrt. In `e + 36` entscheidet der Tag, `e + 37` ist nur über die Verschiebung eines freien Endtags über das Monatsende erreichbar, ab
   `e + 38` ist die Frist versäumt.
2. `beginnAbs1` und `beginn` sind richtig verknüpft. Ein offener Zweig liefert nur dann einen Monat, wenn beide Ausgänge gleich sind. Ist Abs 1a offen und
   die Handlung älter als 2020, stehen `abMonat` gegen `vorfassung`, das Ergebnis `fristOffen` ist vertretbar (zur Prosa dazu siehe Fund 3). Feststehendes
   (`fristfrei`, Abs 1a `ja`, Voraussetzungen erst nach dem Antragsmonat) bleibt fest. `Fragen/Verbrechensopfer.lean` (Monat 48) und
   `Faelle/Konzertueberfall.lean` (Monate 9 und 48) bleiben richtig.
3. `vorausschauRechtzeitigW` `offen` vor dem 1. Jänner des Jahres ist vertretbar: Abs 3 nennt mit „spätestens vor Ablauf des laufenden Kalenderjahres“ nur
   eine Obergrenze, und die Vorausschau gilt dem „folgende[n] Kalenderjahr“. Außerhalb des Moduls wird die Funktion nicht verwendet.

## Funde

### 1. Klasse 3: Korrektur nicht in `CORRECTIONS.md`, `site/befunde.md` nicht nachgezogen

Zwei veröffentlichte Antworten ändern sich: `VOG.Antrag.beginn` im 36. Monat (vorher fristgerecht, jetzt `fristOffen`) und
`KlGG.Pachtzins.vorausschauRechtzeitigW` bei Beginn im Vorjahr (vorher `ja`, jetzt `offen`). `AGENTS.md` verlangt dafür eine Zeile in `CORRECTIONS.md`.
Der Eintrag zu VOG § 10 in `site/befunde.md` nennt die offenen Monate nicht; „bei verspätetem Antrag ohne Abs 1a“ und „innerhalb der Frist“ sind jetzt als
„sicher verspätet, Abs 1a sicher nicht erfüllt“ und „sicher gewahrt“ zu lesen.

### 2. Klasse 4: `KlGG/Pachtzins.lean`, Docstring von `vorausschauBeginntImJahr`

„ein früherer Beginn genügt immer“ widerspricht jetzt `vorausschauRechtzeitigW` und `vorausschau_frueher_beginn`. Für die Bool-Funktion stimmt der Satz,
als Aussage über das Gesetz nicht mehr. Vorschlag: „die Funktion prüft nur die Obergrenze; zum Beginn im Vorjahr siehe `vorausschauRechtzeitigW`“.

### 3. Klasse 4: Prosa kennt den Fall „Abs 1a offen und Handlung vor 2020“ nicht

Dort liefert `beginn` `fristOffen`, nicht `vorfassung`. Betroffen:

* Modulkopf `VOG/Antrag.lean`, Befund „Übergangsrecht“ („`vorfassung` …, außer wenn Abs 1 Satz 4 oder Abs 1a greift“): Ergänzen „ist Abs 1a an den Tagen
  offen, `fristOffen`“.
* Modulkopf `VOG/AntragAllaussagen.lean`, Befund zu `beginn_fallunterscheidung`: „sonst bei Handlung vor 2020 `vorfassung`“ gilt nur bei Abs 1a `nein`.
  „genau sieben Zweige“ ist zu stark: Der siebte Zweig des Satzes überschneidet sich mit dem vierten (Abs 1a offen, Abs 1 gewahrt) und sagt nur
  „Monat der Voraussetzungen oder `fristOffen`“.
* Docstring von `Beginn.fristOffen`: „Antrag im 36. oder 37. Monat“ sagt nicht, wovon an gezählt wird (Ereignis oder Ende des Strafverfahrens).

### 4. Klasse 4: `VOG.Antrag.verspaeteter_antrag_pauschale_nicht_geregelt`, Docstring

„sofern nicht Abs 1a erfüllt ist“: Die Hypothese `h1a` verlangt `.nein`; bei `.offen` ist das Ergebnis `fristOffen`. Richtig: „sofern Abs 1a sicher nicht
erfüllt ist“.

### 5. Klasse 4: `VOG/Antrag.lean`, Befund „36. und 37. Monat“

„ein Antrag im 37. Monat nur dann rechtzeitig, wenn das Ende an einem freien Tag liegt“ setzt voraus, dass `monatAntrag` der Monat der Aufgabe ist. Gilt
das AVG, zählt der Postenlauf nicht mit (§ 33 Abs 3 AVG, hier nicht im RIS nachgelesen): Ein spät aufgegebener Antrag kann erst im Folgemonat einlangen und
rechtzeitig sein. Vorschlag: bei den Annahmen festhalten, dass „Monat der Antragstellung“ der Monat der Aufgabe ist.

### 6. Klasse 4: `VOG.Antrag.letzter_monat_offen`, Docstring

„66 und 67 offen“: Der Satz zeigt nur 66; 67 ist allein über `abs1a_grenze` für `abs1aErfuellt` belegt, nicht für `beginn`. Vorschlag: Konjunkt für 67
ergänzen.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| Kl. 3: Zeile in `CORRECTIONS.md`, Befund zu VOG § 10 in `site/befunde.md` | Zwei Zeilen in `CORRECTIONS.md`; Befund um die offenen Monate ergänzt und „sicher nicht erfüllt“ geschärft. |
| Kl. 4: Docstring `vorausschauBeginntImJahr` | Satz „ein früherer Beginn genügt immer“ durch Verweis auf `vorausschauRechtzeitigW` ersetzt. |
| Kl. 4: Fall „Abs 1a offen, Handlung vor 2020“ und Zählbeginn | In `Beginn.fristOffen`, im Befund von `VOG/Antrag.lean` und im Befund zu `beginn_fallunterscheidung` genannt; „genau sieben Zweige“ abgeschwächt. |
| Kl. 4: `verspaeteter_antrag_pauschale_nicht_geregelt` | Docstring: „sicher nicht erfüllt“. |
| Kl. 4: Annahme zum Monat des Antrags (Postenlauf) | Als Annahme im Befund genannt. |
| Kl. 4: `letzter_monat_offen` nennt 67 | Docstring auf 66 beschränkt, 67 mit Verweis auf `abs1a_grenze`. |

## Nachtrag bei der Endprüfung (22. 12. 2026)

**Der KlGG-Teil ist nicht übernommen.** `reviews/2026-12-22-klgg-bpgg-ktnshg-allaussagen-review.md` (Punkt 4a) und
`reviews/2026-12-17-pr1161-review.md` (Befund 7) haben die Frage schon entschieden: „spätestens“ nennt nur eine Obergrenze, ein
Beginn im Vorjahr bleibt `ja` (als Lesart ausgewiesen). Dieser Bericht hatte die beiden Reviews nicht herangezogen.
`KlGG/Pachtzins.lean` bleibt unverändert, die Zeile dazu in `CORRECTIONS.md` entfällt; was oben zu § 11a KlGG steht, betrifft
nur den verworfenen Entwurf. Der VOG-Teil bleibt, wie er oben geprüft ist.
