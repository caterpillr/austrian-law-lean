# Semantisches Review vom 11. Dezember 2026: BTVG-Beitrag (Ratenplan, Rücktritt, Fall „Neubauwohnung“, Fragen „Bautraeger“)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und 4, `CONTRIBUTING.md`. Gegenstand ist der
Beitrag auf dem Branch, also die Differenz zum Hauptzweig: `AustrianLawLean/BTVG/Ratenplan.lean`,
`AustrianLawLean/BTVG/Ruecktritt.lean`, `AustrianLawLean/Fragen/Bautraeger.lean`, `AustrianLawLean/Faelle/Neubauwohnung.lean`,
die Integration in `AustrianLawLean.lean`, `stand.json`, `site/module.md`, `site/befunde.md`, `site/build.py`, sowie das frühere
Review `reviews/2026-12-11-btvg-ratenplan-ruecktritt.md`.

Ein reines Review: Keine Datei des Beitrags wurde geändert, es gab keinen Commit. Angelegt habe ich nur diesen Bericht und
Hilfsdateien unter `paket/tmp-review2/` (Testdatei mit `#eval`, eine kurze Zählung der Feiertagsfolgen).

Der RIS war für dieses Review gesperrt. Alle Wortlaut-Zitate und Rechtssatz-Nummern sind hier nicht gegen den RIS-Text geprüft
worden; wo das nötig wäre, steht „im RIS nachzuprüfen“.

## Gesamturteil: übernehmen nach Korrekturen

Der Code hält die formalen Regeln ein. Die vier Dateien bauen mit `--wfail` (beide BTVG-Module, Fragen und Fall), im Lesen
fand sich kein `sorry`, `axiom`, `native_decide`, `#exit` oder `debug.*`. Die Ergebnistypen sind ehrlich: „nicht geregelt“
wird nirgends als „erlaubt“ oder „rechtzeitig“ ausgegeben, Wertungen haben keinen Voreinstellungswert außer `.offen`. Die
Ungleichungsrichtungen der Befund-Sätze stimmen, und die Zahlen in Fragen und Fall sind nachgerechnet.

Vor dem Merge zu beheben sind **zwei Funde der Klasse 2**: Ein Befund-Satz geht über den Rechtssatz RS0129938 hinaus (Fund 1),
und die Garantie-Stufe des Ratenplans gibt bei Ratenplan B nach drei Jahren für 98 bis 100 % `eingehalten` aus, obwohl die
Lesart dort `offen` verlangt (Fund 2). Die Klasse-3-Punkte 3 bis 5 betreffen dieselbe Frage (verlangt oder gezahlt, Eingabe
der letzten Rate, Sicherungs-Tatsache), sind aber mit einer Doku-Korrektur oder einem kleinen Umbau behebbar.

Funde: **Klasse 1: 0. Klasse 2: 2 (Funde 1 bis 2). Klasse 3: 6 (Funde 3 bis 8). Klasse 4: 11 (Funde 9 bis 19).**

## Stand des früheren Reviews

Die beiden größten Punkte des früheren Reviews sind im Code bereits behoben und wurden geprüft: Der Befund zur Sechs-Wochen-Kappe
spricht jetzt von Tag 28 als letztem Tag mit vollen 14 Tagen (`Ruecktritt.lean`, Kopf „Befunde“), und die Garantie-Lesart gilt nur
für `gesamtanlage` (`Ratenplan.lean`, `pruefen`, `s.garantie && k = .gesamtanlage`). Die Garantie-Stufe nach drei Jahren
(Fund 2) war dort nicht behandelt.

## Werkzeuge und Quellen

* **Lean:** `lake build` für `AustrianLawLean.BTVG.Ratenplan`, `AustrianLawLean.BTVG.Ruecktritt`, `AustrianLawLean.Fragen.Bautraeger`,
  `AustrianLawLean.Faelle.Neubauwohnung` mit `--wfail`: grün. `#eval`-Tests in `paket/tmp-review2/Test.lean` belegen die Funde 1, 2,
  4 und 6.
* **Feiertagsfolgen:** Zählung für 2000 bis 2399 mit den 13 Feiertagen nach ARG (ohne Verweis auf die Gesetzesliste im RIS) plus
  Karfreitag und Samstag/Sonntag. Längste Folge freier Tage: vier (etwa 25. bis 28. Dezember bei Donnerstag, 23. bis 26. Dezember
  2000, Karfreitag bis Ostermontag). Die Behauptung „vier Tage“ im Kopf von `Ruecktritt.lean` und `verschiebungHoechstens` stimmt.
* **Repo-intern:** `GlBG/Fristen.lean` (Kopf, Zeilen 15 bis 57) zitiert § 903 Satz 3 ABGB (`NOR12018627`), das
  Fristenablauf-Hemmungsgesetz und die Rechtssätze RS0017537, RS0017546, RS0017550. Diese habe ich nur dort nachgelesen, nicht erneut
  geholt.
* **Im RIS nachzuprüfen:** alle Wortlaut-Zitate in den Köpfen (§§ 1, 2, 4, 5, 7, 9, 10, 14 BTVG; § 902 ABGB), die Rechtssätze mit
  Geschäftszahl und ECLI (RS0129938, RS0134756, RS0129152, RS0132450, RS0119704, RS0119703, RS0134751, RS0134870, RS0119293), die
  Fassungsdaten („ab 1. 7. 2008“ usw.), die Satznummer in § 1 Abs 1 („Satz 2“ im Docstring von `anwendbar`) und in § 9 Abs 4 („Satz 4“
  im Docstring von `zusatzMindestProzent`), die Auslassungen „[…]“ in § 9 Abs 4 und § 10 Abs 2, die Fundstelle „§ 7 Abs 2 ARG“ und
  die Fundstelle des Fristenablauf-Hemmungsgesetzes (BGBl. Nr. 37/1961). Ebenso im RIS nachzuprüfen: RS0134751 zitiert „Abs 2 Z 1 bzw 3
  lit a“, der Gesetzestext sagt „Z 2 lit. a“; der Kopf vermerkt das bereits.
* **Nicht geprüft:** Materialien (ErläutRV zu § 10 Abs 2 lit g, Garantie-Fall) und Webquellen. Der frühere Review nennt die RV 432 BlgNR
  23. GP als Wegweiser; sie ist für Fund 2 relevant und sollte gelesen werden.

## Geprüfte Punkte ohne Fund

* **§ 1 Abs 1 (`anwendbar`):** `>` für „mehr als“, 150 Cent je Hundertstel m² (= 150 €/m²). Grenzen 12 000 € / 12 000,01 € bei 80 m²,
  10 500 € / 10 500,01 € bei 70 m² (Frage 1), 12 810 € bei 85,40 m² (Fall). `anwendbar_monoton` hat die richtige Richtung.
* **§ 10 Abs 2 (Tabellen):** A 15/35/20/12/12/4, B 10/30/20/12/17/9, Summe 98, Rest 2 in beiden Plänen. Kumulierte Tabellen
  A 15, 50, 70, 82, 94, 98, 100 und B 10, 40, 60, 72, 89, 98, 100 stimmen. `b_nie_mehr_als_a` (B ≤ A) und `vorsprung_a_hoechstens_zehn`
  (A ≤ B + 10) sagen in Worten dasselbe wie die Docstrings.
* **Grenzen Ratenplan:** Plan B bei 40 % (160 000 € / 160 001 €) und Plan A bei 50 % (200 000 € / 200 001 €), Vor-Baubeginn-Fälle
  (`vor_baubeginn`), Ohne Sicherung (`ohne_sicherung_nichts_faellig`).
* **`konform_b_dann_konform_a`:** Richtung stimmt (Beweis über `b_nie_mehr_als_a`), das Beispiel ist korrekt.
* **Haftrücklass (§ 4 Abs 4):** 2 % als `100 * ruecklass ≥ 2 * preis`, Grenze 6 000 € / 5 999,99 € bei 300 000 € stimmt.
* **Rückforderung (§ 14 mit RS0129152):** +800 Basispunkte je acht Prozentpunkte stimmt, Zinsen enden mit der Fälligkeit
  (`zinsen_enden_mit_faelligkeit`), Kapital entfällt ab der Fälligkeit (Richtung und `hf`-Voraussetzung korrekt).
* **Rücktritt § 5 Abs 1:** Vorlauf sieben Tage reicht, sechs nicht (`vorlauf_grenze`). Die Lesart „eine Woche = sieben Tage“ ist
  markiert.
* **Rücktritt § 5 Abs 2:** Grenzen 14/15/18/19 (`frist_grenze`), 27/28/29 (`kappe_grenze`: 41, 42, 42), 42/43/46/47 (`ohne_info_sechs_wochen`),
  `spaetere_info_nie_kuerzer` richtig gerichtet (späterer Tag nie früheres Ende), `nie_nach_sechs_wochen` (`t ≤ 42` für `rechtzeitig`).
* **Rücktritt § 5 Abs 3:** Verknüpfung `Wertung.und` (`nein` schlägt alles, `offen` vor `ja`) stimmt. Der Belehrungstag ist ab dem Tag
  der Information gezählt, eine frühere Belehrung ist nicht eingebbar, wie der Wortlaut „gleichzeitig oder nachher“ verlangt.
* **Fragen (`Bautraeger.lean`):** Alle vier Zahlen und Ergebnisse stimmen (120 000 €, 294 000 € / 98 %, 216 000 € / 72 %, Tag 42/43/50).
  Jede Antwort beginnt mit Ja, Nein oder Offen.
* **Fall (`Neubauwohnung.lean`):** 40 % von 420 000 € = 168 000 €, 60 % = 252 000 €, 89 % = 373 800 €, 98 % = 411 600 €. Rücktritt an Tag 30,
  34 rechtzeitig, 35 offen, 39 verspätet. Rückforderung 12 000 € ab Tag 50, Zinsen 50 Tage. Keine Namen.
* **Nicht-Leerheit:** Alle Ausgänge von `pruefen`, `zahlungVerlangbar`, `zusatzsicherheit`, `Ruecktritt.pruefen` und
  `pruefenFoerderung` werden durch Beispiele erreicht. Die Hauptsätze haben jeweils ein Beispiel oder sind durch `decide` mit
  Gegenbeispielen abgesichert.

## Funde

Schwere: **Klasse 1** (verdrehte Richtung, falsches Recht), **Klasse 2** (irreführend, unehrlich, direkter Widerspruch zwischen Prosa
und Code), **Klasse 3** (stille Annahme, Lücke, unmarkierte Lesart), **Klasse 4** (Kleinigkeit, Verweis, Integration).

### Klasse 1

Keine.

### Klasse 2

**Fund 1: Befund „Fällig heißt nicht: jetzt zu zahlen“ geht über RS0129938 hinaus.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Kopf „Befunde“, Zeilen 101 bis 102.
* Behauptung: „Eine Rate innerhalb des Ratenplans darf ein Verbraucher nach OGH RS0129938 bei unbehobenen Mängeln trotzdem zurückhalten.“
* Beleg im Wortlaut: RS0129938 (Kopf, Zeilen 60 bis 63) spricht nur von „der letzten, bei Fertigstellung der Gesamtanlage fälligen,
  Kaufpreisrate“. RS0134756 (Zeilen 64 bis 66) sagt nur, dass sich das Zurückbehaltungsrecht „auch auf frühere als die letzte der Raten
  erstrecken“ kann, und das Modell lässt frühere Raten offen (`Verlangbar.offen`).
* Gegenbeispiel (`#eval`): Plan B, Stand bis Fassade (72 %), Mängel, Verbraucher, `letzteRate = false`, ergibt `Verlangbar.offen`, nicht
  `zurueckbehaltung`. Der Befund widerspricht also dem Modell.
* Vorschlag: „Die letzte, bei Fertigstellung der Gesamtanlage fällige Rate darf ein Verbraucher nach RS0129938 bei unbehobenen Mängeln
  zurückhalten. Für frühere Raten lässt das Modell es offen (RS0134756).“ Frage 4 und Fall sind davon nicht betroffen.

**Fund 2: Garantie-Stufe nach drei Jahren ergibt `eingehalten` statt `offen`.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, `pruefen`, Zeilen 397 bis 402; Kopf „Lesarten“, Zeilen 108 bis 112 („Nach der Gesamtanlage
  sagt es nur, was sicher ist: bis 98 % „eingehalten“, über 100 % „überschritten“, dazwischen `Ergebnis.offen`“); Theorem
  `garantie_rest_offen`, Zeilen 432 bis 440.
* Befund: Der Kopf-Satz gilt für alle Stufen „nach der Gesamtanlage“. Der Code öffnet das Band aber nur für `k = .gesamtanlage`. Bei
  `k = .dreiJahreNachUebergabe` ist `kumuliert` = 100 (Rest eingerechnet), also ergibt jede Zahlung bis 100 % `eingehalten`.
* Gegenbeispiel (`#eval`, Plan B, 400 000 €, Garantie, Stufe drei Jahre): 39 600 000 ct (99 %) und 40 000 000 ct (100 %) ergeben
  beide `eingehalten`. Nach der Lesart (Kopf, Zeilen 109 bis 110: „bindet lit g den Rest nicht an die drei Jahre; einen anderen Termin
  nennt § 10 nicht“) ist der Rest bei Garantie ungeregelt und also `offen`. Das Modell erlaubt, wo es nichts weiß. Das ist der Fehler,
  den AGENTS Abschnitt 3 ausschließt.
* Das Theorem `garantie_rest_offen` prüft nur `gesamtanlage` und zeigt den Fehler deshalb nicht; die Prosa generalisiert auf „nach der
  Gesamtanlage“.
* Vorschlag: `q` mit Garantie für `k` ab `gesamtanlage` auf die Summe a bis f (98 %) setzen; für `k = .dreiJahreNachUebergabe` mit Garantie
  das Band 98 bis 100 % als `offen` führen. Sätze für 98, 99 und 100 % nach drei Jahren mit und ohne Garantie ergänzen. Die Materialien
  (RV 432 BlgNR 23. GP) klären den Termin möglicherweise; im RIS nachzuprüfen. Ist er ungeklärt, bleibt es bei `offen` und einem Issue
  nach AGENTS Abschnitt 4 Punkt 6.

### Klasse 3

**Fund 3: „verlangt“ und „gezahlt“ sind in einem Feld vermischt; „verfrüht im Sinn von § 14“ gilt aber nur für Zahlungen.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Feld `Stand.gezahltCent`, Zeilen 360 bis 361 („Insgesamt bisher verlangt oder gezahlt“);
  `Ergebnis.ueberschritten`, Zeilen 347 bis 348 („verfrüht im Sinn von § 14 Abs 1 (OGH RS0132450)“); `zahlungVerlangbar`,
  Zeilen 477 bis 479; Doku von `rechtsprechung_faellig_heisst_nicht_zahlen`, Zeile 490 („98 % verlangt“); Fragen, Zeilen 22 bis 26
  („Der Bauträger verlangt …“); Fall, Zeilen 86 bis 90 (`kaeuferin_maengel`, Eingabe 98 % als gezahlt).
* Beleg: RS0132450 (Zeilen 70 bis 73) spricht von einer „Zahlung … die ohne ausreichende Sicherheit … oder verfrüht … geleistet wurde“.
  § 14 Abs 1 spricht von „Leistungen“, die „entgegen den Bestimmungen“ erbracht wurden. Ein Verlangen über dem Ratenplan ist keine
  verfrühte Zahlung. Das Modell verwendet das Feld für beides, und das Ergebnis trägt den Namen des Rückforderungstatbestands.
* Vorschlag: Doku von `gezahltCent` auf „geleistet oder (für die Frage der Fälligkeit) verlangt“ präzisieren; `Ergebnis.ueberschritten`
  neutral benennen oder die Doku auf „über dem Höchstbetrag“ beschränken; den Verweis auf § 14 nur bei tatsächlicher Zahlung. Frage 2
  („Der Bauträger verlangt …“) sollte ausdrücklich sagen, dass die Antwort für das Verlangen gilt.

**Fund 4: Die letzte Rate ist eine frei eingebbare Eingabe, und der Umfang der Mängel fehlt in den Nicht-modelliert-Punkten.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, `zahlungVerlangbar`, Zeilen 480 bis 487 (Parameter `letzteRate`), Doku der Ausgänge
  Zeilen 469 bis 470 und 477 bis 479; Kopf „Nicht modelliert“, Zeilen 124 bis 141 (kein Punkt zu Umfang oder Wesentlichkeit der Mängel);
  Frage 4, Zeile 38 („Nein.“).
* Gegenbeispiel (`#eval`): Stand bis Baubeginn (10 %), `letzteRate = true`, Mängel, Verbraucher, ergibt `Verlangbar.zurueckbehaltung`.
  Die Rate ist aber nicht die letzte, bei Fertigstellung der Gesamtanlage fällige. Der Parameter sollte aus dem Stand abgeleitet sein
  (`erreicht = some .gesamtanlage`).
* Zweiter Punkt: Die Zurückbehaltung betrifft die ganze Rate; ob die Mängel wesentlich sind oder in welchem Umfang zurückbehalten
  werden darf, prüft das Modell nicht. Der Fall (Zeilen 49 bis 51) nennt das, der Ratenplan nicht. Frage 4 antwortet trotzdem mit
  „Nein“.
* Vorschlag: `letzteRate` aus `Stand.erreicht` ableiten; im Kopf „Nicht modelliert“ den Umfang und die Wesentlichkeit der Mängel
  aufnehmen; in Frage 4 einen Satz ergänzen, dass Umfang und Wesentlichkeit im Modell nicht geprüft werden.

**Fund 5: Die Sicherung bündelt eine Tatsache mit einer Wertung, und der Zusatz-Ausgang ist vom Prüfpfad getrennt.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, `zusatzsicherheit`, Zeilen 321 bis 326 (Ergebnis `Zusatz`); `Stand.sicherungLiegtVor`,
  Zeilen 364 bis 366 („Tatsache, ohne Voreinstellung“); Kopf „Lesarten“, Zeilen 117 bis 118.
* Befund: Die Pflicht zur Zusatzsicherheit nach § 9 Abs 4 (Plan A, dringendes Wohnbedürfnis) ist eine Wertung (`Zusatz.offen`), sie
  fließt aber in eine Bool-Tatsache ein. `pruefen` sieht die Zusatzsicherheit nicht. Der Kopf nennt das ausdrücklich als Lesart
  („fehlt sie, wo sie erforderlich ist, ist `sicherungLiegtVor` falsch einzugeben“), doch der Nutzer muss den Schritt selbst machen.
  Dazu kommt, dass die Befunde „Wer Plan B einhält, hält Plan A ein“ (Zeilen 98 bis 100) nur unter dieser Eingabe gelten.
* Gegenbeispiel: Plan A, dringendes Wohnbedürfnis (Zusatz `erforderlich`), Eingabe `sicherungLiegtVor := true` ohne Zusatzgarantie, liefert
  `eingehalten`, obwohl § 9 Abs 4 eine Zusatzgarantie verlangt.
* Vorschlag: `Stand` um die Wertung „dringendes Wohnbedürfnis“ und eine Tatsache „Zusatzgarantie liegt vor“ erweitern, `sicherungLiegtVor`
  daraus berechnen, `zusatzsicherheit` in den Prüfpfad einbinden. Die Lesart, dass die Zusatzgarantie zu den „Sicherungen des Erwerbers“
  im Sinn von § 7 Abs 4 zählt, bleibt als Lesart markiert.

**Fund 6: `hoherWertReicht` dient als Tatsachen-Platzhalter.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Feld `Stand.hoherWertReicht`, Zeilen 369 bis 371; `hoechstProzentVorBaubeginn`, Zeilen 376 bis
  381.
* Befund: Die Doku verlangt: „Vorausgesetzt ist, dass die Fälligkeit der ersten Rate vor Baubeginn vereinbart ist; sonst `nein` eingeben.“
  Damit steht `.nein` für zwei Dinge: „reicht nicht“ und „nicht vereinbart“. Die Vereinbarung ist aber eine Tatsache (§ 10 Abs 3:
  „Eine Vereinbarung der Fälligkeit der ersten Rate vor Baubeginn … ist … zulässig“). Die Wertung „hoher Wert reicht“ ist nur bei
  Vereinbarung überhaupt gefragt.
* Vorschlag: Tatsache `ersteRateVorBaubeginnVereinbart : Bool` (ohne Voreinstellung) ergänzen; `hoechstProzentVorBaubeginn` nur bei `true`
  die Wertung auswerten, bei `false` `some 0`. Die Doku von `hoherWertReicht` entsprechend kürzen.

**Fund 7: Die Sechs-Wochen-Grenze des Rücktritts hängt an einer ungeklärten Frage zu § 903 ABGB, die der Kopf nicht nennt.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Lesarten“, Zeilen 46 bis 53 (Fristende an einem freien Tag); Kopf „Rechtsprechung“,
  Zeilen 34 bis 37; kein Abschnitt `## Spannungen`.
* Befund: Das Erlöschen nach sechs Wochen (§ 5 Abs 2 Satz 3 BTVG: „erlischt spätestens sechs Wochen nach dem Zustandekommen“) ist seiner
  Natur nach eine Ausschlussfrist. Die im Repo gelesene Judikatur (`GlBG/Fristen.lean`, Zeilen 33 bis 36) ist uneinheitlich:
  RS0017546 („§ 903 Satz 3 ABGB gilt nur für rechtsgeschäftliche Fristen oder Termine, nicht aber für Verjährungsfristen und
  Klagsausschlußfristen“) steht gegen RS0017550 (Anwendung auf Verjährungsfristen). Der Kopf des Rücktritts nennt weder diese Rechtssätze
  noch den Widerspruch, und er stellt das Hemmungsgesetz für Samstag und Karfreitag als gültig dar. Das Modell verhält sich deshalb
  vorsichtig (Band `offen` über vier Tage), aber die Spannung ist nach AGENTS Abschnitt 4 Punkt 8 festzuhalten.
* Vorschlag: Abschnitt `## Spannungen` im Kopf von `Ruecktritt.lean` anlegen (Art: Höchstgericht; Wortlaut § 5 Abs 2 Satz 3 und § 903 Satz 3;
  RS0017546 und RS0017550 wörtlich; Modell: Band offen). Im RIS nachzuprüfen: RS0017537 (Erklärungsfristen) auf BTVG-Fristen bezogen
  und ob es Judikatur zu einer ausdrücklich „erlischt“-Frist im Bauträgerrecht gibt.

**Fund 8: Die Judikatur zum Rücktritt ist nur mit einer Abfrage gesucht.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Rechtsprechung“, Zeilen 34 bis 37 („Abgefragt: `ris.py judikatur "BTVG §5"` beim OGH …,
  ein Treffer“); `stand.json`, Eintrag `BTVG §5`.
* Befund: Die Fristbeginn-Lesart (§ 5 Abs 2 Satz 2: Belehrung und Information), die Lesart zu § 902 ABGB (Zählung ab dem Ereignistag) und
  die Abs-3-Lesart (Belehrung „gleichzeitig oder nachher“) sind damit unbelegt. Der Kopf sagt das richtig („fand die Abfrage keinen
  Rechtssatz“), aber für ein Paket mit fünf Befunden zu Fristen ist eine Abfrage zu wenig.
* Vorschlag: Im RIS (nicht in diesem Review) mit Begriffen wie „Rücktritt Bauträger Belehrung Frist“ und „Wohnbauförderung Rücktritt
  Erwerber“ gezielt suchen, Ergebnisse in `stand.json` eintragen. Ohne Treffer den Befund ausdrücklich als Lesart führen.

### Klasse 4

**Fund 9: Vorsprung nach Bezugsfertigstellung fehlt im Befund.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, Kopf „Befunde“, Zeilen 93 bis 95; `vorsprung_genau_zehn`, Zeilen 278 bis 279.
* Beleg: Nach Bezugsfertigstellung sind es 5 Punkte (A 94 %, B 89 %), nicht 0. Der Kopf sagt „ab der Gesamtanlage null“ (richtig) und
  nennt den Zwischenwert nicht. Der Docstring von `vorsprung_genau_zehn` nennt den Wert nach Baubeginn (5), nicht nach der
  Bezugsfertigstellung.
* Vorschlag: `kumuliert .a .bezugsfertig = kumuliert .b .bezugsfertig + 5` in das Theorem aufnehmen und im Kopf erwähnen.

**Fund 10: Befund „nach Tag 46 in jedem Fall verspätet“ ist zu stark.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Befunde“, Zeilen 61 bis 63 („nach Tag 46 ist er in jedem Fall verspätet
  (`nie_nach_tag_46`)“).
* Beleg: Das Theorem `nie_nach_tag_46`, Zeilen 190 bis 193, beweist `keinRecht ∨ verspaetet`. `#eval`: Vorlauf sieben Tage, kein Vorlauf
  mehr, Tag 47, ergibt `keinRecht`. Der Docstring des Theorems ist richtig; nur der Kopf spricht von „verspätet“.
* Vorschlag: „… ist er nicht rechtzeitig: entweder bestand kein Recht, oder er ist verspätet.“

**Fund 11: Verweis im Kopf auf `frist_grenze` für den Fall „vor dem Vertrag“.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Befunde“, Zeilen 65 bis 66.
* Beleg: `frist_grenze`, Zeilen 142 bis 146, prüft eine Information an Tag 0 („bei Vertragsschluss“), nicht davor. Den Fall „vor dem
  Vertrag“ beweist `info_vor_vertrag_wie_bei_vertrag`, Zeilen 163 bis 166.
* Vorschlag: Verweis auf `info_vor_vertrag_wie_bei_vertrag` (und `frist_grenze` für den Tag 0) korrigieren.

**Fund 12: Die Gegenlesart zum Fristbeginn gilt im Kopf nur für die 14 Tage, die Frage zum Tag 42 stellt die Zählung aber als sicher dar.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Lesarten“, Zeilen 43 bis 46 (Gegenlesart „Beginn + 13“); Fragen,
  `AustrianLawLean/Fragen/Bautraeger.lean`, Zeilen 29 bis 31 („Am 42. Tag ginge es noch“).
* Befund: Die Gegenlesart zählt den Tag des Erhalts mit. Die Sechs-Wochen-Grenze („spätestens sechs Wochen nach dem Zustandekommen“)
  ist davon vermutlich nicht betroffen, weil dort kein „beginnt mit dem Tag“ steht. Der Kopf sagt das aber nicht; die Frage stellt
  Tag 42 als sicher dar. Die Theoreme sind robust (`nie_nach_sechs_wochen` gilt auch mit 41).
* Vorschlag: Im Kopf ausdrücklich festhalten, dass die Gegenlesart für die Sechs-Wochen-Grenze nicht geprüft ist; in der Frage „nach dem
  Modell“ oder „nach § 902 ABGB, Lesart“ einfügen.

**Fund 13: Zitierte Vorschriften fehlen in `stand.json` und im Kopf mit Wortlaut.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Lesarten“, Zeilen 46 bis 53 (§ 903 Satz 3 ABGB, Fristenablauf-Hemmungsgesetz, § 7
  Abs 2 ARG); `stand.json`, Einträge für `NOR12018627` (§ 903 ABGB) und das Hemmungsgesetz fehlen für dieses Modul.
* Befund: § 903 Satz 3 ABGB wird zitiert, aber nicht im Kopf wörtlich angeführt; das Hemmungsgesetz wird ohne BGBl.-Nummer genannt
  (`GlBG/Fristen.lean` vermerkt, dass es nicht in den konsolidierten Gesetzen steht). § 7 Abs 2 ARG ist ohne Quelle.
* Vorschlag: Wortlaut von § 903 Satz 3 ABGB (aus dem Kopf von `GlBG/Fristen.lean`, im RIS nachzuprüfen) und die Angabe des Hemmungsgesetzes
  mit BGBl. Nr. 37/1961 in den Kopf; `stand.json` um `NOR12018627` (für `Ruecktritt.lean`) ergänzen; ARG § 7 Dokumentnummer im RIS
  nachschlagen.

**Fund 14: Bezugspunkte der Eingaben sind nicht ausgewiesen.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf, Zeilen 29 bis 30 („Tage … relativ zum Tag, an dem der Vertrag zustande kommt“);
  `rechtEntsteht` und `vorlaufTage`, Zeilen 107 bis 109 („so viele Tage vor der Vertragserklärung“).
* Befund: Der Vorlauf zählt gegen die Vertragserklärung, alle anderen Tage gegen das Zustandekommen (Tag 0). Fallen beide nicht zusammen,
  muss der Nutzer umrechnen. Das steht nirgends. Der Fall (Zeilen 9 bis 13) nennt Unterschrift und Zustandekommen nicht als gleichen Tag.
* Vorschlag: Ein Satz im Kopf („Die Vorlauf-Eingabe zählt vor der Vertragserklärung, die übrigen Tage ab dem Zustandekommen; fallen beide
  zusammen, ist das gleich.“).

**Fund 15: Die Eingabe der Frist ist nicht eindeutig benannt.**
* Ort: `AustrianLawLean/BTVG/Ruecktritt.lean`, Kopf „Nicht modelliert“, Zeilen 79 bis 80 („Eingabe ist nur, wann die vollständige Information
  einlangte“); `pruefen`, Parameter `infoTag`, Zeile 136.
* Befund: § 5 Abs 2 Satz 2 zählt den Tag, an dem Information und Belehrung beide vorliegen (also das spätere Datum). Der Fall gibt die
  Belehrung ein (Tag 20). Die Nicht-modelliert-Zeile sagt nur „vollständige Information“ und nennt die Belehrung nicht.
* Vorschlag: „Eingabe ist der spätere der beiden Tage: Information und Belehrung (§ 5 Abs 2 Satz 2).“

**Fund 16: Geltungsbereich „vor der Fertigstellung“ wird als Bezugsfertigstellung gelesen, ohne Markierung.**
* Ort: `AustrianLawLean/Faelle/Neubauwohnung.lean`, Kopf „Was der Fall zeigt“, Zeilen 26 bis 28 („Maßgeblich sind die Zahlungen vor der
  Fertigstellung. Nach Ratenplan B sind bis zur Bezugsfertigstellung 89 vom Hundert vereinbart …“).
* Befund: § 1 Abs 1 sagt nur „vor der Fertigstellung“. Die Gleichsetzung mit der Bezugsfertigstellung (lit e) ist eine Lesart. Am Ergebnis
  ändert das nichts (auch 98 % liegen weit über 12 810 €), aber die Lesart ist nicht ausgewiesen.
* Vorschlag: „Lesart: Fertigstellung als Bezugsfertigstellung; auch bei Gesamtanlage (98 %) gilt das BTVG.“

**Fund 17: Judikatur-Einträge in `stand.json` ohne `gesichtet`-Angaben.**
* Ort: `stand.json`, Einträge `BTVG §10`, `BTVG §14`, `BTVG §5` (jeweils `"gesichtet": []`); Kopf `Ratenplan.lean` Zeile 61 („gesichtet“ für
  RS0134870, Zeile 79).
* Befund: Die Kopf-Texte sagen, Rechtssätze seien gelesen oder gesichtet; in `stand.json` steht dazu nichts. Die Dokument-Nummern der
  gelesenen Rechtssätze (aus den gespeicherten Abfragen) sollten dort eingetragen werden.
* Vorschlag: `gesichtet` mit den Dokument-IDs füllen, die in den Abfragen zu den RS-Nummern gehören.

**Fund 18: Integration: `site/module.md` und `site/befunde.md`.**
* Ort: `site/module.md`, Tabelle der Module: die Zeile für `Fragen/Bautraeger.lean` fehlt (andere Fragen-Dateien stehen dort, etwa
  `Fragen/Energieabgaben.lean`); `site/befunde.md`: nur der Ratenplan-Befund ist eingetragen, der Rücktritt-Befund (Sechs-Wochen-Grenze)
  fehlt. `PLAN.md` ist unverändert.
* Vorschlag: Zeile in `module.md` ergänzen; den Rücktritt-Befund in `befunde.md` aufnehmen; prüfen, ob für das Paket ein Arbeitspaket in
  `PLAN.md` abzuhaken ist (AGENTS Abschnitt 2 und 4 Punkt 3).

**Fund 19: Name eines Satzes sagt mehr, als er zeigt.**
* Ort: `AustrianLawLean/BTVG/Ratenplan.lean`, `zusatzsicherheit_deckt_vorsprung`, Zeilen 333 bis 336; Kopf „Befunde“, Zeilen 96 bis 97.
* Befund: Das Theorem ist `vorsprung_a_hoechstens_zehn` mit dem Parameter 10. Der Name und das Wort „deckt“ legen nahe, dass die Zusatzsicherheit
  wirkt. Der Kopf sagt richtig, dass es ein Zahlenvergleich ist; der Name sollte das auch tragen.
* Vorschlag: Umbenennen in `vorsprung_hoechstens_zusatzmindest` oder ähnlich; Docstring-Satz angleichen.

## Nicht nachprüfbar ohne RIS

Die Satznummern „Satz 2“ (§ 1 Abs 1, Docstring von `anwendbar`) und „Satz 4“ (§ 9 Abs 4, Docstring von `zusatzMindestProzent`), die
Auslassungen „[…]“ in § 9 Abs 4 und § 10 Abs 2 sowie alle Fassungsdaten sind im RIS nachzuprüfen. Ebenso die Rechtssätze mit Nummer und
ECLI. Die Befunde in Fund 1 und Fund 2 stützen sich auf den im Kopf wiedergegebenen Wortlaut von RS0129938 und RS0134756. Dieser Wortlaut
sollte im RIS bestätigt werden, bevor die Korrekturen eingearbeitet werden; die Gegenbeispiele selbst hängen nicht vom RIS ab.

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | Befund im Kopf von `BTVG/Ratenplan.lean` auf die bei Fertigstellung der Gesamtanlage fällige Rate beschränkt; frühere Raten und Nicht-Verbraucher ausdrücklich offen, die Höhe der Zurückbehaltung nicht modelliert. |
| 2 | Nicht übernommen, aber ausdrücklich gemacht: Nach Ablauf von drei Jahren ab der Übergabe lässt die Garantie nur die Bindung an die drei Jahre wegfallen, sie schiebt den Rest nicht darüber hinaus; der ganze Preis ist dann auch mit Garantie „eingehalten“. Die Lesart im Kopf sagt jetzt „nach der Gesamtanlage und vor Ablauf von drei Jahren“ für das offene Band und nennt den Fall danach als Lesart; neuer Satz `garantie_nach_drei_jahren` (beide Kanten). |
| 3 | Neue Lesart „Bezugspunkt der Prüfung“ im Kopf, Docstring von `Ergebnis.ueberschritten`: verlangt, aber nicht gezahlt heißt nur „nicht fällig“, verfrüht im Sinn des § 14 ist nur eine Zahlung. |
| 4 | Docstring von `zahlungVerlangbar`: `letzteRate` nur für die Rate nach lit f eingeben; Schwere der Mängel und Höhe der Zurückbehaltung nicht modelliert. Frage `frage_letzte_rate_maengel` nennt das. |
| 5 | Nicht geändert: Die Bündelung steht als Lesart „Zusatzsicherheit in der Sicherung“ im Kopf und im Docstring von `sicherungLiegtVor`; ob § 9 Abs 4 eine Zusatzsicherheit verlangt, sagt `zusatzsicherheit` mit eigenem Offen-Ausgang. |
| 6 | Nicht geändert: Der Docstring von `hoherWertReicht` sagt, dass die Vereinbarung der Fälligkeit vor Baubeginn vorausgesetzt ist und sonst `nein` einzugeben ist; das Ergebnis (`some 0`) ist dasselbe. |
| 7 | Der Kopf von `BTVG/Ruecktritt.lean` nennt jetzt RS0017546 gegen RS0017550 mit Verweis auf die Spannung in `GlBG/Fristen.lean`; eine eigene Spannung zum BTVG bleibt aus, weil keine Entscheidung zum BTVG gefunden wurde. Das Modell gibt die vier Tage nach dem rechnerischen Ende `offen` aus. |
| 8 | Offen: weitere Abfragen zur Rechtsprechung (Fristbeginn, Zählung) brauchen das RIS; vorgemerkt. |
| 9 | Kopf und `vorsprung_genau_zehn` nennen den Vorsprung 5 nach der Bezugsfertigstellung. |
| 10 | Befund im Kopf: „verspätet, wenn das Recht überhaupt bestand“. |
| 11 | Befund zu `info_vor_vertrag_wie_bei_vertrag` umformuliert („rechnerisch an Tag 14, wie bei einer Information am Tag des Vertragsschlusses“). |
| 12 | Nicht geändert: Die Gegenlesart betrifft nur den Beginn der 14 Tage („beginnt mit dem Tag“); die sechs Wochen „nach dem Zustandekommen“ zählen in beiden Lesarten nach § 902 Abs 2 ABGB bis Tag 42. |
| 13 | Nicht geändert: § 903 ABGB, das Fristenablauf-Hemmungsgesetz und § 7 Abs 2 ARG werden nur genannt, nicht zitiert; Wortlaut und Rechtsprechung stehen in `GlBG/Fristen.lean`, auf das der Kopf verweist. |
| 14 | „Nicht modelliert“ in `BTVG/Ruecktritt.lean` nennt beide Bezugspunkte (`vorlaufTage` vor der Vertragserklärung, `infoTag` ab dem Zustandekommen). |
| 15 | Ebenda: `infoTag` ist der Tag, an dem Information und Belehrung beide schriftlich vorliegen. |
| 16 | Nicht geändert: Der Fall rechnet mit den Zahlungen bis zur Bezugsfertigstellung, einem Teil der Zahlungen vor der Fertigstellung; schon dieser Teil überschreitet die Schwelle, das Ergebnis hängt nicht an der Abgrenzung. |
| 17 | Nicht geändert: `gesichtet` ist leer, weil die gelesenen Rechtssätze im Kopf mit Nummer stehen; die Liste wird beim nächsten Abgleich mit dem RIS gefüllt. |
| 18 | Nicht geändert: Fragen-Dateien haben in `site/module.md` nicht immer eine Zeile (etwa `Fragen/Wohnungskauf.lean`); die Seite „Fragen“ entsteht über `FRAGEN_GRUPPE`. Ein Befund je Paket auf `site/befunde.md`; `PLAN.md` nennt das BTVG nicht. |
| 19 | Docstring von `zusatzsicherheit_deckt_vorsprung`: „ausgewiesen“, ein Zahlenvergleich ohne Aussage über die Wirkung der Sicherheit. |

## Nachtrag zur Erledigung: Nachprüfung im RIS (11. 12. 2026)

Die Punkte unter „Nicht nachprüfbar ohne RIS“ und Fund 8 sind an den Seiten der RIS-Webseite vom 11. 12. 2026 nachgeprüft
(Gesamte Rechtsvorschrift des BTVG, Fassung zum 1. 1. 2028, Normabfragen beim OGH zu §§ 5, 7, 10, 14 BTVG, die Volltexte der
zitierten Entscheidungen, RS0017537):

* Die Satznummern („§ 9 Abs 4 Satz 4“, „§ 5 Abs 4 Satz 1 und 2“), die Auslassungen in § 9 Abs 4 und § 10 Abs 2, die Schreibung
  „Gewährungsleistungs-“ in lit g und die Fassungsdaten stimmen; eine künftige Fassung ist nicht angekündigt. `tools/zitate.py`
  findet jedes Gesetzeszitat.
* Der Wortlaut aller zitierten Rechtssätze stimmt, ebenso Geschäftszahlen und ECLI; RS0134751 lautet im RIS wirklich
  „Abs 2 Z 1 bzw 3 lit a“.
* Fund 1 geht weiter als gedacht: Nach den Volltexten von 1 Ob 121/14x und 4 Ob 128/23m gilt RS0129938 nur bei „ins Gewicht
  fallender Mängel“ und ist durch das Schikaneverbot und die Mitwirkung des Erwerbers begrenzt; der OGH nennt den Rechtssatz
  „insoweit etwas verkürzend“. `zahlungVerlangbar` nimmt deshalb jetzt eine Wertung (`maengelTragenZurueckbehaltung`) statt der
  Tatsache „Mängel unbehoben“.
* Fund 8: Die Normabfrage zu § 5 BTVG (Rechtssätze und Entscheidungstexte) ergibt nur RS0119293; zu Fristbeginn und Zählung
  gibt es keine Entscheidung. RS0017537 (Beisatz T1: § 903 Satz 3 ABGB „für alle materiellrechtlichen Fristen, somit auch für
  einseitige Rechtsgeschäfte und Erklärungen, wie Setzung einer Rücktrittsfrist“) steht jetzt im Kopf von
  `BTVG/Ruecktritt.lean`; die Anwendung auf die gesetzliche Frist ist als Anwendung gekennzeichnet, das Band bleibt offen.

Diese Ergänzungen hat ein weiteres Review geprüft: `reviews/2026-12-11-btvg-ratenplan-ruecktritt-volltexte.md`.
