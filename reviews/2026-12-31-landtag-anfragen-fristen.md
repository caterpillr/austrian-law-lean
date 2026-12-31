# Review: Anfragen und Fristen der Landtage Kärnten, Salzburg, Steiermark (31. 12. 2026)

Unabhängige Gegenprüfung: zuerst Gesetzestexte (RIS-Stand 30. 12. 2026), Fragen ohne Antworten und Grenzfälle selbst beantwortet, danach der Diff. Alle „…“-Zitate der drei Fachmodule stehen wörtlich im Normtext; die Dokumentnummern und Geltungsdaten der Köpfe stimmen mit dem Fundstellenverzeichnis überein. Ausgewählte Funde sind mit `#eval` nachgerechnet. Rechtsprechung nicht neu abgefragt (offline nicht möglich; für Salzburg und Steiermark nach der Wunschliste noch gar nicht abgefragt). Kein voller Build, kein Gate.

## Eigene Antworten, wo sie abweichen

Die sechs Fragen und die Grenzfälle gehen im Ergebnis wie im Modell aus, außer: Aktuelle Stunde Kärnten bei Antrag nach Abs 6a (Fund 1), dringliche Anfrage zwischen den Sitzungen bei Übertragung (Fund 2), Einbringung des Verweisverlangens (Fund 3).

## Funde

1. **Klasse 1.** `KLTGO/Anfragen.lean`, `aktuelleStundeRechtzeitig`: § 52 Abs 4 sagt nach der 48-Stunden-Frist „diese Frist gilt nicht für Anträge, die nach Abs. 6a abweichend vom Rotationsprinzip zu berücksichtigen sind“. Die Ausnahme fehlt, auch unter „Nicht modelliert“ ist sie nicht genannt. Gegenbeispiel: Sitzung 10. 3. 2026, 9 Uhr, Antrag nach Abs 6a am 9. 3.: `some false`. Vorschlag: Eingabe für Abs 6a.
2. **Klasse 1.** `SLTGOG/Anfragen.lean`, `zwischenzeitlicheAntwortRechtzeitig`: § 78 Abs 5 erklärt § 77 Abs 1 für sinngemäß anwendbar „mit der Maßgabe“ der Fristen von einer und zwei Wochen; § 77 Abs 1 enthält auch die Verlängerung um eine Woche bei Übertragung. Die Funktion kennt keine Übertragung: Zustellung 2. 3., Antwort 20. 3. gibt `nein`. Mindestens `offen` bei Übertragung.
3. **Klasse 2.** `SLTGOG/Anfragen.lean`, `verweisVerlangbar`, und `Fragen/LandtagAnfragen.lean`, `frage_salzburg_verweis_bei_uebertragung`: § 77 Abs 1a letzter Satz („Für die Einbringung des Verlangens gilt § 60 Abs. 5 zweiter Satz.“) fehlt: Einbringung in der Präsidialkonferenz, sonst bis 16 Uhr des zweiten Tages vor der Sitzung. Zustellung 2. 3., Sitzung 14. 4.: `ja`, obwohl die Frist am Ende des 13. 4. abläuft und der Einbringungsschluss der 12. 4. ist. Ob die Frist schon bei Einbringung abgelaufen sein muss, ist zu klären (`offen`); die Frage „in der Sitzung … verlangen“ sollte die Einbringung nennen.
4. **Klasse 2.** `SLTGOG/Anfragen.lean`, `dringlicheZulaessig`: „In der Anfrage ist die Dringlichkeit kurz zu begründen.“ (§ 78 Abs 1) fehlt als Eingabe; `dringlicheZulaessig 2 0 5 true = true` ohne Begründung.
5. **Klasse 2.** `StmkLTGO/Anfragen.lean`, `berichtRechtzeitig`: § 31 Abs 11 Satz 2 (vorzeitige Auflösung: Bericht so, dass der Landtag ihn spätestens eine Woche nach der Auflösungssitzung behandeln kann) fehlt und steht nicht unter „Nicht modelliert“. Nach Auflösung wäre die Vier-Monats-Antwort falsch.
6. **Klasse 2.** `KLTGO/Anfragen.lean`, § 19 im Paket „Anfragen und Fristen“: Die Frist des § 19 Abs 3 (eine Stunde ab Eingehen in die Tagesordnung) und das Verbot von Gesetzesvorschlägen (Abs 1) fehlen; „Nicht modelliert“ nennt nur Abs 4, 5 und 7, das Prüfblatt führt § 19 als „modelliert“.
7. **Klasse 2.** Alle drei Fachmodule haben keinen Abschnitt `## Rechtsprechung` und keinen Rechtsprechungssatz (AGENTS.md, Abschnitt 2). Es fehlt auch die Angabe, was abgefragt ist: für Kärnten liegt eine Abfrage vor, für Salzburg und Steiermark steht sie aus. Bitte so hinschreiben.
8. **Klasse 3.** `KLTGO.Anfragen.muendlichGeschuldet`: Eine Sitzung vor der Mitteilung wird angenommen (Mitteilung 2. 3., Sitzung 5. 1.: `ja`), obwohl § 22 Abs 6 die unmittelbar folgende Sitzung meint.
9. **Klasse 3.** `SLTGOG.Anfragen.verweigerungBegruendetRechtzeitig`: antwortet nie `nein`, auch ein Jahr später `offen`. Vertretbar, weil § 80 Abs 4 keinen Beginn nennt; dann sollte das im Docstring so stehen.
10. **Klasse 4.** `Landtag/Fristen.lean`, `rechtzeitig`: rechnet mit `Regel.art5` und offenem Karfreitag; Ende am 3. 4. 2026 macht den 7. 4. `offen`. Docstring, Modulkopf und Lesarten nennen nur Samstag, Sonntag, Feiertag; `arbeitsfrei` nimmt den Karfreitag ausdrücklich aus. Die Abweichung benennen.
11. **Klasse 4.** `SLTGOG/Anfragen.lean`, Kopf: §§ 74 und 76 sind modelliert, aber ohne Dokumentnummer (und fehlen in der Modultabellen-Zeile); `mitteilungRechtzeitig` gibt vor dem 1. 7. 2025 `none`, obwohl § 76 älter ist (Fassung seit 1. 5. 2008). §§ 63, 64 sind gerechnet, aber ohne Wortlaut im Kopf.
12. **Klasse 4.** `Fragen/LandtagAnfragen.lean`: Die Kärntner Antwort lässt weg, dass statt der schriftlichen die mündliche Antwort geschuldet sein kann (§ 22 Abs 6 Satz 2). Die Salzburger Frage sagt nicht, dass die Anfrage an die Landesregierung gerichtet war; nur dann darf der Landeshauptmann übertragen (§ 74 Abs 1).
13. **Klasse 4.** `ruecknahme_nach_antwort_nicht` und `debatte_nur_muendlich_oder_begehrt` entfalten nur die Definition; im Docstring so kennzeichnen und nicht unter „Befunde“ führen.
14. **Klasse 4.** `AustrianLawLean.lean` und `site/module.md` enthalten die neuen Module noch nicht (`tools/module_erzeugen.py` bei der Integration).

## Drei nachgelesene „wirkt nicht“-Bestimmungen

* **K-LTGO § 23:** richtig. Beratung „sofort oder in der nächsten Sitzung“ nach Beschluss; keine Frist.
* **K-LTGO § 50:** nur mit Vorbehalt. Abs 5 enthält eine rechenbare Frist (Zustellung spätestens am achten Tag vor dem Sitzungstag, sonst kein Aufruf); sie ändert keine vorhandene Funktion und steht unter „Nicht modelliert“, gehört aber in ein Fristenpaket.
* **GeoLT Stmk § 33:** Begründung „Ausschüsse“ greift zu kurz. Abs 1 Z 2 hat eine Frist („spätestens am dritten Werktag vor der Ausschusssitzung“) mit derselben Samstagsfrage wie §§ 67 und 69; nicht modelliert und nirgends genannt. Ähnlich § 40 Abs 6 (Einberufung binnen fünf Werktagen).

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 1 | `aktuelleStundeRechtzeitig` hat die Eingabe `antragNachAbs6a`; dann gilt die 48-Stunden-Frist nicht (Lesart: Eingang vor Sitzungsbeginn), mit Beispiel. |
| 2 | `zwischenzeitlicheAntwortRechtzeitig` kennt die Übertragung; in der dritten Woche `offen`. |
| 3 | `verweisVerlangbar` prüft die Einbringung nach § 60 Abs 5 Satz 2 und liefert `offen`, wenn die Antwortfrist erst zwischen Einbringung und Sitzung abläuft. Frage und Lesart angepasst. |
| 4 | `dringlicheZulaessig` hat die Eingabe `dringlichkeitBegruendet`. |
| 5 | `berichtRechtzeitig` gibt bei vorzeitiger Auflösung `none`; neu `berichtBeiAufloesungRechtzeitig`. |
| 6 | Neu `gegenstandZulaessig` und `dringlichkeitsantragRechtzeitig`; „Nicht modelliert“ nennt § 19 Abs 4 bis 8. |
| 7 | Alle drei Module haben `## Rechtsprechung` mit den abgefragten Gerichten und Treffern. Keine Entscheidung zu den modellierten Bestimmungen gefunden, daher kein Rechtsprechungssatz. |
| 8 | `muendlichGeschuldet` gibt `none` für eine Sitzung vor der Mitteilung. |
| 9 | Im Docstring gesagt: Die Funktion gibt nie `nein`, weil § 80 Abs 4 keinen Beginn nennt. |
| 10 | Der offene Karfreitag und der Unterschied zum Zählen der Werktage stehen im Docstring von `rechtzeitig`. |
| 11 | §§ 74 und 76 mit Dokumentnummer und in der Modultabelle; `mitteilungRechtzeitig` ab 1. Mai 2008; Wortlaut zu §§ 63, 64 im Kopf. |
| 12 | Beide Fragen ergänzt. |
| 13 | Docstrings kennzeichnen die zwei Sätze als Entfaltung der Definition; aus den Befunden genommen. |
| 14 | Mit der Integration erzeugt. |
| Nachgelesene Bestimmungen | § 50 Abs 5 (`zustellungRechtzeitigFuerAufruf`), § 33 Abs 1 Z 2 (`ausspracheAufVerlangen`) und § 40 Abs 6 (`einberufungRechtzeitig`) modelliert. |

## Zweite Gegenprüfung

Gegen die ganzen Gesetzestexte, ohne neue Abfrage der Rechtsprechung. Funde in Kurzform:

| Fund | Klasse | Inhalt |
| --- | --- | --- |
| 0 | 1 | `verweisVerlangbar`: Liegt die Sitzung innerhalb der Verschiebung eines Endes am arbeitsfreien Tag, ergab sich „nein“ statt `offen`. |
| 1 | 2 | `ausschussRechtzeitig` rechnete nur die drei Wochen, nicht die nächstfolgende Ausschusssitzung (§ 63 Abs 3). |
| 2 | 3 | `dringlichkeitsantragRechtzeitig`: Übergabe des Wortlauts vor dem Beschluss fehlte (§ 19 Abs 3). |
| 3 | 3 | Zu weite Aussage, die Geschäftsordnungen sagten nichts zum Wochenende. |
| 4 | 3 | `ausspracheAufVerlangen`: Mitgliedschaft im Ausschuss, Schriftform und Reichweite des `nein` nicht gesagt. |
| 5 | 3 | `einberufungRechtzeitig`: Anlass Ausscheiden aus der Landesregierung und Annahme zum Fünftel fehlten. |
| 6 | 3 | Befund „drei Dinge“ war nur für das Verlangen bewiesen. |
| 7 bis 9 | 4 | Klammern im Kopf; § 52 Abs 1 unter „Nicht modelliert“; persönliche Zustellung und Grenzbeispiele. |
| 10 bis 13 | 4 | Beispiel mit `nein` und Wortlaute §§ 33, 40; Lesart „Gesamtredezeit“; Verlängerung des Untersuchungsausschusses; Parametername `fragen`. |
| 14 | 4 | Sätze, die nur eine Definition auswerten, nicht gekennzeichnet. |

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| 0 | `offen`, sobald die Frist bei der Sitzung nicht sicher noch läuft; beide Gegenbeispiele als `example`. |
| 1 | Neue Eingabe `naechsteAusschussSitzung`, mit Beispiel. |
| 2 | Neue Eingabe `wortlautVorherUebergeben`, mit Beispiel. |
| 3 | Aussage auf die Fristen ohne eigene Regel über freie Tage (Modulköpfe) bzw. auf Wochen- und Monatsfristen (Befund der Seite) beschränkt. |
| 4, 5 | Im Docstring als Annahmen und Lesart genannt. |
| 6 | Neuer Satz `muendlich_drei_bedingungen`. |
| 7 bis 10 | Berichtigt und ergänzt. |
| 11 | Als Lesart in Modulkopf und Frage genannt. |
| 12 | `(konstituiert.plusMonate 12).plusMonate 3`, mit Grenzbeispiel 29. Februar 2028. |
| 13 | Umbenannt in `fragen`. |
| 14 | In Docstrings und Befunden als Auswertung gekennzeichnet. |
