# Review OG Allaussagen und Fragen (§§ 106 bis 124 UGB)

Gelesen: die vier Module `UGB/OGAnmeldungBeteiligungAllaussagen`, `UGB/OGGeschaeftsfuehrungAllaussagen`, `UGB/OGGesellschafterpflichtenAllaussagen`, `UGB/OGGewinnVertretungAllaussagen` und die vier zugehörigen Dateien unter `Fragen/`, dazu als Grundlage die Definitionen der Ausgangsmodule `OGAnmeldungBeteiligung`, `OGGeschaeftsfuehrung`, `OGGesellschafterpflichten`. Der Gesetzestext stammt aus den wörtlichen Zitaten in den Köpfen der Ausgangsmodule und aus `.ris-cache/NOR40069840.txt` (§ 124); es gab keine RIS-Abfrage. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md Abschnitt 3.2. Nicht gebaut.

**Urteil: nach Fixes übernehmen.** Keine verdrehte Ungleichung oder falsche Rundungsrichtung. Die Sätze sagen im Kern, was ihre Namen sagen; leere Hypothesen wurden nicht gefunden. Die Fehler liegen in der Prosa. Zeilenangaben beziehen sich auf die jeweilige Datei.

## Befunde

### Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine.

### Klasse 2 (direkter Widerspruch zu Text, Rechnung oder Satz)

1. **`Fragen/OGAnmeldungBeteiligung.lean`, `frage_nachschuss_verteilung` (Zeile 44): Euro statt Cent.**
   - Die Frage nennt „1001 Euro“, Satz und Antwort rechnen mit 1001 Cent (600 und 400 Cent, 1 Cent unverteilt).
   - Bei 1001 Euro (100 100 Cent) ergäbe 60 : 40 genau 60 060 und 40 040 Cent, ohne Rest.
   - Fix: in der Frage „1001 Cent (10,01 Euro)“.

2. **„Ausdrückliche“ Einwilligung steht nicht im Text (§ 112 Abs 2).**
   - Stellen: `OGGesellschafterpflichtenAllaussagen` Kopf (Zeile 22), Docstrings `einwilligung_geschaeftszweig` (Zeile 213) und `fiktion_nur_teilnahme` (Zeile 233), `Fragen/…`, `frage_fiktion_geschaeftszweig` (Zeile 37).
   - § 112 Abs 2 verlangt nur „ohne Einwilligung“. „Ausdrücklich“ steht in Abs 3 allein beim Bedingen der Aufgabe. Die Prosa schließt damit eine schlüssige Einwilligung aus. Das Feld `erteiltVonAllen` sagt nichts über die Form.
   - Fix: „ausdrücklich(e)“ an diesen Stellen streichen. Dasselbe Wort steht im Ausgangsmodul im Docstring von `einwilligungErteilt` (Zeile 277); dort mitkorrigieren.

3. **`Fragen/OGGeschaeftsfuehrungAllaussagen.lean`, `frage_widerspruch_einzel` (Zeile 25): „die Gefahr im Verzug erwähnt nur Abs 2“ ist falsch.**
   - Auch § 115 Abs 3 Satz 2 nennt sie („wenn nicht Gefahr im Verzug ist“).
   - Fix: „für die Zustimmung zu einer Handlung nennt sie nur Abs 2; Abs 3 betrifft die Abweichung von Weisungen“.

4. **`Fragen/OGAnmeldungBeteiligung.lean`, `frage_nachschuss_offen_oder_keine` (Zeile 37): „solange beides unentschieden ist“.**
   - Nach der Frage ist die Mehrheit beschlossen; offen ist nur die Unmöglichkeit der Fortführung. Bewiesen ist `nachschusspflicht false .ja .offen = .offen`.
   - Fix: „Offen, solange der Streit über die Fortführung nicht entschieden ist.“

5. **Offener Grund bleibt nicht immer offen (§ 117 Abs 3).**
   - Docstring `schadensersatz_mit_wichtigem_grund_nein` (`OGGeschaeftsfuehrungAllaussagen`, Zeile 276): „ist der Grund offen, ist das Ergebnis `offen` (siehe `schadensersatz_ja_gdw`)“. Gegenbeispiel: `schadensersatzBeiUnzeit false .offen = .nein` (`schadensersatz_ohne_unzeit_nein`). `schadensersatz_ja_gdw` sagt zu `offen` nichts.
   - `frage_kuendigung_zur_unzeit` (Zeile 34) nennt als allgemeinen Beleg `schadensersatz_mono`. Monotonie beweist nicht, dass das Ergebnis offen bleibt.
   - Fix: „bei Kündigung zur Unzeit“ ergänzen; die Verweise auf `schadensersatz_ja_gdw` und `schadensersatz_mono` streichen (in der Frage reicht das dritte Glied).

### Klasse 3 (mehr behauptet, als Text oder Satz tragen)

6. **`handlung_gesamt_gdw` (`OGGeschaeftsfuehrungAllaussagen`, Zeile 153): „ein Widerspruch ist dort unerheblich (§ 115 Abs 2)“.**
   - Abs 2 sagt zum Widerspruch nichts. Dass Gefahr im Verzug auch einen Widerspruch überwindet, ist eine Lesart der Definition. Der Kopf sagt nur „bleibt unberücksichtigt“, der Docstring verkauft es als Text.
   - Fix: „im Modell bleibt ein Widerspruch unberücksichtigt (Lesart; Abs 2 nennt ihn nicht)“. Dieselbe Kennzeichnung in der Antwort zu `frage_widerspruch_einzel` beim Gesamtfall.

7. **Kopf `OGGesellschafterpflichtenAllaussagen` (Zeile 21): „Die Gleichbehandlung ist genau dann gewahrt, wenn gleich behandelt wurde“.**
   - Bei ungleichen Voraussetzungen ist eine ungleiche Behandlung nach Satz 2 kein Verstoß. Das Modell gibt dort `offen`, nicht „nicht gewahrt“. Der Satz beweist nur, wann das Ergebnis `ja` ist.
   - Fix: „Das Modell gibt genau dann `ja`, wenn gleich behandelt wurde.“

8. **`Fragen/OGAnmeldungBeteiligung.lean`, `frage_anmeldung_alle_gesellschafter`: „schaden weitere Anmelder nie“.**
   - Im Satz der Frage steht dafür nur ein Zahlenbeispiel. Der Allsatz ist `alle_angemeldet_mono`.
   - Fix: als Konjunkt aufnehmen oder im Docstring nennen.

### Klasse 4 (kleinere Unschärfen)

9. Kopf `OGAnmeldungBeteiligungAllaussagen`, „Befunde“: führt `pflichtziffern_immer_erforderlich`, `nachschuss_vertrag_besteht` und `nachschuss_verteilung_laenge` an, deren Docstrings sie als ausgewiesene Entfaltung bezeichnen. Fix: in den Abschnitt „Ausgewiesene Entfaltungen“ verschieben.
10. `OGGeschaeftsfuehrungAllaussagen`: `pflicht_nachricht_unabhaengig_vom_verlangen`, `handlung_einzel_gefahr_unerheblich` und `kontrollrechte_unabhaengig` sind `rfl`, aber nicht als ausgewiesen gekennzeichnet; `kontrollrechte_unabhaengig` steht in den Befunden. Fix: kennzeichnen.
11. Docstring `massgeblich_vertrag_vor_gesetz` (Zeile 175): doppelter Satzanfang („Der Baustein `massgeblich`: Das Hilfsmittel `massgeblich` …“). Fix: einen streichen.
12. Kopf `OGGesellschafterpflichtenAllaussagen` (Zeile 30): „Die Dreimonatsfrist ist 89 bis 92 Tage … lang“ gilt für das rechnerische Ende vor der Verschiebung auf einen Werktag. Fix: „rechnerisch“ ergänzen.
13. Docstring `verbotUebertragungPfaendung_gdw` (`OGGewinnVertretungAllaussagen`, Zeile 367) und „Nicht modelliert“ (Zeile 43): „das Gesetz lässt etwa vertragliche Ausnahmen offen“ ist nicht belegt; § 124 Abs 3 nennt keine Vertragsklausel, § 108 erfasst § 124 nicht. Fix: „Ob der Vertrag weitere Ausnahmen zulassen kann, ist nicht geprüft.“

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Frage: „1001 Cent (10,01 Euro)“. |
| 2 | „ausdrücklich“ bei der Einwilligung in den neuen Modulen und Fragen gestrichen. Die gleiche Formulierung im Ausgangsmodul `UGB.OGGesellschafterpflichten` ist nicht geändert (offener Punkt). |
| 3, 4, 5 | Fragen und Docstrings wie vorgeschlagen eingeschränkt. |
| 6 | Als Lesart gekennzeichnet, auch in der Frage. |
| 7, 12, 13 | Formulierungen angepasst. |
| 8 | `frage_anmeldung_alle_gesellschafter` enthält jetzt auch den Allsatz aus `alle_angemeldet_mono`. |
| 9, 10, 11 | Entfaltungen ausgewiesen bzw. verschoben, doppelter Satzanfang gestrichen. |

## Nachtrag: zweite Gegenlesung aller acht Module

Eine weitere Gegenlesung ohne Kenntnis der Definitionsmodule fand keine Funde der Klasse 1, vier der Klasse 2 und zwölf der Klasse 3.

| Nr | Fund | Erledigung |
|---|---|---|
| 1 | `verteilung`: Rückfall auf Kapitalanteile trotz ungleicher Mitwirkung | Definition im Ausgangsmodul korrigiert (`abredeErfasst`; siehe `CORRECTIONS.md`); Satz `verteilung_rueckfall_ungleich_offen` |
| 2 | Lauter Gewichte null: jedem 0 zugewiesen | `verteilung` gibt `offen`; `anteilsbetraege` bleibt reine Rechenfunktion |
| 3 | `verfuegungUeberAnteilZulaessig` mit Vertragsklausel fragt den Dritten nicht | Im Docstring als Grenze genannt, Definition unverändert |
| 4 | § 240: Docstring sprach von Umsätzen statt Tätigkeitsbereichen und Märkten | Berichtigt |
| 5 | § 240 Satz 2 als `nichtGeregelt` | Im Docstring und Kopf benannt, Definition unverändert |
| 6 | § 121 Abs 2 spricht nur vom Gewinn | Im Satz und Kopf benannt |
| 7 | Frage zum Arbeitsgesellschafter ohne § 121 Abs 3 | Frage und Antwort ergänzt |
| 8, 9 | § 116 bei Einzelgeschäftsführung nicht geprüft; Übertragung an niemanden | Als Grenze genannt |
| 10 | Nichtzutreffen ist RS0125598, nicht Wortlaut des § 246 Abs 2 | Zugeschrieben |
| 11 | Docstring zu § 238 Abs 2 verkürzt | Vollständig wiedergegeben |
| 12, 13, 14 | Beginntag, Verschiebung des Fristendes, Addition der Sperrgründe | Als Lesart oder Annahme gekennzeichnet |
| 15 | Docstring zu `entnahme_ja_gdw` widersprach `entnahme_nein_gdw` | Berichtigt |
| 16 | `folgewert` ohne § 264 Abs 2 Satz 2 | Als Annahme genannt |
