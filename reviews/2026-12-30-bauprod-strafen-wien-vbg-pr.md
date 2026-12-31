# Review vor dem PR: Strafbestimmungen Bauprodukte Wien (Art. 1 § 24) und Vorarlberg (§ 36), 2026-12-30

Nur gelesen (kein RIS, kein Web, kein lake, kein `tools/zitate.py`). Geprüft gegen `LWI40015481`, `LVB40044891`, `LWI40014631`,
die zwischengespeicherten Gesamtfassungen beider Gesetze und die vom Reader gespeicherten Seiten.

## Eigene Antworten (vor dem Öffnen der Module)

1. Wien, ohne CE-Kennzeichnung: Z 5, 2.500 bis 50.000 Euro.
2. Wien, Bescheid nicht befolgt, „muss ich mindestens 2.500 Euro zahlen?“: Z 12, Rahmen ab 2.500 Euro, aber nicht zwingend (VStG § 20 und § 45, aus Vorwissen, nicht gelesen).
3. Vorarlberg, Nutzer nicht unterrichtet: lit t, bis 14.000 Euro.
4. Vorarlberg, entgegen § 3: lit a, bis 50.000 Euro; Verfall möglich, wenn der Wirtschaftsakteur die Nichtbereitstellung nicht sicherstellt.

## Ergebnis

Rahmen und Höchstbeträge, die Listen für Dauerdelikt und Verfall beider Länder, beide Stichtage und die Ausnahme in lit y stimmen mit dem Text überein.
Die Angaben zur Wiener Vorfassung (20.000 und 50.000 Euro, Dauerdelikte Z 5 bis 11 und 13 bis 21) stimmen mit `LWI40014631`.
Keine gespeicherte Entscheidung widerspricht einer Lesart (VfGH G346/2022 betrifft § 12, LVwG Wien VGW-123/074/10025/2025 § 11, keine nennt § 24 oder § 36).

## Klasse 1 (falsches Ergebnis)

Keine.

## Klasse 2 (erheblich)

1. `WrBauprodG/Strafen.lean`, Kopf, „Nicht modelliert“, Z 22. Die Zeichenkette „[Schlussteil zu allen Unterpunkten dieses Punkts]“ steht in „…“ wie
   Gesetzeswortlaut, kommt aber weder in `LWI40015481` noch in der Gesamtfassung vor. Die Umschreibung dahinter („ohne Leistungsanforderungen zu
   entsprechen und mit CE-Kennzeichen“) verdreht das zweite Merkmal. Text: „ohne dass es den in der Baustoffliste ÖE kundgemachten
   Leistungsanforderungen oder Verwendungsbestimmungen entspricht und es das CE-Kennzeichen trägt“, das Kennzeichen steht also auf der Seite des
   Verlangten. Abhilfe: diesen Satz wörtlich zitieren und die offene Lesart daran benennen.
2. `Fragen/Bauprodukte.lean`, `frage_vorarlberg_verfall`: zitiert „§ 36 Abs 5 lit a“. Abs 5 hat keine Buchstaben. Richtig: „§ 36 Abs 1 lit a und Abs 5“.
3. `Fragen/Bauprodukte.lean`, `frage_wien_bescheid_mindest`: Auf „Muss ich mindestens 2.500 Euro zahlen?“ steht „Ja“, der zweite Satz lässt den Einzelfall
   offen. Der Satz beweist nur den Rahmen. Abhilfe: Frage „Wo beginnt in Wien der gesetzliche Strafrahmen …?“ oder Antwort „Das ist offen“.
4. Beide Module, `## Rechtsprechung`: „Die Abfrage nach § 24 (§ 36) steht aus (Reader, RIS-WANT Nr. 1/2)“. Die Abfrage ist gelaufen (RIS-WEB,
   2026-12-30): keine Entscheidung, die § 24 oder § 36 nennt. Interne Verweise („Reader“, „RIS-WANT“) gehören nicht ins Repo. Die Titelsuche hat keinen
   Rechtssatz gefunden, die Wortsuche aber Entscheidungen zu §§ 11 und 12; so beschreiben. `PR.md` („noch nicht abgefragt“) ebenso nachziehen.

## Klasse 3 (klein)

5. Beide `ergebnis`: `gerichtlich` wird vor dem Datum und vor der Ziffer bzw. dem Buchstaben geprüft. `ergebnis ⟨2020,1,1⟩ 99 true = .gerichtlichStrafbar`,
   obwohl Kopf und Docstring für Taten vor dem Stichtag `nichtGeregelt` ankündigen (Fund 1 des ersten Reviews ist nur für lit y behoben).
6. `WrBauprodG/Strafen.lean`, Kopf: „keine Verwaltungsübertretung“ sind eigene Wörter in „…“ (Hausstil: ‚…‘). Das Zitat zu Art. 2 hat keine
   Dokumentnummer im Kopf; der Reader-Lauf von `zitate.py` fand diese und die Stelle aus Fund 1 nicht (dort auch Vbg „mit Bescheid vorzuschreiben“, inzwischen entfernt).
   `zitate.py` vor dem PR neu laufen lassen.
7. `WrBauprodG/Strafen.lean`, Kopf: Die Vorfassung wird mit Beträgen zitiert, ohne `LWI40014631` zu nennen. `PR.md` sagt, die früheren Fassungen seien nicht gelesen.
8. `frage_wien_ce_kennzeichnung` und `frage_vorarlberg_nutzer_unterrichten`: „Ja, …“ auf eine Wie-hoch-Frage (Folge von Fund 10 des ersten Reviews;
   besser die Frage als Ja/Nein stellen, etwa „Kann die Strafe über 14.000 Euro liegen?“ mit „Nein“).
9. `VbgBauprodG/Strafen.lean`, Kopf: „weitere in Abs 2“ übergeht die Kostenvorschreibung mit Bescheid in § 33 Abs 3. `dauerdelikt`: „Die Buchstaben, die Abs 3 nennt“,
   Abs 3 nennt keine, er erfasst alle Übertretungen nach Abs 1.
10. `WrBauprodG/Strafen.lean`, „Nicht modelliert“: „Versuch“ ohne Hinweis, dass § 24 (anders als Vbg § 36 Abs 6) keine Versuchsstrafbarkeit anordnet.
11. `PR.md` und `PRUEFBLATT.md`: „Strafbemessung (VStG § 22)“ ist falsch, § 22 regelt das Zusammentreffen, die Bemessung steht in § 19 (so auch richtig im Modul).
    `PRUEFBLATT.md`: VStG § 31 liege nicht vor, ist überholt.

## Prüfblatt, drei Zeilen „keine Wirkung“ nachgelesen

Wien Art. 1 § 25 (AVG, unmittelbare Zwangsgewalt, Zuständigkeit, Sachverständige), Wien Art. 1 § 10 (Einbauzeichen, Vermutung) und
Vorarlberg § 38 (Digitalisierungsnovelle ab 1. 7. 2022): Einordnung richtig.

**Urteil:** Die gerechneten Ergebnisse stimmen. Vor dem PR Fund 1 bis 4 beheben.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Z 22 wörtlich aus `LWI40015481` zitiert, die offene Lesart daran benannt. |
| 2 | „§ 36 Abs 1 lit a und Abs 5“. |
| 3 | Frage auf den Beginn des gesetzlichen Strafrahmens gestellt. |
| 4 | Stand der Suche berichtigt, interne Verweise entfernt, Beschreibung des PR nachgezogen. |
| 5 | Datum und Ziffer bzw. Buchstabe werden vor der gerichtlichen Strafbarkeit geprüft. |
| 6 | Eigene Wörter in ‚…‘; die Dokumentnummer zu Art. 2 ist nicht ergänzt. |
| 7 | `LWI40014631` im Kopf genannt, Beschreibung des PR berichtigt. |
| 8 | Fragen als Ja/Nein-Fragen gestellt. |
| 9 | Abs 3 in § 33 und Docstring zu `dauerdelikt` berichtigt. |
| 10 | „Nicht modelliert“ sagt, dass § 24 keine Versuchsstrafbarkeit anordnet. |
| 11 | `PR.md` berichtigt, Nachtrag im Prüfblatt. |
