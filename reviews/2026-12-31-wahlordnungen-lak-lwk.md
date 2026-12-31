# Review: Wahlen zu den Landarbeiter- und Landwirtschaftskammern (NÖ LAK-WO 20001043, Oö LWKWO 1973 10000102)

Geprüft: `AustrianLawLean/LWKammer/Wahlzahl.lean`, `AustrianLawLean/NOeLAKWO/Wahl.lean`, `AustrianLawLean/OoeLWKWO/Wahl.lean`, `AustrianLawLean/Fragen/WahlkammernRest.lean`. Quellen: Gesetzestext beider Gesetze (Fassung 31. 12. 2026), ohne Netz. Ein unabhängiger Gegenleser (eigene Antworten vor dem Lesen des Modells) hat geprüft.

## Erledigung

| Nr | Klasse | Fund | Erledigung |
|---|---|---|---|
| 1 | 1 | Oö: Wahlalter am Tag nach dem Geburtstag hart `nein` | erledigt: `alterErreicht` gibt `offen` für den Tag nach dem Geburtstag; `wahlberechtigt`, `waehlbar` geben `Wertung`; Fragen und Sätze angepasst |
| 2 | 1 | Oö: Mehr als 93 Wahlwerber machen den Vorschlag ungültig | erledigt: `wahlvorschlagFormal` prüft nur die 100 Unterschriften; die Streichung nach § 14 Abs 6 steht als nicht modelliert |
| 3 | 1 | NÖ: Postlauf nach § 33 Abs 3 AVG nicht eingerechnet | offen (PR-Text): das Modell prüft das Einlangen; Frist per Post ist nicht geregelt |
| 4 | 1 | NÖ: Ausnahme des § 8 Abs 4 (Landeswahlleiter lässt Überschreitung zu) fehlt | offen (PR-Text): nicht modelliert; Verstöße ergeben `nein` nur, wo keine Ausnahme bekannt ist |
| 5 | 1 | Oö: „Anfechtung“ in drei Tagen ist der Einspruch nach § 40 Abs 2 | erledigt: Docstring und Frage nennen den Einspruch der Zustellungsbevollmächtigten; Name `anfechtungDreiTage` bleibt |
| 6 | 1 | NÖ: Rückwärtsfristen mit § 903 ABGB statt AVG | offen (PR-Text): Lesart, im Dateikopf gekennzeichnet; Abweichung nur bei Feiertagen rund um Fristenden |
| 7 | 1 | NÖ: Fristende auf Feiertag bei § 28 mit 13-Uhr-Regel | offen (PR-Text): Feiertagskalender der Bibliothek; keine Änderung |
| 8 | 2 | Oö: Kopf und Code widersprechen sich beim Auflagebeginn | erledigt: Zählweise im Kopf nennt die Auflagefrist als Ausnahme (erster Tag zählt mit), Code unverändert |
| 9 | 2 | NÖ: Beginn der Einsichtsfrist fest Stichtag + 28 | erledigt als Lesart: § 18 Abs 1 und § 19 Abs 1 nennen den 28. Tag; Abweichung bei Werktagen offen (PR-Text) |
| 10 | 2 | Oö: zehn Wochen = 70 Tage nicht als Lesart gekennzeichnet | erledigt: Kopf nennt die Lesart |
| 11 | 3 | Kopf: „unverändert“ und „none vor …“ widersprüchlich | erledigt: Geltungsbeginn je Modul als eigener Abschnitt; die übrigen Funktionen rechnen ohne Schranke, im Kopf genannt |
| 12 | 3 | Modultabelle nennt alte Satznamen | erledigt: Köpfe und Modultabellen tragen die Namen `…_noe_lak`, `…_ooe_lwk` |
| 13 | 3 | Frage: „nicht mehr wenden“ sinnverkehrt | erledigt: „findet keine Berücksichtigung“ |
| 14 | 3 | Frage zum Gleichstand wirr | erledigt: umformuliert (30, 30, 60; zwei Mandate) |
| 15 | 3 | Satzzählung in § 60 Abs 1 | offen: Zitate sind wörtlich geprüft; Satznummern im Kopf nicht geändert |
| 16 | 4 | Stil („kein Anschlussverschiebung“, „der jüngsten Mitglieder“) | erledigt, bis auf die Formulierung der Losregel (Kopf nennt den Vorgang) |

## Geprüft und richtig (Gegenleser)

Wahlzahl als n-größte Zahl (k ≤ n genügt), Bruchvergleich ohne Rundung, Gleichstand an der n-ten Stelle ergibt `none`; 40 und 35 Mandate; Fristen NÖ (60, 40, 37 Tage) und Oö (35, 23 Tage, Ende nicht verschoben); Abschluss 36 bis 32 inklusive; Ostermontag 2027 bei § 63 NÖ.
