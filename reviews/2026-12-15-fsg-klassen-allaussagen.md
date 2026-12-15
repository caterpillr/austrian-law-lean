# Semantische Prüfung: `FSG/KlassenAllaussagen.lean` und `Fragen/FuehrerscheinKlassen.lean`

## Prüfbasis und Umfang

Geprüft wurden die neuen und geänderten Dateien gemäß `SKILL.md` (Prüfachse 1 und Prüfachse 2):
- `AustrianLawLean/FSG/KlassenAllaussagen.lean`
- `AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`
- `site/befunde.md` (neuer Eintrag zu `FSG/KlassenAllaussagen.lean`)
- `site/module.md` (neuer Tabelleneintrag)

**Hinweis zur Prüfgrundlage:** `AustrianLawLean/FSG/Klassen.lean` sowie der RIS-Wortlaut von § 2 FSG (`NOR12041210`) lagen im Prüfverzeichnis nicht vor (`sources.txt`: `not available: NOR12041210`). Die Prüfung der Tabellen `umfasst_a1` … `umfasst_d` gegen die Definitionen in `FSG/Klassen.lean` ist insoweit mittelbar über die `decide`-Beweise gesichert; der Abgleich mit § 2 Abs 1 und Abs 3 FSG erfolgte anhand der gesetzlichen Systematik.

## Kurzantworten zu den Prüffragen (1)–(5)

1. **Prosa ↔ Satz:** Überwiegend sauber quantifiziert (alle zentralen Sätze sind über `f : Fahrzeug` allquantifiziert, `deckt_einzel`, `mem_alleKlassen`, `umfasst_a1`–`umfasst_d`, `motorrad_nicht_am` und `kraftwagen_nicht_am_f` sind als Entfaltungen ausgewiesen). Unstimmigkeiten bestehen jedoch in `## Befunde` von `KlassenAllaussagen.lean` (`deckt_a_gdw`, „echte Kette“ bei `kette_a1_a2_a`), in `site/befunde.md` (fehlende A1-Bedingung beim abgeleiteten Motorrad) sowie in `Fragen/FuehrerscheinKlassen.lean` (fehlende A1-Bedingungen in Frage/Antwort 1).
2. **Tabellen `umfasst_a1` … `umfasst_d` gegen § 2 Abs 3 Z 1–7 FSG:** Die bewiesenen Mengen stimmen mit § 2 Abs 3 Z 1–7 FSG überein:
   - `umfasst_a1`: `{A1, AM}` (Z 7)
   - `umfasst_a2`: `{A2, A1, AM}` (Z 2, Z 7)
   - `umfasst_a`: `{A, A2, A1, AM}` (Z 1, Z 7)
   - `umfasst_b`: `{B, AM}` (Z 7)
   - `umfasst_c1`: `{C1, F, AM}` (Z 4, Z 7)
   - `umfasst_c`: `{C, C1, F, AM}` (Z 3, Z 4, Z 7)
   - `umfasst_d`: `{D, D1, AM}` (Z 5, Z 7)
   Für alle sieben betrachteten Klassen fällt die einstufige Lesart von `umfasst` mit dem transitiven Abschluss zusammen (da Z 1 A1 und A2 direkt nennt, Z 4 C1 und C für F direkt nennt und Z 7 AM für jede Klasse außer AM einschließt). Bei `deckt_c1_kraftwagen` und `deckt_c_kraftwagen` fällt Klasse F nur deshalb heraus, weil das Modell in `kraftwagen_nicht_am_f` die Fahrzeugart `.kraftwagen` von den F-Fahrzeugen trennt (dies ist als Entfaltung ausgewiesen).
3. **Antworten der drei Fragen:** Die Fragen kennzeichnen „nach dem Modell“ und verweisen auf den Kopf von `FSG.Klassen`. Frage 1 (`frage_a2_abgeleitetes_motorrad`) ist jedoch unehrlich/unvollständig, weil sie nur „11 kW“ nennt, in der Antwort aber stillschweigend die übrigen A1-Grenzen (≤ 125 ccm, ≤ 0,1 kW/kg) unterstellt. Frage 3 (`frage_c1_7501_kg`) formuliert den Verweis auf `c1_nie_ueber_7500` zu breit (C deckt nicht jeden Kraftwagen > 7500 kg, z. B. Omnibusse > 8 Fahrgastplätze).
4. **Aussagen über Rechtslage über das Modell hinaus:** Im Dateikopf von `KlassenAllaussagen.lean` (Zeile 8) und in `Fragen/FuehrerscheinKlassen.lean` wird korrekt auf das Modell eingeschränkt; im ersten Punkt von `## Befunde` (`KlassenAllaussagen.lean`, Zeilen 17–18) wird diese Einschränkung jedoch verlassen („Wer nur A1 besitzt, darf ein Fahrzeug lenken …“).
5. **Lesart-Kennzeichnung:** Fehlt sowohl in `KlassenAllaussagen.lean` als auch in `Fragen/FuehrerscheinKlassen.lean`, obwohl `## Rechtsprechung` ausdrücklich „Keine“ ausweist und `site/befunde.md` (Zeile 379) selbst von „Lesart des Modells“ spricht.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde. Alle Ungleichungen (`11000 < f.leistungWatt`, `35000 < f.leistungWatt`, `7500 < f.gesamtmasseKg`, `3500 < f.gesamtmasseKg`) und Implikationen/Äquivalenzen (`→`, `↔`) haben die korrekte Richtung.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`, Zeilen 15–21 (`frage_a2_abgeleitetes_motorrad`)**
   - **Behauptung:** Die Frage lautet: *„Ich habe nur die Klasse A2. Darf ich ein Motorrad mit 11 kW lenken, das von einem Fahrzeug mit mehr als doppelter Leistung abgeleitet ist (also selbst nicht in die Klasse A2 fällt)?“* Die Antwort lautet pauschal: *„Ja, nach dem Modell: Das Motorrad fällt in die Klasse A1 (bis 125 ccm, 11 kW, 0,1 kW/kg) … Das gilt für jedes solche Motorrad (`a2_abgeleitet_nur_ueber_a1`).“*
   - **Tatsächliche Aussage im Lean-Code:** `a2_abgeleitet_nur_ueber_a1` (`KlassenAllaussagen.lean`, Zeilen 152–155) setzt ausdrücklich `h1 : a1Motorrad f = true` voraus (also zusätzlich `hubraumCcm ≤ 125` und `leistung/eigengewicht ≤ 0,1 kW/kg`). `frage_a2_abgeleitetes_motorrad` beweist nur das Einzelbeispiel mit `hubraumCcm := 125` und `eigengewichtKg := 110`.
   - **Gegenbeispiel:** Ein Motorrad mit `hubraumCcm := 250, leistungWatt := 11000, eigengewichtKg := 150, abgeleitetVonDoppelterLeistung := true` (oder `hubraumCcm := 125, leistungWatt := 11000, eigengewichtKg := 100`, also `0,11 kW/kg > 0,1 kW/kg`) erfüllt alle Angaben der Frage, fällt aber weder in A1 noch in A2 (`deckt [.A2] = false`). Die Antwort müsste „Ja, sofern es auch die übrigen A1-Grenzen (höchstens 125 ccm und höchstens 0,1 kW/kg) einhält“ lauten.

2. **`site/befunde.md`, Zeile 379 (Eintrag zu `FSG/KlassenAllaussagen.lean`)**
   - **Behauptung:** *„Was `FSG/Klassen.lean` nur an einem Beispiel zeigte, gilt für jedes Motorrad: Wer nur A2 besitzt, ist für alles in A2, A1 und AM gedeckt, auch für ein von einem Fahrzeug mit mehr als doppelter Leistung abgeleitetes Motorrad, das selbst nicht in A2 fällt …“*
   - **Tatsächliche Aussage im Lean-Code:** `a2_abgeleitet_nur_ueber_a1` beweist die Deckung durch `[.A2]` nur unter der Voraussetzung `a1Motorrad f = true`. Die Einschränkung auf die Klasse A1 fehlt im Fließtext (und auch die Überschrift „das abgeleitete 11-kW-Motorrad“ unterschlägt Hubraum und Leistungsgewicht).
   - **Gegenbeispiel:** Ein auf 35 kW gedrosseltes Motorrad, das von einem 80-kW-Motorrad abgeleitet ist (oder ein 11-kW-Motorrad mit 250 ccm), fällt selbst nicht in A2 und ist durch `[.A2]` **nicht** gedeckt (`deckt [.A2] = false`).

3. **`AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeilen 17–19 (`## Befunde`, erster Punkt zu `deckt_a1_gdw`, `deckt_a2_gdw`, `deckt_a_gdw`)**
   - **Behauptung:** *„Wer nur A1 besitzt, darf ein Fahrzeug lenken, das in A1 oder in AM fällt; wer nur A2 besitzt, eines in A2, A1 oder AM; wer nur A besitzt, eines in A (also jedes Motorrad und jedes Dreirad) oder AM.“*
   - **Tatsächliche Aussage im Lean-Code:**
     1. *Über das Modell hinausgehende Rechtsbehauptung:* „darf ein Fahrzeug lenken“ behauptet eine rechtliche Erlaubnis, während `deckt_a1_gdw`–`deckt_a_gdw` nur `deckt [k] f = true` im Modell beweisen (im Widerspruch zur eigenen Klarstellung in Zeile 8, dass nur eine Modelleigenschaft und keine eigene Aussage des Gesetzes bewiesen wird).
     2. *Nicht mitbewiesene Aussage zu Klasse A und Dreirädern:* `deckt_a_gdw` (Zeilen 129–131) beweist `inKlasse .A f = true ∨ inKlasse .A2 f = true ∨ inKlasse .A1 f = true ∨ inKlasse .AM f = true`, aber nicht, dass `inKlasse .A` „jedes Motorrad und jedes Dreirad“ enthält. Das Modul beweist überhaupt keinen Satz für Dreiräder; zudem fallen dreirädrige Kraftfahrzeuge bis 15 kW nach § 2 Abs 1 Z 2 lit b FSG in die Klasse A1 (nicht in A nach Z 4) und werden von A erst über `umfasst .A .A1` mitabgedeckt.

4. **`AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeilen 3–42 (Dateikopf) und `AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`, Zeilen 3–8 (Dateikopf) — fehlende Lesart-Kennzeichnung**
   - **Behauptung / Auslassung:** `KlassenAllaussagen.lean` nennt unter `## Rechtsprechung` ausdrücklich „Keine“ (Zeile 34) und stützt zentrale Befunde auf die einstufige Tabelle `umfasst` sowie auf die rein disjunktive Deckung `deckt [.A2]` über A1 trotz des Abgeleitet-Ausschlusses in § 2 Abs 1 Z 3 letzter Halbsatz FSG. Weder `KlassenAllaussagen.lean` noch `FuehrerscheinKlassen.lean` kennzeichnen dies als **Lesart** (anders als `site/befunde.md`, Zeile 379, das ausdrücklich „Lesart des Modells“ schreibt).
   - **Begründung:** Ohne Rechtsprechung ist das Ergebnis zu abgeleiteten A1-Motorrädern bei alleinigem A2-Besitz (sowie die einstufige Abbildung von § 2 Abs 3 FSG) eine dokumentationspflichtige Lesart des Modells und sollte im Kopf beider `.lean`-Dateien ausdrücklich als solche gekennzeichnet werden.

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeile 24 (`## Befunde`, dritter Punkt zu `kette_a1_a2_a`)**
   - **Behauptung:** *„Die Ordnung A1, A2, A ist für Motorräder eine echte Kette: was A1 deckt, deckt A2, was A2 deckt, deckt A (`kette_a1_a2_a`).“*
   - **Tatsächliche Aussage im Lean-Code:** `kette_a1_a2_a` (Zeilen 196–203) beweist nur die schwachen Implikationen `(deckt [.A1] f = true → deckt [.A2] f = true) ∧ (deckt [.A2] f = true → deckt [.A] f = true)`, nicht die Echtheit (echte Teilmengenbeziehung). Die Trennbeispiele stehen nur in einem unbenannten `example` (Zeilen 206–211).

2. **`AustrianLawLean/FSG/KlassenAllaussagen.lean`, Zeilen 205–211 (`example` zu `a1_besitz_grenze` und `a2_besitz_grenze`)**
   - **Behauptung / Auslassung:** Das Grenzbeispiel prüft die 11-kW-Schwelle beidseitig (`11000 W` gedeckt, `11001 W` nicht mehr durch A1 gedeckt), die 35-kW-Schwelle für A2 aber nur einseitig (`11001 W` gedeckt, `35001 W` nicht mehr gedeckt).
   - **Vorschlag:** Ergänzung des oberen noch passenden Randwerts `35000 W` (z. B. `leistungWatt := 35000, eigengewichtKg := 175` mit `deckt [.A2] = true`) zur beidseitigen Absicherung der 35-kW-Grenze.

3. **`AustrianLawLean/Fragen/FuehrerscheinKlassen.lean`, Zeilen 23–25 und 31–37 (`frage_a2_36_kw`, `frage_c1_7501_kg`)**
   - **Behauptung:** In `frage_c1_7501_kg` heißt es: *„darüber ist die Klasse C nötig, und diese deckt auch die Kraftwagen der Klasse C1. Das gilt für jeden Kraftwagen über 7500 kg (`c1_nie_ueber_7500`).“* — `c1_nie_ueber_7500` beweist jedoch nur `deckt [.C1] f = false`, nicht dass C jeden Kraftwagen über 7500 kg deckt (ein Omnibus mit z. B. `plaetze := 20, gesamtmasseKg := 8000` wird von C nicht gedeckt). Außerdem fehlt in `frage_a2_36_kw` (Zeile 23) in der Frage das Wort „nur“ (*„Ich habe die Klasse A2“* statt *„Ich habe nur die Klasse A2“*), obwohl `deckt [.A2]` den alleinigen Besitz von A2 prüft.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 4, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3, 1 (Frage 1: A1-Grenzen) | Frage und Antwort in `Fragen/FuehrerscheinKlassen.lean` nennen die Grenzen der Klasse A1 (höchstens 125 ccm, 11 kW, 0,1 kW/kg) und sagen, dass ein Motorrad, das sie nicht einhält (etwa 250 ccm), durch A2 nicht gedeckt ist. |
| Klasse 3, 2 (`site/befunde.md`) | Befund umformuliert: „Motorrad, das die Grenzen der Klasse A1 einhält, aber abgeleitet ist“; Überschrift ohne „11-kW“; Lesart genannt. |
| Klasse 3, 3 („darf“, Dreirad) | Kopf: „im Modell gedeckt“ statt „darf“; neuer Satz `a_deckt_jedes_dreirad` neben `a_deckt_jedes_motorrad`, Prosa zu A auf „A, A2, A1 oder AM“ umgestellt. |
| Klasse 3, 4 (Lesart) | Absatz „Lesart und Annahmen“ im Kopf von `FSG/KlassenAllaussagen.lean` (einstufige Tabelle, fällt für die sieben Klassen mit dem transitiven Abschluss zusammen; keine Rechtsprechung); in Frage 1 als Lesart genannt. |
| Klasse 4, 1 („echte Kette“) | Prosa: „Kette (die Implikationen)“; die Umkehrungen zeigt nur das Beispiel, ausdrücklich als Beispiel genannt. |
| Klasse 4, 2 (35 kW einseitig) | Beispiel um 35 000 W / 175 kg mit `deckt [.A2] = true` ergänzt, die obere Grenze steht jetzt beidseitig. |
| Klasse 4, 3 (Frage 3, „nur“) | Frage 2 „nur die Klasse A2“; Frage 3: der Verweis auf `c1_nie_ueber_7500` gilt nur für C1; ein Omnibus über acht Plätze fällt in D oder D1, nicht in C. |

Hinweis zur Prüfgrundlage: Dem Prüfer lagen `FSG/Klassen.lean` und der RIS-Wortlaut von § 2 FSG nicht vor; die Gegenprobe der Tabellen `umfasst_a1` bis `umfasst_d` gegen `umfasst` ist durch die `decide`-Beweise im Modul gesichert, der Wortlaut steht im Kopf von `FSG/Klassen.lean`.
