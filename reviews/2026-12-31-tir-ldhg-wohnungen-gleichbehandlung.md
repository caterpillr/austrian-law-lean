# Review: Tir. LDHG 2014 – Stellvertretung, Gleichbehandlung, Sicherheit, Naturalwohnungen, Daten

Pfade unter `AustrianLawLean/TirLDHG/`, wenn nicht anders angegeben.

## Klasse 1 (falsches Ergebnis)

1. `Stellvertretung.lean`, `stellvertreterPflicht`; `Fragen/TirLehrerDienst.lean`, `frage_tir_stellvertreter_volksschule`: Der Schulcluster ist keine Eingabe.
   § 3 Abs 6: Im Pflichtschul-Cluster ist ein Stellvertreter des Clusterleiters zu bestellen, „Gleichzeitig endet die Funktion der an den verbundenen Schulen
   allenfalls im Amt befindlichen Stellvertreter“; Abs 7 beendet sie auch im Cluster mit Bundesschulen. Gegenbeispiel: Volksschule mit drei
   Stammschullehrern in einem Cluster, 1. 9. 2026: Die Funktion gibt `.angeordnet`, die Frage antwortet „Ja“. Vorschlag: Cluster als Pflichteingabe und
   Vorbehalt in der Frage (dazu § 2 Abs 3: Der Clusterleiter hat die Angelegenheiten des Schulleiters).
2. `Stellvertretung.lean`, `ohneVorschlag`: Bei `some e` wird `am` nicht gelesen. `ohneVorschlag ⟨2026,6,1⟩ ⟨2026,6,15⟩ (some ⟨2026,6,30⟩)` = `.ja`
   (mit `#eval` geprüft): Am 15. 6. läuft die Frist noch, der Docstring sagt dafür `nein`. Ein nach `am` liegender Eingang muss wie `none` behandelt werden.

## Klasse 2 (irreführend oder zu weit)

3. `Stellvertretung.lean`, `ohneVorschlag`, Tags `p6/abs3/satz3`, `p10/abs3/satz3`, `p21/abs3/satz3`: Für die Nachbestellung nach vorzeitigem Ende gelten
   die Vier-Wochen-Regeln nur mit der Maßgabe „unverzüglich“ (§ 15 Abs 4, § 28 Abs 3). Gegenbeispiel: Verzicht eines Mitglieds, Ersuchen 1. 6. 2026, am
   10. 6. kein Vorschlag: Modell `nein`, obwohl „unverzüglich“ früher ablaufen kann. Die Einschränkung fehlt in Docstring und Kopf.
4. `Stellvertretung.lean`, Befund „Die Bestellung ohne Vorschlag beginnt erst nach dem spätesten Ende der Frist“: `ohneVorschlag_nach_ende` beweist nur
   die Gegenrichtung (nach dem Ende: `ja`). „erst“ ist nicht bewiesen und wegen Fund 2 falsch.
5. `Gleichbehandlung.lean`, `schlichtungBeginnt`: Es fehlt „durch die eine Diskriminierung behauptende Lehrerin (Bewerberin) oder den ... Lehrer (Bewerber)“
   (§ 22 Abs 2). Das schriftliche Anbringen eines Dritten ergibt `true`.
6. `Daten.lean`, `darfUebermitteln`: Abs 5 erlaubt die Übermittlung nur „zum Zwecke der Ausbildung bzw. Unterweisung“ an die Einrichtung, „an welcher“
   diese zu absolvieren ist. Beides ist weder Eingabe noch Annahme; jede Ausbildungseinrichtung bekommt bei beliebigem Zweck `.erlaubt`.
7. `Daten.lean`, `aufbewahrenBis`: Gesperrt wird nach dem Tag der letzten Bearbeitung statt nach dem Tag der Beurteilung. Am 31. 12. 2026 gilt Abs 4 auch
   für am 1. 6. 2018 zuletzt bearbeitete Daten der Hoheitsverwaltung (1. 6. 2028); das Modell gibt `none`. Entweder so rechnen oder als offene Lesart
   (Rückwirkung auf Altdaten) benennen. Vor 2019 war § 36 die Inkrafttretensbestimmung (am 1. 7. und 1. 12. 2018 gelesen).
8. `Sicherheit.lean`, `endetInspektor`, Tag `p29/abs6`: Der Tag deckt den ganzen Absatz. Das Ruhen (§ 28 Abs 1 sinngemäß) rechnet die Funktion nicht,
   `ruhtGbk` nennt den Arbeitsinspektor nicht; auch die Neubestellung (Satz 3) fehlt. Tag auf die Sätze 1 und 2 zum Ende beschränken, Ruhen ergänzen.
9. `Stellvertretung.lean`, „Nicht modelliert“ („§ 1, § 2 ...: Zuständigkeiten ohne eigene Rechnung“) und PRUEFBLATT § 2 „ohne Wirkung“: § 2 Abs 2 lit b
   gibt dem Schulleiter Sonderurlaub „im Ausmaß von höchstens drei Schultagen“, eine Zahlenregel, die Lehrpersonen unmittelbar betrifft. Modellieren oder
   mit tragendem Grund ausweisen. Abs 3 (Clusterleiter) wirkt auf die Vorschläge nach §§ 3 und 30 bis 32.

## Klasse 3 (klein)

10. `Fragen/TirLehrerDienst.lean`, `frage_tir_wohnung_raeumen`: „Ja“ ohne den Vorbehalt der Benützungsbewilligung nach § 33 Abs 8 (versetzt, Ruhestand).
11. `Gleichbehandlung.lean`, `ersteSitzungRechtzeitig`: (16. 3. 2020, 30. 4. 2020) gibt `nein`, `ohneVorschlag` bei denselben Daten `offen`; die
    COVID-Frage ist hier nicht genannt. Eine Sitzung vor der Bestellung (1. 5. bei Bestellung 1. 6. 2026) gibt `ja`.
12. `Daten.lean`, Kopf „Die Funktionen geben `none` aus“: `darfUebermitteln` gibt vor 2019 `.offen`.
13. `Stellvertretung.lean`, `berichtsstelle`: Vor 2019 `nichtGeregelt`, obwohl § 5 die Stelle damals regelte (Landesschulrat); besser „nicht modelliert“.
14. `Stellvertretung.lean`, `ohneVorschlag`: Dass der Tag des Einlangens zählt (nicht die Aufgabe bei der Post, vgl. § 33 Abs 3 AVG), steht nicht als Lesart da.
15. `Gleichbehandlung.lean`, Befund „Wer die Gleichbehandlungsbeauftragte nur berät, zählt nicht mit“: verunglückter Satz (gemeint: Sie berät nur und zählt nicht).

## Was geprüft wurde

- Zuerst der Gesetzestext, die Fragen und die Signaturen mit eigenen Antworten und Grenztagen, danach die fünf Module. `Kommissionen.lean` nicht.
- Frühere Fassungen über `ris_gate.py`: §§ 3, 5, 20, 21, 28, 30, 33, 36 (Stichproben); Fassungsgrenzen von § 21 Abs 5 (1. 6. und 12. 11. 2026) bestätigt.
- Eigene `#eval`-Testdatei (danach gelöscht) zu den Gegenbeispielen 2, 6, 7, 11 und weiteren. Kein Gate-Lauf, keine Mutationsprüfung.
- Zitate der fünf Köpfe gegen die Textdatei verglichen: keine inhaltliche Abweichung (nur die Schlussteil-Marke bei § 36 Abs 4).
- PRUEFBLATT: § 2 (siehe Fund 9), § 24 und § 35 nachgelesen; für §§ 24 und 35 kein Einwand. Die Abfragen zur Normsuche „LDHG Tir 1998“ (VwGH: 2 Treffer,
  2004/09/0111 und 2004/09/0011) und „LDHG Tir 2014“ (LVwG: 0) wiederholt, gleiches Ergebnis.
- Keine Abweichung gefunden bei den Grenztagen 29./30. 6., 6./7. 11. 2023, 1./2. 9. 2026, Quorum, Gleichstand und Enthaltung, acht Wochen Verhinderung.

## Erledigung

| Nr. | Änderung |
|---|---|
| 1 | Schulcluster ist Eingabe von `stellvertreterPflicht`; im Cluster `nichtAngeordnet` (Lesart), Frage ergänzt. |
| 2 | Ein Eingang nach dem Beurteilungstag zählt nicht; Beispiel ergänzt. |
| 3 | Docstring: gilt nicht für die Nachbestellung („unverzüglich“). |
| 4 | Befund umformuliert. |
| 5 | `vonBetroffener` als Eingabe von `schlichtungBeginnt`. |
| 6 | Zuständige Einrichtung und Zweck als Eingaben; Satz verschärft. |
| 7 | `aufbewahrenBis` sperrt nach dem Beurteilungstag; Lesart Altdaten benannt. |
| 8 | Tag auf Sätze 1 und 2; Ruhen im Docstring von `ruhtGbk`, Satz 3 als nicht modelliert. |
| 9 | § 2 Abs 2 lit b modelliert (`sonderurlaubSchulleiter`), § 2 Abs 3 im Docstring; Prüfblatt geändert. |
| 10 | Frage nennt den Vorbehalt nach § 33 Abs 8. |
| 11 | Frühjahr 2020: `offen` statt `nein`; Sitzung vor der Bestellung `offen`. |
| 12 | Kopf berichtigt. |
| 13 | Neuer Ausgang `nichtModelliert`. |
| 14 | Lesart Einlangen im Kopf. |
| 15 | Satz neu gefasst. |
