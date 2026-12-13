# Semantische Prüfung: `StVO/HaltenParkenAllaussagen.lean` und `Fragen/HaltenParkenAllgemein.lean`

Geprüfte Dateien:
- `AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`
- `AustrianLawLean/Fragen/HaltenParkenAllgemein.lean`
- mitgeänderte Verweise in `site/befunde.md` und `site/module.md`

Prüfgrundlage und Quellenumfang:
- Prüfmaßstab: `.agents/skills/semantische-pruefung/SKILL.md` (Klassen 1 bis 4).
- Verfügbare RIS-Quelle im Prüfverzeichnis: `sources/NOR40276985.txt` (§ 2 StVO 1960, Stand 01.10.2026).
- **Nicht im Prüfverzeichnis vorhanden:** `AustrianLawLean/StVO/HaltenParken.lean` sowie die RIS-Texte `NOR40245674` (§ 23 StVO) und `NOR40261448` (§ 24 StVO). Die Zitate aus § 2 Abs 1 Z 26–28 StVO wurden unmittelbar gegen `NOR40276985` geprüft; die Wortlaut-Zitate aus §§ 23, 24 StVO sowie der Kopf von `StVO/HaltenParken.lean` konnten mangels Vorliegen dieser Dateien nicht gegengeprüft werden und bleiben daher ohne Befund.

---

## Zusammenfassung zu den fünf Prüfpunkten

1. **Docstrings ↔ Sätze (Richtung, Quantoren, Ränder 500/1500/150/3500/600/250):**
   Alle Ungleichungsrichtungen (`<`, `≤`), Monotonierichtungen (`kreuzung_monoton`, `fahrstreifen_monoton`) und Randpunkte (600/601 s, 500 cm, 1500 cm, 250 cm, 150 cm, 3 500 kg) in den 22 Allaussagen sind mathematisch korrekt übersetzt (keine Klasse-1- oder Klasse-2-Funde). Es bestehen jedoch Überdehnungen bzw. Unschärfen in den Docstrings von `kurvig_offen`, `beispiele_allaussagen`, `schutzweg_pruefe` und in der Modulübersicht zu `art_halten_oder_parken` sowie eine fehlende Gegenseite bei `einbahn_gdw`.
2. **Gesetzeszitate gegen RIS-Texte:**
   - § 2 Abs 1 Z 27 und Z 28 (`HaltenParkenAllaussagen.lean`, Z. 51–58): Die Wiedergabe (höchstens zehn Minuten / Dauer einer Ladetätigkeit; wörtlich „längere als die in Z 27 angeführte Zeitdauer“) stimmt exakt mit `sources/NOR40276985.txt` überein.
   - §§ 23, 24 StVO (`„weniger als 5 m“`, `„5 m davor“`, `„innerhalb von 15 m“`, `„in jedem Fall“`, `„nicht mehr als 3 500 kg“`): Mangels `NOR40245674`, `NOR40261448` und `StVO/HaltenParken.lean` im Prüfverzeichnis nicht direkt prüfbar.
3. **Kennzeichnung von Lesarten:**
   - Randpunkt genau 5 m vor dem Schutzweg: als Lesart gekennzeichnet (`HaltenParkenAllaussagen.lean` Z. 12, 95; `HaltenParkenAllgemein.lean` Z. 25–26; `site/befunde.md` Z. 331).
   - Randpunkt genau 15 m an der Haltestelle: als Lesart gekennzeichnet (`HaltenParkenAllaussagen.lean` Z. 12, 130).
   - 2,50 m je Fahrstreifen (VwGH 93/02/0042): im Modulkopf als Lesart (`HaltenParkenAllaussagen.lean` Z. 12) und an den Sätzen/Fragen mit Fundstelle ausgewiesen (`fahrstreifen_gdw` Z. 144, `frage_fahrstreifen` Z. 35).
   - Gehsteig bis 3 500 kg: als Lesart mit Verweis auf die Spannung im Basismodul gekennzeichnet (`HaltenParkenAllaussagen.lean` Z. 31, 205; im einleitenden Absatz Z. 11–12 allerdings nur unter „Zahl des Wortlauts“ aufgeführt).
4. **Fragen (`HaltenParkenAllgemein.lean`):**
   Die vier Antworten (`frage_kreuzung`: Ja, `frage_schutzweg`: Offen, `frage_fahrstreifen`: Ja im Modell, `frage_laden`: Ja) sind inhaltlich richtig und nennen ihre Bedingungen. Der Modultitel verspricht jedoch eine Frage zur Haltestelle, die fehlt (Klasse 3); alle vier Fragen (und `site/befunde.md`) verwenden nicht existierende Bezeichner mit dem Dateinamen statt des Namespace (Klasse 4); bei `frage_kreuzung` und `frage_laden` weicht ein im Antworttext genannter Grenzwert vom geprüften Zahlenbeispiel ab (Klasse 4).
5. **Fehlende nützliche Allaussagen:** Siehe eigenen Abschnitt am Ende des Berichts.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 168–172 (`kurvig_offen`) — Klasse 3**
   - **Behauptung im Docstring (Z. 168–169):** „Für jede Restbreite bleibt lit d und lit e offen (der Rechtssatz gibt für Kurven nichts her); **nur die rechte Seite einer Einbahnstraße (`andere`) ist davon nicht betroffen.**“
   - **Tatsächliche Aussage im Lean-Code (Z. 170–171):**
     ```lean
     theorem kurvig_offen (f : Fahrbahn) (h : f ≠ .andere) (r : Nat) :
         zuWenigFahrstreifen f (freibleibendeFahrstreifen false r) = offen
     ```
   - **Begründung:** Der Satz setzt `h : f ≠ .andere` voraus und schließt `Fahrbahn.andere` damit lediglich aus. Dass `zuWenigFahrstreifen .andere (freibleibendeFahrstreifen false r) = nein` gilt (also die rechte Seite einer Einbahnstraße nicht betroffen ist), wird weder in `kurvig_offen` noch in einem anderen Satz des Moduls bewiesen.

2. **`AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 34 und Z. 222–241 (`beispiele_allaussagen`) — Klasse 3**
   - **Behauptung im Modulkopf (Z. 34) und Docstring (Z. 222):** „Jeder Satz hat unten ein Beispiel mit Zahlen (`beispiele_allaussagen`).“ / „Beispiele zu jedem Satz: …“
   - **Tatsächliche Aussage im Lean-Code (Z. 225–240):** Für sechs der 22 Allaussagen enthält `beispiele_allaussagen` kein einziges Zahlenbeispiel:
     - `schutzweg_mit_licht` (kein Beispiel mit `schutzwegBereich (some d) true`),
     - `schutzweg_auf` (kein Beispiel mit `schutzwegBereich (some 0) _`),
     - `haltestelle_ohne_betrieb` (kein Beispiel mit `haltestellenBereich _ false`),
     - `rad_nie` (kein Beispiel mit `hineinragenErlaubt .fahrrad …`),
     - `gehsteig_gewicht` (kein zulässiges Gewicht `kg ≤ 3500` bei `ja`, nur `3501`),
     - `gehsteig_offen` (kein Beispiel mit `gehsteigAufstellen offen _`).
   - **Begründung:** Der Anspruch „Jeder Satz hat unten ein Beispiel mit Zahlen“ ist nicht eingelöst; insbesondere fehlt für die 3 500-kg-Grenze (`gehsteig_gewicht`) die zulässige Seite im Beispielblock vollständig.

3. **`AustrianLawLean/Fragen/HaltenParkenAllgemein.lean`, Z. 4 (Modultitel) — Klasse 3**
   - **Behauptung in der Überschrift (Z. 4):** `# Fragen: Wie nah darf ich an Kreuzung, Schutzweg und Haltestelle parken? (für jeden Abstand)`
   - **Tatsächlicher Inhalt (Z. 16–50):** Die Datei enthält die vier Fragen `frage_kreuzung`, `frage_schutzweg`, `frage_fahrstreifen` und `frage_laden`. Eine Frage oder ein Satz zur **Haltestelle** (§ 24 Abs 1 lit e, `haltestellenBereich`) fehlt vollständig.
   - **Begründung:** Der Titel kündigt einen Themenblock („Haltestelle“) an, der im Modul nicht behandelt wird.

### Klasse 4 — Kleinere Unschärfen

4. **`AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 18 (Modulübersicht zu `art_halten_oder_parken`) — Klasse 4**
   - **Behauptung in `## Was bewiesen ist` (Z. 18):** „Beides zusammen: **nie beides** (`art_halten_oder_parken`).“
   - **Tatsächliche Aussage im Lean-Code (Z. 64):**
     ```lean
     theorem art_halten_oder_parken (d : Nat) (l : Bool) :
         art nein d l = .halten ∨ art nein d l = .parken
     ```
   - **Begründung:** Der Satz beweist **Vollständigkeit** (es tritt immer einer der beiden Fälle ein, kein `anhalten` und kein `offen` — wie im Docstring Z. 63 richtig formuliert), nicht die Exklusivität („nie beides“).

5. **`AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 12–13 und Z. 163–166 (`einbahn_gdw`) — Klasse 4**
   - **Behauptung im Modulkopf (Z. 12–13):** Jeder Satz zeige den Umschlagpunkt „auf beiden Seiten und für alle Werte“.
   - **Tatsächliche Aussage im Lean-Code (Z. 164):**
     ```lean
     theorem einbahn_gdw (r : Nat) :
         zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true r) = ja ↔ r < 250
     ```
   - **Begründung:** Da `Wertung` dreiwertig (`ja`, `nein`, `offen`) ist, folgt aus `≠ ja` für `250 ≤ r` allein noch nicht `= nein` (es könnte auch `offen` sein). Im Gegensatz zu `kreuzung_nein_gdw` und `gegenverkehr_nein_gdw` fehlt der entsprechende Gegenseiten-Satz `einbahn_nein_gdw` (`= nein ↔ 250 ≤ r`).

6. **`AustrianLawLean/Fragen/HaltenParkenAllgemein.lean`, Z. 17, 25, 36, 46 sowie `site/befunde.md`, Z. 331 — Klasse 4**
   - **Behauptung / Bezeichner in Backticks:**
     - `HaltenParkenAllgemein.lean` Z. 17: `HaltenParkenAllaussagen.kreuzung_gdw`
     - `HaltenParkenAllgemein.lean` Z. 25: `HaltenParkenAllaussagen.schutzweg_ohne_licht`
     - `HaltenParkenAllgemein.lean` Z. 36: `HaltenParkenAllaussagen.gegenverkehr_gdw`
     - `HaltenParkenAllgemein.lean` Z. 46: `HaltenParkenAllaussagen.art_halten_gdw`
     - `site/befunde.md` Z. 331: `StVO.HaltenParkenAllaussagen.kreuzung_gdw`
   - **Tatsächliche Deklarationsnamen:** `HaltenParkenAllaussagen.lean` öffnet in Z. 44 `namespace AustrianLawLean.StVO.HaltenParken`. Die Sätze heißen daher `StVO.HaltenParken.kreuzung_gdw`, `StVO.HaltenParken.schutzweg_ohne_licht`, `StVO.HaltenParken.gegenverkehr_gdw` und `StVO.HaltenParken.art_halten_gdw`. Unter `HaltenParkenAllaussagen.*` bzw. `StVO.HaltenParkenAllaussagen.*` existiert keine Deklaration.

7. **`AustrianLawLean/Fragen/HaltenParkenAllgemein.lean`, Z. 16–22 (`frage_kreuzung`) und Z. 44–49 (`frage_laden`) — Klasse 4**
   - **Behauptung im Antworttext:**
     - `frage_kreuzung` (Z. 18): „4,99 m sind verboten, 5,00 m nicht.“
     - `frage_laden` (Z. 45): „ohne Ladetätigkeit wäre es ab 601 Sekunden Parken“.
   - **Tatsächliche Aussage im Lean-Code:**
     - `frage_kreuzung` (Z. 19–21) prüft `480` und `500` (passend zur Frage nach 4,80 m, nicht aber den im Antworttext genannten Randwert `499`) und prüft nur `pruefe .halten`, obwohl die Frage nach „abgestellt“ (Parken) fragt.
     - `frage_laden` (Z. 47–48) prüft `1200` und `600`, nicht den im Antworttext genannten ersten Parken-Wert `601`.

8. **`AustrianLawLean/StVO/HaltenParkenAllaussagen.lean`, Z. 113–118 (`schutzweg_pruefe`) — Klasse 4**
   - **Behauptung im Docstring (Z. 113–114):** „Für jeden Abstand `d > 0` ohne Lichtzeichen: verboten nach lit c genau unter 500 cm, kein Verbot genau über 500 cm; bei genau 500 cm bleibt das Ergebnis `offen`.“
   - **Tatsächliche Aussage im Lean-Code (Z. 115–118):** Der Satz gilt für `pruefe .halten (lageNur .abs1c …)` — also nur für `.halten` und unter der Annahme, dass kein anderes Verbot in Frage steht. Anders als bei `kreuzung_pruefe` (Z. 82–83) erwähnt der Docstring diese beiden Einschränkungen nicht.

---

## Zu Prüfpunkt (5): Fehlende nützliche Allaussagen

Mit den vorhandenen Definitionen von `StVO/HaltenParken.lean` ließen sich noch folgende für Leser des Gesetzes aussagekräftige Allaussagen beweisen:

1. **Gegenseite zur Einbahnstraße links (`einbahn_nein_gdw`):**
   `zuWenigFahrstreifen .einbahnLinks (freibleibendeFahrstreifen true r) = nein ↔ 250 ≤ r` (schließt die Lücke aus Fund 5).
2. **Rechte Seite einer Einbahnstraße (`andere_nie`):**
   `zuWenigFahrstreifen .andere (freibleibendeFahrstreifen g r) = nein` (löst die unbewiesene Prosa-Behauptung in `kurvig_offen` aus Fund 1 ein).
3. **`pruefe`-Brückensätze für Haltestelle, Gegenverkehr, Einbahnstraße und für `.parken`:**
   Bisher reichen nur `kreuzung_pruefe` und `schutzweg_pruefe` in `pruefe` hinein — und beide nur für `.halten`. Für Leser des § 24 StVO ist gerade der strukturelle Unterschied zwischen Abs 1 (Halte- **und** Parkverbot: gilt für `.halten` und `.parken`, inkl. Haltestelle) und Abs 3 lit d/e (reines **Parkverbot**: gilt für `.parken`, aber **nicht** für `.halten`) eine zentrale Aussage, die sich direkt als Allaussage über `pruefe` beweisen lässt.
4. **Erzwungenes Anhalten (§ 2 Abs 1 Z 26):**
   Der Modulkopf (Z. 6) und `site/module.md` nennen `§ 2 Abs 1 Z 26 bis 28`, die `art_*`-Sätze decken aber nur `erzwungen = nein` ab. Ein Satz `art_anhalten (d : Nat) (l : Bool) : art ja d l = .anhalten` würde zeigen, dass erzwungenes Stehenbleiben unabhängig von Dauer und Ladetätigkeit immer Anhalten bleibt.
5. **Gegenseite / Offenheit beim Hineinragen auf Fußgängerflächen ab 150 cm (`fuss_nein_gdw` / `fuss_offen_gdw`):**
   Neben `fuss_unter` (`q < 150 → nein`) und `fuss_ja_gdw` (`= ja`) fehlt die Charakterisierung, wann ab 150 cm Querschnitt das Hineinragen sicher verboten (`= nein`) bzw. `offen` bleibt.
6. **Monotonie bei Schutzweg und Haltestelle (`schutzweg_monoton`, `haltestelle_monoton`):**
   Analog zu `kreuzung_monoton`: Wer näher steht als jemand im Verbotsbereich (beim Schutzweg ohne Lichtzeichen mit `0 < d ≤ d'`, bei der Haltestelle in Betriebszeit mit `d ≤ d'`), steht ebenfalls im Verbotsbereich.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 5

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 `kurvig_offen` (Prosa über `andere`) | Docstring verweist auf den neuen Satz `andere_nie` (`zuWenigFahrstreifen .andere …  = nein` für jeden Verlauf und jede Restbreite). |
| 2 `beispiele_allaussagen` deckt nicht jeden Satz | Beispielblock um `schutzweg_mit_licht`, `schutzweg_auf`, `haltestelle_ohne_betrieb`, `rad_nie`, `andere_nie`, `gehsteig_offen`, `gehsteig_gewicht` (3 500 kg zulässig), `art_anhalten` und die `pruefe`-Sätze erweitert; Kopf und Docstring sagen jetzt genau, welche Sätze (reine Monotonie- und Unabhängigkeitssätze) kein eigenes Beispiel haben. |
| 3 Fragen ohne Haltestelle | `frage_haltestelle` ergänzt (Offen bei genau 15 m). |
| 4 „nie beides“ | Kopf und Docstring: „Vollständigkeit“, nicht Exklusivität; Exklusivität folgt aus den Konstruktoren. |
| 5 `einbahn_nein_gdw` fehlt | Satz ergänzt. |
| 6 Bezeichner mit Dateinamen | Zu `StVO.HaltenParken.…` korrigiert (Fragen, Befund); der Link-Check des Gates ist grün. |
| 7 Grenzwerte in Antwort und Beispiel | `frage_kreuzung` prüft zusätzlich 499 cm, `frage_laden` zusätzlich 601 s; Antwortwort „als Halten geprüft“ ergänzt. |
| 8 `schutzweg_pruefe` Einschränkungen | Docstring nennt Halten und „nur lit c in Frage“. |
| Lücke 3 (`pruefe` für Haltestelle, Gegenverkehr, Parken/Halten) | `haltestelle_pruefe`, `gegenverkehr_pruefe` (Parken gegen Halten) ergänzt. |
| Lücke 4 (`art ja`) | `art_anhalten` ergänzt. |
| Lücke 5 (`fuss_nein_gdw` / offen) | Nicht ergänzt: `fuss_ja_gdw` und `fuss_unter` decken die für Leser relevanten Fälle; das Offen-Ergebnis folgt aus der Wertung des Aufrufers. |
| Lücke 6 (Monotonie Schutzweg, Haltestelle) | `schutzweg_monoton`, `haltestelle_monoton` ergänzt. |
