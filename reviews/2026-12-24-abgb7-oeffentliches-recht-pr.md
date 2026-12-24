# Zweites Review: § 7 ABGB im öffentlichen Recht

Gegenstand: `ABGB/Auslegung.lean`, `Fragen/Auslegung.lean`, `BStMG/VignetteAuslegung.lean`, Eintrag in `site/befunde.md`. Grundlage:
Diff und gespeicherte RIS-Seiten, RIS nicht abgefragt, nicht gebaut. Das erste Review wurde erst nach den eigenen Funden gelesen.

**Ergebnis:** Kein Fund der Klasse 1. Wörtliche Zitate, Daten, Geschäftszahlen, ECLI bzw. Dokumentnummer der neuen Einträge stimmen mit den
gespeicherten Seiten. Die Zählungen 4, 2, 2, 1, 1, 1 sind als Untergrenzen belegt, 4 ja und 5 nein gilt für die Liste. Offen ist, was die 4 zählt.

## Funde

1. **Klasse 2, die Schwelle 4 ruht auf einem Satz, der § 7 ABGB nicht nennt (`geltung_paragraph7_schwelle`, `vwghAnalogieStamm`,
   `geltung_belegt`, `frage_abgb_im_oeffentlichen_recht`).** Die vier Seiten (2012/04/0145, Ra 2019/11/0015, Ra 2020/11/0086, Ro 2020/04/0032)
   sagen, die Analogie sei auch im öffentlichen Recht zulässig; weder § 7 noch ABGB kommt darin vor. Die Zuordnung kommt aus dem Normfilter der
   Suche (`normen := ["ABGB §7"]`). Der Docstring des Satzes sagt aber »Der stärkste Rechtssatz zu § 7«, und `geltung_belegt` sagt, die Liste
   belege die Geltung des § 7. Die stärksten Sätze, die § 7 selbst nennen, sind die zur Verjährung mit je 2. Vorschlag: überall sagen, dass der
   Analogie-Satz § 7 nicht nennt und über die Suche zugeordnet ist (`Auslegung`, `VignetteAuslegung`, Frage, Befund), oder die Schwelle auf die
   Sätze stützen, die § 7 nennen (2 ja, 3 nein).
2. **Klasse 3, »die natürlichen Rechtsgrundsätze nennt er nur selten« (`site/befunde.md`).** Über die Häufigkeit ist nichts bewiesen und nichts
   erhoben. `geltung_grundsaetze_schwelle` zählt eine Liste mit einem Eintrag; von 31 Treffern zu § 7 sind 17 ungelesen, die 65 Treffer zu
   »§§ 6 und 7« ebenfalls. Vorschlag: ‚im Lesestand nennt sie ein Rechtssatz als Mittel der Lückenfüllung‘.
3. **Klasse 3, Ro 2020/12/0003 und § 7 (`abgbRueckgriff`, `vwghKeineAnalogieAzhg`).** Der gespeicherte Rechtssatz nennt § 7 nicht. Der
   Docstring beginnt »§ 7 ABGB nach `vwghVerjaehrungErgaenzung` und `vwghKeineAnalogieAzhg`«. Vorschlag: § 7 nur dem ersten zuschreiben und beim
   zweiten sagen, dass er die Analogie ohne Nennung des § 7 ablehnt.
4. **Klasse 4, veraltete Zahl im Kopf (`Auslegung`, `## Rechtsprechung`, »Im öffentlichen Recht«).** Dort steht zur Lücke im Zweifel weiter
   »VwGH (… RO2026120001.J03 u. a., je 1 Entscheidung)«. Denselben Satz trägt jetzt `vwghAnalogieStamm` mit 4 Entscheidungen. Auch
   `lueckeZweifelOeffentlich` und der Befund »Der Zweifelssatz zur Lücke trägt RS0008912« lassen ihn aus (die Schwellen 4 und 5 bleiben wahr).
5. **Klasse 4, möglicherweise dieselbe Kette doppelt (`vwghAnalogieOeffentlich`, `vwghAnalogieStamm`).** Ro 2026/12/0001 steht mit 1 neben dem
   wortgleichen Stammrechtssatz mit 4. Seine Seite ist nicht gespeichert. Ist er ein Folgesatz, sind es mindestens 5, und der Lesestand-Satz
   »mit 5 nicht« ändert sich. Als Untergrenze ausgewiesen; vor einem weiteren Ausbau nachlesen.
6. **Klasse 4, Lesestand im Kopf.** Für die Suche mit Norm ‚ABGB §7‘ und ‚öffentlichen Recht‘ nennt das Modul weder die 31 Treffer noch, dass
   nur 14 Seiten gelesen sind.

## Prüfblatt

Zeilen 1, 2 und 4 (ohne Wirkung) nachgelesen: kein neuer Paragraph, keine gerechnete Frist oder Strafe, keine datumsabhängige Funktion. Zutreffend.
`abgbRueckgriff` rechnet keine Dauer und entscheidet nicht, ob verjährt ist.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Schwelle 4 bleibt (die Liste gilt wie zuvor für „§ 7 oder Analogie“); überall offengelegt, dass der tragende Satz § 7 nicht selbst nennt und die Sätze mit § 7 höchstens 2 haben (beide Module, Frage, Befund). |
| 2 | „nur selten“ gestrichen; der Befund nennt den einen geführten Rechtssatz. |
| 3 | Docstring von `abgbRueckgriff` sagt, dass der Satz zum AZHG § 7 nicht nennt. |
| 4 | Kopf nennt den gleichlautenden Stammrechtssatz mit 4 Entscheidungen; „je 1 Entscheidung“ gestrichen. |
| 5 | Offen: Ob Ro 2026/12/0001 zur selben Kette gehört, ist nicht gelesen. Die Zahlen sind als Untergrenzen ausgewiesen; „mit 5 nicht“ gilt für die Liste. |
| 6 | Kopf sagt, dass nur ein Teil der 31 Treffer gelesen ist. |
