Gemini nicht verfügbar: Review durch Claude-Subagent

# Review: PartG Spenden, Allaussagen und Fragen (§ 6 Abs 1a, 5, 6, 7 PartG)

Geprüft: `AustrianLawLean/PartG/SpendenAllaussagen.lean`, `AustrianLawLean/Fragen/ParteienSpendenGrenzen.lean`, gegen den Wortlaut im Kopf von `AustrianLawLean/PartG/Spenden.lean` und dessen Definitionen (`verbotsgruende`, `gesamtgrenze`, `spenderGrenze`, `pruefe`, `abwicklung`, `rueckerstattungBis`, `keineSpendeBagatell`) sowie `Valorisierung.betraege2026`. Kein RIS-Zugriff, kein Build (nur Lesen); Beweise wurden nicht neu übersetzt, nur auf Aussage geprüft.

Klassen: 1 = falsche Aussage, 2 = sachlicher Widerspruch, 3 = überzogen oder nicht mitbewiesen, 4 = Prosa oder Unschärfe.

## Gesamtbild

Die Richtungen und Strenge stimmen: „übersteigt“, „mehr als“ ist `<` (`Trifft`, `mem_verbotsgruende`), „höchstens“, „nur in der Höhe von insgesamt“ ist `≤` (`abwicklung_keine_gdw`: `¬ (grenze < summe)` wird zu `summe ≤ grenze`). Die Randwerte der Beispiele rechnen nach (990000 Cent = 9 900 Euro, 98943500 = 989 435 Euro, 5 mal 990000 = 4950000, 2 mal 98943500 = 197887000; 31. 10. bis 28. 2. sind 30+31+31+28 = 120 Tage, 1. 5. bis 1. 9. sind 31+30+31+31 = 123 Tage). Die Zitate in den Fragen stehen wörtlich im Kopf von `Spenden.lean` („nur in der Höhe von insgesamt“, „im Einzelfall den Betrag von € 500,-“, „spätestens vier Monate nach Erhalt“). Keine Fund der Klasse 1 oder 2.

## Funde

1. **Klasse 3, `Fragen/ParteienSpendenGrenzen.lean`, `frage_rueckerstattung_frist`:** Die Frage lautet „unzulässige Spende zurückzahlen“, die Antwort nennt die Rückerstattung bis 28. 2. 2027. Nach § 6 Abs 7 Satz 1 sind nur die nach Abs 1a und 5 unzulässigen Spenden rückzuerstatten; für Verbotsfälle nach Abs 6 gilt die unverzügliche Weiterleitung an den Rechnungshof (`Abwicklung.anRechnungshof`). Die Antwort sagt das nicht und ist so für eine Verbotsspende falsch gelesen. Vorschlag: die Frage auf eine Spende über der Spender- oder Gesamtgrenze einschränken und den Abs-6-Fall ausdrücklich ausnehmen.

2. **Klasse 3, `Fragen/ParteienSpendenGrenzen.lean`, `frage_spender_an_der_grenze`:** Die Antwort „Ja“ gilt nur unter Annahmen, die weder Frage noch Antwort nennen: Das Theorem setzt eine Partei in Regellage (`{}`: kein erstes Antreten, kein Landtagszuschlag), eine Parteisumme von 100 000 Euro (`10000000`) unter der Gesamtgrenze und keinen Verbotsgrund voraus. Ein Leser, der Spender und Partei in anderer Lage denkt (neu antretende Partei: Grenze 49 500 Euro), bekommt „Ja“ oder „Nein“ aus einer falschen Voraussetzung. Die Annahmen gehören in die Antwort. Ferner sagt die Antwort „zurückzuerstatten oder an den Rechnungshof weiterzuleiten“, das Theorem zeigt nur `.rueckerstattenSonstRechnungshof`; das ist gedeckt.

3. **Klasse 4, `Fragen/ParteienSpendenGrenzen.lean`, `frage_rueckerstattung_frist`:** „Solche Fristen sind nach `rueckerstattung_laenge` immer 120 bis 123 Tage lang“ lässt die Voraussetzungen des Satzes weg (gültiges Datum, Jahr mindestens 2000) und ist eine Aussage über die Lesart `rueckerstattungBis`, nicht über das Gesetz. „Offen im Gesetz“ ist zu weit: Offen ist nur die Berechnung der Frist, das Gesetz nennt „spätestens vier Monate nach Erhalt“ ausdrücklich. Die Antwort markiert das Modell als „Lesart“, aber der erste Halbsatz sollte „Die Berechnung der vier Monate ist im Gesetz nicht geregelt“ lauten.

4. **Klasse 3, `SpendenAllaussagen.lean`, `spenderGrenze_erstesAntreten`, `gesamtgrenze_erstesAntreten` und Befund „Reihenfolge der Grenzen“:** Die **Lesart** „Satz 3 geht vor Satz 4“ steht im Docstring von `spenderGrenze_erstesAntreten`, aber nicht im Befund: Dort heißt es „beim ersten Antreten ist sie das Fünffache, gleich ob zweckgewidmet und gleich wie viele Landtagswahlen“ ohne Hinweis auf die Lesart. `gesamtgrenze_erstesAntreten` gilt für jedes `n` Landtagswahlen; für `n > 0` ist das genau die Kombination, die der Befund „Grenze des Modells“ als vom Gesetz nicht vorgesehen ausweist (Satz 2 betrifft neue, Satz 3 „bestehende“ Parteien). Im Docstring und im Befund fehlt dort der Verweis; „bei jeder Zahl von Landtagswahlen“ und „gleich wie viele Landtagswahlen“ sind für `n > 0` reine Modellrechnung. Vorschlag: im Befund „Reihenfolge der Grenzen“ beide Aussagen als Lesart bzw. Modellkombination kennzeichnen (Verweis auf `gesamtgrenze_beide_zuschlaege`).

5. **Klasse 4, `SpendenAllaussagen.lean`, Befund „Grenze des Modells“ und `gesamtgrenze_beide_zuschlaege`:** Der Befund sagt allgemein „`gesamtgrenze` addiert dann das Doppelte und den Landtagszuschlag“, der Satz beweist nur `landtagZuschlaege := 1`. Die Allaussage `∀ n, gesamtgrenze b {erstesAntreten := true, landtagZuschlaege := n} = 2 * b.spendenGesamt + n * b.landtagZuschlag` wäre gleich leicht und würde die Prosa decken (`gesamtgrenze_zwischen` gibt nur Schranken, `gesamtgrenze_erstesAntreten` nur die Differenz zum Fall ohne erstes Antreten).

6. **Klasse 3, `SpendenAllaussagen.lean`, Befund „Die Grenzen sind Obergrenzen“ und `abwicklung_keine_gdw`:** „Ein Cent mehr genügt für die Rückabwicklung“ geht über den Satz hinaus. Bewiesen ist nur `abwicklung ≠ keine` (genauer: das Gegenstück zu `.keine`). Dass die Rechtsfolge `.rueckerstattenSonstRechnungshof` lautet, gilt nur ohne Verbotsgrund (sonst `.anRechnungshof`, `abwicklung_verbot_vor_grenze`) und ist nur an Einzelwerten (`grenzen_2026_beidseitig`) bewiesen. Ein Satz `verbotsgruende b s = [] → ¬ (a ≤ spenderGrenze …) → abwicklung … = .rueckerstattenSonstRechnungshof` fehlt; alternativ die Prosa auf „löst eine Abwicklung aus (ohne Verbotsgrund: Rückerstattung)“ ändern.

7. **Klasse 4, `SpendenAllaussagen.lean`, Befund zu `abwicklung_nicht_keine_mono`:** „Wer einmal über der Grenze ist, bleibt es bei größeren Summen“. Der Satz sagt: Wer eine von `.keine` verschiedene Abwicklung hat, behält sie bei größeren Summen; dazu zählt auch der Verbotsfall (Summen irrelevant). Die Prosa verengt auf „über der Grenze“. Kleiner Wortlautfehler, keine falsche Aussage.

8. **Klasse 4, `SpendenAllaussagen.lean`, `schwellen_2026_beidseitig` und `grenzen_2026_beidseitig`:** Der Befund nennt Z 6 bis 9 für die Schwelle; das Beispiel deckt Z 6, 7, 8, nicht Z 9 (`weiterleitungSchwelle`, 2026: 18000) ab. Der allgemeine Satz `mem_verbotsgruende` trägt Z 9, nur das Rechenbeispiel am Übergang fehlt. Ebenso zeigt `grenzen_2026_beidseitig` beim ersten Antreten nur die Spendergrenze beidseitig, nicht die Gesamtgrenze (197887000 gegen 197887001). Die Docstrings versprechen „beidseitig“ ohne diese Einschränkung.

9. **Klasse 4, `SpendenAllaussagen.lean`, Befund zu `bagatell_luecke_alle`:** „ebenso ist eine anonyme Spende bis 180 Euro nicht nach Z 8 verboten“. Der Satz gilt nur für Beträge von 150,01 bis 180 Euro (Voraussetzung `15000 < n`); für Beträge bis 150 Euro folgt dasselbe aus der Definition (kleinere Beträge, Schwelle 180), ist aber nicht in diesem Satz bewiesen. Außerdem nennt der Satz die Meldeschwelle des § 6 Abs 2, deren Wortlaut nicht im Kopf von `Spenden.lean` zitiert ist; ob „nicht über der Meldeschwelle“ gleich „nicht meldepflichtig“ ist (Strenge „über“ oder „ab“), ist an dieser Stelle nicht belegt. Der Docstring sagt zu Recht nur „nicht über der Meldeschwelle“.

10. **Klasse 4, `SpendenAllaussagen.lean`, `spenderGrenze_zwischen` (Docstring „Abs 5 Satz 1, 3, 4“):** Zitiert den Verweisfehler in Satz 3 („Abs. 1a dritter Satz“) nicht; der Verweis steht im Kopf von `Spenden.lean` als Befund. Hier genügt ein Hinweis, dass „Satz 3“ das Fünffache meint und `spenderGrenze` ihn dem Sinn nach auf Abs 1a Satz 2 bezieht. Nur Prosa.

## Geprüft, ohne Fund

* `mem_verbotsgruende`, `verbot_ohne_betrag`, `verbot_mono_betrag`, `verbotsgruende_leer_gdw`: Allquantoren vorhanden, Richtung `<` für „übersteigt“ und „mehr als“ richtig, EU-Ausnahme in Z 6 richtig (`euBuergerMitWohnsitzInAT = false`).
* `abwicklung_keine_gdw`: `a ≤ spenderGrenze`, `c ≤ gesamtgrenze` entspricht „höchstens“ und „nur in der Höhe von insgesamt“.
* `spenderGrenze_zwischen`, `spenderGrenze_zweckwidmung_mono`, `gesamtgrenze_zwischen`: Schranken stimmen mit den Definitionen überein.
* `rueckerstattung_laenge` (∀ gültige Daten ab 2000), `rueckerstattung_laenge_erreicht` (beide Enden, nachgerechnet), `rueckerstattungBis_mono` (schwach, Docstring „nicht früher“ passt); Lesart in Docstring und Befund ausgewiesen.
* Fragen `frage_barspende_schwelle`: Antwort richtig, Zitat wörtlich, Schwelle 2026 (580 Euro) stimmt mit `betraege2026.barSchwelle` überein; die Antwort sagt „nicht verboten“, nicht „zulässig“, das ist angemessen (Spendergrenze unberührt).

## Erledigung

| Nr | Erledigung |
|---|---|
| 1, 3 | Frage zur Rückerstattung auf Abs-1a/5-Fälle beschränkt, „Berechnung offen“, Lesart und Voraussetzungen genannt |
| 2 | Annahmen der Frage zur Spendergrenze genannt |
| 4 | Lesart (Satz 3 vor Satz 4) im Befund ergänzt; Modellkombination bei Landtagswahlen genannt |
| 5 | `gesamtgrenze_beide_zuschlaege` für jede Zahl `n` bewiesen |
| 6, 7 | Prosa auf `≠ .keine` bzw. „nicht zulässig“ zurückgenommen |
| 8 | Randwerte für Z 9 ergänzt; Gesamtgrenze beim ersten Antreten bleibt in `grenzen_2026_beidseitig` (war dort schon beidseitig) |
| 9 | „über 150 bis 180 Euro“ präzisiert |
| 10 | Kein Eingriff: Docstring bleibt; der Verweisfehler in Abs 5 Satz 3 steht im Kopf von `Spenden` |
