# Review EO Paket 7 (PR #1217, Head dc45b843), §§ 88 bis 105

## Befunde

1. **Klasse 2 (unehrlicher Ergebnistyp, Umkehrschluss), § 99 Abs 1 mit RS0002852**, `Bestellung99.lean:217` (Beispiel `:473`, `:475`): `enthaltungNach99 .rechtsprechung .abtretungVonMietzinsen` gibt vor der Zustellung `ausgeschlossen`. RS0002852 spricht nur von der Zeit nach der Zustellung des Vollzugsbeschlusses; für davor sagt er nichts. Richtig wäre `nichtGeregelt` (oder die Aussage aus RS0120507 für die Verwaltung insgesamt, dann aber nicht mit der Abtretung vermischt).
2. **Klasse 2/3 (Konsistenz Baurecht und Anteil), § 98 Abs 2 gegen § 89 Abs 3 Satz 2 und § 96**, `Zwangsverwaltung97.lean:344` gegen `Pfandrecht88.lean:228`: `wirkung98` rechnet für jedes Objekt im Buch (`buecherlich97`, also auch Anteil und Baurecht) `besteht`. § 98 Abs 2 nennt nur „Liegenschaft“. `wirkung89` gibt für das Baurecht `nichtGeregelt` und führt das über § 96 (`Weiterer94.lean:218`). Dasselbe Wort, zwei Behandlungen. `wirkung89_wie_98` (`Pfandrecht88.lean:413`) ist nur für `.liegenschaft` bewiesen und verdeckt die Abweichung; `gegenErwerber102` (`Wirkung102.lean:194`) erbt sie. Richtig wäre: Anteil und Baurecht in § 98 Abs 2 als Lesart oder `nichtGeregelt` (Anteil wie bei § 89, Baurecht über § 97 Abs 1 offen), und die Abweichung als Satz oder Befund führen.
3. **Klasse 2, § 89 Abs 2, Verweiskette (Frage 1)**, `Pfandrecht88.lean:95`, `:205`: „Der Text entscheidet die Verschiebung“ ist zu stark. § 123 Abs 1 GBG verweist selbst auf § 81 GBG, und die Gesamtfassung gliedert §§ 81 und 82 GBG unter „4. Fristen“ (Gesamtfassung `.ris-cache/GF_10001941_2026-12-20.html`). Diese Normen sind nicht gelesen (nicht im Zwischenspeicher, `saetze.py GBG 81` ohne Text). § 75 Abs 2 GBG zieht das Außerstreitverfahren nur „soweit in diesem Gesetz nichts anderes bestimmt wird“ heran. Richtig wäre: §§ 81, 82 GBG lesen, in den Kopf aufnehmen (mit NOR und Hash) oder das Fristende als offene Lesart führen; der Satz „Über § 78 EO ergäbe sich dasselbe“ nennt zudem keinen Beleg für das Ergebnis.
4. **Klasse 3 (rfl über wirkungslose Parameter), drei Stellen**: `Weiterer94.lean:189` (`einschraenkung95_vertrag`, `rfl` für alle `a g r b`; im Zweig liest die Definition nur `p`), `Wirkung102.lean:561` (`raeumung105_gesundheit`, `rfl` für alle `b`), `Bestellung99.lean:558` (`loeschung99c_vorrang`, `⟨rfl, rfl⟩` für alle `r g b`; `folge130` liest sie in diesem Zweig nicht). Richtig wäre: Satz über die Fallunterscheidung oder Beispiele, die zeigen, dass die Eingabe wirkt (hier ist es gerade das Gegenteil: sie wirkt nicht), oder den Satz als bloße Entfaltung streichen.
5. **Klasse 3 (Brückensatz aus unabhängigen Fakten)**: `Bestellung99.lean:493` (`nachAufschiebung99_wie_43`: `Aufschiebung42.bestehenBleiben43` aus Tagen gegen `nachAufschiebung99 true false .verwaltung`, eine Konstante); `Weiterer94.lean:218` (`wirkung96_baurecht`, zweiter Teil: `verweis96 .nein x .baurecht = x` ist die Definition von `verweis96`, reine Entfaltung). Richtig wäre: Der Abgleich mit § 43 als Spannung/Befund im Kopf (so steht er schon), der Satz entfällt oder rechnet beide Seiten aus gemeinsamen Eingaben.
6. **Klasse 3, § 101 Satz 3**, `Bestellung99.lean:416`: `einstellung101` nimmt den Fristablauf (`fruchtlos`) als Wertung, obwohl die Frist die des Satzes 1 ist und `Saeumnis55a.fristVersaeumt56` vorhanden ist (wie in `abweisung101`). Richtig wäre: Frist und Tage als Eingabe und über `fristVersaeumt56` rechnen oder die Wertung als Lesart begründen.
7. **Klasse 4 (Prosa)**: `Pfandrecht88.lean:9` nennt als Quelle der Rekursfrist `ZPO.Bevollmaechtigte34.tagesfristEnde`; der Code rechnet über `ZPO.Fristberechnung125.notfristEndeTag` (`:208`). `Bestellung99.lean:45` und `:47`: „Quelle aller Zitate“ doppelt.

## Werkzeuge

* stellen: `--streng` über alle fünf Module: 45/45 Absätze, 70/70 Sätze, 0 Fehler, 0 Warnungen. Keine `@nicht-modelliert`-Stelle, daher nichts zu den Begründungen.
* hinweise: 0 Fehler, 0 Hinweise, 91 Rechtssatz-Zitate geprüft.
* mutiere: nicht neu gelaufen (Worktree nicht gebaut). Endstände aus den Modulköpfen: Zwangsverwaltung97 74/59/57/2 überlebt, Pfandrecht88 62/50/44/6 plus Nachlauf 6/4/4/0, Weiterer94 14/12/11/1, Bestellung99 84/74/66/8, Wirkung102 69/56/51/5. Jede Überlebenden-Gruppe ist im Kopf begründet (Kleene-und, `beide5b`, `gleicherRang` symmetrisch; Schalter von `bekanntmachung71`); die Gründe tragen. Definitionen ohne Killer sind mit Handmutanten behandelt. Unbehandelte Zeilen: keine. Anmerkung: „`enthaltung99` mit verneinter Übergabe oder Genehmigung in der Wortlaut-Sicht überlebt, der Wortlaut liest beide nicht“ ist richtig, die Parameter wirken in der anderen Sicht.

## Satz für Satz

* § 88: in Ordnung. `hindernis88` mit „grundsätzlich“ als `ausgeschlossen` (Ausnahmen nicht modelliert) ist offen benannt, gerade noch vertretbar. Die Bewilligung nimmt die Höchstbetragshypothek nicht als Eingabe (begründet mit RS0105079).
* § 89: Abs 1, Abs 3 in Ordnung. Abs 2: Befund 3. Das Fristende (14 Tage, § 126 Abs 2 ZPO, keine Hemmung, 24. 11. gibt 9. 12.; 14. 11. gibt 30. 11.; 30-Tage-Vergleich 24. 12.) rechnet richtig, Tagesarithmetik und Wochentage stimmen. Wirkung gegen Erwerber (`wirkung89`) in Ordnung.
* § 90: in Ordnung (`vorausgehend` mit Gleichtag `offen`, RS0002729 als `offen` bei Eigentümerwechsel ohne feststehende Zustimmung).
* § 91, 92: in Ordnung (`pfaendung91` mit Null Cent `none`, notwendige Bedingungen mit `kombiniere`).
* § 93: in Ordnung (Ordnungsvorschriften als Listen, keine Rechtsfolge erfunden).
* § 94: in Ordnung (`fehlend94`, Brücke zu § 91 sinnvoll).
* § 95: in Ordnung (Abs 1 Satz 1 „sofern“ nicht abschließend: fehlende Voraussetzung `nichtGeregelt`; Satz 2 `ausgeschlossen`; Abs 3 Gleichtag `offen`); Befund 4 (Satz `einschraenkung95_vertrag`).
* § 96: in Ordnung (`verweis96`), Befund 5 (zweiter Teil von `wirkung96_baurecht`); Befund 2 (Konsistenz).
* § 97: in Ordnung. Abs 4: beide Bezugstage, Jahrestag `offen`, keine Fristverschiebung, `none` bei Bewilligung vor Antrag; richtig. Abs 3: `offen` bei anderem Objekt nur, wo die Grundregel die Ausfertigung verlangt; richtig. Befund 2 betrifft § 98 Abs 2.
* § 98: Abs 1, 3, 4 in Ordnung; Abs 2 Befund 2.
* § 98a: in Ordnung (Gleichtag `offen`, Hinweis ohne Rechtsfolge).
* § 99: Abs 1 Befund 1; Abs 2, 3 in Ordnung. `bestellung99` über § 79 stimmt mit Verwalter79.
* § 99a, 99b: in Ordnung (`aufschiebung99b`: Grenze, Vorbehalt, Forderung 0 `none`).
* § 99c: in Ordnung; „Im Übrigen“ erst nach Satz 1 und 2 richtig umgesetzt (Satz 2 geht vor); Befund 4 (`loeschung99c_vorrang`), Befund 5.
* § 100: in Ordnung. § 101: Satz 1, 2 in Ordnung (Fristfunktion wiederverwendet); Satz 3 Befund 6.
* § 102: in Ordnung (Lesart `Lesart102`, Superädifikat mit Protokoll als Eingabe, siehe Frage 4); Abs 3 erbt Befund 2.
* § 103, 104: in Ordnung (Gleichzeitigkeit `offen`, Rang über `GBG.Rangordnung`).
* § 105: in Ordnung (RS0002524 als Sicht „nur dann“; Wortlaut nur hinreichend gelesen); Befund 4 (`raeumung105_gesundheit`).

Antworten auf die Fragen des Autors:

1. Die Kette § 89 Abs 2 EO, § 75 Abs 2 GBG, § 23 Abs 1 AußStrG, ZPO-Fristen ohne § 222 ist für die Verschiebung nach § 126 Abs 2 ZPO plausibel und gegen die Quelle gelesen; der feste Weg statt `rahmen7` ist richtig, weil es um GBG und AußStrG geht, nicht um § 78 EO. Offen bleibt die GBG-eigene Fristregelung (§§ 81, 82; Befund 3). Antrag nach § 464 Abs 3 ZPO als Eingabe mit zwei Lesarten und `offen` bei Abweichung: richtig und ehrlich (`rekursRechtzeitig89` rechnet beide Lesarten; Satz `rechtzeitig89_gegen_65`).
2. §§ 75 und 123 GBG: Text in `.ris-cache/NOR40047035.txt` und `NOR12025638.txt` stimmt mit dem Zitat im Kopf überein (§ 75 Abs 2 und § 123 Abs 1 wörtlich). Schlüssel `10001700/p…` in Pfandrecht88 durchgehend; stand-Einträge mit Hash `norm-text-v1`, Datum 20. 12. 2026, Datei Pfandrecht88. Der Hash selbst wurde nicht neu berechnet (Gate-Spalte `src`).
3. RS0002729: richtig gekennzeichnet (als frühere Rechtslage, nicht als Sicht, gerechnet als `offen`). Kleiner Vorbehalt: „Rechtslage 1929“ ist wie bei den anderen Rechtssätzen aus dem Inhalt gefolgert; das steht an der einen Stelle (`Pfandrecht88.lean:64`) als Tatsache, anderswo als Folgerung.
4. Superädifikat: Protokoll-Anmerkung als Eingabe `protokoll : Option Nat` (`anmerkungZeitpunkt102`) ist vertretbar und konsequent in §§ 102 bis 104 verwendet; die zweite Quelle `Einleitung97.anmerkung` wird für das Superädifikat ignoriert (Satz `anmerkungZeitpunkt102_superaedifikat`), ein widersprüchlicher Eintrag ist damit ungefährlich.

## Eigene Mutanten

Keine (Worktree nicht gebaut; Endstände plausibel, keine Definition mit unplausiblem Stand).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Hash-Neuberechnung und Wortlaut-Zitate (Gate `src`, `zitate`); GBG §§ 81, 82 (nicht im Zwischenspeicher); die nicht gelesenen Treffer zu §§ 88, 97, 99, 105; Beweise in Tactic-Form im Einzelnen (nur gelesen, nicht gebaut); `Verwalter79`, `Rekurs65` selbst (nur die Aufrufstellen).
