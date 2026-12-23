# Review: Landes-Veranstaltungsgesetze Tirol, Vorarlberg, Salzburg

Hinweis der Maintainer: Stand vor der Schlussprüfung; Code und Verweise auf Arbeitsdateien können überholt sein (siehe `2026-12-23-pr1309-maintainer.md`).

## Ergebnis
Nicht abnahmereif: Salzburg § 13 Abs 2 lit b hat eine falsche Uhrzeit, mehrere Antworten und Funktionen geben Lesern ein falsches Ergebnis, und die Fragen passen nicht mehr zum geänderten Tirol-Modul (TirVAG wurde während des Reviews bearbeitet; geprüft ist der Stand von 16:16).

## Funde
1. **Klasse 1** · SbgVAG `ausgenommen`, Dateikopf, Docstring, Annahme 4: lit b steht mit Ende 22:00 (1320). Der Text sagt „nicht vor 7:00 Uhr beginnt und **nicht nach 24:00 Uhr** endet“; 22:00 gilt nur für lit c. Das Zitat im Kopf ist damit verfälscht, ABGLEICH.md hat denselben Fehler. Korrigieren (1440) und Grenzsätze für 24:00 (lit b) und 22:00/22:01 (lit c) ergänzen; bisher prüft kein Satz ein Ende.
2. **Klasse 1** · SbgVAG `karfreitagVerboten`, `frage_salzburg_karfreitag`: § 23 Abs 1 verbietet Veranstaltungen, die den Charakter stören **oder** die religiösen Gefühle zu verletzen geeignet sind. Das Modell hat nur das erste Merkmal; die Frage antwortet „Nein“ allein aus „stört nicht“ und widerspricht damit ihrem eigenen Antworttext. Zweite Eingabe ergänzen.
3. **Klasse 1** · `frage_vorarlberg_schaustellung`: „Ja: Die Bezirkshauptmannschaft muss eine Bewilligung erteilen, wenn …“ ist falsch. § 5 Abs 1: die Veranstaltung **bedarf** einer Bewilligung; erteilt werden darf sie nur unter Abs 3 und 4. Auch die Ausnahme nach Abs 2 (Bewilligung eines anderen Bundeslandes) fehlt in der Antwort.
4. **Klasse 1** · TirVAG `Veranstaltung.art`, `rechtzeitig`: `art` hängt nicht an `besucher`. `{besucher := 1500, art := .grund}` gilt nach vier Wochen als rechtzeitig, obwohl § 6 Abs 2 lit a sechs verlangt. Frist aus Besucherzahl und Straßenmusik ableiten; beides zusammen → `.offen`. Außerdem zählt § 4 Abs 2 „Besucher“, § 6 Abs 2 lit a „Personen gleichzeitig“; ein Feld für beides.
5. **Klasse 1** · TirVAG `rechtzeitigStatus`: Ist der rechnerische Tag ein Nichtwerktag, ist **jede** spätere Anmeldung `offen`, auch nach dem Beginn. Eine Verschiebung reicht höchstens bis zum nächsten Werktag; danach `.nein`. Zum `.offen`-Zweig gibt es keinen Satz. AGENTS verlangt zudem die Bausteine aus `Grundlagen/Fristende.lean`.
6. **Klasse 1** · `Fragen`, beide Tirol-Sätze: `rechtzeitig … = false/true`, die Funktion liefert jetzt `Wertung` (`.ja/.nein/.offen`). Das sollte nicht typprüfen.
7. **Klasse 1** · TirVAG „Nicht modelliert“: § 6a „ab 500 gleichzeitigen Besuchern“. Der Text sagt „mehr als **1.500**“ (auch § 6 Abs 3 lit f).
8. **Klasse 2** · TirVAG Abschnitt „Geltungsbeginn“: behauptet „offen“ für Anmeldungen vor früheren Änderungen der §§ 4, 6, 32. `gilt` prüft nur ab 1. 12. 2003; ein Beginn 2010 liefert `ja/nein`. Die Wendung „die zum Zeitpunkt … weiterzuführen“ stellt § 33 Abs 1 falsch zusammen: Satz 1 ordnet die Anwendung an, Satz 2 betrifft anhängige Verfahren.
9. **Klasse 2** · TirVAG Docstring `anmeldepflichtig`: „nur bei `ausnahmeListe = false` ausgenommen“ ist verkehrt (nur bei `true`).
10. **Klasse 2** · VbgVAG Docstring `spiel_verboten_beispiele`: „Glücksspiel …, bei dem der Zufall nicht überwiegt“ ist ein Geschicklichkeitsspiel. `spiel_erlaubt_bei_geringen_betraegen` nennt auch das Zufallsspiel „erlaubt“; es fällt nur nicht unter § 9 Abs 1 (§ 1 Abs 3 nimmt das Glücksspielwesen aus).
11. **Klasse 2** · VbgVAG Befunde: „zwei Ausnahmen“ – mit § 9 Abs 3 (Verordnung) sind es drei. „Die Vier-Wochen-Anzeige ersetzt nur die Bewilligung eines anderen Bundeslandes“ ist verdreht: die fremde Bewilligung samt Anzeige ersetzt die Vorarlberger.
12. **Klasse 2** · SbgVAG Titel/Modultabelle nennen § 4 „Bewilligung“, aber keine Definition bildet § 4 ab; `ausgenommen` und `istGrossveranstaltung` setzen „nicht bewilligungspflichtig/anmeldepflichtig“ still voraus.
13. **Klasse 2** · SbgVAG „Nicht modelliert“: § 7 bis § 12 sind Bewilligungsvorschriften, nicht Stätten/Ordnerdienst; eine „Frist bis vier Wochen“ in § 11 gibt es nicht; § 4 hat keine Abs 3 bis 5; anhängige Verfahren stehen in **§ 33 Abs 5** (altes Recht gilt weiter), nicht in Abs 2 bis 3.
14. **Klasse 3** · Geltungsbereich und „öffentlich“ fehlen in allen drei Modulen und bei „Nicht modelliert“: Tirol §§ 1, 2; Vorarlberg § 1 (Gewerbe, Glücksspiel, Spielapparate ausgenommen); Salzburg § 1 Abs 4 (u. a. Schulen, Spielplätze, Filme im Freien bis 500).
15. **Klasse 3** · SbgVAG: § 13 Abs 3 (Gemeindeverordnung befreit Kleinveranstaltungen) fehlt; § 13 Abs 2 lit b auch „gemäß § 17 Abs 2 lit b“; § 3 Abs 2 letzter Satz (Ordner, Behördenorgane zählen nicht) fehlt an `teilnehmer`.
16. **Klasse 3** · VbgVAG `spielVerboten`: § 9 Abs 3 ist keine Eingabe; die Antwort „Nein“ der Spielfrage nennt die Verordnung nicht. `ersetztDurchFremde`: Anschluss der Bewilligung und §§ 3, 4 („bleiben unberührt“) fehlen. `anzeigeRechtzeitig`: 12. 6. 2027 ist ein Samstag, 13. 6. ein Sonntag; die Verschiebung ist als offene Lesart zu führen, nicht als hartes `false` (wie in TirVAG, mit Fund 5).
17. **Klasse 3** · TirVAG Strafen: § 32 Abs 2 lit a (ohne Anmeldung oder trotz Untersagung, bis 15.000 €), der wichtigste Fall, fehlt im Kopf; ebenso der Auffangrahmen Abs 3 (bis 5.000 €). Straßenmusik ist von der Brauchtums-Ausnahme ausgenommen (§ 4 Abs 2 lit e), nicht genannt.
18. **Klasse 4** · `spiel_verboten` (Modultabelle, Befunde) gibt es nicht (heißt `spiel_verboten_beispiele`). VbgVAG Kopf: „§ 15 LVB40032982 ff.“ falsch (LVB40032987; …982 ist § 1); § 5 ist „Fassung 38/2002, 78/2017“, nicht „78/2017 und 44/2013“.
19. **Klasse 4** · SbgVAG Zitat § 30 Abs 2: „[...] zu bestrafen“ steht so nicht im Text. TirVAG „§ 13 (periodische Überprüfung)“ ist „Behebung von Mängeln“. TirVAG Befund „bei 1.001 nicht mehr [Grundfrist]“ beweist `schwelle_1000_1001` nicht. `strafe_*`-Sätze vergleichen nur Konstanten und gehören nicht in Modultabelle/Befunde. `tools/zitate.py` meldet in allen drei Modulen nicht gefundene Zitate; vor dem Commit klären.

## Schritt 1 (eigene Antworten)
- Tirol: 1.000 → vier Wochen, ohne Anmeldung nur bei Ausnahme und ohne Beeinträchtigung; 1.001 → anmeldepflichtig, sechs Wochen. 28 und 29 Tage vorher: beide rechtzeitig. Fest 1.200, 18. 5.: zu spät (Stichtag 4. 5.). Straßenmusik 8. 6.: rechtzeitig.
- Vorarlberg: genau vier Wochen vorher rechtzeitig; Geschicklichkeit überwiegt, erwerbsmäßig, nicht geringe Beträge → verboten (vorbehaltlich Abs 2, 3); Wanderzirkus mit gefährlicher Anlage → bewilligungspflichtig, außer Abs 2.
- Salzburg: 2.000 klein, 2.001 groß; 500 Plätze ausgenommen, 501 nicht; 6:59 nicht, 7:00 ja (Ende lit b 24:00, lit c 22:00); 7 Werktage rechtzeitig, 6 nur bei außergewöhnlichen/unvorhersehbaren Umständen; Karfreitag nur bei Störung oder möglicher Verletzung religiöser Gefühle.

## Nicht geprüft
- Rechtsprechung (noch nicht geliefert), Materialien, frühere Fassungen, Verordnungen.
- Kein Build und keine Gates gelaufen (`lake` in dieser Sitzung nicht gefunden); Fund 6 ist aus den Typen geschlossen. `tools/zitate.py` lief nur über die drei Module.

## Erledigung

Stand nach den Korrekturen (Modul-Dateien in `AustrianLawLean/TirVAG/`, `VbgVAG/`, `SbgVAG/`, Fragen in `AustrianLawLean/Fragen/LandesVeranstaltungenRest.lean`).

| Fund | Erledigung |
|---|---|
| 1 Salzburg § 13 Abs 2 lit b, 24:00 | behoben: `.staette` mit `ende ≤ 1440`, lit c bleibt 22:00; Grenzsätze ergänzt (`ausnahme_anmeldung_grenze`, `ausnahme_gastgewerbe_grenze`). |
| 2 Salzburg § 23 Abs 1, religiöse Gefühle | Eingabe umbenannt im Befund: „stört oder verletzt religiöse Gefühle“; Frage nennt die Annahme. |
| 3 Vorarlberg „muss erteilen“ | Antwort neu gefasst: die Veranstaltung bedarf einer Bewilligung; Abs 2 (fremde Bewilligung) als nicht geprüft genannt. |
| 4 Tirol `art` unabhängig von `besucher` | behoben: `Veranstaltung.fristTage` leitet die Frist aus `besucher` und `art` ab (`Art` ohne `mehrAlsTausend`). |
| 5 Tirol Nichtwerktag: jede spätere Anmeldung `offen` | behoben: `naechsterWerktag`; `offen` nur bis zum nächsten Werktag, danach `nein` (`frist_samstag_offen`). Die Bausteine aus `Grundlagen/Fristende` werden nicht verwendet; die Feiertage kommen aus `ARG.Feiertage`, Karfreitag und 24. 12. sind gesondert geprüft. |
| 6 Fragen mit `true`/`false` | behoben: `.ja`/`.nein`; Befehl `decide +kernel`, Modul baut. |
| 7 Tirol § 6a „ab 500“ | behoben: „mehr als 1.500“ (Text gelesen). |
| 8 Tirol Geltungsbeginn | behoben: Abschnitt auf `gilt` ab 1. 12. 2003 eingeschränkt; § 33 Abs 1 Satz 1 und 2 getrennt wiedergegeben; ältere Fassungen als nicht geprüft benannt. |
| 9 Tirol `anmeldepflichtig`-Docstring | behoben (`= true`). |
| 10 Vorarlberg Docstring Glücksspiel/Geschicklichkeit | teilweise: Die Beispiele heißen „Spiel“; die Ausnahme nach § 1 Abs 3 (Glücksspielwesen) ist in „Nicht modelliert“ genannt. Keine Umbenennung der Beispielnamen. |
| 11 Vorarlberg Befunde „zwei Ausnahmen“, verdrehter Satz | behoben: Befund neu gefasst; § 9 Abs 3 als dritte Ausnahme genannt. |
| 12 Salzburg § 4 nicht definiert | teilweise: in „Nicht modelliert“ benannt, dass `ausgenommen` und `istGrossveranstaltung` die Nichtbewilligungspflicht voraussetzen. Kein eigener Tatbestand. |
| 13 Salzburg Nicht modelliert (§ 7 bis 12, § 11-Frist, § 4 Abs 3 bis 5, § 33 Abs 5) | teilweise: Abs-Zählung korrigiert (§ 4 Abs 2, § 33 Abs 2 und 5); § 11-Frist bleibt im Text, weil die gelesene Datei `par11` sie enthält; Prüfung dieser Frage im Gesetzestext offen (PR.md). |
| 14 Geltungsbereich (§ 1 Tirol, Vorarlberg, Salzburg) | teilweise: in „Nicht modelliert“ genannt; die Tatfrage „öffentlich“ ist Voraussetzung aller Fragen. |
| 15 Salzburg § 13 Abs 3, § 3 Abs 2 letzter Satz, § 17 Abs 2 lit b | teilweise: § 13 Abs 3 und § 3 Abs 2 in „Nicht modelliert“ mit Eingabe-Hinweis; `teilnehmer` als bereinigte Zahl. |
| 16 Vorarlberg § 9 Abs 3, Anschluss der Bewilligung, `anzeigeRechtzeitig` 12./13. 6. | behoben für die Anzeige (offen bei Samstag/Sonntag); § 9 Abs 3 und Anschluss nicht modelliert, genannt. |
| 17 Tirol § 32 Abs 2 lit a und Abs 3, Brauchtums-Ausnahme | teilweise: in „Nicht modelliert“ genannt. Keine Modellierung. |
| 18 Modultabelle `spiel_verboten`, Vorarlberg Kopfzitate | behoben: Name korrigiert, `§ 15 LVB40032987`, Fassungsangabe § 5. |
| 19 Salzburg § 30 Zitat „[...]“, Tirol § 13, Befund 1.001, Konstanten-Sätze, zitate.py | behoben: Zitat ohne „[...]“, § 13 als „Behebung von Mängeln“, Befund 1.001 gestrichen; Konstanten-Sätze bleiben als Strafrahmen-Sätze, `zitate.py` offen (RIS-Lauf nicht möglich). |

Offen nach dieser Runde: Rechtsprechung (LVwG, VwGH), Materialien, Vorarlberg § 16, `zitate.py`-Lauf und die Burgenland- und Oberösterreich-Teile (nicht im Paket).
