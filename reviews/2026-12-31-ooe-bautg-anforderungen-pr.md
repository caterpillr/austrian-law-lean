# Zweites Review: Oö. Bautechnikgesetz 2013, §§ 2, 31, 42–47, 49, 85 (31. Dezember 2026)

Keine Rechtsauskunft.

## Umfang und Vorgehen

Geprüft: `AustrianLawLean/OoeBauTG/{Begriffe,Barrierefreiheit,Stellplaetze,Hochwasser,Einfriedung,Strafen}.lean`,
`AustrianLawLean/Fragen/BautechnikOoe.lean` und das Prüfblatt. Quellen: die zwischengespeicherten Fassungen der Paragraphen
(`.ris-cache/`), die Gesamtfassung zum 31. Dezember 2026 (§§ 1, 3, 45, 52, 53, 86–88) und die gespeicherten Seiten im
Lesestand. Keine RIS-Abfragen, kein Bau. Nicht geprüft: Übergangsbestimmungen der Novellen, Rechtsprechung, die
Oö. Bautechnikverordnung.

Zuerst wurden die Fragen aus Gesetzestext und Signaturen selbst beantwortet, dann die Module gelesen, dann das erste Review.

## Eigene Antworten aus Schritt 1

| Frage | Eigene Antwort | Modell |
| --- | --- | --- |
| Sichtschutz 2,30 m | Nein, außer andere Regel oder Bebauungsplan | gleich |
| 90 m² Nebengebäude auf 800 m² | Nein (80 m²), außer Garagen, Bebauungsplan, § 53 Abs 3 Satz 2 | gleich |
| 35 Plätze in der Tiefgarage | Nein, zwei | gleich |
| Gartenhütte 30 m² im Hochwassergebiet | Nein, wenn sie Nebengebäude ist | gleich |
| Wohnzimmer 30 cm | Nein (50 cm); Ausnahme nach § 53 möglich | Frage gleich, Modulkopf unvollständig (Fund 3) |
| Gasthaus 26 Plätze | Ja | gleich |
| Gasthaus 25 Plätze | Z 8 greift nicht; Z 10 oder Z 13 können greifen | abweichend (Fund 1) |
| Spielplatz bei drei Wohnungen | Nein | gleich |
| 10 Betriebsstellplätze | Zählen nicht | gleich |
| CE-Kennzeichen seit September 2026 | Nicht unter 2.500 Euro, ohne § 20 VStG | gleich |
| Dachraum ohne jedes Fenster | Wortlaut lässt zwei Lesarten | abweichend (Fund 2) |

Grenzwerte und Grenztage (27./28. November 2025, 120/121 cm, 25 %, 80/81 m², 100/101 m², 30/31 Plätze, 300/301 m, 100/101 m,
500/499 cm, 7 500/7 501 kg, 35/36 m², 2014/2015, 299/300 Jahre, 200/201 cm, 31. August/1. September 2021, 22./23. April und
31. Juli/1. August 2026) stimmen überein.

## Befunde

Klasse 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch zum Text, 3 überzogene Behauptung oder übersehene
Ausnahme, 4 kleinere Unschärfe. Klasse 1: keine.

### 1. (Klasse 2) Unter der Schwelle einer Ziffer heißt das Bauwerk „nicht erfasst“

`AustrianLawLean/OoeBauTG/Barrierefreiheit.lean`, `Zweck`, `erfasstNachAbs1`, `schwellen_genau`, „Befunde“ erster Punkt.

§ 31 Abs 1 ist eine Liste, ein Bauwerk kann unter mehrere Ziffern fallen: „8. Gastgewerbebetriebe mit mehr als 25
Verabreichungsplätzen; … 10. Betriebs- und Bürogebäude; … 13. sonstige Bauwerke, die allgemein zugänglich und für mindestens
50 Besucherinnen und Besucher oder Kundinnen und Kunden ausgelegt sind.“ Der Typ `Zweck` erzwingt genau eine Art. Damit ist
`erfasstNachAbs1 (.gastgewerbe 25) = false`, und der Befund sagt: „Ein Gasthaus mit 25 Plätzen ist nicht erfasst“. Ein Gasthaus
im eigenen Gebäude kann Betriebsgebäude nach Z 10 sein; eine allgemein zugängliche Garage mit 1 000 m² und 50 Besuchern kann
unter Z 13 fallen (ob Z 13 neben Z 12 greift, sagt der Text nicht ausdrücklich).

Behebung: Die Schwellenergebnisse als „nicht nach dieser Ziffer“ benennen (Docstring und Befund: „Z 8 greift erst ab 26
Plätzen; andere Ziffern bleiben zu prüfen“), oder `erfasstNachAbs1` eine Liste der zutreffenden Arten nehmen lassen (`any`)
mit einem Beispiel Gasthaus 25 Plätze und Betriebsgebäude.

### 2. (Klasse 2) Ein Dachraum ohne Fenster ist sicher „kein Dachraum“

`AustrianLawLean/OoeBauTG/Begriffe.lean`, `istDachraum`, Beispiel `istDachraum … true 100 false = some false`.

§ 2 Z 8: „ein von Dachschrägen und den Giebelwänden umschlossener Raum über dem obersten oberirdischen Geschoß mit
a) Übermauerungen bis höchstens 1,20 m über der Rohdeckenoberkante und b) Fenstern oder Türen in Giebelwänden, Gaupen oder
Dachflächenfenstern“. Lit b kann verlangen, dass es Öffnungen gibt, oder nur begrenzen, welche Öffnungen ein Dachraum haben
darf. Für die zweite Lesart spricht Z 7: Ein Dachgeschoß liegt erst vor, wenn die Merkmale eines Dachraums „insbesondere durch
die Anordnung der Fenster oder die Höhe der Übermauerungen – überschritten werden“. Ein fensterloser Dachboden überschreitet
nichts, wäre nach dem Modell aber kein Dachraum und damit womöglich in die Geschoßzahl einzurechnen.

Behebung: Bei `oeffnungen = false` (sonst alles erfüllt) `none` und die zwei Lesarten unter „Annahmen“ nennen.

### 3. (Klasse 3) § 47: Ausnahmen nach § 53 Abs 1 Z 4 fehlen

`AustrianLawLean/OoeBauTG/Hochwasser.lean`, „Nicht modelliert“ erster Punkt.

Genannt ist nur „§ 53 Abs 3 Satz 2 (weitere Ausnahmen …)“. § 53 Abs 1 lässt aber Ausnahmen vom 2. und 3. Hauptstück schon
hinsichtlich „4. der Lage, des Niveaus und der Höhe von Räumen“ zu. § 47 steht im 3. Hauptstück, das Niveau der
Fußbodenoberkante fällt darunter. Das gilt nach Abs 3 Satz 1 für Zu- und Umbauten am Altbestand (ohne die engeren Gründe des
Satz 2) und nach Abs 2 für vorübergehende Neubauten. Die Frage `frage_ooe_wohnzimmer_hochwasser` nennt nur Abs 3 und bleibt
damit richtig.

Behebung: „§ 53 Abs 1 Z 4 mit Abs 2 und Abs 3 Satz 1 sowie Abs 3 Satz 2“ nennen. Ebenso gilt jedes `mangel` aus `lagerraum`
und `wohnraumNachAbs5` vorbehaltlich eines solchen Bescheids.

### 4. (Klasse 4) Antwort zum Sichtschutzzaun ist missverständlich

`AustrianLawLean/Fragen/BautechnikOoe.lean`, `frage_ooe_sichtschutzzaun`: „eine Einfriedung darf 2 m nicht nur für den
Sichtschutz überschreiten“. Das liest sich als „nicht ausschließlich für den Sichtschutz“. Der Text sagt: „Eine Überschreitung
der Höhe für Zwecke des Sichtschutzes ist jedoch nicht zulässig.“

Behebung: „Nein, für Zwecke des Sichtschutzes darf eine Einfriedung nicht höher als 2 m sein.“

### 5. (Klasse 4) Entfaltete Definitionen als Schlüsselsätze

`stuetzmauer_nicht_erfasst` (`Einfriedung.lean`, Modultabelle und Befund) und `umbau_nur_betroffene_teile`
(`Barrierefreiheit.lean`, Modultabelle) folgen durch Entfalten der Definition (`rfl`). Nach den Projektregeln werden solche
Sätze im Docstring ausgewiesen und nicht als Schlüsselsatz geführt. Der Befund „Stützmauern sind keine Einfriedungen“
wiederholt § 49 Abs 4.

Behebung: Aus Modultabelle und „Befunde“ nehmen (Modultabelle: `sichtschutz_nie_hoeher`, `schwellen_genau`,
`anpassbar_ab_vier`) oder als Entfaltung ausweisen.

### 6. (Klasse 4) Veralteter Docstring der Ziffern

`Strafen.lean`, `Ziffer.z`: „Ziffer 1 bis 12.“ Der Konstruktor trägt auch die Z 13 bis 16. Behebung: „Ziffern 1 bis 16 ohne
12a.“

## Vor dem Push zu prüfen (Stand im Arbeitsbaum zur Zeit des Reviews)

Gemeinsame Dateien wurden gleichzeitig bearbeitet; dies kann schon erledigt sein.

* `stand/Ooe-BauTG-2013-20000726.json`: Die neuen Einträge (§§ 2, 31, 42–44, 46, 47, 49, 85) haben keinen `hash`, § 31 hat
  kein `bekannt` (`LOO40027202`). Die Beitragsbeschreibung sagt, beides sei vorhanden. Behebung: `bekannt` eintragen,
  `ris.py stand --hash-nachtragen` aus dem Zwischenspeicher bzw. im nächsten RIS-Fenster.
* `AustrianLawLean.lean` und `site/module.md` enthalten die sechs neuen Module nicht. Behebung:
  `python3 tools/module_erzeugen.py`, dann das Gate.

## Prüfblatt: Stichprobe „keine Wirkung“

* § 45: Abs 1 verlangt Erholungsflächen ohne Maß, Abs 2 und 3 regeln die Nutzung unbebauter Flächen. Keine Antwort des Pakets
  ändert sich; § 43 Abs 8 nimmt die Erholungsfläche als Eingabe. In Ordnung.
* § 52: Vermutung des Stands der Technik mit Gegenbeweis. In Ordnung.
* § 87: Baubehörde nach der Oö. BauO 1994 und eigener Wirkungsbereich. In Ordnung.

## Ohne Befund

Heutige Antworten: Die Fassung von § 31 ab 1. März 2027 ändert keine Schwelle. Die „Nein“-Antworten zu Nebengebäuden,
barrierefreien Stellplätzen, Spielplatz und CE-Kennzeichnung tragen die im Modul bekannten Ausnahmen oder werden von ihnen
nicht berührt. § 1 Abs 3 nimmt das 6. Hauptstück von der Bindung an die Oö. BauO 1994 aus; `Strafen` setzt sie richtig nicht
voraus.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Befund, Docstring und Annahme 3: `erfasstNachAbs1` prüft eine Ziffer, `false` heißt nur nicht nach dieser |
| 2 | `istDachraum` ohne Öffnungen ist `none`, Lesart in Annahme 5 |
| 3 | § 53 Abs 1 Z 4 mit Abs 2 und 3 unter „Nicht modelliert“ in `Hochwasser` |
| 4 | Antwort zum Sichtschutzzaun neu formuliert |
| 5 | Beide Sätze als ausgewiesen gekennzeichnet, aus Modultabelle und Befunden genommen |
| 6 | Docstring: Ziffer 1 bis 16 |
| Stand | Hashes und `bekannt` für § 31 sind in `stand/` eingetragen |
