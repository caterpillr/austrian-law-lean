# Seite „Lehrpläne“ (31. Dezember 2026)

Auftrag: PLAN.md, TODO „Seite Lehrpläne“. Neu: `site/lehrplaene.md` im Menü „Alltag“ und auf der Übersichtsseite, die Tabelle wird aus
`site/lehrplaene.json`, `site/katalog.json` und `stand/` erzeugt (`tools/lehrplaene_seite.py`, Test `verify/test_lehrplaene.py` im Gate).
37 Vorschriften neu in `site/katalog.json` (112 Bestimmungen), zwei „bekannte Lücken“ dort damit geschlossen (HTL 1986, Lehrgang für
Früherziehung). `site/umfang.json` wurde nicht neu gezählt.

## Nachgebaut

`Lehrplaene/` (Schema und sechs Verordnungen: Volksschule, Mittelschule, AHS, Polytechnische Schule, Berufsschule, Sonderschule; nur die
Paragrafen am Anfang), `SchOG/Lehrplanautonomie.lean` (§ 6 Abs 1b und 3 SchOG) und `Fragen/Lehrplaene.lean` (vier Fragen). Die
Stundentafeln sind nicht gebaut (PLAN.md).

## Suche nach Lehrplänen ohne das Wort im Titel

Gesucht wurde in den Titeln von `site/umfang.json` (ohne RIS-Abfragen). Zusätzlich gefunden: die Kärntner landwirtschaftliche
Schulverordnung (20000290). Ausgeschieden: Burgenland 10000210 und 10000211 (Errichtung von Berufsschulen), Oberösterreich 20000466,
Salzburg 20000967, Tirol 20000567 (Schulorganisation ohne Lehrplan), Vorarlberg 20000319 (Schulversuch Schulzeit), Bund 10009303
(Kurzschrift-Systemurkunde), Schulversuche Niederösterreich 20000777 (Ausbildungsplan als PDF), 20000802, 20000803, 20001386 und
Burgenland 10000524 (Stundentafeln und alte Schulversuche), Bildungsstandardsverordnung, Religionsunterrichtsgesetz. Die Kärntner
Fischereilehrplanverordnung (20000716) ist kein Schullehrplan (Unterweisungen nach dem Fischereigesetz, im RIS nur § 0); sie steht auf der
Seite so gekennzeichnet und nicht im Katalog. Für Wien wurde keine Verordnung zu land- und forstwirtschaftlichen Lehrplänen gefunden.

## Einstufung je Vorschrift

Die Gründe stehen je Eintrag in `site/katalog.json`. Regel: Nur Anlagen zählen; Stundentafeln bleiben Ziel (`rahmen_offen`). In der
Steiermärkischen Fachschulverordnung zählen nur die Anlagen A4 und B11 (Lehrstoff), die übrigen sind Stundentafeln.

| Bund/Land | Gesetzesnummer | Vorschrift (Schulart) | Anlagen im RIS | Katalog | Am Text gelesen |
|---|---|---|---|---|---|
| Bund | 10009275 | Volksschule und Vorschulstufe | 6 | schon im Katalog (6) | Dokumentliste; nicht neu eingestuft |
| Bund | 10009286 | Minderheiten-Volksschulen (Burgenland, Kärnten) und Unterricht in Minderheitensprachen | 3 | schon im Katalog (3) | Dokumentliste; nicht neu eingestuft |
| Bund | 20007850 | Mittelschule | 11 | schon im Katalog (11) | Dokumentliste; nicht neu eingestuft |
| Bund | 10010046 | Polytechnische Schule und Berufsvorbereitungsjahr | 2 | schon im Katalog (2) | Dokumentliste; nicht neu eingestuft |
| Bund | 20012709 | Sonderschulen | 7 | schon im Katalog (7) | Dokumentliste; nicht neu eingestuft |
| Bund | 10008568 | Allgemeinbildende höhere Schulen | 17 | schon im Katalog (17) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009625 | Berufsschulen (Lehre) | 211 | schon im Katalog (211) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009288 | HTL und technische höhere Lehranstalten (ab 2015) | 33 | schon im Katalog (33) | Dokumentliste; nicht neu eingestuft |
| Bund | 20012030 | Sonderformen der HTL und Vorbereitungslehrgang | 20 | schon im Katalog (20) | Dokumentliste; nicht neu eingestuft |
| Bund | 10008618 | HTL (alte Verordnung von 1986) | 0 | nicht im Katalog | Dokumentliste, Paragrafen |
| Bund | 20009628 | Technische, gewerbliche und kunstgewerbliche Fachschulen (ab 2016) | 31 | schon im Katalog (31) | Dokumentliste; nicht neu eingestuft |
| Bund | 10008594 | Ältere Fachschulen (Textiltechnik, Textilchemie, Mode für Hörbehinderte) | 6 | schon im Katalog (6) | Dokumentliste; nicht neu eingestuft |
| Bund | 10008944 | Handelsakademie (HAK) und Handelsschule (HAS) | 20 | schon im Katalog (20) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009369 | Humanberufliche Schulen (etwa HLW, Tourismus, Mode) | 36 | schon im Katalog (36) | Dokumentliste; nicht neu eingestuft |
| Bund | 20005911 | Meister-, Werkmeister- und Bauhandwerkerschulen | 37 | schon im Katalog (37) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009623 | Bildungsanstalt für Elementarpädagogik und für Sozialpädagogik | 2 | schon im Katalog (2) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009975 | Kollegs für Elementar-, Hort- und Sozialpädagogik | 3 | schon im Katalog (3) | Dokumentliste; nicht neu eingestuft |
| Bund | 10008880 | Bildungsanstalt für Sozialpädagogik (alte Verordnung) | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 20000090 | Lehrgang Inklusive Elementarpädagogik | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 20011657 | Lehrgang für Früherziehung | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20010645 | Fachschule für pädagogische Assistenzberufe | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 20012287 | Aufbaulehrgang der Bildungsanstalt für Elementarpädagogik | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 20012333 | Lehrgang der Bildungsanstalt für Elementarpädagogik für Absolventinnen und Absolventen | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009603 | Höhere land- und forstwirtschaftliche Lehranstalten | 15 | schon im Katalog (15) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009968 | Forstfachschule (zwei Jahre) | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Burgenland | 20001157 | Landwirtschaftliche Fachschulen | 5 | neu, 5 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Kärnten | 20000290 | Landwirtschaftliche Schulen | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Niederösterreich | 20001353 | Land- und forstwirtschaftliche Schulen | 48 | neu, 48 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Oberösterreich | 10000559 | Land- und forstwirtschaftliche Berufs- und Fachschulen | 2 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Oberösterreich | 20000240 | Religionsunterricht an land- und forstwirtschaftlichen Berufsschulen | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Salzburg | 20000971 | Landwirtschaftliche Schulen | 4 | neu, 4 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Steiermark | 20000346 | Land- und forstwirtschaftliche Berufsschulen | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Steiermark | 20000347 | Land- und forstwirtschaftliche Fachschulen | 17 | neu, 2 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Tirol | 20000950 | Landwirtschaftliche Schulen | 9 | neu, 9 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Tirol | 20000719 | Lehrgänge für Waldaufseher | 2 | neu, 2 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Vorarlberg | 20001658 | Landwirtschaftliche Fachschule, Fachrichtung Landwirtschaft | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Vorarlberg | 20001659 | Landwirtschaftliche Fachschule für Berufstätige, Fachrichtung Landwirtschaft | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Vorarlberg | 20001660 | Landwirtschaftliche Fachschule, Fachrichtung Ländliche Hauswirtschaft | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Vorarlberg | 20001661 | Landwirtschaftliche Fachschule für Berufstätige, Fachrichtung Feldgemüsebau | 1 | neu, 1 Bestimmungen, Stundentafel offen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen (PDF-Anlagen nur als Stichprobe, siehe unten) |
| Bund | 20003080 | Katholisch, Volksschule bis BMHS | 18 | schon im Katalog (18) | Dokumentliste; nicht neu eingestuft |
| Bund | 20009503 | Katholisch, AHS | 2 | neu, 2 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009936 | Katholisch, Polytechnische Schule | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009935 | Katholisch, Sonderschule für Kinder mit erhöhtem Förderbedarf | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20001606 | Katholisch, Berufsvorbereitungsjahr an Sonderschulen | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009665 | Katholisch, Bildungsanstalten für Elementarpädagogik | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009664 | Katholisch, Bildungsanstalten für Sozialpädagogik | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009666 | Katholisch, Kollegs für Elementarpädagogik | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009669 | Katholisch, Kollegs für Sozialpädagogik | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20011124 | Katholisch, Kollegs berufsbildender höherer Schulen | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009655 | Katholisch, Lehrgänge für Inklusive Elementarpädagogik | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20010867 | Evangelisch, alle Schularten | 5 | neu, 5 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 10009874 | Evangelisch, Hauptschulen (alte Bezeichnung) | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20001986 | Evangelisch, Hauptschulen | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20001732 | Evangelisch, Berufsvorbereitungsjahr an Sonderschulen | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009660 | Evangelisch, AHS-Oberstufe | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20006276 | Evangelisch, berufsbildende Schulen | 2 | neu, 2 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20005887 | Orthodox, Volksschule | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20006870 | Orthodox, Pflichtschulen, AHS-Unterstufe, Polytechnische Schule | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009533 | Orthodox, Oberstufe | 2 | schon im Katalog (2) | Dokumentliste; nicht neu eingestuft |
| Bund | 20003341 | Orientalisch-orthodox | 4 | neu, 4 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20007378 | Islamisch | 8 | schon im Katalog (8) | Dokumentliste; nicht neu eingestuft |
| Bund | 20008767 | Alevitisch | 5 | schon im Katalog (5) | Dokumentliste; nicht neu eingestuft |
| Bund | 20008912 | Freikirchlich | 3 | schon im Katalog (3) | Dokumentliste; nicht neu eingestuft |
| Bund | 20005883 | Buddhistisch | 3 | neu, 3 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 20009528 | Neuapostolisch | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 10009666 | Kirche Jesu Christi der Heiligen der Letzten Tage | 1 | neu, 1 Bestimmungen | Dokumentliste, Paragrafen, Kopf und Anfang der Anlagen |
| Bund | 10009684 | Bewegung und Sport an AHS-Oberstufe und berufsbildenden Schulen | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Bund | 10009845 | Ausbildung von Leibeserziehern und Sportlehrern | 39 | schon im Katalog (39) | Dokumentliste; nicht neu eingestuft |
| Bund | 10009537 | Ergänzender Unterricht am Lycée Français in Wien | 1 | schon im Katalog (1) | Dokumentliste; nicht neu eingestuft |
| Kärnten | 20000716 | Fischerei-Unterweisungen und Fachkurs | 0 | nicht im Katalog | Dokumentliste, Paragrafen |

Als Stichprobe geöffnet (erste Seite, Text): je eine Anlage der Verordnungen Tirol 20000950 und 20000719, Salzburg 20000971, Vorarlberg
20001658, Niederösterreich 20001353, Burgenland 20001157, Steiermark 20000347 (A1a: reine Stundentafel, B11: Lehrplan).

## Geltung

Auf der Seite als Hinweis, jeweils am Text: Sonderschulen (Staffel 2025 bis 2029), Volksschule (alte Sonderschul-Anlagen C1 bis C5 laufen
aus), AHS (neue Fassung ab 2027/28), HTL 1986 (keine Anlagen mehr), ältere Fachschulen (§ 1: nur noch Z 22 bis 25 und 27), Bildungsanstalt
für Sozialpädagogik (nur noch Anlage III), evangelischer Religionsunterricht (Lehrpläne 2019/20 ersetzen die älteren ab 2020/21).

## Rechtsprechung

Abgefragt am 31. 12. 2026: `SchOG §6` (VwGH zwei Rechtssätze, Zl 2012/12/0074 und 95/04/0083, keiner zu den nachgebauten Bestimmungen; VfGH
und Justiz null Treffer), Volltext „Lehrplan schulautonome“ (VwGH null), „Lehrplanverordnung“ (VfGH zwei Rechtssätze, G168/94 und G19/89;
nur die Überschriften gesehen). Entscheidungstexte wurden nicht durchsucht.

## Prüfungen

Module mit `--wfail` gebaut, `stellen.py --streng`, `zitate.py`, `hinweise.py`, `vorpruefung.py` ohne Befund in den neuen Dateien;
`check_sources.sh` Exitcode 0; `test_gesetze`, `test_lehrplaene`, `zitate_gate.py`, `kernlogik.py`, `katalog.py` und die Übersichtstests
bestanden; Webseite mit `site/build.py` gebaut und das HTML der neuen Seite und der Fragenseite gelesen, `--check-only` ohne Fehler.
Mutation: alle Mutanten der neuen Module getötet, außer gleichwertigen (untere Grenze des zweiten Zweigs der AHS-Staffeln, vertauschte
Argumente der Wertungsverknüpfung in `beurteile`); `ahs_anlagen` hat keinen brechenden Mutanten (nur Zeichenketten, durch die Aussage
festgehalten). Übersichtsseiten (Fristen, Altersgrenzen, Beträge): nichts zu ergänzen, die neuen Module enthalten keine Fristen für
Betroffene, keine Altersgrenzen und keine Beträge.

## Offenes

* Stundentafeln aller Lehrpläne; Staffeln der AHS-Sonderformen; Änderungen einzelner Berufsschul-Anlagen (§ 6 Abs 3 bis 8).
* Gilt noch? Ältere Fachschulen (ob die fünf noch geführt werden), evangelischer Lehrplan für Hauptschulen (10009874), katholischer
  Lehrplan Berufsvorbereitungsjahr (20001606), orthodoxer Volksschul-Lehrplan neben dem für Pflichtschulen.

## Nicht geprüft

* Lehrstoff der Anlagen (Absicht); die meisten PDF-Anlagen der Länder; die Verordnungsermächtigungen der Landwirtschaftsschulgesetze der
  Länder einzeln; ob es Lehrpläne gibt, die nur im Landesgesetzblatt oder in einem Verordnungsblatt stehen; die 31 schon eingestuften
  Vorschriften nicht neu.
* Gate und Negativkontrollen nicht gelaufen (Auftrag).

## Gate

Volles Gate am 31. Dezember 2026 auf `443b69f9a`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
