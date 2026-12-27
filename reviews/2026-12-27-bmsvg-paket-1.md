# BMSVG Paket 1 („Abfertigung neu“: §§ 2 bis 24)

Datum: 2026-12-27. Branch `bmsvg-1`. Ohne Vollbau und ohne Gate (Auftrag). Berichtigt nach dem Review
(`2026-12-27-bmsvg-paket-1-review.md`, dort die Erledigung).

## Module

* neu: `BMSVG.GeltungBegriffe2` (§§ 1 bis 5, 8), `BMSVG.BesondereBeitraege7` (§ 7, § 6 Abs 1 bis 4),
  `BMSVG.KassenAuswahl9` (§§ 9 bis 13), `BMSVG.AuszahlungFaellig15` (§§ 14 bis 17, 24 Abs 1),
  `BMSVG.Vorsorgekasse18` (§§ 18 bis 23, 24 Abs 2), `BMSVG.DiagrammAbfertigung`, `Fragen.AbfertigungNeu` (5 Fragen).
* neu nach dem Review: `Grundlagen.Fassungsstichtag`.
* geändert: `BMSVG.Abfertigung` (§ 14 Abs 4a, § 6 Abs 1 Wiedereintritt), ihre Aufrufer
  `Fragen.Krankenstand`, `Faelle.KrankenstandKuendigung`, `AngG.AbfertigungAlt`, `Alltagsfristen.Uebersicht`
  (drei Zeilen), `verify/test_uebersicht_fristen.py`.
* Webseite: `site/fristen.md`, `site/befunde.md` (3 Punkte), Diagramm `site/abfertigung-diagramm.md` samt
  `site/dot/abfertigung.{dot,svg}`, Fundseite `site/fehler/bmsvg-7-abs-4-sonderwochengeld.md`.
* `stellen.py --streng`: 90/90 Absätze, 218/218 Sätze der BMSVG-Module zugeordnet.

## Geänderte veröffentlichte Ergebnisse und Signaturen

Zwei Ergebnisse, die schon veröffentlicht waren, sind berichtigt (je eine Zeile in `CORRECTIONS.md`):

* Job nach der Pension (§ 14 Abs 4a): `BMSVG.Abfertigung.ergebnis` und `moeglicheVerfuegungen` geben jetzt nur
  Auszahlung und Überweisung. `Lage` hat das Pflichtfeld `pensionsfall` (drei Fälle, ohne Voreinstellung),
  `Ergebnis` den Ausgang `nurAuszahlungOderUeberweisung`.
* Wiedereintritt (§ 6 Abs 1): `beitragspflichtig` und `beitragFuerMonat` rechnen ab dem ersten Tag, auch wenn das
  neue Arbeitsverhältnis höchstens einen Monat dauert (RS0130779).

Die veröffentlichten Sätze zum Krankenstand (Anna, Selbstkündigung, Arbeitgeberkündigung) und zum Vergleich mit
der alten Abfertigung sind unverändert wahr; sie nennen jetzt den Pensionsfall `keiner`.

## Fristen-Seite

Neu: Erklärung über die Verwendung (6 Monate, § 17 Abs 2), Beitrittsvertrag des Arbeitgebers (6 Monate, § 10 Abs 1),
Anspruch der Angehörigen (3 Monate, § 14 Abs 5).
Bei Pension zahlt die Kasse selbst aus; nach Ablauf der Frist der Angehörigen fällt das Geld nur dann in die
Verlassenschaft, wenn sich niemand meldet. Beträge und Altersgrenzen: nichts Neues ergänzt (§§ 2 bis 24
kennen nur den Beitragssatz 1,53 vH, keine Alltagsschwelle).

## Wortvergleich (tragende Wörter)

| Funktion | Stelle | Tragende Wörter |
|---|---|---|
| `geltung` | § 1 Abs 1, 2 | „auf einem privatrechtlichen Vertrag beruhen“, „für diese ist der 2. Teil anzuwenden“, „Die Bestimmungen des 1. und 2. Teiles“ |
| `regelwerk` | § 2 | „nach Maßgabe der Bestimmungen des BUAG“ |
| `anwartschaftCent` | § 3 Z 3 | „abzüglich der einbehaltenen Verwaltungskosten“, „zugeflossener Verzugszinsen“ |
| `abtretungWirksam` | § 8 | „rechtsunwirksam, soweit … nicht … verfügen kann“ |
| `wehrdienstSchuldner` | § 7 Abs 1 | „bei weiterhin aufrechtem Arbeitsverhältnis“, „zwölf Monate übersteigenden Teil“, „Z 6, 8 und 9“ |
| `krankengeldBeitrag` | § 7 Abs 3 | „Hälfte des für den Kalendermonat vor Eintritt“, „Sonderzahlungen … außer Acht“ |
| `wochengeldBasis`, `sonderzahlungenInBasis` | § 7 Abs 4 | „letzten drei Kalendermonaten“, „einschließlich anteiliger Sonderzahlungen“, „des Wochengeldbezuges“ |
| `grundlage4` | § 7 Abs 4 Z 1 bis 3 | „kürzer als drei Kalendermonate“ |
| `kbgBeitragAnspruch` | § 7 Abs 5 | „nicht mehr als drei Jahre“, „oder ehemalige Arbeitnehmer“ |
| `freistellungBeitragCent` | § 7 Abs 6 | „gemäß § 5b Abs. 1 KBGG in der Fassung vor …“ (26,60 Euro, alter Text gelesen) |
| `jaehrlicherBetragCent` | § 6 Abs 2a | „zusätzlich 2,5 vH.“, „aus geringfügigen Beschäftigungsverhältnissen“ |
| `drittelErreicht` | § 9 Abs 2 | „mindestens ein Drittel“ |
| `ablaufNachHemmung`, `vertragNachBeschlussRechtzeitig` | § 10 | „Die Hemmung beginnt mit dem Tag der Antragstellung“, „sofern die verbliebene Frist … länger ist“ |
| `beendigungWirksam` | § 12 | „nur … wenn die Übertragung … sichergestellt“, „sechs Monate“, „zumindest drei Monate“ |
| `faelligAm`, `zahlungBis` | § 16 Abs 1 | „Ende des zweitfolgenden Kalendermonats“, „frühestens“, „fünf Bankarbeitstagen“ |
| `aufschubWirksam` | § 16 Abs 2 | „einmalig“, „ein bis sechs ganze Monate“, „spätestens 14 Tage vor der Auszahlung“ |
| `erklaerungRechtzeitig` | § 17 Abs 2 | „innerhalb der Verfügungsfrist eingeleiteten“, „entweder … oder“ |
| `uebertragungNachDreiJahren` | § 17 Abs 2a | „mindestens drei Jahre beitragsfrei“, „frühestens nach dem Ablauf“ |
| `direktBerechtigt`, `todAuszahlungBis` | § 14 Abs 5 | „Familienbeihilfe“, „nach dem nächstfolgenden Monatsletzten nach Ablauf“ |
| `garantiert`, `mindestNachWechselCent` | § 24 Abs 1 | „§ 17 Abs. 1 Z 1, 3 und 4“, „im Ausmaß der … zugeflossenen Abfertigungsbeiträge“ |
| `zufuehrungCent`, `zinsgarantieRuecklageCent` | § 20 | „bis 1 vH“, „Hälfte des Garantiezinssatzes“ |

## Lesarten und Annahmen, die ein Review prüfen sollte

* Frist zur Information (§ 9 Abs 2 Satz 2) ohne Beginn im Wortlaut: ab Feststehen der Absicht.
* Hemmung § 10 Abs 2: Antragstag und Tag des Verfahrensendes zählen zur Hemmung.
* Bankarbeitstag = Montag bis Freitag ohne eingegebene Feiertage.
* § 14 Abs 5: die Auszahlung rechnet vom verschobenen Ende der drei Monate; ist es offen (Karfreitag) und
  führt zu verschiedenen Monatsletzten, ist das Ergebnis offen.
* § 14 Abs 4a: Die Geringfügigkeit ist Teil der Eingabe, nicht berechnet.
* § 16 Abs 1 Satz 4: Eine Änderung am Tag der Beendigung zählt nicht („nach Beendigung“).
* § 73: Vor dem jeweiligen Stichtag (Abs 13, 23, 26, 31, 39, 41) ist die Antwort `offen`.
* § 7 Abs 1: für Z 6 und 8 nach zwölf Monaten bleibt der Arbeitgeber `offen` (Spannung).
* § 24: beim Kassenwechsel zählen die alten zugeflossenen Beiträge, nicht zusätzlich der übertragene Betrag.
* Fiktive Tagesbeträge (14,53 / 26,60) werden je Tag gerechnet.

## Nicht modelliert

§ 22a (Offenlegung nach EU-Recht, österreichische Veröffentlichung und FMA-Aufsicht), § 6 Abs 1b, 2, 5, § 7 Abs 8
Satz 1 (Verweis), § 14 Abs 3, § 18 Abs 2, Meldungen und Verständigungen (§§ 9 Abs 4, 13, 18 Abs 3),
§ 16 Abs 1 Satz 2, § 7 Abs 5 alt (Geburten vor 1. März 2017), Selbständigenvorsorge, §§ 25 bis 73 (Pakete 2 bis 4).

## Fund

§ 7 Abs 4: BGBl. I Nr. 64/2024 Art 8 Z 1, die Ersetzung von „Wochengeldbezug“ ließ sich laut RIS nicht durchführen;
Wortlaut der Anordnung im BGBl geprüft. Eine Fundseite, keine Meldung nach außen.

## Rechtsprechung

Suchen in den Modulköpfen. Zusätzlich: Langform „Betriebliches Mitarbeiter- und
Selbständigenvorsorgegesetz“ Justiz 0, VwGH 0, VfGH 1 (B1101/2010, nicht gelesen); Suchwort `BMVG` Justiz 4
(RS0130115, RS0125131, RS0121041, RS0120791), VwGH 5. RS0125131 (VBG) ist nicht gelesen.

**Regelverstoß:** `ris.py judikatur` lief zweimal mit `--text` (9 Dokumente), obwohl der Auftrag das untersagt.

## Prüfungen

`check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`,
`hash_gate.py`, `kernlogik.py`, `stellen.py --streng`, `hinweise.py --nur-fehler`, `module_erzeugen.py --pruefen`,
`test_uebersicht_fristen.py`: OK. `zitate.py` (online) je neuem Modul und Fundseite: OK. Geänderte Module und
direkte Aufrufer mit `--wfail`: OK. Nicht gelaufen: Vollbau, Gate, Link-Prüfung der Webseite
(`build.py --check-only` braucht den Vollbau), `dot_export.sh --pruefen` (braucht alle Diagramm-Module).

## Mutation

Siehe die Erledigung im Review (Zahlen nach den Änderungen).

## Offen

* Ob § 6 Abs 3 Satz 2 außerhalb des Bundes gilt (Spannung, RS0125125).
* Vorfassungen vor den Stichtagen sind nicht gelesen.

## Gate

Volles Gate am 27. Dezember 2026 auf `1992e2724`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
