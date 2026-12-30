# Review Gesundheitsfonds Steiermark und Oberösterreich (Beschlussregeln), 30. 12. 2026

Geprüft gegen die abgelegten RIS-Texte (StGFG 2017 §§ 13–15, 19, 20, 28a, 29a; Oö. GFG 2013 §§ 6, 8–10, 12, 21, Art. II): zuerst eigene Antworten nur aus Gesetz und Signaturen, dann Module, Fragen, Prüfblatt; Randfälle per `#eval`; `tools/zitate.py` für beide Fachmodule ohne Fehler. Rechtsprechung und Vorfassungen nicht geprüft.
Klassen: 1 = falsches Ergebnis oder falsche Regel, 2 = falsche oder fehlende Lesart bzw. Behauptung, 3 = Wortlaut, Kleinigkeit. S = `StGFG2017/Beschlussfassung.lean`, O = `OoGFG2013/Beschlussfassung.lean`.

## Eigene Antworten und Grenztage
* Stmk Fonds gegen die Sozialversicherung: ja (sechsfache Landesstimmen), außer Vergabe krankenhausentlastender Mittel. Quorum 11 bei Vollbesetzung: hängt am Mitglied ohne Stimme. Sieben schriftlich mit Grund: ja, binnen vier Wochen.
* OÖ Fonds: Sozialversicherung kann durch Nein nicht verhindern (außer § 8 Abs 3); 8:4 bei Gesundheitspolitik nein, 9:3 ja; zweites Veto des Regierungsmitglieds nein.
* Stmk neues Recht: bis 31. 12. 2023 altes Recht; 1. 1. 2024 bis Kundmachung offen (§ 28a); ab 18. 12. 2024 gerechnet. OÖ Sitze: 31. 12. 2023 fünf, 1. 1. 2024 sechs.
* Einberufung, Zugang Mo 2. 3. 2026: 30. 3. rechtzeitig, 31. 3. nicht; Fristende am Wochenende offen. Veto, Sitzung 2. 3. 2026: 9. 3. rechtzeitig, 10. 3. nicht sicher, ein Jahr später nein.

## Klasse 1
1. **S, O `bundesvetoSchriftlich`: Voraussetzung fehlt.** § 20 Abs 5 Satz 2 und § 12 Abs 2 Z 3 Satz 2 gelten nur „im Falle der Verhinderung“ an der Sitzung. Das ist weder Eingabe noch Annahme. Ausgewertet: Eingang am Folgetag = `ja`, auch wenn der Bund teilgenommen hat. Vorschlag: Eingabe `verhindert` (ohne sie `nein`).
2. **O `lzkBeschluss`: unmögliche Eingabe ergibt einen Beschluss.** `.ja 0 0 6 6 4 0 .ja` = `ja`: niemand in der Landeskurie bestellt oder anwesend, trotzdem vier Ja. Vorschlag: `bestelltLand = 0` und Stimmen ohne Anwesende abfangen (Stimmen ≤ `bestelltLand`, mindestens eine anwesende Person). Ebenso `beschlussfaehigkeit .fonds` mit ⟨0,0,0⟩/⟨0,0,0⟩ = `ja`.
3. **S `beschluss`: Stimmen nicht entsandter Mitglieder zählen.** `.sonstige ⟨6,0,6,0,1,0,0,0⟩` mit `f = ⟨6,6,1,8⟩` (niemand entsandt) = `ja`. `moeglich` prüft gegen 6/6/1/8 statt gegen die entsandten Sitze. Vorschlag: `f` abziehen, sonst `offen`.

## Klasse 2
4. **S `.einvernehmen`, `.uebertragung`: offene Lesart fest entschieden und nicht genannt.** Zusätzlich zum Einvernehmen wird die Gesamtmehrheit verlangt. Z 2 ordnet „Stimmenmehrheit und“ Zustimmung ausdrücklich an, Z 1 Satz 2 und Z 4 nicht; Z 1 Satz 2 sagt, dort werde „im Einvernehmen“ entschieden. Ausgewertet: `⟨4,2,4,2,0,1,0,8⟩` = `nein` in beiden. Vorschlag: bei Einvernehmen ohne Gesamtmehrheit `offen`, Lesart in die Annahmen.
5. **S Befund „bei elf hängt es davon ab“ und `frage_stmk_quorum_elf`: zu weit.** Ist das Mitglied ohne Stimme vertreten, ergibt `beschlussfaehigkeit … 11 5 5 true` = `ja`. Offen ist nur der Fall ohne es. Vorschlag: in Befund und Frage „und das Mitglied ohne Stimmrecht fehlt“ ergänzen.
6. **S `lzkBeschluss`: Stimmrechtsübertragung.** `@key p20/abs2` deckt Satz 2 mit ab, die Bedingung „schriftlich für den Einzelfall“ ist aber weder Eingabe noch Annahme (`6 0 4 4` = `ja`, zwei Stimmen ungeprüft). Dass Vertretene für die Anwesenheit nicht zählen (`4 0 3 4` = `nein`), steht als Annahme da; es wäre als Lesart mit Gegenlesart zu nennen (§ 15 Abs 3 sagt „vertreten“, § 20 Abs 2 „anwesend“). O sagt zum Zählen Vertretener beim Quorum gar nichts.
7. **S Gleichstand mit abwesendem Vorsitz.** `vorsitzJa : Bool` kann nicht ausdrücken, dass das zuständige Regierungsmitglied weder da ist noch eine Stimme übertragen hat (LZK 2:2 bei vier Anwesenden). Das Modell liefert dann `ja`/`nein`; Vorschlag: `Wertung` oder `Option Bool`, sonst `offen`.
8. **`schriftlichesVeto` sagt nie „zu spät“.** Sitzung 10. 6. 2025, Eingang 10. 6. 2026 = `offen`. Keine vertretbare Lesart von „binnen einer Woche“ trägt das ohne weitere Tatsache. Vorschlag: späteren Fristbeginn als Eingabe führen oder ab deutlichem Abstand `nein`; sonst als Grenze des Modells im Kopf nennen.

## Klasse 3
9. S Kopf „Die Beschlussregeln gelten … ab dem 18. Dezember 2024“: § 15 gilt rückwirkend seit 1. 1. 2024; gemeint ist „gerechnet werden“.
10. S Befund 3: „zehn Ja-Stimmen ohne ausreichende Zustimmung … sind `offen`“ gilt nur, wenn auch die Stimmenmehrheit erreicht ist.
11. Die vier neuen Module sind noch nicht in `AustrianLawLean.lean` und `stand/` eingetragen (vor dem Commit integrieren, falls nicht ein späterer Schritt).

## Ohne Befund und Prüfblatt
Stimmgewichte, Stichstimme der Plattform, Quorum 10/12 und je fünf, drei Viertel Stmk (Lesarten) und OÖ, Fondsveto einschließlich Vergabe und zweiter Sitzung, Gleichstand in der OÖ-Landeskurie, Stichtage, Zitate; übrige Fragenantworten richtig.
Prüfblatt: Umfang und Grenztage passen zu den Modulen. Ungenau ist „§ 20 Abs 2–5 / § 12 Abs 2 modelled“: Stimmrechtsübertragung (Befund 6) und Verhinderung (Befund 1) fehlen. Angaben zu Vorfassungen und Trefferzahlen nicht nachgeprüft.

## Erledigung
1 behoben (Eingabe `verhindert`). 2 behoben (ohne Bestellte oder Anwesende `offen`). 3 behoben (`moeglich` zieht Nichtentsandte ab). 4 behoben (ohne Mehrheit aller `offen`, Lesart in den Annahmen). 5 behoben (Befund und Frage). 6 im Kopf benannt: nur gültig übertragene Stimmen; Anwesenheit nach dem Wortlaut „anwesend“, nicht „vertreten“. 7 behoben (`vorsitzJa : Wertung`). 8 nicht geändert: Der Wortlaut nennt keinen Fristbeginn (etwa Zustellung des Protokolls), ein `nein` bräuchte eine erfundene Grenze; im Kopf genannt. 9 und 10 behoben. 11: Eintrag folgt im Integrationscommit.

Ein früherer Entwurf (nie auf main) hatte 18 Befunde; die Module wurden seither neu geschrieben, die Befunde dort sind überholt oder eingearbeitet.

