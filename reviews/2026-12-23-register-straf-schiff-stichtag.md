# Semantische Prüfung: StRegG §§ 7 und 8 Abs 4, Funktionen mit Stichtag, 23. 12. 2026

Geprüft: `AustrianLawLean/StRegG/Mitteilungen.lean`, `AustrianLawLean/Fragen/Register.lean`, der Eintrag in `site/befunde.md`,
das Prüfblatt. Text: gespeicherte Gesamtfassung des RIS (Fassung 23. 12. 2026). Nur gelesen, nicht gebaut, kein RIS-Abruf.
Keine Rechtsauskunft.

## Blinde Antworten (vor dem Lesen des Modells)

* **a** (bedingt verurteilt, neue Verurteilung mitgeteilt, sonst nichts): Ja, das zuständige ordentliche Gericht ist zu
  benachrichtigen (§ 7).
* **b** (endgültige Nachsicht nach lit f schon mitgeteilt): Nein, sofern sie die betreffende bedingte Verurteilung betrifft.
* **c** (ausländische Verurteilung, nicht in sechs Monaten entscheidbar, nicht vom Antragsteller zu vertreten): Ja, Vermerk bis
  zur rechtskräftigen Entscheidung; nicht für Einträge nach § 2 Abs 1 Z 9.
* **d** (inländische Verurteilung): Nein. Auch eine ausländische Entscheidung, die sich auf eine inländische Verurteilung
  bezieht, ist nach dem Wortlaut nicht erfasst.
* **e** (31. 12. 2013 bzw. 26. 4. 2012): Aus dem geltenden Text nicht zu beantworten. § 7 in der Fassung BGBl. I Nr. 161/2013
  gilt seit 1. 1. 2014 (davor galt die Fassung BGBl. I Nr. 50/2012, seit 1. 9. 2012), § 8 Abs 4 in der Fassung BGBl. I
  Nr. 29/2012 seit 27. 4. 2012. Eine Übergangsregel dazu steht weder in § 14 noch in § 15.

Die Antworten stimmen mit dem Modell überein (`none` bzw. `offen` in den Fällen e).

## Befunde

### Klasse 1

Keine.

### Klasse 2

1. **`site/befunde.md`, Eintrag ‚Benachrichtigung ohne Kalender‘:** ‚… erneut verurteilt wird, ohne dass zu dieser Verurteilung
   schon eine der Entscheidungen … mitgeteilt ist‘. ‚Dieser Verurteilung‘ liest sich als die neue Verurteilung. Gemeint und im
   Modell angenommen ist die frühere, bedingte (`bereitsMitgeteilt`). Vorschlag: ‚ohne dass zur früheren bedingten Verurteilung
   schon …‘. Der Satz knüpft außerdem an ‚verurteilt wird‘ an, § 7 an die Mitteilung an die Landespolizeidirektion Wien.

### Klasse 3

2. **`benachrichtigungPflicht`, `vermerkPflicht`:** Über die Funktionen mit Stichtag gibt es nur Beispiele an den Grenztagen und
   die Fragen, keinen allgemeinen Satz (vor dem Tag `none` bzw. `offen`, ab dem Tag gleich `…NachWortlaut`). Der Kopf sagt
   richtig, dass die Sätze für den Wortlaut ohne Datum gelten. Vorschlag (freiwillig): je zwei Sätze.

### Klasse 4

3. `Entscheidung.b`: ‚Bestellung oder Aufhebung eines Bewährungshelfers‘; der Text spricht von der Aufhebung der
   Bewährungshilfe. `Entscheidung.h` lässt die bedingte Entlassung aus einer vorbeugenden Maßnahme weg.
4. Kopf, ‚§ 14 Abs 12‘: § 14 hat zwei Absätze mit der Nummer 12 (BGBl. I Nr. 161/2013 und Nr. 195/2013). Gemeint ist der erste;
   das sollte dabeistehen.
5. `reviews/2026-12-23-register-straf-schiff-pr.md`, Erledigung Nr. 6, nennt `nicht_ausschliessend_erlaubt_nicht`; der Satz heißt
   jetzt `ohne_ausschliessende_pflicht`.
6. Prüfblatt, Abschnitt ‚Grenztage‘: ‚Keine Funktion mit Datum‘ ist überholt; die Grenztage 1. 1. 2014 und 27. 4. 2012 gehören
   dorthin.

## Ohne Befund

* Alle Zitate in „…“ im Modulkopf (§ 7, § 8 Abs 4 Satz 1 und 2, § 2 Abs 1 Z 4 lit a, e, f, i, j, l) stehen im Text.
* `ausschliessend`, `benachrichtigungNachWortlaut`, `vermerkNachWortlaut` entsprechen dem Text; die Sätze halten, was Name und
  Docstring sagen; die vier Fragen nennen ihre Annahmen.
* Stichtage: `Datum.lt` gegen den 1. 1. 2014 (Tag der Mitteilung) und den 27. 4. 2012 (Tag der Frage), der Tag des
  Inkrafttretens zählt jeweils schon zur neuen Fassung. Die Anknüpfung ist als Lesart genannt. Beide Grenzen sind beidseitig
  durch Beispiele belegt.
* § 2 in der gelesenen Fassung seit 1. 11. 2025: BGBl. I Nr. 65/2025 wurde am 31. 10. 2025 kundgemacht (§ 14 Abs 17: Tag nach
  der Kundmachung).
* Das Zitat aus VwGH 2011/01/0186 stimmt mit dem gespeicherten Rechtssatz überein, die Auslassungen ändern den Sinn nicht. Die
  Angaben zum Stammrechtssatz (‚hier ohne den letzten Satz‘) und zur damals genannten Behörde stimmen.

## Prüfblatt

Nachgelesen: §§ 4 bis 6 (Mitteilungen, Berichtigung, Benachrichtigung vom Ableben), § 12 (Löschung), § 13b (Nachsicht kraft
Gesetzes). Keine ändert die Voraussetzungen von § 7 oder § 8 Abs 4. Rechtsprechung wiederholt: Der gespeicherte Rechtssatz des
VfGH zu B 145/79, B 173/79 (25. 10. 1980) betrifft § 2 Abs 1 Z 2 und Abs 3 StRegG im Hinblick auf Art 6 MRK; er nennt unter den
Normen auch § 8, sagt aber im gelesenen Leitsatz nichts zum Vermerk nach Abs 4.

## Erledigung

| Befund | Erledigung |
|---|---|
| Klasse 2: `site/befunde.md`, Bezug von ‚dieser Verurteilung‘ und Auslöser | Satz berichtigt: frühere bedingte Verurteilung, Mitteilung als Auslöser, Geltungsbeginn |
| Klasse 3: keine allgemeinen Sätze zu den Stichtagen | vier Sätze mit Beispielen in `StRegG/Mitteilungen` ergänzt |
| Klasse 4: Docstrings zu lit b und lit h | am Gesetzestext ergänzt |
| Klasse 4: zwei Absätze (12) in § 14 | im Modulkopf als erster Abs 12 bezeichnet |
| Klasse 4: alter Satzname im früheren Bericht | dort vermerkt |
| Klasse 4: Grenztage im Prüfblatt | Arbeitsunterlage nachgezogen |
