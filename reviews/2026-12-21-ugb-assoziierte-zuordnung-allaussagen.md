# Review: UGB §§ 262 bis 264, Allaussagen zur Zuordnung des Unterschiedsbetrags (21. 12. 2026)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/UGB/AnteilmaessigeKonsolidierungAssoziierteAllaussagen.lean` und `AustrianLawLean/Fragen/AssoziierteAllaussagen.lean` gegen das Ausgangsmodul `AustrianLawLean/UGB/AnteilmaessigeKonsolidierungAssoziierte.lean`. Der Bau beider Module mit `--wfail` ist grün. Das RIS wurde nicht abgefragt (die Normtexte stehen im Kopf des Ausgangsmoduls; neue Zitate gibt es nicht).

## Gesamteindruck

Die Sätze beweisen, was sie sagen; Richtung, Quantoren und Rundung stimmen. Die Zahlen der Fragen (Cent) stimmen mit der Rechnung (100000 minus 80000 = 20000; 60000 + 40000 = 100000; 999,99 Euro = 99999 Cent, Rest 1 Cent; 1 · 250 nicht durch 1000 teilbar). Lesarten sind im Kopf und in den Docstrings gekennzeichnet. Gefunden wurden ein Bezeichner ins Leere (Klasse 2) und zwei überzogene Kopfwörter in Antworten (Klasse 3).

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine.

## Klasse 2 (direkte Widersprüche)

* **Befund nennt einen Satz, den es nicht gibt.** `AnteilmaessigeKonsolidierungAssoziierteAllaussagen.lean`, Kopf, Befund „Wann nichts übrig bleibt“ (Zeile 16): `rest_null_gdw_pos` ist nirgends deklariert (Suche über `AustrianLawLean/` und `site/` findet nur diese Erwähnung). Bewiesen sind `rest_pos_formel` und `restart_keiner_gdw`. Der Befund soll nur `restart_keiner_gdw` nennen (die Aussage über `restNachZuordnung = 0` folgt aus `rest_pos_formel`, hat aber keinen eigenen Satz); oder der Satz `restNachZuordnung u ms = 0 ↔ u ≤ summePositive ms` (für `0 < u`) wird ergänzt. Der Bau der Webseite löst Namen in Code-Schrift gegen die API auf und würde daran scheitern.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

* **Frage `frage_anteil_ganze_cent`, Kopfwort „Nein“.** Die Frage lautet „Darf es … genau den anteiligen Betrag weglassen?“. Die Antwort beginnt mit „Nein, im Modell“ und sagt im selben Absatz selbst, der Text nenne keine Rundung und das Gesetz sage nicht, ob ein gerundeter Betrag gemeint ist. Das ist ein Fall von „Schweigen des Textes ist nicht ‚nein‘“ (AGENTS.md, Abschnitt 3.2): Bewiesen ist nur, dass es keinen exakten ganzzahligen Cent-Betrag gibt. Vorschlag: „Offen. Einen exakten Anteil in ganzen Cent gibt es nicht (im Modell, ohne Rundung) …“. Die Frage selbst kann bleiben; der Satz `frage_anteil_ganze_cent` ist in Ordnung.
* **Frage `frage_reihenfolge_zuordnung`, Kopfwort „Nein, im Modell“.** Die Reihenfolge ist im Ausgangsmodul ausdrücklich eine offene Lesart (Abschnitt ‚Spannungen‘, § 264 Abs 2 Satz 1). Der Satz beweist die Unabhängigkeit nur für die Lesart „der Reihe nach, höchstens bis zum Mehrwert, gleiches Vorzeichen“. Die Einschränkung steht in der Antwort, aber als zweiter Halbsatz; ein Leser nimmt „Nein“ als Antwort auf die Rechtsfrage. Mindestens „Nein, im Modell (Lesart …)“ an den Anfang ziehen, besser „Offen; im Modell nein“. Gleiches gilt für den Schlusssatz von `frage_nichts_uebrig` („Allgemein bleibt … genau dann …“ ohne „im Modell“; das Kopfwort „Nein, im Modell“ deckt es knapp ab, Klasse 4).

## Klasse 4 (kleinere Unschärfen)

* **„senkt“, „hebt“ bei den Folgewert-Sätzen** (Kopf, Befund „Folgewert“; Docstrings von `folgewert_anti_ausschuettung`, `folgewert_mono_veraenderung`): Bewiesen ist schwache Monotonie (`≤`); bei gleichem Wert ändert sich nichts. „Senkt (nicht-steigend)“ oder „senkt nie weniger“ wäre genauer; „höchstens“ ist an anderer Stelle schon gewählt.
* **Ausgewiesene Sätze im Befund.** Die drei Folgewert-Sätze sind `unfold; omega`, also Entfaltungen, und als „Rechenregel, ausgewiesen“ gekennzeichnet; richtig. Sie stehen aber unter den Befunden als eigener Punkt; nach AGENTS.md stehen reine Entfaltungen nicht als Schlüsselsatz im Befund. Die Kennzeichnung im Text macht das erträglich; ein kürzerer Punkt oder die Verlagerung nach „Annahmen“ wäre sauberer. `folgewert_ausschuettung_gleich_veraenderung` ist der einzige Satz mit Aussagewert (Rechenbeispiel statt Rechtsaussage), seine Lesart (Veränderung vor Ausschüttung) ist genannt.
* **Beispiel `example` zu `rest_perm_pos`** (Zeile 203 bis 207) prüft nur zwei Umordnungen; der Allsatz steht in `rest_perm_pos`. Kein Fehler.
* **Zweiseitigkeit.** Für `zugeordnet_null_gdw` und `restart_keiner_gdw` gibt es Randfälle (Gleichheit 100 gegen 100, 99 gegen 100) im `example`; gut. Für `rest_anfuegen_pos` und `rest_anfuegen_neg` gibt es kein Rechenbeispiel, in dem das Schrumpfen strikt ist (nur Beweis).

## Geprüft ohne Fund

* Richtungstests: `rest_anfuegen_pos` (Rest nach Anfügen ≤ Rest vorher: „höchstens schrumpfen“, richtig); `rest_anfuegen_neg` (Rest vorher ≤ Rest nachher, beide ≤ 0: Betrag schrumpft, im Docstring „dem Betrag nach“, richtig); `rest_grenzen_pos`/`rest_grenzen_neg` (richtig); `zugeordnet_vorzeichen` (zwei Halbsätze, beide enthalten).
* `rest_pos_formel` und `rest_neg_formel` brauchen `0 ≤ u` bzw. `u ≤ 0`; Kopf und Befund nennen „positiver“ bzw. „negativer Unterschiedsbetrag“, bei 0 gilt beides (kein Widerspruch).
* Nachrechnung der Beispiele: 100 mit [30, −20, 50]: 30 und 50 zugeordnet, Rest 20; negativer Fall −100 mit [−30, 40, −50]: Rest −20; `restart 100 [50, 49] = .geschaeftswert` (Rest 1).
* `anteilsbetrag_eindeutig`: gilt für jeden Gesamtbetrag und jeden Anteil (der Beweis braucht `1000 ≠ 0`); Prosa „auch null“ stimmt (g = 0 liefert b = 0). `anteilsbetrag_existiert_gdw`: Äquivalenz, Name `_gdw` gerechtfertigt.
* `rest_perm_pos`/`rest_perm_neg`: Allsatz über alle Umordnungen; Prosa „im Modell“ richtig gesetzt.
* Zitatformen: keine „…“ im neuen Text außer Namen; Rechtsprechung: keine (Kopf sagt es mit Hinweis, dass das nur „unter UGB §N nichts verzeichnet“ heißt). Keine stillen Defaults, keine neuen `structure`-Felder.
* Fragen beginnen alle mit „Nein“ (Ja/Nein/Offen-Regel formal erfüllt; siehe Klasse 3 zur Wahl des Kopfworts).
* Die Modultabellenzeilen nennen existierende Sätze (`rest_pos_formel`, `rest_perm_pos`, `restart_keiner_gdw`, `anteilsbetrag_existiert_gdw`; `frage_*`).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: Name `rest_null_gdw_pos` im Kopf | durch `rest_pos_formel` ersetzt |
| Klasse 3: `frage_anteil_ganze_cent`, `frage_reihenfolge_zuordnung` | Antworten beginnen mit „Offen im Gesetz“, Modellaussage dahinter |
| Klasse 4: „im Modell“ im Schlusssatz; „senkt/hebt“ | Formulierung auf „nicht steigen/nicht sinken“ geändert |
| Klasse 4: Folgewert-Sätze als Befund; kein strikt schrumpfendes Beispiel | als ausgewiesen belassen (im Kopf so gekennzeichnet); `example` zu `rest_perm_pos` zeigt 100 → 20 |
