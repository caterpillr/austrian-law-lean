# Semantische Prüfung: `EisbG/VerhaltenAllaussagen.lean` und `Fragen/EisenbahnkreuzungAllgemein.lean`

## Prüfumfang und Grenzen

Geprüft wurden alle geänderten bzw. neuen Dateien des Beitrags:
- `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`
- `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean`
- `site/befunde.md` (neuer Eintrag Zeile 331)
- `site/module.md` (Zeile 1083)
- `site/build.py` (Zeile 904)
- `AustrianLawLean.lean` (Zeilen 1468–1469)

**Hinweis zur Prüfgrundlage:** Die bestehende Datei `AustrianLawLean/EisbG/Verhalten.lean` sowie die in `sources.txt` vermerkten RIS-Normtexte (`NOR40140540`, `NOR40140543`, `NOR40279911`, `NOR40280415`) lagen im Prüfverzeichnis nicht vor (`not available`). Ein direkter Wortlaut-Abgleich der zugrunde liegenden Definitionen (`gebot`, `gebotNachRechtsprechung`, `haltepunkt`, `haltepflicht100m`, `uebersetzen`) gegen §§ 96, 97, 99 EisbKrV 2012 und VwGH Ra 2022/03/0229 (Prüfachse 1) war daher nicht möglich. Alle nachfolgenden Funde beruhen ausschließlich auf den direkt geprüften Dateien (Prüfachse 2: Prosa/Docstrings/Fragen/Befunde ↔ Lean-Sätze, Lesarten-Kennzeichnung, Quantoren und Beispielabdeckung).

### Positive Prüfergebnisse (ohne Befund)
- **Quantifizierung („für alle“):** Alle 21 Sätze in `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean` sind über die jeweils behandelten Eingabetypen allquantifiziert (keine versteckten Einzelfall-`decide`-Sätze als All-Aussagen).
- **Richtungstest (Ungleichungen und Monotonie):** Alle Ungleichungen (`d ≤ p`, `max d 300 ≤ p`, `300 ≤ p`, `7500 < g`, `g ≤ g'`, `2000 < l`, `400 < h`, `l ≤ l'`, `h ≤ h'`) und Implikationsrichtungen stimmen mit der Prosa überein.
- **Kennzeichnung von Lesarten:** Sowohl die Zuordnung der Rechtsprechung VwGH Ra 2022/03/0229 auf das erste Signal (Annahme 6 aus `EisbG.Verhalten`) als auch die Auslegung von „je nachdem, was sie zuerst erreichen“ als größter Abstand vom Gleis sind im Dateikopf von `VerhaltenAllaussagen.lean`, im Docstring von `rechtsprechung_weicht_ab_gdw`, in `Fragen/EisenbahnkreuzungAllgemein.lean` und in `site/befunde.md` ausdrücklich als Lesart gekennzeichnet.
- **Bezeichner:** Alle in `site/befunde.md`, `site/module.md` und `Fragen/EisenbahnkreuzungAllgemein.lean` in Backticks genannten Satznamen existieren unter exakt diesem Namen.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean`, `frage_andreaskreuz` (Zeilen 24–31) — „Haltelinie weiter vorne“ widerspricht dem 3-m-Mindestabstand
- **Klasse:** 2
- **Behauptung in der Prosa (Zeilen 24–27):** Auf die Frage „Das Andreaskreuz steht nur 1,20 m vor dem nächsten Gleis. Wie weit davor muss ich anhalten?“ antwortet der Docstring: „Gibt es zusätzlich eine Haltelinie weiter vorne, ist vor dieser anzuhalten, denn maßgeblich ist, was man zuerst erreicht (Lesart: die vom Gleis am weitesten entfernte Markierung, `haltepunkt_fernste_ueberall`).“
- **Tatsächliche Aussage im Lean-Code:** Nach `haltepunkt_mindestens_3m` und `haltepunkt_fernste_ueberall` liegt der Haltepunkt bei vorhandenem Andreaskreuz immer bei mindestens `300` cm (`max d 300 ≤ p`). Im Satz `frage_andreaskreuz` wird als zweites Beispiel `haltepunkt ⟨some 600, some 120, none, none, none⟩ = some 600` (6 m) geprüft.
- **Gegenbeispiel:** Steht das Andreaskreuz bei `120` cm und liegt eine Haltelinie „weiter vorne“ (weiter vom Gleis entfernt als das Andreaskreuz) bei `200` cm (`⟨some 200, some 120, none, none, none⟩`), ergibt das Modell nach `haltepunkt_mindestens_3m` und `haltepunkt_ist_eine_marke` den Haltepunkt `some 300` (3 m) und **nicht** `some 200`. Es ist also nicht vor jeder Haltelinie „weiter vorne“ anzuhalten, sondern nur vor einer Haltelinie, die **mehr als 3 m** vom Gleis entfernt liegt.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`, Dateikopf (Zeilen 24–25) und `uebersetzen_zustimmung` (Zeilen 196–201) sowie `site/befunde.md` (Zeile 331) — „ändert nie, ob ein Verbotsfall vorliegt“ nicht für den Nicht-Verbotsfall mitbewiesen
- **Klasse:** 3
- **Behauptung in der Prosa:**
  - `VerhaltenAllaussagen.lean` Zeilen 24–25: „die Zustimmung ändert nur, welcher Verbotsfall es ist, nie ob (`uebersetzen_zustimmung`)“
  - `VerhaltenAllaussagen.lean` Zeile 196: „Die Zustimmung ändert nur, welcher Verbotsfall vorliegt, nie ob einer vorliegt“
  - `site/befunde.md` Zeile 331: „und die Zustimmung ändert nie, ob ein Fahrzeug über 20 m oder 4,00 m ein Verbotsfall ist (`EisbG.VerhaltenAllaussagen.uebersetzen_zustimmung`).“
- **Tatsächliche Aussage im Lean-Code (`uebersetzen_zustimmung`, Zeilen 197–198):**
  `theorem uebersetzen_zustimmung (l h : Nat) (o : Bool) (hv : 2000 < l ∨ (o = true ∧ 400 < h)) : uebersetzen l h o true = .mitZustimmung ∧ uebersetzen l h o false = .verbotenOhneZustimmung`
- **Warum:** Der Satz trägt die Hypothese `hv` und beweist daher nur, dass ein bestehender Verbotsfall unabhängig von der Zustimmung ein Verbotsfall bleibt. Dass umgekehrt im Nicht-Verbotsfall (`¬ hv`) eine Zustimmung keinen Verbotsfall erzeugt, beweist `uebersetzen_zustimmung` nicht (dies folgt erst implizit aus `uebersetzen_verbot_gdw`, weil `z` auf dessen rechter Seite nicht vorkommt).

### 3.2 `site/befunde.md` (Zeile 331) zu `EisbG.VerhaltenAllaussagen.haltepflicht_lkw_gdw` — drei notwendige Voraussetzungen unterschlagen
- **Klasse:** 3
- **Behauptung in der Prosa (Zeile 331):** „die 100-m-Pflicht der Lkw besteht genau ab mehr als 7 500 kg (`EisbG.VerhaltenAllaussagen.haltepflicht_lkw_gdw`)“
- **Tatsächliche Aussage im Lean-Code (`haltepflicht_lkw_gdw`, Zeilen 155–156):**
  `haltepflicht100m (.lkwSattelOderArbeitsmaschine g) a s e = true ↔ 7500 < g ∧ a = true ∧ s = true ∧ e = true`
- **Gegenbeispiel:** Für einen Lkw mit `g = 12000` (> 7 500 kg) innerhalb des Ortsgebiets (`a = false`) ergibt `haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) false true true = false`. Die Formulierung „besteht genau ab mehr als 7 500 kg“ lässt die drei weiteren notwendigen Voraussetzungen (außerhalb des Ortsgebiets, gesicherte Kreuzung, rechtzeitig erkennbares Haltgebot) weg; im Kopf von `VerhaltenAllaussagen.lean` (Zeile 22) stehen sie korrekt („und den drei übrigen Voraussetzungen“).

### 3.3 `site/befunde.md` (Zeile 331) zu `EisbG.VerhaltenAllaussagen.uebersetzen_zustimmung` — Voraussetzung „bei Oberleitung“ für 4,00 m unterschlagen
- **Klasse:** 3
- **Behauptung in der Prosa (Zeile 331):** „und die Zustimmung ändert nie, ob ein Fahrzeug über 20 m oder 4,00 m ein Verbotsfall ist (`EisbG.VerhaltenAllaussagen.uebersetzen_zustimmung`).“
- **Tatsächliche Aussage im Lean-Code (`uebersetzen_verbot_gdw`, Zeilen 192–193; `uebersetzen_zustimmung`, Zeile 197):** Die 4,00-m-Grenze (`400 < h`) greift nur bei Oberleitung (`o = true`).
- **Gegenbeispiel:** Ein Fahrzeug mit `l = 1850` und `h = 430` (> 4,00 m) ist ohne Oberleitung (`o = false`) gar kein Verbotsfall (`uebersetzen 1850 430 false false = .keinVerbotNachAbs2`, vgl. auch das eigene Beispiel in `VerhaltenAllaussagen.lean`, Zeile 225–226).

### 3.4 `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean`, `frage_rot_blinkend` (Zeilen 15–22) — stillschweigende Annahme „erstes Zeichen“ (`e = true`) fehlt in der Frage
- **Klasse:** 3
- **Behauptung in der Prosa (Zeilen 15–18):** Frage: „Ich fahre auf eine Eisenbahnkreuzung zu, das rote Licht beginnt zu blinken, und ich kann nicht mehr sicher anhalten. Muss ich trotzdem anhalten?“ Antwort: „Offen im Verhältnis von Wortlaut und Rechtsprechung.“
- **Tatsächliche Aussage im Lean-Code (Zeilen 19–21):**
  `gebot (some .rotBlinkendesLicht) false false = .anhalten ∧ gebotNachRechtsprechung (some .rotBlinkendesLicht) true false false = .weiterfahren`
- **Gegenbeispiel:** Der Satz fixiert das zweite Argument `e = true` („erstes Zeichen“), obwohl die Frage offenlässt, ob das rot blinkende Licht das erste Zeichen ist. Ist es nicht das erste Zeichen (`e = false`), liefert `gebotNachRechtsprechung (some .rotBlinkendesLicht) false false false = .anhalten` (wie bei `rechtsprechung_weicht_ab_gdw` bewiesen): Beide Modelle stimmen dann überein, die Antwort ist nicht „Offen“, sondern „Ja“. Die Annahme `e = true` muss als Voraussetzung der Antwort „Offen“ ausdrücklich in Frage oder Antwort benannt werden.

### 3.5 `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`, Dateikopf (Zeilen 14–15) zu `gebot_auf_kreuzung` (Zeilen 39–41) und `gebot_anhalten_bleibt` (Zeilen 61–65) — Kopf verallgemeinert über die Satzvoraussetzungen hinaus
- **Klasse:** 3
- **Behauptung in der Prosa (Zeilen 14–15):**
  1. „Wer schon auf der Kreuzung steht, bekommt nie `anhalten` oder `weiterfahren` (`gebot_auf_kreuzung`).“
  2. „Dass Anhalten möglich ist, macht das Gebot nie milder (`gebot_anhalten_bleibt`).“
- **Tatsächliche Aussage im Lean-Code:**
  1. `gebot_auf_kreuzung (z : Zeichen) (m : Bool) : gebot (some z) m true = ...` beweist die Aussage nur für `some z` (wenn ein Zeichen vorliegt; im Docstring Zeile 37 korrekt eingeschränkt), nicht für `z = none` (`Option Zeichen`).
  2. `gebot_anhalten_bleibt (z : Option Zeichen) (s : Bool) (h : gebot z false s = .anhalten) : gebot z true s = .anhalten` beweist nur, dass ein bereits geltendes `.anhalten` erhalten bleibt, und trifft keine Aussage über die übrigen Werte von `Gebot` (z. B. `.kreuzungRaschVerlassen`).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean` (Zeilen 39–227) — Fehlende Beispiele für zahlreiche Sätze und Schwellen
- **Klasse:** 4
- **Befund:** Das Modul enthält 21 Theoreme, aber nur 5 `example`-Blöcke. Für eine Reihe von Sätzen fehlt ein konkretes Beispiel, das ihre Aussage unmittelbar vorführt:
  - `gebot_auf_kreuzung` (Zeile 39): kein Beispiel mit `s = true` (weder Verlassen noch `nichtGeregelt`).
  - `gebot_anhalten_bleibt` (Zeile 61): kein Beispiel, das `m = false` und `m = true` für dasselbe Zeichen mit Ergebnis `.anhalten` gegenüberstellt.
  - `haltepunkt_isSome_gdw` (Zeile 108): kein Beispiel für den `none`-Fall (`haltepunkt ⟨none, none, none, none, none⟩ = none`).
  - `haltepflicht_braucht_tatsachen` (Zeile 177): alle vier Teilbeispiele in Zeilen 182–185 setzen `true true true`; kein Beispiel zeigt das Wegfallen der Pflicht bei `a = false`, `s = false` oder `e = false`.
  - `haltepflicht_lkw_mono` (Zeile 160): kein Beispiel mit zwei Gewichten oberhalb von 7 500 kg.
  - `uebersetzen_verbot_gdw` (Zeile 192), `uebersetzen_mono_laenge` (Zeile 204), `uebersetzen_mono_hoehe` (Zeile 212) und `uebersetzen_ohne_oberleitung` (Zeile 220): das einzige Beispiel (Zeilen 225–226) nutzt `l = 1850`, `h = 430` — der Längenzweig `2000 < l`, die Monotonie in Länge/Höhe und der Vergleich zweier verschiedener Höhen `h ≠ h'` ohne Oberleitung werden nicht beispielhaft gezeigt.
- **Vorschlag:** Ergänzung kompakter `example`-Blöcke für die fehlenden Fälle (z. B. `gebot (some .schrankenBewegenSich) false true = .kreuzungRaschVerlassen`, `haltepunkt ⟨none, none, none, none, none⟩ = none`, `haltepflicht100m (.lkwSattelOderArbeitsmaschine 12000) false true true = false`, `uebersetzen 2100 350 false false = .verbotenOhneZustimmung` sowie `uebersetzen 1850 430 false false = uebersetzen 1850 300 false false`). Sofern die Schwellen `7500`/`7501`, `2000`/`2001` und `400`/`401` nicht bereits in `EisbG/Verhalten.lean` beidseitig abgesichert sind (diese Datei lag nicht vor), wären sie ebenfalls beidseitig zu ergänzen.

### 4.2 `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`, `gebot_auf_kreuzung` (Zeilen 37–41) und `haltepflicht_sonstiges` (Zeilen 172–174) — Reine Definitionsentfaltungen im Docstring nicht ausgewiesen
- **Klasse:** 4
- **Befund:** Beide Sätze bestehen aus einem einzeiligen `simp [gebot]` bzw. `simp [haltepflicht100m]` und entfalten lediglich einen einzelnen Zweig der jeweiligen Definition. Nach `SKILL.md` (Abschnitt 2.6) sind Sätze, die nur eine Definition entfalten, im Docstring als solche auszuweisen.

### 4.3 Kleinere Formulierungsunschärfen in `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean` und `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean`
- **Klasse:** 4
- **Befund:**
  - `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`, Zeile 20 (`haltepunkt_ist_eine_marke`): Der Dateikopf verkürzt auf „ist der Abstand einer vorhandenen Markierung“, obwohl bei Andreaskreuz, Lichtzeichen und Bewachungsorgan `max d 300` (nicht zwingend die Lage `d` der Markierung selbst) maßgeblich ist (im Docstring Zeilen 135–136 korrekt dargestellt).
  - `AustrianLawLean/EisbG/VerhaltenAllaussagen.lean`, Zeilen 153–154 (`haltepflicht_lkw_gdw`): „und die Straße außerhalb des Ortsgebiets liegt, gesichert ist“ — gesichert ist die Eisenbahnkreuzung, nicht die Straße (vgl. Zeile 176 „gesicherte Kreuzung“).
  - `AustrianLawLean/Fragen/EisenbahnkreuzungAllgemein.lean`, Zeilen 25–31 (`frage_andreaskreuz`): Der zweite Teil des Lean-Satzes verwendet den Beispielwert `some 600` (6 m Haltelinie), der im Antworttext nicht genannt wird.

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 3

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 | `Fragen/EisenbahnkreuzungAllgemein.lean`, `frage_andreaskreuz`: Antwort nennt jetzt, dass nur eine Haltelinie über 3 m entscheidet; näher als 3 m bleibt es bei 3 m. |
| 3.1 | Neuer Satz `uebersetzen_zustimmung_kein_verbot` (Nicht-Verbotsfall bleibt es mit und ohne Zustimmung); Kopf und Befund nennen beide Sätze. |
| 3.2, 3.3 | `site/befunde.md`: Lkw-Pflicht mit den drei Tatsachen, 4,00 m nur bei Oberleitung. |
| 3.4 | `frage_rot_blinkend`: Annahme „erstes Zeichen“ in der Frage, Antwort für den anderen Fall genannt. |
| 3.5 | Dateikopf schränkt `gebot_auf_kreuzung` (mit Zeichen) und `gebot_anhalten_bleibt` (nur `anhalten`) ein. |
| 4.1 | Ein weiteres `example` mit den fehlenden Fällen. |
| 4.2 | Docstrings weisen die reine Entfaltung aus. |
| 4.3 | Formulierungen korrigiert (Maximum aus Lage und 3 m; die Kreuzung ist gesichert; 6 m im Antworttext). |
