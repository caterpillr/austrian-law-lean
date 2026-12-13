# Semantische Prüfung: `AustrianLawLean/PKG/ErtragAllaussagen.lean` und `AustrianLawLean/Fragen/PensionskasseErtrag.lean`

Geprüfte Dateien:
* `AustrianLawLean/PKG/ErtragAllaussagen.lean`
* `AustrianLawLean/Fragen/PensionskasseErtrag.lean`

Herangezogene Normtexte (RIS, im Prüfpaket unter `sources/`):
* § 2 PKG (`NOR40080973`)
* § 12a PKG (`NOR40243409`)
* § 24 PKG (`NOR40139488`)

Hinweis zur Prüfgrundlage: `AustrianLawLean/PKG/Ertrag.lean` ist nicht Teil der geänderten/neuen Dateien im Prüfpaket (`files.txt`). Bestehende Definitionen aus `Ertrag.lean` wurden daher nur insoweit geprüft, wie sie über die Allaussagen in `ErtragAllaussagen.lean` vollständig charakterisiert sind (insbesondere `wechselInSicherheitsVRG`); zu `garantie` siehe Abschnitt „Prüfpunkt (8)“.

---

## Überblick nach Prüfpunkten

1. **Docstrings & Befunde vs. Lean-Sätze (Ungleichungsrichtungen, Rundung, negative Werte):**
   * Alle Ungleichungsrichtungen (`fehlbetrag_gdw`, `kein_fehlbetrag_gdw`, `fehlbetrag_mono_ertrag`, `fehlbetrag_mono_rendite`, `kein_fehlbetrag_bei_niedriger_rendite`, `fehlbetrag_nur_bei_verlust`, `aufzinsung_null_gdw`, `aufzinsung_mono`, `fehlbetrag_gdw_aufzinsung`, `zuschuss_ergaenzt_auf_garantie`, `zuschuss_nie_ueber_garantie`, `zuschuss_antiton`, `zuschuss_pos_gdw`, `wechsel_zulaessig_gdw`, `wechsel_spaeter_bleibt_zulaessig`, `wechsel_vor_55_nur_mit_abruf`, `bis31_gdw_monat`, `sollwert_gdw`, `sollwert_zusammenhaengend`, `sollwert_vorhanden_gdw`) sind formal korrekt und stimmen in der Richtung mit den Docstrings überein.
   * **Rundung und negative Werte bei `kein_fehlbetrag_gdw`:** Da die Ganzzahldivision `/` auf `Int` in Lean 4 euklidische Division (`Int.ediv`) ist, gilt für positiven Divisor `2` stets `(a + 1) / 2 = ⌈a / 2⌉` — auch für negative Werte (z. B. `r = 148`: `r - 150 = -2`, `(-1) / 2 = -1`, `¬(2 * e < -2) ↔ -1 ≤ e`; `r = 147`: `r - 150 = -3`, `(-2) / 2 = -1`, `¬(2 * e < -3) ↔ -1 ≤ e`). Die Aussage des Docstrings („auch für negative Werte“) trifft zu.
   * Kleinere bzw. überzogene Unschärfen bestehen in zwei Punkten der `## Befunde` (siehe Klasse 3).
2. **Wörtliche Zitate vs. Gesetzestext:** Alle sieben Zitate im Dateikopf von `ErtragAllaussagen.lean` (Z. 11–17) sowie die Kurz-Zitate in den Docstrings (Z. 112–113, Z. 199–200) stimmen Zeichen für Zeichen mit den RIS-Texten (`NOR40080973`, `NOR40243409`, `NOR40139488`) überein.
3. **Kennzeichnung von Lesarten:** Sowohl die Lesart der Schwelle („(Rendite : 2) − 0,75“ statt „(Rendite − 0,75) : 2“) als auch die Nichtmodellierung der FMA-Rundungsverordnung nach § 2 Abs 4 PKG sind in `ErtragAllaussagen.lean` unter `## Modellannahmen` (Z. 27–28) klar gekennzeichnet; die Lesart der Schwelle wird zudem in `## Befunde` (Z. 33), in `fehlbetrag_gdw` (Z. 56) sowie in `PensionskasseErtrag.lean` (Z. 7–8, Z. 18) genannt.
4. **Fragen, Antworten und Fachbegriffe (`PensionskasseErtrag.lean`):** Die Fachbegriffe des PKG („Sekundärmarktrendite der Bundesanleihen“, „Veranlagungsertrag“, „Fehlbetrag“, „garantierte erste Monatspension“, „Sicherheits-VRG“, „Entnahme der Deckungsrückstellung“, „nachweislich informiert“, „55. Lebensjahr“, „Abruf der Pensionskassenleistung“) werden richtig verwendet. In `frage_niedrige_rendite` (Z. 25) ist jedoch die Aussage „Bei einer Rendite bis 1,50 % ist die Schwelle negativ“ am Randwert `1,50 %` falsch (siehe Klasse 2).
5. **`sollwert_vorhanden_gdw` als Modellartefakt:** In `## Modellannahmen` (Z. 29), `## Befunde` (Z. 39) und im Docstring von `sollwert_vorhanden_gdw` (Z. 248–249) wird ehrlich und durchgängig klargestellt, dass das leere Band bei 1 bis 4 Cent ein Modellartefakt der Rechnung in ganzen Cent und keine Aussage des Gesetzes ist.
6. **Nicht-Leerheits-Beispiele und beidseitige Grenzabsicherung:** Mehrere Schwellen und Randfälle sind in `ErtragAllaussagen.lean` nicht beidseitig durch Rechenbeispiele abgesichert (siehe Klasse 4).
7. **`wechselInSicherheitsVRG` vs. § 12a Abs 2 PKG (Rolle des Abrufs und der Information):**
   * Über `wechsel_zulaessig_gdw` (Z. 182–186) und `wechsel_nach_abruf_nie` (Z. 201–203) ist das Verhalten von `wechselInSicherheitsVRG` für `.zulaessig` und für `abgerufen = true` vollständig ablesbar: zulässig genau dann, wenn `abgerufen = false ∧ info = true ∧ (mitAbruf = true ∨ g + 55 ≤ e)`; bei `abgerufen = true` stets `.unzulaessigNachAbruf`.
   * **Rolle des Abrufs:** Das Modell bildet den Wortlaut von § 12a Abs 2 Satz 1 PKG im Kern richtig ab: Vor Vollendung des 55. Lebensjahres ist der Wechsel nur zum Zeitpunkt des Abrufs zulässig (`mitAbruf = true`), ab dem Jahr des 55. Lebensjahres bis spätestens zum Abruf (`g + 55 ≤ e`), nach dem Abruf nie (`abgerufen = true → .unzulaessigNachAbruf`). Die Aufteilung in zwei unabhängige Booleans (`abgerufen` = bereits abgerufen vs. `mitAbruf` = Erklärung mit dem Abruf) erlaubt formal die Kombination `abgerufen = true ∧ mitAbruf = true`, löst sie aber zugunsten von `.unzulaessigNachAbruf` auf.
   * **Rolle der Information:** § 12a Abs 2 Satz 1 verlangt „nach nachweislicher Information gemäß § 19b“ für beide Varianten (mit Abruf und ab dem Jahr des 55. Lebensjahres). Dass `info = true` in `wechsel_zulaessig_gdw` in beiden Fällen Konjunktionsglied ist, entspricht genau dem Wortlaut.
   * Nicht abgebildet (und unter `## Nicht modelliert` nicht genannt) sind das Schriftlichkeitserfordernis und § 12a Abs 2 Satz 3 (Abruf einer Hinterbliebenenpension nach Ableben eines Anwartschaftsberechtigten; siehe Klasse 4).
8. **`garantie` in `Ertrag.lean` bei § 2 Abs 1 Satz 5 zweiter Halbsatz PKG:**
   * **Wortlaut (§ 2 Abs 1 Satz 5 PKG, `NOR40080973`):** „Bei leistungsorientierten Pensionskassenzusagen mit unbeschränkter Nachschusspflicht des Arbeitgebers kann die Vereinbarung des Ausschlusses des Mindestertrages im Kollektivvertrag, in der Betriebsvereinbarung oder in der Vereinbarung gemäß Vertragsmuster nach dem Betriebspensionsgesetz unterbleiben; kommt ein Arbeitgeber seiner Nachschussverpflichtung nicht nach, hat die Pensionskasse den Mindestertrag ab diesem Zeitpunkt wieder zu garantieren.“
   * Nach dem Wortlaut des zweiten Halbsatzes hat die Pensionskasse den Mindestertrag ab dem Zeitpunkt der Säumnis des Arbeitgebers mit seiner Nachschussverpflichtung **wieder zu garantieren** — der Wortlaut schränkt diese Rechtsfolge nicht auf den Fall ein, dass eine Ausschlussvereinbarung unterblieben ist; sie greift daher auch bei vorliegender Vereinbarung.
   * **Prüfbarkeit:** Da `AustrianLawLean/PKG/Ertrag.lean` im Prüfpaket nicht enthalten ist und `ErtragAllaussagen.lean` keine Sätze zu `garantie` enthält, kann der Quelltext von `garantie` hier nicht unmittelbar geprüft werden (insbesondere nicht, ob ein früherer `if`-Zweig für eine vorliegende Vereinbarung den Säumnis-Zweig verdeckt). Mangels Quelltext wird dies nicht als Fund gezählt; bei direkter Prüfung von `Ertrag.lean` ist sicherzustellen, dass die Säumnis des Arbeitgebers bei leistungsorientierter Zusage mit unbeschränkter Nachschusspflicht auch bei vorliegender Ausschlussvereinbarung wieder zur Garantiepflicht führt.

---

## Funde nach Schweregrad

### Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

1. **`AustrianLawLean/Fragen/PensionskasseErtrag.lean`, Z. 23–28 (`frage_niedrige_rendite`) — Klasse 2**
   * **Behauptung in der Antwort (Z. 25):** „Bei einer Rendite **bis 1,50 %** ist die Schwelle **negativ**“.
   * **Tatsächliche Rechnung / Lean-Code:** Bei `r = 150` (1,50 %) ergibt die Formel `(150 : Int) / 2 - 75 = 0` (bzw. `(150 - 150 + 1 : Int) / 2 = 0`). Die Schwelle ist dort **null** (`0,00 %`), nicht negativ. Erst **unter** 1,50 % (`r < 150`) ist die Schwelle negativ (wie `ErtragAllaussagen.lean` Z. 34 es korrekt formuliert).
   * **Gegenbeispiel:** `r = 150` (1,50 % Rendite) fällt unter „bis 1,50 %“, hat aber Schwelle `0,00 %` (nicht `< 0`). Korrekt wäre: „Bei einer Rendite bis 1,50 % ist die Schwelle höchstens null (unter 1,50 % negativ)“.

### Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

1. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 36 (`## Befunde`, Verweis auf `zuschuss_nie_ueber_garantie`) — Klasse 3**
   * **Behauptung im Befund:** „Die Gutschrift bringt die Pension genau auf die Garantie, nie darüber (`zuschuss_ergaenzt_auf_garantie`, `zuschuss_nie_ueber_garantie`)“.
   * **Tatsächliche Aussage im Lean-Code:** `zuschuss_nie_ueber_garantie` (Z. 155) beweist `zuschussCent b g n ≤ g` — also nur, dass die **Gutschrift allein** nie größer ist als die garantierte Pension, nicht aber, dass die Gesamt-Pension `n + zuschussCent b g n` nie über `g` liegt (was für `n > g` ohnehin falsch wäre, z. B. `g = 100000`, `n = 105000`: `105000 + 0 = 105000 > 100000`). Die Zuordnung von `zuschuss_nie_ueber_garantie` zu dieser Befund-Überschrift passt nicht zum Beweisgegenstand.

2. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 37 (`## Befunde`, Verweis auf `wechsel_spaeter_bleibt_zulaessig`) — Klasse 3**
   * **Behauptung im Befund:** „wer ab diesem Jahr erklärt, kann auch jedes spätere Jahr erklären (`wechsel_spaeter_bleibt_zulaessig`)“.
   * **Tatsächliche Aussage im Lean-Code:** `wechsel_spaeter_bleibt_zulaessig` (Z. 189–191) hält die Parameter `abgerufen`, `mitAbruf` und `info` unverändert fest; nach dem Abruf (`abgerufen = true`) ist der Wechsel in keinem späteren Jahr mehr zulässig (`wechsel_nach_abruf_nie`, § 12a Abs 2 Satz 1 PKG). Während der Docstring am Theorem (Z. 188) die Einschränkung „(Abruf und Information unverändert)“ nennt, lässt der Befund im Kopf sie weg („bis zum Abruf“ fehlt).

### Klasse 4 — Kleinere Unschärfen

1. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 62–67, Z. 91–94, Z. 126–143 (`kein_fehlbetrag_gdw`, `kein_fehlbetrag_bei_niedriger_rendite`, `aufzinsung_null_gdw`, `fehlbetrag_gdw_aufzinsung`) — Klasse 4**
   * **Befund:** Fehlende beidseitige Grenzbeispiele für die zentrale Schwelle `r = 150` (1,50 % Rendite) sowie fehlendes Rechenbeispiel mit negativer Schwelle (`r < 150`), obwohl der Docstring von `kein_fehlbetrag_gdw` (Z. 64) „auch für negative Werte“ ausdrücklich hervorhebt. Zudem prüft das Beispiel zu `kein_fehlbetrag_gdw` (Z. 93) für `r = 300` nur `(300 - 150 + 1 : Int) / 2 = 75`, nicht aber die im Docstring (Z. 91) genannte Grenze `74` vs. `75` an `fehlbetragFestgestellt`.
   * **Vorschlag für fehlende Beispiele:**
     ```lean
     example : aufzinsungZweifachBp 150 = 0 ∧ aufzinsungZweifachBp 151 = 1 ∧
         fehlbetragFestgestellt 0 150 = false ∧ fehlbetragFestgestellt 0 151 = true := by decide
     example : (148 - 150 + 1 : Int) / 2 = -1 ∧
         fehlbetragFestgestellt (-2) 148 = true ∧ fehlbetragFestgestellt (-1) 148 = false := by decide
     example : fehlbetragFestgestellt 74 300 = true ∧ fehlbetragFestgestellt 75 300 = false := by decide
     ```

2. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 258–262 (Beispiel zu `sollwert_vorhanden_gdw`) — Klasse 4**
   * **Befund:** Die Existenzgrenzen aus `sollwert_vorhanden_gdw` (`v = 0 ∨ 5 ≤ v`) sind nicht unmittelbar beidseitig abgesichert: Es fehlt die Grenze `v = 0` vs. `v = 1` sowie der letzte leere Wert `v = 4` unmittelbar neben `v = 5` (geprüft wird nur `v = 3`). Außerdem behauptet der Docstring (Z. 259) „bei 5 Cent **genau** den Sollwert von 1 Cent“, aber das Beispiel beweist nur `sollwertZulaessig 1 5 = true` (nicht `0` und `2` als `false`).
   * **Vorschlag für fehlende Beispiele:**
     ```lean
     example : sollwertZulaessig 0 0 = true ∧
         sollwertZulaessig 0 1 = false ∧ sollwertZulaessig 1 1 = false ∧
         sollwertZulaessig 0 4 = false ∧ sollwertZulaessig 1 4 = false ∧
         sollwertZulaessig 0 5 = false ∧ sollwertZulaessig 1 5 = true ∧ sollwertZulaessig 2 5 = false := by decide
     ```

3. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 172–175 (Beispiel zu `zuschuss_ergaenzt_auf_garantie` / `zuschuss_pos_gdw`) — Klasse 4**
   * **Befund:** Das Beispiel prüft `n = 95000` und `n = 105000` bei `g = 100000`, sichert aber den unmittelbaren Übergang `n = g - 1` (`99999`, Gutschrift `1`) vs. `n = g` (`100000`, Gutschrift `0`) sowie `b = false` (ohne Entnahme) im Modul nicht durch ein Rechenbeispiel ab.
   * **Vorschlag für fehlendes Beispiel:**
     ```lean
     example : zuschussCent true 100000 99999 = 1 ∧ zuschussCent true 100000 100000 = 0 ∧
         zuschussCent false 100000 99999 = 0 := by decide
     ```

4. **`AustrianLawLean/PKG/ErtragAllaussagen.lean`, Z. 41–43 (`## Nicht modelliert`, zu § 12a Abs 2 PKG) — Klasse 4**
   * **Befund:** Unter `## Nicht modelliert` fehlen zwei im zitierten bzw. angrenzenden § 12a Abs 2 PKG enthaltene Punkte: das Schriftlichkeitserfordernis („schriftlich“) und § 12a Abs 2 Satz 3 (Wechsel in die Sicherheits-VRG mit Abruf einer Hinterbliebenenpension nach Ableben eines Anwartschaftsberechtigten).

---

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 4

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: `frage_niedrige_rendite`, „bis 1,50 %“ negativ | Antwort in `AustrianLawLean/Fragen/PensionskasseErtrag.lean` korrigiert: unter 1,50 % negativ, bei 1,50 % null. |
| Klasse 3: Befund zu `zuschuss_nie_ueber_garantie` | Befund in `AustrianLawLean/PKG/ErtragAllaussagen.lean` getrennt: Gesamtpension = Maximum (`zuschuss_ergaenzt_auf_garantie`), Gutschrift allein ≤ Garantie. |
| Klasse 3: Befund zu `wechsel_spaeter_bleibt_zulaessig` | Einschränkung „bis zum Abruf, Information unverändert“ und Verweis auf `wechsel_nach_abruf_nie` ergänzt. |
| Klasse 4: Grenzbeispiele Schwelle, 150/151, negative Schwelle | Drei `example` ergänzt (74/75 bei 300, 150/151, 148 mit Rundung). |
| Klasse 4: Sollwert-Beispiele | `example` um 0/0, 0/1, 1/1, 0/4, 1/4, 0/5, 2/5 ergänzt. |
| Klasse 4: Gutschrift-Grenze | `example` mit 99999/100000 und ohne Entnahme ergänzt. |
| Klasse 4: Nicht modelliert | Schriftlichkeit und § 12a Abs 2 Satz 3 ergänzt. |
| Prüfpunkt 8 (`garantie` bei Säumnis) | Wortlaut stimmt mit der Definition überein (Säumnis wirkt unabhängig von der Vereinbarung); Satz `garantie_saeumig_gleich_ob_vereinbart` als Lesart ergänzt. |
