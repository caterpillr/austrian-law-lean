# Semantische Prüfung: NÖ Parteienfinanzierungsgesetz 2012 (§§ 2 bis 4) und Stmk. Landtagsklubfinanzierungs-Verfassungsgesetz (§§ 2 bis 4)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-parteien-noe-stmk-klub-pr.md`.

Geprüft: `AustrianLawLean/NOePartFinG/Foerderung.lean`, `AustrianLawLean/StmkLKlubFinVG/Zuwendung.lean`, `AustrianLawLean/Fragen/ParteienKlubs.lean` gegen die gespeicherten RIS-Texte. Kein Build, keine Webabfrage; Rechtsprechungsangaben („keine Entscheidung“) sind nicht nachgeprüft.

## Ergebnis

2 Befunde der Klasse 1 (falsches Ergebnis), 8 der Klasse 2 (falsche oder zu weit gehende Aussage in Prosa, Name oder unausgewiesene Annahme), 3 der Klasse 3 (Kleinigkeiten). Die Schwellen, Beträge und Operatoren der Grundformeln stimmen.

## Befunde

1. **Klasse 1. `StmkLKlubFinVG.klubAnteil` (Zuwendung.lean Z. 86 bis 90) und `## Annahmen` (Z. 37 f.).**
   Gesetz (§ 3 Abs 2 Satz 3): „Die sich aus den Berechnungen ergebenden Beträge sind auf volle Hundert Euro-Beträge auf- bzw. abzurunden.“
   Modell: rundet zuerst den Bruch auf ganze Cent ab und prüft danach auf „genau 50 Euro“. Liegt der genaue Betrag weniger als einen Cent über der Mitte, ist das Ergebnis `offen`, obwohl er eindeutig aufzurunden ist.
   Gegenbeispiel: 511 579 Wahlberechtigte, J = 97 200 010 Cent, 1 von 48 Sitzen. Genauer Anteil 20 250,002083… Euro, also 20 300 Euro. `klubAnteil 97200010 1 48` gibt `offen` (97200010 / 48 = 2025000, Rest zu 10 000 = 5000).
   Die Annahme „Das ändert das Ergebnis nur bei genau 50 Euro, und dort ist es ohnehin `offen`“ ist damit falsch: Geändert wird gerade ein Fall, der nicht genau 50 Euro ist. Abhilfe: mit dem Bruch rechnen (`gesamtbetrag * mitglieder` gegen `sitze * 10000`, Mitte nur bei Gleichheit), dazu dieses Beispiel.

2. **Klasse 1. `StmkLKlubFinVG.jahresbetragCent` (Z. 63 bis 67).**
   Gesetz (§ 3 Abs 3): „Der Betrag gemäß Abs. 1 vermindert oder erhöht sich in den folgenden Jahren in jenem Ausmaß, in dem sich der … Verbraucherpreisindex 2010 (VPI 2010) oder ein an seine Stelle tretender Index des Vorjahres verändert.“
   Modell: `jahresbetragCent 2027 w` (und 2030 usw.) gibt `some (190 * w)`, also einen bestimmten Betrag für Jahre, in denen er nach dem Gesetz indexiert ist. Für Jahre vor 2026 antwortet die Funktion `none`, für die Folgejahre nicht. Die Vereinfachung steht zwar in `## Annahmen`, die Funktion nimmt aber ausdrücklich das Jahr entgegen. Abhilfe: nur 2026 beantworten oder den Indexfaktor als Eingabe führen.

3. **Klasse 2. Zuwendung.lean, `## Geltungsbeginn` (Z. 10 bis 13).**
   „für Jahre vor 2026 gibt `jahresbetragCent` daher keine Antwort, sondern den Satz der Fassung 2026“ widerspricht sich und dem Code (`none`). Der zweite Halbsatz ist zu streichen.

4. **Klasse 2. Zuwendung.lean, `## Geltungsbeginn` (Z. 14 f.) und `## Nicht modelliert` (Z. 49 f.).**
   § 8a: „tritt § 3 Abs. 4 letzter Satz mit 1. Jänner 2026 außer Kraft“. Die Prosa behauptet, „der Wortlaut im RIS enthält den Satz noch“. Der gespeicherte Abs 4 besteht aus genau einem Satz („Im Jahr der Landtagswahl ist der Halbjahresbetrag aliquot …“). Aus den Texten folgt nicht, ob dies der aufgehobene Satz ist oder der verbliebene Rest nach Streichung eines zweiten. Die Behauptung ist unbelegt; so formulieren: offen, ob der angezeigte Satz der aufgehobene ist.

5. **Klasse 2. Zuwendung.lean, `## Befunde`, letzter Punkt (Z. 30 f.).**
   „Der Jahresbetrag ist auf Hunderter gerundet, wenn er aus einer Klubzahl mit voller Sitzzahl kommt“. Der Jahresbetrag nach § 3 Abs 1 wird nicht gerundet (100 001 Wahlberechtigte: 190 001,90 Euro). Bewiesen ist nur: Der Anteil eines Klubs mit allen Sitzen ist `aufHundertEuro j`, und das kann auch `offen` sein. Ebenso der Docstring von `klubAnteil_alle_sitze` („ist sein Anteil der gerundete Jahresbetrag“): „die Rundung des Jahresbetrags (auch `offen`)“.

6. **Klasse 2. `## Nicht modelliert` beider Module und Kopf NÖ: Eingaben, die es nicht gibt, und widersprüchliche Listen.**
   * NÖ Z. 14: „ein Betrag aus späterer Valorisierung ist eine Eingabe“. `wahlwerbendeFoerderung` und `jahresbetragCent` haben keine solche Eingabe; die Sätze 543 und 1116 sind fest. Nur `anteilCent` nimmt einen Gesamtbetrag entgegen.
   * Stmk Z. 48: „Indexwert ist nicht im Gesetz; als Eingabe offen“. Es gibt keine Index-Eingabe.
   * NÖ Z. 42 f.: führt „§ 3 Abs 1 Satz 1“ unter „Nicht modelliert“ (in der Klammer zum Organisationsbeitrag), obwohl `jahresbetragCent` genau diesen Satz umsetzt. Gemeint ist offenbar nur § 3 Abs 2.
   * NÖ Z. 47 f.: § 5 sei „ohne Rechenregel für Beträge“. § 5 Abs 2 regelt aber Einstellung, Weitergewährung „im bisherigen Umfang“ an Rechtsnachfolger und bei Vereinigung die Förderung „entsprechend der für die bisherigen Parteien abgegebenen gültigen Stimmen“. Das ändert den Betrag nach § 3.

7. **Klasse 2. `NOePartFinG.wahlwerbendeFoerderung` (Z. 96 bis 105): Docstring „§ 4 Abs 1 und 2“.**
   Gesetz (§ 4 Abs 1): „auf Antrag“; „Der Antrag ist bei sonstigem Anspruchsverlust innerhalb von 6 Monaten ab dem Tag der Landtagswahl zu stellen.“
   Modell: gibt `.betrag`, ohne dass ein Antrag oder seine Rechtzeitigkeit vorkommt; bei verspätetem Antrag ist das falsch. Die Frist steht in `## Nicht modelliert`, der Docstring nennt die Einschränkung nicht. Ebenso ist `antragUnvollstaendig` („nicht abgewiesen“) eine eigene Lesart, nicht Gesetzestext. Abhilfe: Eingabe „Antrag fristgerecht“ oder das Ergebnis im Docstring ausdrücklich als „Betrag bei rechtzeitigem Antrag“ bezeichnen.

8. **Klasse 2. `pruefberichtVorliegt` (Z. 36, Z. 96 bis 99).**
   Gesetz: ein Prüfbericht, „aus dem hervorgeht, dass die zu gewährenden Fördermittel ausschließlich für Ausgaben verwendet wurden, die für politische Zwecke im Zusammenhang mit der Wahlwerbung … getätigt wurden“.
   Modell: Das bloße Vorliegen eines Berichts genügt. Ein Bericht, der das nicht bestätigt (oder nur für einen Teil des Betrags), führt zum vollen `.betrag`. Die Eingabe muss diesen Inhalt meinen (Name und Docstring), oder die Lücke steht unter „Nicht modelliert“.

9. **Klasse 2. `wahlwerbendeFoerderung`: Landtagsparteien, unausgewiesene Annahme.**
   § 2 nennt in Z 1 die im Landtag vertretenen und in Z 2 die „wahlwerbenden“ Parteien mit mehr als 2 % und 15 Wahlkreisen; § 4 heißt „Förderung für wahlwerbende Parteien“. Das Modell gibt jeder Partei über der Schwelle, auch einer mit 40 % und Mandaten, zusätzlich zu § 3 die 5,43 Euro je Stimme. Der Wortlaut der Z 2 schließt das nicht aus, die Gegenüberstellung mit Z 1 legt die andere Lesart nahe. Die Lesart ist weder unter `## Annahmen` genannt noch `offen` geführt.

10. **Klasse 2. `Fragen/ParteienKlubs.lean`, `frage_noe_wahlwerbend` und `frage_stmk_zwei_von_zehn`.**
    * NÖ: „Ja … Sie bekommt 5,43 Euro je Stimme, also 16.290 Euro.“ Nach dem Gesetz hängt das am rechtzeitigen Antrag (6 Monate, sonst Anspruchsverlust), den die Frage nicht nennt, und am Inhalt des Prüfberichts; der Betrag ist nach § 6 valorisiert, die Partei bekommt heute also nicht 16.290 Euro. Der Nachsatz „Stand von 2012“ hebt das „Sie bekommt“ nicht auf. Vorschlag: „Dem Grunde nach ja, wenn der Antrag rechtzeitig ist; der Grundbetrag von 2012 ergäbe 16.290 Euro, der geltende Betrag ist höher bzw. nach § 6 angepasst.“
    * Stmk: „Bekommt der Klub 38.000 Euro im Jahr? Ja.“ Ohne Jahr und Antrag ist das nicht richtig: Ohne Antrag bis 31. Dezember besteht kein Anspruch (§ 2 Abs 1), und ab 2027 ist der Betrag nach § 3 Abs 3 indexiert. Die Frage auf 2026 und einen rechtzeitigen Antrag stellen.

11. **Klasse 3. `januarBetrag` (Z. 92 bis 95).** § 2 Abs 4 Satz 3: „Gibt es keinen Vorjahresbetrag, ist der Halbjahresbetrag nach den Vorgaben dieses Gesetzes zu errechnen.“ Dieser Fall und das Wahljahr (§ 3 Abs 4, aliquote Teilung) fehlen beim Docstring und, für den ersten Fall, auch unter `## Nicht modelliert`. `januarBetrag 0 = cent 0` darf nicht als „kein Vorjahresbetrag“ gelesen werden.

12. **Klasse 3. `anteil_hoechstens_jahresbetrag`, Docstring (Z. 127).** „bleibt unter dem Jahresbetrag“; bewiesen ist `n ≤ j` (bei s = t gleich). „höchstens der Jahresbetrag“.

13. **Klasse 3. `frage_stmk_rundung`.** Ein Gesamtbetrag von 10.000 Euro kann aus § 3 Abs 1 nicht entstehen (kein ganzzahliges Vielfaches von 1,90 Euro). Als Rechenbeispiel kennzeichnen. Das `## Annahmen`-Wort „zählen … zu Beginn des Folgejahres“ (Z. 35 f.) gibt § 3 Abs 2 Satz 2 zudem verkürzt wieder: Nur Änderungen während der Periode werden erst ab dem folgenden Jahr berücksichtigt.

## Eigene Rechnung

| Fall | Nach dem Gesetzestext | Modell |
|---|---|---|
| NÖ 2 000 von 100 000, 15 Wahlkreise (genau 2 %) | nicht wahlwerbend | `nein`, stimmt |
| NÖ 2 001 von 100 000, 15 | wahlwerbend | `ja`, stimmt |
| NÖ 3 000 von 100 000, 14 / 15 Wahlkreise | nein / ja | stimmt |
| NÖ 3 000 Stimmen × 5,43 | 16 290,00 Euro (Grundbetrag 2012, § 6 offen) | 1 629 000 Cent |
| NÖ 100 000 Wahlberechtigte × 11,16 | 1 116 000 Euro | 111 600 000 Cent |
| NÖ Organisationsbeitrag | 116 432,14 Euro, Aufteilung ungeregelt | nicht gerechnet |
| Stmk 100 000 × 1,90, 2026 | 190 000 Euro | stimmt |
| Stmk 2025 | Vorfassung, nicht gelesen | `none` |
| Stmk 2027 | indexiert nach VPI | 190 000 Euro (Befund 2) |
| Stmk 2 von 10 | 38 000 Euro | stimmt |
| Stmk genau 50 Euro Rest | Richtung nicht gesagt (Lesart) | `offen` |
| Stmk 972 000,10 Euro, 1 von 48 | 20 300 Euro | `offen` (Befund 1) |
| Stmk 0 Sitze / Mitglieder über Sitzen | unmöglich | `unmoeglich` |
| Stmk ungerader Vorjahresbetrag (Cent) | halber Cent ungeregelt | `offen` |

## Geprüft ohne Befund

* „mehr als 2 %“ strikt, „mindestens 15“ einschließlich.
* Grundbeträge 11,16 und 5,43 Euro (2012) und Satz 1,90 Euro (Fassung 2026) richtig übernommen.
* `anteilCent`: Verhältnis nach Stimmen der Landtagsparteien, keine erfundene Rundung.
* Rundung als Lesart „nächste Stufe“ mit offener Mitte ausgewiesen.
* `aufHundertEuro_teilbar` beweist, was Name und Docstring sagen.
* `ruecklageInGrenze`: „längstens vier Jahren“ als `≤ 4`.
* `frage_noe_genau_zwei_prozent` aus dem Gesetz richtig beantwortet.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1, Rundung am abgeschnittenen Bruch) | behoben: `aufHundertEuroBruch` rechnet am exakten Bruch; `klubAnteil 97200010 1 48 = .cent 2030000` als Beispiel |
| 2 (Klasse 1, Stmk 2027 ff. indexiert) | behoben: `jahresbetragCent` antwortet nur für 2026, sonst `none`; Beispiele für 2025 und 2027 |
| 3 (Geltungsbeginn widersprüchlich) | behoben, Satz gestrichen |
| 4 (§ 8a-Aussage unbelegt) | behoben: „ob der angezeigte Satz der aufgehobene ist, ist offen“ |
| 5 (Jahresbetrag „auf Hunderter gerundet“) | behoben: Befund und Docstring von `klubAnteil_alle_sitze` (entfernt) auf `klubAnteil_teilbar` |
| 6 (Eingaben, die es nicht gibt; § 3 Abs 1 Satz 1; § 5 Abs 2) | behoben: Kopf und Nicht-modelliert-Liste neu; § 5 Abs 2 als Ergebnis-Einschränkung benannt |
| 7 (Frist § 4 Abs 1 NÖ) | behoben: Eingabe `antragRechtzeitig`, Ergebnis `antragVerspaetet` |
| 8 (Prüfbericht-Inhalt) | behoben: Eingabe `pruefberichtBestaetigt`, Docstring nennt den Inhalt |
| 9 (Landtagsparteien unter § 4) | als Lesart im Kopf benannt, Gegenlesart `offen` |
| 10 (Fragen zu unbedingt) | behoben: Antworten nennen Frist, Antrag, Valorisierung bzw. Indexierung |
| 11 (Vorjahresbetrag 0, Wahljahr) | im Befund benannt; Wahljahr in Nicht-modelliert |
| 12 (höchstens statt unter) | behoben |
| 13 (10 000-Euro-Beispiel, Mitgliederregel) | Frage als Rechenbeispiel gekennzeichnet; Mitgliederregel im Annahmen-Satz genau gefasst |
