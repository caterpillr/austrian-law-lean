Gemini nicht verfügbar; Gegenprüfung durch ein Claude-Subagent.

# Review: KDD-G Strafen, Allaussagen (13. 12. 2026)

Geprüft: `AustrianLawLean/KDDG/StrafenAllaussagen.lean` (alle Sätze, Beispiele, Kopf, Befunde) gegen `AustrianLawLean/KDDG/Strafen.lean` (Definitionen und zitierter Wortlaut) und die Fragen `frage_zwangsgeld_ganzes_jahr`, `frage_zwangsgeld_tage` am Ende von `AustrianLawLean/Fragen/Digitales.lean`. Kein RIS-Zugriff; der Wortlaut wurde nur gegen die Zitate im Kopf von `Strafen.lean` gelesen. Der Build ist nicht neu gelaufen (`.lake` enthält gebaute Module), alle Zahlen wurden von Hand nachgerechnet.

Ergebnis: Klasse 1: 0, Klasse 2: 0, Klasse 3: 3, Klasse 4: 4.

## Was stimmt (nachgerechnet)

* Alle Ungleichungsrichtungen entsprechen der Prosa: `hoechststrafe_scharf` (`100h ≤ Grundlage < 100h+100`), `sechs_prozent_gegen_ein_prozent` (199 Cent: 1 und 11 Cent, `6*1 + 5 = 11`), `zwangsgeld_tage_geschaeftsjahr_monoton` (mehr Tage im Geschäftsjahr, nie mehr Zwangsgeld), `zwangsgeld_gegen_tageweise` (tageweise nie mehr, aber weniger als `d` Cent weniger), `zwangsgeld_teilen`, `rtr_anteil_scharf`, `bund_rest_mindestens_haelfte`.
* Zahlenbeispiele: 10 Mrd Euro, 5 %, 365/366 Tage: 500 Mio Euro (`zwangsgeld_ganzes_jahr`); 100 000 Euro, 365 Tage: 1369 Cent je Tag, `365*1369 = 499685`, Abweichung 315 Cent < 365 (`zwangsgeld_gegen_tageweise`); zwei Tage 2738 gegen 2739 Cent (`zwangsgeld_teilen`, Höchstwert 1 Cent erreicht); 28.2.2028 ist 1, 2, 3 Tage (Schaltjahr); 1. bis 3. März 2027 drei Tage.
* `kopl_g_letzter_tag` gibt § 10 Abs 1 richtig wieder und beweist genau, was der Docstring sagt (Äquivalenz „gilt am Tag, nicht am Folgetag“ genau dann, wenn Tag = 16. 2. 2024, für gültige Daten ab 2000). Die Lesart „gleichzeitig = am Tag des Inkrafttretens nicht mehr in Kraft“ ist im Docstring als Lesart bezeichnet.
* Die Lesarten Tagesumsatz = Jahresumsatz / Tage des Geschäftsjahrs, eine Abrundung am Ende, erster Tag zählt mit und Abrundung der Hälfte sind im Kopf (Befunde), in den Docstrings und in den Fragen als Lesart gekennzeichnet; der Kopf sagt ausdrücklich „Das Gesetz sagt es nicht“. Zitate im Kopf entsprechen den Wortlauten in `Strafen.lean`.
* ∀-Bereich: Der Kopf behauptet „alle Beträge, Tageszahlen und gültigen Daten ab dem Jahr 2000“; das trifft zu (`Brauchbar` = gültig und Jahr ≥ 2000). Wo `0 < t` oder `0 < d` nötig ist, steht es im Docstring.

## Klasse 3: überzogene oder nicht mitbewiesene Aussagen

1. **`frage_zwangsgeld_ganzes_jahr` (Digitales.lean, Frage und Lean-Satz): zwei Zeiträume vermischt.** Die Frage setzt ein Vorjahr mit 366 Tagen (Grundlage für den Tagesumsatz) und „ein ganzes Geschäftsjahr lang“ Nichtbefolgung gleich; der Lean-Satz rechnet `zwangsgeldHoechstens … 366 366`, also 366 Tage Nichtbefolgung. Ein Jahr Nichtbefolgung hat aber 365 Tage, wenn es kein Schaltjahr ist; dann ergibt das Modell `zwangsgeldHoechstens u 366 365 < u*5/100` (bei 10 Mrd Euro etwa 498,6 Mio statt 500 Mio Euro). Die Antwort „Ja … also 500 Millionen Euro“ gilt nur, wenn die Tage der Nichtbefolgung gleich den Tagen des Vorjahrs sind. „Höchstens 5 %“ stimmt in jedem Fall, „also 500 Millionen“ nicht. Das Modul nennt dies unter „Nicht modelliert“ (Tageszahl als Parameter), die Frage nicht. Vorschlag: in der Frage „366 Tage Nichtbefolgung“ statt „ein ganzes Geschäftsjahr“ sagen oder die Antwort um den Fall 365 Tage ergänzen (Satz dazu: `zwangsgeld_monoton`).
2. **Befund „Das Zwangsgeld für ein ganzes Geschäftsjahr …“ (Kopf, `StrafenAllaussagen.lean`), dritter Punkt:** „ergibt ein 366-Tage-Jahr einen kleineren Höchstbetrag als ein 365-Tage-Jahr (`zwangsgeld_tage_geschaeftsjahr_monoton`)“. Der Satz beweist nur `≤` („nie mehr“); streng kleiner gilt nur im Beispiel (10 Mrd Euro, 30 Tage). Bei Umsatz 0 oder 0 Tagen sind beide Beträge gleich. Dasselbe in der Antwort der Frage („weniger als“, dort an den 10-Mrd-Euro-Fall gebunden, aber ohne diese Bindung gelesen). Vorschlag: „nie einen größeren, im Beispiel einen kleineren“.
3. **`rtr_summe_gegen_einzeln`: „höchstens einen Cent je Strafe“ (Kopf, Befund zu Abs 6).** Der Satz beweist die Abweichung für zwei Summanden (`s`, `s'`) höchstens einen Cent insgesamt. „Je Strafe“ für beliebig viele Strafen folgt erst per Induktion und ist nicht bewiesen (wahr, aber nicht Gegenstand des Satzes). Vorschlag: „bei zwei Strafen höchstens einen Cent“ oder einen Satz über Listen beweisen.

## Klasse 4: kleinere Unschärfen

1. **Zahlenfehler im Docstring zu `zwangsgeld_tage_geschaeftsjahr_monoton` (Beispiel):** „4 098 360,65 Euro“ und „4 109 589,04 Euro“. Der Lean-Wert 4098360655 Cent sind 40 983 606,55 Euro (und 4109589041 Cent sind 41 095 890,41 Euro, richtig in `zwangsgeld_beispiel` in `Strafen.lean`). Der Docstring ist um den Faktor 10 zu klein; außerdem ist der Wert 366 Tage „…,55“ (abgerundet) nicht „…,65“.
2. **KoPl-G-Lesart nur im Docstring:** Im Kopf (Abschnitt „Was bewiesen ist“, Punkt KoPl-G) und in den Befunden fehlt der Hinweis, dass „gleichzeitig“ als „am Tag des Inkrafttretens nicht mehr geltend“ gelesen wird (nur im Docstring von `kopl_g_letzter_tag` und im Docstring von `koplGGilt`). Eine Zeile in „Annahmen und Lesarten“ genügt.
3. **Docstring `rtr_anteil_scharf`:** nennt auch den Bund-Rest („mindestens die Hälfte“), den dieser Satz nicht beweist (das tut `bund_rest_mindestens_haelfte`). Außerdem ist „Bund behält Summe minus Überweisung“ eine Folgerung aus Abs 6 Satz 1 und 2, kein Wortlaut; als Lesart kennzeichnen. Befund-Wort „bis zu einen Cent je Tag weniger“ (Rundung beim Zwangsgeld) ist unscharf: bewiesen ist „weniger als `d` Cent bei `d` Tagen“, im Beispiel 315 gegenüber 365.
4. **`frage_zwangsgeld_tage`, Antwort:** erwähnt, ob die Nichtbefolgung nach der Aufforderung „unverzüglich“ beginnt. Das Wort „unverzüglich“ steht in keinem im Kopf von `Strafen.lean` zitierten Satz von § 6 Abs 2 (Satz 1 ist dort nicht zitiert). Aus den vorhandenen Quellen nicht prüfbar; entweder Satz 1 im Kopf von `Strafen.lean` zitieren oder den Hinweis streichen.

## Fehlt

* Zu `kopl_g_letzter_tag` gibt es kein `decide`-Beispiel am Randtag (15./16./17. 2. 2024 stehen nur in `kopl_g_bis_16_2_2024` in `Strafen.lean`, dort beidseitig abgesichert; kein Fund, nur Hinweis).
* Zur Ein-Prozent-Z-1-Grundlage („Einkommen oder Jahresumsatz“) gibt es einen Satz zum Rahmen, aber keinen zur Wahl der höheren Grundlage; im Kopf von `Strafen.lean` als Annahme ausgewiesen, daher kein Fund.

## Gesamteindruck

Keine verdrehte Ungleichung, kein Modellfehler. Die drei Klasse-3-Funde sind Formulierungen, die über das hinausgehen, was der Satz oder das Beispiel beweist; der wichtigste ist die Vermischung von 366 Tagen Vorjahr und „ganzem Jahr“ Nichtbefolgung in `frage_zwangsgeld_ganzes_jahr`.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 3 Nr. 1 (`frage_zwangsgeld_ganzes_jahr`) | Frage nennt jetzt 366 Tage Nichtbefolgung; Antwort ergänzt den Fall weniger Tage. |
| Klasse 3 Nr. 2 (Befund „kleiner“) | Kopf: „nie größer, im Beispiel kleiner“; Antwort der Frage angepasst. |
| Klasse 3 Nr. 3 (`rtr_summe_gegen_einzeln`) | Kopf und Befund: bei zwei Strafen, für mehr nicht bewiesen. |
| Klasse 4 Nr. 1 (Euro-Beträge) | Auf 40 983 606,55 und 41 095 890,41 Euro berichtigt. |
| Klasse 4 Nr. 2 (KoPl-G-Lesart) | Lesart im Kopf („Was bewiesen ist“) genannt. |
| Klasse 4 Nr. 3 (Docstring `rtr_anteil_scharf`, Rundungswort) | Docstring auf den bewiesenen Inhalt gekürzt, Bund-Rest als Lesart gekennzeichnet; Rundungswort im Befund präzisiert. |
| Klasse 4 Nr. 4 („unverzüglich“) | Hinweis aus der Frage gestrichen. |
