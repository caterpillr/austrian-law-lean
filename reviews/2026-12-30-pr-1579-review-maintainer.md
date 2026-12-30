# Review PR 1579 (GlBG Tirol, Burgenland, Kärnten; ForstG; Stiftungsgesetze OÖ und Vorarlberg)

Unabhängige Lektüre, nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 0 |
| K2 (unehrlicher Typ, Umkehrschluss, Widerspruch) | 4 |
| K3 (fehlende Prüfung) | 3 |
| K4 (Text) | 3 |

Vor dem Merge zu beheben: **K2-1, K2-2, K3-1, K3-2**. K2-3 wird empfohlen, weil es eine kleine Textänderung ist.

## K2

### K2-1 `ForstG/Faellung.lean:321–325` `litB`: offene Lesart im Code entschieden, `nein`
§ 85 Abs 1 lit b: „… unmittelbar an Kahlflächen oder an Flächen mit nicht gesicherter Verjüngung angrenzt und im Falle der Fällung die danach entstehende gesamte unbestockte Fläche oder die vorgesehene Hiebsfläche zusammen mit der nicht gesichert verjüngten Fläche ein halbes Hektar oder mehr als dieses betragen würde“.

Das Modell zählt Kahlfläche und ungesicherte Verjüngung je für sich. Bei 3 000 m² Hieb, 1 999 m² Kahlfläche und 1 999 m² ungesicherter Verjüngung sagt es „keine Bewilligung“ (Beispiel `⟨3000, 1999, 1999⟩ = some .nein`). Ob die ungesicherte Verjüngung zur „danach entstehenden gesamten unbestockten Fläche“ gehört, sagt der Text nicht eindeutig. Ein falsches „nein“ führt zu einer Fällung ohne Bewilligung. Die Lesart steht nur im Docstring, nicht unter „## Lesarten“.

Vorschlag: `litB` als Wertung; `offen`, wenn erst die Summe aller drei Flächen 5 000 m² erreicht. Lesart in den Kopf, Beispiel anpassen.

### K2-2 `Fragen/GleichbehandlungVerfahren.lean:33` `frage_kaernten_belaestigung`: „Nein“ reicht weiter als das Gesetz
Gefragt wird, ob „Sie … noch Ansprüche geltend machen“ können; Antwort „Nein“. § 34 Abs 1 und 2 K-LGlBG befristet nur „Ansprüche von Beamtinnen … nach § 27“. Ansprüche nach anderen Rechtsgrundlagen (etwa ABGB gegen den Kollegen) sind damit nicht entschieden.

Vorschlag: „Nach dem Kärntner Gleichbehandlungsgesetz nicht. … Lassen Sie prüfen, ob andere Ansprüche offen sind.“

### K2-3 `BgldGlBG/Verfahren.lean:106–113` `antragOhneHemmungBgld`: `nein` setzt voraus, dass die Frist spätestens mit der Kenntnis beginnt
§ 50 Abs 4 Satz 2: „Abweichend davon ist ein Antrag wegen Belästigung oder sexueller Belästigung nach § 10 binnen drei Jahren zulässig.“ Ein Beginn ist nicht genannt. Beginnt die Frist wie in § 32 Abs 5 mit der Beendigung der Belästigung, kann sie bei andauernder Belästigung nach Kenntnis + 3 Jahren noch laufen. Das Modell antwortet dann `nein`; eine Eingabe für die Beendigung gibt es nicht.

Vorschlag: `vorfall` ausdrücklich als Ende der Belästigung definieren und bei andauernder Belästigung `offen`, oder die dritte Lesart im Kopf nennen und als Eingabe führen.

### K2-4 (gering) `ForstG/Faellung.lean:275` `ausnahme81`, lit c mit Förderprojekt
§ 81 Abs 7: „Eine Bewilligung gemäß Abs. 1 ist nicht erforderlich für Fälle gemäß Abs. 1 lit. c, wenn …“. Bei `foerderprojekt = true`, Missverhältnis `.offen`, Maßnahmen `.nein` kommt `.nicht`. Wird das Missverhältnis bejaht, ist die Antwort aber `.nichtErforderlich`. Vorschlag: in diesem Fall `.offen`.

## K3

### K3-1 Sechs neue Module ohne jeden Stellenschlüssel
`TirGlBG/Verfahren.lean`, `BgldGlBG/Verfahren.lean`, `KtnLGlBG/Verfahren.lean`, `Grundlagen/LandesWebzugang.lean`, `OoeSFG/Fristen.lean`, `VbgSFG/Fristen.lean` haben weder `@key` noch `@nicht-modelliert` (je 0 Treffer; die vier ForstG-Module haben sie).  PAKET.md § 2: „jede Stelle (jeder Satz) bekommt `@key` … oder `@nicht-modelliert`“. `stellen.py --streng` prüft diese Dateien deshalb gar nicht.

Folge: ungeprüfte Lücken. Beispiel: Die Antwortfristen von vier Wochen nach § 11c Abs 4 Tir. GlBG und § 15 Abs 5 Bgld. GADG sind weder gerechnet noch unter „Nicht modelliert“ genannt.

Zu beachten: Tir. GlBG teilt die Gesetzesnummer 20001057 mit der NÖ JVO, das K-LGlBG die 20000387 mit dem Vbg. BestG. Dort Schlüssel mit Dokumentnummer (`20000387/p22@LKT40015895/…`), auch in den bereits vorhandenen Modulen, falls sie Schlüssel bekommen.

### K3-2 `stellen.py --streng` auf den ForstG-Modulen: 7 Fehler
Ohne Zuordnung sind: § 14 Abs 5 Satz 1; § 80 Abs 2 Satz 2, Abs 3 Satz 1, Abs 6 Satz 1; § 81 Abs 1 Satz 1; § 85 Abs 2 Satz 2, Abs 3 Satz 1 (Einleitungssätze der Aufzählungen und die Anrechnung gesicherter Verjüngungen). Mit allen ForstG-Modulen aufgerufen: „54/54 Absätze, 107/114 Sätze“.

### K3-3 Übersichtsseiten: fehlende alltagstaugliche Zeilen (Vorschläge)
1. § 86 Abs 2 ForstG: Räumung oder Schadholzaufarbeitung ab 0,5 ha spätestens eine Woche vorher melden (Meldepflichten).
2. § 14 Abs 5 lit a ForstG: Fällung neben sehr altem Nachbarwald mindestens sechs Monate vorher nachweislich anzeigen (Meldepflichten oder Fristen).
3. § 32 Abs 2 und 7 Bgld. GADG, § 23 Abs 3 und 7 Tir. GlBG: Anspruch wegen verweigerten Aufstiegs binnen 6 Monaten ab Ablauf des Tages der Kenntnis (Kärnten am Text prüfen). In `site/fristen.md` steht keine Aufstiegszeile.
4. § 23 Abs 8 Tir. GlBG, § 32 Abs 8 Bgld. GADG, § 33 Abs 3 Z 2 K-LGlBG: provisorische Beamtin, Kündigung binnen 14 Tagen bei der Dienstbehörde bekämpfen.
5. § 11 Abs 2 Vbg StiftFG: Jahresunterlagen bis 30. Juni; § 10 Abs 4 OÖ und § 9 Abs 4 Vbg: Organwechsel binnen zwei Wochen melden.

`vorpruefung.py`: 4 Hinweise „keine Übersichtsseite“. Die zu `antragRechtzeitig` (Teilung, Antrag der Behörde) ist ohne Belang.

## K4

1. `Fragen/GleichbehandlungVerfahren.lean:20, 27, 40, 47`: Frist oder nächster Schritt fehlen (Aufstieg: 6 Monate bei Gericht; Belästigung Burgenland: Antrag bei der Dienstbehörde oder Klage; Kommission: Antrag bald stellen).
2. `Fragen/Forstnachbarn.lean:23` `frage_fichte`: „lässt das Modell offen“ steht in der Antwort (PAKET: nichts über das Modell). Vorschlag: „Ob eine abweichende Grenze im Landesrecht für Fichten gilt, ist offen.“
3. `site/beitraege/befunde/StiftungenOoeVbg.md`: „Die Dauer der Umwandlung in einen Fonds“ ist falsch ausgedrückt. Gemeint ist, wie lange das Vermögen den Zweck noch erfüllen muss. Außerdem die Bedingung nennen: Die Erträge reichen nicht mehr.

## Wortvergleich (eigene Stichprobe am RIS-Text)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `aufstiegErsatzTir`, `aufstiegErsatzBgld` | Tir §§ 16, 17 Abs 2; Bgld §§ 26, 27 Abs 2 | stimmt (mindestens / bis zu drei Monate) |
| `aufstiegErsatzKtn` | K §§ 22, 23 Abs 2 | stimmt (mindestens 12 / mindestens 3) |
| `antragKommissionTir` | § 42 Abs 2, § 43 Abs 1 | stimmt (3 Jahre ab Belästigung, 6 Monate ab Kenntnis, AVG §§ 32, 33) |
| `antragKommissionBgld` | § 50 Abs 4, § 52 Abs 1 | Zahlen und Hemmung stimmen; K2-3 |
| `antragKommissionKtn` | § 56 Abs 4, § 53 Abs 2 | stimmt (1 Jahr ab Kenntnis) |
| `beamtenRechtzeitigTir/Bgld/Ktn` | § 23 Abs 6–9, 11; § 32 Abs 6–9, 11; § 33 Abs 3, §§ 34, 35 Abs 1 | stimmt |
| `fristNachZustellung` | K § 35 Abs 2 | stimmt unter den genannten Lesarten |
| `gutachtenRechtzeitigKtn`, `gemeinderatsbericht*` | K § 56 Abs 6, 7, 10; Bgld § 50 Abs 9 | stimmt |
| `schlichtungTir`, `erstesGespraech…`, `mitteilung…` | Tir §§ 42 Abs 5, 46 | stimmt |
| `auskunftRechtzeitig*`, `berichtPflicht*`, `abhilfePflicht*` | Tir §§ 11b, 11c, 56 lit c, d, 88 Abs 4; Bgld §§ 14, 15, 67 Abs 9 | stimmt |
| `ausgenommen`, `antwortEnde` | Tir § 76, Bgld § 59, K §§ 46, 48 | stimmt (Stichtage, Horte, zwei Monate / vier Wochen) |
| `verbotenNach80`, `ueberPfleglich`, `ausgenommenNach80Abs6`, `altersgrenzeJahre` | §§ 80, 95 | stimmt |
| `ausnahme81` | § 81 | stimmt bis auf K2-4 |
| `bewilligungspflichtig`, `litA`, `kahlhiebGleich`, `meldepflichtig` | §§ 85, 86 | stimmt bis auf K2-1 |
| `fiktionNach91`, `bewilligungGilt` | §§ 91, 92 | stimmt |
| `faellungUnterlassen`, `inZone`, `ausnahmeLitA/BC`, `entschaedigung`, `bescheidAusserKraft` | § 14 | stimmt |
| `anmeldung`, `wiederbewaldungRechtzeitig` | § 17a | stimmt (1 000 m², 42 Tage, ein Jahr, zehn Jahre) |
| `verboten`, `grundbuchHindertNicht`, `antragRechtzeitig` | §§ 15, 15a | stimmt |
| OÖ `rechtzeitig`, `umwandlung*` | §§ 6 Abs 4, 10 Abs 4, 14, 15 Abs 4, 17 | stimmt (Kommissär-Frist nur bei Z 1, im Docstring genannt, keine Eingabe) |
| Vbg `rechtzeitig`, `abschlussRechtzeitig`, `vermoegenGrenze`, `umwandlungPflicht`, `zweckaenderungKeinHindernis` | §§ 5, 8, 9 Abs 4, 11 Abs 2, 12 Abs 4, 13 | stimmt |

## Stichprobe aus den mitgelieferten Reviews (acht Punkte, alle im Code vorhanden)

Bgld § 67 Abs 9 für Gemeinden ab 250; `ohneAufschub` in Kärnten; Ansprüche ohne Fristbeginn (`ja`, danach `offen`); zweites Schlichtungsgespräch vor Zurückziehung; Geltungsdauer 1 bis 5 Jahre (§ 95 Abs 1 lit c); Förderprojekt in § 81 (bis auf K2-4); Frühjahr 2020 bei `abschlussRechtzeitig`; `zweckaenderungKeinHindernis`.

## Werkzeuge

- `stellen.py` (ganzes Repo): 1 Fehler in `EStG/Progressionsermaessigung.lean`, eine Datei, die der PR nicht ändert. 236 Warnungen.
- `stellen.py --streng`: siehe K3-1, K3-2.
- `hinweise.py`: 0 Fehler, 0 Hinweise. `kernlogik.py`: 0 harte Verstöße.
- `zitate.py --offline`: 4 nicht gefunden, alle in Überschriften von `site/module.md` außerhalb der Änderung.
- `test_uebersicht_beitraege.py`: OK. Doppelte Sätze: keine aus den neuen Dateien.
- `stand/`: nur Zuwachs und Umordnung; eine `notiz`-Zeile ist im Diff verschoben oder entfallen, bitte beim Integrieren ansehen.
- Kundgemachte Fassungen ab 2027: stichprobenweise §§ 17a, 85, 91 ForstG zum 1. 7. 2027 abgefragt, unverändert.

## Nicht geprüft

- Die VwGH-Rechtssätze zum Tiroler Vorgängergesetz: mit drei Suchformen nicht reproduziert (kein Beleg gegen sie, nur nicht nachvollzogen).
- Übrige zitierte Entscheidungen; bestätigt nur OGH RS0058832 und VwGH Ra 2025/10/0059.
- Beweislast und Mindestbeträge: in diesem PR nicht geändert.
- Fassungen ab 2027 der Landesgesetze und der übrigen ForstG-Paragraphen; alte Fassungen; Lean-Bau und Beweise.
