# Semantisches Review vom 12. Dezember 2026: TabMG § 38, Handelsspanne von Preis zu Spanne (Branch-Stand)

Reviewer: ein frischer Agent ohne den Kontext des Autors (gleiche Modellfamilie; die GPT-Agenten waren nicht erreichbar). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` (Abschnitte 2 und 3,
Meldekriterien, Berichtsformat).

## Gegenstand

* `AustrianLawLean/TabMG/Handelsspanne.lean`: Abschnitt „Von Preis zu Spanne“ (`spanneAusKvp`, `satz_zigarette_320`, `stueck80`, `stueck_vorhanden`,
  `satz_zigarette_2026_12`, `spanne_vorhanden`, `spanne_nie_negativ`, `spanne_sinkt_mit_steuer`, `mindestspanne_monoton`,
  `spanne_fachgeschaeft_ge_verkaufsstelle`, `spanne_monoton_kvp`, `spanne_kvp_mindestens`, `mindestspanne_bindet_fach`,
  `mindestspanne_bindet_verkaufsstelle`, `schwelle_beispiele`, `kette_beispiele`, `steuererhoehung_senkt_spanne`) sowie die ergänzten Punkte in
  `## Befunde` und `## Nicht modelliert` im Kopf.
* `AustrianLawLean/Fragen/Genussmittelsteuern.lean`: `frage_spanne_schwelle`.

## Vorgehen und Ergebnis der Gegenrechnung

* `BEGRENZT_MAX=4G tools/begrenzt.sh lake build AustrianLawLean.TabMG.Handelsspanne AustrianLawLean.Fragen.Genussmittelsteuern --wfail`: grün.
* Wortlaut § 38 Abs 1 bis 7 TabMG 1996 (`NOR40273446`) und § 4 Abs 1 Z 1 TabStG 2022 (`NOR40273490`) gegen die Zitate im Dateikopf gelesen: stimmen.
* Eigene Rechnung in Python mit exakten Brüchen (unabhängig vom Lean-Code: Steuer je Stück = Größeres aus 32 % und 85,50 Euro je 1 000 und 98 % davon beim
  Durchschnittspreis 0,3126 Euro, aufgerundet auf 4 Nachkommastellen, Untergrenze 180 Euro je 1 000; Nettopreis = Preis · 5/6 − Steuer; Spanne = Größeres aus 53 % bzw.
  28,75 % vom Nettopreis und Mindestbetrag), Dezember 2026:
  * Fachgeschäft: erster Preis mit Spanne über 0,0369 Euro ist 0,3022 Euro je Stück; bis 0,3021 genau der Mindestbetrag. Stimmt mit
    `mindestspanne_bindet_fach` und `schwelle_beispiele`.
  * Verkaufsstelle: erster Preis über 0,020 Euro ist 0,3021; bis 0,3020 genau der Mindestbetrag. Stimmt.
  * Packung 6,04 Euro (0,3020 je Stück): beide Betriebsarten genau Mindestbetrag; 6,05 Euro (0,3025): Fachgeschäft 0,036985, Verkaufsstelle 0,020063 Euro,
    also je darüber. Die Zahlen `22191100000` und `12037625000` der Frage stimmen (Sechzigtausendstel von `u`).
  * Monotonie im Preis (Normallänge, Durchschnittspreis 0,3126): Scan über 0,0500 bis 0,9999 Euro je Stück in Schritten von 0,0001: kein Rücksprung, auch nicht
    bei 0,3010/0,3011 (Übergang Mindeststeuer/Normalsteuer).
  * Februar-2027-Effekt (Preis 0,425 Euro, Durchschnittspreis 0,3126 unverändert): Fachgeschäft 703 133 u bei 85,50 Euro und Mindestspanne 0,0369, 692 533 u bei
    87,50 Euro; Differenz 10 600 u = 0,00106 Euro = 53 % von 0,002 Euro. Stimmt mit Befund und `steuererhoehung_senkt_spanne`.
* Ungleichungsrichtungen der Sätze (`spanne_sinkt_mit_steuer` `s2 ≤ s1`, `spanne_fachgeschaeft_ge_verkaufsstelle` `sV ≤ sF`, `spanne_monoton_kvp` `s1 ≤ s2`,
  `mindestspanne_monoton` `m1 ≤ m2`) wörtlich übersetzt: richtig, mit Ausnahme der Prosa zu `mindestspanne_monoton` (Fund 1).
* Fehler im Modell der Normen selbst habe ich nicht gefunden: Abs 3 und 4 (53 %, 28,75 %), Abs 7 Z 1 lit c bis e (0,0369/0,020; 0,0382/0,0207; 0,0395/0,0214),
  Abs 2 (Nettopreis ohne Steuer und Umsatzsteuer) und § 4 Abs 1 Z 1 TabStG (85,50/87,50/89,50 Euro) sind richtig eingetragen.

## Funde

### Klasse 1: Verdrehte Ungleichungen / Richtung

1. **Docstring von `mindestspanne_monoton` (`AustrianLawLean/TabMG/Handelsspanne.lean`) sagt die Gegenrichtung.** Der Docstring: „Der Mindestbetrag der Handelsspanne
   je Stück … **steigt mit dem Monat der Lieferung nie**“. Der Satz beweist `k1 ≤ k2 → m1 ≤ m2`, also: der Mindestbetrag **sinkt** nie (er wird nicht kleiner). „Steigt nie“
   hieße `m2 ≤ m1`. Der Beweis ist für die richtige Richtung grün; nur die Prosa ist verdreht (das im Skill genannte Muster „sinkt nie“ gegen „steigt nie“).
   Gegenbeispiel zur Prosa: Dezember 2026 0,0369, Februar 2027 0,0382 (`steuererhoehung_senkt_spanne`: der Mindestbetrag steigt). Vorschlag: „sinkt mit dem Monat der
   Lieferung nie“ bzw. „wird nie kleiner“. Schwere: gering (Formalisierung richtig), aber genau die kritischste Fehlerklasse der Prosa.

### Klasse 2: Direkte sachliche Widersprüche

Keine.

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

2. **`## Befunde`, Punkt „Mehr Tabaksteuer, weniger Spanne“**: „Bei gleichem Preis **sinkt** die Spanne, wenn die Steuer steigt“. `spanne_sinkt_mit_steuer` beweist nur
   `s2 ≤ s1` (nie höher). Dort, wo der Mindestbetrag bindet, bleibt die Spanne gleich (der Befund sagt das im selben Punkt etwas später mit „schützt nur dort, wo sie bindet“, aber der
   erste Satz ist streng formuliert). Vorschlag: „sinkt oder bleibt gleich (nie höher)“. Ebenso heißt der Satz `spanne_sinkt_mit_steuer` strenger, als er beweist (Name,
   nicht ändern nötig, Docstring ist richtig: „nie höher“).
3. **Der Befund nennt `spanne_sinkt_mit_steuer` und `steuererhoehung_senkt_spanne` zusammen für den Februar-2027-Effekt.** Der allgemeine Satz hält den Monat `k` fest
   (gleiche Mindestspanne), der Februar-Effekt ändert aber `k`, Stückbetrag und Mindestbetrag gleichzeitig. Bewiesen ist er nur durch das `decide`-Beispiel für den einen Preis
   0,425 Euro (und die Annahme gleichen Durchschnittspreises, steht im Befund). Für beliebige Preise steht kein Satz „Februar 2027 senkt die Spanne“ da (und er gilt nicht allgemein:
   bei bindendem Mindestbetrag steigt die Spanne von 0,0369 auf 0,0382). Der Befund sollte formulieren: „am Beispiel“, nicht allgemein; der Text tut das schon
   („Bei der Packung zu 8,50 Euro“), die Satzverweisung in der Klammer erweckt aber den Eindruck, der allgemeine Satz trage das.
4. **Docstring von `kette_beispiele`** nennt „bei 0,5 Euro (Packung 10 Euro) liegt die Spanne beider Betriebsarten darüber“; das Beispiel prüft nur das Fachgeschäft
   (`... 5000 3126 = some 54431000000`), nicht die Verkaufsstelle. Außerdem nennt der Docstring den Satz zur Steuererhöhung um 0,002 Euro („sinkt die Spanne
   (`spanne_sinkt_mit_steuer`)“), aber `kette_beispiele` enthält dafür kein Beispiel; das steht erst in `steuererhoehung_senkt_spanne` (anderer Monat). Vorschlag: Verkaufsstelle
   bei 5000 ergänzen oder „Fachgeschäft“ schreiben, und den Satz zur Steuer streichen oder auf `steuererhoehung_senkt_spanne` verweisen.

### Klasse 4: Kleinere Unschärfen

5. **Lesart der Gleichsetzung von Liefermonat und Steuermonat nicht benannt.** `spanneAusKvp` nimmt einen einzigen Monat `k` für die Tabaksteuer (Zeitpunkt der Steuerschuld,
   § 4 Abs 1 TabStG) und für den Mindestbetrag (Zeitpunkt der Lieferung, § 38 Abs 7 TabMG: „ab dem 1. Februar …“). Im Abschnittskopf als Lesart steht Normallänge und
   Durchschnittspreis, nicht dies. Beim Monatswechsel (Steuerschuld im Jänner, Lieferung im Februar oder umgekehrt) kann sich das unterscheiden. Vorschlag: im Abschnittskopf und bei
   „Nicht modelliert“ eine Zeile.
6. **Abs 7 „abweichend von Abs. 5“ ist als Lesart nicht gekennzeichnet in den neuen Schwellenbefunden.** Die Schwellenaussagen („genau den Mindestbetrag“) gelten nur, wenn der Mindestbetrag
   des Abs 7 die 95-%-Untergrenze des Abs 5 ersetzt. Eigene Rechnung: 95 % der Spanne beim Durchschnittspreis 0,3126 Euro wären (Fachgeschäft) etwa 0,0378 Euro und damit höher als
   0,0369. Das Modell folgt der Lesart „Abs 7 ersetzt Abs 5“ (steht im ersten alten Befund, dort aber als Tatsache); die neuen Befunde („bis zu einem Kleinverkaufspreis von 0,3021 Euro
   genau 0,0369 Euro“) und die Frage bauen darauf. Vorschlag: bei der Schwelle den Zusatz „(Lesart: Abs 7 ersetzt die 95-%-Grenze des Abs 5, wie im Modell)“ oder ein Issue/eine
   Spannung, falls es eine Rechtsprechung gibt (keine gefunden; ich habe nicht gesucht).
7. **Befund „nie negativ … beim Fachgeschäft nie niedriger als bei der Verkaufsstelle“** lässt die Bedingung „bei gleichem Preis und gleicher Tabaksteuer“ weg, die der Satz
   `spanne_fachgeschaeft_ge_verkaufsstelle` trägt (der Docstring nennt sie). Kleine Verkürzung.
8. **Beispiel zu `spanne_sinkt_mit_steuer` bei gleichem Monat fehlt.** Das Beispiel `steuererhoehung_senkt_spanne` wechselt den Monat; ein Beispiel mit gleichem `k`, gleichem Preis und höherer
   Steuer fehlt. Vorschlag: `decide`-Beispiel auf `spanneSechzigtausendstel` mit `steuerU` 1 818 214 und 1 838 214.
9. **Frage `frage_spanne_schwelle`**: Inhalt und Zahlen stimmen (Gegenrechnung). Die Antwort nennt „Modell: Lesart …, gewichteter Durchschnittspreis 0,3126 Euro“; die Annahme, dass dieser
   Durchschnittspreis (Kundmachung 2026) im Dezember 2026 der maßgebliche ist, steht nicht dabei (§ 38 Abs 6 TabMG: Änderung des Durchschnittspreises wirkt ab 1. Februar). Kleine
   Verdeutlichung möglich; kein Fehler.

## Sonstiges (kein Fund)

* Nicht-Leerheit: `schwelle_beispiele`, `kette_beispiele`, `frage_spanne_schwelle` erfüllen die Hypothesen der Schwellensätze und erreichen beide Seiten (`some`) beider Betriebsarten.
* Hilfssätze sind als „Definitionssatz, ausgewiesen“ bzw. „Hilfssatz“ bezeichnet.
* Der Kopf nennt die Grenzen (Normallänge, Durchschnittspreis als Eingabe, Zeit ab Februar 2027) unter „Nicht modelliert“.

Zusammenfassung: 9 Funde: 1 in Klasse 1 (nur Prosa, Richtung), 0 in Klasse 2, 3 in Klasse 3, 5 in Klasse 4. Keine Fehler in Lean-Sätzen, Zahlen oder Normwiedergabe.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1: `mindestspanne_monoton` „steigt nie“ | Docstring auf „sinkt nie (spätere Monate: nie weniger)“ geändert |
| Klasse 3: „sinkt“ stärker als `spanne_sinkt_mit_steuer` | Befund auf „nie höher“ mit Beispiel für niedriger gekürzt |
| Klasse 3: Effekt Feb 2027 nur als Beispiel | Befund nennt ihn als Beispiel der Packung zu 8,50 Euro |
| Klasse 3: `kette_beispiele` Docstring | auf Fachgeschäft eingeschränkt, Verweis auf `steuererhoehung_senkt_spanne` |
| Klasse 4: Lesarten Monat, Abs 5 und 7 | Absatz „Lesart (Abs 5 und 7)“ im Kopf |
| Klasse 4: „bei gleichem Preis und gleicher Steuer“ | im Befund ergänzt |
| Klasse 4: Beispiel im gleichen Monat | Verweis auf `steuererhoehung_senkt_spanne` (Jänner/Februar 2027 sind verschiedene Monate; offen) |
| Klasse 4: Frage nennt Durchschnittspreis | ergänzt |
