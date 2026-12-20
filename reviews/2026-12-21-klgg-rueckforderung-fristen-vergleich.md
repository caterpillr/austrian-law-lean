# Review: KlGG Pachtzins, Vergleich der Rückforderungsfristen (Ablöse gegen Pachtzins)

Geprüft: `AustrianLawLean/KlGG/Pachtzins.lean` (Sätze `ende_rechtzeitig_ja_gdw`, `ende_rechtzeitig_nein_gdw`,
`pachtzins_ende_nicht_vor_abloese`, `abloese_ja_dann_pachtzins_ja`, `pachtzins_nein_dann_abloese_nein`, das neue `example`,
der neue Befund-Punkt, die Modultabelle, der geänderte Docstring von `rueckforderung_fristen_vergleich`) und
`AustrianLawLean/Fragen/Kleingartengesetz.lean` (`frage_ablose_nach_pachtzins`).
Quellen: Normtext § 5 Abs 4 und § 11 Abs 5, 6 KlGG, wie im Modulkopf wörtlich zitiert (RIS-Gesamtfassung im Zwischenspeicher
`.ris-cache/GF_10011324_*.html` vorhanden, kein RIS-Abruf nötig); `Grundlagen/Fristende.lean` (`Ende.rechtzeitig`, `ende_mono`,
`ende_frueh_le_spaet`) und `Grundlagen/Datum.lean` (`plusMonate_mono_monate`). `lake build AustrianLawLean.KlGG.Pachtzins`
läuft fehlerfrei durch. Keine Datei außer diesem Bericht wurde geändert.

Klassen: 1 = Modell falsch oder Satz beweist das Gegenteil des Behaupteten; 2 = Prosa behauptet mehr als bewiesen;
3 = Lesart oder Annahme unzureichend ausgewiesen; 4 = Kleinigkeit.

## Ergebnis

Kein Fund der Klassen 1 und 2. Die Sätze stimmen mit dem Normtext überein und sind so stark, wie Prosa und Namen sagen. Zwei Funde der
Klasse 3 und zwei der Klasse 4.

## Was geprüft wurde und stimmt

* **Hilfssätze.** `ende_rechtzeitig_ja_gdw` und `ende_rechtzeitig_nein_gdw` entsprechen der Definition `Fristende.Ende.rechtzeitig` in
  `Grundlagen/Fristende.lean` (`am t`: `tag ≤ t`; `offen f s`: `tag ≤ f` ist `ja`, `s < tag` ist `nein`, sonst `offen`). Die Hypothese
  `he : e.frueh ≤ e.spaet` beim `nein`-Satz ist nötig (bei `offen f s` mit `s < f` wäre `tag ≤ f` zuerst `ja`) und steht im Docstring
  („für Enden mit `frueh ≤ spaet`“). Beide Docstrings weisen sich ausdrücklich als Entfaltung aus. Die Namen sind im Projekt eindeutig
  (keine Treffer außerhalb der Datei).
* **Quantoren und Voraussetzungen.** `pachtzins_ende_nicht_vor_abloese`, `abloese_ja_dann_pachtzins_ja` und
  `pachtzins_nein_dann_abloese_nein` sind über jede Regel `r`, jeden Kalender `k` und jedes gültige Datum ab 2000 quantifiziert
  (`hg : leistung.gueltig = true`, `h2000 : 2000 ≤ leistung.jahr`); der Stichtag ist frei. Docstrings und Befund-Punkt nennen
  genau diese Voraussetzungen („jede gültige Leistung ab 2000, jeden Stichtag, jede Regel, jeden Kalender“) und die Lesart
  `rueckforderungInFrist` (Klemmregel nach § 902 ABGB, im Docstring von `rueckforderungInFrist` als Lesart gekennzeichnet). Mehr
  behaupten sie nicht. Der Befund-Punkt grenzt außerdem Hemmung und Unterbrechung aus (`@nicht-modelliert` für § 5 Abs 4 Satz 2 und
  § 11 Abs 6 Satz 2 steht schon im Kopf).
* **Beide Richtungen sind genau die, die aus `frueh`/`spaet` folgen.** `ja` gilt bis `frueh`, `nein` ab `spaet + 1`; wegen
  `frueh1 ≤ frueh3` und `spaet1 ≤ spaet3` folgt `Ablöse ja → Pachtzins ja` und `Pachtzins nein → Ablöse nein`. Eine Aussage über
  `offen` wird (zu Recht) nicht gemacht.
* **„Die Umkehrung gilt nicht“.** Gedeckt durch `rueckforderung_fristen_vergleich`: Leistung 10. 5. 2027, Stichtag 10. 5. 2029,
  Ablöse `nein`, Pachtzins `ja`. Dieses eine Beispiel widerlegt beide Umkehrungen (`Pachtzins ja → Ablöse ja` und
  `Ablöse nein → Pachtzins nein`). Der Befund-Punkt sagt „die Umkehrungen“ (Plural) und verweist auf diesen Satz: richtig.
  Der Docstring von `rueckforderung_fristen_vergleich` ist angepasst (nicht mehr „nicht allgemein bewiesen“).
* **Normtext.** § 11 Abs 5 Satz 2: „innerhalb eines Jahres, gerechnet vom Zeitpunkt der Leistung“; § 5 Abs 4 und § 11 Abs 6 Satz 1:
  „innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung“. Das Modell (`plusJahre leistung 1` bzw. `3`, gleicher Beginn)
  entspricht dem. Die Hemmung gibt es nach dem Wortlaut nur beim Pachtzins (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2), nicht bei der Ablöse
  (§ 11 Abs 5): Eine Hemmung verlängert also nur die längere Frist, und die Richtung der Sätze bleibt auch dann richtig (siehe Fund 2).
* **Frage.** Die vier Ausgänge von `frage_ablose_nach_pachtzins` stimmen mit der Antwort überein: Stichtag 11. 5. 2030 beide `nein`;
  Stichtag 10. 5. 2029 Ablöse `nein`, Pachtzins `ja`. Das Fristende der Ablöse (Mittwoch, 10. 5. 2028) und das des Pachtzinses
  (Freitag, 10. 5. 2030) fallen nicht auf freie Tage, die Beispiele hängen also nicht an der Verschiebung. Die Annahme (§ 902 ABGB,
  Art 5 EuFrÜb) steht in der Antwort, der allgemeine Satz ist verlinkt. Das Beispiel (10. Mai 2027, 11. Mai 2030) steht in der Antwort.

## Funde

### 1. Klasse 3: „aus derselben Leistung“ ist eine Modellfiktion, kein Fall des Gesetzes

Ablöse (§ 11 Abs 5: Ersatz einer dem bisherigen Unterpächter nach § 16 Abs 1 geleisteten Entschädigung, die den Ersatz übersteigt) und
überhöhter Pachtzins (§ 5 Abs 4, § 11 Abs 6) sind nach dem Wortlaut zwei verschiedene Leistungen mit je eigenem Leistungszeitpunkt.
Die Sätze vergleichen die beiden Fristen bei **gleichem** Leistungsdatum; das ist ein Vergleich der Fristlängen, kein Satz über „den
Pachtzins aus derselben Leistung“. Der Befund-Punkt (`Pachtzins.lean`, Abschnitt Befunde: „Pachtzins aus derselben Leistung“), die
Docstrings von `abloese_ja_dann_pachtzins_ja` („Pachtzins aus derselben Leistung“) und die Frage
(`Fragen/Kleingartengesetz.lean`, `frage_ablose_nach_pachtzins`: „Pachtzins aus derselben Leistung“) legen nahe, ein Betrag könne
zugleich Ablöse und Pachtzins sein. Vorschlag: überall formulieren „bei gleichem Zeitpunkt der Leistung“ und im Befund einen Halbsatz
ergänzen, dass die Sätze nur die beiden Fristen vergleichen (eine tatsächliche Leistung ist je nach Art entweder Ablöse oder
Pachtzins). Bei der Frage: die Fragestellung auf „Ich habe vor einem Jahr eine überhöhte Ablöse bezahlt, einen überhöhten Pachtzins
am selben Tag ...“ oder auf den Fristvergleich bei gleichem Datum umstellen.

### 2. Klasse 3: Die Frage nennt die nicht modellierte Hemmung nicht

Die Antwort „Nein … endet nie nach der des Pachtzinses“ gilt im Modell ohne Hemmung. Im Befund-Punkt steht der Vorbehalt
(„nicht über Hemmung oder Unterbrechung“), in der Frage fehlt er. Für die Richtung der Antwort ist das unschädlich (die Hemmung
verlängert nur die Pachtzinsfrist; ist der Pachtzins im wirklichen Recht nicht mehr rückforderbar, ist es die Ablöse erst recht nicht),
aber die Aussage „Pachtzins nicht mehr rückforderbar“ in der Beispielrechnung (11. Mai 2030) ist nach dem Wortlaut nur bei fehlendem
Festsetzungsverfahren (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2) so. Vorschlag: einen Satz in die Antwort: „Annahme: kein Verfahren zur
Festsetzung des Pachtzinses anhängig (Hemmung, nicht modelliert).“

### 3. Klasse 4: Voraussetzung „gültiges Datum ab 2000“ fehlt in der Antwort der Frage

Die Antwort sagt „endet nie nach“; der verlinkte Satz gilt für gültige Leistungsdaten ab dem Jahr 2000 (Beweisgrenze von
`Datum.plusMonate_mono_monate`). Für Alltagsfälle seit 2000 irrelevant, aber der Hausstil verlangt, dass eine „nie“-Aussage ihre
Voraussetzung nennt. Ein Halbsatz „(für Leistungen ab dem Jahr 2000)“ genügt. Der Name `pachtzins_ende_nicht_vor_abloese` und der
Docstring („nie vor der einjährigen“ mit dem Klammerzusatz „für jede gültige Leistung ab 2000“) sind dagegen in Ordnung.

### 4. Klasse 4: Name `frage_ablose_nach_pachtzins` und Schreibweise

Der Name der Frage schreibt „ablose“ statt „abloese“ (die anderen Namen im Modul: `abloese_…`, `abloeseRueckforderbar`). Kein
Fehler im Beweis, aber uneinheitlich; ein Umbenennen ist nur sinnvoll, wenn das Namensverzeichnis der Webseite (`site/*.md`,
`site/code-ohne-api.txt`) ohnehin nachgezogen wird. Außerdem steht im Frage-Docstring die Formulierung „Ablöse … Pachtzins aus
derselben Leistung“ in der Frageform, die Antwort in der Wir-Form des Gesetzes; Stil, kein Sachfehler.

## Weitere Punkte ohne Fund

* Kein Eintrag in `CORRECTIONS.md` nötig: es wird nichts Veröffentlichtes korrigiert (nur der Docstring „nicht allgemein bewiesen“
  präzisiert, weil nun bewiesen).
* `@key`-Tags: die neuen Sätze tragen keine, was richtig ist (sie bilden keine eigene Stelle des Gesetzes ab).
* Der unbenannte `example` am Ende (Anwendung beider Sätze auf Daten) beweist nur Beispiele und ist als „Anwendung“ benannt; keine
  Überbehauptung. Er würde nicht brechen, wenn die Allsätze falsch wären, ersetzt sie also nicht (die Allsätze werden eigens
  bewiesen, wie verlangt).
* Die Zeile `-- Modultabelle:` nennt die beiden Hauptsätze; `pachtzins_ende_nicht_vor_abloese` (Folgerung aus `ende_mono`) und die
  Hilfssätze stehen zu Recht nicht dort (Hilfssätze sind Entfaltungen).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3) „derselben Leistung“ | Umformuliert zu „bei gleichem Zeitpunkt der Leistung“ in Befund, Docstring und Frage; Hinweis, dass nur die Fristen für denselben Leistungstag verglichen werden. |
| 2 (Klasse 3) Hemmung in der Frage | Annahme „kein Verfahren zur Festsetzung anhängig“ in `frage_abloese_nach_pachtzins` ergänzt. |
| 3 (Klasse 4) „nie“ ohne Bedingung | Antwort nennt „für jede gültige Leistung ab 2000“. |
| 4 (Klasse 4) Name „ablose“ | Umbenannt in `frage_abloese_nach_pachtzins`. |
