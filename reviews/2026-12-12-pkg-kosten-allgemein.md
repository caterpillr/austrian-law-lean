# Semantisches Review vom 12. Dezember 2026: PKG § 16a, Abschnitt „Für alle Beträge (Tiefe)“ (Branch-Stand, ungecommittet)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
(Abschnitte 2 und 3) und `AGENTS.md` Abschnitt 3 (Wortlauttreue, Lesarten, Nicht-Leerheit).

## Gegenstand

* `AustrianLawLean/PKG/Kosten.lean`: der neue Abschnitt ab „Für alle Beträge (Tiefe)“ (acht Sätze, drei Beispiele).
* `site/module.md`: die neue Zeile der Tabelle (nur gelesen, Namen stimmen mit den Deklarationen überein).
* Nicht geprüft: `check_links.sh` (Webbau) wurde nicht ausgeführt; ob die Namen `h`, `x`, `ub` in Code-Schrift im
  Abschnittskopf dort Probleme machen, ist offen (sie stehen nicht in `site/code-ohne-api.txt`).

## Werkzeuge und Quellen

* `lake build AustrianLawLean.PKG.Kosten --wfail` läuft durch; `kostenbeitrag_ub_groesster` hängt nur von `propext`,
  `Classical.choice`, `Quot.sound` ab.
* Zahlen mit `#eval` in beide Richtungen: `hoechstKostenbeitragUnverfallbarkeit (some 30000)` bei 3 000 099 Cent gibt 30000,
  bei 3 000 100 gibt 30000; Beitragsfrei (some 100) bei 399 Cent gibt 1, bei 401 gibt 2, `(some 5)` bei 2001 gibt 5.
  Die drei `example` rechnen nach: 4 500 000 / 100 = 45 000 > 30 000 (also 30 000), 1 234 567 / 100 = 12 345,
  10 000 000 / 200 = 5 000 = 500 000 / 100, 25 000 000 · 55 / 10 000 = 137 500, und 137 501 · 10 000 > 25 000 000 · 55.
* RIS: nicht abgefragt. Das Paket ändert den Wortlaut des Kopfes nicht; der Abschnitt stützt sich nur auf die dort
  zitierten Absätze 2, 3 und 4a.

## Befund-Übersicht

Kein Fund der Klassen 1 oder 2. Zwei Funde der Klasse 3 (Prosa sagt mehr als der Satz), drei der Klasse 4.

## Funde

### 1. `kostenbeitrag_ub_monoton_hoechstbetrag`: „Valorisierung nach Abs 5 senkt ihn nie“ ist nicht bewiesen (Klasse 3)

Der Satz beweist nur: aus `h1 ≤ h2` folgt `k1 ≤ k2`. Dass die Valorisierung den Höchstbetrag nie senkt, steht weder im
Satz noch im Modell (Abs 5 ist laut „Nicht modelliert“ nicht abgebildet), und der Wortlaut „entsprechend dem … Verbraucherpreisindex …
mit dem Wert valorisiert, der sich aus der Veränderung des Wertes für den Monat Juli … gegenüber … Jänner 2006 ergibt“ schließt
bei einem gesunkenen Index nicht aus, dass der Betrag sinkt. Vorschlag: Klammer streichen oder als Anwendung
kennzeichnen („wenn der kundgemachte Betrag steigt, steigt auch der Höchstbetrag“).

### 2. `beitragsfrei_halber_satz`: Docstring verwischt, was bewiesen ist (Klasse 3)

Der Satz sagt: Abs-3-Höchstbetrag bei Deckungsrückstellung `2 * x` gleich Abs-2-Höchstbetrag bei `x`, jeweils mit demselben
`h`. Das stimmt (und gilt auch für `2 * x + 1`, weil `(2x+1)/200 = x/100`; das steht nicht da und ist nur eine Anmerkung).
Der Docstring formuliert „doppelte Deckungsrückstellung gleich Unverfallbarkeitsbetrag `x`“ (grammatisch unklar) und schließt mit
„die beiden Absätze unterscheiden sich im Satz, nicht im Aufbau“. Der Satz beweist nur die gleiche Rechenform, nicht den
gleichen Aufbau: Abs 2 ist ein einmaliger Beitrag je Übertragung, Abs 3 ein jährlicher je Anwartschaft, und die Grundbeträge (300 und
100 Euro) unterscheiden sich; der Satz setzt beide Höchstbeträge künstlich gleich. Vorschlag: „gleiche Rechenform bei gleichem `h`;
Zeitbezug (einmalig gegenüber jährlich) und Grundbetrag bleiben verschieden“.

### 3. `kostenbeitrag_ub_scharf` und `kostenbeitrag_beitragsfrei_scharf`: „begrenzt genau dann“ ist an der Kante ungenau (Klasse 4)

Beweisen: ab `ub ≥ 100*h` ist das Ergebnis `h`; darunter `ub/100`. Der Docstring sagt „der Höchstbetrag begrenzt den Prozentsatz
genau dann, wenn der Unverfallbarkeitsbetrag mindestens `100 * h` Cent beträgt“. Aber zwischen `100*h` und `100*h + 99` ist
`ub/100 = h`: der Höchstbetrag ändert dort nichts. Echt kürzend wirkt er erst ab `100*(h+1)` (Beispiel: `h = 30000`, `ub = 3 000 099`
gibt 30000, wie der Prozentsatz ohne Höchstbetrag). „Greift“ im Sinn „Ergebnis gleich `h`“ stimmt; „begrenzt“ im Sinn „kürzt“ nicht.
Vorschlag: „das Ergebnis ist genau ab `100 * h` Cent gleich `h`; kürzend wirkt der Höchstbetrag erst ab `100 * (h + 1)`“ oder die
beiden Fälle ohne „genau dann“. Das Gleiche gilt für `200 * h` bei Abs 3. Die Befunde im Kopf („über 30 000,00 Euro“) sind
davon unberührt, aber dort ist ebenfalls „begrenzt“ als „kürzt“ zu lesen; bei 30 000,50 Euro (3 000 050 Cent) ändert er nichts.

### 4. Die Beispiele wenden die Sätze nicht an (Klasse 4)

Die Docstrings der drei `example` sagen „Anwendung `beitragsfrei_halber_satz`“, „Anwendung `verguetung_sicherheits_vrg_groesster`“; nur
das erste Beispiel benutzt `kostenbeitrag_ub_scharf` im Beweis, die beiden anderen sind `by decide`. Das ist ehrlich genug, aber der
Wortlaut „Anwendung“ suggeriert mehr. Zudem prüft das zweite Beispiel (Grundbetrag 100 Euro, 10 000 Euro, 5 000 Euro) einen Fall, in dem
`min` beide Male nicht greift; das zeigt die Gleichheit, nicht ihre Tragweite (Vorschlag: zusätzlich ein Paar oberhalb der Schranke,
etwa 30 000 Euro gegenüber 15 000 Euro, beide 100,00 Euro). Das dritte Beispiel zeigt keine Rundung (Zahl geht auf); ein ungerader Wert
(etwa 25 000 001 Cent gibt ebenfalls 137 500) würde die Abrundung vorführen.

### 5. Beweiskunst: die Beweisstruktur in `kostenbeitrag_ub_groesster` und das `▸` im ersten `example` (Klasse 4)

Im ersten Teil von `kostenbeitrag_ub_groesster` ist `have := Nat.div_mul_le_self ub 100` doppelt und die Kette ungewöhnlich lang
(`k ≤ ub / 100` gilt schon aus `hk`, danach genügt `Nat.mul_le_of_le_div`). Das Beispiel beweist die zweite Hälfte mit
`(…).2 (by decide) ▸ by decide`, was nur durch Elaborationsglück trägt; ein schlichtes `by decide` täte dasselbe. Keine Auswirkung auf die Wahrheit.

## Was geprüft und in Ordnung ist

* **Richtungen:** `kostenbeitrag_ub_monoton` (mit `ub`) und `…_monoton_hoechstbetrag` (mit `h`) zeigen `k1 ≤ k2`; Zahlenprobe: ub 2 999 999 gegen
  3 000 000 gibt 29 999 gegen 30 000. Richtig.
* **Rundung:** `kostenbeitrag_ub_groesster` und `verguetung_sicherheits_vrg_groesster` beweisen genau „größter ganzer Cent-Betrag“
  (`k*100 ≤ ub`, `k ≤ h`, jedes `m` mit denselben Schranken ist `≤ k`; bzw. `k*10000 ≤ v*55 < (k+1)*10000`). Die Prosa stimmt mit
  dem Satz überein; die Abrundung ist als Lesart gekennzeichnet (im Abschnittskopf und in beiden Docstrings; im Dateikopf unter
  „Annahmen“). Nur die Quantoren des ersten Satzes sind für jedes `h`, `ub` (alle `Nat`); `some h` setzt das Modell voraus (`none`
  bleibt „kein Urteil“, wie oben im Modul).
* **Sicherheits-VRG:** `v * 55 / 10000` entspricht 0,55 vH; `verguetung_sicherheits_vrg_monoton` ist durch `Nat.div_le_div_right` korrekt.
* **Beispielzahlen** stimmen mit den Docstrings (siehe oben). Sie bilden die Prosa ab: 123,45 Euro, 50,00 Euro, 1 375,00 Euro.
* **Aussagekraft:** `kostenbeitrag_ub_groesster` und `…_scharf` sagen mehr als Ausrollen der Definition (Maximalität, geschlossene Form
  für alle `h`); die Monotonie-Sätze sind schwächer (sie folgen aus `Nat.div_le_div_right`), aber nicht leer.
  `beitragsfrei_halber_satz` ist ein echter Zusammenhang zwischen Abs 2 und Abs 3 (siehe Fund 2 für die Grenze).
* Keine `Bool`-Defaults, keine `Wertung`, kein `sorry`/`axiom`; keine Änderung am Modell (nur Sätze). `## Befunde` im Kopf
  nennt die neuen Sätze nicht; zulässig, aber ein Verweis auf `kostenbeitrag_ub_scharf` und `kostenbeitrag_ub_groesster` würde den Leser führen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstring von `kostenbeitrag_ub_monoton_hoechstbetrag`: Klammer zur Valorisierung ersetzt durch den Hinweis, dass Abs 5 nicht modelliert ist. |
| 2 | Docstring von `beitragsfrei_halber_satz`: „gleiche Rechenform bei gleichem Höchstbetrag“, einmalig/jährlich und Grundbeträge ausdrücklich unberührt. |
| 3 | Docstrings von `kostenbeitrag_ub_scharf` und `kostenbeitrag_beitragsfrei_scharf`: „Ergebnis ist ab … gleich `h`“, kürzend erst ab `100 * (h + 1)` bzw. `200 * (h + 1)`. Die Befunde im Kopf nennen die Schwelle nicht als Kürzung (dort unverändert: „begrenzt“ bei über 30 000,00 Euro stimmt für Beträge ab 30 001,00 Euro). |
| 4 | Beispiele heißen „Zu …“ statt „Anwendung“; Paar oberhalb der Schranke und ungerader Wert (25 000 001 Cent) ergänzt. |
| 5 | Beweis von `kostenbeitrag_ub_groesster` gekürzt, `▸` im ersten Beispiel durch `by decide` ersetzt. |
| Hinweis | Das Review wurde von einem zweiten Claude-Agenten erstellt, weil die GPT-Agenten nicht erreichbar waren. |
