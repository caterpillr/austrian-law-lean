# Review: MMHmG und MABG, Ergänzungsmodule (30. Dezember 2026)

Gegenprüfung durch einen frischen Agenten (erst Gesetzestext und Signaturen, dann Rümpfe) an `AustrianLawLean/MMHmG/Ergaenzung.lean`,
`AustrianLawLean/MABG/Ergaenzung.lean` und `AustrianLawLean/Fragen/GesundheitsberufeMmhmgMabg.lean`. Ohne RIS-Zugriff und ohne
Gesamtbau. Alle Zitate in „…“ und »…« stimmten mit den Texten überein, die sechs Fragen waren richtig.

## Funde

Klasse 1:
1. `durchfuehrung` verlangte die Spezialqualifikation nicht (§ 62 Abs 3 und 4).
2. Ein Heilbademeister mit bestandener Prüfung nach § 81 Abs 1 bekam für die Elektrotherapie `nein`.
3. `anerkennungW` gab `nein`, wo § 16 Abs 6 mit Ausgleichsmaßnahme anerkennt.
4. `gipsAntragW` wandte § 36 Abs 1a vor seinem Inkrafttreten an.

Klasse 2:
5. `drittlandGleichgestelltW` gab bei genau drei vollen Jahren `offen`.
6. `beginnDienstleistungW` gab bei offenem Unterschied dauerhaft `nein`.
7. `berechtigungEntstanden` gab aus einer notwendigen Bedingung ein `ja`.

Klasse 3:
8. Behördenfristen des § 16 MABG ohne Kalender.
9. Nachweis nach der Vorlage ausgestellt; Fortbildungszeitraum vor 2025; § 38 ohne die Tätigkeit; OTA ohne Dauer;
   `spezialBeginnZulaessig` ohne die Berufsgruppe (§ 68 Abs 1).

Klasse 4: ein nur entfaltender Satz als Schlüsselsatz; ein Satz-Docstring allgemeiner als der Beweis; Zählweise der drei
Monate; Beginn der BVwG-Suche.

## Erledigung

1 bis 9 im Code behoben: `durchfuehrung` hängt an `spezialW`; neue Eingaben `pruefung81` (als Lesart) und `erfassteTaetigkeit`;
`anerkennungW` offen statt nein; Stichtag 25. 4. 2014 für Abs 1a; drei Jahre zählen beide Randtage; `Nachpruefung.untersagt`
neben dem offenen Unterschied; `eintragungNichtEntgegenW`; die Fristen laufen über `behoerdenfrist`; unmögliche Eingaben
und angebrochene Zeiträume sind `offen`; Dauer und Berufsgruppe sind Eingaben. Klasse 4 in den Docstrings und im Kopf behoben.
