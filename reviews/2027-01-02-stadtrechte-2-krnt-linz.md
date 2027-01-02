# Review: Stadtrechte Klagenfurt und Linz (`KrntKStR`, `OoeLinzStatut`, `Fragen/StadtrechteKrntLinz`)

Semantische Gegenprüfung vom 2. Jänner 2027 (Rechtstext gegen Lean und Prosa). Zuerst Text und Signaturen, dann die Module.
Kein Build, kein Gate, keine RIS-Abfrage; die Rechtsprechungsangaben der Köpfe sind nicht nachgeprüft. Keine Rechtsauskunft.

## Funde

Klasse 1: falsches Ergebnis oder falsche Lesart. Klasse 2: fehlende Bedingung oder irreführende Behauptung. Klasse 3: Wortlaut, Doku.

| Nr | Kl. | Datei, Deklaration | Gesetzessatz (wörtlich) | Fund und Vorschlag |
|---|---|---|---|---|
| 1 | 1 | Linz `einberufungVorlauf` (`imSitzungsplan`), Docstring, „Nicht modelliert“, `@nicht-modelliert p15/abs1a` | § 15 Abs 1a: „für die Verständigung der Mitglieder des Gemeinderates von der Abhaltung einer Sitzung, die im Sitzungsplan aufscheint, ist Abs. 1 letzter Satz nicht anzuwenden.“ Letzter Satz von Abs 1: „Auf die Zustellung der Einberufung sind die Bestimmungen des Zustellgesetzes … über die Ersatzzustellung anzuwenden.“ | Ausgenommen ist nur die Ersatzzustellung, nicht die Frist von fünf Tagen oder 24 Stunden (Satz 2). Das Modell gibt bei `imSitzungsplan = true` immer `offen` (auch bei 2 Stunden, wo `nein` feststeht), und die Prosa „eine Sitzung im Plan braucht keine Verständigung nach Abs 1“ ist falsch. Vorschlag: Parameter streichen, `vorlaufLinz` gilt auch für Plansitzungen; Prosa und Tag berichtigen. |
| 2 | 1 | Fragen `frage_linz_aufloesung_28_von_40` | § 18 Abs 4: „Sind weniger als 41 Mitglieder des Gemeinderates anwesend, so ist neuerlich eine Sitzung einzuberufen, bei der für die Behandlung der im Abs. 3 Z 1 bis 7 aufgezählten Angelegenheiten die Bestimmung des Abs. 1 gilt.“ | Die Frage nennt keine erste Sitzung, die Antwort ist „Nein“. In der zweiten Sitzung genügen 28 von 40 (`aufloesungW true 28 40 = .ja`). Vorschlag: „… in der ersten Sitzung …“ in die Frage, Antwort um die zweite Sitzung ergänzen. |
| 3 | 1 | Linz `stadtraete`, `stadtsenatStimmberechtigt`, `stadtsenat_acht_stimmen`, Befund 2 | § 28 Abs 1: „Ein(e) direkt gewählte(r) Bürgermeister …, der (die) einer Fraktion angehört, die nach Abs. 3 keinen Anspruch auf Vertretung im Stadtsenat hat, ist beratendes Mitglied des Stadtsenats; die Zahl der Stadträte … erhöht sich in diesem Fall um eins.“ § 27 Abs 4: „In allen übrigen Fällen ist der (die) neu gewählte Bürgermeister (Bürgermeisterin) beratendes Mitglied … und in die Gesamtzahl der stimmberechtigten Mitglieder … nicht einzurechnen; bei … [einem], dessen (deren) Fraktion … ein Anspruch auf Vertretung im Stadtsenat zukommt, gilt das aber nur bis …“ | `stadtraete bgmBeratend` macht aus „beratend“ allein fünf Stadträte. Ein nachgewählter Bürgermeister kann nach § 27 Abs 4 beratend sein, auch mit Anspruch der Fraktion; § 28 Abs 1 Satz 3 erhöht dann nichts. „Acht stimmberechtigte, gleich ob …“ gilt so nicht. Vorschlag: Parameter „direkt gewählt, Fraktion ohne Anspruch“ nennen, § 27 Abs 4 als nicht modelliert oder `none`; Befund und Docstring einschränken. |
| 4 | 2 | Linz Kopf, Befund 1, Modultabelle, `site/module.md` | § 18 Abs 4 (oben) | `aufloesung_zweite_braucht_31` gibt es nicht. Vorschlag: Satz beweisen (`aufloesungW true z a = .ja → 31 ≤ a`) oder Namen streichen und `module_erzeugen.py` neu laufen lassen. |
| 5 | 2 | Klagenfurt `stadtsenatBeschlussfaehigW`, `stadtsenatBeschluss`, `umlaufGueltigW`, `beginn64`; Kopf „Geltungsbeginn“ (beide Module und Linz) | Kopf: „Für einen Stichtag vor dem Geltungsbeginn antworten die Funktionen mit `none`.“ | Die drei § 64-Funktionen haben keinen Stichtag, `beginn64` wird nirgends verwendet. Auch die `…W`-Funktionen antworten ohne Datum. Vorschlag: datierte Fassungen mit `seit beginn64` ergänzen, Kopfsatz auf diese einschränken. |
| 6 | 2 | Klagenfurt Befund 3 (Umlauf), Docstring `umlauf_fuenf_stimmen` | § 64 Abs 6: „mit der Stimme des Bürgermeisters und mindestens vier weiteren Stimmen - hat der Bürgermeister kein Stimmrecht (Abs. 3), mit mindestens fünf Stimmen -“ | „ohne Stimme des Bürgermeisters sind es ebenfalls fünf Stimmen“ ist falsch, wenn er stimmberechtigt ist und nicht zustimmt: dann genügt keine Zahl (der Code ist richtig). „vier Stimmen genügen nie“ ist nur für `eingerechnet = false` gezeigt. Vorschlag: „hat er kein Stimmrecht, sind es fünf; hat er eines, muss seine Stimme dabei sein“; Allsatz `ja < 5 → … ≠ .ja` beweisen. |
| 7 | 2 | Klagenfurt `beschlussfaehigErsteW`, `…ZweiteW`, `beschluss`; Linz `beschluss` | § 37 Abs 1: „Der Gemeinderat ist, sofern die Gesetze nicht anderes bestimmen, beschlußfähig, …“; § 38 Abs 1: „Für einen Beschluß ist, sofern die Gesetze nicht anderes bestimmen, die einfache Mehrheit …“; Linz § 18 Abs 2: „soweit das Gesetz nicht anderes bestimmt“ | Der Vorbehalt fehlt als Eingabe; Linz `beschlussfaehigW` hat dafür `andersBestimmt`. `beschluss .ja 23 45` nimmt auch eine Auflösung an (dort zwei Drittel, § 20 Abs 2 bzw. § 18 Abs 3). Vorschlag: überall `andersBestimmt` mit `offen`. |
| 8 | 2 | Klagenfurt `einberufungVerlangt` | § 35 Abs 1: „wenn wenigstens elf Mitglieder des Gemeinderates dies unter Vorschlag der Tagesordnung verlangen.“ | Der Vorschlag der Tagesordnung fehlt als Eingabe; die Schwester `sitzungAufVerlangen` hat `formgerecht`. Außerdem steht `@key p35/abs1` neben `@nicht-modelliert p35/abs1`. |
| 9 | 2 | Linz `sitzungAufVerlangen` | § 15 Abs 3: „… eine Sitzung so einzuberufen, daß sie innerhalb von zwei Wochen nach Einlangen des Antrages stattfinden kann.“ | (a) Geprüft wird der Sitzungstag; anders als bei Klagenfurt § 21 ist die Lesart von „kann“ nicht genannt. (b) Keine Obergrenze: 100 Verlangende ergeben `ja`, die Klagenfurter Schwester gibt bei mehr als 45 `offen`. Vorschlag: Lesart benennen, `pruefeZahl … mitglieder` verwenden; Bedeutung von `nein` bei weniger als 15 erklären. |
| 10 | 2 | Klagenfurt `zusammentrittNachWahl` gegen `einberufungNachWahl` | § 21 Abs 1: „Von der Einberufung ist bis zu einer Woche nach Zustellung der Entscheidung der Landeswahlbehörde abzusehen, wenn ein Einspruch …“ | Bei Einspruch ist die Einberufung `offen`, der Zusammentritt danach aber ohne Eingabe fest `ja`/`nein` nach 42 Tagen. Vorschlag: dieselbe Eingabe `wahlUnangefochten`. |
| 11 | 3 | Klagenfurt `Gemeinderat`, „Annahmen“ Punkt 1 | § 37 Abs 1 (nicht § 38): „mehr als die Hälfte der sonstigen Mitglieder“ | Falsche Fundstelle: § 38 Abs 1 hat keine „sonstigen Mitglieder“. Auf § 37 Abs 1 ändern. |
| 12 | 3 | Klagenfurt `beschlussfaehig…W` (`vorsitzDa`) | § 75 Abs 3: „Die Vorschriften für den Bürgermeister gelten für die Dauer der Vertretung auch für seinen Vertreter.“ | § 75 nicht erwähnt: Der vertretende Vizebürgermeister zählt als „Bürgermeister“. In Docstring oder Annahmen nennen. |
| 13 | 3 | Klagenfurt `tagesordnungsAenderung`, „Nicht modelliert“ | § 68 Abs 3: „§ 35 Abs. 5 ist in diesem Fall nicht anzuwenden.“; ebenso § 36 Abs 1 letzter Satz | „ihr Inhalt ist nicht gelesen“: beide Sätze stehen im selben Gesetz und sind kurz. Lesen und Begründung ersetzen. |
| 14 | 3 | Fragen `frage_klagenfurt_stadtsenat_gleichstand` | § 64 Abs 3: „In diesem Fall gilt bei Stimmengleichheit ein Antrag als abgelehnt.“ | Die Frage nennt nicht, dass der Bürgermeister stimmberechtigt ist; „Ja“ gilt nur dann. In die Frage aufnehmen. |
| 15 | 3 | Klagenfurt `stadtsenatGroesse`, Befund 1; `groesse` in `stadtsenatBeschlussfaehigW` | § 64 Abs 3: „Ist der Bürgermeister in die Gesamtzahl der Mitglieder des Stadtsenates nicht einzurechnen …, so hat er kein Stimmrecht.“ | `stadtsenatGroesse true = 8` zählt den nicht stimmberechtigten Bürgermeister mit (7 Stimmen in beiden Fällen); Linz zählt Stimmen. Sagen, dass Personen gezählt werden, und dass `groesse` ihn mitzählt („Gesamtzahl“ des Gesetzes tut das nicht). |
| 16 | 3 | Klagenfurt `stadtsenatBeschluss`, `umlaufGueltigW` | § 64 Abs 4 und 6 | Keine Prüfung unmöglicher Eingaben: `stadtsenatBeschluss .ja true true 0 0 = .angenommen`; 100 Umlaufstimmen ergeben `ja`. Die Schwestern geben `offen`. |
| 17 | 3 | Klagenfurt `einberufungNachWahl` (`wahlUnangefochten`), `@nicht-modelliert p21/abs1/satz4` | § 21 Abs 1: „Von der Einberufung ist auch abzusehen, wenn die Wahl des Gemeinderates für nichtig erklärt wird.“ | Einspruch und Nichtigerklärung in einem Feld; bei Nichtigkeit steht fest, dass nicht einzuberufen ist, das Modell sagt `offen`. Trennen oder benennen; der Tag sagt zugleich „nicht modelliert“ und „als Eingabe erfasst“. |
| 18 | 3 | Klagenfurt `zweiteSitzungRechtzeitig` | § 37 Abs 2: „eine zweite Sitzung … einzuberufen, die innerhalb von zwei Wochen anzuberaumen ist.“ | 14 Tage werden auf den Sitzungstag bezogen; als Lesart kennzeichnen. |
| 19 | 3 | Linz `einberufungVorlauf`, Annahme 3 | § 15 Abs 1: „mindestens fünf Tage … vorher“ | 120 Stunden statt Tagen ist eine Lesart: bei 119 Stunden kann nach Kalendertagen der fünfte Tag vorher vorliegen, das Modell sagt fest `nein`. Als Lesart mit Gegenlesart nennen oder dazwischen `offen`. |
| 20 | 3 | Linz Kopf „Neueste Änderungen“ | LGBl 121/2026 Punkt 21: „… oder ist bei solchen Wahlen nicht zumindest die Hälfte der dabei wahlberechtigten Mitglieder des Gemeinderats anwesend …“; Punkt 19 (§ 27 Abs 1a): „… kann ihr bzw. sein Stimmrecht im Stadtsenat … von einem Mitglied des Stadtsenats ausgeübt werden.“ | Der Kopf lässt beim neuen § 28 Abs 6 den Anwesenheitsfall weg („Nicht modelliert“ nennt ihn). § 27 Abs 1a (und § 36 Abs 1, Punkt 27) betrifft die Stimmrechte bei freier Stelle und fehlt; beim Stadtsenat nennen. |

## Gesetzesblatt

LGBl 121/2026 (Art III Z 3, 11, 12, 14, 21, 22) und 122/2026 (Art IV, § 12 Abs 6) ändern keine Regel, die eine modellierte Funktion
rechnet: § 8 Abs 1, § 15 Abs 1 und 3, § 18 Abs 1, 2, 4 und Abs 3 Z 1, § 28 Abs 1 bleiben. Z 14 ändert nur die nicht gerechneten
Beträge in § 18 Abs 3 Z 6 und 7, richtig vermerkt. Die Inkrafttretensangaben im Kopf stimmen. Ergänzungen: Fund 20.

## Selbst gerechnete Grenztage und Schwellen

| Fall | Eigene Antwort | Modul |
|---|---|---|
| § 21, Wahl Mo 4. 1. 2027, Einberufung 28 Tage | Mo 1. 2. ja, 2. 2. nein | gleich |
| § 21, Zusammentritt 42 Tage | Mo 15. 2. ja, 16. 2. nein | gleich (ohne Beispiel); bei Einspruch siehe Fund 10 |
| § 23 Abs 1, Ende 4. 1., 28 Tage | 1. 2. ja, 2. 2. nein | gleich |
| § 25 Abs 8, Ende 4. 1., 14 Tage | 18. 1. ja, 19. 1. nein | gleich |
| § 25 Abs 8, Ende So 20. 12. 2026, Fristende So 3. 1. | Mo 4. 1. offen | gleich |
| Linz § 15 Abs 3, Einlangen 4. 1. | 18. 1. ja, 19. 1. nein | gleich |
| § 37 Abs 1 / Abs 2 K | 24 / 23 Anwesende | gleich |
| § 20 Abs 2 K, 45 Anwesende | 30 ja, 29 nein | gleich |
| § 35 Abs 1 K | 11 ja, 10 nein | gleich |
| § 35 Abs 2 K | 168 Std. ja, 24 Std. nur dringend, 23 nein | gleich |
| § 64 Abs 2 K, Größe 7 mit Stimmrecht / 8 Personen ohne | 5 / 6 Anwesende | gleich |
| § 18 Abs 1 Linz | 31 ja, 30 nein | gleich |
| § 18 Abs 3, 4 Linz | erste: 41 Anwesende, 28 Stimmen; zweite: 31, 21 | Funktion gleich, Frage siehe Fund 2 |
| § 15 Abs 1 Linz, Plansitzung | Frist gilt | abweichend (Fund 1) |

## Gelesene Quellen

`.agents/skills/semantische-pruefung/SKILL.md`; die RIS-Texte `Krnt-10000279.txt` und `OÖ-10000341.txt` (einschlägige Paragraphen,
dazu §§ 31, 32, 33, 75 K-KStR und §§ 23 bis 27, 32 Linz); LGBl (OÖ) Nr. 121/2026 (Art III, Art VI) und Nr. 122/2026; die vier
Module; `GemeindeOrdnung/Sitzungsfristen.lean`, `GemeindeOrdnung/Beschluss.lean`; Fundstellensuche in `site/module.md` und
`AustrianLawLean.lean`.

## Erledigung

| Nr | Klasse | Erledigung |
| --- | --- | --- |
| 1 | 1 | behoben: `OoeLinzStatut/Gemeinderat.lean`, `einberufungVorlauf` ohne `imSitzungsplan`; Ausnahme des § 15 Abs 1a nur für den letzten Satz (Zustellung), Prosa, `@nicht-modelliert p15/abs1a` und Prüfblatt berichtigt |
| 2 | 1 | behoben: Frage `frage_linz_aufloesung_28_von_40` nennt nun „in der ersten Sitzung“ |
| 3 | 1 | behoben im Dokument: `bgmBeratend` nennt den Fall des § 28 Abs 1 Satz 3; Stimmrecht bei freier Stelle (§ 27 Abs 1a/1b, § 36 Abs 1 LGBl 121/2026) steht unter Nicht modelliert |
| 4 | 2 | behoben: Befund und Modultabelle nennen nur noch existierende Sätze; das Beispiel zur zweiten Sitzung steht als `example` im Modul |
| 5 | 2 | behoben im Kopf: Funktionen mit Stichtag antworten `none`, die `…W`-Funktionen prüfen kein Datum (Aufrufer nennen `beginn…`) |
| 6 | 2 | behoben: Befund zum Umlauf korrigiert (Stimme des Bürgermeisters gehört dazu, wenn er stimmberechtigt ist) |
| 7 | 2 | dokumentiert als Annahme (Vorbehalt „sofern die Gesetze nicht anderes bestimmen“ nicht als Eingabe); Signaturen unverändert |
| 8 | 2 | behoben: widersprüchlicher `@nicht-modelliert`-Eintrag zu p35/abs1 entfernt; Vorschlag der Tagesordnung als nicht geprüft benannt |
| 9 | 2 | behoben: Linz `sitzungAufVerlangen` antwortet `offen` bei mehr Verlangenden als Mitglieder; Lesart „stattfinden kann“ benannt |
| 10 | 2 | dokumentiert: Zusammentrittsfrist gilt ohne Einspruchsfall, dort gilt `einberufungNachWahl` |
| 11 | 3 | behoben: Zitat „sonstigen Mitglieder“ auf § 37 Abs 1 korrigiert |
| 12 | 3 | dokumentiert (§ 75 Abs 3 unter Nicht modelliert) |
| 13 | 3 | nicht geändert: §§ 36 Abs 1 und 68 Abs 3 sind nicht gelesen, der Kopf sagt das |
| 14 | 3 | behoben: Frage nennt das Stimmrecht des Bürgermeisters |
| 15 | 3 | dokumentiert: `groesse` zählt Personen, Linz zählt Stimmen |
| 16 | 3 | teilweise behoben: `anwesend = 0` ergibt `offen`; eine Obergrenze für Umlaufstimmen ist nicht gesetzt (Funktion ohne Anwesenheitszahl) |
| 17 | 3 | dokumentiert (Einspruch und Nichtigkeit im selben Feld, Einberufung unterbleibt) |
| 18 | 3 | dokumentiert als Lesart (14 Tage) |
| 19 | 3 | dokumentiert als Lesart (120 Stunden) |
| 20 | 3 | dokumentiert (Stimmrecht bei freier Stelle nach LGBl 121/2026 nicht gerechnet) |

Gesetzesblatt: die Prüfung der Reviewer zu LGBl 121/2026 und 122/2026 stimmt mit dem Kopf überein; die Punkte 19, 20 und 27 sind nun im Kopf genannt.
