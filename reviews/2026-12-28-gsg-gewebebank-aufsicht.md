# Review: Gewebesicherheitsgesetz, Gewebebank, Vereinbarungen, Aufsicht, Anwender (§§ 8, 9, 11, 12, 15, 15a, 19, 26 bis 28, 31 bis 33, 35, 37, 37a), 28. 12. 2026

Geprüft: `GSG/Gewebebank.lean`, `GSG/Vereinbarungen.lean`, `GSG/Aufsicht.lean`, `GSG/Anwender.lean`, die Änderung an `GSG/Strafen.lean`
und `Fragen/Gewebebank.lean`. Zuerst wurden Gesetzestexte, Fragen und Randtage für sich gelesen, dann die Modelle. Nicht mit Lean
nachgerechnet; die Ergebnisse folgen aus den Definitionen. Die Zitate in „…“ der neuen Module stehen wörtlich im Text. Kein Mensch hat die
rechtliche Richtigkeit geprüft.

## Klasse 1: falsches Ergebnis

1. **`Gewebebank.verarbeitenGedeckt`.** Die Funktion wirft Verarbeiten, Lagern und Verteilen zusammen. § 11 Abs 3a: die Verteilung kann
   einem Betrieb ohne Bewilligung übertragen werden; `.unbewilligteGewebebank` gibt trotzdem `some false`, im Widerspruch zu
   `uebertragungGedeckt … true = .ja`. § 8 Abs 1 Satz 2 verlangt die Genehmigung nur für anzuwendende Verarbeitungsverfahren;
   `.bewilligteGewebebank _ false` verbietet auch bloßes Lagern. Der Befund „eine Ausnahme außerhalb ihres Paragraphen“ ist damit
   unvollständig. Vorschlag: Tätigkeit als Eingabe (Verfahrensgenehmigung nur beim Verarbeiten), Beauftragung zur Verteilung als Ausgang.
2. **`Aufsicht.altbankWeiterbetrieb`, `none` (Antrag nicht gestellt).** § 37 Abs 1 gibt sechs Monate; die Funktion hat keinen Stichtag und sagt
   auch für eine Bank, die im April 2008 noch innerhalb der Frist ist, `nein`. Abs 2 regelt nur die Zeit nach dem Antrag, die Untersagung
   (Abs 4) erst die Versäumung. Vorschlag: Stichtag als Eingabe, ohne Antrag bis zum Fristende `offen`.
3. **`Aufsicht.entziehungPflicht` und `verantwortlicheUntersagbar`, Strafen vor dem 20. 3. 2008.** `entziehungPflicht ⟨2009,1,1⟩` mit zwei
   Abs-2-Strafen aus 2006 und 2007 gibt `ja`; `Strafen.entziehungZurZeit` gibt für dieselbe unmögliche Eingabe `none`. Vorschlag: dieselbe
   Schranke.
4. **`Aufsicht.vorlaeufigeUntersagung`, Fristende am freien Tag.** Die gesetzte Frist wird mit `Datum.lt` verglichen. Endet sie am Samstag,
   9. 5. 2026, ist am Montag, 11. 5., nach § 33 Abs 2 AVG noch nicht abgelaufen; die Funktion gibt `true`. Vorschlag: Fristende über den
   Baustein mit Kalender, Ergebnis `Wertung`.

## Klasse 2: Aussage weiter als Text oder Beweis

5. **`Anwender.meldung`, `frage_meldung_direktverwendung`, `direktverwendung_zwei_empfaenger`.** § 32 Abs 2 letzter Satz: die Meldung an das
   Bundesamt ist „vom Anwender“ zu erstatten (§ 2 Z 18: Krankenanstalten und freiberufliche Ärzte). Das Modell lädt sie jeder Ärztin auf, auch
   der angestellten, und gibt für die Krankenanstalt (`arztOderZahnarzt = false`) `none`. Vorschlag: Eingabe „ist Anwender“, getrennt vom
   Arztberuf; in der Antwort sagen, wer das Bundesamt informiert. Ebenso `frage_dreissig_jahre`: die Pflicht trifft den Anwender.
6. **`Gewebebank.verwendbarkeit`, `eignung = some false`.** Ausgang `warten` heißt laut Docstring „Noch nicht: Das Ergebnis der
   Eignungsprüfung liegt nicht vor“. Es liegt vor und ist negativ; nach § 12 Abs 7 wird nicht verarbeitet. Vorschlag: eigener Ausgang
   „nicht verarbeiten oder lagern“ (ohne Verwerfungsanordnung).

## Klasse 3: fehlende Bedingung oder Lücke

7. **`Gewebebank.entgegennahmeZulaessig`, Drittstaatslieferant.** Eine Entnahmeeinrichtung in einem Drittstaat fällt unter `.andere` und gibt
   `some false`, obwohl §§ 11 Abs 7 und 9 und 12 Abs 1 die Einfuhr von solchen Lieferanten (§ 2 Z 38) voraussetzen und `frage_notfall_import`
   sie bejaht. Der Wortlaut des § 12 Abs 3 nennt sie nicht; das ist eine Wortlautfrage. Vorschlag: eigener Fall mit `offen`, im Kopf nennen.
8. **`Gewebebank.codeAngebracht`.** § 15a Abs 5 Satz 2 (unlöschbar und dauerhaft) fehlt: ein abwischbares Etikett gilt als genügend.
9. **`Aufsicht.sperreWirkt`.** Der Widerruf (§ 27 Abs 5) ist keine Eingabe; eine widerrufene Sperre mit rechtzeitigem Bescheid wirkt im
   Modell für immer. Vorschlag: Tag des Widerrufs als Eingabe oder unter ‚Nicht modelliert‘ und im Ergebnis nennen.
10. **§§ 17, 36a, 40 Abs 3 ohne Modell und ohne Nennung.** § 17 wird wegen fehlender Tagesfrist als wirkungslos geführt, hat aber
    Empfängerregeln wie der modellierte § 32 Abs 2 (Abs 1 Z 1 und 2: ‚beeinflussen können‘ an das Bundesamt, ‚zurückgeführt werden können‘
    an die liefernde Stelle; Abs 2, 5, 6). § 36a Abs 1 (zehn Arbeitstage) und § 40 Abs 3 (7. April 2009, dann alle drei Jahre) enthalten
    Fristen. Vorschlag: § 17 modellieren; alle drei mindestens unter ‚Nicht modelliert‘.

## Klasse 4: Prosa

11. `standardsGleichwertig`, `einmaligeEinfuhrVerwendbar`, `weitergabeZulaessig` geben ihre Eingabe zurück (bis auf den Stichtag). Als
    ausgewiesen kennzeichnen oder streichen.
12. `GSG/Strafen.lean`, ‚Nicht modelliert‘: § 28 Abs 1 Z 1, 2 und Abs 2 stehen noch als nicht modelliert, sind aber in `GSG/Aufsicht.lean`.
13. `frage_zwei_strafen` nennt die Annahmen nicht: rechtskräftig und gegen den Inhaber verhängt (§ 28 Abs 1 Z 4).
14. `GSG/Aufsicht.lean`, Befunde: „Der Entzug verlangt nur …“ widerspricht dem Halbsatz über die Strafgründe; „nur“ streichen. Der Satz zum
    freien Tag bei der Sperre ist in keinem Theorem belegt (`sperre_ohne_bescheid` hat kein `offen`-Beispiel).

## Ohne Befund

Zählweise § 9 Abs 2; Randtage zu §§ 11 Abs 8, 26 Abs 1 und 1a, 27 Abs 2 (2. 3. / 16. 3. / 17. 3. 2026), 32 Abs 1, 37a Abs 2 (29. 10. 2021);
`abs3Rahmen`; die früheren Fassungen des § 32 (2008 ohne Dauer und Z 7) und § 26 (2009 ohne Abs 1a). Stichproben der Rechtsprechung: die
gespeicherten Trefferlisten stimmen mit den Angaben im Modulkopf überein; BVwG W127 2219259-1 ist richtig wiedergegeben.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | `taetigkeitGedeckt` mit Tätigkeit und beauftragtem Betrieb (§ 11 Abs 3a ab 16. Juli 2009); Genehmigung nur beim Verarbeiten; Befund ergänzt. |
| 2 | `altbankWeiterbetrieb` mit Stichtag; vor dem Antrag in der Sechsmonatsfrist `offen`. |
| 3 | `entziehungPflicht` und `verantwortlicheUntersagbar` geben bei Strafen vor dem 20. März 2008 `none`. |
| 4 | `vorlaeufigeUntersagung` ist eine `Wertung`; an einem freien Tag `offen`. |
| 5 | `meldung` trennt Arzt oder Zahnarzt (Satz 1) und Anwender (Satz 2); Frage und Befund angepasst. |
| 6 | Eigener Ausgang `nichtZuVerarbeiten`. |
| 7 | Herkunft `drittstaatslieferant` mit `offen`; als Wortlautfrage genannt. |
| 8 | `codeAngebracht` verlangt ‚unlöschbar und dauerhaft‘. |
| 9 | `sperreWirkt` hat den Tag des Widerrufs. |
| 10 | §§ 17, 17a, 36a und 40 in `GSG/Anwender.lean` unter ‚Nicht modelliert‘ genannt. |
| 11 | Die Identitäten `standardsGleichwertig` und `weitergabeZulaessig` entfernt; `einmaligeEinfuhrErlaubt` liest jetzt auch, ob die Einfuhr einmalig war. |
| 12 | ‚Nicht modelliert‘ in `GSG/Strafen.lean` berichtigt. |
| 13 | Annahmen in der Frage ergänzt. |
| 14 | Befund neu gefasst; Satz für das Fristende an einem Samstag ergänzt (`sperre_ohne_bescheid`). |
