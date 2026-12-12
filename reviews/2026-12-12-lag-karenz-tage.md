# Semantisches Review vom 12. Dezember 2026: LAG § 100 Abs 7, Karenz in Kalendertagen (`LAG.UrlaubKarenz`) und Vergleich mit der Rechnung in ganzen Monaten

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3, besonders 3.2); Maßstab: `reviews/2026-12-11-pr719-datum-n-monate.md`. Dieses Review regte die Karenz in Tagen statt in ganzen Monaten als spätere Verbesserung an. Gegenstand sind zwei neue Lean-Dateien, `AustrianLawLean/LAG/UrlaubKarenz.lean` (500 Zeilen) und `AustrianLawLean/Fragen/Urlaubskarenz.lean` (70 Zeilen), und die Einbindung in `AustrianLawLean.lean` (zwei Importe), `stand.json` (§ 100 um die neue Datei ergänzt, §§ 35 und 36 LAG neu mit Notiz, zwei Judikatur-Einträge um die Datei ergänzt), `site/module.md` (eine Zeile), `site/befunde.md` (ein Befund) und `site/build.py` (`FRAGEN_GRUPPE`: `"Urlaubskarenz": 2`). `LAG/Urlaub.lean` und `Grundlagen/Datum.lean` sind nicht geändert.

Außer diesem Bericht ist nichts geändert.

## Gesamturteil: mergen, ja (nach der Prosa-Korrektur aus Fund 3.1)

* **Sicherheit:** Nichts an `.github/`, `tools/`, `verify/`, `lakefile.toml`, `lean-toolchain` oder an Abhängigkeiten. Die Änderung an `site/build.py` ist ein einziger Eintrag in einem Wörterbuch. Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.*`, kein `-/` im Kommentartext. `decide` läuft nur über einzelne Daten oder kurze Listen (höchstens 23 Werte).
* **Mathematik:** Alle Sätze sind richtig formuliert. Jede Ungleichung habe ich in Worte übersetzt und gegen die Prosa geprüft (siehe unten). Die Schranken aus `lesarten_abstand` stimmen mit einer unabhängigen Python-Gegenprobe überein, und sie werden auch dann erreicht, wenn die Karenz nach dem Ende des Urlaubsjahres und vor dem Ende der unverlängerten Frist beginnt (Fund 4.1).
* **Recht:** Alle Normzitate stehen wörtlich im RIS (Fassung 12. 12. 2026), ebenso der Rechtssatz RS0113021. Beide Rechnungen, in Tagen und in Monaten, sind als Lesart gekennzeichnet. Die Frage, ob die Verjährung ohne Hinweis des Betriebs eintritt (Issue #178), bleibt offen und ist genannt.
* **Ein Fund der Klasse 3:** Die Überschrift eines Befunds und der Docstring von `keine_monatszahl_trifft` sagen allgemein, eine Karenz, die nicht in ganzen Monaten aufgeht, könne die Monatsrechnung nicht treffen. Das gilt nur für das Beispiel. Ein Gegenbeispiel ist in Lean geprüft.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 1, Klasse 4: 8.

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen**, die beiden Lean-Dateien vollständig, alle Beweise Zeile für Zeile. Dazu als Kontext `LAG.Urlaub.verjaehrt` und die benutzten Teile von `Grundlagen/Datum.lean` (`plusMonate`, `vortag`, `toTag`, `ofTag`, `plusTage`, `monateUntergrenze`, `monateObergrenze`, `monate_laenge`, `monate_obergrenze_erreicht`).
* **Normtext** (über `tools/ris.py`, Fassung 12. 12. 2026):
  * § 100 LAG (`NOR40232719`): Abs 7 stimmt wörtlich mit dem Kopf überein.
  * § 35 LAG (`NOR40255855`): Abs 1 Satz 1 und Abs 5 stimmen wörtlich.
  * § 36 LAG (`NOR40255856`): Abs 1 Satz 1 und Satz 3 stimmen wörtlich.
  * Die Dokumentnummern und die Gesetzesnummer `20011524` in `stand.json` stimmen.
* **Rechtsprechung:** `tools/ris.py judikatur "UrlG §4 Abs5" --gericht Justiz --text` liefert genau 8 Rechtssätze, wie der Kopf sagt. Keiner davon betrifft die Verlängerung um die Karenz. RS0113021 (`ECLI:AT:OGH0002:2000:RS0113021`) steht wörtlich wie im Kopf. Die Übertragung auf das LAG ist dort als **Analogie** gekennzeichnet und nicht modelliert. Die weiteren Abfragen des Kopfes (null Treffer) habe ich nicht wiederholt.
* **Lean:**
  * `lake build AustrianLawLean.LAG.UrlaubKarenz AustrianLawLean.Fragen.Urlaubskarenz --wfail`: grün.
  * In einer Testdatei außerhalb des Repos, mit Kernel-`decide`: das Gegenbeispiel zu Fund 3.1 und die Ersatzzeugen zu Fund 4.1 und 4.2.
* **Webseite:**
  * API-Index aus den gebauten `.olean` erzeugt (`verify/ApiIndex.lean`).
  * `site/build.py --check-only --api-index …`: ohne Fehler. Alle Namen in Code-Schrift in Kopf, Docstrings, `site/module.md` und `site/befunde.md` lassen sich auflösen.
* **Kernlogik-Gate** (`python3 verify/kernlogik.py`): 0 harte Verstöße. `Karenzteil` hat keine Voreinstellungen. Die einzige Warnung betrifft eine fremde Datei.
* **Unabhängige Gegenprobe** in Python (`datetime`, Klemmregel nachgebaut, nichts aus dem Repo):
  * Alle Daten in Kopf, Docstrings und Fragen nachgerechnet, siehe „Geprüft ohne Fund“.
  * Schärfe: Ende des Urlaubsjahres an jedem Tag von 2018 bis 2029, Beginn der Karenz an jedem Tag nach diesem Ende bis zum Ende der unverlängerten Frist, `k` von 1 bis 24. Der größte Abstand in beiden Richtungen ist genau `monateObergrenze k - monateUntergrenze k` für `k` von 1 bis 23. Bei `k = 24` ist er 1 (die Schranke sagt 2; `abstand_scharf` behauptet für 24 auch nichts). Kein Verstoß gegen die Schranke.
* **Mutationstest:** 10 Mutanten, das Modul und die Fragen zusammen übersetzt. Alle 10 wurden getötet.
  * `Karenzteil.tage` ohne `+ 1` und mit `+ 2`.
  * `ganzeMonate` ohne `vortag`.
  * `fristende` mit 23 statt 24 Monaten, mit `tage - 1`, mit `tage + 1` und ohne Karenz.
  * `verjaehrt` mit `Datum.le` statt `Datum.lt`.
  * `karenzTage` nur mit dem ersten Teil und als Maximum statt als Summe.

## Die Prüfaufträge

### (a) Rechtstext und Modell (Achse 1)

* **`fristende` und `verjaehrt`:**
  * Rechnung: zuerst zwei Jahre ab dem Ende des Urlaubsjahres (Tag gleicher Benennung, wie Annahme 3 in `LAG.Urlaub`), dann `tage` Tage später. Verjährt ist der Anspruch ab dem Tag danach (`Datum.lt`).
  * Das entspricht „verjährt nach Ablauf von zwei Jahren … verlängert sich … um den Zeitraum der Karenz“, sofern man den Zeitraum in Kalendertagen liest. Das ist als Lesart ausgewiesen (Annahme 2).
  * Annahme 2 nennt auch die dritte Rechnung (zuerst die Karenz, dann die zwei Jahre) als nicht modelliert. Das ist ehrlich.
* **`Karenzteil.tage`:** zählt beide Randtage mit und ergibt 0, wenn der letzte Tag vor dem ersten liegt (Annahme 4). Durch `Nat`-Subtraktion wird das Ergebnis nicht still verfälscht, weil `+ 1` vor der Subtraktion steht.
* **`karenzTage`:** summiert die Teile. Welche Teile zählen, überlässt das Modell dem Aufrufer (Annahme 3, ehrlich). Zu sich überschneidenden Teilen siehe Fund 4.8.
* **`Karenzteil.ganzeMonate`:** vom Beginn bis zum Vortag des Tages gleicher Benennung, mit Klemmregel. Im Docstring als Lesart bezeichnet. Zu Beginntagen vom 29. bis 31. siehe Fund 4.2.
* **Hinweis (kein Fund):** Für eine Karenz, die ganz innerhalb der laufenden Frist liegt, fällt die Lesart in Tagen mit einer Lesart als Hemmung zusammen: Die Frist steht während der Karenz still und läuft danach weiter. Das stützt die Lesart in Tagen. Wer das festhalten will, kann es in Annahme 2 als Satz ohne Beleg ergänzen.

### (b) Prosa und Lean-Sätze (Achse 2, Richtungstest)

* **`verjaehrt_iff`:**
  * Lean: `verjaehrt … t = true ↔ toTag(Ende der zwei Jahre) + t < toTag stichtag`. In Worten: „verjährt genau dann, wenn der Stichtag mehr als `t` Tage nach dem Ende der zwei Jahre liegt“. Das stimmt mit Docstring und Befund überein.
  * Für `ende` gibt es keine Voraussetzung. „Für jedes Ende“ ist also wahr.
* **`letzter_tag`:** Am letzten Tag nicht verjährt, am Tag danach verjährt. Beide Seiten der Grenze sind gezeigt, Beispiel 7. 9. / 8. 9. 2030.
* **`karenztage_nie_frueher`:**
  * Lean: `t ≤ t'`, und mit `t'` verjährt, also auch mit `t`. Das heißt „mehr Karenz verjährt nie früher“, wie die Prosa sagt.
  * Gegenprobe: Ende 31. 12. 2026, Stichtag 4. 3. 2029. Mit 62 Tagen verjährt, mit 10 Tagen auch, mit 63 Tagen nicht. Die Richtung stimmt.
* **`jeder_karenztag_zaehlt`:** Am letzten Tag der Frist mit `t + 1` Tagen ist der Anspruch mit `t` Tagen verjährt, mit `t + 1` Tagen nicht. Zusammen mit `letzter_tag` heißt das: Ein Tag mehr verschiebt den Eintritt um genau einen Tag. Der Satz stimmt.
* **`ohne_karenz_wie_monate`:** Die Voraussetzungen (gültiges Ende ab 2000) stehen auch im Docstring.
* **`ganzeMonate_tage`:** Für `k ≥ 1` liegt die Länge zwischen `monateUntergrenze k` und `monateObergrenze k` (zwei Monate: 59 bis 62). Bei `k = 0` sind beide Schranken 0. Das stimmt.
* **`verlaengerung_monate`:** Das Ende mit `k` Monaten liegt `monateUntergrenze k` bis `monateObergrenze k` Tage nach dem Ende ohne Karenz. Der Zusatz zum 29. Februar stimmt: Für das Ende 29. 2. 2024 endet die Frist ohne Karenz am 28. 2. 2026, mit einem Monat am 29. 3. 2026 (29 Tage).
* **`lesarten_abstand`:** Der Abstand ist in beiden Richtungen beschränkt, und die Prosa sagt das auch.
  * Die Zahlen stimmen: 2 Monate 62 − 59 = 3, 6 Monate 184 − 181 = 3, 12 Monate 366 − 365 = 1, 18 Monate 550 − 546 = 4.
* **`spaetestens_nach_abstand`:** Teil (1) sagt: Wer nach Monaten verjährt ist, ist nach Tagen spätestens `d` Tage später verjährt (Stichtag plus `d`). Teil (2) sagt dasselbe umgekehrt. Die Richtung ist richtig.
* **`abstand_scharf_zwei_monate` und `abstand_scharf`:** Der Abstand von 3 Tagen kommt in beiden Richtungen vor; nachgerechnet unter „Geprüft ohne Fund“. Zur Wahl der Zeugen siehe Fund 4.1.
* **Fragen:**
  * `frage_zwei_monate_drei_tage` verbindet `ganzeMonate_tage` und `lesarten_abstand` richtig, für jedes Ende und jeden Beginn ab 2000.
  * `frage_62_tage` und `frage_karenz_nicht_in_monaten` sagen in ihren Sätzen, was die Antworten sagen. Zur Prosa siehe Fund 4.3 und 4.4.

## Funde

### Klasse 1 und 2

Keine. Keine verdrehte Ungleichung, keine falsche Zahl, kein falsches Datum, kein Zitat, das vom RIS abweicht.

### Klasse 3

**3.1 Allgemeine Behauptung, nur an einem Beispiel bewiesen, und allgemein falsch: `LAG.UrlaubKarenz.keine_monatszahl_trifft`.**

* **Wo die Behauptung steht:**
  * Überschrift des dritten Befunds im Kopf von `AustrianLawLean/LAG/UrlaubKarenz.lean` (Zeile 58): „**Eine Karenz, die nicht in ganzen Monaten aufgeht, trifft keine Zahl von Monaten (`keine_monatszahl_trifft`)**“.
  * Fettgedruckter Satz im Docstring des Satzes (Zeilen 479 bis 480): „Eine Karenz, die nicht in ganzen Monaten aufgeht, kann die Rechnung in Monaten nicht treffen.“
  * Der Zusatz „an einem Beispiel“ in der Klammer davor schränkt die fettgedruckte Aussage nicht ein.
* **Was der Satz beweist:** nur den einen Fall (Urlaubsjahr bis 31. 12. 2026, Karenz 6. 5. 2027 bis 9. 1. 2029).
* **Gegenbeispiel** (in Lean mit `decide +kernel` geprüft und in Python nachgerechnet):
  * Urlaubsjahr bis 1. 7. 2027, Karenz 1. 2. bis 2. 4. 2028.
  * Das sind 62 Tage, und es sind keine ganzen Monate: Zwei ganze Monate ab 1. 2. 2028 enden nach `Karenzteil.ganzeMonate` am 31. 3. 2028.
  * Die Karenz beginnt nach dem Ende des Urlaubsjahres und vor dem Ende der unverlängerten Frist (1. 7. 2029).
  * Ergebnis: `fristende ⟨2027, 7, 1⟩ 62 = ⟨2029, 9, 1⟩ = (⟨2027, 7, 1⟩ : Datum).plusMonate (24 + 2)`. Die Rechnung in Tagen trifft also genau die Rechnung mit zwei Monaten.
* **Wo es richtig steht:** `site/befunde.md` sagt richtig „trifft im Beispiel keine Zahl ganzer Monate“. Auch die Frage `frage_karenz_nicht_in_monaten` bezieht sich nur auf ihren Fall und ist richtig.
* **Vorschlag:**
  * Überschrift: „Eine Karenz, die nicht in ganzen Monaten aufgeht, muss keine Zahl von Monaten treffen (Beispiel, `keine_monatszahl_trifft`)“.
  * Fettgedruckter Docstring-Satz: „… kann die Rechnung in Monaten verfehlen: Im Beispiel trifft keine Zahl von Monaten sie.“
  * Wünschenswert ist zusätzlich ein `example` mit dem Gegenbeispiel: Eine Karenz, die nicht in ganzen Monaten aufgeht, kann eine Zahl von Monaten auch genau treffen.

### Klasse 4: Prosa, Zeugen, Lesarten

**4.1 Die Zeugen für Richtung (1) in `LAG.UrlaubKarenz.abstand_scharf` liegen nach dem Ende der unverlängerten Frist.**

* Für Richtung (1) nimmt der Satz ein Urlaubsjahr bis 31. 1. 2024. Die Frist ohne Karenz endet dann am 31. 1. 2026, die Karenz beginnt aber erst am 1. 3., 1. 5. oder 1. 7. 2027.
* Zu diesem Zeitpunkt wäre der Anspruch nach beiden Lesarten schon seit über einem Jahr verjährt. Ob eine solche Karenz die Frist überhaupt verlängert, lässt Annahme 3 ausdrücklich offen.
* Der Befund im Kopf („Die Lesart in Tagen kann also um genau so viele Tage früher wie später enden“) stützt sich in dieser Richtung also auf eine zweifelhafte Konstellation.
* Die Aussage selbst stimmt trotzdem. Die Python-Suche (siehe „Werkzeuge“) findet für jedes `k` von 1 bis 23 Zeugen, bei denen die Karenz innerhalb der laufenden Frist beginnt.
* **Vorschlag:** In den drei Listen von `abstand_scharf` (und im Docstring) `⟨2024, 1, 31⟩` durch `⟨2027, 1, 31⟩` ersetzen. In Lean geprüft: Für alle 23 Werte von `k` verlängern die Monate dann um genau `monateUntergrenze k` (die Frist ohne Karenz endet am 31. 1. 2029), und alle drei Beginntage der Karenz liegen nach dem 31. 1. 2027 und vor dem 31. 1. 2029.
* Richtung (2) liegt schon richtig: Urlaubsjahr bis 1. 3., 1. 5. oder 1. 7. 2025, Karenz ab 31. 1. 2026.

**4.2 Die Konvention von `Karenzteil.ganzeMonate` für Beginntage vom 29. bis 31. fehlt in „Annahmen und Lesarten“.**

* Wenn die Klemmregel greift, endet die Karenz zwei Tage vor dem Monatsende. Beispiele:
  * Zwei Monate ab 31. 12. 2026 sind 31. 12. 2026 bis 27. 2. 2027 (59 Tage).
  * Ein Monat ab 31. 1. 2026 ist 31. 1. bis 27. 2. 2026 (28 Tage).
* Nach der Regel „fehlt der Tag im letzten Monat, mit dem Ablauf des letzten Tages dieses Monats“ läge der letzte Tag am 28. 2. (60 bzw. 29 Tage).
* Die Schranken `monateUntergrenze`/`monateObergrenze` ändert das nicht. Der Zeuge in Richtung (2) von `abstand_scharf` (Karenz ab 31. 1. 2026) hängt aber an dieser Konvention.
* Der Docstring von `ganzeMonate` sagt „(Lesart)“, nennt aber diesen Randfall nicht.
* **Vorschlag:** Den Randfall als Annahme 5 aufnehmen.
* Wahlweise für Richtung (2) die Karenz ab 1. 2. 2026 nehmen. In Lean geprüft: `(Karenzteil.ganzeMonate ⟨2026, 2, 1⟩ k).tage = monateUntergrenze k` für alle `k` von 1 bis 23. Weil dieser Beginn auf dem Monatsersten liegt, greift die Klemmregel bei der Karenz nicht.

**4.3 Im Kopf von `AustrianLawLean/Fragen/Urlaubskarenz.lean` wird „nicht gefunden“ zu „gibt es nicht“.**

* Der Kopf sagt: „Wie der ‚Zeitraum der Karenz‘ zu rechnen ist, sagt das Gesetz nicht und entscheidet keine Rechtsprechung.“
* Das Modul sagt richtig: „Gefunden ist damit keine Entscheidung …“. Nach Skill 2.6 darf „nicht gefunden“ nie als „gibt es nicht“ erscheinen.
* **Vorschlag:** „… sagt das Gesetz nicht, und eine Entscheidung dazu ist im RIS nicht gefunden“.

**4.4 `frage_62_tage` antwortet „Ja“, obwohl die Lesarten auseinandergehen.**

* Die Antwort ist „Ja, wenn man … in Kalendertagen rechnet (Lesart)“. Der Satz zeigt aber selbst, dass dieselbe Karenz nach der Rechnung in Monaten nur um 59 Tage verlängern kann.
* `frage_karenz_nicht_in_monaten` antwortet in derselben Lage (Lesarten gehen auseinander) mit „Offen“. Das ist uneinheitlich.
* **Vorschlag:** „**Antwort:** Nach der Rechnung in Kalendertagen ja; nach der Rechnung in ganzen Monaten nicht immer (59 bis 62 Tage). Beide sind Lesarten.“

**4.5 `keine_monatszahl_trifft`: Der Docstring sagt mehr als die Aussage des Satzes.**

* Der Docstring sagt: „bis 20 Monate spätestens am 31. 8. 2030, ab 21 Monaten frühestens am 30. 9. 2030“.
* Das wird nur im Beweis gezeigt (mit `plusMonate_mono_monate`). Die Aussage des Satzes enthält nur die Werte für 20 und 21 Monate und das `≠`.
* Inhaltlich ist es richtig (Python: Das Maximum für `k ≤ 20` ist der 31. 8. 2030, das Minimum für `k ≥ 21` der 30. 9. 2030).
* **Vorschlag:** In die Aussage aufnehmen, etwa `(k ≤ 20 → toTag (plusMonate … (24 + k)) ≤ toTag ⟨2030, 8, 31⟩) ∧ (21 ≤ k → toTag ⟨2030, 9, 30⟩ ≤ toTag (plusMonate … (24 + k)))`. Oder im Docstring als Beweisschritt bezeichnen.

**4.6 Im Kopf von `AustrianLawLean/LAG/UrlaubKarenz.lean` (Zeilen 10 bis 12) klingt das Ende der Karenz fest.**

* Der Kopf sagt, die Karenz „dauert bis zum Ablauf eines Lebensmonats des Kindes (§ 35 Abs 1), ihr Ende hängt also am Geburtstag“.
* § 35 Abs 1 nennt aber das **höchste** Ende („bis zum Ablauf des 22. Lebensmonats“, nach Abs 1a, Abs 8 und § 36 Abs 1 auch des 24.). Nach § 35 Abs 6 gibt der Elternteil „Beginn und Dauer“ bekannt, die Karenz kann also früher enden.
* **Vorschlag:** „und dauert höchstens, oft genau, bis zum Ablauf des 22. (bzw. 24.) Lebensmonats des Kindes (§ 35 Abs 1, Abs 1a)“.

**4.7 In `frage_karenz_nicht_in_monaten` fehlt bei den Annahmen der Hinweis-Vorbehalt.**

* Die Antwort nennt Tage, ab denen der Urlaub „schon“ verjährt ist („ab dem 8. September schon“, „am 1. September verjährt“).
* Unter „Annahmen“ steht aber nur die eigene Karenz und der Tag gleicher Benennung. Den Vorbehalt, ob die Verjährung ohne Hinweis des Betriebs eintritt (Issue #178), nennt nur der Dateikopf.
* Nach `AGENTS.md` 3.2 gehört die Annahme dorthin, wo der Leser das Ergebnis liest.
* **Vorschlag:** In der Frage selbst ergänzen: „Ob die Verjährung ohne Hinweis des Betriebs eintritt, lässt das Modell offen (Issue #178).“

**4.8 `karenzTage` zählt sich überschneidende Teile doppelt.**

* Übergibt man etwa die gleichzeitige Karenz beider Elternteile nach § 36 Abs 2 als zwei Teile, wird der gemeinsame Monat zweimal gezählt.
* Annahme 3 überlässt die Auswahl der Teile dem Aufrufer, sagt aber nicht, dass sie sich nicht überschneiden dürfen.
* **Vorschlag:** In Annahme 3 ergänzen: „Die übergebenen Teile überschneiden sich nicht; überschneidende Tage zählt `karenzTage` doppelt.“ Kein Code nötig.

## Geprüft ohne Fund

Nachgerechnet in Python:

* **Frage zur Karenz, die nicht in Monaten aufgeht:**
  * 6. 5. 2027 bis 9. 1. 2029 sind 615 Tage (20 Monate und 4 Tage; 6. 5. 2027 plus 20 Monate ist der 6. 1. 2029).
  * Ende der Frist nach Tagen am 7. 9. 2030; nach Monaten am 31. 8. 2030 (20 Monate) bzw. am 30. 9. 2030 (21 Monate).
  * Der Fall passt zum Gesetz: Bei einer Geburt am 10. 3. 2027 endet die Schutzfrist acht Wochen später am 5. 5. 2027, und der 22. Lebensmonat endet am 9. 1. 2029.
* **Zwei Monate Karenz:**
  * 1. 7. bis 31. 8. 2027 sind 62 Tage. Nach Monaten endet die Frist am 28. 2. 2029 (verjährt ab 1. 3. 2029), nach Tagen am 3. 3. 2029 (verjährt ab 4. 3.).
  * 1. 1. bis 28. 2. 2029 sind 59 Tage. Bei einem Urlaubsjahr bis 1. 7. 2027 endet die Frist nach Tagen am 29. 8. 2029 (verjährt ab 30. 8.), nach Monaten am 1. 9. 2029 (verjährt ab 2. 9.).
* **Geteilte Karenz:** 305 + 126 = 431 Tage, Ende der Frist am 7. 3. 2030.
* **Urlaubsjahr bis 29. 2. 2024:** Ende der Frist ohne Karenz am 28. 2. 2026, mit einem Monat am 29. 3. 2026.

Außerdem ohne Fund:

* Die Zahl der Rechtssätze (8).
* Der Eintrag in `site/befunde.md`: Er ist dort, wo Fund 3.1 im Kopf zu weit geht, richtig eingeschränkt.
* Die Zeile in `site/module.md`: Alle genannten Namen existieren.
* `stand.json`: Notizen zu §§ 35 und 36, Dokumentnummern.
* `FRAGEN_GRUPPE`: dieselbe Gruppe 2 wie `Urlaub` und `LandarbeitsG`.

## Issue-Kandidaten

* Keiner neu. Die Frage, wie der „Zeitraum der Karenz“ zu rechnen ist, ist eine Auslegungsfrage ohne gefundene Entscheidung. Ob sie ein eigenes Issue bekommt („Karenz in Tagen oder in ganzen Monaten, § 100 Abs 7 LAG / § 4 Abs 5 UrlG“), entscheidet der Maintainer. Der Inhalt wäre die Frage, die beiden Lesarten mit dem Beispiel aus `abstand_scharf_zwei_monate`, die Abfragen aus dem Kopf und als hilfreiche Fundstelle eine Entscheidung oder Materialien zu § 4 Abs 5 Satz 2 UrlG.

## CORRECTIONS.md-Kandidat

* Keiner: Das Modul ist neu und bisher nicht veröffentlicht.

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 `keine_monatszahl_trifft` allgemein formuliert | Überschrift im Kopf und fettgedruckter Satz des Docstrings auf das Beispiel beschränkt („muss keine Zahl von Monaten treffen“, „kann … verfehlen; im Beispiel …“); das Gegenbeispiel ist als eigener Satz `monatszahl_kann_treffen` aufgenommen (Urlaubsjahr bis 1. 7. 2027, Karenz 1. 2. bis 2. 4. 2028: nach Tagen und mit zwei Monaten Ende am 1. 9. 2029) und im Kopf genannt. |
| 4.1 Zeugen von `abstand_scharf`, Richtung (1) | Urlaubsjahr bis 31. 1. 2027 statt 31. 1. 2024; die Karenz liegt jetzt innerhalb der laufenden Frist; Docstring angepasst. |
| 4.2 Konvention von `Karenzteil.ganzeMonate` | Als Annahme 5 aufgenommen (Randfall bei Beginn am 29. bis 31., Beispiel 31. 12. 2026 bis 27. 2. 2027, die andere Lesart gäbe einen Tag mehr), im Docstring der Definition verwiesen; Zeuge in Richtung (2) von `abstand_scharf` beginnt jetzt am 1. 2. 2026, wo die Klemmregel nicht greift. |
| 4.3 „entscheidet keine Rechtsprechung“ im Kopf der Fragen | Ersetzt durch „eine Entscheidung dazu ist im RIS nicht gefunden“. |
| 4.4 `frage_62_tage` antwortet „Ja“ | Antwort jetzt „Offen, es hängt an der Rechnung“: in Kalendertagen ja, in ganzen Monaten nicht immer (59 bis 62 Tage); Hinweis-Vorbehalt ergänzt. |
| 4.5 Docstring von `keine_monatszahl_trifft` sagt mehr als die Aussage | Beide Schranken (bis 20 Monate höchstens 31. 8. 2030, ab 21 mindestens 30. 9. 2030) stehen jetzt in der Aussage des Satzes. |
| 4.6 Ende der Karenz klingt fest | Kopf: „dauert höchstens, oft genau, bis zum Ablauf des 22. (bzw. 24.) Lebensmonats des Kindes (§ 35 Abs 1 und 1a)“. |
| 4.7 Hinweis-Vorbehalt in `frage_karenz_nicht_in_monaten` | In den Annahmen der Frage ergänzt (Issue #178). |
| 4.8 überschneidende Karenzteile | Annahme 3 ergänzt: Die Teile überschneiden sich nicht; überschneidende Tage zählt `karenzTage` doppelt. |

Danach: beide Module mit `--wfail` gebaut, ganzes Gate grün.
