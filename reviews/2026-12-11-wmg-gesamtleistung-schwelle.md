# Semantisches Review vom 11. Dezember 2026: WMG, Fünf-Euro-Schwelle, Mietbeihilfe und Gesamtleistung

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3.2: Wertungen, Kernlogik, ehrliche
Ergebnistypen, Wortlauttreue; Abschnitt 4.8: Spannungen). Gegenstand ist der Beitrag „WMG: Fünf-Euro-Schwelle, Mietbeihilfe und
Gesamtleistung“ mit vier Dateien:

* `AustrianLawLean/WMG/Gesamtleistung.lean` (neu, 352 Zeilen),
* `AustrianLawLean/Fragen/Sozialhilfe.lean` (drei neue Fragen: `frage_wien_unter_fuenf_euro`, `frage_wien_mietbeihilfe_weg`,
  `frage_wien_mietbeihilfe_offen`),
* `AustrianLawLean/WMG/Anrechnung.lean` und `AustrianLawLean/WMG/Mietbeihilfe.lean` (je ein Punkt unter `## Nicht modelliert`).

Mitgelesen: `WMG/Mindeststandards.lean`, `WMG/Anrechnung.lean`, `WMG/Mietbeihilfe.lean`, `Grundlagen/WertungSchnittstelle.lean`
(`Monoton`, `Exakt`, `Verfeinerbar.flach`) und der Befund-Eintrag zum Paket in `site/befunde.md` aus der Integration. Keine Datei
außer diesem Bericht ist geändert.

## Gesamturteil: übernehmen, nach kleinen Prosa-Korrekturen

* **Mathematik:** Alle Sätze sind richtig herum formuliert, keine Ungleichung ist verdreht, keine `Nat`-Falle schlägt durch.
  Jede Zahl in Docstrings, Befunden und Fragen ist von Hand nachgerechnet (siehe unten) und stimmt.
* **Recht:** Die Reihenfolge in `ergebnis` ist eine faire Übersetzung von § 4 Abs 2, § 9 Abs 1 bis 3 und § 10 Abs 1 WMG:
  Was feststeht (Einkommen erreicht den Mindeststandard; Summe unter fünf Euro; Leistung nach § 8 Abs 1 allein mindestens fünf Euro),
  wird vor der Wertung entschieden. Die echte Auslegungsfrage („errechneter Mindestbetrag … einschließlich Mietbeihilfe“: Summe
  oder Leistung nach § 8 Abs 1 allein) ist eine `Wertung` (`summeZaehlt`) ohne Voreinstellung, mit eigenem Ausgang `offen`,
  `Ergebnis.betrag` gibt dort `none`. Schnittstelle nach AP 209b vollständig: `Verfeinerbar.flach`, `ergebnis_monoton`,
  `ergebnis_exakt`.
* **Quellen:** Alle Zitate aus Gesetz und Entscheidungen stehen wörtlich im RIS-Text (Gesetz und beide LVwG-Zitate geprüft,
  Fundstellen unten). Die Rechtsprechungslage ist ehrlich beschrieben: kein Höchstgericht, zwei Entscheidungen des LVwG Wien,
  die Auslegungsfrage selbst ungeklärt.
* **Schwächen:** An zwei Stellen sagt die Prosa mehr, als die Quelle trägt (Klasse 3): Der Fall „Einkommen genau gleich
  Mindeststandard“ heißt im Befund „Lesart des LVwG Wien 2026“, obwohl das LVwG über ein Einkommen rund 1 030 Euro über dem
  Richtsatz entschied (der Kopf nennt es richtig eine Anwendung). Und die bestehende Aussage „Unter fünf Euro gibt es nichts“ in
  `WMG/Mindeststandards.lean` widerspricht nun dem neuen `offen`-Fenster, ohne dass dort ein Hinweis steht. Dazu kommen Hinweise
  zur Form der Spannung, zum Suchumfang und zu einer fehlenden zweiseitigen Grenze (Klasse 4).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 9.

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen**, `Gesamtleistung.lean` vollständig, alle Beweise und Docstrings.
* **Bau:** `lake build AustrianLawLean.WMG.Gesamtleistung AustrianLawLean.Fragen.Sozialhilfe --wfail` grün (über
  `tools/begrenzt.sh`). `verify/kernlogik.py`: 0 harte Verstöße, die einzige Warnung betrifft eine fremde Datei
  (`KMG/Prospektverfahren.lean`). Kein `sorry`, `axiom`, `native_decide`; kein `-/` in Kommentaren; keine `Bool`-Voreinstellung,
  keine `Wertung`-Voreinstellung, keine Projektion einer `Wertung` auf `Bool`. `ergebnis_exakt` nutzt `Classical.byContradiction`
  (nur Standardaxiome).
* **Gegenproben mit `#eval`** in einer Testdatei außerhalb des Repos:
  `ergebnis 122989 122490 10 .offen = .offen` (unterer Rand des Fensters), `ergebnis 122989 122988 499 .offen = .offen` und
  `ergebnis 122989 122988 498 .offen = .keineLeistung` (Summenschwelle 5,00 gegen 4,99 Euro), `ergebnis 122989 122989 36031 .ja =
  .keineLeistung`, `ergebnis 122989 122489 0 .nein = .leistung 500 0`, `ergebnis 100 0 1000 .offen = .offen` (Mindeststandard
  unter fünf Euro, Mietbeihilfe darüber). Alles wie vom Modell beschrieben.
* **RIS-Abfragen (Gesetz):** WMG § 4 (`LWI40012397`) und § 9 (`LWI40017912`), geltende Fassung am 11. 12. 2026; § 9 mit Stichtag
  1. 1. 2019, 1. 1. 2022 und 1. 1. 2024 (jeweils `LWI40012416`), 1. 6. 2024 und 1. 6. 2025 (`LWI40016851`, Abs 2 schon wie heute),
  1. 10. 2015 (`LWI40004561`, siehe 4.2); § 8 (`LWI40017903`) für „Leistung nach § 8 Abs. 1“ und den Grundbetrag von 25 vH.
* **RIS-Abfragen (Rechtsprechung):** Volltexte LVwG Wien VGW-141/086/2746/2026 (3. 4. 2026), VGW-141/002/11919/2015 (27. 1. 2016)
  und VGW-141/081/13582/2024 (19. 12. 2024, „idF. LGBl. Nr. 16/2024“); Trefferlisten VwGH zu „WMG §9“ (0), „MSG Wr 2010 §9“ (2
  Rechtssätze: Ra 2021/10/0039, Ra 2018/10/0059), „MSG Wr 2010 §4 Abs2“ (1: Ro 2017/10/0033), Suchwort „Mietbeihilfe“ (28, die
  ersten zehn zu Wr SHG 1973, Wohnbauförderung, VwGG); LVwG zu „WMG §9“ (82), „WMG §9 Abs2“ (8), Satz des § 9 Abs 2 als Suchworte
  (9), „Mindestbetrag von fünf Euro“ (122, zehn gezeigt). Eigene zusätzliche Abfrage: LVwG zu Norm „WMG §4 Abs2“ (4 Treffer,
  2018 und 2019): Alle geben § 4 Abs 2 nur wieder, keiner behandelt das Fenster unter fünf Euro mit Mietbeihilfe.

### Wörtlich geprüfte Zitate

| Stelle | Zitat (Anfang) | Ergebnis |
|---|---|---|
| Kopf, § 4 Abs 2 | „Ein Anspruch auf Mindestsicherung des Lebensunterhalts und Wohnbedarfs einschließlich Mietbeihilfe …“ | wörtlich (`LWI40012397`) |
| Kopf, § 9 Abs 1 und 2 | „(1) Ein über den Grundbetrag … (2) Anspruchsberechtigt sind Bedarfsgemeinschaften, die eine Leistung nach § 8 Abs. 1 erhalten.“ | wörtlich (`LWI40017912`) |
| Kopf, § 9 Abs 2 alt | „(2) Die Mietbeihilfe ist, bei durch unbedenkliche Urkunden nachgewiesenen …“ | wörtlich (`LWI40012416`) |
| Kopf und Spannung, LVwG 2026 | „Da das Einkommen den Richtsatz übersteigt, … Dementsprechend besteht auch kein Anspruch auf Mietbeihilfe (§ 9 Abs. 2 WMG).“ | wörtlich |
| Kopf und Spannung, LVwG 2016 | „eine Invaliditätspension samt Ausgleichszulage in Höhe des Ausgleichszulagenrichtsatzes (= Mindeststandard)“; „dass die für 1.10.2015 bis 30.11.2017 zuerkannte Mietbeihilfe monatlich (statt EUR 42,94) EUR 197,63 beträgt“ | wörtlich |
| Kopf, LVwG 2024 | „idF. LGBl. Nr. 16/2024“ | wörtlich |
| Frage `frage_wien_mietbeihilfe_weg` | § 9 Abs 2 | wörtlich |

Die drei ECLI im Kopf stimmen mit den Kopfdaten der Entscheidungen überein.

### Nachgerechnet

* Mindeststandard alleinstehend 2026 `vo2026 .alleinstehend = 122989`; 4,99 Euro darunter = 1 224,90 Euro (`122490`), fünf Euro
  darunter = 1 224,89 Euro (`122489`); Grundbetrag 25 % von 1 229,89 = 307,4725, gerundet 307,47 (`grundbetrag2026`).
* Mietbeihilfe bei Restmiete 700 Euro: min(700; 667,78) − 307,47 = 360,31 Euro; bei 600 Euro: 600 − 307,47 = 292,53 Euro.
* Sprung: 1 224,89 + 5,00 + 360,31 = 1 590,20 Euro gegen 1 229,89 Euro; Auszahlung 365,31 gegen 0. Schranke von
  `gesamt_mit_mietbeihilfe_sinkt_hoechstens` im Beispiel: 1 590,20 − 1 224,90 = 365,30 = 360,31 + 4,99 (scharf).
* Fenster: 1 229,89 − 1 226,00 = 3,89 Euro; 3,89 + 292,53 = 296,42 Euro (`some 29642`).
* `gesamt_sinkt_scharf`: `gesamt ms (ms - 500) = ms`, `gesamt ms (ms - 499) = ms - 499`, Verlust 4,99 Euro; Richtung und
  Formulierung „nie um mehr als 4,99 Euro“ (`gesamt ms e ≤ gesamt ms e' + 499`) passen.
* `gesamt_sinkt_gdw`: rechte Seite `e + 500 ≤ ms ∧ ms < e' + 500 ∧ e' < ms` ist genau „vorher Leistung, nachher keine, neues
  Einkommen noch unter dem Mindeststandard“; die Fälle `e' ≥ ms` (Gesamt = `e' ≥ ms`) sind zu Recht ausgeschlossen.

### Rechtliche Lesart von `ergebnis`

1. `ms ≤ e` → `keineLeistung`: Ist das Einkommen mindestens der Mindeststandard, ist die Leistung nach § 8 Abs 1 null, und § 9 Abs 2
   gibt Mietbeihilfe nur Bedarfsgemeinschaften, „die eine Leistung nach § 8 Abs. 1 erhalten“. Das trägt schon der Wortlaut; das
   LVwG Wien 2026 bestätigt es für ein Einkommen deutlich über dem Richtsatz (1 209,01 Euro Richtsatz gegen 991,02 + 1 248,65 Euro
   Einkommen). Für `e = ms` ist es Anwendung (Kopf sagt das richtig, siehe aber 3.1).
2. `e + 500 ≤ ms` → Leistung plus Mietbeihilfe: unstreitig nach jeder Lesart.
3. `ms - e + mb < 500` → nichts: nach jeder Lesart, denn auch die Summe erreicht die fünf Euro nicht.
4. Sonst `summeZaehlt`: Die Frage ist echt offen; das Modell erfindet keine Antwort. Annahme (2) (Mietbeihilfe unabhängig vom
   Einkommen, solange Leistung fließt) ist als Lesart gekennzeichnet und mit § 9 Abs 3 Z 3 vereinbar, der vom Ausgangswert den
   ganzen Grundbetrag abzieht, gleich wie viel davon das eigene Einkommen deckt (siehe aber 4.8).

Die Fälle 1 bis 3 stehen vor der Wertung („Feststehend schlägt offen“), Tatfrage (Rechnung aus `ms`, `e`, `mb`) und Rechtsfrage
(`summeZaehlt`) sind getrennt. `offen_gdw` beschreibt das Fenster genau; `ergebnis_exakt` zeigt, dass `ja` und `nein` dort
verschieden und entschieden ausgehen.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: Sachliche Widersprüche

Keine.

## Klasse 3: Überzogene Behauptungen, stille Annahmen

### 3.1 Einkommen gleich Mindeststandard als „Lesart des LVwG Wien 2026“ bezeichnet

* **Datei:** `AustrianLawLean/WMG/Gesamtleistung.lean` (Kopf, `## Befunde`, dritter Punkt; Docstring `ergebnis` Punkt 1;
  Docstring `ueber_mindeststandard_nichts`; Spannung, Titel und Feld „Modell“), dazu der Befund-Eintrag in `site/befunde.md`.
* **Befund:** Der Kopf (`## Rechtsprechung`) sagt richtig, dass das Modell der Entscheidung VGW-141/086/2746/2026 für ein
  Einkommen *über* dem Mindeststandard folgt und dass der Fall „genau erreicht“ eine **Anwendung** ist. Der Befund „Bei einem
  Einkommen fünf Euro unter dem Mindeststandard gibt es fünf Euro und die volle Mietbeihilfe, beim Einkommen in Höhe des
  Mindeststandards nichts (§ 9 Abs 2 in der Lesart des LVwG Wien 2026)“ und der Eintrag in `site/befunde.md` („bei 1 229,89 Euro
  nichts (Lesart des LVwG Wien vom 3. 4. 2026, kein Höchstgericht)“) schreiben das Ergebnis für den Grenzfall dagegen dem Gericht zu.
  Im entschiedenen Fall lag das Einkommen (zwei Gehälter von 991,02 und 1 248,65 Euro im Juli 2025) rund 1 030 Euro über dem
  Richtsatz von 1 209,01 Euro; über einen Grenzfall hat das LVwG nichts gesagt. Das Ergebnis selbst ist nicht falsch, es folgt
  schon aus dem Wortlaut des § 9 Abs 2; nur die Zuschreibung geht über die Quelle hinaus (AGENTS.md 3.2, Wortlauttreue).
  Ebenso steht im Titel der Spannung „bei Einkommen in Höhe des Mindeststandards“, obwohl nur die Entscheidung zur früheren
  Fassung diesen Sachverhalt hatte.
* **Vorschlag:** In Befund, `site/befunde.md` und den Docstrings: „nach dem Wortlaut des § 9 Abs 2 (das LVwG Wien hat das am
  3. 4. 2026 für ein Einkommen deutlich über dem Mindeststandard so entschieden; für ein Einkommen genau in Höhe des
  Mindeststandards ist es eine Anwendung)“. In `ergebnis` Punkt 1 statt „Lesart des LVwG Wien 2026“ etwa „Wortlaut des § 9 Abs 2,
  bestätigt vom LVwG Wien 2026 für ein Einkommen über dem Mindeststandard“. Die Frage `frage_wien_mietbeihilfe_weg` ist schon
  richtig formuliert („für ein Einkommen über dem Mindeststandard entschieden“).

### 3.2 „Unter fünf Euro gibt es nichts“ in `WMG/Mindeststandards.lean` ohne Vorbehalt der Mietbeihilfe

* **Datei:** `AustrianLawLean/WMG/Mindeststandards.lean` (außerhalb des Diffs): `## Befunde`, Punkt „Unter fünf Euro gibt es
  nichts (`unter_fuenf_euro_nichts`)“; Docstring zum Beispiel nach `monatsleistung` („bei 1 226 Euro Einkommen wären es nur
  3,89 Euro, also nichts“).
* **Befund:** Der neue Satz `fenster_beispiel` zeigt für genau dieses Einkommen (1 226 Euro, alleinstehend 2026) mit einer
  Mietbeihilfe von 292,53 Euro das Ergebnis `offen`, mit der Lesart `ja` 296,42 Euro. Der Beitrag hat deshalb in `Anrechnung.lean`
  und `Mietbeihilfe.lean` je einen Vorbehalt ergänzt, nicht aber in `Mindeststandards.lean`, wo die unbedingte Aussage steht. Der
  Lean-Satz `unter_fuenf_euro_nichts` selbst ist richtig (er spricht nur über `monatsleistung`), die Prosa „gibt es nichts“ sagt
  mehr.
* **Vorschlag:** Im Befund und im Beispiel-Docstring „(ohne Mietbeihilfe; mit Mietbeihilfe kann das Ergebnis offen sein,
  `WMG.Gesamtleistung.offen_gdw`)“ ergänzen, ebenso im Docstring von `Anrechnung.Ausgang.keineLeistung` („oder der Unterschied
  liegt unter fünf Euro“, gerechnet ohne Mietbeihilfe).

## Klasse 4: Form und Hinweise

### 4.1 Titel der Spannung ist keine Aussage

* **Datei:** `Gesamtleistung.lean`, `## Spannungen`.
* **Befund:** AGENTS.md 4.8 verlangt einen „Titel als Aussage“. „Mietbeihilfe bei Einkommen in Höhe des Mindeststandards: vor und
  nach LGBl. Nr. 16/2024“ nennt ein Thema. Die Felder (Art, Wortlaut, Rechtsprechung, Modell, durch Leerzeilen getrennt) sind sonst
  formgerecht; `WMG` steht in `THEMA_GESETZ`.
* **Vorschlag:** etwa „Seit der Novelle setzt die Mietbeihilfe eine Leistung nach § 8 Abs 1 voraus; vorher gab es sie auch ohne“
  (dazu 3.1 und 4.3).

### 4.2 Die Entscheidung von 2016 betrifft eine noch ältere Fassung; der direkte Beleg fehlt

* **Datei:** `Gesamtleistung.lean`, Kopf (`## Rechtsprechung`, zweiter Punkt) und Spannung, Feld „Wortlaut“.
* **Befund:** Die Spannung stellt der Entscheidung VGW-141/002/11919/2015 die frühere Fassung `LWI40012416` gegenüber. Mit dem
  Stichtag 1. 10. 2015 liefert das RIS aber `LWI40004561`; `LWI40012416` ist nur für 2019 bis Anfang 2024 abgefragt. In der Sache
  ändert das nichts: auch `LWI40004561` hat in Abs 2 nur die Berechnung, keinen Satz zur Anspruchsberechtigung. Außerdem ist der
  Satz „Mietbeihilfe ohne Leistung für den Lebensunterhalt war damals möglich“ aus dem Einkommen „in Höhe des
  Ausgleichszulagenrichtsatzes“ nur erschlossen; die Entscheidung gibt einen direkten Beleg: Mit dem angefochtenen Bescheid wurde
  „die zuletzt … zuerkannte Leistung mit 30.9.2015 eingestellt und II.) dem BF für den über den Grundbetrag zur Deckung des
  Wohnbedarfs hinausgehenden Bedarf eine Mietbeihilfe für den Zeitraum von 1.10.2015 bis 30.11.2017 … zuerkannt“. Streitig war
  dort nur die Teilung wegen der 24-Stunden-Pflegekraft, nicht die Mietbeihilfe ohne Leistung.
* **Vorschlag:** `LWI40004561` (Stichtag 1. 10. 2015) als Fassung der Entscheidung nennen, das Bescheid-Zitat ergänzen und
  vermerken, dass die Frage dort nicht streitig war.

### 4.3 Novelle „LGBl. Nr. 16/2024“ nur aus einer LVwG-Angabe

* **Datei:** `Gesamtleistung.lean`, Kopf, Spannung (Titel), `## Nicht modelliert` (dritter Punkt).
* **Befund:** Der Kopf sagt ehrlich, dass die Nummer aus der Angabe „idF. LGBl. Nr. 16/2024“ des LVwG stammt und das RIS den
  Wechsel nur zwischen 1. 1. 2024 (`LWI40012416`) und 1. 6. 2024 (`LWI40016851`) eingrenzt. Titel der Spannung und „Nicht
  modelliert“ verwenden die Nummer dann als feststehend.
* **Vorschlag:** Kundmachung im RIS (Landesgesetzblatt) nachlesen und mit Datum des Inkrafttretens zitieren, oder bis dahin
  „(Fassung nach Angabe des LVwG Wien)“ dazuschreiben.

### 4.4 Suchumfang beim LVwG fehlt im Kopf

* **Datei:** `Gesamtleistung.lean`, `## Rechtsprechung`; `## Befunde`, vierter Punkt („entscheidet keine gefundene Entscheidung“).
* **Befund:** Für den VwGH sind Abfragen und Trefferzahlen genannt, für das LVwG nicht. Gesucht wurde dort nach Norm „WMG §9“
  (82 Treffer, 50 gezeigt), „WMG §9 Abs2“ (8), dem Satz des § 9 Abs 2 als Suchworte (9) und „Mindestbetrag von fünf Euro“ (122,
  zehn gezeigt, meist ohne Bezug). Die Entscheidung von 2026 ist im RIS nur unter „MSG Wr 2010 §21“ verschlagwortet und wurde nur
  über die Suchworte gefunden, das ist für spätere Suchen wichtig. Die Abfrage dieses Reviews nach Norm „WMG §4 Abs2“ beim LVwG
  (4 Treffer, 2018 und 2019) ergab nichts zum Fenster.
* **Vorschlag:** Die LVwG-Abfragen mit Trefferzahlen in den Kopf übernehmen („nicht gefunden“ mit Umfang).

### 4.5 Summenschwelle nicht beidseitig gezeigt

* **Datei:** `Gesamtleistung.lean`, `ergebnis` Punkt 3, `fenster_beispiel`.
* **Befund:** Die Schwelle „Summe unter fünf Euro“ (`ms - e + mb < 500`) hat kein Beispiel am Übergang: `fenster_beispiel` zeigt eine
  Summe von 296,42 Euro und eine Mietbeihilfe von null, nicht 4,99 gegen 5,00 Euro. Ebenso fehlt der untere Rand des Fensters
  (`e = ms - 499`). PAKET.md Punkt 3 verlangt beide Seiten.
* **Vorschlag (mit `#eval` geprüft):**
  `example : ergebnis 122989 122988 498 .offen = .keineLeistung ∧ ergebnis 122989 122988 499 .offen = .offen ∧
  ergebnis 122989 122490 10 .offen = .offen := by decide`.

### 4.6 „Mietbeihilfe an der Obergrenze“

* **Datei:** `Gesamtleistung.lean`, `## Befunde`, dritter Punkt.
* **Befund:** An der Obergrenze liegt die Restmiete (700 über 667,78 Euro), nicht die Mietbeihilfe; diese ist Obergrenze minus
  Grundbetrag (360,31 Euro). Der Docstring von `sprung_alleinstehend_2026` sagt es richtig.
* **Vorschlag:** „mit einer Restmiete über der Obergrenze (Mietbeihilfe 360,31 Euro)“.

### 4.7 Vermerk in `Mietbeihilfe.lean` zu stark

* **Datei:** `AustrianLawLean/WMG/Mietbeihilfe.lean`, `## Nicht modelliert`, neuer Punkt.
* **Befund:** „aus Mindeststandard, Einkommen und Fünf-Euro-Schwelle berechnet es `WMG.Gesamtleistung.ergebnis`“: `ergebnis`
  berechnet nicht den Parameter `erhaeltLeistung`, sondern das Gesamtergebnis, und im Fenster unter fünf Euro bleibt es offen.
* **Vorschlag:** „… folgt in `WMG.Gesamtleistung.ergebnis` aus Mindeststandard, Einkommen und Fünf-Euro-Schwelle; im Fenster unter
  fünf Euro bleibt es offen (`WMG.Gesamtleistung.offen_gdw`).“

### 4.8 Annahme (2) nennt § 9 Abs 1 „eigene Mittel“ nicht

* **Datei:** `Gesamtleistung.lean`, `**Annahmen:**` (2).
* **Befund:** Die Lesart „die Mietbeihilfe hängt nicht vom Einkommen ab, solange eine Leistung nach § 8 Abs 1 fließt“ begründet
  sich mit § 9 Abs 3 und § 10 Abs 1. Der Anknüpfungspunkt im Wortlaut, an dem man sie bestreiten könnte, ist § 9 Abs 1 („wenn dieser
  nachweislich weder durch eigene Mittel noch durch Leistungen Dritter gedeckt werden kann“), den der Kopf zitiert, die Annahme
  aber nicht erwähnt.
* **Vorschlag:** „eigene Mittel“ im Sinn des § 9 Abs 1 ausdrücklich ansprechen: Einkommen unter dem Mindeststandard ist nach
  § 10 Abs 1 auf den Mindeststandard angerechnet und steht nach der Lesart des Modells für den Mehrbedarf nicht zur Verfügung;
  Vermögen unter dem Freibetrag ebenso (Lesart).

### 4.9 Kleinigkeiten in Kopf und Fragen

* `Gesamtleistung.lean`, Titel „(§§ 4, 9, 10 WMG)“: § 10 hat im Kopf keine Dokumentnummer. Vorschlag: „§ 10 (`LWI40017624`,
  zitiert in `WMG.Anrechnung`)“.
* `Fragen/Sozialhilfe.lean`, `frage_wien_mietbeihilfe_weg`: Die Frage leitet die 360,31 Euro aus der Restmiete von 700 Euro her, der
  Satz nimmt `36031` als gegeben. Vorschlag: die erste Konjunktion von `sprung_alleinstehend_2026`
  (`Mietbeihilfe.mietbeihilfe true 70000 1 1 … = 36031`) mit aufnehmen oder den Satz in der Antwort nennen. Alle drei Fragen
  beginnen mit „Nein“, „Ja, im Modell“ bzw. „Offen“ und nennen ihre Annahmen (alleinstehend, 2026, Höhe der Mietbeihilfe); die
  Voraussetzungen des § 4 Abs 1 und das Vermögen (Annahme 3) bleiben in den Fragen ungesagt, wie bei den bestehenden Fragen der Datei.

## Was richtig ist (Stichproben gegen häufige Fehler)

* Schwellen: „ab einem errechneten Mindestbetrag von fünf Euro“ ist `500 ≤ …` (nicht `<`); der letzte Betrag mit Leistung ist
  `ms - 500`, der erste ohne `ms - 499` (`leistung_gdw`, Beispiel nach `leistung_gdw`).
* „Erreicht“ ist `ms ≤ e` (Annahme 4), gleich wie in `monatsleistung` (`ms - e = 0`).
* Kein Quantorensprung: Wo ein Befund „immer“ oder „nach jeder Lesart“ sagt, ist der Satz über alle `w : Wertung` bzw. alle `ms`,
  `e`, `mb` bewiesen (`wie_bisher`, `sprung_mietbeihilfe`, `ueber_mindeststandard_nichts`, `ohne_mietbeihilfe_wie_monatsleistung`);
  Zahlenbeispiele sind als Beispiele ausgewiesen.
* `gesamt_mit_mietbeihilfe_sinkt_hoechstens` setzt `w ≠ .offen` voraus und sagt das im Docstring („mit entschiedener Wertung“).
* Ehrlicher Ergebnistyp: Kein offener Fall wird als `keineLeistung` oder als Leistung ausgegeben; `Ergebnis.betrag` liefert dort
  `none`.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Behoben (Text): Befund, Docstrings von `ergebnis` (Punkt 1) und `ueber_mindeststandard_nichts`, Spannung und `site/befunde.md` sagen jetzt „nach dem Wortlaut des § 9 Abs 2; das LVwG Wien hat das für ein Einkommen über dem Mindeststandard entschieden, bei Gleichheit eine Anwendung“. Die Frage war schon so formuliert und nennt jetzt ausdrücklich den Wortlaut. |
| 3.2 | Behoben (Text): `WMG/Mindeststandards.lean`, Befund „Unter fünf Euro gibt es nichts“ und Beispiel-Docstring mit dem Vorbehalt „ohne Mietbeihilfe“ und Verweis auf `WMG.Gesamtleistung.offen_gdw` bzw. `fenster_beispiel`; ebenso der Docstring von `Anrechnung.Ausgang.keineLeistung`. Kein Satz und keine Definition geändert. |
| 4.1 | Behoben: Titel der Spannung als Aussage („Seit der Novelle setzt die Mietbeihilfe eine Leistung nach § 8 Abs 1 voraus; vorher wurde sie auch ohne sie zuerkannt“). |
| 4.2 | Behoben: Fassung `LWI40004561` (RIS-Abfrage mit Stichtag 1. 10. 2015 wiederholt, kein Satz zur Anspruchsberechtigung) im Kopf, in der Spannung und als `historisch` in `stand.json`; das Bescheid-Zitat („eingestellt“ und Mietbeihilfe „zuerkannt“) ist ergänzt, ebenso, dass die Frage dort nicht streitig war. |
| 4.3 | Behoben (Text): Die Nummer LGBl. Nr. 16/2024 steht nur noch als Angabe des LVwG Wien; Kopf, Titel der Spannung und „Nicht modelliert“ sagen „die Novelle“ bzw. „nach Angabe des LVwG Wien“; das Landesgesetzblatt ist ausdrücklich als nicht gelesen vermerkt. |
| 4.4 | Behoben: Die LVwG-Abfragen mit Trefferzahlen und dem Hinweis auf die Verschlagwortung unter „MSG Wr 2010 §21“ stehen im Kopf. |
| 4.5 | Behoben: neues `example` an beiden Rändern (Summe 4,99 gegen 5,00 Euro; unterer Rand des Fensters 4,99 Euro gegen 5,00 Euro für den Lebensunterhalt), der Vorschlag um den Wert 5,00 Euro ergänzt. |
| 4.6 | Behoben: „mit einer Restmiete über der Obergrenze (Mietbeihilfe 360,31 Euro)“. |
| 4.7 | Behoben: Vermerk in `WMG/Mietbeihilfe.lean` sagt jetzt, dass das Zusammenspiel in `WMG.Gesamtleistung.ergebnis` steht und im Fenster offen bleibt. |
| 4.8 | Behoben: Annahme (2) nennt § 9 Abs 1 („durch eigene Mittel“) und ist als Lesart ausgewiesen. |
| 4.9 | Behoben: § 10 mit `LWI40017624` im Kopf (Verweis auf `WMG.Anrechnung`); `frage_wien_mietbeihilfe_weg` leitet die 360,31 Euro im Satz aus `Mietbeihilfe.mietbeihilfe` her und nennt die Rechnung in der Antwort. |
