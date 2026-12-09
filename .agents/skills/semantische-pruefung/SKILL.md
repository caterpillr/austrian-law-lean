---
name: semantische-pruefung
description: >-
  Semantische Gegenprüfung zwischen österreichischem Rechtstext (RIS/Judikatur),
  juristischer Logik (Docstrings, Befunde, Fragen) und formalisiertem Lean-4-Code
  in austrian-law-lean. Verwenden, wenn neue Arbeitspakete, Einzelmodule,
  „Lesarten“ oder das gesamte Repository auf Übersetzungsfehler, verdrehte
  Ungleichungen, Rundungsfehler oder Widersprüche zwischen Prosa und Theorem
  geprüft werden sollen.
---

# Semantische Prüfung: Rechtstext ↔ Logik ↔ Lean

In `austrian-law-lean` sichern automatisierte Werkzeuge nur die beiden äußeren Enden der Kette:

1. **Wortlaut-Check** (`tools/zitate.py`, `tools/ris.py stand`): Prüft, ob die Zitate im Dateikopf im RIS-Text stehen.
2. **Kernel-Check** (`lake build --wfail`, `verify/check_sources.sh`, `verify/Axioms.lean`): Prüft, ob die Lean-Beweise ohne `sorry`/`axiom` durchgehen.

Ein grüner Build garantiert **nicht**, dass der Lean-Code das Gesetz richtig übersetzt oder dass ein Theorem wirklich das beweist, was sein Docstring oder `## Befunde` behauptet. Dieser Skill prüft genau diese heikle Mitte:

```text
RIS-Norm & Judikatur  ──[Achse 1]──▶  Lean-Modell (def, Typen, Defaults)
                                              │
                                         [Achse 2]
                                              ▼
                       Prosa (## Befunde, Docstrings, Fragen) ↔ theorem / lemma
```

## Umfang und Ablauf

### 1. Zuschnitt wählen
* **Einzelpaket / konkrete Frage:** Alle neuen und geänderten `.lean`-Dateien (Module, `Fragen/`, `Faelle/`, `Pruefungen/`) direkt lesen.
* **Gesamtrepo-Audit:** Alle `.lean`-Dateien unter `AustrianLawLean/` in 4–6 thematisch getrennte Gruppen teilen und parallel mit Read-only-Subagenten (`research`) prüfen. Danach **jeden** gemeldeten Verdachtsfall selbst in der Originaldatei nachlesen, bevor er in den Bericht kommt (Null-Fehlalarm-Regel).
* **Gegenprüfung:** Besonders wirksam als Review durch ein *anderes* Modell als das, das den Code geschrieben hat.

### 2. Prüfachse 1 — Rechtstext & Judikatur ↔ Lean-Modell

Prüfe für jede zu auditierende Datei die Definitionen (`def`, `structure`, `inductive`) gegen den zitierten Normtext und die Rechtsprechung:

1. **„Lesart“- und „Keine Rechtsprechung“-Alarm:**
   * Suche nach „Lesart“, „Annahme“, „Rechtsprechung: keine“.
   * Prüfe die Kernnorm gezielt im RIS (`python3 tools/ris.py "<Gesetz>" § <Nr>`) und mit **höchstens 1–2 sparsamen Abfragen** in der Höchstgerichts-Judikatur (`python3 tools/ris.py judikatur "<Norm>" --gericht Vwgh|Justiz|Vfgh --text`).
   * Unterscheide sauber: Ist die Grundformel durch Judikatur gedeckt, oder versagt das Modell bei einem Kombinationsfall (z. B. ein einzelner Parameter `vorerwerbe : Nat` bei gleichzeitig vertikaler und horizontaler Zusammenrechnung nach VwGH Ro 2023/16/0008)?
2. **Grenzwerte und Operatoren:**
   * „nicht mehr als X“ / „bis zu X“ → `≤`; „mehr als X“ / „über X“ → `<`.
   * „ab Vollendung des X. Lebensjahres“ → `X ≤ alter`; „unter X“ → `alter < X`.
   * Prüfe Randfälle direkt am Übergangspunkt (`x = grenze`, `x = grenze - 1`, `x = grenze + 1`).
   * Prüfe, ob jede Schwelle, Frist und Altersgrenze **beidseitig abgesichert** ist (PAKET.md, Punkt 3): ein Satz für den letzten Wert, der noch passt, und einer für den ersten, der nicht mehr passt. Jeder Betrag in einer Formel braucht ein Rechenbeispiel, in dem er das Ergebnis bestimmt. Fehlt das, ist es ein Fund der Klasse 4 (kleinere Unschärfe), samt den fehlenden Sätzen als Vorschlag.
3. **Ganzzahl-Arithmetik, Rundung und `Nat`-Fallen:**
   * `Nat`-Division `/` rundet immer **ab** (`⌊a / b⌋`). Aber in einer Subtraktion **`hoch - a / b`** wird der *Abzug* abgerundet — das Ergebnis wird damit **aufgerundet** (`⌈…⌉`)! Prüfe alle Einschleif- und Pauschalsatz-Formeln mit einem nicht aufgehenden Zahlenwert (z. B. `erloes = 101`).
   * `Nat`-Subtraktion klemmt bei `0` (`a - b = 0` für `a < b`); Division durch `0` ergibt `0`. Prüfe, ob dadurch ein Ergebnis stillschweigend auf `0` fällt oder eine Ungleichung trivial wird.
   * Prüfe periodische Sätze oder Prozentsätze: Wird ein exakter Bruch (z. B. `767 / 750` für `2,2666… % periodisch`) durch eine abgeschnittene Dezimalzahl (`1022666 / 1000000`) angenähert?
4. **Ehrliche Ergebnistypen:**
   * Darf „nicht geregelt“ oder „nicht modelliert“ jemals als `true` / `some true` („erlaubt“, „straflos“) ausgegeben werden? Nein — es braucht `none` oder einen eigenen Konstruktor.
5. **Struktur-Defaults und verdeckte Zweige:**
   * Lies alle Default-Werte von `structure`-Feldern (z. B. `vorstudiumErfolg := true`, `ausnahmen := {}`). Fixiert ein Default heimlich eine Bedingung, die der Docstring als „nicht erforderlich“ oder „allgemein“ darstellt?
   * Prüfe `if / else if`-Ketten: Verdeckt ein früherer Zweig einen späteren Fall, den ein Beispiel eigentlich vorführen will?
6. **Beträge, Fundstellen und Suchergebnisse** (Fehlerklassen aus Ring 11, PAKET.md „Häufige Fehler“):
   * „Nicht gefunden“ darf nie als „gibt es nicht“ oder als hochgerechneter Wert erscheinen; „nicht gelesen“ ohne Volltextsuche ist ein Fund.
   * Ein angepasster Betrag steht als Grundbetrag des Gesetzes und als geltender Wert mit Fundstelle; fehlt die Verordnung oder Kundmachung, die ihn ändert, ist das ein Fund.
   * Jeder Betrag gilt ab einem Tag: Prüfe, ob ein heutiger Betrag auf frühere Stichtage durchschlägt.
   * Sätze, die nur eine Definition entfalten, müssen im Docstring *ausgewiesen* sein.

### 3. Prüfachse 2 — Prosa (`## Befunde`, Docstrings, Fragen) ↔ Lean-Satz

Prüfe für jedes `theorem` / `lemma` sowie jeden Punkt in `## Befunde`, `## Was der Fall zeigt` und `Fragen/`:

1. **Richtungstest (Pflicht bei jeder Ungleichung und Implikation!):**
   * Übersetze jede Ungleichung (`≤`, `<`, `≥`, `>`) und Implikation (`→`) mechanisch Wort für Wort in Alltagssprache — **ohne** vom Docstring auszugehen — und vergleiche erst danach mit dem Docstring.
   * Teste jede Ungleichung mit mindestens einem **konkreten Zahlenbeispiel in beiden Richtungen**:
     * `aufgeteilt ≤ einStueck` heißt „aufgeteilt ist nie *teurer*“, **nicht** „nie *niedriger*“.
     * `(f x).rang ≤ (f y).rang` für `x ≤ y` heißt „der Rang **sinkt** nie“, **nicht** „steigt nie“.
     * `≤` ist **schwach** monoton (Treppenfunktion), **nicht** „streng monoton“.
   * Prüfe Rundungs-Zusätze im Docstring auf Vorzeichenfehler: Bei `⌊x⌋ + ⌊y⌋ ≤ ⌊x + y⌋` wirkt Abrunden *zugunsten* einer Aufteilung, nicht zu deren Lasten.
2. **Quantoren- und Hypothesen-Abgleich:**
   * Behauptet Prosa „immer“, „nie“, „alle“, „unabhängig von …“, aber der Satz trägt eine wesentliche Zusatzhypothese (z. B. `form ≠ .nottestament`, `dienstwohnung = false`, `b.einsatzfahrzeug = false`, `0 < neu.volumen`)?
   * Behauptet der Docstring „ab X“ oder „mehr als X“, aber der Satz beweist nur einen einzelnen Wert (`dj = 25` statt `∀ dj, 25 ≤ dj → …`) oder verschiebt die Grenze durch `t + 1` bei `t > 3` auf `≥ 5` statt `≥ 4`?
3. **Vollständigkeit bei Mehrfachbehauptungen und Doppelfragen:**
   * Wenn Docstring, Frage oder Theoremname zwei Sachverhalte nennt („A und B“, „alle drei Delikte“, „Nein zu beidem“, „Rechtfertigung oder Mitteilung“): Prüfe, ob der Lean-Typ wirklich **beide** Teile enthält.
   * Prüfe, ob der Gegenstand des Satzes wirklich zum Text passt (z. B. nur `volleWochen` statt Gesamtdauer inkl. `halbeWochen`; nur wirtschaftliches Eigentum statt Kontrolle; Gläubiger und Schuldner nicht vertauscht).
4. **Kopfrechnen und Bezeichner-Prüfung:**
   * Rechne jede Zahl, Summe, Quote, Euro/Cent-Umrechnung und Aufzählungsanzahl im Docstring nach (z. B. `4 + 2` von `12` ist die Hälfte, nicht ein Drittel; fünf statt sechs Rechtsstellungen; `[7, 10]` statt „nur Person 7“).
   * Prüfe jeden in `## Befunde` genannten Bezeichner in Backticks: Existiert das Theorem/die Definition unter exakt diesem Namen und beweist es wirklich die unmittelbar daneben stehende Aussage?

## Meldekriterien und Berichtsformat

* **Ablage im Repository (Pflicht):** Schreibe jedes fertige Review in eine eigene Markdown-Datei unter `reviews/<YYYY-MM-DD>-<thema>.md` (z. B. `reviews/2026-12-04-ap13-ap14.md`). Im Chat gib danach nur den **relativen Pfad** dorthin aus (keine lange Kopie des Reviews im Chat).
* **Keine falschen Alarme:** Melde nur Punkte, die direkt im Quelltext nachgeprüft wurden. Ignoriere reine Stilfragen und Vereinfachungen, die bereits ehrlich unter `## Annahmen` oder `## Nicht modelliert` deklariert sind.
* **Konkreter Beleg je Fund:** Nenne immer Dateipfad mit Zeilennummern, Bezeichner, Behauptung im Docstring/Befund, tatsächliche Aussage im Lean-Code und — wo immer möglich — ein konkretes **Gegenbeispiel**.
* **Nach Schweregrad gruppieren:**
  1. **Verdrehte Ungleichungen / falsche Rundungsrichtung** (kritischste Klasse: formal grüner Beweis für die Gegenrichtung)
  2. **Direkte sachliche Widersprüche** (Rechtstext/Default/Rechnung widerspricht der Prosa)
  3. **Überzogene Behauptungen / nicht mitbewiesene Teile** (Doppelfragen, fehlende Fälle, übersehene Ausnahmen)
  4. **Kleinere Unschärfen** (veraltete Satznamen in `## Befunde`, Off-by-one im Beispieltext, abgeschwächte Randfälle)
* **Nicht ungefragt umschreiben:** Wenn der Auftrag eine Prüfung/Review ist, liefere zuerst den Befundbericht und ändere Dateien nur nach ausdrücklicher Beauftragung.
