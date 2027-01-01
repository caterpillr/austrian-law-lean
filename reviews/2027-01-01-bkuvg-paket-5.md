# B-KUVG Paket 5: Träger, Schadenersatz, Vertragspartner, Verfahren und Verwaltung (§§ 118 bis 159g)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Keine Rechtsauskunft.

## Umfang

Abschnittsgrenzen nach dem Gesetz: Dritter Teil Abschnitt I (§§ 118 bis 124), II (§§ 125 bis 127a), III (§ 128), IV (§ 129); Vierter Teil
(§§ 130 bis 159g: Verwaltungskörper 130 bis 140, Aufgaben 141 bis 145, Vermögen 150 bis 153a, Aufsicht 154 bis 157a, Satzung 158,
Bedienstete 159, Daten 159a bis 159e, Schluss 159f und 159g). §§ 146 bis 149 sind aufgehoben. §§ 1 bis 117b wurden nicht geändert.

| Modul unter `AustrianLawLean/BKUVG/` | Paragraphen |
|---|---|
| `TraegerSozialhilfe` | §§ 118 bis 124 |
| `Schadenersatz` | §§ 125 bis 127a |
| `VertragspartnerVerfahren` | §§ 128, 129, 159a bis 159g |
| `Verwaltungskoerper` | §§ 130 bis 145, § 292 Abs 4 bis 6 |
| `VermoegenAufsicht` | §§ 150 bis 159 |

Zuordnung: 160 von 160 Absätzen, 374 von 374 Sätzen (`tools/stellen.py --streng`, 0 Fehler, 0 Warnungen), ein Teil davon als nicht modelliert
mit Begründung. Vier Fragen in `Fragen/Beamtenversicherung`, drei Befunde (`BKUVG-5`), zwei Fehlerseiten.

Übersichtsseiten: nichts ergänzt. Die Fristen und Beträge dieses Pakets treffen Träger und Organe; die vierwöchige Klagefrist gegen Bescheide ist
die allgemeine des § 67 ASGG und keine Regel dieses Pakets.

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `TraegerSozialhilfe.ersatz118` | § 118 Abs 3 | Ersatz höchstens der eigene Aufwand |
| `TraegerSozialhilfe.uebergang121` | § 121 Abs 3 | „50 v. H. der Rente für den ersten und je 10 v. H.“ |
| `Schadenersatz.uebergang125` | § 125 Abs 1 | „hat oder darüber hinaus als freiwillige Leistung erbringt“ |
| `Schadenersatz.regress125` | § 125 Abs 3 | „in derselben Dienststätte“ |
| `Schadenersatz.verjaehrung127` | § 127 | „§ 1489 des Allgemeinen Bürgerlichen Gesetzbuches“ |
| `Schadenersatz.privilegGilt` | § 127a | „§§ 333 bis 335 ASVG anzuwenden“ |
| `VertragspartnerVerfahren.bescheid129` | § 129 Z 1 | „jedenfalls ein Bescheid zu erlassen“ |
| `Verwaltungskoerper.beschlussWirksam` | § 141 Abs 3, § 292 Abs 6 | „Zweidrittelmehrheit der gültig abgegebenen Stimmen“ |
| `VermoegenAufsicht.gebarungsgruppe` | § 151a | „Personengruppe nach Z 2 zuzurechnen“ |
| `VermoegenAufsicht.vorlagepflichtig` | § 155 Abs 3 | „Der Aufsichtsbehörde und dem Bundesminister für Finanzen“ |

## Lesarten und Zweifel

* § 125 hat keinen Satz wie § 332 Abs 3 ASVG: Bei einem Anspruch nach § 333 ASVG ist der Übergang `offen`.
* § 127: nur § 1489 ABGB; die Dreijahresregel des § 337 Abs 1 ASVG ist nicht übernommen (§ 127a nennt nur §§ 333 bis 335).
* § 129 Z 1: ‚sonstige Leistung‘ wie in § 367 ASVG gelesen; Rehabilitation `offen`. Gegenlesart im Modul.
* § 121 sagt nichts über unterstützte Angehörige (anders als § 324 ASVG): `offen`.
* § 156 Abs 1 Satz 3: für den Beirat § 132 Abs 2 bis 6; die gemeinte Aufgabenregel bleibt offen.

## Gesetzesfehler

* § 132 Abs 5 Z 1: Richtlinien nach § 30a Abs 1 Z 33 ASVG statt Z 31 (Fehlerseite).
* § 156 Abs 1 Satz 3: § 132 hat keinen Abs 7, § 143 passt nicht (Fehlerseite).
* Kleinere Schreibfehler ohne Fehlerseite: § 153a „dem Bundesministerin“, § 155 Abs 5 „mitwirken“.

## Wortvergleich mit ASVG und GSVG

Ähnlichkeit nach Wörtern B-KUVG ↔ ASVG: §§ 118/320b 0,23; 119/321 0,65; 120/323 1,00; 121/324 0,80; 123/329 0,80; 124/330 0,71;
125/332 0,74; 126/336 0,74; 127/337 0,49; 133/421 0,41; 141/432 0,95 (zwei Drittel statt Doppelmehrheit); 143/434 0,29; 152/446 0,96;
155/449 0,86; 157a/452a 1,00. B-KUVG ↔ GSVG: 118/182 0,23; 119/183 0,79; 120/184 1,00; 121/185 0,82 (B-KUVG ohne Angehörigensatz);
122/186 0,57; 123/188 0,75; 124/189 0,75 (ohne den Ausschluss für fällige Geldleistungen); 125/190 0,82 (freiwillige Leistung).
Die Unterschiede wurden nicht geglättet.

## Änderungen im Dezember 2026

Keine Bestimmung dieses Pakets ist durch BGBl. I Nr. 145 bis 148/2026 geändert; die Liste zum 1. Juni 2028 weicht nur bei § 263 ab
(außerhalb des Pakets). Keine eigene Fassung 2027 für §§ 118 bis 159g.

## Nicht modelliert (Auswahl)

Verordnungsermächtigungen (§ 118a, § 119a, § 159d Abs 3, § 159e Abs 3), Organhaftpflicht bei Geldstrafen (§ 136 Abs 2 Satz 2), Umsetzung
von Unionsrecht und sprachliche Gleichbehandlung. Die Gründe stehen in den Modulköpfen.

## Mutation

Fünf Module mit `tools/mutiere.py`: Überlebende durch Beispiele getötet oder als gleichwertig begründet, jeweils im Modulabschnitt
‚Mutationsprüfung‘.

## Rechtsprechung

§ 125: OGH vier Rechtssätze gelesen (RS0133763 genutzt; RS0086035, RS0032718, RS0086033 nicht gerechnet), VwGH kein Treffer. §§ 118, 121,
123, 127a, 129, 135: kein Rechtssatz bei OGH und VwGH. Die übrigen Paragraphen nicht abgefragt.

## Hinweise der Vorprüfung

`funktionsgebuehrImRahmen`, `rechtzeitig118`, `verjaehrung127` und `erfolgsrechnungRechtzeitig` ohne Übersichtsseite: Sie betreffen Träger und Organe
oder die allgemeine Verjährung nach § 1489 ABGB. Die zwei Hinweise zu Fragen in `Fragen/Beamtenversicherung` (Land, Satzzahl) betreffen
frühere Fragen, nicht die vier neuen.

## Nicht geprüft

* Verordnungen zu Funktionsgebühr, Sitzungsgeld, Bedarfsprüfung und Aufsichtsgebühr: Eine Titelsuche im RIS ergab nichts Passendes; weiter
  wurde nicht gesucht, Inhalte sind nicht gerechnet. Die Satzung der BVAEB 2027 wurde für diese Paragraphen nicht ausgewertet.
* Materialien zu BGBl. I Nr. 100/2018 nicht gelesen.
* Entscheidungsbäume und Übersichtsseiten zur Sozialversicherung: nur nach B-KUVG, § 333 und Schmerzengeld durchsucht, kein Widerspruch
  gefunden.
* Vollbau und Gate: siehe unten.

## Geänderte Ergebnisse

Keine bestehenden Ergebnisse oder Signaturen geändert; `Fragen/Beamtenversicherung` nur ergänzt.

## Endkontrolle

Alle neuen Funktionen, Fragen, Befunde und Fehlerseiten gegen die §§ 118 bis 159g, § 292 Abs 4 bis 6 und § 297 Abs 3 B-KUVG sowie § 30a Abs 1 Z 31 und 33 ASVG gelesen. Kein falsches Ergebnis gefunden. Berichtigt wurden nur Texte:

* „Art“ der fünf Spannungen: Wortlaut, weil keine Rechtsprechung oder Materialien ausgewertet sind.
* Frage zur Versehrtenrente: Ob der Bescheid bei abgelehnter Unfallheilbehandlung von selbst kommen muss, lässt § 129 offen; die Antwort sagt das jetzt.
* Beschreibung der Monatsangaben in `Verwaltungskoerper`: angefangene Monate.
* Kommentar zum Verjährungsbeispiel zu § 127 an die Rechnung angeglichen.

Nicht nachgelesen: Rechtssätze und Materialien.

## Gate

Volles Gate am 1. Jänner 2027 auf `9a7a23f30`: alle Spalten 0 (Negativkontrollen nicht nötig, Prüfcode unverändert).
