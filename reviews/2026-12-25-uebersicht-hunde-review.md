# Review: Übersichtsseite „Hunde in den Bundesländern“

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: `git diff 589cc3f29 07eb44659` (Branch uebersicht-hunde), Stichtag 25. 12. 2026, Gesetzestexte aus dem RIS.
Nichts gebaut, kein Gate, nichts im Worktree geändert. Die Lean-Sätze sind also nicht vom Compiler bestätigt.

**Urteil: nicht reif.** K1: 4, K2: 8, K3: 4, K4: 4.

## Befunde

### K1 (falsche Aussage)

**B1 — Bundeskurs ohne Ausnahmen** (`site/hunde.md` Z. 5 und Z. 62).
Die Seite verlangt von allen „einen Kurs vor der Anschaffung“. § 2a Abs 5 der 2. Tierhaltungsverordnung (NOR40278569, BGBl II 144/2026, seit 1. 7. 2026) nimmt viele von Theorie und Praxis aus, etwa: wer schon einen in der Heimtierdatenbank gemeldeten Hund hält (Z 1); wer in den letzten zwei Jahren einen Hund gehalten hat, bei mindestens zwei Jahren Haltung (Z 2); Z 3 (sieben Jahre mit Ausbildung); Tierärzte, Trainer, Diensthundeführer u. a. (Z 4–14). Ein bis 30. 6. 2027 erworbener Sachkundenachweis nach Landesrecht ersetzt Theorie bzw. Praxis des Bundes (Z 15, 16).
Auch das Verhältnis zu den Landeskursen (3, 6, 2, 4 und 3 Einheiten in der Tabelle) fehlt: Sie gelten daneben weiter. In Wien ersetzt der Wiener Nachweis laut Stadt Wien bis 1. 7. 2027 den Theorieteil ([Quelle](https://www.wien.gv.at/zusammenleben/sachkundenachweis-tierhaltung)). Ob umgekehrt der Bundeskurs einen Landeskurs erfüllt, habe ich nicht festgestellt (Salzburg § 21 Abs 3 Z 2 erkennt gleichwertige Ausbildungen an; die Verordnung nach OÖ § 4 nicht geprüft).
Vorschlag: „Wer neu einen Hund anschafft, braucht meist einen Kurs … Ausgenommen sind unter anderem …“ und ein Satz zum Verhältnis zum Landeskurs.

**B2 — Ausnahme in Oberösterreich betrifft den Hund, nicht den Halter** (Z. 38).
„Wer am 1. Dezember 2024 schon acht Jahre alt war, ist ausgenommen.“ § 23 Abs 4 Satz 3 Oö. HHG: Die Leinen- und Maulkorbpflicht gilt nicht für Hunde spezieller Rassen, die damals schon acht Jahre alt waren. Sie gilt für auffällige Hunde weiter.
Vorschlag: „Hunde spezieller Rassen, die am 1. Dezember 2024 schon acht Jahre alt waren, sind davon ausgenommen.“

**B3 — „Nutzhunde“ in Niederösterreich nicht befreit** (Z. 74).
§ 2 NÖ Hundeabgabegesetz sieht für Nutzhunde eine Abgabe bis 6,54 € vor. Nach § 5 Abs 3 und 5 sind nur die Hunde nach § 3 lit. g und i–n befreibar sowie lit. h befreit. Das Modul nennt es `sonstigerNutzhundNoe`, die Seite verallgemeinert.
Vorschlag: „Blindenführ- und Hilfshunde, Diensthunde, bestimmte andere Nutzhunde, Tierheim; sonstige Nutzhunde zahlen weniger“.

**B4 — „kein Alter genannt“ für Salzburg und Burgenland** (Z. 76, 80).
Burgenland § 22 Abs 3 verlangt für das Halten auffälliger Hunde Volljährigkeit; Salzburg § 19 Abs 4 Z 1 verlangt für gefährliche Hunde Eigenberechtigung. Auch `mindestalter` in `Uebersicht.lean` liefert hier `none`.
Vorschlag: „18 (auffällige)“ bzw. „volljährig (gefährliche)“.

### K2 (irreführend, Einschränkung fehlt)

**B5 — Große Hunde in Oberösterreich fehlen ganz.** § 5 Oö. HHG: ab 40 cm Widerristhöhe oder 20 kg (auch alle speziellen Rassen) Tierarztbestätigung und Alltagstauglichkeitsprüfung; ohne fristgerechten Nachweis Leine und Maulkorb an öffentlichen Orten (Abs 5), dann gilt der Hund als auffällig (Abs 6). Übergang § 23 Abs 3: am 1. 12. 2024 gemeldete Hunde sind ausgenommen (außer spezielle Rassen, außer bei Halterwechsel). Das ist für viele Haushalte die wichtigste Pflicht. Auch die Antwort zum 16 Wochen alten Welpen ist ohne diesen Punkt (und ohne das Mindestalter 16) unvollständig.
Vorschlag: eigener Punkt, Zelle in Tabelle 1, Satz in der Frage.

**B6 — „keine Pflicht im Landesgesetz“ ohne allgemeine Aufsichtspflicht** (Z. 19, 23, 24; Frage Salzburg). Es gibt keine Leinenpflicht, aber eine strafbewehrte Verwahrungs- und Beaufsichtigungspflicht (Salzburg § 26 Abs 1 Z 1, Strafe bis 10 000 €; Burgenland § 16 Abs 1; Vorarlberg § 3 Landes-Sicherheitsgesetz).
Vorschlag: „keine allgemeine Leinenpflicht; Hund so halten, dass niemand gefährdet oder belästigt wird; die Gemeinde kann mehr anordnen“.

**B7 — Wien zu eng** (Z. 16, 32). Nach § 5 Abs 4 Wr. Tierhaltegesetz brauchen **alle** Hunde an Orten mit Menschenansammlung (Lokale, Verkehrsmittel, Geschäfte, Veranstaltungen) einen Maulkorb. Die Aufzählung liest sich, als gelte das nur für Führscheinhunde. Dass Listenhunde den Hundeführschein brauchen (§ 5a Abs 1, 4: Hunde ab 6 Monaten, binnen 3 Monaten), sagt die Seite nirgends; in Tabelle 2 steht nur „Führschein ab 16“.

**B8 — Wien „nicht erfasst“ ist beantwortbar** (Z. 16, 73). Wiener Hundeabgabeverordnung ([RIS Gemeinderecht](https://www.ris.bka.gv.at/Dokumente/Gemeinderecht/GEMRE_WI_90101_F060_020_2024/GEMRE_WI_90101_F060_020_2024.pdf)): Meldung binnen 14 Tagen, nachdem der Hund 3 Monate alt ist oder nach Wien kommt (§ 3 Abs 1); Blindenführhunde ausgenommen (§ 1); Befreiungen (§ 5 Abs 1: u. a. Hunde für hilflose oder behinderte Menschen und zu Therapiezwecken, Rettungshunde, seit 1. 1. 2023 aus Wiener Tierheimen übernommene Hunde für drei Jahre, Tierschutzvereine, Tierhändler); freiwilliger Hundeführschein: ein Jahr frei (§ 5 Abs 6). Die Stunden des Sachkundenachweises konnte ich in den Landesnormen nicht finden.

**B9 — RIS-Links der Tabelle 2 belegen die Zelle nicht.** Sie zeigen auf Paragrafen ohne Alter und Befreiungen. Richtig: Wien Alter § 2 (LWI40015639); NÖ Alter § 4 (LNO40004078), Befreiungen § 3, § 5; Steiermark Alter § 8 (LST40000150), Befreiungen § 4 (LST40000146); Tirol Alter § 3 (LTI40051382); Kärnten Alter § 4 (LKT12000231); Burgenland Alter und Befreiungen § 3 (LBG40009913).

**B10 — „Bewachungshunde“** (Z. 75, 77) klingt nach „Wachhunde sind frei“. Befreit sind nur Hunde konzessionierter Bewachungsunternehmen (OÖ § 15 Abs 2 Z 3, Stmk § 4 Z 4).

**B11 — Mindestalter Oberösterreich** (Z. 75): „16 (spezielle Rassen, auffällige)“, obwohl § 3 Abs 1 **jedes** Halten erst ab 16 erlaubt. Der Satz darunter korrigiert es; die Zelle sollte „16 (Halten)“ heißen.

**B12 — Kärnten unvollständig** (Z. 41). § 8 Abs 1 Satz 2: Leine oder Maulkorb sind nicht nur mitzuführen, sondern bei unvermuteten Begegnungen sofort zu verwenden. Außerdem treffen jeden Halter das Warnschild an eingefriedeten Grundstücken (§ 11) und das Verbot auf Spielplätzen und in Sandkisten (§ 8 Abs 5). Dazu fehlt, dass auffällige bzw. gefährliche Hunde in Salzburg (§ 19) und Burgenland (§ 22) eine Bewilligung brauchen.

### K3 (Modell, Test, Beleg)

**B13 — Module.**
- `BgldLSG.Hundehaltung.erlaubt` bildet § 25 Abs 2 nicht ab (während des Antrags darf ein auffälliger Hund ohne Sachkunde geführt werden).
- `OoeHHG…erlaubt` liefert `true`, obwohl § 5 Abs 5 (großer Hund ohne Prüfung) nicht modelliert ist.
- `KtnLSiG` liefert außerhalb belebter Orte `some true`, obwohl die Mitführpflicht nicht modelliert ist; Salzburg, Burgenland, Vorarlberg ebenso trotz der allgemeinen Pflichten (B6). AGENTS: kein `true` für Unmodelliertes.
- `StLSG/Hundekunde.lean` ohne Stichtag.
- Neue Definitionen in `GemeindeAbg/Hundeabgabe.lean` (`alterAbgabe`, Meldefristen) ohne Stellenschlüssel.
- Vorarlberg: „Die Verordnung von 1992 wurde zu einem früheren Gesetz erlassen“ (`VbgLSG/Hundehaltung.lean` Z. 30, Paketbericht Z. 32) ist falsch. Die Verordnung stützt sich auf LGBl 1/1987; das ist das heutige Landes-Sicherheitsgesetz (umbenannt), § 4 Abs 2 enthält die Ermächtigung. Die Zelle der Seite ist richtig.

**B14 — `Uebersicht.lean` wiederholt Zahlen.** Mehrere Werte stammen nicht aus Fachfunktionen: `anzahl = .keine` (6 Länder), `mindestalter = none` (7), `befreit .wien = []`, `rassen = 0`. Tirol `.ohneSumme` hängt am fachfremden `haftpflichtfristMonate = 1`.

**B15 — Seitentest** (in einer Kopie geprüft). Drei unbemerkte Änderungen:
1. Eine angehängte Zeile „| **In Salzburg gilt überall Leinenpflicht.** |“ unter dem letzten Text: Test „OK“, weil Zeilen mit „| **“ aus der Prüfsumme des Rests fallen.
2. Wien im Modul von 12 auf 2 Rassen: Test „OK“ („2 Rassen“ steckt in „12 Rassen“).
3. OÖ-Befreiungen im Modul auf `[]` (ebenso `.tierheim` bei NÖ gestrichen): Test „OK“.

2 und 3 würde nur der Lean-Build fangen, soweit der Satz die Fachfunktion aufruft. Vorschlag: alle Tabellenzeilen zählen und vergleichen, Zellen exakt statt als Teilzeichenkette.

**B16 — Lean-Links in Tabelle 2** zeigen für Höchstzahl und Mindestalter auf `GemeindeAbg/Hundeabgabe.lean`, das diese Aussagen nicht trägt; sie stehen nur in `Uebersicht.lean` (unten verlinkt).

### K4 (Form)

- **B17** „Familienhund: Gemeinde nach Bundesrecht“ und „Familienhund nicht im Landesgesetz“ versteht kein Laie. Inhaltlich stimmt es (§ 17 Abs 3 Z 2 FAG 2024, NOR40258545). Vorschlag: „Für Haushunde legt die Gemeinde die Abgabe selbst fest.“
- **B18** § 12 Abs 3 TSchG sagt „Erziehungsberechtigte“, nicht „Eltern“; bei § 1320 ABGB fehlt „oder Beaufsichtigung“.
- **B19** Frage Tirol: „Im Dorf reicht die Leine, wenn es eine geschlossene Ortschaft ist“ ist verdreht. Besser: „In Ortschaften genügt Leine oder Maulkorb.“
- **B20** Burgenland befreit auch Hunde zum Schutz hilfloser Personen; „Blinden-“ allein ist zu eng.

## Frage 1: die 18 Zeilen

„ok“ = am Gesetz bestätigt. Spalten: Leine · Rassen · Sachkunde · Haftpflicht · Meldung.

| Land | Leine | Rassen | Sachkunde | Haftpflicht | Meldung | Links / Lean |
|---|---|---|---|---|---|---|
| Wien | B7 | ok (12) | ok | ok | B8 | ok |
| NÖ | ok | ok (8) | ok (1+2 h) | ok | ok | ok |
| OÖ | B5 | ok | ok (6 h) | ok | ok | B13 |
| Salzburg | B6 | ok | ok (2) | ok | ok | B13 |
| Steiermark | ok | ok | ok (4 h) | ok | ok | ok |
| Tirol | ok | ok | ok (3×50) | ok | ok | ok |
| Kärnten | B12 | ok | ok | ok | ok | B13 |
| Burgenland | B6 | ok | ok | ok (750.000) | ok | B13 |
| Vorarlberg | B6 | ok (13 + Bandog + Pitbull) | ok | ok | ok | B13 |

Spalten: Abgabe ab Alter · befreit · Höchstzahl · Mindestalter.

| Land | Alter | befreit | Höchstzahl | Mindestalter | Links / Lean |
|---|---|---|---|---|---|
| Wien | ok, Zusatz B17 | B8 | ok | ok | B9, B16 |
| NÖ | ok | B3 | ok (5, davon 2) | ok | B9 |
| OÖ | ok | B10 | ok | B11 | B16 |
| Salzburg | ok (nicht gefunden) | – | ok | B4 | B16 |
| Steiermark | ok | B10 | ok | ok | B9, B16 |
| Tirol | ok, B17 | ok | ok | ok | B9, B16 |
| Kärnten | ok | ok | ok | ok | B9, B16 |
| Burgenland | ok | B20 | ok (4) | B4 | B9, B16 |
| Vorarlberg | ok (nicht gefunden) | – | ok | ok | B16 |

**1a** siehe B1. **1b** In Kärnten, Salzburg, Burgenland, Steiermark und Tirol gibt es keine Rassenliste; „nicht geregelt“ für Kärnten (Sachkunde, Haftpflicht) und Vorarlberg stimmt (ganze Gesetze gelesen). „keine Pflicht“ siehe B6. **1c** B8. **1d** B17; für Salzburg und Vorarlberg fand ich kein Landesabgabengesetz (die Stadt Salzburg hat eine eigene Hundesteuerordnung). **1e** Die Verordnung gilt; Grundlage siehe B13. Eine besondere Übergangsbestimmung in § 16 gibt es nicht; Welpen bis 12 Wochen beim Muttertier sind ausgenommen.

## Frage 2 und 3

Weniger Pflichten als tatsächlich bestehen legen nahe: B5, B6, B7, B12. Zu viele bzw. falsche: B1. Falsche Freistellungen: B2, B3, B4, B10. Die übrigen Aussagen unter den Tabellen (Sachkundefristen, Kot-Fundstellen, Chip und Meldung nach § 24a, Kursumfang nach § 13 Abs 4) stimmen.

## Frage 4: Fehlendes (nach Nutzen)

1. Ausnahmen und Anrechnung beim Bundeskurs (B1).
2. Große Hunde in Oberösterreich (B5).
3. Urlaub und Besuch: Es gelten die Regeln des Ortes; Wien § 5a Abs 12 auch für Gäste, Salzburg § 19 Abs 2 Z 3 (bis zwei Monate keine Bewilligung).
4. Ausnahmen von Leine und Maulkorb (Freilaufzonen).
5. Wald und Jagdschutz (von mir nicht geprüft).
6. Hund in der Mietwohnung oder im Wohnungseigentum.

Strafhöhen und EU-Heimtierausweis sind hier unwichtig.

## Frage 5: Verständlichkeit

Die Sprache ist großteils klar. Schwer: B17, „keine Zahl“ (besser „keine Höchstzahl“), „Modell“ als Linktext. Sechs Spalten mit langen Linkstapeln in der ersten Spalte werden am Handy eng (nicht im Browser geprüft).

## Frage 7: Rechtsprechung (8 von 15 Abrufen)

VfGH 11. 6. 2012, G 71/11 u. a., V 60/11: Rottweiler auf der niederösterreichischen Liste und Maulkorb samt Leine sind nicht unsachlich. Zum LVwG gab es Treffer (etwa LVwG-S-2267/001-2025 zu § 8 Abs 3 NÖ), nur überflogen. Weitere Suchen bei VfGH und VwGH ergaben nichts. Die Seite zitiert keine Rechtsprechung; ich sah keinen Widerspruch.

## Frage 8: Fragen

Gruppe eingetragen, höchstens fünf Sätze, keine Doppelung mit den elf Fragen in `Fragen/Hunde.lean` erkennbar. Zu ändern: Welpe OÖ (B5), Salzburg (B6), Tirol (B19).

## Frage 9: Navigation und Werkzeuge

`UEBERSICHT_SEITEN` eingetragen. Sauber: `stellen.py --streng`, `hinweise.py --nur-fehler`, `kernlogik.py` (7 Warnungen, Bestand unverändert), `zitate_gate.py` (keine Zunahme), Seitentest, `module_erzeugen.py --pruefen`, doppelte Sätze 0.

## RIS-Schreibfehler (nur genannt)

§ 13 Abs 4 TSchG „undesministerin“; Wien § 5a Abs 12b verirrtes Anführungszeichen; Wien § 13 „Veranwortliche“.

## Zusammenfassung

| Nr. | Klasse | Befund |
|---|---|---|
| B1 | K1 | Bundeskurs ohne Ausnahmen und ohne Verhältnis zum Landeskurs |
| B2 | K1 | OÖ: acht Jahre meint den Hund |
| B3 | K1 | NÖ: Nutzhunde nicht allgemein befreit |
| B4 | K1 | Salzburg, Burgenland: Mindestalter vorhanden |
| B5 | K2 | OÖ große Hunde fehlen |
| B6 | K2 | Allgemeine Aufsichtspflicht verschwiegen |
| B7 | K2 | Wien: Maulkorb für alle, Führscheinpflicht |
| B8 | K2 | Wien Meldefrist und Befreiungen ergänzen |
| B9 | K2 | Falsche Paragrafen in Tabelle 2 |
| B10 | K2 | „Bewachungshunde“ |
| B11 | K2 | OÖ Mindestalter gilt für jedes Halten |
| B12 | K2 | Kärnten; Bewilligungen Sbg und Bgld |
| B13 | K3 | Module, Vorarlberger Grundlage |
| B14 | K3 | Zahlen in `Uebersicht.lean` doppelt |
| B15 | K3 | Lücken im Seitentest |
| B16 | K3 | Lean-Links Tabelle 2 |
| B17 | K4 | „Familienhund … Bundesrecht“ |
| B18 | K4 | Wortlaut TSchG und ABGB |
| B19 | K4 | Frage Tirol |
| B20 | K4 | Burgenland hilflose Personen |

**Urteil: nicht reif.**

## Erledigung

Alle 20 Befunde wurden am Normtext geprüft und halten. Eine Nuance zu B13: Die Präambel der Vorarlberger
Kampfhunde-Verordnung nennt § 2 Abs 2 LGBl 1/1987; dass daraus das heutige Landes-Sicherheitsgesetz wurde, stammt
aus diesem Review und wurde nicht eigens nachgelesen.

| Nr. | Erledigt durch |
|---|---|
| B1 | `TSchG.Hundehaltung.kursBefreit`, `haltungGenuegt`, `landesnachweisErsetzt`; Abschnitt „Brauche ich einen Kurs?“; Frage angepasst |
| B2 | Satz nennt die Hunde spezieller Rassen, nicht die Halterin oder den Halter |
| B3 | Zelle: „geprüfte Nutzhunde“, sonstige zahlen weniger |
| B4 | `mindestalter` für Salzburg und Burgenland aus den Landesmodulen; Zellen geändert |
| B5 | `OoeHHG.Hundehaltung.grosserHund`, `ohnePruefung`; Zelle, Punkt darunter, Frage |
| B6 | Zellen für Salzburg, Burgenland, Vorarlberg nennen die Aufsichtspflicht |
| B7, B8 | Wien: Maulkorb bei Menschenansammlungen, Hundeführschein, Meldefrist und Befreiungen aus der Hundeabgabeverordnung (`HAG.Hundeabgabe`) |
| B9, B16 | Jede Zelle der zweiten Tabelle verlinkt den tragenden Paragrafen und das rechnende Modul |
| B10 | „Hunde von Bewachungsunternehmen“ |
| B11 | „16 (Halten)“ |
| B12 | Kärnten: Verwenden bei unerwarteter Begegnung, Spielplätze, Warnsymbol; Bewilligungen Salzburg und Burgenland |
| B13 | Funktionen umbenannt, sodass der Name sagt, was geprüft ist; `Grundlagen.Geregelt` für „im Gesetz nicht geregelt“; Stichtag in `StLSG.Hundekunde`; Satz zur Vorarlberger Verordnung berichtigt |
| B14 | Alle Werte aus den Fachmodulen |
| B15 | Test vergleicht jede Zelle exakt, zählt die Tabellenzeilen und prüft den ganzen übrigen Text |
| B17–B20 | Wie vorgeschlagen; „keine Höchstzahl“ |

Fehlendes: Urlaub und Freilaufzonen je ein Satz. Wald und Mietwohnung nicht, dafür gibt es kein Modul.

Umbenannt: `erlaubt` → `leineMaulkorbPflichtErfuellt` (Kärnten, Oberösterreich), `gefaehrlicheHundePflichtErfuellt`
(Salzburg), `auffaelligeHundePflichtErfuellt` (Burgenland), `spielplatzPflichtErfuellt` (Vorarlberg);
`leineImOrtErlaubt` → `leineImOrtPflichtErfuellt`. Tirol bleibt `erlaubt`.

### Seitentest

Die drei Änderungen aus B15 (angehängte Zeile, Wien 2 statt 12 Rassen, leere Befreiungen in Oberösterreich) wurden
ausprobiert: Der Test ist jetzt jeweils rot.

### Mutation

`mutiere.py -j 1` über die geänderten Module: 490 Mutanten, 466 gültig, im ersten Lauf 390 getötet. Vier neue
Konstanten und eine Zeile der Kärntner Funktion sind seither mit Beispielen gebunden und im zweiten Lauf getötet.
Die übrigen Überlebenden: Merkmale des Beispielhunds in Oberösterreich, die am Ergebnis nichts ändern;
Proben und unbenutzte Zweige im Übersichtsmodul (andere Probewerte mit demselben Ergebnis, Zweige für Werte, die
heute kein Land liefert); unveränderte Definitionen in `TSchG.Hundehaltung` (`stichtag`, `praxiseinheit`) und
`HAG.Hundeabgabe` (`summeHoechst`).

### Offen

* `stellen.py --streng` und `check_sources.sh` sind nicht grün: Für § 25 Bgld. LSG (`LBG40020816`), § 5 Oö. HHG
  (`LOO40025294`) und § 2a der 2. Tierhaltungsverordnung (`NOR40278569`) fehlt der Text im Zwischenspeicher, für
  `NOR40278569` auch der Eintrag in `stand/`. Das Abrufkontingent dieses Auftrags war verbraucht.
* Stunden des Wiener Sachkundekurses nicht gefunden.
* Ob der Bundeskurs einen Landeskurs ersetzt, ist offen.
