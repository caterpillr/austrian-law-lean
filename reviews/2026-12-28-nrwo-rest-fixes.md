# nrwo-rest: Erledigung des Reviews

Bericht eines KI-Agenten der Maintainer. Inoffiziell, keine Rechtsauskunft. Jeder Befund wurde am Normtext (NRWO, 10001199) geprüft; alle trugen.

| Befund | Erledigung |
|---|---|
| K1-1 Briefwahl | §§ 40 Abs 6, 60 Abs 4, 84 Abs 3, 90 Abs 1 gelesen. Frage, Antwort, Seite (neue Zeile ‚Wahltag, nach Schluss‘, Zeile ‚1 Tag danach‘: übrige Karten) und Docstring angeglichen. Beispiel: die örtliche Behörde prüft Nichtigkeitsgründe 1 bis 4 schon am Wahltag (`nrw_frage_briefwahl`). Die übrigen Seitenabschnitte, der Entscheidungsbaum und die anderen Fragenmodule sagen nichts zur Auszählzeit. |
| K1-2 Stimmzettel | `stimmzettelBedarf n` = Wahlberechtigte + 15 % (ab- und aufgerundet: 1001 gibt 1151 und 1152); `weitereReserve n` für die 5 % nach Satz 2. |
| K2-1 Entschädigung | Eigener Typ `Taetigkeit` mit `nichtOertlich` (Z 4: alle nicht örtlichen Behörden), gerechnet über die EuWO-Funktion; Modulkopf, Frage und Seite korrigiert. Beispiel: über 2 Stunden gibt 50 €, genau 2 Stunden nichts. |
| K2-2 Wiederholung | Seite: Verzeichnisse und Behörden getrennt, Bindung an den VfGH genannt. |
| K2-3 Los | `verteilung` gibt `none` bei Gleichstand am letzten Sitz (`losUmSitz` mit `losNoetig` und `Mandatsverteilung.dhondt`, keine zweite Rechnung). Beispiel: zwei gleich starke Parteien, 3 Sitze. |
| K2-4 Bundeswahlbehörde | `bundesverteilung` hat `beantragt` und gibt bei Los `none`. Lesart: Nominiert eine kleine Partei nicht, bleibt ihr Sitz bei den übrigen. Beispiel: `[8, 7, 0]` statt `[8, 6, 1]`. |
| K2-5 Nachreichen | Neue Funktion `nachreichenNachWahl` für Satz 2 (Tag 30 bis 40 nach dem Wahltag, Dauer nach § 14 Abs 1); Satz 3 bleibt in `nachreichenVorAndererWahl`. |
| K2-6 Veröffentlichung | `veroeffentlichungFaellig` mit Anwendungsbereich und Niederschriften; Frage und Seite. Beispiel: 18 Uhr ohne Niederschriften: noch nicht fällig. |
| K2-7 Anbringen | `technischesAnbringenEroeffnet`: `some true` oder `none`, nie `nein`. |
| K2-8 Ja aus notwendiger Bedingung | `mitgliedZulaessig` und `vorschlagbar`: ohne Wahlrecht `some false`, sonst `none`. Umbenannt: `unterschriftenErfordernisErfuellt`, `verlautbarungsFormGewahrt`. |
| K2-9 Wahllokal | `einrichtungBeigestellt` (§ 54 Satz 2). Satz 1 (Eignung) ist eine reine Wertung und als nicht modelliert geführt, weil eine Funktion nur die Eingabe zurückgäbe. |
| K2-10 Durchreichen | Gestrichen und als `@nicht-modelliert` mit Grund: Sprengelzahl, Gelöbnis, Anpassungspflicht (§ 19 Abs 4), Abschluss des Verzeichnisses, Schraffierung, `landesSummen` (Z 1 bis 4 jetzt bei `summen`, Z 5 nicht modelliert). |
| K3-1 § 115 Abs 2 | `wahlberechtigtWiederholung` hat den Eingang ‚Erkenntnis weicht ab‘; dann `none`. |
| K3-2 Vertrauenspersonen | Eingang ‚beteiligt sich an der Wahlwerbung‘; sonst `none`. |
| K4-1 Fristen | § 20: ‚er muss bis dahin einlangen‘. |
| K4-2 Vorsortierung | 17.00 Uhr: `some false`. |
| K4-3 Index | Vergleichsbasis auf Seite und in der Frage genannt. |

## Vorschläge zu Übersichtsseiten

* Fristen: Auskunft zur Wahlkarte bis zum 29. Tag (§ 40 Abs 1) ergänzt (Seite, Modul, Test).
* Beträge: nicht ergänzt. Die Entschädigung ist kein Jahresbetrag des Alltags, und für 2027 ist eine Anpassung nach § 20 Abs 2 nicht sicher ausgeschlossen; die Seite verlangt kundgemachte Werte.

## Geänderte Signaturen

`stimmzettelBedarf`, neu `weitereReserve`; `verteilung` und `bundesverteilung` (Ergebnis `Option`, `beantragt`), neu `losUmSitz`; `vertrauenspersonenHoechstens`; neu `nachreichenNachWahl`; `veroeffentlichungFaellig`; `technischesAnbringenEroeffnet`; `mitgliedZulaessig`, `vorschlagbar`; `entschaedigung` (eigener Typ); `wahlberechtigtWiederholung`; `einrichtungBeigestellt`; `vorsortierungZulaessig` (Ergebnis um 17.00 Uhr). Einige Satznamen erhielten den Vorsatz `nrwo_`, damit sie eindeutig sind. Die Module sind neu in diesem Paket, daher keine Zeile in CORRECTIONS.md.

## Mutation und Prüfungen

Geänderte Definitionen, -j 1. Nach ergänzten Los-Beispielen überleben nur gleichwertige Mutanten: Rundungszuschlag 98 statt 99 bei Vielfachen von 5, und in `entschaedigung` die örtliche als besondere Behörde (gleiche Sätze nach Z 1 bis 3).

OK: Module mit `--wfail`, `check_sources.sh --ohne-tests`, Zitat-, Hinweis-, Stellen- (251/251, 525/525) und Hash-Prüfung, Kernlogik, `test_ris`, `test_gesetze`, `test_rechtsprechung`, alle Übersichtstests. Kein Gate, kein Vollbau.
