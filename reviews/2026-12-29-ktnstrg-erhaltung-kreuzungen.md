# Review: K-StrG 2017, Erhaltung, Winterdienst, Kreuzungen, Bewilligung (29. 12. 2026)

Module `KtnStrG.Erhaltungspflicht`, `.Kreuzungen`, `.Bewilligung`, `Fragen.KtnStrassenErhaltung`. Zuerst wurden Text und Fragen selbst beantwortet, dann der Code verglichen.
Ergebnis: kein Fund der Klasse 1; die acht Fragenantworten stimmen mit dem Wortlaut (zur Brücke siehe 7).

## Klasse 2 (irreführende Aussage, fehlende Bedingung)

1. `Bewilligung.geringfuegig`/`bewilligungspflichtig`: Scheitert die ‚sofern‘-Bedingung der Liste (Verschiebung über die halbe Fahrbahnbreite, Spur quert weitere Fahrbahn), gilt nur die allgemeine Formel.
   Mit `.ja .ja` ist das Ergebnis „nicht bewilligungspflichtig“ (Beispiel `abbiegespur true = some .nein`; ebenso `linienfuehrung 400 600`). Ob die allgemeine Formel die ausdrücklich gezogene Grenze überholen kann, ist offen; das Modell entscheidet es zugunsten der Freistellung. Vorschlag: bei `.ja` hier `offen`, Lesart benennen.
2. `Bewilligung.partei`: § 13 Abs 3 gibt den Gemeinden Parteistellung „nur hinsichtlich des Standpunktes der öffentlichen Interessen der gefahrlosen Benützbarkeit der Straße und des örtlichen Verkehrsbedürfnisses“. Die Einschränkung fehlt in Ergebnis, Docstring-Zitat, Frage und „Nicht modelliert“.
3. `Erhaltungspflicht.eisenbahnAnteile`: § 19 Abs 2 bleibt außer Betracht: „Über die Kosten für besondere Verbesserungen haben sich die Erhaltungspflichtigen (§ 20 Abs. 1) zu einigen“, sonst entscheidet die Landesregierung.
   Verbesserungen sind Herstellung (§ 7 Abs 1); das Modell gibt auch dafür fest ein Drittel zu zwei Dritteln. Ob § 19 Abs 2 den Schlüssel oder nur die Höhe meint, ist offen. Vorschlag: Eingabe „besondere Verbesserung“ mit Ergebnis `none` oder mindestens eine benannte Annahme.

## Klasse 3 (kleinere Lücken)

4. Befund und `lawine_radweg` („beim Radverkehrsweg zahlt sie die Gemeinde“): § 16 Abs 6 verteilt die Wiederinstandsetzung nach Elementarereignissen auf Land und Gemeinde; § 16 Abs 7 behält Vereinbarungen vor. Beides wird nicht genannt.
5. `Kreuzungen.anderer_schluessel_nur_bei_bruecken`: Der Text erlaubt bei Brücken eine Vereinbarung; dass sie sonst unwirksam wäre, ist ein Umkehrschluss (§ 32 wird nicht erwähnt). Außerdem sind `bruckeUnverhaeltnismaessig` und `notwendig` Wertungen als `Bool`.
6. `neueKreuzungBewilligung`: § 55 Abs 4 (auf Landesstraßen B außerhalb des Ortsgebiets sind zusätzliche Anschlüsse grundsätzlich unzulässig) steht nicht unter „Nicht modelliert“.
7. `frage_ktn_bruecke`: Die Antwort setzt voraus, dass kein Bauwerk nach § 30 Abs 4 vorliegt (dann erhalten „die Gemeinden“, nicht notwendig die Pflichtigen der Verbindungsstraße) und die Brücke nicht nach § 5 Abs 3 zu einer höheren Straßengruppe erklärt ist.
   Beides steht nicht in der Frage; § 5 Abs 3 fehlt auch im Modul. Die Antwort „nicht das Land“ passt in den Regelfall.
8. `@key 20000303/p31/abs2` deckt den ganzen Absatz, `neueKreuzungHerstellung` setzt nur Satz 1 um; der Verweis auf § 30 Abs 2 und 3 (Satz 2) ist nicht verbunden. `@key p13/abs8` deckt auch die Kundmachungspflicht im Schlussteil, die weder umgesetzt noch ausgenommen ist.
9. `schneeKostenBis2023`: Der Lawinensatz des alten § 34 Abs 4 fehlt und steht nicht unter „Nicht modelliert“. Die früheren Bezirksstraßen fehlen auch in `Kreuzungen.Strasse` (1. 6. 2018 bis 30. 6. 2023), ohne Hinweis dort.

## Klasse 4 (Prosa)

10. `schneekosten_seit_2023_beim_land`: Bewiesen ist „Straßenverwaltung“, nicht `.land`.
11. Köpfe: „Jede Funktion nimmt … (`stichtag`)“ trifft nicht zu (`anteilFaellig`, `geringfuegig`, `zustellungRechnerisch`, `beschwerdeEnde` nimmt die Kundmachung).
12. Befund zur Beschwerdefrist: Bei freiem Fiktionstag „hängt das Ende davon ab“ ist zu stark; das eigene Beispiel (7. 3. 2026) hat in beiden Lesarten dasselbe Ende. Richtig: „kann abhängen“. Dass der Postlauf nicht zählt (§ 33 Abs 3 AVG), also `rechtzeitig` die Aufgabe bzw. Einbringung meint, steht nirgends.
13. Rechtsprechungsabschnitte: Gelesen wurde je Geschäftszahl nur der erste Rechtssatz von zehn Entscheidungen, nicht „die zehn neuesten“ Rechtssätze. „VfGH ebenso“ deckt nur die Abfrage `K-StrG 2017` (nicht `StrG Krnt 2017`).
14. `Bewilligung`, „§ 10 Abs 5 erster Satz wird nur als Befugnis abgebildet“: Eine eigene Abbildung von Satz 1 gibt es nicht. `jede_arbeit_gleich` (`rfl`) ist nicht als ausgewiesen gekennzeichnet.

## Prüfblatt

* Nachgelesen: §§ 11 und 12 „ohne Wirkung“ trifft zu. § 19 („Zuständigkeit“) stimmt für Abs 2 nicht (Fund 3). Zusätzlich § 5: „ändert keine Rechnung“ übersieht Abs 3 (Fund 7).
* Rechtsprechungsabfrage: Die Wiederholung (`K-StrG 2017`, VwGH) war außerhalb der RIS-Zeiten nicht möglich. Die gespeicherten Ergebnisseiten zeigen für alle K-StrG-Abfragen keine Treffer und für `LStG Krnt 1991` beim VwGH 92.

## Geprüft und richtig

* Wortlaut-Zitate der drei Module bestehen die Zitatprüfung; das VwGH-Zitat (2007/05/0056) steht wörtlich im Rechtssatz, als Analogie gekennzeichnet.
* Stichtage 10. 3. 2017, 1. 6. 2018, 1. 7. 2023, 31. 12. 2024/1. 1. 2025 passen zu den Fassungen und zu Anlage 4; § 30 Abs 4 (Land, entfallen, Gemeinden, Kostenteilung je zur Hälfte) stimmt.
* § 10 Abs 4: genau 15 Jahre genügen nicht; § 10 Abs 5 und 6, § 13 Abs 2, 4, 5 und 8, §§ 8, 20, 22, 28, 29, 34: Richtungen und Zuordnungen stimmen.
* § 13 Abs 9: 6. 3. 2026 → 17. 4.; 7. 3. → 20. 4.; 20. 3. → 4. oder 5. 5. (selbst nachgerechnet).

## Offen vor dem Merge

Die Module sind noch nicht in `AustrianLawLean.lean`, `site/module.md` und `stand/` eingetragen. Die Satzabdeckung ordnet alles zu (146/146 Absätze, 279/279 Sätze), meldet aber 57-mal „kein Text im Zwischenspeicher“; nach dem Eintragen erneut laufen lassen. Ein Lean-Build wurde im Review nicht ausgeführt.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | `geringfuegig`: verfehlte ‚sofern‘-Bedingung (`bedingungVerfehlt`) ergibt `offen` statt ‚geringfügig‘, Lesart im Docstring. |
| 2 | `partei` gibt den Umfang der Parteistellung aus (`Parteistellung`), Zitat ergänzt, Frage angepasst. |
| 3 | `eisenbahnAnteile`: Eingabe `besondereVerbesserung`, dann `none`. |
| 4 | Befund und „Nicht modelliert“ nennen § 16 Abs 6 und 7. |
| 5 | Abweichende Vereinbarung außerhalb des Brückenfalls: kein Anteil (`none`); `notwendig` und `bruckeUnverhaeltnismaessig` sind `Wertung`. |
| 6 | § 55 Abs 4 unter „Nicht modelliert“. |
| 7 | Frage nennt § 5 Abs 3 und § 30 Abs 4 als Voraussetzung; § 5 Abs 3 unter „Nicht modelliert“. |
| 8 | Tag auf Satz 1 verengt, Satz 2 als `neueKreuzungErhaltung` modelliert; Schlussteil des § 13 Abs 8 ausgenommen. |
| 9 | Lawinensatz alt und Bezirksstraßen unter „Nicht modelliert“. |
| 10 | Umbenannt in `schneekosten_seit_2023_bei_der_strassenverwaltung`. |
| 11 | Köpfe sagen, welche Funktionen einen Tag nehmen. |
| 12 | „kann abhängen“; Postlauf (§ 33 Abs 3 AVG) genannt. |
| 13 | Umfang der gelesenen Rechtssätze und der VfGH-Abfrage richtiggestellt. |
| 14 | Eintrag unter „Nicht modelliert“ umformuliert; `jede_arbeit_gleich` als ausgewiesen gekennzeichnet. |
