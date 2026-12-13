Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: `AustrianLawLean/ForstG/Wiederbewaldung.lean`, Abschnitt „Allaussagen (Vertiefung)“ und neuer Befund

Geprüft: der nicht eingecheckte Diff der Datei (Abschnitt „Allaussagen (Vertiefung)“, ein neuer Punkt unter `## Befunde`) gegen die Zitate im Kopf (§ 13 Abs 2, 5, 6, 8, § 82 Abs 1 und 2) und `ForstG/Wald.lean` (§ 1a Abs 7). Es wurde nicht gebaut und nichts geändert.

## Ergebnis in Kürze

Die Zahlen sind richtig: 33/34 m (33 · 600 = 19 800, 34 · 600 = 20 400), 600 m, 20 000 m², 50 m, +5, +7, +10 Jahre. Die Sätze selbst sind korrekt. Es gibt keinen Fund der Klasse 1. Die Fehler liegen in Docstrings, die mehr behaupten als der Satz beweist, und in zwei fehlenden Beispielen.

## Funde

1. **Klasse 2: `rechteck_kein_grosskahlhieb` (Docstring behauptet mehr als der Satz).** Der Docstring sagt zusätzlich: „ein Hieb über 50 m Breite und mit höchstens 20 000 m² nie“ [ein Großkahlhieb]. Die Voraussetzung des Satzes ist aber `b ≤ 50 ∧ l ≤ 600`; die Hälfte über 50 m ist nicht bewiesen (sie folgt nur aus `grosskahlhieb_gdw`, ohne Rechteckannahme). Ebenso ist „auch nicht bei der größten solchen Fläche von 30 000 m²“ nur ein Zahlenhinweis, den das Beispiel `grosskahlhieb_beispiele` (50 600 30000) belegt, nicht dieser Satz. Der zweite Teil ist zu streichen oder als eigener Satz zu beweisen (`50 < b → f ≤ 20000 → istGrosskahlhieb b l f = false`, für beliebige `l`).

2. **Klasse 2: `laengste_frist` (Abs 6 mit „für jedes Entstehungsjahr“ und „zehnten Folgejahr“).** Nach § 13 Abs 6 Satz 1 beginnt die Frist erst mit der Beendigung der Schadholzaufarbeitung. Im Modell ist `beginnJahr` dann dieses Jahr, nicht das Entstehungsjahr (Modellannahme „Verlängerung“ im Kopf). Der Docstring nennt „ohne Verschiebung des Beginns“, formuliert das Ergebnis aber als „Ende des zehnten [Folgejahres] … für jedes Entstehungsjahr“. Für Abs 6 ist das zehnte Jahr nach dem Jahr der Beendigung der Schadholzaufarbeitung gemeint, nicht nach dem Entstehen der Kahlfläche. Der Docstring sollte für den zweiten Teil „für jedes Beginnjahr (bei Abs 6: Jahr der Beendigung der Schadholzaufarbeitung)“ sagen. Der Satz selbst stimmt. Der Befund im Kopf („für jedes Entstehungsjahr bewiesen“) hat denselben Mangel.

3. **Klasse 2: `bewilligung_nie_verboten` (Docstring).** Er sagt „Die Ausnahmebewilligung ändert nur den Ausgang eines Großkahlhiebs im Hochwald: Ist der Hieb ohne Bewilligung nicht verboten, so ist er es mit Bewilligung auch nicht“. Bewiesen ist nur `kahlhieb … true ≠ .verboten`. „Ändert nur den Ausgang eines Großkahlhiebs“ ist ein eigener Satz (Gleichheit von `kahlhieb h b l f false` und `… true`, wenn kein Großkahlhieb im Hochwald vorliegt), den es nicht gibt. Außerdem modelliert `kahlhieb` nur § 82 Abs 1 lit b; die Kahlhiebe nach lit a Z 1 bis 4 sind „nicht modelliert“. „Nie verboten“ gilt daher nur für den modellierten Ausgangstyp, nicht für § 82 insgesamt. Das ist im Docstring zu sagen („im Modell, nur lit b“).

4. **Klasse 2: Docstrings mit „genau dann“, die nur eine Richtung oder eine Monotonie beweisen.**
   * `verlaengerung_zulaessig_abwaerts`: „Zulässig ist eine Verlängerung genau dann, wenn sie nicht länger ist als die Höchstdauer“. Das ist die Definition (`verlaengerungZulaessig`), der Satz beweist nur die Abwärtsmonotonie.
   * `gesichert_monoton`: „gesichert genau dann, wenn alle drei Voraussetzungen zutreffen“ steht im Docstring, der Satz beweist nur die Monotonie in den Wachstumsperioden. Der Zusatz „Lesart: das Gesetz sagt ‚mindestens drei‘“ ist Wortlaut (§ 13 Abs 8), keine Lesart; die Monotonie folgt aus „mindestens“ und gehört als Wortlaut gekennzeichnet.
   Der jeweilige erste Halbsatz ist zu streichen oder als „Definitionssatz (ausgewiesen)“ zu kennzeichnen, wie es im Abschnittskopf angekündigt ist.

5. **Klasse 2 / 4: `sprung_bei_50_fuer_alle_breiten` (Docstring und Befundpunkt).**
   * „während dasselbe Rechteck mit einem Meter mehr Breite (ab 51 m) und gleicher Länge es ist“ stimmt nur für b = 50. Für b = 34 sind es 17 m mehr. Bewiesen ist nur der Fall 51 m mal 600 m. Besser: „… während ein Rechteck mit 51 m Breite und 600 m Länge es ist“.
   * „für jede Breite von 34 bis 50 m“ gilt für ganze Meter (`Nat`). Für gebrochene Breiten wie 33,4 m (rund 20 040 m²) ist die Untergrenze 34 nicht scharf; der Befundpunkt sollte „ganzzahlige Meter“ nennen.
   * Der Befund trifft nur für Rechtecke ohne anzurechnende angrenzende Kahlflächen zu (§ 82 Abs 2 Satz 2, Fläche = Breite · Länge); „Rechtecke“ steht da, die Anrechnung nicht.
   * Der Befundpunkt mischt zwei Aussagen: die Überschrift handelt vom Sprung, der zweite Satz („Das Fristende und die Höchstfristen sind für jedes Entstehungsjahr bewiesen“) gehört zu `wiederbewaldung_grenzen` und braucht wegen der Lesart „Kalenderjahre“ und der Abs-6-Modellierung (siehe Fund 2) einen Verweis auf die Modellannahmen. Er sollte als eigener Punkt stehen.

6. **Klasse 3: fehlende Beispiele.**
   * `laengste_frist`: Das Beispiel prüft nur Notlage (2033/2034). Der Zweig Abs 6 (b + 10, etwa 2026 → 2036 rechtzeitig, 2037 nicht) fehlt. Dazu ein `decide`-Beispiel, das `rechtzeitig 2026 5 2036 = true ∧ rechtzeitig 2026 5 2037 = false` zeigt.
   * `verlaengerung_zulaessig_abwaerts`, `pflicht_abwaerts`, `gesichert_monoton`, `schmal_hoechstens_zwei_ha`, `bewilligung_nie_verboten`: ohne Nicht-Leerheitsbeispiel mit erfüllter Voraussetzung. Die vorhandenen Beispiele (`notlage_hoechstens_zwei`, `waldzustand_beispiele`, `gesichert_grenzen`, `kahlhieb_beispiele`) decken die Ausgänge ab, nicht aber die Voraussetzungen der neuen Sätze. Etwa: `verlaengerungZulaessig .notlage 1 = true` aus 2; `wiederbewaldungspflichtig (waldzustand 10 true)` aus 29; `verjuengungGesichert 4 true true` aus 3; `33 * 600 ≤ 20000`.

7. **Klasse 4: Kennzeichnung „ausgewiesen“ uneinheitlich.** Der Abschnittskopf sagt, Sätze, die nur eine Definition entfalten, seien „ausgewiesen“. `grosskahlhieb_gdw` ist ein reiner Definitionssatz (Unterscheidung nach Breite entfaltet `istGrosskahlhieb`) und nicht so gekennzeichnet; `waldzustand_gdw` und `rechtzeitig_gdw` sind es. Der Docstring von `grosskahlhieb_gdw` sollte „(Definitionssatz, ausgewiesen)“ tragen. Außerdem fehlt dort der Hinweis, dass `f` die angrenzenden Kahlflächen schon enthält (Modellannahme „Kahlhieb“).

8. **Klasse 4: `schmal_hoechstens_zwei_ha`.** „die Schranke ist scharf“ ist unklar: Die Schranke b ≤ 33 ist scharf (34 · 600 = 20 400), die Schranke 20 000 selbst nicht (größter Wert 19 800). Der Docstring sollte das sagen. Der Satz ist ohne Bezug zu `istGrosskahlhieb`; ein Bezug (Rechteck b ≤ 33, l ≤ 600 ⇒ Fläche ≤ 2 ha, Länge allein entscheidet nicht über die Fläche) wäre im Docstring ehrlicher.

## Geprüft und in Ordnung

* `rechtzeitig_gdw`, `frist_ohne_verlaengerung_scharf`: Docstring und Zahlen (b + 5 rechtzeitig, ab b + 6 verspätet) stimmen mit § 13 Abs 2 in der Lesart „Kalenderjahre“; diese Lesart ist im Docstring und in den Modellannahmen gekennzeichnet.
* `grosskahlhieb_gdw`: 50 m, 600 m, 20 000 m² entsprechen § 82 Abs 2 lit a und b (bis 50 m: Länge über 600 m; über 50 m: Fläche über 2 ha).
* `waldzustand_gdw`, `pflicht_abwaerts`: stimmen mit § 1a Abs 7 (`ForstG/Wald.lean`) und § 13 Abs 1.
* Die Beispiele 40 m · 600 m = 24 000 m² und 51 m · 600 m = 30 600 m² rechnen richtig.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Satzteil „über 50 m … nie“ aus dem Docstring von `rechteck_kein_grosskahlhieb` gestrichen. |
| 2 | Docstring von `laengste_frist` und Befundpunkt auf `beginnJahr` (bei Abs 6: Ende der Schadholzaufarbeitung) bezogen. |
| 3 | `bewilligung_nie_verboten`: nur modellierter lit b, lit a Z 1 bis 4 ausdrücklich nicht modelliert. |
| 4 | „genau dann“ gestrichen (Monotonie), „Lesart“ gestrichen. |
| 5 | Docstring und Befund: nur 51 m bewiesen, ganze Meter, einfaches Rechteck; Fristen als eigener Befundpunkt. |
| 6 | Beispiel für Abs 6 (+10) und für die Monotonie-Sätze, `schmal_hoechstens_zwei_ha`, `bewilligung_nie_verboten` ergänzt (`example` am Ende). |
| 7 | `grosskahlhieb_gdw` als „ausgewiesen“ gekennzeichnet. |
| 8 | Docstring von `schmal_hoechstens_zwei_ha`: 33 ist die größte Breite, Zahlen genannt. |
