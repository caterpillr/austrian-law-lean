# Semantisches Review vom 12. Dezember 2026: ÖH-Beitrag, § 38 Abs 3 HSG 2014 (Aufrunden, Kette gegen Ausgangswert)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` Abschnitt 3 und `PAKET.md` („Was du lieferst“, „Häufige Fehler“).
Gegenstand sind die Änderungen an `AustrianLawLean/HSG/Beitrag.lean` (Kopf neu: voller Wortlaut von Abs 3, Rechtsprechung,
Materialien, Daten, Befunde; neu: `aufHalbeEuro` mit vier Rundungssätzen, `ausgangswertLesart`, `kette`, `ketteLesart`,
`kette_invariante`, `kette_nie_unter_ausgangswert`, `eine_anpassung_gleich`, `ausgangswert_monoton`, Indexwerte `vpiJuni`,
`reiheBis`, `beitragAusgangswert`, `beitragKette`, `versicherungCent`, `veroeffentlicht`, `ausgangswert_reihe`,
`ausgangswert_trifft_veroeffentlicht`, `kette_weicht_ab`, drei Beispiele), die neue Datei `AustrianLawLean/Fragen/OehBeitrag.lean`
(vier Fragen) und die neue Zeile in `site/befunde.md` (Zeile 314). Keine andere Datei geändert.

## Gesamturteil

Rechnung, Rundung, Indexwerte und Zitate stimmen. Jede Zahl im Kopf, in den Docstrings und in den Fragen habe ich von Hand
(mit exakten Brüchen) nachgerechnet; alle Ungleichungen gehen in die Richtung, die die Prosa sagt. Gefunden habe ich eine falsche
Tatsachenangabe im Kopf (Abs 2 hatte 2015 einen anderen Wortlaut), eine Funktion, die außerhalb der erfassten Indexjahre
stillschweigend eine Zahl statt „nicht erfasst“ liefert, eine Startseitenzeile, der die Einschränkungen des Moduls fehlen, und
einige kleinere Unschärfen.

| Klasse | Zahl |
|---|---|
| 1 (verdrehte Ungleichung, falsche Rundungsrichtung) | 0 |
| 2 (sachlicher Widerspruch) | 2 |
| 3 (überzogene Behauptung) | 1 |
| 4 (kleinere Unschärfe) | 4 |

## Was geprüft wurde

* **RIS, Gesetz:** § 38 HSG 2014 geltende Fassung (`NOR40256629`, Fassung vom 12. 12. 2026) und Fassung vom 1. 1. 2015
  (`NOR40163340`). Die Zitate von Abs 2, Abs 3 (jetzt vollständig), Abs 4 Satz 1 und Abs 5 im Kopf stimmen mit der geltenden
  Fassung wörtlich überein. Abs 3 lautet 2015 wörtlich gleich; Abs 2 nicht (Fund 2.1).
* **RIS, Rechtsprechung:** `judikatur "HSG 2014 §38" --gericht Vwgh` (0 Treffer, wie im Kopf); Volltext „Studierendenbeitrag
  Hochschülerschaft“ bei BVwG (3 Treffer, wie im Kopf) und VfGH (1 Treffer G58/2013, Normen HSG 1998, wie im Kopf). Das Zitat aus
  BVwG 20. 8. 2026, W227 2320770-1 steht wörtlich im Entscheidungstext; die Summe passt (363,36 + 24,70 = 388,06 Euro, der Betrag
  im angefochtenen Bescheid). Die Entscheidung steht richtig als Quelle, nicht als Rechtsprechungssatz.
* **Materialien:** ErläutRV 136 BlgNR XXV. GP, 9 von 15, „Zu § 38“: Der zitierte Satz steht wörtlich dort; zur Berechnung nach
  Abs 3 sagen die Erläuterungen tatsächlich nichts.
* **Daten:** Indexübersicht der Wirtschaftskammer (`uebersicht-vpi.pdf`), Spalte VPI 2010, Zeile Juni, Jahre 2014 bis 2025:
  110,1; 111,2; 111,9; 114,0; 116,3; 118,2; 119,6; 122,9; 133,6; 144,2; 148,6; 153,5. Alle zwölf Werte in `vpiJuni` stimmen.
  Universität Graz, Nachricht vom 7. 4. 2026: Satz wörtlich mit „2026/27und“. ÖH-Bundesvertretung, Seite „ÖH-Beitrag“: Satz mit
  „70 Cent“ wörtlich, dort auch „EUR 26,20“. oesterreich.gv.at: Satz mit „0,70 Euro“ wörtlich, „Letzte Aktualisierung: 27.01.2026“.
  Die Tabelle der Landesstatistik Steiermark habe ich nicht gelesen.
* **Rechnung von Hand** (exakte Brüche, Aufrunden auf 50 Cent): Ausgangswert 2016/17 bis 2026/27 = 18,50; 18,50; 19,00; 19,50;
  19,50; 20,00; 20,50; 22,00; 24,00; 24,50; 25,50 (wie `ausgangswert_reihe`); Kette 2024/25 = 26,00, 2026/27 = 28,00 (wie
  `kette_weicht_ab`). Mit auf eine Nachkommastelle verlautbarten Jahresraten (1,0; 0,6; 1,9; 2,0; 1,6; 1,2; 2,8; 8,7; 7,9; 3,1; 3,3 %)
  ergibt die Kette dieselben Beträge, Annahme 3 ändert hier also kein Ergebnis. 18 · 153,5 / 110,1 = 25,0954 Euro, aufgerundet
  25,50 (Frage `frage_beitrag_2026`, „rund 25,10“ stimmt). `aufrunden_grenze`: (2 400 000 + 49 999) div 50 000 = 48, also 24,00;
  (2 400 001 + 49 999) div 50 000 = 49, also 24,50; 2 450 000 ergibt 24,50.
* **Richtung jeder Ungleichung:** `aufHalbeEuro_mindestens` (Betrag ≤ Ergebnis, „nie kleiner“), `aufHalbeEuro_knapp`
  (Ergebnis · n < z + 50 · n, also weniger als 50 Cent dazu), `aufHalbeEuro_hoechstens` (jedes Vielfache von 50 ab dem Betrag ist
  mindestens das Ergebnis, also „das kleinste“), `kette_nie_unter_ausgangswert` (Ausgangswert ≤ Kette, „Kette nie weniger“),
  `ausgangswert_monoton` (v ≤ w ⇒ Beitrag(v) ≤ Beitrag(w)). Alle richtig herum. Hypothesen (Nenner positiv, positive Indexwerte,
  positiver Ausgangswert) stehen im Befund. `eine_anpassung_gleich` ist `rfl` und als „ausgewiesen“ markiert.
* **Annahme 4 (Index Juni j − 1 für das Studienjahr ab Herbst j)** passt zu Abs 3 Satz 2 und 5 (Bekanntgabe bis 1. Mai j, „Juni
  des vorangegangenen Kalenderjahres“). Beide Rechenwege sind als Lesart gekennzeichnet, der Abgleich mit den veröffentlichten
  Beträgen als Anwendung, die 70-Cent-Aufteilung im Modul als Annahme.
* **Satznamen in Backticks** im Kopf: alle existieren und beweisen das Daneben-Behauptete.
* **Build:** `lake build AustrianLawLean.HSG.Beitrag AustrianLawLean.Fragen.OehBeitrag --wfail` grün. `verify/kernlogik.py`:
  kein Treffer in den beiden Dateien. Gegenbeispiele zu Fund 2.2 mit `#eval` in einer Testdatei (danach gelöscht).

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Sachliche Widersprüche

### 2.1 Abs 2 lautete am 1. 1. 2015 nicht „wörtlich gleich“

`AustrianLawLean/HSG/Beitrag.lean`, Zeilen 5 bis 6 (Dateikopf): „Abs 2 und Abs 3 lauten schon in der Fassung vom 1. Jänner 2015
(`NOR40163340`, historisch) wörtlich gleich.“

RIS, `NOR40163340` (Fassung vom 1. 1. 2015), § 38 Abs 2 Satz 1: „Die Österreichische Hochschülerinnen- und Hochschülerschaft ist
verpflichtet, von jedem ihrer ordentlichen Mitglieder einen Studierendenbeitrag einzuheben.“ Geltende Fassung (`NOR40256629`):
„Die ordentlichen Mitglieder der Österreichischen Hochschülerinnen- und Hochschülerschaft sind verpflichtet, einen
Studierendenbeitrag an die Österreichische Hochschülerinnen- und Hochschülerschaft zu entrichten.“ Wörtlich gleich sind nur Abs 2
Satz 2 („18,00 Euro“) und Abs 3. Das berührt keinen Satz und keine Zahl (Betrag und Anpassung sind gleich), aber der Unterschied ist
der Wechsel von einer Einhebungspflicht der ÖH zu einer Zahlungspflicht der Mitglieder, auf der `pflicht` und `oeh_unabhaengig`
aufbauen. Vorschlag: „Abs 2 Satz 2 und Abs 3 lauten schon in der Fassung vom 1. Jänner 2015 wörtlich gleich; Abs 2 Satz 1 sprach
damals von einer Pflicht der ÖH, den Beitrag einzuheben.“

### 2.2 `beitragKette` liefert außerhalb von 2015 bis 2026 eine Zahl statt „nicht erfasst“

`AustrianLawLean/HSG/Beitrag.lean`, Zeilen 329 bis 339, `reiheBis` und `beitragKette`. Docstring: „Lesart „Kette“ für das
Studienjahr, das im Herbst `j` beginnt (ab 2015/16, Index bis Juni `j - 1`).“ Kopf, `## Nicht modelliert` (Zeile 102): „die
Indexwerte nach 2025 (`vpiJuni` ist dort `none`)“.

Der Code: `reiheBis` wirft fehlende Indexwerte mit `filterMap id` stillschweigend weg, und `beitragKette` hat den Typ `Nat`, nicht
`Option Nat`. Gegenbeispiele (`#eval`):

* `beitragKette 2030 = 2800`, `beitragAusgangswert 2030 = none`. Für 2027/28 bis 2030/31 fehlen die Indexwerte Juni 2026 bis 2029;
  die Kette rechnet nicht „bis Juni j − 1“, sondern bleibt beim Wert von 2026/27 stehen, als gäbe es keine Steigerung.
* `beitragKette 2000 = 1800` für ein Studienjahr vor dem HSG 2014; `beitragAusgangswert 2000 = none`.

Das widerspricht dem Docstring und der Regel „Nicht gefunden ist nicht ‚gibt es nicht‘“ (`PAKET.md`, „Häufige Fehler“): Ein
fehlender Indexwert wird zu „keine Erhöhung“. Kein bewiesener Satz ist betroffen (alle verwenden j = 2024 und 2026). Vorschlag:
`beitragKette : Nat → Option Nat`, `none` wenn j < 2015 oder ein Wert von `vpiJuni (2015 + i)` für i < j − 2015 fehlt (etwa
`reiheBis` als `List.mapM` statt `filterMap`), wie bei `beitragAusgangswert`; `kette_weicht_ab` und `frage_kette_mehr` dann mit
`some 2600`/`some 2800`.

## Klasse 3: Überzogene Behauptungen

### 3.1 Die Zeile auf der Startseite lässt die Bedingungen des Moduls weg

`site/befunde.md`, Zeile 314: „**ÖH-Beitrag vom Ausgangswert.** […] Die veröffentlichten Beträge (24,70 Euro für das
Sommersemester 2025 nach BVwG, 26,20 Euro ab 2026/27) sind genau die Rechnung vom Ausgangswert plus 70 Cent Versicherung.“

Die Rechnung ist bewiesen (`ausgangswert_trifft_veroeffentlicht`). Der Befund im Modul (Zeilen 74 bis 80) schränkt aber zweimal
ein, und beides fehlt auf der Startseite:

* „Das ist eine Anwendung auf veröffentlichte Zahlen, keine Entscheidung über die Lesart.“ Die Überschrift „ÖH-Beitrag vom
  Ausgangswert.“ liest sich wie ein Ergebnis über das Gesetz.
* „Dass die 70 Cent zu dem Betrag nach Abs 3 hinzukommen und nicht in ihm stecken, ist eine Annahme.“ Gerade daran hängt der
  Schluss: Das BVwG nennt die ganzen 24,70 Euro „den davon rechtlich zu unterscheidenden Studierendenbeitrag nach dem HSG 2014“.

Dazu kleiner: „für jede Indexreihe bewiesen“ (Satz verlangt positive Indexwerte und positiven Ausgangswert; in der Sache harmlos),
„mit den Indexwerten für Juni 2025 sind es 28,00 statt 25,50 Euro“ (gemeint: für 2026/27, ohne die 70 Cent). Die Zeile nennt weder
Datei noch Satznamen, anders als die Nachbarzeilen. Vorschlag: „Die veröffentlichten Beträge … passen genau zur Rechnung vom
Ausgangswert, wenn die 70 Cent Versicherung zum Betrag nach Abs 3 hinzukommen (Annahme); eine Entscheidung über die Lesart ist das
nicht (Anwendung, `HSG/Beitrag.lean`, `ausgangswert_trifft_veroeffentlicht`, `kette_nie_unter_ausgangswert`).“ Die Überschrift
etwa: „Die veröffentlichten ÖH-Beiträge folgen der Rechnung vom Ausgangswert, nicht der Kette.“

## Klasse 4: Kleinere Unschärfen

### 4.1 „Nicht in § 38 geregelt“ für die 70 Cent ist nicht belegt

`AustrianLawLean/HSG/Beitrag.lean`, Zeilen 103 bis 104 („Die 70 Cent stehen nicht in § 38“), Zeile 342 (`versicherungCent`: „nicht
in § 38 geregelt“), `Fragen/OehBeitrag.lean` Zeilen 20 bis 21 („die 70 Cent regelt § 38 nicht“). Wörtlich stimmt nur: Der Betrag
steht nicht in § 38. Ob § 38 die Einhebung regelt, ist offen: Abs 1 Z 1 und Abs 4 nennen „Studierendenbeiträge einschließlich
allfälliger Sonderbeiträge (Abs. 6)“, Abs 6 erlaubt einen Sonderbeitrag „zur Erfüllung besonderer Aufgaben“ auf Grund eines
Beschlusses der Bundesvertretung mit Zweidrittelmehrheit. Die Rechtsgrundlage der 0,70 Euro (Sonderbeitrag, Vertrag, Teil des
Studierendenbeitrags) habe ich nicht gefunden. Die gelesenen Quellen sagen nichts dazu, und die ÖH formuliert „von deinem
ÖH-Beitrag 70 Cent … verwendet“. Vorschlag: „der Betrag steht nicht in § 38; ob die 70 Cent ein Sonderbeitrag nach Abs 6 sind, ist
nicht geprüft“, und das in `## Nicht modelliert` aufnehmen. Das stützt zugleich die Annahme im Befund (Zeilen 78 bis 80).

### 4.2 `ketteLesart` ist nur bei steigendem Index „dieselbe Rechnung wie `valorisiert`“

Zeilen 255 bis 257, Docstring von `ketteLesart`: „Das ist dieselbe Rechnung wie `valorisiert`, nur mit dem Indexverhältnis statt
einer Rate in Promille.“ `valorisiert` kann den Beitrag nicht senken (`valorisiert_nie_kleiner`, Rate `Nat`), `kette` schon:
`ketteLesart 1101 [1000] = 1650` (16,50 Euro bei einem Index unter dem Ausgangswert), ebenso `ausgangswertLesart 1101 1000 = 1650`.
Ob Abs 3 („erhöht sich … um die gültige Steigerungsrate“) bei negativer Rate senkt, steht weder in den Annahmen noch unter
`## Nicht modelliert`. Für die Daten 2014 bis 2025 ohne Folgen (jeder Juni-Wert liegt über dem Vorjahr). Vorschlag: „dieselbe
Rechnung wie `valorisiert`, solange der Index nicht sinkt“ und ein Punkt unter `## Nicht modelliert` („sinkender Index: beide
Lesarten senken den Beitrag; ob Abs 3 das zulässt, ist offen“).

### 4.3 `frage_nie_sinken` beweist das Zahlenbeispiel nur zur Hälfte

`AustrianLawLean/Fragen/OehBeitrag.lean`, Zeilen 46 bis 53. Antwort: „von 148,6 (Juni 2024) auf 153,5 (Juni 2025) steigt er von
24,50 auf 25,50 Euro“. Der Satz enthält `beitragAusgangswert 2025 = some 2450`, aber nicht den Wert 25,50 (der steht nur in
`frage_beitrag_2026`). Die Ja/Nein-Antwort selbst ist durch `ausgangswert_monoton` gedeckt, die Richtung stimmt. Vorschlag:
`∧ beitragAusgangswert 2026 = some 2550` ergänzen.

### 4.4 Beleg für 26,20 Euro: die Seite der ÖH-Bundesvertretung liegt näher an der Bekanntgabe

Zeilen 51 bis 52 und 345 bis 348 (`veroeffentlicht 2026`): Beleg ist eine Nachricht der Universität Graz. Die im Kopf schon zitierte
Seite „ÖH-Beitrag“ der Bundesvertretung nennt selbst „Höhe des ÖH-Beitrages? EUR 26,20“ (gelesen am 12. 12. 2026). Weil die
Bekanntgabe nach Abs 3 Satz 5 Sache der Vorsitzenden der Bundesvertretung ist, wäre diese Seite der bessere Beleg (die
Universitätsnachricht als zweiter). Keine Zahl ändert sich.

## Hinweise, keine Funde

* Weitere veröffentlichte Jahre würden den Abgleich stärken: Die Rechnung vom Ausgangswert ergibt für 2023/24 22,00 und für
  2025/26 24,50 Euro; mit 70 Cent 22,70 und 25,20 Euro. Die 25,20 Euro für 2025/26 nennen Sekundärquellen (etwa eine
  Gebührentabelle von studium.at). Erst mit einer Primärquelle (ÖH-Bekanntgabe, Universität, Entscheidung) in `veroeffentlicht`
  aufnehmen.
* Die gelesene Indexübersicht enthält schon Juni 2026 (VPI 2010: 158,3). Damit ergäbe die Rechnung vom Ausgangswert für 2027/28
  18 · 158,3 / 110,1 = 25,88, aufgerundet 26,00 Euro. Die Bekanntgabe ist erst bis 1. 5. 2027 fällig; `vpiJuni 2026 = none` ist
  ehrlich, kann aber nachgetragen werden (Wert vorläufig, solange Statistik Austria ihn nicht endgültig verlautbart hat).

## Erledigung

Jeder Fund wurde zuerst gegen Code und RIS geprüft; alle sieben treffen zu.

| Fund | Erledigung |
|---|---|
| 2.1 | Gegen die Fassung vom 1. 1. 2015 (`NOR40163340`) geprüft: Abs 2 Satz 1 lautete anders. Der Kopf von `AustrianLawLean/HSG/Beitrag.lean` sagt jetzt, dass nur Abs 2 Satz 2 und Abs 3 gleich lauten, und zitiert den damaligen Abs 2 Satz 1 wörtlich. |
| 2.2 | `reiheBis` liefert jetzt `Option (List Nat)` (`none`, sobald ein Indexwert fehlt), `beitragKette` entsprechend `Option Nat`. Neuer Satz `nicht_erfasst_grenze` (beide Lesarten `none` für 2014/15 und 2027/28, `some` für 2015/16 und 2026/27); `kette_weicht_ab` und `frage_kette_mehr` angepasst; die ausgeschriebene Reihe `reihe2025` mit `reihe2025_eq`. |
| 3.1 | Zeile in `site/befunde.md` neu: nennt die Annahme der 70 Cent, „Anwendung, keine Entscheidung über die Lesart“ und die Sätze `HSG.Beitrag.kette_nie_unter_ausgangswert` und `HSG.Beitrag.ausgangswert_trifft_veroeffentlicht`. Im Modulkopf ergänzt, dass das BVwG die ganzen 24,70 Euro „Studierendenbeitrag nach dem HSG 2014“ nennt. |
| 4.1 | Formulierung „§ 38 nennt sie nicht; ob sie etwa als Sonderbeitrag nach Abs 6 eingehoben werden, ist nicht geprüft“ (Nicht modelliert, Docstring `versicherungCent`). |
| 4.2 | Docstring `ketteLesart` ergänzt; neuer Punkt unter „Nicht modelliert“: sinkender Index (ob der Beitrag nach „erhöht sich“ sinken kann). |
| 4.3 | `frage_nie_sinken` beweist jetzt auch `beitragAusgangswert 2026 = some 2550`. |
| 4.4 | Die Seite der ÖH-Bundesvertretung („EUR 26,20“, ohne Studienjahr) ist im Kopf und im Docstring von `veroeffentlicht` zusätzlich genannt; das Studienjahr kommt weiter aus der Nachricht der Universität Graz. |
| Hinweise | Nicht übernommen: 2025/26 nur aus Sekundärquellen bzw. ohne Angabe des Studienjahrs; Juni 2026 bleibt `none`, weil es um den noch nicht bekannt gegebenen Betrag 2027/28 ginge. |
