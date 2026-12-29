# Review: Patientenentschädigung Steiermark, Salzburg, Tirol, vor dem PR (29. Dezember 2026)

Geprüft: zuerst die drei Gesetzestexte (Steiermark `20000022`, Salzburg `20000195`, Tirol `20000122`) und nur die Fragen ohne Antworten,
mit eigenen Grenztagen; danach die drei Module `Entschaedigung.lean` und `Fragen/PatientenEntschaedigungLaender.lean`, die Übergabe,
das Prüfblatt und die gespeicherten Vorfassungen. Einzelne Punkte mit `#eval` nachgerechnet. Nicht gelaufen: RIS, Websuche, ganzes Gate,
Mutationstest. Keine `.lean`-Datei geändert.

## Eigene Fälle und Modell

| Fall (aus dem Text) | erwartet | Modell |
| --- | --- | --- |
| Stmk, Kenntnis 15. 6. 2023: Eingang 15. 6. / 16. 6. 2026 | rechtzeitig / verspätet | gleich |
| Stmk, 50 000 / 35 000 Euro ohne Härtefall | nein / Grenze steht nicht entgegen | gleich |
| Sbg, Antrag 1. 6. 2021 während des Prozesses 2021 | unzulässig | gleich |
| Sbg, Kenntnis 15. 6. 2020, Prozess 1. 1. 2021 bis 1. 1. 2022: 13. / 14. / 17. / 18. 6. 2024 | ja / Randtage offen / offen / nein | ja / offen / offen / nein |
| Sbg, Frühjahr 2020 im laufenden Verfahren | die Tage zählen nur einmal | gleich |
| Sbg, Sturz im Spital ohne Behandlung, Haftung nicht eindeutig | § 1 Abs 1: erfasst, wenn „in“ der Anstalt entstanden | hängt an `durchBehandlung` (Fund 1) |
| Tirol, Schaden 31. 12. 2000 / 1. 1. 2001 | nein / ja | gleich |
| Tirol, Haftung eindeutig, keine seltene Komplikation | nicht erfasst | gleich |
| Tirol, Umlauf: eine Zustimmung, ein Schweigen | ohne Vorsitz abgelehnt, mit zustimmendem Vorsitz unklar | gleich |

Zusätzlich in einer Stichprobe gesucht (Salzburg, Kenntnis 2016 bis 2020, Verfahren um das Frühjahr 2020): kein Eingang, der ohne
Verfahren `offen` und mit Verfahren `nein` ist.

## Klasse 1 (falsches Ergebnis)

Kein Fund.

## Klasse 2 (irreführende Aussage)

1. `SbgPatEG/Entschaedigung.lean`, `voraussetzung`, Parameter `durchBehandlung`: Salzburg verlangt keine Verursachung durch die
   Behandlung. § 1 Abs 1 spricht von Schäden, die Personen „in“ öffentlichen oder privaten gemeinnützigen Krankenanstalten entstanden
   sind; „durch die Behandlung“ steht nur in den Gesetzen der Steiermark (§ 3 Abs 1) und Tirols (§ 2 Abs 1). Wer für einen Sturz im Spital
   `durchBehandlung := .nein` angibt, erhält `nein`. Der Docstring erklärt den Parameter richtig, der Name und das Beispiel („Ohne
   Verursachung keine Entschädigung“) sagen etwas anderes.
   **Abhilfe:** in `inAnstaltEntstanden` umbenennen, Beispieltext anpassen.
2. `StmkPatEG/Entschaedigung.lean`, „Was nicht modelliert ist“ und „Nicht modelliert“ (auch im Prüfblatt, „keine Wirkung“): § 5 Abs 6
   heißt dort Ordnungsvorschrift ohne Folge. Das trifft nur die Jahresfrist. Derselbe Absatz verlangt die Anhörung der Ansuchenden und
   ordnet an, dass die Entscheidungen „keiner Anfechtung im Gerichts- oder Verwaltungsweg“ unterliegen. Das ist für Antragsteller die
   wichtigste Rechtsfolge des Verfahrens.
   **Abhilfe:** in „Nicht modelliert“ Anhörung und Ausschluss der Anfechtung nennen; „keine Folge“ auf die Jahresfrist beschränken.

## Klasse 3 (klein)

3. `TirPatEG`, `ueberweisungRechtzeitig`: Geprüft wird nur `jahr < 2001`. Das Gesetz (LGBl. Nr. 71/2001) galt im Frühjahr 2001 noch
   nicht; `ueberweisungRechtzeitig ⟨2026, 12, 29⟩ 2001 3 ⟨2001, 4, 30⟩` ist trotzdem `ja`.
   **Abhilfe:** Monate vor September 2001 `offen`.
4. `TirPatEG`, `umlaufAngenommen`: Die Kommission hat drei Mitglieder (§ 6 Abs 1), „alle übrigen“ sind höchstens zwei. Eine Liste mit fünf
   Stimmen wird angenommen und ergibt `ja`.
   **Abhilfe:** `2 < stimmen.length` ergibt `offen`, mit Beispiel.
5. `StmkPatEG`, `antragAbs2`: Für denselben Eingang während eines noch offenen Verfahrens antwortet das Modell mit `rechtskraft := none`
   `nein`, mit der später bekannten Rechtskraft `offen` (Kenntnis 10. 1. 2018, Eingang 1. 6. 2022, Rechtskraft 1. 3. 2023). `none` heißt
   „ohne Entscheidung“ und deckt „noch nicht entschieden“ mit ab.
   **Abhilfe:** im Docstring sagen, dass `nein` nur für den Stand ohne Entscheidung gilt, oder beide Lagen trennen.
6. `SbgPatEG`, `fristZ2` mit `bis := none`: Läuft ein vor Fristablauf begonnenes Verfahren beim Eingang noch, wird seine Zeit nicht
   eingerechnet und die Frist kann nicht abgelaufen sein; das Modell sagt `offen` (Beispiel: Kenntnis 15. 6. 2020, Verfahren seit
   1. 1. 2022, Eingang 1. 1. 2024). Das Gesamtergebnis `begehrenRechtzeitig` ist wegen Z 1 ohnehin `nein`.
   **Abhilfe:** `ja`, oder die Vorsicht im Docstring begründen.
7. `StmkPatEG`, `rueckzahlungCent` und „Nicht modelliert“: § 6 Abs 3 sieht vor, dass die Verordnung auch die „Abstandnahme“ von der
   Rückzahlung in besonderen Härtefällen regelt. Diese Ausnahme zur Pflicht nach § 5 Abs 5 wird nirgends genannt (Salzburg § 5 Abs 3 steht
   bei Salzburg). Die Verordnung ist nicht gelesen.
   **Abhilfe:** im Docstring und bei § 6 erwähnen.
8. `StmkPatEG` und `TirPatEG`, Modulkopf: Was `stichtag` bedeutet (Tag der Beurteilung, nicht Tag des Schadens), steht nicht da. Das Modell
   wendet damit die 35 000 Euro der Novelle 2016 und in Tirol die seit 30. 12. 2025 geltende lit. b auch auf ältere Schäden an. Beide
   Gesetze haben dafür keine Übergangsregel (Tirol § 17 Abs 2 nennt nur den 31. 12. 2000); das ist eine Lesart und sollte so heißen.
   **Abhilfe:** ein Satz im Abschnitt „Geltungsbeginn“.
9. `SbgPatEG`: `voraussetzung` stützt sich auf § 1 Abs 1, die Zeile „Fassung:“ und die Übergabe nennen § 1 nicht.
   **Abhilfe:** § 1 mit Dokumentnummer ergänzen (sie ist im Modul nicht angegeben und muss aus dem RIS kommen).

## Klasse 4 (Wortlaut)

10. `SbgPatEG`, „Frühjahr 2020“: „das AVG nennt § 5 Abs 2 nur für die Rückerstattung“ ist verdreht; gemeint ist „§ 5 Abs 2 nennt das AVG
    nur für die Rückerstattung“.
11. `TirPatEG`, „Nicht modelliert“: § 17 Abs 1 sagt „mit dem Ablauf des Tages der Kundmachung“, nicht „mit dem Tag“.

## Hinweis

Der Befund im Kopf des Salzburger Moduls nannte den 17. Juni 2024 verspätet (richtig: `offen`, erst der 18. Juni ist verspätet). Im
Arbeitsbaum ist das während dieser Prüfung berichtigt worden.

Drei nachgesehene Stellen des Prüfblatts: Steiermark § 5 Abs 6 (Fund 2), Steiermark § 6 (Fund 7), Salzburg § 4 (Richtlinien, kein
Höchstbetrag im Gesetz: trifft zu). Die „darf nur“-Stellen (Steiermark § 3 Abs 2, Tirol § 17 Abs 2, Salzburg § 13 Abs 3) sagen im
Docstring ausdrücklich, dass `ja` nur „steht nicht entgegen“ heißt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: Salzburg `inAnstaltEntstanden` statt Verursachung. |
| 2, 7 | Unter „Nicht modelliert“ ergänzt. |
| 3 | Behoben: Monate vor September 2001 `offen`. |
| 4 | Als Annahme im Docstring genannt. |
| 5, 6 | Nicht geändert: nur `offen` statt `nein`; die Gesamtantwort wird dadurch nicht zu `ja`. |
| 8 | Lesart in den Köpfen Steiermark und Tirol genannt. |
| 9 | Nicht geändert: § 1 ist aus dem Volltext zitiert, seine Dokumentnummer mit Stand-Eintrag kann später nachgetragen werden. |
| 10, 11 | Behoben. |
