# Review: Entschiedene Eingaben der `Verfeinerbar`-Instanzen (Issue #948)

## Umfang

Neue Sätze und Beispiele in `ArbVG/BetriebsratsschutzAllaussagen.lean`, `FMedG/Spende.lean`, `FMedG/Zulaessigkeit.lean`,
`StGB/Bausteine.lean`, `WrBaumSchG/Bewilligung.lean` und `WrBaumSchG/Schutz.lean`: acht Paare `…_entschiedenMaximal` und
`…_vollstaendig` sowie acht Beispiele. Geprüft gegen die Schnittstelle in `Grundlagen/WertungSchnittstelle.lean`. Kein
RIS-Abgleich (reine Logik, kein neuer Normgehalt).

Die Sätze sind wahr und nicht leer: Zu jeder Eingabe gibt es ein Beispiel, das `Entschieden` erfüllt. Ein weggelassenes
Konjunkt und `fun _ => True` machen `…_entschiedenMaximal` falsch; `fun _ => False` scheitert an den Beispielen.

## Funde

| Nr. | Klasse | Stelle | Fund | Vorschlag |
|---|---|---|---|---|
| 1 | 3 | alle 16 neuen Sätze | Kein einziger Satz wird in einem `example` auf konkrete Daten angewandt. Die acht Beispiele zeigen nur `Entschieden`. Es fehlt je ein Beispiel zu `kuendigung121_…`, `voraussetzung121_…`, `entlassung122_…`, `voraussetzung122_…`, `vorsorgeLage_…`, `vorsorge_…`, `lage_…`, `pruefen_…`, `pidLage_…`, `pid_…`, `pruefung_entschiedenMaximal`, `pruefung_ergebnis_vollstaendig`, `gruende_…`, `anspruch_…`, `ausnahmen_…`, `keinAusnahmegrund_…`. | Etwa `example : Verfeinerbar.Entschieden (keinAusnahmegrund Ausnahmen.keine) := keinAusnahmegrund_vollstaendig _ ⟨…⟩`; bei `…_entschiedenMaximal` mit einer Verfeinerung `y`: `y = x` aus `….2 x y … h`. |
| 2 | 3 | die acht `Entschieden`-Prädikate | Festgelegt ist nur eine Richtung. Ein zu **enges** Prädikat, das das Beispiel noch erfüllt, lässt alle Aussagen wahr: etwa „jede Wertung ist `nein`“ statt „ist nicht `offen`“ (`Kuendigung121`, `Entlassung122`, `Ausnahmen`), ebenso „jedes Feld hat den Wert aus dem Beispiel“ bei den anderen oder ein zusätzliches Konjunkt über eine Tatsache. `EntschiedenMaximal` wird bei engerem Prädikat nur schwächer, `Vollstaendig` ebenso. Höchstens der Beweistext bricht, nicht die Aussage. | Je Eingabetyp auch die Umkehrung: aus `≠ offen` in allen Feldern folgt `Entschieden` (ausgewiesen, Beweis durch die Konjunktion), oder ein Satz `Entschieden x ↔ …`. |
| 3 | 4 | Docstrings der `…_entschiedenMaximal` | Sie nennen nur „keine Verfeinerung ändert sie“; der Satz enthält auch die Reflexivität. Nicht überzogen, nur unvollständig. | Ergänzen: „jede Lage verfeinert sich selbst“. |
| 4 | 4 | `ArbVG/BetriebsratsschutzAllaussagen.lean`, Modulkopf | Der Kopf nennt Monotonie, die neuen Sätze nicht. | Kurz ergänzen. |
| 5 | 4 | `…_entschiedenMaximal`, Reflexivitätszweig | Einzelne Zeilen sind weit über 200 Zeichen lang. | Umbrechen. |

Die übrigen Docstrings sagen nicht mehr als die Aussagen; die Einschränkung auf eine Richtung ist gewahrt. Sprache und
Benennung passen, die Satznamen sind eindeutig. Rechtlich irreführend ist nichts: Die Sätze behaupten nur, dass bei
entschiedenen Wertungen kein Offen-Ausgang bleibt, nicht, wie er ausgeht.

## Urteil

Inhaltlich richtig, keine Funde der Klassen 1 und 2. Vor der Übernahme Fund 1 beheben; Fund 2 sollte mit behoben werden,
sonst ist `Entschieden` nur nach einer Seite festgelegt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (kein `example` wendet die Sätze an) | Je Eingabetyp ein `example` für die Maximalität (über `…_entschieden_gdw`, das `…_entschiedenMaximal` benutzt) und eines für den `…_vollstaendig`-Satz, jeweils an konkreten Daten. |
| 2 (`Entschieden` nur nach einer Seite festgelegt) | Je Eingabetyp der Satz `…_entschieden_gdw`: entschieden genau dann, wenn keine Verfeinerung etwas ändert. Mutanten `True`, `False`, je ein Konjunkt gestrichen und je ein Konjunkt auf `= .ja` oder `= .nein` verengt: 133 Mutanten in den sechs Dateien, alle scheitern. |
| 3 (Reflexivität, Modulkopf, Zeilenlänge) | Der Modulkopf in `ArbVG/BetriebsratsschutzAllaussagen.lean` nennt die neuen Sätze. Die Reflexivität ist Teil der Definition von `EntschiedenMaximal`, auf die die Docstrings verweisen; die Umkehrung steht jetzt als eigener Satz daneben. Zeilenlänge bleibt (im Projekt üblich). |
