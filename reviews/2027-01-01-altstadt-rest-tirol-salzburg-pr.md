# Review vor dem PR: Tirol (20000171) und Salzburg (20001002), 1. Jänner 2027

Geprüft: `TirolStrassenNum/Bezeichnung.lean`, `TirolStrassenNum/Nummerierung.lean`, `SalzburgHebeanlagen/Hebeanlagen.lean`,
`Fragen/AltstadtRest.lean`. Zuerst wurden die Gesetzestexte gelesen und die Fragen und Grenzfälle ohne Blick auf die Definitionen
beantwortet, dann das Modell verglichen. Frühere Fassungen aus dem Zwischenspeicher. Kein Build. Keine Rechtsauskunft.

## Befunde

### Klasse 2: sachlicher Widerspruch oder fehlende Voraussetzung

1. **§ 5 Abs 3 Salzburg, nur eines der Ereignisse** (`Hebeanlagen.lean`, `inbetriebnahmeVerboten`; Frage zur Inbetriebnahme). „vor
   Ausstellung des Prüfzeugnisses und Aufnahme einer Abschrift davon in das Hebeanlagenbuch“ ist unzulässig. Die Abschrift kann nur nach
   der Ausstellung aufgenommen werden. Ist das Zeugnis ausgestellt, die Abschrift aber nicht aufgenommen, liegt die Inbetriebnahme noch
   vor der Aufnahme. Bei der Gegenlesart hätte der zweite Teil des Satzes keine Wirkung. Die Lage ist damit nicht offen (der Befund Nr. 2
   des früheren Reviews ist richtig). `inbetriebnahmeVerboten true false` sollte `.ja` sein. Vorschlag: `if zeugnis && abschrift then .nein
   else .ja`; Beispiel, Doc, Kopf und die Antwort der Frage anpassen. Der Klammersatz der Frage („‚Nein‘ bei keinem der beiden
   Ereignisse“) ist außerdem unverständlich und gehört gestrichen.
2. **Verschiebung der Frist nach § 4 Abs 8 Tirol** (`Nummerierung.lean`, `mitteilungRechtzeitigWerktag`, Kopf; Frage zur Mitteilung). Das
   Landesgesetz schweigt, aber Art 5 EuFrÜb greift ein: Art 1 Abs 1 erfasst durch Gesetz festgesetzte Fristen des Verwaltungsrechts, hier
   eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist. Die österreichische Erklärung nimmt nur Wahlen, Volksabstimmungen und
   Volksbegehren aus (Wortlaut und Rechtsprechung zur unmittelbaren Anwendung im Kopf von `Grundlagen/Fristende.lean`). Gegenbeispiel:
   Kenntlichmachung 15. April 2027, Mitteilung 18. Mai 2027: rechtzeitig, das Modell sagt `.offen`. Die AVG-Lesart nimmt außerdem den
   24. Dezember als frei, Art 5 nicht. Vorschlag: Rahmen `Regel.art5` (`Regel.art5.ende (argKalender .offen) …`, Karfreitag wie dort), dann ist
   16. bis 18. Mai `.ja`, 19. Mai `.nein`; die Fragenantwort „dann ist es offen“ ändern. Will der Autor die Anwendung auf Landesrecht
   offen lassen, muss EuFrÜb wenigstens als die maßgebliche Lesart genannt werden.
3. **§ 9 Abs 1 lit c ohne Verordnung** (`Nummerierung.lean`, `strafbar`). Die Pflicht des § 4 Abs 8 betrifft „die Kenntlichmachung der
   Bezeichnung“, die es nur aufgrund einer Verordnung nach § 4 Abs 7 gibt. `strafbar false .ja ⟨2023, 6, 1⟩ .mitteilungNicht = .ja`:
   strafbar ohne jede Verordnung. Der Parameter `verordnung` wird bei lit c nicht gelesen, obwohl der Kopf ihn als Eingabe dafür nennt.
   Vorschlag: `else if !verordnung then .nein else versaeumt`, mit Beispiel.
4. **§ 8 Abs 3 Z 4, zweiter Fall** (`Hebeanlagen.lean`, `sperreAnzuordnen`). Ist die Prüfung durchgeführt, sind aber die erforderlichen
   Maßnahmen nicht gesetzt, ordnet das Gesetz die Sperre an. Das Modell liefert `sperreAnzuordnen false false false false = false`, und das
   Beispiel nennt das „keine Sperre nach § 8 Abs 3“. Der Hinweis unter `## Nicht modelliert` macht das sichere „Nein“ nicht richtig.
   Vorschlag: fünfter Parameter `massnahmenFehlen` (oder Parameter `paragraf10NichtErfuellt` für beide Fälle), mit Beispiel.
   Die Vorbedingung aus Satz 1 ist dagegen zu Recht nicht Teil der Funktion: Satz 2 ist ein eigener Satz, und Z 1 und Z 2 sind keine Mängel.
5. **Hebeeinrichtung „für Personen“ ohne Personenbeförderung** (`Hebeanlagen.lean`, `istAufzug`, `istHebeeinrichtung`). § 2 Z 3 verlangt eine
   Hebeeinrichtung für Personen. Weil lit a bis c nicht unterschieden werden, ist ein nicht betretbarer Kleingüteraufzug mit 0,1 m/s nach
   `istHebeeinrichtung (istAufzug true true 900) 100` eine Hebeeinrichtung für Personen. Vorschlag: Eingabe `personenbefoerderung` in
   `istHebeeinrichtung`, Beispiel mit `false`.

### Klasse 3: Antwort geht weiter als Gesetz und Modell

6. **Straßenschild abgeschraubt** (`Fragen/AltstadtRest.lean`, Antwort „Ja“; `Tat.straßentafelOderNummernschild`). § 9 Abs 1 lit a verlangt
   beim Entfernen „unbefugt“, die Frage nennt das nicht. Gegenbeispiel: Nach § 3 Abs 2 tritt bei Bauarbeiten der Hauseigentümer an die
   Stelle des Straßenverwalters; entfernt die Gemeinde die Tafel nach vierwöchiger Anzeige nicht, ist er zur Entfernung berechtigt (ebenso
   § 6 Abs 3 beim Nummernschild). Vorschlag: Antwort „Ja, wenn Sie dazu nicht befugt waren“, mit diesen zwei Befugnissen; `unbefugt` im Doc
   der Tat als Voraussetzung der Eingabe nennen.
7. **Mitteilungspflicht ohne Bedingung** (`Fragen/AltstadtRest.lean`, zweite Frage). „Ja“ gilt nur, wenn die Gemeinde für das Gebäude (mehr
   als eine Wohnung oder Nutzungseinheit) eine Verordnung nach § 4 Abs 7 erlassen hat. Der Satz „Wer den Beginn setzt, sagt das Gesetz nicht
   ausdrücklich“ trifft nicht zu: Nach § 4 Abs 7 ist die Kenntlichmachung „vom Eigentümer vorzunehmen“; „der Gemeinde“ in Abs 8 ist der
   Empfänger. Vorschlag: „Ja, wenn die Gemeinde die Bezeichnung durch Verordnung vorgeschrieben hat: binnen einem Monat, nachdem Sie die
   Bezeichnung angebracht haben.“ Diesen Satz ebenso im Doc zu `kenntlich` und im Kopf verwenden.
8. **§ 13 Abs 1 Z 1 ohne Betreiber** (`Hebeanlagen.lean`, `ohnePruefzeugnisStrafbar`). Der Tatbestand trifft nur, wer „als Betreiber einer
   Hebeanlage“ handelt. `ohnePruefzeugnisStrafbar true true true = true` gilt damit auch für jeden anderen. Vorschlag: Parameter `betreiber`,
   Beispiel mit `false`.

### Klasse 4: Kopf, Prosa, Tests

9. `Nummerierung.lean`, Kopf: Die Fassung 2021 bis 2023 von § 4 (`LTI40046980`) liegt im Zwischenspeicher. Abs 7 und 8 erfassten damals nur
   **Wohnungen**, Abs 8 hatte keinen Satz 2 (planliche Darstellung); „sonstige Nutzungseinheiten“ und die zweite Alternative von § 9 lit c
   gelten erst seit 17. November 2023. „Nicht im Wortlaut geprüft“ ersetzen und diese Grenze nennen. § 5 Abs 5 war 2021 bis 2023
   (`LTI40046981`) ein Pflichtbeitrag („hat … zu leisten“), heute „kann“; die Obergrenze ist gleich, ein Beitrag setzt aber eine Verordnung
   voraus (beim Doc von `beitragHoechstens` nennen).
10. `Nummerierung.lean`, `## Geltungsbeginn`: „Fassungen 2020 und 2024“. Eine Fassung 2024 gibt es nicht; gemeint ist 2023.
11. `Nummerierung.lean`, `## Nicht modelliert`: Es fehlen § 4 Abs 1 Satz 3 (jeder Gebäudeteil mit eigenem Eingang erhält eine Nummer) und
    bei lit b, dass der in der Verordnung bestimmte Zeitpunkt verstrichen sein muss („trotz seiner Verpflichtung“).
12. `Bezeichnung.lean`, `## Nicht modelliert`: § 6 und § 7 als „Pflichten ohne Frist und ohne Rechtsfolge“. § 6 Abs 1 und 2 erklären § 5 Abs 4
    und 5 (Duldung, Beitrag, Bescheid) für sinngemäß anwendbar, Abs 3 gibt ein Recht; „ohne Rechtsfolge“ streichen.
13. `seitenNummer_ungerade` und `seitenNummer_gerade` entfalten nur die Definition und sind nicht als solche ausgewiesen (Doc ergänzen).

## Offene Punkte des Autors

* Verschiebung § 4 Abs 8: durch Art 5 EuFrÜb beantwortbar (Befund 2).
* § 5 Abs 3, gemischter Fall: nicht offen (Befund 1).
* § 8 Abs 3, Vorbedingung: Das Weglassen ist richtig (Befund 4, letzter Satz).
* § 4 Fassung 2021 bis 2023: gelesen (Befund 9).

## Prüfblatt

* Drei Zeilen ohne Wirkung nachgelesen. Tirol § 7: bestätigt (nur Verständigung von Behörden). Salzburg § 9: für die Rechnung bestätigt;
  die Aufnahme der Abschrift ins Buch steht in § 5 und ist dort erfasst. Tirol § 2 („keine Wirkung“): zu knapp; Abs 3 begründet eine
  Duldungspflicht ohne Entschädigung und die Entscheidung des Bürgermeisters. Richtig ist „nicht modelliert“.
* Abschnitt „Allgemeine Gesetze“: EuFrÜb fehlt.
* Rechtsprechung wiederholt: „Hebeanlagengesetz“ (Lvwg) und „Hebeanlage“ (Lvwg, Entscheidungstexte): je 0 Treffer, bestätigt.

## Ohne Befund

Aussagen der übrigen Sätze und ihre Voraussetzungen; 28 Tage nach § 3 Abs 2; Nummernreihen; Stichtage 1. Mai 2017 und 31. Dezember 2021;
15° strikt und 0,15 m/s einschließlich; Ausnahmen Z 1 bis 11; Strafrahmen 720 Euro und 25 000 Euro.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1 | behoben: `inbetriebnahmeVerboten` verbietet bis Zeugnis und Abschrift vorliegen; Kopf und Frage angepasst |
| 2 | behoben: `mitteilungRechtzeitig` verschiebt nach Art 5 EuFrÜb und § 33 Abs 2 AVG, `offen` nur wo beide auseinandergehen |
| 3 | behoben: lit c verlangt die Verordnung |
| 4 | behoben: `massnahmenFehlen` in `sperreAnzuordnen` |
| 5 | behoben: `personenbefoerderung` in `istHebeeinrichtung` |
| 6, 7 | behoben: Fragen, Docstrings und Kopf neu gefasst |
| 8 | behoben: `betreiber` in `ohnePruefzeugnisStrafbar` |
| 9 bis 13 | behoben: Kopf, Nicht modelliert und Docstrings ergänzt |
| Prüfblatt | Tirol § 2 und EuFrÜb nachgetragen |
