# Review: Salzburger Heizungsanlagen-Verordnung 2010 (Errichtung, Überprüfungen, Mängelbehebung, Übergang)

Geprüft: `AustrianLawLean/SbgHeizV/Errichtung.lean`, `Ueberpruefungen.lean`, `Inspektion.lean` (nur die geänderte Zeile) und
`AustrianLawLean/Fragen/HeizungSalzburg.lean` gegen die RIS-Texte (Gesetzesnummer 20000675). Zuerst wurden die Fragen und
Grenzfälle allein aus dem Text beantwortet, dann mit dem Modell verglichen. Kein Lean-Build, keine Judikaturabfrage.

Klassen: 1 falsches Ergebnis, 2 irreführend oder überzogen, 3 kleiner, 4 Prosa.

## Ergebnis

Zwei Funde der Klasse 1, zwei der Klasse 2, vier der Klasse 3, vier der Klasse 4. Die Antworten der sechs Fragen und die
geprüften Grenzen (26, 50, 400, 500 kW; 100 kW; 1 und 20 MW; 250 Stunden; 1 000 m²; Überprüfungsfenster; Verlegung;
4. Oktober 2027; Grenztage der §§ 38 und 39) gehen mit dem Text auf.

## Klasse 1

### 1.1 `messoeffnungEinfachPasst` (`Errichtung.lean`, Zeilen 145 bis 154): Abstand zur Abgasumlenkung fehlt

§ 15 Abs 1: „in einem Mindestabstand des zweifachen Rohrdurchmessers von der Feuerstätte bzw einer Abgasumlenkung“.

Die Funktion kennt nur `abstandFeuerstaette`. Gegenbeispiel: Rohr 150 mm, Öffnung 1 000 mm von der Feuerstätte, aber 10 mm
hinter einem Bogen, Auslauf 150 mm. Modell: `true`. Nach dem Text ist der Mindestabstand nicht eingehalten.

Vorschlag: zweiter Parameter `abstandUmlenkung : Option Nat` (`none`: keine Umlenkung davor), Bedingung `2 * rohr ≤ a`, und
ein Grenzbeispiel. Im Docstring nennen, dass der gerade Teil, die Verschließbarkeit und die Zugänglichkeit nicht geprüft werden.

### 1.2 `zulaessig` (`Errichtung.lean`, Zeilen 222 bis 228): Schwefelgehalt von Heizöl leicht und mittel fehlt

§ 21 Abs 1: Heizöl leicht „Höchstzulässiger Schwefelgehalt: 0,20 % M“, Heizöl mittel „Höchstzulässiger Schwefelgehalt: 0,40 % M“.

`.heizoelLeicht` und `.heizoelMittel` haben keine Eingabe dafür. Gegenbeispiel: Heizöl leicht mit 1 % Schwefel in einer Anlage
mit 500 kW gibt `.ja`. Unter „Nicht modelliert“ stehen nur die Anforderungen an „gasförmige und flüssige Kraftstoffe und an
biogene Brennstoffe“ und die Schwefelgehalte der Heizöle extra leicht, nicht die von leicht und mittel.

Vorschlag: Schwefelgehalt in Hundertstel Masseprozent als Argument beider Konstruktoren (`≤ 20` bzw. `≤ 40`), Grenzbeispiele
20/21 und 40/41, `frage_heizoel_leicht` anpassen.

## Klasse 2

### 2.1 `zulaessig` (`Errichtung.lean`, Zeilen 225 bis 229): schwere Heizöle im Blockheizkraftwerk

§ 21 Abs 1: „Zulässig nur in Feuerungsanlagen > 400 kW Nennwärmeleistung“ (ebenso mittel und schwer: „nur in Feuerungsanlagen“).

Die Funktion fragt nicht, ob es ein Blockheizkraftwerk ist, und gibt auch dafür `.ja`. „Nicht modelliert“ erwähnt nur
allgemein „Unterschiede zwischen Feuerungsanlagen und Blockheizkraftwerken“; das sichere `.ja` bleibt.

Vorschlag: Eingabe `bhkw : Bool`; bei den drei Heizölen dann `.offen` (§ 2 unterscheidet Feuerungsanlage und BHKW, die
Tabelle sagt zum BHKW nichts Ausdrückliches).

### 2.2 `waermemengenzaehlerPflicht` (`Errichtung.lean`, Zeilen 134 bis 138): `@key 20000675/p14` deckt den ganzen Paragraphen

Modelliert ist nur § 14 Abs 1 Satz 3. Der Tag erklärt auch Abs 1 Satz 1 und 2 sowie Abs 2 und 3 für modelliert. Satz 1 und 2
(„Heizungsanlagen müssen mit einer Messeinrichtung […] ausgestattet sein“, mit der Ausnahme „Dies gilt nicht, wenn durch andere
Nachweise […] einfach ermittelt werden kann“) sind weder modelliert noch unter „Nicht modelliert“ genannt.

Vorschlag: `@key 20000675/p14/abs1/satz3`; Satz 1 und 2 modellieren (Ausnahme als `Wertung`) oder mit Grund als
`@nicht-modelliert` führen, ebenso Abs 2 und 3.

## Klasse 3

### 3.1 `sanierungRechtzeitig` (`Ueberpruefungen.lean`, Zeilen 515 bis 519): nach der Höchstfrist noch `offen`

§ 29 Abs 3: „auf höchstens ein Jahr“, „auf höchstens drei Jahre“. Bei `.einJahr` und `.dreiJahre` bleibt eine Sanierung zehn
Jahre nach der Feststellung `.offen`, obwohl sie sicher verspätet ist. Vorschlag: `.nein`, wenn `fristgerecht` zum
Jahrestag (`plusJahre 1` bzw. `3`) `.nein` ergibt; dazwischen weiter `.offen`.

### 3.2 `ausserordentlich` (`Ueberpruefungen.lean`, Zeilen 405 bis 410): sichere Pflicht wird `offen`

§ 27 Abs 2: „im Fall des Abs. 1 Z 1 innerhalb von vier Wochen nach der Änderung“. Bei `umbau = true` und `anzeichen = .offen`
ist die Überprüfung jedenfalls bis vier Wochen nach der Änderung fällig (früher, wenn die Anzeichen vorliegen). Das Modell
sagt nur `.offen`. Vorschlag: eigener Ausgang „spätestens bis … (allenfalls unverzüglich)“.

### 3.3 `grenzwerteAnwendbar` (`Errichtung.lean`, Zeilen 259 bis 263): `true` sagt mehr als § 38 Abs 4

§ 38 Abs 4 ist nur eine Ausnahme für alte Blockheizkraftwerke unter 1 MW. `true` heißt nur, dass sie nicht greift, nicht dass
die Grenzwerte des 4. Abschnitts anzuwenden sind (vgl. § 39 Abs 4 mit früheren Fassungen). Die Funktion hat auch keine
Eingabe „BHKW“. Vorschlag: umbenennen (etwa `nichtNach38Abs4Ausgenommen`) oder das im Docstring sagen.

### 3.4 `stilllegungAufzutragen` (`Ueberpruefungen.lean`, Zeilen 571 bis 572): `false` trotz zweitem Fall

§ 30 Abs 3 Satz 2: „ebenso, wenn bei Kleinfeuerungsanlagen die Grenzwerte gemäß dem Abschnitt 2 nicht eingehalten werden und
eine neuerliche umfassende Überprüfung zu keinem anderen Ergebnis führt.“ Der Docstring nennt die Lücke, der Name klingt aber
nach „keine Stilllegung“. Vorschlag: `stilllegungWegenFristablauf`.

## Klasse 4

* `datenblattRechtzeitig` (`Errichtung.lean`, Zeilen 113 bis 117): § 12 Abs 4 nennt „innerhalb von zwei Wochen“ ohne
  ausdrücklichen Beginn. Dass ab der erstmaligen Überprüfung gezählt wird, ist eine Lesart und sollte so heißen.
* `erstmalig_frist` (`Ueberpruefungen.lean`, Zeile 365): „vom Samstag 3. Juli 2027 rückt die Frage nur auf `offen`“ ist
  unverständlich. Vorschlag: „Endet die Frist am Samstag, 3. Juli 2027, bleibt Montag, der 5. Juli, offen.“
* `pflichtAbs1`: Ausfallreserve, die zugleich Einzelraumheizgerät oder Warmwasserbereiter ist, gibt `.offen`. Unter den
  Wortlautfragen steht nur das Zusammentreffen mit Z 2. Vorschlag: „(Z 2, Z 3 oder Z 4)“.
* `@nicht-modelliert 20000675/p39/abs6` (`Errichtung.lean`, Zeile 329) nennt einen „Stichtag von § 12 und § 23“; die
  Funktionen zu § 23 haben keinen Stichtag.

## Stichprobe zu als „ohne Wirkung“ eingestuften Abschnitten

* § 13: Anforderungen beim Errichten und Austauschen (400 und 500 kW, Pufferspeicher, Brennwerttechnik). Wirkt auf keines der
  modellierten Ergebnisse, ist als nicht modelliert genannt. Trägt.
* § 22: Lagerung fester Brennstoffe. Wirkt weder auf die Zulässigkeit nach § 21 noch auf Fristen. Trägt.
* §§ 31 und 33: Prüfberechtigte und Qualitätssicherung. Wirken auf keine modellierte Frist der Verfügungsberechtigten;
  `pruefer` setzt voraus, dass die angekündigte Person prüfberechtigt ist. § 33 Abs 5 enthält eigene Fristen für Messgeräte
  der Prüfer, die nicht modelliert und als solche (§ 33) genannt sind. Trägt.

## Erledigung

| Nr. | Klasse | Erledigung |
|---|---|---|
| 1 | 1 | Behoben: `messoeffnungEinfachPasst` hat den Abstand zur Abgasumlenkung als Eingabe (`none`: keine); Grenzbeispiele 299/300 mm. Der Docstring nennt die nicht geprüften Voraussetzungen. |
| 2 | 1 | Behoben: Schwefelgehalt von Heizöl leicht (höchstens 0,20 %) und mittel (höchstens 0,40 %) ist Eingabe; Beispiele beidseits der Grenzen. |
| 3 | 2 | Behoben: `zulaessig` hat die Eingabe `bhkw`; für Heizöle im Blockheizkraftwerk ist die Antwort offen (als Lesart genannt). |
| 4 | 2 | Behoben: `@key` nur noch auf § 14 Abs 1 Satz 3; Satz 1 und 2 sind als `messeinrichtungNoetig` modelliert, Abs 2 und 3 mit Grund als nicht modelliert geführt. |
| 5 | 3 | Behoben: `sanierungRechtzeitig` antwortet nach dem Höchstmaß von einem bzw. drei Jahren mit nein. |
| 6 | 3 | Behoben: neuer Ausgang `Faelligkeit.spaetestens` für Umbau mit offenen Anzeichen. |
| 7 | 3 | Behoben: umbenannt in `nichtVonAltausnahmeErfasst`, Docstring stellt klar, was `true` heißt. |
| 8 | 3 | Behoben: umbenannt in `stilllegungWegenFristablauf`. |
| 9 | 4 | Behoben: die Zählung ab der erstmaligen Überprüfung ist im Docstring als Lesart genannt. |
| 10 | 4 | Behoben: Docstring von `erstmalig_frist` neu gefasst. |
| 11 | 4 | Behoben: Wortlautfrage nennt auch Z 3 und Z 4. |
| 12 | 4 | Behoben: Vermerk zu § 39 Abs 6 und Prüfblatt berichtigt (§ 23 ohne Stichtag). |

Die Korrekturen sind durch Bau, Zitat- und Stellenprüfung kontrolliert, nicht durch einen weiteren Review.
