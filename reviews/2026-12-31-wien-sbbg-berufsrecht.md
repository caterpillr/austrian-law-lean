# Review: Wiener Sozialbetreuungsberufegesetz (WrSBBG), 31. 12. 2026

Grundlage: Normtext `Wr-20000248.txt` (Stand 1. 1. 2027) und die fünf neuen Dateien. Pfade relativ zu `AustrianLawLean/`.

## Funde

1. `WrSBBG/Anerkennung.lean` `entscheidungFristGewahrt`, `beispiel_entscheidung_einen_tag_spaeter`: Klasse 1. § 16 Abs 10: „hat spätestens binnen vier Monaten nach vollständiger Vorlage … zu erfolgen“. Der Code gibt nach Fristende immer `offen`. Das Beispielende 15. 5. 2026 ist ein Freitag, eine Wochenendverschiebung kommt dort nicht in Betracht, der 16. 5. liegt außerhalb der Frist (`nein`). Die fehlende Rechtsfolge ändert nichts daran, ob die Frist gewahrt ist; offen ist höchstens ein Ende an einem freien Tag.
2. `WrSBBG/Ausbildung.lean` `umfangErfuellt` (Heimhelferin): Klasse 2. § 10 Abs 3: „wobei 120 Stunden im ambulanten Bereich und 80 Stunden im (teil-)stationären Bereich zu absolvieren sind“. `Umfang` kennt nur die Gesamtstunden; 200 ambulante und 0 stationäre Stunden ergeben `ja`. `heimhelferAmbulant`/`heimhelferStationaer` werden nicht geprüft.
3. `WrSBBG/Ausbildung.lean` `umfangErfuellt`, Kopf: Klasse 2. § 18a: vor Inkrafttreten der Novelle 55/2025 begonnene Ausbildungen „können nach den Bestimmungen“ des WSBBG idF LGBl 49/2018 fortgeführt und abgeschlossen werden. Die Funktion misst jede Ausbildung an einem Stichtag ab 19. 11. 2025 an den neuen Zahlen und kann so `nein` geben; der Beginn ist keine Eingabe, die Ausnahme steht im Modul nicht.
4. `WrSBBG/Uebergang.lean` `Altnachweis`, `altausbildungAnerkannt` (Abs 4 und 6): Klasse 2. § 18 Abs 4 und Abs 6 verlangen eine „dreijährige Ausbildung“. Die Dauer ist keine Eingabe; eine kürzere Ausbildung ergibt `ja`. Der Docstring („Die Voraussetzungen des Abs 3 und 6 sind Ausbildung in Österreich und Abschluss an einer genehmigten Schule“) ist damit falsch.
5. `WrSBBG/Uebergang.lean` `Altnachweis.schuleGenehmigt`, Kopf „Altausbildungen“: Klasse 1. Abs 4 nennt kein Privatschulgesetz, sondern ein mit Erlass Zl. 21.635/2-III/A/4/98 erlassenes Organisationsstatut; das Feld verlangt Genehmigung „nach dem Privatschulgesetz“. Bei Abs 3 und 6 ist ein bestimmter Bescheid und Erlass an einer bestimmten Schulart (Fachschule für Altendienste und Pflegehilfe bzw. für Familienhilfe) verlangt; das Feld lässt jede Genehmigung genügen.
6. `WrSBBG/Anerkennung.lean` `drittstaatBedingung` gegen `ausgleichNoetig`: Klasse 3. Ein festgestelltes `nein` (kein wesentlicher Unterschied) wird bei Abs 7 zu `offen`, bei Abs 6 dagegen bleibt `nein`, obwohl beide Absätze „wenn“-Sätze sind. Docstring, Befund und Kommentar zu `drittstaat_nie_nein` sprechen nur vom „nicht festgestellten“ Unterschied, der Code und der Satz erfassen auch das festgestellte `nein`.
7. `WrSBBG/Anerkennung.lean` `nachweisFrisch`, `nachweis_grenze_februar`: Klasse 2. § 16 Abs 4: „nicht älter als drei Monate“. 30. 11. 2026 plus drei Monate ist der 28. 2. 2027, ein Sonntag; die Vorlage am Montag, 1. 3., ergibt fest `nein`. Ob das Ende rückt, sagt der Text nicht (offene Lesart); anders als bei der Entscheidungsfrist wird die Frage hier weder offen gehalten noch genannt.
8. `WrSBBG/Berufsberechtigung.lean` Kopf, Befund „Keine Berufsberechtigung ohne Einrichtung“: Klasse 3. Der Titel sagt das Gegenteil des Textes darunter, dass § 3 Abs 6 („darf ausschließlich im Rahmen einer Einrichtung ausgeübt werden“) keine Voraussetzung der Berechtigung ist.
9. `WrSBBG/Berufsberechtigung.lean` `wsbbg_vor_geltungsbeginn_offen`: Klasse 3. Docstring „auch für eine Person, der die Angaben fehlen“; bewiesen ist es für `beispielFach`, bei der alle Angaben `ja` sind.
10. `WrSBBG/Ausbildung.lean` Kopf, „Praktikum und Theorie“: Klasse 3. „1 200 Stunden Theorie“; § 11 Abs 1 nennt für die Theorie 1200 Unterrichtseinheiten, nicht Stunden. Dass „im Umfang von“ als Mindestwert gelesen wird, ist zudem nicht als Lesart ausgewiesen.
11. `WrSBBG/Uebergang.lean` Kopf, Befund „§ 18a“ und Zitat: Klasse 3. „alten Gesetz (LGBl. Nr. 4/2008)“; der Text sagt „LGBl. für Wien Nr. 4/2008, in der Fassung LGBl. für Wien Nr. 49/2018“. Die Auslassung „…“ im Zitat verschluckt gerade diese Fassung. Ebenso unbestimmt `Fragen/WrSBBG.lean` `frage_wien_altes_recht`.
12. `WrSBBG/Ausbildung.lean` gegen `Anerkennung.lean`: Klasse 3. „§ 14 … siehe `WrSBBG.Anerkennung`, nur teilweise“ und dort „ist nur als Eingabe benutzt“, zugleich „nicht modelliert“. In `Anerkennung` gibt es zu § 14 nichts; auch die im Kopf genannte Eingabe `gleichwertig` gibt es dort nicht (nur in `Uebergang.whhgHeimhelferin`).
13. `WrSBBG/Ausbildung.lean` „Nicht modelliert“: Klasse 2. § 12 Abs 5: „Für den Abschluss der Ausbildung ist weiters die erfolgreiche Ablegung … erforderlich“ ist eine Bestehensvoraussetzung, ebenso sind § 11 Abs 2 und 3 und § 12 Abs 2 und 3 (integrativer Bestandteil) keine bloßen Lehrinhalte. Als „Prüfungsart“ bzw. „Lehrinhalte“ ausgeschlossen; `beispiel_diplom_erfuellt` deckt nur Abs 1.
14. `WrSBBG/Uebergang.lean` Kopf: Klasse 4. „§ 18 Abs 1 bis 7 … regeln, welche Ausbildungen … als Qualifikationsnachweis gelten“ trifft auf Abs 1 (Anwendungsbereich) und Abs 2 (Führen der Bezeichnung) nicht zu. `altesRechtFortfuehrbar` nimmt den Beginn, nicht „den Stichtag“.
15. `WrSBBG/Ausbildung.lean` `fortbildung_fach_doppelt`: Klasse 4. Docstring nennt 16 und 32 Stunden, bewiesen ist nur das Verhältnis 2 zu 1. Kopf „Stichtage vor 2025“ meint vor dem 19. 11. 2025.
16. `Fragen/WrSBBG.lean` `frage_wien_fortbildung_heimhelferin`: Klasse 4. Die Frage sagt „16 Stunden Fortbildung“, § 13 Abs 1 verlangt „fachspezifische Fortbildungen“; das „Ja“ setzt das voraus.
17. Alle Köpfe: Klasse 4. § 17 (Zuwiderhandeln gegen § 13: Geldstrafe bis 3 600 Euro) steht weder im Modell noch unter „Nicht modelliert“.
18. `WrSBBG/Anerkennung.lean` `bestaetigungBis`, `entscheidungBis`: Klasse 4. Fristenden mit `Datum.plusMonate` statt über die Fristbausteine (`Grundlagen/Fristende.lean`, AGENTS.md „Fristen nie von Hand rechnen“).

## Offen (mit den erlaubten Quellen nicht prüfbar)

- Dokumentnummern `LWI…`, Fassungsdaten, das Inkrafttreten 19. 11. 2025 (als Lesart ausgewiesen) und die Angaben „keine Rechtssätze im RIS“.

## Geprüft und richtig

- Alter 18 für alle Stufen; 17 ergibt `nein`, am Geburtstag `ja` (Lesart ausgewiesen).
- Zahlen 200/200, 1200/1200/2 Jahre, 1800/1800/3 Jahre, jeweils einschließlich Grenzwert; 1199 UE, 1199 Stunden, ein Jahr ergeben `nein`; Diplom in zwei Jahren ergäbe `nein`.
- Fortbildung 16 bzw. 32 Stunden in zwei Jahren; 15 ergibt `nein`.
- Drei Monate: 31. 3. bis 30. 6.; 30. 11. bis 28. 2. (Klemmregel als Lesart ausgewiesen). Ein und vier Monate.
- Anpassungslehrgang höchstens zwei, Eignungsprüfung höchstens drei Durchgänge.
- § 16 Abs 6: lit a oder (beide Teile von lit b).
- § 18 Abs 2: „nur dann“ als notwendige Bedingung, nie `ja`; Stichtag 26. 7. 2009.
- § 18 Abs 5: zwei Semester, 470 UE, 360 Stunden oder Ersatz, Basisversorgung. Abs 4 mit Basisversorgung.
- § 18a: vor dem 19. 11. 2025 `ja`, ab diesem Tag `offen`.
- Die wörtlichen Zitate aus §§ 3, 10, 11, 12, 16 und 18 stimmen (zur Auslassung bei § 18a siehe Fund 11).
- Antworten der fünf Fragen decken sich mit der eigenen Lösung aus dem Text (Einschränkungen: Funde 11 und 16).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | behoben: `entscheidungFristGewahrt` nutzt `Fristende.rechtzeitigMitOderOhneVerschiebung`; 16. 5. 2026 ist `nein` (Beispiel) |
| 2 | behoben: `heimhelferUmfang` prüft zusätzlich die Aufteilung 120 / 80 (Beispiel `beispiel_heimhelferin_aufteilung`) |
| 3 | behoben: `umfangErfuellt` nimmt den Beginn der Ausbildung; vor dem 19. 11. 2025 begonnen ist `offen` |
| 4 | behoben: Feld `jahre` für Abs 4 und 6 (`familienhelferin_drei_jahre`) |
| 5 | behoben in den Feldbeschreibungen: Organisationsstatut durch Bescheid oder Erlass, je nach Absatz; welche Schule, ist Eingabe |
| 6 | behoben: `ausgleichNoetig` und `drittstaatBedingung` geben `ja` oder `offen`, nie `nein` (Sätze `drittstaat_nie_nein`, `ausgleichNoetig_nie_nein`) |
| 7 | als Lesart im Befund benannt: Altersgrenze ohne Verschiebung nach § 33 AVG; Beispiel 1. 3. 2027 `nein` |
| 8 | behoben: Befund-Titel |
| 9 | behoben: Docstring nennt die Beispielperson |
| 10 | behoben: Unterrichtseinheiten; „im Umfang von“ als Lesart ausgewiesen |
| 11 | behoben: Zitat vollständig, Fassung 49/2018 genannt; Frage-Antwort nennt die Fassung |
| 12 | behoben: § 14 nur noch als nicht modelliert; Gleichwertigkeit als Eingabe in `EWRFall` und `whhgHeimhelferin` |
| 13 | behoben: § 12 Abs 5 als Abschlussvoraussetzung ausgewiesen; § 11 Abs 2/3 und § 12 Abs 2/3 als nicht geprüft |
| 14 | behoben: Kopf zu § 18 Abs 1 bis 7; „Beginn“ statt „Stichtag“ |
| 15 | behoben: Docstring und Kopf (19. 11. 2025) |
| 16 | behoben: „fachspezifische“ in der Frage |
| 17 | behoben: § 17 in allen Köpfen unter „Nicht modelliert“ |
| 18 | teilweise: die Verschiebung läuft über `Grundlagen/Fristende`; das rechnerische Monatsende (`Datum.plusMonate`) bleibt als Baustein, ist im Befund benannt |

Offen bleibt wie im Bericht: Dokumentnummern, Fassungsdaten und das Inkrafttreten 19. 11. 2025 sind nicht gegen das RIS geprüft.
