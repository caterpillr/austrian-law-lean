# Gegenprüfung: Bergführergesetze Kärnten, Salzburg, Vorarlberg (Ausübung, Ende, Strafen), 25. Dezember 2026

Geprüft: `KtnBSFG/Befugnis.lean`, `SbgBSFG/Befugnis.lean`, `VbgBergfG/Befugnis.lean`, die neuen Fragen in `Fragen/Bergfuehrer.lean`,
die Kopfänderungen der drei `Bergfuehrer.lean` und der Tilgungs-Befund in `site/befunde.md`. Vorgehen: zuerst Gesetzestext, Fragen
ohne Antworten und Signaturen (eigene Antworten und Grenztage), dann der Code, danach das Review vom 24. Dezember. Kein
`lake build`. Inoffiziell, keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1 (verdrehte Ungleichung oder Rundung) und keiner der Klasse 2 (direkter Widerspruch zum Text). Die Antworten
der neuen Fragen stimmen mit der blinden Lösung überein (beim zehnten Jahrestag nur als Lesart, Fund 4).

Die LVwG-Abfrage wurde wiederholt (Suchworte ‚Anwerben UND Bergführer*‘): LVwG-1-1062/2024-R22, Volltext und Rechtssatz zum Anwerben,
Wortlaut wie im Modulkopf. Die Geschichte von § 18 Vorarlberger Bergführergesetz wurde stichprobenweise gelesen: Die zehn Jahre
standen schon 2009 im Gesetz (damals § 17 Abs 3).

## Klasse 3: fehlende Voraussetzung oder Ausnahme, zu weite Behauptung

**1. `VbgBergfG/Befugnis.lean`, `anwaerter`, `Anwaerterantrag.ausbildungsteile`.** `ausbildungsteile := false` ergibt `nein`.
§ 20 Abs 2: „Der Bergführerverband kann im Einzelfall andere Ausbildungen anerkennen, wenn die Gleichwertigkeit der Ausbildung
gewährleistet ist.“ Abs 3 regelt die Anerkennung nach Unionsrecht. Weder das Feld noch ‚Nicht modelliert‘ nennt das.
Vorschlag: Feldkommentar „Teile einer Ausbildung nach § 9 erfolgreich besucht oder eine nach Abs 2 oder 3 anerkannte Ausbildung“.

**2. `SbgBSFG/Befugnis.lean`, `taetigkeitsverbot`.** § 30 Abs 3 beginnt „Neben der Verhängung einer Geldstrafe“. Diese Voraussetzung
ist weder Eingabe noch Annahme. Die Funktion sagt auch dann `ja`, wenn die Tat gerichtlich strafbar ist und es nach § 30 keine
Geldstrafe gibt (`strafrahmen` liefert dort `none`). Vorschlag: Eingabe `geldstrafeVerhaengt : Bool` (sonst `none`) oder die Annahme
im Docstring nennen.

**3. `site/befunde.md` und `KtnBSFG/Befugnis.lean`, `getilgt_kein_grund`.** Der Befund sagt allgemein, eine getilgte Verurteilung
entziehe die Befugnis im Modell nicht. Der Satz prüft nur einen Punkt (`beispielLage`). Vorschlag: zusätzlich den Allsatz
`entzug { l with verurteiltImZusammenhang := true, getilgt := true } = entzug { l with verurteiltImZusammenhang := false }`
beweisen. Im Modulkopf außerdem in einem Satz sagen, warum die zitierte Ausnahme des § 1 Abs 2 Tilgungsgesetz („Verlust besonderer
auf Wahl, Verleihung oder Ernennung beruhender Rechte“) nach der Lesart nicht greift, etwa weil die Befugnis bei der Tilgung noch
nicht verloren ist. Jetzt steht die Ausnahme ohne Einordnung da.

## Klasse 4: kleinere Unschärfen

**4. Zählweise nicht als Lesart gekennzeichnet.** `VbgBergfG.Befugnis.erloschen` mit `erlischt_grenze`, dem Befund ‚Ruhen und
Erlöschen‘ und `frage_vbg_zehnter_jahrestag`; `KtnBSFG.Befugnis.fuenfJahreUeberschritten` (§ 10 Abs 2 lit g). Zählt man den ersten
Tag des Ruhens mit, ist am zehnten Jahrestag schon mehr als zehn Jahre verstrichen. Vorschlag: „**Lesart** (wie § 32 Abs 2 AVG: die
Frist endet mit Ablauf des Jahrestags)“ im Kopf, im Docstring und in der Antwort. Ebenso bei `erleichterungKletterschule` die Lesart
nennen, dass `tag` der Tag der Entscheidung ist (§ 48 Abs 4 sagt nicht, ob Antrag oder Erteilung in die fünf Jahre fallen muss).

**5. Unmögliche Eingaben liefern ein Ergebnis.** `kursRechtzeitig` (Kärnten und Vorarlberg): nächster Kurs vor dem letzten ergibt
`ja`. `nachweisAktuell` (Kärnten und Salzburg): nach der Vorlage ausgestellt ergibt `true`. `behoerdeRechtzeitig`: Erledigung vor
dem Antrag ergibt `ja`. `kursNoetig` und `erloschen`: vertauschte Tage ergeben `false`. Vorschlag: `none`.

**6. `SbgBSFG/Befugnis.lean`, `antragsstand`, Rand des COVID-Fensters.** Eingang 21. 12. 2019: Das rechnerische Ende ist Samstag,
21. 3. 2020. Mit Verschiebung auf Montag, 23. 3., läge das Ende im ausgenommenen Zeitraum; am 24. 3. 2020 sagt das Modell trotzdem
`fingiert`. Vorschlag: das Fenster ab dem Ende einschließlich Verschiebung prüfen (oder den 21. 3. als betroffen behandeln) und
`fiktion_covid_fenster` anpassen.

**7. Docstrings, die ein `nein` oder eine Eingabe zu weit lesen lassen.**
* `SbgBSFG.Befugnis.canyoningUebergang`: `nein` heißt nur, dass das befristete Recht nach § 32 Abs 3 Satz 2 nicht besteht. Personen
  nach Satz 1 (anerkannte Qualifikation) oder mit Feststellung nach Satz 3 gelten als Canyoningführer.
* `SbgBSFG.Befugnis.entzug`, `fortbildungVersaeumt`: Nach § 12 Abs 2 entschuldigte Veranstaltungen zählen nicht (stattdessen ist an
  der nächsten teilzunehmen).
* `VbgBergfG.Befugnis.winterbergfuehrerDarf`: gilt für Personen, die nur als Winterbergführer zugelassen waren (§ 47 Abs 1 lässt
  Sommer- und Winterbergführer ohne Einschränkung gelten); Ruhen und Widerruf sind nicht geprüft.
* `KtnBSFG.Befugnis.Schullage.andererGrund`: § 40 Abs 1 lit b gilt „abgesehen von den Fällen des § 36 Abs. 2“.

## Geprüft ohne Fund

Drei Monate bei den Nachweisen; § 41 K-BSFG (720 und 2 200 Euro, Wiederholung, keine Ersatzfreiheitsstrafe); Genehmigungsfiktion mit
freiem Fristende; „öfter als zweimal“; Verzicht; Ruhendstellung (mehr als zwei Jahre); Nachfrist 2012; § 44 Abs 2 (vier Monate ab dem
späteren Tag); § 46 (Versuch, Anwerben, Ausgeben als Lesart); Anwärter (17 Jahre, drei Jahre Befristung); Verweise der geänderten
`Bergfuehrer.lean` auf die neuen Module.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Feldkommentar `ausbildungsteile` nennt die Anerkennung nach § 20 Abs 2 und 3. |
| 2 | `taetigkeitsverbot`: Annahme ‚Geldstrafe wird verhängt‘ im Docstring. |
| 3 | `getilgt_kein_grund` für jede Lage; Ausnahme des § 1 Abs 2 Tilgungsgesetz und Gegenlesart im Kopf. |
| 4 | Lesarten in `erloschen`, `fuenfJahreUeberschritten` und `erleichterungKletterschule` genannt. |
| 5 | Unmögliche Tagesfolgen ergeben `none` (`kursRechtzeitig`, `nachweisAktuell`, `behoerdeRechtzeitig`, `kursNoetig`, `erloschen`). |
| 6 | `antragsstand`: auch ein Ende am 21. März 2020 fällt unter das ausgenommene Fenster; Beispiele angepasst. |
| 7 | Docstrings ergänzt. |
