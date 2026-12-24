# Zweites Review: Rückfrist im Antragsfenster der Mediatoren (§ 13 Abs 2 ZivMediatG)

Ohne Netz und RIS. Erst nur aus dem Normtext (`NOR40041418`) gerechnet, dann Diff, Modell und VwGH Ra 2020/03/0048 (L01, L02) verglichen.

## Eigene Rechnung (Tag des Einlangens; offen = Lesarten zum freien letzten Tag)

| Ende | sicher rechtzeitig bis | offen | verspätet ab | Modell |
|---|---|---|---|---|
| 15.6.2031 | Fr 14.3. | Sa 15.3. | 16.3. | gleich |
| 15.6.2026 | Fr 13.3. | 14. und 15.3. | 16.3. | gleich |
| 26.6.2027 | Do 25.3. | Karfreitag 26.3. | 27.3. | gleich |
| 24.3.2028 | Do 23.12.2027 | Fr 24.12. | 25.12. | gleich |
| 30.6.2031 | Fr 28.3. | 29. bis 31.3. je nach Zählweise | 1.4. | `ja` bis 31.3. (N1) |

Die Rechtssätze L01 und L02 entscheiden nichts zum freien Tag; L01 nennt nur den Zweck der drei Monate. Das Modul sagt das auch so.

## Geprüft ohne Befund

* Modul und `Fragen/Mediation` bauen mit `--wfail`; die neuen Beispiele (`fenster_freier_tag`, `fenster_karfreitag_heiligabend`) stimmen mit ihren Docstrings.
* Der Eintrag in `CORRECTIONS.md` beschreibt alt und neu richtig (auch der Samstag vor einem Sonntag oder Feiertag am Ende ist von `ja` auf `offen` gegangen: »knapp vor«).
* `site/` und `Fragen/` behaupten die alte Antwort nicht (Textsuche; `site/module.md` nennt nur Satznamen).
* Prüfliste (Textsuche nach den Aufrufen): `NOeVAG/Anzeige`, `Grundlagen/Sammlungsrecht`, `KtnSG/Sammlung`, `SbgSG/Sammlung`, `KtnProstG/Querschnitt`, `ZivMediatG/Eintragung`, `Heimrecht/Rueckfrist` rufen alle `rueckwaertsBehoerde` auf; dort kein `rueckwaerts` mehr.

## Befunde

* **F1 (Klasse 3).** `antrag_zulaessig_grenzen` (Docstring) sagt ohne Vorbehalt, der Antrag am 15. 3. 2031 (Samstag) sei zulässig und der am nächsten Tag unzulässig. Nach `antragRechtzeitigW` ist der 15. 3. jetzt `offen`. `antragZulaessig` selbst nennt die Lesart, der Satz nicht. Vorschlag: im Docstring »Lesart ‚keine Wirkung‘ des freien Tags« ergänzen, wie bei `fenster_grenzen`.
* **N1 (Klasse 4, schon vorher).** Ende 30.6.2031: `antragRechtzeitigW` gibt für 29., 30. und 31.3. `ja`. Liest man die Rückrechnung nach der Tageszahl (30.3., Sonntag), wären 29. und 30.3. `offen` und der 31.3. verspätet. Der Kopf nennt die Vorwärtsrechnung als Lesart mit Abweichung an Monatsenden, ein Beispiel dazu fehlt, und `antragRechtzeitigW` trägt die zweite Zählweise nicht.
* **N2 (Klasse 4, schon vorher).** Der Kopf sagt, ein Hinausschieben auf den nächsten Werktag gebe es »nie«. Art 1 Abs 1 letzter Satz EuFrÜb nimmt nur das Übereinkommen aus; zu § 33 Abs 2 AVG trägt allein das Zweckargument (Lesart, nicht entschieden). »nach der Lesart des Modells nicht« wäre genauer.

Kein Befund der Klassen 1 oder 2. Kein voller Gate-Lauf in diesem Review.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| F1 (Klasse 3) | Docstring von `antrag_zulaessig_grenzen` nennt die Lesart ‚keine Wirkung‘ und das `offen` am Samstag. |
| N1 (Klasse 4) | Unverändert: Die Vorwärtsrechnung an Monatsenden bestand schon vorher und steht im Dateikopf als Lesart. |
| N2 (Klasse 4) | Dateikopf: »nach der Lesart des Modells … nicht« statt »nie«. |
