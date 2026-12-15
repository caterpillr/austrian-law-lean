# Semantische Prüfung: `AustrianLawLean/KDDG/StrafenAllaussagen.lean` (§ 6 Abs 6 KDD-G)

Gegenstand der Prüfung ist die Ergänzung im Abschnitt „Verteilung der Geldstrafen (§ 6 Abs 6)“ in `AustrianLawLean/KDDG/StrafenAllaussagen.lean`: `summe_eq_doppelte_haelften`, `rtr_liste_gegen_einzeln`, `rtr_liste_scharf`, das zugehörige Beispiel sowie die Kopf- und Befundtexte gegen den Gesetzestext von § 6 Abs 6 KDD-G (`NOR40258863`).

## Kurzantworten auf die Leitfragen

1. **Sagt die Prosa nicht mehr als die Sätze?**
   Im Wesentlichen nein: `summe_eq_doppelte_haelften`, `rtr_liste_gegen_einzeln`, `rtr_liste_scharf` und das Beispiel (Z. 315–318) sind mathematisch korrekt, frei von versteckten Hypothesen und bestehen den Richtungstest. Kleine Unschärfen bestehen im Dateikopf (`## Was bewiesen ist` wurde nicht nachgezogen) und in `## Befunde` (fehlender Hinweis „abgerundet“ bei `n / 2`).
2. **Ist die Schranke `n / 2` richtig und scharf?**
   Ja, im Sinne der ganzzahligen Abrundung `⌊n / 2⌋`: Ist `k` die Zahl der ungeraden Strafen in einer Liste `l` der Länge `n` (`0 ≤ k ≤ n`), folgt aus `summe_eq_doppelte_haelften` exakt `rtrAnteil l.sum = (l.map rtrAnteil).sum + k / 2`. Damit gilt für jedes `l : List Nat` die untere Schranke `0` und die obere Schranke `n / 2` (`⌊n / 2⌋`). `rtr_liste_scharf` zeigt mit `List.replicate n 1` für jedes `n` (einschließlich `n = 0`, `n = 1` sowie gerader und ungerader `n`), dass die obere Schranke exakt erreicht wird (`0` gegen `n / 2`).
3. **Sind die Lesarten (Abrundung, Rundung je Strafe) als Lesart gekennzeichnet?**
   Der **Rundungsort** (je Strafe vs. je Jahressumme) ist in `## Befunde` (Z. 53–54) und im Docstring von `rtr_liste_gegen_einzeln` (Z. 289) klar als Lesart gekennzeichnet. Die **Abrundung** (`s / 2`) ist im Modul an anderer Stelle als Lesart ausgewiesen (Z. 42, Z. 260 in `rtr_anteil_scharf`), fehlt aber als Hinweis in `## Befunde` (Z. 53–54) und in den Docstrings von `rtr_liste_gegen_einzeln` / `rtr_liste_scharf`, obwohl die Richtung der Ungleichung gerade davon abhängt.

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

*(Richtungstest zu `rtr_liste_gegen_einzeln`, Z. 291–292: `(l.map rtrAnteil).sum ≤ rtrAnteil l.sum` besagt, dass der Anteil an der Summe nie kleiner als die Summe der Einzelanteile ist; `rtrAnteil l.sum ≤ (l.map rtrAnteil).sum + l.length / 2` besagt, dass er höchstens um `⌊n / 2⌋` Cent größer ist. Beispiel `l = [1, 1]`: `0 ≤ 1 ≤ 0 + 1`; Beispiel `l = [3, 5, 4]`: `5 ≤ 6 ≤ 5 + 1`. Beide Richtungen decken sich mit dem Docstring.)*

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

### Klasse 4 — Kleinere Unschärfen

1. **Veraltete Zusammenfassung im Dateikopf (`## Was bewiesen ist`)**
   * **Ort:** `AustrianLawLean/KDDG/StrafenAllaussagen.lean`, Z. 30–31 (Abschnitt `## Was bewiesen ist`, Spiegelstrich **RTR-GmbH**).
   * **Behauptung im Text:** „die Rundung der Summe weicht von einer Rundung je Strafe bei zwei Strafen um höchstens einen Cent nach oben ab (`rtr_summe_gegen_einzeln`).“
   * **Befund im Code:** Während `## Befunde` (Z. 54) um die Verallgemeinerung auf beliebig viele Strafen ergänzt wurde, nennt `## Was bewiesen ist` weiterhin nur den Zweierfall (`rtr_summe_gegen_einzeln`) und unterschlägt die neu hinzugefügten Sätze `rtr_liste_gegen_einzeln` und `rtr_liste_scharf`.
   * **Vorschlag:** Den Spiegelstrich in `## Was bewiesen ist` um den allgemeinen Fall (`rtr_liste_gegen_einzeln`, `rtr_liste_scharf`) ergänzen.

2. **`n / 2` als „scharf“ in `## Befunde` ohne Hinweis auf Abrundung (`⌊n / 2⌋`)**
   * **Ort:** `AustrianLawLean/KDDG/StrafenAllaussagen.lean`, Z. 53–54 (Abschnitt `## Befunde`, letzter Spiegelstrich).
   * **Behauptung im Text:** „Der Unterschied beträgt bei zwei Strafen höchstens einen Cent (`rtr_summe_gegen_einzeln`); bei `n` Strafen um höchstens `n / 2` Cent, scharf (`rtr_liste_gegen_einzeln`, `rtr_liste_scharf`).“
   * **Befund im Code:** Im Lean-Code von `rtr_liste_gegen_einzeln` und `rtr_liste_scharf` ist `n / 2` die abgerundete Ganzzahldivision (`⌊n / 2⌋`). Der Docstring von `rtr_liste_gegen_einzeln` (Z. 290) nennt „(abgerundet)“ ausdrücklich, in `## Befunde` fehlt dieser Zusatz. In gewöhnlicher Lesart wäre `n / 2` bei ungeradem `n` kein scharfer Wert: Bei `n = 5` Strafen zu je 1 Cent ist die Abweichung `2` Cent (`⌊5 / 2⌋`), nicht `2,5` Cent. (Zudem sprachlich holprig: „beträgt … um höchstens“.)
   * **Vorschlag:** In `## Befunde` präzisieren zu „bei `n` Strafen höchstens `n / 2` Cent (abgerundet), scharf“.

3. **Lesart „Abrundung“ bei `rtr_liste_gegen_einzeln`, `rtr_liste_scharf` und im Befund nicht lokal mitgenannt**
   * **Ort:** `AustrianLawLean/KDDG/StrafenAllaussagen.lean`, Z. 53–54 (`## Befunde`), Z. 289–290 (`rtr_liste_gegen_einzeln`), Z. 305 (`rtr_liste_scharf`).
   * **Behauptung im Text:** Als Lesart wird jeweils nur ausgewiesen, *wo* gerundet wird („das Gesetz sagt nicht, wo gerundet wird“ / „ob je Strafe oder je Jahressumme gerundet wird“). `rtr_liste_gegen_einzeln` formuliert daraufhin: „Der Anteil an der Summe aller Strafen einer Liste ist nie kleiner als die Summe der Anteile je Strafe, und höchstens um die Hälfte der Zahl der Strafen (abgerundet) größer.“
   * **Befund im Code / Gegenbeispiel:** § 6 Abs 6 KDD-G („Insgesamt ist der RTR-GmbH jährlich die Hälfte der Summe der verhängten Geldstrafen […] zu überweisen“) regelt weder den Rundungsort noch die Rundungsrichtung. Die Abrundung (`rtrAnteil s = s / 2`) ist im Modul zwar an anderer Stelle als Lesart gekennzeichnet (Z. 42 für `Strafen`, Z. 260 in `rtr_anteil_scharf`), doch hängt gerade die **Richtung** der Ungleichung in `rtr_liste_gegen_einzeln` (und der Zeuge `0` gegen `n / 2` in `rtr_liste_scharf`) an dieser zweiten Lesart. Bei kaufmännischer Rundung (`0,5` Cent aufgerundet, `(s + 1) / 2`) kehrt sich die Richtung um: Für 5 Strafen zu je 1 Cent ergibt die Rundung je Strafe `5` Cent, die Rundung der Summe dagegen `3` Cent — der Anteil an der Summe ist dann um `2` Cent *kleiner*, nicht größer.
   * **Vorschlag:** In `## Befunde` (Z. 53–54) und im Docstring von `rtr_liste_gegen_einzeln` (Z. 289) kurz ergänzen, dass neben dem Rundungsort auch die Abrundung (`s / 2`) Lesart des Moduls ist.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 3

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 4, Nr. 1 (Kopf „Was bewiesen ist“) | Spiegelstrich RTR-GmbH in „Was bewiesen ist“ nennt jetzt `rtr_liste_gegen_einzeln` und `rtr_liste_scharf`. |
| Klasse 4, Nr. 2 („abgerundet“ im Befund) | Befund präzisiert: „höchstens `n / 2` Cent (ganzzahlig abgerundet)“. |
| Klasse 4, Nr. 3 (Abrundung als Lesart) | Befund und Docstring von `rtr_liste_gegen_einzeln` nennen die Abrundung als Lesart und dass sich die Richtung bei Aufrundung umkehrte. |
