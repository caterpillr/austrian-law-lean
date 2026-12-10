# Review: KFG Pickerl, Takt und Übergang 2027 (`KFG/Begutachtung.lean`, `Fragen/Pickerl.lean`)

Gegenstand: `git diff b30c297 4ef50b7` (Commit „Pickerl: Takt und Fenster allgemein, Übergang 2027 nach
Kalendertagen“), dazu aus `5ec5faa` die Zeile in `site/befunde.md` und die Einträge in `stand.json`.
Methode: `.agents/skills/semantische-pruefung/SKILL.md` (Achse 1 und 2), `AGENTS.md` Abschnitt 3,
`PAKET.md` („Häufige Fehler“, „Nicht-Leerheit“, „Grenzen beidseitig“). Reviewer: zweiter Agent (Opus),
unabhängig vom Autor.

## Quellen, selbst gelesen

* RIS über das Fleet-Gate (Fenster offen, keine Cache-Dateien nötig), Abfrage am 10. 12. 2026:
  * KFG § 57a geltend (`NOR40279590`) und `--datum 2027-05-20` (`NOR40279608`): Abs 3 Z 1 bis 5 und dritter
    Satz in beiden Fassungen mit dem Modell verglichen.
  * KFG § 132 `--datum 2027-05-20` (`NOR40279611`): Abs 37 Z 1 bis 5 ganz gelesen, Kopfzitat wörtlich.
  * KFG § 135 (`NOR40279606`): Abs 51 Z 2 wörtlich.
  * KFG § 36 (`NOR12157774`): lit e wörtlich.
  * `judikatur "KFG 1967 §57a Abs3" --gericht Vwgh --text`: 12 Treffer (das Gate zeigte 10, die zwei
    übrigen, 2485/77 und 2962/76, in `paket/tmp-pickerl/jud_abs3.txt` gelesen). Rechtssatz
    Ra 2016/02/0045 (`ECLI:AT:VWGH:2016:RA2016020045.L01`) und 2659/77 (`ECLI:AT:VWGH:1979:1977002659.X02`):
    Zitate wörtlich, ECLI stimmen.
* Materialien 581 d.B. XXVIII. GP (`/tmp/w1210-2-pdf/b.txt`): Zitat zu § 57a Abs 3 steht auf S. 3 in der
  Begründung des Initiativantrags, die Zitate zu § 132 Abs 37 („Begutachtungsstichtag im Juni …“,
  „einmal, zweimal oder dreimal im Zweijahresabstand …“) auf S. 15 in der Begründung des
  Abänderungsantrags. Wörtlich und mit richtiger Seitenangabe.
* `tools/zitate.py` über das Gate: alle Normzitate gefunden; die 5 Meldungen betreffen nur Rechtssätze und
  Materialien (bekannte Grenze des Werkzeugs, siehe AGENTS.md-Notiz vom 4. 12.), oben von Hand geprüft.
* Für die Gegenbeispiele unten eine Testdatei gegen das gebaute Modul geprüft (`lake env lean -M 2048`,
  danach gelöscht).

Geprüft und ohne Befund: Takt alt 3-2-1 und neu 4-2-2-2-1 in `abstand`; Fenster (−3,0), (−1,4), (−4,0)
gegen den dritten Satz beider Fassungen; Richtung von `neu_nie_frueher` (alt ≤ neu, also „nie früher“),
`nie_mehr` (neu ≤ alt), `neu_vorher_mindestens_alt`; geschlossene Formeln `anzahlAltFormel` und
`anzahlNeuFormel` (J = 8, 9, 10, 15 nachgerechnet); `naechsteMitAustauschplakette` gegen § 132 Abs 37 Z 1
(„zwei Jahre nach der letzten Begutachtung, wobei spätestens im zehnten Jahr …“) und die Materialien S. 15;
`austausch_lohnt` (k = 0 bis 7 nachgerechnet: Lochung 3, 5, 6, 7, 8, 9, 10, 11 gegen 4, 5, 7, 8, 9, 10, 10, 11);
`uebergang_zaehlt_nicht_weiter` (Unterschied genau bei k = 4, 5); `fristgerechtAmTag` gegen § 132 Abs 37 Z 3
Satz 1 und 2 und § 135 Abs 51 Z 2; `materialien_juni` gegen das Beispiel der Materialien (zwei statt sechs
Monate: 1. 5. bis 30. 6. gegen 1. 5. bis 31. 10.); `lesarten_nur_juli` (auch für Z 1/Z 2 und Stichtag Juni
nachgerechnet: keine Abweichung); `jaenner_2027_genau` (Richtung: alt erlaubt d = 4, Modell nicht, also
„verliert“); Fragen 1 bis 6 (Daten, Jahre, Monate nachgerechnet, etwa Erstzulassung März 2020 → Jahr 7 =
März 2027, Lochung 2028, Austausch 2029; Stichtag September + 4 = Jänner 2028); ehrliche Ergebnistypen
(`fristgerecht2027` mit `offen`, `LesartZ3` als Parameter, `mangel` als Tatsache); Lesarten (Annahme 3, 4)
und Anwendung (Ra 2016/02/0045 auf die neue Fassung, Stichtag Jänner) gekennzeichnet; Nicht-Leerheit der
Entscheidungsfunktionen (`ja`/`nein`/`offen`, `true`/`false` jeweils erreicht); Zeile in `site/befunde.md`
deckt sich mit `jaenner_2027_genau` und `lesarten_nur_juli`; `stand.json`-Einträge (§ 36 `NOR12157774`,
Judikatur `KFG 1967 §57a Abs3`/`Vwgh`) passen zum Kopf.

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen in beide Richtungen mit Zahlen geprüft (siehe oben); Rundung kommt nicht vor.

## Klasse 2: Direkte sachliche Widersprüche

Keine Funde.

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 „Für alle anderen Kategorien ändert sich nichts“ gilt nur für den Takt, nicht für das Fenster

* **Ort:** `AustrianLawLean/KFG/Begutachtung.lean:127` (Befund-Punkt „Der Takt für jedes Jahr“), Satz
  `andere_kategorien_unveraendert` (Z. 364–373).
* **Prosa:** „Für alle anderen Kategorien ändert sich nichts (`andere_kategorien_unveraendert`).“
* **Lean:** Der Satz beweist nur `faelligImJahr .bis18Mai2027 k n = faelligImJahr .ab19Mai2027 k n`, also
  den Takt (der Docstring sagt richtig „ändert die Novelle den Takt nicht“).
* **Widerspruch im eigenen Modell:** Das Fenster ändert sich für jede Kategorie. Historische Fahrzeuge (Z 4)
  und landwirtschaftliche Anhänger (Z 5) verlieren die Nachfrist von vier Monaten genau wie Pkw, Z 1 und Z 2
  dürfen vier statt drei Monate vorher. Gegenbeispiel (geprüft):
  `fristgerecht .bis18Mai2027 .z4Historisch 4 = true`, aber `fristgerecht .ab19Mai2027 .z4Historisch 1 = false`;
  `fristgerecht .bis18Mai2027 .z1Kraftfahrzeug (-4) = false`, aber `fristgerecht .ab19Mai2027 .z1Kraftfahrzeug (-4) = true`.
  Der nächste Befund-Punkt („Die Nachfrist entfällt“) spricht nur von Pkw und von Z 1, sodass ein Leser für
  Oldtimer und Z-5-Anhänger aus dem Kopf „keine Änderung“ mitnimmt.
* **Vorschlag:** „Für alle anderen Kategorien ändert sich der Takt nicht (…); das Fenster ändert sich für
  alle: auch historische Fahrzeuge und Anhänger nach Z 5 verlieren die Nachfrist (`fenster_alt_z3_bis_z5`,
  `fenster_neu`).“

## Klasse 4: Kleinere Unschärfen

### 4.1 Drei Grenzen in `fristgerechtAmTag` ohne Satz auf der anderen Seite (PAKET.md „Grenzen beidseitig“)

`AustrianLawLean/KFG/Begutachtung.lean:719–728`. Jede der folgenden Bedingungen könnte man ändern oder
streichen, ohne dass ein Satz im Modul oder in den Fragen bricht:

* **`2 ≤ s.monat` (Z. 722, Beginn „Februar“):** Der Jänner ist abgesichert (`jaenner_2027`,
  `jaenner_2027_genau`), der Februar nicht; mit `3 ≤ s.monat` gingen alle Sätze weiter durch. Vorschlag
  (geprüft): `fristgerecht2027 .z3PkwMotorrad ⟨2027, 2⟩ ⟨2027, 6, 1⟩ = .ja` (alte Nachfrist, d = 4) neben
  `fristgerecht2027 .z3PkwMotorrad ⟨2027, 1⟩ ⟨2027, 6, 1⟩ = .nein`.
* **`s.jahr = 2027` (Z. 722, „für die Begutachtung im Jahr 2027“):** Kein Satz mit einem Stichtag in
  Februar bis Juli 2028; ohne die Jahresbedingung bekäme ein Pkw mit Stichtag Juni 2028 wieder die alte
  Nachfrist, und alle Sätze blieben grün (`stichtag_2026_unberuehrt` kann das nicht bemerken, weil das alte
  Fenster eines Stichtags 2026 vor dem 19. 5. 2027 endet). Vorschlag (geprüft):
  `fristgerecht2027 .z3PkwMotorrad ⟨2028, 6⟩ ⟨2028, 7, 1⟩ = .nein`.
* **`decide (0 < d)` (Z. 727, Annahme 5):** Die Annahme, dass die Verlängerung „bis inklusive November 2027“
  nur nach dem Stichtag wirkt, ist durch kein Beispiel belegt; ohne die Bedingung blieben alle Sätze grün.
  Sie entscheidet etwa beim Stichtag Oktober 2027 am 20. Mai 2027 (d = −5). Vorschlag (geprüft):
  `fristgerecht2027 .z3PkwMotorrad ⟨2027, 10⟩ ⟨2027, 5, 20⟩ = .nein` und
  `fristgerecht2027 .z3PkwMotorrad ⟨2027, 10⟩ ⟨2027, 6, 1⟩ = .ja`.

Dazu Nicht-Leerheit: `stichtag_2026_unberuehrt` (Z. 780) hat kein Beispiel mit einem Stichtag 2026, etwa
`fristgerecht2027 .z3PkwMotorrad ⟨2026, 12⟩ ⟨2027, 4, 30⟩ = .ja` und `… ⟨2027, 5, 1⟩ = .nein`.

### 4.2 Satzzählung in § 132 Abs 37 Z 1 verschoben

* **Ort:** `AustrianLawLean/KFG/Begutachtung.lean:594–595`, Docstring von `nachAustausch`.
* **Prosa:** „§ 132 Abs 37 Z 1 Satz 3 (und Satz 4, wenn trotzdem zum gelochten Termin begutachtet wurde)“.
* **RIS (`NOR40279611`):** Z 1 hat fünf Sätze: (1) „Die Begutachtungsfristen … gelten auch …“, (2) „Der
  Zulassungsbesitzer … (Austauschplakette).“, (3) „Dabei ist der Termin … festzusetzen: Für Fahrzeuge, die
  bislang noch keine erste Begutachtung absolviert haben …“, (4) „Wurden bereits eine oder mehrere
  Begutachtungen durchgeführt …“, (5) „Wird die Begutachtung trotzdem … durchgeführt …“. Das Modell setzt
  Satz 3 (`none`) und Satz 4 (`some j`) um; der Fall „trotzdem“ ist Satz 5. (`austauschplaketteMoeglich`
  zitiert „Satz 2“ richtig.)
* **Vorschlag:** „§ 132 Abs 37 Z 1 Satz 3 und 4 (und Satz 5, wenn trotzdem …)“.

### 4.3 „Gibt es keine Entscheidung“ statt „nicht gefunden“

* **Ort:** `AustrianLawLean/KFG/Begutachtung.lean:80–81` („Zum Takt (Abs 3 Z 3) und zum Übergang (§ 132 Abs 37)
  gibt es keine Entscheidung“) und `AustrianLawLean/Fragen/Pickerl.lean:23` („eine Entscheidung dazu gibt es
  nicht“).
* PAKET.md („Nicht gefunden“ ist nicht „gibt es nicht“). Für § 132 Abs 37 (in Kraft ab 19. 5. 2027) stimmt
  die Aussage schon wegen des Datums. Für den Takt der bisherigen Z 3 stützt sie sich auf die
  Rechtssatz-Abfrage zur Norm „§57a Abs3“ (12 Treffer) und die ersten 20 von 101 Treffern zu „§57a“; das
  belegt „nicht gefunden“, nicht „gibt es nicht“.
* **Vorschlag:** „… wurde keine Entscheidung gefunden (Abfragen siehe oben); zu § 132 Abs 37 kann es vor dem
  19. Mai 2027 keine geben.“ In der Frage entsprechend „eine Entscheidung dazu wurde nicht gefunden“.

### 4.4 Satz `ab_jahr_zehn_jaehrlich` sagt nicht, was Befund und Docstring ihm zuschreiben (schon vor dem Diff)

* **Ort:** `AustrianLawLean/KFG/Begutachtung.lean:121–122` und `242–249`.
* **Prosa:** Befund „Ab dem zehnten Jahr ist es in beiden Fassungen jährlich (`ab_jahr_zehn_jaehrlich`)“;
  Docstring: „… die fünfte Begutachtung nach neuer Fassung fällt ins Jahr 11.“
* **Lean:** `abstand … n = 1` für beide Fassungen bei `4 ≤ n`, also eine Aussage über die Zahl der
  Begutachtungen, nicht über Jahre; das Jahr 11 steht nicht im Satz.
* **Vorschlag:** Im Befund auf die neuen Sätze verweisen, die es jetzt genau zeigen
  (`begutachtungsjahr_alt_pkw`, `begutachtungsjahr_neu_pkw`; Jahr 11 folgt aus `faellig_neu_pkw` mit n = 5),
  und den Docstring auf den Inhalt des Satzes kürzen.

### 4.5 Kleinigkeiten in `Fragen/Pickerl.lean`

* Z. 7: „Annahmen 1 bis 4“; der Kopf des Moduls hat jetzt fünf Annahmen (Annahme 5 zur Verlängerung).
* Z. 32–34 (`frage_september_2027`): Die Antwort nennt „bis Ende Jänner 2028“ (alte Fassung) und „nur bis Ende
  September“ (neue ohne Übergang); der Satz zeigt davon nur `fristgerechtOhneUebergang … ⟨2027, 10, 1⟩ = false`.
  Ergänzen: `fristgerechtOhneUebergang .z3PkwMotorrad ⟨2027, 9⟩ ⟨2027, 9, 30⟩ = true` und
  `fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true` (oder den Satz in der Antwort weglassen).
* Z. 74–75 (`frage_fuenfzehn_jahre`): „Ab dem zehnten Jahr ist in beiden Fassungen jedes Jahr dran“; der
  Satz enthält nur die neue Fassung. Die alte steht in `begutachtungsjahr_alt_pkw` und ließe sich ebenso
  anhängen.

## Hinweise (keine Funde)

* VwGH 2962/76, 6. 6. 1977 (`ECLI:AT:VWGH:1977:1976002962.X01`, unter den 12 Treffern) sagt ausdrücklich, dass
  die damalige Nachfrist es erlaubt, das Fahrzeug „über den Begutachtungszeitraum hinaus … noch sechs Monate
  auf Straßen mit öffentlichem Verkehr zu verwenden“ (ältere Fassung). Er könnte neben Ra 2016/02/0045 als
  Quelle für `plaketteGueltig` dienen. Ebenso die Materialien S. 15: nach Ablauf der auf der alten Plakette
  ersichtlichen Frist liege „bei weiterer Verwendung des Fahrzeuges eine Übertretung des § 36 lit. e KFG vor“.
* Dass die Verlängerung „bis inklusive November 2027“ auch für Z 1 (Lkw) gilt, stützt das Modell richtig auf
  den Wortlaut („Fahrzeuge“). Die Materialien begründen die Übergangsregel mit dem „Wegfall der
  Überziehungsmöglichkeit“, die Z 1 nie hatte; ausdrücklich eingeschränkt wird sie dort nicht. Das ist keine
  belegte Spannung, eher ein Kandidat für eine Frage, falls später Rechtsprechung dazu erscheint.

## Zählung

Klasse 1: 0 · Klasse 2: 0 · Klasse 3: 1 · Klasse 4: 5 (4.1 bis 4.5)

Inoffiziell, keine Rechtsauskunft.

## Erledigung

| Fund | Was geändert wurde |
|---|---|
| 3.1 | Befund „Der Takt für jedes Jahr“ sagt jetzt „ändert sich der Takt nicht“ und nennt ausdrücklich, dass sich das Fenster für alle Kategorien ändert (Z 4 und Z 5 verlieren die Nachfrist, Z 1 und Z 2 vier statt drei Monate vorher), mit `fenster_alt_z1_z2`, `fenster_alt_z3_bis_z5`, `fenster_neu`. |
| 4.1 | Neuer Satz `grenzen_der_uebergangsregel` mit allen vorgeschlagenen Werten: Februar 2027 (1. 6. ja) gegen Jänner 2027 (1. 6. nein), Stichtag Juni 2028 (1. 7. nein), Verlängerung nur nach dem Stichtag (Oktober 2027: 20. 5. nein, 1. 6. ja), Stichtag Dezember 2026 (30. 4. ja, 1. 5. nein; Nicht-Leerheit zu `stichtag_2026_unberuehrt`). Befund-Punkt verweist darauf. |
| 4.2 | Docstring von `nachAustausch`: „§ 132 Abs 37 Z 1 Satz 3 und 4 (und Satz 5, …)“. |
| 4.3 | Kopf: „Zum Takt (Abs 3 Z 3) wurde keine Entscheidung gefunden …; zu § 132 Abs 37 kann es vor dem 19. Mai 2027 keine geben.“ Frage 1: „eine Entscheidung dazu wurde nicht gefunden“. |
| 4.4 | Befund verweist für „ab dem zehnten Jahr jährlich“ auf `begutachtungsjahr_alt_pkw` und `begutachtungsjahr_neu_pkw`; `ab_jahr_zehn_jaehrlich` heißt dort nur noch „nach vier oder mehr Begutachtungen Abstand ein Jahr“; der Docstring des Satzes ist auf seinen Inhalt gekürzt (ohne „Jahr 11“). |
| 4.5 | `Fragen/Pickerl.lean`: „Annahmen 1 bis 5“; `frage_september_2027` zeigt zusätzlich `fristgerechtOhneUebergang … ⟨2027, 9, 30⟩ = true` und `fristgerecht .bis18Mai2027 .z3PkwMotorrad 4 = true`, `… 5 = false` (Ende Jänner 2028 noch, Februar nicht); `frage_fuenfzehn_jahre` enthält jetzt auch die alte Fassung (∀ j ≥ 10, `begutachtungsjahr_alt_pkw`). |
| Hinweis 1 | Übernommen: VwGH 2962/76 (ECLI:AT:VWGH:1977:1976002962.X01, ältere Fassung) und Materialien S. 15 (§ 36 lit e bei weiterer Verwendung nach Ablauf der Frist) als weitere Quellen bei `plaketteGueltig` im Kopf, wörtlich gegen RIS-Text bzw. PDF geprüft. |
| Hinweis 2 | Keine Änderung: Die Verlängerung für Z 1 folgt dem Wortlaut; als offene Frage im PR-Text vermerkt. |

Nach den Änderungen: Module gebaut, Zitate geprüft, ganzer Gate erneut gelaufen (siehe PR-Text).
