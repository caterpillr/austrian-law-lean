# Review: FamZeitbG, Familienzeitbonus (PR-Diff gegen `upstream/main`)

Gegenstand: `AustrianLawLean/FamZeitbG/Anspruch.lean`, `AustrianLawLean/FamZeitbG/Hoehe.lean`,
`AustrianLawLean/Fragen/Familienzeitbonus.lean`, `AustrianLawLean/Faelle/Papamonat.lean` sowie die Einträge in
`stand.json`, `site/befunde.md`, `site/module.md`, `site/build.py`, `AustrianLawLean.lean`.
Methode: `.agents/skills/semantische-pruefung/SKILL.md` (beide Achsen), dazu AGENTS.md Abschnitt 3 und PAKET.md
„Häufige Fehler“. Das frühere Review der Autorenseite (`reviews/2026-12-11-famzeitbg-familienzeitbonus.md`) wurde
nicht herangezogen.

Quellen: die Normtexte `NOR40184770`, `NOR40255878`, `NOR40269660`, `NOR40279694`, `NOR40247544`,
`NOR40255880`, `NOR40269661`, `NOR40247545`, `NOR40243564` und die OGH-Rechtssätze aus
`rechtssaetze.txt` (die 22 dort aufgeführten). Das RIS war nicht erreichbar.

**Wortlaut-Zitate:** Alle Zitate der Dateiköpfe (§ 1, § 2 Abs 1 bis 4, § 3 Abs 1 bis 3, § 6 Abs 2 und 4, § 7 Abs 2
und 4, § 12 Abs 1, 7 bis 11 sowie die Altfassungen von § 3 und § 12 Abs 10) stimmen Wort für Wort mit den
vorliegenden Normtexten überein; die Auslassungen sind mit „[…]“ markiert. Die Rechtssatz-Zitate (RS0132835,
RS0132552, RS0133930, RS0134454, RS0129363, RS0133594, RS0132533, RS0132377, RS0133896, RS0133015, RS0133955,
RS0133088) und ihre Geschäftszahlen und ECLI stimmen mit `rechtssaetze.txt` überein. RS0134454 und RS0133594
ebenso. Die Mitträger-Behauptung zu RS0133088 und RS0133955 (10 ObS 161/21f, 60/22d, 109/22k, 44/26g) stimmt.

**Rechnungen nachgeprüft:** 28 mal 54,87 = 1 536,36; 31 mal 54,87 = 1 700,97; 31 mal 22,60 = 700,60;
27 mal 54,87 = 1 481,49; 22 + 9 = 31 Tage; 10. 12. 2026 plus 30 Tage = 9. 1. 2027; plus 40 Tage = 19. 1. 2027;
1. 3. 2027 plus 121 Tage = 30. 6. 2027; Rahmenränder 63 + 28 = 91 und 60 + 31 = 91; Rückforderungsfrist und
Hälftegrenze 85 048 / 85 049. Alle richtig.

## Klasse 1: Verdrehte Ungleichungen und falsche Rundungsrichtung

Keine Funde. Geprüft in beiden Richtungen mit Zahlen: `imRahmen` (`beginn + dauer ≤ 91`),
`antragRechtzeitig` (`≤ 120`), `aenderungRechtzeitig` (`≤ 181`), `meldungUnschaedlich` (`≤ nahme + 13`),
`Vorbeschaeftigung.erfuellt` (`14 < luecken` schadet), `schnittZweiStunden` (`120 * tage ≤ minuten`),
`rueckforderungZulaessig`, `ersatzZulaessig`, `gekuerzt`. Die `Nat`-Subtraktionen in `Familienzeit.ueberhang`
sind durch die vorangehenden `nein`-Zweige in `Familienzeit.pruefen` gedeckt.

## Klasse 2: Direkte sachliche Widersprüche

**2.1 `nachWortlaut` gibt den Wortlaut des § 3 Abs 2 nicht wieder (Tage müssen aufeinanderfolgen).**
`FamZeitbG/Anspruch.lean:676-679` (Docstring und `def nachWortlaut`), ebenso `## Spannungen` Zeile 152-154
(„Nach dem Wortlaut gebührt der Bonus nur, wenn alle Voraussetzungen an mindestens 28 Tagen bestehen“) und die
Behauptung in Zeile 684 („ab 28 Tagen stimmen beide überein“).
Wortlaut § 3 Abs 2 (`NOR40269660`): „ausschließlich für eine ununterbrochene Dauer von 28, 29, 30 oder 31
aufeinanderfolgenden Kalendertagen“. `nachWortlaut` zählt nur die Anzahl der Tage mit allen Voraussetzungen
(`if 28 ≤ n then n else 0`), nicht deren Zusammenhang.
Gegenbeispiel: 31 Tage Bezug, der Haushalt fehlt nur am Tag 15, sonst alle Voraussetzungen. Dann gibt es 30 Tage mit
allen Voraussetzungen, aber nur Läufe von 15 und 15 aufeinanderfolgenden Tagen. Nach dem Wortlaut gebührt nichts;
`nachWortlaut 30 = 30 = nachRS0133955 30`, die Funktion zeigt hier also gar keine Spannung. Die „Spannung“ ist also
in diesem Fall nicht abgebildet, und der Satz `wortlaut_und_rs0133955_verschieden` (nur Argument 27 und 28) deckt das
nicht ab. `pruefen` selbst ist davon nicht betroffen (`tageMitHaushalt` zählt ebenfalls nur die Tage insgesamt,
`#eval` auf 15 Haushaltstage, ein Tag ohne, 15 Haushaltstage liefert `some 30`, also
`anteiligOderKeiner 30`); der Docstring von `pruefen` und die Ausgangsliste sagen nicht, dass die Zusammenhangsfrage
offen ist.
Vorschlag: `nachWortlaut` auf die längste Folge aufeinanderfolgender Tage mit Voraussetzungen stützen (oder den
Docstring auf „Lesart: nur die Anzahl“ einschränken) und in `## Nicht modelliert` nennen, dass der Zusammenhang der
Tage nicht geprüft wird.

**2.2 Header Hoehe: Beträge 2023 und 2024 stehen in den zitierten Quellen, werden aber als „nicht gelesen“ bezeichnet.**
`FamZeitbG/Hoehe.lean:61-64` („Nicht im Modell: Die angepassten Beträge für Bezugszeiträume in den Jahren 2023 und
2024 stehen in den Verordnungen nach § 6 Abs 4 (im RIS als ‚Anm. 1‘ zu den historischen Fassungen; nicht
gelesen)“); ebenso `Hoehe.lean:121-122` und der Docstring von `tagesbetrag` (Zeile 134-137: „2023 und 2024 stehen
in Verordnungen nach § 6 Abs 4 (nicht gelesen)“).
Tatsächlich enthalten die vom Modul selbst zitierten Fassungen die Anmerkungen: `NOR40247544`: „Anm. 1: gemäß
BGBl. II Nr. 413/2022 für 2023: 23,91 €“ (Kinder vor dem 1. 8. 2023); `NOR40255880`: „Anm. 1: gemäß BGBl. II
Nr. 328/2023 für 2024: 52,46 € gemäß BGBl. II Nr. 314/2024 für 2025: 54,87 €“ (Kinder nach dem 31. 7. 2023).
Das Modell liefert dafür `none`, was ehrlich ist, aber „nicht gelesen“ stimmt nicht; die Fundstellen (die beiden
Verordnungen) und die Zahlen hätten als Sekundärangabe der RIS-Anmerkung genannt werden können und wären nach
PAKET.md („Grundbetrag und geltender Wert“, „Bevor du ‚nicht gelesen‘ schreibst, suche im Volltext“) zu belegen
oder in der Verordnung nachzulesen gewesen. Auch der Satz in `jahre_ohne_betrag` („2023 und 2024 sind nicht im
Modell“) bleibt richtig, die Begründung nicht. Zugleich zeigt `NOR40255880`, dass der Betrag 54,87 Euro für 2025
schon in der Verordnung BGBl. II Nr. 314/2024 steht; der Header führt ihn nur auf BGBl. I Nr. 25/2025 zurück
(das ist für die geltende Fassung richtig, die Verordnung wäre die zweite Fundstelle).

## Klasse 3: Überzogene Behauptungen und nicht mitbewiesene Teile

**3.1 Die Meldung des Kindes wird nicht geprüft, obwohl Header und Fall das sagen.**
`FamZeitbG/Anspruch.lean:196-198` („Das Modell … prüft nur die Meldung des Kindes und die Krankenhausfälle“) und
`Faelle/Papamonat.lean:55-57` („Das Modell nimmt den Haushalt ab Tag 4 deshalb als gegeben“).
`meldungUnschaedlich` kommt in `Tageslage.haushalt`, `hindernis` und `pruefen` nicht vor (`grep`: außerhalb von
`Anspruch.lean` nur in `Papamonat.lean:99`, in der getrennten Aussage `lukas_meldung`). `Tageslage.gemeinsamerHaushalt`
ist reine Eingabe. Gegenbeispiel: `pruefen` ergibt für denselben Fall dasselbe Ergebnis, wenn die Tochter nie
angemeldet wird; das „deshalb“ im Fall ist keine Folgerung des Modells, sondern eine Annahme des Fallautors.
Vorschlag: den Header auf „bietet die Hilfsfunktion `meldungUnschaedlich`, die `pruefen` nicht verwendet“ ändern,
oder die Meldung an `Tageslage` binden.

**3.2 „Nur wenn an allen Tagen alle Voraussetzungen erfüllt sind, gibt das Modell einen festen Anspruch“ ist nicht
bewiesen.** `Anspruch.lean:164-165` (`beispiel_voll`). Bewiesen ist nur ein Beispiel (`beispiel_voll`) und
`anteilig_hoechstens_dauer` (`pruefen f = .anspruch n → n = f.dauer`). Die Aussage „nur wenn“ folgt zwar aus dem Code
(`some (n+1)` mit `n+1 = dauer = tage.length`), steht aber nicht als Satz da.
Vorschlag: `pruefen f = .anspruch n → ∀ t ∈ f.tage, t.haushalt = .ja` beweisen oder die Formulierung abschwächen.

**3.3 Abs 3b wird beim gemeinsamen Aufenthalt von Mutter und gesundem Kind als anwendbar behandelt, ohne dass das als Lesart gekennzeichnet ist.**
`Anspruch.lean:491-502` (`Tageslage.haushalt`, Fall `.mutterUndKindImKrankenhaus`), `Faelle/Papamonat.lean:34-41`
und `lukas_indiziert` (hartes `.anspruch 31`), `Fragen/Familienzeitbonus.lean:41-50`
(`frage_krankenhaus_nach_geburt`: „Ist der Krankenhausaufenthalt meiner Partnerin medizinisch indiziert, ja“).
RS0133896 (OGH 10 ObS 82/21p, `rechtssaetze.txt`): „Wurde das gesunde Kind gemeinsam mit dem erkrankten Elternteil
aufgenommen, ist das Vorliegen eines gemeinsamen Haushalts nach der generellen Regel des § 2 Abs 3 FamZeitbG zu
prüfen.“ und RS0132377: „Während des Krankenhausaufenthalts von Mutter und Kind nach der Geburt hat der Vater wegen
Fehlens eines gemeinsamen Haushalts mit dem Kind keinen Anspruch.“ Beide sind älter als Abs 3b; ob Abs 3b auch dann
greift, wenn das Kind mit aufgenommen ist, sagt der Wortlaut („im Beisein des Kindes“) nicht ausdrücklich, und
eine Entscheidung dazu liegt nicht vor (nicht prüfbar ohne RIS: Entscheidungstexte und Materialien zu BGBl. I
Nr. 115/2023). Der Header markiert dort „Lesart“ nur für den Zweig „Indikation verneint → nein“, nicht für den
Zweig „indiziert und Schnitt erfüllt → ja“. Das Modell gibt in diesem Zweig ein festes `.ja` (und daraus im Fall
einen festen Anspruch auf 31 Tage und 1 700,97 Euro), die Antwort der Frage ebenfalls.
Vorschlag: den `ja`-Zweig ausdrücklich als Lesart (Wortlaut des Abs 3b, kein Rechtssatz) kennzeichnen.

## Klasse 4: Kleinere Unschärfen

**4.1 Off-by-one im Beispieltext: „hier zwei Tage“.** `Anspruch.lean:404-410`
(Docstring von `geringer_ueberhang_schadet_nicht`). Das erste Beispiel `⟨0, 33, …⟩ 0 31`: Der Bezug umfasst die Tage
0 bis 30, die Unterbrechung 0 bis 33; der Überhang beträgt 3 Tage (`#eval (Familienzeit.mk 0 33 false .ja
.rueckkehr).ueberhang 0 31` liefert 3), nicht 2.

**4.2 `Aufenthalt.tage = 0` ergibt einen Haushalt ohne jede Betreuung.** `Anspruch.lean:462`
(`schnittZweiStunden minuten tage := 120 * tage ≤ minuten`). Mit `tage = 0` gilt der Schnitt immer;
`Tageslage.haushalt (.kindImKrankenhaus ⟨0, .ja, 0, 0⟩) = .ja` (`#eval`). Das ist die Division-durch-null-Falle in
Produktform: kein Aufenthalt, keine Minuten, trotzdem „Schnitt erfüllt“. Der Typ erlaubt die Eingabe; es fehlt ein
Hinweis oder ein `0 < tage` als Bedingung.

**4.3 Randprüfung der Schwelle „jeweils“ nur einseitig.** `Anspruch.lean:513-517` (`krankenhaus_grenze`).
Abs 3a verlangt „jeweils durchschnittlich zwei Stunden“ von Vater und anderem Elternteil. Der Satz prüft die Grenze
nur an den Minuten des Vaters (360 gegen 359); ein Fall mit Vater 360 und anderem Elternteil 359 (erwartet `nein`)
fehlt, ebenso die Grenze der Vater-Minuten bei Abs 3b (`andererElternteilImKrankenhaus` mit 359 Minuten liefert
`offen`; `#eval` bestätigt, kein Satz zeigt es).

**4.4 Sätze, die nur eine Definition entfalten, ohne „ausgewiesen“.** `Anspruch.lean:417-420`
(`familienzeit_kuerzer_als_dauer`, entfaltet den ersten `nein`-Zweig von `Familienzeit.pruefen`);
`Hoehe.lean` (`gesamt_ein_tag_mehr`, entfaltet `gesamtCent`). Nach AGENTS.md 3 / PAKET.md sollen solche Sätze im Docstring als ausgewiesen stehen (die anderen
Entfaltungssätze des Pakets sind es).

**4.5 `Spannungen` fehlt für Abs 3b gegenüber RS0132377, RS0133896 und RS0133015.** `Anspruch.lean:105-118` und
`491-502`: Der Header sagt selbst, dass die drei Rechtssätze vor Abs 3b ergangen sind und das Modell offenlässt, ob
sie daneben fortgelten (`offen`). Nach AGENTS.md 4.8 gehört eine solche Lage (Art: Novelle) in den Abschnitt
`## Spannungen`, dort steht nur die Spannung zu § 3 Abs 2.

**4.6 Rechtssatz einer Landesgerichts-Entscheidung gesichtet, aber nicht genannt.** `rechtssaetze.txt` enthält
RWE0000083 (LG Wels, 18 Cgs 259/23h): unverschuldete Nichteinhaltung der Mindestbetreuungszeit des Abs 3a wegen
akuter Erkrankung des Vaters führt „zu keinem gänzlichen Entfall … sondern zu dessen Aliquotierung“. Der Header
(`Anspruch.lean:77-79`) sagt „alle Rechtssätze gelesen“, nennt diesen aber nicht; das Modell gibt bei verfehltem
Schnitt für `kindImKrankenhaus` fest `nein` (Zeile 495-497). Als Landesgerichts-Aussage nicht bindend, aber als
Spannung (Art: Gerichte) zu `anteiligOderKeiner` erwähnenswert.

**4.7 Eingabe `Fall.aufenthalt : Bool` und `Fall.familienbeihilfe : Bool`.** `Anspruch.lean:540-545`. `false`
(nicht festgestellt) führt zu `keinAnspruch`; AGENTS.md 3.2 verlangt für „steht fest“-Bool-Eingaben, die als „nein“
wirken, eine Benennung wie `…Festgestellt`. Der Header nennt Z 6 „eine festgestellte Tatsache“; der Name trägt das
nicht.

**4.8 Fallsachverhalt widerspricht sich leicht.** `Faelle/Papamonat.lean:15-16`: „Lukas ist seit zwei Jahren
angestellt; im Sommer 2026 hatte er zwischen zwei Dienstverhältnissen zehn Tage ohne Arbeit.“ Wer seit zwei Jahren
angestellt ist, hatte kaum „zwischen zwei Dienstverhältnissen“ eine Lücke (außer bei Wechsel zu einem anderen
Dienstgeber; dann ist „seit zwei Jahren angestellt“ missverständlich).

**4.9 Rechtsprechungsangabe in der Frage ohne Lesart-Hinweis.** `Fragen/Familienzeitbonus.lean:44-47`:
„Ist er es nicht, nein: Dann fehlt nach dem OGH (RS0132377) an diesen Tagen der gemeinsame Haushalt.“ RS0132377 sagt
das ohne Bedingung zur Indikation; die Verengung auf „nicht indiziert“ ist die Lesart des Moduls (Header Zeile
105-109) und fehlt in der Frage. Entsprechend `Fragen/Familienzeitbonus.lean:56-61` (Frage zur Lücke am Anfang der
182 Tage): die Antwort „Anders“ sagt nicht ausdrücklich „Voraussetzung nicht erfüllt“.

**4.10 `Hoehe.lean:108-110`: „Der andere Elternteil haftet bis zur Hälfte, beim Ermöglichen voll“.** § 7 Abs 2
(`NOR40243564`) sagt „kann … zum Ersatz verpflichtet werden“ (Ermessen) und stellt den Satz 1 an eine Voraussetzung
(Unterlassen der Anzeige oder falsche Angaben); `ersatzZulaessig` ist nur eine Obergrenze. „haftet“ klingt nach
Anspruch; der Docstring von `ersatzZulaessig` nennt die Ermessensnatur nicht, `## Nicht modelliert` auch nicht.

## Nicht prüfbar ohne RIS

* § 902 ABGB („der Tag des Ereignisses zählt nicht mit“; `Anspruch.lean:68-71`,
  `Fragen/Familienzeitbonus.lean:30-31`).
* § 33 Abs 3 AVG (`Anspruch.lean:177-178`).
* Stammfassung von § 3 vor dem 1. 11. 2022 (die Behauptung „22,60 Euro für 2017 bis 2022“,
  `Hoehe.lean:132-135`, stützt sich nur auf die Fassung ab 1. 11. 2022, die vorliegt).
* Die Verordnungen BGBl. II Nr. 413/2022, 328/2023, 314/2024 (siehe 2.2).
* Entscheidungstexte zu RS0133955 und RS0133088 (die Abgrenzung der beiden), zu Abs 3b und die Materialien zu
  BGBl. I Nr. 115/2023.
* `MeldeG/Meldepflicht.lean` wurde nur lesend und über `#eval` benutzt; § 3 Abs 1 MeldeG selbst lag nicht vor.

## Integration

`site/module.md`, `site/befunde.md` (Befund mit Bedingung und beiden Rechtssätzen, ohne Übertreibung),
`site/build.py` (`FamZeitbG` in `THEMA_GESETZ`, Thema 1; `FRAGEN_GRUPPE`), `AustrianLawLean.lean` und `stand.json`
(Normen mit `historisch` für die Altfassungen, Judikatur-Einträge) sind stimmig mit den Dateien. Fall 1.15
kommt nur einmal vor. Keine Namen von Privatpersonen (die Namen im Fall sind erfundene Personen eines
ausgedachten Falls).

## Zahl der Funde

| Klasse | Funde |
|---|---|
| 1 Verdrehte Ungleichungen / Rundung | 0 |
| 2 Direkte sachliche Widersprüche | 2 |
| 3 Überzogene Behauptungen / nicht mitbewiesen | 3 |
| 4 Kleinere Unschärfen | 10 |

## Zweite Prüfung: nur die Lean-Sätze

Ein weiterer, unabhängiger Prüfer hat nur die Aussagen der Sätze geprüft (leere Annahmen, Sätze aus Definitionen,
Prosa, die mehr verspricht, Ausgänge der Entscheidungsfunktionen, Voreinstellungen, Namen in Backticks): Klasse 1: 0,
Klasse 2: 3, Klasse 3: 5, Klasse 4: 7. Alle Ausgänge von `pruefen`, `hindernis`, `Tageslage.haushalt`,
`Vorbeschaeftigung.erfuellt` und `Familienzeit.pruefen` werden erreicht; alle Namen in Backticks existieren. Seine
Funde decken sich größtenteils mit den obigen (Überhang drei statt zwei Tage, Meldung nicht in `pruefen`, „nur wenn“
nur am Beispiel, fehlendes „ausgewiesen“). Eigene Funde: die Antwort zur Lücke am Anfang der 182 Tage las sich wie
„unschädlich“; `ab_2029_offen` nannte im Docstring auch 2023 und 2024; `kuerzung_hoechstens_betrag` versprach „nie
unter null“; `frage_krankenhaus_nach_geburt` sprach vom anteiligen Anspruch, den der Satz nicht prüfte;
`Familienzeit.ueberhang` ist nur bei gedecktem Bezug aussagekräftig.

## Blinde Nachrechnung

Ein dritter Prüfer hat die sechs Fragen und zwei weitere (Meldung des Kindes, Frist der Rückforderung) nur aus dem
Gesetzestext und den Rechtssätzen beantwortet, ohne Modell und ohne Antworten. Alle Ergebnisse stimmen mit dem
Modell überein (Nein, Nein, Offen, Offen, Ja/Nein/Nein, Ja mit 1 700,97 Euro). Zwei Hinweise: „die vom Kläger
gewählte Mindestbezugsdauer“ in RS0133088 kann die gewählte Dauer oder das Mindestmaß von 28 Tagen meinen; das Jahr,
in dem die Leistung „bezogen“ wurde (§ 7 Abs 4), kann bei der Auszahlung im Nachhinein das Jahr nach den Bezugstagen
sein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 `nachWortlaut` ohne Zusammenhang der Tage | `nachWortlaut` nimmt jetzt die Tage der gewählten Dauer als Liste und gibt nur etwas, wenn alle erfüllt sind (Lesart, „ununterbrochene Dauer … aufeinanderfolgenden Kalendertagen“); `nachRS0133955` zählt die erfüllten Tage; `wortlaut_und_rs0133955_verschieden` zeigt 27 von 31 Tagen und eine Lücke in der Mitte (0 gegen 30). `## Spannungen` und `## Nicht modelliert` (Zusammenhang der Tage in `pruefen` nicht geprüft) angepasst. |
| 2.2 Beträge 2023 und 2024 „nicht gelesen“ | Kopf von `Hoehe.lean` und Docstrings von `tagesbetrag` und `jahre_ohne_betrag` zitieren jetzt die RIS-Anmerkungen (23,91 Euro für 2023 nach BGBl. II Nr. 413/2022; 52,46 Euro für 2024 nach BGBl. II Nr. 328/2023; 54,87 Euro für 2025 auch nach BGBl. II Nr. 314/2024). Das Modell liefert für 2023 und 2024 weiter `none`, bis die Verordnungen selbst gelesen sind; für 2023 gelten je nach Geburtsdatum zwei Beträge (§ 12 Abs 8). |
| 3.1 Meldung nicht geprüft | `## Nicht modelliert` sagt jetzt, dass `pruefen` die Meldung nicht verwendet und `meldungUnschaedlich` die Frist gesondert rechnet; im Fall „Der Fall gibt den Haushalt ab Tag 4 deshalb als Eingabe an“. |
| 3.2 „Nur wenn“ nur am Beispiel | Befund umformuliert: ein fester Anspruch umfasst immer genau die gewählte Dauer (`anteilig_hoechstens_dauer`, für jeden Fall), etwa bei 31 erfüllten Tagen (`beispiel_voll`). |
| 3.3 Abs 3b mit dem Kind im Krankenhaus | Als **Lesart** gekennzeichnet in `Tageslage.haushalt`, im Fall (`lukas_indiziert`) und in `frage_krankenhaus_nach_geburt`; neue Spannung „Haushalt im Krankenhaus: Abs 3b neben den älteren Rechtssätzen“ (Art: Novelle) mit RS0132377 und RS0133896. |
| 4.1 „zwei Tage“ | „drei Tage, 31 bis 33“. |
| 4.2 `tage = 0` | `schnittZweiStunden` verlangt jetzt mindestens einen Tag; `krankenhaus_grenze` zeigt `⟨0, .ja, 0, 0⟩` → `nein`. |
| 4.3 „jeweils“ nur einseitig | `krankenhaus_grenze` prüft jetzt auch den anderen Elternteil (359 Minuten → `nein`) und Abs 3b (360 → `ja`, 359 → `offen`). |
| 4.4 fehlendes „ausgewiesen“ | `familienzeit_kuerzer_als_dauer` und `gesamt_ein_tag_mehr` ausgewiesen. |
| 4.5 Spannung zu Abs 3b | Ergänzt (siehe 3.3). |
| 4.6 RWE0000083 | Im Abschnitt `## Rechtsprechung` genannt (LG Wels, nicht höchstgerichtlich, ECLI); das Modell gibt bei verfehltem Schnitt ohnehin `anteiligOderKeiner`. |
| 4.7 Bool-Eingaben | Keine Umbenennung: `familienbeihilfe` und `aufenthalt` sind Tatsachen, keine Wertungen; die Docstrings sagen jetzt, dass `false` „steht fest, dass nicht“ heißt. |
| 4.8 Sachverhalt widersprüchlich | „seit Jahren unselbständig erwerbstätig; im Sommer 2026 wechselte er den Dienstgeber“. |
| 4.9 Lesart in den Fragen | `frage_krankenhaus_nach_geburt` nennt die Lesart zu RS0132377 und Abs 3b und zeigt den anteiligen Fall (`anteiligOderKeiner 28`) im Satz; `frage_luecke_14_tage` sagt ausdrücklich, dass die Voraussetzung nicht erfüllt ist. |
| 4.10 „haftet“ | Befund und Docstring von `ersatzZulaessig`: „kann … verpflichtet werden“, Ermessen nicht modelliert, nur die Obergrenze. |
| Lean-Prüfung 2.3, 3.3, 3.4, 4.3 | Antwort zur Lücke am Anfang, `ab_2029_offen` (verweist für 2023 und 2024 auf `jahre_ohne_betrag`), `kuerzung_hoechstens_betrag` („unter null schon nach dem Typ“), Hinweis in `Familienzeit.ueberhang`. |
| Lean-Prüfung 3.2 (`durchschnitt_gleicht_aus`) | Keine Änderung: der zweite Teil des Satzes (`schnittZweiStunden 60 1 = false`) zeigt die Tag-für-Tag-Prüfung, die der Docstring nennt. |
| Lean-Prüfung 4.5, 4.6 | Keine Änderung: der Betrag ist für 2025 bis 2028 vom Geburtsdatum unabhängig (`betrag_2025_bis_2028_gleich`); `anschluss` ist keine Wertung und wirkt nicht (`anschluss_unerheblich`). |
| Blinde Nachrechnung | RS0133088 wird im Kopf, im Fall, in der Frage und im Befund wörtlich zitiert („die vom Kläger gewählte Mindestbezugsdauer“), mit dem Hinweis, dass offen ist, ob die gewählte Dauer oder das Mindestmaß gemeint ist; `rueckforderungZulaessig` nennt das Jahr des Bezugs nach dem Wortlaut. |
| CONTRIBUTING („ohne selbst vergebene Fallnummer“) | Der Fall trägt keine Nummer mehr (vorher „Fall 1.15“); die Nummer vergibt der Maintainer. |
| Kopf § 2 Abs 6 | Dauerpflege nach § 2 Abs 6, frühester Beginn nach § 3 Abs 3 Satz 1 (vorher beides § 2 Abs 6 zugeschrieben). |

Keine Rechtsauskunft. Siehe README.
