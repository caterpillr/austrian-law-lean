# Semantische Prüfung vor dem PR: K-SHG 2021 § 6, Ausnahmen zum persönlichen Kreis (29. 12. 2026)

Gegenstand (alle unter `AustrianLawLean/`): `KtnSHG/Personenkreis.lean`, `Fragen/KtnSHGPersonenkreis.lean`, Änderungen an `KtnSHG/Anspruch.lean`.
Geprüft gegen `LKT40019895`, `LKT40018058`, `LKT40015145`, § 9 K-PBG (`LKT40017307`) und die Schlussbestimmungen der Gesamtfassung. Ohne RIS-Abfrage, ohne Build.

## Blindprobe (vor Lektüre des Modells, nur Gesetzestext und Fragen)

| Frage | 30. 4. 2023 | 1. 5. 2023 | 31. 12. 2024 | 1. 1. 2025 |
| --- | --- | --- | --- | --- |
| 1 Wohnmöglichkeit, Asylwerberin | nein (Abs 5 Z 2, Abs 7 fehlt) | kann | kann | kann |
| 2 Kurzzeitpflege schließt aus? | nein (Z 6 fehlt) | nein | nein | nach Z 6 nein; Z 7 offen |
| 3 Suchtbehandlung auswärts schadet? | Abs 6 fehlt, Aufenthalt nach Abs 1 fraglich | nein | nein | nein nach Abs 6; Z 7 kann ausschließen |
| 4 Lebensunterhalt, EU-Bürgerin, Gewalt | nur über Abs 3 „unbeschadet“ und Abs 4 | kann | kann | kann |

Für 2026 und ab dem 1. Mai 2023 stimmt das Modell damit überein. Für den 30. 4. 2023 gibt `persoenlich` ausgewiesen `none`. Die Schlussbestimmungen
(Art. IV LGBl. Nr. 29/2023, Art. V LGBl. Nr. 82/2024) enthalten zu § 6 keine Übergangsregel; § 44 Abs 7 betrifft nur 2021.
Mit `KtnSHG.Anspruch.anspruch` und `KtnSHG.Verfahren.anspruchAm` besteht kein Widerspruch in den Ergebnissen; die Gewaltbedrohung als zweiter Grund
des Abs 7 kennt nur `Personenkreis` (in `Anspruch` ausgewiesen).

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Kein Fund.

## Klasse 2 (Widerspruch zum Rechtstext)

1. **`KtnSHG.Personenkreis.aufenthaltErfuellt`: Gleichgestellte Obdachlose verlieren Abs 6.** Abs 2 stellt sie „Personen gemäß Abs. 1 gleich“, und
   Abs 6 lässt Änderungen des tatsächlichen Aufenthalts „gemäß Abs. 1“ außer Acht. Im Modell verlangt der Zweig nach Abs 2 aber
   `a.tatsaechlichKtn`, und der Zweig mit Abs 6 verlangt `hauptwohnsitzKtn`. Gegenbeispiel: 1. 6. 2024, Bestätigung nach § 19a MeldeG, vorher in Kärnten,
   jetzt bewilligte Behandlung auswärts (`hauptwohnsitzKtn := false`, `obdachlosBestaetigt := true`, `tatsaechlichKtn := false`,
   `gesundheitseinrichtung := true`, `medizinischUndInDauer := ja`): Ergebnis `nein`, richtig `ja`.
   Vorschlag: `und (ofBool (a.hauptwohnsitzKtn || (Datum.lt stichtag ⟨2025, 1, 1⟩ && a.obdachlosBestaetigt))) tatsaechlich`, dazu ein Beispiel.
   `obdachlose_bis_2024` und `abs6_ersetzt_keinen_hauptwohnsitz` bleiben inhaltlich gültig.

## Klasse 3 (Prosa weiter als der Satz)

2. **`asyl_subsidiaer_12_bis_17_nie`:** „Für jeden Tag … nie“ gilt für `kern`, nicht für das Gesetz: Vom 1. 1. bis 31. 5. 2021 waren subsidiär
   Schutzberechtigte mit Mindestsicherungsbezug nach § 44 Abs 7 anspruchsberechtigt (`KtnSHG.Verfahren.subsidiaer_uebergang` gibt dort `some ja`).
   Vorschlag: im Docstring „ohne den Übergang des § 44 Abs 7 (`KtnSHG.Verfahren.anspruchAm`)“ ergänzen oder eine Hypothese `t ≥ 1. 5. 2023` aufnehmen.
3. **`Fragen.KtnSHGPersonenkreis.frage_behandlung_auswaerts`:** Der zweite Satz der Antwort (Einrichtung deckt alles) wird im Satz nicht gezeigt, und es
   fehlt die zweite Bedingung der Z 7. Vorschlag: „… und werden dort keine Leistungen der in Z 7 genannten Art erbracht“ und als dritte Konjunktion
   `… musterBehandlungAuswaerts { musterOhne with stationaerGedeckt := true } nein = some nein`.

## Klasse 4 (Kleinigkeiten)

4. **`frage_gewalt_lebensunterhalt`:** „Ja, … wenn Sie rechtmäßig in Österreich sind und Ihren Hauptwohnsitz in Kärnten haben“ lässt den
   tatsächlichen Aufenthalt und die übrigen Ausschlüsse (Abs 5 Z 3, 4, 6, 7) weg; „Asylwerber“ wird dort nicht gezeigt.
   Vorschlag: „Hauptwohnsitz und tatsächlichen Aufenthalt … und kein anderer Ausschluss des Abs 5 greift“, Konjunktion mit `.asylwerber` ergänzen.
5. **`Fragen/SozialhilfeLaender3.lean`, `frage_ktn_subsidiaer`:** „für §§ 18 bis 20 … nicht modelliert“ ist veraltet.
   Vorschlag: auf `KtnSHG.Personenkreis.persoenlich` verweisen.
6. **`KtnSHG/Anspruch.lean`, Docstring von `anspruch`:** Satz verunglückt („das ist hier in `KtnSHG.Personenkreis`, das `nein` …“).
   Vorschlag: „das rechnet `KtnSHG.Personenkreis.persoenlich`; das `nein` … gilt dort nicht.“
7. **`KtnSHG/Personenkreis.lean`, erster Befund:** „andere Leistungen nach diesem Gesetz“ liest sich in dieser Datei als K-SHG.
   Vorschlag: „andere Leistungen nach dem K-PBG“.

## Geprüft ohne Fund

Abs 7 in beiden Gruppen (Abweichung nur von Abs 3/4 bzw. Abs 1 bis 5, rechtmäßiger Aufenthalt, Härte oder Gewalt), Z 6 samt beiden Ausnahmen,
Z 7 mit den ausgewiesenen Lesarten, Stichtage 1. 5. 2023 und 1. 1. 2025, die Fragen 1 und 2.

Die frühere Prüfung (`reviews/2026-12-29-ktnshg-personenkreis-ausnahmen.md`, erst nach dem Vergleich gelesen) ist eingearbeitet; Fund 1 hier ist eine
Lücke, die ihre Erledigung 8 (Abs 2 verlangt `tatsaechlichKtn`) offen lässt.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Behoben: `aufenthaltErfuellt` führt Abs 2 als Gleichstellung mit Abs 1, Abs 6 gilt auch dort; Beispiel ergänzt. |
| 2 | Docstring von `asyl_subsidiaer_12_bis_17_nie` nennt den Übergang nach § 44 Abs 7. |
| 3 | Antwort nennt die zweite Voraussetzung der Z 7; Konjunkt in `frage_behandlung_auswaerts` ergänzt. |
| 4 | Antwort nennt tatsächlichen Aufenthalt und weitere Ausschlüsse; Asylwerber-Fall bewiesen. |
| 5 | Verweis in `frage_ktn_subsidiaer` auf `KtnSHG.Personenkreis.persoenlich`. |
| 6 | Satz im Docstring von `anspruch` neu gefasst. |
| 7 | Befund sagt „nach dem K-PBG“. |
