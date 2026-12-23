# Review: VZKG § 26 Abs 3, heutige Entgeltobergrenze (Issue #57, teilweise)

Gegenstand: `VZKG/Valorisierung.lean` (neu), `VZKG/Basiskonto.lean` (Dateikopf), `Fragen/Basiskonto.lean`. Keine Rechtsauskunft.

Hinweis: Obergrenze von `urteil … = .nein`, Fragetexte und Fund 8 sind durch die Überarbeitung überholt, siehe `reviews/2026-12-23-pr1295-maintainer.md`.

## Blindantworten (vor Sicht auf den Code, nur §§ 26, 32, 36)

* Grenzen (Cent, normal/schutzbedürftig): 18. 9. 2016 bis 31. 12. 2018: 8000/4000; 2019/20: 8350/4175; 2021/22: 8597/4299; 2023/24: 9696/4848; 2025/26: 10651/5325; ab 2027 nach dem August 2026.
* (a) 95 Euro 2026, nicht schutzbedürftig: zulässig („ändern sich“ wirkt nach dem Wortlaut selbst). (b) 150 Euro: unzulässig. (c) 31. 12. 2018: 80/40; 1. 1. 2019: 83,50/41,75; 31. 12. 2026: 106,51/53,25; 1. 1. 2027: neuer Wert.
* Fallen: 53,25 (aus 40 gerechnet), nicht die Hälfte von 106,51; jede Anpassung gegen August 2016, keine Kette; auch Senkungen möglich; § 32 Abs 2 Z 3 verweist auf eine Z 2 des § 26 Abs 3, die es nicht gibt.

## Ergebnis

Kein Fehler der Klasse 1. Zahlen, Stufengrenzen und Indexwerte (100,5; 104,9; 108,0; 121,8; 133,8) stimmen mit der Blindrechnung und den Daten überein; `Valorisierung.lean` und `Fragen/Basiskonto.lean` übersetzen. **Das Gate ist aber rot** (Funde 1 und 2).

## Funde

1. **[3] Erzeugte Dateien fehlen.** `python3 tools/module_erzeugen.py --pruefen` scheitert: In `AustrianLawLean.lean` fehlt der Import von `VZKG.Valorisierung`, in `site/module.md` die Zeile. Erzeugen und mitnehmen.
2. **[3] Zitat-Gate.** `verify/zitate_gate.py` meldet für `Valorisierung.lean` ein nicht gefundenes Zitat (Spannung, § 32 Abs 2 Z 3; Bestand 0). Der Wortlaut ist richtig, die Datei nennt aber nur `NOR40181602`. `NOR40200923` beim Zitat ergänzen und das Gate erneut laufen lassen.
3. **[2] FMA und 41,73 Euro.** `Basiskonto.lean` („Die Beträge, die Finanzmarktaufsicht und Sozialministerium nennen (83,45 und 41,73 Euro)“) und der Befund in `Valorisierung.lean` („Wie die Behörden auf … 41,73 Euro kommen“) schreiben 41,73 auch der FMA zu. Die FMA-Seite nennt für Schutzbedürftige 40 Euro. Die Behörden weichen also auch voneinander ab; das gehört in die Spannung, die die 40 Euro weglässt. An `urteil` ändert sich nichts (40 = Gesetzestext).
4. **[2] Veraltete Sätze.** `Basiskonto.lean` sagt im selben Absatz weiter „das Modell rechnet daher **keine** Beträge hoch“; der Docstring von `valorisiere` „es rechnet damit keine tatsächlichen Beträge aus“; `site/befunde.md` (Basiskonto) „gültige valorisierte Beträge sind nicht belegt und werden nicht hochgerechnet“. Anpassen: gerechnet wird als eine Lesart in `Valorisierung.lean`.
5. **[2] `frage_basiskonto_entgelt`.** Die Antwort behauptet, 150 Euro lägen auch über 106,51 und 83,45 Euro; der Satz beweist nur `entgeltZulaessig gesetzlich false 15000 = false`. Besser `urteil 2026 false 15000 = .nein` (heute nur als `example`), und in der Frage „2026“ nennen: Für 2027 sagt `urteil` offen.
6. **[3] Nachfolgeindex nicht als Lesart benannt.** § 26 Abs 3 nennt den VPI 2015 „oder des an seine Stelle tretenden Index“. Nach meiner Kenntnis (hier nicht geprüft) gab es seit 2021 den VPI 2020 neben der weitergeführten Reihe VPI 2015. Das Modell rechnet 2021 bis 2025 fest mit der fortgeführten Reihe 2015; über den verketteten Nachfolger können sich Cent verschieben, und damit die Grenze von `urteil … = .nein` (10651/10652). Annahme 1 und „Geltungsbeginn“ sollten das sagen. Ebenso gilt „folgt nicht aus den veröffentlichten Indexzahlen“ nur für diesen Rechenweg.
7. **[3] 95 Euro: offen statt zulässig (Abweichung von der Blindantwort).** Vertretbar, weil Kundmachung und Behördenangabe entgegenstehen. Die Lesart `gesetzlich` („erst mit der Kundmachung“) hat im Wortlaut aber wenig Halt: Satz 1 sagt „ändern sich“, die Kundmachung steht in einem eigenen Satz. Der Kopf sollte das feststellen, ohne zu entscheiden.
8. **[3] Verweis ins Leere in § 32 Abs 2 Z 3** (`§ 26 … Abs. 3 Z 2`): richtig erkannt, steht aber nur in der Spannung. Nach AGENTS.md 8a gehört ein mutmaßlicher Textfehler nach `site/fehler/` mit Issue (vorher Fassungsgeschichte prüfen).
9. **[4]** `urteil 2016 false 1` und `urteil 2027 false 1` sind offen, obwohl 1 Cent nach jeder denkbaren Lesart genügt (2016 ab 18. 9.). Vorsichtig, nicht falsch.

## Geprüft ohne Fund

* Zitate aus § 26 Abs 3 wortgetreu; §-32-Zitat wortgleich (nur Fund 2). FMA-Satz (83,45), Infoblatt Stand 2020 und konsumentenfragen.at (83,45 und 41,73) richtig wiedergegeben.
* Sätze: `urteil_ja_gdw`, `urteil_nein_gdw`, `rechnerisch_mono`, `behoerdenangabe_nicht_rechnerisch`, `rateGerundet_weicht_ab`, `urteil_beispiele` sagen, was die Docstrings sagen. Fest verdrahtete Lesarten (Rundung, Basis August 2016, Dauer der Behördenangabe) sind benannt, außer Fund 6.
* `frage_basiskonto_95` entspricht `urteil`.
* Als „kein Einfluss“ nachgelesen: § 25 (Abs 3 nimmt Kreditkartenvorgänge vom Höchstentgelt aus, ändert den Betrag nicht; Abs 5 ist modelliert), § 34, § 35 (auch §§ 30, 31): Einstufung trifft zu.
* Rechtsprechung: Die Trefferliste Justiz zu § 26 zeigt genau RS0132481 und RW0000914 (weiter Entgeltbegriff); im sichtbaren Auszug kein valorisierter Betrag. Volltexte nicht gelesen.
* Nicht geprüft: Gesamt-Build, übrige Gate-Schritte.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Import und Modultabelle in `AustrianLawLean.lean` und `site/module.md` erzeugt. |
| 2 | Dokumentnummer des § 32 am Zitat in `VZKG/Valorisierung.lean` ergänzt. |
| 3 | 41,73 Euro nur noch dem Sozialministerium zugeschrieben; die 40 Euro der Finanzmarktaufsicht stehen in der Spannung. |
| 4 | Veraltete Sätze in `VZKG/Basiskonto.lean` und in `site/befunde.md` berichtigt. |
| 5 | `frage_basiskonto_entgelt` nennt 2026 und beweist auch `urteil … = .nein`. |
| 6 | Verwendung der Reihe VPI 2015 in den Annahmen als Lesart benannt. |
| 7 | Wortlautargument in der Spannung ergänzt; die Antwort bleibt offen. |
| 8 | Offen: Eine Seite unter `site/fehler/` braucht ein Issue und eine geprüfte Fassungsgeschichte; der Befund steht in der Spannung. |
| 9 | Keine Änderung: 2016 und 2027 rechnet das Modell nicht. |
