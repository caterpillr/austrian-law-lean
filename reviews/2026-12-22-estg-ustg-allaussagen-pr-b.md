# Review: Allaussagen EStG §§ 69–75, § 96 und UStG §§ 20, 21, 25a–26a (PR b)

Geprüft: vier Allaussagen-Module und vier Fragen-Dateien gegen die Basismodule und `.ris-cache/<NOR>.txt`. Kein Lean-Build, kein Netz. Keine Rechtsauskunft.

## Klasse 1: Verdrehte Ungleichung

1. `AustrianLawLean/EStG/LohnsteuerBesondereAllaussagen.lean:43`, `## Befunde` (zu `steuerZ2MitWK_anti_werbungskosten`): „Die Steuer … sinkt mit höheren Werbungskosten nie.“ Der Satz beweist das Gegenteil: aus `w ≤ w'` folgt Steuer(`w'`) ≤ Steuer(`w`), die Steuer **steigt** nie. Gegenbeispiel: Bezüge 30 000 Euro, Vorbezüge 0, Werbungskosten 100 → 2 000 Euro: 6 475 → 6 000 Euro. Vorschlag: „steigt mit höheren Werbungskosten nie“.

## Klasse 2: Sachliche Widersprüche

2. `LohnsteuerBesondereAllaussagen.lean:209`, `sechsProzent_gleich`: `sonstigerBezug6Cent` steht im Docstring als „Abs 3 Z 2“. Im Text von `NOR40254910` steht die 6-%-Regel in **Abs 4 Z 2** (Winterfeiertagsvergütung Abs 4 Z 1). Der Fehler stammt aus dem Basismodul (dort „Abs 3 Satz 4“, „Abs 3 Z 2“, auch in `@key`).
3. `Fragen/LohnsteuerBesondereAllaussagen.lean`, `frage_hinzurechnung_ausgenommen` (und die §-71/§-75-Befunde des Moduls): Die Dokumentköpfe von `NOR12049973` und `NOR12049977` nennen „Ende des Bezugszeitraums: bis 31.12.1993 § 127 Abs. 1 idF BGBl. Nr. 818/1993“. Frage und Modul stellen die Regeln als geltend dar („geltende Fassung“, Frage im Präsens) und sagen nur, ob sie angewendet würden, sei offen. Der Vermerk gehört genannt; § 127 habe ich nicht gelesen (nicht im Zwischenspeicher).

## Klasse 3: Überzogen oder nicht mitbewiesen

4. `Fragen/UStGSonderregelungenAllaussagen.lean:20`, `frage_quartal_dreissig_tage`: „30 nach dem ersten Vierteljahr, 31 nach den anderen drei“ für jedes Jahr. Bewiesen ist nur „30 oder 31“ für jedes Vierteljahr (`erklaerungsfrist_abstand_quartal`). Die Aussage stimmt rechnerisch, braucht aber einen Satz je Vierteljahr, oder den Zusatz streichen.
5. `LohnsteuerBesondereAllaussagen.lean`, Dateikopf: Er sagt, Entfaltungssätze seien „ausgewiesen“ und „kein Befund“. Unter `## Befunde` stehen aber ohne Kennzeichnung reine Entfaltungen, etwa `pauschbetrag_offen_gdw`, `vorlaeufigerAbzug_nie_nein`, `lohnzettelUnterbleibt_ja_gdw`, `schiffsausnahme_ja_gdw`, `berechnungsart_nichtGeregelt_gdw` und `…_47_gdw` (die letzten zwei sind nur am Satz als ausgewiesen markiert).
6. Gleich in `UStG/VeranlagungAllaussagen.lean` (`voranmeldungszeitraum_quartal_gdw` als Befund „Die Quartalsgrenze ist genau eine Zahl“, `befreit_gdw`) und in `EStG/KapitalertragsteuerAbfuhrAllaussagen.lean` (`anmeldung_ohne_maengel_gdw`, `anmeldung_maengel_einzeln`): Wiedergaben der Definition, als Befund ohne „ausgewiesen“.

## Klasse 4: Kleinere Unschärfen

7. `Fragen/LohnsteuerBesondereAllaussagen.lean:30`, `frage_krankengeld_einbehalt`: „bei 300,05 Euro ist es ein Cent. Das gilt für jede Zahl von Tagen.“ 300,04/300,05 gelten nur für 10 Tage; allgemein ist es 30 Euro mal Tage plus 4 bzw. 5 Cent.
8. `Fragen/KapitalertragsteuerAbfuhr.lean:41`, `frage_rest_bleibt`: „das gilt unter zwei Lesarten: … und die Vorauszahlung … abgerundet wird“ ist grammatisch zerbrochen und meint zwei Annahmen zugleich, nicht zwei alternative Lesarten.
9. `Fragen/KapitalertragsteuerAbfuhr.lean`, `frage_lit_d_gegen_101`: „nach § 101 Abs 1 bis 15. Dezember 2026“; der Satz beweist nur den Monat (`abfuhrMonat 2026 11 = (2026, 12)`), der 15. kommt aus dem Gesetzestext.
10. `KapitalertragsteuerAbfuhrAllaussagen.lean:270`, `stichtage_vor_vorauszahlung`: „nur der Termin der Vorauszahlung als 15. Dezember ist an die Definition gebunden“ stimmt nicht; die anderen Konjunkte hängen an `stichtag` und `restzahlungTermin`.
11. Ebd., `termin_jahresende_tage`: Der Docstring sagt „Termin ist der 15. Februar des Folgejahres“; die Aussage enthält nur die Tagesschranken.
12. `UStG/VeranlagungAllaussagen.lean` und `Fragen/VeranlagungAllaussagen.lean:29`: `NOR40265464` (§ 21) trägt „außer Kraft 31.12.2026“. Die Frage rechnet eine Fälligkeit im Februar 2027, ohne das zu sagen; eine Nachfolgefassung liegt nicht vor und ist nicht geprüft.
13. Hausstil: „…“ steht für eigene Wörter statt für Gesetzestext, u. a. `LohnsteuerBesondereAllaussagen.lean:51` „vorübergehende Dauer“ (Text: „vorübergehender Dauer“), „feststehend schlägt offen“, „Begründung fehlt“ (KESt), „abläuft“, „läuft ab“ (UStG).

## Ohne Befund

Schranken 43–76 und 46–411 Tage, Werbungskosten-Schwellen (15 Cent), Rundungssätze § 70, Meldefrist 10–40, Abstände 28–31 und 13–16, Lesarten A/B (16 bzw. 15 Tage), Sperre 730/731, Vertretersperre 0–30, § 21 Abs 6 und Monatsrechnung: Docstrings und Fragen passen zu den Sätzen, die Voraussetzungen sind erfüllbar (Beispiele vorhanden).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben („steigt nie“) |
| 2 | behoben: Abs 4 in Allaussagen und Ausgangsmodul (Text); die Stellenschlüssel bleiben in der Zählung von `tools/saetze.py`, mit Hinweis im Ausgangsmodul |
| 3 | behoben: Bezugszeitraum in Modulköpfen und Fragen genannt |
| 4 | behoben: Zusatz gestrichen |
| 5 | behoben: als ausgewiesen gekennzeichnet |
| 6 | behoben: als ausgewiesen gekennzeichnet |
| 7 | behoben |
| 8 | behoben |
| 9 | behoben |
| 10 | behoben |
| 11 | behoben |
| 12 | behoben: Befristung in Modulkopf und Frage; Nachfolgefassung nicht geprüft |
| 13 | behoben: eigene Wörter in ‚…‘ |
