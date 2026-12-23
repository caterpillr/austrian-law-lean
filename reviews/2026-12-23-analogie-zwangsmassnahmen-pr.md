# Semantische Gegenprüfung: Analogie bei Zwangsmaßnahmen (§ 5 Abs 1 StPO)

Gegenstand: `StGB/Analogieverbot.lean` (Gebiet `strafverfahrenEingriff`, `befugnisVorgesehen`, neue Sätze) und `Fragen/Auslegung.lean`.
Geprüft offline gegen gespeicherte RIS-Seiten und die OCR von ErläutRV 25 BlgNR 22. GP S. 31; nichts gebaut, nichts abgefragt.

## Eigene Antworten zu den Fragen

Die Blindantworten wurden nicht vor dem Öffnen des Diffs niedergeschrieben (vom Diff war nur der Anfang sichtbar); die Unabhängigkeit ist
daher eingeschränkt. Zwangsmaßnahme durch Analogie: Nein (‚gesetzlich ausdrücklich vorgesehen‘). Fälle, in denen es anders ausgehen kann:
Analogie zugunsten des Betroffenen; eine Maßnahme ohne Eingriff in Rechte; eine andere Befugnisnorm deckt den Fall. Analogie zulasten im
materiellen Strafrecht: Nein. Die Antworten des Beitrags gehen in dieselbe Richtung.

## Klasse 1 (verdrehte Richtung, Rundung)

Kein Fund.

## Klasse 2 (sachliche Widersprüche)

Kein Fund. Die geprüften wörtlichen Zitate (14 Os 85/25v, Beisatz T3 zu RS0088780, OLG Wien 32 Bs 135/21v, 12 Os 93/14i, RS0124162,
RS0124164, § 5 Abs 1 Satz 1, ErläutRV) stehen so in den Quellen.

## Klasse 3 (überzogen oder unvollständig)

1. **Antwort zu `frage_analogie_strafrecht`** (`Fragen/Auslegung.lean`, Zeile 20): ‚für Eingriffe in Rechte von Personen schon (§ 5 Abs 1
   StPO; 14 Os 85/25v)‘. 14 Os 85/25v nimmt den Fall nur von der Aussage aus, dass Verfahrensvorschriften der Analogie zugänglich sind, und
   entscheidet ihn nicht. Es fehlen ‚zulasten‘ und ‚im Modell‘. Vorschlag: ‚im Modell auch nicht für nachteilige Eingriffe (§ 5 Abs 1 StPO;
   OLG Wien 32 Bs 135/21v; 14 Os 85/25v lässt den Fall offen)‘.
2. **OLG Wien 32 Bs 135/21v ist nur ein Obersatz** (`StGB/Analogieverbot.lean`, Rechtsprechung; `frage_analogie_zwangsmassnahme`). Das OLG
   leitet das Verbot ab und bejaht grundsätzlich einen Eingriff, sagt dann aber, weil der elektronisch überwachte Hausarrest eine Form des
   Strafvollzugs ist, ‚bestünden unter dieser Prämisse keine Bedenken gegen einen Lückenschluss durch Analogie‘; abgelehnt wird die Analogie
   mangels planwidriger Lücke. Das Verbot trug die Entscheidung also nicht. Vorschlag: diesen Halbsatz im Modulkopf ergänzen.
3. **Gegenbelege zur Richtung ‚zum Nachteil‘ fehlen in der Spannung** (`StGB/Analogieverbot.lean`, Zeile 102 ff). Beisatz T1 zu RS0088780
   (12 Os 71/91): »Nicht nur zugunsten, sondern auch zum Nachteil des Beschuldigten (Angeklagten).« Außerdem betraf 15 Os 155/96
   (RS0105930) den Verfall einer Kaution, also einen Nachteil am Vermögen, und wies den Einwand aus dem Analogieverbot zurück. Beides erging
   vor dem heutigen § 5. Vorschlag: beides in der Spannung nennen.

## Klasse 4 (Unschärfen)

1. ‚erster Fall‘ (Entscheidungstext) und ‚erster Satz‘ (Beisatz): Der ‚erste Fall‘ könnte nur die Ausübung von Befugnissen meinen, nicht die
   Aufnahme von Beweisen. Der Unterschied ist genannt, seine mögliche Bedeutung nicht; ein Halbsatz genügt.
2. `analogie_gibt_keine_befugnis` ist als ausgewiesen (Folgerung) gekennzeichnet, steht aber als Schlüsselsatz in der Modultabelle und in den
   Befunden (AGENTS.md: solche Sätze nicht dort). `eingriff_analogie_verboten` ist `rfl`; der erste Teil von
   `frage_analogie_zwangsmassnahme` ebenso. Vorschlag: in der Modultabelle `analogiefall_eingriff_ausgeschlossen` nennen.
3. Der vom OLG angeführte JAB 406 BlgNR 22. GP 24 f wurde nicht gelesen; das sollte bei den Materialien stehen.
4. Schon vor diesem Beitrag: Die Spannung RS0008831 gegen RS0088691 setzt Rechtsprechung in „…“ statt »…«.

## Prüfblatt

Die Zeilen ‚no effect‘ zu §§ 1, 6 bis 10 und 93/99 sind nach Gegenstand plausibel (§ 93 und § 99 sind selbst an § 5 gebunden); die Texte
wurden dafür nicht neu gelesen. Rechtsprechungsabfrage nachkontrolliert: OLG-Treffer der Suche ‚Analogieverbot Grundrechtseingriff StPO‘
(siehe Klasse 3 Punkt 2).

## Erledigung

| Fund | Erledigung |
|---|---|
| K3: Antwort in `frage_analogie_strafrecht` zu stark | umformuliert: ‚im Modell‘, ‚nachteilig‘, OLG Wien; 14 Os 85/25v nimmt den Fall aus, ohne ihn zu entscheiden. |
| K3: OLG Wien nur Obersatz | im Modulkopf ergänzt. |
| K3: Gegenbelege in der Spannung | Beisatz T1 zu RS0088780 und 15 Os 155/96 eingetragen. |
| K4: ‚erster Fall‘ | Halbsatz ergänzt. |
| K4: ausgewiesener Satz als Schlüsselsatz | Modultabelle nennt `analogiefall_eingriff_ausgeschlossen`. |
| K4: JAB 406 BlgNR 22. GP | als nicht gelesen vermerkt. |
| K4 (alt): Anführungszeichen in der Spannung RS0008831 | nicht geändert: betrifft den bestehenden Eintrag, nicht diesen Beitrag. |
