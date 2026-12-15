# Semantische Prüfung: `LandesAbg/WindkraftAllaussagen.lean` und `Fragen/Windkraftabgabe.lean`

Geprüfte Dateien:
* `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`
* `AustrianLawLean/Fragen/Windkraftabgabe.lean`

Gegen den RIS-Cache geprüft:
* `sources/LBG40027529.txt` (Bgld. RPG 2019 § 22e, Fassung ab 20. 12. 2024)
* `sources/LBG40029567.txt` (Verordnung zur Bemessungsgrundlage § 2, LGBl. Nr. 58/2026)
* `sources/LBG40029568.txt` (Verordnung zur Bemessungsgrundlage § 3, LGBl. Nr. 58/2026)

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

### 1. Monotonierichtung von `staffel_monoton` in Kopf und Docstring verdreht
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeilen 17 und 55–57
* **Bezeichner:** `staffel_monoton`
* **Behauptung in der Prosa:**
  * Kopf (`## Was bewiesen ist`, Zeile 17): „Sie **steigt** mit dem Jahr der Abgabenpflicht **nie** (`staffel_monoton`)“
  * Docstring (Zeile 55): „Die Staffel **steigt** mit dem Jahr der Abgabenpflicht **nie** (ab dem ersten Jahr).“
* **Tatsächliche Aussage im Lean-Code (Zeilen 56–57):**
  ```lean
  theorem staffel_monoton (a : Anlage) {j j' : Nat} (h1 : 1 ≤ j) (h : j ≤ j') :
      ∃ x y, staffelCentJeMW a j = some x ∧ staffelCentJeMW a j' = some y ∧ x ≤ y
  ```
  Für `j ≤ j'` gilt `x ≤ y`: Die Staffel ist schwach monoton **steigend**, sie **sinkt/fällt nie** — genau das Gegenteil der Prosa.
* **Gegenbeispiel zur Prosa:** Windkraft im 1. Jahr (`800` Euro = `80000` Cent) gegenüber dem 2. Jahr (`1 350` Euro = `135000` Cent): `80000 < 135000`, die Staffel steigt ausdrücklich (von 800 bis 3 000 Euro bzw. bei Photovoltaik von 700 bis 1 400 Euro).

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 2. Teilungssätze gelten nur für Neuanlagen (`.neu`), Prosa spricht von „jeder Anlage“
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeilen 25, 38, 268–270 und 283–285
* **Bezeichner:** `verteilung_2025_ganze_megawatt`, `land_mehr_als_gemeinde`
* **Behauptung in der Prosa:**
  * Kopf (`## Was bewiesen ist`, Zeile 25): „Für jede ganze Zahl von Megawatt erhält die Gemeinde genau 1 500 Euro (Windkraft) oder 700 Euro (Photovoltaik) je Megawatt und das Land den Rest (`verteilung_2025_ganze_megawatt`); das Land bekommt dann für **jede Anlage** ab einem Megawatt mehr als die Gemeinde (`land_mehr_als_gemeinde`).“
  * `## Befunde` (Zeile 38): „Das Land bekommt von jedem ganzen Megawatt mehr als die Gemeinde (`land_mehr_als_gemeinde`)“ (nur im Klammerzusatz steht `Windkraft.verteilung_neuanlage`).
  * Docstring `land_mehr_als_gemeinde` (Zeile 283): „In den gelesenen Jahren (2025) bekommt das Land bei **jeder Anlage** ab einem Megawatt mehr als die Gemeinde (ganze Megawatt).“
* **Tatsächliche Aussage im Lean-Code:** Beide Sätze fixieren `g = .neu` (`verteilung .wind .neu 2025 (1000 * mw)` bzw. `verteilung a .neu 2025 (1000 * mw)`).
* **Begründung / Gegenbeispiel:** Nach § 22e Abs 2 Bgld. RPG 2019 (`LBG40027529`) gelten für vor LGBl. Nr. 42/2022 genehmigte und fertiggestellte Altanlagen andere, über vier Jahre schrittweise steigende Gemeindebeträge (400 bis 1 500 Euro/MW bei Windkraft, 350 bis 700 Euro/MW bei Photovoltaik). Die behauptete pauschale Aussage für „jede Anlage“ bzw. ohne Beschränkung auf Neuanlagen ist durch die Sätze nicht gedeckt.

### 3. `frage_gemeinde_land` verschweigt die Einschränkung auf Neuanlagen (`.neu`)
* **Datei / Zeilen:** `AustrianLawLean/Fragen/Windkraftabgabe.lean`, Zeilen 34–39
* **Bezeichner:** `frage_gemeinde_land`
* **Behauptung in der Prosa:** Frage („für ein ganzes Megawatt Windkraft 2025“) und Antwort („Die Gemeinde bekommt genau 1 500 Euro je Megawatt, das Land den Rest von 2 598,30 Euro; bei Photovoltaik 700 gegen 1 212,54 Euro“) nennen nicht, dass diese Beträge und der Beweis nur für **Neuanlagen** (`.neu`) gelten.
* **Tatsächliche Aussage im Lean-Code (Zeilen 37–39):**
  ```lean
  (∀ (a : Anlage) (mw : Nat), 1 ≤ mw → ∃ gem land, verteilung a .neu 2025 (1000 * mw) = .geteilt gem land ∧ gem < land) ∧
  verteilung .wind .neu 2025 3000 = .geteilt 450000 779490
  ```
* **Begründung:** Für Altanlagen in den Jahren 1 bis 4 der Abgabenpflicht treffen weder 1 500/700 Euro Gemeindeanteil noch 2 598,30/1 212,54 Euro Landesanteil zu (§ 22e Abs 2 Bgld. RPG 2019). Zudem beweist `frage_gemeinde_land` selbst nur `gem < land` und das 3-MW-Windkraft-Beispiel; die in der Antwort genannten exakten Einzelbeträge je Megawatt für Windkraft und Photovoltaik werden erst über `WindkraftAllaussagen.verteilung_2025_ganze_megawatt` getragen.

---

## Klasse 4 — Kleinere Unschärfen

### 4. Uneinheitliche Kennzeichnung der Lesarten zu Abs 2 und Abs 4 sowie Plural „In den gelesenen Jahren (2025)“
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeilen 25, 267, 283, 293, 300 und 308
* **Bezeichner:** `verteilung_2025_ganze_megawatt`, `land_mehr_als_gemeinde`, `erstfaelligkeit_drei_monate`, `erstfaelligkeit_monoton`, `erstfaelligkeit_folgejahr_gdw`
* **Befund:**
  * Die Lesart zu § 22e Abs 2 (Gemeindebeträge gelten ohne weitere Verordnung) ist in `## Befunde` (Zeile 38) und in `Fragen/Windkraftabgabe.lean` (Zeile 35) als Lesart gekennzeichnet, fehlt aber im Kopfabschnitt `## Was bewiesen ist` (Zeile 25 — anders als bei Abs 5 in Zeile 21 und Abs 4 in Zeile 26) sowie in den Docstrings von `verteilung_2025_ganze_megawatt` (Zeile 267) und `land_mehr_als_gemeinde` (Zeile 283).
  * Die Lesart zu § 22e Abs 4 („Ende des dritten Folgemonats“) steht im Kopf (Zeile 26) und in `Fragen/Windkraftabgabe.lean` (Zeile 43), aber nicht in den Docstrings der drei Fälligkeitssätze (Zeilen 293, 300, 308).
  * Zeile 283 schreibt „In den gelesenen Jahren (2025)“ im Plural, obwohl für Windkraft auch 2023 und 2024 gelesen (dort aber nicht geteilt modelliert) sind.

### 5. Abgeschwächte Rundungsschranke („höchstens ein Cent“ statt „weniger als ein Cent“)
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeilen 19, 112–116 und 233–235
* **Bezeichner:** `betrag_abgerundet`, `jahresabgabe_abgerundet`
* **Befund:** Beide Sätze beweisen eine strikte obere Schranke (`s * (10000 + bp) < 10000 * (c + 1)` bzw. `kw * c < 1000 * (x + 1)`), also eine Abweichung von **weniger als einem Cent** (Grenze exklusiv). Zeile 24 gibt dies zutreffend wieder („um weniger als einen Cent“), während die Zeilen 19, 112 und 233 abgeschwächt „höchstens ein Cent darunter“ formulieren.

### 6. „nur vier Beträge je Megawatt“ ohne Einschränkung auf Neuanlagen
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeile 37 (`betrag_gelesen_gdw`); `AustrianLawLean/Fragen/Windkraftabgabe.lean`, Zeilen 26 und 30 (`frage_betrag_2026`)
* **Befund:** `betrag_gelesen_gdw` (Zeile 195) und `frage_betrag_2026` (Zeile 30) gelten dem Typ nach nur für `.neu`. Während Zeile 22 und Zeile 193 in `WindkraftAllaussagen.lean` ausdrücklich „Für eine Neuanlage“ einschränken, verkürzt `## Befunde` (Zeile 37) auf „Das Modell liest nur vier Beträge je Megawatt“. Durch die Staffelstufen der Altanlagen kennt `centJeMW` jedoch weitere abweichende Euro-je-MW-Beträge (etwa 1 844,23 Euro im 2. Jahr Windkraft 2025).

### 7. Fehlender strenger Satz für `centJeMW` vor dem 5. Jahr und Rundungshinweis im Beispiel
* **Datei / Zeilen:** `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean`, Zeilen 35 und 107
* **Bezeichner:** `staffel_scharf`, `bestand_nie_mehr_als_neu`
* **Befund:**
  * Die fettgedruckte Überschrift in `## Befunde` (Zeile 35) behauptet „Die Altanlage holt die Neuanlage am Anfang des fünften Jahres ein, nie früher (`staffel_scharf`, `bestand_ab_fuenf_gleich_neu`)“. Die strenge Ungleichung „nie früher“ ist aber nur für die Staffel vor der Erhöhung (`staffel_scharf`) bewiesen, nicht für den erhöhten Betrag `centJeMW` (`bestand_nie_mehr_als_neu` zeigt `x ≤ y`; bei `jahresabgabe` mit `kw = 0` gilt ohnehin `0 = 0`). Der Folgesatz in Zeile 35 relativiert dies bereits ehrlich, ein eigener Satz für `centJeMW` in den Jahren 1 bis 4 fehlt.
  * Im Beispiel zu `bestand_nie_mehr_als_neu` (Zeile 107) heißt es „1 350 Euro mal 1,3661, also 1 844,23 Euro“ ohne den Hinweis auf Abrundung (exakt sind es `1 844,235` Euro, abgerundet `1 844,23` Euro).

---

## Geprüft und ohne Beanstandung

* **Wortlaut der Zitate gegen RIS-Cache:** Alle wörtlichen Zitate in `AustrianLawLean/LandesAbg/WindkraftAllaussagen.lean` (Zeilen 11–13) stimmen wortgleich mit `LBG40027529.txt` (§ 22e Abs 2, 3, 4, 6) und `LBG40029567.txt` (Verordnung § 2 Abs 2, 3) überein.
* **Zahlenbeispiele und Rundungen:** Alle nachgerechneten Beispiele stimmen rechnerisch (inkl. Abrundung auf ganze Cent): Windkraft 2025 Neuanlage `4 098,30` Euro/MW, 2. Jahr `1 844,23` Euro/MW (exakt `1 844,235`), 3. Jahr 2 000 kW `5 191,18` Euro (gegen `8 196,60` Euro), 15 MW `61 474,50` Euro, 3 MW Teilung `4 500,00` Euro Gemeinde / `7 794,90` Euro Land; Photovoltaik 2025 `1 912,54` Euro/MW (exakt), 2 000 kW `3 825,08` Euro, 3 000 kW `+ 1 912,54` Euro, Teilung `700,00` / `1 212,54` Euro; Fälligkeit September 2025 → Dezember 2025, Oktober 2025 → Jänner 2026.
* **Übrige Sätze und Fragen:** `staffel_scharf`, `bestand_ab_fuenf_gleich_neu`, `bestand_nie_mehr_als_neu`, `betrag_nicht_unter_grundbetrag`, `erhoehung_mindestens`, `erhoehung_gelesen_gdw`, `neu_ueber_hoechstbetrag` (Lesart zu Abs 5 sauber als Lesart und Issue #122 ausgewiesen), `jahresabgabe_ganze_megawatt`, `jahresabgabe_je_megawatt`, `jahresabgabe_bestand_le_neu`, `erstfaelligkeit_drei_monate`, `erstfaelligkeit_monoton`, `erstfaelligkeit_folgejahr_gdw`, `schuldner_frueherer_gdw`, `schuldner_sonst` sowie `frage_altanlage_nie_mehr`, `frage_betrag_2026` (ehrliche Lücke für 2026 statt „unverändert“-Annahme) und `frage_erste_faelligkeit` sind in Richtung, Grenzwerten und „genau dann“-Aussagen korrekt.

Funde: Klasse 1: 1, Klasse 2: 0, Klasse 3: 2, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Monotonierichtung) | Kopf und Docstring von `staffel_monoton`: „sinkt nie“. |
| 2 (Teilung nur Neuanlagen) | Kopf, Befund und Docstrings von `verteilung_2025_ganze_megawatt`, `land_mehr_als_gemeinde` auf „Neuanlage“ und Lesart eingeschränkt. |
| 3 (`frage_gemeinde_land`) | Frage und Antwort nennen Neuanlage, Altanlagen nicht modelliert, Lesart. |
| 4 (Lesarten uneinheitlich) | Lesart in Docstrings der Fälligkeits- und Teilungssätze ergänzt; „gelesenen Jahren“ durch das einzige Jahr 2025 ersetzt. |
| 5 (Rundungsschranke) | „weniger als einen Cent“. |
| 6 („vier Beträge“) | Befund und Frage auf Neuanlagen eingeschränkt. |
| 7 (Befundüberschrift, Beispiel) | Überschrift auf `bestand_ab_fuenf_gleich_neu` gestützt, Staffelstufe getrennt genannt; Beispiel nennt exakt 1 844,235 und Abrundung. |
