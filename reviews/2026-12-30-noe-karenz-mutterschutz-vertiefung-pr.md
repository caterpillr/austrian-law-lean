# Zweites Review: NÖ Mutterschutz-LG §§ 5–8, 15a–15h und NÖ Vater-KUG §§ 8, 11–13

Gelesen gegen die gespeicherten Gesamttexte und Vorfassungen, ohne RIS-Abruf und ohne Lean-Build; die Beispieleingaben sind aus
den Definitionen von Hand nachgerechnet. Zuerst eigene Antworten zu Fragen und Grenztagen, dann Modell, dann das erste Review.
Klasse 1: falsches Ergebnis; 2: irreführend oder überzogen; 3: kleiner. MSchLG = 20000554, VKUG = 20000467. Keine Rechtsauskunft.

## Klasse 1

1. **`NoeMSchLG/Karenz.lean`, `verhinderungsAnspruch`, `Fragen.frage_noeelternkarenz_verhinderung`.**
   § 15d Abs 1: „durch ein unvorhersehbares und unabwendbares Ereignis … verhindert, das Kind selbst zu betreuen“; Abs 2: „liegt **nur**
   vor bei“. Die Liste ist eine notwendige Bedingung (AGENTS: „nur … wenn“). Das Modell macht sie hinreichend und hat keine Eingabe
   für „unvorhersehbar und unabwendbar“ oder die Verhinderung an der Betreuung.
   Eingabe: Der Vater hat einen seit Monaten geplanten, mehrwöchigen Spitalsaufenthalt:
   `verhinderungsAnspruch ⟨2027,3,1⟩ .aufenthaltInAnstaltOderPflegeeinrichtung .ja = some .ja`. Sicher ist „ja“ nicht.
   Vorschlag: Wertung `unvorhersehbarUnabwendbar` (Voreinstellung keine oder `.offen`), Ergebnis
   `und unvorhersehbarUnabwendbar nichtBlossKurz`; „verhindert, selbst zu betreuen“ als Eingabe oder genannte Annahme; Frage ergänzen.

2. **`NoeMSchLG/Arbeitszeit.lean`, `mindestruheNachArbeit`, `ruheErfuellt`.**
   § 6 Abs 4: „in der auf die Sonntagsarbeit folgenden Kalenderwoche … mindestens 36 Stunden“, nach Feiertagsarbeit 24 Stunden.
   Ein `Bool warFeiertag` kann den Feiertag am Sonntag nicht ausdrücken. Eingabe: Dienst am Sonntag, 15. 8. 2027 (Feiertag),
   danach 24 Stunden Ruhe: `ruheErfuellt true 1440 true true = true`. Als Sonntagsarbeit sind 36 Stunden nötig.
   Vorschlag: zwei Eingaben `warSonntag`, `warFeiertag`; Sonntag verlangt 2160, Feiertag dazu die Nachtruhe davor; Beispiel.

3. **`NoeMSchLG/Karenz.lean`, `meldungNachVater`** (über `NOeVKG.Karenzurlaub.meldungNachMutter`).
   § 15a Abs 3: „spätestens zum Ende des gesetzlichen Beschäftigungsverbotes“. Ein freies Fristende wird hier still nicht
   verschoben, sonst im Paket hängt das am Rahmen `r` (`meldungFruehestens`, `absichtFrist`).
   Eingabe: Geburt 7. 3. 2027, Verbot endet Sonntag, 2. 5. 2027, Meldung Montag, 3. 5.:
   `meldungNachVater ⟨2027,5,3⟩ ⟨2027,7,15⟩ (some ⟨2027,5,2⟩) ⟨2027,5,3⟩ = .nein`. Unter § 903 ABGB oder Art 5 EuFrÜb wäre sie
   rechtzeitig. Vorschlag: Rahmen und Kalender als Eingabe und `Fristende.Ende.rechtzeitig`, oder an diesen Tagen `.offen`.

## Klasse 2

4. **`Fragen/NoeElternkarenz.lean`, `frage_noeelternkarenz_dienstreise`.** Der Satz beweist die Antwort nicht: Das `offen` kommt nur
   aus der Eingabe `nichtBlossKurz := .offen`. Bei einem halben Jahr ist gerade diese Wertung klar erfüllt, und
   `verhinderungsAnspruch ⟨2027,3,1⟩ .wegfallDesHaushaltsOderDerBetreuung .ja = some .ja`. Offen sind nach der Antwort selbst der
   Wegfall der Betreuung und die Unvorhersehbarkeit, die das Modell nicht als Eingaben hat.
   Vorschlag: mit Fund 1 die neue Wertung `.offen` und `nichtBlossKurz := .ja` setzen.

5. **`frage_noeelternkarenz_gleichzeitig`.** § 11 Abs 2: „Wenn **kein** Karenzurlaub in Anspruch genommen wird“. Die Frage sagt nur,
   dass der Vater keine Karenz nimmt; der Satz setzt `karenzGenommen := false`. Hat die Mutter Karenz bis zum 18. Lebensmonat
   genommen, gelten Abs 3 und 4: `anspruchBisMonat true .gleichzeitig 0 6 0 = some 18`, nicht 24.
   Vorschlag: „Weder Sie noch die Mutter nehmen Karenz“.

6. **`frage_teilzeit_vater`.** § 15f Abs 4: „Monate in denen **auch** der andere Elternteil Teilzeitbeschäftigung in Anspruch
   nimmt“. Die Frage sagt nicht, ob der Vater gleichzeitig mit der Mutter oder nacheinander in Teilzeit ist, und die Antwort sagt
   sicher „Nein“. Die Lesart „alle Monate, nicht nur gleichzeitige“ steht nur im Docstring von `dauerBisMonat`, ohne Gegenlesart.
   Vorschlag: In Frage und Antwort „gleichzeitig mit Ihnen“ sagen (dann tragen beide Lesarten den Abzug).

7. **`NoeMSchLG/Karenz.lean`, Kopf „Geltungsbeginn“.** Behauptet: Nur `adoptivAnspruch` und `verhinderungsAnspruch` geben vor dem
   18. 8. 2021 `none`, „die übrigen Funktionen dieses Moduls prüfen den 18. August 2021 nicht“. Falsch:
   `spaetereKarenzMutterBis ⟨2021,8,17⟩ true true = none` (Sperre nach Geburtstag aus `spaetereKarenzBis`). Dasselbe `none` heißt
   dort auch „Voraussetzung fehlt“. § 15h Abs 1 selbst knüpft nicht an die Geburt an.
   Vorschlag: Kopf berichtigen (Geburt vor dem Stichtag: nicht gerechnet).

## Klasse 3

8. **`schutzZwischenTeilen`.** Der Name sagt „zwischen den Teilen“, die Funktion kennt weder Beginn noch Ende des zweiten Teils:
   `schutzZwischenTeilen ⟨2027,8,31⟩ ⟨2035,1,1⟩ true = .ja`. Vorschlag: `zweiterTeilBeginn` als Eingabe; außerhalb der Zwischenzeit
   `.offen`, oder die Voraussetzung im Docstring nennen.

9. **`adoptivTeilzeitMonate`, `adoptivmutterTeilzeitMonate`.** § 15g Abs 1 knüpft an die Karenz nach § 15c. Nach Abs 3 dauert sie
   sechs Monate, doch `adoptivmutterTeilzeitMonate ⟨2027,3,1⟩ 24 = some 48` wird ohne Stufe angenommen (ebenso VKUG § 8 Abs 2,
   § 12 Abs 1). Vorschlag: `Adoptivstufe` als Eingabe, bei `sechsMonate` höchstens 6.

10. **`PRUEFBLATT.md`, § 15e „ändert nichts an Fristen“.** § 15e Abs 4: Bei Wegfall des gemeinsamen Haushalts „endet der
    Karenzurlaub“. Er ändert also das Karenzende (der Kopf von `Karenz.lean` führt ihn richtig als nicht modelliert).
    Vorschlag: Zeile berichtigen. Die zwei anderen nachgelesenen Zeilen (§§ 1a, 1b; § 7a) haben tatsächlich keine Wirkung auf die
    gerechneten Ergebnisse.

## Ohne Fund

Nachtarbeit (20, 22, 6 Uhr, elf Stunden, „kein anderer“), Ausnahmen des § 6, § 7, Stillzeitschwellen; Altersgrenzen 18 Monate und
7 Jahre; 29. Februar und Monatsletzte bei `fristEnde`; § 15a Abs 2 und § 15b Abs 1 und 2; VKUG § 11 Abs 2 bis 4 und 6; Schutzfristen
der Teilzeit; Vorfassungen der §§ 15c, 15d, 15f bis 15h und VKUG §§ 8, 12, 13 (Unterschiede wie im Kopf beschrieben).

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 `verhinderungsAnspruch` ohne „unvorhersehbar und unabwendbar“ | Eigene Wertung `unvorhersehbarUnabwendbar`, mit `nichtBlossKurz` verbunden; Beispiele und Fragen angepasst. |
| 2 Ruhezeit nach Sonntag, der Feiertag ist | `ruheErfuellt` hat `warSonntag` und `warFeiertag`; 36 Stunden, sobald Sonntagsarbeit vorliegt. |
| 3 `meldungNachVater` nach Verbotsende am freien Tag | `offen` bis zum nächsten Werktag, mit Beispiel. Die gleiche Stelle in der bestehenden `NOeVKG.Karenzurlaub.meldungNachMutter` ist nicht geändert (offen). |
| 4 bis 6 Fragen Dienstreise, gleichzeitig, Teilzeit des Vaters | Fragen und Antworten nennen die Annahmen; die Dienstreise hängt an der Wertung zur Unabwendbarkeit. |
| 7 Kopf „Geltungsbeginn“ | `spaetereKarenzMutterBis` genannt. |
| 8, 9 `schutzZwischenTeilen`, Sechs-Monats-Karenz bei Adoption | Nicht geändert (Klasse 3, offen). |
| 10 § 15e | Unter „Nicht modelliert“ berichtigt: Abs 4 beendet die Karenz bei Wegfall des Haushalts. |

Die Korrekturen sind nicht nochmals unabhängig geprüft.

## Abschließende Durchsicht

Jede Definition wurde nochmals neben den Gesetzestext gelegt, auch die Korrekturen von oben (`verhinderungsAnspruch`, `ruheErfuellt`,
`meldungNachVater`): kein falsches Ergebnis. Geändert:

* Fristen-Seite: Die neuen Zeilen hatten die drei bestehenden (Schutzfrist, Bekanntgabe der Karenz, Aufschub) ersetzt. Die bestehenden Zeilen
  und ihre Sätze sind wieder da, die beiden zur Teilzeit kommen dazu.
* `frage_adoption`: Die Antwort nennt den gemeinsamen Haushalt und das Verlangen (§ 3 NÖ VKUG).
