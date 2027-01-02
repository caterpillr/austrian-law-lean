# Zweites Review: Gemeinde-Haftungsobergrenzen Burgenland und Salzburg

Keine Rechtsauskunft. Stand 2. Jänner 2027. Unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst
Gesetzestext und Fragen, dann das Modell. Geprüft: `BgldGHOG/Haftungsobergrenze.lean` (B), `SbgGHOG/Haftungsobergrenze.lean` (S),
`Fragen/Haftungsobergrenzen.lean` (F). Es wurde nichts gebaut; die Gegenbeispiele folgen unmittelbar aus den Definitionen.

## Befunde

### Klasse 1: falsche Antwort im echten Fall

1. **F, `frage_umklassifizierung_bgld` (Z. 33–39).** Die Antwort sagt: ‚Ohne Umklassifizierung ist die Überschreitung ohne unnötigen
   Verzug zurückzuführen.‘ § 5 Abs 2 Satz 1 nimmt auch „sonstige Passivüberschreitungen“ aus. Gegenbeispiel: Die Abgabeneinnahmen des
   Jahres t-2 sinken, dadurch sinkt die Obergrenze unter den unveränderten Haftungsstand. Keine Umklassifizierung, und doch keine
   Überschreitung. Der Satz ist zudem nicht bewiesen (der Satz zeigt nur den Fall `true`).
   Vorschlag: ‚Ohne Umklassifizierung und ohne sonstige Passivüberschreitung …‘.
2. **B und S, `einhaltung`.** § 5 Abs 2 Satz 1: Solche Fälle „gelten nicht als Überschreitungen einer Haftungsobergrenze“. Die Funktion
   gibt `some nein`. Die Lesart ‚der Aufrufer übergibt die Summe ohne diese Effekte‘ lässt sich bei einer gesunkenen Bemessung nicht
   befolgen: Es gibt keinen Summenanteil, den man abziehen könnte. Vorschlag: eine Eingabe `passivOderUmklassifiziert` wie bei
   `reduktionspflichtig`, dann nicht `nein`.
3. **B und S, `neuvergabeZulaessig`.** § 5 Abs 2 Satz 3: „Abs. 1 letzter Satz ist in diesem Fall nicht anzuwenden.“ Die Funktion hat
   dafür keine Eingabe: `neuvergabeZulaessig 100 50 = false`, obwohl die 20-%-Grenze bei einer Passivüberschreitung nicht gilt. Der Kopf B
   (Z. 34–36) behauptet eine ‚(Eingabe)‘, die es nicht gibt, und nennt wie S nur die Umklassifizierung. Die Docstrings sagen dazu nichts,
   anders als in der Erledigung zu Nr. 5 des ersten Reviews vermerkt. Vorschlag: `Bool`-Parameter, bei `true` kein Verbot.
4. **F, `frage_obergrenze_sbg` (Z. 47–53).** Gefragt ist, ob eine Gemeinde bei einem Cent über der Obergrenze eine Haftung übernehmen
   darf; Antwort ‚Nein‘. Zwei Fehler: Nach § 5 Abs 1 Satz 2 darf gerade bei Überschreitung ein Teil neu vergeben werden (Verringerungen
   „nur zu 20 %“). Und die Obergrenze des § 2 Abs 1 gilt für die Summe „aller Gemeinden des Landes Salzburg“, nicht für die eine Gemeinde.
   Der Satz beweist nur `einhaltung … = some nein`. Vorschlag: fragen, ob die Summe aller Gemeinden die Obergrenze einhält, und die
   20-%-Regel nennen.

### Klasse 2: irreführend oder fehlende Ausnahme

5. **B, `zulaessig` (Z. 108–113).** § 4 Abs 1 ist eine „nur … wenn“-Bedingung; `ja` heißt im Docstring und in `zulaessig_ja_beispiel`
   dennoch zulässig. Daneben steht die Bgld. GemO 2003: § 73 wiederholt dieselben Voraussetzungen, und § 87 Abs 2 Z 6 verlangt für die
   Übernahme von Haftungen die Genehmigung der Landesregierung (Ausnahme Förderdarlehen). Das Repository modelliert § 73 schon
   (`BgldGO/Haushaltsfuehrung.lean`, `haftungAusgeschlossen`, mit ‚`nein` heißt nicht „erlaubt“‘). Der Kopf nennt weder § 73 noch § 87.
   Vorschlag: Ergebnis als ‚Voraussetzungen des § 4 Abs 1 erfüllt‘ benennen, §§ 73 und 87 GemO im Kopf anführen.
6. **S, `zulaessig`, Kopf, erster Befund, `frage_befristung_sbg`.** § 4 Abs 1 Z 1 lautet „nach Maßgabe der Bestimmungen dieses Gesetzes
   sowie der sonst für Haftungen geltenden Bestimmungen“. Der zweite Halbsatz fehlt überall. Die Antwort ‚ist beides bejaht, ist sie
   zulässig‘ ist zu weit (nur notwendige Bedingungen; etwa Genehmigung nach § 69 Sbg. GdO 2019, im Repository in `SbgGO/Aufsicht.lean`).
   Die Befundüberschrift ‚Salzburg verlangt für neue Haftungen keine Befristung‘ sagt mehr als ‚§ 4 Abs 1 dieses Gesetzes nennt keine‘.
   Vorschlag: Halbsatz ergänzen, Überschrift auf das Gesetz beschränken.
7. **F, `frage_umklassifizierung_bgld`.** ‚Nein‘ ohne § 5 Abs 2 Satz 2: Die Reduktion ist „binnen angemessener Frist anzustreben“. Die
   Erledigung zu Nr. 12 des ersten Reviews hat nur den Kopf ergänzt. Außerdem ‚meine Gemeinde‘: Obergrenze ist die aller Gemeinden (Nr. 4).

### Klasse 3: weiter als bewiesen, oder Funktionen gegeneinander

8. **B und S, `reduktionspflichtig` gegen `einhaltung`.** `einhaltung` vergleicht exakt, `reduktionspflichtig` verlangt `hogCent : Nat`.
   Wer 7,5 auf 8 rundet, erhält `einhaltung 2019 8 10 = some nein`, aber `reduktionspflichtig 8 8 false = false`. Vorschlag: Bemessung
   übergeben und `3 * bemessung < 4 * summe` prüfen.
9. **F, `frage_befristung_sbg`.** Der Satz `zulaessig ja ja = ja` enthält keine Befristung und beweist das ‚Nein‘ nicht.
10. **S, `positionenPflicht` und Befund (Z. 48–49).** ‚die Obergrenze gilt weiter‘ beweist `positionen_nur_mit_vrv` nicht. § 3 Abs 6 (im
    § 8 Abs 3 Z 3 mitgenannt) betrifft Ausgliederungen, nicht die Positionen; das Ergebnis bildet nur Abs 2 ab.
11. **B und S, `@key p5/abs2`** an `reduktionspflichtig` deckt den ganzen Absatz, obwohl Satz 2 und 3 nicht modelliert sind.

### Klasse 4: kleinere Unschärfen

12. Kopf B, ‚Nicht modelliert‘ (Z. 59–62): Die Planung steht in § 4 Abs 2 Satz 2 (nicht 3), die Einzelbeurteilung in Satz 4 (nicht 1 und
    2), ‚angemessenes Verhältnis‘ steht nur im Salzburger Gesetz. Der Nachweis nach § 4 Abs 1 Z 1 steht unter ‚Nicht modelliert‘, ist aber
    Feld `verzinsungTilgungNachgewiesen`; die Pflicht der Ausgliederungen ist keine Eingabe. Kopf B Z. 14 nennt ‚Satz 3‘ zu Recht.
13. Kopf S, § 7: Nur die VRV 2015 gilt in der jeweils geltenden Fassung; das BWG gilt in der zitierten Fassung (BGBl I Nr 118/2016). Z. 58
    ‚als Eingabe `offen`‘: eine Voreinstellung gibt es nicht.
14. Kopf B, Z. 65: ‚LBG‘ ist das Präfix von Dokumentnummern, 20000222 und 20000734 sind Gesetzesnummern. Die Hegeringe-Verordnung ist ein
    Suchartefakt; statt ihrer gehört die GemO hin (Nr. 5).
15. `reduktionspflichtig` und `positionenPflicht` ohne Geltungsbeginn (Nr. 23 des ersten Reviews weiter offen).
    `frage_geltung_bgld` erwähnt die bis 2018 geltende Verordnung LGBl. Nr. 58/2012 (§ 7) nicht.

## Geprüft ohne Befund

* § 2 beider Gesetze: 75/100, Richtung `≤`, Grenzfälle gleich und ein Cent darüber; t-2 und ohne Landesumlage als Eingabe.
* Geltung: Bgld ab Rechnungsjahr 2019 (§ 7), Sbg ab 2018 (§ 8 Abs 1); Übergang § 8 Abs 3 Z 1 bis 3.
* 20 % als Höchstmaß (ohne den Fall der Nr. 3); § 4 Abs 2 Bgld zur früheren Inanspruchnahme; `frage_befristung_bgld`.
* Keine Frist wird gerechnet (weder Wochenende noch Aussetzung 2020 berührt).
* Kundmachungen: `gazette.py find` für beide Länder ohne neuere Treffer seit 2. November 2026.
* Rechtsprechung stichprobenweise wiederholt (VfGH zum Titel, Justiz zu § 73 Bgld. GemO): kein Rechtssatz.
* Als ‚no effect‘ geführt und nachgelesen: Bgld §§ 1, 3, 6; Sbg § 6. § 3 Abs 3 und 4 wirken nur auf die Summe (Eingabe).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, 7 Frage zur Umklassifizierung | Antwort nennt sonstige Passivüberschreitungen, die angestrebte Verringerung binnen angemessener Frist und die Gesamtobergrenze. |
| 2 `einhaltung` | Neue Eingabe `durchUmklassifizierungOderPassiv`; dann kein Verstoß. |
| 3 20 % bei Umklassifizierung | `neuvergabeZulaessig` hat die Eingabe und wendet die Grenze dann nicht an (§ 5 Abs 2 Satz 3). |
| 4 Frage Salzburg | Auf die Gesamtsumme umgestellt, 20 % genannt. |
| 5, 6 „zulässig“ zu weit | Umbenannt in `voraussetzungenErfuellt`; Salzburg mit den sonstigen Bestimmungen als dritter Eingabe; Gemeindeordnung im Burgenland-Kopf genannt. |
| 8, 15 Rundung und Geltung bei `reduktionspflichtig`, `positionenPflicht` | Bemessung statt gerundeter Obergrenze, Rechnungsjahr als Eingabe. |
| 9 Frage Befristung Salzburg | Antwort auf dieses Gesetz beschränkt. Dass § 4 Abs 1 keine Befristung verlangt, zeigt die Funktion ohne eine solche Eingabe. |
| 10 Befund Übergang | Auf § 3 Abs 2 und 6 beschränkt. |
| 11 Stellen-Tags | Je Satz, Satz 2 als nicht modelliert. |
| 12 bis 14 Kopf | Berichtigt. |
