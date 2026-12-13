# Semantische Prüfung: Exakte Summation der Unternehmensviertel (§ 3 Abs 1 GKTG)

Geprüfte Dateien:
* `AustrianLawLean/GKTG/Amtshandlungen.lean` (Abschnitt „§ 3: Bemessungsgrundlage“: `unternehmenswert`, `unternehmenswertViertelcent`, `bemessungViertelcent`, `bemessungsgrundlage`, `bemessungsgrundlage_vergleich`, `unternehmenswert_einzeln`, `bemessungsgrundlage_hoechstens_einzeln`, `bemessung_summe_beispiel` sowie `## Befunde` im Modulkopf)
* `AustrianLawLean/Fragen/Notargebuehren.lean` (`frage_viertel_summe`)

## Zusammenfassung der Prüfpunkte

1. **Vereinbarkeit der Rundung mit § 3 Abs 1, § 11 und § 13 GKTG sowie Kennzeichnung als Lesart:**
   * § 3 Abs 1 Satz 3 GKTG (`NOR40097936`) ordnet für Unternehmen und Gesellschaftsanteile mindestens „ein Viertel des Wertes ohne Abzug dieser Schulden“ an, regelt aber keine Rundung der Bemessungsgrundlage; § 11 GKTG rundet nur Gebühren (auf volle 10 Cent).
   * Die Modellierung in Viertelcent (`unternehmenswertViertelcent`, `bemessungViertelcent`) bildet das Viertel exakt ab; die `Nat`-Subtraktion `wert - schulden` klemmt bei `schulden > wert` unschädlich auf `0`, weil das Minimum `wert` (ein Viertel in Viertelcent) in diesem Fall stets überwiegt.
   * Die einmalige Aufrundung der Summe `(bemessungViertelcent v + 3) / 4` ist die einzige Cent-Rundung, die alle ganzzahligen Stufengrenzen der Form `≤ n` exakt erhält (`bemessungsgrundlage_vergleich`: `bemessungsgrundlage v ≤ n ↔ bemessungViertelcent v ≤ 4 * n`). Sie ist damit mit § 3 Abs 1, § 11 und sämtlichen Stufengrenzen des § 13 vereinbar.
   * Die Entscheidung „Summe exakt, erst am Ende auf ganze Cent aufrunden“ ist an allen drei Stellen (`## Befunde`, Docstring von `bemessungsgrundlage`, Docstring von `frage_viertel_summe`) korrekt als **Lesart** gekennzeichnet; ebenso bleibt die Einzelbetrachtung je Unternehmen neben übrigen Aktiven als **Lesart** ausgewiesen.

2. **Abgleich Prosa ↔ Sätze (Allquantoren und Richtungstest):**
   * `bemessungsgrundlage_vergleich` (Z. 274–277): Allquantifiziert über alle `v : Verlassenschaft` und `n : Nat` ohne verdeckte Hypothesen.
     * `bemessungViertelcent v ≤ 4 * bemessungsgrundlage v` („nie darunter“): z. B. `27998 ≤ 28000` (69,995 € ≤ 70,00 €). Richtung korrekt.
     * `4 * bemessungsgrundlage v < bemessungViertelcent v + 4` („höchstens einen Cent darüber“, tatsächlich streng `< 1` Cent bzw. `≤ 0,75` Cent): z. B. `28000 < 28002`. Richtung korrekt.
     * `bemessungsgrundlage v ≤ n ↔ bemessungViertelcent v ≤ 4 * n`: z. B. für `27998` und `n = 7000` beidseits wahr, für `n = 6999` beidseits falsch; für `28001` (70,0025 €) und `n = 7000` beidseits falsch. Richtung korrekt.
   * `unternehmenswert_einzeln` (Z. 281–285): Allquantifiziert über `w s sch : Nat`; deckt den Docstring („Für ein Unternehmen ohne weitere Aktiven …, für alle Werte und Schulden“) vollständig.
   * `bemessungsgrundlage_hoechstens_einzeln` (Z. 296–306): Allquantifiziert über `v : Verlassenschaft`. Richtungstest für `bemessungsgrundlage v ≤ v.aktiven + (v.unternehmen.map …).sum`: „die neue Bemessungsgrundlage ist höchstens die einzeln gerundete Summe“, gleichwertig zu „das frühere Verfahren liegt nie unter dem jetzigen“ (z. B. `7000 ≤ 7001`, bei einem Unternehmen `2500 ≤ 2500`). Richtung in Docstring und `## Befunde` korrekt. (Zur nicht mitbewiesenen Obergrenze des Unterschieds siehe Fund 1, Klasse 4.)
   * Alle Bezeichner in Backticks in `## Befunde` und den Docstrings existieren unter exakt diesen Namen.

3. **Nachrechnung der Beispielzahlen (`bemessung_summe_beispiel`, `frage_viertel_summe`, `## Befunde`):**
   * Aktiven: `35,01 € = 3501 Cent = 14004 Viertelcent`.
   * Zwei Unternehmen / Gesellschaftsanteile zu je `69,97 €` Wert und `69,97 €` Schulden: `69,97 / 4 = 17,4925 €` (`6997 Viertelcent`) je Unternehmen; zusammen `34,985 €` (`13994 Viertelcent`).
   * Exakte Summe: `35,01 + 34,985 = 69,995 €` (`14004 + 13994 = 27998 Viertelcent`), also `≤ 70,00 €`.
   * Einmal aufgerundet: `(27998 + 3) / 4 = 7000 Cent = 70,00 €` → § 13 Abs 1 Z 1 (`.vo2023`: `17,10 € = 1710 Cent`).
   * Einzeln aufgerundet: `unternehmenswert 6997 6997 = (6997 + 3) / 4 = 1750 Cent = 17,50 €`; Summe `3501 + 1750 + 1750 = 7001 Cent = 70,01 €` → § 13 Abs 1 Z 2 (`.vo2023`: `25,70 € = 2570 Cent`).
   * Alle Beispielzahlen sind in beide Richtungen rechnerisch korrekt.

4. **Auswirkungen auf `GKTG/Tarif.lean`, § 7 und die Landwirtschaftsstufen (§ 13 Abs 2):**
   * `GKTG/Tarif.lean` bleibt unverändert; die Schnittstelle (`bemessungsgrundlage : Verlassenschaft → Nat` in Cent) bleibt gleich.
   * Sämtliche Stufengrenzen in § 13 Abs 1, § 13 Abs 2 (Landwirtschaft), § 14 und die Freigrenze in § 7 (40 Euro = 4000 Cent, „nicht übersteigt“ → `≤ 4000`) sind ganzzahlige Cent-Grenzen der Form `≤ n` (bzw. angefangene weitere ganzzahlige Euro-Schritte oberhalb einer ganzzahligen Grenze). Durch `bemessungsgrundlage_vergleich` entscheidet `bemessungsgrundlage v` an jeder dieser Grenzen exakt wie `bemessungViertelcent v`.
   * Gegenüber der früheren Einzelrundung verschiebt sich das Ergebnis ausschließlich dort, wo mehrere Unternehmen durch Einzelaufrundung fälschlich über eine Grenze geschoben wurden (wie z. B. bei § 7 für `⟨2001, [⟨3997, 3997⟩, ⟨3997, 3997⟩], 0⟩`: exakt `39,995 € ≤ 40 €`, neu `4000 Cent` → Gebühr entfällt; früher `4001 Cent` → Gebühr fiel an; analog an jeder Grenze von § 13 Abs 2). Es entstehen keine unbeabsichtigten Verschiebungen.

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung
Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche
Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile
Keine Funde.

### Klasse 4 — Kleinere Unschärfen

1. **Obergrenze des Rundungsunterschieds in Prosa genannt, aber durch den zitierten Satz nicht mitbewiesen**
   * **Datei & Zeilen:** `AustrianLawLean/GKTG/Amtshandlungen.lean`, Zeilen 240–241 (`bemessungsgrundlage`) und Zeilen 294–297 (`bemessungsgrundlage_hoechstens_einzeln`)
   * **Behauptung in der Prosa:** Im Docstring von `bemessungsgrundlage` (Z. 240–241): „Früher rundete das Modell jedes Unternehmen einzeln auf und konnte so bis zu einem Cent je Unternehmen über dem wahren Wert liegen (`bemessungsgrundlage_hoechstens_einzeln`).“ Im Docstring von `bemessungsgrundlage_hoechstens_einzeln` (Z. 294–295): „Der Unterschied ist ein Rundungseffekt von weniger als einem Cent je Unternehmen …“
   * **Tatsächliche Aussage im Lean-Code:** `bemessungsgrundlage_hoechstens_einzeln` beweist `bemessungsgrundlage v ≤ v.aktiven + (v.unternehmen.map (fun u => unternehmenswert u.wert u.schulden)).sum`. Der Satz beweist also nur die Richtung (dass die Einzelrundung nie *unter* `bemessungsgrundlage v` liegt), nicht die genannte Obergrenze „bis zu / weniger als einem Cent je Unternehmen“ und auch keinen Vergleich direkt gegen den ungerundeten Wert `bemessungViertelcent v`. Zudem gilt „weniger als einem Cent je Unternehmen“ streng genommen erst ab mindestens einem Unternehmen (`0 < 0` für `v.unternehmen = []`).
   * **Einordnung:** Klasse 4 (kleinere Unschärfe; die Aussage ist für mindestens ein Unternehmen sachlich richtig — höchstens 0,75 Cent je Unternehmen über dem wahren Wert —, sollte aber entweder nicht so an `bemessungsgrundlage_hoechstens_einzeln` gebunden oder durch eine explizite obere Schranke ergänzt werden).

2. **Vergleichswert für Z 2 und exakter Zwischenwert in `frage_viertel_summe` nicht mitgeprüft**
   * **Datei & Zeilen:** `AustrianLawLean/Fragen/Notargebuehren.lean`, Zeilen 67–74 (`frage_viertel_summe`)
   * **Behauptung in der Prosa:** „zusammen mit dem Konto genau 69,995 Euro; das ist nicht über 70 Euro, also Z 1 (seit 2023: 17,10 Euro statt 25,70 Euro).“
   * **Tatsächliche Aussage im Lean-Code:** `frage_viertel_summe` prüft `bemessungsgrundlage ⟨3501, [⟨6997, 6997⟩, ⟨6997, 6997⟩], 0⟩ ≤ 7000 ∧ gebuehr13 .vo2023 (bemessungsgrundlage ⟨3501, [⟨6997, 6997⟩, ⟨6997, 6997⟩], 0⟩) = 1710`. Weder der exakte Wert `bemessungViertelcent … = 27998` noch der Vergleichsbetrag für Z 2 (`gebuehr13 .vo2023 7001 = 2570`) sind Konjunktionsglieder dieses Satzes (der Betrag `2570` ist allerdings in `Amtshandlungen.lean` in `bemessung_summe_beispiel` bewiesen).
   * **Einordnung:** Klasse 4 (kleinere Unschärfe; die beiden fehlenden Gleichungen ließen sich bei Bedarf direkt per `decide` in `frage_viertel_summe` aufnehmen).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 2

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 4, Nr. 1: Obergrenze „weniger als ein Cent je Unternehmen“ nicht bewiesen | Neuer Satz `bemessungsgrundlage_einzeln_abstand` in `AustrianLawLean/GKTG/Amtshandlungen.lean` (viermal der Unterschied höchstens `3 * Zahl der Unternehmen`, für jede Verlassenschaft); Prosa auf „höchstens drei Viertel Cent je Unternehmen“ geändert und an den neuen Satz gebunden. |
| Klasse 4, Nr. 2: `frage_viertel_summe` ohne exakten Zwischenwert und ohne Vergleichsbetrag Z 2 | `AustrianLawLean/Fragen/Notargebuehren.lean`: `bemessungViertelcent … = 27998` und `gebuehr13 .vo2023 7001 = 2570` in den Satz aufgenommen. |
