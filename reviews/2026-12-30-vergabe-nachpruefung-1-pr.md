# Review: NÖ Vergabe-Nachprüfungsgesetz, Fristen und Fragen, 2026-12-30

Nur gelesen (kein RIS, kein lake): `NoeVergNG/Fristen.lean`, `Fragen/VergabeNachpruefung.lean`, Gesetzestext, gespeicherte RIS-Seiten
und Reader-Bericht. Die drei Fragen wurden zuerst aus dem Gesetz beantwortet. Die Grundzahlen stimmen (10/15 Tage, 6 Monate, 30 Tage,
10/15 Tage und 8 Wochen, 3 Wochen, 1 % und 20.000 Euro, Verschiebung 28. 2. auf 1. 3. 2027). Abweichungen:

## Klasse 1 (falsches Ergebnis)

1. COVID, Feststellungsfristen: `feststellungsEnde` und `abs7Ende` nutzen `covidBetroffenAntrag` (Stichtag 5. April 2020). Dieser gilt nach
   dem gemeinsamen Baustein nur für Nachprüfungsanträge; die Geschwister (`LandesVergabe.Feststellung.antragsfristEnde`,
   `Fristkern.sechsMonate`) nutzen `covidBetroffen` (bis 30. April). Beispiel: `feststellungsEnde ⟨2020,4,10⟩` liefert ein Ende im Oktober
   2020, obwohl die Zeit bis 30. April nicht einzurechnen ist; ein rechtzeitiger Antrag erschiene verspätet. Ebenso die 30 Tage ab
   6. bis 30. April 2020. Kopf („liefern `none`, wenn eine Frist in den Zeitraum 22. März bis 30. April fällt“) stimmt dafür nicht.
2. COVID, Entscheidungsfristen: `entscheidungGewahrt` und `gebuehrenersatzGewahrt` haben keine COVID-Behandlung. `entscheidungGewahrt
   .achtWochen ⟨2020,3,2⟩ ⟨2020,5,20⟩ = .nein`, obwohl die Zeit 22. 3. bis 30. 4. gehemmt war. Vorbild `Fristkern`: außer `ja` wird `offen`.

## Klasse 2 (wesentlich)

3. Frage 1 antwortet ohne Vorbehalt „Ja, bis 17. Juni 2026“. Bei einer Direktvergabe gelten zehn Tage ab Kenntnis oder Kennenmüssen
   (§ 12 Abs 3, bei Kenntnis am 2. Juni: 12. Juni). Nach Zuschlag oder Widerruf ist keine Nachprüfung mehr möglich (§ 4 Abs 2, 3). Bei
   Ausschreibungsunterlagen kann die Frist länger sein (§ 12 Abs 4).
4. `antragsEnde` kennt die Grenze Zuschlag/Widerruf (§ 4 Abs 2) nicht, und „Nicht modelliert“ nennt sie nicht (Geschwister:
   `mitZuschlagsgrenze`).
5. § 11 Abs 2 Z 2 (Feststellungsantrag unzulässig, wenn der Verstoß in einer Nachprüfung hätte geltend gemacht werden können) fehlt im
   Modell und unter „Nicht modelliert“. Frage 2 antwortet ohne Vorbehalt. Sie nennt auch § 7 Abs 5 nicht: War schon ein Nachprüfungsantrag
   anhängig, läuft für die Weiterführung eine Sechs-Wochen-Frist (längstens sechs Monate ab Zuschlag), nicht sechs Monate ab Kenntnis.
6. Rechtsprechung im Kopf, „Zu § 17 Abs 7, § 19 Abs 2 und 4, § 20 gibt es keinen Treffer“: Zu § 17 und § 19 wurde nicht gesucht
   (Reader-Bericht Nr. 2, 3); zu § 20 gab es nur eine Wortsuche beim LVwG.
7. „Abfrage nach Norm und nach Worten, Gerichte Lvwg, Vwgh, Vfgh, Justiz“: Nach Norm nur § 12 bei Lvwg und Vwgh, bei Vfgh und Justiz nur
   Worte. Die meisten Treffer (21, 195, 241) sind nicht gelesen. Das sollte dastehen.
8. LVwG-VG-7/002-2026: Gespeichert ist nur die Trefferliste. „betrifft § 6 Abs 1 und § 16 Abs 1“ und die ECLI sind aus keiner gelesenen
   Seite belegt. Nur Gericht, Datum, Zahl und Schlagworte nennen.
9. § 17 Abs 7 Satz 2, Antragsteller, der kein verbliebener Bieter ist, mit Z 4 oder 5: Der Kopf nennt die Frage offen, `sonst` liefert aber
   `.ja` bis sechs Monate (AGENTS.md: offene Lesarten nicht im Code entscheiden). Dort `offen` oder die Lesart als Eingabe.

## Klasse 3 (klein)

10. Kopf, Gegenlesart zu § 17 Abs 7 Satz 1: „wenn der Tag des Beginns mitzählt“ ist verdreht. Ein Ende am 3. 9. ergibt sich, wenn der
    Folgetag als fristauslösendes Ereignis gilt, also selbst nicht mitzählt. Kein Satz zeigt den Unterschied.
11. Der Kopf sagt zweimal dasselbe zu Z 4/5 (Absatz „Abweichung in § 17 Abs 7 Satz 2“).
12. „§ 7 Abs 5 (Wiederaufnahme, sechs Wochen)“: § 7 Abs 5 ist die Weiterführung als Feststellungsverfahren; die Wiederaufnahme ist nur Z 2.
13. § 5 Abs 3 verschiebt nicht den Beginn der Frist, sondern wendet § 12 Abs 5 auf den Verfahrenshilfeantrag sinngemäß an.
14. `abs7Ende .bieterVerblieben` / `.nichtBieterZ1` verlangen ein Datum; der Fall ohne Mitteilung oder Bekanntgabe ist nicht darstellbar
    und nicht erwähnt.

Entscheidungen VG-22/002-2026 (§ 12 Abs 1, § 19 Abs 3), VG-21/001-2024 (§ 7 Abs 5) und VG-11/001-2026 (§ 21) stimmen mit den Seiten überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `feststellungsEnde` und `abs7Ende` nutzen `covidBetroffen` (bis 30. April), Kopf berichtigt, Beispiel ergänzt. |
| 2 | `entscheidungGewahrt` und `gebuehrenersatzGewahrt` geben in der COVID-Zeit nur `ja` oder `offen`. |
| 3 | Frage 1 nennt Direktvergabe und Zuschlag als Annahmen und Folgen. |
| 4, 5 | § 4 Abs 2, § 11 Abs 2 und § 7 Abs 5 unter „Nicht modelliert“; Frage 2 nennt den Ausschluss. |
| 6 bis 8 | Abschnitt „Rechtsprechung“ auf das Gelesene beschränkt, ECLI der ungelesenen Entscheidung gestrichen. |
| 9 | `abs7Rechtzeitig` gibt für `sonst` innerhalb der sechs Monate `offen`. |
| 10 bis 13 | Kopf berichtigt. |
| 14 | Unter „Nicht modelliert“ genannt. |

Aus der Prüfung der Lean-Aussagen (eigener Prüfer): Antworten auf Ja/Nein-Fragen umgestellt, Docstrings der Beispielsätze als
Beispiel bzw. Entfaltung gekennzeichnet. Nach diesen Korrekturen nicht erneut gegengeprüft.
