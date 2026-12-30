# Review GlBG Tirol, Burgenland, Kärnten: Aufstieg, Kommission, Fristen, Auskunft, Bericht, Websites

**K1: 1 · K2: 6 · K3: 5 · K4: 5**

Semantische Gegenprüfung; die Antworten und Grenztage wurden vorher blind aus den Gesetzestexten gerechnet. Die übrigen Grenztage
stimmen überein. Kein Build. Inoffiziell, keine Rechtsauskunft. Pfade relativ zu `AustrianLawLean/`.

## K1

**K1-1 `berichtPflichtBgld`** (`BgldGlBG/Verfahren.lean`): `.land` 2026 und `.gemeinde n` mit `250 ≤ n` 2026 ergeben `nichtGenannt`.
Der Docstring behauptet, das Gesetz nenne ‚kein erstes Berichtsjahr‘, ein Beispiel schreibt das fest.
Normtext § 67 Abs 9: „Der Bericht über das Entgeltgefälle nach § 15 Abs. 1 ist 1. hinsichtlich der Bediensteten des Landes
Burgenland sowie der Bediensteten der Gemeinden und Gemeindeverbände mit 150 oder mehr Bediensteten erstmals für das Jahr 2026
und 2. … mit 100 bis 149 Bediensteten erstmals für das Jahr 2030 zu erstellen.“
Fix: beide Fälle 2026 `faellig ⟨2027, 6, 7⟩`; ab 2027 bleibt für `250 ≤ n` `nichtGenannt` vertretbar. Docstring, Beispiele und
den Befund ‚Gemeinden ab 250‘ anpassen, § 67 (LBG40029717) in die Quellen des Kopfs, Stand und `-- Modultabelle` aufnehmen.

## K2

**K2-1 `befolgt` in `gemeinderatsberichtBgld` und `gemeinderatsberichtKtn`**: `.ja` ergibt immer `.nein`, auch wenn die Organe erst
nach den zwei Monaten nachgekommen sind. Der Text knüpft an „nicht innerhalb von zwei Monaten nach“ (Bgld § 50 Abs 9, K § 56
Abs 10). Fix: Eingabe in beiden Docstrings als ‚innerhalb der zwei Monate vollständig nachgekommen‘ festlegen (Ktn hat gar keine
Erklärung). Dazu als Lesart nennen, dass die zwei Monate mit dem Tag des Vorschlags beginnen.

**K2-2 `gutachtenRechtzeitigKtn`**: Bis sechs Monate immer `.ja`, Docstring ‚Bis sechs Monate immer‘. § 56 Abs 6: „ohne unnötigen
Aufschub, jedenfalls aber innerhalb von sechs Monaten“. Sechs Monate sind die Höchstfrist, nicht hinreichend. Fix: Wertung
`ohneUnnoetigenAufschub` (wie `angemessen` in `auskunftRechtzeitigBgld`) oder die Funktion auf die Höchstfrist umbenennen und
die Beschränkung in Docstring und Kopf nennen.

**K2-3 Fristende am freien Tag** (`BgldGlBG/Verfahren.lean`, `KtnLGlBG/Verfahren.lean`): Alle Fristen laufen über
`rechtzeitigAvgOderArt5`, der Kopf nennt die Annahme nur in Tirol. Bei Höchstfristen der Behörde und bei Pflichtfristen
(Gutachten, Mitteilung nach Tir § 42 Abs 5, erstes Gespräch, Auskunft, Gemeinderatsbericht) wird damit still verschoben:
`gutachtenRechtzeitigKtn ⟨2027,1,4⟩ ⟨2027,7,5⟩ .nein .nein = .ja`, obwohl die sechs Monate am Sonntag 4. 7. enden. Fix: für diese
Fristen `rechtzeitigMitOderOhneVerschiebung` (Ergebnis dazwischen `offen`); Kopf von Bgld und Ktn um die Annahme ergänzen.

**K2-4 `frage_tirol_kommission`** (`Fragen/GleichbehandlungVerfahren.lean`): „enden an einem Samstag, daher zählt noch der folgende
Montag (§ 42 Abs 2 Tir. GlBG)“. § 42 Abs 2 sagt dazu nichts. Fix: ‚Die sechs Monate nach § 42 Abs 2 enden an einem Samstag; nach
§ 33 Abs 2 AVG wie nach Art 5 EuFrÜb zählt noch der Montag (welche der beiden Regeln gilt, sagt das Gesetz nicht).‘

**K2-5 `fristNachZustellung`** (`KtnLGlBG/Verfahren.lean`): Bei kürzerer Ursprungsfrist läuft die volle Dauer neu (14 Tage ab
Zustellung). § 35 Abs 2 „so steht der Betroffenen nur diese Frist offen“ lässt auch die Lesart zu, dass nur der gehemmte Rest
läuft (im Beispiel 5 statt 14 Tage). Der Docstring nennt als Lesart nur die Zählung des Rests. Fix: Gegenlesart im Docstring und
unter ‚Wortlautfragen ohne eigenen Rechtssatz‘ nennen oder den Bereich dazwischen als offen ausgeben.

**K2-6 ‚Vorgänge davor ergeben `none`‘** (Köpfe der drei `Verfahren.lean`): gilt nicht für `aufstiegErsatz…`, `schlichtungTir`,
`erstesGespraechRechtzeitigTir`, `mitteilungRechtzeitigTir`, `gemeinderatsbericht…`, `gutachten…`; `berichtPflicht…` gibt vor 2026
`keiner`. Fix: Satz auf die Funktionen mit Vorfall- oder Verlangensdatum einschränken und die übrigen als datumslos nennen.

## K3

**K3-1 `schlichtungTir true false 2`** (`TirGlBG/Verfahren.lean`): `beendet false`. Mit dem Ende des zweiten Gesprächs ohne
Einigung ist das Verfahren beendet (§ 46 Abs 5) und die Information geschuldet (Abs 7); eine spätere Zurückziehung ändert das
nicht. Fix: den Zweig `beendeteGespraeche == 2 && !einigung` vor `zurueckgezogen` prüfen.

**K3-2 `beamtenRechtzeitig…` `.arbeitsbedingungen`** (alle drei Länder): jeder Tag `offen`, auch der Tag nach dem Vorfall. Die
Dauer drei Jahre steht fest (Tir § 23 Abs 6, Bgld § 32 Abs 6, K § 33 Abs 3 Z 4), offen ist nur der Beginn, und dieser liegt nicht
vor dem Vorfall. Fix: `ja`, wenn die drei Jahre ab `vorfall` noch laufen, sonst `offen` (Muster `antragOhneHemmungBgld`).

**K3-3 `fristNachZustellung` bei Hemmung am verschobenen Fristende**: `ende` 2. 1. 2027 (Samstag), Gutachtensantrag Montag
4. 1. 2027 ergibt `none` (‚erst nach Fristende‘), obwohl der Antrag nach § 33 Abs 2 AVG noch in der Frist liegt. Fix: diesen Fall
im Docstring als nicht erfasst nennen oder mit Rest 0 (drei Monate bzw. kürzere Dauer) als offene Lesart rechnen.

**K3-4 `BgldGlBG/Entschaedigung.lean`, ‚Nicht modelliert‘**: Die Kürzung von ‚Organe (§§ 43 bis 66)‘ auf ‚die Organisation der
Organe‘ verliert das Schlichtungsverfahren (§ 56: Frist vier Wochen, Ende mit Zustellung der Bestätigung). Es ist weder
modelliert noch genannt. Fix: § 56 ausdrücklich aufführen; für § 59 auf `Grundlagen.LandesWebzugang` verweisen.

**K3-5 `KtnLGlBG/Entschaedigung.lean`, ‚Nicht modelliert‘**: § 26 (sonstige Arbeitswelt) stand bisher in der Aufzählung der
Ansprüche ohne Beträge und fehlt jetzt. Fix: § 26 wieder nennen.

## K4

* `BgldGlBG/Verfahren.lean`, ‚Nicht modelliert‘: ‚die Fristen der Organe der Gemeinden nach § 50 Abs 7 an die Antragstellerin‘ ist
  falsch. § 50 Abs 7 ist die Gutachtensfrist der Kommission (`gutachtenEndeBgld`). Satz ersetzen: nur die Rechtzeitigkeit und die
  Folge eines Versäumnisses sind nicht modelliert.
* `BgldGlBG/Entschaedigung.lean`: ‚in Entgelt (§ 23 Abs 1) und mit ihren Beträgen‘, ‚und‘ streichen.
* `Grundlagen/LandesWebzugang.lean`: Die Beginnzeitpunkte stehen für Kärnten nicht im ‚Übergangsrecht der Vorgängergesetze‘,
  sondern in § 78 Abs 4 K-LGlBG 2022 (23. 9. 2019, 23. 9. 2020, 23. 6. 2021). `antwortEnde` ohne Verschiebung auch als Lesart mit
  Gegenlesart (§ 903 ABGB) nennen.
* `TirGlBG/Verfahren.lean`: ‚beim Dienstbehörde‘ → ‚bei der Dienstbehörde‘; bei `abhilfePflichtTir` ‚`true` heißt‘ → ‚`ja` heißt‘.
* `beamtenRechtzeitigBgld`: ‚Wie bei der Kommission‘ streichen; § 32 Abs 11 nennt die Kontaktperson nicht, § 50 Abs 4 schon.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| K1-1 | Am Normtext (§ 67 Abs 9) bestätigt. Land 2026 und Gemeinden ab 250 für 2026: `faellig ⟨2027, 6, 7⟩`; spätere Jahre ab 250 bleiben `nichtGenannt`. Beispiele, Befund, Quellen und `-- Modultabelle` ergänzt. |
| K2-1 | `befolgt` heißt jetzt ‚innerhalb der zwei Monate nachgekommen‘; Beginn mit dem Tag des Vorschlags als Lesart genannt. |
| K2-2 | Neue Wertung `ohneAufschub` in `gutachtenRechtzeitigKtn`; sechs Monate sind nur die Höchstfrist. |
| K2-3 | Pflicht- und Höchstfristen rechnen mit `rechtzeitigMitOderOhneVerschiebung`; Annahme in allen drei Köpfen. |
| K2-4 | Frage nennt § 33 Abs 2 AVG und Art 5 EuFrÜb als Quelle des Montags. |
| K2-5 | Gegenlesart im Docstring mit Beispieltagen genannt. |
| K2-6 | Satz auf Funktionen mit Vorfallsdatum eingeschränkt. |
| K3-1 | Zwei Gespräche ohne Einigung werden vor der Zurückziehung geprüft; Beispiel ergänzt. |
| K3-2 | Ohne genannten Beginn `ja`, solange drei Jahre ab dem Vorfall laufen, sonst `offen`. |
| K3-3 | Im Docstring von `fristNachZustellung` als nicht gerechnet genannt. |
| K3-4, K3-5 | ‚Nicht modelliert‘ in den beiden Entschädigungsmodulen ergänzt. |
| K4 | Alle fünf Stellen berichtigt. |

Nach dem Review: Die Rechtsprechungsabschnitte wurden neu geschrieben. Für Tirol führt das RIS Rechtssätze des VwGH (die frühere
Angabe ‚keine‘ war falsch, die Suche war nur nach dem Titel gelaufen); sie bestätigen den Wortlaut oder betreffen nicht
Modelliertes. Für Burgenland und Kärnten ergaben die Suchen keine Treffer.

Beim Lesen der allgemeinen und Verfahrensbestimmungen nach dem Review fanden sich zwei weitere Punkte, die weder Autor noch
Review gesehen hatten: Alle drei Gesetze ordnen für das Verfahren vor der Kommission die §§ 32 und 33 AVG an (Tir § 43 Abs 1,
Bgld § 52 Abs 1, Ktn § 53 Abs 2); die Antragsfrist war bis dahin als offen zwischen AVG und EuFrÜb gerechnet und rechnet jetzt nach
§ 33 Abs 2 AVG. Und Landeslehrpersonen bzw. Pflichtschullehrer sind ausgenommen (Tir § 1 Abs 2, Bgld § 2 Abs 2, Ktn § 2 Abs 2);
das steht jetzt als ‚Anwendungsbereich (Annahme)‘ in den Köpfen.
