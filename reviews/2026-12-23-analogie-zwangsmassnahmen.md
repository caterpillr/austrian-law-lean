# Semantische Prüfung: Analogieverbot bei Zwangsmaßnahmen (§ 5 Abs 1 StPO)

Geprüft: `AustrianLawLean/StGB/Analogieverbot.lean`, `AustrianLawLean/Fragen/Auslegung.lean`, gegen die gespeicherten RIS-Seiten und die ErläutRV 25 BlgNR 22. GP, S. 29 bis 31. Das Gate und `lake build` liefen in diesem Review nicht.

**Ergebnis:** Die Kernaussage (für nachteilige Eingriffe keine Analogie) ist gedeckt, und die Lean-Sätze sind richtig gerichtet. Keine verdrehte Ungleichung. Die wörtlichen Zitate (Beisatz T3, »erster Fall« in Absatz 7, OLG Wien, § 5 Abs 1 Satz 1, ErläutRV S. 31) stimmen und sind richtig zugeordnet. Die Prosa stützt sich aber an mehreren Stellen zu stark auf 14 Os 85/25v.

## Klasse 2: sachliche Widersprüche

1. **Docstring von `materiell_und_verwaltungsstraf_verboten`** (unverändert, jetzt falsch): ‚Verbot nur im Strafrecht‘ und ‚im Strafverfahren erlaubt‘. Nach `eingriff_analogie_verboten` gilt das Verbot auch für Eingriffe im Strafverfahren. Vorschlag: ‚im Strafverfahren ohne Eingriff erlaubt‘. Ebenso bei `strafverfahren_analogie_erlaubt` ‚ohne Eingriff in Rechte‘ ergänzen.

## Klasse 3: überzogene Behauptungen, fehlende Belege

2. **14 Os 85/25v als Beleg des Verbots** (`frage_analogie_zwangsmassnahme`: ‚die Analogie zu Lasten ist insoweit verboten (OGH 14 Os 85/25v)‘; `frage_analogie_strafrecht`; Docstrings von `analogieZuLasten`, `eingriff_analogie_verboten`, `Gebiet.strafverfahrenEingriff`). Die Entscheidung nimmt § 5 Abs 1 erster Fall nur von ihrem Obersatz aus und nennt den Fall ‚hier nicht relevant‘. Sie sagt nicht ‚verboten‘ und nichts zu ‚zu Lasten‘. Der Modulkopf sagt das richtig (‚war dort nicht zu entscheiden‘), Frage und Docstrings nicht. Die Einschränkung auf nachteilige Eingriffe stammt vom OLG Wien (dort ebenfalls nicht tragend: eine Lücke wurde verneint).
3. **Stärkere Belege des OGH fehlen oder stehen versteckt.**
   * RS0124164 (13 Os 83/08t): »die Vorschrift des § 5 Abs 1 erster Satz StPO steht seiner Ausdehnung auf Angeklagte entgegen« (Verhüllungsverbot des § 162). Das ist der direkteste Rechtssatz zum Thema. Er steht nur unter `## Nicht modelliert`, neben der Beweisverwertung und ohne Inhalt. Er gehört zu den Zitaten.
   * 12 Os 93/14i (5. März 2015) spricht vom ‚Analogieverbot des § 5 StPO‘ (im Ergebnis stand es nicht entgegen). Er fehlt ganz.
   * Vorschlag: Die Frage auf § 5 Abs 1 Satz 1 StPO und RS0124164 stützen und 14 Os 85/25v als ‚ausgenommen, nicht entschieden‘ führen.
4. **`frage_analogie_strafrecht`:** Die Antwort sagt neu ‚für Eingriffe in Rechte von Personen schon‘. Der Satz beweist nur `.materiellesStrafrecht` und `.strafverfahren`. `analogieZuLasten .strafverfahrenEingriff = .verboten` in die Aussage aufnehmen.

## Klasse 4: kleinere Unschärfen

5. **`site/module.md` ist nicht neu erzeugt** (`python3 tools/module_erzeugen.py --pruefen` meldet FEHLER zur Zeile `StGB/Analogieverbot.lean`). Das Gate schlägt so fehl.
6. **`befugnisVorgesehen`** ist ehrlich als Lesart gekennzeichnet, und im Wortsinn ergibt das Modell nur `.nichtGeregelt`, nie ‚zulässig‘. Zu ergänzen: Die Wortsinngrenze ist die weiteste Lesart von ‚ausdrücklich‘; eine strengere würde auch Fälle im äußersten Wortsinn ausschließen. Die Definition ist gleich `strafbar`.
7. **`analogie_gibt_keine_befugnis`** ist `analogie_nicht_strafbegruendend` unter `congrArg`. Als ‚ausgewiesen‘ kennzeichnen (AGENTS.md), es steht als Schlüsselsatz in der Modultabelle.
8. **`## Nicht modelliert`, günstige Analogie:** ‚Die Entscheidungen oben nennen nur die nachteilige‘ trifft nur auf OLG Wien zu. 14 Os 85/25v und RS0124162 nennen keine Richtung.
9. **RS0124162:** ‚sagt darüber nichts‘ verkürzt. Der Rechtssatz sagt: kein Hindernis, solange nicht gerade in der Vorführung ein Grundrechtseingriff lag. Im Entscheidungstext steht zudem indikativisch, dass aus § 5 Abs 1 ein Analogieverbot ‚hervorgeht‘; ‚nimmt ein solches Verbot nur an‘ gibt nur den Rechtssatz wieder.
10. **`## Spannungen`:** RS0105930 (»Kein Analogieverbot im Strafverfahrensrecht.«) und der Wortlaut von RS0088780 (‚generell zulässig‘) stehen zu § 5 Abs 1 StPO und RS0124164 in Spannung. Nach AGENTS.md Abschnitt 4 Punkt 8 wäre ein Eintrag angebracht.

## Geprüft ohne Befund

* ‚erster Satz‘ (Beisatz) gegen ‚erster Fall‘ (Absatz 7): beide offengelegt.
* RS0088780 hat neun Geschäftszahlen, die Angabe ‚(9)‘ stimmt.
* Antwort der neuen Frage (‚Nein, im Modell‘): im Ergebnis richtig; `analogiefall_eingriff_ausgeschlossen` trägt das allgemein, für beide Werte von `erforderlich`. Zur Begründung siehe Punkt 2.
* `eingriff_beispiel`: beide Ausgänge erreicht.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Docstring von `materiell_und_verwaltungsstraf_verboten` | angepasst, auch `strafverfahren_analogie_erlaubt` („ohne Eingriff in Rechte“). |
| Richtung ‚nachteilig‘ dem OGH zugeschrieben | Frage, `analogieZuLasten` und `eingriff_analogie_verboten` trennen jetzt: 14 Os 85/25v nimmt § 5 von der Analogie aus, die Richtung nennt das OLG Wien. |
| RS0124164 ohne Inhalt, 12 Os 93/14i fehlt | beide im Dateikopf von `StGB/Analogieverbot.lean` mit Wortlaut aufgenommen. |
| `frage_analogie_strafrecht` ohne `strafverfahrenEingriff` | Aussage um `analogieZuLasten .strafverfahrenEingriff = .verboten` ergänzt. |
| `site/module.md` veraltet | mit `tools/module_erzeugen.py` im Integrationsschritt neu erzeugt. |
| Klasse 4 | `analogie_gibt_keine_befugnis` als ausgewiesen gekennzeichnet; Vorbehalt zur weitesten Lesart bei `befugnisVorgesehen`; „Nicht modelliert“ präzisiert; Spannung RS0105930 gegen § 5 Abs 1 StPO eingetragen. |
