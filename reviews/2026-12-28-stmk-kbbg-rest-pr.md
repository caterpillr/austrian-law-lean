# Zweite Prüfung: Stmk. KBBG 2019 (§§ 23, 27a, 28, 33, 40, 42–44, 50–52, 59, 60, 62), 28. 12. 2026

Keine Rechtsauskunft.

## Vorgehen

Zuerst nur Gesetzestext (§§ 69, 69a, 68c eingeschlossen), Fragen und Signaturen, eigene Antworten und Grenztage; dann die Module
und zuletzt die erste Prüfung. Kein Build, keine RIS-Abfrage. Die Funde sind am Quelltext geprüft, nicht mit `#eval` nachgerechnet.
Alle neun Fragen haben im Ergebnis die erwartete Richtung; eine ist zu weit begründet (Fund 2). Klasse 1: kein Fund.

## Funde

**1. Klasse 2 — `Errichtung.lean`, `raeumeEingehalten` (Kinderkrippe).** § 42 Abs 1 lit a verlangt „ein Gruppen- und ein Ruheraum mit
insgesamt mindestens 70 Quadratmeter“. Die Funktion hat einen Parameter `ruheraum`, liest ihn bei `.krippe` aber nicht:
`… .krippe 50 0 25` ergibt `some false`, obwohl 75 m² vorliegen. Dass `gruppenraum` hier die Summe sein muss, steht nur bei
`gruppenraumM2`. Abhilfe: bei `.krippe` `gruppenraum + ruheraum` gegen 70 prüfen, Beispiele für 45 + 25 und 45 + 24.

**2. Klasse 2 — `Fragen/KinderbetreuungSteiermark.lean`, `frage_tagesmutter`.** „Vier Tageskinder und insgesamt sechs Kinder sind erlaubt,
solange kein Kind unter drei ist.“ Nach § 51 Abs 2 gilt „4 4“ auch bei einem Kind mit besonderen Erziehungsansprüchen. Abhilfe:
„… kein Kind unter drei ist und keines besondere Erziehungsansprüche hat (und kein Bescheid die Zahl einschränkt)“.

**3. Klasse 2 — `Aufnahme.lean`, `schritt`, `Meldelage`.** § 36 Abs 3 lässt die Meldung „bis spätestens 15. März vor Beginn der
Besuchspflicht“ zu. Weder der Ablauf dieser Frist noch die Besuchspflicht selbst ist Eingabe oder genannte Annahme.
`stmk_gratisplatz` verlangt am 1. 3. 2027 ohne Meldung die Aufforderung; für das Jahr 2027/28 läuft die Frist da noch.
Abhilfe: Felder `besuchspflicht` und `meldefristVersaeumt` (sonst `.keiner`), oder beides im Docstring als Annahme und
`elternGemeldet` entsprechend benennen.

**4. Klasse 2 — `Aufnahme.lean`, `aufnahmePflicht` und erster Befund.** Ein freier Platz gibt festes `some true`. § 28 Abs 2 sagt
„verpflichtet, soweit …“ und „im Rahmen der gesetzlichen Voraussetzungen“; § 28 Abs 3 (ärztliche Bescheinigung) und die
Vormerkung nach § 27a können entgegenstehen. Abhilfe: Eingabe `voraussetzungenErfuellt` (oder Annahme im Docstring) und im
Befund „soweit Platz ist und die Voraussetzungen erfüllt sind“.

**5. Klasse 3 — `Errichtung.lean`, `erbenWeiterfuehrung` und `Erloeschen.tod`.** § 2 Abs 2 nimmt §§ 60, 63 und 64 für Tageseltern aus.
Das steht nur im Prüfblatt. Abhilfe: im Docstring und unter „Lesarten“ „gilt nicht für Tageseltern“.

**6. Klasse 3 — § 68c Abs 1 und 2 fehlen.** Abs 1: Bewilligungen für Saisonbetriebe verlieren am 14. 9. 2026 die Gültigkeit;
`erloschen` kennt den Grund nicht und antwortet etwa bei `.ruhtSeit` mit `false`. Abs 2: erteilte Ausnahmebewilligungen zur
Überschreitung der Höchstzahlen für 2026/27 bleiben aufrecht; `gemeinderaum`, `betriebstageseltern` und `belegungZulaessig`
berücksichtigen das nicht. Abhilfe: beides unter „Nicht modelliert“ bzw. „Geltungsbeginn“ nennen.

**7. Klasse 3 — `Tageseltern.lean`, `bewilligungZuErteilen` vor dem 14. 9. 2026.** Die Funktion antwortet ab 1. 9. 2024; bis
13. 9. 2026 galt aber § 52 Abs 3 zweiter Satz, der nicht verglichen ist (§ 69a Abs 11). Abhilfe: im Kopf nennen oder Stichtag
auf den 14. 9. 2026 setzen.

**8. Klasse 3 — `Errichtung.lean`, `ersatzraum`.** „1 = erster Betriebstag dort“ lässt sich als Zählung der Betriebstage lesen;
„längstens jedoch für vier Wochen“ sind Kalendertage. Abhilfe: „Kalendertag, 1 = erster Tag in den Ersatzräumen“.

**9. Klasse 3 — `Errichtung.lean`, Docstrings von `befristung` und `modellversuch`.** Gefragt wird „Steht … entgegen?“, `.ja` heißt
aber „steht nicht entgegen“. Abhilfe: „Ist … mit § 43 Abs 6 (§ 62 Abs 2) vereinbar?“.

**10. Klasse 4.** `frage_museum` beweist mit `musterOhneAusnahme` (`kindergarten := false`), gefragt ist ein Kindergarten. Das Ergebnis
stimmt (mit einer Person greift die Ausnahme nie); besser eine Lage mit `kindergarten := true`, `personal := 1`. Zwei Kinder
von außerhalb des Gebiets (`reihung`, `.nichtGeregelt`) hängen an der Lesart zu „demnach“; ein Beispiel dazu fehlt.

## Prüfblatt

Nachgelesen: § 29 und § 32 (ohne Wirkung: bestätigt), §§ 45, 46 (bestätigt; die Stilllegung wirkt über § 44 Abs 2 lit a), § 2
(„ändert“, siehe Fund 5). Die Zeile zu § 68c nennt nur Abs 3 und 4 (Fund 6).

## Ohne Befund

Aufsichtsschlüssel und -ende, Vormerkung samt Drei-Monats-Grenze, Teilbeträge, Mindestflächen der übrigen Arten, Freispielfläche,
Befristungsgrenzen, Zweijahresfrist, Höchstzahlen und siebenter Monat, Alter der Strafregisterbescheinigung, Stichtage nach § 69a
(abgesehen von Fund 7).

## Erledigung

| Fund | Was geändert wurde |
|---|---|
| 1 | `raeumeEingehalten`: Bei der Kinderkrippe zählen Gruppen- und Ruheraum zusammen (mindestens 70), beide müssen vorhanden sein; Beispiele 45+25, 45+24, 70+0. |
| 2 | `frage_tagesmutter`: Antwort nennt besondere Erziehungsansprüche und die Einschränkung durch Bescheid. |
| 3 | `Meldelage` mit `besuchspflicht` und `meldefristAbgelaufen` (§ 36 Abs 3, 15. März); ohne beides kein Schritt. |
| 4 | `aufnahmePflicht` hat die Eingabe `voraussetzungenErfuellt`; Befund angepasst. |
| 5 | § 60 gilt nicht für Tageseltern (§ 2 Abs 2): im Docstring und unter den Lesarten gesagt. |
| 6 | § 68c Abs 1 (Saisonbetriebe) und Abs 2 (Überschreitungen 2026/27) unter „Geltungsbeginn“ der beiden Module genannt. |
| 7 | `bewilligungZuErteilen` antwortet erst ab 14. 9. 2026 (§ 52 Abs 3 zweiter Satz bis dahin nicht verglichen). |
| 8 | `ersatzraum`: Kalendertage. |
| 9 | Docstrings von `befristung` und `modellversuch`: „Ist … vereinbar?“. |
| 10 | `frage_museum` rechnet mit einem Kindergarten; zweites Beispiel mit zwei auswärtigen Kindern. |
