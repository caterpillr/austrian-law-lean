# Review: Wiener Energieeffizienzgesetz 2026 (Gesetzesnummer 20000752), §§ 4 bis 7, 10, 19, 20, 24

Datum: 2. Jänner 2027. Geprüft: `AustrianLawLean/WrEEffG/Oeffentliche.lean`, `AustrianLawLean/Fragen/WrEnergieeffizienz.lean`.
Vorgehen: zuerst nur der Gesetzestext (RIS, Gesamtfassung), die Fragesätze und die Signaturen, dann der Vergleich mit dem Modell.
Ohne Lean-Build. Keine Rechtsauskunft.

## Ergebnis

Die Schwellen und Stichtage der einzelnen Rechnungen stimmen mit dem Wortlaut überein: mehr als 100 bzw. 175 Millionen Euro, 1,9 %,
3 %, mehr als 250 m², mehr als 750 m², drei bzw. zwei Jahre Übertrag, 11. Oktober 2027, 31. Dezember 2030, bis 10.000 Euro,
Inkrafttreten am 17. Juli 2026 (LGBl. Nr. 28/2026 vom 16. Juli 2026). Die Antworten auf die vier Fragen gehen gleich aus wie die
unabhängig gefundenen. Ein Fund der Klasse 1, drei der Klasse 2.

## Klasse 1: falsches Ergebnis

### F1. `pflicht .regulaer = .ja` behauptet eine Renovierungspflicht je Gebäude

§ 6 Abs 1 verlangt keine Renovierung eines bestimmten Gebäudes, sondern jährlich mindestens 3 % der Gesamtfläche; welche Gebäude
gewählt werden, steht nach Abs 3 offen („kann insbesondere die Kosteneffizienz ... berücksichtigt werden“). Das Modell gibt für jedes
Gebäude außerhalb des Abs 5 „ja, Pflicht“, nach der Beschreibung von `Kategorie.regulaer` also auch für ein Gebäude, das schon am
1. Jänner 2024 Niedrigstenergiegebäude war, für eines mit 100 m² und für eines nach Abs 4 (sozialer Wohnzweck). Im letzten Fall
widerspricht es `sozialAusnahme true .ja .ja = .ja` (ausgenommen).

Vorschlag: `pflicht` und die zwei Beispiele streichen (`anrechenbar` genügt) oder durch eine Funktion ersetzen, die nur sagt, ob die
Anwendbarkeit nach Abs 5 eingeschränkt ist, ohne eine Pflicht je Gebäude zu behaupten.

## Klasse 2: Prosa oder Zuordnung sagt mehr als das Modell

### F2. § 20 Abs 1 Satz 2 fehlt, ist aber als modelliert markiert

`indikativDatenZulaessig` trägt `@key ...p20.../abs1`, also beide Sätze. Satz 2 enthält eine Pflicht: Bis zum 11. Oktober 2027 sind
Ausgangswert und geschätzter Endenergieverbrauch aller öffentlichen Einrichtungen an den tatsächlichen Verbrauch anzupassen. Sie kommt
weder im Modell noch unter „Nicht modelliert“ noch in der Antwort zu `frage_geschaetzte_daten` vor; wer nur die Antwort liest, hält die
Schätzung für endgültig ausreichend.

Vorschlag: `@key` auf `abs1/satz1`, Satz 2 eigens zuordnen (modelliert oder mit Grund), in der Antwort ergänzen: „Bis zum selben Tag sind
die Werte an den tatsächlichen Verbrauch anzupassen.“

### F3. `renovierungsquoteErfuellt`: die Beschreibung der Eingabe schließt anrechenbare Flächen aus

Laut Docstring ist `renoviertM2` die zu Niedrigstenergie- oder Nullemissionsgebäuden umgebaute Fläche. Nach dem Gesetz zählt mehr:
Renovierungen an Gebäuden nach § 6 Abs 5 Z 1 und 2 (nur „soweit ... möglich“ zu renovieren, trotzdem anrechenbar), Übererfüllungen nach
Abs 6 und § 20 Abs 2, und neue Ersatzgebäude nach Abs 7 („sind ... anzurechnen“, unter den dort genannten Voraussetzungen). Beispiel:
Ausgangswert 1 000 m², 20 m² auf Niedrigstenergie umgebaut, 10 m² an einem geschützten Gebäude renoviert: nach dem Gesetz erfüllt,
nach der Eingabebeschreibung (20) nicht. `anrechenbar` und `uebertragGilt` sind mit der Quote nicht verbunden. Auch dass die Quote beim
alternativen Ansatz (§ 7 Abs 1, „Anstelle der Renovierungspflicht“) nicht gilt, steht dort nicht.

Vorschlag: Docstring: „`renoviertM2` ist die anzurechnende Fläche einschließlich Abs 5 Schlussteil, Abs 6, § 20 Abs 2 und Abs 7; nicht
im Modell gerechnet. Gilt nicht, wenn der alternative Ansatz (§ 7) gewählt ist.“

### F4. `bewertungspflicht`: „das ist Eingabe“ trifft nicht zu; falsche Fundstellenform

* Der Docstring sagt, ob die Entscheidung in einem relevanten Sektor liegt, sei Eingabe. Die Funktion hat dafür keinen Parameter; sie
  liefert `true` auch für eine Entscheidung in einem Sektor nach § 4 Abs 1 Z 2 ohne Auswirkung auf den Energieverbrauch. Vorschlag:
  Parameter `relevanterSektor : Bool` ergänzen oder schreiben „vorausgesetzt, nicht geprüft“.
* Modulkopf, „Nicht modelliert“: „LGBl. 20000703“. 20000703 ist die RIS-Gesetzesnummer, keine LGBl.-Nummer. Vorschlag:
  „Gesetzesnummer 20000703“.

## Klasse 3

* **Geltungsbeginn nicht durchgezogen.** `gilt ⟨2025, 1, 1⟩ = .nein`, aber `indikativDatenZulaessig ⟨2025, 1, 1⟩ = true`,
  `alternativWahlbar ⟨2025, 1, 1⟩ = true` und `uebertragGilt 2024 2027 = true` (Übererfüllung einer Pflicht, die es 2024 nach diesem
  Gesetz nicht gab). Vorschlag: im Docstring als Voraussetzung nennen („Stichtag ab 17. Juli 2026“) oder mitprüfen.

## Klasse 4

* Befunde: „aus 2027 an nur zwei Jahre“ soll „ab 2027“ heißen.
* `frage_einsparung_2027_offen`: „Nach der strengeren Lesart“: es gibt weitere (Zählbeginn erst später, jährlich 1,9 % vom Vorjahr).
  Besser „Nach einer strengeren Lesart“. Die Antwort „offen“ bleibt.
* `frage_amtsgebaeude_800`: § 10 Abs 1 Satz 1 gilt nur für Gebäude im Eigentum öffentlicher Einrichtungen; die Antwort nennt diese
  Bedingung nicht. Satz 2 meint auch „sonstige leistungsbasierte Energiedienstleistungen“.
* `alternativWahlbar` prüft nur den Zeitraum, nicht die Zulässigkeit nach § 7 Abs 2 (im Kopf ausgewiesen).

## Prüfung der Einstufungen „ohne Wirkung“

* § 3: nicht ohne Wirkung. Z 22 („öffentliche Einrichtung“, ohne Stellen gewerblicher oder kommerzieller Art) entscheidet, wer von §§ 4
  bis 7, 10 und 19 erfasst ist. Das Modell setzt die Eigenschaft voraus (`Traeger`, Eingaben); das sollte unter „Nicht modelliert“ so
  stehen.
* § 9: für die gerechneten Funktionen zutreffend (Verweis auf das EEffG; betrifft die Anrechnung von Maßnahmen beim alternativen Ansatz,
  der nur nach dem Zeitraum gerechnet wird).
* § 24 Abs 2: zutreffend; die spätere Fassung des § 20 ab 1. Jänner 2031 lautet „entfällt“, der letzte Übertrag aus 2026 endet 2029.

## Übrige Prüfungen

Keine Rechtsprechung und keine Materialien zitiert, daher kein ungelesenes Zitat. Zu „Energieeffizienz“ nennt die Kundmachungsliste für
Wien seit 2. November 2026 keinen Eintrag. Die Übergangsfrist 11. Oktober 2027 und die Zielwerte passen zur Richtlinie (EU) 2023/1791,
soweit das Gesetz sie wiedergibt; der Richtlinientext selbst und das EEffG wurden für dieses Review nicht abgerufen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, `pflicht` | Funktion und Beispiele entfernt. |
| 2, § 20 Abs 1 Satz 2 | `@key` auf Satz 1 verengt, Satz 2 als nicht modelliert geführt und in der Antwort genannt. |
| 3, `renovierungsquoteErfuellt` | Docstring: Eingabe ist die insgesamt anrechenbare Fläche; Vorrang des § 7 genannt. |
| 4, `bewertungspflicht`, Gesetzesnummer | Voraussetzung als Annahme benannt; Nummer richtig bezeichnet. |
| Klasse 3 und 4 | Geltung als Voraussetzung in den Docstrings, § 3 unter „Nicht modelliert“, Texte berichtigt. |
