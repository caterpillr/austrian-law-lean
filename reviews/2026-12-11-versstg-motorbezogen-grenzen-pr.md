# Semantisches Review vom 11. Dezember 2026: Motorbezogene Versicherungssteuer, Ausbau der Tiefe (§ 6 VersStG, § 4 Abs 3 Z 6 und 7), Fragen und Befunde

Reviewer: ein anderes KI-Modell als der Autor des Pakets (`claude-ocx-native--gpt-5.5`). Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3 (Prüfachsen 1 und 2, Meldekriterien, Berichtsformat), und nach `AGENTS.md` Abschnitt 3 (Lesarten, ehrliche Ergebnistypen, Wertungsregeln, „ausgewiesen“).

**RIS nicht abgefragt.** Verwendet wurden nur die zwischengespeicherten Normtexte in `.ris-cache/` (`NOR40268817`, `NOR40273612`, `NOR40268815`, `NOR40280862`, `NOR40280865`). Die Rechtsprechungsaussagen des Pakets sind nicht nachgeprüft; ich habe nur gegengelesen, ob sie als solche gekennzeichnet sind.

## Gegenstand

* `AustrianLawLean/VersStG/Motorbezogen.lean` (Kopf, Definitionen, Sätze, Beispiele)
* `AustrianLawLean/VersStG/Kraftraeder.lean` (Krafträder, Fassungen 2026 und 2027, Ausnahme nach § 4 Abs 3 Z 6 und 7)
* `AustrianLawLean/Fragen/Kfzsteuern.lean` (fünf neue Fragen)
* `site/befunde.md` (ein Absatz), `site/module.md` (vier Zeilen), `stand.json` (drei Änderungen)

Während der Prüfung kamen in beiden Modulen zwei Beispielblöcke hinzu (`abzugKw 2040`, `verbrenner 2026 100 150` gegen `verbrenner 2030 100 150`, Monotonie-Beispiele für Krafträder). Ich habe sie nachgerechnet; sie stimmen. Die Zeilennummern unten beziehen sich auf den Stand bei Abschluss der Prüfung. Den älteren Review-Bericht zu diesem Paket habe ich nicht gelesen.

## Werkzeuge und Prüfungen

* **Wortlaut:** Die zitierten Passagen in den Kopfzeilen (§ 6 Abs 1 Z 1 bis 3, Abs 3 bis 6, Abs 10 Satz 3 und 4, § 4 Abs 3 Z 4 bis 9, § 12 Abs 3 Z 36) gegen die Zwischenspeicher-Texte geprüft. Für § 6 wurde der Fassungsunterschied 2027 wortweise verglichen (die einzige Änderung betrifft Krafträder und Abs 10 Satz 4 Z 1). Alle Zahlen der Zitate stimmen (Stufen, Abzugsreihen mit je 13 Werten, Ersatzwerte 85/1 700/50/60/125/40).
* **Zahlen:** Alle Euro-Beträge in Befunden, Docstrings, Beispielen und Fragen in Python nachgerechnet, mit Grenzwerten an jeder Stufen-, Mindest- und Höchstbetragsgrenze (55, 80, 105 kW; 1 100, 1 400, 2 100 kg; 34 kW; 133/134/135 kW; 126/127 kW). Abzüge 2020 bis 2033 und 2058/2059 nachgerechnet, Hybrid-Differenzen (7,92 Euro) mit den Schwellen 65 kW/29 g/km und 63 kW/41 g/km geprüft (hinreichend, und die Schwellen sind exakt), Abs 4 (37,076 und 37,646 Euro), Krafträder (alle Ganzzahl-Kombinationen kW bis 300, kg bis 1 200, Schrittweite 5 kg: Fassungsvergleich und Ausnahme-Sprung ohne Abweichung).
* **Ungleichungen:** Richtung jedes Satzes am Zahlenbeispiel in beiden Richtungen geprüft (Liste unter „Geprüft ohne Fund“).
* **Ergebnistypen:** Keine Wertung (`Grundlagen.Wertung`) eingeführt. „Nicht geregelt“ wird nicht als „erlaubt“ ausgegeben.
* **Hygiene:** In den drei Lean-Dateien kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug`. In den neuen Zeilen keine Commit-Hashes, Git-Bereiche oder Pfade außerhalb des Repositorys.
* **Nicht ausgeführt:** `lake` und `lean` (Vorgabe), die Skripte in `verify/`, jede RIS- und Netzabfrage.

## Gesamturteil

Das Paket rechnet den Wortlaut richtig nach. Ich habe keine verdrehte Ungleichung, keine falsche Rundungsrichtung und keine Zahl gefunden, die dem Gesetz widerspricht. Alle Monotonie-, Grenz- und Fassungsaussagen laufen in die behauptete Richtung.

Die Funde betreffen zwei Punkte. Erstens setzen einzelne Befunde Lesarten voraus, ohne sie zu kennzeichnen. Am wichtigsten ist die Lesart, dass § 4 Abs 3 Z 7 (Hubraum) für elektrische Krafträder nicht gilt; sie trägt den Sprung bei der Ausnahme und eine der Fragen. Zweitens formulieren einige Befunde und Prosastellen enger oder weiter als der bewiesene Satz (Stufengrenzen, Ausnahmen, Eingabeannahmen).

**Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 6, Klasse 4: 8.** Ein Hinweis außerhalb der Zählung steht am Ende.

## Geprüft ohne Fund

* **§ 6 Abs 1 Z 2 lit a (Elektro-Pkw):** Stufen 35/25 kW zu 0,25/0,35/0,45 Euro auf die verringerte Leistung, Stufen 500/700 kg zu 0,015/0,030/0,045 Euro, Mindestwerte 10 kW und 200 kg. `elektroPkw 100 1800 = 35250` und `elektroPkw 30 800 = 5500` stimmen. Die Sockelgrenze (55 kW/1 100 kg: 5 500; 56 kW: 5 750; 1 101 kg: 5 515) stimmt.
* **Z 2 lit b und d:** Stufen 66/20 kW zu 0,62/0,66/0,75 bzw. 0,65/0,70/0,79, Mindestbeträge 6,20/6,50 Euro, Grenze bei 34 kW (`verbrenner_alt_mindest`, `verbrenner_ohne_co2_mindest`). Z 2 lit d hat keinen Höchstbetrag, im Wortlaut richtig.
* **Z 2 lit c aa und bb:** Abzugsreihen wörtlich (13 Werte je Reihe, Fortschreibung −1, −3, −1 ab 2033). Der Clamp bei null ist als Lesart (7) gekennzeichnet. Die Mindestwerte 5 kW/5 g/km sind als Lesart markiert. Beispiele: Benziner 62,64 Euro, Hybrid 34,56/26,64 Euro, Ersatzwerte 38,88/44,64 Euro, Benziner 2026/2030 mit 67,68/79,20 Euro.
* **Monotonie:** `verbrenner_spaeter_nie_billiger` in die behauptete Richtung (beide Abzüge fallen, der Rest steigt). `hybrid_spaeter_billiger`: Abzug von der Leistung −1 kW (+0,72 Euro), Abzug vom gewichteten CO2 +12 g/km (−8,64 Euro), Differenz 7,92 Euro. Die Schwellen 65 kW/29 g/km und 63 kW/41 g/km sind die genauen Grenzen, unterhalb derer die Differenz nicht mehr 7,92 Euro beträgt.
* **Abs 3:** Zuschläge 0/6/8/10 Prozent; nur lit b (Pkw) und Z 3 lit b sublit aa und bb (übrige Kfz) bekommen den Zuschlag; lit a, c und d nicht.
* **Abs 4:** Bedingungen (Fremdzündung, vor 1. Jänner 1987, Nachweis, nur Z 2 lit b und Z 3 lit b sublit aa) richtig. `abs4_nacheinander_nie_niedriger` in der richtigen Richtung (1,10 mal 1,20 ist mehr als 1,30). Die Lesarten sind als Parameter geführt und gekennzeichnet.
* **Abs 5 und 6:** Monat mit 30 Tagen; Wechselkennzeichen nehmen das Maximum (nicht die Summe). `wechsel_mindestens_jede` und `wechsel_hoechstens_summe` sind richtig, das Beispiel für „echt weniger“ stimmt.
* **Z 3:** `elektroUebrige`: Abzug 16 kW, Deckel 76 Euro ab 127 kW (lit a). `uebrigeAlt` und `uebrigeNeu`: Höchstbeträge 72/76 Euro; gleiche Beträge wie der Pkw bis 133 kW (lit b) bzw. 134 kW (lit d), für alle Werte geprüft.
* **Krafträder:** Fassung nach dem Tag des Abschlusses, Grenze 31. Dezember 2026/1. Jänner 2027 (§ 12 Abs 3 Z 36 im Wortlaut richtig zitiert). Fassung 2027: 0,40 Euro je kW über 5 (mindestens 4), 0,04 Euro je kg über 225 (mindestens 10), Deckel 40 Euro. Deckelgrenze bei 235 kg: 103 kW 39,60 Euro, 104 kW 40 Euro. Der Fassungsvergleich (`krad_fassungsvergleich`) ist als Äquivalenz richtig. Die strenge Fassung (billiger) lautet: alte Steuer über 40 Euro oder das Zweifache der angesetzten kg kleiner als das Fünffache der angesetzten kW (Gegenprobe ohne Abweichung).
* **Krafträder Verbrennungsmotor:** 0,025 Euro je ccm (vor Oktober 2020) und 0,014 Euro je ccm über 52 plus 0,20 Euro je g/km über 52 (mindestens 10 g/km). Beispiele 13,072 / 6,622 / 8,622 / 11,072 / 10,772 Euro stimmen.
* **Ausnahmen § 4 Abs 3 Z 4, 5, 8, 9 (Pkw):** Bool-Zuordnung im Wortlaut. Krafträder: Z 6 bis 4 kW und Z 7 bis 100 ccm (Verbrennungsmotor) richtig; die Grenzen (4 kW befreit, 5 kW nicht; 100 ccm befreit, 101 ccm nicht) stimmen.
* **Abs 10 Satz 4:** Ersatzwerte Z 4 bis 8 im Wortlaut richtig, die Lesart „jeder fehlende Wert für sich“ ist gekennzeichnet. `eintragung_fehlt_beispiele` (27,00 / 16,12 / 38,88 / 44,64 / 15,60 Euro) stimmt.
* **Fragen:** Antworten zu 4 kW/5 kW (Elektro-Moped), zum Plug-in-Hybrid 2027/2028 (38,16 gegen 30,24 Euro), zum Elektroauto mit 50 kW und 55 kW (beide 5,50 Euro, Lesart gekennzeichnet) und zum Oldtimer (30 % gegen 32 %, „offen“) stimmen mit den Theoremen überein. Zur Formulierung der zweiten Frage siehe Klasse 4, Fund 8.

## Die Funde

### Klasse 3: Überzogene Behauptungen und nicht gekennzeichnete Lesarten

**1. Die Lesart zu § 4 Abs 3 Z 7 (Hubraum) für elektrische Krafträder ist nirgends als Lesart ausgewiesen** (`AustrianLawLean/VersStG/Motorbezogen.lean`, `kraftradAusgenommen`, Zeilen 386 bis 388; `AustrianLawLean/VersStG/Kraftraeder.lean`, `elektroMitAusnahme` Zeilen 209 bis 210 und `krad_elektro_ausnahme_sprung` Zeilen 219 bis 229; `AustrianLawLean/Fragen/Kfzsteuern.lean`, `frage_elektromoped_4_oder_5_kw`)

* *Problem:* `kraftradAusgenommen` prüft Z 7 nur für Verbrennungsmotoren (`(!elektrisch && decide (hubraum ≤ 100))`). Der Wortlaut des § 4 Abs 3 Z 7 nennt keinen Antrieb: „Kraftfahrzeuge der Klassen L1e … (Krafträder), deren Hubraum 100 Kubikzentimeter nicht übersteigt“. Ein elektrisches Kraftrad hat keinen Hubraum, also liegt es nach dem Wortlaut unter 100 cm³. Dann wäre jedes elektrische Kraftrad nach Z 7 befreit, und Z 6 (bis 4 kW) hätte für Elektrokrafträder keine Wirkung.
* *Lesart:* Die Einschränkung des Modells ist plausibel (sonst wäre Z 6 sinnlos), aber sie steht nicht unter „Annahmen und Lesarten“, und der Docstring von `kraftradAusgenommen` nennt sie nicht.
* *Auswirkung:* `krad_elektro_ausnahme_sprung` (Befund: „4 kW zahlen nichts, 5 kW mindestens 2,00 Euro im Monat“) und die Frage zum Elektro-Moped mit 5 kW setzen die Lesart voraus. Nach dem wörtlichen Text wäre ein 5-kW-Elektrokraftrad befreit.
* *Evidenz:* `.ris-cache/NOR40268815.txt`, § 4 Abs 3 Z 6 und Z 7 im Wortlaut.
* *Vorschlag:* In `Kraftraeder.lean` als Lesart (5) aufnehmen: „Z 7 erfasst nach dem Modell nur Krafträder mit Verbrennungsmotor, weil der Hubraum nur diesen Antrieb beschreibt; für elektrische bleibt es bei Z 6.“ Den Docstring von `kraftradAusgenommen` um denselben Hinweis ergänzen, den Befund `krad_elektro_ausnahme_sprung` auf die Lesart verweisen lassen. Die Frage erhält einen Satz zur Lesart.

**2. Zwei Befunde des Pkw-Kopfes setzen die Lesart der Mindestwerte (Lesart 1) voraus, ohne sie zu nennen** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund zu `elektro_pkw_zahlt_immer`, Zeilen 136 bis 140; Befund zu `elektro_pkw_sockel`, Zeilen 170 bis 173)

* *Problem:* „Ein rein elektrischer Pkw zahlt … mindestens 5,50 Euro im Monat“ und „Bis 55 kW und 1 100 kg zahlen alle Elektro-Pkw dieselben 5,50 Euro“ gelten nur, wenn der Mindestwert von 10 kW und 200 kg auf den verringerten Wert wirkt (Lesart 1). Die Lesart steht in Annahme (1) im Kopf und im Docstring von `kwTeilElektroPkw`, in den beiden Befunden nicht. Die Frage zum Elektroauto nennt sie richtig.
* *Gegenlesart:* Wirkt der Mindestwert auf den unverringerten Wert, ergibt 50 kW und 1 050 kg 3,50 Euro statt 5,50 Euro (im Kopf richtig beschrieben). Der Befund gilt dann nicht mehr.
* *Vorschlag:* In beiden Befunden „(Lesart 1)“ anfügen.

**3. „Vertragsabschluss“ umfasst eine Verlängerung nicht; das ist eine ungekennzeichnete Lesart** (`AustrianLawLean/VersStG/Kraftraeder.lean`, Befund `fassung_nach_abschluss` Zeilen 28 bis 29; `fassungFuerVertrag` Zeilen 62 bis 64; `elektro` und `elektro_vertragstag`)

* *Problem:* Der Befund sagt, die Fassung hänge vom Abschlusstag ab und gelte „bis zum Ende des Vertrags“. Der Wortlaut des § 12 Abs 3 Z 36 spricht von „auf vor dem 1. Jänner 2027 abgeschlossene Versicherungsverhältnisse“. Kfz-Haftpflichtverträge laufen oft als Jahresverträge, die sich stillschweigend verlängern. Ob eine Verlängerung ab 2027 ein neues Versicherungsverhältnis begründet, ist nicht geklärt. Das Modell nimmt einen einzigen Abschlusstag an, ohne das zu sagen.
* *Auswirkung:* Die Befunde zum Vertragstag (31. Dezember 2026 gegen 1. Jänner 2027) sind nur für den Neuabschluss richtig.
* *Rechtsprechung und Materialien:* nicht geprüft.
* *Vorschlag:* Lesart (6) im Kopf: „Maßgeblich ist der Abschluss des Versicherungsverhältnisses. Eine stillschweigende Verlängerung ab 2027 gilt nach dem Modell nicht als neuer Abschluss; der Wortlaut sagt das nicht ausdrücklich.“ Der Befund erhält „(Lesart 6)“.

**4. Die Lesart 4 (Mindestwert auf den verringerten Wert) fehlt an zwei Befunden** (`AustrianLawLean/VersStG/Kraftraeder.lean`, `krad_elektro_neu_mindestens` Zeilen 102 bis 107, Befund „Auch die kleinste Eingabe zahlt“; `krad_verbrenner_neu_co2_grenze` Zeilen 200 bis 203, Befund „Die Untergrenze von 10 g/km“)

* *Problem:* Beide Aussagen gelten nur, wenn die Mindestwerte (4 kW, 10 kg, 10 g/km) auf den verringerten Wert wirken. Die Lesart steht in Annahme (4) und ist an `krad_elektro_alt_sockel` genannt, an diesen beiden Befunden nicht. Die Zahlen stimmen.
* *Vorschlag:* „(Lesart 4)“ anfügen.

**5. Die Lesart 8 (die kW-Reihe mit „53 Gramm“) trägt den Befund zur Fortschreibung und ein neues Beispiel, der Befund nennt sie nicht** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund `abzugKw_formel` Zeilen 562 bis 567; Beispiel `abzugKw 2040 = 45 ∧ abzugCo2 2040 = 55` Zeilen 589 bis 593)

* *Problem:* „Tabelle und Fortschreibung … ergeben … eine einzige Regel für jedes Jahr: 65 kW weniger die Zahl der Jahre seit 2020 … ohne Sprung“. Das stimmt nur, wenn der Satz „ausgehend von einem Abzugsbetrag von 53 Gramm pro Kilometer“ in der kW-Reihe als 53 kW gelesen wird (Annahme (8) im Kopf). Der Wortlaut sagt „Gramm“. Der Befund und das Beispiel beruhen also auf dieser Lesart.
* *Vorschlag:* Im Befund „(Lesart 8: die Fortschreibung der kW-Reihe liest das Modell als kW, obwohl der Wortlaut „Gramm pro Kilometer“ sagt)“ anfügen, im Beispiel-Docstring auf die Lesart verweisen.

**6. „Für jeden Wert bewiesen“ überzieht bei den Stufengrenzen** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund zu `elektro_pkw_sockel`, `kwTeil_schritt`, `kgTeil_schritt` Zeilen 170 bis 173 und 650 bis 660; Definitionen `grenzKwElektroPkw` Zeile 642 und `grenzKgElektroPkw` Zeile 647)

* *Problem:* `kwTeil_schritt` und `kgTeil_schritt` beweisen, dass der Zuwachs des Stufentarifs beim nächsten kW (kg) gleich `grenzKwElektroPkw` (`grenzKgElektroPkw`) ist. Diese beiden Funktionen sind aber selbst aus denselben Stufen abgeleitet. Der Satz zeigt die Konsistenz zweier Definitionen im Modell, nicht die Übereinstimmung mit dem Gesetz. Die Befundsprache („damit sind alle drei Stufengrenzen … auf beiden Seiten festgelegt“, „für jeden Wert bewiesen“) klingt nach einer Gesetzesaussage.
* *Vorschlag:* Beide Sätze als „ausgewiesen“ kennzeichnen (Entfaltung der Definition), die Gesetzesaussage auf die Beispiele (`elektro_pkw_sockel_grenze`, `elektroPkw 100 1800`) stützen.

### Klasse 4: Kleinere Unschärfen

**7. Die Kopfangaben zu den Fassungen widersprechen sich** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Kopf Zeilen 4 bis 7; `AustrianLawLean/VersStG/Kraftraeder.lean`, Kopf Zeile 7)

* Der Motorbezogen-Kopf nennt die „geltende Fassung vom 5. Dezember 2026“ und § 4 ab 2028 als „nicht verglichen“. Der Kraftrad-Kopf nennt „vom 7. Dezember 2026“, „Fassung vom 2. Jänner 2027“ und § 4 ab 2028 als „gleichlautend“. Der Zwischenspeicher nennt für `NOR40268817` und `NOR40273612` als Fußzeile 02.12.2026, für die Fassung 2027 als Gültigkeitsbeginn 01.01.2027. Die Datumsangaben 5. und 7. Dezember 2026 sowie 2. Jänner 2027 finden sich dort nicht.
* Der Vergleich von § 4 ab 2028 wurde durchgeführt: Abs 3 Z 6 und Z 7 sind in beiden Fassungen gleichlautend (`NOR40268815`, `NOR40280862`). „Nicht verglichen“ ist deshalb veraltet.
* *Vorschlag:* Den Stand des Zwischenspeichers und den Gültigkeitsbeginn einheitlich nennen, den 2028-Vergleich als „Abs 3 Z 6 und 7 gleichlautend geprüft“ fassen.

**8. Ein Befund-Verweis zeigt auf den Äquivalenzsatz, die Zahlen stehen im Nachbarsatz** (`site/befunde.md` Zeile 292; `AustrianLawLean/VersStG/Kraftraeder.lean`, Kopf Zeile 34 `krad_fassungsvergleich` und Satz `krad_fassungen_beide_richtungen` Zeilen 173 bis 176)

* Der Eintrag sagt „10 kW und 400 kg zahlen 9,00 statt 2,50 Euro (`VersStG.Kraftraeder.krad_fassungsvergleich`)“. Die Zahlen beweist `krad_fassungen_beide_richtungen`. `krad_fassungsvergleich` ist die Äquivalenz ohne konkrete Beträge.
* *Vorschlag:* Den Verweis auf `krad_fassungen_beide_richtungen` setzen oder beide Namen nennen.

**9. Die Stufengrenzen „ab 80 kW“ und „ab 1 400 kg“ sind mit „über“ gemeint, und die Klammer „erste 35 kW“ zählt andere Kilowatt** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund zu `elektro_pkw_sockel` Zeilen 170 bis 173; Docstring `grenzKwElektroPkw` Zeilen 639 bis 641)

* Gerechnet: Das 80. kW kostet 0,25 Euro, das 81. kW 0,35 Euro (Schritt 80 auf 81 = 350). Das 105. kW kostet 0,35, das 106. kW 0,45. Bei kg: das 1 400. kg kostet 0,015, das 1 401. kg 0,030. „Ab 80 kW“ meint also „über 80 kW“.
* Der Docstring „von 55 bis 80 kW 0,25 Euro (erste 35 kW)“ bezieht sich auf die verringerte Leistung (0 bis 35 kW), die wegen des Mindestwerts 10 kW ab 55 kW Leistung zählt. In Leistung sind das 25 kW (55 bis 80), nicht 35.
* *Vorschlag:* Im Befund „über 80 kW“, „über 105 kW“, „über 1 400 kg“, „über 2 100 kg“ schreiben; den Docstring auf „verringerte Leistung 10 bis 35 kW, also Leistung 55 bis 80 kW“ umstellen.

**10. „Kastenwagen“ ist kein Begriff des Gesetzes** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund zu `uebrige_alt_wie_pkw` Zeilen 176 bis 182)

* Der Befund überschreibt „Kastenwagen und Pkw rechnen gleich bis zum Höchstbetrag“. Der Wortlaut sagt „alle übrigen Kraftfahrzeuge mit einem höchsten zulässigen Gesamtgewicht bis 3,5 Tonnen, ausgenommen Zugmaschinen und Motorkarren“ (§ 6 Abs 1 Z 3 lit b sublit bb). Der Begriff passt nicht auf alle erfassten Fahrzeuge und wird im Modell nicht definiert.
* *Vorschlag:* „übrige Kraftfahrzeuge bis 3,5 t (Z 3 lit b sublit bb und lit c)“.

**11. Die Höchstbetrag-Überschrift und ihre Klammer widersprechen sich** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Befund Zeilen 141 bis 147)

* „Höchstbeträge nur bei den übrigen Kraftfahrzeugen (Z 3), nicht bei Pkw“ steht neben der Klammer „Bei elektrischen Krafträdern gilt ab 2027 ein Höchstbetrag von 40 Euro“ (Z 1 lit a). Der Kopf eines Pkw-Moduls sollte den Satz auf Z 2 beschränken: „Pkw nach Z 2 haben keinen Höchstbetrag.“

**12. Die Ausnahmen-Struktur hat Lücken, die die Prosa nicht ausweist** (`AustrianLawLean/VersStG/Motorbezogen.lean`, `structure Ausnahmen` Zeilen 371 bis 380, `steuerMonat` Zeilen 392 bis 393, „Nicht modelliert“ Zeilen 225 bis 226; `wechselkennzeichen` Zeile 396)

* § 4 Abs 3 Z 1 bis 3 (Gebietskörperschaften, Feuerwehr/Rettungsdienst/Krankenwagen, Probefahrt- und Überstellungskennzeichen) und Z 10 (selbstfahrende Arbeitsmaschinen) fehlen in `Ausnahmen` ganz. `steuerMonat` besteuert solche Fahrzeuge daher. Der Satz „§ 4 Abs 3 Z 1 bis 3, 9 und 10 im Einzelnen“ lässt das nicht erkennen.
* `behinderung : Bool := false` steht für das Befreiungsansuchen. Die Voraussetzungen des Z 9 lit a (ausschließliche Zulassung) und lit b (Eintragung im Behindertenpass) sind nicht modelliert. Der Docstring sagt das nicht.
* `wechselkennzeichen` nimmt jede Länge der Liste; Abs 6 spricht von zwei oder drei Fahrzeugen. Das ist harmlos, gehört aber in die Annahmen.
* *Vorschlag:* Im Kopf unter „Nicht modelliert“ ausdrücklich nennen: „§ 4 Abs 3 Z 1 bis 3 und Z 10 (kein Feld in `Ausnahmen`, `steuerMonat` besteuert diese Fahrzeuge); Z 9 lit a und lit b (nur das Ansuchen ist ein Feld); Wechselkennzeichen mit einer beliebigen Anzahl.“

**13. Eingaben in ganzen Einheiten, die Rundung nach Abs 10 Satz 3 und die Tausendstel-Rundung bei `anteilig`** (`AustrianLawLean/VersStG/Motorbezogen.lean`, Zitat Abs 10 Satz 3 Zeilen 100 bis 101; Annahmen (2) Zeilen 194 bis 196; `anteilig` Zeile 366)

* Abs 10 Satz 3 („Bruchteile … sind auf volle … aufzurunden“) ist zitiert, in den Annahmen und unter „Nicht modelliert“ aber nicht erwähnt. Alle Eingaben sind `Nat`. Ein Fahrzeug mit 100,4 kW muss der Aufrufer selbst auf 101 runden.
* `anteilig` rundet in Tausendstel Euro ab (Division auf `Nat`). Die Rundungsannahme (2) betrifft nur `inCent`.
* *Vorschlag:* Annahme (9): „Eingaben sind ganze Einheiten. Die Aufrundung nach Abs 10 Satz 3 erfolgt beim Aufrufer. `anteilig` rundet in Tausendstel Euro ab.“

**14. Frage 2 nennt die Bedingung für „nicht teurer“ als Bedingung für „billiger“** (`AustrianLawLean/Fragen/Kfzsteuern.lean`, `frage_elektromotorrad_schwer_2027`, Zeilen 80 bis 82)

* Die Antwort sagt: „Billiger wird sie nur, wenn das Zweifache der angesetzten Kilogramm höchstens das Fünffache der angesetzten Kilowatt ist oder die alte Steuer schon 40 Euro erreicht.“ Das ist die Bedingung aus `krad_fassungsvergleich` für „nicht teurer“ (≤). Die Bedingung für „billiger“ ist strikt: die alte Steuer liegt über 40 Euro, oder das Zweifache der angesetzten Kilogramm ist kleiner als das Fünffache der angesetzten Kilowatt. Bei Gleichheit ist die neue Steuer gleich hoch. Gegengeprüft ohne Abweichung.
* *Vorschlag:* „Nicht teurer wird sie nur, wenn …“ und getrennt „billiger wird sie nur, wenn die alte Steuer über 40 Euro liegt oder das Zweifache der angesetzten Kilogramm unter dem Fünffachen der angesetzten Kilowatt bleibt.“

## Hinweise (keine Funde, nicht gezählt)

* **Der Befund zum Plug-in-Hybrid hängt an einer ungewöhnlichen Tabellenzahl.** Die Reihe des gewichteten CO2-Abzugs lautet im RIS-Text 17, 16, 15, 14, 13, 12, 24, 24, 36, 35, 34, 33, 32. Der Zwischenspeicher stimmt damit überein; der Sprung 2025 bis 2026 und 2027 bis 2028 folgt daraus. Ob die Kundmachung (BGBl. I Nr. 7/2025) dieselbe Zahl enthält, habe ich nicht geprüft. Vor einer Veröffentlichung als Headline lohnt der Abgleich mit der Kundmachung.
* **Änderungen während der Prüfung.** Während der Prüfung kamen zwei Beispielblöcke hinzu (`abzugKw 2040`, `verbrenner 2026 100 150` und Krafträder-Monotonie). Alle Werte stimmen. Die Zeilen der Funde beziehen sich auf den Stand bei Abschluss.
* **Rechtsprechung nicht geprüft.** Ohne RIS-Zugriff habe ich weder die Aussagen „keine Rechtsprechung gefunden“ noch die VwGH-Treffer nachvollzogen.
* **Herkunft.** Die Zitate stammen aus dem Zwischenspeicher; die Fundstellen im RIS selbst wurden nicht abgerufen.

## Erledigung

Nach dem Review eingearbeitet (nur Prosa, Docstrings und Fragen; keine Definition und kein Beweis geändert):

| Fund | Erledigung |
|---|---|
| 3.1 Z 7 für elektrische Krafträder | Neue Lesart (5) im Kopf von `VersStG/Kraftraeder.lean` mit Begründung (sonst wäre Z 6 ohne Wirkung); Docstring von `kraftradAusgenommen`, Befund und Docstring von `krad_elektro_ausnahme_sprung` und die Frage `frage_elektromoped_4_oder_5_kw` nennen die Lesart. |
| 3.2 Lesart 1 in zwei Befunden | „Lesart 1“ im Befund zu `elektro_pkw_zahlt_immer` und zum Sockel ergänzt, ebenso im Docstring von `grenzKwElektroPkw`. |
| 3.3 Vertragsabschluss und Verlängerung | Neue Lesart (6) im Kopf von `VersStG/Kraftraeder.lean`: das Modell kennt nur den einen Abschlusstag, ob eine stillschweigende Verlängerung ein neu abgeschlossenes Versicherungsverhältnis ist, sagt der Wortlaut nicht; der Befund sagt nicht mehr „bis zum Ende des Vertrags“. Die Übergangsregel selbst (`fassung_nach_abschluss`) stammt aus dem bestehenden Modul und ist unverändert. |
| 3.4 Lesart 4 in zwei Befunden | Ergänzt bei `krad_elektro_neu_mindestens`, `krad_verbrenner_neu_co2_grenze` und im Befund zum Mindestwert. |
| 3.5 Lesart 8 beim kW-Abzug | Im Befund zu `abzugKw_formel`, im Beispiel zu 2040 und auf der Webseite (`site/befunde.md`) genannt. |
| 3.6 `kwTeil_schritt`, `kgTeil_schritt` | Als „ausgewiesen (Umformung der Stufenrechnung)“ gekennzeichnet; der Befund stützt die Zahlen auf `elektro_pkw_sockel_grenze` und die Beispiele. |
| 4.7 Fassungsangaben | „nicht verglichen“ für § 4 ab 2028 ersetzt: Abs 3 Z 6 und 7 verglichen, gleichlautend. Die Tage 5. und 7. Dezember 2026 sind die Abfragetage der bestehenden Module; das Datum am Ende des Zwischenspeichers ist ein Änderungsdatum des Dokuments, keine andere Fassung. Unverändert. |
| 4.8 Verweis auf der Webseite | `site/befunde.md` nennt jetzt `krad_fassungen_beide_richtungen` für die Zahlen und `krad_fassungsvergleich` für die allgemeine Aussage. |
| 4.9 „ab 80 kW“ | Befund und Docstring zählen jetzt die Kilowatt: das 56. bis 80. Kilowatt 0,25 Euro, das 81. bis 105. 0,35 Euro, jedes weitere 0,45 Euro; ebenso die Kilogramm. |
| 4.10 „Kastenwagen“ | Ersetzt durch „Übrige Kraftfahrzeuge bis 3,5 t“. |
| 4.11 Überschrift Höchstbeträge | „Höchstbeträge bei den übrigen Kraftfahrzeugen (Z 3), nicht bei Pkw“ (ohne „nur“). |
| 4.12 Übrige Ausnahmen des § 4 Abs 3 | Nicht geändert: Z 1 bis 3, 9 und 10 im Einzelnen stehen schon unter „Nicht modelliert“ des bestehenden Moduls; der Beitrag ändert die Ausnahmen nicht. |
| 4.13 Rundung der Eingaben, `anteilig` | Annahme (2) im Kopf von `VersStG/Motorbezogen.lean` ergänzt: Eingaben als ganze Zahlen nach Abs 10 Satz 3, `anteilig` rundet in Tausendstel Euro ab. |
| 4.14 Frage zum schweren Elektro-Motorrad | „Nicht teurer wird sie nur, wenn …“ statt „billiger“, mit Verweis auf `krad_fassungsvergleich`. |
| Hinweis (a) Tabelle 24, 24 | Die Reihe steht wörtlich im geltenden § 6 (`NOR40268817`) und war schon im bestehenden Modul (`abzug_gewichtet_springt`). |
| Hinweis (b) neue Beispiele | Die Beispiele zu `abzugKw_formel`, `verbrenner_spaeter_nie_billiger` und den beiden Monotoniesätzen der Krafträder kamen vor dem Review dazu (je ein Satz an konkreten Daten). |

Die offenen Lesarten (Abs 4, Lesart 5 und 6 der Krafträder, Annahme 5 und 8 des Pkw-Moduls) stehen im Text des Beitrags unter „Offene Fragen“.

Keine Rechtsauskunft. Siehe README.
