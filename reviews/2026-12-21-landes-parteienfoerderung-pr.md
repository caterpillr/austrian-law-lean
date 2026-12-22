# Review: Landes-Parteienförderung (Vbg PFG, Sbg PFG, Ktn K-PFG), 21. 12. 2026

Geprüft: `VbgPFG/Foerderung.lean`, `SbgPFG/Foerderung.lean`, `KtnPFG/Foerderung.lean`, `Fragen/LandesParteienfoerderung.lean`
gegen die RIS-Texte (Vbg §§ 1a, 2, 3, 4, 12; Sbg §§ 3, 4; Ktn §§ 3, 4, 5). Nicht gebaut.
Ergebnis: Alle „…“-Zitate stehen wörtlich im Normtext. Zahlen stimmen (130 000 / drei oder mehr, 2,85 Euro, 90 %, dreifach, 10 %,
112 950 mal 1,11 = 125 374,50 Euro, 100 000 / 360 000, Faktor 7 und 40, 1. 9., 15. 6.). Die Fragen rechnen richtig
(363 699 Euro Sbg; 695 000 Euro Ktn). Keine Befunde der Klasse 1.

## Klasse 2 (Modell weicht vom Text ab oder verspricht mehr)
1. `VbgPFG/Foerderung.lean`, `rechtzeitig`: Das Jahr fehlt als Eingabe. § 4 Abs 1: „bis 30. September des Jahres, für das die
   Förderung beansprucht wird“. Ein Antrag im Oktober, November oder Dezember des Vorjahres ist nach dem Text rechtzeitig
   (nur eine Obergrenze), das Modell liefert dort `false` (`rechtzeitig 10 1 = false` ist nur für den Antrag im Förderjahr richtig).
   Frage `vbg_antrag_1_oktober_verspaetet` sagt „Förderjahr“, die Eingabe kann das nicht unterscheiden. Vorbild: Sbg `rechtzeitig`
   mit `antragJahr` und `förderJahr`.
2. `KtnPFG/Foerderung.lean`, `rechenschaftRechtzeitig`: gleicher Fehler. § 4 Abs 4: „bis zum 15. Juni des der Förderung folgenden
   Kalenderjahres“. Monat/Tag ohne Jahr: ein Bericht im Dezember des Förderjahres (vor dem Ende, also vor der Frist) gilt als
   verspätet, und der 1. 1. bis 15. 6. eines späteren Jahres als rechtzeitig. Das Jahr als Eingabe (Förderjahr und Jahr der Übermittlung).
3. `KtnPFG/Foerderung.lean`, Befund `jahresbetrag_nie_sinkend` („Der Jahresbetrag sinkt nie mit dem Monatsentgelt oder den
   Mitgliedern“) und `jahresbetragCent`: § 3 Abs 6a: „sind die errechneten Förderungssummen der einzelnen Landtagsparteien (Abs. 3 bis 6)
   … aliquot zu kürzen“. Mit Kürzung kann ein höheres Monatsentgelt oder mehr Mitglieder einer Partei die Auszahlung (der anderen)
   senken. Die Annahme „ohne Kürzung nach Abs 6a bis 8“ steht nur unter „Nicht modelliert“, nicht im Befund und nicht im Docstring von
   `jahresbetragCent` („Jahresbetrag in Cent“). Befund und Docstring müssen die Annahme nennen; Abs 7 (Mitgliederzahl vor/nach Wahltag) und
   Abs 8 („nicht mehr auszuzahlen“) ändern den Jahresbetrag ebenfalls.

## Klasse 3 (kleiner)
4. `VbgPFG`, `sockel` und `sockelberechtigt`: nur `3 ≤ abgeordnete`; § 3 Abs 2 spricht von „Jede Partei“ (§ 3 Abs 1: Parteien nach § 2), also
   mit Anspruch nach § 2. `sockel` für `wahlvorschlag := false` mit drei Abgeordneten liefert den vollen Sockel, `anspruch` wird nicht
   verknüpft. Entweder verknüpfen (Ergebnis `0` ohne Anspruch) oder im Docstring als Annahme nennen.
5. `VbgPFG`, `rueckzahlungWahlwerbung` hängt nicht an `wahlwerbungHoechstCent`: lit a „dreifachen Höhe des Überschreitungsbetrages“;
   der Überschreitungsbetrag (Aufwand minus Höchstsumme, Cent) wird nicht berechnet, es gibt keinen Satz, der beide Teile verbindet.
   `rueckzahlung_mindestens_ueberschreitung` beweist nur `u ≤ 3u`; „dreifach“ steht nur im Beispiel 50 000 → 150 000.
6. Beidseitige Grenzen fehlen: `rechtzeitig` (Vbg, Sbg) und `rechenschaftRechtzeitig` (Ktn) haben keinen Beispielsatz für den Zweig
   „Monat vor der Grenze“ (etwa 31. 8. / 1. 9.; Ktn 15. 5.), Sbg auch keinen für „Antrag zwei Jahre vorher“. Unmögliche Eingaben
   (Monat 0, 13, Tag 0, „31. September“ in `frist_grenze` Vbg) werden nicht abgefangen; das Beispiel „31. September nicht“ prüft ein
   Datum, das es nicht gibt.
7. `VbgPFG` `sofortTeil`: § 4 Abs 2 Satz 2 „im restlichen Ausmaß zum Ende des Kalenderjahres auszuzahlen“ (die übrigen 10 %) fehlt, auch
   in „Nicht modelliert“ (dort nur Satz 1 und 3, `sofortTeil` als modelliert). Ein Satz „sofort + Rest = Betrag“ fehlt.
8. `SbgPFG`, „Nicht modelliert“ nennt § 4 Abs 4 nicht (der Text enthält an der Stelle nur die Anmerkung „findet in Bezug auf das Jahr 2026
   … keine Anwendung“). Ein Satz, dass der Abs gestrichen/ausgesetzt ist, fehlt; sonst entsteht der Eindruck, § 4 sei vollständig.
   Ebenso nennt `KtnPFG` § 4 Abs 6 („auf ihrer Homepage … zu veröffentlichen“) und § 3 Abs 2 nicht.
9. `SbgPFG`, `sockel_ohne_mitglieder`: Name und Befund „Der Sockel ist ein fester Betrag ohne Mandatszahl“ behaupten mehr als der Satz;
   bewiesen ist nur der Fall `mitglieder = 0`. Der Allsatz (`jahresbetrag - m * steigerung = sockelCent` für jedes `m`) fehlt, der
   Docstring räumt die Grenze selbst ein. `jahresbetrag_nie_sinkend` gilt nur für `landtagsvertreten := true`.
10. `SbgPFG`, `rechtzeitig`: Satz 2 von § 3 Abs 2 („gilt auch als rechtzeitig gestellt, wenn er binnen drei Monaten ab dem Wahltag … einlangt“)
    ist nur in „Nicht modelliert“ genannt; `rechtzeitig … = false` ist für eine neu vertretene Partei daher nicht die Antwort des
    Gesetzes. Gilt ebenso für Vbg (zwei Monate nach Konstituierung, § 4 Abs 1, nur im Befund) und Frage `vbg_antrag_1_oktober_verspaetet`
    (Vorbehalt dort genannt). Der Docstring der Funktionen sollte den Vorbehalt tragen und der Ergebnistyp „nur für Parteien, die
    nicht neu vertreten sind“ heißen.

## Klasse 4 (Prosa)
11. `KtnPFG` Titel „(§§ 2, 3, 4)“: § 2 ist nicht modelliert (nur in „Nicht modelliert“); „§ 3 Abs 6a, 7 und 8 (Kürzungen und weitere Regeln
    zum Steigerungsbetrag)“: Abs 8 betrifft die Vierteljahresraten nach der Wahl, nicht den Steigerungsbetrag.
12. `KtnPFG` „Nicht modelliert“, § 5: „der Betrag ist im Gesetz ohne Valorisierung angegeben“ ist irreführend: § 5 Abs 1a ordnet die
    Valorisierung nach dem Verbraucherpreisindex an („sind … zu valorisieren“). Besser: „Valorisierung nach Abs 1a nicht modelliert“.
13. `VbgPFG` Titel „Sockel und Anteil“ und Dateikopf „Anteil am Rest (§ 3 Abs 3, als Zähler)“: Der Rest (Gesamthöhe minus Sockel) und der
    Nenner (Stimmen aller Parteien nach § 2) fehlen; der Zähler `rest * stimmen` ist kein „Anspruch“. `anteil_monoton` ist nur
    Monotonie der Multiplikation. Die Lesart „genauer Bruch“ ist ausgewiesen, der Titel verspricht trotzdem mehr.
14. Fragen: `vbg_zwei_abgeordnete_kein_sockel` setzt den Sockel von 130 000 Euro als Eingabe, ändert sich laut § 3 Abs 2 aber „im selben
    Verhältnis“ mit dem Gesamtbetrag; die Antwort „Nein“ gilt unabhängig vom Betrag, der Hinweis fehlt. `ktn_bericht_16_juni_verspaetet`:
    Antwort „Nein“ ohne Hinweis, dass die Rechtsfolge nach § 2 Abs 4 nur Ruhen der Überweisungen und nach § 4 Abs 5 erst am Ende des
    Folgejahres Erlöschen ist (nicht „Verlust“); „verspätet“ ist keine Aussage über den Anspruch.

## Erledigung

Nachgearbeitet: Die Fristen von Vorarlberg und Kärnten haben das Jahr als Eingabe und lassen freie Tage offen; der Kärntner Befund gilt ausdrücklich vor der Kürzung; Sockel nur mit Anspruch, Überschreitung wird berechnet, Rest nach § 4 Abs 2 modelliert, Titel und »Nicht modelliert« berichtigt. Zusätzlich gefunden und behoben: Salzburg § 4 Abs 4 (Wertsicherung des Sockelbetrags) fehlte. Näheres in den Berichten `reviews/2026-12-21-landes-parteienfoerderung-2-pr.md` und `-2-lean-pr.md`.
