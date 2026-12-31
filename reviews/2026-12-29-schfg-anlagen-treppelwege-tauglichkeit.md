# Review: SchFG Anlagen, Treppelwege, Untersuchung, Befähigungen (§§ 36, 47 bis 56, 73, 91 bis 109, 131 bis 152), 29. 12. 2026

Erst der Gesetzestext mit eigenen Antworten, dann das Modell. Mit einer Testdatei nachgerechnet: die Ausgaben zu 2 bis 5 und 7. Kein RIS-Abruf; Rechtsprechung nur aus gespeicherten Seiten. Grenztage (letzter Tag/Tag danach der Baufrist und des Verlängerungsansuchens, Samstag mit `.avg33`, Frühjahr 2020, 3 Jahre, 28 Tage, 30. 7./31. 7., 15. 1./16. 1., 6 Monate, 20 000 kg, 5 Jahre) stimmen mit der eigenen Lösung, außer bei 4. RS0118969 (§ 2 Z 19, Fußgänger untergeordnet) ist an den gespeicherten Seiten geprüft und trägt die Wiedergabe.

## Befunde

### Klasse 2 (falsches Ergebnis oder Widerspruch zum Text)

1. `Fragen/SchifffahrtAnlagen.lean`, `frage_verkauf_melden`: „Ich habe das Schiff verkauft. Muss ich das melden? Ja (§ 105 Abs 1)“. Mit dem Verlust der Verfügungsberechtigung erlischt die Zulassung (§ 106 Abs 1 Z 3); die Urkunde ist binnen zwei Wochen zurückzustellen (§ 106 Abs 3, Strafe § 114). Das fehlt, und § 105 gilt nur für zugelassene Fahrzeuge. Das Prüfblatt führt § 106 als „keine Wirkung“, das trifft nicht zu. Fix: Frage auf das zugelassene Fahrzeug stellen und die Rückstellung nennen (`SchFG.Zulassung`).
2. `Tauglichkeit.lean`, `zulassungUnion`, `Ziel.strecke`: Die Voraussetzungen des § 133 Abs 2 gelten für Schiffsführer, Matrosen, Steuerleute und Sachkundige, nicht für besondere Berechtigungen (Abs 1 nennt sie eigens, Abs 2 nicht). `.strecke` mit `ersteHilfe := false` ergibt `keinAnspruch`. Fix: bei `.strecke` nur Abs 4 rechnen, sonst `offen`.
3. `Anlagen.lean`, `benuetzungGesperrt`, `absehenZulaessig`: Nach § 2 Z 25 ist eine auch gewerblich genutzte Anlage keine Sportanlage. `sportanlage := true`, `gewerblich := true`, abseits der Wasserstraße ergibt `some false`; `schfg_benuetzung_grenzen` behauptet genau diesen Fall (`musterAnlage` ist gewerblich). Fix: `sportanlage && !gewerblich` bzw. Eingabe abfangen, Beispiel ändern; dasselbe bei `fristUndAnzeige`/`erloschen` als Annahme nennen.
4. `Anlagen.lean`, `absehenZulaessig`: Das zurückgerechnete Ende wird still nicht verschoben. Fristende 15. 10. 2026, Bescheinigung Montag 17. 8. (15. 8. ist Samstag): `unzulaessig`. AGENTS.md (Rückwärtsfristen mit Handlung): `offen` bis zum nächsten Werktag oder Rahmen als Eingabe.
5. `Untersuchung.lean`, `freiwilligeEichungMoeglich`: Für ein eichpflichtiges Fahrzeug `some false` („Eichung nicht möglich“), obwohl es gerade auf Antrag geeicht wird (§ 93 Abs 1). § 92 Abs 2 sagt dazu nichts. Fix: `Option Wertung`, pflichtig = „nicht nach diesem Absatz“, Name und Beispiel anpassen.

### Klasse 3 (fehlende Voraussetzung, Fall oder Beweis)

6. `Anlagen.lean`, `erloschen` (Z 5): Ein rechtzeitiges, noch unerledigtes Verlängerungsansuchen (§ 51 Abs 4) ist nicht eingebbar; nach Fristende kommt `ja`. Ob die Bewilligung dann schon erloschen ist, sagt der Text nicht. Fix: Eingabe, bei offenem Ansuchen `offen`.
7. `Anlagen.lean`, `zuWiderrufen`: Mahnungen nach dem Stichtag zählen (Stichtag 15. 3., zweite Mahnung 30. 3.: `ja`). Fix: `zweite ≤ stichtag`.
8. Köpfe `Anlagen`/`Untersuchung`, `## Rechtsprechung`: „§§ 52, 53 und 73“ bzw. „§§ 91, 93 und 105 nicht abgefragt“ ist überholt: Die zweite Abfrage liegt gespeichert vor (`R2-…`). Treffer: VwGH 2009/03/0105 (§§ 72, 53 Abs 1) und VwGH Ra 2016/03/0003 (§ 105 Abs 1 erfasst nur Änderungen seit der Zulassung). Nachtragen; im Prüfblatt fehlt das unter „siehe unten“.
9. `Tauglichkeit.lean`, `verlaengerungsnachweis`, Befund „Ein abgelaufenes Zeugnis kann ebenso verlängert werden“, `frage_ausweis_abgelaufen`: Kein Satz und keine Eingabe handelt vom Ablauf; das „Ja, auch abgelaufen“ ist nicht bewiesen. Fix: Parameter `abgelaufen` und Satz `f … true = f … false`.
10. `Anlagen.lean`, `anzeigeBewilligt`, `anzeige_statt_bescheid`: „Ohne Anzeige … gilt nichts als bewilligt“ widerspricht § 56 Abs 3 (Wasserübungsplätze brauchen keine Anzeige). Satzbeschreibung und Funktion auf Abs 1 und 2 einschränken.
11. `Anlagen.lean`, `absehenZulaessig`: Aussteller (Ingenieurkonsulent des Fachgebiets oder betraute Körperschaft) und Inhalt der Bescheinigung sind weder Eingabe noch ausgewiesene Annahme.
12. Sammelwertungen entgegen AGENTS.md: `erfordernisseOderInteressen`, `beruecksichtigt`, `nichtMoeglichOderUnzumutbar` (lässt im Namen „unzweckmäßig“ weg).

### Klasse 4 (Unschärfen)

13. `mahnabstandGenuegt`: 28 Tage sind eine Lesart ohne genannte Gegenlesart („Zeitraum zwischen“ kann 28 volle Zwischentage verlangen).
14. `rueckgabeNoetig` gibt nur `befristet` zurück (Identität, kein Modell).
15. „Jede Funktion rechnet ab …, gibt davor `none`“ (`Anlagen`): nicht für `ohneBewilligungsverfahren`, `fristUndAnzeige`, `mahnabstandGenuegt`, `zwangsrechtBesteht`.
16. `Untersuchung`, Befund „einzige Fall … Sportfahrzeug“: § 105 Abs 2 und 5 gilt auch für Unionszeugnisse und Kleinfahrzeuge; „einzige“ ist nicht belegt. `@key p93/abs7`: „gilt als Eichschein“ ist nicht gerechnet.
17. `Treppelwege`, Befund „Ein Anspruch auf Benützung folgt aus § 36 nicht“: steht nicht in RS0118969 und hat keinen Satz. `unterbleibenDarf` sagt am Montag nach einem Samstag-Ende `nein`, ohne die Verschiebung zu nennen.
18. `Anlagen`, Kopf: Eigene Wörter in „…“ („nicht eingetreten“) gehören in ‚…‘. § 55 Abs 1 Z 6: ob „mehr als drei Jahre“ auch für die gänzliche Zerstörung gilt, als Lesart nennen; eine beendete Unterbrechung (Z 6, ebenso Nichtbenützung Z 4) ist nicht eingebbar.

## Erledigung

| Nr | Was geschah |
|---|---|
| 1 | Frage ersetzt (`frage_umzug_melden`, Wohnsitzwechsel); § 106 Abs 1 Z 3 und Abs 3 im Kopf von `Untersuchung` unter „Nicht modelliert“, Prüfblatt berichtigt. |
| 2 | `zulassungUnion` bei `.strecke`: nur das vorhandene Zeugnis schließt aus, sonst `offen`; Beispiel. |
| 3 | `benuetzungGesperrt` und `absehenZulaessig` nehmen eine auch gewerbliche Anlage nicht als Sportanlage (§ 2 Z 25); Beispiel und Lesart 8. |
| 4 | `absehenZulaessig`: bis zum Werktag nach einem freien Ende `offen`; Beispiele. |
| 5 | `eichungNachAbs2` statt `freiwilligeEichungMoeglich`: `ja` oder `offen`. |
| 6 | Felder `ansuchenBaubeginnOffen`, `ansuchenVollendungOffen`: `erloschen` sagt dann `offen`. |
| 7 | Eine Mahnung nach dem Stichtag zählt nicht. |
| 8 | Rechtsprechung in den Köpfen nachgetragen, Prüfblatt ergänzt. |
| 9 | Befund gestrichen; Frage fragt nur nach dem Nachweis. |
| 10 | Docstring auf Abs 1 und 2 eingeschränkt, Abs 3 genannt. |
| 11 | Als Lesart 7 ausgewiesen. |
| 12 | Je ein Merkmal eine Wertung (`zuWiderrufen`, `anzeigeBewilligt`, `beseitigungspflicht`). |
| 13 | `mahnabstand28`: genau 28 Tage `offen`. |
| 14 | `rueckgabeNoetig` entfernt, § 152 Abs 2 als nicht modelliert begründet. |
| 15 | Satz zum Geltungsbeginn berichtigt. |
| 16 | Befund zu § 105 auf den Text beschränkt; § 93 Abs 7 („gilt als Eichschein“) unter „Nicht modelliert“. |
| 17 | Befund zum Anspruch gestrichen; `unterbleibenDarf` lässt den Werktag nach einem freien Ende `offen`. |
| 18 | Anführungen berichtigt; Lesart 6 (gänzliche Zerstörung, beendete Unterbrechung). |
