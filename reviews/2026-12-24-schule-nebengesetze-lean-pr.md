# Review der Lean-Aussagen: SchVG.Landesvertretung, SchUGBer.Dauer, Fragen.SchulNebengesetze (24. 12. 2026)

Geprüft wurden nur die Aussagen (Diff, Helfer in `Grundlagen/Fristende`, `Datum`, `ARG/Feiertage`), ohne RIS, ohne Lean-Lauf.
In Ordnung: Zahlenbeispiele und Grenztage 2027 (Hand nachgerechnet, soweit aus Feiertagen ableitbar); `argKalender` rechnet
Feiertage für jedes Jahr (keine Jahresliste); keine leeren oder unerfüllbaren Hypothesen; Daten vor 2000 werden vom
Stichtag 2019 abgefangen (ein Wahltag vor 2000 ergibt `nein`, unschädlich).

## Klasse 1 (falsches Ergebnis)

1. `erneuteAufnahmeStichtag`: prüft nicht, dass die Beendigung vor dem Aufnahmeantrag liegt. Antrag 2013, Beendigung 2022 oder
   2023 ergibt `some true`, obwohl beim Antrag noch nichts beendet war; `erneuteAufnahme_stichtage` (dritter Teil) beweist genau
   diesen unmöglichen Fall. Fix: `none`, wenn `aufnahme` vor `beendigung`; Beispiel auf Antrag 2023, Beendigung 1. 11. 2022.

## Klasse 2 (Prosa sagt mehr als die Aussage)

2. Befund „Maßgeblich ist die mögliche Zustellung“ (`verstaendigungRechtzeitig`): kein Satz, nur die Deutung der Eingabe
   `zustellbar`. „Wer sie erst an diesem Tag auf den Postweg gibt, hält das nicht ein“ kommt im Modell nicht vor (und der 27. Mai
   ist dort `offen`; Zustellwege laut Annahme 3 nicht geprüft). Fix: Satz streichen, Befund zu den Annahmen.
3. `auflage_lesarten_verschieden`, Docstring „Am 1. Juni reicht keine der beiden Zählweisen“: für den 1. Juni ist nur
   `.ausschreibungstagMitgezaehlt` bewiesen. Fix: Konjunkt `…NichtMitgezaehlt ⟨2027,5,20⟩ ⟨2027,6,1⟩ = .nein` ergänzen.
4. `verstaendigung_grenze` (Docstring und Befund): „bis 26. Mai“ und „ab 28. Mai“, bewiesen sind zwei einzelne Tage (und vor 2019
   gilt `offen`). Fix: „am 26.“ / „am 28.“ oder Allsätze über `spaetestens` beweisen.
5. `hoechstdauer_monoton` als Befund: zeigt nur den Schritt `bisher → bisher + 1` einer `<`-Grenze; „keine Rechnung … sondern eine
   Eigenschaft“ überhöht Triviales. Fix: Befund streichen oder schlicht „ein weiteres Semester ändert das Ergebnis nicht zurück“.
6. Befund „Erneute Aufnahme … nur nach einer Abmeldung“ führt `nur_abmeldung_wiederaufnahme` als Schlüsselsatz, der laut eigenem
   Docstring nur die Definition entfaltet (AGENTS 3.2). Ebenso ist `erneuteAufnahme_stichtage` in der Modultabelle nur ein
   Stichtagstest, und der Befund „Die Stichtage der Fassungen zählen“ ist eine Modellgrenze. Fix: in Geltungsbeginn verschieben.
7. `wiederholung_einmal` / Befund „keine weitere“: bewiesen nur für 0 und 1. Fix: `darfWiederholen n = true ↔ n = 0` (ausgewiesen).
8. `hoechstdauerStichtag` antwortet ab 1997, die Folge „Eigenschaft endet“ (§ 32 Abs 1 Z 3) ist aber erst ab 1. 11. 2022 geprüft.
   Fix: Docstring auf die reine Höchstdauer des § 31 beschränken („nicht: Ende der Eigenschaft“).

## Klasse 3 (fehlendes Beispiel)

9. `spaetestens`: kein Beispiel für „Samstag zählt als Werktag“ und Sonntag `offen` (Annahme 2); ein Tausch auf einen Werktag ohne
   Samstag bliebe unbemerkt. Ebenso erreicht `ausschreibungRechtzeitig` `offen` nur über den Stichtag, nie über einen Feiertag.
   Fix: je ein Beispiel (rechnerischer Tag Samstag → `ja`; Sonntag → `offen`; Ausschreibungsfrist auf Feiertag).
10. `mitgliederZahlZumDatum`: Ausgang `some false` ohne Beispiel. Fix: `… ⟨2019,1,1⟩ 13 = some false`.

## Klasse 4 (Wortlaut)

11. `frage_auflage_offen`: Antwort „Offen“, bewiesen ist `ja` unter Lesart A und `nein` unter B (kein `.offen`-Ergebnis); die Frage
    sagt auch nicht, dass am 20. Mai ausgeschrieben wurde. Fix: „Hängt von der Zählweise ab“, Ausschreibungstag in die Frage.
12. `frage_nach_abmeldung`: „sperrt nur eine Beendigung … außer der Abmeldung“ ist verdreht. Fix: „sperrt jede Beendigung nach
    § 32 Abs 1 außer der Abmeldung“.
13. „Der sechzehnte Semester“ (Befund, `hoechstdauer_grenze`): „das … Semester“. „Wiederholt wird am Datum des Antrags“: „Die
    Fassung des § 28 wird nach dem Datum des Antrags bestimmt“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `erneuteAufnahmeStichtag` verlangt die Beendigung vor dem Aufnahmeantrag; Beispiel berichtigt und um den unmöglichen Fall (`none`) ergänzt. |
| 2 | Satz zum Postweg gestrichen; die Zustellbarkeit steht als Annahme 3 und am Docstring. |
| 3, 4 | Fehlendes Konjunkt ergänzt; „am“ statt „bis“ und „ab“. |
| 5, 6 | Befunde in `SchUGBer/Dauer.lean` neu gefasst, Monotonie und Stichtage nicht mehr als Befund, entfaltende Sätze ausgewiesen; Modultabelle geändert. |
| 7 | Neuer Satz `wiederholung_nur_ohne_bisherige`. |
| 8 | Docstring von `hoechstdauerStichtag` auf § 31 beschränkt. |
| 9, 10 | `ausschreibung_wochenende`, `mitglieder_zum_datum_nein`. |
| 11, 12, 13 | Fragen und Wortlaut geändert. Die Auflage-Antwort bleibt „Offen“: Der Satz zeigt beide Lesarten mit verschiedenem Ergebnis. |
