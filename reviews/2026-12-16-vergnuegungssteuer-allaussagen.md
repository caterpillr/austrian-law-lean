# Review: Vergnügungssteuer, Allaussagen und Fragen (2026-12-16)

Gemini nicht verfügbar (Kontingent); Review durch Claude-Subagent

Gegenstand: `AustrianLawLean/GemeindeAbg/VergnuegungssteuerAllaussagen.lean`, `AustrianLawLean/Fragen/Vergnuegungssteuer.lean` (Definitionen in `GemeindeAbg/Vergnuegungssteuer.lean`, unverändert). Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`; Wortlaut nur gegen `.ris-cache/` (`LSB12013871`, `LSB12013872`, `LSB40002318`, `LSB40030599`), kein Netzzugriff. `lake build AustrianLawLean.Fragen.Vergnuegungssteuer` läuft fehlerfrei durch.

## Ergebnis in Kürze

Alle Sätze beweisen, was ihr Docstring sagt (Richtung der Ungleichungen, Quantoren und Zahlenbeispiele nachgerechnet). `runde10` bildet § 7 Abs 4 ab. Gefunden wurden eine falsch zugeordnete Fundstelle (Klasse 2) und kleinere Unschärfen (Klasse 3 und 4). Klasse 1 (verdrehte Ungleichung) gibt es nicht.

## Funde

| Nr | Klasse | Stelle | Fund |
|---|---|---|---|
| 1 | 2 | Kopf `VergnuegungssteuerAllaussagen.lean`, Zitat „Salzburg § 10 Abs 1 (Freikarten)“; `Fragen/Vergnuegungssteuer.lean`, Docstring von `frage_mehr_karten_weniger_bemessung` („Salzburg § 10 Abs 1“) | Der zitierte Wortlaut „sonstige Freikarten bis zum Ausmaß von 5% … höchstens aber 50 Stück.“ steht in **§ 9 Abs 2 Z 2** (`LSB12013871`), nicht in § 10 Abs 1. § 10 Abs 1 (`LSB12013872`) regelt Preis und Entgelt: „Die Abgabe ist nach dem auf der Karte angegebenen Preis unter Einschluss der Abgabe zu berechnen …“. Der Wortlaut selbst stimmt zeichengenau mit dem Zwischenspeicher. Kopf und Frage müssen „§ 9 Abs 2 Z 1 und 2“ nennen. Die Z 1 (Berufs- und Aufgaben-Freikarten, 25 %) ist im Kopf nicht zitiert, obwohl `sbg_karten_formel` sie verwendet. Die Abschnittsüberschrift „Freikarten in Salzburg (§ 10 Abs 1)“ ist ebenfalls falsch. |
| 2 | 2 | Kopf `VergnuegungssteuerAllaussagen.lean`, Zeile „Fassung“ | Dokumentnummern vertauscht: „§ 7 Abs 4 (`LSB12013871`), § 9 und § 10 (`LSB12013872`, `LSB40002318`)“. Nach dem Zwischenspeicher ist § 7 = `LSB40002318`, § 9 = `LSB12013871`, § 10 = `LSB12013872`. `LSB40030599` (§ 18) und `LBG40002102` (Burgenland § 10 Abs 3, im Zwischenspeicher: „je angefangene 10 m 2 1,05 Euro, für Veranstaltungen im Freien die Hälfte“) stimmen. |
| 3 | 3 | Befund und Docstring von `zehner_angefangen` | Docstring und Befund behaupten, die Zahl der angefangenen Zehner sei „genau dann um eins größer, wenn ein Rest bleibt“. Der Satz beweist nur die Schranken `m2 ≤ zehner m2 * 10`, `zehner m2 * 10 < m2 + 10`, `m2 / 10 ≤ zehner m2 ≤ m2 / 10 + 1`. Das „genau dann“ ist nicht bewiesen (gilt, ist aber nicht in der Aussage). Entweder Satz um `zehner m2 = m2 / 10 + (if m2 % 10 = 0 then 0 else 1)` ergänzen oder Formulierung streichen. |
| 4 | 3 | `frage_salzburg_zehn_cent` | Die Frage hat zwei Teile (10-Cent-Teilbarkeit und Abweichung „höchstens 5 Cent nach oben, 4 nach unten“). Der Lean-Satz enthält nur Teilbarkeit und ein Beispiel; die Abweichungsschranke steht nicht im Satz (`sbg_kartenabgabe_abstand` wäre das Gegenstück). |
| 5 | 4 | Befund 1 und Docstring `sbg_kartenabgabe_abstand` | „ungerundete Abgabe“ ist `g * s / 100`, also schon auf ganze Cent abgerundet. Die tatsächlich ungerundete Steuer (mit Bruchteil eines Cents) kann bis knapp 1 Cent höher liegen. Die Antwort der Frage sagt richtig „auf ganze Cent abgerundeten“; Befund und Docstring besser genauso (kein Fehler der Beweise). |
| 6 | 4 | Befund „Kartenpreis“ | „Gilt für die Länder mit Bemessung ohne Abgabe“: `kartenpreis_abstand` ist nur für Kärnten bewiesen. Die Übertragung auf Burgenland, Steiermark, Vorarlberg folgt aus der gleichen Funktionsgleichung, ist aber nicht Teil des Satzes (kleiner Zusatzsatz mit `bemessung l = .ohneAbgabe` oder Formulierung anpassen). Die obere Schranke 2 ist scharf (35 Cent, 3 %), geprüft; `p ≤ … + 2` folgt für `s < 100` (strikt `< + 3`). |
| 7 | 4 | Befunde „Schranken für alle Eingaben“ (`sbg_karten_mindestens_sieben_zehntel`, `sbg_karten_antiton`) | Die Summe beider Freikartenarten (25 % und 5 %, 30 % insgesamt, `sbg_karten_formel`) ist eine Lesart (§ 9 Abs 2 Z 1 und 2 nennen sie nebeneinander, ohne zu sagen, dass die Grenzen zusammenzählen) und die Anwendung auf alle Arten von Veranstaltungen ignoriert, dass § 9 Abs 2 nur für § 2 Abs 2 Z 1 bis 3, 5 und 7 bis 12 gilt. Beides steht nicht als Lesart/Annahme im Kopf (der Verweis „Annahmen dort“ deckt die Z-Beschränkung nur, wenn das Basismodul sie nennt). Sieben Zehntel gilt nur unter dieser Lesart. |
| 8 | 4 | Fragen `frage_kartenpreis_rundung`, `frage_flaeche_freien` | Annahmen unvollständig: Kärnten nimmt die Umsatzsteuer aus der Grundlage aus (Kartenpreis mit USt würde andere Zahlen ergeben; die Frage nennt nur „Steuer im Kartenpreis enthalten“). In `frage_flaeche_freien` gilt die Bauschabgabe nur, wenn die Gemeinde sie statt der Kartensteuer festlegt (§ 18 Abs 1: „kann … festgelegt werden“); die Antwort nennt das nicht. Die Frage „im Saal 4 Euro“ ist die auf 10 Cent gerundete Summe (402 Cent), das steht dabei. |
| 9 | 4 | `flaechenabgabe_sbg_hoechstens`, Befund | „überschreitet die Rechnung mit dem Höchstsatz nie“: verglichen wird mit `runde10 (134 * zehner m2)`, also der gerundeten Rechnung. Richtig bewiesen, aber „Rechnung“ besser „auf 10 Cent gerundete Rechnung“. |

## Geprüft ohne Fund

* **Zitate Wortlaut:** Salzburg § 7 Abs 4, § 18 Abs 1 und § 9 Abs 2 Z 2 (Freikartenzitat) stimmen wörtlich mit `.ris-cache/`; Fund 1 betrifft nur die Zuordnung.
* **`runde10`:** `(n + 5) / 10 * 10` ist ab Rest 5 aufwärts, darunter abwärts (`runde10_gesetz`, beweist beide Fälle für alle `n`). Schranken `+5` und `-4` stimmen und werden erreicht (5 → 10, 4 → 0, 15 → 20, 14 → 10); Idempotenz und Monotonie sind echte Allaussagen. Das Gesetz rundet die „Abgabensumme“ je Veranstaltung/Termin; das Modell rundet die Kartensteuer insgesamt (Annahme 3 im Basismodul, ehrlich genannt).
* **Zahlenbeispiele nachgerechnet:** 1001/1019 bei 25 % ergeben 250 und 254, gerundet 250; 1020 ergibt 255, gerundet 260. Freikarten: a = 19: 4 + 0 → 15; a = 20: 5 + 1 → 14 (Richtung: weniger Karten in Bemessung bei mehr ausgegebenen). Kartenpreis 901 bei 25 %: Grundlage 720, Abgabe 180, Summe 900. Fläche 25 m²: 3 Zehner; Burgenland 315 und 157; Salzburg 402 → 400, im Freien 201 → 200.
* **Richtungen:** `sbg_karten_fast_monoton` (`x ≤ y + 1`) heißt „Rückgang höchstens eins je zusätzlicher Karte“, die Prosa stimmt; die Reduktion kann sich um 2 erhöhen (beide Prozentgrenzen springen), die Anzahl in der Bemessung sinkt dann um 1 (a = 19 auf 20). `sbg_sonstige_hoechstens_50` (`x ≤ y + 50`, c = 0 gegen beliebiges c) ist richtig. `flaechenabgabe_freien_nie_mehr` und `flaechenabgabe_monoton` sind echte ∀-Sätze (Hypothesen `some x`, `some y` sind der Ehrlichkeit wegen nötig, `none` bleibt ausgenommen).
* **Fragen Ja/Nein:** Alle fünf Antworten stimmen mit den Sätzen überein (Ja, Ja, Nein, Nein-Antwort „nicht immer genau“, Nein).
* **Lesarten:** Kartenpreis-Lesart (Abgabe im Preis enthalten) und Abrunden der Hälfte im Freien sind als Lesart bzw. „Annahme“ gekennzeichnet (Kopf, Frage); siehe Fund 7 für die nicht gekennzeichnete Summierung.
* Keine Rechtsprechungssätze behauptet; „Rechtsprechung: Keine“ passt zum Basismodul.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Freikarten-Fundstelle | Überall „§ 9 Abs 2“ (Z 2 für die sonstigen Freikarten, Z 1 für Berufs-Freikarten genannt) in `VergnuegungssteuerAllaussagen`, `Fragen/Vergnuegungssteuer`, `site/befunde.md`, `site/module.md`. |
| 2 Dokumentnummern | „Fassung“-Zeile berichtigt: § 7 `LSB40002318`, § 9 `LSB12013871`, § 18 `LSB40030599`. |
| 3 „genau dann“ | Formulierung bei `zehner_angefangen` auf „höchstens um eins größer“ geändert. |
| 4 Frage zweiteilig | `frage_salzburg_zehn_cent` enthält jetzt `sbg_kartenabgabe_abstand`. |
| 5 „ungerundet“ | Überall „auf ganze Cent abgerundet“. |
| 6 Befund Kartenpreis | Auf Kärnten beschränkt, Übertragung als nicht gesondert bewiesen genannt. |
| 7 Annahmen Freikarten | 30 %-Summe als Lesart und Beschränkung von § 9 Abs 2 auf bestimmte Veranstaltungen im Befund genannt. |
| 8 Annahmen Fragen | Umsatzsteuer (Kärnten) und „kann“-Festlegung der Bauschabgabe ergänzt. |
| 9 Rundung | „auf 10 Cent gerundete Rechnung“ in Docstring und Befund. |
