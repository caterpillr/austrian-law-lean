# Review: Kartenabgaben Jagd und Fischerei, Tariftabellen gegen die Quellen (Issue #967)

Gegenstand: die neuen Sätze in `AustrianLawLean/LandesAbg/JagdFischereiAllaussagen.lean`, der ergänzte Docstring von `Wert` und die
Tabellen `jagdkartenabgabe` und `fischkartenabgabe` in `AustrianLawLean/LandesAbg/JagdFischerei.lean`. Die Beträge wurden zuerst ohne
Blick auf den Code aus den RIS-Texten in eine eigene Tabelle übertragen und erst danach verglichen.

## Eigene Betragstabelle (Euro)

| Land | Zeitraum | Jagdkarte | Fischerkarte |
|---|---|---|---|
| Burgenland | Gesetz (Ausgangsbetrag) | Karte 57,40; Gast 1 Tag 18,00; 1 Monat 34,90 | jährlich 25; dreijährig 50; Gast 15 |
| Burgenland | Kalenderjahr 2026 | 77,40; 24,30; 46,90 | 25,30; 50,70 (2026 bis 2028); 15,20 |
| Burgenland | Kalenderjahr 2027 | 79,90; 25,10; 48,40 | 26,10; 52,30 (2027 bis 2029); 15,70 |
| Niederösterreich | Gesetz (Ausgangsbetrag) | 13,08 (1980) | 15 (2002) |
| Niederösterreich | 2022 (frühere Fassung) | 35,40 ab 1. 1. 2022 | nicht gelesen |
| Niederösterreich | 2024 bis 2026 / ab 2027 | 37,90 / 40,40 | nicht gelesen |
| Steiermark | bis Jagdjahr 2026/27 bzw. Kalenderjahr 2026 | EU/EWR 27,50; Drittstaat 209; ermäßigt 13; Gast 3 Tage 16,50; 4 Wochen 41 | 29,00; Gastkartenblock 24 |
| Steiermark | ab Jagdjahr 2027 (1. 4. 2027) bzw. Kalenderjahr 2027 | 38,40; ermäßigt 18,20; Gast 23,10; 57,30 | 40,50; Gastkartenblock 33,60 |

## Ergebnis

Alle Beträge, Geltungsbeginne und Grenzjahre der beiden Tabellen stimmen mit den Quellen überein. Keine Funde der Klassen 1 und 2.
Das Modul `LandesAbg.JagdFischereiAllaussagen` baut ohne Warnungen.

## Funde

### Klasse 3 (überzogene Behauptung)

1. **Niederösterreich nennt die Fischergastkarte.** Der Docstring von `Wert.nichtGeregelt` sagt nun, der Wortlaut nenne die Karte nicht,
   mit der steirischen Fischergastkarte als Ausnahme. § 15 Abs 1 NÖ FischG 2001 (`LNO40010860`) nennt die Fischergastkarte aber
   ausdrücklich und nimmt sie von der Abgabe aus: „Besitzer von Fischereidokumenten (ausgenommen Fischergastkarten)“.
   `fischkartenabgabe .niederoesterreich _ _ .gastkarte` antwortet `nichtGeregelt`, und `noe_nur_jahreskarte` hält das fest.
   Die Ausnahme im Docstring ist also unvollständig: Hier schweigt das Gesetz nicht, es befreit. Vorschlag: den Fall im Docstring von
   `Wert` und bei `noe_nur_jahreskarte` nennen.
2. **Der Abschnitt „Abgleich“ lässt die steirische Fischerkarte aus.** Er ist mit „Teil Jagd und Fischerei“ überschrieben und grenzt nur die
   Verwaltungsabgaben als ungeprüft ab, nennt für die Steiermark aber nur das Jagdkartenabgabegesetz. Die Werte 29,00 und 40,50 der Tabelle
   und ihre Sätze (`stmk_andere_jahre`) stehen auf § 9 und § 30 Abs 9 Stmk. FischG 2000 (`LST40035343`, `LST40036621`, `LST40036622`).
   In diesem Review wurden sie an den zwischengespeicherten Texten (Stand 13. Dezember 2026) verglichen und stimmen. Vorschlag: die drei
   Dokumente mit ihrem eigenen Lesedatum ergänzen oder den Teil als am 24. Dezember nicht neu gelesen ausweisen.

### Klasse 4 (kleinere Unschärfen)

3. **Gate: `site/module.md` ist veraltet.** Die Zeile `-- Modultabelle:` im Modul wurde erweitert, die erzeugte Tabelle nicht.
   `python3 tools/module_erzeugen.py --pruefen` schlägt fehl; vor dem Commit neu erzeugen.
4. **Beispiel zu `stmk_jagdkarte_2027_hoeher`:** „die Gastkarten 2026 (16,50 und 41,00 Euro, in beiden Stufen)“. Für 41,00 Euro prüft das
   Beispiel nur `.geltend`; `.grundbetrag .gastLang` für 2026 fehlt (der Tabellenwert selbst ist richtig). Eine Zeile ergänzen.
5. **„ab dem Jagdjahr 2027“** (Docstring von `stmk_jagdkarte_2027_hoeher` und des Beispiels): Der Satz vergleicht nur den Grundbetrag des
   Jagdjahres 2027 mit 2026. Für spätere Jahre liest das Modell nichts, und § 1a erlaubt Erhöhung wie Verminderung. Besser „im Jagdjahr 2027/28“.
6. **Drittstaatskarte nach 2027:** `stmk_andere_jahre` hält auch für `jahreskarteDrittstaat` im Jahr 2028 `geltenderWertNichtGelesen` fest,
   während 2027 `nichtGeregelt` herauskommt, weil die neue Fassung die Karte nicht mehr kennt. Als Grenze des Modells nennen.
7. **Quelle für 35,40 Euro:** Der Docstring von `noe_geltend_nach_jahr` stützt sich auf die frühere Fassung der NÖ Jagdverordnung (Fassung
   vom 21. Dezember 2023, § 43); sie fehlt in der Liste unter „Abgleich“.

## Außerhalb der Änderung

`jagdkartenabgabe .burgenland 2026 .geltend .ermaessigt` (ebenso `.jahreskarteDrittstaat`) antwortet `geltenderWertNichtGelesen`, mit
`.grundbetrag` dagegen `nichtGeregelt`. Das Burgenland kennt diese Karten nicht; das war schon vor dieser Änderung so.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Fischergastkarte Niederösterreich | In `Wert.nichtGeregelt` und `noe_nur_jahreskarte` genannt. |
| 2 Quelle der steirischen Fischerkarte | Im Abschnitt „Abgleich“ mit Dokumentnummern und Abrufdatum ergänzt. |
| 3 Modultabelle | Seiten im Integrations-Commit neu erzeugt. |
| 4 Gastkarte lang, Grundbetrag 2026 | Im Beispiel ergänzt. |
| 5 ‚ab dem Jagdjahr 2027‘ | Auf das Jagdjahr 2027/28 eingeschränkt. |
| 6 Drittstaatenkarte 2028 | Als Grenze des Modells im Satz genannt. |
| 7 Quelle für 35,40 Euro | Im Abschnitt „Abgleich“ ergänzt. |
| Außerhalb des Diffs: Burgenland, geltende ermäßigte und Drittstaatenkarte | Nicht geändert (bestehende Definition); offener Punkt. |
