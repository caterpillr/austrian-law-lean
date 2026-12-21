# Review: Lean-Aussagen des PR gemvbg-kuendigung-drei (SbgGVBG, TirGVBG, StmkGVBG, GemVBG/Frist, GemVBG/Vergleich, Fragen)

Keine Rechtsauskunft. Siehe README. Geprüft nur die Lean-Aussagen (Hypothesen, Namen, Befunde, Parameter, Grenzen); Wortlaut gegen RIS nicht geprüft (kein Netz). Lean wurde nicht ausgeführt; die Beweise wurden gelesen (alle `decide`/`rfl`/`omega`, keine leeren oder unerfüllbaren Hypothesen gefunden).

## Klasse 1 (falsche oder leere Aussage)

Keine.

## Klasse 2 (Aussage stärker als Beweis oder als der Text)

* **2.1 `TirGVBG/Dienstverhaeltnis.lean:116-119`, `GemVBG/Vergleich.lean:44-46, 91-95`, `Fragen/GemeindeVertragsbedienstete.lean:27-33`:** Abs 6 sagt nur, für den ersten Monat „kann“ eine Probezeit vereinbart werden. `probezeitEingehalten = false` (und in der Frage die Antwort „Nein“) ist der Umkehrschluss. Das Modul nennt ihn im Kopf als Lesart, aber Vergleich (Befund `probezeit_tirol_kuerzer`: „in Tirol nicht zulässig“, „dort endet die zulässige Probezeit am 31. Jänner“) und die Frage stellen ihn als Wortlautergebnis hin (Kernlogik-Regel „Schweigen ist nicht nein“). Entweder dreiwertiger Ausgang für die Tiroler Probezeit (`ueberErstenMonat` = offen/Lesart) oder im Befund und in der Antwort ausdrücklich „nach der Lesart Umkehrschluss“.
* **2.2 `SbgGVBG/Dienstverhaeltnis.lean:147-155` mit `:153-155`:** `probezeitWirksam` liest § 10a Satz 3 (keine neue Probezeit bei Verlängerung für dieselbe Funktion) nicht; `neueProbezeitMoeglich` ist nur in einem `example` benutzt. Eine Probezeit bei Verlängerung mit derselben Funktion kann also `.ja` ergeben. Zudem liefert `neueProbezeitMoeglich` `true`, wo der Text schweigt (keine Verlängerung): „möglich“ ist dort nicht belegt. Im Abschnitt „Nicht modelliert“ steht Satz 3 nicht. Entweder Parameter in `probezeitWirksam` aufnehmen (Ergebnis `.nein`, wenn `verlaengerung ∧ dieselbeFunktion`) oder als nicht verbunden ausweisen und Namen auf `…KeineNeueProbezeit` ändern.
* **2.3 `GemVBG/Vergleich.lean:88-92` Name `probezeit_tirol_kuerzer`:** Der Name behauptet „Tirol kürzer“ allgemein, bewiesen ist ein einzelnes Beispiel. Ein Allsatz (aus `plusMonate_mono_monate`: jede nach Tiroler Regel eingehaltene Probezeit ist nach der Salzburger eingehalten, die Umkehrung nicht) ist möglich und gäbe dem Namen und dem Befund Halt. Sonst Namen `…_beispiel`. Dasselbe, schwächer, für `begruendung_schwelle_verschieden`.
* **2.4 `GemVBG/Frist.lean:33-35` (`BefristungAusgang.unzulaessig`: „das Dienstverhältnis gilt als unbefristet“) und `SbgGVBG:157-163`, `StmkGVBG:116-121`:** Die Rechtsfolge „gilt als unbefristet“ steht in Abs 2 (Sbg) für das Fortsetzen über die Zeiträume hinaus; ob auch eine dritte Verlängerung (Anzahl, nicht Zeitraum) so wirkt, sagt der Text nicht. Der Ausgang trägt aber beides unter derselben Rechtsfolge (Docstring und Frage `frage_sbg_befristung_zwei_jahre`: „danach gilt das Dienstverhältnis als unbefristet“; nicht bewiesen, nur Prosa). Offene Lesart kennzeichnen oder die Rechtsfolge im Docstring auf die Zeitüberschreitung beschränken.

## Klasse 3 (Stil, Lücken ohne falsche Aussage)

* **3.1** Staffel-Grenzen bei 60, 120, 180 Monaten (5, 10, 15 Jahre) haben in allen drei Modulen keinen Beispielsatz an beiden Seiten (`sbg_frist_grenzen`, `tir_frist_grenzen`, `stmk_frist_grenzen` enden bei 24). Der Vergleichssatz `frist_gleich_drei` ist `rfl` und deckt sie nicht; das Einzelbeispiel `kuendigungsfrist 62` trifft nur einen Punkt. Ergänzen: 59/60, 119/120, 179/180.
* **3.2** `GemVBG/Vergleich.lean`: Die Prosa nennt den Unterschied der Befristung (Tirol einmal, drei Monate, gegen zweimal, 24 Monate), es gibt aber keinen Vergleichssatz mit Zahlen dazu (etwa `befristungVerlaengerung false 2 3`: Sbg zulässig, Tirol unzulässig). Ebenso keine Probezeitprobe mit Klemmregel (Beginn 31. Jänner).
* **3.3** `GemVBG/Vergleich.lean:68-70`: Der Docstring von `befristung_gleich_sbg_stmk` spricht auch von der Probezeit, der Satz betrifft nur die Befristung.
* **3.4** `probezeitHoechstdauerEingehalten`/`probezeitEingehalten` (Sbg, Tir, Stmk): `ende` vor `beginn` ergibt `true` (unmögliche Eingabe, nicht abgefangen).
* **3.5** `StmkGVBG/Dienstverhaeltnis.lean:60-62`: Der Befund sagt, die Probezeit-Höchstdauer sei „in der Befristungsfunktion abgebildet“; sie steht in `probezeitEingehalten`.
* **3.6** `TirGVBG/Dienstverhaeltnis.lean:36-37 und 43-44`: Lesart „Dauer in vollen Monaten“ doppelt. `SbgGVBG/Dienstverhaeltnis.lean:11`: „(Zusatz entfernt)“ ist als Quellenangabe unklar.
* **3.7** `GemVBG/Frist.lean:15-18`: Der Docstring nennt Schlüssel „1 und 2“ für Wochen; `schluessel (.wochen n) = n` gilt für beliebiges `n`. Die Aussage „jede Wochenfrist kürzer als jede Monatsfrist“ stimmt nur für `n < 1000`, ist nirgends bewiesen und wird von keinem Satz gebraucht.

## Klasse 4 (kein Mangel)

* Als „Entfaltung (ausgewiesen)“ gekennzeichnet sind `frist_gleich_drei`, `befristung_gleich_sbg_stmk`, `probezeit_gleich_sbg_stmk`; kein Schlüsselsatz der Modultabelle ist eine Entfaltung. Die Modultabelle nennt nur Sätze mit Zahlen.
* `probezeitWirksam`: feststehend vor offen (`probezeit_ueberschritten_nein`), beide Ausgänge (`.ja`, `.offen`) und die Überschreitung belegt. Keine Bool-Projektion einer Wertung, keine Voreinstellungen `Bool := true/false`, Teilzeit und Ausnahmen sind Pflichteingaben.
* `*_frist_monoton`: Hypothese `a ≤ b` erfüllbar, Beweis allgemein; Aussage „nie kürzer“ bezieht sich ausdrücklich auf den Ordnungsschlüssel.
* Grenzen beidseitig belegt: Begründung (Sbg 23/24, Stmk 11/12 und 23/24 Teilzeit, Tir 11/12), Befristung (Anzahl und Dauer, Sbg/Stmk 24/25 und dritte, Tir 3/4 und zweite), Probezeit (alle drei).
* Fragen: Antworten stimmen mit den Sätzen überein; offene Fälle sind als „Offen“ beantwortet (außer 2.1).

Zusammenfassung: Klasse 1: 0, Klasse 2: 4, Klasse 3: 7, Klasse 4: 4 Punkte.

## Erledigung

* **2.1** `ProbezeitAusgang` statt `Bool` in Tirol; Frage und Vergleich geben ‚nicht geregelt‘ aus (siehe auch den Bericht zum Rechtstext, Fund 1).
* **2.2** `neueProbezeitMoeglich` ersetzt durch `keineNeueProbezeit`; die fehlende Verknüpfung mit `probezeitWirksam` steht unter „Nicht modelliert“.
* **2.3** Umbenannt in `probezeit_unterschied_beispiel` und `begruendung_schwelle_beispiel`; Docstrings nennen sie Beispiele, keine Allsätze.
* **2.4** Docstring von `BefristungAusgang.unzulaessig` und die Frage zur Salzburger Befristung trennen die Grundregel von der Rechtsfolge des Abs 2.
* **Klasse 3:** Grenzsätze 59/60, 119/120, 179/180 (`frist_hohe_grenzen`); Quellenangabe bereinigt. Offen gelassen: `ende` vor `beginn`.
