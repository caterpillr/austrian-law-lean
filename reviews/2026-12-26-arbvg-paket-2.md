# Paketbericht: ArbVG Paket 2 (§§ 43 bis 82)

Stand: 26. Dezember 2026, nach der Erledigung des Reviews (`reviews/2026-12-26-arbvg-paket-2-review.md`). Branch `arbvg-2`. Kein Gate, kein Vollbau, kein Seitenbau.

## Umfang

36 Dokumente des Pakets. §§ 52, 53, 55, 61 und 62 standen schon in `ArbVG.Wahlrecht`; neu sind sieben Module und eine Fragendatei.

| Modul | Modelliert | Nur genannt | Rechtssätze im Kopf | Sätze |
| --- | --- | --- | --- | --- |
| `ArbVG.Versammlung43` | §§ 43 bis 48 | §§ 40 bis 42 (Paket 1) | 8 | 14 |
| `ArbVG.Wahlverfahren51` | §§ 51, 54, 56 bis 58 | §§ 52, 53, 55 | 12 | 25 |
| `ArbVG.Wahlanfechtung59` | §§ 59, 60, 62a | §§ 61, 62 | 25 | 12 |
| `ArbVG.Fortdauer62b` | §§ 62b bis 65, § 170 Abs 1 | § 170 Abs 2 bis 4 | 12 | 16 |
| `ArbVG.Geschaeftsfuehrung66` | §§ 66 bis 72 | § 92 Abs 2 ASGG | 17 | 25 |
| `ArbVG.Betriebsratsfonds73` | §§ 73 bis 75 | § 272 | 12 | 17 |
| `ArbVG.Zentralorgane76` | §§ 76 bis 78, 80 bis 82 | § 79 | 5 | 15 |
| `Fragen.BetriebsratInDerPraxis` | acht Fragen | | | |

`tools/stellen.py --streng`: 134/134 Absätze, 274/274 Sätze zugeordnet; 0 Fehler, 0 Warnungen.

## Nicht modelliert

* `p45/abs3`: Pflicht zur Bekanntgabe der Tagesordnung ohne genannte Rechtsfolge
* `p48/t1/satz4`: Pflicht zur schriftlichen Mitteilung ohne genannten Adressaten und ohne Frist in Tagen
* `p51/abs1/satz1`: Grundsätze gleichen, unmittelbaren und geheimen Wahlrechts ohne prüfbare Zahl; ihre Verletzung wirkt über § 59
* `p54/abs1/satz1`: Organisationsnorm (Versammlung bestellt Wahlvorstand und Ersatzmitglieder) ohne Zahl oder Frist
* `p54/abs4/satz1`: Form der Abstimmung (Handerheben) ohne Wirkung auf das Ergebnis
* `p54/abs4/satz2`: Wahlform mit Stimmzettel durch Beschluss, ohne Wirkung auf das Ergebnis
* `p56/abs1`: Organisationsnorm (Wahlvorstand leitet und stellt fest) ohne prüfbare Voraussetzung
* `p58/z3/satz1`: Wahlvorschläge müssen nicht eingereiht werden; Formerleichterung ohne Rechenwirkung
* `p60/t1/satz2`: Bindungswirkung des Urteils, prozessrechtliche Wirkung ohne Rechenregel
* `p170/abs2`: Fristenhemmung im Frühjahr 2020 nur für §§ 105 Abs 4 und 107; siehe die Kündigungsmodule
* `p170/abs3`: Betriebsvereinbarungen zur Kurzarbeit im Frühjahr 2020
* `p170/abs4`: Geltung im Landarbeitsrecht
* `p62c/abs1/satz3`: Verweis auf die Regeln für den Betriebsrat; die Module gelten dafür
* `p66/abs3/satz3`: Funktionsdauer folgt der Tätigkeitsdauer (siehe ArbVG.Wahlrecht), keine eigene Rechnung
* `p67/abs3/satz2`: Verfahrensregel (§ 92 Abs 2 ASGG sinngemäß) ohne Rechenwirkung
* `p67/abs3/satz3`: Ausschluss des Rechtsmittels ohne Rechenwirkung
* `p68/abs4/satz3`: Pflicht zur Dokumentation ohne genannte Rechtsfolge
* `p69/abs3/satz2`: Verweis auf eine Sollvorschrift über den Inhalt des Ausschusses
* `p66/abs6/satz4`: Verweis auf § 68 Abs 2
* `p69/abs2/satz2`: Sollvorschrift über den Inhalt eines Ausschusses
* `p70/t1/satz2`: nicht abschließender Katalog der Inhalte
* `p70/z1`: Inhalt der Geschäftsordnung
* `p70/z2`: Inhalt der Geschäftsordnung
* `p70/z3`: Inhalt der Geschäftsordnung
* `p70/z4`: Inhalt der Geschäftsordnung
* `p74/abs6`: Zuständigkeit für die Revision, ohne Rechnung
* `p74/abs7/satz2`: Auftrag, bei Errichtung eine Regelung zu beschließen; fehlt sie, gilt Abs 13
* `p75/abs1/satz3`: Verweis auf § 58 Z 4 (Wahlverfahren)
* `p75/abs1/satz4`: Zeitpunkt der ersten Wahl, anlässlich des Umlagenbeschlusses
* `p75/abs4/satz3`: Verweis auf § 55 Abs 4
* `p75/abs4/satz5`: Verweis auf § 58 Z 4
* `p76/abs3/satz2`: Mehrheit der abgegebenen Stimmen, Zählung wie beim Betriebsrat
* `p76/abs3/satz4`: Verweis auf § 58 Z 4
* `p78/abs1/satz1`: Begriffsbestimmung der Betriebsräteversammlung ohne Rechnung
* `p78/abs5/satz3`: Verweis auf §§ 47 Abs 2 und 48
* `p79/t1/satz1`: Aufgabenkatalog
* `p79/z1`: Aufgabe
* `p79/z2`: Aufgabe
* `p79/z3`: Aufgabe
* `p79/z4`: Aufgabe
* `p79/z5`: Aufgabe
* `p80/abs1/satz4`: Verweis auf § 50 Abs 2 (Stichtag)
* `p80/abs2`: Sollvorschrift
* `p81/abs1/satz1`: Verhältniswahl geheim, Verfahren wie § 51 Abs 2
* `p81/abs3`: Sollvorschrift
* `p81/abs5`: Verweise
* `p82/abs6`: Verweis auf §§ 62a bis 62c

Kein Entscheidungsbaum (DOT) zum Weg der Betriebsratswahl: er war freigestellt.

## Lesarten und Spannungen

* Spannungen: Zählung der Stimmenthaltungen (§ 68 Abs 2, Ergebnis dann ‚offen‘); Zustimmung ohne Beschluss gegenüber dem Betriebsinhaber; Anfechtung durch den Betriebsinhaber nur bei veränderter Struktur; Amtsdauer der 2013 bis 2016 gewählten Rechnungsprüfer (‚offen‘).
* § 43 Abs 2: Bei den Betriebsratsmitgliedern genügt genau ein Drittel, bei den Arbeitnehmern braucht es mehr.
* § 64 Abs 3: beide Lesarten (zwölf oder acht Wochen) werden gerechnet; bei Abweichung ‚offen‘.
* § 59: Wird die Klage zur Post gegeben, zählt der Aufgabetag (Übertragung von RS0052030).
* §§ 62b, 62c: bloßer Zeitablauf, kein Verschieben nach § 33 Abs 2 AVG.
* § 80 Abs 1: Die Stufen bauen aufeinander auf.
* § 74: Aufteilungen werden abgerundet, die Rundung ist nicht geregelt.
* § 59: Monatsfristen, die in den Zeitraum 22. März bis 30. April 2020 reichen, liefern keinen Endtag.

## Rechtsprechung

OGH-Rechtssätze (Justiz), VwGH 0207/77 und 0189/78, Volltexte von OGH 9ObA92/87 und 8ObA2303/96a. VfGH und weitere VwGH-Abfragen nicht gemacht. Unter §§ 62b, 62c, 63, 70, 76 bis 79 und 82 ist nichts verzeichnet (je 0 Treffer, Suche unter der Norm).

## Mutation

`tools/mutiere.py`, `-j 1`. Endstand je Modul (gültig / getötet / überlebt):

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| Versammlung43 | 82 | 82 | 0 |
| Wahlverfahren51 | 189 | 179 | 10 |
| Wahlanfechtung59 | 46 | 43 | 3 |
| Fortdauer62b | 91 | 88 | 3 |
| Geschaeftsfuehrung66 | 200 | 198 | 2 |
| Betriebsratsfonds73 | 99 | 99 | 0 |
| Zentralorgane76 | 202 | 193 | 9 |

`Kuendigungsverfahren.anfechtungRechtzeitig` hat nur einen Mutanten, und der ist ungültig.

Die 27 Überlebenden sind gleichwertig:

* `getD`-Ersatzwert bei Indizes, die aus `List.range` der Länge stammen und daher nie greifen (Wahlverfahren51 10, Fortdauer62b 1, Geschaeftsfuehrung66 1).
* Wahlanfechtung59: Der 21. und 22. März 2020 sind Samstag und Sonntag, ein Fristende fällt nie darauf.
* Fortdauer62b: `spaeter` ist in den Argumenten vertauschbar; stimmen die Lesarten mit sechs und zwei Wochen überein, gibt auch eine mit fünf dasselbe.
* Geschaeftsfuehrung66: Unter `ja = nein` ist `0 < nein` dasselbe wie `0 < ja`.
* Zentralorgane76: Bei der Enthebung wirkt die halbe Stunde nicht (1); an den Stufengrenzen 1.000 und 5.000 liefern beide Zweige dieselbe Zahl (5); in `arbvgWahlvorstandGroesseZulaessig` deckt der erste Teil die Gleichheit schon ab (2); `spaeter` in `arbvgZbrDauer` (1).

## Prüfungen

Grün: `lake build --wfail` der geänderten Module und ihrer Aufrufer; `verify/check_sources.sh --ohne-tests`; `zitate_gate.py`; `test_ris`, `test_gesetze`, `hash_gate`, `kernlogik`; `tools/hinweise.py --nur-fehler`; `tools/stellen.py --streng`; `module_erzeugen.py --pruefen`; `doppelte-saetze.py`, `spannung-namen.py` der Module.

## Geänderte Ergebnisse, Signaturen, alte Dateien

* Veröffentlicht geändert: Die Anfechtung der Kündigung zählt bei Übergabe an die Post den Aufgabetag (neu `anfechtungRechtzeitig`; `rechtzeitigAm` unverändert), in Fragen, `site/fristen.md`, `site/befunde.md` und `CORRECTIONS.md`.
* Die Signaturen der sieben neuen Module haben sich mit dem Review geändert (neue Eingaben, `Option`- und eigene Ergebnistypen); veröffentlicht war davon noch nichts.
* `ArbVG.Wahlrecht`: nur Kommentare. `Fragen.Betriebsratswahl`: Klammer ‚§ 64 ist nicht modelliert‘ gestrichen.
* `site/build.py` (FRAGEN_GRUPPE), `site/befunde.md` (drei Punkte zum Betriebsrat neu), `stand/` (ArbVG § 128, BEinstG § 22a, Betriebsrats-Wahlordnung § 22).

## Offen und nicht geprüft

Siehe ‚Erledigung‘ im Review. Seitenbau und Linkprüfung nicht gelaufen, kein Gate. Beim Zusammenführen können `stand/`, `site/build.py`, `site/befunde.md` und die erzeugten Dateien kollidieren.

## Wortvergleich

| Funktion | Stelle | Tragende Worte |
| --- | --- | --- |
| `Versammlung43.arbvgMindestzahlErfuellt` | § 43 Abs 1 | „Die Betriebs(Gruppen)versammlung hat mindestens einmal in jedem“ |
| `Versammlung43.arbvgSondertermin` | § 43 Abs 2 | „Eine Betriebs(Gruppen-, Betriebshaupt)versammlung hat außerdem binnen zwei“ |
| `Versammlung43.arbvgTeilversammlung` | § 44 Abs 1 Satz 1 | „Wenn nach Zahl der Arbeitnehmer, Arbeitsweise oder Art des Betriebes die“ |
| `Versammlung43.arbvgTeilStimmen` | § 44 Abs 2 | „Für die Ermittlung von Abstimmungsergebnissen in den Angelegenheiten des § 42“ |
| `Versammlung43.arbvgDarfEinberufen` | § 45 Abs 1 | „Die Betriebs(Gruppen)versammlung ist vom Betriebsrat, die“ |
| `Versammlung43.arbvgVorsitz` | § 46 | „Die Vorsitzführung obliegt dem Vorsitzenden des Betriebsrates“ |
| `Versammlung43.arbvgFreistellung` | § 47 Abs 1 Satz 1 | „Wenn es dem Betriebsinhaber unter Berücksichtigung der betrieblichen“ |
| `Versammlung43.arbvgEntgeltGrundlage` | § 47 Abs 1 Satz 3 | „Ansprüche der Arbeitnehmer auf Fortzahlung des Entgeltes für diesen Zeitraum“ |
| `Versammlung43.arbvgRaeumeVonInhaber` | § 47 Abs 2 Satz 1 | „Die Betriebs-(Gruppen-, Betriebshaupt)versammlung kann im Betrieb oder“ |
| `Versammlung43.arbvgTeilnahme` | § 48 Satz 1 | „Die Betriebs-(Gruppen-, Betriebshaupt)versammlungen sind nicht öffentlich.“ |
| `Wahlverfahren51.arbvgVerteilung` | § 51 Abs 2 Satz 1 | „Die Wahlen sind nach den Grundsätzen des Verhältniswahlrechtes durchzuführen.“ |
| `Wahlverfahren51.arbvgEinVorschlagGewaehlt` | § 51 Abs 3 | „Wird nur ein Wahlvorschlag eingebracht, so sind die Betriebsratsmitglieder mit“ |
| `Wahlverfahren51.arbvgBestellungRechtzeitig` | § 54 Abs 1 Satz 2 | „In Betrieben, in denen ein Betriebsrat besteht, ist der Wahlvorstand so“ |
| `Wahlverfahren51.arbvgNeuerWahlvorstandUnverzueglich` | § 54 Abs 2 | „Wird die Nichtigkeit einer Wahl festgestellt oder die Tätigkeitsdauer des“ |
| `Wahlverfahren51.arbvgWahlvorstandZulaessig` | § 54 Abs 3 Satz 1 | „Der Wahlvorstand besteht aus drei Mitgliedern.“ |
| `Wahlverfahren51.arbvgWahlvorstandGewaehlt` | § 54 Abs 4 Satz 3 | „Als gewählt gelten die Kandidaten jenes Vorschlages, der die meisten Stimmen“ |
| `Wahlverfahren51.arbvgBestellfrist` | § 54 Abs 5 | „In neuerrichteten Betrieben hat zur Vorbereitung und Durchführung der“ |
| `Wahlverfahren51.arbvgBriefwahlRecht` | § 56 Abs 3 | „Wahlberechtigte, die wegen Urlaubs, Karenzurlaubs, Leistung des Präsenz- oder“ |
| `Wahlverfahren51.arbvgErstmalig` | § 56 Abs 4 Satz 2 | „Eine erstmalige Betriebsratswahl liegt dann vor, wenn im selben Betrieb für“ |
| `Wahlverfahren51.arbvgStimmzettelVerzichtbar` | § 56 Abs 4 Satz 1 | „In Betrieben (Arbeitnehmergruppen), in denen erstmals ein Betriebsrat gewählt“ |
| `Wahlverfahren51.arbvgStimmeZulaessig` | § 56 Abs 2 Satz 1 | „Jeder Wahlberechtigte hat eine Stimme.“ |
| `Wahlverfahren51.arbvgMitteilungVollstaendig` | § 57 | „Das Ergebnis der Wahl ist im Betrieb kundzumachen und dem Betriebsinhaber, dem“ |
| `Wahlverfahren51.arbvgVereinfacht` | § 58 Satz 1 | „Unbeschadet der Bestimmungen des § 51 Abs. 1 gilt in Betrieben“ |
| `Wahlverfahren51.arbvgWahlgaenge` | § 58 Z 3 Satz 1 | „es bedarf keiner Einreihung von Wahlvorschlägen im Sinne des § 55 Abs. 4.“ |
| `Wahlverfahren51.arbvgErsterWahlgang` | § 58 Z 1 | „Die Betriebsratsmitglieder und die Ersatzmitglieder werden mit Mehrheit der“ |
| `Wahlverfahren51.arbvgZweiterWahlgang` | § 58 Z 4 Satz 2 | „Im zweiten Wahlgang können gültige Stimmen nur für die beiden Wahlvorschläge“ |
| `Wahlanfechtung59.arbvgBerechtigt` | § 59 Abs 2 | „Die in Abs. 1 genannten Anfechtungsberechtigten sowie der Betriebsinhaber sind“ |
| `Wahlanfechtung59.arbvgStimmzettelFehler` | § 59 Abs 1 Satz 3 | „Ein Anfechtungsgrund liegt jedoch nicht vor, wenn trotz eines aufgelegten“ |
| `Wahlanfechtung59.arbvgGrundAbs1` | § 59 Abs 1 Satz 1 | „Die einzelnen Wahlberechtigten und jede wahlwerbende Gruppe sind berechtigt,“ |
| `Wahlanfechtung59.arbvgNichtigkeitsklage` | § 60 Satz 1 | „Die Nichtigkeit der Wahl kann bei Vorliegen eines rechtlichen Interesses“ |
| `Wahlanfechtung59.arbvgParteifaehig` | § 62a Satz 1 | „Endet die Tätigkeitsdauer des Betriebsrates nach den §§ 61 und 62 Z 1 und 2“ |
| `Fortdauer62b.arbvgBeibehaltungsEnde` | § 62b Abs 2 Satz 1 | „Der Beginn der Frist für die vorübergehende Beibehaltung des“ |
| `Fortdauer62b.arbvgZustaendig` | § 62b Abs 1 Satz 1 | „Werden Betriebsteile rechtlich verselbständigt, so bleibt der Betriebsrat für“ |
| `Fortdauer62b.arbvgEndeTrittEin` | § 62b Abs 3 | „Führt die rechtliche Verselbständigung von Betriebsteilen zur dauernden“ |
| `Fortdauer62b.arbvgEinheitlichEnde` | § 62c Abs 1 Satz 1 | „Werden Betriebe oder Betriebsteile zu einem neuen Betrieb im Sinne des § 34“ |
| `Fortdauer62b.arbvgEinberufungGilt` | § 62c Abs 1 Satz 2 | „Der einheitliche Betriebsrat hat sich unter sinngemäßer Anwendung des § 66“ |
| `Fortdauer62b.arbvgFortsetzung` | § 63 Satz 1 | „Nach Wiederaufnahme eines eingeschränkten oder stillgelegten Betriebes kann die“ |
| `Fortdauer62b.arbvgErlischt` | § 64 Abs 1 Satz 1 | „Die Mitgliedschaft zum Betriebsrat beginnt mit Annahme der Wahl und erlischt,“ |
| `Fortdauer62b.arbvgAlleErloschen` | § 64 Abs 3 | „Die Mitgliedschaft aller Mitglieder des Betriebsrates erlischt, wenn die“ |
| `Fortdauer62b.arbvgAberkennung` | § 64 Abs 4 Satz 1 | „Die Mitgliedschaft zum Betriebsrat ist vom Gericht auf Grund einer Klage“ |
| `Fortdauer62b.arbvgNachrueckenFindetStatt` | § 65 Abs 1 Satz 1 | „Im Falle des Erlöschens der Mitgliedschaft oder der Verhinderung eines“ |
| `Fortdauer62b.arbvgNaechstes` | § 65 Abs 2 Satz 1 | „Ersatzmitglieder sind die auf einem Wahlvorschlag den gewählten Mitgliedern des“ |
| `Fortdauer62b.arbvgOhneVorschlaege` | § 65 Abs 3 Satz 1 | „Wurde der Betriebsrat ohne Erstellung von Wahlvorschlägen mit einfacher“ |
| `Geschaeftsfuehrung66.arbvgEinberufungRechtzeitig` | § 66 Abs 1 Satz 1 | „Das an Lebensjahren älteste Mitglied des Betriebsrates hat nach Durchführung“ |
| `Geschaeftsfuehrung66.arbvgDarfEinberufen` | § 66 Abs 1 Satz 3 | „Kommt das älteste Mitglied dieser Pflicht nicht nach, so kann jedes Mitglied“ |
| `Geschaeftsfuehrung66.arbvgEinberufungDurch` | § 66 Abs 1 Satz 4 | „Im Falle mehrerer Einberufungen gilt die Einberufung desjenigen“ |
| `Geschaeftsfuehrung66.arbvgVorsitzBeiGleichheit` | § 66 Abs 6 Satz 1 | „Bei Stimmengleichheit gilt jenes für die Vorsitzendenstelle vorgeschlagene“ |
| `Geschaeftsfuehrung66.arbvgZweiVorsitz` | § 66 Abs 7 Satz 1 | „Besteht ein Betriebsrat aus zwei Mitgliedern, so wird mangels Einigung“ |
| `Geschaeftsfuehrung66.arbvgVorsitzPaarZulaessig` | § 66 Abs 5 | „Besteht der Betriebsrat aus Vertretern beider Arbeitnehmergruppen, so dürfen“ |
| `Geschaeftsfuehrung66.arbvgFunktionen` | § 66 Abs 3 Satz 1 | „Die Betriebsratsmitglieder haben aus ihrer Mitte mit Mehrheit der abgegebenen“ |
| `Geschaeftsfuehrung66.arbvgNeuwahlFunktionaer` | § 66 Abs 4 Satz 1 | „Vor Ablauf der Tätigkeitsdauer des Betriebsrates ist eine Neuwahl eines“ |
| `Geschaeftsfuehrung66.arbvgAnzeigeVollstaendig` | § 66 Abs 8 | „Der Vorsitzende hat unmittelbar nach Beendigung der konstituierenden Sitzung“ |
| `Geschaeftsfuehrung66.arbvgEinberuferFuehrtVorsitz` | § 66 Abs 2 | „In der konstituierenden Sitzung hat der Einberufer bis zur erfolgten Wahl des“ |
| `Geschaeftsfuehrung66.arbvgMonatErfuellt` | § 67 Abs 1 Satz 1 | „Die Sitzungen des Betriebsrates sind vom Vorsitzenden, bei dessen Verhinderung“ |
| `Geschaeftsfuehrung66.arbvgLadungOrdnungsgemaess` | § 67 Abs 1 Satz 2 | „Die Mitglieder des Betriebsrates sind rechtzeitig unter Bekanntgabe der“ |
| `Geschaeftsfuehrung66.arbvgSitzungVerlangt` | § 67 Abs 2 | „Der Vorsitzende hat den Betriebsrat binnen zwei Wochen einzuberufen, wenn es“ |
| `Geschaeftsfuehrung66.arbvgGerichtOrdnetSitzungAn` | § 67 Abs 3 Satz 1 | „Kommt der Vorsitzende seinen Verpflichtungen gemäß Abs. 1 oder 2 nicht nach, so“ |
| `Geschaeftsfuehrung66.arbvgTeilnahmeSitzung` | § 67 Abs 4 Satz 1 | „Die Sitzungen des Betriebsrates sind nicht öffentlich.“ |
| `Geschaeftsfuehrung66.arbvgBeschlussfaehig` | § 68 Abs 1 | „Der Betriebsrat ist beschlußfähig, wenn mindestens die Hälfte der Mitglieder“ |
| `Geschaeftsfuehrung66.arbvgMehrheit` | § 68 Abs 2 Satz 1 | „Die Beschlüsse werden, soweit in diesem Bundesgesetz oder in der“ |
| `Geschaeftsfuehrung66.arbvgBeschluss` | § 68 Abs 2 Satz 4 | „Besteht ein Betriebsrat nur aus zwei Mitgliedern, kommt ein Beschluß nur bei“ |
| `Geschaeftsfuehrung66.arbvgUmlaufZulaessig` | § 68 Abs 4 Satz 1 | „Beschlüsse durch schriftliche Stimmabgabe sind nur zulässig, wenn kein Mitglied“ |
| `Geschaeftsfuehrung66.arbvgUebertragbar` | § 69 Abs 1 | „Der Betriebsrat kann im Einzelfall die Durchführung einzelner seiner Befugnisse“ |
| `Geschaeftsfuehrung66.arbvgAusschussBesetzt` | § 69 Abs 4 Satz 2 | „In solchen Ausschüssen muß jede wahlwerbende Gruppe, die ein Mitglied des“ |
| `Geschaeftsfuehrung66.arbvgAusschussBeschluss` | § 69 Abs 4 Satz 3 | „Die Beschlüsse in diesen Ausschüssen haben einhellig zu erfolgen.“ |
| `Geschaeftsfuehrung66.arbvgTeilnahmeAusschuss` | § 69 Abs 5 Satz 2 | „Die Mitglieder des Betriebsrates haben das Recht, an allen Ausschußsitzungen“ |
| `Geschaeftsfuehrung66.arbvgVertritt` | § 71 Satz 1 | „Vertreter des Betriebsrates gegenüber dem Betriebsinhaber und nach außen ist“ |
| `Geschaeftsfuehrung66.arbvgRegelungWirksam` | § 71 Satz 3 | „Die Reihenfolge der Stellvertretungen und eine besondere Regelung der“ |
| `Geschaeftsfuehrung66.arbvgEntgeltFuerSachmittel` | § 72 Satz 1 | „Dem Betriebsrat und dem Wahlvorstand sind zur ordnungsgemäßen Erfüllung ihrer“ |
| `Betriebsratsfonds73.arbvgZweckZulaessig` | § 73 Abs 1 Satz 1 | „Zur Deckung der Kosten der Geschäftsführung des Betriebsrates und der“ |
| `Betriebsratsfonds73.arbvgUmlageZulaessig` | § 73 Abs 1 Satz 2 | „Sie darf höchstens ein halbes Prozent des Bruttoarbeitsentgelts betragen.“ |
| `Betriebsratsfonds73.arbvgUmlageBeschlussMoeglich` | § 73 Abs 2 | „Die Einhebung und Höhe der Betriebsratsumlage beschließt auf Antrag des“ |
| `Betriebsratsfonds73.arbvgEinbehalt` | § 73 Abs 3 | „Die Umlagen sind vom Arbeitgeber vom Arbeitsentgelt einzubehalten und bei jeder“ |
| `Betriebsratsfonds73.arbvgFondsEntstanden` | § 74 Abs 1 | „Die Eingänge aus der Betriebsratsumlage sowie sonstige für die im § 73 Abs. 1“ |
| `Betriebsratsfonds73.arbvgFondsVertreter` | § 74 Abs 2 Satz 1 | „Die Verwaltung des Betriebsratsfonds obliegt dem Betriebsrat.“ |
| `Betriebsratsfonds73.arbvgNotfallregelungVollstaendig` | § 74 Abs 4 Satz 1 | „Wird ein Betriebsratsfonds errichtet, hat die Betriebs(Gruppen)versammlung eine“ |
| `Betriebsratsfonds73.arbvgInterim` | § 74 Abs 5 Satz 1 | „Hat die Betriebsversammlung einen Beschluß im Sinne des Abs. 4 nicht gefaßt, so“ |
| `Betriebsratsfonds73.arbvgAuflosungOhneBetriebsrat` | § 74 Abs 5 Satz 4 | „Der Betriebsratsfonds ist von der zuständigen gesetzlichen Interessenvertretung“ |
| `Betriebsratsfonds73.arbvgZuVerstaendigen` | § 74 Abs 12 Satz 1 | „Die zuständige gesetzliche Interessenvertretung der Arbeitnehmer ist von“ |
| `Betriebsratsfonds73.arbvgSpaetererBeschlussGueltig` | § 74 Abs 7 Satz 1 | „Der Betriebsratsfonds ist aufzulösen, wenn der Betrieb dauernd eingestellt wird.“ |
| `Betriebsratsfonds73.arbvgTeilung` | § 74 Abs 8 Satz 1 | „Wird wegen Wegfalls der Voraussetzungen für das Bestehen getrennter“ |
| `Betriebsratsfonds73.arbvgAnspruchErloschen` | § 74 Abs 11 Satz 2 | „Erfolgt die Konstituierung eines Betriebsrates nicht spätestens sechs Monate“ |
| `Betriebsratsfonds73.arbvgGemeinsamerFonds` | § 74 Abs 10 Satz 1 | „Durch übereinstimmende Beschlüsse der Gruppenversammlungen kann beschlossen“ |
| `Betriebsratsfonds73.arbvgInteressenvertretungFuehrtDurch` | § 74 Abs 13 Satz 1 | „Die Durchführung der Auflösung und der Vermögensübertragung bei Zusammenlegung“ |
| `Betriebsratsfonds73.arbvgUeberschussZweck` | § 74 Abs 14 | „Ein nach Durchführung der Auflösung verbleibender Vermögensüberschuß ist von“ |
| `Betriebsratsfonds73.arbvgPrueferZahl` | § 75 Abs 1 Satz 1 | „Zur Überprüfung der Verwaltung und Gebarung des Betriebsratsfonds hat die“ |
| `Betriebsratsfonds73.arbvgPrueferWaehlbar` | § 75 Abs 1 Satz 2 | „Diese dürfen dem Betriebsrat nicht angehören.“ |
| `Betriebsratsfonds73.arbvgGemeinsameWahl` | § 75 Abs 3 | „In Betrieben (Arbeitnehmergruppen), in denen mehr als zwei“ |
| `Betriebsratsfonds73.arbvgPrueferDauer` | § 75 Abs 2 Satz 1 | „Die Tätigkeit der Rechnungsprüfer (Stellvertreter) dauert fünf Jahre, es sei“ |
| `Zentralorgane76.arbvgAusschussBesteht` | § 76 Abs 1 | „In Betrieben, in denen getrennte Betriebsräte für die Gruppen der Arbeiter und“ |
| `Zentralorgane76.arbvgAusschussEinberufungZulaessig` | § 76 Abs 2 Satz 1 | „Die Sitzung zur Wahl des Vorsitzenden des Betriebsausschusses und dessen“ |
| `Zentralorgane76.arbvgAusschussAnwesenheit` | § 76 Abs 2 Satz 3 | „Für die Wahl ist die Anwesenheit von mindestens der Hälfte der Mitglieder jedes“ |
| `Zentralorgane76.arbvgVorlaeufigerVorsitz` | § 76 Abs 3 Satz 1 | „Bis zur Wahl des Vorsitzenden des Betriebsausschusses führt jener“ |
| `Zentralorgane76.arbvgStellvertretungZulaessig` | § 76 Abs 3 Satz 3 | „Der Stellvertreter ist aus der Mitte der Mitglieder jenes Betriebsrates zu“ |
| `Zentralorgane76.arbvgJeEinMitglied` | § 76 Abs 4 Satz 1 | „In Betrieben, in denen für jede Gruppe nur je ein Betriebsratsmitglied zu“ |
| `Zentralorgane76.arbvgAusschussNeuwahl` | § 76 Abs 5 | „Der Vorsitzende des Betriebsausschusses und dessen Stellvertreter sind neu zu“ |
| `Zentralorgane76.arbvgAusschussVerlangt` | § 77 Abs 2 | „Der Vorsitzende hat den Betriebsausschuß binnen zwei Wochen einzuberufen, wenn“ |
| `Zentralorgane76.arbvgAusschussAbstimmung` | § 77 Abs 3 Satz 1 | „Werden bei einer Abstimmung sämtliche anwesenden Betriebsratsmitglieder einer“ |
| `Zentralorgane76.arbvgBeideStimmen` | § 77 Abs 3 Satz 2 | „Ist für jede Gruppe nur ein Betriebsratsmitglied zu wählen, bedarf es für das“ |
| `Zentralorgane76.arbvgDarfEinberufenBrv` | § 78 Abs 2 Satz 1 | „Zur Beschlußfassung über die Fortsetzung der Tätigkeitsdauer“ |
| `Zentralorgane76.arbvgBrvBeschlussfaehig` | § 78 Abs 3 Satz 1 | „Zur Beschlußfassung ist die Anwesenheit von mindestens der Hälfte aller“ |
| `Zentralorgane76.arbvgEinfacheMehrheit` | § 78 Abs 3 Satz 2 | „Die Beschlüsse werden mit einfacher Mehrheit der abgegebenen Stimmen gefaßt.“ |
| `Zentralorgane76.arbvgGewichtet` | § 78 Abs 4 Satz 2 | „Jedem Betriebsratsmitglied kommen so viele Stimmen zu, als der Zahl der bei der“ |
| `Zentralorgane76.arbvgEnthebung` | § 78 Abs 4 Satz 1 | „Für eine Beschlußfassung über die Enthebung des Zentralbetriebsrates ist die“ |
| `Zentralorgane76.arbvgZbrGroesse` | § 80 Abs 1 Satz 1 | „Der Zentralbetriebsrat besteht in Unternehmen bis zu tausend Arbeitnehmern aus“ |
| `Zentralorgane76.arbvgStimmabgabeZbr` | § 81 Abs 2 | „Die Wahl hat mittels Stimmzettels, und zwar durch persönliche Stimmabgabe oder“ |
| `Zentralorgane76.arbvgWahlvorstandGroesseZulaessig` | § 81 Abs 4 Satz 1 | „Der Wahlvorstand besteht aus mindestens drei Betriebsratsmitgliedern.“ |
| `Zentralorgane76.arbvgWahlvorstandAusGroesserem` | § 81 Abs 4 Satz 4 | „Bestehen in den Betrieben des Unternehmens nur zwei Betriebsräte, so sind zwei“ |
| `Zentralorgane76.arbvgZbrWahlFristEnde` | § 81 Abs 4 Satz 5 | „Der Wahlvorstand hat nach seiner Bestellung die Wahl unverzüglich vorzubereiten“ |
| `Zentralorgane76.arbvgZbrDauer` | § 82 Abs 1 Satz 1 | „Die Tätigkeitsdauer des Zentralbetriebsrates beträgt fünf Jahre.“ |
| `Zentralorgane76.arbvgZbrEndet` | § 82 Abs 2 Satz 1 | „Vor Ablauf der im Abs. 1 bezeichneten Zeit endet die Tätigkeit des“ |
| `Zentralorgane76.arbvgZbrMitgliedschaftEndet` | § 82 Abs 3 Satz 1 | „die Mitgliedschaft zum Zentralbetriebsrat erlischt, wenn“ |
| `Zentralorgane76.arbvgZbrFortsetzung` | § 82 Abs 4 Satz 1 | „Hat in einem Unternehmen die Tätigkeit des Zentralbetriebsrates deshalb“ |
| `Zentralorgane76.arbvgZbrErsatz` | § 82 Abs 5 Satz 1 | „Für den Eintritt von Ersatzmitgliedern ist § 65 sinngemäß anzuwenden.“ |

## Gate

Volles Gate am 26. Dezember 2026 auf `4beb9da15`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
