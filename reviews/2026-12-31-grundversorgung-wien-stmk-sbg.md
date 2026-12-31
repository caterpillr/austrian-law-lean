# Review: Grundversorgung Wien, Steiermark, Salzburg (2026-12-31)
## Vorgehen
Gelesen: die drei Gesetzestexte, die Vorfassung von Salzburg § 4, Stellen der Rechtsprechung und des RIS-Zwischenspeichers, dann die vier Lean-Dateien (nur lesend, ohne Build).
Phase 1 (eigene Antworten zu den Szenarien) wurde vor dem Lesen der Lean-Dateien geschrieben.
## Befunde
1. **Klasse 1**, `WrGrvG/Gesetz.lean`, `asylSchutzZ5`, `asylrechtBeginn`. § 1 Abs 3 Z 5: „Fremde, denen ab 1. Mai 2004 nach den Bestimmungen des Asylgesetzes 1997 Asyl in Österreich gewährt wird“. Das Modell gibt bei früherer Gewährung `offen`, obwohl der Text sie nicht erfasst und die vier Monate längst um sind.
   Beispiel: Gewährung 30. 4. 2004, Stichtag 31. 12. 2026 ergibt `offen` statt `nein`. Auch „nicht nach dem AsylG 1997 gewährt“ (Doc-Kommentar) ist nicht belegt: Das Gesetz von 1997 ist älter als der 1. 5. 2004.
2. **Klasse 1**, `WrGrvG/Gesetz.lean`, `Gruppe.negativAbgeschlossen`. § 1 Abs 3 Z 2: „Fremde ohne Aufenthaltsrecht, die …“. Die Voraussetzung fehlt als Eingabe und im Doc-Kommentar (bei Z 4 steckt sie nur im Namen).
   Beispiel: negativer Abschluss, nicht abschiebbar, aber Aufenthaltsrecht aus anderem Grund: Modell `ja`, Z 2 `nein`.
3. **Klasse 1**, `StmkGrvGDVO/Verordnung.lean`, `befugt`, `.familienangehoeriger`. § 3 Abs 3 Z 5: „Wurde gegen einen Familienangehörigen eine Wegweisung ausgesprochen, so darf dieser die organisierte Unterkunft nicht mehr betreten“; ebenso nicht bei nur vorgeschobenem Besuch, Angehörigkeit vorher glaubhaft zu machen.
   Beispiel: weggewiesener Angehöriger, vorgesehener Eingang: Modell `ja`.
4. **Klasse 1**, `SbgFluechtUnterkG/Gesetz.lean`, `raumordnungZulaessig`, `bestandBaubewilligungFrei`, `containerBefreit` (über `und (gilt t)`). Außerhalb der Geltung sagt das Gesetz nichts; dann gilt das allgemeine, nicht gelesene Recht. §§ 2 und 3 gelten nur „für den Zeitraum der Geltung“.
   Beispiel: `raumordnungZulaessig ⟨2030,1,1⟩ .bauland = nein`, als wäre die Nutzung im Bauland dann unzulässig. Richtig: `offen` bzw. „Maßgabe nicht anwendbar“.
5. **Klasse 1**, `containerBefreit`, `containerZeitraumOk`. § 3 Abs 2: „Für die zeitweilige, zwei Jahre nicht übersteigende Aufstellung“. Befreit ist eine Aufstellung von höchstens zwei Jahren; das Modell kennt die vorgesehene oder tatsächliche Dauer nicht und prüft nur den Stichtag.
   Beispiel: auf fünf Jahre angelegter Container, aufgestellt 15. 3. 2026, Stichtag 2027: Modell `ja`. (Auch ein Stichtag vor der Aufstellung gibt `ja`.)
6. **Klasse 2**, `unterbringungPasst`, Zweig `besonders = ja` (und `offen`). § 1a Abs 2 Satz 2: „in anderen, für ihre jeweiligen Bedürfnisse geeigneten Einrichtungen“. Eine geeignete sozialpädagogische Einrichtung ist eine andere als die in Satz 1 genannten; das Modell gibt für `.pflegeOderSozialpaed` `nein`.
   Beispiel: 16 Jahre, akute Sucht, sozialpädagogische Facheinrichtung.
7. **Klasse 2**, `raumordnungZulaessig`, `Kategorie.gruenlandBestand`. § 2 Z 3: „im Grünland bestehenden Bauten sowie widmungswidrigen Bestandsbauten mit Aufenthaltsräumen“. Die widmungswidrigen Bestandsbauten fehlen; „Aufenthaltsräume“ ist keine Eingabe; die Z 3 sagt „keine Bewilligung nach § 46 erforderlich“, nicht allgemein „zulässig“.
8. **Klasse 2**, `Leistung`/`betrag`. § 1 Z 7 lit ca „Zusatzpaket Sonderbetreuung | 18,00 €“ fehlt. Die Begründung (Einheit unklar) trägt nicht: ca steht unter Z 7 „pro Person und Tag“.
9. **Klasse 2**, `unterbringungPasst`. § 1a gilt für „Unbegleitete minderjährige Fremde“; beides ist weder Eingabe noch genannte Annahme.
   Beispiel: 30-Jähriger (`unter14 = false`, `nein`, `.wohnheim`) ergibt `ja`, `.pflegeOderSozialpaed` `nein`.
10. **Klasse 2**, `asylSchutzZ5`, Frage 27. Februar. § 1 Abs 3 Z 5 verlangt Gewährung „nach den Bestimmungen des Asylgesetzes 1997“, § 6 die Fassung vom 1. 5. 2004. Ob eine Gewährung von 2026 (nach späterem Asylrecht) darunter fällt, ist eine Lesart, die das Modul nicht nennt; die Antwort ist ohne Vorbehalt „Ja“.
11. **Klasse 3**, `einschraenkungWirksam`. Doc-Kommentar: „nur wirksam, wenn sie bescheidmäßig ergeht“, das Modell gibt ohne Bescheid aber `offen`. Zitiert ist „§ 3 Abs 4 (Einschränkung)“; Abs 4 ist die Notversorgung („darf … nicht gefährdet werden“), die nicht geprüft wird. „fortgesetzt und nachhaltig“ und § 38a SPG stecken unbenannt in `grund`.
12. **Klasse 3**, `frage_wien_asyl_27_februar`: „Erhalten Sie … Grundversorgung? Ja.“ Der Satz zeigt nur die Gruppe Z 5. Hilfsbedürftigkeit (§ 1 Abs 2), Ortsbezug und Anhaltung sind offen, und nach § 2 Abs 1 „können“ Leistungen gewährt werden.
13. **Klasse 3**, `frage_sbg_ende`: „Es ist sieben Jahre nach dem 1. März 2022 außer Kraft getreten“. Am 31. 12. 2026 gilt es noch; richtig ist „tritt außer Kraft“. (Das RIS führt in den Metadaten von § 4 als Außerkrafttretensdatum den 28. 2. 2029; das Modul erwähnt das nicht.)
14. **Klasse 3**, beide Container-Fragen: „braucht die Baubewilligung“, „muss weg oder bewilligt werden“. § 3 Abs 2 sagt nur, wann keine nötig ist; die Rechtsfolge sonst steht im nicht gelesenen Baupolizeigesetz.
15. **Klasse 3**, Steiermark-Fragen. Taschengeld: „40 Euro …, seit dem 1. November 2022“, doch 40,00 € stehen schon in der Fassung ab 1. 3. 2022 (LST40029915). Miete: § 1 begrenzt die ausbezahlten „Kostenhöchstsätze“, nicht die Miete selbst. Pflegeperson ab 14: die Annahme „keine besonderen Bedürfnisse“ (Abs 2 Satz 2) fehlt in Frage und Antwort.
16. **Klasse 4**: Frage 28. Februar spricht vom „vierten Monatsletzten“ (gemeint: letzter Tag des vierten Monats der Frist). Doc von `asylSchutzZ5`: der Endtag „gehört nicht mehr dazu, doch … offen“ widerspricht sich. Frage Niederösterreich: „in Wien wohnen“ statt „Aufenthalt“.
## Kontrollen ohne Befund
- Alle 18 modellierten Beträge aus Stmk § 1 stimmen in Cent; Stichtage 1. 3. 2022 und 1. 11. 2022 nach § 6 Abs 3, 1. 7. 2026 nach § 6 Abs 4.
- Die wörtlichen Zitate der drei Modulköpfe stimmen mit den Texten (samt Vorfassung Salzburg § 4) überein; der Rechtssatz Ra 2024/17/0141 stimmt wörtlich samt ECLI.
- Klemmregel: 31. 10. 2026 plus 4 Monate = 28. 2. 2027; 29. 2. 2024 plus 2 Jahre = 28. 2. 2026; 1. 3. 2022 plus 7 Jahre = 1. 3. 2029.
- § 2 Abs 1 Wien (`ortsbezug`), § 1 Abs 4 (`ruhtWegAnhaltung`), § 1a Abs 1 (Grenze 14), Eingangsregel und Organe in § 3 Abs 2.

## Erledigung
| Fund | Was geschah |
|---|---|
| 1 | `asylSchutzZ5`: Vor dem 1. 5. 2004 `nein` (Untergrenze im Text), nach den vier Monaten `nein` für alle Gewährungen; Doc korrigiert |
| 2 | `Gruppe.negativAbgeschlossen` hat die Tatsache „ohne Aufenthaltsrecht“ als Eingabe |
| 3 | `befugt`: `familienangehoeriger glaubhaft wegweisung`; Wegweisung oder fehlende Glaubhaftmachung `nein`, Vorschieben bleibt `offen` |
| 4 | `innerhalb t`: außerhalb der Geltung `offen`, nie `nein` |
| 5 | `containerBefreit t aufstellung geplantesEnde`: prüft die geplante Dauer; vor Aufstellung `offen` |
| 6 | `unterbringungPasst`: bei `besonders = ja` ist Pflege/Sozialpädagogik `offen`, andere Einrichtung `ja` |
| 7 | `gruenlandBestand aufenthaltsraeume`: Ergebnis `ja` heißt „keine § 46-Bewilligung“, nicht „zulässig“ |
| 8 | `zusatzpaketSonderbetreuung` aufgenommen, Einheit als Lesart (pro Person und Tag) benannt |
| 9 | `unterbringungPasst` hat `unbegleitet` als Eingabe; sonst `offen` |
| 10 | `asylberechtigt … nachAsylG1997 : Wertung`; die Frage nennt die Annahme, sonst `offen` |
| 11 | Doc `einschraenkungWirksam`: Zitat auf Abs 3 korrigiert, Analogie benannt |
| 12 | Fragen Wien: Annahme und Vorbehalt in der Antwort |
| 13 | Sbg-Frage: „tritt … außer Kraft“ statt „ist … getreten“; Metadaten-Datum 28. 2. 2029 nicht im Zwischenspeicher gefunden, daher nicht übernommen |
| 14 | Container-Fragen: Rechtsfolge außerhalb der Befreiung als „nicht gelesen“ benannt |
| 15 | Taschengeld: Modell gibt den Betrag ab 1. 11. 2022 aus (Vorfassung 2022 nicht geprüft); Miete als Höchstsatz für Geldleistungen formuliert |
| 16 | Klasse-4-Wortlaut bereinigt; „vierten Monatsletzten“ entfernt; NÖ-Frage nennt „Aufenthalt in Wien“ |
