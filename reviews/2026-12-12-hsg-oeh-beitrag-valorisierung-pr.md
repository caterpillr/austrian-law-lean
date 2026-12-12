# Semantisches Review vom 12. Dezember 2026: ÖH-Beitrag, § 38 HSG 2014 (Gegenprüfung zum Eigenreview)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitte 3 und 4. Gegenstand sind
`AustrianLawLean/HSG/Beitrag.lean` und `AustrianLawLean/Fragen/OehBeitrag.lean` (neu) in der Fassung des Branches.
Der Eigenreview `reviews/2026-12-12-hsg-oeh-beitrag-valorisierung.md` wurde nicht als Grundlage übernommen; jeder Punkt
ist am Code und am Quelltext neu geprüft. Nicht Teil dieses Reviews sind die übrigen Dateien des Branches (`site/befunde.md`,
`site/module.md`, `stand.json`, NEHG-Module), außer soweit `UG/Studienbeitrag.lean` die Definitionen nutzt (siehe 2.1).

## Gesamturteil

Die Rechnung ist korrekt. Alle Ungleichungen gehen in die Richtung, die Docstring und Kopf sagen. Die Rundungssätze stimmen,
die Grenze bei 24,00 Euro stimmt, und die Hypothesen der allgemeinen Sätze sind erfüllbar. Ich habe die Indexreihen, die
Kettenrechnung (26,00 und 28,00 Euro), die Ausgangswert-Beträge 2016/17 bis 2026/27 und die Beispiele von Hand nachgerechnet.
Der Build der beiden Module ist grün. Die Zitate von § 38 Abs 2 Satz 1 und 2, Abs 3, Abs 4 Satz 1 und Abs 5 stimmen mit dem
RIS-Text wörtlich überein, ebenso das Zitat aus dem Beschluss des BVwG W227 2320770-1.

Die Lean-Sätze beweisen, was sie sagen. Die Schwächen liegen woanders: Die Definition `pflicht` behandelt eine
Ermäßigung wie eine Befreiung, und das wirkt bis in die Zulassung (Klasse 2). Ein Satz zur Unabhängigkeit vom Studienbeitrag
ist durch die Definition vorgegeben und nicht bewiesen (Klasse 3). Die veröffentlichten Beträge passen nur unter einer
Zusatzannahme, und die Quelle, die das BVwG zitiert, spricht gegen diese Annahme; das fehlt in den Befunden (Klasse 3).

| Klasse | Zahl |
|---|---|
| 1 (verdrehte Ungleichung, falsche Rundungsrichtung) | 0 |
| 2 (direkter sachlicher Widerspruch) | 1 |
| 3 (überzogene Behauptung, nicht mitbewiesene Teile) | 2 |
| 4 (kleinere Unschärfe) | 5 |

## Was geprüft wurde

* **RIS, Gesetz (`.ris-cache/NOR40256629.txt`, geltende Fassung; `.ris-cache/NOR40163340.txt`, Fassung 2014/2015):**
  * Kopf, § 38 Abs 2 Satz 2 („18,00 Euro“) und Abs 3 (vollständig, 650 Zeichen): wörtlich gleich in beiden Fassungen, im Kopf richtig zitiert.
  * Abs 2 Satz 1 geltend („Die ordentlichen Mitglieder … sind verpflichtet, einen Studierendenbeitrag … zu entrichten.“), 2015 („Die Österreichische … ist verpflichtet, von jedem ihrer ordentlichen Mitglieder einen Studierendenbeitrag einzuheben.“): im Kopf korrekt beschrieben.
  * Abs 4 Satz 1 und Abs 5 wörtlich wie im Kopf.
  * Abs 6 (Sonderbeitrag, Zweidrittelmehrheit der Bundesvertretung) gelesen; er nennt die 70 Cent nicht.
* **RIS, Rechtsprechung:** BVwG W227 2320770-1 (20. 8. 2026, `judikatur --suchworte Studierendenbeitrag --gericht Bvwg --text`) gelesen. Das Zitat im Kopf ist wörtlich richtig, auch „… dieser Beitragspflicht zuständig.“. Die Spruchformel nennt „einen Studienbeitrag in der Höhe von 388,06 Euro gemeinsam mit dem Studierendenbeitrag gemäß § 38 Abs. 2 HSG 2014“, die Entscheidungsgründe „… den davon rechtlich zu unterscheidenden Studierendenbeitrag nach dem HSG 2014“ für die 24,70 Euro. Die Einordnung als Quelle, nicht als Rechtssatz, ist richtig.
* **Rechnung von Hand (exakte Brüche):** Ausgangswert 2016/17 bis 2026/27 wie in `ausgangswert_reihe`; Kette 2024/25 = 26,00 Euro, 2026/27 = 28,00 Euro (wie `kette_weicht_ab`); 18 · 153,5 / 110,1 = 25,0954 Euro, aufgerundet 25,50 Euro; `aufrunden_grenze`; die Beispiele in `valorisiert` (18,54 → 19,00; 25,625 → 26,00). Alle stimmen.
* **Richtung jeder Ungleichung:** `aufHalbeEuro_mindestens` (Betrag ≤ Ergebnis), `aufHalbeEuro_knapp` (Ergebnis · n < z + 50 · n), `aufHalbeEuro_hoechstens` (jedes Vielfache m von 50 mit z ≤ m · n ist mindestens das Ergebnis), `kette_nie_unter_ausgangswert` (Ausgangswert ≤ Kette), `ausgangswert_monoton`, `valorisiert_nie_kleiner`. Alle richtig herum. Die Invariante `kette_invariante` ist mathematisch korrekt (Schritt: grundbetrag · vAlt ≤ b · v0 folgt für b' = aufrunden(b · v / vAlt)).
* **Hypothesen:** `kette_nie_unter_ausgangswert` (Basis > 0, Indexwerte > 0), `ausgangswert_monoton` (Basis > 0, v ≤ w), `aufHalbeEuro_mindestens` (Nenner > 0), `aufHalbeEuro_hoechstens` (m durch 50 teilbar, z ≤ m · n): alle erfüllbar, keine leere Vakanz.
* **Build:** `lake build AustrianLawLean.HSG.Beitrag AustrianLawLean.Fragen.OehBeitrag --wfail` (BEGRENZT_MAX=4G) grün.
* **Test per `lean --stdin`** (ohne Datei im Repository): `vorausgesetztErfuellt (pflicht 2500 true) false` ergibt `true` (Klasse 2.1).
* **Nicht von mir geprüft:** die Indexwerte selbst (WKO-Übersicht, Statistik Austria), die Materialienstelle (ErläutRV 136 BlgNR), die Nachricht der Universität Graz, die Seite der ÖH-Bundesvertretung und oesterreich.gv.at. Ich habe nur die Rechnung mit den im Modul angegebenen Werten geprüft, nicht die Werte gegen die Primärquelle.

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 Ermäßigung wird wie Befreiung behandelt; die Zulassung hängt dann nicht mehr an der Zahlung

`AustrianLawLean/HSG/Beitrag.lean`, `Pflicht.befreit` (Zeilen 150 bis 152), `pflicht` (Zeilen 157 bis 161), `vorausgesetztErfuellt` (Zeilen 163 bis 167).

Die Prosa unterscheidet nach § 38 Abs 5 zwei Fälle, „Ermäßigungen oder Befreiungen von der Bezahlung“. Der Docstring von `befreit` nennt beides
„Ermäßigung oder Befreiung“ und ordnet beides dem Konstruktor `.befreit` zu. `pflicht` gibt bei `befreitVonHochschulvertretung = true` immer `.befreit`
zurück, auch für eine Ermäßigung mit einem Betrag größer als null. `vorausgesetztErfuellt` liefert für `.befreit` immer `true`.

Die Folge (ausgeführt): `vorausgesetztErfuellt (pflicht 2500 true) false` ergibt `true`. Eine Studentin mit Ermäßigung, die den ermäßigten Beitrag nicht
bezahlt hat, erfüllt nach dem Modell die Voraussetzung der Zulassung nach § 38 Abs 4 Satz 1 („setzt die Entrichtung des Studierendenbeitrages … voraus“).
Der Satz verletzt also den Wortlaut von Abs 4 an genau dem Fall, den Abs 5 erlaubt. Das ist kein Randfall, sondern der Normalfall einer sozialen Ermäßigung.

Die Definition wird außerhalb des Moduls genutzt: `AustrianLawLean/UG/Studienbeitrag.lean`, `meldungWirksam` (Zeilen 231 bis 236), prüft den ÖH-Beitrag
mit `HSG.Beitrag.vorausgesetztErfuellt oeh`. Dort wird die Meldung der Fortsetzung nach § 62 Abs 2 UG bei einer Ermäßigung ohne Zahlung als wirksam ausgegeben.

Vorschlag: Ermäßigung und Befreiung als getrennte Fälle führen, und der Betrag der Ermäßigung ist eine Eingabe, nicht vorgegeben. Zum Beispiel
`Pflicht` mit den Konstruktoren `befreit`, `zuZahlen (cent : Nat)` und einem Ausgang `ermaessigungUngeklaert` (mit `vorausgesetztErfuellt` = `none` oder einem
eigenen Ergebnis, nicht `true`). Ein Beispiel für den Ermäßigungsfall mit dem Ergebnis „nicht festgestellt“ und ein Beispiel mit Ermäßigung 0 (gleich
Befreiung) gehören in die `example`-Blöcke. Die Bool-Funktion `meldungWirksam` ist dann für den Ermäßigungsfall nicht entscheidbar; das ist ehrlich und
sollte dort als Option oder als Parameter geführt werden. Bis dahin sollte `pflicht` mindestens einen Docstring-Satz bekommen, der den Fehler ausschließt
(„Ermäßigung wird hier nicht unterschieden; `befreit` gilt nur für die volle Befreiung“), und `befreit` darf nicht „Ermäßigung oder Befreiung“ heißen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

### 3.1 „Unabhängig vom Studienbeitrag“ ist durch die Definition vorausgesetzt, nicht bewiesen

`AustrianLawLean/HSG/Beitrag.lean`, `oeh_unabhaengig` (Zeilen 177 bis 181), Befund in Zeilen 62 bis 65 (`## Befunde`, erster Punkt).

Der Satz lautet `pflicht betrag false = .zuZahlen betrag`. Die Funktion `pflicht` hat keine Eingabe für Studienbeitrag, Studienbeihilfe, Toleranzsemester,
Studiendauer oder die ordentliche Mitgliedschaft nach Abs 2. Der Satz ist daher wahr, weil die Definition so gebaut ist; er beweist nicht, dass der ÖH-Beitrag
vom Studienbeitrag unabhängig ist. Der Befund „Der ÖH-Beitrag hängt nicht am Studienbeitrag“ und die Liste „Toleranzsemester, Studienbeihilfe“ ist eine Annahme
des Modells, die als Befund auftritt. Der Gesetzestext stützt die Unabhängigkeit nur in Teilen: Abs 2 verpflichtet „die ordentlichen Mitglieder“ ohne Bezug
zum Studienbeitrag, Abs 5 nennt die soziale Lage als Grund für Ermäßigung. Ob Studienbeihilfebeziehende oder Toleranzsemester-Studierende ordentliche
Mitglieder sind und ob Abs 5 sie betrifft, ist nicht geprüft. Außerdem fehlt die Mitgliedschaft als Tatbestandsmerkmal ganz; `## Nicht modelliert` nennt sie nicht.

Vorschlag: Im Befund „Annahme“ statt „Befund“ schreiben (Annahme: alle Studierenden sind ordentliche Mitglieder, der Studienbeitrag spielt keine Rolle).
In `## Nicht modelliert` aufnehmen: „ordentliche Mitgliedschaft nach Abs 2 (Gasthörende, außerordentliche Studierende) ist keine Eingabe“. Den Satz
`oeh_unabhaengig` entweder umbenennen (`oeh_ohne_befreiung`) oder an eine ausdrücklich benannte Annahme koppeln. Der Verweis auf `UG/Studienbeitrag.lean`
(Erlass erfasst den ÖH-Beitrag nicht) ist dort tatsächlich bewiesen (`erlass_betrifft_oeh_nicht`) und kann bleiben.

### 3.2 Die Übereinstimmung der veröffentlichten Beträge ist unter einer Zusatzannahme gerechnet; die zitierte Gerichtsangabe spricht dagegen

`AustrianLawLean/HSG/Beitrag.lean`, Befund in Zeilen 77 bis 83 und `ausgangswert_trifft_veroeffentlicht` (Zeilen 384 bis 387);
`AustrianLawLean/Fragen/OehBeitrag.lean`, `frage_beitrag_2026` (Zeilen 16 bis 25).

Der Befund „Die veröffentlichten Beiträge passen zur Rechnung vom Ausgangswert“ stimmt rechnerisch: 24,00 + 0,70 = 24,70 und 25,50 + 0,70 = 26,20.
Die Zusatzannahme (die 70 Cent kommen zum Abs-3-Betrag hinzu) ist im Befund ausdrücklich genannt. Was fehlt, ist die Gegenlesart, die der Kopf selbst zitiert:
Das BVwG nennt die ganzen 24,70 Euro „den … Studierendenbeitrag nach dem HSG 2014“ (siehe Dateikopf und Befund). Wenn das die gesetzliche Höhe nach Abs 3 ist,
dann muss der Abs-3-Betrag 24,70 Euro sein, und dieser Betrag kommt weder nach der Lesart vom Ausgangswert (24,00) noch nach der Kette (26,00) heraus.
Dann passt das Modell nicht zur Gerichtsangabe, und die Übereinstimmung ist ein Zufall der Zusatzannahme. Diese Spannung ist im Modell nicht ausgewiesen;
der Befund behauptet „passen“ ohne die Gegenlesart. Die ÖH-Seite („von deinem ÖH-Beitrag 70 Cent … verwendet“) lässt beide Lesarten zu und entscheidet nichts.

Die Antwort in `frage_beitrag_2026` („Ja“) beantwortet die gestellte Frage, die die 70 Cent schon als Summanden enthält, korrekt im Modell. Die Antwort
sollte aber sagen, dass die Summandenform eine Annahme ist und dass das BVwG die gegenteilige Bezeichnung benutzt.

Vorschlag: Den Befund als Anwendung unter Annahme formulieren (Wortlaut: „Unter der Annahme, dass die 70 Cent zum Abs-3-Betrag hinzukommen, passen die
veröffentlichten Beträge zur Rechnung vom Ausgangswert.“). Die Gegenlesart (24,70 Euro sind die gesetzliche Höhe) als eigene Spannung nach `AGENTS.md`
Abschnitt 4, Punkt 8 festhalten (Art: Gerichte; Wortlaut: § 38 Abs 3; Rechtsprechung: BVwG W227 2320770-1, 20. 8. 2026, mit Zitat). Die Antwort in `frage_beitrag_2026`
um diesen Vorbehalt ergänzen. Die Startseite (`site/befunde.md`) nennt dieselbe Behauptung ohne Vorbehalt und ist nicht Teil dieses Reviews.

## Klasse 4: Kleinere Unschärfen

### 4.1 Allgemeine Sätze ohne konkrete Instanz

Die Sätze `aufHalbeEuro_vielfaches` (Zeile 193), `aufHalbeEuro_hoechstens` (Zeile 208), `valorisiert_eq_aufHalbeEuro` (Zeile 238) und `eine_anpassung_gleich` (Zeile 311)
haben kein `example` mit einem konkreten Wert. `valorisiert_nie_kleiner` (Zeile 141) wird nur indirekt durch das `example` in den Zeilen 133 bis 137 gezeigt.
Die Anforderung „jeder allgemeine Satz hat ein konkretes Beispiel“ ist damit nicht erfüllt. Ein Vorschlag mit bereits gerechneten Werten:
`example : 1800 ≤ valorisiert 1800 30 := valorisiert_nie_kleiner _ _` ; `example : aufHalbeEuro 2400001 1000 = 2450 := by decide` (ist in `aufrunden_grenze`
schon bewiesen, Verweis genügt); `example : aufHalbeEuro 2400001 1000 ≤ 2450 := aufHalbeEuro_hoechstens _ _ _ (by decide) (by decide)`; für
`eine_anpassung_gleich`: `example : ketteLesart 1101 [1112] = 1850 := by decide` (der Satz selbst ist `rfl`, die Zahl kommt aus `decide`).

### 4.2 „Die 70 Cent regelt § 38 nicht“ geht über den Befund hinaus

`AustrianLawLean/Fragen/OehBeitrag.lean`, Antwort zu `frage_beitrag_2026` (Zeilen 20 bis 21). Der Kopf (`## Nicht modelliert`, Zeile 106 bis 108) sagt richtig nur,
dass § 38 die 70 Cent nicht nennt und ob ein Sonderbeitrag nach Abs 6 vorliegt, nicht geprüft ist. Abs 1 Z 1, Abs 4 und Abs 6 regeln die Studierendenbeiträge
einschließlich Sonderbeiträge; ob die Versicherung darunter fällt, ist offen. Vorschlag: „§ 38 nennt den Betrag nicht; ob er ein Sonderbeitrag nach Abs 6 ist, ist nicht geprüft.“

### 4.3 Fassungsangaben im Dateikopf

`AustrianLawLean/HSG/Beitrag.lean`, Zeilen 4 bis 6. „Geltende Fassung am 4. Dezember 2026“ ist das Abrufdatum, nicht das Fassungsdatum. Die gecachte
RIS-Fassung trägt „BG § 38 17.11.2023“ und „zuletzt geändert durch BGBl. I Nr. 146/2023“. Die Fassung von 2014/2015 trägt im Cache „§ 38 01.10.2014 15.11.2016“;
„Fassung vom 1. Jänner 2015“ meint offenbar „gültig am 1. 1. 2015“. Vorschlag: „Geltende Fassung (BGBl. I Nr. 146/2023, in Kraft 17. 11. 2023; abgerufen 12. 12. 2026)“
und „Abs 2 Satz 2 und Abs 3 lauten in der Fassung vom 1. 10. 2014 (am 1. 1. 2015 gültig) wörtlich gleich“. Der Wortlaut ist davon nicht betroffen.

### 4.4 Wortlaut von `frage_aufrunden` und des Befunds zur Grenze

`AustrianLawLean/Fragen/OehBeitrag.lean`, Antwort in Zeilen 39 bis 40: „Aufgerundet wird nur, was über einem halben oder ganzen Euro liegt“. Gemeint ist
„über einem Vielfachen von 50 Cent“. Die Zahl ist richtig, der Satz ist es nicht. Dasselbe Problem gibt es nicht in `## Befunde` (dort steht richtig „Vielfaches von 50 Cent“).

### 4.5 Bezeichnungen: `valorisiert` als „Kettenrechnung“, `ausgangswert_monoton` mit verdrehtem Einstieg

`AustrianLawLean/HSG/Beitrag.lean`, `valorisiert` (Zeilen 125 bis 127) nennt sich „Kettenrechnung vom Vorjahresbetrag (Lesart)“. Die Kettenrechnung im Modell ist
`ketteLesart` (mehrere Jahre); `valorisiert` ist ein einzelner Schritt in Promille. Vorschlag: Docstring von `valorisiert` auf „ein Anpassungsschritt in Promille“ umstellen.
Der erste Satz von `ausgangswert_monoton` (Zeilen 314 bis 315) „steigt nie, wenn der Index sinkt“ ist richtig, aber umständlich; „Ein höherer Index ergibt mindestens denselben Beitrag“
allein genügt, oder „Der Beitrag sinkt nie, wenn der Index steigt.“

### 4.6 Veröffentlichte Beträge: Docstring nennt die 70 Cent als Bestandteil

`AustrianLawLean/HSG/Beitrag.lean`, `veroeffentlicht` (Zeilen 363 bis 367): „veröffentlichte ÖH-Beiträge … einschließlich der 70 Cent Versicherung“. Für 26,20 Euro
sagt die ÖH-Seite das (siehe Dateikopf). Für 24,70 Euro sagt es das BVwG nicht; dort ist der Betrag die Gesamtsumme des Studierendenbeitrags. Vorschlag: „24,70 Euro (BVwG,
Gesamtsumme; die Aufteilung in 24,00 und 0,70 ist Annahme)“. Außerdem: Die Universität Graz ist für 26,20 Euro der schwächere Beleg; die ÖH-Seite nennt denselben Betrag
(Eigenreview 4.4 stimme ich zu). Keine Zahl ändert sich.

## Hinweise, keine Funde

* Die Kette 2024/25 = 26,00 Euro und 2026/27 = 28,00 Euro, die Ausgangswertreihe und die Grenzfälle stimmen; ich habe keinen Rechenfehler gefunden.
* `reiheBis` mit `List.mapM` (statt des früheren `filterMap`) ist korrekt; `nicht_erfasst_grenze` stimmt für 2014, 2015, 2026 und 2027.
* Der Befund zu `oeh_unabhaengig` im Kopf und die Verweise auf `UG/Studienbeitrag.lean` (`erlass_betrifft_oeh_nicht`) sind konsistent.
* Die Behauptung „VwGH: keine Entscheidung“ und „VfGH G58/2013 nicht zur Höhe“ habe ich nicht neu abgefragt (nur BVwG-Volltext).

## Erledigung des Eigenreviews, aus meiner Sicht

Die Punkte 2.1 (Abs 2 Satz 1 im Kopf), 2.2 (`beitragKette` als `Option`), 4.2 (Docstring `ketteLesart`) und 4.3 (`frage_nie_sinken`) sind im Code erledigt.
Offen sind: der Fragen-Satz „die 70 Cent regelt § 38 nicht“ (Eigenreview 4.1, hier 4.2), der Befund zu den 70 Cent ohne Gegenlesart (Eigenreview 3.1, hier 3.2),
und die Gegenlesart der BVwG-Bezeichnung „Studierendenbeitrag nach dem HSG 2014“ fehlt im Eigenreview ganz. Neu hinzu kommen 2.1 (Ermäßigung) und 3.1 (Unabhängigkeitssatz).

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Ermäßigung wie Befreiung | Gegen § 38 Abs 5 geprüft: bestätigt (eine Ermäßigung lässt einen Betrag zu zahlen). Der Fehler stand schon vor diesem Beitrag im Modul, behoben ohne Änderung des Codes: `Pflicht.befreit` und `pflicht` meinen nur noch die Befreiung; nach einer Ermäßigung wird der ermäßigte Betrag als `betrag` übergeben und ist zu zahlen (`zuZahlen`). Neues `example` (12,75 Euro nach Ermäßigung: ohne Zahlung nicht erfüllt, nach Befreiung erfüllt); Punkt „Ermäßigung“ unter `## Nicht modelliert`. `UG/Studienbeitrag.lean` (`meldungWirksam`) bleibt unverändert und ist damit richtig, solange der Aufrufer die Ermäßigung nicht als Befreiung übergibt. |
| 3.1 `oeh_unabhaengig` folgt aus der Definition | Docstring und Befund weisen den Satz als *ausgewiesen* aus und sagen, dass die Unabhängigkeit eine Aussage über den Wortlaut von Abs 2 und 5 ist, nicht über weitere Eingaben. Ordentliche Mitgliedschaft unter `## Nicht modelliert`. Name belassen (bestehende Deklaration, wird an anderer Stelle zitiert). |
| 3.2 Annahme zu den 70 Cent, Gegenlesart | Befund im Kopf um die Gegenlesart ergänzt (wären die ganzen 24,70 Euro der Betrag nach Abs 3, passte keine der Lesarten); Antwort von `frage_beitrag_2026` nennt beide Annahmen. Keine Spannung nach AGENTS.md 4.8 angelegt: Das BVwG ist kein Höchstgericht und entscheidet nicht über die Rechnung nach Abs 3; die Bezeichnung im Beschluss ist als Quelle im Kopf zitiert. |
| 4.1 Beispiele zu allgemeinen Sätzen | Ein `example` wendet `aufHalbeEuro_vielfaches`, `aufHalbeEuro_hoechstens`, `valorisiert_eq_aufHalbeEuro`, `valorisiert_nie_kleiner` und `eine_anpassung_gleich` auf konkrete Beträge an. |
| 4.2 „die 70 Cent regelt § 38 nicht“ | Ersetzt durch „§ 38 nennt sie nicht ausdrücklich“; `## Nicht modelliert` sagt, dass offen ist, ob sie zum Studierendenbeitrag oder zu einem Sonderbeitrag gehören. |
| 4.3 Fassungsangaben | Kopf nennt jetzt BGBl. I Nr. 146/2023 (gültig ab 17. 11. 2023) und für `NOR40163340` die Geltung vom 1. 10. 2014 bis 15. 11. 2016 (Stammfassung). |
| 4.4 Wortlaut `frage_aufrunden` | „über einem Vielfachen von 50 Cent“. |
| 4.5 Bezeichnungen | Docstring von `valorisiert`: ein Schritt der Kette, die ganze Kette ist `ketteLesart`; Docstring von `ausgangswert_monoton` neu gefasst. Namen belassen (bestehende Deklarationen). |
| 4.6 `veroeffentlicht` | Docstring sagt, dass die Quellen den ganzen Betrag nennen, belegt den Anteil von 70 Cent für 26,20 Euro mit der Seite der ÖH-Bundesvertretung und nennt ihn für 24,70 Euro als Annahme. |
