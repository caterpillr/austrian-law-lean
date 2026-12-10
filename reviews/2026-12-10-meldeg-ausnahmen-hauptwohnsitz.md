# Semantisches Review vom 10. Dezember 2026: MeldeG Ausnahmen (§ 2), Beherbergung (§ 5), Hauptwohnsitz allgemein

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` (Abschnitt 3): Commit `3a9e1cf` („MeldeG: Ausnahmen (§ 2), Beherbergung (§ 5), Hauptwohnsitz allgemein“), also `AustrianLawLean/MeldeG/Meldepflicht.lean` (Ausbau) und `AustrianLawLean/Fragen/Meldepflicht.lean` (neu), vollständig gelesen, beide Achsen. Der Integrationscommit `324882c` (`stand.json`, `site/module.md`, `AustrianLawLean.lean`) ändert die beiden Dateien nicht und ist nur insoweit angesehen, als § 2 und § 5 jetzt in `stand.json` stehen.

Dieses Review ändert keine Datei außer sich selbst; die Funde sind nicht eingearbeitet. Einteilung in Klassen nach dem Skill: 1 verdrehte Ungleichung oder Rundung, 2 direkter sachlicher Widerspruch, 3 überzogene Behauptung oder übersehener Fall, 4 kleinere Unschärfe.

## Gesamturteil: übernehmen mit Korrektur

Die Quellenarbeit stimmt: alle Normzitate aus § 2 Abs 1 bis 3 und § 5 Abs 1 bis 3 wörtlich, NOR-Nummern richtig, alle vier VwGH-Zitate wörtlich in den genannten Rechtssätzen, ECLI richtig. Die Grenzen (drei Tage, zwei Monate, 24 Stunden, acht Gäste, 14 Tage) sind beidseitig abgesichert, die Ungleichungen gehen in die richtige Richtung, die allgemeinen Sätze zum Hauptwohnsitz (`keiner_iff`, `eindeutig_ueberwiegt`, `ohne_mittelpunkt_egal`) und `laenger_bleibt_pflicht` beweisen, was sie sagen. Keine verdrehte Ungleichung.

Zu korrigieren ist vor allem `mitUnterbrechung`: Im Zweig „nicht aufgegeben“ verwirft die Funktion still alle Angaben des zweiten Abschnitts außer dem Ende. Dadurch kann das Nicht-Aufgeben die Meldepflicht beseitigen, also gegen den Befund „Hin und her hilft nie“ wirken (Klasse 2). Dazu kommen ein Befund ohne die Hypothese des Satzes, eine Wertung im Beispiel, die das Ergebnis entscheidet, ohne genannt zu sein, ein unbestimmter Rechtsbegriff als `Bool` und ein stiller Definitionsbereich der Datumsrechnung (Klasse 3).

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 8.

## Werkzeuge und Quellen

* **Normtexte** (über `fleet/bin/ris_gate.py`): `tools/ris.py "Meldegesetz 1991" § 2` (`NOR40231598`, Fassung vom 10. 12. 2026) und `§ 5` (`NOR40247580`). Die Zitate im Kopf stimmen Wort für Wort; die Auslassung „[…]“ in § 5 Abs 3 betrifft nur den Inhalt der Sammelliste. § 2 Abs 4 (Betreuungseinrichtung) ist richtig als nicht modelliert geführt. § 5 Abs 1 Satz 2 („Die Anmeldung ist erfolgt, sobald dem Beherbergungsbetrieb … bekannt gegeben wurden …“) ist für Klasse 4, Punkt 3 wichtig.
* **`tools/zitate.py AustrianLawLean/MeldeG/Meldepflicht.lean`:** alle Normzitate gefunden; die 11 Meldungen sind Rechtssatz-Zitate (Fehlalarme, siehe unten von Hand geprüft) und eigene Wendungen in Anführungszeichen (Zeile 163, 165: „überwiegendes Naheverhältnis“ ist gebeugt, das Gesetz sagt „das überwiegende Naheverhältnis“).
* **Judikatur:** `ris.py judikatur "MeldeG §2 Abs3" --gericht Vwgh --text` (5 Treffer) und `"MeldeG §2 Abs2"` (7 Treffer). Geprüft:
  * VwGH 98/02/0449, `ECLI:AT:VWGH:2000:1998020449.X01`: beide Zitate („Der Umstand, dass er JEWEILS VOR ERREICHEN …“, „Es ist für die Beurteilung der Frage …“) wörtlich in X01, Normen § 2 Abs 3 Z 1, § 3 Abs 1, § 22 Abs 1 Z 1 stimmen. Der Rechtssatz geht über den Wortlaut hinaus; die Bezeichnung „Rechtsprechungssatz“ ist berechtigt.
  * VwGH 2002/05/0929, `.X02`: Zitat wörtlich. (X01 und X03 desselben Erkenntnisses: Ob in einer Krankenanstalt oder einem Pflegeheim der Mittelpunkt der Lebensbeziehungen liegt, ist nach dem Einzelfall zu beurteilen.)
  * VwGH 2001/10/0209, `.X02`: Zitat wörtlich.
  * VwGH Ro 2016/01/0011, `.J08`: „eine Ausnahme von der allgemeinen Meldepflicht (§ 2 Abs. 2 Z 4 MeldeG)“ wörtlich; als Quelle, nicht als Rechtsprechungssatz geführt: richtig.
* **Lean:** `lake build AustrianLawLean.MeldeG.Meldepflicht AustrianLawLean.Fragen.Meldepflicht --wfail` grün. Gegenbeispiele mit `#eval` in einer Testdatei unter `paket/tmp-review/` (danach gelöscht), Ergebnisse unten bei den Funden.
* **Nicht geprüft:** der volle Lauf `ris.py stand`, `check_links.sh`, der ganze Gate; die Rechtsprechung zu § 5 (laut Kopf ein Treffer zum MeldeG 1972, nicht nachgefragt).

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine Funde. Richtungstests: `hoechstensDreiTage` (`ende ≤ beginn + 3`): 5. bis 8. März ausgenommen, bis 9. März Pflicht; `hoechstensZweiMonate`: 1. 3. bis 1. 5. ausgenommen, bis 2. 5. Pflicht; `langzeitgast` ist genau das Gegenstück (`<`); `gastAnmeldung`: 1 440 Minuten rechtzeitig, 1 441 verspätet; `reisegruppeAusgenommen`: 8 ja, 7 nein, 14 Tage ja, 15 nein. `eindeutig_ueberwiegt` beweist „jeder andere Kandidat echt kleiner“ (`<`), wie der Befund sagt. Die Wochentage der Fragen (5. 3. 2027 Freitag, 8. 3. Montag, 9. 3. Dienstag) und „22 Uhr bis 23 Uhr am nächsten Tag = 25 Stunden“ stimmen.

## Klasse 2: direkte sachliche Widersprüche

1. **`mitUnterbrechung` übernimmt im Zweig `.nein` nur das Ende des zweiten Abschnitts; „nicht aufgegeben“ kann dadurch die Meldepflicht beseitigen** (`MeldeG/Meldepflicht.lean:771-777`, Befund Zeile 147-150, Docstring `unterbrechung_hilft_nicht` Zeile 779-783).
   * **Behauptung:** Befund „Hin und her hilft nicht“; Docstring: „Wird die Unterkunft in der Unterbrechung nicht aufgegeben, hilft das Hin und Her nie“. Der Docstring von `mitUnterbrechung` sagt nur „gleiche Unterkunft und Person“.
   * **Lean:** `gesamt := meldepflicht { vor with ende := nach.ende }`. Wertung `unentgeltlich`, `gruppe`, `anderswoGemeldet` und `art` von `nach` werden im Zweig `.nein` verworfen, im Zweig `.ja` aber geprüft (`zusammen`).
   * **Gegenbeispiel** (geprüft mit `#eval`): `vor := gastfreund ⟨2027,3,1⟩ ⟨2027,4,15⟩ .ja` (gratis), `nach := gastfreund ⟨2027,4,18⟩ ⟨2027,5,1⟩ .nein` (ab 18. April gegen Entgelt). `meldepflicht nach = .pflicht`, aber `mitUnterbrechung vor nach .nein = .ausgenommen .unentgeltlichZweiMonate`, dagegen `… .ja = .pflicht` und `… .offen = .offen`. Wer die Unterkunft *nicht* aufgibt, ist hier frei, wer sie aufgibt, muss sich melden; genau umgekehrt zum Befund. Nach § 2 Abs 3 Z 1 trägt die Ausnahme nur unentgeltliche Unterkunft; ab dem entgeltlichen Abschnitt greift sie nicht.
   * **Vorschlag:** Im Zweig `.nein` das Ergebnis des Gesamtaufenthalts mit dem des zweiten Abschnitts verknüpfen (`zusammen gesamt (meldepflicht nach)`), oder `nach` auf gleiche `art`, `gruppe`, `anderswoGemeldet` und `unentgeltlich` einschränken (Hypothese oder `offen`, wenn sie abweichen); dazu ein Satz „ist ein Abschnitt allein zu melden, dann auch bei `.nein`“, der die Lücke von `unterbrechung_hilft_nicht` schließt (dieser deckt nur den *ersten* Abschnitt ab).

## Klasse 3: überzogene Behauptungen, übersehene Fälle

1. **Befund „Zwei Monate gelten nur mit anderer Meldung“ ohne die Hypothese „keine besondere Personengruppe“** (`MeldeG/Meldepflicht.lean:144-146`).
   * **Behauptung:** „Wer nicht schon anderswo gemeldet ist, … für ihn gilt in einer Wohnung allein die Grenze von drei Tagen.“
   * **Lean:** `ohne_andere_meldung_drei_tage` (Zeile 680-682) setzt `a.gruppe = .allgemein` und `a.art = .raum` voraus.
   * **Gegenbeispiel** (im Modul selbst bewiesen, Beispiel Zeile 742): Fremder mit Amtssitzausweis, Wohnung, 1. 3. bis 1. 9. 2027, nicht anderswo gemeldet: `.ausgenommen .amtssitzausweis`, obwohl länger als drei Tage. Ebenso Staatsgast und Angehaltene (§ 2 Abs 2 Z 2 und 4 gelten ohne andere Meldung).
   * **Vorschlag:** „für ihn gilt in einer Wohnung, außer in den Fällen des § 2 Abs 2 Z 2 bis 4, allein die Grenze von drei Tagen“.

2. **Stiller Definitionsbereich: `meldepflicht` rechnet vor 2000 und bei vertauschten Daten falsch** (`MeldeG/Meldepflicht.lean:590-616, 626-642`; `Grundlagen/Datum.lean:181-182, 205-206`).
   * **Behauptung:** `Aufnahme` und `meldepflicht` nennen keine Einschränkung der Daten; die Sätze heißen „für jede Unterkunftnahme“.
   * **Lean:** `toTag` zählt ab dem 1. 1. 2000 (`tageVorJahr` mit `j - 2000`, Nat-Subtraktion), vor 2000 fallen alle Jahre zusammen; `Aufnahme` verlangt weder gültige Daten noch `beginn ≤ ende`.
   * **Gegenbeispiele** (`#eval`): Wohnung, `beginn := ⟨1995,1,1⟩`, `ende := ⟨1999,1,1⟩`, ohne andere Meldung: `.ausgenommen .kurzaufenthalt` (vier Jahre als „nicht länger als drei Tage“). `beginn := ⟨2027,3,1⟩`, `ende := ⟨2026,1,1⟩`: ebenfalls `.ausgenommen .kurzaufenthalt`. Das MeldeG 1991 gilt seit 1992; ein Aufenthalt der 1990er-Jahre bekommt einen falschen Ausnahmegrund. Die allgemeinen Sätze bleiben richtig (sie sind in `toTag` formuliert), `wohnung_ohne_nachfrist` nennt die Grenze 2000 schon.
   * **Vorschlag:** Den Bereich im Docstring von `Aufnahme` und in den Annahmen nennen (gültige Daten ab 2000, `beginn ≤ ende`), oder `meldepflicht` für Daten außerhalb `.offen` (bzw. einen eigenen Ausgang) liefern lassen.

3. **`drei_tage_grenze`: Das Zelt-Ergebnis „bis 9. März zu melden“ hängt an einer nicht genannten Wertung** (`MeldeG/Meldepflicht.lean:710-718`, dazu `gastfreund` Zeile 706-709).
   * **Behauptung:** „Besuch ohne andere Meldung … Ebenso für ein Zelt: bis 8. März keine Wohnung, bis 9. März zu melden.“
   * **Lean:** Die beiden Zelt-Fälle verwenden `gastfreund … .nein with art := .fahrzeugOderZelt`, also `anderswoGemeldet := true` (nicht „ohne andere Meldung“ wie der Satzanfang mit „Ebenso“ nahelegt) und `unentgeltlich := .nein` (entgeltlich). Diese Wertung entscheidet das Ergebnis.
   * **Gegenbeispiel** (`#eval`): dasselbe Zelt mit `.ja`: `.ausgenommen .unentgeltlichZweiMonate`; mit `.offen`: `.offen`. Nach AGENTS 3.2 („Wer eine Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest“) muss im Docstring stehen: anderswo gemeldet, Zeltplatz gegen Entgelt. Dazu: Der Docstring von `gastfreund` sagt „wohnt unentgeltlich“, obwohl die Wertung ein Parameter ist und an mehreren Stellen `.nein` ist (Zeile 713-717, 727; `frage_kurzbesuch`).
   * **Vorschlag:** Zelt-Fälle mit `anderswoGemeldet := false` (dann gilt wirklich „ebenso“) oder die Annahmen im Docstring nennen; `gastfreund` als „mit Wertung `u` für die Unentgeltlichkeit“ beschreiben.

4. **„familiärer Verbund“ als `Bool`, nicht als `Wertung`** (`MeldeG/Meldepflicht.lean:896-899`, „Nicht modelliert“ Zeile 185).
   * **Behauptung:** „was ein ‚familiärer Verbund‘ ist (Parameter)“.
   * **Lean:** `familieAusgenommen (familiaererVerbund mitreisendeAngegeben : Bool) : Bool`. Der unbestimmte Rechtsbegriff hat keinen Offen-Fall; ist die Frage offen, muss der Aufrufer `false` wählen, und das Ergebnis `false` („nicht ausgenommen“, also Meldepflicht nach Abs 1) sieht wie eine Entscheidung aus. Das widerspricht der Regel in AGENTS 3.2 und im Kopf von `Grundlagen/Wertung.lean` („Eine Wertung ist ein Parameter vom Typ `Wertung`“). Dazu ist der Docstring ungenau: „Wer ‚in einem familiären Verbund‘ reist“; § 5 Abs 3 Satz 1 sagt „Menschen, die in einem familiären Verbund **leben**“.
   * **Vorschlag:** `familiaererVerbund : Grundlagen.Wertung.Wertung`, Ergebnis mit Offen-Ausgang (oder `Wertung`); Docstring „leben“.

5. **`reiseleiter_meldet_sich`: „muss sich immer selbst anmelden“ übersieht die anderen Ausnahmen** (`MeldeG/Meldepflicht.lean:918-920`).
   * **Behauptung:** „Befund (für jede Reisegruppe): Der Reiseleiter muss sich immer selbst anmelden.“
   * **Lean:** beweist nur `reisegruppeAusgenommen g true = false`, also: Die Ausnahme für Reisegruppen (§ 5 Abs 3 Satz 2) gilt für ihn nie.
   * **Gegenbeispiel:** Ein Reiseleiter, der mit seiner Familie reist und den ein Familienmitglied mit Namen und Geburtsdatum angibt, ist nach § 5 Abs 3 Satz 1 nicht meldepflichtig (`familieAusgenommen true true = true`); ebenso eine Begleitperson eines ausländischen Staatsoberhaupts (§ 2 Abs 2 Z 2, `meldepflicht` gibt dann `.ausgenommen .staatsgast`). Der Befund im Kopf (Zeile 158-159, „der Reiseleiter nie“) ist im Zusammenhang richtig, der Docstring nicht.
   * **Vorschlag:** „Die Ausnahme für Reisegruppen gilt für den Reiseleiter nie.“

## Klasse 4: kleinere Unschärfen

1. **`Meldepflicht.offen`: Docstring nennt nur die Wertung „unentgeltlich“** (`MeldeG/Meldepflicht.lean:584-585`): `mitUnterbrechung` liefert `.offen` auch wegen der offenen Wertung `aufgegeben` (bewiesen in `pendeln_vor_zwei_monaten`, Zeile 797, wo `unentgeltlich = .ja` ist). Vorschlag: „hängt an einer offenen Wertung (unentgeltlich nach Abs 3 Z 1 oder Aufgabe der Unterkunft)“.
2. **VwGH 2002/05/0929 als „Schranke“ der Pfleglings-Ausnahme, keine Spannung** (`MeldeG/Meldepflicht.lean:105-109, 545-547`): Der Rechtssatz `.X02` sagt, § 2 Abs 3 Z 2 stehe einem Auftrag zur Ummeldung nach § 17 Abs 4 nicht entgegen, weil die Bestimmung auf vorübergehende Aufenthalte „zugeschnitten“ sei. Dass die Ausnahme von der Meldepflicht bei langem Aufenthalt nicht gilt, sagt er nicht; „Schranke“ ist mehr als der Wortlaut (AGENTS 3.2, Wortlauttreue: als Lesart oder Analogie kennzeichnen). Das Modell gibt für einen Pflegling mit sieben Jahren Aufenthalt `.ausgenommen .pflegling` (`#eval`, 2020 bis 2027). Wortlaut ohne zeitliche Grenze gegen ein Höchstgericht, das die Bestimmung auf vorübergehende Aufenthalte bezieht: Kandidat für einen Eintrag `## Spannungen` (Art: Einschränkung) nach AGENTS 4.8.
3. **„Meldezettel“ im Hotel** (`Fragen/Meldepflicht.lean:4, 13, 55, 78`): Nach § 5 Abs 1 Satz 2 ist die Anmeldung des Gastes erfolgt, „sobald dem Beherbergungsbetrieb“ die Daten bekannt gegeben und unterschrieben sind (Gästeverzeichnis, § 10); der Meldezettel gehört zur Anmeldung nach § 3 bei der Meldebehörde. `frage_hotel_24_stunden` und `frage_reisegruppe` sollten nicht vom „Meldezettel“ sprechen (Notiz in AGENTS zu AP 10: Fragen verwenden die Fachbegriffe des Gesetzes). In `frage_langzeit_hotel` (Zeile 65, Meldebehörde nach §§ 3 f) ist „Meldezettel“ richtig.
4. **`frage_reisegruppe`: „Bei sieben Gästen gilt die Ausnahme nicht“** (`Fragen/Meldepflicht.lean:81-82`): Bei sieben Gästen und der Reiseleiterin hängt das an der offenen Frage, ob sie mitzählt (dann wären es acht); die Antwort nennt die Annahme zwar dahinter, sagt aber zuerst ein glattes Nein. Vorschlag: „Bei sieben Gästen ohne die Reiseleiterin gilt die Ausnahme nach dieser Zählung nicht; ob sie mitzählt, sagt das Gesetz nicht.“
5. **Kopf-Befund „Anmeldung als Gast nach § 5 MeldeG binnen 24 Stunden“** (`MeldeG/Meldepflicht.lean:129-130`): § 5 Abs 1 verlangt „unverzüglich, jedenfalls aber innerhalb von 24 Stunden“; `gastAnmeldung` modelliert beides. Der Befund sollte „unverzüglich“ nicht weglassen (sonst klingen 24 Stunden wie eine freie Frist; vgl. `rechtzeitig_nur_unverzueglich`).
6. **`wohnung_ohne_nachfrist` sagt arithmetisch nur „zwei Monate sind mehr als null Tage“** (`MeldeG/Meldepflicht.lean:871-883`, Befund Zeile 154-157): Der Satz beweist `anmeldung d.toTag (toTag (plusMonate d 2) + 3) = .verspaetet`; dass die Wohnung „nach dem Wortlaut“ keine Nachfrist hat, ist die Lesart des Modells (kein § 5 Abs 2 für Wohnungen), nicht Inhalt des Satzes, und der Satz berührt `meldepflicht` und `langzeitgast` nicht. „Für jedes gültige Datum ab 2000“ lässt mehr erwarten. Vorschlag: im Docstring ausweisen, was der Satz rechnet, und die Aussage über die Wohnung als Lesart kennzeichnen.
7. **`ohne_mittelpunkt_egal` zeigt nur das Anhängen am Ende** (`MeldeG/Meldepflicht.lean:520-528`, Befund Zeile 138-139 „ändern das Ergebnis nie“): bewiesen ist `hauptwohnsitz (ws ++ extra) = hauptwohnsitz ws`; Einfügen vorne oder in der Mitte ist nicht abgedeckt (im Ergebnis gleich, `#eval` mit vorangestelltem Wohnsitz ohne Mittelpunkt: `.eindeutig 1`). Vorschlag: `ws₁ ++ extra ++ ws₂` oder den Befund auf „hinzugefügte“ Wohnsitze beschränken.
8. **Umschreibung von VwGH 98/02/0449 lässt „für sich allein“ weg** (`MeldeG/Meldepflicht.lean:96`): „Wer die Unterkunft immer wieder kurz verlässt, gibt sie damit nicht auf.“ Der Rechtssatz: Das Verlassen vor Erreichen der Zweimonatsfrist „kann für sich allein … nicht als Aufgabe der Unterkunft gewertet werden“; die Aufgabe bleibt bei weiteren Umständen möglich (was das Modell mit der Wertung `aufgegeben` richtig abbildet). „kurz“ steht nicht im Rechtssatz (dort: Räume „für eine Dauer von höchstens zwanzig Tagen benutzt“). Vorschlag: „gibt sie damit allein nicht auf“.

## Hinweise, keine Funde

* **Begriff der Unterkunftnahme:** Die Abfrage `"MeldeG §2 Abs2"`, die der Kopf als gelesen nennt, liefert auch VwGH 94/08/0188 (`ECLI:AT:VWGH:1995:1994080188.X01`, Stammrechtssatz): „In der bloßen regelmäßigen Nächtigung kann keine der Befriedigung des Wohnbedürfnisses dienende Unterkunftnahme iSd Meldevorschriften erblickt werden“, und VwGH 96/08/0020 `.X03` (Wohnung, in der genächtigt wird). `meldepflicht` setzt eine Unterkunftnahme voraus; das könnte unter „Nicht modelliert“ stehen, mit diesen Rechtssätzen als Quelle (sie ergingen zu § 27 AlVG, tragen aber MeldeG § 2 Abs 2 Z 1 als Norm).
* **`Wohnsitz.mittelpunkt : Bool`** ist eine Wertung als `Bool` (§ 1 Abs 7 „erweisliche oder aus den Umständen hervorgehende Absicht“). Das Feld ist älter als dieser Commit, aber die neuen allgemeinen Sätze bauen darauf; ein Kandidat für die Liste in PLAN.md (Umstellung auf `Wertung`).
* **`fahrzeug_wie_istWohnung`:** Die Hypothese `hz : beginn ≤ ende` ist entbehrlich (bei `ende < beginn` sind beide Seiten wahr); schadet nicht.
* **Hilfssätze ohne Docstring:** `foldl_max_ge`, `foldl_max_ge_mem`, `foldl_max_erreicht` stehen ohne Docstring und mit allgemeinen Namen im Namensraum des Moduls.

## Erledigung

| Fund | Erledigung |
|---|---|
| K2-1 `mitUnterbrechung` verliert die Angaben des zweiten Abschnitts | Behoben an der Wurzel: Neue Hilfsfunktion `gleicheAngaben`; nur Abschnitte mit gleichen Angaben werden zu einem Aufenthalt verbunden, sonst „zu melden, wenn ein Abschnitt für sich zu melden ist, sonst `offen`“. `unterbrechung_hilft_nicht` beweist jetzt für alle Aufenthalte mit gültigen Tagen ab 2000: `mitUnterbrechung … .ja = .pflicht → mitUnterbrechung … .nein = .pflicht` (nie milder als getrennte Zählung). Dafür neu `pflicht_mono`, `frueher_bleibt_pflicht` und der Hilfssatz `toTag_plusMonate_mono` (Monotonie von `plusMonate` mit Klemmregel). Das Gegenbeispiel des Reviews steht als `example` (Ergebnis jetzt `.pflicht`, mit offener Wertung `.offen`). |
| K3-1 Befund „allein die Grenze von drei Tagen“ ohne Gruppenannahme | Kopf-Befund nennt jetzt die Gruppen des § 2 Abs 2 Z 2 bis 4; Docstring von `ohne_andere_meldung_drei_tage` nennt `allgemein`. |
| K3-2 Datumsbereich und Reihenfolge nicht geprüft | Annahme (7) im Kopf: gültige Daten ab 1. 1. 2000, Beginn nicht nach dem Ende; außerhalb ist das Ergebnis ohne Bedeutung. Keine Codeänderung (die Hauptsätze, die es brauchen, tragen die Annahmen als Hypothesen). |
| K3-3 `drei_tage_grenze`, Zelt: verdeckte Annahmen | Docstring nennt `anderswoGemeldet` und die Wertung `.nein` und was mit `.ja` gälte; `gastfreund` beschreibt `u` als Wertung. |
| K3-4 „familiärer Verbund“ als `Bool`, „reist“ | `familieAusgenommen` nimmt `familiaererVerbund` als `Wertung` und liefert eine `Wertung` (Kleene-„und“); alle drei Ausgänge in `reisegruppe_grenzen`; Docstring „leben“ wie § 5 Abs 3. |
| K3-5 `reiseleiter_meldet_sich` übertreibt | Docstring und Kopf: „Die Ausnahme für Reisegruppen gilt für den Reiseleiter nie“, andere Ausnahmen bleiben möglich. |
| K4-1 `Meldepflicht.offen` | Docstring nennt beide Wertungen. |
| K4-2 „Schranke“ zu VwGH 2002/05/0929 | Umformuliert („gibt den Satz wieder; das Modell prüft die Dauer bei Z 2 nicht“). Kein Eintrag unter `## Spannungen`: Der Rechtssatz betrifft das Reklamationsverfahren (§ 17 Abs 4) und entscheidet nicht über die Meldepflicht nach § 2 Abs 3 Z 2; ein Widerspruch zwischen Wortlaut und Entscheidung zur Meldepflicht ist damit nicht belegt. |
| K4-3 „Meldezettel“ im Hotel | `frage_hotel_24_stunden` und `frage_reisegruppe` sprechen von der Anmeldung im Hotel; Titel „Besuch, Hotel und Anmeldung“; in `frage_langzeit_hotel` (Meldebehörde, §§ 3 f) bleibt „Meldezettel“. |
| K4-4 `frage_reisegruppe`, sieben Gäste | Antwort: „im Modell nicht, wenn die Reiseleiterin nicht mitgezählt wird; ob sie zu den acht Gästen zählt, sagt das Gesetz nicht (offen)“. |
| K4-5 „unverzüglich“ fehlt im Kopf | Befundtitel ergänzt. |
| K4-6 `wohnung_ohne_nachfrist` | Docstring und Kopf weisen aus, was gerechnet ist, und kennzeichnen die Aussage über die Wohnung als Lesart. |
| K4-7 `ohne_mittelpunkt_egal` nur Anhängen | Docstring und Kopf sagen „angefügt“; dass die Reihenfolge allgemein gleichgültig ist, steht als nicht bewiesen. |
| K4-8 „für sich allein“ | In Kopf und Docstring von `mitUnterbrechung` ergänzt. |
| Hinweis Unterkunftnahme | Unter „Nicht modelliert“ mit VwGH 94/08/0188 (Wortlaut) aufgenommen. |
| Hinweis `Wohnsitz.mittelpunkt : Bool` | Nicht geändert (älteres Feld, verwendet in `PassG.Ausstellung` und `Faelle/OrfBeitragWG.lean`); offener Punkt im PR-Text. |
| Hinweis Hypothese `hz` entbehrlich | Belassen (schadet nicht). |
| Hinweis Hilfssätze ohne Docstring | Docstrings ergänzt. |
