# Review: Fristen der Berufsanerkennung (Vbg 20000091, Tirol 20000613)
Stand 29. 12. 2026, lokale RIS-Texte, nichts gebaut (Modellwerte aus den Definitionen gelesen/gerechnet).

## Blindrechnung (Schritt 1) und Abgleich
- Vbg § 10: 31. 1. 2026 + 3 M = 30. 4. (Do), 1. 5. verspätet. 29. 2.: 30. 11. 2027 + 3 M = 29. 2. 2028. So: 3. 2. 2026 → 3. 5. (So), 4. 5. nach § 33 Abs 2 AVG noch rechtzeitig (Modell `offen`).
- Tir § 8 Abs 7: 15. 1. 2026 → 15. 5. (Fr), 16. 5. verspätet. § 9 Abs 2: 10. 2. 2026 → 10. 8. (Mo). § 9 Abs 4: 29. 2. 2024 → 29. 2. 2028.
- EBA: 31. 1. 2026 → 28. 2. (Sa; 2. 3. nach § 33 Abs 2; Modell `offen`); 30. 1. 2028 → 29. 2. 2028. § 25 Abs 6: Ablauf 1. 6. 2026 → 22. 6.
- 2020, Entscheidungsfrist 10. 1. → 10. 4.: + 40 Tage + 6 Wochen = 1. 7. 2020 (wie Modell).
- 2020, § 10 Abs 4, Zustellung 6. 3.: bei Unterbrechung nach § 1 Abs 1 COVID-19-VwBG neu ab 1. 5. → 29. 5.; Modell endet 13. 5. (Fund 3).
- Abweichungen: Funde 1–3. Alle anderen Zahlen der Fragen und Beispiele stimmen.

## Funde
### Klasse 1
1. `Fragen/DienstleistungBerufe.lean`, `frage_tirol_ergaenzung`: »Eine Frist für Sie, die Prüfung abzulegen, nennt der Wortlaut nicht.« Falsch: § 9 Abs 4 sagt »… die Ablegung der Ergänzungsprüfung hat innerhalb von vier Jahren nach der Anerkennung … zu erfolgen«. Die Antwort widerspricht sich im nächsten Satz (»durch Ablegung zu erfüllen«, unverständlich).
   Vorschlag: »Ablegen müssen Sie sie innerhalb von vier Jahren (§ 9 Abs 4), bei Anerkennung am 10. 2. 2026 bis 10. 2. 2030 (Sonntag: nach dem Modell auch 11. 2., siehe Fund 2); die sechs Monate binden die Behörde.« Beginn »Offen« ersetzen; `absolvierungRechtzeitig` in den Satz aufnehmen (er beweist bisher nur den ersten Teil der Doppelfrage).
2. `TirEUBAG.absolvierungRechtzeitig` (§ 9 Abs 4): rechnet mit `antragsfrist`. Die Absolvierung eines Lehrgangs oder einer Prüfung ist weder Antrag noch Eingabe bei der Behörde (Zweck des Bausteins laut dessen Kopf). Beispiel: Anerkennung 8. 2. 2022, absolviert Mo 9. 2. 2026 → sicher `ja`, obwohl 8. 2. 2026 ein Sonntag ist und weder Text noch Rechtssatz die Verschiebung dieser Frist anordnen. 2020 greift zudem § 2 Z 1 (verfahrenseinleitende Anträge), der hier nicht passt.
   Vorschlag: `behoerdenfrist`-artig beide Enden rechnen (`endeMitOderOhne`), dazwischen `offen`; Lesart im Docstring nennen.
3. `VbgLDBG.bescheidbegehrenRechtzeitig` (§ 10 Abs 4): `antragsfrist` legt die Frist als verfahrenseinleitenden Antrag fest. Zustellung 6. 3. 2020, Begehren 20. 5. 2020 → `some .nein`; wird § 1 Abs 1 COVID-19-VwBG angewandt (Frist im Behördenverfahren), läuft sie bis 29. 5. Der Baustein sagt selbst, die Einordnung werde nicht entschieden.
   Vorschlag: `antragsfristAnhaengig` mit `neuesEnde` 29. 5. 2020 (1. 5. + 28 Tage). Nur Altfälle 2020.
### Klasse 2
4. `TirEUBAG`, Beispiel zu `ergaenzungspruefungRechtzeitig`: »Die Ergänzungsprüfung … ist bis zum 10. August 2026 abzulegen.« Widerspricht Modulkopf und § 9 Abs 4 (alter Fund 3 nur halb behoben). Vorschlag: »Die Gelegenheit ist bis zum 10. August 2026 zu geben.«
5. `VbgLDBG.ausstellungFiktivVbg`, `TirEUBAG.ausstellungFiktivTir`, `Berufsanerkennung.ausstellungFiktiv`: Die Voraussetzung nennt nur Ausstellung (und Abweisung). § 22 Abs 6 / § 16 Abs 8 verlangen auch, dass die Behörde »auch sonst nicht« nach Abs 3 bzw. Abs 5 lit a/b vorgeht (etwa bedingte Anerkennung). Wer so vorgegangen ist, bekommt `ja` = gilt als ausgestellt. Vorschlag: Voraussetzung in alle drei Docstrings (oder Eingabe `vorgegangen`).
6. `Fragen`, Dateikopf: »ein Ende auf einen freien Tag ist nach § 33 Abs 2 AVG nicht geregelt«. § 33 Abs 2 AVG regelt gerade das; offen ist im Modell nur, ob er für diese Behördenfristen angewandt wird. Parteifristen rechnet das Modell nicht offen. Vorschlag: »Ob § 33 Abs 2 AVG bei Behördenfristen das Ende verschiebt, lässt das Modell offen.«
7. `frage_vorarlberg_fiktion`: »Sieht es sie vor, gilt die Genehmigung am 1. Mai 2026 als erteilt«. Fehlt: mängelfreier Antrag am 31. 1. (§ 10 Abs 3), keine Verlängerung, keine abweichende Frist (Abs 2). Vorschlag: diese drei Bedingungen nennen.
### Klasse 3
8. Kopf `Berufsanerkennung` (»Freier Endtag«): `offen` ist vorsichtig und kein falsches Ergebnis, die Begründung trägt aber nicht: Ra 2018/14/0286 gilt »mangels gegenteiliger gesetzlicher Anordnung« auch für Behördenfristen, also gerade beim Schweigen der Landesgesetze; »Analogie« und »die Landesgesetze sagen es nicht selbst« sind kein Gegenargument. Besser dem Rechtssatz folgen; sonst ehrlich »bewusst noch nicht umgesetzt« (wie PR.md). Ein Abschnitt `## Spannungen` ist nicht nötig (kein Widerspruch Wortlaut/Rechtsprechung).
9. Ebd. »Frühjahr 2020 … zu verlängern … das rechnet«: Der Baustein gibt nur `offen` bis zum spätesten Ende (alter Fund 9).
10. Ebd. »nur der Karfreitag bleibt offen«: auch der 24. Dezember (AVG frei, Art 5 EuFrÜb nicht).
11. `TirEUBAG`, »Nicht modelliert« zu § 17 Abs 3: »nicht zahlenmäßig bestimmt« stimmt ohne Mängelauftrag nicht (§ 15 Abs 2: eine Woche). Ebenso fehlt in Vbg § 25 Abs 6 der Hinweis, dass der Fall ohne Mängelauftrag nicht gerechnet ist (alter Fund 8).
12. Verlängerung nach Feiertag (`ausstellungRechtzeitig`): Einlangen 14. 4. 2026, Monatsende Do 14. 5. (Feiertag), eine Verlängerung: am 29. 5. `nein`; schließt die Verlängerung am verschobenen Ende (15. 5.) an, wäre es rechtzeitig. Offene Lesart im Code entschieden; `hoechstens` vom verschobenen Ende rechnen.
### Klasse 4
13. `entscheidung_vor_inkraft_keine_antwort`, `zweite_verlaengerung_ohne_grund`, `verlaengert_ja_bis_ende`: bloße Entfaltung, nicht so gekennzeichnet; der erste steht in der Modultabelle. Annahmen aller Sätze erfüllbar.
14. `fiktionEingetreten`: Docstring nennt »Voreinstellung `offen`«, die Signatur hat keine. Kopfsatz »Länge … im Gesetz festgelegt, ein Ende … ist es nicht« ist verstümmelt und gilt nicht für § 10 (»angemessen«).
15. PRUEFBLATT Tabelle 4 nennt `anpassungRechtzeitig` (heißt `absolvierungRechtzeitig`).

## PRUEFBLATT, »keine Wirkung« (§ 9, §§ 11–13, § 23 VbgLDBG)
Am Text bestätigt: keine bezifferte Frist oder Rechtsfolge für die modellierten Fristen (§ 9 nur »so schnell wie möglich«).

## Offen gelassene Funde des alten Berichts
Alt 1 (Fiktion ohne Eingabe): als Voraussetzung vertretbar, aber unvollständig (Fund 5, Klasse 2). Alt 3: Rest in Fund 1 und 4 (Klasse 1/2). Alt 8, 9, 19: Klasse 3/4.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `frage_tirol_ergaenzung` neu: beide Fristen (§ 9 Abs 2 und 4), der Satz beweist beide. |
| 2 | `TirEUBAG.absolvierungRechtzeitig` lässt das Ende an einem freien Tag `offen` (Beispiel 8. 2. 2026). |
| 3 | `VbgLDBG.bescheidbegehrenRechtzeitig`: im Frühjahr 2020 bis 29. Mai `offen`. |
| 4 | Docstring des Beispiels berichtigt. |
| 5 | `ausstellungFiktivVbg` und `ausstellungFiktivTir` haben die Eingabe `vorgegangen`. |
| 6, 7 | Vorspann und Antwort der Fragen berichtigt. |
| 8 | Kopf von `Berufsanerkennung/Fristen.lean`: Ra 2018/14/0286 als noch nicht umgesetzt benannt; das Modell bleibt `offen`. |
| 9, 10, 11, 14 | Köpfe und Docstrings berichtigt. |
| 12 | `Berufsanerkennung.ausstellungRechtzeitig`: Die Verlängerung kann an das gerückte Ende anschließen. |
| 13 | Die Sätze sind als ausgewiesen gekennzeichnet; Modultabelle von `TirEUBAG` geändert. |
| 15 | Kein Fund am Modell (Arbeitsnotiz berichtigt). |

## Nachkontrolle der Korrekturen

| Fund | Was geschah |
|---|---|
| Zweite Verlängerung schloss nicht an ein auf den Werktag gerücktes Ende an (Klasse 2) | `Berufsanerkennung.ausstellungRechtzeitig` verschiebt vor jeder Verlängerung; Beispiel 29. Mai 2026. |
| Vorgehen nach Fristablauf hätte die Fiktion verneint (Klasse 2) | Eingabe heißt `vorgegangenInFrist` und ist so beschrieben (`ausstellungFiktivVbg`, `ausstellungFiktivTir`). |
| Modulkopf Vorarlberg nannte eine Voreinstellung, die es nicht gibt | berichtigt |

## Schlussprüfung vor dem PR

| Fund | Was geschah |
|---|---|
| Fund 8: Der Kopf nannte Ra 2018/14/0286, das Modell blieb trotzdem `offen`; `WKlG.Verfahren` folgt dem Rechtssatz schon | umgesetzt: `Berufsanerkennung.verfahrensfrist` verschiebt an Samstag, Sonntag und Feiertag; Karfreitag und 24. Dezember bleiben `offen`. Beispiele, Fragenkopf und Befund angepasst. Die beiden Fristen des Tiroler § 9 bleiben bei `behoerdenfrist`. |
