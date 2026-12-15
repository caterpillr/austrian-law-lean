Gemini nicht verfügbar (Kontingent); Prüfung durch einen Subagenten.

# Review: ASVG Beitragsgrundlage, Allaussagen (§§ 45, 51, 108 Abs 3)

Geprüft: `AustrianLawLean/ASVG/BeitragsgrundlageAllaussagen.lean`, `AustrianLawLean/Fragen/BeitragsgrundlageAllaussagen.lean`, Definitionen in `AustrianLawLean/ASVG/Beitragsgrundlage.lean`.
`lake build AustrianLawLean.ASVG.BeitragsgrundlageAllaussagen` läuft durch. Zitate und Rechtssätze wurden nicht gegen das RIS geprüft (nicht erlaubt).

## Nachgerechnet (ohne Fund)

* `hbgFolgejahr_231_sinkt_gdw`: 231·997+500 = 230 807 < 231 000 (230 Euro); 231·998+500 = 231 038 (231 Euro). Schwelle 0,997 richtig.
* `hbg2027_unter_231_gdw`: 231·976+5 500 = 230 956 (230 Euro); 231·977+5 500 = 231 187 (231 Euro). Schwelle 0,976 richtig, Richtung (`<` gegen `≤`) richtig.
* `hbg2028_gegen_alte_regel`: Differenz von 1 670 Tausendsteln ergibt nach Abrundung 1 oder 2 Euro. 248·1,003 ergibt +1, 248·1,5 ergibt +2. Beide Enden erreicht.
* `hbg2028_mindestens_plus_2`: (1000h+2170)/1000 = h+2 bei 1,000; 236 und 1,030 ergeben 245. `hbg_kette_mindestens_238`: 236+2 = 238, scharf.
* Beträge 2026: 693 000·1025/10 000 = 71 032,5 (71 032); ·1255 ergibt 86 971,5 (86 971); ·2280 ergibt 158 004 genau. 710,32 + 869,71 = 1 580,03, also ein Cent unter 1 580,04 (passt zu `rundung_hoechstens_ein_cent`). 692 900 ergibt 71 022 < 71 032.
* Beispiele zu Beitragsgrundlage, Summen und Rundung (2 310 / 6 930 / 2 360 Euro; 15 000 gegen 20 790; 10 000 gegen 6 930; 1 Euro und 100 Euro bei KV) stimmen.
* Fragen: Antworten 1 Nein, 2 Nein, 3 Ja (nicht einseitig), Annahmen genannt, Zahlen stimmen.

## Findings

### Klasse 1 (falsche Aussage / verdrehte Ungleichung)

Keine.

### Klasse 2 (sachlicher Widerspruch Prosa gegen Satz)

**F1. Docstring und Befund zu `hbg2027_unter_231_gdw` sagen das Gegenteil der Schwelle.**
* `BeitragsgrundlageAllaussagen.lean` Z. 53 (Befund „Der Zuschlag 2027 fängt einen Rückgang bis 0,976 auf“) und Z. 131 f. (Docstring: „der Zuschlag von 5 Euro fängt einen Rückgang bis dahin auf“).
* Der Satz beweist: Die Höchstbeitragsgrundlage 2027 liegt unter 231 Euro genau bei Aufwertungszahl ≤ 0,976. Bei 0,976 wird also **nichts aufgefangen**: Es ergibt 230 Euro (Beispiel Z. 139).
* Aufgefangen wird nur der Bereich 0,977 bis 0,997. Dort sänke die Höchstbeitragsgrundlage nach der alten Regel (`hbgFolgejahr_231_sinkt_gdw`), mit Zuschlag bleibt sie bei 231 Euro. Gegenbeispiel: 0,980 ergibt nach alter Regel 226 Euro, mit Zuschlag 231 Euro.
* Vorschlag: „Der Zuschlag hält die Höchstbeitragsgrundlage 2027 bei Aufwertungszahlen von 0,977 bis 0,997 auf 231 Euro (ohne Zuschlag sänke sie dort); erst bei höchstens 0,976 liegt sie unter 231 Euro.“

### Klasse 3 (überzogen / nicht als Lesart gekennzeichnet)

**F2. Abrundung der Beiträge fehlt unter den „Lesarten dieses Moduls“.**
* Kopf Z. 28 bis 31 nennt vier Lesarten (kaufmännische Rundung der HBG, Parameter Aufwertungszahl, nur laufendes Entgelt, Summe gedeckelter Grundlagen). Die Abrundung der Beiträge auf Cent (`Beitragsgrundlage.beitrag`, dort „Annahme, der Normtext regelt die Rundung nicht“) steht dort nicht. Unter „Nicht modelliert“ (Z. 78 f.) geht es nur um die Rundung der Höchstbeitragsgrundlage.
* Betroffen: `hoechstbeitrag_pv_2026` (Z. 295 bis 304), Befund Z. 67 bis 70 und `frage_hoechstbeitrag`. 71 032,5 Cent wird zu 710,32 Euro. Bei kaufmännischer oder Aufrundung wären es 710,33 beziehungsweise 869,72 Euro. Die Eurobeträge sind damit eine Lesart, im Befund stehen sie ohne diesen Hinweis („beträgt dieser Höchstbeitrag 710,32 Euro“). Auch `rundung_hoechstens_ein_cent` gilt nur unter dieser Lesart.
* Vorschlag: Fünfte Lesart in den Kopf („Beiträge werden je Teil auf Cent abgerundet“) und im Befund „2026 beträgt dieser Höchstbeitrag im Modell“. Dazu in `frage_hoechstbeitrag` die Antwort um „(abgerundet, Lesart)“ ergänzen (steht dort schon „abgerundet“, aber ohne Lesart-Hinweis).

**F3. Quelle der 231 Euro in `frage_hoechstbeitrag`.**
* `Fragen/BeitragsgrundlageAllaussagen.lean` Z. 17: „(30 mal 231 Euro, § 45 Abs 1 ASVG)“. Der Betrag 231 Euro kommt aus § 108 Abs 3 ASVG (Fortschreibung, Kundmachung für 2026), § 45 Abs 1 liefert nur die Deckelung und die 30 Tage. Besser: „§ 45 Abs 1 und § 108 Abs 3 ASVG, Höchstbeitragsgrundlage 2026“.

### Klasse 4 (Prosa)

**F4.** `hbgFolgejahr_monoton` (Z. 90): Docstring beginnt „Gleichung:“, der Satz ist eine Monotonie (Ungleichung). Streichen.

**F5.** `hbgFolgejahr_231_sinkt_gdw` (Z. 120 bis 123): Die Voraussetzung `az ≤ 1000` ist für die Aussage nicht nötig (oberhalb ist beide Seiten falsch) und wirkt, als stünde die Grenze 0,997 nur dort. Nur Unschärfe, entweder weglassen oder im Docstring als bloße Einschränkung nennen.

**F6.** Kopf Z. 35 bis 36: „Zwei Rechtssätze stützen Lesarten dieses Moduls“. Beide stützen laut eigener Beschreibung den Gesetzeswortlaut (Abs 2 Satz 1, 30 Tage), nicht eine Lesart. Die Lesart „Summe der je Beschäftigung gedeckelten Grundlagen“ folgt eher aus dem Wortlaut als aus einer Auslegung. Formulierung: „bestätigen den Wortlaut“. Die Zitate selbst konnten ohne RIS nicht geprüft werden; das erste Zitat ist ein zusammengesetztes Fragment (zwei Anführungsstücke hintereinander), das beim Zitate-Gate auffallen kann. Das Zitat zu 2011/09/0207 sollte gegen den Rechtssatz-Zwischenspeicher laufen (`tools/hinweise.py`).

**F7.** Kopf Z. 6: „ab 1. Jänner 2027 `NOR40279633`“. Das Zitat der Fassung ab 2027 enthält im Original wohl das Tippfehlerwort „Höchstbeitragsbeitragsgrundlage“ (Z. 23); sinnvoll mit „[sic]“ zu kennzeichnen, falls dies im RIS so steht.

## Zu den Prüffragen des Auftrags

1. Richtung, Schwellen 0,976 / 0,997, +1/+2 und alle Beträge stimmen mit den Sätzen überein, bis auf F1.
2. Lesarten: kaufmännische Rundung, Parameter, nur laufendes Entgelt, Summe gedeckelter Grundlagen sind gekennzeichnet. Die Abrundung der Beiträge ist es nicht (F2).
3. Rechtsprechung: nur sinngemäß prüfbar. Zuordnung X03 zu § 45 Abs 2 und X02 zu 30 Tagen ist stimmig mit den Verwendungsstellen; Einordnung als Quelle statt Rechtsprechungssatz ist richtig (F6 nur Wortwahl).
4. Fragen: Antworten und Annahmen korrekt, gemischte Ja/Nein; F3 zur Fundstelle.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Befund und Docstring zu `hbg2027_unter_231_gdw` umformuliert: Der Zuschlag hält 231 Euro bei 0,977 bis 0,997; unter 231 Euro erst ab höchstens 0,976. |
| F2 | Abrundung der Beiträge als Lesart in den Kopf; Befund und `frage_hoechstbeitrag` nennen „Lesart“. |
| F3 | `frage_hoechstbeitrag` nennt § 45 Abs 1 und § 108 Abs 3 ASVG. |
| F4 | „Gleichung:“ gestrichen. |
| F5 | Belassen: `hbgFolgejahr_231_sinkt_gdw` behält `az ≤ 1000` (der Satz ist als Aussage für Aufwertungszahlen bis 1,000 gedacht; der allgemeine Fall steht in `hbgFolgejahr_sinkt_gdw`). |
| F6 | „bestätigen den Wortlaut“; die Fragment-Zitate der Rechtssätze sind wörtlich aus der RIS-Abfrage, `zitate.py` meldet sie als Gerichtszitate (Fehlalarm). |
| F7 | Der Tippfehler steht so im RIS-Text (im Kopf von `ASVG.Beitragsgrundlage` unverändert zitiert); kein Eingriff. |
