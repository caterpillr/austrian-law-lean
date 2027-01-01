# Review: Pflichtschulen OÖ und Steiermark (Sprengel, Erhaltungsbeiträge, Cluster, Schulliegenschaften)

Keine Rechtsauskunft. Gegenprüfung nach `.agents/skills/semantische-pruefung/SKILL.md`.

## Schritt 1: eigene Antworten (blind, nur Gesetzestext und Signaturen)

1. OÖ, Antrag 7. 7. 2027 für Besuch ab 6. 9. 2027: Nein (§ 47 Abs 1, letzter Tag 6. 7.). Vorbehalt: Abs 3 (gemeindeinterner Fall) kennt für den Antrag keine Frist.
2. Mindestzahl unterschritten: Nein (§ 47 Abs 4 Z 2; die Ausnahme „es sei denn“ gehört nur zu Z 1). Nicht für Berufsschulen (Abs 7), andere Länder und Ausgeschlossene (Abs 8).
3. Acht Kinder: Offen. Die Schwelle von acht gilt je Maßnahme (§ 3b Abs 2 und 3); bei 4 + 4 ist keine erreicht.
4. Zustellung 1. 3. 2027, Einspruch 16. 3.: Nein (letzter Tag Montag, 15. 3.). Vorbehalt Postlauf (§ 33 Abs 3 AVG), falls anwendbar.
5. Zuschuss über 3.000 Euro je Gruppe: Nein (§ 37a).
6. Privatschule: Nein, auch mit Zustimmung (§ 53 Abs 2 letzter Satz), für Lehrpläne allgemein bildender Pflichtschulen.
7. Fünf Wochen Auslagerung: Nein nach § 53 Abs 6 (höchstens vier Wochen); mit Verwendungsbewilligung nach § 51 Abs 2 wäre eine andere Nutzung denkbar.
8. Neun Schulen: Nein (§ 10a Abs 2).

Randtage: § 47 Abs 1 bei Beginn 4. 9. 2027: Sonntag 4. 7. sicher rechtzeitig, 5. 7. allenfalls offen (Rückwärtsfrist). Beginn 30. 4. 2027: letzter sicherer Tag 28. 2. (Sonntag), 1. 3. allenfalls offen. § 47 Abs 6: Fristbeginn = späterer von Antrag und Beginn minus drei Monate. § 51 Abs 3: Zustellung 12. 3. 2027, Ende wegen Karfreitag und Ostern erst 30. 3. (falls § 33 Abs 2 AVG gilt). § 53 Abs 2 Stmk: 1. 7. bis 30. 9. drei Monate, bis 1. 10. länger. § 25 Abs 3 OÖ: 405 Stunden, mindestens 365. § 27b/§ 10a: 200 und 2.500 zulässig, Zustimmung ZA ab 1.301 Schülern oder 4 Schulen.

## Schritt 2: Funde

Pfade unter `AustrianLawLean/`. F1 und F2 sind mit `#eval` bestätigt.

### Klasse 1 (falsches Ergebnis)

**F1. `StmkPflSchErhG/Schulliegenschaften.lean`, `mitverwendung`: Die Bewilligung überspringt Einvernehmen und Beeinträchtigung, auch bei kurzer Mitverwendung.**
§ 53 Abs 2 verlangt für die längstens drei Monate währende Mitverwendung das Einvernehmen mit der Schulleitung und keine Beeinträchtigung; die Bewilligung nennt Satz 3 nur für die länger währende oder dauernde. Gegenbeispiel: `musterMitverwendung` (zwei Monate) ohne Einvernehmen, `beeintraechtigtNicht := .nein`, mit Bewilligung ergibt `zulaessig`.
Vorschlag: Bewilligung nur im Zweig „länger als drei Monate“ auswerten. Ob dort Einvernehmen und Nicht-Beeinträchtigung zusätzlich gelten, sagt der Text nicht; fehlen sie, `offen`. Gegenbeispiel als Satz aufnehmen.

**F2. `StmkPflSchErhG/Schulliegenschaften.lean`, `widmungAufhebbar`: Privatschulverbot bei der Entwidmung fehlt.**
§ 53 Abs 2 letzter Satz verbietet auch „die Entlassung aus der Schulwidmung zum Zwecke des Betriebes“ einer solchen Privatschule. `widmungAufhebbar .ja .nein = .ja` gilt unabhängig vom Zweck. Auch Kopf („Lesarten“, Zusammenfassung) und Befund nennen nur die Mitverwendung.
Vorschlag: Eingabe für diesen Zweck, Ergebnis dann `.nein`.

**F3. `Fragen/PflichtschulenOoeStmk.lean`, `frage_ooe_deutschfoerderung`: „Ja“ trifft nicht jeden Fall.**
§ 3b Abs 2 und 3 verlangen je acht Kinder, bei denen die Feststellung die Klasse bzw. den Kurs ergeben hat. Bei vier und vier ist keine Schwelle erreicht: integrativer Unterricht. Außerdem gibt es an Berufsschulen keine Förderklassen (§ 3c). Der Satz belegt nur zwei homogene Gruppen zu je acht.
Vorschlag: Frage auf „acht Kinder einer allgemein bildenden Pflichtschule, alle mit demselben Ergebnis“ einschränken, oder Antwort „Offen“.

### Klasse 2 (irreführend)

**F4. Schulliegenschaften, `mitverwendung`, Zweck `schulfremd`: § 53 Abs 3 führt zu `unzulaessig`.**
Abs 3 lässt Mitverwendungen für Volksbildung, körperliche Ertüchtigung und Berufsfortbildung allgemein durch Verordnung zu. „Nicht modelliert“ nennt Abs 3, das Modell sagt aber für einen Turnverein über ein Jahr ohne Einzelbewilligung „unzulässig“. Vorschlag: eigener Zweck (oder Eingabe „durch Verordnung zugelassen“) mit `nichtGeregelt` oder `zulaessig`.

**F5. `frage_stmk_privatschule`, Kopf und Befunde der Datei: „Lehrplan einer Pflichtschule“.**
Das Verbot gilt nur für den Lehrplan einer **allgemein bildenden** Pflichtschule. Eine Privatschule nach Berufsschullehrplan ist nicht erfasst. Vorschlag: Wort ergänzen (auch beim Satz „Eine … überwiegend nach Pflichtschullehrplan geführte Privatschule“).

**F6. `OOePflichtschulorgG/Organisation.lean`, `foerderung`: `.integrativ 0` im Kursfall.**
§ 3b Abs 3 letzter Satz sagt nur „integrativ“. Die 0 macht aus Schweigen eine Zahl. Vorschlag: `integrativ (stundenParallel : Option Nat)`, im Kursfall `none`.

**F7. `OOePflichtschulorgG/Sprengelfremd.lean`, `entscheidungsfristLaeuft`: „läuft“ schon vor Fristbeginn.**
Antrag 1. 3. 2027, Beginn 6. 9. 2027, Tag 1. 5. 2027 ergibt `some .ja`, die Frist beginnt nach Abs 6 aber erst am 6. 6. Vorschlag: vor dem Beginn `.nein`/`none`, oder in `…NochNichtAbgelaufen` umbenennen und den Docstring anpassen.

### Klasse 3 (Lücke)

**F8. `Sprengelfremd.bewilligungsfrei`: Verweis in § 47 Abs 2 letzter Satz fehlt.** Abs 4 Z 2 und 3 sowie Abs 5 Z 1 gelten sinngemäß für die Zustimmung der Leitungen. Weder Eingabe noch „Nicht modelliert“. VwGH Ro 2023/10/0004 sagt, die Abs 4 und 5 stellten auf das Verfahren der Bildungsdirektion ab und nicht auf die Zustimmung der Leitungen; der Wortlaut des Abs 2 verweist trotzdem. Vorschlag: mindestens als Lesart bzw. nicht modelliert ausweisen.

**F9. `Sprengelfremd`, Abs 3:** Der Antrag der Eltern nach Abs 3 hat keine Frist; die zwei Monate binden dort die Mitteilung der Schulleitung. Der Docstring von `antragRechtzeitig` („Abs 1 und Abs 3: … Antrag oder die Mitteilung“) lädt dazu ein, den Antrag nach Abs 3 als verspätet zu rechnen. Vorschlag: „Antrag nach Abs 1, Mitteilung nach Abs 3“; Abs 3 Antrag ausdrücklich ohne Frist.

**F10. `Organisation.foerderung`, Abs 4:** „auf Anweisung der Schulleitung in Absprache mit den beteiligten Lehrpersonen“ ist weder Eingabe noch Annahme; das Konzept allein ergibt `abweichungMoeglich`.

**F11. `Organisation`, § 3c:** Der Kopf nennt den Paragraphen, gerechnet wird nur „höchstens vier“. Die Schwelle über § 3b Abs 3 (acht) und § 3c Z 1 (auch ordentliche Schüler, „können“) fehlen und stehen nicht unter „Nicht modelliert“.

**F12. `Erhaltungsbeitraege`:** Nicht ausgewiesen sind: Stichtag 15. Oktober und Zurechnung zur Wohnsitzgemeinde (§ 51 Abs 2; bei Berufsschulen steht nur Z 2, 4, 5, auch Z 3 fehlt), Beitragspflicht nach Abs 1 (Gemeinde ist nicht selbst Erhalter), Vorrang der Vereinbarung (Abs 3 und 4: Aufforderung und Einspruch nur ohne Vereinbarung; VwGH 2010/10/0006.X01 behandelt gerade das und fehlt), Bedingung der Vorauszahlungen in Abs 4. Der Postlauf (§ 33 Abs 3 AVG, falls anwendbar) beim Einspruch fehlt ebenfalls.

**F13. `StmkPflSchErhG/Cluster.zuschussCent`:** „öffentliche allgemein bildende Pflichtschule“ und „auf Antrag“ sind weder Eingabe noch Annahme. `widmungAufhebbar` hat die Bewilligung der Bildungsdirektion („nur mit Bewilligung“) nicht als Eingabe.

**F14. Identität und Konstanten** (AGENTS.md: kein Modell): `aufhebungVonAmtsWegen` (Identität), `auszahlungBis`, `kursStundenAllgemein`, `gemeindeVertreter`. Entweder Bedingungen dazunehmen oder als ausgewiesen kennzeichnen.

### Klasse 4 (Prosa, Kleinigkeiten)

**F15.** `Cluster.lean`, „Geltungsbeginn“: § 57 Abs 18 Z 1 betrifft bei § 10a nur Abs 5. Die gerechneten Abs 2 bis 4 stammen aus LGBl 72/2018 (Abs 14 Z 1, 1. 9. 2018). `none` davor ist vorsichtig, die Begründung aber falsch. `Schulliegenschaften`: Abs 3 und 5 gelten in der Fassung 72/2018 erst ab 1. 1. 2019 (Abs 14 Z 2); Abs 6 schon seit 2006.

**F16.** `ab_acht_eingerichtet` beweist nur „nicht integrativ“; Name und Befund („nicht Ermessen“) sagen mehr. Vorschlag: Satz `= some .deutschfoerderklasse ∨ = some .deutschfoerderkurs`. Befund „Klassen ein Semester“ hat weder Definition noch Satz.

**F17.** `frage_stmk_auslagerung`: „Nein“ gilt für die Auslagerung nach § 53 Abs 6; eine Nutzung mit Verwendungsbewilligung (§ 51 Abs 2) ist ein anderer Weg. Vorschlag: „Nicht auf Grund dieser Bestimmung“. Der Befund „Nach der Ersatzunterbringung … sagt der Text nichts weiter“ ist unverständlich und passt nicht zu `.nein` ab Tag 29.

**F18.** `frage_ooe_mindestzahl`: gilt nicht für Berufsschulen, Kinder aus anderen Bundesländern und Ausgeschlossene (Abs 1, 7, 8). „Volksschule in Oberösterreich, Kind wohnt in Oberösterreich“ ergänzen. `frage_stmk_cluster`: „Pflichtschulcluster“ statt „Schulcluster“ (§ 10b verweist auf Bundesrecht).

**F19.** `Erhaltungsbeitraege`, Lesart „Stichtag der Kopfquote“ handelt von Rundung, nicht vom Stichtag. § 64 steht nicht in der Fassungszeile. Das VwGH-Zitat zur Fälligkeit gehört zu nichts Modelliertem. `Sprengelfremd`, Kopf: Satz „verlangt die Bewilligung, die … zu beantragenden Bewilligung ist“ ist verunglückt.

**F20.** `Organisation.lean`, `Cluster.lean`, `Schulliegenschaften.lean` und `Grundlagen/Pflichtschulcluster.lean` haben keinen Abschnitt `## Rechtsprechung`. Für die Steiermark enthält die Falldatei nur Entscheidungen zu anderen Paragraphen (§§ 23, 35, 37 u. a.); das sollte mit Suchangabe dastehen.

## Geprüft ohne Fund

* Alle Rechtsprechungszitate in `Sprengelfremd` (Ro 2023/10/0004, 2002/10/0149) und `Erhaltungsbeitraege` (2010/10/0174, 2010/10/0006) stimmen wörtlich.
* Suche zu § 47 in der Falldatei wiederholt: 2000/10/0180 (X03, X04, Abwägung) ist nicht zitiert, ändert aber nichts am Modell.
* Normzitate in „…“ in den Modulköpfen stimmen mit den Texten überein.
* § 47 Abs 1 (Rückwärtsfrist: Abweichung von Schritt 1, wo der 5. 7. noch als offen galt; das Modell lässt nur 3. und 4. 7. offen und sagt ab 5. 7. nein. Das folgt der Hausregel in `Grundlagen/Fristende` und ist kein Fund), Abs 4 und 5, Abs 6 Fristbeginn; Clustergrenzen 8, 200, 2.500, 1.300, 3; § 25 Abs 2 und 3; § 37a Grenzen; § 33 Schwelle; § 46 Abs 9; § 53 Abs 6 Grenze 28 Tage.
* Nicht neu gebaut oder vollständig geprüft: `lake build` und das Gate (nicht Teil dieses Auftrags).

## Erledigung

| Fund | Was geschah |
|---|---|
| F1 | `Schulliegenschaften.mitverwendung`: Eine Bewilligung wirkt nur bei längerer Dauer; bis drei Monate zählen Einvernehmen und Unschädlichkeit, lange ohne eines davon `offen`. Beispiele ergänzt. |
| F2 | `widmungAufhebbar` hat die Eingabe Privatschulbetrieb (dann `nein`). |
| F3 | Frage auf acht Kinder derselben Förderung und eine Deutschförderklasse eingeschränkt. |
| F4 | Neue Eingabe `durchVerordnungZugelassen` (Abs 3). |
| F5 | ‚Allgemein bildende‘ in Frage und Befund ergänzt. |
| F6 | Kursfall unter acht: Wochenstunden `none`. |
| F7 | `entscheidungsfristLaeuft` ist vor dem Fristbeginn `nein`, mit Beispiel. |
| F8 | Unter „Nicht modelliert“ ausgewiesen. |
| F9 | Docstring von `antragRechtzeitig`: Abs 3 nennt für den Antrag keine Frist. |
| F10 | Eingabe heißt `konzeptAngewiesen`, Anweisung und Absprache im Docstring. |
| F11, F12 | Unter „Nicht modelliert“ ausgewiesen; die Vereinbarung ist Eingabe von `festsetzung`, die Bedingung der Vorauszahlung steht am `vorauszahlung`. |
| F13 | Antrag und Schulart beim Zuschuss, Bewilligung bei der Widmung im Text genannt. |
| F14 | Identität und Konstanten entfernt. |
| F15 | Geltungsbeginn von § 10a und § 53 Abs 3, 5 richtiggestellt. |
| F16 | Satz beweist jetzt, welche Förderung eingerichtet wird; ‚ein Semester‘ aus den Befunden. |
| F17, F18 | Fragen nennen ihre Annahmen. |
| F19, F20 | Abschnitte ‚Rechtsprechung‘ ergänzt. |

Zusätzlich aus der Durchsicht aller Paragraphen: Für den gemeinsamen Schulausschuss der Stadt Graz gilt § 47 StPEG (neun
Mitglieder der Gemeindevertretung); `gemeindeVertreter` und `leiterZahlEingehalten` haben dafür eine Eingabe. Praxisschulen
(§ 1 Abs 2 beider Gesetze), Bundesschul-Cluster (§ 27c Oö, § 10b Stmk) und Gebietskörperschaften anderer Länder (§ 54 Oö) stehen
unter „Nicht modelliert“.
