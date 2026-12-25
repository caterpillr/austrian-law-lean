# Review vor dem PR: Abfallgesetze Oberösterreich, Steiermark, Tirol (Ausbau)

Unabhängige Zweitprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Rechtsauskunft.

## Ergebnis

Die elf Fragen stimmen im Ergebnis mit den vorab aus dem Gesetzestext gebildeten Antworten überein. Die Schwellen und Grenztage
(300/301, 2 500/2 501, 100 000/100 001 kg, doppeltes Jahreserfordernis, fünf und zehn Jahre, die Fristenden der Grenzbeispiele) wurden am
Text nachvollzogen. Die Korrekturen aus dem ersten Review sind im Code vorhanden und treffen den jeweiligen Fund. Offen ist ein Punkt der
Klasse 2 (Fristen im Frühjahr 2020); der Rest ist Prosa oder eine nicht genannte Voraussetzung.

## Klasse 1 (falsche Richtung, falsche Rundung)

Kein Fund.

## Klasse 2 (sachlicher Widerspruch, falsche sichere Antwort)

1. `StmkAWG.Anschluss.antragRechtzeitig` (und `antragEnde`): Das Frühjahr 2020 fehlt. Der Antrag nach § 8 Abs 3 leitet ein Verfahren ein;
   nach § 2 Abs 1 Z 1 COVID-19-VwBG (`NOR40222503`) wird die Zeit vom 22. März bis 30. April 2020 nicht eingerechnet. Zustellung
   10. März 2020, Antrag am 4. Mai 2020: Das Modell gibt `some .nein`, der Antrag war rechtzeitig.
2. `TirAWG.Tarif.amtswegigeFestsetzung` (und `aufforderungEnde`): Die acht Wochen nach § 17 Abs 6 laufen in einem anhängigen Verfahren; nach
   § 1 Abs 1 COVID-19-VwBG (`NOR40222502`) wurden sie bis 30. April 2020 unterbrochen und begannen neu. Aufforderung 10. März 2020,
   kein Antrag bis 11. Mai 2020: Das Modell gibt `some .ja` (von Amts wegen festsetzen), die Frist lief noch.

   Vorschlag für 1 und 2: Berührt die Frist den Zeitraum und wäre das Ergebnis sonst verspätet, bis zum verlängerten Ende `.offen`
   (Muster `Grundlagen.GrundverkehrFrist.beruehrt2020`, `covidEnde`, `covidNeubeginn`) oder für diese Fristen `none`; je ein Beispiel.

## Klasse 3 (überzogen, nicht genannte Voraussetzung)

3. `Fragen.AbfallGemeinden.frage_ooe_pappbecher`: Die Frage spricht von „ein Fest“, die Antwort sagt „Nein“. § 4a Abs 1 gilt nur für
   Veranstaltungen im Sinn des Oö. Veranstaltungssicherheitsgesetzes; `OoeAWG.Veranstaltung` führt das als Annahme (1), die Antwort nennt es
   nicht. Vorschlag: In der Frage „eine Veranstaltung im Sinn des Oö. Veranstaltungssicherheitsgesetzes“ schreiben.

## Klasse 4 (Prosa, kleinere Unschärfen)

4. `site/befunde.md`, Zeile zu den Landes-Abfallgesetzen: Der Titel kündigt an, „was sich seit den früheren Fassungen geändert hat“. Der Satz
   zur zurückgestellten Restmülltonne ist keine Änderung, sondern Rechtsprechung (LVwG Steiermark). Vorschlag: Titel „Änderungen und eine
   Klarstellung“ oder den Teilsatz getrennt führen.
5. `StmkAWG.Tatbestaende.vorbesitzerHaftet`: Der Docstring nennt als Lesart, Abs 4 regle die Haftung abschließend; „Nicht modelliert“ sagt,
   die Haftung nach anderen Vorschriften (ABGB) bleibe unberührt. Beides zugleich geht nicht. Vorschlag: „abschließend“ streichen und sagen,
   dass `false` nur „nicht nach § 12 Abs 4“ heißt.
6. `TirAWG.Sammlung.strafrahmenBesitzer`: Für Taten von 2020 bis 21. April 2023 gibt die Funktion 3 600 Euro, obwohl das Modell § 11 erst ab
   dem 22. April 2023 rechnet (Kopf, „Geltungsbeginn“). Vorschlag: zusätzlich `fassungGilt tatTag` verlangen oder die Annahme nennen.
7. `StmkAWG.Anschluss.anschlusspflichtBesteht`: § 24 Abs 1 ließ die Müllabfuhrordnungen nach dem Gesetz von 1990 bis zur Erlassung der
   Abfuhrordnung gelten. Außerhalb des Abfuhrbereichs gibt das Modell in dieser Übergangszeit ohne Abfuhrordnung `some false`. Vorschlag: unter
   „Nicht modelliert“ nennen.
8. `StmkAWG.Gebuehr.einspruch`: Für 2020 unter Annahme (1) festhalten, dass § 323c Abs 1 BAO (`NOR40221537`) nur Fristen im ordentlichen
   Rechtsmittelverfahren unterbrach und das Modell den Einspruch nicht dazu zählt (Lesart).

## Stichproben

- Neu gelesen, ohne Wirkung auf modellierte Ergebnisse: Oö § 28 (Übergang 2009), Stmk § 22a (Inkrafttreten der Novellen; § 13 Abs 4 bis 6 ab
  1. Jänner 2017, Abs 6 neu ab 1. Jänner 2024), Tirol § 22 (Inkrafttreten). Stmk § 24 siehe Fund 7.
- Rechtsprechung wiederholt: ‚AWG Stmk 2004 §8‘ bei den Landesverwaltungsgerichten, 6 Treffer, wie vermerkt.
- Fund 1 und 2 wurden mit einer kleinen Testdatei nachgerechnet.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `antragRechtzeitig`: sonst verspätete Aufgabe bis zum um 40 Tage verlängerten Ende `.offen`; Satz `antrag_2020`. |
| 2 | `amtswegigeFestsetzung`: sonstiges `.ja` bis acht Wochen nach dem 1. Mai 2020 `.offen`; Satz `festsetzung_2020`. |
| 3 | Frage nennt die Veranstaltung im Sinn des Oö. Veranstaltungssicherheitsgesetzes. |
| 4 | Titel des Befunds geändert. |
| 5 | „abschließend“ gestrichen. |
| 6 | `strafrahmenBesitzer` verlangt die gerechnete Fassung des § 11; Grenzbeispiele 21. und 22. April 2023. |
| 7 | § 24 Abs 1 unter „Nicht modelliert“. |
| 8 | Lesart zu § 323c Abs 1 BAO im Kopf. |
