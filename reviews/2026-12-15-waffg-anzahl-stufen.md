# Semantische Prüfung: `WaffG/AnzahlStufen.lean` und `Fragen/Waffen.lean` (`frage_zehn_waffen_stufen`)

Geprüfte Dateien:
- `AustrianLawLean/WaffG/AnzahlStufen.lean`
- `AustrianLawLean/Fragen/Waffen.lean` (`frage_zehn_waffen_stufen`)
- `site/module.md` (Eintrag zu `WaffG/AnzahlStufen.lean`)
- Normtext: § 23 WaffG 1996 i. d. F. BGBl. I Nr. 56/2025 (ab 28. 4. 2026, `NOR40271910`)

## Überblick der geprüften Punkte

- **Mathematische Schranken und Ungleichungsrichtungen:** Alle Ungleichungen in `AnzahlStufen.lean` (`gueltig_mindestens_fuenf_jahre`, `gesamtjahre_mindestens`, `anwenden_schranke`, `anwenden_zehn`, `verlauf_hoechstens_zehn`, `verlauf_schranke`, `verlauf_ab_grundzahl`, `zehn_braucht_vier_schritte`, `zehn_braucht_zwanzig_jahre`) sind in der Richtung korrekt; `2k + 3` und die 20-Jahres-Untergrenze sind im Modell sauber bewiesen, und `schnellster_weg` belegt die Nicht-Leerheit für `zehn_braucht_zwanzig_jahre`.
- **Rechtsprechung und Ausnahmen:** Der Verweis auf VwGH Ra 2024/03/0112 trennt sauber zwischen Rechtssatz und Modellfolgerung; die Ausnahme der Rechtfertigung nach § 23 Abs 2 Satz 3 und 4 WaffG ist im Kopf, in `zehn_braucht_vier_schritte`, `zehn_braucht_zwanzig_jahre` und in `frage_zehn_waffen_stufen` ausgewiesen.
- **Bezeichner in `site/module.md`:** Alle sechs dort genannten Sätze existieren unter exakt diesen Namen in `AnzahlStufen.lean`.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 Umgekehrte Kausalrichtung in Annahme 1 und Übersehen von § 23 Abs 2 Satz 5 WaffG
- **Datei / Stelle:** `AustrianLawLean/WaffG/AnzahlStufen.lean`, Zeilen 34–36 (`**Annahmen (Lesarten):**`, Annahme 1)
- **Behauptung im Text:** „Ob die Erhöhung nach Abs 2 Satz 2 eine ‚vorangegangenen Festsetzung‘ im Sinn von Abs 2b Z 2 ist, sagt das Gesetz nicht; das Modell nimmt es an (sonst wäre der Weg über Abs 2 gar nicht schneller).“
- **Tatsächliche Rechts- und Modelllage:**
  1. **Logisch umgekehrte Begründung:** Würde die Erhöhung nach § 23 Abs 2 Satz 2 *nicht* als „vorangegangene Festsetzung“ im Sinn von § 23 Abs 2b Z 2 gelten, liefe die Fünfjahresfrist des Abs 2b Z 2 weiterhin ab der Erstfestsetzung (§ 23 Abs 1, Abs 2 Satz 1) und würde durch die Erhöhung auf fünf nicht neu gestartet. Ein Sportschütze könnte dann nach fünf Jahren zuerst nach Abs 2 Satz 2 auf 5 erhöhen und unmittelbar im selben Jahr (5 Jahre nach Erstfestsetzung) nach Abs 2b auf 7 gehen, nach 10 Jahren auf 9 und nach **15 Jahren** auf 10. Die Annahme macht den Weg über Abs 2 also nicht schneller, sondern **langsamer** (sie ist nötig, damit die 20-Jahres-Untergrenze gilt). Zudem ist der Weg über Abs 2 im Modell selbst bis zu zehn Waffen gar nicht schneller als der Weg nur über Abs 2b (`schnellster_weg` und `nur_abs2b_weg` brauchen beide 4 Schritte und 20 Jahre, wie `## Befunde`, Z. 29–30 selbst festhält).
  2. **Wortlaut des Gesetzes:** Die Aussage „sagt das Gesetz nicht“ übersieht § 23 Abs 2 Satz 5 WaffG (`NOR40271910`), der die Erhöhung nach Abs 2 Satz 2 ausdrücklich als „Festsetzung der Anzahl der Schusswaffen der Kategorie B gemäß dem zweiten Satz“ bezeichnet. Die Kennzeichnung als Lesart für die Fristwirkung in Abs 2b Z 2 bleibt sinnvoll, sollte aber nicht mit „sagt das Gesetz nicht“ und nicht mit der gegenteiligen Begründung versehen werden.

### 2.2 Widerspruch bei der Fünfjahresfrist von § 23 Abs 2 Satz 2 („vorangegangene Festsetzung“ vs. „Ausstellung der unbefristeten Bewilligung“)
- **Datei / Stelle:** `AustrianLawLean/WaffG/AnzahlStufen.lean`, Zeilen 28–29 (`## Befunde`), Zeilen 54–55 (`Schritt`), Zeilen 61–64 (`Schritt.jahre`), Zeilen 85–86 (`gesamtjahre`), Zeilen 88–94 (`gueltig_mindestens_fuenf_jahre`)
- **Behauptung im Text:**
  - `Schritt` (Z. 54–55) beschreibt `.erhoehungAbs2 j` zutreffend als „Antrag nach § 23 Abs 2 Satz 2 `j` Jahre seit der Ausstellung der unbefristeten Bewilligung“.
  - `Schritt.jahre` (Z. 61), `gesamtjahre` (Z. 85) und `gueltig_mindestens_fuenf_jahre` (Z. 88: „Jeder gültige Schritt setzt mindestens fünf Jahre seit der vorangegangenen Festsetzung voraus (§ 23 Abs 2 Satz 2, Abs 2b Z 2)“; ebenso `## Befunde`, Z. 28–29) ordnen dagegen auch § 23 Abs 2 Satz 2 der Frist „seit der vorangegangenen Festsetzung“ zu und summieren `j` in `gesamtjahre` additiv auf vorangehende Schritte.
- **Tatsächliche Rechts- und Modelllage:** § 23 Abs 2 Satz 2 WaffG verlangt fünf Jahre „seit Ausstellung der unbefristeten Bewilligung“, nicht seit der vorangegangenen Festsetzung. Steht `.erhoehungAbs2 5` im Modell nach einem früheren Schritt — konkretes **Gegenbeispiel:** `l = [schrittAbs2b, .erhoehungAbs2 5]` —, ergibt `gesamtjahre l = 10` (5 + 5 Jahre), obwohl nach dem Wortlaut von § 23 Abs 2 Satz 2 und dem Docstring von `Schritt` (Z. 54–55) `j = 5` die Jahre ab Ausstellung der unbefristeten Bewilligung misst (die bereits nach dem ersten Schritt verstrichen waren). Die additive Summation in `gesamtjahre` passt nur, wenn `.erhoehungAbs2` höchstens als erster Schritt vorkommt oder die zusätzliche Lesart ausgewiesen wird, dass auch `erhoehungAbs2` im Modell als Abstand seit der vorangegangenen Festsetzung gezählt wird.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `frage_zehn_waffen_stufen` beweist weder die 10-Jahres-Schranke noch die Erreichbarkeit von zehn Waffen nach 20 Jahren
- **Datei / Stelle:** `AustrianLawLean/Fragen/Waffen.lean`, Zeilen 103–118 (`frage_zehn_waffen_stufen`)
- **Behauptung in Frage und Antwort:** „Wie viele Waffen kann ich zehn Jahre später ohne besondere Rechtfertigung höchstens haben, und wann frühestens zehn? **Antwort:** Im Modell nach zehn Jahren höchstens sieben, zehn frühestens nach zwanzig Jahren.“
- **Tatsächliche Aussage im Lean-Satz:**
  - `verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b] = 7`
  - `∀ l : List Schritt, l.length = 2 → verlauf grundzahl l ≤ 7`
  - `∀ l : List Schritt, alleGueltig l = true → verlauf grundzahl l = 10 → 20 ≤ gesamtjahre l`
- **Warum der Satz die Antwort nicht vollständig deckt:**
  1. **Kein Bezug auf „zehn Jahre“:** Im ersten und zweiten Konjunktionsglied tauchen weder `gesamtjahre` noch `alleGueltig` noch die Zahl `10` (Jahre) auf. Es wird nicht bewiesen, dass `[.erhoehungAbs2 5, schrittAbs2b]` gültig ist und 10 Jahre dauert, und es wird nicht bewiesen, dass jede gültige Folge mit `gesamtjahre l ≤ 10` höchstens 7 Waffen erreicht (`∀ l, alleGueltig l = true → gesamtjahre l ≤ 10 → verlauf grundzahl l ≤ 7`, was insbesondere auch `l.length = 0, 1` einschließt und `l.length ≥ 3` über `gesamtjahre_mindestens` ausschließt). Stattdessen wird nur über Folgen mit genau zwei Schritten (`l.length = 2`) quantifiziert.
  2. **„Frühestens nach zwanzig Jahren“ nur einseitig bewiesen:** Das dritte Konjunktionsglied beweist nur die Untergrenze (`20 ≤ gesamtjahre l`), nicht aber die Erreichbarkeit von 10 Waffen in 20 Jahren (diese steht nur in `AnzahlStufen.schnellster_weg`, fehlt aber in `frage_zehn_waffen_stufen`). Ohne Existenzzeugen wäre `20 ≤ gesamtjahre l` auch erfüllt, wenn 10 Waffen erst nach 25 Jahren oder gar nicht erreichbar wären.

### 3.2 Unvollständige Annahmen in `frage_zehn_waffen_stufen` (fehlende Einrechnung von Kategorie-A-Waffen)
- **Datei / Stelle:** `AustrianLawLean/Fragen/Waffen.lean`, Zeilen 108–110 (`frage_zehn_waffen_stufen`)
- **Behauptung im Text:** „Annahmen: Die Erhöhung nach Abs 2 zählt als vorangegangene Festsetzung für Abs 2b Z 2; alle vier Voraussetzungen des Abs 2b sind erfüllt.“
- **Warum unvollständig:** Nach § 23 Abs 2 Satz 5 und Abs 2b Satz 2 WaffG sind erlaubte Schusswaffen der Kategorie A (§ 17 Abs 1 Z 7, 8, 11 und § 18 WaffG) in die festgesetzte Anzahl einzurechnen. `AnzahlStufen.lean` weist dies im Kopf als Annahme (3) aus; in der Antwort von `frage_zehn_waffen_stufen` fehlt diese Voraussetzung (dass keine anzurechnenden Kategorie-A-Waffen vorhanden sind).

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 Ungenaue Satzzuordnung bei `nach_drei_schritten_nur_neun` und fehlendes `alleGueltig` in Beispielsätzen
- **Datei / Stelle:** `AustrianLawLean/WaffG/AnzahlStufen.lean`, Zeilen 30–31 (`## Befunde`), Zeilen 180–191 (`nur_abs2b_weg`, `nach_drei_schritten_nur_neun`)
- **Behauptung im Text:** `## Befunde` (Z. 30–31) schreibt „nach drei Schritten sind höchstens neun möglich (`nach_drei_schritten_nur_neun`)“; der Docstring von `nach_drei_schritten_nur_neun` (Z. 185) wiederholt „Nach drei gültigen Schritten sind höchstens neun möglich (`2 · 3 + 3`)“.
- **Tatsächliche Aussage im Lean-Code:** `nach_drei_schritten_nur_neun` beweist nur das konkrete Beispiel `verlauf grundzahl [.erhoehungAbs2 5, schrittAbs2b, schrittAbs2b] = 9` (ohne `alleGueltig`), nicht die All-Obergrenze `∀ l, l.length = 3 → verlauf grundzahl l ≤ 9` (diese folgt aus `verlauf_ab_grundzahl`). Zudem bleibt das vierte Konjunktionsglied `verlauf 10 [schrittAbs2b] = 10` im Docstring unerwähnt, und `nur_abs2b_weg` (Z. 180–183) prüft `alleGueltig` nicht mit.

### 4.2 Fehlende beidseitige Absicherung der Fünfjahresgrenze für `.abs2b` (und `< 20` Jahre)
- **Datei / Stelle:** `AustrianLawLean/WaffG/AnzahlStufen.lean`, Zeilen 185–191 (`nach_drei_schritten_nur_neun`)
- **Befund:** Für `.erhoehungAbs2` ist die Fünfjahresgrenze beidseitig belegt (`j = 5` in `schnellster_weg`, `j = 4` in `nach_drei_schritten_nur_neun`). Für `.abs2b` wird jedoch nur der positive Fall (`jahreSeitFestsetzung = 5` in `schrittAbs2b`) geprüft; der letzte nicht passende Wert (`jahreSeitFestsetzung = 4`) fehlt in `AnzahlStufen.lean`. Ebenso fehlt ein expliziter Satz für die Gegenseite der 20-Jahres-Grenze (z. B. `gesamtjahre l ≤ 19`).
- **Vorschlag für fehlende Sätze:**
  ```lean
  theorem abs2b_vier_jahre_ungueltig :
      Schritt.gueltig (.abs2b ⟨true, 4, false, true⟩) = false ∧
      verlauf grundzahl [.abs2b ⟨true, 4, false, true⟩] = 2 := by
    decide

  theorem unter_zwanzig_jahren_hoechstens_neun (l : List Schritt)
      (hg : alleGueltig l = true) (hj : gesamtjahre l ≤ 19) :
      verlauf grundzahl l ≤ 9 := by
    have h1 := gesamtjahre_mindestens l hg
    have h2 := verlauf_ab_grundzahl l
    omega
  ```

### 4.3 Unvollständige Sammlung der Lesarten im Dateikopf und kleinere Sprachfehler
- **Datei / Stelle:** `AustrianLawLean/WaffG/AnzahlStufen.lean`, Zeilen 33–40 (`**Annahmen (Lesarten):**`) und Zeile 72 (`Schritt.anwenden`); `AustrianLawLean/Fragen/Waffen.lean`, Zeilen 109–110 (`frage_zehn_waffen_stufen`)
- **Befund:**
  1. Die `max`-Lesart bei Abs 2 Satz 2 („senkt nie“) ist nur im Docstring von `Schritt.anwenden` (Z. 72) gekennzeichnet, nicht im Abschnitt `**Annahmen (Lesarten):**` des Dateikopfs.
  2. Die Subsidiarität des § 23 Abs 2b gegenüber Abs 2 („und liegt kein Grund vor, bereits gemäß Abs. 2 eine größere Anzahl zu bewilligen“ — einschlägig für `nur_abs2b_weg`, da bei unbefristeter Bewilligung nach fünf Jahren ein Grund nach Abs 2 Satz 2 vorliegt) sowie die Beschränkung des Abs 2b auf Inhaber einer Waffenbesitzkarte (nicht Waffenpass) sind in `AnzahlStufen.lean` nicht als Auslassung/Annahme erwähnt.
  3. Kleinere Grammatikfehler in der Prosa: `AnzahlStufen.lean`, Z. 35 („eine ‚vorangegangenen Festsetzung‘“ statt „vorangegangene“) und `Fragen/Waffen.lean`, Z. 109–110 („Eine glaubhaft gemachte Rechtfertigung … kann die Behörde … erlauben“ statt „Bei einer glaubhaft gemachten Rechtfertigung …“).

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 2, Klasse 4: 3

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Kausalrichtung Annahme 1, Abs 2 Satz 5 | Angenommen. Annahme 1 neu gefasst: Abs 2 Satz 5 nennt die Erhöhung eine „Festsetzung“; ob sie die Frist des Abs 2b Z 2 neu beginnen lässt, sagt das Gesetz nicht; das Modell nimmt es an, die Alternative (etwa 15 Jahre) ist genannt, aber nicht ausgeführt. Die falsche Begründung („sonst nicht schneller“) ist entfernt; die 20 Jahre gelten nur für die Lesart, und neu für Folgen nur aus Abs-2b-Schritten unabhängig davon (`nur_abs2b_zehn_braucht_zwanzig_jahre`). |
| 2.2 Jahre beim Abs-2-Schritt | Angenommen. `alleGueltig` verlangt jetzt, dass ein Abs-2-Schritt nur am Anfang steht; Annahme 1 sagt, warum; Beispiel in `abs2b_vier_jahre_ungueltig`. |
| 3.1 Frage deckt Antwort nicht | Angenommen. `frage_zehn_waffen_stufen` beweist jetzt: Beispiel mit 10 Jahren und gültiger Folge, Allsatz für gesamtjahre ≤ 10 → höchstens sieben, Beispiel mit 20 Jahren und zehn, Untergrenze zwanzig. |
| 3.2 Kategorie A in der Frage | Angenommen, Annahme in der Antwort ergänzt. |
| 4.1 Satzzuordnung | Befunde nennen jetzt den Allsatz `verlauf_ab_grundzahl` (scharf durch das Beispiel); `nur_abs2b_weg` prüft `alleGueltig`. |
| 4.2 Gegenseite | Angenommen: `abs2b_vier_jahre_ungueltig`, `unter_zwanzig_jahren_hoechstens_neun`. |
| 4.3 Lesarten, Grammatik | Annahmen 5 (Vorrang Abs 2 / nur Waffenbesitzkarte, `nur_abs2b_weg` als Modellfolge) und 6 (`max`) ergänzt; „vorangegangenen“ berichtigt; Satzbau der Frage ist ein Stilpunkt, nicht geändert. |
