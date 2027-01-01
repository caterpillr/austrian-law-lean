# Nachprüfung sprengmg-fristen-lager (p0101-7)

Vorgehen: erst Gesetzestext, Fragen und Grenztage, dann Modell; das frühere Review zuletzt. Nur gelesen, kein Build, kein RIS-Abruf.
Fristenden und Grenztage der Beispiele stimmen mit der eigenen Rechnung überein (30./31. 3., 4./5. 5., 2./3. 9., 2./3. 7., 2./3. 3.).

## Klasse 1

1. `Fragen/SprengmittelFristen.lean`, `frage_elf_kilo` (Antwort). „Für Behörden im Dienst und für Lager nach dem Mineralrohstoff-,
   Munitionslager- oder Gewerberecht gilt das Sprengmittelgesetz nicht“ ist falsch. § 2 Abs 2 nimmt „die Gebietskörperschaften“ (Z 1, nicht nur
   Behörden im Dienst) und Personen im öffentlichen Dienst aus; § 2 Abs 3 beim Gewerberecht nur „Lager oder Anlagen zur Erzeugung oder
   Verarbeitung …, die in den Anwendungsbereich des § 2 Abs. 16 der Gewerbeordnung 1994 … fallen“, nicht jedes gewerbliche Lager.
   Vorschlag: „Ausgenommen sind etwa die Gebietskörperschaften, Lager nach dem MinroG oder dem Munitionslagergesetz und Erzeugungs- oder
   Verarbeitungslager nach § 2 Abs 16 GewO (§ 2).“
2. `SprengmG/Lager.lean`, Kopf, `## Befunde`, „Lagern ohne Lager“. „Bis zehn Kilogramm genügt keine Lagerbewilligung“ sagt, keine Bewilligung
   reiche aus. § 34 Abs 2: „Außerhalb von bewilligten Lagern dürfen … bis zu einer Höchstmenge von zehn Kilogramm (Kleinmengen) gelagert werden.“
   Vorschlag: „Bis zehn Kilogramm braucht es kein bewilligtes Lager, ein Gramm darüber schon.“

## Klasse 2

3. `SprengmG/Lager.lean`, `schritt` (Nachbesserung zum früheren Fund 4). `_, .ja => .keiner` gilt auch nach Fristablauf. § 35 Abs 6: „Wird diesem
   Auftrag nicht fristgerecht entsprochen, hat die Behörde ein Verfahren zur Entziehung der Lagerbewilligung einzuleiten.“ Wer verspätet erfüllt,
   bekommt bei `schritt .ja .ja .ja` „keiner“. Auch § 33 Abs 5 geht über denselben Weg. Vorschlag: Parameter `fristgerechtErfuellt` nennen und
   dokumentieren, bei `.nein` und abgelaufener Frist `.entziehungsverfahren` auch dann, wenn der Mangel inzwischen behoben ist (`mangel` meint den
   bei der Prüfung festgestellten); Beispiel für verspätete Erfüllung.
4. Alle drei Module, besonders `lagerung`, `verzeichnisZuFuehren`, `nachTod`, `nachRechtskraft`: § 2 fehlt als Eingabe oder Annahme
   (`lagerung .nein 11000 = .verboten` auch für ein MinroG-Lager oder eine Gemeinde). Abs 1 und 2 kommen in den Köpfen gar nicht vor, Abs 3 nur
   unter „Nicht modelliert“. Vorschlag: in jedem Kopf unter Annahmen: „Alle Funktionen setzen voraus, dass das Gesetz nach § 2 Abs 1 bis 3 gilt.“
5. `site/beitraege/fristen/SprengmG.md`, Zeile Erben: „(wer sie nicht ohnehin ohne Schein besitzen darf)“ behauptet, für diese Erben gelte die
   Frist nicht. § 6 Abs 3 macht keine solche Ausnahme („hat die Behörde jedenfalls mit Sicherstellung vorzugehen“), und `nachTod` gibt dort
   `offen`. Vorschlag: „(ob das auch gilt, wenn Sie keinen Schein brauchen, ist offen)“ und `summen` in `verify/beitraege/fristen/SprengmG.json` neu.
6. `SprengmG/Fristen.lean`, `eigentumBundNachFund` (früherer Fund 2 nur im Kopf erledigt). „Können … keinem Berechtigten ausgefolgt werden“ wird
   fest als „wurden nicht ausgefolgt“ gerechnet; Docstring schweigt, kein Beispiel zeigt den Unterschied (AGENTS.md, offene Lesarten).
   Vorschlag: Eingabe `ausfolgbar : Wertung` (`.ja` ohne Ausfolgung ergibt `offen`), oder Lesart im Docstring samt Beispiel.

## Klasse 3

7. `frage_fund_bund`: „die offenbar niemandem gehören“; § 8 Abs 1 sagt „offenbar in niemandes Gewahrsam“ (auch Verlorenes oder Gestohlenes).
8. PRÜFBLATT § 48: „Abs 1 … ohne Wirkung auf die Fristen“ trifft nicht zu: Alte Bewilligungen gelten weiter, also auch die Fünfjahresprüfung;
   `ueberpruefungFaellig` gibt dafür `none`. Prüfblatt und Docstring als „nicht modelliert“ führen.
9. „Nicht modelliert“, Stichprobe §§ 9, 12h, 29: § 12h Abs 3 („§ 33 Abs. 4 und 5 gelten sinngemäß“) ist eine Verweisnorm, `verzeichnisAufbewahrung`
   und `schritt` könnten sie tragen (nach AGENTS.md modellieren oder im Docstring nennen). § 9 Abs 3 und § 29 Abs 8: Einstufung in Ordnung.
   `frage_gewerbeende` lässt § 12 Abs 3 weg („gilt auch für den Fall der Einstellung des Geschäftsbetriebs“): einen Satz ergänzen.
10. Fristenübersicht: Es fehlen Entschädigung binnen sechs Monaten (§ 6 Abs 5, § 42 Abs 3), vier Wochen nach Abweisung (§ 6 Abs 4),
    Namhaftmachung (§ 40 Abs 2) und Meldung vier Wochen vor Auflösung (§ 27 Abs 4), oder Begründung im Paketbericht.
11. `entschaedigungRechtzeitig`: § 40 Abs 2 letzter Satz („Diesfalls gilt § 42 Abs. 3“) im Docstring nennen.
12. `meldungVorAufloesung`: Änderung Anfang Jänner 2010 ergibt `nein`, obwohl die 28 Tage vor Inkrafttreten (§ 47 Abs 1) begannen; dann `offen`.
13. Datumseingaben `antrag`, `benannt`: nicht gesagt, ob Einlangen oder Absenden (§ 33 Abs 3 AVG, Postlauf). Als Annahme „Tag des Einlangens“ nennen.
14. `ohne_entziehung_zurueck` ist `rfl`, `ausbildung_austauschbar(_htl)` nur Vertauschbarkeit von `oder`: im Docstring als ausgewiesen kennzeichnen.
15. Unmögliche Eingaben still beantwortet: `ausgefolgt` vor `sichergestellt` ergibt `nein`, `heute` vor dem Eigentumserwerb `laeuft`.

Frühere Nachbesserungen 1, 3, 5 bis 16 nachgesehen: umgesetzt; zu 2 siehe Fund 6, zu 4 siehe Fund 3. Übrige Sätze: Aussage und Docstring decken sich.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Antwort zu § 2 berichtigt. |
| 2 | Befund neu gefasst. |
| 3 | Eingabe `fristgerecht`; verspätete Erfüllung führt zum Entziehungsverfahren, Beispiel. |
| 4 | Annahme zu § 2 Abs 1 bis 3 in allen drei Modulköpfen. |
| 5 | Zeile der Fristenseite neu gefasst, Prüfsumme neu. |
| 6 | Eingabe `ausfolgbar`; ohne `nein` bleibt der Übergang offen, Beispiele. |
| 7 | Wortlaut „in niemandes Gewahrsam“. |
| 8 | Prüfblatt: § 48 Abs 1 als nicht modelliert. |
| 9 | § 12h Abs 3 im Docstring von `schritt`; § 12 Abs 3 in der Antwort zum Gewerbeende. |
| 10 | Nicht geändert: die Fristenseite führt nur die zwei Fristen, die ein Laie am ehesten braucht; die übrigen sind Folgeschritte im Verfahren. |
| 11 | Im Docstring genannt. |
| 12 | Liegt der 28. Tag davor vor dem Inkrafttreten: offen, Beispiel. |
| 13 | Annahme „Tag des Einlangens“ im Kopf. |
| 14 | Als ausgewiesen gekennzeichnet. |
| 15 | Ausfolgung vor Sicherstellung ergibt offen. `heute` vor dem Ereignis bleibt „läuft“: nichts getan und die Frist nicht abgelaufen ist auch dann richtig. |
