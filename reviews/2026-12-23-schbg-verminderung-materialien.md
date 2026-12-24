# Review: SchBG § 12, beide Beihilfen zugleich, Materialien (`SchBG/Verminderung.lean`, Issue #785)

Prüfung in zwei Schritten: zuerst RV 831 BlgNR XV. GP (Scan, 29 Seiten) und § 12 SchBG (`NOR40247497`) ohne Blick in
den Lean-Code, dann Modul und Prüfblatt dagegen. Nicht gelesen: Ausschussbericht, Kundmachung.

## Eigene Antwort vor dem Code

Die Verminderung trifft die beiden Grundbeträge zusammen einmal. § 12 Abs 1 halbiert die „Beträge“ nur, wenn eine
Beihilfe allein zusteht; Beispiel A (S. 12) zieht 10 500 S einmal von 20 700 S ab. Belegt ist das für den Wortlaut der
Vorlage (§ 9 Abs 1 und 5), dessen Aufbau dem geltenden § 12 entspricht. Wie die Summe auf zwei Beihilfen verteilt und
gerundet wird, sagt kein Satz ausdrücklich; S. 8 und 11 sprechen aber für Stufen von nur 100 S auch bei beiden.

## Bestätigt

* Zitat § 12 Abs 1 wortgleich; § 9 Abs 1 der Vorlage (S. 4) stimmt damit überein; Abs 5 beginnt wie zitiert.
* Beispiel A (9 500 + 11 200, 10 500 einmal, 10 200) und Beispiel B (5 250, 4 250, 4 200) stimmen, ebenso die Rundung
  auf 100 S (§§ 6 Abs 3, 8 Abs 4 der Vorlage), die Staffel bis 105 000 S und Art. II (1. September 1982).
* `summe_beide`, `summe_beide_einmal`, `gesamt_hoechstens_ein_euro` beweisen, was ihre Docstrings sagen. Die Datei
  übersetzt ohne Fehler.
* Abfrage `judikatur "SchBeihG 1983 §12"` beim VwGH wiederholt: 4 Rechtssätze, alle 92/10/0434.

## Funde

1. **Klasse 2, einschlägige Stelle fehlt: S. 8 und S. 11 der Erläuterungen.** S. 8: die Formel erlaube Tabellen, ‚bei
   denen der Unterschied zwischen den Beihilfen (auch bei gemeinsamem Bezug von Schul- und Heimbeihilfe) nur 100 S
   beträgt‘; S. 11 ebenso (‚selbst bei gleichzeitigem Bezug‘). Bei je halber Verminderung und getrennter Rundung auf
   100 S springen beide Beihilfen am selben Einkommen (beide Grundbeträge sind volle Hunderter), zusammen um 200 S.
   Die Stelle spricht also gegen diese Aufteilung samt Rundung; das Modul nennt die Rundung nur „offen“ und stützt
   sich allein auf Beispiel A. Vorschlag: beide Stellen im Abschnitt ‚Materialien‘ und im Befund zur Rundung nennen,
   mit einem Satz am Beispiel (Stufe 200 S bei getrennter, 100 S bei einmaliger Rundung), und daraus keine
   Entscheidung für das geltende Recht ableiten (dort Rundung je Beihilfe auf volle Euro, § 9 Abs 3, § 11 Abs 4).
2. **Klasse 2, Widerspruch im Bestand.** `SchBG/Hoehe.lean` sagt weiter, Materialien seien nicht gefunden (Kopf,
   Annahme 1; Docstring `LesartBeide`); `site/befunde.md` führt nur die ‚offene Lesart‘. Vorschlag: beide Stellen in
   `Hoehe` mit Verweis auf RV 831 und `SchBG/Verminderung.lean` nachziehen, den Befund ergänzen.
3. **Klasse 2, Aussage weiter als der Beleg: „Damit gehen die Materialien von `jeZurHaelfte` aus“ und „stimmt mit der
   Hauptlesart … überein“.** Belegt ist nur: einmal von der Summe abgezogen. `jeZurHaelfte` rechnet zwei Beihilfen je
   für sich; mit der Rundung von 1981 ergäbe das 10 100 statt 10 200 S. `beispiel_a_materialien` trifft 10 200 nur,
   weil `betragEuro` auf 1 S statt auf 100 S rundet. Vorschlag: „Die Materialien ziehen einmal ab, wie
   `jeZurHaelfte`; zur Aufteilung auf die beiden Beihilfen sagt das Beispiel nichts“, und im Docstring des Satzes „ohne
   die Rundung auf 100 S“.
4. **Klasse 3, `rundung_1981_beispiel_a`** (ebenso die zweite Hälfte von `beispiel_b_materialien`) rechnet mit
   getippten Zahlen 4 250, 5 950 und ist mit dem Modell nicht verbunden. Vorschlag:
   `hundertSchilling (teilEuro beispielBetraege1981 (…) .schul) + hundertSchilling (teilEuro … .heim) = 10100` bzw.
   `hundertSchilling (betragEuro …) = 4200`.
5. **Klasse 4, fehlende Bedingungen.** (a) Befund 1 gibt `summe_beide_einmal` ohne „nach `jeZurHaelfte`“ wieder.
   (b) Docstring `summe_beide_zweimal`: „vor Rundung und Abschneiden bei 0“ ergänzen; die 700 S in Beispiel A
   entstehen erst durch das Abschneiden. (c) „Die Sätze hängen an keinem Datum“ gilt nicht für
   `beide_richtungen_ein_euro` und die Beispiele mit `betraege2026`; dort Schuljahr 2026/27 nennen.
6. **Klasse 4, Einbindung.** Das Modul fehlt in `AustrianLawLean.lean` und `site/module.md`. Vorschlag:
   `python3 tools/module_erzeugen.py`, Stand-Eintrag zu § 12 um die Datei ergänzen (`tools/integrieren.py
   --eintraege`), dann das Gate.

## Zitatformen

Materialien stehen in ‚…‘, Normwortlaut in „…“. In Ordnung; der Hinweis „Auslegungsbehelf, keine Rechtsprechung“ steht.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 (Stufen von 100 S) | Beide Stellen (S. 8, S. 11) im Kopf zitiert, Satz `rundung_je_haelfte_sprung`; für die heutige Rundung ausdrücklich kein Schluss. |
| 2 (`Hoehe` sagt noch ‚keine Materialien‘) | Kopf von `SchBG/Verminderung.lean` sagt, dass diese Stellen überholt sind; `site/befunde.md` nachgezogen. `SchBG/Hoehe.lean` bleibt in diesem Beitrag unverändert, die beiden Stellen sind offen (Nachtrag). |
| 3 (zu weit) | Kopf, Befund und Docstring auf die einmalige Verminderung beschränkt; die Rundung je Hälfte stützen die Materialien nicht. |
| 4 (Literale) | `beispiel_b_materialien` und `rundung_1981_beispiel_a` wenden `hundertSchilling` auf die Modellwerte an. |
| 5 (Prosa) | Lesart im Befund genannt, Docstring `summe_beide_zweimal` ergänzt, Geltungsbeginn berichtigt. |
| 6 (Integration) | Mit dem Integrationscommit (Modultabelle, erzeugte Dateien, `stand/`). |
