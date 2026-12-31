# Review: Halbleiterschutz-Verordnung und Produktpirateriegesetz 2020 (2026-12-29)

Reviewer: frischer Claude-Agent, kein Modellkontext

## Befunde

- **1 · `HalblSchV/Anmeldung`, `Einreichung.geheimnis`.** § 4 Abs 1 Satz 2: „Die Unterlagen können auch in einem Originalexemplar und in einem weiteren Exemplar (Zweitexemplar) mit unkenntlich gemachten Teilen eingereicht werden“. Modell: Gekennzeichnet und nicht getrennt ergibt sicher `nein`, auch bei Original plus Zweitexemplar. Vorschlag: Eingabe `zweitexemplar`, Ergebnis `ofBool (geheimnisseGetrennt || zweitexemplar)`, dazu Beispiel und Satz.
- **1 · `Antrag` / `ohneWeitePruefung`, Titel.** § 9 Abs 2 Z 1 HlSchG verlangt „einen Antrag … und eine kurze und genaue Bezeichnung derselben (Titel)“. § 2 Abs 2 HlSchV („kann … dienen“) regelt nur, womit man den Titel bilden kann. Modell: kein Feld, `ja` ohne Titel; der Tag „Titel … Kann-Regeln ohne eigene Folge“ ist falsch. Vorschlag: Pflichtfeld `titel`. Ebenso ungeprüft, aber von § 10 Abs 1 verlangt: Schriftform und gesonderte Anmeldung je Topographie (§ 9 Abs 1), Angaben zur Berechtigung nach § 5 (§ 9 Abs 2 Z 4): als Felder führen oder die Annahme im Docstring von `ohneWeitePruefung` nennen.
- **1 · `Antrag.anmelderAngaben`, Vertreter.** § 2 Abs 1 Z 1: „muß enthalten … sowie gegebenenfalls seines Vertreters“. Modell: mit Vertreter, aber ohne dessen Angaben `ja`; Kopf und Tag nennen das „Kann-Regel bzw. kein Anspruch“. Vorschlag: Felder `vertreten`, `vertreterAngegeben`; beide Begründungen streichen.
- **1 · `ProdPiratG2020/Kosten`, `lagerabgabe`.** § 5 Abs 3: „Von der Festsetzung von Kosten gemäß Abs. 1 und 2 kann Abstand genommen werden“. Modell: Abs 2 ergibt stets `.pflicht`, ohne Aufwandseingabe. Vorschlag: `aufwandUnverhaeltnismaessig : Wertung` und Ausgänge `.ermessen` / `.offen`; `@key p5/abs3` auch dort.
- **1 · `kostenersatz` / `Kosten`.** § 5 Abs 1 erfasst nur Kosten, „die dem Bund oder anderen im Auftrag des Bundes handelnden Parteien … entstehen“, „einschließlich Lagerung und Behandlung“, „gemäß Art. 17 Abs. 1, 18 Abs. 1 und 19 Abs. 2 und 3“ sowie bei Abhilfemaßnahmen. Modell: keine Eingabe dafür; z. B. eigene Kosten des Anmelders ab der Zurückhaltung ergeben `.ersatzPflicht`. Vorschlag: Felder `beimBundOderBeauftragten` und `erfassteKostenart`.
- **1 · `Fragen`, `frage_2019_nicht_in_kraft`.** § 8 Abs 1 sagt nur „tritt am 1. Juli 2020 in Kraft“; eine Übergangsregel fehlt. Die Antwort „Nein“ (Kosten heute nach PPG 2020) entscheidet, dass Kosten, die ab dem 1. 7. 2020 aus einem Vorgang von 2019 entstehen, nicht erfasst sind; der Satz beweist nur `inKraft` für einen Tag 2019. Vorschlag: Frage auf „War das Gesetz 2019 in Kraft?“ ändern oder mit „Offen“ antworten; „gilt für Vorgänge ab“ im Kopf als Lesart kennzeichnen. Die Frage vermischt zudem Sicherheit (§ 4) und Kosten (§ 5).
- **1 · `Fragen`, `frage_vernichtung_einverstanden`.** § 3 verlangt, dass „weder der Anmelder noch der Besitzer“ zugestimmt oder fristgerecht widersprochen hat, und gibt nur ein „Einverständnis“. Die Frage nennt nur das eigene Schweigen und fragt „Dürfen die Waren vernichtet werden?“; Antwort „Ja“. Der andere kann widersprochen haben, und die übrigen Voraussetzungen der Verordnung sind nicht gelesen. Vorschlag: „Gilt das als Einverständnis?“ – „Ja, wenn auch der andere (Anmelder bzw. Besitzer) nichts übermittelt hat.“
- **2 · `HalblSchV/Anmeldung`, `## Befunde`.** `herleitung_ohne_zustimmung` und `vor_fassung_offen` gibt es nicht (das erste ist ein unbenanntes `example`, der Satz heißt `halbl_vor_stichtag_offen`). Namen berichtigen.
- **2 · `ProdPiratG2020/Kosten`, `## Befunde`.** `ersatzPflicht_nur_ab_zurueckhaltung` heißt `ppg_ersatz_nur_ab_zurueckhaltung`.
- **2 · `HalblSchV/Anmeldung`, Kopf, Zitat § 2 Abs 3.** Text: „Das Datum des Tages …“; im Modul: „Das Grundlagen.Datum des Tages …“ (Ersetzungsfehler). Auch in den Docstrings („das Grundlagen.Datum“) berichtigen.
- **3 · `Fragen`, `frage_kosten_ersatz`.** Die Antwort „Ja“ lässt § 5 Abs 1 Satz 2 weg (Fall Art 18 Abs 1 ohne Antrag nach Art 5 Abs 3: kein Ersatz). Bedingung ergänzen.
- **3 · `Einreichung`, Tags § 5 Abs 2 und 3.** „umfaßt nicht auch das Recht, Kopien davon anzufertigen“ und „umfassen nicht die … Unterlagen“ sind Rechtsfolgen; die Tags nennen keinen Grund, warum sie nicht modelliert sind. Modellieren oder begründen.
- **4 · `ohneWeitePruefung`, Docstring.** § 10 Abs 1 HlSchG („Entspricht … so ist … einzutragen“) nennt eine hinreichende Bedingung; „Beide Bedingungen sind notwendig“ ist eine Lesart und so zu benennen.
- **4 · `fassungErfasst`.** `fassung2Von` (1996) wirkt nie, weil `fassung9HlSchGVon` (2005) später liegt; kein Beispiel kann die Grenze 21. 8. 1996 prüfen. Im Docstring sagen.
- **4 · `Fragen`, `frage_layout_reicht`; `Kosten`, Docstring von `structure Sicherheit`.** „Der Antrag muss trotzdem …“ liest sich als vollständig (es fehlen Titel, § 2 Abs 1 Z 2). „Rechtsarten, die § 4 nennt“ beschreibt nicht die Struktur (Eingaben zu § 4).

## Blind-Antworten

Aus dem Gesetzestext vor dem Lesen der Definitionen (einige Fragen samt Antworten im Anfang der Fragen-Datei waren dabei schon sichtbar).

- (a) Ja, Ersatzpflicht (§ 5 Abs 1), soweit Bundeskosten der genannten Art; Absehen nach Abs 3 möglich.
- (b) Nein („nur dann, wenn“).
- (c) Die Behörde kann von der Festsetzung absehen (Ermessen), auch bei Abs 2.
- (d) Ja, Einverständnis gilt, wenn Mitteilung nach Art 23 Abs 1 / 26 Abs 3 und auch der andere nichts übermittelt hat.
- (e) Nein, ein verspäteter Widerspruch hindert die Fiktion nicht.
- (f) Nein, unvollständig (§ 2 Abs 3).
- (g) Nein, unvollständig (§ 2 Abs 4).
- (h) 20. 8. 1996: alte Fassung § 2, offen; 21. 8. 1996 und 30. 6. 2005: neue § 2, alter § 9 HlSchG, offen; 1. 7. 2005: geltende Fassungen, alle Angaben nötig.
- (i) Der Inhaber der Entscheidung (§ 5 Abs 2), Absehen nach Abs 3 möglich.
- (j) 30. 6. 2020 nicht in Kraft, 1. 7. 2020 in Kraft.

## Ausgelassene Gesetze

Schutzzertifikatsgesetz 1996 (10003470): Ich stimme dem Auslassen mit der Begründung „nichts Rechenbares“ nicht zu. Die Fristen und Laufzeiten stehen zwar in EU-Verordnungen und eine Zahl nennt das Gesetz nicht, aber es hat entscheidbare Regeln: § 2 Abs 1 und 2 (Schriftform; Mangel → Aufforderung mit angemessener Frist → bei Nichtbehebung Zurückweisung), § 3 Abs 2 (Lizenzen, Vor- und Zwischenbenützerrechte gelten fort, soweit keine Vereinbarung oder Entscheidung entgegensteht), § 5 Abs 2 (Zuständigkeit für die Nichtigerklärung bei Wegfall des Grundpatents) und § 10a (Übergang nach Einreich- bzw. Fälligkeitstag). Das ist nach AGENTS.md Abschnitt 1 Regelungsgehalt (Voraussetzungen, Rechtsfolgen, Verfahren) und für ein kleines Modul geeignet.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 Zweitexemplar (§ 4 Abs 1 Satz 2 HlSchV) | behoben: Feld `zweitexemplar`, Geheimnis-Pflicht erfüllt durch Trennung oder Zweitexemplar; Beispiel ergänzt |
| 2 Titel (§ 9 Abs 2 Z 1 HlSchG) | behoben: Feld `titelAngegeben`, Wertung `titelWert` im Antrag, Schlüssel `p2/abs2` |
| 3 Vertreter („gegebenenfalls“) | nicht als Eingabe geführt; der Schlüssel steht jetzt als Vertretung im Nicht-modelliert mit Grund, nicht mehr als Kann-Regel |
| 4 Lagerabgabe und § 5 Abs 3 | behoben: `lagerabgabe` nimmt den Aufwand auf; außer Verhältnis ergibt `ermessen` |
| 5 Kosten ohne Bund-Bezug | behoben: Feld `kostenFallenAnBund`, fehlt es, `keinErsatz`; Beispiel |
| 6 „Nein“ zu 2019 | umformuliert: dieses Gesetz gilt nicht; das frühere Recht ist offen |
| 7 „Ja“ zur Vernichtung | umformuliert: Einverständnis nach § 3, keine Aussage über die Zulässigkeit |
| Falsche Namen in Befunden | korrigiert |
| „Das Grundlagen.Datum“ in Zitaten | korrigiert (Suchen-und-Ersetzen-Fehler) |
| Art-18-Ausnahme in der Frage zu Kosten | in der Antwort genannt |
| Gründe bei § 5 Abs 2 und 3 HlSchV | ergänzt |
| Blindschritt | nicht sauber: der Fragen-Teil war beim blinden Schritt sichtbar; der Bericht sagt das selbst |
| Schutzzertifikatsgesetz nicht aufgenommen (Gutachter widerspricht) | offen, im PR.md genannt; Entscheidung der Maintainer-Seite bzw. Owner |
