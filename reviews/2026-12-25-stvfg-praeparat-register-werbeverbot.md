# Semantisches Review: StVfG Präparat, Aufbewahrung, Dokumentation, Verbote (25. 12. 2026)

**Umfang:** `StVfG/{Praeparat,Aufbewahrung,Dokumentation,Verbote}.lean`, neue Fragen in `Fragen/Sterbeverfuegung.lean`, Prüfblatt. Erst
Normtexte und eigene Antworten, dann der Diff. Nachgerechnet (`#eval`): Befunde 1, 2 (Errichtung 2021) und 5. Normzitate: `tools/zitate.py` OK.
Die neun Fragen und die Randtage (Abgabe 5./6. 10. 2027, Abschrift 5./6. 10. 2036 samt Erneuerung, Werbung 30./31. 12. 2024, Hilfsperson
29./30. 7. 2026) stimmen mit den eigenen Antworten. Stichproben Prüfblatt: § 14 Abs 2, § 9 Abs 2, § 15 (selbst geholt) zutreffend.
Abfrage „StVfG“ (Justiz und VfGH, Rechtssätze) wiederholt: je 0 Treffer. VfGH-Zitat (9.3.4) und Spruch zu § 12 stimmen.

## Befunde

1. **Klasse 1, `Aufbewahrung.aufWunsch`: Widerruf, dann Erneuerung.** Errichtung 5. 10. 2026, Widerruf 7. 1. 2027, Erneuerung 1. 2. 2027
   (§ 8a Abs 1 „oder nach Widerruf“), altes Original vernichtet, heute 1. 3. 2027: Ergebnis `zuVernichtenUndZuMelden`, obwohl die
   Verfügung laut `wirksamAm` wirkt. Vorschlag: ein durch tragende Erneuerung überholter Widerruf ist kein Anlass (`nochKeinAnlass`
   oder `offen`); Beispiel dazu.
2. **Klasse 1 (Randfall), `Dokumentation.dokumentationPruefen` und `Aufbewahrung.aufWunsch`: vor 2022.** `tag` 31. 12. 2021 ergibt
   `zulaessigImModell`; eine „Errichtung“ 2021 ergibt `zuVernichtenUndZuMelden` (`wirksamAm = nein` gilt als abgelaufen). § 14 Abs 1;
   `pflicht`, `pruefe`, `vermerkPruefen` prüfen das. Vorschlag: eigener Ausgang und Beispiel. Ebenso hat `Verbote.strafe` keinen Tattag
   (Geldstrafe auch für 2021), obwohl der Kopf sagt „Die Funktionen nehmen den Tattag als Eingabe“.
3. **Klasse 2, `Praeparat.pruefe`: wirksame Errichtung stillschweigend erfüllt.** § 11 Abs 1 verlangt eine „wirksame Sterbeverfügung“,
   § 10 Abs 1 nennt die Wirksamkeitsvoraussetzungen. `wirksamAm` setzt die wirksame Errichtung voraus (sein Kopf sagt es); `Abgabe` hat
   dafür keine Eingabe und der Kopf von `Praeparat` keine Annahme. Eine formungültige Verfügung ergibt `keinMangelImModell`. Vorschlag:
   Eingabe `errichtungWirksam : Wertung`.
4. **Klasse 2, `Praeparat.maengel`: verbrauchter Vermerk.** Mit `vermerk := true` ist auch die dritte und jede weitere Abgabe mangelfrei.
   § 8 Abs 4 erlaubt, dass „neuerlich ein Präparat ausgefolgt werden kann“ (Einzahl, je Verlust). Ob ein schon benützter Vermerk nochmals
   trägt, ist mindestens offen (§ 9 Abs 2: Verhinderung mehrfachen Bezugs). Vorschlag: Eingabe „mit diesem Vermerk schon bezogen“ → `offen`.
5. **Klasse 1, `Dokumentation.fehlendeTodesangaben`: bedingte Angaben unbedingt verlangt.** § 9 Abs 4 Z 3 „falls bekannt“, Z 4
   „allfällige Anordnung“. Eine Meldung ohne Anordnung und ohne Kenntnis einer Verfügung gilt als unvollständig. Vorschlag: zwei Eingaben
   wie bei `verlangteAngaben`; Satz `todesangaben_grenzen` anpassen.
6. **Klasse 3, `Praeparat.mussZurueckgeben`: `false` aus Schweigen.** Außerhalb der zwei Gründe sagt § 11 nichts (Docstring selbst:
   „ordnet § 11 sie nicht an“); Abs 1 Satz 2 kennt eine „allfällige Zurückgabe“. Vorschlag: `Option Bool` wie `mussSichern`.
7. **Klasse 3, `Aufbewahrung`, Befund `widerruf_offen_ohne_original` und `frage_abschrift_nach_widerruf`:** „offen“ gilt nur, wenn
   Abs 4 Z 1 erfüllt ist. Mit bezogenem, nicht zurückgegebenem Präparat ist die Antwort Nein; Befund und Frage nennen das nicht
   (der Satz setzt `praeparatBezogen = false`). Vorschlag: Bedingung in beiden Texten nennen.
8. **Klasse 4, `Praeparat`, `## Befunde`:** „Der Apotheke wird kein Ermessen eingeräumt“ ist nicht bewiesen und widerspricht § 2 Abs 1
   (keine Pflicht zur Abgabe). Vorschlag: nur „§ 11 verbietet; eine Pflicht zur Abgabe folgt nicht“.
9. **Klasse 4, `Aufbewahrung.aufWunsch`:** Die Variable `abgelaufen` enthält `wirksamAm` (`ja` heißt wirksam, also nicht abgelaufen).
   Vorschlag: `wirksam` nennen.
10. **Klasse 4, `## Nicht modelliert`:** Aushändigung des Originals (§ 9 Abs 1 Satz 1, im Kopf zitiert, ohne Definition) fehlt dort.
    `Dokumentation`, Annahme 1 („§ 5 Abs 1 nennt keine Rechtsfolge“): § 10 Abs 1 knüpft an nicht eingehaltene Wirksamkeitsvoraussetzungen
    die Unwirksamkeit; ob § 5 Abs 1 eine ist, sollte als Lesart benannt werden.
11. **Klasse 4, Prüfblatt Abschnitt 3:** „§§ 2, 6, 10 Abs 3, 12 Abs 3, 13 abgewiesen“ stimmt für § 2 nicht; laut Spruch IV/V wurden
    §§ 6 Abs 3, 7, 8 Abs 1, 10 Abs 2 und 3 (Rest), 12, 13 abgewiesen, „im Übrigen“ (auch § 2) zurückgewiesen.

## Erledigung

| Nr | Was geschah |
|---|---|
| 1 | `aufWunsch`: ein durch eine tragende Erneuerung überholter Widerruf ist kein Anlass (`ueberholter_widerruf`). |
| 2 | Eigener Ausgang für die Zeit vor 2022 in `dokumentationPruefen`, `aufWunsch`, `strafe` (mit Tattag), je mit Grenzfall. |
| 3 | Eingabe `Abgabe.errichtungWirksam` mit Mangel und `offen`. |
| 4 | Eingabe `Abgabe.vermerkVerbraucht`; verbrauchter Vermerk ergibt `offen` (Annahme 5). |
| 5 | `verlangteTodesangaben` mit zwei Eingaben für Z 3 und Z 4. |
| 6 | `mussZurueckgeben` gibt `Option Bool`. |
| 7 | Befund um Z 1 ergänzt; die Frage setzt kein bezogenes Präparat voraus. |
| 8 | Befund neu gefasst. |
| 9 | Variable `wirksamOhneWiderruf`. |
| 10 | § 9 Abs 1 Satz 1 unter „Nicht modelliert“; Annahme 1 als Lesart mit Verweis auf § 10 Abs 1. |
| 11 | Prüfblatt berichtigt. |
