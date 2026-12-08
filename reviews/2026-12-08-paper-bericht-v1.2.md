# Review vom 8. Dezember 2026: technischer Bericht, Version 1.2 (`paper/oesterreichisches-recht-in-lean4.tex`, Arbeitsstand auf Commit 4ded081)

Geprüft: der ganze Bericht (ungecommittete Änderung gegenüber `bericht-v1.1`) nach AGENTS.md 4.7, 4.11 und 4.12, mit `reviews/2026-12-06-paper.md` und `reviews/2026-12-07-paper-vignette.md` als Muster.
Gegen `paper/zahlen.tex` (`python3 tools/paper_zahlen.py --pruefen`: OK, Commit 4ded081), die lokalen `\Z…`-Makros (selbst nachgezählt), `site/steuern.json`, `AustrianLawLean/` (Module, Fall, Prüfung, Praxisfälle),
`reviews/` (AP 105, 111, 114 bis 129b), `PLAN.md`, `.agents/skills/semantische-pruefung/SKILL.md`, `verify/`, `.github/workflows/` und den Normtext im RIS (`tools/ris.py`, `--datum 2026-12-07`: TFLAG § 4, SchaumwStG 1995 § 48k,
BierStG 2022 §§ 45 und 48, KfzStG § 1, VersStG § 6, WerbeAbgG § 4, F-VG §§ 7 und 8, Wr. GebrauchsabgabeG §§ 1 und 18, BStMG § 11; `ris.py gesetz` für Schaumweinsteuergesetz und Vignettenpreisverordnung).
`verify/Axioms.lean` selbst ausgeführt (über `tools/begrenzt.sh`): „OK: 103904 Deklarationen, Axiome innerhalb von [propext, Classical.choice, Quot.sound]“. Das PDF baut (`latexmk -pdf -interaction=nonstopmode -halt-on-error`),
18 Seiten, keine undefinierten Verweise.

## Bestätigt ohne Fund

* **Zahlen aus `zahlen.tex`:** `--pruefen` OK; Axiom-Zahl 103 904 selbst nachgeprüft; Commit 323, Datum 8. 12. 2026, „sechs“ Tage (3. bis 8. 12.), 215 Gesetzesverzeichnisse (Ausnahmeliste wie im Skript, `KEINE_GESETZE`).
  Nicht nachprüfbar ohne `gh`: Issues 84 offen / 36 geschlossen (die Zahl steht nur im Lauf von `--issues`).
* **Lokale Makros nachgezählt:** `ZPraxisfaelle` 15 (`ls AustrianLawLean/Praxisfaelle | wc -l`); `ZSteuernZeilen` 269 und `ZSteuernModell` 258 (Liste in `site/steuern.json`, Zeilen mit nichtleerem `module`); `ZSteuernAbgeschafft` 10 (Gruppe
  „Abgeschaffte Abgaben“); `ZSteuernZeilenVorher` 212 und `ZSteuernModellVorher` 32 (`git show 678d7d4:site/steuern.json`); `ZReviewsRing` 18 (`ap114` bis `ap127`, `ap128a`, `ap128b`, `ap129a`, `ap129b`).
  Die Folgerung „ohne Modul sind elf Zeilen: neun abgeschaffte Abgaben und zwei Kammerumlagen“ stimmt (269 − 258 = 11; die Erbschafts- und Schenkungssteuer ist die einzige abgeschaffte Zeile mit Modul); jede der elf hat eine Begründung in der Anmerkung.
  Zehn Gruppen: stimmt (Zählung je `gruppe`); Landes- und Gemeindeabgaben je Land in einer eigenen Tabelle (`site/build.py`, `STEUER_LAENDER`).
* **Zahlen im Fließtext:** 6 690,01 Euro (`summe_bekannt_2026` = 669001 Cent), 5 642,71 Euro (`lesarten_familie`, Lesart „laufende und selbst geschuldete“; die vier Summen 6 690,01 / 5 901,51 / 5 946,21 / 5 642,71), 15 Abgaben in der Liste
  (`liste_familie`), Grundsteuer und Abfallgebühr nicht berechenbar (`luecken_familie`), höchstens zwanzig Abgaben (`Name.alle`, 20 Konstruktoren), sieben Konstruktoren von `Grund`, fünf Befunde der Prüfung (`Befund`), Tirol 280 bis 2 530 Euro und
  309 bis 2 788 Euro (§ 4 Abs 3 TFLAG im RIS, Verordnung LGBl. Nr. 85/2025 im Modul und in Review AP 128a), Schaumwein und Wein 0 Euro, Zwischenerzeugnisse 80 Euro je hl (§ 48 und § 45 BierStG 2022 im RIS), 10 000 Euro und 500 Euro bei der
  Werbeabgabe (§ 4 Abs 4 WerbeAbgG, `sprung_an_der_grenze`), Praxisfall 1 (2. 3. 2017, 365 + 40 Tage = 405, 11. und 12. 4. 2021, Rz 21).
  Im Bericht stehen weder „172 Landes- und Gemeindeabgaben“ noch eine Seitenzahl noch Prozentangaben aus dem Auftrag; es sind 86 + 86 = 172 Zeilen in `steuern.json`, falls die Zahl später aufgenommen wird.
* **Namen und Aussagen über das Repo:** alle genannten Theoreme und Definitionen existieren und sagen, was der Text sagt (`summeBetrag_cent_iff`: genau dann; `mieter_nie_vollstaendig`: Modellfolge, im Text so genannt; `anlageI_ohne_tarifpost`; `saetze_gleich`,
  `betrag_unabhaengig_von_fassung`, `altes_gesetz_bis_2021` als ausgewiesener Definitionssatz; `tirol_staffel`, `tirol_geltend_beide_fassungen`; `imFagRahmen`, `satzImRahmen` mit `Option Bool`, `satz_im_fag_rahmen` mit `none` für Wien 2026;
  `erfasst_wortlaut_iff`, `erfasst_beginn_iff`, `lesarten_weichen_ab_gdw`, `wortlaut_strenger`; `ohne_verschiebung_verjaehrt` und `fristende_wie_entschieden` mit dem Wortlaut der Auszüge). `ohne_pkw_keine_kfz_abgaben` steht nicht im Bericht (nur im Modul).
  Die Lean-Auszüge (`Stufe`, `Ergebnis`, `Betrag`, `Grund`, `tirol_*`) stimmen mit den Dateien überein (gekürzt, wie in den Bildunterschriften gesagt).
* **Webseite, API, CI:** `verify/ApiIndex.lean` schreibt den Index aus den gebauten Moduldateien (`importModules`); `verify/check_links.sh` baut die Seite mit `--api-index` und bricht bei nicht auflösbaren oder mehrdeutigen Namen ab;
  `site/code-ohne-api.txt` existiert; `lean.yml` führt `check_links.sh` aus (neben `check_sources.sh`, Axiom-Check, `test_ris.py`), `docs.yml` baut die Seite mit `--api-index`. `check_sources.sh` Regel 5 prüft, dass kein anderes Modul einen Praxisfall importiert.
* **Praxisfälle:** Die fünf Regeln entsprechen `site/praxisfaelle.md` und AGENTS 4.12; Vorbehalt bei den Fällen 12, 14, 15 (`BestandvertragGebuehr`, `VerwaltungsabgabeFeldstuecke`, `VerwaltungskostenbeitragMaengel`) stimmt, bei keinem anderen steht „Vorbehalt“. Fall 1: Spannung zu
  Ra 2021/02/0198 im Kopf und in `VStG/Verjaehrung.lean`; Ra 2021/17/0092, Rz 21, Ro 2022/02/0026 stehen im Dateikopf. Keine Namen von Privatpersonen im Bericht (der Fall `Abgabenjahr` nennt nur erfundene Namen im Lean-Kopf, nicht im Bericht).
* **Fehlerklassen in 3.5 (je zwei Belege aus Reviews AP 114 bis 129b):**
  Rundung: AP 115 Fund 1 (`steuerdifferenzCent`, 425/128 Euro, 42 minus 12 gegen 29,7) und AP 116 Fund 1 (`inCentGerundet_zwischen`) sowie AP 117 Fund 1 (`in_cent_hoechstens_halbcent`), also „zweimal“ wie im Text.
  Voreinstellung `true`: AP 115 Fund 2 (`schiffGasoelGekennzeichnet`) und AP 129b Fund 2.7 (`preisgesetzVerordnung := true`).
  Nicht gefunden: AP 125 Fund 2.1 (Kärntner Aufenthaltsabgabe, erste Indexanpassung im ersten Quartal 2028) und AP 127 Fund 3.6 (Oö. Stellplatzabgabe, Volltextsuche 0 Treffer; AP 129b Fund 2.3 und AP 128b Fund 3.2 als weitere).
  Grundbetrag statt geltender Wert: AP 128a Fund 2.1 (NÖ ab 2027) und 2.2 (Kärnten 15, 54, 29 Cent gegen 11, 40, 21), dazu AP 122 Fund 1 (Kärntner Landwirtschaftskammer).
  Stichtag eines Betrags: AP 125 Fund 2.2 (Burgenland 4,50 Euro seit 1. 2. 2026) und AP 129a Fund 2.1 (Windkraft, LGBl. Nr. 107/2024, seit 20. 12. 2024), dazu AP 126 Fund 2.1 (Vorarlberg Parkabgabe).
  Definitionssätze: AP 115 Fund 3 (genau sechs Sätze: `handelsteilnehmer_ist_steuerschuldner`, `inVerkehr_gleich_entsteht`, `befreiung_gleich_ausgenommen`, `zeitpunkt_entnahme`, `steuerdifferenz_hoechstens_entrichtet`, `stichtag_ist_steuerschuld`), wiederholt in AP 116, 122, 123.
  Die Beschreibung der Anleitung des Reviewers („Rundung und Voreinstellungen“) deckt sich mit `SKILL.md` (Punkte 3 und 5 der Prüfachse 1, Fehlerklassen 1 bis 4).
* **Recht:** TFLAG § 4 Abs 3 und 4; SchaumwStG 1995 § 48k Abs 1 („tritt mit Ablauf des 31. Dezember 2021 außer Kraft“), das RIS führt das Gesetz weiter ohne Außerkrafttretensdatum (`ris.py gesetz`: Fassung vom 8. 12. 2026 ohne Enddatum);
  KfzStG § 1 Abs 1 Z 1 lit c; F-VG § 8 Abs 5; Wr. GebrauchsabgabeG § 1 Abs 3, § 18 Abs 16 Z 3 und Abs 18 Z 2; BStMG § 11 Abs 2 Satz 2 (Wortlaut „die ab dem 1. Dezember 2026 zur Benützung der Mautstrecken berechtigen“); Vignettenpreisverordnung 2026 im RIS nicht kundgemacht (Stand 8. 12. 2026).
* **Lesarten-Abschnitt gegen `reviews/2026-12-07-ap105.md` und `paper/vignette/`:** Jahresvignette 2026 (1. 12. 2025 bis 31. 1. 2027), Mautordnung Punkt 1.5, Voreinstellung `.beginn` als Wertung, Fragen/Maut.lean mit beiden Lesarten (AP 105 Fund 3).
* **Stil:** keine Gedankenstriche als Stilmittel, kein Marketing; keine Reste alter Zahlen („100 Fälle“, „vier Tage“, 171, 1 717, „Woche“) im Text; Titelblatt „Version 1.2, 8. Dezember 2026“ stimmt mit `\ZahlCommitDatum` überein.

---

## Funde

### Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine. Die Rundungsbeispiele der Klasse „Rundung“ (42 minus 12 gegen 29,7 abgerundet 29) sind richtig und im Review AP 115 belegt.

### Klasse 2: Direkte sachliche Widersprüche

1. **Zusammenfassung und Abschnitt „Praxisfälle“: „Fälle von OGH, VwGH und VfGH“.** Unter den 15 Praxisfällen steht keine VfGH-Entscheidung (neun VwGH, sechs OGH; der VfGH kommt nur in Fall 1 als Zwischenstation des Verfahrens vor).
   **Geändert:** Zusammenfassung „von OGH und VwGH“; Abschnitt 3.4 „eine Entscheidung eines Höchstgerichts (bisher OGH und VwGH)“.
2. **Befund „Pkw: nie beides“ (Abschnitt 5.4, Nr. 3).** Der Text sagte „zahlt entweder die motorbezogene Versicherungssteuer oder die Kraftfahrzeugsteuer, nie beides“. Der Fall `Faelle/Pkwjahr.lean` (Beleg des Textes) rechnet für 2027 beide
   Steuern (motorbezogen 483,02 Euro, KfzStG 19,49 Euro für die 14 Tage der Versicherungslücke); das Modul sagt „nie beides im selben Zeitraum“ und gilt für inländisch zugelassene Fahrzeuge (nach § 1 Abs 1 Z 2 und 3 KfzStG unterliegen ausländisch
   zugelassene und widerrechtlich verwendete Fahrzeuge immer der Steuer, `auslaendisch_steuerbar`). **Geändert:** „Ein inländisch zugelassener Pkw bis 3,5 Tonnen zahlt nie zugleich … ; in einem Jahr mit Versicherungslücke fallen beide nacheinander an.“

### Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

3. **Ausblick: „jede geltende Abgabe … hat ein Modul, dessen Beträge aus dem RIS im Wortlaut stammen oder als Parameter ausgewiesen sind“.** Gedeckt ist: ein Modul (258 von 269, nur zwei Kammerumlagen ohne). Dass jeder Betrag wörtlich aus dem RIS stammt, ist ein Anspruch der Regeln, nicht des
   Befunds: Neun Zeilen mit Modul tragen in `steuern.json` keinen Satz, und die Reviews fanden in Ring 11 Betragsfehler in den Modulen (Abschnitt 3.5). **Geändert:** „Ring 11 ist abgeschlossen, und jedes seiner Pakete hatte ein Review.“
4. **Praxisfälle: „Dass die übrigen vierzehn Fälle ohne Korrektur des Modells aufgehen“.** Fall 14 (`VerwaltungsabgabeFeldstuecke`) lässt eine Abweichung von 50 Cent im Bescheid der Behörde (591,00 gegen 591,50 Euro) ausdrücklich unerklärt; der VwGH nennt keinen Betrag, die 97,50 Euro sind abgeleitet.
   **Geändert:** „haben keine Korrektur des Modells verlangt … bei Fall 14 bleibt eine Abweichung von 50 Cent unerklärt“.
5. **Befund „Keine Tarifpost ist nicht null Euro“ ohne die ausdrückliche Befreiung.** § 18 Abs 16 Z 3 (für am 1. 1. 2023 bestehende Erlaubnisse) und Abs 18 Z 2 (Lampen, ab 1. 1. 2026) lassen die Abgabepflicht „von Gesetzes wegen“ entfallen; das stand im Modul, nicht im Bericht.
   Wer nur die Überschrift las, konnte „null Euro“ als falsch verstehen, wo das Gesetz es ausdrücklich sagt. **Geändert:** „Für bestehende Erlaubnisse entfällt die Abgabepflicht ausdrücklich (…); ob für neue Nutzungen etwas zu zahlen ist, sagt der Wortlaut nicht.“
6. **„Zwei Sätze halten fest, dass die Summe nach einer engeren Lesart nie höher ist als nach der weitesten“.** Bewiesen ist es für `nurLaufende` und `nurGeschuldete`, nicht für `laufendeGeschuldete` (vier Lesarten, drei engere). **Geändert:** „die Summe der laufenden und die der selbst geschuldeten Abgaben nie höher als die Summe aller Posten“.
7. **Befund 1: „Wer nur den Gesetzestext liest, rechnet mit dem falschen Betrag“.** Er rechnet mit dem Grundbetrag, der als Gesetzeswert richtig ist. **Geändert:** „findet nicht den geltenden Betrag“.
8. **Abschnitt 4, Schlussabsatz: „Dieselbe Wirkung zeigte sich später … Die Fragen, die dort offen blieben, sind meist keine Rechenfehler“.** „Dieselbe Wirkung“ (ein Fehler in einem Grundmodul wirkt weit) wird danach nicht belegt; „meist“ ist nicht gezählt. **Geändert und gekürzt** auf die belegte Aussage (Auslegungsfragen, etwa Werbeabgabe).
9. **Abschnitt 5.3: „legte der Plan für jedes seiner Pakete drei fest“.** PLAN.md hat sechs Regeln für Ring 11 (neben Rechenregel, Landesrecht, Praxisfall auch `steuern.json`, Fragen und Fall, Reihenfolge). **Geändert:** „unter anderem drei“.
   **Abschnitt 2.3: „führen die Module beide Fassungen, und ein Änderungstest (`Aenderungen.lean`) hält den Unterschied fest“.** `Aenderungen.lean` deckt die Jahreswechsel-Pakete (AP 106 bis 108); die Module von Ring 11 halten den Fassungsvergleich meist in eigenen Sätzen. **Geändert:** „etwa in `Aenderungen.lean`“.

### Klasse 4: Kleinere Unschärfen

* **Schaumweinsteuergesetz:** „seit 1. Jänner 2022 außer Kraft“ ohne die Weitergeltung für Altfälle (§ 48k Abs 1 Z 1 und 2). **Geändert:** „und gilt nur noch für Altfälle“.
* **BStMG § 11 Abs 2 Satz 2 (Abschnitt 2.5):** Der Bericht nannte nur „Zehntages-, Zweimonats- und Jahresvignetten“; im Wortlaut steht „für Eintagesvignetten und für Zehntages-, Zweimonats- und Jahresvignetten, die ab dem 1. Dezember 2026 …“. **Geändert** (die Lesarten-Sätze betreffen weiter die drei; die Eintagesvignette ist in beiden Lesarten digital).
* **Redundanz (Auftrag 6):** Die Regeln „nicht gefunden“ und „Grundbetrag und geltender Wert“ standen in 2.2 und noch einmal als Aufzählungspunkte in 5.3; jetzt ein Absatz mit Verweis. Die Grenze „Praxisfälle sind wenige“ wiederholte 3.4 und ist gekürzt; die Wiederholung „Ring 11 ist abgeschlossen: …“ im Ausblick
  ist gekürzt. Der Bericht hat 18 Seiten (v1.1: 10); die drei neuen Auszüge, die Tabelle und die Liste der Fehlerklassen sind der Rest der Mehrlänge.
* **Overfull-Boxen:** vier vor der Korrektur (2,2 pt in der Klasse „Voreinstellung `true`“; 31,3 pt in der Pkw-Befundzeile; 3,2 pt in „Die Abgabenliste kennt nur einfache Haushalte“; 7,3 pt in „Verfügbarkeit“). Nach den Änderungen keine Overfull- und keine Underfull-Meldung, keine undefinierten Verweise.

## Geändert

Nur `paper/oesterreichisches-recht-in-lean4.tex` (Abstract, 2.3, 2.5, 3.4, 3.5, 4, 5.3, 5.4, Grenzen, Ausblick, Verfügbarkeit). `paper/zahlen.tex` und die Lean-Dateien unverändert; nichts committet, getaggt oder hochgeladen.

## Offen, Zweifel (nicht geändert)

* **Parteinamen in EuGH-Zitaten (aus Version 1.1, unverändert):** Fußnoten nennen Ratti, Marshall, Faccini Dori, Pfeiffer, Dominguez, Costa/ENEL, Simmenthal, Unilever Italia, Max-Planck-Gesellschaft und LB. Das sind die üblichen Kurzbezeichnungen der Urteile,
  teils mit Namen von Privatpersonen. AGENTS 4.12 verbietet Namen von Privatpersonen „nirgends im Repo“; ob die Zitierweise der Rechtsprechung davon ausgenommen sein soll (die Regel nennt Behörden, Gerichte, Gesetzgeber und Autoren ausdrücklich, Parteien von Leitentscheidungen nicht),
  entscheidet Harald. Die sichere Fassung wäre Gericht, Datum und Aktenzeichen ohne Kurzname.
* **Issue-Zahlen (84 offen, 36 geschlossen)** stammen aus `paper_zahlen.py --issues`; ohne `gh` nicht neu geprüft. Vor dem Tag erneuern, wenn Issues dazugekommen sind.
* **„oft genannte Zahl ‚über 100 Steuern‘“ (5.1):** Die Herkunft steht nur in Haralds Auftrag zu AP 112; belegt ist, dass wir keine amtliche Veröffentlichung dazu fanden (`site/befunde.md`). Die Formulierung ist nicht falsch, aber nicht belegt.
* **„Claude (Opus 5.5)“ in der Autorenzeile** und die Verteilung Opus/Sonnet in Abschnitt „Einsatz von KI“ stammen aus v1.1 (offen seit dem Review vom 6. 12.); der Hauptagent sollte die Modellangaben vor dem Tag bestätigen.
* **PLAN.md AP 130** nennt als Review-Datei `reviews/<datum>-paper-bericht.md`; diese Datei heißt `reviews/2026-12-08-paper-bericht-v1.2.md`. PLAN, „Review-Stand“ und `machine`-Protokoll sind nicht angepasst (nicht Auftrag des Reviews).
* Die Verordnung „Aufwertung und Anpassung 2027“ ist im RIS am 7. 12. nicht kundgemacht (Reviews AP 106, 121); am 8. 12. nicht erneut abgefragt. Der Bericht sagt „am 7. Dezember 2026“, das bleibt wahr.

## Urteil

Nach den Änderungen ist der Bericht aus Sicht dieses Reviews tag-reif (`bericht-v1.2`), mit den Entscheidungen für Harald oben (Parteinamen, Modellangaben, Issue-Zahlen, aiXiv-Upload erst nach seiner Freigabe).

Inoffiziell, keine Rechtsauskunft.
