Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: Lean-Aussagen der Landes-Prostitutionsgesetze (Wien, Steiermark, Kärnten, Niederösterreich)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, nur die Lean-Aussagen (Sätze, Beispiele, Definitionen, Docstrings, Fragen) von
`AustrianLawLean/WrProstG/Querschnitt.lean`, `StmkProstG/Querschnitt.lean`, `KtnProstG/Querschnitt.lean`, `NOeProstG/Querschnitt.lean`,
`LandesProstitution.lean` und `Fragen/LandesProstitution.lean`. Gesetzestexte: die RIS-Auszüge `ris-WrProstG.txt`, `ris-StmkProstG.txt`,
`ris-KtnProstG.txt`, `ris-NOeProstG.txt` im Arbeitsverzeichnis des Pakets. Kein Netz, kein RIS, kein Build; Wochentage und Rechenbeispiele
von Hand nachgerechnet (1. 3. 2027 ist ein Montag, Ostersonntag 28. 3., Ostermontag 29. 3. 2027).

## Gesamtbild

Die Module sind sorgfältig: Alle Strafsätze, Fristen, Altersgrenzen und Umkreise stimmen mit den Auszügen überein (Wien § 17 Abs 4 lit b 800/1.600,
Abs 6 lit a 3.500/7.000, Abs 6b 500, Abs 2 7.000/10.000; Stmk § 15 Abs 2 500 bis 10.000 / 1.000 bis 20.000 / 3.000 / 6.000; K-PRG § 16 Abs 1
lit a 1.800 bis 5.400 / 3.600 bis 7.200, lit b 1.800/3.600; NÖ § 6 3.600/7.200 und 3 / 6 Wochen). Alle Grenzen sind in der richtigen Richtung
gebaut (`<` gegen `≤` bei „höchstens 300 m“ und „250 m“, `2 < n` bei „mehr als zweimal“, `18 ≤` bei Eigenberechtigung). Alle Wochentage der
Datumsbeispiele stimmen, ausgenommen ein Schreibfehler in einem Docstring (Klasse 4). Der Ostermontag-Fall (Wien `aenderung_grenze`, Einlangen
1. 3., Ende 29. 3., am 30. 3. `offen`) stimmt. Keine Wertung wird auf `Bool` gepresst, keine stille Voreinstellung, kein Scheinparameter
(jeder Parameter wird gelesen). `offen` wirkt nirgends wie `nein`: die Offen-Ausgänge sind durch Sätze belegt (`abstand_unbekannt`,
`fiktion_kdlg_offen`, `fiktion_ohne_zustellung`, `aenderung_grenze`). Feststehend schlägt offen ist in `standortFrei`, `Standort.modelliertErfuellt`
und `Ort.keinVerbotModelliert` eingehalten. Keine leere Voraussetzung: `kaernten_strenger_als_noe` hat eine erfüllbare Hypothese (`m > 300`),
alle Beispiele sind erfüllbar.

Funde: keiner der Klasse 1 und 2, vier der Klasse 3, mehrere der Klasse 4.

## Tabelle der Funde

| Nr | Klasse | Stelle | Fund | Vorschlag |
|----|--------|--------|------|-----------|
| 1 | 3 | `StmkProstG/Querschnitt.lean` `erloschen` (Zeile 139, Satz `erloeschen_grenze` Zeile 152); `KtnProstG/Querschnitt.lean` `erloschen` (Zeile 189, Satz Zeile 201) | Die Unterbrechung „für mehr als sechs Monate“ wird als reiner Zeitablauf ohne Verschiebung gerechnet (`(Datum.plusMonate u 6).toTag < heute.toTag`). Das Ende 4. 7. 2027 ist ein **Sonntag**; der Satz legt für den 5. 7. (Montag) `ja` fest. Wer ein Ende an einem freien Tag verschiebt (AVG § 33 Abs 2, Art 5 EuFrÜb), käme am 5. 7. auf `offen`. Der Stmk-Docstring nennt „ohne Verschiebung“ als Lesart der Zählweise, zeigt den Unterschied aber nicht; der Kärntner Docstring sagt nur „wie in der Steiermark“ und „vom ersten Tag an“, nicht, dass nicht verschoben wird. Das widerspricht der Regel „Rückwärts-, Höchst- und Verjährungsfristen werden nicht still unverschoben gelassen … beide Enden rechnen, dazwischen `offen`“ und „kein Beispiel legt ein Ergebnis fest, das der Text offen lässt“. Gegenbeispiel: `erloschen ⟨2027,1,4⟩ (some ⟨2027,1,5⟩) (some ⟨2027,1,4⟩) ⟨2027,7,5⟩ = .ja` ist nur unter der Lesart ohne Verschiebung wahr. | Unterbrechung über `Fristende.rechtzeitigMitOderOhneVerschiebung` rechnen (Ergebnis am 5. 7. `offen`, am 6. 7. `ja`) oder die Lesart im Kärntner Docstring nennen und einen Satz mit dem Unterschied am 5. 7. ergänzen. |
| 2 | 3 | `KtnProstG/Querschnitt.lean` `meldungRechtzeitig` (Zeile 157), Satz `meldung_ein_tag_grenze` (Zeile 163) | Die Rückwärtsfrist („einen Tag vor Ausübung“) verwendet fest `Fristfunktion.rueckwaerts` mit `argKalender`, deren Werktag wie in § 903 Satz 3 ABGB den **Samstag mitzählt**. Der Satz legt deshalb Bekanntgabe am Samstag, 6. 3. 2027 auf `ja` und am Sonntag, 7. 3. auf `offen` fest. Das K-PRG ist Verwaltungsrecht; gälte der Samstag als freier Tag (AVG-Rahmen), wäre der vorangehende Werktag Freitag, 5. 3., und der 6. 3. nur `offen`. Der Rahmen der Verschiebung ist hier fest verdrahtet und im Docstring nur mit „nach § 903 ABGB“ benannt, nicht als Annahme oder Parameter (AGENTS 3.2, Fristen: Rahmen, Beginn, Richtung). | Rahmen im Docstring als Annahme ausweisen und den Samstag-Fall als `offen` führen, oder die Regel als Parameter nehmen. |
| 3 | 3 | `WrProstG/Querschnitt.lean` Zeilen 64 bis 65 und 240 bis 246 (`anzeige_zwei_tatbestaende`) | Befund und Docstring sagen „**Dieselbe** Unterlassung der Anzeige hat zwei Strafsätze“. Bewiesen sind nur zwei Konstanten (800 und 500). Die Tatbestände unterscheiden sich im Text: Abs 4 lit b bestraft, wer Prostitution **ausübt oder anbahnt**, ohne dass eine Meldung vorliegt; Abs 6b bestraft die oder den Verpflichteten, der die Anzeige **unterlässt**. Dass es dieselbe Handlung und dieselbe Person ist, ist weder modelliert noch bewiesen (Abs 7 des § 17 ist ebenfalls nicht berührt). Die Überschrift verspricht mehr als der Satz. | Überschrift auf „Zwei Strafsätze für zwei Anzeige-bezogene Tatbestände (Abs 4 lit b: 800 Euro, Abs 6b: 500 Euro)“ abschwächen; „derselbe Fall“ nur als Lesart. |
| 4 | 3 | `KtnProstG/Querschnitt.lean` Zeile 102 und 107, `NOeProstG/Querschnitt.lean` Zeile 94, `Fragen/LandesProstitution.lean` `frage_ktn_300_meter` und `frage_noe_251_meter` | Der Randfall genau 300 m bzw. 250 m wird als `nein` festgelegt („Lesart des Wortes Umkreis“). Der Wortlaut „im Umkreis von 300 m“ lässt offen, ob genau 300 m noch „im Umkreis“ liegen. Die Lesart ist im Docstring genannt und `abstand_grenze` zeigt den Unterschied, aber die Antwort der Frage Kärnten lautet unbedingt „Nein“ (Kopfwort), und der Vergleichssatz `umkreis_grenzen` baut auf dem festgelegten Randwert auf. Nach der Regel „Offene Lesarten nicht im Code entscheiden“ wäre der Randwert `offen`. | Randwert `offen` oder die Antwort der Frage in der ersten Zeile als „Nein (nach der Lesart …)“ führen; `umkreis_grenzen` entsprechend anpassen. |
| 5 | 4 | `StmkProstG/Querschnitt.lean` Zeile 175 | Docstring von `fiktion_grenze`: „Fällt das Ende auf einen Samstag (Antrag am 13. 3. 2027, Ende Sonntag 13. 6.)“. Der 13. 6. 2027 ist ein Sonntag; „Samstag“ ist falsch (Widerspruch im selben Satz). Das Ergebnis `offen` am Montag, 14. 6. stimmt. | „Samstag“ durch „Sonntag“ ersetzen. |
| 6 | 4 | `StmkProstG/Querschnitt.lean` Zeile 52 | Der Befund enthält „der Paragraph steht noch nicht im Zwischenspeicher: RIS-PENDING“. Der Text von § 9 (LST40004765) steht im RIS-Auszug des Pakets: „Die Bestellung bedarf der Bewilligung der Behörde (§ 12 Abs. 1)“; § 9 Abs 1 Satz 2 stimmt. Die Marke ist veraltet und gehört nicht in einen veröffentlichten Befund. | Marke streichen, Fundstelle `LST40004765` nennen. |
| 7 | 4 | `WrProstG/Querschnitt.lean` Zeile 79 | `Delikt.minderjaehrig` gibt es nicht (der Konstruktor heißt `Delikt.ausuebungTrotzVerbot`). Der Name in Code-Schrift ist ein Fehlverweis und fällt beim Linkbau auf. | Auf `Delikt.ausuebungTrotzVerbot` ändern. |
| 8 | 4 | `WrProstG/Querschnitt.lean` Zeilen 57 bis 59 | „Die Höchststrafe wird bei ‚Minderjährigkeit‘ und bei ‚ohne Meldung‘ verdoppelt“: Der Satz `betrieb_nicht_verdoppelt` beweist nur `ohneMeldung`; für `ausuebungTrotzVerbot` (der alle drei Verbotsgründe des § 4 Abs 1 umfasst, nicht nur die Minderjährigkeit) steht 800/1.600 nur in der Definition, ohne eigenen Satz. | Satz für `ausuebungTrotzVerbot` ergänzen und „Minderjährigkeit“ durch „Verstoß gegen § 4 Abs 1“ ersetzen. |
| 9 | 4 | `StmkProstG/Querschnitt.lean` Zeile 202 (`mindest_unter_hoechst`); `LandesProstitution.lean` Zeile 93 (`stmk_hoeher_als_ktn`) | Die Namen sagen mehr als der Satz: `mindest_unter_hoechst` („Untergrenze liegt unter der Höchststrafe“) beweist nur vier Gleichungen, keine Ungleichung; `stmk_hoeher_als_ktn` beweist `10000 = …`, `5400 = …` und `≠`, keine Ordnung (`<`). Die Folgerung ist offensichtlich, steht aber nicht im Satz; die Frage „Ist die Höchststrafe höher?“ antwortet damit aus Gleichungen. | Je eine Konjunktion `500 < 10000` bzw. `5400 < 10000` ergänzen (`decide`). |
| 10 | 4 | `NOeProstG/Querschnitt.lean` Zeile 156 (`strafe_verdoppelt`), `KtnProstG/Querschnitt.lean` Zeile 247 (`wiederholung_hoeher`) und Zeile 242 (`mindeststrafe_nur_ohne_bewilligung`), `WrProstG/Querschnitt.lean` (`betrieb_nicht_verdoppelt`, `anzeige_zwei_tatbestaende`), `LandesProstitution.lean` (`stmk_hoeher_als_ktn`, `wiederholung_uneinheitlich`) | Diese Sätze entfalten nur die Konstanten der Strafentabellen (`decide` über zwei bis vier Zahlen) und stehen als „Befund“ bzw. Schlüsselsatz in den Modultabellen; die Docstrings weisen sie nicht als Entfaltung aus (AGENTS: „Sätze, die nur eine Definition entfalten … im Docstring als ausgewiesen gekennzeichnet … nicht als Schlüsselsatz in der Modultabelle“). Zusätzlich sagt `mindeststrafe_nur_ohne_bewilligung` im Befund „alle anderen Verstöße nach lit b“, bewiesen ist es für den einen Konstruktor `sonstigerVerstoss`, der eine Auswahl ist. | Als „Entfaltung der Tabelle“ kennzeichnen, aus den Modultabellen nehmen oder durch Prüfung gegen eine zweite Darstellung (Text mit Zahlen) ersetzen; „alle“ einschränken. |
| 11 | 4 | `WrProstG/Querschnitt.lean` `betreiberAnzeigeWoche` (Zeile 130), Satz `frist_zwei_wochen_grenze` (Zeile 153) | Die Wochenfrist der Betreiber (§ 7 Abs 2 lit c, d) ist nur einseitig abgesichert: am siebten Tag `ja` (Beispiel Zeile 148), aber kein `nein` am achten Tag; der Satz prüft nur den 17. 3. (14. Tag). Mutant: 7 Tage durch 8 ersetzen; alle Sätze bleiben grün. | `betreiberAnzeigeWoche ⟨2027,3,3⟩ ⟨2027,3,11⟩ = .nein` ergänzen. |
| 12 | 4 | `WrProstG/Querschnitt.lean` `Delikt.hoechststrafe` (Zeile 214) | Mehrere Beträge bestimmen in keinem Satz ein Ergebnis: `ausuebungTrotzVerbot` (800/1.600), `ausserhalbErlaubt` (500), `freierKontakt` (500), `anzeigeUnterlassen` (3.500/7.000). `wiederholung_nie_niedriger` prüft nur `≤`. Mutanten (500 → 900, 800 → 1000) überleben. | Je ein Beispiel mit dem Betrag je Konstruktor. |
| 13 | 4 | `WrProstG/Querschnitt.lean` `Ort.verbotNachAbs2` (Zeile 267) | Die Verbotsgründe lit b (Friedhof oder Haltestelle) und lit c (Beschränkung) bestimmen allein kein Ergebnis: Jedes Beispiel mit lit b hat zugleich `wohngebiet = true`; `beschraenkung = true` kommt in keinem Beispiel vor. Mutant: den zweiten oder dritten Disjunkt weglassen; alle Sätze bleiben grün. | Beispiele `Ort.mk false true false false false false = true` und `Ort.mk false false true false false false = true` samt der Ausnahme je Verbot. |
| 14 | 4 | `KtnProstG/Querschnitt.lean` `Standort.modelliertErfuellt` (Zeile 128 ff.); `Tat.hoechststrafe` (Zeile 225) | `gemeindeVerbot` und `mobil` sind in keinem Beispiel `true` (nur `baulandWohnOderDorf`); die Höchststrafen für `sonstigerVerstoss` (1.800/3.600) werden nur mit `<` verglichen. Mutanten (`!s.mobil` weglassen, 1.800 → 1.700) überleben. | Je ein Beispiel für Gemeindeverbot und Mobilheim mit `nein`; Betrag 1.800/3.600 in einem Beispiel. |
| 15 | 4 | `NOeProstG/Querschnitt.lean` `Ort.keinVerbotModelliert` (Zeile 123) | Die Verbote Z 1 (`aufdringlich`), Z 3 (`haltestelleNah`), Z 5 (`kinderImWohnbereich`) und Z 6 (`verordnungsVerbot`) sind in keinem Beispiel `ja`/`true`; getestet sind nur Z 2 und Z 4. Das Docstring-Versprechen „Z 1 bis 6“ ist durch Beispiele nur für zwei Ziffern gedeckt (Mutant: `o.haltestelleNah` weglassen, alles grün). | Ein Beispiel je Ziffer (`nein` bei `.ja`/`true`). |
| 16 | 4 | `NOeProstG/Querschnitt.lean` Zeilen 49 bis 50; `Fragen/LandesProstitution.lean` `frage_noe_251_meter` | Der Befund verweist für „wie bei der Wiener Meldepflicht des § 17 Abs 4“ auf `strafe_verdoppelt`; der Satz betrifft nur die NÖ-Höchststrafe, die Wiener Verdopplung ist in `betrieb_nicht_verdoppelt` bewiesen. Die Frage zu 251 m nennt „die nächste Schule“, das Modell rechnet mit der nächsten Einrichtung der ganzen Liste (Bahnhöfe, Kuranstalten und andere); die Antwort „Ja, jedenfalls was den Abstand angeht“ nennt das nicht. | Verweis richtigstellen; in der Antwort „zur nächsten der genannten Einrichtungen“ ergänzen. |
| 17 | 4 | `LandesProstitution.lean` `fiktionen` (Zeile 82) | Der Docstring nennt für Kärnten die Annahme (§§ 9, 10 K-DLG erfüllt), für die Steiermark nicht: auch `fiktionVertreter … .ja` setzt die gesicherte Zustellung (§ 11a Abs 2) als gegeben voraus. Der steirische Teil gilt zudem nur für die Bestellung eines Vertreters (§ 9), nicht für die Bordellbewilligung; das steht im Docstring, nicht im Satznamen. | Annahme zur Zustellung ergänzen. |
| 18 | 4 | `Fragen/LandesProstitution.lean` `frage_vier_laender_alter`; `LandesProstitution.lean` `altersgrenze_gleich` | „Ja. Die Altersgrenze 18 steht in den vier Gesetzen“: In Kärnten steht „nicht eigenberechtigt“, nicht „18“; die Gleichsetzung mit Volljährigkeit (§ 21 Abs 2 ABGB) ist eine im Docstring genannte Lesart, die Antwort beginnt trotzdem unbedingt mit „Ja“. Die Kärntner Gegenseite ist außerdem mit umgekehrter Polarität (`eigenberechtigt 17 = false`) neben `verboten 17 … = true` gestellt. | Antwort: „Ja (Kärnten nach der Lesart …)“. |

## Beispiele und Wochentage

Gegengerechnet (alle stimmen): Wien 3. 3. (Mittwoch) +7 = 10. 3.; 6. 3. (Samstag) +7 = 13. 3. (Samstag), 15. 3. Montag; 8. 3. (Montag) +28 = 5. 4.
(Montag, kein Feiertag); 1. 3. +28 = 29. 3. (Ostermontag), 30. 3. `offen`. Steiermark 1. 3. +3 = 4. 3.; 3. 3. +3 = Samstag, 6. 3.; Rechtskraft 4. 1. 2027
(Montag), Jahresende 4. 1. 2028 (Dienstag), 4. 7. 2027 (Sonntag, vgl. Fund 1); mängelfreier Antrag 8. 3. (Montag), Ende 8. 6. (Dienstag), 8. 7. nach Verlängerung.
Kärnten 8. 3. 2027 +6 Monate = Mittwoch, 8. 9.; 10. 3. (Mittwoch), 8. 3. (Montag), 7. 3. (Sonntag), 6. 3. (Samstag). Bis auf die Fehlbenennung in Fund 5 sind alle
Wochentage in den Docstrings richtig.

## Fragen gegen die Sätze

Die elf Fragen stimmen mit ihren Sätzen überein (Argumente und Ausgänge nachgelesen, einschließlich der positionalen `Ort.mk`-Aufrufe: Reihenfolge der Felder passt
zu den Strukturen). Vorbehalte stehen in den Funden 4, 16 und 18.

## Zusammenfassung

Keine verdrehte Ungleichung und kein sachlicher Widerspruch zwischen Gesetzestext und Code. Vier Funde der Klasse 3: Unterbrechungsfrist ohne Verschiebung in
Steiermark und Kärnten (Beispiel legt ein offenes Ergebnis fest), fest verdrahteter Rahmen der Rückwärtsfrist in Kärnten, überzogener Befund „dieselbe Unterlassung“ in Wien, Randwert
300 m und 250 m als `nein`. Vierzehn Funde der Klasse 4 (ein falscher Wochentag im Docstring, veraltete Marke, falscher Name in Code-Schrift, Namen über dem Beweis, Sätze als Tabellenentfaltung,
fehlende Gegenseiten und überlebende Mutanten in Wien, Kärnten und Niederösterreich).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Erlöschen durch Unterbrechung (Steiermark, Kärnten) ohne feste Verschiebung: am Montag nach dem Sonntagsende `offen`, Satz angepasst |
| 2 | Kärntner Rückwärtsfrist: Lesart zum Samstag im Docstring ausgewiesen |
| 3 | Befund und Docstring zu WPG § 17 Abs 4 lit b und Abs 6b neu gefasst (zwei Tatbestände, nur die Höchstbeträge bewiesen) |
| 4 | offen (Randwerte 300 m und 250 m sind als Lesart ausgewiesen; Fragen nennen sie) |
| 5 bis 7, 11 | behoben (Wochentag, stehengebliebene Marke, Fehlverweis, Gegenseite der Wochenfrist) |
| 8 bis 10, übrige Klasse 4 | offen |
