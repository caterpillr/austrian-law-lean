# Semantische Prüfung: Paket zum Wiener Wohnbauförderungs- und Wohnhaussanierungsgesetz (WWFSG)

Geprüfte Dateien:
* `AustrianLawLean/WWFSG/Beguenstigte.lean` (§ 11 WWFSG)
* `AustrianLawLean/WWFSG/Eigenmittelersatz.lean` (§§ 17 bis 19 WWFSG)
* `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean` (§ 69, § 17 Abs 5 Satz 2, § 18 Abs 4 WWFSG)
* `AustrianLawLean/Fragen/Wohnbaufoerderung.lean`
* `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`
* sowie die dazugehörigen Einträge in `site/befunde.md`, `site/module.md` und `stand.json`.

## Gesamtbild

Die Grundstruktur des Pakets ist sauber: Die gesetzlichen Zahlenwerte (25 500 / 38 000 / 43 000 / 48 000 / 2 800 Euro; 140 und 160 vH; 50, 70, 85, 100 m² und +15 m²; 25 Jahre; 5 und 15 Jahre; 8 Wochen = 56 Tage; 6 Monate; 4 vH; 1 vH je Jahr) stimmen im Lean-Code mit den zitierten Bestimmungen überein, die Ergebnistypen sind ehrlich (`Wertung` ohne Default, `Ergebnis.nichtAnwendbar` bei Geschäftsräumen, `Anspruch.keinNachAbs2` statt `0` bei WGG-Anwendung), Feststehendes schlägt Offenes (`ueber_grenze_schlaegt_offen`, `insolvenz_schliesst_aus`, `faelligkeit_feststehend_schlaegt_offen`), und die zentralen Lesarten (Einzelrundung vs. Summenrundung, Abs 3 auf den aufgewerteten Betrag, „und“/„oder“ in § 11 Abs 5, linearer Abzug und volle Jahre in § 69 Abs 2, Gleichsetzung mit § 17 Abs 5 Satz 2) sind im Wesentlichen transparent ausgewiesen. Die Zahlen in `AustrianLawLean/Fragen/Wohnbaufoerderung.lean` und `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean` sind rechnerisch richtig.

Im Detail ergeben sich jedoch ein kritischer Richtungsfehler im Docstring (Klasse 1), drei direkte sachliche Widersprüche (Klasse 2, darunter eine falsche Formel im Docstring sowie vertauschte Gläubiger-/Schuldnerrollen bei § 69 Abs 3), vier Lücken bei Reichweite, Ausnahmen und Judikatur (Klasse 3) sowie sechs kleinere Unschärfen (Klasse 4).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

### 1. `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, Zeilen 142–144, `rueckzahlung_fallend`
* **Behauptung im Docstring:** „Mit jedem weiteren Jahr sinkt die Rückzahlung nicht unter die des früheren; sie wird nie größer.“
* **Tatsächliche Aussage im Lean-Code:** `theorem rueckzahlung_fallend (b j j' : Nat) (h : j ≤ j') : rueckzahlung b j' ≤ rueckzahlung b j`
* **Begründung:** Der erste Halbsatz („sinkt die Rückzahlung nicht unter die des früheren“) beschreibt die Gegenrichtung `rueckzahlung b j ≤ rueckzahlung b j'` und widerspricht sowohl dem bewiesenen Satz als auch dem unmittelbar folgenden zweiten Halbsatz („sie wird nie größer“).
* **Gegenbeispiel:** Bei `b = 2 000 000` (20 000 €), `j = 0` und `j' = 12` ist `rueckzahlung 2000000 12 = 1 760 000 < 2 000 000 = rueckzahlung 2000000 0`. Die Rückzahlung sinkt also sehr wohl unter die des früheren Jahres; richtig ist: Sie *steigt* nie über die des früheren Jahres.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2. `AustrianLawLean/WWFSG/Beguenstigte.lean`, Zeilen 115–120, `rundeZehnEuro`
* **Behauptung im Docstring (Z. 116):** `` `⌊(betrag · zaehler / nenner + 1 000) / 2 000⌋ · 1 000`, geschrieben ohne Bruch ``
* **Tatsächliche Aussage im Lean-Code (Z. 119–120):** `(2 * betrag * zaehler + 1000 * nenner) / (2000 * nenner) * 1000`
* **Begründung:** In der Formel im Docstring fehlt der Faktor `2` vor `betrag · zaehler / nenner` (korrekt wäre `⌊(betrag · zaehler / nenner + 500) / 1 000⌋ · 1 000` bzw. `⌊(2 · betrag · zaehler / nenner + 1 000) / 2 000⌋ · 1 000`). Die im Docstring angegebene Formel halbiert den aufgewerteten Betrag. Der Lean-Code selbst rechnet korrekt kaufmännisch auf zehn Euro.
* **Gegenbeispiel:** Für `betrag = 2 550 000` (25 500 €), `zaehler = 1`, `nenner = 1` liefert die Docstring-Formel `⌊(2 550 000 + 1 000) / 2 000⌋ · 1 000 = 1 275 000` (12 750 €), der Lean-Code hingegen `2 550 000` (25 500 €).

### 3. `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, Zeile 215, `nachmieterBetrag`
* **Behauptung im Docstring:** „§ 69 Abs 3 WWFSG: Der Betrag, den der nachfolgende Mieter ‚in gleicher Höhe‘ begehren kann: derselbe wie die Rückzahlung.“
* **Tatsächlicher Gesetzeswortlaut (Z. 18–19):** „Der Betrag gemäß Abs. 2 ist binnen 8 Wochen nach Räumung des Mietgegenstandes an den ausscheidenden Mieter auszuzahlen und kann in gleicher Höhe **vom nachfolgenden Mieter** begehrt werden.“
* **Begründung:** Gläubiger und Schuldner sind vertauscht. Nicht der nachfolgende Mieter kann den Betrag begehren, sondern der *Vermieter* kann ihn *vom* nachfolgenden Mieter begehren (wie Z. 37–38, Z. 80 und Z. 218 in derselben Datei zutreffend formulieren).

### 4. `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`, Zeile 34, `## Was der Fall zeigt` (`fall_auszug`)
* **Behauptung in der Prosa:** „Der nachfolgende Mieter kann 17 600 Euro begehren.“
* **Tatsächliche Rechtslage (§ 69 Abs 3 WWFSG):** Der *Vermieter* kann vom nachfolgenden Mieter 17 600 Euro als Finanzierungsbeitrag begehren; der nachfolgende Mieter ist Zahlungspflichtiger, nicht Anspruchsberechtigter.
* **Begründung:** Direkter sachlicher Widerspruch zum Gesetzeswortlaut (Gläubiger und Schuldner vertauscht, parallel zu Fund 3).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile / fehlende Ausnahmen und Normteile

### 5. `AustrianLawLean/WWFSG/Beguenstigte.lean`, Zeilen 30, 270–290 und 304–305, `Zuweisung` / `Zuweisung.ausnahme` / `Antrag`
* **Gesetzeswortlaut im Dateikopf (Z. 30):** § 11 Abs 5 Satz 2 WWFSG: „Die Vergabe der bisherigen Wohnung erfolgt durch die Stadt Wien.“
* **Tatsächliche Modellierung:** `Zuweisung` und `Antrag` erfassen ausschließlich Satz 1 (Zuweisung der neuen Wohnung und Vergleich von Wohnräumen, Wohnnutzfläche und Kostenbelastung pro Quadratmeter). Satz 2 ist weder als Voraussetzung/Rechtsfolge modelliert noch unter `## Nicht modelliert` oder `Lesarten und Annahmen` ausgewiesen.
* **Begründung:** Ein im Dateikopf vollständig zitierter Satz des § 11 Abs 5 fällt ohne Deklaration unter den Tisch.

### 6. `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Zeilen 5–52 und 100–110, Dateikopf und `## Nicht modelliert`
* **Behauptete Reichweite:** „Eigenmittelersatzdarlehen für die geförderte Wiener Wohnung (§§ 17 bis 19 WWFSG)“. Unter `## Nicht modelliert` werden § 17 Abs 5, § 18 Abs 2, § 18 Abs 3 Satz 2, § 19 Abs 2 und § 19a aufgeführt.
* **Befund:** **§ 17 Abs 2 WWFSG** fehlt vollständig — er ist weder zitiert noch modelliert noch unter `## Nicht modelliert` erwähnt. Außerdem enthält das Zitat zu § 18 Abs 1 (Z. 28) eine Auslassung `[…]`, ohne dass deren Inhalt unter `## Nicht modelliert` ausdrücklich abgegrenzt wird.
* **Begründung:** Fehlender Absatz innerhalb der behaupteten Reichweite `§§ 17 bis 19 WWFSG` ohne Ausweis unter `## Nicht modelliert`.

### 7. `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`, Zeilen 13, 31–34 und 82, `fall_auszug`
* **Sachverhalt (Z. 13):** „Sie zahlt der Bauvereinigung 20 000 Euro Finanzierungsbeitrag“
* **Tatsächliche Aussage im Lean-Code (Z. 82):** `Finanzierungsbeitrag.anspruch false 2000000 12 = .betrag 1760000` (setzt `wgg := false`).
* **Begründung:** Nach § 69 Abs 5 WWFSG gelten Abs 2 bis 4 nicht für Förderungswerber, auf die das WGG anzuwenden ist — was bei einer „Bauvereinigung“ in Wien der Regelfall (gemeinnützige Bauvereinigung) ist. Im Fall wird die Annahme, dass das WGG hier *nicht* gilt (`wgg := false`), weder im Sachverhalt noch unter `## Was der Fall zeigt` oder `## Nicht modelliert` offengelegt.

### 8. `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Zeile 69, und `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, Zeilen 49–50, `## Rechtsprechung`
* **Befund:** Beide Module dokumentieren Treffer bei den Landesverwaltungsgerichten (in `Eigenmittelersatz.lean`: „bei den Landesverwaltungsgerichten 16 Treffer (Entscheidungstexte; nicht gelesen)“; in `Finanzierungsbeitrag.lean`: „nur Entscheidungen der Landesverwaltungsgerichte, nicht gelesen“).
* **Begründung:** Ungeprüfte Treffer mit dem Vermerk „nicht gelesen“ sind nach SKILL.md (Prüfachse 1 Punkt 6) ein Fund. Gerade weil beide Module mehrere offene Lesarten tragen (Ende des 25. Jahres, lineare Verminderung, volle Jahre, Rundung, § 17 Abs 5 Satz 2), bleibt unklar, ob die gefundenen LVwG-Entscheidungen einschlägige Aussagen dazu enthalten.

---

## Klasse 4 — Kleinere Unschärfen

### 9. `AustrianLawLean/WWFSG/Beguenstigte.lean`, Zeilen 119–120 und 414–424, `rundeZehnEuro`
* **Befund:** Die Rundungsschwelle der kaufmännischen Rundung auf zehn Euro (5,00 € = 500 Cent) ist nicht beidseitig direkt am Übergangspunkt abgesichert (`grenze_beispiele` und `lesart_summe_unterscheidet_sich` testen Reste von 1,00 €, 3,60 €, 6,00 € und 7,60 €).
* **Vorschlag:** Beidseitigen Randtest ergänzen, z. B. `rundeZehnEuro 1499 1 1 = 1000 ∧ rundeZehnEuro 1500 1 1 = 2000` sowie mit Bruch `rundeZehnEuro 2999 1 2 = 1000 ∧ rundeZehnEuro 3000 1 2 = 2000`.

### 10. `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Zeilen 176–180, `flaeche_beispiele`
* **Befund:** Erstens nennt der Docstring vier Jungfamilien-Werte („mit Jungfamilie 65, 85, 100, 115“), der Satz beweist aber nur drei davon (`angemesseneFlaeche 3 true = 100` fehlt). Zweitens führt der Satz `angemesseneFlaeche 1 true = 65` (Ein-Personen-Haushalt als Jungfamilie) als Beispiel an, obwohl nach dem im Dateikopf (Z. 48–50) zitierten § 2 Z 12 WWFSG eine Jungfamilie stets eine Paar-Haushaltsgemeinschaft oder ein alleinerziehender Elternteil *mit Kindern* ist, also mindestens zwei Personen umfasst.

### 11. `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Zeilen 208–211, `berechnungsgrundlage_untergrenze`
* **Befund:** Satzname (`berechnungsgrundlage_untergrenze`) und Titel („Satz (Untergrenze der Rundung)“) sprechen von einer *Untergrenze*, obwohl die bewiesene Ungleichung `berechnungsgrundlage e a t * t ≤ e * a` eine **Obergrenze** für die abgerundete Berechnungsgrundlage aussagt (im Gegensatz zu `Finanzierungsbeitrag.rueckzahlung_untergrenze`, wo tatsächlich eine Untergrenze bewiesen wird). Der Fließtext des Docstrings („ist höchstens … nie mehr“) ist zutreffend.

### 12. `AustrianLawLean/WWFSG/Finanzierungsbeitrag.lean`, Zeilen 176–180, `rueckzahlung_beispiele`
* **Befund:** Die 100-Jahres-Deckelung in `rueckzahlung` (`min jahre 100`) ist nicht beidseitig am Übergangspunkt abgesichert (`rueckzahlung_beispiele` prüft 0, 12 und 100 Jahre, nicht aber 99 Jahre).
* **Vorschlag:** Ergänzung von `rueckzahlung 2000000 99 = 20000` unmittelbar neben `rueckzahlung 2000000 100 = 0`.

### 13. `AustrianLawLean/Faelle/GefoerderteMietwohnung.lean`, Zeilen 38–39, `## Verwendete Normen`
* **Befund:** `fall_auszug` wendet über `Finanzierungsbeitrag.aufteilen` § 17 Abs 5 Satz 2 und § 18 Abs 4 WWFSG an, doch fehlen beide in `## Verwendete Normen` (dort stehen nur `§ 17 Abs 3 und 4, § 18 Abs 1 und 3`). Umgekehrt wird `§ 2 Z 12` (Jungfamilie) aufgeführt, obwohl im Fall keine Jungfamilie vorliegt (`angemesseneFlaeche 3 false = 85`).

### 14. `AustrianLawLean/WWFSG/Eigenmittelersatz.lean`, Zeilen 97–98 und 365–370, `jahreszinsen` / `jahreszinsen_beispiel`
* **Befund:** Der Docstring von `jahreszinsen` (Z. 366) verweist für „abgerundet auf einen Cent“ auf „Lesart (5)“, doch erwähnt Lesart (5) im Dateikopf (Z. 97–98) die Rundung auf den Cent nicht. Außerdem prüft `jahreszinsen_beispiel` nur einen glatten Betrag (`400000 -> 16000`), keinen nicht aufgehenden Wert (z. B. `jahreszinsen 101 = 4`).

---

Funde: Klasse 1: 1, Klasse 2: 3, Klasse 3: 4, Klasse 4: 6

## Erledigung

Alle Funde wurden gegen Code und Gesetzestext geprüft; jeder war berechtigt. Zusätzlich zur Prüfung der Funde wurde die Rechtsprechungsabfrage ehrlicher beschrieben (siehe Fund 8).

| Nr. | Klasse | Was geschehen ist |
|---|---|---|
| 1 | 1 | Docstring von `rueckzahlung_fallend` (`WWFSG/Finanzierungsbeitrag.lean`) richtig gestellt: „steigt nicht über die des früheren“. Der Satz selbst war richtig. |
| 2 | 2 | Formel im Docstring von `rundeZehnEuro` (`WWFSG/Beguenstigte.lean`) berichtigt (`⌊(betrag · zaehler / nenner + 500) / 1 000⌋ · 1 000` und die bruchfreie Schreibweise des Codes). |
| 3 | 2 | Gläubiger und Schuldner in § 69 Abs 3 richtig gestellt: Der Vermieter kann den Betrag vom nachfolgenden Mieter begehren (Docstring von `nachmieterBetrag`, `nachmieter_gleich`, Kopf und „Nicht modelliert“ in `WWFSG/Finanzierungsbeitrag.lean`). |
| 4 | 2 | Dieselbe Richtigstellung im Fall `Faelle/GefoerderteMietwohnung.lean`. |
| 5 | 3 | § 11 Abs 5 Satz 2 (Vergabe der bisherigen Wohnung) unter „Nicht modelliert“ in `WWFSG/Beguenstigte.lean` ausgewiesen. |
| 6 | 3 | § 17 Abs 2 und § 18 Abs 1 Satz 3 und 4 unter „Nicht modelliert“ in `WWFSG/Eigenmittelersatz.lean` ausgewiesen (Abs 2 ist durch Abs 3 und 4 umgesetzt). |
| 7 | 3 | Im Fall ist der Vermieter ein nicht gemeinnütziger Bauträger; die Annahme `wgg := false` (§ 69 Abs 5) steht im Sachverhalt und unter „Nicht modelliert“. |
| 8 | 3 | Die Landesverwaltungsgerichte: alle 16 Treffer zu „Eigenmittelersatzdarlehen“ nach den Normenzeilen gesichtet, die Stellen zu § 17 Abs 3 und 4 in VGW-241/030/RP06/2053/2017 gelesen (Wohnbeihilfe, § 17 Abs 3 als Maßstab, Hinweis auf VwGH 2010/05/0069); zu „Finanzierungsbeitrag WWFSG“ ein Treffer (VGW-241/070/14242/2015/VOR, Wohnbeihilfe). Keine Aussage zu den modellierten Regeln; die Beschreibung in `WWFSG/Eigenmittelersatz.lean` und `WWFSG/Finanzierungsbeitrag.lean` wurde entsprechend genau gefasst (früher stand dort „nicht gelesen“ und eine nicht gelaufene Suche). |
| 9 | 4 | Satz `runde_zehn_euro_grenze` ergänzt (1 499 und 1 500 Cent, auch mit Bruch). |
| 10 | 4 | `flaeche_beispiele`: Jungfamilien-Werte 85, 100, 115 (zwei bis vier Personen); der Ein-Personen-Wert ist entfallen, der Hinweis auf § 2 Z 12 (mindestens zwei Personen, nicht geprüft) steht im Kopf und im Docstring. |
| 11 | 4 | `berechnungsgrundlage_untergrenze` heißt jetzt `berechnungsgrundlage_obergrenze` (Docstring: Obergrenze durch die Rundung). |
| 12 | 4 | `rueckzahlung 2000000 99 = 20000` in `rueckzahlung_beispiele` ergänzt. |
| 13 | 4 | `## Verwendete Normen` im Fall angepasst (§ 17 Abs 5 Satz 2, § 18 Abs 4, § 69 Abs 5; § 2 Z 12 entfallen). |
| 14 | 4 | Lesart (5) nennt die Rundung auf den Cent; `jahreszinsen_beispiel` prüft auch `jahreszinsen 101 = 4`. |
