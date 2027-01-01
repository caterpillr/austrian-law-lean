# Review PR 1651: Sprengmittelgesetz 2010, Salzburger Bauproduktegesetz, Fördertransparenz Tirol und Steiermark

Rechtsstand 1. Jänner 2027. Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## Zahl je Klasse

| Klasse | Zahl | Vor dem Merge beheben |
|---|---|---|
| K1 (falsches oder zu weites Rechtsergebnis) | 2 | 1, 2 |
| K2 (unehrlicher Typ, Widerspruch) | 1 | 3 |
| K3 (fehlende Prüfung) | 3 | 4 (Stellen-Tags Salzburg), 5 (§ 23 Verordnung, mindestens in der Antwort) |
| K4 (Text) | 3 | 7 |

Keine falsche Frist, Zahl oder Richtung in den gerechneten Funktionen gefunden (außer Befund 3).

## K1

### 1. Geerbte Sprengmittel: „Genügt es …? Ja“ verschweigt die sofortige Anzeige
`AustrianLawLean/Fragen/SprengmittelFristen.lean:23` (`frage_erbe_antrag`); ebenso Zeile „Geerbte Sprengmittel“ in `site/beitraege/fristen/SprengmG.md` und der Befund in `site/beitraege/befunde/SprengmG.md`.

§ 6 Abs 1: „Befinden sich im Nachlass eines Verstorbenen Schieß- und Sprengmittel, hat derjenige, in dessen Obhut sich die Schieß- und Sprengmittel befinden, dies unverzüglich der Behörde anzuzeigen.“ § 44 Abs 1 Z 4: „nicht fristgerecht die Meldung gemäß § 6 Abs. 1 erstattet“ (bis 3 600 Euro oder Freiheitsstrafe bis sechs Wochen).

Wer nach der Antwort nur binnen vier Wochen den Schein beantragt, kann strafbar sein.

Vorschlag für die Antwort: „Die vier Wochen sind damit gewahrt. Haben Sie die Sprengmittel in Ihrer Obhut, müssen Sie den Nachlassfund aber sofort der Behörde anzeigen, nicht erst binnen vier Wochen (§ 6 Abs 1).“ Dasselbe in die Fristenzeile (Prüfsumme neu) und in den Befund.

### 2. Elf Kilogramm: „höchstens zehn Kilogramm erlaubt“ ohne die Bedingungen
`AustrianLawLean/Fragen/SprengmittelFristen.lean:61` (`frage_elf_kilo`).

Die Antwort „Nein“ stimmt. Der Nachsatz „außerhalb bewilligter Lager sind höchstens zehn Kilogramm erlaubt“ liest sich als Erlaubnis für jeden und überall.
* § 22: „Besitz und Erwerb von Sprengmitteln sind nur auf Grund einer behördlichen Bewilligung erlaubt.“
* § 23 Abs 1 Sprengmittellagerverordnung (`NOR40126270`): „… bis zu einer Höchstmenge von 10 Kilogramm … (Kleinmengen) außerhalb von bewilligten Lagern in einem geeigneten Raum und versperrtem Behältnis aufbewahrt werden.“ Abs 2 schließt etwa Wohnräume, allgemein zugängliche Hausteile, Dachböden und Heizräume aus.

Vorschlag: „Nein. Auch bis zehn Kilogramm dürfen Sie Sprengstoff nur mit Bewilligung besitzen und nur in einem geeigneten Raum (etwa nicht in Wohnräumen oder am Dachboden) in einem versperrten Behältnis aufbewahren (§§ 22, 34 Sprengmittelgesetz, § 23 Sprengmittellagerverordnung).“ Die Ausnahmen des § 2 bei Bedarf kurz danach.

## K2

### 3. Tirol: `loeschungVeroeffentlichung` ohne die Schranke des § 18 Abs 4
`AustrianLawLean/TirFTG/Fristen.lean:218`.

§ 18 Abs 4: „§ 3 in der Fassung des Gesetzes LGBl. Nr. 63/2022 ist auf Förderungen anzuwenden, die nach dem 1. Jänner 2022 ausbezahlt werden.“

`zugaenglichPflicht` gibt für eine Veröffentlichung vor 2022 `offen`. `loeschungVeroeffentlichung ⟨2015,6,1⟩ …` gibt dagegen nach sieben Jahren sicher `ja`, aus einer nicht gelesenen Fassung; zwei Funktionen zu § 3 Abs 4 antworten verschieden. Das mitgelieferte Review (Fund 11) nannte diese Funktion; die Erledigung hat nur die anderen nachgezogen. Vorschlag: dieselbe Schranke wie in `zugaenglichPflicht`, mit Beispiel.

Kleiner, im selben Zug: § 18 Abs 4 Satz 2 (Ausnahme für vor LGBl 63/2022 zugesicherte Förderungen) ist nicht modelliert, `paragraf3Anwendbar` gibt trotzdem `ja`. Im Docstring nennen oder als Eingabe führen.

## K3

### 4. Salzburg: beide Module ohne `@key` und `@nicht-modelliert`
`AustrianLawLean/SlbgBauprodG/Strafen.lean`, `Zulassung.lean`. Bestätigt (0 Treffer). `stellen.py --streng` meldet das nicht. Nachziehen für §§ 8, 18, 20 (etwa § 8 Abs 4 Sätze 4 und 5, § 18 Abs 2, § 20 Abs 7 Satz 2; Rest mit Grund).

### 5. § 23 Sprengmittellagerverordnung nicht modelliert
`AustrianLawLean/SprengmG/Lager.lean:91` (`lagerung`). Die Funktion selbst bleibt richtig (`stehtNichtEntgegen` sagt nur etwas über § 34). Die Verordnung macht aber die Antwort aus Befund 2 zu weit, und Raum, Behältnis, Rauchverbot und Originalverpackung der Zündmittel sind für Private die eigentlich nützliche Auskunft. Vorschlag: kleine Funktion zu § 23 Abs 1 bis 3 (Menge, Wohnraum, allgemein zugänglich oder Dachboden, brandgefährdet, trocken und frostsicher, versperrt, Löschhilfe) mit einer Frage.

### 6. Gründe einiger `@nicht-modelliert` tragen nicht
* `SprengmG/Verantwortliche.lean:92, 102, 133, 138, 150`: Die Abs (§§ 14 Abs 2, 20 Abs 2, 16 Abs 5, 21 Abs 5, 26 Abs 5) heißen „nicht modelliert“, der Grund sagt aber, der Zeitpunkt stehe in `ueberpruefungFaellig`. Satz 1 und 2 gehören als `@key` an diese Funktion (jetzt nur § 26 Abs 5 Satz 1), nur die Entziehung bleibt offen.
* `SprengmG/Fristen.lean:117, 162`: §§ 6 Abs 1 und 8 Abs 1 „keine Rechenregel“. Beide sind Pflichten „unverzüglich“ mit Strafdrohung (§ 44 Abs 1 Z 4 und Z 8); mindestens den Grund berichtigen, besser modellieren (siehe Befund 1).

## K4

### 7. Salzburg, Frage zur alten Tat: Mindestbetrag mit der falschen Fassung belegt
`AustrianLawLean/Fragen/SlbgBauprodG.lean:29` (`frage_slbg_alt_ohne_mindest`): „… und der Mindestbetrag gilt (§ 18 Abs 2 in der bis 31. Juli 2025 geltenden Fassung, § 20 Abs 7 …)“. Die bis 31. Juli 2025 geltende Fassung hat gerade keinen Mindestbetrag. Vorschlag: „Nein. Für diese Tat gilt § 18 Abs 2 in der bis 31. Juli 2025 geltenden Fassung: bis 50 000 Euro ohne Mindestbetrag (§ 20 Abs 7). … Dauert der Zustand über diesen Tag hinaus an, gilt der neue Mindestbetrag (§ 18 Abs 3).“

### 8. „in Kraft am 2. Januar 2027“
`TirFTG/Fristen.lean:6, 25` und `StmkFTG/Fristen.lean` (Kopf). Gemeint ist die am 1. Jänner 2027 geltende Fassung; so liest es sich, als träte das Gesetz erst morgen in Kraft. Berichtigen.

### 9. Tirol, Meldefrage: Ausnahme nicht benannt
`Fragen/FoerdertransparenzLaender.lean:18`: „oder um eine andere Ausnahme des Gesetzes“ hilft niemandem. Wie bei der Steiermark nennen (Daten schon nach § 23 Abs 1 Z 3 TDBG 2012 übermittelt; Sachleistungen und andere Fälle des § 5 Abs 6).

## Fragen: kürzen und ergänzen
* Behalten: geerbte Sprengmittel (Antrag, versäumt), Rückgabe, Entziehung, 11 kg, Gewerbeende; alle vier aus Salzburg; Name im steirischen Förderungsbericht.
* Streichen oder zusammenlegen (nützen im Alltag kaum): `frage_zehn_tonnen`, `frage_pruefung_klein`, `frage_beauftragter_alter`, `frage_allein`; die zwei fast gleichen Meldefragen Tirol und Steiermark zu einer; die Tiroler Zusammenrechnung.
* Ergänzen: „Ich habe Sprengstoff gefunden, was tun?“ (§ 8 Abs 1, sofort melden) statt nur „Gehört er dem Bund?“; „Wird mein Name in Tirol veröffentlicht?“ (§ 3 Abs 3).

## Übersichtsseiten: höchstens drei Zeilen (Meldepflichten)
1. Sprengmittel im Nachlass: sofort der Behörde anzeigen (§ 6 Abs 1).
2. Herrenlose Sprengmittel wahrgenommen: sofort die nächste Sicherheitsdienststelle verständigen (§ 8 Abs 1).
3. Verlust oder Diebstahl: sofort der nächsten Sicherheitsdienststelle melden (§ 7).

Strafrahmen jeweils § 44 Abs 1 (Z 4, 7, 8). Die Hinweise der Vorprüfung zu Nachbestellung, Fördermeldung und Zulassung betreffen Behörden und Betriebe; keine Zeile nötig.

## Andere Gesetze und Verordnungen
* Sprengmittellagerverordnung § 23: siehe Befunde 2 und 5. Die Bauvorschriften für Lager (§§ 3 bis 22) ändern keine Antwort dieses PR.
* Salzburg und die Fördertransparenzgesetze: keine fehlende Ausnahme, Frist oder Betrag gefunden, die ein Ergebnis ändert (nicht breit gesucht, siehe unten).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `nachTod`, `inVierWochen`, `folge` | § 6 Abs 3 | stimmt (4 Wochen, „oder“ als Lesart, `≤` letzter Tag) |
| `nachRechtskraft` | § 6 Abs 4, § 42 Abs 2 | stimmt |
| `entschaedigungRechtzeitig` | § 6 Abs 5, § 42 Abs 3 | stimmt (6 Monate) |
| `eigentumBundNachFund` | § 8 Abs 2 | stimmt (Lesart `ausfolgbar`) |
| `verbleib` | § 40 Abs 2, 3 | stimmt |
| `lagerung` | § 34 | stimmt (`≤` 10 000 g); § 23 Verordnung offen (Befund 5) |
| `hoechstbelagErlaubt`, `lagerBewilligungZuErteilen` | § 35 Abs 2, 4 | stimmt (`<` 10 t) |
| `pruefAbstandJahre`, `ueberpruefung…` | § 35 Abs 5 | stimmt (`≤` 500 kg: 3 Jahre) |
| `schritt`, `sicherstellungDarfAngeordnet` | §§ 33 Abs 5, 35 Abs 6 | stimmt |
| `verzeichnisZuFuehren`, `verzeichnisAufbewahrung` | § 33 Abs 1, 2, 4 | stimmt |
| `herstellerbefugnis`, `handelsbefugnis` | §§ 14 Abs 1, 20 Abs 1 | stimmt |
| `stellungErfuellt`, `verantwortlicherBestellbar`, `beauftragterBestellbar` | §§ 16, 21 Abs 3, 4; § 26 Abs 3 | stimmt |
| `nachbestellungRechtzeitig`, `meldungVorAufloesung` | §§ 16, 21 Abs 7, 27 Abs 1, 4 | stimmt |
| `ueberpruefungFaellig` | §§ 14, 16, 20, 21, 26 | stimmt; Tags siehe Befund 6 |
| `heranziehbar`, `bedienungZulaessig` | § 37 | stimmt (`heranziehbar`: `ja` heißt nur „steht nicht entgegen“, so dokumentiert) |
| `rahmenFuer`, `untergrenzeMitMilderung` | SBG §§ 18 Abs 2, 20 Abs 5, 7; § 20 VStG | stimmt; ohne Tags |
| `befristungZulaessig`, `verlaengerung…` | SBG § 8 Abs 4 Sätze 4, 5 | stimmt (Zählweise als Annahme); ohne Tags |
| Tirol `zeitlichePflicht`, `leistungsmitteilungPflicht`, `mitteilungRechtzeitigTirol` | §§ 13 Abs 1, 2; 18 Abs 5 | stimmt |
| Tirol `folgemonatEnde`, `zusammenzaehlen`, `veroeffentlichung…`, `zugaenglichPflicht` | § 3 | stimmt |
| Tirol `loeschungVeroeffentlichung` | §§ 3 Abs 4, 18 Abs 4 | Abweichung (Befund 3) |
| Tirol `vollstaendigkeitTirol`, `loeschungNachAbwicklung` | §§ 12 Abs 3, 15 Abs 2 | stimmt |
| Steiermark `zeitlichePflicht`, Meldung, Vollständigkeit | §§ 10 Abs 3, 12 Abs 1, 4, 17 | stimmt |
| Steiermark `namensnennungImBericht`, `berichtsausnahme`, Dauer, Löschung | §§ 13 Abs 1 bis 4, 15 Abs 8 | stimmt |

## Änderungen an Bestehendem und Werkzeuge
* `Alltagsfristen/Uebersicht.lean`: neuer Wert `eigentumserwerb`; kein vollständiger Fallunterschied über `Beginn` bei den Importeuren gefunden; `verify/test_uebersicht_fristen.py` läuft durch (304 Zeilen).
* `stand/VStG-10005770.json`: nur Ergänzungen (Salzburger Strafmodul als zitierende Datei, ein VwGH-Indexeintrag). Richtig. Übrige `stand/`: nur neue Einträge, nichts verloren. Gleiche Gesetzesnummern anderer Länder (20000530 Kärnten, 20000919 Niederösterreich) liegen in eigenen Dateien; keine Kollision im Stellenbericht.
* Satznamen: Stichprobe der neuen Namen ohne Gesetzespräfix, keine Doppelten gefunden. `verify/kernlogik.py`: nichts zu den neuen Dateien; `Strafrahmen` hat keine Voreinstellung.
* `stellen.py`: 0 Fehler (192 Warnungen im Bestand); `--streng` für die getaggten Module 106/106 Absätze, 0 Fehler. `zitate.py`: OK. `hinweise.py`: ein Hinweis (`befristung_schaltjahr_offen`), unbegründet.
* Rechtsprechung: VwGH Ra 2023/03/0103 vorhanden, Datum, ECLI und die zitierten Worte passen.

## Stichprobe „behoben“ (mitgelieferte Reviews): sechs von sechs im Code
1. Sprengmittel: `schritt` mit `fristgerecht`. 2. `eigentumBundNachFund` mit `ausfolgbar`. 3. Salzburg: Verlängerung an freien Tagen über `rechtzeitigMitOderOhneVerschiebung`. 4. Beginn am 29. Februar nur um den Jahrestag `offen`. 5. Tirol: Pflicht vor `mehrjaehrig` geprüft. 6. Steiermark: Eingabe `entschaedigung`.
Nicht vollständig erledigt: Fördertransparenz-Fund 11 (Befund 3).

## Nicht geprüft
* Bauen, Mutation, Gate.
* Keine eigene breite Suche nach weiteren Verordnungen oder abändernden Gesetzen; Bergbau-Sprengmittellagerungsverordnung nicht gelesen.
* Fassungen vor 2027 (§§ 21, 33 alt; Salzburg 2021; Tirol 2013 bis 2022); VStG §§ 31, 45.
* Tirol §§ 6, 7, 11; die Wortzitate in den Modulköpfen nur maschinell.
