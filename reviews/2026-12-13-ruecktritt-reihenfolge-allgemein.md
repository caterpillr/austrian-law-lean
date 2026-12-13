# Semantische Prüfung: `KSchG/Reihenfolge.lean`, `Fragen/Konsumentenschutz.lean` und `KSchG/Ruecktritt.lean`

Geprüfte Dateien:
- `AustrianLawLean/KSchG/Reihenfolge.lean` (neu)
- `AustrianLawLean/Fragen/Konsumentenschutz.lean` (`frage_reihenfolge_schaltjahr`, `frage_reihenfolge_juni`)
- `AustrianLawLean/KSchG/Ruecktritt.lean` (geänderte Prosa in `## Befunde`)
- `site/befunde.md`, `site/module.md` (Ergänzungen zum neuen Modul)

Quellenabgleich: RIS `NOR40204682` (§ 3 KSchG, Fassung seit 1. Jänner 2019), `NOR12018626` (§ 902 ABGB).

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

Keine Funde.

---

## Klasse 4 — Kleinere Unschärfen

### 1. Unvollständige Satzzuordnung in `site/befunde.md`
- **Datei / Stelle:** `site/befunde.md`, Zeile 73
- **Bezeichner:** `abweichung_iff` (aus `AustrianLawLean.KSchG.Reihenfolge`)
- **Behauptung im Text:** „Beginnt die Rücktrittsfrist nach § 3 Abs 1 KSchG vom 15. bis 28. Februar und ist das Beginn- oder das Folgejahr ein Schaltjahr, endet sie je nach Reihenfolge (erst Monate oder erst Tage) um genau einen Tag verschieden, sonst nie (für jedes Datum ab 2000 bewiesen, `abweichung_iff`).“
- **Tatsächliche Aussage im Lean-Code:** `KSchG.Reihenfolge.abweichung_iff` (`AustrianLawLean/KSchG/Reihenfolge.lean`, Zeilen 216–218) beweist nur die Ungleichheit (`langesEnde .tageZuerst d ≠ langesEnde .monateZuerst d ↔ …`), also *dass* und *wann* die Lesarten abweichen, nicht die Größe „um genau einen Tag“. Die Differenz von genau einem Tag beweisen erst `tage_monate_allgemein`, `tage_spaeter_bei_schaltjahr_im_folgejahr`, `tage_frueher_bei_schaltjahr_im_beginnjahr` und `abweichung_hoechstens_ein_tag`.
- **Begründung / Korrekturvorschlag:** Neben `abweichung_iff` auch `tage_monate_allgemein` (oder `abweichung_hoechstens_ein_tag`) nennen, damit der Verweis die Aussage „um genau einen Tag“ mit abdeckt.

### 2. Unvollständige Satzzuordnung in `AustrianLawLean/KSchG/Ruecktritt.lean`
- **Datei / Stelle:** `AustrianLawLean/KSchG/Ruecktritt.lean`, Zeilen 94–98 (`## Befunde`)
- **Bezeichner:** `KSchG.Reihenfolge.abweichung_iff`
- **Behauptung im Text:** „Die beiden Reihenfolgen weichen nur bei einem Fristbeginn vom 15. bis 28. Februar ab, wenn genau eines der beiden Februare 29 Tage hat, und dann um einen Tag; der Beginn am 29. Februar ergibt beide Male dasselbe Ende (`reihenfolge_grenzen`, `reihenfolge_grenzen_schaltjahr`, `reihenfolge_maerz_gleich`). Die allgemeine Aussage für jeden gültigen Fristbeginn ab 2000 steht in `KSchG.Reihenfolge.abweichung_iff` …“
- **Tatsächliche Aussage im Lean-Code:** Auch hier deckt `KSchG.Reihenfolge.abweichung_iff` allein nur das „ob und wann“ (`≠`), nicht aber den unmittelbar zuvor genannten Zusatz „und dann um einen Tag“ (dieser folgt erst aus `KSchG.Reihenfolge.tage_monate_allgemein` bzw. `tage_spaeter_bei_schaltjahr_im_folgejahr` und `tage_frueher_bei_schaltjahr_im_beginnjahr`).
- **Begründung / Korrekturvorschlag:** `KSchG.Reihenfolge.tage_monate_allgemein` (oder `abweichung_hoechstens_ein_tag`) ergänzend nennen.

### 3. Unpassende Überschrift im Befund zu `gleich_ohne_schaltjahr`
- **Datei / Stelle:** `AustrianLawLean/KSchG/Reihenfolge.lean`, Zeile 34 (`## Befunde`)
- **Bezeichner:** `gleich_ausser_spaetfebruar`, `gleich_ohne_schaltjahr`
- **Behauptung im Text:** „**Ohne Februar im Spiel keine Abweichung (`gleich_ausser_spaetfebruar`, `gleich_ohne_schaltjahr`).**“
- **Tatsächliche Aussage im Lean-Code:**
  - `gleich_ohne_schaltjahr` (Zeilen 180–182) setzt `schaltjahr d.jahr = false` und `schaltjahr (d.jahr + 1) = false` voraus und gilt gerade auch bei einem Fristbeginn im Februar (wie das eigene Beispiel am 20. Februar 2025 in Zeile 264 zeigt).
  - `gleich_ausser_spaetfebruar` (Zeilen 172–173) gilt auch für den 1.–14. Februar und den 29. Februar.
  - Zudem durchläuft jede Frist von zwölf Monaten und 14 Tagen kalendarisch immer einen Februar.
- **Begründung / Korrekturvorschlag:** Die Überschrift trifft den Gegenstand von `gleich_ohne_schaltjahr` nicht genau; treffender wäre z. B. „Außerhalb des 15.–28. Februars oder ohne Schaltjahr keine Abweichung“.

---

## Geprüfte Schwerpunkte ohne Beanstandung

1. **Richtung der Abweichung, Grenzen und 29. Februar (`KSchG/Reihenfolge.lean`):**
   - `tage_monate_allgemein` (Zeilen 123–125): Bei Schaltjahr im Beginnjahr (`schaltjahr d.jahr = true`, `spaetFebruar d = true`) steht `+ 1` auf der Seite von `tageZuerst` (`tageZuerst + 1 = monateZuerst`, also endet `tageZuerst` einen Tag früher; Beispiel 15. 2. 2028 → 28. 2. 2029 vs. 1. 3. 2029). Bei Schaltjahr im Folgejahr (`schaltjahr (d.jahr + 1) = true`, `spaetFebruar d = true`) steht `+ 1` auf der Seite von `monateZuerst` (`tageZuerst = monateZuerst + 1`, also endet `tageZuerst` einen Tag später; Beispiel 17. 2. 2023 → 3. 3. 2024 vs. 2. 3. 2024).
   - `tage_spaeter_bei_schaltjahr_im_folgejahr`, `tage_frueher_bei_schaltjahr_im_beginnjahr`, `abweichung_hoechstens_ein_tag` und `schaltjahr_neunundzwanzig_gleich` stimmen alle exakt mit ihren Docstrings überein.
   - Die Grenzen 14./15. Februar und 28. Februar / 1. März sind im Beispielblock (Zeilen 273–282) beidseitig belegt; der 29. Februar im Schaltjahr ist durch `schaltjahr_neunundzwanzig_gleich` allgemein abgedeckt.
2. **Kalenderarithmetik von `plus14` (`KSchG/Reihenfolge.lean`, Zeilen 54–57):**
   - Alle drei Zweige (im selben Monat, Monatswechsel `monat < 12`, Jahreswechsel Dezember → Jänner mit `31`) sind für gültige Daten korrekt: Da jeder Monat mindestens 28 Tage hat und `d.tag ≤ tageImMonat d.jahr d.monat`, liegt `d.tag + 14 - tageImMonat` stets in `[1, 14]`, sodass nie ein Monat übersprungen wird. `plus14_spec` beweist zudem formal Gültigkeit und `toTag (plus14 d) = toTag d + 14` für alle gültigen Daten ab 2000.
3. **Zahlen und Daten der Fragen sowie Zählung 2 716:**
   - `frage_reihenfolge_schaltjahr` (`Fragen/Konsumentenschutz.lean`, Zeilen 89–92): Beginn 17. 2. 2023; `monateZuerst`: +12 Monate → 17. 2. 2024, +14 Tage (Februar 2024 hat 29 Tage) → 2. 3. 2024; `tageZuerst`: +14 Tage (Februar 2023 hat 28 Tage) → 3. 3. 2023, +12 Monate → 3. 3. 2024. Beide Daten und der Text stimmen exakt.
   - `frage_reihenfolge_juni` (`Fragen/Konsumentenschutz.lean`, Zeilen 100–102): Beginn 3. 6. 2025; `spaetFebruar` ist `false`, beide Lesarten enden am selben Tag.
   - Zählung in `2000..2399`: Im 400-Jahre-Zyklus liegen `100 - 4 + 1 = 97` Schaltjahre in `[2000, 2399]` und ebenso `97` Schaltjahre in `[2001, 2400]` (da sowohl 2000 als auch 2400 Schaltjahre sind). Da keine zwei aufeinanderfolgenden Jahre Schaltjahre sind (`schaltjahr_nicht_benachbart`), sind genau `97 + 97 = 194` Beginnjahre betroffen, jeweils an den `14` Tagen vom 15. bis 28. Februar: `97 × 2 × 14 = 2 716`. Dass die Zählung selbst in `Reihenfolge.lean` nicht bewiesen wird, ist in Zeile 36–37 ehrlich ausgewiesen.
4. **Wortlaut § 3 Abs 1 KSchG gegen RIS (`NOR40204682`):**
   - Das gekürzte Zitat zu § 3 Abs 1 Satz 4 KSchG in `KSchG/Reihenfolge.lean` (Zeilen 10–11) sowie Gesetzesnummer (`10002462`), NOR-Nummer (`NOR40204682`) und Inkrafttretensdatum (`1. Jänner 2019`) stimmen wörtlich mit `sources/NOR40204682.txt` überein. Das ABGB-Zitat zu § 902 Abs 2 (`NOR12018626`) in `KSchG/Ruecktritt.lean` (Zeile 100) stimmt ebenfalls wörtlich mit `sources/NOR12018626.txt` überein.
5. **Voraussetzungen (`d.gueltig = true`, `2000 ≤ d.jahr`):**
   - Alle allgemeinen Sätze in `KSchG/Reihenfolge.lean` tragen konsistent `d.gueltig = true` und `2000 ≤ d.jahr` (bzw. `schaltjahr j = true` und `2000 ≤ j` bei `schaltjahr_neunundzwanzig_gleich`). Die Einschränkung auf gültige Daten ab 2000 ist im Modulkopf (Zeile 16), in `## Befunde` (Zeile 36) und unter `## Nicht modelliert` (Zeile 43) sowie in `KSchG/Ruecktritt.lean` (Zeile 97) ehrlich ausgewiesen. (Hinweis: Einzelne Satz-Docstrings wie `abweichung_iff` oder `abweichung_hoechstens_ein_tag` wiederholen „ab 2000“ nicht gesondert, was aber durch `## Nicht modelliert` gedeckt ist.)

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 3

---

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 4, Nr. 1 (`site/befunde.md`) | Der Befund nennt jetzt auch `tage_monate_allgemein`, das die Größe „genau ein Tag“ beweist. |
| Klasse 4, Nr. 2 (`KSchG/Ruecktritt.lean`) | Die Prosa verweist zusätzlich auf `KSchG.Reihenfolge.tage_monate_allgemein`. |
| Klasse 4, Nr. 3 (Überschrift in `KSchG/Reihenfolge.lean`) | Überschrift ersetzt durch „Außerhalb des 15. bis 28. Februars oder ohne Schaltjahr keine Abweichung“; im selben Befund steht außerdem „gültigen Fristbeginn ab 2000“. |

Hinweis zum Prüfer: Die Prüfung ist mit Gemini 4 Neon (medium) erstellt.
