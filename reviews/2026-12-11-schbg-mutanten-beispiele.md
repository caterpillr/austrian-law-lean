# Semantisches Review vom 11. Dezember 2026: SchBG, Beträge, Erhöhungen und Einzelwerte von `grund` gebunden (Issue #791)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 (besonders 3.2) und `CONTRIBUTING.md`. Gegenstand: der Beitrag „SchBG: Beträge, Erhöhungen und Einzelwerte von grund gebunden (#791)“ gegen `main`, **4 Dateien, 316 Zeilen hinzu, 4 weg**: `AustrianLawLean/SchBG/Hoehe.lean` (+188), `AustrianLawLean/SchBG/Anspruch.lean` (+88), `AustrianLawLean/SchBG/Besondere.lean` (+29), `AustrianLawLean/Fragen/Schuelerbeihilfe.lean` (+15). Der Beitrag beantwortet Issue #791 („Welche kleinen Sätze fehlen im SchBG-Modul?“), also den Issue-Kandidaten und Abschnitt (4) „Mutationstest“ aus `reviews/2026-12-11-pr771-schbg.md` (30 Überlebende).

Ich habe keine Datei außer dieser geändert, nichts committet und keine Schreibaktion mit gh ausgeführt.

## Gesamturteil: übernehmen nach einer Pflichtkorrektur (`stand.json`), dazu kleine Prosa-Korrekturen

**Die Sätze stimmen, die Zahlen stimmen, und die Lücken aus dem Mutationstest sind geschlossen.** Ich habe jede Zahl in den neuen Sätzen, Docstrings und Fragen mit exakten Brüchen in Python nachgerechnet, an Grenzen beide Seiten, und eine Stichprobe von 13 Mutationen aus der Liste des Vor-Reviews nachgespielt: Alle 13 werden jetzt bemerkt. Die drei neuen Zitate (§ 1b Abs 4 SchBG, § 12 Abs 4 Satz 2 und 3 SchBG, Art. 1 Z 3 bis 5 der Verordnung 2026 im Kopf von `Besondere.lean`) stehen wörtlich im RIS-Text. Bestehende Definitionen sind nicht verändert: Der Code ist unverändert, neu ist nur ein Docstring am Feld `Antrag.ordentlicherSchueler`, dazu eine geänderte Zeile unter „Nicht modelliert“ und zwei Importe von `ASVG.BemessungUnfall` (für § 108f ASVG, auf den § 12 Abs 4 verweist). Die vier Module bauen mit `--wfail`. Klasse 1 und 2: keine.

**Pflichtkorrektur:** `verify/check_sources.sh` bricht ab: „zitierte Fassung NOR40197035 fehlt in stand.json“. Der Kopf von `Anspruch.lean` nennt und zitiert jetzt § 1b SchBG, ohne dass die Fassung in `stand.json` steht (`CONTRIBUTING.md`: „Jede zitierte RIS-Fassung steht in `stand.json`.“). Damit ist das Gate rot und CI schlägt fehl (Klasse 4, Fund 1).

Daneben gibt es nur Textfunde der Klasse 3 und 4. Am wichtigsten ist der Befund zum behinderten Kind im Kopf von `Hoehe.lean`: Seine Überschrift ist allgemeiner als die Rechnung, und „ungekürzt“ stimmt nur vor der Rundung und vor dem Abschneiden bei 0 (Fund 2).

## Werkzeuge und Quellen

* **RIS-Texte (zwischengespeichert im Repo unter `.ris-cache/`):** § 1b (`NOR40197035`), § 9 (`NOR40247490`), § 11 (`NOR40247492`), § 12 (`NOR40247497`) SchBG, Verordnung BGBl. II Nr. 305/2026 Art. 1 (`NOR40281165`, alle 27 Ziffern). Die Zitate habe ich mit normalisierten Leerzeichen auf Enthaltensein im Text geprüft: § 1b Abs 4 und § 12 Abs 4 Satz 2 und 3 stehen dort wörtlich. Den Anpassungsfaktor 2026 von 1,027 habe ich aus `ASVG.BemessungUnfall.anpassungsfaktor2026` übernommen (Kopf dort: Verordnung BGBl. II Nr. 226/2025). Eine neue RIS-Abfrage war nicht nötig.
* **Nachrechnung** mit Python (`fractions.Fraction`) und einem Nachbau von `elternstaffel`, `verdoppelt` und `teilEuro`: alle 22 Felder 2025 mal 1,027 mit kaufmännischer Rundung, mit Abrundung und mit Aufrundung; die drei Beträge des § 10; jede Grenze in `grenzen_2025`, `behindert_letzter_euro` und `verheiratet_letzter_euro` beidseitig; `behindert_beispiel`, `eltern_und_ehegatte`, `betraege2025_grenzen`, `erhoehung_deckel`, `grund_einzelwerte` und beide neuen Fragen. Dazu habe ich die Grenze des behinderten Kindes nach beiden Lesarten und mit eigenem Einkommen gesucht (für Fund 2).
* **Mutations-Stichprobe** in einer Kopie außerhalb des Arbeitsbaums: Jedes mutierte Modul habe ich einzeln gegen die gebauten Abhängigkeiten elaboriert (`lake env lean -M 2048`, über `tools/begrenzt.sh`). Den Arbeitsbaum habe ich nicht verändert.
* **Lean:** `lake build AustrianLawLean.SchBG.Hoehe AustrianLawLean.SchBG.Anspruch AustrianLawLean.SchBG.Besondere AustrianLawLean.Fragen.Schuelerbeihilfe --wfail`: erfolgreich. Außerdem `verify/kernlogik.py` (0 harte Verstöße, Bestand unverändert 1 515) und `verify/check_sources.sh` (**Fehler**, siehe Fund 1). Nicht gelaufen sind der volle Bau, `verify/Axioms.lean`, `verify/test_ris.py` und `verify/check_links.sh`.
* **Gelesen:** Issue #791 samt dem Gemini-Kommentar des Maintainers, `reviews/2026-12-11-pr771-schbg.md` und den ganzen Diff, dazu die benutzten Definitionen in `Hoehe.lean` (`Betraege`, `elternstaffel`, `absetzbetrag`, `freibetrag`, `verdoppelt`, `teilEuro`, `ergebnis`, `elternFall`, `ohneEinkommen`), in `Anspruch.lean` (`anspruchsberechtigt`, `schuleFuer…`, `erhoehungHalbmonate`, `altersgrenzeEingehalten`, `ausserBetracht`, `grund`, `hakSchuelerin`, Kopf mit den Annahmen (1) bis (4)) und in `Besondere.lean` (`monatsbetrag`), sowie `site/build.py` (Auflösung der Namen in Code-Schrift).

## Prüfung im Einzelnen

### Zahlen (alle mit Python nachgerechnet)

| Satz / Text | Wert im Beitrag | Nachrechnung |
|---|---|---|
| `Hoehe.verordnung2026_aus_2025` | alle 22 Felder 2025 · 1,027, kaufmännisch gerundet = `betraege2026` | 22 von 22 gleich; kein Wert liegt genau auf ,500 |
| `verordnung2026_rundet_kaufmaennisch` | 1 845 · 1,027 = 1 894,815 (ab: 1 894, kfm.: 1 895); 2 119 · 1,027 = 2 176,213 (auf: 2 177, kfm.: 2 176) | gleich |
| `Besondere.verordnung2026_aus_2025` | 1 199,536 / 560,742 / 211,562 → 1 200 / 561 / 212 | gleich |
| `Besondere.monatsbetrag_2025` | 2 126 / 1 168 / 1 374 Euro | gleich |
| `betraege2025_grenzen` | 6 822,00 / 6 822,01; 6 956,00 / 6 956,01; Absetzbeträge; 2 361,00 / 2 361,01; Freibeträge 5 593 und 4 161 | gleich |
| `grenzen_2025` | Schulbeihilfe 27 851,00 → 1 Euro, 27 851,01 → 0; Heimbeihilfe 31 123,00 / 31 123,01 | gleich |
| `behindert_letzter_euro` | 37 308,40 → 1 Euro, 37 308,41 → 0; 28 604,40 + 8 704 = 37 308,40 | gleich; Staffel bei 37 308,40 = 5 965,00 |
| `behindert_beispiel` | 2 983 / 3 403 / 3 965,50 → 3 966 / 4 385,50 → 4 386, Summe 8 352 | gleich |
| `verheiratet_letzter_euro` | 26 324,00 − 7 144 = 19 180; 15 % = 2 877; 1 895 + 982,50 − 2 877 = 0,50 → 1 | gleich |
| `eltern_und_ehegatte` | 569 + 856,80; 1 895 − 712,90 = 1 182,10 → 1 182 | gleich |
| `erhoehung_deckel` | 144 → 120; 121 → 120; 119; Grenze 479 Monate bei 119 und 120 halben Monaten | gleich |
| `frage_behindertes_kind` | 1 895 + 1 088 − 4 137,90 / 2 = 914,05 → 914 | gleich |

Zusatzbefund aus derselben Rechnung: Auch die beiden Ziffern der Verordnung 2026, die das Modell nicht führt, folgen derselben Regel (Z 1, § 4 Abs 4: 6 821 · 1,027 = 7 005,167 → 7 005; Z 27, § 20a: 135 · 1,027 = 138,645 → 139). Der Befund „Die Verordnung 2026 ist aus der Verordnung 2025 richtig gerechnet“ gilt also für alle 27 Ziffern. Das könnte so im Text stehen, mit dem Hinweis, dass zwei davon nur nachgerechnet und nicht im Modell gebunden sind.

### Behauptungen über Mutationen

Die Docstrings behaupten an drei Stellen, ein Satz binde einen Betrag genau. Alle drei Aussagen stimmen:

* `behindert_letzter_euro`: Mit 2 175 Euro ergibt sich bei 37 308,40 Euro `verdoppelt` = 0, also keine Beihilfe. Mit 2 177 Euro ergibt sich bei 37 308,41 Euro (19 975 + 10 000) / 20 000 = 1, also noch 1 Euro.
* `verheiratet_letzter_euro`: Mit 1 966 Euro gibt es bei 26 324,01 Euro noch 1 Euro, mit 1 964 Euro bei 26 324,00 Euro schon nichts. Die Mutante 1 965 → 1 966 hat im Nachspiel auch dieser Satz für sich bemerkt, nicht nur `verordnung2026_aus_2025`.
* `Hoehe.verordnung2026_aus_2025` („jede Änderung eines einzelnen Betrags um einen Euro … ändert eine Seite“): Weil 1 027 ≥ 1 000 ist, verschiebt +1 Euro im Jahr 2025 den aufgewerteten Wert um mindestens einen Euro.

Nachgespielte Mutationen, alle **bemerkt** (in Klammern der Satz, der sie bemerkt): `betraege2026.erhoehungAbs2` 1965→1966 (`verordnung2026_aus_2025`, `verheiratet_letzter_euro`); `erhoehungAbs3` 2176→2177 (dazu `behindert_beispiel`, `behindert_letzter_euro`); `betraege2025.erhoehungAbs2` 1913→1914 und `betraege2025.absetzBehindert` 3278→3279 (`verordnung2026_aus_2025`, beim zweiten auch `betraege2025_grenzen`); „Erhöhung Abs 3 entfällt“; „`verdoppelt` ohne Ehegattenverminderung“ (`eltern_und_ehegatte`); Höchstgrenze 120→119 (`erhoehung_deckel`); „Medizinische Fachassistenz keine Schulbeihilfe“ (`fachassistenz_jede_stufe`); `ordentlich || Alter` und „Heim ohne Schule“ in `grund` (`grund_einzelwerte`, `grund_heim_ohne_schule`); „§ 1a sonst immer nein“ (`sonst_mit_elternteil`); „Aufgabe ohne ein Jahr“ (`aufgabe_kuerzer_als_ein_jahr`); `Besondere.betraege2025.kind` 206→207. Bei `betraege2025.erhoehungAbs2` bemerkt nur die Gleichung der Valorisierung die Mutation, so ist es gebaut: Die Werte 2025 sind relativ zu den Werten 2026 gebunden, und diese sind durch die Beispiele 2026/27 selbst gebunden. Die Mutante „`freibetrag` nur Schüler, ohne `= 0`“ ist äquivalent (`min _ 0 = 0`). `freibetrag_ohne_lohn` sagt das richtig und behauptet nicht, sie zu fangen.

### Lesarten, Fragen, Wertungsregel

* **Lesarten:** Die kaufmännische Rundung des § 12 Abs 4 ist als **Lesart** gekennzeichnet (`Hoehe.Betraege.aufgewertet`, ebenso im Docstring von `Besondere.verordnung2026_aus_2025`). Die zweite Lesart, dass auch bei der Schule für medizinische Assistenzberufe nur ordentliche Schüler Schulbeihilfe bekommen, ist im Docstring von `grund_feststehender_mangel` gekennzeichnet. Der Wortlaut trägt die Beobachtung: In § 9 Abs 1 steht „als ordentlicher Schüler“ vor dem „oder einer Schule für medizinische Assistenzberufe“, während § 11 Abs 1 für „eine in § 9 Abs. 1 genannte Schule“ „als ordentlicher Schüler“ verlangt. Zur Ablage im Kopf siehe Fund 4.
* **§ 1b Abs 4:** Dass das Feld `ordentlicherSchueler` für gleichgestellte außerordentliche Schüler mit `true` zu belegen ist, steht jetzt im Docstring des Feldes und unter „Nicht modelliert“. Das passt zu „sind ordentlichen Schülern gleichgestellt“, und der Code ist unverändert.
* **Fragen:** Beide beginnen mit „Ja“ oder „Nein“ und rechnen richtig. `frage_ausserordentliche_schuelerin` nennt ihre Annahme. Bei `frage_behindertes_kind` fehlen zwei Annahmen (Fund 5).
* **3.2:** Keine neuen Strukturfelder, keine Voreinstellungen. `grund_feststehender_mangel` und `grund_heim_ohne_schule` zeigen für jeden Antrag, dass ein feststehender Mangel jede offene Wertung schlägt.

## Funde

### Klasse 1: Wortlaut einer Norm falsch zitiert

Keine. § 1b Abs 4 SchBG (`NOR40197035`), § 12 Abs 4 Satz 2 und 3 SchBG (`NOR40247497`) und Art. 1 Z 3 bis 5 der Verordnung 2026 (`NOR40281165`) stehen wörtlich im RIS-Text.

### Klasse 2: Code falsch oder Beweis wertlos

Keine. Die allgemeinen Sätze (`behindert_nie_weniger`, `erhoehungsgrund_nie_weniger`, `grund_feststehender_mangel`, `grund_heim_ohne_schule`) gelten für alle Tabellen, Fälle oder Anträge und sind keine Leerformeln. Zu jedem gibt es ein Beispiel, das die Annahmen erfüllt (`behindert_beispiel`, `grund_einzelwerte`).

### Klasse 3: Aussage falsch, unvollständig oder falsch zugeschrieben

Keine im engeren Sinn. Der Befund unter Fund 2 sagt in Überschrift und Satzteil mehr, als die Sätze tragen. Ich führe ihn wie im Vor-Review (dort `site/befunde.md`, 12,5 Cent) unter Klasse 4, weil die Lean-Sätze selbst richtig sind und ihre Docstrings die Einschränkung nennen.

### Klasse 4: Kennzeichnung, Kleinigkeiten

1. **`stand.json`: Die Fassung von § 1b fehlt, das Gate ist rot (Pflicht vor dem Merge).** Der Kopf von `SchBG/Anspruch.lean` (Fassungszeile und neues Zitat § 1b Abs 4) nennt `NOR40197035`. `verify/check_sources.sh` meldet „zitierte Fassung NOR40197035 fehlt in stand.json“ und endet mit Status 1. Vorschlag für einen neuen Eintrag in `normen`: `{"kurz": "SchBG", "gesetzesnummer": "10009531", "art": "Art. 2 §", "nummer": "1b", "dokumentnummer": "NOR40197035", "dateien": ["AustrianLawLean/SchBG/Anspruch.lean"]}`. Laut RIS gilt die Fassung BGBl. I Nr. 138/2017 seit 16. 9. 2017.

2. **`SchBG/Hoehe.lean`, Kopf, Befund „Ein erheblich behindertes Kind bekommt bis zu einem um 8 704 Euro höheren Elterneinkommen Schulbeihilfe“ (Zeilen 218 bis 223, zu `behindert_nie_weniger` und `behindert_letzter_euro`).**
   * Die Überschrift ist allgemein formuliert, die 8 704 Euro gelten aber nur, solange beide Grenzen in der 25-%-Stufe liegen und eine Beihilfe allein zusteht (oder die Lesart `jeZurHaelfte` gilt). Der Satz danach schränkt richtig ein („Mit der Schulbeihilfe allein, Eltern zusammen und sonst nichts“), die Überschrift nicht. Gegenbeispiele aus dem Modell (2026/27, Eltern zusammen): Bei beiden Beihilfen nach `jeVoll` liegt die Grenze der Schulbeihilfe bei 21 026,40 Euro ohne und bei 25 378,40 Euro mit Behinderung, das sind **4 352 Euro** mehr. Mit 13 000 Euro eigener Bemessungsgrundlage des Schülers (Schulbeihilfe allein) sind es 16 217,50 und 25 320,40 Euro, also **9 102,90 Euro** mehr. Außerdem heißt es „Elterneinkommen“, während Satz und Rechnung von der Bemessungsgrundlage der Eltern sprechen. Vorschlag: „Mit der Schulbeihilfe allein (Eltern zusammen, sonst nichts) bekommt ein erheblich behindertes Kind bis zu einer um 8 704 Euro höheren Bemessungsgrundlage der Eltern Schulbeihilfe“.
   * „Die Erhöhung … kommt ungekürzt dazu“: `behindert_nie_weniger` beweist das für `verdoppelt`, also vor der Rundung und vor dem Abschneiden bei 0. Der Docstring des Satzes sagt das auch („vor der Rundung genau die Hälfte der Erhöhung mehr“). Für den ausgezahlten Betrag stimmt es nicht. Das eigene Beispiel `frage_behindertes_kind` zeigt das: Bei 30 000 Euro bringt die halbe Erhöhung von 1 088 Euro nur 914 Euro mehr (0 → 914), weil ohne Behinderung der negative Rest bei 0 abgeschnitten wird. Vorschlag: „kommt vor Rundung und Abschneiden bei 0 ungekürzt dazu; ausgezahlt wird nie weniger“.

3. **`SchBG/Anspruch.lean`, `erhoehung_deckel` (Docstring, Zeilen 549 bis 554).**
   * „neun Jahre und ein Monat Pflege“ und „acht Jahre und 23 Monate Pflege“ liest man als Pflegezeiten von neun bzw. acht Jahren. Gemeint und bewiesen sind `⟨0, true, 9, 1⟩` und `⟨0, true, 8, 23⟩`, also neun Jahre **Selbsterhalt** und ein Monat Pflege (24 · 5 + 1 = 121 → 120) bzw. acht Jahre Selbsterhalt und 23 Monate Pflege (24 · 4 + 23 = 119). Vorschlag: „neun Jahre Selbsterhalt und ein Monat Pflege …; acht Jahre Selbsterhalt und 23 Monate Pflege …“.
   * „der Deckel selbst ist deshalb nur hier beobachtbar“ geht zu weit. Unbeobachtbar über `altersgrenzeEingehalten` ist nur der Unterschied zwischen 119 und 120 halben Monaten (beide geben 479 Monate). Dass es überhaupt einen Deckel gibt, zeigen `altersgrenze_hoechstens_vierzig` und das letzte Glied dieses Satzes (ohne Deckel wären 144 halbe Monate erlaubt, `⟨480, true, 10, 0⟩` hielte die Grenze ein). Auch 120 → 121 würde dort bemerkt (2 · 480 < 961). Vorschlag: „der genaue Wert 120 (statt 119) ist deshalb nur hier beobachtbar“.

4. **`SchBG/Anspruch.lean`: Die neu benannte Lesart steht nicht unter den Annahmen im Kopf.** Der Docstring von `grund_feststehender_mangel` nennt eine **Lesart**: Auch bei der Schule für medizinische Assistenzberufe verlangt das Modell den ordentlichen Schüler, obwohl § 9 Abs 1 „als ordentlicher Schüler“ nach dem Satzbau für diese Schule nicht wiederholt. Die Modellierung ist nicht neu, aber jetzt ausdrücklich eine Lesart. Sie gehört deshalb als Annahme (5) unter „Annahmen (Lesarten)“ im Kopf, wo die Annahmen (1) bis (4) stehen. Ein Leser des Kopfs findet sie sonst nicht. (Im Kopf stand bisher „außerordentliche Schüler (§ 1b Abs 4)“ unter „Nicht modelliert“. Die neue Fassung passt, sie trifft aber die Assistenzschule nicht.)

5. **`Fragen/Schuelerbeihilfe.lean`, `frage_behindertes_kind`: Zwei Annahmen fehlen.** Die Antwort „Ja, 914 Euro“ rechnet mit `elternFall`, also ohne Erhöhungsgrund nach § 12 Abs 2 und ohne Ehegatten. Die Nachbarfrage `frage_eltern_dreissigtausend` nennt „kein Erhöhungsgrund“ ausdrücklich, diese Frage nicht. Außerdem setzt sie den Anspruch dem Grunde nach voraus (§§ 1a, 2 Z 2, § 9 Abs 1: ordentlicher Schüler, Altersgrenze) und dazu die Lesart, dass die Bedürftigkeit aus der Rechnung folgt (Annahme 2 in `Hoehe.lean`). Vorschlag: „Annahme: kein Erhöhungsgrund nach § 12 Abs 2, der Anspruch dem Grunde nach (§§ 1a, 2, 9 Abs 1) besteht.“ Kleinigkeit: Die 2 176 Euro sind der Betrag der Verordnung 2026, im Gesetz steht 1 746 Euro. Der Hinweis „Schuljahr 2026/27“ steht im ersten Satz, das reicht, ein Zusatz „(Verordnung 2026)“ wäre eindeutiger.

6. **Sätze, die nur entfalten, sind nicht ausgewiesen (`CONTRIBUTING.md`: „Sätze, die nur eine Definition entfalten, als solche ausweisen“).** `Anspruch.fachassistenz_jede_stufe` heißt „**Satz:**“ und wird mit `⟨rfl, rfl⟩` bewiesen. `Hoehe.freibetrag_ohne_lohn` heißt „**Satz:**“ und wird mit `simp [freibetrag]` bewiesen. Beide entfalten nur die Definition. Vorschlag: „(ausgewiesen: entfaltet `schuleFuerSchulbeihilfe`/`schuleFuerHeimbeihilfe`)“ bzw. „(ausgewiesen: entfaltet `freibetrag`, Deckel des letzten Satzes)“. Als Bindung gegen Mutationen behalten beide ihren Wert. Bei `freibetrag_ohne_lohn` ist „Daraus folgt, dass die Bedingung `nichtselbst = 0` … nichts ändert“ eine Aussage über eine andere Definition, die Lean nicht beweist. Sie stimmt (`min _ 0 = 0`), sollte aber als Folgerung im Text stehen und nicht als Inhalt des Satzes.

7. **Hinweis zu `verordnung2026_rundet_kaufmaennisch` und zum Befund „Gerundet ist kaufmännisch“ (Kopf `Hoehe.lean`, Zeile 215).** Die Daten schließen Abrunden und Aufrunden aus, aber keine andere Rundung zum nächsten Euro: Keiner der 27 Werte endet genau auf ,500 (am nächsten liegt `absetzBehindert` mit 3 366,506). Der Docstring von `Betraege.aufgewertet` kennzeichnet die Rundung richtig als Lesart. Im Kopf könnte stehen „gerundet wird zum nächsten Euro (kaufmännisch, Lesart)“. Das ist kein Fehler, nur eine Präzisierung.

## Gut gelöst

* **Die Gleichung der Valorisierung als Satz:** `Hoehe.verordnung2026_aus_2025` (22 Felder, `rfl`) und `Besondere.verordnung2026_aus_2025` binden die Werte 2025 an die Werte 2026 und prüfen zugleich, dass die Verordnung § 12 Abs 4 einhält. Das ist ein echter Befund „Verordnung gegen Gesetz“. Der Gesetzesverweis auf § 108f ASVG ist ein Lean-Import (`ASVG.BemessungUnfall.anpassungsfaktor2026`, `aufwerten`), wie es `AGENTS.md` verlangt, und nicht eine zweite Kopie des Faktors. `verordnung2026_rundet_kaufmaennisch` zeigt, dass weder Ab- noch Aufrunden die Tabelle ergibt.
* **Jeder Betrag bestimmt ein Ergebnis:** Für die Erhöhungen nach § 12 Abs 2 und 3 gibt es Grenzsätze, an denen ein Euro mehr oder weniger eine Seite kippt (`behindert_letzter_euro`, `verheiratet_letzter_euro`). Die Docstrings sagen das, und es stimmt. Im Vor-Review hatte die Rundung den einen Euro bei `erhoehungAbs2` verdeckt, das ist jetzt behoben.
* **Allgemeine Sätze statt nur Beispiele:** `behindert_nie_weniger` und `erhoehungsgrund_nie_weniger` gelten für jede Tabelle und jeden Fall. `grund_feststehender_mangel` setzt „feststehend schlägt offen“ (3.2) für jeden Antrag als Satz um.
* **Äquivalente Mutanten erkannt:** `freibetrag_ohne_lohn` sagt ehrlich, dass die Bedingung `nichtselbst = 0` neben dem Deckel nichts ändert, statt einen Test vorzutäuschen. `erhoehung_deckel` erklärt, warum 119 und 120 halbe Monate über `altersgrenzeEingehalten` nicht zu unterscheiden sind, und bindet den Wert dort, wo er sichtbar ist.
* **Ehrliche Lesart zur medizinischen Fachassistenz:** Der Satzbau von § 9 Abs 1 gegenüber § 11 Abs 1 ist genau beobachtet und als Lesart benannt (nur noch in den Kopf übernehmen, Fund 4).
* **Issue #791 ist vollständig abgearbeitet:** Jeder Punkt des Issues hat einen Satz: `erhoehungAbs2`/`erhoehungAbs3` mit `behindert := true`, die Felder 2025, `Besondere.betraege2025`, `grund` mit abweichenden Einzelwerten, `§ 1a sonst` mit `elternteilFuenfJahre = true`, `medizinischeFachassistenz`, dazu Höchstgrenze, „Aufgabe ohne ein Jahr“ und die Ehegattenverminderung neben den Eltern.

## Hinweise für den Hauptagenten

* Vor dem Merge den Eintrag für § 1b in `stand.json` ergänzen (Fund 1), danach `verify/check_sources.sh` und den vollen Gate laufen lassen (`verify/check_links.sh` habe ich nicht gelaufen. Die neuen Namen in Code-Schrift sind entweder qualifiziert (`Besondere.verordnung2026_aus_2025`, `Hoehe.Betraege.aufgewertet`, `ASVG.BemessungUnfall.…`) oder werden über das eigene Modul eindeutig, `verordnung2026_aus_2025` gibt es jetzt zweimal).
* Die Funde 2 bis 6 betreffen nur Prosa, kein Code und kein Beweis muss sich ändern.
* Für `site/befunde.md` bietet sich der Befund „Die Verordnung 2026 ist aus der Verordnung 2025 richtig gerechnet“ an, nach dieser Nachrechnung für alle 27 Ziffern.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 4, 1 (`stand.json`, § 1b) | Eintrag für § 1b SchBG (`NOR40197035`, nur Abs 4 zitiert) in `stand.json` ergänzt (Integrationsschritt); `verify/check_sources.sh` danach grün. |
| Klasse 4, 2 (Befund behindertes Kind) | Kopf von `SchBG/Hoehe.lean` neu gefasst: Überschrift „Für ein erheblich behindertes Kind endet die Schulbeihilfe später“; „ungekürzt“ nur vor der Rundung und vor dem Abschneiden bei 0, mit dem Beispiel 914 statt 0 Euro; die 8 704 Euro nur mit der Schulbeihilfe allein, Eltern zusammen, in der 25-%-Stufe, mit dem Hinweis, dass der Abstand nach `jeVoll` oder mit eigenem Einkommen ein anderer ist; „Bemessungsgrundlage der Eltern“ statt „Elterneinkommen“. Befund für `site/befunde.md` entsprechend. |
| Klasse 4, 3 (`erhoehung_deckel`) | Docstring: „neun Jahre Selbsterhalt und ein Monat Pflege“, „acht Jahre Selbsterhalt und 23 Monate Pflege“; nur der Unterschied zwischen 119 und 120 ist allein hier beobachtbar, ein Deckel von 121 fiele bei `altersgrenze_hoechstens_vierzig` auf. |
| Klasse 4, 4 (Lesart ordentlicher Schüler) | Als Annahme (5) unter „Annahmen (Lesarten)“ im Kopf von `SchBG/Anspruch.lean` ergänzt. |
| Klasse 4, 5 (`frage_behindertes_kind`) | Annahmen ergänzt: Anspruch dem Grunde nach (§§ 1a, 2, 9), kein Erhöhungsgrund nach § 12 Abs 2, nicht verheiratet. Das Schuljahr 2026/27 steht schon im ersten Satz der Antwort. |
| Klasse 4, 6 (nicht ausgewiesen) | `Anspruch.fachassistenz_jede_stufe` und `Hoehe.freibetrag_ohne_lohn` als „ausgewiesen“ gekennzeichnet; die Aussage über die Bedingung `nichtselbst = 0` steht jetzt als „Folgerung (nicht Inhalt des Satzes)“. |
| Klasse 4, 7 (Rundung) | Kopf von `SchBG/Hoehe.lean`, Docstrings von `Betraege.aufgewertet` und `verordnung2026_rundet_kaufmaennisch`: „auf den nächsten Euro, nicht ab und nicht auf“; dass genau 50 Cent aufgerundet werden, zeigen die Tabellen nicht (kein Produkt endet auf genau 50 Cent), kaufmännisch bleibt Lesart. |
