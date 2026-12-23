# Review der Lean-Aussagen: Teuerungszuschüsse (KliBG, WHKZG, GebBremseG) und Notariatstarif

Geprüft: nur der Diff (Sätze, Docstrings, Modulköpfe, Modultabellen, Fragen); ohne Build und ohne RIS.
Klassen: 1 falsches Ergebnis, 2 Aussage zu weit oder Modellteil ungeprüft, 3 Beleg- oder Testlücke, 4 Prosa.
Klasse 1: nichts gefunden (Zahlen von Hand nachgerechnet). Keine stillen Bool-Voreinstellungen, keine unerfüllbaren Hypothesen.

## Klasse 2

1. **`NotTarif.Tarif.Ermaessigung.trifft`: § 4 Z 2 und Z 3 ungeprüft.** Kein Satz und kein Beispiel setzt `privaturkundeBekraeftigt`
   oder `formblattVerwendbar` auf `true`; wer eines davon aus der Disjunktion streicht, bricht nichts. Die Modultabelle nennt „§ 4 Z 1 bis 3“.
   Abhilfe: je ein Beispiel.
2. **`KliBG.Hoehe`, Befund „Minderjährige erhalten die Hälfte (`minder_grenze`)“** ist so falsch: Mobilitätseingeschränkte Minderjährige
   erhalten in der Hauptfunktion nicht die Hälfte (`lesarten_behindert_minderjaehrig`, 290 Euro). Bewiesen ist nur Kategorie 4 ohne
   Einschränkung, Geburtsjahre 2006 und 2007. Abhilfe: „ohne Mobilitätseinschränkung“ und ein Allsatz über die Kategorien.
3. **`KliBG.Hoehe`, Befund „Bei Mobilitätseinschränkung wirkt die Kategorie nicht“:** kein Satz. Abhilfe: Allsatz über zwei Kategorien
   bei sonst gleichem `Empfaenger`. Ein erwachsener Mobilitätseingeschränkter kommt in keinem Beispiel vor.
4. **`GebBremseG.Zuschuss.anteile_summe_ganz`, `anteil_monoton`:** bloße Entfaltung der gewählten Lesart (Distributivität bzw.
   `Nat.mul_le_mul_left`), nicht als „ausgewiesen“ gekennzeichnet, aber als Befunde und in der Modultabelle geführt. Die Befunde nennen
   die Lesart ‚Verhältnis‘ nicht. „Für jede Verteilung“ schließt `summe v = 0` ein, wo es keinen Anteil gibt (0 = 0). Dasselbe gilt
   für `frage_gebuehrenbremse_ganz`. Abhilfe: ausweisen, Lesart im Befund nennen, `0 < summe v` erwähnen.

## Klasse 3

5. **`KliBG.Hoehe.kategorie_monoton`, `erwachsen_ganze_cent`:** Docstring und Befund sagen „Erwachsene“, bewiesen ist nur Geburtsjahr
   1990 (`erwachsen`). Allsatz über `geburtsjahr ≤ 2006` ist leicht möglich.
6. **`KliBG.Hoehe`: Der Betrag 240,70 Euro (Kategorie 3) steht im Befund, kein Satz beweist ihn.** `erwachsen_ganze_cent` prüft nur
   `% 100`; auch 192,85 und 290 stammen aus `kat2_erwachsen`/`kat4_erwachsen`, nicht aus dem genannten Satz.
7. **`halbcent_nur_minderjaehrig_kategorie2`:** Der Satz prüft nur Minderjährige; das „nur“ braucht zusätzlich `erwachsen_ganze_cent`
   und gilt nur für die Geburtsjahre 1990 und 2007.
8. **`KliBG.Anspruch`, Befund „Der Anspruch endet mit dem Jahr 2024 (`letztes_jahr_2024`)“:** nur `muster` und 2025; kein Satz
   `∀ j p, 2024 < j → anspruch j p = .nein`.
9. **`geltendmachung_bis_2027`:** entfaltet die Definition, nicht ausgewiesen, steht aber in Befunden und Modultabelle.
10. **`NotTarif.Tarif.wertgebuehr_grenzen_hoch`:** „an den weiteren Stufengrenzen“, geprüft sind nur 2 180, 72 670 und 726 730 Euro;
    es fehlen 4 360, 7 270, 21 800 und 363 360 Euro.
11. **`ohne_fall_volle_gebuehr`:** reine Entfaltung, nicht ausgewiesen; der Docstring („trifft nur, wenn …“) spricht über mehr als
    `keinFall`.

## Klasse 4

12. `NotTarif.Tarif`, Befund zur Deckelung: „bleibt gleich“ sollte `wertgebuehr_deckel_allgemein` nennen, nicht den Zweipunktsatz
    `wertgebuehr_deckel`.
13. `Fragen.Teuerungszuschuesse.frage_heizkostenzuschuss_ausschluss`: „der Ausschluss der Bezieher ist eine davon“ ist verkehrt; die
    Voraussetzung ist der Nicht-Ausschluss. Der Satz entfaltet zudem nur die Definition.
14. `frage_klimabonus_kategorie2`, `frage_heizkostenzuschuss_wien`: Die Antwort nennt den genauen Betrag, der Satz beweist nur „größer
    als“. Besser die Gleichung.
15. `KliBG.Anspruch.nachweis_offen`: „außer ein anderer Ausschluss steht fest“ ist nur für Haft gezeigt (nicht für Aufenthalt oder Jahr).

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2, 1 | Beispiele für § 4 Z 2 und Z 3 |
| Klasse 2, 2 | `minder_haelfte`, Befund beschränkt |
| Klasse 2, 3 | Satz `mobil_kategorie_egal` |
| Klasse 2, 4 | `anteil_monoton` als ausgewiesen, aus Befund und Modultabelle genommen; Lesart im Befund genannt |
| Klasse 3 | `kat3_erwachsen`, `nach_2024_keiner`; Entfaltungen als ausgewiesen gekennzeichnet; der Docstring zu den weiteren Grenzen nennt die drei geprüften |
| Klasse 4 | Befund nennt `wertgebuehr_deckel_allgemein`; Antworten und Frage-Sätze berichtigt |
