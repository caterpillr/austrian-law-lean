# Review: Bergführer- und Bergsportführergesetze Vorarlberg, Salzburg, Kärnten

## Scope

Semantische Prüfung (Normtext, Logik, Lean) von `VbgBergfG/Bergfuehrer.lean` (§ 4), `SbgBSFG/Bergfuehrer.lean` (§ 13),
`KtnBSFG/Bergfuehrer.lean` (§ 4 Abs 2, § 5) und `Fragen/Bergfuehrer.lean` gegen die zwischengespeicherten RIS-Texte.
Nicht geprüft: Kompilierung, Rechtsprechung, nicht vorgelegte Paragraphen. Die Blockzitate stimmen mit dem Text überein (Ausnahme F9).
Die Vergleiche zum 18. Geburtstag und zum zehnten Jahrestag entsprechen den ausgewiesenen Lesarten; alle Fragen beginnen mit Ja, Nein oder Offen.

## Findings

**F1 (wesentlich): Kärnten, `lesartBeschraenkt` / `verlaesslichkeit`: Gewinnsucht wird durch `offen` verdrängt.**
§ 5 Abs 2 lit b schließt bei nicht getilgter Gewinnsuchttat aus; Abs 3 nennt sie nicht. Gegenbeispiel: `gewinnsucht := true`,
`vorsaetzlichSchwer := true` (oder `sittlichkeit := true`), `getilgt := false`, `beschraenkt := true` ergibt `offen` statt `nein`.
Der Befund ‚Gewinnsucht schließt … aus, auch bei beschränkter Auskunft‘ ist damit falsch; `gewinnsucht_nein` prüft nur den Fall ohne die
anderen beiden Merkmale. Abhilfe: `lesartBeschraenkt` zusätzlich `!a.gewinnsucht` verlangen und einen Satz dazu.

**F2 (wesentlich): Salzburg, Befunde zu `verurteilt_ohne_tilgung_nicht_verlaesslich`: Aussage verdreht.**
Dort steht: ‚eine Tilgung oder die beschränkte Auskunft hebt ihn nicht auf‘. § 13 Abs 3 sagt das Gegenteil (‚es sei denn, …‘), ebenso
`abs3Ausschluss` und der Satz `tilgung_hebt_ausschluss`.

**F3 (wesentlich): Vorarlberg, Befunde und `-- Modultabelle`: `konzession_ja_nur_wenn` existiert nicht.**
Der behauptete Allsatz (ja setzt Staatsbürgerschaft, Alter, Eignung, Befähigung, keinen Ausschluss voraus) ist nicht bewiesen.

**F4 (wesentlich): Vorarlberg, `frage_vbg_verurteilung_nein`: Annahme fehlt.**
§ 4 Abs 3 verlangt ‚weder getilgt … noch der beschränkten Auskunft … unterliegt‘. Die Frage sagt nur ‚nicht getilgt‘, die Antwort ‚Nein‘
gilt nur ohne beschränkte Auskunft (im Satz still `getilgtOderBeschraenkt := false`). Die Salzburger Frage nennt diese Annahme.

**F5 (wesentlich): Salzburg und Kärnten, `bewilligung` / `genehmigung`: notwendige Bedingung als hinreichende geführt.**
§ 13 Abs 1 (‚dürfen nur … erteilt werden‘) und § 4 Abs 2 (‚darf nur erteilt werden, wenn‘) sagen nicht, dass bei Erfüllung zu erteilen ist
(anders Vorarlberg: ‚ist … zu erteilen‘). Beide Funktionen geben dann `ja`, ohne das als Lesart auszuweisen (AGENTS.md, ‚nur … wenn‘).
Abhilfe: `ja` ausdrücklich als ‚Erteilung nicht ausgeschlossen‘ benennen und im Kopf sagen, oder `offen`.

**F6 (klein): Salzburg, `Antrag`: ‚natürliche Personen‘ fehlt.**
§ 13 Abs 1 nennt sie als Voraussetzung; es gibt weder ein Feld noch eine ausgewiesene Annahme.

**F7 (klein): Kärnten, `Antrag.vorsaetzlichSchwer` / `sittlichkeit`: Rechtskraft und Sittlichkeit aus Abs 2 auf Abs 3 übertragen.**
§ 5 Abs 3 sagt ‚verurteilt worden ist‘ (ohne ‚rechtskräftig‘) und ‚gegen die Sittlichkeit‘; Abs 2 ‚rechtskräftig verurteilt‘ und ‚öffentliche
Sittlichkeit‘. Beides steht in einem Feld, das Rechtskraft verlangt; die Gleichsetzung ist nicht ausgewiesen.

**F8 (klein): Kärnten, Befunde zur Wortlautfrage.**
Abs 3 ‚macht‘ keine Ausnahme von Abs 2: Er ist ein weiterer Ausschlussgrund und sagt zur beschränkt auskunftsfähigen Verurteilung nichts.
Nach dem Wortlaut von Abs 2 (‚jedenfalls dann nicht gegeben‘) folgt `nein`; `offen` ist eine systematische Lesart und sollte so heißen.
Der Befund widerspricht sich (‚Ausnahme‘ / ‚sagt nur, was nicht verlässlich gilt‘); gleiches in `frage_ktn_beschraenkt_offen`.

**F9 (klein): Kärnten, Docstrings `abs2Ausschluss` und `vorsaetzlich_ohne_tilgung_nein`.**
‚„jedenfalls nicht“‘ ist kein Wortlaut (§ 5 Abs 2: ‚jedenfalls dann nicht gegeben‘). ‚Ohne nicht getilgte Verurteilung ohne Beschränkung ist
die Verlässlichkeit nein‘ sagt das Gegenteil des Satzes (gemeint: bei nicht getilgter, nicht beschränkter Verurteilung).

**F10 (klein): alle drei Module, Befunde: Allaussagen mit Einzelbeispielen belegt.**
`ausschluss_schlaegt_offen`, `fehlt_ein_merkmal_nein` (nur Haftpflicht bzw. nur Sprache), `verurteilt_ohne_tilgung_nicht_verlaesslich` und
`gewinnsucht_nein` sind je ein Beispiel; die Befunde sprechen allgemein. Allsätze beweisen oder ‚zum Beispiel‘ schreiben.

**F11 (klein): Salzburg, Befund zum Vergleich mit Vorarlberg.**
‚In Vorarlberg nur, wenn …‘ übergeht die Sittlichkeit und die allgemeine Verlässlichkeit nach § 4 Abs 1 lit c: Abs 3 ist kein abschließender
Katalog, ein Vermögensdelikt kann dort über die Wertung zu `nein` führen.

**F12 (klein): Vorarlberg, `frage_vbg_widerruf_zehn_jahre`.**
Gefragt ist, ob die Konzession ‚beantragt‘ werden darf; § 4 Abs 4 betrifft nur die Verlässlichkeit. ‚Ja‘ (`konzession = .ja`) setzt zudem alle
übrigen Voraussetzungen und `verlaesslichSonst = .ja` voraus, was die Antwort nicht nennt.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Behoben: `KtnBSFG/Bergfuehrer.lean`, `lesartBeschraenkt` verlangt jetzt `!a.gewinnsucht`; neuer Satz `gewinnsucht_mit_beschraenkt_nein`, Allsatz `gewinnsucht_allgemein`. |
| F2 | Behoben: Befund in `SbgBSFG/Bergfuehrer.lean` gibt die Tilgungsausnahme des § 13 Abs 3 wieder. |
| F3 | Behoben: Satz `konzession_ja_nur_wenn` in `VbgBergfG/Bergfuehrer.lean` ergänzt (bewiesen), der Befund verweist darauf. |
| F4 | Behoben: `Fragen/Bergfuehrer.lean`, Frage zu § 4 Abs 3 nennt die Annahme (nicht getilgt und nicht beschränkt auskunftsfähig). |
| F5 | Teilweise: Der Wortlaut „dürfen nur … erteilt werden“ und „darf nur erteilt werden, wenn“ sagt nur Notwendigkeit. Befund und Docstrings führen die Hinlänglichkeit als Lesart aus; das Ergebnis `ja` bleibt als Verlässlichkeits-Wertung. |
| F6 | Behoben: Feld `natuerlichePerson` in `SbgBSFG/Bergfuehrer.lean`, Teil der Bedingung. |
| F7 | Behoben: Feldkommentare nennen die Lesart (Rechtskraft für beide Absätze angenommen, Abs 3 nur „verurteilt“). |
| F8 | Nicht übernommen als Fehler: § 5 Abs 3 nimmt die beschränkte Auskunft ausdrücklich vom Ausschluss aus („weder getilgt … noch … unterliegt“). Der Widerspruch zu Abs 2 bleibt bestehen; der Befund ist präzisiert, `offen` bleibt. |
| F9 | Behoben: Docstrings zitieren „jedenfalls dann nicht gegeben“ wörtlich; der Satz `vorsaetzlich_ohne_tilgung_nein` wird richtig beschrieben. |
| F10 | Behoben: Allsätze ergänzt (`abs3_ausschluss_allgemein`, `staatsbuergerschaft_allgemein`, `konzession_ja_nur_wenn`; `fehlt_merkmal_allgemein`, `abs3_ausschluss_allgemein`; `gewinnsucht_allgemein`, `sprache_allgemein`). |
| F11 | Behoben: Befund zum Vergleich mit Vorarlberg differenziert (Abs 3 nicht abschließend, allgemeine Verlässlichkeit). |
| F12 | Behoben: `frage_vbg_widerruf_zehn_jahre` fragt jetzt nach dem Ausschluss nach § 4 Abs 4 (`abs4Ausschluss`), nicht nach der Konzession. |

Alle vier Dateien bauen (`lake build`), `zitate.py` ist bei den Blockzitaten ohne Befund (Stand vor der Überarbeitung).
