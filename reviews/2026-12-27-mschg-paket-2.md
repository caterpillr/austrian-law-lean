# MSchG 1979, Paket 2 (§§ 15c bis 15r): Paketbericht

Stand: 27. Dezember 2026. Gesetz: Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`). Paket 3 (§§ 16 bis 39) ist nicht
angefangen. Ein Review steht aus.

## Umfang

Neue Bestimmungen: §§ 15c, 15e, 15f, 15g, 15k, 15l, 15m, 15o, 15p, 15q, 15r.

| Modul | Inhalt |
| --- | --- |
| `MSchG.AdoptionKarenzRechte15c` | §§ 15c, 15e, 15f, 15g |
| `MSchG.TeilzeitVerfahren15k` | §§ 15k, 15l |
| `MSchG.KarenzErsatzAustritt15m` | §§ 15m, 15o, 15p, 15q, 15r |
| `MSchG.DiagrammElternteilzeit` | Entscheidungsbaum, Seite `diagramme/elternteilzeit` |
| `Fragen.KarenzUndElternteilzeit` | fünf Fragen (Zuverdienst, Anrechnung, Schweigen, Pflegekind, Austritt) |

Geändert: `MSchG.Mutterschutz` (siehe unten), eine Zeile in `CORRECTIONS.md`, drei Punkte in `site/befunde.md`,
Webseiteneinträge, `tools/DotExport.lean`, `stand/`.

`tools/stellen.py --streng` über die Module des Pakets samt `Mutterschutz`: 38/38 Absätze, 78/78 Sätze zugeordnet,
0 Fehler, 0 Warnungen.

## Nicht modelliert

* § 15c Abs 2 Satz 1 und Z 4, § 15o Satz 3: Verweis und Wortersetzungen.
* § 15e Abs 1 Satz 2 und 3: Folge ohne Berechnung; Pflicht ohne genannte Folge.
* § 15f Abs 5: Bekanntgabe und Wiederantritt ohne genannte Folge.
* § 15k Abs 1 Satz 3 und 4, Abs 2 Satz 2: Aufzeichnung, Unterschrift, Beilage.
* Folgen des Austritts nach § 15r für Abfertigung und Ausbildungskosten (andere Module).
* Im Entscheidungsbaum: öffentlicher Dienst (§ 23), Väter (VKG nicht geprüft), einmal je Kind, Mindest- und Höchstdauer.

## Wortvergleich

| Funktion | Stelle | Tragende Worte |
| --- | --- | --- |
| `stufe, anspruchKarenz` | § 15c Abs 1 | „das zweite Lebensjahr noch nicht vollendet“, „im selben Haushalt“, „unentgeltliche Pflege“ |
| `rahmen` | § 15c Abs 2 Z 3, Abs 3 | „bis zu sechs Monaten“, „in der Dauer von sechs Monaten“ |
| `beginnErlaubt` | § 15c Abs 2 Z 1 | „im Anschluss an eine Karenz des anderen Elternteils“ |
| `bekanntgabeSofort` | § 15c Abs 2 Z 2 | „unverzüglich bekannt zu geben“ |
| `mitteilungErsetztMeldung` | § 15c Abs 4 | „muss mit der Mitteilung das Verlangen … verbunden sein“ |
| `geringfuegig` | § 15e Abs 1 | „nicht übersteigt“ |
| `imHoechstmass, nebenbeiErlaubt` | § 15e Abs 2 und 3 | „höchstens 13 Wochen im Kalenderjahr“, „im aliquoten Ausmaß“, „Mit Zustimmung des Dienstgebers“ |
| `sonstigeBezuege` | § 15f Abs 1 | „dem Teil des Kalenderjahres entspricht“, „günstigere Regelungen“ |
| `angerechneteMonate` | § 15f Abs 1 Satz 3 | „in vollem in Anspruch genommenen Umfang“ (früher: „bis zum Höchstausmaß von insgesamt zehn Monaten“) |
| `verfallEnde` | § 15f Abs 1a | „bereits erworben hat“, „bis zum Ablauf von zwei Wochen nach Ende der Karenz gehemmt“ |
| `urlaubWerktage` | § 15f Abs 2 | „soweit dieser noch nicht verbraucht worden ist“, „aufzurunden“ |
| `bestaetigung` | § 15f Abs 3 | „auf Verlangen“ |
| `karenzEndetVorzeitig` | § 15f Abs 4 | „aufgehoben wird und der Dienstgeber … begehrt“ |
| `vereinbarungNichtAusgeschlossen` | § 15f Abs 4a | „kann nicht vereinbart werden“ |
| `informationGeschuldet` | § 15g | „wichtige Betriebsgeschehnisse“, „insbesondere“ |
| `betriebsratBeizuziehen, vertretungBeiziehbar` | § 15k Abs 1, § 15l Abs 1 | „auf Verlangen der Dienstnehmerin“, „im Einvernehmen“ |
| `schriftlicheBegruendung` | § 15l Abs 1 | „muss er dies schriftlich begründen“ |
| `antragsfristEnde, nachBekanntgabe` | § 15k Abs 2 | „binnen vier Wochen“, „nicht binnen weiterer zwei Wochen“ |
| `klagsfristEnde, klageRechtzeitig, nachVergleichsversuch` | § 15k Abs 3 | „binnen einer weiteren Woche“, „mit dem auf den Vergleichsversuch folgenden Tag“ |
| `teilzeitWirksam` | § 15k Abs 3 | „mit der Rechtskraft des Urteils wirksam“ |
| `klageVereinbart` | § 15l Abs 2 | „binnen zwei Wochen“, „insoweit abzuweisen“ |
| `klagender, ohneKlage, aenderungsKlageEnde` | § 15k Abs 4 und 5, § 15l Abs 3 und 4 | „andernfalls die Teilzeitbeschäftigung unverändert bleibt“ |
| `aenderungNachUrteil` | dieselben | „überwiegen“ |
| `sonderregeln, anfechtbarErsterInstanz` | § 15k Abs 6, § 15l Abs 5 | „kein Kostenersatzanspruch“, „§ 517 Abs. 1 Z 1, 4 und 6“ |
| `meldungStattTeilzeit, karenzStattEnde` | § 15m Abs 1 | „binnen einer Woche“, „bis zur Entscheidung“ |
| `karenzHoechstEnde` | § 15m, § 15q | „längstens“ |
| `meldungNachUrteil` | § 15m Abs 2 | „binnen einer Woche nach Zugang des Urteils“ |
| `teilzeitBeginnErlaubt, bekanntgabeTeilzeitSofort` | § 15o | „frühestens mit der Annahme“, „unverzüglich“ |
| `lageAnspruch` | § 15p | „außer Betracht bleibt“ |
| `karenzErsatz, bekanntgabeErsatz` | § 15q | „nimmt der andere Elternteil keine Karenz“, „nachzuweisen“ |
| `austrittSchutzfrist` | § 15r Z 1 | „eines lebenden Kindes während der Schutzfrist“ |
| `austrittAdoption` | § 15r Z 2 | „innerhalb von acht Wochen“ |
| `austrittKarenz` | § 15r Z 3 und 4 | „drei Monate vor Ende der Karenz“, „von weniger als drei Monaten“ |

## Geänderte Ergebnisse und Signaturen

* `MSchG.Mutterschutz.teilzeit`: Außerhalb der Bandbreite `nurVereinbarung` statt `ausgeschlossen` (§ 15j Abs 10).
* `gemeinsameVoraussetzungen` prüft die Bandbreite nicht mehr; neu `bandbreiteEingehalten`.
* Satz `teilzeit_ohne_bandbreite_ausgeschlossen` heißt jetzt `teilzeit_ohne_bandbreite_kein_anspruch` und sagt nur noch,
  dass kein Rechtsanspruch besteht.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, `Justiz`; Abfragen und Treffer stehen in den Modulköpfen. `VwGH` und `VfGH` nicht
abgefragt. Unionsrecht nicht geprüft; kein Ergebnis stützt sich darauf.

## Spannungen

Drei mit eigener Überschrift: Karenz nach dem zweiten Lebensjahr ohne gemeinsamen Haushalt (Ergänzung), keine Klagsfrist
bei der vereinbarten Teilzeit (Gerichte), Ausbildungskosten nach dem Austritt (Analogie). Sonst Wortlautfragen.

## Mutation

`tools/mutiere.py -j 1`. Der erste Lauf fand vor allem fehlende Grenztage (16, 10 und 25 Überlebende) und in
`lageAnspruch` wirkungslose Zahlen. Nach neuen Grenzfall-Sätzen und neuem `lageAnspruch`:

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| `AdoptionKarenzRechte15c` | 199 | 196 | 3 |
| `TeilzeitVerfahren15k` | 110 | 108 | 2 |
| `KarenzErsatzAustritt15m` | 100 | 93 | 7 |
| `DiagrammElternteilzeit` (erster Lauf, unverändert) | 59 | 59 | 0 |

Die Überlebenden sind gleichwertig: vertauschte Argumente von `Wertung.und` und `karenzEndeLebensmonat`; `lt` gegen `le`,
wo beide Zweige denselben Wert geben; der Karfreitag-Schalter, wo er das Ergebnis nicht ändert (rückwärts laufende Frist,
Schutzfrist). `mschg_lage_ohne_ausmass` wird von keinem Mutanten gebrochen: Er hält fest, dass das Stundenausmaß nicht
eingeht. `eltern_teilzeit_verlinkt` prüft nur die Links.

## Offene Punkte und was nicht geprüft wurde

* Kein Gate, kein Vollbau, kein Lauf von `site/build.py`; Links der neuen Seiten prüft erst das Gate.
* Beginn der Woche nach § 15m Abs 1, Postlauf bei der Klage nach § 15k Abs 3, Zählung „drei Monate vor Ende“: offen
  gelassen.
* § 15h vor dem 1. 11. 2023 (bis zum siebten Geburtstag) rechnet der Baum nicht; er beschreibt das geltende Recht.
