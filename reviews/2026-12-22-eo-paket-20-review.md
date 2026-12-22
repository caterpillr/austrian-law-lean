# Review EO Paket 20 (§§ 370 bis 382i), Kopf a6b89a8a, 22. 12. 2026

Alle Pfade unter `AustrianLawLean/EO/`. Die neun neuen Module bauen mit `--wfail` (506 Jobs, kein Vollbau, kein Gate, keine RIS-Abrufe). In `Gewaltschutz` und `Saeumnis55a` sind laut Diff nur Docstrings und Modulkopf geändert.

**Empfehlung:** Befunde 1 bis 4 vor dem Merge beheben. Befund 5 als eigener Schritt mit `CORRECTIONS.md`, Befund 6 klein nachziehen.

## Befunde

1. **Klasse 1, § 382a Abs 2 (`p382a/abs2`)**, `VorlaeufigerUnterhalt382a.lean:184`, `:276` und Befund `:84`: Für ein **dreijähriges** Kind wird mit dem Augustzuschlag eine Grenze von 158,11 Euro ausgewiesen (`zulaessig382a_grenze`). Der Zuschlag nach § 8 Abs 8 FLAG steht erst Kindern zu, die im Kalenderjahr das 6. Lebensjahr vollendet haben (`FLAG/Familienbeihilfe.lean:48-50, 163`), und `augustSteht` ist eine freie Eingabe.
   Richtig: die Berechtigung aus Geburtsdatum und Jahr rechnen (vorhandener FLAG-Baustein) und Satz, Docstring und Befundzeile an einem Kind ab 6 Jahren zeigen.

2. **Klasse 1, § 379 Abs 1 (`p379/abs1`)**, `Geldsicherung379.lean:152`: Bei **vollstreckbarem** Titel kann `statthaft379` `besteht` liefern, also „Verfügung statthaft“. Nachgerechnet: bestätigungsloses Urteil zweiter Instanz mit außerordentlicher Revision, Leistungsfrist abgelaufen, keine Gefährdung: `vollstreckbar370 = ja`, `exekution379 = ausgeschlossen`, `statthaft379 = besteht`. Dagegen gibt ein rechtskräftiges Urteil `offen`. Docstring und Modulkopf sagen, bei vollstreckbarem Titel bleibe es offen.
   Richtig: auch `ausgeschlossen` bei `vollstreckbar370 = ja` auf `nichtGeregelt` setzen und einen Satz dafür ergänzen. Eine Kopie mit genau dieser Änderung bricht keinen Satz, das Verhalten ist also unbewacht.

3. **Klasse 2, § 382e Abs 1 (`p382e/abs3`, `p382e/abs1`)**, `Gewaltschutz382b.lean:315-346`: Für die Tage zwischen rechnerischem Ende und nächstem Werktag gibt `gilt382eNach` `offen`. Dafür gibt es keine Textstelle (siehe Frage 4).
   Richtig: nach dem rechnerischen Ende `ausgeschlossen`; die Verschiebung bleibt nur bei Handlungen (`laeuft382e`, `verlaengerung382e`, Einleitung nach Abs 3).

4. **Klasse 2, § 377 Abs 4 (`p377/abs4`)**, `Sicherungsexekution374.lean:620` und Beispiel `:865-869`: `ausfolgung377` sperrt am verschobenen Tag bestimmt (`ausgeschlossen`, z. B. Rechtskraft 24. 11. 2026, Ausfolgung 9. 12.). Ob Abs 4 eine Frist im Sinn des § 126 ZPO ist, sagt der Text nicht (siehe Frage 1).
   Richtig: zwischen rechnerischem und verschobenem Ende `offen`.

5. **Klasse 2, § 382f Abs 4 (`p382f/abs4/satz1`)**, `Gewaltschutz.lean:340` gegen `Gewaltschutzverfahren382f.lean:192`: Zur selben Norm stehen zwei verschiedene Ergebnisse im Repo (19. 12. 2026: 28. gegen 24. 12.). Die ältere Funktion ist falsch. Außerdem nennt der ältere Modulkopf (`Gewaltschutz.lean:~103-119`) die Anwendung des § 126 Abs 2 ZPO offen, der neue setzt sie als Annahme (`:84`).
   Richtig: die ältere Funktion auf `Regel.zpo126` umstellen (`CORRECTIONS.md`) und in beiden Köpfen dieselbe Aussage zur Anwendbarkeit führen.

6. **Klasse 2, §§ 370/371 Übergang und § 372 (`p370/t1`, `p372/t1`)**, `Sicherstellung370.lean:428, 678, 719`: `vollstreckbar370` liest die Herkunft nicht. Ein ausländischer, nicht für vollstreckbar erklärter Titel gilt als vollstreckbar, und `uebergang370 .rechtsprechung` gibt `besteht` (Übergang in die Befriedigungsexekution). Am Code abgeleitet, nicht ausgewertet.
   Richtig: für `herkunft ≠ inland` höchstens `offen` (Vollstreckbarerklärung nicht modelliert) oder diese als Eingabe verlangen.

## Die sechs Fragen

### 1. § 377 Abs 4 (Wartefrist)
* **Wortlaut:** „darf diesem erst nach Ablauf von 14 Tagen seit Eintritt der Rechtskraft des Beschlusses ausgefolgt werden“. Eine Handlung, die vor Ablauf vorzunehmen wäre, ist nicht genannt. § 126 Abs 2 ZPO: „Fällt das Ende einer Frist auf … so ist der nächste Tag … als letzter Tag der Frist anzusehen.“ § 126 Abs 1 spricht von gesetzlichen und richterlichen Fristen.
* **Folgerung:** Es ist keine Frist für eine Verfahrenshandlung, sondern eine Sperre der Ausfolgung. Der Wortlaut des § 126 Abs 2 („einer Frist“) schließt sie aber auch nicht klar aus. Das unterscheidet den Fall von §§ 48 und 361 (Haftzeit, also Dauer eines Freiheitsentzugs).
* **Rechtsprechung:** Unter den gelesenen Treffern zu § 377 (RS0107697, RS0004682, RS0002392, RS0004789, RS0004876) nichts zur Berechnung.
* **Empfehlung:** die Verschiebung nicht bestimmt rechnen, sondern `offen` zwischen beiden Enden (Befund 4).

### 2. § 371a bei ausländischem Titel
* **Modell:** bei sonst erfüllter Voraussetzung `offen`; ein deutscher Titel gilt nach der Rechtsprechung als inländischer (`besteht`).
* **Richtig:** ja. § 370 nennt „inländischer Zivilgerichte“, § 371a knüpft an die dort „geforderte Bescheinigung“ an, ohne das Wort zu wiederholen. RS0084564 stellt deutsche Titel für §§ 370 bis 371a gleich. RS0130359 (Verfahrenshilfe), RS0004814 (Pflicht) und RS0004832 gegen RS0102854 (Kosten) sind berücksichtigt.
* **Vollständigkeit:** zwei Lücken. Erstens die Vollstreckbarerklärung (Befund 6). Zweitens Unionsrecht: Nach meiner Kenntnis (nicht aus dem Zwischenspeicher, ungeprüft) gibt Art 40 der VO (EU) Nr. 1215/2012 bei einer im Ursprungsstaat vollstreckbaren Entscheidung von Rechts wegen die Befugnis zu Sicherungsmaßnahmen. Empfehlung: als „Nicht modelliert“ nennen. RS0084564 betrifft nur Deutschland.

### 3. § 379 Abs 1 bei schon vollstreckbarem Titel
* **Wortlaut:** „unstatthaft, soweit die Partei zu gleichem Zwecke die Vornahme von Exekutionshandlungen … erwirken kann (§ 370 ff.)“. Die Befriedigungsexekution ist nicht ausdrücklich genannt.
* **Rechtsprechung:** RS0118252 wiederholt „nach § 370 ff“. RS0004600 (Sicherung bei schon vollstreckbarem Titel geht sofort in Hereinbringung über) und RS0004919 (§ 375 Abs 1 soll Sicherungsanträge verhindern, wenn schon die Befriedigungsexekution möglich ist) betreffen die Sicherungsexekution, nicht die einstweilige Verfügung. RS0005400 nennt Forderungen mit Exekutionstitel nur bei der Gefährdung. Keiner der gelesenen Rechtssätze entscheidet die Frage.
* **Empfehlung:** `offen` beibehalten (der Schluss „erst recht unstatthaft“ liegt nahe, hat aber keine Textstelle), dann aber durchgehend (Befund 2).

### 4. § 382e, Ende an einem freien Tag
* **Textstelle für „das Verbot gilt weiter“:** keine gefunden. § 382e spricht von der Dauer („für sechs Monate“, „für ein Jahr“).
* **7 Ob 157/07z (Volltext im Zwischenspeicher):** „Das ausgesprochene Verbot endet mit dem in der einstweiligen Verfügung bestimmten Zeitpunkt.“ Die Verschiebung nach § 903 Satz 3 ABGB, Art 5 EuFrÜb und § 126 Abs 2 ZPO begründet der OGH für „eine Frist, vor deren Ablauf eine Handlung vorzunehmen ist“, hier den Verlängerungsantrag.
* **Gegenstimme im selben Text:** Der OGH schreibt auch, „die Frist“ (die Befristung der Verfügung) sei auf den Montag „verlängert“ worden. Das steht im Zusammenhang der Rechtzeitigkeit des Antrags.
* **Empfehlung:** `offen` für das Verbot streichen (Befund 3), den Satz aus 7 Ob 157/07z als Spannung oder Annahme nennen. Rechtssätze dazu: RS0122645 (Telefax am letzten Tag), RS0005566 (Antrag innerhalb der Verfügungsfrist, im Volltext zitiert); keiner zur Fortgeltung des Verbots.

### 5. `kontaktfristNachZpo` und der 24. Dezember
* **Stimmt.** Die Funktion nimmt den AVG-Kalender, der den 24. 12. als frei führt (§ 33 Abs 2 AVG). § 126 Abs 2 ZPO nennt nur Samstag, Sonntag, Feiertag und Karfreitag. `Regel.zpo126` nimmt den 24. 12. bereits aus.
* **Aufrufer:** nur das Beispiel in `Gewaltschutz.lean:345-353` und die Sätze `kontaktfrist382f_ne_alt` und `kontaktfrist382f_wie_alt_beispiel` in `Gewaltschutzverfahren382f.lean`; dazu Docstrings und `site/module.md` nur über den Satznamen. Kein anderes Modul rechnet damit.
* **Geänderte Ergebnisse** (alle Erlassungstage ab 1. 1. 2026, 724 Tage, ausgewertet): nur Erlassung 19. 12. 2026 (28. → 24. 12.) und 19. 12. 2027 (27. → 24. 12.). Das Beispiel vom 7. 12. 2026 bleibt. `kontaktfrist382f_ne_alt` wird bei der Umstellung falsch und muss zur Gleichheit werden. Rechtssätze zu § 126 ZPO und § 382f Abs 4: keine.

### 6. Überschneidungen
* **Zwei Ergebnisse zur selben Norm:** nur § 382f Abs 4 Satz 1 (Befund 5). Das rechnerische `kontaktfristEnde` ist als solches benannt.
* **Sonst über Brücken verbunden:** `anordnung382b`/`anordnung382c` rufen `kann382b`/`kann382c` auf und sind durch `..._wie_kann` verbunden; `dauer382e` nutzt `hoechstdauerMonate` (Unterschied nur bei Dauer 0: none gegen `true`); `beratungsAuftrag382f` nutzt `beratungAuftragbar`; `zustellungAntrag382f` nutzt `SPG.Betretungsverbot.aufrecht`; `erstberatung382f` gegen § 38a Abs 8 SPG ist eine andere Norm, mit Satz `erstberatung382f_ab_spg`.

## Werkzeuge
* `stellen.py --streng`: 82/82 Absätze, 122/122 Sätze, 0 Fehler, 0 Warnungen. Die einzige Begründung `@nicht-modelliert` (§ 382f Abs 6, Ermächtigung zu Förderverträgen) trägt.
* `hinweise.py` über die neun Module: 0 Fehler, 0 Hinweise, 220 Rechtssatz-Zitate geprüft.
* `mutiere.py -j 2`, eigener Lauf (Mutanten/gültig/getötet/überlebt): 370: 258/190/179/11; 374: 133/103/97/6; 378: 62/50/43/7; 379: 78/65/57/8; 382: 74/63/59/4; 382a: 60/48/46/2; 382b: 72/48/47/1; 382f: 54/45/43/2; 382i: 25/20/20/0. Entspricht dem Bericht des Autors (§ 382 um einen gültigen und getöteten abweichend). Die stichprobenweise geprüften Überlebenden sind gleichwertig; „ohne Killer“ sind nur `mittelBeide374`, `anderer381`, `gefahr379` (vertauschte Sichten). Die Handmutanten des Autors habe ich nicht wiederholt.

## Satz für Satz
Gelesen: die Definitionen mit `@key` gegen den Wortlaut aus `saetze.py`. Die Sätze nur stichprobenweise.

| § | Ergebnis |
|---|---|
| 370 | in Ordnung, Übergang siehe Befund 6 |
| 371, 371a, 373 | in Ordnung |
| 372 | Befund 6 |
| 374, 375, 376 | in Ordnung |
| 377 | Abs 1 bis 3 in Ordnung, Abs 4 Befund 4 |
| 378, 378a, 380, 381 | in Ordnung |
| 379 | Abs 1 Befund 2, Abs 2 bis 5 in Ordnung |
| 379a | in Ordnung |
| 382 | in Ordnung |
| 382a | Abs 2 Befund 1, sonst in Ordnung |
| 382b, 382c, 382d | in Ordnung |
| 382e | Befund 3, Abs 1, 2, 4 sonst in Ordnung |
| 382f | Abs 4 Befund 5, sonst in Ordnung |
| 382g, 382h, 382i | in Ordnung |

Alle neun Module tragen „Keine Rechtsauskunft. Siehe README.“

## Eigene Mutanten
* `Geldsicherung379.lean:~156`: bei vollstreckbarem Titel `ausgeschlossen` → `nichtGeregelt`: **überlebt** (kein Satz bricht, siehe Befund 2).
* `Sicherstellung370.lean`, `erwirkbar370` ohne § 373 in der Liste: getötet.

## Gegenprobe Offenes Recht
Nicht gemacht.

## Nicht geprüft
* Rechtssätze über die ersten zehn Treffer je Paragraph hinaus, VwGH, VfGH; Volltexte außer 7 Ob 157/07z.
* Die Rechtssatz-Zwischenspeicher stammen teils aus `~/scratch/gmbhg/ris-cache` (Abfragen vom 22. 12.).
* Gesamtbau, Gate, Linkprüfung, `stand/`-Einträge inhaltlich, Hashes und Zitate (Gate).
* Art 306 und 307 HGB; Art 40 VO 1215/2012 nur aus eigener Kenntnis.

## Gate

22. 12. 2026, Stand 466af691 nach der Behebung: 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).
