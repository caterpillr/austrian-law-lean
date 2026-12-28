# Review vor dem PR: Gemeindehaushalt ohne Voranschlag (NÖ §§ 73–78, Stmk §§ 76–81, Bgld §§ 68–73), 28. 12. 2026

Unabhängige Gegenprüfung: Antworten und Grenztage zuerst aus dem Gesetzestext, dann Vergleich mit den Modellen, danach das frühere
Review und seine Korrekturen. Gebaut wurde nicht; die Ergebnisse folgen aus den Definitionen. Keine Rechtsauskunft.

**Ergebnis:** Alle sieben Fragen sind in der Sache wie im Modell zu beantworten, auch die Grenztage stimmen. Die Korrekturen des früheren
Reviews sind umgesetzt und treffen zu; bei Befund 11 fehlt die Ergänzung bei der Zweckänderung (unten Punkt 3). Nachgelesen wurden
außerdem drei Stellen, die laut Prüfblatt kein Ergebnis ändern (NÖ § 75 frühere Fassung, Stmk § 76, Bgld § 73 alt und neu): trifft zu.

## Klasse 1: falsches Ergebnis

1. **`BgldGO.Haushaltsfuehrung.zweckPasst`, § 72 Abs 1a.** Abs 1a erlaubt Darlehen „auch für Auszahlungen der operativen Gebarung“.
   Das Modell prüft nur `konsolidierung`, nicht den Zweck. Jeder Zweck ohne dargestelltes Projekt gilt dann als gedeckt, etwa ein
   investives Vorhaben, das nicht im Nachweis der Investitionstätigkeit steht: `darlehenAusgeschlossen` gibt `nein`, Abs 1 schließt es
   aus. Vorschlag: Feld `operativeAuszahlung : Bool`; Abs 1a nur damit anwenden; `frage_bgld_konsolidierung` setzt es auf `true`;
   Beispiel mit `false` ergibt `ja`.

## Klasse 2: fehlende Voraussetzung

2. **Vorbehalt „soweit gesetzlich nicht anderes bestimmt ist“ bei den sonstigen Einnahmen** (`NOeGO…deckt`
   `.sonstigeMittelaufbringung`, `StmkGO…deckt` `.sonstigerErtrag`, `BgldGO…deckt` `.sonstigeEinnahme`). Der Vorbehalt steht vor beiden
   Gliedern: „die Abgaben nach den Hebesätzen des Vorjahres und die sonstigen Mittelaufbringungen der Gemeinde einzuziehen“ (NÖ § 74
   lit b; Stmk § 77 Abs 1 Z 3 und Bgld § 69 Abs 2 Z 2 ebenso). Die drei Fälle geben ohne Eingabe `ja`. Vorschlag:
   `andersBestimmt : Wertung` wie bei `.abgabe`, oder die engere Lesart im Kopf ausweisen und die Gegenlesart zeigen.

## Klasse 3: kleiner

3. **`StmkGO…zweckaenderungAusgeschlossen` und `mehrausgabeAusgeschlossen`, Verfügungsmittel:** § 79 Abs 5 sagt nur, dass Abs 2 und 3
   nicht anwendbar sind. Die Bindung nach Abs 1 bleibt, das `nein` folgt also aus dem Schweigen. Vorschlag: `offen`; mindestens den
   Docstring von `zweckaenderungAusgeschlossen` wie bei `mehrausgabeAusgeschlossen` ergänzen.
4. **NÖ § 77 Abs 3:** Sinngemäß gelten nur „Abs. 1 und 2“. Der Kopf sagt „dieselben Funktionen“, `darlehenAusgeschlossen` enthält aber
   auch die Zweidrittelmehrheit nach Abs 4. Ein Leasing für eine Unternehmung ergäbe `ja`. Vorschlag: im Kopf und Docstring sagen, dass
   bei Abs 3 `fuerUnternehmung := false` zu setzen ist.
5. **`NOeGO…haftungAusgeschlossen` und `BgldGO…haftungAusgeschlossen`:** Die Docstrings sagen nicht, dass `nein` nicht „erlaubt“ heißt
   und die Genehmigung (NÖ § 90, Bgld § 87) offen bleibt.
6. **`BgldGO`, Befund „Ein Rechtsgeschäft ohne besonderes Interesse ist ausgeschlossen“:** § 73 Abs 1 betrifft nur das Gewähren von
   Darlehen, Bürgschaften und sonstige Haftungen. Vorschlag: „Ein Darlehen an Dritte oder eine Haftung …“.
7. **`frage_stmk_neues_vorhaben`:** Der Satz rechnet `.anderes`, das per Definition `nein` ist. Die Tatsachen der Frage kommen nicht vor.
   Vorschlag: `.verpflichtetOderUnaufschiebbar .nein .nein`, Ergebnis ebenfalls `nein`.

## Klasse 4: Text

8. `Fragen/GemeindeHaushaltsfuehrung.lean`: Die Antworten zu `frage_noe_buergschaft`, `frage_stmk_laufende_ausgaben`,
   `frage_bgld_provisorium`, `frage_bgld_konsolidierung` und `frage_bgld_kassier` nennen das Land nicht.
9. `StmkGO…interesseMangelUnwirksam`: Bei `besonderesInteresse = .offen` kommt `none`; der Docstring sagt „Das Interesse fehlt nicht“.
   Vorschlag: „Das Fehlen steht nicht fest“.
10. `BgldGO…Lage.provisoriumBeschlossen` hat keinen Tag. Vor dem Beschluss eines erst im Jänner gefassten Provisoriums bestand die
    Ermächtigung („Solange ein solcher Beschluss … nicht vorliegt“). Vorschlag: „am Tag `tag` beschlossen“.
11. `BgldGO`-Kopf, „Funktionen mit einem Haushaltsjahr erst ab 2020“: `verfuegungZeitlichAusgeschlossen 2019 …` antwortet. Satz
    einschränken oder das Jahr prüfen.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Behoben: neues Feld `operativeAuszahlung`; der Zweig nach § 72 Abs 1a verlangt es, Beispiel für den Gegenfall ergänzt. |
| 2 | Behoben: die sonstigen Mittelaufbringungen, Erträge und Einnahmen haben `andersBestimmt` wie die Abgaben. |
| 3 | Behoben: Verfügungsmittel geben in beiden Funktionen `offen` (Abs 1 wird nicht geprüft). |
| 4 | Behoben: Kopf und Doc-Kommentar nennen `fuerUnternehmung := false` für § 77 Abs 3. |
| 5 | Behoben: beide Doc-Kommentare sagen, dass `nein` nicht „erlaubt“ heißt. |
| 6 | Behoben: Befund auf Darlehen an Dritte und Haftungen beschränkt. |
| 7 | Behoben: die Frage rechnet mit den Tatsachen (weder verpflichtet noch unaufschiebbar). |
| 8 | Behoben: die Antworten nennen das Land. |
| 9 | Behoben: „Das Fehlen steht nicht fest“. |
| 10 | Behoben: Doc-Kommentar des Feldes bezieht es auf den gefragten Tag. |
| 11 | Behoben: Satz im Kopf auf `ermaechtigt` eingeschränkt. |

## Nachkontrolle der Korrekturen

Ein weiterer frischer Reviewer hat die Korrekturen zu diesem Bericht gegen den Gesetzestext nachgelesen: keine Funde der Klasse 1 oder 2.
Ein Punkt der Klasse 3 (Doc-Kommentar von `zweckaenderungAusgeschlossen`, Verfügungsmittel) ist ergänzt.
