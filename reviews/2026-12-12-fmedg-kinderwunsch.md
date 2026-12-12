# Semantisches Review vom 12. Dezember 2026: FMedG und IVF-Fonds-Gesetz (Zulässigkeit, Verfahren, Spende, Kostentragung), Fall 1.17, Fragen „Kinderwunsch“

Unabhängige Prüfung nach `AGENTS.md` (Abschnitt 3, besonders 3.2 Wertungen und Kernlogik, 4.6 Issues, 4.8 Spannungen), `PAKET.md` („Häufige Fehler“) und
`.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: die Änderungen dieses Beitrags gegenüber dem Hauptzweig (Dreipunkt-Vergleich):
`FMedG/Zulaessigkeit.lean` (536 Zeilen), `FMedG/Verfahren.lean` (246), `FMedG/Spende.lean` (341), `IVFFondsG/Anspruch.lean` (458), `Faelle/Kinderwunsch.lean` (111),
`Fragen/Kinderwunsch.lean` (75) sowie die Integration in `stand.json`, `AustrianLawLean.lean`, `site/module.md`, `site/befunde.md`, `site/build.py`. Nichts in
`.github/`, `tools/`, `verify/`; keine neuen Abhängigkeiten, keine Netzzugriffe.

**Keine Datei außer diesem Bericht geändert.** Keine git- oder gh-Schreibaktion.

## Gesamturteil: mergen erst nach Korrektur

Zitate, Dokumentnummern, Zahlen und die meisten Grenzen stimmen; die Kernlogik-Regeln (keine `Bool`-Voreinstellungen, Wertungen mit `.offen`, Offen-Ausgänge mit
`Verfeinerbar`, `Monoton`, `Exakt`) sind eingehalten. Ein Fund der Klasse 1 (die Zwei-Jahres-Frist des § 8 Abs 5 wird nach der **jüngeren** statt der älteren
Zustimmung gerechnet) und fünf Funde der Klasse 2 (vor allem: die Ehe zweier Frauen läuft über die Wertung der Z 1, der Befund „nie unzulässig“ stimmt nicht;
die Wortlauttreue bei „Ehegatten oder Lebensgefährten“ ist uneinheitlich; ein VfGH-Rechtssatz zu Eizellen wird auf alle Keimzellen ausgedehnt) sollten vor dem
Merge behoben werden. Dazu vier Lücken der Klasse 3 (sechs überlebende Mutanten, eine stille Projektion eines dreiwertigen Ergebnisses auf `Bool`) und
Prosa-Punkte.

| Klasse | Zahl | Stand |
|---|---|---|
| 1 (falsche Rechtsaussage, Satz/Modell rechnet Falsches) | 1 | erledigt |
| 2 (Lesart nicht gekennzeichnet, Überdehnung, Widerspruch Prosa/Code) | 5 | erledigt (2.5: Entscheidungstext offen) |
| 3 (fehlende Grenze, Nicht-Leerheit, überlebende Mutanten, verdeckte Projektion) | 4 | erledigt |
| 4 (Prosa, „ausgewiesen“ fehlt, Hinweise) | 8 | erledigt |

## Werkzeuge und Quellen

* **RIS, Gesetze:** die am 12. 12. 2026 abgerufenen Rohtexte (FMedG geltend, § 2b in der Fassung ab 1. 4. 2027, IVF-Fonds-Gesetz geltend, § 4 IVF-Fonds-Gesetz
  in den Fassungen vom 18. 11. 2003 und 29. 1. 2013, § 144 ABGB). Jedes Zitat in „…“ der vier Module habe ich maschinell (Leerzeichen normalisiert, Auslassungen
  „[…]“ getrennt) gegen diese Texte gelegt: **kein Zitat fehlt**. Zusätzlich eine eigene Abfrage über das Gate: `ris.py "IVF-Fonds-Gesetz" § 4 --datum 2009-06-01`
  (`NOR40051549`), für Fund 2.5.
* **RIS, Judikatur (nur Rechtssätze, Entscheidungstexte waren nicht verfügbar):** OGH RS0106728, RS0106727, RS0126638, RS0102743; VfGH G16/2013, G14/10, G52/2024,
  G230/2021, G8/2016; VwGH Ro 2025/13/0034. Jedes Zitat aus RS0106728, RS0102743 (Text und Normenzeile), G16/2013 (Rechtssatz und Leitsatz), G52/2024 (drei
  Stellen und die Zweckangabe zu Abs 2) und Ro 2025/13/0034 steht wörtlich im Rechtssatz. Nur Rechtssätze geprüft; was in den Entscheidungstexten steht (etwa
  9Ob56/12v, Ro 2025/13/0034 Sachverhalt), ist offen.
* **Lean:** kein `lake build` (laufender Gate-Lauf); zwei Testdateien mit `#eval` und Mutanten gegen die gebauten `.olean` (`tools/begrenzt.sh lake env lean -M 2048`).
  Die Mutanten unten mit „überlebt“ habe ich dort tatsächlich gegen die unveränderten Beispielsätze kompiliert.

## Geprüft ohne Befund

* **Grenzen, beidseitig und richtig gerichtet:** § 2a Abs 1 Z 1 „drei oder mehr“ und Z 2 „zumindest drei“ (`3 ≤ n`, 3 gegen 2); § 3 Abs 3 „das 45. Lebensjahr noch
  nicht vollendet“ (Vortag des 45. Geburtstags ja, Geburtstag nein; Lesart gekennzeichnet); § 7 Abs 1 „spätestens 14 Tage vor“ (`+ 14 ≤`, 14 gegen 13); § 8 Abs 5 „nicht
  älter als zwei Jahre“ (Jahrestag ja, Folgetag nein, Schalttag 29. 2. 2024 → 28. 2. 2026 nach § 902 Abs 2 ABGB); § 2b Abs 2 „vom vollendeten 18. bis zum vollendeten
  30. Lebensjahr“ (vier Tage geprüft); § 14 Abs 2 „höchstens drei“ (3 gegen 4); § 16 Abs 1 „wenn und soweit … hinausgeht“ (`<`, gleich: kein Entgelt; Anteil = Überschuss);
  § 17 Abs 1 „höchstens zehn Jahre“; § 20 Abs 2 „nach Vollendung des 14. Lebensjahres“; § 22 Abs 2 (50 000 Euro/14 Tage, 10 000 Euro/eine Woche = 7 Tage);
  IVF-Fonds-Gesetz § 1a Abs 2 „frühestens ab der 5. Woche“ (Tag 28, Lesart gekennzeichnet), § 2 Abs 2 „70%“ (Abrundung, Lesart gekennzeichnet), § 4 Abs 2 (vier, dann
  vier weitere; Lesart gekennzeichnet), § 4 Abs 4 Z 1 (40 und 50, Beginn nach § 1a Abs 3), § 5b „binnen drei Monaten“ (Klemmregel 30. 11. → 28. 2.).
* **Rechnungen:** 3 400 € × 70 % = 2 380 €; 3 000 € → 2 100/900 €; Lena (geboren 12. 4. 1987) ist am 15. 5. 2027 vierzig; Spenderin 1. 7. 2000; 35 und 31 Jahre in den
  Fragen; `anteil_genau` (durch 10 Cent teilbar ⇒ exakt 70 %). Alles richtig.
* **VfGH G52/2024:** „Inkrafttreten der Aufhebung mit Ablauf des 31.03.2027“ ↔ `abs1Gilt d := d ≤ 31. 3. 2027`; `Vorsorge.keineSchrankeIn2b` ist ein ehrlicher Ausgang
  (nicht „erlaubt“). Gut.
* **Kernlogik 3.2:** keine `Bool := true/false` in Strukturen, alle Wertungsfelder `:= .offen`, `belastungAusgeschlossenFestgestellt` richtig benannt; `pruefen`, `pid`,
  `vorsorge` haben `Verfeinerbar`, `Monoton`, `Exakt` (read-once, jede Wertung einmal).
* **Fragen:** alle beginnen mit Ja/Nein, nennen die Norm und (bei der Altersfrage) die Geburtstagskonvention. **Fall 1.17:** Sachverhalt und Sätze passen zusammen.
* **Integration:** Dreipunkt-Vergleich sauber (sechs Importe, ein Befund, fünf Tabellenzeilen, `THEMA_GESETZ` und `FRAGEN_GRUPPE`). `stand.json`: alle Dokumentnummern
  der Module in `normen`, § 2b mit `bekannt`, § 4 IVF-Fonds-Gesetz mit `historisch`, vier `judikatur`-Einträge.

## Funde

### Klasse 1

**1.1 `FMedG/Verfahren.lean`, `Ablauf.zustimmung` (Zeile 125–126) mit `zustimmungAktuell`, `maengel`: Die Zwei-Jahres-Frist wird nach der jüngeren Zustimmung
gerechnet; § 8 Abs 5 verlangt sie für beide.**
Docstring des Feldes: „Tag der Zustimmung (der jüngeren der beiden Erklärungen, wenn sie nicht am selben Tag abgegeben wurden)“. § 8 Abs 5 FMedG: „Die Zustimmung
**beider** Ehegatten, eingetragenen Partner oder Lebensgefährten darf zum Zeitpunkt des Einbringens … nicht älter als zwei Jahre sein.“ Maßgeblich ist also die
**ältere** Erklärung. Gegenbeispiel (im Test nachgerechnet): Partnerin A stimmt am 1. 3. 2025 zu, Partner B am 1. 3. 2026, Einbringen am 1. 6. 2027. A's Zustimmung ist
älter als zwei Jahre, das Gesetz verlangt eine neue. Wer nach dem Docstring den 1. 3. 2026 einträgt, bekommt `maengel … = []` (kein Mangel).
*Vorschlag:* „der älteren der beiden Erklärungen“; besser zwei Felder (`zustimmungA`, `zustimmungB`) und `zustimmungAktuell` für beide, mit einem Beispiel, in dem nur
die ältere zu alt ist.

### Klasse 2

**2.1 `FMedG/Zulaessigkeit.lean`, Befund „Wortlaut und Ehe zweier Frauen“ (Zeile 78–84), `z3_nennt_ehe_nicht` (Zeile 251–258), `Faelle/Kinderwunsch.lean`
(`mira_anna_verheiratet`, „Was der Fall zeigt“), `site/befunde.md`: „nie ‚unzulässig‘“ stimmt nicht, und der Weg über die Wertung der Z 1 ist sachlich fragwürdig.**
Der Befund sagt, für zwei verheiratete Frauen gebe das Modell „`offen` (über die Wertung der Z 1) … aus, nie ‚unzulässig‘“. Das gilt nur, solange Z 1 und Z 2 offen
sind. Setzt man beide auf `nein`, liefert `pruefen { beziehung := .ehe, paarung := .zweiFrauen, beziehungAufrecht := true, zweckZulaessigePid := false,
andereBehandlungenErfolglos := .nein, infektionsgefahr := .nein }` den Wert `.keineIndikation`, also unzulässig (im Test nachgerechnet). Inhaltlich hängt das
Ergebnis damit an einer Wertung, die für zwei Frauen nicht passt: Z 1 und Z 2 sprechen von Behandlungen „durch Geschlechtsverkehr“ und von „den Ehegatten oder
Lebensgefährten“. Der VfGH hat zur gleichlautenden Fassung 2009 gesagt (G14/10 ua, 2. 10. 2012, `ECLI:AT:VFGH:2012:G14.2010`, Rechtssatz): „Jede medizinisch
unterstützte Fortpflanzung gemäß §2 Abs2 FMedG unterliegt einer allgemeinen Zulässigkeitsvoraussetzung, die nach Wortlaut und Zweck der Norm offenkundig nur von
Partnern in heterosexuellen Lebensgemeinschaften erfüllt werden kann“. Der Rechtssatz steht in derselben Trefferliste, die der Kopf als Abfrage nennt („12 Rechtssätze,
davon G16/2013, G230/2021, G52/2024 gelesen“); G14/10 ist nicht ausgewertet.
*Vorschlag:* Die offene Frage („gilt Z 3 für die Ehe zweier Frauen entsprechend?“) als eigene Wertung führen (etwa `z3EntsprechendEhe : Wertung := .offen`, nur für
`paarung = .zweiFrauen ∧ beziehung = .ehe` gelesen) oder als eigenen Ausgang wie `Fremdsamen.nichtGenannt`; Befund, Fall und `site/befunde.md` auf das bewiesene
Maß bringen („mit offenen Wertungen `offen`“); G14/10 im Kopf zitieren; Issue nach 4.6 (Frage, Beispiel, Annahme, Datei/Deklaration, Suche, gesuchte Fundstelle).

**2.2 `FMedG/Zulaessigkeit.lean`, `indikation` (Zeile 187–189), `ort` (Zeile 518–522) gegen `fremdsamen` (Zeile 457–464); `IVFFondsG/Anspruch.lean`,
`partnerJungGenug` (Zeile 317–318): Wortlauttreue bei „Ehegatten oder Lebensgefährten“ uneinheitlich, Analogie nicht gekennzeichnet.**
Das Modul nimmt den Wortlaut für Frau und Mann in eingetragener Partnerschaft bei § 3 Abs 2 streng („des Ehegatten oder Lebensgefährten“ → `nichtGenannt`). Dieselbe
Wendung steht aber auch in § 2 Abs 2 Z 1 und Z 2 („den Ehegatten oder Lebensgefährten zumutbaren Behandlungen“, „den Ehegatten oder Lebensgefährten … nicht zumutbar“)
und in § 4 Abs 2 („sofern dabei der Samen des Ehegatten oder Lebensgefährten verwendet wird“). Dort wendet das Modell die Bestimmung ohne Hinweis auch auf
eingetragene Partner an: `pruefen { beziehung := .eingetragenePartnerschaft, paarung := .frauUndMann, …, andereBehandlungenErfolglos := .ja } = .zulaessig`, und
`ort .samenEinbringen true false = .auchOrdination` kennt die Beziehung gar nicht. § 3 Abs 1 nennt die eingetragenen Partner ausdrücklich, Abs 2 und § 4 Abs 2 nicht;
die Lücke ist also im Gesetz sichtbar. Ebenso § 4 Abs 4 Z 1 IVF-Fonds-Gesetz: „der Mann bzw. die eingetragene Partnerin oder Lebensgefährtin“ (die Ehefrau der Frau fehlt);
`partnerJungGenug` wendet die 50 Jahre ohne Kennzeichnung auf sie an (für Z 2 ist die Analogie unter „Nicht modelliert“ gekennzeichnet, für Z 1 nicht).
*Vorschlag:* Einheitlich entscheiden: entweder überall streng (eigener Ausgang „nicht genannt“) oder überall entsprechend anwenden und das als **Analogie** in Docstring
und Befund kennzeichnen. Mindestens: der Befund „Wortlaut und Ehe zweier Frauen“ nennt auch § 2 Abs 2 Z 1, Z 2 und § 4 Abs 2; `ort` bekommt die Beziehung oder einen
Docstring-Hinweis; „Nicht modelliert“ im IVF-Modul nennt Abs 4 Z 1 neben Z 2.

**2.3 `FMedG/Spende.lean`, `vorsorge_vor_april_2027` (Zeile 152–156), `VorsorgeLage`, Kopf „Rechtsprechung“ und „Spannungen“: Rechtssatz zu Eizellen auf alle
Keimzellen ausgedehnt.**
Der als **Rechtsprechungssatz** bezeichnete Satz gilt für jede Entnahme ohne Indikation, `VorsorgeLage` unterscheidet Samen, Eizellen und Gewebe nicht. Der zitierte
Rechtssatz sagt nur: „Die Entnahme und Lagerung von **Eizellen** (ausnahmslos) ist nach geltender Rechtslage unzulässig, wenn dafür keine medizinische Indikation iSd §2b
Abs1 zweiter Halbsatz FMedG vorliegt.“ Der VfGH unterscheidet ausdrücklich: „Die Formulierung der Bestimmung des §2b Abs1 FMedG lässt es im vorliegenden Kontext nicht
zu, bei der Abgrenzung des Aufhebungsumfanges zwischen der Entnahme und Aufbewahrung von Eizellen und Eierstockgewebe einerseits und der Entnahme und Aufbewahrung
von Samen und Hodengewebe andererseits zu differenzieren.“ Für Samen und Gewebe ist der Umkehrschluss aus dem Wortlaut („dürfen auch … wenn“) eine **Lesart**, kein
Inhalt des Rechtssatzes (AGENTS 3.2, Wortlauttreue bei Rechtssätzen).
*Vorschlag:* Feld `keimzelle` in `VorsorgeLage`; der Rechtsprechungssatz nur für Eizellen (und Eierstockgewebe als **Anwendung**); für Samen und Hodengewebe den
Umkehrschluss als Lesart kennzeichnen.

**2.4 `FMedG/Verfahren.lean`, `beratungRechtzeitig` mit `Ablauf.einbringen` („zugleich Tag des Eingriffs für § 7 Abs 1“, Zeile 131): Bezugspunkt der 14 Tage ist eine
nicht gekennzeichnete Lesart, die zu „kein Mangel“ führen kann.**
§ 7 Abs 1: „spätestens 14 Tage vor einer medizinisch unterstützten Fortpflanzung“. Nach § 1 Abs 1 und 2 ist das die Anwendung der Methode; bei der
In-vitro-Fertilisation (§ 1 Abs 2 Z 2, „Vereinigung … außerhalb des Körpers“) liegt sie vor dem Einbringen, die Entnahme der Eizellen noch früher. Das Modell misst
die Frist bis zum Einbringen; eine Beratung 14 Tage vor dem Transfer, aber wenige Tage vor der Befruchtung, ergibt `[]`. Als **Lesart** ist nur die Kalendertagzählung
gekennzeichnet, nicht der Bezugspunkt.
*Vorschlag:* eigenes Datum `beginnFortpflanzung` (erste Methode nach § 1 Abs 2) für § 7 Abs 1; oder den Bezugspunkt im Docstring und Befund als **Lesart**
kennzeichnen und auf die Insemination und den Transfer beschränken.

**2.5 `IVFFondsG/Anspruch.lean`, Kopf „Rechtsprechung“ zu OGH RS0102743 (Zeile 59–64): falsche Novelle, dadurch wird die mögliche Spannung unterschätzt.**
Der Kopf: „Seit BGBl. I Nr. 3/2010 verlangt § 4 Abs 4 Z 2 sie ‚sowohl für die Frau als auch den Mann‘“. Die Fassung vom 1. 6. 2009 (`NOR40051549`, eigene Abfrage)
enthält bereits: „2. im Krankheitsfall sowohl für die Frau als auch den Mann die Leistungszuständigkeit …“. Zwischen der Fassung vom 18. 11. 2003 und 2009 nennt § 0 nur
die IVF-Fonds-Gesetz-Novelle 2004 (BGBl. I Nr. 42/2004); die Wendung stammt also aus 2004, nicht aus 2010. Damit wurde 9Ob56/12v (29. 1. 2013), das als dritte
Entscheidung im Rechtssatz steht, rund neun Jahre nach der Änderung entschieden. Das Modell folgt dem Wortlaut gegen einen 2013 noch fortgeschriebenen Rechtssatz;
ob 9Ob56/12v ihn auf die neue Fassung angewandt hat, ist offen (Entscheidungstext nicht gelesen).
*Vorschlag:* Novelle berichtigen (BGBl. I Nr. 42/2004, mit Fassung 2009 als `historisch`); den Punkt als Kandidat für `## Spannungen` (Art: Novelle/Höchstgericht)
festhalten, sobald 9Ob56/12v gelesen ist, bis dahin als Issue nach 4.6.

### Klasse 3

**3.1 `FMedG/Zulaessigkeit.lean`, `Lage.zweckZulaessigePid : Bool` (Zeile 164–166): stille Projektion eines dreiwertigen Ergebnisses.**
Das Feld soll „festgestellt“ heißen, „etwa `pid` ergibt `PidErgebnis.zulaessig`“. Ist `pid` aber `offen`, muss man `false` eintragen; mit verneinten Z 1 und Z 2 kommt
dann `.keineIndikation` heraus, obwohl die Z 4 offen ist. Das ist die Projektion, die 3.2 verbietet („Keine stille Projektion einer Wertung auf `Bool`“), und verletzt
„feststehend schlägt offen“ in der Gegenrichtung (offen wird zu nein).
*Vorschlag:* Feld als `Wertung` (Voreinstellung `.offen`), in `indikation` statt `ofBool` einsetzen (bleibt read-once, `Exakt` bleibt); oder umbenennen in
`zweckZulaessigePidFestgestellt` und im Ergebnis `.keineIndikation` den Docstring „Z 4 nicht festgestellt“ ergänzen.

**3.2 Überlebende Mutanten (alle gegen die unveränderten Sätze kompiliert, Tabelle unten).** Sechs Bestimmungen bestimmen in keinem Beispiel das Ergebnis:
* `FMedG.Zulaessigkeit.indikation` ohne Z 2 (`infektionsgefahr` gestrichen): alle Sätze gehen durch. Es fehlt ein Beispiel „Z 1 nein, Z 2 ja → zulässig“.
* `fremdsamen`: Zweig Frau und Mann in **Lebensgemeinschaft** nach `nichtGenannt` verschoben: überlebt (kein Beispiel mit `.lebensgemeinschaft .frauUndMann`).
* `erklaerungVollstaendig`: Z 1 (`ausdruecklicheZustimmung`), Z 3 (`personalien`) und Z 4 (`zeitraum`) gestrichen: alle Sätze gehen durch (nur Z 2 wird in
  `maengel_beispiele` variiert).
* `spendeZulaessig`: die Grenze „18. Lebensjahr vollendet“ des § 13 Abs 1 gestrichen: überlebt; für Samen gibt es kein Beispiel unter 18 und keine beidseitige Grenze
  (für Eizellen fängt `spenderinAlterPasst` sie ab).
*Vorschlag:* je ein Beispiel; für § 13 Abs 1 beidseitig (Samen am Vortag des 18. Geburtstags nein, am Geburtstag ja).

**3.3 `IVFFondsG/Anspruch.lean`, `pruefen` (Zeile 328–338): keine Prüfung, ob die Sterilität zur Paarung passt.**
`pruefen { muster with paarung := .zweiFrauen, sterilitaet := [.mann] }` ergibt `.anspruch` (im Test nachgerechnet). § 4 Abs 1 Z 2 („bei Sterilität des Mannes“) kann
bei zwei Frauen nicht vorliegen; das Feld `paarung` wird in `pruefen` gar nicht gelesen. Offen ist auch, bei welcher Frau eine Sterilität nach Z 1 vorliegen muss
(„der Frau“ – die das Kind austragen will?).
*Vorschlag:* `.mann` bei `.zweiFrauen` als eigenen Grund oder als Eingabefehler behandeln; die Frage nach der Frau in „Nicht modelliert“ als Analogie/Lesart nennen.

**3.4 `FMedG/Zulaessigkeit.lean`, `fremdsamen` (Zeile 452–464): „§ 2 Abs 1 fehlt“ und „Wortlaut nennt die Konstellation nicht“ in einem Ausgang.**
Für `beziehung = .keine` (alleinstehende Frau) steht fest, dass § 2 Abs 1 die Behandlung ausschließt; das Modell gibt `nichtGenannt` aus, dessen Docstring sagt
„ob die Ausnahme entsprechend gilt, entscheidet das Modell nicht“. Das mischt einen feststehenden Mangel mit einer offenen Auslegungsfrage (3.2: „Feststehend schlägt
offen; Tat- und Rechtsfrage getrennt“).
*Vorschlag:* eigener Konstruktor `keineBeziehung` (oder `none`), Beispiel in `fremdsamen_beispiele` anpassen.

### Klasse 4

* **4.1 „Ausgewiesen“ fehlt bei Sätzen, die nur eine Definition entfalten** (PAKET.md): `nach_tod_oder_trennung_unzulaessig` (RS0106728 steckt im Feld
  `beziehungAufrecht`, der Satz entfaltet `pruefen`), `ohne_beziehung_unzulaessig`, `eizellen_dritter_nur_ohne_eigene` (`rfl`), `dritte_nur_krankenanstalt`,
  `ivf_nur_krankenanstalt`, `zwei_frauen_notariatsakt` (`notariatsaktNoetig b true = true` gilt für jedes `b`), `vorsorge_vor_april_2027`, `ohne_zustimmung_nie`,
  `nach_widerruf_nie` (`rfl`), `ohne_genannte_sterilitaet_nie`, `belastung_ausgeschlossen_wenn_unzulaessig` (Konjunktion zweier unverbundener Auswertungen; die
  Verbindung „unzulässig ⇒ Wertung `nein`“ steht nur in der Prosa). *Vorschlag:* „Ausgewiesen“ in den Docstring.
* **4.2 `FMedG/Zulaessigkeit.lean`, Befund „Drei als Schwelle“:** „Zwei Übertragungen … tragen die Z 1 … nie“: `pid_drei_uebertragungen_grenze` zeigt einen Punkt
  (mit verneinter Z 3). Allgemein folgt es aus `pid_unter_drei_nur_z3`; den Satz dort nennen.
* **4.3 `FMedG/Spende.lean`, Befund „Altersgrenze nur für Eizellen“:** „18 bis 29 Jahre alt“ ohne Hinweis, dass „29“ an der Lesart zum 30. Geburtstag hängt (die steht erst
  im nächsten Befund).
* **4.4 `FMedG/Spende.lean`, `spendeZulaessig`:** § 13 Abs 1 („dürfen … nur verwendet werden, wenn diese Personen das 18. Lebensjahr vollendet haben“) knüpft an die
  Verwendung; das Modell prüft am Tag der Entnahme (strenger). Als Lesart kennzeichnen.
* **4.5 `Fragen/Kinderwunsch.lean`:** `frage_zwei_frauen` („Dürfen wir …? Ja.“) und `frage_spende_alter` („ja für den Samen“) beweisen nur § 2 und § 3 Abs 2 bzw. § 13 Abs 1
  und § 2b Abs 2. Die Antwort sollte sagen, dass Zustimmung als Notariatsakt, Notarberatung, zugelassene Krankenanstalt (§§ 7, 8, 11) bzw. §§ 11, 14 vorausgesetzt sind.
* **4.6 `IVFFondsG/Anspruch.lean`, Befund „Meldung binnen drei Monaten“:** „dann fordert der Fonds zurück (§ 5b Abs 2)“: § 5b Abs 2 sagt „Unterbleibt die Meldung“; dass
  eine verspätete Meldung als unterblieben gilt, ist **Lesart** (im Docstring von `rueckforderung` angedeutet, im Befund nicht).
* **4.7 `FMedG/Spende.lean`, „Spannungen“:** Titel und Art („Höchstgericht“) beschreiben die Aufhebung, also eine Änderung der Rechtslage; die eigentliche Spannung
  ist der Umkehrschluss aus einer Erlaubnisnorm (Wortlaut „dürfen auch … wenn“, VfGH „ausnahmslos unzulässig“) und dessen Reichweite (2.3). Art „Novelle“ oder
  Titel schärfen; ob § 2b Abs 1 im Anlassfall noch anzuwenden ist (Art 140 Abs 7 B-VG), gehört unter „Nicht modelliert“.
* **4.8 `FMedG/Zulaessigkeit.lean`, `ort`:** die Eingaben `samenDesPartners` und `keimzellenDritter` sind nicht unabhängig (`false`/`false` ist kein möglicher Fall bei
  Insemination); ein Typ für die Herkunft des Samens (Partner, Dritter) wäre ehrlicher und schlösse 2.2 mit ein.

## Mutationstest

Gezielt, an den Stellen, die eine Zahl oder einen Zweig tragen. „Getötet“ heißt: ein vorhandener Satz würde scheitern (von Hand nachgerechnet); „überlebt“ heißt:
in einer Testdatei mit den unveränderten Beispielen kompiliert.

| Mutant | Änderung | Ergebnis |
|---|---|---|
| Z01 / Z02 | `pidW`: `3 ≤` → `4 ≤` / `2 ≤` (Z 1, ebenso Z 2) | getötet (`pid_drei_*_grenze`) |
| Z03 | `pidW`: Wertungen der Z 1 und Z 2 vertauscht | getötet (`pid_drei_fehlgeburten_grenze`) |
| Z04 / Z05 | `z3`: ohne Lebensgemeinschaft / mit Ehe | getötet (`zwei_frauen_ohne_wertung`, `z3_nennt_ehe_nicht`) |
| Z06 | `beziehungGegeben` ohne `beziehungAufrecht` | getötet |
| Z07 | `indikation` ohne Z 4 | getötet (`pruefen_beispiele`, letzter Teil) |
| **Z08** | `indikation` ohne Z 2 (`infektionsgefahr`) | **überlebt** (kompiliert) |
| **Z09** | `fremdsamen`: Frau und Mann in Lebensgemeinschaft → `nichtGenannt` | **überlebt** |
| Z10 / Z11 | `eizellenDritterZulaessig` 45 → 44 / 46 | getötet |
| Z12 | `ort` ohne `!keimzellenDritter` | getötet |
| V01 / V02 | `beratungRechtzeitig` 14 → 13 / 15 | getötet |
| V03 / V04 | `notarBeratungNoetig` EP → `false`; `notariatsaktNoetig` mit EP | getötet |
| V05 / V06 | `zustimmungAktuell` 2 → 1 / 3 | getötet |
| **V07** | `erklaerungVollstaendig` ohne Z 1, Z 3, Z 4 | **überlebt** (kompiliert) |
| S01 / S02 | `abs1Gilt` 31. 3. → 30. 3. / 1. 4. | getötet |
| S03 / S04 | `spenderinAlterPasst` 18 → 17 / 30 → 31 | getötet |
| **S05** | `spendeZulaessig` ohne 18-Grenze | **überlebt** (kompiliert, samt `ohne_zustimmung_nie`, `eizellen_strenger`) |
| S06 / S07 / S08 | `paareZulaessig` `≤ 3` → `< 3`; `entgeltlich` `<` → `≤`; Aufbewahrung 10 → 9 | getötet |
| I01 / I02 | `fondsanteil` 70 → 69; `schwangerschaftErfolgreich` 28 → 27 | getötet |
| I03 | `eroeffnetNeu` ohne `ivfNachgewiesen` | getötet |
| I04 | `verbraucht` zählt auch selbst bezahlte Versuche | getötet (Beweis `verbraucht_ohne_neu` bricht) |
| I05 / I06 | Altersgrenzen 40 → 41, 50 → 49 | getötet |
| I07 | `meldungRechtzeitig` 3 → 2 Monate | getötet |

## Hinweise für den Hauptagenten

1. **Branch hinter `main`:** Der Zweipunkt-Vergleich gegen `main` zeigt das Entfernen fremder Inhalte (Importe `Fragen.Meldepflicht` und
   `Fragen.Staatsbuergerschaft`, zwei Befunde, die Tabellenzeilen zu `MeldeG/Meldepflicht.lean` und `StbG/Lebensunterhalt.lean`, zwei Einträge in `FRAGEN_GRUPPE`).
   Das sind Änderungen von `main` seit der Abzweigung, nicht dieses Pakets (Dreipunkt-Vergleich sauber). Vor dem Merge `main` einmergen und die
   Zeilen in `site/build.py` und `site/module.md` prüfen.
2. **Issue-Kandidaten (4.6, je eine Frage):** (a) Gilt § 2 Abs 2 Z 3 und § 3 Abs 2 FMedG für die Ehe zweier Frauen, § 2 Abs 2 Z 1, Z 2, § 3 Abs 2, § 4 Abs 2 für Frau
   und Mann in eingetragener Partnerschaft entsprechend (2.1, 2.2)? (b) Hat OGH 9Ob56/12v RS0102743 auf § 4 Abs 4 Z 2 in der Fassung seit 2004 angewandt (2.5)?
3. **`CORRECTIONS.md`:** nicht nötig, solange das Paket unveröffentlicht ist; nach einem Merge wäre eine Korrektur von 1.1 eine Zeile wert.

## Erledigung

Jeder Fund wurde zuerst gegen Code und RIS geprüft; alle haben sich bestätigt (2.5 zusätzlich mit einer eigenen Abfrage:
`ris.py "IVF-Fonds-Gesetz" § 4 --datum 2004-06-01`, `NOR40051549`, enthält „sowohl für die Frau als auch den Mann“).

| Fund | Was geändert wurde |
|---|---|
| 1.1 | `FMedG/Verfahren.lean`: zwei Felder `Ablauf.zustimmungErster`, `Ablauf.zustimmungZweiter`; `maengel` prüft beide („Zustimmung beider“). Neuer Satz `aeltere_zustimmung_zaehlt` mit dem Gegenbeispiel des Reviews (1. 3. 2025 / 1. 3. 2026, Einbringen 1. 6. 2027); `maengel_beispiele` variiert jede der beiden Erklärungen. |
| 2.1 | `FMedG/Zulaessigkeit.lean`: neue Wertung `Lage.z3EntsprechendFuerEhe` (Voreinstellung `offen`, nur bei zwei verheirateten Frauen gelesen); Z 1 und Z 2 werden nach VfGH G14/10 (Rechtssatz im Kopf zitiert, Anwendung auf die geltende Fassung) nur für Frau und Mann gelesen (`paarungsteil`). `z3_nennt_ehe_nicht` zeigt alle drei Ausgänge (offen, bejaht zulässig, verneint keine Indikation) und dass Z 1 dort keine Rolle spielt. Befund, Fall (`mira_anna_verheiratet`, „Was der Fall zeigt“) und Befund für die Startseite auf das bewiesene Maß gebracht. |
| 2.2 | Neuer Befund „Eingetragene Partner verschiedenen Geschlechts“: Z 1, Z 2 und § 4 Abs 2 für sie als **Analogie** gekennzeichnet (Docstrings von `paarungsteil` und `ort`), § 3 Abs 2 bewusst offen gelassen (Lesart, Begründung „ausnahmsweise“). `IVFFondsG/Anspruch.lean`: `partnerJungGenug` und „Nicht modelliert“ nennen die Analogie für Abs 4 Z 1. |
| 2.3 | `FMedG/Spende.lean`: Rechtsprechungssatz `vorsorge_vor_april_2027` und Kopf auf Eizellen beschränkt; für Samen, Hoden- und Eierstockgewebe ist das Verbot als Umkehrschluss (**Lesart**) gekennzeichnet; das VfGH-Zitat zum Aufhebungsumfang steht im Kopf. Die Funktion `vorsorge` bleibt für alle Keimzellen gleich (der Unterschied liegt nur in der Begründung). |
| 2.4 | `FMedG/Verfahren.lean`: neues Feld `Ablauf.beginn` (erste Methode nach § 1 Abs 2); `beratungRechtzeitig` misst bis dorthin; Bezugspunkt im Docstring und Befund als **Lesart** gekennzeichnet. |
| 2.5 | `IVFFondsG/Anspruch.lean`: Kopf berichtigt (Wendung seit der Fassung vom 1. 6. 2004, Novelle BGBl. I Nr. 42/2004; 9Ob56/12v rund neun Jahre danach); `NOR40051549` als historische Fassung in `stand.json`. Ob 9Ob56/12v den Rechtssatz auf die neue Fassung angewandt hat, bleibt offen, bis der Entscheidungstext gelesen ist (offener Punkt im PR-Text; Issue-Kandidat). |
| 3.1 | `Lage.zweckZulaessigePid` ist jetzt eine `Wertung` (Voreinstellung `offen`) und geht in `indikation` als Wertung ein; `frau_mann_braucht_wertung` nimmt „nicht bejaht“ an. Monotonie und Exaktheit für vier Wertungen neu bewiesen (`pruefen_monoton_exakt`). |
| 3.2 | Beispiele gegen alle sechs überlebenden Mutanten: nur Z 2 bejaht (`pruefen_beispiele`); Frau und Mann in Lebensgemeinschaft (`fremdsamen_beispiele`); § 8 Abs 3 Z 1, Z 3, Z 4 je einzeln (`maengel_beispiele`); § 13 Abs 1 für Samen beidseitig (`samenspender_grenze`). |
| 3.3 | `IVFFondsG/Anspruch.lean`: `Sterilitaet.genanntFuer` lässt die Sterilität „des Mannes“ nur bei Frau und Mann gelten; Beispiel in `zwei_frauen_ohne_sterilitaet`; die Frage, bei welcher Frau die Sterilität nach Z 1 vorliegen muss, unter „Nicht modelliert“ (Lesart). |
| 3.4 | `Fremdsamen.keineBeziehung` als eigener, feststehender Ausgang; `fremdsamen_beispiele` angepasst. |
| 4.1 | „Ausgewiesen“ in den Docstrings aller genannten Sätze; bei `belastung_ausgeschlossen_wenn_unzulaessig` mit dem Hinweis, dass die Verbindung die Annahme des Beispiels ist. |
| 4.2 | Befund „Drei als Schwelle“ nennt `pid_unter_drei_nur_z3` für die allgemeine Aussage. |
| 4.3 | Befund „Altersgrenze nur für Eizellen“ verweist bei „29“ auf die Lesart zum 30. Geburtstag. |
| 4.4 | `spendeZulaessig` hat einen eigenen Tag der Verwendung für § 13 Abs 1 (**Lesart** gekennzeichnet); § 2b Abs 2 bleibt beim Tag der Entnahme. |
| 4.5 | `frage_zwei_frauen` nennt und beweist Krankenanstalt, Notar und Notariatsakt mit, `frage_spende_alter` nennt §§ 14 und 16. |
| 4.6 | Befund „Meldung binnen drei Monaten“: „verspätet gleich unterblieben“ als **Lesart**. |
| 4.7 | Titel der Spannung geschärft (Lesart der Erlaubnis als Verbot und Aufhebung); Art bleibt „Höchstgericht“ (Höchstgericht und bis 31. 3. 2027 unveränderter Wortlaut). Art 140 Abs 7 B-VG unter „Nicht modelliert“. |
| 4.8 | `ort` nimmt einen Typ `Herkunft` (`desPaares`, `dritte`) statt zweier abhängiger `Bool`. |
| Hinweis 1 | Der Branch wird vor der Übergabe auf `main` neu aufgesetzt und die Integration neu erzeugt. |
| Hinweis 2 | Die beiden Issue-Kandidaten sind im PR-Text genannt. |

Keine Rechtsauskunft. Siehe README.
