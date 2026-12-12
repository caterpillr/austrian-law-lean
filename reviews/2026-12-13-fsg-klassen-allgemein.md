# Semantisches Review vom 13. Dezember 2026: FSG, allgemeine Sätze über den Klassenumfang (Branch-Stand)

Reviewer: ein zweites KI-Modell, unabhängig vom Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`
und `AGENTS.md` Abschnitt 3 (Wortlauttreue, Lesarten, Befunde mit Annahme, Nicht-Leerheit).

## Gegenstand

`AustrianLawLean/FSG/Klassen.lean`, nur die neuen Teile: der Befunde-Eintrag „Allgemeine Sätze für alle Fahrzeuge und Besitzstände“
im Kopf und der Abschnitt „Allgemeine Sätze über den Klassenumfang (Tiefe)“ am Ende (`kraftwagen_hat_klasse`,
`kraftwagen_klassen_getrennt`, `kraftraeder_geschachtelt`, `berechtigt_mono`, `deckt_mono`, `abs1a_allgemein`, `abs1a_mono`,
`a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein` und die sechs zugehörigen `example`).

## Werkzeuge und Quellen

* Diff und die Definitionen `inA1`, `a1Motorrad`, `inA2`, `inB`, `inC1`, `inC`, `inD1`, `inD`, `inKlasse`, `umfasst`, `berechtigt`, `deckt`,
  `klasseBMitAbs1a`, `a1MitB`, `ohneLenkberechtigungErlaubt` gelesen. Jeden Satz von Hand durchgerechnet (Richtung, Quantoren, Annahmen) und
  jedes Beispiel gegen die Definitionen ausgewertet.
* RIS über `ris_gate.py`: Das Fenster war offen. Die Abfrage `"FSG 1997" § 2` ergab „Nichts gefunden“; mit dem Titel `"Führerscheingesetz"`
  kamen § 2 (`NOR40277331`) und § 1 (`NOR40277397`) in der Fassung vom 13. 12. 2026. Wortlaut von § 2 Abs 1 Z 2 bis 5, 7, 9, 11, 13, Abs 1a, Abs 3
  und § 1 Abs 5 gelesen (§ 1 Abs 5 über das Zitat im Kopf, im RIS-Auszug stand der Abs 5 nicht mehr im gekürzten Ausgabetext; § 1 Abs 1a Z 1
  verweist auf ihn). Die Zitate im Kopf stimmen mit dem Wortlaut überein.
* **Nicht geprüft:** das Übersetzen. Auf dieser Maschine gibt es kein `lake` und kein `lean` (`~/scratch/lean/env.sh` fehlt). Dass die Beweise
  und die `decide`-Beispiele laufen, habe ich daher nicht selbst bestätigt; ich habe sie nur gelesen und die Aussagen von Hand nachgerechnet.
  Das Gate des Autors gilt, bis es ein Lauf anders zeigt.

## Gesamturteil: Sätze stimmen, die Prosa darum ist an drei Stellen weiter als die Sätze

Alle neun Sätze sind in der Richtung, mit den Quantoren und den Annahmen richtig; ich habe keinen verdrehten Vergleich und keine falsche
Rundung gefunden. Was nicht stimmt, ist die Ausdehnung der Prosa (Befund, Docstrings, Beispiele) über das, was die Sätze beweisen.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundung

Keine Funde. Von Hand nachgerechnet:

* `kraftwagen_hat_klasse`: ≤ 8 Plätze und ≤ 3500 kg ist B; > 3500 kg ist C (oder D1/D, wenn C ausgenommen ist); > 8 Plätze ist D. Keine Lücke.
* `kraftwagen_klassen_getrennt`: B hat ≤ 3500 kg (C1 und C verlangen > 3500) und ≤ 8 Plätze (D verlangt > 8); C1 ⊆ C (gleiche Untergrenze, gleiche
  Ausnahmen); D hat > 8 Plätze (B verlangt ≤ 8, C1 und C schließen D aus).
* `kraftraeder_geschachtelt`: 11 kW ≤ 35 kW und 100 W/kg ≤ 200 W/kg; die Beschränkung auf `abgeleitetVonDoppelterLeistung = false` ist nötig und
  richtig (Gegenbeispiel im folgenden `example`).
* `abs1a_allgemein`, `abs1a_mono`, `a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein`: Richtungen (`m' ≤ m`, `n ≤ n'`, `v' ≤ v`, `a ≤ a'`)
  stimmen mit den Behauptungen „weniger Masse“, „mehr Monate“, „antiton in der Geschwindigkeit“, „monoton im Alter“ überein.
* `berechtigt_mono`/`deckt_mono`: `∀ b, b ∈ besitz → b ∈ besitz'` ist die richtige Hypothese; die Monotonie von `umfasst` in `besitztD` (Z 6)
  wird gesondert bewiesen, der Satz über D im Docstring stimmt.

## Klasse 2: Sachliche Widersprüche

Keine Funde.

## Klasse 3: Überzogene Behauptungen, versteckte Hypothesen

### 3.1 „B schließt C1, C und D aus“ im Befund, aber `inB` kennt Abs 1a nicht

Fundstelle: Kopf, Befunde-Eintrag „Allgemeine Sätze …“ (erster Satz nach der Aufzählung) und Docstring von `kraftwagen_klassen_getrennt`.

Der Satz gilt für `inB`, das nur § 2 Abs 1 Z 5 lit a abbildet (≤ 3500 kg). Nach dem Wortlaut „Abweichend von Abs. 1 Z 5 lit. a umfasst die Klasse B
auch Kraftwagen, deren höchstzulässige Gesamtmasse mehr als 3 500 kg, aber nicht mehr als 4 250 kg beträgt“ gehört ein solcher Kraftwagen (wenn die
fünf Voraussetzungen und die zwei Jahre vorliegen) zur Klasse B. Z 7 („mehr als 3500 kg aber nicht mehr als 7500 kg … nicht unter die Klasse D1 oder
D“) nimmt B nicht aus; er wäre also nach dem Wortlaut in B und in C1 (und C). „B schließt C1 und C aus“ gilt daher nicht für die Klasse B, wie
das Gesetz sie in Abs 1a erweitert; es gilt für das Modell ohne Abs 1a. Der Befund nennt diese Annahme nicht, obwohl er zwei Zeilen später selbst
Abs 1a als Gegenstand hat. Ebenso ist `klasseBMitAbs1a` nicht an `inB`, `inKlasse` oder `deckt` angeschlossen; `abs1a_allgemein` ist ein Satz über
eine freistehende Funktion der Masse und der Tatsachen, nicht über die Deckung. Wer „Abs 1a reicht nie über 4250 kg“ im Befund liest, könnte
annehmen, `deckt [.B]` rechne das Ergebnis ein; das tut es nicht (4000-kg-Fahrzeug: `inB = false`, `deckt [.B] = false`).

Vorschlag: im Befund und im Docstring „(Klasse B nach Abs 1 Z 5 lit a, ohne die Erweiterung des Abs 1a; die Funktion `klasseBMitAbs1a` ist nicht in
`inB`/`deckt` eingebaut)“ ergänzen, und unter „Nicht modelliert“ oder in den Befunden die Überschneidung B und C1 nach Abs 1a als Lesart nennen.

### 3.2 Beispiel: „in B und in keiner anderen Klasse“

Fundstelle: Docstring des ersten `example` nach `kraftwagen_klassen_getrennt`.

Das Beispiel rechnet mit `Fahrzeug.leer .kraftwagen` und setzt `fuerPersonenbefoerderung` nicht, es steht also auf `false`. Darum gilt
`klassenFuer w = [.B]`. Der Satz „Ein Kraftwagen mit 3500 kg und vier Plätzen ist in B und in keiner anderen Klasse“ ist so allgemein falsch, und das
Modul sagt es selbst im Kopf (`d1_ohne_untergrenze`): Ein zur Personenbeförderung gebauter Kraftwagen mit vier Plätzen unter 8 m ist nach `inD1` auch
D1 (`klassenFuer = [.B, .D1]`). Gerade der Pkw als Alltagsfall wird so verdeckt, und `deckt_mono` nennt das Fahrzeug im `example` „Pkw“, obwohl es die
Personenbeförderung nicht trägt.

Vorschlag: im Docstring „ohne Auslegung zur Personenbeförderung (`fuerPersonenbefoerderung := false`)“ ergänzen und ein zweites Beispiel mit
`fuerPersonenbefoerderung := true` und `klassenFuer = [.B, .D1]` zeigen (der Satz `kraftwagen_klassen_getrennt` schließt D1 bewusst nicht aus).

### 3.3 `abs1a_allgemein`: „Die Klasse B deckt …“ und „bis 3500 kg hängt sie von keiner Voraussetzung ab“

Fundstelle: Docstring von `abs1a_allgemein`.

`klasseBMitAbs1a` prüft nur Masse, Besitzmonate und die fünf Tatsachen, nicht die höchstens acht Plätze und nicht, dass es ein Kraftwagen ist. Der Satz
„bis 3500 kg hängt sie von keiner Voraussetzung ab“ gilt für die Voraussetzungen des Abs 1a, nicht für die Klasse B insgesamt (Z 5 lit a verlangt auch
höchstens acht Plätze). Die Funktion trägt das im Docstring der Definition ((Kraftwagen)), der neue Docstring nicht. Außerdem steht der Zusatz „ununterbrochen“
(Abs 1a Satz 2) nur in der Eingabe: `monate` ist die Zahl der Monate ununterbrochenen Besitzes, was der Docstring von `abs1a_allgemein` mit „als Tatsachen“
nur andeutet. Und „Diese Berechtigung gilt nur für den Verkehr in Österreich“ (Abs 1a Satz 3) ist weder im Satz noch unter „Nicht modelliert“ gesagt.

Vorschlag: „(nur Masse und die Voraussetzungen des Abs 1a; Plätze, Kraftwagen und die Beschränkung auf Österreich sind nicht geprüft)“ ergänzen.

## Klasse 4: Form und Hinweise

### 4.1 `kraftwagen_hat_klasse`: die 7500 kg sind für den Satz bedeutungslos

Der Docstring sagt, die Zahlen ließen „keine Lücke zwischen 3500 kg, 7500 kg und acht Plätzen“. Über 7500 kg deckt C (Z 9 lit a, ohne Obergrenze)
alles ab; C1 (Z 7) wird für den Satz nie gebraucht. Der Satz bliebe ohne `inC1` wahr. Die Aussage „keine Lücke“ ist richtig, der Verweis auf 7500 kg
suggeriert eine Prüfung, die der Satz nicht macht. Der Satz ist ferner im Kern „nach Z 9 lit a und Z 13 lit a ist jeder Kraftwagen erfasst“, was
auch die Gesetzgebung so gewollt haben dürfte; der Docstring könnte das so sagen. Zugleich ist die Vollständigkeit vom Fehlen einer Untergrenze bei D1 (siehe
`d1_ohne_untergrenze`) unabhängig: Selbst ohne D1 bleibt die Aussage wahr.

### 4.2 Beispiele wenden nicht alle Sätze an

* `kraftraeder_geschachtelt` hat nur das Gegenbeispiel (abgeleitet, A1 aber nicht A2). Ein Beispiel für die beiden positiven Richtungen („A1-Motorrad ist
  auch A2, auch A“, „A1-Dreirad ist A“) fehlt; das Dreirad ist durch `a1_dreirad_grenze` zwar im Modul, aber nicht für den neuen Satz.
* `a1_mit_b_allgemein` zeigt nur die Probezeit; die fehlende Ausbildung und der fehlende Code 111 (zwei der vier Klauseln des Satzes) sind in keinem neuen
  Beispiel angewendet (sie stehen in `a1_mit_b_grenzen`).
* `ohne_lenkberechtigung_allgemein`: Das Beispiel prüft 8 km/h/17 Jahre und 5 km/h/15 Jahre; die Aussage „antiton in der Geschwindigkeit“ (z. B. 10 km/h erlaubt, dann
  auch 5 km/h erlaubt, aber 11 km/h nicht) kommt nicht vor.
* `berechtigt_mono` hat kein eigenes Beispiel, nur `deckt_mono`; der Schritt über Z 6 (CE umfasst DE, nur mit D) ist in keinem Beispiel für die Monotonie
  angewendet, obwohl der Docstring ihn eigens nennt.

Das ist nach SKILL.md Abschnitt 3 eine kleinere Unschärfe (beidseitige Absicherung), kein Fehler.

### 4.3 Befund-Zeile: „Mehr Besitz deckt nie weniger“ mit Verweis auf § 1 Abs 3 Satz 1

Die Monotonie ist keine Aussage des Gesetzes, sondern folgt aus der Modellierung (`any` über den Besitz). Der Kopf nennt den Abschnitt eine „Lesart
des Wortlauts“ und die Sätze „Folgerungen aus den Definitionen des Modells“, das genügt. Gemeint ist: Das Gesetz schließt Entziehung oder Verfall einer
Klasse nicht ein; der Satz sagt nichts darüber, was bei Entziehung gilt (andere Module: `FSG.Entziehung`). Ein Halbsatz „(nicht: Verlust einer Klasse)“ würde
vor Missverständnis schützen.

### 4.4 Name im Befund und Docstring-Link

Im Kopf steht `deckt_mono`, `abs1a_allgemein`, `abs1a_mono`, `kraftraeder_geschachtelt`, `kraftwagen_hat_klasse`, `kraftwagen_klassen_getrennt`: alle Namen sind
Deklarationen im Modul. `a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein` und `berechtigt_mono` stehen nicht im Befund (nur im Abschnitt); das ist
ein Auswahl-, kein Fehlerthema.

## Was richtig ist (Stichproben)

* Zitate im Kopf (Z 2, 3, 4, 5, 7, 9, 11, 13, Abs 1a, § 1 Abs 5) wörtlich wie im RIS.
* Alle als „Lesart“ gemeinten Aussagen sind gekennzeichnet (Abschnittskopf, `kraftwagen_*`, `kraftraeder_geschachtelt`, Grenze-Beispiel, `abs1a_allgemein`).
* Der Satz zur A1/A2-Schachtelung und sein Gegenbeispiel (abgeleitetes 11-kW-Motorrad: A1, nicht A2, aber vom Besitz A2 über Klasse A1 gedeckt) sind
  richtig gerechnet: `inA1 = true` (kein Ausschluss in Z 2), `inA2 = false` (Z 3 letzter Halbsatz), `deckt [.A2] = true` (Z 2 Abs 3 Z 1 `umfasst .A2 .A1`).
* `deckt_mono`-Beispiel: B deckt Pkw, B allein deckt den 7500-kg-Lkw nicht (nur C1/C), mit C ja; richtig.
* Keine stillen Tatsachen-Defaults eingeführt (`Abs1a` hat Pflichtfelder); keine `Wertung` auf `Bool` projiziert; keine Rechtsprechung behauptet.

## Offene Rechtsfragen

Keine neue. Die Frage, ob B nach Abs 1a mit C1 überschneidet (3.1), ist eine Wortlautfrage; falls sie ein Issue wird, wäre es ein Hinweis auf ein Gesetz
ohne klare Rangfolge, kein belegter Fehler im Gesetzestext.

## Zahl der Funde

Klasse 1: 0. Klasse 2: 0. Klasse 3: 3 (3.1, 3.2, 3.3). Klasse 4: 4 (4.1 bis 4.4).

## Erledigung

| Fund | Erledigung |
|---|---|
| 3.1 | Befund und Docstring von `kraftwagen_klassen_getrennt` nennen die Annahme: `inB` ohne die Erweiterung des Abs 1a. |
| 3.2 | Beispiel nennt `Fahrzeug.leer` (keine Eignung zur Personenbeförderung) als Voraussetzung. |
| 3.3 | Docstring von `abs1a_allgemein` beschränkt auf die Voraussetzungen des Abs 1a; „ununterbrochen“ und Österreich-Beschränkung als nicht modelliert genannt. |
| 4.1 | 7500 kg aus dem Docstring von `kraftwagen_hat_klasse` gestrichen. |
| 4.3, 4.4 | „Eigenschaft des Modells“ ergänzt; die Sätze `a1_mit_b_allgemein`, `ohne_lenkberechtigung_allgemein`, `berechtigt_mono` stehen im Befund. |
| 4.2 | Weitere Beispiele nicht ergänzt (jeder Satz hat bereits ein Beispiel; die Klauseln Ausbildung und Code 111 sind durch `a1_mit_b_grenzen` gedeckt). |
