# Review 2026-12-31: Sanktionengesetz 2024 und Kriegsmaterialgesetz (unabhängige Gegenprüfung nur gegen den Gesetzestext)

- `KrMatG/Bewilligung.lean`: Ausnahmen § 5 Abs 2a und 3, Globalbewilligung § 3 Abs 5, Aufbewahrung § 4 Abs 2.
- `KrMatG/Strafen.lean`: Strafrahmen §§ 7 und 8 KMG.
- `SanktG/Strafbarkeit.lean`: §§ 16, 16a, 16b, 16e, 16g, 16h SanktG.
- `SanktG/Verwaltungsstrafen.lean`: Obergrenzen und Verjährung §§ 17, 18 SanktG.
- `Fragen/SanktionenKriegsmaterial.lean`: sechs Fragen mit belegenden Sätzen.

## Befunde

1. **Klasse 1**, `Verwaltungsstrafen` (Kopf, `Obergrenze`, `Verstoss.schwerwiegend/juristisch`) und `frage_sanktg_geldstrafe_schwer`: zitiert „§ 17 Abs 4 und 7“ und „§ 17 Abs 8“. § 17 hat nur Abs 1 bis 5; Umsatzgrenze und juristische Person bei Pflichtverletzungen stehen in **§ 18 Abs 7 und 8** (auch nicht in NOR40268368). Die Antwort der Frage nennt damit eine Bestimmung, die es nicht gibt. Fix: auf § 18 Abs 7/8 (NOR40268369) umstellen; § 17 Abs 4 bleibt nur für Transaktion/Dienstleistung.
2. **Klasse 1**, `verfolgungEnde`: rechnet `hemmungTage` in die Verfolgungsfrist ein. § 17 Abs 5 / § 18 Abs 4: „In die Frist für die **Strafbarkeitsverjährung** wird … nicht eingerechnet“. Fall: Tat 2. 6. 2026, 100 Tage BVwG: erwartet 2. 6. 2029, Modell rund 10. 9. 2029. Fix: Parameter bei der Verfolgungsfrist streichen.
3. **Klasse 1**, `Verstoss.obergrenze`: § 16g „Nach diesem Bundesgesetz ist nicht zu bestrafen“ erfasst auch §§ 17, 18; der Kopf von `Strafbarkeit` sagt das selbst und „das Modul folgt diesem Wortlaut“. Fall: humanitäre Transaktion nach § 16g: erwartet keine Strafe, Modell `some .bis150000`. Fix: Wertung `humanitaer` (Voreinstellung offen) auch für die Verwaltungsstrafen.
4. **Klasse 1**, `Kriegsmaterial16e.rahmen`, `GrobFahrlaessig.rahmen`: §§ 16e und 16h enthalten **keine** Klausel „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“. Fall: § 16e mit `anderesStrenger = true`: erwartet 6 Monate bis 5 Jahre, Modell `verdraengt`. Fix: Feld bei beiden streichen (oder als Konkurrenz-Lesart offen ausweisen).
5. **Klasse 1**, `Verstoss16.rahmen`, `Verstoss16a.rahmen`: „§ 29 StGB gilt sinngemäß“ (§ 16 Abs 2, § 16a Abs 2) fehlt und ist nicht als nicht modelliert genannt. Fall: drei Taten zu je 40 000 Euro, zusammenzurechnen: erwartet Rahmen 6 Monate bis 5 Jahre, Modell (je Tat) `nichtVonDieserNorm` bzw. bis 3 Jahre. Fix: Eingabe als zusammengerechneter Wert dokumentieren.
6. **Klasse 1**, `KrMatG.Strafen.Tat.rahmen`: § 7 Abs 3 fehlt, auch im Kopf nicht genannt. Fall: Material ordnungsgemäß der Grenzzollstelle gestellt und erklärt, ohne Bewilligung, noch nicht abgefertigt (`z1`, vorsätzlich): erwartet noch nicht strafbar, Modell `freiheitBisDreiJahre`. Fix: Tatsachen-Eingabe für Abs 3 (Abs 1 und 2).
7. **Klasse 1**, `VwTat.rahmen`: § 8 Abs 2 „Der Versuch ist strafbar“ fehlt. Fall: versuchter Auflagenverstoß (`handlung = false`, weil nicht vollendet): erwartet strafbar, Modell `tatbestandNicht`. Fix: Versuch als Eingabe oder als nicht modelliert nennen.
8. **Klasse 1**, `KrMatG.Strafen.fassungsstichtag`/Kopf: § 7 Abs 1 und 2a werden der Fassung BGBl. I Nr. 72/2011 (ab 30. 6. 2012) zugeschrieben. § 10 Abs 2e: „§ 7 Abs. 1 und 2a … in der Fassung BGBl. I Nr. 161/2013 treten mit 1. Jänner 2014 in Kraft“. Fall: Tat 1. 5. 2013: erwartet `none`, Modell `some …`. Fix: Stichtag für § 7 auf 2014-01-01 (und § 7 Abs 3: 1. 7. 2020, § 10 Abs 2g, beim Einbau beachten).
9. **Klasse 2**, `Verstoss16a.rahmen`: die Subsidiaritätsklausel steht in § 16a nur in Abs 1; dass sie auch die Qualifikation des Abs 2 verdrängt, ist eine nicht ausgewiesene Lesart (Fall: Wert 200 000 Euro, `anderesStrenger`: Modell sicher `verdraengt`). Fix: als Lesart nennen.
10. **Klasse 2**, `Tat.rahmen` (`euRecht`): „Ebenso ist zu bestrafen“ wird fest auf Abs 1 Satz 1 beschränkt, obwohl der Kopf die Frage offen nennt; gewerbsmäßig nach Abs 2 ergibt sicher „bis drei Jahre“. Der Kopf behauptet, die Frage stehe „in den Fragen“; dort steht sie nicht. Fix: offener Ausgang oder ausdrückliche Lesart mit Gegenbeispiel; Satz im Kopf berichtigen.
11. **Klasse 2**, `globalbewilligung`: gibt bei `abs1 = .ja` `.ja`. § 3 Abs 5 „**kann** … erteilt werden“, § 3 Abs 1 ist Ermessen (VwGH 97/01/1156). Fix: Ergebnis als „Erteilung möglich“ benennen, nicht als Bewilligung.
12. **Klasse 2**, `mitHumanitaer`: liefert `.nein` (nicht zu bestrafen) auch für `nichtVonDieserNorm` und `verdraengt`, obwohl die Konstruktoren „nicht straflos“ bzw. „strengere Strafe geht vor“ bedeuten (Fall 90 000 Euro: § 17 greift). Fix: eigener Ausgang oder Name „Strafe nach dieser Norm“.
13. **Klasse 2**, `Verstoss16.vorliegend`: Docstring „Verordnung nach § 2 Abs 1“; § 16 erfasst nur Z 1, 2 (Transaktion) und Z 7 (Dienstleistung). Fall: Verstoß nach Z 3 mit 200 000 Euro ergäbe nach Docstring den Strafrahmen. Fix: Ziffern nennen.
14. **Klasse 2**, `frage_sanktg_geldstrafe_schwer`: „Ja“ ohne Bedingung für „ein Unternehmen“. § 18 Abs 7 verlangt Führungsperson bzw. Kontrollmangel zu Gunsten der juristischen Person und gilt nur für die FMA „innerhalb ihrer Zuständigkeit“ (Abs 5: Finanzmarktteilnehmer). Fall Industriebetrieb: keine Geldstrafe nach Abs 7. Fix: Bedingungen in Frage und Antwort.
15. **Klasse 2**, `juristisch_schwer_umsatz`: Docstring „ist die Umsatzgrenze, nicht die feste Summe“; § 18 Abs 8 nennt beide („5 000 000 Euro oder 10 vH“), und der Kopf sagt, das Modul entscheide nicht. Fix: Docstring angleichen.
16. **Klasse 2**, Geltungsbeginn: § 23 Abs 3 nennt § 17 und § 18 **Abs 5 bis 8**, nicht § 18 Abs 1 bis 4; der Kopf von `Verwaltungsstrafen` weist auch diese der Fassung BGBl. I Nr. 5/2025 zu. Außerdem rechnen `verfolgungEnde`, `strafbarkeitEnde`, `befreitNach5Abs3`, `aufbewahrungBis` ohne Stichtag (Fall `aufbewahrungBis 2005` antwortet), während `Bewilligung` „die `…Ab`-Funktionen“ (es gibt nur eine) nennt. Fix: Kopf berichtigen und sagen, welche Funktionen keinen Stichtag prüfen.
17. **Klasse 3**: `Tatbild.euRecht` lässt „Durchfuhr“ weg; `Verstoss16a.wertCent` lässt „andere Vermögenswerte“ (§ 16a Abs 2) weg.
18. **Klasse 3**: In den Modulen fehlen `## Rechtsprechung` (VwGH zu § 3 liegt vor, kein Rechtsprechungssatz), `## Befunde` und in beiden KMG-Modulen `## Nicht modelliert` (u. a. § 5 Abs 1 und 2, § 4 Abs 3).
19. **Klasse 3**, Kopf `Verwaltungsstrafen`, zweite Lesart: nennt es offen, ob die schwere Stufe für § 18 Abs 1 gilt, zitiert aber den Wortlaut, der Abs 1 ausdrücklich nennt; keine Lesart. Fix: streichen.

## Geprüft ohne Befund

100 000 Euro inklusiv, 99 999,99 nicht (§§ 16, 16a); Rahmen §§ 16, 16a, 16b, 16e, 16h; § 16b Abs 2; Vorsatz-Annahme; Stichtag 24. 12. 2026 (23./24.); § 5 Abs 2a und 3 (Art, EU, Herkunft, lit a–e, Zweck); Globalbewilligung Ausschlüsse; `globalEnde` und `aufbewahrungBis 2026 = 31. 12. 2031` (Lesarten ausgewiesen); §§ 7, 8 Rahmen, Z 2 fahrlässig, 40 000/25 000; 150 000, 5 000 000/Zweifaches, 3 und 5 Jahre; Schlussteile der modellierten Sätze (§ 1 Abs 2, § 4 Abs 2, § 5 Abs 2a, § 7 Abs 1, § 8 Abs 1, §§ 16a, 16b, 16h) gelten im Modell für alle Ziffern; Fragen 1 bis 5.

## Nicht geprüft

Kein Build; Dokumentnummern (`NOR…`), Daten außerhalb der Texte (11. 2. 2025), VStG/StGB-Wortlaut, Rechtsprechung außerhalb der Datei zum KMG; `Grundlagen` nur Signaturen; §§ 16c, 16d, 16f nicht modelliert.

## Erledigung

| Nr | Klasse | Erledigung |
| --- | --- | --- |
| 1 | 1 | zuerst zu Unrecht abgelehnt, nach der zweiten Prüfung behoben: § 17 hat nur Abs 1 bis 5; Umsatzgrenze und juristische Person bei Pflichtverletzungen stehen in § 18 Abs 7 und 8 (`reviews/2026-12-31-sanktg-kmg-pr.md`, Fund 3). |
| 2 | 1 | behoben: `verfolgungEnde` ohne Hemmung; Hemmung nur bei `strafbarkeitEnde` (§ 17 Abs 5 Satz 2). |
| 3 | 1 | nicht behoben, offen: § 16g gilt nach dem Wortlaut auch für §§ 17, 18. Im Modul als offen benannt (Kopf `Verwaltungsstrafen`, Nicht modelliert), Wertung fehlt dort. Siehe PR.md. |
| 4 | 1 | behoben: `anderesStrenger` aus `Kriegsmaterial16e` und `GrobFahrlaessig` entfernt (keine Klausel im Wortlaut). |
| 5 | 1 | im Kopf benannt: § 29 StGB (Zusammenrechnung) nicht modelliert, Gesamtwert ist eine Eingabe. |
| 6 | 1 | behoben: § 7 Abs 3 als Tatsache `zollNichtAbgefertigt` (noch nicht strafbar). |
| 7 | 1 | im Kopf benannt: Versuch (§ 8 Abs 2) nicht modelliert. |
| 8 | 1 | behoben: § 7 Stichtag 2020-07-01 (strenger als 2014-01-01, wegen Abs 3); § 8 eigener Stichtag 2012-09-01 (`inVwFassung`). |
| 9 | 2 | behoben: Subsidiarität in § 16a nur für Abs 1 (Verdrängung nur im Rahmen „bis drei Jahre“), Abs 2 ohne Klausel; im Kopf als Lesart. |
| 10 | 2 | behoben im Kopf: die Frage steht nicht in den Fragen, der Punkt ist offen (PR.md). |
| 11 | 2 | behoben im Docstring: `ja` heißt Voraussetzungen bejaht, Erteilung als Ermessen. |
| 12 | 2 | behoben im Docstring: `nein` heißt nach dieser Norm keine Strafe, aus welchem Grund auch immer. |
| 13 | 2 | behoben: Docstring nennt § 2 Abs 1 Z 1, 2 und 7. |
| 14 | 2 | behoben: Frage und Antwort nennen Finanzmarktteilnehmer, Führung oder Kontrollmangel (§ 17 Abs 7). |
| 15 | 2 | behoben: Docstring nennt die Summe von 5 Mio oder 10 vH, ohne Wahl. |
| 16 | 2 | behoben: Geltungsbeginn berichtigt (§ 17 ab 2026; § 18 Abs 1 bis 4 ab 2025-02-11; § 18 Abs 5 bis 8 ab 2026-01-01); welche Funktionen den Stichtag nicht prüfen, steht im Kopf. |
| 17 | 3 | behoben: Docstrings ergänzt (Durchfuhr, andere Vermögenswerte). |
| 18 | 3 | behoben: Abschnitte `## Rechtsprechung`, `## Befunde`, `## Nicht modelliert` in allen Modulen. |
| 19 | 3 | behoben: Lesart gestrichen, der Wortlaut nennt § 18 Abs 1 ausdrücklich. |
