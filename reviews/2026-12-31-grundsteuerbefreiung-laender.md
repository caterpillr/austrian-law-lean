# Review: Grundsteuerbefreiung Burgenland, Salzburg, Vorarlberg (31. 12. 2026)

Unabhängige Prüfung gegen die gespeicherten RIS-Texte, ohne Build und ohne RIS-Abruf. Zitate in „…“ per Teilstringvergleich geprüft (Abweichungen: F16). Klassen: 1 Ergebnis für einen Fall falsch, 2 Aussage sagt mehr als belegt, 3 Lesart zu markieren oder offen zu lassen, 4 Wortlaut oder Prosa.

## Befunde

- **F1 (1)** `AustrianLawLean/SlbgBautenGrStBG/Befreiung.lean`, `wirkt`, § 4 Abs 3 Z 2 und 3: Der Zweig `anzeige.jahr + 1 ≤ j` liefert `.ja`, ohne `nutzungBisOkt` und `baubehoerde` zu lesen; Beendigung 15. 11. 2010, Anzeige 1. 12. 2010, `baubehoerde := .nein` ergibt für 2011 `.ja`, ebenso Anzeige 30. 9. 2011 für 2012 (die Übereinstimmung wird nie festgestellt).
- **F2 (1)** `AustrianLawLean/VlbgGrStBG/Befreiung.lean`, `Fall.grossOderRollstuhl` / `gegenstand`, § 1 Abs 1 lit a: „mehr als fünf Personen“ wird nicht aus `personen` abgeleitet; `personen := 6`, Flag `false`, gefördert, 140 m² (ganz und neu) ergibt `.nein`, obwohl die Grenze 150 m² ist.
- **F3 (1)** `BgldGrStBG/Befreiung.lean` und `VlbgGrStBG/Befreiung.lean`, `rechtzeitigBis`, § 3 Abs 4 Bgld. / § 6 Abs 3 Vlbg. mit § 108 Abs 4 BAO: Der Postenlauf wird nicht eingerechnet (BAO-Text nicht im Zwischenspeicher, vor Änderung nachlesen); ein am 12. 9. 2025 aufgegebener, am 17. 9. eingelangter Antrag ist rechtzeitig, das Modell sagt für 2025 `.nein`, und weder Annahmen noch „Nicht modelliert“ nennen das.
- **F4 (2)** `AustrianLawLean/Fragen/GrundsteuerBefreiung.lean`, `frage_vlbg_miet_81`, § 1 Abs 1 lit a und b: Die Frage sagt nicht „ungefördert“, die Antwort „Nein“ gilt aber nur so; eine geförderte Mietwohnung mit 81 m² (höchstens 130 m² Nutzfläche) ist nach lit a befreit.
- **F5 (2)** `SlbgBautenGrStBG/Befreiung.lean`, Befunde und Annahmen zu „dieses Jahres“, § 4 Abs 3 Z 1: Der Wortlaut bezieht „dieses Jahres“ am nächsten auf „das Kalenderjahr …, das auf die Beendigung … folgt“; diese im Befund nicht erwogene Lesart hat eine Wirkung und ergibt für Anzeigen im Folgejahr dieselben Daten, „Sinnvoll wird sie nur“ beim Jahr der Anzeige ist daher falsch (bei Anzeige im Beendigungsjahr gelten dann Z 2 und 3, siehe F1).
- **F6 (2)** `SlbgBautenGrStBG/Befreiung.lean`, „Nicht modelliert“ und `befreitImJahr`, § 5 Abs 3: „ohne Rechtsfolge“ ist falsch, die Wiederherstellung gibt auf Antrag die Befreiung für die Restdauer wieder; nach Entzug 2015 und Wiederherstellung 2017 sagt das Modell für 2018 `.nein`.
- **F7 (2)** `BgldGrStBG/Befreiung.lean`, Befunde zweiter Punkt: § 2 Abs 3 enthält „mit Ablauf des Kalenderjahres“ nicht (er nennt den „nächstfolgenden 1. Jänner“).
- **F8 (2)** `BgldGrStBG/Befreiung.lean`, „Geltungsbeginn“ und Docstring `geltungsbeginn`, § 8 Abs 6: LGBl. 99/2024 änderte § 1 Abs 2, nicht § 1 Abs 1 (dieser samt § 2 Abs 2 in § 8 Abs 5 zu LGBl. 46/2019).
- **F9 (2)** `SlbgBautenGrStBG/Befreiung.lean`, „Geltungsbeginn“, § 7 Abs 2: Abs 2 erhält nur bereits gewährte Befreiungen nach den alten Gesetzen; dass jede vor dem 1. 7. 1998 beendete Bauführung nicht diesem Gesetz unterliegt, steht dort nicht.
- **F10 (3)** `SlbgBautenGrStBG/Befreiung.lean`, `nutzungGenuegt`, § 2 Abs 2 Z 1: „ständigen Wohnzwecken oder der gewerblichen Fremdenbeherbergung“ lässt Zusammenrechnen zu; 30 % Wohnen und 30 % Beherbergung sind in zwei getrennten `…Halb`-Feldern `.nein`, ohne ausgewiesene Lesart.
- **F11 (3)** `SlbgBautenGrStBG/Befreiung.lean`, `befreitImJahr` / `aufhebungJahr`, § 1 und § 2 LGBl. 69/2026: Ab 2027 ist auch Feststehendes `.offen` (Beendigung 2010, Jahr 2030: sicher `.nein`), und bis 2026 gewährte Befreiungen bleiben nach der im Kopf genannten Regel unberührt, ohne dass es dafür eine Eingabe gibt.
- **F12 (3)** `VlbgGrStBG/Befreiung.lean`, `Fall` / `gegenstand`, § 1 Abs 1: Die Voraussetzung „Neu-, Zu- und Umbauten sowie Erneuerungen von Wohnraum“ ist weder Eingabe noch Annahme; ein bloß erworbener, unveränderter Wohnraum mit passender Fläche ergibt `.ja`.
- **F13 (3)** `VlbgGrStBG/Befreiung.lean` `befreitImJahr`, `gegenstand`; `BgldGrStBG/Befreiung.lean` `befreitImJahr`: `.offen` verdrängt Feststehendes (Vollendung 2010, Jahr 2005; `personen := 0` bei `ganzjaehrig := false` oder erfüllter lit a; Bescheid 2010 ohne Neubau); dass in Vorarlberg der Tag der Vollendung die Fassung des § 1 bestimmt, ist zudem eine eigene, nicht belegte Übergangslesart.
- **F14 (3)** `SlbgBautenGrStBG/Befreiung.lean`, `Fall.bezugsfertig` / `wirkt`, § 4 Abs 5: „jedenfalls“ setzt nur den spätesten Beendigungstag, das Modell setzt Beendigung gleich Bezugsfertigkeit; eine Anzeige aus einem früheren Jahr wird entgegen „nimmt diesen Fall nicht an“ gerechnet (`.ja`).
- **F15 (3)** `VlbgGrStBG/Befreiung.lean`, `rundeCent` / `ewRundung`, § 8 Abs 3: Die Stichtagsregel gilt für den ganzen § 5 Abs 3, gesperrt ist nur die Einheitswert-Rundung; beide `rechtzeitigBis` nennen außerdem für die COVID-Hemmung keine Quelle (ob der Zeitraum für BAO-Fristen gilt, ist nicht belegt).
- **F16 (4)** `BgldGrStBG/Befreiung.lean`, Befunde: „um den Hundertsatz“ ist kein wörtliches Zitat (§ 4 Abs 1: „um den der Jahresbetrag“), „über 100“ muss „mindestens 100“ heißen; in `SlbgBautenGrStBG/Befreiung.lean` steht „Dieses Jahres“ groß statt wie im Text.
- **F17 (4)** Alle drei Module und `frage_bgld_entzug`: „mit Ablauf des Kalenderjahres“ lässt das Jahr eindeutig noch befreit, das ist keine offene Lesart; in Vorarlberg ist auch der Annahme-Punkt zu § 4 Abs 4 doppelt und unverständlich, und der Befund zu 80 m² nennt zweimal dieselbe Alternative.
- **F18 (4)** `BgldGrStBG` und `SlbgBautenGrStBG`, „Spannungen“: „Rechtsprechung nicht abgefragt“ widerspricht dem Abschnitt „Rechtsprechung“; im Burgenland ist der VwGH-Satz verstümmelt, und 81/17/0138 wird eingeordnet, obwohl nicht gelesen.
- **F19 (4)** `Fragen/GrundsteuerBefreiung.lean`: `frage_sbg_anzeige_vor_oktober` nennt die Annahmen Nutzung bis 1. Oktober und baubehördliche Feststellung nicht; `frage_vlbg_frist_wochenende` sagt „in jedem Fall“, obwohl die übrigen Voraussetzungen und das Ende 2045 gelten.
- **F20 (4)** `BgldGrStBG/Befreiung.lean`, Docstring `wirksamImJahr`: Die Tag-Zeilen enthalten „@key p3/abs2,“ mit Komma und eine leere Zeile mit Leerzeichen.

## Erledigung

| Nr. | Befund |
| --- | --- |
| F1 | Behoben: späte Anzeige (Abs 4) übernimmt das Ergebnis der Baubehörde (`nein` bleibt `nein`); Test `baubehoerde_nein`. |
| F2 | Behoben: Grenze lit a aus `personen > 5` oder Rollstuhl (`grenzeLitA`); Test `vlbg_sechs_personen`. |
| F3 | Nicht behoben, nur Annahme: Postaufgabe nach § 108 Abs 4 BAO ist nicht im Zwischenspeicher, daher nicht geprüft; in Annahmen (Bgld, Vlbg) genannt. |
| F4 | Behoben: Frage nennt „ungefördert“. |
| F5 | Behoben: Befund nennt beide Lesarten. |
| F6 | Behoben: Nicht-modelliert-Eintrag nennt die Wiederherstellung. |
| F7 | Behoben: „§ 5 Abs 1 und 2“. |
| F8 | Behoben: LGBl 99/2024 betrifft § 1 Abs 2. |
| F9 | Behoben: Befund zu § 7 Abs 2 beschränkt; pre-1998-Bauführungen `offen`. |
| F10 | Annahme ergänzt (keine Zusammenrechnung, Lesart); Zusammenrechnung nicht gerechnet. |
| F11 | Behoben: Gesamtzeitraum vor Aufhebungsgate; `nein` bleibt `nein`. |
| F12 | Behoben: Tatsachenfeld `baulich`. |
| F13 | Behoben: `nein` bleibt `nein`, Gate nur bei nicht entschiedenem Ergebnis; `personen := 0` bei fehlender Lage = `nein`. |
| F14 | Behoben: Anzeige vor Bezugsfertigkeit = `offen`. |
| F15 | Teilweise: Stichtag 2002 gilt jetzt für beide Rundungen; COVID-Hemmung als Lesart in Annahmen. |
| F16 | Behoben: Zitate und „mindestens 100“. |
| F17 | Nicht geändert: Die Lesart, dass das Jahr des Ablaufs noch befreit ist, bleibt als Lesart markiert, weil der Wortlaut nicht sicher entscheidet. |
| F18 | Behoben: Spannungen-Text, nicht gelesene Entscheidung entfernt. |
| F19 | Behoben: Annahmen in Frage und Modul. |
| F20 | Behoben: Kommas und Leerzeilen in Docstrings. |
