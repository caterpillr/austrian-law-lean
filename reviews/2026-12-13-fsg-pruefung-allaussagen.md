# Semantische Prüfung: `FSG/PruefungAllaussagen.lean` und `Fragen/Fahrpruefung.lean`

Geprüfte Dateien:
- `AustrianLawLean/FSG/PruefungAllaussagen.lean` (Sätze zu §§ 10–13 FSG auf Basis von `AustrianLawLean/FSG/Pruefung.lean`, keine Definitionsänderungen)
- `AustrianLawLean/Fragen/Fahrpruefung.lean`

Gesetzesgrundlagen: § 10 FSG (`NOR40172239`), § 11 FSG (`NOR40277401`), § 12 FSG (`NOR40277338`), § 13 FSG (`NOR40277339`).

## Kurzbewertung der Schwerpunkte

1. **Richtungen, Zahlenwerte und Quantoren:** Alle Ungleichungen und Monotonieaussagen (`pruefungsfahrtGenuegt_monoton`, `zulassungPraxis_nach_frist`, `zulassungPraxis_ja_gdw`, `wiederholung_gdw`, `wiederholung_monoton`, `theorie_gilt_frueher`, `wiedererteilung_zu_spaet`, `wiedererteilung_in_frist`, `gilt_als_erteilt_alter_monoton`, `vorlaeufig_tage`, `feststellungsantrag_tage`) haben die richtige Richtung. Die Tagesgrenzen 546/550 (18 Monate), 547/551 (Täuschungssperre + Folgetag), 29 Kalendertage (Aushändigung + 28 Folgetage) und 15 Kalendertage (Prüfungstag + 14 Folgetage) sowie die Wochentagsarithmetik (`+ 6 mod 7` für +13 Tage; unverändert für +28 Tage) stimmen rechnerisch. Einzelne Docstrings und Kopfpunkte behaupten jedoch mehr als der jeweilige Satz beweist (siehe Klasse 3).
2. **Gesetzeswortlaut und Lesarten:** Die Wortlautzitate im Dateikopf von `PruefungAllaussagen.lean` stimmen mit den RIS-Texten (`NOR40172239`, `NOR40277401`, `NOR40277338`, `NOR40277339`) überein. Die zugrunde liegenden Frist-Lesarten (Monatsfrist über `Datum.plusMonate`, Tagesfristen ab dem Folgetag) sind im Kopf und bei den Kernsätzen als Lesarten gekennzeichnet.
3. **Ehrlichkeit der „Grenze des Modells“-Sätze:** Die beiden als „Grenze des Modells“ markierten Sätze (`zulassungPraxis_vor_abschluss`, `wiedererteilung_vor_erloeschen`) legen das fehlende Prüfen der Untergrenze offen und ehrlich dar; zwei Schwächen bleiben jedoch: Sie stehen unter `## Was bewiesen ist (Aussagen mit ∀)`, sind aber nur einzelne `decide`-Beispiele, und dieselbe Modellgrenze besteht ebenso für `theorieGiltNoch` (§ 11 Abs 6 Satz 2), ohne dort als Modellgrenze genannt zu werden.
4. **Fragen (`Fragen/Fahrpruefung.lean`):** `frage_wiederholung` und `frage_vorlaeufiger` passen weitgehend zu Gesetz und Satz; `frage_praxis_frist` blendet jedoch die zweite 18-Monate-Frist (§ 11 Abs 6 Satz 2 FSG) und die Voraussetzung des Nachweises nach § 3 Abs 1 Z 5 FSG aus.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Falsche Berufung auf die „Klemmregel“ beim 31. Juli
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `frist_18_monate_beispiele` (Zeile 214)
- **Behauptung im Docstring:** `Abschluss am 31. Jänner 2026 (546 Tage, Klemmregel bis 31. Juli 2027)`
- **Tatsächliche Rechnung / Lean-Code:** Der Juli hat 31 Tage. Bei `Datum.plusMonate ⟨2026, 1, 31⟩ 18 = ⟨2027, 7, 31⟩` bleibt der Monatstag unverändert (31 → 31); die Klemmregel (`Datum.plusMonate_klemmt`) greift hier überhaupt nicht. Die minimale Länge von 546 Tagen ergibt sich allein daraus, dass der Zeitraum zwei Nicht-Schaltjahr-Februare (2026 und 2027 mit je 28 Tagen) umfasst (`334 + 212 = 546`). Ein echtes Beispiel mit Klemmregel und 546 Tagen wäre etwa der 31. August 2025 → 28. Februar 2027.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 „Für jede andere Klasse ist sie 25 oder 45 Minuten“ nicht mitbewiesen
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeile 22) und `pruefungsfahrt_ohne_mindestdauer` (Zeilen 128–131)
- **Behauptung in Prosa:** „Die Mindestdauer fehlt genau für AM und F (`pruefungsfahrt_ohne_mindestdauer`), ist sonst 25 oder 45 Minuten“ (Z. 22) bzw. „Die Mindestdauer fehlt genau für AM und F; für jede andere Klasse ist sie 25 oder 45 Minuten.“ (Z. 128).
- **Tatsächliche Aussage im Lean-Code:** `pruefungsfahrtMinuten k = none ↔ (k = .AM ∨ k = .F)`. Der Satz sagt nur aus, wann das Ergebnis `none` ist, beweist aber für keine der übrigen Klassen (`A1`, `A2`, `A`, `BE`, `C1`, `CE`, `C1E`, `D1`, `D`, `D1E`, `DE`), dass der Wert genau `some 25` oder `some 45` ist (auch das `example` in Z. 151–154 prüft nur `.B` und `.C`).

### 3.2 „Nur der Lehrling“ bei Klasse C nicht mitbewiesen
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeile 36) und `gilt_als_erteilt_nur_klasse_c` (Zeilen 342–346)
- **Behauptung in Prosa:** „Nur Klasse C und nur der Lehrling sind vom Alter abhängig (`gilt_als_erteilt_nur_klasse_c`)“ (Z. 36) bzw. „Nur die Klasse C und der Lehrling machen das Alter erheblich: für jede andere Klasse ist das Ergebnis unabhängig von Alter und Lehrlingseigenschaft.“ (Z. 342).
- **Tatsächliche Aussage im Lean-Code:** `(hk : k ≠ .C) : giltAlsErteilt k p a l ae = giltAlsErteilt k p a' l' ae`. Wegen der Hypothese `k ≠ .C` sagt der Satz über Klasse `C` gar nichts aus. Dass bei `k = .C` und `l = false` (Nicht-Lehrling) das Alter unerheblich ist (`giltAlsErteilt .C p a false ae = giltAlsErteilt .C p a' false ae`), wird weder hier noch in einem anderen Satz des Moduls bewiesen (auch das `example` in Z. 355 setzt `l = true`).

### 3.3 `zulassungPraxis_vor_abschluss` und `wiedererteilung_vor_erloeschen` ohne `∀` unter „Aussagen mit `∀`“
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeilen 20, 29, 34–35), `zulassungPraxis_vor_abschluss` (Zeilen 225–228) und `wiedererteilung_vor_erloeschen` (Zeilen 335–338)
- **Behauptung in Prosa:** Unter der Überschrift `## Was bewiesen ist (Aussagen mit ∀; Beispiele stehen bei den Sätzen und in den Fragen)` werden beide Sätze allgemein formuliert („Vor dem Abschluss der Ausbildung ist die Frist erfüllt“, „Ein Antrag vor dem Erlöschen gilt als rechtzeitig“), ohne sie als Einzelbeispiele zu kennzeichnen.
- **Tatsächliche Aussage im Lean-Code:** Beide Theoreme sind konkrete Einzelbeispiele über `decide` (`⟨2026, 12, 10⟩`/`⟨2026, 1, 1⟩` bzw. `⟨2023, 7, 12⟩`/`⟨2023, 1, 1⟩`) und enthalten keinen Allquantor. Zwar reicht ein Gegenbeispiel zum Nachweis der Modellgrenze, doch stimmt die Einordnung als `∀`-Aussage nicht mit dem Satztyp überein (die universelle Form folgt vielmehr implizit aus `zulassungPraxis_ja_gdw` bzw. `wiedererteilung_in_frist`, die keine Untergrenze fordern).

### 3.4 Dieselbe Modellgrenze bei `theorieGiltNoch` unerwähnt und im Docstring verdeckt
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Befunde` (Zeilen 62–64) und `theorie_gilt_frueher` (Zeilen 267–275)
- **Behauptung in Prosa:** `## Befunde` führt unter „Modellgrenzen, die als Sätze stehen“ nur § 10 Abs 2 (`zulassungPraxis`) und § 10 Abs 4 (`ohneGutachtenWiedererteilung`) als Fristen an, die nur das Ende und nicht den Beginn prüfen. Der Docstring von `theorie_gilt_frueher` (Z. 267–268) formuliert: „wer die Praxis am Tag `h'` ablegen darf, durfte es an jedem Tag `h` davor (soweit die Theorie schon bestanden war).“
- **Tatsächliche Aussage im Lean-Code:** `theorieGiltNoch t heute` prüft laut Beweis von `theorie_gilt_noch_gdw_zulassung` (Z. 264–265) und `theorie_gilt_frueher` (Z. 271–275) ebenfalls ausschließlich `Datum.le heute (Datum.plusMonate t 18)` und hat keine Hypothese `Datum.toTag t ≤ Datum.toTag h`. Damit liefert `theorieGiltNoch` auch für Daten *vor* Bestehen der Theorieprüfung `true` (z. B. `t = ⟨2026, 12, 10⟩`, `h = ⟨2026, 1, 1⟩`). Die Klammer „(soweit die Theorie schon bestanden war)“ steht nicht in der Satzhypothese, und die fehlende Untergrenze wird in `## Befunde` nicht offengelegt.

### 3.5 Weggelassene wesentliche Bedingungen bei 29 bzw. 15 Kalendertagen im Kopf und in `## Befunde`
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeilen 38–40) und `## Befunde` (Zeile 60) zu `vorlaeufig_tage` (Zeilen 361–363) und `feststellungsantrag_tage` (Zeilen 383–385)
- **Behauptung in Prosa:** „Er gilt an genau 29 Kalendertagen (dem Tag der Aushändigung und den 28 folgenden, `vorlaeufig_tage`) […] der Antrag auf Feststellung ist an genau 15 Kalendertagen möglich (`feststellungsantrag_tage`).“ (Z. 38–40); „Der vorläufige Führerschein gilt 29 Kalendertage, wenn der Tag der Aushändigung mitzählt“ (Z. 60).
- **Tatsächliche Aussage im Lean-Code und Gesetz:** `vorlaeufig_tage` fixiert `zugestellt = false` und `ausweis = true` (`vorlaeufigGilt aush heute false true = true ↔ …`); nach § 13 Abs 2 FSG gilt der vorläufige Führerschein nur **längstens** vier Wochen (er endet früher mit Zustellung des Führerscheins und gilt nur mit gültigem amtlichem Lichtbildausweis). Ebenso fixiert `feststellungsantrag_tage` das erste Argument auf `true` (nur bei Befristung, Beschränkung oder Auflage nach § 13 Abs 1 Satz 4 FSG). Die Docstrings der Sätze selbst nennen diese Bedingungen, Kopf und Befund verkürzen sie jedoch zu unbedingten Aussagen.

### 3.6 `frage_praxis_frist`: Zweite 18-Monate-Frist (§ 11 Abs 6 Satz 2) und Nachweis nach § 3 Abs 1 Z 5 übergangen
- **Datei / Deklaration:** `AustrianLawLean/Fragen/Fahrpruefung.lean`, `frage_praxis_frist` (Zeilen 16–23)
- **Behauptung in Prosa:** Frage: „Ich habe die Theorieprüfung bestanden und am 10. Juni 2025 die Ausbildung in der Fahrschule abgeschlossen. Bis wann darf ich zur praktischen Prüfung antreten?“ Antwort: „Ja, bis zum 10. Dezember 2026 (18 Monate nach dem Abschluss der Ausbildung, § 10 Abs 2 FSG; Lesart: Tag gleicher Benennung); am 11. Dezember 2026 nicht mehr, auch wenn der übrige Nachweis noch offen wäre.“
- **Tatsächliche Aussage im Lean-Code und Gesetz:**
  1. Nach § 11 Abs 6 Satz 2 FSG verfällt die theoretische Prüfung, wenn die praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der theoretischen Prüfung bestanden wird. Da die Frage das Datum der Theorieprüfung nicht nennt, kann diese Frist deutlich vor dem 10. Dezember 2026 ablaufen (Gegenbeispiel: Theorie bestanden am 1. März 2025 → Verfall nach dem 1. September 2026, sodass ein Antritt am 10. Dezember 2026 unzulässig ist). Der Satz prüft nur `zulassungPraxis` (§ 10 Abs 2), nicht `theorieGiltNoch`.
  2. Für das `.ja` am 10. Dezember 2026 setzt der Satz das zweite Argument fest auf `.ja` (`zulassungPraxis true .ja ⟨2025, 6, 10⟩ ⟨2026, 12, 10⟩ = .ja`), obwohl die Frage den Nachweis gemäß § 3 Abs 1 Z 5 FSG (Unterweisung in lebensrettenden Sofortmaßnahmen) nicht erwähnt und die Antwort ihn für die Zulassung bis 10. Dezember 2026 nicht als Voraussetzung benennt.

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Off-by-one um eine Woche im Wochentagsbeispiel
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Befunde` (Zeile 58)
- **Behauptung:** „Wer am Montag nicht besteht, darf frühestens am Sonntag der **übernächsten** Woche wiederholen (`wiederholung_wochentag`: 13 Tage später ist der Vortag des Prüfungswochentags)“
- **Tatsächliche Rechnung:** 13 Tage nach einem Montag (Tag 0) liegt der Sonntag der **nächsten** Woche (Tag 13; Beispiel: Montag, 7. Dezember 2026 → Sonntag, 20. Dezember 2026). Der Sonntag der übernächsten Woche wäre erst 20 Tage später (27. Dezember 2026).

### 4.2 Aussage im falschen Docstring bei `feststellungsantrag_tage`
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `feststellungsantrag_tage` (Zeilen 381–388)
- **Behauptung im Docstring (Z. 382):** „Ohne Einschränkung nie (für alle Daten).“
- **Tatsächliche Aussage im Lean-Code:** `feststellungsantrag_tage` setzt das erste Argument fest auf `true`; der Fall ohne Einschränkung (`false`) wird erst im nachfolgenden Satz `feststellungsantrag_ohne_einschraenkung` (Zeilen 390–394) bewiesen.

### 4.3 „Tag gleicher Benennung“ unterschlägt die Klemmregel; „Sperre endet“ ungenau
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `zulassungPraxis_nach_frist` (Zeile 182), `## Was bewiesen ist` (Zeile 32) und `taeuschung_laenge` (Zeilen 277–281)
- **Behauptung:** Beide Docstrings beschreiben `Datum.plusMonate d 18` pauschal als „Tag gleicher Benennung“, was bei Monatsenden ohne entsprechenden Tag im Zielmonat nicht zutrifft (z. B. 31. August → 28./29. Februar, 31. März → 30. September; dort greift die Klemmregel). Außerdem spricht `taeuschung_laenge` (Z. 32, 277) davon, die Sperre „endet 547 bis 551 Tage nach dem Abbruch“, während `taeuschungWiederholungFruehestens` den **ersten wieder zulässigen Prüfungstag** bezeichnet (die 18-Monate-Sperre selbst läuft nach 546–550 Tagen ab; der Klammerzusatz in Z. 278 stellt dies klar).

### 4.4 Klassenliste `(C1, C, D1, D)` in `grundqualifikation_ist_45_plus_45` nicht im Satztyp
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `## Was bewiesen ist` (Zeile 24) und `grundqualifikation_ist_45_plus_45` (Zeilen 144–148)
- **Behauptung:** Docstring und Kopf nennen die Klassen `C1, C, D1, D`.
- **Tatsächliche Aussage im Lean-Code:** Der Satz beweist nur `pruefungsfahrtMitGrundqualifikation k = some x → pruefungsfahrtMinuten k = some 45 ∧ x = 45 + 45`, nicht aber, welche Klassen genau `some x` liefern (das `example` in Z. 153 prüft nur `.C`).

### 4.5 Falsche Satzzählung in `pruefungsfahrzeug_selbst`
- **Datei / Deklaration:** `AustrianLawLean/FSG/PruefungAllaussagen.lean`, `pruefungsfahrzeug_selbst` (Zeile 413)
- **Behauptung:** `§ 12 Abs 2 Satz 2: Die angestrebte Klasse ist immer zulässig (für jede Klasse).`
- **Gesetzeswortlaut (`NOR40277338`):** Die Prüfung auf Fahrzeugen der angestrebten Klasse ist in **§ 12 Abs 2 Satz 1** (und § 11 Abs 3 Satz 2) geregelt; § 12 Abs 2 Satz 2 enthält nur die Ausnahmen C für C1 und D für D1.

### 4.6 Unschärfen bei Fachbegriffen und Antwortformulierung in `Fragen/Fahrpruefung.lean`
- **Datei / Deklaration:** `AustrianLawLean/Fragen/Fahrpruefung.lean`, `frage_praxis_frist` (Zeile 17) und `frage_vorlaeufiger` (Zeilen 35–36)
- **Befund:**
  - In `frage_praxis_frist` (Z. 17) beginnt die Antwort auf eine „Bis wann…?“-Frage mit „Ja, bis zum 10. Dezember 2026“ und nennt den Nachweis gemäß § 3 Abs 1 Z 5 FSG nur unbestimmt „der übrige Nachweis“.
  - In `frage_vorlaeufiger` (Z. 35–36) fehlt beim gesetzlichen Fachbegriff des § 13 Abs 2 Satz 3 FSG das Wort „gültigen“ („amtlichen Lichtbildausweis“ statt „gültigen, amtlichen Lichtbildausweis“) sowie der Hinweis auf den räumlichen Geltungsbereich („innerhalb Österreichs“, § 13 Abs 2 Satz 1 FSG).

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 6, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Docstring von `frist_18_monate_beispiele` korrigiert: Die Klemmregel greift am 31. Juli nicht; die 546 Tage kommen von zwei Februaren mit je 28 Tagen. |
| 3.1 | Neuer Satz `pruefungsfahrt_25_oder_45` (jede Klasse außer AM und F), Docstring von `pruefungsfahrt_ohne_mindestdauer` auf die eine Richtung beschränkt. |
| 3.2 | Neuer Satz `gilt_als_erteilt_ohne_lehrling` (ohne Lehrling in jeder Klasse unabhängig vom Alter); Kopf entsprechend. |
| 3.3 | Kopf und Befunde kennzeichnen `zulassungPraxis_vor_abschluss` und `wiedererteilung_vor_erloeschen` als Beispiele ohne ∀ (die allgemeine Form folgt aus `zulassungPraxis_ja_gdw` und `wiedererteilung_in_frist`). |
| 3.4 | Neues Beispiel `theorie_gilt_vor_bestehen`; Modellgrenze für `theorieGiltNoch` im Kopf, in den Befunden und im Docstring von `theorie_gilt_frueher` genannt (Hypothese des Moduls wie bei den anderen: Eingabe setzt Bestehen voraus). |
| 3.5 | Kopf und Befund nennen jetzt die Bedingungen (nicht zugestellt, Lichtbildausweis; Befristung, Beschränkung oder Auflage) und „längstens“. |
| 3.6 | `frage_praxis_frist` nennt jetzt das Datum der Theorie, den Nachweis nach § 3 Abs 1 Z 5 und prüft `theorieGiltNoch` mit. |
| 4.1 | „übernächsten“ durch „nächsten“ ersetzt (Montag plus 13 Tage ist der Sonntag der nächsten Woche). |
| 4.2 | Docstring von `feststellungsantrag_tage` verweist für den Fall ohne Einschränkung auf `feststellungsantrag_ohne_einschraenkung`. |
| 4.3 | „Tag gleicher Benennung“ durch „Ende der Monatsfrist (`Datum.plusMonate`)“ ersetzt; bei `taeuschung_laenge` „frühester Tag der Wiederholung“ statt „Sperre endet“. |
| 4.4 | Neuer Satz `grundqualifikation_klassen` (genau C1, C, D1, D). |
| 4.5 | Docstring von `pruefungsfahrzeug_selbst` auf § 12 Abs 2 Satz 1 berichtigt. |
| 4.6 | Frage zum vorläufigen Führerschein: „gültigen, amtlichen Lichtbildausweis“ und „innerhalb Österreichs“; Antwort der Praxisfrage beginnt nach Neufassung mit der Zulassung am 10. Dezember 2026. |
