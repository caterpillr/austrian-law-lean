# Review: Hinweisgeberschutz in den Ländern (Kärnten, Oberösterreich, Steiermark), 30. 12. 2026

Geprüft: `KrntHSchG/Hinweisgeber.lean`, `OoeHSchG/Hinweisgeber.lean`, `StmkHSchG/Hinweisgeber.lean`, `Fragen/HinweisgeberLaender.lean` (unter `AustrianLawLean/`) gegen die vorliegenden RIS-Volltexte. Eigene Antworten aus dem Gesetzestext wurden vor dem Lesen der Rümpfe festgehalten. Nicht geprüft: die Angaben zur Rechtsprechung (keine Netzabfragen). Die Nachrechnungen der Randtage sind von Hand, nicht in Lean ausgeführt.

Ohne Befund: Gemeinde- und Verbandsschwellen (auch Steiermark ohne Dienstnehmer-Klausel), interner Fristbeginn in Kärnten und der Steiermark, externer Fristbeginn, Verlängerung auf sechs Monate nur extern, Strafbeträge in Cent für Kärnten und Oberösterreich, Dauer der Anspruchsfristen, die wörtlichen Gesetzeszitate in den Köpfen (außer Fund 9 und 15).

## Funde

### Klasse 1 (falsches Ergebnis)

1. **`OoeHSchG/Hinweisgeber.lean`, `rueckmeldeBeginn` / `rueckmeldungEnde`, Z. 133–140.** Ohne Bestätigung wird an den unverschobenen siebten Tag drei Monate angehängt. Das Ende der Sieben-Tage-Frist wird hier nicht in beiden Lesarten gerechnet, obwohl der Kopf sagt, dass offen bleibt, ob ein freier Tag das Ende verschiebt (und `bestaetigungEnde` das so tut). Beispiel: Eingang 31. 1. 2026, siebter Tag 7. 2. (Samstag). Das Modell endet am 7. 5. und sagt für den 8. 5. `nein`. Läuft die Sieben-Tage-Frist erst am 9. 2. ab, sind es der 9. 5. (Samstag), verschoben der 11. 5. Ebenso Eingang 27. 3. 2026 (siebter Tag Karfreitag): Modell `nein` ab 4. 7., andere Lesart bis 7. 7. Richtig wäre dort `offen`. Gesetz: § 6 Abs 4 („nach Ablauf der Frist von sieben Tagen“).

2. **`StmkHSchG/Hinweisgeber.lean`, `loeschenZulaessig`, Z. 196–202; `stmk_loeschen_beispiel`, Z. 206–210.** Am 30. Jahrestag (Verarbeitung 2. 3. 2026, Tag 2. 3. 2056) ergibt `.nein` als Erforderlichkeit „Löschen zulässig“. Nach der eigenen Lesart („wie eine Monatsfrist“) gehört der Jahrestag noch zur Frist (`rechtzeitig` zählt den Endtag mit). Die dreißig Jahre sind erst danach abgelaufen. Der Vergleich müsste `≤` sein. Gesetz: § 21 Abs 9 (zweiter Absatz mit dieser Nummer).

### Klasse 2 (falsche oder unvollständige Aussage, fehlende Voraussetzung)

3. **`OoeHSchG/Hinweisgeber.lean`, Befund „Gemeindeverbände ohne Einwohnerklausel“, Z. 35–37.** „Anders als Kärnten und Steiermark“ ist falsch. Die Steiermark stellt bei Gemeindeverbänden ebenfalls nur auf mindestens 50 Dienstnehmer ab (§ 8 Abs 1 Z 3 StHSchG, so auch im Steiermark-Modul). Nur Kärnten hat die Einwohnerklausel.

4. **`StmkHSchG/Hinweisgeber.lean`, `hoechststrafeCent`, Docstring Z. 214, Funktion Z. 215–216.** „im Wiederholungsfall bis zu 10 000 Euro … Höchstbeträge“ steht nicht im Gesetz. § 25 Abs 2 sagt „im Wiederholungsfall mit 10 000 Euro“; der Kopf (Z. 22) zitiert es richtig. Ob das ein fester Betrag oder ein Höchstbetrag ist, ist eine offene Lesart, die still entschieden und nicht genannt wird.

5. **`StmkHSchG/Hinweisgeber.lean`, `unwirksamkeitRechtzeitig` / `schadenersatzRechtzeitig`, Z. 168–177.** (a) § 20 Abs 1 gilt nur für Landes-, Gemeinde- und Gemeindeverbandsbedienstete. Nach Abs 5 gelten für alle anderen nur Abs 2 und 3. Die Funktion hat dafür keine Eingabe, der Docstring nennt die Voraussetzung nicht und sie liefert für jeden `ja`. (b) „Zweite Frist neben Abs 1“ (Z. 174) widerspricht dem Wortlaut „Anstelle des Anspruchs nach Abs. 1“. (c) Dass Abs 2 über Abs 5 auch für Nicht-Bedienstete gilt, steht nirgends.

6. **Kärnten, anonyme Meldungen: `KrntHSchG/Hinweisgeber.lean`, Befund Z. 36–37, Docstrings Z. 124 und 132; `Fragen`, `frage_krnt_anonym`, Z. 29–30.** § 2 Abs 5 wird übergangen: „Dieses Gesetz gilt nicht für anonyme Meldungen.“ Dass dies auch § 10 Abs 2 und 4 erfasst, ist daher keine bloße Lesart. Die Antwort „Offen“ sollte lauten: Nach dem Gesetz besteht keine solche Pflicht (mit der Ausnahme des § 2 Abs 5 Satz 2, die nur den Schutz betrifft). Die Steiermark hat dazu auch § 3 Abs 6.

7. **`externeRueckmeldungEnde` in allen drei Modulen (Krnt Z. 151, Oö Z. 172, Stmk Z. 157).** Es gibt keine Eingabe „anonym“. Für anonyme Meldungen liefert das Modell eine Frist, obwohl Kärnten (§ 2 Abs 5, § 14 Abs 1 Satz 2) und die Steiermark (§ 15 Abs 1 Satz 2) sie ausnehmen und Oberösterreich nach der Lesart des Moduls nichts regelt. Die Annahme „nicht anonym“ steht nirgends.

8. **`zaehlbar`, Docstring in allen drei Modulen (Krnt Z. 73, Oö Z. 72, Stmk Z. 78).** (a) „Für frühere Daten gibt jede Funktion dieses Moduls `none` oder `offen` aus“ ist falsch: `externeRueckmeldungEnde` und `fristEnde` rechnen auch für 1999 und für Eingänge vor dem Inkrafttreten ein festes Ende. (b) „`Datum.toTag` zählt die Tage erst ab dem Jahr 2000“ ist falsch: Laut `Grundlagen/Datum.lean` zählt es ab dem 1. 1. 1600.

9. **`StmkHSchG/Hinweisgeber.lean`, Lesart Z. 50 und Docstring `loeschenZulaessig` Z. 193.** „dreißig Jahre ab der letztmaligen Verarbeitung“ steht in „…“, ist aber kein Wortlaut. § 21 Abs 9 sagt „ab ihrer letztmaligen Verarbeitung oder Übermittlung dreißig Jahre“. Die Übermittlung als Fristbeginn fehlt in Kopf, Docstring und Parametername (`letzteVerarbeitung`). Eine spätere Übermittlung würde die Frist neu auslösen.

10. **`OoeHSchG/Hinweisgeber.lean`, Abschnittsüberschrift Z. 167 gegen „Nicht modelliert“ Z. 53.** Angekündigt ist „§ 9 Abs 2 Z 2 und 6“, die externe Bestätigung (Z 2) ist aber nicht modelliert, und „Nicht modelliert“ führt Z 1 bis 5 auf. Auch Z 9 bis 11 sowie Abs 1, 3 und 4 fehlen in der Liste.

11. **`KrntHSchG/Hinweisgeber.lean`, „Nicht modelliert“, Z. 51–58.** Unvollständig: Es fehlen § 14 Abs 1 bis 6 und 8 bis 10 (darunter die externe Bestätigung binnen sieben Tagen mit ihren Ausnahmen, Abs 4) und § 19 Abs 2 (Versuch strafbar).

### Klasse 3 (Kleinigkeiten)

12. **`OoeHSchG`, `Meldung.bestaetigt` / `rueckmeldeBeginn`, Z. 120–137.** Eine Bestätigung vor dem Eingang (oder vor 2000) wird nicht abgefangen und liefert ein festes Ergebnis. Dass auch eine verspätete Bestätigung (nach sieben Tagen) die Rückmeldefrist neu beginnen lässt, folgt dem Wortlaut, sollte aber genannt werden.

13. **`Fragen`, `frage_ooe_rueckmeldung`, Z. 37–38.** Die Frage „Bis wann“ wird mit „Ja, bis 9. Juni 2026“ beantwortet.

14. **`StmkHSchG`, „Nicht modelliert“, Z. 61.** „§ 20 Abs 3 bis 6 (Beweislast, Entschädigung, Verzicht)“: Der Verzicht steht in Abs 9; Abs 4 (Dienstbehörde), Abs 5 (Kreis) und Abs 8 (Haftung) sind nicht benannt.

15. **Hausstil.** „nicht geregelt“, „keine Frist“ (Krnt, Oö) und „so lange … erforderlich“ (Krnt Z. 57) stehen in „…“, sind aber nicht oder nicht so Normwortlaut. „so lange … erforderlich“ ist eine gekürzte Umschreibung von § 20 Abs 5 („so lange aufzubewahren, als es … erforderlich und verhältnismäßig ist“).

16. **Sprache.** Stmk Befund Z. 44 „Vor dem dreißigsten Jahr“ meint „vor Ablauf von dreißig Jahren“. Krnt Z. 49 („Kenntnis des Tages, der nicht mitgezählt wird“) und Z. 24–25 (Geltungsbeginn) sind verdreht formuliert.

17. **`StmkHSchG`, `fassungStichtag` für § 20 Abs 1 und 2, Z. 165–177.** `offen` für Kenntnis vor dem 27. 2. 2026 ist vorsichtig und ausgewiesen. Der vorliegende § 27 Abs 2 nennt als Änderung aber nur das Inhaltsverzeichnis und § 20 Abs 7. Die frühere Fassung zu lesen würde diese `offen` voraussichtlich auflösen.

## Erledigung


| Fund | Erledigung |
|---|---|
| 1 | Behoben: `OoeHSchG.rueckmeldungEnde` rechnet ohne Bestätigung beide Starttage (7. Tag, verschoben); Theorem `ooe_rueckmeldung_offen_wochenende` (Eingang 31. 1. 2026: 7. Mai ja, 8. Mai offen, 12. Mai nein). |
| 2 | Behoben: `StmkHSchG.loeschenZulaessig` mit `≤`; `stmk_loeschen_beispiel` angepasst (2. 3. 2056 noch nein, 3. 3. 2056 ja). |
| 3 | Behoben: Oö-Befund berichtigt (Kärnten § 7 Abs 1 lit c mit Einwohnerklausel; Steiermark § 8 Abs 1 Z 3 wie Oberösterreich). |
| 4 | Behoben: Docstring; Wiederholungsbetrag als Lesart gekennzeichnet. |
| 5 | Behoben: Docstrings zu § 20 Abs 1 (nur Bedienstete, Abs 5) und Abs 2 (Alternative, nicht zweiter Anspruch). |
| 6 | Behoben: § 2 Abs 5 im Befund; Frage „anonyme Meldung“ korrigiert (Nein, kein Gesetzesgeltung). |
| 7 | Teilweise: Docstring „Nur für nicht anonyme Meldungen aufrufen“ in allen drei Modulen; die Funktion nimmt keine Eingabe „anonym“ auf (offen, siehe PR). |
| 8 | Behoben: `zaehlbar` mit 1600 (wie `Datum.toTag`); Docstring nennt die Grenzen. |
| 9 | Behoben: Lesart nennt Verarbeitung oder Übermittlung (`letzteVerarbeitung`). |
| 10 | Behoben: Oö-Überschrift „§ 9 Abs 2 Z 6“; „Nicht modelliert“ nennt Abs 1, 3, 4 und Abs 2 Z 1 bis 5, 7 bis 11. |
| 11 | Behoben: Krnt „Nicht modelliert“ um § 14 Abs 1 bis 6 und 8 bis 10 und § 19 Abs 2 ergänzt. |
| 12 | Offen: Bestätigung vor dem Eingang wird nicht abgefangen (Oö). Im PR als offener Punkt. |
| 13 | Behoben: Frage als Ja/Nein-Frage formuliert. |
| 14 | Behoben: Stmk „Nicht modelliert“ § 20 Abs 3 bis 6 und 8 benannt. |
| 15 | Behoben: „…“ nur für Normwortlaut; übrige Begriffe in ‚…‘. |
| 16 | Teilweise: Stmk-Formulierung „Vor Ablauf von dreißig Jahren“; Kärnten-Geltungsbeginn nicht umgeformt. |
| 17 | Offen: frühere Fassung von StHSchG § 20 nicht gelesen; bleibt `offen` (siehe PR). |
