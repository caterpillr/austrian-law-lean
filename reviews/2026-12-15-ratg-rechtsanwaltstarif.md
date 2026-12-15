# Semantisches Review: RATG § 10 Z 1 und Z 1a (`AustrianLawLean/RATG/Tarif.lean`, `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`)

Geprüfte Dateien:
* `AustrianLawLean/RATG/Tarif.lean`
* `AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`

Geprüfte Quellen:
* RIS-Normtexte: `NOR40273751` (§ 10 RATG, gültig 01.01.2026–31.12.2033), `NOR40273752` (§ 26a RATG), `NOR40258438` (§ 10 RATG, gültig 01.01.2024–31.12.2025), `R2-1-par10-geltend.html.txt`, `R2-2-par26a-geltend.html.txt`, `R2-3-par10-vor-112-2025.html.txt`, `R2-4-bgbl-112-2025.html.txt`, `R3-par3.html.txt` (§ 3 RATG, `NOR40237056`).
* RIS-Judikatur: VfGH G129/2026 ua vom 07.10.2026 (`5r-vfgh-g129-2026-rechtssatz.html.txt`, `5-vfgh-g129-2026-text.html.txt`), OGH 4 Ob 158/25a (`6-1r-ogh-4Ob158_25a-rechtssatz.html.txt`), Trefferlisten `6-ogh-ratg-liste.html.txt` und `7-ogh-suchwort-liste.html.txt`.

## Überblick der Prüfpunkte 1–7

1. **Wortlaut der Gesetzeszitate (`AustrianLawLean/RATG/Tarif.lean`, Zeilen 6–18):** Die zitierten Normtexte zu § 10 Z 1, § 10 Z 1a, § 10 Z 1 aF (`NOR40258438`), § 26a Abs 8 Z 1 und Z 2 sowie § 3 RATG (`NOR40237056`), die NOR-Nummern und das Kundmachungsdatum von BGBl. I Nr. 112/2025 (29.12.2025) stimmen mit den RIS-Texten überein (in § 10 Z 1a wurde lediglich der Formatierungspunkt `.` der RIS-Aufbereitung vor „mit 40 Euro;“ weggelassen, wie auch im VfGH-Erkenntnis).
2. **Lesart „noch vor einer Erörterung“ für alle drei Erledigungen (`Tarif.lean`, Zeilen 38, 64):** Im Dateikopf unter `## Annahmen und Lesarten` sowie am Feld `Stoerungsklage.fruehesEnde` zutreffend als grammatische Lesart gekennzeichnet und im Modell konsistent umgesetzt. Kleiner Mangel in `## Befunde` (Zeile 30): siehe Klasse 4.
3. **Lesart zur Eigentumsstörung unter Z 1a (`Tarif.lean`, Zeilen 32, 39, 116–117):** Korrekt am Wortlaut („Klagen … mit einem … Rechtsschutzziel“) und an VfGH G129/2026 ua (Rz 26, 31) als Lesart ausgewiesen; die Modellierung `bewertung ⟨false, true, true⟩ = some 4000` passt dazu.
4. **Zeitgrenzen § 26a Abs 8 Z 1 und Z 2 (`Tarif.lean`, Zeilen 34, 41, 77–79, 100–103):** `fassung112Anwendbar` übersetzt „nach dem 31. Dezember 2025 und vor dem 1. Jänner 2031“ exakt mit striktem `Datum.lt`, die Grenzen sind in `fassung112_grenzen` beidseitig abgesichert. Das Verhältnis zu Z 2 (Außerkrafttreten mit Ablauf des 31.12.2033) wird ehrlich offen gelassen; das Modell behauptet nicht mehr als der Wortlaut hergibt.
5. **VfGH G129/2026 ua (`Tarif.lean`, Zeile 24):** Geschäftszahl, Entscheidungsdatum (07.10.2026), ECLI, Dokumentnummer `JFR_20261007_26G00129_01`, wörtliches Zitat des ersten Satzes des Rechtssatzes und die inhaltliche Zusammenfassung stimmen mit dem RIS überein und gehen nicht über das Erkenntnis hinaus. Fehlerhafte Fundstellenangabe „Ziffer 115“: siehe Klasse 4.
6. **Sätze und Beispiele (`Tarif.lean`, Zeilen 83–120):** `z1a_nur_mit_kfz_und_fruehem_ende`, `sonst_nicht_bewertet`, `drei_ausgaenge_erreicht` und `fassung112_grenzen` beweisen genau das, was ihre Docstrings aussagen; die fünf `example`-Blöcke erreichen alle drei Ausgänge (`some 4000`, `some 80000`, `none`). Bei `kfz_streitig_bleibt_800` fehlt im Docstring (und in `## Befunde`, Zeile 31) jedoch die Voraussetzung `besitzstoerung = true`: siehe Klasse 3.
7. **Fragen (`AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`):** `frage_nach_2030` stimmt mit Antwort und Beweis überein. Bei `frage_anerkenntnis_fruh` und `frage_streitig_800` fehlt im Fragetext die Festlegung auf eine Besitzstörungsklage, obwohl der Beweis `besitzstoerung := true` voraussetzt: siehe Klasse 3.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/RATG/Tarif.lean`, Zeilen 31 und 87–89 (`kfz_streitig_bleibt_800`) — fehlende Hypothese `besitzstoerung = true` in Prosa und Docstring**
   * **Behauptung im Docstring / Befund:**
     * `## Befunde` (Zeile 31): „Ein Kraftfahrzeug-Fall, der streitig bleibt oder erst nach der Erörterung endet, behält den Betrag 800 €: die Bedingung des Frühendes ist Teil des Tatbestands (`kfz_streitig_bleibt_800`).“
     * Docstring von `kfz_streitig_bleibt_800` (Zeile 87): „§ 10 Z 1: Eine Kraftfahrzeug-Störung ohne frühes Ende bleibt bei 800 €; ohne Kraftfahrzeug bleibt es bei 800 €, unabhängig vom Ende.“
   * **Tatsächliche Aussage im Lean-Code:**
     `∀ d : Bool, bewertung ⟨true, true, false⟩ = some 80000 ∧ bewertung ⟨true, false, d⟩ = some 80000`
     Der Satz fixiert im ersten Feld `besitzstoerung := true` (Besitzstörungsklage). Weder der Befund noch der Docstring nennen diese wesentliche Voraussetzung.
   * **Gegenbeispiel:** Für eine Eigentumsstörungsklage ohne Besitzstörung (`besitzstoerung = false`), die das Modul selbst unter Z 1a ausdrücklich als Kraftfahrzeug-Fall kennt (Zeile 32, 39, 117), liefert das Modell bei streitigem Verlauf `bewertung ⟨false, true, false⟩ = none` (nicht `some 80000`), und ohne Kraftfahrzeug `bewertung ⟨false, false, d⟩ = none` (nicht `some 80000`). Auch rechtlich gilt bei bestrittenen Eigentumsfreiheitsklagen nicht § 10 Z 1 RATG (800 €), sondern der sonst maßgebliche Streitwert (vgl. VfGH G129/2026 ua, Rz 31).

2. **`AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`, Zeilen 15–28 (`frage_anerkenntnis_fruh`, `frage_streitig_800`) — stillschweigende Annahme `besitzstoerung := true` im Beweis**
   * **Behauptung im Fragetext / in der Antwort:**
     * `frage_anerkenntnis_fruh` (Zeilen 15–19): „Ein Nachbar parkt mit seinem Auto dauernd auf meiner Einfahrt. Ich klage auf Unterlassung. Er erkennt in der ersten Tagsatzung sofort an …“ — Antwort: „… mit einem Anerkenntnisurteil endet.“
     * `frage_streitig_800` (Zeilen 24–26): „Wie vorher, aber der Nachbar bestreitet die Störung, und der Fall wird erörtert. Bleibt es bei 40 Euro?“ — Antwort: „Nein, dann gilt die Besitzstörung nach § 10 Z 1 RATG mit 800 Euro, weil das Frühende fehlt.“
   * **Tatsächliche Aussage im Lean-Code:** Beide Sätze setzen `besitzstoerung := true` (`bewertung ⟨true, true, true⟩ = some 4000` bzw. `bewertung ⟨true, true, false⟩ = some 80000`), obwohl die Ausgangsfrage nur eine Klage „auf Unterlassung“ nennt und die erste Antwort sogar von einem „Anerkenntnisurteil“ spricht (was auf eine petitorische Eigentumsfreiheitsklage hindeutet, während Besitzstörungsklagen nach § 459 ZPO durch Endbeschluss erledigt werden).
   * **Gegenbeispiel:** Handelt es sich um eine (petitorische) Unterlassungsklage (`besitzstoerung := false`), bleibt zwar `bewertung ⟨false, true, true⟩ = some 4000`, aber im streitigen Fall von `frage_streitig_800` ergibt das Modell `bewertung ⟨false, true, false⟩ = none` und nicht `some 80000` (800 €). Im Sachverhalt von `frage_anerkenntnis_fruh` müsste daher ausdrücklich eine Besitzstörungsklage (mit Anerkenntnisendbeschluss) zugrunde gelegt werden, wenn `frage_streitig_800` mit „Wie vorher“ auf 800 € nach § 10 Z 1 RATG schließt.

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/RATG/Tarif.lean`, Zeile 24 (`## Rechtsprechung`) — nicht existierende „Ziffer 115“ im VfGH-Erkenntnis**
   * **Behauptung im Dateikopf:** „(Rechtssatz und Begründung, Ziffer 115 der Fundstelle)“ zu VfGH G129/2026 ua (7. Oktober 2026). Außerdem wird die RIS-Normangabe mit Leerzeichen als „RechtsanwaltstarifG § 10 Z1a“ zitiert.
   * **Tatsächliche Fundstelle im RIS:** Der Entscheidungstext (`JFT_20261007_26G00129_00`, `5-vfgh-g129-2026-text.html.txt`) hat nur die Randziffern **1 bis 41**; es gibt keine Ziffer 115. Die Sachlichkeitsprüfung der Beschränkung auf Kraftfahrzeuge und unstrittige Fälle steht in Abschnitt **IV.2.4.3, Rz 30–32**, sowie im Rechtssatz `JFR_20261007_26G00129_01`. „115“ ist erkennbar die Zeilennummer der lokal gespeicherten RIS-Textdatei (`5r-vfgh-g129-2026-rechtssatz.html.txt`, Beginn des Rechtssatzes, bzw. `5-vfgh-g129-2026-text.html.txt`, Leitsatz). Das Normfeld im RIS lautet ohne Leerzeichen `RechtsanwaltstarifG §10 Z1a`.

2. **`AustrianLawLean/RATG/Tarif.lean`, Zeile 30 (`## Befunde`) — unvollständige Aufzählung der Erledigungsarten des § 10 Z 1a RATG**
   * **Behauptung im Befund:** „außer die Störung erfolgt mittels Kraftfahrzeugs und es kommt in der ersten Tagsatzung noch vor der Erörterung zu einem Versäumungs-, Anerkenntnisurteil oder Vergleich.“
   * **Tatsächlicher Wortlaut / Modell:** § 10 Z 1a RATG (und ebenso Zeile 14, Zeile 38 sowie `Stoerungsklage.fruehesEnde` in Zeile 64) nennt neben dem Versäumungs- oder Anerkenntnisurteil und dem Vergleich ausdrücklich auch den **Versäumungs- oder Anerkenntnisendbeschluss**, der gerade für Besitzstörungsklagen die einschlägige Erledigungsform ist.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 2, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 3.1: `kfz_streitig_bleibt_800` ohne Voraussetzung `besitzstoerung = true` in Docstring und Befund | Docstring und Befund nennen die Besitzstörungsklage; Beweis unverändert (`AustrianLawLean/RATG/Tarif.lean`) |
| Klasse 3.2: `frage_anerkenntnis_fruh` und `frage_streitig_800` ohne Festlegung auf Besitzstörung | Fragetext nennt die Besitzstörungsklage; Antwort nennt Anerkenntnisendbeschluss (`AustrianLawLean/Fragen/Rechtsanwaltstarif.lean`) |
| Klasse 4.1: „Ziffer 115“ im VfGH-Kopf | Angabe entfernt; die Begründung wird ohne Randziffer zitiert (`AustrianLawLean/RATG/Tarif.lean`) |
| Klasse 4.2: Befund ohne Endbeschluss in Z 1a | Befund nennt Versäumungs- oder Anerkenntnisurteil, Endbeschluss und Vergleich |

Ohne Änderung blieben die Funde Klasse 1 und 2 (keine) sowie die Lesarten (grammatische Lesart „noch vor einer Erörterung“, Eigentumsstörung unter Z 1a), die der Review bestätigt hat.
