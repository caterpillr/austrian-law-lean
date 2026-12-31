# Review: WKJHG 2013 und K-KJHG, Pflegeverhältnisse (Gegenlesung vor dem PR)

Geprüft: `WKJHG/Pflege`, `WKJHG/Adoption`, `WKJHG/Strafen`, `KKJHG/Pflege`, `KKJHG/Einrichtungen`, `KKJHG/Strafen`,
`Fragen/PflegeverhaeltnisseWienKaernten`. Zuerst Normtext und Fragen, dann die Modelle. Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1 oder 2. Die nachgerechneten Grenztage (14., 18., 21., 22. Geburtstag, Acht-Tage-Frist über
Weihnachten, 56 Tage vor dem 12. und 16. Juli 2027, 16 Jahre Abstand) und die Höchstbeträge stimmen mit dem Text überein.
§ 12 Abs 1 bis 3 WKJHG 2013 ist in der Fassung zum 27. 8. 2026 wortgleich mit der geltenden.

## Klasse 3: überzogen oder unvollständig

1. **`WKJHG/Adoption.lean`, `## Rechtsprechung` und `auskunft`: Aufhebung des § 12 nicht erwähnt.** Die Funktion stützt sich
   auf § 12. Nach VwGH Ra 2024/11/0053, 30. 6. 2026 (Rechtssatz) hat der VfGH (G 155/2025 und G 209/2025, 17. 3. 2026) § 12 und
   § 15 Abs 4 zweiter Satz WKJHG 2013, LGBl 51/2013, mit Ablauf des 30. April 2027 aufgehoben (Kundmachung LGBl 7/2026). Die
   Abfrage lief für § 12 nur beim LVwG (`ris.py judikatur "KJHG Wr 2013 §12" --gericht Vwgh` findet den Rechtssatz). Ob die ab
   28. 8. 2026 geltende Fassung (LGBl 32/2026) von der Aufhebung unberührt ist, wurde hier nicht geklärt (im RIS trägt
   LWI40018339 kein Außerkrafttretensdatum; VfGH-Erkenntnis nicht gelesen). Vorschlag: im Kopf nennen und offen lassen oder am
   LGBl klären.

## Klasse 4: Text

2. **`volljaehrig_ohne_gruende`:** Der Docstring sagt „nie ‚nein‘, solange … keine Interessen anderer feststehen“. Bewiesen ist
   nur: volljährig und `interessenGefaehrdet = .nein` ergibt `.ja`. Der Fall `.offen` und Minderjährige sind nicht erfasst.
3. **`zehntausend_nur_z_2_5_6`** (`KKJHG/Strafen`): „sonst 7500 Euro“ steht im Docstring, der Satz beweist nur die Äquivalenz
   für 10 000.
4. **`## Befunde` in `KKJHG/Einrichtungen`:** „geeignete Träger und Schulbehörden (`traeger_ohne_anzeige`)“: Der Satz deckt nur
   die Träger nach § 15, die Schulbehörden nur ein Zahlenbeispiel nebenan.
5. **`frage_ktn_frist`:** „am 29. zu spät“ steht in der Antwort, der Satz enthält den 29. nicht (er steht in
   `frist_ueber_weihnachten`).
6. **`frage_ktn_lagerleiter`:** Die Antwort lässt „binnen sechs Wochen“ (§ 38 Abs 4) weg; nach Ablauf der Frist bleibt nur der
   Weg des Abs 6.
7. **`KKJHG/Pflege`, `## Geltungsbeginn`:** „Vor diesem Tag geben die Funktionen `none`“ gilt nicht für `anhoerungNoetig`, das
   den Tag nicht gegen `giltAb` prüft.
8. **`WKJHG/Adoption`:** `giltAb` ist der 1. 1. 2014, `WKJHG/Strafen` nennt nach § 57 Abs 1 den 16. 12. 2013. Das Ergebnis
   `none` dazwischen ist vorsichtig, der Kopf sollte den Grund (Abruf zum 20. 12. 2013 leer) als RIS-Lücke nennen.
9. `aufbewahrung` und `sechzehn_jahre_abstand` haben keinen Docstring.

## Stichproben zum Prüfblatt

* WKJHG §§ 0 bis 9a (gelesen §§ 3 und 4): keine Altersdefinition, keine Wirkung; bestätigt.
* WKJHG § 56: Abs 2 bis 5 ohne Übergangsregel zu LGBl 32/2026; bestätigt.
* K-KJHG § 30: Abs 6 verweist auf § 27 Abs 3, 4 und 7, nicht auf Abs 1; das `offen` für den Krisenpflegeplatz passt.
* Abfrage wiederholt: `"KJHG Wr 2013" --gericht Vwgh`, 4 Treffer, keiner zu §§ 38, 41, 44a, 49, 53; bestätigt. Vfgh: 0.


## Erledigung

| Fund | Was geschah |
|---|---|
| 3.1 Aufhebung § 12 | Im Modulkopf `WKJHG/Adoption.lean` mit Rechtssatz VwGH Ra 2024/11/0053 genannt; `auskunft` nimmt § 12 nur bis 30. 4. 2027 (`paragraph12Bis`), danach `offen`; Beispiele beidseits, Frage ergänzt. |
| 4.2 | Docstring `volljaehrig_ohne_gruende` an die Aussage angepasst. |
| 4.3 | Docstring `zehntausend_nur_z_2_5_6` angepasst. |
| 4.4 | Befund in `KKJHG/Einrichtungen` getrennt: Satz nur für Träger nach § 15. |
| 4.5, 4.6 | Antworten der zwei Fragen ergänzt. |
| 4.7 | `## Geltungsbeginn` nennt die Ausnahme `anhoerungNoetig`. |
| 4.8 | Der Unterschied zu `Strafen` steht im Kopf von `WKJHG/Adoption`. |
| 4.9 | Docstrings ergänzt. |
