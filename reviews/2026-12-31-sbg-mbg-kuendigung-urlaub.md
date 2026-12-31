# Review: Salzburger MBG, Kündigung und Erholungsurlaub (31. 12. 2026)

Geprüft gegen die RIS-Texte (Gesetzesnummer 20000806), offline. Keine Rechtsauskunft.

## Eigene Antworten (vor Lektüre der Module)

* (a) „ein Dienstverhältnis, das ununterbrochen zwei Jahre gedauert hat, nur schriftlich und mit Angabe des Grundes“ (§ 26 Abs 1): formfrei und ohne Grund nach § 26 nur unter 24 Monaten. Daneben: befristet nur bei vereinbarter Kündigungsmöglichkeit (§ 24 Abs 1 Z 8), Probe jederzeit (§ 24 Abs 2), Schutz nach MSchG/VKG (§ 26 Abs 5, § 211).
* (b) § 27: 6 Monate 2 Wochen; 1 Jahr 1 Monat; 2 und 3 Jahre 2 Monate; 5 Jahre 3; 10 Jahre 4; 15 und 20 Jahre 5 Monate. Beginn 1. 5. 2020, Zugang 15. 10. 2024: 2 Monate, Ende 31. 12. 2024.
* (c) § 74 Abs 2: geb. 15. 9. 1983: 2025 200, 2026 220, 2027 240 Stunden; geb. 15. 3. 1983: 2026 240 (Vollbeschäftigung; § 75, § 76 und Wahrungsklausel § 221 Abs 7 vorbehalten).
* (d) § 79 Abs 1 „nicht bis zum 31. Dezember des dem Urlaubsjahr folgenden Kalenderjahres verbraucht“: am 31. 12. 2027 noch nicht, am 1. 1. 2028 verfallen, außer Abs 2 bis 4.
* (e) Beginn 1. 5. 2020: sechs Monate ab 1. 11. 2020 (31. 10. noch 1 Woche), zwei Jahre ab 1. 5. 2022 (30. 4. noch 1 Monat).

## Befunde

1. **Klasse 1**, `SbgMBG/Kuendigung.lean`, `kuendigungsende` (`kuendigungsende_beispiel`, Kopf „Ende der Frist“). § 27: „mit dem Ablauf einer Kalenderwoche … zu enden“. `endeWochen` rechnet beide Lesarten von „einer Woche“, also die alte Fassung. Zugang Mo 2. 9. 2024 ergibt `offen` 9. 9. (Montag, kein Ablauf einer Kalenderwoche) bis 15. 9.; richtig ist fest 15. 9.
   Behebung: ab 1. 8. 2024 `Ende.am` des Sonntags; `endeWochen` passt nur zur Fassung davor.
2. **Klasse 1**, `Kuendigung.lean`, `dauerBeginn`. § 174 Abs 10: „Dienstzeiten … sind … der Dauer des Dienstverhältnisses … zuzurechnen“. Das Modell setzt den Beginn auf den Beginn der Vorzeit und zählt so auch die Lücke als Dienstzeit. Beispiel: Vorzeit 1. 1. bis 31. 12. 2020, Aufnahme 10. 2. 2021, Zugang 1. 1. 2022: Modell 2 Monate, tatsächlich rund 22,7 Monate Dienstzeit, also 1 Monat.
   Behebung: nur die Dauer der Vorzeit addieren.
3. **Klasse 1**, `Kuendigung.lean`, `zurechenbar` (`vorzeit_sechs_wochen`). „nicht mehr als sechs Wochen verstrichen sind“. Ist `ende` der letzte Diensttag (Ende 1. 3., Aufnahme 13. 4. 2020), sind genau 42 Tage verstrichen (2. 3. bis 12. 4.); das Modell sagt `false` (`toTag`-Differenz 43 > 42).
   Behebung: Differenz ≤ 43, oder `ende` anders definieren und die Lesart nennen.
4. **Klasse 1**, `SbgMBG/Urlaub.lean`, `stunden`. § 221 Abs 7: Wer bis 1. 1. 2016 Ansprüche nach altem § 74 erworben hat, dem „bleibt das erhöhte Urlaubsausmaß auch … gewahrt“ (216 oder 240 Stunden). Das Modell gibt solchen Altbediensteten ab 2016 `some 200`, ohne Hinweis (auch nicht unter „Nicht modelliert“; dazu § 219 Abs 4).
   Behebung: Eingabe für das gewahrte Ausmaß oder `none` bei Eintritt vor 2016, mindestens die ausdrückliche Annahme.
5. **Klasse 2**, `Kuendigung.lean`, `formOk`, `kuendigungsfrist`, `kuendigungsende`. § 24 Abs 2: „Ein Dienstverhältnis auf Probe kann von jedem Vertragsteil jederzeit gelöst werden“; § 24 Abs 1 Z 8: befristet nur „wenn eine Kündigungsmöglichkeit vereinbart wurde“. Weder Eingabe noch Annahme; in der Probezeit liefert das Modell 1 Woche Frist.
   Behebung: als Annahme (unbefristet bzw. Kündigung vereinbart, keine Probe) im Kopf und in `Fragen/MagistratsBedienstete.lean` nennen oder als Eingabe führen.
6. **Klasse 2**, `Kuendigung.lean` Kopf „Geltungsbeginn“ gegen `zurechenbar`/`dauerBeginn`. Der Kopf sagt, für Dienstverhältnisse vor dem 1. 3. 2020 gebe das Modell „keine Aussage“; der Code hat keine Datumsgrenze und rechnet auch dort. Ebenso rechnet `kuendigungsfrist` vor September 2012, obwohl der Kopf `offen` ankündigt.
7. **Klasse 2**, `Urlaub.lean`, `eintrittsStunden`. § 74 Abs 3 lautete bis 30. 11. 2025 (`LSB40017894`) zusätzlich: „Hat das Dienstverhältnis in diesem Kalenderjahr ununterbrochen sechs Monate gedauert, gebührt der volle Erholungsurlaub.“ Die Funktion hat kein Jahr und kürzt auch Eintritte davor. Der Kopf sagt nur „nicht gelesen“.
   Behebung: Jahr/Stichtag als Eingabe (davor `none`) oder Satz 2 modellieren.
8. **Klasse 2**, beide Modulköpfe. „§ 1 Abs 1 erfasst alle Bediensteten“ lässt § 1 Abs 3 weg: Theaterarbeitsgesetz, Hausbesorger, Bauarbeiter, Lehrlinge und Praktikanten sind ausgenommen. Ausnahme nennen, auch in den Fragen.
9. **Klasse 3**, `Fragen/MagistratsBedienstete.lean`, `frage_sbg_urlaub_220`. Die Antwort setzt Vollbeschäftigung voraus (§ 74 Abs 2), dazu keine Erhöhung nach § 75; die Frage nennt das nicht.
10. **Klasse 3**, `Urlaub.lean`, `stunden`. Doc-Kommentar ohne Hinweis, dass im Eintrittsjahr Abs 3 vorgeht.
11. **Klasse 3**, `Urlaub.lean`, `Rundung.jeMonat`. Bei 12 Monaten und 200 Stunden ergibt sie 204, mehr als das Jahresausmaß (§ 74 Abs 3 „ein Zwölftel“ je Monat); das spricht gegen die Lesart und sollte dort stehen.
12. **Klasse 3**, `Kuendigung.lean`, `kuendigungsende`. Vor dem 1. 8. 2024 `none` auch für Monatsfristen, obwohl deren Ende („eines Kalendermonats“) gleich lautete (`LSB40013795`).
13. **Klasse 4**, `Kuendigung.lean`, `vorzeit_verlaengert_stufe`. Doc: „sind es 24 Monate“; das Modell zählt 1. 1. 2020 bis 1. 6. 2023, also 41 Monate.
14. **Klasse 4**, `Kuendigung.lean` Kopf. Unterabschnitt „§ 21 bis § 30“: § 30 eröffnet den 3. Unterabschnitt (Betriebsübergang); richtig § 21 bis § 29.
15. **Klasse 4**, `Kuendigung.lean`, `formOk_nein_nach_zwei_jahren`. „Wer nach zwei Jahren kündigt“: § 26 Abs 1 bindet nur „die Stadt“, nicht die Vertragsbediensteten.

Befunde: 15 (Klasse 1: 4, Klasse 2: 4, Klasse 3: 4, Klasse 4: 3)

## Erledigung

| Befund | Was geschehen ist |
| --- | --- |
| 1 (Ende Wochenfrist, `kuendigungsende`) | Nicht geändert. Der Kalenderwoche-Begriff der Grundlage (`endeWochen`) ist als Spanne zwischen zwei Tagen geführt; ob das Ende fest der Sonntag ist, bleibt eine offene Lesart und steht im Kopf unter „Lesarten“. Offen für den Autor. |
| 2 (`dauerBeginn`, Lücke als Dienstzeit) | Behoben: `vollendetMit` addiert die vollen Monate der Vorzeit (Eingabe `vollerMonate`) und die des laufenden Dienstverhältnisses; die Lücke zählt nicht. `dauerBeginn` entfällt. |
| 3 (Lücke 42 oder 43 Tage) | Behoben: Prüfung der Differenz höchstens 43 (Tage zwischen Ende und Aufnahme höchstens 42). `vorzeit_sechs_wochen` prüft 12., 13. und 14. April 2020. |
| 4 (altes Recht, Urlaub 216/240) | Behoben als Übergangseingabe: `stunden geb jahr altanspruch` antwortet `none`, wenn `altanspruch`. Korrektur der Quelle: die Vorschrift ist § 219 Abs 4 Satz 2 (nicht § 221 Abs 7). |
| 5 (Probe, Befristung) | Als Annahme im Kopf und in den Fragen genannt (unbefristet, außerhalb der Probe); nicht umgesetzt. |
| 6 (Geltungsbeginn gegen den Code) | Der Kopf ist korrigiert: Der Code prüft kein Datum für die Vorzeit; das Ergebnis dafür ist vor 1. März 2020 nicht verlässlich. Für Zugänge vor dem 1. September 2012 steht im Kopf, dass das Modell rechnet und nicht verlässlich ist. Die Datumsgrenze im Code bleibt aus. |
| 7 (§ 74 Abs 3 Satz 2, sechs Monate bis 30. November 2025) | Im Kopf unter „Fassung“ und in den Befunden genannt; nicht modelliert. Vor 1. Dezember 2025 gibt das Modell für Eintritte keine Aussage. |
| 8 (§ 1 Abs 3) | Behoben im Kopf beider Module (Ausnahmen genannt; nicht im Modell geprüft). |
| 9 (Vollbeschäftigung in der Frage) | Behoben: Frage nennt die Vollbeschäftigung und den Ausschluss der Erhöhung nach § 75. |
| 10 (Vorrang Abs 3 im Doc von `stunden`) | Nicht geändert: der Eintritt ist in `eintrittsStunden` gesondert geführt; der Hinweis steht im Kopf. |
| 11 (Rundung je Monat über dem Jahresausmaß) | Hinweis im Kopf unter „Geltungsbeginn“ (204 statt 200 bei zwölf Monaten); die Lesart bleibt zur Wahl. |
| 12 (Monatsfrist vor 2024 `none`) | Behoben: Monatsende ab 1. September 2012 (Wortlaut unverändert); `kuendigungsende_monat_vor_2024` prüft den Fall. |
| 13 (Doc „24 Monate“) | Behoben: Doc nennt 23 volle Monate der Vorzeit und 40 Monate in der Summe. |
| 14 (Unterabschnitt „§ 21 bis § 30“) | Behoben: „§ 21 bis § 29“. |
| 15 („Wer nach zwei Jahren kündigt“) | Behoben: der Satz spricht von der Stadt als Kündigender. |
