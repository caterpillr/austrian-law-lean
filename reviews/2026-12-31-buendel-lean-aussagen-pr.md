# Review: Lean-Aussagen des Bündels (Sätze, Doc-Kommentare, Befunde, Fragen)

Umfang: nur Sätze, Doc-Kommentare, Modulköpfe, `Fragen/` und die Befund-Einträge (`site/beitraege/befunde/APneu.md`,
`OoeGO-Organe.md`) der zehn Pakete. Beweise überflogen, `lake` nicht ausgeführt,
Normtext nicht erneut im RIS abgefragt; maßgeblich sind die Zitate und Lesarten in den Modulen.

## Klasse 1 (verdrehte Richtung)

1. `VlbgSpitalG/Kostenbeitrag.lean`, `vlbg_haerte_offen_gleicher_betrag` und `## Befunde` erster Punkt. Doc-Kommentar:
   „gibt **nur dann** denselben Betrag wie `nein`, wenn beide Sätze gleich sind“; Befund: „nur dann einen Betrag, wenn …“.
   Bewiesen ist die Gegenrichtung (voll = verringert, dann `.offen` wie `.nein`). Als „nur dann“ ist die Aussage zudem falsch:
   ohne Pflicht (Sonderklasse) ergeben auch verschiedene Sätze `.cent 0`.
   Behebung: Doc-Kommentar „Sind beide Sätze gleich, …“ und den fehlenden Satz ergänzen, etwa
   `theorem vlbg_haerte_offen_verschieden (v w t) (h0 : betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) ≠ .cent 0)
   (h : betrag (some v) 28 (jahresteil t (pflichtAbs4 t)) ≠ betrag (some w) 28 (jahresteil t (pflichtAbs4 t))) :
   kostenbeitrag (some v) (some w) .offen t = .offen`; den Befund darauf stützen.

## Klasse 2 (sachlicher Widerspruch)

2. `Fragen/Berufsjaeger.lean`, `frage_salzburg_frueher_antritt`. Der Satz rechnet mit `kursMonate := 0`. Nach § 2 Abs 1 lit f
   (und `tatsachenErfuellt`: `3 ≤ kursMonate`) kann so niemand zugelassen werden, und der Kurs wird auf die Ausbildungszeit
   angerechnet. Mit drei Monaten Kurs endet die Zeit am 1. März 2027, der frühere Antritt geht ab 1. September 2026. „Am
   30. November 2026 wäre es noch nicht zulässig“ ist damit für jede zulassungsfähige Person falsch.
   Behebung: `kursMonate := 3`, Zulassungstage 1. September 2026 (`true`), 31. August 2026 (`false`), ohne `vorzeitig` am
   1. September 2026 `false`; Antwort: „ab 1. September 2026, die Ausbildungszeit endet bei drei Monaten Kurs am 1. März 2027“.
3. `Fragen/FlurverfassungSalzburg.lean`, `frage_beschwerde_zwei_wochen`: „Ein Beschluss der Vollversammlung hat eine andere
   Frist und setzt voraus, dass Sie anwesend oder vertreten waren und dagegen gestimmt haben.“ Nach `beschwerdeRechtzeitig` und
   `beschwerdebefugt` gilt für Geladene ebenfalls eine Zweiwochenfrist (ab Beschlussfassung); die Einschränkung trifft nur
   Geladene, Nichtgeladene haben drei Monate ohne Einschränkung.
   Behebung: „Bei einem Beschluss der Vollversammlung laufen die zwei Wochen ab der Beschlussfassung, und ordnungsgemäß Geladene
   müssen anwesend oder vertreten gewesen sein und dagegen gestimmt haben; ohne ordnungsgemäße Ladung sind es drei Monate.“
4. `Fragen/FlurverfassungSalzburg.lean`, `frage_anerkennung_ja`: Die Klammer „etwa keine Absicht, den Anteil aus anderen
   Gründen zu erwerben“ hat mit § 38 Abs 5 lit b und c nichts zu tun (lit b: Gründe außerhalb der Wirtschaft, lit c: keine
   Verbesserung des Betriebs oder Widerspruch zum Zweck). Behebung: Klammer durch diese beiden Gründe ersetzen.
5. `OoeLWKWO/Wahl.lean`, Modulkopf „Zählweise“: „ein Geburtstag am Tag nach der Wahl genügt nicht“. `alterErreicht` gibt in
   genau diesem Fall `offen` (`wahlberechtigt_grenze`, `Fragen/WahlkammernRest.lean`).
   Behebung: „… ergibt `offen` (zwei Lesarten), ab zwei Tagen danach `nein`.“
6. `SlbgBJG/Zulassung.lean`, Modulkopf („Stichtag der Ausbildung“ und `## Geltungsbeginn`): „für frühere Ausbildungen ist das
   Ergebnis `offen`“. `neuesRecht` rechnet auch frühere Ausbildungen, wenn der Zulassungstag ab 1. September 2022 liegt (eigenes
   Beispiel mit Ergebnis `zugelassen`). Behebung: § 9 Abs 11 dritter Satz im Kopf zitieren und beide Stellen ergänzen
   („… es sei denn, die Zulassung liegt ab 1. September 2022“).
7. `BgldKJHEV/Einrichtungen.lean`, Lesart „Bestandsfrist“: `gruppe` und `gesamtVZAEStationaer` sollen für Einrichtungen gelten,
   „die nach dem 19. Juli 2024 bewilligt sind **oder deren Bestandsfrist noch läuft**“. Während der Frist müssen Bestehende die
   §§ 13 und 15 gerade noch nicht erfüllen (`bestandMussErfuellen`). Behebung: „… für neu bewilligte Einrichtungen und für
   bestehende ab Ablauf der Bestandsfrist“.
8. `APneu.md`, Tiroler Bergwacht: „Die Frist für den Verzicht beginnt erst nach einer Aufforderung mit einjähriger Nachfrist.“
   Das gilt nur für die versäumte Frist; dritter Fehlversuch, Weigerung und nicht absolvierte Schulung wirken sofort
   (`tirbg_verzicht_beispiele`, erster Fall). Behebung: „Nach dem dritten Fehlversuch gilt der Verzicht sofort; wer nur die
   Prüfungsfrist versäumt, verliert erst nach Aufforderung und einjähriger Nachfrist.“

## Klasse 3 (überzogen oder nicht mitbewiesen)

9. `SbgFLG/Agrargemeinschaft.lean`, `## Befunde`: `anerkennung_versagung` ist ein Zahlenbeispiel, der Befund ein Allsatz.
   Behebung: allgemein beweisen (`versagung = .ja`, Stichtag in der Fassung, dann `.nein`).
10. Ebenda: „nur mit drei Bedingungen (`sbg_teilung_grenze`)“. Der Satz prüft nur die Flächengrenze, `teilung_baulichkeiten`
    die Baulichkeiten; für `anteilsrechteAufTrennflaeche = true` gibt es keinen Satz. Behebung: diesen Satz ergänzen und alle nennen.
11. `KKAO/Aufenthaltskostenbeitrag.lean`, `## Befunde`: „getrennte Zählung … (`kaernten_hoechstdauer`)“. Der Satz setzt beide
    Zähler auf 28 und sagt nichts zu Abs 4; die Trennung zeigt er nicht. Behebung: `beitragAbs4` aufnehmen und ein Beispiel
    `vorher = 28`, `vorher5 = 0` (Abs 5 zählt weiter).
12. `KrntWSFG/Fonds.lean`: `wsfg_sonstige_keine` („Ursache außerhalb des § 1 führt nie zu einer Leistung“) und `## Befunde`
    dritter Punkt. `andereGeschonteArt` liegt ebenfalls außerhalb des § 1 und gibt `offen`, auch bei `schriftlich := .nein` oder
    Vorsatz. Behebung: „Ursache `sonstige`“; im Befund „bei Ursachen nach § 1“. Zu prüfen: Die Lesart „Abs 3 weicht von Abs 1
    und 2 ab“ passt nicht dazu, dass `anderesVermoegen` vor Abs 3 ausgeschlossen wird.
13. Reine Entfaltungen als Befund oder Schlüsselsatz der Modultabelle: `kaernten_ausgenommen_ohne_beitrag`,
    `vlbg_sonderklasse_nur_drei`, `vlbg_haerte_offen_gleicher_betrag` (selbst „ausgewiesen“), ferner
    `wiederholung_nach_drei_nein`, `wiederholung_nur_einmal`, `ablehnung_alles_erfuellt`. Behebung: aus der Tabellenzeile nehmen
    oder durch Sätze mit Gehalt ersetzen.
14. `KrntBJPG/Zulassung.lean`, `zulassung_feststehend_schlaegt_offen`: Name, Doc-Kommentar und Tabellenzeile allgemein, bewiesen
    nur für `beispielBewerber` (der Befund sagt das). Behebung: für beliebiges `b` mit `b.schulpflicht = false` und
    `fassungGilt` beweisen.
15. `APneu.md`, Wahlen: „Keine Judikatur zu beiden Gesetzen im RIS gefunden.“ Weder `NOeLAKWO/Wahl.lean` noch
    `OoeLWKWO/Wahl.lean` hat einen Abschnitt `## Rechtsprechung` mit dieser Suche. Behebung: Suche mit Abfrage im Kopf
    nachtragen oder den Satz streichen.
16. `APneu.md`, Salzburg/Steiermark: „Zwei … versäumte Schulungen gelten nach ihrem § 23 Abs 2 als Verstoß“. Der Text sagt
    „wiederholt“; zwei ist Lesart. Ebenso fehlen „rechtskräftig“ und „nicht nur auf Verlangen verfolgt“. Kinderheime: der
    Schlüssel 1,75/1,25/0,75 ist eine im Modul ausgewiesene Lesart der Tabelle, der Eintrag nennt sie nicht.
17. `Fragen/Krankenanstaltengesetze.lean`, `frage_vorarlberg_sonderklasse`: Antwort verneint auch den Finanzierungsbeitrag, der
    Satz enthält ihn nicht. Behebung: `finanzierungsbeitrag (some satzAbs2) … = .cent 0` als Konjunkt.
18. `OoeEEffG/Oeffentliche.lean`, Doc-Kommentar vor `strafeObergrenze_ab_zweifach_vorteil`: spricht über die Tatbestände des
    § 17, bewiesen ist `2 · v ≤ Obergrenze`. Behebung: Doc-Kommentar auf die Aussage ändern, den Rest als Kommentar davor.

## Klasse 4 (Unschärfen)

* `Fragen/Berufsjaeger.lean`, `frage_salzburg_wiederholung`: Antwort auf „Wann … und wie oft?“ beginnt mit „Nein,“.
* `Fragen/KjhVerordnungen.lean`, `frage_tir_ausbildung_nacht`: „Bezugsbetreuung ganz unzulässig“ ohne Konjunkt.
  `Fragen/OoeEnergieeffizienz.lean`, `frage_land_ab_april_2026`: „offen“ für die Zwischenzeit steht nur im Modulbeispiel.
* `SbgBergNaturwachtV/Bestellung.lean`, `bnw_zwei_ausfaelle_enthebung`: Doc-Kommentar verunglückt („sobald vor dem
  1. September 2017 nicht gerechnet wird“).
* `StmkGewaesserAufsichtG/Bestellung.lean`: Zeile „§ 2 Abs 1: (lit c) …“ unter „Nicht modelliert“ ist verstümmelt; kein Satz
  zur Befreiung in `kenntnisNachweis` (`baudienstPruefung := true`).
* `TirBergwachtG/Befugnisse.lean`: kein Satz oder Beispiel zu `amtsAufhebungMoeglich`, obwohl in der Modultabelle.
* `APneu.md`, Bergwacht: bei der Vermögenstat fehlt die Auskunftsbeschränkung; „erlassene Fortbildungspflicht“ ist zweideutig
  (gemeint: Befreiung). Kinderheime: „höchstens 14 Plätze“, „Anzeige sechs Monate vor Einstellung“. Wahlen: Die NÖ-Fristen
  **vor** der Wahl sind im Modell Rückwärtsfristen nach dem Muster § 903 ABGB, nicht schlicht AVG.
* `BgldKJHEV/Einrichtungen.lean`: Kopf nennt Funktionen zu § 14 Abs 4 und 7 und § 20 Abs 7, die es nicht gibt; Verweis auf
  „PR-Text“; „Ob das Gegenlesart ist“. `TirKJHEV/Voraussetzungen.lean`: verweist auf „der Befund“, es gibt keinen.
* `OoeEEffG/Oeffentliche.lean`, Lesart zu § 17: doppelte Klammer.
* `OoeGO/Bezuege.lean`, Kopf: `verzicht` nimmt entgegen „Die Funktionen nehmen den Stichtag (Abs 5, 6 und 8)“ keine Sperre vor
  dem Beginn.
* `OoeLWKWO/Wahl.lean`, „Frühjahr 2020“: „gibt davor `none` aus“ gilt nicht für `anfechtungDreiTage`, `gueltigkeitZweiWochen`,
  `wahlberechtigt`, `mandateAm`. `LWKammer/Wahlzahl.lean`: `OoeLWKWO.Wahl.mandateAm` nimmt keinen Tag entgegen, anders als der
  Kopf sagt.

## Ohne Fund

Keine unerfüllbaren Voraussetzungen und keine ungelesenen Funktionsparameter gefunden (die festen Konstanten in `OoeEEffG`
sind als unbenutzt ausgewiesen).

## Erledigung: Kinder- und Jugendhilfeverordnungen

| Fund | Erledigung |
|---|---|
| 7 (Bestandsfrist) | Lesart im Kopf berichtigt |
| 13/16 und Klasse 4 zu Kinderheimen | Befund nennt den Betreuungsschlüssel als Lesart, die 14 Plätze für soziale Dienste und die Anzeige sechs Monate vorher; Bezugsbetreuung steht jetzt im Satz; Kopfverweise berichtigt |

## Erledigung (Krankenanstalten, Aufsichtsorgane, Energieeffizienz)

| Befund | Erledigung |
|---|---|
| 1 | Doc-Kommentar berichtigt, Satz `vlbg_haerte_offen_verschieden` ergänzt. |
| 8, 16 (Aufsicht) | Befund-Einträge berichtigt. |
| 11 | Befund neu gefasst, Beispiel mit getrennten Zählern ergänzt. |
| 13 (KKAO, Vlbg) | Vlbg-Tabellenzeile nennt jetzt `vlbg_haerte_offen_verschieden` und `vlbg_haerte_offen_null`. KKAO-Zeile beibehalten: die Sätze sind als Folge der Definitionen ausgewiesen. |
| 17, 18 | Berichtigt. |
| Klasse 4 (Bergwacht, Sbg, Stmk, Energieeffizienz) | Berichtigt; kein eigener Satz zur Befreiung in `kenntnisNachweis`. |

## Erledigung (Wahlordnungen, Wildschadensfonds, Berufsjäger)

| Fund | Erledigung |
|---|---|
| 2 | Behoben: Frage mit drei Monaten Kurs und Prüfungstag (`frage_salzburg_frueher_antritt`). |
| 5, 6 | Behoben in den Modulköpfen. |
| 12 | Behoben: `andereGeschonteArt` wird vor dem Schadensobjekt geprüft; Doc-Kommentar und Befund angepasst. |
| 13 (Berufsjäger) | Tabellenzeilen nennen Sätze mit Gehalt. |
| 14 | Behoben: allgemein für jeden Bewerber ohne erfüllte Schulpflicht bewiesen. |
| 15 | Beide Module haben jetzt einen Abschnitt „Rechtsprechung“ mit der Abfrage. |
| Klasse 4 | Behoben für diese drei Pakete. |

### Erledigung: Agrargemeinschaften Salzburg

| Fund | Erledigt |
|---|---|
| 3, 4 | Behoben: beide Antworten neu gefasst. |
| 9 | Behoben: allgemeiner Satz `anerkennung_versagung_allgemein` (Stichtag 15. Jänner 2027). |
| 10 | Behoben: Satz `teilung_anteilsrechte`, der Befund nennt alle drei Sätze. |
