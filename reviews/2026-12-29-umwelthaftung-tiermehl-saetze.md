# Review der Lean-Aussagen: Umwelthaftung (Bgld., Stmk.) und Tiermehl-Gesetz

Geprüft: Sätze, Beispiele, Definitionen, Fragen, Köpfe, Befunde gegen die gespeicherten Normtexte. Kein Lean-Lauf, kein RIS-Abruf.
Kürzel: U = `Umwelthaftung/Anwendung.lean`, S = `StmkUHG/…`, B = `BgldUHG/…`, V/G/St = `TiermehlG/{Verfuetterung,Geltung,Strafen}.lean`, FT = `Fragen/TiermehlG.lean`.

## Geänderte Lesart Stmk. (§ 15 Abs 4 entfallen, § 22 Abs 1 VStG)
Bestätigt: Der Wortlaut des § 22 Abs 1 VStG („Soweit die Verwaltungsvorschriften nicht anderes bestimmen …“) trägt `keineGerichtsvorbehalt`; § 15 und § 19 Abs 1 Stmk. UHG bestimmen nichts anderes. Materialien nicht gelesen (ausgewiesen).

## Befunde
Kein Fund der Klasse 1.

1. **Klasse 2 – FT `frage_milch_2004`, V `beispiel_milch_2002_und_2004`.** Gefragt ist, ob die Ausnahme für Milch noch gilt; die Antwort „Offen“ sagt zugleich, sie sei gestrichen (also „Nein“). Offen ist, ob Milch verboten ist. Zudem setzt die Eingabe `vtp := true` (Stoff fällt unter das Verbot), die Prosa sagt, gerade das sei unentschieden; `offen` kommt im Code nur aus der geltend gemachten `ausnahme`. Frage und Docstring neu fassen.
2. **Klasse 2 – `site/befunde.md`, „Tiermehl-Verfütterungsverbot“.** „Ausnahmen für andere Tiere als Wiederkäuer“ ist zu eng: Z 4 (Milch) und Z 2 (Gelatine, nach Herkunft) sind nicht auf diese Zieltiere beschränkt; das Modell gibt für Milch an Wiederkäuer `ausgenommen`.
3. **Klasse 2 – V `wiederkaeuer_schliesst_fischmehl_aus` und Kopf.** „Fischmehl an Rinder bleibt verboten“ ohne Fassung; bewiesen nur `.grundfassung`. Für `.anpassung2004` gibt derselbe Fall `offen`. Fassung nennen.
4. **Klasse 2 – V `verboten_ohne_ausnahme`.** „Stoff des § 2 Abs 1 … in jeder Fassung“: ab 2004 meint `vtp` Stoffe des § 3 Abs 1 und 3 (so der eigene Kopf); § 2 Abs 1 ist ersetzt.
5. **Klasse 2 – G `stand`, `stand_vor_gelesenAb`, Kopf.** „noch nicht in Kraft (nicht geregelt)“ und „Vor dem Inkrafttreten“ sind falsch: Das Gesetz gilt seit 1. 1. 2001; `none` heißt bis 10. 7. 2001 „Fassung nicht gelesen“.
6. **Klasse 2 – S `## Befunde`, U `Pflicht.duldung`.** „Die Duldungspflicht (§ 5 Abs 5, § 6 Abs 4, § 7 Abs 4) hat im Stmk. UHG keine Strafdrohung“: Diese Absätze des Stmk. UHG enthalten keine Duldungspflicht (nur Bewilligungsfreiheit). Sagen, dass das Stmk. UHG dort keine nennt.
7. **Klasse 2 – `site/befunde.md`, Umwelthaftung.** Die Überschrift „Verwaltungsstrafen sind kein Ersatz für die Zeitregel“ sagt etwas, das kein Satz und kein Modul zeigt, und passt nicht zum Text darunter.
8. **Klasse 3 – Sätze, die nur Definitionen entfalten.** U `hoechstbetrag_stufen`, St `hoechstbetrag_beispiele`, `strafe_grenze_2002`, `gerichtlich_nicht_vu`, G `stand_grenze_2002/2004`, `stand_vor_gelesenAb` sind nicht „ausgewiesen“; mehrere stehen als Schlüsselsätze in `-- Modultabelle:`. B und S haben gar keinen Satz, die Modultabelle nennt dort Definitionen.
9. **Klasse 3 – U `strafeAllgemein`, `strafe_anwendbar_eq`.** Keine Strafbestimmung benutzt die Funktion (Rest ohne Gerichtsvorbehalt); der Satz bindet daher nichts an die Landesgesetze. Streichen oder so benennen.
10. **Klasse 3 – U `## Nicht modelliert`.** „die Strafbarkeit wird im Modell nicht als Frage gestellt“ widerspricht `Strafe.wertung` („ob die Handlung … strafbar ist“).
11. **Klasse 3 – U `anwendung`.** Unmögliche Eingabe (Emission nach dem Prüftag) ergibt `anwendbar` bzw. eine Strafe.
12. **Klasse 3 – `frage_stmk_auskunft_strafe`.** „Ja, bis 15 000 Euro“ nennt die nötige Annahme nicht, dass das Gesetz zeitlich anwendbar ist (Emission und Tätigkeit nach dem 11. 2. 2010).
13. **Klasse 3 – S `## Befunde` Punkt 1.** „gilt durchgehend … nichts geändert“ ohne den Zusatz „Lesart nach dem Wortlaut“, den Kopf und U tragen.
14. **Klasse 3 – V `beispiel_stichtag`.** „am 1. April 2002 gilt die Fassung 2002“: Das Ergebnis `ausgenommen` ist in der Grundfassung gleich, zeigt den Wechsel also nicht. Gelatine und Dicalcium (`bedingungsAusgang`-Zweige) haben kein Beispiel.
15. **Klasse 3 – V `Ausnahme`.** Ab 2004 lässt sich eine EU-Ausnahme nur über einen Konstruktor der alten Liste geltend machen; wer keinen passenden findet, bekommt mit `.keine` `verboten`. Die Annahme steht im Kopf, nicht am Typ.
16. **Klasse 4.** B `## Befunde` „Beispiele oben“ (sie stehen darunter); U „Grenzbeispiele der Module (12. und 13. Jänner 2040)“ stehen nur in U; G/V/St-Docstrings nennen den Tag `d`, der Parameter heißt `stichtag`; St Kopf doppelt „(frühere Fassung, nicht gelesen)“ und „nach dem Stichtag“ statt „ab“; G Kopf nennt § 2 ab 7. 3. 2001 gelesen und zugleich bis 10. 7. nicht gelesen; „…“ um eigene Wörter bzw. Überschriften („nicht geregelt“, „Zielbestimmung“, „seit 2010-01-12“) statt ‚…‘.

In Ordnung: Alle Fragen beginnen mit Ja, Nein oder Offen; Ausgänge von `Anwendung`, `Strafe`, `Ergebnis`, `Ausgang` haben Beispiele; die geprüften Normzitate stimmen.

## Verdict
Klasse 1: 0. Klasse 2: 7 (1 bis 7). Klasse 3: 8 (8 bis 15). Klasse 4: 1 Sammelpunkt. Befunde 1 bis 7 vor der Endprüfung beheben.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 Milch-Frage | neu gefragt (Verbot für Milch an Rinder); `offen` hängt an der EU-Ausnahme |
| 2, 7 Befundzeilen | Text und Überschrift berichtigt |
| 3, 4, 5 | Fassung genannt, Docstrings berichtigt |
| 6 Duldung Stmk. | umformuliert: § 15 droht dafür keine Strafe an |
| 8 ausgewiesene Sätze | gekennzeichnet; je Land ein Satz `vor_inkrafttreten_keine_strafe` mit Beispiel, er steht in der Modultabelle |
| 9 `strafeAllgemein` | samt Satz gestrichen |
| 10, 12, 13 | Texte berichtigt |
| 11 Prüftag vor Emission | `offen`, mit Beispiel |
| 14 Beispiele | Gelatine und Dicalciumphosphat ergänzt; `beispiel_stichtag` zeigt nur, ob eine Fassung gelesen ist |
| 15 EU-Ausnahme | eigene Eingabe, siehe Review Tiermehl |
| 16 | teilweise (Wortwahl) |
