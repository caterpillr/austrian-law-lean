# Review: Pflanzenschutzmittel Wien und Salzburg – Ausbildungsbescheinigung, Aufzeichnungen, Beschlagnahme

Geprüft: `WrPSMG/Bescheinigung.lean`, `WrPSMG/Aufzeichnungen.lean`, `WrPSMG/Massnahmen.lean`, `SbgPSMG/Bescheinigung.lean`, `SbgPSMG/Aufzeichnungen.lean`, `Fragen/PflanzenschutzBescheinigung.lean`, die Änderungen in den beiden `Verwendung.lean` und das Prüfblatt. Zuerst Fragen und Grenztage aus den Gesetzestexten selbst beantwortet, dann verglichen. Für die Durchführungsverordnungen (EU) 2023/564 und 2025/2203 wurde CELLAR (`tools/cellar.py`) gelesen. Kein Build, kein Gate.

Die Antworten auf die übrigen Fragen (keine Verlängerung ohne Kurs, Lichtbildausweis, alte Ausbildung offen, Beschlagnahme am 30. Juni erloschen, Salzburger Verlängerung ohne Fortbildung, zwei Strafen, Spritztagebuch 2026, 30. Jänner in Salzburg) stimmen mit der eigenen Lösung überein.

## Klasse 1 (falsches Ergebnis)

1. `WrPSMG.Aufzeichnungen.umgewandeltRechtzeitig`, `frage_wien_psm_papier_2028`: Umwandlung am 31. Jänner 2029 ergibt `ja`. Art 3 Abs 3 der Durchführungsverordnung (EU) 2023/564 erlaubt längere Fristen als 30 Tage nur, „sofern alle Aufzeichnungen vor dem 31. Januar des auf das Jahr der Verwendung des Pflanzenschutzmittels folgenden Jahres in dem vorgeschriebenen elektronischen Format vorliegen“. Die Verordnung gilt unmittelbar, und § 5 Abs 2 ordnet selbst an, ihre Anforderungen ab 1. Jänner 2026 einzuhalten. Der Landeswortlaut ‚spätestens bis zum 31. Jänner‘ steht dazu in Spannung. Vorschlag: für den 31. Jänner höchstens `offen`, ein Eintrag unter `## Spannungen` (Unionsrecht), Antwort der Frage „spätestens am 30. Jänner übertragen; ob der 31. reicht, ist offen“. Der Vergleichssatz im Kopf (‚Steiermark und Salzburg lassen nur bis zum 30. Jänner Zeit‘) ist mitzuziehen.

2. `WrPSMG.Aufzeichnungen.aufzubewahren`: nach dem dritten Jahrestag der Eintragung `nein`. § 10b Abs 1 Z 3 nennt „die für die Kontrolle und für Zwecke der Rückverfolgbarkeit maßgebenden Unterlagen, wie beispielsweise Geschäftsaufzeichnungen, Lieferscheine, Rechnungen und Werbematerialien“, und Abs 3 verlangt: „Die im Abs. 1 Z 3 aufgezählten schriftlichen Unterlagen sind für die Dauer von sieben Jahren aufzubewahren.“ Ob die Aufzeichnungen nach § 5 Abs 2 darunter fallen, liegt nahe, ist aber nicht ausdrücklich gesagt (§ 10 Abs 4 Z 3 nennt die Spritztagebücher neben den Unterlagen). Das Modell, der Kopf und das Prüfblatt erwähnen die Regel nicht. Beispiel: Anwendung 1. 12. 2026, Tag 1. 1. 2031: `nein`. Vorschlag: zwischen drei und sieben Jahren `offen`, Lesart im Kopf, Hinweis in der Antwort zur Frage 2028. Dort ist auch ‚danach‘ zu streichen: Die drei Jahre rechnet das Modell nicht ab der Umwandlung.

3. `WrPSMG.Bescheinigung.Verlaengerung.kursErfuellt`: Ein Kurs nach dem Antragstag ergibt `nein` (Beispiel: Antrag 3. 5. 2027, Kurs 1. 6. 2027, Ablauf 30. 6. 2027). § 9e Abs 5 verlangt nur, dass der Kurs „innerhalb der letzten zwei Jahre vor Ablauf“ absolviert und die Teilnahme nachgewiesen ist. Er sagt nicht, dass er vor dem Antrag liegen muss; der Nachweis kann im laufenden Verfahren nachkommen. Anders Salzburg § 6 Abs 5 (‚vor dem Zeitpunkt der Antragstellung‘). Vorschlag: `offen`, wenn der Kurs nach dem Antrag, aber im Fenster liegt; `nein` nur außerhalb des Fensters.

4. `SbgPSMG.Bescheinigung.Antrag.verlaengern`: Endet die Gültigkeit an einem Samstag (27. 2. 2027), ergibt der Antrag am Montag, 1. 3. 2027, `ja` (`GrundverkehrFrist.antragsfrist` verschiebt nach beiden Regeln). § 6 Abs 8 verlangt „vor Ablauf ihrer Gültigkeit“, und nach Abs 10 Z 1 ist die Bescheinigung da schon ungültig (`gueltigAm` sagt `false`). Ob § 33 Abs 2 AVG dieses Ende verschiebt, ist eine Lesart, die der Kopf nicht nennt; er sagt nur, der letzte Gültigkeitstag zähle noch, und das Beispiel ‚Verlängern nach Ablauf: nein‘. Vorschlag: Tage nach `ablauf` höchstens `offen`, Lesart nennen, Beispiel mit Samstag.

## Klasse 2 (irreführend)

5. `frage_wien_psm_alte_ausbildung`: Die Antwort zitiert „§ 9e Abs 3“ (Verlässlichkeit). Die Regel zur älteren Ausbildung und zur durchgehenden Tätigkeit steht in § 9e Abs 2 lit b. Außerdem fehlt in der Antwort, dass auch die Verlässlichkeit gegeben sein muss.

6. `WrPSMG.Massnahmen.beschlagnahmeInKraft`: `bescheid` ist laut Doc-Kommentar ‚der Tag, an dem der Magistrat die Beschlagnahme mit Bescheid angeordnet hat‘. Ein Bescheid wirkt erst mit seiner Erlassung (§ 10d Abs 3 ‚ab Erlassung‘). Wer das Unterschriftsdatum 28. 6. eingibt, obwohl erst am 5. 7. zugestellt wird, bekommt `ja`. Vorschlag: ‚Tag der Erlassung (Zustellung oder mündliche Verkündung)‘.

## Klasse 3 (Lücke)

7. `WrPSMG.Bescheinigung.ersetztWiener`: § 9e Abs 8 erfasst nur Bescheinigungen, „welche für berufliche Verwender, nach den im jeweiligen Bundesland im Zeitpunkt der Erlassung des § 9e Abs. 8 des gegenständlichen Gesetzes, in Ausführung des Art. 5 der Richtlinie 2009/128/EG geltenden landesrechtlichen Bestimmungen ausgegeben wurden“. Diese Voraussetzung (statischer Bezug) ist weder Eingabe noch Annahme; das Zitat im Kopf endet unmittelbar davor. Eine nach später geändertem Landesrecht ausgestellte Bescheinigung ergibt `true`. Vorschlag: Eingabe als `Wertung` (etwa ‚nach dem damals geltenden Landesrecht ausgegeben‘) und eine Wortlautfrage im Kopf.

8. `WrPSMG.Aufzeichnungen.umgewandeltRechtzeitig`, Verwendungen ab 2030: `offen` mit der Begründung, § 5 Abs 2 nenne keine Frist. § 5 Abs 2 verweist aber auf die Durchführungsverordnung (EU) 2023/564, deren Art 3 eine Umwandlung binnen 30 Tagen verlangt. Salzburg und Steiermark rechnen diese 30 Tage.

9. `SbgPSMG.Bescheinigung.reicht` (mit `@key p6/abs12`): Die Untersagung nach § 6 Abs 12 letzter Satz fehlt; eine untersagte Bescheinigung eines anderen Landes ergibt `true` (strafbar nach § 26 Abs 1 Z 18). Der Kopf nennt das unter ‚Nicht modelliert‘, die Funktion sagt trotzdem ‚reicht‘. Vorschlag: Eingabe `untersagt` wie in `ersetztWiener`.

10. `WrPSMG.Massnahmen.verfallen`: § 10e Abs 1 Z 2 ist wörtlich und fest verdrahtet, obwohl der Kopf die Gegenlesart für näherliegend hält. Weder der Doc-Kommentar der Funktion nennt die Lesart, noch zeigt ein Satz den Unterschied. Vorschlag: bei gewährleisteter Einhaltung und Missverhältnis `offen`, oder die Lesart am Doc-Kommentar und an einem benannten Beispiel ausweisen.

## Klasse 4 (klein)

11. `nichtAelterAls`: Antrag am 29. 2. 2028, Abschluss am 28. 2. 2022 ergibt ‚nicht älter als sechs Jahre‘ (Klemmung beim Zurückrechnen), obwohl die sechs Jahre am 28. 2. 2028 enden. Dasselbe bei zwei Jahren in Salzburg. Als Lesart nennen oder den Tag `offen` lassen.
12. `SbgPSMG.Bescheinigung.Antrag.verlaengern`: Über `antragsfrist` wirkt das COVID-19-VwBG auf jede Bescheinigung, deren Gültigkeit das Frühjahr 2020 umfasst (Ausstellung 2. 5. 2019, Ablauf 1. 5. 2025, Antrag 2. 6. 2025: `offen`). Der Wiener Kopf sagt, diese Gesetze seien auf solche Zeiträume nicht angewandt; der Salzburger Kopf schweigt. Angleichen.
13. `WrPSMG.Aufzeichnungen`: Unmögliche Eingaben (Eintragung vor der Anwendung) liefern ein Ergebnis, etwa Anwendung 2028, Eintragung 2026: `ja`.

## Prüfblatt

* Zeile ‚9f, 10, 10a, 10b | nicht‘ ist für § 10b falsch (Fund 2).
* § 9d (Abs 3 mit § 9b Abs 2 und 3: anerkannte Weiterbildung, im Modell über die Eingabe `kurs` abgedeckt) und Salzburg § 29 Abs 3, 4 und 7 (abgelaufene Übergänge) nachgelesen: passt.
* Rechtsprechungssuche ‚Pflanzenschutzmittelgesetz Aufzeichnungen Wien‘ (Lvwg) wiederholt: wie angegeben ein Treffer, LVwG Tirol, zum Tiroler Gesetz.

## Erledigung

| Fund | Stand | Was |
|---|---|---|
| 1 | Behoben | 31. Jänner `offen` (Vorgabe in Art 3 Abs 3 nachgelesen), Abschnitt `## Spannungen`, Frage und Kopf angepasst. |
| 2 | Behoben | Zwischen dem dritten Jahrestag der Anwendung und dem siebten der Eintragung `offen`; Lesart im Kopf, Hinweis in der Frage. |
| 3 | Behoben | Kurs nach dem Antrag, aber im Fenster: `offen`. |
| 4 | Behoben | Nach dem Ablauftag höchstens `offen`; Lesart und Gegenlesart im Kopf, Samstagsbeispiel. |
| 5 | Behoben | Antwort nennt § 9e Abs 2 lit b und die Verlässlichkeit. |
| 6 | Behoben | `bescheid` ist der Tag der Erlassung. |
| 7 | Behoben | `ersetztWiener` mit Wertung `nachDamaligemRecht`; Zitat vollständig, Lesart im Kopf. |
| 8 | Behoben | Ab 2030 30 Tage (Art 3 Abs 2), freier Tag `offen`. |
| 9 | Behoben | `reicht` mit Eingabe `untersagt`. |
| 10 | Behoben | Bei möglichem Missverhältnis `offen`. |
| 11 | Benannt | Behandlung des 29. Februar als Lesart in beiden Köpfen. |
| 12 | Angeglichen | Salzburger Kopf nennt die Verlängerung im Frühjahr 2020 (befristetes Ansuchen, anders als die Rückrechnungen); nach Ablauf höchstens `offen`. |
| 13 | Behoben | Eintragung vor der Anwendung: `offen`. |

Die Zeile zu § 10b im Prüfblatt ist berichtigt.
