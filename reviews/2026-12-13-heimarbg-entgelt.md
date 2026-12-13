# Semantische Prüfung: Heimarbeitsgesetz 1960 (HeimarbG)

Geprüfte Dateien gegen die RIS-Gesetzestexte (§§ 5, 12, 13, 14, 18, 20, 20a, 21, 22, 22a, 25, 26, 27, 27a, 27b, 64 HeimarbG) sowie nach `SKILL.md` (Achse 1: Rechtstext ↔ Lean-Modell; Achse 2: Prosa ↔ Lean-Satz):

* `AustrianLawLean/HeimarbG/Entgelt.lean`
* `AustrianLawLean/HeimarbG/Urlaub.lean`
* `AustrianLawLean/HeimarbG/Pflichten.lean`
* `AustrianLawLean/Fragen/Heimarbeit.lean`
* `AustrianLawLean/Faelle/Heimarbeit.lean`

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle geprüften Ungleichungen (`30 < wartezeitMinuten`, `300 < gesamtMonate`, `6 ≤ zeitraumMonate`, `unterbrechungMonate ≤ 3`, `6 ≤ t`, `Datum.lt (ende.plusMonate 24) stichtag`, `tageNachVergabe ≤ 7`, `min bedarfTage 6`, `7 ≤ tageZwischenZugangUndEnde`, `tageBisNeuerAuftrag ≤ 30`, Monotonie- und Schrankensätze) sind korrekt gerichtet; alle Geldrundungen runden konsistent ab.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Falsche Rundungsbehauptung in Annahme 3 (`krankenentgeltJeWerktagCent` vs. `entschaedigungWocheCent`)

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Entgelt.lean`, Zeilen 87–88 (Annahme 3), Zeilen 243–246 (`krankenentgeltJeWerktagCent`), Zeilen 257–259 (`entschaedigungWocheCent`)
* **Behauptung in der Prosa:** Annahme 3 erklärt zu `krankenentgeltJeWerktagCent`: *„‚ein Sechstel des durchschnittlichen Wochenverdienstes‘ wird gerechnet als Durchschnitt (abgerundet auf Cent), dann durch 6 (abgerundet, `krankenentgeltJeWerktagCent`); eine einzige Rundung am Ende könnte einen Cent mehr ergeben (Lesart).“*
* **Tatsächliche Aussage im Lean-Code:** `krankenentgeltJeWerktagCent` berechnet `(sum / w.length) / 6`. Für ganze Zahlen gilt jedoch allgemein `⌊⌊S / k⌋ / 6⌋ = ⌊S / (6 · k)⌋` (`Nat.div_div_eq_div_mul`). Eine einzige **Abrundung** am Ende ergibt daher **nie** einen Cent mehr — beide Rechenwege sind für alle Eingaben identisch (z. B. `S = 77, k = 13`: `(77 / 13) / 6 = 5 / 6 = 0` und `77 / 78 = 0`; `S = 78, k = 13`: `(78 / 13) / 6 = 6 / 6 = 1` und `78 / 78 = 1`).
* **Umgekehrt nicht erwähnt:** Tatsächlich kann doppeltes Abrunden bei `entschaedigungWocheCent` (`(sum / w.length) * 114 / 100`) einen Cent weniger ergeben als eine einzige Abrundung am Ende (`(sum * 114) / (100 * w.length)`), ohne dass Annahme 3 darauf hinweist. **Gegenbeispiel:** `w = [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0]` (`k = 13`, `S = 12`): `entschaedigungWocheCent w = some ((12 / 13) * 114 / 100) = some 0`, während `(12 * 114) / (13 * 100) = 1368 / 1300 = 1` Cent ergibt.

### 2.2 Vergleichsmaßstab der Arbeitsmenge in `entschaedigungDifferenzCent` (§ 27a Abs 5 HeimarbG)

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Entgelt.lean`, Zeilen 261–265 (`entschaedigungDifferenzCent`), Zeilen 275–278 (`entschaedigung_volle_arbeit`)
* **Rechtstext (§ 27a Abs 5 HeimarbG):** *„Wird dem Heimarbeiter nach dem Zugang der Auflösungserklärung eine geringere Arbeitsmenge ausgegeben, als dem Durchschnitt der letzten 13 Wochen entspricht, in denen er Arbeitsaufträge erhalten hat, so ist ihm die Differenz auf den Entgeltanspruch für eine Woche, berechnet nach dem Durchschnittsverdienst dieser 13 Wochen (Abs. 4 letzter Satz), zu bezahlen.“*
* **Tatsächliche Aussage im Lean-Code:** `entschaedigungDifferenzCent` subtrahiert `ausgegebeneArbeitCent` (*„das Entgelt der in der Woche ausgegebenen Arbeitsmenge“*) direkt von `entschaedigungWocheCent` (Durchschnitt **plus 14 %** für UZ/WR).
* **Gegenbeispiel:** Bei 13 Wochen zu je `600 €` (`60000` Cent) ist der 13-Wochen-Durchschnitt `600 €`, `entschaedigungWocheCent` hingegen `684 €` (`68400` Cent). Vergibt der Auftraggeber Arbeit im vollen Durchschnittswert von `600 €` (`ausgegebeneArbeitCent = 60000`), liegt nach dem Wortlaut von § 27a Abs 5 keine geringere Arbeitsmenge als der 13-Wochen-Durchschnitt vor — dennoch liefert `entschaedigungDifferenzCent (List.replicate 13 60000) 60000 = some 8400` (`84 €`), und `entschaedigung_volle_arbeit` verlangt `684 €` (114 % des Durchschnitts) für einen Differenzanspruch von `0 €`. Entweder müsste klargestellt/als Lesart ausgewiesen werden, dass `ausgegebeneArbeitCent` bereits inklusive 14 % Sonderzahlungsanteil anzusetzen ist, oder der Tatbestand (`ausgegebeneArbeitCent < durchschnitt`) bzw. die Berechnung wäre gesondert abzubilden.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Fehlende Sachverhaltsangabe zu § 122 ASVG in `nora_pflege`

* **Datei / Stelle:** `AustrianLawLean/Faelle/Heimarbeit.lean`, Zeilen 10–14 (Sachverhalt), Zeilen 34–37 (`## Nicht modelliert`), Zeilen 58–59 (`nora_pflege`)
* **Rechtstext (§ 26 Abs 1 HeimarbG):** Der Anspruch auf Entgeltersatz im Pflegefall setzt voraus, dass der Heimarbeiter im Zeitpunkt des Eintritts des Verhinderungsfalles dem Versicherungsschutz gemäß § 122 ASVG unterliegt.
* **Problem:** Weder der Sachverhalt noch `## Nicht modelliert` erwähnen den Versicherungsschutz nach § 122 ASVG. `nora_pflege` ruft dennoch `pflegefallTage 8 true true true false = some 6` auf und setzt `krankenversichert := true` stillschweigend voraus (anders als `AustrianLawLean/Fragen/Heimarbeit.lean`, Zeile 50, wo diese Annahme ausdrücklich genannt ist).

### 3.2 „oder mehr“ in `entschaedigung_volle_arbeit` nicht mitbewiesen

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Entgelt.lean`, Zeilen 275–278 (`entschaedigung_volle_arbeit`)
* **Behauptung im Docstring:** *„Wer Arbeit im Wert des ganzen Wochenentgelts (684 €) **oder mehr** bekommt, hat keinen Differenzanspruch; mit 683,99 € bleibt ein Cent.“*
* **Tatsächliche Aussage im Lean-Code:** Der Satz prüft nur die beiden Einzelwerte `68400` und `68399`, nicht `∀ a, 68400 ≤ a → entschaedigungDifferenzCent (List.replicate 13 60000) a = some 0`.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Interner Formulierungswiderspruch bei der Lesart zu § 27a Abs 1 Z 2 (`endetDurchLeerlauf`)

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Pflichten.lean`, Zeilen 59–60 (Annahme 2), Zeilen 128–131 (`endetDurchLeerlauf`), Zeilen 140–145 (`beendigung_grenzen`)
* **Problem:** Annahme 2 deklariert die 30-Tage-Grenze offen als Lesart, formuliert aber: *„am 30. Tag nach der Ablieferung des letzten Auftrags ist die Frist abgelaufen (das Verhältnis endet **mit Ablauf dieses Tages**)“*. Demgegenüber beantwortet `endetDurchLeerlauf` die Frage *„Ist das Verhältnis am `tagNachAblieferung` Tag … bereits beendet?“* mit `30 ≤ tagNachAblieferung`, und `beendigung_grenzen` sagt *„am 30. beendet“*. Wenn eine Frist erst **mit Ablauf** des 30. Tages endet (§ 902 Abs 2 ABGB; so auch im Paket selbst bei `HeimarbG.Urlaub.verjaehrt` und `anwartschaftZusammen 30 = true`), ist das Verhältnis am 30. Tag noch aufrecht und erst ab dem 31. Tag (`30 < tagNachAblieferung`) beendet. Die Formulierung in Annahme 2 und der Code widersprechen sich hier um einen Tag.

### 4.2 Zahlendiskrepanz in `## Befunde` (`pflegefall_beispiele`: „acht“ vs. `7` Tage)

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Pflichten.lean`, Zeile 48 (`## Befunde`) vs. Zeilen 115–117 (`pflegefall_beispiele`)
* **Problem:** `## Befunde` schreibt: *„Wer **acht** Tage braucht, bekommt sechs (`pflegefall_beispiele`)“*. Das zitierte Theorem `pflegefall_beispiele` prüft jedoch `6`, `7` und `3` Tage (nicht `8`; `8` Tage werden erst in `Fragen/Heimarbeit.lean` und `Faelle/Heimarbeit.lean` geprüft).

### 4.3 Ungenaue Fachbegriffe in Fall, Befund und Nicht-modelliert-Abschnitt

* **Datei / Stelle:**
  * `AustrianLawLean/Faelle/Heimarbeit.lean`, Zeile 13 (*„war im Kalenderjahr noch nicht **freigestellt**“*) und `AustrianLawLean/HeimarbG/Entgelt.lean`, Zeile 98 (*„Entgelt bei **Pflegefreistellung** (§ 26 Abs 2)“*): § 26 HeimarbG regelt keine „Pflegefreistellung“ (das ist § 16 UrlG für Arbeitnehmer), sondern die **Leistung im Pflegefall** / **Entgeltersatz** aus Mitteln der Krankenversicherung.
  * `AustrianLawLean/Faelle/Heimarbeit.lean`, Zeile 11: *„Materialvergütung“* statt gesetzlich **Unkostenzuschläge** (§ 18 Abs 2) und *„Krankheitsentgelt“* statt **Entgelt gemäß § 25** / **Krankenentgelt** (III. Hauptstück).
  * `AustrianLawLean/HeimarbG/Pflichten.lean`, Zeile 50: *„Die Pflichten gegenüber dem Heimarbeiter in §§ 26, 27a und 27b sind nicht strafbewehrt“* — § 26 Abs 1 begründet keinen Anspruch gegen den Auftraggeber, sondern einen Anspruch auf Entgeltersatz gegen den Krankenversicherungsträger (den Auftraggeber betrifft in § 26 nur Abs 4, Lieferterminverschiebung).

### 4.4 Fehlender Satz für den `none`-Randfall in `wochendurchschnittCent` und Rundungsunschärfe im Docstring von `erhoehter_satz_rundung`

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Entgelt.lean`, Zeilen 239–246 (`wochendurchschnittCent`) und Zeile 202 (`erhoehter_satz_rundung`)
* **Problem:**
  * `wochendurchschnittCent` gibt bei leerer Liste `[]` ehrlich `none` zurück, dieser Fall ist jedoch durch keinen Satz im Modul abgesichert (Vorschlag: `theorem wochendurchschnitt_leer : wochendurchschnittCent [] = none := by decide`).
  * Im Docstring von `erhoehter_satz_rundung` (Zeile 202) steht *„abgerundet aus 11,96 und 12,95“*; exakt ist `299 * 13 / 300 = 3887 / 300 = 12,9566…` (auf zwei Nachkommastellen gerundet `12,96`, nicht `12,95`).

### 4.5 Leere Liste in `teilungZulaessig` (§ 21 Abs 3 HeimarbG)

* **Datei / Stelle:** `AustrianLawLean/HeimarbG/Urlaub.lean`, Zeilen 141–145 (`teilungZulaessig`)
* **Problem:** `teilungZulaessig []` ergibt wegen `List.all` vakuos `true`. Für eine Urlaubsteilung nach § 21 Abs 3 sollte `teile` nicht leer sein (`!teile.isEmpty && teile.all …`) oder der leere Randfall dokumentiert werden.

---

## Bewertung der explizit gekennzeichneten Lesarten sowie von Fragen und Fall

* **§ 20 Abs 3 („mehr als 25 Jahre (300 Monate)“ als `300 < gesamtMonate`):** Sachlich überzeugend und wortlautgetreu; bei genau 300 Monaten (= Ende des 25. Jahres) sind es noch nicht „mehr als 25 Jahre“, ab dem 301. Monat (= 26. Jahr) greifen die 3 Werktage je Monat. Transparent als Lesart dokumentiert und beidseitig abgesichert (`urlaub_ab_25_jahren`).
* **§ 21 Abs 5 (Verjährung wie im LAG, `Datum.plusMonate 24`):** Sachlich überzeugend (§ 902 Abs 2 ABGB inkl. Schaltjahr-Klemmregel), ohne Karenzverlängerung (wie im Wortlaut des HeimarbG), beidseitig abgesichert (`verjaehrung_grenzen`, `verjaehrung_tage`).
* **§ 5 Abs 4 („innerhalb einer Woche“ als `≤ 7` Tage) und § 27a Abs 2 („mindestens einer Woche“ als `7 ≤` Tage):** Beide Lesarten entsprechen § 902 Abs 2 ABGB und sind beidseitig abgesichert (`meldung_grenze`, `beendigung_grenzen`).
* **§ 27a Abs 1 Z 2 („30 Tage nach“ als `30 ≤ tagNachAblieferung`):** Als Lesart offengelegt, aber in Annahme 2 („mit Ablauf dieses Tages“) leicht widersprüchlich zur Definition („am 30. Tag bereits beendet“), siehe Fund 4.1.
* **§ 25 Abs 8 (Wochen mit Auftrag `take 13` und Reihenfolge der Rundung):** `take 13` (jüngste zuerst) und Übertragung von § 27a Abs 6 auf weniger als 13 Wochen sind sauber als Lesart dokumentiert; die Rundungsaussage in Annahme 3 ist dagegen mathematisch unzutreffend (siehe Fund 2.1).
* **§ 64 (Wiederholungsfall nur für sonstige Verstöße, nicht für § 14 Abs 1):** Wortlautgetreu (zwei getrennte Sätze, § 14 Abs 1 als Sonderstrafrahmen ohne Wiederholungstatbestand und ohne Mindeststrafe), ehrlich mit `none` für §§ 26, 27a, 27b.
* **Fragen (`Fragen/Heimarbeit.lean`):** Alle sechs Fragen und Antworten sind rechnerisch und rechtlich im Modell korrekt, verwenden durchwegs die gesetzlichen Fachbegriffe und decken sich mit ihren Theoremen.
* **Fall (`Faelle/Heimarbeit.lean`):** Alle sieben Berechnungen (`nora_feiertagsentgelt`, `nora_urlaub`, `nora_wartezeit`, `nora_sonntag`, `nora_pflege`, `nora_krankenentgelt`, `nora_entschaedigung`) sind rechnerisch korrekt; zu ergänzen sind die fehlende § 122-ASVG-Voraussetzung im Sachverhalt (Fund 3.1) sowie präzisere Fachbegriffe (Fund 4.3).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 5

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 2.1 | Richtig: `⌊⌊S/k⌋/6⌋ = ⌊S/(6k)⌋`. Annahme 3 in `HeimarbG/Entgelt.lean` berichtigt; neuer Satz `krankenentgelt_einmal_abgerundet`; der Rundungsunterschied bei der Entschädigung ist als `entschaedigung_rundung` (Gegenbeispiel des Reviews) ausgewiesen und in Annahme 3 genannt. |
| 2.2 | Richtig. `entschaedigungDifferenzCent` prüft den Tatbestand („geringere Arbeitsmenge als dem Durchschnitt entspricht“) am Durchschnitt ohne Zuschlag und zahlt die Differenz zum Wochenentgelt mit 14 % (Lesart im Docstring); `entschaedigung_volle_arbeit` ersetzt durch `volle_arbeit_keine_differenz` (für jedes Entgelt ab dem Durchschnitt) und `entschaedigung_sprung` (Sprung am Durchschnitt als Folge der Lesart); `entschaedigung_ohne_arbeit_ganze_woche` allgemein bewiesen. |
| 3.1 | Sachverhalt des Falls nennt die Krankenversicherung nach § 122 ASVG. |
| 3.2 | `volle_arbeit_keine_differenz` beweist „ab dem Durchschnitt keine Differenz“ für alle Werte. |
| 4.1 | Annahme 2 in `HeimarbG/Pflichten.lean` umformuliert: ab dem 30. Tag beendet; die Lesart „mit Ablauf des 30. Tages“ wird als Alternative genannt. |
| 4.2 | Befund nennt sieben Tage (was der Satz prüft). |
| 4.3 | „Pflegefreistellung“, „freigestellt“, „Materialvergütung“, „Krankheitsentgelt“ und „Pflichten gegenüber dem Heimarbeiter … strafbewehrt“ durch die Begriffe des Gesetzes ersetzt. |
| 4.4 | `wochendurchschnitt_leer` ergänzt; Docstring von `erhoehter_satz_rundung`: 12,9566. |
| 4.5 | `teilungZulaessig []` ist jetzt `false` (dokumentiert, im Satz `teilung_grenzen` geprüft). |
