# Review PR #1277, Teil ForstG (zweiter Leser)

K1: 1 · K2: 3 · K3: 2 · K4: 3. Der Teil zum AHG ist nicht geprüft.

## Befunde

### K1-1: § 1a Abs 3: Erforderlichkeit gilt nach dem VwGH nicht nur für Holzlagerplätze, auch Wege sind erfasst
`AustrianLawLean/ForstG/Waldboden.lean`: Kopf Z. 21 und 35, Befund Z. 49, `nachAbs3` (Z. 72), `nebenflaeche_ohne_mindestmass` (Z. 127);
`AustrianLawLean/Fragen/WaldFlaechen.lean`, `frage_rueckeweg`.

Normtext: „… insoweit sie in einem unmittelbaren räumlichen und forstbetrieblichen Zusammenhang mit Wald stehen und unmittelbar dessen Bewirtschaftung dienen (wie forstliche Bringungsanlagen, Holzlagerplätze, Waldschneisen und Rückewege).“

Das Modell lässt für einen Rückeweg Zusammenhang und Dienen genügen und sagt, die Erforderlichkeit sei „auf andere Nebenflächen … nicht übertragen“. Die Abfrage `ForstG 1975 §1a` erfasst die Rechtssätze zur alten Nummer `§1 Abs3` nicht (vor der Novelle BGBl. I Nr. 59/2002, operative Teile gleich). Dort (`judikatur "ForstG 1975 §1 Abs3" --gericht Vwgh`, 38 Treffer):
* VwGH 24. 10. 1994, 93/10/0227 (`ECLI:AT:VWGH:1994:1993100227.X03`), gerade zu einem Weg: »ob ein Weg (eine Bringungsanlage; vgl § 59 ForstG 1975) vorliegt, der im unmittelbaren räumlichen und forstbetrieblichen Zusammenhang mit Wald steht und iSd § 1 Abs 3 ForstG 1975 dessen Bewirtschaftung dient, sofern dies der ordnungsgemäße forstliche Betrieb erfordert« (Volltext gelesen: Hinweis für das fortgesetzte Verfahren).
* VwGH 22. 3. 1999, 96/10/0071 (`ECLI:AT:VWGH:1999:1996100071.X04`): Voraussetzung sind Zusammenhang, Zweckwidmung »und die Erforderlichkeit dieser Widmung für den ordnungsgemäßen forstlichen Betrieb« (bei »der betreffenden Einrichtung«, nicht nur beim Lagerplatz).
* Ebenso zu Hütten: 0609/78, 87/10/0044, 91/10/0172 (nur Rechtssätze gelesen; dort „unbedingt“ erforderlich).

Folge: `frage_rueckeweg` antwortet „Ja“ für einen Weg, den der Betrieb nicht erfordert; nach dieser Rechtsprechung ist er nicht Wald nach Abs 3.

Vorschlag: `erforderlich` als Wertung in `nachAbs3` selbst (für alle Nebenflächen), `holzlagerplatz` entfällt oder wird Spezialfall; Frage und Befund um die Annahme ergänzen; 93/10/0227 und 96/10/0071 zitieren; Abfragen zu `§1 Abs2/Abs3` in den Kopf und nach `stand/`.

### K2-1: „Ist das schon Waldboden? Nein“ gilt nicht für eine Fläche, die schon Wald war
`Fragen/WaldFlaechen.lean`, `frage_hochlage_foerderung`; `Waldboden.lean`, `foerderungUnterliegt` (Docstring).

Normtext § 4 Abs 1: „Grundflächen, die bisher nicht Wald waren, unterliegen den Bestimmungen dieses Bundesgesetzes im Fall …“; § 1a Abs 2 (Wald auch bei vorübergehend beseitigtem Bewuchs).

Die Frage sagt nur „gefördert aufgeforstet“. Wer eine Kahlfläche in der Hochlage gefördert wieder aufforstet, hat nach § 1a Abs 2 bereits Wald (so auch `frage_kahlschlag_bleibt_wald` in derselben Datei). Die Antwort „Nein“ widerspricht dem.
Vorschlag: In Frage und Antwort „eine Fläche, die bisher nicht Wald war“; im Docstring: `some false` heißt nur „nicht nach § 4 Abs 3“.

### K2-2: `frage_schmaler_streifen` widerspricht dem neuen Stand, und der Bericht meldet es als behoben
`Fragen/WasserWald.lean` (Docstring zu `frage_schmaler_streifen`; im PR nicht geändert).

Dort steht: „die Fläche spielt dort keine Rolle (`grosskahlhieb_schmal`)“ und zur Untergrenze „im Modell nicht abgebildet, siehe `ForstG.WiederbewaldungAllaussagen`“. Seit dem PR ist sie abgebildet (`grosskahlhiebStand`, `kahlhieb` gibt `.offen`), und unter 5 000 m² spielt die Fläche sehr wohl eine Rolle. `reviews/2026-12-22-forstg-folgefragen.md` führt unter F4 „Antworttext in `Fragen/WasserWald.lean` berichtigt“; die Datei ist im Diff nicht enthalten.
Vorschlag: „Bis 50 m Breite zählt nach dem Wortlaut die Länge; das Modell bejaht erst über einem halben Hektar (hier 7 000 m²), darunter ist es offen (`ForstG.Wiederbewaldung.untergrenze_offen`).“ Erledigungsvermerk berichtigen.

### K2-3: kein Geltungsbeginn
`ForstG/Waldboden.lean` (Kopf), ebenso `Wald.lean`, `Wiederbewaldung.lean` (dort schon auf `main`).

Kein Kopf sagt, ab wann die Antworten gelten:
* § 1a: seit 1. 6. 2002 (§ 179 Abs 5a, BGBl. I Nr. 59/2002; vorher § 1).
* § 4 Abs 3: die Hochlage als „Zone innerhalb von 500 Höhenmetern“ erst seit 16. 7. 2004 (BGBl. I Nr. 83/2004). Fassung vom 1. 1. 2003 (`NOR40029260`): „im Falle von Hochlagenaufforstungen gilt dies jedoch erst ab Sicherung der Kultur“, ohne Maß.
* § 82: seit 1. 1. 1976.
`neubewaldungUnterliegt` und die neue `aufforstungUnterliegtDauerzustand` antworten für jeden Stichtag, auch vor 1976 (kein `toTag`, reiner Datumsvergleich). `hochlage` hat gar kein Datum.
Vorschlag: Geltungsbeginn je Bestimmung in Kopf und Fragen; bei Stichtagen davor keine Antwort.

### K3-1: Rechtsprechung zu § 1a Abs 4 lit a („unbeschadet“) fehlt
`Waldboden.lean`, Modellannahme „Ausnahmen“, `istWald`.
Normtext: „a) unbeschadet anderer Bestimmungen dieses Bundesgesetzes Grundflächen, die anders als forstlich genutzt werden …“
VwGH 2. 4. 1998, 97/10/0244 (`ECLI:AT:VWGH:1998:1997100244.X01`, Rechtssatz): andere Vorschriften »"verdrängen"« die Fiktion der lit a, »wenn die jeweils angeordneten Tatbestandsvoraussetzungen vorliegen«; ebenso 93/10/0231 (zu § 4). Zu Abs 2 oder 3 ist damit nicht ausdrücklich entschieden, `offen` bleibt vertretbar; der Rechtssatz spricht aber eher für Wald und gehört in den Kopf. Nur Rechtssätze gelesen.

### K3-2: fehlende Grenztests
`Wiederbewaldung.lean`, `erreichtSchwelleLitA`: 4 999 / 5 000 nicht belegt (genau die Stelle, an der „ab“ und »übersteigen« auseinandergehen).

### K4-1
`WiederbewaldungAllaussagen.lean` Z. 22: „Ein Streifen unter einem halben Hektar ist danach kein Großkahlhieb“ ist stärker als Spannung und Frage (kein solcher Streifen war zu beurteilen) und passt nicht zu `offen`. Vorschlag: Vorbehalt ergänzen, „unter“ → „bis zu“.

### K4-2
`Waldboden.lean`, Kopf „Rechtsprechung“: „nach Abs 2 und 3, Entfernung des Bewuchses und Nebenflächen durchgesehen“ ist so nicht haltbar (siehe K1-1).

### K4-3
`Fragen/WaldFlaechen.lean`, `frage_rueckeweg`: „insoweit“ (nur der dienende Teil ist Wald) steht nur im Modulkopf; für Laien in die Antwort.

## 1. Tabelle je Norm

| Norm | Funktion | Normtext (Kern) | Urteil |
| --- | --- | --- | --- |
| § 1a Abs 2 | `nachAbs2` | „vorübergehend vermindert oder beseitigt“ | richtig; `offen` statt `nein` gedeckt (2009/10/0075) |
| § 1a Abs 3 | `nachAbs3`, `holzlagerplatz` | „… unmittelbar dessen Bewirtschaftung dienen …“ | K1-1 |
| § 1a Abs 1–5 | `istWald` | „Nicht als Wald … gelten“ | Lesart ausgewiesen; K3-1 |
| § 4 Abs 3 | `hochlage`, `foerderungUnterliegt` | „500 Höhenmeter unterhalb der natürlichen Baumgrenze“ | Rechnung richtig (500 ja, 501 nein, darüber `none`); K2-1, K2-3 |
| § 4 Abs 1 Z 1 | `neubewaldungUnterliegt`, `aufforstungUnterliegtDauerzustand` | „nach Ablauf von zehn Jahren ab der Durchführung“ | Hauptlesart (§ 902 ABGB, Analogie) und Gegenlesart benannt; K2-3 |
| § 82 Abs 1 lit b, Abs 2 | `grosskahlhiebStand`, `kahlhieb`, `verbotenLitB` | „über eine Länge von 600 Metern“, „2 ha überschreitet“ | richtig; `offen` gedeckt |
| § 82 Abs 3 | Eingabe `ausnahmeBewilligt` | „Die Behörde hat auf Antrag Ausnahmen … zu bewilligen“ | als Eingabe in Ordnung |
| § 85 Abs 1 lit a | `erreichtSchwelleLitA` | „ab einer Größe von einem halben Hektar“ | richtig, Ausnahmen im Docstring; K3-2 |

## 2. Schmaler Streifen

`offen` ist richtig. VwGH 3. 10. 2008, 2003/10/0223 (Volltext in den tragenden Teilen gelesen): Der Satz begründet die Konsumtion der Z 30 durch die Z 29 und trägt damit die Aufhebung der Bestrafungen nach Z 30; auf einen Streifen wurde er nicht angewandt. Die als Großkahlhieb beurteilten Flächen (Punkte 2 bis 6 und 8) waren samt Anrechnung 2,5 bis 6 ha groß. Punkt 1 (0,4 ha neben 0,5 ha, zusammen 0,9 ha) wurde nur nach § 85 bestraft. Zusammenrechnung (§ 82 Abs 2 letzter Satz) und Hochwald sind Eingaben. Weitere Rechtsprechung: VwGH-Rechtssätze zu § 82 (3 Treffer) und VwGH-Entscheidungstexte (`"ForstG 1975" UND Großkahlhieb*`, 5 Treffer, nur Liste), Justiz 0 Treffer, LVwG 2 Treffer (NÖ und Kärnten; nur die Fundstellen angesehen, keine zum schmalen Streifen erkennbar). Der PR nennt die LVwG- und Justiz-Suche nicht. Materialien nicht gelesen.

## 3. Waldbegriff, Hochlage, Neubewaldung

Wortlaut der zitierten Absätze stimmt. Zehn Jahre: Beginn mit der Durchführung, Ende und Waldeigenschaft ab Folgetag vertretbar. Naturverjüngung hat keine Frist. § 1a Abs 2 und 3 nennen keine Zehnjahresfrist; die Zehnjahresfolge aus 2009/10/0052 (Feststellung nach § 5) ist als nicht modelliert ausgewiesen. Geltung und Übergang: K2-3.

## 4. Fragen/WaldFlaechen

`frage_kahlschlag_bleibt_wald`: in Ordnung. `frage_rueckeweg`: K1-1, K4-3. `frage_hochlage_foerderung`: K2-1. `frage_sehr_schmaler_streifen`: in Ordnung, Vorbehalte genannt.

## Sonstiges ohne Befund

Gesetzesseite ForstG vorhanden, §§ 1a, 4, 82, 85 mit den zitierten Dokumentnummern. `CORRECTIONS.md` erfasst die Änderung von `kahlhieb`. Der Befund in `site/befunde.md` stimmt. Keine lokalen Pfade oder Privatpersonen im ForstG-Teil gesehen. Zitate aus 2003/10/0223, 2009/10/0075, 2009/10/0052 und Ra 2015/10/0016 gegen die Volltexte bzw. Rechtssätze gehalten. Neue Satznamen (Stichprobe) eindeutig.

Werkzeuge: `stellen.py --streng` 0 Fehler, 0 Warnungen; `hinweise.py` 0 Fehler (205 Hinweise); `zitate.py --offline` (geänderte Lean-Dateien) 1 nicht gefunden (`ForstG/Wald.lean:30`, Stelle vom PR nicht geändert), 19 Dokumente ohne Text; `zitate_gate.py` 1 563 gegen Bestand 1 581; `check_sources.sh --ohne-tests` OK; `kernlogik.py` 0 Verstöße, 2 Warnungen (andere Dateien).

## Nicht geprüft

AHG-Teil samt `Faelle/Betriebsuntersagung`; Lean-Bau, Mutation, Gate; Materialien (1266 BlgNR XIII. GP, 970 BlgNR XXI. GP); Verordnung nach § 4 Abs 1a; ob § 82 freie Fällungen nach § 86 erfasst (auf `main` schon so); Volltexte zu 97/10/0244 (Stelle nicht nachvollzogen), 93/10/0231, 0609/78, 87/10/0044, 91/10/0172.
