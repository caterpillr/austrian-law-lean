# Review: SchBG (PR-Prüfung)

**Datum:** 2026-12-11
**Reviewer:** ein zweites Modell (GPT-5.5), frische Gegenprüfung, nicht auf den Autorenreview gestützt)
**Gegenstand:** der ganze Beitrag zum Schülerbeihilfengesetz 1983 gegenüber dem damaligen Stand von `main` (Module, Fragen, Fall und die beiden ersten Review-Berichte).
**Dateien:** `AustrianLawLean/SchBG/Anspruch.lean`, `SchBG/Hoehe.lean`, `SchBG/Besondere.lean`, `Fragen/Schuelerbeihilfe.lean`, `Faelle/Schulbeihilfe.lean`; geteilte Einträge in `stand.json`, `site/befunde.md`, `site/module.md`, `site/build.py`, `AustrianLawLean.lean`.
**Methode:** `.agents/skills/semantische-pruefung/SKILL.md`, dazu `AGENTS.md` Abschnitt 3 und `CONTRIBUTING.md`.

**Quellen:** zwischengespeicherte RIS-Texte (Art. II §§ 1 bis 26, § 3 in der Fassung 1994, Art. 1 der Valorisierungsverordnungen 2025 und 2026, Gesetzesübersicht). Entscheidungstexte aus zwischengespeicherten Abfragen von `tools/ris.py judikatur --text` (VwGH 98/10/0380 und 92/10/0434, BVwG W277 2316443-1, W128 2235160-2, W227 2246370-1). Das RIS online wurde nicht abgefragt.

**Vorgehen im Einzelnen:**
1. Alle wörtlichen Zitate in den Modul-Köpfen (Gesetz, Verordnung, Entscheidungen) maschinell gegen die Textdateien geprüft (Whitespace normalisiert, „(Anm. N)“ entfernt, „[…]“ als Trennung). Ergebnis: alle Zitate stehen wörtlich in den Quellen. Der einzige Treffer ohne Fundstelle (`keine Beträge`, Hoehe.lean:321) ist eine Lean-Docstring-Wendung, kein Zitat.
2. Jede Betragsangabe aus Modell, Befunden, Fragen und Fall gegen VO 2025 und VO 2026 (Art. 1, „statt“/„mit“) und den Gesetzestext (§§ 9, 10, 11, 11a, 12) abgeglichen. Alle Werte stimmen (Details unter „Geprüft ohne Fund“).
3. Die Zahlen aller Befunde, Fragen und des Falls unabhängig nachgerechnet (exakte Brüche, Python, nicht die Lean-Beweise). Die Lean-Beweise wurden nicht neu gebaut; die Aussagen wurden am Lean-Text gelesen und mit den Zahlen gegengeprüft.

---

## Klasse 1: verdrehte Ungleichungen, Rundungsfehler

Keine Funde.

Geprüft: `teilEuro` (Hoehe.lean, `((verdoppelt + 10000) / 20000).toNat`) rundet kaufmännisch (ab 50 Cent aufwärts, § 9 Abs 3). Gegenprobe mit exakten Brüchen: 28 604,40 Euro ergibt 1 Euro, 28 604,41 Euro ergibt 0. Ebenso 31 964,40 und 31 964,41 Euro bei der Heimbeihilfe. Die Richtung der Staffel-Ungleichungen (`elternstaffel_monoton`, `elternstaffel_grenzrate`, `betrag_monoton_eltern`) und die Ungleichungen in `nachAms` und `gebuehrendeZehntel` stimmen mit dem Text überein.

---

## Klasse 2: direkte sachliche Widersprüche (Rechtstext, Default oder Rechnung gegen Prosa)

### F2.1 Verminderung bei beiden Beihilfen halbiert (Lesart gegen den Wortlaut des § 12 Abs 1)

- **Stelle:** `SchBG/Hoehe.lean` Z. 171 bis 173 (Annahme 1), Z. 545 bis 552 (`verdoppelt`), Z. 556 (`teilEuro`), Z. 158 bis 160 (Befund „Halbe Erhöhung“). Auswirkung in `Faelle/Schulbeihilfe.lean` Z. 28 bis 32 (`fall_hoehe`, `fall_jaenner`) und in `Hoehe.lean` `heimbeihilfe_letzter_euro` (Z. 681 bis 686).
- **Wortlaut** (§ 12 Abs 1 SchBG, NOR40247497): „Die Grundbeträge für die Schul- und Heimbeihilfe erhöhen oder vermindern sich nach Maßgabe der Abs. 2 bis 8; **steht nur** die Schulbeihilfe oder **nur** die Heimbeihilfe zu, erhöht bzw. vermindert sich der jeweilige Grundbetrag **nur um die Hälfte** der sich aus den Abs. 2 bis 8 ergebenden Beträge.“ Die Halbierung ist also an den Fall gebunden, dass nur eine Beihilfe zusteht. Stehen beide zu, gilt der Grundsatz ohne Halbierung. § 12 Abs 5 spricht ebenfalls von „Die Grundbeträge … vermindern sich um …“, ohne „insgesamt“.
- **Prosa und Modell:** Annahme (1) setzt für beide Beihilfen voraus: „jede trägt die Hälfte der Erhöhungen und der Verminderungen“. Das Modell halbiert die Verminderungen (Elternstaffel, Eigeneinkommen, Ehegatte) also auch bei beiden Beihilfen. Die Annahme ist als Lesart gekennzeichnet. Die Entscheidungen stützen nur die Erhöhung: BVwG W128 2235160-2 teilt die Erhöhung „insgesamt“ hälftig auf (1.130 + 586 und 1.380 + 586 Euro). Zu Verminderungen gibt es keine Entscheidung, das Modul sagt das selbst.
- **Gegenbeispiel (Fall 2.22, Zahlen nachgerechnet):** Bemessungsgrundlage der Eltern 20 000 Euro, beide Beihilfen, ohne Erhöhung. Zumutbare Unterhaltsleistung 1 637,90 Euro.
  - Modell (Halbierung je Beihilfe): Schulbeihilfe 1 076 Euro, Heimbeihilfe 1 496 Euro, Summe 2 572 Euro (Fall Z. 28 und `fall_hoehe`).
  - Wortlaut ohne Halbierung (volle Verminderung je Grundbetrag): Schulbeihilfe 1 895 − 1 637,90 = 257,10, gerundet 257 Euro; Heimbeihilfe 2 315 − 1 637,90 = 677,10, gerundet 677 Euro; Summe 934 Euro.
  - Heimbeihilfe-Ende bei beiden Beihilfen: Modell 31 964,40 Euro (`heimbeihilfe_letzter_euro`), Wortlaut 22 706,40 Euro (Heimbeihilfe 0,50 Euro, gerundet 1 Euro; bei 22 706,41 Euro 0).
  - Der Fall-Befund „1 543,20 statt 2 572 Euro“ (Z. 32, `fall_jaenner`) hängt damit ebenfalls an der Lesart.
- **Befund:** Die Lesart ist gekennzeichnet, aber die Prosa nennt nicht, dass sie dem Wortlaut des § 12 Abs 1 widerspricht, und nicht, wie stark das Ergebnis davon abhängt (Faktor 2,75 im Fall). Der Befund zu „Keine Sprungstelle“ (Z. 145 bis 149) und die Befunde in `site/befunde.md` sprechen von „je Beihilfe“, was nur für den Einzelfall gilt.
- **Vorschlag:** Die Verminderung bei beiden Beihilfen als offene Auslegungsfrage markieren (Issue, Parameter oder „offen“), beide Ergebnisse im Fall ausweisen und die Annahme (1) umformulieren: Erhöhung hälftig nach W128 (Lesart), Verminderung ungeklärt. Dazu ein Eintrag `## Spannungen` in `Hoehe.lean` (Art: Einschränkung oder Gerichte, mit § 12 Abs 1 als Wortlaut und W128 als Entscheidung). Die Suche in den Materialien (ErläutRV zur Novelle, die „insgesamt“ eingeführt hat) ist nicht erfolgt; siehe „Nicht prüfbar ohne RIS“.

---

## Klasse 3: überzogene oder nicht gekennzeichnete Aussagen

### F3.1 § 11 Abs 1: Wohnortbedingung und Schulstufe nicht als Lesart gekennzeichnet (Heimbeihilfe)

- **Stelle:** `SchBG/Anspruch.lean`, `schuleFuerHeimbeihilfe` (Z. 210 bis 212), `grund` (Gesamtprüfung, Heimbeihilfe mit `a.auswaerts`), Befund Z. 83 bis 88.
- **Wortlaut** (§ 11 Abs 1, NOR40247492, wörtlich): „Heimbeihilfe gebührt … für den Besuch einer Polytechnischen Schule, einer Sonderschule oder einer mittleren oder höheren Schule ab der 9. Schulstufe als ordentlicher Schüler **sowie** für den Besuch einer in § 9 Abs. 1 genannten Schule als ordentlicher Schüler, **wenn** der Schulbesuch außerhalb des Wohnortes der Eltern erfolgt, weil 1. …“. Nach dem Satzbau bindet die Wohnortbedingung nur die zweite Gruppe. Das Modell verlangt außerdem für Polytechnische Schule und Sonderschule die 9. Schulstufe und für alle Gruppen einen auswärtigen Schulbesuch.
- **Gegenbeispiel (Wortlaut):** Eine Schülerin in der 9. Schulstufe einer Polytechnischen Schule am Wohnort des Elternhauses. Das Modell verneint die Heimbeihilfe (`auswaerts = nein`). Der wörtliche Satzbau kann auch Heimbeihilfe ergeben, wenn kein anderes Merkmal fehlt.
- **Befund:** Die Lesart, dass die Wohnortbedingung für alle Gruppen gilt, und die 9. Schulstufe für Sonderschulen sind nicht als Lesart markiert; die Befunde sagen „auswärts“ ohne Einschränkung.
- **Vorschlag:** Lesart kennzeichnen (Kopf, Befund) oder als Issue an die Judikatur (BVwG „SchBeihG 1983 §11“; im VwGH 0 Treffer laut Index) übergeben. Die Materialien zur Satzstellung sind nicht geprüft.

### F3.2 Sprungstelle: Aussagen über „je Beihilfe“ und „beide zusammen“ überziehen die Lean-Sätze

- **Stelle:** `SchBG/Hoehe.lean` Z. 145 bis 149 (Befund), `verdoppelt_grenzrate` (Z. 646 ff., Docstring unmittelbar davor), `site/befunde.md` (neuer Eintrag zur Schülerbeihilfe).
- **Befund:** „kostet ein Euro mehr Bemessungsgrundlage der Eltern vor der Rundung höchstens 12,5 Cent je Beihilfe“ und „beide zusammen um höchstens 25 Cent (`verdoppelt_grenzrate`)“.
- **Prüfung:** `verdoppelt_grenzrate` ist für einen festen Teil `t` bewiesen (Einzelbeihilfe). Die Summe über beide Beihilfen steht nicht im Lean-Satz, sie folgt aus dem Einzelsatz nur, wenn man zwei Instanzen addiert. Die 12,5 Cent gelten im Wortlaut nur, wenn eine Beihilfe allein zusteht; bei beiden Beihilfen (siehe F2.1) hängen sie an der Lesart. Außerdem gilt der Satz nur für den Fall „Elterneinkommen allein“ (`elternFall`), das steht im Befund nicht.
- **Vorschlag:** Summensatz als eigenen Satz beweisen oder den Docstring auf den Einzelfall begrenzen; die Annahmen („nur Elterneinkommen“, „Einzelbeihilfe“) in den Befund schreiben.

### F3.3 Antrag im Jänner: Stütze aus einem Semesterfall, nicht als Analogie gekennzeichnet; Datum uneinheitlich

- **Stelle:** `SchBG/Hoehe.lean` Z. 131 bis 133 und Z. 142 bis 143 (Befunde), `gebuehrendeZehntel` (Z. 748 bis 757), `site/befunde.md`.
- **Befund:** „Der Antragsmonat zählt also mit (Stütze für `gebuehrendeZehntel`)“ und „so auch BVwG W128 2235160-2“.
- **Quelle** (Entscheidungstext BVwG W128 2235160-2): Es geht um das **Sommersemester 2020** (Halbjahr, je Monat ein **Fünftel** nach § 18 Abs 2). Der Gerichtstext rechnet „Grundbetrag für 1 Semester 858 Euro, 4 Monate Kürzung … 686,40 Euro“ (Antrag Juni, Februar bis Mai entfallen). Das stützt die Zählweise des Antragsmonats für Semester. Das Modell überträgt sie auf das Unterrichtsjahr (zehn Monate, Zehntel). Das ist eine **Analogie** und muss als solche stehen (AGENTS Abschnitt 3, Punkt 2: Analogie kennzeichnen).
- **Datum:** Die Sachverhaltsangabe der Entscheidung nennt den Antrag „am 19.07.2020“ (Bescheid-Referat). Das Gericht selbst nennt in 3.2.3 „19.06.2020“. Das Modul schreibt „Antrag im Juni (so der Bescheid …)“, obwohl der Bescheid im Text ein Juli-Datum trägt. Die Zuschreibung an den Bescheid ist daher unsauber; zitiert werden sollte 3.2.3 des Gerichts.
- **Vorschlag:** „Analogie zum Semesterfall W128 (Sommersemester, 4 Monate Kürzung bei Juni-Antrag)“ schreiben und das Datum an die Gerichtsstelle 3.2.3 binden.

### F3.4 Antrag im Jänner: Fahrtkostenbeihilfe (§ 11a) fehlt im Rechenbeispiel

- **Stelle:** `Faelle/Schulbeihilfe.lean` Z. 32 („1 543,20 Euro statt 2 572 Euro“), `fall_jaenner` (Z. 72 bis 74), `site/befunde.md` („bekommt nur sechs Zehntel der Jahresbeihilfe“), `Hoehe.lean` Z. 142 bis 143.
- **Wortlaut** (§ 18 Abs 3, NOR40136209): „Die Beihilfen gemäß §§ 9, 11 und 11a gebühren …“. Die Fahrtkostenbeihilfe (§ 11a) ist also einbezogen. Das Lean-Modell rechnet nur Schul- und Heimbeihilfe (`gebuehrendCent` auf `betragEuro`); im Fall fehlen die 178 Euro Fahrtkosten, die auf 106,80 Euro sinken würden.
- **Vorschlag:** Fahrtkosten in `gebuehrendCent`-Beispiel aufnehmen oder den Befund auf „Schul- und Heimbeihilfe“ begrenzen.

### F3.5 § 1a Z 2: EWR- und EU-Staatsbürger als „Wertung“, nicht als Lesart gekennzeichnet

- **Stelle:** `SchBG/Anspruch.lean` Z. 147 (`ewrOderEu (ergibtSichAusUebereinkommen : Wertung)`), Docstring Z. 146, Kopf Z. 110 („§ 1a Z 2 … Eingabe als `Wertung`“).
- **Wortlaut** (§ 1a Z 2, Anspruch.lean Zitat): „2. Staatsbürger von Vertragsparteien des … EWR … und von Vertragsparteien des Vertrages zur Gründung der Europäischen Gemeinschaft **sowie Drittstaatsangehörige, soweit es sich aus diesen Übereinkommen ergibt**“. Die Bedingung steht unmittelbar bei den Drittstaatsangehörigen. Nach dem Satzbau ist nur ihre Berechtigung vom Übereinkommen abhängig; EWR- und EU-Staatsbürger sind genannt, ohne Vorbehalt. Die Lesart, dass der Vorbehalt auch für sie gilt, ist möglich (Bezug auf die ganze Z 2), aber sie ist nicht gekennzeichnet.
- **Auswirkung:** `anspruchsberechtigt (.ewrOderEu .offen) false = .offen` (Z. 174). Ein EU-Bürger ohne Elternteil-Merkmal erhält also „offen“, wo der Wortlaut „ja“ ergäbe.
- **Vorschlag:** Lesart kennzeichnen und die Fassung „soweit“ auf Drittstaatsangehörige beschränken, wenn die Judikatur oder die Materialien das stützen (nicht geprüft).

### F3.6 Entfernung der Trennung: `freibetrag` gilt für den Schüler, Z 1 nennt ihn nicht

- **Stelle:** `SchBG/Hoehe.lean` `freibetrag` (Z. 446 bis 453) und Docstring (Z. 443 bis 445: „Freibetrag (Cent) einer Person“).
- **Wortlaut** (§ 12 Abs 10 Z 1, NOR40247497): „1. bei den Eltern sowie dem Ehegatten oder eingetragenen Partner **des Schülers** …“. Z 2 nennt den Schüler („beim Schüler, seinen Eltern und seinem Ehegatten …“). Das Modell wendet Z 1 auf jede Person an, also auch auf den Schüler.
- **Gegenbeispiel:** Schüler mit 3 000 Euro nichtselbständigem Einkommen, nur dieser Bezug: Modell `freibetrag … 300000 false true` liefert 5 744 Euro (3 011 + 2 733, gedeckelt auf 3 000); der Text ergäbe für den Schüler nur Z 2 (2 733 Euro).
- **Wirkung:** Die Funktion hängt an keiner Entscheidung, `Fall` nimmt die Bemessungsgrundlage als Eingabe. Der Fehler wirkt also nur, wenn jemand `freibetrag` für den Schüler aufruft.
- **Vorschlag:** Docstring auf Eltern und Ehegatten begrenzen oder einen Parameter „Schüler oder Elternteil“ einführen; `freibetrag` in den Befund aufnehmen, wenn es verwendet wird.

### F3.7 Frage 6 (besondere Schulbeihilfe): Tatbestandsvoraussetzungen nicht genannt

- **Stelle:** `Fragen/Schuelerbeihilfe.lean`, Frage zu § 10 (Z. 50 bis 54).
- **Befund:** Die Antwort (1 800 Euro im Monat) setzt den Anspruch voraus. § 10 Abs 1 verlangt aber eine höhere Schule für Berufstätige (Gesetz: „Studierenden an höheren Schulen … für Berufstätige“) und einen mindestens einjährigen Selbsterhalt durch Berufstätigkeit. Beides ist in der Frage nicht geprüft oder erwähnt. Das Modell prüft es in `anspruch` (Besondere.lean), die Frage nicht.
- **Vorschlag:** Antwort mit „Annahme: höhere Schule für Berufstätige, einjähriger Selbsterhalt liegt vor“ ergänzen.

### F3.8 Weitere Lesarten und Annahmen, die im Text nicht als solche stehen

- `Anspruch.lean` Befund „Der Ehegatte muss selbst aufgeben“ und `einkuenfteZaehlen`: Die Ehegatten-Regel ist eine Anwendung des Rechtssatzes X01 (nicht seine Wortlautaussage). Das steht im Docstring richtig. Der Befund zitiert den Rechtssatz aber als „Rechtsprechungssatz“ für die **geltende** Fassung. Der Rechtssatz betrifft die Fassung 1994 (BGBl. 640/1994). Die Befunde sollten „(Anwendung auf die geltende Fassung)“ sagen. Der Anspruch-Kopf sagt dies, der Befund nicht.

---

## Klasse 4: kleinere Unschärfen

- **F4.1** `Fragen/Schuelerbeihilfe.lean`, Frage 2 (Z. 23 bis 27): „1 895 Euro im Jahr“ ist der Grundbetrag ohne Abzug nach § 12 Abs 9 und 10. Die Antwort „1 137 Euro“ setzt keinen Abzug voraus. Annahme ausdrücklich nennen.
- **F4.2** `Fragen/Schuelerbeihilfe.lean`, Frage 4 (Z. 37 bis 41): „wenn du für mindestens ein Jahr … aufgehört hast“ lässt „vor der ersten Zuerkennung“ aus (§ 3 Abs 6). Der Verweis auf VwGH 98/10/0380 gilt der Fassung 1994 (siehe F3.8). Außerdem wäre eine Abendschule für Berufstätige je nach Art eher § 10 (besondere Schulbeihilfe) als § 9. Kurz klären.
- **F4.3** `Hoehe.lean` Befund „Stehen beide zu, bekommt jede die Hälfte: zusammen 6 176 Euro“ (Z. 158 bis 160) ist eine Erhöhung-Lesart (W128) ohne Kennzeichnung (siehe F2.1). Das Zahlenbeispiel ist richtig (2 878 + 3 298 = 6 176).
- **F4.4** `Hoehe.lean` `voller_grundbetrag` (Docstring Z. 691 bis 692): „ein Euro darüber … kostet bei der Schulbeihilfe 5 Cent“. Der Lean-Satz zeigt nur `ergebnis = 1895`. Die 5 Cent (1 000 Hundertstel-Cent, halbiert) stehen nicht im Beweis; hinzufügen oder als Rechnung im Docstring kennzeichnen.
- **F4.5** `Hoehe.lean` `absetzbetrag_behindert` (Z. 439 bis 441): „Ein erheblich behindertes Kind **unter sechs**“. Die Altersgrenze „unter sechs“ steht nicht im Text (Z 1: „noch nicht schulpflichtige Person“). Als Annahme kennzeichnen.
- **F4.6** `Hoehe.lean` `heimbeihilfe_letzter_euro` (Z. 681 bis 686): Der Befund sagt „(allein oder neben der Schulbeihilfe)“, der Satz prüft nur `.beide`. Für `.heim` allein gilt dasselbe (`teilEuro` ist artunabhängig), aber der Satz zeigt es nicht. Zweiten Satz ergänzen oder Befund einschränken.
- **F4.7** `Hoehe.lean` `Fall` (Z. 506 bis 512): Der Docstring sagt „ohne Voreinstellung“, `behindert : Bool := false` ist aber eine stille Voreinstellung für eine Tatsache (Erhöhung nach Abs 3, Absetzbetrag Z 5). Entweder ohne Default oder den Docstring korrigieren.
- **F4.8** `Anspruch.lean`, `Antrag.beduerftig` (Z. 368): Der Docstring verweist auf `Ergebnis.beihilfe` aus `Hoehe.lean`, doch es gibt keine Verbindung. `Ergebnis.keineBeihilfe` (Lesart, siehe Hoehe Annahme 2) fließt nicht ein. Verbindung herstellen oder Docstring korrigieren.
- **F4.9** `Anspruch.lean` Spannung (Z. 125): „zur gleichlautenden Fassung BGBl. Nr. 640/1994“. Die Fassung 1994 unterscheidet sich vom geltenden Text (Ehegatte statt „Ehegatte oder eingetragener Partner“, Schulbeihilfe statt „Schul- oder Heimbeihilfe“). „Gleichlautend“ nur für die Aussage, die VwGH geprüft hat; das präzisieren.
- **F4.10** `Besondere.lean`: Befund „bei geraden Cent-Beträgen; abgerundet bei ungeraden“ (`ams_ueber_der_haelfte`). Die Monatsbeträge sind immer volle Euro, der Fall tritt nicht auf. Die Richtung (Abrunden des Halbierens zu Lasten des Schülers) ist nicht gewollt, aber theoretisch; im Kopf erwähnen.
- **F4.11** `Faelle/Schulbeihilfe.lean` Z. 5 („Fall 2.22“): Die Nummer ist die nächste freie in `module.md`. Nach AGENTS Abschnitt 4 vergibt der Hauptagent die Fallnummern. Prüfen, dass 2.22 vergeben und nicht selbst gewählt wurde.
- **F4.12** `stand.json`: Die Norm § 4 Abs 4 SchBG (NOR40247489) ist im Modell zitiert (Kopf von Hoehe.lean, Zitat zu § 12 Abs 4), aber nicht in `stand.json` gelistet. Die Norm § 3 StudFG (Z. 4 der Kategorien) ist andere Materie und in Hoehe.lean nur als Verweis genannt.

---

## Nicht prüfbar ohne RIS (Vermerk)

- **N1** VwGH 92/10/0434, Volltext: Die Behauptung „Die Entscheidung erging zur Fassung vor 1994 (andere Beträge)“ (`SchBG/Hoehe.lean` Z. 116) lässt sich mit den Rechtssätzen nicht prüfen (needs the RIS: Volltext 92/10/0434). Die Rechtssätze X02 bis X05 sind wörtlich belegt.
- **N2** Materialien (ErläutRV) und Judikatur zur Halbierung der Verminderungen bei beiden Beihilfen (F2.1): needs the RIS / parlament.gv.at. Nicht abgefragt.
- **N3** Judikatur zu § 11 Abs 1 (Wohnortbedingung, Heimbeihilfe ab 9. Schulstufe, Sonderschule): needs the RIS: `judikatur "SchBeihG 1983 §11" --gericht Bvwg` (der Index nennt nur die VwGH-Abfrage mit 0 Treffern).
- **N4** VwGH 96/10/0108 (§ 2 Abs 1 Z 3 alte Fassung): im Modell nicht benutzt, nur im Befund des Kopfs als Trefferhinweis. Kein Befund.

---

## Geprüft ohne Fund

- **Gesetzeswortlaut:** alle Zitate (§§ 1, 1a, 2, 3, 9, 10, 11, 11a, 12, 14, 18 SchBG) wörtlich gegen die RIS-Texte der Paragraphen und die Gesetzesübersicht; NOR-Nummern gegen die Gesetzesübersicht (`§ 1a` NOR40202727, `§ 2` NOR40153546, `§ 3` NOR40173383, `§ 9` NOR40247490, `§ 10` NOR40247491, `§ 11` NOR40247492, `§ 11a` NOR40247493, `§ 12` NOR40247497, `§ 14` NOR40153551, `§ 18` NOR40136209).
- **Beträge** 2025 und 2026 (Modell `betraege2025`, `betraege2026`) gegen Art. 1 der Verordnungen 2025 und 2026, jeder Posten einzeln. Ebenso `betraegeGesetz` gegen den Text. Die Staffel ist in allen drei Tabellen stimmig (`staffel_stimmig`).
- **Stichtag:** `betraegeFuerSchuljahr` (2025 gilt für 1. September 2025, 2026 für 1. September 2026). Die Verordnung 2026 steht im RIS mit „ab 2026-10-17“ und wirkt nach Art. 1 ab 1. September 2026. Der Befund ist richtig.
- **Staffel § 12 Abs 6:** Schwellen 10 506, 12 608, 15 410, 18 212 Euro; Sätze 0/10/15/20/25 %. Befund „1 190,90 Euro bei 18 212 Euro“ richtig.
- **Zahlenbeispiele** (exakt nachgerechnet): 28 604,40 und 28 604,41 Euro; 31 964,40 und 31 964,41 Euro; 30 000 Euro (4 137,90 Euro); 15 000 Euro getrennt (569 Euro je Elternteil, 1 326 Euro); 6 176 Euro; 2 878 Euro (Selbsterhalter); 1 895 und 1 894 Euro an der 50-Cent-Grenze; 1 726,25 Euro und 1 391 Euro (2025); 1 543,20 Euro (Jänner, ohne Fahrtkosten); 2 185 Euro (Besondere 2026/27); Besondere-Kürzung 1 200 Euro, AMS 900 und 1 500 Euro (je 1 800 Euro insgesamt).
- **Altersgrenze** (§ 2 Z 2): Halbmonate-Rechnung (lit a: 24 halbe Monate je Jahr über vier; lit b: Pflegemonate ergeben halbe Monate; Deckel 120 halbe Monate = fünf Jahre). Richtung „vor Vollendung“ korrekt.
- **Befund zur Schulstufe** (§ 9 Abs 1, § 11 Abs 1): 9. und 10. Schulstufe richtig dem Modell zugeordnet (für Schulbeihilfe ab 10, Heimbeihilfe ab 9; Polytechnische Schule nur Heimbeihilfe).
- **§ 1a Z 3 und Wertungsverknüpfung** (`oder`, `und`, Kleene-Logik) richtig; Z 3 als Auffangtatbestand zutreffend.
- **§ 3 Abs 6** (Ehegatten-Regel, Rechtssatz X01): Richtung „nicht aufgegeben ⇒ zählt“ korrekt; `wortlautlesart_und_vwgh_verschieden` zeigt den Unterschied richtig.
- **§ 10** (`gesamt_formel`, `ams_ueber_der_haelfte`, `nie_weniger_als_ams`, `ams_grenzen`): die Kürzungsformel entspricht § 10 Abs 5 (Beihilfe minus AMS-Leistung minus Hälfte der Beihilfe), mit Abschneiden bei 0. Die Reihenfolge der Abzüge ist als Lesart gekennzeichnet (Besondere Z. 52 und 102).
- **Entscheidungszitate** gegen die Texte: VwGH 98/10/0380 (X01, X02, Ausgangs- und Gerichtszitat), VwGH 92/10/0434 (X02, X03, X05), BVwG W277 2316443-1 („Entscheidendes Element …“; „zu halbieren, bevor er vom Grundbetrag in Abzug zu bringen ist“; Pflichtpraktika als Unterricht, § 9 Abs 5), BVwG W128 2235160-2 (Gesamtgrundbetrag 1.716 und 1.966 Euro; Monate Februar bis Mai), BVwG W227 2246370-1 (§ 73 Abs 1 lit c SchOrgG; Tageskolleg war keine Schule für Berufstätige). Alle Entscheidungs-Aussagen des Moduls sind im Text belegt; die Einordnung als „Rechtsprechungssatz“ oder „Anwendung“ ist nachvollziehbar.
- **Lean-Hygiene:** kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug`. Deutsches `-/` nur als Kommentarende.
- **Fragen:** alle Antworten rechnerisch richtig gegen das Modell; Frage 5 (Altersgrenze 39 Jahre) und Frage 6 (1 800 Euro) richtig.
- **Shared Files:** `AustrianLawLean.lean`, `site/build.py` (SchBG in THEMA_GESETZ, Gruppe 2; Schuelerbeihilfe in FRAGEN_GRUPPE), `site/module.md` (Tabellenzeilen mit den genannten Bezeichnern, alle als Deklaration vorhanden), `stand.json` (Einträge plausibel).

---

## Zusammenfassung

Befunde nach Klasse: **Klasse 1: 0. Klasse 2: 1. Klasse 3: 8 (F3.1 bis F3.8). Klasse 4: 12 (F4.1 bis F4.12).** Dazu vier Vermerke „needs the RIS“ (N1 bis N4).

Die drei wichtigsten:

1. **F2.1 (Klasse 2):** Die Halbierung der Verminderungen bei beiden Beihilfen stützt sich auf eine Lesart, die § 12 Abs 1 Satz 1 widerspricht. Der Wortlaut ergibt im Fall 2.22 934 statt 2 572 Euro, und die Heimbeihilfe endet bei 22 706,40 statt 31 964,40 Euro. Die Prosa kennzeichnet die Lesart, nennt aber weder den Widerspruch zum Wortlaut noch die Größenordnung.
2. **F3.1 (Klasse 3):** Die Wohnortbedingung (§ 11 Abs 1) gilt im Modell für alle Heimbeihilfen. Der Satzbau bindet sie nur an die zweite Gruppe; die Lesart ist nicht gekennzeichnet und kann Ansprüche verneinen, die der Wortlaut nicht ausschließt.
3. **F3.3 (Klasse 3):** Der Befund zum Jänner-Antrag stützt sich auf einen Semesterfall (Sommersemester, Fünftel) als „Stütze“, ohne Analogie zu kennzeichnen; die Datumszuschreibung an den Bescheid ist uneinheitlich. Zusätzlich fehlt im Rechenbeispiel die Fahrtkostenbeihilfe, die § 18 Abs 3 ebenfalls kürzt (F3.4).

Der Autorenreview (`reviews/2026-12-11-schbg-schuelerbeihilfe.md`) wurde nicht als Quelle benutzt; seine Fundliste ist in diesem Bericht nicht übernommen.

---

## Erledigung

Jeder Fund wurde zuerst gegen Code und Quelle geprüft. Für die Fragen ohne Quelle wurde zusätzlich eine blinde
Nachrechnung gemacht: Ein weiteres Modell bekam nur den Gesetzestext und die Fragen, nicht das Modell. Es kam beim
Antrag im Jänner, bei der Altersgrenze und bei der Aufteilung der Verminderung auf dieselben offenen Stellen.

| Fund | Erledigung |
|---|---|
| F2.1 | Geändert. Die Verteilung der Verminderungen bei beiden Beihilfen ist jetzt ausdrücklich offen: `LesartBeide` (`jeZurHaelfte`, `jeVoll`) steckt im Konstruktor `Art.beide`, ein Betrag für beide Beihilfen braucht eine genannte Lesart. `verdoppelt` rechnet beide (`verminderungsFaktor`). Annahme (1) in `SchBG/Hoehe.lean` nennt den Wortlaut, beide Lesarten, das Argument für `jeZurHaelfte` (`jeVoll_beide_weniger`: nach `jeVoll` bekäme, wem beide zustehen, bei 30 000 Euro nichts, mit der Heimbeihilfe allein 246 Euro) und die Suche (Judikatur, Erläuterungen 192 d.B. XVI. GP und 1593 d.B. XVIII. GP ohne Aussage). Der Fall zeigt beide Ergebnisse (`fall_hoehe` 2 572 Euro, `fall_hoehe_jeVoll` 934 Euro); `heimbeihilfe_letzter_euro` rechnet jetzt die Heimbeihilfe allein (von der Lesart unabhängig), die Grenze neben der Schulbeihilfe nach beiden Lesarten steht in `heimbeihilfe_grenze_jeVoll` (31 964,40 bzw. 22 706,40 Euro). Kein Eintrag unter `## Spannungen`: Es gibt keine Entscheidung und keine Materialien, die dem Wortlaut gegenüberstünden; es ist eine offene Auslegungsfrage. |
| F3.1 | Lesart gekennzeichnet (`SchBG/Anspruch.lean`, Annahme 3, Docstring von `schuleFuerHeimbeihilfe`): „ab der 9. Schulstufe“ für alle drei Schularten und die Wohnortbedingung für beide Satzteile, mit Begründung (Zweck der Heimbeihilfe; § 12 Abs 9 Z 4 „wenn die Voraussetzungen des § 11 Abs. 1 zutreffen“). Modell unverändert. Eine Abfrage der BVwG-Judikatur zu § 11 steht noch aus. |
| F3.2 | Geändert: neuer Satz `verdoppelt_grenzrate_beide` (beide zusammen höchstens 25 % nach `jeZurHaelfte`); `verdoppelt_grenzrate` nennt den Faktor der Lesart `jeVoll`; Befunde nennen „nur Elterneinkommen“ und die Lesart. |
| F3.3 | Geändert: das Gericht wird mit seiner eigenen Feststellung zitiert (Antrag am 19.06.2020, „der Anspruch für die Monate Februar bis Mai 2020 entfällt“), das abweichende Datum im wiedergegebenen Bescheid ist genannt; die Übertragung auf das Unterrichtsjahr heißt **Analogie**, gestützt zuerst auf den Wortlaut „die vor der Einbringung des Antrages liegenden Monate“. |
| F3.4 | Geändert: `fall_jaenner` rechnet auch die Fahrtkostenbeihilfe (106,80 statt 178 Euro), Befunde nennen §§ 9, 11 und 11a. |
| F3.5 | Lesart gekennzeichnet (Annahme 4 und Docstring von `Stellung`), mit dem Hinweis auf § 24a; Modell unverändert. |
| F3.6 | Geändert: `freibetrag` hat den Parameter für den Schüler; Z 1 gilt für ihn nicht (`freibetrag_schueler`). |
| F3.7 | Geändert: Frage nennt die Voraussetzungen des § 10 Abs 1 als Annahme und prüft sie mit `voraussetzungenAbs1` (vorher `anspruch`, umbenannt, weil § 1a dort nicht geprüft wird); die Antwort beginnt mit „Nein“. |
| F3.8 | Geändert: Befund nennt „zur Fassung 1994, für die geltende Fassung Anwendung“. |
| F4.1 | Keine Änderung: Die Frage nennt 1 895 Euro als Jahresbetrag der Schulbeihilfe (Ergebnis der Rechnung), die Antwort rechnet nur § 18 Abs 3. |
| F4.2 | Geändert: „vor der ersten Zuerkennung“ ergänzt. § 1b Abs 1 Z 1 schließt die Sonderformen der mittleren und höheren Schulen ein; ob die Schule der Frage darunter fällt, setzt die Frage voraus. Keine weitere Änderung. |
| F4.3 | Geändert: Befund nennt BVwG W128 2235160-2 für die hälftige Erhöhung; `halbe_erhoehung_gerundet` zeigt, dass ohne Verminderung beide Lesarten gleich rechnen. |
| F4.4 | Geändert: `voller_grundbetrag` zeigt die 5 Cent (das Doppelte sinkt um 1 000 Hundertstel-Cent). |
| F4.5 | Geändert: „noch nicht schulpflichtig (Kategorie Z 1)“ statt „unter sechs“. |
| F4.6 | Geändert, siehe F2.1. |
| F4.7 | Geändert: `Fall` hat keine Voreinstellungen mehr. |
| F4.8 | Geändert: `Antrag.beduerftig` ist eine `Wertung`; `beduerftigNachRechnung` leitet sie aus `Hoehe.ergebnis` ab (Lesart der Annahme 2), der Fall verwendet sie. |
| F4.9 | Geändert: die Spannung sagt, worin die Fassung 1994 gleich lautet und was seither dazukam. |
| F4.10 | Geändert: Docstring von `nachAms` nennt die Abrundung als Lesart und dass sie bei den Monatsbeträgen in vollen Euro nicht auftritt. |
| F4.11 | Geändert: Die Fallnummer ist entfernt (`CONTRIBUTING.md`: Fälle ohne selbst vergebene Fallnummer). |
| F4.12 | Keine Änderung: § 4 Abs 4 wird nicht zitiert, nur im Zitat des § 12 Abs 4 und der Verordnung genannt; ein Dokument des § 4 steht in keinem Modul. |
| N1 | Die Entscheidung erging am 18. 4. 1994, die Novelle BGBl. Nr. 640/1994 trat mit 1. 9. 1994 in Kraft (§ 26 Abs 2); die Aussage folgt aus den Daten. Volltext noch zu lesen. |
| N2 | Materialien gelesen (siehe F2.1), ohne Aussage; Judikatursuche beim BVwG noch offen. |
| N3 | Noch offen (siehe F3.1). |
| N4 | Keine Änderung. |

Dazu die Altersgrenze aus der blinden Nachrechnung (die fünf Jahre nur für lit. b?): Die Erläuterungen zu
2411 d.B. XXIV. GP, „Zu Z 3 (§ 2)“, sagen „Hinaufsetzen der Altersgrenze von 30 bzw. max. 35 auf 35 bzw. max. 40
Jahre.“; das stützt die Rechnung des Modells (fünf Jahre für lit. a und b zusammen) und steht jetzt in
`SchBG/Anspruch.lean` unter `## Materialien`.

Keine Rechtsauskunft. Siehe README.
