# Zweites Review: HeimarbG Nachweise, Verbote, Tarif, Gesamtvertrag (25. 12. 2026)

Gegenstand: `HeimarbG/Nachweise`, `Ausgabe`, `Tarif`, `Gesamtvertrag`, die Änderung an `Pflichten` (nur „Nicht modelliert“) und
`Fragen/HeimarbeitTarife`. Zuerst Gesetzestext, Fragen und Signaturen, dann die Modelle, zuletzt das erste Review. Die Trennung war nicht
vollständig: Die Antworten der Fragen und einzelne Definitionen waren schon beim ersten Überblick sichtbar. Nicht gebaut. Inoffiziell, keine
Rechtsauskunft.

Zusätzlich gelesen: § 8 in der Fassung bis 27. 3. 2024 (`NOR40192248`), §§ 5 und 10 Stand 2012 (`NOR40108503`, `NOR40108508`), §§ 1, 16, 28 und 57.

## Bestätigt

* Die zehn Antworten der Fragen stimmen im Ergebnis, jede beginnt mit Ja oder Nein.
* Die Korrekturen nach dem ersten Review: `empfaenger` (§ 47 Z 3), `aenderungRechtzeitig` mit `neu`, `empfangBestaetigt`, die Fristen über
  `Grundlagen.Fristende` (§§ 5 Abs 5, 8 Abs 1c, 17 Abs 2, 46, 49) samt Randtagen, die Nachwirkung beim Einzelvertrag, `jahrSeit` am Jahrestag.
* Die Sperre vor 2000 (`zaehlbar`) ist technisch begründet (`Datum.toTag`), nicht durch die Fassungsgeschichte, und so auch beschrieben. Die
  Stichtage 2009, 2017 und 2024 passen zu § 74 und den gelesenen Altfassungen (§ 5 nannte 2012 noch das Arbeitsinspektorat).
* § 8 Abs 2 lautete in `NOR40192248` wie heute; dass `abdruckZuUebergeben` kein `neu` hat, ändert kein Ergebnis. Diese Fassung kannte keinen
  Dienstzettel; `frage_dienstzettel_alt` trifft zu.
* Prüfblatt, ohne Wirkung geführt: §§ 28 und 57 zu Recht. § 16 ist eine Pflicht mit Strafe nach § 64; der Kopf von `Ausgabe` sagt das richtig.

## Klasse 1 (verdrehte Ungleichung oder Rundung)

Keine gefunden.

## Klasse 2 (sachlicher Widerspruch)

1. `Tarif.sondervereinbarungGilt` und `Gesamtvertrag.sondervereinbarungGilt`: Bei nicht geregeltem Anspruch ist das Ergebnis fest `ja`, auch
   wenn die Abrede nicht günstiger ist. § 35 Abs 2 und § 43 Abs 4 sagen „nur gültig, soweit …“, also eine notwendige Bedingung. Gegenbeispiel:
   Verzicht auf die Abfertigung (§ 27b) durch Einzelvertrag, im Tarif nicht geregelt; `sondervereinbarungGilt … true false .nein = some .ja`,
   nach § 58 ist der Verzicht unwirksam (`beschraenkungWirksam .einzelvertrag` sagt das auch). Vorschlag: im nicht geregelten Fall `.offen`,
   oder die Funktion ausdrücklich als „Tarif bzw. Gesamtvertrag steht nicht entgegen“ benennen und beschreiben, mit § 58 im Docstring.
2. Kopf von `Ausgabe`, Befund zu `umkarton_nicht_verboten`: „Ein Schokoriegel darf in Heimarbeit in den Versandkarton gepackt werden“ und „Nur
   die Verpackung, die die Ware berührt, ist verboten“. Bewiesen ist `nichtGeregelt`, und der Docstring von `Verbot` sagt, dass das nicht
   „erlaubt“ heißt (§ 17 Abs 1 Satz 2 und Abs 4). Vorschlag: „Beim Verpacken trifft das Verbot des § 17 Abs 1 Satz 1 nur die berührende Hülle;
   ob das Einlegen in den Versandkarton erlaubt ist, sagt das Modell nicht.“

## Klasse 3 (nur notwendige Bedingungen ergeben ein festes Ja)

3. `Gesamtvertrag.abschlussWirksam` und `kammerDarfAbschliessen`: Geprüft sind nur Schriftform und Kollektivvertragsfähigkeit. Gegenbeispiel:
   Die gesetzliche Vertretung schließt für Mitglieder einer Berufsvereinigung, deren Vertrag gilt; `abschlussWirksam … true true true = some true`,
   obwohl ihr nach § 43 Abs 3 die Fähigkeit fehlt. Vorschlag: die Funktion umbenennen (Form und Parteien nach § 43 Abs 1 und 2) und Abs 3 im
   Docstring nennen, oder Abs 3 als Parameter einbeziehen.
4. `Ausgabe.betriebsangehoerige` (`some true`) und `mengeZulaessig` (`ja`): Die Docstrings fragen „Darf … ausgegeben werden?“. § 15 sagt „nur
   insoweit“, § 14 Abs 2 begrenzt nur die Menge; § 17 und andere Schutzvorschriften (§ 57) bleiben. Vorschlag: Docstrings und Befund als
   „§ 15 bzw. § 14 Abs 2 steht nicht entgegen“ fassen; in `frage_zusatzheimarbeit` „nach § 15“ und „pro Woche“ ergänzen.

## Klasse 4 (Prosa, kleine Unschärfen)

5. `Nachweise.seit2017`: Der Docstring sagt „§ 5 und § 10 seit 1. 1. 2017“; die Funktionen zu § 10 rechnen ab `seit2009` (so auch der Kopf).
6. Befund in `Ausgabe` „§ 65 setzt mehr als eine Bestrafung voraus“: Zwei Fälle ohne Bestrafung wegen strengerer Strafdrohung genügen auch
   (`verbot_braucht_zwei`, drittes Beispiel). „oder zwei solche Fälle“ ergänzen.
7. Fristfunktionen (`jahreslisteRechtzeitig`, `dienstzettelFristRechtzeitig`, `neueAnzeigeRechtzeitig`, `hinterlegungRechtzeitig`,
   `kundmachungRechtzeitig`, `anzeigeRechtzeitig`): Ein Tag vor dem Auslöser gilt als rechtzeitig, etwa eine im Jahr 2000 vorgelegte Liste für
   2027. Im Kopf als Annahme nennen (die Handlung liegt nach dem Auslöser) oder `none` geben.
8. `Gesamtvertrag.inhaltsWirkung`, `frage_aussenseiter`, Befund „Außenseiter sind mitgebunden“: Wirkungsbeginn (§ 45 Abs 2) und Erlöschen
   (§§ 49, 50) sind keine Eingaben. Als Voraussetzung nennen („während der Geltung des Vertrags“).
9. `frage_dienstzettel_alt`: „neues Verhältnis … unverzüglich auszuhändigen“ ohne die Ausnahme des vollständigen schriftlichen Vertrags (§ 8 Abs 1b).
10. `Gesamtvertrag.kuendigung` liefert auch bei unwirksamer Kündigung (`nein`) ein Enddatum. Im Docstring sagen, dass es dann nicht gilt.
11. `Nachweise.aenderungRechtzeitig`: Die Schriftlichkeit (§ 8 Abs 1a) ist keine Eingabe; „Mitteilung“ im Docstring als schriftliche Mitteilung
    festlegen.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 Sondervereinbarung | Nicht geregelter Anspruch: `offen` in beiden Funktionen. |
| 2 Befund Versandkarton | Text auf das Bewiesene zurückgenommen. |
| 3 Abschluss | `abschlussFormUndParteien` und `kammerNichtGesperrt`, Reichweite im Docstring. |
| 4 Mengen und Betriebsangehörige | `mengeEingehalten`, `betriebszeitEingehalten`; Frage nennt die Woche. |
| 5 bis 7, 9 bis 11 | Docstrings, Kopf, Befund zu § 65 und Frage zum Dienstzettel ergänzt. |
| 8 Außenseiter | Antwort sagt „während seiner Geltung“. |
