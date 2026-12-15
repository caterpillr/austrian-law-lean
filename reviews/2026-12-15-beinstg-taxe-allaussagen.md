# Semantische Prüfung: `BEinstG.TaxeAllaussagen` und neue Fragen in `Fragen.Behinderung`

Gegenstand der Prüfung:
* `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`
* `AustrianLawLean/Fragen/Behinderung.lean` (`frage_taxe_99_auf_100`, `frage_einstellung_ueber_stufe`)

Grundlagen: Normtexte aus `sources/` (§ 1 `NOR12116769`, § 4 `NOR40066768`, § 5 `NOR12096100`, § 7 `NOR12096102`, § 9 `NOR40124735`, Ausgleichstaxe 2026 `NOR40273186`, Gesamtfassung BEinstG).

## Gesamtbild zu den fünf Prüfpunkten

1. **Übereinstimmung Prosa ↔ Lean-Satz:** Alle Ungleichungsrichtungen (`≤`, `<`, `↔`) und Jahresbereiche in den Theoremen von `TaxeAllaussagen.lean` sind korrekt und stimmen mit dem jeweiligen Satz überein (kein Klasse-1-Fund). Ein direkter Rechenfehler findet sich im Docstring des Beispiels zu `taxe_ohne_behinderte_monoton` (`7 680` statt `8 192 Euro`, Klasse 2); in `frage_einstellung_ueber_stufe` wird der Verweis auf `einstellung_ueber_stufengrenze` zu weit gefasst (Klasse 3).
2. **Modellierung der Einstellung (§§ 1, 4, 5, 7, 9 BEinstG):** Die Abbildung der Einstellung eines begünstigten, nach § 7 entlohnten Dienstnehmers (kein Lehrling) als Übergang von `⟨g, l⟩` auf `⟨g + 1, x :: l⟩` ist zum Gesetzestext (§ 4 Abs 1 lit a, Abs 2 und 3; § 5 Abs 1) und zu den Modellannahmen 1–5 von `BEinstG.Beschaeftigungspflicht` treu. Der Ausschluss von Lehrlingen (`x.lehrling = false`) passt exakt zu § 4 Abs 1 lit a (Lehrlinge erhöhen die Gesamtzahl `g` nicht). In `TaxeAllaussagen.lean` wird `einstellung_ueber_stufengrenze` ausdrücklich als **Modellbefund** ausgewiesen.
3. **Wortlaut der Zitate:** Alle vier Zitate in `TaxeAllaussagen.lean` (§ 1 Abs 1 Satz 1, § 4 Abs 3, § 5 Abs 1, § 9 Abs 2 Satz 1 und 2 BEinstG) sowie die Beträge für 2024–2027 (Anm. 1–3 zu § 9 Abs 2, BGBl. II Nr. 410/2023, 385/2024, 280/2025, 360/2026) stimmen wörtlich bzw. zahlenmäßig mit den RIS-Quellen überein.
4. **Beispiele und Gegenbeispiel:** Die Beispiele sind nicht leer und decken beide Seiten der Grenzen (24/25, 49/50, 99/100, 399/400) ab. Das Gegenbeispiel `einstellung_nicht_entlohnt_erhoeht` ist aussagekräftig und belegt konkret an derselben Stufengrenze (2026, 99 auf 100 Dienstnehmer), dass die Voraussetzung `entlohnt = true` in `einstellung_ueber_stufengrenze` nicht entfallen kann (`103200 < 145500`).
5. **Überzogene Behauptungen / Kennzeichnung von Lesarten:** Siehe die Funde der Klassen 3 und 4 unten (`frage_einstellung_ueber_stufe` sowie `pflichtzahl_ab_eins_gdw`).

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

### Klasse 2 — Direkte sachliche Widersprüche

#### F2.1: Rechenfehler im Beispiel-Docstring zu `taxe_ohne_behinderte_monoton`
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeilen 162–167 (`example` nach `taxe_ohne_behinderte_monoton`)
* **Behauptung im Docstring (Z. 162–163):** „Beispiel zu `taxe_ohne_behinderte_monoton` (2026): 99 Dienstnehmer 1 032 Euro, 100 Dienstnehmer 1 940 Euro im Monat; auch 399 gegen 400: 7 275 gegen **7 680 Euro**.“
* **Tatsächliche Aussage im Lean-Code (Z. 166):** `taxeMonatCent 2026 ⟨400, []⟩ = some 819200` (also **8 192 Euro**).
* **Begründung / Nachrechnung:** Bei 400 Dienstnehmern ohne Begünstigte steigt 2026 nicht nur der Monatsbetrag von 485 auf 512 Euro (Stufe `.ab400`), sondern auch die Pflichtzahl von `399 / 25 = 15` auf `400 / 25 = 16`. Damit beträgt die Monatstaxe `16 × 512 Euro = 8 192 Euro` (`819200` Cent). Der im Docstring genannte Betrag `7 680 Euro` entspricht `15 × 512 Euro` und widerspricht direkt dem bewiesenen Lean-Ergebnis.

---

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

#### F3.1: Verdeckte Voraussetzungen (Staatsbürgerschaft, Alter, keine Doppelanrechnung) in `frage_einstellung_ueber_stufe`
* **Datei / Stelle:** `AustrianLawLean/Fragen/Behinderung.lean`, Zeilen 53–64 (`frage_einstellung_ueber_stufe`)
* **Behauptung in Frage/Antwort (Z. 54–58):** Die Frage beschreibt lediglich „eine Person mit Grad der Behinderung 60 vH […], die wie jeder andere Dienstnehmer entlohnt wird“, und die Antwort nennt als konkretes Ergebnis „sinkt sie von 1 032 auf 970 Euro“.
* **Tatsächliche Aussage im Lean-Code (Z. 63):** `taxeMonatCent 2026 ⟨100, [{ grad := 60, alter := 40 }]⟩ = some 97000`.
* **Begründung / Gegenbeispiele:** Der Lean-Term setzt über die Struktur-Defaults stillschweigend die Begünstigteneigenschaft nach § 2 Abs 1 BEinstG (Staatsbürgerschaft/Gleichstellung, anders als `frage_grad_45` in Z. 36) sowie das Fehlen von Ausschlussgründen (§ 2 Abs 2) und Doppelanrechnungsgründen (§ 5 Abs 2: Blindheit, Rollstuhl, Ausbildungsverhältnis) voraus und fixiert zusätzlich `alter := 40`, das in der Frage nicht vorkommt.
  * Ist die Person mangels Gleichstellung nach § 2 Abs 1 nicht begünstigt, steigt die Taxe auf **1 940 Euro** (`4 × 485`).
  * Ist die Person z. B. 56 Jahre alt (§ 5 Abs 2 lit e: Doppelanrechnung nach Vollendung des 55. Lebensjahres), sinkt die Taxe auf **485 Euro** (`1 × 485`) statt auf 970 Euro.

#### F3.2: Zu weit gefasster Verweis auf `einstellung_ueber_stufengrenze` in `frage_einstellung_ueber_stufe`
* **Datei / Stelle:** `AustrianLawLean/Fragen/Behinderung.lean`, Zeilen 57–60 (`frage_einstellung_ueber_stufe`)
* **Behauptung in der Antwort (Z. 57–60):** „Nein, im Modell sinkt sie von 1 032 auf 970 Euro […]. Das gilt für jede Betriebsgröße (`einstellung_ueber_stufengrenze`), aber nur, wenn die Person nach § 7 entlohnt wird (`einstellung_nicht_entlohnt_erhoeht`).“
* **Tatsächliche Aussage im Lean-Code (`TaxeAllaussagen.lean`, Z. 184–188):** `einstellung_ueber_stufengrenze` trägt die Hypothesen `2024 ≤ jahr`, `jahr ≤ 2027`, `x.beguenstigt = true`, `x.entlohnt = true`, `x.lehrling = false` und beweist `m ≤ n` (schwach fallend / kein Anstieg).
* **Begründung:**
  1. Der Satz gilt nur für die **Jahre 2024 bis 2027** (für andere Jahre liefert das Modell `none`, und das Stufenverhältnis künftiger Verordnungen ist nicht bekannt); die Antwort schränkt „Das gilt für jede Betriebsgröße“ zeitlich nicht ein.
  2. Bezogen auf den unmittelbar vorangehenden Satz („sinkt sie von 1 032 auf 970 Euro“) ist „Das gilt für jede Betriebsgröße“ missverständlich: Bewiesen ist nur, dass die Taxe **nicht steigt** (`m ≤ n`), nicht dass sie immer sinkt (bei `fehlend = 0`, z. B. `g = 20` oder bereits erfüllter Pflichtzahl, bleibt die Taxe bei 0). Zudem fehlt der Hinweis auf `kein Lehrling` bzw. `beguenstigt`.

---

### Klasse 4 — Kleinere Unschärfen

#### F4.1: Off-by-one im Erklärtext zu `einstellung_ueber_stufengrenze` in `## Befunde`
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeilen 50–53 (`## Befunde`)
* **Behauptung in `## Befunde` (Z. 50–53):** „Das gilt auch, wenn der Betrieb dadurch von 99 auf 100 oder von 399 auf 400 Dienstnehmer wächst und der höhere Betrag der nächsten Stufe gilt: Die höchstens **dann** fehlenden 3 bzw. 15 Personen sind zu wenige, als dass der höhere Betrag das eingesparte Fehlen aufwöge“.
* **Tatsächliche Rechnung:** Vor der Einstellung (bei 99 bzw. 399 Dienstnehmern) fehlen höchstens 3 bzw. 15 Personen (`f ≤ g / 25`). *Nach* der Einstellung („dann“, bei 100 bzw. 400 Dienstnehmern, wo der höhere Betrag der nächsten Stufe greift) fehlen wegen der Anrechnung der eingestellten Person nur noch höchstens **2 bzw. 14** Personen (`f' ≤ f - 1`).

#### F4.2: Fehlende Kennzeichnung von Modellannahme 1 im Docstring von `pflichtzahl_ab_eins_gdw`
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeilen 90–95 (`pflichtzahl_ab_eins_gdw`)
* **Behauptung im Docstring (Z. 90–91):** „§ 1 Abs 1 Satz 1: Es gibt genau dann eine Pflicht (Pflichtzahl mindestens 1), wenn nach Abzug der beschäftigten Begünstigten (§ 4 Abs 3) mindestens 25 Dienstnehmer bleiben.“
* **Tatsächliche Aussage im Lean-Code:** `1 ≤ b.pflichtzahl ↔ 25 ≤ b.gesamt - zaehle b.behinderte`.
* **Begründung:** Während `pflichtzahl_grenzen` unmittelbar darüber (Z. 82) korrekt „(Lesart: Abrundung, Modellannahme 1)“ ausweist, fehlt dieser Hinweis bei `pflichtzahl_ab_eins_gdw`. Am Randfall `gesamt = 25` mit 1 begünstigten Behinderten erfüllt der Betrieb dem Wortlaut nach § 1 Abs 1 Satz 1 („25 oder mehr Dienstnehmer“), erreicht aber nach Abzug gemäß § 4 Abs 3 nur 24 und damit erst aufgrund der Abrundungs-Lesart `pflichtzahl = 0`.

#### F4.3: „ohne begünstigte Beschäftigte“ vs. leere Liste `[]` in `taxe_ohne_behinderte_form` / `taxe_ohne_behinderte_monoton`
* **Datei / Stelle:** `AustrianLawLean/BEinstG/TaxeAllaussagen.lean`, Zeilen 43–46 (`## Befunde`) und Zeilen 150–154 (`taxe_ohne_behinderte_monoton`)
* **Behauptung in Prosa (Z. 43–46, Z. 150):** „Ein Betrieb mit `g` Dienstnehmern ohne begünstigte Beschäftigte […]“ bzw. „ein Betrieb ohne begünstigte Beschäftigte“.
* **Tatsächliche Aussage im Lean-Code (Z. 147, Z. 153–154):** Die Sätze beweisen die Formel und Monotonie nur für `⟨g, []⟩` (leere Liste `behinderte`), nicht für beliebige Listen `l` mit `∀ x ∈ l, x.beguenstigt = false` (z. B. Beschäftigte mit Grad 40 vH). Der Docstring von `taxe_ohne_behinderte_form` (Z. 144) formuliert mit „ohne beschäftigte behinderte Personen“ bereits präziser; in `## Befunde` und `taxe_ohne_behinderte_monoton` sollte der Wortlaut angeglichen oder der Satz auf `zaehle l = 0 ∧ angerechnet l = 0` verallgemeinert werden.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 3

## Erledigung

| Fund | Was geschah |
|---|---|
| F2.1 | Docstring des Beispiels korrigiert: 8 192 Euro (Pflichtzahl 15 gegen 16). |
| F3.1 | Frage nennt jetzt Alter 40, österreichische Staatsbürgerin, keinen Lehrling, keinen Grund der Doppelanrechnung. |
| F3.2 | Antwort sagt „nicht steigt“ (nicht „sinkt immer“), nennt die Jahre 2024 bis 2027 und das Beispiel mit Taxe 0. |
| F4.1 | Befund: vorher höchstens 3 bzw. 15, nachher höchstens 2 bzw. 14 fehlende Personen. |
| F4.2 | Docstring von `pflichtzahl_ab_eins_gdw` nennt Lesart (Abrundung, Modellannahme 1). |
| F4.3 | Prosa sagt „ohne beschäftigte behinderte Personen (leere Liste)“; Satz nicht verallgemeinert. |
