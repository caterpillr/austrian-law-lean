# Review: Feiertage (Zweig feiertage, 27279403d..feiertage), 24. 12. 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Urteil: **nicht reif** (drei falsche Aussagen, eine davon in Tabelle und Frage; die Fixes sind überschaubar).

## Geprüft und nicht geprüft

- Alle 59 verlinkten RIS-Dokumente abgerufen und gelesen; dazu Volltextsuchen im Landesrecht (Karfreitag, Landesfeiertag, Patronsnamen, Tage mit dienstfrei), § 222 ZPO, Nationalfeiertagsgesetz, Art 7 NÖ Landesverfassung, § 11 Stmk. Musiklehrergesetz. Zusammen **71 RIS-Abrufe, einer über der Grenze von 70**; 3 Sekunden Pause.
- Werkzeuge: `tools/stellen.py --streng` 0 Fehler, 0 Warnungen; `tools/hinweise.py --nur-fehler` 0 Fehler; `verify/kernlogik.py` 0 harte Verstöße (2 Warnungen, die gezeigten Fälle nicht aus diesen Dateien); `verify/test_feiertage.py` 3 Tests OK; `tools/zitate.py` meldet 3 Stellen im Paketbericht (Zeilen 3, 16, 17), keine in Seite und Modulen.
- Nicht geprüft: Bau, Mutation, Gate, Seitenbau, `check_sources.sh`; OGH-Rechtsprechung nach Cresco (RIS-Grenze erreicht); §§ 2 bis 7 FeiertagsruheG; die Zellen der Landarbeit gegen die alten Landarbeitsordnungen (nur gegen das Modul `LAG/Ruhezeit`); Alevitische Feiertage im IslamG; Protestantengesetz, Orthodoxengesetz.
- Worktree unverändert.

## K1: falsches Ergebnis oder falsche Aussage

**K1.1 Zivilprozess am 24. Dezember: die Fristenhemmung des § 222 ZPO fehlt.**
Stelle: Seite (Tabelle, Spalte Zivilprozess; Punkt ‚Zivilprozess‘), `Fragen/Feiertage.lean` `frage_frist_heiligabend` (‚Im Zivilprozess endet die Frist am 24. Dezember.‘), Kopf `Vergleich.lean`.
Beleg: § 222 Abs 1 ZPO (`NOR40124564`): „Zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren gehemmt.“ Eine Berufungsfrist, deren letzter Tag der 24. 12. 2026 wäre, endet nicht an diesem Tag, sondern rund zwei Wochen später (rechnerisch 7. 1. 2027), außer in den Fällen des Abs 2. Gerade die Frist, nach der Laien fragen, wird falsch beantwortet. Dasselbe betrifft den 31. Dezember. Das Projekt rechnet die Hemmung schon (`Notfristlage` in der ZPO).
Vorschlag: In Frage und Seite ausdrücklich sagen: § 126 verschiebt am 24. Dezember nicht, aber Rechtsmittelfristen (Berufung, Revision, Rekurs) sind vom 24. 12. bis 6. 1. gehemmt, mit den Ausnahmen des Abs 2. Tabellenzelle entsprechend (‚nein, aber Hemmung‘), Frage auf eine Frist einschränken, die keine solche Notfrist ist (etwa vom Gericht gesetzte Frist), oder beide Fälle rechnen; § 222 unter ‚Nicht modelliert‘ nennen.

**K1.2 Europäisches Fristenübereinkommen: der Karfreitag wird als sicher ausgegeben.**
Stelle: Seite, Punkt ‚Privatrecht‘: ‚Für manche Fristen gilt zusätzlich das Europäische Fristenübereinkommen mit Samstag und Karfreitag.‘
Beleg: `Grundlagen/Fristende.lean` des Projekts: ‚Ob die Notifikation für den Karfreitag weiter gilt, ist offen‘ (Issue #832); ein Fristende am Karfreitag ist dort `offen`. Seite und eigenes Modell widersprechen einander.
Vorschlag: ‚… mit dem Samstag; ob der Karfreitag dort noch zählt, ist offen.‘

**K1.3 ‚Steiermark: kein eigener Tag im Dienstrecht gefunden‘ stimmt nicht.**
Stelle: Seite, ‚Öffentlicher Dienst‘, letzter Punkt; Paketbericht, Ländertabelle.
Beleg: § 11 Abs 1 Z 6 Steiermärkisches Musiklehrergesetz 2014 (`LST40027360`): „am 19. März als Festtag des Landespatrons und am Allerseelentag.“ (keine Pflicht zur Dienstverrichtung).
Vorschlag: Eigene Zeile Steiermark (Musiklehrpersonen) und Steiermark aus dem Sammelpunkt nehmen.

## K2: fehlende Voraussetzung oder wichtige Lücke

**K2.1 Der persönliche Feiertag gilt auch für Landeslehrpersonen.** Seite: ‚Für Bundesbedienstete gilt damit auch …‘. Art 1 § 1 Abs 2 FRG stellt auf „öffentlich Bedienstete, deren Dienstverhältnis bundesgesetzlich geregelt ist“ ab; das sind auch Landeslehrpersonen (LDG). In `giltFuer` sind sie zugleich ‚Bundesdienstrecht‘ (ja) und ‚Bedienstete eines Landes‘ (`none`). Vorschlag: Wortlaut des Gesetzes verwenden; `landOderGemeinde` auf landesrechtlich geregelte Dienstverhältnisse einschränken.

**K2.2 Ein Landesgesetz bestimmt den Landesfeiertag ausdrücklich, die Seite nennt es nicht.** Art 7 Abs 6 NÖ Landesverfassung (`LNO40000235`): „Landespatron ist der Heilige Leopold. Landesfeiertag ist der 15. November.“ Die Volltextsuche ‚Landesfeiertag*‘ im Landesrecht liefert nur diese Bestimmung und §§ 83, 86 NÖ Pflichtschulgesetz (also auch keine Öffnungszeitenverordnung mit diesem Wort). Vorschlag: ein Satz bei den Ländern; das beantwortet, was ein Landesfeiertag rechtlich ist.

**K2.3 Die beweglichen Feiertage werden nicht erklärt.** Das ist der Kern des Auftrags (wie definiert das Gesetz den Tag). Die Gesetze nennen nur ‚Ostermontag‘, ‚Christi Himmelfahrt‘, ‚Pfingstmontag‘, ‚Fronleichnam‘ und setzen den Osterkalender voraus; `ARG.Feiertage.osterTag` rechnet Ostern und daraus +1, +39, +50, +60 Tage. Vorschlag: kurzer Absatz mit Verweis auf diese Funktion.

**K2.4 Kein Ersatztag am Sonntag steht nur in den Fragen.** § 7 Abs 7 ARG: „Fällt ein Feiertag auf einen Sonntag, so sind die §§ 3 bis 5 anzuwenden.“ Vorschlag: ein Satz beim Arbeitsruhegesetz.

**K2.5 Dienstrecht NÖ unvollständig.** § 33 Abs 4 LBedG: „Am Karfreitag und am Allerseelentag beträgt die Dienstleistung …“ vier Stunden; die Seite nennt nur den Karfreitag (ebenso §§ 4b, 26 der Gemeindegesetze). Die Suche trifft außerdem die älteren Dienstrechte (DPL 1972 § 30a, LVBG § 14a, GBDO § 32a), die nicht gelesen und nicht erwähnt sind; ‚für Landesbedienstete‘ gilt so allgemein nur, wenn das geprüft ist (ähnlich Burgenland: LVBG 2013 § 102, LBedG § 127).

**K2.6 8. Dezember, Spalte Geschäfte beantwortet die falsche Frage.** § 13a ARG regelt die Beschäftigung, nicht das Offenhalten. Die Seite verweist für Feiertage auf § 3 ÖZG (geschlossen zu halten), und `OeZG/Offenhaltezeiten.lean` zählt den 8. 12. 2026 ausdrücklich zu den ohne Verordnung nach § 5 geschlossenen Tagen. Ein Laie liest ‚dürfen werktags beschäftigen‘ als ‚offen‘. Vorschlag: beides getrennt sagen und die Rechtsgrundlage des Offenhaltens klären (auch das Modul).

**K2.7 Spalte Privatrecht fehlt in ‚Die umstrittenen Tage‘.** § 903 ABGB und das Übereinkommen betreffen Laien am häufigsten (Verträge). Vorschlag: Karfreitag offen; Samstag je nach Grundlage (§ 903 nein, Übereinkommen ja); 24. und 31. 12. nein; 8. 12. ja; Landespatron nicht genannt.

**K2.8 Module nennen keine Geltungszeit.** § 7a ARG in dieser Fassung seit 22. 3. 2019 (eine frühere Bestimmung § 7a ist 1995 außer Kraft getreten, § 33a Abs 3); `bekanntgabe`, `folge`, `giltFuer` antworten für jedes Jahr mit heutigem Recht (Lehren 35, 74). Vorschlag: im Kopf nennen und vor dem 22. 3. 2019 keine Antwort.

## K3: Text

1. Einleitung: Karfreitag und 24. Dezember zählten ‚für die Geschäfte trotzdem besonders‘; für den Karfreitag gibt es keine Geschäftsregel (Tabelle: ‚kein Feiertag‘).
2. Israelitengesetz § 10 Abs 3: Die Seite bindet auch das Versammlungsverbot an die Störung. Der Relativsatz steht bei den „Lärm erregenden Handlungen“, „sowie öffentliche Versammlungen, Auf- und Umzüge“ sind in der Nähe untersagt; außerdem ‚vermeidbarer‘ Lärm.
3. Bundesschulen: Die Aufzählung wirkt vollständig, es fehlen Semester-, Pfingst-, Herbst- und Hauptferien (§ 2 Abs 2, 4 SchZG).
4. Landarbeit: ‚dazu je Bundesland weitere Tage‘; Salzburg, Tirol, Wien haben keinen (so auch die eigene Tabelle).
5. ‚Wahlen: Fristen verschieben sich nicht‘: belegt nur die Nationalrats-Wahlordnung; ‚Nationalratswahl‘ schreiben.
6. § 903: ‚vorbehaltlich gegenteiliger Vereinbarung‘ fehlt, und die Regel betrifft den letzten Tag für eine Erklärung oder Leistung.
7. Frage Karfreitag: ‚Nein‘ gilt nach dem ARG; für Landeslehrpersonen und Landesbedienstete Burgenlands (und die Betreuung in Salzburg) sagt die Seite selbst anderes. ‚Sagen Sie das … schriftlich‘ → ‚Geben Sie den Tag … schriftlich bekannt‘.
8. Karfreitag ohne Vorgeschichte: Bis 2019 war er für Angehörige bestimmter Kirchen Feiertag (§ 7 Abs 3 ARG aF); EuGH 22. 1. 2019, C-193/17, Cresco, hielt das für eine unmittelbare Diskriminierung (Volltext in den tragenden Teilen gelesen). Keine Aussage der Seite ist damit unvereinbar; ein Satz würde die Sonderregeln verständlich machen. § 33a Abs 28 nennt ‚Normen der kollektiven Rechtsgestaltung‘, nicht nur Kollektivverträge.
9. `folge` verlangt keine rechtzeitige Bekanntgabe (Rechtsfolge ohne eigenen Tatbestand), und die Seite sagt nicht, was bei verspäteter Bekanntgabe gilt (kein einseitiger Antritt, Urlaub dann nur nach den allgemeinen Regeln).
10. `zaehlt`: `none` bedeutet zweierlei (‚je nach Schulart‘ und ‚nicht genannt‘). Der Docstring von `fristen_2026` behauptet die Gleichheit der Spalten allgemein; bewiesen ist sie für fünf Tage des Jahres 2026 und nicht für Strafprozess, Abgaben, Wechsel.
11. ‚bekommt es zusätzlich‘ (§ 9 Abs 5): besser ‚bekommt zusätzlich das Entgelt für die Arbeit‘.

## K4: Kleines

1. Nationalfeiertagsgesetz 1967, Art I: „Der 26. Oktober ist der österreichische Nationalfeiertag.“ Einen Satz wert (es benennt den Tag, arbeitsfrei macht ihn das ARG).
2. „…“ für eigene Wörter (‚aller Feiertage‘, ‚Arbeit frei‘, ‚Kein Feiertag‘, ‚–‘ in der Seite; Seitentitel im Paketbericht Zeile 3), dort ‚…‘.
3. Der Test bindet die Spalten der umstrittenen Tage an den Quelltext von `zaehlt` und die Schultage an `landesSchultage`; nicht gebunden sind Spalte Geschäfte, Spalte Landarbeit (an `sonstigerFeiertag` bindbar), Uhrzeiten, Prozentsätze, bewegliche Tage.
4. Kleine Auslassungen: § 43 LDG ohne Berufsschullehrpersonen; § 148 Abs 2 StVG gilt für jeden Tag ohne Amtsstunden; § 210 Abs 3 BAO ohne Eingangs- und Ausgangsabgaben; § 163 Abs 8 LAG: Ersatz durch Kollektivvertrag; § 7a: Recht für das Urlaubsjahr verbraucht.

## Zu Frage 1: Seite, Satz für Satz

| Satz / Zelle | Stelle | Befund |
|---|---|---|
| keine einheitliche Liste; 13 Tage in ARG und FRG | § 7 Abs 2 ARG, Art 1 § 1 FRG | stimmt |
| Karfreitag, 24. 12. zählen auch für Geschäfte | § 3, § 6 ÖZG | K3.1 |
| Warnkasten | | stimmt |
| Karfreitag: nein, ja, ja, ja, ja, kein Feiertag | ARG, SchZG, AVG, ZPO/StPO, Art 72, ÖZG | stimmt |
| Samstag: nein, je nach Schule, ja, ja, ja, – | ebenso | stimmt |
| 24. 12.: nein, ja, ja, nein, ja, werktags bis 14 Uhr | ebenso, § 6 Abs 1 ÖZG | Zivilprozess K1.1, sonst stimmt |
| 31. 12.: nein, ja, nein, nein, nein, bis 17 Uhr | § 6 Abs 2 ÖZG | stimmt; Zivilprozess siehe K1.1 |
| 8. 12.: ja, ja, ja, ja, ja, Beschäftigung | § 13a ARG | K2.6, sonst stimmt |
| Landespatron: nein, ja, nicht genannt, nein, nein, kein Feiertag | § 2 Abs 4 SchZG u. a. | stimmt |
| Legende; § 6 Uhrzeiten (18, 20, 18, 20) | §§ 3, 6 ÖZG | stimmt |
| ARG: Tage, 24 Stunden, Entgelt, Zeitausgleich | §§ 7, 9 ARG | stimmt (K3.11) |
| FRG: dieselben Tage; Bundesbedienstete | Art 1 § 1 | K2.1 |
| Persönlicher Feiertag | § 7a | stimmt |
| Karfreitag in Kollektivverträgen unwirksam | § 33a Abs 28 | stimmt, verkürzt (K3.8) |
| Jugendliche, 8. 12. | §§ 18, 18a KJBG | stimmt |
| Mütter | § 7 MSchG | stimmt |
| Hausangestellte 6 Stunden | § 6 Abs 2 HGHAG | stimmt |
| Bäckereien | §§ 14, 14a BäckAG | stimmt |
| Heimarbeit 4 %, 4 1/3 % | § 18 Abs 3 HeimarbG | stimmt |
| Landarbeit | § 163 Abs 7, 8 LAG | K3.4 |
| Bundesschulen | § 2 Abs 4 SchZG | K3.3 |
| Bundesbedienstete | § 48 Abs 2a BDG, § 20 VBG | stimmt |
| Landeslehrpersonen | § 43 Abs 1 LDG | stimmt (K4.4) |
| Verwaltungsverfahren | § 33 Abs 2 AVG | stimmt |
| Abgaben | § 108 Abs 3, § 210 Abs 3 BAO | stimmt (K4.4) |
| Zivilprozess, Verhandlungen | §§ 126, 221 ZPO | wörtlich richtig, unvollständig (K1.1) |
| Zustellung, Exekution, Geo | § 100 ZPO, § 30 EO, § 25 Abs 3 Geo | stimmt |
| Strafprozess | § 84 Abs 1 Z 5 StPO | stimmt |
| Privatrecht | § 903 ABGB, EuFrÜb | K1.2, K3.6 |
| Wechsel und Scheck | Art 72 WechselG, Art 55 ScheckG | stimmt |
| Wahlen | § 123 NRWO | K3.5 |
| Strafende | § 148 Abs 2 StVG | stimmt (K4.4) |
| Lastwagen | § 42 Abs 1, 2 StVO | stimmt |
| ORF | § 14 Abs 3 ORF-G | stimmt |
| Konkordat, 29. Juni | Art IX | stimmt |
| Israeliten | § 10 | K3.2 |
| Islam | § 13 | stimmt |
| Was die Seite nicht zeigt | | stimmt; Fristenhemmung fehlt |

## Zu Frage 2 und 3: Länder

| Land | Schultag | Landarbeit (Modul) | Dienstrecht | Veranstaltungen |
|---|---|---|---|---|
| Burgenland | § 48: 11. 11. stimmt | 11. 11. | §§ 11, 133b stimmen (K2.5) | § 16 stimmt |
| Kärnten | § 74: 19. 3., 10. 10. stimmt | gleich | keine Treffer | § 8 stimmt |
| NÖ | § 83: 15. 11. stimmt | 15. 11. | K2.5 | § 2 stimmt |
| OÖ | § 2: 4. 5. stimmt | 29. 6. | keine Treffer | kein Karfreitag-Treffer |
| Salzburg | § 2: 24. 9. (25. 9.) stimmt | keiner | § 38a stimmt | § 23 stimmt |
| Steiermark | § 2: 19. 3. stimmt | 19. 3., 29. 6. | K1.3 | kein Karfreitag-Treffer |
| Tirol | § 110: 19. 3. stimmt | keiner | keine Treffer | kein Karfreitag-Treffer |
| Vorarlberg | § 3: 19. 3. stimmt | Kirchenpatron | § 84 stimmt | kein Karfreitag-Treffer |
| Wien | § 56: 15. 11. stimmt | keiner | keine Treffer | kein Karfreitag-Treffer |

‚Keine Treffer‘ heißt: mit Karfreitag, Patronsnamen und den Landestagen samt ‚dienstfrei‘ nichts; nach ‚24. Dezember‘ allein wurde nicht gesucht. Jagd-, Sport-, Bestattungsrecht: in den Karfreitag-Treffern nach Titeln nichts Einschlägiges.

## Zu Frage 4: Bund

Wichtig fehlt § 222 ZPO (K1.1). Das Nationalfeiertagsgesetz ist geprüft (K4.1). Sonst nichts, was für Laien den Platz wert wäre.

## Zu Frage 6: Funktionen

| Funktion | Stelle | Befund |
|---|---|---|
| `feiertage`, `istFeiertag` | Art 1 § 1 Abs 1 FRG | Tage stimmen; Geltungszeit K2.8 |
| `giltFuer` | § 7a Abs 3 ARG, § 1 Abs 2, 3 FRG | K2.1 |
| `bestimmbar` | § 7a Abs 1 Satz 1 | stimmt |
| `spaetestens` | Abs 1 Satz 2 | stimmt unter der genannten Annahme (§ 902 Abs 2 analog) |
| `bekanntgabe` | Abs 1 Satz 2 | Schriftform, Grenztage stimmen; Geltungszeit K2.8 |
| `folge` | Abs 2 | Entgelt, Anspruch, Verbrauch stimmen; K3.9 |
| `zaehlt` | wie im Kopf | außer Fristenhemmung (K1.1) stimmig; K3.10 |
| `landesSchultage`, `schulfreiLandestag` | neun Schulgesetze | stimmt; Salzburg 25. 9. als nicht modelliert genannt |
| `beispiel2026` | Beispieltage | stimmt |

## Zu Frage 7, 8, 9, 11

- ‚in jedem Jahr dieselben Tage‘: `feiertageFrg_wie_arg` gilt für jedes `j : Nat`, folgt aber aus zwei gleichlautenden Definitionen (`rfl`); es belegt die Gleichheit der Abschriften, was bei gleichlautenden Listen die Prosa trägt. Der Osterkalender gilt nur gregorianisch.
- Fragen: ‚Sie‘-Form und kurz. 24. 12. 2026 ist ein Donnerstag; 25. und 26. Feiertage, 27. Sonntag, also Montag, 28. 12. für AVG: richtig. Der Zivilprozess-Satz ist K1.1. Der 15. August 2027 (Sonntag) stimmt.
- `offen`, `none`, ‚nein‘: K3.10, K2.1. Die `@key` an `feiertage`, `istFeiertag`, `giltFuer`, `bestimmbar`, `spaetestens`, `bekanntgabe`, `folge` stehen an rechnenden Funktionen; `Vergleich.lean` hat keine. Stand-Einträge: `stellen.py` ohne Befund; Hashes nicht geprüft.
- `site/build.py` und `check_sources.sh`: Änderungen beim Lesen in Ordnung. Alle Lean-Verweise der Seite zeigen auf vorhandene Dateien.

## Erledigung

Alle Befunde am Normtext geprüft; keiner trägt nicht.

| Befund | Erledigung |
|---|---|
| K1.1 | Seite, Frage und Modul nennen die Hemmung nach § 222 Abs 1 ZPO; `rechtsmittelfrist_weihnachten` rechnet Berufung und gerichtliche Frist zum 24. und 31. Dezember über `notfristEndeTag`. Außerstreitverfahren ohne Hemmung (§ 23 AußStrG); Verwaltungsgerichte nicht untersucht. |
| K1.2 | Seite sagt, dass der Karfreitag im Europäischen Übereinkommen offen ist. |
| K1.3 | Eigene Zeile Steiermark (§ 11 Musiklehrergesetz); die übrigen Länder neu gesucht, ‚Wir haben keine … gefunden‘. |
| K2.1 | Seite und `Gruppe` mit Gesetzeswortlaut; `landesDienstrecht` nur landesrechtlich geregelte Verhältnisse außerhalb der Betriebe. |
| K2.2 | Satz zur NÖ Landesverfassung und zur Bedeutung eines Landesfeiertags. |
| K2.3 | Abschnitt ‚Wie bestimmt das Gesetz die Tage?‘ mit Tabelle 2027, durch den Test an `feiertage_2027` und die Liste gebunden. |
| K2.4 | Satz zu § 7 Abs 7 ARG im neuen Abschnitt. |
| K2.5 | NÖ um die älteren Dienstrechte, Allerseelen und Gemeinden ergänzt; Burgenland auf das Landesbedienstetengesetz 2020 eingeschränkt. |
| K2.6 | Beschäftigung (§ 13a ARG) und Offenhalten (§§ 3, 5 ÖZG) getrennt; Tabelle ‚nur mit Verordnung‘. Das Modul zum Öffnungszeitengesetz widerspricht dem Text nicht; § 13a ARG setzt aber ein Offenhalten voraus, das das Gesetz selbst nicht allgemein erlaubt (offen). |
| K2.7 | Spalte ‚Vertrag‘ (`Zweck.vertrag`, `vertrag_2026`). |
| K2.8 | Kopf nennt die Geltung ab 22. 3. 2019; `giltFuer`, `bekanntgabe`, `folge` geben davor keine Antwort (`vor_geltung_keine_antwort`). |
| K3.1 | Einleitung: Karfreitag nicht mehr bei den Geschäften. |
| K3.2 | § 10 Abs 3 Israelitengesetz richtig wiedergegeben. |
| K3.3 | Ferien ergänzt (§ 2 Abs 2, 4 SchZG). |
| K3.4 | ‚in manchen Bundesländern‘. |
| K3.5 | ‚Nationalratswahl‘. |
| K3.6 | § 903 mit Erklärung oder Leistung und Vorbehalt der Vereinbarung. |
| K3.7 | Frage zum Karfreitag nennt die Ausnahmen und ‚Geben Sie den Tag bekannt‘. |
| K3.8 | Vorgeschichte mit C-193/17 (nur als Quelle verlinkt); Betriebsvereinbarungen genannt. |
| K3.9 | `folge` führt die Bekanntgabe mit; eigene Ergebnisse `nichtWirksam` und `offen`; Seite nennt die Folge verspäteter Bekanntgabe. |
| K3.10 | `zaehlt` mit eigenem Typ `Antwort`; `jeNachSchulart`, `jeNachGrundlage`, `nichtGenannt`, `offen` sind verschieden. |
| K3.11 | ‚bekommt zusätzlich das Entgelt für die Arbeit‘. |
| K4.1 | Satz zum Nationalfeiertagsgesetz (ohne RIS-Verweis). |
| K4.2 | Eigene Wörter in ‚…‘. |
| K4.3 | Test um Vertragsspalte, bewegliche Tage, Landarbeit, Hemmung und Uhrzeiten erweitert. Prozentsätze bleiben ungebunden. |
| K4.4 | Im Kopf von `Vergleich.lean` und `Feiertage.lean`. |

**Nebenfunde:** Die Seite ist wegen der neuen Tabelle und Spalte rund ein Viertel länger. Die Zeile zum Landesfeiertag und die neuen
Seitenverweise zum RIS sind nicht alle in `stand/` (wie schon bisher bei reinen Seitenverweisen).

**Mutation** (nur Geändertes): Feiertagsmodul 33 Mutanten, 27 getötet, 5 ungültig, 1 überlebt: `argKalender .offen` gegen `.ja` in
`bekanntgabe` ist gleichwertig, weil die Karfreitagswertung rückwärts nicht wirkt. Vergleichsmodul 33 Mutanten, alle getötet (nach
Bindung der Vertragsspalte in `vertrag_2026`; davor 3 Überlebende).

