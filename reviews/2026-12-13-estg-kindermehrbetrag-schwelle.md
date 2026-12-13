# Semantische Prüfung: Kindermehrbetrag-Schwelle (§ 33 Abs 7 EStG 1988)

Geprüfte Dateien:
- `AustrianLawLean/EStG/KindermehrbetragSchwelle.lean` (neu)
- `AustrianLawLean/Fragen/Absetzbetraege.lean` (`frage_kindermehrbetrag_zwei_kinder`)
- `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean` (Verweis unter `## Nicht modelliert`)
- Begleitend: `site/befunde.md`, `site/module.md`

Geprüfte Rechtsquelle:
- § 33 EStG 1988 in `sources/NOR40279893.txt` (`NOR40279893`)

## Gesamtbild nach Schwerpunkten

1. **Wortlauttreue von `kindermehrbetragWortlautCent` (§ 33 Abs 7 EStG, `NOR40279893`):**
   Der Gesetzestext in `NOR40279893` ist im Dateikopf und unter `## Spannungen` wortgetreu (mit sauber markierten Auslassungen) zitiert. Die Definition `kindermehrbetragWortlautCent` bildet die Wortlaut-Lesart korrekt ab: Eintrittsschwelle streng `< 70000` Cent („unter 700 Euro“), mindestens ein Kind (`0 < kinder`), Erstattungsbetrag `(70000 - tarifSteuerCent) + 70000 * (kinder - 1) = 70000 * kinder - tarifSteuerCent` (ohne `Nat`-Unterlauf, da `tarifSteuerCent < 70000 ≤ 70000 * kinder`). Die 700 Euro in Abs 7 unterliegen nach § 33 Abs 1a EStG keiner Inflationsanpassung. Nicht modellierte Voraussetzungen (30-Tage-Einkünfte, lit a/b, zwischenstaatlich steuerfreie Einkünfte) sind unter `## Nicht modelliert` ehrlich ausgewiesen.
2. **Abgleich Prosa ↔ Lean-Sätze:**
   Ein kritischer Fehler der Klasse 1 bei `praxis_antiton` (verdrehte Monotonierichtung in Docstring und `## Befunde`), ein Fund der Klasse 3 bei `unterschied_gdw` (zweiter Halbsatz erst in `unterschied_werte` bewiesen) sowie eine kleinere Unschärfe (Klasse 4) im Docstring von `steuer_plus_mehrbetrag`. Die übrigen Sätze (`gleich_unter_700`, `gleich_bei_einem_kind`, `wortlaut_le_praxis`, `unterschied_werte`, `praxis_null_ab_schwelle`, `unterschied_beispiel`, `grenzen_zwei_kinder`, `unterschied_drei_kinder`) passen zu ihren Docstrings.
3. **Beleg der Spannung:**
   Die Spannung in `AustrianLawLean/EStG/KindermehrbetragSchwelle.lean` zitiert den Gesetzeswortlaut mit `NOR40279893`, kennzeichnet die BMF-Übersichtsseite ausdrücklich als „Verwaltungspraxis (kein Gericht, nicht bindend)“ und legt offen, dass die Seite über einen Seitenabruf (nicht im RIS) gelesen und LStR 2002 Rz 810a nicht im Wortlaut eingesehen wurde. Der Verweis in `AustrianLawLean/EStG/AbsetzbetraegeAllaussagen.lean` ist sachlich richtig.
4. **Grenzen, Nicht-Leerheit, Frage „Offen“:**
   Die Tarifsteuergrenzen (`69999`/`70000` und `139999`/`140000` Cent bei zwei Kindern) sind in `grenzen_zwei_kinder` beidseitig abgesichert; für `0 < kinder` (`k = 0` vs. `k = 1`) und `berechtigt = false` fehlen konkrete Rechenbeispiele (Klasse 4). Alle Allsätze sind nicht-leer bezeugt. `frage_kindermehrbetrag_zwei_kinder` in `AustrianLawLean/Fragen/Absetzbetraege.lean` antwortet zutreffend mit **„Offen“** und belegt im Lean-Typ beide Seiten (`40000` Cent nach Praxis-Lesart, `0` Cent nach Wortlaut-Lesart).

## Nicht prüfbare Angaben

Folgende externe Quellen bzw. Angaben liegen in `sources/` nicht vor und können ohne Netzzugang nicht unabhängig gegengeprüft werden:
- Wortlaut und Stand („1. Jänner 2026“) der BMF-Übersichtsseite „Steuerabsetzbeträge“ (insbesondere die Zitate „Bei zwei Kindern 20.538 Euro (Einkommensteuer unter 1.400 Euro)“ und „Bei drei Kindern 23.356 Euro (Einkommensteuer unter 2.100 Euro)“ in `AustrianLawLean/EStG/KindermehrbetragSchwelle.lean`, Zeile 24, sowie `AustrianLawLean/Fragen/Absetzbetraege.lean`, Zeile 39). Rechnerisch sind beide Einkommensgrenzen mit dem Tarif 2026 in `NOR40279893` konsistent (`(20538 − 13539) · 20 % = 1 399,80 € < 1 400 €`; `1 690,60 € + (23356 − 21992) · 30 % = 2 099,80 € < 2 100 €`).
- Die im Abschnitt `## Nicht modelliert` (Zeilen 40–41) angeführte RIS-Judikaturabfrage vom 13. Dezember 2026 (je 0 Treffer bei VwGH und Justiz; Inhalt der BFG-Entscheidungen) sowie die Fundstellenangabe „LStR 2002, Rz 810a“ (Zeile 24).
- Die unveränderte Ausgangsdatei `AustrianLawLean/EStG/Absetzbetraege.lean` (Definition von `kindermehrbetragCent`) ist nicht Teil des Diffs und liegt in `files/` nicht vor; ihr Verhalten im Prüfungsbereich ergibt sich aber aus den Beweisen in `KindermehrbetragSchwelle.lean`.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

1. **`AustrianLawLean/EStG/KindermehrbetragSchwelle.lean`, Zeile 34 (`## Befunde`) und Zeilen 120–122 (`praxis_antiton`)** — **Klasse 1**
   - **Behauptung in Docstring und `## Befunde`:**
     - Zeile 34: „der Betrag fällt mit steigender Tarifsteuer nie (`praxis_antiton`)“
     - Zeile 120: „Praxis-Lesart: Der Kindermehrbetrag fällt mit steigender Tarifsteuer nie.“
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     theorem praxis_antiton (b : Bool) (k s t : Nat) (h : s ≤ t) :
         kindermehrbetragCent b k t ≤ kindermehrbetragCent b k s
     ```
     Bei `s ≤ t` (steigender Tarifsteuer) ist der Kindermehrbetrag bei `t` kleiner oder gleich dem Kindermehrbetrag bei `s`. Bewiesen wird also Antitonie: Der Kindermehrbetrag **steigt** mit steigender Tarifsteuer nie (er fällt schwach monoton).
   - **Gegenbeispiel zur Prosa:**
     `b = true`, `k = 2`, `s = 100000` (1 000 €), `t = 120000` (1 200 €):
     `kindermehrbetragCent true 2 100000 = 40000` (400 €), `kindermehrbetragCent true 2 120000 = 20000` (200 €).
     Steigt die Tarifsteuer von 1 000 € auf 1 200 €, **fällt** der Kindermehrbetrag um 200 € — das genaue Gegenteil der Prosa.
   - **Korrekturvorschlag:** In Zeile 34 und Zeile 120 „fällt“ durch „steigt“ ersetzen („steigt mit steigender Tarifsteuer nie“).

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

2. **`AustrianLawLean/EStG/KindermehrbetragSchwelle.lean`, Zeilen 31–32 (`## Befunde`) und Zeilen 85–89 (`unterschied_gdw`)** — **Klasse 3**
   - **Behauptung in Docstring und `## Befunde`:**
     - Zeilen 85–86 (Docstring von `unterschied_gdw`): „Die Lesarten gehen genau dort auseinander, wo mindestens zwei Kinder da sind und die Tarifsteuer zwischen 700 Euro (einschließlich) und 700 Euro mal Kinderzahl (ausschließlich) liegt (bei erfüllten Voraussetzungen); **dort ist der Wortlaut-Betrag null, der Praxis-Betrag positiv**.“
     - Zeilen 31–32 (`## Befunde`): „Sie gehen genau bei mindestens zwei Kindern und einer Tarifsteuer von 700 Euro bis unter 700 Euro mal Kinderzahl auseinander (`unterschied_gdw`); **dort ist der Wortlaut-Betrag null, der Praxis-Betrag positiv**.“
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     theorem unterschied_gdw (k t : Nat) (hk : 0 < k) :
         kindermehrbetragWortlautCent true k t ≠ kindermehrbetragCent true k t ↔
           70000 ≤ t ∧ t < 70000 * k
     ```
     `unterschied_gdw` beweist nur die Ungleichheit (`≠`), nicht aber, dass der Wortlaut-Betrag `0` und der Praxis-Betrag positiv ist. Dieser zweite Teil wird erst im nachfolgenden Satz `unterschied_werte` (Zeilen 101–103) bewiesen, der weder im Docstring von `unterschied_gdw` noch in `## Befunde` genannt ist.
   - **Korrekturvorschlag:** Im Docstring von `unterschied_gdw` den zweiten Halbsatz entfernen (oder auf `unterschied_werte` verweisen) und in `## Befunde` (Zeile 32) `unterschied_werte` ausdrücklich anführen.

### Klasse 4 — Kleinere Unschärfen

3. **`AustrianLawLean/EStG/KindermehrbetragSchwelle.lean`, Zeilen 113–115 (`steuer_plus_mehrbetrag`)** — **Klasse 4**
   - **Behauptung im Docstring:**
     „Praxis-Lesart: Solange die Tarifsteuer unter der Schwelle liegt, ergeben Steuer und Kindermehrbetrag zusammen genau 700 Euro je Kind.“
   - **Tatsächliche Aussage im Lean-Code:**
     ```lean
     theorem steuer_plus_mehrbetrag (k t : Nat) (hk : 0 < k) (h : t < 70000 * k) :
         t + kindermehrbetragCent true k t = 70000 * k
     ```
     Der Satz setzt `berechtigt = true` fest. Während `## Befunde` (Zeile 35) diese Annahme ausdrücklich nennt und `unterschied_gdw` (Zeile 86) sie im eigenen Docstring erwähnt, fehlt der Zusatz „(bei erfüllten Voraussetzungen)“ im Docstring von `steuer_plus_mehrbetrag`.
   - **Gegenbeispiel ohne Voraussetzung:** Für `berechtigt = false`, `k = 1`, `t = 0` gilt `0 + kindermehrbetragCent false 1 0 = 0 ≠ 70000`.
   - **Korrekturvorschlag:** Im Docstring von `steuer_plus_mehrbetrag` „(bei erfüllten Voraussetzungen)“ ergänzen.

4. **`AustrianLawLean/EStG/KindermehrbetragSchwelle.lean`, Zeilen 52–55 (`kindermehrbetragWortlautCent`) und Zeilen 132–146 (`unterschied_beispiel`, `grenzen_zwei_kinder`, `unterschied_drei_kinder`)** — **Klasse 4**
   - **Befund:**
     Die Tarifsteuergrenzen (`69999`/`70000` und `139999`/`140000` Cent) sind bei zwei Kindern in `grenzen_zwei_kinder` beidseitig abgesichert. Für die Kinderzahl-Schwelle `0 < kinder` (`k = 0` als letzter nicht passender Wert gegen `k = 1` als erster passender Wert, samt konkretem Rechenbeispiel bei einem Kind) sowie für `berechtigt = false` fehlt hingegen ein Rechenbeispiel; alle Beispiele im Modul verwenden `berechtigt = true` und `k = 2` oder `k = 3`.
   - **Vorschlag für fehlenden Satz:**
     ```lean
     theorem grenzen_kinder_und_berechtigt :
         kindermehrbetragWortlautCent true 0 0 = 0 ∧
         kindermehrbetragWortlautCent true 1 69999 = 1 ∧
         kindermehrbetragWortlautCent true 1 70000 = 0 ∧
         kindermehrbetragWortlautCent false 2 0 = 0 := by decide
     ```

Funde: Klasse 1: 1, Klasse 2: 0, Klasse 3: 1, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 1) `praxis_antiton`, Richtung in Prosa | Behoben: „fällt … nie“ ersetzt durch „steigt … nie“ in `## Befunde` und im Docstring von `praxis_antiton`. |
| 2 (Klasse 3) `unterschied_gdw` | Behoben: Docstring verweist für die Werte auf `unterschied_werte`; `## Befunde` nennt `unterschied_werte`. |
| 3 (Klasse 4) `steuer_plus_mehrbetrag` | Behoben: „(bei erfüllten Voraussetzungen)“ im Docstring ergänzt. |
| 4 (Klasse 4) fehlende Grenzbeispiele | Behoben: `grenzen_kinder_und_berechtigt` (Kinderzahl 0 und 1, beide Seiten der Schwelle, `berechtigt = false`). |
| Nicht prüfbar: BMF-Seite, Rz 810a | Bleibt offen, steht in `PR.md` unter den offenen Punkten. |
