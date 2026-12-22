# Review HeizKG Paket 2 (`fd215068..HEAD`, 3f1908b4)

Stellen aus dem Branch `heizkg-2`. Nichts gebaut, nichts geändert. Zeilen sind Zeilen der Definition. `HK/` = `AustrianLawLean/HeizKG/`.

## Befunde

1. **Klasse 1**, § 25 Abs 2 Satz 2 (`p25/abs2/satz2`, `p25/abs2/satz1`), `HK/Verfahren.lean:168`: `kompetenz` liefert für jede Angelegenheit ‚Bezirksgericht … (außer Streitsachen)‘, im Beispiel für die Leopoldstadt. § 25 Abs 2 Satz 2 wendet aber § 39 MRG sinngemäß an: In Gemeinden mit Schlichtungsstelle (Wien) ist zuerst diese anzurufen (RS0132061 im Modulkopf setzt das voraus). Satz 2 ist nur `@nicht-modelliert`. Richtig wäre eine Eingabe ‚Gemeinde mit Schlichtungsstelle‘ mit Ergebnis Schlichtungsstelle (mit der Ausnahme aus RS0132061 für Z 8 und 8a gegen den Verwalter).

2. **Klasse 1**, § 10 Abs 2 mit § 12 (`p10/abs2`, `p12`), `HK/Aufteilung.lean:270` und `:288`: Bei `arbeitspreisFall` darf der Verbrauchsanteil bis 100 vH betragen, und `aufteilung` wendet ihn auf die ganzen Energiekosten an (Beispiel: 90). § 10 Abs 2 verlangt den Satz nur vom Arbeitspreis; Grundpreis und Messpreis sind nach § 12 nach Nutzfläche aufzuteilen. Richtig wäre: den Prozentsatz auf den Arbeitspreis anwenden (`Erfassung.arbeitspreisTeilung`) und den Grundpreis in den Flächentopf legen, oder den Fall in `verbrauchsprozent` offen lassen.

3. **Klasse 2**, § 29 Abs 10 und 1e (`p29/abs10`), `HK/Aufteilung.lean:288` gegen `HK/Uebergang.lean:246`: Zwei Antworten auf dieselbe Frage. `aufteilungsrecht` sagt für Perioden ab 5. 6. bis 30. 12. 2021 und für übergreifende `offen`, `Erfassung.anteilPruefen`/`trennverfahren` folgen dem; `verbrauchsprozent` und `trennungsprozent` geben für dieselben Perioden fest die letzten Grundsätze (nur `neuePeriode`, zweite Rechnung neben der einen Quelle). Ebenso fragen sie § 29 Abs 3 (letzte Abrechnung vor 1993, `altGrundsatz`) nicht. Richtig wäre eine Regel aus `Uebergang` für beide, mit derselben Lesart von ‚insoweit‘.

4. **Klasse 2**, § 24b, § 18 Abs 2 bis 5 und Abs 1 Z 1a, 8, 15, § 23 Abs 2 bis 4 jeweils Satz 2, `HK/AbrechnungInfo.lean:224–349`, `HK/Ausgleich.lean:234`: Diese Funktionen haben keinen Zeitparameter und geben für jede alte Periode das neue Recht. Die Vorfassung des § 18 (`NOR12078890`) kennt weder Preise noch Abs 4 und 5, und Abs 3 verlangte Einsicht oder Ausfertigung nur auf Verlangen binnen einem Monat, ohne Ausnahme nach § 24b (`eigentuemerMussUebermitteln` ist dort falsch); die Vorfassung des § 23 hatte keine Regel über verbrauchsunabhängige Monatsanteile. Der Paketbericht nennt als verglichen nur §§ 17, 21, 22, 23 alter Abs 2. Richtig wäre Periodenbeginn und -ende (`abrechnungsrecht`) als Eingabe.

5. **Klasse 2**, § 29 Abs 1e Maßgabe (`p29/abs1e/satz2`), `HK/Verfahren.lean:186`: `neuesVerfahrensrecht` wird von keiner Funktion benützt (tote Funktion); `kompetenz`, `antragsberechtigt`, `beiziehung`, `hemmt` antworten ohne Zeitpunkt, obwohl die neue Fassung für am 5. 6. 2021 anhängige Verfahren nicht gilt (Befund ‚Annahme 1‘ steht nur in der Prosa). Richtig wäre der Anhängigkeitstag als Eingabe oder die Weiche wenigstens an `hemmung`.

6. **Klasse 2**, § 17 Abs 3 Satz 2 Vorfassung (`p17/abs3/satz1-2`), `HK/Abrechnung.lean:248`: Für eine sicher alte Periode mit Bevorratung ist das Ergebnis `offen`, auch wenn die Kosten überwiegend einer anderen Periode zuzuordnen sind. Die Vorfassung (`NOR12078889`) kannte nur ‚darf‘. Richtig wäre: bei `.vorfassung` nach `ueberwiegendAndere` entscheiden, `offen` nur bei `.offen`.

7. **Klasse 2**, § 25 Abs 3 Satz 3 und RS0113451 (`p25/abs3/satz3`), `HK/Verfahren.lean` `parteistellung`: Für den beigezogenen gewerbsmäßigen Versorger (Z 1, 4, 5) kommt `some false`. Weder Satz 3 noch der Rechtssatz (nur Verwalter und Abrechnungsunternehmen) sagt das (Umkehrschluss). Richtig wäre `none`.

8. **Klasse 2**, § 29 Abs 2 (`p29/abs2`), `HK/Uebergang.lean:235`, `:246`: `altfall` (Beginn vor 1. 10. 1992) ergibt `.vorfassung`, also Anwendung der Fassung ab Oktober 1992. Nach Abs 2 gilt das Gesetz dort nur, soweit Abs 3 ff das anordnen. Richtig wäre `.offen` oder ein eigenes ‚nicht anwendbar‘; `periodenlage_beispiele` unterscheidet `altfall`, keine Regel nutzt den Unterschied.

9. **Klasse 2**, § 29 Abs 8 mit Abs 1a (`p29/abs8`), `HK/Uebergang.lean:316`: Bei Versorgung nach § 4 Abs 2 kommt `.ja` für jede Periode, auch für eine von 1992/93. Abs 8 (BGBl. Nr. 800/1993) gilt erst seit 1. 1. 1994 (`inKraftAb .fassung1993` wird nicht gefragt). Richtig wäre davor `offen`.

10. **Klasse 2**, § 25 Abs 4 mit § 21 Abs 6, `HK/Abrechnung.lean:380`: Die Hemmung prüft `anhaengig ≤ basis` mit dem rechnerischen Fristende. Periode 2027: `basis` ist Sonntag 31. 12. 2028, die Frist läuft bis Dienstag 2. 1. 2029; ein an diesem Tag anhängig gemachtes Verfahren hemmt im Modell nicht. Richtig wäre der Vergleich mit dem verschobenen Ende (§ 903 ABGB).

11. **Klasse 2**, § 17 Abs 1 (`p17/abs1/satz2`), `HK/Abrechnung.lean:224`: `rechtzeitig` ist `.nein`, wenn die Auflage nicht nach dem letzten Periodentag beginnt (auch am letzten Tag, vorher `true`). Das Gesetz sagt nur ‚spätestens‘; eine zu frühe Abrechnung ist nicht ‚verspätet‘. Richtig wäre `.offen` oder `.ja` und jedenfalls eine Zeile in der Änderungstabelle.

12. **Klasse 2**, Art. 32 Z 14 (`art32/z14`), `HK/Uebergang.lean:404`: Dritte Rechnung derselben Regel neben `MRG.Uebergang1997.bestimmungenAnzuwenden` (nennt § 25 HeizKG ausdrücklich, Ergebnis `.ungeregelt`) und `WGG.UebergangNovellen.entscheidung1997 .heizkg25` (`.nichtGeregelt`); hier `Bool`, also ‚nicht anwendbar‘ vor dem Stichtag. Richtig wäre die vorhandene Funktion benützen oder eine Brücke mit dreiwertigem Ergebnis.

13. **Klasse 4**, `site/befunde.md:84`: ‚immer der Standard von 70 vH‘ und ‚was immer vereinbart wird: der Verbrauchsanteil bleibt zwischen 55 und 85 vH‘ sind jetzt falsch (Ausspruch: 0 vH; Perioden vor 31. 12. 2021: letzte Grundsätze oder unbekannt; Arbeitspreis bis 100). Richtig wäre derselbe Vorbehalt wie im Modulkopf von `Aufteilung`.

14. **Klasse 4**, veraltete ‚nicht modelliert‘-Sätze: `Faelle/Heizkostenabrechnung.lean:71` (§ 18 und § 25 sind jetzt modelliert; richtig: ‚rechnet der Fall nicht‘) und `HK/Aufteilung.lean:121` (§ 13 Abs 1 Z 3 steht nun in `flaechenSchluessel`).

15. **Klasse 4**, `HK/Verfahren.lean` Modulkopf, Spannung zu RS0116552: ‚Ob der Rechtssatz aus der Zeit vor Z 8a stammt, ist hier nicht nachgeprüft‘. Er stammt vom 9. 4. 2002 (5Ob66/02w, Normen ohne Z 8a); Z 8a steht schon in `NOR40105115` (ab 1. 4. 2009, BGBl. I Nr. 25/2009). Richtig wäre: zur Fassung ohne Z 8a ergangen, für die geltende Fassung überholt; kein Widerspruch zum geltenden Text.

16. **Klasse 4**, Tabelle ‚Geänderte Ergebnisse‘ unvollständig: (a) `rechtzeitig` am letzten Periodentag `true` → `.nein`; (b) `nachforderungInFrist` am letzten Periodentag `true` → `offen` (Tabelle sagt nur ‚vor Periodenende `false`‘); (c) `Ausstattung.unwirtschaftlich` bei Entscheidung vor 5. 6. 2021 und Messkosten über Energiekosten `.ja` → sonstige Wertung; (d) Fristen und `genehmigung`, die am Karfreitag hängen, jetzt `offen` (Zeile nennt nur das Rücken).

17. **Klasse 4**, `Fragen/Heizkosten.lean`: ‚nach einem gerichtlichen Ausspruch nach § 5 Abs 2‘ ohne Erklärung; verständlicher wäre ‚wenn das Gericht ausgesprochen hat, dass die Messung untauglich oder unwirtschaftlich ist (§ 5 Abs 2)‘.

## Zusatzfragen

**1. Übergangsrecht**

| Bestimmung | Text | Modellwert | Urteil |
|---|---|---|---|
| Abs 1 | 1. 10. 1992; § 26: 30. 12. 1992; § 27 Z 2 nach Z 3 | ebenso, § 27 Z 2 `none` | richtig |
| Abs 1a | 1. 1. 1994 | 1. 1. 1994 | Datum richtig, bei Abs 8 nicht gefragt (Befund 9) |
| Abs 1b | 1. 1. 2002 | 1. 1. 2002 | richtig |
| Abs 1c | Perioden, die nach dem 30. 6. 2002 beginnen | `lt 30.6. beginn` | richtig, beide Grenztage |
| Abs 1d | Tag nach Kundmachung bis 31. 12. 2020 | 6. 5. 2020 bis 31. 12. 2020, am Periodenende gemessen | Daten richtig; ‚Periodenende‘ ist Annahme (in `Erfassung` offengelegt) |
| Abs 1e | Ablauf des Kundmachungstags | 5. 6. 2021 | richtig |
| Abs 1e Maßgabe | nicht auf anhängige Verfahren | ab 5. 6. neu, 4. 6. alt | richtig gerechnet, nirgends benützt (Befund 5) |
| Abs 1f | dto. BGBl. I 22/2023 | 23. 3. 2023, Tag der Übersendung | richtig (`NOR40234277` endet 22. 3. 2023; die Erklärung der Methode und Abs 1a fehlen dort wirklich) |
| Abs 2 | Beginn vor 1. 10. 1992: nur nach Abs 3 ff | `altfall` → Vorfassung | falsch (Befund 8) |
| Abs 3 | Ende vor 1. 1. 1994; Gericht geht vor | `lt 1.1.1994`, `gerichtlich.or` | richtig |
| Abs 4 | Ende nach 31. 12. 1993 | `lt 31.12.1993 ende` | richtig |
| Abs 5 | ab der Periode der Antragstellung | `antrag ≤ beginn` | richtig |
| Abs 6 | § 5 Abs 2 auch für alte Schlüssel | Ausspruch ergibt 0 unabhängig vom Schlüssel | richtig |
| Abs 7 | alle schriftlich, frühestens 1. 1. 1994 | Beginn ≥ 1994 ja, Ende < 1994 nein, sonst offen | richtig |
| Abs 8 | ohne Vereinbarung | immer ja | Zeit fehlt (Befund 9) |
| Abs 9 | vor 1. 1. 1993 gelegt | `lt 1.1.1993` | richtig |
| Abs 10 | Beginn vor 31. 12. 2021 | 30. 12. alt, 31. 12. neu | Grenze richtig, zwei Anwendungen (Befund 3) |
| Art 9 Z 9 | am 1. 9. 1999 anhängig, Z 1 bis 3 | ebenso (Anhängigkeit ist Eingabe) | richtig |
| Art 9 Z 11 | alte Verträge ab Inkrafttreten | `inkraft ≤ stichtag` | richtig (Satz ohne Gehalt: `rfl`) |
| Art 10 § 2 | anhängige Verfahren erfasst, 113/2003 | nicht modelliert | vertretbar |
| Art 32 Z 14 | 2. Instanz nach 31. 12. 1997 | `lt`, `Bool` | Grenze richtig, Befund 12 |

Kundmachungstag = Vortag des RIS-Inkrafttretens: trägt für 1e und 1f (beide ‚mit Ablauf des Tages der Kundmachung‘); für 1d ist es der Tag nach der Kundmachung = 6. 5. 2020, also Kundmachung 5. 5., nicht am RIS nachgeprüft. Eine Quelle: die anderen Module öffnen die Daten aus `Uebergang` (keine zweiten Datumsliterale gefunden), aber Befunde 3, 4, 5, 12.

**2.** Abs 10 und 1e stehen nebeneinander; `aufteilungsrecht = .offen` ist ehrlich, die Folge in `Aufteilung` nicht (Befund 3). `kostenregime` mit `geltungNachAbs7`: `nein` → Regime des Rechtsverhältnisses, `offen` bleibt offen, `none`/`ja` → HeizKG: richtig (der Aufrufer muss den Altfall selbst angeben; `Abrechnung` und `Aufteilung` fragen ihn nicht, im Bericht offengelegt).

**3.** Ja: `verbrauchsprozent = some 0`, damit ist der Verbrauchstopf 0 und Energie- samt sonstigen Kosten gehen nach Fläche (`flaechenTopf`). Der Schlüssel Heizung/Warmwasser (`trennungsprozent`, § 9) bleibt davon unberührt und ändert bei gleichen Flächen nichts an der Summe. Ein Ausspruch nur für einen Teil (nur Raumwärme) ist nicht abbildbar. Kein Satz verbindet `Ausstattung.ausspruch = .nachFlaeche` mit dem Parameter.

**4.** Fristen: § 17 Abs 1 Handlung, ab Ablauf der Periode, 6 Monate, verschoben: richtig (Befund 11 zum Anfang). § 19 Abs 3 vier Wochen: Mindestdauer, keine Verschiebung: richtig. § 21 Abs 3 und 5: Zahlungsfristen, 2 Monate, verschoben: richtig. § 21 Abs 6: 1 Jahr ab Periodenende, verschoben, Hemmung: Befund 10. § 22: 4 Wochen und 3 Monate ab dem verschobenen Ende der § 24-Frist: vertretbar, als Lesart offengelegt. § 24: Einwendungsfrist als Frist für eine Erklärung, § 903 ABGB: richtig; die Fiktion selbst ist kein Zeitablauf, der verschoben würde, sondern folgt ihm. Nachgerechnet: 15. 1. 2028 ist Samstag → Montag 17. 1.; 30. 6. 2029 ist Samstag → Montag 2. 7.; 31. 12. 2027 ist Freitag. Vorbestehend und nicht durch das Paket: `genehmigung … none` liefert `.genehmigt` ohne Stichtag, also auch vor Fristablauf.

**5.** § 21 Abs 3: zwei Monate, spätestens ab Ende der § 17-Frist (`min`): richtig. Abs 4: mehr als 10 vH (genau 10 nicht), Bezug Vorauszahlungen (Annahme, Issue #61), 6 vH über Basiszinssatz, ab Folgetag: richtig. Abs 6 und § 25 Abs 4: Befund 10, sonst richtig (Z 8a hemmt nicht). § 22 Abs 1 und 2: richtig; Abs 3: genau 5 vH darf warten: richtig.

**6.** Zwölf Monate immer, sonst Grund als `Wertung`, 16 Monate einschließlich (1. 1. 2025 bis 30. 4. 2026 ja, 1. 5. nein), Vorfassung ohne Höchstdauer, übergreifend offen: richtig. Fenster 14/21 Tage beidseitig einschließlich: richtig.

**7.** Alle Ziffern 1 bis 15 samt 1a, 1b (zweigeteilt), 1c und Z 6 (dreigeteilt) sind als `Angabe` vorhanden; § 17 Abs 4/5 (12, 4, 2) stimmt. Vorfassungen liefern `offen`. Fernwärme: `offen` für die Abgabenerläuterung außerhalb großer Netze ist wegen der Satzstellung vertretbar; die Folge ist, dass jede sonst vollständige Information ohne Erläuterung `offen` ist.

**8.** Zwischenermittlung: nur Anspruch, Methode und Monatsanteile der unabhängigen Kosten; die Aufteilung des Verbrauchs nach Ablesung ist nicht gerechnet, nur die Zuordnung je Tag. Die Summe bleibt nicht exakt erhalten: beide Anteile werden abgerundet (`≤`, bis 1 Cent Rest; 100 000 bei 5/12: 41 666 + 58 333). Offengelegt, kein eigener Befund.

**9.** Antragsberechtigte stimmen mit Satz 1 und 4; Zuständigkeit: Befund 1; Hemmung Z 2, 3, 6, 8, 10: richtig; Säumnis Abs 7: richtig, Ladungsmangel `offen`. RS0116552: Befund 15.

**10.** Geänderte Fragen und Fall: Ergebnisse und Vorbehalte richtig und sichtbar (bis auf Befund 17; der Altfall nach § 29 Abs 7 ist in der Frage nicht erwähnt). Veraltet: Befunde 13 und 14. In MRG, WEG, WGG kein durch das Paket falsch gewordener Text gefunden (grep auf HeizKG).

**11.** Befund 16.

**12.** Umkehrschluss: Befund 7. Tote Parameter: `_vertragsschluss` (bewusst). Tote Funktion: Befund 5. Stille Voreinstellung des neuen Rechts: Befund 4. Zwei Antworten: Befunde 3, 12. Sätze ohne Gehalt (`rfl`): `altvertrag_unerheblich`, `abs8_ohne_vereinbarung`, `kompetenz_nur_aufgezaehlt` (spiegelt die Definition).

## Werkzeuge

* **stellen** (`HeizKG/*.lean --streng`): `143/143 Absätze, 302/302 Sätze zugeordnet; 0 Fehler, 0 Warnungen`. `@nicht-modelliert`: tragen, außer `p25/abs2/satz2` (Befund 1); `p29/abs6` steht zugleich als `@nicht-modelliert` (Uebergang) und `@key` (Aufteilung).
* **hinweise**: 0 Fehler, 1 Hinweis (`Verfahren.lean:110`, `zusatzheizung_beispiele`): begründet, `some false` ist der geregelte Fall. Befund 7 findet das Werkzeug nicht.
* **mutiere** (Bericht des Autors, nicht neu gelaufen): 1018 Mutanten, 916 gültig, 856 getötet, 60 überlebt laut Erstlauf; Nachlauf `fix.txt` hat als Überlebende nur `abstand` (2) und die Negation von `arbeitspreisFall` in der Untergrenze, alle gleichwertig. Keine unbehandelte Zeile gefunden.

## Satz für Satz

§ 16: in Ordnung. § 17: Befunde 6, 11. § 18: Befund 4. § 19: in Ordnung. § 21: Befund 10. § 22: in Ordnung. § 23: Befund 4. § 24: in Ordnung (vorbestehende Anmerkung bei Frage 4). § 24a: in Ordnung. § 24b: Befund 4. § 25: Befunde 1, 5, 7, 15. §§ 26 bis 28, 29a, 30: nur Kopf und Zuordnung, in Ordnung. § 29: Befunde 3, 5, 8, 9. Art 9, Art 10 § 2: in Ordnung. Art 32: Befund 12. §§ 3, 5, 10, 12, 13 (geänderte Stellen): Befunde 2, 3.

## Eigene Mutanten

Keine (Auftrag: nichts bauen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Übersetzung, Sätze durch Lean, Mutation, Gate, Seitenbau. §§ 20 und 24 nur gestreift. Vorfassungen von § 19 und § 24. Die übrigen neun Rechtssätze zu § 25 nicht einzeln am RIS-Dokument verglichen (nur RS0116552). Kundmachungstag von BGBl. I Nr. 35/2020.

## Behebung

1. Behoben: `Verfahren.kompetenz` fragt Schlichtungsstelle und vorherige Anhängigkeit (`MRG.Verfahren.gerichtsverfahrenEinleitbar`), Ausnahme RS0132061 nur gegen den Verwalter nach § 20 Abs 3 WEG bei Z 8 und 8a; Frage und Fall nennen die Schlichtungsstelle.
2. Behoben: `Erfassung.aufteilungArbeitspreis` wendet den Satz auf den Arbeitspreis an, Grund- und Messpreis nach Fläche; ohne getrennte Beträge `none`.
3. Behoben: `Uebergang.periodenSatz` ist die eine Quelle für `verbrauchsprozent` und `trennungsprozent`, samt § 29 Abs 3; bei offener Fassung nur gleiches Ergebnis.
4. Behoben: Periode als Eingabe, wo sich die Vorfassung unterscheidet (§ 18 Abs 1 Z 1a, 8, 15, Abs 3 bis 5, § 24b, § 23 Monatsanteile); sonst verglichen und im Docstring vermerkt. Die Pflicht der Vorfassung nach § 18 Abs 3 (auf Verlangen) wird nicht gerechnet (`none`).
5. Behoben: `antragsberechtigt` nimmt den Anhängigkeitstag (nur dort unterscheidet sich die Vorfassung: Abs 3 Satz 4).
6. Behoben: Vorfassung entscheidet nach `ueberwiegendAndere`.
7. Behoben: Versorger `none`.
8. Behoben: Beginn vor 1. 10. 1992 ist in beiden Regimen `offen`; die Aufteilung folgt dort Abs 3 und 10.
9. Behoben: Abs 8 vor dem 1. 1. 1994 `offen`.
10. Behoben: Die Hemmung vergleicht mit dem verschobenen Fristende.
11. Behoben: Auflage vor Periodenende `offen`.
12. Behoben: `art32Anwendung` ruft `MRG.Uebergang1997.bestimmungenAnzuwenden` auf.
13. Behoben: `site/befunde.md`.
14. Behoben: beide Sätze berichtigt.
15. Behoben: Spannung als überholt beschrieben.
16. Behoben: Tabelle ergänzt.
17. Behoben: Satz verständlich gefasst.

Zusatz (Frage 4): `genehmigung` hat einen Stichtag; vor Fristablauf `nochOffen`.
