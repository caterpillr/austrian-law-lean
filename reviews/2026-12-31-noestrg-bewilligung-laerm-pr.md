# Semantische Prüfung: NÖ Straßengesetz 1999, §§ 8 bis 22 (Betrieb, Bewilligung, Umgebung, Laerm, Fragen)

Geprüft gegen den RIS-Gesamttext (Fassung 1. 1. 2027), die früheren Fassungen der §§ 8, 8a, 10, 12, 13 aus dem Zwischenspeicher und die
gespeicherten Rechtssätze und Entscheidungstexte. Ohne Build, ohne RIS-Abfrage, keine Lean-Datei geändert.

## Klasse 1 (verdrehte Ungleichungen, falsche Rundung)

Keine Funde.

## Klasse 2 (Widerspruch zum Text)

1. **`Laerm.meldungBis .feststellungStufe2` rechnet mit den falschen Terminen.** § 19 Abs 3: „Die gemäß Abs. 1 und 2 festgestellten
   Ballungsräume und Hauptverkehrsstraßen sind jeweils spätestens binnen einem Monat nach den **in Abs. 1** genannten Terminen der
   Europäischen Kommission mitzuteilen.“ Auch die Feststellung nach Abs 2 hängt also an 31. 5. 2010, 2015, 2020, 2025 … Das Modell nimmt
   `termin .feststellungStufe2` (2013 + 5n); für n = 3 etwa bis 30. 6. 2028. § 20 Abs 5 und § 21 Abs 5 nennen dagegen „Abs. 1 und 2“.
   Vorschlag: für Stufe 2 die Termine des Abs 1 verwenden (welcher Termin auf die n-te Feststellung folgt, sagt der Text nicht: offen) und
   das Auseinanderfallen im Kopf nennen; allenfalls Kandidat für eine Fehlerseite.

## Klasse 3 (mehr behauptet als bewiesen)

2. **§ 13a „Schweigen ist keine Zustimmung“.** `Umgebung.noe_13a_schweigen_keine_zustimmung` und `frage_noe_baugebiet_schweigen` beweisen
   nur `behoerdeAnrufbar … false`, also dass die Behörde ab dem 43. Tag angerufen werden kann. `zustimmungErteilt = false` ist Eingabe; dass
   keine Zustimmung fingiert wird (das „Nein“ der Antwort), zeigt kein Satz. Der Wortlaut trägt die Antwort. Vorschlag: eine Funktion
   „darf gebaut werden“ mit Satz wie `Anrainer.schweigen_gibt_keine_zustimmung`, oder Name, Befund und Frage auf die Anrufbarkeit beschränken.
3. **Laerm, Befund „Aktionspläne geben kein Recht“:** „Niemand kann aus ihnen Ansprüche ableiten“ geht weiter als § 21 Abs 4
   („Durch Abs. 1 und 2 werden keine subjektiv-öffentlichen Rechte begründet.“). Vorschlag: den Wortlaut übernehmen (auch in
   „Nicht modelliert“ steht „keine subjektiven Rechte“ ohne „-öffentlichen“).

## Klasse 4 (kleinere Unschärfen)

4. § 21 Abs 1 und 2: Die Überprüfung „im Fall von bedeutsamen Entwicklungen“ fehlt im Modell und unter „Nicht modelliert“.
5. `anhoerungsfristGenug`: „mindestens 28 Tage ab der Übermittlung“ ist eine Lesart (§ 22 Abs 2: „innerhalb einer Frist von 4 Wochen“,
   ohne „mindestens“ und ohne Fristbeginn); nicht als Lesart ausgewiesen.
6. `anschlagWirkt`, `anschlagZulaessig` haben keinen Stichtag, der Anschlag gilt aber erst seit 2026; im Kopf von Bewilligung nicht gesagt.
7. `kundmachungRechtzeitig`: Der Kopf sagt, § 12 Abs 5 sei keine Frist für ein Anbringen, gerechnet wird mit `rueckwaertsBehoerde` (für
   Anbringen an Behörden). Die Zählung (gleicher Wochentag zwei Wochen davor genügt) steht nicht als Annahme im Kopf.
8. § 13 Abs 2 Z 3: Der Wortlaut lässt jeden „anderen Zugang oder keine andere Zufahrt auf der Straße“ genügen, VwGH Ra 2016/06/0055 verlangt
   eine zumutbare, annähernd entsprechende. Das Modell folgt dem VwGH; das gehört als Spannung oder Lesart in den Kopf.
9. `einloesungsAnspruch`: Der Regelfall „Land hat zugestimmt, keine behördliche Bewilligung“ ergibt `offen`, während
   `noe_beide_erteilt_kein_anspruch` den kaum möglichen Fall beider Erteilungen behandelt (die Behörde entscheidet nur ohne Zustimmung).
   Die Lesart ist ausgewiesen; „nein“ läge nach dem Zweck nahe.
10. `wieGesetztZuBehandeln` mit `zustimmung = true` und `verweigert = true` (unmögliche Eingabe) ergibt `ja`.
11. `uebermittlungZulaessig` gibt für andere Empfänger und ohne Gefahr `false`; § 8a Abs 5 sagt „dürfen“, das „nur“ folgt erst mit der
    Zweckbindung des Abs 2. Im Docstring nennen.
12. `zweiteStufe` nimmt jede Einwohnerzahl als Ballungsraum (`some 0`); die Annahme steht nur im Docstring.
13. `stellungnahmeZuBeruecksichtigen` hat die Schriftform nicht als Eingabe (nur im Docstring vorausgesetzt); `gekennzeichnet` prüft die
    vorgeschriebene Aufschrift nicht.
14. `noe_umgestaltung_gleich`: „an jedem Tag ab 2015“ steht nicht im Satz (er vergleicht nur die beiden Pflichtfunktionen).
15. Bewilligung, Rechtsprechung: LVwG-AV-1018/001-2024 ohne ECLI (ECLI:AT:LVWGNI:2024:LVwG.AV.1018.001.2024).

## Geprüft ohne Fund

§ 8 Abs 2 (und/oder), 72 Stunden, § 12 Abs 1 alt und neu samt § 27 Abs 3, zwei Wochen mit Verschiebung, mehr als vier Wohnungen, § 13 Abs 1
und 2, sechs Wochen, drei Jahre (auch 29. 2.), § 4 Z 12 und 15, erste und zweite Stufe, erste Termine 2010/2012/2013, sechs Wochen Auflegung.
Die zitierten Rechtssatz- und Entscheidungsstellen stimmen mit den gespeicherten Texten überein. Die dort nicht protokollierten Abfragen zu
„§19“ und „§22“ (Kopf von Laerm: keine Treffer) waren nicht nachprüfbar.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2.1 (§ 19 Abs 3) | `meldungBis` rechnet für beide Feststellungen mit den Terminen des Abs 1; Lesart im Kopf, Beispiel ergänzt. |
| Klasse 3.2, 3.3 | Satz, Befund auf den Weg zur Behörde beschränkt (`noe_13a_schweigen_weg_zur_behoerde`); § 21 Abs 4 im Wortlaut. |
| Klasse 4.4 bis 4.8, 4.10, 4.11, 4.14, 4.15 | Lesarten, Spannung zur Zufahrt, unmögliche Eingabe bei § 10, Docstrings und ECLI ergänzt. |
| Klasse 4.9 | Bleibt `offen`: die Lesart ist ausgewiesen. |
| Klasse 4.12, 4.13 | Bleibt: Annahmen stehen im Docstring. |
