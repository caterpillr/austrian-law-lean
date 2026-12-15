# Semantische Prüfung: Paketsteuer (`PakStG/SteuerAllaussagen.lean`, `Fragen/Paketsteuer.lean`, `PakStG/Steuer.lean`)

## Geprüfter Umfang

* `AustrianLawLean/PakStG/SteuerAllaussagen.lean` (neu)
* `AustrianLawLean/Fragen/Paketsteuer.lean` (neu)
* `AustrianLawLean/PakStG/Steuer.lean` (neues Beispiel Zeilen 82–83 sowie die zugrunde liegenden Definitionen)
* `site/befunde.md` und `site/module.md` (neue Einträge im Diff)

**Hinweis zur Wortlaut-Prüfung gegen den RIS-Cache:** Die im Kopf von `AustrianLawLean/PakStG/Steuer.lean` zitierten Dokumentnummern `NOR40280306` (§ 1), `NOR40280307` (§ 2), `NOR40280308` (§ 3), `NOR40280309` (§ 4), `NOR40280310` (§ 5) und `NOR40280322` (§ 17) sind im bereitgestellten Cache (`sources.txt`, Zeilen 6719–6732) sämtlich als `not available` vermerkt und fehlen in `sources/`. Ein unmittelbarer Wortlaut-Abgleich gegen den RIS-Cache war daher nicht möglich; die nachfolgende Prüfung stützt sich auf den im Kopf von `AustrianLawLean/PakStG/Steuer.lean` abgedruckten Wortlaut.

**Ohne Befund geprüft:**
* Das neue Beispiel in `AustrianLawLean/PakStG/Steuer.lean` (Zeilen 82–83) prüft die Schwelle von 100 000 000,00 Euro korrekt mit ausgeschriebenen Cent-Werten (`10000000000` → `false`, `10000000001` → `true`).
* Alle Ungleichungen und Zahlenwerte im Lean-Code (2 Euro = `200` Cent, 100 Mio. Euro = `10000000000` Cent, strenges `<` für „überschritten“, `202610` für nach dem 30. 9. 2026 in der Monatszählung `Jahr * 100 + Monat`) weisen in die richtige Richtung.
* Die neuen Einträge in `site/befunde.md` und `site/module.md` nennen existierende Deklarationen und geben deren Inhalt zutreffend wieder.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 1. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, `versandhaendler_nur_summe` (Zeilen 123–126)
* **Klasse:** 2
* **Behauptung im Docstring:** „Für alle Beträge zählt nur die Summe aus eigenen und unterstützten Umsätzen, nicht die Aufteilung (Lesart des Moduls `PakStG.Steuer`: die Umsätze fallen beim Verkäufer nicht weg).“
* **Tatsächliche Aussage in `PakStG/Steuer.lean` und im Lean-Code:** `AustrianLawLean/PakStG/Steuer.lean` (Zeile 38) legt diese Lesart ausdrücklich *nicht* fest, sondern schreibt: „ob sie beim Verkäufer entfallen, sagt der Wortlaut nicht (das Modell rechnet nur die Seite des Unterstützers).“ Auch `versandhaendler_nur_summe` (`versandhaendler v e u = versandhaendler v (e + u) 0`) modelliert ausschließlich die Summe auf der Seite des Unterstützers und sagt über den Verkäufer nichts aus.
* **Warum ein Fund:** Direkter sachlicher Widerspruch zwischen dem Docstring in `SteuerAllaussagen.lean` und der tatsächlich dokumentierten Lesart in `PakStG/Steuer.lean` sowie dem Formalmodell.

### 2. `AustrianLawLean/Fragen/Paketsteuer.lean`, `frage_einzelpakete` (Zeilen 24–30)
* **Klasse:** 2
* **Behauptung in Frage und Antwort:** Die Frage lautet: „Ein Onlinehändler bestellt für Kunden **fast ausschließlich** Einzelpakete. Lohnt sich für ihn die Wahl der Berechnung je Bestellung?“ (Zudem ungenau: ein Onlinehändler *versendet*/*stellt zu*, er „bestellt“ nicht für Kunden.) Die Antwort beginnt mit: „**Nein, sie bringt ihm nichts.** Umfasst keine Bestellung mehr als ein Paket (Bestellungen ohne Zustellung zählen nicht), ist die Steuer je Bestellung gleich der Steuer je Paket (`steuer_gleich_gdw`); eine einzige Bestellung mit zwei Paketen macht die Wahl je Bestellung aber billiger (`steuer_echt_billiger`).“
* **Tatsächliche Aussage im Lean-Code:** Nach `steuer_jeBestellung_le` ist die Wahl je Bestellung nie teurer, und nach `steuer_echt_billiger` (sowie dem zweiten Konjunkt von `frage_einzelpakete`: `steuer .jeBestellung [1, 2, 1] < steuer .jePaket [1, 2, 1]`) macht bereits eine einzige Mehrpaket-Bestellung sie echt billiger.
* **Gegenbeispiel:** Bei „fast ausschließlich“ Einzelpaketen, etwa `[1, 1, 1, 1, 2]`, ergibt `steuer .jePaket [1, 1, 1, 1, 2] = 1200`, aber `steuer .jeBestellung [1, 1, 1, 1, 2] = 1000` (2 Euro Ersparnis). Die pauschale Antwort „Nein, sie bringt ihm nichts“ gilt nur bei **ausschließlich** Einzelpaketen (`∀ n ∈ pakete, n ≤ 1`), nicht bei „fast ausschließlich“.
* **Warum ein Fund:** Direkter sachlicher Widerspruch zwischen der Prämisse der Frage („fast ausschließlich“), der verneinenden Antwort („Nein, sie bringt ihm nichts“) und dem unmittelbar daneben zitierten Satz `steuer_echt_billiger` samt dem zweiten Konjunkt von `frage_einzelpakete`.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, `steuer_jeBestellung_le` (Zeilen 70–72)
* **Klasse:** 3
* **Behauptung im Docstring:** „Die Wahl je Bestellung ist für alle Listen nie teurer (Verschärfung von `bestellung_hoechstens_paket` um die Differenz).“
* **Tatsächliche Aussage im Lean-Code:** `steuer_jeBestellung_le` beweist `steuer .jeBestellung pakete ≤ steuer .jePaket pakete`. Das ist typgleich mit `PakStG.Steuer.bestellung_hoechstens_paket` (Zeile 155 in `PakStG/Steuer.lean`) und enthält die Differenz gerade *nicht* in der Satzaussage (sie wird nur im Beweis über `steuer_ersparnis` genutzt). Die Verschärfung um die Differenz ist `steuer_ersparnis` (Zeilen 65–68), nicht `steuer_jeBestellung_le`.
* **Warum ein Fund:** Der Docstring schreibt `steuer_jeBestellung_le` eine stärkere Aussage zu, als das Theorem beweist.

### 4. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, `versandhaendler_kipp` (Zeilen 135–144)
* **Klasse:** 3
* **Behauptung im Docstring:** „Der Wechsel geschieht bei genau einem Cent: für jede Aufteilung, deren Summe die Schwelle erreicht, ist es kein Versandhändler, mit einem Cent mehr schon.“
* **Tatsächliche Aussage im Lean-Code:** `versandhaendler_kipp` setzt das erste Argument fest auf `true` (`versandhaendler true e u = false ∧ versandhaendler true (e + 1) u = true`). Die gesetzliche Voraussetzung des § 2 Abs 4 Satz 1 PakStG, dass der Unternehmer überhaupt Versandhandelsumsätze ausführt (`fuehrtVersandhandelsumsaetzeAus = true`), wird im Docstring nicht genannt.
* **Gegenbeispiel:** Für `v = false`, `e = 10000000000`, `u = 0` bleibt `versandhaendler false 10000000001 0 = false` (kein Wechsel trotz Überschreitens um einen Cent).
* **Warum ein Fund:** Wesentliche Zusatzhypothese (`v = true`) fehlt in der Prosa des Docstrings.

---

## Klasse 4 — Kleinere Unschärfen

### 5. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, Beispiel nach `steuer_echt_billiger` (Zeilen 98–101)
* **Klasse:** 4
* **Behauptung im Docstring:** „Beispiel: Bestellungen mit 1, 3 und 2 Paketen: **zwei Pakete über das erste hinaus je Bestellung** (0 + 2 + 1 = 3), also 6 Euro Ersparnis (12 Euro gegen 6 Euro); nur Einzelpaket-Bestellungen: keine Ersparnis.“
* **Tatsächliche Aussage im Lean-Code:** Bei `[1, 3, 2]` sind es nicht „zwei Pakete über das erste hinaus je Bestellung“ (das wären 6 Zusatzpakete und 12 Euro Ersparnis), sondern 0, 2 und 1 Paket — also **insgesamt drei** Pakete über das erste ihrer jeweiligen Bestellung hinaus (`zusatzPakete [1, 3, 2] = 3`). Zudem prüft das letzte Konjunkt `steuer .jeBestellung [1, 0, 1] = steuer .jePaket [1, 0, 1]` eine Liste mit einer Null-Paket-Bestellung, während der Docstring nur „nur Einzelpaket-Bestellungen“ nennt.
* **Warum ein Fund:** Rechen-/Formulierungsfehler im Beispieltext (widerspricht der unmittelbar daneben stehenden Summe `0 + 2 + 1 = 3`).

### 6. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, Abschnitt `## Anwendung ab Oktober 2026 (§ 17)` (Zeilen 156–174)
* **Klasse:** 4
* **Befund:**
  1. **Fehlende beidseitige All-Absicherung für `anwendbar`:** Neben `anwendbar_vor_oktober` (`m < 202610 → anwendbar m = false`) fehlt ein allgemeines Gegenstück für die andere Seite der Grenze (z. B. `theorem anwendbar_ab_oktober (m : Nat) (h : 202610 ≤ m) : anwendbar m = true` oder `theorem anwendbar_gdw (m : Nat) : anwendbar m = true ↔ 202610 ≤ m`).
  2. **Unausgewiesene Entfaltung:** `steuerDerZustellung_eq` (Zeilen 171–174, Beweis `simp [steuerDerZustellung, ha, hs]`) ist eine reine Entfaltung der Definition `steuerDerZustellung`, ist aber — anders als `steuer_jePaket_eq` und `steuer_jeBestellung_eq` — im Docstring nicht als Entfaltung ausgewiesen.
  3. **Unschärfe im Docstring von `steuerDerZustellung_vor_inkrafttreten` (Zeile 166):** „Vor Oktober 2026 ist die Steuer der Zustellung null, gleich welche Lieferung“ nennt nicht ausdrücklich, dass `m` der Monat der **Zahlungsannahme** (nicht der Zustellung) ist.
* **Warum ein Fund:** Unvollständige Randabsicherung und fehlende Kennzeichnung einer reinen Definitionsentfaltung gemäß Prüfstandard.

### 7. `AustrianLawLean/PakStG/SteuerAllaussagen.lean`, Modulkopf (Zeile 23)
* **Klasse:** 4
* **Befund:** Der Modulkopf kennzeichnet zwar die Modell-Lesart zu `steuer` („`steuer` bildet nur die Liste der zugestellten Pakete je Bestellung ab …; wie das Gesetz ‚Bestellung‘ abgrenzt, regelt es nicht“), erwähnt aber die zweite Lesart aus `PakStG/Steuer.lean` (Plattform-/Schnittstellenumsätze werden nur auf der Seite des Unterstützers gerechnet; ob sie beim Verkäufer entfallen, sagt der Wortlaut nicht) nicht.
* **Warum ein Fund:** Unvollständige Ausweisung der Modell-Lesarten im Modulkopf (zumal Zeile 124 die Plattform-Lesart dann fehlerhaft wiedergibt, siehe Fund 1).

### 8. `AustrianLawLean/Fragen/Paketsteuer.lean`, `frage_zahlung_september` (Zeilen 40–45)
* **Klasse:** 4
* **Befund:**
  1. Die Frage spricht von „**das Paket**“ (Singular, 1 Paket → 200 Cent), der Beweis in `frage_zahlung_september` rechnet im Gegenbeispiel ab Oktober jedoch mit `[2]` (zwei Pakete → `400` Cent).
  2. Die Antwort schließt aus „Ich habe im September 2026 bezahlt“ ohne ausdrückliche Annahme auf „Annahme der Zahlung (§ 5), also im September“; bei einer Zahlung am Monatsende kann die Zahlungsannahme erst im Oktober erfolgen. Außerdem wird die Monatsgranularität (`Jahr * 100 + Monat`) nicht als Modellannahme in der Antwort genannt.
* **Warum ein Fund:** Unstimmigkeit zwischen Fragestellung („das Paket“) und Beispielwert (`[2]`) sowie unausgesprochene Annahme zur Gleichzeitigkeit von Zahlung und Zahlungsannahme.

---

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 4

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 (Klasse 2) `versandhaendler_nur_summe` | Docstring und Modulkopf: nur die Seite des Unterstützers, Wortlaut sagt zum Verkäufer nichts |
| 2 (Klasse 2) `frage_einzelpakete` | Frage auf „ausschließlich Einzelpakete“ geändert, Antwort „schon eine Bestellung mit zwei Paketen“ |
| 3 (Klasse 3) `steuer_jeBestellung_le` | Docstring: gleiche Aussage wie `bestellung_hoechstens_paket`, Differenz in `steuer_ersparnis` |
| 4 (Klasse 3) `versandhaendler_kipp` | Docstring nennt `v = true` |
| 5 (Klasse 4) Beispieltext | „insgesamt drei Pakete über das erste hinaus“, Null-Bestellung genannt |
| 6 (Klasse 4) Anwendung | `anwendbar_gdw` ergänzt, Entfaltung ausgewiesen, Monat der Zahlungsannahme genannt |
| 7 (Klasse 4) Modulkopf | Plattform-Lesart ergänzt |
| 8 (Klasse 4) `frage_zahlung_september` | zwei Pakete, Annahmen (Zahlungsannahme im September, Monatsgranularität, steuerbar) genannt |

Hinweis: Wortlaut der Normen konnte im Cache nicht gegengelesen werden (Dokumente fehlten); die Zitate stehen im Kopf von `PakStG/Steuer.lean` (unverändert).
