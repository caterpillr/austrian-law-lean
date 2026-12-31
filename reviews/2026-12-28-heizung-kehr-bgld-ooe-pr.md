# Review vor dem PR: Feuerpolizei und Heizung (Bgld., Oö., Sbg., Wien)

Unabhängige Gegenprüfung, zuerst blind aus Normtext, Fragen und Signaturen, danach gegen das Modell. Nur Zwischenspeicher, keine RIS-Abfragen. Klasse 1 = falsches Ergebnis, 2 = ungenau oder überzogen, 3 = Formulierung. Pfade ab `AustrianLawLean/`.

Blind gleich wie das Modell: die Grenzen 11 999/12 000 (Bgld), 12 000/12 001 (Wien), 15 000/15 001, 49 999/50 000, 70 000/70 001 (Oö § 31a, Sbg § 28, Bgld § 42a), Überdruck 5 und Unterdruck 10 Jahre, Anzeige bei Beauftragung und Wechsel, Salzburg Abs 3 Z 1 und Z 2. Die wörtlichen Gesetzeszitate der fünf Modulköpfe stehen im Normtext.

## Klasse 1

1. `BgldHKV/Ueberpruefung.lean`, `inspektionPflicht`, `siebzig_kw_grenze`, `ueber_70kw_beides`. Ergebnis für jede Anlage über 70 kW: alle 12 Jahre. Das Bgld. HKG § 36a (`LBG40029805`, LGBl. Nr. 79/2026, seit 25. 11. 2026) verlangt alle 5 Jahre ab Baujahr, über 290 kW alle 3 Jahre. Eine Verordnungsfrist verlängert die gesetzliche nicht. Außerdem verweist § 42a Abs 1 auf den 6a. Abschnitt („entsprechend dem 6a. Abschnitt“), dessen Ausnahmen (§ 36b, Wortlaut nicht im Zwischenspeicher) keine Eingabe haben. Der Kopf nennt den Widerspruch, das Ergebnis bleibt aber eine bestimmte Zahl. Korrektur: über 70 kW `.offen` liefern (oder Funktion und Sätze ausdrücklich `…Verordnung` nennen und die Gesetzesfrist als eigene Sicht daneben), `LBG40029805` im Kopf nennen.

## Klasse 2

2. `WHLKG/Ueberpruefung.lean`, `klimaDreiJahre`, `klimaZwoelfJahre`, `zwoelf_ueber_drei`. § 30 Abs 7 (Entfall, wenn die Kriterien des § 23a eingehalten werden) hat keine Eingabe; nur Prosa erwähnt ihn. Korrektur: Parameter `kriterien23a : Wertung` (Voreinstellung `.offen`), bei `ja` entfällt die Pflicht, bei `offen` Ergebnis `.offen`; Frage anpassen.
3. `WHLKG/Ueberpruefung.lean`, „Nicht modelliert“ zu § 23a: „Wann der Wechsel in Kraft trat, ist nicht geprüft“. Die gespeicherten Dokumente nennen es: `LWI40014759` 14. 7. 2021 bis 14. 7. 2026, `LWI40018232` seit 15. 7. 2026. Korrektur: Datum nennen und § 23a mit anderem Grund ausklammern; Prüfblatt („Fassung nicht datiert“) und Notiz in `uebergabe.json` mitziehen. Ebenso kann § 30 als „seit 15. 7. 2026“ (`LWI40018235`) angegeben werden.
4. `OoeLuftEG/Ueberpruefung.lean`, `feuerungsRhythmus`, Befund, `biogen_offen`, `ww_offen`; Frage `frage_ooe_biogen_30kw_offen`. „Der Text sagt nicht, welche Regel vorgeht“ ist zu stark: Ginge Z 2 bzw. Z 1 vor, hätte Z 3 lit b keinen Anwendungsbereich (ab 50 kW gilt schon lit a). Kumulativ gelesen ist ebenfalls jährlich zu prüfen. Korrektur: `.jaehrlich` liefern und als Lesart mit Gegenlesart nennen; bleibt `offen`, dann diese Überlegung im Befund angeben.
5. `site/befunde.md` und `befund` in `uebergabe.json`: Überschneidung „für Holzkessel“. Stückholz und Pellets sind standardisierte biogene Brennstoffe (§ 3 Z 12 lit b) und fallen nicht darunter. Korrektur: „für Anlagen mit nicht standardisierten biogenen Brennstoffen (etwa Stroh) und für Warmwasserbereiter ab 26 kW“.
6. `SbgHeizV/Inspektion.lean`, Kopf („für Anlagen vor dem 1. Juni 2020 `offen`“) und `vor_juni_2020_offen` („für Anlagen davor“). `vorStichtag` meint den Zeitpunkt des Sachverhalts; eine vor 2020 errichtete Anlage fällt heute voll unter Abs 1 und 3. Korrektur: „für Sachverhalte vor dem 1. Juni 2020“.
7. `BgldHKV/Ueberpruefung.lean`, `klimaWaermepumpePruefung` mit `vorStichtag = true`, `fassungsgrenze_offen`. Bei genau 12 000 W erfasste die frühere Fassung nichts („mehr als 12 kW“, Wärmepumpen nicht genannt), das Modell sagt `.offen`; bei 12 001 W war eine Klimaanlage sicher erfasst, ebenfalls `.offen`. Korrektur: 12 000 W `.nichtGeregelt`; darüber entweder die Anlagenart als Eingabe oder die Vergröberung im Docstring nennen.
8. Prüfblatt Abschnitt 1, „§§ 5 bis 30 … keine Rhythmen“, trifft nicht zu: § 14 Abs 8 Bgld. HKVO verlangt für die brandschutztechnischen Sicherheitseinrichtungen mindestens jährlich einen Funktionstest, § 21 Abs 3 wiederholte Prüfungen erdverlegter Lagerbehälter alle sechs Jahre. Korrektur: Prüfblatt berichtigen und beide Pflichten im Kopf unter „Nicht modelliert“ nennen.

## Klasse 3

9. `OoeLuftEG/Ueberpruefung.lean`, Befund „§ 31a Abs 1b schlägt die Ausnahme des Abs 1a“ (`automation_schlaegt_vertrag`): Beides sind Ausnahmen, es gibt keinen Konflikt; der Satz zeigt nur die Reihenfolge der `if`. Ebenso entfalten `unterdruck_laenger` und `anzeige_nur_bei_beauftragung` nur die Definition, stehen aber als Befund und in der Modultabelle. Korrektur: als ausgewiesen kennzeichnen, Befund zu 1a/1b streichen.
10. `OoeLuftEG/Ueberpruefung.lean`: `ww_offen` und `biogen_offen` behaupten Bereiche, prüfen aber nur 40 000 bzw. 30 000 W. Ergänzen: `feuerungsRhythmus 26000 true false = .offen`, `49999 true false = .offen`, `10000 false true = .offen`.
11. `OoeLuftEG/Ueberpruefung.lean`, `…Fassung` mit Stichtag 1. 6. 2025 (ein Abrufdatum), obwohl der Kopf den gleichen Wortlaut seit 11. 12. 2020 nennt. Korrektur: Stichtag 11. 12. 2020 oder die Begründung im Docstring richtigstellen.
12. `WHLKG/Ueberpruefung.lean`, Befund „nicht geregelt, kein Nein“ widerspricht der Antwort „Nein“ in `frage_wien_12kw_nicht_geregelt`. Befund auf „aus § 30 folgt keine Pflicht“ angleichen.
13. `BgldHKV/Ueberpruefung.lean`, Befund zu den Übergangsbestimmungen: § 72 regelt nicht nur Prüfbefugnisse und Anlagendatenblätter, sondern auch Emissionsgrenzwerte, eine Effizienzprüfung für Kessel (Abs 3) und Zähler. Korrektur: „enthalten keine Regel zu dieser Schwelle“.
14. `SbgHeizV/Inspektion.lean`, Modultabelle „§ 28 Abs 1 bis 3“: Abs 2 ist nicht modelliert, also „Abs 1 und 3“.
15. `Fragen/FeuerpolizeiHeizung.lean`, `frage_ooe_wechsel_anzeige_ja`: Die Pflicht trifft die verfügungsberechtigte Person; das in der Antwort sagen (ein Mieter ist es nicht ohne Weiteres).
16. „Ab 12 kW“ in einer Befundüberschrift und „nicht geregelt“ in „…“ sind teils eigene Wörter: nach Hausstil ‚…‘.

## Abschnitte „ohne Wirkung“ nachgelesen

Oö § 52 (Abs 6: erste Überprüfung bestehender Anlagen binnen zwei Jahren ab Inkrafttreten, abgelaufen) und Sbg § 38 (Abs 3 Z 1 nennt nur §§ 25, 26): kein Einfluss auf die modellierten Rhythmen. Bgld §§ 5 bis 30: siehe Nr. 8.

## Erledigung

| Nr. | Erledigung |
| --- | --- |
| 1 | Behoben: `inspektionPflicht` gibt über 70 kW `offen`; `inspektionVerordnung` und `inspektionGesetz` zeigen beide Wortlaute. |
| 2 | Behoben: Eingabe `kriterien23a`, Ausgang `entfaellt`. |
| 3 | Behoben: § 23a seit 15. 7. 2026 genannt. |
| 4 | Übernommen: `jaehrlich`, als Lesart mit Gegenlesart. |
| 5 | Behoben in der Übergabe; Befundzeile ersetzt. |
| 6 | Behoben. |
| 7 | Behoben: bis 12 000 W nicht geregelt; Vergröberung darüber im Docstring genannt. |
| 8 | Behoben: Prüfblatt und „Nicht modelliert“. |
| 9, 14 bis 16 | Behoben. |
| 10 | Behoben (`ww_grenze`, `lit_b_jaehrlich`). |
| 11 | Behoben: Stichtag 11. 12. 2020. |
| 12, 13 | Behoben. |
