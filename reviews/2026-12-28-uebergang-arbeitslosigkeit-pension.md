# Review 28. 12. 2026: ÜHG §§ 1, 3, 6 und SUG §§ 1, 1a, 2, 4, 5, 7 (mit Fragen)

Geprüft nur gegen die gespeicherten Gesamtfassungen; kein Build, keine Entscheidung gelesen. Pfade unter `AustrianLawLean/`.

## Befunde

### Klasse 1 (falsches Ergebnis oder falsches Zitat)
1. **1** · `SUG/Anspruch.lean` `anspruch`, Z. 160 · Art V Abs 30: „nur auf Dienstnehmer anzuwenden, die ihren Anspruch … vor dem 1. Jänner 2036 geltend machen“ · Kein Antragstag; Beendigung 2036 oder später ergibt `ja`. Fehlt auch in Befunden („bleibt die Grenze“, `zusatz_2036`) und „Nicht modelliert“.
2. **1** · `UeberbrG/Anspruch.lean` `anspruch`, `Fakten` · § 1 Abs 1: „für die Zeit, während der er das Arbeitslosengeld erhalten würde“ (mit § 2 Abs 1: AlVG ab § 7) · Arbeitslosigkeit, Arbeitsfähigkeit, Arbeitswilligkeit, Anwartschaft sind weder Eingabe noch ausgewiesene Annahme; wer sofort eine neue Stelle hat, erhält `ja`. „Nicht modelliert“ nennt nur „Höhe und Dauer“; Frage `frage_ueberbrueckung_antrag` sagt „Ja“.
3. **1** · `UeberbrG` `anspruch` / `weg` · § 1 Abs 1 „Scheidet ein Bundesbediensteter … aus“, § 6 nur Fonds/Stiftung/Anstalt und Landeslehrer · `Fakten` kennt den Dienstgeber nicht, `weg` ist nicht angeschlossen; `.sonst` kann `ja` erhalten.
4. **1** · `SUG` `gebuehrtAm` (Z. 209) und Kopfzitat § 4 Abs 1 · „bis zum Anfall einer Pension [geminderte Arbeitsfähigkeit, ausgenommen Knappschaftspension, Erwerbsunfähigkeit] bzw. bis zur **Erfüllung der Anspruchsvoraussetzungen** für eine Pension … des Alters – ausgenommen den Knappschaftssold“ · Nur `pensionstag` als „Anfall“; bei Alterspension zählt nicht der Anfall. Das Zitat bricht mit „[…]“ vor diesem zweiten Zweig ab.
5. **1** · `SUG` Kopf, „Geltungsbeginn“ · Beachte zu § 1 und Art V Abs 25: „für **Zeitraume** nach Ablauf“ (so im RIS-Text) · Zitiert als „Zeiträume“, nicht wörtlich.
6. **1** · `SUG` `vollendungsDatum`/`anspruch`, Beispiel Z. 185 · „im Zeitpunkt der Beendigung … vollendet“ · Geburt 1. 7. 1970, Ende 31. 3. 2023: `nein`, obwohl der Kommentar Z. 181 selbst sagt, das Jahr sei mit Ablauf des 31. 3. vollendet (Dienstende mit Tagesende fällt dann zusammen). Die Gegenlesart (Vollendung erst am Ende des Geburtstags, so der Hinweis in `Grundlagen/Lebensalter.lean` zu VwGH 84/03/0354, von mir nicht gelesen) kippt auch den 1. 4. Beides ist offen, nicht fest `ja`/`nein`.

### Klasse 2 (Prosa falsch oder weiter als der Beweis)
7. **2** · `SUG` `Fakten.vermittelbar` (Z. 154) · „keine zumutbare Beschäftigung vermitteln kann“ · `vermittelbar = ja` bedeutet „NICHT vermittelbar“; der Name sagt das Gegenteil (ebenso Befund „Vermittelbarkeit“). Umbenennen, etwa `keineBeschaeftigungVermittelbar`.
8. **2** · `SUG` Befund `feststehend_schlaegt_offen` · Prosa: Alter, Knappschaftszeit, Wartezeit, allgemein · Der Satz beweist nur ein Beispiel zum Alter; vor 2011 gilt die Aussage zudem nicht.
9. **2** · `UeberbrG` Befunde · „`feststehend_schlaegt_offen`“ und „`sonst_nicht_geregelt`“ gibt es nicht (ein `example`; `nichtGeregelt_nur_sonst`). `anspruch_nein_ohne_ausnahme` und `endet_mit_alvg_anspruch` verschweigen in der Prosa die Bedingung „Ausscheiden ab 2013“ (davor `offen`).
10. **2** · `UeberbrG` „Rechtsprechung“ · „das Bundesgesetz gleichen Namens … (§ 16 Abs 1 lit m AlVG)“ sei nicht vom ÜHG zu trennen · lit m nennt BGBl. Nr. 174/1963, das **ist** das ÜHG. Zudem „Nicht abgefragt“ neben einer Trefferzahl.
11. **2** · `UeberbrG` „Nicht modelliert“, letzter Punkt · Die Fassungen 2013 bis 2025 seien „im Text der Übergangsbestimmungen wörtlich enthalten“ · §§ 13 bis 16 nennen nur Inkrafttreten, kein Wortlaut; nach Fassungen von § 1 (§§ 11, 12: Altrecht für Karenz(urlaubs)hilfe) fehlt jeder Hinweis.
12. **2** · `UeberbrG` `ohne_antrag_offen` und Frage 2 · „Der Text nennt keine Antragsfrist“ · § 2 Abs 1 wendet das AlVG an (Ausnahmen §§ 1 bis 6, 45 …), also auch dessen Regeln zu Geltendmachung und Beginn; der Hinweis fehlt.
13. **2** · `SUG` `kvSatz` · § 7 Abs 1 Z 2: „7,45 vH“ ohne Jahresgrenze · Docstring „Vor 2005 steht im Text kein Satz“ ist falsch. Kopf „kein Ersatzsatz“ ist falsch: Tritt Abs 4 außer Kraft, gilt wieder Abs 1 Z 2. `abs4Gilt := false` vermengt „unbekannt“ und „außer Kraft“.
14. **2** · `SUG` Befund `zahlbarWaehrendKuendigungsentschaedigung` und Frage 5 · § 2 Satz 2 nennt auch die Ersatzleistung für Urlaubsentgelt · Die Funktion ist nur `!ruht` (Scheinmodell); „mit dem Anspruch dem Grunde nach“ steht nicht im Code.
15. **2** · `SUG` Befund `jahresBetrag` · „bei gleichbleibender Leistung 14 Zahlungen“ · Bewiesen nur für 100 000 Cent (`example`).
16. **2** · `SUG` Frage `frage_sug_altersgrenze_2024` · Die Frage nennt weder 10 Jahre/60 Monate, Wartezeit noch Arbeitsfähigkeit, -willigkeit; die Antwort behauptet „Knappschaftszeiten sind erfüllt“. „Ich finde keine“ ist nicht „das AMS kann trotz Förderung nicht vermitteln“.
17. **2** · `SUG` `zusatzMonate`, `gebuehrtAm` · Jahr der Beendigung (statt des Antrags) für die Grenze und „am Anfallstag nicht mehr“ sind Lesarten ohne `offen` und ohne Satz zum Unterschied; die erste fehlt im Kopf als Wahl.

### Klasse 3 (fehlende Bedingung oder fehlender Eintrag „Nicht modelliert“)
18. **3** · `SUG` · § 3 (Ausschluss von AlV-Leistungen) steht im Kopfzitat, ist weder modelliert noch als nicht modelliert genannt.
19. **3** · `SUG` · § 13 (AlVG §§ 7 bis 12, 21a, 22, 39a, 49 sinngemäß) fehlt ganz.
20. **3** · `SUG` · § 7 Abs 3 (Einbehalt in Höhe des Pensionistenbeitrags) und § 18 Abs 3 (6 vH Einbehalt) fehlen; beide mindern die Auszahlung.
21. **3** · `SUG` `zehnJahreKnappschaft` · Z 2 verlangt Betriebe, die am Standort eine produktionstechnische Einheit nach § 34 ArbVG bilden; weder Feld noch Liste nennt das.
22. **3** · `UeberbrG` „Nicht modelliert“ · § 2 Abs 3 (Zuschläge und Zuschüsse) fehlt.

### Klasse 4 (Formulierung)
23. **4** · `SUG` Docstring `vollendungsDatum` („wenn der Geburtstag, das 52. Lebensjahr … erreicht sind“) ist kein verständlicher Satz; die Funktion liefert ein Datum.
24. **4** · `SUG` die `example` Z. 179 und Z. 188 sind identisch; der Kommentar „am Tag selbst passt sie“ hat dort kein Beispiel (nur `beispiel`).
25. **4** · Fragen `frage_sug_jahresbetrag`: „Ja:“ auf eine Wie-viel-Frage.

## Eigene Antworten
- (a) Von der AlV-Pflicht nach § 1 Abs 2 lit a/b AlVG ausgenommener Bundesbediensteter (oder § 6), Ausscheiden ohne laufenden Ruhe-/Versorgungsbezug, Antrag, für die Zeit eines gedachten Arbeitslosengelds; Ende nach § 3 mit AlVG-Anspruch.
- (b) AMS kann nicht vermitteln; 52 plus § 1a bei Dienstende; 10 Jahre Knappschaftsbetrieb und 60 Monate Anlage 9/10; arbeitsfähig, -willig, -los; Wartezeit am Monatsersten danach; Fassung ab 2011 (Beachte: nach Zuerkennungszeitraum); Antrag vor 2036 (Art V Abs 30).
- (c) Grundsatz 7,45 vH (Abs 1 Z 2); abweichend 2005 bis 2007 7,5 und ab 2008 7,65 vH (Abs 4), solange Abs 4 nicht durch Verordnung nach § 675 Abs 3 ASVG außer Kraft ist.
- (d) Geburt 1. 7. 1970: 2023 (52 J 9 M) frühestens 1. 4. 2023 (31. 3. je nach Vollendungsregel strittig); 2024 (53 J 6 M) 1. 1. 2024.

## Quellen geprüft
`4-uebrg-gesamt.html.txt`, `3-sug-gesamt.html.txt` (ganz); `7-sug-par5-fassung.html(.txt)` (nur NOR40124850, bestätigt); die drei Lean-Dateien; Ausschnitte aus `Grundlagen/Datum.lean`, `Grundlagen/Lebensalter.lean`, `AlVG/Ruhen.lean`. Trefferzahlen zur Rechtsprechung nicht geprüft.
