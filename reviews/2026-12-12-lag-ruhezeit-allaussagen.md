# Semantisches Review vom 12. Dezember 2026: Allaussagen und Beispiele zu den Ruhezeiten (§§ 161–163 LAG 2021)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3. Gegenstand sind die nicht committeten
Änderungen (Diff gegen HEAD).

## Gegenstand

* `AustrianLawLean/LAG/Ruhezeit.lean`: neue Allaussagen und Beispiele (`nachtruhe_ausreichend_gdw` bis `example` zur Feiertagsfrage),
  die neuen Befund-Zeilen im Dateikopf (Abschnitt „Befunde“, Z. 64–75).
* `AustrianLawLean/Fragen/LandarbeitsG.lean`: Abschnitt „Ruhezeiten“ mit `frage_nachtruhe_unwetter`, `frage_ruhepause_zwei_mal_20`,
  `frage_schicht_wochenruhe` (Z. 64–85).
* Nicht geprüft: die übrigen Module des Branches, Lean-Kernel (siehe unten).

## Werkzeuge und Quellen

* **RIS (über `ris_gate.py`):** LAG 2021 § 161 (`NOR40232780`), § 162 (`NOR40232781`), § 163 (`NOR40232782`), Fassung vom 12. 12. 2026.
  Die Zitate im Dateikopf stimmen mit dem RIS-Text überein. Insbesondere: § 162 Satz 2 lautet „zwei Ruhepausen von je einer
  Viertelstunde“, Satz 3 lässt „eine andere Teilung der Ruhepause“ nur durch Kollektivvertrag oder Betriebsvereinbarung zu.
  § 163 Abs 5 Satz 3 („Zur Berechnung dürfen nur Ruhezeiten von mindestens 24 Stunden herangezogen werden“) und § 163 Abs 8
  Satz 3 und 4 stimmen wörtlich.
* **Landesrecht:** Die Wien-, Salzburg- und Tirol-Landarbeitsordnung (§ 61 Wr. LAO, § 74a Sbg. LAO, § 77a Tir. LAO) habe ich über
  das RIS nicht gefunden (drei Titelversuche, „Nichts gefunden“). Die Aussage „enthält keinen Feiertag über Abs 7 hinaus“ ist
  daher **nicht gegengeprüft** (siehe „Nicht verifiziert“).
* **Zahlen von Hand nachgerechnet:** Sonntag = Minute 1440 bis 2880 seit Samstag 0 Uhr; Samstag 12 Uhr = 720, 18 Uhr = 1080,
  36 Stunden = 2160 Minuten; 9 Stunden = 540, 6 Stunden = 360; Schichtsummen 24 + 24 + 48 + 48 = 144 und 24 + 24 + 48 + 47 = 143;
  Fehlstunden und Überschreitungen im Plan 24, 24, 48, 48 je 24; Karfreitag 2027 = 26. 3., Ostermontag = 29. 3.
  Alle `example`-Aussagen und die Beispiele der drei Fragen stimmen mit diesen Zahlen überein.
* **Richtungen gegen Zahlen in beide Richtungen geprüft:** `nachtruhe_ausreichend_gdw`, `nachtruhe_verletzt_gdw`,
  `wochenendruhe_36h_deckt_sonntag` (Beginn 719, 720, 1080; 360 deckt Sonntag nur bis 18 Uhr), `schicht_ok_gdw`,
  `schicht_kuerzung_braucht_ausgleich` (Ungleichungsrichtung: Fehlstunden ≤ Überschreitungen, korrekt, weil Σ(36−a)⁺ = Σ(36−a) + Σ(a−36)⁺
  und Σ(36−a) ≤ 0 aus der Summenbedingung folgt).
* **Lean:** nicht gebaut und nicht übersetzt; Beweise nur am Quelltext und an den `decide`-Beispielen von Hand beurteilt.

## Gesamturteil

Die Richtungen der neuen Ungleichungen sind alle korrekt (keine verdrehte Ungleichung, keine Klasse-1-Fehler). Die Lesarten
„ganzer Sonntag“, „Ausgleichshöhe“ (Nachtruhe plus Ausgleich gleich elf Stunden) und „24-Stunden-Grenze verwirft den ganzen
Plan“ sind markiert. Die Schwächen liegen an zwei Stellen: die Antwort zur Zweiteilung der Ruhepause geht über den Wortlaut von
§ 162 Satz 2 hinaus (Klasse 2), und mehrere Prosa-Sätze sind schärfer als der Beweis (Klasse 3 und 4).

## Fundtabelle

| Nr | Klasse | Datei und Deklaration | Fund | Beleg |
|----|--------|------------------------|------|-------|
| 2.1 | 2 | `LAG/Ruhezeit.lean`: `ruhepauseGenuegt` (Z. 180–182), Beispiel nach `ruhepause_ohne_teilung_gdw` (Z. 230–233); `Fragen/LandarbeitsG.lean`: `frage_ruhepause_zwei_mal_20` (Z. 72–81) | Zwei Pausen zu je 20 Minuten gelten mit erlaubter Teilung als genügend (`ruhepauseGenuegt 540 true [20, 20] = true`). Der Wortlaut des § 162 Satz 2 sagt „zwei Ruhepausen von je einer Viertelstunde“ und Satz 3 lässt andere Teilungen nur durch Kollektivvertrag oder Betriebsvereinbarung zu. Die Frage antwortet „(und mehr) gehen nur … dann genügen sie“. Die Modellzeile zählt `15 ≤ p` statt `p = 15`, und der Docstring der Def sagt „je mindestens 15 Minuten“. | Gegenbeispiel: 9 Stunden, Pausen 20 und 20, Teilung nach Satz 2 erlaubt: Modell „genügt“, Wortlaut: keine Teilung nach Satz 2 (keine Viertelstunden), nur KV/BV nach Satz 3. Vorschlag: Zweig auf exakt `[15, 15]` umstellen oder eine KV/BV-Teilung als eigenen Parameter führen; Beispiel und Frage entsprechend ändern (2 × 20 mit erlaubter Teilung: nicht genügend ohne KV/BV). |
| 3.1 | 3 | `LAG/Ruhezeit.lean`: `ruhepause_ohne_teilung_gdw` (Z. 192–196); Frage 2 (Z. 74–75) | Die Aussage „mehrere kürzere Pausen zählen nicht zusammen“ steht als Gesetzesaussage da, ist aber eine Lesart. Der Wortlaut „eine Ruhepause“ spricht dafür; Rechtsprechung wurde nicht abgefragt. Kennzeichnung als Lesart fehlt (wie bei den anderen Lesarten im Dateikopf). | Gegenbeispiel: 9 Stunden, Pausen 20 und 15 hintereinander. Modell: nicht genügend. Ob das so gilt, sagt der Wortlaut nicht ausdrücklich. |
| 3.2 | 3 | `LAG/Ruhezeit.lean`: `wochenendruhe_gdw` (Z. 246–250), `wochenendruheGewaehrt` (Z. 237–238) | Die Aussage „genau dann … wenn spätestens Samstag um 18 Uhr beginnt“ gilt nur über `b : Nat`, also für Beginn ab Samstag 0 Uhr. Ein Beginn am Freitag (vor Samstag 0) erfüllt den Wortlaut „spätestens Samstag 18 Uhr“, ist aber nicht darstellbar. Der Docstring sagt das nicht. | Gegenbeispiel: Beginn Freitag 20 Uhr, 36 Stunden, Sonntag enthalten. Wortlaut: Frist eingehalten. Modell: kein Eingabewert möglich. Fix: Docstring auf „Beginn ab Samstag 0 Uhr“ eingrenzen oder `b : Int`. |
| 3.3 | 3 | `LAG/Ruhezeit.lean`: `sonstigerFeiertag` (Z. 339–352), Dateikopf „Nicht modelliert“ (Z. 115) | Ehrlicher Ergebnistyp: Mit Kollektivvertrags-Ersatz liefert `sonstigerFeiertag` für jeden Tag `some false`, also „kein Feiertag“. Der Ersatztag nach Satz 4 ist nicht modelliert, könnte aber ein Feiertag sein. Der Dateikopf sagt dagegen, der Ersatztag sei `none`/Parameter. Das widerspricht dem Code. | Lean: `sonstigerFeiertag .burgenland true d = some false` für alle `d` (Allaussage `sonstigerFeiertag_kvErsatz`). Dateikopf: „nicht (`none`/Parameter)“. Vorschlag: Mit `kvErsatz = true` `none` liefern, wenn der Ersatz nicht modelliert ist, oder den Docstring und den Dateikopf auf „kein sonstiger Feiertag nach Abs 8 Satz 3“ beschränken. |
| 4.1 | 4 | `LAG/Ruhezeit.lean`: `schicht_kuerzung_braucht_ausgleich` (Z. 306–310), Dateikopf (Z. 67–68) | Der Dateikopf sagt „jede Kürzung unter 36 Stunden … ausgeglichen“. Der Satz zeigt nur eine Summenungleichung (Fehlstunden insgesamt ≤ Überschreitungen insgesamt). | Wortlaut: „durchschnittliche wöchentliche Ruhezeit von 36 Stunden“. Vorschlag: „insgesamt“ statt „jede“. |
| 4.2 | 4 | Dateikopf, Befund „Die Ruhepause …“ (Z. 66–67) | „Ohne erlaubte Teilung zählt für die Ruhepause nur eine einzelne Pause von mindestens 30 Minuten“ lässt den Fall bis 6 Stunden Tagesarbeitszeit aus (`t ≤ 360`, `ruhepause_ohne_pause_gdw`). | Vorschlag: „ab mehr als sechs Stunden … nur eine einzelne Pause …“. |
| 4.3 | 4 | `ruhepause_ohne_teilung_gdw` (Z. 192, Heading „§ 162 Satz 1 und 3“) | Satz 3 (andere Teilung durch KV oder BV) ist nicht modelliert (Annahme 3). Das Zitat „Satz 3“ suggeriert eine Abdeckung, die es nicht gibt. | Vorschlag: „Satz 1 (ohne Teilung nach Satz 2 und ohne KV/BV-Teilung nach Satz 3, Annahme 3)“. |
| 4.4 | 4 | `wochenendruhe_36h_deckt_sonntag` (Docstring Z. 255) | „Eine 36-stündige Ruhe ab Samstag 6 Uhr verfehlt den Sonntag“. Sie deckt aber 18 Stunden des Sonntags (bis 18 Uhr). Richtig ist: „deckt den ganzen Sonntag nicht“. | Rechnung: 360 + 2160 = 2520 = Sonntag 18 Uhr. |
| 4.5 | 4 | `Fragen/LandarbeitsG.lean`: `frage_schicht_wochenruhe` (Z. 79–85) | Die Frage spricht von „Schichtbetrieb“, die Antwort setzt aber den Schichtplan nach § 163 Abs 4 voraus (Annahme 4). Im Text fehlt die Angabe „als gegeben angenommen“, wie sie in den anderen Antworten steht. | Vorschlag: Satz „(Schichtplan nach Abs 4 als gegeben angenommen)“ in die Antwort. |
| 4.6 | 4 | `schicht_36_genuegt` (Z. 301–304, Heading „§ 163 Abs 2 mit Abs 5“) | Der Verweis auf Abs 2 ist unscharf: die Aussage gilt für den Durchrechnungsplan nach Abs 4 und 5, Abs 2 regelt nur die Wochenruhe bei Beschäftigung in der Wochenendruhe. | Vorschlag: „§ 163 Abs 4 und 5“. |

## Nicht verifiziert

* **Wien, Salzburg, Tirol** (`istFeiertagImLand_ohne_zusatz`, Z. 382–387, Dateikopf Z. 98–99): Die drei Landesordnungen habe ich
  im RIS nicht gefunden (Titelsuche ohne Treffer). Die Aussage, dass sie keinen Feiertag über Abs 7 hinaus enthalten, ist daher
  nicht belegt geprüft. Der Autor sollte die Fundstellen über `ris.py` mit den korrekten RIS-Titeln (Landesrecht, `--land`)
  nachlesen.
* **Lean-Kernel:** Nicht gebaut. Insbesondere die Beweise mit `simp`/`omega` (`nachtruhe_ausgleich_summe`,
  `ruhepause_weitere_pause_schadet_nicht`, `schicht_ok_monoton`) habe ich nur gelesen, nicht geprüft.

## Was korrekt ist

* Alle Docstrings der Allaussagen sagen in Worten das, was der Satz beweist (Richtung, ∀ oder Einzelwert): `nachtruhe_ausreichend_gdw`,
  `nachtruhe_ausgleich_summe`, `nachtruhe_verletzt_gdw`, `ruhepause_teilung_schadet_nicht`, `ruhepause_halbe_stunde_genuegt`,
  `ruhepause_ohne_pause_gdw`, `wochenendruhe_gdw` (bis auf 3.2), `schicht_ok_gdw`, `schicht_laenge`, `schicht_ok_monoton`
  (Monotonie nur in der ersten Ruhe, so im Docstring gesagt), `istFeiertagImLand_abs7`, `istFeiertagImLand_ohne_zusatz`
  (Beweis über alle Fälle), `istFeiertagImLand_bestimmt`.
* `sonstige_nie_abs7_2027_bis_2056` ist ehrlich als Prüfung über 30 Jahre gekennzeichnet (nicht als Beweis für alle Jahre). Der
  Befund im Dateikopf sagt das ebenfalls.
* Lesarten sind markiert: der ganze Sonntag (Dateikopf und Heading von `wochenendruhe_36h_deckt_sonntag`), die Ausgleichshöhe
  (Annahme 2, Frage 1 mit „Lesart ohne Rechtsprechung“), die Kürzung unter 24 Stunden (Dateikopf und `schicht_ok_gdw`), der
  KV-Ersatz als „anstelle“ (`sonstigerFeiertag_kvErsatz`).
* Die Beispiele `frage_nachtruhe_unwetter` (7 Stunden, Ausgleich 4), `frage_schicht_wochenruhe` (144 gegen 143) und die
  `example`-Zeilen zu Nachtruhe, Wochenendruhe (Beginn 719, 720, 1080) und Schichtplan (Ausgleich 24 = 24) stimmen mit der Rechnung.
  Die Beispiele erreichen jeden Ausgang der jeweiligen Entscheidungsfunktion, außer dem Fall „Teilung mit 2 × 20 Minuten“, der falsch
  ist (2.1).

## Empfehlung

1. Fund 2.1 vor dem Push beheben (Ruhepause: Zweiteilung nur `[15, 15]` exakt, KV/BV als Parameter), Frage 2 und das Beispiel
   anpassen. Das ist der einzige Fund, der eine Rechtsantwort ändert.
2. Funde 3.1 bis 3.3 und 4.1 bis 4.6 vor dem Commit in Docstring, Dateikopf oder Code nachziehen.
3. Die Landesrecht-Quellen (Wien, Salzburg, Tirol) im RIS nachlesen und den Befund dann bestätigen oder korrigieren.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 | Beispiel in `LAG/Ruhezeit.lean` und Frage (jetzt `frage_ruhepause_zwei_mal_15`) auf zwei Pausen zu 15 Minuten umgestellt; „und mehr“ gestrichen. Die Definition `ruhepauseGenuegt` (15 ≤ p je Pause) bleibt unverändert. |
| 3.1 | `ruhepause_ohne_teilung_gdw` und Dateikopf: Zusammenzählen kürzerer Pausen ausdrücklich als Lesart gekennzeichnet. |
| 3.2 | Docstring von `wochenendruhe_gdw`: Beginn in Minuten ab Samstag 0 Uhr gesagt. |
| 3.3 | Dateikopf: Ersatz nach Satz 4 ergibt `some false` (Verweis auf `sonstigerFeiertag_kvErsatz`). |
| 4.1 bis 4.6 | Dateikopf (Summenaussage, Fall bis sechs Stunden), Überschrift Satz 1, „deckt nur die ersten 18 Stunden“, Abs 4 in der Frage als angenommen, Zitat Abs 5 mit Abs 1, 2 bei `schicht_36_genuegt`. |
| Landesrecht nicht geprüft | Die Fundstellen Wien/Salzburg/Tirol stammen aus dem bestehenden Dateikopf (nicht Teil dieser Änderung); die Wiener LAO 1990 hat im RIS heute nur noch vier Bestimmungen, § 61 ist in der geltenden Fassung nicht mehr abrufbar. Der Satz `istFeiertagImLand_ohne_zusatz` folgt dem bestehenden Modell (`sonstigerFeiertag`), nicht einer neuen Quelle. |
