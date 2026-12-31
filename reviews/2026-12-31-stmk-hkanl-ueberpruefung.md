# Unabhängige Prüfung: StHKanlG 2021 und StHKanlVO 2021, Überprüfung und Inspektion

Geprüft gegen die Texte in Kraft am 31. Dezember 2026. Nicht gebaut, nicht gegen das RIS abgeglichen. Keine Rechtsauskunft.

## Schritt 1: eigene Antworten (vor den Rümpfen und Docstrings)

| Eingabe | Antwort aus dem Text |
|---|---|
| Erstprüfung 400 / 401 kW, fossil | einfach / umfassend (§ 20 Abs 1) |
| Erstprüfung 300 kW Stroh; BHKW 30 kW | umfassend; umfassend |
| wiederkehrend 999 / 1000 / 49999 / 50000 kW Brennstoffwärme | Gesetz: einfach / umfassend / umfassend / einfach, dagegen VO § 12 Abs 1 Z 3 |
| umfassend 1000 / 20000 / 20001 kW | 3 Jahre / 3 Jahre / jährlich |
| einfach über 20 MW | nicht erforderlich, jedes Jahr ist umfassend (§ 12 Abs 2) |
| Gas 25 / 26 kW; fossil 49 / 50 kW | 3 J / 2 J; 2 J / jährlich |
| Gas 20 kW mit nicht standardisiertem Biogas | Z 1 (3 J) und Z 3 (jährlich) stoßen zusammen |
| Warmwasserbereiter 20 / 100 kW fossil | Lücke (Gas: allenfalls Z 1) / Z 2 (2 J) gegen Z 3 (jährlich) |
| Raumheizgerät; unter 1 MW mit höchstens 250 h | keine Überprüfung (VO § 10 Abs 3 Z 1, Z 3) |
| Kontrolle 249 / 250 h | ja / nach Gesetz nein, nach VO von der Überprüfung ausgenommen |
| Inspektion 70 / 71 kW | nein / ja, alle 5 Jahre; Ausnahme nur mit Bescheid |
| Verlängerung 100 %/20 %; 101 %; 21 % (unter 1 MW, Erneuerung) | 5 J; 2 J; 2 J |
| Mängelfrist mittelgroße Anlage, Grenzwert verfehlt | keine 8-Wochen-Grenze (§ 23 Abs 1 Satz 2) |
| 7./8. 10. 2021 (Gesetz), 15./16. 10. 2021 (VO) | alte / neue Fassung |

## Schritt 2: Befunde

### Klasse 1 (falsches Ergebnis oder falsche Behauptung)

1. StmkHKanlVO/Ueberpruefung.lean:115-129 (auch StmkHKanlG/Ueberpruefung.lean:121-139): VO § 10 Abs 3 sagt „Von einer solchen Überprüfung bzw. Überwachung … ausgenommen sind“: Anlagen unter 1 MW als Ausfallreserve oder mit höchstens 250 Stunden, isolierte Lagen, „Raumheizgeräte“, bestehende Anlagen ohne mögliche Messöffnung. Das Modell kennt keine dieser Ausnahmen und gibt z. B. einem Kaminofen einen Turnus und eine Art; die Ausnahmen als Eingabe führen (§ 19 Abs 1 StHKanlG behält sie ausdrücklich vor).
2. StmkHKanlVO/Ueberpruefung.lean:42-43: Der Kopf sagt, die Ausnahmen für Ausfallreserven und wenige Stunden hingen an „§ 21 Abs 3“ und würden dort als Nachweis geführt, andere lägen in einer Verordnung „nach § 3 Abs 2“. Falsch: Sie stehen in VO § 10 Abs 3; § 21 Abs 3 StHKanlG ordnet eine Kontrolle an und befreit von nichts. Absatz berichtigen.
3. StmkHKanlG/Ueberpruefung.lean:30-31: „die übrige Überprüfung bleibt“ bei 250 oder mehr Stunden. Bei genau 250 h und unter 1 MW nimmt VO § 10 Abs 3 Z 1 („nicht mehr als 250 Stunden“) die Anlage aus, während § 21 Abs 3 („weniger als 250 h/a“) keine Kontrolle verlangt. Den Grenzfall nennen.
4. StmkHKanlVO/Ueberpruefung.lean:117: Ab 1 MW immer `offen`, auch über 20 MW. Dort ist nach § 12 Abs 1 Z 3 jedes Jahr umfassend zu prüfen, und nach § 12 Abs 2 ist dann „eine einfache Überprüfung nach § 11 nicht erforderlich“. `offen` auf den Bereich bis 20 MW beschränken.
5. StmkHKanlVO/Ueberpruefung.lean:126: `gas && nennKW < 26` gibt 3 Jahre ohne Blick auf den Brennstoff. § 11 Abs 1 Z 3 sagt „jährlich“ für Feuerungen unter 50 kW mit „nicht standardisierten biogenen Brennstoffen“ (Biogas nach § 2 Z 12.3 lit a, Holzgas). Die Lesart im Kopf behandelt nur Z 1 gegen Z 2; für diesen Fall `offen` geben.
6. StmkHKanlG/Ueberpruefung.lean:43: „Die Verlängerung der Mängelfrist, die an die Verwaltungsbehörde gebunden ist (§ 23 Abs 4 und 5)“. Abs 4 (Verständigung) und Abs 5 (Bescheid, Stilllegung) enthalten keine Verlängerung. Satz streichen.
7. StmkHKanlG/Begriffe.lean:50: „nach denen § 11 und § 21 der Verordnung unterscheiden“. VO § 21 ist das Außerkrafttreten; gemeint sind § 11 und § 12.

### Klasse 2 (fehlende Ausnahme oder Grenze)

8. StmkHKanlG/Ueberpruefung.lean:155-159: § 23 Abs 1 Satz 2 setzt bei mittelgroßen Anlagen mit verfehlten Emissionsgrenzwerten eine Frist, dass diese „ohne vermeidbare Verzögerungen wieder eingehalten werden können“. Das Modell gibt auch dort `some 8`, und der Satz steht nicht unter „Nicht modelliert“; als Eingabe führen.
9. StmkHKanlVO/Ueberpruefung.lean:121-124: Ein Warmwasserbereiter ab 50 kW mit Brennstoff erhält 2 Jahre. Er kann zugleich „Feuerungsanlage … ab 50 kW“ (Z 3, jährlich) sein, und diese Kollision nennt keine Lesart.

### Klasse 3 (Wortlaut, Docstring)

10. StmkHKanlVO/Ueberpruefung.lean:12-13: LGBl. Nr. 95/2021 habe § 11 und § 12 geändert. § 20a Abs 2 nennt nur „§ 11 Abs. 1 und 5, § 12 Abs. 6“; § 12 Abs 1 ist nicht darunter, `none` vor dem 16. 10. 2021 ist dort nur eine Modellgrenze.
11. StmkHKanlVO/Ueberpruefung.lean:146-147: Vor dem 16. 10. 2021 kommt `nichtGeregelt`, das laut Zeile 97 eine Lücke im Text bedeutet. Die frühere Fassung ist nur nicht gelesen; einen eigenen Ausgang oder `none` verwenden.
12. StmkHKanlVO/Ueberpruefung.lean:206-211: „Gesetz und Verordnung widersprechen sich hier nicht“ ist weiter als der Satz. Bewiesen ist nur, dass `umfassend` nicht `nichtHier` ist; die einfache Prüfung in Zwischenjahren lässt das Modul selbst offen.

### Klasse 4 (Kleinigkeiten)

13. StmkHKanlG/Begriffe.lean:37: `@key` für § 2 Z 13 ohne zugehörige Definition.
14. StmkHKanlG/Ueberpruefung.lean, „Nicht modelliert“: §§ 22 und 24a fehlen in der Aufzählung.
15. Fragen/StmkHKanl.lean:52-53: Bei den acht Wochen fehlt „außer bei Gefahr im Verzug“. Sonst stimmen die Antworten mit dem Modell überein und beginnen mit Ja oder Nein.

Ohne Befund: die Zahlengrenzen 400/401, 1000, 20000/20001, 50000, 70/71, 26, 50 kW, 100/101 %, 20/21 %; die Lesarten (d), (e), (f), (g); (c) ist als Lesart ausgewiesen; keine Frist gegen den Kopf berechnet.

Gegengeprüft: PRUEFBLATT Tabelle 3 (Rechtsprechung): nicht wiederholt, offen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (§ 10 Abs 3 VO fehlt) | behoben: `StmkHKanlG.Ueberpruefung.verordnungsAusnahme` (vier Tatsachen, Ausfallreserve oder bis 250 h nur unter 1 MW), Art `ausgenommenVO` in `erstpruefung` und `wiederkehrend`; Satz `ausfall_ausgenommen`, `ausfall_nur_unter_1mw` |
| 2 (Ausnahmen § 21 Abs 3 zugeschrieben) | behoben: Kopf nennt § 10 Abs 3 VO; Gesetz § 21 Abs 3 bleibt die Kontrolle bei nachgewiesenen Stunden unter 1 MW |
| 3 (genau 250 h) | behoben: Kopf unterscheidet „weniger als 250“ (§ 21 Abs 3 StHKanlG) und „nicht mehr als 250“ (§ 10 Abs 3 VO, Ausnahme) |
| 4 (über 20 MW `offen`) | behoben: `einfach` gibt über 20 MW `nichtHier` (Satz `ab_1mw_offen`, zweiter Teil) |
| 5 (Gas unter 26 kW mit nicht standardisiertem Brennstoff) | behoben: Z 1 nur für fossile/standardisierte Brennstoffe; Satz `gas_nicht_standardisiert_jaehrlich` |
| 6 (Gesetzeskopf nennt § 23 Abs 4 und 5 als Verlängerung) | behoben: Nicht-modelliert-Punkt nennt die behördlichen Anordnungen |
| 7 (Begriffe: „§ 21 der Verordnung“) | behoben: Docstring nennt § 11 der Verordnung |
| Klasse 2: § 23 Abs 1 Satz 2 (mittelgroß) | behoben: `mangelfristHoechstWochen` mit zweitem Parameter; Satz `mangel_frist` |
| Klasse 2: Z 2 gegen Z 3 bei Warmwasser ab 50 kW | nicht als Widerspruch übernommen (Z 2 und Z 3 trennen nach dem Brennstoff; die Z 3 nennt nur Feuerungsanlagen ab 50 kW); im Kopf als Lesart ausgewiesen |
| Klasse 3: Novellen-Aussage zu § 12 Abs 1 | behoben: Kopf nennt die von § 20a Abs 2 genannten Absätze |
| Klasse 3: `nichtGeregelt` für nicht gelesene Fassung | belassen: der Kopf sagt, dass die frühere Fassung nicht gelesen ist |
| Klasse 3: Docstring „widersprechen sich nicht“ | behoben: Satz `hkanl_einklang_umfassend` beschreibt nur, was er beweist |
| Schritt 2: Rechtsprechung nicht gegengeprüft | offen: Abfrage nach Norm für §§ 1, 21, 24 StHKanlG und §§ 12, 13, 13a StHKanlVO fehlt (siehe PRUEFBLATT Tabelle 3); im Kopf als offen benannt |

## Zweite Gegenprüfung

Funde in Kurzform, je mit Erledigung. Wo sie einer früheren Erledigung widersprechen (Warmwasserbereiter, nicht standardisiertes Gas),
gilt diese Tabelle.

| Fund | Erledigung |
| --- | --- |
| Docstring: 20 bis 50 MW „alle drei Jahre“ | behoben: `hkanl_einklang_umfassend` beweist beide Intervalle (bis 20 MW drei Jahre, darüber jährlich), mit Beispiel |
| Gas unter 26 kW mit nicht standardisiertem Brennstoff still jährlich | behoben: `offen` (`gas_nicht_standardisiert_offen`) |
| Warmwasserbereiter unter 26 kW und ab 50 kW (§ 2 Z 18 StHKanlG) | behoben: `offen`; ab 50 kW mit nicht standardisiertem Brennstoff jährlich (beide Striche der Z 3) |
| Genau 250 Stunden: zweijährliche Kontrolle nach der Verordnung | behoben in der Prosa (Kopf, Satz); die Pflicht selbst bleibt ausdrücklich nicht modelliert |
| Befundzeile verkürzt oder falsch (umfassend, Brennstoffe, Ausnahmen, Überschreitung) | neu gefasst |
| Fristenzeile ohne Verlängerung | Verlängerung im Klammertext genannt |
| Frage zur Verlängerung ohne Nachkontrolle und Gefahr im Verzug | Frage, Antwort, Kopf und Docstring ergänzt |
| `ausfall_ausgenommen` setzt nur das Flag | Satz verwendet `verordnungsAusnahme` |
| § 24a behauptet, aber nicht genannt | unter „Nicht modelliert“; Befundzeile eingeschränkt |
| Allgemeine Docstrings, Sätze nur für einen Tag | Sätze zu Geltungsbeginn, Genehmigungspflicht und Kontrolle ab 1 MW über alle Tage, mit Beispielen |
| `inspektionsIntervall` vor dem Stichtag `nichtGeregelt` | `none`; der Ausgang `nichtGeregelt` entfällt |
| Prosa: § 1 Abs 3, Messöffnung, Stichtag je Funktion, § 23 Abs 1 Satz 2, Umkehrschluss aus § 12 Abs 2, Ausnahmen in den Fragen, Gebäudeheizung, Begriffslücke | angepasst |
| Wortlautzitate in den Köpfen nicht wörtlich | wörtlich gefasst |
| Modultabelle nennt mit `decide` bewiesene Grenzsätze als Schlüsselsätze | belassen: es sind die Grenzfälle der Regeln, keine bloßen Entfaltungen mit `rfl` |
