# Review: TWFG 1991 (Kündigung, Eigentum, Beihilfe, Fragen, Fall), 24. Dezember 2026

Zuerst wurden die Fragen und Grenztage allein aus dem Gesetzestext beantwortet, dann mit den Modulen verglichen. Eigene Antworten: Frage 1 Nein, Frage 2 Nein, Frage 3 Ja (aber § 33 Abs 2), Frage 4 nicht ohne Weiteres (siehe Fund 2). Die Funde 1, 3 bis 7 und 13 sind am Modell nachgerechnet.

## Funde

1. **Hoch. Vorwohnung ohne Sechsmonatsfrist und Ausnahmen** (`TirWFG/Kuendigung`: `tatbestand` `.vorwohnung`, `vorwohnung_eigentum`, erster Befund). § 23 Abs 2 lit c verlangt ein Behalten „entgegen den Bestimmungen des § 18 Abs. 3“; dort ist „binnen sechs Monaten nach dem Bezug der geförderten Wohnung aufzugeben“, Ausnahmen gelten, „wenn die Wohnung aus beruflichen Gründen weiterhin dringend benötigt wird oder wenn volljährige Verwandte in gerader Linie die Wohnung zur Befriedigung ihres regelmäßigen Wohnbedürfnisses verwenden“. Gegenfall: Bezug am 1. Oktober 2026, alte Eigentumswohnung am 2. Oktober noch nicht aufgegeben (oder von der erwachsenen Tochter bewohnt): Modell `kuendigen`, richtig kein Grund. Bei Mietwohnungen wirkt derselbe Mangel nach einer verfrühten Androhung. Bezugstag und Ausnahme (Wertung) fehlen als Eingaben; der Satz beweist den Fehler für jeden Tag ab 2021.
2. **Hoch. Frage 4 und Befund sagen mehr als § 11 Abs 2** (`Fragen/WohnbauBestand.frage_tirol_viertel`, `Beihilfe`, erster Befund). Maßgeblich ist der Wohnungsaufwand „unter Zugrundelegung eines nach der Anzahl der im gemeinsamen Haushalt lebenden Personen angemessenen Ausmaßes der Nutzfläche“, vermindert um andere Zuschüsse, nicht die tatsächliche Zahlung. Gegenfall: eine Person in 120 m², Zahlung 35 v. H., auf die angemessene Fläche entfallen 15 v. H.: Die Frage antwortet ‚Ja‘, richtig ist offen bzw. nein. Die Antwort sollte mit ‚Nicht unbedingt‘ beginnen oder die Annahme nennen; ebenso der Befund.
3. **Hoch. § 17 Abs 6 fehlt** (`Beihilfe.persoenlich`, `anspruchsvoraussetzungen`). Vom Erfordernis der Volljährigkeit und Entscheidungsfähigkeit nach Abs 4 kann „aus dringenden sozialen Gründen abgesehen werden“. Gegenfall: minderjährige Mieterin mit dringenden sozialen Gründen: Modell `nein`, richtig offen (Ermessen).
4. **Mittel. § 24 auf Altförderungen angewandt** (`Kuendigung.zuschussEinzustellen`). § 45 Abs 9 nennt § 24 nicht, Abs 1 lässt für frühere Zusicherungen die alten Vorschriften weitergelten. Anders als `kuendigungsPflicht` fehlt `Recht`: Annuitätenzuschuss nach dem Wohnhaussanierungsgesetz, Auflage verletzt: Modell `some true`, richtig keine Antwort.
5. **Mittel. Geltungsbeginn im Kopf falsch beschrieben** (`Kuendigung`, ‚Geltungsbeginn‘). Laut Kopf ist maßgeblich der Tag, an dem der Grund eintritt; die Funktionen nehmen den Beurteilungstag `heute`, einen Eintrittstag gibt es nicht. Gegenfall: Überlassung 2019 (Fassung ohne Androhung), beurteilt 2026: `some .keinGrund` statt keiner Antwort.
6. **Mittel. Sperre des § 33 Abs 2 bei Altförderungen verschwiegen** (`Eigentum.loeschungsAnspruch`). § 33 Abs 1 erfasst ausdrücklich auch Kredite nach den früheren Gesetzen. Altkredit, begünstigt am 1. Jänner 2025 zurückgezahlt: Modell `none`, obwohl feststeht, dass die Einwilligung noch nicht erteilt werden darf.
7. **Mittel. ‚zulässig‘ ohne alle Voraussetzungen** (`Eigentum.kreditbedingungenZulaessig`). § 9 Abs 4 begrenzt auch die Aussetzung „auf die Dauer von höchstens fünfzehn Jahren ab der Zuzählung“. Laufzeit 240 Monate, 6 v. H., Tilgung 20 Jahre ausgesetzt: `true`. Auch unter ‚Nicht modelliert‘ fehlt das.
8. **Mittel. Ausnahme des § 25 Abs 3 zu weit** (`Eigentum.ausgenommen`). Lit a: „sonst insgesamt nicht mehr als die Hälfte der jeweiligen Einheit“; das Modell misst nur den jetzt übertragenen Anteil: zweimal 50 v. H. nacheinander ist beide Male `nichtNoetig`. Lit b nennt nur „eine Eigentumswohnung oder ein Eigenheim“; `aufteilungNachTrennung` befreit auch etwa ein Baurecht an einem Wohnhaus. Ganze Prozent machen zudem aus 50,4 v. H. entweder 50 oder 51.
9. **Mittel. § 26 Abs 2 Satz 2 als Lesart ohne Offen** (`Eigentum.unterlage`). ‚Sonstige Vorhaben‘ kann den 3. Abschnitt meinen (§ 15, ‚Förderung sonstiger Vorhaben‘, mit Erwerb von Wohnhäusern und Vergrößerung von Wohnheimen); dann wäre für die unter `.wohnhaus` genannte Vergrößerung ein Abschlussbericht statt der Endabrechnung zu übermitteln. Die Gegenlesart ist weder genannt noch als offen geführt.
10. **Niedrig. Tatbestände verkürzt** (`Kuendigung`). `.eigentumsantrag` prüft nur den Antrag, lit d verlangt auch, dass er „die hiefür notwendigen Urkunden errichtet“ (rechtzeitiger Antrag ohne Urkunden: `keinGrund`). `.nichtBezogen` nimmt eine ‚Erstreckung‘ vor das gesetzliche Ende an: ab 2. März 2026, erstreckt bis 1. April, am 2. April `kuendigen`.
11. **Niedrig. Behauptet, aber nicht abgebildet.** `spaetestensEinzustellen` ist die Identität (AGENTS.md: kein Modell). `@key …/p23/abs6` deckt nur die Kündigung, das Absehen von der Fälligstellung nach Abs 5 lit b fehlt; der dritte Befund (‚die das Land unterlassen darf‘) folgt nicht aus `insolvenz_keine_pflicht`.
12. **Niedrig. Befund in `Eigentum`.** ‚lastenfrei‘ sagt zu viel (es geht nur um das Veräußerungsverbot); ‚andere Objekte erst nach acht Jahren‘ übergeht die Wohnungen mit Kredit höchstens in Eigenheimhöhe (§ 25 Abs 5 Satz 2).
13. **Niedrig. `Beihilfe`.** `gefoerdert = false` ergibt `nein`, obwohl § 45 Abs 5 (als nicht modelliert genannt) Beihilfen für Wohnungen mit Bundesförderung vorsieht; das Feld sollte das sagen oder das Ergebnis offen sein. Aufwand 0 ohne Richtlinie ergibt `offen` statt `nein`. Tippfehler ‚§§ 45 Abs 5‘.
14. **Niedrig. Hausregeln.** `sechsMonate`, `meldeEnde`, `endabrechnungsEnde` verdrahten die Verschiebungsregel fest und nennen keine Gegenlesart mit `offen`. ‚Vorübergehend‘ und ‚zwingende berufliche Gründe‘ sind Wertungen, stehen aber als `Bool` (im Fall `WohnbauLeerstand` ‚Tatsache‘ genannt).
15. **Niedrig. Frage 3** nennt die Annahme nicht, dass nach dem TWFG 1991 gefördert wurde (für frühere Förderungen gilt § 25 Abs 5 nicht).
16. **Niedrig. Abschnittsübersicht der Vorbereitung.** § 17a ist als wirkungslos geführt, bestimmt aber über § 17 Abs 4 und § 25 Abs 2 und 3 mit (die Felddokumentation berücksichtigt das). § 32 betrifft die Rückzahlungsbedingungen bestehender Kredite, nicht Gewährung oder Organisation; die angegebene Begründung passt nicht.

## Geprüft und in Ordnung

* Grenztage: Androhung 2. März 2026 (2. September noch kein Grund, 3. September Kündigung), Wochenende 5./7. September, acht Jahre (Jahrestag nein, Folgetag ja), fünf Jahre nach begünstigter Rückzahlung, zehn Jahre in § 33 und § 45 Abs 10, 18 Monate, Monatsfrist, fünf Jahre Hauptwohnsitz, 700 Cent, drei Monate, 25 v. H. strikt, 35 v. H. abgerundet, 240 Monate und 6 v. H.
* § 23 Abs 1 und 2 lit a, b, e bis h nach Wortlaut (außer Fund 10); Abs 6 nur bei Abs 1 lit a; § 11 Abs 5 und 6; § 24 Abs 1 lit a bis e für Förderungen nach dem TWFG 1991; § 25 Abs 2 mit `nichtGeregelt`; § 33 Abs 1 unter zehn Jahren `none`.
* Zitate der drei Module stimmen mit den Normtexten. Stichproben früherer Fassungen: § 9 Abs 4 und § 17 Abs 4 inhaltlich gleich (nur ‚Darlehen‘), § 25 Abs 5 Satz 2 früher anders, wie im Kopf beschrieben.
* Die §§ 22, 31 und 32 erneut gelesen: § 22 und § 31 ändern kein modelliertes Ergebnis (zu § 32 siehe Fund 16).
* Rechtsprechung: Die Volltextabfrage zur Kündigung ergab wieder genau 5 Ob 217/16x und 5 Ob 183/16x, beide zu Mietvertragsklauseln; eine dort sagt, dass § 23 die Kündigung von Förderungskrediten regelt. Eine zusätzliche Volltextabfrage zum Veräußerungsverbot ergab nur Entscheidungen von 1985 und 1988, also vor dem TWFG 1991 (nicht gelesen).

## Erledigung

| Fund | Ergebnis |
|---|---|
| 1 | Behoben: `.vorwohnung` nimmt Bezugstag und Ausnahme nach § 18 Abs 3 auf; erst nach sechs Monaten ab Bezug (`vorwohnung_eigentum`, `vorwohnung_miete_gekuendigt`). |
| 2 | Behoben: Frage und Befund nennen den Aufwand für die angemessene Nutzfläche nach Abzug anderer Zuschüsse. |
| 3 | Behoben: `dringendeSozialeGruende` (§ 17 Abs 6); `persoenlich` ist eine Wertung. |
| 4 | Behoben: `zuschussEinzustellen` gibt für frühere Förderungen `none`. |
| 5 | Kopf berichtigt (Beurteilungstag); der Übergang für vor 2021 eingetretene Gründe steht unter ‚Nicht modelliert‘. |
| 6 | Behoben: Die Sperre des § 33 Abs 2 gilt auch für frühere Förderungen. |
| 7 | Behoben: Aussetzung höchstens 180 Monate. |
| 8 | Behoben: Anteil am Mindestanteil, ‚insgesamt‘ als Bruch, Lit b nur Eigentumswohnung oder Eigenheim. |
| 9 | Behoben: Für Erwerb und Vergrößerung von Wohnhäusern und Wohnheimen `none`; beide Lesarten im Kopf. |
| 10 | Behoben: Anträge und Urkunden in einem Tag; eine Erstreckung verkürzt nicht. |
| 11 | Behoben: `spaetestensEinzustellen` gibt nach der Tilgung `ja`, sonst `none`; `faelligstellungAbsehen` bildet Abs 6 ab. |
| 12 | Befund neu gefasst. |
| 13 | Feld `gefoerdert` umfasst § 45 Abs 5; Aufwand 0 ergibt `nein`; Tippfehler behoben. |
| 14 | Behoben: Ende zwischen rechnerischem und verschobenem Tag (`offen`); ‚vorübergehend‘ und ‚zwingende berufliche Gründe‘ sind Wertungen. |
| 15 | Annahme ergänzt. |
| 16 | Abschnittsübersicht der Vorbereitung berichtigt. |
