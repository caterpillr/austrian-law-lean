# Zweitreview Landwirtschaftsschulen Sbg/Tir (nur gelesen, ohne Build, ohne neue Judikaturabfrage)
Sbg = SbgLWSchG/Berufsschulpflicht.lean, Tir = TirLWSchG/Berufsschulpflicht.lean, Fr = Fragen/LandwirtschaftsschulenSbgTir.lean

## Klasse 1
Keine eindeutigen.

## Klasse 2
1. Sbg `ergebnis`/`Ergebnis.besteht` (Z. 103-119), Tir ebenso: Ein Lehrling, der die letzte Schulstufe der Berufsschule
   schon abgeschlossen hat (Lehre läuft weiter, z. B. Sbg), erhält `.besteht`. Sbg § 61 Abs 1 lit a / Tir § 91 Abs 1 lit a:
   der Schulbesuch endet mit dem Abschluss der lehrplanmäßig letzten Schulstufe. „Nicht modelliert § 61 ff. / § 89 ff.“ sagt
   nicht, dass `.besteht` deshalb eingeschränkt ist. Fix: in Docstring von `besteht` und unter Lesarten „soweit die
   Berufsschule nicht schon abgeschlossen ist (§ 61 Abs 1 bzw. § 91 Abs 1)“.
2. Sbg `fachschuleErfolgreich`, `ergebnis`: § 29 Abs 4 lit a sagt, dass durch den Besuch dieser Fachschulen „die Berufsschule
   ersetzt wird“ (das sind die Schulen des § 30 Abs 4 lit a). Das Modul nennt nur § 23 Abs 2 („für das betreffende
   Schuljahr“). Wer eine solche Fachschule vor der Lehre absolviert hat, erhält `.besteht`; Tir hat dafür § 12 lit a.
   Fix: Spannung § 29 Abs 4 lit a / § 23 Abs 2 unter Lesarten nennen, für diesen Fall nichts behaupten (auch § 25 Abs 3 erwähnen).
3. Sbg Feld `lehrling` (Z. 84) und `ergebnis`: integrativ Auszubildende (§ 22 Abs 3) bekommen unbedingt `.besteht`, die
   Pflicht besteht aber „nach den gemäß § 12d LFBAO 1991 getroffenen Festlegungen“. „Nicht modelliert“ (Z. 61-62) sagt, das
   werde nicht gesondert geprüft, der Docstring von `besteht` nennt nur § 22 Abs 1. Fix: Vorbehalt in `besteht` und Feld
   („Festlegungen nach § 12d als erfüllt angenommen“).
4. Fr `frage_sbg_fachschule` (Z. 29-34): Die Frage sagt nur „besucht“, § 23 Abs 2 verlangt den „erfolgreichen Besuch“, die
   Eingabe heißt auch so. Außerdem „besucht … für das laufende Schuljahr“ unklar (ein früherer Besuch zählt nicht).
   Fix: „Ich besuche/habe in diesem Schuljahr eine … Fachschule mit Erfolg besucht.“
5. Fr `frage_sbg_gleichwertig` (Z. 36-41): „Bin ich befreit? Ja“ ist falsch: § 25 Abs 3 verpflichtet die Behörde zur
   Befreiung, befreit ist man erst durch sie und nur „insoweit“. Tir beantwortet dieselbe Lage mit „noch nicht“.
   Fix: „Noch nicht. Die Schulbehörde muss Sie befreien, soweit der Unterricht gleichwertig ist; bis dahin besteht die Pflicht.“
6. Tir Feld-/Satzdocstrings Z. 97, 125, 150: § 12 lit a verlangt „eine einschlägige Fachschule, durch deren Besuch die
   Berufsschulpflicht erfüllt wird“. Der Docstring von `vorher_besucht_nicht_pflichtig` sagt „eine einschlägige Ausbildung“
   (deutlich weiter), Konstruktor `vorherBesucht` und Beispiel lassen den Zusatz weg; auch Feld Z. 84 prüfen.
   Fix: überall „die Berufsschule des Lehrberufs oder eine einschlägige Fachschule, durch deren Besuch die Pflicht erfüllt wird“.

## Klasse 3
7. Fr `frage_tir_gleichwertig` (Z. 58-62): Antwort „Das ist offen“, der Satz beweist aber `.befreiungGeboten` (und `.offen`
   bedeutet im Modell etwas anderes). Fix: „Ja, vorerst. Die Behörde muss befreien (ganz oder teilweise); bis dahin …“.
8. Tir Z. 26-27: verunglückter Satz. Fix: „Die früheren Fassungen im RIS sind hier nicht gelesen.“
9. Sbg Z. 13: „Bundesgesetzblatt“ → „Landesgesetzblatt“.
10. Sbg `ohne_ansuchen_keine_befreiung`: Name und Modultabelle allgemeiner als der Satz (nur `jugendlich = false`; bei
    Jugendlichen befreit die Behörde auch von Amts wegen, § 25 Abs 1). Fix: z. B. `erwachsen_ohne_ansuchen_besteht`.
11. Sbg `nur_jugendliche_oder_ansuchen`: Docstring „ohne sie braucht die Befreiung ein Ansuchen“ unklar; bewiesen ist nur
    „befreiungGeboten → jugendlich ∨ (gleichwertig ∧ Ansuchen)“. So formulieren.
12. Sbg § 25 Abs 1 Satz 1 endet mit „(§ 22 Abs 3)“ (Bezug zur integrativen Ausbildung unklar); nirgends erwähnt. Ein Satz
    unter Lesarten genügt.
13. Tir `besteht`: § 13 Abs 2 und 3 (angerechnete Jahre gelten als erfüllt) stehen unter „Nicht modelliert“; der Docstring
    von `besteht` sollte den Vorbehalt nennen.

## Ohne Befund
`ergebnis` in beiden Modulen folgt bei den modellierten Tatbeständen dem Text (Ansuchen nur bei Sbg § 25 Abs 3; „Jugendliche“
bei Abs 1; Tir § 16 ohne Antrag; Ende mit Lehrzeit). Übrige Sätze passen zu ihren Docstrings. §§ 133b/134 (Sbg) und 129a
(Tir) richtig wiedergegeben. Die Funde des ersten Reviews sind im Code behoben; offen blieben davon sinngemäß nur 5 und 7.

## Erledigung

* Funde 1 bis 3: als Lesarten in beiden Köpfen genannt (Abschluss der Berufsschule, § 29 Abs 4 lit a, § 22 Abs 3, Anrechnung).
* Funde 4, 5, 7: Fragen berichtigt. Funde 6 und 9: Docstring und Kopf berichtigt.
* Funde 8 und 10 bis 12: nicht geändert (Wortwahl).
