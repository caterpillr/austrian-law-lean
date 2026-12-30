# Review (PR-Stand): EntschFG-Fristen und KVSG-Hausrat, 30. Dezember 2026

Geprüft gegen die Gesamttexte (20001181, 10000306) und die gespeicherten RIS-Seiten. Kein Build, keine RIS-Abfrage, keine Änderung am
Code; alle Ergebnisse sind von Hand aus dem Code abgeleitet. Pfade unter `AustrianLawLean/`.

## Eigene Antworten (vor dem Lesen der Funktionsrümpfe)

- § 8: Inkrafttreten plus 24 Monate (28. 5. 2001 → 28. 5. 2003, Mittwoch); Folgetag zu spät.
- § 29: 31. 12. 2007 (Montag) rechtzeitig, 1. 1. 2008 nicht.
- § 13a: Zustellung im März 2014 → März 2019, im Dezember 2026 verjährt. Untergrenze 31. 12. 2017 (Sonntag, Verschiebung offen) für
  Zustellungen bis 31. 12. 2012. Frühjahr 2020: höchstens 40 Tage länger, sofern § 2 1. COVID-19-JuBG überhaupt greift.
- § 38: Gebrauch bis 31. 12. 2013; Ende am letzten Tag des 24. Monats nach dem Gebrauchsmonat (März 2013 → 31. 3. 2015).
- § 5 KVSG: bis 48.000 S ein Viertel, bis 72.000 S ein Drittel, darüber nichts; je Kind 3.000 S mehr; Abs 4 erlässt nur den Bruchteil.
  51.000 S mit einem Kind und 34/100: ja; 60.000 S und 20/100: nein.
- § 13 Abs 1: 31. 12. 1960 (Samstag, damals keine Verschiebung) rechtzeitig, 1. 1. 1961 nicht.
- Inkrafttreten KVSG: im Gesamttext nicht genannt.

Die Antworten der Fragen und die Grenztage stimmen mit dem Modell überein, ausgenommen Befund 1.

## Klasse 1 (falsches Ergebnis)

1. `EntschFG/Fristen.lean`, `nochNichtVerjaehrt`: Überlappt der Lauf das Frühjahr 2020, ist jeder Tag nach dem Ende für immer `offen`.
   `nochNichtVerjaehrt ⟨2016,1,1⟩ ⟨2026,12,30⟩ = .offen`; betroffen sind alle Zustellungen von etwa März 2015 bis April 2020. Auch wenn
   die Hemmung gilt, verlängert sie um höchstens 40 Tage (`Grundlagen/HemmungFruehjahr2020.lean`, § 2 1. COVID-19-JuBG, Wortlaut dort
   geprüft). Heute steht `nein` fest. Behebung: `offen` nur bis zu `ende.plusTage 40` (samt möglicher Verschiebung), danach `nein`;
   Grenzbeispiele für beide Tage; Kopf („nicht gelesen“, „`nein` nur bei fehlender Überlappung“) und das `example` anpassen.

## Klasse 2 (irreführende Aussage oder fehlende Bedingung)

2. `EntschFG/Fristen.lean`, Kopf `## Rechtsprechung`: Behauptet eine Suche in Justiz, VwGH, LVwG und VfGH. Unter den gespeicherten Seiten
   ist keine LVwG-Abfrage und keine VfGH-Wortsuche nach dem Gesetz. „Die Norm-Suchen [§§ 8, 13a, 29, 38] ergaben keinen Treffer“:
   § 29 wurde nicht abgefragt (auch PRUEFBLATT). Behebung: nur die tatsächlichen Abfragen nennen.
3. `EntschFG/Fristen.lean`, Kopf `## Rechtsprechung` und `## Spannungen`: „Der volle Wortlaut ist nicht gelesen“ bzw. „bis der volle
   Rechtssatz gelesen ist“ ist falsch: RS0117209 liegt im Wortlaut vor (`W2-…-rechtssatz.html.txt`). Nicht gelesen ist der
   Entscheidungstext. Er spricht auch nicht von einem bestimmten verspäteten Antrag, sondern allgemein davon, dass gegenüber
   Entschädigungsansprüchen politisch Verfolgter der Verjährungseinwand wegen allenfalls weniger Wochen Verspätung unangemessen wäre,
   und zwar über den Regelungsgegenstand des Gesetzes hinaus. Behebung: Rechtssatz in »…« zitieren, „Entscheidungstext nicht gelesen“.
4. Beide Modulköpfe, `## Rechtsprechung`: „Reader“ und der interne Pfad `state/ris-web/opfer-fonds-kvsg/` stehen im öffentlichen Text.
   Das erste Review führt sie als entfernt. Behebung: beides streichen. In `KVSG/Hausrat.lean` stammen B144/65 und die
   Sammlungsnummern zudem nicht aus dieser Suche, sondern aus früher gespeicherten Rechtssätzen (inhaltlich bestätigt); „Gefunden
   wurden“ entsprechend fassen.
5. `KVSG/Hausrat.lean`, Zeile „Fassung:“: Nur § 5 hat eine Dokumentnummer. Das modellierte § 13 Abs 1 (`NOR12005717`, laut Themen-Index in
   Kraft seit 31. Dezember 1959) fehlt, ebenso in `stand/KVSG-10000306.json`; eine Änderung würde nie gemeldet. Behebung: in die
   Fassungszeile aufnehmen, Stand-Eintrag anlegen, „seit 5. Juli 1958“ nur auf § 5 beziehen und die Vorfassung von § 13 nennen.
6. `KVSG/Hausrat.lean`, `rechtzeitigAngemeldet`: § 13 Abs 2 ist nicht modelliert, die Funktion entscheidet ihn trotzdem. `none` gibt
   `nein`, obwohl ein Besatzungsschäden-Formblatt als Anmeldung gilt; `some ⟨1950,1,1⟩` gibt `ja`, obwohl vor dem Inkrafttreten nur
   Formblatt-Anträge nach dem 1. April 1954 zählen. Behebung: `angemeldetAm` im Docstring als „Eingang einer Anmeldung nach Abs 1 oder
   einer nach Abs 2 gleichgestellten (vom Aufrufer geprüft)“ festlegen, auch im Befund „Ohne rechtzeitige Anmeldung“.
7. `Fragen/OpferFondsKVSG.lean`, `frage_hausrat_kind_51000_angemeldet`: Die Antwort „Ja, Sie bekommen eine Entschädigung“ nennt weder, dass
   der Hausrat durch Krieg oder Verfolgung im Bundesgebiet verloren sein muss (§ 1), noch §§ 3 und 4 (unrichtige Angaben, Verzicht,
   Anrechnung); die Frage sagt nicht einmal, dass etwas verloren ging. Behebung: Frage „Hausrat im Krieg verloren, verlorene Gegenstände
   34 von 100 Punkten“, Antwort „Ja, dem Grunde nach nach § 5; §§ 1 bis 4 vorausgesetzt“. Ebenso der Docstring von `einzelpruefung`.
8. `KVSG/Hausrat.lean`, `anspruch`: Abs 3 überträgt nur die Voraussetzungen „hinsichtlich der Einkommenshöhe“. Bei Tod nach 1955 gibt das
   Modell ein festes `nein`, wenn z. B. der Geschädigte über Abs 4 (70 Jahre) erfüllt, die andere Person mit 50.000 S und 30/100 aber
   nicht. Die Lesart ist genannt, aber kein Satz zeigt den Unterschied (AGENTS.md, offene Lesarten). Behebung: in diesem Fall `offen`,
   oder mindestens ein `example` mit genau diesem Fall und dem Hinweis auf die Gegenlesart.
9. `EntschFG/Fristen.lean`, `nochNichtVerjaehrt`, `## Nicht modelliert`, und `frage_verjaehrung_zustellung_2014`: Das feste `nein` setzt voraus,
   dass keine Hemmung oder Unterbrechung nach §§ 1494 bis 1497 ABGB vorliegt (Anerkenntnis, Klage, fehlende Vertretung); der Kopf nennt
   nur „Hemmung durch Verfahren“. Behebung: §§ 1494 bis 1497 als Annahme nennen und in die Antwort „ohne Hemmung oder Unterbrechung“.
10. `KVSG/Hausrat.lean`, `## Nicht modelliert`, Punkt §§ 15 bis 19: „Termine, die nicht im Gesetz stehen oder 1959 bis 1963 liegen“ trifft
    nicht zu. § 16 Abs 1 setzt den 31. Dezember 1959 selbst fest (ab 70 oder bis 9.000 S), § 15 Abs 2 knüpft daran zwei Fristen zu je
    sechs Monaten mit Rechtsfolge. Behebung: als „nicht modelliert: Anrufung der Bundesentschädigungskommission, § 15 Abs 2 mit § 16“.

## Klasse 3 (kleiner)

11. Fehlende Grenzsätze: `schiedsinstanzFrist` hat keinen für 31. 12. 2007 und 1. 1. 2008 (nur 2007-01-01 `offen`);
    `rechtzeitigAngemeldet` keinen für 31. 12. 1960 und 1. 1. 1961 (PRUEFBLATT Nr. 4 behauptet den 31. 12. 1960);
    `einzelpruefung` keinen für genau 72.000 S. Behebung: je ein `example`.
12. `KVSG/Hausrat.lean`, Docstring `beispiel_kvsg_anmeldung`: verweist für den 51.000-S-Fall auf `beispiel_kinder_grenze`, dort steht er nicht.
13. `EntschFG/Fristen.lean`, `## Nicht modelliert`: § 39 (Bekanntmachung binnen zwei Monaten) sowie die Berichtstermine in § 4 Abs 6 und
    § 23 Abs 6 fehlen (Organpflichten ohne Folge für Antragsteller). Eine Zeile ergänzen.
14. `KVSG/Hausrat.lean`, Kopf (7): § 13 Abs 1 verlangt die Finanzlandesdirektion, in deren Amtsbereich die Sache war; das als Annahme nennen.

Ohne Befund: Bruchteile und Einkommensgrenzen samt Kinderzuschlag, Vorrang von § 5 Abs 2, Alter nach beiden Lesarten, `monatsEnde`,
Untergrenze 2017 samt Allsatz, Verknüpfung von § 38 Abs 1 und 2; nochmals gelesen: EntschFG §§ 2 Abs 1, 33, 44 und KVSG §§ 20, 21
(keine Frist oder Rechtsfolge für die modellierten Funktionen).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `nochNichtVerjaehrt`: `offen` nur bis 40 Tage nach dem Ende, danach `nein`; Beispiele angepasst. |
| 2 bis 4 | Rechtsprechungsabschnitte beider Module neu gefasst: nur die tatsächlich gestellten Abfragen, RS0117209 im Wortlaut, ohne interne Pfade. |
| 5 | § 13 wird nach dem Gesamttext genannt. Ein Stand-Eintrag für § 13 fehlt noch (er braucht einen Hash aus dem RIS): offen. |
| 6, 14 | Docstring und Annahme (8): Abs 2 und die örtliche Zuständigkeit prüft der Aufrufer. |
| 7, 9 | Fragen ergänzt: Verlust durch Krieg, ‚dem Grunde nach‘, Hemmung und Unterbrechung der Verjährung. |
| 8 | Am Wortlaut geprüft: Abs 3 nennt nur die Voraussetzungen ‚hinsichtlich der Einkommenshöhe‘. Funktion zu `einkommenNachAbs3` eingeengt; das `nein` folgt damit aus dem Text. |
| 10, 13 | Listen „Nicht modelliert“ berichtigt und ergänzt. |
| 11, 12 | Grenzbeispiele ergänzt, Verweis gestrichen. |
