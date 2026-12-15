Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen Subagenten nach semantische-pruefung.

# Review: Ortsbildschutz in vier Ländern (Strafbestimmungen)

Geprüft: `AustrianLawLean/TirOBG/Strafen.lean`, `SbgOBG/Strafen.lean`, `StmkOBG/Strafen.lean`, `KtnOBG/Strafen.lean`, `Ortsbild/Vergleich.lean`, `Fragen/Ortsbild.lean`. Gegen die RIS-Texte im Arbeitsverzeichnis (Tirol § 4 und § 43, Salzburg § 37, Steiermark § 4 und § 18, Kärnten § 15 und Übergangsbestimmungen), jeweils nachgelesen im Originaltext.

## Was geprüft und in Ordnung ist

* **Zitate (Wortlaut):** Alle Zitate in den Dateiköpfen stehen wörtlich (bzw. mit ausgewiesener Auslassung „…“) im RIS-Text. Das Tiroler „die die“ (§ 43, „ein Gebäude, auf das die die Voraussetzungen …“) ist im Lean-Zitat durch „…“ ersetzt; das ist kein Fehlzitat, aber der Wortlaut ist dort nicht vollständig. Die Dokumentnummern und Gesetzesnummern (LTI40048025, 20000845, LSB40009893, 20000004, LST40013485, 20000161, LKT40009806, 10000128) stimmen mit den Texten überein.
* **Beträge:** Tirol 40 000 €; Salzburg 5 000 / 10 000 / 25 000 €; Steiermark 7 267 € (Abs 1) und 727 € (Abs 2); Kärnten 5 500 €. Alle stimmen.
* **Ersatzfreiheitsstrafe Salzburg:** Die Gruppen sind richtig zugeordnet. Z 1 und 6 gehören zu 5 000 € und einer Woche, Z 2 und 7 zu 10 000 € und zwei Wochen, Z 3, 4 und 5 zu 25 000 € und fünf Wochen (§ 37 Abs 2 Z 1 bis 3). In `SbgOBG.Strafen.geldstrafeBis` und `ersatzWochen` steht jeweils dieselbe Zuordnung.
* **Kärnten:** Die neun Konstruktoren a bis i entsprechen den neun Ziffern des § 15 Abs 1. Die Obergrenze 5 500 € gilt nach § 15 Abs 2 für alle.
* **Steiermark:** Abs 1 (Zuwiderhandlungen gegen §§ 3 Abs 1 und 2, 5, 6, 7, 8 Abs 2, Bescheide, Erkenntnisse, Auflagen) und Abs 2 (Gebote § 4 Abs 2, § 11 Abs 5, § 12 Abs 4) sind richtig wiedergegeben.
* **Richtung der Ungleichungen:** `tirol_hoechste_drohung_*` (Tirol höher als alle anderen Verstöße), `gebot_geringer` (727 < 7 267), `ersatz_monoton` (Geldstrafe-Obergrenze nicht höher, dann Ersatz nicht länger) und `stmk_gebot_unter_ktn` / `stmk_zuwiderhandlung_ueber_ktn` sind in der richtigen Richtung formuliert und in den Docstrings richtig beschrieben.
* **Fragen mit Zahlen:** Die Ja/Nein-Antworten zu den Beträgen (40 000, 10 000, 727, 7 000, 5 000) passen zum Modell. Die Schwelle `727 < …` ist für das Gebot richtig gewählt.
* **Ehrlichkeit der Ergebnistypen:** Ersatzfreiheitsstrafe ist in Tirol, Steiermark und Kärnten als `none` („nicht im Landesgesetz geregelt“) modelliert, nicht als „erlaubt“. Die Lesart „bis zu = Höchstgrenze“ und die Bemessung nach der Schwere (Salzburg, Steiermark) sind offen genannt. Die Tatsachenabhängigkeit von Tirol lit b und c steht in `## Nicht modelliert`/`## Modell`.
* **Gate-Regeln:** Keine `sorry`, `axiom`, `native_decide`; keine `Bool := true`-Defaults in Strukturen. Die Wertungsregeln sind nicht berührt, weil es keine Wertungen gibt.

## Funde

### Klasse 3: Überzogene Behauptung oder nicht mitbewiesener Teil

**F1. `Fragen/Ortsbild.lean`, `frage_steiermark_gebot_727` (Antwort „Nein“); `StmkOBG/Strafen.lean`, `theorem gebot_geringer`, Befund „Das Gebot ist geringer bedroht …“.**
Die Antwort „Nein. Nach § 18 Abs 2 sind es bis zu 727 Euro.“ gilt nur, wenn das Gebot nach § 4 Abs 2 ohne Bescheid verletzt wird. § 18 Abs 1 erfasst ausdrücklich „Zuwiderhandlungen gegen … auf Grund dieses Gesetzes erlassene Verordnungen, Bescheide und Erkenntnisse und in Bescheiden und Erkenntnissen enthaltene Anordnungen und erteilte Auflagen“ mit bis zu 7 267 €. Wird das Gebot in einem Bescheid angeordnet und nicht befolgt, kann Abs 1 greifen, und die Obergrenze ist 7 267 €, nicht 727 €. Der Text regelt das Verhältnis beider Absätze nicht ausdrücklich. Das Modell nennt die Konkurrenz nicht; die Befunde behaupten die geringere Drohung für das Gebot allgemein.
Gegenbeispiel: Ein Gebot nach § 4 Abs 2 steht in einem Bescheid nach dem Ortsbildgesetz; Abs 1 („Anordnungen … in Bescheiden“) würde 7 267 € erlauben.
Die gleiche Lücke gilt in Salzburg für `frage_salzburg_ankuendigung_ersatz` (Antwort „Nein“, eine Woche): Z 1 und Z 7 („Bescheiden … zuwiderhandelt“, Ersatz bis zu zwei Wochen) können zusammentreffen. Die Frage beantwortet nur den Einzeltatbestand.
Vorschlag: „Konkurrenz nicht modelliert“ in `## Nicht modelliert` beider Module aufnehmen und die Fragen auf den Einzeltatbestand einschränken („ohne Bescheid“).

**F2. `Ortsbild/Vergleich.lean`, `theorem nur_salzburg_ersatz`, Befund „Nur Salzburg nennt eine Ersatzfreiheitsstrafe“.**
Der Satz beweist nur die Negativhälfte: Tirol, Steiermark und Kärnten haben `ersatzfreiheitsstrafe v = none`. Dass Salzburg eine nennt, folgt nicht aus dem Satz, sondern nur daraus, dass `SbgOBG.Strafen.ersatzWochen` als `Nat` (nicht als `Option`) definiert ist. Der Satz heißt aber „Nur Salzburg“. Ein Befund, der „nur“ behauptet, sollte die positive Hälfte mitbeweisen (etwa `∀ v, 1 ≤ SbgOBG.Strafen.ersatzWochen v`).

**F3. `TirOBG/Strafen.lean`, `Verstoss.instandsetzungsauftrag` (lit f).**
Docstring: „Instandsetzungsauftrag nach § 25 zweiter Satz in einer Ensembleschutzzone nicht befolgt.“ Gesetz: „bei einem charakteristischen Gebäude oder einem Gebäude oder einer sonstigen baulichen Anlage in einer Ensembleschutzzone einem Instandsetzungsauftrag nach § 25 zweiter Satz … nicht nachkommt“. Die Prosa verengt den Tatbestand auf die Ensembleschutzzone und lässt das charakteristische Gebäude weg. Kein Theorem hängt davon ab, der Fehler ist aber sachlich.

**F4. `KtnOBG/Strafen.lean`, `Verstoss.e` (lit e).**
Docstring: „Geschäfts- oder Betriebsstättenbezeichnung nach § 8 oder Auftrag nach § 8 Abs 3 nicht erfüllt.“ Gesetz: „Geschäfts- und Betriebsstättenbezeichnungen (§ 8) anbringt, die das Ortsbild stören oder verunstalten, oder Aufträge der Behörde gemäß § 8 Abs. 3 nicht erfüllt“. Die Störungsqualifikation fehlt in der Prosa. Ohne sie wirkt der Tatbestand weiter, als er ist. Auch hier hängt kein Theorem davon ab.

### Klasse 4: Kleinere Unschärfen

**F5. `TirOBG/Strafen.lean`, `Verstoss.vorhabenOhneBewilligung` (lit b) und `Verstoss.schutzzoneOhneBewilligung` (lit c).**
lit b erfasst auch „ein Gebäude, das zu einem solchen erklärt werden soll“; lit c erfasst auch „einen Bereich, der zur Schutzzone oder Ensembleschutzzone erklärt werden soll“. Beide Docstrings lassen diese Alternative weg.

**F6. `KtnOBG/Strafen.lean`, `Verstoss.f` und `Verstoss.i`.**
lit f: Der Docstring lässt „vor Wirksamkeit der Anzeige“ weg. lit i: Der Docstring nennt „ohne Anzeige, vor Fristablauf oder abweichend von der Anzeige“, lässt aber die Alternative „ohne die Feststellung der Behörde, dass der Aufstellung keine Untersagungsgründe entgegenstehen“ aus.

**F7. `SbgOBG/Strafen.lean`, `## Nicht modelliert`.**
§ 37 Abs 2 Satz 2 („Als Erschwerungsgrund ist insbesondere zu werten, wenn eine verschuldete Beeinträchtigung des Ortsbildes nicht mehr vollständig behoben werden kann.“) fehlt in der Liste, obwohl er die Strafbemessung betrifft. Die Lesart „bis zu = Höchstgrenze“ deckt ihn nicht ab.

**F8. `KtnOBG/Strafen.lean`, `## Nicht modelliert`.**
Die Übergangsbestimmung der Kärntner Novelle (Art II Abs 4, LGBl. Nr. 11/2014) hält für vor dem Inkrafttreten verwirklichte Taten nach § 15 Abs 1 lit b für nicht ortsfeste Plakatständer die bisher geltenden Bestimmungen aufrecht. Das Modell wendet den heutigen Text auf alle Sachverhalte an, ohne das zu nennen. Für Altfälle ist die Aussage von `KtnOBG.Strafen` deshalb nicht vollständig.

**F9. `Fragen/Ortsbild.lean`, `frage_tirol_ersatz`.**
Die Frage lautet „Nennt das … Gesetz für einen Verstoß eine Ersatzfreiheitsstrafe?“, der Satz prüft aber nur `herstellungsauftrag`. Der Satz `tirolErsatz_nicht_geregelt` (alle Verstöße) existiert bereits und sollte zitiert werden.

**F10. `Fragen/Ortsbild.lean`, `frage_kaernten_plakatstaender_gleich`.**
Die Antwort lautet „Beide Verstöße haben dieselbe Obergrenze“, der Satz beweist aber nur `¬ (i < b)`. Gleichheit folgt aus `kaerntenHoechststrafe_einheitlich`; die Frage sollte diesen Satz nutzen.

**F11. `Fragen/Ortsbild.lean`, `frage_tirol_abbruch_40000`.**
Die Frage nennt „ohne Bewilligung abgebrochen“. Nach § 4 Abs 1 Tirol ist der Abbruch charakteristischer Gebäude „nicht zulässig“, ohne Bewilligungsvorbehalt; die Bewilligung spielt nur bei lit b und c eine Rolle. Die Antwort „Ja“ (Obergrenze 40 000 €) bleibt richtig, die Prämisse vermischt aber lit a und lit b.

## Nicht-Funde (Bereiche ohne Befund)

* Zahlen, Beträge und Ersatzfreiheitsstrafen in allen vier Ländern: keine Funde.
* Richtung aller Ungleichungen und Implikationen: keine Funde.
* Gruppenzuordnung Salzburg § 37 Abs 2 Z 1 bis 3: keine Funde.
* Kärnten Abs 1 lit a bis i (Anzahl und Reihenfolge) und Abs 2: keine Funde, nur F4, F6, F8.
* Gesetzesnummern, Dokumentnummern und Fassungsangaben: keine Funde.
* Sprachliche Wiedergabe des Tiroler Textes („die die“): kein Fehlzitat, siehe oben.

## Urteil des Prüfers

| Befund | Stelle | Bewertung |
|---|---|---|
| F1 Konkurrenz Abs 1 / Abs 2 (Steiermark) und Z 1 / Z 7 (Salzburg) nicht genannt; Antwort „Nein“ zu eng | `Fragen/Ortsbild.lean` `frage_steiermark_gebot_727`, `frage_salzburg_ankuendigung_ersatz`; `StmkOBG/Strafen.lean` `gebot_geringer` | Wichtigster Fund. Die Antworten sind ohne den Zusatz „ohne Bescheid“ bzw. „nur Einzeltatbestand“ zu weit. Der Gesetzestext lässt beide Lesarten zu. |
| F2 „Nur Salzburg“ nur negativ bewiesen | `Ortsbild/Vergleich.lean` `nur_salzburg_ersatz` | Befund überzieht den Satz. Behebbar durch einen Zusatzsatz. |
| F3 lit f zu eng beschrieben | `TirOBG/Strafen.lean` `Verstoss.instandsetzungsauftrag` | Prosafehler, kein Theorem betroffen. |
| F4 lit e ohne Störungsqualifikation | `KtnOBG/Strafen.lean` `Verstoss.e` | Prosafehler, kein Theorem betroffen. |
| F5 Alternativen in lit b und c fehlen | `TirOBG/Strafen.lean` `Verstoss.vorhabenOhneBewilligung`, `Verstoss.schutzzoneOhneBewilligung` | Unschärfe. |
| F6 Alternativen in lit f und i fehlen | `KtnOBG/Strafen.lean` `Verstoss.f`, `Verstoss.i` | Unschärfe. |
| F7 Erschwerungsgrund nicht in Nicht-modelliert | `SbgOBG/Strafen.lean` `## Nicht modelliert` | Unschärfe. |
| F8 Übergangsrecht Plakatständer nicht genannt | `KtnOBG/Strafen.lean` `## Nicht modelliert` | Unschärfe, betrifft Altfälle. |
| F9 Frage prüft nur einen Verstoß | `Fragen/Ortsbild.lean` `frage_tirol_ersatz` | Unschärfe, Satz vorhanden. |
| F10 Gleichheit nur als ¬< bewiesen | `Fragen/Ortsbild.lean` `frage_kaernten_plakatstaender_gleich` | Unschärfe, Satz vorhanden. |
| F11 Prämisse „ohne Bewilligung“ bei lit a | `Fragen/Ortsbild.lean` `frage_tirol_abbruch_40000` | Unschärfe, Antwort richtig. |

Keine Verdrehung von Ungleichungen, keine falsche Rundung, keine falsche Gruppenzuordnung und kein falsches Zitat gefunden. Die Module sind in den Zahlen korrekt; die Funde betreffen Prosa, Antwortumfang und fehlende Konkurrenz-Hinweise.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 Konkurrenz Stmk Abs 1/Abs 2 und Sbg Z 1/Z 7 | `StmkOBG/Strafen.lean` (Befunde, Nicht modelliert, Satz `gebot_geringer` auf den Verstoß ohne Bescheid eingeschränkt); `SbgOBG/Strafen.lean` (Nicht modelliert: Konkurrenz Z 7); `Fragen/Ortsbild.lean` (`frage_steiermark_gebot_727`, `frage_salzburg_ankuendigung_ersatz` nur ohne Bescheidverstoß, Konkurrenz benannt) |
| F2 „Nur Salzburg“ nur negativ | `Ortsbild/Vergleich.lean` `nur_salzburg_ersatz` beweist nun auch die positive Hälfte (`1 ≤ ersatzWochen`, neuer Satz `SbgOBG.Strafen.ersatz_mindestens_eine`) |
| F3 lit f Tirol | `TirOBG/Strafen.lean` Docstring von `Verstoss.instandsetzungsauftrag` um das charakteristische Gebäude und die sonstige bauliche Anlage ergänzt |
| F4 lit e Kärnten | `KtnOBG/Strafen.lean` Docstring um die Störungsqualifikation ergänzt |
| F5 lit b/c Tirol | Docstrings um die Alternativen „zu erklären/erklärt werden soll“ ergänzt |
| F6 lit f/i Kärnten | Docstrings um „vor Wirksamkeit“ und „Feststellung der Behörde“ ergänzt |
| F7 § 37 Abs 2 Satz 2 Sbg | in `SbgOBG/Strafen.lean` unter Nicht modelliert genannt |
| F8 Übergangsrecht Kärnten | geprüft am RIS-Text (Art II Abs 4 der Novelle LGBl. 11/2014): zutreffend; in `KtnOBG/Strafen.lean` unter Nicht modelliert und in der Frage zu `lit. i` genannt |
| F9 Frage Tirol Ersatz | `frage_tirol_ersatz` beweist nun für alle Verstöße über `tirolErsatz_nicht_geregelt` |
| F10 Gleichheit Kärnten | `frage_kaernten_plakatstaender_gleich` beweist Gleichheit (`=`) über `kaerntenHoechststrafe_einheitlich` |
| F11 Prämisse Tirol | Frage ohne „ohne Bewilligung“, sondern „entgegen § 4 Abs 1“ |
