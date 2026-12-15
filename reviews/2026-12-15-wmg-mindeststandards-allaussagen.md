# Semantische Prüfung: `WMG/MindeststandardsAllaussagen.lean` und `Fragen/WMGMindeststandards.lean`

Geprüfte Dateien:
* `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`
* `AustrianLawLean/Fragen/WMGMindeststandards.lean`
* `site/befunde.md` (neuer Befund zur Wiener Mindestsicherung) und `site/module.md`

Prüfmaßstab: `SKILL.md` (`semantische-pruefung`) sowie die RIS-Quellen `LWI40012397` (§ 4 WMG), `LWI40017903` (§ 8 WMG) und `LWI40017914` (WMG-VO 2026 Art. 1 § 1).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen und Grenzen in den Lean-Sätzen (`rund_scharf`, `rund_monoton`, `monatsleistung_pos_gdw`, `monatsleistung_ergaenzt_auf_mindeststandard`, `monatsleistung_klippe`, `gesamteinkommen_hoechstens_499_darunter`, `gesamteinkommen_sprung_an_der_klippe`, `vo2026_hoechstens_wert_z1`, `vo2026_monoton_im_promillesatz`, `paar_zusammen_140_prozent`) zeigen in die richtige Richtung; auch „ab fünf Euro“ (§ 4 Abs 2 WMG) ist korrekt als `500 ≤ ms - e` bzw. `e + 500 ≤ ms` (einschließlich 5,00 Euro) abgebildet.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Faktor-100-Einheitenfehler im Rechenbeispiel zu `rund_scharf`
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 68–70 (`example` zu `rund_scharf`)
* **Klasse:** 2
* **Behauptung im Docstring:** „1 229,89 Euro mal 700 Promille sind **860 923 Tausendstel Cent**; gerundet 86 092 Cent (die Verordnung nennt 860,92 Euro).“
* **Tatsächliche Rechnung / Lean-Code:** `122989 * 700 = 86 092 300`. Das sind **86 092 300 Tausendstel Cent** (= `86 092,3 Cent` = `860,923 Euro` = `860 923 Tausendstel Euro`). `860 923 Tausendstel Cent` wären nur `860,923 Cent` = `8,61 Euro` — ein Faktor-100-Fehler durch Verwechslung von Euro und Cent.

### 2.2 Widerspruch zu `WMG/Gesamtleistung.lean` bei Mietbeihilfe an der Fünf-Euro-Klippe
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 40–41 (`## Befunde`, Punkt „Mehr Einkommen kann weniger Geld bedeuten“)
* **Klasse:** 2
* **Behauptung im Befund:** „Ohne Mietbeihilfe sind Einkommen plus Leistung bis zur Grenze konstant der Mindeststandard und fallen an der Klippe um 4,99 Euro, bevor sie mit dem Einkommen wieder steigen. **Mit Mietbeihilfe zeigt `WMG.Gesamtleistung` dieselbe Klippe größer** (Frage `frage_wien_unter_fuenf_euro` in `Fragen/Sozialhilfe`).“
* **Tatsächliche Aussage in `WMG/Gesamtleistung.lean` (und im eigenen Absatz Zeilen 34–35 sowie in `site/befunde.md`):** An *derselben* Klippe (`1 224,89 Euro` → `1 224,90 Euro`, also 1 Cent mehr Einkommen im Fenster unter fünf Euro für den Lebensunterhalt) zeigt `WMG.Gesamtleistung` gerade **keine** Klippe, sondern lässt das Ergebnis **offen** (`WMG.Gesamtleistung.offen_gdw`), weil § 4 Abs 2 WMG „einschließlich Mietbeihilfe“ sagt und offen ist, ob die Mietbeihilfe bei der Fünf-Euro-Schwelle mitzählt. Der größere Sprung in `WMG.Gesamtleistung` (`sprung_mietbeihilfe`: Wegfall von 360,31 Euro Mietbeihilfe) tritt erst bei **5,00 Euro mehr Einkommen** (`1 224,89 Euro` → `1 229,89 Euro`) ein, wenn der Anspruch nach § 8 Abs 1 WMG ganz wegfällt (§ 9 Abs 2 WMG). Zeile 41 widerspricht damit sowohl `AustrianLawLean/WMG/Gesamtleistung.lean` als auch der eigenen Einschränkung sechs Zeilen darüber (Zeilen 34–35).

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `paar_zusammen_140_prozent` unter „Aussagen mit `∀`“ geführt, aber ohne `∀`
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 15 und 24–25 (`## Was bewiesen ist`) sowie Zeilen 156–160 (`paar_zusammen_140_prozent`)
* **Klasse:** 3
* **Behauptung im Kopf:** Der Abschnitt steht unter der Überschrift `## Was bewiesen ist (Aussagen mit ∀; Beispiele stehen bei den Sätzen und in den Fragen)` und führt dort `paar_zusammen_140_prozent` als Aussage auf („Ein Paar erhält zusammen 140 % des Werts nach Z 1, bis auf einen Cent Rundung“).
* **Tatsächliche Aussage im Lean-Code:** `theorem paar_zusammen_140_prozent` hat **keinen Allquantor** und keine Parameter; es prüft per `decide` ausschließlich die konkrete Konstante der WMG-VO 2026 (`vo2026 .paar = 86092` und `wertZ1 = 122989`), nicht allgemein `∀ basis : Nat, …` für `rund basis 700`.

### 3.2 „weniger als einen halben Cent“ statt „höchstens einen halben Cent“ im Kopf zu `rund_scharf`
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 21–22 (`## Was bewiesen ist`, Punkt „Rundung“) gegen Zeilen 62–63 (`rund_scharf`)
* **Klasse:** 3
* **Behauptung im Kopf:** „Die kaufmännische Rundung des Modells (`Mindeststandards.rund`) weicht vom exakten Promilleanteil um **weniger als einen halben Cent** ab (`rund_scharf`)“.
* **Tatsächliche Aussage im Lean-Code:** `rund_scharf` beweist `1000 * rund basis promille ≤ basis * promille + 500 ∧ basis * promille < 1000 * rund basis promille + 500`, also nach oben **höchstens** einen halben Cent (`≤`, inklusive) und nur nach unten streng weniger als einen halben Cent (`<`). Der Docstring direkt über `rund_scharf` (Zeilen 59–60) gibt das korrekt wieder, der Kopf in Zeile 21 überzieht auf strikt `<`.
* **Gegenbeispiel (direkt aus WMG-VO 2026):** `basis = 122989`, `promille = 500` (`unter25GemeinschaftOhne`, § 8 Abs 2 Z 6 WMG / § 1 Abs 11 WMG-VO 2026): exakter Wert `61 494,5 Cent`, `rund 122989 500 = 61 495 Cent`; die Abweichung beträgt **genau** `0,5 Cent` (nicht weniger als ein halber Cent).

### 3.3 `frage_klippe_weniger_geld` übergeht Alters- und Ausbildungsvoraussetzung des § 8 Abs 2 WMG
* **Datei / Stelle:** `AustrianLawLean/Fragen/WMGMindeststandards.lean`, Zeilen 13–21 (`frage_klippe_weniger_geld`)
* **Klasse:** 3
* **Behauptung in Frage und Antwort:** Die Frage nennt als Sachverhalt nur „Ich lebe allein in Wien, bekomme Mindestsicherung und habe monatlich 1 224,89 Euro angerechnetes Einkommen“; die Antwort rechnet ohne weitere Einschränkung mit `1 229,89 Euro` (`vo2026 .alleinstehend`).
* **Widerspruch zum Wortlaut des § 8 Abs 2 WMG:** Der 100-%-Mindeststandard von `1 229,89 Euro` gilt für Alleinstehende nur **ab dem vollendeten 25. Lebensjahr** (§ 8 Abs 2 Z 1 lit a WMG) oder bis zum vollendeten 25. Lebensjahr mit Schul-/Erwerbsausbildung bzw. Beschäftigung über der Geringfügigkeitsgrenze (§ 8 Abs 2 Z 3) oder bei dauerhafter Arbeitsunfähigkeit/Regelpensionsalter (§ 8 Abs 2 Z 1 lit c iVm Abs 3).
* **Gegenbeispiel:** Eine 22-jährige alleinstehende Person ohne Ausbildung/Beschäftigung und ohne Ausnahme nach § 14 Abs 4 WMG fällt unter § 8 Abs 2 Z 4 WMG (75 vH = `922,42 Euro`, WMG-VO 2026 § 1 Abs 9) und hat bei `1 224,89 Euro` Einkommen gar keinen Anspruch auf Mindestsicherung.

### 3.4 `frage_paar_weniger_als_zwei` übergeht Bedarfsgemeinschaft (§ 7 Abs 2 Z 2) und 75-%-Satz (§ 8 Abs 2 Z 2a WMG)
* **Datei / Stelle:** `AustrianLawLean/Fragen/WMGMindeststandards.lean`, Zeilen 24–29 (`frage_paar_weniger_als_zwei`)
* **Klasse:** 3
* **Behauptung in Frage und Antwort:** „Wir sind ein Paar in Wien, beide über 25, ohne Einkommen.“ — „Ja: Jede Person hat 70 vH des Werts nach Z 1, also 860,92 Euro (WMG-VO 2026), zusammen 1 721,84 Euro“.
* **Widerspruch zum Wortlaut des § 8 Abs 2 WMG:** Die pauschale Zuordnung „70 vH … also 860,92 Euro“ setzt zwei im Sachverhalt nicht genannte Bedingungen voraus: (a) ein gemeinsames Leben in einer **Bedarfsgemeinschaft** gemäß § 7 Abs 2 Z 2 WMG (Ehe, eingetragene Partnerschaft oder Lebensgemeinschaft im gemeinsamen Haushalt; ein Paar in getrennten Wohnungen fällt nicht unter Z 2 lit a), und (b) dass keine Voraussetzungen des § 8 Abs 3 Z 1–3 WMG (dauerhafte Arbeitsunfähigkeit, Regelpensionsalter) vorliegen.
* **Gegenbeispiel:** Erfüllt das Paar über 25 die Voraussetzungen des § 8 Abs 3 WMG, gilt § 8 Abs 2 **Z 2a** WMG (75 vH = `922,42 Euro` je Person, zusammen `1 844,84 Euro` statt `1 721,84 Euro`). Die „Ja“-Antwort auf die Vergleichsfrage („weniger als zwei Alleinstehende“) bleibt zwar auch dann richtig (`1 844,84 < 2 459,78`), die Betragsbehauptung „Jede Person hat 70 vH, also 860,92 Euro“ trifft aber nur ohne Z 2a zu.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Beispiel zu `vo2026_monoton_im_promillesatz` behauptet streng „weniger als“, beweist aber `≤`
* **Datei / Stelle:** `AustrianLawLean/WMG/MindeststandardsAllaussagen.lean`, Zeilen 152–154 (`example` zu `vo2026_monoton_im_promillesatz`)
* **Klasse:** 4
* **Behauptung im Docstring:** „500 Promille (unter 25 in Gemeinschaft ohne Ausbildung) geben **weniger** als 750 Promille (Paar mit dauerhafter Arbeitsunfähigkeit).“
* **Tatsächliche Aussage im Lean-Code:** Das `example` beweist nur die schwache Ungleichung `vo2026 .unter25GemeinschaftOhne ≤ vo2026 .paarDauerhaft` (nicht `<`).

### 4.2 „Ja, weniger, nämlich 4,99 Euro“ als Antwort auf eine Alternativfrage
* **Datei / Stelle:** `AustrianLawLean/Fragen/WMGMindeststandards.lean`, Zeilen 13–17 (`frage_klippe_weniger_geld`)
* **Klasse:** 4
* **Befund:** Die Frage „Steigt es um einen Cent, habe ich dann mehr oder weniger Geld im Monat?“ ist eine Alternativfrage, keine Ja/Nein-Frage; der Antwortbeginn „**Ja**, weniger, nämlich 4,99 Euro“ passt nicht zur Fragestellung (klarer: „Weniger, nämlich 4,99 Euro weniger …“). Außerdem wird die Lesart „errechneter Betrag = Mindeststandard minus Einkommen“ in der Antwort selbst nicht nochmals als Lesart benannt (nur mittelbar über den Verweis auf den Dateikopf in Zeile 6).

### 4.3 Irreführendes „darüber“ und fehlende Satzbezeichner in `site/befunde.md`
* **Datei / Stelle:** `site/befunde.md`, Zeile 410 (neuer Eintrag „Wiener Mindestsicherung: Ein Cent mehr Einkommen kann 4,99 Euro weniger Geld bedeuten“)
* **Klasse:** 4
* **Befund:** Im Satz „solange der Unterschied mindestens fünf Euro beträgt; **darüber** fällt sie ganz weg“ bezieht sich „darüber“ grammatisch auf „der Unterschied“ (Mindeststandard minus Einkommen) und kehrt den Sinn um: Fällt der Unterschied *darunter* (unter fünf Euro) — bzw. liegt das Einkommen *darüber* (`> ms - 5 Euro`) —, fällt die Leistung weg. Zudem nennt der Eintrag keinen der bewiesenen Satznamen (`monatsleistung_pos_gdw`, `gesamteinkommen_sprung_an_der_klippe`, `gesamteinkommen_hoechstens_499_darunter`) in Backticks.

---

## Geprüft ohne Beanstandung
* **Kennzeichnung der Lesarten in `MindeststandardsAllaussagen.lean`:** Beide Lesarten (kaufmännische Rundung in `rund_scharf` Zeilen 60–61 und `## Befunde` Zeilen 42–43; „errechneter Mindestbetrag = Mindeststandard minus Einkommen“ in `monatsleistung_pos_gdw` Zeile 81, `## Befunde` Zeilen 38–39 und `gesamteinkommen_sprung_an_der_klippe` Zeile 129) sind ausdrücklich als Lesart gekennzeichnet.
* **„Beide Enden erreicht“:** Für `gesamteinkommen_hoechstens_499_darunter` (Zeile 20) existiert das zugehörige `example` (Zeilen 122–126), das tatsächlich beide Grenzen (`122489 + 500 = 122989` und `122490 + 0 + 499 = 122989`) belegt.
* **Übrige Euro/Cent-Zahlen und `site/module.md`:** Alle übrigen Beträge (`1 229,89 Euro`, `860,92 Euro`, `332,07 Euro`, `1 224,89`/`1 224,90 Euro`, `327,07`/`327,08 Euro`, `1 721,84 Euro`, `2 459,78 Euro`) stimmen mit der WMG-VO 2026 (`LWI40017914`) überein; alle fünf in `site/module.md` genannten Satznamen existieren wortgleich in `MindeststandardsAllaussagen.lean`.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 4, Klasse 4: 3

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Faktor 100 im Beispiel zu `rund_scharf` | Zahl auf 86 092 300 Tausendstel Cent berichtigt (`MindeststandardsAllaussagen.lean`). |
| 2.2 Mietbeihilfe „dieselbe Klippe größer“ | Satz gestrichen; Befund sagt jetzt, dass das Ergebnis mit Mietbeihilfe im Fenster unter fünf Euro offen ist (`WMG.Gesamtleistung.offen_gdw`) und die Sätze darüber nichts sagen. |
| 3.1 `paar_zusammen_140_prozent` ohne ∀ | Neuer Satz `zweimal_siebzig_prozent` für jede Basis (aus `rund_scharf`); `paar_zusammen_140_prozent` folgt daraus und ist im Kopf als reine Konstantenrechnung der Verordnung ausgewiesen. |
| 3.2 „weniger als“ statt „höchstens“ | Kopf berichtigt (oben höchstens, unten weniger als ein halber Cent); Beispiel für den erreichten halben Cent (500 Promille von 1 229,89 Euro) ergänzt. |
| 3.3 Frage Klippe: Alter | „Ich bin über 25“ in die Frage aufgenommen. |
| 3.4 Frage Paar: Bedarfsgemeinschaft, Z 2a | Voraussetzungen (Haushalt, weder dauerhaft arbeitsunfähig noch Regelpensionsalter) in die Frage aufgenommen, Z 2a genannt. |
| 4.1 „weniger als“ im Beispiel | Docstring auf „nicht mehr als“ geändert (das Beispiel beweist `≤`). |
| 4.2 Alternativfrage | Frage als Ja/Nein-Frage neu gefasst, Lesart in der Antwort genannt. |
| 4.3 „darüber“, Satznamen | Befund in `site/befunde.md` umformuliert, Satznamen in Backticks. |
