# Review: Bundesheer, Disziplin, Geldleistungen, Verjährung (HDG §§ 3, 47, 48; MBFG §§ 6, 13a)

Geprüft gegen die lokalen RIS-Texte; keine Abfrage im RIS oder Web. Pfade ohne Präfix liegen unter `AustrianLawLean/`. Keine Rechtsauskunft.

| Nr | Datei:Zeile | Klasse | Befund | Beleg | Vorschlag |
|---|---|---|---|---|---|
| 1 | HDG/Strafrahmen.lean:81–87, 42–43; Fragen/Heer1.lean:26–38 | 1 | Die Höchstmaße gelten als ausnahmslos („nein“ bei 15 Tagen und 150,01 Euro, Kopf: „sicher“), obwohl im Einsatz 21 Tage und 20 vH zulässig sind. | § 80 Abs 2 Z 1: „der Geldbuße 20 vH … des Ausgangsverbotes 21 Tage“ (§ 79 Abs 1: während eines Einsatzes begangen). | Eingabe `imEinsatz` (Grenzen 14/21 Tage, 15/20 vH) oder „außerhalb eines Einsatzes“ als Eingabe mit `offen`; Frage, Kopf und Beispiele anpassen. |
| 2 | HDG/Strafrahmen.lean:5–18, 75–95; Fragen/Heer1.lean:26, 32 | 1 | Die §§ 47, 48 werden auf jeden „Soldaten“ angewandt, sie gelten aber nur im Grundwehrdienst und Aufschubpräsenzdienst (sonst gibt es kein Ausgangsverbot, und § 52 bestimmt die Bemessungsgrundlage). | Überschrift vor § 46: „Soldaten, die den Grundwehrdienst leisten“; § 51 nennt kein Ausgangsverbot; § 83 Abs 1 (Ausbildungsdienst). | Personengruppe in Docstrings, Kopf und Fragen nennen und als Eingabe führen; §§ 52, 83 unter „Nicht modelliert“. |
| 3 | HDG/Strafrahmen.lean:94 (gegen 44–45, 90) | 1 | `teilweiserEntzug .nein` gibt `nein`, obwohl Kopf und Docstring „offen“ zusagen und der Text nur anordnet, wann bloß teilweise zu entziehen ist (Umkehrschluss). | § 48 Abs 1: „im vollen oder teilweisen Entzug“; Abs 2: „Überwiegen mildernde Umstände, so ist der Ausgang nur teilweise zu entziehen.“ | `.nein => .offen` (bei Stunden außerhalb 1–6 siehe Nr 8) und Beispiel dazu. |
| 4 | HDG/Verjaehrung.lean:109–117 | 1 | Eine Bestrafung vor der Einleitung gibt `ja`, z. B. `bestrafungZulaessig` mit Einleitung 1. 3. 2021 und Bestrafung 1. 1. 2021. | § 3 Abs 1: „nur bestraft werden, wenn gegen ihn ein Disziplinarverfahren eingeleitet wurde“; Abs 2: „nach Einleitung“. | `Datum.le einleitung bestrafung` verlangen (sonst `nein`) und Grenzfälle am selben Tag und am Vortag. |
| 5 | MBFG/Geldleistungen.lean:75–77, 42–43 | 1 | `zuschussAnspruch` ignoriert Berufsförderung und Dienstverhältnis und gibt `ja`, auch wenn der Anspruch nach Abs 5 erloschen ist. | § 6 Abs 2: „neben der Beihilfe gemäß Abs. 1“; Abs 5: „erlischt der Anspruch gemäß Abs. 1 und 2“. | `beihilfeAnspruch …` mit `und` in den Zuschussanspruch aufnehmen. |
| 6 | HDG/Verjaehrung.lean:52–65 | 2 | Nicht genannt sind die Einsatz-Regeln (keine Einleitung während eines Einsatzes, zusätzliche Hemmung) und die neue Halbjahresfrist bei Wiederaufnahme. | § 82 Abs 1: „während eines Einsatzes nicht zulässig … gehemmt“; § 36 Abs 6: „mit Kenntnis … vom Wiederaufnahmegrund“. | Unter „Nicht modelliert“ ergänzen; `ja` als „Fristen allein“ bezeichnen oder Einsatz als Eingabe führen. |
| 7 | HDG/Verjaehrung.lean:119–135 | 2 | Grenztage fehlen: Z 2 Tag danach, Abs 2 letzter Tag und Tag danach, 29. Februar, Monatsende bei sechs Monaten. | § 3 Abs 1 Z 2: „innerhalb von drei Jahren“; Abs 2 ebenso. | Ergänzen: Ende 1. 8. 2019/Einleitung 2. 8. 2022; Einleitung 1. 3. 2021/Bestrafung 1. und 2. 3. 2024; 29. 2. 2020→28. 2. 2023; Kenntnis 31. 8. 2020→28. 2. 2021. |
| 8 | HDG/Strafrahmen.lean:93–95 | 2 | Bei offener Milderung bleiben 0 oder 7 Stunden `offen`, obwohl sie jedenfalls kein teilweiser Entzug sind; die Grenze von sechs Stunden steht zudem nur im Satz zur Unterkunft, nicht bei außerhalb Wohnenden. | § 48 Abs 2: „höchstens jedoch sechs Stunden“ (Satz 2); Satz 3 nennt keine Höchstzahl. | Stundenzahl zuerst prüfen; Wohnen außerhalb als Eingabe (dort über 6 `offen`) oder als Lesart ausweisen. |
| 9 | HDG/Strafrahmen.lean:47–58 | 2 | § 48 Abs 2 Sätze 5–7 (gleiches tägliches Ausmaß, mindestens eine Stunde Ausgang, Vollstreckungsfiktion) sind weder modelliert noch als fehlend genannt. | § 48 Abs 2: „mindestens einer Stunde pro Tag zu verbleiben“. | Unter „Nicht modelliert“ aufnehmen. |
| 10 | MBFG/Geldleistungen.lean:79–82; Fragen/Heer1.lean:40–42 | 2 | Anspruch und Frage übergehen Einstellung bei Verhinderung, Anspruchsverlust nach § 3 Abs 3 und die Erhöhung nach Abs 4 („1.500 Euro im Monat“ stimmt dann nicht); „im Nachhinein“ fehlt in der Antwort. | § 8 Abs 2: „ist die Geldleistung gemäß § 6 einzustellen“; § 6 Abs 4: „erhöhen sich“; Abs 1: „monatlich im Nachhinein“. | Unter „Nicht modelliert“ § 3 Abs 3 nennen; Antwort um „ohne Erhöhung nach Abs 4, voller Monat, im Nachhinein“ ergänzen. |
| 11 | MBFG/Verjaehrung.lean:69–76, 93–94 | 2 | Geltendmachung vor Entstehen und Rückforderung vor Entrichtung geben `ja`; bei Abs 2 fehlen Grenzfall danach und Geltungsbeginn. | § 13a Abs 1: „nachdem … entstanden ist“; Abs 2: „ab ihrer Entrichtung“. | Frühere Daten auf `offen`; Beispiele 2. 2. 2020 und Entrichtung 29. 6. 2015. |
| 12 | MBFG/Verjaehrung.lean:33–36, 55, 98–99 | 3 | Der Befund widerspricht sich („zuerst eintritt“, Frist „ab dem späteren Ereignis“), und der Satz mit nur einem Datum beweist nichts über zwei Ereignisse. | § 13a Abs 1: „erbracht worden oder … entstanden ist“ (keine Reihenfolge geregelt). | Als Lesart „Eingabe ist das frühere Datum“ formulieren; Satz umbenennen (etwa `anspruch_ja_in_frist`). |
| 13 | HDG/Verjaehrung.lean:58–59, 69–71 | 3 | „Keine Verschiebungsregel“ und „Zählweise nicht geregelt“ übergehen, dass § 23 die AVG-Fristenregeln für anwendbar erklärt (ob für die Frist des § 3, ist offen). | § 23 Z 1: „§§ 32 und 33 (Fristen)“. | § 23 mit AVG §§ 32, 33 als zweite Lesart nennen; Ergebnis bleibt. |
| 14 | HDG/Verjaehrung.lean:32–40, 62–64 | 3 | Zwei VwGH-Rechtssätze zu § 3 fehlen (rechtskräftiger, konkreter Einleitungsbeschluss unterbricht), und die COVID-19-Lesart ist unbelegt (nach Erinnerung, nicht geprüft, hemmten die Begleitgesetze auch Verjährungsfristen). | VwGH Ra 2016/09/0113 und Ra 2017/09/0050: »wirksam unterbrochen«. | Beide anführen, „ausreichend konkret“ bei `einleitung` nennen; COVID-Satz als „nicht geprüft“ ohne Lesart. |
| 15 | MBFG/Verjaehrung.lean:14–16 | 3 | Dass nur ab 30. 6. 2015 entstandene Ansprüche erfasst sind, steht als Gesetzesinhalt da, ist aber eine Lesart. | § 14 Abs 4 Z 1 regelt nur das Inkrafttreten. | „Lesart:“ voranstellen. |
| 16 | HDG/Verjaehrung.lean:60; MBFG/Verjaehrung.lean:47; MBFG/Geldleistungen.lean:43 | 4 | „…“ steht für Nicht-Wortlaut („gilt als eingestellt“, „verjährt sicher“, „Berufsförderung läuft“). | § 3 Abs 2: „gilt das Disziplinarverfahren als eingestellt“. | ‚…‘ verwenden oder wörtlich zitieren. |
| 17 | HDG/Strafrahmen.lean:34–35; HDG/Verjaehrung.lean:32; MBFG/Geldleistungen.lean:33–34; MBFG/Verjaehrung.lean:28–29 | 4 | Köpfe nennen Arbeitsinternes (`state/topics/…`, ‚Nachtabfrage‘, RIS-WANT). | AGENTS.md 3c: Technisches gehört nicht in Lesertexte. | Durch „Rechtsprechung: nicht gezielt abgefragt“ ersetzen. |

Geprüft ohne Befund: Wortlautzitate in den Köpfen (HDG §§ 3, 47, 48; MBFG §§ 6, 13a) und der VwGH-Auszug Ra 2021/09/0040; alle `example`-Daten und Zahlen nachgerechnet (10./11. 7. 2020, 1. 8. 2022, 150/150,01 Euro, 150/151 Cent, 14/15 Tage, 750,75 und 753 Cent, 28. 2./1. 3. 2019); § 3 Abs 1 kumulativ, keine `nein` bei verstrichener Frist; `offen` vor den Geltungsbeginnen; Prozentsätze 75/20 und `und`/`oder` in § 6 Abs 2; Fragen zu Halbjahresfrist, 2.000 Euro (Rechnung) und 1. 3. 2016/2019.

## Erledigung

| Nr | Erledigt | Was geschah |
|---|---|---|
| 1 | ja | `Lage` (grundwehr, einsatz, sonstige); im Einsatz 20 vH und 21 Tage (`geldbussenSatz`, `ausgangsHoechstTage`); Beispiele 200/200,01 Euro und 21/22 Tage |
| 2 | ja | §§ 47/48 nur für `grundwehr`; `sonstige` ergibt `offen`; § 46-Überschrift im Kopf; §§ 49–52, 83 als nicht modelliert genannt |
| 3 | ja | `teilweiserEntzug`: ohne festgestellte mildernde Umstände `offen`, auch bei `nein`; Beispiel `teilweiserEntzug .grundwehr .nein 3 = .offen` |
| 4 | ja | `bestrafungRechtzeitig`: Bestrafung vor der Einleitung `nein`; Beispiel 1. 1. 2021 |
| 5 | ja | `zuschussAnspruch` verlangt den Anspruch nach § 6 Abs 1 (Berufsförderung, kein entgeltliches Dienstverhältnis); Beispiele geändert |
| 6 | teilweise | Eingabe `einsatz` (§ 82 Abs 1) setzt `offen`; die Regeln selbst (Einleitungsverbot, Hemmung, Wiederaufnahme § 36 Abs 6) bleiben nicht modelliert |
| 7 | nein (offen) | Die vorgeschlagenen Grenzfälle sind nicht alle als Beispiele eingetragen (2. 8. 2022, 1./2. 3. 2024, 29. 2. 2020, 31. 8. 2020); offen für die Fortsetzung |
| 8 | nein | Bei offener Milderung bleibt jede Stundenzahl `offen`; so gewollt, Lesart im Kopf; die Abweichung vom Vorschlag wird nicht übernommen |
| 9 | ja | Satz 3 bis 5 des § 48 Abs 2 unter „Nicht modelliert“ |
| 10 | teilweise | § 3 Abs 3, § 8 Abs 2 unter „Nicht modelliert“; Antwort der Frage um Abs 4 und Berufsförderung ergänzt; Abs 3 Anspruchsverlust nicht modelliert |
| 11 | teilweise | Geltendmachung vor Entstehen und Rückforderung vor Entrichtung `offen`; Grenzbeispiele nicht ergänzt |
| 12 | ja | Befund neu gefasst (Lesart der Auslösung, `entstanden` als früheres Datum); Satz `anspruch_ja_in_frist` mit Voraussetzung `entstanden ≤ geltend` |
| 13 | ja | § 23 HDG / AVG §§ 32, 33 als offene Lesart unter „Nicht modelliert“ |
| 14 | ja | Beide VwGH-Rechtssätze (Ra 2016/09/0113, Ra 2017/09/0050) im Rechtsprechungsabschnitt; COVID-Satz als „nicht geprüft“ |
| 15 | ja | „Lesart:“ vor dem Geltungsbeginn des § 13a |
| 16 | ja | „gilt als eingestellt“, „verjährt sicher“, „Berufsförderung läuft“ als ‚…‘ |
| 17 | ja | Interne Quellen aus den Köpfen entfernt; Rechtsprechung als „nicht gezielt abgefragt“ |

Nach der Erledigung: `zitate.py` OK; `gate.sh quick` grün (nach den Hash-Nachträgen). Der Reviewer hat nicht erneut gelesen; die Erledigung ist vom Autor.
