# Review: Indexregeln der Naturschutzabgaben (Tirol § 19 Abs 5a, Vorarlberg § 13 Abs 4) und Tirol 2027

Gegenstand: `LandesAbg/NaturabgabenIndex.lean`, die Änderungen an `LandesAbg/Naturabgaben.lean`, `LandesAbg/NaturabgabenAllaussagen.lean` und
`Fragen/Naturabgaben.lean`. Zuerst eigene Antworten aus den gespeicherten Gesetzes- und Verordnungstexten, dann Vergleich. RIS nicht abgefragt.
Gebaut wurden `LandesAbg.NaturabgabenIndex`, `Fragen.Naturabgaben` und `Faelle.Landesabgaben1`.

**Ergebnis:** Kein Fund der Klasse 1. Die eigenen Grenztage und Rechenfälle stimmen mit dem neuen Modul überein (14. 11. 2024 nicht modelliert, damals
25 Cent; 15. 11. 2024 27,50; 1. 1. 2025 28; 31. 12. 2026 29; 1. 1. 2027 30; 1. 1. 2028 keine Verordnung; Vorarlberg bei Index mal 1,01: 41 und 20,5 Cent,
bei Index mal 2: 82 und 41 Cent). Die Wortlautzitate im neuen Modulkopf und die Beträge der drei Verordnungen stimmen. Die Judikaturtabelle stimmt mit
den festgehaltenen Trefferlisten. Die Einstufungen ‚ohne Wirkung‘ (§ 19 Abs 6 bis 8, § 20, Vorarlberg §§ 12 und 14) betreffen die Höhe je Einheit
nicht. Die Änderung an `satz` und `tirolVorhaben` für 2027 entspricht LGBl. Nr. 106/2026.

## Funde

1. **Klasse 2, Build bricht (`Faelle/Landesabgaben1.lean`, `fall_2027`).** Der Satz behauptet für 2027 noch `geltenderWertNichtGelesen`; `decide`
   widerlegt ihn. Richtig sind `.cent 600000` (20.000 m³ zu 30 Cent). Auch der Docstring, der Kopf (‚Für Anspruchsentstehung im Jahr 2027 ist keine
   Verordnung kundgemacht‘) und die Liste der verwendeten Verordnungen sind veraltet.
2. **Klasse 2, veraltete Aussage auf der Webseite (`site/steuern.json`, Naturschutzabgabe Tirol).** `satz` sagt ‚eine Verordnung für 2027 ist nicht
   kundgemacht‘. `quelle` und `grundlage` nennen nur die Verordnung für 2026.
3. **Klasse 2, Modultabelle (`LandesAbg/Naturabgaben.lean`, Zeile `-- Modultabelle:`).** Sie sagt ‚Tirol 2027 … nicht gelesen‘ und nennt den
   entfernten Satz `tirol_2027_nicht_gelesen` (jetzt `tirol_drei_jahre`). `AustrianLawLean.lean` und `site/module.md` sind nicht neu erzeugt:
   `module_erzeugen.py --pruefen` scheitert, Import und Zeile von `NaturabgabenIndex` fehlen.
4. **Klasse 2, Vorarlberg (`NaturabgabenAllaussagen.lean`, Kopf).** ‚die jährlich nach Abs 4 angepassten Sätze, die das Modell nicht kennt‘ und
   ‚der Satz gilt also für ihn nicht bewiesen‘ stimmen nicht mehr: `vbgSaetze` rechnet sie, `vbg_haelfte` beweist die Hälfte. Ebenso ‚Indexanpassung‘
   unter ‚Nicht modelliert‘ dort und im Ausgangsmodul (Vorarlberg).
5. **Klasse 3, Gültigkeit ab 2028 (`Naturabgaben.satz`, `tirolVorhaben`, Fassung `ab2027`).** Das Ausgangsmodul nennt für `ab2027` ohne Grenze
   30 Cent, `NaturabgabenIndex.verlautbart` sagt ab 1. 1. 2028 `none`. Nur der Docstring von `tirolVorhaben` erwähnt das Außerkrafttreten; bei `satz`
   und in den Annahmen fehlt es. Vorschlag: dort ‚`ab2027` meint für Tirol das Jahr 2027‘.
6. **Klasse 3, `@key 20000252/p19/abs5a` (`valorisiert`).** Der Schlüssel deckt alle Sätze des Absatzes, auch die Erhöhung durch Verordnung nach Abs 5
   als neue Ausgangsbasis, die unter ‚Nicht modelliert‘ steht, und die Kundmachungspflicht. Vorschlag: Schlüssel je Satz und `@nicht-modelliert`.
   `tools/stellen.py` meldet zu beiden Tags des Moduls außerdem fehlenden Text im Zwischenspeicher (`LTI40053222`, `LVB40038792`); nach dem Holen sind
   die übrigen Absätze des § 19 zuzuordnen.
7. **Klasse 3, Befund ‚senkt ein Anstieg des Index um weniger als rund 1,45 v.H.‘ (`vbg_kleiner_anstieg_senkt`).** Der Satz zeigt nur 1,0 v.H.
   (41 Cent) und 1,5 v.H. (42 Cent). Nachgerechnet stimmt die Aussage; bewiesen ist sie nicht für jeden Anstieg. Vorschlag: allgemeiner Satz oder
   ‚zum Beispiel um 1 v.H.‘.
8. **Klasse 3, Befund ‚ab 1,017 steigen sie (`abbau_grenzen`)‘.** Bewiesen ist nur der Faktor 1,017. Vorschlag: Folgerung aus `bleibt_stehen_gdw` für
   alle Faktoren ab 1017 ergänzen oder den Text auf das Beispiel beschränken. Die Überschrift ‚Kleine Beträge bleiben …‘ ist nur für 30 Cent gezeigt.
9. **Klasse 4, `stand/`.** `NaturabgabenIndex.lean` fehlt in `dateien` bei TNSchG § 19 und Vorarlberg § 13.
10. **Klasse 4, Sprache und Belege (`NaturabgabenIndex.lean`).** ‚bleiben 30 Cent je m³ … bei 30 Cent‘ (doppelt). Docstring von `ueber_fuenf_prozent`:
    ‚Die Grenze ist scharf genug, um über 5 v.H. zu liegen‘ ist unverständlich. ‚LGBl. Nr. 72/2025, das § 19 Abs 2 und 5 geändert hat‘: Die Novelle
    wurde nicht gelesen; die Zuordnung ist aus dem Fassungsvergleich und der Änderungsliste erschlossen und sollte so bezeichnet werden.

## Erledigung

| Fund | Was getan |
|---|---|
| 1 | `fall_2027` in `AustrianLawLean/Faelle/Landesabgaben1.lean` berichtigt (6.000 Euro, Antwort „Nein“), Kopf ergänzt. |
| 2 | `site/steuern.json`, Naturschutzabgabe Tirol: Werte und Quelle für 2027 (im Commit mit den gemeinsamen Dateien). |
| 3 | Modultabellenzeile in `LandesAbg/Naturabgaben.lean` berichtigt; `AustrianLawLean.lean` und `site/module.md` neu erzeugt (gemeinsame Dateien). |
| 4 | Kopf von `NaturabgabenAllaussagen.lean` und „Nicht modelliert“ im Ausgangsmodul angepasst. |
| 5 | Docstring von `satz`: `ab2027` ist der Stand zum 1. 1. 2027; die Befristung und `verlautbart` genannt. |
| 6 | Schlüssel satzweise vergeben, nicht modellierte Sätze als `@nicht-modelliert` mit Grund; `tools/stellen.py` ohne Fehler (eine Warnung: Fassungsvermerk bei Vbg § 13). |
| 7, 8 | Befunde auf die bewiesenen Zahlen beschränkt. |
| 9 | `dateien` in `stand/` ergänzt (gemeinsame Dateien). |
| 10 | Doppelung und Docstring berichtigt; zu LGBl. Nr. 72/2025 steht nur noch, dass es die letzte Änderung des § 19 ist und nicht gelesen wurde. |
