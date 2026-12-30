# Review: Burgenländisches Gemeindebezügegesetz (Bezüge der Gemeindeorgane)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-bgld-gemeindebezuege-pr.md`.

Quellen: der RIS-Text des Gesetzes (Gesetzesnummer 10000510), `AustrianLawLean/BgldGBezG/Bezuege.lean` (B), `AustrianLawLean/Fragen/BgldGemeindebezuege.lean` (F).

## Funde

1. **Klasse 1**, F:34–40 `frage_hauptberuflich_offen`. Die Frage schließt nur Nationalrat und EP aus. § 25b Abs 3 Z 3: „Mitglieds einer gesetzgebenden Körperschaft oder des Europäischen Parlaments“, also auch Landtag und Bundesrat; dann ist die Antwort nein. Fix: „kein Geld als Mitglied einer gesetzgebenden Körperschaft (Nationalrat, Bundesrat, Landtag) oder des EP“.
2. **Klasse 1**, F:16–20 `frage_buergermeisterin_1200`. „Sie bekommen 34,69 %“ ohne Bedingung. § 25b Abs 2: hauptberuflich „um 25 % erhöhter Bezug nach § 6“; dazu §§ 24, 25a, 29 (zehn Elftel). Fix: „bei nebenberuflicher Ausübung, ohne Kürzung (§§ 24, 25a, 29); Sonderzahlungen kommen dazu“.
3. **Klasse 1**, B `zuschlagWertung`. Hauptberuflich ohne Mandat ist immer `offen`, nie `ja`. Abs 2 Satz 1 entscheidet: „gebührt ein um 25 % erhöhter Bezug …, wenn Abs. 3 nicht anzuwenden ist“. Offen ist nur der Fall von Einkünften über der Grenze (Satz 2: „unzulässig“, Rechtsfolge für den Zuschlag nicht genannt). Fix: Eingabe `einkuenfteUeberGrenze : Wertung` (`nein` → `ja`; `ja`/`offen` → `offen`); Beispiele, Befund und Frage nachziehen.
4. **Klasse 1**, B `pensionsbeitragProzent`/`pensionsbeitragSeit`/`anrechnungsProzent`. Sie liefern immer einen Satz. § 26 Abs 2: Abs 1, 1a und §§ 27, 28 „sind nicht auf Organe anzuwenden, die in einem pensionsversicherungsfreien Dienstverhältnis stehen“. Die Notiz B:55 („daher folgt aus ihr kein Beitrag“) liest sich, als käme kein Beitrag heraus. Fix: Eingabe `pensionsversicherungsfrei`, dann `none` bzw. eigener Ausgang; Notiz streichen.
5. **Klasse 1**, B:274 `pensionsbeitragSeit` (Tag `@key …/p26/abs1`). Prozentsatz mal ganzer Bezug samt Sonderzahlung. § 26 Abs 1 Satz 2: „Auf die Beitragsgrundlage sind die §§ 45 und 54 … (ASVG) anzuwenden“ (Höchstbeitragsgrundlage). Fehlt überall, auch unter „Nicht modelliert“; bei hohen Bezügen (Eisenstadt, hauptberufliche Bgm) kann der Beitrag zu hoch sein (ASVG-Wert nicht geprüft). Fix: Beitragsgrundlage als gedeckelte Eingabe benennen (`beitragsgrundlageCent`), Satz 2 als nicht modelliert führen.
6. **Klasse 1**, B:280 `anrechnungsProzent`. Jahrgang 1954 → immer 23,6 %. § 27 Abs 3 letzter Satz: für Monate mit einem Beitrag von 11,75 % „beträgt der Anrechnungsbetrag 22,8 %“; vor 2013 gilt nach § 35 Abs 1 die alte Fassung, die Funktion hat aber keinen Stichtag. B:69 nennt die 11,75 % zwar, der Doc-Kommentar und `@key …/p27/abs3` nicht. Fix: Eingabe für 11,75 % und Kalendermonat (vor 2013 `none`).
7. **Klasse 1**, B:163/172 `vizeBezugCent`, `vorstandBezugCent`. Sie rechnen immer vom unerhöhten §-6-Bezug. §§ 7, 8 sagen „des Bezuges des Bürgermeisters“; ob der nach § 25b Abs 2 erhöhte Bezug gemeint ist, sagt der Text nicht. Fix: als offene Lesart führen (beide Werte) oder mindestens als Annahme im Doc-Kommentar und Kopf nennen.
8. **Klasse 1**, B:199 `sitzungsgeldAnspruch`. Mitgliedschaft ist keine Eingabe: ein Nichtmitglied, das teilnimmt und keinen Bezug hat, bekommt `ja`. § 22: „Den Mitgliedern des Gemeinderates und der Gemeinderatsausschüsse“. Fix: dritte Eingabe `mitglied`. Die Regel „kein Bezug nach §§ 6 bis 21“ selbst stimmt.
9. **Klasse 2**, B:44 (Befund) und B:114 (Docstring `buergermeisterProzentBgo_monoton`). „steigt mit der Einwohnerzahl nie“ ist das Gegenteil des Satzes (a ≤ b → Prozent a ≤ Prozent b) und des Gesetzes. Fix: „sinkt mit der Einwohnerzahl nie“.
10. **Klasse 2**, F:36–37. „Der Zuschlag entfällt, wenn …“ und „Diese Einkünfte prüft die Aufsichtsbehörde“. Der Text sagt: hauptberufliche Ausübung „unzulässig“; die Behörde „ist befugt“, Unterlagen vorlegen zu lassen. Fix: „Dann ist die hauptberufliche Ausübung unzulässig; was das für den Zuschlag heißt, sagt das Gesetz nicht ausdrücklich. Die Aufsichtsbehörde darf Unterlagen verlangen.“
11. **Klasse 2**, B:15, 88, 108, 114, 121, 162, 171 und F:18. „§ 6 Abs 1“: § 6 hat keine Absätze. Fix: „§ 6“.
12. **Klasse 3**, B Tabelle „Nicht modelliert“. § 25b Abs 1 Satz 3 (neue Erklärung bei Änderung), § 25b seit 1. 1. 2017 ohne Stichtag (§ 33 Abs 8), Zuschlag nur zu § 6 (nicht §§ 11, 17). Die Deckel der §§ 9, 14–16, 20, 21 wären als Obergrenzen modellierbar, „Wertung“ trägt nur das Ermessen darunter.
13. **Klasse 4**, B:24. Ausgangsbetrag: es fehlt „mit Wirksamkeit zum 1. Jänner 2023“ (dann Anpassung nach Abs 2), sonst setzt man leicht den heutigen NR-Bezug ein.
14. **Klasse 4**, B:69 „§ 26 Abs 1 bis 1a und § 27 Abs 3 für …“ liest sich, als wären Abs 1 und 1a nicht modelliert; B „§ 25a … Ruhebezügen des Bundes“ (Text: Bund, Länder, EU-Kommission); B:76 „Dokumentnummern 2002 bis 2016“ ist unverständlich (gemeint wohl Fassungen).

Ohne Fund: alle Tabellenwerte und Grenzen der §§ 6, 10, 26 Abs 1a; §§ 4, 7, 8, 11, 17 (Zahlen); Stichtage 1. 1. 2023 und 1. 1. 2013; Rundungsannahme.

## Eigene Antworten (Schritt 1)

- (a) 0/500: 27,76; 501/1000: 31,72; 1001: 34,69; 7000: 50,51; 7001/100000: 54,13 (%).
- (b) 350: 3,57; 351/700: 4,59; 701/1000: 6,12; 1001: 7,65 (%).
- (c) 40 % des Bürgermeister-Bezugs; ob samt 25 %-Zuschlag, ist offen.
- (d) Nein, wenn ein Bezug nach §§ 6–21 gebührt (§ 22); sonst 1 % je Sitzung für Mitglieder.
- (e) Beitrag 1954: 12,55; 1955: 11,82; 1984: 10,40; 1985/1990: 10,35. Anrechnung 1954: 23,6 (bei 11,75 %-Monaten 22,8); 1955: 22,8.
- (f) Ja, wenn hauptberuflich erklärt und Abs 3 nicht greift; offen bei Einkünften über der Grenze (oder unbekannt).
- (g) § 6 seit 1. 1. 2023, § 26 Abs 1a seit 1. 1. 2013; frühere Sätze nennt der Text nicht.
- (h) §§ 3 (1/30, Tod, höchster Bezug), 5 (10 Cent netto), „bis zur Höhe“, 24, 25, 25a, 25c, 26 (ASVG §§ 45, 54; Abs 2), 29, 30a.

## Was geprüft wurde nicht

Kein Lean-Build; Dokumentnummern, Rechtsprechungsabfrage, `stand/`, `site/` und frühere Fassungen nicht geprüft. ASVG-Höchstbeitragsgrundlage nicht nachgeschlagen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (Landtag, Bundesrat) | Frage und Abschnitt § 25b aus dem Paket genommen; die Fassung der Frage ist in § 25b nicht mehr. Nicht modelliert, für ein späteres Paket. |
| 2 (Grundbezug ohne Zuschläge) | Frage 1 nennt jetzt „Grundbezug“ und sagt, dass Zuschläge und Kürzungen nicht eingerechnet sind. |
| 3 (`zuschlagWertung` nie ja) | Entfällt mit § 25b aus dem Paket; Eingabe für die Einkünfte im späteren Paket. |
| 4 (Pensionsversicherungsfreiheit) | Entfällt mit § 26 aus dem Paket; im Nicht-modelliert-Abschnitt genannt. |
| 5 (Höchstbeitragsgrundlage) | Entfällt mit § 26 aus dem Paket; im Nicht-modelliert-Abschnitt genannt. |
| 6 (Anrechnungsbetrag 11,75 %) | Entfällt mit § 27 aus dem Paket; im Nicht-modelliert-Abschnitt genannt. |
| 7 (Bezugsgrundlage §§ 7, 8) | Lesart als Annahme im Kopf („Bezugsgrundlage von § 7 und § 8“) und im Doc-Kommentar der Funktionen genannt. |
| 8 (Mitgliedschaft Sitzungsgeld) | `sitzungsgeldAnspruch` hat jetzt die Eingabe `mitglied`; Beispiel zeigt das Nichtmitglied mit `nein`. |
| 9 (steigt nie) | Befund und Docstring: „sinkt mit der Einwohnerzahl nie“. |
| 10 (Zuschlag entfällt, Aufsichtsbehörde) | Frage 4 (§ 25b) aus dem Paket genommen. |
| 11 („§ 6 Abs 1“) | Im Modul „§ 6“ ohne Absatz geschrieben; „§ 10“ ohne Absatz. |
| 12 (Nicht modelliert vollständig) | Nicht-modelliert-Abschnitt ergänzt: §§ 1, 2, 3, 5, 9, 12–16, 18–21, 23–25a, 25c, 28–32, 35. |
| 13 (Ausgangsbetrag Fassung 2023) | Nicht geändert: Der Ausgangsbetrag ist eine Eingabe (Annahmen im Kopf); der Zusatz „mit Wirksamkeit zum 1. Jänner 2023“ steht nicht im Modul, weil die Eingabe nicht geprüft wird. |
| 14 (Wortlaut-Lesbarkeit) | Beschreibungen des Nicht-modelliert-Abschnitts umformuliert; Dokumentnummern-Satz entfernt. |
