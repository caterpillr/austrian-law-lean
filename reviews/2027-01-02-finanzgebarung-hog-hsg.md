# Review: Haftungsobergrenzen Burgenland und Salzburg, Bgld. Haushaltsstabilitätsgesetz

Unabhängige Gegenprüfung vom 2. Jänner 2027: zuerst die Gesetzestexte, dann die Lean-Module. Geändert wurde nur diese Datei.

## Befunde

### Klasse 1 (falsche Antwort im echten Fall)

1. `SbgGHOG.wahrscheinlichInAnspruch` und Satz `sbgghog_wahrscheinlich_nach_frueherer_inanspruchnahme`: Die burgenländische Regel („bereits einmal“) wurde übernommen. Salzburg § 4 Abs 2 Satz 1 sagt „insbesondere bei Inanspruchnahme in der Vergangenheit häufig und über einen längeren Zeitraum“. Eine einmalige Inanspruchnahme gibt hier nicht `ja`. Auch der Docstring („Beispiel im Gesetz nicht genannt“) ist falsch.
2. `einhaltung` und `hogBetrag` (Bgld und Sbg): `offen`, sobald 75 % kein ganzer Cent sind (drei von vier Bemessungen). Der Vergleich braucht keine Rundung: `4 * summe ≤ 3 * bemessung`. Summe 0 bei Bemessung 10 ist klar eingehalten. Die Sätze `…_offen_ohne_ganzen_cent` und der Bgld-Befund „nie nein und nie ja“ halten den Fehler fest.
3. `reduktionspflichtig` (beide): „und sonstige Passivüberschreitungen“ (§ 5 Abs 2 Satz 1) fehlt. Sinkt nur die Bemessung und damit die Obergrenze, ist das keine Überschreitung; das Modell verlangt trotzdem die Rückführung.
4. `einhaltung` (beide): gibt `nein` auch bei Überschreitungen durch Umklassifizierung oder passiv, die nach § 5 Abs 2 nicht als Überschreitung gelten. Es fehlt die Eingabe oder wenigstens der Vorbehalt im Docstring.
5. `neuvergabeZulaessig` (beide): § 5 Abs 2 Satz 3 fehlt (20-%-Regel bei Umklassifizierung und Passivüberschreitung nicht anzuwenden). `neuvergabeZulaessig 100 50 = false` ist in diesem Fall falsch.
6. `BgldHStG.saldo3`: Ein Überschuss gibt `nein`. § 4 Abs 2 sagt nur „ausgeglichen“; `saldo1` 2026 lässt denselben Fall zu Recht `offen`. Auch hier `offen`.
7. `BgldHStG.schuldenhoechstgrenze`: kein Jahr. Für 2025 kommt `ja`/`nein`, obwohl das Gesetz erst 2026 gilt; der Kopf behauptet „Vor 2026 antworten die Funktionen mit `none`“.
8. `BgldHStG.schuldenhoechstgrenze`: § 7 Abs 3 verlangt ab 31. Dezember 2028 dauerhaft ein Unterschreiten. Genau 600 Mio Euro geben auch dann `ja`. Datum und strenge Grenze sind keine Wertung; die Begründung bei `@nicht-modelliert p7/abs3` trägt nicht. Ob Abs 3 eine frühere Überschreitung duldet, bleibt offen; der Kopf („gilt von Anfang an“) entscheidet das.
9. `BgldHStG.saldo1` ab 2027: Saldo 0 ohne Bezugsgröße gibt `offen`. Null ist kein Überschuss; richtig ist `nein` (höchstens bei Bezugsgröße 0 strittig, dort gibt das Modell `ja`).

### Klasse 2 (irreführende Formulierung oder fehlende Ausnahme)

10. `BgldGHOG.zulaessig`: § 4 Abs 1 nennt nur notwendige Bedingungen („nur … wenn“). `ja` heißt „zulässig“, obwohl die Obergrenze (§ 2 Abs 1) nicht geprüft ist. Ergebnis umbenennen oder den Vorbehalt nennen.
11. `Fragen.frage_befristung_sbg`: Das „Nein“ ist zu weit. § 4 Abs 1 Z 1 verweist auch auf „die sonst für Haftungen geltenden Bestimmungen“, die eine Befristung verlangen könnten. `zulaessig ja ja = ja` beweist die Antwort nicht. Dasselbe gilt für den Sbg-Kopf und den ersten Befund.
12. `Fragen.frage_umklassifizierung_bgld`: Es fehlt, dass nach § 5 Abs 2 Satz 2 eine Reduktion unter die Obergrenze binnen angemessener Frist anzustreben ist.
13. `Fragen.frage_schulden_bgld` und Kopf BgldHStG: § 7 Abs 2 nimmt die „laufenden betrieblichen Zuwendungen“ von der Ausnahme aus. Dieser Vorbehalt fehlt in Frage, Kopf und Docstring.
14. `neuvergabeZulaessig`: Die Funktion kennt den Stand zur Obergrenze nicht. Dass `verringerungCent` nur der Teil bis zum Erreichen ist und die Regel darunter nicht gilt, steht nicht am Docstring.
15. Kopf BgldGHOG, „Nicht modelliert“: Die „Verordnung über die Hegeringe“ hat mit Haftungsobergrenzen erkennbar nichts zu tun (offenbar ein Suchartefakt); streichen.
16. Kopf SbgGHOG, Lesart zu § 8 Abs 3 Z 1: „Verantwortungsbereich der Gemeinde“; der Text sagt „der Gemeinden“ (Summe aller Gemeinden).

### Klasse 3 (Kleinigkeiten)

17. Satznummern in „Nicht modelliert“: Bgld § 4 Abs 2 Planung ist Satz 2, nicht Satz 3; „angemessenes Verhältnis“ steht nur in Salzburg. Sbg: „Satz 3“ als modelliert ist falsch (das Beispiel steht in Satz 1), Einzelbeurteilung und fünf Jahre sind Satz 4 und 6.
18. Kopf BgldGHOG: „§ 4 Abs 1 Z 1 Satz 2“ gibt es nicht; der Nachweis ist modelliert, steht aber unter „Nicht modelliert“.
19. `BgldGHOG.wahrscheinlichInAnspruch`: „für den jeweiligen Rechtsträger“ fehlt (es genügt irgendeine frühere Haftung für ihn).
20. `SbgGHOG.zulaessig_nein_bei_nein`: Docstring „Ohne Maßgabe-Wertung“ klingt nach `offen`; gemeint ist „Maßgabe verneint“. Der Kopf sagt „als Eingabe `offen`“, es gibt aber keine Voreinstellung.
21. `Fragen.frage_ueberschuss_2027_bgld`: „Darf … ausweisen?“ sollte „Genügt …?“ heißen.
22. Befund SbgGHOG „Wer eine Haftung aus dem Burgenland auf Salzburg übertragen will, muss das ändern“ ist unverständlich. Befund BgldHStG „wenn der Überschuss ausgenommen ist“: gemeint ist der übersteigende Betrag.
23. `reduktionspflichtig` und `positionenPflicht` haben keinen Geltungsbeginn (2019 bzw. 2018).

## Geprüft ohne Befund

- 75/100 als Formel, Cent genau an und über der Grenze (bei durch 4 teilbarer Bemessung), Richtung `≤`.
- Geltungsjahre in `einhaltung`: Bgld ab 2019, Sbg ab 2018; `saldo1` ab 2026 bzw. 2027, `saldo3` ab 2028.
- 20 % als Höchstmaß (`5 * neu ≤ Verringerung`), Sätze `…_neuvergabe_iff` und `…_grenze`.
- Bgld § 4 Abs 1: Befristung, Betrag, Interesse und Nachweis kumulativ; `frage_befristung_bgld` folgt aus dem Text.
- Sbg § 4 Abs 1: beide Ziffern kumulativ. § 8 Abs 3 Z 3: § 3 Abs 2 und 6.
- `saldo1` 2026 (null, Fehlbetrag, Überschuss), 5-%-Grenze 2027, 600 Mio Euro und ein Cent darüber, Abzug nach § 7 Abs 2.
- `frage_fehlbetrag_2026_bgld`, `frage_geltung_bgld`.

## Erledigung

Das Paket wurde um das Burgenländische Haushaltsstabilitätsgesetz (20001559) verkleinert: Es liegt nicht mehr auf dem Branch
(Befunde 6 bis 9 und 13 entfallen damit). Die zwei Haftungsobergrenzen-Module und die Fragen wurden neu geschrieben.

| Nr | Erledigung |
| --- | --- |
| 1 | behoben: `SbgGHOG.wahrscheinlichInAnspruch` entfernt; § 4 Abs 2 steht unter „Nicht modelliert“ |
| 2 | behoben: `einhaltung` vergleicht exakt 4 · Summe ≤ 3 · Bemessung; ohne Rundung; Satz `einhaltung_sieben_acht` |
| 3 | behoben: `reduktionspflichtig` nimmt die sonstige Passivüberschreitung auf (Kopf, Docstring) |
| 4 | als Lesart dokumentiert: der Aufrufer übergibt die Summe ohne die Effekte des § 5 Abs 2 |
| 5 | dokumentiert: Satz 3 (20-%-Regel bei Umklassifizierung nicht anzuwenden) im Kopf und im Docstring |
| 6–9, 13 | entfallen mit dem Haushaltsstabilitätsgesetz (nicht auf diesem Branch) |
| 10 | behoben: `zulaessig` prüft nur § 4 Abs 1, nicht die Obergrenze (Docstring und Befund) |
| 11 | behoben: Frage und Docstring nur „nicht als Voraussetzung genannt“ |
| 12 | Kopf: Anstrebenspflicht (§ 5 Abs 2 Satz 2) unter „Nicht modelliert“ |
| 14 | behoben: Docstring sagt, dass die Verringerung nur bis zum Erreichen der Obergrenze zählt |
| 15 | Hegeringe-Verordnung bleibt als Z10-Hinweis genannt, ausdrücklich ungelesen |
| 16 | behoben: „der Gemeinden“ in § 8 Abs 3 Z 1 |
| 17, 18 | behoben: Nicht-modelliert-Liste korrigiert (§ 4 Abs 1 Z 1, kein „Satz 2“) |
| 19 | behoben: Wortlaut „für den jeweiligen Rechtsträger“ im Docstring |
| 20 | behoben: „Ohne Maßgabe“; keine Voreinstellung behauptet |
| 21 | behoben: Frage umformuliert |
| 22 | behoben: Befund zu Salzburg neu formuliert |
| 23 | offen: Geltungsbeginn für `reduktionspflichtig` und `positionenPflicht` nicht gesondert angegeben (die Übergangsregel steht in `positionenPflicht`) |
