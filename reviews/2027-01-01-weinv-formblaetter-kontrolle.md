# Review: Weingesetz-Formularverordnung und Kontrollverordnung (1. 1. 2027)

Geprüft gegen die RIS-Gesamtfassungen in `.ris-cache`. Kürzel: F = `AustrianLawLean/WeinGFormularV/Formblaetter.lean`, K = `AustrianLawLean/WeinGKontrollV/Kontrolle.lean`, Fr = `AustrianLawLean/Fragen/WeinVerordnungen.lean`.

## Klasse 1 (falsches Ergebnis oder Behauptung über den Beweis hinaus)

1. Fr `frage_export_begleitpapier`, `frage_sechzig_liter_kein_begleitpapier`; F Befunde. Text: „in Behältnissen mit einem Nennvolumen über 60 l“ (§ 2 Abs 1). Die Fragen nennen nur die Gesamtmenge („100 Liter Wein“); 100 l in Flaschen brauchen nur das Geschäftspapier (§ 2 Abs 2). Vorschlag: „in einem Behälter mit 100 l Nennvolumen“; in den Befunden „je Behältnis“.
2. F Befunde, erster Punkt: „Ein Transport braucht ein Transportdokument nur, wenn er auf beiden Seiten im Inland liegt“. Falsch: Auch das Begleitpapier (nur eine Seite im Inland) und das Geschäftspapier sind Dokumente. Vorschlag: „Eine Transportbescheinigung verlangt § 2 Abs 1 nur, wenn …“.
3. F `erfasstWeinbau`. Text: „Weinbaubetriebe und Bewirtschafter von Weingärten im Sinn der Landesweinbaugesetze“. Modell und Docstring lassen im Bereich eines Landesgesetzes nur den Weinbaubetrieb zählen; ein Bewirtschafter, der keiner ist, erhält `false`. Vorschlag: zweiter Parameter (oder `weinbaubetriebOderBewirtschafterImSinnLWG`) und Docstring ändern.
4. F `fristAusgangAb`, `wochenfristAusgang` („bei Ereignis am oder nach dem Fassungsbeginn“), `stammdatenAusgang`, `weitergabeKopieAusgang`. Geprüft wird nur der Eingang, nicht Ereignis oder Fristende: `wochenfristAusgang ⟨2012,1,5⟩ ⟨2012,1,20⟩` und `stammdatenAusgang 2011 ⟨2012,1,20⟩` ergeben `verspaetet`, obwohl die Verordnung beim Ereignis noch nicht galt. Vorschlag: Ereignis bzw. Fristende gegen `fassungBeginn` prüfen.
5. Fr `frage_qualitaetswein_brennwert`, „Müssen Sie den Brennwert ausweisen? Ja“. Der Parameter gehört zur „analytische[n] Untersuchung im Rahmen der systematischen Kontrolle“ (§ 1 Abs 4, 5). Eine Pflicht des Erzeugers sagt § 1 nicht und der Satz beweist nur eine Zahl. Vorschlag: „Welcher Brennwert wird bei der Prüfnummer-Untersuchung ausgewiesen?“, „Näherungswert“ nennen.

## Klasse 2 (nicht gekennzeichnete Lesart, falsches Datum oder Zitat)

6. Fr, Brennwertfragen: „20 g/l Extrakt“. Die Formel verlangt „zuckersäurefreier Extrakt“; mit dem Gesamtextrakt kommt ein anderer Wert heraus. Vorschlag: Fragen berichtigen.
7. F `traubenDatenblattEnde`: „binnen einer Woche ab Montag derjenigen Woche, die …“. Montag plus 7 ist eine Lesart (zählt der Montag mit, endet die Frist am Sonntag) und steht nicht im Kopf. Das Ende ist ein nackter Tag auch am Feiertag (Empfang 17. 3. 2027: Ende Ostermontag 29. 3.). Vorschlag: Lesart nennen, Ausgang über `fristAusgang` mit `offen`.
8. F `wochenfristEnde`, `@key p4/abs5`, `p4/abs6`. Abs 5 und 6 sagen nur „innerhalb einer Woche“, ohne „ab“ und ohne Auslöser (Ausfuhr, Zollstempel, Einfuhr?). Der Docstring schreibt „innerhalb einer Woche ab …“ auch ihnen zu. Vorschlag: Beginn als offene Lesart nennen, Docstring berichtigen.
9. F und K, alle `…Ausgang`: Maßgeblich ist stillschweigend der Eingang. Der Text sagt „zu übermitteln“, „abzugeben“, „Einspruch erheben“; ob die Absendung genügt, ist nicht entschieden. Fr fragt selbst „schicken?“. Vorschlag: als Lesart in den Kopf.
10. K `einspruchAusgang`, Fr `frage_einspruch_spaet`. Der Einspruch geht an den Bundesminister; dort kommt § 33 Abs 2 AVG in Betracht (dann am 3. 5. 2027 `rechtzeitig`, nicht `offen`). K nennt für COVID selbst ein Verfahren, erwähnt das AVG aber nicht. Vorschlag: AVG prüfen, sonst Lesart mit Gegenlesart nennen.
11. K `einspruchAusgang`, COVID-Zweig: Erscheinen 1. 3. 2020, Eingang 10. 3. 2020 ergibt `offen`, obwohl der Eingang in jedem Fall rechtzeitig ist. Vorschlag: zuerst `eingang ≤ einspruchFrist` als `rechtzeitig`.
12. F `aufbewahrungStehtNichtEntgegen`: „nach dem Ende des Kalenderjahres … mindestens sieben Jahre“. Für 2027 sind die sieben Jahre mit Ablauf des 31. 12. 2034 voll, nicht am 1. 1. 2035, wie Docstring und Befund sagen; `offen` am 1. 1. 2035 ist kaum begründbar. Vorschlag: ab 1. 1. `ja` (Fr und Beispiele mitziehen).
13. F `aufbewahrungStehtNichtEntgegen`: „ausgegeben oder weitergeleitet worden sind“. Nur `ausgabe`; welches Jahr bei Ausgabe 2027 und Weitergabe 2028 zählt, steht nirgends. Vorschlag: als offene Lesart nennen.
14. F `vorlaufEingehalten`: „mindestens drei Tage vor der Versendung“. Differenz 3 (nur zwei volle Tage dazwischen) ist nur mit „Kalendertage, Lesart“ beschrieben, nicht mit der Gegenlesart; Rückwärtsfristen am Wochenende bleiben ohne `offen`. Vorschlag: beides im Kopf nennen.
15. F `erfasstHandel`: Der Wiederverkaufszweck auch für „aus zugekauften Trauben Wein erzeugen“ ist im Kopf genannt, aber ohne Satz oder Beispiel zum Unterschied (Erzeuger ohne Zweck erhält `false`). Vorschlag: `offen` oder Beispiel ergänzen.
16. K „Rechtsprechung“: Laut `INDEX.md` wurde nach `WeinG 1985` und `WeinG 1961` gesucht, nicht nach der Kontrollverordnung; die Treffer betreffen viel mehr als §§ 31 und 6. F „Rechtsprechung“ nennt auch „Justiz“, der Index nur Vwgh, Vfgh, Lvwg. Vorschlag: die tatsächliche Suche angeben.

## Klasse 3 (Wortlaut und Prosa)

17. K Kopf: „`NOR40117417` ist nicht gelesen“. Der Text liegt in `.ris-cache` und enthält weder Brennwert noch Abs 5 und 6; das kann so gesagt werden.
18. K `brennwertAm` trägt `@key p1/abs6`, bildet Abs 6 aber nicht ab (nur `none`): besser `@nicht-modelliert`.
19. F `geschaeftspapier_bis_60_liter`, Docstring „Bei 61 Litern kommt es darauf nicht an“ ist unverständlich; streichen.
20. F `@nicht-modelliert p2/abs3`, `p4/abs7`: „keine Frist, keine Zahl“ trägt nicht, beide haben eine eigene Pflicht; Grund berichtigen.

## Ohne Befund geprüft

- Nummerierung aller `@key`/`@nicht-modelliert` in F und K gegen die Absätze und Sätze der Verordnungen: stimmt.
- Zitate „…“ in beiden Köpfen: wörtlich im Text.
- Geltungsbeginn 13. 1. 2012, 30. 4. 2010, 17. 9. 2024: passt zum Index.
- Grenzen 60/61 l und 500/499 m², Richtung von § 2 Abs 1 Z 1 und 2, Durchfuhr `nichtGeregelt`: keine Befunde.
- Brennwert nachgerechnet (486 kJ/l, 11,6154 kcal/100 ml), keine Rundung: keine Befunde.
- Beispiel zu § 3 (11. 1. 2027), Wochentage der Fragen (9. 1., 16. 12., 1. 5. 2027): stimmen.
- COVID-Bemerkung in F: als Lesart gekennzeichnet.
- Lake, Gate und Lean-Beweise wurden nicht ausgeführt.

## Erledigung

| Nr | Befund | Erledigung |
|---|---|---|
| 1 | Nennvolumen je Behältnis statt Gesamtmenge (Fragen, Befunde) | Fragen nennen Behältnisse von je 60 bzw. 100 Litern; Befund und Satztext nennen Behältnisse |
| 2 | Befund „Transportdokument“ | Befund nennt die Transportbescheinigung |
| 3 | Bewirtschafter von Weingärten im LWG-Bereich | Docstring und Parametername umfassen Bewirtschafter |
| 4 | Gate nach Eingang statt Ereignis | `wochenfristAusgang` prüft das Ereignis; `stammdatenAusgang` und `weitergabeKopieAusgang` prüfen das Jahr |
| 5 | Frage „Ja“ zum Brennwert über § 1 hinaus | Frage auf Prüfnummer-Kontrolle eingeschränkt, Antwort nennt Bedingung |
| 6 | „Extrakt“ statt „zuckersäurefreier Extrakt“ | in den Fragen ersetzt |
| 7 | Zählweise und Feiertag des Datenblatts | Lesart im Kopf (rechnerischer Endtag, Verschiebung offen) |
| 8 | § 4 Abs 5, 6 ohne Fristbeginn | Lesart im Kopf |
| 9 | Eingang statt Absendung | Lesart im Kopf |
| 10 | § 33 Abs 2 AVG beim Einspruch | Lesart im Kopf; Werktagsrand bleibt offen, Geltung des AVG nicht geprüft |
| 11 | COVID-Zweig bei früherem Eingang | Eingang vor dem 22. 3. 2020 rechnet normal |
| 12 | Aufbewahrung am 1. 1. 2035 | Ergebnis `ja` ab dem 1. 1. 2035 (Lesart: Frist endet am 31. 12.); Frage und Beispiele angepasst |
| 13 | Jahr bei Ausgabe und Weiterleitung | Lesart im Kopf (Eingabe ist das maßgebliche Jahr) |
| 14 | Vorlauf: Gegenlesart und Wochenende | Lesart im Kopf |
| 15 | Beispiel zum Wiederverkaufszweck | Beispiel `erfasstHandel` ergänzt |
| 16 | Rechtsprechungsabschnitte | beide Abschnitte nennen die tatsächlichen Abfragen (Stammgesetz, Titelsuche) |
| 17 | Fassung 2010–2024 ohne Brennwert | Zwischenspeicher geprüft: kein Brennwert in NOR40117417; Kopf entsprechend |
| 18 | `@key p1/abs6` | belassen: Abs 6 geht in `brennwertAm` ein und ergibt `none` |
| 19 | unverständlicher Satz bei `geschaeftspapier_bis_60_liter` | umformuliert |
| 20 | zwei `@nicht-modelliert`-Gründe | Gründe für § 2 Abs 3 und § 4 Abs 7 umformuliert |
