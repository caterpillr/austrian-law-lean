# Semantisches Review vom 11. Dezember 2026: Wohnsitzabgaben, Stufen für jede Fläche, Monotonie, Vorarlberger Deckel, Anpassungsverordnungen

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Prüfachsen 1 und 2, Meldekriterien, Berichtsformat) und nach `AGENTS.md` Abschnitt 3 (Lesarten, ehrliche Ergebnistypen,
Kernlogik-Regeln, „ausgewiesen“).

## Gegenstand

* `AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`: neue Zitate im Kopf (TFLAG § 4 Abs 4, Verordnung LGBl. Nr. 85/2025 § 1,
  ZWAG § 7 Abs 4 und § 13 Abs 4, ZAG § 5 Abs 1 letzter Satz, K-ZWAG § 7 Abs 2 und 3), vier neue Befunde, Annahme (9), Feld
  `Wohnung.neubau` ohne Voreinstellung, neuer Abschnitt „Vertiefung“ (Zeilen 489 bis 860: `stufe_nil`, `stufe_cons`, `stufe_mono`,
  `stufe_le_laenge`, `tirol_stufen`, `sbg_stufen`, `ktn_stufen`, `tirol_grenzen_beidseitig`, `sbg_grenzen_beidseitig`,
  `ktn_grenzen_beidseitig`, `wert_stufe_mono`, `tirol_listen_aufsteigend`, `sbg_listen_aufsteigend`, `ktn_listen_aufsteigend`,
  `rahmen_monoton`, `rahmen_unabhaengig_von_flaeche`, `min_null_ausser_tirol`, `innerhalb_bleibt_ausser_tirol`,
  `tirol_mindestbetrag_steigt`, `vbg_deckel_150`, `vbg_150_beidseitig`, `anpassenEuro`, `anpassenZehnCentKtn`, `tirol_vo_faktor`,
  `tirol_vo_faktor_eindeutig`, `tirol_vo_faktor_nachbarn`, `sbg_vo_fuenf_prozent`, `sbg_vo_faktor_eindeutig`, `sbg_neubau_rundung`,
  `ktn_vo_faktor`, `ktn_vo_faktor_eindeutig`, `ktn_rundung_grenze`, zwei `example`-Blöcke).
* `AustrianLawLean/Fragen/Landesabgaben1.lean`: drei neue Fragen (`frage_vorarlberg_150`, `frage_tirol_mindestbetrag`,
  `frage_salzburg_fuenf_prozent`).

## Prüfumfang

* **RIS (je Bestimmung ein Abruf):** TFLAG § 4 (`LTI40048099`); Tiroler Verordnung Höchstbeträge der Freizeitwohnsitzabgabe,
  LGBl. Nr. 85/2025, §§ 0 bis 2 (`LTI40053573`, `LTI40053571`, `LTI40053572`); ZWAG § 7 (`LSB40026215`) und § 13 (`LSB40026221`);
  Salzburger Verordnungen LGBl. Nr. 88/2024 (`LSB40028685` bis `LSB40028688`) und LGBl. Nr. 114/2026, Fassung 1. 1. 2027
  (`LSB40032063` bis `LSB40032066`); ZAG Vorarlberg § 5 (`LVB40043985`); K-ZWAG § 7 (`LKT40004694`); K-ZWAG 2027 § 8 in der Fassung
  1. 1. 2027 (`LKT40021118`). Nicht abgefragt: die Fassung des § 7 Abs 3 K-ZWAG vom 17. 12. 2013 (Behauptung im Kopf, „gleicher
  Wortlaut“, nicht nachgeprüft) und Rechtsprechung (der Abschnitt `## Rechtsprechung` ist unverändert).
* **Zahlen:** Alle Listen (`tirolMin`, `tirolMaxGrund`, `tirolMaxGeltend`, `sbgGrund`, `sbg2026`, `sbg2027`, `sbg2027Neubau`,
  `vbgJeQm`, `vbgJahr`, `ktnGrund`, `ktnGeltend2026`, `ktn2027`) gegen den RIS-Text verglichen; alle Euro-Beträge in Kopf, Docstrings
  und Fragen nachgerechnet; die Faktoren mit exakter Bruchrechnung auf ihr ganzes passendes Intervall abgesucht (nicht nur auf
  Promille).
* **Lean:** `lake build AustrianLawLean.LandesAbg.Wohnsitzabgaben AustrianLawLean.Fragen.Landesabgaben1 --wfail` grün. Gegenbeispiele
  unten in einer Testdatei mit `decide` bestätigt (Datei danach entfernt). `python3 verify/kernlogik.py` gelaufen (siehe Klasse 4,
  Fund 5).
* **Hygiene:** kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug` in den neuen Zeilen; keine neue `Wertung`, keine
  Bool-Projektion; kein `-/` in Kommentaren.

## Gesamturteil

Die Vertiefung ist solide. Alle Beträge stimmen mit dem RIS überein, die Stufenäquivalenzen decken jede Fläche ab, und jede
Stufengrenze ist beidseitig abgesichert. `rahmen_monoton` und `innerhalb_bleibt_ausser_tirol` beweisen die Richtung, die die Prosa
behauptet. Die Rundungsfunktionen `anpassenEuro` und `anpassenZehnCentKtn` runden so, wie ihr Docstring sagt, und die
Eindeutigkeitssätze gelten in der Auflösung, die sie nennen (Promille bzw. vier Kommastellen). Ich habe keine verdrehte Ungleichung
und keine falsche Rundungsrichtung gefunden.

Die Funde betreffen die Prosa der neuen Fragen und Befunde. Am wichtigsten: Die Vorarlberger Frage beantwortet eine Frage nach dem
verlangten Betrag mit dem Höchstbetrag und verneint dadurch etwas, was das Modell selbst zulässt. Außerdem behaupten die Salzburger
Frage und der Salzburger Befund „genau 5 %“, wo die Zahlen nur ein Intervall ab 5 % festlegen.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 5.** Ein Hinweis außerhalb der Zählung steht am Ende.

## Geprüft ohne Fund

* **Wortlaut der neuen Zitate:** TFLAG § 4 Abs 3 lit a, b, g und Abs 4 Satz 1 und 3, Verordnung LGBl. Nr. 85/2025 § 1 (309, 617 …
  2.788 Euro, „Abweichend von § 4 Abs. 3“ nur für die Höchstbeträge), ZWAG § 7 Abs 4 Satz 1 und 3 („können dabei … gerundet
  werden“), § 13 Abs 4, ZAG § 5 Abs 1 letzter Satz (2.775,00, 2.115,00, 1.230,00 Euro), K-ZWAG § 7 Abs 2 lit a bis d, Abs 3 Satz 2
  und die Anmerkung (11,80 bis 64,80 Euro), K-ZWAG 2027 § 8 Abs 2 („ab fünf Cent aufzurunden“): wörtlich im RIS.
* **Stufen (`tirol_stufen`, `sbg_stufen`, `ktn_stufen`):** Die Bereiche zerlegen ℕ lückenlos; „bis X“ als `n ≤ X`, „von mehr als X“
  als `X < n`. Grenzwerte gehören zur unteren Stufe, wie im Wortlaut. Die Kärntner Lesart bei genau 90 m² (2027: „ab 90 m 2“) ist im
  Docstring von `ktn_stufen` gekennzeichnet.
* **Beidseitige Grenzen:** `tirol_grenzen_beidseitig` (60/61 bis 250/251 m², mit 30/31 m² in `tirol_staffel`),
  `sbg_grenzen_beidseitig` (alle sieben Zeilengrenzen), `ktn_grenzen_beidseitig` (30/31, 60/61, 90/91 m²): jeder Wert gegen die
  Verordnung bzw. Anmerkung geprüft.
* **`rahmen_monoton`:** Aussage `r.min ≤ r'.min ∧ r.max ≤ r'.max` bei `w.nutzflaeche ≤ n`, also „die größere Wohnung hat nie einen
  niedrigeren Rahmen“; Richtung wie im Docstring. Gegenprobe: Salzburg 2027 100/101 m² 1.103/1.433 Euro; Vorarlberg 151/150 m² gleich.
  Der Docstring sagt richtig, dass es keine eigene Anordnung des Gesetzes ist; der Satz würde aber jeden Tippfehler in einer
  Betragsliste fangen und ist damit mehr als ein Ausrollen.
* **`innerhalb_bleibt_ausser_tirol`:** Hypothese `¬ (l = .tirol ∧ a = .zweitwohnsitz)`; der Tiroler Leerstand ist eingeschlossen.
  Kopf („außer in Tirol“) und Frage („in den anderen Ländern“) behaupten weniger als bewiesen, nicht mehr.
* **`vbg_deckel_150`:** 150 · 18,50 = 2.775, 150 · 14,10 = 2.115, 150 · 8,20 = 1.230 Euro; die Gleichung
  `vbgJeQm k * Nat.min n 150` gilt für jede Fläche, Art, Fassung und jedes `monate`. `vbg_150_beidseitig`: 149 m² 2.756,50 Euro;
  151 m² nach dem Satz je m² 2.793,50, 2.129,10 und 1.238,20 Euro: richtig.
* **Tirol, Faktor 1,102:** Jeder der sieben Beträge nachgerechnet (308,56 → 309 … 2.788,06 → 2.788). Das ganze passende Intervall
  ist 1,10185 bis 1,10217; in Promille passt also nur 1,102, wie behauptet. `tirol_vo_faktor_nachbarn`: 1,101 gibt 308/617, 1,103
  gibt 309/618 Euro; der Docstring ordnet die Zahlen richtig zu. 10,2 % liegt über der Schwelle „mehr als 10 v.H.“.
* **Salzburg, Spalten 2027:** `sbg2027` und `sbg2027Neubau` sind die Beträge 2025 mal 1,05, kaufmännisch gerundet (771,75 → 772,
  1.102,50 → 1.103, 2.866,50 → 2.867, 5.512,50 → 5.513 usw.). `sbg_neubau_rundung`: Abweichung vom Doppelten 0, 0, −1, +1, 0, 0, −1,
  +1 Euro; „bis zu einen Euro, in beide Richtungen“ stimmt.
* **Kärnten, Faktor 1,179:** 11,79 → 11,80; 23,58 → 23,60; 41,265 → 41,30; 64,845 → 64,80 (Rest 4,5 Cent). Mit 1,18: 64,90 Euro.
  Ganzes Intervall 1,17857 bis 1,17909; in Promille nur 1,179. Die Rundung „über 5 Cent auf“ ist in `anpassenZehnCentKtn` richtig
  umgesetzt (`(x + 5n − 1) / 10n` rundet genau bei einem Rest über 5 Cent auf) und als Lesart gekennzeichnet; das Ergebnis hängt hier
  nicht von der Lesart ab (dieselben Werte auch mit „ab 5 Cent auf“).
* **`ktn_rundung_grenze`:** 41,25 → 41,20, 41,26 → 41,30, 41,24 → 41,20; der Hinweis auf den anderen Wortlaut in § 8 Abs 2 K-ZWAG 2027
  stimmt.
* **`frage_tirol_mindestbetrag`:** 200 Euro bei 30 m² im Rahmen 115 bis 309 Euro, bei 31 m² unter 230 Euro; 230 Euro bei 31 m² im
  Rahmen. Richtig.
* **Ausgewiesen:** `stufe_nil` ist als Definitionssatz ausgewiesen; die übrigen Hilfssätze sind als Hilfssatz benannt. Kein neuer
  Hauptsatz ist bloßes Ausrollen.

## Die Funde

### Klasse 2: Direkte sachliche Widersprüche

**1. Die Vorarlberger Frage verneint, dass eine Gemeinde für 200 m² mehr verlangen darf als für 150 m²; das Modell lässt es zu**
(`AustrianLawLean/Fragen/Landesabgaben1.lean`, Zeilen 54 bis 61, `frage_vorarlberg_150`)

* *Behauptung:* „Darf eine Vorarlberger Gemeinde … für eine Zweitwohnung mit 200 m² Geschoßfläche mehr verlangen als für eine mit
  150 m²? **Antwort:** Nein“.
* *Tatsächlich bewiesen:* Der *Höchstbetrag* ist für 150 und 200 m² gleich (2.775 Euro), und 2.775,01 Euro liegen bei 200 m² darüber.
  Über den Betrag, den die Gemeinde verlangt, sagt das nichts. § 5 Abs 1 ZAG lässt die Gemeinde einen Satz je m² unter 18,50 Euro
  festlegen; dann zahlt die größere Wohnung mehr.
* *Gegenbeispiel (im Modell mit `decide` bestätigt):* Satz 15 Euro je m². 150 m²: 2.250 Euro,
  `pruefe .vorarlberg .zweitwohnsitz .stichtag2026 .grundbetrag ⟨150, 12, false, .a, 0⟩ 225000 = .innerhalb`; 200 m²: 3.000 Euro,
  gedeckelt auf 2.775 Euro, `pruefe … ⟨200, 12, false, .a, 0⟩ 277500 = .innerhalb`. Die Gemeinde verlangt für 200 m² also 525 Euro
  mehr, im Rahmen.
* *Vorschlag:* Frage auf den Höchstbetrag umstellen („Ist der Höchstbetrag … für 200 m² höher als für 150 m²?“ – „Nein: …“) oder die
  Antwort „Nein, nicht mehr als 2.775 Euro; mehr als für 150 m² nur, wenn der Satz der Gemeinde unter 18,50 Euro je m² liegt“.

### Klasse 3: Überzogene Behauptungen

**2. „Genau 5 %“ ist aus den Salzburger Beträgen nicht ableitbar; sie legen nur ein Intervall ab 5 % fest**
(`AustrianLawLean/Fragen/Landesabgaben1.lean`, Zeilen 78 bis 83, `frage_salzburg_fuenf_prozent`;
`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeilen 113 bis 117 (Befund), Zeilen 815 bis 823 `sbg_vo_fuenf_prozent`)

* *Behauptung:* Frage „um genau 5 % erhöht …? **Antwort:** Ja“; Docstring `sbg_vo_fuenf_prozent` „Beide Verordnungen erhöhen um
  genau 5 %“; Kopf „die Verordnung ab 2025 setzt die Beträge des Gesetzes mal genau 1,05 (ohne Rundung)“.
* *Tatsächlich bewiesen:* 1,05 passt (`sbg_vo_fuenf_prozent`), und unter den Faktoren `p / 10000` passt nur 1,0500
  (`sbg_vo_faktor_eindeutig`). Das ganze Intervall der passenden Faktoren ist für 2027 [1,05; 1,050095), für 2025 mit der erlaubten
  kaufmännischen Rundung [1,0498; 1,0502).
* *Gegenbeispiel (im Modell mit `decide` bestätigt):* `sbg2026.map (anpassenEuro · 105009 100000) = sbg2027` und ebenso für die
  Neubauspalte; `sbgGrund.map (anpassenEuro · 10498 10000) = sbg2026`. Für 2025 ist „genau 1,05“ nur unter der Lesart „ohne Rundung“
  eindeutig, und § 7 Abs 4 Satz 3 ZWAG erlaubt die Rundung ausdrücklich („können … gerundet werden“).
* *Rechtlich:* § 7 Abs 4 ZWAG verlangt die Anpassung erst, wenn sich der Index „um mehr als 5 %“ geändert hat, und dann
  „entsprechend“. Ein Faktor von genau 1,05 wäre also gerade der eine Wert, der keiner auslösenden Indexänderung entspricht, wenn der
  Faktor die Indexänderung ist (Annahme 9 stützt sich auf „entsprechend anzupassen“). Die Zahlen lassen eine Erhöhung um etwas mehr als
  5 % (bis 5,0095 %) ebenso zu. Der Kopf sieht die Schwelle, stellt sie aber als Zufall dar („zugleich die Schwelle, ab der“) und
  schreibt „ab“, wo das Gesetz „mehr als“ sagt.
* *Vorschlag:* Frage und Befund auf „um 5 %, auf vier Kommastellen genau (1,0500; passend ist jeder Faktor von 1,05 bis unter
  1,0501)“ abschwächen; Kopf: „5 % ist zugleich die Schwelle, über der § 7 Abs 4 ZWAG eine Anpassung verlangt“, mit dem Hinweis, dass
  die Indexwerte nicht gelesen sind.

**3. „Eine Tiroler Gemeinde kann den Satz der kleineren Stufe also nicht auf größere Wohnungen übertragen“ gilt nur für Sätze unter
dem nächsten Mindestbetrag** (`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeilen 742 bis 748, Docstring
`tirol_mindestbetrag_steigt`)

* *Behauptung:* Allgemein, dass der Satz der kleineren Stufe nicht übertragbar ist.
* *Tatsächlich bewiesen:* nur für 200 Euro (30 m² innerhalb, 31 m² außerhalb).
* *Gegenbeispiel (im Modell mit `decide` bestätigt):* 250 Euro liegen bei 30 m² (115 bis 309 Euro) und bei 31 m² (230 bis 617 Euro)
  im Rahmen.
* *Vorschlag:* „… kann einen Satz der kleineren Stufe *nicht immer* auf größere Wohnungen übertragen (nicht, wenn er unter dem
  Mindestbetrag der größeren Stufe liegt)“. Kopf Zeile 108 bis 109 und die Frage sind richtig formuliert.

### Klasse 4: Kleinere Unschärfen

**4. Die Salzburger Frage spricht von „jedem Betrag der Verordnung“, ihr Satz prüft nur die Spalte der sonstigen Wohnungen**
(`AustrianLawLean/Fragen/Landesabgaben1.lean`, Zeilen 79 bis 83, `frage_salzburg_fuenf_prozent`). Die Neubauspalte (§ 2 der
Verordnung LGBl. Nr. 114/2026) steht in `sbg_vo_fuenf_prozent`, nicht im Fragesatz. Die Aussage stimmt, der Fragesatz belegt sie
nur zur Hälfte. Vorschlag: den vierten Teil von `sbg_vo_fuenf_prozent` in die Frage aufnehmen oder „jeder Betrag des § 1“ schreiben.

**5. Der Bestand der Bool-Voreinstellungen ist nicht gesenkt** (`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeile 193,
`Wohnung.neubau`; `verify/bool_defaults.json`). Das Feld hat keine Voreinstellung mehr, wie AGENTS.md 3.2 verlangt;
`python3 verify/kernlogik.py` meldet „Bestand kann gesenkt werden: … Wohnsitzabgaben.lean (1 -> 0)“. Nach AGENTS.md gehört
`python3 verify/kernlogik.py --aktualisieren` mit der geänderten `verify/bool_defaults.json` in denselben Commit.

**6. Der Vorarlberger Deckel gilt nach dem Wortlaut auch für die indexierten Beträge; der Befund sagt „nicht geprüft“**
(`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeilen 110 bis 112 und 752 bis 756, `vbg_deckel_150`). § 5 Abs 3 ZAG: „Die
Beträge in Abs. 1 ändern sich … in dem Ausmaß, in dem sich [der VPI 2020] … geändert hat“; Satz je m² und Jahreshöchstbetrag ändern
sich also mit demselben Faktor, und das Verhältnis 150 bleibt bis auf eine Rundung erhalten (eine Rundung regelt Abs 3 nicht). Das
ist kein Fehler, aber der Befund ist schwächer als nötig. Dazu gehört: Weil Abs 3 von 2021 aus rechnet, gelten die Beträge des
Gesetzes 2026 nicht mehr unverändert. Das steht im Kopf („nur Grundbetrag“). Vorschlag: im Befund „gilt nach § 5 Abs 3 auch für die
indexierten Beträge, bis auf Rundung (Lesart; Werte nicht gelesen)“.

**7. `vbg_150_beidseitig` nennt „in jeder Kategorie“ auch 149 m², zeigt 149 m² aber nur für Kategorie a, 150 m² nur für b und c**
(`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeilen 763 bis 774). 150 m² in Kategorie a steht in `vbg_hoechstbetrag`; 149 m²
fehlt für b und c (2.100,90 und 1.221,80 Euro). Vorschlag: zwei Zeilen ergänzen oder den Docstring auf Kategorie a beschränken.

**8. „Spalte“ statt „Zeile“** (`AustrianLawLean/LandesAbg/Wohnsitzabgaben.lean`, Zeile 509, Docstring `stufe_le_laenge`): „nie eine
Stufe hinter der letzten Spalte der Tabelle“. Die Stufen sind die Zeilen der Tabellen; so sagen es auch `sbg_stufen` und
`wert_stufe_mono`. Spalten sind im Modell die Betragslisten (Gesetz, Verordnung, Neubau).

## Hinweis außerhalb der Zählung

`Wohnung.kat : Kat := .c` und `Wohnung.basismietwert : Nat := 0` sind Voreinstellungen für Tatsachen (Kategorie der Gemeinde,
Basismietwert). Sie sind nicht Teil dieses Pakets und keine Bool-Felder, fallen also nicht unter den Ratchet. `.c` wählt aber still
den niedrigsten Vorarlberger Satz. Der Basismietwert 0 ist dagegen ehrlich abgefangen (`geltenderWertNichtGelesen`). Bei der nächsten
Berührung des Moduls sollte `kat` ein Pflichtfeld werden.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2) `frage_vorarlberg_150` | Frage umformuliert: gefragt ist jetzt, ob der **Höchstbetrag** für 200 m² höher ist als für 150 m² (Nein); die Antwort sagt dazu, dass die Abgabe bei einem Satz unter dem Höchstsatz je m² (etwa 15 Euro) für 200 m² trotzdem höher sein kann. |
| 2 (Klasse 3) Salzburg „genau 5 %“ | Docstring von `sbg_vo_fuenf_prozent` („mit einer Erhöhung um 5 % erklärt“, Intervall des Faktors ab 2027 genannt, auf vier Kommastellen nur 1,0500), Befund im Kopf („genau das 1,05-Fache … ohne Rundung“, Satz zum Intervall) und Frage (`frage_salzburg_fuenf_prozent`: „mit einer Erhöhung um 5 % und kaufmännischer Rundung“) geändert; „ab der“ durch „deren Überschreiten“ ersetzt („um mehr als 5 %“). |
| 3 (Klasse 3) `tirol_mindestbetrag_steigt` | Docstring auf Beträge unter dem Mindestbetrag der nächsten Stufe eingeschränkt; der Satz zeigt jetzt auch das Gegenbeispiel 250 Euro (im Rahmen für 30 und 31 m²). |
| 4 (Klasse 4) Neubauspalte in der Frage | `frage_salzburg_fuenf_prozent` prüft jetzt beide Spalten (sonstige Wohnungen und Neubauwohnungen). |
| 5 (Klasse 4) `verify/bool_defaults.json` | `python3 verify/kernlogik.py --aktualisieren` im Integrations-Commit des Beitrags (die Datei wird beim Einbringen gegen den aktuellen Stand neu erzeugt); Bestand der Datei 1 → 0. |
| 6 (Klasse 4) `vbg_deckel_150` | Docstring ergänzt: nach § 5 Abs 3 ändern sich alle Beträge des Abs 1 im selben Ausmaß, ohne Rundung bliebe die Grenze bei 150 m²; Abs 3 nennt keine Rundung, die indexierten Werte sind nicht gelesen, für sie ist der Satz nicht bewiesen. |
| 7 (Klasse 4) `vbg_150_beidseitig` | 149 m² für die Kategorien b und c (2.100,90 und 1.221,80 Euro) und 150 m² für Kategorie a ergänzt; Docstring nennt alle drei Werte bei 149 m². |
| 8 (Klasse 4) „Spalte“ | In „Zeile“ geändert. |
| Hinweis `Wohnung.kat` | Übernommen: `kat` ist jetzt ein Pflichtfeld ohne Voreinstellung (alle Aufrufe im Repository sind positionell und ändern sich nicht). `basismietwert := 0` bleibt, weil das Modell den Wert 0 ausdrücklich als „nicht angegeben“ behandelt. |

Nach den Änderungen: beide Module und `Faelle/Landesabgaben1.lean` bauen mit `--wfail`; das ganze Gate ist danach erneut gelaufen (siehe Beitragstext).

Keine Rechtsauskunft. Siehe README.
