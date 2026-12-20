# Review: K-SHG 2021 § 12, Pro-Kopf-Allaussage und Grenzzuwachs, 20. 12. 2026

Gegenstand: Änderung an `AustrianLawLean/KtnSHG/Lebensunterhalt.lean` (neue Sätze `haushaltErwachsenPct_ab_zwei`, `pro_kopf_sinkt_nie`, `pro_kopf_sinkt_streng`, `alleinerziehend_zuwachs`, zwei `example`, geänderter Befund im Modulkopf). Normtext: § 12 Abs 2 K-SHG 2021 (`LKT40019897`), gegen `.ris-cache/LKT40019897.txt` gelesen; kein RIS-Aufruf nötig. Die Datei übersetzt ohne Fehler und Warnung (`lake env lean`).

## Ergebnis

Keine Funde der Klassen 1 und 2: Die Sätze beweisen, was die Prosa der Sache nach behauptet, die Richtungen stimmen (nachgerechnet, siehe unten). Zwei Funde der Klasse 3 (Namen), zwei der Klasse 4.

Nachgerechnet:
* `haushaltErwachsenPct`: 0, 70, 140, 185, 230; ab zwei `50 + 45 n` (n = 2: 140, n = 3: 185). Stimmt mit `haushaltErwachsenPct_ab_zwei` überein.
* Eine zu zwei Personen: `140 * 1 = 70 * 2`, also gleich (70 v. H. je Person). Ab zwei: `pct n * (n+1) - pct (n+1) * n = 50` genau (rechts minus links), daher streng. Beides im Befund richtig wiedergegeben.
* Zuwachs je Kind `alleinerziehendPct`: 33 (0 auf 1), 30, 27, 24, danach immer 24. Die Schranken 24 und 33 gelten also und sind die tatsächlichen Minimum und Maximum (scharf, siehe Fund 4).
* Die Lesart der Z 2 lit a und b steht im Modulkopf, im Doc-Kommentar von `haushaltErwachsenPct` und in jedem neuen Doc-Kommentar („Lesart der Z 2 lit a und b“) und im Befund; die Aussage wird ausdrücklich auf die Prozentsätze der Erwachsenen ohne Minderjährige beschränkt. Das ist ehrlich markiert. Der Wortlaut „pro leistungsberechtigter Person 70 vH; ab der dritten leistungsberechtigten Person 45 vH“ lässt die Lesart (70 für die ersten zwei, 45 ab der dritten, kein Zusammentreffen beider) offen; das Modell wählt sie, nennt sie als Lesart. Kein Fund.

## Funde

### Klasse 3 (Namen und Überschriften sagen mehr oder anderes als bewiesen)

1. **`pro_kopf_sinkt_nie` sagt das Gegenteil des Bewiesenen.** Bewiesen ist `pct (n+1) * n ≤ pct n * (n+1)`, also: der Satz je Person *steigt nie* (er sinkt oder bleibt gleich). „Sinkt nie“ hieße: er fällt nie, und das ist falsch (ab zwei Personen sinkt er echt, `pro_kopf_sinkt_streng`). Der Befund-Text („Je Person nie mehr“) ist richtig, der Satzname widerspricht ihm; der Name kollidiert auch mit dem Sprachgebrauch von `haushalt_steigt` (dort „sinkt nie“ = schwach steigend). Vorschlag: `pro_kopf_steigt_nie` (oder `pro_kopf_nie_mehr`). Umbenennung ändert Verweise in Modulkopf (Befund) und gegebenenfalls `site/*` (Namen in Code-Schrift).
2. **`pro_kopf_sinkt_streng` beweist eine Gleichung, keine strenge Ungleichung.** Bewiesen ist `pct (n+1) * n + 50 = pct n * (n+1)`; „streng“ folgt nur mittelbar, der Doc-Kommentar sagt „`<` für `n ≥ 2`“ und beweist stärker. Das ist nicht falsch (stärker als der Name), aber der Name und die Formel im Doc-Kommentar (`<`) passen nicht zur Aussage. Vorschlag: Name `pro_kopf_abstand_ab_zwei` (oder Aussage zusätzlich als `<` ableiten), im Doc-Kommentar die Gleichung nennen. Die Folgerung `<` für sich (und damit der Befund-Satz „sinkt echt“) ist so nirgends als eigener Satz ausgewiesen.

### Klasse 4 (kleinere Unschärfen)

3. **Bezugsgröße der Pro-Kopf-Aussage für n = 1.** `haushaltErwachsenPct 1 = 70` ist der Satz nach Z 2 lit a für eine volljährige Person *in Haushaltsgemeinschaft*; eine alleinstehende Person erhält nach Z 1 100 v. H. Der Befund sagt „von einer auf zwei Personen bleibt er gleich (70 v. H.)“, ohne diese Einschränkung; liest man „eine Person“ als Alleinstehende, sinkt der Satz je Person von 100 auf 70. Ebenso fehlen im Satz die Zuschläge der Z 5 bis 7 (nur „ohne Minderjährige“ ist genannt). Vorschlag: im Befund einen Halbsatz „(nach Z 2 lit a; Z 1 und die Zuschläge der Z 5 bis 7 sind nicht einbezogen)“. Die Z 5 bis 7 sind laut Modulkopf nicht Gegenstand der Datei, aber der Befund soll die Reichweite nennen.
4. **Schärfe der Schranken 24 und 33 ist nicht bewiesen, Wortwahl unscharf.** Der Befund und der Doc-Kommentar sagen „um 24 bis 33 v. H.“ bzw. „mindestens 24 und höchstens 33“; das trifft zu und ist scharf, aber nur 27 (zwei auf drei Kinder) und 24 (vier auf fünf) stehen als `example`; 33 (0 auf 1 Kind; 100 auf 133) und 30 fehlen, und kein Satz zeigt, dass die Schranke angenommen wird (nach SKILL, Punkt 2.2: beidseitige Absicherung). Vorschlag: `example` mit `alleinerziehendPct 1 - alleinerziehendPct 0 = 33` (und ggf. 30). Außerdem: „Jedes weitere minderjährige Kind“ passt nicht für den Schritt 0 auf 1 (das erste Kind ist kein „weiteres“); „jedes zusätzliche“ wäre genau. Im Doc-Kommentar heißt „den Zuschlag der Z 4 (12, 9, 6, dann 3)“ die Staffel der *Zuwächse* des Zuschlags; der Zuschlag selbst ist im Modell 12, 21, 27, 30 (`alleinerziehendZuschlagPct`), und „der Zuschlag fällt nie unter 3“ ist daher als „der Zuwachs des Zuschlags“ zu lesen. Ausdrücklich formulieren.

## Sonstiges (kein Fund)

* `haushaltErwachsenPct_ab_zwei` ist eigens bewiesen (Entfalten plus `omega`), nicht aus einem anderen Satz abgeleitet; im Doc-Kommentar ist die Wendung „Ausweis: entfaltet …“ unklar (gemeint wohl: ausgewiesener Hilfssatz).
* `pro_kopf_sinkt_nie` für `n ≥ 2` folgt aus `pro_kopf_sinkt_streng`; er wird trotzdem eigens bewiesen, wie die Regel verlangt.
* `pro_kopf_drei_gegen_zwei` ist im Doc-Kommentar zutreffend als Zahlenbeispiel gekennzeichnet.
* Modultabelle (`-- Modultabelle:`) nennt die neuen Sätze nicht; kein Muss, Schlüsselsätze bleiben `haushalt_steigt` usw.

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 3: `pro_kopf_sinkt_nie` heißt das Gegenteil | umbenannt in `pro_kopf_steigt_nie` (`AustrianLawLean/KtnSHG/Lebensunterhalt.lean`, Befund angepasst) |
| Klasse 3: `pro_kopf_sinkt_streng` beweist eine Gleichung | Gleichung heißt jetzt `pro_kopf_abstand_fuenfzig`; neuer Satz `pro_kopf_sinkt_streng` mit echter Ungleichung `<` |
| Klasse 4: Bezug „eine Person“ (Z 2 lit a), Zuschläge Z 5 bis 7 | Halbsatz im Befund |
| Klasse 4: Schranke 33 ohne Beispiel, „weitere“, Zuschlag/Zuwachs | `example` für 0 → 1 Kind ergänzt, Docstring berichtigt |
