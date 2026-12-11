# Semantisches Review vom 11. Dezember 2026: Datum, scharfe Länge einer Frist von n Monaten; LAG, Verjährung allgemein

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3). Gegenstand ist der Inhalt dieses Beitrags vor
den Korrekturen, vier Dateien (381 Zeilen dazu, 2 weg):

* `AustrianLawLean/Grundlagen/Datum.lean`: neue Sätze `lt_of_toTag_lt`, `jahr_weiter`, `plusMonate_zwoelf_mehr`,
  `monate_laenge_unter_zwoelf`, `monate_laenge`, `monate_untergrenze_erreicht`, `monate_obergrenze_erreicht`, `schaltjahre_abstand`,
  `zwei_jahre_laenge`, `zwei_jahre_grenzen`; neue Definitionen `monateUntergrenzeRest`, `monateObergrenzeRest`, `monateUntergrenze`,
  `monateObergrenze`; Beispiele zu `plusMonate_mono`, `plusMonate_mono_monate`, `lt_of_toTag_lt`, `plusMonate_zwoelf_mehr`, `monate_laenge`;
  ein neuer Punkt im Dateikopf.
* `AustrianLawLean/LAG/Urlaub.lean` (§ 100 Abs 7 LAG): `verjaehrt_iff`, `karenz_nie_frueher`, `verjaehrt_bleibt`, `verjaehrung_tage`,
  `verjaehrung_tag_731`, je ein Beispiel; ein neuer Befund im Kopf; Docstring von `karenz_verlaengert` angepasst.
* `AustrianLawLean/Fragen/Monatsfrist.lean`: `frage_zwei_monate`, `frage_sechs_monate`.
* `AustrianLawLean/Fragen/LandarbeitsG.lean`: `frage_urlaub_verjaehrung_karenz`.

Anlass ist das Review `reviews/2026-12-11-pr577-datum.md`, das (a) Beispiele zu `plusMonate_mono` und `plusMonate_mono_monate`,
(b) einen allgemeinen Satz für `LAG.Urlaub.verjaehrt` mit Karenz (dort Issue-Kandidat 1, inzwischen Issue #717) und (c) die scharfe
Länge einer Frist von `n` Monaten (zwei Monate 59 bis 62 Tage) verlangt hat.

## Gesamturteil: mergen, ja

Alle drei Wünsche des Vorreviews sind erfüllt, und zwar vollständig: (a) die beiden Beispiele sind wörtlich die vorgeschlagenen,
(b) `karenz_nie_frueher` ist genau der in Issue #717 gefragte Satz (in der Form `k ≤ k'`), (c) `monate_laenge` beweist für jedes `n`
die scharfen Schranken, die untere ist für `n` bis 24, die obere für `n` bis 23 im Kernel erreicht, und für 24 Monate zeigt
`zwei_jahre_laenge`, dass die allgemeine obere Schranke dort nicht mehr scharf ist. Jede Zahl im Diff stimmt (unabhängig in Python
nachgerechnet, siehe unten). Keine bestehende Definition ist geändert (die zwei entfernten Zeilen sind der alte Docstring von
`karenz_verlaengert`, der auf den fehlenden allgemeinen Satz hinwies). Kein `sorry`, `axiom`, `native_decide`, `#exit`, `debug.*`,
`set_option` in den hinzugefügten Zeilen.

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 6. Keiner betrifft die Richtigkeit eines Satzes; es geht um Prosa, die etwas
mehr sagt als bewiesen ist, um fehlende Beispiele für einzelne Teile und um Folgearbeiten (PLAN, Issue).

## Werkzeuge und Quellen

* **Diff gelesen**, Datei für Datei, dazu die Definitionen, auf die die neuen Sätze bauen: `Datum.gueltig`, `Datum.le`, `Datum.lt`,
  `Datum.schluessel`, `Datum.toTag`, `Datum.plusMonate`, `toTag_lt`, `plusMonate_mono`, `plusMonate_mono_monate` in
  `Grundlagen/Datum.lean`; `verjaehrt`, `verjaehrung_grenzen` und Annahme 3 in `LAG/Urlaub.lean`.
* **Lean:** Die vier geänderten Dateien einzeln mit `lake env lean -M 2048` über `tools/begrenzt.sh` übersetzt (kein `lake build` der
  Bibliothek): `Grundlagen/Datum.lean` in rund 25 Sekunden, die drei anderen ebenfalls, alle ohne Fehler und ohne Warnung. Dazu eine
  Testdatei unter `paket/tmp-review/` (danach gelöscht), in der die unten vorgeschlagenen Ergänzungen (Fund 2 und 4) und eine
  Gegenprobe zu Fund 3 durchgehen. Das ganze Gate (Abschnitt 3.3 von `AGENTS.md`) ist nicht gelaufen, weil gerade ein anderer Bau läuft.
* **Unabhängige Gegenprobe in Python** (`datetime`, `calendar`, eigene Nachbildung der Klemmregel, nichts aus dem Repository):
  * Für alle 146 097 Tage von 2000 bis 2399 (ein voller Zyklus des gregorianischen Kalenders) und jedes `n` von 0 bis 60 die kürzeste und
    längste Länge von „plus `n` Monate“: Keine Verletzung von `monateUntergrenze n ≤ Länge ≤ monateObergrenze n`. Die Tabellen
    `monateUntergrenzeRest` (0, 28, 59, 89, 120, 150, 181, 212, 242, 273, 303, 334) und `monateObergrenzeRest` (0, 31, 62, 92, 123, 153,
    184, 215, 245, 276, 306, 337) sind genau Minimum und Maximum für `n` von 0 bis 11. Die untere Schranke wird für jedes `n` bis 60
    erreicht (ab 48 Monaten nur über das Nicht-Schaltjahr 2100), die obere für `n` bis 23 und **für kein `n` von 24 bis 60** (24: 731
    statt 732; 36: 1096 statt 1098; 48: 1461 statt 1464).
  * `monate_untergrenze_erreicht`: Beginn 31. 1. 2026 trifft die untere Schranke für `n` von 0 bis 24 (ab 25 nicht mehr).
    `monate_obergrenze_erreicht`: alle 23 Werte von 1 bis 23 sind auf die drei Listen verteilt (15 + 6 + 2), und an den genannten
    Beginntagen (1. 3., 1. 7., 1. 5. 2027) wird die obere Schranke jeweils erreicht.
  * `jahr_weiter` (alle Jahre 2000 bis 2399, alle Monate, `t` von 1 bis 39) und `plusMonate_zwoelf_mehr` (alle Tage 2000 bis 2399,
    `n` von 0 bis 47): immer 365 oder 366 Tage, keine Ausnahme.
  * Alle Daten und Abstände der Docstrings, Beispiele und Fragen: 31. 1. 2026 + 2 Monate = 31. 3. 2026 (59 Tage); 1. 7. 2027 + 2 =
    1. 9. 2027 (62); 31. 1. 2026 + 6 = 31. 7. 2026 (181, ein Tag unter 26 Wochen); 1. 3. 2027 + 6 = 1. 9. 2027 (184); 1. 3. 2027 + 18 =
    1. 9. 2028 (550); 29. 1. 2023 + 1 = 28. 2. 2023 und + 13 = 29. 2. 2024 (366 Tage dazwischen); 29. 2. 2024 bis 28. 2. 2025 (365);
    28. 2. 2023 bis 29. 2. 2024 (366); 31. 12. 2026 + 24 = 31. 12. 2028, + 30 = 30. 6. 2029, + 36 = 31. 12. 2029; 31. 1. 2026 + 24 =
    31. 1. 2028 (730); 1. 3. 2027 + 24 = 1. 3. 2029 (731); 31. 12. 2025 + 24 = 31. 12. 2027, der 1. 1. 2028 ist der 731. Tag;
    31. 12. 2026 bis 31. 12. 2028 sind 731 Tage, bis 1. 1. 2029 sind es 732. Alle stimmen.
* **Wortlaut:** Das einzige wörtliche Gesetzeszitat im Diff (§ 100 Abs 7 Satz 2 LAG in `frage_urlaub_verjaehrung_karenz`: „verlängert
  sich bei Inanspruchnahme einer Karenz gemäß den §§ 35 bis 39 um den Zeitraum der Karenz“) ist Zeichen für Zeichen ein Teil des Zitats
  im Kopf von `LAG/Urlaub.lean`, das gegen das RIS geprüft ist. Das RIS selbst wurde für dieses Review nicht abgefragt (derzeit für
  automatisierte Zugriffe gesperrt); der Diff bringt keine neue Fundstelle, keine Rechtsprechung, keine Spannung und keine Wertung.
* **Namen in Code-Schrift:** Alle neuen Namen gibt es; `verjaehrt_bleibt` gibt es zweimal (auch in `ABGB/Verjaehrung.lean`), im Kopf von
  `LAG/Urlaub.lean` entscheidet aber das eigene Modul (`site/build.py`, `api_links`), es ist also kein Fehler für `verify/check_links.sh`.
* **GitHub** (nur lesend): Issue #717 „Soll LAG.Urlaub.verjaehrt einen allgemeinen Satz … bekommen?“ ist offen.

## Prüfung der Sätze (Richtung, Quantoren, Grenzen)

* **`lt_of_toTag_lt`**: aus `toTag a < toTag b` folgt `lt a b`, wenn beide gültig sind und `b` ab 2000 liegt; der Docstring sagt genau
  das. Für `a` vor 2000 bleibt der Satz richtig (dann liegt `a` ohnehin vor `b`). Beispiel vorhanden.
* **`monate_laenge`**: `toTag d + monateUntergrenze n ≤ toTag (plusMonate d n) ≤ toTag d + monateObergrenze n` für jedes gültige `d`
  ab 2000 und jedes `n`; Richtung und Quantor wie im Docstring („mindestens … höchstens“). „Rechnerisches Ende, vor der Verschiebung
  über freie Tage“ steht da. Für `n = 1` und `n = 12` fallen die Schranken mit `monatsfrist_laenge` (28 bis 31) und
  `jahresfrist_laenge` (365 bis 366) zusammen.
* **Scharf:** „Erreicht“ ist für die untere Schranke durch `monate_untergrenze_erreicht` (∀ `n < 25`) und für die obere durch
  `monate_obergrenze_erreicht` (jedes `n` von 1 bis 23 einzeln) im Kernel belegt, die Nicht-Schärfe bei 24 durch `zwei_jahre_laenge`
  zusammen mit `zwei_jahre_grenzen`. Zu „ab 24 nicht mehr“ siehe Fund 1.
* **`plusMonate_zwoelf_mehr`** und **`jahr_weiter`**: 365 bis 366 Tage, auch bei verschiedener Klemmung (Beispiel 28. 2. 2023 zu
  29. 2. 2024: 366). Der Beweis von `monate_laenge` für `n ≥ 12` geht über diesen Schritt per Induktion; das erklärt, warum die obere
  Schranke 366 je zwölf Monate addiert und ab 24 Monaten zu grob wird. Das ist im Docstring von `monateObergrenze` richtig begründet.
* **`schaltjahre_abstand`** und **`zwei_jahre_laenge`**: 730 bis 731 Tage, beide Ränder in `zwei_jahre_grenzen` erreicht.
* **`verjaehrt_iff`** (als Hilfssatz ausgewiesen): `verjaehrt` genau dann, wenn das rechnerische Fristende eine kleinere Tageszahl hat
  als der Stichtag; beide ab 2000, beide gültig. Richtig herum (`lt`-Ende vor Stichtag ⇔ `toTag`-Ende `<` Stichtag).
* **`karenz_nie_frueher`**: `k ≤ k'` und mit `k'` verjährt ⇒ mit `k` verjährt; „Umgekehrt gelesen“ im Docstring ist die Kontraposition,
  richtig. Die Lesart (Annahme 3: Karenz in ganzen Monaten, Tag gleicher Benennung) ist genannt. Beispiel (1. 7. 2029, sechs Monate
  Karenz, Frist bis 30. 6. 2029) stimmt.
* **`verjaehrt_bleibt`**: ohne Gültigkeitsannahme, wie der Docstring sagt („für beliebige Werte“), als Entfaltung ausgewiesen.
* **`verjaehrung_tage`**: höchstens 730 Tage ⇒ nicht verjährt; mindestens 732 Tage ⇒ verjährt. Prosa „bis 730 Tage … nie verjährt und
  ab dem 732. Tag immer, am 731. Tag je nachdem“ und Überschrift „Die Verjährung tritt am 731. oder 732. Tag … ein“ passen dazu, weil das
  Fristende 730 oder 731 Tage nach dem Ende liegt. **`verjaehrung_tag_731`** zeigt beide Ausgänge am 731. Tag (Ende 31. 12. 2025:
  verjährt; Ende 31. 12. 2026, Frist über den 29. 2. 2028: nicht verjährt).
* **Fragen:** Alle drei beginnen mit „Nein.“, nennen „rechnerisch“ bzw. die Lesart des Moduls, verwenden die Begriffe des Gesetzes
  („Karenz“, „Ende des Urlaubsjahres“, „verjähren“), und die Antwort ist im Lean-Satz enthalten (`frage_zwei_monate` allgemein und mit
  beiden Rändern; `frage_urlaub_verjaehrung_karenz` allgemein für jeden gültigen Stichtag und an den konkreten Tagen). Zu den Lücken
  siehe Fund 4. Die Frage zum LAG nennt ausdrücklich, dass das Modell nicht sagt, ob die Verjährung ohne Hinweis des Betriebs eintritt
  (unionsrechtliche Spannung im Kopf von `LAG/Urlaub.lean`): gut.

## Funde

Schwere: **Klasse 1** (verdrehte Richtung/Rundung), **Klasse 2** (direkter sachlicher Widerspruch), **Klasse 3** (überzogene
Behauptung, stille Festlegung), **Klasse 4** (kleinere Unschärfen, Form, Folgearbeiten).

### Klasse 1

Keine. Jede Ungleichung läuft so, wie die Prosa sie liest („mindestens“ `≤` links, „höchstens“ `≤` rechts; „nie früher verjährt“ als
Implikation von `k'` auf `k`; „bis 730 Tage nie“ als `≤ … + 730 → false`), mit Zahlenbeispielen in beide Richtungen nachgerechnet.

### Klasse 2

Keine. Alle Zahlen, Daten und Tabellenwerte stimmen (Python-Gegenprobe oben).

### Klasse 3

Keine.

### Klasse 4

1. **`Grundlagen/Datum.lean`, Docstring von `monateObergrenze` und Kopf: „ab 24 Monaten nicht mehr [scharf]“ ist nur für 24 bewiesen;
   die Überschrift des Kopfpunkts sagt „scharf“ ohne Einschränkung.**
   * **Befund:** Der Docstring von `monateObergrenze` sagt „Scharf für `n` bis 23 …; ab 24 Monaten nicht mehr“, also eine Aussage über
     jedes `n ≥ 24`. Bewiesen ist sie nur für `n = 24` (`zwei_jahre_laenge` mit `zwei_jahre_grenzen`). Sie stimmt (in Python für 24 bis
     60 über einen vollen 400-Jahres-Zyklus nachgerechnet: die obere Schranke wird nie erreicht), ist aber kein Satz. Der Kopfpunkt
     beginnt mit „**Frist von `n` Monaten, scharf (`monate_laenge`)**“ und schränkt erst im letzten Satz ein („Für mehr als 24 Monate
     sind die Schranken richtig, aber nicht als scharf bewiesen“); dass die obere Schranke ab 24 tatsächlich *nicht* scharf ist, steht
     dort nicht, und die Überschrift des Abschnitts heißt „(scharfe Schranken)“. Gleiches gilt im Kleinen für „Für `n = 0` ist sie 0
     (`plusMonate d 0 = d`)“ im Docstring von `monate_obergrenze_erreicht`: richtig (folgt aus `monate_laenge d 0`), aber als Gleichung
     `plusMonate d 0 = d` nirgends bewiesen.
   * **Vorschlag:** Im Docstring von `monateObergrenze` „ab 24 Monaten nicht mehr“ ersetzen durch „bei 24 Monaten nicht mehr
     (`zwei_jahre_laenge`: höchstens 731, die Schranke sagt 732); für mehr als 24 Monate nachgerechnet, nicht bewiesen“. Im Kopf die
     Überschrift „Frist von `n` Monaten, scharf bis 24 Monate (`monate_laenge`)“ und den letzten Satz „Für mehr als 24 Monate sind die
     Schranken richtig; die untere ist nicht als scharf bewiesen, die obere ist es bei 24 Monaten nachweislich nicht“. Bei `n = 0`
     „(`monate_laenge d 0`: Länge 0)“ statt der Gleichung.

2. **`LAG/Urlaub.lean`, `verjaehrung_tage`: Der erste Teil (bis 730 Tage nicht verjährt) hat kein Beispiel auf konkreten Daten.**
   * **Befund:** Das `example` danach wendet nur den zweiten Teil an (1. 1. 2029, 732 Tage). Der erste Teil wird nirgends mit Daten
     gezeigt, die seine Annahme erfüllen; `PAKET.md` und der Skill verlangen für jeden Hauptsatz Nicht-Leerheit, hier also für jede der
     beiden Implikationen. Ebenso hat die Commit-Nachricht „Beispiele … zu jedem neuen allgemeinen Satz“; für die Hilfssätze
     `verjaehrt_iff`, `jahr_weiter`, `schaltjahre_abstand` und `monate_laenge_unter_zwoelf` gibt es keine eigenen Beispiele (sie sind
     über die Hauptsätze mittelbar belegt, das ist in Ordnung, nur die Nachricht sagt mehr).
   * **Vorschlag** (geht in Lean durch, getestet):
     ```lean
     /-- Beispiel zum ersten Teil von `verjaehrung_tage`: Ende des Urlaubsjahres 31. 12. 2025, Stichtag 31. 12. 2027, genau 730 Tage
         danach (letzter Tag der Frist): nicht verjährt. -/
     example : Datum.toTag ⟨2027, 12, 31⟩ = Datum.toTag ⟨2025, 12, 31⟩ + 730 ∧
         verjaehrt ⟨2025, 12, 31⟩ ⟨2027, 12, 31⟩ 0 = false :=
       ⟨by decide, (verjaehrung_tage _ _ (by decide) (by decide) (by decide) (by decide)).1 (by decide)⟩
     ```

3. **`LAG/Urlaub.lean`, Kopf, und `Fragen/LandarbeitsG.lean`, `frage_urlaub_verjaehrung_karenz`: „jeden Stichtag“, der Satz verlangt
   einen gültigen.**
   * **Befund:** Der neue Kopfpunkt sagt „Für jedes Ende des Urlaubsjahres ab 2000 und jeden Stichtag im Modell“, die Frage „für jedes
     Ende des Urlaubsjahres ab 2000 und jeden Stichtag“. `karenz_nie_frueher` setzt `ende.gueltig` und `stichtag.gueltig` voraus,
     `verjaehrung_tage` zusätzlich `2000 ≤ stichtag.jahr`. Die Aussage ist also schwächer als die Prosa. (Für `karenz_nie_frueher`
     wäre die Annahme über den Stichtag entbehrlich, weil `lt` lexikographisch ist und `plusMonate ende (24 + k)` in `k` lexikographisch
     wächst; Gegenprobe mit dem ungültigen Stichtag ⟨2029, 13, 5⟩ ergibt mit 0 und 12 Monaten beide `true`. Bewiesen ist es so nicht.)
   * **Vorschlag:** In Kopf und Frage „jedes gültige Ende des Urlaubsjahres ab 2000 und jeden gültigen Stichtag“ schreiben (im Kopf für
     `verjaehrung_tage` „… und jeden gültigen Stichtag ab 2000“). Alternativ `hs` aus `karenz_nie_frueher` entfernen und den Satz direkt
     über `lt` beweisen; dann stimmt „jeden Stichtag“ für diesen Satz.

4. **Fragen: Allgemeines bzw. „erst“ in der Antwort, das der Satz der Frage nicht enthält.**
   * **Befund:** (a) `frage_sechs_monate` sagt „Allgemein ist eine Frist von sechs Monaten rechnerisch 181 bis 184 Tage lang
     (`monate_laenge`, …)“, der Satz enthält aber nur `monateUntergrenze 6 = 181 ∧ monateObergrenze 6 = 184` und die zwei Beispiele, nicht
     die Aussage für jedes Datum (anders als `frage_zwei_monate`, die `monate_laenge d 2` einbindet). (b) `frage_urlaub_verjaehrung_karenz`
     sagt „mit zwölf Monaten Karenz **erst** am 1. Jänner 2030“; der Satz zeigt „am 1. 1. 2029 nicht verjährt“ und „am 1. 1. 2030
     verjährt“, aber nicht „am 31. 12. 2029 noch nicht“. Das steht in `verjaehrung_grenzen`, nicht in der Frage. Beides ist richtig,
     nur nicht im Satz, den die Frage trägt.
   * **Vorschlag** (geht in Lean durch, getestet): In `frage_sechs_monate` eine allgemeine Hälfte wie in `frage_zwei_monate`
     aufnehmen (Parameter `d`, `hd`, `h2000` und `monate_laenge d 6 hd h2000` als ersten Teil). In `frage_urlaub_verjaehrung_karenz`
     `LAG.Urlaub.verjaehrt ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ 12 = false` als weiteren Teil (`by decide`) dazunehmen.

5. **`Grundlagen/Datum.lean`, Docstring von `jahr_weiter`: die Annahme „ab 2000“ fehlt.**
   * **Befund:** Der Satz setzt `2000 ≤ j` voraus, der Docstring sagt nur „Ein Jahr weiter im selben Monat … sind es 365 oder 366 Tage“.
     Die Annahme ist nötig: für `j = 1999` zählt `toTag` nur den Tag im Jahr (Kopf, „Vor dem Jahr 2000“), dann ist ⟨1999, 1, 1⟩ zu
     ⟨2000, 1, 1⟩ in Tageszahlen 0 Tage, nicht 365.
   * **Vorschlag:** „Ein Jahr weiter im selben Monat (Jahr ab 2000, Tag `t`, mit Klemmregel in beiden Jahren) …“.

6. **Folgearbeiten außerhalb des Diffs: PLAN, Issue #717, Modultabelle.**
   * **Befund:** `PLAN.md`, AP 163, Offen 2 g) sagt noch „der allgemeine Satz für `LAG.Urlaub.verjaehrt` fehlt noch“; das ist mit
     `karenz_nie_frueher` erledigt. Issue #717 fragt genau nach diesem Satz und ist offen; die Commit-Nachricht enthält kein „Fixes #717“.
     `site/module.md` nennt in der Zeile `Grundlagen/` und in der Zeile `LAG/Urlaub.lean` keinen der neuen Hauptsätze
     (`monate_laenge`, `karenz_nie_frueher`).
   * **Vorschlag:** In `PLAN.md` „erledigt am 11. 12. 2026: `LAG.Urlaub.karenz_nie_frueher`, dazu `Grundlagen.Datum.monate_laenge`
     (scharfe Länge von `n` Monaten)“ ergänzen; Issue #717 mit dem Commit schließen (nach Review und Push, mit Kommentar: Datei,
     Deklaration, was offen bleibt, etwa die Lesart „Karenz in ganzen Monaten“); in `site/module.md` `monate_laenge` und
     `karenz_nie_frueher` in die beiden Zeilen aufnehmen.

Zahlen: Klasse 1: 0, Klasse 2: 0, Klasse 3: 0, Klasse 4: 6 (keiner behoben; das Review ändert keine Datei außer dieser).

## Gut gelöst

* **Scharfe Schranken als Tabelle plus Induktion.** `monateUntergrenzeRest` und `monateObergrenzeRest` sind genau Minimum und Maximum für
  0 bis 11 Monate (über 400 Jahre nachgerechnet), `monate_laenge_unter_zwoelf` beweist sie durch vollständige Fallunterscheidung über
  Monat und Schaltjahr, `monate_laenge` hebt sie mit `plusMonate_zwoelf_mehr` auf jedes `n`. Der Beweis ist nicht trivial und kommt ohne
  großes `decide` aus.
* **„Scharf“ ehrlich begrenzt und belegt.** Die Schärfe ist im Kernel gezeigt, wo sie behauptet wird (untere bis 24, obere bis 23, mit
  Beginntagen, die sich nachrechnen lassen), und die Grenze der Schranke ist bei 24 Monaten bewiesen (`zwei_jahre_laenge`, 731 statt
  732) und begründet (zwei aufeinanderfolgende Jahre sind nie beide Schaltjahre, `schaltjahre_abstand`).
* **Wünsche des Vorreviews wörtlich umgesetzt.** Die zwei Beispiele zu `plusMonate_mono` und `plusMonate_mono_monate` sind die
  vorgeschlagenen; der allgemeine Satz zu § 100 Abs 7 LAG nutzt den dort genannten Hilfssatz (`lt_of_toTag_lt`).
* **Beidseitigkeit bei der Verjährung.** `verjaehrung_tage` gibt die sicheren Bereiche (bis 730, ab 732) allgemein, `verjaehrung_tag_731`
  zeigt beide Ausgänge des Grenztags an echten Daten, mit dem Schalttag als Grund.
* **Lesart überall genannt.** „Rechnerisch“, „ab 2000“, „Lesart der Fristberechnung (Annahme 3)“ und der offene Punkt zum fehlenden
  Hinweis des Betriebs stehen dort, wo der Leser das Ergebnis liest (Docstrings, Kopf, Fragen).
* **Kein Eingriff in Bestehendes.** Nur Hinzufügungen; der einzige geänderte Text ist der überholte Hinweis in `karenz_verlaengert`.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `Grundlagen/Datum.lean`: Docstring von `monateObergrenze` sagt jetzt „bei 24 Monaten nicht mehr“ und für mehr als 24 Monate „richtig, ob sie erreicht wird, ist nicht bewiesen“; Kopfpunkt „scharf bis 24 Monate“, letzter Satz „die untere ist dort nicht als scharf bewiesen, die obere ist es schon bei 24 Monaten nicht“; Überschrift des Abschnitts „(scharfe Schranken bis 24 Monate)“; bei `n = 0` Verweis auf `monate_laenge` statt der unbewiesenen Gleichung. |
| 2 | `LAG/Urlaub.lean`: Beispiel zum ersten Teil von `verjaehrung_tage` (Ende 31. 12. 2025, Stichtag 31. 12. 2027, 730 Tage, nicht verjährt) wie vorgeschlagen. Die Hilfssätze bleiben ohne eigenes Beispiel; die Commit-Nachricht der Korrektur sagt das. |
| 3 | Kopf von `LAG/Urlaub.lean` und `frage_urlaub_verjaehrung_karenz`: „jedes gültige Ende des Urlaubsjahres ab 2000 und jeden gültigen Stichtag (für `verjaehrung_tage` ab 2000)“. Die Annahme bleibt im Satz. |
| 4 | `frage_sechs_monate` enthält jetzt `monate_laenge d 6` für jedes gültige Datum ab 2000; `frage_urlaub_verjaehrung_karenz` zeigt zusätzlich „am 31. 12. 2029 mit zwölf Monaten Karenz nicht verjährt“, die Antwort sagt das. |
| 5 | Docstring von `jahr_weiter`: „Jahr `j` ab 2000“. |
| 6 | `site/module.md`: `monate_laenge`, `zwei_jahre_laenge` in der Zeile `Grundlagen/`, `karenz_nie_frueher`, `verjaehrung_tage` in der Zeile `LAG/Urlaub.lean` (Integrationscommit). Issue #717 wird im Text des PR als erledigt genannt („Fixes #717“). `PLAN.md` (AP 163, Offen 2 g) blieb zunächst unverändert; nach Fund 4.5 des zweiten Reviews (`reviews/2026-12-11-datum-monatsfrist-scharf-pr.md`) ist der Punkt dort als erledigt vermerkt. |
