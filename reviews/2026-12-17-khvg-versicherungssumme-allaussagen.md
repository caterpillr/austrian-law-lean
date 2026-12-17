Gemini nicht verfügbar (Claude-Subagent)

# Review: KHVG Versicherungssumme, Allaussagen und zwei Fragen (17. 12. 2026)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/KHVG/VersicherungssummeAllaussagen.lean`, die Fragen
`frage_summe_bus_plaetze` und `frage_personenschaden_ueber_teil` in `AustrianLawLean/Fragen/Kfzversicherung.lean`, Gegenlesen gegen den Wortlaut
§ 9 Abs 2 bis 6 und § 10 KHVG im Kopf von `AustrianLawLean/KHVG/Versicherungssumme.lean`. Kein RIS-Aufruf; Wortlaut nur gegen die dortigen
Kopf-Zitate (Zwischenspeicher nicht eigens geöffnet). Nicht gebaut (nur lesend).

## Gesamtbild

Alle Beträge (15 580 000, 7 790 000, 3 900 000, 14 240 000, 6 450 000, 1 340 000, 80 000 Euro) und die Zeilenzuordnung (Lkw bis 8 Plätze Z 4,
9 bis 19 Z 1; Omnibus bis 19 Z 1; Anhänger Z 3 mit Grenze 10) stimmen mit den Zitaten überein. Die Sätze selbst sind in der Richtung
richtig (`stufen` = aufgerundet; `stufen_schritt`, Sprungstellen 20, 25, 30 bzw. 11, 16, 21; `rente_verhaeltnis` = Abrundung; `gedeckt_voll_gdw`
ist wirklich eine Äquivalenz). Keine verdrehte Ungleichung gefunden. Gefunden: ein Widerspruch Prosa gegen Satz im Dateikopf (Klasse 2),
mehrere Behauptungen, die stärker sind als der zugehörige Satz (Klasse 3), und kleinere Unschärfen (Klasse 4).

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine.

## Klasse 2: direkter Widerspruch zwischen Prosa und Satz

* **Dateikopf, Punkt „Rente (§ 10)“, `rente_antiton_kapitalwert`:** Der Kopf sagt, die Rente „sinkt nie mit höherem Kapitalwert“. Der Satz
  beweist das Gegenteil: `kw ≤ kw' → gekuerzteRente kw' … ≤ gekuerzteRente kw …`, die Rente **steigt** also mit höherem Kapitalwert **nie**
  (sie sinkt oder bleibt). Gegenbeispiel zur Kopfaussage: Rente 100 000 Cent, Restsumme 30 000 000: Kapitalwert 40 000 000 gibt 75 000, Kapitalwert 50 000 000
  gibt 60 000, sie sank. Die Klammer im selben Satz („eine höhere Kapitalisierung kürzt mehr“) ist richtig. Zu ändern in „steigt nie mit höherem Kapitalwert“.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

1. **`gefahrgut_sach_ueber_sachteil` und Dateikopf „Einordnung“ („an einem Satz sichtbar gemacht“):** Der Satz ist die Zahl
   `10 * sachTeil < gefahrgutSummen.sachInsgesamt` und erwähnt weder `gedeckt` noch `Fahrzeug.gefahrgut`. Er zeigt nicht, dass `gedeckt` bei Gefahrgut
   falsch rechnet. Außerdem ist der Vergleich mit dem Sachteil der falsche Maßstab: `gedeckt` deckelt Personen- und Sachschäden **zusammen** an der
   Pauschalsumme (7 790 000 Euro), nicht den Sachschaden am Sachteil. Aussagekräftig wäre `gefahrgutSummen.sachInsgesamt > pauschal { art := .sonstiges }`
   oder ein Gegenbeispiel: `gedeckt { art := .sonstiges, gefahrgut := true } 0 1000000000 0 = 779000000`, obwohl Abs 6 Z 3 bis 15 580 000 Euro Sachschäden deckt
   (ebenso Z 1 und Z 2 für Personen). Der Kopf nennt `gefahrgut` ehrlich als ungelesen (Punkt 5 der Aufgabe: ja, ehrlich), aber der Beleg dafür sollte den Zusammenhang
   tatsächlich zeigen. Zudem quantifizieren die Sätze `pauschal_*`, `pauschal_mindestens`, `gesamtsumme_mindestens` über jedes `g : Bool` bzw. „jedes Fahrzeug“, also
   auch über Gefahrgutfahrzeuge, für die Abs 2 („Vorbehaltlich der Abs. 5 und 6“) die Pauschalsumme gar nicht anordnet. Der Kopf sollte dort („Pauschalsumme je
   Fahrzeugart“, „Untergrenze“) ausdrücklich „ohne Gefahrgut, das Feld bleibt im Modell unbeachtet“ sagen, nicht erst in der Einordnung.
2. **`pauschal_lkw_sprung_bei_neun`: „die größte einzelne Stufe der Tabelle“** (Docstring und Kopf): bewiesen ist nur der Sprung 8 auf 9 um 7 790 000 Euro. Dass
   keine andere Stufe größer ist, beweist kein Satz (es gilt, weil alle übrigen Schritte 3 900 000 Euro sind, siehe `pauschal_omnibus_schritt`, `pauschal_anhaenger_schritt`;
   die Art-Grenzen Omnibus/Lkw sind nicht gegeneinander verglichen). Entweder streichen („ein Sprung um 7 790 000 Euro, doppelt so groß wie eine Fünfergruppe“) oder als
   Satz über alle Arten beweisen.
3. **`frage_summe_bus_plaetze`:** Antwort und Kommentar behaupten „steigt nur bei Platz 20, 25, 30, …“ und „Platz 21 bis 24 ändern nichts“ unter Verweis auf
   `pauschal_omnibus_schritt`. Der Satz der Frage beweist aber nur Monotonie, einen Schritt 20 auf 21 (gleich) und den Schritt 24 auf 25. Das „nur“ (alle anderen Schritte
   ohne Änderung) und die Plätze 22 bis 24 stehen nicht im Satz der Frage. AGENTS 3.2 („ein Zahlenbeispiel beweist keinen Allsatz“): Zweites Konjunkt als
   `∀ p, pauschal ⟨omnibus, p+1⟩ = pauschal ⟨omnibus, p⟩ + (if 19 ≤ p ∧ (p-19)%5 = 0 then … else 0)` (direkt `pauschal_omnibus_schritt`) aufnehmen. Dazu: Die Frage sagt
   „Sitzplatz“, das Gesetz zählt „Plätze (Sitz- und Stehplätze) außer dem Lenkerplatz“; Fachbegriff des Gesetzes verwenden (AGENTS, Notiz AP 10) oder „Platz (Sitz- oder Stehplatz)“.
4. **`frage_personenschaden_ueber_teil`:** (a) Antwort „Nein“ mit Lesart gekennzeichnet; der Wortlaut des Abs 4 („jedenfalls … voll zu decken“) trägt die Lesart
   gut, sagt aber über Beträge oberhalb der Teile nichts (Abs 2 nur: Pauschalsumme „umfasst“ Personen- und Sachschäden). Ehrlicher ist ein Satz am Anfang der Antwort:
   „Nach dem Wortlaut offen, nach der Lesart des Moduls nein.“ (AGENTS: offene Lesarten nicht im Code entscheiden; sie ist als Lesart genannt und das Beispiel in
   `VersicherungssummeAllaussagen` zeigt den Unterschied, daher zulässig, aber nur knapp.) (b) Nicht genannte Annahmen: kein Gefahrgut (Abs 6 würde 7 790 000 Euro je Person
   anordnen; hier gleich, aber das Fahrzeug trägt über den Standard `gefahrgut := false` still die Annahme), kein weiterer Geschädigter und kein Sachschaden (Verteilung nicht
   modelliert), keine höhere vereinbarte Summe (Abs 1), Pkw als „alle anderen Fahrzeuge“. (c) Der Satz ist `decide` auf einem Zahlenbeispiel; die Antwort sagt allgemein
   „keine Obergrenze“ und zitiert `gedeckt_ohne_teilgrenzen`, benutzt ihn aber nicht. Besser den Allsatz einsetzen: `gedeckt_ohne_teilgrenzen _ 700000000 0 (by decide)`.
5. **Rundung (§ 10) ohne Unterschiedsbeispiel:** Die Abrundung ist als Lesart genannt (Kopf, `gekuerzteRente`, `rente_verhaeltnis`), aber alle Beispiele (75 000, 87 500, 60 000)
   rechnen glatt auf. Nach AGENTS 3.2 („fest verdrahtete Lesart nur, wenn ein Satz den Unterschied an einem Beispiel zeigt“) fehlt ein Fall mit Rest, etwa Kapitalwert 3, Restsumme 1,
   Rente 10: Abrundung 3, Aufrundung 4; `rente_verhaeltnis` zeigt es nur abstrakt.
6. **Omnibus bis acht Plätze (`omnibus_lkw`, `pauschal_mindestens`-Text):** Lesart (Abs 3 Z 1 ohne Untergrenze) ist gekennzeichnet, aber der Satz „Omnibus mit höchstens acht
   Plätzen hat das Doppelte des Lkw“ betrifft möglicherweise einen Fall, den es nicht gibt: Nach meiner Kenntnis ist ein Omnibus nach § 2 Abs 1 Z 8 KFG ein Kraftwagen für mehr
   als acht Personen außer dem Lenkerplatz (nicht gelesen, im RIS prüfen, bevor es in Kopf oder Befund steht). Stimmt das, ist der Satz über Eingaben ohne Anwendungsfall
   formuliert und der Hinweis „Lesart“ sollte sagen, dass der Wortlaut des KHVG selbst keine Untergrenze nennt, die Fahrzeugart aber über das KFG begrenzt sein dürfte. Die Aussage
   „Jedes Fahrzeug … mindestens 7 790 000 Euro“ ist davon unberührt richtig.
7. **Kopf lässt Voraussetzungen weg, die der Satz hat:** „`rente_null_ohne_rest`: ist null, wenn nichts mehr verbleibt“ gilt nur bei Kapitalwert > 0 (bei 0 gilt die volle Rente;
   der Docstring des Satzes sagt es, der Kopf nicht). `rente_verhaeltnis` gilt nur für Restsumme < Kapitalwert (Hypothese `h`), der Kopf nennt es nicht. `gedeckt_voll_gdw`
   und die übrigen Deckungssätze gelten für das Modell ohne Gefahrgut (siehe 1).

## Klasse 4: kleinere Unschärfen

* **`pauschal_omnibus_schritt`, Docstring und Kopf (Sprungstellen):** „bei jedem sechsten, elften, … Platz (Platz 20, 25, 30, …)“. Platz 20 ist der **erste** Platz über 19,
  25 der sechste, 30 der elfte. Die Aufzählung „sechsten, elften“ passt zu 25, 30, nicht zu 20. Besser „bei Platz 20, 25, 30, … (jeweils der erste Platz einer neuen angefangenen
  Fünfergruppe über 19)“, wie es `stufen_schritt` richtig sagt („Grenze + 1, + 6, + 11“). Der Satz selbst ist richtig.
* **`gedeckt_ohne_teilgrenzen`, Docstring:** „unter der Pauschalsumme“, Hypothese ist `p + s ≤ pauschal f` (nicht über). Wort „höchstens“. Außerdem ist der Satz fast die Entfaltung
  von `gedeckt` (das Modell kennt keine Teilgrenzen); der Name „ohne_teilgrenzen“ beschreibt die Modellwahl, nicht ein Rechtsergebnis. Im Docstring als „ausgewiesen“ kennzeichnen.
* **Dateikopf, Deckung:** „Ein Personenschaden über dem Personenteil ist gedeckt, solange die Pauschalsumme reicht“ gilt nur mit Sachschaden 0 oder zusammen gerechnet; der Satz sagt es richtig
  (`p + s`), die Kurzform nicht.
* **Dateikopf, Untergrenze:** Der Satz „Das folgt aus dem Wortlaut von Abs 3 Z 1 … und ist Lesart des Wortlauts“ steht hinter dem Mindestbetrag; die Lesart betrifft nur den Omnibus bis acht Plätze
  (siehe Klasse 3, Nr. 6), nicht die Untergrenze 7 790 000 Euro. Satzstellung klären.
* **`stufen_angefangen`, Docstring:** „(unter der Grenze sind beide Seiten null)“: Der Satz behauptet unter der Grenze nur `0 ≤ 5 * stufen` und `5 * stufen < 5`, nicht „beide Seiten null“;
  dass `stufen = 0` gilt, steht in `stufen_null_gdw`. Verweis ergänzen.
* **Modultabelle-Zeile:** nennt `stufen_angefangen`, `pauschal_monoton_plaetze`, `gedeckt_voll_gdw`, `rente_verhaeltnis`; alle vier sind echte Sätze (keine `rfl`-Entfaltung), passt zu AGENTS 3.2.

## Zu den Prüfpunkten der Aufgabe

1. Namen und Allquantoren: `_gdw` nur bei Äquivalenz (`stufen_null_gdw`, `gedeckt_voll_gdw`: korrekt). „nie“ in `gedeckt_le_*`, `gedeckt_monoton`, `pauschal_monoton_plaetze`: mit Allquantor und ohne versteckte
   Hypothese bewiesen. Ausnahmen: Klasse 2 (Rente, Richtung) und Klasse 3 Nr. 2 („größte“).
2. Lesarten: Abs 4 als Untergrenzen: gekennzeichnet (Kopf, `gedeckt_ohne_teilgrenzen`, Frage 2). Omnibus ohne Mindestplatzzahl: gekennzeichnet, Anwendungsfall zu prüfen (Nr. 6). Abrundung § 10: gekennzeichnet, ohne
   Unterschiedsbeispiel (Nr. 5). Zusätzlich nicht neu gekennzeichnet im neuen Kopf: Abs 3 Z 2 als „Grundbetrag der Z 1 plus Stufen“ (Wortlaut „für je weitere angefangene fünf Plätze zusätzlich“ trägt es, Annahme (3) im Basismodul
   nennt nur Abs 4 lit b); eine Zeile dazu im Basismodul genügt.
3. Zahlen und Sprungstellen: stimmen (Plätze ohne Lenkerplatz; Grenzen 19, 8, 10; angefangene Fünfergruppen, `stufen (p) g = (p − g + 4) / 5`, Beispiele 19/20/24/25/30 gerechnet richtig). Einziger Fehler bei der Wortwahl der Sprungstellen (Klasse 4).
4. Fragen: Frage 1 inhaltlich richtig (Nein, im Modell), Beleg unvollständig (Klasse 3 Nr. 3). Frage 2 vertretbar mit „Nein, im Modell“ und Lesart, Annahmen unvollständig (Klasse 3 Nr. 4).
5. `Fahrzeug.gefahrgut`: Kopf ist in der „Einordnung“ ehrlich (liest keine Definition, nicht mit `gedeckt` verbunden, `gedeckt` nur ohne Gefahrgut); die Sichtbarmachung durch `gefahrgut_sach_ueber_sachteil`
   trägt sie nicht (Nr. 1). Die `∀ g`-Quantifizierung der Sätze verdeckt den Scheinparameter, ohne dass ein Satz die Unabhängigkeit von `g` ausdrücklich feststellt.

## Erledigung

| Fund | Erledigt |
|---|---|
| Klasse 2: Rente „sinkt nie“ statt „steigt nie“ mit dem Kapitalwert | Kopf von `VersicherungssummeAllaussagen.lean` berichtigt |
| 3: `gefahrgut_sach_ueber_sachteil` belegt die Beschreibung nicht | Docstring und Kopf nennen ihn Zahlenvergleich ohne Aussage über `gedeckt` |
| 3: Gefahrgut-Hinweis erst in der Einordnung | steht jetzt auch beim Punkt „Untergrenze“ |
| 3: „größte einzelne Stufe“ | gestrichen |
| 3: `frage_summe_bus_plaetze` beweist zu wenig, „Sitzplatz“ | Frage um den Allsatz `pauschal_omnibus_schritt` ergänzt, Wortlaut „Platz (Sitz- oder Stehplatz außer dem Lenkerplatz)“ |
| 3: `frage_personenschaden_ueber_teil` | benutzt jetzt `gedeckt_ohne_teilgrenzen`, Annahmen genannt, „Lesart“ in der Antwort |
| 3: Abrundung ohne Beispiel mit Rest | `gekuerzteRente 3 1 10 = 3` ergänzt |
| 3: Omnibus mit höchstens acht Plätzen | Kopf: Vorkommen nicht geprüft, § 2 KFG nicht gelesen |
| 3: Voraussetzungen im Kopf | Kapitalwert > 0 und Restsumme < Kapitalwert genannt |
| 4: „sechsten, elften Platz“ | auf „Platz 20, 25, 30, …“ berichtigt |
| 4: „unter“ statt „höchstens“, `stufen_angefangen`-Docstring | berichtigt |
| 4: Annahme Grundbetrag in Abs 3 Z 2 fehlt im Basismodul | Basismodul unverändert (nur Sätze); steht dort bereits als Annahme 3 |
