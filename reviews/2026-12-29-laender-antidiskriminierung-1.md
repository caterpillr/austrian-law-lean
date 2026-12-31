# Review: Antidiskriminierung Burgenland, Kärnten, Vorarlberg, Tirol (29. 12. 2026)

## Umfang
Die vier `Entschaedigung.lean` und `Fragen/AntidiskriminierungLaender.lean` gegen die RIS-Texte; zuerst blind zu Antworten und Beweisen. Abweichung im Blindschritt: nur die Tiroler Bewerbungsfrage. Kein RIS-Abruf, kein Lean-Lauf.

## Befunde

### Klasse 1 (falsches Ergebnis)
1. `TirGlBG/Entschaedigung.lean:177` `ersatzBewerbung`, `Fragen:78` `frage_tirol_bewerbung`: § 12 Abs 2 letzter Satz macht **jeweils** (lit a und b) den Betrag der Gehaltsstufe 2 DKl V maßgeblich. lit a muss `3 * gehaltsstufe2Cent` sein. Die Antwort „Ja, mindestens 9 000 Euro“ (aus dem Monatsbezug 3 000) ist falsch: Der Monatsbezug ist unerheblich.
2. `BgldGlBG:149` `mindestEntschaedigung`: `.belaestigungBeamte .ja` gibt `.keiner`. § 30 Abs 3 gilt für „die oder der Bedienstete“, auch öffentlich-rechtlich (§ 2 Abs 1 Z 1, § 32 Abs 9): mindestens 1 500 Euro. Kopf („vertraglich Bedienstete“) mitkorrigieren.
3. `TirGlBG:36-40, 201-221` (`pflichtverletzung`, `nurBehauptetRechtstraegerBeweist`): § 24 Abs 2 verlangt, dass die Person die Pflichtverletzung **glaubhaft macht**; „nur behaupten“ steht dort nicht (das ist Bgld. § 33 Abs 2). Auch gilt der Weg nur für Ansprüche nach § 13 Abs 1.

### Klasse 2 (fehlende Bedingung, Ausnahme oder Anspruch)
4. `TirGlBG` § 24 Abs 2 Satz 2: Der Kopf sagt, das Modell gebe bei geringfügiger, unbeabsichtigter Verletzung `offen`. Es gibt keine solche Eingabe; `.ja` liefert immer die Umkehr. Laut Text gilt dann Abs 1 (nicht offen).
5. `BgldGlBG:219` `entgeltPflichtverletzung`: Es fehlen die Ausnahme § 33 Abs 2 Satz 2 und die Bedingung „Glaubhaftmachung wegen der Pflichtverletzung nicht möglich“ als Eingabe (nur im Docstring). Kopf Z. 34 („ob er bei anderen Pflichtverletzungen gilt …: `offen`“) trifft nicht: Der Text nennt Anspruch (§ 23 Abs 1) und Pflichten, sonst gilt Abs 1.
6. `BgldGlBG:70-97` `Anspruch`: Die gewöhnliche Diskriminierung nach § 39 Abs 4 Satz 1 außerhalb der Hoheitsverwaltung (drei Jahre) fehlt ganz (Tirol hat `diskriminierungAllgemein`).
7. Belästigung, Rechtsträger als Beklagter: Er muss zusätzlich beweisen, dass Abhilfe nicht schuldhaft unterlassen wurde (Bgld. § 33 Abs 3 Satz 3, § 40 Abs 2 Satz 3; Tir. § 24 Abs 3 Satz 3, § 70 Abs 2 Satz 3). Weder modelliert noch unter „Nicht modelliert“.
8. `VbgADG:178` `beweisfolge` und Kopf: § 7 Abs 5 gilt nur für Behauptungen nach § 3 Abs 1 (für § 3 Abs 3 nur in den Fällen des § 9 Abs 4). Einschränkung fehlt.
9. `VbgADG:147` `bewerbungsersatz .ja .offen = .offen`: lit a steht fest, der Nachweis nach lit b ist nicht geführt und mit lit a kaum vereinbar; „feststehend schlägt offen“ verlangt `.mindestens` oder eine begründete Lesart.
10. `Fragen:41` und `frage_bgld_bewerbung`/`frage_tirol_bewerbung`: „kommt … dazu“ bzw. „zusätzlich“ eine Entschädigung. Der K-Kopf nennt das Zusammentreffen von § 18 und § 30 selbst `offen`. Bei Tirol umfasst der Schadenersatz nach § 12 Abs 1 und 2 schon beide Posten; „zusätzlich zum Mindestbetrag“ sagt weder der Tiroler noch der Bgld. Text. Als offene Lesart führen.
11. Übergang: Bgld. § 67 Abs 11 (§§ 7 bis 9 gelten nicht bei vor dem 1. 10. 2026 erfolgter Ausschreibung) und K § 79 Abs 14, 15 (u. a. § 41, auf den § 18 Abs 1 verweist) fehlen; die Köpfe nennen nur anhängige Verfahren.
12. „Nicht modelliert“ unvollständig: Vbg § 9 Abs 2 (Aufstieg: drei Monate Differenz bzw. höchstens 500 Euro), Abs 5 (Vermögensschaden statt Anfechtung), Abs 7 (Beamte: Dienstbehörde/LVwG); K § 32 Abs 3 (Ansprüche nach § 28 wegen § 14, drei Jahre) und die Beamtenfristen §§ 33, 34.

### Klasse 3 (Wortlaut, Dokumentation)
13. `BgldGlBG:25`, `TirGlBG:30`, `VbgADG:26` „keine Untergrenze / kein Mindestbetrag für die übrigen Ansprüche“: falsch für das Gesetz (Bgld. §§ 22, 26, 27; Tir. §§ 12, 16; Vbg § 9 Abs 1 lit a, Abs 2 lit a, Ansprüche nach § 7 Abs 1). Auf „Mindestbetrag der immateriellen Entschädigung“ beschränken.
14. Docstrings `fristFuer` (Bgld 107, K 84, Tir 105) „Beginn: Ablauf des Tages … des Zugangs bzw. der Beendigung“: Der Text sagt „ab Zugang“ und „mit dem Zeitpunkt der Beendigung“; „Ablauf des Tages“ nur bei Kenntnis. Die §-1486-Fristen haben dort keinen genannten Beginn.
15. Bgld § 22 Abs 2 Z 1 und K § 18 Abs 2 Z 1 sagen nicht, welche Monatsbezüge: „Monatsbezug der Stelle“ als Lesart kennzeichnen.
16. `TirGlBG`: Kopf sagt nicht, dass §§ 12 bis 24 unmittelbar nur Geschlecht betreffen und für die anderen Gründe über § 35 sinngemäß gelten. Z. 23: § 88 Abs 3 regelt Funktionsträger, keine Altfälle. Z. 52: Die Hemmung steht in § 23 Abs 11, nicht „§ 42 und folgende“.
17. `KtnLGlBG:46-47` „Beamtinnen (§ 26 ff.)“ falsch: § 26 ist „Sonstige Arbeitswelt“, der Beamtenaufstieg steht in § 23.
18. `VbgADG:16`: LGBl 40/2023 hat nicht nur Formulierungen geändert: § 7 Abs 1 erfasst seither auch § 3 Abs 3. „Dieselbe Beweislast“ und `geltungsbeginn` für solche Fälle einschränken.
19. `Fragen:68` (Vbg Kündigung): § 9 Abs 4 verweist nur auf § 7 Abs 5 und 6, nicht auf die Hemmung des Abs 7; der Satz „Ob … hemmt, ist nicht berücksichtigt“ streichen oder berichtigen.
20. `Fragen:49, 66` („Wie lange“) beginnen nicht als Ja/Nein-Frage, die Antworten nicht mit Ja/Nein/Offen. Z. 29: „Ein Bediensteter … Hat sie“. Z. 59-60: „höchstens 500 …, und dann ist offen … beide Fälle“ ist unklar.

## Gegenprüfung (richtig befunden)
- Beträge 1 500 (Bgld §§ 30, 39), 1 000 (K §§ 27, 30; Vbg § 7 Abs 3; Tir §§ 20, 67).
- Fristdauern aller vorhandenen Konstruktoren (Bgld § 32, § 39 Abs 4 Satz 2; K § 32 Abs 2; Vbg § 7 Abs 7, § 9 Abs 4; Tir §§ 23, 69).
- Bgld § 22 Abs 2 Z 2 und Tir lit b als Obergrenze mit GS 2; K Z 2 mindestens ein Betrag; Vbg lit a/b (2 Monatsentgelte, 500 Euro).
- K § 36 voller Beweis; § 24 Abs 2 Tirol fehlt in der alten Fassung (Stichtag 12. 11. 2026 stimmig); Vbg §§ 7, 9 alt: gleiche Beträge und Fristen.
- Geltungsbeginn K 1. 1. 2022, Tir 1. 6. 2026 laut Text; Bgld 1. 10. 2026 nur laut Modulkopf (RIS-Kopf). Frühere Fassungen Kärntens und Tirols (§§ 12, 20, 23, 67, 69) nicht nachprüfbar.

## Erledigung

| Nr. | Erledigung |
|---|---|
| 1 | behoben: `TirGlBG.ersatzBewerbung` nimmt in beiden Fällen den Betrag der Gehaltsstufe 2 (letzter Satz § 12 Abs 2); Frage angepasst |
| 2 | behoben: `BgldGlBG.mindestEntschaedigung` mit `belaestigungBeamte` (§ 32 Abs 9 verweist auf § 30) |
| 3 | behoben: `TirGlBG.beweisfolgePflicht` verlangt Glaubhaftmachung, „nur behauptet“ entfernt |
| 4 | behoben: Ausnahme des § 24 Abs 2 Satz 2 ist Eingabe `ausnahmeNachgewiesen`; Kopf angepasst |
| 5 | behoben: `BgldGlBG.beweisfolgeEntgelt` mit Ausnahme als Eingabe; Voraussetzung im Docstring |
| 6 | behoben: `BgldGlBG.Anspruch.diskriminierungAllgemein` (drei Jahre, § 39 Abs 4 Satz 1) |
| 7 | teilweise: Abhilfe-Zusatzbeweis als „Nicht modelliert“ benannt (Bgld § 33 Abs 3, § 40 Abs 2; Tir § 24 Abs 3, § 70 Abs 2), nicht als Funktion |
| 8 | behoben: Vbg-Kopf schränkt Beweislast-Satz auf § 3 Abs 1 ein; § 3 Abs 3 als nicht modelliert genannt |
| 9 | nicht übernommen: `bewerbungsersatz .ja .offen = .offen` bleibt. Der Nachweis nach lit b ist noch nicht geführt; „mindestens“ wäre erst feststehend, wenn der Nachweis scheitert |
| 10 | behoben: „zusätzlich“ im Fragen- und Kopftext durch Lesart und offen ersetzt (Konkurrenz § 18 Abs 2 / § 30 Ktn, § 12 Tir, § 22 Bgld) |
| 11 | behoben, nachgeprüft am Text: Bgld § 67 Abs 11 und Ktn § 79 Abs 14, 15 in „Nicht modelliert“ |
| 12 | behoben: Vbg § 9 Abs 2, 5, 7 und Ktn § 32 Abs 3, §§ 33, 34, 37 benannt |
| 13 | behoben für Bgld und Tir (Kopf auf die Entschädigung für persönliche Beeinträchtigung begrenzt); Vbg-Kopf enthält die Aussage nicht |
| 14 | behoben: Beginn der Frist je Absatz in den Docstrings |
| 15 | Lesart markiert (Bgld § 22 Abs 2 Z 1, Ktn § 18 Abs 2 Z 1) |
| 16 | behoben: Tir Geschlecht als Bezug (§ 24 Abs 1), Hemmung § 23 Abs 11, § 88 Abs 3 als nicht modelliert |
| 17 | behoben: Ktn-Beamtinnen auf §§ 33, 34, 37 umgestellt |
| 18 | behoben: § 3 Abs 3 seit 13. 7. 2023 in `diskriminierung` und in „Nicht modelliert“ |
| 19 | behoben: Hemmung für § 9 Abs 4 nicht anwendbar (Verweis nur auf § 7 Abs 5, 6); Fragentext berichtigt |
| 20 | behoben: Fragen mit „Wie lange“ in Ja/Nein-Form umgeschrieben; Antworten beginnen mit Ja, Nein oder Offen |

Nach den Änderungen: Build der fünf Dateien grün, `zitate.py` OK.
