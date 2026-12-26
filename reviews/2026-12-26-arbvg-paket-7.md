# ArbVG Paket 7: §§ 244 bis 272 und Art. 1, 2, 3, 4, 79

Stand: 26. Dezember 2026, Branch `arbvg-7`. Letztes Paket des Gesetzes.

## Module

| Modul | Inhalt |
|---|---|
| `ArbVG/MitbestimmungKraftGesetzes244` | §§ 244 bis 246 |
| `ArbVG/MitbestimmungsRechte247` | §§ 247 bis 251 |
| `ArbVG/SeStrafbestimmungen252` | §§ 252, 253 |
| `ArbVG/EuropaeischeGenossenschaft254` | §§ 254 bis 257 |
| `ArbVG/MitbestimmungUmgruendung258` | §§ 258 bis 271 (ein Schema für Verschmelzung, Umwandlung, Spaltung) |
| `ArbVG/Wirksamkeit272` | § 272 und Art. 1, 2, 3, 4, 79 |
| `Fragen/MitbestimmungImKonzern` | acht Fragen |

Weiter: `FRAGEN_GRUPPE` in `site/build.py` (Gruppe 2), drei Punkte in `site/befunde.md`, `stand/ArbVG-10008329.json`,
drei Fehlerseiten `site/fehler/arbvg-247-abs-1`, `-261-abs-1`, `-261-abs-6` (`issue: keines`). Nach dem Review geändert, siehe dort unter „Erledigung“.

## Wortvergleich (Funktion, Stelle, tragende Worte)

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `arbvgMbWeg244` | § 244 Abs 1, § 227 Abs 4 | „dies vereinbaren oder“, „keine Vereinbarung … zustande gekommen ist und … keinen Beschluss“ |
| `arbvgMbAnwendungMit`, `arbvgMbAnwendung244` | § 244 Abs 2 | „nur dann zur Anwendung“, „mindestens 25%“, „mindestens 50%“, „sofern das besondere Verhandlungsgremium einen entsprechenden Beschluss fasst“ |
| `arbvgMbForm244`, `arbvgMbHoechste` | § 244 Abs 3, 5 | „die sich auf die höchste Zahl … erstreckt“ |
| `arbvgMbHoechsterAnteil245`, `arbvgMbSitze245` | § 245 Abs 1 | „nach dem höchsten maßgeblichen Anteil“ |
| `arbvgMbVerteilung246` | § 246 Abs 1 | „entsprechend den jeweiligen Anteilen“ |
| `arbvgMbNeuverteilung246`, `arbvgMbZusatzsitz246` | § 246 Abs 2 | „mehrere Sitze … demselben Mitgliedstaat“, „in dem die Europäische Gesellschaft ihren Sitz haben wird“, „der höchste Anteil“ |
| `arbvgMbAenderung246` | § 246 Abs 3 | „abberuft bzw. zusätzliche Sitze“ |
| `arbvgMbQuotenregime247` | § 247 Abs 1a, § 272 Abs 32, 42 | „Wahl nach dem 31. Dezember 2017“, „nach dem 31. Dezember 2026 erfolgen“ |
| `arbvgMbEntsender247` | § 247 Abs 1, 2 | „durch den SE-Betriebsrat“ |
| `arbvgMbMitglied247` | § 247 Abs 4 | „beginnt mit der Bekanntgabe“ |
| `arbvgMbBeschluss248`, `arbvgMbAusschuss248` | § 248 | „gilt § 110 Abs. 3 vierter und fünfter Satz“, „nicht für Ausschüsse des Verwaltungsrates“ |
| `arbvgMbAnwendung249`, `arbvgMbRueckausnahme249` | § 249 | „insoweit nicht anzuwenden“, „jedenfalls anzuwenden“ |
| `arbvgMbVerschwiegen250`, `arbvgMbSchweigtGegenueberOertlichen250` | § 250 | „auch nach dem Ablauf des Mandates“, „gilt nicht gegenüber den örtlichen Arbeitnehmervertretern“ |
| `arbvgMbSchutz251`, `arbvgMbFreistellungRest251` | § 251 | „soweit diese Beschäftigte … sind“, „bis zum Höchstausmaß von einer Woche“ |
| `arbvgMbFuenfterTeil252` bis `arbvgMbEignungGilt252` | § 252 | „es sei denn“, „keine Anwendung“, „bestehen … fort“ |
| `arbvgMbFristBeginn253`, `arbvgMbFrist2020Ungeprueft253`, `arbvgMbAntragsteller253`, `arbvgMbStrafbarkeit253`, `arbvgMbFristEnde253`, `arbvgMbAntragErfuellt253` | § 253 | „bis zu 2 180 Euro“, „nur zu verfolgen und zu bestrafen, wenn“, „binnen sechs Wochen ab Kenntnis“ |
| `arbvgMbSceAbs1`, `arbvgMbSce50`, `arbvgMbSceGeltung254` | § 254 | „seit mindestens zwei Jahren“, „mindestens 50 Arbeitnehmer“, „mindestens ein Drittel“ |
| `arbvgMbSceBeteiligte255`, `arbvgMbSceBetroffen255` | § 255, § 254 Abs 4 | „unmittelbar an der Gründung … beteiligten Unternehmen“ |
| `arbvgMbSceAufforderung257` | § 257 Abs 2 | „mindestens vier Wochen vor Unterzeichnung der Satzung“, „unmittelbar nachdem“ |
| `arbvgMbSceBesondereMehrheit257`, `arbvgMbSceMitbestimmung257` | § 257 Abs 3, 4 | „mindestens 50%“ |
| `arbvgMbSceP110`, `arbvgMbSceNiveau257`, `arbvgMbSceEignungGilt` | § 257 Abs 5 bis 7 | „zumindest dasselbe Niveau“ |
| `arbvgMbWegWirksam244` | § 227 Abs 2 | „nicht fassen, wenn in der umzuwandelnden Gesellschaft Vorschriften über die Mitbestimmung bestehen“ |
| `arbvgMbSchwelle80`, `arbvgMbRegime` | §§ 258, 263, 267 | „80% des Schwellenwerts entspricht“, „haben oder haben werden“ (Spaltung nur „haben“), „bleibt § 110 … unberührt“ |
| `arbvgMbUmfangGeringer` | §§ 258, 263, 267 Abs 2 | „nach dem Anteil der Arbeitnehmervertreter“ |
| `arbvgMbBetroffen` | §§ 259, 264, 268 | „werden soll“; § 268 auch die spaltende Gesellschaft |
| `arbvgMbForm`, `arbvgMbKraftGesetzes` | §§ 260, 265, 269, § 261 Abs 1 | „durch Verschmelzung“, „durch Umwandlung“, „mindestens einem Drittel“, „mit Ausnahme des § 244“ |
| `arbvgMbVerzichtZulaessig`, `arbvgMbVerteiler`, `arbvgMbVerzichtsinfoVollstaendig` | § 261 Abs 1, 2, 5 | „können … beschließen“, „unverzüglich zu informieren und … hinzuweisen“ |
| `arbvgMbNachAbbruch`, `arbvgMbFreistellung` | §§ 260, 265, 269 | „§ 110 anzuwenden“, „Betriebe in mindestens zwei Mitgliedstaaten“ |
| `arbvgMbMassgeblicheEinberufung`, `arbvgMbBesetzungAusland`, `arbvgMbNeuEntscheiden261` | § 261 Abs 4 bis 6 | „die größere Zahl an Arbeitnehmern“, „keine Regelung getroffen“, „oder gegebenenfalls eine andere Entsendung“ |
| `arbvgMbNachfolge` | §§ 262, 266, 270 (alt: § 262) | „für die Dauer von vier Jahren nach Wirksamwerden“; alt „von fünf Jahren“ |
| `arbvgMbTeilBeginn`, Stichtage in `Wirksamkeit272` | § 272 | „treten mit … in Kraft“, „nach dem … eingestellt“ |

## Befunde und Lesarten

* § 247 Abs 1 nennt „§ 234“ (so schon BGBl. I Nr. 82/2004); gemeint ist die Verteilung nach § 246.
* § 261 Abs 1 verweist auf sich selbst (BGBl. I Nr. 60/2023; bis dahin § 260); § 261 Abs 6 nennt „Abs. 4“ statt Abs 5 (so schon BGBl. I Nr. 77/2007).
  Für diese drei Stellen gibt es Fehlerseiten.
* § 272 Abs 34 nennt „§ 264 Abs. 33“, nach der Umbenennung 2023 ist das § 272. Bei Erlassung war die Stelle richtig; nur Befunde.
* Spannungen in `ArbVG/MitbestimmungUmgruendung258`: mehr als vier Fünftel (Lesart `ja`), Beschluss zwischen 25 % und einem Drittel,
  Abbruchbeschluss trotz Mitbestimmung bei Umwandlung und Spaltung, Nachlauf bei Verschmelzungen vor dem 1. August 2023.
* Offen im Modell: Spaltung mit künftigem Inlandssitz; Gleichstand bei Form und Zusatzsitz; Verteilung mit Bruchteilen; Verwaltungsrat
  bei Entsendungen 30. Juni bis 31. Dezember 2026; gleicher oder größerer Anteil beim Niveau nach § 257 Abs 6; fünftes Jahr nach einer
  Verschmelzung vor dem 1. August 2023.
* RL 2001/86/EG Art. 7 Abs 1 Buchstabe b verlangt zusätzlich die Zustimmung der zuständigen Organe; § 244 Abs 1 nennt sie nicht (Spannung
  bei § 232 in `ArbVG/SeBetriebsrat232`).

## Rechtsprechung

Justiz-Abfragen ‚ArbVG §244‘ bis ‚§272‘: je 0 Treffer. Suchworte (26. Dezember 2026): ‚Europäische Gesellschaft Mitbestimmung‘ (Rechtssätze 0, Entscheidungstexte 9,
keine einschlägig), ‚grenzüberschreitende Verschmelzung Mitbestimmung‘ (0), ‚Europäische Genossenschaft Arbeitnehmer‘ (4, keine einschlägig),
‚EU-Verschmelzungsgesetz Mitbestimmung Arbeitnehmer‘ (0), ‚SE-Betriebsrat‘ VwGH (0), ‚Mitbestimmung Aufsichtsrat Verschmelzung‘ VwGH (0).
Zitiert nur VwGH 93/02/0240 (zu § 160, als Vergleich). Art. 1 bis 4 und 79 nicht abgefragt, VfGH nicht abgefragt, EuGH nicht geladen und nicht zitiert.

## Abgleich mit den Reviews der Pakete 5 und 6

* **Nur kraft Gesetzes (§ 232 Abs 2):** §§ 245 bis 249 sind in Titel, Kopf, Modultabelle und Annahmen so gekennzeichnet; §§ 250 und 251 gelten allgemein.
* **§ 227 Abs 4:** `Weg.ohne` hat das Feld `wiederaufgenommen`. Im VIII. Teil wird es nicht beachtet (§ 227 Abs 3 und 4 dort ausgeschlossen).
* **§ 227 Abs 2:** In der Europäischen Gesellschaft (und der SCE) zählt ein Beschluss bei Umwandlung mit Mitbestimmung nicht.
* **Postlauf:** § 253 rechnete schon mit dem Aufgabetag.
* **Unmögliche Eingaben:** Zahlen, die nicht zusammenpassen (auch je Staat), leere oder doppelte Listen werden nicht entschieden
  (`none`, `offen`, `unmoeglich`).
* **Zeitliche Geltung:** VI. Teil seit 8. Oktober 2004 (Funktionen mit Datum antworten davor nicht; § 253 liefert `none`), VII. Teil seit
  18. August 2006 (`nichtInKraft`). Funktionen ohne Datum gelten nur seit dem jeweiligen Beginn (Annahmen). Frist im Frühjahr 2020: `none`.
* **`@key`:** reine Begriffsbestimmungen und nicht gerechnete Sätze der §§ 259, 261, 264, 268 sind jetzt `@nicht-modelliert`.
* **§ 261 Abs 6:** Die zweite Alternative (andere österreichische Entsendung) fehlte und ist ergänzt.
* **Ohne österreichischen Betriebsrat:** Kein Modul dieses Pakets entscheidet, wer entsendet werden kann.

## Prüfungen

* Gezielter Bau der sieben Module mit `--wfail`: ohne Warnung.
* `stellen.py … --streng`: 146/146 Absätze, 289/289 Sätze, 0 Fehler, 0 Warnungen; `--bericht` §§ 244 bis 272: 280 Stellen, 0 ohne Nennung.
* `hinweise.py` (Module und `--nur-fehler`), `test_gesetze.py`, `check_sources.sh --ohne-tests`, `zitate_gate.py`, `test_ris.py`, `test_rechtsprechung.py`, `hash_gate.py`, `zitate.py` je Modul, `kernlogik.py`: grün.
* **Nicht gelaufen:** Gate, Vollbau, Linkprüfung der Webseite (`ApiIndex.lean` importiert die Wurzeldatei), `dot_export.sh`.

## Mutation

`tools/mutiere.py -j 1`, drei Läufe. Stand vor dem Review:

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `MitbestimmungKraftGesetzes244` | 101 | 101 | 0 |
| `MitbestimmungsRechte247` | 93 | 93 | 0 |
| `SeStrafbestimmungen252` | 77 | 73 | 4 |
| `EuropaeischeGenossenschaft254` | 106 | 106 | 0 |
| `MitbestimmungUmgruendung258` | 144 | 144 | 0 |
| `Wirksamkeit272` | 43 | 43 | 0 |

Die vier Überlebenden sind gleichwertig (`le`/`lt` bei gleichen Daten, vertauschte Argumente in der symmetrischen Wahl der späteren
Kenntnis). Die nach dem Review geänderten Definitionen wurden neu mutiert, Ergebnis im Review-Bericht unter „Erledigung“.

## Offen

* Frist des § 253 im Frühjahr 2020: nicht geprüft.
* Ob Art. 7 Abs 1 Buchstabe b der RL 2001/86/EG anderswo umgesetzt ist.
* Die sinngemäß anwendbaren Teile des VI. Teiles (§ 260 Abs 1, § 261 Abs 2 bis 7, § 257 Abs 1) sind nur so weit gerechnet, wie oben genannt.
* Ein DOT-Diagramm „welche Regel gilt“ (`arbvgMbRegime`) ist nicht angelegt.
* Vorschläge aus den Kopfdateien zu Modulnamen wurden durch Namen mit Paragrafennummer ersetzt.

Die Signaturen der Pakete 1 bis 6 sind unverändert; geändert wurde dort nur die innere Schreibweise von `seAbbruchbeschluss`
(gleiches Ergebnis) und die Schlüsselzuordnung zu § 272. Keine veröffentlichten Ergebnisse geändert.

## Gate

Volles Gate am 26. Dezember 2026 auf `101ca1edc`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
