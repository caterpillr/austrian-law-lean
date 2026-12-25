# Review: SchVG, Bundesvertretung und Sitzungen (25. 12. 2026)

Keine Rechtsauskunft. Semantische Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md` von
`AustrianLawLean/SchVG/Bund.lean`, `AustrianLawLean/SchVG/Sitzungen.lean` und dem zugehörigen Teil von
`AustrianLawLean/Fragen/Schuelervertretung.lean` (§§ 4, 21 bis 28, 30, 30a, 33 SchVG). Die Fragen wurden vor dem Lesen des Codes
allein aus der Gesamtfassung beantwortet. Die Gegenbeispiele unten sind mit `#eval` nachgerechnet, beide Module bauen mit `--wfail`.

Geprüft im RIS: §§ 21, 24, 25 zum 12. 7. 2018 (`NOR12122945`, `NOR40150816`, `NOR12122949`), übereinstimmend mit den Modulen.
Rechtsprechungsabfrage „SchVG“ beim VwGH wiederholt: 0 Treffer in den Rechtssätzen.

## Klasse 1 (falsches Ergebnis)

### 1.1 `Bund.wahlausgang` lost ohne Stimmengleichheit

`wahlausgang stimmen gueltig` gibt bei `2 * stimmen = gueltig` immer `.losEntscheidet`. Gegenbeispiel: 20 gültige Stimmen, A 10, B 6,
C 4. `wahlausgang 10 20 = .losEntscheidet`, aber es gibt keine Stimmengleichheit (§ 22 Satz 2, § 28 Satz 2). Die im Docstring genannte
Voraussetzung (zwei Kandidaten mit je der Hälfte) ist keine Eingabe. Umgekehrt ist bei 8, 8, 4 (Gleichstand an der Spitze ohne
Mehrheit) `wahlausgang 8 20 = .nichtGewaehlt`; ob dort das Los entscheidet, sagt der Text nicht ausdrücklich.

**Vorschlag:** die höchste Stimmenzahl eines anderen Kandidaten als Eingabe aufnehmen. Los nur, wenn beide gleich sind und je die
Hälfte haben; Gleichstand an der Spitze ohne Mehrheit als eigener Ausgang „nicht geregelt“. Beide Fälle als Satz.

### 1.2 `Sitzungen`/`Bund`: `abwahlSitzungRechtzeitig` sagt am Rand „nein“, wo eine geführte Lesart „rechtzeitig“ ergibt

Antrag Donnerstag, 10. 12. 2026, Einberufung am selben Tag, Sitzung Montag, 11. 1. 2027: Ergebnis `.nein`. Die erste Zweiwochenfrist
endet rechnerisch am 24. 12. und nach der im Modul geführten Verschiebung am 28. 12.; „weiterer zwei Wochen“ ab diesem Ende reicht bis
11. 1. `fristOffen (antrag + 28)` verschiebt nur das zweite Ende (7. 1.) und nicht den Beginn der zweiten Frist.

**Vorschlag:** das späteste Ende dieser Lesart als `verschoben (antrag + 14) + 14` (dann noch einmal verschoben) rechnen und bis dahin
`offen` geben; Beispiel mit diesen Daten.

## Klasse 2 (Widerspruch zwischen Text, Prosa und Satz)

### 2.1 § 24 Abs 2: Lesart A wird als gleichwertig geführt, obwohl sie die Norm leerlaufen lässt

`antragAusreichend .stellvertreter 29 9 9` ist `.offen`: Selbst wenn alle neun Mitglieder des Bereichs unterschreiben, sagt das Modell
nicht „ja“, und für jede mögliche Eingabe (höchstens neun Antragsteller) gibt es beim Stellvertreter nur `offen` oder `nein`. Nach
Lesart A hätten § 24 Abs 2, Abs 4 und der Klammerausdruck „(Stellvertreters)“ in Abs 1 Satz 3 für den Antragsweg keinen
Anwendungsbereich. Näher liegt Lesart B: Die „Maßgabe“ ersetzt den Kreis der Mitglieder, von dem das Drittel verlangt wird (drei von
neun). Das ist eine Auslegung aus dem Zweck, keine Rechtsprechung.

Außerdem ist der Befund „nach der Zählweise des Wortlauts nie abwählbar“ zu weit: Abs 2 lässt offen, worauf sich das Drittel bezieht,
und „nie“ hängt an der Annahme, dass kein Mitglied der Zentrallehranstalten zum Bereich zählt. Zählten sie zum Bereich der
berufsbildenden Schulen, hätte dieser bis zu elf Mitglieder und könnte zehn erreichen; nur bei den anderen Bereichen bliebe es bei neun.

**Vorschlag:** Ergebnis nach Lesart B; A als Gegenlesart unter den Wortlautfragen und als Satz, der den Unterschied zeigt
(`stellvertreter_antrag_unerreichbar` kann bleiben, ausdrücklich „wenn der Bereich höchstens neun Mitglieder hat“). Befundtitel und
`Fragen.frage_abwahlantrag` entsprechend („Ja, nach der naheliegenden Lesart“). Will man `offen` behalten, dann Befund ohne „des
Wortlauts“ und mit dem Hinweis auf die Folge für Abs 4.

### 2.2 `Sitzungen`, Befund zu § 33 und `nach_einer_stunde_ungueltige_zaehlen`: falsches Zahlenbeispiel

Der Befund sagt, „fünf Ja von elf abgegebenen (zehn gültigen) Stimmen“ seien nur nach Satz 3 wörtlich keine Mehrheit. Bei zehn
gültigen sind fünf Ja auch nach Satz 2 keine (`beschluss .interneSitzung 30 12 60 5 10 11 true = .nein`), das Beispiel zeigt also keinen
Unterschied. Auch „sechs Ja von elf“ zeigt keinen. Der Docstring des Satzes sagt „fünf Ja wären nach keiner eine Mehrheit“, derselbe
Satz beweist aber für fünf Ja bei neun gültigen `.offen`.

**Vorschlag:** Beispiel „sechs Ja, zehn gültige, zwölf abgegebene“ (nach den gültigen eine Mehrheit, nach den abgegebenen keine,
`.offen`). Docstring: „bei fünf Ja entscheidet, ob neun oder zehn Stimmen gültig sind“. Satzname etwa
`nach_einer_stunde_lesarten`, da das Modell gerade offen lässt, ob ungültige Stimmen zählen.

## Klasse 3 (fehlende Voraussetzungen, zu weite Behauptungen)

### 3.1 `Sitzungen.beschluss`: Ausnahme in § 34 Abs 2 fehlt

Die Einladung eines Vertreters von Jugendorganisationen als Sachverständigen beschließt die Schülervertretung „bei Anwesenheit von
mindestens der Hälfte der Mitglieder mit einfacher Mehrheit“. Eine Erleichterung nach einer Stunde nennt die Sondervorschrift nicht.
`beschluss .interneSitzung 30 10 60 6 10 10 true = .ja` gilt für diesen Beschluss also nicht ohne Weiteres. § 34 steht nur pauschal
unter „Nicht modelliert“ (Sachverständige).

**Vorschlag:** § 34 Abs 2 modellieren (Regelfall mit Hälfte; die Erleichterung höchstens `offen`) oder im Docstring von `beschluss` und
im Befund ausnehmen.

### 3.2 `Bund`: § 24 Abs 1 Satz 3 fehlt

Unterbleibt die Einberufung, hat die Bundesministerin oder der Bundesminister auf Antrag eines Drittels einzuberufen; die Sitzung muss
innerhalb weiterer zwei Wochen stattfinden. Weder modelliert noch unter „Nicht modelliert“ genannt, auch im Zitat des Abs 1 nicht.

**Vorschlag:** Pflicht (Einberufung unterblieben und neuer Antrag) und Sitzungsfrist modellieren, mindestens `@nicht-modelliert` mit Grund.

### 3.3 `Bund`: Grund bei `@nicht-modelliert p23` trägt nicht

§ 23 Abs 1 und 2 haben Regeln, die mit Eingaben modellierbar sind: Neuwahl in derselben bzw. nächsten Sitzung, Bestimmung des
Interimsnachfolgers durch den Zurückgetretenen, sonst höchste Zahl an Wahlpunkten im Schulartbereich; Gleichstellung von Ausscheiden
mit Rücktritt.

### 3.4 `tools/stellen.py` schlägt fehl (Gate)

* `Bund.lean`: die Schlüssel `p22/satz1`, `p22/satz4`, `p22/satz2`, `p28/satz1` gibt es nicht; richtig `p22/t1/satz1` usw.
  Folge: § 22 und § 28 gelten als nicht zugeordnet.
* `Bund.lean`: § 27 Abs 1 ohne Zuordnung; § 24 Abs 1 Satz 3 Warnung (siehe 3.2).
* `Sitzungen.lean`: § 30a Abs 2 und 3 ohne Zuordnung (im Text „Nicht modelliert“, aber ohne Tag).
* Außerhalb dieses Zuschnitts, derselbe Lauf: `Wahl.lean` § 10 Abs 1 und § 20 Abs 2.

## Klasse 4 (kleinere Unschärfen)

* Unmögliche Eingaben liefern Ergebnisse: `antrag_grenzen` beweist `antragAusreichend .stellvertreter 29 9 10 = .ja` (zehn Antragsteller
  aus neun Mitgliedern); `verlangenVerpflichtet 29 40 … = true`; Einberufung vor dem Verlangen (`einberufungRechtzeitig`) und Sitzung vor
  dem Antrag (`abwahlSitzungRechtzeitig ⟨2026,11,2⟩ ⟨2026,11,2⟩ ⟨2026,11,1⟩`) sind `.ja`. Vorschlag: abfangen (`offen` bzw. `false`),
  den Satz mit zehn Antragstellern ersetzen.
* `Fragen.frage_beschluss_nach_stunde`: Der Vorbehalt „wenn alle zehn Stimmen gültig sind“ ist unnötig; sechs Ja von zehn abgegebenen
  sind unter beiden Lesarten eine Mehrheit.
* `Bund`, Docstring von `wahlen_nach_einer_stunde`: 15 von 29 ist nicht „die Hälfte“, sondern die kleinste Zahl ab der Hälfte.
* `Bund`, Annahme (3) nennt einen „Stimmabgabezeitraum“, den das Modul nicht rechnet.
* `Bund`, „Nicht modelliert“, erster Punkt: „Die Funktion der Bundesschülervertretung im Verhinderungsfall“ meint die Vertretung
  verhinderter Mitglieder (§ 7 Abs 4 Satz 3).

## Ohne Befund

`bundesMitglieder`, `zentralMitglieder` (Stichtag 13. 7. 2018), `wahlenDurchfuehrbar` (auch: keine Erleichterung, wenn zu Beginn zwei
Drittel da waren), `abgewaehlt`, `abwahlEinberufungRechtzeitig`, `zentralFunktionEndet`, `inKraftAb`, `antwortRechtzeitig`,
`ersteSitzungRechtzeitig`, `einberufungRechtzeitig` (bei zulässigen Eingaben), `weitereGemeinsameZulaessig`, `parlamentFaellig`,
`ausschuss_ohne_erleichterung`.

## Erledigung

| Fund | Erledigt |
|---|---|
| Stellen-Schlüssel | §§ 22 und 28 mit `t1/satzN`; § 27 Abs 1, § 30a Abs 2 und 3, § 10 Abs 1, § 20 Abs 2, § 34 zugeordnet. |
| 1 | `wahlausgang` nimmt die meisten Stimmen eines anderen; Los nur bei je der Hälfte, Gleichstand ohne Mehrheit `nichtGeregelt`. |
| 2 | `abwahlSitzungRechtzeitig` rechnet die zweite Frist auch ab dem verschobenen Ende der ersten. |
| 3 | Befund und Frage zu § 24 Abs 2 zurückhaltender: Bedingung (Zentrallehranstalten) genannt, Lesart B als näherliegend; das Ergebnis bleibt `offen`, weil der Text die Basis des Drittels nicht nennt. |
| 4 | Befund mit 6 von 10 gültigen und 12 abgegebenen; Satz heißt `nach_einer_stunde_lesarten`, Docstring berichtigt. |
| 5 | `jugendvertreterEinladung` (§ 34 Abs 2), Erleichterung nach einer Stunde `offen`; Prüfblatt berichtigt. |
| 6 | `ministerMussEinberufen`, `ministerSitzungRechtzeitig`. |
| 7 | § 23 modelliert: `neuwahlInDerselbenSitzung`, `interim`. |
| Klasse 4 | Unmögliche Eingaben (mehr Unterschriften als Berechtigte, Termine vor dem Auslöser) abgefangen; Prosa berichtigt. |
