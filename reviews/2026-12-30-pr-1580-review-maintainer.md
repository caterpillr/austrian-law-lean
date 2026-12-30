# Review PR #1580

Inoffiziell, keine Rechtsauskunft. Stand der Normtexte: RIS, 30. Dezember 2026.

**Zahl je Klasse:** K1: 0 · K2: 4 · K3: 4 · K4: 4

**Vor dem Merge beheben:** 1, 2, 3, 4 und 9. Die übrigen Befunde können folgen.

## K2

### 1. Salzburg: Angabe zur Rechtsprechung ist falsch
`AustrianLawLean/SbgUIG/Umweltinformation.lean:41`. Der Kopf sagt: LVwG ein Treffer (§ 25); zu §§ 27, 30 und 31 nichts gefunden.
`ris.py judikatur "UUIG" --gericht Lvwg` liefert 4 Treffer. LVwG Salzburg 17. 4. 2019, 405-2/166/1/8-2019 (ECLI:AT:LVWGSA:2019:405.2.166.1.8.2019) betrifft §§ 25 bis 27, § 29 Abs 1 Z 5 und § 31 Abs 1.
Das Erkenntnis gibt einer Säumnisbeschwerde wegen eines Bescheids nach § 31 Abs 1 statt (§ 8 Abs 1 VwGVG mit der kürzeren Frist).
Rechtssatz wörtlich: »Die Rechtsfolge der Nicht-Befolgung eines Präzisierungsauftrages besteht darin, dass eine Mitteilungsschranke gemäß § 29 Abs 1 Z 5 UUIG vorliegen kann.« (zu § 26 Abs 2)
**Vorschlag:** Abschnitt berichtigen, Entscheidung aufnehmen, Aussage „ohne Rechtsprechungsbeleg“ anpassen.

### 2. Kunstrückgabe: „kein Rechtssatz“ ist falsch
`AustrianLawLean/KunstRG/Rueckgabe.lean:35`. Die Normsuche `"KunstRückgabeG"` beim VwGH liefert 2 Rechtssätze:
* VwGH 20. 5. 2015, Ra 2015/10/0044: »Es handelt sich schon nach dem klaren Wortlaut des § 2 Abs. 2 KunstrückgabeG 1998 […] nicht um ein hoheitliches behördliches Handeln […] In einem solchen Verfahren kommt der Person, an die die unentgeltliche Übereignung allenfalls erfolgen könnte, keine Parteistellung und daher auch kein Recht auf Akteneinsicht zu.«
* VwGH 29. 3. 2017, Ra 2017/10/0021: Handeln der Privatwirtschaftsverwaltung.

Für Erbinnen und Erben ist das der praktisch wichtigste Punkt.
**Vorschlag:** Rechtsprechung nachtragen; in `Fragen/KunstRG.lean` bei der Rückgabefrage ergänzen: keine Parteistellung und keine Akteneinsicht.

### 3. Befund Salzburg behauptet eine Mitteilungspflicht
`site/beitraege/befunde/APneu.md:14`: „muss das Land Salzburg Umweltinformationen … mitteilen“.
§ 27 Abs 1: „Begehren auf Mitteilung von Umweltinformationen unverzüglich, längstens aber innerhalb eines Monats wie folgt zu erledigen“. Erledigen kann auch Ablehnen sein (Z 3); die Frist ist um einen Monat verlängerbar (Abs 2). Verpflichtet sind die informationspflichtigen Stellen, nicht nur das Land.
**Vorschlag:** „In Salzburg müssen auskunftspflichtige Stellen ein Begehren … erledigen; bei Umfang oder Komplexität können sie um einen Monat verlängern.“

### 4. Frage zur Nachwahl nennt ein festes Fristende
`AustrianLawLean/Fragen/Gemeindeverbaende.lean:27`: „Die Frist von sechs Wochen nach der Wahl endet am 9. August 2027.“
§ 7 Abs 2 Oö. GemVerbG nennt keinen Anfangstag. Das Modul sagt selbst, das sei nur das früheste Ende, und gibt danach `offen`, nie `nein`.
**Vorschlag:** „Ja. Bis 9. August 2027 sind Sie jedenfalls rechtzeitig. Ob die Frist auch später enden kann, ist offen.“

## K3

### 5. § 32 Musiktherapiegesetz fehlt, Grund trägt nicht
`AustrianLawLean/MusThG/Pflichten.lean:94`: `@nicht-modelliert …/p32: Verschwiegenheitspflicht und ihre Ausnahmen.` Das ist eine Überschrift, kein Grund.
Die Absätze haben eigene Rechtsfolgen: Entbindung nur durch die entscheidungsfähige behandelte Person (Abs 2), Ausnahmen (Abs 3), Anzeigepflicht (Abs 4: „Tod, eine schwere Körperverletzung oder eine Vergewaltigung“, misshandelte Kinder oder wehrlose Volljährige), Ausnahmen von der Anzeige (Abs 5 und 6). § 35 Abs 3 Z 1 straft Verstöße gegen § 32 Abs 1.
**Vorschlag:** modellieren (Folgepaket) oder den Grund ehrlich als offen nennen.

### 6. Gemeindeverbände: Quoren und Zahlen ausgelassen
* `OoeGemVerbG/Organe.lean:49`: § 5a Abs 1 Satz 2 (Anwesenheit „mindestens zwei Drittel der verbandsangehörigen Gemeinden“, „Mehrheit von drei Viertel der abgegebenen Stimmen“, dazu alle Gemeinderäte) ohne Grund ausgelassen.
* `BgldGemVerbG/Organe.lean:60`: § 9 Abs 1 (mindestens fünf Vorstandsmitglieder) mit „kein Maß der Fristen“ begründet. Das trägt nicht; für Oberösterreich ist die Vorstandsgröße modelliert.

### 7. Übersichtsseiten: fehlende Zeilen (die 7 Hinweise der Vorprüfung bleiben unbeantwortet, soweit nicht Behördenfrist)
1. Aufbewahren: Musiktherapie-Dokumentation mindestens 10 Jahre (§ 30 Abs 4 MusThG).
2. Meldepflichten: Änderungen von Name, Wohnsitz, Arbeitsort u. a. binnen einem Monat (§ 24 Abs 1 MusThG).
3. Beträge: Haftpflicht mindestens 400 000 € je Versicherungsfall (§ 34 Abs 2 MusThG).
4. Fristen: Beschwerde gegen Bescheid des Verbandsvorstands vier Wochen (§ 22 Bgld. GemVerbG).
5. Fristen: Absage des Fachgesprächs mindestens eine Woche vorher (§ 9 Abs 2 IngG 2017).

### 8. Unmögliche Eingabe
`BgldParteienfoerderung/Foerderung.lean:127`: `grenzeEingehaltenMit` nimmt Außenwerbung größer als die Gesamtsumme an und kann dann „eingehalten“ liefern (etwa gesamt 0, außen 100 000 €). PAKET.md verlangt, das abzufangen.

## K4

### 9. Fragen reden über Sätze und Modell
PAKET.md: „nichts über das Modell“.
* `Fragen/ParteienLaender.lean:18, 19, 32` und die Antwort zum Steiermark-Jahresbetrag: „Der Satz rechnet nur …“, „er ist hier nicht eingerechnet“, „dazu gibt es keinen Satz“, „Der Satz rechnet ohne Wertsicherung“.
* `Fragen/MesswesenTechnik.lean:28, 73`: „das Modell entscheidet das nicht“, „nennt das Modell nicht“.

### 10. Frage zum Bescheid (`Fragen/StatistikGeodaten1.lean:34`)
Derselbe Satz steht zweimal (§ 31 Abs 1). Der nächste Schritt fehlt: Säumnisbeschwerde (§ 8 Abs 1 VwGVG; siehe Befund 1).

### 11. Befundzeilen (`site/beitraege/befunde/APneu.md:12–16`)
* „Das Modell zeigt …“ und „Das Modell rechnet …“: ein Befund sagt nichts über das Projekt.
* Kunstrückgabe: „an die Ursprungseigentümer“ lässt die Rechtsnachfolger von Todes wegen aus (§ 1 Abs 1).
* Burgenland: „geht nur glatt auf, wo der Bruch aufgeht“ sagt nichts.

### 12. Zitiert, aber weder in „Fassung:“ noch in `stand/`
§ 2 KunstRG (NOR40111546, trägt „kein Anspruch“), § 3 Bgld. PaFöG (LBG40026743, wörtlich zitiert; `zitate.py --offline` findet das Zitat deshalb nicht, der Live-Text stimmt), §§ 11 und 17 PFöLVG (LST40035624, LST40035626), § 1 Bgld. GemVerbG (LBG12003147).

**Hinweis ohne Zählung:** `rechtzeitigErledigung` und `rechtzeitigBescheid` geben `ja` bis zur Höchstfrist, obwohl „unverzüglich“ bzw. „ohne unnötigen Aufschub“ verlangt ist. Docstring und Befunde sagen das; Befunde und Antworten sollten dabei bleiben.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `meldepflichtig`, `meldungRechtzeitigW` | MusThG § 24 Abs 1 | stimmt |
| `einwilligungSteht`, `onlineVonParagraph27aGedecktW` | §§ 27 Abs 4, 27a | stimmt (Telefon offen) |
| `mindestEinheiten`, `fortbildungGenuegtW` | §§ 28, 36 Abs 5, 37 Abs 5 | stimmt |
| `aufklaerungVollstaendig`, `rechnungspflicht`, `einsichtW`, `auskunftW` | §§ 29 bis 31 | stimmt |
| `aufbewahrungPflichtW` | § 30 Abs 4 | stimmt (Beginn als Lesart) |
| `verguetungVerboten`, `vertragGenuegt`, `versicherungErfuellt` | §§ 33, 34 | stimmt |
| `strafrahmen`, `genanntInAbs3W`, `verfolgungRechtzeitigW` | § 35 | stimmt; 4 000 / 25 000 / 2 500 €, ein Jahr |
| `entziehungsschritt` | § 17 Abs 1, 4, 8 | stimmt |
| `wiedereintragungW`, `zeugnisGenuegtW`, `vertrauensnachweisGenuegtW`, `sprachnachweisW` | §§ 17 Abs 11, 20 | stimmt |
| `erledigungsfristEnde`, `erledigungRechtzeitigW`, `meldezeit`, `neueMeldungNoetig` | §§ 15, 22, 23 | stimmt |
| `stufe`, `mindest…` | §§ 9, 10 | stimmt |
| Burgenland: `jahresbetragCent`, `anteilCent`, `rateCent`, Höchstsumme, Spenden, `valorisiertRundetCent` | §§ 2, 4, 5, 11 | Zahlen und Richtung stimmen; Befund 8 |
| Steiermark: Sockel, Steigerung, `januarBetragCent`, Rundung, `busse` | §§ 3, 12, 13, 15a, 17a | stimmt |
| `erledigungsfrist`, `verlaengerteFrist`, `rechtzeitig…`, `mitzuteilen`, `emissionAblehnbar` | UUIG §§ 27 bis 31, 52 Abs 19 | stimmt (siehe Hinweis) |
| `ziffer1` bis `ziffer3`, `rueckgabefaehig`, `befreiung`, `beschlossen` | KunstRG §§ 1, 3 Abs 7, 4 | stimmt |
| `zulassung`, `wiederholungZulaessig`, `befangenheit`, `rueckzahlung`, `verstossWertung` | IngG §§ 2, 5, 9, 12 | stimmt |
| `taxe` und Anteile | IngG-DV § 3 | stimmt |
| Oö.: `sitzungFrist`, `vertreterNeuwahlFrist`, `nachwahlFrist`, `vorstandNeuwahlFrist`, `vorstandGroesseZulaessig`, `einwohnerStichtag` | §§ 5a, 7, 8, 10 | stimmt |
| Bgld.: `neuwahlFrist`, `vorstandNeuwahlFrist`, `beschwerdeFrist`, `versammlungMindestbesetzung` | §§ 8, 9, 22 | stimmt |

## Sonstiges
* Die gestrichenen Zeilen in `MusThG/Berechtigung.lean` (§§ 17, 35) sind begründet: beide sind jetzt in `Strafen.lean` und `Eintragung.lean` erfasst.
* Stichprobe von acht behobenen Punkten (Salzburg 1 bis 4: Corona-Ende, Emissionen, Höchstfrist im Text, Samstag; Kunstrückgabe 1, 2, 4, 5): alle im Code.
* `stand/`: entfernt sind nur Dateiverweise auf `Berechtigung.lean`, die sich aus den gestrichenen Zeilen ergeben; kein Eintrag verloren.
* Gesetzesnummer 20000209 gibt es auch in Wien (andere Paragraphen, keine Schlüssel im Wiener Modul): derzeit keine Kollision.
* VwGH 2012/04/0156 (X02) und 2013/04/0054 (X01) zum IngG 2006: Text passt.

## Werkzeuge
* `stellen.py --streng` (neue Module): keine Fehler aus dem PR; 4 Fehler in `Berechtigung.lean`, ebenso auf main.
* `stellen.py` (gesamt, Branch): 1 Fehler in `EStG/Progressionsermaessigung.lean`, nicht vom PR; main hat 0. Nach dem Zusammenführen mit main erneut laufen lassen.
* `hinweise.py`: 0 Fehler, 2 Hinweise. `kernlogik.py`: kein harter Verstoß.

## Nicht geprüft
Kein Bau, keine Mutation, kein Gate. Kundgemachte Fassungen ab 2027 außerhalb von UUIG und PFöLVG nicht gesucht. Valorisierte Beträge Burgenland und Steiermark nicht nachgeschlagen. Kundmachungstag LGBl. 143/2026 nicht geprüft. Alte Fassung § 27 UUIG nicht gegengelesen. Erkenntnis 405-2/166/1/8-2019 nur in Auszügen gelesen.
