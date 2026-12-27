# BMSVG Paket 1 („Abfertigung neu“: §§ 2 bis 24)

Datum: 2026-12-27. Branch `bmsvg-1`. Ohne Vollbau und ohne Gate (Auftrag), ohne Review.

## Module

* neu: `BMSVG.GeltungBegriffe2` (§§ 1 bis 5, 8), `BMSVG.BesondereBeitraege7` (§ 7, § 6 Abs 1 bis 4),
  `BMSVG.KassenAuswahl9` (§§ 9 bis 13), `BMSVG.AuszahlungFaellig15` (§§ 14 bis 17, 24 Abs 1),
  `BMSVG.Vorsorgekasse18` (§§ 18 bis 23, 24 Abs 2), `BMSVG.DiagrammAbfertigung`, `Fragen.AbfertigungNeu` (5 Fragen).
* geändert: `BMSVG.Abfertigung` (nur Kopf und ein Kommentar: Verweise auf die neuen Module), `Alltagsfristen.Uebersicht`
  (drei Zeilen, `wirkt_abfertigung`), `verify/test_uebersicht_fristen.py`.
* Webseite: `site/fristen.md`, `site/befunde.md` (3 Punkte), Diagramm `site/abfertigung-diagramm.md` samt
  `site/dot/abfertigung.{dot,svg}`, Fundseite `site/fehler/bmsvg-7-abs-4-sonderwochengeld.md`.
* `stellen.py --streng`: 90/90 Absätze, 218/218 Sätze der BMSVG-Module zugeordnet.

## Geänderte veröffentlichte Ergebnisse und Signaturen

Keine. Keine bestehende Funktion rechnet anders, keine Signatur geändert, darum keine Zeile in CORRECTIONS.md.
Nicht behoben, aber vermerkt (Kopf von `BMSVG.Abfertigung`): `ergebnis` sagt bei Tod immer „an Angehörige“
(die Verlassenschaft nach § 14 Abs 5 Satz 6 steht in `AuszahlungFaellig15.nachTod`) und kennt die Beschränkung
des § 14 Abs 4a nicht (`AuszahlungFaellig15.verfuegungen`).

## Fristen-Seite

Neu: Erklärung über die Verwendung (6 Monate, § 17 Abs 2), Beitrittsvertrag des Arbeitgebers (6 Monate, § 10 Abs 1),
Anspruch der Angehörigen (3 Monate, § 14 Abs 5). Beträge und Altersgrenzen: nichts Neues ergänzt (§§ 2 bis 24
kennen nur den Beitragssatz 1,53 vH, keine Alltagsschwelle).

## Wortvergleich (tragende Wörter)

| Funktion | Stelle | Tragende Wörter |
|---|---|---|
| `geltung` | § 1 Abs 1, 2 | „auf einem privatrechtlichen Vertrag beruhen“, „für diese ist der 2. Teil anzuwenden“ |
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
| `ablaufNachHemmung`, `fristNachBeschluss` | § 10 | „Die Hemmung beginnt mit dem Tag der Antragstellung“, „sofern die verbliebene Frist … länger ist“ |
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
* § 14 Abs 5: nominale drei Monate als Basis der Auszahlung; die Meldefrist rückt (`inFrist`).
* § 7 Abs 1: für Z 6 und 8 nach zwölf Monaten bleibt der Arbeitgeber `offen` (Spannung).
* § 24: beim Kassenwechsel zählen die alten zugeflossenen Beiträge, nicht zusätzlich der übertragene Betrag.
* Fiktive Tagesbeträge (14,53 / 26,60) werden je Tag gerechnet.

## Nicht modelliert

§ 22a (Nachhaltigkeits-Offenlegung), § 6 Abs 1b, 2, 5, Meldungen und Verständigungen (§§ 9 Abs 4, 13, 18 Abs 3),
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

`mutiere.py -j 1` auf den sechs neuen Modulen, nach Ergänzung von Grenzfall-Beispielen: 580 gültige Mutanten,
564 getötet, 16 überlebt, 48 ungültig. Überlebende: vertauschte Faktoren und gleichwertige Grenzen (`le`/`lt` bei gleichem
Ergebnis, Monatstag 1 in `monatsEndeNach`), Rundungsfälle um ein Cent (`wochengeldBasis`, `jaehrlicherBetragCent`),
zwei Grenzen ohne Beispiel am Randtag (`einwandRechtzeitig`, `fristNachBeschluss`), die Zweige von
`erklaerungRechtzeitig` für offene Fristen (nur Karfreitag oder vor 2000 erreichbar) und die Kästchenfarbe im Diagramm.

## Offen

* Review.
* Entscheidung, ob `BMSVG.Abfertigung.ergebnis` § 14 Abs 4a und Abs 5 Satz 6 selbst kennen soll (Signatur, Aufrufer).
