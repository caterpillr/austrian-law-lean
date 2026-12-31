# Review: Straßenfahrzeug-Beschaffungsgesetz (20011618), Mindestanteile und Geldbuße

Stand 31. 12. 2026. Geprüft: `AustrianLawLean/StrFzBG/Mindestanteile.lean`, `AustrianLawLean/StrFzBG/Bussgeld.lean`,
`AustrianLawLean/Fragen/StrFzBG.lean`, gegen §§ 2, 3, 5 bis 9, 12 und Anhang I (dazu §§ 4, 10, Anhänge II und III in der
Gesamtfassung) sowie §§ 6 bis 8 in der Fassung bis 27. 2. 2026 (`NOR40236638`, `NOR40236639`, `NOR40236640`). Vorgehen:
zuerst eigene Antworten aus dem Text, dann Vergleich mit dem Modell. Fünf Verdachtsfälle mit `#eval` nachgerechnet.

Klasse 1 (verdrehte Ungleichungen, Rundung): kein Fund. Sätze, Zeiträume, Beträge, Randtage der §§ 5 und 9 stimmen mit
der eigenen Rechnung überein (31. 12. 2028 ist ein Sonntag, 10. 2. 2036 ebenfalls).

## Vergleich mit den früheren Fassungen (im Prüfblatt noch „ausstehend“)

| Stelle | Ergebnis |
| --- | --- |
| § 6 | Abs 1 Satz 1, Abs 2 und Abs 3 wortgleich. Neu ist nur Abs 1 Satz 2 (Rahmenvereinbarung). |
| § 7 | Früherer Abs 1 (Dreijahresbericht, erstmals 10. 2. 2029) ist entfallen und wurde nie fällig. Frühere Abs 2 bis 6 sind die Abs 1 bis 5, nur die Binnenverweise sind angepasst. Der Termin 10. 2. 2026 stand damals in Abs 2 und 3. |
| § 8 | Z 1 wortgleich, Beträge gleich (30 000 und 10 000 Euro). Z 2 verwies auf § 7 Abs 1 bis 3, jetzt auf Abs 1 oder 2. |

Nicht verglichen: § 2 Z 4 lit. b und § 4 Z 2 wurden laut § 12 Abs 6 ebenfalls geändert; die früheren Fassungen liegen nicht
vor. § 8 Z 1 verweist auf § 2 Z 4 lit. b, § 4 Z 2 bestimmt, welche Busse erfasst sind (Frage 1, erster Bezugszeitraum).

## Klasse 2: sachliche Widersprüche

1. **`Fragen/StrFzBG.lean`, `frage_busse_emissionsfrei`.** Die Frage nennt nur Busse mit Zuschlag im Jahr 2027 und antwortet
   „Nein“ für den ganzen Zeitraum 2026 bis 2030. Der Anteil wird über alle Beschaffungen des Bezugszeitraums gerechnet
   (§ 5 Abs 1 und 4): Die Stadt kann 2028 bis 2030 aufholen. Richtig: „… die zwanzig Busse sind alle, die sie von 2026 bis
   2030 beschafft“.
2. **`Mindestanteile.lean`, Doc-Kommentar zur Zurechnung (bei `zeitraumFuer`).** „bei Dienstleistungen nach § 3 Z 2 und 3 und
   bei Nachrüstungen der Tag des Erhalts der Meldung“ ist falsch. Aufträge nach § 3 Z 1 bis 4 werden nach dem Zuschlag
   zugerechnet (§ 6 Abs 1). Abs 2 gilt nur für Fahrzeuge, die **nachgerüstet** werden: eingesetzt in einer Dienstleistung nach
   Z 2 oder 3 der Tag der Meldung, nach Z 5 der Abschluss.
3. **`zurechnungFuer`, `stichtagZurechnung`, `zurechnung_vor_2026`.** `none` vor dem 28. 2. 2026 trifft den ganzen ersten
   Bezugszeitraum, obwohl die frühere Fassung dasselbe sagt. Richtig: `zurechnungFuer` wie `zeitraumFuer`
   (31. 12. 2025 → `some .erster`); nur der Abschluss einer Rahmenvereinbarung ist vor dem 28. 2. 2026 nicht ausdrücklich
   ausgenommen (Eingabe, davor `none` oder offen), ab dann zählt er nicht. Kopf (Absatz unter „Fassung“, „Geltungsbeginn“)
   anpassen.
4. **`Bussgeld.lean`, `Uebertretung.obergrenzeFuer`, `stichtagObergrenze`, `obergrenze_vor_2026`.** Gleiche Lage: Die
   Obergrenzen gelten seit dem 28. 7. 2021 unverändert. Richtig: `none` nur vor dem 28. 7. 2021; vermerken, dass Z 2 bis
   27. 2. 2026 auch den früheren § 7 Abs 1 bis 3 erfasste. Kopf („nicht abgerufen“, „Geltungsbeginn“) anpassen.
5. **`Mindestanteile.lean`, „Nicht modelliert“.** „ob ein Fahrzeug sauber ist, entscheidet seine Typgenehmigung, nicht dieses
   Gesetz“: § 2 Z 4 und Anhang I dieses Gesetzes entscheiden es; die Typgenehmigung liefert die Messwerte. Anhang I wechselt
   mit dem 1. 1. 2026 (50 g/km und 80 % wird 0 g/km), dasselbe Fahrzeug mit 40 g/km ist davor sauber und danach nicht.
   Richtig: als nicht gerechnete Eingabe mit dieser Folge nennen.

## Klasse 3: überzogene Behauptungen, nicht abgefangene Fälle

1. **`Verfahren.lage`, `Verfahren.fehlend`.** `fehlend` ist vom `bestand` unabhängig. Bei nur verfehltem Anteil für leichte
   Fahrzeuge gibt `fehlend := ⟨0,0,100,0⟩` die Lage `busse 1250000000` und `⟨0,0,0,0⟩` die Lage `busse 0`. § 9 Abs 4 zählt nur
   Fahrzeuge, die zum Erreichen des jeweiligen Anteils fehlen. Richtig: aus `bestand` rechnen (Aufrunden je Anteil, die
   Überschneidung bei M3 als offene Lesart) oder widersprüchliche Eingaben als `unmoeglich` abweisen.
2. **`Verfahren.zeitraum` und `Verfahren.ende`.** Beide sind frei: `zeitraum := .erster`, `ende := 31. 12. 2030`, Entscheidung
   1. 6. 2033 gibt `busse 2500000`, obwohl die Frist des ersten Zeitraums 2029 abgelaufen ist. Richtig: `ende` aus
   `zeitraum` ableiten (für `weitere` Eingabe) oder prüfen.
3. **Rahmenvereinbarung.** Kopf („Eingabe“) und Abschnitt „Geltungsbeginn“ nennen eine Eingabe, die es in keiner Funktion gibt.
   § 6 Abs 1 Satz 2 ist trotz `@key p6/abs1` nicht abgebildet. Richtig: Parameter an `zurechnungFuer` (siehe 2.3) mit Satz.
4. **`lesart_je_kategorie` und Kopf.** Der Kopf sagt, die Zusammenrechnung gebe „ein anderes Ergebnis“, der Doc-Kommentar
   sagt „anders zu beurteilen; das ist nicht bewiesen“. Für eine Zusammenrechnung nennt weder Gesetz noch Modell eine
   Schwelle. Richtig: Behauptung streichen (Satz zeigt nur: je Kategorie verfehlt, obwohl die Hälfte aller Fahrzeuge sauber
   ist). Der Doc-Kommentar ist zudem sprachlich verunglückt („nach einer Zusammenrechnung“ doppelt).
5. **`Verfahren.lage`, Entscheidung bis zum Ende des Zeitraums.** Mit `erfassungsgemeinschaftErreicht := true` kommt `offen`,
   obwohl in keiner Lesart eine Geldbuße folgt (feststehend schlägt offen). Richtig: Erfassungsgemeinschaft und feststehenden
   technischen Ausschluss vor dieser Abfrage prüfen.

## Klasse 4: Unschärfen

1. **Ungesicherte Werte.** Kein Satz bricht bei: erster Zeitraum `schwerN` 100, `m3` 450, `m3Emissionsfrei` 225 (nur die
   Halbierung), zweiter Zeitraum Untergrenze `schwerN` 150 und `m3Emissionsfrei` 325; `hoechstgrenze` für `schwerN` und `m3`;
   `Uebertretung.obergrenze` (beide Beträge); Zweig „Entscheidung bis zum Ende“ in `lage`. Vorschlag: je Anteil ein Paar
   Grenzsätze (`anteilErreicht`/`ergebnis` über `mindestPromille`), ein Satz `hoechstgrenze ⟨0,1,1,0⟩ = 25000000`, zwei
   Sätze zu den Obergrenzen, ein Satz zum Zweig.
2. **`## Rechtsprechung` beider Module.** Nachtragen: Volltext- und Rechtssatzsuche „Straßenfahrzeug-Beschaffungsgesetz“ mit
   § 5, § 6 und § 9 bei Justiz, VwGH, VfGH, BVwG und LVwG, je 0 Treffer.
3. **„Nicht modelliert“.** § 12 Abs 4 steht einmal als Ausnahme vom Geltungsbereich und einmal unter „keine Rechtsfolge“.
   Richtig: aus der zweiten Zeile streichen.
4. Der Doc-Kommentar mit „Stichtag 28. 2. 2026 …“ und `@key p6/abs1`, `abs2` hängt an `stichtagZurechnung`, nicht an
   `zurechnungFuer`; die Tags stehen doppelt. Erledigt sich mit 2.3.
5. `Bussgeld.lean`, Befunde: „1. 1. oder 2. 1. 2029“, bewiesen ist nur der 2. 1.
6. `berichtTermin`: „ist das Ergebnis dort nicht geregelt“, die Funktion liefert aber das Datum. Richtig: „ob sich der Termin
   dann verschiebt, rechnet das Modell nicht“.

## Als wirkungslos markierte Stellen (drei nachgelesen)

* **Anhang I** („no effect“): falsch eingestuft, ändert das Ergebnis (siehe 2.5); richtig „Eingabe, nicht gerechnet“.
* **§ 7 Abs 2 bis 5** („no effect“): Abs 2 ist keine bloße Berichtsform. Er enthält eine eigene Pflicht mit Termin 10. 2., deren
  Verletzung nach § 8 Z 2 strafbar ist. Richtig: Abs 2 als „Termin in `berichtTermin`“ führen (mit `@key` statt
  „kein Rechenschritt“); Abs 3 bis 5 ohne Wirkung auf den Auftraggeber (Abs 4: die Verordnung ändert den Weg der Meldung).
* **§ 10** („no effect“): bestätigt; Abs 1 (jeweils geltende Fassung) wirkt nur auf Größen, die Eingaben sind.

## Prüfblatt und Abgleich

Zeilen „ausstehend“ durch die Ergebnisse oben ersetzen (frühere Fassungen gelesen; Suchen mit 0 Treffern). „Stichtag“ bei
§ 6 Abs 1 und § 8 entfällt, Randtage `zurechnungFuer` 27. 2. und 28. 2. 2026 werden beide `some .zweiter`, dazu 31. 12. 2025
`some .erster`. Als offen neu führen: frühere Fassungen von § 2 Z 4 lit. b und § 4 Z 2. In `stand/` die drei früheren
Dokumentnummern als `historisch` eintragen. Im Abgleich heißt das Feld `technischFuerAlle`, nicht `technischAusgeschlossen`.

## Erledigung

Jeder Fund wurde gegen den Normtext und die früheren Fassungen geprüft.

| Fund | Erledigung |
| --- | --- |
| Frühere Fassungen §§ 6 bis 8 | eingearbeitet (Köpfe, `historisch` im Stand); § 2 Z 4 lit b und § 4 Z 2 früher bleiben als nicht verglichen ausgewiesen |
| Klasse 2, 1 (Frage Busse) | Frage nennt die zwanzig Busse als alle des Zeitraums 2026 bis 2030 |
| Klasse 2, 2 (Doc-Kommentar `zeitraumFuer`) | berichtigt nach § 6 Abs 1 und 2 |
| Klasse 2, 3 (`zurechnungFuer` vor 2026) | `none` entfällt; nur der Abschluss einer Rahmenvereinbarung vor dem 28. 2. 2026 ist `nichtGeregelt` |
| Klasse 2, 4 (`obergrenzeFuer`) | Stichtag ist das Inkrafttreten, 28. 7. 2021 |
| Klasse 2, 5 (Anhang I) | Text berichtigt; die Zahl der sauberen Fahrzeuge bleibt Eingabe |
| Klasse 3, 1 (`fehlend` ohne Bezug zum Bestand) | `fehlendPasst`: unpassende Eingaben sind `unmoeglich`; die Anzahl legt weiter die Behörde fest |
| Klasse 3, 2 (Ende frei) | `endePasst` |
| Klasse 3, 3 (Rahmenvereinbarung) | Eingabe von `zurechnungFuer`, mit Grenzsätzen |
| Klasse 3, 4 (Zusammenrechnung) | Behauptung eines anderen Ergebnisses gestrichen |
| Klasse 3, 5 (Reihenfolge in `lage`) | Erfassungsgemeinschaft und technischer Ausschluss vor dem Ende des Zeitraums geprüft |
| Klasse 4, 1 (Grenzwerte) | `anteil_grenzen_schwer`, `strfzbg_hoechstgrenze_schwer`, `obergrenze_grenze`, `lage_vor_ende` |
| Klasse 4, 2 bis 6 | Rechtsprechung mit fünf Gerichten, § 12 Abs 4 nur einmal, Tags an `zurechnungFuer`, `verhaengung_2029_neujahr`, Kommentar zu `berichtTermin` berichtigt |
