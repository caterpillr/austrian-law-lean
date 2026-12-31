# Review vor dem PR: Berufsjägerprüfung (K-BJPG Kärnten, Berufsjägergesetz Salzburg)

Geprüft: `AustrianLawLean/KrntBJPG/Zulassung.lean` (K), `AustrianLawLean/SlbgBJG/Zulassung.lean` (S), `AustrianLawLean/Fragen/Berufsjaeger.lean` (F)
gegen die RIS-Texte (Kärnten 10000049, Salzburg 10000774, Fassung 31. 12. 2026). Nichts wurde mit Lean ausgeführt; alle Werte sind von Hand
gerechnet. `tools/zitate.py` meldet für K und S „OK“. Die erwarteten Ergebnisse wurden vor dem Lesen der Funktionsrümpfe aus dem Text bestimmt;
die Antworten in F stehen im selben Kommentar wie die Fragen und waren dabei sichtbar.

## Klasse 1: falsches Ergebnis für eine Person

### 1. S `Bewerber`, `zeitErfuellt`, `tatsachenErfuellt`: die Dauer der Verwendung wird nicht geprüft
§ 2 Abs 1 lit h verlangt „eine dreijährige Verwendung in einem von der Salzburger Jägerschaft anerkannten Jagdbetrieb“. Das Modell kennt nur
`verwendungsbeginn` und zählt ab dann Kalenderzeit, gleich ob die Verwendung noch andauert.

Gegenbeispiel: Verwendung ab 1. 6. 2024, Dienstverhältnis endet am 1. 7. 2024, Kurs 3 Monate, `vorzeitig := true`, Zulassungstag 1. 12. 2026,
alles Übrige erfüllt. Modell: `zugelassen`, `ablehnungZulaessig = .nein`. Tatsächlich liegt ein Monat Verwendung vor. Ebenso ohne `vorzeitig`
ab 1. 3. 2027. K hat dafür `praxisMonate`.

Vorschlag: Pflichtfeld `verwendungsMonate : Nat` (tatsächlich zurückgelegte Monate, auch aus mehreren anerkannten Betrieben). In `zeitErfuellt`
zusätzlich `36 - anrechnung b ≤ b.verwendungsMonate` verlangen, beim früheren Antritt `36 - anrechnung b - 6`. Dazu ein Beispiel mit
abgebrochener Verwendung.

### 2. S `zeitErfuellt`, `Bewerber.zulassungstag`: lit h wird am Tag der Zulassungsentscheidung geprüft
lit h: „kann die Berufsjägerprüfung frühestens sechs Monate vor dem Ende der Ausbildungszeit abgelegt werden“. § 3 Abs 4: Die Entscheidung ist
„zeitgerecht vor dem Prüfungstermin zuzustellen“. Die Annahme „Der Zulassungstag ist zugleich der Prüfungstag“ widerspricht dem.

Gegenbeispiel: Verwendung ab 1. 6. 2025, Kurs 3, Forst 24, Zustimmung; Ende 1. 3. 2027, früher Antritt ab 1. 9. 2026. Entscheidung am
20. 8. 2026 für die Prüfung am 10. 9. 2026: Modell `nichtZugelassen`, `ablehnungZulaessig = .ja`. Die Zulassung darf hier nicht verweigert
werden. (Im Review `2026-12-31-jagd-berufsjaeger-zulassung.md`, Befund 3, als offen belassen.)

Vorschlag: Pflichtfeld `pruefungstag : Datum`; `zeitErfuellt` vergleicht mit diesem Tag. Frage und Beispiele umstellen, Annahme im Kopf streichen.

## Klasse 2: falsche Aussage

### 3. F `frage_salzburg_frueher_antritt` (und S, die drei Beispiele zu `zeitErfuellt` ab 1. Juni 2024)
Die Antwort sagt „Ja, wenn die übrigen Voraussetzungen erfüllt sind“, „Am 30. November 2026 wäre es noch nicht zulässig“ und ohne Zustimmung
gelte „die volle Dreijahresfrist“. Gerechnet ist mit `kursMonate := 0`. Zu den übrigen Voraussetzungen gehört aber der mindestens dreimonatige
Kurs (lit f), den das Gesetz anrechnet; `tatsachenErfuellt` ist für die gerechnete Person immer `false`. Mit Kurs 3 endet die Ausbildungszeit
spätestens am 1. 3. 2027: Am 30. 11. 2026 darf sie mit Zustimmung antreten. Der Zusatz „Die Rechnung kommt ohne Kurs- und Forstzeit aus“
heilt das nicht.

Vorschlag: Verwendung ab 1. September 2025, `kursMonate := 3`, `forstMonate := 24` (Ende 1. 6. 2027): 1. 12. 2026 mit Zustimmung `true`,
30. 11. 2026 `false`, 1. 12. 2026 ohne Zustimmung `false`. Frage und Antwort nennen Kurs und Forstfachschule; statt „volle Dreijahresfrist“:
„das Ende der um die Anrechnungen verkürzten Ausbildungszeit“.

### 4. S Kopf („Stichtag der Ausbildung“, „Geltungsbeginn“, „Befunde“ erster Punkt)
Zweimal steht, für früher begonnene Ausbildungen sei das Ergebnis `offen`. `neuesRecht` wendet bei Zulassung ab 1. 9. 2022 das neue Recht an
(richtig, § 9 Abs 11). Umgekehrt ist der Befund „Fehlt eine Voraussetzung … feststehend, ist die Zulassung `nichtZugelassen`“ bei altem Beginn
und Zulassung vor dem 1. 9. 2022 falsch. Die Erledigungstabelle des früheren Reviews (Befund 8) nennt einen Stichtag 2022 im Befund; er fehlt.

Vorschlag: an beiden Stellen „früher begonnene Ausbildungen: `offen` nur bei Zulassung bis 31. August 2022“; im Befund „im neuen Recht
(`neuesRecht`)“ ergänzen.

## Klasse 3: fehlende Regel

### 5. K Kopf „Nicht modelliert“, § 6
„Gebühr ist Verordnung, nicht Gesetz“ trifft nur auf die Höhe zu. § 6 Abs 2 ordnet selbst an: Bei ungünstigen wirtschaftlichen Verhältnissen
„ist die Prüfungsgebühr ganz oder teilweise nachzusehen“, und bei Zurücktreten während der Prüfung oder Nichtbestehen wird sie nicht
rückerstattet. § 6 Abs 3 nennt den Landesjägermeister als Entscheidenden. Vorschlag: modellieren oder unter „Nicht modelliert“ so benennen.

## Klasse 4: kleinere Unschärfen

* S `neuesRecht`, Docstring: Die Regel steht in § 9 Abs 11 Satz 4 („Vor dem 1. September 2017 begonnene …“), nicht Satz 3.
* S „Nicht modelliert“ nennt § 2 Abs 3 (Betriebe außerhalb des Landes) eine Verwaltungsentscheidung; der Docstring von
  `jagdbetriebAnerkannt` sagt richtig, dass der Text gleichhält.
* F `frage_salzburg_wiederholung`: Die Antwort auf „Wann … und wie oft?“ beginnt weiter mit „Nein,“; dass der Monatstag selbst `offen` ist,
  fehlt in der Antwort, obwohl der Satz es beweist.
* K `beispielNachsicht`: 24 Jagdkartenmonate bei 20 Praxismonaten ist eine unmögliche Eingabe; `jagdkartenMonate := 20` setzen.
* S „Befunde“, zweiter Punkt: Der genannte Satz `anrechnung_forst_hoechstens_zwoelf` begrenzt die Anrechnung, nicht das Ende der
  Ausbildungszeit.
* Begründungen „ohne Wirkung“: K § 15 Abs 1 und 2 sind unbefristete Gleichstellungen, befristet war nur der Antrag auf Bestätigung (Abs 3);
  auf die Zulassung wirken sie dennoch nicht. Salzburg § 6 Abs 1 und 2 (Rücktritt, unverschuldeter Abbruch): ohne Wirkung bestätigt.

Zusammenfassung: Klasse 1: 2, Klasse 2: 2, Klasse 3: 1.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `verwendungsMonate`, Satz `verwendung_zu_kurz_nein`, Beispiel. |
| 2 | Behoben: `pruefungstag`; die Annahme im Kopf gestrichen. |
| 3 | Behoben: Frage mit drei Monaten Kurs und den Tagen 1. September / 31. August 2026. |
| 4 | Behoben in Kopf, „Geltungsbeginn“ und Befund. |
| 5 | Unter „Nicht modelliert“ mit § 6 Abs 2 benannt. |
| Klasse 4 | Behoben (Satz-Nummer § 9 Abs 11, § 2 Abs 3, Antwort zur Wiederholung, Jagdkartenmonate, Befund zur Anrechnung). Die Begründung zu K § 15 ändert kein Ergebnis. |
