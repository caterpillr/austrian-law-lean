# Semantische Prüfung: `LMSVG/ValorisierungAllaussagen.lean` und neue Fragen in `Fragen/Lebensmittel.lean`

Geprüfte Dateien:
- `AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`
- `AustrianLawLean/Fragen/Lebensmittel.lean` (Zeilen 8, 68–84)
- `AustrianLawLean.lean`, `site/befunde.md`, `site/module.md` (Änderungen laut Diff)

## Gesamtergebnis der Schwerpunkte

1. **Prosa gegen Lean-Aussagen (Quantoren, 5-Cent-Schranke, „nie niedriger“, `runde_grenzen`):**
   - `runde_grenzen` (Z. 74–78): Die Richtung und Strenge beider Grenzen stimmen exakt. Division von `2 * d * r ≤ 2 * n + u * d` und `2 * n < 2 * d * r + u * d` durch `2 * d` ergibt `n / d - u / 2 < r ≤ n / d + u / 2`. Zahlenbeispiele: `15 / 1` mit `u = 10` ergibt `r = 20` (`10 < 20 ≤ 20`, Obergrenze mit Gleichheit); `149 / 10` mit `u = 10` ergibt `r = 10` (`9,9 < 10 ≤ 19,9`, Untergrenze strikt).
   - `valorisiert_nie_niedriger` (Z. 238–241) und `valorisiert_mono_index` (Z. 258–263): Die Voraussetzung `s.betragCent % rundungseinheitCent f = 0` ist in den Docstrings, in `## Befunde` und in `site/befunde.md` genannt und durch das Gegenbeispiel `unabgerundet_kann_sinken` (`14` Cent bei Index `1000 → 1021` werden auf `10` Cent gerundet) belegt.
   - `rundung_fassungen_hoechstens_fuenf_cent` (Z. 300–304): Mathematisch richtig und beidseitig scharf (`|r10 - r1| < 5,5` für ganze Zahlen impliziert `|r10 - r1| ≤ 5`; `1025,0` Cent ergibt `1030 - 1025 = 5`, `1024,5` Cent ergibt `1025 - 1020 = 5`).
   - Alle Bezeichner in Backticks in `## Was hier steht`, `## Befunde`, `site/befunde.md` und `site/module.md` existieren exakt unter diesen Namen.
2. **Richtung der Ungleichungen (`schwelle_prozent`):**
   - `51 * b < 50 * n ↔ b < n ∧ 2 * b < 100 * (n - b)` stimmt in beiden Richtungen. Zahlenbeispiele: Basis `1000`, Index `1020` (genau 2 %): `51 000 < 51 000` (falsch) und `2 000 < 2 000` (falsch); Index `1021` (2,1 %): `51 000 < 51 050` (wahr) und `2 000 < 2 100` (wahr); Index `900` (fallend): beide Seiten falsch.
3. **Lesart-Kennzeichnung:**
   - Der Dateikopf (Z. 8–9, 36) weist das gesamte Modul als Aussage über das Modell mit den Annahmen 1 bis 7 des Ausgangsmoduls aus; die Folgejahr-Sätze und `valorisiert_betrag_nahe_am_exakten` tragen den Hinweis `(Lesart, …)` direkt im Docstring. Bei `rundung_fassungen_hoechstens_fuenf_cent` und dem zugehörigen Punkt in `## Befunde` fehlt dieser lokale Hinweis (siehe Klasse 4).
4. **Jahresgrenzen (`fassung_gdw`, `regel_p62_nach_jahr`, `regel_p64_p66_nach_jahr`):**
   - `fassung_gdw` (Z. 287–294): exakt für alle gültigen Tage (`2026-12-31 → .bis2026`, `2027-01-01 → .ab2027`).
   - `regel_p64_p66_nach_jahr` (Z. 363–384): exakt und vollständig über alle drei Bereiche (`≤ 2012 → none`, `2013–2015 → some false`, `≥ 2016 → some true`), einschließlich der Ränder `2013-01-01` und `2016-01-01`.
   - `regel_p62_nach_jahr` (Z. 344–361): für `2018–2026` (`some false`) und `≥ 2027` (`some true`, inkl. `2027-01-01`) korrekt; die Jahre `≤ 2017` fehlen im Satz und sind im Docstring nicht erklärt (siehe Klasse 4).
5. **Neue Fragen in `AustrianLawLean/Fragen/Lebensmittel.lean`:**
   - `frage_valorisierung_zwei_prozent` beginnt korrekt mit „Nein:“, nennt die Lesart und passt zum Beispiel (kleine Unschärfe bei „jeden Basisindex“ ohne „ab 1“, siehe Klasse 4).
   - `frage_valorisierung_rundung_2027` ist eine Doppelfrage, deren zweiter Teil im Theorem selbst nicht mitbewiesen wird (siehe Klasse 3).

---

## Befunde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/Fragen/Lebensmittel.lean`, Zeilen 78–83 (`frage_valorisierung_rundung_2027`) — Doppelfrage nur zur Hälfte im Theorem bewiesen**
   - **Behauptung in Frage/Antwort:** Die Frage stellt zwei Teilfragen: (1) „Wie viel macht es aus, dass ab 2027 auf zwei Kommastellen statt auf volle zehn Cent gerundet wird“ und (2) „und kann der Unterschied größer als fünf Cent werden?“. Die Antwort verneint den zweiten Teil allgemein („nie mehr als fünf Cent“, mit Verweis auf `rundung_fassungen_hoechstens_fuenf_cent`).
   - **Tatsächliche Aussage im Lean-Code:** Das Theorem `frage_valorisierung_rundung_2027` beweist ausschließlich das konkrete Einzelbeispiel (`1030` gegen `1025` Cent bei `⟨1000, 1000⟩` und Index `1025`). Die allgemeine 5-Cent-Schranke ist nicht Teil des Theoremtyps, obwohl `AustrianLawLean.LMSVG.ValorisierungAllaussagen` in Zeile 78 eigens geöffnet wird (und im Theorem ungenutzt bleibt).
   - **Begründung:** Nach `SKILL.md` (Achse 2, Punkt 3) muss bei einer Doppelfrage der Lean-Typ beide Teile enthalten (z. B. durch ein drittes Konjunktionsglied mit der All-Aussage über `rundung_fassungen_hoechstens_fuenf_cent`).

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 344–347 (`regel_p62_nach_jahr`) — Unvollständige Beschreibung der Jahre vor 2018**
   - **Behauptung im Docstring:** „§ 62 hat bis zum 31. 12. 2026 keine Regel (2018 bis 2026 jeder Tag), ab dem 1. 1. 2027 jeder Tag eine.“
   - **Tatsächliche Aussage im Lean-Code:** Der Satz deckt nur `2018 ≤ d.jahr ≤ 2026` (`some false`) und `2027 ≤ d.jahr` (`some true`) ab. Aus dem Beweis (`have a : ¬ d.jahr < 2017`, `have b : ¬ d.jahr = 2017`) ist ersichtlich, dass die Definition für § 62 im Jahr 2017 eine unterjährige Grenze hat und davor `none` liefert. Anders als in `regel_p64_p66_nach_jahr` (wo `d.jahr ≤ 2012 → none` mitbewiesen und im Docstring benannt ist) fehlt sowohl `d.jahr ≤ 2016 → valorisierungsregel .paragraph62 d = none` als auch ein Hinweis auf `none` vor 2017 bzw. das Übergangsjahr 2017 im Docstring.

2. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 47–48 (`## Befunde`) und Zeilen 300–304 (`rundung_fassungen_hoechstens_fuenf_cent`) — Fehlender lokaler Lesart-Hinweis**
   - **Behauptung:** „Der Unterschied zwischen der Rundung bis 2026 und ab 2027 ist höchstens fünf Cent“ / „unterscheiden sich die Beträge höchstens um fünf Cent“.
   - **Begründung:** Die Schranke von 5 Cent gilt nur unter der kaufmännischen Rundung (Annahme 5 des Ausgangsmoduls); bei Ab- oder Aufrunden wären bis zu 9 Cent Unterschied möglich (Gegenbeispiel bei Abrunden: `1029,0` Cent ergibt `1020` gegen `1029`, also 9 Cent). Während der Dateikopf pauschal auf Annahmen 1–7 verweist und `site/befunde.md` sowie `Fragen/Lebensmittel.lean` die Lesart ausdrücklich nennen, fehlt der Hinweis `(Lesart, Annahme 5)` im Docstring von `rundung_fassungen_hoechstens_fuenf_cent` und im zweiten Punkt von `## Befunde` (im Unterschied zu den benachbarten Punkten 1 und 3).

3. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 182–184 (`valorisiere_basis_wandert`) — Docstring enger als die Hypothese**
   - **Behauptung im Docstring:** „Ändert sich der Betrag, ist der neue Basisindex der neue Index (nicht der alte Stand).“
   - **Tatsächliche Aussage im Lean-Code:** Die Voraussetzung ist `h : 51 * s.basisIndex < 50 * n` (Überschreiten der 2-%-Schwelle), nicht eine Betragsänderung. Wie `basis_wandert_betrag_bleibt` (Z. 190–192) unmittelbar danach zeigt, wandert der Basisindex auch dann, wenn der Betrag wegen der Rundung gleich bleibt (`10` Cent bei `1000 → 1021` bleibt `10` Cent, Basis wird `1021`). In `## Was hier steht` (Z. 23) ist es zutreffend formuliert („die Anpassung setzt den Basisindex auf den neuen Index“).

4. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 117–123 (`example` zur Rundung) — Ungenauer Beispieltext**
   - **Behauptung im Docstring:** „12,5 Cent (`125 / 10`) wird auf einen Cent aufgerundet (13), auf zehn Cent ebenso auf 10; 12,4 Cent auf 12 (bzw. 10)“.
   - **Tatsächliche Aussage im Lean-Code:** Erstens wird `12,5` Cent auf zehn Cent *ab*gerundet (nicht „ebenso“ aufgerundet). Zweitens prüft das `example` für `12,4` Cent nur `rundeKaufmaennisch 124 10 1 = 12`, nicht `rundeKaufmaennisch 124 10 10 = 10`.

5. **`AustrianLawLean/LMSVG/ValorisierungAllaussagen.lean`, Zeilen 415–418 (`bundestarif_genau_an_den_schwellen_nein`) — „beidseitig“ bei einseitigem Satz**
   - **Behauptung im Docstring:** „Befund (beidseitig, für jeden Betriebstyp): Genau an den Schwellen … gilt der Bundestarif nicht; jede Menge darunter ebenso.“
   - **Tatsächliche Aussage im Lean-Code:** Der Satz beweist nur eine Richtung (`g ≤ 1000 ∧ f ≤ 150_000 ∧ w ≤ 250 ∧ t ≤ 250 → bundestarif g f w z t = false`). Die Beidseitigkeit steht in `bundestarif_gdw`, nicht in diesem Satz.

6. **`AustrianLawLean/Fragen/Lebensmittel.lean`, Zeilen 70–76 (`frage_valorisierung_zwei_prozent`) — Fehlende Einschränkung „ab 1“ beim Basisindex (und ungenutztes `open`)**
   - **Behauptung im Docstring:** „Das Modell zeigt das für jeden Betrag und jeden Basisindex (`valorisiere_unter_schwelle`, `valorisiere_ueber_schwelle`)“.
   - **Tatsächliche Aussage im Lean-Code:** Beide zitierten Sätze setzen `hb : 0 < s.basisIndex` („jede Basis ab 1“) voraus; für `basisIndex = 0` liefert `valorisiere` `none`. Zudem wird `AustrianLawLean.LMSVG.ValorisierungAllaussagen` in Zeile 70 geöffnet, aber im Theorem nicht verwendet.

---

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 6

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3: `frage_valorisierung_rundung_2027` nur Einzelbeispiel | Das Theorem enthält jetzt als drittes Glied die Allaussage (höchstens fünf Cent Unterschied, aus `rundung_fassungen_hoechstens_fuenf_cent`). |
| Klasse 4, 1: `regel_p62_nach_jahr` ohne Jahre vor 2017 | Drittes Glied `d.jahr ≤ 2016 → none` ergänzt, Docstring nennt 2017 als Übergangsjahr; Beispiel um 31. 12. 2016 erweitert. |
| Klasse 4, 2: Lesart-Hinweis bei der Fünf-Cent-Schranke | Im Docstring und in den Befunden als Lesart (kaufmännische Rundung, Annahme 5) gekennzeichnet. |
| Klasse 4, 3: Docstring `valorisiere_basis_wandert` | Voraussetzung (Schwelle überschritten, Betrag kann gleich bleiben) benannt. |
| Klasse 4, 4: Beispieltext Rundung | Text berichtigt (12,5 Cent auf zehn Cent: 10), Beispiel um `124 10 10 = 10` ergänzt. |
| Klasse 4, 5: „beidseitig“ bei `bundestarif_genau_an_den_schwellen_nein` | Docstring nennt nur noch die Seite „nicht überschritten“ und verweist für die andere Seite auf `bundestarif_gdw`. |
| Klasse 4, 6: „jeden Basisindex“ und ungenutztes `open` | „ab 1“ ergänzt, `open` entfernt. |
