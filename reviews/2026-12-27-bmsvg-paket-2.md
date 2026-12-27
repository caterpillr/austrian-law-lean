# BMSVG Paket 2 (§§ 25 bis 44: Konto, Kosten, Zuweisung, Veranlagung, Insolvenz, Aufsicht)

Datum: 2026-12-27. Branch `bmsvg-2`. Ohne Vollbau und ohne Gate (Auftrag).

## Module

* neu: `BMSVG.Kontonachricht25` (§§ 25, 27, 33), `BMSVG.Kassenkosten26` (§ 26), `BMSVG.KassenZuweisung27a` (§ 27a),
  `BMSVG.Veranlagung28` (§§ 26a, 28 bis 31, 39, 40, 42, 42a, 43, 44), `BMSVG.KassenInsolvenz34` (§§ 32, 34 bis 38, 41),
  `Fragen.Vorsorgekasse` (4 Fragen).
* geändert: `Alltagsfristen.Uebersicht` (Zeile `bvKasseAufforderung`, Beginn `zusendungSchreibenKasse`),
  `verify/test_uebersicht_fristen.py`, `site/build.py` (nur `FRAGEN_GRUPPE`).
* Webseite: `site/fristen.md` (1 Zeile), `site/befunde.md` (2 Punkte), zwei Fundseiten
  `site/fehler/bmsvg-27a-abs-4-verweis.md` und `bmsvg-10-abs-3-verweis-27a-abs-7.md`.
* `stellen.py --streng`: 105/105 Absätze, 307/307 Sätze der fünf Module zugeordnet (23 Dokumente).
* Kein Entscheidungsbaum (Auftrag).

## Geänderte veröffentlichte Ergebnisse und Signaturen

Keine geänderten Ergebnisse, daher keine Zeile in `CORRECTIONS.md`. Alle Funktionen der fünf Module sind neu.
`Alltagsfristen.Uebersicht.Zeile` und `.Beginn` haben je einen Konstruktor mehr; Aufrufer außer der Wurzeldatei gibt
es nicht.

## Fassungen

* § 26 Abs 1 und 3 Z 2, §§ 30, 31, 43, 44 rechnen mit Datum: ab 1. Oktober 2024 (BGBl. I Nr. 119/2024; § 26 ab
  2003) bis 31. Dezember 2027. Dazu nach dem Review: § 25 Abs 2 (31. Juli ab Geschäftsjahr 2019), Abs 3 Satz 3 und
  Abs 4 (ab 1. Oktober 2024), Abs 6 (ab 2008), § 35 Abs 1 (2003 bis 2027), § 35 Abs 2 (2003 bis 2027).
* Ab 1. Jänner 2028 (BGBl. I Nr. 88/2026) sind §§ 26, 28 bis 32 und 35 bis 45a neu. Nur § 26 (Sätze 0 bis 2,5 vH,
  Vermögensverwaltung 0,6 vH) und das Verbot des Sanierungsverfahrens sind nachgezogen; die übrigen Neufassungen
  sind **offen** und nicht modelliert.
* §§ 27a, 27 Abs 8 und 25 ab 2005 bzw. 2019 (§ 73 Abs 4, 26, 32). Die übrigen Funktionen haben kein Datum; gelesen
  ist die am 27. Dezember 2026 geltende Fassung.

## Wortvergleich (tragende Wörter)

| Funktion | Stelle | Tragende Wörter |
|---|---|---|
| `nachrichtRechtzeitig` | § 25 Abs 2 | „bis zum 31. Juli“, ab Geschäftsjahr 2019 |
| `pflichtinhalt` | § 25 Abs 2 Z 1–6 | Z 5 „Zinsertrag“, Schlussteil zum nicht gutgeschriebenen Ertrag |
| `verfuegungsInfoRechtzeitig` | § 25 Abs 3 | „binnen eines Monats“ nach der Verständigung |
| `leistungAmStichtag` | § 25 Abs 6 | „mindestens zwölf Monaten ab dem Bilanzstichtag“, „jeden dritten Bilanzstichtag“, „um mehr als 30 Euro“ |
| `haftungCent` | § 25 Abs 5 | „im Ausmaß der … überwiesenen Beiträge“ |
| `abfuhrTag`, `abfuhrCent` | § 27 Abs 8 | „zum Zehnten des zweitfolgenden Kalendermonats“, „zur Gänze“ |
| `anteilCent` | § 33 Abs 2 | „zum Jahresanfang zuzüglich der Abfertigungsbeiträge“ |
| `spanneBp` | § 26 Abs 1 | „zwischen 1 vH und 3,5 vH“ (bis 2027) |
| `altKostenHoechstensCent` | § 26 Abs 2 | „1,5 vH“, „höchstens aber 500 Euro“ |
| `einleiten` | § 27a Abs 1 | „oder für die noch kein Verfahren“ (beide Lesarten) |
| `aufforderungRechtzeitig` | § 27a Abs 2 | „nach der Zusendung des Schreibens beim Arbeitgeber“ |
| `vertragBesteht` | § 27a Abs 6 | „mit dem Zugang“ |
| `grundSatzBp`, `satzBp` | § 30 Abs 3, 7, 8 | „bis zu“, „höchstens“, „jeweils um 50 vH erhöht“ |
| `htmZulaessig` | § 31 Abs 1 Z 3a | direkt oder Spezialfonds (einziger Anteilinhaber), Risikogewicht „höchstens 20 vH“ (lit a, b), „feste Laufzeit“, „gesonderte Widmung“, „für zulässig erklärt“, „Liquiditätsplan“ |
| `gesamtZufuehrungCent` | § 20 Abs 2, § 30 Abs 7 bis 9 | „bis 2 vH“, „zusätzlich“, „bis 1,5 vH“ |
| `strafdrohung` | § 44 | Z 5 nur „§ 30 Abs. 2“ |
| `zugriff` | § 34 | Exekution „nur“ auf das Veranlagungsvermögen |
| `uebertragungPflicht` | § 41 Abs 1 | „nach Einholung von deren Zustimmung“ |

## Rechtsprechung

Abgefragt am 27. Dezember 2026; Trefferzahlen und Suchformen je Modul im Dateikopf. Verwertet: OGH RS0134053
(Haftung nur in Höhe der überwiesenen Beiträge), 8ObA96/21g (keine Haftung der Kasse aus § 27 Abs 8), 8ObS1/18g
(Insolvenz-Entgelt-Fonds, offene Beiträge der letzten zwei Jahre) und RS0120791 (Kostenersatz nach BMVG, nur im Kopf
erwähnt). Die beiden Entscheidungen 8ObA96/21g und 8ObS1/18g sind nach dem Review im Volltext gelesen.
Sonst zu §§ 25 bis 44 nichts gefunden. Die Suchen waren überwiegend Normsuchen in der Kurzform; die Langform des
Gesetzes und Suchen ohne Paragraf wurden nicht für alle Bestimmungen gemacht.

**Regelverstoß:** `ris.py judikatur` lief zweimal mit `--text` (Auftrag: immer ohne); dabei kamen drei Entscheidungen
im Volltext (von höchstens acht).

## Spannungen und Wortlautfragen

Keine Spannung mit `**Art:**` geführt (kein Rechtssatz dazu); Wortlautfragen stehen im Kopf der Module. Die
wichtigsten: § 27a Abs 1 („oder“), Beginn der Dreimonatsfrist (Absenden oder Zugang), § 30 Abs 9 bei nur einem
Wahlrecht und ob beide Wahlrechte je zusätzlich dotieren, § 33 Abs 1 Satz 2 (Tod fehlt in der Aufzählung), § 38 Abs 2 bei nicht ausreichendem Vermögen (anteilige
Verteilung ist eine Lesart).

## Fundstellen mit Fehlern

* Seiten angelegt (am BGBl geprüft): § 27a Abs 4 Satz 4 „nach dem zweiten Satz“ (so seit BGBl. I Nr. 36/2005);
  § 10 Abs 3 verweist auf den seit 2017 aufgehobenen § 27a Abs 7 (BGBl. I Nr. 118/2016).
* Nur hier: § 39 Abs 3 „MV-Kassenwesen“ (alter Name), § 25 Abs 5 „zu Verfügung“, § 41 Abs 3 „Amtsblatt zur Wiener
  Zeitung“ (die Fassung ab 2028 nennt EVI). Nichts nach außen gemeldet.

## Fristen- und Beträge-Seiten

Neu auf der Fristen-Seite: drei Monate nach dem Schreiben der Krankenkasse zum Vertragsabschluss (§ 27a). Die
Kontonachricht bis 31. Juli ist eine Pflicht der Kasse und keine Frist für Leserinnen und Leser, daher nicht
aufgenommen. Kostensätze nicht auf der Beträge-Seite ergänzt.

## Prüfungen

`lake build` der neuen Module, der Fragen und von `Alltagsfristen.Uebersicht` mit `--wfail`; `stellen.py --streng`,
`hinweise.py` (Module und `--nur-fehler`), `spannung-namen.py`, `zitate.py` online je Datei, `check_sources.sh
--ohne-tests`, `zitate_gate.py`, `hash_gate.py`, `kernlogik.py`, `test_ris/gesetze/rechtsprechung/uebersicht_*.py`,
`doppelte-saetze.py`.

## Mutation (`-j 1`)

Stand vor dem Review; die Angaben zu `gesamtZufuehrungCent` sind überholt, siehe den nächsten Abschnitt.

| Modul | Mutanten (gültig) | getötet | überlebt |
|---|---|---|---|
| `Kontonachricht25` | 130 | 130 | 0 |
| `Kassenkosten26` | 84 | 83 | 1 |
| `KassenZuweisung27a` | 89 | 88 | 1 |
| `Veranlagung28` | 340 | 335 | 5 |
| `KassenInsolvenz34` | 83 | 83 | 0 |

Definitionen ohne Killer: keine. Ohne gültigen Mutanten: `zuzuweisen`, `vorlageFmaRechtzeitig`. Der erste Lauf hatte
50 Überlebende und zwei Sätze, die nur einen unbenutzten Parameter prüften; die Parameter (`abfuhrCent`,
`vertragBesteht`) sind entfernt, Grenzfälle ergänzt. Die sieben Überlebenden halte ich für gleichwertig:

* `kuendigungWirksam`, `le` gegen `lt`: drei Monate nach einem Tag ergeben nie den 31. Dezember.
* `abzugSpanneCent` und `zusatzZufuehrungCent`, Aufrundungssummand 9998: der Rest 1 kommt bei diesen Sätzen nicht vor.
* `gesamtZufuehrungCent` (zwei): solange die Pflichtzuführung nicht null ist, begrenzt ohnehin das 0,1-vH-Maß.
* `veroeffentlichungRechtzeitig` (zwei): `vorlageFmaRechtzeitig` und `bisJahresmitte` sind inhaltsgleich.

Jeder Satz hat einen brechenden Mutanten (für `Kontonachricht25` nach der letzten Ergänzung neu geprüft).

## Mutation nach dem Review (geänderte und neue Definitionen, `-j 1`)

| Modul | Mutanten (gültig) | getötet | überlebt |
|---|---|---|---|
| `Kontonachricht25` (6 Definitionen) | 61 (50) | 46 | 4 |
| `Kassenkosten26` (1) | 3 (3) | 3 | 0 |
| `KassenZuweisung27a` (6) | 63 (52) | 48, nach neuen Grenzfällen auch die 4 übrigen | 0 |
| `Veranlagung28` (10) | 91 (85) | 82, nach neuem Grenzfall 83 | 2 |
| `KassenInsolvenz34` (3) | 19 (18) | 18 | 0 |

Die sechs Überlebenden halte ich für gleichwertig: `nachrichtRechtzeitig` (vier Mutanten des Vergleichstags
31. Dezember: jeder Tag im Geschäftsjahr gibt dieselbe Antwort, weil der Stichtag ein 1. Jänner ist);
`zufuehrungBisCent`, Aufrundungssummand 9998 (bei den Zielen 100 und 200 kommt der Rest 1 nicht vor);
`gesamtZufuehrungCent`, vertauschte Wahlrechte im Aufruf von `zielRuecklageBp` (symmetrisch).

Die ungültigen Mutanten brechen schon die Definition. Sätze ohne brechenden Mutanten in diesem Lauf sind die
unveränderten (er mutierte nur die geänderten Definitionen).

## Offen

* Neufassungen ab 2028 (§§ 27b, 27c, 28 bis 32, 33a, 35 bis 45a) nicht modelliert.
* § 26: gelesen sind die Stammfassung (`NOR40033042`, Stand 1. Februar 2003: 1 bis 3,5 vH, 1 bzw. 0,8 vH) und die
  geltende; die Fassungen dazwischen nicht.
* § 70 (Staffel für Altfälle), §§ 45 bis 73 und Anlagen: Pakete 3 und 4.
* VwGH nur zu §§ 27 und 27a gezielt abgefragt.

## Gate

Volles Gate am 27. Dezember 2026 auf `149eaa23e`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
