# Review: Europawahl (EuWO) – Lean-Statements

Geprüft: Theoreme und Beispiele in `EuWO/Wahlrecht.lean`, `EuWO/Wahlvorschlag.lean`, `EuWO/Mandatsverteilung.lean`,
`Faelle/Europawahl.lean`, `Fragen/Europawahl.lean`, die drei öffentlich gemachten Lemmas in
`NRWO/Mandatsverteilung.lean` und die EuWO-Zeile in `site/befunde.md`. Maßstab: `AGENTS.md` Abschnitt 3
(Kernlogik-Regeln, Ehrliche Ergebnistypen, Rechtsprechung vs. Gesetzessatz) und `PAKET.md` („Häufige Fehler“).

Hinweis: Geprüft wurde der Stand vor den Korrekturen aus dem parallelen Review
(`reviews/2026-12-12-euwo-europawahl-pr.md`); einige Punkte überschneiden sich damit.

Zahlen der Klassen: 1 = falsche Aussage über das Recht oder falsche Behauptung: 0 Funde. 2 = Prosa und Statement passen
nicht zusammen und führen in die Irre: 18 Funde. 3 = fehlendes Beispiel oder fehlende Kennzeichnung: 12 Funde.
4 = Formulierung: 4 Funde.

Stichproben, die ohne Befund waren: Wochentage der Termine (20. 3., 27. 4., 10. 6., 27. 6., 4. 7., 5. 7. 2029 und
26. 6. 2024, 30. 6. 2004) stimmen. Die Fristen (44., 41., 34., 31. Tag, 82 Tage zwischen Stichtag und Wahltag) und die
Fallzahlen (Schwelle 5 % von 110 800 = 5 540; Mandatsverteilung 6, 5, 5, 2, 2, 0, 0) stimmen mit den Beweisen überein.
Die Beweise selbst wurden nicht neu gebaut; die Stichproben beziehen sich auf die Aussagen.

## AustrianLawLean/EuWO/Wahlrecht.lean

**W-1 (Klasse 2), `weitergefuehrt_wahlberechtigt`.** Die Docstring-Zeile „Jeder der vier Wege reicht allein“ verspricht
vier Wege. Der Satz prüft nur den Weg nach § 2 Abs 3 EuWEG und den Fall ohne jeden Weg. *Fix:* die beiden übrigen Wege
(`auslandsoesterreicherNachPar4`, `unionsbuergerNachPar5`) als weitere Konjunkte aufnehmen, oder den Docstring auf zwei
Fälle beschränken.

**W-2 (Klasse 2), `waehlbar_dann_wahlberechtigt`.** Der Satz folgt aus der Definition von `waehlbar` (`simp` und
`h.1.1`). Der Docstring kennzeichnet ihn nicht als ausgewiesen. Außerdem fehlt ein Beispiel (etwa `waehlbarkeit_grenze`
mit `inlaenderin ⟨2011, 6, 10⟩`). *Fix:* Docstring „Ausgewiesen (entfaltet `waehlbar`)“, Beispiel ergänzen (siehe W-5).

**W-3 (Klasse 2), `par4_gleich_par2`.** Der Befund „Zwei Formulierungen derselben Altersgrenze“ stellt die Gleichheit als
Befund über § 4 und § 2 EuWEG dar. Der Beweis ist aber eine Rechnung mit der Lesart `vollendetAmAnfang` (Geburtstag
am 1. Jänner). Der Docstring nennt die Lesart nicht; nur die Kopfbeschreibung tut es. *Fix:* im Docstring „Ausgewiesen
(unter der Lesart `Datum.vollendetAmAnfang`)“ schreiben und im Befund unter „**Lesart**“ führen.

**W-4 (Klasse 3), `vierzehn_nie_bindend`.** Der allgemeine Satz hat keine Instanz im Modul. Die Hypothese
`wahltag.jahr ≤ stichtag.jahr + 1` ist mit `stichtag2029` und `wahltag2029` erfüllt, das wird aber nirgends gezeigt.
*Fix:* `example : vierzehnVorJahr ⟨2013, 6, 10⟩ 2029 = true := vierzehn_nie_bindend …` oder ein Beispiel mit
`wahlberechtigt`.

**W-5 (Klasse 3), `waehlbar_dann_wahlberechtigt`.** Keine Instanz im Modul (siehe W-2). *Fix:* ein `example` mit
`waehlbarkeit_grenze`-Daten.

**W-6 (Klasse 4), `unionsbuerger_europawahl_nicht_nationalrat`.** Der NRWO-Teil verwendet das Literal
`NRWO.Wahlrecht.Person`-Werte `⟨false, 39, false⟩`. Das Alter ist nicht aus `unionsbuergerin.geburt` berechnet; der
Docstring „obwohl sie 39 Jahre alt ist“ ist deshalb nur durch die Zahl belegt. *Fix:* Kommentar „Alter am Wahltag aus
`unionsbuergerin.geburt`, hier 39“ oder die Zahl aus dem Geburtsdatum ableiten.

**W-7 (Klasse 4), `weitergefuehrt_wahlberechtigt`.** Der Docstring nennt den zweiten Fall „eine Inländerin ohne jeden
Weg“. Das Statement setzt aber `oesterreicherImInland := false`, es ist also keine Inländerin. *Fix:* „dieselbe Person
ohne jeden Weg“.

## AustrianLawLean/EuWO/Wahlvorschlag.lean

**V-1 (Klasse 2), `anfechtung_wi2_2024`.** Der Satz folgt unmittelbar aus dem Konjunkt `verlautbarung ≤ einlangen` in
`anfechtungRechtzeitig` (`simp`, `omega`). Er trägt aber das Etikett „Rechtsprechungssatz“. Der Befund behauptet
außerdem, die Anfechtung „richte sich gegen eine künftige Wahl“; das beweist der Satz nicht. *Fix:* als ausgewiesen
kennzeichnen (Entfaltung der Definition mit Fundstelle WI2/2024 als Herkunft der Regel). Die Begründung „gegen eine
künftige Wahl“ streichen oder als Lesart kennzeichnen.

**V-2 (Klasse 2), `anfechtung_wi4_2024`.** Das dritte Konjunkt `legitimation true … = .voll` folgt direkt aus der
Definition (`if veroeffentlicht then .voll`). Es steht unter dem Rechtsprechungssatz WI4/2024. *Fix:* Konjunkt als
„Ausgewiesen (Definition)“ markieren oder herausnehmen.

**V-3 (Klasse 2), `wege_nicht_addiert`.** Der Satz entfaltet nur das `||` in `ausreichend` für die Kombination
„zwei Abgeordnete + e Erklärungen“. Der Befund „Die drei Wege des § 30 Abs 2 werden nicht zusammengezählt“ gilt für
alle Kombinationen, das Statement zeigt nur eine. *Fix:* Docstring „Ausgewiesen“, Befund auf die geprüfte Kombination
begrenzen oder weitere Kombinationen beweisen.

**V-4 (Klasse 2), `sammelzeit_mindestens_28`.** Der Docstring sagt „die Grenze ist scharf: Mit dem spätesten Stichtag
sind es genau 28“. Der Satz selbst ist nur eine Ungleichung. Die Schärfe zeigt nur `sammelzeit_scharf` für einen einzigen
Wahltag (Tag 100). *Fix:* „Scharf an einem Beispiel (`sammelzeit_scharf`)“.

**V-5 (Klasse 2), `termine_geordnet`.** Der Docstring kennzeichnet den Satz als „Ausgewiesen (Zahlen des Gesetzes)“,
der Befundabschnitt führt ihn aber als Befund „Die Termine sind geordnet“. Es ist ein Vergleich von Konstanten.
*Fix:* im Befundabschnitt als ausgewiesen führen oder entfernen.

**V-6 (Klasse 2), `vergleich_bpraeswg`.** Das erste Konjunkt setzt `behoben := true` ein. Es beweist also nur, dass
eine behobene Unterstützungslücke entspricht, nicht dass die Behebung gelingt. Der Docstring „entscheidet die Behebung
binnen drei Tagen“ und der Befund „Keine Nachfrist“ (Vergleichsteil) stützen sich darauf. *Fix:* das Konjunkt mit
`behoben := false` formulieren (Verbesserungsauftrag, dann `false`) oder den Docstring auf den Vergleich der beiden
Schwellen (5 999 bzw. 2 599) begrenzen.

**V-7 (Klasse 2), Befund zu `anfechtung_wi4_2024` und `anfechtung_wi4_96`.** Der Befund sagt „für jeden
Wahlvorschlag mit weniger als 2 600 Unterstützungserklärungen“. Der Satz `anfechtung_wi4_2024` fixiert aber alle
anderen Felder auf `musterVorschlag` (rechtzeitig, Kostenbeitrag, Parteiliste). *Fix:* im Befund „für jeden
Wahlvorschlag, der sonst wie `musterVorschlag` ist“ schreiben. Für `anfechtung_wi4_96` (allgemeines `v`) ist der Befund
korrekt.

**V-8 (Klasse 3), `anfechtung_wi8_04`.** Der Docstring behauptet, die vier Wochen des § 68 Abs 1 VfGG gälten nach dem
VfGH für die Europawahl nicht. Der Satz prüft nur die Tagesrechnung (30. 6. bis 7. 7. 2004). Die Fundstelle im Volltext
ist im Code nicht zitiert. *Fix:* Fundstelle (Punkt des Erkenntnisses) angeben oder die Aussage als Lesart führen.

**V-9 (Klasse 3), `stichtag_grenzen`, `anfechtung_wi4_96`, `hoechstens_42`, `bis17Uhr_jede_uhrzeit`.** Allgemeine
Sätze ohne Anwendung im Modul. *Fix:* je ein Beispiel, zum Beispiel `stichtag_grenzen` mit `w = 100`
(`stichtagZulaessig 28 28 100`), `anfechtung_wi4_96` mit `{ musterVorschlag with kostenbeitragErlegt := false }`
(`legitimation false … = .keine`), `hoechstens_42` mit der Liste aus `streichung_reihenfolge`.

**V-11 (Klasse 3), `anfechtung_2024_grenzen`.** Der Docstring nennt als Verlautbarungsdatum die „Kundmachung des
Ergebnisses der Europawahl 2024 nach VfGH WI4/2024“. Der Wochentag stimmt (26. 6. 2024 ist Mittwoch). Die Quelle für
das Datum steht aber nicht im Code. *Fix:* Fundstelle angeben oder als fiktives Anwendungsdatum kennzeichnen.

## AustrianLawLean/EuWO/Mandatsverteilung.lean

**M-1 (Klasse 2), Befund „Mehr als ein Einundzwanzigstel sichert ein Mandat, vier Prozent nicht“.** Das Beispiel
`vier_prozent_ohne_mandat` hat 100 von 2 101 Stimmen, also 4,76 %, nicht 4 %. Die Überschrift und der Satznamen
suggerieren, dass 4 % kein Mandat sichern. *Fix:* Befund umformulieren („Eine Partei mit 4,76 % über der Sperrklausel
kann leer ausgehen“); der Name `vier_prozent_ohne_mandat` kann bleiben oder in `ueber_sperrklausel_ohne_mandat`
geändert werden.

**M-2 (Klasse 2), „die Grenze ist scharf“ und „sichert erst mehr als ein Einundzwanzigstel“.** `mandat_sicher_europawahl`
zeigt nur die hinreichende Richtung. „Erst“ und „scharf“ behaupten Notwendigkeit und Allgemeingültigkeit, die im Modell
nur am Beispiel gezeigt sind (zwei Parteien, 20 Mandate). *Fix:* „reicht“ statt „erst“ und „scharf am Beispiel“. Die
gleiche Formulierung steht in `Fragen/Europawahl.lean` und in `site/befunde.md` (siehe Q-1, B-1).

**M-3 (Klasse 2), `wahlzahl_gleich_dhondt`.** Der Docstring spricht von `verteilung` mit „k“ Mandaten. Der Satz setzt
`verteilung n (k' + 1)` und die Wahlzahl `wahlzahlDhondt n k'`. *Fix:* Docstring an `k = k' + 1` angleichen.

**M-4 (Klasse 2), `zuweisung_wie_im_text`.** Name und Docstring („Die ersten m der Reihenfolge sind genau die
Bewerber …“) klingen wie eine allgemeine Gleichwertigkeit. Der Satz enthält nur drei Zahlenbeispiele für eine Liste mit
m = 3. *Fix:* umbenennen (etwa `zuweisung_beispiel`) oder den allgemeinen Satz beweisen.

**M-5 (Klasse 3), `wahlzahl_gleich_dhondt`.** Die Hypothesen `hwZ` und `hKeinGleichstand` sind nirgends für konkrete
Daten gezeigt. Das Beispiel `beispiel_sieben_wahlzahl` rechnet ohne den Satz. Ob die Hypothesen für die sieben Parteien
mit k' = 19 erfüllt sind, habe ich nicht geprüft (ein Testlauf mit `#eval`/`decide` lief über zehn Minuten ohne Ergebnis
und wurde beendet). *Fix:* `example` mit `wahlzahl_gleich_dhondt` für `siebenParteien` oder einen kleineren Fall, dessen
Hypothesen per `decide` gezeigt werden.

**M-6 (Klasse 3), `mandat_sicher_europawahl`.** Keine Instanz im Modul. Die Anwendung steht nur in der Prosa der
Fragen und im Befund. *Fix:* `example : 0 < verteilung 2 20 (zweiParteien 101) 1 := mandat_sicher_europawahl …`.

**M-7 (Klasse 3), `unter_sperrklausel_kein_mandat`.** Keine Instanz. `vier_prozent_ohne_mandat'` zeigt
`verteilung … 1 = 0`, aber nicht über diesen Satz. *Fix:* `example : verteilung 2 20 (zweiParteien 100) 1 = 0`
über `unter_sperrklausel_kein_mandat` mit `j := 0`.

**M-8 (Klasse 3), `verteilung_monoton`, `vorzug_schadet_nie`, `meiste_vorzugsstimmen_erstes_mandat`.** Allgemeine Sätze,
die im Modul nicht angewendet werden; die Beispiele sind per `decide` gezeigt, nicht über die Sätze. *Fix:* je ein
Beispiel, das den Satz benutzt (zum Beispiel `verteilung_monoton` mit `zweiParteien 100` und `d := 1`).

**M-9 (Klasse 3), Befund zu den Vorzugsstimmen.** „der Fall der Anfechtung VfGH WI-8/04, dort nicht in der Sache
entschieden“ ist im Code nicht belegt. Die Datei `Wahlvorschlag.lean` zitiert WI-8/04 nur für die Frist. *Fix:*
Fundstelle nennen oder den Bezug als Vermutung kennzeichnen.

## AustrianLawLean/NRWO/Mandatsverteilung.lean (drei Lemmas öffentlich)

**N-1 (Klasse 4), `dhondt_gewinner_schlaegt_nichtgewonnen`.** Der Docstring nennt den Satz „Charakterisierung von
D'Hondt“. Bewiesen ist nur eine Richtung (der Gewinner schlägt den Nichtgewinner). *Fix:* „Eigenschaft von D'Hondt
(eine Richtung)“ oder „Hilfssatz“. Die Lemmas `summe_inc` und `schubfach_summe` sind Hilfssätze; das Wort „Hilfssatz“
in den Docstrings macht klar, dass sie nicht als Befunde gelten.

## AustrianLawLean/Faelle/Europawahl.lean

**F-1 (Klasse 2), `person_a_waehlt`.** Der Docstring sagt „Person A wählt und ist wählbar“. Die Aussage `waehlbar` prüft
nur § 29 EuWO. Die Erklärung nach § 31 Abs 3 EuWO, die der Sachverhalt selbst nennt, ist nicht modelliert. *Fix:* „wählbar
nach § 29 EuWO (die Erklärung nach § 31 Abs 3 ist nicht modelliert)“.

**F-2 (Klasse 2), `anfechtungen`.** Der Docstring nennt die sechste Liste („veröffentlicht, voll legitimiert“) und die
Verspätung. Der Satz prüft aber `musterVorschlag` und die Datumsrechnung; Daten der sechsten Liste stehen nicht im
Code. *Fix:* eigenen Vorschlag für die sechste Liste anlegen oder den Docstring auf „stellvertretend mit
`musterVorschlag`“ begrenzen.

**F-3 (Klasse 3), `mandate_2029`.** Der Satz nennt `dhondtListe` (Teilzahlliste) und ist nur die Weitergabe von
`beispiel_sieben.1`. Der ehrliche Ergebnistyp `mandate` (`Option`) wird nicht geprüft. *Fix:* `mandate 7 20 siebenParteien
= some …` mit der Liste, oder `mandate` im Statement benutzen; die Weitergabe-Kopie streichen.

## AustrianLawLean/Fragen/Europawahl.lean

**Q-1 (Klasse 2), `frage_vier_prozent`.** Die Antwort sagt „sichert erst mehr als ein Einundzwanzigstel … ein Mandat“.
„Erst“ behauptet eine Notwendigkeit, die nicht bewiesen ist (siehe M-2). Der Satz selbst enthält keine Aussage über
Mandate, nur Zahlen. *Fix:* „reicht“ statt „erst“; Konjunkt `mandat_sicher_europawahl` mit dem Beispiel 101 Stimmen (also
`0 < verteilung 2 20 (zweiParteien 101) 1`) ergänzen.

**Q-2 (Klasse 3), `frage_anfechtung`.** Die Antwort zitiert „Die vier Wochen des § 68 VfGG gelten für die Europawahl
nicht (VfGH WI-8/04)“. Das Statement prüft nur die Tagesrechnung (siehe V-8). *Fix:* Fundstelle angeben oder die
Aussage streichen.

**Q-3 (Klasse 4), `frage_unionsbuergerin`.** Der Satz doppelt `person_a_waehlt`. Die Antwort sagt „wählbar (§ 29
EuWO)“, nennt die Erklärung aber sofort danach. *Fix:* zusammenlegen; im Statement den Zusatz „nach § 29“ im Namen tragen.

## site/befunde.md (EuWO-Zeile)

**B-1 (Klasse 2), „Vier Prozent sichern kein Mandat“.** Die Überschrift verallgemeinert ein Beispiel mit 4,76 %. „Sichern“
ist außerdem zweideutig (nicht garantiert oder kein Mandat). Im Text steht „sicher ist ein Mandat … erst, wenn …“ (siehe
M-2). *Fix:* „Bei 4,76 % über der Sperrklausel kann ein Mandat ausbleiben“; „erst, wenn“ durch „sicher ist ein Mandat,
wenn“ ersetzen.

## Abschluss

Keine Funde der Klasse 1. Vor dem Push sind die Klasse-2-Funde W-1, V-6, M-1, M-2, Q-1 und B-1 am wichtigsten, weil sie
Aussagen mit Bezug zum Recht stärker machen, als der Satz zeigt. Die Klasse-3-Funde betreffen überwiegend fehlende
Instanzen für allgemeine Sätze.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| W-1, W-7 | `weitergefuehrt_wahlberechtigt` prüft jetzt alle vier Wege je für sich und „dieselbe Person ohne jeden Weg“ (wie Fund 3.1 des anderen Reviews). |
| W-2, W-5 | `waehlbar_dann_wahlberechtigt` als „Ausgewiesen“ gekennzeichnet; `example` mit der Unionsbürgerin. |
| W-3 | Docstring von `par4_gleich_par2` nennt die Lesart `Datum.vollendetAmAnfang`; `example` für den 1. und 2. Jänner 2015. Kein „Ausgewiesen“: Die Gleichheit zweier verschieden formulierter Grenzen für alle Daten ist eine Aussage über das Gesetz unter der Lesart, kein Entfalten einer Definition. |
| W-4 | `example`: Anwendung von `vierzehn_nie_bindend` auf den Geburtstag 10. Juni 2013 und den Stichtag 2029; ebenso ein `example` für `ohne_weg_kein_wahlrecht`. |
| W-6 | Nicht geändert: `NRWO.Wahlrecht.wahlberechtigt` nimmt das Alter als Zahl; 39 Jahre am Wahltag 2029 folgen aus dem Geburtsdatum 2. April 1990 und stehen so im Docstring. |
| V-1 | Docstring von `anfechtung_wi2_2024` sagt jetzt, dass die Definition die Entscheidung umsetzt (ausgewiesen); `example` mit der Lage der Entscheidung (Einlangen 11. Juni, Verlautbarung 26. Juni 2024; Volltext gelesen). |
| V-2 | Nicht geändert: Das dritte Konjunkt stellt den Gegenfall dar (veröffentlicht: volle Befugnis) und ist bewusst neben die beiden anderen gestellt; `example` mit sechs Erklärungen (Lage der Entscheidung) ergänzt. |
| V-3 | `wege_nicht_addiert` gilt jetzt für jede Zahl von Abgeordneten unter drei und jede Zahl von Erklärungen unter 2 600 (ohne Mitglied des Europäischen Parlaments); `example`. |
| V-4 | Docstring verweist für die Schärfe auf `sammelzeit_scharf`; `example` mit den Beispielterminen 2029. |
| V-5 | Im Befund als „ausgewiesen: Zahlen des Gesetzes“ gekennzeichnet. |
| V-6 | `vergleich_bpraeswg` zeigt jetzt beide Ausgänge (behoben: entspricht; nicht behoben: entspricht nicht). |
| V-7 | Befund sagt „für einen sonst mängelfreien Wahlvorschlag“. |
| V-8, Q-2 | Nicht geändert: Die Aussage zu § 68 Abs 1 VfGG steht wörtlich im Kopf (WI-8/04: die vier Wochen seien „ohne Relevanz“, die Frist sei „allein auf Grund dieser - speziellen - Regelung (lex specialis) des §80 erster Satz EuWO zu beurteilen“), am Volltext nachgeprüft. |
| V-9 | `example` für `stichtag_grenzen` (Wahltag 10. Juni 2029), `bis17Uhr_jede_uhrzeit`, `anfechtung_wi4_96` (3 000 Erklärungen ohne Kostenbeitrag) und `hoechstens_42`. |
| V-11 | Docstring zitiert die Stelle des Volltexts von WI4/2024 („mit Kundmachung der Bundeswahlbehörde vom 26. Juni 2024 … verlautbart“). |
| M-1, M-2, Q-1, B-1 | Befund im Kopf, `frage_vier_prozent` und site/befunde.md: Überschriften „über vier Prozent zu liegen“ bzw. „Über vier Prozent ist noch kein Mandat sicher“; hinreichende Bedingung bewiesen, „weniger reicht nicht in jedem Fall“, Schärfe nur im Beispiel. |
| M-3 | Docstring von `wahlzahl_gleich_dhondt` nennt `k' + 1` Mandate. |
| M-4 | Nicht umbenannt: Der Docstring sagt bereits „(Beispiele)“; die Gleichwertigkeit ist nur an Beispielen geprüft, das steht auch im Docstring von `platzAls`. |
| M-5 | Nicht als Satz gezeigt: Die Hypothesen für konkrete Daten per `decide` zu prüfen ist teuer (der Versuch des Reviewers lief zu lange); `beispiel_sieben_wahlzahl` rechnet die Wahlzahl des Gesetzes für dieselben Daten unabhängig nach (Docstring verweist darauf). |
| M-6, M-7, M-8 | `example`s für `mandat_sicher_europawahl` (101 von 2 102 Stimmen), `unter_sperrklausel_kein_mandat` (370 von 9 406), `verteilung_monoton`, `vorzug_schadet_nie` und `meiste_vorzugsstimmen_erstes_mandat`. |
| M-9 | Nicht geändert: Der Kopf von `EuWO/Mandatsverteilung.lean` beschreibt den Sachverhalt von WI-8/04 (Mandat nach § 77 Abs 7 an einen Bewerber mit Vorzugsstimmen, Anfechtung durch den Listenersten) und zitiert die Stelle „ohne dass der Verfassungsgerichtshof … eingehen konnte“, am Volltext geprüft. |
| N-1 | Nicht geändert: Der Docstring stammt aus dem bestehenden Modul; der Beitrag ändert dort nur die Sichtbarkeit. |
| F-1 | Docstring von `person_a_waehlt`: § 29 geprüft, förmliche Erklärung nach § 31 Abs 3 nicht. |
| F-2 | Docstring von `anfechtungen` erklärt, dass `legitimation true` für jeden Vorschlag gilt. |
| F-3 | `mandate_2029` zeigt zusätzlich, dass das ehrliche Ergebnis `mandate` nicht `none` ist. |
| Q-3 | Nicht geändert: Die Frage richtet sich an Leser der Fragen-Seite, der Fall an Leser der Fälle; die Doppelung ist gewollt. |

