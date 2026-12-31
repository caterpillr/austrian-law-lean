# Review PR #1599 (acht Pakete), Stand da4477b4f

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Funde: K1 1 · K2 3 · K3 4 · K4 6.**
**Vor dem Merge:** Befunde 1 bis 4.

## K1: falsches Rechtsergebnis

**1. Oö. Teilzeit: Das Landesbeamtengesetz fehlt, drei Antworten sind zu eng.**
`AustrianLawLean/Fragen/OoeVaeterKarenz.lean`: `frage_oo_teilzeit_ohne_karenz`, `frage_oo_teilzeit_sechzehn_stunden`, `frage_oo_teilzeit_beide_im_landesdienst`; Kopf von `OoeVaeKG/Teilzeit.lean`.
§ 67 Abs 2 Oö. LBG 1993 (`LOO40024124`, seit 1. 8. 2022): „Der Beamtin oder dem Beamten ist auf ihren oder seinen Antrag zur Pflege oder Betreuung 1. eines eigenen Kindes oder […] eine Teilzeitbeschäftigung bis längstens zur Vollendung des achten Lebensjahres oder einem späteren Schuleintritt des Kindes zu gewähren.“
Ein Mindestausmaß und eine Zusammenrechnung mit der Mutter habe ich in §§ 67 bis 70 nicht gefunden. Abgelehnt wird nach Abs 4 nur aus wichtigen dienstlichen Gründen. Abs 6 gibt bei nicht voller Stattgabe eine Woche Zeit, stattdessen Karenz (längstens bis zum zweiten Geburtstag) anzumelden.
Die Antworten „Bis wann geht das? Bis zum 28. Februar 2031“ und „16 Stunden: Nein“ sagen einem Vater also, es gehe nicht, obwohl das Dienstrecht einen eigenen Weg bis zum achten Geburtstag gibt.
Vorschlag: In den drei Antworten auf „nach dem Väter-Karenzgesetz“ einschränken und einen Satz ergänzen: „Daneben haben Sie nach § 67 Abs 2 Oö. LBG Anspruch auf Teilzeit bis zum achten Geburtstag oder späteren Schuleintritt, außer wichtige dienstliche Gründe stehen entgegen.“ Im Modulkopf nennen; besser §§ 67 ff als eigenes Folgepaket.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**2. Zwei VwGH-Entscheidungen beim falschen Gesetz (besteht schon auf main; Hinweis im PR-Text trifft zu).**
`KrntSpAG/Spielautomaten.lean:57-59` und `KrntSpAG/Spielerschutz.lean:43-44` sagen, Ra 2022/06/0032 und Ro 2018/06/0020 beträfen § 25 Abs 4 und die Beschlagnahme.
Beide einzeln abgerufen (RIS, je alle Rechtssätze mit Normangaben): Ra 2022/06/0032 (30. 4. 2025, L01 bis L05) betrifft das Kärntner Gemeindeplanungsgesetz 1995 (§ 25 Abs 4, § 26 Abs 2) und Baurecht. Ro 2018/06/0020 (31. 5. 2022, J01 bis J06) betrifft § 25 Abs 4 desselben Gesetzes, einen Bebauungsplan von Ossiach und die Bauordnung. Mit dem K-SGAG hat keine zu tun.
Vorschlag: Die Sätze in beiden Köpfen streichen (in diesem PR, weil die neuen Module daneben das Gegenteil sagen), Zeile in `CORRECTIONS.md`.

**3. Stmk. Einspruch: „allein darf das nur …“ ist falsch.**
`Fragen/VolksrechteSteiermarkLand.lean`, `frage_stmk_land_einspruch`.
§ 107 Abs 2: neben 200 Stimmberechtigten und dem Zustellungsbevollmächtigten (lit b) „auch vom Landtag“ (lit c), „auch von diesem Drittel“ (lit d), „auch von der zustellungsbevollmächtigten Gemeinde“ (lit e). `einspruchBefragungLegitimiert` rechnet das richtig.
Vorschlag: „Nein. Wahlberechtigte brauchen mindestens 200. Ohne diese Zahl können nur bestimmte Antragsteller Einspruch erheben, etwa die oder der Zustellungsbevollmächtigte.“

**4. Tirol, Polizistin: festes „Nein“ aus einer selbst gewählten Lesart.**
`Fragen/KatastrophenplaeneTirol.lean`, `frage_tir_polizei`.
§ 4 Abs 4: „Angehörige der Bundespolizei oder Personen, die bereits einer behördlichen Einsatzleitung angehören, dürfen nicht zu Mitgliedern einer weiteren behördlichen Einsatzleitung bestellt werden.“ Ob „weiteren“ auch die erste Bestellung von Polizisten ausschließt, ist nach dem Wortlaut nicht zwingend. Die Antwort sagt selbst „Nach der Lesart des Modells“.
Vorschlag: Antwort „Das ist nicht eindeutig …“ oder die Frage streichen (Nutzen gering). Gegebenenfalls `bestellbar` dort offen lassen.

## K3: fehlende Prüfung oder Voraussetzung

**5. `frage_oo_pflegekind_fuenf`:** § 5 verlangt Übernahme „in unentgeltliche Pflege“ (Abs 5; Abs 1 Z 2). Die Frage nennt „unentgeltlich“ nicht. Ergänzen.

**6. Meldepflicht fehlt:** § 24 Abs 1 Tir. KKMG trifft jede Person („Wer die Gefahr oder den Eintritt einer Katastrophe … wahrnimmt, hat unverzüglich … zu verständigen“, Strafe bis 720 Euro nach § 28 Abs 1 lit m). Keine Zeile auf der Meldepflichten-Seite.

**7. Fristenzeile Lawinenkommission** (`site/beitraege/fristen/TirKKMG.md`): ohne die Ausnahme des § 26 Abs 2 (Dienstverhältnis zur Gemeinde oder zu deren Unternehmen) und ohne dass Verdienstersatz nur bei Schulungen nach § 15 zusteht. PAKET.md verlangt Zeilen „samt Ausnahmen“.

**8. Stillschweigende Eingaben:** `frage_stmk_land_muendlich` setzt eine Beschwerde im selbständigen Wirkungsbereich des Landes voraus (§ 114); `frage_kaernten_enthaltung` einen gewöhnlichen Antrag (nicht § 68a Abs 2 bis 4).

## K4: Text

9. Fragen sprechen über das Modell: `BgldGemeindebezuege` („nach dem Modell nicht entschieden“), `KatastrophenplaeneTirol` („Nach der Lesart des Modells“), `LandessanitaetsratSteiermark` („nach der Zählweise des Modells“, „Das Beispieldatum ist frei gewählt“; die zweite Teilfrage zum 1. Oktober wird nicht direkt beantwortet).
10. `frage_lvb_verspaetet`: „am 5. Mai 2026 …, also einen Tag zu spät“. Die zwei Monate enden am Samstag, 2. Mai; ob Montag noch zählt, ist laut der Frage davor offen. „einen Tag“ streichen.
11. `site/beitraege/fristen/StmkVolksrechteG.md`, Einspruchszeile: nennt die Volksabstimmung, verlinkt aber nur § 34. § 79 ergänzen.
12. `site/beitraege/fristen/OoeVaeKG.md`, Teilzeit „im Anschluss“: Spalte sagt „rückwärts vom Ende der Karenz der Mutter“, gilt auch für deren Teilzeit.
13. Tirol: Befund nennt ein „Tiroler Katastrophenschutzgesetz“ (richtig: Krisen- und Katastrophenmanagementgesetz 2025). `frage_tir_vorrat_strafe` sagt „sollen“, § 24 Abs 4 sagt „haben … dafür zu sorgen“. `frage_tir_grossschaden` zitiert „§ 2 Abs 3“ doppelt.
14. Landtagsfragen mit erfundenen Größen: „Zehn Mitglieder sind im Landtag“ (Kärnten, tatsächlich 36), „Landtag mit sechs Mitgliedern“, „hätte 36“ (Steiermark, nach meinem Kenntnisstand 48; nicht abgerufen). Echte Zahlen nehmen oder „ein Gremium mit …“.

## Fragen: Zahl und Nutzen

Im Alltag nützlich: Oö. Karenz/Teilzeit (nach Befund 1), Kärnten Salon (17 Jahre, Verlust und Frist, falsche Angaben), Tirol Vorrat und Sperre, Stmk. Unterschriftenzahlen und Petition. Kürzen: Landtage (acht sehr ähnliche, höchstens zwei behalten), Vorarlberg Kontrolle (drei von vier sind Behördenfristen), Kärnten Kapital und Höchstdauer, Tirol Flughafen, Polizistin.
`frage_verlust_noch_rechtzeitig` sollte zum „Ja“ dazusagen: „Ersatz gibt es aber nur, wenn durch die Pflichtverletzung Ihr Existenzminimum beeinträchtigt wurde“ (§ 14 Abs 13).

## Übersichtsseiten: fehlende Zeilen

1. Tirol, Katastrophengefahr melden (§ 24 Abs 1 Tir. KKMG), Meldepflichten.
2. Oö., nach abgelehnter Teilzeit zwei Wochen für die Karenz (§ 9 Abs 6 Oö. VKG), Fristen.
3. Oö., Adoptiv- und Pflegevater: Teilzeit im Anschluss drei bzw. zwei Monate vorher melden (§ 10 Abs 3 Oö. VKG), Fristen.
4. Oö. Beamte, Teilzeit fürs Kind bis zum achten Geburtstag (§ 67 Abs 2 Oö. LBG), Altersgrenzen.
5. Oö., Karenz bei Annahme eines Kindes bis zum siebenten Geburtstag (§ 5 Abs 5 Oö. VKG), Altersgrenzen.

Außerdem schon auf main: Die Oö.-Karenzzeilen nennen den „Landes- oder Gemeindedienst“, § 1 Oö. VKG nennt nur Dienstverhältnisse zum Land (ob Gemeinderecht darauf verweist, nicht geprüft).

## Wortvergleich (eigene Stichprobe)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `anspruchBisMonat`, `ausmassZulaessig`, `zusammenDeckt` | § 9 Abs 1 bis 4, 7 Oö. VKG | stimmt für das VKG; Befund 1 |
| `meldungImAnschluss`, `nachAblehnung`, `ablehnungNichtAusgeschlossen` | § 9 Abs 6, 8 | stimmt |
| `adoptivTeilzeitMonate` | § 10 Abs 1 | stimmt; Deckel 24 lässt für die Sechs-Monats-Stufen mehr zu als § 5 (im Docstring genannt) |
| `karenzStufe`, `verhinderungsAnspruch`, `beschaeftigungNichtUeberAliquot` | §§ 5, 6, 8a | stimmt |
| `Besucher.*`, `klageRechtzeitig`, `sperreOderEinschraenkung` | § 14 K-SGAG | stimmt |
| `rahmen`, `krnt` Geldwäsche, Verjährung | §§ 34, 34a, 34c K-SGAG | Beträge und Fristen stimmen |
| `Bewerber.nichtEntgegen`, `dauerZulaessig`, `Verstoss.massnahme` | § 9 Abs 2, 5, 7 K-SGAG | laut Zitaten im Kopf stimmig; § 9 nicht eigens abgerufen |
| `befragungVerlangtLand`, `einspruchBefragung`, `unterstuetzungRechtzeitig` | §§ 82, 89, 107 Stmk. VolksrechteG | stimmt |
| `eingabeLandErfuellt`, `eingangsmitteilungLand`, `beschwerdeWeiterleitung` | §§ 110, 111, 115 | stimmt |
| `tatbestand`, `kommissionAnspruch`, `antragJahrRechtzeitig` | §§ 24, 26, 28 Tir. KKMG | stimmt; „Vorratspflicht der Haushalte nicht strafbewehrt“ hält (§ 28 Abs 1 lit m nennt § 24 Abs 1 bis 3, lit n Abs 5) |
| `internerPlanRechtzeitig`, `verordnungGilt`, Großschadensereignis | §§ 13, 20, 2 | stimmt |
| `monatsBezug`, `bezuegeRuhen`, `zuschlag`, `fortzahlung*`, Obergrenzen | §§ 3, 9, 12 bis 21, 24, 25b, 25c Bgld. GBezG | stimmt |
| `beitragssatz`, `anrechnungssatz` | §§ 26, 27 | stimmt (Jahrgang 1970: 11,08 %) |
| `rechtstraegerBericht`, `veroeffentlichungMindestens`, `empfehlungsfrist` | §§ 5, 5a Vlbg. LRH-G, § 3 LVB-G | stimmt |
| `beschlussfaehig`, Beschluss, Umlauf | §§ 3, 7 Stmk. LSRG | stimmt; Widerspruch zur Geschäftsordnung ist im Kopf offengelegt |
| Landtage `gueltig`, `ausschuss*`, `untersuchungsEinsetzbar` | § 68a K-LTGO, §§ 31, 34, 58 GeoLT Stmk., § 37 Sbg. | stimmt; B-VG Art 99 Abs 2 ändert an den geprüften Ergebnissen nichts |

## Stichprobe behobener Funde

Alle im Code: K-SGAG 1.1 (Klagefrist rückt), 2.1 (Spielsperre), 2.2 (Entzug ohne frühere Stufen offen), 2.4 (Besuchsdatum); Oö. 4 (Lesart B ab verschobenem Ende), 5 (umbenannt), 6 (zwei neue Eingaben). In `stand/` nichts Erkennbares verloren. VwGH Ro 2014/02/0026 (alle fünf Rechtssätze angelesen) passt zum Zitat.

## Werkzeuge

* `vorpruefung.py`: 8 Hinweise (Übersichtsseiten, Frühjahr 2020), siehe oben.
* `stellen.py --streng` und gesamt: nur Fehler „kein Text im Zwischenspeicher“ (105 bzw. 103), 0 Warnungen bei den PR-Modulen. „0 Fehler“ ist damit hier **nicht bestätigt**.
* `hinweise.py`: 0 Fehler, 1 Namenshinweis (`krnt_entzug_nur_wenn_andere_nicht_reichen`).
* `zitate.py --offline`: 2 Gesetzestitel nicht im RIS-Text (Vorarlberg), unschädlich; 62 Dokumente ohne Text, **nicht geprüft**.
* `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

Lean, Mutation, Gate. Gründe je `@nicht-modelliert` nur überflogen. Verordnungen zum K-SGAG und zum Tir. KKMG, GSpG neben dem K-SGAG, Anpassung des Ausgangsbetrags 2026/2027 im Burgenland, die Landesverfassungen selbst, Oö. Gemeinderecht. Künftige Fassungen nur sparsam: Tir. KKMG §§ 25 und 32 ab 1. 1. 2027 sind bekannt und benannt. §§ 84 bis 88 und 90 bis 98 Stmk. VolksrechteG, § 9 K-SGAG und §§ 2, 5, 6 Stmk. LSRG nicht am Volltext verglichen. Eigene Rechtsprechungssuche zu den neuen Modulen nicht wiederholt.
