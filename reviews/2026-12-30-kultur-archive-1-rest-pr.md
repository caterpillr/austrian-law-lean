# Review: K-LMG, K-KulturFG, KuKuFöG 2005 (30. 12. 2026)

Stand: nur gelesen, nicht gebaut. Die Fragen wurden zuerst blind aus dem Gesetzestext beantwortet; Abweichungen: Funde 2, 4 und 5.
Pfade relativ zu `AustrianLawLean/`. Klasse 1 (verdrehte Ungleichung, Rundung): kein Fund.

## Klasse 2: sachliche Widersprüche

1. `KLMG/Museum.lean:194-204` `rahmenzielDauerZulaessig`: Text § 15 Abs 5: „höchstens fünf Jahren, jedoch längstens bis zum Ende der Funktionsdauer eines Geschäftsführers“. Der Docstring nennt beide Grenzen, die Funktion prüft nur die fünf Jahre (`true` auch nach Ende der Funktionsdauer).
   Fix: `funktionsende : Datum` als Eingabe und mitprüfen. Zugleich Z. 299: 1. 1. 2026 bis 1. 1. 2031 als sicheres `true` legt eine offene Zählweise fest; Jahrestag offen lassen.
2. `StmkKuKuFG/Foerderung.lean:119-121` (auch Z. 33-35, `Fragen/Kultur.lean:21-22`): `offen` bis Ende + 3 Tage, „weil ein Wochenende oder Feiertag das Ende verschieben kann“. Der 8. 6. 2026 ist ein Montag, nichts verschiebt ihn; 9. bis 11. 6. sind `nein`.
   Umgekehrt Ende Do 25. 12. 2031: nächster Werktag ist Mo 29. 12. (+4), das Modell sagt `nein`. Fix: `offen` nur, wenn das Ende Samstag, Sonntag oder Feiertag ist, und bis zum nächsten Werktag (Kalender aus `Grundlagen/Fristende.lean`); Frage und Beispiele anpassen.
3. `KLMG/Museum.lean:12-13, 72` und `:252`: Anl. 1 Abs 8 fehlt. §§ 24a bis 24d, § 37 Abs 1 bis 6 und alle Kuratoriumsbestimmungen gelten erst „mit Beginn der XXXII. Gesetzgebungsperiode“, nicht ab 1. 1. 2018; bis dahin gilt § 37 alt.
   Das Modul behauptet 2018-01-01 für § 37 und rechnet § 24a Abs 3 Z 15 ohne Vorbehalt. Fix: Stichtag nennen (mit Quelle) oder diese Teile davor `offen`; Anl. 1 im Kopf anführen.
4. `KKFG/Foerderung.lean:52-55, 118-123`, `Fragen/Kultur.lean:49-50`: § 4 Abs 2 erlaubt ausdrücklich, bei mehreren Hochbauvorhaben in zeitlichem Zusammenhang den Hundertsatz bei einem Vorhaben zu unterschreiten. Das ist Gesetzestext, weder „offen“ noch „eine Lesart, die das Modell nicht erlaubt“.
   Das Modell gibt dennoch fest `mindestens` 1 v. H. Fix: Eingabe „mehrere Vorhaben in zeitlichem Zusammenhang“ (dann `offen`); Antwort „grundsätzlich ja, Ausnahme Umschichtung“.
5. `KKFG/Foerderung.lean:74-75`: Anl. 1 Abs 2 ist eine Übergangsbestimmung einer Novelle („Art. I Z 3 und 4 … dieses Gesetzes“), nicht das Inkrafttreten des Gesetzes 2001; Anl. 1 nennt zudem „an dem der Kundmachung folgenden Tag“ und „Monatsersten“ für verschiedene Novellen.
   Fix: als Novellenbestimmungen bezeichnen oder streichen.
6. `KLMG/Museum.lean:58-59` gegen `:206-215`: Kopf sagt, § 17 Abs 4 sei „Nicht gerechnet“, `stellvertretungFrist` rechnet ihn und trägt `@key`. Ebenso `:56` („§ 14a bis § 15a“ nicht modelliert) gegen `@key p15/abs5`. Fix: Kopf berichtigen.
7. `StmkKuKuFG/Foerderung.lean:10-11, 65-67, 80`: „Fassung ab 2017 nicht verglichen“, „wird mit dem RIS-Vergleich geprüft“. Die gespeicherte Fassung `LST40020678` (1. 1. 2017 bis 26. 2. 2026) hat Abs 7 wortgleich; geändert wurde Abs 5 Z 3.
   Fix: Vergleich eintragen, `gilt_ab_frist` auf 2017-01-01, Beispiel Z. 174 anpassen.

## Klasse 3: überzogen oder nicht gedeckt

8. `KLMG/Museum.lean:40` („nur mit einer begründeten Verlängerung zulässig“) und `Fragen/Kultur.lean:59` („Ohne Verlängerung … auf ein Jahr begrenzt“): falsch ohne Vorbehalt des Abs 4 (vgl. `beispielAbs4`: 60 Monate, keine Verlängerung). Fix: „außer im Fall des Abs 4“ ergänzen.
9. `KLMG/Museum.lean:105`: „andere museale Einrichtung im Inland, in der EU oder im EWR“. Der Text § 8 Abs 4 („… und andere museale Einrichtungen“) bindet die anderen Einrichtungen nicht eindeutig an diesen Raum. Fix: als offene Lesart führen (`Wertung`) oder benennen.
10. `KKFG/Foerderung.lean:56, 96`: Förderfälle nach § 4 Abs 4 ergeben `nichtAnwendbar`, obwohl das Land die Grundsätze des Abs 2 binden muss; „(offen)“ steht nur im Kopf. „Kein Hochbau (Eingabe)“: ein solches Feld gibt es nicht, ein Tiefbau bekäme `mindestens`.
    Fix: Felder `hochbau` und `gefoerdert` (dann eigener Ausgang). Feld Z. 110 und Kopf Z. 21 verkürzen Abs 5: es fehlen „oder die das Land betreibt“, „Anstalten und sonstige Einrichtungen“ und die Verwaltung durch von Landesorganen Bestellte.

## Klasse 4: kleinere Unschärfen

11. Falsche Satznummern: Stmk Z. 84, 86, 106 (Frist ist Abs 7 Satz 3, Einreichtermin Satz 4); Z. 145-148: Vier-Wochen-Frist ist § 6 Abs 3 Satz 3, nicht Satz 2 (`@key` falsch, Satz 2 bleibt ohne Zuordnung). KKFG Z. 117: Mindestbetrag ist Satz 3.
12. Stmk `expertenFrist`: der Text nennt keinen Fristbeginn; „ab Übertragung“ als Lesart kennzeichnen. Stmk Z. 55: „Inkrafttreten 2005-12-01 steht im Kopf“, dort steht es nicht.
13. KKFG Z. 36 und 185 („letzter Tag ist der Tag vor dem Jahrestag“) widersprechen dem Code (Jahrestag `offen`). Z. 47-48: das Ergebnis heißt `unrundet`, nicht `none`. Z. 59-60: „zählt nur, dass die Preise … vergeben werden“, nichts davon ist modelliert.
14. KKFG `antragRechtzeitig`: Feiertage fehlen (Einfuhr 1. 4.: Fristtag 1. 1. gibt `ja`); die COVID-Ausnahme Z. 178-179 steht nicht im Kopf.
15. KLMG Z. 179: Funktionsdauer in ganzen Jahren; 5 Jahre 6 Monate sind nicht darstellbar. In Monaten (≤ 60). Z. 72: „Davor `nichtGeregelt` bzw. `offen`“ gilt nicht für die Datumsfunktionen (`auskunftSpaetestens` u. a. ohne Stichtag).
16. `@key` auf ganzen Absätzen, wo nur ein Satz oder eine Ziffer modelliert ist (p5/abs7, p4/abs2, p37/abs5, p24a/abs3, p29/abs1): Schlüssel verengen, Rest `@nicht-modelliert`.
17. Alle drei Module haben keinen Satz (`theorem`), nur `example`; AGENTS.md 2 verlangt mindestens einen nicht-trivialen (etwa Grenze 36.500 Euro allgemein). Kopfzeilen verweisen auf `state/topics/kultur-archive-1/`, das nicht im Repository liegt: streichen.

## Erledigung

1. Behoben: `funktionsende` ist Eingabe, am Jahrestag `offen`.
2. Behoben: `offen` nur nach einem freien Ende (Wochenende, Feiertag, Karfreitag, 24. Dezember), bis zum nächsten Werktag.
3. Behoben: Anl. 1 Abs 8 zitiert; § 37 Abs 5 und Kuratoriumsbericht nur mit der Eingabe `periodeBegonnen` (Tag nicht belegt).
4. Behoben: `mehrereVorhaben` führt zu `umschichtbar`.
5. Behoben (Kopf).
6. Behoben (Kopf).
7. Behoben: Stichtag 2017-01-01.
8. Behoben (Vorbehalt Abs 4 in Kopf und Frage).
9. Behoben: eigene Eingabe für Einrichtungen außerhalb des Raums, Ergebnis `offen`.
10. Behoben: `traeger`, `hochbau`, eigener Ausgang `foerderbedingung`; Abs 5 vollständig zitiert.
11. bis 13. Behoben. 14. Behoben (freie Tage; COVID-Hinweis im Kopf). 15. Behoben (Monate, Kopf).
16. Behoben für p5/abs7, p4/abs2, p37/abs5, p24a/abs3; p29/abs1 bleibt als Ganzes (Voranschlagfrist).
17. Behoben: je Modul ein Satz; Verweise auf fremde Pfade entfernt.
